# Revisión independiente de [205] · Geodésicas hacia un destino fijo

**14 de diciembre de 2026. Dictamen favorable.** Revisé [205, §§1–2](205_geodesicas_hacia_un_destino_fijo.md), versión con SHA-256 `4a5f5b9ebbb68a7b891df9625b9d900b3fff93f5b1619c901d24c5c3828ea1eb`. No encontré una brecha matemática. Tomo de [204, §§3–4](204_ventanas_del_paisaje_y_ausencia_de_brazos.md), en revisión separada, la ausencia de centros de tres brazos en un tiempo determinista. Sólo se usa para excluir una tercera geodésica. Las propiedades de las dos versiones extremas, sus saltos y su variación admiten la prueba de [205] sin esa entrada.

## 1. Orden y cuantificadores

Se fijan los tiempos $s<t$ y la posición final $y$, todos deterministas. Se puede trabajar en un mismo evento de probabilidad uno con las propiedades siguientes.

* Continuidad, composición, existencia y controles de [183, §2](183_curvas_de_accion_casi_maxima_en_el_paisaje.md) para todas las puntas y aditividad de [188, §2](188_cubrimiento_por_coeficientes_de_las_curvas.md).
* Unicidad para cada origen racional a tiempo $s$ hasta $(y,t)$, simultánea por numerabilidad y [183, §3].
* Para una sucesión determinista $0<h_j<t-s$ que baja a cero, en cada sección $s+h_j$ y para los orígenes racionales en cada $[-m,m]$, $m$ entero positivo, finitud del número de posiciones. Basta [195, (2)](195_confluencia_hasta_un_tiempo_fijo.md) con una subdivisión finita de paso $\le h_j^{2/3}$ y el paso a listas numerables de esa nota.

Las geodésicas racionales están ordenadas. En efecto, si una geodésica al mismo destino toca la de un racional, se le puede dar a esta última el sufijo de la primera sin cambiar su acción. Ambas restricciones son máximas desde el punto común. Por unicidad para el racional el sufijo debe coincidir. Por continuidad, una geodésica de origen racional no puede cruzarse con otra al mismo destino, aun si falta unicidad para el origen de esta última.

Para cada tiempo, los límites racionales laterales en $x$ son el supremo de las posiciones para racionales menores y el ínfimo para racionales mayores. Las cotas (4) y (6) de [183] dan compacidad relativa en norma uniforme al restringir los orígenes a un compacto. Todo límite subsucesional lateral tiene los valores puntuales indicados, de modo que hay convergencia uniforme. Las igualdades en cada partición se conservan por continuidad del paisaje. Las curvas límite son geodésicas y encierran punto a punto a cualquier otra desde $x$.

Si $x_n>x$ tiende a $x$, se encierran ambas versiones en $x_n$ entre valores de racionales $q_n\in(x,x_n)$ y $r_n>x_n$ que tienden a $x$. Ambos extremos convergen uniformemente a $\Gamma_x^+$. Por la izquierda se obtiene $\Gamma_x^-$. Estas construcciones son por realización para todos los $x$ y se pueden hacer medibles usando aproximaciones diádicas estrictas por cada lado. Para cada $x$ determinista la coincidencia de las dos versiones usa [183, §3] en esa pareja. La afirmación simultánea en todos los $x$ es el encierro y, con el paso siguiente, la clasificación (1).

## 2. Terceros caminos

Para cualquier $x$ real se elige $m$ con $|x|<m$. En $s+h_j$ la posición de cada una de las dos versiones es límite de posiciones de geodésicas racionales de ese compacto. Como el conjunto de esas posiciones es finito, se obtiene **igualdad exacta** con una de ellas. Así el sufijo desde $s+h_j$ es el de una geodésica racional por el intercambio anterior. El racional puede cambiar con el signo, $x$, $j$ y la realización. Se usa siempre el evento de unicidad ya impuesto para toda la lista.

Si otra geodésica toca una de las versiones en $u>s$, se elige $h_j<u-s$ y se aplica el intercambio con el racional que realiza ese sufijo. Esto impide toda separación posterior. En la frase de §1 sobre «cualquier geodésica» se sobreentiende **con el mismo destino $(y,t)$**. Conviene mantener explícita esa condición si se cita el paso aisladamente.

Supongamos que una tercera geodésica difiere de las dos versiones. Si tocara alguna de ellas en tiempos arbitrariamente próximos a $s$ por encima de $s$, una misma versión aparecería en una subsucesión de contactos tendiente a $s$. La coincidencia de los sufijos forzaría igualdad en todo $(s,t]$ y por continuidad también en $s$. En consecuencia hay $\tau>0$ tal que en todo $(s,s+\tau]$ la tercera es estrictamente intermedia. Esto también separa entre sí a las dos extremas.

Hay entonces una estrella de tres brazos en el sentido exacto de [204, §3]. Se toma $B$ entero grande para contener el centro, tener $1/B\le\tau$ y contener las tres posiciones en $s+1/B$, posible por continuidad. En el uso de [204] importa que la ausencia de tales centros sea simultánea en la recta de tiempo $s$. Ya [204, (3)] con $k=3$, déficit cero y $O_B(d^{-2})$ rectángulos da probabilidad $\le C_B d\log^{C_B}(2/d)$ en esa recta a $B$ fijo. Se lleva $d$ a cero y se agota en $B$. Esto excluye la tercera geodésica incluso con $x$ elegido después de observar el paisaje.

## 3. Saltos y variación total

En cada sección sea $g_j(x)=\Gamma_x^+(s+h_j)$, con salto
$$
       \Delta_j(x)=g_j(x)-g_j(x-)
                   =\Gamma_x^+(s+h_j)-\Gamma_x^-(s+h_j)\ge0.
$$
La imagen de $g_j$ en un compacto es finita por el mismo argumento de realización racional usando un compacto algo mayor. Por monotonía y continuidad a derecha $g_j$ es escalonada allí. Si $J(x)>0$, en algún tiempo interior las versiones difieren. No pueden haberse tocado después de $s$ antes de ese instante, por lo que $\Delta_j(x)>0$ para todo $j$ suficientemente grande. Recíprocamente todo salto de una sección da $J(x)>0$. Así $D$ es una unión numerable de conjuntos localmente finitos.

Para $a<b$ arbitrarios, en la misma realización,
$$
    \sum_{x\in D\cap(a,b]}\Delta_j(x)
            =g_j(b)-g_j(a)\longrightarrow b-a .
$$
El convenio $(a,b]$ corresponde a la versión continua a derecha. Para cada $x$ de esa lista, $\Delta_j(x)\to0$ por continuidad en el tiempo en la posición inicial común $x$. La dominación por $J(x)$ obligaría al límite cero si $\sum_{x\in D\cap(a,b]}J(x)$ fuera finita. Se trata de convergencia dominada para la medida de conteo en una realización fija, sin intercambiar una esperanza con una lista aleatoria. Esto da divergencia en cualquier intervalo de longitud positiva y densidad de $D$.

Para un número finito de puntos de salto interiores, se incluyen en una partición cada uno y un punto inmediatamente anterior, respetando el orden, y se pasa al límite por la izquierda. Así $V_1$ domina la suma de sus $J(x)$. Basta tomar conjuntos finitos en un subintervalo interior para deducir $V_1=\infty$, independientemente de las convenciones en las dos puntas.

## 4. Variación de orden mayor que uno

Para $I=[a,b]$ determinista se aproxima cada punto interior de una partición finita por racionales desde la derecha, conservando el orden y las puntas. La continuidad a derecha en norma uniforme conserva el valor de la suma en el límite. Esto identifica $V_p(I)$ con un supremo numerable medible. En la lista de racionales interiores y las puntas se tiene unicidad simultánea. Para los pasos diádicos usados se pueden agregar todas las puntas de subdivisión, también deterministas, en el mismo evento.

Para $0<r\le1$ se usan $m=\lceil4(b-a)/r\rceil$ trozos. Cada punto de división puede ser interior de a lo sumo un incremento de la partición. Los restantes quedan en trozos cerrados y en cada uno forman una familia de interiores disjuntos. Al extender el último trozo hasta longitud $r/4$ se conserva $b$ en la lista de prueba. Por [196, (4)](196_separacion_maxima_de_geodesicas.md) y la desigualdad triangular, para $q\ge1$,
$$
          \|N(r)\|_{L^q}\le m-1+C_q m\le C_{q,I}/r .
$$
Se usa el conteo simultáneo de [196] dentro de cada trozo, que admite la selección de la partición con el paisaje.

Cada incremento está acotado en norma por $Z=\|\Gamma_b^+-\Gamma_a^+\|$ gracias al orden puntual. Sus momentos son finitos por [183, (2), (4)]. Clasificando las normas en $(1,\infty)$ y $(2^{-j-1},2^{-j}]$, $j\ge0$, Cauchy y Minkowski dan
$$
 \|V_p(I)\|_{L^q}
    \le \|Z\|_{L^{2pq}}^p\|N(1)\|_{L^{2q}}
               +2 C_{q,I}\sum_{j\ge0}2^{-(p-1)j}<\infty
                    \qquad(p>1).
$$
Esto prueba todos los órdenes finitos de momentos, sin requerir independencia. Para la simultaneidad se toman $[-m,m]$ y $p_n=1+1/n$. Si $p>p_n$ y $I\subset[-m,m]$ es un intervalo compacto, se extienden sus particiones por los extremos de $[-m,m]$ y se usa
$$
     V_p(I)\le \max(1,Z_m)^{p-p_n} V_{p_n}([-m,m]),
     \qquad Z_m=\|\Gamma_m^+-\Gamma_{-m}^+\|.
$$
La intersección numerable en $m,n$ es suficiente.

En $\Gamma^-$ se aproximan las particiones por la izquierda y se recuperan los saltos por la derecha. Para un origen común y destino variable se usan las secciones $t-h_j$, la coincidencia de prefijos y las versiones inversas de [195], [196] y [204]. En ambas orientaciones los tiempos y la punta común se fijan de antemano.
