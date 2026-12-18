"""Selección editorial explícita de nuevas demostraciones por fuera del núcleo.

Los capítulos conservan su orden de escritura en cada nota. Los apartados
seleccionados se copian completos. Las numeraciones locales, las fórmulas y
las letras de las hipótesis se conservan. El contenido original queda sellado
en la edición incluso cuando sólo se publica una parte.
"""
import json,re
from tabla import digest

SEPARADOR=re.compile(r'(?=^## [^\n])',re.M)
CABECERA=re.compile(r'^## ([0-9]+)\. ')
def titulo_cuerpo(texto,nombre):
    titulo,sep,cuerpo=texto.replace('\r\n','\n').lstrip('\n').partition('\n')
    if not sep or not re.fullmatch(r'#{1,2} \S.*',titulo) or not cuerpo.strip():
        raise ValueError('Se esperaba un título de nivel uno o dos y un cuerpo en '+nombre)
    return titulo,cuerpo

def seleccionar(texto,ficha):
    titulo,cuerpo=titulo_cuerpo(texto,ficha['archivo'])
    if ('cuerpo_inicial' in ficha and 'epigrafes' not in ficha) or ('preliminares' in ficha and 'apartados' not in ficha):
        raise ValueError('Al duplicar una selección, revisar su encabezado y sus preliminares.')
    if 'subapartados' in ficha and 'apartados' not in ficha:
        raise ValueError('Las subsecciones complementan una selección de apartados.')
    if 'epigrafes' in ficha:
        ep=ficha['epigrafes']
        if ('apartados' in ficha or not ep or len(ep)!=len(set(ep)) or not all(ep)):
            raise ValueError('Selección de epígrafes incompatible.')
        encontrado=[];seccion=[]
        if ficha.get('cuerpo_inicial'):
            encontrado.append(titulo.lstrip('# '))
            seccion.append(SEPARADOR.split(cuerpo,1)[0])
        for t in SEPARADOR.split(cuerpo):
            if not t.startswith('## '):continue
            h=t.splitlines()[0][3:].strip()
            if h in ep:
                encontrado.append(h)
                seccion.append(t)
        if encontrado!=ep:raise ValueError(('Falta un epígrafe en la selección',ep,encontrado))
        parte=''.join(seccion)
        if not parte.strip() or parte.count('$$')%2 or parte.count('$')%2:
            raise ValueError('Selección incompleta de fórmulas en '+ficha['archivo'])
        return titulo,parte
    if 'apartados' not in ficha:return titulo,cuerpo
    secs=ficha['apartados']
    if not secs or sorted(set(secs))!=secs or not all(type(x)==int and x>0 for x in secs):
        raise ValueError('Indicar los apartados numéricos en orden y sin repeticiones.')
    vistos=[]; trozos=[]
    for n,t in enumerate(SEPARADOR.split(cuerpo)):
        m=CABECERA.match(t)
        if m and int(m[1]) in secs:
            vistos.append(int(m[1]))
            trozos.append(t)
        elif not n and ficha.get('preliminares') and not t.startswith('## '):
            trozos.append(t)
    if vistos!=secs:
        raise ValueError(('Subconjunto de apartados inexistente o no ordenado',ficha['archivo'],vistos,secs))
    # Un informe puede verificar un paso después de una variante que
    # continúa a estudio. Sólo se incorporan las subsecciones indicadas.
    anterior=(secs[-1],)
    for num in ficha.get('subapartados',[]):
        if not re.fullmatch(r'[1-9]\d*\.[1-9]\d*',num):
            raise ValueError('Indicar el número exacto de la subsección')
        par=tuple(map(int,num.split('.')))
        if par[0]<=secs[-1] or par<=anterior:
            raise ValueError('Selección solapada o desordenada')
        encontrados=re.findall(r'^### '+re.escape(num)+r'\. [^\n]+\n.*?(?=^#{1,3} |\Z)',cuerpo,re.M|re.S)
        if len(encontrados)!=1:raise ValueError(('No hay una única subsección',ficha['archivo'],num))
        trozos.append(encontrados[0][1:])
        anterior=par
    parte=''.join(trozos)
    if not parte.strip() or parte.count('$$')%2 or parte.count('$')%2:
        raise ValueError('Selección incompleta de fórmulas en '+ficha['archivo'])
    return titulo,parte

def cargar(base):
    f=base/'suplemento.json'
    if not f.exists():return {},None
    if f.is_symlink():raise ValueError('El suplemento se registra dentro de la edición.')
    contenido=f.read_bytes()
    datos=json.loads(contenido)
    if not isinstance(datos,list):raise ValueError('Se esperaba una lista de documentos.')
    resultado={}
    for ent in datos:
        if set(ent)-{'archivo','parte','titulo','sumario','apartados','preliminares','filas','sha256','epigrafes','cuerpo_inicial','subapartados'}:
            raise ValueError('Metadatos de suplemento inesperados.')
        ruta=ent['archivo']
        if ruta in resultado or ruta in {'DICTAMEN.md','Prueba_KPZ.md','prueba/04_caras.md'}:
            raise ValueError('Suplemento repetido o incompatible '+ruta)
        if not re.fullmatch(r'[0-9a-f]{64}',ent['sha256']):raise ValueError('Fijar la huella revisada de '+ruta)
        # El registro de objeciones documenta refutaciones. No es una premisa.
        objeciones=ruta=='OBJECIONES.md'
        if objeciones and ent.get('filas')!=[]:raise ValueError('No usar el registro de objeciones como premisa.')
        if not ent['parte'] or not ent.get('sumario') or not (objeciones or ent.get('filas')) or len(ent['filas'])!=len(set(ent['filas'])):
            raise ValueError('Falta título de parte, alcance o justificación de '+ruta)
        resultado[ruta]=ent
    return resultado,digest(contenido)

def validar_fichas(suplemento,estados):
    for r,f in suplemento.items():
        for k in f['filas']:
            if estados.get(k) not in ('Verificado','Condicional'):
                raise ValueError('El estado de '+k+' no permite incorporar '+r)
        if any(estados[k]=='Condicional' for k in f['filas']) and not re.search(r'\bcondici',f['sumario'].lower()):
            raise ValueError('Explicitar las condiciones de '+r)

def exigir_coherencia(registro,base,corte):
    if 'suplemento_sha256' not in registro:return
    suplemento,h=cargar(base)
    if registro['suplemento_sha256']!=h:raise ValueError('El suplemento cambió con respecto al corte.')
    fichas=[f for f in registro['archivos'] if f.get('suplemento')]
    if list(suplemento)!=[f['archivo'] for f in fichas]:raise ValueError('Orden o selección del suplemento.')
    if 'OBJECIONES.md' in suplemento:
        aux={e['origen'].split('/')[-1]:e['sha256'] for e in corte['otros']}
        if suplemento['OBJECIONES.md']['sha256']!=aux.get('OBJECIONES.md'):
            raise ValueError('El registro de objeciones no coincide con el dictamen.')
    for f in fichas:
        for k,v in suplemento[f['archivo']].items():
            if f.get(k)!=v:raise ValueError('Texto o metadatos suplementarios modificados.')
    validar_fichas(suplemento,{k:s for g in corte['grupos'] for k,s in g['filas'].items()})

def informes_lectura(base,corte):
    """Cotejar las relecturas con el inventario y el apartado elegido del PDF."""
    p=base/'lecturas.json'
    if not p.is_file():return []
    from tabla import copias_auxiliares
    inventario=copias_auxiliares(corte,base)['VERSIONES.tsv']
    huellas={i:h for i,ruta,fecha,h in (l.split('\t') for l in inventario.read_text().splitlines()[1:])
             if ruta.startswith('avances/auditoria_kpz/lecturas/')}
    ids={f['id']:f for f in json.loads((base/'auditoria.json').read_text())['archivos']}
    por_h={f['sha256']:k for k,f in ids.items()}
    informes=[]; vistos=set()
    for f in json.loads(p.read_text()):
        i,h,k=f['version'],f['sha256'],f['capitulo']
        if (not f['nota'] or i in vistos or not re.fullmatch('[0-9a-f]{64}',h)
                or huellas.get(i)!=h or k!=por_h.get(h)):
            raise ValueError(('Revisar localizadores y selección de la segunda lectura',i))
        vistos.add(i)
        archivo=base/'archivo_auditoria'/(h+'.md')
        if archivo.is_symlink() or not archivo.is_file() or digest(archivo.read_bytes())!=h:
            raise ValueError('Falta la copia íntegra del informe '+i)
        informes.append((i,k,archivo,f['nota']))
    return informes

def codificar_apartados(f):
    if 'epigrafes' in f:return ', '.join(f['epigrafes'])
    secs=f.get('apartados')
    if not secs:return 'Texto completo'
    inicio=fin=secs[0];tramos=[]
    for n in secs[1:]+[None]:
        if n!=fin+1:
            tramos.append(str(inicio) if inicio==fin else f'{inicio}–{fin}')
            inicio=n
        fin=n
    tramos.extend(f.get('subapartados',[]))
    return ('Apertura y ' if f.get('preliminares') else '')+('§§' if len(secs)>1 or len(tramos)>1 else '§')+', '.join(tramos)

def poner_en_contexto(texto,ficha):
    """Actualizar los rótulos de borrador sólo en los apartados incorporados.

    Se conservan las limitaciones matemáticas y los intentos de refutación.
    Siempre se vuelven a cotejar las fórmulas y las expresiones en línea.
    """
    ruta=ficha['archivo']
    if ruta.startswith('lecturas/'):
        cambios=[
            ('Complemento candidato. ',''),(' para revisión independiente',''),
            (' · Variante candidata, pendiente de otra lectura',''),
            ('Variante candidata pendiente de segunda lectura. ',''),
            ('Candidata independiente. ',''),('Candidata · ',''),
            ('Variante candidata de 40 · ','Variante de 40 · '),
            ('Cota bilateral candidata para las sumas','Cota bilateral para las sumas'),
            ('Propuesta de refuerzo · ',''),('Propuesta adicional · ',''),
            ('Dos variantes candidatas','Dos variantes'),('Propuesta nueva · ',''),
            ('Dos mejoras propuestas para revisión separada','Dos mejoras del control'),
            ('Candidatas de N219','Resultados de N219'),
            ('Variante nueva para revisar · ',''),('Candidata de optimalidad','Optimalidad'),
            ('Propuesta para (Est)','Prueba de (Est)'),('Propuesta para (Tubos)','Prueba de (Tubos)'),
            ('Propuesta de identificación directa','Identificación directa'),
            ('Propuestas de simplificación','Simplificaciones'),('Propuestas para los exponentes','Estimaciones de los exponentes')]
        def epigrafe(m):
            t=m[0]
            for antes,despues in cambios:t=t.replace(antes,despues)
            return t
        texto=re.sub(r'^##+ .*$',epigrafe,texto,flags=re.M)
    cambios={
        'alternativas/nucleo.md':[
            ('[N086](../prueba/29_ventanas.md)','N086 (versión revisada en [N239](../prueba/29_ventanas.md))')],
        'OBJECIONES.md':[
            ('[N108](prueba/35_franja.md)','N108 (versión revisada en [N185](prueba/35_franja.md))'),
            ('[N115](prueba/36_estabilidad.md)','N115 (versión revisada en [N187](prueba/36_estabilidad.md))'),
            ('[N262 §1](OTROS_DATOS.md)','N262 §1, revisado en [N276 §1](OTROS_DATOS.md)'),
            ('versión conservada en revisadas/15_aristas_v1.md','versión conservada como N057'),
            ('Reparación en el §3 del [corte N278](revisadas/compacto_frente_v1.md).',
             'Objeción al §3 del [corte N278](revisadas/compacto_frente_v1.md), reparada en [N279](alternativas/compacto_frente.md).')],
        'lecturas/espigas_cuantitativas.md':[
            ('Hay una vía breve para una primera tasa en cualquier compacto fijo. Con',
             'Se obtiene primero una tasa sobre un compacto fijo. Si se toman'),
            ('Este informe toma esa proposición como hipótesis y no certifica las etapas que la preceden.',
             'La prueba de este capítulo usa esa proposición, verificada en LF6.')],
        'lecturas/revisar_espigas.md':[
            ('Mejora candidata de (E1) y de la tasa de semilla','Mejora de (E1) y de la tasa de semilla'),
            ('**Propuesta nueva para revisión ajena.** No la usé en el dictamen. Si se admite además JP8, parece posible sustituir',
             '**Estimación de LE7–LE9.** La [demostración completa](../alternativas/semilla_tasa.md) verifica el refuerzo que se desarrolla aquí. Con JP8 se puede sustituir')],
        'lecturas/fila_exacta.md':[
            ('La misma iteración real de §2','La misma iteración a tiempos reales de [N266 §3](../alternativas/fila_exacta.md)')],
        'lecturas/integral_aristas.md':[
            ('el cálculo a plazo finito de 09 y la identidad de masa de 17, verificados para este uso en los §§5–7',
             'el [cálculo a plazo finito](../prueba/09_intercambio.md) y la [identidad de masa](../prueba/17_contactos.md)'),
            ('Este apartado es una deducción adicional para revisión independiente. Se separa del dictamen de los cuatro capítulos. ','')],
        'lecturas/integral_empalme.md':[
            ('Estas deducciones se proponen para revisión separada. Ninguna es premisa del dictamen.',
             'Estas deducciones son posteriores al empalme y no intervienen en su prueba.')],
        'alternativas/potencia.md':[
            ('(Campo-finito) de [29](../revisadas/29_ventanas_v1.md)',
             '(Campo-finito) de [29](../prueba/29_ventanas.md)')],
        'REVISION_HUMANA.md':[
            ('El [manuscrito](Prueba_KPZ.pdf) contiene las pruebas en orden.',
             'Los capítulos que van del [modelo](prueba/01_modelo.md) a la [conclusión](prueba/76_conclusion.md) contienen las pruebas en orden.')],
    }
    for antes,despues in cambios.get(ruta,[]):
        if texto.count(antes)!=1:raise ValueError('Revisar la edición de '+ruta+' en '+antes)
        texto=texto.replace(antes,despues)
    return texto
