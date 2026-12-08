import os
import json

BIN_FILE = "RAM.BIN"
SYM_FILE = "symkind02.txt"
BASE_ADDR = 0x06004000
OUT_DIR = "brextrct"

MODULES = [
    ("brfw", "brbegin",  (0x0601C5F0, 0x0601C827), (0x0603EC80, 0x0603ECB3), (0x0605DB64, 0x0605E697), [(0x0603EB48, 0x0603EC7F), (0x0601C4D0, 0x0601C5EF)]),
    ("brfw", "mem",      (0x0601CF34, 0x0601D023), None, None, []),
    ("brfw", "datafile", (0x0601D024, 0x0601F06F), (0x0603ECB4, 0x0603F5AF), (0x06043710, 0x0604670F), [(0x06010628, 0x06010633)]),
    ("brfw", "fileload", (0x0601F070, 0x0601F96F), None, None, []),
    ("brfw", "register", (0x0601F970, 0x06020337), None, None, []),
    ("brfw", "modsupt",  (0x06020338, 0x06020637), None, None, []),
    ("brfw", "regsupt",  (0x06020638, 0x06020A0B), None, None, []),
    ("brfw", "file",     (0x06020A0C, 0x06020B6B), None, None, []),
    ("brfw", "actsupt",  (0x06020B6C, 0x060217C7), None, None, []),
    ("brfw", "dfops",    (0x06021D54, 0x06024787), None, None, []),
    ("brfw", "resource", (0x06024788, 0x06024AFB), None, None, []),
    ("brfw", "matsuprt", (0x06024AFC, 0x06024B47), None, None, []),
    ("brfw", "diag",     (0x060266D0, 0x060267E7), (0x0603F5B0, 0x0603F5BF), (0x06046770, 0x060467EF), []),
    ("brfw", "scratch",  (0x060267E8, 0x06026933), (0x06042BE4, 0x06042E17), None, []),
    ("brfw", "qsort",    (0x06026FBC, 0x06027253), None, None, []),
    ("brfw", "v1db",     (0x06028D58, 0x060297CF), (0x06042A88, 0x06042BE3), None, [(0x06042A54, 0x06042A87)]),
    ("brfw", "list",     (0x06029E3C, 0x06029F90), None, None, []),
    ("brmt", "fixed",    (0x0601C828, 0x0601CAF7), None, None, []),
    ("brmt", "angles",   (0x0601CAF8, 0x0601CF30), None, None, []),
    ("brmt", "transfrm", (0x060217C8, 0x06021D53), None, None, []),
    ("brmt", "euler",    (0x06024B48, 0x060253EF), None, None, []),
    ("brmt", "matrix34", (0x060253F0, 0x060266CF), None, (0x06046710, 0x0604676F), []),
    ("brmt", "matmul",   (0x06026934, 0x06026FBB), None, None, []),
    ("brmt", "matrix4",  (0x0602837C, 0x06028D57), None, None, []),
    ("brmt", "fxdmath",  (0x060297D0, 0x060298E3), (0x06040A52, 0x06042A53), None, []),
    ("brmt", "quat",     (0x0602AAEC, 0x0602B2AB), None, None, []),
    ("brpm", "pmfont",   (0x06027254, 0x0602837B), (0x060408D4, 0x060408DF), None, [(0x060408E0, 0x06040A51)]),
    ("brpm", "pmmem",    (0x060298E4, 0x06029E3B), (0x0603F5C0, 0x060408D3), None, []),
    ("brpm", "pmgen",    (0x06029F94, 0x0602A30F), None, None, []),
    ("brpm", "memloops", (0x0602A310, 0x0602A7CF), None, None, []),
    ("brpm", "pmtext",   (0x0602A7D0, 0x0602AAEB), None, None, []),
    ("brfm", "scrptmat", (0x0602B2AC, 0x0602C29F), (0x06042E2C, 0x060430DB), (0x060467F0, 0x060468EF), [], [(0x0605AD38, 0x0605AD47)]),
    ("brzs", "zsbegin",  (0x0602C2A0, 0x0602C363), (0x060430DC, 0x060433B3), (0x0605E69C, 0x0605E89B), []),
    ("brzs", "zsrend",   (0x0602C364, 0x0602C8BF), (0x060433B4, 0x060433EB), (0x060468F0, 0x060468FB), []),
    ("brzs", "onscreen", (0x0602C8C0, 0x0602C977), None, None, []),
]

def load_symbols(sym_path):
    symbols = []
    if not os.path.exists(sym_path):
        return symbols
    with open(sym_path, "r", encoding="utf-8", errors="ignore") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            parts = line.split("\t")
            if len(parts) >= 2:
                addr = int(parts[0], 16)
                name = parts[1].strip("'\"")
                symbols.append((addr, name))
    return symbols

def swap_endian_16(data):
    swapped = bytearray(data)
    for i in range(0, len(swapped) - 1, 2):
        swapped[i], swapped[i + 1] = swapped[i + 1], swapped[i]
    return bytes(swapped)

def main():
    if not os.path.exists(BIN_FILE):
        print(f"Error: No se encuentra {BIN_FILE}")
        return

    with open(BIN_FILE, "rb") as f:
        ram_data = f.read()

    symbols = load_symbols(SYM_FILE)
    manifest = {}

    for entry in MODULES:
        lib_name, obj_name, txt_rng, data_rng, bss_rng, rod_list = entry[:6]
        bss_extra_list = entry[6] if len(entry) > 6 else []

        lib_dir = os.path.join(OUT_DIR, lib_name)
        os.makedirs(lib_dir, exist_ok=True)

        mod_info = {
            "lib": lib_name,
            "obj": obj_name,
            "txt": None,
            "data": None,
            "rodata": [],
            "bss": None,
            "bss_extra": [],
            "exports": []
        }

        if txt_rng:
            start, end = txt_rng
            off_start = start - BASE_ADDR
            off_end = end - BASE_ADDR + 1
            chunk = swap_endian_16(ram_data[off_start:off_end])
            out_txt = os.path.join(lib_dir, f"{obj_name}.txt")
            with open(out_txt, "wb") as out:
                out.write(chunk)
            mod_info["txt"] = {"start": f"0x{start:08X}", "end": f"0x{end:08X}", "size": len(chunk)}
            for addr, name in symbols:
                if start <= addr <= end:
                    mod_info["exports"].append({
                        "name": name,
                        "section": ".txt",
                        "addr": f"0x{addr:08X}",
                        "offset": addr - start
                    })

        for idx, (r_start, r_end) in enumerate(rod_list):
            off_start = r_start - BASE_ADDR
            off_end = r_end - BASE_ADDR + 1
            chunk = ram_data[off_start:off_end]
            ext = "rod" if idx == 0 else f"rod{idx+1}"
            out_rod = os.path.join(lib_dir, f"{obj_name}.{ext}")
            with open(out_rod, "wb") as out:
                out.write(chunk)
            mod_info["rodata"].append({
                "file": f"{obj_name}.{ext}",
                "start": f"0x{r_start:08X}",
                "end": f"0x{r_end:08X}",
                "size": len(chunk)
            })
            for addr, name in symbols:
                if r_start <= addr <= r_end:
                    mod_info["exports"].append({
                        "name": name,
                        "section": ".rodata",
                        "addr": f"0x{addr:08X}",
                        "offset": addr - r_start
                    })

        if data_rng:
            start, end = data_rng
            off_start = start - BASE_ADDR
            off_end = end - BASE_ADDR + 1
            chunk = ram_data[off_start:off_end]
            out_data = os.path.join(lib_dir, f"{obj_name}.dat")
            with open(out_data, "wb") as out:
                out.write(chunk)
            mod_info["data"] = {"start": f"0x{start:08X}", "end": f"0x{end:08X}", "size": len(chunk)}
            for addr, name in symbols:
                if start <= addr <= end:
                    mod_info["exports"].append({
                        "name": name,
                        "section": ".data",
                        "addr": f"0x{addr:08X}",
                        "offset": addr - start
                    })

        if bss_rng:
            start, end = bss_rng
            mod_info["bss"] = {"start": f"0x{start:08X}", "end": f"0x{end:08X}", "size": end - start + 1}
            for addr, name in symbols:
                if start <= addr <= end:
                    mod_info["exports"].append({
                        "name": name,
                        "section": ".bss",
                        "addr": f"0x{addr:08X}",
                        "offset": addr - start
                    })

        for b_start, b_end in bss_extra_list:
            mod_info["bss_extra"].append({
                "start": f"0x{b_start:08X}",
                "end": f"0x{b_end:08X}",
                "size": b_end - b_start + 1
            })
            for addr, name in symbols:
                if b_start <= addr <= b_end:
                    mod_info["exports"].append({
                        "name": name,
                        "section": ".bss",
                        "addr": f"0x{addr:08X}",
                        "offset": addr - b_start
                    })

        manifest.setdefault(lib_name, []).append(mod_info)

    with open(os.path.join(OUT_DIR, "manifest.json"), "w", encoding="utf-8") as mf:
        json.dump(manifest, mf, indent=2)

    print("Extracción v3 (.txt + .rod + .dat + .bss) completada en 'brextrct/'.")

if __name__ == "__main__":
    main()
