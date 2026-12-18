"""Cotejo de fórmulas, versiones, destinos, páginas y galerías de la monografía.

Puede ejecutarse sobre una edición publicada o sobre la salida temporal.
Los controles no califican como verificada ninguna implicación matemática.
"""
import os
import io
import re
import sys
import json
import datetime
import shutil
import subprocess
import collections
import argparse
import unicodedata
from pathlib import Path
import hashlib
import numpy as np
import pypdf
import pdfplumber
import pypdfium2 as pf
from PIL import Image, ImageDraw
from formulas import QUADS, SEPARAR
from editar import (BASE,RAIZ,AV,O2,ED,FU,CT,TEMP,UN,GR,ECS,TAGS,PROSA,REMIT,CITAS,NOMBRE,
                    DUDAS,MARCADAS,leer,escribir,rel,clave,jsonout,edicion,formula,salto,nombre,
                    CLAVES,REVISADAS,ALCANCE,guias,lista_bib)
from texto import SECCIONES, BIB, OBJECIONES, CAPITULO_OBJ, VERSIONES
from alcance import ESTADO,validar_estados,comprobar_cierre
from tabla import AUXILIARES,datos_publicados,copias_auxiliares,cotejar_versiones,rangos
from inventario import (comprobar_proteccion,pendientes,originales,sha,aviso_auditoria,
                        AUDIT,AUD,DIA,corte_auditoria)

def exigir(condicion,*detalle):
    if not condicion:raise ValueError(' · '.join(str(x) for x in detalle))

def normal(s):
    return re.sub(r'\s+','',s)

def matematicas(s):
    return re.findall(r'\$([^$\n]+)\$','\n'.join(s.split('$$')[::2]))

def limpiar_corte(k,t):
    """Inversa de los saltos de línea editoriales. No elimina operadores."""
    if k in QUADS:
        pref=r'\begin{gathered}'+'\n'
        suf='\n'+r'\end{gathered}'
        exigir(t.startswith(pref) and t.endswith(suf),k,'gathered')
        t=t[len(pref):-len(suf)].replace('\\\\\n',' ')
    elif k in SEPARAR:
        pref=r'\begin{aligned}'+'\n&'
        suf='\n'+r'\end{aligned}'
        exigir(t.startswith(pref) and t.endswith(suf),k,'aligned')
        t=t[len(pref):-len(suf)].replace('\\\\\n'+r'&\qquad{}',' ')
    return normal(re.sub(r'\\q?quad\b',' ',t))

def cotejar_originales():
    grupo=collections.defaultdict(list)
    for i,a in UN.items():
        if a.clase not in ('guía','síntesis'):grupo[a.path].append(i)
    def formulas(s):return collections.Counter(normal(x) for x in s.split('$$')[1::2])
    def inline(s):
        return collections.Counter(normal(x) for x in re.findall(r'\$([^$]+)\$','\n'.join(s.split('$$')[::2])))
    nd=ni=0
    resumen=[]
    for p,ids in sorted(grupo.items()):
        origen=leer(p)
        if ids[0].startswith('Q'):
            from catalogo import FICHAS_Q
            from suplemento import seleccionar
            exigir(len(ids)==1,'Fuente de auditoría duplicada',p)
            ficha=FICHAS_Q[ids[0]]
            encabezado,parte=seleccionar(origen,ficha)
            # El título es editorial. La comparación cubre todos los apartados
            # publicados y sólo excluye las secciones de relectura no elegidas.
            origen=parte
        fuente='\n\n'.join(UN[i].texto for i in ids)
        f0=formulas(origen);f1=formulas(fuente)
        exigir(f0==f1,'Fórmulas en el original',rel(p),str(f0-f1)[:200],str(f1-f0)[:200])
        m0=inline(origen);m1=inline(fuente)
        exigir(not m0-m1,'Matemática en línea ausente',rel(p),str(m0-m1)[:200])
        nd+=sum(f0.values());ni+=sum(m0.values())
        resumen.append([rel(p),','.join(ids),sum(m0.values()),sum(f0.values()),sha(p)])
    # Los capítulos Z1–Z10 proceden de la versión de lectura. Se cotejan
    # también con la recopilación de la que se extrajeron.
    Z='\n\n'.join(UN['Z'+str(i)].texto for i in range(11))
    exigir(formulas(leer(AV/'prueba_objetivo.md'))==formulas(Z),'Cotejo de Z0–Z10')
    return resumen,nd,ni

def fuentes():
    if not __debug__:raise RuntimeError('Ejecutar sin -O')
    nbase=comprobar_proteccion()
    originales_tabla,norig,ni=cotejar_originales()
    md=leer(FU/(NOMBRE+'.md'))
    tex=leer(FU/(NOMBRE+'.tex'))
    # Volver a ensamblar los dos documentos detecta cualquier desfase entre original,
    # ajustes editoriales, sumario y versión distribuida.
    MARCADAS.clear();DUDAS.clear();REMIT.clear();CITAS.clear()
    exigir(tex==edicion(False).strip(),'TeX desactualizado')
    exigir(md==edicion(True).strip(),'Markdown desactualizado')
    exigir('.md' not in tex and '.md' not in md,'Rutas locales sin transformar')
    for formato,s in [('TeX',tex),('Markdown',md)]:
        exigir('??' not in s and '\ufffd' not in s,formato,'caracteres sin resolver')
    exigir(not re.search(r'\\choose\b|\\atop\b',tex),'Combinaciones de TeX sin normalizar')
    destinos=collections.Counter(re.findall(r'<a id="([^"]+)"></a>',md))
    enlaces=collections.Counter(re.findall(r'\]\(#([^)]+)\)',md))
    exigir(set(destinos.values())=={1},'Anclas repetidas en Markdown',destinos.most_common(4))
    exigir(not (enlaces.keys()-destinos.keys()),'Enlaces de Markdown pendientes',enlaces.keys()-destinos.keys())
    exigir(CAPITULO_OBJ and 'O89' in OBJECIONES and all(destinos[o.lower()]==1 for o in OBJECIONES),
           'Faltan las objeciones o sus destinos')
    for ref,ancla in re.findall(r'\[(O\d+)\]\(#([^)]+)\)',md):
        exigir(ref in OBJECIONES and ref.lower()==ancla,'La objeción debe abrir su propio apartado',ref,ancla)
    exigir('justificación de (30) del [§3](#sQ0-3)' not in md,
           'El §3 de DZ v3 no es el §3 del dictamen')
    # Hay dos lemas Masas. La cota de LF6 para los tests de barrera
    # y la identidad sobre los contactos de Q18 tienen usos distintos.
    for cap in ('R','Q0','Q132','Q140','Q144','Q145','Q151','Q154','Q155','Q166','Q167','Q168','Q169','Q170','Q171','Q182','Q183','Q29','Q34','Q52'):
        cont=md.split('<a id="c'+cap+'"></a>',1)[1].split('<a id="c',1)[0]
        esperado='Q18' if cap in ('Q29','Q34','Q52') else 'Q139'
        apariciones=re.findall(r'\[\(Masas\)\]\(#([^)]*)\)',cont)
        exigir(set(apariciones)=={ECS[esperado,'Masas']},'Lema Masas equivocado',cap,apariciones)
    for referencia in ('[I §2](#sQ137-2)','[I §4](#sQ137-4)','[II §4](#sQ138-4)',
                       '[§4](#sQ130-4) entero de [N279](#cQ130)',
                       '[espigas §1](#sQ143-1)','[§2 de espigas](#sQ143-2)','[espigas §4](#sQ143-4)'):
        exigir(referencia in md,'Sección de otra nota sin precisar',referencia)
    # Evitar que N261 §8 abra el §8 de la lectura que cita a N261.
    versiones=re.findall(r'\[((?:[NV]\d{3}|AK\d\d))\]\(#c([A-Z0-9]+)\)',md)
    exigir(versiones and all(VERSIONES.get(a)==b for a,b in versiones),'Sigla o versión incorrecta')
    secciones=re.findall(r'\[((?:[NV]\d{3}|AK\d\d))\]\(#c([A-Z0-9]+)\)[, ]*\[§§?[\d.]+\]\(#s([A-Z0-9]+)-',md)
    for v,a,b in secciones:
        exigir(a==b or a=='Z0' and b.startswith('Z') or (a,b)==('U36','Z2'),'Referencia de sección distinta de la versión',v,a,b)
    exigir('[N261](#cQ125) [§8](#sQ125-8)' in md,'Falta la referencia a la ventaja de la punta')
    exigir('[(FinP)](#e25-3) de [V323](#c25)' in md,'La objeción O53 remite a FinP de V323')
    exigir('[(11)](#eQ106-38) de [N219](#cQ106)' in md,'Rótulo numérico del transporte puntual')
    exigir(len(UN)==len(re.findall(r'^\\capitulo\{',tex,re.M)),'Capítulos de TeX')
    exigir(len(UN)==sum(len(g['ids']) for g in GR.values()),'Catálogo incompleto')
    controles=json.loads(leer(CT/'consultas.json'))
    exigir(controles=={i+' '+x:TAGS[x] for i,x in DUDAS},'Registro de homónimos desactualizado')
    # Se comparan las fórmulas desplegadas, en orden, con sus expresiones originales.
    trozos_md=md.split('$$')
    n=sum(a.nformulas for a in UN.values())
    exigir(len(trozos_md)==2*n+1,'Delimitadores de Markdown',len(trozos_md),n)
    pos=0;indice=0;ntags=0
    patron=re.compile(r'^\\ecuacion\{([^}]+)\}\{([^}]+)\}\{([^}]*)\}\{%\n',re.M)
    partidas=list(patron.finditer(tex))
    exigir(len(partidas)==n,'Cantidad de fórmulas en TeX',len(partidas),n)
    inline_tex=[]
    for g in GR.values():
        for i in g['ids']:
            for j,raw in enumerate(UN[i].texto.split('$$')[1::2],1):
                k=f'e{i}-{j}';num=i+'.'+str(j)
                tag=re.findall(r'\\tag\{([^}]+)\}',raw)
                exigir(len(tag)<=1,'Varias etiquetas en una fórmula',k)
                name=tag[0] if tag else ''
                ntags+=len(tag)
                plain=re.sub(r'\\tag\{[^}]+\}','',raw).strip()
                visual=formula(salto(k,plain))
                exigir(limpiar_corte(k,visual)==limpiar_corte('',formula(plain)),k,'Signo alterado en el corte')
                esperado_md=visual+'\n'+r'\tag{'+num+(' · '+name if name else '')+'}'
                exigir(trozos_md[2*indice+1].strip()==esperado_md,k,'Transcripción de Markdown')
                m=partidas[indice]
                exigir(m.groups()==(k,num,name),k,'Identificador TeX',m.groups())
                eqtex=visual.replace(r'\begin{split}',r'\begin{aligned}').replace(r'\end{split}',r'\end{aligned}')+'\n}'
                exigir(tex.startswith(eqtex,m.end()),k,'Transcripción de TeX')
                inline_tex.extend(re.findall(r'\$([^$\n]+)\$',tex[pos:m.start()]))
                pos=m.end()+len(eqtex);indice+=1
    inline_tex.extend(re.findall(r'\$([^$\n]+)\$',tex[pos:]))
    inline_md=matematicas(md)
    exigir(inline_tex==inline_md,'Distinta matemática en línea en TeX y Markdown',len(inline_tex),len(inline_md))
    exigir(ntags+len(PROSA)==len(ECS),'Nombres de enunciados')
    exigir(len(re.findall(r'^\\consigna\{',tex,re.M))==len(ECS),'Falta entrada en el índice')
    corte,filas,aristas,estados=datos_publicados()
    copias=copias_auxiliares(corte)
    exigir(set(copias)==set(AUXILIARES),'Faltan auxiliares de auditoría')
    nv=cotejar_versiones(filas,copias)
    exigir(nv==len(filas),'Faltan versiones primarias')
    exigir(corte['estado_general']==ESTADO,'Hay que revisar el dictamen de la portada')
    estados_por_clave={f[1]:f[8].split(' · ')[0] for f in filas}
    for clave_ in ('F22','F23','S18','Y06','Y07','Y15','Y22','J28','J37','J38','J42','J46','J47','J48','J49','J50'):
        exigir(estados_por_clave.get(clave_)=='Verificado','Revisar las conclusiones del corte',clave_)
    for clave_ in ('J51','J52','J53','J54','J55','J56','J57','J59','J60','J61','J62','J63','J64','J65',
                   'J74','J79','J80','J81','J82','J83','J84','J85','UC1','UC2','AC1','AC2','U01','U02','U03',
                   'U04','A06m','A08','A09','Q20','Q21','Q22','Q23','Q24','T07','T08'):
        exigir(estados_por_clave.get(clave_)=='Verificado','Revisar perfil, curvatura y aplicación',clave_)
    validar_estados(estados_por_clave)
    cierre=comprobar_cierre(filas,copias['RUTAS.md'].read_text())
    exigir({'O'+str(n) for n in range(90,100)}<=OBJECIONES.keys(),'Faltan las objeciones a la identificación, los puentes o las extensiones')
    # N297 queda como antecedente. El capítulo 72 del núcleo actual
    # compara columnas por Gibbs con dos puentes y conserva la altura.
    exigir(VERSIONES.get('N333')=='Q59B' and VERSIONES.get('AK72')=='Q59'
            and VERSIONES.get('N297')!='Q59B','Revisar la versión de la prueba conjunta')
    for i,s in [('Q59B','Unicidad-campo'),('Q59B','Separación'),('Q59B','Rampas'),
                ('Q135','Signo-borrado'),('Q139','Masas'),('Q143','E2'),('Q145','Semilla'),
                ('Q59B','Columna'),('Q59B','Módulo-columna'),('Q147','Una'),('Q148','Hoja finita'),
                ('Q149','Global de listas'),('Q150','Campo finito'),('Q151','Banda'),
                ('Q152','Campo por orígenes'),('Q154','Semilla-potencia'),('Q156','Parada'),
                ('Q157','Estricto'),('Q157','Aceptación'),('Q158','Brechas con puntas integradas'),
                ('Q159','Triple'),('Q161','Hoja-log'),('Q161','Campo-log'),('Q163','Liberar'),
                ('R','SemillaLG8'),('R','CampoLY8'),('Q160','Concatenar'),('Q164','Varias'),
                ('Q165','Puntas'),('Q166','Matriz-potencia'),('Q166','Propagar'),('Q166','Pagar'),
                ('Q168','Hoja de potencia'),('Q168','Campo de potencia'),('Q168','Resto de la hoja'),
                ('Q169','Origen'),('Q169','Transferencia'),('R','HojaLW7'),('R','CampoLW9'),
                ('R','MargenLW5'),('R','VariasLK5'),
                ('Q172','Traslación'),('Q173','FL'),('Q174','TV del paisaje'),('Q174','Rectángulos mixtos'),
                ('Q176','Diferencias mixtas'),('Q177','Fourier condicional'),('Q177','Cajas locales'),
                ('Q179','Invariancia conjunta'),('Q180','Dos huecos'),('Q180','Separación por huecos'),
                ('Q182','Bilateral local'),('Q182','Patrón condicional'),('Q184','Contraste'),
                ('Q184','Operadores'),('Q184','Reemplazo'),('R','TrasladaLV11'),('R','MezclaLV15'),
                ('R','AlturasLV25'),('R','CajasLV27'),('R','HorizonteLX5'),('R','MarcasLX19'),
                ('R','OperadoresLX27'),('R','ContrasteLX24')]:
        exigir((i,s) in ECS,'Falta la demostración actual',i,s)
    suplementos='324 318 317 320 319 322 323 329 321 325 327 328 331 330 342 326 343 352 341 347 340 349 348 350 357 358 361 369 371 375 377 378 379 387 383 385 386 389 395 393'.split()
    for j,k in enumerate(suplementos,146):
        exigir(VERSIONES.get('N'+k)=='Q'+str(j),'Versión o capítulo incorrecto',k,j)
    exigir(VERSIONES.get('N354')=='Q1' and VERSIONES.get('N356')=='Q64'
           and 'Groisman' in UN['Q1'].texto and '2504.15837v2' in UN['Q64'].texto,
           'Controlar el antecedente de la semilla y la motivación')
    exigir(VERSIONES.get('N374')=='Q5' and VERSIONES.get('N368')=='Q18'
           and r'\mathbb E|M_b|\le 2j_z D' in UN['Q5'].texto and 'región medible determinista' in UN['Q18'].texto,
           'Revisar la estimación de listas y el recorte determinista de O93')
    exigir('O98' in UN['Q65'].texto and 'N395' in UN['Q65'].texto
           and 'sin pasar por el lema 3.2 ni por su teorema 1.1' in UN['Q184'].texto
           and 'intervalos temporales cerrados disjuntos' in UN['Q184'].texto
           and 'LX27' in UN['Q0'].texto and 'LX29' in UN['Q0'].texto and not VERSIONES.get('N398'),
           'Verificar la identificación de operadores, el alcance de O98 y las propuestas separadas')
    for i in ('Q59B','Q148','Q149','Q152','Q153'):
        exigir('2302.00097' not in UN[i].texto and 'Columna' in UN[i].texto,
               'Usar la comparación por puentes aprobada en O92',i)
    for i in ('119','188'):
        cont=md.split('<a id="c'+i+'"></a>',1)[1].split('<a id="c',1)[0]
        exigir('[(Liberar)](#'+ECS['Q163','Liberar']+')' in cont,'Falta la referencia a LT9',i)
    exigir(destinos['sQ162-9-2']==1 and not any(destinos[k] for k in
           ('sQ162-9-1','sQ162-10')),'Respetar el corte de las segundas lecturas')
    exigir(all(destinos[k]==1 for k in ('sQ160-5','sQ165-3','sQ169-1','sQ170-8','sQ171-5','sQ171-6',
           'sQ175-1','sQ175-9','sQ178-5','sQ178-6','sQ181-7','sQ183-2','sQ183-6','sQ185-2','sQ185-6')),
           'Revisar las demostraciones en los informes de segunda lectura')
    for i,q,t in [('Q165','Q164','Palabra'),('Q167','Q166','Columna'),('Q167','Q166','Inversión'),
                  ('Q170','Q168','Omitir'),('Q169','Q166','Inversión'),('Q164','Q159','Interior'),
                  ('Q170','Q166','Columna'),('Q171','Q57','Salida'),('Q180','Q157','Ventanas'),
                  ('Q182','Q168','Omitir'),('Q185','Q184','Resto'),('Q185','Q184','Local')]: 
        cont=md.split('<a id="c'+i+'"></a>',1)[1].split('<a id="c',1)[0]
        exigir('[('+t+')](#'+ECS[q,t]+')' in cont,'Verificar el uso de un rótulo homónimo',i,q,t)
    exigir('LT4' in UN['Q161'].texto and 'sin recurrir a LT8' in UN['Q161'].texto,
           'Precisar las dependencias de la tasa para el campo')
    for i in ('C','L2','29','R','Q1','Q57','Q59','Q63','Q64','Q65','Q115','PZ'):
        exigir('teorema 1.3' not in UN[i].texto and 'teorema de caracterización' not in UN[i].texto,
               'Revisar el argumento que cierra O91',i)
    exigir('LU1–LU7' in UN['R'].texto and 'Q59B' in UN['29'].texto,'El libro II debe emplear la nueva prueba')
    # Cada insumo cuenta con el corte archivado. Los libros y el núcleo
    # comparten una numeración editorial con prefijos distintos.
    from catalogo import FICHAS_Q
    nucleo=[f for i,f in FICHAS_Q.items() if not f.get('suplemento') and i!='Q0']
    extras=[f for f in FICHAS_Q.values() if f.get('suplemento')]
    exigir(nucleo and extras and any(f['archivo']=='OTROS_DATOS.md' for f in extras),
           'Faltan el núcleo o sus aplicaciones')
    for nombre_,pos in [('OrigenesY06',17),('ContactoY07',18),('EmpalmeJ38',19),('RegresoJ49',20),
                          ('PotenciaJ85',22),('PerfilJ57',23),('CocientesJ62',24)]:
        exigir(ECS.get(('R',nombre_))=='eR-'+str(pos),'Referencia de la síntesis de comparación',nombre_)
    exigir('[III.83](#c83) [§1](#s83-1)' in md or '[III.83](#s83-1) [§1](#s83-1)' in md,
           'Remisión de la escala local en el balance')
    exigir(sum(k.startswith('solv-int/9901004') for k in CLAVES)==1,'Referencia duplicada o ausente de Tracy y Widom')
    exigir('solv-int/9901004v2' in CLAVES and 'fórmula (24)' in tex,'Falta la versión o la fórmula GUE')
    r={'capitulos':len(UN),'libros':sum(d['sub'].startswith('Libro ') for d in GR.values()),
       'objeciones':len(OBJECIONES),'versiones_enlazadas':len(versiones),'secciones_de_version':len(secciones),
       'rutas_cotejadas':cierre,'capitulos_nucleo':len(nucleo),'capitulos_suplemento':len(extras),
       'dictamen':ESTADO,'filas_auditoria':len(filas),'aristas_auditoria':len(aristas),'sha256_tabla_auditoria':corte['sha256'],
       'auxiliares_auditoria':len(copias),'versiones_primarias_auditoria':nv,
       'verificadas_auditoria':estados['Verificado'],'condicionales_auditoria':estados['Condicional'],
       'refutadas_auditoria':estados['Refutado'],'pendientes_auditoria':estados['Pendiente']+estados['Pendiente por versión'],
       'capitulos_numericos':sum(i.isdigit() for i in UN),'sumarios':tex.count(r'\sumario{')-1,
       'fuentes_matematicas':len(originales_tabla),'formulas_originales':norig,'en_linea_originales':ni,
       'formulas':n,'en_linea':len(inline_tex),'rotulos':ntags,'enunciados_en_prosa':len(PROSA),
       'entradas_indice':len(ECS),'nombres_distintos':len(TAGS),
       'enunciados_numerados':sum(len(v) for v in MARCADAS.values()),
       'referencias_bibliograficas':len(list(lista_bib())),
       'anclas_md':len(destinos),'enlaces_md':sum(enlaces.values()),
       'remisiones_precisadas':len(REVISADAS),'secciones_precisadas':len(SECCIONES),
       'consultas_al_indice_por_homonimia':len(controles),
       'versiones_iniciales_cotejadas':nbase,'pendientes_de_incorporacion':[rel(x) for x in pendientes()]}
    return r,set(destinos),set(enlaces),originales_tabla

def latex(logpath,auxpath):
    texto=logpath.read_text(errors='replace')
    incidencias=[x.strip() for x in texto.splitlines() if re.search(
       r'Overfull |Missing character|(?:LaTeX|pdfTeX|Package \S+|Font) Warning:|pdfTeX warning|LaTeX Error|! Emergency stop|Fatal error|Rerun to get',x)]
    exigir(not incidencias,'Advertencias en la última pasada',incidencias[:7])
    bajos=[int(k) for k in re.findall(r'Underfull \\hbox \(badness (\d+)\)',texto)]
    exigir(max(bajos or [0])<2500,'Línea con mala justificación',bajos)
    anchos=re.findall(r'WIDE (\S+) ([\d.]+)pt ([\d.]+)pt',texto)
    # El A4 tiene un bloque de 162 mm. La caja del rótulo se coloca debajo si hace falta.
    ancho=162*72.27/25.4
    exceso=max([float(x[1])/ancho for x in anchos]+[1.0])
    exigir(exceso<1.07,'Fórmula reescalada en exceso',exceso)
    etiquetas=dict((k,int(v))for k,v in re.findall(
        r'\\newlabel\{([a-zA-Z0-9-]+)\}\{\{\}\{(\d+)\}',leer(auxpath)))
    exigir('indice' in etiquetas and 'rotulos' in etiquetas,'Archivo auxiliar incompleto')
    return {'advertencias':0,'lineas_flojas_leves':len(bajos),'maximo_badness':max(bajos or [0]),
            'formulas_con_numero_abajo':len(anchos),'minimo_factor_escala':round(1/exceso,5)},etiquetas

def navegar(pdf,destinos,enlaces,etiquetas=None):
    r=pypdf.PdfReader(pdf,strict=True)
    exigir(not r.is_encrypted,'PDF cifrado')
    destinos_pdf=r.named_destinations
    targets={k:r.get_destination_page_number(a)+1 for k,a in destinos_pdf.items()}
    npags=len(r.pages)
    exigir(all(0<x<=npags for x in targets.values()),'Destino de PDF inválido')
    exigir(not (destinos-targets.keys()),'Faltan anclas de PDF',sorted(destinos-targets.keys())[:20])
    for k in destinos:
        d=destinos_pdf[k]
        exigir(d.typ=='/XYZ' and 0<=float(d.left)<596 and 58<=float(d.top)<788,
               'Ancla fuera de la región de lectura',k,d)
    if etiquetas:
        malas=[(k,v,targets.get(k))for k,v in etiquetas.items() if targets.get(k)!=v]
        exigir(not malas,'Páginas de referencias distintas de sus anclas',malas[:8])
    marcadores=[]
    def agregar(lista,nivel=0):
        for m in lista:
            if isinstance(m,list):agregar(m,nivel+1)
            else:
                p=r.get_destination_page_number(m)+1
                exigir(m.title.strip() and 1<=p<=npags and '\ufffd' not in m.title,'Marcador inválido',m.title)
                marcadores.append((nivel,m.title,p))
    agregar(r.outline)
    nmarcas=sum(1 for k in destinos if k in ('inicio','indice','revision','bibliografia','rotulos') or
                  re.fullmatch(r'[gc][A-Za-z0-9_]+|s[A-Za-z0-9]+-[a-z0-9-]+',k))
    exigir(len(marcadores)==nmarcas,'Marcadores',len(marcadores),nmarcas)
    exigir(all(b[2]>=a[2] for a,b in zip(marcadores,marcadores[1:])),'Marcadores desordenados')
    mlist=[(c[1].split('.')[0],c[2])for c in marcadores if c[0]==1 and re.match(r'^(?:[A-Z]+\d*|Q59B|\d+)\.',c[1])]
    falta=[i for i in UN if (i,targets['c'+i]) not in mlist]
    exigir(not falta,'Capítulos sin marcador o en página incorrecta',falta[:10])
    idx=set()
    for k,g in GR.items():
        idx.update(range(targets['g'+k],targets['c'+g['ids'][0]]))
    externos=collections.Counter();internos=collections.Counter()
    comprobaciones=collections.defaultdict(list);esperados=[]
    for j,pg in enumerate(r.pages,1):
        reales=set()
        for ab in pg.get('/Annots',[]):
            a=ab.get_object()
            exigir(a['/Subtype']=='/Link','Anotación inesperada',j)
            acc=a.get('/A',{})
            dest=acc.get('/D',a.get('/Dest'))
            rect=tuple(float(v) for v in a['/Rect'])
            l,b,rr,t=rect
            exigir(0<=l<rr<=596 and 0<=b<t<=843,'Enlace fuera de la página',j,rect)
            if acc.get('/S')=='/URI':
                u=str(acc['/URI'])
                exigir(u.startswith('https://') and not any(x in u for x in ('\\',' ','\n')),'URL inesperado',u)
                externos[u]+=1
                continue
            exigir(dest in targets,'Destino sin resolver',j,dest)
            reales.add(dest);internos[dest]+=1
            if ((j==targets['indice'] and (dest.startswith('g') or dest in ('revision','bibliografia','rotulos')) and b>80)
               or (j in idx and dest.startswith('c') and b>80 and t<785)
               or (j>=targets['rotulos'] and dest in ECS.values() and b>65 and t<785)):
                comprobaciones[j].append((dest,rect))
        if j>1:
            nav={'inicio','indice','cP','cR','cPZ','revision','bibliografia','rotulos'}
            exigir(not nav-reales,'Navegación del folio',j,nav-reales)
    exigir(not(enlaces-internos.keys()),'El PDF perdió destinos enlazados',sorted(enlaces-internos.keys())[:12])
    exigir(all(x[3] in externos for x in lista_bib()),'Enlaces bibliográficos incompletos')
    exigir('https://arxiv.org/pdf/solv-int/9901004v2#page=7' in externos,'Falta el enlace a la fórmula (24)')
    return ({'paginas':npags,'marcadores':len(marcadores),'destinos_pdf':len(targets),
        'enlaces_pdf_internos':sum(internos.values()),'enlaces_pdf_externos':sum(externos.values()),
        'url_distintas':len(externos)},targets,comprobaciones,marcadores,externos)

def maquetacion(pdf,targets,comprobaciones,salida):
    d=pf.PdfDocument(str(pdf))
    filas=[];malas=[];aciertos=collections.Counter();candidatas=collections.Counter()
    ruta=salida/'galeria';ruta.mkdir(exist_ok=True,parents=True)
    miniaturas=[]
    escogidas=sorted(set([1,2,3,targets['cP'],targets['cR'],targets['cA'],
        targets['cZ8'],targets['c1'],targets['c19'],targets['c27'],targets['c28'],targets['c29'],
        targets['c31'],targets['c32'],targets['c79'],targets['c85'],targets['c100'],targets['c102'],
        targets['c113'],targets['c121'],targets['c136'],targets['c156'],targets['c187'],targets['c194'],
        targets['c220'],targets['c239'],targets['c251'],targets['c263'],targets['c270'],targets['c274'],
        targets['c277'],targets['cPZ'],targets['cS7'],targets['cU01'],targets['cU87'],targets['revision'],
        targets['bibliografia'],targets['rotulos'],targets['rotulos']+1,len(d),
        *(targets['c'+i] for i in 'B C D E F G H I Z1 Z4 Z5 Z10 Z11 24 53 61 86 94 101 103 159 272 276 S1 S2 S3 S4 S5 S6 S8 U59 U83 U72 U73 U78'.split()),
        *(targets[k] for k in ('sG-14-2','sZ5-83-2','sE-10','eU59-320','sRV-4','sR-8','eR-12','eR-13','eR-14','eR-15','c89','c90','c91')),
        *(targets[k] for k in ('sR-9','eR-17','eR-18','eR-19','eR-20','eR-21','sR-10','eR-22','eR-23','eR-24','sRV-5','sRV-6','c92','c94','c95','c96','c97','c98','c99','c106')),
        *(targets['c'+i] for i in UN if i.startswith('Q') or (i.isdigit() and int(i)>277))]))
    indice_nombres=set(ECS.values())
    ecuaciones=collections.defaultdict(list)
    con_nombre={k:normal(n) for (i,n),k in ECS.items() if (i,n) not in PROSA}
    for k,p in targets.items():
        if re.fullmatch(r'e[A-Za-z0-9]+-\d+',k):ecuaciones[p].append(k)
    n_ecs=sum(len(v) for v in ecuaciones.values())
    exigir(n_ecs==sum(a.nformulas for a in UN.values()),'Destinos de fórmulas')
    for j in range(1,len(d)+1):
        pg=d[j-1]
        exigir(abs(pg.get_width()-595.28)<.1 and abs(pg.get_height()-841.89)<.1,'Formato distinto de A4',j)
        tx=pg.get_textpage();s=tx.get_text_bounded()
        exigir('\ufffd' not in s and '??' not in s and s.strip(),'Texto defectuoso',j)
        if j>1:exigir(s.strip().endswith(' '+str(j)) and 'Resultados por nombre' in s,'Folio incorrecto',j)
        muestra=unicodedata.normalize('NFKC',normal(s))
        for k in ecuaciones[j]:
            exigir('('+k[1:].replace('-','.')+')' in muestra,'Número de fórmula ausente en su folio',k,j)
            if k in con_nombre:
                exigir(con_nombre[k] in muestra,'Rótulo de fórmula ausente en su folio',k,j,con_nombre[k])
        # Las filas del índice general, las guías y el índice alfabético contienen
        # el folio de destino impreso. Se coteja en el rectángulo de cada enlace.
        for dest,rect in comprobaciones.get(j,[]):
            if j<targets['rotulos'] and dest in ('revision','cP','cR','cPZ') and rect[2]-rect[0]<240:
                continue
            if j>=targets['rotulos'] and dest not in indice_nombres:continue
            numero=str(targets[dest])
            fragmento=tx.get_text_bounded(*rect)
            clave_=(j>=targets['rotulos'],str(dest))
            candidatas[clave_]+=1
            if re.search(r'(?<!\d)'+numero+r'(?!\d)',fragmento):
                aciertos[clave_]+=1
            else:malas.append((j,str(dest),numero,fragmento[:90]))
        # PDFium y Poppler son motores independientes. Se comprueba el cuerpo completo
        # en gris a 72 ppp y se guardan muestras de color a resolución de lectura.
        im=pg.render(scale=1,grayscale=True)
        pixels=im.to_numpy().squeeze()<210
        if j!=1:
            exigir(pixels[30:52].sum()>40 and pixels[788:820].sum()>60,'Cabecera o pie vacío',j)
            pixels[:58]=False;pixels[788:]=False
        xs=np.flatnonzero(pixels.any(axis=0));ys=np.flatnonzero(pixels.any(axis=1))
        exigir(len(ys)>=65 and len(xs)>=150,'Página sin contenido suficiente',j,len(ys),len(xs))
        medidas=[int(xs[0]),int(pixels.shape[1]-xs[-1]-1),int(ys[0]),int(pixels.shape[0]-ys[-1]-1)]
        exigir(min(medidas[:2])>=62 and min(medidas[2:])>=57,'Margen reducido',j,medidas)
        filas.append([j,*medidas,len(ys),len(s),len(comprobaciones.get(j,[]))])
        if j in escogidas:
            colores=pg.render(scale=1.1)
            m=colores.to_pil().convert('RGB')
            m.thumbnail((360,510),Image.Resampling.LANCZOS)
            miniaturas.append((j,m))
            colores.close()
        im.close();tx.close();pg.close()
    d.close()
    comul=collections.Counter((True,k) for k in ECS.values())
    comul.update((False,'c'+i) for i in UN)
    comul.update((False,'g'+i) for i in GR)
    comul.update((False,i) for i in ('revision','bibliografia','rotulos'))
    faltantes=comul-aciertos
    if faltantes:
        print('Muestras de folios sin coincidencia',malas[:12],flush=True)
        exigir(False,'Índices con folios sin comprobar',len(faltantes),list(faltantes.items())[:8])
    for z in range(0,len(miniaturas),8):
        g=miniaturas[z:z+8]
        panel=Image.new('RGB',(4*374+10,2*540+10),'#DFE8E9')
        draw=ImageDraw.Draw(panel)
        for ix,(n,m) in enumerate(g):
            x,y=10+374*(ix%4),10+540*(ix//4)
            panel.paste(m,(x,y));draw.text((x+4,y+511),str(n),fill='#173148')
        panel.save(ruta/f'panel_{1+z//8:02d}.png',compress_level=7)
    c=np.asarray(filas)
    info={'paginas_renderizadas':len(filas),'paginas_en_galeria':escogidas,
          'numeros_impresos_comprobados':n_ecs,'rotulos_impresos_comprobados':len(con_nombre),
          'folios_cotejados':sum(comul.values()),'minimo_filas_con_tinta':int(c[:,5].min()),
          'margen_minimo_izq_der_sup_inf_pt':[int(x) for x in c[:,1:5].min(axis=0)]}
    return info,filas

def lectura_cruzada(pdf,targets,salida):
    tw=targets[BIB['solv-int/9901004']]
    rv=targets['sRV-4']
    selec=[1,2,targets['cP'],targets['cR'],targets['sR-8'],targets['eR-12'],targets['eR-15'],targets['c29'],targets['c102'],
           targets['c277'],targets['revision'],rv,targets['bibliografia'],tw,targets['rotulos']]
    selec.extend(targets[k] for k in ('sR-9','eR-19','eR-20','eR-21','sR-10','eR-22','eR-23','eR-24','sRV-5','sRV-6','c92','c94','c99','c100','c101'))
    selec.extend(range(targets['sR-10'],targets['gbases']))
    # Los grupos pueden cambiar de página al añadir filas. Se contrasta el
    # recorrido completo del balance y de la síntesis, además de cada ancla.
    selec.extend(range(rv,targets['bibliografia']))
    selec.extend(targets['cQ'+str(k)] for k in (0,1,21,49,50,52,54,55,56,57,58,59,60,61,62,63,65,66,100,107,118,119,124))
    selec.extend(targets['cQ'+k] for k in ('59B','132','133','135','136','139','140','141','142','143','144','145'))
    selec.extend(targets[ECS[i,x]] for i,x in [('Q59B','Rampas'),('Q59B','Paso-hoja'),('Q145','Semilla')])
    selec.extend((targets['o90'],targets['o91'],targets['o92'],targets['sQ162-9-2']))
    selec.extend(targets['cQ'+str(j)] for j in range(146,186))
    selec.extend(targets[ECS[i,x]] for i,x in [('Q59B','Columna'),('Q154','Semilla-potencia'),
                 ('Q157','Estricto'),('Q159','Triple'),('Q161','Hoja-log'),('Q161','Campo-log'),
                 ('Q163','Liberar'),('R','SemillaLG8'),('R','CampoLY8'),('Q164','Varias'),
                 ('Q165','Puntas'),('Q168','Resto de la hoja'),('Q169','Transferencia')])
    selec.extend(targets[k] for k in ('sQ160-5','sQ170-8','sQ171-5','sQ171-6','sRV-10','sRV-11'))
    selec.extend(targets['o'+str(n)] for n in range(93,100))
    selec.extend(targets[k] for k in ('cQ5','cQ18','sQ175-9','sQ178-6','sQ180-5','sQ182-6','sQ184-7','sQ185-2'))
    selec=sorted(set(selec))
    tmp=TEMP/'lectura';tmp.mkdir(exist_ok=True,parents=True)
    with pdfplumber.open(str(pdf),pages=selec) as r:
        paginas=list(r.pages)
        exigir(len(paginas)==len(selec),'Extracción independiente incompleta')
        resumen=[];bloques=[];dictamen=[]
        for pg in paginas:
            texto=pg.extract_text() or ''
            if targets['sR-10']<=pg.page_number<targets['gbases']:resumen.append(texto)
            if rv<=pg.page_number<targets['bibliografia']:bloques.append(texto)
            if pg.page_number==targets['cQ0']:dictamen.append(texto)
            exigir(len(texto)>160 and 'OSBD' in texto and '\ufffd' not in texto,'Extracción independiente',pg.page_number)
            if pg.page_number==1:exigir('Dictameninternofavorable' in normal(texto),'Estado en la portada')
            for k,testigo in [('eR-17','OrigenesY06'),('eR-18','ContactoY07'),('eR-19','EmpalmeJ38'),('eR-20','RegresoJ49'),
                              ('eR-22','PotenciaJ85'),('eR-23','PerfilJ57'),('eR-24','CocientesJ62')]:
                if pg.page_number==targets[k]:
                    exigir(testigo in normal(texto),'Rótulo ausente en el contraste de lectura',testigo)
            if pg.page_number==tw:
                exigir('Tracy,HaroldWidom' in normal(texto) and 'fórmula(24)(arXivsolv-int/9901004v2)' in normal(texto),
                       'La ficha de Tracy y Widom no figura íntegra en su folio')
            if pg.page_number==rv:
                _,filas,aristas,estados=datos_publicados()
                muestra=normal(texto)
                exigir(str(len(filas))+'implicacionesy'+str(len(aristas)) in muestra,'Alcance del examen impreso')
                for estado,palabra in [('Verificado','verificada'),('Condicional','condicional'),('Refutado','refutada'),('Pendiente','pendiente')]:
                    if estados[estado]:exigir(str(estados[estado])+palabra in muestra,'Estado impreso',estado)
        def liso(t):return unicodedata.normalize('NFKC',normal(' '.join(t))).replace('–','-')
        for testigo in ('Dosensamblados','A09','AC1-AC2','AC3','Q20-Q21','Q24','SemillaLG8','CampoLY8','LT4','LT8','HojaLW7','CampoLW9','VariasLK5','MargenLW5','LW11','LF8',
                        'TrasladaLV11','MezclaLV15','AlturasLV25','CajasLV27','HorizonteLX5','MarcasLX19',
                        'OperadoresLX27','ContrasteLX24','O98','O99','LX29'):
            exigir(testigo in liso(resumen),'Revisar el cierre de la síntesis',testigo)
        for testigo in ('Dictamenmatemáticointernofavorable','arbitrajeexterno'):
            exigir(testigo in liso(dictamen),'Revisar el dictamen impreso',testigo)
        b=liso(bloques)
        for g in datos_publicados()[0]['grupos']:
            # Todos los intervalos del balance deben figurar con ambos códigos.
            for parte in rangos(g['filas']).split(', '):
                exigir(parte.replace('–','-') in b,'Revisar grupo en balance',parte)
    for n in selec:
        archivo=tmp/('folio_'+str(n))
        c=['pdftoppm','-singlefile','-png','-f',str(n),'-l',str(n),'-scale-to','1350',str(pdf),str(archivo)]
        subprocess.run(c,check=True,stdout=subprocess.DEVNULL)
        with Image.open(archivo.with_suffix('.png')) as png:
            exigir(min(png.size)>900 and png.convert('L').getextrema()[0]<100,'Render de Poppler',n)
    return {'paginas_poppler_pdfplumber':selec}

def tsv(p,cols,filas):
    def campo(x):
        return str(x).replace('\t',' ').replace('\r',' ').replace('\n',' ')
    escribir(p,'\n'.join('\t'.join(map(campo,f)) for f in [cols,*filas]))

def guardar_inventario(salida,datos,targets,marcadores,externos,matematicas,folios):
    corte,filas,aristas,_=datos_publicados()
    exigir(corte['sha256']==datos['sha256_tabla_auditoria'],'Cambió el corte de la auditoría')
    def sin_marcas(t):
        return re.sub(r'\[([^]]+)\]\([^)]+\)',r'\1',t).replace('<br>',' · ').replace(chr(96),'')
    tsv(salida/'implicaciones.tsv',['orden','tramo','código','versión y lugar','hipótesis','conclusión','ley',
        'uniformidad','insumos','estado y prueba','refutación intentada'],
        [[j,*map(sin_marcas,f)] for j,f in enumerate(filas,1)])
    tsv(salida/'dependencias.tsv',['premisa','aplicación'],aristas)
    tsv(salida/'originales.tsv',['ruta','capítulos','expresiones en línea','fórmulas en bloque','sha256'],matematicas)
    tsv(salida/'marcadores.tsv',['nivel','título','página'],marcadores)
    tsv(salida/'paginas.tsv',['página','izq. pt','der. pt','sup. pt','inf. pt','filas con tinta','caracteres','enlaces examinados'],folios)
    tsv(salida/'enlaces_externos.tsv',['URL','anotaciones PDF'],sorted(externos.items()))
    tsv(salida/'destinos.tsv',['destino','página'],sorted(targets.items()))
    jsonout(salida/'verificacion.json',datos)
