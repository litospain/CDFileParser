import os

IN_DIR = "brasm"
OUT_FILE = "all_asm.txt"

LIBS = ["brfw", "brmt", "brpm", "brfm", "brzs"]

def main():
    if not os.path.isdir(IN_DIR):
        print(f"[ERROR] No se encuentra la carpeta '{IN_DIR}'.")
        return

    count = 0
    with open(OUT_FILE, "w", encoding="utf-8", newline="\n") as out:
        for lib in LIBS:
            lib_path = os.path.join(IN_DIR, lib)
            if not os.path.isdir(lib_path):
                continue
            for fname in sorted(os.listdir(lib_path)):
                if not fname.lower().endswith(".s"):
                    continue
                fpath = os.path.join(lib_path, fname)
                rel_path = f"{lib}/{fname}"
                out.write(f"! ==========================================================\n")
                out.write(f"! ARCHIVO: {rel_path}\n")
                out.write(f"! ==========================================================\n")
                with open(fpath, "r", encoding="utf-8", errors="ignore") as f:
                    content = f.read()
                out.write(content)
                if not content.endswith("\n"):
                    out.write("\n")
                out.write("\n")
                count += 1

    print(f"[OK] {count} archivos .s concatenados en '{OUT_FILE}'.")

if __name__ == "__main__":
    main()
