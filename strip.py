import os
import json
import struct

# Configuración
BIN_FILE = "RAM.BIN"          # Tu archivo binario que carga en 0x06004000
SYM_FILE = "symkind02.txt"    # Tu archivo limpio de símbolos (ADDR \t 'NOMBRE')
BASE_ADDR = 0x06004000
OUT_DIR = "brextrct"

# Definición exacta de los 35 módulos de BRender:
# (Librería, Nombre_Obj, (txt_ini, txt_fin), (data_ini, data_fin), (bss_ini, bss_fin))
MODULES = [
    # --- brfw (Framework & Core) ---
    ("brfw", "brbegin",  (0x0601C5F0, 0x0601C827), (0x0603EC80, 0x0603ECB3), None),
    ("brfw", "mem",      (0x0601CF34, 0x0601D023), None, None),
    ("brfw", "datafile", (0x0601D024, 0x0601F06F), (0x0603ECB4, 0x0603F5AF), (0x06043710, 0x0604670F)),
    ("brfw", "fileload", (0x0601F070, 0x0601F96F), None, None),
    ("brfw", "register", (0x0601F970, 0x06020337), None, None),
    ("brfw", "modsupt",  (0x06020338, 0x06020637), None, None),
    ("brfw", "regsupt",  (0x06020638, 0x06020A0B), None, None),
    ("brfw", "file",     (0x06020A0C, 0x06020B6B), None, None),
    ("brfw", "actsupt",  (0x06020B6C, 0x060217C7), None, None),
    ("brfw", "dfops",    (0x06021D54, 0x06024787), None, None),
    ("brfw", "resource", (0x06024788, 0x06024AFB), None, None),
    ("brfw", "matsuprt", (0x06024AFC, 0x06024B47), None, None),
    ("brfw", "diag",     (0x060266D0, 0x060267E7), (0x0603F5B0, 0x0603F5BF), (0x06046770, 0x060467EF)),
    ("brfw", "scratch",  (0x060267E8, 0x06026933), (0x06042BE4, 0x06042E17), None),
    ("brfw", "qsort",    (0x06026FBC, 0x06027253), None, None),
    ("brfw", "v1db",     (0x06028D58, 0x060297CF), (0x06042A88, 0x06042BE3), None),
    ("brfw", "list",     (0x06029E3C, 0x06029F90), None, None),

    # --- brmt (Math & Fixed Point) ---
    ("brmt", "fixed",    (0x0601C828, 0x0601CAF7), None, None),
    ("brmt", "angles",   (0x0601CAF8, 0x0601CF30), None, None),
    ("brmt", "transfrm", (0x060217C8, 0x06021D53), None, None),
    ("brmt", "euler",    (0x06024B48, 0x060253EF), None, None),
    ("brmt", "matrix34", (0x060253F0, 0x060266CF), None, (0x06046710, 0x0604676F)),
    ("brmt", "matmul",   (0x06026934, 0x06026FBB), None, None),
    ("brmt", "matrix4",  (0x0602837C, 0x06028D57), None, None),
    ("brmt", "fxdmath",  (0x060297D0, 0x060298E3), (0x06040A52, 0x06042A53), None),
    ("brmt", "quat",     (0x0602AAEC, 0x0602B2AB), None, None),

    # --- brpm (Pixelmaps & Fonts) ---
    ("brpm", "pmfont",   (0x06027254, 0x0602837B), (0x060408D4, 0x060408DF), None),
    ("brpm", "pmmem",    (0x060298E4, 0x06029E3B), (0x0603F5C0, 0x060408D3), None),
    ("brpm", "pmgen",    (0x06029F94, 0x0602A30F), None, None),
    ("brpm", "memloops", (0x0602A310, 0x0602A7CF), None, None),
    ("brpm", "pmtext",   (0x0602A7D0, 0x0602AAEB), None, None),

    # --- brfm (File Formats / Material Scripts) ---
    ("brfm", "scrptmat", (0x0602B2AC, 0x0602C29F), (0x06042E2C, 0x060430DB), (0x060467F0, 0x060468EF)),

    # --- brzs (Z-Sort Renderer) ---
    ("brzs", "zsbegin",  (0x0602C2A0, 0x0602C363), (0x060430DC, 0x060433B3), None),
    ("brzs", "zsrend",   (0x0602C364, 0x0602C8BF), (0x060433B4, 0x060433EB), (0x060468F0, 0x060468FB)),
    ("brzs", "onscreen", (0x0602C8C0, 0x0602C977), None, None),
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

def main():
    if not os.path.exists(BIN_FILE):
        print(f"Error: No se encuentra {BIN_FILE}")
        return

    with open(BIN_FILE, "rb") as f:
        ram_data = f.read()

    symbols = load_symbols(SYM_FILE)
    manifest = {}

    for lib_name, obj_name, txt_rng, data_rng, bss_rng in MODULES:
        lib_dir = os.path.join(OUT_DIR, lib_name)
        os.makedirs(lib_dir, exist_ok=True)

        mod_info = {
            "lib": lib_name,
            "obj": obj_name,
            "txt": None,
            "data": None,
            "bss": None,
            "exports": []
        }

        # Extraer sección .txt
        if txt_rng:
            start, end = txt_rng
            off_start = start - BASE_ADDR
            off_end = end - BASE_ADDR + 1
            chunk = ram_data[off_start:off_end]
            out_txt = os.path.join(lib_dir, f"{obj_name}.txt")
            with open(out_txt, "wb") as out:
                out.write(chunk)
            mod_info["txt"] = {"start": f"0x{start:08X}", "end": f"0x{end:08X}", "size": len(chunk)}

            # Buscar símbolos exportados en .txt
            for addr, name in symbols:
                if start <= addr <= end:
                    mod_info["exports"].append({"name": name, "section": ".txt", "addr": f"0x{addr:08X}", "offset": addr - start})

        # Extraer sección .data
        if data_rng:
            start, end = data_rng
            off_start = start - BASE_ADDR
            off_end = end - BASE_ADDR + 1
            chunk = ram_data[off_start:off_end]
            out_data = os.path.join(lib_dir, f"{obj_name}.dat")
            with open(out_data, "wb") as out:
                out.write(chunk)
            mod_info["data"] = {"start": f"0x{start:08X}", "end": f"0x{end:08X}", "size": len(chunk)}

            # Buscar símbolos exportados en .data
            for addr, name in symbols:
                if start <= addr <= end:
                    mod_info["exports"].append({"name": name, "section": ".data", "addr": f"0x{addr:08X}", "offset": addr - start})

        # Registrar sección .bss
        if bss_rng:
            start, end = bss_rng
            mod_info["bss"] = {"start": f"0x{start:08X}", "end": f"0x{end:08X}", "size": end - start + 1}
            for addr, name in symbols:
                if start <= addr <= end:
                    mod_info["exports"].append({"name": name, "section": ".bss", "addr": f"0x{addr:08X}", "offset": addr - start})

        manifest.setdefault(lib_name, []).append(mod_info)

    with open(os.path.join(OUT_DIR, "manifest.json"), "w", encoding="utf-8") as mf:
        json.dump(manifest, mf, indent=2)

    print(f"Extracción completada en '{OUT_DIR}/' ({len(MODULES)} módulos en 5 librerías).")

if __name__ == "__main__":
    main()
