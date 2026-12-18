# Reducir la forma a una sola pareja con error de orden veintiún décimos

**13 de diciembre de 2026.** Se acota la contribución de las escalas colectivas tras incluir la interacción de dos filas vecinas. Esta nota usa [155]–[156]. No supone ninguna tasa de convergencia de la constante crítica de dos filas.

## 1. Estimación

Para $\lambda\to\infty$, en una raíz determinista de $M'\in[\lambda^{1.54},\lambda^P]$ filas de Poisson de tasa uno y tiempo $M'\lambda$, sea $Z_{i'}$ de [142, §1] en cualquier pareja determinista con márgenes de proporción fija. Con $D=\sqrt\lambda$ y $p(\lambda)=(1+D)^{-2}$,
$$
 \boxed{\quad
   |v(\lambda)-\kappa_Dp(\lambda)+\mathbb E_{M'} Z_{i'}|
                    \le C_\epsilon\lambda^{-21/10+\epsilon}.
 \quad}                                                            \tag{1}
$$
La constante admite dependencia de $P$, de los márgenes y de $\epsilon>0$. Se usan $v$ de [114] y $\kappa_D$ de [143]. La ley de los relojes y la convención de inviabilidad son las mismas que en [144, §1].

Fijamos $\ell=\lambda$, $1/4<\Gamma<4/15$, $0<\theta<\min(10^{-3},(4/15-\Gamma)/10)$ y
$$
  \delta=\Gamma-1/6,\quad \alpha=3\Gamma,\quad \tau=\alpha+\theta,
 \quad M=\lceil\ell^{1+\tau}\rceil,\quad
  R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
  H_0=2^{\lfloor(\log_2\ell)/3\rfloor}.
$$
En la raíz de $M$ filas y tiempo $M\lambda$ usamos el intervalo determinista $U$ de $R$ filas con márgenes $\ge M/5$ y su partición $\mathcal Q$ en hojas de tamaño $H_0$. Vamos a demostrar [154, (1)] con estos parámetros. Basta demostrar [154, (2)], es decir, para las mitades $A,B$ de cada padre de tamaño $H>H_0$, para todo $\epsilon'>0$,
$$
           |\mathbb E\delta(A,B)|\le C_{\epsilon',\Gamma}
                      \ell^{\epsilon'}q_H\ell^{-5/6-\Gamma}.        \tag{2}
$$
En efecto $0<\alpha<\tau<1$, así que [138, (4)] a esta raíz y $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$ dan el precio del paso a la forma. La suma en el árbol consume sólo una pérdida arbitraria adicional. La función de conjuntos $\delta$ se distingue del exponente $\delta$.

## 2. Alcance de las cotas de grupos

Ponemos $x=\log_\ell H-1$, $p=\max(x,0)/2$ sin argumento y $u=\min(x,0)$. Por [129, (3)] la esquina de ancho $l$ admite el mismo tratamiento que en [154, §1] con $\zeta=1/6$ en [138, §2], pues $H\le\ell^{1+3\Gamma}<\ell^{11/6}$. Hay a lo sumo $h$ parejas de la esquina a distancia $h$. Hasta $h\le\ell^\delta$ cuesta a lo sumo $C_{\epsilon'}\ell^{-2+2\delta+\epsilon'}$ y a distancias mayores cuesta $C_{\epsilon'}\ell^{p+\epsilon'} l^{5/3}\ell^{-5/2}$. El primer costo se absorbe por $3\delta<1/3$ y $H>H_0$. Para $x\le-3\Gamma/2$ tomamos $l=H/2$ y el segundo costo tiene potencia relativa a $q_H\ell^{-5/6}$ a lo sumo $2x/3\le-\Gamma$, sin contar pérdidas. En este caso no quedan más términos.

Para $-3\Gamma/2<x\le3\Gamma$ fijamos
$$
 \begin{split}
   y&=3(x-p-\Gamma)/5,\qquad
      l=\lfloor\ell^{1+y}/16\rfloor,\qquad m=\lfloor l/4\rfloor,\\
   a_d&=(\Gamma+u-y/3)/4+\theta,\qquad d=s_m\ell^{-a_d}.
 \end{split}
$$
Como $p+5y/3-x=-\Gamma$, queda pagada también esa esquina. Las otras tres diferencias de [129, (3)] tienen intervalos de tamaño entre $H/4$ y $H$, con $m$ filas libres a ambos lados de una frontera entre ellos y con distancia máxima de ésta al grupo derecho a lo sumo $H$, porque $y\le x$.

Para esas diferencias se aplica [156] con $n=3$. Verificamos los márgenes. Tenemos $-3\Gamma/2<y\le3\Gamma/10$, $a_d\ge\theta$, $m$ entre $\ell^{1/2}$ y $\ell^{6/5}$ para $\ell$ grande y $H/M\le\ell^{-\theta}$. En los topes de [126, §4] con [138, §1] para $x>0$, o de [136] para $x\le0$, se toman $b\lesssim\ell^{p+\xi}$, $B_{\rm tope}\lesssim\ell^{2p+\xi}$ con $\xi>0$ arbitrariamente pequeño. Usando $x=2p+u$ sale
$$
    d\asymp\ell^{5/6+p/4-\Gamma/2-\theta},\quad
    \log_\ell(d/\ell^{2p})\ \ge\
              5/6-25\Gamma/8-\theta+O(1/\log\ell).
$$
El segundo miembro es estrictamente positivo para $\ell$ grande por la elección de $\Gamma,\theta$. También $d/\sqrt\ell$ crece como potencia. Finalmente $T_H=b s_H/d^2\lesssim\ell^{z+\xi}$ con
$$
           z=p/2+x/3-5/6+\Gamma+2\theta
                    \le 11\Gamma/4-5/6+2\theta<0 .
$$
Todas las separaciones se satisfacen con márgenes fijos positivos, reduciendo $\xi$ y los exponentes de margen cuando corresponda.

## 3. Balance y sustitución de la pareja

Dividimos los seis sumandos de [156, (1)] por $q_H\ell^{-5/6-\Gamma}$ y omitimos las pérdidas arbitrariamente pequeñas. El factor $L_H$ de esa nota, antes de tal división, tiene potencia $2p-5/6-y/3+2u$. Usamos $Q_H=\ell^u$ y $s_H=\ell^{5/6+x/3}$. En el orden de la fórmula, las potencias de los cocientes quedan acotadas por
$$
\begin{split}
 z+1/6-2x/3+\Gamma
      &\le 5\Gamma/2-2/3+2\theta,\\
 z-x/3+\Gamma
      &\le 11\Gamma/4-5/6+2\theta,\\
 u-y/3+\Gamma-4a_d&=-4\theta,\\
 u-y/3+\Gamma+3p/4-5/6+\Gamma/2+\theta
      &\le 101\Gamma/40-5/6+\theta,\\
 u-y/3+\Gamma+3z
      &\le 183\Gamma/20-5/2+6\theta,\\
 p+u-1/3-2x/3+\Gamma&\le\Gamma-1/3 .
\end{split}
$$
Para comprobar los máximos, en cada uno de $[-3\Gamma/2,0]$ y $[0,3\Gamma]$ las expresiones son afines. La primera alcanza su máximo en el extremo izquierdo, la segunda, cuarta y quinta en el extremo derecho y la última en cero. Todas las cotas son estrictamente negativas. Con las pérdidas suficientemente pequeñas se obtiene (2).

En las hojas de $\mathcal Q$ usamos [142, (1)]. Por fila, las parejas no consecutivas y el agregado de las parejas consecutivas que cruzan los bordes de hojas cuestan en conjunto, con pérdida arbitraria,
$$
        C(H_0\ell^{-5/2}+H_0^{-1}\ell^{-2})
                           \le C'\ell^{-13/6}.
$$
Se ha usado [127, (1)] para las últimas. Queda restar $R^{-1}\sum_{i,i+1\in U}\mathbb E_M Z_i$. En cada sumando se pasa a la pareja de (1) por [144, (1)] a radio $\lceil\ell^{9/8}\rceil$, con error $\le C_{\epsilon'}\ell^{-2-83/600+\epsilon'}$ pues $M,M'\ge\ell^{1.54}$. El factor $(R-1)/R$ cuesta a lo sumo $C_{\epsilon'}\ell^{-2+\epsilon'}/R$ en la sustitución. Elegimos $4/15-\Gamma$ y las pérdidas arbitrarias tan pequeños que su suma sea menor que $\epsilon$. Así se obtiene (1). Para utilizar (1) a pleno orden con el coeficiente $J_*$ se necesita aún la comparación local a precisión $\lambda^{-1/10+\epsilon}$ después de multiplicar por $\lambda^2$.
