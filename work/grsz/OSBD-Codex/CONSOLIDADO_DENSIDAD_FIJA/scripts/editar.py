"""Edición unificada de los dos itinerarios a la universalidad."""
import argparse
import datetime
import os
import sys
import subprocess
import shutil
from texto import *
from inventario import DIA

NOMBRE='OSBD_Densidad_Fija_Completo'
PREF={'intro':'Lectura','bases':'A–I','distancia':'Objetivo 1','balance':'Balance','ensayos':'Anexo S','aux':'Anexo U','auditoria':'Examen'}
def nombre(g):
    return PREF.get(g,GR[g]['sub'])
def anio():
    dt=datetime.date.fromisoformat(os.environ.get('FECHA_EDICION',DIA))
    meses='enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre'.split()
    return f'{dt.day} de {meses[dt.month-1]} de {dt.year}'
def guias():
    p=FU/'guias.json'
    datos=json.loads(leer(p)) if p.is_file() else {}
    if 'auditoria' in GR:datos['auditoria']={'intro':json.loads(leer(FU/'auditoria.json'))['intro']}
    return datos
def macro(k,*args):
    return '\\'+k+''.join('{'+str(arg)+'}' for arg in args)

def cierre(texto):
    """Mantiene unidas las últimas líneas, la fórmula y su justificación."""
    # Cada viñeta abre un párrafo independiente en LaTeX. Separarlas permite
    # mantener la última explicación y su viñeta incluso en listas extensas.
    bloques=re.split(r'\n\n|\n(?=\\vineta )',texto)
    n=len(bloques)
    peso=0
    while n>1 and peso<920:
        n-=1
        p=bloques[n]
        if p.startswith(r'\ecuacion'):
            peso+=240+100*p.count(r'\\')
        else:
            p=re.sub(r'\\hyperlink\{[^}]*\}\{','',p)
            peso+=len(re.sub(r'\\[a-zA-Z]+','x',p))
    while n>0 and (bloques[n-1].startswith((r'\seccion',r'\subseccion')) or
                   bloques[n].startswith(r'\ecuacion')):
        n-=1
    if n==0:return texto
    return '\n\n'.join(bloques[:n])+'\n\n'+r'\iniciarcierre'+'\n'+'\n\n'.join(bloques[n:])+'\n'+r'\fincierre'

def portada(md=False):
    o=[]
    if md:o+=[anchor('inicio'),'# OSBD a densidad fija','## Crecimiento y universalidad KPZ',anio()+' · Edición de investigación · Dictamen interno favorable.',anchor('indice'),'## Índice general']
    else:o+=[r'\input{estilo.tex}',r'\begin{document}',macro('portada',anio()),macro('frente','indice','Índice','Índice general'),
           macro('inicial','Cada bloque abre con su índice de capítulos. La cabecera vuelve a ese índice. El pie permite consultar en cualquier página los resultados por su nombre.')]
    for n,(g,d) in enumerate(GR.items()):
        if not d['ids']:continue
        if n in (0,3,16) and not md:o+=[r'\vspace{2.3mm}']
        if md:o+=['* ['+nombre(g)+' · '+d['titulo']+'](#g'+g+')']
        else:o+=[macro('filaindice','g'+g,nombre(g),esc(d['titulo']))]
    if not md:o+=[r'\vspace{2.3mm}']
    for k,t in [('revision','Método de revisión y alcance'),('bibliografia','Bibliografía y antecedentes'),('rotulos','Resultados por nombre')]:
        o+=[('* ['+t+'](#'+k+')' if md else macro('filaindice',k,'Consulta',t))]
    nota='**Estado de la edición.** El [dictamen interno](#cQ0) es favorable para el campo y la semilla en el interior. La [revisión humana](#cQ65) sigue pendiente.'
    o+=[('> '+linea(nota,'P',True) if md else r'\vfill'+macro('sumario',linea(nota,'P')))]
    return o
def libros_ordenados(md=False):
    Guias=guias()
    o=[]
    for n,(g,d) in enumerate(GR.items()):
        if not d['ids']:continue
        i=d['ids'][0]
        info=Guias.get(g,{})
        su=info.get('intro','')
        assert su,('Falta introducción del bloque',g)
        assert set(info).difference(('mapa','intro')).issubset(d['ids']),g
        if md:o+=[anchor('g'+g),'## '+nombre(g)+' · '+d['titulo'],linea(su,i,True)]
        else:o+=[macro('libro','g'+g,nombre(g),esc(d['titulo']),linea(su,i),['verde','azul','cobre'][n%3])]
        parte=None
        for posicion,k in enumerate(d['ids']):
            a=UN[k]
            continua=(g,k) in [('forma','80'),('local','265'),('aux','U36'),('aux','U69')]
            if g=='auditoria':
                # Repartir las entradas de la auditoría en hojas de tamaño similar.
                tamano=(len(d['ids'])+22)//23
                tanda=(len(d['ids'])+tamano-1)//tamano
                continua=posicion>0 and posicion%tanda==0
                if continua:parte=None
            if not md and continua:
                o+=[macro('continuaindice',esc(d['titulo']))]
            if a.parte and parte!=a.parte:
                parte=a.parte
                o+=[('**'+parte+'**' if md else macro('partelibro',esc(parte)))]
            o+=[('* ['+k+' · '+a.titulo+'](#c'+k+')' if md else macro('entrada',k,linea(a.titulo,k,False,False)))]
        if 'mapa' in info:
            o+=[('### Itinerarios' if md else r'\vspace{4mm}\partelibro{Itinerarios}')]
            for tr,et,txt in info['mapa']:
                o+=[('* **['+et+'](#'+tr+')**. '+txt if md else macro('itinerario',tr,esc(et),esc(txt)))]
        for k in d['ids']:
            a=UN[k]
            if md:o+=[anchor('c'+k),'### '+k+' · '+a.titulo]
            else:o+=[macro('capitulo',k,linea(a.titulo,k,False,False),esc(plain(a.titulo)),esc(a.parte or d['titulo']),esc(a.clase.capitalize()+(' · '+SIGLAS[k] if k in SIGLAS else '')))]
            if k in info or a.desc:
                assert k not in info or not a.desc,k
                text=linea(info.get(k,a.desc),k,md)
                o+=[('> '+text if md else macro('sumario',text))]
            t=bloque(a.texto,k,md)
            if k=='R' and not md:
                inicio=r'\textbf{Dos formas de cambiar la columna.}'
                assert t.count(inicio)==1
                t=t.replace(inicio,r'\clearpage'+inicio)
                for j in (13,14,15,16):
                    inicio=r'\seccion{sR-'+str(j)+'}'
                    assert t.count(inicio)==1
                    t=t.replace(inicio,r'\clearpage'+inicio)
            o+=[t if md else cierre(t)]
    return o
def lista_bib():
    for k in CLAVES:
        a=TABLA[k]
        yield (BIB[re.sub(r'v\d+$','',k)][1:], a['autores'],a['titulo']+' (arXiv '+k+')','https://arxiv.org/abs/'+k)
    yield (EXTRA['pitman_CSP.pdf'][1:],'Jim Pitman','Combinatorial Stochastic Processes','https://www.stat.berkeley.edu/~aldous/206-Exch/Papers/pitman_CSP.pdf')
    yield (EXTRA['bk521reJaw2012.pdf'][1:],'Galen R. Shorack','Probability for Statisticians. Material del curso de Jon A. Wellner, Universidad de Washington','https://faculty.washington.edu/jonw/COURSES/520s/521/bk521reJaw2012.pdf')
    yield (BIB['2002.02922'][1:],'Mihai Nica, Jeremy Quastel, Daniel Remenik','One-sided reflected Brownian motions and the KPZ fixed point (arXiv 2002.02922v3)','https://arxiv.org/abs/2002.02922v3')
    yield (EXTRA['fortuin_kasteleyn_ginibre.pdf'][1:],'C. M. Fortuin, P. W. Kasteleyn, J. Ginibre','Correlation inequalities on some partially ordered sets','https://math.bme.hu/~balint/oktatas/perkolacio/percolation_papers/fortuin_kasteleyn_ginibre.pdf')
    yield (EXTRA['oy02.pdf'][1:],'Neil O’Connell, Marc Yor','A representation for non-colliding random walks','https://maths.ucd.ie/~noconnell/pubs/oy02.pdf')
def apendice(md=False):
    o=[]
    def titulo(k,s,t):
        if md:o.extend([anchor(k),'## '+t])
        else:o.append(macro('frente',k,s,t))
    titulo('revision','Alcance','Método de revisión y alcance')
    alcance=bloque(ALCANCE,'RV',md)
    if not md:
        for num in ('2','4','5','6','9','11'):
            inicio=r'\seccion{sRV-'+num+'}'
            alcance=alcance.replace(inicio,r'\clearpage'+inicio)
    o.append(alcance)
    titulo('bibliografia','Bibliografía','Bibliografía y antecedentes')
    for j,autor,tit,link in lista_bib():
        if j==EXTRA['pitman_CSP.pdf'][1:] and not md:o+=[r'\clearpage']
        if md:o+=[anchor('b'+j),j+'. '+autor+'. ['+tit+']('+link+').']
        else:o+=[macro('referencia',j,esc(autor),linea(tit,'R',False,False),link)]
    o+=[(r'\par\bigskip\partelibro{La investigación cerca del eje}' if not md else '### La investigación cerca del eje')]
    o+=[linea('Los números en esta lista corresponden a los estudios paralelos de OSBD cerca del eje. Identifican el origen de estrategias que se vuelven a justificar a densidad fija. Los parámetros y las estimaciones de ambas regiones tienen alcances distintos.','R',md)]
    otras=json.loads(leer(FU/'antecedentes.json'))
    for k in sorted({x for l in CITAS.values() for x in l if x.startswith('x')},key=lambda v:int(v[1:]) if v[1:].isdigit() else 0):
        txt=linea(otras[k],'R',md,False)
        tag='Eje' if k=='xeje' else 'Eje '+k[1:]
        o+=[(anchor(k)+'\n\n**'+tag+'** · '+txt if md else macro('antecedente',k,tag,txt))]
    titulo('rotulos','Resultados por nombre','Resultados por nombre')
    o+=[linea('Cada entrada incluye el capítulo de la fórmula. Los nombres se conservan como referencias breves dentro de una numeración única. Cuando un nombre se usa en varias pruebas, corresponde una entrada a cada una.','R',md)]
    orden=sorted(TAGS,key=clave)
    iniciales={}
    for j,name in enumerate(orden):
        inicial=clave(name)[0].upper()
        iniciales.setdefault('0–9' if inicial.isdigit() else inicial,'r'+str(j))
    if md:o+=[' · '.join(irmd(t,x) for x,t in iniciales.items())]
    else:o+=[r'\par\medskip{\sffamily\bfseries '+r'\enspace '.join(irtex(t,x) for x,t in iniciales.items())+r'}\par',r'\iniciarrotulos']
    # El índice usa tres columnas. Repartir por entradas, manteniendo juntos
    # los homónimos, evita una última página con una o dos líneas por columna.
    total=sum(len(TAGS[k]) for k in orden)
    limite=147
    inicio=0
    for j,name in enumerate(orden):
        grupo=len(TAGS[name])
        if not md and inicio+grupo>limite:
            o+=[r'\end{multicols}\clearpage\iniciarrotulos']
            total-=inicio
            hojas=(total+173)//174
            limite=(total+hojas-1)//hojas
            inicio=0
        inicio+=grupo
        if md:o+=[anchor('r'+str(j))]
        for z,i in enumerate(TAGS[name]):
            k=ECS[i,name]
            o+=[('* ['+name+' · '+i+'](#'+k+')' if md else macro('consigna',k,esc(name),i,'r'+str(j) if not z else ''))]
    if not md:o+=[r'\end{multicols}',r'\end{document}']
    return o


def edicion(md):
    return ('\n\n' if md else '\n').join(portada(md)+libros_ordenados(md)+apendice(md))+'\n'
def generar():
    tomos.dibujo(1,FU/'arbol.pdf')
    tex=edicion(False)
    escribir(FU/(NOMBRE+'.tex'),tex)
    md=edicion(True)
    escribir(FU/(NOMBRE+'.md'),md)
    print(len(UN),'capítulos;',len(tex),'caracteres TeX;',sum(a.nformulas for a in UN.values()),'fórmulas;',len(ECS),'nombres.',flush=True)
    jsonout(CT/'consultas.json',{i+' '+x:TAGS[x] for i,x in DUDAS})
def compilar(pasadas):
    for vuelta in range(1,pasadas+1):
        cmd=['pdflatex','-no-shell-escape','-interaction=nonstopmode','-halt-on-error','-file-line-error','-output-directory='+str(TEMP),NOMBRE+'.tex']
        f=TEMP/('pasada'+str(vuelta)+'.out')
        with f.open('w') as o:
            r=subprocess.run(cmd,cwd=FU,env={**os.environ,'max_print_line':'220'},stdout=o,stderr=subprocess.STDOUT)
        if r.returncode:
            print(f.read_text(errors='replace')[-1700:])
            raise SystemExit(r.returncode)
        log=(TEMP/(NOMBRE+'.log')).read_text(errors='replace')
        print('Pasada',vuelta,log.count('Overfull'),'cajas con exceso,',log.count('WIDE '),'fórmulas anchas',flush=True)
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--pasadas',type=int,default=0)
    ap.add_argument('--solo-pdf',action='store_true')
    args=ap.parse_args()
    if not args.solo_pdf:generar()
    if args.pasadas:compilar(args.pasadas)
if __name__=='__main__':main()

