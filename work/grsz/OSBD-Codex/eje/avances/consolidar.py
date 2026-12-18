"""Compone cada manuscrito a partir de los capítulos auditados de esta carpeta."""
from pathlib import Path
import re
root = Path(__file__).resolve().parent

def consolidar(nombre, numeros):
    portada = (root / f"portada_{nombre}.md").read_text().rstrip()
    indice, capitulos = [], []
    for numero in numeros:
        codigo = f"{numero:02}"
        capitulo, = root.glob(f"{codigo}_*.md")
        titulo, texto = capitulo.read_text().split("\n", 1)
        assert titulo.startswith("# ")
        titulo = titulo[2:]
        indice.append(f"- [{codigo} · {titulo}](#capitulo-{codigo})")
        texto = re.sub(r"^(#+) ", r"#\1 ", texto.strip(), flags=re.M)
        capitulos.append(f'<a id="capitulo-{codigo}"></a>\n\n## [{codigo}] {titulo}\n\n{texto}')
    texto = portada + "\n\n## Capítulos de la prueba\n\n" + "\n".join(indice)
    texto += "\n\n---\n\n" + "\n\n---\n\n".join(capitulos) + "\n"
    assert texto.count("$$") % 2 == 0
    for ref in re.findall(r"\]\(([^)\s]+\.md)(?:#[^)]*)?\)", texto):
        assert (root / ref).is_file(), ref
    (root / f"manuscrito_{nombre}.md").write_text(texto)
    print(nombre, len(capitulos), "capítulos,", len(texto.split()), "palabras")

if __name__ == "__main__":
    consolidar("7_9", [7, 8, 1, 3, 4, 5, 2, 6])
    consolidar("9_11", [7, 8, 1, 3, 4, 5, 2, 6, 10, 12, 13, 14, 15, 16, 17])
    consolidar("6_7", [7, 8, 1, 3, 4, 5, 2, 6, 10, 12, 13, 14, 15, 16, 17, 18, 20, 21, 22, 23, 24, 25, 26])
