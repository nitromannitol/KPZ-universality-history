"""Cotejo del dictamen textual con las filas que sustentan la edición.

La lectura matemática se efectúa fuera de este script. Un texto de alcance
distinto exige revisar la síntesis y sus controles antes de publicar de nuevo.
"""
from pathlib import Path
import re

ESTADO='Favorable interno'
REFUTADAS=set("""C12r J08r J14r J17r J31r J70r Y49r J46r J51r J62r J62s J67r U04r T03r
                 M48r M45r S15r F23r F25r Y22r C02r Y18r Y15r Q19r J11r Y09r Y24r J79r
                 Y30r KN5 LV12 LV22 LX22""".split())
CONDICIONALES=set("D07 D09 DF7 DP11 DE1 DE2 DE3 DE4 DE6 DE7 DE8 DE9 DE10 DE12 DE13 DE14 DE15 DE16 DE17 DE19 DE20 DE21 DE22 DX2 DX3 DX4 DX5 DX6 DX8 DX9 DX10".split())
PENDIENTES={'DF8'}
IMPRESCINDIBLES=set("""J51 J57 J62 J63 J64 J65 J74 J77 J80 J81 J82 J83 J84 J85 J89 J90
                       S17 S30 K05 K10 U01 U02 U03 U04 L23 L25 R08 R09 A06m A07 A08 A09
                       UC1 UC2 UC3 AC1 AC2 AC3 T07 T08 Q20 Q21 Q22 Q23 Q24 KN1 KN2 KN3
                       KG1 KG2 D01 D02 D03 D04 D05 D06 D08 CI1 CI2 CI3 JP1 JP7 JP8 JQ4
                       JM1 JM3 JM8 Y34 Y39 Y44 DF1 DF3 DP1 DP5 DP9 DU3 DU4 DU5 DE11 DE18
                       A10 L16 L24 L25 LU1 LU2 LU3 LU4 LU5 LU6 LU7 LH1 LH2 LH3 LF1 LF2 LF3 LF4 LF5 LF6 LF7 LF8
                       DX1 DX7 DX11 LE1 LE2 LE3 LE4 LE5 LE6 LE7 LE8 LE9""".split())

for familia,ultimo in [('LM',12),('LG',8),('LC',4),('LT',9),('LY',8),('LK',6),('LZ',11),('LW',11),('LV',27),('LX',30)]:
    IMPRESCINDIBLES.update(familia+str(j) for j in range(1,ultimo+1) if familia+str(j) not in REFUTADAS)

def validar_estados(por_id):
    """La auditoría puede agregar resultados. Un cambio de estatus exige decisión."""
    for estado,grupo in [('Refutado',REFUTADAS),('Pendiente',PENDIENTES),('Condicional',CONDICIONALES),
                         ('Pendiente por versión',set())]:
        actual={k for k,s in por_id.items() if s==estado}
        if actual!=grupo:
            raise ValueError(('Revisar el cambio de alcance del dictamen',estado,sorted(actual^grupo)))
    faltan={k for k in IMPRESCINDIBLES if por_id.get(k)!='Verificado'}
    if faltan:raise ValueError(('Revisar conclusiones de la síntesis',sorted(faltan)))

def estado_texto(datos,contenidos):
    por_nombre={Path(f['origen']).name:contenidos[f['sha256']].decode() for f in datos['otros']}
    dictamen=por_nombre.get('DICTAMEN.md','')
    if 'Dictamen matemático interno favorable para el interior.' not in dictamen:return 'Pendiente'
    testigos=('Queda por hacer el arbitraje externo','Paisaje bajo (CU)','Paisaje incondicional',
              'Verificada sin hipótesis adicional','O91','N333','LU1–7','LG1–8','LM1–12','LC4','LY8','LT8','LT9','LW9','LW11','LF7','LZ11','A08','A09','AC2','AC3','D07','Q24',
              'O93','O95','O96','O97','O98','LV15','LV20–27','LX6','LX21','LX27','LX29','N395','N398')
    for clave in testigos:
        if clave not in dictamen:raise ValueError('Revisar el alcance del dictamen en '+clave)
    if '**O92 ·' not in por_nombre.get('OBJECIONES.md',''):
        raise ValueError('Falta el examen del uso de las densidades de Wiener')
    for n in range(93,100):
        if '**O'+str(n)+' ·' not in por_nombre.get('OBJECIONES.md',''):
            raise ValueError('Falta el examen de O'+str(n))
    guia=por_nombre.get('REVISION_HUMANA.md','')
    if len(re.findall(r'^## [1-5]\. ',guia,re.M))!=5:
        raise ValueError('Falta el recorrido de las cinco cuestiones para revisión humana.')
    rutas=por_nombre.get('RUTAS.md','')
    for k in ('J57','J64','A09','A10','LU1–7','LF6','LE9','LG8','LM12','LC4','LT8','LY8','LK5','LK6','LZ11','LW9','LW11',
              'LV18','LV25','LV15','LV27','LX6','LX21','LX27','LX29','AC2','AC3','T07','Q23','JP7','JQ4'):
        if k not in rutas:raise ValueError('Revisar la ruta '+k)
    validar_estados({k:s for g in datos['grupos'] for k,s in g['filas'].items()})
    return ESTADO

def comprobar_cierre(filas,rutas=None):
    """Las rutas primarias no usan resultados de presión ni hipótesis de borde."""
    familias=('J57','J64','JP7','JQ4','A09','A10','LF6','LE9','LG8','LM12','LC4','LT8','LY8','LK5','LK6','LZ11','LW9','LW11',
              'LV18','LV25','LV15','LV27','LX6','LX21','LX27','LX29','AC2','AC3',
              'T07','T08','Q20','Q21','Q22','Q23','Q24')
    if rutas is not None:
        cuentas={k:(int(n),int(e)) for k,n,e in re.findall(
            r'^\| ([A-Z]+\d+) · [^|]+ \| (\d+) \| (\d+) \| \d+ \|$',rutas,re.M)}
        ordenes={k:linea.split(' → ') for k,linea in re.findall(
            r'^## ([A-Z]+\d+) · [^\n]+\n\n([^\n]+)',rutas,re.M)}
        if tuple(cuentas)!=familias or tuple(ordenes)!=familias:
            raise ValueError('Cambió el conjunto de rutas que hay que confrontar con la prueba')
    unicidad={f'LU{i}' for i in range(1,8)}
    insumos={fila[1]:([] if fila[7]=='—' else fila[7].split(', ')) for fila in filas}
    estados={f[1]:f[8].split(' · ')[0] for f in filas}
    corte={}
    for k in familias:
        cambios={}
        if k in ('AC2','AC3'):cambios['S17']='UC1'
        if k=='AC3':cambios.update(J63='UC3',J64='UC1')
        if k in ('LW9','LV15','LV27','LX21'):cambios['LF6']='LF8'
        if k=='LX6':cambios.update(R08='LX5',LU2='LX5')
        if k=='LX21':cambios.update(LY4='LX14',LZ6='LX20',R08='LX5')
        if k=='LX29':cambios.update(L25='LX28',R08='LX30')
        edges=set()
        explorar=[k]
        conocidos=set()
        while explorar:
            x=explorar.pop()
            if x in conocidos:continue
            if estados[x]!='Verificado':raise ValueError(('Premisa no verificada',k,x))
            if x.startswith('D') or (x.startswith('Q') and not k.startswith('Q')):raise ValueError(('Dependencia ajena a la ruta',k,x))
            conocidos.add(x)
            for premisa in insumos[x]:
                p=cambios.get(premisa,premisa)
                explorar.append(p)
                edges.add((p,x))
        if rutas is not None:
            lista=ordenes[k];orden={x:j for j,x in enumerate(lista)}
            if (set(lista)!=conocidos or len(lista)!=len(orden)
                    or cuentas[k]!=(len(lista),len(edges))
                    or any(orden[p]>=orden[x] for p,x in edges)):
                raise ValueError(('El orden de las premisas no coincide con RUTAS',k))
        if k in ('A09','AC2','AC3','T07','T08','Q24'):
            if not unicidad<=conocidos or 'L17' in conocidos:
                raise ValueError(('Falta la prueba directa de unicidad de O91 o se usa la vía externa',k))
            if not (('L16' in conocidos and 'L15' in conocidos) or ('L25' in conocidos and 'L24' in conocidos)):
                raise ValueError(('Falta la transición para soportes finitos antes de la unicidad',k))
        if k in ('A10','LF6','LE9') and (conocidos & (unicidad|{'A08','A09','L25','L16','L17','T07'})):
            raise ValueError(('Uso del paisaje al verificar una aplicación independiente',k))
        if k=='A10' and 'L24' not in conocidos:
            raise ValueError('Comprobar la semilla desde una sola espiga')
        if k in ('LF6','LE9') and (conocidos & {'A10','L24','A07'} or not {'R10','LH1','JP8','JQ1','JQ3'}<=conocidos):
            raise ValueError('Revisar las premisas de la masa de barreras a tiempo finito')
        if k in ('LG8','LM12','LC4','LY8'):
            if conocidos&{'A07','A08','A09','A10','L15','L16','L17','L24','L25','LU3','LU4','LU5','LU6','LU7','T07','LE9','LT9'}:
                raise ValueError(('Dependencia impropia en una tasa a tiempo finito',k))
            if 'LF6' not in conocidos:raise ValueError(('Falta la estimación de masas',k))
            if k=='LG8' and conocidos&{'LM1','LU1','LU2','LT1','LY1','LC1'}:
                raise ValueError('La tasa de semilla usa los conectores')
            if k!='LG8' and (not {'LU1','LU2','LM2','LM10'}<=conocidos or 'LG8' in conocidos):
                raise ValueError(('Faltan los puentes, el horizonte o la reducción a una matriz',k))
        if k=='LY8' and (not {'LY7','LT4','LT3','LT2'}<=conocidos or conocidos&{'LT5','LT6','LT7','LT8','LC4','LM12'}):
            raise ValueError('La vía logarítmica usa LT4 y no requiere LT8 ni inclinar el horizonte')
        if k=='LT8' and conocidos!={'R01','LT1','LT2','LT5','LT6','LT7','LT8'}:
            raise ValueError('Revisar las premisas para tres geodésicas sin pérdida')
        if k in ('LK5','LK6') and conocidos!={'R01','LK1','LT1','LT7','LK2','LT2','LK4',k}:
            raise ValueError(('Revisar la prueba para varias geodésicas y su independencia de LK3',k))
        if k in ('LZ11','LW9','LW11'):
            impropios={'A07','A08','A09','A10','L15','L16','L17','L24','L25','LU3','LU4','LU5','LU6','LU7',
                       'T07','LT5','LT6','LT7','LT8','LT9','LY5','LY6','LY7','LY8'}
            if conocidos&impropios or any(x.startswith(('LK','LC','LM','LE')) for x in conocidos):
                raise ValueError(('Dependencia impropia en la tasa de potencia de la hoja o del campo',k))
            if not {'LF8' if k=='LW9' else 'LF6','LT4','LY4','LZ1','LZ4','LZ6','LZ8','LZ9','LZ10'}<=conocidos:
                raise ValueError(('Falta la comparación de masas, la exploración o el control geométrico',k))
            if k=='LZ11' and (not {'LG8','LZ2','LZ3','LZ5'}<=conocidos or any(x.startswith('LW') for x in conocidos)):
                raise ValueError('La matriz a dimensión fija no requiere la conclusión para el campo')
            if k in ('LW9','LW11') and (conocidos&{'LZ11','LZ3','LZ5'} or not {'LW1','LW6','LW8'}<=conocidos):
                raise ValueError(('Revisar las estimaciones comunes al campo y las de dimensión fija',k))
            if k=='LW9' and (any(x.startswith('LG') for x in conocidos)
                    or conocidos&{'LW10','LW11','LZ2','R10','L23','LF6','B01','B02','B03','B04','B05'} or not {'LF7','LF8','LW2','LW3','LW4','LW5','LW7'}<=conocidos):
                raise ValueError('Usar un solo origen en LW9 sin la tasa de la semilla')
            if k=='LW11' and (conocidos&{'LW2','LW3','LW4','LW5','LW7','LW9','LF7','LF8'} or not {'LW10','LG8','LZ2'}<=conocidos):
                raise ValueError('Usar la transferencia original de la columna en LW11')
        # Las tres pruebas siguientes se formulan en la referencia o en operadores
        # abstractos. Se cotejan todos los insumos, incluso las ramas de los huecos.
        conjuntos={
            'LV18':set('R01 LV1 LV2 LV3 LV4 LV5 LV6 LV16 LV17 LV18'.split()),
            'LV25':set('R01 LV1 LV2 LV3 LV5 LV8 LV9 LV10 LV19 LV20 LV23 LV24 LV25'.split()),
            'LX27':set('R01 L00 LT1 LT2 LV1 LV2 LV8 LX7 LX8 LX9 LX10 LX11 LX12 LX13 LX23 LX24 LX25 LX26 LX27'.split())}
        if k in conjuntos and conocidos!=conjuntos[k]:
            raise ValueError(('Revisar la prueba abstracta y el alcance de O98',k,sorted(conocidos^conjuntos[k])))
        if k in ('LV15','LV27','LX21'):
            prohibidos=set('A01 A02 A03 A06 A07 A08 A09 A10 L15 L16 L17 L23 L24 L25 LU3 LU4 LU5 LU6 LU7 LE7 LE9 R04 R10 T07 T08 LT6 LT8 LM3 LM6 LM10 LM12 LC4 LY8 LZ2 LZ3 LZ5 LZ11 LW10 LF6 LG8'.split())
            if conocidos&prohibidos or not {'LW9','LF7','LF8','LW3','LW4','LW5'}<=conocidos:
                raise ValueError(('La tasa de rectángulos y la vía de dos huecos parten de LW9',k))
            if k=='LX21':
                if (conocidos&{'R08','LT3','LT4','LZ6','LX6','LX23'} or any(x.startswith(('LG','LU','LY')) for x in conocidos)
                    or not {'R09','LT2','LV1','LV8','LX5','LX10','LX11','LX12','LX13','LX14','LX17','LX19','LX20'}<=conocidos):
                    raise ValueError('Revisar las sustituciones de dos huecos, ventana finita y colas en LX21')
            elif any(x.startswith('LX') for x in conocidos) or conocidos&{'LV4','LV7','LV12','LV18','LV22'} or not {'LV9','LV10'}<=conocidos:
                raise ValueError(('Revisar la prueba de traslación compatible con la composición',k))
            elif k=='LV15' and (conocidos&{'LV25','LV27'} or not {'LV11','LV14'}<=conocidos):
                raise ValueError('LV15 usa la cota de franja por grupos')
            elif k=='LV27' and ('LV15' in conocidos or not {'LV20','LV21','LV24','LV25','LV26'}<=conocidos):
                raise ValueError('LV27 usa el rango de las traslaciones y la medibilidad')
        if k in ('LX6','LX29'):
            if (conocidos&set('UC1 UC2 R08 L17 T07 T08 F32 K10 J58 R03 R04 LX14 LX20'.split())
                or not {'J57','J63','J64','A09','R09','LX2'}<=conocidos):
                raise ValueError(('Revisar la construcción de la referencia por colas',k))
            if k=='LX6' and (conocidos&{'LU2','LX13','LX27'} or
                    not {'LX1','LX3','LX4','LX5','LU1','LU3','LU7','L25'}<=conocidos):
                raise ValueError('LX6 conserva el horizonte múltiple construido por colas')
            if k=='LX29' and (conocidos&{'L16','L25','LX1','LX3','LX5'} or any(x.startswith(('LU','LY')) for x in conocidos)
                    or not {'LX13','LX23','LX24','LX27','LX28','LX30','L24'}<=conocidos):
                raise ValueError('LX29 usa operadores de espigas y una sola marginal')
        if k=='LM12' and not {'LM9','LM8'}<=conocidos:raise ValueError('Falta el costo de las rampas')
        if k=='LC4' and 'LM9' in conocidos:raise ValueError('Revisar la energía por abscisa distinta')
        if k in ('Q20','Q21','Q22','Q23') and (any(x.startswith(('L','R','A')) for x in conocidos)
                or conocidos & {'T07','T08','Q06','Q07','Q08','Q09','Q10','Q11','Q12','Q24'}):
            raise ValueError(('Dependencia del paisaje o de la ley de semilla',k))
        if k in ('J57','J64','JP7','JQ4') and any(x.startswith(('A','T','L','R','UC','U0')) for x in conocidos):
            raise ValueError(('Uso anticipado del campo o de las secantes',k))
        if k in ('J57','T07','JP7','JQ4','Q20','Q21') and conocidos & {'J62','J63','J64'}:
            raise ValueError(('Uso anticipado del segundo orden',k))
        if k=='A09' and not {'J57','J64','L25','A08','S17','A07'}<=conocidos:
            raise ValueError('Cambió la ruta incondicional')
        if k in ('AC2','AC3') and ('UC1' not in conocidos or {'J63','J64'}&conocidos):
            raise ValueError(('Cambió la versión bajo las desigualdades de secantes',k))
        if k=='AC3' and 'K10' in conocidos:raise ValueError('Revisar la compacidad de AC3')
        corte[k]=len(conocidos)
    return corte
