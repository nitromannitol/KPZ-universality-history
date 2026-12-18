"""Check installed or staged documents, fonts, labels, links, page text and references."""
import argparse
from collections import Counter
import json
from pathlib import Path
import re

import pypdf
import pypdfium2 as pdfium

from compilar import ROOT, check, digest


def marcadores(lista, reader):
    total = 0
    for item in lista:
        if isinstance(item, list):
            total += marcadores(item, reader)
        else:
            n = reader.get_destination_page_number(item)
            check(item.title and 0 <= n < len(reader.pages), f"Marcador {item}")
            total += 1
    return total


def fuentes(pagina, registro):
    recursos = pagina["/Resources"]
    for f in recursos["/Font"].values():
        obj = f.get_object()
        nombre = str(obj["/BaseFont"])
        registro.add(nombre)
        check(obj.get("/ToUnicode") is not None, f"Sin ToUnicode {nombre}")
        fuente = obj["/FontDescriptor"]
        check(any(k in fuente for k in ("/FontFile", "/FontFile2", "/FontFile3")),
               f"Fuente no incrustada {nombre}")


def estructura(pdf, destinos_articulo=None):
    lector = pypdf.PdfReader(pdf, strict=True)
    etiquetas = lector.page_labels
    check(len(set(etiquetas)) == len(etiquetas), "Folios repetidos")
    check(lector.metadata.title and not lector.metadata.author, "Metadatos de título o autor")
    check(not lector.is_encrypted and not lector.attachments, "PDF cifrado o con adjuntos")
    destinos = {}
    for nombre, valor in lector.named_destinations.items():
        n = lector.get_destination_page_number(valor)
        check(0 <= n < len(etiquetas), f"Destino sin página {nombre}")
        destinos[nombre] = etiquetas[n]
    tipos = set()
    internos, externos, remotos = Counter(), Counter(), Counter()
    for i, pagina in enumerate(lector.pages, 1):
        fuentes(pagina, tipos)
        w, h = float(pagina.mediabox.width), float(pagina.mediabox.height)
        check(594 < w < 596 and 841 < h < 843, f"No A4, página {i}")
        for ref in pagina.get("/Annots", []):
            item = ref.get_object()
            check(item["/Subtype"] == "/Link", f"Anotación en página {i}")
            x, y, X, Y = map(float, item["/Rect"])
            check(0 <= x < X <= w and 0 <= y < Y <= h,
                   f"Rectángulo de enlace en página {i}")
            a = item["/A"]
            if a["/S"] == "/GoTo":
                id_ = str(a["/D"])
                check(id_ in destinos, f"Destino local {id_} en página {i}")
                internos[id_] += 1
            else:
                check(a["/S"] == "/URI" and str(a["/URI"]).startswith("https://"),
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
        check(s.strip() and "??" not in s and "\ufffd" not in s,
               f"Texto no verificable en {pdf.name}, página {i+1}")
        check(not re.search(r"(?i)(?:/Users/|\.codex/|REGISTRO_BD|AGENTS\.md)", s),
               f"Referencia privada en {i+1}")
        if len(s) < 750:
            breves.append(i+1)
        if minimo is None or len(s) < minimo:
            minimo = len(s)
        rects = [text.get_rect(j) for j in range(text.count_rects())]
        for x, y, X, Y in rects:
            check(x > 50 and y > 27 and X < 545 and Y < 815,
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


def verify(folder, installed, render):
    info=json.loads((folder/"build.json").read_text())
    name=info["name"]
    pdf=folder/(name+".pdf")
    check(digest(pdf)==info["sha256"],"PDF digest mismatch")
    for rel, value in info["sources"].items():
        check(digest(ROOT/rel)==value, "Check "+rel)
    if installed:
        check(digest(ROOT/pdf.name)==info["sha256"],"Installed PDF")
    stats, targets, internal, external, remote=estructura(pdf)
    stats.update(paginas(pdf,render))
    check(not remote and stats["hojas"]==info["pages"],"Page count or external document")
    tex="\n".join((ROOT/x).read_text() for x in info["sources"] if x.endswith(".tex"))
    labels=re.findall(r"\\label\{([^{}]+)\}",tex)
    check(len(labels)==len(set(labels)), "Duplicate labels")
    aux=(folder/(name+".aux")).read_text()
    records=re.findall(r"^\\newlabel\{([^}]+)\}\{\{([^}]+)\}\{(\d+)\}\{.*\}\{([^{}]+)\}\{\}\}$",aux,re.M)
    check({a for a,b,c,d in records}==set(labels),"Label set")
    for a,n,p,key in records:
        check(targets.get(key)==p,f"Folio {a} is {p}, link {key} goes to {targets.get(key)}")
    check(all(x in labels for x in re.findall(r"\\(?:eqref|ref|pageref)\{([^}]+)\}",tex)),"Missing reference")
    for key in info["citations"]:
        check("cite."+key in internal,"Absent citation "+key)
    stats.update({"rotulos":len(labels),"sha256":digest(pdf),"bibliografia":len(info["citations"])})
    results=json.dumps(stats,indent=2,ensure_ascii=False)+"\n"
    (folder/"pdf.json").write_text(results)
    if installed:
        (ROOT/"auditoria"/(name+".pdf.json")).write_text(results)
    print(results)


if __name__=="__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("folder",type=Path)
    parser.add_argument("--instalado",action="store_true")
    parser.add_argument("--laminas",action="store_true")
    args=parser.parse_args()
    verify(args.folder,args.instalado,args.laminas)
