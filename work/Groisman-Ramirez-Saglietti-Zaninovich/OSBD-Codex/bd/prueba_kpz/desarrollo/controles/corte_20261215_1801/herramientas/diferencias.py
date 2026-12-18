#!/usr/bin/env python3
"""Compara los PDF y las fuentes instaladas con la copia estable de lectura.

Sólo escribe en desarrollo/controles/. Requiere pypdf y pypdfium2.
Se indica la misma carpeta temporal que en verificar_pdf.py.
"""
import argparse
from difflib import unified_diff
from hashlib import sha256
import json
from pathlib import Path
import re

import pypdf
import pypdfium2 as pdfium

from compilar import ART, CRIT, huella
from remisiones import RAIZ, exigir, leer_aux

BASE = RAIZ.parent / "estable_20261215"
SELLO = "503c91805622f657a7b9e6ca0ef66cccc30846788b451653a09ddb919ad65a5f"
CONTROLES = RAIZ / "controles"


def leer(ruta):
    return ruta.read_text(encoding="utf-8")


def validar(carpeta):
    exigir(RAIZ.name == "desarrollo" and CONTROLES.resolve().parent == RAIZ,
           "Usar sólo en desarrollo")
    exigir(RAIZ / "tmp" in carpeta.parents, "Indicar la carpeta de compilación local")
    manifiesto = BASE / "SHA256.txt"
    exigir(huella(manifiesto) == SELLO, "Cambió el manifiesto estable")
    archivos = leer(manifiesto).splitlines()
    for fila in archivos:
        valor, nombre = fila.split("  ", 1)
        exigir(huella(BASE / nombre) == valor, "Cambió el archivo estable " + nombre)
    original, desarrollo = [json.loads(leer(r / "controles/compilacion.json"))
                            for r in (BASE, RAIZ)]
    exigir(desarrollo == json.loads(leer(carpeta / "control.json")),
           "Indicar la compilación instalada")
    for r, datos in ((BASE, original), (RAIZ, desarrollo)):
        pdf = json.loads(leer(r / "controles/pdf.json"))
        for nombre in (ART, CRIT):
            exigir(datos[nombre]["sha256"] == pdf[nombre]["sha256"] ==
                   huella(r / (nombre + ".pdf")), "Falta verificar " + str(r / nombre))
        for nombre, valor in datos["fuentes"].items():
            exigir(huella(r / nombre) == valor, "Fuente modificada " + str(r / nombre))
    for nombre in list(original["fuentes"]) + [ART + ".pdf", CRIT + ".pdf",
                                             "revision/destinos.tex"]:
        exigir(huella(BASE / nombre) == huella(RAIZ.parent / nombre),
               "La segunda copia estable difiere en " + nombre)
    return len(archivos), original["fuentes"], desarrollo["fuentes"]


def rangos(folios):
    if not folios:
        return "ninguno"
    bloques = []
    for f in folios:
        if (bloques and f.isdecimal() and bloques[-1][-1].isdecimal()
                and int(f) == int(bloques[-1][-1]) + 1):
            bloques[-1].append(f)
        else:
            bloques.append([f])
    return ", ".join(x[0] if len(x) == 1 else x[0] + "–" + x[-1] for x in bloques)


def paginas(ruta):
    folios = pypdf.PdfReader(ruta, strict=True).page_labels
    doc = pdfium.PdfDocument(str(ruta))
    datos = {}
    exigir(len(folios) == len(doc) == len(set(folios)), "Revisar folios")
    for folio, pagina in zip(folios, doc):
        mapa = pagina.render(scale=1.5)
        datos[folio] = sha256(bytes(mapa.buffer)).digest()
        mapa.close()
        pagina.close()
    doc.close()
    return datos


def imagenes(nombre):
    a, b = [paginas(r / (nombre + ".pdf")) for r in (BASE, RAIZ)]
    iguales = [f for f in a if a[f] == b.get(f)]
    distintos = [f for f in a if a[f] != b.get(f)]
    nuevos = [f for f in b if f not in a]
    return (f"| `{nombre}.pdf` | {len(a)} | {len(b)} | {len(iguales)} | "
            f"{rangos(distintos)} | {rangos(nuevos)} |")


def rotulos(carpeta):
    a, b = [leer_aux(r / (ART + ".aux")) for r in (BASE / "controles", carpeta)]
    iguales = [k for k in a if a[k] == b.get(k)]
    cambios = [k for k in dict.fromkeys([*a, *b]) if a.get(k) != b.get(k)]
    texto = [f"De los {len(a)} rótulos originales del artículo, **{len(iguales)}** "
             "conservan su número, folio y destino PDF."]
    if cambios:
        texto += ["", "| Clave | Estable | Desarrollo |", "| --- | --- | --- |"]
        for k in cambios:
            x, y = (", ".join(d.get(k, ("ausente",))) for d in (a, b))
            texto.append(f"| `{k}` | {x} | {y} |")
    toc = re.compile(r"^\\contentsline \{(?:sub)?section\}\{\\numberline "
                     r"\{([.0-9]+)\}(.*)\}\{(\d+)\}\{([^{}]+)\}", re.M)
    def indice(ruta):
        bruto = leer(ruta / (CRIT + ".toc"))
        filas = toc.findall(bruto)
        exigir(filas and len(filas) == bruto.count(r"\contentsline"),
               "Formato nuevo en el índice del informe")
        return {n: (t, p, dest) for n, t, p, dest in filas}
    u, v = indice(BASE / "controles"), indice(carpeta)
    n = sum(x == v.get(k) for k, x in u.items())
    texto += ["", f"De los {len(u)} títulos numerados del informe, **{n}** "
              "conservan su texto, número, folio inicial y destino."]
    for k in dict.fromkeys([*u, *v]):
        if u.get(k) != v.get(k):
            x, y = (d[k][1] if k in d else "ausente" for d in (u, v))
            texto.append(f"\n- §{k} · {v.get(k, u.get(k))[0]} · {x} → {y}")
    return texto


def diferencias(antes, despues):
    lista, salida = [], []
    for nombre in sorted(antes.keys() | despues.keys()):
        if antes.get(nombre) == despues.get(nombre):
            continue
        a = leer(BASE / nombre).splitlines(True) if nombre in antes else []
        b = leer(RAIZ / nombre).splitlines(True) if nombre in despues else []
        bloque = list(unified_diff(a, b, "estable_20261215/" + nombre, "desarrollo/" + nombre,
                                   n=2))
        exigir(bloque, "Revisar codificación o finales de línea de " + nombre)
        salida.extend(bloque)
        h = re.compile(r"^@@ -([0-9,]+) \+([0-9,]+) @@")
        pares = [m.groups() for fila in bloque if (m := h.match(fila))]
        def tramo(s):
            n, _, t = s.partition(",")
            return (f"{n}–{int(n)+int(t)-1}" if t and int(t) > 1 else
                    "—" if t == "0" else n)
        columnas = [" · ".join(tramo(p[i]) for p in pares) for i in (0, 1)]
        lista.append(f"| [`{nombre}`](../{nombre}) | {columnas[0]} | {columnas[1]} |")
    return lista, "".join(salida)


def comparar(carpeta):
    cuenta, a, b = validar(carpeta)
    lista, diff = diferencias(a, b)
    texto = ["# Correspondencia con la versión estable 1", "",
             "[Cambios matemáticos por folio](../../CAMBIOS.md) · "
             "[Diferencias de fuentes](fuentes.diff) · "
             "[Manifiesto de la copia estable](../../estable_20261215/SHA256.txt)", "",
             f"Se comprobaron el sello del manifiesto, sus {cuenta} entradas y la igualdad "
             f"de las dos copias de lectura para los dos PDF, sus {len(a)} fuentes y las "
             "remisiones generadas. Los PDF de desarrollo corresponden a sus fuentes "
             "instaladas y al registro de verificación.", "",
             "## Numeración y folios", "", *rotulos(carpeta), "",
             "## Comparación visual", "",
             "Huellas de las páginas renderizadas con PDFium a 108 puntos por pulgada. "
             "Una diferencia puede deberse a una sola línea, el índice o la huella de portada. "
             "La comparación de imágenes no sustituye la de los vínculos ni la lectura matemática.",
             "", "| PDF | Estable | Desarrollo | Idénticas | Folios estables diferentes o ausentes | Nuevos |",
             "| --- | ---: | ---: | ---: | --- | --- |", imagenes(ART), imagenes(CRIT), "",
             "## Fuentes", "",
             "Los intervalos indican las líneas de los bloques modificados, con dos líneas de contexto. "
             "Se excluye la tabla de remisiones que genera el compilador.", "",
             "| Archivo | Líneas estables | Líneas en desarrollo |", "| --- | --- | --- |", *lista,
             "", "## Identificación de los documentos", ""]
    for n in (ART, CRIT):
        for r in (BASE, RAIZ):
            texto.append(f"- `{r.name}/{n}.pdf` · `{huella(r / (n + '.pdf'))}`")
    for nombre, contenido in (("diferencias.md", "\n".join(texto) + "\n"), ("fuentes.diff", diff)):
        dest = CONTROLES / nombre
        exigir(not dest.is_symlink(), f"Enlace inesperado en {dest}")
        dest.write_text(contenido, encoding="utf-8")
    print("\n".join(texto))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("carpeta", type=Path, help="Carpeta usada en verificar_pdf.py")
    comparar(parser.parse_args().carpeta.resolve())
