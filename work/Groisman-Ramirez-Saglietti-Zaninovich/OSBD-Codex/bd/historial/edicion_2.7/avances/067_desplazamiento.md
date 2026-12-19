# 067 · Tasa de déficit para una semilla con desplazamiento impuesto

14 de diciembre de 2026, versión 1. BD bilateral clásico en $\mathbb Z$, ley ordinaria de Poisson de tasa uno. Semilla cero en un sitio, resto inaccesible, precio $-\infty$ si falta el acceso y piso cero sólo en la lectura $H^+$. Usamos 001 v2 §1, 002 v2 §§1–4, 063 v1 §§3–4, 065 v1 y 066 v1. Todos los tiempos, orígenes, destinos y umbrales del enunciado son deterministas.

## 1. Resultado uniforme hasta el frente

Para $0\le c\le1$, $w\ge0$ y $J_r$ de 066, definamos
$$
                   K(c,w)=\inf_{r\ge0}J_r(w+r c).
 \tag{403}
$$
Sean $T\ge2$, $n$ entero con $|n|\le T$, $c=|n|/T$, $\ell(T)=\log(2+T)$. Se tiene
$$
 \begin{aligned}
   -C\sqrt{T\ell(T)}
      &\le \log\mathbb P\{H^+_{0,T}(0,n)\le wT\}
                              +T K(c,w)\\
      &\le C T^{5/6}\ell(T)^{1/6}.
 \end{aligned}
 \tag{404}
$$
La constante es uniforme en todos esos parámetros. $K$ es continua, no creciente en cada argumento y $1/v_0$-Lipschitz en $w$, con $v_0=v(0)$. En particular en sucesiones $|n|/T\to c$ y $w_T\to w$, con los parámetros de (404), el logaritmo de la probabilidad dividido por $T$ converge a $-K(c,w)$. Se puede usar desigualdad estricta para $w>0$. Para $c<1$ la tasa es positiva si y sólo si $w<g(c)$, y
$$
        K(c,0)=I(c),\qquad K(1,w)=0,\qquad
                         K(0,w)=(1-w/v_0)^+ .
 \tag{405}
$$
Aquí $I(a)=1-a+a\log a$ con $I(0)=1$. La tasa en el borde $c=1$ tiene en cuenta la posibilidad de falta de acceso. No se condiciona en la existencia de un camino.

Por reflexión basta $n\ge0$. Para una recta de precio $r$, el suceso $W_T(r;n)\le wT+rn$ impone el suceso de (404), pues en acceso la semilla es una de sus opciones y en inaccesibilidad $w\ge0$. El otro sentido en la escala exponencial requerirá caminos con **exactamente** el desplazamiento $n$.

## 2. Dualidad y la primera desigualdad

La continuidad de $K$ incluye la posibilidad de precios divergentes. Para cualquier $r>0$,
$$
     I(\min(1,c+w/r))\le J_r(w+r c)
                              \le I(\max(0,c-v_0/r)).
 \tag{406}
$$
Para la cota inferior se considera una combinación en la envolvente de 066 §1 con abscisa $\le w+rc$. Asignamos velocidad cero a la masa de silencio, de coste uno. Como $f_r(a)\ge ra$, la media de las velocidades es $\le c+w/r$ y la convexidad de $I$ da la cota. Para la superior, si $c\ge v_0/r$ se usa $f_r(c-v_0/r)\le r c$ y en otro caso el silencio. Así la convergencia de $J_r(w+rc)$ hacia $I(c)$ es uniforme en compactos al hacer $r\to\infty$. Por (401), la minimización en (403) se puede completar con el precio infinito para dar una función continua. La monotonía y la constante Lipschitz en $w$ siguen directamente de las de $J_r$. En $w=0$ y $c=1$ respectivamente obtenemos las dos primeras identidades de (405). En $c=0$, (383) y (399) dan $J_r(w)\ge J_0(w)$ para todo $r$. Para $c<1$, el precio infinito da coste positivo. Un precio finito da coste cero si y sólo si $w+rc\ge v(r)$, posible exactamente para $w\ge g(c)$ por la existencia de un precio de apoyo en el interior.

La primera desigualdad de (400) vale con una misma constante incluso para todos los $r\ge0$. En la prueba de 066 §2 basta usar el margen $v(q_i)d_i$ en la losa superviviente $i$, en lugar de $v_0 d_i$. En efecto $v(q_i)/(1+|q_i|)\ge1/2$ garantiza por (9) el mismo cálculo de probabilidad con constantes numéricas y $f_r(a_i)\ge v(q_i)$ conserva el coste total de 066 §3. El silencio y los alcances no dependían del precio. Usando el último párrafo del §1 y tomando el ínfimo en $r$ obtenemos la primera cota de (404).

## 3. Una losa utilizable desde muchos sitios

Para $T$ grande, sean
$$
 \begin{aligned}
       L&=\lfloor\sqrt{T/\ell(T)}\rfloor,\qquad
       k=\lceil L^{2/3}\rceil,\qquad D=100(k-1)L,\\
       \tau&=\lfloor L-C_1 L^{2/3}\rfloor,\qquad
       z_i=100 iL\qquad (0\le i<k).
 \end{aligned}
$$
Elegimos $C_1$ fijo grande como se precisa debajo. Para una losa ordinaria de duración $L$ usamos sitios de partida $x+z_i$, $0\le x\le n$ entero. Para cada $x,i$ sea $N(x+z_i)$ el alcance a la derecha en esa duración desde el punto indicado. Es Poisson de media $L$ y, por la ruta que avanza en las primeras marcas disponibles, el alcance truncado a $\tau$ se mide dentro de los $\tau$ sitios a la derecha de ese punto. Sea
$$
             M=\min\left(\tau,\min_{x,i}N(x+z_i)\right),
                 \qquad a=M/\tau .
$$
Así, cualquiera que sea $x$ y cualquier entero $0\le j\le M$, todos los premios de $x+z_i$ a $x+z_i+j$ son accesibles. No se pide independencia de los alcances y no se elige todavía el desplazamiento.

Para $0\le j\le\tau$ escribamos $F_i(x,j)$ para esos premios restringidos a radio $40L$ del sitio de partida respectivo, con piso al leer. Sean
$$
 \begin{aligned}
       P(j)&=(\tau+2)g(j/(\tau+2)),\\
       Z&=\max_{x,j}\left(P(j)-\frac1k\sum_{i=0}^{k-1}
                                    F_i(x,j)\right)^+ .
 \end{aligned}
$$
El máximo usa **todos** los $x,j$ indicados, sin condición sobre el acceso. Probaremos
$$
              \mathbb E\exp\{\tau I(a)+Z/v_0\}
                       \le\exp\{C(L/k+\ell(T))\}.
 \tag{407}
$$

Usamos (11) en duración $L$ con parámetro de error $u=A L^{1/3}$ y $A$ fijo grande. La duración erosionada allí es al menos $\tau+2$ si $C_1$ es suficientemente grande según $A$. La función $l g(j/l)$ es no decreciente en $l\ge j$ por su expresión dual y $v\ge0$. Por el cono de listas de 001 y (11),
$$
        \mathbb P(F_i(x,j)<P(j))\le C e^{-A L^{1/3}}+C e^{-d L}
$$
en cada lectura. Una ruta que salga del radio $40L$ y llegue al destino tendría que usar al menos $39L$ marcas. Como $P(j)\le L v_0$, eligiendo $A\ge4$ obtenemos
$$
       \mathbb E\exp\{(P(j)-F_i(x,j))/(k v_0)\}
                                \le 1+C e^{-L^{1/3}}.
 \tag{408}
$$
Para $x,j$ fijos, las $k$ cajas de esta estimación son disjuntas.

En $M=m<\tau$ hay al menos un sitio de partida $z$ del mínimo con $N(z)=m$. La probabilidad de esta condición es
$$
         \le e^{-L I(m/L)}\le e^{-\tau I(m/\tau)}.
$$
La primera cota es Chernoff para Poisson y la segunda se sigue de $L\ge\tau$ y la monotonía de $I$. La condición se mide en $[z+1,z+\tau]$, por lo que para **cada** elección fija $x,j$ toca a lo sumo una caja de (408). Desechamos esa caja a coste $e^{L/k}$ por no negatividad y multiplicamos (408) en las otras, independientes también de la condición sobre $z$. El coste $\exp(\tau I(m/\tau))$ queda cancelado. Para $M=\tau$ se usa $I(1)=0$ y se descarta la condición entera. Para cubrir la parte positiva se suma también el caso del exponente de premio cero. La unión sobre $m,z,x,j$ cuesta sólo un polinomio en $T$. Con esto se prueba (407), incluido el precio de elegir las posiciones después de observar los relojes.

## 4. Pagar una pérdida con los alcances

Consideremos $J\ge0$ losas centrales de duración $L$, con $J L\le T$, y supongamos que todos los sitios $z_i$ se alcanzan desde el origen al comienzo y desde todos los $n+z_i$ se alcanza el destino $n$ al final. Estos dos requisitos son para los intervalos exteriores, con las esperas que hagan falta. Si $J=0$ no necesitaremos ninguna conexión. Usamos subíndices $b=1,\ldots,J$ para $M_b,a_b,Z_b$. Afirmamos que en el suceso de (404) necesariamente
$$
       T K(c,w)\le T-J\tau+\sum_{b=1}^J
                 \{\tau I(a_b)+Z_b/v_0\}+C J .
 \tag{409}
$$

Si $\sum_b M_b<n$, la media de las velocidades $a_b$ con pesos $\tau/T$ y de cero con peso $1-J\tau/T$ es menor que $c$. La convexidad de $I$ y $K(c,w)\le I(c)$ ya dan (409). Si $J=0$ basta $K\le1$. En los demás casos resolvemos la optimización finita
$$
       V=\max\left\{\sum_{b=1}^J \tau g(d_b):
          0\le d_b\le a_b,\ \sum_b\tau d_b=n\right\}.
$$
Se tiene
$$
        V=\inf_{r\ge0}\left\{\sum_{b=1}^J \tau f_r(a_b)-r n\right\}.
 \tag{410}
$$
La desigualdad de izquierda a derecha es inmediata. Visto como función del desplazamiento real total en $[0,\sum M_b]$, el máximo es cóncavo, no creciente y semicontinuo superiormente por compacidad. Para un total interior se usa un soporte de pendiente $-r\le0$. Al maximizar el premio más $r$ por el desplazamiento se separan las losas y se obtiene igualdad. En cero sirve $r=0$. En el total máximo, en cada losa $\lim_{r\to\infty}(f_r(a_b)-r a_b)=g(a_b)$, por continuidad y porque un maximizador de $g(d)+rd$ en $[0,a_b]$ debe tender a $a_b$. Esto prueba (410) también cuando el precio óptimo no es finito.

Para un maximizador elegimos enteros $j_b$ entre el piso y el techo de $\tau d_b$ con suma $n$, redondeando hacia arriba tantos términos fraccionarios como sea necesario. Como $M_b$ es entero, $0\le j_b\le M_b$. Se cumple
$$
                         P(j_b)\ge\tau g(d_b)-C .
$$
En efecto para $d_b\ge1/2$, $j_b\le\tau d_b+1\le(\tau+2)d_b$ y usamos la monotonía de $g$. Para $d_b<1/2$ utilizamos que $g$ es Lipschitz en $[0,3/4]$ y la discrepancia de direcciones es $O(1/\tau)$.

Con $x_b=\sum_{a<b}j_a\in[0,n]$, la elección del mínimo en §3 garantiza acceso en todas las losas desde $x_b+z_i$ a $x_b+j_b+z_i$ para todos los índices $i$. Los premios irrestrictos dominan entonces a los restringidos con piso. Cada índice da una trayectoria conectada entre los dos extremos físicos. El máximo domina el promedio y, por tanto,
$$
       H_{0,T}(0,n)\ge\sum_b(P(j_b)-Z_b)
                             \ge V-CJ-\sum_b Z_b .
$$
Por (410), para todo $\epsilon>0$ existe un precio $r\ge0$ tal que en el suceso considerado
$$
          \frac{\tau}{T}\sum_b f_r(a_b)
                   \le w+rc+\epsilon+\frac{CJ+\sum_b Z_b}{T}.
$$
Esta combinación, completada con el punto de silencio de masa $1-J\tau/T$, es admisible en 066 §1. Por (401) a precio fijo se tiene
$$
      J_r(w+rc)
       \le 1-J\tau/T+\frac{\tau}{T}\sum_b I(a_b)
                    +\frac{1}{v_0}\left(\epsilon+\frac{CJ+\sum_b Z_b}{T}\right).
$$
Tomar el ínfimo en (403) y bajar $\epsilon$ a cero prueba (409). En particular, el precio introducido para leer el coste se puede elegir **después** de los desplazamientos sin hacer una unión de eventos sobre precios.

## 5. Las dos paradas y la suma

Desde cero a tiempo cero hacemos una exploración monótona hasta $D$ a la derecha, en duración $U$. Cuando $U<T$ exploramos desde $n$ a tiempo $T$ hacia atrás hasta alcanzar $n+D$, también hacia la derecha en la orientación de la exploración, en duración $V'$. Completamos $V'$ con auxiliares si no basta el tiempo restante y la generamos en auxiliares si $U\ge T$. Como en 062 §2,
$$
     S=U+V'\ \text{tiene ley }\operatorname{Gamma}(2D,1),
                    \qquad
     \mathbb E e^{S\wedge T}\le(1+T)^{2D}.
$$
Para la última desigualdad se trunca cada exponencial de la suma a $T$. Los dos alcances usan $D$ saltos, en la marca del sitio nuevo en la ida y en el que se deja en la exploración hacia atrás. En $S<T$ todos los sitios requeridos por §4 están conectados por los tramos exteriores y las esperas. El intervalo abierto restante, condicionalmente en lo expuesto, tiene relojes ordinarios al aplicar Markov fuerte en cada una de las dos orientaciones en sucesión. No se recobran marcas de corte en las losas centrales.

Tomamos $J=\lfloor (T-S)^+/L\rfloor$ y cubrimos el sobrante con espera. En el fallo $S\ge T$ basta $J=0$. Como
$$
            T-J\tau\le S\wedge T+L+J(L-\tau),
$$
Markov exponencial en (409), usando (407) condicionalmente en los accesos y la independencia temporal de las losas, da
$$
 \begin{aligned}
   \log\mathbb P\{H^+_{0,T}(0,n)\le wT\}+T K(c,w)
      &\le 2D\log(1+T)+L\\
      &\quad+C(T/L)(L^{2/3}+L/k+\ell(T)).
 \end{aligned}
$$
Con $D\le C L^{5/3}$ y la elección de $L$ resulta la segunda desigualdad de (404). En tiempos acotados alcanza $K\le1$. Para $w>0$ el paso a desigualdad estricta en el límite usa un umbral fijo menor y luego la continuidad en $w$.
