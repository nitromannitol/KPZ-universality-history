#!/usr/bin/env python3
"""Extrae el complemento de una página del primer desarrollo para la copia estable 1."""
from io import BytesIO
from hashlib import sha256

import pypdf
from pypdf.generic import NameObject, TextStringObject
import pypdfium2 as pdfium

from compilar import huella
from remisiones import RAIZ, exigir
from diferencias import BASE

REV = "f53d067f0caf971da67b7cdc515526bed15fdb2428d90c01ed9f2fdeb30a4a31"
ART = "9866044b3d8e83adca1fdd36697f984ae294b0325d2903f68a0a1c85a11416a6"


def sello(pdf, i):
    doc = pdfium.PdfDocument(pdf)
    p = doc.get_page(i)
    bmp = p.render(scale=2)
    imagen = sha256(bytes(bmp.buffer)).digest()
    bmp.close()
    p.close()
    doc.close()
    return imagen


def principal():
    origen = RAIZ / "CRITICAL_REVIEW.pdf"
    ref = BASE / "BD_KPZ.pdf"
    destino = RAIZ / "Precisiones_v1.pdf"
    exigir(RAIZ.name == "desarrollo" and not destino.is_symlink(), "Verificar directorio")
    exigir(huella(origen) == REV and huella(ref) == ART,
           "Esta extracción corresponde exclusivamente al primer desarrollo")
    articulo = pypdf.PdfReader(ref, strict=True)
    destinos = articulo.named_destinations
    informe = pypdf.PdfReader(origen, strict=True)
    exigir(informe.page_labels[-1] == "33", "Folio nuevo")
    salida = pypdf.PdfWriter()
    salida.add_metadata({"/Title": "BD bilateral · Precisiones para la primera lectura",
                         "/Subject": "Working draft for discussion", "/Author": ""})
    p = salida.add_page(informe.pages[-1])
    relativo = "../" + BASE.name + "/BD_KPZ.pdf"
    exigir((destino.parent / relativo).resolve() == ref.resolve(), "Ruta incorrecta")
    for anotacion in p["/Annots"]:
        a = anotacion.get_object()["/A"]
        exigir(a["/S"] == "/GoToR" and a["/D"] in destinos and a["/F"] == ref.name,
               "Controlar la remisión")
        a[NameObject("/F")] = TextStringObject(relativo)
    salida.set_page_label(0, 0, style="/D", start=33)
    buf = BytesIO()
    salida.write(buf)
    datos = buf.getvalue()
    lector = pypdf.PdfReader(BytesIO(datos), strict=True)
    exigir(lector.page_labels == ["33"], "Controlar numeración")
    enlaces = [o.get_object()["/A"] for o in lector.pages[0]["/Annots"]]
    exigir(len(enlaces) == 11 and all(a["/F"] == relativo and a["/D"] in destinos
                                     and a["/S"] == "/GoToR" for a in enlaces),
           "Controlar enlaces a la copia estable")
    exigir(sello(datos, 0) == sello(str(origen), 32), "La página cambió")
    if destino.exists():
        exigir(destino.read_bytes() == datos, "Ya hay otra hoja de precisiones")
    else:
        destino.write_bytes(datos)
    print(destino.name, len(datos), huella(destino), len(enlaces), "remisiones verificadas")


if __name__ == "__main__":
    principal()
