# Empalme en una ventana de tiempo

## 1. El corte posterior al empalme

Usamos los datos de [cortes](cortes.md) y [frecuencia](frecuencia.md). Al identificar dos celdas temporales de un mismo nivel trasladamos el tiempo de cada sistema para que su observación sea en $(0,R/c]$ en la fila cero. En ambos casos las coordenadas de la madre son entonces
$$
          S=R^{3/2},\qquad x(i,t)=(i+R/2-ct)/R,\qquad
          \text{corte inicial }-S .
$$
Por eso el tiempo terminal de la observación recorre en dirección decreciente la ventana transversal $[-1/2,1/2]$. Las dos entradas de cada sistema se dan en $-S$, ancladas por separado. Suponemos las dos madres admisibles. Para $j\ge0$ pongamos $q_j=b^{-3j/2}$. Si restan $u$ niveles por descender desde la madre, entonces
$$
           q_u S\ge (R_m)^{3/2}\ge R_0^{147/100}.
$$
En particular $R/c+n=o(q_uS)$ uniformemente. El corte correspondiente a la descendiente de profundidad $j$ que comienza a longitud $a'$ dentro de la madre es
$$
                           a'/c-q_j S,\qquad 0\le a'\le R.
$$
Estos tiempos están próximos entre sí comparados con $q_j S$.

La prueba de [entradas §1](../microscopico/entradas.md) da para una madre con acotación
$$
     \mathbb E[(Z_C^{\rm t})^2\mid\mathcal F_{s_C}]\le C_L R,
                     \qquad p_C^{\rm t}\le C_L\sqrt R .
 \tag{CostoTiempo}
$$
En efecto se evalúan las dos entradas en los destinos de la fila cero de tiempos $0,R/c$ en coordenadas relativas. Están en radio uno y las duraciones son $\le2S$ en lugar de $S$. La prueba de (LinealFresca) y (Crecer) usa (Trayecto) y (Enlace) en una losa contenedora, que podemos tomar de duración $2S$ con el mismo origen transversal. Sólo cambian factores fijos en las unidades y en las correcciones de tangente de las inclinaciones auxiliares. Al tomar el incremento de la diferencia se cancelan las correcciones comunes y los niveles de los dos anclajes.

Como en [intento §1](../microscopico/intento.md) elegimos una profundidad $h$ grande fija con $h<u$. Aplicamos (TramoComun) de [empalme](../microscopico/empalmar.md) a $q=q_h$. La primera losa acoplada llega a tiempo $-q_h S$, anterior o igual a **todos** los cortes de profundidad $h$. Las entradas son admisibles para los parámetros fijos de [frecuencia §1](frecuencia.md), con centros idénticos $-R/2$. Hay éxito con probabilidad $\ge p_0$ uniforme en $h$. Usamos las constantes $w,d_1,\beta,C_*$ de ese teorema, tomando $w<1$ como en su construcción. La continuación provisional es común y ordinaria hasta $R/c+n$.

## 2. Pruebas para las piezas restantes

En unidades de madre usamos $D'$ para la oscilación de la coordenada transversal de un camino, $U$ para su premio centrado y normalizado, $y$ para su destino y $\xi=1/20$. En una pieza de profundidad $j$ pedimos
$$
 \begin{aligned}
       U&\le q_j^{1/8}(1+|y|)^\xi-k q_j^{-1/3}D'
                                &&\text{para todos los caminos},\\
       -U+q_j^{-1/3}D'&\le q_j^{1/8}(1+|y|)^\xi
                                &&\text{para algún camino hacia cada }y .
 \end{aligned}
 \tag{PiezaTiempo}
$$
Las exigencias rigen en **todo subintervalo de la pieza**, incluidos los dos lados de cada marca. Fijamos $k>0$ pequeño. Para cualquier $h\le j\le u$ es posible exigir la propiedad en la pieza envolvente
$$
                         [-q_j S,R/c+n]
$$
con fallo de probabilidad $\le C_p b^{-pj}$ en Poisson ordinario para cada $p$. En efecto usamos [coronas §1](../coronas.md) en una losa contenedora de duración $2S$ y pedimos su constante de control $\le c_1 q_j^{-1/8}$ para $c_1$ suficientemente pequeño. Las duraciones más uno son $\le 3q_j S$. En (Trayecto) la penalización es al menos una constante por $q_j^{-1/3}D'$. Para (Enlace) con coeficiente menor que uno en ese término, se usa en el mismo camino (Trayecto), sumando ambas desigualdades para controlar $q_j^{-1/3}D'$ por el mayorante positivo. Esto ajusta $c_1$ por una constante y prueba (PiezaTiempo) con el costo anunciado. La prueba sobre una pieza concreta puede tomarse medible sólo en sus relojes, como en [coronas](../coronas.md).

En los sorteos se usarán tres restricciones de esta propiedad.

1. Al comienzo, la pieza $[-q_h S,R/c+n]$ a profundidad $h$.
2. Para continuar desde una celda de profundidad $j$ con corte $s$ en tiempo relativo, la pieza $[s,R/c+n]$ a profundidad $j$.
3. Al revelar un paso de una celda a la hija escogida, la pieza de su corte al siguiente a profundidad $j$. Al proyectar la elección inicial de profundidad $h$, es también la pieza desde $-q_h S$ al corte escogido, con índice $h$.

Cada restricción usa sólo los relojes disponibles en su propia pieza. Para **acotar la probabilidad** de un fallo en cualquier celda o paso escogido en un mismo nivel, basta el fallo en la pieza envolvente de ese nivel en la continuación ordinaria desde la madre. No se introduce un factor por el número de descendientes al elegir la pieza.

## 3. Igualdad de todas las observaciones

Supongamos el éxito de (TramoComun), seguido de relojes comunes y de las pruebas de (PiezaTiempo) en las piezas sucesivas de la lista hasta un corte y luego en todo el resto. Se admite también la prueba inicial en toda la pieza restante. Se usa el mismo índice $h$ a lo sumo dos veces y cada $j>h$ a lo sumo una vez. Entonces para todo $0\le t\le R/c$ hacia cada $|y|\le3w/4$, con $y=x(i,t)$, se pueden concatenar las cotas desde $-q_h S$ como en [persistencia §2](../microscopico/mantener.md). En efecto se trunca la pieza final en $t$ y se suman los errores, acotados por
$$
             C q_h^{1/8}(1+|y|+d)^\xi ,
$$
donde $d$ es la suma de las oscilaciones a lo largo de las piezas. El descuento del primer control es al menos $k q_h^{-1/3}d$. Al construir el camino del segundo control por concatenación hacia atrás, se obtiene el mismo error y el descuento $q_h^{-1/3}d$. Sumando las dos desigualdades en este camino se concluye que $d\to0$ uniformemente cuando $h\to\infty$. Da un piso acotado inferiormente para las cuatro evoluciones por el crecimiento lineal del dato en $-q_h S$. Por la primera cota con el mismo crecimiento, el descuento creciente obliga a que también para todo óptimo la distancia entre extremos sea $<\min(\beta/2,w/8)$ para $h$ grande.

Por tanto, para ambos signos, las dos salidas en toda esa ventana sólo usan orígenes de $[-w,w]$ y difieren exactamente en la misma constante que a $-q_h S$. Esto vale simultáneamente a ambos lados de las marcas. Además, en las unidades de precio de madre, cada salida queda a distancia $\le d_1/8+C q_h^{1/8}$ de la lectura de su propia entrada al corte $-q_h S$ en la fila de coordenada más próxima a $y$. Para el techo se maximiza la cota anterior absorbiendo la parte de $d^\xi$ con el descuento, para el piso se usa el camino construido. El módulo de (TramoComun) vale con los redondeos porque el paso $1/R$ es pequeño frente a $\beta$.

Tomamos $J_h$ unión de las subceldas de profundidad $h$ cuyo intervalo temporal de observación en la fila cero tiene coordenadas transversales, incluidas las dos puntas, en $[-w/2,w/2]$. Contiene los dos instantes con coordenadas $w/4,-w/4$ porque $b^{-h}<w/10$. Como la fila cero recorre esas posiciones en ese orden, por (TramoComun) y la cota anterior los dos sistemas tienen la misma masa temporal en $J_h$ y ésta es $\ge d_1\sqrt R$. En efecto el descenso temporal de la diferencia entre los dos instantes indicados es al menos $(3d_1-4(d_1/8+C q_h^{1/8}))\sqrt R$. La monotonicidad temporal conserva esa cota al pasar al intervalo mayor.

Cada marca de discrepancia en las celdas retenidas tiene igual envío en ambos sistemas, e iguales gradientes previos en todas las filas de radio $n$ alrededor de cero para los dos signos, pues $n+1\le wR/8$ desde $m$ grande. Para cada una de las unidades enviadas coinciden por tanto la observación y el número dentro del envío, incluyendo los relojes ordinarios en el futuro hasta duración $n$ que completamos en común. En resumen,
$$
    Z^{\rm t}_{J_h,1}=Z^{\rm t}_{J_h,2}\ge d_1\sqrt R,
       \qquad\text{con todas las observaciones emparejadas}.
 \tag{PersistenciaTiempo}
$$
Esto incluye por restricción la igualdad de listas marcadas para cualquier descendiente dentro de $J_h$. No requiere la igualdad de las masas en el resto de la madre.

## 4. Probabilidad del primer empalme

Para los datos de madre admisibles tenemos
$$
                          c_*\sqrt R\le p_C^{\rm t}\le C_L\sqrt R .
 \tag{NormalizarTiempo}
$$
Para el piso basta acoplar con una copia de la propia entrada en (TramoComun) y usar el primer caso de §2 y (PersistenciaTiempo). Así se logra el piso de masa con probabilidad $\ge p_0/2$ para $h$ grande y $c_*=d_1p_0/2$ sirve. El techo es (CostoTiempo). Todas estas cotas son uniformes al aumentar $h$, siempre con $u>h$, y con $m$ suficientemente grande.
