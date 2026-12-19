# 069 · Transición en la ley de semilla con inclinación negativa

14 de diciembre de 2026, versión 1. BD lateral bilateral en $\mathbb Z$, ley ordinaria de tasa uno salvo inclinación indicada. Usamos 001 v2 §1, 002 v2 §§1–4, 065–067 v1 y 068 v1 §§2,4. El argumento para el valor de la presión toma la adenda B del dictamen de 065. Estudiaremos también la masa de accesibilidad y la anchura de la transición a tiempo finito.

## 1. La presión y la cuerda

Sea $F=H^+_{0,T}(0,n)$ desde una semilla de precio cero con $-\infty$ en los otros sitios, $\mathcal A$ el acceso y $c=|n|/T\le1$. El piso de lectura da $F=0$ en $\mathcal A^c$. Escribimos $E_T=T^{5/6}\log^{1/6}(2+T)$ y $\ell(T)=\log(2+T)$. Para $T\ge2$, uniformemente en todo entero $n$ con $|n|\le T$ y en $\lambda\ge0$,
$$
  -C\sqrt{T\ell(T)}
       \le\log\mathbb E e^{-\lambda F}
                  +T\min\{I(c),\lambda g(c)\}
       \le C E_T .
 \tag{417}
$$
La transición se debe al uso de la lectura con piso. En particular la presión no recupera toda la tasa no convexa de (412).

Para probarlo, si $0<c<1$, primero obtenemos
$$
    K(c,w)\ge\min\left\{I(c),(1-c)^2(1-w/g(c))^+\right\}
                    \qquad(w\ge0).
 \tag{418}
$$
En una combinación de 066 §1 de coste $C_*<I(c)$ admisible para $J_r(w+rc)$, sean $b$ la masa en el silencio y $p_i$ las masas en los parámetros $a_i$. Por convexidad de $I$ asignando velocidad cero al silencio, $\sum p_i a_i>c$. Elijamos $d\ge c$ tal que $u_i=\min(a_i,d)$ satisfacen $\sum p_i u_i=c$. Al ensayarlos en los $f_r(a_i)$ queda $\sum p_i g(u_i)\le w$.
Por monotonía de $g$ y su cuerda entre $c$ y uno,
$$
 \begin{aligned}
       \frac{w}{g(c)}
          &\ge 1-b-\frac{\sum_i p_i(u_i-c)^+}{1-c}\\
          &= 1-\frac{b+\sum_i p_i(c-a_i)^+}{1-c}.
 \end{aligned}
$$
Para la igualdad se usó $\sum_i p_i(u_i-c)=bc$. La tangente de $I$ a velocidad $c$ da $I(a)\ge (1-c)(c-a)^+$ pues $|\log c|\ge1-c$. Así $C_*\ge(1-c)(b+\sum_i p_i(c-a_i)^+)$ y queda (418).

Para $0<c<1$ se tiene $I(c)<(1-c)^2$ por $\log c<c-1$, de donde $K(c,w)\ge I(c)(1-w/g(c))^+$. En cero y uno se usa (405). Así para toda dirección considerada,
$$
    \inf_{w\ge0}\{K(c,w)+\lambda w\}
                         =\min\{I(c),\lambda g(c)\}.
 \tag{419}
$$
Basta ensayar los dos extremos $w=0,g(c)$ para la cota opuesta. En esos mismos umbrales, (404) da la primera desigualdad de (417). Para la segunda, si $c<1$ basta tomar $0<\lambda\le I(c)/g(c)\le1/v_0$ por monotonía y por $g(c)\ge(1-c)v_0$. En
$$
     \mathbb E e^{-\lambda F}
            =\lambda T\int_0^\infty e^{-\lambda T w}
                                      \mathbb P(F\le wT)\,dw
$$
se aplican (404) y (419) hasta $g(c)$ y se usa la cota uno después. El prefactor $1+\lambda T g(c)$ se absorbe en el error. Para $c=1$ o $\lambda=0$ basta el momento acotado por uno.

## 2. La parte accesible cerca del cambio de régimen

En el resto fijamos un compacto de direcciones $0<c_1\le c\le c_2<1$. Todas las cotas son uniformes en ese compacto para $T$ grande. Ponemos
$$
       p_T=\mathbb P(\mathcal A^c),\qquad
       M_T(\lambda)=\mathbb E[{\bf1}_{\mathcal A}e^{-\lambda F}],
       \qquad \lambda_c=I(c)/g(c).
$$
Para evitar una aproximación de parámetros, $c=|n|/T$ en todas estas fórmulas. La probabilidad $p_T$ es exactamente la de tener menos de $|n|$ puntos en una Poisson de media $T$ y
$$
         \log p_T=-T I(c)-\tfrac12\log T+O(1).
 \tag{420}
$$
En efecto la masa del último entero está entre dos múltiplos positivos de la de $|n|$ y las anteriores se suman con una razón a lo sumo $c_2$. Se usa $\log(n!)=(n+1/2)\log n-n+O(1)$ para $n\ge1$, que resulta al integrar $\log x$ por trapecios entre enteros desde uno, con errores sumables por su segunda derivada.

Existe $\delta>0$ fijo tal que para $0\le\lambda\le\lambda_c+\delta$,
$$
 \begin{aligned}
       -C&\le\log M_T(\lambda)+\lambda T g(c)\le C E_T,\\
   \frac{\mathbb E[{\bf1}_{\mathcal A}
             {\bf1}_{\{|F/T-g(c)|>\epsilon\}}e^{-\lambda F}]}
                 {M_T(\lambda)}
         &\le C_\epsilon e^{-d_\epsilon T}
                                         \qquad(\epsilon>0).
 \end{aligned}
 \tag{421}
$$
Para la cota inferior, en acceso $F+R(c)|n|$ está dominado por la recta de precio $R(c)$ en la orientación adecuada, de media a lo sumo $T v(R(c))$ y lectura no negativa aun en el fallo. Así
$$
              \mathbb E[F\mid\mathcal A]
                      \le T g(c)+C T p_T .
$$
Jensen y (420) dan el resultado.

Elijamos $0<w_0<\min(c_1,1)$ pequeño, menor que $\inf g(c)$ en el compacto. Por (414) con $z=w_0$, la probabilidad de $\mathcal A$ y $F\le w_0T$ es $\le e^{-T I(w_0)}$ con $I(w_0)>\sup I(c)$. En $w_0\le w\le g(c)$, por (418), para algún $\delta>0$ uniforme,
$$
        K(c,w)\ge(\lambda_c+2\delta)(g(c)-w).
$$
En efecto se tiene $(1-c)^2-I(c)$ separado de cero y $I(c)-\lambda_c(g(c)-w)\ge\lambda_c w_0$, también separado de cero. Hacemos $\delta$ menor para que $I(w_0)\ge(\lambda_c+2\delta)g(c)$. Por (404), en todos los niveles $0\le w\le g(c)$ resulta
$$
    \mathbb P(\mathcal A,F\le wT)
                 \le \exp\{C E_T-T(\lambda_c+2\delta)(g(c)-w)\}.
$$
Sumando las masas de los $O(T)$ enteros, en $0\le\lambda\le\lambda_c+\delta$ se obtiene el miembro superior de la primera línea de (421), con un factor extra $e^{-\delta\epsilon T}$ si se restringe a $F\le(g(c)-\epsilon)T$. Para $F>Tg(c)$ se usa la cota del peso en el extremo izquierdo. En $F>(g(c)+\epsilon)T$ la probabilidad ordinaria además es exponencialmente pequeña por (10). Esto demuestra (421).


## 3. Dos contribuciones y ventana de transición

Inclinemos ahora la ley completa por la densidad $e^{-\lambda F}/(p_T+M_T(\lambda))$ y llamemos $\mathbb P_\lambda$ a esa ley. Para $0\le\lambda\le\lambda_c$ se tiene $\mathbb P_\lambda(\mathcal A^c)\le C T^{-1/2}$ por (420) y (421). Para $\lambda\ge\lambda_c+\epsilon$, $\epsilon>0$ fija, se tiene $\mathbb P_\lambda(\mathcal A)\le C_\epsilon e^{-d_\epsilon T}$ y
$$
            \mathbb E e^{-\lambda F}
                      =p_T(1+O_\epsilon(e^{-d_\epsilon T})).
 \tag{422}
$$
Basta aplicar (421) en $\lambda_c+\min(\epsilon,\delta)$ y usar la monotonía de $M_T$.

Hay para $T$ grande un único $\lambda_T$ donde ambas contribuciones tienen el mismo peso, esto es $M_T(\lambda_T)=p_T$. En efecto $M_T$ es continua y estrictamente decreciente por la probabilidad positiva de un premio accesible positivo. Los extremos probados en el párrafo anterior encierran el cruce. Por (420)–(421),
$$
       \frac{\frac12\log T-C}{T g(c)}
               \le \lambda_T-\lambda_c\le C E_T/T .
 \tag{423}
$$
En todo compacto de valores reales de $z$,
$$
 \begin{aligned}
   \mathbb P_{\lambda_T+z/T}(\mathcal A)
      &=\frac{1}{1+\exp(z g(c))}+o(1),\\
   \mathcal L_{\lambda_T+z/T}(F/T)
      &\simeq
       \frac{\delta_{g(c)}+\exp(zg(c))\,\delta_0}
            {1+\exp(zg(c))}.
 \end{aligned}
 \tag{424}
$$
La segunda aproximación es en distancia de funciones acotadas Lipschitz y para todos los momentos de orden fijo no negativo. El centro de esta ventana es el del equilibrio de pesos a horizonte $T$. Por (423) sustituirlo por el punto crítico límite sí modifica la aproximación.

Para justificarlo, (421) implica en su rango de parámetros
$$
       -T^{-1}(\log M_T)'(\lambda)
            =\mathbb E_\lambda[F/T\mid\mathcal A]= g(c)+o(1).
$$
La derivación y la convergencia de medias se justifican por el cono factorial de 001. Más explícitamente, $M_T(\lambda)\ge e^{-C T}$, y para $u$ grande $\mathbb P(F>Tu)\le C\exp(-T u\log u/2)$. Así se tiene integrabilidad uniforme condicional de todos los órdenes en (421). Integramos desde $\lambda_T$ hasta $\lambda_T+z/T$ dentro de ese rango por (423). El cociente $M_T(\lambda_T+z/T)/p_T$ es $e^{-z g(c)+o(1)}$ uniformemente. Condicionalmente en acceso sigue valiendo (421) y sin acceso el valor es cero. Esto prueba (424), con toda la uniformidad de §2. No se afirma esta descripción para $c=0$ ni para $c$ que tiende a cero.
