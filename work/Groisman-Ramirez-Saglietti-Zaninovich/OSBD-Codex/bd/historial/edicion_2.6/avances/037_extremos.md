# 037 · Continuidad espacial en los dos extremos de la semilla

14 de diciembre de 2026, versión 1. BD bilateral con adhesión lateral a tasa uno en la recta, ley ordinaria de un único ambiente para todo el núcleo. Se usan 001 v2 §§1–2, 002 v2 §1, 007 v2 §§2–3, 010 v2 §1, 019 v1 §1, 025 v2, 030–032 v1 y 033 v2. Se desarrolla la adenda de la revisión de 033. La altura inicial es cero en una columna y $-\infty$ fuera. Se conserva la inaccesibilidad hasta la lectura.

## 1. Una ventana de comparación

Adoptamos (188), con $h,B,Q,\delta,\delta_\pm,c,r,M,L,T$ como en 033 §1, incluyendo (168) en el compacto ampliado. Las constantes tienen la misma uniformidad, en particular en $M$ y en la asimetría de las raíces. Para enteros $x_0,y_0$ tales que $|y_0-x_0-cT|\le1$, sea
$$
 \begin{aligned}
   \mathcal D&=\{(x,y)\in\mathbb Z^2:
                \max(|x-x_0|,|y-y_0|)\le Q/512\},\\
   F(x,y)&=H^+_{0,T}(x,y)+r(y-x)-T v(r).
 \end{aligned}
$$
Para $P,P'\in\mathcal D$, $m=|P-P'|_1\ge1$ y $p\ge1$,
$$
    \|F(P)-F(P')\|_p
         \le C_p\big(\sqrt m\,\ell(m)^{3/2}+\delta m\big)
         \le C_p B\sqrt{m/Q}.
 \tag{214}
$$
Además para $0<\beta<1/2$,
$$
 \left\|\max_{\mathcal D}|F|\right\|_p+
 \left\|\max_{P\ne P'\in\mathcal D}
         \frac{|F(P)-F(P')|}{(|P-P'|_1/Q)^\beta}\right\|_p
                 \le C_{p,\beta} B .
 \tag{215}
$$
Estas estimaciones están centradas en una misma tangente en toda la ventana.

## 2. Dos comparadores y tres desplazamientos

Tomemos $1\le a\le d_0/\delta$ como en 033 §3. Para un origen $x$ y dos destinos $j_1<j_2$ en la ventana se eligen las pendientes $q_\pm=r\pm\lambda_\pm$ de esa sección con $a\delta\le\lambda_\pm\le2a\delta$. Se usa directamente el sentido de los relojes dados, con $p$ en la notación de aquella prueba igual a $r$ y tiempo $T$. La paridad sólo se necesitaba allí para llevar la hipótesis a $-r$. Escribamos $g^\pm$ para las alturas de los equilibrios correspondientes iniciados antes de los relojes. En $j_2$ los orígenes óptimos del comparador $q_+$ quedan a la izquierda de $x$, y en $j_1$ los del comparador $q_-$ a su derecha, salvo probabilidad $\le C_k a^{-k}$ para cada $k$ fijo. En efecto los argumentos de (191)–(193) sólo requieren $|j_i-x-cT|\le Q/32$ y la elección de los signos según el lado a suprimir. Hay acceso desde la semilla salvo probabilidad $Ce^{-bT}$ por los frentes.

En ese evento, el intercambio de continuaciones al cruzar da
$$
 \begin{aligned}
    g^+_{j_2}(T)-g^+_{j_1}(T)
       &\le H_{0,T}(x,j_2)-H_{0,T}(x,j_1)\\
       &\le g^-_{j_2}(T)-g^-_{j_1}(T).
 \end{aligned}
 \tag{216}
$$
Por ejemplo el óptimo de $q_+$ hacia $j_2$ parte a la izquierda del que va de $x$ a $j_1$ y termina a su derecha. El intercambio preserva la suma de los dos premios con sus respectivas entradas, lo cual da la primera desigualdad. Los incrementos de los dos comparadores compensados por $q_\pm m$, $m=j_2-j_1$, tienen norma $k$ a lo sumo $C_k\sqrt m\,\ell(m)^{3/2}$ por invariancia y (168), sin condicionar en el cruce. Cambiar la compensación a $rm$ cuesta a lo sumo $2a\delta m$.

Para cambiar el origen $x_1<x_2$ dejando fijo el destino $y$, se invierte en la última marca de $y$ a tiempo $\tau$ por (54). Fuera de un fallo $e^{-Q/64}$, $\tau\ge T-Q/64$. Dada esa marca el ambiente invertido anterior es ordinario. Para $l=-1,0,1$ los dos sitios $x_i+l$ cumplen
$$
            |x_i+l-y+c\tau|\le2+Q/256+Q/64\le Q/32
$$
a tiempo grande. Se aplica (216) en el tiempo invertido a cada pareja con origen común $y$, precio central $-r$ y velocidad $-c$, usando ahora exactamente el argumento de 033 §3 a duración $\tau$. Se incluye el acceso a los seis puntos. La diferencia de los máximos de (54) para $x_2,x_1$ está entre el mínimo y el máximo de las tres diferencias para el mismo $l$. Los premios $\mathbf1_{\{l=0\}}$ se cancelan y la compensación es $-rm$ para $m=x_2-x_1$.

Así en las dos orientaciones, para $D_m=\sqrt m\,\ell(m)^{3/2}+\delta m$,
$$
   \mathbb P\{|F(P)-F(P')|> C a D_m\}\le C_k a^{-k}
                     \qquad (1\le a\le d_0/\delta).
$$
Los fallos exponenciales se absorben por (189). Para integrar después del tope $a_*=d_0/\delta\ge T^{1/7}$, se utiliza Cauchy en el fallo a ese tope con la norma $2p$ cruda $O_p(T)$ del cono de 001. El coste en el momento de orden $p$ es $\le C_{p,k} T^p a_*^{-k/2}$, acotado tomando $k>14p$. Un punto intermedio de la caja permite sumar dos incrementos para una pareja arbitraria. La segunda desigualdad de (214) sigue de $\sqrt Q\,L^{3/2}\le B$, $\delta Q=B$, $m\le Q$ y $\ell(m)\le C L$.

## 3. Paso al máximo

Traslademos la caja a $[0,N]^2$ en los enteros y extendamos por proyección coordenada a coordenada a $[0,2^J]^2$ con $N\le2^J<2N$. Sea $V_l$ el máximo de las diferencias de vecinos de la malla de paso $2^{J-l}$, para $0\le l\le J$. Son $O(4^l)$ diferencias y $2^J$ es comparable con $Q$. Por (214) y la proyección,
$$
                 \|V_l\|_q\le C_q B\,2^{-l(1/2-2/q)} .
$$
Dos puntos a distancia supremo entre $2^{J-l-1}$ y $2^{J-l}$ se proyectan por redondeo inferior a la malla de nivel $l$ en puntos unidos por a lo sumo dos aristas. El refinamiento de cada punto usa a lo sumo dos aristas por nivel. El máximo de los cocientes de (215) cuesta pues a lo sumo $C_\beta\sum_{l=0}^J 2^{l\beta}V_l$. Se toma $q\ge p$ con $1/2-2/q>\beta$ y se suma. Añadiendo el valor de $F$ en un punto por (190) se prueba (215).

## 4. Localización y anticoncentración

Para cada pareja determinista de la ventana, la probabilidad de acceso y existencia de un óptimo que salga de la franja retrospectiva de centro $y-cu$ a edad $u$ y radio $C a Q$ es a lo sumo $C_p a^{-p}$ para $a\ge1$. En efecto, por (190) con el precio interior $z$ de 033 §2, salvo ese coste todo óptimo accesible tiene $Z_z\ge-C'aB$. A ese precio se usa (171) con parámetro $C''aB/U\ge1$, como en 033 §4. Su paso $\delta/16$ da un radio $C aB/\delta$, y cambiar la velocidad a $c$ cuesta $\le4Q$. Por (106) en ese recinto, con el observable nulo en falta de acceso,
$$
    \sup_x\mathbb P\{H^+_{0,T}(P)\in[x,x+b]\}
           \le C_p a^{-p}+C e^{-b_0T}+C(1+b)\sqrt{a Q/T}
                         \quad (a\ge1,\ b\ge0).
 \tag{217}
$$
Con $P$ se indican los dos argumentos del núcleo. El fallo de acceso exponencial es uniforme en el compacto de direcciones.

## 5. Consecuencia de un contacto de orden no necesariamente cuadrático

Supongamos (176) con $0<\alpha\le1$. Por las secantes a radio $2u$ y la masa total de $\mu$ se tiene $\mu([r-u,r+u])\le C_0 u^\alpha$ para todo $u>0$ con $C_0\ge1$. Tomemos
$$
        h=(L^3/(C_0T))^{1/(2+\alpha)},\qquad M=C_0 h^{\alpha-1}.
$$
Así $M\ge1$, $h=(L^3/(MT))^{1/3}$ y $\mu([r-u,r+u])\le M u$ para $u\ge h$. Con $B=L^3/h$ se cumple $B\le\sqrt T$ a tiempo grande. Por tanto se aplican (188)–(190) y (214)–(217). Para $n=y-x$ con $|n-cT|\le1$ resulta
$$
 \begin{aligned}
  \|H^+_{0,T}(x,y)-Tg(n/T)\|_p
       &\le C_p T^{1/(2+\alpha)} L^{3(1+\alpha)/(2+\alpha)},\\
  \operatorname{Var} H^+_{0,T}(x,y)
       &\ge c_1 T^{\alpha/(2+\alpha)}L^{-3\alpha/(2+\alpha)} .
 \end{aligned}
 \tag{218}
$$
Para la segunda línea usamos $T/Q\ge T h/B$. La uniformidad requiere los parámetros comunes de (168) y (176). En el caso cuadrático, $Q$ puede ser más chico que $B/h$. Si además el error de tangencia se acota inferiormente por una constante positiva por $u^2$ para $u$ pequeño, ambas raíces son comparables con $h$ y la ventana de (215) tiene orden $T^{2/3}L$. No se ha probado en general esa cota cuadrática inferior.
