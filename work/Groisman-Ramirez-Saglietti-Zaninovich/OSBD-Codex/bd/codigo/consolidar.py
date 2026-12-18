"""Crea el consolidado Markdown y LaTeX en bd/manuscritos desde las notas dictaminadas."""
from pathlib import Path
import re
import hashlib
import sys
import os
import subprocess
import shutil

BD = Path(__file__).resolve().parents[1]
OUT = BD / "manuscritos"
TMP = BD / "tmp" / "pdfs"
TMP.mkdir(parents=True, exist_ok=True)
PREFIX = "BD_bilateral"
EDITION = "2.7"
PUBLISHED = "001 002 003 003b 004 005 006 007 008 009 010 011 012 013 014 015 016 017 018 019 020 021 022 023 024 025 026 027 028 029 030 031 032 033 034 035 036 037 038 039 040 041 042 043 044 045 046 047 048 049 050 051 052 053 054 055 056 057 058 059 060 061 062 063 064 065 066 067 068 069 070 071 072 073 074 075 076 077 078 079 080 081 082 083 084 085 086 087 088 089 090 091 092 093 094 095 096 097 098 099 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 124 125 126 127 128 129 130 131 132 133 134 135 136 137 138 139 140 141 142 143 144 145 146 147".split()
SOURCES = [OUT / "Resumen.md", OUT / "Mapa.md"]
for code in PUBLISHED:
    path, = (BD / "avances").glob(code + "_*.md")
    assert (BD / "revisiones" / f"{code}.md").exists()
    SOURCES.append(path)
SOURCES.append(BD / "avances" / "transferencia.md")
intro = (BD / "codigo" / "portada.tex").read_text().replace("@EDICION@", EDITION)


def escape_text(txt):
    return re.sub(r'[&#%_{}]', lambda m: "\\" + m.group(), txt).replace("~", r"\textasciitilde{}")


def render(txt):
    chunks = []
    pos = 0
    token = r'\$[^\n$]+\$|[\x60][^\x60]+[\x60]|\*\*.+?\*\*|\[[^]]+\]\(https?://[^)]+\)'
    for m in re.finditer(token, txt):
        t = m.group()
        chunks.append(escape_text(txt[pos:m.start()]))
        if t[0] == "$":
            chunks.append(t)
        elif t[0] == "*":
            chunks.append(r"\enf{" + render(t[2:-2]) + "}")
        elif t[0] == "[":
            label, href = t[1:-1].split("](")
            chunks.append(r"\href{" + href + "}{" + render(label) + "}")
        else:
            chunks.append(r"\refcode{" + t[1:-1] + "}")
        pos = m.end()
    chunks.append(escape_text(txt[pos:]))
    return "".join(chunks)


def latex(s, label, title, toc):
    lines = [r"\capitulo{" + label + "}{" + render(title) + "}{" + render(toc) + "}"]
    for j, block in enumerate(s.split("$$")):
        if j % 2:
            block = block.replace(r"{j\choose m}", r"\binom{j}{m}")
            block = block.replace(r"{\rm diádico}", r"\text{diádico}").replace(r"\mathrm{óptima}", r"\text{óptima}")
            if block.strip().startswith(r"m=\rho^{1/10000}"):
                block = (r"\begin{gathered}" + block.replace(r"r_+=R(c+d_0),\quad",r"r_+=R(c+d_0),\\") + r"\end{gathered}")
            if r"\tag{561}" in block:
                block = (r"\begin{gathered}" + block.replace(r"\mathcal T_A,",
                        r"\mathcal T_A,\\").replace(r"\tag{561}", r"\end{gathered}\tag{561}"))
            if block.strip().startswith(r"r(j,d,q)=-\log"):
                block = r"\begin{gathered}" + block.replace(r"\text{ hay una lista", r"\\\text{hay una lista") + r"\end{gathered}"
            lines += [r"\begin{equation*}", block.strip(), r"\end{equation*}"]
            continue
        for line in block.strip("\n").splitlines():
            if line.startswith("## "):
                lines += [r"\Needspace{5\baselineskip}", r"\section*{" + render(line[3:]) + "}"]
                if (line == "## Eje" and label == "Apéndice") or line in ("## Una potencia sin activar los contactos", "## Dos colas y una ventana espacial", "## De la varianza al defecto de una losa", "## Cómo se estima el sesgo desde dos orígenes", "## Una vía alternativa al centrado y la forma", "## Centrado, ventanas y dirección vertical", "## Pérdidas grandes y última marca", "## Tasas de déficit y accesibilidad", "## El núcleo a escala adaptada", "## Empates y acoplamiento de separaciones", "## Del equilibrio a los exponentes", "## Uniformidad en dirección y precisión del equilibrio", "## Apertura angular, perfiles y recorridos", "## Revisiones de las extensiones", "## Dictámenes de la primera parte", "## El paisaje y las tres leyes", "## Identificación del campo y de las leyes", "## Dictámenes de universalidad", "## Dictámenes de la segunda parte", "## Potencia y escalas adaptadas", "## Fluctuaciones según la pendiente", "## Equilibrio y escala de los caminos", "## Perfiles locales y ruido de Poisson", "## Las ventanas de los extremos", "## El núcleo y los recorridos", "## Discrepancias y regularidad conjunta", "## Pendientes típicas sin pérdidas logarítmicas"):
                    lines.insert(-2, r"\newpage")
            elif line.startswith("* "):
                lines.append(r"\hspace{4pt}\textcolor{teal}{\textbullet}\enspace " + render(line[2:]))
            elif line.startswith("### "):
                lines.append(r"\subsection*{" + render(line[4:]) + "}")
            elif re.match(r"\d+ de diciembre de 2026, versión", line):
                line = re.sub(r"(?<![\x60])(?:\.\./(eje/)?avances|revisiones|prueba_kpz/(?:fuentes|controles))/[\w./-]+\.md\b", lambda m: chr(96) + m.group() + chr(96), line)
                lines.append(r"{\small\color{muted}" + render(line) + r"\par}")
            else:
                if line.startswith("**Eliminar bloques desmesurados."):
                    lines.append(r"\begingroup\tolerance=8000\hbadness=8000 " + render(line) + r"\par\endgroup")
                    continue
                lines.append(render(line))
    if label == "Nota 003b":
        lines[0] = lines[0].replace(r"\capitulo{Nota 003b}", r"\par\vspace{13pt}\phantomsection\markboth{Notas 003 y 003b}{Notas 003 y 003b}\capitulocont{Nota 003b}")
    if label in ("Resultado principal", "Guía de lectura", "Nota 001", "Nota 014", "Nota 035", "Nota 043", "Nota 046", "Nota 048", "Nota 054", "Nota 055", "Nota 068", "Nota 098", "Nota 101", "Nota 106", "Nota 111", "Nota 119", "Nota 120"):
        lines.insert(1, r"\begingroup\setlength{\parskip}{3pt plus .4pt minus 1pt}\fontsize{10.55}{12.95}\selectfont")
        if label in ("Nota 035", "Nota 043", "Nota 046", "Nota 048", "Nota 054", "Nota 055", "Nota 068", "Nota 119"):
            lines.insert(2, r"\setlength{\abovedisplayskip}{4pt}\setlength{\belowdisplayskip}{4pt}\titlespacing*{\section}{0pt}{8pt}{2pt}")
        if label in ("Nota 048", "Nota 055"):
            lines.insert(3, r"\fontsize{10.2}{11.85}\selectfont\setlength{\parskip}{2.5pt}")
        lines.append(r"\par\endgroup")
    return "\n".join(lines) + "\n"


# Grupos de lectura, incluidos en ambos índices sin alterar los marcadores del PDF.
GROUPS = {
    "resumen": ("Resultados y dependencias", False),
    "nota-001": ("Varianza del plano y forma de crecimiento", False),
    "nota-010": ("Semilla y concentración", False),
    "nota-016": ("Geometría de los óptimos y fluctuaciones", False),
    "nota-022": ("Contactos, corriente y atracción", True),
    "nota-030": ("Franjas y escalas según la pendiente", False),
    "nota-037": ("El núcleo y los perfiles de equilibrio", False),
    "nota-044": ("Traslación y discrepancias", True),
    "nota-047": ("Regularidad del núcleo y de los recorridos", False),
    "nota-051": ("Módulo vertical y ley de las discrepancias", False),
    "nota-053": ("De los contactos a las potencias puras", False),
    "nota-058": ("Desviaciones y confinamiento de caminos", False),
    "nota-061": ("Regularidad a escala de potencia", False),
    "nota-062": ("Presión negativa y déficits grandes", True),
    "nota-067": ("Semilla con desplazamiento impuesto", False),
    "nota-070": ("Desviaciones y centrado", False),
    "nota-075": ("Llegadas, ventanas e incrementos", False),
    "nota-079": ("Varianza y geometría en la vertical", False),
    "nota-083": ("Contactos, potencia y escalas adaptadas", True),
    "nota-089": ("Varianza y geometría a escala adaptada", False),
    "nota-093": ("Empates y geometría de caminos", False),
    "nota-099": ("Acoplamiento de dos grupos de destinos", False),
    "nota-102": ("Respuesta espacial y comparación de dos medidas", True),
    "nota-106": ("Equilibrio browniano, curvatura y exponentes", False),
    "nota-110": ("Geodésicas y escalas por secantes", False),
    "nota-113": ("Transiciones e identificación del paisaje", False),
    "nota-119": ("Convergencia conjunta, recorridos y leyes de altura", False),
    "nota-122": ("Empates y módulos en las ventanas", True),
    "nota-126": ("Perfil completo y velocidades interiores", False),
    "nota-129": ("Colas y rutas con déficit controlado", False),
    "nota-132": ("Centrado y forma a partir de los orígenes", False),
    "nota-137": ("Pisos de varianza y concentración espacial", True),
    "nota-143": ("Mejora de potencia antes de los contactos", False),
    "nota-146": ("Cola izquierda y ventana del plano", False),
    "fuentes": ("Notas de referencia y controles", False),
}


def assemble():
    body = []
    titles = []
    bodies = []
    anchors = []
    for number, source in enumerate(SOURCES):
        first, rest = source.read_text().split("\n", 1)
        assert first.startswith("# ") and rest.count("$") % 2 == 0
        assert not any(line.strip() == "$" for line in rest.splitlines()), source
        toc = title = first[2:].strip().replace("$2/5$", "2/5")
        if source.name.startswith("086_"):
            rest = rest.replace(", candidata para revisión", "", 1)
        if " · " in title:
            code, title = title.split(" · ", 1)
            toc = code + " · " + title
            label, anchor = "Nota " + code, "nota-" + code
        elif number == 0:
            label, anchor = "Resultado principal", "resumen"
        elif number == 1:
            label, anchor = "Guía de lectura", "mapa"
        else:
            label, anchor = "Apéndice", "fuentes"
        if anchor in GROUPS:
            group, next_page = GROUPS[anchor]
            if next_page:
                body.append(r"\addtocontents{toc}{\protect\hojaindice}")
            body.append(r"\addtocontents{toc}{\protect\grupoindice{" + render(group) + "}}")
        body.append(latex(rest, label, title, toc))
        anchors.append(anchor)
        titles.append(toc)
        bodies.append('<a id="' + anchor + '"></a>\n\n' + source.read_text().strip())
    md = ["# Deposición balística bilateral", "", "## Fluctuaciones y forma de crecimiento",
          "", "KPZ Universality · Manuscrito de investigación · Edición " + EDITION, "", "## Índice", ""]
    for name, anchor in zip(titles, anchors):
        if anchor in GROUPS:
            md += ["", "### " + GROUPS[anchor][0], ""]
        md.append("- [" + name + "](#" + anchor + ")")
    (OUT / (PREFIX + ".md")).write_text("\n".join(md) + "\n\n" + "\n\n".join(bodies) + "\n")
    (OUT / (PREFIX + ".tex")).write_text(intro + "\n" + "\n".join(body) + "\n\\end{document}\n")


def compile_pdf():
    env = os.environ.copy()
    # Fecha fija de la primera edición. El directorio de auxiliares está bajo bd.
    env.update(SOURCE_DATE_EPOCH="1797282000", FORCE_SOURCE_DATE="1",
               TEXMFVAR=str(TMP / "texmf-var"), TEXMFCONFIG=str(TMP / "texmf-config"),
               TMPDIR=str(TMP))
    for iteration in range(3):
        line = ["pdflatex", "-no-shell-escape", "-interaction=nonstopmode", "-file-line-error",
                "-halt-on-error", "-output-directory=" + str(TMP), PREFIX + ".tex"]
        p = subprocess.run(line, cwd=OUT, capture_output=True, env=env)
        log = p.stdout.decode("utf8", errors="replace")
        (TMP / f"pasada-{iteration+1}.txt").write_text(log)
        if p.returncode:
            print(log[-2200:])
            sys.exit(p.returncode)
    print("\n".join(line for line in log.splitlines() if
                    re.search(r"Overfull|warning|Warning|Output written", line)))
    shutil.copyfile(TMP / (PREFIX + ".pdf"), OUT / (PREFIX + ".pdf"))


def hashes():
    relevant = SOURCES + [BD / "revisiones" / (code + ".md") for code in PUBLISHED]
    relevant += sorted(p for p in (BD / "codigo").iterdir() if p.suffix in (".py", ".tex", ".sh"))
    relevant += [OUT / (PREFIX + "." + ext) for ext in ("md", "tex", "pdf")]
    (OUT / "SHA256.txt").write_text("".join(hashlib.sha256(p.read_bytes()).hexdigest()
        + "  " + str(p.relative_to(BD)) + "\n" for p in relevant if p.is_file()))


if __name__ == "__main__":
    assemble()
    if "--fuentes" not in sys.argv:
        compile_pdf()
        hashes()
