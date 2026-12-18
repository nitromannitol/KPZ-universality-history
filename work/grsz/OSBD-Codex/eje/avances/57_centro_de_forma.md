# Sustitución de los centros de caja por la forma y una recta de apoyo

**13 de diciembre de 2026.** Se aprovecha la libertad de tomar en [55] una potencia mayor que la necesaria para la observación. Para comparar una altura polinómica grande con la forma de [56] se necesita un control uniforme al dejar crecer a infinito el número de franjas de esa altura. Sólo se cuentan las posiciones en que un exceso supera un nivel dado.

## 1. Enunciado

Fijemos $\nu\ge1$ y hagamos $\ell\to\infty$. Tomemos los parámetros y centros de [55] con exponente de altura **$\nu+3$**. Usamos $s_d,w_d,\mathcal Z_{d,\lambda}$ con esa convención. Para $1\le d<m_0$ extendemos los centros poniendo $A_d=a$, $B_d=b$ como en la base. Escribimos
$$
  g(\lambda)=\lim_{r\to\infty} r^{-1}\mathbb E K_r^0(0,r\lambda),\qquad
  \partial^+g(\lambda)
    =\{b_*:g(\mu)\le g(\lambda)+b_*(\mu-\lambda)\ \ (\mu>1)\}.
$$
La existencia de la forma y de pendientes de apoyo en todo punto interior resulta de [56] y la concavidad. Se puede tomar por ejemplo la derivada por la derecha.

**Proposición.** Para $1\le d\le\ell^\nu$, $0.95\ell\le\lambda\le1.05\ell$, $b_*\in\partial^+g(\lambda)$, con $\widetilde e_d=e_{\max(d,m_0)}$,
$$
   \frac{d|g(\lambda)-A_d(\lambda)|}{s_d}
        \le C\widetilde e_d,\qquad
   \frac{w_d|b_*-B_d(\lambda)|}{s_d}
        \le C\sqrt{\widetilde e_d}.                            \tag{1}
$$
Se puede usar asimismo (3) de [55] para $d\ge m_0$ por (4) de esa nota. En particular, sin exigir diferenciabilidad,
$$
           b_*=1+\lambda^{-1/2}+o(\lambda^{-1/2}),\qquad
           g(\lambda)-\lambda b_*=(1+o(1))\sqrt\lambda .          \tag{2}
$$
El resultado incluye los centros necesarios tanto para los valores centrales como para ventanas de desplazamiento acotado en las unidades $w_d$.

## 2. Exceso de una franja larga desde una punta entera

Pongamos $q=\lfloor\ell^{\nu+2}\rfloor$ y consideremos ahora $0.9\ell\le\lambda\le1.1\ell$. Abreviemos $A=A_q(\lambda)$, $B=B_q(\lambda)$, $Z(V)=q A+B(V-q\lambda)$. Por [55, (2)] desde la base, o [44, (7)],
$$
     1+c/\sqrt\ell\le B\le2,\qquad
                         A-\lambda B\ge c\sqrt\ell              \tag{3}
$$
para una constante absoluta $c>0$ y $\ell$ grande. En un bloque de $q$ filas con posición inicial entera $j$ definimos
$$
     X(j)=\frac{1}{s_q}
         \sup_{V\in\mathbb Z_{\ge0}}\big(K_q^{\rm raw}(j,j+V)-Z(V)\big)_+ .
$$
En inviabilidad la parte positiva es cero. Para todo $k\ge1$ fijo,
$$
             \Pr\{X(j)>x\}\le C_k\ell^{\nu+4} x^{-k}
                                     \qquad (x\ge1).             \tag{4}
$$
La ley no depende de $j$. Se dan los detalles porque el horizonte de $V$ no es polinómico.

* Si $\mu=V/q\in[3\ell/4,5\ell/4]$, tenemos $\mu,\lambda\in J_q$. Por [43, (4)] con $z=(V-q\lambda)/w_q$ se tiene
$$
              \mathcal Z_{q,\mu}(V)-Z(V)
                                  \le s_q(C e_q-c' z^2).
$$
[55, §1, parte 3] en la carta de $\mu$, en el origen, acota uniformemente el momento de orden $k$ de la parte positiva normalizada, pues el piso sólo puede aumentar el peso y $s_q(\mu)/s_q(\lambda)$ es acotado. Son $\le C\ell^{\nu+3}$ enteros.
* Para las demás duraciones hasta $\ell^{\nu+6}$, [44, (8)] elimina el exceso salvo fallo de orden arbitrario en $\ell$. En efecto la razón $V/(q\lambda)$ está alejada de uno y $q^{2/3}$ domina el polilogaritmo. La suma de todas las cuentas en las $q$ filas y esa ventana tiene momentos polinómicos en $\ell$. Por Cauchy–Schwarz el máximo del exceso en esas duraciones, normalizado por $s_q$, aporta a lo sumo uno al momento de orden $k$ para $\ell$ grande.
* Para $V>\ell^{\nu+6}$ hacemos la cuenta de [56, (3)] conservando la cota de cardinal $(V+1)^q$ de los redondeos. Para cada redondeo fijo la cuenta superior es de Poisson de media $V+q$. Aplicando la exponencial de parámetro $c_1/\sqrt\ell$ con $c_1>0$ pequeño, (3) y $e^z\le1+C z^2+z$ para $0\le z\le1$ dan
$$
       \Pr\{K_q^{\rm raw}(j,j+V)>Z(V)+s_q x\}
       \le \exp\{q\log(V+1)-c_2 V/\ell-c_1 q^{1/3}\sqrt{\lambda/\ell}\,x\}.
$$
En efecto el exceso lineal del umbral sobre la media incluye $c V/\sqrt\ell$ y el término de $q$ supera la corrección de la media. Para $\ell$ grande $q\log(V+1)\le c_2 V/(2\ell)$ en todo el rango. Se suma sobre $V$ y queda una cola exponencial en $x$ con prefactor acotado.

Los tres casos con Markov dan (4). Este argumento no utiliza estimaciones de los centros en alturas arbitrariamente grandes con $\ell$ fijo.

## 3. Selección de los bloques con exceso

A altura $nq$ con $n\ge1$ arbitrario usemos $n$ bloques disjuntos de $q$ filas. Sean $X_i(j)$ los excesos de §2 en el bloque $i$. Los campos de índices $i$ distintos son independientes. Dentro de cada uno no se supone independencia en $j$. Sea $N=\lfloor nq\lambda\rfloor$ y
$$
      L_n(x)=\max_{0\le j_1\le\cdots\le j_n\le N}
                            \sum_{i=1}^n{\bf1}\{X_i(j_i)>x\},
$$
donde las posiciones son enteras. Si $p_x=\Pr\{X(0)>x\}$, entonces para $1\le l\le n$,
$$
   \Pr\{L_n(x)\ge l\}
      \le {n\choose l}{N+l\choose l}p_x^l
      \le \big[C q\ell p_x(n/l)^2\big]^l .                      \tag{5}
$$
Sólo se seleccionan los $l$ índices marcados y sus posiciones ordenadas, que son deterministas en cada término. Es la independencia de los bloques distintos lo que permite el producto $p_x^l$.
Pongamos $a_x=(C q\ell p_x)^{1/2}$. Para $l\ge 2 n a_x$, (5) está acotado por $4^{-l}$. Si $n a_x\ge1/2$, sumando primero los términos menores con la cota uno obtenemos $\mathbb E L_n(x)\le C n a_x$. Si $n a_x<1/2$, la suma está acotada por $\sum_{l\ge1}(n a_x)^{2l}\le C (n a_x)^2$. En particular $\mathbb E L_n(x)/n\le C\min(1,a_x)$. Por integración y (4), para todo $\beta>0$ fijo
$$
  \frac1n\mathbb E
      \max_{0\le j_1\le\cdots\le j_n\le N}\sum_i X_i(j_i)
           \le\int_0^\infty \frac{\mathbb E L_n(x)}{n}\,dx
           \le C_\beta\ell^\beta .                             \tag{6}
$$
Por ejemplo se corta en $x=\ell^\beta$ y se integra después $C_k\ell^{(2\nu+7)/2}x^{-k/2}$ con $k$ suficientemente grande. Esta cota es uniforme en $n$.

Si una trayectoria de visitas de altura $nq$ es viable en $[0,nq\lambda]$, sean $t_i$ sus cortes entre bloques. Redondeemos $t_{i-1}$ hacia abajo a $j_i$ y $t_i$ hacia arriba. El intervalo mayor conserva todas las visitas del bloque y el costo adicional de su recta $Z$ es $\le2B$. Por aditividad del centro en las duraciones originales, también en el máximo elegido con los relojes,
$$
       K_{nq}^0(0,nq\lambda)
              \le nq A+2nB+s_q\max_{0\le j_1\le\cdots\le j_n\le N}
                                           \sum_i X_i(j_i).
$$
En la inviabilidad el lado izquierdo es cero y la desigualdad vale por (3). Así (6) y [56, (2)], haciendo $n\to\infty$ con $\ell$ fijo, prueban
$$
                   g(\lambda)\le A_q(\lambda)
                                    +C_\beta \ell^\beta s_q/q.  \tag{7}
$$
## 4. Comparación inferior y cambio de altura

Para el sentido contrario tomemos en (1) de [56] la regla $T=\max(q\lambda-1,T_q)$ con $T_q$ el tiempo de las primeras visitas. Es admisible para $\ell$ suficientemente grande, pues
$$
     \mathbb E (T_q-q\lambda+1)_+
                       \le 2^{q+1}\exp(-(q\lambda-1)/2)<1
$$
por la exponencial de parámetro $1/2$. El peso es al menos $K_q^0(0,q\lambda-1)$. En la carta de $\lambda$ el desplazamiento de ese valor es $-1/w_q$, y $K_q^0\ge K_q^f$. Por [55, §1, parte 3] en un compacto fijo y (3), $qg(\lambda)\ge q A_q(\lambda)-C s_q$.

De esta cota y (7) con $\beta=1/10$, usando [55, (2)] entre $d$ y $q$, se deduce para $m_0\le d\le\ell^\nu$
$$
    d|g(\lambda)-A_d(\lambda)|/s_d
        \le C e_d + C\ell^{1/10}(d/q)^{2/3}
        \le C' e_d .                                            \tag{8}
$$
En efecto $d/q\le 2\ell^{-2}$ y $e_d\ge\ell^{-1/500}$. Esta elección de la altura $q$ requiere disponer de [55] para un grado polinómico algo mayor que $\nu$. La cota es uniforme para $0.9\ell\le\lambda\le1.1\ell$.

## 5. Pendientes de apoyo

Tomemos ahora la pendiente en el intervalo de §1. Para $m_0\le d\le\ell^\nu$ pongamos $\Delta=\sqrt{e_d}\,w_d/d$ y $\mu_\pm=\lambda\pm\Delta$. Ambas pertenecen al intervalo de (8) para $\ell$ grande. Por (8) para $\mu_\pm$ y $\lambda$ y por [43, (4)] con $z=\pm\sqrt{e_d}$,
$$
       d|g(\mu_\pm)-g(\lambda)-B_d(\lambda)(\mu_\pm-\lambda)|
                                               \le C e_d s_d .
$$
La desigualdad de la recta de apoyo implica la cota inferior para $b_*$ con el incremento positivo y la superior con el negativo. Dividir por $d\Delta$ da la segunda cota de (1). Para alturas inferiores a $m_0$ usamos ambas cotas en $m_0$, ya que los coeficientes se mantienen y los dos factores $d/s_d,w_d/s_d$ decrecen al disminuir $d$. Finalmente (1) en $m_0$ da (2) por los coeficientes de la base.

La comparación de pendientes no supuso que la función de forma tuviera segunda derivada. Tomando grados $\nu$ mayores se deduce incluso que el diámetro del conjunto de pendientes de apoyo en $\lambda$ es $O_L(\lambda^{-L})$ cuando $\lambda\to\infty$, para cada $L>0$ fijo. En efecto en (1) se puede tomar $\ell=\lambda$, $d=\lfloor\ell^\nu\rfloor$ y $s_d/w_d=1/(2\sqrt\lambda\,d^{1/3})$. Esto por sí solo no excluye saltos pequeños a valores finitos de $\lambda$.
