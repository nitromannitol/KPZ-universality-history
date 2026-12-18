"""Una sola transcripción de expresiones, marcadores, destinos y remisiones."""
from catalogo import *
from formulas import salto, QUADS, SEPARAR
# El identificador Q varía con la selección. Sólo cortar esta declaración
# de escalas cuando se conserva la fórmula cotejada del capítulo 44.
for identificador,localizador in RUTAS_Q.items():
    if localizador.endswith('/44_datos.md'):
        for indice,expresion in enumerate(UN[identificador].texto.split('$$')[1::2],1):
            if (expresion.lstrip().startswith(r'N=\log_2 n,\qquad \mathcal J_n=')
                    and r'w=d_j/R,\quad j\in\mathcal J_n' in expresion):
                QUADS.add(f'e{identificador}-{indice}')
    # Las extensiones pueden moverse dentro de la selección. La contraprueba
    # de los saltos compara la secuencia completa de símbolos en verificar.py.
    for indice,expresion in enumerate(UN[identificador].texto.split('$$')[1::2],1):
        if localizador.endswith('/lecturas/nacimiento.md') and r'\le-\frac{\kappa T\Delta^2}' in expresion:
            SEPARAR[f'e{identificador}-{indice}']=r'\le-\frac{\kappa T\Delta^2}'
        if localizador.endswith('/lecturas/espigas_cuantitativas.md') and indice in (1,2):
            if r'\qquad' not in expresion:raise ValueError('Revisar las unidades de la prueba de espigas')
            QUADS.add(f'e{identificador}-{indice}')
        for sufijo,firma in [('/alternativas/antiguedad.md',r'\mathbf1_{E(i,u,z)}'),
                              ('/alternativas/masa_local.md',r'\Lambda=\sup_{z\ge0}'),
                              ('/lecturas/integral_ramas.md',r'\tag{Contacto-reciente}')]:
            if localizador.endswith(sufijo) and firma in expresion and r'\qquad' in expresion:
                QUADS.add(f'e{identificador}-{indice}')
from inventario import texto_auditoria
import os

TABLA=json.loads(leer(FU/'bibliografia.json'))
if 'auditoria' in GR:
    # Permite un primer armado con citas de la auditoría aún sin ficha ampliada.
    # El identificador arXiv y el localizador del manuscrito se conservan.
    bibliografia={re.sub(r'v\d+$','',k) for k in TABLA}|{'2002.02922'}
    for i in GR['auditoria']['ids']:
        for contexto,idarx in re.findall(r'\[([^\]]+)\]\(https://arxiv.org/(?:pdf|abs|html)/((?:[A-Za-z-]+/)?[\d.]+(?:v\d+)?)',UN[i].texto):
            corta=re.sub(r'v\d+$','',idarx)
            if corta not in bibliografia:
                TABLA[idarx]={'autores':'Referencia de la auditoría','titulo':contexto}
                bibliografia.add(corta)
                print('Ficha identificada por arXiv. Completar los metadatos de',idarx,'en bibliografia.json.')
for llave,dato in TABLA.items():
    dato['autores']=dato['autores'].replace('Balint Virag','Bálint Virág')
CLAVES=sorted(TABLA,key=lambda k:clave(TABLA[k]['autores'].split(',')[0].split()[-1])+k)
BIB={re.sub(r'v\d+$','',k):'b'+str(i+1) for i,k in enumerate(CLAVES)}
BIB['2002.02922']='b'+str(len(CLAVES)+3)
ABREV={'LP':'1001.3972','DNV':'1907.10160','Th':'1604.07995','TL':'1506.05006','GRSZ':'2504.15837',
       'DOV':'1812.00309','MQR':'1701.00018'}
REVISADAS=json.loads(leer(FU/'remisiones.json'))
SECCIONES=json.loads(leer(FU/'secciones.json'))
EXTRA={'pitman_CSP.pdf':'b'+str(len(CLAVES)+1),'bk521reJaw2012.pdf':'b'+str(len(CLAVES)+2),
       'fortuin_kasteleyn_ginibre.pdf':'b'+str(len(CLAVES)+4),'oy02.pdf':'b'+str(len(CLAVES)+5)}
def referencia(url):
    ar=re.search(r'arxiv.org/(?:pdf|abs|html)/((?:[A-Za-z-]+/)?[\d.]+)',url)
    if ar:return BIB[ar[1]]
    return EXTRA[url.split('#')[0].split('/')[-1]]

# Remisiones a la línea del eje. La prueba a densidad fija explicita qué se usa
# y qué se sustituye. Los textos citados se tratan como antecedentes.
OTROS={'GOAL_OSBD_2.md':'R','PRIMER_PROBLEMA.md':'Z0','OSBD_2_varianza.md':'1',
    'MAPA.md':'A','manuscrito_tasas.md':'104','README.md':'P'}
IDANCLA={'origenes':'Z1','identidad':'Z2','resto':'Z3','primera':'Z4','arranque':'Z5','relativo':'Z6',
          'encuentros':'Z7','uniforme':'Z8','corrientes':'Z9','vacio':'Z10'}
ALCANCE=leer(FU/'alcance.md')+'\n\n'+texto_auditoria()
PAGINAS={}
for i,s in {**{i:a.texto for i,a in UN.items()},'RV':ALCANCE}.items():
    PAGINAS[i]={}
    for l in s.splitlines():
        m=re.match(r'^##+ (\d+(?:\.\d+)*)[.] ',l)
        if m:PAGINAS[i][m[1]]='s'+i+'-'+m[1].replace('.','-')
for ref,j in SECCIONES.items():
    i,x=ref.split()
    assert i in UN and x in PAGINAS[j],(i,x,j)
TAGS=collections.defaultdict(list)
ECS={}
for i,a in UN.items():
    for n,s in enumerate(a.texto.split('$$')[1::2],1):
        title=re.findall(r'\\tag\{([^}]+)\}',s)
        if not title:continue
        name=title[0]
        assert (i,name) not in ECS,(i,name)
        ECS[i,name]='e'+i+'-'+str(n)
        TAGS[name].append(i)
# Nombres en prosa que corresponden a enunciados, no a un display.
PROSA={('10','SinParCercano'):'s10-1',('17','HijaInf'):'s17-2',('211','Persistencia'):'s211-2',
    ('24','T'):'c24',('7','Oscilación'):'s7-3',
    ('60','FormaEstricta'):'c60',('19','TB'):'s19-4',('27','Tubos'):'s27-1',('27','Est'):'s27-1',('27','Recorte'):'s27-1'}
for (i,n),t in PROSA.items():
    assert t=='c'+i or t in PAGINAS[i].values()
    TAGS[n].append(i)
    ECS[i,n]=t
for ref,obj in REVISADAS.items():
    i,x=ref.split()
    assert i in UN and obj in TAGS.get(x,[]),(ref,obj)
ROTULOS={t:'r'+str(j) for j,t in enumerate(sorted(TAGS,key=clave))}
MARCADAS=collections.defaultdict(list)
REMIT=collections.defaultdict(set)
CITAS=collections.defaultdict(set)
APOYOS=collections.defaultdict(set)
PEND=collections.Counter()
DUDAS=collections.Counter()
LINKS=collections.Counter()
OJOS=collections.defaultdict(list)
LATEX={' ':r'\,','#':r'\#','&':r'\&','_':r'\_','%':r'\%','§':r'\S{}','~':r'\textasciitilde{}',
       '{':r'\{','}':r'\}','\\':r'\textbackslash{}','·':r'\textperiodcentered{}',
       '«':r'\guillemotleft{}','»':r'\guillemotright{}'}
def esc(s):return ''.join(LATEX.get(c,c) for c in s)
def irtex(anc,label):return r'\hyperlink{'+anc+'}{'+label+'}'
def irmd(anc,label):return '['+label+'](#'+anc+')'

def ids_versionados():
    """Resolver una cita N, V o AK con el corte archivado.

    Una cita a otra redacción se conserva como texto salvo que el mismo
    contenido esté efectivamente incorporado en la edición.
    """
    if not FICHAS_Q:return {},{}
    from tabla import copias_auxiliares
    inventario=copias_auxiliares(json.loads(leer(FU/'corte_auditoria.json')))['VERSIONES.tsv']
    versionado={};siglas={}
    por_huella={f['sha256']:i for i,f in FICHAS_Q.items()}
    for l in inventario.read_text().splitlines()[1:]:
        codigo,ruta,fecha,h=l.split('\t')
        if h in por_huella:
            i=por_huella[h]
            versionado[codigo]=i
            if ruta==RUTAS_Q[i]:siglas[i]=codigo
        elif codigo.startswith('V') and ruta in CODE:
            if hashlib.sha256(UN[CODE[ruta]].path.read_bytes()).hexdigest()==h:
                versionado[codigo]=CODE[ruta]
    for i,f in FICHAS_Q.items():
        m=re.match(r'prueba/(\d\d)_',f['archivo'])
        # El capítulo 72 se completa con 72_unicidad. Las antiguas citas
        # AK72 siguen designando la comparación de transiciones.
        if m:versionado.setdefault('AK'+m[1],i)
    return versionado,siglas

VERSIONES,SIGLAS=ids_versionados()

CAPITULO_OBJ=next((k for k,f in FICHAS_Q.items() if f['archivo']=='OBJECIONES.md'),None)
OBJECIONES={}
if CAPITULO_OBJ:
    casos=re.findall(r'^\*\*O(\d+) · (.+?)\*\*',UN[CAPITULO_OBJ].texto,re.M)
    if [int(n) for n,_ in casos]!=list(range(1,len(casos)+1)) or not casos:
        raise ValueError('Las objeciones deben estar numeradas en orden.')
    OBJECIONES={'O'+n:titulo for n,titulo in casos}


def arch(i,url):
    if url.startswith('#'):
        return url[1:]
    if url.startswith('https:') or url.startswith('http:'):
        r=referencia(url)
        CITAS[i].add(r)
        return r
    if url.startswith('@'):return 'c'+url[1:]
    fname,_,frag=url.partition('#')
    if frag in IDANCLA:return 'c'+IDANCLA[frag]
    if Path(fname).name=='manuscrito_tasas.md':return 'gtasas'
    f=os.path.normpath(os.path.join(os.path.dirname(RUTAS_Q.get(i,UN[i].origen)),fname))
    j=CODE.get(f) or next((k for k,v in RUTAS_Q.items() if v==f),None)
    if not j:
        if i.startswith('Q') and f in ('avances/auditoria_kpz/DEPENDENCIAS.md','avances/auditoria_kpz/RUTAS.md'):
            return 'sRV-4'
        if i.startswith('Q') and f in {'avances/auditoria_kpz/Prueba_KPZ.pdf','avances/auditoria_kpz/Prueba_KPZ.md'}:
            return 'c'+VERSIONES['AK00']
        if i.startswith('Q') and f.startswith(('avances/auditoria_kpz/','CONSOLIDADO_DENSIDAD_FIJA/control/')):
            APOYOS[i].add(f)
            return ''
        if f.startswith('eje/'):
            LINK='x'+Path(f).stem.split('_')[0]
            if LINK=='xrevision':LINK='x76'
            if LINK=='xmanuscrito':LINK='xeje'
            CITAS[i].add(LINK)
            return LINK
        j=OTROS.get(Path(f).name)
        if Path(f).name=='revision.md':return 'revision'
        if not j: raise ValueError((i,url,f))
    return 'c'+j


def destino(i,name,context='',posterior=''):
    li=TAGS.get(name,[])
    if 'auditoria' in GR:
        # Sólo una indicación expresa permite citar una ecuación del
        # suplemento en la síntesis o al actualizar un libro anterior.
        elegida=REVISADAS.get(i+' '+name,'')
        if not i.startswith('Q') and elegida.startswith('Q'):
            if elegida not in li:raise ValueError(('Revisar ecuación del suplemento',i,name,elegida))
            return elegida
        focales=[k for k in li if k.startswith('Q')==i.startswith('Q')]
        if i.startswith('Q') and (i=='Q0' or FICHAS_Q[i].get('suplemento')):
            # El dictamen y los suplementos pueden citar una prueba con un
            # rótulo ya usado en el núcleo, como Masas para LF6 y para Q18.
            eleccion=REVISADAS.get(i+' '+name)
            if eleccion:
                if eleccion not in focales:raise ValueError(('Revisar el rótulo de la auditoría',i,name,eleccion))
                return eleccion
        if i.startswith('Q') and not FICHAS_Q[i].get('suplemento'):
            # Las ampliaciones no son premisas del núcleo. Una homonimia nueva
            # no debe mover una remisión antigua ni introducir una circularidad.
            focales=[k for k in focales if not FICHAS_Q[k].get('suplemento')]
        if focales or not i.startswith('Q') or any(k.startswith('Q') for k in li):li=focales
        if i.startswith('Q'):
            # Un localizador de versión a continuación del rótulo distingue
            # (FinP) de V323 de la otra fórmula homónima en la nota E.
            hacia=re.match(r'^(?: de| en|,? según| de la prueba de)? *((?:[NV]\d{3}|AK\d{2}))\b',posterior)
            if hacia and VERSIONES.get(hacia[1]) in li:return VERSIONES[hacia[1]]
        if i.startswith('Q') and focales and len(li)>1 and i not in li:
            origen=RUTAS_Q[i]
            # En estas ampliaciones se cita la segunda demostración. En la
            # prueba del soporte se usa en cambio la conversión del núcleo.
            if (origen.endswith('/alternativas/diferencias.md') and name in ('Momentos-E','Origen-E','Puente-E')
                    or origen.endswith('/alternativas/nacimiento.md') and name=='Interpolación'
                    or origen.endswith('/OTROS_DATOS.md') and name in ('Origen-E','Dos-puntos','Puente-E')):
                return next((k for k in li if RUTAS_Q[k].endswith('/60_compacidad.md')),None)
            if name in ('Incremento-normal','Lista-normal','Perfil-normal','Desplazar') and (
                    '/revisadas/' in origen or origen.endswith('/alternativas/potencia.md') or origen.endswith('/lecturas/browniano.md')):
                objetivo=next((k for k in li if '/revisadas/' in RUTAS_Q[k]),None)
                if objetivo:return objetivo
            if name=='Costo' and origen.endswith('/lecturas/tasa_uno.md'):
                return next((k for k in li if RUTAS_Q[k].endswith('/03_equilibrio.md')),None)
            base=[k for k in li if not FICHAS_Q[k].get('suplemento')]
            if len(base)==1:return base[0]
        # El identificador Q puede cambiar al registrar otro orden de lectura.
        if name=='Costo' and RUTAS_Q.get(i,'').endswith('/07_encaje.md'):
            return next((k for k in li if RUTAS_Q.get(k,'').endswith('/03_equilibrio.md')),None)
    if not li:return None
    if name.isdigit() and i not in li:return None
    explicit=re.search(r'\[([A-I])(?:\]|,)[^.;()\n]{0,21}$',context)
    directo=re.match(r'^(?: de| en|,? según| de la prueba de)? *\[([A-I])(?:\]|,)',posterior)
    if directo and directo[1] in li:return directo[1]
    directo=re.match(r'^(?: de| en|,? según| de la prueba de| del capítulo)? *\[[^\]]+\]\(([^)\n]+)\)',posterior)
    if directo:
        a=arch(i,directo[1])
        if a.startswith('c') and a[1:] in li:return a[1:]
    if explicit and explicit[1] in li:return explicit[1]
    if i in li:return i
    puntual=REVISADAS.get(i+' '+name)
    if puntual:return puntual
    if name.isdigit():return None
    if len(li)==1:return li[0]
    links=re.findall(r'\]\(([^)\n]+\.md)\)',context[-280:])
    for f in reversed(links):
        dep=arch(i,f)
        if dep.startswith('c') and dep[1:] in li:return dep[1:]
    z=int(i) if i.isdigit() else 0
    if name=='Est':return '27' if 27<=z<=31 or z in (116,117) or i in ('P','R','RV','PZ','L2') else 'A'
    if name=='Reloj' and i=='R':return '85'
    if name=='Par' and i in ('P','R','RV','PZ','L2'):return '29'
    if name=='Relativa' and i in ('R','PZ','L3'):return '102'
    if name=='Cola':return '33' if z>=33 else 'A'
    if name=='Dual':return '23' if z else 'A'
    if name=='Media' and z in (26,99,108):return '17' if z==99 else '22'
    if name=='Admisibles':return '257' if z>=252 else '207'
    if name=='Centro' and z:return '110' if z>=110 else '5'
    if name=='Ventanas' and z>=104:return '23'
    if name=='Sand' and z:return 'A'
    if name=='Corto' and z>=169:return '35'
    if name=='ColaUnidad' and z>=219:return '219'
    if name=='Inversion' and z>=252:return '262'
    if name=='Blo' and z>=23:return '23'
    if name=='Presupuesto' and z<100 and z:return '13'
    if name=='Transicion' and z in (29,30,31,32):return '29'
    prefer={'CU':'I','C1':'B','BE':'E','IB':'19','Q':'F','Ad':'A','CLP':'23','EspP':'F',
      'Objetivo':'I','Cam':'A','CPo':'D','Pol':'G','Mascara':'S1','Ventanas':'23'}

    if prefer.get(name) in li:return prefer[name]
    DUDAS[i,name]+=1
    return None

def seccion(i,x,context,posterior=''):
    # El §3 discutido en O91 es de la referencia externa, no de Q0.
    if (i=='Q0' and x=='3' and context.endswith('justificación de (30) del ')
            and posterior.startswith(' de esa versión')):
        return BIB['2412.13032']
    j=i
    m=re.search(r'(?:\[([A-I])(?:\]|,)|\]\(([^)]+)\))[, ]*$',context)
    if not m:
        ref=re.match(r'^(?:[–-]\d+(?:\.\d+)*)?\s+(?:de|en)\s+(\[[^\]]+\](?:\([^)]+\))?)',posterior)
        if ref:m=re.search(r'(?:\[([A-I])\]|\]\(([^)]+)\))$',ref[1])
    if m:
        if m[1]:j=m[1]
        else:
            a=arch(i,m[2])
            if not a.startswith('c'):return None
            j=a[1:]
    elif i.startswith('Q') and (
            (clave:=re.search(r'(?<!\w)([NV]\d{3}|AK\d{2}|[IVX]+\.\d+),?\s*$',context))
            or (clave:=re.match(r'^(?:[–-]\d+(?:\.\d+)*)?\s+(?:de|en|del)\s+([NV]\d{3}|AK\d{2}|[IVX]+\.\d+)\b',posterior))):
        # N261 §8, III.90 §3 y referencias semejantes designan otra fuente.
        # Si no se incluyó la versión se conserva la cita en texto.
        j=clave[1].split('.')[1] if '.' in clave[1] else VERSIONES.get(clave[1])
        if not j:return None
    elif i+' '+x in SECCIONES:
        return PAGINAS[SECCIONES[i+' '+x]][x]
    elif re.search(r'\b(?:tomo|capítulo|nota) [\w.]+[,]? $',context):
        cap=re.search(r'capítulo ([\w]+),? $',context)
        if not cap:return None
        j=cap[1]
    elif i=='30' and x=='3.1' and context.rstrip().endswith('MQR,'):
        return BIB[ABREV['MQR']]
    if j=='Z0' or (j in UN and UN[j].path.stem=='objetivo'):
        n=int(x.split('.')[0])
        if j=='Z0' and n in (8,9):j='Z2'
        elif j=='Z0' and n<79 and n not in (1,2,22):pass
        elif not m and x in PAGINAS.get(j,{}):return PAGINAS[j][x]
        elif ('objetivo',n) in ALIAS:j=ALIAS['objetivo',n]
    if j in ('U36','Z2') and x.split('.')[0] in ('8','9'):j='Z2'
    a=PAGINAS.get(j,{})
    if x in a:return a[x]
    if j not in UN:return None
    for k,b in UN.items():
        if b.path==UN[j].path and x in PAGINAS[k]:return PAGINAS[k][x]
    if int(x.split('.')[0])>=79 and ('objetivo',int(x.split('.')[0])) in ALIAS:
        return PAGINAS[ALIAS['objetivo',int(x.split('.')[0])]].get(x)
    return None

def citado(i,url,etiqueta,antes,despues):
    """Precisar las remisiones a unidades que se dividen entre varios capítulos."""
    a=arch(i,url)
    if CAPITULO_OBJ and a=='c'+CAPITULO_OBJ and etiqueta in OBJECIONES:
        return etiqueta.lower()
    if not a.startswith('c') or a[1:] not in UN:return a
    j=a[1:]
    sec=re.search(r'§§?(\d+(?:\.\d+)*)',etiqueta)
    if not sec:sec=re.match(r'[, ]*§§?(\d+(?:\.\d+)*)',despues)
    if not sec:sec=re.search(r'§§?(\d+(?:\.\d+)*)\S* (?:de |en )?$',antes)
    if sec:
        b=seccion(i,sec[1],']('+url+')')
        if b:return b
    term=re.search(r'\(([a-zA-Z0-9ÁÉÍÓÚáéíóú+-]+)\)',etiqueta)
    if term and (j,term[1]) in ECS:return ECS[j,term[1]]
    return a

def unidad_destino(a):
    if a.upper() in OBJECIONES:return CAPITULO_OBJ
    if a.startswith('c') and a[1:] in UN:return a[1:]
    if a[:1] in ('s','p','e'):
        u=a[1:].split('-')[0]
        if u in UN:return u
    return None

def formula(t):
    t=t.replace(r'{\rm error\ rápido}',r'\text{error rápido}')
    # Los acentos en un subíndice en romano requieren una caja de texto.
    t=re.sub(r'\{\\rm (récord|subsucesión|diádico|óptimos|éxito)\}',r'{\\text{\1}}',t)
    t=re.sub(r'\\mathrm\{(diádico|óptimos)\}',r'\\text{\1}',t)
    t=t.replace(r'{G\choose2}',r'\binom{G}{2}').replace(r'{B\choose2}',r'\binom{B}{2}')
    t=t.replace(r'{k2^j+k-1\choose k-1}',r'\binom{k2^j+k-1}{k-1}')
    return t.replace(r'{n\choose l}',r'\binom{n}{l}').replace(
        r'{\lfloor An\rfloor+l\choose l}',r'\binom{\lfloor An\rfloor+l}{l}')

def sin_archivos(s,i):
    if i.startswith('Q'):
        # Una cita con sigla entre corchetes dentro de la etiqueta de un
        # enlace, como [[E], §§10.1–10.6](...), remite al apartado original.
        s=re.sub(r'\[\[([A-I])\](,? [^\[\]\n]+)\]\(([^)\n]+\.md)\)',r'[\1\2](\3)',s)
    def sustituir(m):
        f=m[1]
        j=CODE.get(f,OTROS.get(Path(f).name))
        if j is None:return m[0]
        return '[capítulo '+j+'](@'+j+')'
    s=re.sub(r'\[Objetivo 1\](?!\()','[Objetivo 1](@Z0)',s)
    if i in ('13','16','37','40','41'):
        for titulo,sec,punto in [('coronas','3','1'),('bloque','2','1'),('anticoncentración','7','3')]:
            s=s.replace('['+titulo+' §'+sec+'.'+punto+'](','['+titulo+' §'+sec+', punto '+punto+'](')
    if i=='24':
        s=s.replace('(T) de [la consigna](../../GOAL_OSBD_2.md)','(T) en el sentido indicado')
    return re.sub(r'\x60([^\x60\n]+\.md)\x60',sustituir,s)
TOK=re.compile(r'(\$[^$\n]+\$|\*\*(?:\$[^$\n]+\$|[^$\n])*?\*\*|'
   r'\[[^\[\]\n]+?\]\([^\n)]+\)|(?<![\w.])\*(?!\s)(?:\$[^$\n]+\$|[^*$\n])+\*|'
   r'\x60[^\x60\n]*\x60|\[(?:[A-I]|GRSZ|Th|LP|DNV|TL|DOV|MQR)(?:, [^]\n$]*)?\]|\([a-zA-Z0-9ÁÉÍÓÚáéíóú+-]{1,54}\)|§§?\d+(?:\.\d+)*)')
# Las apelaciones a versiones se reconocen sólo en el bloque Q y siempre
# fuera de fórmulas, código y enlaces escritos explícitamente.
Q_TOKEN=re.compile(TOK.pattern+r'|(?<![\w])(?:[NV]\d{3}|AK\d{2}|O\d{1,3})(?![\w])'+
   (r'|\((?:'+'|'.join(re.escape(t) for t in TAGS if ' ' in t)+r')\)' if any(' ' in t for t in TAGS) else ''))
def linea(s,i,md=False,link=True):
    s=sin_archivos(s,i)
    r=[]
    ir=irmd if md else irtex
    fin=0
    for m in (Q_TOKEN if i.startswith('Q') else TOK).finditer(s):
        u=s[fin:m.start()]
        if '$' in u:raise ValueError(('dólar aislado',i,u))
        r.append(u if md else esc(u))
        t=m[0]; c=t[0]; prev=s[:m.start()]; fin=m.end()
        if c=='$':
            r.append(formula(t))
            continue
        if c=='*':
            n=2 if t[:2]=='**' else 1
            a=linea(t[n:-n],i,md,link)
            r.append(t[:n]+a+t[-n:] if md else (r'\textbf{' if n==2 else r'\emph{')+a+'}')
            continue
        if c=='\x60':
            r.append(t if md else r'\nolinkurl{'+t[1:-1]+'}')
            continue
        anc=None
        label=t if md else esc(t)
        if t in OBJECIONES and link and i!=CAPITULO_OBJ:
            anc=t.lower()
            REMIT[i].add(CAPITULO_OBJ)
        elif t in VERSIONES and link and VERSIONES[t]!=i:
            anc='c'+VERSIONES[t]
        elif c=='[':
            if '](' in t:
                texto,url=t[1:-1].rsplit('](',1)
                anc=citado(i,url,texto,prev,s[fin:])
                if texto.endswith('.md') or re.fullmatch(r'capítulo (?:Z0|S1|U36|Z10)',texto):
                    j=unidad_destino(anc)
                    if j:texto='capítulo '+j
                    elif anc=='revision':texto='informe de revisión'
                    elif not anc:texto=Path(texto).stem.replace('_',' ')
                label=linea(texto,i,md,False)
                if not md and url.startswith('https://') and link:
                    label=r'\href{'+url.replace('#',r'\#').replace('%',r'\%')+'}{'+label+'}'
                    label+=ir(anc,r'\rsup{'+anc[1:]+'}')
                    anc=None
            else:
                ref=t[1:-1].split(',',1)[0]
                if ref in ABREV:
                    anc=BIB[ABREV[ref]]
                    CITAS[i].add(anc)
                else:
                    sec=re.search(r'(?:§§?|secciones? |sección )(\d+(?:\.\d+)*)',t)
                    rot=re.search(r'\(([a-zA-Z0-9ÁÉÍÓÚáéíóú+]+)\)',t)
                    anc='c'+ref
                    if rot and (ref,rot[1]) in ECS:anc=ECS[ref,rot[1]]
                    elif sec:anc=PAGINAS[ref].get(sec[1],anc)
                if md:label=t.strip('[]')
        elif c=='(' and link:
            j=destino(i,t[1:-1],prev,s[fin:])
            if j is None and (i,t[1:-1]) in DUDAS:anc=ROTULOS[t[1:-1]]
            if j:
                anc=ECS[j,t[1:-1]]
                if j!=i:REMIT[i].add(j)
        elif c=='§' and link:
            anc=seccion(i,t.lstrip('§'),prev,s[fin:])
        if link and anc:
            z=unidad_destino(anc)
            if z and z!=i:REMIT[i].add(z)
            if not md:LINKS[anc]+=1
            label=ir(anc,label)
        r.append(label)
    u=s[fin:]
    if '$' in u:raise ValueError(('math',i,u,s))
    r.append(u if md else esc(u))
    return ''.join(r)


def plain(t):
    t=re.sub(r'\[([^]]+)\]\([^)]*\)',r'\1',t)
    return t.replace('$','').replace('*','').replace('\\','').replace('{','').replace('}','').replace('_',' ').replace('^',' ')
def anchor(k):return '<a id="'+k+'"></a>'
def cuadro(table,i):
    if i.startswith('Q'):
        # Las conclusiones largas del dictamen se componen por filas y pueden
        # ocupar varias páginas. Se conserva incluso el texto del encabezado.
        out=[]
        for n,f in enumerate(table):
            if n==1 and re.fullmatch(r'[\s|:-]+',f):continue
            cells=re.split(r'\s+\|\s+',f.strip('| '))
            if not n:
                columnas=len(cells)
                out.append(r'{\sffamily\bfseries\color{tema}'+r' \textperiodcentered{} '.join(
                    linea(c,i) for c in cells)+r'\par}\nobreak')
                continue
            if len(cells)!=columnas:raise ValueError(('Celdas incongruentes',i,len(cells),columnas,f[:70]))
            if columnas==2:
                out.append(r'\Needspace{3\baselineskip}{\sffamily\bfseries\color{tema}'+linea(cells[0],i)+r'}\par\nobreak'+
                           r'{\raggedright '+linea(cells[1],i)+r'\par}\smallskip')
                continue
            out.append(r'\Needspace{3\baselineskip}\textbf{'+linea(cells[0],i)+r'}\par\nobreak'+
                       r'{\raggedright\textcolor{tema}{\sffamily\bfseries '+linea(cells[1],i)+'}'+
                       ''.join(r' \textperiodcentered{} '+linea(c,i) for c in cells[2:])+r'\par}\smallskip')
        return '\n'.join(out)
    filas=[l.strip('|').split('|') for l in table]
    assert all(len(f)==len(filas[0]) for f in filas)
    t=[r'\begin{center}\small\begin{tabular}{'+'c'*len(filas[0])+'}',r'\toprule']
    for n,f in enumerate(filas):
        t.append(r'\midrule' if n==1 else ' & '.join(linea(c.strip(),i) for c in f)+r'\\')
    t+=[r'\bottomrule\end{tabular}\end{center}']
    return '\n'.join(t)

SENT=re.compile(r'^\*\*((?:Teorema|Lema|Proposición|Corolario|Conjetura|Pregunta|Problema abierto)\b[^*\n]*?)\*\*')
def bloque(s,i,md=False):
    out=[];sec=set();niv=0;pro=0
    def poner(t):
        if t or (out and out[-1]):out.append(t)
    for z,b in enumerate(s.split('$$')):
        if z%2:
            n=(z+1)//2
            eq=b.strip()
            m=re.search(r'\\tag\{([^}]+)\}',eq)
            name=m[1] if m else ''
            eq=re.sub(r'\\tag\{[^}]+\}','',eq).strip()
            k='e'+i+'-'+str(n);num=i+'.'+str(n)
            eq=formula(salto(k,eq))
            if md:
                poner('')
                poner(anchor(k)+'\n\n$$\n'+eq+'\n'+r'\tag{'+num+(' · '+name if name else '')+'}\n$$')
                poner('')
            else:
                eq=eq.replace(r'\begin{split}',r'\begin{aligned}').replace(r'\end{split}',r'\end{aligned}')
                poner(r'\ecuacion{'+k+'}{'+num+'}{'+esc(name)+'}{%\n'+eq+'\n}')
            continue
        tabla=[]
        for l in b.splitlines()+['']:
            l=l.strip()
            if l.startswith('|'):
                tabla.append(l)
                continue
            if tabla:
                poner('\n'.join(linea(f,i,True) for f in tabla) if md else cuadro(tabla,i));tabla=[]
            if not l or l=='---':
                poner('')
                continue
            if l.startswith('#'):
                niv+=1;hh,t=l.split(' ',1)
                m=re.match(r'(\d+(?:\.\d+)*)\. ',t)
                target=PAGINAS[i][m[1]] if m else 's'+i+'-a'+str(niv)
                assert target not in sec,(target,l)
                sec.add(target)
                if md:poner(anchor(target)+'\n\n'+('#' if i=='RV' else '##')+hh+' '+linea(t,i,True,False))
                else:
                    cmd='seccion' if len(hh)==2 else 'subseccion'
                    poner('\\'+cmd+'{'+target+'}{'+linea(t,i,False,False)+'}{'+esc(plain(t))+'}')
                continue
            if i==CAPITULO_OBJ and (caso:=re.match(r'^\*\*(O\d+) · ',l)):
                if caso[1] not in OBJECIONES:raise ValueError('Falta el título de '+caso[1])
                key=caso[1].lower()
                poner(anchor(key) if md else r'\proposicion{'+key+'}')
            match=SENT.match(l)
            if match:
                pro+=1
                qid='p'+i+'-'+str(pro)
                r=i+'.'+str(pro)
                ti=match[1]
                tipo,sp,otros=ti.partition(' ')
                k=tipo.rstrip('.:')+' '+r+(' '+otros if sp else '.')
                if not md:MARCADAS[i].append((qid,k))
                l='**'+k+'**'+l[match.end():]
                poner(anchor(qid) if md else r'\proposicion{'+qid+'}')
            if md:
                poner(linea(l,i,True))
            elif l.startswith(('* ','- ')):poner(r'\vineta '+linea(l[2:],i))
            elif re.match(r'^\d+\. ',l):
                d,t=l.split('. ',1)
                poner(r'\numeral{'+d+'} '+linea(t,i))
            else:poner(linea(l,i))
    return '\n'.join(out).strip()

if __name__=='__main__':
    for i,a in UN.items():
        b=bloque(a.texto,i)
        assert b.count(r'\ecuacion{')==a.nformulas
    print('Referencias',len(LINKS),sum(LINKS.values()),len(DUDAS),sum(DUDAS.values()))
    print('Destinos editoriales',sorted({z for zs in CITAS.values() for z in zs}))
    print('Cifras',sum(len(l) for l in MARCADAS.values()))
    jsonout(CT/'consultas.json',{i+' '+x:TAGS[x] for i,x in DUDAS})

