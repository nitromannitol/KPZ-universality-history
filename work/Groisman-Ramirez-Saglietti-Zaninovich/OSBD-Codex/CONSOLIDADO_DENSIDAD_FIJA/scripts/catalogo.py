"""Catálogo de unidades matemáticas y normalización de las fuentes originales.
Ninguna ruta de salida pertenece a los manuscritos de origen.
"""
from pathlib import Path
from dataclasses import dataclass
import collections
import hashlib
import re
import json
import sys
import unicodedata
from limites import comprobar_ruta

BASE=Path(__file__).resolve().parents[1]
RAIZ=BASE.parent
AV=RAIZ/'avances'
O2=AV/'objetivo_2'
ED=O2/'edicion'
FU=BASE/'fuentes'
CT=BASE/'control'
TEMP=BASE/'tmp'/'pdfs'
for dest in (FU,CT,TEMP):dest.mkdir(parents=True,exist_ok=True)
sys.dont_write_bytecode=True
sys.path.insert(0,str(ED))
try:
    import compilar as tomos
finally:
    sys.path.pop(0)

def leer(p):return Path(p).read_text().strip()
def escribir(p,t):
    p.parent.mkdir(parents=True,exist_ok=True)
    p.write_text(t.rstrip()+'\n')
def jsonout(p,d):escribir(p,json.dumps(d,indent=2,ensure_ascii=False))
def rel(p):return str(p.relative_to(RAIZ))
def ruta(p):return str(Path(p).resolve().relative_to(RAIZ))
def clave(s):
    return re.sub(r'[^a-zA-Z0-9]','',unicodedata.normalize('NFKD',s).encode('ascii','ignore').decode()).lower()
def roman(n):return tomos.ROM[n-1]
def normal(t):
    t=t.strip().replace('\r','')
    l=t.splitlines()
    out=[]
    for x in l:
        if out and out[-1].count('$')%2:out[-1]+=' '+x.strip()
        else:out.append(x.rstrip())
    assert all(x.count('$')%2==0 for x in out)
    return re.sub('\n{3,}','\n\n','\n'.join(out)).strip()
def fuente(p):
    h,t=leer(p).split('\n',1)
    assert h.startswith('# '),p
    return h[2:].strip(),normal(t)
def trozos(t):
    return [(int(m[1]),m[0].strip()) for m in re.finditer(r'^## (\d+)\. .*?(?=^## |\Z)',t,re.M|re.S)]
@dataclass
class Unidad:
    id:str
    titulo:str
    texto:str
    path:Path
    grupo:str
    parte:str
    clase:str
    desc:str=''
    def __post_init__(self):
        self.texto=normal(self.texto)
        self.tags=re.findall(r'\\tag\{([^}]+)\}',self.texto)
        self.nformulas=self.texto.count('$$')//2
        self.huellas=hashlib.sha256(self.texto.encode()).hexdigest()
        self.origen=rel(self.path)
        assert self.texto.count('$$')%2==0,self.id

UN={}
GR={}
NOMBRES={}
CODE={}
RUTAS_Q={}
FICHAS_Q={}
def agrupar(g,tit,sub=''):
    assert g not in GR,g
    GR[g]=dict(titulo=tit,sub=sub,ids=[])
def agregar(i,t,s,p,g,parte='',clase='desarrollo',desc='',alias=False):
    assert i not in UN,i
    a=Unidad(i,t,s,p,g,parte,clase,desc)
    UN[i]=a
    GR[g]['ids'].append(i)
    if not alias:CODE[rel(p)]=i
    return a
def introduccion():
    for id,org in [('P','apertura'),('R','resultados')]:
        p=FU/(org+'.md')
        if not p.exists():continue
        h,t=fuente(p)
        agregar(id,h,t,p,'intro',clase='síntesis')
def antecedentes():
    g='bases'
    agrupar(g,'Fundamentos y estructuras exactas','Forma, presión e interfaces')
    for p in sorted((RAIZ/'notas').glob('*/*.md')):
        i=p.parent.name
        h,t=fuente(p)
        if i!='B':
            h,t=t.split('\n',1)
        else:h='Expansión condicional y primera cota cuadrática'
        t=re.sub(r'^\*\*Nota de trabajo[^\n]+$','',t,flags=re.M).strip()
        if i=='A':
            t=t.replace('## 13. Qué queda por probar',
                        '## 13. La ruta espectral y las preguntas de partida')
            t=t.replace('Por el lado estacionario, las prioridades serían',
                'Al iniciar el estudio del equilibrio se propuso')
            t=t.replace('## Referencias y relación con la nota',
                'El [libro III](#gforma) aborda las caras afines por una comparación de colas. Para la ley de la semilla se sigue la identificación del campo del [libro II](#gpaisaje).\n\n## Antecedentes de estas construcciones')
        t=t.replace('La cota de cumulantes (C1) sigue abierta para OSBD.', 'El capítulo [D] prueba la obstrucción a la versión uniforme de este criterio.')
        # El balance retrospectivo va en la apertura de cada bloque. Se conservan
        # las implicaciones matemáticas de los balances que incluyen detalles.
        sub={'A':'Modelo y equilibrio','B':'Presión y cumulantes','C':'Presión y cumulantes','D':'Presión y cumulantes','E':'La singularidad en cero','F':'Presión y equilibrio','G':'Réplicas e interfaces','H':'Réplicas e interfaces','I':'Varias líneas'}[i]
        agregar(i,h,t,p,g,sub,'fundamento')
def primera():
    g='distancia'
    agrupar(g,'La primera discrepancia','Del contacto de dos caminos a la presión cúbica')
    p=AV/'prueba_objetivo.md'
    t=leer(p)
    introduccion,cuerpo=t.split('<a id="origenes"></a>')
    f=introduccion.split('### Recorrido')[0].split('\n',4)[-1]
    f=f.replace('La identificación de la distribución límite de la altura es un problema adicional.', 'El libro II identifica después la distribución límite de la altura.')
    f+='\n\n### La potencia de presión disponible\n\nDecimos que está disponible '+introduccion.split(
        'Decimos que está disponible ',1)[1].split('\n---',1)[0].strip()
    agregar('Z0','La escala inversa del cuadrado de la separación',f,p,g,clase='síntesis')
    CODE[rel(p)]='Z0'
    for n,sec in enumerate(re.split(r'<a id="[^"]+"></a>',cuerpo),1):
        h,s=sec.strip().split('\n',1)
        h=re.sub(r'^## (?:[IVX]+|Apéndice)\. ','',h)
        fname=re.search(r'^Fuente en .*?\((.*?\.md)\)\.',s,flags=re.M)[1]
        s=re.sub(r'^Fuente en .*$','',s,flags=re.M)
        s=re.sub(r'^\s*---\s*$','',s,flags=re.M)
        original=AV/fname
        agregar(f'Z{n}',h,s,original,g,
          'Inserciones y presión' if n<=5 else 'La escala crítica','argumento central',alias=True)
        if fname in ['candidato_estricto.md','auditoria_vacio.md','extincion_marca.md']:
            CODE.setdefault(rel(original),f'Z{n}')
    p=AV/'auditoria_vacio.md'
    fin="## 6. "+leer(p).split('\n## 6. ',1)[1]
    fin=fin.replace('Bajo (CU) sigue abierto cómo excluir','Este argumento auxiliar no determina por sí solo cómo excluir')
    agregar('Z11','La variante finita y los márgenes del puente',fin,p,g,'La escala crítica','complemento',alias=True)
def libros():
    numero=0
    inclusion=json.loads(leer(FU/'inclusiones.json'))
    for ix,t in enumerate(tomos.TITULOS):
        g=tomos.LIBROS[ix]
        agrupar(g,t,'Libro '+roman(ix+1))
        intro=ED/('inicio_'+g+'.md')
        ruta=ED/('ruta_'+g+'.md')
        res=leer(intro).split('\n## ',1)[1].split('\n',1)[1].strip()
        estrategia=leer(ruta).split('\n',1)[1].strip()
        estrategia=estrategia.split('**Controles.**')[0].split('Los [dictámenes de la identificación]')[0].strip()
        # Los tres teoremas iniciales se enuncian conjuntamente en R.
        cuerpo=('## 1. Alcance y enunciados\n\n'+res+'\n\n## 2. Prueba y aplicaciones\n\n'+estrategia if ix>=3 else '## 1. Estructura de la prueba\n\n'+estrategia)
        cuerpo=cuerpo.replace('../../notas/','../../../notas/').replace('este tomo','este libro')
        agregar('L'+str(ix+1),'Estrategia del libro '+roman(ix+1),cuerpo,ruta,g,'Presentación','guía',alias=True)
        CODE[rel(ruta)]='L'+str(ix+1)
        CODE[rel(intro)]='L'+str(ix+1)
        for parte,nombres in tomos.PARTES[ix]:
            for k in nombres.split():
                numero+=1
                assert numero==tomos.cap(k)
                nombre,cuerpo=tomos.CAPS[k]
                if numero==1:
                    nombre='Una cota inferior para la varianza de equilibrio'
                    cuerpo='**Bajo (CU).** Las fuentes principales son '+cuerpo.split('Las fuentes principales son ',1)[1]
                agregar(str(numero),nombre,cuerpo,O2/(k+'.md'),g,parte,'argumento central')
    for ix,(g,d) in enumerate(inclusion.items(),len(tomos.TITULOS)+1):
        agrupar(g,d['titulo'],'Libro '+roman(ix))
        for parte,nombres in d['partes']:
            for k in nombres.split():
                p=O2/g/(k+'.md')
                numero+=1
                agregar(str(numero),*fuente(p),p,g,parte,'ampliación')

def nuevas():
    """Las incorporaciones posteriores conservan todos los identificadores previos."""
    altas=json.loads(leer(FU/'altas.json'))
    n=max(int(i) for i in UN if i.isdigit())
    for ficha in altas:
        n+=1
        p=comprobar_ruta(O2/ficha['archivo'])
        revision=comprobar_ruta(RAIZ/ficha['revision'])
        assert p.resolve().is_relative_to(O2.resolve()) and p.is_file(),p
        assert revision.resolve().is_relative_to(AV.resolve()) and revision.is_file(),revision
        assert rel(p) not in CODE and n==ficha['numero'],ficha
        if hashlib.sha256(p.read_bytes()).hexdigest()!=ficha['sha256']:
            raise ValueError(f'Nuevo contenido en {p}. Renovar su revisión y registrar de nuevo el alta.')
        g=ficha['grupo']
        if g not in GR:
            ix=1+sum(d['sub'].startswith('Libro ') for d in GR.values())
            agrupar(g,ficha['titulo_libro'],'Libro '+roman(ix))
        agregar(str(n),*fuente(p),p,g,ficha['parte'],'ampliación',ficha['sumario'])

def auditoria():
    """Sólo usa las copias de la edición. Las rutas vivas sirven para resolver citas."""
    from preparar_auditoria import validar_ruta, documento, separar_titulo
    from tabla import copia_dictamen
    from suplemento import seleccionar, exigir_coherencia,poner_en_contexto
    registro=json.loads(leer(FU/'auditoria.json'))
    if not registro['archivos']:return
    corte=json.loads(leer(FU/'corte_auditoria.json'))
    if registro['tabla_sha256']!=corte['sha256']:
        raise ValueError('El bloque Q y la tabla de implicaciones corresponden a cortes diferentes.')
    exigir_coherencia(registro,FU,corte)
    primero=registro['archivos'][0]
    if primero['id']!='Q0' or documento(primero,FU)!=copia_dictamen(corte,FU):
        raise ValueError('El dictamen Q0 no corresponde al corte de la tabla.')
    agrupar('auditoria',registro['titulo'],'Revisión independiente')
    for f in registro['archivos']:
        validar_ruta(f['archivo'])
        p=documento(f,FU)
        logical=rel(AV/'auditoria_kpz'/f['archivo'])
        assert re.fullmatch(r'Q(?:\d+|59B)',f['id']) and rel(p) not in CODE and logical not in RUTAS_Q.values()
        assert (f['id']=='Q0')==(f['archivo']=='DICTAMEN.md')
        RUTAS_Q[f['id']]=logical
        titulo,texto=seleccionar(leer(p),f)
        FICHAS_Q[f['id']]=f
        clase='dictamen' if f['id']=='Q0' else 'continuación' if titulo.startswith('## ') else 'reconstrucción'
        if f.get('suplemento'):
            clase='ampliación' if f['archivo']!='REVISION_HUMANA.md' else 'guía de revisión'
            if f['archivo']=='OBJECIONES.md': clase='objeciones'
            texto=poner_en_contexto(texto,f)
        agregar(f['id'],f.get('titulo',titulo.lstrip('# ')),normal(texto),p,'auditoria',
                f['parte'],clase,f.get('sumario',''))

AUX=[
('Relojes y corrientes','colas_palm eventos prediccion_fila tres_filas signos actividad_inversa cono_inverso caracteristica franjas_moviles pasado_simetrico poisson_fila'),
('Un tándem de colas','entropia_tandem fase_cola velocidad_innovacion obstruccion_traslado resolvente_entrada cola_independiente coincidencia_corrientes competencia_corrientes competencia_uniforme inclinacion_temporal anchura_temporal tubo_candidato'),
('Antepasados y concursos','semilla_orden reinicio_ancestral enlaces_cobrados descendientes paquetes coincidencia_espacial premio_espacial afinidad cruces ventana_entrada contacto_inclinado persistencia_ventana'),
('Predicción y actividad','prediccion_bit bit_puente grados_cortos pronostico_pareja compresion_innovaciones borde_condicional borde_actividad amplitud amplitud_borde rival_amplitud rival_movil'),
('Marcadores y Palm','palm_unidades segunda marcador_local marcadores etiqueta_marcador retraso_etiqueta transporte_etiqueta ventanas_marcador vueltas etiquetas_anillo empates_vueltas curvatura_vueltas'),
('El sistema periódico','multilineas predictor_anillo armonica_anillo flujo_armonica sincronizacion reloj_periodico paredes_anillo diametro_nucleos ventana_anillo rangos_finitos'),
('Contacto y exclusión','nucleo_intervalos flujo_insercion frecuencia_marca bigrados_contacto tercer_contacto grupos_exclusion fase_marcadores capas_duales cortes_duales mascaras_multiples corrimiento'),
('Fronteras e interfaces','cuspide colores_cuspide dualidad_colores frontera_critica salto_critico energia_corona iteracion')]
ALIAS={}
def complementos():
    g='ensayos'
    agrupar(g,'Complementos de la prueba de distancia','Resultados intermedios y límites de los métodos')
    f=AV/'objetivo.md'
    t=dict(trozos(fuente(f)[1]))
    assert sorted(t)==list(range(1,85))
    extra=t[2].split('Si no hay discrepancias en',1)[1]
    t[2]='## 2. De la distancia espacial al tiempo de espera\n\nPara las convenciones y la fórmula de Palm remitimos a [la primera discrepancia](prueba_objetivo.md#origenes).\n\nSi no hay discrepancias en'+extra
    for n,(a,b,tit) in enumerate([(2,12,'Colas, cortes y premios a tiempo libre'),
           (13,21,'Contactos, genealogías y amplitudes'),(23,31,'Dos destinos y las innovaciones del viaje'),
           (32,38,'Predicción, grados y traslaciones'),(39,50,'Pronósticos de la corriente y su costo'),
           (51,63,'Filas móviles, máscaras y máximos de lado'),(64,72,'Una fila y las corrientes independientes'),
           (73,78,'Encuentros, redondeos y amplificación')],1):
        c='S'+str(n)
        agregar(c,tit,'\n\n'.join(t[j] for j in range(a,b+1)),f,g,'Vías complementarias','complemento',alias=True)
        for j in range(a,b+1):ALIAS['objetivo',j]=c
    for j,x in [(1,'Z1'),(22,'Z1'),(79,'Z4'),(80,'Z4'),(81,'Z8'),(82,'Z8'),(83,'Z5'),(84,'Z9')]:
        ALIAS['objetivo',j]=x
    CODE[rel(f)]='S1'
    g='aux'
    agrupar(g,'Estudios auxiliares','Identidades, aplicaciones y criterios condicionales')
    n=0
    for parte,lista in AUX:
        for k in lista.split():
            p=AV/(k+'.md')
            h,s=fuente(p)
            if k=='prediccion_bit':
                parte1,parte2=s.split('## 8. Una identidad positiva',1)
                s=parte1+'## 8–9. Identidad por inserción y corte inicial\n\nLa demostración se encuentra reunida en [la identidad positiva](prueba_objetivo.md#identidad).\n\n## 10. '+parte2.split('## 10. ',1)[1]
            n+=1
            agregar('U%02d'%n,h,s,p,g,parte,'complemento')
    excluidos={'revision'}
    faltan=[p for p in sorted(AV.glob('*.md')) if p.stem not in excluidos and rel(p) not in CODE]
    assert not faltan,faltan
    p=O2/'transiciones'/'varias.md'
    agregar('U%02d'%(n+1),*fuente(p),p,g,'Fronteras e interfaces','ensayo incompleto')

def registrar():
    agrupar('intro','Guía de lectura','Convenciones y enunciados')
    introduccion()
    antecedentes()
    primera()
    libros()
    nuevas()
    auditoria()
    if (FU/'perspectivas.md').exists():
        agrupar('balance','Perspectivas')
        p=FU/'perspectivas.md'
        agregar('PZ',*fuente(p),p,'balance',clase='síntesis')
    complementos()
    revisar()

def revisar():
    """Edición por coincidencia única. Nunca reescribe documentos de partida."""
    for archivo in ('historia','apendices'):
        datos=json.loads(leer(FU/(archivo+'.json')))
        for i,ficha in datos.items():
            a=UN[i]
            assert not a.desc,i
            antes=t=a.texto
            for origen,nuevo in ficha['cambios']:
                if t.count(origen)!=1:
                    raise ValueError(f'{archivo} · {i} · {t.count(origen)} coincidencias para {origen!r}')
                t=t.replace(origen,nuevo,1)
            assert antes.split('$$')[1::2]==t.split('$$')[1::2],('fórmulas alteradas',i)
            a.texto=t
            a.desc=ficha['sumario']
            a.__post_init__()
    ajustes={
        'F':('Para probarlo ponemos $s_0=','Para demostrar esta afirmación ponemos $s_0='),
        'Q9':('En el máximo tomamos $l=Z-1$. Entonces','Para el desempate máximo elegimos $l=Z-1$. Entonces'),
        '194':('Aplicamos Cauchy–Schwarz y elegimos','Aplicamos la desigualdad de Cauchy–Schwarz y elegimos'),
        'U16':('En efecto en (SumaSesgoEdad)','En efecto, en la fórmula (SumaSesgoEdad)'),
        'U42':('Cauchy–Schwarz permite sumar sobre','La desigualdad de Cauchy–Schwarz permite sumar sobre'),
    }
    cambios=json.loads(leer(FU/'actualizaciones.json'))
    if not set(cambios)<=set(UN):raise ValueError('Falta un capítulo con cambios editoriales')
    for a in UN.values():
        t=re.sub(r'^\*\*1[234] de diciembre de 2026\. *(\*\* *)?',lambda m:'' if m[1] else '**',a.texto,flags=re.M)
        # Se conservan archivos históricos. Estos reemplazos se aplican sólo
        # en la edición de lectura y se controlan todas las expresiones originales.
        for origen,nuevo in cambios.get(a.id,[]):
            if t.count(origen)!=1:raise ValueError(('Revisar sustitución editorial',a.id,origen))
            t=t.replace(origen,nuevo)
        if a.id in ajustes:
            origen,nuevo=ajustes[a.id]
            assert t.count(origen)==1,a.id
            t=t.replace(origen,nuevo)
        if a.id=='Z0':
            t=t.replace('El [libro II](@27) identifica después la distribución límite de la altura. El [libro III](@53) verifica (CU) por una vía independiente.',
                        'El [libro II](#gpaisaje) aborda la identificación de la distribución límite de la altura. El [libro III](#gforma) propone verificar (CU) por una vía independiente.')
        if a.id=='Z11':
            a.desc='El examen de los márgenes del puente en §8 completa la aplicación de [C] y [F]. La variante de espera inicial nula se trata por separado.'
        if a.id=='Z1':
            t=t.replace('## 1. Enunciado y convenciones','## 1. Enunciado y convenciones\n\nEl exponente crítico de distancia es $\\gamma=2$. Su estimación se completa en [Z8](@Z8).')
        if a.id=='Z3':
            t='Trabajamos bajo (CU) en el equilibrio ordinario de pendiente $s$, con uniformidad en cada compacto interior.\n\n'+t
        if a.id=='12':
            t=t.replace('el camino de §1.1, entendiendo por ello el primer éxito del §1,','el camino del primer éxito del §1')
        if a.id=='35':
            t=t.replace('Por §2.1, eligiendo','Por el punto 1 del §2, eligiendo')
        if a.id=='91':
            t=t.replace('[A §11.3, (LPt)]','[A, §11.3, (LPt)]')
        t=re.sub(r'\btomo(s?)\b',r'libro\1',t)
        if a.id=='L7':
            t=t.replace('Si no hay cambio, se ensambla un solo perfil y se aplica la comparación del libro VI.',
                        'Sin cambio, se ensambla un solo perfil y se compara como en el [libro VI](#gtransiciones).')
        if t!=a.texto:
            a.texto=t
            a.__post_init__()
registrar()
if __name__=='__main__':
    for g,grp in GR.items():
        li=[UN[i] for i in grp['ids']]
        print(g,len(li),sum(a.nformulas for a in li),sum(len(a.tags) for a in li),sum(len(a.texto) for a in li))
    print(len(UN),'capítulos,',sum(a.nformulas for a in UN.values()),'fórmulas y',sum(len(a.tags) for a in UN.values()),'rótulos.')

