import os
import re
import json
import struct

MANIFEST_PATH = os.path.join("brextrct", "manifest.json")
SYM_PATH = "symkind02.txt"
OUT_BASE = "brasm"

EXTERNAL_FIXUPS = {
    0x06032F4D: ("_ctype_+1", "_ctype_"),
}

NOISE_EXACT = {
    ".text", ".data", ".bss", ".rodata",
    "gcc2_compiled.", "__gnu_compiled_c", "SLPROG"
}

STATIC_LOCAL_RE = re.compile(r'^[A-Za-z_][A-Za-z0-9_]*\.[0-9]+$')

VALID_OPCODES = {
    "add", "addc", "addv", "and", "and.b",
    "bf", "bf.s", "bra", "braf", "bsr", "bsrf", "bt", "bt.s",
    "clrmac", "clrt", "cmp/eq", "cmp/ge", "cmp/gt", "cmp/hi",
    "cmp/hs", "cmp/pl", "cmp/pz", "cmp/str",
    "div0s", "div0u", "div1", "dmuls.l", "dmulu.l", "dt",
    "exts.b", "exts.w", "extu.b", "extu.w",
    "jmp", "jsr",
    "ldc", "ldc.l", "lds", "lds.l",
    "mac.l", "mac.w",
    "mov", "mov.b", "mov.l", "mov.w", "mova", "movt",
    "mul.l", "muls", "mulu",
    "neg", "negc", "nop", "not",
    "or", "or.b",
    "rotcl", "rotcr", "rotl", "rotr", "rte", "rts",
    "sett", "shal", "shar", "shll", "shll16", "shll2", "shll8",
    "shlr", "shlr16", "shlr2", "shlr8",
    "sleep", "stc", "stc.l", "sts", "sts.l",
    "sub", "subc", "subv", "swap.b", "swap.w",
    "tas.b", "trapa", "tst", "tst.b",
    "xor", "xor.b", "xtrct"
}

def is_noise_symbol(name):
    if not name:
        return True
    if name in NOISE_EXACT:
        return True
    if name.startswith("."):
        return True
    return False

def is_internal_static_symbol(name):
    return bool(STATIC_LOCAL_RE.match(name))

def parse_hex(val):
    if isinstance(val, int):
        return val
    return int(str(val), 16)

def sanitize_sym(name):
    s = re.sub(r'[^A-Za-z0-9_.$]', '_', name.strip("'\""))
    if s and s[0].isdigit():
        s = "_" + s
    return s

def load_symkind(path):
    syms = {}
    if not os.path.exists(path):
        return syms
    with open(path, "r", encoding="utf-8", errors="ignore") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            parts = line.split("\t")
            if len(parts) >= 2:
                try:
                    addr = int(parts[0], 16)
                    raw_name = parts[1].strip("'\"")
                    if is_noise_symbol(raw_name):
                        continue
                    name = sanitize_sym(raw_name)
                    if name and addr not in syms:
                        syms[addr] = name
                except ValueError:
                    pass
    return syms

def find_dis_file(lib_name, obj_name):
    candidates = [
        os.path.join(lib_name, f"{obj_name}.dis"),
        os.path.join("brdis", lib_name, f"{obj_name}.dis"),
        os.path.join("brextrct", lib_name, f"{obj_name}.dis"),
        os.path.join(OUT_BASE, lib_name, f"{obj_name}.dis"),
        f"{obj_name}.dis",
    ]
    for c in candidates:
        if os.path.exists(c):
            return c
    for root, _, files in os.walk("."):
        if f"{obj_name}.dis" in files:
            return os.path.join(root, f"{obj_name}.dis")
    return None

def extract_balanced_slot(text):
    idx = text.find("(slot ")
    if idx == -1:
        return text.strip(), None
    main_part = text[:idx].strip()
    start = idx + 6
    depth = 1
    i = start
    n = len(text)
    while i < n and depth > 0:
        if text[i] == "(":
            depth += 1
        elif text[i] == ")":
            depth -= 1
        if depth == 0:
            slot_part = text[start:i].strip()
            return main_part, slot_part
        i += 1
    return main_part, None

def clean_dis_warnings(s):
    s = re.sub(r'\s*\(slot Address 0x[0-9a-fA-F]+ is out of bounds\.?\)?', '', s)
    s = re.sub(r'\s*Address 0x[0-9a-fA-F]+ is out of bounds\.?', '', s)
    s = re.sub(r'\s*!.*$', '', s)
    return s.strip()

def normalize_mnemonic(inst):
    inst = clean_dis_warnings(inst)
    if not inst:
        return None
    parts = inst.split(None, 1)
    mnem = parts[0].lower()
    ops = parts[1].strip() if len(parts) > 1 else ""
    if mnem == "bt/s":
        mnem = "bt.s"
    elif mnem == "bf/s":
        mnem = "bf.s"
    elif mnem == "bra/s":
        mnem = "bra.s"
    elif mnem == "bsr/s":
        mnem = "bsr.s"
    elif mnem == "muls.w":
        mnem = "muls"
    elif mnem == "mulu.w":
        mnem = "mulu"
    if mnem not in VALID_OPCODES:
        return None
    return f"{mnem}\t{ops}" if ops else mnem

def parse_dis_file(dis_path):
    raw_entries = {}
    if not dis_path or not os.path.exists(dis_path):
        return raw_entries
    line_re = re.compile(r'^\s*([0-9a-fA-F]{1,8}):?\s+(.*)$')
    with open(dis_path, "r", encoding="utf-8", errors="ignore") as f:
        for line in f:
            m = line_re.match(line.rstrip("\r\n"))
            if not m:
                continue
            off = int(m.group(1), 16)
            rest = m.group(2).strip()
            if not rest or "file format" in rest or "Disassembly of section" in rest:
                continue
            raw_entries[off] = rest
    return raw_entries

def is_branch_mnemonic(mnem):
    return mnem in {"bra", "bsr", "bt", "bf", "bt.s", "bf.s", "bra.s", "bsr.s"}

def is_delayed_branch(mnem):
    return mnem in {"bra", "bsr", "bt.s", "bf.s", "bra.s", "bsr.s", "jmp", "jsr", "rts", "rte"}

def decode_sh2_word(w):
    if w == 0x0009:
        return "nop"
    if w == 0x000B:
        return "rts"
    if w == 0x002B:
        return "rte"
    hi = (w >> 12) & 0xF
    n = (w >> 8) & 0xF
    m = (w >> 4) & 0xF
    d8 = w & 0xFF
    d4 = w & 0xF
    if hi == 0xE:
        imm = d8 if d8 < 128 else d8 - 256
        return f"mov\t#{imm},r{n}"
    if hi == 0x7:
        imm = d8 if d8 < 128 else d8 - 256
        return f"add\t#{imm},r{n}"
    if hi == 0x6:
        sub = w & 0xF
        if sub == 0x3:
            return f"mov\tr{m},r{n}"
        if sub == 0x2:
            return f"mov.l\t@r{m},r{n}"
        if sub == 0x6:
            return f"mov.l\t@r{m}+,r{n}"
        if sub == 0xC:
            return f"extu.b\tr{m},r{n}"
        if sub == 0xD:
            return f"extu.w\tr{m},r{n}"
        if sub == 0xE:
            return f"exts.b\tr{m},r{n}"
        if sub == 0xF:
            return f"exts.w\tr{m},r{n}"
    if hi == 0x2:
        sub = w & 0xF
        if sub == 0x2:
            return f"mov.l\tr{m},@r{n}"
        if sub == 0x6:
            return f"mov.l\tr{m},@-r{n}"
        if sub == 0x8:
            return f"tst\tr{m},r{n}"
    if hi == 0x1:
        return f"mov.l\tr{m},@({d4*4},r{n})"
    if hi == 0x5:
        return f"mov.l\t@({d4*4},r{m}),r{n}"
    if hi == 0x4:
        lo8 = w & 0xFF
        if lo8 == 0x22:
            return f"sts.l\tpr,@-r{n}"
        if lo8 == 0x26:
            return f"lds.l\t@r{n}+,pr"
        if lo8 == 0x0B:
            return f"jsr\t@r{n}"
        if lo8 == 0x2B:
            return f"jmp\t@r{n}"
    return None

def is_ascii_byte(b):
    return (0x20 <= b <= 0x7E) or b in (0x09, 0x0A, 0x0D)

def format_asciz(bs):
    out = []
    for b in bs[:-1]:
        if b == 0x0A:
            out.append("\\n")
        elif b == 0x0D:
            out.append("\\r")
        elif b == 0x09:
            out.append("\\t")
        elif b == 0x22:
            out.append('\\"')
        elif b == 0x5C:
            out.append("\\\\")
        else:
            out.append(chr(b))
    return '"' + "".join(out) + '"'

def main():
    if not os.path.exists(MANIFEST_PATH):
        print(f"[ERROR] No existe {MANIFEST_PATH}")
        return

    with open(MANIFEST_PATH, "r", encoding="utf-8") as f:
        manifest = json.load(f)

    symkind = load_symkind(SYM_PATH)
    modules = []
    addr_to_sym = dict(symkind)
    ranges = []

    for lib_name, mod_list in manifest.items():
        if not isinstance(mod_list, list):
            continue
        for mod in mod_list:
            obj_name = mod["obj"]
            mod_rec = {
                "lib": lib_name,
                "obj": obj_name,
                "txt": mod.get("txt"),
                "data": mod.get("data"),
                "rodata": mod.get("rodata", []),
                "bss": mod.get("bss"),
                "bss_extra": mod.get("bss_extra", []),
                "exports": mod.get("exports", []),
                "txt_bytes": b"",
                "dat_bytes": b"",
                "rod_chunks": [],
            }
            if mod_rec["txt"]:
                s = parse_hex(mod_rec["txt"]["start"])
                e = parse_hex(mod_rec["txt"]["end"])
                txt_path = os.path.join("brextrct", lib_name, f"{obj_name}.txt")
                if os.path.exists(txt_path):
                    with open(txt_path, "rb") as tf:
                        mod_rec["txt_bytes"] = tf.read()
                ranges.append((s, e, mod_rec, "txt", 0))

            if mod_rec["data"]:
                s = parse_hex(mod_rec["data"]["start"])
                e = parse_hex(mod_rec["data"]["end"])
                dat_path = os.path.join("brextrct", lib_name, f"{obj_name}.dat")
                if os.path.exists(dat_path):
                    with open(dat_path, "rb") as df:
                        mod_rec["dat_bytes"] = df.read()
                ranges.append((s, e, mod_rec, "dat", 0))

            for idx, rinfo in enumerate(mod_rec["rodata"]):
                s = parse_hex(rinfo["start"])
                e = parse_hex(rinfo["end"])
                rpath = os.path.join("brextrct", lib_name, rinfo["file"])
                rb = b""
                if os.path.exists(rpath):
                    with open(rpath, "rb") as rf:
                        rb = rf.read()
                mod_rec["rod_chunks"].append((rinfo, rb))
                ranges.append((s, e, mod_rec, "rod", idx))

            if mod_rec["bss"]:
                s = parse_hex(mod_rec["bss"]["start"])
                e = parse_hex(mod_rec["bss"]["end"])
                ranges.append((s, e, mod_rec, "bss", 0))

            for idx, binfo in enumerate(mod_rec["bss_extra"]):
                s = parse_hex(binfo["start"])
                e = parse_hex(binfo["end"])
                ranges.append((s, e, mod_rec, "bss_extra", idx))

            for exp in mod_rec["exports"]:
                addr = parse_hex(exp["addr"])
                raw_ename = exp["name"].strip("'\"")
                if is_noise_symbol(raw_ename):
                    continue
                ename = sanitize_sym(raw_ename)
                if ename and addr not in addr_to_sym:
                    addr_to_sym[addr] = ename

            modules.append(mod_rec)

    ranges.sort(key=lambda x: x[0])

    def find_range_for_addr(addr):
        lo, hi = 0, len(ranges) - 1
        cand = None
        while lo <= hi:
            mid = (lo + hi) // 2
            s, e, mod_r, sec, idx = ranges[mid]
            if s <= addr <= e:
                return ranges[mid]
            elif addr < s:
                hi = mid - 1
            else:
                lo = mid + 1
        return cand

    auto_exported_addrs = set()

    def ensure_symbol_for_addr(addr):
        if addr in EXTERNAL_FIXUPS:
            return EXTERNAL_FIXUPS[addr][0]
        if addr in addr_to_sym:
            return addr_to_sym[addr]
        rng = find_range_for_addr(addr)
        if not rng:
            return None
        s, e, mod_r, sec, idx = rng
        offset = addr - s
        sec_tag = sec if (sec != "rod" or idx == 0) else f"rod{idx+1}"
        if sec == "bss_extra":
            sec_tag = f"bssx{idx+1}"
        sym_name = f"_L_{mod_r['obj']}_{sec_tag}_{offset:04X}"
        addr_to_sym[addr] = sym_name
        auto_exported_addrs.add(addr)
        return sym_name

    # Paso 1: descubrir punteros validos en .txt (pools alineados a 4), .dat (alineados a 4) y .rod (alineados a 4)
    for mod_rec in modules:
        tb = mod_rec["txt_bytes"]
        tstart = parse_hex(mod_rec["txt"]["start"]) if mod_rec["txt"] else 0
        for off in range(0, len(tb) - 3, 2):
            if (tstart + off) % 4 != 0:
                continue
            val = struct.unpack(">I", tb[off:off + 4])[0]
            if 0x06004000 <= val <= 0x060FFFFF:
                ensure_symbol_for_addr(val)

        db = mod_rec["dat_bytes"]
        dstart = parse_hex(mod_rec["data"]["start"]) if mod_rec["data"] else 0
        for off in range(0, len(db) - 3, 2):
            if (dstart + off) % 4 != 0:
                continue
            val = struct.unpack(">I", db[off:off + 4])[0]
            if 0x06004000 <= val <= 0x060FFFFF:
                ensure_symbol_for_addr(val)

        for rinfo, rb in mod_rec["rod_chunks"]:
            rstart = parse_hex(rinfo["start"])
            for off in range(0, len(rb) - 3, 2):
                if (rstart + off) % 4 != 0:
                    continue
                val = struct.unpack(">I", rb[off:off + 4])[0]
                if 0x06004000 <= val <= 0x060FFFFF:
                    ensure_symbol_for_addr(val)

    unresolved_refs = []
    raw_shorts_audit = []
    bat_lines = [
        "@echo off",
        "echo Ensamblando modulos SH-2 con as.exe...",
    ]

    for mod_rec in modules:
        lib_name = mod_rec["lib"]
        obj_name = mod_rec["obj"]
        out_dir = os.path.join(OUT_BASE, lib_name)
        os.makedirs(out_dir, exist_ok=True)
        out_s = os.path.join(out_dir, f"{obj_name}.s")

        dis_path = find_dis_file(lib_name, obj_name)
        raw_dis = parse_dis_file(dis_path)

        txt_bytes = mod_rec["txt_bytes"]
        txt_size = len(txt_bytes)
        txt_start = parse_hex(mod_rec["txt"]["start"]) if mod_rec["txt"] else 0

        # 1. Expandir slots desde raw_dis
        dis_map = {}
        slot_offsets = set()
        for off in sorted(raw_dis.keys()):
            if off >= txt_size:
                continue
            raw_text = raw_dis[off]
            main_part, slot_part = extract_balanced_slot(raw_text)
            norm_main = normalize_mnemonic(main_part)
            dis_map[off] = (norm_main, raw_text)
            if slot_part is not None and off + 2 < txt_size:
                norm_slot = normalize_mnemonic(slot_part)
                dis_map[off + 2] = (norm_slot, f"(slot {slot_part})")
                slot_offsets.add(off + 2)

        for off, (norm_inst, raw_t) in list(dis_map.items()):
            if not norm_inst:
                continue
            mnem = norm_inst.split("\t")[0]
            if is_delayed_branch(mnem) and (off + 2) < txt_size and (off + 2) not in dis_map:
                w2 = struct.unpack(">H", txt_bytes[off + 2:off + 4])[0]
                dec = decode_sh2_word(w2)
                if dec:
                    dis_map[off + 2] = (dec, f"auto-slot 0x{w2:04X}")
                    slot_offsets.add(off + 2)

        # 2. Recopilar etiquetas de simbolos globales/auto-exportados dentro de .txt
        txt_sym_by_off = {}
        for off in range(txt_size):
            addr = txt_start + off
            if addr in addr_to_sym:
                txt_sym_by_off[off] = addr_to_sym[addr]

        # Identificar simbolos en .txt que son tablas/cadenas (no funciones)
        # Criterio: simbolo en .txt que no tiene prologo ni instrucciones validas o es cadena ASCII
        embedded_data_labels = {}  # off -> (end_off, kind, payload)
        sorted_txt_syms = sorted(txt_sym_by_off.keys())
        for idx_s, s_off in enumerate(sorted_txt_syms):
            sname = txt_sym_by_off[s_off]
            # Si es una funcion exportada con nombre de API (ej. BrBegin, DfPush) es codigo
            if not sname.startswith("_L_"):
                continue
            next_s_off = sorted_txt_syms[idx_s + 1] if idx_s + 1 < len(sorted_txt_syms) else txt_size
            span = next_s_off - s_off
            if span <= 0:
                continue
            chunk = txt_bytes[s_off:next_s_off]
            # Comprobar si empieza con cadena ASCII terminada en NUL
            nul_pos = chunk.find(b"\x00")
            if nul_pos >= 2 and all(is_ascii_byte(b) for b in chunk[:nul_pos]):
                # Verificar si todo el bloque hasta next_s_off es texto ASCII + padding NUL (0x00)
                if all(is_ascii_byte(b) or b == 0 for b in chunk):
                    embedded_data_labels[s_off] = (next_s_off, "ascii_block", chunk)
                    continue
            # Comprobar constantes float/double embebidas de 4 u 8 bytes (ej. 0x47800000, 0x40F00000...)
            if span in (4, 8) and (s_off not in dis_map or dis_map[s_off][0] is None):
                embedded_data_labels[s_off] = (next_s_off, "raw_bytes", chunk)

        embedded_data_offsets = set()
        for s_off, (e_off, _, _) in embedded_data_labels.items():
            for x in range(s_off, e_off):
                embedded_data_offsets.add(x)

        # 3. Analizar instrucciones REALES (excluyendo datos embebidos) para saltos, pools y switch tables
        pool_long_offsets = set()
        pool_word_offsets = set()
        mova_offsets = set()
        branch_targets = set()
        switch_tables = {}  # tbl_off -> list of (entry_off, target_off)

        # Primero detectar patrones switch:
        #   mova  <tbl_off>,r0
        #   mov.w @(r0,rN),rM   (o mov.w @(r0,r1),r1)
        #   add   rM,r0         (o add r0,rM)
        #   jmp   @r0           (o jmp @rM)
        for off in sorted(dis_map.keys()):
            if off in embedded_data_offsets:
                continue
            norm_inst, _ = dis_map[off]
            if not norm_inst:
                continue
            parts = norm_inst.split("\t", 1)
            mnem = parts[0]
            ops = parts[1] if len(parts) > 1 else ""

            if mnem == "mova":
                m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*r0$', ops.strip())
                if m_pc:
                    tgt = int(m_pc.group(1), 16)
                    base_pc = (off & ~3) + 4
                    disp = tgt - base_pc
                    if 0 <= disp <= 1020 and (tgt % 4 == 0) and (tgt < txt_size) and tgt not in embedded_data_offsets:
                        mova_offsets.add(tgt)
                        # Buscar mov.w @(r0,rX),rY y jmp en las siguientes 6 instrucciones
                        idx_reg = None
                        for look in range(off + 2, min(off + 14, txt_size), 2):
                            li = dis_map.get(look, (None, ""))[0]
                            if not li:
                                continue
                            m_mw = re.match(r'^mov\.w\t@\(r0,(r\d+)\),(r\d+)$', li)
                            if m_mw:
                                idx_reg = m_mw.group(1)
                            if li.startswith("jmp\t@"):
                                # Determinar numero de casos buscando cmp/hi #N,rX antes del mova
                                num_cases = None
                                for back in range(off - 2, max(-2, off - 24), -2):
                                    bi = dis_map.get(back, (None, ""))[0]
                                    if not bi:
                                        continue
                                    m_cmp = re.match(r'^cmp/hi\t#(\d+),(r\d+)$', bi)
                                    if m_cmp:
                                        num_cases = int(m_cmp.group(1)) + 1
                                        break
                                    # Caso mov #N,r1 + cmp/hi r1,rX
                                    m_cmp_r = re.match(r'^cmp/hi\t(r\d+),(r\d+)$', bi)
                                    if m_cmp_r:
                                        lim_reg = m_cmp_r.group(1)
                                        for back2 in range(back - 2, max(-2, back - 12), -2):
                                            bi2 = dis_map.get(back2, (None, ""))[0]
                                            if bi2:
                                                m_imm = re.match(rf'^mov\t#(\d+),{lim_reg}$', bi2)
                                                if m_imm:
                                                    num_cases = int(m_imm.group(1)) + 1
                                                    break
                                        if num_cases:
                                            break
                                if num_cases and 2 <= num_cases <= 64 and tgt + num_cases * 2 <= txt_size:
                                    entries = []
                                    ok_tbl = True
                                    for c_i in range(num_cases):
                                        e_off = tgt + c_i * 2
                                        raw_disp = struct.unpack(">h", txt_bytes[e_off:e_off + 2])[0]
                                        c_tgt = tgt + raw_disp
                                        if not (0 <= c_tgt < txt_size and c_tgt % 2 == 0):
                                            ok_tbl = False
                                            break
                                        entries.append((e_off, c_tgt))
                                    if ok_tbl:
                                        switch_tables[tgt] = entries
                                        for _, c_tgt in entries:
                                            branch_targets.add(c_tgt)
                                break

        switch_table_offsets = set()
        for tbl_off, entries in switch_tables.items():
            for e_off, _ in entries:
                switch_table_offsets.add(e_off)
                switch_table_offsets.add(e_off + 1)

        # Ahora recoger saltos y literal pools reales
        for off in sorted(dis_map.keys()):
            if off in embedded_data_offsets or off in switch_table_offsets:
                continue
            norm_inst, _ = dis_map[off]
            if not norm_inst:
                continue
            parts = norm_inst.split("\t", 1)
            mnem = parts[0]
            ops = parts[1] if len(parts) > 1 else ""

            if is_branch_mnemonic(mnem):
                m_tgt = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)$', ops.strip())
                if m_tgt:
                    tgt = int(m_tgt.group(1), 16)
                    if 0 <= tgt < txt_size and (tgt % 2 == 0) and tgt not in embedded_data_offsets:
                        branch_targets.add(tgt)
            elif mnem == "mov.l":
                m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*(r\d+)$', ops.strip())
                if m_pc:
                    tgt = int(m_pc.group(1), 16)
                    base_pc = (off & ~3) + 4
                    disp = tgt - base_pc
                    if 0 <= disp <= 1020 and (tgt % 4 == 0) and (tgt + 4 <= txt_size):
                        # Solo bloquear si apunta al inicio de una funcion real
                        if tgt not in txt_sym_by_off or tgt in embedded_data_offsets:
                            pool_long_offsets.add(tgt)
            elif mnem == "mov.w":
                m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*(r\d+)$', ops.strip())
                if m_pc:
                    tgt = int(m_pc.group(1), 16)
                    base_pc = off + 4
                    disp = tgt - base_pc
                    if 0 <= disp <= 510 and (tgt % 2 == 0) and (tgt + 2 <= txt_size):
                        if tgt not in txt_sym_by_off or tgt in embedded_data_offsets:
                            pool_word_offsets.add(tgt)

        # Limpiar solapamientos
        pool_word_offsets = {
            p for p in pool_word_offsets
            if p not in pool_long_offsets and (p - 2) not in pool_long_offsets and p not in switch_table_offsets
        }
        pool_long_offsets = {
            p for p in pool_long_offsets
            if p not in switch_table_offsets
        }

        pool_covered = set(switch_table_offsets) | set(embedded_data_offsets)
        for p in pool_long_offsets:
            for k in range(4):
                pool_covered.add(p + k)
        for p in pool_word_offsets:
            for k in range(2):
                pool_covered.add(p + k)

        valid_branch_targets = {
            t for t in branch_targets
            if t not in pool_covered and t not in slot_offsets
        }

        # 4. Registrar etiquetas locales y globales deduplicadas
        defined_labels = set()
        local_labels = {}

        def register_label(off, desired_name, addr_for_suffix):
            name = desired_name
            if name in defined_labels:
                name = f"{desired_name}_{addr_for_suffix:08X}"
            defined_labels.add(name)
            local_labels[off] = name
            return name

        for off in sorted(txt_sym_by_off.keys()):
            register_label(off, txt_sym_by_off[off], txt_start + off)

        for off in sorted(valid_branch_targets):
            if off not in local_labels:
                register_label(off, f".L_txt_{off:04X}", txt_start + off)

        for off in sorted(pool_long_offsets | pool_word_offsets | mova_offsets | set(switch_tables.keys())):
            if off not in local_labels:
                register_label(off, f".L_pool_{off:04X}", txt_start + off)

        # 5. Generar lineas de .text
        lines = []
        lines.append("! ==========================================================")
        lines.append(f"! Modulo: {obj_name}.s (Libreria: {lib_name})")
        lines.append("! ==========================================================")
        lines.append("")
        lines.append("\t.section .text")
        lines.append("\t.align 1")

        off = 0
        while off < txt_size:
            if off in local_labels:
                lines.append(f"{local_labels[off]}:")

            # Bloques de cadenas ASCII o constantes embebidas
            if off in embedded_data_labels:
                end_off, kind, chunk = embedded_data_labels[off]
                if kind == "ascii_block":
                    pos = 0
                    while pos < len(chunk):
                        cur_off = off + pos
                        if pos > 0 and cur_off in local_labels:
                            lines.append(f"{local_labels[cur_off]}:")
                        if chunk[pos] == 0:
                            lines.append("\t.byte\t0x00")
                            pos += 1
                            continue
                        z = chunk.find(b"\x00", pos)
                        if z != -1 and all(is_ascii_byte(b) for b in chunk[pos:z]):
                            # Verificar que ninguna etiqueta intermedia caiga dentro de la cadena
                            split_lbl = None
                            for k in range(pos + 1, z + 1):
                                if (off + k) in local_labels:
                                    split_lbl = k
                                    break
                            if split_lbl is None:
                                lines.append(f"\t.asciz\t{format_asciz(chunk[pos:z+1])}")
                                pos = z + 1
                                continue
                        lines.append(f"\t.byte\t0x{chunk[pos]:02X}")
                        pos += 1
                else:
                    for k, b in enumerate(chunk):
                        if k > 0 and (off + k) in local_labels:
                            lines.append(f"{local_labels[off + k]}:")
                        lines.append(f"\t.byte\t0x{b:02X}")
                off = end_off
                continue

            # Tablas de salto switch
            if off in switch_tables:
                tbl_lbl = local_labels[off]
                entries = switch_tables[off]
                for idx_e, (e_off, c_tgt) in enumerate(entries):
                    if idx_e > 0 and e_off in local_labels:
                        lines.append(f"{local_labels[e_off]}:")
                    tgt_lbl = local_labels.get(c_tgt, f".L_txt_{c_tgt:04X}")
                    lines.append(f"\t.short\t{tgt_lbl} - {tbl_lbl}")
                off += len(entries) * 2
                continue

            # Literal pool .long
            if off in pool_long_offsets and off + 4 <= txt_size:
                val = struct.unpack(">I", txt_bytes[off:off + 4])[0]
                if val in EXTERNAL_FIXUPS:
                    expr, _ = EXTERNAL_FIXUPS[val]
                    lines.append(f"\t.long\t{expr}")
                elif 0x06004000 <= val <= 0x060FFFFF:
                    sym = addr_to_sym.get(val)
                    if sym:
                        lines.append(f"\t.long\t{sym}")
                    else:
                        lines.append(f"\t.long\t0x{val:08X}")
                        unresolved_refs.append(
                            f"{obj_name} [.text+0x{off:04X}] -> 0x{val:08X} (Fuera de rangos conocidos)"
                        )
                else:
                    lines.append(f"\t.long\t0x{val:08X}")
                off += 4
                continue

            # Literal pool .short
            if off in pool_word_offsets and off + 2 <= txt_size:
                wval = struct.unpack(">H", txt_bytes[off:off + 2])[0]
                lines.append(f"\t.short\t0x{wval:04X}")
                off += 2
                continue

            if off + 2 > txt_size:
                bval = txt_bytes[off]
                lines.append(f"\t.byte\t0x{bval:02X}")
                off += 1
                continue

            wval = struct.unpack(">H", txt_bytes[off:off + 2])[0]
            entry = dis_map.get(off)
            emitted = False

            if entry and entry[0]:
                norm_inst, raw_t = entry
                parts = norm_inst.split("\t", 1)
                mnem = parts[0]
                ops = parts[1] if len(parts) > 1 else ""

                if is_branch_mnemonic(mnem):
                    m_tgt = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)$', ops.strip())
                    if m_tgt:
                        tgt = int(m_tgt.group(1), 16)
                        if tgt in local_labels:
                            lines.append(f"\t{mnem}\t{local_labels[tgt]}")
                            emitted = True
                    else:
                        lines.append(f"\t{norm_inst}")
                        emitted = True
                elif mnem == "mov.l":
                    m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*(r\d+)$', ops.strip())
                    if m_pc:
                        tgt = int(m_pc.group(1), 16)
                        reg = m_pc.group(2)
                        if tgt in pool_long_offsets and tgt in local_labels:
                            lines.append(f"\tmov.l\t{local_labels[tgt]},{reg}")
                            emitted = True
                    else:
                        lines.append(f"\t{norm_inst}")
                        emitted = True
                elif mnem == "mov.w":
                    m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*(r\d+)$', ops.strip())
                    if m_pc:
                        tgt = int(m_pc.group(1), 16)
                        reg = m_pc.group(2)
                        if tgt in pool_word_offsets and tgt in local_labels:
                            lines.append(f"\tmov.w\t{local_labels[tgt]},{reg}")
                            emitted = True
                    else:
                        lines.append(f"\t{norm_inst}")
                        emitted = True
                elif mnem == "mova":
                    m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*r0$', ops.strip())
                    if m_pc:
                        tgt = int(m_pc.group(1), 16)
                        if tgt in mova_offsets and tgt in local_labels:
                            lines.append(f"\tmova\t{local_labels[tgt]},r0")
                            emitted = True
                    else:
                        lines.append(f"\t{norm_inst}")
                        emitted = True
                else:
                    lines.append(f"\t{norm_inst}")
                    emitted = True

            if not emitted:
                reason = entry[1] if entry else "sin entrada en .dis (datos embebidos)"
                lines.append(f"\t.short\t0x{wval:04X}\t! raw: {reason}")
                raw_shorts_audit.append(f"{obj_name}.s [.text+0x{off:04X}] 0x{wval:04X} <- {reason}")

            off += 2

        lines.append("")

        # Helper para secciones binarias (.data y .rodata) con alineacion estricta a 4 bytes
        def emit_binary_section(sec_directive, align_val, start_addr, blob, sec_tag):
            if not blob:
                return
            lines.append(f"\t{sec_directive}")
            lines.append(f"\t.align {align_val}")
            bsize = len(blob)
            boff = 0
            while boff < bsize:
                caddr = start_addr + boff
                if caddr in addr_to_sym:
                    sname = addr_to_sym[caddr]
                    if sname in defined_labels:
                        sname = f"{sname}_{caddr:08X}"
                    defined_labels.add(sname)
                    lines.append(f"{sname}:")

                can_long = (boff + 4 <= bsize) and (caddr % 4 == 0)
                if can_long:
                    for mid in range(1, 4):
                        if (caddr + mid) in addr_to_sym:
                            can_long = False
                            break

                if can_long:
                    val = struct.unpack(">I", blob[boff:boff + 4])[0]
                    if val in EXTERNAL_FIXUPS:
                        expr, _ = EXTERNAL_FIXUPS[val]
                        lines.append(f"\t.long\t{expr}")
                        boff += 4
                        continue
                    if 0x06004000 <= val <= 0x060FFFFF:
                        sym = addr_to_sym.get(val)
                        if sym:
                            lines.append(f"\t.long\t{sym}")
                        else:
                            lines.append(f"\t.long\t0x{val:08X}")
                            unresolved_refs.append(
                                f"{obj_name} [{sec_tag}+0x{boff:04X}] -> 0x{val:08X} (Fuera de rangos conocidos)"
                            )
                        boff += 4
                        continue

                lines.append(f"\t.byte\t0x{blob[boff]:02X}")
                boff += 1
            lines.append("")

        # ---------------- SECCION .rodata ----------------
        for idx, (rinfo, rbytes) in enumerate(mod_rec["rod_chunks"]):
            rstart = parse_hex(rinfo["start"])
            rtag = ".rod" if idx == 0 else f".rod{idx+1}"
            emit_binary_section(".section .rodata", 2, rstart, rbytes, rtag)

        # ---------------- SECCION .data ----------------
        if mod_rec["data"] and mod_rec["dat_bytes"]:
            dstart = parse_hex(mod_rec["data"]["start"])
            emit_binary_section(".section .data", 2, dstart, mod_rec["dat_bytes"], ".dat")

        # ---------------- SECCION .bss ----------------
        bss_blocks = []
        if mod_rec["bss"]:
            bss_blocks.append(mod_rec["bss"])
        for binfo in mod_rec["bss_extra"]:
            bss_blocks.append(binfo)

        if bss_blocks:
            lines.append("\t.section .bss")
            lines.append("\t.align 2")
            for binfo in bss_blocks:
                bstart = parse_hex(binfo["start"])
                bsize = int(binfo["size"])
                pts = []
                for boff in range(bsize):
                    caddr = bstart + boff
                    if caddr in addr_to_sym:
                        pts.append((boff, caddr, addr_to_sym[caddr]))
                if not pts or pts[0][0] != 0:
                    pts.insert(0, (0, bstart, f".L_bss_{obj_name}_{bstart:08X}"))

                for i, (boff, caddr, sname) in enumerate(pts):
                    if sname in defined_labels:
                        sname = f"{sname}_{caddr:08X}"
                    defined_labels.add(sname)
                    lines.append(f"{sname}:")
                    next_off = pts[i + 1][0] if i + 1 < len(pts) else bsize
                    chunk_len = next_off - boff
                    if chunk_len > 0:
                        lines.append(f"\t.space\t{chunk_len}")
            lines.append("")

        # 6. Calcular .global estrictamente locales a este modulo
        referenced_symbols = set()
        for ln in lines:
            stripped = ln.strip()
            if stripped.startswith(".long\t"):
                expr = stripped.split("\t", 1)[1].split("!", 1)[0].strip()
                base_sym = re.split(r'[+\-]', expr)[0].strip()
                if base_sym and not base_sym.startswith("0x") and not base_sym.isdigit() and not base_sym.startswith(".L_"):
                    referenced_symbols.add(base_sym)

        exported_labels = {
            lbl for lbl in defined_labels
            if not lbl.startswith(".L_") and not is_noise_symbol(lbl) and not is_internal_static_symbol(lbl)
        }

        module_globals = sorted(exported_labels | referenced_symbols)

        header_lines = [
            "! ==========================================================",
            f"! Modulo: {obj_name}.s (Libreria: {lib_name})",
            "! ==========================================================",
            "",
        ]
        for g in module_globals:
            header_lines.append(f"\t.global\t{g}")
        if module_globals:
            header_lines.append("")

        final_lines = header_lines + lines[4:]

        with open(out_s, "w", encoding="utf-8", newline="\n") as out:
            out.write("\n".join(final_lines) + "\n")

        s_dos = f"{OUT_BASE}\\{lib_name}\\{obj_name}.s"
        o_dos = f"{OUT_BASE}\\{lib_name}\\{obj_name}.o"
        bat_lines.append(f"echo [{lib_name}/{obj_name}]")
        bat_lines.append(f"as -o {o_dos} {s_dos}")

    bat_lines.append("echo Proceso finalizado.")
    with open("ASSEMBLE.BAT", "w", encoding="ascii", errors="ignore", newline="\r\n") as bf:
        bf.write("\n".join(bat_lines) + "\n")

    unresolved_path = os.path.join(OUT_BASE, "unresolved_refs.txt")
    with open(unresolved_path, "w", encoding="utf-8") as uf:
        uf.write("\n".join(unresolved_refs) + ("\n" if unresolved_refs else ""))

    shorts_path = os.path.join(OUT_BASE, "raw_shorts_audit.txt")
    with open(shorts_path, "w", encoding="utf-8") as sf:
        sf.write("\n".join(raw_shorts_audit) + ("\n" if raw_shorts_audit else ""))

    print(f"[OK] Generados {len(modules)} archivos .s en '{OUT_BASE}/'.")
    print(f"[OK] Referencias fuera de rango: {len(unresolved_refs)} -> {unresolved_path}")
    print(f"[OK] Lineas .short emitidas: {len(raw_shorts_audit)} -> {shorts_path}")
    print("[OK] ASSEMBLE.BAT generado correctamente.")

if __name__ == "__main__":
    main()
