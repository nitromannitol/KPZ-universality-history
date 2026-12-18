# 070 · Precio inicial del déficit y curvatura de la tasa de semilla

14 de diciembre de 2026, versión 1. BD bilateral lateral en la recta, ley ordinaria de tasa uno, rectas de pendiente de gradiente $q$ y semilla de precio cero en un sitio con piso sólo al leer. Se usan 002 v2 §1, 003b v2 §2, 009 v2, 032 v1 §3, 051 v1 §1 y 065–068 v1. Desarrollamos la adenda A del dictamen de 065 y estudiamos además la corrección al primer orden. Por reflexión se consideran direcciones y pendientes no negativas.

## 1. Un intervalo de precios suficiente

Con $I(a)=1-a+a\log a$, $I(0)=1$, $v_0=v(0)$, $R=-g'$ y $f_q(a)=\max_{0\le b\le a}(g(b)+qb)$, sean $J_q,K$ las tasas de (399) y (403). Para $0<c<1$ escribamos $d_c=(1-c)/|\log c|$ y $d_0=0$. Entonces $c<d_c<1$ si $0<c<1$ y
$$
 K(c,w)=\min\left\{I(c),\min_{R(c)\le q\le R(d_c)}
                          J_q(w+qc)\right\}
                      \quad(0\le c<1,\ w\ge0).
 \tag{425}
$$
En cero vale por (405). Si $c>0$, (403) y (405) dan la cota superior. Consideremos una combinación admisible en $J_r(w+rc)$ de coste menor que $I(c)$, con masas $p_i$ en parámetros $a_i$ y el resto en silencio. La tangente de $I$ en $c$ implica
$$
       \min(a,d_c)\ge c+\frac{I(a)-I(c)}{\log c}.
$$
Para $a\ge d_c$ basta $I(a)\ge0$. Contando el silencio como velocidad cero resulta $\sum p_i\min(a_i,d_c)>c$. Por continuidad hay $d\in[c,d_c]$ tal que $u_i=\min(a_i,d)$ satisfacen $\sum p_i u_i=c$. A precio $q=R(d)$ vale $f_q(a_i)=g(u_i)+qu_i$ por concavidad. Ensayando $u_i$ a precio $r$ se tiene
$$
         \sum p_i f_q(a_i)\le\sum p_i f_r(a_i)+(q-r)c
                              \le w+qc .
$$
El cambio de precio conserva el coste y (401) asegura la existencia del mínimo. Esto prueba (425).


## 2. El tramo inicial de la tasa de recta

Para $0<h<1$ y $0\le q\le R(h)$ definamos
$$
   D(q)=\max\left\{v(q),\ \max_{0\le a\le h}
                \frac{v(q)-f_q(a)}{I(a)}\right\},\qquad
            \beta(q)=1/D(q).
$$
Nada cambia al ampliar $h$ ya que $f_q(a)=v(q)$ para $a\ge h$. La función $D$ es convexa, no decreciente y Lipschitz en este intervalo. En efecto, para cada $a$, $v(q)-f_q(a)$ es cero hasta $R(a)$ y luego coincide con la función convexa $v(q)-g(a)-qa$ que tiene mínimo cero allí. Esto incluye $a=0$. El denominador es al menos $I(h)>0$. Por (394) y (399),
$$
 \begin{aligned}
    \chi_q(\lambda)=\lambda v(q)&\quad\Longleftrightarrow\quad
                             0\le\lambda\le\beta(q)
                                        \qquad(\lambda\ge0),\\
    J_q(z)&\ge\beta(q)(v(q)-z) \qquad(z\ge0),\\
    J_q(v(q)-x)&=\beta(q)x\qquad (0\le x\le v_0 I(h)).
 \end{aligned}
 \tag{426}
$$
En efecto $\lambda v(q)$ es mínimo exactamente si se compara favorablemente con el coste de silencio y cada punto de la curva de 066. La recta de apoyo con ese $\beta$ une el punto $(v(q),0)$ al silencio o a un punto activo de parámetro $a\le h$, a distancia horizontal $D(q) I(a)\ge v_0 I(h)$. Todo el segmento es admisible.


Hay $c_0>0$ tal que en todo $0\le c\le c_0$, $w\ge0$,
$$
  K(c,w)=\min\left\{I(c),\
              \left(1-\sup_{q\ge0}\frac{w+qc}{v(q)}\right)^+\right\}.
 \tag{427}
$$
En efecto tomemos $e\in(0,1)$ con $R(e)>0$ por 009. Si $q\le\min(R(e),v_0 I(e)/2)$, resulta $D(q)=v(q)$ por $v(q)-f_q(a)\le q$. El silencio da $J_q(z)\le(1-z/v(q))^+$ a todo precio y la cota se alcanza para esos $q$ pequeños por (426). Como $R(d_c)\to0$ al bajar $c$ a cero, basta (425). Si $0<c\le c_0$, el extremo de (412) es por tanto
$$
   w_*(c)=(1-I(c))g\left(\frac{c}{1-I(c)}\right)
             \sim v_0 c|\log c|\qquad(c\downarrow0).
 \tag{428}
$$
En efecto $1-I(c)>c$ y la condición para que el segundo término de (427) sea al menos $I(c)$ es $w\le\inf_q\{(1-I(c))v(q)-qc\}$.

## 3. Corrección debida a la variación de la pendiente

Fijemos $0\le c\le b<1$ y escojamos $h<1$ estrictamente mayor que todos los $d_c$ de ese compacto. Escribamos $r=R(c)$ y
$$
     B_c(q)=v(q)-qc-g(c),\qquad
     U_c(s)=\int_c^{c+s}(R(a)-r)\,da\qquad(0\le s\le h-c).
$$
Para $s$ en ese intervalo, por dualidad,
$$
      U_c(s)=\max_{r\le q\le R(h)}
                    \{s(q-r)-B_c(q)\},
$$
con máximo en $R(c+s)$. Para $x\ge0$ suficientemente pequeño, uniformemente en $c$,
$$
 \begin{aligned}
 y=K(c,g(c)-x)&=\min_{r\le q\le R(h)}
                              \frac{x+B_c(q)}{D(q)},\\
 x-yD(r)&=\max_{r\le q\le R(h)}
                     \{y(D(q)-D(r))-B_c(q)\}.
 \end{aligned}
 \tag{429}
$$

En (425) se puede ampliar el intervalo hasta $R(h)$ por (403). El término $I(c)$ se descarta por $I(c)\ge I(b)>0$ y el ensayo $q=r$ en (426). Allí mismo se obtiene la cota inferior de la primera igualdad de (429). En el minimizador de la fracción se tiene $x+B_c(q)\le C x$ por el mismo ensayo y por acotación de $D$. Esto permite usar el segmento de igualdad de (426) y prueba la fórmula. La segunda línea es una reescritura. En particular $y$ es cóncava como función de $x$ en este intervalo.

Si $L$ es una constante de Lipschitz positiva para $D$ hasta $R(h)$, se tiene $0\le x-yD(r)\le U_c(L y)$ para $x$ pequeño. Por tanto
$$
 \begin{aligned}
    0\le \beta(r)x-y
      &\le C x\{R(c+C x)-R(c)\}\\
      &\le C x\,\log^{-\gamma}(\mathrm e+1/x)\qquad (x>0).
 \end{aligned}
 \tag{430}
$$
Se usó (302). En compactos de direcciones interiores de $\mathcal I$ con $R(c)>0$ se admite $C x^{3/2}\log^3(\mathrm e+1/x)$ por (186).

En cada $c$ fijo con derivada derecha finita $R'_+(c)$ se cumple
$$
   K(c,g(c)-x)
      =\beta(r)x-\tfrac12\beta(r)^3 D'_+(r)^2 R'_+(c)x^2
                  +o(x^2).
 \tag{431}
$$
El segundo término se interpreta como cero si $R'_+(c)=0$, aun cuando $r=r_*$. En ese caso basta (430). Si $R'_+(c)>0$ entonces $r<R(h)$. Sea $m=D'_+(r)\ge0$. En (429) la convexidad de $D$ da $x-yD(r)\ge U_c(my)$. A la inversa, los maximizadores tienden a $r$ cuando $x\downarrow0$ por compacidad y unicidad del cero de $B_c$. Se tiene allí $D(q)-D(r)\le(m+o(1))(q-r)$ y por tanto $x-yD(r)\le U_c((m+o(1))y)$.

Como $U_c(s)=R'_+(c)s^2/2+o(s^2)$ y $y/x\to\beta(r)$, queda (431). Si además $c>0$, entonces $m>0$. En efecto, para $r>0$ se tiene $D(r)\ge v(r)>v_0=D(0)$ por el apoyo único de $g$ en cero, y basta convexidad. Para $r=0$ se usa $D(q)=v(q)$ cerca de cero y $c\in\partial v(0)$.

## 4. Escala de validez en probabilidades

En (404) tomemos $c=|n|/T\le b<1$ y $u/T\to0$, $u/(T^{5/6}\ell(T)^{1/6})\to\infty$, $\ell(T)=\log(2+T)$. Se tiene uniformemente en esas sucesiones
$$
   u^{-1}\log\mathbb P\{H^+_{0,T}(0,n)\le T g(c)-u\}
                       =-\beta(R(c))+o(1).
 \tag{432}
$$
Se aplica (430) en $x=u/T$. Para la recta a precio $q\in[0,R(h)]$ con el centro $T v(q)$ se tiene el mismo resultado con $\beta(q)$ si $u\gg T^{5/6}$ y $u=o(T)$, por (400) y (426). En (431) la expansión es de la tasa límite. Usarla al segundo orden en el logaritmo de la probabilidad exige además que el error de tiempo finito sea $o(u^2/T)$ y controlar la dirección a la que se aplica.
