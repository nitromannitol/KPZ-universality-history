"""Controles documentales y visuales. No se examinan las inferencias matemáticas."""
from __future__ import annotations
from collections import Counter,defaultdict
from pathlib import Path
from io import BytesIO
import json
import re
import subprocess
import unicodedata

import numpy as np
import pypdf
import pypdfium2 as pdfium
from PIL import Image
from transcribir import Edicion, TITULO, exigir, sha

def normalizar(texto):
    # NewPX puede exportar la ligadura tipográfica ij como U+0133, p. ej. en «hija».
    compuesto=unicodedata.normalize('NFC',texto).replace('ĳ','ij').replace('Ĳ','IJ')
    return ''.join(compuesto.split()).replace('–','-')

def filas(tabla):
    return ''.join('\t'.join(map(str,fila))+'\n' for fila in tabla)

def inspeccionar_log(pdf: Path, e: Edicion):
    log=pdf.with_suffix('.log').read_text(encoding='utf-8',errors='replace')
    alertas=[linea for linea in log.splitlines() if re.search(
        r'Overfull|Underfull|Warning[: ]|Missing character|not allowed|^!|undefined references|multiply defined|duplicate ignored',linea,re.I)]
    exigir(not alertas,'Registro tipográfico con advertencias\n'+'\n'.join(alertas[:15]))
    ancho=re.findall(r'KPZEQ (\S+) ([\d.]+)pt ([\d.]+)pt ([\d.]+)pt',log)
    exigir([x[0] for x in ancho]==[p.destino for p in e.formulas],'Faltan medidas de fórmulas.')
    for a,b,c,d in ancho:
        exigir(float(b)<=float(d),f'Fórmula {a} demasiado ancha. Ajustar en saltos.json.')
    anchoin=re.findall(r'KPZIND (\S+) ([\d.]+)pt ([\d.]+)pt',log)
    exigir([x[0] for x in anchoin]==[p.destino for p in e.indice],'Faltan medidas del índice.')
    for a,b,c in anchoin:
        exigir(float(b)<=float(c),f'Entrada larga del índice de fórmulas {a}.')
    aux=pdf.with_suffix('.aux').read_text(encoding='utf-8')
    etiquetas=re.findall(r'\\newlabel\{([^}]+)\}\{\{\}\{(\d+)\}',aux)
    exigir(len(etiquetas)==len(dict(etiquetas)), 'Etiquetas de TeX duplicadas.')
    return {
        'motor':log.split(' (preloaded format')[0].splitlines()[0],
        'avisos':alertas,
        'anchos_pt':{a:[float(b),float(c),float(d)] for a,b,c,d in ancho},
        'indice_pt':{a:[float(b),float(c)] for a,b,c in anchoin},
        'folios':{a:int(b) for a,b in etiquetas}
    }

def fuentes(recurso,usadas):
    recurso=recurso.get_object()
    if '/Font' in recurso:
        for fuente in recurso['/Font'].values():
            f=fuente.get_object()
            exigir(f['/Subtype']!='/Type3','Se encontró una fuente Type 3.')
            for sf in f.get('/DescendantFonts',[f]):
                sf=sf.get_object()
                nombre=str(sf['/BaseFont']).split('+')[-1]
                descriptor=sf['/FontDescriptor']
                exigir(any(k in descriptor for k in ('/FontFile','/FontFile2','/FontFile3')),f'Fuente no incrustada {nombre}.')
                usadas.add(nombre)
    if '/XObject' in recurso:
        for ref in recurso['/XObject'].values():
            f=ref.get_object()
            exigir(f.get('/Subtype')=='/Form','La portada contiene una imagen de mapa de bits.')
            fuentes(f['/Resources'],usadas)

def desplegar(entrada):
    for item in entrada:
        if isinstance(item,list):
            yield from desplegar(item)
        else:
            yield item

def rasterizar(pdf, n, carpeta, aperturas):
    """Poppler en todas las páginas, incluida tinta no reconocida como texto."""
    ruta=carpeta/'render'
    ruta.mkdir()
    subprocess.run(['pdftoppm','-r','100','-png',str(pdf),str(ruta/'p')],check=True)
    png=sorted(ruta.glob('p-*.png'),key=lambda x:int(x.stem.split('-')[1]))
    exigir(len(png)==n,'El número de imágenes de Poppler no coincide con el PDF.')
    margenes=[]
    for i,fichero in enumerate(png,1):
        with Image.open(fichero) as im:
            pix=np.asarray(im.convert('L'))
            altura,ancho=pix.shape
            y,x=np.nonzero(pix<222)
            exigir(len(y)>0,f'Página {i} sin impresión.')
            borde=tuple(round(float(25.4/100*z),2) for z in
                        (x.min(),y.min(),ancho-1-x.max(),altura-1-y.max()))
            iz,su,de,inf=borde
            exigir(iz>=22.4 and de>=22.4 and su>=8.2 and inf>=8.2,
                   f'Página {i} con margen insuficiente en milímetros {borde}.')
            # Zona de cuerpo entre las dos líneas de la página. La medida incluye
            # las fórmulas y todos los trazos de la portada, no sólo los glifos.
            contenido=pix[84:altura-86,:]<222
            filas_con_tinta=np.flatnonzero(contenido.any(axis=1))
            exigir(len(filas_con_tinta)>18,f'Página {i} casi vacía.')
            extension=float(filas_con_tinta[-1]-filas_con_tinta[0])*25.4/100
            minimo=22 if i in aperturas else 45
            exigir(extension>=minimo,f'Página {i} con menos de {minimo} mm de cuerpo. Revisar el corte.')
            margenes.append((*borde,round(extension,2)))
    return margenes

def muestra(carpeta,registro):
    """Una plancha de la portada, aperturas y cierres de las dos partes."""
    png=sorted((carpeta/'render').glob('p-*.png'),key=lambda x:int(x.stem.split('-')[1]))
    primera=('cap-20','cap-26') if 'cap-26' in registro['folios'] else ('cap-06','cap-09')
    elegidas=[1,2,3]+[registro['folios'].get(k,0) for k in (*primera,'cap-60','cap-70')]+[len(png)-1,len(png)]
    imagen=Image.new('RGB',(3*489+12,3*687+12),'#D2DDDF')
    for j,i in enumerate(elegidas):
        if i<=0:
            i=max(1,round((j+1)*len(png)/9))
        with Image.open(png[i-1]) as p:
            im=p.convert('RGB')
            im.thumbnail((477,675),Image.Resampling.LANCZOS)
            imagen.paste(im,(12+j%3*489,12+j//3*687))
    datos=BytesIO()
    imagen.save(datos,format='JPEG',quality=92,optimize=True)
    return datos.getvalue()

def verificar(pdf: Path,e: Edicion,registro,carpeta):
    lector=pypdf.PdfReader(str(pdf),strict=True)
    exigir(lector.metadata.title==TITULO and not lector.is_encrypted, 'Metadatos inesperados.')
    cantidad=len(lector.pages)
    doc=pdfium.PdfDocument(str(pdf))
    exigir(len(doc)==cantidad, 'PDFium y pypdf no coinciden en los folios.')
    des=lector.named_destinations
    destinos={k:lector.get_destination_page_number(d)+1 for k,d in des.items()}
    esperados={k for k,_ in e.marcadores}|{p.destino for p in e.formulas}
    esperados.update('r-'+p.destino for p in e.indice)
    exigir(esperados==set(registro['folios']), 'Las referencias auxiliares de TeX no coinciden con las fuentes.')
    exigir(set(des)==esperados|{'Doc-Start'}|{f'page.{i}' for i in range(1,cantidad+1)},
           'Destinos faltantes o inesperados en el PDF.')
    for sitio in esperados:
        exigir(destinos[sitio]==registro['folios'][sitio],f'Folio incompatible para {sitio}.')
        exigir(1<=destinos[sitio]<=cantidad and 45<float(des[sitio]['/Top'])<790,
               f'Coordenadas fuera del texto para {sitio}.')
    marcadores=list(desplegar(lector.outline))
    exigir(len(marcadores)==len(e.marcadores),'Cantidad de marcadores incorrecta.')
    for m,(sitio,titulo) in zip(marcadores,e.marcadores):
        exigir(normalizar(m.title)==normalizar(titulo),f'Marcador PDF incorrecto. Se obtuvo {m.title} en lugar de {titulo}.')
        exigir(lector.get_destination_page_number(m)+1==destinos[sitio] and
               abs(float(m['/Top'])-float(des[sitio]['/Top']))<.02,f'Marcador sin destino correcto {sitio}.')
    por_pagina=defaultdict(list)
    for p in e.formulas:
        por_pagina[destinos[p.destino]].append(p)
    folios=[]
    usadas=set()
    internos=Counter()
    externos=Counter()
    rotulos=Counter()
    etiquetas=Counter()
    for i,pg in enumerate(lector.pages,1):
        w,h=float(pg.mediabox.width),float(pg.mediabox.height)
        exigir(abs(w-595.28)<.15 and abs(h-841.89)<.15 and pg.rotation==0,f'Formato distinto de A4 en página {i}.')
        exigir(destinos['page.'+str(i)]==i,f'Folio interno equivocado {i}.')
        fuentes(pg['/Resources'],usadas)
        page=doc[i-1]
        text=page.get_textpage()
        if i==1:
            portada=normalizar(text.get_text_bounded())
            for termino in ('Manuscrito de investigación','Revisión interna por IA',e.corte['aviso']):
                exigir(normalizar(termino) in portada,f'Falta el aviso de portada {termino}.')
        else:
            exigir('Densidad fija' in text.get_text_bounded(0,785,w,h),f'Falta el aviso de cabecera en página {i}.')
            exigir(text.get_text_bounded(w-95,0,w,49).strip()==str(i),f'Folio impreso incorrecto en página {i}.')
            exigir('Contenido' in text.get_text_bounded(0,0,w,49),f'Falta el pie de página en {i}.')
        for p in por_pagina[i]:
            y=float(des[p.destino]['/Top'])
            derecho=normalizar(text.get_text_bounded(375,max(48,y-121),533,min(y+15,782)))
            exigir('('+p.numero+')' in derecho,f'Número impreso ausente en {p.destino}, página {i}.')
            if p.nombre:
                exigir(normalizar(p.nombre) in derecho,f'Rótulo impreso ausente en {p.destino}, página {i}.')
        glifos=[]
        for k in range(text.count_chars()):
            x0,y0,x1,y1=text.get_charbox(k)
            if x0<x1 and y0<y1:
                glifos.append((x0,y0,x1,y1))
        rect=np.array(glifos)
        iz,inf=float(rect[:,0].min()),float(rect[:,1].min())
        de,su=w-float(rect[:,2].max()),h-float(rect[:,3].max())
        exigir(iz>=63 and de>=63 and su>=22 and inf>=22, f'Texto fuera de los márgenes, página {i} {(iz,su,de,inf)}.')
        ni=ne=0
        for a in pg.get('/Annots',[]):
            obj=a.get_object()
            exigir(obj['/Subtype']=='/Link',f'Anotación desconocida en página {i}.')
            x,y,xf,yf=map(float,obj['/Rect'])
            exigir(50<x<xf<w-50 and 17<y<yf<h-17,f'Enlace fuera de caja en página {i} {(x,y,xf,yf)}.')
            act=obj['/A']
            if act['/S']=='/GoTo':
                dest=act['/D']
                exigir(dest in esperados,f'Enlace interno roto en página {i} a {dest}.')
                internos[dest]+=1
                ni+=1
                if dest.startswith('r-eq-'):
                    exigir(destinos[dest[2:]]==i,f'El enlace de vuelta no sale de la fórmula {dest}.')
                if dest.startswith('eq-'):
                    contenido=normalizar(text.get_text_bounded(x,y,xf,yf))
                    nombre=next(p.nombre for p in e.indice if p.destino==dest)
                    exigir(normalizar(nombre) in contenido,f'La referencia {dest} no contiene su rótulo en página {i}.')
                    if i>=destinos['rotulos']:
                        p=next(f for f in e.indice if f.destino==dest)
                        exigir(normalizar(p.numero+'/'+str(destinos[dest])) in contenido,
                               f'Folio incorrecto en el índice para {dest}.')
                        exigir(destinos['r-'+dest]==i,f'El enlace de vuelta a {dest} llega a otra página.')
                        rotulos[dest]+=1
                    else:
                        etiquetas[dest]+=1
            elif act['/S']=='/URI':
                externos[act['/URI']]+=1
                ne+=1
            else:
                raise ValueError(f'Acción PDF imprevista en página {i}.')
        folios.append((i,len(glifos),ni,ne,len(por_pagina[i])))
        text.close()
        page.close()
    doc.close()
    exigir(etiquetas==Counter(x[-1] for x in e.enlaces),'No coinciden las remisiones de la prosa y el PDF.')
    exigir(rotulos==Counter(p.destino for p in e.indice),'No coinciden los destinos del índice y el PDF.')
    exigir(all(internos['r-'+p.destino]==1 for p in e.indice),'Falta el regreso al índice desde una fórmula.')
    ex=Counter(x[-1] for x in e.externos)
    exigir(set(ex)==set(externos) and all(externos[u]>=v for u,v in ex.items()),'Se alteró una dirección externa.')
    for p in e.caps:
        exigir(internos[p.destino]>=1, f'Capítulo sin acceso {p.destino}.')
    bordes=rasterizar(pdf,cantidad,carpeta,{destinos[p.destino] for p in e.caps})
    tabla=[('página','glifos','enlaces internos','enlaces externos','fórmulas',
            'margen izquierdo mm','superior mm','derecho mm','inferior mm','extensión del cuerpo mm')]
    tabla.extend(x+y for x,y in zip(folios,bordes))
    obj=[('destino','fuente','línea','tipo','número','título o rótulo','página')]
    for p in e.datos:
        if p.destino:
            obj.append((p.destino,p.origen,p.linea,p.tipo,p.numero,p.nombre if p.tipo=='formula' else p.texto,destinos[p.destino]))
    rem=[('fuente','línea','nombre','destino','página de llegada')]+[(*x,destinos[x[-1]]) for x in e.enlaces]
    resumen={
        'alcance':'Control de composición, transcripción y enlaces. La validez matemática de las pruebas y de las citas se examina aparte.',
        'fecha_corte':e.corte['fecha'],'archivos':len(e.archivos),'capitulos':len(e.caps),
        'secciones':sum(p.tipo in ('seccion','subseccion') for p in e.datos),
        'paginas':cantidad,'marcadores':len(marcadores),'formulas':len(e.formulas),
        'rotulos':len(e.indice),'nombres_distintos':len(e.nombres),
        'homonimos':{k:[p.numero for p in l] for k,l in e.nombres.items() if len(l)>1},
        'remisiones_a_formulas':sum(etiquetas.values()),'menciones_sin_formula':Counter(x[-1] for x in e.pendientes),
        'enlaces_internos':sum(internos.values()),'citas_externas':len(e.externos),'url_distintas':len(ex),
        'margen_minimo_mm':dict(zip(('izquierdo','superior','derecho','inferior'),map(min,zip(*(b[:4] for b in bordes))))),
        'minima_extension_cuerpo_mm':min(b[-1] for b in bordes),
        'renderizado':f'Poppler, {cantidad} páginas a 100 ppp',
        'fuentes_incrustadas':sorted(usadas),'avisos_tex':registro['avisos'],
        'ajustes_de_linea':len(e.aplicados),
        'ancho_maximo_de_formula_pt':max((a[0] for a in registro['anchos_pt'].values()),default=None),
        'sha256_pdf':sha(pdf.read_bytes()),
    }
    return {'paginas.tsv':filas(tabla),'destinos.tsv':filas(obj),'remisiones.tsv':filas(rem),
            'externos.tsv':filas([('fuente','línea','URL')]+e.externos),
            'sin_formula.tsv':filas([('fuente','línea','nombre')]+e.pendientes),
            'verificacion.json':json.dumps(resumen,ensure_ascii=False,indent=2)+'\n'}
