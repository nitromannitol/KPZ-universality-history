# 025 · Momentos del perfil y coste de la dirección vertical

14 de diciembre de 2026, versión 2. Equilibrio minimizante $\nu^r$ del BD lateral clásico a tasa uno en la recta, con $r$ en un compacto $K\subset(-r_*,r_*)$. Los intervalos de sitios se fijan bajo la ley ordinaria. Usamos 001 v2 §§1–2, 002 v2 §1, 007 v2 §§2–3, 012 v2 §4, 013 v2 §§2–4, 015 v2 §2, 022 v1 §1 y 024 v1. El cruce de la columna de referencia se inspira en avances/objetivo_2/forma/momentos_espacio.md §2 de densidad fija, copia del 14 de diciembre. Se permite volver a visitarla. La comparación con el equilibrio de pendiente cero controla también las rutas que nunca la cruzan.

Sea $S_k^r=\sum_{i=1}^k(\eta_i-r)$, $S_0^r=0$, y pongamos
$$
             \ell(t)=\log(2+t),\qquad \Delta(d)=v(0)-g(d).
$$
Para $d>0$ tal que $[0,d]$ quede en un compacto fijo del intervalo $\mathcal I$, $n\ge1$ y cada $q\ge1$ fijo, se obtiene
$$
 \left\|\max_{0\le k\le n}|S_k^r|\right\|_q
      \le C_q\left(\sqrt{n/d}\,\ell(n/d)^{3/2}
                                   +n\Delta(d)/d\right).
 \tag{140}
$$
La constante depende también de los dos compactos. Además, si $r\ne0$ y $d_r=(v(r)-v(0))/|r|>0$,
$$
 \left\|\max_{0\le k\le n}|S_k^r|\right\|_q
            \le C_q\sqrt{n/d_r}\,\ell(n/d_r)^{3/2}.
 \tag{141}
$$
Las constantes son uniformes aun si $d_r$ es pequeño. La dirección $d_r$ es interior por convexidad y la compacidad de las direcciones de apoyo. Es positiva por la estricta convexidad de $v$ en el intervalo de pendientes considerado, consecuencia de la unicidad de $R$ para toda dirección interior.

## 1. Dos máximos auxiliares

Por reflexión de la recta y traslación basta probar las cotas de un solo incremento para $r\ge0$, con paso al máximo en §4. Tomamos como tiempo de lectura cero, $j=v(r)$ y $J^r(u)=h_0^r(0)-h_0^r(-u)$ para $u\ge0$, en el proceso de equilibrio con ese índice de pendiente. Para $T\ge1$,
$$
       \left\|\sup_{0\le u\le T}|J^r(u)-ju|\right\|_q
                       \le C_q\sqrt T\,\ell(T)^{3/2}.
 \tag{142}
$$
En efecto basta extender $T$ a la siguiente potencia de dos. En los tiempos enteros se descompone cada prefijo en a lo sumo un intervalo de cada longitud diádica de la partición. Para el máximo de las diferencias centradas de longitud $l$ en la partición de $T/l$ intervalos, la norma de orden $p>\max(q,2)$ está acotada por $C_p(T/l)^{1/p}\sqrt l\,\ell(T)^{3/2}$ por (137) y estacionariedad. Se suma la serie geométrica. Entre enteros basta la monotonía de $J^r$ y el coste adicional $j$.

Para destino fijo $n$ y $m$ entero, denotemos por $W_m(r;n)$ el premio de recta de 002 con los relojes en $(-m,0]$. Entonces
$$
     \left\|\max_{1\le m\le\lceil T\rceil}
                   (W_m(r;n)-jm)^+\right\|_q\le C_q\sqrt T .
 \tag{143}
$$
Por (71) con exponente $1/4$ y $m_r(m)\le jm$, cada término a nivel $z\sqrt T$ para $z\ge1$ tiene probabilidad a lo sumo
$$
 C\exp\{-b\min(z^2 T\ell(m)/m,\ z\sqrt T/m^{1/4})\}
                     \le C\exp\{-b' z\ell(T)\}
$$
para $m\ge2$, usando la monotonía de $\ell(m)/m$ y $T^{1/4}\ge c\ell(T)$. A $m=1$ basta la cola del cono. Se aplica una unión, integrando a partir de $z$ suficientemente grande.


## 2. Signo positivo y pendiente cero

Si $r\le R(d)$ usamos $s=d$. Si $r>R(d)$ elegimos $s\in\partial v(r)$, que entonces cumple $s\ge d$. En ambos casos las direcciones quedan en un compacto de $\mathcal I$. Escribamos $t=n/s$. En acceso se tiene
$$
        S_n^r=h_0^r(0)-h_n^r(0)-rn
          \le J^r(t)-jt+tg(s)-H_{-t,0}(0,n)
                                +t[j-rs-g(s)] .
$$
Cuando $s$ es una dirección de apoyo, el último término es cero. Si $r\le R(d)$, por convexidad $v(r)-rd$ es no creciente hasta $R(d)$ y $0\le j-rd-g(d)\le\Delta(d)$. Como $t\le n/d$, resulta la cota refinada
$$
 \big\| (S_n^r-n\Delta(d)/d)^+ \big\|_q
                   \le C_q\sqrt{n/d}\,\ell(n/d)^{3/2}.
 \tag{144}
$$
Se han usado (137), (74) y (84) para los dos primeros términos en acceso. Para la falta de acceso se usa su probabilidad exponencial en $t$ por (10) y la cota cruda $\|S_n^r\|_{2q}\le C_q n$. En tiempos acotados ésta basta también. Cuando $r=0$, la misma cota vale para $-S_n^0$ por simetría y unicidad del equilibrio. Para $r>0$ podemos tomar siempre una dirección de apoyo $s\ge d_r$, obteniendo el lado derecho de (141) para la parte positiva.

## 3. Signo negativo y rutas con retornos

Acoplemos los gradientes de las entradas a pendientes $r\ge0$ y cero en tiempo $-T$ por el orden estacionario de 007 y usemos los mismos relojes posteriores. La restricción al intervalo $[-T,0]$ de cada proceso tiene su ley ordinaria. Elegiremos $T=n/d$ o $2n/d_r$. Para evaluar un premio auxiliar de horizonte entero hasta $\lceil T\rceil$, completamos los relojes anteriores a $-T$ con relojes independientes de tasa uno. Esto no cambia los perfiles ni la evolución del acoplamiento en el intervalo observado.

Tomemos una ruta óptima del equilibrio de pendiente $r$ hacia $(n,0)$. Si parte de $x<0$ debe pasar por la columna cero a tiempo $-u$ con $0\le u\le T$. Basta un paso cualquiera por cero. Su valor hasta ese punto está acotado por $h_0^r(-u)$ y en adelante por $W_m(r;n)-rn$ con $m=\max(1,\lceil u\rceil)$, ya que puede empezar en cero a tiempo $-m$ y esperar. De este modo
$$
            -S_n^r\le
              \sup_{0\le u\le T}|J^r(u)-ju|
              +\max_{1\le m\le\lceil T\rceil}(W_m(r;n)-jm)^++j.
$$
No se usó independencia entre un tiempo de cruce elegido y las marcas. Se aplican (142) y (143).

Si la ruta parte de $x\ge0$, el orden inicial implica
$$
       h_x^r(-T)-h_0^r(-T)
                        \le h_x^0(-T)-h_0^0(-T).
$$
Conservando toda la ruta en el segundo ambiente obtenemos
$$
 \begin{aligned}
         -S_n^r
          &\le -S_n^0+rn+J^0(T)-J^r(T)\\
          &=-S_n^0+\big(rn-(v(r)-v(0))T\big)
                +(J^0(T)-v(0)T)-(J^r(T)-jT).
 \end{aligned}
 \tag{145}
$$
Para $T=n/d$ el paréntesis es a lo sumo $n\Delta(d)/d$ por la definición de $g$. Usando (144) a pendiente cero con el signo negativo y (137), el coste en este caso está dentro de (140) para un solo incremento.

Si $r>0$ y $T=2n/d_r$, el paréntesis es $-rn$. Como $d_r\le\min\partial v(r)$ se tiene $R(d_r)\le r$ y
$$
       \Delta(d_r)\le d_r R(d_r)\le d_r r .
$$
Así $-rn$ absorbe el término determinista de (144) aplicado a $-S_n^0$ con $d=d_r$. De (137) y la primera alternativa se sigue (141) para un solo incremento. Las conclusiones por reflexión se refieren a la ley del incremento completo de longitud $n$, que cambia de signo al invertir el orden de las columnas y la pendiente.


## 4. Paso al máximo y consecuencias

En cada estimación puntual reemplazamos $n$ por la longitud $l$ del intervalo, con la misma dirección auxiliar $d$ o $d_r$. Se extiende $n$ a la siguiente potencia de dos y se repite la suma de §1 con un exponente $p>\max(q,2)$. El primer término de (140) y el de (141) se suman como en (142), y la serie de los términos lineales es mayorada por una constante por $n\Delta(d)/d$ pues $1-1/p>0$. Se obtiene el máximo en las dos orientaciones. Junto con (142) también se controla el máximo espacio-temporal a lo largo de un rectángulo mediante cotas a tiempos fijos y una unión, si se paga el número de tiempos en la norma elegida.

En particular si existiera una cara horizontal con $c_*>0$, se podría tomar $d=c_*$ y (140) sería difusiva salvo logaritmos en todos los compactos interiores de pendientes. Si en cambio sólo se conoce $\Delta(d)\le C d^{1+\rho}$, $0<\rho<\infty$ en un entorno derecho de cero, se obtiene
$$
      \left\|\max_{0\le k\le n}|S_k^r|\right\|_q
       \le C_q\,n^{(1+\rho)/(1+2\rho)}
                   \ell(n)^{3\rho/(1+2\rho)}
 \tag{146}
$$
al elegir $d$ del orden de $(\ell(n)^3/n)^{1/(1+2\rho)}$ para $n$ grande. Esta condición de potencia no se deduce de la sola diferenciabilidad de $g$. La estimación (141) es incondicional para cada pendiente interior no nula.
