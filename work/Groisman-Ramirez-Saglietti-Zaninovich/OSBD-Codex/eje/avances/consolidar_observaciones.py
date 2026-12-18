"""Tomo de observaciones conjuntas, sólo desde eje/.

python3 -B avances/consolidar_observaciones.py [--pdf]
Se reutilizan las convenciones tipográficas de consolidar_general sin
reescribir ningún archivo del tomo general. Requiere TeX Live para el PDF.
"""
import hashlib
import importlib.util
from pathlib import Path
import re
import sys

from edicion_observaciones import editar
import consolidar_general as vol

BASE = Path(__file__).resolve().parent
NOMBRE = "manuscrito_observaciones"
PORTADA = BASE / "portada_observaciones.md"
PARTES = (
    ("I", "Direcciones en un mismo ambiente", (164,165,166)),
    ("II", "Estimaciones logarítmicas", (167,168,169)),
    ("III", "Medidas empíricas y tasas", (170,171,172,173)),
    ("IV", "Desviaciones de las muestras", (174,175)),
    ("V", "Umbrales de longitud", (176,177,178,179,180,181,182)),
)
NUMEROS = tuple(n for _,_,ns in PARTES for n in ns)
BIB = ("Vol","DOV","JM","TW")
assert not set(NUMEROS).intersection(vol.NUMEROS)
assert len(set(NUMEROS)) == len(NUMEROS)

def leer():
    frente = PORTADA.read_text(encoding="utf8").strip()
    capitulos = {}
    for n in NUMEROS:
        p, = BASE.glob(f"{n:02}_*.md")
        s = editar(n, p.read_text(encoding="utf8"))
        titulo, cuerpo = s.split("\n",1)
        assert titulo.startswith("# ")
        capitulos[n] = (titulo[2:], cuerpo.strip())
    return frente, capitulos

def generador():
    spec = importlib.util.spec_from_file_location("tipografia_observaciones", BASE / "consolidar_general.py")
    motor = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(motor)
    motor.NOMBRE = NOMBRE
    motor.PARTES = [(p,t,tuple(f"{n:02}" for n in ns)) for p,t,ns in PARTES]
    motor.NUMEROS = tuple(n for _,_,ns in motor.PARTES for n in ns)
    motor.BIB = BIB
    patron = motor.TOKEN.pattern.replace("[2-9][0-9]", "[0-9][0-9]")
    motor.TOKEN = re.compile(patron.replace("|DOV|DZ", "|"+'|'.join(BIB)))
    linea = motor.linea
    def con_codigo(s):
        partes=s.split("`")
        assert len(partes)%2==1
        for i in range(1,len(partes),2):
            assert re.fullmatch(r"[\w ./:\-]+",partes[i])
        return "".join(linea(t) if i%2==0 else
                       r"{\small\texttt{"+t.replace("_",r"\_")+"}}"
                       for i,t in enumerate(partes))
    motor.linea=con_codigo
    return motor

def producir(frente,capitulos):
    motor = generador()
    cap = {f"{n:02}":v for n,v in capitulos.items()}
    md = motor.markdown(frente,cap)
    motor.NUMEROS = NUMEROS + vol.NUMEROS
    tex = motor.documento(frente,cap)
    # Los números del tomo I conservan la clave del original. Enlaces a su ficha.
    def referencia(m):
        n=int(m.group(1))
        assert n in motor.NUMEROS
        return r"\hyperlink{bibVol}" if n in vol.NUMEROS else m.group(0)
    tex=re.sub(r"\\hyperlink\{cap(\d+)\}", referencia, tex)
    cabecera,marca,contenido=tex.partition(r"\begin{document}")
    assert marca
    for a,b in [
        ("consolidar_general.py", "consolidar_observaciones.py"),
        ("Deposición balística unilateral cerca del eje", "OSBD en un mismo ambiente cerca del eje"),
        ("Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape",
         "Direcciones, acoplamiento y leyes empíricas de las alturas y los campos"),
        ("Modelo y teorema principal", "Teoremas"),
        (r"\or\vspace{5mm}\or", r"\or\clearpage\or"),
        (r"{Tasas}",r"{Muestras}"),
        (r"{Forma}",r"{Umbrales}"),
        (r"\fontsize{30}{35}",r"\fontsize{23}{28}"),
    ]:
        assert cabecera.count(a)==1, (a,cabecera.count(a))
        cabecera=cabecera.replace(a,b,1)
    return md,cabecera+marca+contenido

def main():
    frente,cap = leer()
    md,tex=producir(frente,cap)
    tags = lambda s: re.findall(r"\\tag\{([^}]*)\}",s)
    assert tags(md)==tags(tex)
    assert md.count("$$")==2*tex.count(r"\begin{equation*}")
    assert len(re.findall(r"\$[^$\n]+\$",tex))==(md.count("$")-md.count("$$")*2)//2
    for ext,datos in [("md",md),("tex",tex)]:
        (BASE / (NOMBRE+"."+ext)).write_text(datos,encoding="utf8")
        print(ext,hashlib.sha256(datos.encode()).hexdigest())
    print(len(cap),"capítulos,",md.count("$$")//2,"fórmulas separadas,",len(tags(md)),"etiquetas.")
    if "--pdf" in sys.argv[1:]:
        generador().pdf()

if __name__=="__main__":
    main()
