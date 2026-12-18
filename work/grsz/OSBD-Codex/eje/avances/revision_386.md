# Revisión adversarial independiente de [386] · Precisión y probabilidad en consultas repetidas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [386, §§1–7](386_consultas_repetidas_con_precision_y_probabilidad_separadas.md), SHA-256 a7c3b5e01ffe59ae2d9a37220de2fb49a63de3bb4c1ac8d2ee64045472d39e97. Obtengo (2) bajo (1), también para el crudo contando la falta de acceso como fallo y al intercambiar los papeles del número de orígenes y del número de destinos distintos. No encontré una reparación matemática pendiente.

El acoplamiento puede depender de la lista determinista completa. La cota es uniforme en las listas admisibles, incluidos pares repetidos, separaciones arbitrariamente pequeñas y orígenes distintos que caen en la misma celda de OSBD. Por sí sola no identifica un acoplamiento válido para consultas elegidas en función de las respuestas. El parámetro $h$ se fija antes de comparar las leyes.

## 1. Insumos y escalas

Los identificadores abreviados son prefijos SHA-256. Usé las unidades de [381, (1), (2), §5](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) 83d506387d026a6a y [382, §1](382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) 94fe0cb3cc1559c9. El horizonte físico es $M^2 K$, el número característico de avances es $K$ y se divide la altura física por $M\alpha B$ con $B=K^{1/3}$. El precio reducido $p$ multiplica el avance **efectivo** en la altura ya dividida por $M$. La fase común se fija antes de observar los relojes. En ambos sentidos de la reflexión se mantiene la misma dirección $0<c\le c_0<1$.

Para las entradas individuales usé [384, (1), §5](384_condicionar_la_entrada_sin_regularidad_ni_cota_de_cardinalidad.md) 63d193349438f232 y su [dictamen](revision_384.md) 4d9b9beec387394e. Para las acciones conjuntas partí de [376, (2)](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) 89ecd94953beeeac y de la prueba de [377, §§1–6](377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md) 85384874a7160103, con [dictamen](revision_377.md) 444b18cf3d202220. Revisé la adaptación cuando se repite una fila del horizonte. De [378, (5), §4](378_cuspides_de_raiz_y_precio_logaritmico_de_fijar_los_origenes.md) d500083694d0279c usé los incrementos de las curvas y las colas de la referencia. Su comparación en distancia acotada Lipschitz no daría por sí sola la probabilidad solicitada.

Consulté en lectura el [registro de la línea interior](../../REGISTRO.md) en sus versiones 380176ddb6073da6 y 0d06fa1024456eb0, su [índice](../../avances/objetivo_2/README.md) 179b17a7679580ca y el planteo de [N323, §§1–2](../../avances/auditoria_kpz/alternativas/cuspides.md) 4ed9301e1474127a. El costo de energía y el control de las listas se comprueban abajo con las derivas y la ventana de [386]. La demostración aquí evaluada no necesita el teorema interior de matrices ni [385].

Escribí $\Lambda=\log\log K$. Para toda constante $a>0$ y cualesquiera $s,t$ fijos, en el rango de (1) se tiene
$$
              U^{-a}n^s e^{th}
              =\exp(-a\Lambda/400+s\log n+th)=o(1)
$$
uniformemente, porque $E_0\ge 1+h$. Esto sigue siendo cierto con $h$ acotado o con $h$ tan grande como $n^b$. En particular $U$ domina $T_0$ por un factor divergente y $2U$ está dentro del alcance de [383]. Para $N=U^4$, $N^{50}=(\log K)^{1/2}$. Para $n_0=\lfloor(\log K)^{1/202}\rfloor$ se tiene $n_0^{201}\le\log K$, y $\log(n_0^{1/12000})=\Lambda/(202\cdot12000)+o(1)$. Se satisfacen simultáneamente las dos exigencias de [384] y $m,k,n^b\le u$ en [377]. Los umbrales pueden depender de $b,J,c_0$.

## 2. Reflexión, recorte y comparación de columnas

Para $|x|,|y|\le U$ la diferencia de índices es $K+O(1+U B^2)>1$ uniformemente. En la transformación de [288, §2](288_compacidad_del_campo_con_escala_de_radio_finito.md) 3b68188679ed1aad se invierten los tiempos en la losa y se niegan las filas. Las listas admisibles desde $i$ a $j$ o $j-1$ empiezan en $i$ o $i+1$ y terminan en $j$ o $j-1$. Tras invertir y negar, empiezan en $-j$ o $-j+1$ y terminan en $-i$ o $-i-1$. Los pasos siguen siendo cero o uno. Completar las permanencias respeta el máximo y la lista vacía no puede conectar por haber más de una fila de diferencia. Se igualan así los máximos de las dos opciones, también con el piso. Como control finito adicional, verifiqué en memoria esa igualdad mediante evolución de la semilla en 70 294 casos, con avances de 2 a 5 y palabras de longitud a lo sumo 5 sobre las filas de $-1$ a $j+1$ desde cero. La justificación para cualquier longitud es la correspondencia de listas.

Sea $a=\theta+\omega B^2x$, $d=\theta+K+\omega B^2y$. Al sumar el entero $\lfloor-\theta-K\rfloor$ a las filas de la carta de fase $\{-\theta-K\}$ evaluada en $(-y,-x)$, resultan $\lfloor-d\rfloor,\lfloor-a\rfloor$. Son $-j-\mathbf1_{\{d\notin\mathbb Z\}},-i-\mathbf1_{\{a\notin\mathbb Z\}}$. Se usa el mismo traslado de los relojes reflejados para todos los pares. Las dos primeras opciones exactas antes de estos ajustes tienen igual avance $j-i$, y los desplazamientos de una fila cuestan $O(B^{-1})$ en el precio. No se presupone simetría exacta del campo de una sola pareja. La simetría de toda la referencia en ley se sigue de las partes 1 y 3 de [Dauvergne, Ortmann y Virág v7, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54).

En [383, (1)–(2)](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) e0e5a99d5e110c98 tomo $\epsilon=1/8$ y $L=2U$. A distancia $O(B^{-2})$ el módulo espacial de los valores con piso, incluida la forma, cuesta en media $O(U^{1/8}B^{-7/8}+U B^{-2})$. Agregar el costo del precio sigue dando $O(U^{-10})$. Los desplazamientos se pueden hacer aun en puntos de salto sumando múltiplos enteros de $1/(\omega B^2)$ a los argumentos.

La espiga en $-y$ entra en [384, (1)] para la orientación reflejada. El costo de la comparación recortada, restringida a las salidas en $[-U,U]$, es $O(U^{-12})$. Si $Z$ es el supremo del valor absoluto con piso en esa ventana, $\|Z\|_q\le C_q U^2$ por [383], también en la referencia. La media de $Z$ por encima de $U^4$ es $\le C_q U^{4-2q}$, suficiente con $q\ge7$. En ausencia de acceso el recorte crudo y el valor con piso pueden discrepar incluso en niveles pequeños. Se paga $U^4$ más $Z$ en la excepción de probabilidad $C e^{-d_0 M^2K}$, por Cauchy–Schwarz. Así queda (3) con margen. Las leyes de las columnas se empalman en las funciones continuas más los espacios finitos de celdas deterministas, refinados por reflexión e incluyendo las fronteras aisladas. Este uso es para un destino fijo por vez.

## 3. Extensión del intercambio y coste de los tests

Cada índice de consulta $e$ tiene su propio destino, restricción activa y máximo exterior de [377, §2]. El perfil anterior $H_{i(e)}$ puede ser el mismo para varias consultas. Incluso si sus máximos o sus conjuntos activos difieren, al pegar los incrementos en una celda común coinciden exactamente. Por eso una diferencia no constante en una celda activa para dos consultas debe corresponder a dos índices de curva distintos.

Para cada pareja de índices distintos se orienta según la curva inferior en el orden de derivas. La elevación del dato de [377, §4] se decide con el prefijo y usa el destino de la consulta de ese índice. La otra consulta sólo impone una restricción adicional de actividad, que se puede quitar para la mayoración. La proyección de dos curvas de [377, §5] se usa en ley, independiente del resto, antes de condicionar por un conflicto. La comparación escalar sigue costando dos usos por pareja y resto. Como máximo hay $m^2$ pares, y todos los controles de prefijo y geometría toleran la unión, pues $m\le n_0$. En particular no hace falta construir dos brownianos con deriva idéntica.

En el exterior sin conflicto la aplicación de la salida de la entrada pegada a las $m$ respuestas es 1-Lipschitz para la norma uniforme. El test compuesto cuesta $\le m$. En conflicto o al llegar al último intervalo, el primer orden de Taylor cuesta $\le m\delta_1$ por paso y el segundo $\le C m^2\alpha_{\rm paso}^2$ por la probabilidad correspondiente, con $\alpha_{\rm paso}=n_0^{-1/3}u^5$ en la notación de [377]. La unión de conflictos aporta el segundo $m^2$. Por [384, §5], $\delta_1,\delta_2\le Cn_0^{-12}$. Al insertar $\epsilon=1/12$ queda
$$
 C m^4\big(n_0^{-1/4}+n_0^{-11}+n_0^{3/4-12}\big)
   \le C'\exp(-c_2\Lambda).
$$
Por ejemplo basta $c_2<1/808$ y $n$ suficientemente grande, pues $4\log m=O_b(\log n)=o(\Lambda)$. Se conserva el test boreliano de las curvas iniciales y la elección medible del test suave según ellas. Los supremos de las acciones son finitos casi seguramente por [381, §5] y por el descuento de la referencia. El cobro de los errores de comparación se hace bajo la ley ordinaria antes del cambio de medida.

## 4. Energía y evento de curvas

Dentro de la ventana, casi por doquier,
$$
 \frac{\phi'_j-\phi'_{j-1}}W
   =2 V_0 Q_*\,\mathbf1_{\{x_{j-1}<t<x_j\}}
       +\mathbf1_{\{t<x_j\}}Q_j
       \qquad(j\ge2).
$$
A la derecha del propio pico toda la suma de índices $\le j$ desaparece. A izquierda, todos los sumandos son no negativos. Los signos y el orden débil de las derivadas se mantienen fuera de la ventana con derivadas cero. Por la identidad telescópica,
$$
 \mathcal D=\phi_i(x_i)-\phi_i(p_1)
    +\sum_{j=2}^i\int_{p_j}^{p_1}(\phi'_j-\phi'_{j-1})(t)\,dt\ge0.
$$

Cada $\int_{-T_0}^{T_0}Q_j^2$ es a lo sumo $2\log(1+2T_0/\rho)$. Al integrar la parte con $Q_*$ en las $k$ curvas se obtiene un costo $\le C k^2 V_0^2$ por ese logaritmo, antes del factor $W^2$. El cuadrado de la suma parcial en la curva $j$ cuesta $\le C j^2$ por el mismo logaritmo. La suma en $j$ da $O(k^3)$. Como $V_0^2\le3(k+h+\log n+D^3)$, el logaritmo de la ventana cuesta $O_{b,J}(\log n)$ y $W^2=C_3^2\log^2 n$, resulta $E\le C(\log n)^3(E_0+k^2\log n)\le C'(\log n)^4 E_0$. No se necesita disjunción de los picos.

El primer suceso de curvas se garantiza cubriendo intervalos de longitud $\le\rho$ y luego escalas $2^j\rho$ con intervalos solapados de longitud doble. El número total es $O(k(1+T_0/\rho+\log(T_0/\rho)))$. La reflexión con umbral constante por $\sqrt{\log n}$ en unidades de la raíz de cada escala paga esa unión. Para la segunda cota se usa que en un radio $t$ la varianza de la suma ordenada centrada es $\le6t$, y la de una diferencia entre listas a distancia $s$ es $\le8is$. En la malla de paso $t2^{-a}/i$ hay a lo sumo $\exp(Ci(a+1))$ listas por el orden. La suma de los máximos de incrementos entre niveles da $C\sqrt{t(i+v)}$ con fallo $Ce^{-v}$ como en [378, (5)]. Tomar $v=C'\log n+j$ en radios $2^j T_0/2$ permite unir en $j$ e $i$. Ambas condiciones son borelianas por continuidad y agotamiento en compactos. Juntas cuestan probabilidad a lo sumo $1/2$ de excepción para $n$ grande, independientemente de $h$.

## 5. Fallo de la lámina y exclusión de extremos lejanos

Para la primera línea de (7) se usa la versión parabólicamente corregida de $R$. La corrección al deshacerla es $-l^2-2(x-x_i)(x_i-y)$, a lo sumo $-l^2+2Dl$. En los radios $2^j\rho$ la unión de las cotas de [378, (5)] cuesta $C m\exp(-C'H_0)$. El primer índice suficiente para $l$ es $\le C_{b,J}(\log n+\log(2+l))$. Esto da la raíz escrita en (7), aun si $l<\rho$ o $U$ resulta enorme. Para la segunda línea se toma primero el umbral $U^{1/4}/2$ en la altura corregida de la referencia. Incluso un momento fijo alto basta para pagar la unión.

La propiedad de una consulta en OSBD se deduce en un acoplamiento de su columna por (3) y Markov a umbral $\rho$. Al volver a la ley de OSBD el costo total adicional de la unión es $\le C m U^{-2}/\rho=o(e^{-3h})$ por §1 de este dictamen. La perturbación de $2\rho$ en la diferencia se absorbe en la raíz de (7). El acceso simultáneo dentro de la caja se controla por [383]. Se han acotado las probabilidades marginales de los fallos y se suman en el campo original. No se postula un pegado conjunto de los acoplamientos de columnas.

Fuera de la ventana, [361, (1)](361_descuento_cuadratico_y_lineal_en_toda_la_region_del_eje.md) d9cb2f87a2dffe77 se aplica con peso en el destino. La distancia allí es $|\omega(y-x)+O(B^{-2})|\ge c'|x|$ y la duración regularizada es $1+1/K$. Al dividir por $\alpha$ el descuento domina $c'' |x|\min(U,B)$ y el error con control $\le U^{1/4}$ es $O(U^{1/4}(1+n^b)^{1/20})$. Para la referencia se usan [289, (2)](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md) 9b4c417df89128ae con [290, §3](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md) 4fbb368284592d60. Sumar Markov en las dos coordenadas de cajas unitarias pide un orden mayor que ocho para el peso de exponente $1/4$. Con el mismo umbral, el error es $O(U^{1/4}(1+|x|+|y|)^{1/4})$. En ambos casos se obtiene (8) y el costo de descartar el exceso del control es $o(e^{-3h})$. Así, eligiendo primero $C'$ y luego $n$ grande, el fallo de §5 de [386] queda dentro de $e^{-3h}/100$ en cada modelo.

Para las listas con $r_*\ge T_0/2$, las derivas dan exactamente $\sum_j(p_j-x_i)/(k+1)$, acotada por $l-(x_i-p_i)_+/(k+1)$. Si $r_*\ne l$, entonces $r_*=x_i-p_i$. En todo este rango
$$
 (k+1)\left(\sqrt{\frac{k+h+\log n+\log(2+r_*)}{r_*}}
                     +\frac{D^2}{r_*}\right)=o(1)
$$
uniformemente, evaluando en el extremo inferior y usando $k,h\le n^b$, $D\le1+2n^b$. El descuento final por la deriva basta si $r_*\ne l$. Si $r_*=l$ basta el cuadrado en $|x|\le U$. Cuando $|x|>U$, se tiene $l\sim |x|$ uniformemente y el precio de $|P(x_i;y)|$ es $o(|x|)$ por (7). Tras restar la deriva positiva queda por lo menos $4l$ de descuento, suficiente también si $r_*=l$.

## 6. Contabilidad entre los picos

Si $r_*<T_0/2$, toda la lista y los centros relevantes están en la ventana. Comparé desde un tiempo común inferior a todos los $p_j,x_i$ la integral de la derivada de la fila $i$ hasta $x_i$ con la de la lista hasta $x$. Después de terminar cada recorrido su integrando es cero. La constante de partida es la misma y se cancela. El integrando de la diferencia es no negativo porque hasta $x_i$ la fila $i$ domina a las filas menores y al cero, y a la derecha todas las filas posibles tienen derivada no positiva.

Si $p_i<x_i$, en $[p_i,x_i]$ el índice activo después de $p_i$ decrece y sus picos tampoco aumentan. En consecuencia los trozos anteriores a su pico forman un segmento inicial. Una vez sobrepasado un pico, ningún trozo posterior recupera la condición anterior. Lo que falta después de terminar en $x<x_i$ también está en el tramo terminal. En el segmento inicial la diferencia entre filas $i$ y $j$ recupera cada $Q_a$ con $j<a\le i$, con $t<x_j\le x_a\le x_i$ y $x_a-t\le r$. El costo integrado dividido por $W$ es al menos $S/\sqrt{r+\rho}$. En los tramos terminal y derecho se pierde al menos $V_0Q_i$ por unidad en esa escala. Si $p_i>x_i$, el recorrido por la propia fila $i$ hasta $p_i$ ya paga esa cota en $[x_i,p_i]$. Esta distinción incluye $i=1$, intervalos de longitud cero y todos los posibles órdenes de $x,p_i,x_i$ compatibles con $p_i\le x$.

La integral terminal da $2V_0(\sqrt{r_0+\rho}-\sqrt\rho)$ y la derecha la expresión análoga con $r_+$. Si $r>\rho$ y $r_0<r/2$, entonces $S/\sqrt{r+\rho}\ge\sqrt r/(2\sqrt2)$. En los otros casos basta $r_0$ o $\rho$. La desigualdad aritmético-geométrica con $\sqrt{r+\rho}$ controla después $\sqrt S$, lo que prueba (10) sin recurrencia.

En los incrementos centrados el retroceso propio cuesta una vez $\sqrt r$ si $p_i\le x_i$. En caso contrario es parte de la longitud derecha. Para los segmentos anteriores a los picos se usa
$$
 \left(\sum_{j<i}\sqrt{l_j}\right)^2
               \le S \sum_{u=1}^{i-1}u^{-1}.
$$
En cada segmento restante basta repartir su longitud en a lo sumo $k$ filas y usar Cauchy–Schwarz. Las particiones cuestan $O(k)$ errores microscópicos. Con el módulo de $\mathcal G$ resulta el precio de §6 de [386]. La parte de (7) más $l$ está acotada por $C V_0(\sqrt l+\sqrt\rho)$, maximizando $((1+2D)l-l^2)/\sqrt l$ para $l>0$ y usando $\log(2+l)=O_{b,J}(\log n)$. Aquí $l\le r_0+r_+$, incluso si el camino termina antes de $x_i$. Por (10) se puede elegir $C_3$ para que lo absorbible sea $\le\mathcal D/2$. Resta
$$
 C\log n\,(k+V_0)\sqrt\rho=O_{b,J}\big(\log n\, n^{3b/2-A_0/2}\big)
                                  =o(n^{-J}).
$$
Esto verifica (9) simultáneamente para los supremos, sin elegir ganadores ni imponer distancias mínimas entre centros.

## 7. Cambio de medida y probabilidad final

Para la ley inicial $\mu$ de las curvas sea $Z_\phi=d(\mu\circ(B\mapsto B+\phi)^{-1})/d\mu$. La modificación está anclada en cero y tiene derivada de cuadrado integrable en ambas semirrectas. En varianza dos, la parte aleatoria gaussiana del logaritmo tiene varianza $E/2$ y el término constante es $-E/4$. Para el condicionamiento previo al traslado, una versión de la densidad es
$$
 Z(B)=Z_\phi(B)\frac{\mathbf1_{\mathcal G}(B-\phi)}{\mu(\mathcal G)},
             \qquad \mathbb E_\mu Z^2\le4e^{E/2}.
$$
En particular la ley del núcleo se conserva y sigue independiente de la entrada. La excepción de $\mathcal G$ no se suma a la probabilidad final. Esta propiedad permite fijar sus umbrales sin $\sqrt h$.

Después de restar el valor del horizonte en el origen, el anclaje común se cancela. La lista constante aporta $(B_i+\phi_i)(x_i)$ al supremo que se resta. En el otro sentido se puede elegir la abscisa $x_i$ en la acción del núcleo completo. En el acierto de §5 esto coloca $S_{P,e}$ a distancia entre cero y $n^{-J}/20$ de la respuesta cruda. Se mantienen los supremos casi seguramente finitos por continuidad absoluta y crecimiento de los perfiles.

Para cualquier test boreliano de módulo a lo sumo uno, la convolución con las $m$ densidades de radio $n^{-J}/20$ tiene derivadas parciales de órdenes uno y dos acotadas por $C n^{2J}$. Se deriva sólo en una o dos coordenadas y en las demás la integral de la densidad es uno. Al escribir la esperanza bajo $\mu$, se traslada el argumento por el vector negativo $( -U^B_{i(e)}(x_{i(e)}) )_e$. El factor de las curvas es $Z$ truncado a $L=4000e^{4h}\mathbb E_\mu Z^2$. El error por modelo es $\le \mathbb E_\mu Z^2/L$. Dividir el peso por $L$ y el test por $C n^{2J}$ es legítimo en (4), pues las curvas siguen observadas. El costo total para las leyes suavizadas es a lo sumo
$$
 e^{-4h}/2000+C n^{2J}\exp(4h+E/2-c_2\Lambda).
$$
La constante de (1) se fija después de $C_3$, de modo que $c_2\Lambda$ cubra $E/2+7h+2J\log n$ y un margen constante. Se obtiene así el error de variación total $\le e^{-3h}/100$. No se ha multiplicado la precisión del ruido por el precio de la densidad.

El acoplamiento por masa común de los vectores suavizados se prolonga por leyes condicionales de las respuestas originales, incluidas las posibles coordenadas $-\infty$ en los crudos. Se puede retener también el evento de acceso. Cuando coinciden los vectores suavizados y ambas listas tienen el éxito de §5, la desigualdad triangular usa dos errores de concentración y dos de ruido, para un total $\le n^{-J}/5$. El fallo conjunto cuesta $\le3e^{-3h}/100$.

En el sentido inverso se aplica todo lo anterior a los pares $(-y_e,-x_{i(e)})$, que conservan $D,m,b,J,h$. La fase reflejada es determinista y el número de filas es ahora el de destinos distintos. El error adicional en la lista con piso tiene probabilidad $\le C n^J U^{-10}=o(e^{-3h})$ de superar $n^{-J}/5$ por la reflexión simultánea de §2. Se incluye la eventual falta de acceso de la orientación original mediante [383]. Aun sumando estos costos se conserva el presupuesto $e^{-h}$ y hay margen en la precisión. Queda verificado el enunciado con las dos opciones para contar las filas.
