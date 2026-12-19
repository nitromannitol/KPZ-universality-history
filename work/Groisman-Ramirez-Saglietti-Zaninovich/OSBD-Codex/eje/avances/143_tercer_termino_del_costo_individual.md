# Tercer término del costo individual

**13 de diciembre de 2026.** Calculamos el término cuadrático lateral del potencial de retorno de [03]. El valor obtenido corresponde a la contribución individual en [142, (3)]. Queda aparte el efecto de la interacción de dos filas vecinas.

## 1. Desarrollo

Con las constantes de [03, (7) y (13)] y [114, §1] escribimos
$$
 \begin{split}
 c&=\frac{\sqrt3}{2\pi},\qquad
 A=s_*+\frac16+\frac3{2\sqrt5},\\
 B&=-\frac56+\frac{13}{10\sqrt5}+5c,\\
 c_{\rm ind}&=3\kappa-2\kappa^2 A+\kappa^3 A^2-\kappa^2 B .
 \end{split}
$$
Para $D=\sqrt\lambda\to\infty$ se tiene
$$
      \frac{\kappa_D}{(1+D)^2}
          =\frac{\kappa}{\lambda}-\frac{b_P}{\lambda^{3/2}}
                +\frac{c_{\rm ind}}{\lambda^2}
                   +O\left(\frac{\log\lambda}{\lambda^{5/2}}\right).
                                                                    \tag{1}
$$
Numéricamente $c_{\rm ind}\simeq0.73587318$. La prueba sólo requiere las fórmulas de conteo y retorno de [03], sin los resultados sobre las interacciones.

Sea $x=D^{-1}$, $\mu=1+x$. En [03, §2] se define
$$
 G_\mu=\sum_{m\ge n\ge0}F(m,m,n)\frac{\mu^{2m}}{(2\mu+1)^{2m+n+1}}
       =\int_0^\infty p_t^\mu\,dt .
$$
Escribimos $W_{m,n}$ para el sumando a $\mu=1$ y $d=m-n$. Además del valor $G=G_1=5/3-9c/2$ y de $G'_1=2/3-2G$ probaremos
$$
             G_{1+x}=G+xG'_1+\frac{x^2}2(8-28c)
                              +O(x^3\log(2/x)).                  \tag{2}
$$

Para legitimarlo, [03, (5)] sigue siendo válida para $r=3$ con la cota $C t^{-1}(1+x^2t)$ si $t\ge1$. En efecto la tercera derivada del producto de las dos masas de media $\mu t$ lo multiplica por
$$
      L^3-\frac{6m}{\mu^2}L+\frac{4m}{\mu^3},
                         \qquad L=2(m-\mu t)/\mu.
$$
El módulo del factor es $\le C(t^{3/2}+|m-\mu t|^3)$ para $1\le\mu\le3/2$. En $m<t/2$ se usa Chernoff. En el resto, al quitar una masa de Poisson a costo $Ct^{-1/2}$, se aplica el mismo cálculo de [03, §2] con momentos centrados hasta orden cinco. En $t\le1$ la suma de módulos de las derivadas está uniformemente acotada por momentos ordinarios. Integrando el resto de Taylor hasta $x^{-2}$ se obtiene $O(x^3\log(2/x))$. En $t>x^{-2}$, (5) de [03] con $r=0$ a $\mu=1+x$ y $r=0,1,2$ a $\mu=1$ da $O(x^3)$ al integrar por separado y aplicar los factores $x^r$. Los coeficientes de Taylor hasta orden dos se obtienen sumando e integrando los coeficientes de cada término en uno, por la estimación del resto anterior y las cotas integrables para la suma de módulos en uno. Derivando el sumando de $G_\mu$ dos veces y evaluando en uno, el coeficiente de $x^2/2$ es
$$
           \sum_{m\ge n\ge0} W_{m,n}
                   \left[\frac49(d^2-3d+2)-\frac23 m\right].     \tag{3}
$$
En efecto la derivada logarítmica vale $2(d-1)/3$ y su derivada es $-2m+4(2m+n+1)/9$.

## 2. Dos momentos del hueco en la salida superior

En la representación por tres relojes de tasa uno de [03, §4], pasamos a posiciones en orden estricto, partiendo de $(2,1,0)$, y se mata en la primera colisión. Las brechas sucesivas $a,b$ parten de $(1,1)$ y los tres tipos de salto las cambian en $(1,0),(-1,1),(0,-1)$. Por conteo de palabras de [03, (1)] o reflexión, la ocupación media del estado con coordenadas $(m+2,m+1,n)$ antes de morir es $W_{m,n}$. En ese estado $a=1,b=d+1$.

En todas las posiciones previas a la muerte las dos funciones
$$
                              b,\qquad b(2a+b)
$$
tienen generador libre nulo, por sustitución de los tres saltos. Ambas se anulan en $b=0$. En $a=0$ tras el salto de tipo dos sus valores son $d+2$ y $(d+2)^2$, respectivamente. Así al matarlas en ambas colisiones, los únicos términos del generador son los opuestos de estos valores a razón uno en $a=1$. La fórmula de Dynkin, primero a tiempo finito, da
$$
        \sum (d+2) W_{m,n}=1,\qquad
        \sum (d+2)^2 W_{m,n}=3.                                  \tag{4}
$$
Para el límite se usa como en [03, §4] la masa con supervivencia en $y_1>y_2>y_3\ge0$,
$$
        t^{-3}\prod_{i<j}(y_i-y_j)
                     \prod_i\Pr(\operatorname{Pois}(t)=y_i).
$$
Al multiplicar por cualquiera de los dos polinomios, el grado en diferencias es a lo sumo cinco. Por momentos centrados la esperanza con supervivencia es $O(t^{-1/2})$ para $t\ge1$. En horizonte acotado los momentos necesarios se dominan por los del total de saltos. En particular $\sum d W_{m,n}=1-2G$ y $\sum d^2 W_{m,n}=4G-1$.

## 3. Un momento de la posición en la salida y evaluación

Tomemos $A_m,b_m,F_m,C_m$ de [03, §4]. En particular
$$
 \begin{aligned}
 A_m&=\frac{\binom{2m}{m}}{2(m+1)4^m},
 & C_m&=\frac{(3m)!}{(m!)^3 27^m},\\
 b_m&=\frac{3m+1}{6(m+1)^2(m+2)}C_m,
 & F_m&=\Pr\{\operatorname{Bin}(3m+1,1/3)\le m\}.
 \end{aligned}
$$
Por [03, (11)] y el cálculo siguiente a esa fórmula,
$$
  \sum_{n=0}^m W_{m,n}=(A_m-A_{m+1})F_m+b_m,\qquad
              A_m(F_m-F_{m-1})=-b_{m-1}/9\quad(m\ge1).
$$
El cociente de $A_{m+1}$ y $A_m$ es $(m+1/2)/(m+2)$. Por tanto
$$
 \sum_{j\ge m}A_j=2(m+1)A_m,\qquad
    m(A_m-A_{m+1})=\tfrac32 A_m-2(A_m-A_{m+1}).
$$
La primera se comprueba por diferencia usando $m A_m\to0$. La suma por partes y $F_0=2/3$ dan
$$
 \sum_{m\ge0}A_m F_m
       =\frac23-\frac29 \sum_{m\ge0}(m+2)b_m .
$$
Por otro lado, directamente con el cociente de $C_m$,
$$
       (27m+9)C_m-(27m+36) C_{m+1}
                  =\frac{3m+1}{(m+1)^2}C_m=6(m+2)b_m .
$$
Como $m C_m\to c$, resulta $\sum(m+2)b_m=3/2-9c/2$. Todas las sumas son convergentes también en módulo porque $A_m=O((m+1)^{-3/2})$ y $b_m=O((m+1)^{-3})$. En consecuencia
$$
 \begin{split}
       \sum m W_{m,n}
       &=\tfrac32\sum A_m F_m-2G+\sum (m+2)b_m\\
       &=1-2G+\tfrac23\sum(m+2)b_m=6c-\tfrac43 .
 \end{split}                                                       \tag{5}
$$
Sustituyendo (4) y (5) en (3) sale $\frac49(12G-4)-\frac23(6c-4/3)=8-28c$, que prueba (2).

Finalmente, en [03, (7)] se usa $z(\mu)=1+(1+\sqrt{1+4\mu})/(2\mu)$ y $\kappa_D=(z(\mu)-\mu G_\mu)^{-1}$. Por Taylor, $z'(1)=-1/2-3/(2\sqrt5)$ y $z''(1)=1+13/(5\sqrt5)$. Con (2),
$$
        z(1+x)-(1+x)G_{1+x}
              =\kappa^{-1}-Ax+Bx^2+O(x^3\log(2/x)).
$$
Se invierte alrededor de la constante estrictamente positiva $\kappa^{-1}$ y se multiplica por $x^2/(1+x)^2$. El coeficiente de $x^3$ es $\kappa^2 A-2\kappa=-b_P$ y el de $x^4$ es $c_{\rm ind}$. Así se obtiene (1).

Si se aplica [142, (3)] a $\ell=\lambda$, la existencia del límite de $\lambda^2(v(\lambda)-v_2(\lambda))$ equivale a la del límite de $\lambda^2 J_M(U)$ para una elección determinista admitida en esa nota, y la suma de los límites sería $c_{\rm ind}$. Para evaluar la segunda cantidad hace falta estudiar la ley de la pareja.
