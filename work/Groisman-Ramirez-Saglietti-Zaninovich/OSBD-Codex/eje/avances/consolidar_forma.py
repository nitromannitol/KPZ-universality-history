"""Tomo de la forma física, sólo desde eje/.

python3 -B avances/consolidar_forma.py [--pdf]
Se reutilizan las convenciones tipográficas de consolidar_general sin
reescribir ningún archivo del tomo general. Requiere TeX Live para el PDF.
"""
import hashlib
import importlib.util
from pathlib import Path
import re
import sys

from edicion_forma import editar
import consolidar_general as vol

BASE = Path(__file__).resolve().parent
NOMBRE = "manuscrito_forma"
PORTADA = BASE / "portada_forma.md"
PARTES = (
    ("I", "Cadenas libres y separación", (7,8,1)),
    ("II", "Costos y conteos de omisiones", (3,4,5)),
    ("III", "Ahorro colectivo y forma", (2,6,114)),
    ("IV", "Cortes y reinserción", (10,11,12,13,14)),
    ("V", "Centros de bloque y duración", (15,16,18,20,21)),
    ("VI", "Iteración afín y pendiente", (22,23,24,115,116)),
    ("VII", "Interacciones con signo", (117,119,120,121,122,123)),
    ("VIII", "Inversión de RSK", (124,125,126,127,128,129)),
    ("IX", "Dos salidas y pesos", (130,131,132,133,134)),
    ("X", "Escala de cada incremento", (135,136,137,138,139,140)),
    ("XI", "Las filas vecinas", (141,142,143,144,145)),
    ("XII", "El tercer coeficiente", (146,147,148,149,150)),
    ("XIII", "Selección de nodos y radios", (151,152,153,154)),
    ("XIV", "Cambios sucesivos y llegadas", (155,156,157,158,159,160,161)),
    ("XV", "Signo de la interacción", (162,163)),
)
NUMEROS = tuple(n for _,_,ns in PARTES for n in ns)
BIB = ("Vol","Eje","D","Cua","Geo","Def","T","R","P","M","Joh","DOV","TW")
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
    spec = importlib.util.spec_from_file_location("tipografia_forma", BASE / "consolidar_general.py")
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
        ("consolidar_general.py", "consolidar_forma.py"),
        ("Deposición balística unilateral cerca del eje", "La forma física de OSBD cerca del eje"),
        ("Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape",
         "Costo de las visitas, pendiente y tres correcciones al centro"),
        ("Modelo y teorema principal", "Teoremas"),
        (r"{Tasas}",r"{Pendiente}"),
        (r"{Forma}",r"{Interacciones}"),
        (r"\fontsize{30}{35}",r"\fontsize{26}{30}"),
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
