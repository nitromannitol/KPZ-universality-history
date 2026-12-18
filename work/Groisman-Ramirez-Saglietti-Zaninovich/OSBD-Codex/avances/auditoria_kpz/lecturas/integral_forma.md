# Forma y equilibrio desde los relojes. Lectura adversarial integral

14 de diciembre de 2026, Santiago de Chile (UTC−03). Revisión matemática interna independiente. Los números de línea remiten a las versiones de la tabla.

**Dictamen.** Verifico la cadena de los seis capítulos indicados, con las precisiones de dominio que siguen. En particular, $G$ es $C^1$ y estrictamente cóncava en $(0,1)$, $v$ es $C^1$ en la recta, y $v'$ y $-G'$ son homeomorfismos inversos entre $I=(-\infty,r_*)$ y $(0,1)$. Se obtiene el módulo de 06.3–8 en los compactos de $I$. Se construye el equilibrio ordinario de gradientes enteros integrables para cada precio realizado. Se comprueba su unicidad a densidad espacial determinista, el acoplamiento por el pasado y el piso de ruido temporal. No uso la vía de exclusión separada de caras ni premisas posteriores. Esta parte no determina $v''$, $\chi$, la escala de fluctuación de la semilla ni la ley del campo.

**Refutación adicional.** La extensión de (Poisson-cx) al primer sitio en la dirección contraria falla en la propia ley de equilibrio para *toda* pendiente realizada, incluso en un intervalo explícito de tiempos positivos. El §1 da el contraejemplo. En 06.182–196 se trabaja con diferencias en esa dirección, pero sólo se aplica el piso de ruido tras regresar a una misma fila. La distinción salva el enlace.

| Clave y archivo | Líneas de prueba | Modificación local del 14-XII-2026 | SHA-256 |
|---|---:|---:|---|
| [01 · N017](../prueba/01_modelo.md) | 5–134 | 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [02 · N018](../prueba/02_apoyo.md) | 3–101 | 18:35:39 | `17a5597754487839154366b695384d7c5163c20d041ed35a1bdf6c6d89bf6914` |
| [03 · N019](../prueba/03_equilibrio.md) | 5–144 | 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [04 · N029](../prueba/04_listas.md) | 5–65 | 18:50:29 | `8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812` |
| [05 · N025](../prueba/05_semilla.md) | 3–62 | 18:47:41 | `97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c` |
| [06 · N030](../prueba/06_velocidad.md) | 3–204 | 18:54:04 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |

La precedencia suficiente es $01\to02\to03\to04$, $01\to05$ y después $06$ con esas dos ramas. En 03 la comparación finita se puede efectuar antes de enviar la profundidad a infinito. En 06 se ejecuta el argumento primero para una esquina hipotética y después para la negación del módulo. En toda la cadena, la ley ordinaria corresponde a un corte determinista con relojes futuros independientes. La uniformidad de probabilidades permite parámetros deterministas móviles. Las afirmaciones simultáneas se indican en cada paso.

## 1. Una obstrucción real al invertir el sentido del orden convexo

**03.74–79, 116–138 y 06.182–196.** En un equilibrio de la clase de 03 sea $j=v(r)>1$. Consideremos el contraste que se obtendría prolongando (Poisson-cx) de $m\ge0$ a $m=-1$ y tomando $s=0$,
$$
 X(t)=h_0(t)-h_{-1}(0),\qquad X=X(0)=-\eta_0(0),\qquad
 \Phi(x)=(x-1)^+ .
$$
Sea $p=\mathbb P(X\ge1)$. El último anillo previo a cero entre las filas $-1,0$ está en la fila cero con probabilidad $1/2$. En tal caso $\eta_0\le-1$, pues sólo un nuevo anillo de esas dos filas podría cambiar el residuo. Luego $p\ge1/2$.

Escribamos $N=N_0(0,t]$ y $J=J_{-1}(t)$. Si $N=0$ la diferencia no cambia. Si $N\ge1$, por la actualización y la monotonía de la altura precedente,
$$
 X+N\le X(t)\le N+\max(X,J)\le N+X^++J .
$$
En el caso $X\ge1$ la ganancia del test está entre $N$ y $N+J$ cuando $N\ge1$. En el caso $X\le0$ queda entre cero y $(N-1)^++J$ si $N\ge1$. Aquí importa que el perfil sea entero. Por unilateralidad $N$ es independiente de $(X,J)$, y $\mathbb E J=jt$. Así
$$
 \begin{aligned}
 pt\le\mathbb E[\Phi(X(t))-\Phi(X)]
 &\le pt+t-1+e^{-t}+jt(1-e^{-t})\\
 &\le pt+(j+1/2)t^2 .
 \end{aligned}
$$
En cambio, si $\Pi_j(t)$ es independiente de $X$, la ganancia esperada de $\Phi(X+\Pi_j(t))$ es al menos $pjt$. Para
$$
                 0<t<\frac{j-1}{2j+1}
$$
el primer extremo superior es estrictamente menor que la ganancia de Poisson. Las dos variables comparadas tienen la misma media. Esto refuta la dominación escalar en la orientación invertida, sin necesidad de descomponer los términos de un intercambio. La misma obstrucción se ve en el generador en cero, de derivadas $p$ y $jp$.

El error sería aplicar (Poisson-cx) directamente a $h_0(t)-h_{-n}(0)$ en 06.182. Allí se usa únicamente la cota de semilla por abajo y la media nula. La sustracción posterior a destino común estima el perfil de entrada. Recién al reconstruir $h_0(t)-h_0(0)$ entra (Ruido), con $m=0$. El argumento válido se desarrolla en el §7.

## 2. Construcción, forma macroscópica y concentración

**01.5–31.** Se cobra en la fila posterior a cada marca en $(a,b]$. Avanzar al primer anillo de la fila siguiente maximiza el alcance hacia delante. Al retroceder desde un destino, usar cada marca encontrada para bajar de fila da la época más tardía posible de llegada a cada fila previa. Cada espera descubre un intervalo aún sin explorar. Al fijar una palabra que también admite permanencias se conserva la independencia exponencial, incluso en esperas sucesivas de una misma fila. De ahí $D_t\sim{\rm Pois}(t)$ y $\mathbb P(M_t\ge l)\le(2t)^l/l!$. Un corte en $4\mathrm e t$ da las cotas de momentos para $t\ge1$, y la serie da la de la media para $t\le1$. Prolongar por permanencia hasta el extremo de una ventana de tiempos enteros y tomar la intersección numerable sobre ventanas y filas asegura dependencia finita simultánea. La composición utiliza $H=-\infty$ en el fallo. En un cruce la marca de reunión pertenece a los trozos iniciales, así que el intercambio de colas conserva la suma.

Las cotas $1+r^+$ y de Lipschitz uno de 01.31 son para $v_t,v$. La variable $W_t$ tiene constante aleatoria $D_t$. Retroceder siempre aporta $(1+r)D_t$ y quedarse aporta $N_0(0,t]$. Concatenando desde la losa superior, la fila terminal de la losa inferior está determinada antes de leer sus relojes. Su premio óptimo tiene la misma ley en cada fila. Esta observación da superaditividad y el minorante por sumas independientes de duración fija. Con $Y=W_t/t-v$, $\mathbb E Y\le0$ y $Y^-\le v$, de modo que la convergencia de $Y^-$ a cero en probabilidad implica $\mathbb E|Y|\to0$. La cota de Lipschitz en media da uniformidad local. Para una entrada de densidad casi segura el error máximo en las primeras $\lfloor2t\rfloor$ filas de origen es $o(t)$ y la probabilidad de salir de ellas decrece exponencialmente. En ese paso basta convergencia en probabilidad.

**01.33–51, 101–109.** La coercividad es uniforme si $c,1-c$ están separados de cero. Los minimizadores de $v_b-cr$ permanecen en un compacto común por comparación con cero. El orden de los apoyos al variar $c$ da $G'_-(c)=-r_-$ y $G'_+(c)=-r_+$. Las derivadas laterales de $v_b$ son las medias de los avances óptimos extremos divididas por $b$ por dominación por $D_b/b$. La mezcla de dos óptimos con avance medio $bw$ tiene premio medio $bG_b(w)$ por igualdad de sus ganancias afines. Tras $\lfloor(1-\delta)t/b\rfloor$ bloques el defecto en avances, para $m/t$ cerca de $w$, está con error exponencial en $[w\delta t/2,(1+w)\delta t/2]$. Ambas puntas quedan estrictamente dentro de $[0,\delta t]$. La losa restante independiente corrige el entero. Los momentos exponenciales y un recubrimiento finito dan la primera parte de (Forma) localmente uniforme.

La alternativa de dos filas en tiempo uno da $v(r)>1$ para cada $r$ finito. Para $r<0$, con $M_t\le Dt$ sólo puede ganar una palabra con a lo sumo $Dt/|r|$ avances. Si cobra al menos $l=\lceil(1+\epsilon)t\rceil$ marcas, sus primeras $l$ decisiones ya cumplen esa restricción. La tasa de crecimiento del número de tales prefijos tiende a cero al crecer $|r|$. La desviación superior de Poisson a ese $l$ tiene tasa estrictamente negativa. Se obtiene $v(-\infty)=1$, que por convexidad y la desigualdad estricta excluye subderivadas nulas en todo precio finito.

**01.53–99.** En la escala $a=(1+|r|)^{-1}$, $\lambda=ar$, las dos partes enviada y retenida de una discrepancia real tienen su mismo signo débil. Al sumar por traslación los cambios de módulo sólo queda la pérdida de cancelación. El acoplamiento de la recta y la recta envejecida $t-s$ usa un futuro común independiente de duración $s$. En particular
$$
 D(t)\le D(t-s)+D(s),\qquad
 tD(t)\le2\int_0^t D(s)\,ds\le4m(t)+4t|\lambda|,\qquad
 m'(t)\le1+D(t).
$$
La media de $X$ es $\lambda$ por traslación y compensación. Las alturas de la recta en un intervalo compacto quedan dominadas en las filas consultadas por las de sus extremos, integrables por (Palabras). Esto justifica la continuidad de las medias a tiempos deterministas y la derivada de $m$. La cota $m(t)\le Ct$ sí controla aquí la derivada gracias a la desigualdad intermedia. El argumento precede al equilibrio.

Para una lista fija el incremento directo del máximo al tocar $i$ está en $[0,f_a(X_i)]$. Promediar da $0\le p_i\le C_0$ y sumar sobre su soporte finito da $\partial_s V_s$. Con $s=b_\theta(t-u)$ la deriva relativa de la exponencial inversa es
$$
 \sum_i(e^{\theta p_i}-1)-\theta b_\theta\partial_s V_s\le0 .
$$
La cuerda de la exponencial es un mayorante aun si $\theta<0$. Al parar tras $k$ marcas activas, desde una sola fila el soporte ha crecido a lo sumo $k$ sitios y los valores finitos están acotados por $ak$. Fatou retira el corte y $|\theta|\,|m(b_\theta t)-m(t)|\le C\theta^2t$ da (Recta). Para $\theta>0$ se sustituye el centro por $atv(r)$ hacia arriba. Esto prueba la segunda parte de (Forma) en compactos.

En la suma de transformadas $S$ cada avance inaccesible pesa cero. Se separan las dos losas después de sumar sobre las alternativas intermedias, por lo que $S(t)^k\ge S(kt)\ge\exp(\theta m(kt))$. Para $n>Dt$ el mayorante de la suma es $(1+M_t)e^{\theta M_t}\mathbf1_{\{M_t>Dt\}}$ por $a+|\lambda|=1$. Con $D$ grande la serie factorial da media $\le e^{-t}$ para $t\ge1$. Luego
$$
 0\le\theta(atv-m(t))\le C\theta^2t+\log(2+Dt).
$$
La elección de 01.89 y la cola centrada bilateral dan (Afín). El prefactor $C(1+t)$ cubre los umbrales hasta el doble del sesgo al reducir la constante del exponente. Es una cota con constantes absolutas en cada precio determinista. La elección aleatoria de un precio en 05 exige una malla adicional.

**01.111–134.** En un recinto finito, al distinguir un punto de la lista de Poisson se cancela el factor $k$ en la densidad, lo que da la inserción. El cociente para intensidad multiplicada por $1+\gamma$ tiene segundo momento $e^{\gamma^2\Lambda}$. Para (BK) en bits monótonos, la sección uno de la ocurrencia disjunta se cubre asignando el último uno a uno de dos certificados. La intersección contiene la sección doble cero. El coeficiente resultante $1-2p$ es no negativo para $p\le1/2$. El producto menos la cota inductiva vale $p^2(a_1-a_0)(b_1-b_0)$. Se itera uniendo los certificados anteriores. En la construcción de adelgazamiento las dos muestras comparten una Poisson de intensidad $\lambda/m$ y pueden desacoplarse con fallo $\le3\Lambda/m$. Esto da convergencia en segunda media de las probabilidades condicionales y permite pasar los productos. También se obtiene la asociación por condicionamiento de bits. Para los ensayos de 02 bastan recintos finitos. La admisibilidad con tiempos libres se comprueba enumerando marcas cobradas y saltos y resolviendo desigualdades lineales en los tiempos restantes. Las demás marcas se pueden cobrar sin modificar los saltos.

## 3. Del apoyo lateral al único precio

**02.3–34.** La identidad $Z_r=W+r\Delta i-v(r)\Delta t$ usa $G(c)=v(r)-cr$. Se trabaja a $c$ fijo. Si la región abierta alcanzable desde el origen fuese finita y no vacía, la cara exterior del grafo de cuadrados tendría un recorrido sin repetir aristas, porque cada arista está en un cuadrado. Puede tocar dos veces un vértice. De $m$ aristas, $m/2$ tienen normal de coordenada positiva y sus vecinos externos han de estar cerrados. Cada vecino explica a lo sumo dos de ellas. El recorrido rodea al origen, así que hay $O(m^2)4^m$ recorridos posibles. El supuesto de cierres conjuntos y la suma de $q^{m/4}$ con ese costo dejan probabilidad positiva de un camino abierto infinito para $q$ pequeño.

El corrimiento transversal de cualquier tubo se aproxima por una traslación entera en su tiempo inicial, aumentando el radio en $\le1$. En cada capa los $m$ tubos por vértice y los de vértices distintos son disjuntos en cada sección temporal por $D>2R+4$, $A=4mD$. El desplazamiento transversal $b$ de un conector hacia un sucesor satisface $0<eb\le4As$ para $s$ grande, incluido el error de pisos. Para el apoyo mayor se usan $b>0$ y $G'_+$, y para el menor $b<0$ y $G'_-$. Tomar $L$ grande antes que $s$ deja direcciones en un compacto interior y pérdida determinista $\le\epsilon s/4$. Se paga otra $\epsilon s/4$ en (Forma), simultáneamente sobre $O_m(s^2)$ parejas. Los conectores usan sólo las filas entre sus extremos y por ello basta un número fijo $B$ de colores. Sus tiempos son disjuntos de los de los cruces. Si se asignan $u$ fallos de cruce y $v$ de conexión, reteniendo el color más numeroso entre los últimos se obtiene $(q/2)^u(q/2)^{B\lceil v/B\rceil}$. La unión sobre las asignaciones da $q^{u+v}$. Un camino abierto infinito produciría un exceso lineal en el número de capas. Con $s,n$ ya fijos, la cota superior afín para cada destino y la unión sobre $O_{s,n}(k+1)$ destinos lo impiden. De aquí (Cruce), también para precios intermedios por linealidad.

**02.38–77.** Para $n\le\delta s$ quedarse basta al tomar $\delta$ pequeño. Hasta $Cs$ basta luego un número fijo de piezas con filas impuestas $\lfloor cu\rfloor$. Por monotonía toda conexión permanece en el tubo y (Forma) paga la pérdida exigida uniformemente en ese rango. En $n=\lceil s^3\rceil$ el costo cuadrático de cambiar la intensidad está acotado porque $\gamma^2(6s+2)n=O_K(1)$. Un testigo escogido antes del cambio gana una Poisson de media $\gamma n$ por permanencias en las marcas añadidas. Cauchy–Schwarz y (Cruce) fuerzan $P_s(n)\to0$. Se justifica así el primer entero de caída sin necesitar monotonía de $P_s$. Hay infinitos récords de $N(2^k)/2^{4k}$ por convergencia a cero.

Para $n=N(s)$ en esos récords, $l_j/N(s_j)<2C2^{-j}$. El último índice de 02.62 cumple $2^{j_*}=O(s^{21/50})$, $s_{j_*}\gtrsim s^{29/50}$ y $s^{9/10}\le l_{j_*}<32s^{9/10}$. El número de intervalos y el de centros son cada uno $O(2^{5j})$, pues $s/d_j=\max(2^j,s/(\zeta l_j))$ y $n\ge s$. En los intervalos cortos las velocidades requeridas distan $\le4\zeta$ de $c$ y el costo se controla por la propia duración. En los largos el centro tiene duración entera positiva menor que $N(s_j)$. Los $M_j$ tubos separados, redondeados en su origen temporal, dan fallos conjuntos $\le(1-q_0)^{M_j}$. Los bordes conectan todas las filas posibles con diferencia de velocidad $\le\zeta$ por la elección de $\lambda_j$. Las uniones por acceso son polinómicas en $s$ con duraciones $\gtrsim s^{29/50}$. Así se prueba (Red) con fallo $O(e^{-J})+o_s(1)$.

Para los extremos elegidos por el camino se prolonga primero hasta tiempos enteros por permanencia y luego hasta la malla fina por conexiones de duración de orden $l_{j_*}$. El costo es $o(s)$. Si un extremo coincide con un anillo se conserva la convención de asignarlo al trozo izquierdo. Escoger la misma transversal redondeada en todos los tiempos permite pasar de una malla a la anterior en a lo sumo 31 pasos, admitiendo cero si ya se está en ella. El costo por lado es $O(s\sum_{j>J}(j+1)2^{-j})+o(s)$. Quedan $O(2^{10J})$ parejas de tiempos. El límite es primero en $s$ con $J$ fijo y luego en $J$. No se usó una tasa de (Cruce).

**02.81–101.** Si $\kappa>0$, el costo medio de una etapa de salida transversal se mejora en $\kappa|\Delta y|\ge4h_0$ en uno de los apoyos. En una salida temporal, cuando el intervalo del medio pierde más de $4h_0$ y la etapa pierde menos de $2h_0$, uno de los bordes supera $h_0$. Toda etapa cabe en su caja porque el desvío es $\le s+1$ y el redondeo del centro añade $\le s+1$. El exceso medio decrece entre marcas y sus saltos positivos son $\le1+|r_0|$. Para $s$ grande cada fragmento cerrado al superar $h_0$ gana $\le2h_0$. El sobrante gana $\le h_0$. Si no hay fragmento en una etapa completa de exceso $>-2h_0$, se usa un certificado de la etapa por el criterio anterior. Con esto se obtienen explícitamente las dos cotas de 02.92–93. Los testigos sólo necesitan sus marcas cobradas en intervalos disjuntos por la izquierda, incluso al repetir una celda.

La celda inicial está fijada y por etapa hay tres movimientos temporales y cinco espaciales posibles. Para $Z_{r_0}>-Mh_0$ se necesitan más de $(M-1)/5$ certificados y se pueden retener $d=\lfloor M/10\rfloor$. Los repartos entre las $M+1$ piezas cuestan $\binom{M+d}{d}\le2^{M+d}$. (BK) da el factor $(2q_0)^d$ aun con repeticiones. La serie desde $M\ge T/(2n)-1$ tiende a cero por $30(4q_0)^{1/10}<1$. El camino a $\lfloor cT\rfloor$ de (Forma) lo contradice porque $M\ge T/(4n)$ para $T\ge4n$. Se obtiene unicidad puntual de $r(c)$ y continuidad por compacidad de los minimizadores. El resto de primer orden de $G$ es ahora localmente uniforme. Todavía podría haber varias velocidades en un mismo precio.

## 4. Equilibrio de gradientes y ruido

**03.5–28.** En $\mathbb Z^{\mathbb Z}$ con la topología producto, el alcance da convergencia casi segura de cada coordenada final ante convergencia de entradas en relojes comunes. Por intersección numerable y convergencia dominada se obtiene el argumento de Feller para funciones continuas acotadas. Para una ley invariante integrable, anclada en cero, el máximo a futuro fijo domina en esperanza sobre la entrada al máximo para la entrada media. De ahí $j'\ge v(m)$ y la cota de costo. Birkhoff espacial da un límite común en ambos sentidos. Como $\sum_n\mathbb P(J_{\pm n}(t)>\epsilon n)<\infty$ para $t$ fijo por traslación e integrabilidad, el telescopado de (Conservación) preserva ese límite. La desintegración por densidad conserva ambas invariancias al ensayar cilindros numerables y tiempos racionales, y luego por continuidad a derecha. El futuro sigue siendo independiente bajo esa desintegración. Si hay igualdad en (Costo), cada densidad debe minimizar y por 02 es $r(c)$.

Para densidad determinista $r$, el límite de la corriente por tiempo en probabilidad de 01 coincide con el límite ergódico temporal de los incrementos unitarios. La convergencia en primera media también se obtiene truncando dichos incrementos estacionarios. En la realización bilateral el desplazamiento temporal y su inverso tienen el mismo campo invariante, de modo que el límite hacia el pasado es el mismo con signo contrario. La monotonía interpola los tiempos. Así $j'=v(r)$ sin asumir ergodicidad.

El promedio temporal del producto evolucionado con relojes comunes es ajustado por sus marginales fijas y sus límites son invariantes por Feller. De $|\delta_i-L_i|=|\delta_i|-|L_i|$ y la actualización del vecino se obtiene (Cancelación). La pérdida esperada nula en equilibrio implica ausencia de cancelaciones reales en cada arista y ventana, por compensación y unión numerable. En un cilindro con signos opuestos en $i<j$ se pueden congelar $i-2,j$ e inyectar desde $l-1$ hasta volver positivas ambas copias en $l$ antes de tocar $l$, para $l=i,\ldots,j-1$. Cada inyección suma al menos uno. Salvo cancelación anterior, la diferencia inicial conserva su signo y llega íntegra o aumentada a la fila opuesta. La palabra prescrita tiene probabilidad positiva. Esto da orden global y el signo lo fija la diferencia de densidades. A igual densidad la media espacial del módulo es nula por el orden, luego Birkhoff da igualdad casi segura de los perfiles.

Para dos copias independientes con futuro común, la discrepancia media es no creciente y sus promedios tienden a cero por la diagonalidad de los límites y la integrabilidad uniforme de las marginales fijas. Para cada indicador $B$ de un valor en una fila, su varianza condicional media dados los relojes de $(-t,0]$ es a lo sumo la mitad de la discrepancia absoluta media, usando dos entradas independientes de ley invariante a $-t$. Por convergencia de martingalas el perfil entero es función del pasado. La consistencia de las ventanas estacionarias da versiones covariantes para las traslaciones enteras de filas y en cada lista finita de cortes. Para precios realizados $r<s$ el acoplamiento ordenado satisface
$$
 \mathbb E|\eta_i^s-\eta_i^r|=s-r .
$$
Esto controla en primera media cualquier lista finita de coordenadas. Nada aquí exige un conjunto excepcional común para todos los precios reales.

**03.32–69.** En el tándem, a profundidad fija $k$ las últimas marcas dan el minorante en tiempo gamma independiente de la entrada. Para edad en $[l,l+1)$ se usa el desfase anterior a tiempo $t-l$ y los conteos de medias $l+1,jl$. La deriva $-(j-1)l$ permite separar la tolerancia mediante una unión de tres desviaciones de costo $C_k e^{-d_k(l+z)}$ para umbral $z\ge0$. Con umbral $-(j-1)l/2$ la serie sigue siendo sumable. Se alcanza así el supremo y se construye el proceso desde tiempos enteros, prolongándolo por las marcas. Los desfases son causales y estacionarios aunque la altura absoluta se haya anclado más tarde. Su media constante da $\mathbb E J_k(t)=jt$ y por compensación $\mathbb E f(\eta_k)=j$. Las constantes a profundidad fija no se llevan al límite.

En la opción que sale de cero a edad $u\in[m-1,m)$ se prolonga hacia el pasado en la fila cero con un reloj auxiliar de tasa uno. La entrada original de tasa $j$ queda fuera del ambiente afín. Su contribución se acota por $h_0(1-m)$. Para $z<r$, (Recta) con el parámetro reajustado por $1+|z|$ da coeficiente de $m$ igual a $\theta(v(z)-j)+O_{j,z}(\theta^2)$ en el exponente de 03.57–58. Es negativo para $\theta>0$ pequeño por 01.109. La suma es uniforme en la fila final $n$. Jensen y luego $z\uparrow r$ dan el límite superior $-r$ de la altura media dividida por $n$.

Al muestrear una fila uniforme en $1,\ldots,n$ el costo medio es $j+c\mathbb E h_n(0)/n$. En cada desplazamiento fijo vale el mismo límite superior $G(c)$ ampliando el sumatorio no negativo y añadiendo, si hace falta, un número fijo de ceros de gradiente. La coercividad da ajuste coordenada por coordenada y en el producto, eligiendo errores sumables para cajas finitas por coordenada. Se obtiene invariancia espacial por promedio. Para la temporal se trunca el alcance a $R$ en una ventana fija, se deja crecer $n$ para que desaparezca la fracción de filas cercanas al borde y luego $R$. El estado inicial del tándem es independiente de los relojes posteriores. Fatou y (Costo) dan igualdad en todo límite y fuerzan la convergencia de las medias de costos también en las filas desplazadas. Por truncación se obtiene integrabilidad uniforme de los gradientes locales. Hay un único límite $\mu_r$ por el primer apartado. La densidad real, incluso irracional, es una media espacial de gradientes enteros.

Para una lista finita de alturas relativas basta iniciar en el tiempo más antiguo y truncar el cono hasta el último. Las corrientes positivas tienen medias $jt$ iguales en las filas interiores y en el límite. La convergencia en ley y de medias implica integrabilidad uniforme. Éste es el control para pasar tests Lipschitz. En la recta, un intervalo que empiece antes de todas las lecturas demuestra que los incrementos de $i-1$ son independientes de todo el reloj de $i$, incluso en tiempos anteriores al tramo ensayado. La opción de permanecer desde $-T$ en $i$ desaparece por $j>1$ y la ley bilateral de la corriente. Se recupera (Tándem) en cada fila, sin independencia entre saltos de la entrada.

**03.74–129.** Para las inserciones se elige un ancla común anterior a la ventana. Si se reanclara por separado en cero, una inserción en la entrada a tiempo negativo perdería una unidad de respuesta. La contracción en norma supremo acota cada coordenada de la respuesta por el salto simple de la fila, o por uno en la entrada. El potencial por capas usa $\phi$ creciente y acotada, que puede cambiar de signo. Al cruzar el tiempo cero se quita $A_G$ y cada argumento de $\phi$ sólo aumenta. La envolvente $1+(h_{i-1}(1)-h_i(-1))^+$ permite pasar la esperanza.

Dentro de un intervalo sin lecturas, al mover una inserción sólo cuentan las marcas vecinas. Para $l=i+1$, insertar en $l$ al cruzar una real de $i$ cambia $li$ a $il$. La contribución de insertar en $i$ tiene sentido opuesto. Mecke da el mismo factor $\lambda_i\lambda_l$ tras quitar la marca real, también en $i=0$. Las dos respuestas juntas se acotan por la suma de los dos saltos originales comparando la segunda actualización con un perfil trasladado. Esto da integrabilidad en el tándem finito. En el orden $li$ no se usan ambas marcas en un camino, por lo que $H=h^i\vee h^l$. El orden $il$ habilita además transmitir la nueva altura de $i$ a $l$. Para $u>0$ sólo está activa $F$ y el intercambio telescopa a cero.

Para $u<0$ se tiene $d_a\le D=(1+b_i'-b_l')^+$, con igualdad siempre que $U_a>0$ porque entonces $H_a=b_l'+P_l^a$. Así las capas $w>D$ reproducen $U$, y las demás recorren $d$ desde $H$. Si $U_F=0$ se recorren sólo las $d_F$ capas pertinentes. Resulta (Resto-X). Cuando $d_F>0$ y $X_G>0$, cruzar los caminos de $l$ a $F$ y de $i$ a $G_0$ es lícito porque en cero el primero ya está en una fila $\le p\le q$. El intercambio da
$$
 P_l^F+P_i^G\le P_i^F+P_l^G,\qquad
 d_F\le(R_F-L_F)^+\le(R_G-L_G)^+=d_G.
$$
Se hicieron finitas las cuatro conexiones por el mismo cruce. Si $d_G\ge d_F$, los niveles de $G_0$ del recorrido separado son menores o iguales que los del conjunto en 03.123–126. Si $d_F>d_G$, $X_G=0$ y los niveles son iguales. Restar el nivel de $G_0$ da el signo favorable para $\phi$.

Para $\phi=1$ la masa total de respuestas de $F$ pesa $j$ en todo tiempo, por intercambio nulo y su valor en $t$. Los caminos de los dos destinos salen de la entrada a épocas finitas casi seguramente. Por ello una inserción allí suficientemente antigua aporta uno en ambos destinos. Por dominación por uno, la entrada de tasa $j$ agota toda la masa en media. El resto se anula para $\phi$ acotada. Con $p,q$ fijos se obtiene $K(-\infty)=j\mathbb E\phi(Q(t))$ y luego (Generador).

**03.133–144.** El semigrupo de Poisson independiente satisface $\partial_u\Phi_u=-j\Delta\Phi_u$ con la misma cota de Lipschitz. La compensación en $p$ y (Generador) dan monotonía de la esperanza. Al promediar $p$ con $q=p+m$, $m\ge0$ fijo, la integrabilidad uniforme ya probada permite tomar el límite en las dos variables escalares. El orden convexo de igual media da la cota de módulo centrado para $s=m=0$. Como verificación separada, si $P\sim{\rm Pois}(\lambda)$,
$$
 \mathbb E|P-\lambda|=2\lambda\,\mathbb P(P=\lfloor\lambda\rfloor)
 \sim\sqrt{2\lambda/\pi}
$$
por desplazamiento de un índice y Stirling. Para la contradicción de 06 basta incluso $\mathbb E|P-\lambda|\ge\lambda^{3/2}/\sqrt{\lambda+3\lambda^2}\ge\sqrt\lambda/2$ si $\lambda\ge1$, por Hölder y los momentos centrados segundo y cuarto. Con $\lambda=jt$ el piso es uniforme y no requiere momentos segundos del equilibrio.

## 5. De la lista inversa al control de una punta

**04.5–35.** Basta que $z$ sea un precio realizado y acotado. De la ley ordinaria $\mathbb E|\eta_0|=2(v(z)-1)-z$, uniforme incluso sin controlar la distancia al borde de las direcciones que realizan $z$. El máximo sobre una lista fija sin reanclar crece en media $j_z s$ porque se separa la altura de cero y las diferencias son estacionarias. Cada cambio directo en su soporte se acota por el flujo de la fila y tiene media $p_i$ por la regla adjunta. Luego $\sum p_i=j_z$. En la filtración inversa esto da la martingala, con tasa de corchete $\sum p_i^2\le j_z^2$. Localizar por marcas activas y usar la cota de segundo momento permite retirar el corte. La cuerda de $e^{\theta u}-1-\theta u$ da la deriva exponencial para ambos signos. Para el techo sólo se usa $\theta\ge0$, pues a lista inversa fija Jensen en la entrada da $V_z(A_s)\ge W_s(z)$ desde una fila.

**04.39–50.** Dados los relojes, $M_b$ es la esperanza sobre una entrada fresca $\xi$ de
$$
 \max_i((A_b)_i+\xi_i)-\max_i(A_i+\xi_{i-m})-bj_z+zm .
$$
En efecto la segunda media es $V_z(A)+zm$. El índice $x$ del segundo máximo se elige antes de observar los relojes. La conexión de $x-m$ a $x$ da la cota deseada sobre acceso. En el fallo se usa la vertical y el costo adicional se acota por $O(b)+|\xi_x-\xi_{x-m}|$. La probabilidad de fallo dada la entrada es $\le Ce^{-db}$, y el módulo elegido se domina por la suma sobre el soporte, de media $O(b^5)$. Jensen en la parte negativa y el centrado dan $\mathbb E|M_b|\le CB_1$. El reemplazo por la ley de una sola fila en el gradiente seleccionado carecería de justificación.

**04.55–65.** Sea $\zeta$ la salida del recinto. Antes de $\zeta$ hay $O(T^2)<b^4$ entradas para $T$ grande. El borde izquierdo avanza con esperas exponenciales y el costo de salir antes de $3T$ es $\le Ce^{-dT^2}$. Para paradas $\rho\le\gamma\le\rho+b$ se usa, en $\{\rho<\zeta\}$, el incremento sin detener hasta $\rho+b$. Por muestreo opcional y Jensen se controla el módulo del incremento hasta $\gamma\wedge\zeta$ condicionalmente en $\rho$ por la media del módulo del primero. El futuro de longitud $b$ parte de una lista ya observada y admite la estimación anterior con una entrada auxiliar independiente. En $\{\rho\ge\zeta\}$ el incremento detenido vale cero.

Se reinicia al alcanzar distancia $2CB_1$ en un tramo. Cada éxito tiene probabilidad condicional $\le1/2$ y el exceso de llegada es $\le j_z$ porque los saltos son acotados y la deriva es continua. Esto da cola geométrica del módulo máximo desde el comienzo del tramo en unidades de $B_1$. El incremento final centrado tiene transformada condicional $\le\exp(C_1\theta^2 B_1^2)$ para $|\theta|B_1$ pequeño por Taylor. La maximal para ambas exponenciales de la martingala detenida y el producto de $n$ cotas terminales dan $Ce^{-dx}$ a parámetro $d_1/(B_1\sqrt n)$. Para $x<T^2$ se añade el costo de salida y para $x\ge T^2$ se usa directamente la deriva exponencial global a parámetro fijo.

Para una punta inicial fija la reflexión exige **dos** posibles destinos. La sucesión de filas cobradas empieza en $i$ o $i+1$, tiene incrementos cero o uno y termina en $y$. Al invertirla y cambiar signos se cobra desde $-y$ hasta $-i$ o $-i-1$. El término de precio cambia a lo sumo en $|z|$. Otras permanencias sólo ayudan. Si el último cobro pasa a un extremo abierto, se amplía la duración en una cantidad que tiende a cero. En el límite determinista del horizonte no hay anillo casi seguramente. En ambos sentidos los valores laterales son aproximables desde tiempos densos por la finitud de los anillos relevantes. Esto permite los cortes de 06.124–130, sin atribuir independencia a los tiempos elegidos por el camino.

## 6. La semilla prescrita sin conocer curvatura

**05.3–29.** Para $t>0$, $\mathcal G(t,x)$ es finita exactamente en $0\le x\le t$ por $1+r^+\le v(r)\le v(0)+r^+$. La compactificación $\lambda=r/(1+|r|)$ convierte el máximo reescalado en el máximo de $(1-|\lambda|)A(q)+\lambda q$ y da constante de Lipschitz $\le2M_\tau$. Por esperanza y límite, la versión de $v$ tiene constante absoluta. En cada nivel no terminal $\tau=t/3\gtrsim C_0^2 L^2$. Las cotas de (Palabras) y (Afín) en una red de $O(T^2)$ puntos de paso $\le T^{-2}$, incluyendo puntos a esa distancia de ambos bordes, permiten absorber la unión sobre niveles y destinos. Primero se fija $K_0$ grande y luego $C_0$ suficientemente grande frente a $K_0$. La tolerancia de la red se toma con margen para interpolar. El evento resultante es simultáneo en todos los precios, con fallo $O(e^{-u})$. En el último nivel,
$$
 (200/3)C_0^2 L^2<t\le100 C_0^2 L^2 .
$$
Si el lado derecho de (Erosión) es finito, $n/t\in[1/20,19/20]$ y se pierde como mínimo $C_0\delta_t\ge t/10$ respecto de $\mathcal G(t,n)$ por $J(r)\ge1$. (Forma) y la unión sobre todos los pares en la ventana dan el inicio simultáneo.

**05.34–62.** Con $\Delta=C_0(\delta_t-\delta_h)$, las cotas $A\le B\le2A$ y $\Delta\ge(1+2B/A)e$ siguen de $C_0\ge20K_0$ y del umbral temporal. De la finitud en (Erosión),
$$
 \min(x,1-x)\ge\frac{\Delta+e}{2(A+B)}\ge e/A,\qquad
 e/2\le q_*\le\tau-e/2 .
$$
La cota inferior a precios grandes positivos implica $D_\tau\ge\tau-e/2$ porque $v(r)/r\to1$ y $J(r)/r\to1/2$. El mínimo de $W(r)-rq_*$ se alcanza incluso en el borde, al ser la envolvente de finitas rectas con pendientes extremas que rodean cero. Los desplazamientos activos rodean $q_*$. Si $q$ es el más próximo de los dos extremos activos, $y=q_*+(A/B)(q_*-q)$ queda entre ambos. Para todo desplazamiento viable $k$, la cota superior **en toda la recta** da $H(k)\le\mathcal G(A,k+e/2)$. Interpolando los premios activos en la función cóncava se obtiene $\mathcal G(A,y+e/2)\ge W(r)-ry$. Por tanto $n-q-C_0\delta_h/2\in[0,B]$ por 05.49, y el corte es una fila permitida de la misma ventana.

En la concatenación se usa
$$
 q+(B/A)y=n-C_0\delta_h/2-(B/A)e/2 .
$$
Sustituir $W(r)\ge\tau v(r)-eJ(r)$ produce la pérdida $[C_0\delta_h+(1+2B/A)e]J(r)\le C_0\delta_t J(r)$. Se ha aplicado la inducción una sola vez, sin condicionar la ley del precio elegido. Sobre un compacto interior el error de erosión es $O_K(L\sqrt T)$ por la regularidad local de una función cóncava finita. La ganancia superior se controla a tiempo total usando un apoyo determinista. Tomar $u=d z^2/T-\log(\mathrm e+T)$ y usar la cota trivial para $u<0$ da (Puntual). El máximo es sobre $0\le i\le j\le\lceil T\rceil$. En el crudo se restringe $z\le T$ porque el fallo de acceso produce error infinito. Para $H^+$ se extiende hasta $CT$ por la cota en $T$ y luego por (Palabras), lo cual da las normas de orden finito.

## 7. Esquinas, anchos pequeños y recuperación de la velocidad

**06.3–45.** El grafo cerrado de las subderivadas y 01.109 fuerzan $r(0+)=-\infty$. Si $r_*$ es finito, uno es subderivada en ese punto y $v$ es afín de pendiente uno a su derecha. Todo precio de $I$ está realizado por continuidad de $r(c)$. Una subderivada uno dentro de $I$ impediría realizar precios mayores allí. Cualquier esquina, aun en $r_*$, contiene una velocidad interior. En el caso de una esquina fija se usa sólo su par de derivadas laterales y el ancho $w>0$ constante. En el otro caso, después de excluir todas las esquinas, la derivada de $v$ es continua. La negación del módulo con $d\downarrow0$, $C\uparrow\infty$ exige separaciones $2e^{-H}\to0$ y ancho inicial de velocidades $\ge e^{-o(\sqrt H)}$. Hay al menos $\sqrt H/3$ expansiones de radio por $e^{\sqrt H}$ antes de $e^{-H/2}$. El crecimiento total de los logaritmos de anchos es $o(\sqrt H)$, luego se puede elegir un incremento $o(1)$. La monotonía acota cada expansión lateral por $o(w)$. Integrar la derivada da la última línea de (Ventana). Para la anterior, un minimizador queda a distancia $\le\sigma$ y $v(z)-zx$ es $1$-Lipschitz para $x\in[0,1]$.

Usando $B=\sqrt H$ en la notación de 06, el error de (Puntual) con piso y la pérdida determinista $\le\sigma t$ dan
$$
 F(t)\le C\sqrt{\log(\mathrm e+t)}+\sigma\sqrt t,\qquad
 w_0=\frac{w^2}{1+B}\le D(T)\le CB,\qquad
 \frac{\sigma T}{U}\le\frac{e^{-B/4}}{w_0}=o(1).
$$
Aquí $\log T\asymp H$ y $\log(1/w_0)=o(B)$, así que cada potencia positiva de $T$ domina tanto $1/w$ como $1/D(T)$. Se usa la misma deducción con $w$ fijo y con $w$ tendiendo a cero.

**06.48–90.** La desigualdad del descuento para una pieza de duración $s\in[1,T]$ y razón en $K$ es
$$
 \|(js-rm-H^+)^+\|_4\le U(s/T)^{1/2-\nu}.
$$
En el abanico los errores de velocidad son a lo sumo $5w/64$, $3w/64$ y $w/64$ en el primer tramo, los interiores y el último. El paso de malla sigue creciendo hasta la escala fina porque $l\ge T^{1/2}$. Cada hijo admite un número acotado de padres. Sobre $O(2^k)$ aristas en un nivel se pierde el factor $2^{k/4}$, absorbido por $2^{-k(1/2-\nu)}$. Al final $O(l^{1/4})$ con acceso queda absorbido por $D(T)T^\nu l^{1/2-\nu}$. Para garantizar acceso simultáneo basta una unión sobre $O(l)$ pares de duración $\gtrsim l^{1/4}$. La construcción con llegada fija usa de nuevo premios dirigidos hacia delante.

Tomando $A$ fijo antes que $H$,
$$
 \frac{\theta}{e^B\sigma}\le \frac{A D(T)}{w}e^{-B/4}=o(1),
 \qquad \tau=T/A\ge T^{2/3}
$$
eventualmente. A $m$ próximo a $c_0\tau$, cambiar el precio en el déficit añade a lo sumo $2U+|\theta|$, y el original tiene primera norma $\le U A^{-1/2+\nu}$. Así 04 admite $B_1=CU$ con constante independiente de $A$. Hasta duración $2T$ se pagan $2A$ tramos. Cada subventana de radio $w\tau/100$ se une a una punta fija en una losa adicional independiente con pérdida $\le CU$ y probabilidad $\ge1/2$. El recargo por el desvío de empalme es $\le|\theta|(w\tau/100+1)$. Sólo se requiere el éxito para cada subventana por separado. La unión sobre $O(A)$ subventanas y la integración de la cola dan (Caja-relativa).

Si $b=1$ y $z=r+\theta$ queda fuera de los precios realizados, entonces $v(z)=j+\theta$. El exceso adicional se acota por $\theta\sup_{s\le T}(D_s-s)$ en cada fila, con $D_s$ el proceso de alcance de Poisson en la orientación requerida. La maximal exponencial al umbral $xwT/\sqrt A$ da para $x\ge1$ un exponente de al menos $d xT\min(w^2/A,w/\sqrt A)$. Absorbe el número $O(1+T)$ de filas a $A,w$ fijos y $T$ grande. La ley $\mu_z$ en ese precio exterior nunca se postula.

**06.94–104.** (Tira-relativa) se aplica en una losa temporal determinista de longitud $L$, con extremos espaciales libres. Se puede trasladar el tiempo de la losa de forma determinista. Permitir la búsqueda sobre toda la recta temporal en un mismo ambiente arruinaría la cota. En efecto, para radio mayor que dos, un camino puede mantenerse cerca de la línea siguiendo un conjunto finito de intervalos abiertos de salto prescritos y tener arbitrariamente muchas marcas de permanencia al principio con probabilidad positiva. Hay infinitas traslaciones temporales disjuntas con la misma fase espacial por traslación entera. Ese supremo ampliado sería infinito casi seguramente. La aplicación de 06.148–156 mantiene fija la losa.

Para el máximo libre centrado a destino fijo y duración $(1+\alpha)L$ la media es $\le0$. Se imponen dos mitades de duración $\le T$ con desplazamientos próximos a $c_0$ por la duración. En los fallos de acceso se acude a la vertical. El descuento da norma segunda $\le CU$ para la parte negativa, uniformemente en $\alpha$. Si la probabilidad de superar $\epsilon U/2$ es $p$, se tiene $p\epsilon/2\le C\sqrt{1-p}$ y por tanto $1-p\ge d_\epsilon>0$ antes de elegir $\alpha$. Se toma $\alpha$ pequeño para que el abanico de prolongación falle en el presupuesto $\epsilon U/2$ con probabilidad $\le d_\epsilon/2$. Con $\eta$ pequeño fijo y después $H$ grande caben $M=\lfloor c\alpha/\eta\rfloor$ tiras con traslaciones enteras separadas más de $4\eta wL$. Sus relojes son independientes. Si $p_*$ es la probabilidad de éxito de una, $(1-p_*)^M\ge d_\epsilon/2$ por unión con el fallo del abanico común. Luego $p_*\to0$ en los límites requeridos. (Caja-relativa) a parámetro $2\lambda$ da integrabilidad uniforme para el momento a $\lambda$.

**06.109–141.** Para el camino largo se fija primero $H$. Si $e=1$ se apunta a $e'=1-\sigma$ en el interior de la cara hipotética. En $e=a$ el redondeo inferior puede sacar la dirección de $[a,b]$, pero la continuidad de $j-rx-G(x)$ cerca de la dirección fija $e'$ permite pagar a lo sumo $\sigma/2$ adicional. Se usa (Forma) con tolerancia $\sigma/2$ cuando $N\to\infty$. No se pide uniformidad de ese paso al acercarse a velocidad uno.

En la clase $q$ los centros redondeados tienen variación entera $\le(q+1)N$, con a lo sumo $2^N\binom{(q+2)N}{N}$ listas. Al cortar por el desvío máximo en cada losa, los dos trozos se aproximan por cortes compatibles incluso en el límite izquierdo de una marca. Para los desvíos $d_i$,
$$
 \sum_i(\xi d_i)^+=\tfrac12\left(\sum_i|d_i|+\xi\sum_i d_i\right)
             \ge\tfrac12\left(\sum_k B_k-1-\sigma NL\right).
$$
En los trozos favorecidos se usa
$$
 Z_r=Z_z-\xi\theta d_i+
    [v(z)-j-\xi\theta e]\Delta t .
$$
Éste es el signo del descuento de (Corte-extremo). Los cuatro máximos por losa cubren las dos puntas de tiempo fijo y los dos precios. Se calculan **sólo en esa losa**. Los abanicos auxiliares demostraron una cota marginal y no se retienen como parte de cada máximo. Para lista determinista Hölder da el momento a parámetro $d'/4$ en cada losa y la independencia entre losas permite multiplicar.

Si $\sum B_k\ge\mu wNL$ y el camino cumple el premio buscado, la suma de máximos es $\ge(\beta/4)AUN\max(\mu,q-1)$. Los errores al dividir por $AUN$ se controlan mediante $\sigma T/U=o(1)$, $\sigma/w=o(1)$, el resto de (Ventana) y el redondeo. La entropía de listas se paga con $\sqrt A\max(\mu,q-1)$ en el exponente. Se fija $A$ grande según $\mu,\beta$, luego $H$ grande y finalmente $N\to\infty$ para sumar las potencias de la serie de 06.138–140.

**06.146–156.** En la segunda lista, con tolerancia $l=\eta wL$, tras cada cambio la posición difiere del centro en $\le l/2$. El siguiente cambio requiere variación $>l/2$ y mueve el centro a lo sumo esa variación más $l$. La variación entera total, incluyendo el centro del último destino, es $\le3\mu N/\eta$. El conjunto excepcional $E$ por $B_k>l$ tiene tamaño $\le\mu N/\eta$. El costo logarítmico por losa de contar listas y conjuntos es $O((\mu/\eta)\log(\mathrm e\eta/\mu))+o_N(1)$ cuando $\mu/\eta$ es pequeño.

Si una tira de radio $\delta w L$ fallara con probabilidad $p>0$ en una subsucesión, cada tira reducida de una lista fija tendría fallo de probabilidad $\ge p$ por inclusión tras traslación entera, usando $(\delta-2\eta)wL>1$. Los fallos suman $\ge pN/2$ salvo costo $e^{-d_pN}$. Fuera de $E$ los excesos positivos se mayoran por los de las tiras reducidas y en $E$ por la caja de destino alrededor del centro **siguiente**. Ambos mayorantes se eligen para lista y $E$ deterministas. Basta independencia entre losas. No se separa en producto el fallo y el exceso de una misma losa.

Se fijan $\lambda$ por los momentos, $\eta$ por el doble límite y $\mu/\eta$ por el costo de las excepciones y la entropía. Luego se eligen $A,H$ para (Variación-relativa) y se envía $N$ a infinito. El logaritmo del momento total se acota por $\lambda\epsilon pN/16$, de donde el exceso positivo total es $\le\epsilon pNU/8$ salvo costo $e^{-\lambda\epsilon pN/16}$. La entropía se ha tomado menor que ambas tasas. Quedan al menos $pN/4$ fallos no excepcionales, incompatibles con $Z_r\ge-2\sigma NL$ por $\sigma T=o(U)$. Este argumento da uniformidad de la probabilidad en la tira prescrita, sin exigir éxito simultáneo en todas las tiras.

**06.161–177.** La menor de las duraciones $L_a,L_b$ es $\ge(1/4-2\alpha)t\ge t/8$. La fila central redondeada proporciona una punta fija en cada conector, junto con origen y destino. Para $\delta=\alpha/200$ el desvío exigido es $\le\delta wt+1\le w\alpha t/100$. Por (Abanico) la pérdida conjunta de los conectores tiene cuarta norma $\le C\alpha^{1/2-\nu} U$ sobre acceso. Fijado un umbral positivo $u$, tomar $2\epsilon<u/2$ para las tiras y luego $\alpha\downarrow0$ deja un límite superior de probabilidad $\le C u^{-4}\alpha^{2-4\nu}$ para el exceso de pérdida sobre $uU$, uniformemente en los parámetros deterministas indicados.

Para obtener norma cuarta en $t=T$ se fijan $k$ piezas con avances enteros casi iguales y tiempos proporcionales $t_i=T m_i/m$. Con ello $m_i/t_i=m/T$ exactamente, incluso junto a un extremo de $K$. Las pérdidas normalizadas son independientes por losas y sus normas cuartas se acotan por $(t_i/T)^{1/2-\nu}$. La convergencia en probabilidad da convergencia de los momentos de órdenes uno a tres a cero. Al elevar la suma a la cuarta potencia, se anulan entonces los términos mixtos. Los puros suman a lo sumo $k^{-1+4\nu}+o(1)$. La composición con $H$ se hace sólo con acceso. En el fallo se paga $O((T/U)^4 C_k e^{-d_kT})$ por usar $H^+$ en la pérdida total. Primero $H\to\infty$ y después $k\to\infty$ prueban $F(T)=o(D(T))$.

Si $F(t)>2w_0$ en la subventana, un casi máximo del descuento cumple $(T/t)^\nu F(T)\ge D(t)/2>w_0$. Por la cota previa de $F$, $\log(t/T)\le\nu^{-1}\log(CB/w_0)=o(B)$. El margen $B/8$ en las fronteras logarítmicas mantiene a $T$ en (Tiempos). Como $(T/t)^\nu D(T)\le D(t)$, incluido el piso, se violaría la reducción. Queda $F(t)\le2w_0$ en toda la subventana.

**06.182–204.** En el equilibrio ordinario $\mathbb E h_{-m}(0)-\mathbb E h_0(0)=rm$ con el ancla en cero. Por ello $Y_m$ es centrada. Su parte negativa está dominada en acceso por la pérdida de semilla y, fuera, por un mayorante de la entrada de media $O(t)$ independiente del fallo, usando la vertical. De aquí $\mathbb E|Y_m|\le Cw_0\sqrt t$ para $m/t\in K$. La identidad decisiva es
$$
 Y_m(t_1)-Y_{m+n}(t_1)
   =h_{-m-n}(0)-h_{-m}(0)-rn
   \ \stackrel{\rm ley}=\ h_0(0)-h_n(0)-rn .
$$
Se usan las dos variables en el mismo ambiente y al mismo destino. Con $n=\lfloor c_0t_0\rfloor$, $t_1=4n/w$ se tiene $n/t_1=w/4$ exactamente y $\log(t_1/t_0)=o(B)$. Los tres desplazamientos de 06.187 quedan en $K$ para $H$ grande, con ambos tiempos en la subventana. Restituyendo la diferencia inicial en $Y_n(t_0)$ resulta
$$
 \frac{\mathbb E|J_0(t_0)-jt_0|}{\sqrt{t_0}}
 \le C\frac{w_0}{\sqrt w}
 =C\frac{w^{3/2}}{1+B}\longrightarrow0 .
$$
Es imposible por el piso de 03 en la misma fila. El factor $1/(1+B)$ cubre también un ancho fijo. Primero queda excluida toda esquina de $v$ y se obtiene $C^1$ por convexidad. La unicidad del precio dada la dirección y la de la velocidad dado el precio en $I$ dan las inversas estrictas. Después se excluye el fallo del módulo. La continuidad de las inversas transporta la compacidad local en ambas variables. Ninguna de estas conclusiones supone (CU).

## 8. Contraste y referencias

La única referencia de investigación que interviene explícitamente en estos capítulos es [Janjigian, Rassoul-Agha y Seppäläinen, versión 1 del 24-XI-2026](https://arxiv.org/pdf/2611.33433v1). Consulté la fuente primaria en la proposición 4.4, p. 18, el lema 5.2, p. 24, el argumento de récords, p. 26, la construcción de mallas del §6 y las etapas y certificados de §§7.3–7.4. La referencia de 02.7 atribuye correctamente el esquema. El resultado para pesos de vértices independientes no se importa a OSBD. Aquí el cambio de intensidad da el aumento por permanencias y el acceso reemplaza los conectores de la retícula. Los usos de inserción, asociación y (BK) se deducen en 01. El resto de herramientas generales son las habituales de probabilidad y análisis, incluidas Birkhoff para funciones integrables bajo traslaciones, convergencia de martingalas y muestreo opcional en tiempos acotados.

Después de la reconstrucción contrasté [forma_inicio, §§4–5](forma_inicio.md), [recta, §§01–03 y 05](recta.md) y [comun](comun.md), además de las objeciones O20–O26. Las versiones de las tres lecturas, también del 14-XII-2026, son las siguientes.

| Lectura | Hora local | SHA-256 |
|---|---:|---|
| forma_inicio | 18:37:20 | `6c8f5d75b54850f63bbf2fc473d89f03afb6a6e362e6681a00da8c53ca509585` |
| recta | 18:51:55 | `86f363b18a89c2c3f69462815f5dfd6c6b5db33bc01f937196543745a2009233` |
| comun | 18:57:42 | `e25ef6f25cfe027f330fda6ca9b161575d3ff7703d8dfe63cc98615bc14786bb` |

La objeción O23 se puede reforzar con el §1. La falla al invertir las filas llega hasta el propio orden convexo de las distribuciones, además de afectar el signo del intercambio local. Para la edición conviene indicar en 06.94 que se fija el intervalo temporal, y recordar en 06.182 que sólo se emplea (Ruido) con $m=0$ después de aislar la corriente. En el grafo basta llegar a M14 por M01–M13 y sus antecedentes de 01–03. La arista de F32 a M15 pertenece a una rama adicional y no entra en esta verificación.
