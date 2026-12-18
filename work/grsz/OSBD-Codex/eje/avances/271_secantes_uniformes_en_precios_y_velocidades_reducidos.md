# Secantes uniformes en precios y velocidades reducidos

**14 de diciembre de 2026. Objetivo B.** Usamos $M$ como unidad de precio, $M^{-2}$ como unidad de velocidad y $M^2$ como unidad de tiempo. Los compactos en estas unidades se trasladan con $M\to\infty$.

## 1. Enunciado

Fijemos $0<a<b<\infty$. Para $M$ suficientemente grande según ese intervalo definimos
$$
               C_M(p)=M^2 v'(Mp),\qquad -b\le p\le-a .
$$
Para cada $\epsilon>0$ fijo hay $d_\epsilon>0$, $C,d>0$ tales que para $-b\le p<p+h\le-a$,
$$
 \boxed{\displaystyle d_\epsilon h^{2+\epsilon}
   \le C_M(p+h)-C_M(p)
   \le C\exp(-d\sqrt{\log(2+1/h)}) .}                              \tag{1}
$$
El umbral de $M$ puede depender también de $\epsilon$. Si $p_1<p_2<p_3$ en el intervalo y $u_{ij}=(v(Mp_j)-v(Mp_i))/(M(p_j-p_i))$, entonces
$$
            M^2(u_{23}-u_{12})
                 \ge d_\epsilon\min(p_2-p_1,p_3-p_2)^{2+\epsilon}. \tag{2}
$$
En particular para velocidades reducidas $x,y$ en cualquier compacto fijo de $(0,\infty)$ y $P_M(x)=r(x/M^2)/M$, $0<|y-x|\le1$, se tiene
$$
 \exp(-C\log^2(C/|y-x|))\le |P_M(y)-P_M(x)|
                         \le C_\epsilon|y-x|^{1/(2+\epsilon)} .     \tag{3}
$$
Son cotas de dos lados y no se concluye todavía un equivalente de la curvatura puntual.

Para la parte superior, por [208, (4)–(5)] y (Inversas) como en [268] se tiene $C_M(p)=p^{-2}+O(M^{-3})$ uniformemente en el compacto, luego la diferencia es $\le C(h+M^{-3})$. Si $h\ge M^{-2}$ basta esta cota. Para $h<M^{-2}$ ponemos $u=\log(1/h)$. Por [268, (1)] la diferencia es también
$$
                 \le C M^2 e^{-d_0\sqrt{u/2}} .
$$
Si $\sqrt u\ge (6/d_0)\log M$ basta esta última y si no basta $CM^{-2}$. Así vale la segunda parte de (1).

## 2. Costos de los bloques y del origen común

Trabajamos en el acoplamiento ordenado estacionario de leyes ordinarias a precios $Mp_i$ de [211]–[212], con las entradas independientes del futuro. Si $S_l=h_0-h_l$, para cada $\delta>0$ y $q\ge2$ **fijos** tenemos uniformemente en $p\in[-b,-a]$ y $m\ge1$
$$
          \left\|\max_{0\le l\le m}|S_l-Mpl|\right\|_q
                              \le C_{q,\delta}M m^{1/2+\delta}.      \tag{4}
$$
En efecto $M_p=v'(Mp)^{-1/2}\asymp M$ por (3) de [208] y su expansión. Hasta $m\le M^{4/\delta}$ usamos [216, (2)] con un grado fijo suficientemente grande y $\ell=M_p^2$. Para $m>M^{4/\delta}$, (1) de [270] con $M_p$ y $q$ fijo sirve pues $M_p\le C m^{\delta/4}$ y el factor logarítmico a la potencia doce se paga con $C_{q,\delta}m^{\delta/2}$. Esta combinación no da control uniforme en $q$ para (4). Cuando se requieren órdenes crecientes conservamos [270].

Sea $\lambda_m(t)$ la probabilidad de distintos orígenes óptimos a edad $t$ de los destinos $0,m$ bajo una de las dos reglas extremas de 08 de densidad fija. Usamos (Balance-umbral) de 08 con versión y auditoría en [269, §1], esta vez para distancia $m$. La suma de las raíces de las varianzas de los indicadores $\{S_m>l\}$ es $\le C_\delta M m^{1/2+\delta}$ por (4) con $q=4$, centrando la suma de niveles en $Mpm$ y usando la cota de Markov fuera de ese ancho. Así para todo entero $R\ge1$,
$$
            \lambda_m(t)\le \frac mR+
                    C_\delta\sqrt{R/t}\,M m^{1/2+\delta},\qquad t>0.
$$
Si $t\ge M^2 m^{2+2\delta}$ tomamos $R=\lceil m(t/(M^2m^{2+2\delta}))^{1/3}\rceil$ y de otro modo usamos la cota uno. Resulta
$$
                  \lambda_m(t)
                 \le C_\delta\left(\frac{M^2m^{2+2\delta}}{t}\right)^{1/3}.
                                                                    \tag{5}
$$

## 3. Adelantamientos con costo uniforme

Aplicamos (Adelantamientos) de `../avances/auditoria_kpz/prueba/12_secantes.md`, e412e98c7777514d, con el dictamen de `lecturas/secantes.md` c8ccf52a4b2cf049, leídos el 14 de diciembre. Para la identidad de flujo basta un promedio de Cesàro y (4) en vez de la representación por filas independientes. Precisamos la deducción para separar las constantes.

Sea $f(\eta)=1+\eta^+$. Escribamos $a_i,b_i$ para las diferencias de los gradientes 2 menos 1 y 3 menos 2, y $A_i,B_i$ para las diferencias correspondientes de $f$. Son masas y cantidades que se mueven de $i$ a $i+1$ en la marca de $i$. Sus respectivas medias son $\alpha,\beta,\alpha u_{12},\beta u_{23}$ con $\alpha=M(p_2-p_1)$, $\beta=M(p_3-p_2)$. La identidad del generador para $b_0 a_k$ y $k\ge1$ es
$$
       0=\mathbb E[(B_{-1}-B_0)a_k+b_0(A_{k-1}-A_k)
                                            -{\bf1}_{\{k=1\}}B_0 A_0].
$$
Por estacionariedad, (4) y Cauchy–Schwarz todos los términos de compensación son integrables. Como $(b_0-B_0)A_0=0$, al sumar sobre $k=1,\ldots,N$ y trasladar se obtiene
$$
           \mathbb E B_0a_1=\mathbb E[B_0a_{N+1}-b_0 A_N].
$$
Promediando en $N$, los promedios de $a_{N+1}$ convergen en segunda norma a $\alpha$ por (4) con $\delta<1/2$. Para $A_N$ basta trasladar, dejando $A_0$ y promediando $b_{-N}$. Esto da $\mathbb E B_0 a_1=\alpha\beta(u_{23}-u_{12})$. Los límites se toman con los tres precios fijos.

Para $\mathcal H$ el suceso de un origen óptimo común a tiempo $-T$ hacia $0,2n$ en el equilibrio 2, el conteo de 12 da
$$
 \mathbb E\left[{\bf1}_{\mathcal H}
        \left(\sum_{i=1}^n a_i(0)\right)
        \left(\sum_{i=n+1}^{2n} b_i(0)\right)\right]
                       \le nT\alpha\beta(u_{23}-u_{12}).             \tag{6}
$$
En efecto la comparación con los dos caminos desde el origen común $z$ da $h_0^1(0)-h_0^2(0)\ge h_z^1(-T)-h_z^2(-T)$ y $h_{2n}^2(0)-h_{2n}^3(0)\le h_z^2(-T)-h_z^3(-T)$ con anclas enteras iniciales. Las unidades de la primera suma se encontraban a la derecha de $z$ y las de la segunda a su izquierda o en $z$, por la lectura de etiquetas de 12. Las fronteras de etiquetas se extienden al infinito por (4) en sucesiones diádicas y monotonía a inicio y fin, y son no crecientes en tiempo en cada fila. Las unidades $b$ van delante de las $a$ en cada fila, y si sale alguna $a$ salen todas las $b$ de esa fila. Asignando los $B_i a_{i+1}$ adelantamientos anteriores a la actualización a la fila final de la unidad $a$, la esperanza por fila se conserva por transporte estacionario. Cada pareja requerida tuvo un adelantamiento. La compensación y la identidad de flujo prueban (6).

Tomamos $0<\delta<1/2$, $h=\min(1,p_2-p_1,p_3-p_2)$ y
$$
    n=\lceil C_0 h^{-2/(1-2\delta)}\rceil,\qquad
    T=C_1 M^2 n^{2+2\delta}.
$$
La probabilidad de que alguna suma sea menor que la mitad de su media es $\le C_\delta h^{-4} n^{-2+4\delta}$ por (4) a orden cuatro. Elegimos $C_0$ suficientemente grande para que sea $\le1/4$. Por (5) con $m=2n$, para $C_1$ grande $\Pr(\mathcal H)\ge3/4$. De (6) obtenemos
$$
             M^2(u_{23}-u_{12})\ge M^2 n/(8T)
               \ge d_\delta h^{2(1+2\delta)/(1-2\delta)} .
$$
Elegimos $\delta$ chico para que el exponente sea $\le2+\epsilon$. La cota de las separaciones por $b-a$ permite retirar el tope uno reduciendo la constante. Esto demuestra (2). Por convexidad, tomando el precio intermedio en el punto medio de los extremos se concluye la primera parte de (1). Las inversas en (3) quedan en un compacto de precios reducidos negativos por [208, (4)] y se obtiene (3) al despejar en (1), aumentando $C$ para diferencias acotadas lejos de cero. $\square$
