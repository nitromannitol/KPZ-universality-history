# 031 · Exponente superior de varianza en pendientes típicas

14 de diciembre de 2026, versión 1. BD bilateral lateral a tasa uno en la recta con los mismos centros y las leyes de 030 v1. Insumos adicionales de 002 v2 §1 y 025 v2. Se trabaja en un compacto de pendientes $K$ con un margen fijo hacia un compacto mayor $K'$ contenido en $(-r_*,r_*)$ en el que se dispone de (168). Esto es incondicional siempre que $K$ esté separado de cero, eligiendo $K'$ también separado. En caso de una cara horizontal de anchura positiva, se puede incluir cero. Las afirmaciones sobre casi toda pendiente se refieren a la medida de Lebesgue en pendientes reales.

## 1. Una cota para cualquier escala de inclinación

Sean $T\ge2$, $L=\log(2+T)$, $r\in K$, $c\in\partial v(r)$ y
$$
 \begin{aligned}
   D_h(r,c)&=\sum_{k\in\mathbb Z}2^{-|k|}
       \left|\frac{v(r+(k+1)h)-v(r+kh)}h-c\right|,\\
   B_h&=L^3/h+Th D_h(r,c),\qquad R_h=B_h/h .
 \end{aligned}
$$
La serie es convergente por la propiedad 1-Lipschitz de $v$ en toda la recta. Hay $h_0>0$ fijo tal que, si $1/T\le h\le h_0/L$,
$$
 \begin{aligned}
 \sup_{t\le T}\left(\|X_r(t,y;c)\|_p+
              \|W_t(r;y)-tv(r)\|_p\right)&\le C_p B_h,\\
 \mathbb P\{\exists\text{ óptimo a }(y,t):\
                    D(\pi)>aR_h\}&\le C_p a^{-p}\qquad (a\ge1).
 \end{aligned}
 \tag{175}
$$
La segunda cota es para $t\le T$ determinista y cualquier $p\ge1$ fijo. Se aplica por separado a las entradas de equilibrio y recta. Aquí $D(\pi)$ se mide respecto de la misma velocidad $c$, a partir del destino. En ambas líneas se puede cambiar $r$ en el proceso, su centro $tv(r)$ y el tránsito por $r+kh$ para cada entero $k$ acotado, conservando $B_h,R_h,c$, con constantes según la cota de $|k|$ y $T$ suficientemente grande. El resultado no requiere que $c$ apoye las pendientes vecinas.

Fijemos un margen $\delta>0$ con $[r-2\delta,r+2\delta]\subset K'$ para todo $r\in K$. Tomamos $h_0$ pequeño comparado con $\delta$. Sea $m=\lfloor\delta/h\rfloor$, $U_k=U_{r+kh}(T;c)$ y $d_k$ el módulo de la secante corregida en la serie de $D_h$. Por (169), para $|k|<m$,
$$
          U_k\le C(L^3/h+Th(d_{k-1}+d_k))
                         +\tfrac14\max(U_{k-1},U_{k+1}).
$$
Desde un índice fijo $k_0$ iteramos por los vecinos que dan el mayor valor, durante $m-|k_0|$ pasos. El primer aporte posible de $d_l$ requiere al menos $(|l-k_0|-1)^+$ pasos. Por ello su peso acumulado es $\le C4^{-|l-k_0|}$. El resto es $\le C(1+T)4^{-m+|k_0|}$ por los momentos crudos de 022 v1 §1, y queda acotado si $h_0$ es suficientemente pequeño. Esto da $U_{k_0}\le C_{k_0} B_h$. Para una lista fija de índices se puede usar una misma constante. Al incluir sus dos vecinos, la cantidad $U$ en 030 §1 está acotada también por $C B_h$. Se aplican la segunda línea de (169) y (174), aumentando la constante para los $a$ acotados. Esto prueba (175).

## 2. Contacto superior con la recta tangente

Supongamos que para ciertos $\alpha>0$, $M<\infty$ y $d_0>0$ se tiene
$$
       0\le v(r+u)-v(r)-c u\le M |u|^{1+\alpha}
                                     \quad (|u|\le d_0).
 \tag{176}
$$
Por convexidad las secantes corregidas con $|(k+1)h|,|kh|\le d_0$ tienen módulo $\le C M (1+|k|)^{1+\alpha} h^\alpha$ directamente por sustracción de las dos cotas de error. Las restantes cuestan $O(2^{-d_0/h})$ en la suma, salvo un factor fijo. Por tanto $D_h(r,c)\le C h^\alpha$. Tomando $h=(L^3/T)^{1/(2+\alpha)}$ para $T$ suficientemente grande, se puede usar en (175), salvo factores constantes,
$$
 \begin{aligned}
        B_h&\le C T^{1/(2+\alpha)}L^{3(1+\alpha)/(2+\alpha)},\\
        R_h&\le C T^{2/(2+\alpha)}L^{3\alpha/(2+\alpha)} .
 \end{aligned}
 \tag{177}
$$
El alcance es localmente uniforme donde se tienen las mismas constantes de (168) y (176), incluido el radio. En particular con contacto superior cuadrático, incluso sin una cota cuadrática inferior,
$$
 \begin{aligned}
   \|W_T(r;y)-Tv(r)\|_p+\|X_r(T,y;c)\|_p
                          &\le C_p T^{1/3}L^2,\\
   \operatorname{Var} W_T(r;y)+\operatorname{Var} X_r(T,y;c)
                          &\le C T^{2/3}L^4 .
 \end{aligned}
 \tag{178}
$$
Se cubren tiempos acotados aumentando las constantes. Esto incluye el sesgo de la lectura de recta respecto del centro lineal. Para $r=0$, (178) es una implicación bajo (168) cerca de cero y (176) en cero. Una cara horizontal positiva daría (168) pero sería incompatible con (176) allí.


## 3. Casi toda pendiente y una cota integrada

Sea $\mu$ la medida de segunda derivada de la convexa $v$, de masa total a lo sumo dos por la propiedad Lipschitz. Es decir $\mu((a,b])=v'_+(b)-v'_+(a)$. Definamos
$$
       M(r)=1+\sup_{u>0}\frac{\mu([r-u,r+u])}{u}.
$$
Cuando $M(r)<\infty$, hay un único $c=v'(r)$ y (176) vale con $\alpha=1$, por integración de la variación de las derivadas. Además
$$
            |\{r\in K:M(r)>s\}|\le C_K/s,\qquad s\ge1 .
 \tag{179}
$$
En efecto para $s\ge2$ se toma un intervalo abierto centrado en cada punto del supernivel con masa mayor que $(s-1)$ veces su radio, ampliando apenas el intervalo cerrado que atestigua el exceso estricto. Para cubrir un compacto contenido en el supernivel basta una subfamilia finita. Se eligen intervalos disjuntos en orden de radio decreciente, descartando los que tocan un intervalo ya elegido. Sus triples cubren el compacto y la suma de los radios elegidos es a lo sumo $2/(s-1)$. Se concluye por regularidad interior de Lebesgue. La función máxima es medible, pudiendo tomar radios racionales por aproximación desde arriba. El caso $1\le s\le2$ es inmediato en $K$.

Más precisamente, $D_h(r,c)\le C M(r) h$ para todo $h$ cuando $M(r)$ es finito, por integración en cada intervalo o por (176) global. Tomemos $h=(L^3/(T M(r)))^{1/3}$ con $T$ suficientemente grande para el tope $h_0/L$, uniformemente en $r$. Si $h<1/T$, entonces $M(r)>T^2 L^3$ y basta la cota cruda de orden $1+T$. Resulta en todos los casos
$$
       \|W_T(r;y)-Tv(r)\|_p+\|X_r(T,y;c)\|_p
                 \le C_p M(r)^{1/3} T^{1/3}L^2 .
 \tag{180}
$$
Como $M^{2/3}$ es integrable en $K$, se sigue
$$
 \int_K\!\left(\mathbb E|W_T(r;y)-Tv(r)|^2+
                   \mathbb E|X_r(T,y;v'_+(r))|^2\right)dr
                    \le C_K T^{2/3}\log^4(2+T).
 \tag{181}
$$
La medibilidad de los momentos de equilibrio se obtiene aproximando las entradas con rectas de edad creciente en el mismo pasado por (39). A cada $r$ fijo, los gradientes a la entrada convergen en primera media en todo conjunto finito y son acotados en momentos superiores por (24) y 010 v2 §2. Se trunca el cono independiente a duración $T$ fija y se retira por sus momentos factoriales. Así los momentos usados son límites de funciones medibles. En los puntos excepcionales de $v'_+$ basta la definición del tránsito con el redondeo escogido.

Por (179)–(180), (178) vale para casi toda pendiente interior, con constante que puede depender de ella. Para (181) se pide el compacto con (168) en su ampliación. La acotación en media de pendientes no controla el valor en una pendiente fijada de medida cero ni implica la misma afirmación en la imagen por un cambio singular de dirección.
