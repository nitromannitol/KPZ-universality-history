# Ramas y localización uniforme del contacto

**14 de diciembre de 2026. Objetivo B.** En las unidades de [307] controlamos el número de posiciones ocupadas por elecciones extremas. Obtenemos el orden bilateral de la probabilidad de no coalescencia en equilibrio y localizamos el punto de [306]. Las escalas están dadas por los incrementos de velocidad de [285], sin el equivalente absoluto pendiente.

## 1. Costo de un paso entre ventanas pequeñas

Con $s$ suficientemente grande, para intervalos deterministas $I,J$ de filas de longitud $\le\delta R_s$ en los dos cortes de una losa de duración $s$, existen $\lambda,\delta,\kappa>0$ absolutos tales que
$$
       \mathbb E\exp\left(\lambda
               \max_{i\in I,k\in J}\mathcal H_s(i,k)/B_s\right)
                               \le e^{-\kappa}.                    \tag{1}
$$
La cota vale para todo desplazamiento entre los intervalos, con $M$ suficientemente grande y exponencial del vacío igual a cero.

Se adapta `../avances/auditoria_kpz/prueba/33_ramas.md`, líneas 3–79, bfcd774af48f5702, leída el 14 de diciembre. La segunda lectura `lecturas/ramas.md`, 2fac34955b80b47e, verifica la versión 023e6156988263b0, y `lecturas/palabra.md` de [306] coteja las líneas 46–50 y 66–79 de la nueva. En §4 se adapta el final de 34 de la tabla de [306]. No se usa una intensidad de orígenes de un régimen de precios físicos compactos.

Si la distancia transversal entre centros dividida por $R_s$ es $D$ y $\delta\le1$, [307, (2)] da una cota $C e^{-d D}$ para la esperanza a un parámetro $\lambda_0>0$ pequeño por integración de la cola, pues $\mathcal D/R_s\ge D-1$. Para $D>D_0$ con $D_0$ fijo grande ya sirve, y la cota menor que uno se conserva reduciendo el parámetro por Jensen con el ajuste correspondiente en el exponente.

En el caso acotado y con intervalos no vacíos trasladamos un sitio de $I$ a cero y fijamos $y\in J$. Sea $V$ el máximo con piso dividido por $B_s$. Tiene segunda norma acotada por [287] y la parte positiva tiene momento exponencial uniforme por [307, (2)], pues en el fallo de acceso el puntaje con piso es negativo en esta ventana. Tomamos una entrada independiente de equilibrio y los valores corregidos $X_i$ en el inicio, $Y_k$ al final, en unidades de [282], anclados en cero inicialmente, sin dividir por $B_s$. Así $X_i=(h_i(0)-h_0(0))/M+pi$ y $Y_k=(h_k(M^2s)-h_0(0))/M+pk-Mjs$. Se tiene $\mathbb E Y_y=0$ y $\|Y_y\|_2\le C B_s$ por [286, (3)]. En acceso total,
$$
 V B_s\le Y_y+O,\qquad
 O=\sup_{i\in I}|X_i|+\sup_{k\in J}|Y_k-Y_y|,\qquad
              \mathbb E O\le C\sqrt\delta B_s ,
$$
por los incrementos de [279] en cada corte. Al tratar intervalos de diámetro menor que uno se toma la oscilación nula en un solo sitio.

Para $a=\lfloor R_s\rfloor$, con probabilidad al menos $1/2$ todas las parejas de $(I\cup\{a\})\times J$ son accesibles y sus premios tienen módulo $\le K B_s$ con $K$ fijo uniforme para $D\le D_0,\delta\le1$, por [287]. Independientemente $\Pr\{X_a>(2K+1)B_s\}\ge p_K>0$ para $M,s$ grandes por la aproximación browniana de [279, (2)] con $j\ge1$ y $a/B_s^2\to1$. En la intersección $Y_y\ge(K+1)B_s$ usando la opción desde $a$, de modo que se puede restar $B_s$ en la cota superior de $VB_s$. El fallo de acceso cuesta $C e^{-dM^2s}$ en la media normalizada por las segundas normas. Esto da
$$
                    \mathbb E V\le -p_K/2+C\sqrt\delta+C e^{-d M^2s}.
$$
Con $\delta$ pequeño y los umbrales grandes la media es uniformemente negativa. Por $e^x\le1+x+x^2e^{x^+}/2$ se obtiene (1) a $\lambda$ suficientemente chico, y retirar el piso sólo reduce la esperanza.

## 2. Cobros disjuntos y posiciones ocupadas

Consideremos caminos ordenados en una losa completa de duración $T$, todos en el tubo $|i-u|\le D R_T$ y cada uno con $Z\ge-A B_T$, sin cobros comunes entre dos de ellos. Se permite trasladar el tubo por una cantidad determinista común. La probabilidad de existencia de $k$ tales caminos, si $s=T/m$ está en el rango de (1) con $m$ entero, es a lo sumo
$$
 \binom{k+N_m}{N_m}^{m+1}
    \exp\{k(\lambda A B_T/B_s-\kappa m)\},
              \qquad N_m=\lceil C(1+D m^{2\Theta})\rceil .          \tag{2}
$$
Se cubre el tubo en los $m+1$ cortes por $N_m$ intervalos de longitud $\le\delta R_s$ usando [307, (1)]. En cada corte los índices de los $k$ caminos son no decrecientes, dando el límite binomial. A un itinerario fijo de un camino se asocia el suceso de que la suma de los máximos entre ventanas sucesivas alcance $-A B_T$, sin exigir coincidencia exacta en los extremos interiores. Por independencia de las losas y (1) se obtiene el costo exponencial de un camino. Los sucesos son crecientes y con la familia considerada hay certificados disjuntos por todos los cobros, incluso si alguno es vacío. La desigualdad BK de [307, §2] da el producto y la unión da (2). No hay marcas en los cortes interiores deterministas casi seguramente.

Para $A,D\le C_0 k^{1/4}$ y $m=\lceil\sqrt k\rceil$ se deduce $C e^{-d k^{3/2}}$ si $s$ es admisible. En efecto $N_m\log(k+2)=o(k)$ por $1/4+\Theta<1$ y $A B_T/B_s=o(m)$ por $1/4+\Theta/2<1/2$. Para $k\le C_1(1+R_T)$ a $k$ grande la condición de duración es automática por [307, (1)].

Dada una lista real de precios de entrada en un subconjunto no vacío de una ventana de radio $D R_T$ con $D$ fijo, elegimos hacia cada fila accesible de la ventana de salida del mismo marco el camino inferior que maximiza el precio inicial más $Z$, o siempre el superior. Las demás entradas están prohibidas. Se permite leer de izquierda a derecha en el tiempo o al revés, conservando en ambos casos el premio físico. Se admiten entradas aleatorias independientes de la losa. La cantidad $N$ de posiciones distintas en un corte a fracción $\beta\in(0,1)$ medida desde la entrada cumple
$$
                       \|N\|_q\le C_{D,q,\beta} .                  \tag{3}
$$
Las constantes son uniformes si $\beta$ varía en un compacto interior. Aquí y en adelante para órdenes fijos se admite un umbral de $M$ según el orden.

En efecto, al ordenar dos caminos por mínimo y máximo en cada corte se preservan admisibilidad y suma de premios, pues el avance en una marca sólo puede ser de su fila anterior a la suya, y el cobro depende de la fila en la cara posterior física. Se preserva la suma de los precios en la entrada. Así para salidas ordenadas se obtienen nuevamente óptimos, incluso para dos caminos de la misma salida. Hay finitas opciones en los conos, dando existencia y orden de los extremos. Un prefijo de un elegido es el elegido al punto respectivo, pues si no se lo podría sustituir. Los caminos que se encuentran comparten todo el prefijo.

Restamos el máximo de los precios de entrada. Comparando desde una fila de valor cero, por [287] todos los elegidos tienen $Z\ge-L B_T$ salvo probabilidad $C_q L^{-q}+C e^{-dM^2T}$ para $T$ grande y $L\ge1$. Por (2) de [307] aplicado a las celdas de las dos ventanas, en el mismo tipo de éxito están confinados a un radio $C_D L R_T$. Todos los subtramos tienen premio $\ge-C_D L B_T$ descontando del premio total los techos de prefijos y sufijos. Por [286, (1)] con el control $\le L$, se obtiene para cada subtramo de longitud $s$ la oscilación
$$
                  \mathcal D\le C_D L^2 R_T ((1+s)/T)^\theta .       \tag{4}
$$
En efecto el factor de posición es $\le C_D(1+L)^{1/20}$ y los fallos adicionales son $\le C_q L^{-q}$.

Para cada posición en el corte elegimos una salida representativa. Desde el corte a las salidas no hay posiciones en común entre esos elegidos, luego tampoco cobros. Para $N\ge k$ tomamos $L=k^{1/4}$ y aplicamos (2) a la última duración, de unidades comparables por [307, (1)]. Basta considerar $k\le C_D(1+R_T)$ por la cantidad de salidas. Sumando las colas a orden suficientemente alto obtenemos (3). Para $T$ acotado basta la cantidad de salidas. Con piso y radio acotados en unidades de la duración final y tubo común prefijado, el mismo argumento acota la cuenta restringida a los tramos finales que satisfacen esas dos condiciones, si la regla de prefijos es consistente. En este último caso no se requiere estimar la probabilidad de esas condiciones.

## 3. Orígenes en el equilibrio ordinario

Sea $I_z(T)$ la fila inicial, con una misma regla extrema, para el óptimo de equilibrio hacia la fila $z$ en duración reducida $T\ge1$. Sea $K_l$ la cantidad de tales filas iniciales para un bloque prefijado de $l$ destinos consecutivos. Entonces
$$
 \begin{aligned}
       \|K_l\|_q&\le C_q\qquad (1\le l\le 1+R_T),\\
    \boxed{\displaystyle
       \Pr\{I_0(T)\ne I_n(T)\}\asymp\min(1,n/R_T)}
              &\qquad(n\ge1).
 \end{aligned}                                                    \tag{5}
$$
Para $T$ grande, por [282, (4)] y [286, §2] en los dos destinos extremos y orden, salvo probabilidad $C_q L^{-q}$ todos los elegidos están en un tubo de radio $C L R_T$ alrededor de la característica hacia el primer destino. Para el piso del premio comparamos desde una fila inicial fija en ese eje a menos de una fila. Por [287] hacia toda la ventana se pierde $\le L B_T$ salvo error del mismo orden y el fallo de acceso. Las oscilaciones de la entrada corregida en el tubo tienen norma $2q$ a lo sumo $C_q\sqrt L B_T$ por [279]. Por tanto salvo fallo $C_q L^{-q}+C e^{-d M^2 T}$ todos los premios sin la entrada tienen piso $-C L B_T$. Distintos orígenes dan caminos disjuntos por consistencia de prefijos desde la entrada. Tomando $L=k^{1/4}$ aplicamos (2) en la duración completa a $K_l\ge k$, con $k\le l$. Esto prueba la primera cota también para duraciones acotadas por la cota trivial.

Por orden y traslación $\mathbb E K_l=1+(l-1)\Pr(I_0\ne I_1)$. Tomando $l=1+\lfloor R_T\rfloor$ obtenemos el mayorante para vecinos, y para $n$ general por unión. Para $l'=\lceil C_1 R_T\rceil$, $C_1$ suficientemente grande, los dos orígenes hacia $0,l'$ son distintos con probabilidad al menos $1/2$ por confinamiento en ambos. A duraciones acotadas el confinamiento uniforme se obtiene por [282, (4)] con paso pequeño fijo. Partimos en $\lceil l'/n\rceil$ intervalos de longitud $\le n$ y usamos orden y traslación para el minorante. Además la probabilidad de uso de una fila inicial fija coincide con la de que cambie el origen entre dos destinos vecinos. Basta que cada fila usada envíe una unidad a su primer destino, que existe porque la fila de destino es al menos la de partida. Los receptores son exactamente los cambios respecto del destino anterior. Por traslación y suma de las probabilidades de envío por desplazamiento coinciden las dos intensidades.

## 4. Antigüedad y localización transversal

Para $n$ grande definimos $T_n=t(\sqrt n)$, luego $R_{T_n}=n$. Escribimos los puntos de [306] en tiempo reducido, $u$ para la época marcada y $s$ para la de separación. Para toda $\epsilon>0$ suficientemente pequeña y fija, con $M,n$ suficientemente grandes según $\epsilon$, se tiene en el equilibrio ordinario
$$
  \Pr\!\left\{-s\notin[n^{-\epsilon/2}T_n,n^\epsilon T_n]
                 \ \text{o}\ |b-s|>n^{1+\epsilon}\right\}
                    \le C_\epsilon n^{-d_\epsilon} .               \tag{6}
$$
La versión con cualquier factor positivo fijo multiplicando cada frontera vale cambiando las constantes. Para el punto marcado,
$$
 \boxed{\displaystyle
  \nu_n\!\left\{-u\notin[n^{-\epsilon/2}T_n,n^\epsilon T_n]
                 \ \text{o}\ |i-u|>n^{1+\epsilon}\right\}
       \le C_\epsilon\exp\left(-d_\epsilon
                 \frac{\log n}{\log\log n}\right) .}               \tag{7}
$$

En efecto la separación más antigua se paga por el mayorante de (5) en $n^\epsilon T_n$ y [307, (1)], dando $C n^{-2\theta\epsilon}$. La demasiado reciente exige coincidencia de orígenes en $n^{-\epsilon/2} T_n$, cuya escala espacial es $\le C n^{1-\theta\epsilon}$ y cuya duración diverge por (1) de [307]. El confinamiento en ambas puntas lo excluye salvo costo de potencia arbitraria. Si la antigüedad no supera $n^\epsilon T_n$, la desviación se controla por el confinamiento del elegido hacia cero en una duración $2n^\epsilon T_n$, de escala espacial $\le C n^{1+2\Theta\epsilon}$. Como $2\Theta<1$ esto demuestra (6).

Tras [306, (4)] se tiene $i=b$ y $|u-s|\le M^{-2}$ en las unidades presentes. Por tanto el fallo marcado implica la unión de los fallos ordinarios con fronteras ajustadas por factores constantes. En [306, (5)] tomamos $l=\lfloor c_\epsilon\log n/\log\log n\rfloor$ con $c_\epsilon>0$ tan pequeño que el factor de densidad sólo consume la mitad de la potencia de (6). Esto prueba (7). $\square$
