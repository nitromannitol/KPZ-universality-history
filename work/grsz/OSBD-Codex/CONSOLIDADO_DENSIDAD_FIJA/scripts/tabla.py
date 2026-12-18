"""Lectura y custodia del corte de la auditoría. No sigue enlaces del Markdown."""
from collections import Counter
from datetime import datetime
from itertools import groupby
import hashlib
import json
import os
import re
from zoneinfo import ZoneInfo
from pathlib import Path
from limites import RAIZ
from alcance import estado_texto

LOCAL=ZoneInfo('America/Santiago')
ORIGEN=RAIZ/'avances'/'auditoria_kpz'
BASE=Path(__file__).resolve().parents[1]/'fuentes'
AUXILIARES=('VERSIONES.tsv','OBJECIONES.md','DICTAMEN.md','OTROS_DATOS.md','REVISION_HUMANA.md','RUTAS.md')

def digest(raw):return hashlib.sha256(raw).hexdigest()

def rangos(codigos):
    """Separar las familias de un mismo bloque, por ejemplo Y01–Y06 y Q13."""
    tramos=[]
    for _,grupo in groupby(codigos,key=lambda x:re.match('[A-Za-z]+',x)[0]):
        # Las objeciones pueden seguir a un tramo ajeno (F26–F32, F25r)
        # o preceder un salto (J11r, J71–J73). Nunca imprimir un rango falso.
        ids=[]
        for codigo in grupo:
            actual=int(re.match(r'[A-Za-z]+(\d+)',codigo)[1])
            if ids and actual not in (anterior,anterior+1):
                tramos.append(ids[0] if len(ids)==1 else ids[0]+'–'+ids[-1])
                ids=[]
            ids.append(codigo)
            anterior=actual
        if ids:tramos.append(ids[0] if len(ids)==1 else ids[0]+'–'+ids[-1])
    return ', '.join(tramos)

def leer_auxiliares(datos,origen=ORIGEN):
    """Leer sólo al crear la instantánea, nunca al reproducirla."""
    contenidos={}
    for f in datos['otros']:
        nombre=Path(f['origen']).name
        if nombre not in AUXILIARES:raise ValueError('Documento de auditoría inesperado.')
        p=origen/nombre
        if p.is_symlink():raise ValueError('Se requiere el original local de '+nombre)
        contenido=p.read_bytes()
        if digest(contenido)!=f['sha256']:raise ValueError('Cambió '+nombre+' durante la captura.')
        contenidos[f['sha256']]=contenido
    return contenidos

def copias_auxiliares(datos,base=BASE,contenidos=None):
    """Validar también las fuentes que permiten cotejar las versiones del grafo."""
    copias={}
    for f in datos['otros']:
        nombre=Path(f['origen']).name
        h=f['sha256']
        if (nombre not in AUXILIARES or f['origen']!='avances/auditoria_kpz/'+nombre or
            nombre in copias or not re.fullmatch('[a-f0-9]{64}',h)):
            raise ValueError('Ficha de auditoría inválida o repetida.')
        p=base/'archivo_auditoria'/(h+Path(nombre).suffix)
        if p.parent.is_symlink() or p.is_symlink():raise ValueError('Se requiere una copia local de '+nombre)
        if contenidos is not None:
            if h not in contenidos or digest(contenidos[h])!=h:raise ValueError('Contenido distinto de '+nombre)
            p.parent.mkdir(exist_ok=True)
            if not p.exists():reemplazar(p,contenidos[h])
        if not p.is_file() or digest(p.read_bytes())!=h:raise ValueError('Copia ausente o alterada de '+nombre)
        copias[nombre]=p
    return copias

def cotejar_versiones(filas,copias):
    """Cada versión primaria del grafo debe existir tal cual en su propio corte."""
    if 'VERSIONES.tsv' not in copias:return 0
    registros={}
    lineas=copias['VERSIONES.tsv'].read_text().splitlines()
    if not lineas or lineas[0].split('\t')!=['clave','ruta','modificación Chile','SHA-256']:
        raise ValueError('Encabezado inesperado del inventario de versiones.')
    for linea in lineas[1:]:
        clave,ruta,fecha,h=linea.split('\t')
        if clave in registros or not re.fullmatch('[a-f0-9]{64}',h):
            raise ValueError('Clave repetida o huella inválida en VERSIONES.tsv '+clave)
        registros[clave]=(ruta,datetime.fromisoformat(fecha).date().isoformat(),h[:12])
    for fila in filas:
        m=re.fullmatch(r'\[([VN]\d+) · [^\]]+\]\(\.\./\.\./([^)]+)\).*?<br>(\d{4}-\d\d-\d\d) · \x60([0-9a-f]{12})\x60',fila[2])
        if not m or registros.get(m[1])!=m.groups()[1:]:
            raise ValueError('Versión primaria no identificada en '+fila[1])
    return len(filas)

def copia_dictamen(datos,base=BASE,contenido=None):
    """Conservar el dictamen al corte, incluso antes de publicar el bloque Q."""
    huellas=[f['sha256'] for f in datos.get('otros',()) if f['origen']=='avances/auditoria_kpz/DICTAMEN.md']
    if not huellas:return None
    if len(huellas)!=1 or not re.fullmatch('[a-f0-9]{64}',huellas[0]):
        raise ValueError('Identificación ambigua o inválida del dictamen.')
    h=huellas[0]
    p=base/'archivo_auditoria'/(h+'.md')
    if p.parent.is_symlink() or p.is_symlink():raise ValueError('Se requiere una copia local del dictamen.')
    if contenido is not None:
        if digest(contenido)!=h:raise ValueError('El dictamen cambió durante la toma del corte.')
        p.parent.mkdir(exist_ok=True)
        if not p.exists():reemplazar(p,contenido)
    if not p.is_file() or digest(p.read_bytes())!=h:
        raise ValueError('La copia del dictamen falta o difiere del corte de la tabla.')
    return p

def interpretar(tabla):
    grupos=[];filas={};estado={};insumos={};orden=[]
    for l in tabla.splitlines():
        if l.startswith('## '):
            grupos.append(dict(titulo=l[3:].strip(),filas={}))
        elif l.startswith('|') and not re.fullmatch(r'[|\s:-]+',l):
            c=[x.strip() for x in l.strip('|').split('|')]
            if c[0]=='Código':continue
            if not grupos or len(c)!=9 or not all(c):
                raise ValueError(('Formato de la tabla de auditoría',l[:65]))
            k=c[0];calif=c[7].split(' · ')[0]
            if not re.fullmatch(r'[A-Za-z]+\d+[A-Za-z0-9._-]*',k) or k in filas:
                raise ValueError(('Código de auditoría no reconocido o repetido',k))
            if calif not in ['Verificado','Pendiente','Condicional','Refutado','Pendiente por versión']:
                raise ValueError(('Estado desconocido',k,calif))
            estado[k]=calif
            grupos[-1]['filas'][k]=calif
            insumos[k]=[] if c[6]=='—' else [x.strip() for x in c[6].split(',')]
            if len(set(insumos[k]))!=len(insumos[k]):raise ValueError(('Insumo repetido',k))
            filas[k]=[grupos[-1]['titulo'],*c]
        elif ' → ' in l and re.match(r'^[A-Za-z]+\d',l):
            orden.extend(l.strip().split(' → '))
    if not grupos or not all(g['filas'] for g in grupos):
        raise ValueError('Grupo de la auditoría sin filas.')
    declarado=re.search(r'contiene (\d+) filas',tabla)
    if declarado and int(declarado[1])!=len(filas):
        raise ValueError(('Cantidad de filas distinta de la declarada',declarado[1],len(filas)))
    if len(orden)!=len(filas) or set(orden)!=set(filas):
        raise ValueError('El orden de lectura no recorre exactamente una vez cada fila.')
    vistas=set();aristas=[]
    for k in orden:
        for p in insumos[k]:
            if p not in vistas:raise ValueError(('Falta la premisa o se cita antes de establecerla',p,k))
            if estado[k] in ('Verificado','Condicional') and estado[p] in ('Refutado','Pendiente','Pendiente por versión'):
                raise ValueError(('La premisa requiere revisión antes de aplicarla',p,k))
            aristas.append([p,k])
        vistas.add(k)
    return grupos,[filas[k] for k in orden],aristas,Counter(estado.values())

def datos_publicados(base=BASE):
    datos=json.loads((base/'corte_auditoria.json').read_text())
    copia_dictamen(datos,base)
    copias=copias_auxiliares(datos,base)
    if datos['estado_general']!='Pendiente':
        esperado=estado_texto(datos,{h['sha256']:copias[Path(h['origen']).name].read_bytes() for h in datos['otros']})
        if datos['estado_general']!=esperado:raise ValueError('El estado no concuerda con el dictamen archivado.')
    raw=(base/'tabla_auditoria.txt').read_bytes()
    if digest(raw)!=datos['sha256']:raise ValueError('La tabla archivada difiere de su huella.')
    grupos,filas,aristas,estados=interpretar(raw.decode())
    if datos['grupos']!=grupos:raise ValueError('El estado agregado no coincide con la tabla archivada.')
    cotejar_versiones(filas,copias)
    return datos,filas,aristas,estados

def instantanea(origen=ORIGEN):
    """Se llama exclusivamente al pedir un corte nuevo."""
    def registro(p):
        return dict(sha256=digest(p.read_bytes()),origen='avances/auditoria_kpz/'+p.name,
                    fecha=datetime.fromtimestamp(p.stat().st_mtime,LOCAL).isoformat(timespec='seconds'))
    p=origen/'DEPENDENCIAS.md'
    datos=registro(p)
    raw=p.read_bytes()
    datos['grupos']=interpretar(raw.decode())[0]
    datos['otros']=[registro(origen/k) for k in AUXILIARES if (origen/k).is_file()]
    datos['estado_general']=estado_texto(datos,leer_auxiliares(datos,origen))
    if digest(raw)!=datos['sha256'] or digest(p.read_bytes())!=datos['sha256']:
        raise ValueError('La tabla cambió durante la toma del corte.')
    return datos,raw

def reemplazar(p,raw):
    temp=p.with_name('.'+p.name+'.parcial')
    temp.write_bytes(raw)
    os.replace(temp,p)

def guardar(datos,raw,base=BASE,contenidos=None):
    if digest(raw)!=datos['sha256']:raise ValueError('Huella de tabla incorrecta antes de archivar.')
    grupos,filas,_,_=interpretar(raw.decode())
    if grupos!=datos['grupos']:raise ValueError('Estados incompatibles con la tabla antes de archivar.')
    copias=copias_auxiliares(datos,base,contenidos)
    cotejar_versiones(filas,copias)
    reemplazar(base/'tabla_auditoria.txt',raw)
    reemplazar(base/'corte_auditoria.json',(json.dumps(datos,ensure_ascii=False,indent=2)+'\n').encode())
    datos_publicados(base)
