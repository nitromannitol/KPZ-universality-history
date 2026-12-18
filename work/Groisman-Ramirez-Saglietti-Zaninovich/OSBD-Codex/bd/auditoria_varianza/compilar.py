"""Genera el artículo desde Markdown. Requiere Python 3 y pdflatex."""
from pathlib import Path
import re
import hashlib
import sys
import os
import subprocess
import shutil

OUT = Path(__file__).resolve().parent
TMP = OUT.parent / "tmp" / "articulo"
TMP.mkdir(parents=True, exist_ok=True)
PREFIX = "Prueba_varianza_sublineal"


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


intro = r"""\documentclass[11pt,a4paper,oneside]{article}
\usepackage[T1]{fontenc}
\usepackage[utf8]{inputenc}
\usepackage[spanish,es-noshorthands,es-nodecimaldot,es-noindentfirst]{babel}
\unaccentedoperators
\usepackage{newpxtext}
\usepackage[scale=.97]{sourcesanspro}
\usepackage{mathtools,amssymb,newpxmath}
\usepackage{microtype}
\usepackage[left=23mm,right=23mm,top=24mm,bottom=24mm,headheight=23pt,headsep=9mm,footskip=12mm]{geometry}
\usepackage{tikz,booktabs,needspace,fancyhdr,titlesec,xurl}
\usepackage[unicode=true,pdfencoding=auto]{hyperref}
\definecolor{ocean}{HTML}{12374A}
\definecolor{teal}{HTML}{006B70}
\definecolor{coral}{HTML}{B74728}
\definecolor{muted}{HTML}{516774}
\definecolor{hairline}{HTML}{B8CFD2}
\hypersetup{pdftitle={Varianza sublineal en la deposición balística bilateral},
pdfauthor={KPZ Universality},colorlinks=true,linkcolor=teal,urlcolor=teal,bookmarksnumbered=false}
\urlstyle{same}
\setlength{\parskip}{4.1pt plus 1pt minus 1pt}
\setlength{\parindent}{0pt}
\setlength{\emergencystretch}{18pt}
\setlength{\abovedisplayskip}{6pt plus 2pt minus 2pt}
\setlength{\belowdisplayskip}{6pt plus 2pt minus 2pt}
\renewcommand{\baselinestretch}{1.027}
\widowpenalty=9500
\clubpenalty=9500
\displaywidowpenalty=8000
\raggedbottom
\setcounter{secnumdepth}{-1}
\setcounter{tocdepth}{2}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\sffamily\small\color{muted}Deposición balística bilateral}
\fancyhead[R]{\sffamily\small\bfseries\color{teal}\nouppercase{\leftmark}}
\fancyfoot[L]{\sffamily\small\color{muted}KPZ Universality\quad\textcolor{hairline}{|}\quad Diciembre de 2026}
\fancyfoot[R]{\sffamily\bfseries\color{ocean}\thepage}
\renewcommand{\headrule}{\hbox to\headwidth{\color{hairline}\leaders\hrule height .45pt\hfill}}
\titleformat{\section}{\sffamily\bfseries\Large\color{ocean}}{}{0pt}{}
\titlespacing*{\section}{0pt}{12pt plus 3pt}{4pt}
\titleformat{\subsection}{\sffamily\bfseries\large\color{teal}}{}{0pt}{}
\titlespacing*{\subsection}{0pt}{9pt plus 2pt}{2pt}
\newcommand{\enf}[1]{\textbf{\textcolor{ocean}{#1}}}
\newcommand{\refcode}[1]{\textsf{\small\color{muted}\nolinkurl{#1}}}
\begin{document}
\thispagestyle{empty}
{\sffamily\small\bfseries\color{teal}KPZ UNIVERSALITY\hfill 15 DE DICIEMBRE DE 2026\par}
\vspace{2pt}\textcolor{teal}{\hrule height .8pt}
\vspace{8mm}
{\sffamily\bfseries\color{ocean}\fontsize{28}{30}\selectfont
Varianza sublineal en la\\deposición balística bilateral\par}
\vspace{5mm}
"""


def assemble():
    title, content = (OUT / (PREFIX + ".md")).read_text().split("\n", 1)
    assert title[2:] in intro.replace(r"\\", " ")
    assert content.count("$$") % 2 == 0
    lines = [intro]
    for j, block in enumerate(content.split("$$")):
        if j % 2:
            lines += [r"\begin{equation*}", block.strip(), r"\end{equation*}"]
            continue
        for line in block.strip("\n").splitlines():
            if line.startswith("## "):
                name = render(line[3:])
                lines += [r"\Needspace{5\baselineskip}", r"\section{" + name + "}",
                          r"\markboth{" + name + "}{}"]
            elif line.startswith("### "):
                lines += [r"\Needspace{4\baselineskip}", r"\subsection{" + render(line[4:]) + "}"]
            else:
                lines.append(render(line.rstrip()))
    (OUT / (PREFIX + ".tex")).write_text(
        "\n".join(lines) + "\n\\end{document}\n")


def compile_pdf():
    env = os.environ.copy()
    # Fecha fija de la primera edición. El directorio de auxiliares está bajo bd.
    env.update(SOURCE_DATE_EPOCH="1797303600", FORCE_SOURCE_DATE="1",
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


if __name__ == "__main__":
    assemble()
    compile_pdf()
