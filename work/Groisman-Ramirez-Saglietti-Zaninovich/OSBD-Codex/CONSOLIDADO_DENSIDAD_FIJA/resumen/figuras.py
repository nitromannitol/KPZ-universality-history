"""Figuras originales del resumen, en puntos PDF. Requiere ReportLab y TeX Live."""
from pathlib import Path
from math import exp, sqrt, erfc, pi, atan2, cos, sin
import random
import json
import subprocess
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont

HERE=Path(__file__).resolve().parent
OUT=HERE/'figuras'
DATOS={}
W=451
INK='#152F43'
T='#006861'
D='#225686'
R='#A44720'
G='#4C6675'
M='#819EAA'
L='#C9DADD'
B='#EFF5F4'
P='#E2EFEC'
WHITE='#FFFFFF'
def begin(name,h):
    global C,H,NAME
    NAME=name
    H=h
    C=Canvas(str(OUT/(name+'.pdf')),pagesize=(W,H),pageCompression=1,invariant=1)
    C.setTitle('OSBD · '+name)
    C.setAuthor('OSBD · Densidad fija')
    C.setLineCap(1)
    C.setLineJoin(1)
def finish():
    C.showPage()
    C.save()
    subprocess.run(['pdftoppm','-scale-to-x','1290','-scale-to-y','-1','-singlefile','-png',
                    str(OUT/(NAME+'.pdf')),str(OUT/NAME)],check=True)
def label(x,y,s,size=9,ink=INK,bold=False,align='left'):
    fn='OSB' if bold else 'OSR'
    width=pdfmetrics.stringWidth(s,fn,size)
    x1=x-{'left':0,'right':1,'center':.5}[align]*width
    assert -1<x1 and x1+width<=W+1 and -1<y-size and y+size*.3<=H+1,(NAME,s,x1,width,y)
    C.setFont(fn,size)
    C.setFillColor(HexColor(ink))
    C.drawString(x1,H-y,s)
def line(points,ink=L,lw=.55,dash=None):
    C.setStrokeColor(HexColor(ink))
    C.setLineWidth(lw)
    if dash:C.setDash(dash)
    p=C.beginPath()
    p.moveTo(points[0][0],H-points[0][1])
    for x,y in points[1:]:
        p.lineTo(x,H-y)
    C.drawPath(p,stroke=1,fill=0)
    C.setDash()
def dot(x,y,r=1.6,ink=T):
    C.setFillColor(HexColor(ink))
    C.circle(x,H-y,r,fill=1,stroke=0)
def area(x,y,w,h,bg):
    C.setFillColor(HexColor(bg))
    C.rect(x,H-y-h,w,h,stroke=0,fill=1)
def arrow(x,y,u,v,ink=G,lw=.9,a=4):
    line([(x,y),(u,v)],ink,lw)
    ang=atan2(v-y,u-x)
    line([(u-a*cos(ang+t),v-a*sin(ang+t)) for t in [.47]]+[(u,v)]+
         [(u-a*cos(ang+t),v-a*sin(ang+t)) for t in [-.47]],ink,lw)
def ends(x,y,u,txt,ink=T):
    line([(x,y-3),(x,y+2),(u,y+2),(u,y-3)],ink,.9)
    label((x+u)/2,y+15,txt,9,ink,True,'center')

def red():
    """Relojes simulados. Recalcula cada ganador por programación dinámica y valida el cobro."""
    begin('trayectorias',255)
    rng=random.Random(1007)
    dur=39.5
    top=25
    marks=[]
    for i in range(top+1):
        t=rng.expovariate(1)
        while t<dur:
            marks.append((t,i)); t+=rng.expovariate(1)
    marks.sort()
    hist=[None]*(top+1)
    hist[0]=[]
    for t,i in marks:
        old=hist[i]
        left=hist[i-1] if i else None
        if left is not None and (old is None or len(left)>=len(old)):
            hist[i]=left+[(t,i)]
        elif old is not None:
            hist[i]=old+[(t,i)]
    X=lambda t:5+439*t/dur
    Y=lambda i:235-8.65*i
    for i in range(top+1):
        line([(X(0),Y(i)),(X(dur),Y(i))],L,.35)
    for t,i in marks:
        dot(X(t),Y(i),.88,'#8DA9B4')
    branches={}
    active_points={}
    # Segunda evaluación, ahora hacia atrás. Cada fila guarda el mejor premio restante
    # hasta un destino prefijado. El paso desde i-1 es opcional y permanecer en i cobra uno.
    def hacia_atras(destino):
        import math
        futuro=[-math.inf]*(top+1)
        futuro[destino]=0
        for _,j in reversed(marks):
            futuro[j]+=1
            if j>0:
                futuro[j-1]=max(futuro[j-1],futuro[j])
        return futuro[0]
    DATOS['portada']={'semilla_aleatoria':1007,'duración':dur,'marcas':len(marks),
         'premio_por_fila':[len(h) for h in hist], 'fila_destacada':17,
         'control':'Propagación de listas hacia delante y premios óptimos hacia atrás.'}
    assert len(hist[17])==73
    for k in range(top+1):
        assert hist[k] is not None
        # La fila numera la posición tras el cobro. Se conserva cada tramo horizontal.
        pi=0; prev=0
        for t,i in hist[k]:
            assert i-pi in (0,1) and prev<t
            branches[(prev,pi,t,i)]=branches.get((prev,pi,t,i),0)+1
            prev=t; pi=i
        branches[(prev,k,dur,k)]=1
        assert len(hist[k])==hacia_atras(k) and pi==k
        # Reconstruir el cobro de todas las marcas, incluidas las de permanencia.
        elegido=set(hist[k])
        fila=0
        for t,i in marks:
            if i==fila:assert (t,i) in elegido
            if (t,i) in elegido:
                assert i in (fila,fila+1)
                fila=i
        assert fila==k
    def draw(seg,ink,lw):
        t0,i,t1,j=seg
        line([(X(t0),Y(i)),(X(t1),Y(i)),(X(t1),Y(j))],ink,lw)
        if t1<dur: active_points[(t1,j)]=(ink,lw)
    for seg,count in sorted(branches.items(),key=lambda p:p[1]):
        draw(seg, '#478B89' if count==1 else T, .87 if count==1 else 1.65)
    k=17
    prev=pi=0
    for t,i in hist[k]+[(dur,k)]:
        draw((prev,pi,t,i),R,2.05)
        pi=i; prev=t
    for (t,i),(col,lw) in active_points.items():dot(X(t),Y(i),1.15+lw*.27,col)
    dot(X(0),Y(0),3,R);dot(X(dur),Y(k),3,R)
    label(4,251,'semilla',8.8,R,True)
    arrow(377,248,440,248,M,.8)
    label(367,251,'tiempo',8.8,G,True,'right')
    label(4,12,'26 destinos',9.1,T,True)
    label(444,12,'Fila 17  /  '+str(len(hist[k]))+' cobros',9.1,R,True,'right')
    finish()

def reglas():
    begin('actualizacion',105)
    for ix,(title,pre,post,labels) in enumerate([
        ('Antes de la marca',4,2,['4','2']),('Después de la marca',4,5,['4','5'])]):
        x0=ix*238
        label(x0+1,11,title,10.4,T,True)
        for j,(h,col) in enumerate([(pre,D),(post,R)]):
            y=85
            x=x0+18+52*j
            for t in range(h): area(x,y-11*(t+1),42,10,col if not ix or t<2 or j==0 else '#CF7842')
            label(x+21,100,'i − 1' if j==0 else 'i',10,G,True,'center')
            label(x+21,85-h*11-4,labels[j],9.7,col,True,'center')
        line([(x0+4,85),(x0+126,85)],INK,.8)
        label(x0+136,49,'Gradiente',9.5,G,False)
        label(x0+136,66,'+2' if ix==0 else '−1',13,INK,True)
    arrow(207,55,233,55,T,1.15)
    finish()

def parabola():
    begin('centrado',130)
    x=lambda z:25+(z+2)*64
    y=lambda z:23+z*z*20
    for z in [-2,-1,0,1,2]:
        line([(x(z),23),(x(z),103)],L,.5,[1.7,2])
        label(x(z),119,str(z).replace('-','−'),8.9,G,False,'center')
    line([(16,23),(291,23)],D,1.3)
    line([(x(i/100),y(i/100)) for i in range(-200,201)],T,1.9)
    dot(x(0),23,2.6,T)
    z=1.5
    arrow(x(z),25,x(z),y(z)-1,R,1.2,4)
    dot(x(z),y(z),2.5,R)
    label(x(z)+7,48,'2,25',9,R,True)
    label(151,12,'tangente',9.3,D,True,'center')
    label(152,84,'pérdida parabólica',9.5,T,True,'center')
    label(306,29,'En unidades KPZ',10.2,INK,True)
    label(306,49,'A distancia transversal',9.6,G)
    label(306,63,'1,5 de la característica,',9.6,G)
    label(306,77,'el centrado lineal deja',9.6,G)
    label(306,91,'una corrección de −2,25',9.6,G)
    label(306,105,'en la altura límite.',9.6,G)
    finish()

def grafo():
    begin('dependencias',192)
    # Las aristas sólo muestran las dependencias entre hitos, omitiendo los insumos locales.
    def node(x,y,w,h,tag,title,color,caption=''):
        area(x,y,w,h,B)
        area(x,y,2.6,h,color)
        label(x+11,y+14,tag,8.3,color,True)
        label(x+11,y+29,title,10,INK,True)
        if caption: label(x+11,y+43,caption,8.8,G)
    node(0,1,204,53,'III  /  53–85','Forma estricta y escalas propias',T,'El radio se calibra con la velocidad.')
    node(241,1,210,53,'III  /  86–100','Factorización del contacto',T,'III.101 · Perfil browniano ordinario.')
    arrow(208,28,236,28)
    node(241,76,210,39,'III  /  102   ·   J59–J64','Curvatura positiva y acotada',R)
    arrow(346,58,346,72)
    node(0,76,204,39,'III  /  103   ·   I  /  19–23','Escalas normalizadas del modelo',D)
    arrow(237,95,209,95)
    node(0,139,204,51,'I  /  23   ·   IV  /  109–113','Coeficiente de las presiones',R,'Q22 y Q23 no requieren GUE.')
    node(241,139,210,51,'Q59B   ·   LU1–LU7   ·   A08–A09','Paisaje y ley de la semilla',D,'Con y sin suponer la curvatura.')
    arrow(102,119,102,135)
    line([(187,119),(187,127),(345,127)],G,.9)
    arrow(345,127,345,135)
    finish()

def aristas():
    begin('arista',130)
    x0=171
    area(x0-6,13,12,101,P)
    line([(x0,13),(x0,115)],G,.6,[2,2])
    label(x0,9,'corte',9,G,True,'center')
    for y in (35,92):
        line([(11,y),(441,y)],L,.5)
    red=[(10,93),(72,93),(72,81),(113,81),(113,75),(171,75),
         (224,75),(224,66),(275,66),(275,56),(326,56),(326,44),(441,44)]
    green=[(10,67),(47,67),(47,59),(95,59),(95,51),(171,51),
           (215,51),(215,43),(240,43),(240,35),(310,35),(310,23),(441,23)]
    for seg,cc in [(red,R),(green,T)]:
        line(seg,cc,1.75)
        for a,b in zip(seg[1:],seg[2:]):
            if a[1]!=b[1]: dot(*b,2,cc)
    for yy,bb,cc in [(75,'i',R),(51,'i + 1',T)]:
        dot(x0,yy,3.1,cc)
        label(x0+8,yy-5,bb,9.2,cc,True)
    label(440,16,'destino n',9,T,True,'right')
    label(440,58,'destino 0',9,R,True,'right')
    ends(11,106,158,'pasado de las alturas',G)
    ends(184,106,440,'relojes futuros que fijan los premios',G)
    finish()

def barreras():
    begin('franjas',106)
    x0=2; x1=449; w=(x1-x0)/8
    for i in range(8):
        color=D if i<3 else R if i==3 else T
        area(x0+i*w+1,25,w-2,44,('#DFEBF4' if i<3 else '#F8EBE1' if i==3 else P))
        area(x0+i*w+1,25,w-2,2,color)
    p=[(3,58),(27,54),(35,59),(46,50),(88,57),(123,48),(141,51),(169,47),(193,52),
       (208,38),(226,40),(245,44),(268,38),(277,40),(322,33),(355,43),(363,39),(381,50),
       (395,46),(409,47),(425,50),(447,48)]
    line(p,INK,1.3)
    for x,y in [(169,47),(226,40)]:dot(x,y,2.5,R)
    label(x0+1,14,'Campo candidato',9.5,D,True)
    label(x0+3.5*w,14,'cambio',9.5,R,True,'center')
    label(x1,14,'Campo de referencia',9.5,T,True,'right')
    ends(x0+3*w+2,76,x0+4*w-2,'δ',R)
    label(x0+1,90,'0',9,INK,True)
    label(x1-1,90,'1',9,INK,True,'right')
    arrow(5,101,446,101,M,.8)
    finish()

def brecha():
    begin('esperas',105)
    x1,x0,x2=49,186,401
    line([(7,46),(444,46)],M,.85)
    for x in [17,23,34,x1,x2,411,428,437]:
        dot(x,46,2.65,T)
    for x in [x1,x2]:line([(x,25),(x,70)],T,.9)
    line([(x0,12),(x0,80)],R,1.4)
    dot(x0,46,3.25,R)
    label(x0+6,15,'origen ordinario',9.4,R,True)
    label(x1,18,'izquierda',8.6,T,True,'center')
    label(x2,18,'derecha',8.6,T,True,'center')
    arrow(x0-4,33,x1+4,33,D,1.15)
    arrow(x0+4,33,x2-4,33,D,1.15)
    label((x0+x1)/2,28,'U',9.6,D,True,'center')
    label((x0+x2)/2,28,'1 − U',9.6,D,True,'center')
    ends(x1+2,60,x0-2,'espera futura',T)
    ends(x0+2,60,x2-2,'espera pasada',T)
    label(225,99,'Las flechas miden las dos fracciones de una única brecha.',9.5,G,False,'center')
    finish()

def ocupacion():
    begin('ocupacion',136)
    # Curva teórica de 1-S0(l²). S0(l²)=2[(1+l²)Phi(-l)-l phi(l)].
    val=lambda a:1-(1+a*a)*erfc(a/sqrt(2))+sqrt(2/pi)*a*exp(-a*a/2)
    # Control independiente de la fórmula por la integral de (1-l²/z²) para z>l,
    # contra la ley de |Z|. Se trunca a 12 y se usa Simpson.
    def integral(a,steps=8192):
        h=(12-a)/steps
        total=0.
        for i in range(steps+1):
            z=a+i*h
            w=1 if i in (0,steps) else 4 if i%2 else 2
            total+=w*(1-a*a/z**2)*exp(-z*z/2)
        return 1-total*sqrt(2/pi)*h/3
    datos=[{'l':a,'analítica':val(a),'integral':integral(a)} for a in [.5,1,1.5]]
    assert all(abs(d['analítica']-d['integral'])<1e-9 for d in datos)
    assert all(0<=val(i/100)<val((i+1)/100)<=1 for i in range(200))
    assert abs(val(1e-6)*1e6-sqrt(8/pi))<2e-6
    DATOS['presencia']={'valores':datos,'derivada_en_cero':sqrt(8/pi),
          'control':'Integral de la cola de UZ² sobre |Z| entre l y 12. Simpson con 8192 subintervalos.'}
    x=lambda a:24+125*a
    y=lambda f:108-92*f
    for z in [0,.5,1]:
        line([(x(0),y(z)),(x(2),y(z))],L,.55)
        label(17,y(z)+3,str(z).replace('.',','),8.6,G,False,'right')
    for a in [0,.5,1,1.5,2]:
        label(x(a),124,str(a).replace('.',','),8.4,G,False,'center')
        if a>0: line([(x(a),108),(x(a),16)],L,.4,[2,2])
    line([(x(0),y(0)),(x(sqrt(pi/8)),y(1))],R,1.05,[4,3])
    line([(x(i/100),y(val(i/100))) for i in range(201)],T,1.95)
    for a in [.5,1,1.5]:
        dot(x(a),y(val(a)),2.3,T)
    label(299,20,'Probabilidad de presencia',10,INK,True)
    line([(299,39),(316,39)],T,1.9)
    label(323,42,'límite',9.2,T,True)
    line([(299,55),(316,55)],R,1.1,[3,2])
    label(323,58,'tangente en cero',9.2,R,True)
    label(299,80,'Valores del límite',9,G,True)
    for j,a in enumerate([.5,1,1.5]):
        label(299,95+j*14,'l = '+str(a).replace('.',','),9,G)
        label(407,95+j*14,('{:.1f} %'.format(100*val(a))).replace('.',','),9,D,True,'right')
    label(285,125,'l',9,INK,True)
    finish()

def unidad():
    begin('unidad',109)
    def cell(x,y,bottom,top):
        for j in range(bottom): area(x+1,y-j*6-5,24,4.5,D)
        for j in range(top): area(x+1,y-(j+bottom)*6-5,24,4.5,T)
    for z,left in enumerate([4,246]):
        label(left,11,'Dos gradientes ordenados' if not z else 'Fondo con una unidad adicional',10,INK,True)
        for k,(lo,hi) in enumerate(zip([3,2,4,1,2,4,3],[5,3,4,5,4,4,4])):
            x=left+27*k; y=67
            if not z:cell(x,y,lo,hi-lo)
            else:cell(x,y,hi if k<3 else lo if k>3 else 2,0)
            if k==3:
                area(x+1,y-17,24,4.5,R)
                label(x+13,82,'0',9,R,True,'center')
        line([(left,68),(left+27*7,68)],G,.6)
        label(left,98,'perfiles bajo y alto' if not z else 'alto a la izquierda, bajo a la derecha',8.7,G)
    arrow(204,48,235,48,T,1.1)
    finish()

def choque():
    begin('choque',134)
    # Esquema espacio-tiempo, con coordenada horizontal en el marco móvil.
    x0=216
    line([(31,107),(421,107)],M,.75)
    arrow(40,107,40,13,G,.85)
    line([(x0,107),(x0,15)],M,.65,[2,2])
    for x,cc,lbl in [(91,T,'pendiente mayor'),(352,D,'pendiente menor')]:
        line([(x,107),(x0,21)],cc,1.95)
        dot(x,107,3,cc)
        label(x,124,lbl,9.4,cc,True,'center')
    line([(216,107),(213,94),(220,84),(217,78),(214,69),(218,58),(217,50),(213,39),(218,26),(216,21)],R,1.65)
    dot(x0,21,3.3,R)
    label(x0+10,21,'choque',9.5,R,True)
    label(25,14,'tiempo',8.4,G,True,'center')
    label(424,100,'posición relativa',8.5,G,True,'right')
    label(118,55,'c +',9,T,True)
    label(299,55,'c −',9,D,True)
    finish()

def principal():
    OUT.mkdir(exist_ok=True)
    for font,filename in [('OSR','OpenSans-Regular.ttf'),('OSB','OpenSans-Bold.ttf')]:
        path=subprocess.check_output(['kpsewhich',filename],text=True).strip()
        pdfmetrics.registerFont(TTFont(font,path))
    for fn in (red,reglas,parabola,grafo,aristas,barreras,brecha,ocupacion,unidad,choque):
        fn()
    (HERE/'controles').mkdir(exist_ok=True)
    (HERE/'controles/datos_figuras.json').write_text(json.dumps(DATOS,ensure_ascii=False,indent=2)+'\n',encoding='utf-8')
if __name__=='__main__':principal()
