#!/usr/bin/env python3
"""Validar una compilación de compilar.py con pypdf y pypdfium2.

Con --laminas genera hojas de contacto para la inspección visual.
No evalúa las pruebas matemáticas.
"""
import argparse
from collections import Counter
import json
from pathlib import Path
import re

import pypdf
import pypdfium2 as pdfium

from compilar import ART, CRIT, huella, leer, fuentes_critica, USOS
from remisiones import RAIZ, exigir, leer_aux, verificar


def marcadores(lista, reader):
    total = 0
    for item in lista:
        if isinstance(item, list):
            total += marcadores(item, reader)
        else:
            n = reader.get_destination_page_number(item)
            exigir(item.title and 0 <= n < len(reader.pages), f"Marcador {item}")
            total += 1
    return total


def fuentes(pagina, registro):
    recursos = pagina["/Resources"]
    for f in recursos["/Font"].values():
        obj = f.get_object()
        nombre = str(obj["/BaseFont"])
        registro.add(nombre)
        exigir(obj.get("/ToUnicode") is not None, f"Sin ToUnicode {nombre}")
        fuente = obj["/FontDescriptor"]
        exigir(any(k in fuente for k in ("/FontFile", "/FontFile2", "/FontFile3")),
               f"Fuente no incrustada {nombre}")


def estructura(pdf, destinos_articulo=None):
    lector = pypdf.PdfReader(pdf, strict=True)
    etiquetas = lector.page_labels
    exigir(len(set(etiquetas)) == len(etiquetas), "Folios repetidos")
    exigir(lector.metadata.title and not lector.metadata.author, "Metadatos de título o autor")
    exigir(not lector.is_encrypted and not lector.attachments, "PDF cifrado o con adjuntos")
    destinos = {}
    for nombre, valor in lector.named_destinations.items():
        n = lector.get_destination_page_number(valor)
        exigir(0 <= n < len(etiquetas), f"Destino sin página {nombre}")
        destinos[nombre] = etiquetas[n]
    tipos = set()
    internos, externos, remotos = Counter(), Counter(), Counter()
    for i, pagina in enumerate(lector.pages, 1):
        fuentes(pagina, tipos)
        w, h = float(pagina.mediabox.width), float(pagina.mediabox.height)
        exigir(594 < w < 596 and 841 < h < 843, f"No A4, página {i}")
        for ref in pagina.get("/Annots", []):
            item = ref.get_object()
            exigir(item["/Subtype"] == "/Link", f"Anotación en página {i}")
            x, y, X, Y = map(float, item["/Rect"])
            exigir(0 <= x < X <= w and 0 <= y < Y <= h,
                   f"Rectángulo de enlace en página {i}")
            a = item["/A"]
            if a["/S"] == "/GoTo":
                id_ = str(a["/D"])
                exigir(id_ in destinos, f"Destino local {id_} en página {i}")
                internos[id_] += 1
            elif a["/S"] == "/GoToR":
                id_ = str(a["/D"])
                exigir(destinos_articulo and a["/F"] == ART + ".pdf"
                       and id_ in destinos_articulo, f"Destino de artículo {a} en página {i}")
                remotos[id_] += 1
            else:
                exigir(a["/S"] == "/URI" and str(a["/URI"]).startswith("https://"),
                       f"Acción de enlace {a}")
                externos[str(a["/URI"])] += 1
    info = {"hojas": len(etiquetas), "fuentes_incrustadas": len(tipos),
            "marcadores": marcadores(lector.outline, lector),
            "destinos": len(destinos), "internos": sum(internos.values()),
            "url_distintas": len(externos), "al_articulo": sum(remotos.values())}
    return info, destinos, internos, externos, remotos


def paginas(pdf, laminas):
    doc = pdfium.PdfDocument(str(pdf))
    minimo, breves = None, []
    limites = [999, 999, 0, 0]
    if laminas:
        from PIL import Image, ImageDraw
        ancho, alto = 220, 335
        nx, ny = 7, 4
        destino = pdf.parent / "laminas"
        destino.mkdir(exist_ok=True)
    for i, page in enumerate(doc):
        text = page.get_textpage()
        s = text.get_text_bounded()
        exigir(s.strip() and "??" not in s and "\ufffd" not in s,
               f"Texto no verificable en {pdf.name}, página {i+1}")
        exigir(not re.search(r"(?i)(?:/Users/|\.codex/|REGISTRO_BD|AGENTS\.md)", s),
               f"Referencia privada en {i+1}")
        if len(s) < 750:
            breves.append(i+1)
        if minimo is None or len(s) < minimo:
            minimo = len(s)
        rects = [text.get_rect(j) for j in range(text.count_rects())]
        for x, y, X, Y in rects:
            exigir(x > 50 and y > 27 and X < 545 and Y < 815,
                   f"Controlar márgenes de texto de página {i+1}, {(x,y,X,Y)}")
            limites = [min(limites[0], x), min(limites[1], y),
                       max(limites[2], X), max(limites[3], Y)]
        text.close()
        if laminas:
            k = i % (nx*ny)
            if k == 0:
                bloque = Image.new("RGB", (nx*ancho, ny*alto), "#DFE6EC")
                tabla = ImageDraw.Draw(bloque)
            x, y = (k % nx)*ancho + 4, (k // nx)*alto + 5
            bmp = page.render(scale=0.354)
            bloque.paste(bmp.to_pil().convert("RGB"), (x, y))
            bmp.close()
            tabla.text((x+4, y+300), f"{pdf.stem}   {i+1}", fill="#122C42", font_size=14)
            if k == nx*ny-1 or i+1 == len(doc):
                bloque.save(destino / f"{pdf.stem}-{i-k+1:03}-{i+1:03}.png")
        page.close()
    doc.close()
    return {"limites_texto_bp": [round(x, 2) for x in limites],
            "min_caracteres": minimo, "paginas_fisicas_breves": breves}


def comprobar(carpeta, laminas, instalados):
    exigir((RAIZ / "tmp") in carpeta.parents, "Usar la carpeta indicada por compilar.py")
    control = json.loads(leer(carpeta / "control.json"))
    for fichero, sha in control["fuentes"].items():
        exigir(huella(RAIZ / fichero) == sha, f"Cambió {fichero}")
    aux = carpeta / (ART + ".aux")
    verificar(aux)
    datos = leer_aux(aux)
    destinos = None
    resultados = {}
    for nombre in [ART] + ([CRIT] if CRIT in control else []):
        pdf = carpeta / (nombre + ".pdf")
        exigir(huella(pdf) == control[nombre]["sha256"], f"Cambió {nombre}")
        if instalados:
            exigir(huella(RAIZ / pdf.name) == huella(pdf), f"No coincide {nombre}")
        info, anclas, links, urls, remotos = estructura(pdf, destinos)
        exigir(info["hojas"] == control[nombre]["paginas"], "Número de páginas")
        if nombre == ART:
            destinos = anclas
            for clave, (_, folio, destino) in datos.items():
                exigir(destinos.get(destino) == folio, f"Redirección incorrecta {clave}")
            referencias = leer(RAIZ / "references.bib")
            bib = set(re.findall(r"\\href\{([^}]+)\}", referencias))
            exigir(set(urls) == bib, f"Enlaces en bibliografía {set(urls)^bib}")
            for clave in re.findall(r"^@\w+\{([^,]+),", referencias, re.M):
                exigir("cite." + clave in links, f"Falta enlace de cita a {clave}")
            info["rotulos_verificados"] = len(datos)
        else:
            esperados = Counter(datos[k][2] for p in fuentes_critica()
                                for k in USOS.findall(leer(p)))
            exigir(not (esperados-remotos) and set(remotos) == set(esperados),
                   f"Comprobar los enlaces de la crítica {esperados-remotos}")
            if instalados:
                exigir(huella(RAIZ / "revision/destinos.tex") ==
                       huella(carpeta / "destinos-version.tex"), "Copia de las referencias")
        info.update(paginas(pdf, laminas))
        resultados[nombre] = {"sha256": huella(pdf), **info}
        print(nombre, info)
    detalle = json.dumps(resultados, indent=2, ensure_ascii=False) + "\n"
    (carpeta / "pdf.json").write_text(detalle, encoding="utf-8")
    if instalados and CRIT in control:
        (RAIZ / "controles/pdf.json").write_text(detalle, encoding="utf-8")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("carpeta", type=Path, help="Carpeta indicada al compilar")
    parser.add_argument("--laminas", action="store_true")
    parser.add_argument("--instalados", action="store_true",
                        help="Comparar con la versión instalada y actualizar controles/pdf.json")
    args = parser.parse_args()
    comprobar(args.carpeta.resolve(), args.laminas, args.instalados)
