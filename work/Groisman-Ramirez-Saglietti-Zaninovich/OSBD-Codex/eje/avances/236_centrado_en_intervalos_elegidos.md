# Centrado por la masa en intervalos escogidos con el equilibrio

**14 de diciembre de 2026.** Separamos una estimación del horizonte estacionario de su traslado a OSBD. En los relojes usamos la tasa absoluta de [222] también para los indicadores. El acoplamiento de perfiles que se usa para todos los bloques y el que determina la probabilidad del átomo pueden ser distintos.

## 1. Definiciones y resultado

Fijamos $\nu\ge1$, $n\le\ell^\nu$ entero, $n,\ell\to\infty$, $D=\sqrt{\ell n/2}$, $r=r(1/\ell)$ como en [212]. Sea $f$ una función real en $C([0,1])^2$, con $|f|\le1$ y constante Lipschitz $\le1$ en el máximo de las dos normas uniformes. Se fija antes de ver los perfiles. Para $0<l\le1$ tomamos la pareja **auxiliar** en equilibrio ordinario simultáneo con pendientes $r+Dl/n$ y $r-Dl/n$. Los signos $+,-$ se refieren a ese orden. Para cada $x$ entero definimos por interpolación lineal
$$
 X_x^\pm(j/n)=\frac{h_{x+j}^\pm-h_x^\pm+r j}{D}
       \quad(0\le j\le n),\qquad Z_x=X^-_x(1)-X^+_x(1).
$$
Se observa a tiempo determinista y $\mathbb E Z_x=2l$.

Sean $B,W$ brownianos estándar independientes en $[0,1]$, $L_l=B-W-l\,\mathrm{id}$ y $M_l(u)=\max_{0\le v\le u}(W(v)+lv)$. Para $0\le l\le1$ ponemos
$$
     c_l(f)=\mathbb E\int_0^{M_l(1)}
        e^{-2l q}f\big(L_l,L_l+2(M_l-q)^+\big)\,dq .
                                                                    \tag{1}
$$
En particular
$$
        |c_l(f)|\le C,\qquad |c_l(f)-c_0(f)|\le C l,\qquad
                      c_0(1)=\sqrt{2/\pi}.                        \tag{2}
$$
En efecto $\|M_l-M_0\|_\infty\le l$, el cambio del peso está acotado por $2lq$ y el máximo a deriva cero es normal plegado por reflexión.

Para enteros $m,k\ge1$ denotamos por $\mathcal I(m,k)$ las uniones de a lo sumo $k$ intervalos en $[0,m]$. En ese dominio, si $x=\lfloor nt\rfloor$, ponemos
$$
 F_n(t)=f(X^+_x,X^-_x)\mathbf 1_{\{Z_x>0\}}-c_l(f)Z_x.
$$
Existe $\eta>0$ según $\nu$ tal que para $1\le m\le n^\eta$ y $0<l\le1$,
$$
 \begin{split}
 \mathbb E\sup_{E\in\mathcal I(m,k)}\left|\int_E F_n(t)\,dt\right|
     &\le C\log(2m)\sqrt{k l m}+C n^{-\eta},\\
 \left\|\int_0^m |F_n(t)|\,dt\right\|_2
     &\le C(lm+\sqrt{l m^{3/2}})+C n^{-\eta}.
 \end{split}                                                       \tag{3}
$$
La primera cota permite cualquier elección de los intervalos en un espacio de probabilidad ampliado. En la segunda basta $C lm$ si $l\sqrt m\ge1$. En (3) el error aditivo es absoluto.

## 2. El par límite

Sea $(G_{-l/2},G_{l/2})$ el par del horizonte de [212]. Sobre dos brownianos bilaterales estándar independientes $B,W$ realizamos esa ley conjunta por
$$
 \begin{split}
        Y(t)&=W(t)+lt,\quad A(t)=\sup_{v\le t}Y(v),
               \quad Q(t)=A(t)-Y(t),\\
        L(t)&=B(t)-W(t)-lt,\quad U(t)=L(t)+2(A(t)-A(0)).
 \end{split}
$$
En [BSS, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242#page=63) las entradas independientes son $L$ y $B+W+l\,\mathrm{id}$ de varianza dos y derivas $-l,l$. Su diferencia en ese orden inverso es $2Y$. Como en [215, §4], $Q(t)$ es exponencial de parámetro $2l$ y es independiente de los incrementos futuros. Escribimos $P_t V(u)=V(t+u)-V(t)$, $0\le u\le1$, y
$$
 Z(t)=2(A(t+1)-A(t)),\qquad
 F(t)=f(P_t L,P_t U)\mathbf1_{\{Z(t)>0\}}-c_l(f)Z(t).
$$
Por estacionariedad de $Q$, $\mathbb E Z(t)=2l$. Dado $Q(t)=q$ se obtiene el par reanclado de (1) con los incrementos futuros de $B,W$ y $Z(t)=2(M_l(1)-q)^+$. La integración en $q$ da $\mathbb E F(t)=0$. Usaremos ambos perfiles conjuntamente, no sólo el proceso de sus diferencias.

## 3. Centrado del promedio browniano

Para cualquier intervalo $I=[a,b]\subset[0,\infty)$ de largo $h\ge1$,
$$
                 \mathbb E\left(\int_I F(t)\,dt\right)^2\le C l h.
                                                                    \tag{4}
$$
Sea $u(Q(t))$ la esperanza condicional de $F(t)$ dados los incrementos hasta $t$. Por §2 y la cola gaussiana del máximo futuro a deriva acotada,
$$
      |u(q)|+\mathbb E(F(t)^2\mid Q(t)=q)\le C e^{-c q^2}.
$$
El máximo no tiene átomos por reflexión a deriva nula y equivalencia de leyes en la unidad de tiempo bajo deriva acotada. Así $u$ es continua por convergencia dominada. En particular $\mathbb E F(t)^2\le C l$. La diferencia $F(t)-u(Q(t))$ está centrada condicionalmente al tiempo $t$ y es medible al tiempo $t+1$. Sus covarianzas se anulan a distancias de al menos uno. Integrando sobre la banda restante obtenemos (4) para la diferencia.

Para el término restante tomamos
$$
 g'(q)=-2\int_q^\infty e^{-2l(y-q)}u(y)\,dy,\qquad
 g(q)=-\int_q^\infty g'(y)\,dy .
$$
Se tiene $g'(0)=0$ por centrado, $g''/2-lg'=u$ y $|g(q)|+|g'(q)|\le C e^{-c' q^2}$ uniformemente incluso para $l$ pequeño. En $dQ=-dW-l\,dt+dA$ la medida $dA$ está soportada por los ceros de $Q$. Aplicamos Itô a $g(Q)$, sin contribución de $dA$, y queda
$$
         \int_I u(Q(t))\,dt=g(Q(b))-g(Q(a))+
                              \int_I g'(Q(t))\,dW(t).
$$
La esperanza de $(g^2+(g')^2)(Q(t))$ es $\le C l$ por la densidad de $Q(t)$. La isometría y $h\ge1$ concluyen (4).

Para un conjunto de $\mathcal I(m,k)$ se reúnen primero los intervalos superpuestos. Las celdas unitarias sólo parcialmente cubiertas aportan en módulo a lo sumo
$$
        \sqrt{2k}\left(\int_0^m F(t)^2\,dt\right)^{1/2}
$$
porque son a lo sumo $2k$ celdas. Las restantes celdas enteras elegidas se descomponen en intervalos diádicos maximales, a lo sumo $2k$ por nivel. En cada nivel el aporte absoluto está acotado por $\sqrt{2k}$ veces la raíz de la suma de los cuadrados de las integrales en **todos** los diádicos del nivel incluidos en $[0,m]$. Por (4) cada nivel cuesta en media a lo sumo $C\sqrt{k l m}$. La misma cota vale para las partes de celda. El supremo es medible por continuidad de la primitiva y se obtiene la primera línea de (3) para $F$, sin error aditivo.

Finalmente $|F|$ se domina por el indicador de masa y $C Z$. El indicador es la suma del término centrado para $f=1$ y $c_l(1)Z$. Por (4) basta considerar
$$
          \int_0^m Z(t)\,dt\le 2(A(m+1)-A(0)).
$$
Si $V=\max_{[0,m+1]}Y$, el incremento de $A$ es $(V-Q(0))^+$ y su segundo momento se acota por $\mathbb E[V^2\min(1,2lV)]$. Para $l\sqrt m\ge1$ usamos $\mathbb E V^2=O((lm)^2)$ y para $l\sqrt m<1$ usamos $2l\mathbb E V^3=O(lm^{3/2})$, en ambos casos por reflexión para la parte sin deriva. Esto prueba la segunda línea de (3) para $F$, sin el último error.

## 4. Acoplamiento y costo del átomo

Tomamos $\gamma$ de [222], reducida a menos de $1/100$ si es preciso. Usamos $m\le n^{\gamma/2}$ y el acoplamiento de **los dos perfiles** de índices $-l/2,l/2$ en $[-n^\gamma,n^\gamma]$. Salvo probabilidad $C n^{-4\gamma}$ la norma del error es $\le n^{-10\gamma}$. Por el módulo de cada marginal browniana sobre $[0,m+2]$, los desplazamientos de hasta $2/n$ cuestan $\le n^{-10\gamma}$ simultáneamente salvo fallo de cualquier potencia de $n$. Basta unir sobre la malla de paso $1/n$ aplicando reflexión en tramos de largo $4/n$ y agregar la deriva acotada. El reanclaje en $\lfloor nt\rfloor/n$ del perfil interpolado coincide exactamente con la interpolación del bloque. Así salvo el fallo total $C n^{-4\gamma}$ se tiene para todo $t\in[0,m]$
$$
 \big\|(X^+_{\lfloor nt\rfloor},X^-_{\lfloor nt\rfloor})
                           -(P_t L,P_t U)\big\|_\infty
                     \le C n^{-10\gamma}.                         \tag{5}
$$
Aquí no se necesita que el acoplamiento incluya $B,W$ de §2, basta la ley conjunta de los dos perfiles.

Para cada $t$ determinista, sean $V_n=\{Z_{\lfloor nt\rfloor}>0\}$ y $V=\{Z(t)>0\}$. Fuera del fallo en (5), $V\setminus V_n$ exige $0<Z(t)\le C n^{-10\gamma}$. Su probabilidad se acota por $C l n^{-10\gamma}$ condicionando en $M_l(1)$ en §2, pues la densidad del exceso pasado está acotada por $2l$. Por otro lado
$$
              |\Pr(V_n)-\Pr(V)|\le C n^{-4\gamma}
$$
por [222, (2)] y [215, (5)] para $a=t,b=t+1$ y la pareja de índices. Esto usa únicamente las leyes marginales de los dos sucesos. En consecuencia **en el propio acoplamiento (5)**
$$
       \Pr(V_n\triangle V)\le
          |\Pr(V_n)-\Pr(V)|+2\Pr(V\setminus V_n)
                                     \le C n^{-4\gamma}.           \tag{6}
$$
No se pide (6) simultáneamente en $t$ ni se suma el costo sobre $mn$ puntos.

Las variables $Z_x,Z(t)$ tienen cuartas normas acotadas uniformemente. Para los relojes usamos [216, (2)] con la dirección de cada pendiente, comparable con $1/\ell$ por [208, §2] y [212, §2], ampliando el grado fijo y agregando el desplazamiento de centro $l$. Para el límite bastan las marginales brownianas. De (5)–(6), la propiedad Lipschitz y Hölder sobre el fallo de (5) resulta
$$
          \sup_{0\le t\le m}\|F_n(t)-F(t)\|_2\le C n^{-\gamma}.
$$
Por Minkowski, la integral del módulo de la diferencia tiene segunda norma $\le C m n^{-\gamma}$. Esto prueba (3) tomando $\eta=\gamma/2$.

## 5. Dependencias y cambio de método

Los §§2–3 verifican el argumento browniano del [tomo IX, cap. 191 §§1–3](../../avances/objetivo_2/manuscrito_unidades.md), versión cbb0d2d5999dbbb7. El cap. 192 §§1–2 formula el paso a densidad fija. [Dictamen de IX, §§3 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, favorable bajo las respectivas hipótesis. Aquí el §4 reemplaza la normalización por susceptibilidad y el estimador interior de masa positiva pequeña. No se divide por $l$ el error de [222], no se supone una cota relativa discreta y no se usa (CU). La estimación del §3 depende sólo de la ley de dos índices del horizonte. Para los momentos discretos se conserva el alcance de [216, §5].
