# 056 · Potencias puras en pendientes típicas

14 de diciembre de 2026, versión 1. BD clásico lateral sobre la recta, ley ordinaria de Poisson de tasa uno. Usamos 001 v2 §§1–3, 002 v2 §1, 007 v2, 010 v2 §1, 019 v1 §1, 025 v2 §4, 030–032 v1, 033 v2 §§1–4, 037 v1, 047 v1 §1 y 055 v1. Las conclusiones son para una pendiente interior no nula $r$ en un compacto separado de cero, con margen para las pendientes auxiliares y sus reflexiones. Suponemos (282), es decir
$$
            \mu([r-u,r+u])\le C_0 u^\alpha\quad (u>0),
                 \qquad \mu=v'',\quad 0<\alpha\le1,\quad C_0\ge1.
$$
Esto implica (176) en $r$, con dirección única $c=v'(r)$. Las constantes son uniformes dados esos parámetros y compactos. En (179) se prueba que para Lebesgue casi toda pendiente interior se cumplen estas condiciones con $\alpha=1$ y un $C_0$ dependiente de $r$.

## 1. Una familia de pasos locales

Fijemos $\kappa\in(0,1)$. Para $T$ grande, $z$ y $d$ tales que $4/T\le d$ y $|z-r|+d\le T^{-\kappa}$, sean
$$
       c_z\in\partial v(z),\qquad
       B'=1/d+T d\,\mu([z-d,z+d]),\qquad R'=B'/d .
$$
Para $|w-z|\le d/2$, $0\le t\le T$, con centro de velocidad $c_z$ y destino $y$ fijos, en la notación de 030 se tiene
$$
 \begin{aligned}
     \|X_w(t,y;c_z)\|_p+
             \|W_t(w;y)-t v(w)\|_p &\le C_p B',\\
    \mathbb P\{\exists\pi:\ D(\pi)>C a R',\
                     Z_w(\pi)+S(i(0))\ge-a B'\}&\le C_p a^{-p}
                    \qquad(a\ge1).
 \end{aligned}
 \tag{335}
$$
La segunda línea es para duración $t$ y destino $y$. La corrección $S$ es la oscilación de la entrada centrada respecto de $y-\lfloor c_z t\rfloor$ en el caso de equilibrio y es cero para la recta. Antes de los relojes se toma la ley minimizante independiente en el ensayo estacionario. Para los óptimos de ambas entradas la misma cota de probabilidad, ajustando constantes, se obtiene sin la condición de puntaje.

Justificamos en detalle la uniformidad que permite sustituir $\ell(T)^3$ por uno en (182). Para todo precio $q$ en $[z-d,z+d]$ tenemos (333) hasta longitudes $T^6$ usando $U=T^6$, $\epsilon=\kappa/6$. Por tanto en (170) el coste espacial para una franja de radio $l$ se puede sustituir por $C\sqrt l$ si $10 l+20\le T^6$. También para radios mayores sigue valiendo el coste antiguo $C\sqrt l\,\ell(l)^{3/2}$ por (168). Lo mismo ocurre para todos los máximos de incrementos espaciales en 030 §§3–5.

Para cualquier paso $d'\ge1/T$ que mantenga los tres precios en ese intervalo, definimos $b,U_*,R_*$ como $b,U,R$ en 030 §1 con $d'$ por paso, $c_z$ por velocidad y $1/d'$ en lugar de $\ell(T)^3/d'$. Entonces $U_*\le C T$ por los momentos crudos y $R_*=U_*/d'\le C T^2$, mientras que $\sqrt{R_*}\le U_*$. En cada radio $l=C' s R_*$ con $C'$ fijo y $s\ge1$ el coste espacial es por tanto $\le C'' s^{3/4}\sqrt{R_*}$. En efecto para $s\le T^2$ se aplica el coste nuevo y para $s>T^2$ se absorbe $\ell(l)^{3/2}$ en $C s^{1/4}$. Esto incluye las separaciones de las réplicas con constantes según el orden del momento.

Se conservan así (171)–(174) con esos nuevos parámetros, por la misma pérdida $sU_*$ en cada corona y las mismas comparaciones de copias independientes. Al comparar los dos ambientes completos en 030 §5, la expresión que resulta es ahora
$$
        U_q(T;c_z)\le 1+C a^{3/4}\sqrt{U_*/d'}+C'a^{-1}U_* .
$$
Fijando $a$ grande y absorbiendo la raíz resulta (169) con el nuevo $b$. La iteración de 032 §1 con pasos $d\,2^{-l-2}$ hasta $1/T$ permanece en el intervalo, con suma de costes $\le C B'$ y resto $\le C/d$. En el primer paso $d'=d/4$ queda $U_*\le C B'$. En (171) se toma el parámetro aumentado a $C a B'/U_*\ge1$, que deja radio $C' a B'/d$. Esto prueba (335) y la afirmación para todos los óptimos por la cola del máximo.

En particular para cada $\kappa_1\in(0,1)$, $d$ pequeño y $|z-r|\le d^{\kappa_1}$,
$$
 \begin{aligned}
       \mu([z-d,z+d])&\ge c_1 d^2,\\
       v(z\pm d)-v(z)\mp c_z d&\ge c_2 d^3 .
 \end{aligned}
 \tag{336}
$$
En efecto el ruido de Poisson de (183) aplicado al tubo de (335) da $(B')^3\ge c_3 T d$. Con $T=M d^{-4}$, $\kappa=\kappa_1/8$ y $M$ fijo grande, la condición de alcance de (335) vale para $d$ pequeño. Si la masa fuera $\le d^2/M$ se tendría $B'\le2/d$, contradicción al tomar $M>8/c_3$ antes de hacer $d$ pequeño. La primera cota puede usarse en los intervalos de radio $d/4$ centrados en $z\pm d/2$ reduciendo $\kappa_1$ a su mitad. Integrar las pendientes en el cuarto restante prueba el piso unilateral.

## 2. Escalas de la tangente

Para $T$ grande sean
$$
 \begin{aligned}
    \theta&=1/(2+\alpha),\qquad
    h=(C_0 T)^{-\theta},\quad B=1/h=C_0 T h^{1+\alpha},\quad
    R=B^2,\\
    \rho(l)&=v(r+l)-v(r)-c l,\qquad
    \rho(\pm\delta_\pm)=B/T,\\
    \delta&=\max(\delta_+,\delta_-),\qquad Q=B/\delta .
 \end{aligned}
$$
Las raíces se toman positivas. La convexidad estricta en este intervalo garantiza unicidad. Por (282) y (336),
$$
    h\le\delta_\pm\le C(B/T)^{1/3}\le C T^{-1/6},
               \qquad T^{1/3}\le Q\le R=o(T).
 \tag{337}
$$
Por (335) en $z=r$ con paso $h$, a precio $r$ y dirección $c$, tenemos para toda norma $p\ge1$
$$
 \begin{aligned}
   \sup_{t\le T}\big(\|X_r(t,y;c)\|_p+
                    \|W_t(r;y)-tv(r)\|_p\big)&\le C_p B,\\
    \min(\operatorname{Var} X_r(T,y;c),\operatorname{Var} W_T(r;y))
                   &\ge c_4 T/R .
 \end{aligned}
 \tag{338}
$$
Se usó $B'\le2B$, y para el piso el conteo de (183), válido incluso para la media de la varianza condicional en la entrada.

Consideremos ahora la semilla de altura cero sólo en $x$, con precio $-\infty$ hasta que haya acceso y $H^+=\max(0,H)$ al leer en $y$. Para $n=y-x$ tal que $|n-cT|\le Q/64$, afirmamos
$$
 \begin{aligned}
      \|H^+_{0,T}(x,y)-Tv(r)+rn\|_p&\le C_p B,\\
                 \operatorname{Var} H^+_{0,T}(x,y)&\ge c_5 T/Q.
 \end{aligned}
 \tag{339}
$$
Para justificar el paso exacto a la semilla, adaptaremos 033 §§2–4 controlando hasta qué radio se usan los precios vecinos.

## 3. Los dos precios de comparación

En el lado $\sigma$ de la raíz mayor, $z=r+\sigma\delta/2$ tiene todas las subpendientes en la ventana de radio $\delta/4$ a distancia $\le4B/(T\delta)$ de $c$ por convexidad. Por (335) con ese radio, $W_T(z;y)-Tv(z)$ tiene norma $p$ a lo sumo $C_p B$ y todos sus orígenes óptimos distan de $x$ a lo sumo $C a Q$ salvo fallo $\le C_m a^{-m}$, $a\ge1$. En efecto $\delta^{-1}\le B$, $T|c_z-c|\le4 Q$ y $B'\le C B$.

Sea $p_0=r$, $c_0=c$ o $p_0=-r$, $c_0=-c$ para el problema invertido, y $M=C_0 h^{\alpha-1}$. Para $u\ge h$ se cumple $\mu([p_0-u,p_0+u])\le M u$. Tomamos
$$
                      1\le a\le T^{1/100}.
$$
Por 033 §3 en cada uno de los intervalos $p_0\pm[a\delta,2a\delta]$ hay un precio $q$ con $M(q)\le C M$, donde $M(q)$ es la maximal de 031 §3. Para $\lambda=|q-p_0|$, $G=v(q)-v(p_0)-c_0(q-p_0)$ y $b=TG/B$, vale (191), es decir $b\ge a$ y $|c_q-c_0|\le C\sqrt{M G}$ con $c_q=v'(q)$. Todos esos precios, incluso ampliando en $h$, están a distancia $\le T^{-1/10}$ de $p_0$ por (337). Además $TMh^2=B$ y $TMh=B^2$.

En lugar de (180) en $q$ usamos (335) con centro $q$ y radio $h$, cuyo $B'$ queda acotado por $C B$ por la maximal allí. Para duración $T-Q/64\le t\le T$ y puntos $x',y'$ con $|y'-x'-c_0t|\le Q/32$, sea $g^q$ el equilibrio de ese precio iniciado antes de la losa. Por (335) y (333), para cada norma $m\ge1$,
$$
   \|g_{y'}^q(t)-g_{x'}^q(0)-tv(q)+q(y'-x')\|_m
       \le C_m(B+\sqrt{1+Q+T|c_q-c_0|})
       \le C_m B b^{1/4}.
$$
La última cota usa $T\sqrt{MG}=B^2\sqrt b$. Toda referencia espacial queda a distancia $O(T)$, por lo que (333) aplica con horizonte $T^6$ y exponente de proximidad suficientemente pequeño.

Para los orígenes $u$ del lado $(q-p_0)(u-x')\ge0$ nos limitamos a $|u-x'|\le6T$, pagando un fallo exponencial por el alcance. La cota superior del precio descontando $g_{x'}^q(0)$ es
$$
 W_t(p_0;y')-p_0(y'-x')+
     \max_{|l|\le6T} \big(|g_{x'+l}^q(0)-g_{x'}^q(0)+ql|-\lambda |l|\big).
$$
El máximo final tiene norma $m$ a lo sumo $C_m/\lambda\le C_m B$. Hasta $l_0=\lceil\lambda^{-2}\rceil$ se aplica (333). En la corona desde $2^k l_0$ hasta $2^{k+1}l_0$ el máximo antes de descontar tiene norma $2m$ a lo sumo $C_m 2^{k/2}/\lambda$, y para aportar debe superar $2^k/\lambda$. Por (333) y Markov a orden alto, su coste en norma $m$ es $\le C_m 2^{-k}/\lambda$ usando Cauchy. Se suman las coronas hasta $6T$. El primer término de la cota superior fluctúa respecto de $tv(p_0)$ en norma $m$ a lo sumo $C_m B$ por (338).

Como en 033 §3 la ventaja de los centros es $tG-(q-p_0)(y'-x'-c_0 t)\ge bB/2$. Markov a orden alto da, salvo fallo $\le C_m a^{-m}$ para cada $m$ fijo, que todos los óptimos del comparador de pendiente $q$ nacen en el lado estricto $(q-p_0)(u-x')<0$. Las comparaciones se hicieron sin condicionar los perfiles en que sean ganadores.

## 4. Imposición del origen y variación espacial

Para la cota inferior del premio usamos $p_0=-r$ y la inversión (54) por la última marca de $y$ a tiempo $t$. Salvo fallo $e^{-Q/64}$ se tiene $t\ge T-Q/64$, y condicionalmente en ese tiempo el ambiente anterior invertido es ordinario. Se aplican los dos comparadores de §3 desde la referencia $x'=y$ al destino $y'=x$ en ese ambiente. Sea $\widehat h_j$ el premio desde $y$ hasta $j$ en la losa invertida. En acceso a $x$, por el cruce de 033 §4,
$$
                    \widehat h_j-\widehat h_x
                       \le g_j^q(t)-g_x^q(t)
$$
para $j\le x$ con el precio $q>p_0$ y para $j\ge x$ con el otro. El fallo de acceso a $x$ cuesta $C e^{-d T}$ por (10). En radio $C a Q+1$ las oscilaciones respecto de la pendiente de cada comparador tienen norma $m$ acotada por $C_m\sqrt{aQ}\le C_m\sqrt a B$ por (333), y el cambio de precio a $p_0$ cuesta $O(a^2\delta Q)=O(a^2B)$. Por (54), excepto con probabilidad $\le C_m a^{-m}$,
$$
              H(i,y)-H(x,y)-z(i-x)\le C'a^2 B
                        \qquad (|i-x|\le C a Q)
$$
con $z$ de §3 y $H=H_{0,T}$. Se usó $|z-r|=\delta/2$ y que la inversión consulta sólo los tres vecinos de cada origen, incluyendo el propio origen.

Por el primer párrafo de §3 se puede usar el origen de un óptimo de la recta $z$ en esa ventana y pedir $W_T(z;y)\ge T v(z)-a B$ con el mismo tipo de fallo. Como $T v(z)-zn\ge T v(r)-rn-|z-r|\,|n-cT|$, resulta (194) con las escalas nuevas y el tope $T^{1/100}$. Para la parte negativa del premio centrado en la lectura $H^+$ el coste crudo por encima de ese tope es $O(T)$ por positividad. Integrando con $m$ arbitrariamente alto y usando $H+rn\le W_T(r;y)$ para la parte positiva en acceso queda la primera línea de (339). El centro es positivo en la banda por compacidad de las direcciones y concavidad de $g$, como en 033 §1.

Así con probabilidad al menos $3/4$ hay acceso y el premio de los óptimos, a precio $z$ y centrado por $Tv(z)$, es $\ge-C B$. Por (335) en $z$ con $d=\delta/4$ podemos afirmar con probabilidad al menos $1/2$ que hay acceso y todos estos óptimos están en el tubo hacia $y$ a velocidad $c$ de radio $C'Q$. Si $B'$ es menor que $B$ se usa $a=C'' B/B'$ en (335), eligiendo $C''$ fijo grande para que $a\ge1$ y el fallo sea menor que $1/4$. El cambio de velocidad cuesta a lo sumo $4Q$. El conteo compensado de esa región tiene varianza a lo sumo $C T Q$ y covarianza con $H^+$ al menos $T/2$ como en 033 §4. Cauchy prueba el segundo renglón de (339).

En la ventana $\mathcal D$ de 037 §1 con el $Q$ presente, para $F(x,y)=H^+_{0,T}(x,y)+r(y-x)-Tv(r)$ y $m=|P-P'|_1$,
$$
       \|F(P)-F(P')\|_p\le C_p(\sqrt m+\delta m)
                              \le C'_p B\sqrt{m/Q}.
 \tag{340}
$$
En efecto se usan los comparadores de §3 en los dos destinos de (216) en sentido directo, y para cada uno de los tres desplazamientos en (54) al mover el origen. Los incrementos centrados por los precios de los comparadores cuestan $C_k\sqrt m$ en norma $k$ por (333) y el cambio a la tangente cuesta $2a\delta m$. En una orientación por vez esto da probabilidad $\le C_k a^{-k}$ de superar $C a(\sqrt m+\delta m)$ hasta $T^{1/100}$. Se integra como en 037 §2 con el coste crudo en norma doble $O_p(T)$ y $k>200p$ en el tope. Se unen las dos orientaciones por un punto intermedio. La última desigualdad usa $\sqrt Q\le B$, $\delta Q=B$. Por la suma de mallas de 037 §3, (215) vale con estas escalas para todo exponente espacial menor que $1/2$.

## 5. Consecuencia en varianza

Para cada pendiente de §1 con $\alpha=1$, sea $F_T$ cualquiera de $W_T(r;y)$, $X_r(T,y;c)$ y $H^+_{0,T}(x,y)$, en el último caso con $n$ el entero más próximo a $cT$. Para $T$ grande,
$$
              c_r T^{1/3}\le\operatorname{Var}F_T
                              \le C_r T^{2/3}.
 \tag{341}
$$
En efecto $B=(C_0 T)^{1/3}$ y $Q\le R=B^2$. El control superior de los momentos de la semilla también vale con centro $Tg(n/T)$ pues éste dista de la tangente a lo sumo una constante en ese redondeo. Por (179) la conclusión es incondicional para Lebesgue casi toda pendiente interior. No se deduce de ello (341) en la pendiente cero, ni un piso de orden $T^{2/3}$ en las pendientes consideradas. El alcance en $r$ de las constantes tampoco permite aún integrar directamente la cota superior de (341) sobre un compacto.
