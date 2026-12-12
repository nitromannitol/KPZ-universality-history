"""Rebuild the standalone article inside build/ with pdfLaTeX."""
import hashlib
import os
from pathlib import Path
import re
import subprocess


def main():
    root = Path(__file__).resolve().parent
    out = root / "build"
    out.mkdir(exist_ok=True)
    env = os.environ.copy()
    env.update(SOURCE_DATE_EPOCH="1797076800", FORCE_SOURCE_DATE="1", TZ="UTC")
    command = ["pdflatex", "-no-shell-escape", "-halt-on-error", "-file-line-error",
               "-interaction=nonstopmode", "-output-directory=build", "complete.tex"]
    aux = None
    for i in range(1, 6):
        process = subprocess.run(command, cwd=root, env=env, stdout=subprocess.PIPE,
                                 stderr=subprocess.STDOUT)
        if process.returncode:
            print(process.stdout.decode("utf-8", errors="replace")[-3000:])
            raise SystemExit(process.returncode)
        log = (out / "complete.log").read_text(encoding="utf-8", errors="replace")
        current = (out / "complete.aux").read_bytes()
        if current == aux and not re.search(r"Rerun to|rerun LaTeX|may have changed", log, re.I):
            break
        aux = current
    else:
        raise SystemExit("Cross-references did not stabilize. See build/complete.log.")
    trouble = [line for line in log.splitlines()
               if re.search(r"Warning:|Underfull|Overfull|undefined|multiply defined|Missing character", line, re.I)]
    if trouble:
        print("\n".join(trouble))
        raise SystemExit("Review the diagnostics in build/complete.log.")
    pdf = (out / "complete.pdf").read_bytes()
    print(f"{i} passes, clean build. SHA-256 of build/complete.pdf")
    print(hashlib.sha256(pdf).hexdigest())
    supplied = root / "complete.pdf"
    if supplied.is_file():
        if pdf == supplied.read_bytes():
            print("The rebuilt and supplied PDFs are byte-identical.")
        else:
            print("PDF bytes differ. Check the TeX version, fonts and build environment.")


if __name__ == "__main__":
    main()
