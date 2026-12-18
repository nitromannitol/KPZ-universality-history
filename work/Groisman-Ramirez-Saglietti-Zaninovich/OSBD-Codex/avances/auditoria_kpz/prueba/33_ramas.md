# Ramas y supervivencia de orígenes

Trabajamos con $B=B_T$, $R=R_T$, en coordenada transversal $i-cu$ a tiempo físico $u$, con una traslación determinista común permitida. Seguimos sin hipótesis de curvatura. Para una trayectoria $\pi$ en una losa de largo $s$, $Z_r(\pi)$ es la suma de cobros más $r$ por el avance total, menos $js$. Las cotas son locales en $r$. Podremos leer la losa en cualquiera de los dos sentidos conservando siempre la definición física de $Z_r$ y ambos lados de las marcas.

## Un paso tiene media negativa

Para intervalos deterministas $I,J$ de filas a las dos puntas de una losa de largo $s$, cada uno de longitud a lo sumo $\delta R_s$, se tiene
$$
 \mathbb E\exp\left\{\frac{\lambda}{B_s}
              \max_{i\in I,\ k\in J}\mathcal H_s(i,k)\right\}
                       \le e^{-\kappa}\qquad(s\ge s_0)
 \tag{Paso-negativo}
$$
para algunas constantes fijas $\lambda,\delta,\kappa>0$ y $s_0<\infty$, cualquiera sea la posición de los intervalos. Una exponencial sin camino vale cero.

En efecto, para $\delta\le 1$ y centros a distancia transversal $D R_s$, (Exceso-total) desde las celdas de entrada da el mayorante $C e^{-bD}$ para la esperanza a un parámetro fijo pequeño. Basta integrar el exceso, pues la oscilación en unidades $R_s$ es al menos $D-1$. Para $D$ suficientemente grande ya sirve, y al reducir el parámetro se mantiene la cota, con $\kappa$ reducido en igual proporción por Jensen.

Para $D$ acotado y extremos no vacíos trasladamos una fila de $I$ a cero y fijamos $y\in J$. Sea $M$ el máximo de estas parejas con $H^+$ antes de centrar, dividido por $B_s$. Por (Puentes) tiene segunda norma acotada, y su parte positiva tiene momento exponencial uniforme a un parámetro pequeño por (Exceso-total). En las parejas sin acceso el valor centrado con piso es $-s G(c)+O_D(R_s)$, negativo para $s$ grande.

En equilibrio ordinario escribamos $X_i=h_i(0)-h_0(0)+ri$ e $Y_k=h_k(s)-h_0(0)+rk-js$. Entonces $\mathbb E Y_y=0$ y $\|Y_y\|_2\le C_D B_s$ por (Tránsito-propio) y (Difusivo) desde $\lfloor cs\rfloor$. En acceso total, por (Caminos),
$$
    M B_s\le Y_y+O,\qquad
    O=\sup_{i\in I}|X_i|+\sup_{k\in J}|Y_k-Y_y|,\qquad
    \mathbb E O\le C\sqrt\delta\,B_s
$$
por (Difusivo). Tomamos $a=\lfloor R_s\rfloor$. Por (Puentes) con probabilidad al menos $1/2$ hay acceso para todas las parejas de $(I\cup\{a\})\times J$ y todos los premios centrados están entre $\pm K B_s$ con $K$ fijo. Independientemente $\mathbb P(X_a>(2K+1)B_s)\ge p_K>0$. En efecto, como en la prueba de (Piso-límite), por (Viaje) y (Poisson-cx) en el test $(x-2K-1)^+$ la esperanza para $X_a/B_s$ está minorada en toda extracción de precios convergentes, salvo $o(1)$, por la de una normal de varianza límite $j_*/c_*>0$. Por (Difusivo), Cauchy–Schwarz y compacidad resulta $p_K$.

En la intersección, desde $a$ se obtiene $Y_y-MB_s\ge B_s$. En fallo de acceso total usamos las segundas normas y la cota exponencial de ese fallo. Concluimos $\mathbb E M\le -p_K/2+C\sqrt\delta+C_D e^{-ds}$. Tomamos primero $K$, luego $\delta$ pequeño y $s_0$ grande. Para transformar en (Paso-negativo) se usa $e^x\le1+x+x^2e^{x^+}/2$ y se elige $\lambda$ pequeño. Retirar el piso sólo reduce el lado izquierdo.

## Caminos con cobros disjuntos

Fijemos $A,D\ge1$. Contamos caminos ordenados que recorren toda la losa $[0,T]$ en el tubo transversal de radio $D R$, con $Z_r\ge-A B$ **cada uno** y sin marcas cobradas en común. Para la existencia de $k$ tales caminos y $s=T/m\ge s_0$,
$$
 \begin{gathered}
  \mathbb P\{\exists\ k\text{ caminos}\}
       \le \binom{k+N_m}{N_m}^{m+1}
              \exp\{k(\lambda A B/B_s-\kappa m)\},\\
        N_m=\lceil C(1+D m^{2\Theta})\rceil .
 \end{gathered}
 \tag{Grupo}
$$
En cada corte múltiplo de $s$ se cubre el tubo con $N_m$ celdas de ancho a lo sumo $\delta R_s$ por (Reloj). Los índices de los $k$ caminos son no decrecientes, dando a lo sumo la binomial indicada. Para un itinerario de celdas permitimos sitios distintos a los dos lados de un corte dentro de la celda prescrita. Pedimos que la suma de los máximos por paso supere o iguale $-A B$. Por (Paso-negativo) e independencia entre pasos el costo es a lo sumo $\exp(\lambda A B/B_s-\kappa m)$. El evento es creciente al añadir marcas, y lo certifican los cobros del camino, incluyendo los saltos. La ocurrencia buscada tiene certificados disjuntos para los $k$ itinerarios, aun si se permiten certificados vacíos. Sólo intervienen recintos finitos por monotonía de las filas entre los extremos del paso. Aplicamos (BK) y unimos en los índices.

Para $A,D\le C_0 k^{1/4}$ y $m=\lceil\sqrt k\rceil$ se obtiene $e^{-d k^{3/2}}$ como mayorante a $k$ grande, si $s\ge s_0$. En efecto, $N_m\log(k+2)=o(k)$ por $1/4+\Theta<1$, y $A B/B_s=o(m)$ por $1/4+\Theta/2<1/2$. La condición $s\ge s_0$ es automática a $k$ grande cuando $k\le C_1(1+R)$ por $R\le C T^{2\Theta}$ para $T\ge1$.

## Elecciones consistentes

En un extremo de la losa se da un precio de entrada $f$ en un conjunto no vacío de filas de la ventana transversal de radio $D R$, $D$ fijo. Para cada fila accesible de la ventana en el otro extremo se maximiza $f+Z_r$. Los datos pueden ser reales arbitrarios, con otras filas prohibidas. Las cotas valen condicionalmente en entradas independientes de la losa y $T\ge1$.

Elegimos el camino inferior, o siempre el superior. En efecto al reordenar dos caminos por mínimo y máximo en cada corte, incluidas ambas caras de cada marca, se mantienen los pasos admisibles y la suma de sus cobros. En una marca sólo se avanza de la fila anterior a la de la marca, y el cobro depende de la posición en la cara posterior física. Se preserva la suma de los precios de entrada y de los avances. Con salidas ordenadas ambos caminos resultantes son óptimos por optimalidad de la pareja. Hay finitas posibilidades. Así existen los extremos puntuales y son monótonos en la salida. Por la misma regla el prefijo de un elegido hasta cualquier punto suyo, en el sentido de lectura, es el elegido hacia ese punto. Si hubiera uno mejor o uno extremo distinto se podría sustituir. Dos elegidos que se encuentran comparten el prefijo hasta el encuentro.

Restemos a $f$ su máximo y comparemos desde una fila con valor cero hacia todas las salidas. Por (Puentes) y acceso, salvo probabilidad $C_{D,p}L^{-p}+C_D e^{-d_DT}$, $L\ge1$, cada elegido tiene $Z_r\ge-LB$, sin el dato. En el mismo tipo de éxito el trayecto está en radio $C_D L R$ y en **cada subintervalo** su premio centrado es al menos $-C_D L B$. Se usa (Exceso-total) por las celdas de los extremos para el confinamiento y para los techos de todos los prefijos y sufijos. Por (Todos-tramos), con $V\le L$, la oscilación transversal de cada subtramo de largo $s$ es a lo sumo
$$
                    C_D L^2 R ((1+s)/T)^\theta .
 \tag{Módulo-trayecto}
$$
En efecto el factor de posición es a lo sumo $C_D(1+L)^\xi$ con $\xi<1$. Se admite cualquier $p$ fijo en el error.

Para la cantidad $N$ de posiciones distintas que usan los elegidos en el corte a fracción $\beta$ desde la entrada, resulta
$$
              \|N\|_p\le C_{D,p,\beta}\qquad (1\le p<\infty).
 \tag{Ramas}
$$
La uniformidad vale en compactos de $0<\beta<1$. Elegimos una salida por posición. Entre el corte y la salida los caminos son disjuntos en posiciones por prefijos comunes y por tanto en marcas cobradas. Tomamos $L=k^{1/4}$. Si $N\ge k$, en el éxito anterior se aplica (Grupo) a esa última duración, de unidades comparables a $B,R$, con $A,D$ en esa cota a lo sumo $C_{D,\beta} k^{1/4}$. Como $k\le C_D(1+R)$ bastan los errores a orden arbitrario para sumar la cola. Más generalmente, si hay una restricción previa al corte, basta conservar la propiedad de prefijos y contar sólo posiciones representadas por salidas cuyo tramo final tiene el piso de premio y el confinamiento requeridos. Para piso y radio fijos en unidades propias se obtiene así (Ramas) para esa cuenta sin hipótesis sobre el costo de obtener los buenos tramos.

## Familias estacionarias

En equilibrio ordinario con los precios de entrada centrados $h_i(0)+ri$ usamos el mismo desempate extremo. Sea $I_z(T)$ el origen elegido hacia el destino $z$ y $K_l(T)$ la cantidad de orígenes para $l$ destinos consecutivos. Entonces, para $T\ge1$,
$$
 \begin{gathered}
      \|K_l(T)\|_p\le C_p\quad(1\le l\le 1+R_T),\\
      \mathbb P\{I_0(T)\ne I_n(T)\}
                   \asymp\min(1,n/R_T)\qquad(n\ge1).
 \end{gathered}
 \tag{Orígenes}
$$
Por (Tránsito-propio) en los dos destinos extremos y por orden, salvo probabilidad $C_q L^{-q}$ todos los caminos están en un tubo de radio $C L R$ tomando como eje la característica hacia el primer destino. Para el piso de cada premio comparamos con la fila inicial entera más cercana a ese eje. Con (Puentes) hacia toda la ventana se pierde a lo sumo $LB$ salvo error $C_q L^{-q}+Ce^{-dT}$. Las oscilaciones del dato en el tubo tienen normas de orden $2q$ a lo sumo $C_q\sqrt L B$ por (Difusivo), por lo que la pérdida total está acotada por $C LB$ con el mismo tipo de error. Distintos orígenes dan caminos disjuntos en posiciones por los prefijos. Se aplica (Grupo) en la duración completa con $L=k^{1/4}$ y $k\le l$ como antes.

Por monotonía y traslación, $\mathbb E K_l=1+(l-1)\mathbb P(I_0\ne I_1)$. Esto da el mayorante para vecinos y por unión el general. Para el minorante tomamos $l'=\lceil C R\rceil$ con $C$ suficientemente grande. Por el confinamiento a cada extremo, $I_0\ne I_{l'}$ con probabilidad al menos $1/2$. Subdividimos en $\lceil l'/n\rceil$ intervalos de longitud a lo sumo $n$ y usamos orden y traslación. Por último la probabilidad de cambio entre vecinos coincide con la de supervivencia de una fila inicial prescrita. Cada origen usado envía una unidad a su primer destino, existente por el cono. Los receptores son exactamente los destinos que cambian de origen respecto del anterior. Las dos intensidades coinciden sumando las probabilidades de envío por desplazamiento y aplicando traslación.

