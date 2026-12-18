# Cotas simultáneas de tramos con reloj variable

**14 de diciembre de 2026. Objetivo B.** Extendemos al cambio de unidades de [282] la primera parte de la construcción de compacidad de densidad fija. Se controla todo tramo de una losa, incluso si sus tiempos se eligen mirando el ambiente. El reloj de [285] se aplica sin conocer el tamaño absoluto de la curvatura.

## 1. Notación y enunciado

En las unidades de tiempo $M^2$ y altura $M$, sea $p$ en un compacto de precios negativos con ampliaciones fijas. Se usa
$$
  c'=C_M(p),\qquad B=B_p(T),\quad R=B^2,\quad T\ge1 ,
$$
y para la semilla desde $i$ en $a$ hasta $j$ en $b$ escribimos
$$
   \mathcal H_p(i,a;j,b)=\frac{H_{M^2a,M^2b}(i,j)}M
                     +p(j-i)-M j_p(b-a).
$$
Se conserva $-\infty$ en el vacío. Es el máximo de $Z_p(\pi)$ de [282, (1)] sobre esos caminos. Ponemos para $0\le a<b\le T$
$$
       x=(i-c'a)/R,\quad y=(j-c'b)/R,\qquad
       \delta=(1+b-a)/T,\qquad \xi=1/20,\quad\theta=8/25 .
$$
Hay $d_0>0$ y un control $Z_T\ge1$ medible en los relojes, con normas de todo orden fijo uniformes para $M$ a partir de un umbral que puede depender del orden, tales que a la vez para todas las filas y todos esos tiempos
$$
 \boxed{\displaystyle
      \frac{\mathcal H_p(i,a;j,b)}B
         \le Z_T\delta^{1/4}(1+|y|)^\xi
                              -d_0\delta^{-\theta}|y-x| .}         \tag{1}
$$
También se cumple con el peso en $x$. Para una trayectoria cualquiera el mismo mayorante sirve para $Z_p(\pi)/B$ con la oscilación de $(\pi(u)-c'u)/R$ en lugar de $|y-x|$, reduciendo $d_0$ y aumentando el control. Se admiten límites laterales. La ley de la cota es uniforme en cada traslación determinista del marco, sin un supremo sobre todos los marcos. Una duración total comprendida entre múltiplos positivos fijos de $T$ se cubre con constantes adaptadas por [285, (5)].

Adaptamos (Dos-puntos), (Cajas), (Tramo) y (Trayectoria) de `../avances/auditoria_kpz/prueba/60_compacidad.md`, 8d40c343c8410f87, líneas 22–79, consultado el 14 de diciembre. La [segunda lectura de compacidad](../../avances/auditoria_kpz/lecturas/compacidad.md), 61580b5457ffcc7d, revisa los originales de esa ruta con (CU) y momentos interiores. Aquí se parte de [278]–[279] y [282]–[285]. No se presupone (CU). Se reduce el descuento a una constante fija y se controla la escala menor usando el perfil ordinario también en tiempo continuo.

## 2. Precios vecinos y tránsitos

Fijamos $\eta=1/12$, $\Theta=7/20$. En [285, (5)] los exponentes se pueden debilitar a $\theta,\Theta$. Para $a_0\ge1$, $a_0\le\epsilon B$ con $\epsilon$ fija suficientemente pequeña, y $z=p\pm a_0/B$,
$$
 \begin{aligned}
     d a_0^{1-\eta}R
       &\le T|C_M(z)-c'|\le C a_0^{1+\eta}R,\\
   0\le T[V_M(z)-V_M(p)-(z-p)c']&\le C a_0^{2+\eta}B,\\
       B_z(T)&\le C a_0^\eta B .                                  \tag{2}
 \end{aligned}
$$
Tomamos $T$ suficientemente grande para que el reloj sea exacto a ambos precios. Se tiene $T w_{1/B}(p)=4B^2$. Por duplicación en una ampliación, la masa de cada uno de los dos semintervalos de radio $a_0/B$ es comparable con $w_{a_0/B}(p)$ y esta cantidad es comparable con $w_{a_0/B}(z)$ por inclusión y duplicación. (3) de [285] da la primera cota y la convexidad la segunda. Cuando $B_z(T)\ge B$,
$$
       4B_z(T)^2\le T w_{1/B}(z)\le
           C T a_0^{-(1-\eta)} w_{a_0/B}(z)
                      \le C a_0^{2\eta} B^2 .
$$
Esto prueba la tercera. Las cotas superiores con $a_0$ fijo valen también para todo $|z-p|\le a_0/B$ por las mismas inclusiones.

Usamos la altura estacionaria corregida $Y_z(i,u)=H_i^z(u)+zi-uV_M(z)$ de [282]. Para cualquier $s\ge0$, $0\le w\le s$,
$$
 \|Y_z(j,v+w)-Y_z(i,v)\|_q
       \le C_q\left(B_z(w)+\sqrt{1+|j-i-C_M(z)w|}\right).           \tag{3}
$$
Para $w$ grande se usa [282, (4)] a paso $1/(2B_z(w))$. En efecto $w\,w_{1/(2B_z(w))}(z)\le4 B_z(w)^2$. Para $w$ acotado basta [282, (2)]. La distancia de redondeo y el resto del cambio de filas se pagan en el corte final por el control espacial de [282]. En particular en duración $T$ la distancia máxima de cualquier origen óptimo del equilibrio hacia una punta fija a su fila característica, dividida por $B_z(T)^2$, tiene todas las normas fijas acotadas para $T$ grande. Esta última afirmación usa el mismo paso en [282, (4)] y se integran las probabilidades pidiendo un exponente mayor.

Necesitamos también el supremo en bloques de tiempo reducido de largo acotado en una fila fija. Para toda $D>0$ fija,
$$
     \left\|\sup_{0\le u\le D}|Y_z(i,v+u)-Y_z(i,v)|\right\|_q
                                                             \le C_{D,q}.
$$
En efecto la interpolación entre tiempos físicos enteros contados desde el inicio tiene oscilación de norma $l$ en cada intervalo físico de longitud $w$ a costo $C_l\sqrt w$ por [278, (1)] e interpolación para distancias menores que uno, usando $l>\max(2,q)$ y encadenamiento. En $D M^2$ el costo es $C_{D,l} M$. Para el proceso original se añade como máximo el mayor incremento no centrado en las $O_D(1+M^2)$ unidades necesarias por monotonía de la altura física. Su norma es $\le C_{D,l}M^{2/l}$ por [278, (1)]. Dividimos por $M$. Usar sólo la monotonía en una unidad **reducida** habría costado orden $M$.

## 3. Una caja y dos cajas

Tomemos $s\ge1$, $B_s=B_p(s)$, $R_s=B_s^2$ y un bloque temporal de largo $2s$. En las cajas $i-c'u\in[dR_s,(d+1)R_s]$, $d\in\mathbb Z$, el supremo de las diferencias de $Y_z$ en cada caja tiene norma $q$ a lo sumo $C_q B_s$ si $z=p$ o $z=p\pm1/B_s$. Elegimos $B_0$ de [285] suficientemente grande para estar en la ampliación de precios. Por (2) en esta escala se tiene $s|C_M(z)-c'|\le C R_s$ y $B_z(s)\le C B_s$, también en tiempos acotados aumentando constantes.

Para comprobar el supremo, parametrizamos por tiempo dividido por $s$ desde el inicio y por $(i-c'u)/R_s-d$, en $[0,2]\times[0,1]$, tomando pisos para las filas. Hasta mallas diádicas de paso $\lambda$ comparable con $s^{-1}$, una arista cuesta $C_q B_s\lambda^\theta$ por (3) y [285, (5)]. En las aristas temporales el desajuste espacial es $O(1+\lambda R_s)$ y $B_s\lambda^\theta$ está separado de cero. El máximo de $O(\lambda^{-2})$ aristas se suma en los niveles en cualquier norma de orden $q>2/\theta$. En el último nivel cada rectángulo cubre tiempo reducido acotado y un número acotado de filas por $R_s/s=O(1)$ y $|c'|\le C$. Por el último control de §2 y (3) se llega desde un vértice a toda esa celda a costo $C_q$ en norma $q$. Al unir sobre $O(s^2)$ celdas se paga $C_q s^{2/q}\le C_q B_s$. Aumentar el orden cubre todos los pedidos. En dos cajas $d,e$ la norma del supremo de las diferencias queda así acotada por $C_q B_s\sqrt{1+|e-d|}$, uniendo las dos referencias en el corte inicial por (3).

Sea $U_{de}$ el supremo de $\mathcal H_p/B_s$ sobre tramos que comienzan en $d$ y terminan en $e$ en ese bloque, sin otra restricción. La comparación con un equilibrio de precio $z$ en los mismos relojes da
$$
 \begin{aligned}
 \mathcal H_p(i,a;j,b)
   &\le Y_z(j,b)-Y_z(i,a)\\
   &\quad +(b-a)[V_M(z)-V_M(p)-(z-p)c']\\
   &\quad -(z-p)(j-i-c'(b-a)).
 \end{aligned}                                                     \tag{4}
$$
Vale simultáneamente por evolución desde el corte $a$ y la composición en el ambiente. Con $z=p+\operatorname{sgn}(e-d)/B_s$ las dos últimas líneas divididas por $B_s$ suman a lo sumo $C-|e-d|$ por (2), o por acotación directa de $V_M,C_M$ si $s$ es acotado. Luego para $e$ fijo
$$
       \left\|\left(\sup_d(U_{de}+|e-d|/2)\right)^+\right\|_q
                          \le C_q ,
$$
y análogamente para $d$ fijo. En efecto para niveles $l\ge 2C+1$ la probabilidad del exceso se acota, a orden $m>2q+2$, por
$$
      C_m\sum_d\frac{(1+|e-d|)^{m/2}}{(l+|e-d|)^m}
                                        \le C'_m l^{1-m/2}.
$$
El evento del supremo crudo depende sólo de los relojes. Los equilibrios auxiliares no se seleccionan en función del ganador. Para los supremos a extremos o tiempos no numerables se puede cortar primero en filas y enumerar las listas finitas de marcas. Las condiciones estrictas en los tiempos se agotan imponiendo márgenes cerrados decrecientes a cero. La cuenta creciente sobre radios de filas recupera todos los tramos. Los dos lados de cada marca también se alcanzan por aproximación o tomando los valores laterales.

## 4. Reunión de escalas

Tomamos $s=T2^{-k}$ hasta la última escala en $[1,2)$ y bloques de longitud $2s$ separados por $s$. Podemos prolongar el ambiente al final o restringir el último bloque a $[0,T]$. El supremo del control positivo de §3 sobre los bloques, niveles e índices terminales $e$, dividido en cada caso por $2^{k/100}(1+|e|)^\xi$, tiene todas las normas fijas uniformes. Basta unir a orden mayor que 100 usando que hay $O(2^k)$ bloques por nivel. Incluimos la versión con índice inicial fijo. Elegimos la menor escala con $s\ge b-a$, por lo que el tramo cabe en un bloque y $s/T\asymp\delta$. Se tiene
$$
   1+|e|\le C(R/R_s)(1+|y|),\qquad
   |e-d|\ge (R/R_s)|y-x|-1 .
$$
Al pasar a la escala $B$ el término positivo lleva potencia de $s/T$ al menos $\theta-1/100-2\Theta\xi>1/4$. El descuento lleva factor $(B_s/B)(R/R_s)=B/B_s\ge d\delta^{-\theta}$. El error de redondeo es $O(B_s/B)$. Esto prueba (1).

Para la versión de trayectoria, sea $D$ la oscilación indicada y cortemos en un instante a distancia al menos $D/2$ del valor transversal final. Si es la punta inicial basta (1). De otro modo aplicamos la cota a ambos tramos con la duración total en el mayorante y conservamos el descuento del segundo. Los términos positivos cuestan a lo sumo $2Z_T\delta^{1/4}(1+|y|+D)^\xi$. Como $\delta\le2$, se absorbe el aporte en $D^\xi$ con la mitad del descuento a costo de reemplazar $Z_T$ por un polinomio en $1+Z_T$. Para el peso inicial se usa el mismo argumento desde la otra punta. Los límites laterales evitan cualquier doble conteo en el corte. $\square$
