# 08 · Estimar la altura mediante los orígenes

## 1. Una escala para todos los precios

Vamos a transformar un control espacial de las lecturas afines en un control temporal que incluye el sesgo. Partimos de la proposición 11. Cuando mejore la estimación espacial usaremos el mismo argumento sin pérdida logarítmica. No hace falta saber si una velocidad de apoyo es única.

Sean $T\ge2$, $0<h\le1$, $|c|\le1$, $[q-h,q+h]$ contenido en el compacto de precios y $p\ge2$. Pedimos para todos $r$ del intervalo, $s\ge0$ y $n\ge1$ entero, con $A\ge1$,
$$
  \left\|\max_{|i|\le n}|W_s(r;i)-W_s(r;0)|\right\|_{8p}
     \le A_s\sqrt n+A_s^2,\qquad A_s=A d_s^{1/8},\qquad
                       d_s=1+s/T.
 \tag{8.1}
$$
Definimos
$$
   D=\max_{\sigma=\pm1}(v(q+\sigma h)-v(q)-\sigma hc),
                     \qquad B=A^2/h+TD,\qquad R=B/h .
 \tag{8.2}
$$
Tenemos $D\ge0$ y $|v(r)-v(q)-(r-q)c|\le D$ en el intervalo por convexidad, comparando un defecto con el exceso en $2q-r$.

**Proposición 14.** Bajo (8.1), con constante absoluta, para $|r-q|\le h/2$, $0\le s\le T$ y todo destino prefijado $y$,
$$
    \|W_s(r;y)-sv(r)\|_p\le C(A^2/h+A\sqrt{TD/h})\le C'B .
 \tag{8.3}
$$
La misma norma del mayor desvío de los orígenes ganadores respecto de $y-cs$ es $\le C R$.

## 2. Dependencia de dos destinos

Fijemos $s>0,r$ y sea $\mathcal O_y$ el conjunto de orígenes óptimos para $W_s(r;y)$. Si $\mathcal O_0\cap\mathcal O_n$ es vacío, dos listas óptimas para esos destinos no pueden compartir una marca. En caso de encuentro, al intercambiar los prefijos ambas continuarían siendo óptimas, produciendo un origen común. Por el producto de §2.5, la probabilidad conjunta de dos excesos, uno para cada destino, no supera el producto de las probabilidades más $\mathbb P(\mathcal O_0\cap\mathcal O_n\ne\varnothing)$. En efecto, fuera de este último evento hay certificados disjuntos de los excesos, aun para umbrales no estrictos.


Sea $M$ una mediana de la ley de $W_s(r;0)$ y $Z=\max_{x\in\mathcal O_0}|x+cs|$. Un origen común exige un desvío de al menos $n/2$ en una de las dos llegadas. Con $W_i=W_s(r;i)$, apliquemos el producto a $W_0>M+t$ y $W_n>M$. Se obtiene
$$
 \tfrac12\mathbb P(W_0>M+t)\le\mathbb P(|W_0-W_n|>t)+2\mathbb P(Z\ge n/2)
$$
por traslación y $\mathbb P(W_n>M)\le1/2$. Aplicándolo ahora a $W_0\ge M-t$ y $W_n\ge M$, el mismo miembro derecho domina $\mathbb P(W_0<M-t)\mathbb P(W_n\ge M)$. Por tanto
$$
       \mathbb P(|W_0-M|>t)\le4\mathbb P(|W_0-W_n|>t)+8\mathbb P(Z\ge n/2).
 \tag{8.4}
$$

Para $b\ge\max(1,A_s^2,\|Z\|_p)$ tomemos $n=\lceil4u^{3/2}b\rceil$ y $t=8u A_s\sqrt b$, $u\ge1$. Por (8.1) y Markov el primer término cuesta $\le4 u^{-2p}$ y el segundo $\le8u^{-3p/2}$. Integrando y pasando de la mediana a la media por Jensen,
$$
                   \|W_0-m_r(s)\|_p\le C A_s\sqrt b .
 \tag{8.5}
$$
Así conservamos el orden de momento que se requiere para $Z$.

## 3. Precios vecinos y corrección de la media

Sea $J_j$ el intervalo de centro $q$ y radio $h(1-2^{-j-1})$, $j\ge0$. Ponemos
$$
   \lambda_j=h2^{-j-2},\qquad U_j=\sup_{r\in J_j,\ s>0}
                     \frac{\|W_s(r;0)-sv(r)\|_p}{d_s}.
$$
El supremo de los $U_j$ es finito a parámetros fijos por (1.10) y (1.2). Para $r\in J_j$ escribamos $\lambda=\lambda_j$, $U_*=U_{j+1}+TD$ y $b_0=U_*/\lambda+A^2/\lambda^2$. Un ganador de la recta a $r$ se puede probar a ambos precios $r\pm\lambda$. Por tanto
$$
 \begin{aligned}
    \lambda Z&\le\max_{\sigma=\pm1}
         \{W_s(r+\sigma\lambda;0)-\sigma\lambda cs\}-W_s(r;0),\\
       \|\lambda Z\|_p&\le C d_s U_* .
 \end{aligned}
 \tag{8.6}
$$
Se usó $r\pm\lambda\in J_{j+1}$ y error determinista de los centros relativos $\le 2sD$. Con $b=C d_s b_0$ en (8.5), el coste de la fluctuación alrededor de la media es $\le C A d_s^{5/8}\sqrt{b_0}$.


Para el sesgo usaremos, con $l$ entero y $0<\delta\le1$,
$$
   \left\|\sup_{i\in\mathbb Z}
       \big\{|W_s(r;i)-W_s(r;l)|-\delta|i-l|\big\}\right\|_p
                                  \le C A_s^2/\delta .
 \tag{8.7}
$$
En radio $N=\lceil A_s^2/\delta^2\rceil$ basta (8.1). En la corona de radios $2^kN,2^{k+1}N$ usamos $(x-a)^+\le x^4/a^3$ para $x\ge0$ y $a=\delta 2^kN$. Resulta $\le C2^{-k}A_s^2/\delta$ en norma $p$ usando (8.1) por traslación, y se suma.

Leamos una duración $2s$ hacia cero. Para $l$ el entero más próximo a $-cs$, escribamos con la losa final
$$
 \begin{aligned}
  C_i&=H_{s,2s}(i,0)-ri,\qquad W=\max_i C_i,\\
    V&=\max_{\sigma=\pm1}\{W_{s,2s}(r+\sigma\lambda;0)-\sigma\lambda cs\}-W .
 \end{aligned}
$$
Los dos índices temporales en $W_{s,2s}$ señalan el uso de esa misma losa. Como en (8.6), $\|V\|_p\le C d_s U_*$. Para $0<\theta\le1$, interpolar las desigualdades $C_i\le W$ y $C_i+\lambda|i+cs|\le W+V$ da
$$
        C_i\le W+\theta(V+\lambda)-\theta\lambda|i-l|.
$$
En $W_{2s}(r;0)=\max_i\{W_s(r;i)+C_i\}$ descontamos $W_s(r;l)+W$ y usamos (8.7) con $\delta=\theta\lambda$. Por superaditividad y con $\theta=A d_s^{-3/8}/(\lambda\sqrt{b_0})\le1$,
$$
 \begin{aligned}
   0\le m_r(2s)-2m_r(s)&\le C\theta(d_s U_*+\lambda)+C A_s^2/(\theta\lambda)\\
                         &\le C' A d_s^{5/8}\sqrt{b_0}.
 \end{aligned}
 \tag{8.8}
$$
Sumando a duraciones $2^k s$ con pesos $2^{-k-1}$, por (1.8) se obtiene $sv(r)-m_r(s)$ a izquierda. La suma de los techos cuesta el mismo orden pues $d_{2^k s}\le2^kd_s$.


Con $U=\sup_{j\ge0}2^{-j}U_j<\infty$ resulta
$$
 \begin{aligned}
  U_j&\le C A\sqrt{(U_{j+1}+T D)/\lambda_j}+C A^2/\lambda_j,\\
  U&\le C' A\sqrt{(U+T D)/h}+C' A^2/h.
 \end{aligned}
$$
Absorber la raíz de $U$ da (8.3). Para los orígenes aplicamos (8.6) con $j=0$ y la misma cota de $U$. Esto prueba la proposición 14.

## 4. Entradas y cortes deterministas

Sea $0\le a\le s\le T$ y $l_u$ un entero más próximo a $y-c(s-u)$. Con una entrada $f$ independiente de los relojes de $[0,s]$ supongamos
$$
       S_i=f_i-f_{l_0}+q(i-l_0),\qquad
          \left\|\max_{|i-l_0|\le n}|S_i|\right\|_{8p}\le A\sqrt n+A^2.
$$
Para una lista $\pi$ hacia $y$ denotemos por $X(u)$ su posición y por $Z_q=P(\pi)+q(y-X(0))-sv(q)$ su premio corregido.

**Corolario 15.** Bajo (8.1), con las escalas (8.2) y escribiendo $h_y(s)$ para la evolución desde $f$,
$$
 \begin{aligned}
  \left\|\left(\sup_\pi\left\{
       Z_q+S_{X(0)}+\tfrac h8(|X(a)-l_a|+|X(0)-l_0|)
                     \right\}\right)^+\right\|_p&\le C B,\\
  \|h_y(s)-f_{l_0}+q(y-l_0)-sv(q)\|_p&\le C B .
 \end{aligned}
 \tag{8.9}
$$

Para el techo se corta en $a$ y se elige en cada pieza el precio $q\pm h/2$ según el signo de su desplazamiento menos $c$ por su duración. Sean $b_1,b_2$ los módulos de esos desvíos. El premio corregido a $q$ de la pieza $j$ se acota por la lectura afín hacia su destino al precio elegido $r$, descontando duración por $v(r)$, más la duración por $D$, menos $(h/2)b_j$. En la lectura de la pieza inicial sustituimos $X(a)$ por $l_a$ pagando $h|X(a)-l_a|/16$ más una variable de norma $\le C B$ por (8.7) en ambos precios. Lo mismo para $S$ en $X(0)$ por la prueba de (8.7).


Como $|X(a)-l_a|\le b_2+1$ y $|X(0)-l_0|\le b_1+b_2+1$, los descuentos cubren las dos penalizaciones salvo constante. Las cuatro posibles lecturas en sitios prefijados se pagan por (8.3). Para el piso de la segunda línea basta probar la oferta de un origen ganador de la recta de precio $q$, con (8.7) para la entrada. Su distancia a $l_0$ por $h/16$ cuesta $\le C B$ en esa misma norma por la proposición 14.

En consecuencia, la norma $p$ de la mayor distancia $|X(a)-l_a|$ entre los ganadores de la entrada considerada es a lo sumo $C R$. Es esencial que la fecha $a$ se elija antes de consultar el ambiente.

## 5. Una primera cota de convexidad

A partir de (6.6) se cumple (8.1) con
$$
                     A=C\sqrt p\,(\ell(T)+p).
 \tag{8.10}
$$
En efecto, hasta $2^m$ descomponemos cada prefijo en incrementos diádicos alineados. Para longitud $2^{m-j}$ hay a lo sumo uno por prefijo y $2^j$ posibles, de modo que el máximo cuesta en norma $8p$ el techo individual por $2^{j/(8p)}$. Se suma con el factor $2^{-j/2}$. Se hace lo mismo hacia la izquierda y se usa $\ell(s)\le C\ell(T)d_s^{1/8}$.

**Corolario 16.** Uniformemente en el compacto y para $h$ suficientemente pequeño,
$$
            v(q+h)+v(q-h)-2v(q)\ge c_1 h^3/\log^4(2/h).
 \tag{8.11}
$$
Tomemos $c\in\partial v(q)$, $L=\log(2/h)$ y $T=J h^{-4}L^6$, $J$ fijo grande. Si la suma de diferencias es $\le h^3/(J L^4)$ entonces $T D\le L^2/h$ porque ambos defectos de apoyo son no negativos. A orden dos, con (8.10), $B\le C L^2/h$ para $h$ pequeño según $J$ con $C$ independiente de $J$.


Por (8.9) hacia $y=0$ a tiempo $s=T$, desde la recta inicial, en cada fecha prefijada hay con probabilidad $\ge1/2$ alguna lista óptima a distancia $\le C B/h$ de $-c(T-a)$ en ese corte. El conteo de Poisson en el tubo determinista de ese radio tiene varianza $\le C T B/h$. Por (1.5) su covarianza con $W_T(q;0)$ es la integral en ese tubo de la ganancia media al insertar. En cada fecha sin marca se puede cobrar una unidad al insertar en una posición de una óptima y todas las ganancias son no negativas. La covarianza es por tanto $\ge T/2$. Por Cauchy y (8.3) se deduce $T\le C B^3/h\le C' h^{-4} L^6$, imposible al fijar $J$ suficientemente grande antes de tomar $h$ pequeño. Esto prueba (8.11).
