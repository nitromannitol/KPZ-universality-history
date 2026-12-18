"""Contraste externo de los localizadores con las líneas y los destinos de ambos PDF.

Se puede ejecutar por separado sin importar el generador de índices ni sus tablas
en memoria. La correspondencia temática de una prueba con un asunto del resumen
sigue sujeta a lectura matemática.
"""
import csv
import hashlib
from collections import Counter
from pathlib import Path
import re
import shutil
import subprocess

AQUI=Path(__file__).resolve().parent
BASE=AQUI.parent
RAIZ=BASE.parent
CONTROLES=AQUI/'controles'

def comprobar(ok,*motivos):
    if not ok:
        raise ValueError(motivos)

def filas(ruta):
    with ruta.open('r',encoding='utf-8',newline='') as f:
        lector=csv.reader(f,delimiter='\t')
        next(lector)
        return list(lector)

def destinos(pdf):
    ejecutable=shutil.which('pdfinfo')
    if not ejecutable:
        ruta=Path.home()/'.cache/codex-runtimes/codex-primary-runtime/dependencies/bin/override/pdfinfo'
        comprobar(ruta.is_file(),'Se requiere pdfinfo de Poppler')
        ejecutable=str(ruta)
    datos=subprocess.check_output([ejecutable,'-dests',str(pdf)],encoding='utf-8')
    result={}
    for l in datos.splitlines()[1:]:
        m=re.fullmatch(r'\s*(\d+)\s+\[.*\]\s+"([^"]+)"\s*',l)
        comprobar(m is not None,'Destino ilegible',pdf.name,l)
        clave=m[2]
        comprobar(clave not in result,'Destino duplicado',pdf.name,clave)
        result[clave]=int(m[1])
    comprobar(result,'Faltan destinos PDF',pdf.name)
    return result

def validar(pdf=BASE/'OSBD_Densidad_Fija_Resumen.pdf'):
    libro=destinos(BASE/'OSBD_Densidad_Fija_Completo.pdf')
    guia=destinos(pdf)
    datos=filas(BASE/'control/destinos.tsv')
    comprobar(len(libro)==len(datos) and libro=={k:int(v) for k,v in datos},
              'Los destinos que leyó Poppler difieren del inventario')
    caps={r[0]:r for r in filas(BASE/'control/capitulos.tsv')}
    codigos={r[2] for r in filas(BASE/'control/implicaciones.tsv')}
    numeracion={(r[1],r[0]):r[2] for r in filas(BASE/'control/resultados.tsv')}
    archivo={nombre:h for h,nombre in (l.split('  ',1) for l in
             (CONTROLES/'fuentes.sha256').read_text().splitlines())}
    fuentes={}
    asignados=set()
    referencias=Counter()
    for n,tema,cap,marca,nombre,j in filas(CONTROLES/'correspondencia.tsv'):
        comprobar(guia.get(tema)==int(n),'Folio del resumen',tema,n)
        if nombre not in fuentes:
            p=RAIZ/nombre
            comprobar(nombre in archivo and p.resolve()==p and '..' not in p.parts
                      and p.is_relative_to(RAIZ)
                      and (p.is_relative_to(BASE/'fuentes') or p.is_relative_to(RAIZ/'notas')
                           or p.is_relative_to(RAIZ/'avances/objetivo_2')
                           or p==RAIZ/'avances/prueba_objetivo.md'),
                      'Fuente fuera del inventario',nombre)
            bruto=p.read_bytes()
            comprobar(hashlib.sha256(bruto).hexdigest()==archivo[nombre],'Fuente alterada',nombre)
            fuentes[nombre]=bruto.decode().splitlines()
        lineas=fuentes[nombre]
        comprobar(1<=int(j)<=len(lineas),'Línea inexistente',nombre,j)
        l=lineas[int(j)-1]
        if cap=='Auditoría':
            comprobar((RAIZ/nombre)==BASE/'fuentes/tabla_auditoria.txt' and
                      l.startswith('| '+marca+' |') and marca not in asignados,
                      'Fila ausente o duplicada',marca,j)
            asignados.add(marca)
            continue
        comprobar(re.search(r'\\tag\s*\{'+re.escape(marca)+r'\}',l)
                  or '('+marca+')' in l,'Rótulo en otra línea',nombre,j,marca)
        if cap=='Obj':
            cap,=[k for k,r in numeracion if k.startswith('Z') and r==marca]
        if cap.startswith('Q'):
            comprobar(caps[cap][8]==nombre,'Versión distinta del capítulo',cap,nombre)
        if cap.isdigit() and Path(nombre).name.startswith('manuscrito_'):
            ult=next(x for x in reversed(lineas[:int(j)]) if '<a id="capitulo-' in x)
            comprobar('id="capitulo-'+cap+'"' in ult,'Capítulo de origen',nombre,cap,j)
        referencias[n,tema,cap,marca]+=1
    comprobar(codigos==asignados,'Filas de auditoría sin correspondencia',codigos^asignados)
    leidas=Counter()
    capitulos=set()
    for n,tema,cap,marca,enlace,inicio,fin in filas(CONTROLES/'monografia.tsv'):
        comprobar(guia.get(tema)==int(n) and libro.get(enlace)==int(inicio),
                  'Folio o ancla discordante',tema,enlace,inicio)
        if enlace=='c'+cap:
            comprobar(cap.startswith('Q') and cap not in capitulos and caps[cap][3]==marca and
                      caps[cap][5:7]==[inicio,fin],'Capítulo o intervalo incorrecto',cap)
            capitulos.add(cap)
        else:
            comprobar(numeracion.get((cap,marca))==enlace and inicio==fin,'Fórmula incorrecta',enlace)
            leidas[n,tema,cap,marca]+=1
    comprobar(leidas==referencias,'Diferencias entre las dos tablas',leidas-referencias,referencias-leidas)
    comprobar(capitulos=={k for k in caps if re.fullmatch(r'Q(?:\d+|59B)',k)},
              'Cobertura de capítulos Q')
    print('Poppler y lectura independiente de las tablas.',len(libro),'destinos en el volumen,',
          len(guia),'en el resumen,',len(codigos),'implicaciones,',sum(referencias.values()),
          'rótulos y',len(capitulos),'capítulos de auditoría.')

if __name__=='__main__':
    validar()
