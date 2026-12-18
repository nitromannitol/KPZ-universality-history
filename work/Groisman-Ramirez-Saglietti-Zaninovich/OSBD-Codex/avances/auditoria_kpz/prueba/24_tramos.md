# Premios en todos los subintervalos

En $[0,T]$ con $T\ge1$, en unidades $B=B_T,R=R_T$, denotemos por $x,y$ las posiciones transversales inicial y final de un camino divididas por $R$, respecto de una recta cualquiera de velocidad $c$ fijada antes de observar los relojes. Sea $D$ la oscilación de la posición transversal a lo largo del camino en las mismas unidades, es decir la diferencia entre su supremo y su ínfimo incluyendo los límites en los saltos. Para una duración $s\le T$ usamos $\delta=(1+s)/T$. Escribimos $Z=Z_r$.

## Estimación simultánea

Fijemos $0<\xi<\theta/8$ con $\theta$ de (Reloj). Existen $k>0$ fijo y una variable $V\ge1$ de normas de todo orden acotadas uniformemente tales que en todos los subintervalos y para todas las trayectorias,
$$
                 Z/B +k\delta^{-\theta}D
                       \le V\delta^{3\theta/4}(1+|x|)^\xi .
 \tag{Todos-tramos}
$$
Además, en cada subintervalo y desde cada fila inicial hay una trayectoria que cumple
$$
                 -Z/B +k\delta^{-\theta}D
                       \le V\delta^{3\theta/4}(1+|x|)^\xi .
 \tag{Conexión}
$$
Ambas afirmaciones valen igualmente con la fila final y $y$ en lugar de la inicial y $x$. Los tiempos y las filas pueden elegirse después de ver los relojes. Se admiten cortes a ambos lados de las marcas, manteniendo la convención de aditividad. La afirmación de existencia permite seleccionar el otro extremo, sin fijarlo de antemano.

## Piezas deterministas

Partimos el intervalo completo por mitades hasta piezas de duración en $[1,2)$. Para una pieza de nivel $a$ y duración $u=2^{-a}T$ dividimos la coordenada transversal física por $R_u$, conservando la misma recta de referencia. Sean $b,b'$ los índices enteros de las celdas de longitud uno de las dos puntas. Hay una variable $W\ge1$ con todas las normas fijas acotadas uniformemente tal que en todas las piezas y para todo índice de partida,

$$
    Z/B_u+k_0|b-b'|\le W\,2^{a\theta/16}(1+|b|)^\xi.
 \tag{Pieza}
$$
Para cada fila inicial se puede también obtener con algún camino la misma desigualdad con $-Z$ en vez de $Z$. Se tienen las dos afirmaciones con $b'$ en el peso y la segunda hacia una salida dada.

En efecto, disminuyendo $\kappa$ de (Celda-preliminar), el máximo de la izquierda a $b$ fijo tiene parte positiva con todos los momentos uniformes por suma sobre $b'$. Para la segunda opción se intenta desde cada fila el desplazamiento $\lfloor cu\rfloor$. Los centros de llegada están entonces en una ventana de radio $C R_u$. Las normas de los máximos de los déficits con acceso son uniformes por (Puentes). Cuando falta acceso se usa la vertical, de pérdida y costo de desplazamiento a lo sumo $C(1+u)$, en un evento de falta de acceso de alguna pareja de probabilidad $\le Ce^{-du}$. Con salida prescrita se intenta el mismo desplazamiento mirando hacia atrás.

En las piezas del nivel final exigimos esas afirmaciones en las unidades de la pieza para todos sus subintervalos. Para el exceso basta prolongar por permanencia a toda la pieza. El premio no disminuye antes del centrado, la diferencia de centrados es acotada y los índices pueden cambiar en sólo una cantidad acotada. Para la cota existencial se usa directamente la vertical. Una marca en el extremo de un fragmento se incluye si corresponde al corte en uso, sin perderla en la prolongación.

Tomamos la envolvente de estos máximos positivos divididos por $2^{a\theta/16}(1+|b|)^\xi$ o el peso de la salida. Para un orden $p$ grande, la suma de las potencias $p$ de las normas después de dividir está acotada por un múltiplo de
$$
             \sum_{a\ge0}2^{a(1-p\theta/16)}
                            \sum_{b\in\mathbb Z}(1+|b|)^{-p\xi}<\infty .
$$
Esto da $W$ con las propiedades enunciadas, pues el mismo supremo admite todo orden suficientemente grande.


## Sumar sin perder el descuento

Cada subintervalo se descompone en a lo sumo dos piezas diádicas por nivel y dos fragmentos del nivel final. Basta tomar los subintervalos diádicos maximales contenidos y completar los extremos. Para la cota superior partimos además en dos puntos donde se alcanzan los extremos de la posición transversal, admitiendo las dos caras de un corte. Se mantiene una cantidad acotada de piezas por nivel, descomponiendo cada uno de los a lo sumo tres intervalos por separado.

Sea $D_*$ la suma de los valores absolutos de los desplazamientos transversales de todas las piezas, en unidades de $R$. En esa descomposición $D_*\ge D$. La posición en cada corte tiene módulo a lo sumo $|x|+D_*$ en unidades de $R$. Por $R_u=B_u^2$ y (Reloj),
$$
 \begin{aligned}
  \frac{B_u}{B}(1+|b|)^\xi
      &\le C (u/T)^{\theta(1-2\xi)}(1+|x|+D_*)^\xi,\\
           \frac{B_u}{B}\frac{R}{R_u}
      &=\frac{B}{B_u}\ge d(T/u)^\theta .
 \end{aligned}
$$
Sumamos (Pieza) tras multiplicar por $B_u/B$. Reemplazar la distancia de índices por la distancia de las propias puntas en unidades de $R_u$ cuesta a lo sumo uno en cada pieza antes de multiplicar, absorbible en el término positivo. La segunda línea da el descuento $d'\delta^{-\theta}D_*$, pues todas las piezas tienen $u\le 2\delta T$. Los términos positivos suman a lo sumo
$$
                C W\delta^{5\theta/6}(1+|x|+D_*)^\xi ,
$$
por la serie geométrica, ya que $1-2\xi-1/16>5/6$. El término con $D_*^\xi$ se absorbe a cambio de la mitad del descuento y el costo
$$
       C W^{1/(1-\xi)}\delta^{(5/6+\xi)\theta/(1-\xi)},
$$
maximizando sobre $D_*\ge0$. Esto da (Todos-tramos) con una potencia fija de $W$ porque $\delta\le2$.


Para (Conexión) se unen sucesivamente las opciones de la segunda cota en las piezas de la partición inicial, sin cortes para buscar el máximo de oscilación. El mismo cálculo da $-Z/B+d'\delta^{-\theta}D_*/2$ acotado por el lado derecho requerido. Aquí $D_*$ podría no pagar las oscilaciones internas. Sumando esta cota sin el descuento y (Todos-tramos) sobre el camino elegido obtenemos también el control de $\delta^{-\theta}D$. Aumentando $V$ se obtiene (Conexión). Para una salida prescrita se eligen las piezas en orden inverso, sumando con los pesos finales. La envolvente se puede tomar medible por enumeración de los cobros en los recintos acotados y agotamiento, como en (BK). Las estimaciones describen eventos simultáneos, sin elegir un testigo medible para cada elemento de una familia no numerable.

