# Rutas de demostración y control del orden lógico

Este documento se regenera mediante `python3 -B rutas.py` desde la carpeta de auditoría. Se parte de [DEPENDENCIAS](DEPENDENCIAS.md), no de un orden cronológico. La lista de cada ruta es un orden admisible de sus implicaciones. Sólo se permiten filas verificadas en el sentido de esa tabla. El control detecta cambios de versión, ciclos y uso de premisas excluidas entre las dependencias declaradas. La suficiencia de las premisas exige leer las pruebas.

## Qué se cambia entre las pruebas

- **Núcleo.** La [prueba de velocidad](prueba/06_velocidad.md) cubre a la vez la diferenciabilidad y el módulo por M14. La demostración F26–F32 conserva interés como contraste. No se necesita el capítulo alternativo de caras para aplicar M14.
- **Transporte.** C28 prueba una sola sustitución, con ventanas en C29 antes de obtener la frecuencia de buenos máximos y con alturas puntuales en J89 una vez comparadas las masas. J90 entrega la estimación gaussiana que usa J55. En J56 basta el test lineal de J89. Se mantienen las variantes C07–08, J53–54 y J86–88 para contrastar.
- **Refinamiento de potencia.** En JP7 la convergencia cuantitativa de las masas procede directamente de J84 y de la media de la etiqueta. La identidad finita JP6 precede a ese límite y sólo usa un test lineal. JP8 usa la variación total de los núcleos de J84 y el cambio de entrada para retirar el sesgo. En JQ3 se repiten la suavización y la comparación relativa de 54–55 con radios de potencia y la estimación de JP8. En JQ4 ya se dispone de piso y techo. El argumento no depende de J64 ni de la tasa más débil de la prueba mínima.
- **Con secantes dadas.** Se reemplaza S17 por UC1. En S18 y en el encaje de B03 cuando se usa, de S17 sólo se requiere la duplicación. El incremento en cada intervalo es comparable a su longitud por hipótesis en la ampliación. En las dos apariciones de incrementos adyacentes se dispone directamente del mismo control. No se traslada el lema de precio lejano a partir de una mera desigualdad determinista. Las cotas de K01–K10 y la [última sección de la conversión](prueba/61_conversion.md) dan la compacidad y el segundo orden por otra ruta.
- **Antes de la curvatura.** [T01–T03](alternativas/tangentes.md) y [T04–T07](alternativas/paisaje_propio.md) usan el límite cualitativo del perfil de J58. Este último conserva la comparación de masas, incluso la sumabilidad que asegura un límite de sus medias. Lo que se elimina es la necesidad de una tasa de aproximación browniana del perfil para identificar el paisaje en unidades propias. El paso a T08 incorpora por otra rama la derivada continua.
- **Dentro del manuscrito bajo (CU).** AC3 usa la misma sustitución S17 por UC1. En el inicio de [61](prueba/61_conversion.md) se toma por ahora sólo la comparabilidad de las unidades a partir de la ecuación del reloj y UC1. Con S19 y S22 ya se tienen (Momentos-E), (Origen-E), (Puente-E). El último apartado de 61 obtiene UC3 con tiempo n a tres medios. Se toma la aproximación de J60 y la construcción de la mezcla de J61, sin usar la comparación relativa ni derivar las secantes. En U01 basta UC1 para las secantes y UC3 para el equivalente. Los demás usos de J63 se sustituyen por UC3. La sustitución de J64 ocurre sólo en U01.
- **En el enlace.** L00 usa (Par). L01 usa además (Est). Se aplica sólo L00 para establecer (Est) en la referencia y el candidato. En A09 y AC2 se comparan las dos orientaciones y se obtiene la inversión con altura absoluta dentro de L23. La referencia usa la marginal reanclada de BSS v8 en R08. Para T07 se mantiene el contraste anterior por L16, con inversión de TASEP en R04. La localización común de A06m sólo usa la geometría y el recorte. El control de escape se verifica por separado en cada ruta antes de invocar el acoplamiento.
- **Del perfil al campo.** A09, AC2, AC3 y T07 pasan por [LU1–7](prueba/72_unicidad.md), que reemplaza la caracterización externa de la que trata O91. A10 se detiene en la ley desde una espiga. LF6 pasa por la simetría R10 de la propia referencia y los controles cuantitativos del equilibrio, sin usar leyes identificadas de los límites de OSBD.
- **Colas y máximos corridos.** En LX6 se sustituye la invariancia del horizonte y la de una única marginal por la misma construcción con [colas brownianas](alternativas/colas_horizonte.md). LX21 conserva el tratamiento de una columna en LW3 y sustituye la separación en LW4 por [dos huecos](alternativas/dos_huecos_inversos.md). Al remuestrear, en LZ9 y LW5 basta la [representación bilateral en una ventana](alternativas/bilateral_finita.md), con las marcas elegidas antes de pagar cada lista.
- **Operadores de espigas.** LX27 reconstruye [la identificación conjunta](alternativas/identificar_espigas.md) para operadores monótonos de marginales dadas, sin una acción por máximos supuesta en el candidato. LX29 usa LX28 en lugar de L25. Para verificar la referencia antes de L24 alcanza LX30, que sólo usa la cola marginal de LX2 con las dos inclinaciones vecinas.
- **Campo con tasa.** LW9 usa primero [N350 §1](lecturas/revisar_potencia_campo.md) para una única abscisa. Se reemplaza LF6 por LF8 gracias a [los dos telescopios](lecturas/desafio_masas.md) con el mismo extremo inverso y a la extensión por gráficos. La prueba de LW7 en ese caso prescinde del evento de variación. LW11 usa LG8 en una carta local de la columna. En ambas variantes, la [codificación](alternativas/potencia_campo.md) tiene dimensión acotada sin importar cuántas consultas pida la malla. Se usan sólo los cálculos geométricos y de transporte de N319, sin LM10.
- **Presión.** Se prohíben todas las filas Q en las rutas del perfil, la curvatura y el paisaje. Una cota exponencial del premio a tiempo finito o de su oscilación puede formar parte de ellas. No se usa para identificar el campo una fórmula de la presión, el coeficiente cúbico ni una distribución puntual conjeturada.
- **Dos presiones.** [Q20–22](alternativas/coeficiente.md) aíslan el promedio previo a (CU), su conversión por la tangente y la deducción cúbica directa por Taylor. [Q23](lecturas/presion.md) controla el recorte original de [E] en las unidades clásicas. [Q24](alternativas/semilla_a_presion.md) usa la conclusión de semilla del paisaje y la cola GUE como contraste. Ninguna de estas aplicaciones necesita el piso de las presiones de orden Q05.

## Inventario

| Meta | Implicaciones | Aristas | Pruebas distintas |
|---|---:|---:|---:|
| J57 · Perfil browniano a pendientes móviles | 203 | 647 | 52 |
| J64 · Segunda derivada y curvatura sin hipótesis de forma adicional | 208 | 664 | 54 |
| JP7 · Tasa de varianza por la identidad finita de masas | 205 | 678 | 54 |
| JQ4 · Regularidad de potencia mediante el reintento condicional y las diferencias superiores | 212 | 712 | 56 |
| A09 · Paisaje y semilla en unidades clásicas | 251 | 757 | 63 |
| A10 · Semilla desde una espiga sin la ley del campo completo | 242 | 742 | 62 |
| LF6 · Masas a tiempo finito sin identificar el campo ni usar GUE | 267 | 846 | 71 |
| LE9 · Tasa de semilla desde las masas, sin emplear convergencia cualitativa | 274 | 872 | 72 |
| LG8 · Semilla con potencia en T por conectores sin la caracterización de las hojas | 284 | 892 | 73 |
| LM12 · Tasa del campo por intercambio a tiempo finito, sin leyes límite de OSBD | 285 | 901 | 78 |
| LC4 · Exponente de doble logaritmo por el número de orígenes | 287 | 909 | 78 |
| LT8 · Tres geodésicas en el paisaje estándar, sin supuestos sobre OSBD | 7 | 8 | 4 |
| LY8 · Tasa logarítmica por separación de espigas, sin identificación cualitativa previa | 290 | 906 | 77 |
| LK5 · Cualquier número fijo de geodésicas por la hoja extendida | 8 | 9 | 4 |
| LK6 · Varias geodésicas por las filas de la hoja ordinaria | 8 | 9 | 5 |
| LZ11 · Potencia de una matriz fija por exploración y pruebas de barreras | 305 | 936 | 77 |
| LW9 · Potencia del campo a partir de barreras, sin tasa previa para la semilla | 282 | 890 | 76 |
| LW11 · Potencia del campo transfiriendo rectángulos de una semilla | 307 | 945 | 79 |
| LV18 · Franja de un supremo por un competidor local | 10 | 17 | 3 |
| LV25 · Regularidad condicional de alturas, sin OSBD | 13 | 20 | 5 |
| LV15 · Rectángulos mixtos de dimensión no acotada | 292 | 906 | 78 |
| LV27 · Cajas decrecientes en un bosque de tiempos | 297 | 916 | 80 |
| LX6 · Identificación por el horizonte obtenido desde colas brownianas | 255 | 766 | 64 |
| LX21 · Potencia por huecos invertidos y representación bilateral en una ventana | 295 | 913 | 80 |
| LX27 · Caracterización de operadores monótonos a partir de espigas racionales | 19 | 31 | 8 |
| LX29 · OSBD por espigas racionales sin horizonte conjunto | 263 | 781 | 69 |
| AC2 · Paisaje y semilla concediendo sólo las secantes de (CU) | 241 | 710 | 61 |
| AC3 · Paisaje y semilla con (CU) y sólo las pruebas del núcleo | 243 | 733 | 61 |
| T07 · Paisaje propio con perfil cualitativo antes de recuperar la curvatura | 238 | 718 | 63 |
| T08 · De las escalas propias a las constantes clásicas | 249 | 756 | 66 |
| Q20 · Promedio de la presión libre en unidades propias | 213 | 683 | 55 |
| Q21 · Ambos coeficientes propios antes de recuperar la curvatura | 219 | 704 | 56 |
| Q22 · Ambos coeficientes cúbicos desde el promedio y el segundo orden | 226 | 727 | 58 |
| Q23 · Ambos coeficientes cúbicos por la vía original con recorte diádico | 219 | 701 | 57 |
| Q24 · Ambos coeficientes cúbicos después del paisaje | 260 | 782 | 65 |

## J57 · Perfil browniano a pendientes móviles

F10 → F01 → F11 → J14 → F02 → F18 → F19 → M48 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S21 → J24 → S20 → H05 → B08 → S22 → J09 → B10 → B09 → S24 → S23 → J10 → C28 → S25 → C29 → S26 → S28 → J12 → J29 → C09 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C11 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C12 → Y06 → Y05 → J15 → H01 → J31 → C13 → Y07 → Y19 → H02 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J57

Las filas iniciales en esta selección son F10, F01, F11, J14.

## J64 · Segunda derivada y curvatura sin hipótesis de forma adicional

F10 → F01 → F11 → J14 → F02 → F18 → F19 → M48 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → F25 → M03 → M16 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → J59 → S20 → S21 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J60 → J61 → J62 → J63 → J64

Las filas iniciales en esta selección son F10, F01, F11, J14.

## JP7 · Tasa de varianza por la identidad finita de masas

F10 → F01 → F11 → J14 → F02 → F18 → F19 → M48 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S21 → J24 → S20 → H05 → B08 → S22 → J09 → B10 → B09 → S24 → S23 → J10 → C28 → S25 → JP6 → C29 → S26 → S28 → J12 → J29 → C09 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C11 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C12 → Y06 → Y05 → J15 → H01 → J31 → C13 → Y07 → Y19 → H02 → J39 → J17 → Y08 → Y22 → Y29 → J74 → J41 → Y20 → H03 → J18 → Y09 → Y30 → J75 → J42 → H04 → Y31 → J76 → H06 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J82 → J83 → J84 → JP1 → JP7

Las filas iniciales en esta selección son F10, F01, F11, J14.

## JQ4 · Regularidad de potencia mediante el reintento condicional y las diferencias superiores

F01 → F10 → F11 → J14 → F02 → F18 → F19 → M48 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M25 → M24 → C01 → M26 → C02 → C10 → M27 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → C03 → M55 → C04 → M56 → C05 → M57 → S01 → M59 → S02 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → J24 → S20 → S21 → H05 → J59 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → Y29 → J74 → J41 → Y20 → H03 → J18 → Y09 → Y30 → J75 → J42 → H04 → Y31 → J76 → H06 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J82 → J83 → J84 → JP1 → JP4 → JP7 → JP5 → JQ1 → JP8 → JQ3 → JQ4

Las filas iniciales en esta selección son F01, F10, F11, J14.

## A09 · Paisaje y semilla en unidades clásicas

R01 → F01 → F10 → F11 → J14 → L00 → A04 → L07 → LU2 → R08 → F02 → F18 → F19 → M48 → A06m → L01 → L02 → LU1 → A05 → L08 → R09 → F03 → F06 → F09 → F22 → L10 → L19 → L03 → LU3 → F04 → F07 → F23 → L11 → L04 → LU4 → LU5 → F08 → F24 → L05 → LU6 → F12 → M01 → L18 → LU7 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → L24 → F20 → M07 → L25 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S23 → S24 → B10 → B09 → S25 → C28 → S28 → S26 → J12 → J29 → C29 → S29 → Y01 → Y04 → S27 → J11 → Y12 → J26 → C09 → S30 → Y03 → Y18 → H07 → J01 → J13 → J30 → C11 → H01 → Y06 → Y05 → J15 → J31 → C12 → H02 → Y07 → Y19 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J60 → J57 → J61 → J62 → J63 → J64 → U01 → U04 → U03 → U02 → A01 → A02 → A03 → A06 → A07 → A08 → A09

Las filas iniciales en esta selección son R01, F01, F10, F11, J14, L00, A04, L07.

### Correspondencia con el núcleo

| Fuente de la prueba | Implicaciones de esta ruta |
|---|---|
| [01_modelo](prueba/01_modelo.md) | F01, F10, F02, F03, F06, F09, F04, F07, F08 |
| [02_apoyo](prueba/02_apoyo.md) | F11, F12, F13, F14, F15, F16 |
| [03_equilibrio](prueba/03_equilibrio.md) | F18, F19, F22, F23, F24, F17, F20, F25 |
| [04_listas](prueba/04_listas.md) | M03, M04, M05 |
| [05_semilla](prueba/05_semilla.md) | M01, M02 |
| [06_velocidad](prueba/06_velocidad.md) | M06, M07, M08, M10, M09, M11, M12, M13, M14 |
| [07_encaje](prueba/07_encaje.md) | M16, M17, M18, M19, M20 |
| [08_umbral](prueba/08_umbral.md) | M21, M22, M23, M24 |
| [09_intercambio](prueba/09_intercambio.md) | M25, M26, M27, M28 |
| [10_ruido](prueba/10_ruido.md) | M29, M30, M31, M32 |
| [11_momentos](prueba/11_momentos.md) | M33, M34, M35, M36 |
| [12_secantes](prueba/12_secantes.md) | M37, M38, M39, M40 |
| [13_bandas](prueba/13_bandas.md) | M41, M42, M43, M44 |
| [14_testigos](prueba/14_testigos.md) | M45, M46, M47 |
| [15_aristas](prueba/15_aristas.md) | M48, M49, M50, M51, M52, M53, M54 |
| [16_difusivo](prueba/16_difusivo.md) | M55, M56, M57, M59 |
| [17_contactos](prueba/17_contactos.md) | C02, C01, C03, C04, C05, C06 |
| [18_franja](prueba/18_franja.md) | S01, S02 |
| [19_replicas](prueba/19_replicas.md) | S03, S04, S05, S06 |
| [20_inmovilidad](prueba/20_inmovilidad.md) | S09, S10, S11, S12, S13 |
| [21_duplicacion](prueba/21_duplicacion.md) | S14, S15, S16, S17 |
| [22_escalas](prueba/22_escalas.md) | S18, S19, S20 |
| [23_puentes](prueba/23_puentes.md) | S21, S22, S23 |
| [24_tramos](prueba/24_tramos.md) | S24, S25 |
| [25_excesos](prueba/25_excesos.md) | S26, S27 |
| [26_cuatro](prueba/26_cuatro.md) | S28, S29, S30 |
| [28_mezcla](prueba/28_mezcla.md) | B08, B10, B09 |
| [29_ventanas](prueba/29_ventanas.md) | C28, C29, C09 |
| [30_maximos](prueba/30_maximos.md) | C10, C11, C12, C13 |
| [31_positivos](prueba/31_positivos.md) | H01, H02, H03, H04 |
| [32_derecha](prueba/32_derecha.md) | H05, H07, H06 |
| [33_ramas](prueba/33_ramas.md) | Y01, Y04, Y03, Y06, Y05 |
| [34_palabra](prueba/34_palabra.md) | Y07, Y08, Y09, Y10 |
| [35_franja](prueba/35_franja.md) | Y12, Y13, Y14, Y15 |
| [36_estabilidad](prueba/36_estabilidad.md) | Y18, Y19, Y20, Y21 |
| [37_borrar](prueba/37_borrar.md) | Y22 |
| [38_relleno](prueba/38_relleno.md) | J01, J02, J03, J04 |
| [39_premios](prueba/39_premios.md) | J06, J05, J07, J08 |
| [40_pasado](prueba/40_pasado.md) | J09, J10, J11 |
| [41_coronas](prueba/41_coronas.md) | J14, J12, J13, J15, J16 |
| [42_cambio](prueba/42_cambio.md) | J17, J18, J19 |
| [43_recuperar](prueba/43_recuperar.md) | J20, J21, J22, J23 |
| [44_datos](prueba/44_datos.md) | J24, J26, J27, J25, J28 |
| [45_sustitucion](prueba/45_sustitucion.md) | J29, J30, J31 |
| [46_conectores](prueba/46_conectores.md) | J32, J33 |
| [47_hileras](prueba/47_hileras.md) | J34, J35, J36 |
| [48_empalme](prueba/48_empalme.md) | J37, J38 |
| [49_masas](prueba/49_masas.md) | J39, J41, J40, J42 |
| [50_acoplar](prueba/50_acoplar.md) | J44, J46, J45, J47 |
| [51_factorizar](prueba/51_factorizar.md) | J48 |
| [52_abrir](prueba/52_abrir.md) | J51, J52, J89, J90 |
| [53_browniano](prueba/53_browniano.md) | J56, J55, J57 |
| [54_curvatura](prueba/54_curvatura.md) | J59, J60, J61 |
| [55_cocientes](prueba/55_cocientes.md) | J62, J63, J64 |
| [61_conversion](prueba/61_conversion.md) | U01, U04, U03, U02 |
| [70_interfaces](prueba/70_interfaces.md) | L00, L01, L02, L03, L04, L05, L18 |
| [71_barreras](prueba/71_barreras.md) | L07, L08, L10, L19, L11, L20, L21 |
| [72_transicion](prueba/72_transicion.md) | L22, L23, L24 |
| [72_unicidad](prueba/72_unicidad.md) | LU2, LU1, LU3, LU4, LU5, LU6, LU7, L25 |
| [73_referencia](prueba/73_referencia.md) | R01, R08, R09 |
| [74_osbd](prueba/74_osbd.md) | A01, A02, A03 |
| [75_tubos](prueba/75_tubos.md) | A04, A06m, A05, A06, A07 |
| [76_conclusion](prueba/76_conclusion.md) | A08, A09 |

## A10 · Semilla desde una espiga sin la ley del campo completo

R01 → F01 → F10 → F11 → J14 → L00 → A04 → L07 → R08 → F02 → F18 → F19 → M48 → A06m → L01 → L02 → A05 → L08 → R09 → F03 → F06 → F09 → F22 → L10 → L19 → L03 → F04 → F07 → F23 → L11 → L04 → F08 → F24 → L05 → F12 → M01 → L18 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → L24 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S23 → S24 → B10 → B09 → S25 → C28 → S28 → S26 → J12 → J29 → C29 → S29 → Y01 → Y04 → S27 → J11 → Y12 → J26 → C09 → S30 → Y03 → Y18 → H07 → J01 → J13 → J30 → C11 → H01 → Y06 → Y05 → J15 → J31 → C12 → H02 → Y07 → Y19 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J60 → J57 → J61 → J62 → J63 → J64 → U01 → U04 → U03 → U02 → A01 → A02 → A03 → A06 → A07 → A10

Las filas iniciales en esta selección son R01, F01, F10, F11, J14, L00, A04, L07.

## LF6 · Masas a tiempo finito sin identificar el campo ni usar GUE

LH1 → R01 → F10 → F01 → F11 → J14 → A04 → L00 → L07 → R08 → F02 → F18 → F19 → M48 → A05 → A06m → L01 → L02 → L08 → R09 → F03 → F06 → F09 → F22 → L10 → L19 → L03 → F04 → F07 → F23 → L11 → L04 → F08 → F24 → L05 → F12 → M01 → L18 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → R10 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S07 → S10 → K01 → S11 → K02 → S12 → S13 → K03 → S15 → K04 → S16 → K05 → S17 → S18 → S19 → J59 → S20 → S21 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U02 → U03 → LF1 → LF2 → LF3 → LF4 → LF5 → LF6

Las filas iniciales en esta selección son LH1, R01, F10, F01, F11, J14, A04, L00, L07.

## LE9 · Tasa de semilla desde las masas, sin emplear convergencia cualitativa

R01 → LH1 → F10 → F01 → F11 → J14 → A04 → L00 → L07 → R08 → F02 → F18 → F19 → M48 → A05 → A06m → L01 → L02 → L08 → R09 → F03 → F06 → F09 → F22 → L10 → L19 → L03 → F04 → F07 → F23 → L11 → L04 → F08 → F24 → L05 → F12 → M01 → L18 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → R10 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S07 → S10 → K01 → S11 → K02 → S12 → S13 → K03 → S15 → K04 → S16 → K05 → S17 → K06 → S18 → K07 → S19 → K08 → J59 → S20 → S21 → J24 → H05 → K09 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U02 → U03 → LF1 → LE7 → LF2 → LF3 → LF4 → LF5 → LF6 → LE8 → LE9

Las filas iniciales en esta selección son R01, LH1, F10, F01, F11, J14, A04, L00, L07.

## LG8 · Semilla con potencia en T por conectores sin la caracterización de las hojas

F01 → F10 → F11 → J14 → R01 → LH1 → A04 → L00 → L07 → F02 → F18 → F19 → M48 → R08 → A05 → A06m → L01 → L02 → L08 → F03 → F06 → F09 → F22 → R09 → L10 → L19 → L03 → F04 → F07 → F23 → L11 → L04 → F08 → F24 → L05 → F12 → M01 → L18 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → R10 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S07 → S10 → K01 → S11 → K02 → S12 → S13 → K03 → S15 → K04 → S16 → K05 → S17 → K06 → S18 → K07 → S19 → K08 → S20 → S21 → B01 → J59 → J24 → H05 → K09 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → S27 → Y01 → Y04 → J11 → Y12 → S29 → J26 → C09 → H07 → J01 → B02 → Y03 → Y18 → J13 → S30 → J30 → C11 → B03 → Y06 → Y05 → J15 → H01 → J31 → C12 → B04 → Y07 → Y19 → H02 → C13 → B05 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → LG1 → U02 → U03 → LG2 → LG3 → LF1 → LG4 → LF2 → LF3 → LF4 → LF5 → LF6 → LG5 → LG6 → LG7 → LG8

Las filas iniciales en esta selección son F01, F10, F11, J14, R01, LH1, A04, L00, L07.

## LM12 · Tasa del campo por intercambio a tiempo finito, sin leyes límite de OSBD

L00 → F01 → R01 → F10 → F11 → J14 → LH1 → A04 → L07 → A06m → L01 → L02 → F02 → F18 → F19 → M48 → R08 → LU2 → LU1 → A05 → L08 → L10 → L19 → L03 → F03 → F06 → F09 → F22 → R09 → L11 → L04 → F04 → F07 → F23 → L05 → F08 → F24 → L18 → F12 → M01 → L20 → F13 → M02 → L21 → F14 → L22 → F15 → L23 → F16 → R10 → F17 → M06 → F20 → M07 → F25 → M03 → M16 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S07 → S10 → K01 → S11 → K02 → S12 → S13 → K03 → S15 → K04 → S16 → K05 → S17 → K06 → S18 → K07 → S19 → K08 → S20 → S21 → J59 → J24 → H05 → K09 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → U02 → LE7 → LF1 → LM8 → LM10 → LF2 → LF3 → LF4 → LF5 → LF6 → LE8 → LM1 → LM2 → LM3 → LM4 → LM5 → LM6 → LM9 → LM12

Las filas iniciales en esta selección son L00, F01, R01, F10, F11, J14, LH1, A04, L07.

## LC4 · Exponente de doble logaritmo por el número de orígenes

F01 → R01 → F10 → F11 → J14 → LH1 → A04 → L00 → L07 → F02 → F18 → F19 → M48 → R08 → LU2 → A05 → A06m → L01 → L02 → LU1 → L08 → F03 → F06 → F09 → F22 → R09 → L10 → L19 → L03 → F04 → F07 → F23 → L11 → L04 → F08 → F24 → L05 → F12 → M01 → L18 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → R10 → F20 → M07 → F25 → M03 → M16 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S07 → S10 → K01 → S11 → K02 → S12 → S13 → K03 → S15 → K04 → S16 → K05 → S17 → K06 → S18 → K07 → S19 → K08 → S20 → S21 → J59 → J24 → H05 → K09 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → U02 → LE7 → LF1 → LM8 → LM10 → LF2 → LC2 → LF3 → LF4 → LF5 → LF6 → LE8 → LM1 → LM2 → LM3 → LM4 → LM5 → LM6 → LC1 → LC3 → LC4

Las filas iniciales en esta selección son F01, R01, F10, F11, J14, LH1, A04, L00, L07.

## LT8 · Tres geodésicas en el paisaje estándar, sin supuestos sobre OSBD

LT5 → R01 → LT1 → LT7 → LT2 → LT6 → LT8

Las filas iniciales en esta selección son LT5, R01.

## LY8 · Tasa logarítmica por separación de espigas, sin identificación cualitativa previa

L00 → R01 → F01 → F10 → F11 → J14 → LH1 → A04 → L07 → LT3 → A06m → L01 → L02 → R08 → LU2 → LU1 → LT1 → F02 → F18 → F19 → M48 → A05 → L08 → L10 → L19 → L03 → R09 → LY1 → LT2 → F03 → F06 → F09 → F22 → L11 → L04 → LY2 → LT4 → F04 → F07 → F23 → L05 → LY3 → F08 → F24 → L18 → LY4 → F12 → M01 → L20 → F13 → M02 → L21 → F14 → L22 → F15 → L23 → F16 → R10 → F17 → M06 → F20 → M07 → F25 → M03 → M16 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S07 → S10 → K01 → S11 → K02 → S12 → S13 → K03 → S15 → K04 → S16 → K05 → S17 → K06 → S18 → K07 → S19 → K08 → S20 → S21 → J59 → J24 → H05 → K09 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → U02 → LE7 → LF1 → LM10 → LF2 → LF3 → LF4 → LF5 → LF6 → LE8 → LM1 → LM2 → LY5 → LY6 → LY7 → LY8

Las filas iniciales en esta selección son L00, R01, F01, F10, F11, J14, LH1, A04, L07, LT3.

## LK5 · Cualquier número fijo de geodésicas por la hoja extendida

R01 → LK1 → LT1 → LT7 → LK2 → LT2 → LK4 → LK5

Las filas iniciales en esta selección son R01, LK1.

## LK6 · Varias geodésicas por las filas de la hoja ordinaria

R01 → LK1 → LT1 → LT7 → LK2 → LT2 → LK4 → LK6

Las filas iniciales en esta selección son R01, LK1.

## LZ11 · Potencia de una matriz fija por exploración y pruebas de barreras

R01 → L00 → F01 → F10 → F11 → J14 → LH1 → A04 → L07 → LT3 → R08 → LU2 → LT1 → LZ6 → A06m → L01 → L02 → LU1 → F02 → F18 → F19 → M48 → A05 → L08 → R09 → LY1 → LT2 → L10 → L19 → L03 → F03 → F06 → F09 → F22 → LY2 → LT4 → LZ7 → L11 → L04 → F04 → F07 → F23 → LY3 → L05 → F08 → F24 → LY4 → L18 → F12 → M01 → L20 → F13 → M02 → L21 → F14 → L22 → F15 → L23 → F16 → R10 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S07 → S14 → S09 → K01 → S10 → K02 → S11 → K03 → S12 → S13 → K04 → S15 → K05 → S16 → K06 → S17 → K07 → S18 → K08 → S19 → K09 → S20 → S21 → J59 → J24 → H05 → B01 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → B02 → J13 → S30 → J30 → C11 → Y06 → Y05 → B03 → J15 → H01 → J31 → C12 → Y07 → Y19 → B04 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → B05 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → LG1 → U02 → LZ1 → LG2 → LG3 → LF1 → LZ4 → LZ8 → LG4 → LF2 → LZ9 → LF3 → LF4 → LF5 → LF6 → LG5 → LZ10 → LG6 → LG7 → LG8 → LZ2 → LZ3 → LZ5 → LZ11

Las filas iniciales en esta selección son R01, L00, F01, F10, F11, J14, LH1, A04, L07, LT3.

## LW9 · Potencia del campo a partir de barreras, sin tasa previa para la semilla

R01 → L00 → F01 → F10 → F11 → J14 → LH1 → A04 → LT3 → LT1 → R08 → LU2 → LZ6 → A06m → LU1 → F02 → F18 → F19 → M48 → A05 → LT2 → R09 → LY1 → F03 → F06 → F09 → F22 → LZ7 → LT4 → LY2 → F04 → F07 → F23 → LY3 → F08 → F24 → LY4 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S07 → S14 → S09 → K01 → S10 → K02 → S11 → K03 → S12 → S13 → K04 → S15 → K05 → S16 → K06 → S17 → K07 → S18 → K08 → S19 → K09 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → U02 → LZ1 → LF1 → LZ4 → LZ8 → LW8 → LF2 → LW1 → LZ9 → LF3 → LF4 → LF5 → LF7 → LF8 → LW2 → LZ10 → LW3 → LW6 → LW4 → LW5 → LW7 → LW9

Las filas iniciales en esta selección son R01, L00, F01, F10, F11, J14, LH1, A04, LT3.

Sustituciones justificadas en la sección inicial. LF6 → LF8 en LW2, LZ10.

## LW11 · Potencia del campo transfiriendo rectángulos de una semilla

R01 → L00 → F01 → F10 → F11 → J14 → LH1 → A04 → L07 → LT3 → LT1 → R08 → LU2 → LZ6 → A06m → L01 → L02 → LU1 → F02 → F18 → F19 → M48 → A05 → L08 → LT2 → R09 → LY1 → L10 → L19 → L03 → F03 → F06 → F09 → F22 → LT4 → LZ7 → LY2 → L11 → L04 → F04 → F07 → F23 → LY3 → L05 → F08 → F24 → LY4 → L18 → F12 → M01 → L20 → F13 → M02 → L21 → F14 → L22 → F15 → L23 → F16 → R10 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S07 → S14 → S09 → K01 → S10 → K02 → S11 → K03 → S12 → S13 → K04 → S15 → K05 → S16 → K06 → S17 → K07 → S18 → K08 → S19 → K09 → S20 → S21 → J59 → J24 → H05 → B01 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → B02 → J13 → S30 → J30 → C11 → Y06 → Y05 → B03 → J15 → H01 → J31 → C12 → Y07 → Y19 → B04 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → B05 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → LG1 → U02 → LZ1 → LG2 → LG3 → LF1 → LZ4 → LZ8 → LW8 → LG4 → LF2 → LW1 → LZ9 → LF3 → LF4 → LF5 → LF6 → LG5 → LZ10 → LG6 → LW6 → LG7 → LG8 → LZ2 → LW10 → LW11

Las filas iniciales en esta selección son R01, L00, F01, F10, F11, J14, LH1, A04, L07, LT3.

## LV18 · Franja de un supremo por un competidor local

R01 → LV1 → LV2 → LV3 → LV5 → LV4 → LV6 → LV16 → LV17 → LV18

Las filas iniciales en esta selección son R01.

## LV25 · Regularidad condicional de alturas, sin OSBD

R01 → LV1 → LV23 → LV2 → LV3 → LV8 → LV5 → LV9 → LV10 → LV19 → LV20 → LV24 → LV25

Las filas iniciales en esta selección son R01.

## LV15 · Rectángulos mixtos de dimensión no acotada

R01 → L00 → F01 → F10 → F11 → J14 → LH1 → A04 → LT3 → LT1 → R08 → LU2 → LZ6 → LV1 → A06m → LU1 → F02 → F18 → F19 → M48 → A05 → LT2 → R09 → LY1 → LV2 → LV3 → F03 → F06 → F09 → F22 → LZ7 → LT4 → LY2 → LV8 → LV5 → F04 → F07 → F23 → LY3 → LV9 → F08 → F24 → LY4 → LV10 → F12 → M01 → LV11 → F13 → M02 → LV14 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S07 → S14 → S09 → K01 → S10 → K02 → S11 → K03 → S12 → S13 → K04 → S15 → K05 → S16 → K06 → S17 → K07 → S18 → K08 → S19 → K09 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → U02 → LZ1 → LF1 → LZ4 → LZ8 → LW8 → LF2 → LW1 → LZ9 → LF3 → LF4 → LF5 → LF7 → LF8 → LW2 → LZ10 → LW3 → LW6 → LW4 → LW5 → LW7 → LW9 → LV15

Las filas iniciales en esta selección son R01, L00, F01, F10, F11, J14, LH1, A04, LT3.

Sustituciones justificadas en la sección inicial. LF6 → LF8 en LW2, LZ10.

## LV27 · Cajas decrecientes en un bosque de tiempos

R01 → L00 → F01 → F10 → F11 → J14 → LH1 → A04 → LT3 → LT1 → R08 → LU2 → LZ6 → LV1 → LV23 → A06m → LU1 → F02 → F18 → F19 → M48 → LV26 → A05 → LT2 → R09 → LY1 → LV2 → LV3 → F03 → F06 → F09 → F22 → LZ7 → LT4 → LY2 → LV8 → LV5 → F04 → F07 → F23 → LY3 → LV9 → F08 → F24 → LY4 → LV10 → F12 → M01 → LV19 → F13 → M02 → LV20 → F14 → LV21 → LV24 → F15 → LV25 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S07 → S14 → S09 → K01 → S10 → K02 → S11 → K03 → S12 → S13 → K04 → S15 → K05 → S16 → K06 → S17 → K07 → S18 → K08 → S19 → K09 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → U02 → LZ1 → LF1 → LZ4 → LZ8 → LW8 → LF2 → LW1 → LZ9 → LF3 → LF4 → LF5 → LF7 → LF8 → LW2 → LZ10 → LW3 → LW6 → LW4 → LW5 → LW7 → LW9 → LV27

Las filas iniciales en esta selección son R01, L00, F01, F10, F11, J14, LH1, A04, LT3.

Sustituciones justificadas en la sección inicial. LF6 → LF8 en LW2, LZ10.

## LX6 · Identificación por el horizonte obtenido desde colas brownianas

R01 → F01 → F10 → F11 → J14 → L00 → A04 → L07 → LX1 → LX2 → F02 → F18 → F19 → M48 → A06m → L01 → L02 → LU1 → A05 → L08 → LX3 → F03 → F06 → F09 → F22 → L10 → L19 → L03 → LX4 → F04 → F07 → F23 → L11 → L04 → LX5 → F08 → F24 → L05 → LU3 → R09 → F12 → M01 → L18 → LU4 → LU5 → F13 → M02 → L20 → LU6 → F14 → L21 → LU7 → F15 → L22 → F16 → L23 → F17 → M06 → L24 → F20 → M07 → L25 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S23 → S24 → B10 → B09 → S25 → C28 → S28 → S26 → J12 → J29 → C29 → S29 → Y01 → Y04 → S27 → J11 → Y12 → J26 → C09 → S30 → Y03 → Y18 → H07 → J01 → J13 → J30 → C11 → H01 → Y06 → Y05 → J15 → J31 → C12 → H02 → Y07 → Y19 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J60 → J57 → J61 → J62 → J63 → J64 → U01 → U04 → U03 → U02 → A01 → A02 → A03 → A06 → A07 → A08 → A09 → LX6

Las filas iniciales en esta selección son R01, F01, F10, F11, J14, L00, A04, L07, LX1, LX2.

Sustituciones justificadas en la sección inicial. R08 → LX5 en R09 y LU2 → LX5 en LU3, LU5.

## LX21 · Potencia por huecos invertidos y representación bilateral en una ventana

R01 → L00 → F01 → F10 → F11 → J14 → LH1 → A04 → LX1 → LX2 → LX7 → LX15 → LT1 → LV1 → A06m → F02 → F18 → F19 → M48 → A05 → LX3 → LX16 → LT2 → LX9 → LV2 → LX17 → F03 → F06 → F09 → F22 → LX4 → LZ7 → LX8 → LV8 → LX18 → F04 → F07 → F23 → LX5 → LX10 → LX11 → LX12 → LX19 → F08 → F24 → R09 → LX13 → LX20 → F12 → M01 → LX14 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S07 → S14 → S09 → K01 → S10 → K02 → S11 → K03 → S12 → S13 → K04 → S15 → K05 → S16 → K06 → S17 → K07 → S18 → K08 → S19 → K09 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → JP6 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y29 → J74 → Y20 → H03 → J40 → J18 → Y09 → J42 → Y30 → J75 → H04 → Y10 → Y31 → J76 → H06 → J48 → J77 → J02 → Y13 → J81 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J80 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J82 → J47 → J83 → J51 → J84 → J52 → JP1 → J89 → JP4 → JP7 → J90 → J56 → JP5 → JQ1 → J55 → JP8 → J60 → JQ3 → J61 → J62 → J63 → J64 → U01 → U03 → U02 → LZ1 → LF1 → LZ4 → LZ8 → LW8 → LF2 → LW1 → LZ9 → LF3 → LF4 → LF5 → LF7 → LF8 → LW2 → LZ10 → LW3 → LW6 → LW4 → LW5 → LW7 → LW9 → LX21

Las filas iniciales en esta selección son R01, L00, F01, F10, F11, J14, LH1, A04, LX1, LX2, LX7, LX15.

Sustituciones justificadas en la sección inicial. LY4 → LX14 en LW4 y LZ6 → LX20 en LZ9, LW5 y LF6 → LF8 en LW2, LZ10 y R08 → LX5 en R09.

## LX27 · Caracterización de operadores monótonos a partir de espigas racionales

L00 → R01 → LX7 → LX23 → LT1 → LV1 → LX24 → LT2 → LX9 → LV2 → LX25 → LX8 → LV8 → LX10 → LX11 → LX12 → LX13 → LX26 → LX27

Las filas iniciales en esta selección son L00, R01, LX7.

## LX29 · OSBD por espigas racionales sin horizonte conjunto

R01 → F01 → F10 → F11 → J14 → L00 → A04 → LX7 → L07 → LX2 → LX23 → LT1 → LV1 → F02 → F18 → F19 → M48 → A06m → L01 → L02 → A05 → L08 → LX30 → LX24 → LT2 → LX9 → LV2 → F03 → F06 → F09 → F22 → L10 → L19 → L03 → R09 → LX25 → LX8 → LV8 → F04 → F07 → F23 → L11 → L04 → LX10 → LX11 → LX12 → F08 → F24 → L05 → LX13 → F12 → M01 → L18 → LX26 → F13 → M02 → L20 → LX27 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → L24 → F20 → M07 → LX28 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S23 → S24 → B10 → B09 → S25 → C28 → S28 → S26 → J12 → J29 → C29 → S29 → Y01 → Y04 → S27 → J11 → Y12 → J26 → C09 → S30 → Y03 → Y18 → H07 → J01 → J13 → J30 → C11 → H01 → Y06 → Y05 → J15 → J31 → C12 → H02 → Y07 → Y19 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J60 → J57 → J61 → J62 → J63 → J64 → U01 → U04 → U03 → U02 → A01 → A02 → A03 → A06 → A07 → A08 → A09 → LX29

Las filas iniciales en esta selección son R01, F01, F10, F11, J14, L00, A04, LX7, L07, LX2.

Sustituciones justificadas en la sección inicial. L25 → LX28 en A08 y R08 → LX30 en R09.

## AC2 · Paisaje y semilla concediendo sólo las secantes de (CU)

L00 → R01 → A04 → F10 → F01 → F11 → J14 → L07 → A06m → L01 → L02 → LU1 → LU2 → R08 → A05 → F02 → F18 → F19 → M48 → L08 → L10 → L19 → L03 → LU3 → R09 → F03 → F06 → F09 → F22 → L11 → L04 → LU4 → LU5 → F04 → F07 → F23 → L05 → LU6 → F08 → F24 → L18 → LU7 → F12 → M01 → L20 → F13 → M02 → L21 → F14 → L22 → F15 → L23 → F16 → L24 → F17 → M06 → L25 → F20 → M07 → F25 → M03 → M16 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → UC1 → M17 → S18 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S07 → S19 → S14 → K01 → J24 → S21 → H05 → S20 → K02 → B08 → S22 → J09 → K03 → B10 → B09 → S24 → S23 → J10 → K04 → C28 → S25 → K05 → C29 → S26 → S28 → J12 → J29 → K06 → C09 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → K07 → C11 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → K08 → C12 → Y06 → Y05 → J15 → H01 → J31 → K09 → C13 → Y07 → Y19 → H02 → K10 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → UC2 → J57 → AC1 → AC2

Las filas iniciales en esta selección son L00, R01, A04, F10, F01, F11, J14, L07.

Sustituciones justificadas en la sección inicial. S17 → UC1 en S18.

## AC3 · Paisaje y semilla con (CU) y sólo las pruebas del núcleo

F10 → F01 → F11 → J14 → R01 → L00 → A04 → L07 → F02 → F18 → F19 → M48 → LU2 → R08 → A06m → L01 → L02 → LU1 → A05 → L08 → F03 → F06 → F09 → F22 → R09 → L10 → L19 → L03 → LU3 → F04 → F07 → F23 → L11 → L04 → LU4 → LU5 → F08 → F24 → L05 → LU6 → F12 → M01 → L18 → LU7 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → L24 → F20 → M07 → L25 → F25 → M03 → M16 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → UC1 → M17 → S18 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S19 → S14 → S21 → J59 → J24 → H05 → S20 → B08 → S22 → J09 → B10 → B09 → S24 → S23 → J10 → C28 → S25 → C29 → S26 → S28 → J12 → J29 → C09 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C11 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C12 → Y06 → Y05 → J15 → H01 → J31 → C13 → Y07 → Y19 → H02 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J60 → J57 → J61 → UC3 → U01 → U04 → U03 → U02 → A01 → A02 → A03 → A06 → A07 → A08 → A09 → AC3

Las filas iniciales en esta selección son F10, F01, F11, J14, R01, L00, A04, L07.

Sustituciones justificadas en la sección inicial. S17 → UC1 en S18 y J63 → UC3 en U01, A01, A02, A09 y J64 → UC1 en U01.

## T07 · Paisaje propio con perfil cualitativo antes de recuperar la curvatura

A04 → L00 → R01 → F01 → F10 → F11 → J14 → L07 → R02 → A06m → L02 → L01 → A05 → LU1 → LU2 → F02 → F18 → F19 → M48 → L08 → R03 → L03 → L10 → L13 → LU3 → F03 → F06 → F09 → F22 → R04 → R05 → L04 → L11 → LU4 → LU5 → F04 → F07 → F23 → L05 → LU6 → F08 → F24 → L06 → LU7 → F12 → M01 → L09 → F13 → M02 → L12 → F14 → L14 → F15 → L15 → F16 → L16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J49 → J51 → J58 → T01 → T02 → T03 → T04 → T05 → T06 → T07

Las filas iniciales en esta selección son A04, L00, R01, F01, F10, F11, J14, L07, R02.

## T08 · De las escalas propias a las constantes clásicas

A04 → L00 → R01 → F01 → F10 → F11 → J14 → L07 → R02 → A06m → L02 → L01 → A05 → LU1 → LU2 → F02 → F18 → F19 → M48 → L08 → R03 → L03 → L10 → L13 → LU3 → F03 → F06 → F09 → F22 → R04 → R05 → L04 → L11 → LU4 → LU5 → F04 → F07 → F23 → L05 → LU6 → F08 → F24 → L06 → LU7 → F12 → M01 → L09 → F13 → M02 → L12 → F14 → L14 → F15 → L15 → F16 → L16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → J24 → H05 → J59 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → Y01 → Y04 → S27 → J11 → Y12 → S29 → J26 → C09 → Y03 → Y18 → H07 → J01 → J13 → S30 → J30 → C11 → Y06 → Y05 → J15 → H01 → J31 → C12 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J49 → J51 → J58 → J52 → T01 → J89 → T02 → J90 → J56 → T03 → J55 → T04 → J60 → T05 → J61 → T06 → J62 → T07 → J63 → T08

Las filas iniciales en esta selección son A04, L00, R01, F01, F10, F11, J14, L07, R02.

## Q20 · Promedio de la presión libre en unidades propias

F01 → F10 → F11 → J14 → F02 → F18 → F19 → M48 → Q01 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → B01 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → S27 → Y01 → Y04 → J11 → Y12 → S29 → J26 → C09 → Q04 → Q15 → B02 → H07 → J01 → Y03 → Y18 → J13 → S30 → J30 → C11 → Q14 → B03 → Y06 → Y05 → J15 → H01 → J31 → C12 → B04 → Y07 → Y19 → H02 → C13 → B05 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → Q16 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J49 → J51 → J58 → Q17 → Q18 → Q19 → Q20

Las filas iniciales en esta selección son F01, F10, F11, J14.

## Q21 · Ambos coeficientes propios antes de recuperar la curvatura

F01 → F10 → F11 → J14 → F02 → F18 → F19 → M48 → Q02 → Q01 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → Q03 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → B01 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → S27 → Y01 → Y04 → J11 → Y12 → S29 → J26 → C09 → Q04 → Q15 → B02 → H07 → J01 → Y03 → Y18 → J13 → S30 → J30 → C11 → Q14 → B03 → Y06 → Y05 → J15 → H01 → J31 → C12 → B04 → Y07 → Y19 → H02 → C13 → B05 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → Q16 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J49 → J51 → J58 → Q17 → T01 → Q18 → T02 → Q19 → T03 → Q20 → Q21

Las filas iniciales en esta selección son F01, F10, F11, J14.

## Q22 · Ambos coeficientes cúbicos desde el promedio y el segundo orden

F01 → F10 → F11 → J14 → F02 → F18 → F19 → M48 → Q02 → Q01 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → Q03 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → B01 → J24 → H05 → J59 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → S27 → Y01 → Y04 → J11 → Y12 → S29 → J26 → C09 → Q04 → Q15 → B02 → H07 → J01 → Y03 → Y18 → J13 → S30 → J30 → C11 → Q14 → B03 → Y06 → Y05 → J15 → H01 → J31 → C12 → B04 → Y07 → Y19 → H02 → C13 → B05 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → Q16 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J49 → J51 → J58 → J52 → Q17 → J89 → Q18 → J90 → J56 → Q19 → J55 → Q20 → J60 → J61 → J62 → J63 → Q22

Las filas iniciales en esta selección son F01, F10, F11, J14.

## Q23 · Ambos coeficientes cúbicos por la vía original con recorte diádico

F01 → F10 → F11 → J14 → F02 → Q02 → F18 → F19 → M48 → Q01 → F03 → F06 → F09 → F22 → F04 → F07 → F23 → F08 → F24 → F12 → M01 → F13 → M02 → F14 → F15 → F16 → F17 → M06 → F20 → M07 → F25 → M03 → M16 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → Q03 → M17 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → B01 → J24 → H05 → J59 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → S27 → Y01 → Y04 → J11 → Y12 → S29 → J26 → C09 → Q04 → B02 → H07 → J01 → Y03 → Y18 → J13 → S30 → J30 → C11 → B03 → Y06 → Y05 → J15 → H01 → J31 → C12 → B04 → Y07 → Y19 → H02 → C13 → B05 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J57 → J60 → J61 → J62 → J63 → J64 → Q23

Las filas iniciales en esta selección son F01, F10, F11, J14.

## Q24 · Ambos coeficientes cúbicos después del paisaje

Q06 → F01 → F10 → F11 → R01 → J14 → L00 → A04 → L07 → F02 → F18 → F19 → M48 → Q02 → LU2 → R08 → A06m → L01 → L02 → LU1 → A05 → L08 → Q01 → F03 → F06 → F09 → F22 → R09 → L10 → L19 → L03 → LU3 → Q08 → F04 → F07 → F23 → L11 → L04 → LU4 → LU5 → F08 → F24 → L05 → LU6 → F12 → M01 → L18 → LU7 → F13 → M02 → L20 → F14 → L21 → F15 → L22 → F16 → L23 → F17 → M06 → L24 → F20 → M07 → L25 → M16 → F25 → M03 → M21 → M04 → M05 → M08 → M10 → M09 → M11 → M12 → M13 → M14 → M17 → Q03 → M18 → M19 → M20 → M22 → M45 → M37 → M23 → M38 → M24 → M25 → C02 → M26 → C01 → M27 → C10 → M28 → M29 → M33 → M30 → M34 → M31 → M35 → M32 → M36 → M39 → M41 → M40 → M42 → M46 → M43 → M44 → M47 → M49 → M50 → M51 → M52 → M53 → M54 → M55 → C03 → M56 → C04 → M57 → C05 → S01 → M59 → S02 → C06 → S03 → S04 → S05 → S06 → S09 → S14 → S10 → S11 → S12 → S13 → S15 → S16 → S17 → S18 → S19 → S20 → S21 → J59 → J24 → H05 → J09 → S22 → B08 → J10 → S24 → S23 → B10 → B09 → S25 → C28 → S26 → S28 → J12 → J29 → C29 → S27 → Y01 → Y04 → J11 → Y12 → S29 → J26 → C09 → Q04 → H07 → J01 → Y03 → Y18 → J13 → S30 → J30 → C11 → Q07 → Y06 → Y05 → J15 → H01 → J31 → C12 → Q09 → Y07 → Y19 → H02 → C13 → J39 → J17 → Y08 → Y22 → J41 → Y20 → H03 → J40 → J18 → Y09 → J42 → H04 → Y10 → H06 → J48 → J02 → Y13 → J03 → J06 → Y14 → J05 → J04 → Y15 → J07 → Y21 → J08 → J16 → J27 → J19 → J20 → J21 → J22 → J23 → J25 → J32 → J28 → J33 → J34 → J35 → J36 → J37 → J38 → J44 → J46 → J45 → J47 → J51 → J52 → J89 → J90 → J56 → J55 → J60 → J57 → J61 → J62 → J63 → J64 → U01 → U04 → U03 → U02 → A01 → A02 → A03 → A06 → A07 → A08 → A09 → Q24

Las filas iniciales en esta selección son Q06, F01, F10, F11, R01, J14, L00, A04, L07.
