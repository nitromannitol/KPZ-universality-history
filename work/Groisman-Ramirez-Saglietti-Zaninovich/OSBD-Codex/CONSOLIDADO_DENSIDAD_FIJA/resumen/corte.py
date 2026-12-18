"""Cotejo de la síntesis con el corte archivado. No sigue enlaces de la tabla."""
from __future__ import annotations
import csv
import hashlib
import json
import re
from collections import Counter
from pathlib import Path

BASE = Path(__file__).resolve().parent
EDICION = BASE.parent
# El balance y la fecha se deducen del mismo corte usado por la monografía.
# Los estados científicos deben respetar el alcance revisado en ambos documentos.
import sys
from datetime import datetime
sys.path.append(str(EDICION/'scripts'))
from alcance import ESTADO, estado_texto, validar_estados, REFUTADAS, CONDICIONALES, PENDIENTES
from tabla import AUXILIARES

CORTE=json.loads((EDICION/'fuentes/corte_auditoria.json').read_text())
METRICAS=json.loads((EDICION/'control/verificacion.json').read_text())
FECHA=CORTE['fecha']
HUELLA=CORTE['sha256']
DICTAMEN,=(r['sha256'] for r in CORTE['otros'] if r['origen'].endswith('/DICTAMEN.md'))
PAGINAS=METRICAS['paginas']
ARISTAS=METRICAS['aristas_auditoria']
ESTADOS=dict(Counter(s for grupo in CORTE['grupos'] for s in grupo['filas'].values()))
meses='enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre'.split()
momento=datetime.fromisoformat(FECHA)
DIA=f'{momento.day} de {meses[momento.month-1]} de {momento.year}'
np=ESTADOS.get('Pendiente',0)
PENDIENTE='una cuestión pendiente' if np==1 else str(np)+' cuestiones pendientes'

def completar(texto):
    campos={'fecha_mayusculas':DIA.upper(),'fecha':DIA,'hora':FECHA[11:19],'paginas':PAGINAS,
            'filas':sum(ESTADOS.values()),'aristas':ARISTAS,'verificadas':ESTADOS['Verificado'],
            'condicionales':ESTADOS['Condicional'],'refutadas':ESTADOS['Refutado'],
            'pendiente_en_texto':PENDIENTE}
    for campo,valor in campos.items():
        texto=texto.replace('[['+campo+']]',str(valor))
    exigir('[[' not in texto and ']]' not in texto, 'Variable editorial sin resolver')
    return texto

def exigir(condicion, motivo):
    if not condicion:
        raise ValueError(motivo)


def suma(archivo):
    return hashlib.sha256(archivo.read_bytes()).hexdigest()


def localizadores(texto):
    """Cada fila tiene un lugar de lectura en el resumen y una línea de la tabla."""
    paginas = {
        'F': 'forma', 'M': 'forma', 'X': 'forma', 'S': 'forma',
        'P': 'vacio', 'C': 'contactos', 'B': 'contactos', 'H': 'presion', 'Q': 'presion',
        'Y': 'contactos', 'J': 'contactos',
        'K': 'campo', 'KG': 'notas', 'L': 'identifica', 'R': 'identifica',
        'A': 'identifica', 'D': 'entradas', 'AC': 'ruta',
        'U': 'campo', 'UC': 'curvatura', 'T': 'forma', 'AE': 'identifica',
        'LB':'identifica', 'CI':'ruta', 'KN':'campo', 'JM':'contactos',
        'JP':'contactos', 'JQ':'curvatura', 'JV':'contactos',
        'DE':'agenda','DF':'agenda','DP':'agenda','DU':'agenda','DX':'agenda',
        'LU':'identifica','LH':'tasas','LF':'tasas','LE':'tasas',
        'LM':'tasas','LG':'tasas','LC':'tasas','LT':'tasas','LY':'tasas',
        'LK':'geometria','LZ':'tasas','LW':'tasas','LV':'campo','LX':'identifica',
    }
    guia = {}
    for linea, fila in enumerate(texto.splitlines(), 1):
        m = re.match(r'^\| (([A-Z]+)(\d+)[a-z]?) \|', fila)
        if not m:
            continue
        codigo, clave, numero = m.groups()
        n = int(numero)
        destino = paginas[clave]
        if clave=='LV' and n>=19:destino='alturas'
        elif clave=='LX' and 7<=n<=21:destino='tasas'
        elif codigo in {'LT5','LT6','LT7','LT8'}:destino='geometria'
        elif (clave == 'C' and n <= 6) or (clave == 'P' and n >= 8) or codigo in {'M48', 'M48r'}:
            destino = 'arista'
        elif clave == 'P' and 4 <= n <= 7:
            destino = 'contactos'
        elif clave == 'B' and n <= 7:
            destino = 'vacio'
        elif clave == 'Y' and n <= 6:
            destino = 'ruta'
        elif codigo == 'Q13' or (clave == 'J' and 59 <= n <= 69 and n != 65):
            destino = 'curvatura'
        elif clave == 'J' and (n == 65 or 71 <= n <= 73):
            destino = 'forma'
        elif codigo in {'A08', 'A09', 'A10'}:
            destino = 'balance'
        exigir(codigo not in guia, f'Fila duplicada en el archivo {codigo}')
        guia[codigo] = (destino, linea)
    return guia


def comprobar(pp):
    fuentes = EDICION/'fuentes'
    control = EDICION/'control'
    origen = fuentes/'tabla_auditoria.txt'
    archivo = fuentes/'corte_auditoria.json'
    dictamen = fuentes/'archivo_auditoria'/(DICTAMEN + '.md')
    metricas = control/'verificacion.json'
    tabla = control/'implicaciones.tsv'
    grafo = control/'dependencias.tsv'
    volumen = EDICION/'OSBD_Densidad_Fija_Completo.pdf'
    resultados = fuentes/'resultados.md'
    informe = EDICION/'INFORME_REVISION.md'
    manifiesto = control/'edicion.sha256'
    custodia = {nombre: huella for huella, nombre in
                (l.split('  ', 1) for l in manifiesto.read_text().splitlines())}
    corte = json.loads(archivo.read_text())
    auxiliares = set(AUXILIARES)
    exigir(Counter(f['origen'] for f in corte['otros']) ==
            Counter('avances/auditoria_kpz/' + nombre for nombre in auxiliares),
            'Faltan documentos auxiliares del corte o hay duplicados')
    refs = {origen, archivo, metricas, tabla, grafo, volumen, resultados, informe,
            EDICION/'MAPA_DEPENDENCIAS.md'}
    contenidos={}
    for ficha in corte['otros']:
        h = ficha['sha256']
        exigir(re.fullmatch('[a-f0-9]{64}', h), 'Huella de auxiliar inválida')
        ruta = fuentes/'archivo_auditoria'/(h + Path(ficha['origen']).suffix)
        exigir(not ruta.is_symlink() and suma(ruta) == h, 'Copia distinta de ' + ficha['origen'])
        refs.add(ruta)
        contenidos[h]=ruta.read_bytes()
    anexo=fuentes/'auditoria.json'
    extra=fuentes/'suplemento.json'
    indice_q=control/'capitulos.tsv'
    destinos=control/'destinos.tsv'
    refs.update([anexo,extra,indice_q,destinos,control/'resultados.tsv',EDICION/'scripts/alcance.py',
                 EDICION/'scripts/tabla.py',EDICION/'scripts/limites.py'])
    acta=json.loads(anexo.read_text())
    exigir(acta['tabla_sha256']==HUELLA and acta['suplemento_sha256']==suma(extra),
            'Cambió el suplemento con respecto al corte')
    with destinos.open() as f:
        anclas={r['destino']:int(r['página']) for r in csv.DictReader(f,delimiter='\t')}
    with indice_q.open() as f:
        capitulos={r['capítulo']:r for r in csv.DictReader(f,delimiter='\t') if re.fullmatch(r'Q(?:\d+|59B)',r['capítulo'])}
    exigir(list(capitulos)==[a['id'] for a in acta['archivos']], 'Capítulos Q del índice')
    control_q={'Q0':'DICTAMEN.md','Q1':'prueba/00_introduccion.md','Q52':'prueba/52_abrir.md',
               'Q53':'prueba/53_browniano.md','Q55':'prueba/55_cocientes.md','Q59':'prueba/72_transicion.md',
               'Q59B':'prueba/72_unicidad.md','Q63':'prueba/76_conclusion.md','Q65':'REVISION_HUMANA.md','Q118':'OTROS_DATOS.md',
               'Q128':'alternativas/fila_exacta.md','Q129':'lecturas/fila_exacta.md',
               'Q130':'alternativas/compacto_frente.md','Q131':'lecturas/compacto_frente.md','Q132':'OBJECIONES.md',
               'Q133':'alternativas/excursiones.md','Q134':'alternativas/excursion_fija.md',
               'Q135':'lecturas/serie.md','Q136':'alternativas/hueco_browniano.md',
               'Q137':'alternativas/finito_entrada.md','Q138':'alternativas/finito_visitas.md',
               'Q139':'alternativas/finito_barreras.md','Q140':'lecturas/finito_entrada.md',
               'Q141':'lecturas/horizonte.md','Q142':'lecturas/segunda_unicidad.md',
               'Q143':'lecturas/espigas_cuantitativas.md','Q144':'lecturas/revisar_espigas.md',
               'Q145':'alternativas/semilla_tasa.md','Q146':'alternativas/columna_gibbs.md',
               'Q147':'alternativas/finito_perfil.md','Q148':'lecturas/intercambio_cuantitativo.md',
               'Q149':'lecturas/revisar_intercambio.md','Q150':'alternativas/finito_campo.md',
               'Q151':'lecturas/revisar_campo.md','Q152':'alternativas/cuspides.md',
               'Q153':'lecturas/revisar_cuspides.md','Q154':'lecturas/mejora_semilla.md',
               'Q155':'lecturas/revisar_potencia_semilla.md','Q156':'alternativas/tres_puentes.md',
               'Q157':'lecturas/disjuntas.md','Q158':'lecturas/puentes_gibbs.md',
               'Q159':'alternativas/triple_exacto.md','Q160':'lecturas/revisar_triple.md',
               'Q161':'lecturas/separacion_airy.md','Q162':'lecturas/revisar_separacion_airy.md',
               'Q163':'alternativas/liberar.md','Q164':'alternativas/palabras_bruhat.md',
               'Q165':'lecturas/revisar_bruhat.md','Q166':'lecturas/potencia_matriz.md',
               'Q167':'lecturas/revisar_matriz.md','Q168':'alternativas/potencia_campo.md',
               'Q169':'lecturas/revisar_potencia_campo.md','Q170':'lecturas/impugnar_campo.md',
               'Q171':'lecturas/desafio_masas.md','Q5':'prueba/04_listas.md','Q18':'prueba/17_contactos.md',
               'Q172':'alternativas/trasladar_hoja.md','Q173':'lecturas/franja_lineal.md',
               'Q174':'alternativas/trasladar_paisaje.md','Q175':'lecturas/impugnar_losa_traslacion.md',
               'Q176':'alternativas/alturas_simultaneas.md','Q177':'alternativas/regularidad_alturas.md',
               'Q178':'lecturas/revisar_alturas_simultaneas.md','Q179':'alternativas/colas_horizonte.md',
               'Q180':'alternativas/dos_huecos_inversos.md','Q181':'lecturas/revisar_huecos_inversos.md',
               'Q182':'alternativas/bilateral_finita.md','Q183':'lecturas/revisar_bilateral.md',
               'Q184':'alternativas/identificar_espigas.md','Q185':'lecturas/impugnar_espigas_dz.md'}
    exigir(set(control_q)<=set(capitulos),'Faltan demostraciones del corte')
    for t in ('o90','o91','o92','cQ59B','sQ162-9-2','sQ160-5','sQ169-1','sQ171-5','sQ171-6','sR-11','sR-12',
              'o93','o94','o95','o96','o97','o98','o99','sR-13','sR-14','sR-15','sR-16','sQ175-9','sQ178-6','sQ181-7','sQ183-4','sQ184-7','sQ185-2'):exigir(t in anclas,'Falta la remisión a '+t)
    for a in acta['archivos']:
        k=a['id']
        if k in control_q:
            exigir(control_q[k]==a['archivo'], 'Corregir la remisión a '+k)
        s=capitulos[k]
        ruta=fuentes/'archivo_auditoria'/(a['sha256']+'.md')
        exigir(str(ruta.relative_to(EDICION.parent))==s['fuente'] and not ruta.is_symlink()
                and suma(ruta)==a['sha256']==s['sha256 de archivo'], 'Original distinto de '+k)
        exigir(anclas['c'+k]==int(s['primera página'])<=int(s['última página'])<=PAGINAS,'Páginas de '+k)
        refs.add(ruta)
    for ruta in refs:
        exigir(custodia.get(str(ruta.relative_to(EDICION))) == suma(ruta),
                f'La entrega de la monografía cambió en {ruta.name}')
    met = json.loads(metricas.read_text())
    exigir(corte['fecha'] == FECHA and
            suma(origen) == corte['sha256'] == met['sha256_tabla_auditoria'] == HUELLA,
            'Cambió el corte de la monografía. Cotejar antes de actualizar el resumen.')
    exigir([r['sha256'] for r in corte['otros'] if r['origen'].endswith('/DICTAMEN.md')]
            == [DICTAMEN] and suma(dictamen) == DICTAMEN, 'Cambió el dictamen archivado')
    exigir(corte['estado_general']==estado_texto(corte,contenidos)==ESTADO, 'Revisar el dictamen global')
    estados = {n: est for g in corte['grupos'] for n, est in g['filas'].items()}
    validar_estados(estados)
    exigir(Counter(estados.values()) == ESTADOS and len(estados) == met['filas_auditoria'] == sum(ESTADOS.values()),
            'Balance')
    exigir(met['auxiliares_auditoria'] == len(auxiliares) and
            met['versiones_primarias_auditoria'] == len(estados), 'Versiones del corte')
    exigir([met[k + '_auditoria'] for k in ('verificadas', 'condicionales', 'refutadas', 'pendientes')]
            == [ESTADOS['Verificado'], ESTADOS['Condicional'], ESTADOS['Refutado'], len(PENDIENTES)], 'Balance en las métricas de la monografía')
    exigir({n for n, est in estados.items() if est == 'Refutado'} == REFUTADAS,
            'Refutaciones')
    exigir({n for n, est in estados.items() if est == 'Condicional'} ==
            CONDICIONALES, 'Condicionales')
    exigir(met['paginas'] == PAGINAS and met['capitulos_numericos'] == 277, 'Extensión de la monografía')
    exigir(met['capitulos_nucleo']==65 and met['capitulos_suplemento']>=81, 'Localizadores del bloque Q')
    texto = origen.read_text()
    guia = localizadores(texto)
    exigir(guia.keys() == estados.keys(), 'Faltan filas en la guía de lectura')
    with tabla.open() as f:
        filas = list(csv.DictReader(f, delimiter='\t'))
    exigir(len(filas) == len(estados) and
            {r['código']: r['estado y prueba'].split(' · ')[0] for r in filas} == estados,
            'Estados en TSV')
    with grafo.open() as f:
        aristas = [(r['premisa'], r['aplicación']) for r in csv.DictReader(f, delimiter='\t')]
    orden = {r['código']: i for i, r in enumerate(filas)}
    exigir(' → '.join(orden) in texto.splitlines(), 'Orden del archivo')
    propias = []
    lineas = texto.splitlines()
    tramos = {n:g['titulo'] for g in corte['grupos'] for n in g['filas']}
    for i, r in enumerate(filas, 1):
        n = r['código']
        valores = [v.strip() for v in lineas[guia[n][1]-1].strip('|').split('|')]
        limpios = [re.sub(r'\[([^]]+)\]\([^)]+\)', r'\1', v).replace('<br>', ' · ').replace(chr(96), '')
                   for v in valores]
        exigir(len(valores) == 9 and list(r.values()) == [str(i), tramos[n], *limpios],
                f'Revisar la fila {n}')
        if r['insumos'] != '—':
            propias.extend((premisa, n) for premisa in r['insumos'].split(', '))
    exigir(len(aristas) == len(set(aristas)) == met['aristas_auditoria'] == ARISTAS
            and Counter(propias) == Counter(aristas) and
            all(orden[a] < orden[b] and estados[a] != 'Refutado' for a, b in aristas),
            'Dependencias de la monografía')
    from tabla import datos_publicados
    from alcance import comprobar_cierre
    _,filas_edicion,_,_=datos_publicados()
    rutas=next(contenidos[aux['sha256']].decode() for aux in corte['otros'] if aux['origen'].endswith('/RUTAS.md'))
    exigir(comprobar_cierre(filas_edicion,rutas)==met['rutas_cotejadas'], 'Rutas de la edición')
    exigir([(p[0],p[-1].count('teorema 1.3'),p[-1].count('teorema 1.1')) for p in pp
             if 'teorema 1.3' in p[-1] or 'teorema 1.1' in p[-1]]==[('identifica',1,1)],
            'Separar el argumento principal de Q59B y el contraste entre los dos teoremas de DZ en LX27')
    exigir(not any('2302.00097' in p[-1] for p in pp), 'Revisar el reemplazo del control de la columna en O92')
    fragmentos = {
        'balance': ('Dictamen interno favorable', 'H08', 'J47–J49', 'A08–A09','A10','Q59B', 'B_T^2',
                    'AC1–AC2', 'AC3', 'III.101', 'III.102', 'arbitraje externo'),
        'campo': ('Insumos de la identificación', 'U01–U04', 'K09', 'K01–K10', 'A08–A09', '(IB)','LV11','LV15','Q172–Q175','rectángulos de cualquier dimensión'),
        'alturas':('LV25','Gevrey','O96','LV27','Q176–Q178','cubo de lado'),
        'ruta': (f'{len(estados)} implicaciones', f'{ARISTAS} dependencias',
                 f"{ESTADOS['Verificado']} verificadas", f"{ESTADOS['Condicional']} condicionales",
                 f"{ESTADOS['Refutado']} extensiones refutadas", f'{PAGINAS} páginas',
                 PENDIENTE, DIA+', '+FECHA[11:19], 'UC2', 'UC3', 'AC1–AC2', 'AC3',
                 'III.92', 'desempate inferior', r'\min(1,n/R_T)', 'Y01–Y06', 'III.100'),
        'notas': ('KG1–KG2',), 'vacio': ('B01–B07',), 'arista': ('M48r', 'C01–C06', 'P08–P10'),
        'contactos': ('B08–B15', 'C07–C18', 'C13', 'C12r', 'C18', '1/11', '148e^h', '(IB)',
                      r'\frac{1-2\Theta}{3-\Theta}', r'\frac{1-\Theta}{3-\Theta}', 'casi toda terna',
                      'Y07–Y22', 'J01–J50', 'J47 y J49', 'J46r', 'esperanza ordinaria',
                      r'C\exp\{-a(\log m)^{1/5}\}', 'J51–J57', 'J80–J90', 'J85 mejora', 'J89–J90', 'browniano bilateral de III.101'),
        'forma': ('F23r', 'S01–S35', 'X01–X16', 'S31', 'S32–S35', r'R_T=B_T^2'),
        'curvatura': ('Q13', r'Tg(c)-\mathbb E H^+(T,n)\asymp T^{1/3}', 'J59–J64', 'UC1–UC3', 'J62 obtiene', r'\exp\{-d_K(\log(1/h))^{1/5}\}'),
        'presion': ('H01–H08', 'Q01–Q12', 'Q06–Q12', r'\asymp_D B_T^2', r'\lambda^2w_\lambda',
                    'mayores que uno', 'GUE para direcciones móviles', r'\sigma^3/12',
                    'Q20–Q21', 'Q22–Q23', 'vía directa por E', r'\chi^2/48', 'incluso a parámetro cero'),
        'identifica': ('L01–L16', 'R01–R07','L18–L25','R08–R09','identidad adjunta',
                       'LU1–LU7','Q59B','O91','O92','dos puentes libres',r'\ell^{1.89}','término lineal','rampas','LX6','LX27','LX29',
                       'Prueba el teorema 1.3','ley de (6)','O99','O98 cuestiona un paso de la prueba del teorema 1.1'),
        'geometria': ('LK5','LK6','LT8','Q164–Q165','geodésicas disjuntas'),
        'tasas': ('LF6','LE6','LE9',r'\sqrt{\log T}','Q143–Q171','LF7','LF8','LG8','LM12','LC4','LY8','LT4','LT9','LZ11','LW9','LW11','1.5057','sin usar la ley límite de OSBD','LX21','dos huecos','marcas locales'),
        'fuentes': ('1108.2291v2','2203.13242v8','LU1–LU7','Q59B','2504.15837v2','modelo (2)','LW9'),
        'entradas': ('D08','D09','D07','precio cero interior',r'\mathcal A_{2\to1}'),
        'agenda': ('En la punta', 'línea local queda en pausa', 'signo de', 'Q119–Q131','Q133–Q135','DX10'),
    }
    paginas = {p[0]: p[-1] for p in pp}
    for pagina, terminos in fragmentos.items():
        for termino in terminos:
            exigir(termino in paginas[pagina], f'Revisar {pagina} y la mención de {termino}')
    exigir(all(destino in paginas for destino, _ in guia.values()), 'Referencia sin página')
    return guia, refs, {
        'dictamen_global': corte['estado_general'], 'corte_monografía': corte['fecha'],
        'sha256_tabla': HUELLA, 'sha256_dictamen': DICTAMEN, 'sha256_monografía': suma(volumen),
        'auxiliares_archivados': len(auxiliares),
        'páginas_monografía': met['paginas'], 'implicaciones': len(estados),
        'dependencias': len(aristas), 'estados': ESTADOS, 'filas_localizadas': len(guia),
        'capítulos_núcleo':met['capitulos_nucleo'], 'capítulos_suplemento':met['capitulos_suplemento'],
        'rutas':met['rutas_cotejadas'],
    }


if __name__ == '__main__':
    import argparse
    import compilar
    argparse.ArgumentParser(description=__doc__).parse_args()
    print(json.dumps(comprobar(compilar.pages())[-1], indent=2, ensure_ascii=False))
