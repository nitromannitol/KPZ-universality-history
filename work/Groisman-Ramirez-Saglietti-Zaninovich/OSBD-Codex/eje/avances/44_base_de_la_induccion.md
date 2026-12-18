# Núcleos crudos y base de la inducción en ley

**13 de diciembre de 2026.** Convenciones para realizar el programa de [40]. Se prueba la entrada simultánea de las cuatro distancias de [39] en un primer rango y se separan las cotas gruesas a cualquier altura. En esta versión se usan sólo el acoplamiento por filas, las cotas brownianas y argumentos de Poisson en cajas cortas. El procedimiento de dividir en cajas cortas procede de [revisión de 44, §6](revision_44.md), revisado en [revisión de 47, §§4–6](revision_47.md). La [versión anterior](previa_44.md) empleaba estimaciones del ahorro colectivo. Ninguna comparación en el rango superior es hipótesis del capítulo.

## 1. Parámetros

Fijemos $\nu\ge1$ y hagamos $\ell\to\infty$. Usaremos las alturas enteras
$$
        m_0=\lceil\ell^{1/50}\rceil\le m\le\ell^\nu,\qquad
                              m_b=\lfloor\ell^{1/20}\rfloor,
$$
con base hasta $m_b$. Para la pendiente de duración por fila usemos
$$
 \lambda\in J_m=\ell\,[1/2+\ell^{-1/1000}\log(m/m_0),
                               2-\ell^{-1/1000}\log(m/m_0)].
$$
Todas las pendientes quedan comparables con $\ell$ y las cercanas a $\ell$ se conservan en todas las alturas. Para $j\le(1-c)m$ con $c>0$ fijo el margen en $J_j$ desde $J_m$ es $\ge c\ell^{1-1/1000}$. Se trabaja en ventanas físicas y de índices de filas de cualquier grado polinómico fijo en $\ell$. Una excepción arbitraria tiene probabilidad $O_A(\ell^{-A})$ para todo $A$ fijo, ajustando las constantes según ese grado y la potencia pedida. Los resultados por franja con centro de tiempo arbitrario usan invariancia por traslación.

Se fijan los siguientes exponentes, deliberadamente holgados en la base,
$$
 \begin{split}
        0<\xi&<1/(1000\nu),\qquad e_m=\ell^{-1/500}m^\xi,\\
        R_c&=\ell^{1/1000000},\qquad R_e=\ell^{1/10000},
                 \qquad p\ge 10000.
 \end{split}                                                     \tag{1}
$$
Así $e_m\le\ell^{-1/1000}$ y $e_m R_c^p\ge\ell^{8/1000}$. Se desean las pruebas de [39] al menos hasta $R_c$ y para componer se podrán usar hasta $R_e$ si se dispone del argumento de saturación de [39, §5] en diámetros grandes. Se fijan también $0<\rho_0\le\rho<1/2$ y $h$ finito arbitrariamente grande. En esta nota los exponentes y las constantes en la ley de probabilidad se fijan antes de aumentar $\ell$. La letra $K$ en errores numéricos permite potencias del logaritmo de $\ell$.

## 2. Modelo con puntas cerradas

Sobre $m$ filas consecutivas de procesos de Poisson independientes de tasa uno en la recta consideramos el máximo $K_m^{\rm raw}(u,v)$ del número de marcas en sucesiones de tiempos estrictamente crecientes en $[u,v]$, etiquetas no decrecientes y al menos una marca de cada fila. Los índices se ordenan según el recorrido de las visitas. Se asigna el valor $-\infty$ a la inviabilidad. En casi toda realización localmente finita sin coincidencias de tiempos existen los máximos cuando son viables. Como función de las dos puntas la altura es semicontinua superior, pues en un compacto se toma el máximo de un número finito de pesos sobre condiciones cerradas de pertenencia. También es medible por esta descripción o por enumeración de las marcas. El libre crudo de Poisson se define igual sin la exigencia de visitas.

Entre bandas disjuntas, con sus posiciones de filas sobrentendidas, vale
$$
               K_{i+j}^{\rm raw}(u,v)=
              \max_{u\le z\le v}(K_i^{\rm raw}(u,z)
                                     +K_j^{\rm raw}(z,v)).       \tag{2}
$$
Los dos lados cerrados no permiten repetir una marca, por separación de las filas y ausencia de coincidencias. Toda cadena se corta entre ambas bandas y toda pareja de cadenas admisibles se concatena. El mismo hecho da la maximización entre cualquier número finito de bandas y permite escoger el tiempo de corte en todo el intervalo entre la última marca de una y la primera de la siguiente.

En los ensayos de leyes se usa la versión finita
$$
       K_m^f(u,v)=\max(K_m^{\rm raw}(u,v),-\ell^{10+4\nu}).
$$
Este piso se aplica **después** de maximizar todas las visitas de la franja. No se usa (2) para el núcleo con piso sin justificar la retirada del piso. En un intervalo de duración $\ge c m\ell$ y extremos en una ventana polinómica, se tiene viabilidad simultánea de todas las franjas consideradas salvo excepción de probabilidad $O_A(\ell^{-A})$ para cualquier $A$. Por ejemplo, en cada fila todo subintervalo interior de longitud $c\ell/2$ contiene una marca salvo tal excepción, por huecos de Poisson y unión en una malla entera. Se usan intervalos sucesivos disjuntos para las visitas. Tanto para la viabilidad como para las cotas de peso se pueden trasladar todos los tiempos por un origen determinista común.

El núcleo de referencia crudo $P_m^{\rm raw}$ es el máximo de incrementos de $m$ movimientos brownianos estándar de dos lados con deriva uno a lo largo de una trayectoria con tiempos no decrecientes entre $u$ y $v$. La orientación de filas se toma en el orden de recorrido de [28]. Para $v\ge u$ vale (2) con estos pesos y sus incrementos en lugar de las marcas. En compactos de puntas admisibles el núcleo es continuo. Todas las muestras de distintos grupos de filas en un solo producto son independientes. No se imponen dependencias entre la ley real y la de referencia salvo al especificar acoplamientos.
Con $s_m,w_m,z,\mathcal T,\mathcal Z$ de [43, (1)] se toman en una franja los tiempos físicos $u=w_m x$, $v=m\lambda+w_m y$, eventualmente trasladados por un origen común, y los núcleos
$$
        Q_{m,\lambda}(x,y)=\frac{K_m^f(u,v)-\mathcal Z_{m,\lambda}(v-u)}{s_m},
 \qquad P_{m,\lambda}(x,y)=\frac{P_m^{\rm raw}(u,v)-\mathcal T_{m,\lambda}(v-u)}{s_m}.
                                                                    \tag{3}
$$
Se usa el mismo símbolo para la ley al aplicar [39]. Ambos son invariantes por traslación simultánea en los dos argumentos. La referencia es en ley $P_m$ de [28, (1)], sin dependencia en $\lambda$. Las ventanas de diámetro $\le R_e$ tienen duraciones comparables con $m\lambda$ ya que $R_e m_0^{-1/3}=o(1)$. En composición las coordenadas físicas se trasladan por $\lambda$ veces el desplazamiento en filas. Con centro común en todas las piezas, el término sustraído es aditivo.

## 3. Acoplamiento elemental para las primeras alturas

En $m\le m_b$ y en toda ventana de diámetro $\le R_e$ se pueden acoplar el libre de Poisson y el browniano con deriva uno de modo que para todas las puntas en ella, también sobre cualquier subintervalo de su intervalo físico abarcador,
$$
            |P_{\rm Pois}^{\rm raw}-P_m^{\rm raw}|\le C m\ell^{31/100}
                                                                    \tag{4}
$$
salvo fallo arbitrario en potencias de $\ell^{-1}$. Damos una construcción para no requerir una tasa en el teorema de aproximación fuerte.

Para una variable $Z$ de ley Poisson de media uno menos uno, sea $p_k=\Pr(Z=k)$, $k\ge-1$. Tomemos $J\ge0$ entero de masas $(j+1)p_j$ para $j\ge0$, normalizadas por la media de $Z+1$. Detengamos un movimiento estándar iniciado en cero a la primera salida de $(-1,J)$, con tiempo cero para $J=0$. Dado $J=j\ge1$, sale en $j$ con probabilidad $1/(j+1)$, y el tiempo tiene media $j$ por las martingalas del movimiento y de su cuadrado menos el tiempo. Todos sus momentos de orden $k$ están acotados por $C_k(1+j)^{2k}$ comparando con la salida del intervalo simétrico y usando la probabilidad positiva de salir en una unidad de tiempo en la escala uno. Por tanto la posición detenida tiene ley $Z$, el tiempo de detención tiene media $\mathbb E J=\mathbb E(Z(Z+1))=1$ y tiene momentos finitos de todo orden.

Se repite desde cada detención con umbrales independientes nuevos. Por Markov fuerte se obtienen pares de incrementos y tiempos independientes e idénticamente distribuidos. Al sumar uno a cada incremento del movimiento detenido se obtienen las cuentas de Poisson en los intervalos físicos sucesivos de duración uno. Condicionalmente a las cuentas se colocan las marcas en esos intervalos con puntos uniformes independientes. El movimiento original sin cambio de tiempo da la referencia browniana de la fila. Se puede comenzar en cualquier origen físico determinista y completar con incrementos independientes fuera de la región necesaria.

El intervalo abarcador requiere a lo sumo $C\ell^{21/20}$ pasos en la escala física. Para las sumas de los tiempos de detención centrados el momento de orden $2q$ hasta el paso $k$ está acotado por $C_q k^q$, expandiendo y omitiendo los índices de multiplicidad uno. Por tanto salvo fallo arbitrario todas las detenciones distan de sus índices en $\le\ell^{56/100}$, por unión sobre pasos y filas y elección de $q$. En un movimiento browniano la oscilación en pares a esa distancia o menor hasta tiempo $C'\ell^{21/20}$ es $\le C\ell^{31/100}$ con fallo arbitrario por reflexión y cubierta de intervalos. También todas las cuentas en intervalos unitarios tienen ese tope. Así el error del conteo acumulado respecto de la referencia con deriva, incluyendo ambos límites en las marcas, es $\le C\ell^{31/100}$. Se suman dos errores por fila en cada partición de tiempo. El libre de Poisson es el máximo sobre esas particiones, con omisiones permitidas, ya que las marcas son distintas en tiempo. Para intervalos degenerados se pueden incluir las marcas de ambos extremos sin repetir ninguna fila. Se obtiene (4).

En toda ventana física polinómica, para $1\le d\le m_b$ y $V\asymp d\ell$, el libre de Poisson $P_{\rm Pois}^{\rm raw}$ y las visitas obligatorias satisfacen simultáneamente, salvo excepción arbitraria,
$$
       0\le P_{\rm Pois}^{\rm raw}(u,u+V)-K_d^{\rm raw}(u,u+V)
                                          \le C_A d^2\log\ell .    \tag{4a}
$$
En efecto, tomando $L=C_A'\log\ell$ suficientemente grande, por una malla entera, vacío de Poisson y Chernoff, en cada fila todo intervalo de longitud $L$ contiene una marca interior y todo intervalo de longitud $\le dL$ contiene a lo sumo $C dL$ marcas. La unión es polinómica, también sobre $d$. Dados cortes óptimos $t_0=u,\ldots,t_d=u+V$ del libre se usan
$$
                 t'_i=u+(1-dL/V)(t_i-u)+iL .
$$
Se conservan ambas puntas y cada fila recibe duración $\ge L$. Cada corte se mueve a lo sumo $dL$. Son viables las visitas y se pierden a lo sumo $2C dL$ marcas por fila. La cuenta incluye los dos lados de los cortes y no hay coincidencias entre filas.

En la base $m_0\le m\le m_b$ fijemos $A_m=a$, $B_m=b$ de [43, (1)]. El costo de (4a) dividido por $s_m$ es $O_A(\ell^{-5/12}\log\ell)$. De (4), dividiendo por $s_m\ge c\ell^{1/2}m^{1/3}$, resulta en el acoplamiento
$$
           \|Q_{m,\lambda}-P_{m,\lambda}\|_{I^2}
                                \le \ell^{-1/8}                  \tag{5}
$$
con fallo arbitrario, uniformemente en $|I|\le R_e$. El exponente de $m^{2/3}\ell^{31/100-1/2}$ en $\ell$ es a lo sumo $-19/100+1/30<-1/8$. En (5) las normas de ambos núcleos tienen momentos de cada orden fijo acotados por un polinomio de $\ell$, por las sumas de cuentas, las oscilaciones de movimientos y el piso. En particular la norma de la diferencia tiene en todo $L^q$, $q$ fijo finito, cota $2\ell^{-1/8}$ para $\ell$ grande. Esto prueba de modo directo (B) en la base.
## 4. Cotas de una sola ley para la referencia

Para $P_{m,\lambda}$ de (3) y cualquier $m$ en el rango, se tiene [39, (4)] a todo nivel positivo, con cualquier exponente de cola fijado y parámetro $\rho_0>0$, en $1\le R\le R_e$. En cuadrados de lado uno alrededor de cero el error sobre la parábola tiene momentos uniformes de todos los órdenes. Basta [DOV, Teo. 1.3] para su aproximación en norma uniforme con momentos exponenciales estirados a la hoja y [DOV, Prop. 10.6] para la hoja. Las referencias son a [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309). Se puede usar cualquier lado constante en este argumento. Para una caja unitaria alrededor de $x_*,y_*$ arbitrarios en la ventana, se traslada el origen y se toma la carta centrada en $\mu=\lambda+w_m(\lambda)(y_*-x_*)/m$ de modo que los dos argumentos en ella quedan en un compacto fijo. Por (4) de [43] sin su término de error, al centrar la carta nueva se obtiene la parábola con error de Taylor $\le C R^3 m^{-1/3}$ en la ventana original, acotado por uno. Más explícitamente, para la duración efectiva $V$ se interpone la referencia $V+2\sqrt{mV}$ entre las dos tangentes. El residuo en la carta nueva es acotado por una constante al dividir por $s_m(\mu)$, y en la original vale $-z^2+O(R^3m^{-1/3})$ al dividir por $s_m(\lambda)$. Las escalas tienen cociente acotado. Una unión sobre $O((1+R)^2)$ cajas unitarias, usando momentos suficientemente altos según $\rho_0$ y el exponente pedido, da la cota afirmada. En efecto el momento de orden $q$ de la norma global elevado a $1/q$ es $\le C_q R^{2/q}$.

También vale el acoplamiento de [39, §2] para esa ley. Damos los detalles de localización. Para una pareja fija de extremos de argumentos $x,y$ en la ventana, la máxima desviación en unidades $w_m$ de la trayectoria óptima extrema derecha respecto del segmento recto tiene cola menor que toda potencia fijada. Aquí se comparan primero las posiciones físicas de corte con la interpolación lineal al salir de cada fila. Se usa [DOV, Lema 9.3] en la misma forma que [38, §3], evitando aplicarlo en puntas aleatorias.

Dividamos diádicamente el intervalo entero de filas en mitades redondeadas, hasta tamaño uno. Un nodo de tamaño $d$ en el nivel $k$ tiene $d\le 2m\,2^{-k}$. Fijemos $1\le r\le m^{1/12}$ y una constante $C_2$ grande. En las dos puntas de cada nodo ensayamos los puntos de una malla de paso $\lambda d^{2/3}$ a distancia $\le C_2 r w_m+2\lambda d^{2/3}$ de las posiciones del segmento recto **del intervalo original**. Son $\le C(1+r) 2^{2k/3}$ por punta. Para todas las parejas de estos puntos que abarquen una duración entre $\lambda d/4$ y $4\lambda d$, con $d\ge2$, el Lema 9.3 da en la mitad del nodo una desviación respecto de su propia interpolación $\le C r(k+1)^2\lambda d^{2/3}$ salvo fallo total $\le C_A r^{-A}$ para cualquier $A$. Se suman los pares, los $\le 2^k$ nodos y los niveles usando la cola $e^{-c r^{3/4}(k+1)^{3/2}}$. El umbral local se toma independiente de $C_2$.

Detenemos la subdivisión en cuanto $d<C_3 r^3(k+1)^6$. En los nodos anteriores se tiene por inducción de arriba hacia abajo una desviación de corte respecto de la interpolación **entre sus dos puntas reales** de a lo sumo
$$
                         C r (k+1)^2\lambda d^{2/3}.            \tag{6}
$$
En efecto al sumar el efecto de los desvíos de los ancestros sobre la duración por fila la cota es $C\lambda r (k+1)^2 d^{-1/3}$ por la progresión geométrica, menor que $\lambda/8$ con $C_3$ grande. La duración original por fila es $(1+o(1))\lambda$. Los dos redondeos simultáneos, ambos hacia abajo y ambos hacia arriba, quedan entonces en el rango de duraciones de las parejas ensayadas. El orden [DOV, Lema 3.6] para las trayectorias extremas derechas da (6), con el costo del paso de malla. Se usan restricciones de la extrema derecha original, que son extremas derechas entre las puntas reales por sustitución de un óptimo. La suma de (6) sobre los ancestros es $\le C r w_m\sum_{k\ge0}(k+1)^2 2^{-2k/3}$, por lo que se pudo fijar $C_2$ antes de la unión para mantener todas las puntas en el rango ensayado.

En los nodos detenidos la monotonía de los tiempos de corte acota cualquier desviación adicional por $C\lambda d$. Para $r\le m^{1/12}$ la cota $C\lambda r^3(1+\log m)^6$ es $\le C' r w_m$. Para $r>m^{1/12}$ basta usar el fallo en $m^{1/12}$ y aumentar la potencia, pues la desviación total nunca supera $C m^{1/3} w_m$. Así se prueba la cola polinómica arbitraria. También queda cubierta toda la porción horizontal de cada trayectoria en cada fila, ampliando la cota por un paso de la interpolación original.

Para dos rectángulos de argumentos separados por $\sqrt D$ en ambos lados y en el mismo orden, las líneas de interpolación de los dos haces de pares conservan una separación de al menos $\sqrt D$ en las unidades de $w_m$. En cada haz bastan las dos trayectorias de las esquinas diagonales por el mismo orden de las extremas. Se puede tomar un tubo alrededor de cada haz de margen $\sqrt D/4$ para $D$ grande, absorbido el paso por fila. Al conservar en copias nuevas sólo los incrementos del tubo pertinente y usar incrementos nuevos independientes fuera, como en [36, §2], se obtiene un acoplamiento con las restricciones independientes salvo fallo de orden $C_A D^{-A}$ para todo $A$. Para $D$ acotado se aumenta la constante. Ello basta para [39, §2].

### 4.1. Dos estimaciones simultáneas para Poisson en bloques cortos

Usaremos $K_{\log}$ para factores acotados por $C_A\log^{C_A}\ell$ que pueden variar entre líneas. Sea $P_d^{\rm lib}$ el libre de Poisson. Para $1\le d\le m_b$, $\theta\asymp\ell$, $v\ge0$, $x=v/(\theta d)$, en toda ventana polinómica tenemos salvo excepción arbitraria simultáneamente
$$
 P_d^{\rm lib}(u,u+v)
   \le \mathcal T_{d,\theta}(v)
             -c\sqrt\theta\,d(\sqrt x-1)^2
                      +K_{\log}\sqrt\ell\,d^{1/3}.               \tag{6a}
$$
Asimismo si $v/d\asymp\ell$,
$$
 K_d^{\rm raw}(u,u+v)\ge v+2\sqrt{dv}-K_{\log}\sqrt\ell\,d^{1/3}.
                                                                    \tag{6b}
$$
Los factores de comparabilidad se fijan antes de las estimaciones.

En efecto, sea $T=\ell^{21/20}\log^2\ell$. En §3 la construcción de (4) admite una ventana de longitud $T+4$. La cantidad de pasos crece por un polilogaritmo, que se absorbe en el margen de potencia $56/100-(21/20)/2>0$ para los tiempos de detención y en el de la cota de oscilación browniana. Para dos puntas enteras fijas a distancia $v\le T+2$ y una banda fija, la referencia sin deriva tiene ley $\sqrt v L_d^B(0,1)$. Por [DOV, Teo. 1.3 y Prop. 10.6] en el origen, $d^{1/6}|L_d^B(0,1)-2\sqrt d|$ tiene cola $\le C\exp(-c h^{3/2})$ a nivel $h\ge1$, uniformemente en $d$. Para los valores acotados de $d$ basta sumar las oscilaciones brownianas. Con (4) se obtiene
$$
          |P_d^{\rm lib}(u,u+v)-v-2\sqrt{dv}|
                   \le K_{\log}\sqrt v\,d^{-1/6}
                                    +C d\ell^{31/100}             \tag{6c}
$$
con fallo arbitrario. Se pasa a probabilidades de los relojes para cada par fijo antes de unir sobre las bandas y puntas enteras, en número polinómico. No se requiere un mismo movimiento browniano en todas las comparaciones.

Para $v\le T$ real se redondea el intervalo hacia afuera en la cota superior y hacia adentro en la inferior cuando $v/d\asymp\ell$. El cambio de forma es $O(1+\sqrt d)$ aun cerca de cero. Al restar la tangente de $\theta$ la forma deja $-\sqrt\theta\,d(\sqrt x-1)^2$. El error que depende de $v$ queda acotado por $K_{\log}\sqrt\theta\,d^{1/3}\sqrt x$ más el costo de redondeo. La parte con $|\sqrt x-1|$ se absorbe con media pérdida cuadrática y $K_{\log}\sqrt\theta\,d^{-1/3}$. Los demás errores, incluidos los de (4a) cuando se usa el límite inferior, son $o(\sqrt\ell\,d^{1/3})$. Se deducen (6a) y (6b) en este rango.

Para $v>T$ toda cuenta de una fila en un intervalo de longitud $a$ es a lo sumo $a+C_A(\sqrt{a\log\ell}+\log\ell)$ simultáneamente en la ventana, por Chernoff y redondeo exterior. Sumando sobre las filas de los cortes de cualquier trayectoria se obtiene $v+C_A(\sqrt{dv\log\ell}+d\log\ell)$ por Cauchy–Schwarz. Como $x\ge c'\log^2\ell$, el error es $o(v/\sqrt\theta)$ y se tiene (6a), por ejemplo con $c=1/2$. La pendiente $\theta$ en toda la argumentación puede insertarse después de las uniones.

## 5. Las cuatro pruebas en la base

Mostramos (C), (U) y (S) de [39] hasta $R_e$ con $C_*=2$ en la base. Por (5) y desigualdad triangular cada lado izquierdo cuesta $\le6\ell^{-1/8}$, incluso el máximo de dos copias independientes acoplando cada una con su referencia. Por tanto bastan los niveles $D\ge\ell^\zeta$ para $\zeta=1/(100(h+1))$. En efecto para $D<\ell^\zeta$ el lado derecho de [39, (1)] es al menos $2^{1-h}\ell^{-1/500-\zeta h}$.

Para los niveles restantes, (5) y §4 por unión de cajas unitarias dan para ambas leyes
$$
                      \|K-p_0\|_{I^2}\le D/4
$$
salvo fallo arbitrario en potencias de $\ell^{-1}$. Se usan momentos tan altos como sean necesarios según $\zeta$ y el grado de la unión sobre las cajas, sin depender de los perfiles. En (C) y (U) las pruebas de cola y la diferencia por supresión se anulan en este evento en cada ley por separado. Para (S) hace falta también el acoplamiento de una sola ley de [39, §2]. En la referencia ya se obtuvo en §4 con fallo arbitrario al nivel indicado.

Para el modelo con visitas en la base $m\le m_b$, $V/m=\theta\asymp\ell$, consideremos un prefijo de $j$ filas y duración $v$ de un óptimo con visitas. Por (6b) en la franja y (6a) en los dos trozos, usando la misma tangente de $\theta$ y descartando la segunda pérdida cuadrática,
$$
                     (\sqrt v-\sqrt{\theta j})^2/\sqrt\theta
                                 \le K_{\log}\sqrt\ell\,m^{1/3}.
$$
Por tanto $|v-jV/m|\le K_{\log}\ell m^{2/3}$ para todas las puntas y cortes simultáneamente. Basta multiplicar la cota de la diferencia de raíces por su suma, que es $\le2\sqrt V$. También se cubre la porción de trayectoria en cada fila ampliando por un paso de la recta. Para los rectángulos de (S) los tubos de ancho $\sqrt D\,w_m/4$ en torno a cada haz de segmentos encierran así los óptimos y están separados para $\ell$ grande con $D\ge\ell^\zeta$. Se copian los relojes en los tubos y se completa fuera con muestras independientes como en §4. Cuando el encierro se cumple en las tres realizaciones las restricciones coinciden en los dos rectángulos.

En el acoplamiento de (S) los dos máximos coinciden cuando además vale la cota anterior de $\|K-p_0\|$. Los tres costos excepcionales en esperanza son menores que cualquier potencia de $\ell^{-1}$, por Cauchy–Schwarz y los momentos polinómicos antes indicados, pues se puede restar el valor determinista de la prueba parabólica, común a las dos versiones por las condiciones de déficit. Así se obtienen las cuatro pruebas. Para las hipótesis de probabilidad de una sola ley en **todos** los niveles $D$ y alturas, se dará un argumento adicional, ya que el radio polilogarítmico en $\ell$ de la última localización no basta si $D$ aumenta lentamente.
## 6. Estimación gruesa en toda altura

Supongamos para una altura $m$ y pendiente $\lambda$ que el centro cumple
$$
       |U_m(\lambda)|/\sqrt\ell+\sqrt\ell\, |V_m(\lambda)|
                              \le C\ell^{-1/200},                \tag{7}
$$
usando los coeficientes de [43, (1)]. Esto se deduce de [43, (12)] con $i=m_0$, en caso de tenerlo, pues los coeficientes son cero en la base y $m_0^{-1/3}\le\ell^{-1/150}$. En toda ventana física de tamaño polinómico, para cualquier duración $V\ge0$, salvo fallo arbitrario,
$$
 \frac{K_m^{\rm raw}(u,u+V)-\mathcal Z_{m,\lambda}(V)}{s_m}
   \le C\log^C\ell+C\ell^{-1/200}m^{2/3}
              -c m^{2/3}(\sqrt{V/(m\lambda)}-1)^2 .             \tag{8}
$$
En efecto para $m\le m_b$ sirve (6a) con $\theta=\lambda$. Para $m>m_b$ dividimos en $\lceil m/m_b\rceil$ partes equilibradas, de alturas $m_b/3\le d_i\le m_b$. En los cortes de una trayectoria cualquiera usamos (6a) con la misma $\theta$ en cada parte. La suma de las tangentes da la tangente del total, y la convexidad de $x\mapsto(\sqrt x-1)^2$ da al menos la pérdida global por Jensen con pesos $d_i/m$. El error total antes de normalizar es
$$
      K_{\log}\sqrt\ell\sum_i d_i^{1/3}
      \le C K_{\log}\sqrt\ell\,m m_b^{-2/3}
                               =o(\sqrt\ell\,m\ell^{-1/200}).
$$
En los dos casos se sustituye la tangente por el centro de (7) con costo normalizado $\le C\ell^{-1/200}m^{2/3}(1+|V/(m\lambda)-1|)$. Se absorbe una fracción del cuadrado usando $|x-1|\le(\sqrt x-1)^2+2|\sqrt x-1|$. Para extremos del núcleo con piso en la ventana de (3) se tiene la misma cota por viabilidad.

Para $V=m\lambda$ la estimación inferior es
$$
 \frac{K_m^{\rm raw}(u,u+m\lambda)-\mathcal Z_{m,\lambda}(m\lambda)}{s_m}
                 \ge -C\log^C\ell-C\ell^{-1/200}m^{2/3} .        \tag{9}
$$
Basta (6b) si $m\le m_b$. Para $m>m_b$ se concatenan las mismas partes en los cortes deterministas proporcionales a sus alturas, con sus visitas completas. Las formas se suman exactamente y el error se estima igual que para (8). Se aplica (7) para cambiar el centro. La misma estimación inferior con respecto a $V+2\sqrt{mV}$, con error $\le C\ell^{-1/200}m\sqrt\ell+C s_m\log^C\ell$, vale siempre que $V/m\asymp\ell$ sin requerir (7). En (8)–(9) el exponente $1/200$ es mayor que el doble del exponente $1/1000$ de margen de pendientes. Así la curvatura en (8) vence al error grueso ya a distancias de un múltiplo fijo de ese margen y para $m\ge m_0$.
