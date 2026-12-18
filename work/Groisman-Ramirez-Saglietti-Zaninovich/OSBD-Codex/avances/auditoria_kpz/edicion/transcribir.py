"""Una lectura de los originales para Markdown, LaTeX y la correspondencia del PDF."""
from __future__ import annotations
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path
import hashlib
import json
import random
import math
import re
import unicodedata

BASE = Path(__file__).resolve().parent
AK = BASE.parent
TITULO = 'Universalidad KPZ de OSBD a densidad fija'
PARTE = {'I': ('Forma y equilibrio', 'verde'), 'II': ('Compacidad e identificación', 'azul')}
TAG = re.compile(r'\\tag\s*\{([^{}]+)\}')
ROTULO = re.compile(r'\(([A-ZÁÉÍÓÚÑ][\w-]*)\)')
ENLACE = re.compile(r'\[([^\]\n]+)\]\((https?://[^\s)]+)\)')
MATH = re.compile(r'\$([^$\n]+)\$')
MARCADOR = re.compile(r'\[([^\]\n]+)\]\((https?://[^\s)]+)\)|\$([^$\n]+)\$|\*\*(.+?)\*\*|\*([^*]+)\*|\x60([^\x60]+)\x60|\(([A-ZÁÉÍÓÚÑ][\w-]*)\)')
# Para remisiones con varios destinos, los textos citados se comprueban por archivo.
# La clave es el archivo que remite y el valor el que contiene la fórmula.
HOMONIMOS = {
    ('07_encaje.md', 'Costo'): '03_equilibrio.md',
    ('14_testigos.md', 'Separación'): '12_secantes.md',
}
# Estas referencias sólo pueden quedar pendientes en una selección incompleta.
PENDIENTES = {'CU', 'IB'}
# Se aplican sólo al título impreso y sólo si coincide la línea completa.
TITULOS = {
    'Concavidad estricta y módulo de la velocidad': 'Concavidad estricta',
    'Equilibrio visto desde rectas de duración finita': 'Equilibrio visto desde',
    'El primer antepasado común y la respuesta a una marca': 'El primer antepasado común',
    'De la actividad en dos épocas al olvido de una entrada': 'De la actividad en dos épocas',
    'Del equilibrio a la compacidad del campo': 'Del equilibrio',
    'Identificación por la transición de equilibrio': 'Identificación por la',
    'Masa de aristas estrictas a tiempos arbitrarios': 'Masa de aristas estrictas',
    'Unidades de altura y distancia sin curvatura supuesta': 'Unidades de altura y distancia',
    'Gradientes y corrientes con cola de Bernstein': 'Gradientes y corrientes',
}
ESC = {
    '#':r'\#','&':r'\&','_':r'\_','%':r'\%','§':r'\S{}','~':r'\textasciitilde{}',
    '{':r'\{','}':r'\}','\\':r'\textbackslash{}','·':r'\textperiodcentered{}',
    '«':r'\guillemotleft{}','»':r'\guillemotright{}','^':r'\textasciicircum{}',
    '<':r'\textless{}','>':r'\textgreater{}'
}

def exigir(ok, mensaje):
    if not ok:
        raise ValueError(mensaje)

def sha(b):
    return hashlib.sha256(b).hexdigest()

def esc(s):
    return ''.join(ESC.get(c,c) for c in s)

def cmd(nombre, *args):
    return '\\'+nombre+''.join('{'+str(x)+'}' for x in args)

def clave(s):
    return ''.join(ch for ch in unicodedata.normalize('NFD', s.casefold()) if not unicodedata.combining(ch))

def ancla(s):
    return '<a id="'+s+'"></a>'

def titulo_plano(s):
    # Se usa únicamente para los marcadores PDF. El encabezado impreso conserva la fórmula.
    s=ENLACE.sub(r'\1',s)
    return re.sub(r'\\([a-zA-Z]+)', r'\1', re.sub(r'[$*{}\\^_\x60]', '',s))

def arbol():
    """Caminos óptimos del modelo desde (0,0). En empates se conserva la fila."""
    gen = random.Random(124813)
    T=31.0
    m=13
    sucesos=[]
    for i in range(m):
        t=gen.expovariate(1)
        while t<T:
            sucesos.append((t,i))
            t+=gen.expovariate(1)
    h=[0]+[float('-inf')]*(m-1)
    caminos=[[(0.0,0)]]+[[] for _ in range(m-1)]
    for t,i in sorted(sucesos):
        if i and h[i-1]>h[i]:
            h[i]=h[i-1]
            caminos[i]=caminos[i-1]+[(t,i-1),(t,i)]
        h[i]+=1
    exigir(all(caminos),'La muestra no alcanza todas las filas.')
    out=[r'\begin{tikzpicture}[x=5.12mm,y=4.7mm,line cap=round,line join=round]']
    for i in range(m):
        out.append(r'\draw[fino!68,line width=.32pt] (0,%d) -- (31,%d);'%(i,i))
    for i in reversed(range(m)):
        trazo=' -- '.join(f'({x:.6f},{y})' for x,y in caminos[i]+[(T,i)])
        out.append(r'\draw['+('verde' if i<8 else 'azul')+r',line width=1.35pt] '+trazo+';')
    for x,y in sorted(sucesos):
        out.append(r'\fill[cobre] '+f'({x:.6f},{y}) circle[radius=1.09pt];')
    out.extend([r'\fill[tinta] (0,0) circle[radius=2.7pt];',r'\end{tikzpicture}'])
    return '\n'.join(out)

@dataclass
class Pieza:
    origen: str
    linea: int
    tipo: str
    texto: str
    capitulo: int
    parte: str
    destino: str=''
    numero: str=''
    nombre: str=''

def analizar(archivos):
    datos=[]
    cap=None
    vistos=Counter()
    for archivo, s in archivos.items():
        vistos[archivo[:2]]+=1
        prefijo=archivo[:2]+('' if vistos[archivo[:2]]==1 else f'x{vistos[archivo[:2]]}')
        bloque=None
        ordinal=0
        for ln, line in enumerate(s.splitlines(),1):
            if line.strip()=='$$':
                if bloque is None:
                    bloque=[]
                    ini=ln
                    continue
                texto='\n'.join(bloque)
                nombres=TAG.findall(texto)
                exigir(len(nombres)<=1 and texto.strip(), f'Fórmula vacía o varias etiquetas en {archivo}:{ini}')
                exigir(texto.count(r'\tag')==len(nombres),f'Etiqueta no reconocida en {archivo}:{ini}')
                eq+=1
                ordinal+=1
                datos.append(Pieza(archivo,ini,'formula',texto,cap,parte,
                                   f'eq-{prefijo}-{ordinal:02}',f'{cap}.{eq}',nombres[0] if nombres else ''))
                bloque=None
                continue
            if bloque is not None:
                exigir('$' not in line,f'Anidación de $ en {archivo}:{ln}')
                bloque.append(line)
                continue
            if not line.strip():
                continue
            exigir('$$' not in line and '$' not in MATH.sub('',line), f'Delimitadores de fórmula en {archivo}:{ln}')
            m=re.fullmatch(r'(#{1,3})\s+(.+)',line)
            if m:
                nivel,titulo=len(m[1]),m[2]
                if nivel==1:
                    exigir(ln==1, f'Hay más de un capítulo en {archivo}. Separarlos en archivos.')
                    cap=0 if archivo.startswith('00_') else (cap or 0)+1
                    parte='I' if int(archivo[:2])<60 else 'II'
                    sec=eq=0
                    datos.append(Pieza(archivo,ln,'capitulo',titulo,cap,parte,'cap-'+prefijo,str(cap)))
                else:
                    exigir(cap is not None,f'Falta un capítulo inicial antes de {archivo}:{ln}')
                    if nivel==2:
                        sec+=1
                        sub=0
                        numero=f'{cap}.{sec}'
                    else:
                        exigir(sec,f'Falta una sección antes de {archivo}:{ln}')
                        sub+=1
                        numero=f'{cap}.{sec}.{sub}'
                    destino='sec-'+prefijo+'-'+str(ln)
                    datos.append(Pieza(archivo,ln,'seccion' if nivel==2 else 'subseccion',titulo,cap,parte,destino,numero))
            else:
                exigir(cap is not None and not line.startswith(('#','|','>','~~~','    ')),
                       f'Bloque no reconocido en {archivo}:{ln}.')
                datos.append(Pieza(archivo,ln,'texto',line,cap,parte))
        exigir(bloque is None,f'Fórmula sin cerrar en {archivo}.')
    return datos

class Edicion:
    def __init__(self, archivos, corte):
        self.archivos=archivos
        self.corte=corte
        self.datos=analizar(archivos)
        self.caps=[p for p in self.datos if p.tipo=='capitulo']
        self.formulas=[p for p in self.datos if p.tipo=='formula']
        self.nombres=defaultdict(list)
        for p in self.formulas:
            if p.nombre:
                self.nombres[p.nombre].append(p)
        self.indice=sorted([p for p in self.formulas if p.nombre],key=lambda p: (clave(p.nombre),p.origen,p.linea))
        self.enlaces=[]
        self.externos=[]
        self.pendientes=[]
        self.marcadores=[]
        self.saltos=json.loads((BASE/'saltos.json').read_text(encoding='utf-8'))
        self.aplicados=set()
        self.md,self.tex=self.generar()

    def resolver(self,p,nombre):
        opciones=self.nombres.get(nombre,[])
        if not opciones:
            exigir(nombre in PENDIENTES,f'Nombre sin definición en {p.origen}:{p.linea} ({nombre}).')
            self.pendientes.append((p.origen,p.linea,nombre))
            return None
        if len(opciones)==1:
            return opciones[0]
        objetivo=HOMONIMOS.get((p.origen,nombre),p.origen)
        opciones=[f for f in opciones if f.origen==objetivo]
        exigir(len(opciones)==1, f'Remisión ambigua en {p.origen}:{p.linea} ({nombre}). Revisar HOMONIMOS.')
        return opciones[0]

    def convertir(self,p,texto,referencias=True):
        md=[]
        tex=[]
        k=0
        for m in MARCADOR.finditer(texto):
            prefijo=texto[k:m.start()]
            md.append(prefijo)
            tex.append(esc(prefijo))
            k=m.end()
            enlace,url,math,negrita,cursiva,codigo,nombre=m.groups()
            raw=m[0]
            if url:
                self.externos.append((p.origen,p.linea,url))
                _,t=self.convertir(p,enlace,False)
                md.append(raw)
                tex.append(cmd('href',url,t))
            elif math is not None:
                md.append(raw)
                tex.append(raw)
            elif negrita is not None or cursiva is not None:
                marca='**' if negrita else '*'
                u,t=self.convertir(p,negrita or cursiva,referencias)
                md.append(marca+u+marca)
                tex.append(cmd('textbf' if negrita else 'emph',t))
            elif codigo is not None:
                md.append(raw)
                tex.append(cmd('texttt',esc(codigo)))
            else:
                f=self.resolver(p,nombre) if referencias else None
                if f:
                    self.enlaces.append((p.origen,p.linea,nombre,f.destino))
                    md.append('['+raw+'](#'+f.destino+')')
                    tex.append(cmd('hyperlink',f.destino,r'\mbox{'+esc(raw)+'}'))
                else:
                    md.append(raw)
                    tex.append(esc(raw))
        md.append(texto[k:])
        tex.append(esc(texto[k:]))
        return ''.join(md),''.join(tex)

    def formula(self,p):
        s=TAG.sub('',p.texto).strip()
        # Cada modificación de composición sólo puede insertar saltos y alineaciones.
        digest=sha(s.encode())
        if digest not in self.saltos:
            return s
        self.aplicados.add(digest)
        regla=self.saltos[digest]
        nuevo=regla['tex']
        limpiar=lambda t:re.sub(r'\\(?:begin|end)\{(?:aligned|gathered)\}|\\\\|&|\\(?:qquad|quad)\b|\s+','',t)
        exigir(limpiar(nuevo)==limpiar(s),f'El ajuste de {p.destino} modifica la fórmula.')
        return nuevo

    def generar(self):
        md=[]
        tex=[]
        def marcador(anc,titulo):
            self.marcadores.append((anc,titulo_plano(titulo)))
        def frente(anc,corto,titulo):
            marcador(anc,titulo)
            tex.append(cmd('frente',anc,corto,titulo))
            md.extend((ancla(anc),'## '+titulo))
        partes=list(dict.fromkeys(p.parte for p in self.caps))
        nombres={i:f'{i}. {PARTE[i][0]}' for i in partes}
        pie=[('indice','Contenido')]+[('parte-'+i,PARTE[i][0]) for i in partes]+[('rotulos','Fórmulas por nombre')]
        fecha=self.corte['fecha']
        yyyy,mm,dd=map(int,fecha.split('-'))
        mes='enero febrero marzo abril mayo junio julio agosto septiembre octubre noviembre diciembre'.split()[mm-1]
        fecha=f'{dd} de {mes} de {yyyy}'
        aviso=self.corte['aviso']
        marcador('inicio','OSBD a densidad fija')
        md.extend((ancla('inicio'),'# '+TITULO, '**Manuscrito de investigación · Revisión interna por IA**',aviso,
                   'Corte del '+fecha+' · [Contenido](#indice) · [Fórmulas por nombre](#rotulos)'))
        tex.extend(((BASE/'estilo.tex').read_text(encoding='utf-8').rstrip(),
                    r'\newcommand{\hipervinculos}{'+r'\quad '.join(cmd('hyperlink',a,b) for a,b in pie)+'}',
                    r'\begin{document}',cmd('portada',fecha,esc(aviso),arbol())))
        frente('indice','Contenido','Contenido')
        # Evitar una página aislada para la entrada del índice de fórmulas.
        if 30 <= len(self.caps) <= 33:
            tex.append(r'\renewcommand{\espacioentrada}{1.4pt}')
        for i in partes:
            if i=='II':
                tex.append(r'\Needspace{13\baselineskip}')
            md.append('### ['+nombres[i]+'](#parte-'+i+')')
            tex.append(cmd('grupo','parte-'+i,PARTE[i][1],nombres[i]))
            filas=[]
            for p in self.caps:
                if p.parte!=i:
                    continue
                filas.append('- ['+p.numero+'. '+p.texto+'](#'+p.destino+')')
                _,titulo=self.convertir(p,p.texto,False)
                tex.append(cmd('entrada',p.destino,p.numero,titulo))
            md.append('\n'.join(filas))
        md.append('[Índice de fórmulas](#rotulos)')
        tex.extend((r'\grupo{rotulos}{verde}{Consulta}',
                    r'\entrada{rotulos}{}{Fórmulas por nombre}'))
        explicacion=('Cada capítulo y cada fórmula tienen un número correlativo en esta edición. '
                     'Los nombres en verde llevan a la fórmula citada. La cabecera vuelve al comienzo del capítulo.')
        tex.append(r'\vfill{\sffamily\color{gris}\fontsize{10.7}{13.6}\selectfont\raggedright '+explicacion+r'\par}')
        # Conservar juntos los apartados y finales partidos en pocas líneas.
        # La coincidencia es literal y no depende del número de página.
        cierres={
            '04_listas.md':(('Traslación de una entrada de prueba','Oscilación en tramos'),38),
            '09_intercambio.md':('Queda un hueco de duración',32),
            '10_ruido.md':('Dos entradas y una fila distante',34),
            '17_contactos.md':('Regreso a la ley ordinaria para otros pesos',31),
            '20_inmovilidad.md':(('Traslaciones repetidas','Exceso pequeño a todas las duraciones',
                                  'Precio prohibitivo de una conexión lateral'),44),
            '26_cuatro.md':(('Una malla interior común','Interpolación y momentos',
                             'Geometría de los límites'),42),
            '30_maximos.md':('Integración en las posiciones de los centros',45),
            '31_positivos.md':('Los inicios exteriores',40),
            '34_palabra.md':('Escala temporal y espacial',36),
            '35_franja.md':('Casi empate con testigo interior',36),
            '41_coronas.md':('Déficit y localización de los datos',36),
            '60_compacidad.md':('Para la igualdad fijemos un compacto',36),
            '72_unicidad.md':('Las porciones recorridas con pendiente positiva',33),
            '76_conclusion.md':('Semilla y centrado exacto',38),
        }
        parte=None
        ultimo=''
        lista=False
        for p in self.datos:
            cierre=cierres.get(p.origen)
            if cierre and p.texto.startswith(cierre[0]):
                tex.append(cmd('Needspace',str(cierre[1])+r'\baselineskip'))
            if p.origen!=ultimo:
                md.append('<!-- prueba/'+p.origen+' -->')
                tex.append('% prueba/'+p.origen)
                ultimo=p.origen
            if p.tipo=='capitulo' and p.parte!=parte:
                parte=p.parte
                ident='parte-'+parte
                md.extend((ancla(ident),'## '+nombres[parte]))
                marcador(ident,nombres[parte])
                tex.append(cmd('parte',ident,PARTE[parte][1],nombres[parte]))
            if p.destino:
                md.append(ancla(p.destino))
            seguida=lista
            lista=False
            if p.tipo=='formula':
                rotulo=p.numero+(' · '+p.nombre if p.nombre else '')
                md.append('$$\n'+TAG.sub('',p.texto).rstrip()+'\n'+cmd('tag',rotulo)+'\n$$')
                tex.append(cmd('ecuacion',p.destino,p.numero,esc(p.nombre),'\n'+self.formula(p)+'\n'))
                continue
            if p.tipo=='texto':
                inicio=re.match(r'^(?:([-*])|(\d+)\.)\s+',p.texto)
                lista=bool(inicio)
                prefijo=(r'\vineta ' if inicio[1] else cmd('numeral',inicio[2])) if lista else ''
                cuerpo=p.texto[inicio.end():] if lista else p.texto
                u,t=self.convertir(p,cuerpo)
                restaurado=re.sub(r'\[(\([^\]]+\))\]\(#eq-[^)]+\)',r'\1',u)
                exigir(restaurado==cuerpo,f'El texto Markdown diverge de {p.origen}:{p.linea}.')
                if lista and seguida:
                    md[-1]+='\n'+inicio[0]+u
                else:
                    md.append((inicio[0] if lista else '')+u)
                # Evitar una conjunción o preposición sola antes de una fórmula.
                t=re.sub(r' (y|e|o|por)$',r'~\1',t)
                tex.append(prefijo+t+r'\par')
                continue
            u,t=self.convertir(p,p.texto,False)
            nombre=p.numero+'. '+titulo_plano(p.texto)
            marcador(p.destino,nombre)
            if p.tipo=='capitulo':
                md.append('### '+p.numero+'. '+u)
                if t in TITULOS:
                    t=TITULOS[t]+r'\\'+t[len(TITULOS[t]):].lstrip()
                i=self.caps.index(p)
                atras=cmd('hyperlink',self.caps[i-1].destino,'Anterior') if i else cmd('hyperlink','indice','Contenido')
                adelante=cmd('hyperlink',self.caps[i+1].destino,'Siguiente') if i+1<len(self.caps) else cmd('hyperlink','rotulos','Fórmulas')
                tex.append(cmd('capitulo',p.destino,'Capítulo '+p.numero,p.numero,esc(nombre),t,atras+r'\enspace/\enspace '+adelante))
            else:
                md.append(('#### ' if p.tipo=='seccion' else '##### ')+p.numero+'. '+u)
                tex.append(cmd(p.tipo,p.destino,p.numero,t,esc(nombre)))
        frente('rotulos','Fórmulas','Fórmulas por nombre')
        tex.append(r'{\sffamily\fontsize{10.9}{13.4}\selectfont\color{gris}Nombre de la fórmula\enspace/\enspace número en el capítulo\enspace/\enspace página\par}')
        entradas=[]
        paginas=max(1,math.ceil(len(self.indice)/126))
        for j in range(paginas):
            if j:
                tex.append(r'\clearpage\titular{Fórmulas por nombre}\vspace{2mm}')
                tex.append(r'{\sffamily\fontsize{10.9}{13.4}\selectfont\color{gris}Nombre de la fórmula\enspace/\enspace número en el capítulo\enspace/\enspace página\par}')
            tex.append(r'\iniciarrotulos')
            for p in self.indice[len(self.indice)*j//paginas:len(self.indice)*(j+1)//paginas]:
                entradas.append('- ['+p.nombre+' · '+p.numero+'](#'+p.destino+')')
                tex.append(cmd('consigna',p.destino,esc(p.nombre),p.numero))
            tex.append(r'\end{multicols}')
        md.append('\n'.join(entradas))
        tex.append(r'\end{document}')
        s='\n\n'.join(md)+'\n'
        t='\n'.join(tex)+'\n'
        ids=re.findall(r'<a id="([^"]+)"></a>',s)
        exigir(len(ids)==len(set(ids)),'Destinos Markdown duplicados.')
        exigir(not (set(re.findall(r'\]\(#([^)]+)\)',s))-set(ids)),'Enlace Markdown sin destino.')
        cuerpos=re.findall(r'(?m)^\$\$\n(.*?)\n\$\$$',s,flags=re.S)
        exigir([TAG.sub('',p.texto).rstrip() for p in self.formulas]==[TAG.sub('',q).rstrip() for q in cuerpos],
               'Cambio en una fórmula de Markdown.')
        exigir([p.numero+(' · '+p.nombre if p.nombre else '') for p in self.formulas]==TAG.findall(s),'Falta un número o rótulo en Markdown.')
        exigir(Counter(dest for _,_,_,dest in self.enlaces)==Counter(re.findall(r'\\hyperlink\{(eq-[^}]+)\}',t)),
               'Falta una remisión a fórmula en TeX.')
        exigir(Counter(u for _,_,u in self.externos)==Counter(url for a in self.archivos.values() for _,url in ENLACE.findall(a)),'Citas perdidas.')
        return s,t
