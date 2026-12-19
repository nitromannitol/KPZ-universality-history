#!/usr/bin/env python3
"""Compilación limpia y controles entre el artículo y la revisión.

Python 3.9+, biblioteca estándar. El trabajo se realiza en tmp/.
La opción --instalar sustituye los PDF sólo después de las pruebas.
"""
import argparse
from collections import Counter
from datetime import datetime, timezone
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import mkdtemp

from remisiones import RAIZ, exigir, verificar, leer_aux, mapa

ART = "BD_KPZ"
CRIT = "CRITICAL_REVIEW"
BASE = datetime(2026, 12, 15, 15, 16, tzinfo=timezone.utc)  # primer corte íntegro
ADVERTENCIAS = re.compile(
    r"Warning:|[Oo]verfull \\[hv]box|[Uu]nderfull \\[hv]box|"
    r"(?:pdfTeX|pdftex) warning|Missing character:|LaTeX Error:|"
    r"Rerun to get|^! |There were undefined|multiply defined",
    re.MULTILINE)
USOS = re.compile(r"\\(?:art|ver|numpag|numart|pagart)\{([^{}]+)\}")


def huella(archivo):
    return sha256(archivo.read_bytes()).hexdigest()


def leer(archivo):
    return archivo.read_text(encoding="utf-8", errors="replace")


def ejecutar(orden, entorno, informe):
    with informe.open("wb") as out:
        resultado = subprocess.run(orden, env=entorno, cwd=RAIZ, stdout=out,
                                   stderr=subprocess.STDOUT)
    if resultado.returncode:
        print(leer(informe)[-3200:], file=sys.stderr)
        raise RuntimeError(f"Falló {orden[0]}, véase {informe.relative_to(RAIZ)}")


def identificar(entradas):
    # El id por defecto de pdfTeX depende del directorio de salida.
    # Vincularlo a la lista ordenada de entradas y a sus contenidos.
    lista = [(p.name if p.name == "destinos-version.tex"
              else p.relative_to(RAIZ).as_posix(), huella(p)) for p in entradas]
    datos = json.dumps(sorted(lista), separators=(",", ":")).encode()
    return sha256(datos).hexdigest()[:32].upper()


def compilar(nombre, carpeta, entorno, entradas):
    clave = identificar(entradas)
    inicio = r"\pdftrailerid{" + clave + r"}\input{" + nombre + ".tex}"
    base = carpeta / nombre
    relativo = carpeta.relative_to(RAIZ).as_posix()
    orden = ["pdflatex", "-interaction=nonstopmode", "-halt-on-error",
             "-file-line-error", "-no-shell-escape", "-recorder",
             "-output-directory=" + relativo, "-jobname=" + nombre, inicio]
    ultimo = {}
    for k in range(1, 7):
        ejecutar(orden, entorno, carpeta / f"{nombre}.{k}.stdout")
        if k == 1 and nombre == ART:
            ejecutar(["bibtex", f"{relativo}/{nombre}"], entorno,
                     carpeta / "bibtex.stdout")
            blg = leer(base.with_suffix(".blg"))
            exigir(not re.search(r"Warning--|error message|I couldn't open", blg),
                   f"Véase {nombre}.blg")
        actual = {e: huella(base.with_suffix(e)) for e in (".aux", ".toc", ".out")
                  if base.with_suffix(e).exists()}
        if k >= 3 and actual == ultimo:
            break
        ultimo = actual
    else:
        raise RuntimeError(f"No se estabilizaron los auxiliares de {nombre}")
    log = leer(base.with_suffix(".log"))
    fallos = [l for l in log.splitlines() if ADVERTENCIAS.search(l)]
    exigir(not fallos, f"Avisos de {nombre}\n" + "\n".join(fallos))
    paginas = re.findall(r"\((\d+) pages?, \d+ bytes\)", log.replace("\n", ""))
    exigir(bool(paginas), f"Sin recuento de páginas para {nombre}")
    pdf = base.with_suffix(".pdf")
    exigir(pdf.is_file() and pdf.stat().st_size > 4096, f"Ausente {nombre}.pdf")
    exigir(clave == identificar(entradas), f"Cambió una fuente al compilar {nombre}")
    exigir(b"/ID [<" in pdf.read_bytes(), "Identificador ausente")
    print(f"{nombre}.pdf · {paginas[-1]} páginas · {k} pasadas · {huella(pdf)}")
    return {"semilla_pdf": clave, "pasadas": k, "paginas": int(paginas[-1]), "sha256": huella(pdf)}


def fuentes_critica():
    return [RAIZ / f"{CRIT}.tex"] + sorted(
        p for p in (RAIZ / "revision").glob("*.tex") if p.name != "destinos.tex")


def referencias_critica(datos, carpeta, resumen):
    usadas = Counter()
    for ruta in fuentes_critica():
        usadas.update(USOS.findall(leer(ruta)))
    exigir(usadas and not usadas.keys() - datos.keys(),
           f"Verificar las citas al artículo {sorted(usadas.keys() - datos.keys())}")
    texto = ["% Generado por herramientas/compilar.py desde el auxiliar del artículo.",
             r"\def\Huellapartial{" + resumen["sha256"][:16] + "}",
             r"\def\Totalpaginas{" + str(resumen["paginas"]) + "}"]
    for clave in sorted(usadas):
        n, p, ancla = datos[clave]
        texto.append(r"\ficha{" + "}{".join([clave, n, p, ancla]) + "}")
    enlace = carpeta / "destinos-version.tex"
    enlace.write_text("\n".join(texto) + "\n", encoding="utf-8")
    print(f"Revisión · {sum(usadas.values())} llamadas a {len(usadas)} destinos")
    return enlace


def comprobar_entradas(carpeta, nombre, esperadas):
    lineas = leer(carpeta / (nombre + ".fls")).splitlines()
    leidas = {(RAIZ / linea[6:]).resolve() for linea in lineas
              if linea.startswith("INPUT ")}
    falta = {p.resolve() for p in esperadas} - leidas
    exigir(not falta, f"No se usaron estos archivos de {nombre} {falta}")
    origen = {p for p in leidas if RAIZ in p.parents and p.suffix == ".tex"}
    otras = origen - {p.resolve() for p in esperadas}
    exigir(not otras, f"Fuente TeX local inesperada {otras}")
    auxiliares = {".aux", ".bbl", ".toc", ".out"}
    fuera = {p for p in leidas if p.stem == nombre and p.suffix in auxiliares
             and p.parent != carpeta}
    exigir(not fuera, f"Auxiliares de otra compilación {fuera}")


def instalar(origen, destino):
    # Los archivos están en el mismo volumen. Conservar la copia de control.
    doble = origen.with_suffix(origen.suffix + ".copia")
    shutil.copyfile(origen, doble)
    os.replace(doble, destino)


def preparar(args):
    (RAIZ / "tmp").mkdir(exist_ok=True)
    carpeta = Path(mkdtemp(prefix="compilacion-", dir=RAIZ / "tmp"))
    print("Auxiliares en", carpeta.relative_to(RAIZ), flush=True)
    entorno = os.environ.copy()
    entorno.update(TMPDIR=str(carpeta), TEXMFVAR=str(carpeta / "cache"),
                   TEXMFCONFIG=str(carpeta / "config"), TZ="UTC",
                   SOURCE_DATE_EPOCH=str(int(BASE.timestamp())), FORCE_SOURCE_DATE="1")
    for sub in ["config", "cache"]:
        (carpeta / sub).mkdir()
    for orden in ("pdflatex", "bibtex"):
        exigir(shutil.which(orden), f"Falta el programa {orden}")
    ingles = [RAIZ / (ART + ".tex")]
    for ruta in ("sections", "appendices", "figures"):
        ingles += sorted((RAIZ / ruta).glob("*.tex"))
    fuentes = ingles + [RAIZ / "references.bib"]
    control = {ART: compilar(ART, carpeta, entorno, fuentes)}
    aux = carpeta / (ART + ".aux")
    informe = mapa(verificar(aux))
    print(informe.splitlines()[4])
    mapa_dest = carpeta / "remisiones.md"
    mapa_dest.write_text(informe, encoding="utf-8")
    comprobar_entradas(carpeta, ART, ingles)
    if not args.solo_articulo:
        enlace = referencias_critica(leer_aux(aux), carpeta, control[ART])
        revision = fuentes_critica()
        control[CRIT] = compilar(CRIT, carpeta, entorno, revision + [enlace])
        comprobar_entradas(carpeta, CRIT, revision + [enlace])
        exigir(control[ART]["semilla_pdf"] == identificar(fuentes), "Cambió el inglés")
        fuentes += revision
    control["fuentes"] = {p.relative_to(RAIZ).as_posix(): huella(p) for p in fuentes}
    (carpeta / "control.json").write_text(
        json.dumps(control, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    if args.ejemplos:
        resultado = carpeta / "ejemplos.stdout"
        ejecutar([sys.executable, "-B", "herramientas/ejemplos.py"], entorno, resultado)
        print(leer(resultado).strip())
    if args.instalar:
        instalar(mapa_dest, RAIZ / "controles/remisiones.md")
        instalar(enlace, RAIZ / "revision/destinos.tex")
        for nombre in (ART, CRIT):
            instalar(carpeta / (nombre + ".pdf"), RAIZ / (nombre + ".pdf"))
        instalar(carpeta / "control.json", RAIZ / "controles/compilacion.json")
    return carpeta


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    modo = parser.add_mutually_exclusive_group()
    modo.add_argument("--solo-articulo", action="store_true",
                      help="Preparar únicamente el manuscrito inglés en tmp/")
    modo.add_argument("--instalar", action="store_true",
                      help="Actualizar los dos PDF y sus controles a partir de esta compilación")
    parser.add_argument("--ejemplos", action="store_true",
                        help="Ejecutar también las pruebas finitas de ejemplos.py")
    preparar(parser.parse_args())
