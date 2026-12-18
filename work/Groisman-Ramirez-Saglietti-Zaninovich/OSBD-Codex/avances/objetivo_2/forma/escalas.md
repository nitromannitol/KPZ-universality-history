# Escalas de tiempo, altura y desplazamiento sin curvatura uniforme

Trabajamos en un compacto interior $K$ de pendientes, usando unas pocas ampliaciones compactas dentro de $(-\infty,r_*)$. Todas las constantes en esta nota y las siguientes son locales uniformes en ese sentido. Las leyes de equilibrio son ordinarias en la recta. Usamos [duplicación](duplicacion.md), [inmovilidad §1](inmovilidad.md) y [difusivo](difusivo.md).

## 1. Potencias relativas

Escribimos $w_h(r)=v'(r+h)-v'(r-h)$, $c=v'(r)$ y $j=v(r)$. Para ciertos $0<\alpha<1<\beta$, $h_0>0$, si $0<h\le H\le h_0$,
$$
 d (H/h)^\alpha\le \frac{w_H(r)}{w_h(r)}
                              \le C(H/h)^\beta .
 \tag{RadiosRelativos}
$$
La segunda cota sigue de (Duplicacion). Para la primera, cada intervalo adyacente de longitud $h$ a uno dado tiene masa para $dv'$ comparable a la del primero. En efecto las dos masas se dominan mutuamente ampliando el radio por cuatro y usando (Duplicacion) en la ampliación compacta. Así $w_{2h}(r)\ge (1+d)w_h(r)$ y basta iterar y redondear. También
$$
 \begin{aligned}
       |v'(r\pm h)-c| &\asymp w_h(r),\\
     v(r\pm h)-v(r)\mp h c&\asymp h w_h(r).
 \end{aligned}
 \tag{Precio}
$$
La segunda línea resulta de integrar la primera sobre la mitad exterior para el minorante. A centros desplazados $|r'-r|\le A H$ se tiene $w_H(r')\asymp_A w_H(r)$ cuando el desplazamiento queda en la ampliación y $(A+2)H$ es pequeño. Se usan las inclusiones de intervalos en ambos sentidos. En particular, para $H=a h,\ a\ge1$ en ese rango,
$$
              w_h(r\pm a h)\le C a^{-\alpha} w_{a h}(r).
 \tag{PrecioVecino}
$$

## 2. Elección de las unidades

Definimos, para $B\ge h_0^{-1}$,
$$
             t_r(B)=\frac{B^2}{w_{1/B}(r)} .
$$
Es continua estrictamente creciente y tiende a infinito. Para duración $t$ usamos $B_t=B_t(r)=t_r^{-1}(t)$ y $R_t=B_t^2$. Por debajo del extremo de definición extendemos $B_t=h_0^{-1}$. Se admiten factores constantes para los tiempos acotados. Sean
$$
             \theta=\frac1{2+\beta},\qquad
             \Theta=\frac1{2+\alpha},\qquad
                0<\theta<\Theta<1/2 .
$$
Para $1\le s\le t$,
$$
     d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta,\qquad
                    R_t/R_s=(B_t/B_s)^2 .
 \tag{Reloj}
$$
Esto es (RadiosRelativos) al invertir la razón de tiempos. En particular $R_t=o(t)$ uniformemente. A $|z-r|\le A/B_t$ para $A$ fijo y $t$ grande, $B_t(z)\asymp_A B_t(r)$ por la comparación de centros y (Reloj).

En lo que sigue, con tiempo de referencia $T$ y $B=B_T$, $R=R_T$, la posición transversal de una trayectoria a tiempo $u$ se mide por $i(u)-cu$ salvo traslación común. Un tramo de duración $s$, avance $\Delta i$ y cobros $H$ tiene precio
$$
                 Z=H+r\Delta i-js ,
$$
aditivo al cobrar las marcas de cada intervalo abierto a la izquierda y cerrado a la derecha. Se permite cortar a ambos lados de una marca con la convención consistente. Al usar coordenadas divididas por $R$ se dividirá el precio por $B$. Para una pareja de puntas $x,y$ el premio centrado óptimo es $\mathcal H_s(x,y)$, con $-\infty$ sin acceso. Para los momentos con piso escribimos $H^+$ para el premio **sin centrar**, con valor cero sin acceso.

## 3. Cota inicial para una celda de destino o de origen

Para un intervalo de filas de llegada de longitud $\le A R$ a tiempo $T$, centrado en una recta de velocidad $c$, consideramos el exceso positivo del supremo de $Z$ en toda la duración, con el origen libre, y el desvío máximo desde esa recta. El exceso dividido por $B$ tiene cola $\le C_A e^{-d_A\sqrt l}$ a nivel $l\ge1$. Salvo un suceso de ese mismo costo, todo camino de precio $\ge-l B$ tiene desvío $\le C_A l R$. Lo mismo vale con el origen en una celda dada y el destino libre. En particular existen $C,k>0$ tales que para celdas de ancho $R$ e índices $a,b$ en la coordenada transversal,
$$
 \mathbb P\{\exists\pi:a\to b,\ Z/B\ge l-k|b-a|\}
                 \le C e^{-d\sqrt{l+|b-a|}},\qquad l\ge0 .
 \tag{CeldaPrevia}
$$
Para la primera afirmación vale literalmente el argumento de (LlegaCelda) con $h=1/B$ y $Thw_h=B$ para $T$ grande. El descuento al cambiar a $r\pm h/4$ para desvío $s R$ es al menos $(s-C_A)B/4-B$. En el caso de origen fijo se cambia el precio en el prefijo hasta el desvío máximo. Para la última cota basta distinguir $l\ge2k|b-a|$ y el caso opuesto, tomando $k$ pequeño por el control del desvío. Los tiempos en intervalos acotados se incluyen aumentando las constantes por las colas de Poisson de los avances y la cuenta de palabras hacia atrás en tiempo acotado, como en [coronas](../coronas.md).

Para $s\le T$ se tiene $\|X_r(s)\|_p\le C_p B$ por (EscalaPropia). Al tiempo $T$ con destino fijo, salvo probabilidad $C_p l^{-p}$ para cada $p$, todos los óptimos del equilibrio tienen desvío $\le C lR$ y precio $Z\ge -C l B$ para $l\ge1$. Para el precio se resta de $X_r(T)$ la oscilación espacial en la entrada a radio $C l R+2$, de normas $\le C_q\sqrt l B$. Aumentando $q$ basta Markov. Estos argumentos aplican a cualquier otra pendiente interior en **sus propias** unidades.

