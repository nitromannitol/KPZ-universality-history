"""Compone la entrega autónoma en un área temporal y valida antes de publicar."""
from __future__ import annotations
from datetime import date
from io import BytesIO
from pathlib import Path
import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import zipfile

from transcribir import AK, BASE, Edicion, exigir, sha
from verificar import inspeccionar_log, verificar, muestra

NOMBRE='Prueba_KPZ'
ARCHIVO=BASE/'corte.json'
SUMAS=BASE/'control/edicion.sha256'
INSUMOS=['reproducir.sh','editar.py','transcribir.py','verificar.py','estilo.tex','saltos.json']
PATRON=re.compile(r'^[0-9]{2}_[^/\s]+\.md$')
EXCLUSION='04_caras.md'

def json_bytes(objeto):
    return (json.dumps(objeto,ensure_ascii=False,indent=2)+'\n').encode('utf-8')

def valido(nombre):
    return (PATRON.fullmatch(nombre) and nombre!=EXCLUSION and '\\' not in nombre
            and Path(nombre).name==nombre)

def inventario():
    carpeta=AK/'prueba'
    exigir(not carpeta.is_symlink(),'La carpeta de prueba debe ser local.')
    resultado={}
    for p in sorted(carpeta.glob('[0-9][0-9]_*.md')):
        if p.name==EXCLUSION:
            continue
        exigir(valido(p.name) and not p.is_symlink() and p.is_file(),f'Original no válido {p.name}.')
        resultado[p.name]=p
    return resultado

def filtrar(tramos,lista):
    candidatos=inventario()
    if lista:
        nombres=lista.split(',')
        exigir(len(nombres)==len(set(nombres)), 'Archivo repetido en la lista.')
        exigir(set(nombres)<=set(candidatos),f'Archivos no elegibles {sorted(set(nombres)-set(candidatos))}.')
        return {n:candidatos[n] for n in sorted(nombres)}
    if not tramos:
        return candidatos
    permitidos=set()
    for tramo in tramos.split(','):
        m=re.fullmatch(r'([0-9]{2})(?:-([0-9]{2}))?',tramo)
        exigir(m and int(m[1])<=int(m[2] or m[1]), f'Tramo no válido {tramo}.')
        permitidos.update(range(int(m[1]),1+int(m[2] or m[1])))
    return {k:v for k,v in candidatos.items() if int(k[:2]) in permitidos}

def comprimir(originales):
    caja=BytesIO()
    with zipfile.ZipFile(caja,'w',compression=zipfile.ZIP_STORED) as z:
        for nombre,b in originales.items():
            ficha=zipfile.ZipInfo(nombre,date_time=(1980,1,1,0,0,0))
            ficha.create_system=3
            ficha.external_attr=0o100644<<16
            z.writestr(ficha,b)
    return caja.getvalue()

def originales_del_nucleo():
    # Incorporar exactamente las pruebas de A09, el planteo y las referencias.
    # rutas.py también exige que la variante AC3 no tome compacidad del apéndice.
    subprocess.run([sys.executable,'-B','versiones.py'],check=True,cwd=AK,stdout=subprocess.DEVNULL)
    subprocess.run([sys.executable,'-B','rutas.py'],check=True,cwd=AK,stdout=subprocess.DEVNULL)
    texto=(AK/'RUTAS.md').read_text(encoding='utf-8')
    tabla=texto.split('### Correspondencia con el núcleo\n',1)[1].split('\n## ',1)[0]
    grupo=set(re.findall(r'\]\(prueba/([0-9]{2}_[a-z_]+\.md)\)',tabla))
    exigir({'01_modelo.md','04_listas.md','55_cocientes.md','61_conversion.md','76_conclusion.md'}<=grupo,
           'La tabla A09 no permite seleccionar las pruebas necesarias.')
    grupo.update(('00_introduccion.md','77_bibliografia.md'))
    return ','.join(sorted(grupo))

def tomar_corte(args):
    seleccion=filtrar(args.tramos,args.lista)
    exigir(seleccion,'No se seleccionaron originales.')
    exigir('04_listas.md' in seleccion,'Falta el original 04_listas.md en el corte.')
    originales={nombre:p.read_bytes() for nombre,p in seleccion.items()}
    comprimido=comprimir(originales)
    fecha=args.fecha or date.today().isoformat()
    exigir(date.fromisoformat(fecha).isoformat()==fecha,'Usar AAAA-MM-DD para la fecha.')
    previo=max([int(n[:2]) for n in originales if int(n[:2])<60],default=None)
    if args.aviso:
        aviso=args.aviso
    elif args.nucleo:
        aviso=('Se demuestra la convergencia en el interior y se separa la vía bajo (CU). '
               'Queda pendiente la revisión por pares externa.')
    elif previo is not None and previo<59 and any(n.startswith('60_') for n in originales):
        aviso=(f'Este corte pasa del original {previo:02} al 60. Falta incorporar el tramo que justifica las hipótesis de la segunda parte. '
               'Las conclusiones sobre el paisaje y la ley GUE dependen de esas hipótesis.')
    else:
        aviso='La auditoría de las hipótesis y de las conclusiones de esta versión sigue en curso.'
    corte={'fecha':fecha,'aviso':aviso,'sha256_zip':sha(comprimido),
           'archivos':{n:sha(b) for n,b in originales.items()}}
    return corte,comprimido

def leer_corte():
    corte=json.loads(ARCHIVO.read_text(encoding='utf-8'))
    exigir(re.fullmatch('[0-9a-f]{64}',corte['sha256_zip']),'Huella de archivo no válida.')
    return corte,(BASE/'cortes'/(corte['sha256_zip']+'.zip')).read_bytes()

def extraer(corte,comprimido):
    exigir(sha(comprimido)==corte['sha256_zip'],'Se alteró el archivo del corte.')
    nombres=list(corte['archivos'])
    exigir(nombres==sorted(nombres) and all(map(valido,nombres)) and '04_listas.md' in nombres,'Inventario del corte no válido.')
    archivos={}
    with zipfile.ZipFile(BytesIO(comprimido),'r') as z:
        exigir(z.namelist()==nombres,'El ZIP y el catálogo difieren.')
        for nombre in nombres:
            b=z.read(nombre)
            exigir(sha(b)==corte['archivos'][nombre],'El contenido de '+nombre+' difiere del corte.')
            archivos[nombre]=b.decode('utf-8')
    return archivos

def contrastar(corte):
    actuales=inventario()
    for n,b in corte['archivos'].items():
        if n not in actuales or sha(actuales[n].read_bytes())!=b:
            print('El original vivo cambió o falta, se utiliza el del corte publicado.',n)
    nuevos=sorted(set(actuales)-set(corte['archivos']))
    if nuevos:
        print('Fuera del corte publicado, sin modificar la edición.',', '.join(nuevos))

def compilar(carpeta):
    env=dict(os.environ,SOURCE_DATE_EPOCH='1797206400',TZ='UTC',FORCE_SOURCE_DATE='1')
    env.update({'TMPDIR':str(carpeta),'TMP':str(carpeta),'TEMP':str(carpeta)})
    orden=['pdflatex','-no-shell-escape','-interaction=nonstopmode','-halt-on-error',NOMBRE+'.tex']
    anterior=None
    for i in range(1,5):
        res=subprocess.run(orden,env=env,cwd=carpeta,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        if res.returncode:
            raise ValueError(res.stdout.decode(errors='replace')[-1650:])
        auxiliar=(carpeta/(NOMBRE+'.aux')).read_bytes()
        if auxiliar==anterior:
            print(f'pdfLaTeX estabilizado en {i} pasadas.')
            return
        anterior=auxiliar
    raise ValueError('Las referencias de LaTeX no se estabilizaron en cuatro pasadas.')

def comparar_publicacion(salida):
    for archivo,b in salida.items():
        exigir(archivo.is_file() and archivo.read_bytes()==b,
               'La edición publicada difiere en '+str(archivo.relative_to(AK))+'.')

def publicar(carpeta,salida):
    # Sólo los nombres producidos por este editor. No se tocan los originales.
    lote=carpeta/'publicar'
    for archivo,b in salida.items():
        temporal=lote/archivo.relative_to(AK)
        temporal.parent.mkdir(exist_ok=True,parents=True)
        temporal.write_bytes(b)
    for archivo in salida:
        archivo.parent.mkdir(exist_ok=True,parents=True)
        if archivo.parent==BASE/'cortes' and archivo.exists():
            exigir(archivo.read_bytes()==salida[archivo],'Un ZIP anterior con esta huella difiere.')
        else:
            os.replace(lote/archivo.relative_to(AK),archivo)

def ejecutar(args,carpeta):
    corte,comprimido=tomar_corte(args) if args.actualizar else leer_corte()
    if not args.actualizar:
        contrastar(corte)
    e=Edicion(extraer(corte,comprimido),corte)
    print(f'Corte {corte["fecha"]}, {len(e.archivos)} originales, {len(e.caps)} capítulos y {len(e.formulas)} fórmulas.')
    salida={ARCHIVO:json_bytes(corte),BASE/'cortes'/(corte['sha256_zip']+'.zip'):comprimido,
            AK/(NOMBRE+'.md'):e.md.encode('utf-8'),AK/(NOMBRE+'.tex'):e.tex.encode('utf-8')}
    for archivo,b in list(salida.items()):
        if archivo.parent==AK:
            (carpeta/archivo.name).write_bytes(b)
    pdf=carpeta/(NOMBRE+'.pdf')
    if args.verificar:
        comparar_publicacion(salida)
        shutil.copyfile(AK/pdf.name,pdf)
        registro=json.loads((BASE/'control/tipografia.json').read_text(encoding='utf-8'))
    else:
        compilar(carpeta)
        registro=inspeccionar_log(pdf,e)
    salida[AK/pdf.name]=pdf.read_bytes()
    salida[BASE/'control/tipografia.json']=json_bytes(registro)
    informes=verificar(pdf,e,registro,carpeta)
    salida[BASE/'control/muestra.jpg']=muestra(carpeta,registro)
    for nombre,s in informes.items():
        salida[BASE/'control'/nombre]=s.encode('utf-8')
        (carpeta/nombre).write_text(s,encoding='utf-8')
    huellas={**salida,**{BASE/n:(BASE/n).read_bytes() for n in INSUMOS}}
    salida[SUMAS]=''.join(sha(b)+'  '+str(p.relative_to(AK))+'\n' for p,b in sorted(huellas.items())).encode()
    informe=json.loads(informes['verificacion.json'])
    print(f"{informe['paginas']} páginas, {informe['marcadores']} marcadores, {informe['enlaces_internos']} enlaces internos, "
          f"{informe['remisiones_a_formulas']} remisiones a fórmulas. Registro de TeX sin advertencias.")
    print('Márgenes mínimos en mm',informe['margen_minimo_mm'])
    print('SHA-256 del PDF',informe['sha256_pdf'])
    if args.verificar or args.comparar:
        comparar_publicacion(salida)
        print('Publicación comprobada.' if args.verificar else 'Recompilación desde cero idéntica, byte a byte.')
    elif args.borrador:
        print('Prueba de composición superada sin reemplazar archivos publicados.')
    else:
        if args.actualizar:
            for nombre,digest in corte['archivos'].items():
                exigir(sha((AK/'prueba'/nombre).read_bytes())==digest,f'El original {nombre} cambió durante la compilación. Repetir el corte.')
        publicar(carpeta,salida)
        comparar_publicacion(salida)
        print('Publicación comprobada en',AK)

def opciones():
    parser=argparse.ArgumentParser(description=__doc__)
    modo=parser.add_mutually_exclusive_group()
    modo.add_argument('--actualizar',action='store_true',help='Toma de prueba/ una instantánea nueva.')
    modo.add_argument('--comparar',action='store_true',help='Recompila el corte y exige identidad binaria sin publicar.')
    modo.add_argument('--verificar',action='store_true',help='Examina el PDF y las huellas sin invocar LaTeX.')
    modo.add_argument('--inventario',action='store_true',help='Enumera los originales elegibles sin publicar.')
    sel=parser.add_mutually_exclusive_group()
    sel.add_argument('--nucleo',action='store_true',help='Selecciona el núcleo a partir de la prueba A09 verificada y sus versiones.')
    sel.add_argument('--tramos',help='Prefijos, por ejemplo 00-12,60-76. Sólo con --actualizar o --inventario.')
    sel.add_argument('--lista',help='Nombres de originales separados por comas. Sólo con --actualizar o --inventario.')
    parser.add_argument('--fecha',help='Fecha del nuevo corte, AAAA-MM-DD.')
    parser.add_argument('--aviso',help='Texto brevemente descriptivo en la franja de portada.')
    parser.add_argument('--borrador',action='store_true',help='Compila y comprueba sin publicar. Conserva los auxiliares.')
    parser.add_argument('--conservar',action='store_true',help='Conserva auxiliares y páginas PNG en edicion/tmp/pdfs/.')
    args=parser.parse_args()
    if (args.tramos or args.lista or args.nucleo) and not (args.actualizar or args.inventario):
        parser.error('La selección requiere --actualizar o --inventario.')
    if (args.fecha or args.aviso) and not args.actualizar:
        parser.error('Para cambiar la fecha o el aviso se requiere --actualizar.')
    if args.borrador and (args.comparar or args.verificar or args.inventario):
        parser.error('El borrador sólo se usa en la composición.')
    return args

def main():
    args=opciones()
    if args.nucleo:
        args.lista=originales_del_nucleo()
    if args.inventario:
        for n,p in filtrar(args.tramos,args.lista).items():
            print(sha(p.read_bytes()),n)
        return
    temporal=BASE/'tmp/pdfs'
    temporal.mkdir(exist_ok=True,parents=True)
    carpeta=Path(tempfile.mkdtemp(prefix='prueba-',dir=temporal))
    try:
        ejecutar(args,carpeta)
    except Exception:
        print('Los auxiliares del intento se conservan en',carpeta,file=sys.stderr)
        raise
    if args.borrador or args.conservar:
        print('Auxiliares y páginas PNG en',carpeta)
    else:
        shutil.rmtree(carpeta)

if __name__=='__main__':
    main()
