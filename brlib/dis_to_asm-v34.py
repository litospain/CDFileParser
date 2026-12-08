import os
import re
import json
import struct

MANIFEST_PATH = os.path.join("brextrct", "manifest.json")
SYM_PATH = "symkind02.txt"
OUT_BASE = "brasm"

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

def swap_endian_16(data):
    swapped = bytearray(data)
    for i in range(0, len(swapped) - 1, 2):
        swapped[i], swapped[i + 1] = swapped[i + 1], swapped[i]
    return bytes(swapped)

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
                    name = sanitize_sym(parts[1])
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
    return mnem in ("bf", "bf.s", "bt", "bt.s", "bra", "bsr")

def is_delayed_branch(mnem):
    return mnem in ("bf.s", "bt.s", "bra", "bsr", "jmp", "jsr", "braf", "bsrf", "rts", "rte")

def decode_sh2_word(word):
    if word == 0x0009:
        return "nop"
    if word == 0x000B:
        return "rts"
    if word == 0x002B:
        return "rte"
    if word == 0x0008:
        return "clrt"
    if word == 0x0018:
        return "sett"
    if word == 0x0028:
        return "clrmac"
    if (word & 0xF000) == 0xE000:
        rn = (word >> 8) & 0xF
        imm = word & 0xFF
        if imm & 0x80:
            imm -= 256
        return f"mov\t#{imm},r{rn}"
    if (word & 0xF000) == 0x7000:
        rn = (word >> 8) & 0xF
        imm = word & 0xFF
        if imm & 0x80:
            imm -= 256
        return f"add\t#{imm},r{rn}"
    if (word & 0xF00F) == 0x6003:
        rn = (word >> 8) & 0xF
        rm = (word >> 4) & 0xF
        return f"mov\tr{rm},r{rn}"
    return None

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
                        mod_rec["txt_bytes"] = swap_endian_16(tf.read())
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
                rbytes = b""
                if os.path.exists(rpath):
                    with open(rpath, "rb") as rf:
                        rbytes = rf.read()
                mod_rec["rod_chunks"].append((rinfo, rbytes))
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
                ename = sanitize_sym(exp["name"])
                if ename and addr not in addr_to_sym:
                    addr_to_sym[addr] = ename

            modules.append(mod_rec)

    ranges.sort(key=lambda x: x[0])

    def find_range_for_addr(addr):
        for s, e, mrec, sec, idx in ranges:
            if s <= addr <= e:
                return (s, e, mrec, sec, idx)
        return None

    # Primera pasada: detectar todas las referencias a direcciones dentro de secciones
    # que no tienen simbolo global todavia, y auto-exportarlas como _L_<mod>_<sec>_<off>
    auto_exports = {}  # (obj_name, sec, idx, off) -> sym_name
    used_global_names = set(addr_to_sym.values())

    def ensure_symbol_for_addr(addr):
        if addr in addr_to_sym:
            return addr_to_sym[addr]
        hit = find_range_for_addr(addr)
        if not hit:
            return None
        s, e, mrec, sec, idx = hit
        off = addr - s
        sec_tag = sec if idx == 0 else f"{sec}{idx+1}"
        base_name = f"_L_{mrec['obj']}_{sec_tag}_{off:04X}"
        cand = base_name
        if cand in used_global_names:
            cand = f"{base_name}_{addr:08X}"
        used_global_names.add(cand)
        addr_to_sym[addr] = cand
        auto_exports[(mrec["obj"], sec, idx, off)] = cand
        return cand

    # Escanear pools de .txt, .dat y .rod en busca de punteros 0x06004000..0x060FFFFF
    for mod_rec in modules:
        # Escanear words largos alineados y no alineados de 4 bytes en .txt (pools), .dat y .rod
        tb = mod_rec["txt_bytes"]
        for off in range(0, len(tb) - 3, 2):
            val = struct.unpack(">I", tb[off:off + 4])[0]
            if 0x06004000 <= val <= 0x060FFFFF:
                ensure_symbol_for_addr(val)

        db = mod_rec["dat_bytes"]
        for off in range(0, len(db) - 3, 4):
            val = struct.unpack(">I", db[off:off + 4])[0]
            if 0x06004000 <= val <= 0x060FFFFF:
                ensure_symbol_for_addr(val)

        for rinfo, rb in mod_rec["rod_chunks"]:
            for off in range(0, len(rb) - 3, 4):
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

        # Expandir slots desde raw_dis
        dis_map = {}      # off -> (inst_str, raw_comment)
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

        # Completar delay slots de rts/rte/etc. si quedaron sin entrada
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

        # Identificar literal pools (.long y .word) referenciados desde instrucciones
        pool_long_offsets = set()
        pool_word_offsets = set()
        mova_offsets = set()
        branch_targets = set()

        # Recopilar etiquetas de simbolos globales/auto-exportados dentro de .txt
        txt_sym_by_off = {}
        for off in range(txt_size):
            addr = txt_start + off
            if addr in addr_to_sym:
                txt_sym_by_off[off] = addr_to_sym[addr]

        for off, (norm_inst, raw_t) in dis_map.items():
            if not norm_inst:
                continue
            parts = norm_inst.split("\t", 1)
            mnem = parts[0]
            ops = parts[1] if len(parts) > 1 else ""

            if is_branch_mnemonic(mnem):
                m_tgt = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)$', ops.strip())
                if m_tgt:
                    tgt = int(m_tgt.group(1), 16)
                    if 0 <= tgt < txt_size and (tgt % 2 == 0):
                        branch_targets.add(tgt)
            elif mnem == "mov.l":
                m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*(r\d+)$', ops.strip())
                if m_pc:
                    tgt = int(m_pc.group(1), 16)
                    base_pc = (off & ~3) + 4
                    disp = tgt - base_pc
                    if 0 <= disp <= 1020 and (tgt % 4 == 0) and (tgt + 4 <= txt_size):
                        pool_long_offsets.add(tgt)
            elif mnem == "mov.w":
                m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*(r\d+)$', ops.strip())
                if m_pc:
                    tgt = int(m_pc.group(1), 16)
                    base_pc = off + 4
                    disp = tgt - base_pc
                    if 0 <= disp <= 510 and (tgt % 2 == 0) and (tgt + 2 <= txt_size):
                        pool_word_offsets.add(tgt)
            elif mnem == "mova":
                m_pc = re.match(r'^(0x[0-9a-fA-F]+|[0-9a-fA-F]+)\s*,\s*r0$', ops.strip())
                if m_pc:
                    tgt = int(m_pc.group(1), 16)
                    base_pc = (off & ~3) + 4
                    disp = tgt - base_pc
                    if 0 <= disp <= 1020 and (tgt % 4 == 0) and (tgt < txt_size):
                        mova_offsets.add(tgt)

        # Cualquier simbolo de datos dentro de .txt (tablas static) tambien marca pool si esta alineado
        for off, sname in txt_sym_by_off.items():
            if off not in dis_map and (off % 4 == 0) and (off + 4 <= txt_size):
                pool_long_offsets.add(off)

        # Marcar todos los bytes cubiertos por pool_long y pool_word
        pool_covered = set()
        for p in sorted(pool_long_offsets):
            for b in range(p, min(p + 4, txt_size)):
                pool_covered.add(b)
        for p in sorted(pool_word_offsets):
            if p not in pool_covered and (p + 1) not in pool_covered:
                pool_covered.add(p)
                if p + 1 < txt_size:
                    pool_covered.add(p + 1)
            else:
                pool_word_offsets.discard(p)

        # Validar que los branch_targets no caigan dentro de un pool ni en un delay slot
        valid_branch_targets = {
            t for t in branch_targets
            if t not in pool_covered and t not in slot_offsets
        }

        # Preparar etiquetas locales y globales deduplicadas
        defined_labels = set()
        local_labels = {}  # off -> label_name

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

        for off in sorted(pool_long_offsets | pool_word_offsets | mova_offsets):
            if off not in local_labels:
                register_label(off, f".L_pool_{off:04X}", txt_start + off)

        # Generar lineas del archivo .s
        lines = []
        lines.append("! ==========================================================")
        lines.append(f"! Modulo: {obj_name}.s (Libreria: {lib_name})")
        lines.append("! ==========================================================")
        lines.append("")

        # Declaraciones .global ordenadas y sin duplicados
        global_decls = sorted(used_global_names)
        for g in global_decls:
            lines.append(f"\t.global\t{g}")
        lines.append("")

        # ---------------- SECCION .text ----------------
        if txt_size > 0:
            lines.append("\t.section .text")
            lines.append("\t.align 1")
            off = 0
            while off < txt_size:
                if off in local_labels:
                    lines.append(f"{local_labels[off]}:")

                if off in pool_long_offsets and off + 4 <= txt_size:
                    val = struct.unpack(">I", txt_bytes[off:off + 4])[0]
                    if 0x06004000 <= val <= 0x060FFFFF:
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
                                lbl = local_labels[tgt]
                                if re.fullmatch(r'\.?[A-Za-z_][A-Za-z0-9_.$]*', lbl):
                                    lines.append(f"\t{mnem}\t{lbl}")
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

                if not emitted:
                    reason = entry[1] if entry else "sin entrada en .dis (datos embebidos)"
                    lines.append(f"\t.short\t0x{wval:04X}\t! raw: {reason}")
                    raw_shorts_audit.append(f"{obj_name}.s [.text+0x{off:04X}] 0x{wval:04X} <- {reason}")

                off += 2
            lines.append("")

        # Helper para emitir secciones binarias (.data y .rodata) con resolucion de punteros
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

                # Verificar si los proximos 4 bytes forman un puntero valido dentro de 0x06004000..0x060FFFFF
                can_long = (boff + 4 <= bsize)
                if can_long:
                    # No cruzar otro simbolo definido en medio de los 4 bytes
                    for mid in range(1, 4):
                        if (caddr + mid) in addr_to_sym:
                            can_long = False
                            break

                if can_long:
                    val = struct.unpack(">I", blob[boff:boff + 4])[0]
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
                # Recoger simbolos dentro de este bloque .bss ordenados por offset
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

        with open(out_s, "w", encoding="utf-8", newline="\n") as out:
            out.write("\n".join(lines) + "\n")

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

    audit_path = os.path.join(OUT_BASE, "raw_shorts_audit.txt")
    with open(audit_path, "w", encoding="utf-8") as af:
        af.write("\n".join(raw_shorts_audit) + ("\n" if raw_shorts_audit else ""))

    print(f"[OK] Modulos procesados: {len(modules)}")
    print(f"[OK] Etiquetas internas auto-exportadas entre modulos: {len(auto_exports)}")
    print(f"[INFO] Referencias sin resolver: {len(unresolved_refs)} -> {unresolved_path}")
    print(f"[INFO] Lineas raw .short auditadas: {len(raw_shorts_audit)} -> {audit_path}")
    print("[OK] ASSEMBLE.BAT generado correctamente.")

if __name__ == "__main__":
    main()
