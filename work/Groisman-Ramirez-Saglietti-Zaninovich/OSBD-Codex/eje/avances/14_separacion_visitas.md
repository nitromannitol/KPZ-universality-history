# Separación de un óptimo de visitas y precio del corte sin tope de escala

**13 de diciembre de 2026.** En [10, §2.2] la separación se usaba sólo en tramos de altura hasta $\ell^{9/4-\zeta}$ porque el déficit bruto de las visitas podía superar la fluctuación del libre. Aquí se preservan nueve cruces a la vez. Se usan [08, §§2–4], [07, (B3)] y la versión para puntajes canónicos de [02, §2, (TRm)]. No se requiere [12] ni [13] para el lema geométrico.

## 1. Hipótesis de precisión

En la ventana polinómica de [08] escribimos $q_h=h/\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $K$ para polilogaritmos y $\Lambda$ como en esa nota. Las filas son de Poisson independientes de tasa uno. Los tiempos se completan con ambos límites laterales. Las pendientes temporales pertenecen a compactos de $(0,\infty)$ después de dividir por $\ell$, permitiendo ampliaciones por factores fijos. Una propiedad simultánea tiene fallo $O_A(\ell^{-A})$ para todo $A>0$ ajustando constantes.

Sea $H_*$ un tope de alturas polinómico. Suponemos que para $\ell\le h\le H_*$, todas las cajas comparables de altura $h$ y todo intervalo $I$ en ellas, vale simultáneamente
$$
 |D_I-|I|v_*(\lambda)|\le K B_h,\qquad
 0\le v_*(\lambda)\le C/\ell,                                  \tag{H}
$$
con $B_h$ determinista, comparable en alturas comparables y tal que para cierto $\chi>0$
$$
 1+q_h(h^{-1/3}+\ell^{-3/2})\le C B_h,\qquad B_h/s_h\le\ell^{-\chi}.
                                                                    \tag{B}
$$
En lo que sigue se puede reducir $\chi$. Se pide el módulo
$$
 \ell|v_*(\lambda)-v_*(\lambda')|\le
 C_\alpha\ell^\alpha (|\lambda-\lambda'|/\ell+\omega),\qquad
 q_h\omega\le C B_h                                               \tag{V}
$$
para cualquier $\alpha>0$. Las pérdidas de potencia de (H) se pueden incluir **en** $B_h$. En alturas hasta $4\ell$ se usa además $D_I\le C_\alpha\ell^\alpha$ en las cajas comparables, simultáneamente. Es consecuencia directa de [06, §2] y [08, (5)] porque $1+h/\ell\le5$. Esto cubre la caja de altura hasta $2h+2$ entre anclas a escala $h<\ell$ y sus dos lados al imponer el cruce, sin exigir que $B_\ell$ sea pequeño. Los argumentos de separación sólo usan (H) para cajas de altura a lo sumo la de la franja estudiada. La altura de una caja madre en la que se lee una canónica libre puede ser mayor.

En una franja de $h$ filas sea $\pi$ la restricción de la canónica de una caja madre de pendiente comparable y $\gamma$ un camino óptimo para las visitas de un intervalo entre sus propios tiempos extremos. Esto incluye las restricciones de cualquier óptimo para las visitas de un intervalo mayor, por sustitución. No se pide pendiente comparable a $\gamma$. Denotamos por $t_j,t'_j$ sus tiempos al cruzar las fronteras de filas de la franja, incluyendo entrada y salida. En una franja $[a+1,b]$ las fronteras se numeran $a,\ldots,b$. El cruce de $\pi$ es el último, incluida la convención lateral. Para $\gamma$ basta cualquier elección admisible.

**Proposición de separación.** Para cada $\eta>0$ suficientemente pequeño según $\chi$, simultáneamente en todas las franjas con $\ell^{19/10}\le h\le H_*$, si las dos cadenas son disjuntas en marcas en la franja, entonces
$$
 \#\{j:\ |t_j-t'_j|\ge \ell^{-\eta} w_h\}\ \ge\ h\ell^{-\eta}.       \tag{1}
$$
Se puede usar cualquier $\eta>0$ mayor debilitando las dos conclusiones. La pérdida de potencia puede ser arbitrariamente pequeña para $\chi$ fijo.

## 2. Dos ensayos en franjas deterministas

### Dos cadenas disjuntas con ambos extremos localizados

Sea $l$ de orden al menos $\ell^{3/2}$ y $d=\ell^{-\eta}$, $0<\eta<1/10$. En una franja determinista de altura $\asymp l$, fijemos intervalos de entrada y de salida de anchos $\le K d w_l$. La pendiente entre los centros es comparable con $\ell$. La probabilidad de dos cadenas libres, cada una óptima entre sus propios extremos en esos intervalos y disjuntas en marcas, es
$$
 \le K' d^{3/2}+O_A(\ell^{-A}).                                   \tag{2}
$$
Es la versión con pérdida polilogarítmica de [08, (3)]. Para precisar la extensión desde $d$ logarítmico, se usa la comparación cuadrangular para dos cadenas de [07, §2] y el máximo desde un origen común a dos salidas $u\le v$, igual a $X_1(u)+X_1(v)-\min_{[u,v]}(X_1-X_2)$ con longitudes sin escalera. Las dos conexiones originales se pueden ordenar preservando el peso salvo $O(1)$ en las marcas extremas, por la misma construcción de dos tablas separadas de [07, §2]. Las variaciones centradas de los dos libres individuales y del máximo doble, al pasar al par de centros comunes, son $\le K(1+\sqrt d\,s_l)$ por [07, (MC3)] para los anclajes de esa comparación. Aquí se usa la pendiente de los centros y el argumento para mover también la entrada por inversión de tiempo y filas. No es necesario el refinamiento en $\log\Lambda$ de [08, §3]. Así, por Greene, en el par común la brecha estricta es $\le K\sqrt d\,s_l$, ya que $d w_l$ crece como potencia. Se usa la repulsión cúbica de [07, §3]. Las cotas interiores de regularidad sólo ocasionan la excepción arbitraria. No se necesita ninguna versión de (B3) con parámetro de potencia.

### Una sustitución entre marcas interiores

En una caja determinista de altura $\asymp l$ sean $j$ un corte y $J$ una franja de filas que lo contiene, con márgenes $\ge c l$ desde $J$ hasta ambos bordes. Para la canónica de la caja pedimos dos marcas suyas en $J$ a lados opuestos de $j$, entre las que se pueda sustituir el camino conservando ambas marcas, con pérdida $\le b$, cruzando $j$ a distancia $\ge c' d w_l$ del cruce canónico. La condición sólo lee las marcas de la canónica en $J$ y esos relojes, pues la segunda ancla garantiza que la marca que fija el último cruce está dentro. El candidato se prolonga con la canónica, dando una rival de déficit $\le b$ en toda la caja. Si $b+1\le s_l\ell^{-\chi/2}$ y $\eta<\chi/4$, la probabilidad de la condición, aun para **algún** par de extremos en celdas deterministas de ancho $\le K w_l$ y pendiente comparable entre los centros, es
$$
 \le K\,\frac{b+1}{s_l\sqrt d}+O_A(\ell^{-A}).                     \tag{3}
$$
En efecto a extremos fijos se aplica [08, (4)] con $h'\asymp d^{3/2}l$, $w_{h'}\asymp d w_l$. El cociente requerido decrece como potencia y $h'$ es de altura de potencia. En los recortes que conservan un margen $cl/2$ sigue valiendo la misma estimación. Se aplica [02, §2, (TRm)] al indicador, como en [08, (6)] con [07, (B3)], cubriendo primero las celdas por las de ancho $w_l$. En esa recursión se subdivide con el parámetro **logarítmico** de [07], independientemente de $d$ en el puntaje. Esto termina (3).

## 3. Grupos de ocho tramos

Fijemos una franja madre de $h>\ell^2$ filas y $N=\lceil\Lambda\rceil$. Se divide en $N$ grupos equilibrados de filas. Cada grupo se divide en 19 hijos equilibrados de tamaños comparables con $l=h/(19N)$. Se escogen las fronteras interiores de los hijos pares $2,4,\ldots,18$, una por hijo, obteniendo nueve cortes $j_1<\cdots<j_9$. Se reserva la primera y la última franja hija como márgenes. Las ocho franjas consecutivas entre los cortes tienen alturas $\asymp l$.

Se fija además una referencia lineal de tiempos $a+j\lambda_0$, con índice $j$ desde el inicio de la franja madre. El tiempo $a$ es entero y $\lambda_0$ está en una malla de paso $\ell^{-P-3}$, con $P$ que domina el grado de las alturas. Se permiten en los cruces de $\pi$ y en ambos bordes del grupo ventanas deterministas de radio $K w_h$ alrededor de esta referencia. Para las referencias obtenidas redondeando la entrada de $\pi$ a la franja y la pendiente de su caja madre, se cumple esto en todas las posiciones usadas por [08, (2)] en los prefijos desde la entrada, pues tienen al menos $c l$ filas o son la entrada misma. La potencia logarítmica de las ventanas se fija antes de las uniones.

Supongamos por un momento que, para los nueve cortes elegidos, se tiene
$$
 c_2 d w_l\le |t_{j_i}-t'_{j_i}| < d w_h,\qquad i=1,\ldots,9          \tag{4}
$$
para una constante $c_2>0$ pequeña fija. Reemplacemos en $\gamma$ las ocho franjas entre esos cruces por libres entre los mismos tiempos, sin modificar los cruces. Sea $\Gamma$ el camino que resulta en $[j_1+1,j_9]$. Tiene déficit frente al libre de esa caja de a lo sumo
$$
 b=s_l\ell^{-\chi/2}/2 .                                          \tag{5}
$$
En efecto tanto el tramo completo de $\gamma$ como sus ocho partes tienen pendientes relativas a la pendiente de la madre de $\pi$ iguales a $1+O_{\log}(l^{-1/3})$. Esto se sigue de (4) y de [08, (2)] para las duraciones de $\pi$, pues $w_h/w_l=O(\Lambda^{2/3})$. En el tramo completo el déficit de $\gamma$ es $D_I$ para el intervalo de visitas correspondiente. Se gana por liberación al menos la suma de los ocho $D_{I_i}$, con las exigencias particionadas por filas. Por (H), (V), (B) el déficit restante es $\le K C_\alpha\ell^\alpha B_{\lceil l\rceil}$, que da (5) tomando $\alpha<\chi/4$. No se han exigido visitas en los tramos liberados.

Para cada referencia y cada elección **determinista** de los nueve cortes construimos un evento necesario en el grupo. No se incluye la condición de regularidad ni (H) dentro del evento.

* Si al menos dos de los ocho tramos de $\Gamma$ tienen una marca en común con $\pi$ en su respectiva franja, se toman dos de esas marcas en tramos distintos. Entre ellas hay al menos un corte de (4). Insertar en $\pi$ el trozo de $\Gamma$ entre las marcas tiene pérdida $\le b$, porque insertar el trozo de $\pi$ en $\Gamma$ no puede mejorar su peso en más que su déficit (5). Se conservan las dos marcas, sus lados y el cruce de $\Gamma$ en el corte intermedio. Los cruces de $\pi$ en ambos bordes del grupo están en las ventanas deterministas de la referencia. Así se exige el evento de (3) en la caja del grupo, con $J$ entre el primer y el último corte y uno de los siete interiores como corte del test. Se permite una unión polilogarítmica para las ventanas porque $w_h=O(\Lambda^{2/3}w_l)$. El costo es $\le K\ell^{-\chi/2}d^{-1/2}$ más la excepción arbitraria.
* De lo contrario al menos siete tramos entre los ocho admiten un par de geodésicas disjuntas en marcas, dado por $\Gamma$ y $\pi$. En cada uno de los nueve cortes se cubre la ventana de referencia con $\le K/d$ celdas de ancho $d w_h$ y se elige la de $\pi$. Ampliada en esa misma anchura a cada lado contiene también el cruce de $\Gamma$. Las parejas de celdas tienen pendiente comparable pues $w_h=o(l\ell)$. Para elecciones deterministas las siete exigencias de (2) usan filas disjuntas y son independientes. Se toma la unión en las elecciones de celdas y de los siete tramos. El precio es
$$
 K d^{-9}(K d^{3/2})^7+O_A(\ell^{-A})
     \le K' d^{3/2}+O_A(\ell^{-A}).                              \tag{6}
$$
Las excepciones de (2) se ajustan antes de la unión. No se exige que el mismo par de tiempos sea elegido en los dos tramos contiguos.

La unión de estas dos condiciones es un ensayo que lee sólo los relojes del grupo. Para los nueve cortes fijos su probabilidad es $\le\ell^{-c_3}$ con $c_3>0$ según $\eta,\chi$. En particular no se usó la disjunción original de $\pi,\gamma$ para afirmar la disjunción de los tramos de $\Gamma$.
## 4. Inducción en la proporción de cruces

Sea $d=\ell^{-\eta}$ con $\eta<\min(1/10,\chi/4)$ y sea $p_j=\Lambda^{-16}1000^{-j}$. Para alturas en $[\ell^{19/10},\ell^2 N^j]$ exigimos al menos $p_j h$ cruces con diferencia $\ge d w_h$. El mayor índice que hace falta es $O_P(\log\ell/\log\Lambda)$, de modo que $p_j\ge\ell^{-o(1)}$ uniformemente.

**Inicio.** Si en la banda de alturas $[\ell^{19/10},\ell^2]$ falla la conclusión para $p_0$, hay dos cortes con diferencia $<d w_h$, uno en cada cuarto extremo y a distancia $\asymp h$ del borde más cercano. Por ejemplo se usan los octavos segundos desde cada lado. La caja de $\gamma$ entre ellos tiene pendiente comparable por [08, (2)] para $\pi$ y las dos diferencias. Allí el déficit de $\gamma$ contra su propio libre es $\le C q_h+K B_h$ por (H), menor que $s_h$ con margen de potencia por $q_h/s_h\le C\ell^{-1/6}$ y (B). Se usa [08, §3] dentro de la mitad media de esta subcaja, donde $\gamma,\pi$ son disjuntas en marcas. Hay un corte con separación $\ge c w_h/\Lambda^3$. A distancia entre $h/(2\Lambda^{12})$ y $h/\Lambda^{12}$ hacia la derecha de ese corte, la diferencia cambia en $o(w_h/\Lambda^3)$. En efecto las dos duraciones difieren de la longitud en filas por su pendiente respectiva en a lo sumo $O(\sqrt\Lambda w_h/\Lambda^8)$ por [08, (2)], y las pendientes de las dos cajas difieren relativamente en $O(\sqrt\Lambda\,h^{-1/3})$ por los dos cortes iniciales y la misma cota. El margen de potencia permite aplicar (2) también en estos tamaños. Todo ese conjunto de cortes supera $d w_h$, contradicción.

**Paso.** Para $h>\ell^2$ los 19 hijos de cada grupo de §3 tienen altura entre $\ell^{19/10}$ y $\ell^2 N^{j-1}$ cuando $h\le\ell^2 N^j$. Por restricción, si $\pi,\gamma$ son disjuntas en la madre lo son en cada hijo y se conserva la optimalidad requerida. En cada hijo par hay por la hipótesis al menos $p_{j-1}$ veces su altura de cortes con diferencia $\ge c_2 d w_l$, eligiendo $c_2$ por la comparabilidad de tamaños. Se pueden perder dos cortes extremos. Si en la madre hay menos de $p_j h$ con diferencia $\ge d w_h$, en por lo menos la mitad de los $N$ grupos cada uno de los nueve hijos pares conserva una fracción $\ge p_{j-1}/4$ de cortes interiores con (4). En efecto cada grupo que falla consume al menos $p_{j-1} l/3$ de los cortes grandes para $\ell$ suficientemente grande, y $h=19 N l$. La fracción $1/1000$ en el paso de $p_{j-1}$ a $p_j$ alcanza.

En cada grupo, con referencia fija, promediamos el indicador del ensayo de §3 sobre el producto uniforme de las nueve elecciones de cortes interiores. Es una función en $[0,1]$ de los relojes del grupo, con esperanza $\le\ell^{-c_3}$. En la mitad de grupos indicados su valor debe ser al menos $(p_{j-1}/4)^9$, pues **todas** las elecciones de cortes que cumplen (4) obligan al ensayo. Por Markov cada éxito con ese umbral cuesta $\le\ell^{-c_3/2}$. Hay independencia entre los grupos antes de mirar cualquier condición global. La probabilidad de al menos la mitad de éxitos es a lo sumo
$$
 2^N\ell^{-c_3N/4}.
$$
Se suman los índices de altura, franjas, tiempos de referencia y pendientes redondeadas, en número polinómico. Se descartan además los fallos simultáneos de (H) y de regularidad. Fuera de todo ese evento de probabilidad menor que cualquier potencia la inducción se verifica para todas las franjas y todos los caminos propuestos. Como $p_j\ge\ell^{-\eta}$ finalmente, queda (1).

## 5. Consecuencia para un incremento

Sea una caja raíz determinista de pendiente comparable. En sus filas se fija un padre de altura $H\le H_*$, $H\ge\ell^\beta$ con $\beta>0$ fija, y una división con ambos hijos de altura $\ge c H$ para una constante fija $c>0$. Se toman los tiempos canónicos de la raíz en los tres extremos. En estas cajas se imponen las visitas de un intervalo arbitrario de la raíz, tomando su intersección con la caja correspondiente. Sea $X$ la suma de los dos déficits hijos menos el del padre, no negativa, como en [10, (3)], con la misma convención de cero en inviabilidad. Cuando $H<\ell^{1+c_4}$ para una constante pequeña fija $c_4>0$, suponemos que todas las filas del padre tienen probabilidad de omisión $\le K/\ell$. Esto vale por [08, §5] cuando tienen márgenes de proporción fija de la raíz, que es el uso en (G) de [12]. Para $H\ge\ell^{1+c_4}$ no se requiere hipótesis de margen, pues las filas a distancia $\le\ell+2$ del corte ya tienen la misma cota por [01, §5].

Bajo (H), (B) y (V), para cada $\epsilon>0$ y $0<\zeta<\min(\beta/4,1/20)$, se tiene
$$
 \mathbb E\sup_I X\ \le\ C_\epsilon\ell^\epsilon
 \left[\ell^{-1+\zeta}
      +\frac{q_{\min(H,\ell)}}{s_{\min(H,\ell)}}
      +\sum_{\ell\lesssim h\le H}^{\rm diádico}\frac{B_h^2}{s_h}
 \right] .                                                        \tag{7}
$$
La segunda cantidad se puede omitir para $H\ge\ell$ si se incluye $h\asymp\ell$ en la suma. En (7) $h$ empieza en $H$ y se divide por dos. En los tamaños comparables con $\ell$ se usa $B_\ell$ o su análogo a la altura disponible, y se pueden separar las escalas $h<\ell$ con la cota de tamaño pequeño. Si el tope es menor que $\ell$ basta la parte de tamaños pequeños.

**Prueba.** Se usa la menor escala con dos anclas de [10, §§2.1–2.2], deteniendo en $[\ell^\zeta,2\ell^\zeta)$. Para las divisiones con $c<1/3$ se reemplaza $h/8$ en la distancia mínima de ambas anclas por $c' h$, $0<c'<\min(c/2,1/8)$. Fuera del mínimo, en algún lado quedó sin marcas comunes todo el tramo de distancias entre $0.6 c'h$ y $0.9 c'h$ al corte, por el fracaso en $h/2$. Este tramo es interior a las anclas, con márgenes $\gtrsim h$. Para las anclas ficticias se conservan las filas de borde, como en [10]. Los intervalos de alturas comparables con $\ell$ que queden justo debajo del mínimo de (H) pueden utilizar la cota pequeña hasta $\ell$ y $B$ a altura comparable cuando estuvieran encima.

Entre las anclas la rival es óptima para las visitas de un intervalo y la canónica es libre. La cota (5) de [10] para el incremento vale en la forma $C_\alpha\ell^\alpha B_h$ para $h\ge\ell$ por (H), (V), (B) y las pendientes canónicas, con cambios de constantes. Se admite $C_\alpha\ell^\alpha$ para $h$ pequeño. Para el precio al liberar en un cruce $j$ del tramo vacío escribimos $b$ para el déficit central antes de liberar, $b'$ para el que queda preservando el cruce, $\Delta$ para el máximo cambio relativo de pendiente de ambas partes respecto de la caja central. En los tamaños grandes $b\le C q_h+K B_h$ por (H) y [08, (2)] da primero comparabilidad, puesto que $h^{-1/3}\sqrt{\Lambda+b/s_h}=o(1)$. Al reoptimizar las dos partes se gana por lo menos la suma de los dos déficits de visitas. Luego por (H), (V), (B) y [08, (2)] aplicado de nuevo al cruce conservado,
$$
 b'\le C_\alpha K\ell^\alpha (B_h+q_h\Delta),\qquad
 \Delta\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)} .
$$
Se absorbe la raíz por $2uv\le u^2+v^2$, usando $q_h^2/(\sqrt\ell\,h)=q_h\ell^{-3/2}\le C B_h$. Resulta $b'\le C_\alpha'\ell^{3\alpha}B_h$. Esto sustituye la segunda localización de [10, §2.2] cuando la potencia excede uno. Se prolonga con $\pi$ en la raíz como allí.

Para $h$ suficientemente grande, por ejemplo $h\ge\ell^{39/20}$, (1) en el tramo sin marcas comunes proporciona $\gtrsim h\ell^{-\eta}$ cortes separados por $\gtrsim w_h\ell^{-\eta}$. Se usó (1) para los caminos **antes** de liberar. En cada uno, al liberarlos se conserva la separación y el déficit de la rival es $\le C_\alpha'\ell^{3\alpha} B_h$ en la raíz. En los $O(h)$ cortes deterministas posibles se usa [08, (4)] con escala comparable con $h\ell^{-3\eta/2}$. Se eligen $\eta,\alpha$ arbitrariamente pequeños según $\chi,\epsilon$. El costo en probabilidad por corte es $\le K C_\alpha\ell^{3\alpha+\eta/2}B_h/s_h$. Se divide por la multiplicidad necesaria y se multiplica por la cota del incremento, dando la contribución de (7). La necesidad de esos testigos vale para toda elección del intervalo y del óptimo, sin unión adicional.

Para $\ell\le h<\ell^{39/20}$ el déficit bruto dividido por $s_h$ decrece como potencia pues $q_h/s_h\le\ell^{-1/5}$. Se usa directamente [08, §3] en el tramo vacío con su malla y [08, (4)] como en [10], ahora a escala comparable con $h$. Se obtiene la misma contribución. Para $h<\ell$ se requiere además una omisión de $\pi$ a distancia $\le h+2$ del corte. Se usa [08, (4)] con costo la cuenta de esas omisiones a cada lado del corte separado, restringidas al padre, con media $\le K q_h$ por los márgenes o la hipótesis explícita para los padres pequeños. Como en [10, §2.2] se obtiene $C_\alpha K\ell^{2\alpha} q_h/s_h$, sumable por crecimiento de $h^{2/3}$ hasta $\min(\ell,H)$. En la última escala $h\asymp\ell^\zeta$ basta la omisión cerca del corte y el tope pequeño, dando $C_\alpha K\ell^\alpha\ell^{-1+\zeta}$. Las excepciones en el incremento se pagan por momentos polinómicos de las marcas.
Esta prueba sólo requiere la versión para padres interiores en los tamaños pequeños. No se usa una estimación de omisión de orden $1/\ell$ en la primera o última fila física. En los tamaños comparables con $\ell$ el argumento de la malla se aplica con el mayor de los topes para las subcajas, usando $B_h\gtrsim1$ y las pérdidas $\ell^\alpha$ cuando corresponda. Así queda (7).

## 6. Alcance

El supuesto importante de (1) es la precisión $B_h\ll s_h$ con margen de potencia, para las visitas de intervalos entre los tiempos efectivos de las restricciones. En la aplicación inicial se dispone de [06, (3)] y [10, (1)] hasta $\ell^3$, con $B_h$ igual a $\ell^\delta(1+\sqrt{q_h}+q_h\ell^{-5/6})$ para $\delta$ pequeño. En las posteriores se busca $B_h$ del orden de $1+\sqrt{q_h}+q_h h^{-1/3}$ con pérdidas pequeñas. Entonces (B) valdría hasta toda altura $\ell^Y$ con $Y<9/2$. El lema de separación no prueba por sí solo esa estimación. (7) se aplica a una raíz **determinista**, aun si el padre está entre sus tiempos canónicos. El paso a sumas o a extremos móviles necesita argumentos adicionales.
