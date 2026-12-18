"""Corte de las reconstrucciones. El ensayo no escribe ningún documento.

Un bloque se compone del dictamen y las pruebas individuales seleccionadas. Una vez
publicado, la ruta viva es sólo un localizador. El texto siempre procede de la
versión archivada en la edición, identificada por su SHA-256.
"""
import argparse
import json
import re
from pathlib import Path
from tabla import ORIGEN as AUD, BASE as FU, digest, instantanea, guardar, reemplazar, leer_auxiliares

from suplemento import cargar,seleccionar,validar_fichas,titulo_cuerpo as separar_titulo

def validar_ruta(k):
    if k in {'DICTAMEN.md','OTROS_DATOS.md','REVISION_HUMANA.md','OBJECIONES.md',
             'revisadas/52_abrir_v1.md','revisadas/53_browniano_v1.md'}:return
    if not re.fullmatch(r'(?:prueba|alternativas|lecturas)/[A-Za-z0-9_-]+\.md',k):
        raise ValueError('Se requiere una fuente de la auditoría o del suplemento.')
    if Path(k).name in {'Prueba_KPZ.md','OSBD_Densidad_Fija_Completo.md','DICTAMEN.md'}:
        raise ValueError('No se admiten recopilaciones ni dictámenes duplicados.')

def documento(f,base=FU):
    """Única vía de lectura en el catálogo. No se consulta el árbol de investigación."""
    if not re.fullmatch('[a-f0-9]{64}',f['sha256']):raise ValueError('Huella no válida.')
    p=base/'archivo_auditoria'/(f['sha256']+'.md')
    if p.is_symlink() or p.parent.is_symlink() or not p.is_file() or digest(p.read_bytes())!=f['sha256']:
        raise ValueError('La copia archivada falta o difiere de la registrada para '+f['archivo'])
    return p

def preparar(solicitud,origen=AUD,base=FU,nucleo=False):
    m=json.loads((base/'auditoria.json').read_text())
    anterior={x['archivo']:x for x in m['archivos']}
    if (origen/'prueba').is_symlink():raise ValueError('Se requiere la carpeta de pruebas de esta línea.')
    huellas={};suplemento={}
    m.pop('suplemento_sha256',None)
    if nucleo:
        if solicitud:raise ValueError('Elegir entre el corte del núcleo y una lista explícita.')
        p=origen/'edicion'/'corte.json'
        if p.is_symlink() or p.parent.is_symlink() or not p.is_file():raise ValueError('No se encontró el corte local del núcleo.')
        corte=p.read_bytes()
        fichas=json.loads(corte)['archivos']
        if not isinstance(fichas,dict) or '04_listas.md' not in fichas or '04_caras.md' in fichas:
            raise ValueError('Selección de las dos rutas de forma incompatible con el núcleo.')
        huellas={'prueba/'+k:v for k,v in fichas.items()}
        suplemento,h=cargar(base)
        if suplemento:m['suplemento_sha256']=h
        archivos=['DICTAMEN.md',*huellas,*suplemento]
        m['nucleo_sha256']=digest(corte)
    else:
        if 'nucleo_sha256' in m:
            raise ValueError('Renovar el núcleo y sus complementos juntos mediante --nucleo.')
        m.pop('nucleo_sha256',None)
        archivos=solicitud or ['DICTAMEN.md',*(str(p.relative_to(origen)) for p in sorted((origen/'prueba').glob('*.md'))
                                              if p.name!='04_caras.md' or not (origen/'prueba'/'04_listas.md').exists())]
    if len(archivos)<2 or archivos[0]!='DICTAMEN.md':
        raise ValueError('Indicar el dictamen y los documentos de prueba en su orden lógico.')
    if {'prueba/04_caras.md','prueba/04_listas.md'}.issubset(archivos):
        raise ValueError('La ruta de contraste 04_caras y la del núcleo 04_listas repiten la prueba de la martingala.')
    if len(archivos)!=len(set(archivos)):raise ValueError('Documentos repetidos')
    ids={x['id'] for x in anterior.values()}
    # La prueba directa se intercala tras Q59 sin mover las anclas del corte N283.
    if any(i!='Q59B' and not re.fullmatch(r'Q\d+',i) for i in ids):
        raise ValueError('Identificadores de auditoría desconocidos.')
    numero=1+max([int(i[1:]) for i in ids if i!='Q59B']+[0])
    metadatos=[];archivados={};cuerpos=set()
    for k in archivos:
        validar_ruta(k)
        p=origen/k
        if k!='DICTAMEN.md' and k not in suplemento and not k.startswith('prueba/'):
            raise ValueError('Para las extensiones usar suplemento.json y --nucleo.')
        if p.parent.is_symlink() or p.is_symlink() or not p.is_file():
            raise ValueError('Falta el documento de auditoría '+k)
        contenido=p.read_bytes()
        _,texto=seleccionar(contenido.decode('utf8'),suplemento.get(k,{'archivo':k}))
        h=digest(contenido)
        if k in suplemento and h!=suplemento[k]['sha256']:
            raise ValueError('Cambió el contenido del suplemento. Revisar y renovar la huella de '+k)
        if k in huellas and h!=huellas[k]:
            raise ValueError('La versión de trabajo no coincide con la del núcleo '+k)
        cuerpo=digest(texto.encode().replace(b'\r',b'').strip())
        if cuerpo in cuerpos:
            raise ValueError('Documento vacío o repetido '+k)
        cuerpos.add(cuerpo)
        archivados[h]=contenido
        if k in anterior:info=anterior[k]
        elif k=='DICTAMEN.md':info={'id':'Q0','parte':'Estado de la auditoría'}
        elif k=='prueba/72_unicidad.md' and 'prueba/72_transicion.md' in anterior:
            if anterior['prueba/72_transicion.md']['id']!='Q59':raise ValueError('Numeración previa de la transición')
            info={'id':'Q59B','parte':'Compacidad e identificación'}
        else:
            prefijo=re.match(r'prueba/(\d+)_',k)
            parte='Demostraciones'
            if prefijo:
                n=int(prefijo[1])
                if n<=17:parte='Forma y equilibrio'
                elif n<=59:parte='Escalas y estimaciones del modelo'
                elif n<=76:parte='Compacidad e identificación'
                elif k.endswith('/77_bibliografia.md'):parte='Referencias de la auditoría'
            info={'id':'Q'+str(numero),'parte':parte}
            numero+=1
        if k in suplemento:info={'id':info['id'],'suplemento':True,**suplemento[k]}
        info.update(archivo=k,sha256=h)
        metadatos.append(info)
    if any(f['id']=='Q59B' for f in metadatos):
        orden=[f['id'] for f in metadatos]
        pos=orden.index('Q59B')
        if not pos or orden[pos-1]!='Q59' or metadatos[pos]['archivo']!='prueba/72_unicidad.md':
            raise ValueError('Colocar la prueba directa a continuación de la transición.')
    m['archivos']=metadatos
    datos,tabla=instantanea(origen)
    validar_fichas(suplemento,{k:s for g in datos['grupos'] for k,s in g['filas'].items()})
    m['tabla_sha256']=datos['sha256']
    otros={r['origen'].split('/')[-1]:r['sha256'] for r in datos['otros']}
    if otros.get('DICTAMEN.md')!=next(x['sha256'] for x in metadatos if x['id']=='Q0'):
        raise ValueError('El dictamen cambió durante la preparación.')
    if 'OBJECIONES.md' in suplemento and suplemento['OBJECIONES.md']['sha256']!=otros.get('OBJECIONES.md'):
        raise ValueError('Cambió el registro de objeciones.')
    if 'VERSIONES.tsv' in otros:
        versiones=(origen/'VERSIONES.tsv').read_bytes()
        if digest(versiones)!=otros['VERSIONES.tsv']:raise ValueError('Cambió el inventario de versiones.')
        registradas={t[1]:t[-1] for t in (x.split('\t') for x in versiones.decode().splitlines()) if len(t)==4}
        for f in metadatos:
            clave='avances/auditoria_kpz/'+f['archivo']
            if nucleo and f['id']!='Q0' and f['archivo'] not in {'REVISION_HUMANA.md','OBJECIONES.md'} and clave not in registradas:
                raise ValueError('El original del núcleo no consta en el inventario de versiones '+clave)
            if clave in registradas and registradas[clave]!=f['sha256']:
                raise ValueError('La prueba difiere del inventario de versiones '+clave)
    if nucleo and digest((origen/'edicion'/'corte.json').read_bytes())!=m['nucleo_sha256']:
        raise ValueError('El corte del núcleo cambió durante la preparación.')
    archivados.update(leer_auxiliares(datos,origen))
    return m,archivados,datos,tabla

def congelar(m,archivados,datos,tabla,base=FU):
    carpeta=base/'archivo_auditoria'
    if carpeta.is_symlink():raise ValueError('Se requiere un archivo local de la edición.')
    carpeta.mkdir(exist_ok=True)
    for f in m['archivos']:
        h=f['sha256']
        if digest(archivados[h])!=h:raise ValueError('Los datos no corresponden al manifiesto.')
        p=carpeta/(h+'.md')
        if not p.exists():reemplazar(p,archivados[h])
        documento(f,base)
    guardar(datos,tabla,base,contenidos=archivados)
    reemplazar(base/'auditoria.json',(json.dumps(m,ensure_ascii=False,indent=2)+'\n').encode())

def main():
    a=argparse.ArgumentParser(description='Archivar la auditoría sin renumerar los libros.')
    a.add_argument('--ensayo',action='store_true',help='Comprobar la lista sin escribir.')
    a.add_argument('--nucleo',action='store_true',help='Usar edicion/corte.json y las extensiones explícitas de suplemento.json. Controla ambas selecciones por huella.')
    a.add_argument('archivos',nargs='*',help='Orden de documentos relativo a avances/auditoria_kpz/.')
    args=a.parse_args()
    datos=preparar(args.archivos,nucleo=args.nucleo)
    if args.nucleo:print('Corte del núcleo',datos[0]['nucleo_sha256'])
    for x in datos[0]['archivos']:print(x['id'],x['archivo'],x['sha256'][:12])
    print('Tabla de implicaciones',datos[0]['tabla_sha256'])
    if not args.ensayo:
        congelar(*datos)
        print('Dictamen, pruebas individuales y tabla de implicaciones archivados.')

if __name__=='__main__':main()
