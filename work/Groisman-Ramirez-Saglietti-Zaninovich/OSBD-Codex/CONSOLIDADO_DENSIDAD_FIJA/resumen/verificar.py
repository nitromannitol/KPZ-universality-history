"""Control del PDF y sus correspondencias. El examen matemático se documenta por separado."""
from __future__ import annotations
from pathlib import Path
import hashlib
import json
import re
import subprocess
import pdfplumber
import pypdf
from PIL import Image, ImageChops
from pypdf import PdfReader
import corte
import csv

BASE=Path(__file__).resolve().parent
ROOT=BASE.parents[1]
OB=ROOT/'avances/objetivo_2'
TMP=BASE/'tmp/pdfs'
CTRL=BASE/'controles'
ARCHIVOS=['equilibrio','paisaje','forma','tasas','aire','transiciones','campo','saltos','unidades','microscopico','choques']
BORDES=[1,27,53,104,114,129,147,169,188,205,229,240]
# Cotejo estructural, declarativo. Cada localizador exige el rótulo en su fuente.
COTEJO={
 'balance':'Q63:Paisaje,GUE R:SemillaH08 31:Paisaje 32:GUE 103:SemillaInterior',
 'modelo':'A:Can,Cola,Lind',
 'escalas':'22:Curvatura 103:SemillaInterior 108:CurvaturaPotencia',
 'campo':'R:TrasladaLV11,MezclaLV15 Q172:Traslación Q173:FL Q174:Paso Q56:Unidades,Interpolación Q61:Campo-OSBD R:UnidadesKPZ 31:Paisaje 32:Airy,GUE',
 'entradas':'32:BR,Perfiles,Libre 52:Transicion,PlanoInterior',
 'ruta':'R:OrigenesY06 79:PisoLibre,ObjetivoLibre 101:PerfilLibre 102:CurvaturaLibre 103:PresionesInteriores,SemillaInterior',
 'notas':'A:Can B:C1 C:CPo D:CPo E:SC F:EspP G:Pol H:PF I:TWAcc,Vacio',
 'vacio':'I:Vacio,TiempoV Obj:PrimeraDiscrepancia,ObjetivoCU',
 'arista':'1:VarEntera Obj:DeslizarActividad,AristaCercana,ActividadAcotada,ColaFinal',
 'contactos':'Q51:Quitar-sesgo Q52:Identidad-normal,Lista-normal Q53:Varianza-asintótica,IB R:RestoB15,MaximosC13,TrianguloC18,ContactoY07,EmpalmeJ38,RegresoJ49,PotenciaJ85,PerfilJ57 1:VarEntera 19:IB,VarLim 100:CompararLibre 101:VarianzaLibre,PerfilLibre',
 'forma':'R:EscalasAuditoria 55:FormaUno 60:CaraEquilibrio 79:DifusivoLibre,ObjetivoLibre 84:Duplicacion 101:PerfilLibre',
 'curvatura':'Q54:Error-relativo Q55:CU,Curvatura R:CocientesJ62 102:Cociente,MezclaPositiva,PisoRelativo,CurvaturaLibre',
 'presion':'R:SemillaH08,OrdenPresiones 23:Prom,CLP 88:BernsteinLibre 91:PresionPropia 111:MaximosPropios 112:PresionPotencia 113:PuntualPotencia,ColaDerechaPotencia',
 'identifica':'R:HorizonteLX5,OperadoresLX27,ContrasteLX24 Q179:Intercambio Q184:Operadores,Contraste,Local,Reemplazo Q57:Huecos,TV Q58:Barreras,Costo Q59:Pares,Transición Q59B:Unicidad-campo,Columna,Módulo-columna,Horizonte-estacionario,Dato-pegado,Separación,Paso-hoja,Rampas Q60:Marginal-referencia Q62:Cinco,Copias 27:Est,Tubos 28:Barreras 29:Par,Adj,Transicion 31:Paisaje',
 'geometria':'R:VariasLK5 Q159:Triple Q160:Auxiliar,Concatenar Q164:Palabra,Varias,Inversiones,Borrado Q165:Puntas 32:Geodesica 43:Busemann 45:Intermedios 47:SinBi 48:Separacion 126:TodosCaminos',
 'tasas':'R:MarcasLX19 Q182:Bandera,Patrón Q136:Empaquetamiento,Losa-hueco Q137:Corriente-finita,Equilibrio-finito Q138:Visita-finita Q139:Masas,Losa-finita Q143:E1,E2,Caja,Acoplar Q145:Ventana,Rectángulo,Espigas,Semilla R:SemillaLG8,CampoLY8 Q147:Una Q148:Celda Q149:Espacial Q150:Redondeo Q151:Banda Q152:Cúspides,Energía Q154:Semilla-potencia,Inicio Q156:Parada Q157:Estricto,Aceptación Q158:Extremos Q161:Hoja-log,Campo-log,Celda-Airy,Tres Q163:Liberar Q166:Matriz-potencia,Listas,Corridos,Propagar Q168:Integral,Peso,Omitir Q169:Origen,Fila,Transferencia R:HojaLW7,CampoLW9,MargenLW5 107:PerfilPotencia 121:SemillaPotencia 127:VarCaracteristica 136:Finitas 143:VariosTiempos 145:BarreraTemporal 146:CorrienteConjunta',
 'extremos':'159:IBFuerte 161:PaisajeFuerte 167:RaizCritica,Profundidad 168:RayoFuerte,IteradoOSBD',
 'horizonte':'33:Horizonte 42:Proceso 186:ParejaDoble,BrechasFuertes 187:EsperaConTasa',
 'ventana':'195:AtomoRelativo 198:TiempoRelativo 200:ExtremosVisibles,TresLongitudes 202:IntervalosOSBD',
 'palm':'Obj:Eventos 204:LogPalm 213:UnidadTV 214:DerivadaBloque,RespuestaTV 216:Intensidades 217:ConstanteCritica',
 'unidad':'218:UnaUnidad 220:EntradaUnidad 222:SegundaClase 226:LeyEntera',
 'choque':'233:Difusion,ChoqueFuerte 234:ChoqueCritico 237:SegundoChoque 239:DosOrdenesPaisaje',
 'marcas':'marcas/promedio:PromedioUnidad marcas/puntos:PorPunto,CuentaVisible marcas/reparto:CuentaCentrada marcas/transformada:PotenciasCentradas marcas/constante:RaicesCentradas',
 'local':'local/renovar:Fourier local/malla:Torus local/puentes:Enteros,PuenteLocal local/doble:ErrorLocal local/bandas:Inversion,IntervaloLineal',
 'alturas':'R:AlturasLV25,CajasLV27 Q176:Pérdida Q177:Repetición,Derivadas local/leyes:LocalKPZ,TVLocal,DatoLocal local/observables:InversionTest local/campo:CampoRenovado local/acoplar:CampoCamino local/condicional:DesintegracionContinua,PuenteKPZ local/unicidad:DosAnchos,CorteUnico local/destinos:Destinos,DetalleDestino local/escalera:InversionVector,PuenteVector,AiryLocalVector',
 'ocupacion':'local/anillos:Anillos,AnillosElegidos local/cercanos:MasaCercana,MasaExcepcion,Reserva local/aisladas:SumaAislada local/ocupacion:TiempoLocal,Ocupacion,MomentosOcupacion,CambiarCelda local/extensas:OcupacionExtensa,SeccionExtensa',
 'agenda':'Q119:Frente,Signo Q123:Punta Q128:Fila-exacta,Par-frente Q130:Tubo-frente,Todas-puntas Q131:Derivadas Q133:Ley-excursión,Serie-pendiente Q134:Excursión-fija,Respuesta-excursión Q135:Signo-borrado,Piso-excursión 28:Barreras 31:Paisaje 102:CurvaturaLibre 103:SemillaInterior 159:IBFuerte local/localbrowniano:LocalBrowniano local/simultaneo:TiempoLocalFuerte,ConteoFuerte',
}
def check(ok,msg):
    if not ok:raise ValueError(msg)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()

def verificar_corte_impreso(key,chars,estado):
    """Controla también los textos vectoriales del mapa al reutilizar figuras."""
    datos=estado['estados']
    muestras={
        'inicio':[corte.DIA,'Dictamen interno favorable'],
        'balance':[corte.DIA.upper(),'Dictamen interno favorable','III.101','III.102','AC1–AC2','AC3','arbitraje externo'],
        'ruta':['III / 86–100','Factorización del contacto','III.101 · Perfil browniano ordinario',
                'Q59B · LU1–LU7 · A08–A09','Q22 y Q23 no requieren GUE', 'Con y sin suponer la curvatura',f"{estado['implicaciones']} implicaciones",
                f"{estado['dependencias']} dependencias",f"{datos['Verificado']} verificadas",
                f"{datos['Condicional']} condicionales",f"{datos['Refutado']} extensiones refutadas",
                f"{estado['páginas_monografía']} páginas",corte.PENDIENTE,corte.DIA+', '+corte.FECHA[11:19]],
        'contactos':['J47 y J49','J46r','J85 mejora', 'J89–J90','browniano bilateral de III.101'],
        'forma':['J56 y J65', 'T07 identifica'],
        'curvatura':['Cómo se deduce la curvatura', 'J62 obtiene', 'J63–J64','Q13'],
        'presion':['Q06–Q12','GUE para direcciones móviles','Q20–Q21', 'Q22–Q23', 'vía directa por E'],
        'identifica':['L18–L25','L01–L16','R08–R09','identidad adjunta','cuatro traslaciones independientes',
                      'LU1–LU7','Q59B','O91','O92','dos puentes libres','rampas','término lineal','LX6','LX27','LX29',
                      'teorema 1.3 de Dauvergne y Zhang','ley de (6)','O99','O98','teorema 1.1'],
        'campo':['LV11','LV15','Q172–Q175','rectángulos de cualquier dimensión'],
        'alturas':['LV25','Gevrey','O96','LV27','Q176–Q178','cubo de lado'],
        'geometria':['LK5','LK6','LT8','Q164–Q165','geodésicas disjuntas'],
        'tasas':['LF6','LE6','LE9','Q143–Q171','LF7','LF8','LG8','LM12','LC4','LY8','LT4','LT9','LZ11','LW9','LW11','sin usar la ley límite de OSBD','LX21','dos huecos','marcas locales'],
        'entradas':['Airy de transición','D09','D07','precio cero interior'],
        'agenda':['En la punta','línea local queda en pausa','signo de','Q119–Q131','Q133–Q135','DX10'],
        'fuentes':['La revisión humana propuesta en Q65','1108.2291v2','LU1–LU7','LG8','LW9','modelo (2)'],
    }
    if key in muestras:
        def normalizar(s):return re.sub(r'[\s-]+','',s)
        impreso=normalizar(''.join(c['text'] for c in chars))
        for t in muestras[key]:
            check(normalizar(t) in impreso,f'Revisar el texto impreso en {key}, falta {t}')

def extract_sources(pp):
    guia,docs,estado=corte.comprobar(pp)
    resumen_integral=BASE.parent/'fuentes/resultados.md'
    tabla_archivada=BASE.parent/'fuentes/tabla_auditoria.txt'
    lib={'R':(resumen_integral,0,resumen_integral.read_text(encoding='utf-8'))}
    fichas=json.loads((BASE.parent/'fuentes/auditoria.json').read_text())['archivos']
    for ficha in fichas:
        nota=BASE.parent/'fuentes/archivo_auditoria'/(ficha['sha256']+'.md')
        lib[ficha['id']]=(nota,0,nota.read_text())
    for ch in 'ABCDEFGHI':
        name,=(ROOT/'notas'/ch).glob('*.md')
        lib[ch]=(name,0,name.read_text(encoding='utf-8'))
    name=ROOT/'avances/prueba_objetivo.md'
    lib['Obj']=(name,0,name.read_text(encoding='utf-8'))
    for i,title in enumerate(ARCHIVOS):
        name=OB/('manuscrito_'+title+'.md')
        s=name.read_text(encoding='utf-8')
        matches=list(re.finditer(r'<a id="capitulo-(\d+)"></a>',s))
        check([int(m[1]) for m in matches]==list(range(BORDES[i],BORDES[i+1])),name)
        for j,m in enumerate(matches):
            a,b=m.start(),(matches[j+1].start() if j+1<len(matches) else len(s))
            lib[m[1]]=(name,s[:a].count('\n'),s[a:b])
    for folder in ['local','marcas']:
        for name in (OB/folder).glob('*.md'):
            lib[folder+'/'+name.stem]=(name,0,name.read_text(encoding='utf-8'))
    pos={r[0]:i for i,r in enumerate(pp,1)}
    table=['Página\tAncla\tCapítulo o nota\tRótulo\tFuente desde la raíz\tLínea']
    # Capítulos documentados en la serie posterior al tomo XI.
    indice=BASE.parent/'fuentes/inclusiones.json'
    coleccion=json.loads(indice.read_text())
    capitulos=[grupo+'/'+x for grupo in ('marcas','local')
              for _,b in coleccion[grupo]['partes'] for x in b.split()]
    orden=('pasado cortes frecuencia vertical transicion tubos promedio historia puntos reparto transformada constante '
           'ensayo cuerdas valor franjas fase grupos renovar malla puentes doble bandas leyes observables '
           'campo acoplar condicional unicidad destinos escalera anillos cercanos aisladas ocupacion extensas localbrowniano simultaneo').split()
    ids={('marcas/' if n<252 else 'local/')+nota:n for n,nota in enumerate(orden,240)}
    for clave,num in ids.items():
        check(clave in lib and capitulos[num-240]==clave,'Cambió la numeración del capítulo '+str(num))
    mandato=ROOT/'GOAL_AUDITORIA_KPZ.md'
    retorno=ROOT/'avances/auditoria_kpz/RETORNO_LOCAL.md'
    check(mandato.exists() and retorno.exists(),'Falta el corte de revisión')
    for tag in ('TiempoLocalFuerte','ConteoFuerte'):
        check('('+tag+')' in retorno.read_text(), 'Falta la constancia de revisión para '+tag)
    refs={indice,mandato,retorno,*docs}
    for topic,items in COTEJO.items():
        check(topic in pos,'Falta '+topic)
        for entry in items.split():
            key,group=entry.split(':')
            name,line,s=lib[key]
            refs.add(name)
            for mark in group.split(','):
                tag=re.search(r'\\tag\s*\{'+re.escape(mark)+r'\}',s) or re.search(r'\('+re.escape(mark)+r'\)',s)
                check(tag,'Falta '+mark+' en '+entry)
                table.append('\t'.join([str(pos[topic]),topic,str(ids.get(key,key)),mark,str(name.relative_to(ROOT)),str(line+1+s[:tag.start()].count('\n'))]))
    # Las pruebas en curso pueden cambiar. Se cita cada fila de la copia congelada,
    # que preserva la versión, las hipótesis y el dictamen de esa implicación.
    for codigo,(topic,linea) in guia.items():
        table.append('\t'.join([str(pos[topic]),topic,'Auditoría',codigo,
                               str(tabla_archivada.relative_to(ROOT)),str(linea)]))
    table[1:]=sorted(table[1:],key=lambda fila:int(fila.split('\t',1)[0]))
    for i,(key,title,col,sect,kind,sty,s) in enumerate(pp,1):
        for fig in re.findall(r'!\[.*?\]\((figuras/[^)]+)\)',s):
            check((BASE/fig).exists() and (BASE/fig).with_suffix('.pdf').exists(),'Falta '+fig)
        for tag in re.findall(r'\(([a-zA-Z]{3,})\)',s):
            if tag not in ['OSBD','KPZ','TASEP','GUE','GOE']:
                check(any(t.split('\t')[3]==tag for t in table),'Rótulo no cotejado '+tag)
    for m in (BASE.parent/'control/forma.md',BASE.parent/'control/equilibrio.md',BASE.parent/'control/paisaje.md',
              ROOT/'avances/revision.md',OB/'revision.md',OB/'forma/revision.md',OB/'paisaje/revision.md',
              *(OB/f/'revision.md' for f in ['tasas','cuantitativo','transiciones','campo','saltos','unidades','microscopico','choques','marcas','local'])):
        check(m.exists(),'Dictamen ausente '+str(m))
        refs.add(m)
    bibliografia=BASE.parent/'fuentes/bibliografia.json'
    refs.add(bibliografia)
    bib=json.loads(bibliografia.read_text())
    for label,code in re.findall(r'\[([^\]]+)\]\(https://arxiv.org/abs/([\dv.]+)\)',(BASE/'Resumen.md').read_text()):
        check(label==code,'Identificador de arXiv distinto del destino '+code)
        check(code in bib,'arXiv no consta en el catálogo de referencias '+code)
    # Índice temático del examen. Las referencias de fórmula se cotejan además
    # con el destino de la monografía, no sólo con la fuente que lleva el rótulo.
    with (BASE.parent/'control/capitulos.tsv').open() as f:
        caps={r['capítulo']:r for r in csv.DictReader(f,delimiter='\t')}
    with (BASE.parent/'control/resultados.tsv').open() as f:
        formulas={(r['capítulo'],r['rótulo']):r for r in csv.DictReader(f,delimiter='\t')}
    with (BASE.parent/'control/destinos.tsv').open() as f:
        folios={r['destino']:r['página'] for r in csv.DictReader(f,delimiter='\t')}
    bloques=[(1,'balance'),(4,'modelo'),(15,'forma'),(16,'arista'),(18,'contactos'),
             (23,'forma'),(27,'campo'),(30,'contactos'),(32,'presion'),(33,'ruta'),
             (53,'contactos'),(55,'curvatura'),(56,'campo'),(62,'identifica'),(63,'balance'),
             (65,'fuentes'),(66,'ruta'),(68,'vacio'),(71,'arista'),(74,'contactos'),
             (77,'forma'),(84,'presion'),(85,'ruta'),(107,'contactos'),(109,'curvatura'),
             (112,'campo'),(115,'identifica'),(117,'campo'),(118,'entradas'),
             (135,'agenda'),(140,'tasas'),(142,'identifica'),(155,'tasas'),(160,'geometria'),(163,'tasas'),
             (165,'geometria'),(171,'tasas'),(175,'campo'),(178,'alturas'),(179,'identifica'),
             (180,'tasas'),(181,'identifica'),(183,'tasas'),(185,'identifica')]
    indice_temas=[]
    for ficha in fichas:
        k=ficha['id']
        tema=next((v for u,v in bloques if int(k[1:].removesuffix('B'))<=u),'agenda')
        if ficha['archivo']=='OBJECIONES.md':tema='fuentes'
        a=caps[k]
        indice_temas.append((pos[tema],tema,k,a['título'],'c'+k,a['primera página'],a['última página']))
    for linea in table[1:]:
        num,tema,k,et,*_=linea.split('\t')
        if k=='Auditoría':continue
        if k=='Obj':
            (k,)=[f for f,g in formulas if f.startswith('Z') and g==et]
        f=formulas.get((k,et))
        if f:
            check(folios[f['ancla']]==f['página'],'Ancla de fórmula distinta en '+k+' '+et)
            indice_temas.append((int(num),tema,k,et,f['ancla'],f['página'],f['página']))
        else:
            raise ValueError('Falta el destino de '+et+' en '+k)
    with (CTRL/'monografia.tsv').open('w') as f:
        w=csv.writer(f,delimiter='\t',lineterminator='\n')
        w.writerow(['Página resumen','Tema','Capítulo','Título o rótulo','Ancla monografía','Primera página','Última página'])
        w.writerows(sorted(indice_temas,key=lambda r:(r[0],int(r[5]),r[4])))
    (CTRL/'correspondencia.tsv').write_text('\n'.join(table)+'\n')
    (CTRL/'fuentes.sha256').write_text(''.join(sha(p)+'  '+str(p.relative_to(ROOT))+'\n' for p in sorted(refs)))
    return len(table)-1,len(refs),estado

def fonts(ress,used):
    ress=ress.get_object()
    for f in ress.get('/Font',{}).get_object().values() if '/Font' in ress else []:
        f=f.get_object()
        check(f.get('/Subtype')!='/Type3','Fuente Type3')
        for sf in f.get('/DescendantFonts',[f]):
            sf=sf.get_object()
            desc=sf.get('/FontDescriptor')
            if desc:
                sub=desc.get_object()
                check(any(k in sub for k in ['/FontFile','/FontFile2','/FontFile3']),'Fuente no incorporada '+str(sf.get('/BaseFont')))
                used.add(str(sf['/BaseFont']).split('+')[-1])
            else:
                # ReportLab reserva Helvetica como recurso por defecto en cada formulario.
                # No contiene glifos dibujados. La inspección de caracteres verifica lo usado.
                check(sf.get('/BaseFont')=='/Helvetica','Fuente sin descriptor '+str(sf))
    if '/XObject' in ress:
        for obj in ress['/XObject'].values():
            form=obj.get_object()
            check(form.get('/Subtype')=='/Form','La figura debe ser vectorial')
            fonts(form['/Resources'],used)

def figure_boxes(pg):
    sx=sy=1
    tx=ty=0
    st=[]; boxes=[]
    for pars,op in pg.get_contents().operations:
        if op==b'q':st.append((sx,sy,tx,ty))
        elif op==b'Q':sx,sy,tx,ty=st.pop()
        elif op==b'cm':
            a,b,c,d,x,y=map(float,pars)
            check(not b and not c,'Rotación inesperada')
            tx+=x*sx;ty+=y*sy;sx*=a;sy*=d
        elif op==b'Do':
            obj=pg['/Resources']['/XObject'][pars[0]].get_object()
            x0,y0,x1,y1=map(float,obj['/BBox'])
            boxes.append((sx*x0+tx,sy*y0+ty,sx*x1+tx,sy*y1+ty))
    return boxes

def render(pdf,n):
    """Rasteriza a 120 ppp y conserva planchas de seis páginas para revisión posterior."""
    TMP.mkdir(parents=True,exist_ok=True)
    folder=TMP/'render'
    folder.mkdir(exist_ok=True)
    subprocess.run(['pdftoppm','-r','120','-png',str(pdf),str(folder/'pag')],check=True)
    for group in range((n+5)//6):
        sheet=Image.new('RGB',(3*516+12,2*724+12),'#D2DDDF')
        for j in range(6):
            i=group*6+j+1
            if i>n:break
            with Image.open(folder/f'pag-{i:02}.png') as page:
                im=page.convert('RGB')
                diff=ImageChops.difference(im,Image.new('RGB',im.size,'white')).convert('L')
                bounds=diff.point(lambda x:255 if x>15 else 0).getbbox()
                check(bounds,'Página en blanco')
                a,b,c,d=bounds
                check(a>107 and c<im.width-107 and b>44 and d<im.height-43,
                      f'Página {i}. Márgenes gráficos insuficientes {bounds} {im.size}')
                im.thumbnail((504,712),Image.Resampling.LANCZOS)
                sheet.paste(im,(12+j%3*516,12+j//3*724))
        sheet.save(CTRL/f'vista-{group*6+1:02}-{min(n,group*6+6):02}.png',optimize=True)

def verificar_documentos(pdf):
    """Los enlaces editoriales usan los destinos del ejemplar que se entrega."""
    with (BASE.parent/'control/destinos.tsv').open() as f:
        anclas={r['destino'] for r in csv.DictReader(f,delimiter='\t')}
    md=BASE.parent/'fuentes/OSBD_Densidad_Fija_Completo.md'
    control=BASE/'controles'
    cuenta=0
    for memo in [BASE/'README.md',control/'lectura_actual.md']:
        for enlace in re.findall(r'\]\(([^)\n]+)\)',memo.read_text()):
            if enlace.startswith('https://'):continue
            destino,_,ancla=enlace.partition('#')
            p=(memo.parent/destino).resolve()
            if p==ROOT/'avances/auditoria_kpz/DEPENDENCIAS.md':continue
            en_preparacion=p in {BASE.parent/'OSBD_Densidad_Fija_Resumen.pdf',control/'verificacion.json'} and Path(pdf).is_file()
            check(p.is_relative_to(BASE.parent) and (p.exists() or en_preparacion),'Referencia editorial ausente '+enlace)
            if ancla:check(p==md and ancla in anclas,'Revisar el ancla editorial de '+enlace)
            cuenta+=1
    check(corte.completar((BASE/'Resumen.md').read_text())==(BASE/'Resumen_edicion.md').read_text(),
          'Desfase entre plantilla y Markdown de la edición')
    return cuenta

def revisar(pdf,pp,warnings):
    CTRL.mkdir(exist_ok=True)
    check(not warnings,'Hay avisos de pdfLaTeX, revisar antes de publicar.')
    nrefs,nsources,estado=extract_sources(pp)
    pdf=Path(pdf)
    reader=PdfReader(str(pdf),strict=True)
    n=len(reader.pages)
    check(n==len(pp) and 20<=n<=30,(n,len(pp)))
    dests={k:reader.get_destination_page_number(d)+1 for k,d in reader.named_destinations.items()}
    check(len(reader.outline)==n,'Faltan marcadores')
    used=set()
    rows=[]
    labels=set()
    countlinks=0
    external=0
    countfig=0
    md=BASE/'Resumen.md'
    with pdfplumber.open(str(pdf)) as doc:
        for i,(p,page,r) in enumerate(zip(reader.pages,doc.pages,pp),1):
            key,title,col,sect,kind,sty,s=r
            w,h=float(p.mediabox.width),float(p.mediabox.height)
            check(abs(w-595.28)<.15 and abs(h-841.89)<.15 and p.rotation==0,'A4 esperado')
            check(dests[key]==i and reader.get_destination_page_number(reader.outline[i-1])+1==i,'Destino incorrecto '+key)
            check(title.replace('–','-') in reader.outline[i-1].title.replace('–','-'),f'Marcador {key}: '+reader.outline[i-1].title)
            fonts(p['/Resources'],used)
            fig=figure_boxes(p)
            check(len(fig)==s.count('!['),'Figura incorrecta '+key)
            for x0,y0,x1,y1 in fig:
                check(71<=x0<x1<=w-71 and 65<=y0<y1<=h-65,'Figura fuera de los márgenes')
            countfig+=len(fig)
            links=[]
            for ref in p.get('/Annots',[]):
                a=ref.get_object()
                check(a.get('/Subtype')=='/Link','Anotación distinta de enlace')
                x0,y0,x1,y1=map(float,a['/Rect'])
                check(0<x0<x1<w and 0<y0<y1<h,'Zona de enlace fuera de página')
                act=a['/A'].get_object()
                if act['/S']=='/URI':
                    external+=1
                    uri=str(act['/URI'])
                    check(re.fullmatch(r'https://arxiv.org/abs/\d{4}\.\d{4,5}(v\d+)?',uri) and uri in md.read_text(),uri)
                    links.append(uri)
                else:
                    check(act['/S']=='/GoTo','Acción inesperada')
                    name=act['/D']
                    check(name in dests and 1<=dests[name]<=n,'Enlace incorrecto '+name)
                    links.append(name)
            expected=set(re.findall(r'\]\(#([a-z0-9-]+)\)',s))
            expected.update(['guia','balance','ruta'] if i==1 else ['guia','balance','ruta','identifica','fuentes'])
            expected.update(re.findall(r'\]\((https://arxiv.org/abs/[0-9v.]+)\)',s))
            check(expected==set(links),f'Enlaces en {key}: {expected^set(links)}')
            countlinks+=len(links);labels.update(links)
            if key=='guia':
                check(all(p0[0] in links for p0 in pp if p0[0] not in ('inicio','guia')),'Índice incompleto')
            chars=[c for c in page.chars if c['text'].strip()]
            verificar_corte_impreso(key,chars,estado)
            check(len(chars)>160,'Página vacía o texto insuficiente')
            check(not any(c['fontname'].endswith('Helvetica') for c in chars),'Se usó una fuente sin incorporar')
            xx=min(c['x0'] for c in chars); ww=w-max(c['x1'] for c in chars)
            yy=min(c['top'] for c in chars); bb=h-max(c['bottom'] for c in chars)
            check(min(xx,ww)>68 and min(yy,bb)>25,f'Página {i}: margen de texto')
            if i>1:
                footer=''.join(c['text'] for c in chars if c['top']>785 and c['x0']>465)
                check(footer==f'{i:02}/{n}',f'Folio {i}: {footer}')
            rows.append({'página':i,'ancla':key,'título':title,'enlaces':len(links),'figuras':len(fig),
                'márgenes_del_texto_en_mm':[round(m*25.4/72,2) for m in (xx,ww,yy,bb)]})
    check(all(p[0] in labels for p in pp),'Páginas inaccesibles')
    render(pdf,n)
    report={'estado':'conforme','alcance':'Control editorial y técnico. Dictamen matemático interno favorable para el campo interior y la semilla. Falta el arbitraje externo.',
           'capítulos_numéricos_comprobados':277,'capítulos_del_bloque_Q':1+estado['capítulos_núcleo']+estado['capítulos_suplemento'],'archivo':'OSBD_Densidad_Fija_Resumen.pdf','sha256':sha(pdf),
           'auditoría':estado,
           'enlaces_internos':countlinks-external,'enlaces_externos':external,
           'enlaces_externos_distintos':len([a for a in labels if a.startswith('https:')]),
           'vínculos_editoriales':verificar_documentos(pdf),
           'páginas':n,'formato':'A4 vertical','enlaces':countlinks,'marcadores':len(reader.outline),
           'figuras_vectoriales':countfig,'fuentes_incorporadas':sorted(used),'fuentes_de_trabajo':nsources,
           'referencias_cotejadas':nrefs,'avisos_pdfLaTeX':warnings,
           'pypdf':pypdf.__version__,'pdfplumber':pdfplumber.__version__,'render':'Poppler a 120 ppp',
           'orden_de_los_márgenes':'izquierda, derecha, arriba, abajo. Incluye encabezado y pie.',
           'detalle':rows}
    (CTRL/'verificacion.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
    (CTRL/'resumen.sha256').write_text(sha(pdf)+'  ../OSBD_Densidad_Fija_Resumen.pdf\n')
    print(n,'páginas,',countlinks,'vínculos,',len(reader.outline),'marcadores,',countfig,'figuras y',nrefs,'localizadores.')
def comprobar_entrega(pdf):
    '''Validar sólo rutas de este proyecto antes de generar una segunda copia.'''
    for archivo,base in [(CTRL/'replica.sha256',BASE),(CTRL/'fuentes.sha256',ROOT)]:
        vistas=set()
        for linea in archivo.read_text().splitlines():
            huella,ruta=linea.split('  ',1)
            p=(base/ruta).resolve()
            if base==BASE:
                check(p==pdf or p.is_relative_to(BASE),'Ruta ajena al resumen')
            else:
                check(any(p.is_relative_to(d) for d in (BASE.parent,ROOT/'notas',ROOT/'avances'))
                      or p==ROOT/'GOAL_AUDITORIA_KPZ.md','Ruta ajena a la línea de investigación')
            check(p not in vistas and p.is_file() and sha(p)==huella,'Huella distinta de '+ruta)
            vistas.add(p)
        check(pdf in vistas if base==BASE else len(vistas)>1,'Inventario de huellas incompleto')

def verificar_publicado(pdf,pp):
    global TMP,CTRL
    from tempfile import TemporaryDirectory
    datos=CTRL; trabajos=TMP
    comprobar_entrega(pdf)
    # Esta lectura no tiene un log de compilación propio. El informe anterior
    # se usa únicamente para cotejar el resto de las mediciones.
    anterior=json.loads((datos/'verificacion.json').read_text())
    check(anterior['avisos_pdfLaTeX']==[],'Revisar las advertencias del registro archivado')
    (BASE/'tmp').mkdir(exist_ok=True)
    with TemporaryDirectory(prefix='control-',dir=BASE/'tmp') as temporal:
        try:
            TMP=Path(temporal)/'prueba'
            CTRL=Path(temporal)/'control'
            revisar(pdf,pp,None)
            for fichero in CTRL.iterdir():
                if fichero.name=='verificacion.json':
                    lectura=json.loads(fichero.read_text())
                    lectura.pop('avisos_pdfLaTeX')
                    anterior.pop('avisos_pdfLaTeX')
                    check(anterior==lectura,'El nuevo control difiere del publicado')
                else:
                    check(sha(fichero)==sha(datos/fichero.name),'Cotejo distinto en '+fichero.name)
        finally:
            TMP=trabajos; CTRL=datos
    print('Resumen y controles verificados sin reemplazar la edición.')

if __name__=='__main__':
    import compilar
    verificar_publicado(compilar.OUT,compilar.pages())
