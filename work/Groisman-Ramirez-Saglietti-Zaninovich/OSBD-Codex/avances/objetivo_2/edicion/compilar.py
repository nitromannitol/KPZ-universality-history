"""Reúne las pruebas a partir de las notas. Ejecutar con Python 3.9+ y -B.
La opción --pdf usa ReportLab para la guía visual y pdfLaTeX para las fórmulas.
La estrategia de reunir textos, verificar rótulos y compilar por pasadas se
inspira en eje/avances/consolidar_general.py (consulta del 13-XII-2026).
Este programa no carga módulos de eje ni escribe fuera de objetivo_2.
"""
from pathlib import Path
from collections import Counter
import os
import re
import sys
import subprocess
import shutil
import unicodedata

ED = Path(__file__).resolve().parent
BASE = ED.parent
TMP = BASE / 'tmp' / 'pdfs'
OUT = BASE / 'output' / 'pdf'
TITULOS = ['Equilibrio y presión', 'El paisaje dirigido', 'La curvatura de la forma', 'Tasas de convergencia', 'La ley de la semilla', 'Transiciones y barreras', 'Aproximaciones fuertes', 'Saltos y discrepancias', 'Ventanas ocupadas', 'Una unidad de discrepancia', 'Dos escalas de un choque']
LIBROS = ['equilibrio', 'paisaje', 'forma', 'tasas', 'aire', 'transiciones', 'campo', 'saltos', 'unidades', 'microscopico', 'choques']
PARTES = [
    [
        ('La varianza y el contacto de dos caminos', 'varianza consecuencias contactos maximos presion'),
        ('Alturas, orígenes y bifurcaciones', 'anticoncentracion celdas coalescencia palabra_marcada estabilidad coronas'),
        ('Comparación de las masas de contacto', 'relleno cambio_destino inversa premios_locales datos_exteriores empalme comparacion'),
        ('El límite browniano y la forma', 'browniano tasa estricta curvatura coeficiente'),
        ('Predicción, desviaciones y corrientes', 'prediccion semilla corrientes')
    ],
    [
        ('Un criterio de identificación', 'paisaje/interfaces paisaje/barreras paisaje/identificacion paisaje/referencia paisaje/osbd paisaje/consecuencias'),
        ('Equilibrios acoplados y discrepancias', 'paisaje/horizonte paisaje/transporte bloque palm cobertura mezcla equilibrio_local punta'),
        ('Saltos y caminos infinitos', 'paisaje/saltos paisaje/proceso busemann empates paisaje/ramas'),
        ('Composición y direcciones', 'paisaje/rango paisaje/corte paisaje/direcciones'),
        ('Récords y condiciones iniciales', 'records cobertura_records semirrecta paisaje/transicion')
    ],
    [
        ('La forma y las colas estacionarias', 'forma/cruces forma/extremos forma/diferenciabilidad forma/poisson forma/limite_colas forma/conectores forma/velocidades forma/concavidad'),
        ('Estimaciones iniciales y coalescencia', 'forma/puntual forma/modulo_v forma/encaje forma/subcuadratica forma/densidad forma/dos_bloques forma/adelantar forma/acoplar'),
        ('Momentos de las corrientes y los gradientes', 'forma/momentos_tiempo forma/momentos_espacio forma/umbral forma/oscilacion forma/ventanas forma/estirado forma/orden'),
        ('Del contacto a la escala difusiva', 'forma/bandas forma/testigos forma/aristas forma/difusivo'),
        ('Regularidad de la velocidad y escalas locales', 'forma/franja forma/replicas forma/potencia_v forma/inmovilidad forma/duplicacion forma/escalas'),
        ('Puentes, presión y ramificación', 'forma/puentes forma/premio_superior forma/bernstein forma/mezcla forma/contactos forma/derecha forma/ramas forma/regularidad forma/estabilidad'),
        ('Geometría de la separación y masas de contacto', 'forma/relleno forma/coronas forma/cambio forma/datos forma/empalme forma/comparacion'),
        ('El perfil, la curvatura y la densidad fija', 'forma/browniano forma/curvatura forma/aplicacion')
    ],
    [
        ('Separaciones y masas de contacto', 'tasas/intervencion tasas/reinicio tasas/potencia'),
        ('El perfil y la curvatura', 'tasas/perfil tasas/curvatura'),
        ('La entrada browniana y las dos presiones', 'tasas/losa tasas/balance tasas/maximos tasas/presion'),
        ('La semilla a tiempo finito', 'tasas/finito')
    ],
    [
        ('Una comparación en equilibrio', 'cuantitativo/entrada cuantitativo/huecos cuantitativo/barreras cuantitativo/transicion'),
        ('La sección de Airy', 'cuantitativo/techos cuantitativo/aire cuantitativo/futuro cuantitativo/semilla cuantitativo/modulo'),
        ('Máximos, orígenes y caminos', 'cuantitativo/maximizador cuantitativo/posicion cuantitativo/aplicaciones cuantitativo/caminos'),
        ('Las correlaciones a lo largo de la característica', 'cuantitativo/covarianza cuantitativo/densidad')
    ],
    [
        ('Puentes y diferencias finitas', 'transiciones/tubos transiciones/conexion transiciones/diferencias transiciones/dominio'),
        ('Supresión de los puntos auxiliares', 'transiciones/malla transiciones/eliminar transiciones/pesos transiciones/finitas'),
        ('Selección de los puntos iniciales', 'transiciones/trasladar transiciones/celdas transiciones/adaptativa'),
        ('Ventanas y cortes temporales', 'transiciones/rachas transiciones/largas transiciones/cortes transiciones/tiempos'),
        ('Evolución de un perfil', 'transiciones/modulo transiciones/barrera transiciones/equilibrio')
    ],
    [
        ('Detección de un cambio bajo una barrera', 'campo/horizonte campo/puentes campo/contacto'),
        ('Pruebas conjuntas de la hoja de Airy', 'campo/geometria campo/localizar campo/activas campo/pegar campo/acoplar'),
        ('El núcleo en las cuatro variables', 'campo/cuatro campo/campo'),
        ('Un browniano para el perfil y las corrientes', 'campo/pesos campo/anillos campo/fuerte campo/euler'),
        ('Una misma realización para todas las escalas', 'campo/escalas campo/lejos'),
        ('Colas y leyes del logaritmo iterado', 'campo/colas campo/ruido campo/logaritmo campo/iterado campo/energia campo/rayo')
    ],
    [
        ('Un cambio común de pendiente', 'saltos/varias saltos/masa saltos/malla saltos/proceso'),
        ('Dos contactos y cuatro consultas', 'saltos/cuatro saltos/paradas saltos/contacto saltos/cortes saltos/intercambio'),
        ('Separación interior de los óptimos', 'saltos/anillo saltos/radios saltos/centro saltos/repulsion'),
        ('La masa en el salto', 'saltos/perdidas saltos/pequena saltos/visibles'),
        ('Soportes y brechas', 'saltos/soportes saltos/doble saltos/espera')
    ],
    [
        ('Tres geodésicas y tres antepasados', 'unidades/brechas unidades/triple unidades/ramas'),
        ('La entrada reflejada y las pendientes auxiliares', 'unidades/reflejado unidades/comparadores'),
        ('La ley relativa de los perfiles', 'unidades/ventana unidades/relativa unidades/uniforme'),
        ('El perfil visto desde una unidad', 'unidades/palm_browniano unidades/unidad'),
        ('Las dos corrientes y sus extremos', 'unidades/tiempo unidades/euler unidades/extremos'),
        ('La partición interior y el exponente crítico', 'unidades/intervalos unidades/particion unidades/cuenta unidades/critico')
    ],
    [
        ('Una observación marcada', 'microscopico/muestreo microscopico/frecuencia microscopico/hijas'),
        ('El acoplamiento de los perfiles', 'microscopico/entradas microscopico/dos_puntas microscopico/empalmar microscopico/mantener microscopico/intento microscopico/limite'),
        ('Medida de salto y retornos', 'microscopico/respuesta microscopico/infinita microscopico/intensidad microscopico/mellin'),
        ('Una partícula de segunda clase', 'microscopico/una microscopico/colas microscopico/perfil microscopico/empate microscopico/trayectoria'),
        ('La interfaz del paisaje', 'microscopico/transportar microscopico/tangente microscopico/localizar microscopico/analitica microscopico/simetria microscopico/precio')
    ],
    [
        ('Los orígenes del choque', 'choques/exterior choques/acoplar choques/seguir'),
        ('Transición entre regímenes', 'choques/corto choques/doble choques/critico'),
        ('Las corrientes después de sustraer la entrada', 'choques/ventanas choques/tubos choques/resto'),
        ('La interfaz a deriva grande', 'choques/continuo choques/transferir')
    ]
]
ROM = ["I","II","III","IV","V","VI","VII","VIII","IX","X","XI","XII","XIII","XIV","XV","XVI","XVII","XVIII","XIX","XX"]
NUM = {}
for v,partes in enumerate(PARTES):
    for p,(tit,nombres) in enumerate(partes):
        for nombre in nombres.split():
            assert nombre not in NUM
            NUM[nombre] = (len(NUM)+1,v,p)

def normalizar(s):
    return unicodedata.normalize("NFKD",s).encode("ascii","ignore").decode()

def cap(k):
    return NUM[k][0]

def anotacion(k):
    return 'capitulo-' + str(cap(k))

def leer(k):
    s = (BASE/(k+'.md')).read_text().strip()
    s = re.sub(r'\$[^$\n]+\n[^$\n]+\$',lambda m:m[0].replace('\n',' ')
               if m[0].startswith('$2M_n') else m[0],s)
    s = s.replace('B_{0,n}\\Phi\\,d\\lambda\n=v','B_{0,n}\\Phi\\,d\\lambda =v')
    assert all(x.count('$') % 2 == 0 for x in s.splitlines()), k
    h,t = s.split('\n',1)
    assert h.startswith('# ')
    return h[2:],t.strip()

CAPS = {k:leer(k) for k in NUM}
TAGS = re.compile(r'\\tag\{([^}]+)\}')
CODS = {k:TAGS.findall(cuerpo) for k,(tit,cuerpo) in CAPS.items()}
# Se conserva el criterio original de unicidad en los primeros dos tomos.
def grupo(k):
    return max(0,NUM[k][1]-1)
FREC = Counter((grupo(k),x) for k,ts in CODS.items() for x in ts)
DEST = {(grupo(k),x):k for k,ts in CODS.items() for x in ts if FREC[grupo(k),x]==1 and not x.isdigit()}
LINK = re.compile(r'\[([^\[\]$\n]+?)\]\(([^)\n]+)\)')

def enlazar(path,origen):
    if path.startswith('https://'):
        return path,None
    original = (BASE/origen).parent if origen else BASE
    a = (original/path).resolve()
    assert a.exists(), (origen,path)
    clave = os.path.relpath(a,BASE).removesuffix('.md')
    return os.path.relpath(a,BASE), clave if clave in NUM else None

def md_enlaces(s,v,k=''):
    def cambiar(m):
        ref,j = enlazar(m[2],k)
        if j:
            libro = NUM[j][1]
            ref = ('' if libro==v else 'manuscrito_'+LIBROS[libro]+'.md')+'#'+anotacion(j)
        return '['+m[1]+']('+ref+')'
    return LINK.sub(cambiar,s)

def fuentes(v):
    return [k for k in NUM if NUM[k][1]==v]

def inicio(v):
    return '\n\n'.join((ED/(k+'.md')).read_text().strip() for k in ['inicio_'+LIBROS[v],'convenciones' if v<2 else 'modelo_'+LIBROS[v],'ruta_'+LIBROS[v]])

def markdown(v):
    indice = ['## Índice de la demostración']
    texto = []
    for p,(titulo,nombres) in enumerate(PARTES[v]):
        bloque = [f'### {ROM[p]}. {titulo}\n']
        for k in nombres.split():
            tit,t = CAPS[k]
            bloque.append(f'- [{cap(k)} · {tit}](#{anotacion(k)})')
            texto.append(f'<a id="{anotacion(k)}"></a>\n\n## {cap(k)} · {tit}\n\n'
                          +f'[Nota original]({k}.md) · [Índice](#índice-de-la-demostración)\n\n'
                          +re.sub(r'^(#+) ',r'#\1 ',md_enlaces(t,v,k),flags=re.M))
        indice.append('\n'.join(bloque))
    return '\n\n'.join([md_enlaces(inicio(v),v),*indice,'---',*texto])+'\n'

TEX = {'#':r'\#','&':r'\&','_':r'\_','%':r'\%','§':r'\S{}','~':r'\textasciitilde{}',
       '{':r'\{','}':r'\}','\\':r'\textbackslash{}','·':r'\textperiodcentered{}'}
TOKEN = re.compile(r'(\$[^$\n]+\$|\*\*.+?\*\*|\[[^\[\]$\n]+?\]\([^\n)]+\)|\*[^*\n]+\*|'
                   r''+chr(96)+r'[^'+chr(96)+r'\n]+'+chr(96)+r'|\([A-Za-zÁÉÍÓÚáéíóú0-9]{3,}\))')

def escapar(x):
    return ''.join(TEX.get(c,c) for c in x)

def idrot(k,rot):
    return 'e'+str(cap(k))+'x'+normalizar(rot)

def linea(s,v,k='',activar=True):
    r = []
    for i,t in enumerate(TOKEN.split(s)):
        if not i%2:
            assert not ('$' in t or '*' in t or chr(96) in t), (k,t[:160])
            r.append(escapar(t))
        elif t[0]=='$':
            r.append(t)
        elif t[0]=='*':
            b = 2 if t.startswith('**') else 1
            r.append((r'\textbf{' if b==2 else r'\emph{')+linea(t[b:-b],v,k,activar)+'}')
        elif t[0]==chr(96):
            r.append(r'\nolinkurl{'+t[1:-1]+'}')
        elif t[0]=='[':
            label,path = t[1:-1].rsplit('](',1)
            ref,j = enlazar(path,k)
            a = linea(label,v,k,False)
            if j and NUM[j][1]==v:
                a = r'\hyperlink{c'+str(cap(j))+'}{'+a+'}'
            elif j:
                a += r'\volref{'+ROM[NUM[j][1]]+'}{'+str(cap(j))+'}'
            elif path.startswith('https://'):
                a = r'\href{'+path+'}{'+a+'}'
            else:
                a = r'\textcolor{pizarra}{'+a+'}'
            r.append(a)
        elif t[0]=='(':
            rot = t[1:-1]
            j = k if rot in CODS.get(k,[]) else DEST.get((max(0,v-1),rot))
            if activar and j and NUM[j][1]==v:
                t = r'\hyperlink{'+idrot(j,rot)+'}{'+t+'}'
            r.append(t)
        else:
            raise ValueError(t)
    return ''.join(r)


def cuerpo(t,v,k=''):
    out = []
    for i,sec in enumerate(re.split(r'(\$\$\n.*?\n\$\$)',t,flags=re.S)):
        if i%2:
            eq = sec[3:-3].strip()
            assert '$' not in eq, k
            if k:
                eq = TAGS.sub(lambda m: r'\tag{\rotulo{'+idrot(k,m[1])+'}{'+m[1]+r'}}\label{'+idrot(k,m[1])+'}',eq)
            # La propia fórmula conserva su tamaño, salvo ajustes individuales.
            out.append(r'\begin{equation*}'+'\n'+eq+'\n'+r'\end{equation*}')
            continue
        for s in sec.splitlines():
            s=s.strip()
            if not s:
                if out and out[-1]:
                    out.append('')
            elif s.startswith('#'):
                pref,a=s.split(' ',1)
                assert len(pref) in (2,3)
                cmd = r'\seccion' if len(pref)==2 else r'\subseccion'
                out.append(cmd+'{'+linea(a,v,k,False)+'}')
            elif s.startswith(('* ','- ')):
                out.append(r'\vineta{} '+linea(s[2:],v,k))
            elif re.match(r'^\d+\. ',s):
                a,b=s.split('. ',1)
                out.append(r'\numeral{'+a+'} '+linea(b,v,k))
            else:
                out.append(linea(s,v,k))
    return '\n'.join(out).strip()

def tex(v):
    estilo = (ED/'estilo.tex').read_text().strip()
    if v==2:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Demostración de la curvatura en las direcciones interiores')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{664487}')
    if v==3:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Estimaciones en las direcciones interiores')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{8B402B}')
    if v==4:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Aproximación cuantitativa en las direcciones interiores')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{255983}')
    if v==5:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Evolución conjunta de un perfil a densidad fija')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{785225}')
    if v==6:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Acoplamientos en todas las escalas y leyes casi seguras')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{17634F}')
    if v==7:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'El horizonte estacionario y las esperas con error cuantitativo')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{764022}')
    if v==8:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Perfiles vistos desde una discrepancia y particiones de los intervalos')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{3C487A}')
    if v==9:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Respuesta a la pendiente y trayectoria de la segunda clase')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{0B6473}')
    if v==10:
        estilo = estilo.replace('Resultados bajo curvatura bilateral uniforme',
                                'Posición, altura y corrientes que llegan a la partícula')
        estilo = estilo.replace(r'\colorlet{tema}{bosque}',r'\definecolor{tema}{HTML}{77423B}')
    tex = [estilo]
    tex.append(r'\tomo{'+ROM[v]+'}{'+TITULOS[v]+'}{'+LIBROS[v]+'}')
    tex.append(r'\begin{document}')
    h,a = inicio(v).split('\n',1)
    assert h.startswith('# ')
    entradilla,resto=a.strip().split('\n## ',1)
    tex.append(r'\portada{'+linea(entradilla.strip(),v)+'}')
    for i,sec in enumerate(resto.split('\n## ')):
        tit,s = sec.split('\n',1)
        tex.append(r'\frente{'+str(i+1)+'}{'+linea(tit,v)+'}')
        tex.append(cuerpo(s,v))
    tex.append(r'\indice')
    for p,(titulo,nombres) in enumerate(PARTES[v]):
        tex.append(r'\parte{'+ROM[p]+'}{'+linea(titulo,v)+'}')
        for k in nombres.split():
            tex.append(r'\entrada{'+str(cap(k))+'}{'+linea(CAPS[k][0],v,k,False)+'}')
    for p,(titulo,nombres) in enumerate(PARTES[v]):
        for k in nombres.split():
            h,s=CAPS[k]
            tex.append(r'\capitulo{'+str(cap(k))+'}{'+linea(h,v,k,False)+'}{'+ROM[p]+'}{'+linea(titulo,v)+'}')
            # Ajuste local de interlínea para que el cierre de cada argumento
            # conserve contexto suficiente en la última página del capítulo.
            factor = {5:1.048,10:1.085,27:1.04,28:1.06,34:1.065,
                      37:1.095,39:1.075,40:1.05,44:1.062,46:1.07,
                      47:1.075,48:1.10,52:1.13,67:1.061,68:1.16,
                      83:1.044,86:1.12,107:1.12,130:1.09,139:0.967,
                      155:0.958,156:0.956,161:1.054,165:1.12,166:1.063,168:1.075,
                      171:1.124,173:1.075,176:1.08,179:0.95,181:1.15,
                      209:1.15,214:1.082,216:1.074,223:0.95,
                      230:1.11,232:1.175}.get(cap(k),1.)
            tex.append(r'\linespread{'+str(factor)+r'}\selectfont')
            tex.append(cuerpo(s,v,k))
    etiquetas = sorted([(normalizar(x).lower(),cap(k),x,k) for k in fuentes(v) for x in CODS[k] if not x.isdigit()])
    tex.append(r'\rotulos')
    for _,num,x,k in etiquetas:
        tex.append(r'\consigna{'+idrot(k,x)+'}{'+x+'}{'+str(num)+'}')
    tex.append(r'\end{multicols}\end{document}')
    return '\n\n'.join(tex)+'\n'

def compilar_pdf(v,nombre):
    TMP.mkdir(exist_ok=True,parents=True)
    OUT.mkdir(exist_ok=True,parents=True)
    dibujo(v, OUT/('figura_'+LIBROS[v]+'.pdf'))
    orden=['pdflatex','-no-shell-escape','-file-line-error','-interaction=nonstopmode',
           '-halt-on-error','-output-directory='+str(TMP),nombre+'.tex']
    env = dict(os.environ,TEXMFVAR=str(TMP/'texmf-var'),TEXMFOUTPUT=str(TMP),max_print_line='140')
    for paso in range(3):
        r=subprocess.run(orden,cwd=OUT,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        if r.returncode:
            print(r.stdout.decode('utf8','replace')[-1350:])
            raise SystemExit(r.returncode)
        log=(TMP/(nombre+'.log')).read_text(errors='replace')
        if paso and 'Rerun' not in log and 'undefined references' not in log:
            break
    for s in log.splitlines():
        if any(p in s for p in ('Overfull','Missing character','Warning:', 'Output written on','ignored error')):
            print(s[:250])
    shutil.copyfile(TMP/(nombre+'.pdf'), OUT/(nombre+'.pdf'))

def dibujo(v,ruta):
    """Diagrama de geodésicas finitas. Tiempo horizontal, fila hacia arriba."""
    import random
    from reportlab.pdfgen.canvas import Canvas
    from reportlab.lib.colors import HexColor
    rng=random.Random(12415+v)
    ancho,alto=442,149
    c=Canvas(str(ruta),pagesize=(ancho,alto),invariant=1)
    c.setTitle('OSBD | Trayectorias en una ventana de filas')
    N=23
    T=29
    def pos(t,i):
        return (6+(ancho-12)*t/T,7+(alto-14)*i/(N-1))
    reloj=[]
    for i in range(N):
        t=rng.expovariate(1)
        while t<T:
            reloj.append((t,i))
            t+=rng.expovariate(1)
    h=([0]*N if v==0 else [0]+[-1000]*(N-1))
    tray=[[(0,i)] for i in range(N)]
    for t,i in sorted(reloj):
        if i>0 and h[i-1]>h[i]:
            h[i]=h[i-1]
            tray[i]=tray[i-1]+[(t,i-1),(t,i)]
        h[i]+=1
    c.setLineWidth(.32)
    c.setStrokeColor(HexColor('#BDD3DA'))
    for i in range(N):
        c.line(*pos(0,i),*pos(T,i))
    c.setFillColor(HexColor('#98B3BC'))
    for t,i in reloj:
        c.circle(*pos(t,i),.73,stroke=0,fill=1)
    c.setLineJoin(1)
    c.setLineCap(1)
    for i in reversed(range(1,N,3)):
        if h[i]<0: continue
        p=c.beginPath()
        p.moveTo(*pos(*tray[i][0]))
        for a,b in tray[i][1:]+[(T,i)]:
            p.lineTo(*pos(a,b))
        paleta = ['#09665F', '#214C74', '#664487', '#8B402B', '#255983', '#785225', '#17634F', '#764022', '#3C487A', '#0B6473', '#77423B']
        color=HexColor(paleta[v] if i!=13 else '#C25328')
        c.setLineWidth(1.6 if i==13 else 1.05)
        c.setStrokeColor(color)
        c.drawPath(p)
        c.setFillColor(color)
        c.circle(*pos(T,i),1.95,stroke=0,fill=1)
        c.circle(*pos(*tray[i][0]),1.95,stroke=0,fill=1)
    c.showPage()
    c.save()

def main():
    OUT.mkdir(exist_ok=True,parents=True)
    for v,key in enumerate(LIBROS):
        if any(z in sys.argv for z in LIBROS) and key not in sys.argv: continue
        nombre='manuscrito_'+key
        md=markdown(v)
        latex=tex(v)
        assert md.count('$$')==2*latex.count(r'\begin{equation*}')
        assert len(re.findall(r'\$[^$\n]+\$',latex))==(md.count('$')-md.count('$$')*2)//2
        assert (TAGS.findall(md)==re.findall(r'\\tag\{(?:\\rotulo\{[^}]+\}\{)?([^}]+)\}',latex))
        assert len(set(anotacion(k) for k in fuentes(v)))==len(fuentes(v))
        (BASE/(nombre+'.md')).write_text(md)
        (OUT/(nombre+'.tex')).write_text(latex)
        print(nombre,len(fuentes(v)),'capítulos',md.count('$$')//2,'fórmulas',len(TAGS.findall(md)),'rótulos')
        if '--pdf' in sys.argv:
            compilar_pdf(v,nombre)

if __name__=='__main__':
    main()
