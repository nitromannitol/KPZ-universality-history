"""Verifica rutas separadas sobre el inventario de dependencias de la auditoría."""
from graphlib import TopologicalSorter
from pathlib import Path
import re, runpy

base = Path(__file__).resolve().parent
datos = runpy.run_path(str(base / 'dependencias.py'))
grafo, meta = datos['grafo'], datos['meta']
pruebas = datos['reconstrucciones']
veto_presion = {k for k in grafo if k.startswith('Q')}
veto_cu = {'J59','J60','J61','J62','J63','J64','UC1','UC2','UC3','U01','U02','U03','U04'}
veto_paisaje = {k for k in grafo if k[0] in 'LRATD'}
veto_campo = {k for k in grafo if k[0] in 'LRAD'} | {'T04','T05','T06','T07','T08'}
veto_gue = {'Q06','Q07','Q08','Q09','Q10','Q11','Q12','Q24'}
veto_tasa = {'J52','J53','J54','J55','J56','J57','J86','J87','J88','J89','J90'}
veto_potencia = veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','LU3','LU4','LU5','LU6','LU7','LE7','LE9','R04','T07','T08','LT6','LT8','LM3','LM6','LM10','LM12','LC4','LY8','LZ3','LZ5','LZ11'}
nucleo = ('A09', 'AC2', 'AC3', 'T07', 'T08')
contratos = [
  ('J57', 'Perfil browniano a pendientes móviles', {}, veto_presion | veto_paisaje | veto_cu,
     {'M14','S17','S19','C09','J38','J47','J51','J55','J56','C28','J89','J90'}),
  ('J64', 'Segunda derivada y curvatura sin hipótesis de forma adicional', {},
     veto_presion | veto_paisaje | {'UC1','UC2','UC3','U01','U02','U03','U04'},
     {'M14','S17','S19','J55','J56','J62','J63'}),
  ('JP7', 'Tasa de varianza por la identidad finita de masas', {},
     veto_presion | veto_paisaje | veto_cu | veto_tasa | {'J47','J51','JP4','JP5','JP8','JQ1'},
     {'J77','J84','C28','JP1','JP6'}),
  ('JQ4', 'Regularidad de potencia mediante el reintento condicional y las diferencias superiores', {},
     veto_presion | veto_paisaje | (veto_cu - {'J59'}) | veto_tasa | {'J47','J51','JQ2','JP9'},
     {'J77','J84','C28','JP1','JP4','JP5','JP7','JP8','JQ1','JQ3','J59'}),
  ('A09', 'Paisaje y semilla en unidades clásicas', {},
     veto_presion | {'UC1','UC2','T07','T08','F32','K10','J58','R03','R04','L13'},
     {'J57','J63','J64','S30','U02','U03','U04','L25','L23','R08','R09','A07','A08'}),
  ('A10', 'Semilla desde una espiga sin la ley del campo completo', {},
     veto_presion | {'A08','A09','L16','L17','L25','R04'} | {k for k in grafo if k.startswith('LU')},
     {'J57','J63','J64','U04','L24','R08','R09','A07'}),
  ('LF6', 'Masas a tiempo finito sin identificar el campo ni usar GUE', {},
     veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','R04','T07','T08'} | {k for k in grafo if k.startswith('LU')},
     {'K03','U03','JP8','JQ1','JQ3','R10','LH1','LF2','LF4','LF5'}),
  ('LE9', 'Tasa de semilla desde las masas, sin emplear convergencia cualitativa', {},
     veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','R04','T07','T08'} | {k for k in grafo if k.startswith('LU')},
     {'K08','K09','U03','JP8','JQ3','R10','LH1','LF6','LE7','LE8'}),
  ('LG8', 'Semilla con potencia en T por conectores sin la caracterización de las hojas', {},
     veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','R04','T07','T08'} | {k for k in grafo if k.startswith(('LU','LM','LE'))},
     {'B01','S27','B05','K08','K09','R10','LF6','LG1','LG2','LG3','LG4','LG5','LG6','LG7'}),
  ('LM12', 'Tasa del campo por intercambio a tiempo finito, sin leyes límite de OSBD', {},
     veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','LU3','LU4','LU5','LU6','LU7','LE9','R04','T07','T08'},
     {'LU1','LU2','K03','K08','K09','R10','LH1','LF6','LE7','LE8','LM2','LM4','LM5','LM6','LM9','LM10'}),
  ('LC4', 'Exponente de doble logaritmo por el número de orígenes', {},
     veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','LU3','LU4','LU5','LU6','LU7','LE9','LM7','LM9','LM11','LM12','R04','T07','T08'},
     {'LU1','LU2','LM6','LM8','LM10','LC1','LC2','LC3'}),
  ('LT8', 'Tres geodésicas en el paisaje estándar, sin supuestos sobre OSBD', {},
     set(grafo)-{'LT1','LT2','LT5','LT6','LT7','LT8','R01'},
     {'R01','LT1','LT2','LT5','LT6','LT7'}),
  ('LY8', 'Tasa logarítmica por separación de espigas, sin identificación cualitativa previa', {},
     veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','LU3','LU4','LU5','LU6','LU7','LE9','R04','T07','T08','LT6','LT8','LM3','LM6','LM12','LC4','LG8'},
     {'R01','LU1','LU2','LT4','LF6','LM2','LM10','LY1','LY2','LY3','LY4','LY5','LY6','LY7'}),
  ('LK5', 'Cualquier número fijo de geodésicas por la hoja extendida', {},
     set(grafo)-{'LT1','LT2','LT7','LK1','LK2','LK4','LK5','R01'},
     {'R01','LT1','LT2','LT7','LK1','LK2','LK4'}),
  ('LK6', 'Varias geodésicas por las filas de la hoja ordinaria', {},
     set(grafo)-{'LT1','LT2','LT7','LK1','LK2','LK4','LK6','R01'},
     {'R01','LT1','LT2','LT7','LK1','LK2','LK4'}),
  ('LZ11', 'Potencia de una matriz fija por exploración y pruebas de barreras', {},
     veto_presion | {'A01','A02','A03','A06','A07','A08','A09','A10','L16','L17','L24','L25','LU3','LU4','LU5','LU6','LU7','LE9','R04','T07','T08','LT6','LT8','LM3','LM6','LM12','LC4','LY8','LE7'},
     {'LU1','LU2','LT4','K08','K09','LG8','LF6','LY4','LZ3','LZ4','LZ5','LZ6','LZ7','LZ8','LZ9','LZ10'}),
  ('LW9', 'Potencia del campo a partir de barreras, sin tasa previa para la semilla', {'LF6':'LF8'},
     veto_potencia | {'R10','L23','LF6'} | {k for k in grafo if k.startswith('LG')} | {'B01','B02','B03','B04','B05','LZ2','LW10'},
     {'LF7','LF8','K08','K09','LT4','LY4','LZ6','LZ8','LZ10','LW1','LW2','LW3','LW4','LW5','LW6','LW7','LW8'}),
  ('LW11', 'Potencia del campo transfiriendo rectángulos de una semilla', {},
     veto_potencia | {'LW2','LW3','LW4','LW5','LW7','LW9'},
     {'LF6','LG8','K08','K09','LT4','LY4','LZ2','LZ6','LZ8','LZ10','LW1','LW10','LW6','LW8'}),
  ('LV18', 'Franja de un supremo por un competidor local', {},
     set(grafo)-{'R01','LV1','LV2','LV3','LV4','LV5','LV6','LV16','LV17','LV18'},
     {'LV4','LV6','LV16','LV17'}),
  ('LV25', 'Regularidad condicional de alturas, sin OSBD', {},
     set(grafo)-{'R01','LV1','LV2','LV3','LV5','LV8','LV9','LV10','LV19','LV20','LV23','LV24','LV25'},
     {'LV9','LV19','LV20','LV23','LV24'}),
  ('LV15', 'Rectángulos mixtos de dimensión no acotada', {'LF6':'LF8'},
     veto_potencia | {'R10','L23','LF6','LG8','LZ2','LW10','LV4','LV7','LV12','LV18','LV25'},
     {'LF7','LF8','LW9','LV9','LV11','LV14'}),
  ('LV27', 'Cajas decrecientes en un bosque de tiempos', {'LF6':'LF8'},
     veto_potencia | {'R10','L23','LF6','LG8','LZ2','LW10','LV4','LV7','LV12','LV15','LV18','LV22'},
     {'LF7','LF8','LW9','LV20','LV21','LV24','LV25','LV26'}),
  ('LX6', 'Identificación por el horizonte obtenido desde colas brownianas', {'R08':'LX5','LU2':'LX5'},
     veto_presion | {'UC1','UC2','R08','LU2','T07','T08','F32','K10','J58','R03','R04','L13','LX13','LX20'},
     {'LX1','LX2','LX3','LX4','LX5','R09','LU1','LU3','LU7','L25','J57','J63','J64','A09'}),
  ('LX21', 'Potencia por huecos invertidos y representación bilateral en una ventana', {'LY4':'LX14','LZ6':'LX20','LF6':'LF8','R08':'LX5'},
     veto_potencia | {'R10','R08','L23','LF6','LT3','LT4','LZ2','LZ6','LW10','LX6'} | {k for k in grafo if k.startswith(('LG','LU','LY'))},
     {'LF7','LF8','R09','LT2','LV1','LV8','LX5','LX10','LX11','LX12','LX13','LX14','LX17','LX19','LX20','LW3','LW4','LW5','LW9'}),
  ('LX27', 'Caracterización de operadores monótonos a partir de espigas racionales', {},
     set(grafo)-{'R01','L00','LT1','LT2','LV1','LV2','LV8','LX7','LX8','LX9','LX10','LX11','LX12','LX13','LX23','LX24','LX25','LX26','LX27'},
     {'LX10','LX11','LX12','LX13','LX23','LX24','LX25','LX26'}),
  ('LX29', 'OSBD por espigas racionales sin horizonte conjunto', {'L25':'LX28','R08':'LX30'},
     veto_presion | {'UC1','UC2','R08','L16','L25','T07','T08','F32','K10','J58','R03','R04','LX1','LX3','LX5','LX14','LX20'} | {k for k in grafo if k.startswith(('LU','LY'))},
     {'LX2','LX13','LX23','LX24','LX27','LX28','LX30','L24','R09','J57','J63','J64','A09'}),
  ('AC2', 'Paisaje y semilla concediendo sólo las secantes de (CU)', {'S17':'UC1'},
     veto_presion | {'S17','S11','S16','U01','U02','U03','U04','J62','J63','J64','A08','T07','T08','R03','R04','L13'},
     {'UC1','UC2','K05','K10','J57','R08','L25','L23','A06m','AC1'}),
  ('AC3', 'Paisaje y semilla con (CU) y sólo las pruebas del núcleo', {'S17':'UC1','J63':'UC3','J64':'UC1'},
     veto_presion | {'S17','S11','S16','J62','J63','J64','T07','T08','R03','R04','L13','K01','K04','K05','K10','UC2'},
     {'UC1','UC3','J57','U01','U02','U03','U04','R08','L25','L23','A06m','A09'}),
  ('T07', 'Paisaje propio con perfil cualitativo antes de recuperar la curvatura', {},
     veto_presion | veto_cu | veto_tasa | {'K10','A08','T08'},
     {'S17','J58','T03','T05','T06','S30','A06m','L16','R04'}),
  ('T08', 'De las escalas propias a las constantes clásicas', {},
     veto_presion | {'UC1','UC2','K10','A08'},
     {'J63','T07','J58','J55','S29'}),
  ('Q20', 'Promedio de la presión libre en unidades propias', {},
     veto_paisaje | veto_cu | veto_tasa | veto_gue | {'Q05'},
     {'J58','Q04','B05','S27','Q17','Q19'}),
  ('Q21', 'Ambos coeficientes propios antes de recuperar la curvatura', {},
     veto_campo | veto_cu | veto_tasa | veto_gue | {'Q05'},
     {'Q03','Q20','T03','J58'}),
  ('Q22', 'Ambos coeficientes cúbicos desde el promedio y el segundo orden', {},
     veto_paisaje | veto_gue | {'Q05','Q23','UC2'},
     {'Q03','Q20','J63','B05'}),
  ('Q23', 'Ambos coeficientes cúbicos por la vía original con recorte diádico', {},
     veto_paisaje | veto_gue | {'Q05','Q15','Q20','Q22'},
     {'J57','J64','Q03','Q04','B05'}),
  ('Q24', 'Ambos coeficientes cúbicos después del paisaje', {},
     {'Q05','Q15','Q20','Q21','Q22','Q23'},
     {'A09','Q09','S22','J64'}),
]

def ruta(final, cambios, ausentes, precisos):
    sub = {}
    def visitar(k):
        if k in sub:
            return
        assert meta[k][-2] == 'V', (k,meta[k])
        sub[k]=list(dict.fromkeys(cambios.get(z,z) for z in grafo[k]))
        for z in sub[k]:
            visitar(z)
    visitar(final)
    orden = list(TopologicalSorter(sub).static_order())
    assert orden[-1] == final
    assert not (ausentes & set(orden)), (final,ausentes & set(orden))
    assert precisos <= set(orden), (final,precisos-set(orden))
    for z in orden:
        assert z in pruebas and (base.parents[1] / pruebas[z]).is_file()
    if final in {'A09','AC3'}:
        assert all('/prueba/' in pruebas[z] and
                   not pruebas[z].endswith(('04_caras.md','60_compacidad.md'))
                   for z in orden)
    return orden, sub

salida = ['# Rutas de demostración y control del orden lógico','',
'Este documento se regenera mediante `python3 -B rutas.py` desde la carpeta de auditoría. Se parte de [DEPENDENCIAS](DEPENDENCIAS.md), no de un orden cronológico. La lista de cada ruta es un orden admisible de sus implicaciones. Sólo se permiten filas verificadas en el sentido de esa tabla. El control detecta cambios de versión, ciclos y uso de premisas excluidas entre las dependencias declaradas. La suficiencia de las premisas exige leer las pruebas.','',
'## Qué se cambia entre las pruebas','',
'- **Núcleo.** La [prueba de velocidad](prueba/06_velocidad.md) cubre a la vez la diferenciabilidad y el módulo por M14. La demostración F26–F32 conserva interés como contraste. No se necesita el capítulo alternativo de caras para aplicar M14.',
'- **Transporte.** C28 prueba una sola sustitución, con ventanas en C29 antes de obtener la frecuencia de buenos máximos y con alturas puntuales en J89 una vez comparadas las masas. J90 entrega la estimación gaussiana que usa J55. En J56 basta el test lineal de J89. Se mantienen las variantes C07–08, J53–54 y J86–88 para contrastar.',
'- **Refinamiento de potencia.** En JP7 la convergencia cuantitativa de las masas procede directamente de J84 y de la media de la etiqueta. La identidad finita JP6 precede a ese límite y sólo usa un test lineal. JP8 usa la variación total de los núcleos de J84 y el cambio de entrada para retirar el sesgo. En JQ3 se repiten la suavización y la comparación relativa de 54–55 con radios de potencia y la estimación de JP8. En JQ4 ya se dispone de piso y techo. El argumento no depende de J64 ni de la tasa más débil de la prueba mínima.',
'- **Con secantes dadas.** Se reemplaza S17 por UC1. En S18 y en el encaje de B03 cuando se usa, de S17 sólo se requiere la duplicación. El incremento en cada intervalo es comparable a su longitud por hipótesis en la ampliación. En las dos apariciones de incrementos adyacentes se dispone directamente del mismo control. No se traslada el lema de precio lejano a partir de una mera desigualdad determinista. Las cotas de K01–K10 y la [última sección de la conversión](prueba/61_conversion.md) dan la compacidad y el segundo orden por otra ruta.',
'- **Antes de la curvatura.** [T01–T03](alternativas/tangentes.md) y [T04–T07](alternativas/paisaje_propio.md) usan el límite cualitativo del perfil de J58. Este último conserva la comparación de masas, incluso la sumabilidad que asegura un límite de sus medias. Lo que se elimina es la necesidad de una tasa de aproximación browniana del perfil para identificar el paisaje en unidades propias. El paso a T08 incorpora por otra rama la derivada continua.',
'- **Dentro del manuscrito bajo (CU).** AC3 usa la misma sustitución S17 por UC1. En el inicio de [61](prueba/61_conversion.md) se toma por ahora sólo la comparabilidad de las unidades a partir de la ecuación del reloj y UC1. Con S19 y S22 ya se tienen (Momentos-E), (Origen-E), (Puente-E). El último apartado de 61 obtiene UC3 con tiempo n a tres medios. Se toma la aproximación de J60 y la construcción de la mezcla de J61, sin usar la comparación relativa ni derivar las secantes. En U01 basta UC1 para las secantes y UC3 para el equivalente. Los demás usos de J63 se sustituyen por UC3. La sustitución de J64 ocurre sólo en U01.',
'- **En el enlace.** L00 usa (Par). L01 usa además (Est). Se aplica sólo L00 para establecer (Est) en la referencia y el candidato. En A09 y AC2 se comparan las dos orientaciones y se obtiene la inversión con altura absoluta dentro de L23. La referencia usa la marginal reanclada de BSS v8 en R08. Para T07 se mantiene el contraste anterior por L16, con inversión de TASEP en R04. La localización común de A06m sólo usa la geometría y el recorte. El control de escape se verifica por separado en cada ruta antes de invocar el acoplamiento.',
'- **Del perfil al campo.** A09, AC2, AC3 y T07 pasan por [LU1–7](prueba/72_unicidad.md), que reemplaza la caracterización externa de la que trata O91. A10 se detiene en la ley desde una espiga. LF6 pasa por la simetría R10 de la propia referencia y los controles cuantitativos del equilibrio, sin usar leyes identificadas de los límites de OSBD.',
'- **Colas y máximos corridos.** En LX6 se sustituye la invariancia del horizonte y la de una única marginal por la misma construcción con [colas brownianas](alternativas/colas_horizonte.md). LX21 conserva el tratamiento de una columna en LW3 y sustituye la separación en LW4 por [dos huecos](alternativas/dos_huecos_inversos.md). Al remuestrear, en LZ9 y LW5 basta la [representación bilateral en una ventana](alternativas/bilateral_finita.md), con las marcas elegidas antes de pagar cada lista.',
'- **Operadores de espigas.** LX27 reconstruye [la identificación conjunta](alternativas/identificar_espigas.md) para operadores monótonos de marginales dadas, sin una acción por máximos supuesta en el candidato. LX29 usa LX28 en lugar de L25. Para verificar la referencia antes de L24 alcanza LX30, que sólo usa la cola marginal de LX2 con las dos inclinaciones vecinas.',
'- **Campo con tasa.** LW9 usa primero [N350 §1](lecturas/revisar_potencia_campo.md) para una única abscisa. Se reemplaza LF6 por LF8 gracias a [los dos telescopios](lecturas/desafio_masas.md) con el mismo extremo inverso y a la extensión por gráficos. La prueba de LW7 en ese caso prescinde del evento de variación. LW11 usa LG8 en una carta local de la columna. En ambas variantes, la [codificación](alternativas/potencia_campo.md) tiene dimensión acotada sin importar cuántas consultas pida la malla. Se usan sólo los cálculos geométricos y de transporte de N319, sin LM10.',
'- **Presión.** Se prohíben todas las filas Q en las rutas del perfil, la curvatura y el paisaje. Una cota exponencial del premio a tiempo finito o de su oscilación puede formar parte de ellas. No se usa para identificar el campo una fórmula de la presión, el coeficiente cúbico ni una distribución puntual conjeturada.',
'- **Dos presiones.** [Q20–22](alternativas/coeficiente.md) aíslan el promedio previo a (CU), su conversión por la tangente y la deducción cúbica directa por Taylor. [Q23](lecturas/presion.md) controla el recorte original de [E] en las unidades clásicas. [Q24](alternativas/semilla_a_presion.md) usa la conclusión de semilla del paisaje y la cola GUE como contraste. Ninguna de estas aplicaciones necesita el piso de las presiones de orden Q05.','',
'## Inventario','',
'| Meta | Implicaciones | Aristas | Pruebas distintas |',
'|---|---:|---:|---:|']
secciones=[]
for final, titulo, cambios, ausentes, precisos in contratos:
    orden, sub = ruta(final, cambios, ausentes, precisos)
    archivos=sorted({pruebas[k] for k in orden})
    aristas=sum(len(s) for s in sub.values())
    print(final,len(orden),'filas,',aristas,'aristas')
    salida.append(f'| {final} · {titulo} | {len(orden)} | {aristas} | {len(archivos)} |')
    secciones+=['',f'## {final} · {titulo}','',
                ' → '.join(orden),'',
                'Las filas iniciales en esta selección son '+', '.join(z for z in orden if not sub[z])+'.']
    aj=[f'{u} → {v} en '+', '.join(k for k in orden if u in grafo[k])
        for u,v in cambios.items()]
    if aj:
        secciones+=['','Sustituciones justificadas en la sección inicial. '+' y '.join(aj)+'.']
    if final=='A09':
        secciones+=['','### Correspondencia con el núcleo','',
                    '| Fuente de la prueba | Implicaciones de esta ruta |','|---|---|']
        for p in archivos:
            q=(base.parents[1]/p).relative_to(base)
            secciones+=[f'| [{q.stem}]({q}) | '+', '.join(k for k in orden if pruebas[k]==p)+' |']
(base/'RUTAS.md').write_text('\n'.join(salida+secciones)+'\n')
