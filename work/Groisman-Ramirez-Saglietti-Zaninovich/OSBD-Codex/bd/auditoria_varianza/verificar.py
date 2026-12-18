"""Revisión reproducible de archivos, referencias, índice y salida. Usar Python 3 con pypdf."""
import hashlib
import re
from pathlib import Path
from collections import Counter
import sys
import subprocess
from pypdf import PdfReader

BD = Path(__file__).resolve().parents[1]
OUT = BD / "auditoria_varianza"
TMP = BD / "tmp" / "articulo"
name = "Prueba_varianza_sublineal"
markdown, tex = [(OUT / f"{name}.{ext}").read_text() for ext in ("md", "tex")]
log = (TMP / f"{name}.log").read_text(errors="replace")
issues = [l for l in log.splitlines() if re.search(
    "Warning:|Overfull|Missing character|undefined references|multiply defined|^!", l, flags=re.I)]
assert not issues, issues[:10]
tags = re.findall(r"\\tag\{([^}]+)\}", tex)
assert tags == re.findall(r"\\tag\{([^}]+)\}", markdown)
assert not [x for x, n in Counter(tags).items() if n > 1]
nums = sorted(int(x) for x in tags if x.isdecimal())
assert nums == list(range(1, max(nums)+1))
reader = PdfReader(OUT / f"{name}.pdf")
pages = [p.extract_text() for p in reader.pages]
assert all(len(s) > 110 for s in pages)
def flatten(items):
    for v in items:
        if isinstance(v, list):
            yield from flatten(v)
        else:
            yield v

links = list(flatten(reader.outline))
assert [e.title for e in links] == re.findall(r"^#{2,3} (.+)$", markdown, flags=re.M)
for entry in links:
    page = reader.get_destination_page_number(entry)
    assert isinstance(page, int) and 0 <= page < len(pages)
for url in re.findall(r"\]\((https?://[^)]+)\)", markdown):
    assert url in tex
print(f"PDF de {len(pages)} páginas, {len(links)} marcadores, {len(tags)} fórmulas numeradas.")
print("Fuentes coinciden, índice legible, sin desbordes ni advertencias de TeX.")
if "--render" in sys.argv:
    from PIL import Image
    subprocess.run(["pdftoppm", "-png", "-r", "92", str(OUT / (name + ".pdf")),
                    str(TMP / "render")], check=True)
    for i in range(0, len(pages), 15):
        panel = Image.new("RGB", (1160, 981), "#D8DEE4")
        for j in range(min(15, len(pages)-i)):
            path = TMP / ("render-" + str(i+j+1).zfill(len(str(len(pages)))) + ".png")
            img = Image.open(path).convert("RGB")
            img.thumbnail((226,321))
            panel.paste(img, (232*(j%5),327*(j//5)))
        panel.save(TMP / f"panel{i}.jpg", quality=88)
    print("Renders de control en tmp/articulo/.")

sources = sorted(p for p in OUT.iterdir() if p.suffix in (".py",".md",".tex",".pdf"))
(OUT / "SHA256.txt").write_text("".join(hashlib.sha256(p.read_bytes()).hexdigest()+
    "  "+str(p.relative_to(BD))+"\n" for p in sources))

