"""Genera la tabla desde filas delimitadas por |. Valida orígenes y orden lógico."""
from versiones import D, R, cargar, desviaciones
from graphlib import TopologicalSorter
import re,sys
from pathlib import Path
tab = cargar()
indices = {v[0]: k for k,v in tab.items()}
cambios = desviaciones()
estado = {'V':'Verificado','C':'Condicional','P':'Pendiente','R':'Refutado'}
meta={}
grafo={}
grupos=[]
reconstrucciones={}
fuentes_fila={}
ultima_linea={}
patron_version=re.compile(r'\b[NV]\d{3}\b')
for p in sorted((D/'datos').glob('*.txt')):
    grupo=None
    for n,linea in enumerate(p.read_text().splitlines(),1):
        if not linea.strip() or linea.startswith('#'):continue
        if linea.startswith('@'):
            grupo=linea[1:].strip()
            grupos.append((grupo,[]))
            continue
        f=[s.strip() for s in linea.split('|')]
        assert grupo and len(f)==10,(p,n,len(f),linea)
        clave,origen,hip,con,ley,unif,req,est,pru,ataque=f
        assert clave not in meta and est in estado and all(f),(p,n,clave)
        fuente, sep, sec=origen.partition(' ')
        assert sep and fuente in indices,(p,n,origen)
        ruta=indices[fuente]
        _,fecha,sha=tab[ruta]
        fuentes_fila[clave]=set()
        cortes=list(patron_version.finditer(origen))
        assert cortes and cortes[0][0]==fuente,(clave,origen)
        for i,ident in enumerate(cortes):
            assert ident[0] in indices,(clave,ident[0])
            archivo=indices[ident[0]]
            fuentes_fila[clave].add(archivo)
            if archivo in cambios: continue
            if archivo not in ultima_linea:
                ultima_linea[archivo]=len((R/archivo).read_text().splitlines())
            trozo=origen[ident.end():cortes[i+1].start() if i+1<len(cortes) else None]
            for m in re.finditer(r' L(\d+)(?:[-–](\d+))?',trozo):
                assert 0<int(m[1])<=int(m[2] or m[1])<=ultima_linea[archivo],(origen,archivo)
        etiqueta=(f'[{fuente} · {Path(ruta).stem}](../../{ruta}) {sec}<br>'
                  f'{fecha[:10]} · ' + chr(96)+sha[:12]+chr(96))
        grafo[clave]=[] if req=='-' else req.split(',')
        assert clave not in grafo[clave]
        if pru!='-':
            nota,_,nombre=pru.partition(' ')
            if '/' not in nota:nota='prueba/'+nota
            if not nota.endswith('.md'):nota+='.md'
            assert (D/nota).is_file(),nota
            ruta_prueba=str((D/nota).relative_to(R))
            reconstrucciones[clave]=ruta_prueba
            sello=tab.get(ruta_prueba,('en preparación',))[0]
            pru=f'[{sello} · {nombre or Path(nota).stem}]({nota})'
        grupos[-1][1].append(clave)
        meta[clave]=(etiqueta,hip,con,ley,unif,pru,ataque,est,ruta)
assert not set().union(*map(set,grafo.values()))-set(grafo),set().union(*map(set,grafo.values()))-set(grafo)
orden=list(TopologicalSorter(grafo).static_order())
reabre=set()
for c in orden:
    *_,est,ruta=meta[c]
    if fuentes_fila[c].intersection(cambios) or reconstrucciones.get(c) in cambios or reabre.intersection(grafo[c]):reabre.add(c)
    if est in ('V','C'):
        assert all(meta[d][-2] not in ('P','R') for d in grafo[c]),(c,grafo[c])
salida=['# Dependencias de la auditoría de densidad fija','',
    'El [corte de fuentes](VERSIONES.tsv) identifica cada versión por ruta, fecha local y SHA-256 completo. El prefijo de doce cifras y el día se muestran con la sección o las líneas del original. El inventario cubre también fuentes de contraste. Su mera inclusión no implica que estén verificadas.','',
    'Cada fila juzga la implicación bajo las hipótesis expresas. **Verificado** significa que se reconstruyó el argumento en el dominio de la fila. **Condicional** conserva un requisito científico externo al bloque. **Pendiente** suspende el dictamen y **refutado** señala una afirmación que falla. Los códigos de insumos remiten a otras filas. Las hipótesis de un lema abstracto se descargan al aplicarlo, en filas distintas. Una prueba bajo (CU) puede verificarse como tal antes de resolver (CU).','',
    'Las lecturas son internas, efectuadas por agentes de IA. El examen de versiones y el orden topológico son controles auxiliares. La justificación matemática se encuentra en las pruebas y en [las objeciones](OBJECIONES.md).','',
    f'El grafo registrado contiene {len(orden)} filas y admite el siguiente orden de lectura.','',
    ' → '.join(orden), '']
if reabre:salida+=['**Reabiertas por cambio de versión**  '+', '.join(sorted(reabre)), '']
for titulo,claves in grupos:
    salida+=['## '+titulo,'','| Código | Versión y lugar | Hipótesis | Conclusión | Ley | Uniformidad | Insumos | Estado y prueba | Refutación intentada |',
        '|---|---|---|---|---|---|---|---|---|']
    for c in claves:
        ref,h,r,l,u,pr,a,e,_=meta[c]
        ee='Pendiente por versión' if c in reabre else estado[e]
        salida+=['| '+' | '.join([c,ref,h,r,l,u,', '.join(grafo[c]) or '—',ee+' · '+pr,a])+' |']
    salida+=['']
(D/'DEPENDENCIAS.md').write_text('\n'.join(salida))
print(len(orden),'filas,',sum(map(len,grafo.values())),'aristas,',len(reabre),'filas reabiertas.')
if reabre:
    sys.exit(1)

