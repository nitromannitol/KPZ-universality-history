# 033 · Transferencia a semilla sin cota cuadrática inferior

14 de diciembre de 2026, versión 2. BD bilateral lateral en la recta, tasa uno. Se usan 001 v2 §§1–2, 002 v2 §1, 010 v2 §1, 013 v2 §3, 015 v2 §2, 025 v2, 030–032 v1. La semilla tiene altura inicial cero en $x$ y $-\infty$ fuera. Se usa $H^+=\max(0,H)$ sólo en la lectura, con los extremos enteros y el horizonte deterministas, bajo la ley ordinaria. Para comparar los extremos se introduce una pendiente distinta en cada lado del problema invertido. Se eligen en lugares de curvatura superior controlada a partir de la masa de intervalos grandes.

## 1. Escala, intervalos y conclusión

Fijamos como en 031 un compacto de pendientes $K$ con un margen en $K'$ donde se dispone de (168). Por reflexión incluimos también los compactos reflejados. En particular esto no requiere hipótesis adicionales si $K$ está separado de cero. Escribamos $r\in K$, $c\in\partial v(r)$, $L=\log(2+T)$ y $\mu=v''$ en el sentido de medidas. Para $M\ge1$ pongamos
$$
 h=(L^3/(MT))^{1/3},\qquad B=L^3/h=TMh^2.
$$
Inicialmente suponemos
$$
          B\le\sqrt T,\qquad
          \mu([r-u,r+u])\le M u\quad\text{para todo }u\ge h .
 \tag{188}
$$
Se trabaja a $T$ suficientemente grande según los compactos. Para ambos signos definimos $\delta_\pm>0$ y $\delta,Q$ por
$$
 \begin{aligned}
     v(r\pm\delta_\pm)-v(r)\mp c\delta_\pm &=B/T,\\
           \delta=\max(\delta_+,\delta_-),\qquad Q&=B/\delta .
 \end{aligned}
$$
En cada lado el error de tangencia es continuo y estrictamente creciente localmente a partir de cero, por convexidad estricta y el apoyo elegido. A distancia $h$ es a lo sumo $M h^2$ por (188). Por (185) y $B/T\le T^{-1/2}$, las dos raíces existen en un entorno fijo interior y
$$
          h\le\delta_\pm\le C (B/T)^{1/3} L^2
                  \le C T^{-1/6}L^2,\qquad
          Q\le B/h=B^2/L^3\le T/L^3 .
 \tag{189}
$$
Para la inversión de (185) basta usar $\ell(1/\delta_\pm)\le C L$ pues $\delta_\pm\ge h\ge L^3/\sqrt T$. Se tiene también $Q\ge T^{1/3}$ para $T$ grande por $B\ge T^{1/3}L^2$ y $\delta\le1$.

Para $n=y-x$ con $|n-cT|\le Q/64$ y cada $s\ge1$ fijo, afirmamos
$$
 \begin{aligned}
       \|H^+_{0,T}(x,y)-(Tv(r)-rn)\|_s&\le C_s B,\\
       \operatorname{Var} H^+_{0,T}(x,y)&\ge c_1 T/Q .
 \end{aligned}
 \tag{190}
$$
Las constantes no dependen de $M$ ni de la razón entre las dos longitudes $\delta_\pm$. Por el margen de los compactos y (189), $n/T$ está en un compacto fijo de $\mathcal I$. El centro de (190) es positivo, pues $g$ es estrictamente positivo en compactos interiores por concavidad, paridad y $g(0)>0$. Además $Tv(r)-rn\ge Tg(n/T)$.

## 2. Un precio afín con un origen próximo

Sea $\sigma$ el signo del lado más largo y $z=r+\sigma\delta/2$. Para $u\in[\delta/4,3\delta/4]$ todas las subpendientes en $r+\sigma u$ están a distancia $\le4 B/(T\delta)$ de $c$. Se acota la derivada lateral del error de tangencia en $u$ por su secante hasta $\delta$. Aplicamos (182) con centro $z$, dirección $c_z\in\partial v(z)$ y paso $\delta/4$, ampliando apenas el compacto de centros dentro del margen. La masa del intervalo está acotada por $8B/(T\delta)$ y $L^3/\delta\le B$. Por tanto
$$
             \|W_T(z;y)-Tv(z)\|_s\le C_s B.
$$
Además, salvo probabilidad $\le C_s a^{-s}$, para cualquier $a\ge1$ todos sus orígenes óptimos $i$ cumplen $|i-x|\le C a Q$ por la localización de (182), $T|c-c_z|\le4Q$ y la hipótesis en $n$. A pendiente $r$, (182) con paso $h$ y (188) dan la misma cota de fluctuación $C_s B$. De aquí ya se sigue la cota para la parte positiva en (190), por $H+rn\le W_T(r;y)$ en el acceso.

Para la otra parte basta controlar el coste de imponer el sitio exacto $x$ en lugar del origen $i$ seleccionado a precio $z$. Lo hacemos simultáneamente en todos los sitios de esa ventana.


## 3. Dos comparadores para la lectura invertida

Pongamos $p=-r$, $c_0=-c$ y $\rho(q)=v(q)-v(p)-c_0(q-p)$. Por paridad las longitudes del subnivel de $\rho$ son $\delta_-,\delta_+$ en el orden opuesto y (188) vale en $p$. Fijemos $1\le a\le d_0/\delta$ con $d_0$ pequeño según el margen de los compactos. En cada uno de los intervalos $q=p\pm\lambda$, $\lambda\in[a\delta,2a\delta]$, hay un punto con $M(q)\le C M$ para la función maximal de (179), incluido el sumando uno. Para radios $u\ge a\delta$ basta (188) a radio $3u$ en $p$. Para radios menores se usa la medida restringida a $[p-3a\delta,p+3a\delta]$, de masa $\le 3Ma\delta$. La prueba de (179) por intervalos disjuntos da longitud de supernivel a altura $C M$ menor que $a\delta$ si $C$ es suficientemente grande. Elegimos determinísticamente una pendiente $q$ por lado.

Se tienen, para $c_q=v'(q)$, $G=\rho(q)$ y $b=TG/B$,
$$
              b\ge a,\qquad |c_q-c_0|\le C\sqrt{M G}.
 \tag{191}
$$
En efecto el error de tangencia en ambos lados a distancia $\delta$ es al menos $B/T$. La convexidad da el primer resultado. Para el segundo, la derivada en $q$ existe por la maximal finita. Si $e=|c_q-c_0|>0$, la derivada unilateral entre $q$ y $p$ dista de $c_0$ en al menos $e/2$ en el tramo de longitud $e/(2CM)$ adyacente a $q$, usando la cota de la maximal allí centrada. El tramo cabe porque $e\le CM\lambda$. Integrar da $G\ge e^2/(4CM)$.

Sea $\tau$ la última marca del destino original $y$ y pidamos $\tau\ge T-Q/64$, pagando probabilidad $e^{-Q/64}$. En esa condición,
$$
                     |x-y-c_0\tau|\le Q/32.
$$
Condicionalmente en $\tau$, el ambiente anterior invertido de (54) es ordinario de duración $\tau$. Para cada uno de los dos $q$ de arriba, iniciemos un equilibrio de esa pendiente en la losa invertida, independiente de los relojes, con alturas iniciales $g_i^q$, y sean $g_i^q(\tau)$ las finales. No se requiere independencia entre los dos ensayos. En el punto de referencia $x$, por (180) y (168),
$$
 \begin{aligned}
  &\|g_x^q(\tau)-g_y^q-(\tau v(q)-q(x-y))\|_s\\
  &\qquad\le C_s\left[B+
           \sqrt{1+Q+T|c_q-c_0|}\,L^{3/2}\right]\le C_s B b^{1/4}.
 \end{aligned}
 \tag{192}
$$
La primera cota compara $y$ con la referencia $x-\lfloor c_q\tau\rfloor$ del tránsito. La segunda usa (189), (191) y $T\sqrt{M G}=TMh\sqrt b=B^2\sqrt b/L^3$.

Sea $u$ un posible origen del comparador estacionario hacia $x$. En el lado equivocado, $(q-p)(u-y)\ge0$, su precio descontando $g_y^q$ está acotado por
$$
       \widehat W_\tau(p;x)-p(x-y)+
        \sup_{l\ge0}\big(|g_{y\pm l}^q-g_y^q\pm ql|-\lambda l\big),
$$
con el signo de $q-p$. Por (182) en $p$ y paso $h$ a horizonte $T$, $\widehat W_\tau(p;x)-\tau v(p)$ tiene norma $s$ a lo sumo $C_s B$. El supremo tiene norma $s$ a lo sumo
$$
                 C_s\lambda^{-1}\ell(1/\lambda)^3\le C_s B .
 \tag{193}
$$
Para justificarlo tomemos $m=\lceil\lambda^{-2}\ell(1/\lambda)^3\rceil$. Hasta $m$ se aplica (168). En $2^k m\le l\le 2^{k+1}m$ la norma $2s$ del máximo sin descuento es a lo sumo $C_s 2^{k/2}(1+k)^{3/2}\sqrt m\,\ell(m)^{3/2}$. Sólo contribuye si supera $\lambda 2^k m$. Se aplica Hölder con orden $2s$ y Markov con orden arbitrariamente alto a ese evento, usando de nuevo (168) y $\lambda\sqrt m\ge c'\ell(m)^{3/2}$. La serie resultante en norma $s$ converge con el coste de (193). Se ha usado $\lambda\ge h$ y se toma $2d_0<1$.


La diferencia de los centros del máximo y del mayorante del lado equivocado satisface
$$
         \tau G-(q-p)(x-y-c_0\tau)\ge bB/2
$$
pues $\lambda\le2a\delta$ y $\delta Q=B$. Por (192)–(193) y Markov a orden alto, salvo fallo de probabilidad $\le C_s a^{-s}$, todos los óptimos hacia $x$ del comparador de pendiente $q$ nacen en el lado $(q-p)(u-y)<0$. El control es uniforme en los valores de $\tau$ admitidos y vale para los dos comparadores juntos mediante unión.

## 4. Imponer el origen mediante cruce

Escribamos $\widehat h_j=\widehat H_{0,\tau}(y,j)$. Pedimos $\widehat h_x$ finita, pagando $Ce^{-b_0 T}$ condicionalmente en $\tau$ por (10), ya que la dirección está en un compacto interior. Para $j\le x$ comparemos un camino de $y$ a $j$ con un óptimo hacia $x$ del comparador $q>p$, que parte a la izquierda de $y$. Las dos trayectorias se cruzan y se pueden intercambiar sus continuaciones. Para $j\ge x$ se usa el comparador $q<p$. En ambos casos,
$$
       \widehat h_j-\widehat h_x
                  \le g_j^q(\tau)-g_x^q(\tau).
$$
Si el primer premio es $-\infty$ la desigualdad es automática. Los dos gradientes finales de comparación tienen marginales de equilibrio en toda la recta. Para $|j-x|\le C a Q+1$, por (168) la oscilación de cada uno de esos dos perfiles respecto de su pendiente tiene norma $s$ a lo sumo $C_s\sqrt{aQ}\,L^{3/2}\le C_s\sqrt a\, B$, pues $aQ$ es polinómico en $T$ por (189). No se condiciona esa cota en los cruces. Con $\lambda\le2a\delta$, el máximo en ese rango de
$$
               \widehat h_j-\widehat h_x+p(j-x)
$$
está acotado por $C'a^2 B$ salvo fallo $\le C_s a^{-s}$ usando un momento suficientemente alto.

Por (54), $H(x,y)\ge\widehat h_x+1$ y cada $H(i,y)$ usa sólo los sitios $j$ vecinos de $i$ o el propio $i$, en el mismo ambiente. Con $p=-r$ y $|z-r|=\delta/2$, se obtiene simultáneamente en $|i-x|\le C a Q$
$$
                 H(i,y)-H(x,y)-z(i-x)\le C'' a^2 B .
$$
En esta desigualdad y hasta el fin de la nota $H(i,y)=H_{0,T}(i,y)$. Por §2 hay un origen óptimo de la recta $z$ en esa ventana salvo la misma cota de fallo. Usar su precio y retirar el condicionamiento en $\tau$ da
$$
 \mathbb P\{H(x,y)=-\infty\ \text{o}\
     H(x,y)<Tv(r)-rn-C_2 a^2 B\}\le C_s a^{-s}
                 \quad (1\le a\le d_0/\delta).
 \tag{194}
$$
En efecto $W_T(z;y)\ge Tv(z)-aB$ fuera de la excepción de §2, y $Tv(z)-zn\ge Tv(r)-rn-|z-r||n-cT|$. No se ha usado independencia entre las lecturas de la losa original y de la invertida.

Se integra (194) a orden arbitrariamente alto hasta $a=d_0/\delta$. Este extremo crece al menos como una potencia de $T$ por (189). En el resto basta la cota determinista $C T$ para la parte negativa de la desviación de $H^+$ respecto del centro y la estimación de fallo en dicho extremo, con $s$ aumentado. Junto con la parte positiva de §2 queda probada la primera línea de (190).


Para la segunda línea, en acceso, todo óptimo entre los puntos es un competidor a precio $z$ con premio centrado $H(x,y)+zn-Tv(z)$. Por lo anterior éste no es menor que $-A B$ con probabilidad al menos $3/4$, incluyendo el acceso y eligiendo $A$ fijo grande. Se usó $0\le v(z)-v(r)-c(z-r)\le B/T$. Como el $U$ y el $R$ usados en la prueba de (182) a ese precio son $\le C B$ y $\le C Q$, respectivamente, (171) muestra que con probabilidad al menos $1/2$ hay acceso y todos los óptimos están a distancia $\le C' Q$ de la línea final de velocidad $c_z$. En detalle, si el $U$ real es menor, se toma en (171) $a=A' B/U\ge1$ con $A'$ suficientemente grande. El radio resultante es $C_0 A'B/(\delta/16)$ por el paso inicial de 032 §1 para la ventana de radio $\delta/4$. Este radio es un múltiplo fijo de $Q$ y cambiar la velocidad de $c_z$ a $c$ cuesta a lo sumo $4 Q$. La covarianza con el conteo compensado en esa franja es al menos $T/2$ como en (183). La varianza del conteo es $O(TQ)$, lo que prueba la cota inferior.

## 5. Pendientes típicas y centro de forma

Para $T$ suficientemente grande según los compactos y $|n-cT|\le1$, la diferencia entre $Tg(n/T)$ y $Tv(r)-rn$ es acotada uniformemente por la regularidad de $g$ en compactos interiores. Para $M=M(r)<\infty$ de (179), con $r$ en los compactos de §1, resulta
$$
 \|H^+_{0,T}(x,y)-Tg(n/T)\|_s
               \le C_s M(r)^{1/3} T^{1/3}\log^2(2+T).
 \tag{195}
$$
En efecto (188) vale si $B\le\sqrt T$. Para $B>\sqrt T$ se usa directamente la cota $C_s\sqrt T$ de (74) y (84) en el compacto de direcciones, y para $T$ acotado con $|n|\le T$ el cono. El centro de forma requiere esta última restricción en tiempos acotados. En particular, para casi toda pendiente interior, tomando $c=v'(r)$ y $n$ el entero más próximo a $cT$,
$$
       c_r\,T^{1/3}/\log(2+T)
                   \le\operatorname{Var} H^+_{0,T}(x,y)
                   \le C_r\,T^{2/3}\log^4(2+T)
 \tag{196}
$$
para $T$ grande según $r$. La cota inferior usa $Q\le B^2/L^3$ en (190). La superior también vale al integrar en los compactos $K$ sobre las pendientes, por (179) y traslación. En particular, para ese redondeo y tiempo fijo la lectura se puede tomar desde cero y el desplazamiento es una función medible de la pendiente. Estos resultados no requieren positividad del valor puntual de $v''$. La parametrización por pendientes no permite sustituir directamente casi toda pendiente por casi toda dirección.
