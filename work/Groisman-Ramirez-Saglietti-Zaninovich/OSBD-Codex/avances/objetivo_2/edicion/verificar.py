"""Controles de estructura y de composición. Requiere pypdf. Con --paginas
añade la inspección de glifos y márgenes mediante pdfplumber.
Las revisiones matemáticas se documentan en los archivos revision.md de cada parte.
"""
from pathlib import Path
import re
import sys
import pypdf
from compilar import BASE,OUT,NUM,CODS,TAGS,fuentes,anotacion,cap,LIBROS,idrot,markdown,tex

def comprobar(v,libro):
    nombre='manuscrito_'+libro
    doc=pypdf.PdfReader(OUT/(nombre+'.pdf'))
    md=(BASE/(nombre+'.md')).read_text()
    assert md==markdown(v)
    assert tex(v)==(OUT/(nombre+'.tex')).read_text()
    destinos = doc.named_destinations
    def pagina(d):
        return doc.get_destination_page_number(destinos[d])+1
    claves=fuentes(v)
    for k in claves:
        assert md.count('<a id="'+anotacion(k)+'"></a>')==1
        assert f'(#{anotacion(k)})' in md
        for x in CODS[k]:
            p=pagina(idrot(k,x))
            assert p>=pagina('c'+str(cap(k)))
            if k!=claves[-1]:
                assert p<pagina('c'+str(cap(k)+1))
    assert len(doc.outline)==len(claves)+6
    enlaces=0
    for i,p in enumerate(doc.pages,1):
        for ref in p.get('/Annots',[]):
            link=ref.get_object()
            d=link.get('/Dest') or link.get('/A',{}).get('/D')
            if d: assert str(d) in destinos, (i,d)
            enlaces+=1
    print(libro, len(doc.pages),'páginas,',len(destinos),'destinos,',enlaces,'enlaces,',
          sum(map(lambda k:len(CODS[k]),claves)),'rótulos verificados.')
    if '--paginas' in sys.argv:
        import pdfplumber
        with pdfplumber.open(OUT/(nombre+'.pdf')) as pdf:
            for i,p in enumerate(pdf.pages,1):
                a=[x for x in p.chars if x['text'].strip() and 63<x['top']<775]
                if not a: raise ValueError(i)
                assert all(x['x0']>=59 and x['x1']<=537 for x in a), (i,min(x['x0'] for x in a),max(x['x1'] for x in a))
                if max(x['bottom'] for x in a)<195:
                    print('Cierre breve',i,round(max(x['bottom'] for x in a)))
                p.close()

if __name__=='__main__':
    for v,libro in enumerate(LIBROS):
        comprobar(v,libro)
