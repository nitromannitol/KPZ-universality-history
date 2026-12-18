"""Índice de resultados con vínculos por página y por ancla.

Las aristas de la tabla de remisiones son citas en el texto. El mapa razonado
es un documento aparte que separa premisas, aplicaciones y advertencias.
"""
from verificar import (json,collections,re,RAIZ,AV,O2,ED,FU,CT,BASE,UN,GR,ECS,TAGS,PROSA,
    REMIT,CITAS,MARCADAS,leer,escribir,rel,clave,jsonout,nombre,guias,tsv,NOMBRE,sha)
from texto import linea, APOYOS, RUTAS_Q, CAPITULO_OBJ, OBJECIONES
from pathlib import Path
from tabla import copia_dictamen,copias_auxiliares,rangos
from catalogo import FICHAS_Q
from suplemento import codificar_apartados

MD='fuentes/'+NOMBRE+'.md'
PDF=NOMBRE+'.pdf'

def enlace(t,k):return '['+t+']('+MD+'#'+k+')'
def pagina(n):return '['+str(n)+']('+PDF+'#page='+str(n)+')'

def tabla_indices(salida,targets):
    filas=[];enunciados=[];resultados=[];remisiones=[]
    gu=guias()
    cap=[i for d in GR.values() for i in d['ids']]
    secuencia={i:n for n,i in enumerate(cap)}
    entradas={**{targets['g'+g]:'g'+g for g in GR},**{targets['c'+i]:'c'+i for i in cap},
              targets['revision']:'revision'}
    assert len(entradas)==len(GR)+len(cap)+1
    indice=['# Índice de resultados y demostraciones',
       'Las páginas abren la [monografía]('+PDF+'). Los títulos y los rótulos llevan al pasaje correspondiente de la versión [Markdown]('+MD+'). En la [tabla de resultados](control/resultados.tsv) se pueden buscar también fórmulas por identificador y por capítulo.',
       '**Dictamen interno favorable para la universalidad en el interior.** El índice incluye además las vías alternativas, los resultados condicionales y los intentos refutados. El [mapa de dependencias](MAPA_DEPENDENCIAS.md) distingue la ruta condicional, la deducción de curvatura y las aplicaciones. El [informe de revisión](INFORME_REVISION.md) delimita las verificaciones disponibles.',
       'La '+enlace('comparación sin (CU)','sR-9')+' puede leerse en el PDF desde la página '+pagina(targets['sR-9'])+'. Incluye '+enlace('los orígenes','eR-17')+', '+enlace('la ley marcada','eR-18')+', '+enlace('el doble intercambio','eR-19')+' y '+enlace('el regreso a la ley ordinaria','eR-20')+'.',
       'El '+enlace('perfil browniano, la curvatura y el ensamblado','sR-10')+' se tratan desde la página '+pagina(targets['sR-10'])+'. Véanse también '+enlace('la tasa adicional de comparación','eR-22')+', '+enlace('el perfil de equilibrio','eR-23')+' y '+enlace('la comparación relativa','eR-24')+'.',
       ' · '.join('['+nombre(g)+'](#i'+g+')' for g in GR)]
    for g,d in GR.items():
        indice+=['<a id="i'+g+'"></a>','## '+nombre(g)+' · '+d['titulo']]
        for i in d['ids']:
            a=UN[i];ini=targets['c'+i]
            fin=min(n for n in entradas if n>ini)-1
            lista=sorted(REMIT[i],key=lambda k:secuencia[k])
            idguia=(str(a.path.relative_to(BASE)) if a.path.is_relative_to(BASE) else '../'+rel(a.path))
            rotulo=RUTAS_Q[i].split('/')[-1][:-3] if i in RUTAS_Q else a.path.stem
            fuente='['+rotulo+']('+idguia+')'
            paginas=pagina(ini)+('–'+pagina(fin) if fin>ini else '')
            filas.append([i,nombre(g),a.parte,a.titulo,a.clase,ini,fin,a.nformulas,a.origen,sha(a.path),a.huellas])
            indice+=['### '+enlace(i+' · '+a.titulo,'c'+i)+' · '+paginas,
                     'Fuente '+fuente+' · '+str(a.nformulas)+' fórmulas en bloque.']
            su=gu[g].get(i,a.desc)
            if su:indice+=[linea(su,i,True).replace('](#',']('+MD+'#')]
            tags=sorted((n for j,n in ECS if i==j),key=clave)
            for n in tags:
                k=ECS[i,n]
                resultados.append([n,i,k,targets[k],a.origen,'texto' if (i,n) in PROSA else 'fórmula'])
            if tags:
                indice+=[' · '.join(enlace(n,ECS[i,n]) for n in tags)]
            if i==CAPITULO_OBJ:
                for codigo,titulo in OBJECIONES.items():
                    k=codigo.lower()
                    texto=re.sub(r'\[([^]]+)\]\([^)]+\)',r'\1',titulo)
                    indice.append(enlace(codigo,k)+' · '+pagina(targets[k])+' · '+texto)
            if MARCADAS[i]:
                indice+=[' · '.join(enlace(t,k) for k,t in MARCADAS[i])]
                enunciados.extend([i,k,targets[k],t,a.origen] for k,t in MARCADAS[i])
            for j in lista:remisiones.append([i,j,targets['c'+j],UN[j].titulo])
            if lista:
                indice+=['Remisiones a otros capítulos '+', '.join(enlace(j,'c'+j) for j in lista)+'.']
    escribir(salida/'INDICE_RESULTADOS.md','\n\n'.join(indice))
    tsv(salida/'capitulos.tsv',['capítulo','libro','parte','título','tipo','primera página','última página','fórmulas','fuente','sha256 de archivo','sha256 de cuerpo editado'],filas)
    tsv(salida/'enunciados.tsv',['capítulo','ancla','página','enunciado','fuente'],enunciados)
    tsv(salida/'resultados.tsv',['rótulo','capítulo','ancla','página','fuente','tipo'],sorted(resultados,key=lambda y:(clave(y[0]),secuencia[y[1]])))
    tsv(salida/'remisiones.tsv',['desde','hacia','página','título del destino'],remisiones)
    return len(remisiones)

def numeros(n):return f'{n:,}'.replace(',','.')

def informe(salida,info):
    c=json.loads(leer(FU/'corte_auditoria.json'))
    grupos=[]
    for g in c['grupos']:
        keys=list(g['filas'])
        estados=collections.Counter(g['filas'].values())
        extras=[k for k in keys if not k[-1].isdigit()]
        codigos=rangos(keys)
        if extras:codigos+=' (variantes y objeciones · '+', '.join(extras)+')'
        grupos.append('| '+g['titulo']+' | '+codigos+' | '+
            ', '.join(k+' '+str(v) for k,v in estados.items())+' |')
    cuerpo=leer(FU/'informe_base.md')
    if not info['lineas_flojas_leves']:
        cuerpo=cuerpo.replace(' TeX registró [[lineas_flojas_leves]] líneas con separación de palabras algo amplia, con penalización máxima de [[maximo_badness]] sobre 10.000.', ' TeX tampoco registró líneas con espaciado excesivo.')
    cuerpo=cuerpo.replace('[[CORTETABLA]]','\n'.join(grupos))
    cuerpo=cuerpo.replace('[[FUENTE_AUDITORIA]]', c['fecha']+' · SHA-256 '+chr(96)+c['sha256']+chr(96))
    copia=copia_dictamen(c)
    copias=copias_auxiliares(c)
    aviso=('El [dictamen de este corte]('+str(copia.relative_to(BASE))+') se conserva con la tabla. '
           'Sus enlaces son relativos al directorio de origen. Los enlaces de archivo permiten consultar los originales del corte. Las versiones de trabajo pueden cambiar.\n\n') if copia else ''
    cuerpo=cuerpo.replace('[[FUENTES_AUXILIARES]]',aviso+'\n'.join(
        '- ['+f['origen'].split('/')[-1]+']('+str(copias[Path(f['origen']).name].relative_to(BASE))+') · [Trabajo](../'+f['origen']+') · '+f['fecha']+' · '+chr(96)+f['sha256']+chr(96) for f in c['otros']))
    for k,v in info.items():
        if isinstance(v,int):cuerpo=cuerpo.replace('[['+k+']]',numeros(v))
        elif isinstance(v,str):cuerpo=cuerpo.replace('[['+k+']]',v)
    from suplemento import informes_lectura
    panel=[]
    for i,k,archivo,nota in informes_lectura(FU,c):
        lugar='Remisión a la fuente completa'
        if k:lugar=enlace(k,'c'+k)+' · '+codificar_apartados(FICHAS_Q[k])
        panel.append('| ['+i+']('+str(archivo.relative_to(BASE))+') | '+lugar+' | '+nota+' |')
    cuerpo=cuerpo.replace('[[LECTURAS]]','\n'.join(panel))
    cuerpo=cuerpo.replace('[[margenes]]',', '.join(map(str,info['margen_minimo_izq_der_sup_inf_pt'])))
    cuerpo=cuerpo.replace('[[escala]]',f"{100*info['minimo_factor_escala']:.2f}".replace('.',','))
    cuerpo=cuerpo.replace('[[muestras]]',', '.join(map(str,info['paginas_poppler_pdfplumber'])))
    cuerpo=cuerpo.replace('[[estado_altas]]','No hay notas matemáticas del Objetivo 2 sin clasificar.' if not info['pendientes_de_incorporacion']
        else 'Sin incorporar por falta de dictamen registrado · '+', '.join(info['pendientes_de_incorporacion'])+'.')
    extras=json.loads(leer(FU/'altas.json'))
    cuerpo=cuerpo.replace('[[altas]]','\n'.join('- '+str(f['numero'])+' · ['+f['archivo']+'](../avances/objetivo_2/'+f['archivo']+') · [dictamen](../'+f['revision']+') '+f['lugar'] for f in extras))
    if 'auditoria' in GR:
        cuerpo+='\n\n## Documentos de la auditoría incorporados a la monografía\n\n'
        for k in GR['auditoria']['ids']:
            a=UN[k]
            cuerpo+='- '+enlace(k+' · '+a.titulo,'c'+k)+' · [Fuente archivada]('+str(a.path.relative_to(BASE))+')'
            f=FICHAS_Q[k]
            cuerpo+=' · '+f['archivo']+' · '+codificar_apartados(f)
            if f.get('filas'):cuerpo+=' · '+rangos(f['filas'])
            if APOYOS[k]:
                cuerpo+=' · Localizadores de apoyo '+', '.join(sorted(APOYOS[k]))
            cuerpo+='\n'
    assert '[[' not in cuerpo, re.findall(r'\[\[(.+?)\]\]',cuerpo)
    escribir(salida/'INFORME_REVISION.md',cuerpo)
