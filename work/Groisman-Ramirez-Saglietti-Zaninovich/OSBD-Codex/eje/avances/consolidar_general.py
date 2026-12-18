"""Genera manuscrito_eje.md y su fuente TeX. Python 3.9+, sin paquetes externos.

Desde eje/ se ejecuta python3 -B avances/consolidar_general.py [--pdf].
La opción --pdf usa pdflatex de TeX Live y deja los auxiliares en avances/compilacion/.
No se rehacen los manuscritos de rangos anteriores.
"""
from pathlib import Path
import hashlib
import shutil
import subprocess
import sys
import re
from edicion_eje import editar

BASE = Path(__file__).resolve().parent
NOMBRE = "manuscrito_eje"
PARTES = (
    ("I", "Perfiles brownianos y comparación de leyes", (28,29,30,31)),
    ("II", "Contactos y sustituciones", (33,34,35,107,36,38,39,41,42)),
    ("III", "Centros, momentos y geometría de franjas", (43,44,45,46,47,48)),
    ("IV", "Iteración en la altura", (49,50,51,52,53,54,55)),
    ("V", "Forma, campo conjunto y transferencia a OSBD", (56,57,58,59,60)),
    ("VI", "Centros y estimaciones cuantitativas", (61,63,64,65,66,67)),
    ("VII", "Diferencias entre perfiles en los mismos relojes", (69,70)),
    ("VIII", "Aproximación escalar con tasa", (71,72,73,74,75)),
    ("IX", "Máximos con dos perfiles arbitrarios", (76,77,78,79)),
    ("X", "De la referencia browniana a la hoja de Airy", (80,81,82)),
    ("XI", "Acoplamiento simultáneo del campo", (83,84,85,86,87)),
    ("XII", "Defecto físico y omisiones en el libre", (89,90,91,92,93,94)),
    ("XIII", "La ley local de una omisión", (96,97,98,99)),
    ("XIV", "Ahorro colectivo y primer coeficiente", (100,101,102,103,104)),
    ("XV", "Campos en los mismos relojes", (105,106,108,109,110)),
    ("XVI", "Dispersión y colas de Charlier", (111,112,113)),
)
NUMEROS = tuple(n for _,_,ns in PARTES for n in ns)
BIB = ("GRSZ","BBO","DOV","DZ","SV","MZ","TW","JM","DS","Lan","EYY","Joh")
ARCHIVOS = {n:next(BASE.glob(f"{n}_*.md")) for n in NUMEROS}
PORTADA = BASE / "portada_eje.md"

def leer():
    frente = PORTADA.read_text(encoding="utf8").strip()
    capitulos = {}
    for n,p in ARCHIVOS.items():
        assert len(list(BASE.glob(f"{n}_*.md"))) == 1
        s = editar(n, p.read_text(encoding="utf8"))
        titulo, cuerpo = s.split("\n",1)
        assert titulo.startswith("# ")
        capitulos[n] = (titulo[2:], cuerpo.strip())
    return frente, capitulos

def markdown(frente, capitulos):
    indice = ["## Índice de la demostración"]
    contenido = []
    for parte,tit,nums in PARTES:
        indice += [f"### {parte}. {tit}"]
        for n in nums:
            titulo, cuerpo = capitulos[n]
            indice[-1] += "\n\n" if n == nums[0] else "\n"
            indice[-1] += f"- [{n} · {titulo}](#capitulo-{n})"
            cuerpo = re.sub(r'^(#+) ',r'#\1 ',cuerpo,flags=re.M)
            contenido.append(f'<a id="capitulo-{n}"></a>\n\n## [{n}] {titulo}\n\n{cuerpo}')
    md = frente + "\n\n" + "\n\n".join(indice) + "\n\n---\n\n"
    md += "\n\n---\n\n".join(contenido) + "\n"
    for n in NUMEROS:
        assert md.count(f'<a id="capitulo-{n}"></a>') == 1
        assert md.count(f'(#capitulo-{n})') == 1
    assert md.count("$$") % 2 == 0
    assert all(l.count("$")%2 == 0 for l in md.splitlines())
    assert not re.search(r'\]\([^)]*\.md',md)
    return md

# El TeX se genera a partir de las mismas cadenas de texto ya editadas.
# La conversión usa sólo las convenciones Markdown presentes en los capítulos.
TOKEN = re.compile(
    r"(\$[^$\n]+\$|\*\*.+?\*\*|\*[^*\n]+\*|\[[^\]\n]+\]\(https://[^)]+\)|"
    r"\[(?:[2-9][0-9]|[1-9][0-9]{2}|DOV|DZ|BBO|SV|GRSZ|MZ|TW|JM|DS|Lan|EYY|Joh)(?:, [^\]\n$]*)?\])"
)
def linea(s):
    partes = TOKEN.split(s)
    ret = []
    for i,fragmento in enumerate(partes):
        if not i % 2:
            frag = fragmento.replace("§§",r"\S\S ").replace("§",r"\S ")
            assert not re.search(r"[#$&_^%{}\\]",fragmento), repr(fragmento)
            assert "*" not in frag, repr(frag)
            ret.append(frag)
        elif fragmento.startswith("$"):
            ret.append(fragmento)
        elif fragmento.startswith("**"):
            ret.append(r"\textbf{"+linea(fragmento[2:-2])+"}")
        elif fragmento.startswith("*"):
            ret.append(r"\emph{"+linea(fragmento[1:-1])+"}")
        elif "](https://" in fragmento:
            label, url = fragmento[1:-1].split("](",1)
            ital = label.startswith("*") and label.endswith("*")
            if ital: label = label[1:-1]
            label = linea(label)
            if ital: label = r"\emph{"+label+"}"
            ret.append(r"\href{"+url+"}{"+label+"}")
        else:
            clave = fragmento[1:-1].split(",")[0]
            if clave.isdigit():
                assert int(clave) in NUMEROS, fragmento
                destino = "cap" + clave
            else:
                assert clave in BIB
                destino = "bib" + clave
            label = fragmento.replace("§§",r"\S\S ").replace("§",r"\S ")
            ret.append(r"\hyperlink{"+destino+r"}{"+label+"}")
    return "".join(ret)
def tabla(filas):
    datos = [[c.strip() for c in l.strip("|").split("|")] for l in filas]
    n = len(datos[0])
    assert n in (2,3) and all(len(l)==n for l in datos)
    fmt = r">{\raggedright\arraybackslash}p{.215\linewidth}>{\raggedright\arraybackslash}X"
    if n==3: fmt += r">{\raggedright\arraybackslash}p{.23\linewidth}"
    t = [r"\par\medskip\begingroup\small\renewcommand{\arraystretch}{1.17}",
         r"\begin{tabularx}{\linewidth}{@{}"+fmt+r"@{}}\toprule",
         " & ".join(r"\textbf{"+linea(v)+"}" for v in datos[0])+r"\\\midrule"]
    for l in datos[2:]:
        t.append(" & ".join(linea(v) for v in l)+r"\\[.38em]")
    t.extend([r"\bottomrule\end{tabularx}",r"\par\endgroup\medskip"])
    return "\n".join(t)

def formula(bloque):
    assert bloque.startswith("$$\n") and bloque.endswith("\n$$")
    eq = bloque[3:-3].strip()
    assert "$" not in eq
    return "\\begin{equation*}\n"+eq+"\n\\end{equation*}"

def cuerpo_tex(cuerpo):
    out = []
    piezas = re.split(r"(\$\$\n[\s\S]*?\n\$\$)",cuerpo.strip())
    for k,pieza in enumerate(piezas):
        if k%2:
            out.append(formula(pieza))
            continue
        lineas = pieza.splitlines()
        while lineas:
            l = lineas.pop(0)
            if l == "":
                if out and out[-1]!="": out.append("")
            elif l.startswith("#"):
                n,t = l.split(" ",1)
                assert len(n) in (2,3)
                out += [(r"\seccion{" if len(n)==2 else r"\subseccion{") +t+"}"]
            elif l.startswith("|"):
                filas = [l]
                while lineas and lineas[0].startswith("|"): filas.append(lineas.pop(0))
                out += [tabla(filas)]
            elif l.startswith("* "):
                ref = re.match(r'\* \*\*\[([A-Za-z]+)\]\*\* ',l)
                if ref:
                    cod = ref.group(1)
                    assert cod in BIB
                    out += [r"\ficha{"+cod+"}{"+linea(l[ref.end():])+"}"]
                else: out += [r"\vineta "+linea(l[2:])+r"\par"]
            elif re.match(r"\d+\. ",l):
                k0,t = l.split(". ",1)
                out += [r"\numeral{"+k0+"} "+linea(t)]
            else: out.append(linea(l))
    return "\n".join(out).strip()

def documento(frente, capitulos):
    tex = [(BASE/"estilo_eje.tex").read_text().strip()]
    titulo,bajada,fecha,intro = frente.split("\n\n",3)
    tex += [r"\portada{"+titulo[2:]+"}{"+bajada.strip("*")+"}{"+fecha.strip("*")+"}"]
    intro = intro.split("## ",1)[1]
    paginas = intro.split("\n## ")
    for i,seccion in enumerate(paginas):
        tit, texto = seccion.split("\n",1)
        seccion_tex = cuerpo_tex(texto)
        for marca in (r"\textbf{Teorema B. El campo.}", r"\textbf{4. La iteración.}", r"\textbf{Tasa del campo.}"):
            seccion_tex = seccion_tex.replace(marca,r"\clearpage "+marca)
        if tit == "Bibliografía": seccion_tex=r"\begingroup\small "+seccion_tex+r"\endgroup"
        tex += [r"\apartado{"+str(i+1)+"}{"+tit+"}",seccion_tex]
    tex += [r"\apartado{0}{Índice de la demostración}",r"\begingroup\small"]
    for parte,tit,nums in PARTES:
        if parte in ("VI","XII"): tex.append(r"\clearpage")
        tex += [r"\grupo{"+parte+"}{"+tit+"}"]
        for n in nums:
            tex += [r"\entrada{"+str(n)+"}{"+capitulos[n][0]+"}"]
    tex += [r"\endgroup"]
    for parte,tit,nums in PARTES:
        for n in nums:
            if n==nums[0]: tex += [r"\inicioparte{"+parte+"}{"+tit+"}"]
            titulo, cuerpo = capitulos[n]
            tex += [r"\capitulo{"+str(n)+"}{"+titulo+"}", cuerpo_tex(cuerpo)]
    tex += [r"\end{document}"]
    return "\n\n".join(tex)+"\n"
def pdf():
    import os
    aux = BASE/"compilacion"
    aux.mkdir(exist_ok=True)
    ent = dict(os.environ)
    ent.update(TEXMFVAR=str(aux/"texmf-var"), TEXMFOUTPUT=str(aux))
    cmd = ["pdflatex","-no-shell-escape","-file-line-error","-interaction=nonstopmode",
           "-halt-on-error","-output-directory=compilacion",NOMBRE+".tex"]
    for i in range(3):
        res = subprocess.run(cmd,cwd=BASE,env=ent,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        if res.returncode:
            print(res.stdout.decode("utf8","replace")[-1800:])
            raise SystemExit(res.returncode)
    log = (aux/(NOMBRE+".log")).read_text(errors="replace")
    for l in log.splitlines():
        if any(x in l for x in ("Overfull","Missing character","Warning:", "Output written on")): print(l)
    shutil.copyfile(aux/(NOMBRE+".pdf"), BASE/(NOMBRE+".pdf"))

def main():
    frente, capitulos = leer()
    md = markdown(frente, capitulos)
    tex = documento(frente, capitulos)
    tags = lambda s: re.findall(r"\\tag\{([^}]*)\}",s)
    assert tags(md) == tags(tex)
    assert md.count("$$") == 2*tex.count(r"\begin{equation*}")
    assert len(re.findall(r"\$[^$\n]+\$",tex)) == (md.count("$")-md.count("$$")*2)//2
    for ext,datos in [("md",md),("tex",tex)]:
        (BASE / (NOMBRE+"."+ext)).write_text(datos,encoding="utf8")
        print(ext,hashlib.sha256(datos.encode()).hexdigest())
    print(len(capitulos),"capítulos,",md.count("$$")//2,"fórmulas separadas,",len(tags(md)),"etiquetas.")
    if "--pdf" in sys.argv[1:]: pdf()

if __name__ == "__main__":
    main()
