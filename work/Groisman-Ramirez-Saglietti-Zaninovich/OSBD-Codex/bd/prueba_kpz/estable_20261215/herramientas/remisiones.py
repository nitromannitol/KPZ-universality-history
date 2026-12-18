"""Comprobación estructural de las remisiones del manuscrito.

Python 3.9 o posterior, sin paquetes adicionales. El resultado es un control
de la sintaxis que acompañará a la lectura de las demostraciones.
"""
from collections import Counter, defaultdict
from pathlib import Path
import argparse
import re

RAIZ = Path(__file__).resolve().parents[1]
ORDEN = [1, 91, *range(2, 51), 90, 51, 0]
NOMBRE = {0: "Introducción", 90: "A", 91: "B"}
TIPO = {"prop": "Proposition", "lem": "Lemma", "cor": "Corollary",
        "rem": "Remark", "thm": "Theorem", "main": "Theorem", "fig": "Figure",
        "sec": "Section", "sub": "Section", "eq": "equation"}
MARCA = re.compile(r"\\label\{([^}]+)\}")
ENV = re.compile(r"\\begin\{(theorem|mainthm|lemma|proposition|corollary|remark)"
                 r"\}(?:\[[^]]*\])?\s*(?:\\leavevmode\s*)?\\label\{([^}]+)\}")
REF = re.compile(r"\\(eqref|ref|pageref)\{([^}]+)\}")
AUX = re.compile(r"^\\newlabel\{([^}]+)\}\{\{([^}]*)\}\{([^}]*)\}.*"
                 r"\{((?:section|subsection|mainthm|theorem|equation|"
                 r"appendix|figure)\.[^}]+)\}\{\}\}$", re.M)
# La prueba de una familia cruza una división del texto.
PRUEBAS = {(11, 12): "prop:contacts", (27, 28): "thm:switch",
           (30, 31): "thm:coupling", (41, 42): "prop:criteria",
           (47, 48): "thm:spikes"}


def exigir(cond, mensaje):
    if not cond:
        raise ValueError(mensaje)


def nombre(i):
    return NOMBRE.get(i, str(i))


def limpio(s):
    return re.sub(r"(?<!\\)%[^\n]*", "", s)


def linea(s, m):
    return 1 + s.count("\n", 0, m.start())


def documentos():
    maestro = (RAIZ / "BD_KPZ.tex").read_text(encoding="utf8")
    entradas = re.findall(r"\\input\{((?:sections|appendices)/[^}]*)\}", maestro)
    archivos = sorted((RAIZ / "sections").glob("*.tex"))
    archivos += sorted((RAIZ / "appendices").glob("*.tex"))
    esperado = [p.relative_to(RAIZ).with_suffix("").as_posix() for p in archivos]
    exigir(entradas == esperado, "Faltan fuentes, se repiten o hay un error de orden")
    rutas = {int(p.name[:2]): p for p in archivos}
    exigir(len(archivos) == len(rutas) and set(rutas) == set(ORDEN),
           "Los identificadores de los archivos no concuerdan")
    return rutas, {i: limpio(p.read_text(encoding="utf8")) for i, p in rutas.items()}


def leer_aux(aux):
    raw = Path(aux).read_text(encoding="utf8")
    filas = AUX.findall(raw)
    datos = {k: (n, p, a) for k, n, p, a in filas}
    exigir(len(filas) == len(datos) == len(re.findall(r"^\\newlabel\{", raw, re.M)),
           "Rótulo duplicado o nuevo formato de las referencias en el auxiliar")
    exigir(len({a for n, p, a in datos.values()}) == len(datos),
           "Hay destinos repetidos para rótulos distintos")
    return datos


def verificar(aux=None):
    rutas, fuentes = documentos()
    marcas = {}
    conteo = Counter()
    referencias = Counter()
    destinos = defaultdict(set)
    internas = Counter()
    citas = defaultdict(set)
    for i, s in fuentes.items():
        for m in MARCA.finditer(s):
            key = m[1]
            tipo = key.split(":")[0]
            exigir(key not in marcas, f"Rótulo repetido {key}")
            exigir(tipo in TIPO, f"Tipo de rótulo nuevo {key}")
            marcas[key] = (i, linea(s, m))
            conteo[tipo] += 1
        for m in ENV.finditer(s):
            tipo = m[2].split(":")[0]
            exigir(m[1] == ("mainthm" if tipo == "main" else TIPO[tipo].lower()),
                   f"Entorno incorrecto en {m[2]}")
        for m in re.finditer(r"\\cite(?:\[[^]]*\])?\{([^}]+)\}", s):
            citas[i].update(x.strip() for x in m[1].split(","))
    exigir(sum(1 for s in fuentes.values() for _ in ENV.finditer(s)) ==
           sum(conteo[k] for k in ("thm", "prop", "lem", "cor", "main", "rem")),
           "Comprobar los entornos de todos los enunciados")
    bibtex = (RAIZ / "references.bib").read_text(encoding="utf8")
    claves = re.findall(r"^@\w+\{([^,]+),", bibtex, re.M)
    citadas = set().union(*citas.values())
    exigir(len(claves) == len(set(claves)) and set(claves) == citadas,
           f"Comprobar referencias bibliográficas {set(claves) ^ citadas}")
    for i, s in fuentes.items():
        for m in REF.finditer(s):
            t, key = m.groups()
            j = linea(s, m)
            exigir(key in marcas, f"Destino ausente {key} en {i}, línea {j}")
            k, l = marcas[key]
            tipo = key.split(":")[0]
            exigir(t == "pageref" or (t == "eqref") == (tipo == "eq"),
                   f"Comando de referencia incorrecto para {key}")
            rotulo = re.search(r"(Lemma|Theorem|Section|Corollary|Proposition|"
                               r"Appendix|Figure|Remark)s?[~\s]+$", s[:m.start()])
            if rotulo:
                palabra = "Appendix" if tipo == "sec" and k >= 90 else TIPO[tipo]
                exigir(palabra == rotulo[1], f"{rotulo[1]} en referencia a {key}")
            referencias[i] += 1
            if i != k:
                exigir(ORDEN.index(k) < ORDEN.index(i),
                       f"Examinar posible dependencia a futuro en {i}:{j}, {key}")
                destinos[i].add(k)
            elif j < l:
                internas[i, key] += 1
    # Aparte de las figuras sólo se anticipa en el cuerpo un tipo de prueba de §24.
    exigir(all(i == 0 or key.startswith("fig:") or (i, key) == (24, "sub:sidetests")
               for i, key in internas), f"Examinar anticipaciones internas {internas}")
    for (i, j), key in PRUEBAS.items():
        exigir(marcas[key][0] == i and ("\\ref{" + key + "}") in fuentes[j],
               f"No se localiza el cierre de {key}")
    if aux:
        datos = leer_aux(aux)
        exigir(set(datos) == set(marcas),
               f"Rótulos del auxiliar distintos de los del texto {set(datos)^set(marcas)}")
        comprobar_numeracion(datos, marcas)
        bbl = Path(aux).with_suffix(".bbl").read_text(encoding="utf8")
        bitems = re.findall(r"\\bibitem\{([^}]+)\}", bbl)
        exigir(len(bitems) == len(claves) and set(bitems) == citadas,
               "La bibliografía impresa difiere de las citas")
    return rutas, conteo, citas, referencias, destinos, internas


def comprobar_numeracion(datos, marcas):
    contador = Counter()
    nfig = 0
    for key, (n, p, ancla) in datos.items():
        i, _ = marcas[key]
        tipo = key.split(":")[0]
        clase, valor = ancla.split(".", 1)
        grupo = {"main": "mainthm", "eq": "equation", "sub": "subsection",
                 "fig": "figure", "sec": ("appendix" if i >= 90 else "section")}.get(tipo, "theorem")
        exigir(clase == grupo, f"Ancla incorrecta en {key}")
        exigir(p.isdigit() and int(p) > 0, f"Página inesperada en {key}")
        contador[i, clase] += 1
        r = contador[i, clase]
        if tipo == "main":
            exigir(n == chr(64 + r) and int(valor) == r, f"Teorema principal {key}")
        elif tipo == "fig":
            nfig += 1
            exigir(n == valor == str(nfig), f"Número de figura {key}")
        else:
            esperado = nombre(i) + ("" if tipo == "sec" else "." + str(r))
            exigir(n == valor == esperado, f"Numeración no consecutiva en {key}, {n}, {esperado}")
    exigir(contador[0, "mainthm"] == 5, "Número de teoremas principales")

def mapa(control):
    rutas, conteo, citas, referencias, destinos, internas = control
    filas = [
        "# Remisiones explícitas del texto inglés",
        "",
        "Generado por [remisiones.py](../herramientas/remisiones.py). "
        "El archivo de [dependencias](../DEPENDENCIAS.md) y la "
        "[relectura](relectura_articulo.md) cubren también los pasos sin remisión.",
        "",
        f"Hay {sum(conteo.values())} rótulos y {sum(referencias.values())} llamadas internas. "
        f"Entre los rótulos hay {conteo['eq']} ecuaciones, {conteo['fig']} figuras y "
        f"{sum(conteo[k] for k in ('main','thm','prop','lem','cor','rem'))} enunciados numerados. "
        f"Se citan {len(set().union(*citas.values()))} trabajos.",
        "",
        "El orden compatible con todas las remisiones entre archivos es §1, apéndice B, "
        "§§2–50, apéndice A, §51 e introducción. En el cuerpo, aparte de las figuras, sólo se anticipa la especificación "
        "de los ensayos laterales en el enunciado de §24. Las pruebas que se prolongan en la sección "
        "siguiente se leen como unidades en §§11–12, 27–28, 30–31, 41–42 y 47–48. La mención de un "
        "enunciado en su propia demostración por su número es una remisión al enunciado. "
        "La ausencia de ciclos del grafo entre archivos no verifica por sí sola las implicaciones matemáticas.",
        "",
        "| Fuente | Llamadas | Otros archivos citados | Claves externas |",
        "| --- | ---: | --- | --- |",
    ]
    for i, f in rutas.items():
        otros = ", ".join(nombre(k) for k in sorted(destinos[i])) or "—"
        ext = ", ".join(sorted(citas[i])) or "—"
        filas.append(f"| [{nombre(i)}](../{f.relative_to(RAIZ).as_posix()}) | "
                     f"{referencias[i]} | {otros} | {ext} |")
    return "\n".join(filas) + "\n"


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--aux", type=Path, help="Auxiliar de la última compilación")
    parser.add_argument("--mapa", action="store_true", help="Regenerar controles/remisiones.md")
    opciones = parser.parse_args()
    informe = mapa(verificar(opciones.aux))
    print(informe.splitlines()[4])
    if opciones.mapa:
        (RAIZ / "controles/remisiones.md").write_text(informe, encoding="utf8")
