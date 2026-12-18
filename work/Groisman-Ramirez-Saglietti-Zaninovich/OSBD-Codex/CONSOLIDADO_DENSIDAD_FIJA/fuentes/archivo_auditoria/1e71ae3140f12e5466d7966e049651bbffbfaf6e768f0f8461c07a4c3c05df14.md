# Auditoría de la universalidad KPZ para OSBD

**Dictamen en curso.** La verificación del ensamblado comprueba el paso desde los insumos declarados hasta las conclusiones. El veredicto de la cadena completa se reserva hasta terminar las lecturas integrales. El corte inicial es el 14 de diciembre de 2026. Las claves remiten al [grafo por lema](DEPENDENCIAS.md) y al [inventario con fechas y huellas](VERSIONES.tsv). Las conclusiones son de una auditoría matemática interna asistida por IA. No equivalen a revisión por pares externa.

## Fallo por enunciado

| Enunciado | Estado en esta revisión | Condición o deuda |
|---|---|---|
| Forma, equilibrios y parametrización interior | Verificados sin (CU) | F01–F32, primer momento absoluto, gradientes enteros y densidad determinista para la unicidad |
| Cotas de la varianza espacial y primer desacuerdo | Verificados sin (CU) | $j/c-o(1)\le V_n/n\le C$, momentos difusivos y vacío exponencial en $n\delta^2$ bajo la ley ordinaria |
| Límite de la varianza y principio de invariancia | Verificados sin (CU) | J39–J57 y J65. La varianza por sitio tiende a $2M_\infty(r)/v'(r)> v(r)/v'(r)>0$ y (IB) vale a pendientes móviles |
| Duplicación y reloj con exponentes de altura entre cero y un medio | Verificados sin (CU) | III.80–85. Después de III.102 la unidad de altura es comparable a la raíz cúbica del tiempo |
| (CU) y segunda derivada estrictamente positiva | Verificadas sin hipótesis de curvatura | J59–J64. En particular $v''>0$ en $I$, con módulo de Dini local |
| Identificación abstracta de la transición y del campo | Verificada como implicación | L00–L16, variante L17. Hipótesis geométricas, (Par), (Est) y (Tubos), y (Adj) en la referencia |
| Paisaje de referencia | Verificado | R01–R07 y vía más corta A04–A05. Enunciados externos en las versiones citadas |
| Compacidad en las unidades propias | Verificada sin (CU) | S18–S30. Bajo (CU) ya se obtienen las potencias de KPZ. K01–K10 dan una segunda prueba bajo (CU) y (Momentos-E), activadas estas últimas por S07 |
| Paisaje en unidades propias antes de aplicar la curvatura | Ensamblado verificado | T01–T07, con (IB) cualitativo a pendientes móviles, cotas previas al segundo orden y comparación abstracta |
| Convergencia de OSBD bajo la sola (CU) | Ensamblado verificado | AC1–AC2 con sustitución de S17 por UC1. UC2 obtiene el segundo orden también en esta ruta |
| Convergencia de OSBD incondicional en el interior | Ensamblado verificado | A01–A08 desde U01–U04, J57, J63–J64. Contraste T08. En curso el examen integral de antecedentes |
| Ley de semilla con centro exacto y momentos | Ensamblado verificado | A09. Con piso, o en la ley condicionada al acceso. El centro usa la dirección de cada tiempo |
| Otros datos, orígenes y caminos | Condicional | [Examen separado](OTROS_DATOS.md). Ver las leyes de entrada de D01–D07 |
| Coeficiente exacto de ambas presiones | Verificado en vías separadas | Q20–24. $\chi^2/48$ en escala $b^2w_b$ y $\chi^2 v''/24=\sigma^3/12$ en escala $b^3$. Ninguna presión es insumo del paisaje |

## Primer bloque examinado

Se reconstruyó la comparación tomando primero II.28–29, luego las interfaces y los mecanismos en cada modelo. Las dos lecturas de las barreras calculan un costo $C d^{6/5}$ por losa de duración $d$, tras cuatro promedios independientes y con el supremo sobre el instante del paso fuera del promedio. Queda $C T d^{1/5}$ al iterar. Sólo entonces se eliminan las traslaciones por continuidad. La desintegración se hace en restricciones de masa finita y se usa el soporte pleno en una norma sublineal para recuperar las entradas deterministas. Los detalles están en [interfaces](prueba/70_interfaces.md), [barreras](prueba/71_barreras.md), [transición](prueba/72_transicion.md) y [segunda lectura](lecturas/losa.md).

La [prueba de referencia](prueba/73_referencia.md) conserva el conteo de saltos de altura en la inversión de TASEP y usa el teorema 3.8 de MQR, con el cero incluido en las evaluaciones. Se confrontaron en la fuente los enunciados precisos de DOV, MQR y DZ. La [alternativa común de cinco premios](prueba/75_tubos.md) se originó en [la lectura de referencia §5](lecturas/referencia.md). Se verificó aquí y separadamente en [la lectura de compacidad, parte II](lecturas/compacidad.md). Se extienden ambos extremos antes de cortar al salir del tubo. Así se mantiene la duración de cada uno de los cinco tramos entre uno y dos. El costo determinista es al menos $23D^2/32$ para radio $D$.

La [prueba directa de compacidad](prueba/60_compacidad.md) obtiene las cotas simultáneas de trayectorias, puentes y módulos de malla sin presión en esa implicación. Se usan dos equilibrios hacia un único destino y los mismos relojes al prolongarlos. La [segunda lectura](lecturas/directo.md) confirmó las estimaciones e identificó la cota en norma $p$ de orden $T^{-1/40}$ para la diferencia entre crudos con piso y su interpolación. Quedan explícitos los márgenes de pendientes y el momento en que se usan los valores de las dos unidades. El [examen de la ruta de G](lecturas/compacidad.md) conserva una alternativa bajo sus propios insumos.

La [aplicación](prueba/74_osbd.md), la [deducción de GUE](prueba/76_conclusion.md) y la [lectura independiente de II.31–32](lecturas/osbd.md) distinguen la dirección efectiva de una dirección límite congelada. El examen posterior del [informe previo de paisaje](../../CONSOLIDADO_DENSIDAD_FIJA/control/paisaje.md) coincide en los cuidados de O1–O11 y O16–O19. La nueva ruta evita varios insumos empleados allí. El [cuaderno de objeciones](OBJECIONES.md) conserva los contraejemplos a posibles extensiones y los controles de los casos extremos.


## Forma, parametrización y leyes de equilibrio

La [dualidad](prueba/01_modelo.md), el [apoyo único](prueba/02_apoyo.md), la [construcción de equilibrio](prueba/03_equilibrio.md) y la [estimación de listas](prueba/04_listas.md) y la [exclusión de caras](prueba/06_velocidad.md) verifican [A] en las partes utilizadas y III.53–60 sin (CU). Se recuperan $v\in C^1$, $v'$ y $-G'$ inversas estrictamente crecientes en los abiertos interiores. No se ha usado una cota de segundo orden. La comparación con Poisson en orden convexo es escalar y respeta la orientación de O23.

Tras la reconstrucción se cotejó [el examen independiente](lecturas/forma_inicio.md) y [el control heredado de forma](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) en 53–60. Coinciden sobre los originales. La presentación integra la concentración de [C] con una variante para la derivada y el cambio de tiempo, y abrevia el paso al equilibrio según O22. La [vía original de bloques](revisadas/01_modelo_v1.md) y la [prueba de los tres rangos](revisadas/03_equilibrio_v1.md) permiten prescindir de esas simplificaciones. La revisión de las variantes incorporadas se registra por separado.


La [segunda lectura del flujo y la erosión](lecturas/recta.md) fue favorable a la versión sin equilibrio previo y a la simplificación del tándem. Asimismo se verificó la [nueva prueba conjunta de concavidad y módulo de velocidad](prueba/06_velocidad.md) con [revisión independiente](lecturas/comun.md). La usaremos en el núcleo en lugar de repetir el argumento de trayectorias de III.58–60 y luego la versión cuantitativa de III.62 y III.73–74. La prueba independiente de caras en F26–F32 queda como contraste. El techo para la martingala no requiere otra hipótesis sobre el equilibrio que las cubiertas en F17–F20. Con ello III.72 puede preceder al encaje y a toda cota uniforme de cola de un gradiente.


## Momentos antes de (CU)

Se verificaron el encaje y la cola exponencial de cada gradiente con [segunda lectura](lecturas/encaje.md). Para III.64–71 y III.75 tenemos una [reconstrucción de la vía anterior](alternativas/previas.md), con [dictamen de contraste](lecturas/preliminares.md), y la reducción por (Balance-umbral) en una fila, comparación diádica y promedio de actividades en el pasado. Adoptamos esta última por prescindir de las ramas X01–X16. La propuesta de comparar las dos épocas surgió en la lectura de preliminares. La verificación independiente de [08–10](lecturas/diadica.md) y [11–12](lecturas/secantes.md) cubre la versión escrita en el núcleo.

A este punto se tienen (Orden) para momentos de toda potencia, (Banda) para óptimos y caminos con déficit pequeño, (Respuesta) con potencia un cuarto y (Secantes) con pérdida de logaritmos, todo sin (CU). La varianza espacial está acotada por $C n\log^3(2+n)$. Falta aquí quitar los logaritmos. En la cota de secantes se distingue la versión posterior a una cuarta norma difusiva. Ambas son todavía insuficientes para la linealidad cuantitativa de las diferencias de velocidades.


## Cierre de III.53–79 y consecuencias previas a (CU)

Las [dos bandas](prueba/13_bandas.md), el [cambio de medida](prueba/14_testigos.md), la [cota de aristas a dos tiempos](prueba/15_aristas.md) y [los dos pesos de la corriente](prueba/16_difusivo.md) dan la cota difusiva en todas las normas fijas. Se verificaron el piso de varianza $j/c$ en límite inferior, el ajuste del perfil y la cota del primer desacuerdo de [I] con exponente dos en la [ley ordinaria](alternativas/objetivo_uno.md). No identifican la varianza límite ni la ley conjunta. Se cotejaron las lecturas de [los originales](lecturas/aristas.md), [los testigos](lecturas/testigos.md), [la arista](lecturas/arista_nueva.md) y [los dos pesos](lecturas/flujo.md). Se incorporaron las precisiones O34 y O38.

[La identidad de flujo y la corrección entera](prueba/17_contactos.md) de III.90 §§1–2 e I.1 se verifican ya con estos insumos. N060 revisó también la retirada nueva con perturbación fija. [El cotejo de I.1](lecturas/varianza.md) coincide con el recálculo de los exponentes en N061. P07 y P09 describen implicaciones con insumos adicionales. El resto cuantitativo de la fórmula de varianza, el peso polinómico original de §81 y las cotas de presión todavía no se han activado en ese tramo. El núcleo no depende de aplicar el criterio de vacío en sentido inverso.


## Escalas sin asumir curvatura

La [franja](prueba/18_franja.md), las [dos réplicas](prueba/19_replicas.md), la [inmovilidad](prueba/20_inmovilidad.md) y la [duplicación](prueba/21_duplicacion.md) de III.80–84 se comprobaron también por [la lectura de franjas](lecturas/franja.md), [la de losas cortas](lecturas/losa_corta.md) y [la de duplicación](lecturas/duplicacion.md). El costo de cambiar de precio se paga con $w_h(r)$ en una ventana conocida. La iteración a distancia decreciente de su borde sólo usa el factor arbitrario obtenido en primera norma. La exclusión de cruces a costo acotado cuando $T w_h\ll h^{-2}$ se prueba fijando primero el número de losas. El soporte no acotado de incrementos de todo límite espacial viene de (Viaje) y del orden convexo anterior.

Se verificó asimismo [la prueba original de regularidad de potencia](lecturas/ochentados.md), S32–S35. En ella $A$ se fija para la variación admisible de las listas, las constantes de la cola de las franjas no dependen de $A$ desde un índice que sí puede depender de él y la cantidad de losas crece al final. En S32 puede sustituirse (AnchuraLocal) por (Local-exacto) a paso $h$ y centro $z$. Basta $w_h(z)\le w_{(A+1)h}(r)\le 2w$ con $A$ fijo. La cadena mínima va de III.81 a III.83 y deduce el exponente de potencia junto con [las comparaciones de radios](prueba/22_escalas.md), sin usar III.82.

En III.85–87 y III.93, S18–S30, se reconstruyeron los [puentes](prueba/23_puentes.md), [todos los tramos](prueba/24_tramos.md), [excesos](prueba/25_excesos.md) y [compacidad en las cuatro variables](prueba/26_cuatro.md). Los [dictámenes de las escalas](lecturas/multiescala.md) y [de los tiempos libres](lecturas/cuatro.md) verifican la cadena con las precisiones O46–O48. Se mantiene la condición de tocar una celda prescrita en la cota exponencial y se distingue en cada pareja el acceso del uso de un piso. Se probó además una [tasa de módulo de toda potencia menor que el exponente inferior del reloj](alternativas/modulo.md). En particular se recupera el error de interpolación de K01–K10 bajo (CU) en la malla diádica elegida.

## De la ley ordinaria a la escasez de casi máximos

La [comparación desde horizontes crecientes](prueba/27_bernstein.md) cierra las cotas de Bernstein de III.88 y el vacío exponencial con potencia dos sin (CU). [El examen independiente](lecturas/bernstein.md) verifica la comparación en un corte interior y el paso al pasado infinito, y también la tasa de módulo anterior. Se conserva el alcance preciso de P09 y P10, que usan insumos adicionales en esa demostración de la cota de aristas. Para P07 bastan S19 y B10, por [la prueba de mezcla y actividad](prueba/28_mezcla.md) de III.89. Se verificó asimismo un [refinamiento mediante proyecciones en el pasado](alternativas/actividad.md), con [segunda lectura](lecturas/actividad.md), que reduce la pérdida a una potencia del logaritmo y se aplica a funciones Lipschitz distintas por sitio. Ninguna de esas cotas implica sola que las masas tengan límite.

En III.90 se controló el [flujo contra pruebas de las alturas promediadas](prueba/29_ventanas.md), C07–C09. La [prueba mediante el ciclo en la malla](prueba/30_maximos.md), C10–C13, evita aplicar la ecuación de Stein en medidas límite. [La segunda lectura de la malla](lecturas/ciclo.md) confirma la prueba e identifica un menor negativo si se quita la restricción de separación de los soportes extremos, O51. Se reconstruyó por separado [el argumento de extracción en el continuo](alternativas/nucleo.md), C14–C18, con [segunda lectura](lecturas/nucleo.md). Se obtiene una densidad con momento exponencial de su raíz cúbica y una desigualdad triangular de margen $j/2$ casi en todas partes. En O52 se distingue esa densidad de sus promedios evaluables en posiciones fijas.

Se confrontaron además el [dictamen de los originales de III.86–94](lecturas/contactos.md) hasta la parte correspondiente y [el control heredado de forma](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) hasta III.90. Coinciden en los requisitos de traspaso entre tomos. Los insumos anteriores a (CU) se demuestran con el reloj determinado por los incrementos de $v'$, y en el flujo el tamaño de la lista no afecta a la constante tras sumar los costos de las derivadas en alturas.

## Ganancias, varianza de semilla y presión de orden

La [ganancia sobre la tangente](prueba/31_positivos.md) y la [cola con las nuevas unidades](prueba/32_derecha.md) rehabilitan sin (CU) los pasos pertinentes de I.5 y verifican III.91. Hay una [segunda lectura](lecturas/derecha.md). A sesgo fijo la entrada tiene la ley ordinaria. Si toda pareja de la losa límite tuviera valor no positivo, la asociación y la escasez de casi máximos forzarían una pérdida uniforme al maximizar el perfil en intervalos largos. La mezcla y el descuento lineal bastan para que no la compensen los inicios exteriores. Para la concatenación se corrige el avance total en una losa independiente y se conserva el término favorable de la convexidad. Se obtiene además $\operatorname{Var} H^+(T,n)\asymp B_T^2$ en la ventana $|n-cT|\le D R_T$ con $D$ fijo.

Las [presiones](alternativas/presion.md) satisfacen $d\lambda^2 w_\lambda\le L_c(\lambda)-\lambda G(c)\le\Delta_\lambda(r)\le C\lambda^2 w_\lambda$ sin (CU). La [lectura independiente de los originales, §§2 y 4.3](lecturas/presion.md) verifica también la dualidad para la que se necesitan velocidades de avance mayores que uno. La fórmula con coeficiente exacto se juzga por separado. El desarrollo del campo utiliza los controles de celda y de pares de extremos a tiempo finito.

## Contraste del coeficiente posterior a la identificación

La [segunda lectura](lecturas/presion_celdas.md) confirma N095 y verifica [la partición en celdas](alternativas/semilla_a_presion.md) y [las fórmulas intermedias](alternativas/intermedias.md) con la precisión O53. La hipótesis GUE de un punto es **móvil en la dirección**. Bajo ella, (CU) y los lemas previos de presión superior y puentes, resultan ambas constantes $\sigma^3/12$ y la transición de logaritmos de probabilidades hasta las desviaciones moderadas. La equivalencia con $v''\chi^2/24$ requiere especificar la normalización. Nada de este bloque es premisa para obtener (IB), (CU) o la identificación. Esta verificación complementa el examen por [E] sin suponer la ley final.


## Ramas y localización marcada

Se verifican III.92 §§1–3 sin (CU), en el alcance de Y01–Y11. Para el paso negativo entre celdas hay dos demostraciones. Una usa una [opción de equilibrio independiente a distancia transversal](prueba/33_ramas.md) en una losa finita y otra [un límite de perfil y campo](revisadas/33_ramas_v1.md). Con orden simultáneo en los cortes y cobros disjuntos resulta la cuenta de ramas de ambas orientaciones. Las dos cotas para la intensidad de cambio entre vecinos son del orden de $1/R_T$. La [segunda lectura](lecturas/ramas.md) verifica asimismo el [criterio de curvatura por el sesgo de la semilla](alternativas/reloj_semilla.md).

La [palabra](prueba/34_palabra.md) convierte la segunda letra en una separación única bajo el desempate inferior. La [revisión](lecturas/palabra.md) obliga a explicitar el alcance de la aleatoriedad auxiliar en O55. Se verifica el costo de localización uniformemente en $n$ y en el factor que agranda la zona, incluso para edades menores que una unidad física. El control reforzado de [la versión con contracción](alternativas/contraer.md) requiere permitir el desplazamiento de antecesoras y se mantiene separado. Estas pruebas no anticipan la comparación de masas en distancias vecinas.


## Estabilidad y borrado sin curvatura

Quedan verificados los insumos de III.80–94 empleados en la ruta hacia la comparación de masas. Para III.94, la [segunda lectura de la franja](lecturas/covarianza.md) comprueba el transporte ordenado de los originales y la [prueba por covarianzas](prueba/35_franja.md). Esta última evita construir el acoplamiento. La [concentración global](alternativas/concentracion.md) es un refinamiento independiente. La [segunda lectura de las selecciones](lecturas/estabilidad.md) verifica [la estabilidad](prueba/36_estabilidad.md) y [el borrado](prueba/37_borrar.md). Se contrastaron con V141, V168, V196 y los dictámenes de los originales. Las variantes refutadas en O56–O58 no intervienen. La validación completa de su uso para el cambio de destino necesita las estimaciones de los capítulos siguientes.


## Sustitución y premios

III.95 verificado sin (CU) en [la prueba del reemplazo](prueba/38_relleno.md) y [la de los premios](prueba/39_premios.md), con [segunda lectura](lecturas/relleno.md) y la precisión O59. Una excursión transversal fija cuesta en el exponente una potencia cuadrática de $B/b_l$ frente al costo $l B/b_l$ del premio. Así se puede descartar una excursión incluso tras condicionar en dos éxitos de núcleos disjuntos. Se distingue la reunión por parejas de los casi óptimos de la existencia de un mismo sitio para todos los óptimos exactos.


## El pasado y los ensayos en muchas escalas

III.96 verificado antes de (CU). Se pueden sustituir los equilibrios auxiliares por [rectas deterministas](prueba/40_pasado.md). El costo de comparar con el verdadero equilibrio es sumable y se descarta por Borel–Cantelli. Sólo los fallos de comparación entre rectas y la oscilación de la primera salida integran los sucesos de pasado acotado. [Coronas y ensayos laterales](prueba/41_coronas.md) conserva el presupuesto de fallos para todos los centros de un volumen polinómico. [Segunda lectura interna](lecturas/coronas.md) y restricción O60 sobre medibilidad. Los controles de este capítulo son ordinarios y no autorizan una multiplicación bajo el sesgo de contacto.


## Cambio de destino

III.97 verificado en la ley ordinaria antes de (CU). [Preparación y selección](prueba/42_cambio.md), [dos desigualdades de lista y suma de pesos](prueba/43_recuperar.md) y [lectura adversarial](lecturas/destino.md). Primero se conserva sólo la existencia de un testigo compatible con las prohibiciones para poder iterar los costos. En la recuperación se explora el último encuentro de los dos nuevos elegidos sin conocer el comienzo de la franja. La ubicación de la separación no cuesta en esa enumeración. O61 muestra el límite de la exclusión por aumento de la pérdida. Se obtiene frecuencia con fallo de potencia, localmente uniforme en el precio.


## Información exterior

III.98 verificado antes de (CU), con [prueba de las dos frecuencias](prueba/44_datos.md) y [segunda lectura](lecturas/exterior.md). El acceso y el módulo entre los cortes de fracciones dos y tres, lejos del centro, dan la separación de los dos puertos a partir de (Cambio-destino). Los presupuestos de ensayos consideran todas las celdas candidatas de la misma fila que la separación hasta una unidad después de ella. La transferencia por inserción da frecuencia con fallo a lo sumo exponencial en raíz de logaritmo de la distancia para el punto marcado. La información transferida incluye las probabilidades calculadas con un nuevo relleno ordinario dado el exterior, aun si la distribución interior del ambiente observado está sesgada.


## Dos realizaciones y una separación común

III.99 verificado con las constantes locales del compacto de precios, sin (CU). [Estabilidad ante el reemplazo](prueba/45_sustitucion.md), [conectores](prueba/46_conectores.md), [hileras](prueba/47_hileras.md) y [doble intercambio](prueba/48_empalme.md). Las [lecturas de la hija](lecturas/hija.md) y [del acoplamiento](lecturas/hileras.md) confirman la implicación para las versiones concretas de los exteriores. O62 descarta la pretensión de acceso entre puntas fijas en toda duración breve. En el acoplamiento se obtiene una probabilidad uniforme de éxito en el sorteo ordinario de las madres. El resultado determinista sobre otros rellenos y los incrementos de las palabras no representa por sí solo un acoplamiento exitoso en la ley marcada.


## Comparación de masas y retorno al perfil ordinario

III.100 verificado antes de (CU), incluida la tasa de toda potencia inversa de logaritmo de la ruta original en V151. Para esta última sirven la transferencia de [N136](lecturas/hija.md) por palabra con parámetros adaptados a una razón subpolinómica y la cuenta de intentos con paso del orden de $N^{1/3}$ y umbral $N^{1/4}$.

La reconstrucción da además un error $C\exp[-d(\log n)^{1/5}]$ para esta ruta, con $n\le n'\le2n$, pendiente común en compacto y el conjunto de tests de [Comparar](prueba/49_masas.md). [Traslado de cobros](lecturas/traslado.md) verifica la intervención que mejora (Hija-marcada), con descenso de $k$ niveles y fallo de orden $2^{-pk}$ a cada $p$ fijo. [El acoplamiento](prueba/50_acoplar.md) usa $k=\lceil N^{1/5}\rceil$ y el tope $N^{3/5}$ para la masa materna. [La prueba del regreso a la ley ordinaria](prueba/51_factorizar.md) usa la aproximación exterior del test y luego (Unidad). [N146](lecturas/parada.md) confirma toda la cuenta. Se incorporó la precisión de esa lectura sobre conjuntos nulos en las visitas de la exploración. El error al aceptar se cobra con la indicadora de ese paso y se descartan después las demás restricciones usando las dos listas marginales completas. Véase O63. No se afirma optimalidad de la tasa ni se usa la ruta de tasas de potencia.


## Principio de invariancia y varianza

III.101 verificado sin (CU). [Apertura de intervalos](prueba/52_abrir.md) y [límite browniano](prueba/53_browniano.md), con [segunda lectura](lecturas/browniano.md). Se obtiene $\chi(r)=2M_\infty(r)/v'(r)$ continua, finita, con piso $v(r)/v'(r)$. El perfil espacial a tiempo y ancla deterministas converge a un browniano bilateral de varianza $\chi(r)$ por unidad de longitud. Se admite cualquier sucesión determinista de pendientes que converja en el interior. Contra el browniano del precio de cada tamaño, la distancia acotada Lipschitz en cada intervalo compacto y el error de la varianza por sitio son $\le C\exp[-d(\log n)^{1/5}]$. No se afirma convergencia conjunta de un proceso indexado por pendientes. El paso a listas crecientes usa de nuevo el control de la etiqueta condicional y la aproximación exterior con la suma de costos individuales. Esta tasa, obtenida antes de (CU), permite ensayar el argumento de curvatura sin presuponer el tamaño de $w_h/h$.


## Curvatura y piso estricto

III.102 verificado. La [media estacionaria](prueba/54_curvatura.md) y el [telescopio](prueba/55_cocientes.md), con [segunda lectura de los originales](lecturas/curvatura.md) y [de la reconstrucción](lecturas/cocientes.md), dan
$$
 |\log D_s^2v(r)-\log D_h^2v(r)|\le C e^{-d(\log(1/h))^{1/5}},
 \qquad h/2\le s\le h .
$$
El error es sumable y la función límite de los cocientes es continua y estrictamente positiva en el interior. La identificación con $v''$ se hace en todo intervalo por suma de secantes. Se obtiene $G''(v'(r))=-1/v''(r)$ y, por integración, (CU) de [I]. Las objeciones O64 y O65 explican por qué las versiones sólo aditiva o relativa sin tasa no conservarían esa positividad. Hasta este paso se usaron las potencias de (Radios) con $\beta$ superior posiblemente grande.

III.103 §1 verificado. La [palabra de I.21](alternativas/estricta.md) da incluso $v'(r)\chi(r)\ge v(r)+\gamma_K$ en cada compacto interior y se puede colocar antes de (CU). La [segunda lectura de III.103 §1](lecturas/curvatura.md) recalculó los precios y el costo de la sustitución. Esta mejora y el valor del coeficiente cúbico se separan del núcleo de la identificación.


## Ensamblado de III.103 §3

La [conversión a unidades clásicas](prueba/61_conversion.md), [normalización del campo](prueba/74_osbd.md), [tubos](prueba/75_tubos.md) y [conclusión](prueba/76_conclusion.md) tienen [segunda lectura del enlace](lecturas/ensamblado.md). Se precisaron el radio mínimo de las ventanas, la interpolación y el uso del piso en los momentos, ver O66. La entrada estacionaria se independiza de las evaluaciones de la sección cruda, que no leen relojes a tiempo negativo. La traslación de un cuadrado lejano se hace antes del límite y se usa una cota uniforme tras el cambio de precio. El costo de Taylor no se pretende simultáneo en todos los centros. Se conservan el supremo de leyes en compactos interiores y el centrado $TG((k-1)/T)$ de la semilla.

La [comparación en dos escalas](alternativas/tangentes.md) y la [identificación en unidades propias](alternativas/paisaje_propio.md), con [lectura independiente](lecturas/tangentes.md), aíslan el papel del segundo orden. Con sólo (IB) cualitativo además de los controles anteriores, $Q_{r,h}\to x^2/4$ en $C^1$ local. Con $b=(\chi/2)^{1/3}$ la altura se divide por $b^2 B_T$ y la posición se mide en $b B_T^2$. Ésta es otra identificación del campo, previa a deducir (CU). El ejemplo O67 impide recuperar la constante clásica de la sola forma de la tangente. Al agregar la derivada positiva se obtienen las mismas unidades $\sigma T^{1/3},\tau T^{2/3}$ en el límite.

La [alternativa de una tasa logarítmica](alternativas/diferencias.md) con [segunda lectura](lecturas/diferencias.md) prueba que para el segundo orden basta incluso una cota $O((\log n)^{-p})$ con un único $p>1$ en la distancia acotada Lipschitz del perfil a la ley browniana en el intervalo unidad. El paso por combinaciones de diferencias con signos requiere la prueba de positividad de O68. La simplificación con cuarta derivada de la lectura §5 funciona bajo (CU) y $p>2$ por la simetría del promedio triangular. Ninguno de estos umbrales se afirma necesario.

El [inventario de rutas](RUTAS.md) muestra órdenes separados para cada versión. En el núcleo, M14 demuestra simultáneamente lo necesario sobre la primera derivada de $v$. La prueba F26–F32 queda como contraste. En la versión bajo (CU), las secantes dan la duplicación de inmediato, y la comparación aditiva con la convolución a tiempo $n^{3/2}$ permite prescindir del argumento de comparación relativa. La [prueba directa de compacidad](prueba/60_compacidad.md) justifica también la versión condicional con (Momentos-E). No se usa ninguna fila Q en las rutas de paisaje.


## Relecturas integrales desde las premisas

La [lectura de la comparación](lecturas/integral_comparacion.md) rehace los capítulos 70–72, incluida la medida de masa infinita. Comprueba además otra aplicación de la caracterización de Dauvergne y Zhang, por el teorema 1.1 de la versión 3, en L17. El perfil después de una espiga puede tener cola cuadrática negativa. La aproximación creciente por listas finitas sobre racionales de alturas reales da una transición medible para él y permite integrar respecto de la historia anterior. Así se identifican leyes multitemporales de perfiles. En el núcleo se mantiene la aplicación directa del teorema 1.3.

La [lectura inicial de forma y equilibrio](lecturas/integral_forma.md) verifica 01–06 por la ruta de listas. O69 descarta una ampliación de la comparación convexa. O70 y la orientación de (Ruido) se explicitaron en [N173](prueba/06_velocidad.md). Para M10–M14 y usos posteriores se verificó que se necesita sólo la uniformidad exterior en el tiempo inicial y el piso temporal en la misma fila.


## El coeficiente de [E] y la extensión anterior a (CU)

Rehice los cálculos de [[E], §§10.1–10.6](../../notas/E/OSBD_limite_singular.md), [I.23](../objetivo_2/coeficiente.md) y [III.103 §2](../objetivo_2/forma/aplicacion.md). El [recálculo separado, N050 §5](lecturas/presion.md) coincide. A tiempo $Tb^{-3}$, radio $D\sim ATb^{-2}$ y umbral $K_0=\epsilon_0 A^2T$, la última malla de duración $u$ con primer cociente $\alpha_0D2^{-l/4}/u\ge8$ tiene $u\asymp A^{4/3}T b^{-5/3}$. El precio adicional se elige pequeño frente al cociente del nivel, que hasta ese paso permanece acotado por 16. El fallo de un incremento cuesta $C\exp(-kA^3T 2^{l/2})$. Se suman $2^l$ celdas con el factor de ventana $O(1+2^{l/4})$ de (VecB). En la versión uniforme (BE) está disponible directamente a cada precio vecino. El segundo tubo con entrada independiente proporciona el piso antes de inclinar. La densidad de la entrada trasladada sigue siendo la densidad final multiplicando el factor de balance. En la comparación por bloques, la entrada compartida y una oscilación a tiempo final reemplazan la suma sobre cada destino. Las secantes de (CU) bastan para obtener el promedio con error $o(b^3)$. La fórmula numérica usa el segundo orden separado de J63, o de UC2 bajo (CU). Esta verificación de Q23 no emplea la interfaz de [E] §10.7.

La [reconstrucción N171](alternativas/coeficiente.md) reemplaza las mallas anteriores por (Multiescala) con unidad $1/(ab)$, para $a=\epsilon A^{1/\beta}$. A tiempo $T/(b^2 w_b)$ se consigue un error de recorte $\le C e^{-d a^2 AT}$ frente a los factores de densidad y recorte $\exp(C_{U_0}(A+a A)T)$. La [segunda lectura N174](lecturas/promedio.md) contrasta los momentos positivos en ambos sentidos. La subdivisión se hace en el orden de O71. De aquí para todo $U$ fijo, en compactos interiores,
$$
 P(b,r+b\theta)
   = b\int_{-1/2}^{1/2} v(r+b\theta+\chi(r)b y)\,dy
       +o_{K,U}(b^2 w_b(r)),\qquad |\theta|\le U .
$$
Antes de la curvatura, (Tangente) convierte el promedio en la parábola $\theta^2/4+\chi^2/48$ tras restar el plano y dividir por $b^2w_b$. La separación uniforme en los extremos encierra el mínimo global por convexidad. Tanto el exceso de la presión libre como el de la semilla tienen así coeficiente $\chi^2/48$ y todo precio minimizante es $r+o_K(b)$. Con la derivada continua se llega a $\chi^2v''/24=\sigma^3/12$ al dividir por $b^3$. Se puede pasar también por Taylor directamente desde el promedio. El coeficiente al reparametrizar la altura centrada por $\sigma$ es $1/12$. En la semilla sin acceso se usa peso exponencial cero.

El [inventario de rutas](RUTAS.md) explicita los órdenes de prueba. Q20 no usa la tangente, (CU), una tasa de (IB), el paisaje ni la ley de un punto. Q21 agrega sólo la comparación tangente y la dualidad. Q22 y Q23 son dos rutas de coeficiente clásico sin GUE. Q24 activa de forma separada el contraste posterior a GUE con la conclusión A09.


## Relectura de los momentos y variante de orden alto

La [lectura N175](lecturas/integral_momentos.md) verifica en detalle 07–13, incluida la justificación del piso antes de obtener el límite de la varianza, las dos épocas de la comparación y el ahorro de las bandas. En el uso del adelanto con constante sin pérdida es todavía necesaria la cuarta norma espacial de orden raíz, aportada más adelante por M57. No se usa anticipadamente al empezar las secantes.

Verifiqué la variante de N175 §8 para el paso previo, M60. La integral entre $A_i^F,A_i^R$ tiene exactamente el mismo integrando en los dos potenciales a la época inicial. Para el error de la fila $i$ basta su amplitud $f_i(-T)$ y el momento de $Y_t$. La cota de segunda norma $H_p=[Cp^2(1+t)]^p$ no contiene $T$. En el intervalo de $4T+1$ filas, el costo por fila es a lo sumo $C H_p\sqrt{1+t}\,e^{-d b}$ ajustando $d$, y fuera entra la raíz de la probabilidad de acceso, sumable con resto $C e^{-d T}$. Para $x=2+t+p$ y $b=\lceil C_*\log T\rceil$, el crecimiento $T\ge x^{100000(p+1)}$ absorbe incluso $p^3(1+t)^{1/2}H_p$ con constante local. En el paso inductivo con $R=C_0p^2\log^{3/2}x$ se tienen $R\ge 8pb$ y $R^2\ge4Cp b^3$. La integral de $(2+s)^{p/2-1}$ en $[0,t]$ se acota por $2(2+t)^{p/2}/p$, justo el ahorro necesario. En espacio (Laterales) al precio auxiliar fijo da $C(n+q)$ a orden $2q$ y $(n+q)e^{-d n^{1/4}/q}\le C q^2\sqrt n$. La suma en los encadenamientos es uniforme desde $q=4$. Se concluyen ambas cotas preliminares de (Orden) con $q^2$ en lugar de $q^4$. El núcleo mantiene la cota original suficiente y no usa M60.


## Segunda lectura de aristas y estimaciones de cuatro parámetros

[14–17, N176](lecturas/integral_aristas.md), [18–22, N177](lecturas/integral_inmovilidad.md) y [23–26, N178](lecturas/integral_escala.md). Reproduje los tres ensayos negativos O72–O74. Las consultas integradas de medidas, la retirada para listas fijas y el uso de bandas disjuntas tras restringir caminos sobreviven. En [N181](prueba/26_cuatro.md) explicité el uso de los cálculos a tiempo finito del módulo y la suma de las dos cotas de un mismo borde. No se aplica un límite superior a radio fijo sobre una sucesión de radios decrecientes. Tres consecuencias adicionales pasan el contraste sin entrar como premisas de la prueba central.

- **C20**. El costo de separar dos entradas con $\epsilon=T^{-\theta}$ es válido para $0<\theta<1/6$ porque $T\epsilon^3/(\sqrt{T}\log^{A+6}T)\to\infty$. En la capa recortada a $C\log T$ el costo adicional es $O(D T^{-1/4}\log T)$ mirando los vecinos de la envolvente de la lista completa. Para la cola de la integral de $I$ a distancia $n$ hay una corrección cuadrática de signo positivo en N176 (5), acotada por $O(n T^{-1/4}\log T)$ tras el mismo recorte. El test lineal contra la masa restante se mayora por $jn\epsilon$ más un residuo de cualquier potencia por orden con el comparador superior. Se usa la esperanza condicional dada la losa y los dos comparadores. La entrada ordinaria se integra.
- **S36**. En una corona $\nu\le q\le2\nu$ de excursión normalizada, cambiar el precio en $h/4$ en el lado que contiene la punta prescrita libera $q/8$ de descuento y deja otro $q/8$ dentro de la probabilidad. La cola por franja es $\exp[-d(l+\nu)/\sqrt\nu]$ a nivel positivo $l$ grande o radio grande. Así se obtiene simultáneamente (Llegada) y (Celda-preliminar) con $\kappa=1/16$. Para pagar el precio lejano en 21 se sigue necesitando el argumento completo.
- **S37**. Para $0<\gamma<\theta$ tomar $\varepsilon=(\theta-\gamma)/4$, $\ell=\lambda^{\theta+\gamma}$ y $\gamma/(\theta+\gamma)<\rho<1/2$. Repetir (Pieza) con peso de posición $\xi<\min(\theta/8,\varepsilon/(4\theta))$ y factor diádico $2^{a\varepsilon/2}$ da el exponente $\theta-\varepsilon$ con los mismos descuentos. En el evento de envolvente $\le\lambda^{-\varepsilon}$, la conexión produce oscilación $O(\lambda^{2\theta-2\varepsilon})=o(\ell)$. Para el óptimo a oscilación $D_i$ el costo sobre la malla es $C\ell^\rho+C\ell^{\rho-1}D_i$. El segundo término se absorbe porque $(\theta+\gamma)\rho>\gamma$. La comparación espacial a $a=\ell^{-1/4}$ respeta $a\le B_w^{\delta_0}$ en el rango indicado en N178 y usa la cota finita de 23. La unión paga cualquier potencia al subir los órdenes. Se llega a error $O(\lambda^\gamma)$ en los cuatro argumentos incluso para intervalos de amplitud $\ell$ en ambos espaciales y $\lambda$ en ambos temporales. Se imponen $\lambda\ge1/T$ y el acceso simultáneo. La estimación en norma rige con piso.


## Lectura integral de la mezcla y la estabilidad

Rehechos [27–30 por N182](lecturas/integral_mezcla.md) y [35–39 por N183](lecturas/integral_estabilidad.md). Corregí la especificación de los dos precios de B03 y los intervalos de C11–C12 en el grafo. Se mantienen el futuro común para cada pareja de la mezcla y la unidad ponderada en el segundo de los pasos del ciclo. En [N185 L40](prueba/35_franja.md) se explicita la finitud de la lista de cajas de cada aplicación. [N187 L45](prueba/36_estabilidad.md) mayora el costo con $A^+$, también para un rival con requisito de premio estrictamente positivo. Ningún uso del núcleo requiere permitir infinitas cajas o el signo anterior.

Verifiqué las tres deducciones al margen de las dos lecturas.

- **C19**. Conservar $P_3\le 3P_2$ al tomar los límites del ciclo con $\beta=1$ es válido porque ambas probabilidades de muestras convergen. Para $a=4/\Lambda$ la contribución inferior de $q_3-3q_2$ sobre $Z_N>\Lambda$ es $(1-a)(1-2a)-3a$ si $\Lambda\ge8$. El valor es $37/72$ a $\Lambda=48$ y $9/32$ a $\Lambda=32$. Contra la cota $-3$ en el resto se obtienen las dos probabilidades anunciadas. Las celdas cerradas superpuestas en una punta entera sólo crean un tercer recubrimiento en un conjunto nulo de centros. Los dos bordes tocan a lo sumo cuatro celdas.
- **Y23**. En la ley ordinaria causal con desempate inferior, la separación borrada tiene densidad $S$ contra el fondo $\lambda$, por (Inserción) en la fila superior a horizonte finito y agotamiento. Se preserva el pasado y se recalculan las alturas después del borrado. La identidad vale para toda función no negativa del punto y del ambiente así obtenido. La separación existe y es única por Y07. Como $S\le B\le2I$ y $d\nu_n=I\,d\lambda/M_n$, se tiene
$$
   \frac{d\widehat\eta}{d\nu_n}
       =\frac{M_n S}{I}\mathbf1_{\{I>0\}}
       \le 2M_n Z_*\le 2M_n
$$
con el valor cero fuera del soporte. No hace falta recuperar la separación desde un contacto arbitrario.
- **J70**. En [39 L54–87](prueba/39_premios.md) sólo los prefijos retenidos según las sumas deterministas deciden los núcleos designados, los eventos locales y el ensayo de fondo. Una cota en cada prefijo vale para todo el intervalo de alturas que lo elige. Con centros fijos se aplica O75 y la elección real puede hacerse después de ver los exteriores, manteniendo O59. No se extiende el enunciado a centros móviles elegidos después de esa observación.


## Escala de retirada y ramificaciones

**Retirada.** La [prueba N179](alternativas/retirada.md) y la [segunda lectura N189](lecturas/retirada.md) establecen C21–C25 sin (CU). El límite de la retirada del primer potencial es uniforme en todos los tests borelianos de módulo uno de una lista que contiene su ancla si y sólo si su diámetro $D$ cumple $D/R_T\to0$. Para el segundo y las colas de las masas de unidad y área importa la distancia entre los dos destinos. No se mejoró retroactivamente C02 en los usos para listas fijas. Esta deducción se apoya en el control de ramas y estabilidad posterior. Convertido el reloj por (CU), el umbral es $T^{2/3}$.

Verifiqué C26 y C27. Dada la capa $w<A_i^a$ y salvo $w$ entero, una diferencia no entera equivale a que alguna de las filas observadas no esté activa. Por intervalos basta mirar los extremos. Resulta que esa parte singular tiene masa exactamente $\mathcal B_D(T)/j$. La norma dual es al menos el doble de esa masa. Por (Zona) y $B\le2I$, $j-\mathcal B_D(T)\to0$ si $D/R_T\to\infty$, aun con precios móviles. Por tanto la norma dual tiende a dos. La concavidad discreta de $\mathcal B_n(T)$ sale sumando $\min(n,L)$ en los intervalos de longitudes $L$ de los niveles enteros de una inserción fija. La masa que pierde la última losa al comprobar los dos extremos del intervalo simétrico de radio $m$ es a lo sumo la excepción de localización más $\mathcal B_{2m}(u)$.

Para C27 la interpolación multilineal del test de los redondeos cuesta $2B^{1/8}$ por lectura reescalada. Con $O((1+D_0)B^{1/2})$ nodos se pierden $O((1+D_0)B^{-3/8})$ de probabilidad al emparejar, y la unión en norma ocho cuesta $O((1+D_0)B^{-1/2})$ en las oscilaciones restantes. Con $D_0=\lambda^{-\theta}$, última losa de duración $\lambda T$ y lista de diámetro $\le\lambda R_T$, la distancia relativa de los extremos vista a media losa es $O(\lambda^{1-2\Theta})$. Los ensayos de localización tienen costos de cualquier potencia de $1/D_0$ por los momentos de (Todos-tramos), (Puentes) y la envolvente espacial obtenida por coronas. La relación de $2m$ con el radio anterior es $O(\lambda^\theta)$ en el límite superior temporal. (Zona) da por tanto la cota $C e^{-d\sqrt{\log(1/\lambda)}}$ de N189. Es un límite superior con $T$ grande **primero**. En el paso de igualdad exacta de los caminos se fijan todas las demás tolerancias antes del límite temporal.

**Ramas.** La [lectura N190](lecturas/integral_ramas.md) verifica los capítulos 31–34. He contrastado en particular los dos refinamientos, §§7–8. Y24 determina el primer término a distancia fija del extremo de baja antigüedad. El costo de las demás filas bajo $\nu_n$ se controla por el alcance con al menos $n$ avances. En la fila cero hacen falta sólo $n-1$. El evento de cadena mínima deja la altura $U_n$ indicada, incluida la permanencia en la primera marca de cada origen $j\ge2$. El área es $d_n^2/2$. El coeficiente positivo se comprueba mediante las alturas en el corte anterior. O76 excluye una potencia uniforme mayor que uno para la excepción reciente, incluso si se mejorase el resto de (Zona).

Para Y25–Y28 se reincorpora 27 en esta ruta auxiliar. A $T=ms$, $b=B_s$, el techo simultáneo de 25 y las dos estimaciones estacionarias de 27 implican costos $O(m b)$ en altura y $O(m b^2)$ en desvío, salvo probabilidad $C e^{-d m}$. El término de pendiente lineal de la entrada inicial tiene la mitad de la constante del descuento. Tomando $\lfloor\epsilon m\rfloor$ subdivisiones se ganan $\epsilon^{1-\Theta}$ y $\epsilon^{1-2\Theta}$ respectivamente, ambas potencias positivas. El cruce usa $r\pm1/b$ con ventaja comparable a $m b^2$ y paga un recubrimiento polinómico por el desajuste de radios largos. El excedente de la trayectoria complementaria se cobra mediante el techo simultáneo desde las posibles filas de inicio. El déficit resultante es exponencial en $N_T(x)$ para las dos ventanas completas, sin condicionar en ninguna elección.

Para $k$ posiciones y $m=k$, el tubo en un corte del tramo final necesita $O(1+\eta k)$ celdas al permitir pérdida $\eta k B_{T/k}$ y usar el radio $\eta k R_{T/k}$. La contribución logarítmica por los $k+1$ cortes es $O(\eta(1+\log(1/\eta))k^2)$ para $k\ge1/\eta$. Frente a $-\kappa k^2$ y al error de precio $O(\eta k^2)$ se puede elegir $\eta$ pequeño. Esta cuenta BK se hace sin fijar los eventos favorables previos. Sus fallos dan la cola $C e^{-dk}$ para las dos cuentas de ramas. Si ya se exige la calidad de cada tramo, la misma binomial sirve con $\lfloor a k^{1/(2\Theta)}\rfloor$ pasos para parámetros fijos, o $\lfloor a k^{3/(8\Theta)}\rfloor$ si crecen como $k^{1/4}$. El pago de precio relativo tiende a cero porque $2\Theta<3(1-\Theta)$. En la aplicación de (Palabra) al desvío o al plazo breve, la elección $l=\lceil a L^{\zeta/2}\rceil$ contra un costo ordinario $C e^{-d L^\zeta}$ absorbe $l^2+O(l\log l)$ en el logaritmo del costo si $a^2<d$. Así se confirma Y28 con la separación de rangos en N190 §8.4.


## Verificación integral del pasado y cambio de destino

[N191](lecturas/integral_recuperar.md) verifica 40–43. En J18 el volumen se paga primero bajo la ley ordinaria de la separación, antes de transferir el costo a la ley marcada. Se ajustaron la cita de Y07 hasta la separación y las de J09 y J21–J22 hasta las últimas desigualdades pertinentes. La recuperación inversa desde la nueva salida compara con un candidato que puede ser subóptimo, usando el máximo como cota superior. O77 separa los eventos de fallo en ventanas finitas de la información requerida para asegurar ausencia de fallo.

Contrasté los dos refinamientos de esta lectura, anteriores a (CU). J71 usa el parámetro $a=\min(a_0,x/(16L))$ y el primer plazo $s=A x/(a w_a)$. Como $x a\asymp\Psi_L(x)=\min(x^2/L,x)$ y $(2+\beta)\theta=1$, la tasa del nivel $k$ es al menos $d A 2^{k/2}\Psi_L(x)$. La separación entre dos precios consecutivos es una fracción fija del ancho por duplicación. El cruce en los extremos da el encaje para todos los pares. El costo de la primera prueba se evalúa con otras dos familias que comparten sus rectas iniciales con ella, sin ampliar la información de la prueba. El error de centrado se acota por $2a L\le x/8$. Esto establece la cobertura con las edades de N191.

J72 y J73. En $t=L/c$, $Y$ la corriente centrada y $Q$ la diferencia inicial en $L$ filas centrada, se controla $Y-Q$ por la misma maximización cruda. Para $v_0=t u w_u$ y $N_0=u v_0\ge1$ el techo de precios da $Z_m\le2v_0-u|m-L|$ y un máximo libre al menos $-v_0$. El precio de la oscilación de la entrada en radio $v_0/u$ cuesta $\exp[-d\min(u v_0,v_0)]$ y los anillos duplican el exponente a constantes fijas. Con $v_0=x/4$ el cociente $N_0/(x^2/L)=c/(16w_u)$ diverge uniformemente al reducir la cota sobre $x/L$. Por ello, a $\sqrt L\le x\le\delta L$, el error es absorbible frente al piso de las dos colas de la corriente. Este último viene del test convexo de (Poisson-cx), la banda entre $3x$ y $4x$ respecto de la media con el signo elegido y Cauchy–Schwarz con (Difusivo). En $x\ge\delta L$ congelar una de las dos filas e imponer suficientes cobros en la otra sirve para cada signo y cuesta al menos $d e^{-Cx}$. En conclusión
$$
  d e^{-C\min(x^2/L,x)}
    \le \mathbb P_{\mu_r}\{\pm(S_L-rL)>x\}
    \le C e^{-d\min(x^2/L,x)} \qquad(x\ge\sqrt L)
$$
para cada signo por separado, uniformemente en compactos interiores. La cola superior y los insumos de cobertura usan el capítulo 27. Estos resultados no son insumos nuevos de 41.


### Renovación de tres filas y antigüedad del área

En [N192](alternativas/tres_filas.md), verificado con [N194](lecturas/tres_filas.md), se puede alcanzar la zona probable de la marca con pérdida $C L^{-\alpha}$ para algún $\alpha>0$ local, sin curvatura previa. Y29–Y32 hacen esta mejora mediante una renovación de tres filas que fuerza una separación del árbol de ganadores. Para $T\ge1$ y $x=\min(1,n/R_T)$ queda
$$
 d x\le\nu_n(-u>T)\le C x^\gamma
$$
con $\gamma>0$ uniforme en compactos de precios. En particular la antigüedad tiene media infinita. Tiene momentos de orden $0<p<2\theta\gamma$ acotados en unidades de $T_n$. En sentido inverso los momentos de orden $p<n$ son finitos, por (5) de N194 para la uniformidad cuando $n\ge\lfloor p\rfloor+1$ y (Contacto-reciente) para la divergencia a $p\ge n$. Las cotas transversales de todo orden para $-u\le T$ son de intersección. El ensayo altera otras alturas (O78) y por sí solo no controla el exceso de masa dado el exterior de una celda.


### Cota local de la masa y prueba de esfuerzo

[J74–J79](DEPENDENCIAS.md) verifican [N207](alternativas/masa_local.md) tras la lectura de N200 por [N205](lecturas/masa_local.md). La única precisión añadida es la independencia de los auxiliares consultados en cada ensayo, o la validez de la cota dado el auxiliar conservado. Se renueva una caja del interior, con el radio fijado en cada sumando. En caso de fallo se paga el mayor tamaño de los testigos observables del fallo antes de soltar los relojes descartados. La pérdida en el déficit es cuadrática en ese radio. En la consulta de una trayectoria que pasa mucho tiempo cerca del ganador se restringe el test creciente al interior antes de usar asociación. En la cuenta final procede multiplicar por la probabilidad de la condición exterior.

Para una partición numerable con recintos que protegen siempre una caja física de radio $\rho$ hacia el pasado, y $w_C$ la masa condicional del evento de contacto positivo con peso $\exp[d(m_i+K_i)]$ en la celda, se obtiene incluso
$$
          \sum_C \mathbb E(w_C-C_*)^+\le C e^{-d'(\log\rho)^2}.
$$
En la comprobación de [N205 §6](lecturas/masa_local.md) se sueltan los indicadores exteriores para los testigos demasiado grandes y se paga el fallo con (Consulta) ordinaria de peso $w_{100}$. En la nueva absorción se emplea $w_{1024}$. Su cociente controla el supremo con umbral mayor que $\exp[(\log\rho)^{1/512}]$. Esto evita depender del volumen total. Se usa la unión de las excepciones sólo en el conteo, con las condiciones exteriores propias de cada punto en todos los cambios de ley. La cola se aplica tanto bajo la ley marcada como en la ordinaria. [O80](OBJECIONES.md) muestra que una sola masa puede tener supremo esencial infinito. Manteniendo los intentos de 50 y pasando a $\lceil\sqrt N\rceil$ niveles por intento, el error de (Comparar) mejora a $C e^{-d\sqrt N}$ con $N=\log_2 n$. La verificación del teorema principal conserva su argumento inicial más corto.


### Reintentar en el nivel de ruptura

[J80–J85](DEPENDENCIAS.md) verifican [N201](alternativas/continuar.md) con [N211 §§1–5](lecturas/continuar.md) y [N205 §8](lecturas/masa_local.md). Dada una madre con $w_C$ acotada y masa de área separada de cero, el fallo de las pruebas de una descendiente a profundidad $l$ cuesta $C e^{-dl}$ bajo la ley marcada desde esa madre. Para obtenerlo se conserva cualquier indicador de ese exterior en el conteo por niveles. La prueba ordinaria se refuerza para todos los subintervalos. El primer empalme intenta un salto fijo $K$. En su parte aceptada las submedidas buenas del interior, antes de normalizar, son iguales por traslación. Al proyectar sólo un nivel se conservan las pruebas en dos franjas temporales exteriores. Las tolerancias al unir todas las franjas forman dos sumas geométricas, que caben en el margen de la hija inicial.

La probabilidad de romper el empalme en una prolongación a profundidad $l$ se paga **desde la madre anterior al primer intento** por la torre en listas completadas. Para $K$ suficientemente grande, al elegir $\alpha>0$ pequeño se tiene de este modo
$$
   \mathbb E[\mathbf1_{\{\text{fallo}\}}e^{\alpha L}\mid
             \text{historia al iniciar el intento}]\le1-p
$$
con $p>0$ fijo y $L$ los niveles gastados. En caso de fallo se ensaya desde la ruptura. La probabilidad de atravesar una franja macroscópica de índices sin éxito es de potencia inversa en $n$. Esto da (Par-potencia), en variación total para el par de marcas, y (Comparar-potencia), para las masas y la factorización, uniformes en precio interior, sin (CU). El exponente no se cuantifica numéricamente. La edición del núcleo mantiene de momento la tasa original suficiente.

