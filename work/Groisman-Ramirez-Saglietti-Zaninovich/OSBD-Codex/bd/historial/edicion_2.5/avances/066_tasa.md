# 066 · Tasa exacta de los déficits lineales de una recta

14 de diciembre de 2026, versión 1. Modelo bilateral clásico con adhesión lateral y tasa uno en $\mathbb Z$, lectura $W_T(r;0)$ desde la recta $-ri$ en los relojes ordinarios. Usamos 001 v2 §1, 002 v2 §§1–3, 063 v1 §§3–4 y 065 v1. Se desarrolla la adenda B del dictamen de 063 sobre los precios ordenados en las losas.

## 1. Envolvente en el plano de altura y coste

Tomamos $r\ge0$ por reflexión y conservamos $f_r,I$ de 065 §1. Sea
$$
 \begin{aligned}
    \mathcal C_r&=\operatorname{conv}\left(
             \{(0,1)\}\cup\{(f_r(a),I(a)):0\le a\le1\}\right),\\
    J_r(w)&=\min\{y:(x,y)\in\mathcal C_r,\ x\le w\}
                                  \qquad(w\ge0).
 \end{aligned}
$$
El primer punto representa el silencio del destino. Los restantes representan restricciones de velocidad del frente izquierdo en la exploración hacia atrás. Se tiene
$$
 \begin{aligned}
    -\lim_{T\to\infty}\frac1T\log\mathbb P\{W_T(r;0)\le wT\}
      &=J_r(w)\\
      &=\max_{0\le\lambda\le1/v_0}
                          \{\chi_r(\lambda)-\lambda w\} .
 \end{aligned}
 \tag{399}
$$
La igualdad vale con desigualdad estricta en el suceso si $w>0$. Uniformemente para $T\ge2$, $w\ge0$ y $r$ en un compacto de precios, con $\ell(T)=\log(2+T)$,
$$
  -C\sqrt{T\ell(T)}
      \le \log\mathbb P\{W_T(r;0)\le wT\}+T J_r(w)
      \le C T^{5/6}.
 \tag{400}
$$
La potencia del miembro derecho se baja a $3/4$ en compactos de $|r|<r_*$. Para $r=0$ resulta $J_0(w)=(1-w/v_0)^+$.

Toda combinación convexa finita en esa definición se representa por a lo sumo tres puntos. En efecto, con cuatro o más coeficientes positivos, hay una dependencia afín de los puntos y se pueden variar los coeficientes en esa dirección hasta que uno se anule. Así $\mathcal C_r$ es compacta por continuidad de $I$ y $f_r$. La función $J_r$ es convexa y no creciente, vale uno en cero y se anula exactamente en $w\ge v(r)$, pues el único punto de coste cero es $(f_r(1),0)=(v(r),0)$. Según (394), $\chi_r(\lambda)$ es el mínimo de $y+\lambda x$ en esa envolvente, que para $\lambda\ge0$ es también el ínfimo de $J_r(w)+\lambda w$ en $w\ge0$. En cada $w>0$ una recta de apoyo a $J_r$ tiene pendiente $-\lambda\le0$ y permite recuperar $J_r(w)$ como supremo de $\chi_r(\lambda)-\lambda w$. Para $w=0$ basta $\lambda=1/v_0$ y para todo $w\ge0$ se descartan los $\lambda$ mayores porque allí $\chi_r=1$. La continuidad de (394) deja un máximo. Como $f_r(a)$ es 1-Lipschitz en $r$, resulta
$$
              |J_r(w)-J_q(z)|
                    \le v_0^{-1}(|r-q|+|w-z|).
 \tag{401}
$$
Por Markov con ese exponente y por (395) queda el miembro derecho de (400).

## 2. Hacer que se pierda altura

Tomemos una combinación óptima con a lo sumo tres términos. Denotemos por $b$ la masa en $(0,1)$ y por $p_i>0$ las masas de los otros términos, de parámetros $a_i$. Para cada uno se escoge un minimizador
$$
        q_i\in[0,r],\qquad
        f_r(a_i)=v(q_i)+(r-q_i)a_i .
$$
Existen por 063 §4. Ordenemos las losas desde la última hacia atrás con $q_1\le\cdots\le q_m$. Sea $l_i=p_iT$. Con $K$ fijo grande, si $l_i\le4 K^2\ell(T)$ retiramos la losa entera y escribimos $d_i=l_i$. Si es mayor, retiramos $d_i=K\sqrt{l_i\ell(T)}$. La longitud restante es $l_i'=l_i-d_i$ y $\sum d_i\le C\sqrt{T\ell(T)}$. Concentramos todo el tiempo retirado en el intervalo final de duración $bT+\sum d_i$, donde pedimos el silencio de la columna cero. Si no sobrevive ninguna losa ya se tiene una lectura cero.

En las siguientes sumas omitimos las losas eliminadas y renumeramos en el mismo orden. Ponemos $s_j=\sum_{i\le j}l_i'$ y $A_j=\sum_{i\le j}a_i l_i'$. A partir del comienzo del silencio, en tiempo retrospectivo, exigimos
$$
    N_{s_j}\le A_j\quad(1\le j\le m),
      \qquad N_s=\text{alcance hacia la izquierda desde cero}.
$$
La ley del proceso $N_s$ es Poisson de tasa uno por las esperas sucesivas. El evento contiene el que restringe cada incremento al entero $\lfloor a_i l_i'\rfloor$. Para $l\ge1$, $0\le a\le1$ y $n=\lfloor al\rfloor$, la masa de la Poisson de media $l$ en $n$ tiene logaritmo al menos $-l I(a)-C\ell(l)$. Se usa $\log(n!)=n\log n-n+O(\ell(n))$ por integración, con $0\log0=0$, y que el coste de redondeo es a lo sumo $l\int_0^{1/l}|\log x|\,dx$. Por ello la probabilidad de las restricciones acumuladas es al menos
$$
                   \exp\{-\textstyle\sum_i l_i' I(a_i)-C\ell(T)\}.
$$
Pedimos también que el alcance opuesto sea a lo sumo $2T$ y en cada losa que
$$
     W_{l_i'}(q_i;y)\le l_i'v(q_i)+v_0 d_i
                   \qquad(\text{todo entero } |y|\le2T),
$$
donde se utilizan los relojes de esa losa. Estas últimas pruebas juntas tienen probabilidad al menos $1/2$ a $T$ grande por (9), el alcance de Poisson y la unión sobre los sitios, tomando $K$ suficientemente grande según el compacto. Se usó que $d_i^2/l_i'\ge K^2\ell(T)$ y $d_i\ge2 K^2\ell(T)$. Por la correlación de 063 §3 las podemos intersectar con las condiciones acumuladas pagando ese factor, pues todos esos eventos son decrecientes en las marcas. Esta propiedad se requiere de las restricciones acumuladas y no de las de cada incremento. Los relojes del silencio pertenecen a un intervalo independiente.

## 3. Acumulación de los precios

Toda ruta retrospectiva tiene posiciones $-x_i$ en los cortes $s_i$, con $x_0=0$ y $-2T\le x_i\le A_i\le T$. El premio de la parte $i$ más $q_i(x_i-x_{i-1})$ está acotado por el premio afín de su losa en $-x_{i-1}$. Por la elección del orden,
$$
 \begin{aligned}
    \sum_i(r-q_i)(x_i-x_{i-1})
       &=(r-q_m)x_m+\sum_{i<m}(q_{i+1}-q_i)x_i\\
       &\le(r-q_m)A_m+\sum_{i<m}(q_{i+1}-q_i) A_i\\
       &=\sum_i(r-q_i)a_i l_i' .
 \end{aligned}
 \tag{402}
$$
Por tanto el premio de cualquier ruta a precio $r$, incluso con retrocesos, queda acotado por
$$
       \sum_i(l_i' f_r(a_i)+v_0 d_i)
                 \le\sum_i l_i f_r(a_i)\le w T
$$
porque $f_r(a)\ge v_0$. El silencio final congela esta cota. La probabilidad total es al menos
$$
       \tfrac12\exp\{-bT-\textstyle\sum_i d_i
                         -\sum_i l_i'I(a_i)-C\ell(T)\},
$$
donde el primer sumatorio incluye también los términos eliminados. Por el coste de la combinación inicial se obtiene la primera cota de (400). En tiempos acotados basta el silencio total. Al dividir por $T$ resulta (399). Si $w>0$ la misma tasa se obtiene para el suceso estricto por (401), usando umbrales menores que tienden a $w$. Para $w=0$ la probabilidad no estricta es $e^{-T}$ exactamente, pues una sola marca en el destino ya basta para una lectura positiva.
