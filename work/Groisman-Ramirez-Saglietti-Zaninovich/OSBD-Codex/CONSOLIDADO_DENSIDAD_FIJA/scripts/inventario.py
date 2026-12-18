"""Inventario de documentos de la línea, registro de ampliaciones y corte matemático."""
import argparse
import datetime
import hashlib
import json
import os
from pathlib import Path
import re
import sys
from collections import Counter

from catalogo import BASE,RAIZ,FU,CT,AV,O2,ED,UN,CODE,GR,leer,rel,fuente,escribir,jsonout
from limites import comprobar_ruta
from tabla import AUXILIARES, LOCAL, instantanea, guardar, datos_publicados, leer_auxiliares, rangos

AUD=AV/'auditoria_kpz'
AUDIT=AUD/'DEPENDENCIAS.md'
DIA='2026-12-15'


def sha(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def originales():
    """Rutas declaradas o directamente utilizadas. No recorre otras líneas."""
    usadas={a.path for a in UN.values() if not a.path.is_relative_to(BASE)}
    usadas|={RAIZ/k for k in CODE if not (RAIZ/k).is_relative_to(BASE)}
    usadas|={ED/'compilar.py',AV/'revision.md',O2/'revision.md',AUD/'RETORNO_LOCAL.md'}
    usadas.update(O2.glob('*/revision.md'))
    usadas.update(RAIZ/f['revision'] for f in json.loads(leer(FU/'altas.json')))
    assert all(p.is_relative_to(AV) or p.is_relative_to(RAIZ/'notas') for p in usadas)
    return sorted(usadas)

def comprobar_proteccion():
    base=(CT/'AGENTS.origen.md').read_bytes()
    assert (RAIZ/'AGENTS.md').read_bytes().startswith(base),'No se conserva el prefijo de AGENTS.md'
    inicial=json.loads(leer(CT/'corte.json'))['archivos']
    cotejo={RAIZ/k:v['sha256'] for k,v in inicial.items() if k.startswith(('avances/','notas/'))}
    for p,s in cotejo.items():
        assert p.is_file() and sha(p)==s,('Cambio en documento del corte de partida',rel(p))
    return len(cotejo)

def pendientes():
    presentes={a.path for a in UN.values()}
    # Un programa de trabajo, una revisión o un tomo generado no es una demostración nueva.
    lista=sorted([*O2.glob('*.md'),*O2.glob('*/*.md')])
    return [p for p in lista if p not in presentes and p.parent!=ED
            and p.stem not in {'revision','README'} and not p.stem.startswith(('programa','manuscrito_'))
            and p.parent.name not in ('tmp','output','experimentos')]

def inventariar():
    ps=pendientes()
    if ps:
        print('Avances sin registrar. Se mantienen fuera de la edición hasta indicar el dictamen.')
        for p in ps:print(' ·',rel(p))
    return ps

def corte_auditoria():
    if json.loads(leer(FU/'auditoria.json'))['archivos']:
        raise ValueError('El bloque Q está activo. Renovar la tabla y sus pruebas juntas mediante auditoria.')
    datos,raw=instantanea()
    guardar(datos,raw,contenidos=leer_auxiliares(datos))
    print('Corte de auditoría',datos['fecha'],sum(len(g['filas']) for g in datos['grupos']),'implicaciones.')

def aviso_auditoria():
    corte=json.loads(leer(FU/'corte_auditoria.json'))
    actual=sha(AUDIT) if AUDIT.is_file() else ''
    if actual!=corte['sha256']:
        opcion='auditoria --nucleo' if 'auditoria' in GR else 'completo --corte-auditoria'
        print('Aviso. La tabla de auditoría difiere del corte impreso. Para actualizarlo, revisar el estado y ejecutar sh reproducir.sh '+opcion+'.')
    guardado={r['origen']:r['sha256'] for r in corte['otros']}
    for k in AUXILIARES:
        p=AUD/k
        if p.is_file() and guardado.get(rel(p))!=sha(p):
            print('Aviso. Existe otra versión de',rel(p))

def texto_auditoria():
    c,filas,aristas,estados=datos_publicados()
    dt=datetime.datetime.fromisoformat(c['fecha'])
    dia=dt.strftime('%d/%m/%Y')
    hora=dt.strftime('%H:%M')
    n=len(filas)
    lineas=['## 4. Estado del examen por implicación',
        'Corte del '+dia+' a las '+hora+' en Santiago. La tabla de trabajo registra '+str(n)+' implicaciones y '+str(len(aristas))+' relaciones de dependencia. Cada fila se juzga bajo sus propias hipótesis. Las lecturas son internas, realizadas por agentes de inteligencia artificial. Ninguna de ellas constituye arbitraje externo.']
    nombres={'Verificado':('verificada','verificadas'),'Pendiente':('pendiente','pendientes'),
             'Condicional':('condicional','condicionales'),'Refutado':('refutada','refutadas'),
             'Pendiente por versión':('reabierta por cambio de versión','reabiertas por cambio de versión')}
    cifras=[str(estados[k])+' '+nombres[k][estados[k]!=1] for k in nombres if estados[k]]
    lineas+=['**Balance.** De las '+str(n)+' implicaciones hay '+', '.join(cifras[:-1])+' y '+cifras[-1]+'. Las filas verificadas incluyen lemas bajo supuestos expresos que se comprueban al aplicarlos.' if len(cifras)>1 else '**Balance.** '+cifras[0]+'.']
    for g in c['grupos']:
        vals=g['filas']
        cuentas=Counter(vals.values())
        piezas=[]
        for k,v in nombres.items():
            total=cuentas[k]
            if not total:continue
            texto=str(total)+' '+v[total!=1]
            if k!='Verificado' and len(cuentas)>1 and total<5:
                texto+=' ('+', '.join(cod for cod,e in vals.items() if e==k)+')'
            piezas.append(texto)
        if 'Q01' in vals:
            lineas.append('## 5. Presiones, contacto y regreso a la ley ordinaria')
            lineas.append('La [comparación](#sR-9) distingue el punto marcado y el nuevo relleno ordinario. Las filas refutadas registran extensiones que el argumento evita. Los códigos con sufijo identifican variantes u objeciones.')
        if 'J51' in vals:
            lineas.append('## 6. Perfil, curvatura y aplicación al paisaje')
            lineas.append('La [síntesis](#sR-10) distingue AC1–AC3 bajo (CU) de A08–A09 con curvatura deducida. El dictamen interno es favorable para el paisaje y la semilla en ambas rutas.')
        if 'K01' in vals:
            lineas.append('## 7. Núcleos de transición y dos pruebas de compacidad')
            lineas.append('L18–L24 identifican las medidas de pares conservando la altura completa y deducen el adjunto. L25 y L16 usan [la prueba directa](#cQ59B) con varias componentes del horizonte estacionario. A10 separa la semilla de la identificación conjunta. R08–R10 controlan la entrada de referencia. La ruta alternativa K01–K10 incluye el módulo de cualquier trayectoria casi óptima.')
        if 'D01' in vals:
            lineas.append('## 8. Aplicaciones y frontera del cono')
            lineas.append('D01–D06 y D08 se verifican para sus leyes de entrada. D07 y D09 suponen que el precio cero sea interior. DF8 pregunta por el signo que decidiría esas aplicaciones. DE18 recupera el precio extremo en sentido extendido. Los controles simultáneos de DE13–DE17 mantienen la condición de precio extremo finito.')
        if 'LH1' in vals:
            lineas.append('## 9. Barreras y tasas de transición a tiempo finito')
            lineas.append('La [comparación de masas](#cQ139) se aplica antes de identificar el campo. LE6 trata la [curva para una entrada](#cQ143) y LE9 mejora el error de los [vectores de dimensión fija](#cQ145).')
        if 'LG1' in vals:
            lineas.append('La [síntesis de tasas](#sR-11) distingue LG8 para una semilla de LM12, LC4 y LY8 para el campo. LY8 usa LT4. La [cota de tres geodésicas](#cQ159) en LT8 y las [aplicaciones](#cQ163) de LT9 se prueban por separado.')
        if 'LK1' in vals:
            lineas.append('## 10. Geodésicas disjuntas y error de potencia para el campo')
            lineas.append('Las [dos estimaciones geométricas](#sQ165-6) son de igual orden para una cantidad fija de caminos. Para OSBD, LZ11 trata los rectángulos. [LW9 y LW11](#sR-12) usan en cambio pruebas en la norma máxima para listas que crecen con el tiempo.')
        if 'LV1' in vals:
            lineas.append('## 11. Desplazamientos y caracterización desde espigas')
            lineas.append('La [traslación constante](#sR-13) requiere una losa común. Las franjas se controlan por grupos. Las [densidades condicionales](#sR-14) requieren rango pleno. LV12 y LV22 muestran qué falla al omitir estas condiciones.')
        if 'LX1' in vals:
            lineas.append('La [prueba por colas](#sR-15) da el horizonte de pendientes finitas. La [vía de operadores](#sR-16) usa una sola marginal al aplicarse a OSBD. LX22 documenta el dominio corregido en [O99](#o99). La objeción [O98](#o98) atañe a la identificación desde una fila.')
        rango=rangos(vals)
        # Las variantes verificadas con sufijo cuentan dentro de la familia.
        extras=[k for k,v in vals.items() if v=='Verificado' and not k[-1].isdigit()]
        if extras:rango+=', incluye '+', '.join(extras)
        titulo=g['titulo'].replace('III.83 §1','[III.83](@83) §1')
        lineas.append('- **'+titulo+'** ('+rango+'). '+', '.join(piezas)+'.')
    lineas+=['El informe adjunto identifica la versión con su huella completa. Cualquier cambio de hipótesis o de prueba exige revisar los pasos afectados y sus aplicaciones. El arbitraje externo sigue pendiente.']
    return '\n\n'.join(lineas)

def alta(args):
    p=comprobar_ruta(O2/args.alta).resolve()
    if not p.is_relative_to(O2.resolve()) or p.suffix!='.md' or not p.is_file():
        raise ValueError('El alta debe ser una nota Markdown existente y relativa a avances/objetivo_2.')
    if p not in pendientes():raise ValueError('La nota ya está incluida o no es una demostración nueva.')
    r=comprobar_ruta(AV/args.revision).resolve()
    if not r.is_relative_to(AV.resolve()) or r.suffix!='.md' or not r.is_file():
        raise ValueError('Se esperaba una revisión Markdown existente, relativa a avances/.')
    if not args.parte.strip() or not args.sumario.strip() or not args.lugar.strip():
        raise ValueError('Se necesita parte, sumario y ubicación del dictamen.')
    g=args.grupo or p.parent.name
    if g in ('intro','bases','distancia','ensayos','aux','balance') or not re.fullmatch(r'[a-z][a-z_0-9]*',g):
        raise ValueError('Identificador de libro no válido')
    altas=json.loads(leer(FU/'altas.json'))
    info=json.loads(leer(FU/'guias.json'))
    if g not in GR:
        if not (args.titulo_libro and args.intro):raise ValueError('Un libro nuevo requiere título e introducción.')
        info[g]={'intro':args.intro}
    titulo,cuerpo=fuente(p)
    n=1+max(int(i) for i in UN if i.isdigit())
    altas.append(dict(numero=n,archivo=str(p.relative_to(O2)),sha256=sha(p),grupo=g,
       titulo_libro=args.titulo_libro,parte=args.parte,revision=rel(r),lugar=args.lugar,sumario=args.sumario))
    if not args.ensayo:
        jsonout(FU/'altas.json',altas)
        if g not in GR:jsonout(FU/'guias.json',info)
    print('Ensayo de alta' if args.ensayo else 'Alta registrada',n,titulo,rel(r),args.lugar)

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--alta',metavar='LIBRO/NOTA.md')
    for op in ('revision','lugar','grupo','parte','sumario','titulo-libro','intro'):
        ap.add_argument('--'+op,default='')
    ap.add_argument('--ensayo',action='store_true')
    ap.add_argument('--corte-auditoria',action='store_true')
    args=ap.parse_args()
    comprobar_proteccion()
    if args.corte_auditoria:corte_auditoria()
    if args.alta:alta(args)
    else:inventariar()
    if (FU/'corte_auditoria.json').is_file():aviso_auditoria()
if __name__=='__main__':main()
