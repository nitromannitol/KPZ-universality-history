# 071 · Error de las tasas hasta el frente

14 de diciembre de 2026, versión 1. BD bilateral lateral, relojes ordinarios de tasa uno en la recta, semilla de precio cero sólo en cero. Usamos 001 v2 §1, 002 v2 §§1,4, 003b v2 §2, 010 v2 §1, 013 v2 §3, 015 v2 §2 y 065–070 v1. Retomamos las adendas C de 065 y A de 067 sobre las losas. Para uniformar hasta el frente cambiamos el precio de ensayo en función de la posible erosión de la duración. El argumento no requiere acotar $R(1-)$.

## 1. Resultado

Sea $T\ge2$, $F=H^+_{0,T}(0,n)$ con piso cero sólo al leer, $c=|n|/T\le1$, $\ell(T)=\log(2+T)$. Para todo $w\ge0$,
$$
     \log\mathbb P(F\le wT)+T K(c,w)
                   \le C T^{3/4}\ell(T)^{1/4}.
 \tag{433}
$$
La constante es uniforme. Si $c\le b<1$ con $[0,d_b]\subset\mathcal I$ y $d_b$ de (425), la cota es $C_b T^{3/4}$. Hay además $c_0>0$ tal que en $\delta\le c\le c_0$, para $\delta>0$ fijo, la cota es $C_\delta T^{3/4}\ell(T)^{-1/4}$. Las mismas mejoras se aplican al miembro superior de (417), uniformemente en $\lambda\ge0$, integrando como en 069 §1. En (421) y (423) se puede sustituir $E_T$ por cualquiera de las cotas aplicables al compacto en cuestión, siguiendo las mismas pruebas de 069 §§2–3. En particular en (432) basta $u$ grande frente a la escala correspondiente.

## 2. Un precio que tolere el error

Supongamos $0<c<1$, pongamos $\rho=1-c$ y sea $c\le d\le d_c$. La representación $d_c=\int_0^1 c^u\,du$ y la tangente de $c^u$ en uno dan $d_c\le1-\rho/2$. Sea $k$ entero grande y $\epsilon>0$ pequeño fijo. Si $k\rho^2\ge C_\epsilon$, existe una última solución en $[0,\rho/4]$ de
$$
             1+R(d+t)=\epsilon k t,\qquad q=R(d+t).
 \tag{434}
$$
En efecto por $v(q)\ge q$ y $g\le v_0$ se tiene $0\le R(z)\le v_0/(1-z)$ para $0\le z<1$, y $R$ es continua. A partir de la última solución $1+R(d+s)\le\epsilon k s$ hasta $\rho/4$. También $q\rho\le4v_0$.


Para este $q$ hay $0\le\lambda\le1/v_0$ tal que
$$
     K(c,w)\le\chi_q(\lambda)-\lambda(w+qc),\qquad
                      \lambda(1+q)^2\le C .
 \tag{435}
$$
En efecto si $J_q(w+qc)>I(c)$ aumentamos el argumento hasta un valor donde haya igualdad. En otro caso se mantiene el argumento. En él tomamos un maximizador de (399). Por $K\le I(c)$, (403) y monotonía en el argumento, la primera desigualdad queda probada. Una combinación óptima a ese argumento tiene coste a lo sumo $I(c)$, así que debe usar un parámetro $a\ge c$ en la curva de 066. Dicho punto minimiza $I(a)+\lambda f_q(a)$ por igualdad de soporte. Fijemos $M=6v_0+2$. Si $q>2M$, poniendo $a'=1-M/q$,
$$
       f_q(a)-f_q(a')\ge qc-v_0-q a'\ge M-5v_0 .
$$
Luego $\lambda(M-5v_0)\le I(a')\le C/q^2$ por Taylor. Para $q\le2M$ ya basta $\lambda\le1/v_0$. Así se obtiene (435) con constante independiente de $\epsilon$.

## 3. Losas y dos elecciones de lado

Usamos los relojes centrales de 067 §§3–5 con parámetros enteros $L,k$ a elegir y $D=100(k-1)L=o(T)$. Por reflexión suponemos $n\ge0$. En una preparación a la derecha en los dos extremos se conectan los sitios $z_i=100iL$ desde el origen y $n+z_i$ hacia el destino para $0\le i<k$. Si $S$ es el tiempo total usado, con auxiliares al agotar el tiempo como en 067 §5, se tiene $\log\mathbb E e^{S\wedge T}\le 2D\log(1+T)$.

También podemos preparar en cada extremo el primer lado que alcanza $D$. En este caso
$$
        \log\mathbb E e^{S\wedge T}\le C D+\ell(T).
 \tag{436}
$$

En efecto en la ida se usa el mínimo de dos tiempos independientes de ley gamma de parámetros $D,1$, acotado por la semisuma, con momento de orden exponencial uno a lo sumo $4^D$. En la vuelta hay una primera marca común de coste a lo sumo $1+T$ tras truncar su espera. Sigue el mínimo para $D-1$ en vez de $D$. Se explora primero la ida y después la vuelta con las extensiones auxiliares a falta de tiempo. Las independencias se obtienen por Markov fuerte en cada sentido en sucesión. Cuando $S<T$ se ordenan los dos conjuntos de sitios de izquierda a derecha. Emparejados según ese orden, el desplazamiento común que falta es $n'\in\{n-D,n,n+D\}$. Esta variante sólo se usará si $c$ está separado de cero. Si $n'>T$, entonces $T K(c,w)\le CT(1-c)^2\le C D$. En los demás casos, por (413), el cambio de $T K$ a dirección $n'/T$ cuesta $O(D)$.

Condicionalmente en la preparación, en $S<T$ las $J=\lfloor(T-S)/L\rfloor$ losas internas de duración $L$ conservan su ley ordinaria independiente. El tiempo sobrante se cubre con espera. Traslademos el primer sitio del conjunto inicial a cero y, sólo durante el cálculo central, llamemos $n,c$ al desplazamiento pendiente y su cociente por $T$. Si $S\ge T$ usamos directamente $T K\le T$ en la dirección original. Siempre $T-JL\le S\wedge T+L$.

En cada losa $b$ tomamos el alcance mínimo $M_b$ de 067 §3 para partidas $x+z_i$ a todo $0\le x\le n$ entero, truncado ahora a $L$. Escribamos
$$
    a_b=M_b/L,\qquad A_b=L I(a_b),\qquad
             C_*=(T-JL+\textstyle\sum_b A_b)/T .
$$
Si $C_*\ge I(c)$ basta $K\le C_*$. Si $C_*<I(c)$ se puede tomar $d\in[c,d_c]$ con $\sum_b L u_b=n$, $u_b=\min(a_b,d)$, por la tangente de §1 de 070 con el tiempo sobrante en silencio. En $c=0$ sirve $d=0$.

Redondeamos $L u_b$ a enteros $j_b$ con suma $n$, usando pisos y suficientes techos de valores fraccionarios. Se tiene $j_b\le M_b$ y todos los accesos son posibles. Sea $F_{bi}(x,j)$ el premio con piso de la losa, entre $x+z_i$ y $x+z_i+j$, en radio $40L$ de la partida. Para $x_b=\sum_{l<b}j_l$ la concatenación de 067 §4 da
$$
     \sum_b\frac1k\sum_i F_{bi}(x_b,j_b)\le F.
$$
Aunque se usen pisos en las cajas, los premios sin restricción tienen acceso y dominan los términos individuales. En $F\le wT$, por las combinaciones de (394), para el precio de (435) queda
$$
  T K(c,w)\le T-JL+\sum_b
    \left[A_b+\frac{\lambda}{k}\sum_i
         (L f_q(a_b)-q L u_b-F_{bi}(x_b,j_b))\right].
 \tag{437}
$$
En efecto acotamos $T\chi_q(\lambda)$ usando los $a_b$ con pesos $L$ y el silencio con peso $T-JL$, y restamos $\lambda(wT+qn)$. Esta fórmula sigue siendo válida con $q=R(d)$ y un maximizador de (399) en $w+qc$ por (403).

## 4. Estimación uniforme incluso para precios grandes

En este apartado $c$ original está separado de cero. Usamos (436) y
$$
      L=\lfloor\sqrt{T\ell(T)}\rfloor,\qquad
      k=\left\lceil\sqrt{L/\ell(T)}\right\rceil .
$$
Seguimos con la dirección trasladada de §3. Si $k(1-c)^2<C_\epsilon$, basta $T K\le T I(c)\le C_\epsilon T/k$ por (418) y su prueba. En otro caso usamos (434)–(435). Con $u=\min(a,d)$ para $a\in[0,1]$,
$$
      0\le f_q(a)-q u-g(u)\le qt .
$$
En efecto el maximizador se puede tomar en $\min(a,d+t)$ y $g$ es no creciente. Por (434)–(435), $\lambda qt\le C_\epsilon/k$.


Para una caja fija, suprimiendo índices, con $0\le j\le L$, definamos $Y$ como el ínfimo de los $y\in[0,1]$ tal que
$$
        F_i(x,j)\ge G(L(1-y),j),
$$
dando valor cero al requisito cuando $j>L(1-y)$ o $y=1$. La condición es monótona en $y$. Existen $A,b_1>0$ numéricos tales que para $y_0=A\sqrt{\ell(T)/L}\le y\le1$,
$$
                 \mathbb P(Y>y)\le C e^{-b_1 L y^2}.
$$
En efecto para $y$ menor que una constante pequeña usamos (11) con parámetro $u'$ múltiplo pequeño de $L y^2$ y elegimos $A$ grande. El error del cono de 001 es exponencial en $L$. Para los $y$ restantes se puede disminuir $b_1$ por monotonía.

Si $|j-Lu|\le1$ y $Y\le\rho/32$, pongamos $s=4(Y+1/L)$. Se puede tomar $s\le\rho/4$ para $T$ suficientemente grande. Como $u\le d\le1-\rho/2$, se tiene $j/(L(1-Y))\le d+s<1$ y se puede usar continuidad al tomar el ínfimo anterior. Por concavidad y monotonía,
$$
   \lambda(L g(u)-F_i(x,j))
     \le C\lambda L s(1+R(d+s)).
$$
Si $s\le t$ el miembro derecho es $\le C_\epsilon L/k$ por (434)–(435). Si $s>t$ es $\le C\epsilon k L s^2$ por la elección del último cruce. La constante en esta última cota es independiente de $\epsilon$. Cuando $Y>\rho/32$ usamos $\lambda g(u)\le1$ y $k\rho^2\ge C_\epsilon$, aumentando $C_\epsilon$ para que $1\le\epsilon k Y^2$.

Fijando $\epsilon$ suficientemente pequeño y usando $k y_0^2\le C/k$ obtenemos, para todas esas elecciones simultáneamente,
$$
   \lambda(L f_q(a)-q L u-F_i(x,j))
              \le C L/k+k V_i(x,j),\qquad
   V_i(x,j)=\tfrac12 b_1 L Y^2{\bf1}_{Y>y_0}.
 \tag{438}
$$
Se tiene $\mathbb E e^{V_i(x,j)}\le C$ por integración. También la izquierda de (438) se acota por $C L$ por no negatividad del premio y (435). Esto importa al pagar la probabilidad del alcance mínimo.

En cada losa, para $0\le x\le n$, $0\le j\le L$, permitamos elegir la fila que se omite según el testigo del alcance mínimo. Tomemos
$$
             Z_b=\max_{x,j}\min_{i_0}\sum_{i\ne i_0}V_i(x,j).
$$
La estimación de la suma de premios en (437) vale para cada omisión por (438) y la cota $C L$ para la fila omitida. Así en $F\le wT$,
$$
  T K(c,w)\le T-JL+\sum_b (A_b+C L/k+Z_b),\qquad
        \log\mathbb E e^{A_b+Z_b}\le C(k+\ell(T)).
 \tag{439}
$$
La primera cota incluye $C_*\ge I(c)$. Para la segunda, en $M_b=m<L$ la condición testigo de 067 §3 tiene probabilidad $\le e^{-L I(m/L)}$ y toca a lo sumo una caja para cada $x,j$ fijo. Se usa esa omisión en el mínimo y la independencia de las otras cajas. Para $m=L$ basta cualquier omisión y $I(1)=0$. La unión sobre testigos, $m,x,j$ cuesta un polinomio. Así no se hizo ninguna unión sobre precios aleatorios.

Aplicamos Markov exponencial de parámetro uno, condicionalmente en la preparación y después integrando (436). En los casos triviales de §3 o del comienzo de §4 se usa la cota determinista correspondiente en el mismo momento. El coste total, incluyendo el desplazamiento de las partidas, es
$$
         C\{D+L+T/k+(T/L)(k+\ell(T))\}
                          \le C' T^{3/4}\ell(T)^{1/4}.
$$

## 5. Cuando bastan direcciones en el interior de $\mathcal I$

En un compacto $0<c_1\le c\le b$ con $[0,d_b]\subset\mathcal I$, ampliamos ligeramente el intervalo de direcciones para (436) y tomamos $h$ fijo mayor que los nuevos $d_c$, con $[0,h]\subset\mathcal I$. Esto es posible por continuidad y monotonía de $d_c$ y apertura de $\mathcal I$. Usamos $L=\lfloor\sqrt T\rfloor$, $k=\lceil\sqrt L\rceil$ y $q=R(d)$ en (437). Ahora $f_q(a_b)=g(u_b)+q u_b$, $j_b/L\le h$ y $L g(u_b)\le L g(j_b/L)+C$.


Definamos
$$
      Z_b=\max_{x,j:\, j\le h L}
         \left(L g(j/L)-\frac1k\sum_i F_{bi}(x,j)\right)^+
$$
con las mismas partidas de §3. Por (74), (84) y el error del cono, para $p=1/(k v_0)$ o $2/(k v_0)$ y las elecciones de $k$ aquí y debajo,
$$
  \log\mathbb E\exp\{p(L g(j/L)-F_{bi}(x,j))\}
                \le C(p\sqrt L+p^2 L/\ell(L)+e^{-d' L}).
$$
En efecto se usa (74) con exponente $1/4$ y el término de fallo de la caja es $\le C e^{p v_0 L-d L}$. En (437) basta añadir $C+Z_b/v_0$ a $A_b$. Al estimar $\mathbb E\exp(A_b+Z_b/v_0)$, fijados el testigo y $x,j$ acotamos por $L/k$ la contribución de la única fila que puede tocarlo. El producto en las demás y la unión polinómica, incluyendo exponente de premio cero, dan
$$
       \log\mathbb E e^{A_b+Z_b/v_0}
           \le C\{\ell(T)+L/k+\sqrt L+L/(k\ell(L))\}\le C'\sqrt L.
$$
Por la suma de §4 el coste es $O(D+L+T/\sqrt L)=O(T^{3/4})$.

## 6. Direcciones pequeñas, incluido cero

Elijamos $c_0>0$ de modo que para $c\le2c_0$ se pueda usar $h$ como en §5 y, para todo $q\le R(d_{2c_0})$,
$$
      f_q(a)\ge v(q)(1-I(a)/2)\qquad(0\le a\le1).
$$
Esto se demostró al probar (427). Usamos los mismos $Z_b$ de §5. En $C_*< I(c)$, sumando la última cota a precio $q=R(d)$ y usando los redondeos y la concatenación obtenemos
$$
    v(q)\big(JL-\tfrac12\textstyle\sum_b A_b\big)
                   \le w T+qn+C J+\sum_b Z_b
$$
en el suceso estudiado.

Por (427) e incluyendo el otro caso,
$$
      T K(c,w)\le T-JL+C J+
            \max\left\{\sum_b A_b,\ \sum_b(A_b/2+Z_b/v_0)\right\}.
 \tag{440}
$$
Tomamos $k=\lceil\sqrt L/\ell(L)\rceil$. La unión sobre los testigos da $\log\mathbb E e^{A_b}\le C\ell(T)$. La estimación de §5 con $p=2/(k v_0)$ y el producto completo de cajas sin omitir ninguna dan $\log\mathbb E e^{2Z_b/v_0}\le C\sqrt L$. Se aplica Cauchy para la segunda opción de (440) y se suman las dos cotas exponenciales.

En $0\le c\le c_0$ elegimos la preparación a la derecha de §3 y $L=\lfloor\sqrt T\rfloor$. El coste es $O(D\ell(T)+L+T/\sqrt L)=O(T^{3/4})$. En $\delta\le c\le c_0$ usamos (436) y $L=\lfloor\sqrt{T\ell(T)}\rfloor$. El coste resulta $O_\delta(D+L+T/\sqrt L)=O_\delta(T^{3/4}\ell(T)^{-1/4})$. Aquí se aplicó (440) en la dirección trasladada, aún entre cero y $2c_0$ a tiempo grande. Junto con §§4–5 esto prueba todo lo anunciado, ampliando constantes para tiempos acotados por $K\le1$.
