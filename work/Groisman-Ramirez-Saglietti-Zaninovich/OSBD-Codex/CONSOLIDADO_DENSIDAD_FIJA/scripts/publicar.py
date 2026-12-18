"""Construcción, control y publicación local de la monografía en un solo paso.

La verificación independiente se puede correr sin archivos auxiliares de LaTeX.
Las rutas de salida de esta herramienta quedan dentro de esta edición.
"""
import argparse
import collections
import json
import os
import re
import shutil
import sys
from pathlib import Path
import editar
from limites import comprobar_ruta
from probar_archivo import probar
from tabla import copias_auxiliares
from verificar import (fuentes,latex,navegar,maquetacion,lectura_cruzada,guardar_inventario,
    exigir,BASE,RAIZ,FU,CT,TEMP,NOMBRE,leer,escribir,sha,originales,aviso_auditoria,DIA)
from indices import tabla_indices,informe

PDF=NOMBRE+'.pdf'
SALIDA=TEMP/'control'
DOCUMENTOS=('INDICE_RESULTADOS.md','INFORME_REVISION.md')
TABLAS=('capitulos','dependencias','implicaciones','destinos','enlaces_externos','enunciados','marcadores','originales',
    'paginas','remisiones','resultados')
DATOS=[p+'.tsv' for p in TABLAS]+['verificacion.json']
TESTIGOS=['advertencias','lineas_flojas_leves','maximo_badness',
           'formulas_con_numero_abajo','minimo_factor_escala']
GUARDAR='edicion.sha256'
INICIALES='fuentes.sha256'

def firma(rutas,base):
    return '\n'.join(sha(p)+'  '+str(p.relative_to(base)) for p in sorted(rutas))

def comprobar_lista(archivo,base):
    total=0
    for ln in leer(archivo).splitlines():
        h,f=ln.split('  ',1)
        destino=comprobar_ruta(base/f)
        permitidos=(RAIZ/'notas',RAIZ/'avances') if base==RAIZ else (BASE,)
        exigir(any(destino.resolve().is_relative_to(r) for r in permitidos),'Ruta inesperada',f)
        exigir(destino.is_file() and sha(destino)==h,'Huella distinta del corte publicado',f)
        total+=1
    return total

def evidencias(salida):
    return [salida/f for f in DATOS]+sorted((salida/'galeria').glob('panel_*.png'))

def parte_editorial():
    archivos=[BASE/f for f in ('README.md','MAPA_DEPENDENCIAS.md','reproducir.sh',PDF,*DOCUMENTOS)]
    archivos.extend((BASE/'scripts').glob('*.py'))
    archivos.extend(p for p in FU.iterdir() if p.suffix in ('.md','.tex','.pdf','.json'))
    archivos.append(FU/'tabla_auditoria.txt')
    archivos.extend(copias_auxiliares(json.loads(leer(FU/'corte_auditoria.json'))).values())
    archivos.extend(a.path for a in editar.UN.values() if a.grupo=='auditoria')
    from suplemento import informes_lectura
    archivos.extend(p for _,_,p,_ in informes_lectura(FU,json.loads(leer(FU/'corte_auditoria.json'))))
    archivos.extend(CT/f for f in ('equilibrio.md','forma.md','paisaje.md','anexos.md','AGENTS.origen.md',
                                     'corte.json','consultas.json',INICIALES))
    archivos.extend(evidencias(CT))
    return sorted(set(archivos))

def revisar_firmas():
    n=comprobar_lista(CT/INICIALES,RAIZ)
    m=comprobar_lista(CT/GUARDAR,BASE)
    exigir(leer(CT/GUARDAR)==firma(parte_editorial(),BASE),'Cambió el catálogo editorial')
    exigir(leer(CT/INICIALES)==firma(originales(),RAIZ),'Cambió el catálogo de originales')
    print('Huellas correctas de',n,'documentos de la investigación y',m,'archivos de la edición.',flush=True)

def compilar():
    # La primera pasada parte de cero incluso después de una interrupción.
    for ext in ['aux','out','toc']:
        p=TEMP/(NOMBRE+'.'+ext)
        if p.is_file():p.unlink()
    editar.compilar(2)
    return latex(TEMP/(NOMBRE+'.log'),TEMP/(NOMBRE+'.aux'))

def documentos(salida,md,targets,info):
    """Comprueba remisiones de los cuatro documentos auxiliares antes de publicar."""
    archivos={k:leer(salida/k) for k in DOCUMENTOS}
    archivos.update({k:leer(BASE/k) for k in ('README.md','MAPA_DEPENDENCIAS.md')})
    anclas={k:set(re.findall(r'<a id="([^"]+)"></a>',s)) for k,s in archivos.items()}
    anclas['fuentes/'+NOMBRE+'.md']=md
    generados=set(archivos)|{PDF,'control/'+INICIALES,'control/'+GUARDAR,'control/galeria/'}
    generados.update('control/'+str(p.relative_to(salida)) for p in evidencias(salida))
    total=0
    for f,t in archivos.items():
        for u in re.findall(r'\]\(([^\n)]+)\)',t):
            if u.startswith('https://'):continue
            ruta,_,frag=u.partition('#')
            ruta=ruta or f
            ruta_local=comprobar_ruta(BASE/ruta)
            # Los enlaces a documentos de trabajo cambiantes no son insumos de reproducción.
            externo=ruta.startswith('../avances/auditoria_kpz/') and ruta_local.name in {
                'Prueba_KPZ.pdf','DICTAMEN.md','VERSIONES.tsv','OBJECIONES.md','OTROS_DATOS.md','DEPENDENCIAS.md','RUTAS.md','REVISION_HUMANA.md'}
            if externo and not ruta_local.exists():
                print('Aviso. El enlace a la investigación en curso ya no está disponible',ruta)
                continue
            exigir(ruta in generados or ruta_local.exists(),'Remisión a fichero inexistente',f,u)
            if frag and ruta==PDF:
                exigir(frag.startswith('page=') and 0<int(frag[5:])<=info['paginas'],'Folio inválido',f,u)
            elif frag and ruta in anclas:
                exigir(frag in anclas[ruta],'Ancla inexistente',f,u)
                if ruta=='fuentes/'+NOMBRE+'.md':exigir(frag in targets,'Falta ancla PDF',f,u)
            total+=1
    print('Enlaces locales de los documentos auxiliares comprobados',total,flush=True)

def publicar(p,salida):
    def copiar(origen,destino):
        destino.parent.mkdir(exist_ok=True,parents=True)
        provision=destino.with_name('.'+destino.name+'.parcial')
        shutil.copyfile(origen,provision)
        os.replace(provision,destino)
    for n in DOCUMENTOS:copiar(salida/n,BASE/n)
    for arch in evidencias(salida):copiar(arch,CT/arch.relative_to(salida))
    copiar(p,BASE/PDF)
    escribir(CT/INICIALES,firma(originales(),RAIZ))
    escribir(CT/GUARDAR,firma(parte_editorial(),BASE))
    revisar_firmas()

def limpiar():
    archivos=[TEMP/(NOMBRE+'.'+ext) for ext in ('aux','log','out','pdf','toc')]
    archivos+=[TEMP/'pasada1.out',TEMP/'pasada2.out']
    archivos+=[SALIDA/f for f in DOCUMENTOS]
    archivos+=evidencias(SALIDA)+list((TEMP/'lectura').glob('folio_[0-9]*.png'))
    for p in archivos:
        if p.is_file() and p.resolve().is_relative_to(TEMP):p.unlink()
    for ruta in [SALIDA/'galeria',SALIDA,TEMP/'lectura',TEMP]:
        if ruta.is_dir() and not any(ruta.iterdir()):ruta.rmdir()

def main():
    a=argparse.ArgumentParser(description='Publicar o verificar la monografía de OSBD a densidad fija.')
    modo=a.add_mutually_exclusive_group()
    modo.add_argument('--verificar',action='store_true',help='Revisar de nuevo el PDF y las fuentes publicados sin compilar.')
    modo.add_argument('--comparar',action='store_true',help='Compilar de cero y exigir la misma huella del PDF publicado.')
    modo.add_argument('--borrador',action='store_true',help='Generar las fuentes, compilar y verificar sin sustituir la entrega.')
    a.add_argument('--limpiar',action='store_true',help='Retirar los auxiliares de esta edición después de los controles.')
    args=a.parse_args()
    previo=args.verificar or args.comparar
    exigir(not(args.borrador and args.limpiar),'El borrador necesita conservar sus temporales')
    if not __debug__:raise RuntimeError('Ejecutar sin -O')
    SALIDA.mkdir(parents=True,exist_ok=True)
    probar()
    if not previo:aviso_auditoria()
    iniciales=firma(originales(),RAIZ)
    if previo:
        revisar_firmas()
        anterior=json.loads(leer(CT/'verificacion.json'))
        os.environ['FECHA_EDICION']=anterior['fecha_edicion']
    else:editar.generar()
    if args.verificar:
        tipografia={k:anterior[k] for k in TESTIGOS}
        etiquetas=None
        p=BASE/PDF
    else:
        tipografia,etiquetas=compilar()
        p=TEMP/PDF
    if previo:
        exigir(sha(p)==sha(BASE/PDF)==anterior['sha256_pdf'],'La reproducción difiere del PDF publicado')
    d,md,e,t=fuentes()
    print('Fuentes cotejadas.',d['formulas'],'fórmulas y',d['en_linea'],'expresiones en línea.',flush=True)
    nav,pg,anns,m,u=navegar(p,md,e,etiquetas)
    print('PDF con',nav['paginas'],'páginas,',nav['marcadores'],'marcadores y',nav['enlaces_pdf_internos'],'enlaces internos.',flush=True)
    h,r=maquetacion(p,pg,anns,SALIDA)
    print('Rasterizado completo y márgenes correctos.',h['folios_cotejados'],'folios de índices comprobados.',flush=True)
    cp=lectura_cruzada(p,pg,SALIDA)
    rem=tabla_indices(SALIDA,pg)
    info={**d,**tipografia,**nav,**h,**cp,'remisiones':rem,
          'fecha_edicion':os.environ.get('FECHA_EDICION',DIA),'sha256_pdf':sha(p)}
    guardar_inventario(SALIDA,info,pg,m,u,t,r)
    informe(SALIDA,info)
    documentos(SALIDA,md,pg,info)
    exigir(iniciales==firma(originales(),RAIZ),'Cambió una fuente durante el control')
    if previo:
        # El agregado de una nota aún sin alta no cambia el contenido de la edición.
        for k,v in info.items():
            if k!='pendientes_de_incorporacion':
                exigir(v==anterior[k],'Cotejo distinto del publicado',k,v,anterior[k])
        for f in TABLAS:
            exigir(sha(SALIDA/(f+'.tsv'))==sha(CT/(f+'.tsv')),'Tabla distinta',f)
        for f in DOCUMENTOS:
            if f.startswith('INFORME') and info['pendientes_de_incorporacion']!=anterior['pendientes_de_incorporacion']:continue
            exigir(sha(SALIDA/f)==sha(BASE/f),'Documento distinto',f)
        print('Recompilación idéntica.' if args.comparar else 'Edición publicada verificada.')
    elif args.borrador:
        print('Borrador verificado en',p)
    else:
        publicar(p,SALIDA)
        print('Monografía publicada en',BASE/PDF)
    if info['pendientes_de_incorporacion']:
        print('Avances fuera de esta edición',*info['pendientes_de_incorporacion'],sep='\n · ')
    print('SHA-256',sha(p))
    if args.limpiar:limpiar()

if __name__=='__main__':main()
