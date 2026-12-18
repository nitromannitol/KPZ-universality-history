# Tres correcciones hasta el exponente 23/29

**13 de diciembre de 2026.** Usamos la selección por las dos particiones de [152] y la comparación por radios de [153]. El error de las filas no sucesivas dentro de cada hoja queda estrictamente por debajo del error de la comparación de leyes locales.

## 1. Estimación de todas las escalas superiores a las hojas

Mantenemos la ley de [140] con los siguientes parámetros nuevos. Para $1/5<\Gamma<2/9$ fijo elegimos $0<\theta<\min(1/100,(2/9-\Gamma)/10)$ y ponemos
$$
 \begin{split}
   \delta&=\Gamma-1/6,\quad \alpha=3\Gamma,\quad\tau=\alpha+\theta,\\
   M&=\lceil\ell^{1+\tau}\rceil,\quad
   R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
   H_0=2^{\lfloor(\log_2\ell)/4\rfloor}.
 \end{split}
$$
Elegimos $\lambda=\ell$, con $U$ determinista de $R$ filas, márgenes $\ge M/5$ en la raíz de duración $M\lambda$. Todos los costos, también en las hojas, usan la raíz entera. Sea $\mathcal Q$ la partición en hojas de $H_0$ filas y $\Delta_M(I)=\mathbb E D_I-\sum_{i\in I}\mathbb E c_i$ como en [140]. Se tiene
$$
      \left|v(\lambda)-\kappa_Dp(\lambda)-
                         R^{-1}\sum_{Q\in\mathcal Q}\Delta_M(Q)\right|
                         \le C_{\epsilon,\Gamma}\ell^{-2-\delta+\epsilon}
                                                                    \tag{1}
$$
para todo $\epsilon>0$, tomando $\theta$ fijo según $\Gamma$, $D=\sqrt\lambda$, $p(\lambda)=(1+D)^{-2}$.

En un padre de tamaño $H>H_0$, con hijos $A,B$, sean $x=\log_\ell H-1$, $p=\max(x,0)/2$, $u=\min(x,0)$. El $p$ sin argumento designa un exponente. Como en [140, (2)] necesitamos
$$
       |\mathbb E\delta(A,B)|\le C_{\epsilon,\Gamma}\ell^\epsilon
                                    q_H\ell^{-5/6-\Gamma},
                           \qquad q_H=H/\ell .                    \tag{2}
$$
Se distinguen aquí la función $\delta$ de [117, (1)] y el exponente $\delta$. En la esquina de [129, (3)] de anchura $l$ usamos [138, §2] con $\zeta=1/4$, pues $H\le\ell^{5/3}$. Como en [140, §2], el precio hasta distancia $\ell^\delta$ y desde allí se acota, respectivamente, con pérdida arbitraria, por
$$
       \ell^{-2+2\delta},\qquad \ell^p l^{5/3}\ell^{-5/2}.
$$
La primera cota usa a lo sumo $h$ parejas a distancia $h$ y queda absorbida por $H\ell^{-2-\delta}$ pues $3\delta<1/4$. Para la segunda usamos $l=H/2$ si $x\le-3\Gamma/2$, y en otro caso
$$
           y=3(x-p-\Gamma)/5,\qquad l=\lfloor\ell^{1+y}/16\rfloor,
                  \qquad m=\lfloor l/4\rfloor .
$$
La potencia relativa a $q_H\ell^{-5/6}$ es $2x/3\le-\Gamma$ o $p+5y/3-x=-\Gamma$, respectivamente. En el primer caso no queda ningún otro término. En el segundo, como $y\le x$, las tres interacciones de grupos separados de [129, (3)] tienen intervalos de longitudes entre $H/4$ y $H$ con distancia total en el padre a lo sumo $H$. Se elige para cada una una frontera en el centro del hueco dejando por lo menos $m$ filas libres a cada lado.

## 2. Grupos separados

Aquí aplicamos [152, (1)]. Fijamos
$$
   a_d=(\Gamma+u-y/3)/4+\theta,\qquad d=s_m\ell^{-a_d},
             \quad s_h=\sqrt\ell h^{1/3}.
$$
Se tiene $-3\Gamma/2<y\le3\Gamma/10$ y $a_d\ge\theta$ por la cuenta de [137, §2]. Usando $x=2p+u$ se obtiene
$$
                  d\asymp\ell^{5/6+p/4-\Gamma/2-\theta}.
$$
Así $m$ está entre $\ell^{2/3}$ y $\ell^{6/5}$ para $\ell$ grande con margen de potencia. También $B_{\rm tope}\lesssim\ell^{2p+\xi}$ y $b\lesssim\ell^{p+\xi}$ para los topes de [152], con $\xi$ arbitrariamente pequeño. Se verifica $2p\le3\Gamma<2/3$ y $5/6-\Gamma/2-\theta>2/3$. Por tanto $d$ supera tanto $B_{\rm tope}$ como $D$ con margen de potencia. Se tiene $H/M\le\ell^{-\theta}$, de modo que todas las hipótesis de [152] se satisfacen tomando sus márgenes de potencia suficientemente pequeños.

En (1) de esa nota $Q_H=\ell^u$. Enumerando los sumandos en el mismo orden, se obtienen las potencias siguientes después de dividir por $q_H\ell^{-5/6}$, sin contar pérdidas arbitrarias y usando $s_H\asymp\ell^{5/6+x/3}$.
$$
 \begin{split}
 E_{1a}&=p-\tfrac23(1+x)+x/3-2y/3+2a_d,\\
 E_{1b}&=p-\tfrac56+x/3-2y/3+2a_d,\\
 E_2&=2p-x+2u-y/3-4a_d,\\
 E_3&=3p-x+2u-5/6+x/3-y+2a_d,\\
 E_4&=p+u-(1+x)/3-y/3 .
 \end{split}
$$
En los intervalos $[-3\Gamma/2,0]$ y $[0,3\Gamma]$ las fórmulas son afines. La sustitución da
$$
 \begin{split}
 E_{1a}+\Gamma
   &=\tfrac32p-\tfrac56 x+\tfrac12u+2\Gamma-\tfrac23+2\theta
            \le\tfrac52\Gamma-\tfrac23+2\theta,\\
 E_{1b}+\Gamma
   &=\tfrac32p-\tfrac16 x+\tfrac12u+2\Gamma-\tfrac56+2\theta
            \le\tfrac{15}4\Gamma-\tfrac56+2\theta,\\
 E_2+\Gamma&=-4\theta,\\
 E_3+\Gamma&\le\tfrac{73}{20}\Gamma-\tfrac56+2\theta,\\
 E_4+\Gamma&\le\tfrac75\Gamma-\tfrac13 .
 \end{split}
$$
Para $E_3$ basta acotar $x/3\le\Gamma$ en el sumando del tamaño de la lista y repetir la tercera cuenta de [137, §2]. El máximo para $E_{1a}$ se alcanza en $-3\Gamma/2$, el de $E_{1b}$ en $3\Gamma$. Todas las cotas son estrictamente negativas por la elección de los parámetros. Esto prueba (2). Por [138, (4)] y la suma de las identidades del árbol como en [140, §3] se obtiene (1), pues $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}$.

## 3. Consecuencia para la forma y el campo

Con las constantes de [148, (1)] tenemos, para todo $\epsilon>0$,
$$
      \boxed{\quad |v(\lambda)-v_3(\lambda)|
                             \le C_\epsilon\lambda^{-37/18+\epsilon} .\quad}
                                                                    \tag{3}
$$
En efecto en cada hoja se aplica [142, (1)] sin cambio de raíz. El residuo de parejas no consecutivas por fila es $\le C_\epsilon H_0\ell^{-5/2+\epsilon}$ y el costo de completar las parejas separadas entre hojas es $\le C_\epsilon H_0^{-1}\ell^{-2+\epsilon}$ por [127, (1)]. Ambos son $O_\epsilon(\ell^{-9/4+\epsilon})$. El término de las parejas se resta como en [142]. Tenemos $M\ge\lambda^{1.54}$ y usamos [153, (1)] uniformemente en los índices. El factor $(R-1)/R$ difiere de uno en $O(1/R)$. Por [143, (1)] queda solamente el error de (1) y el de [153], a los órdenes aquí considerados. Elegimos $0<2/9-\Gamma<\epsilon/2$ y pérdidas menores que $\epsilon/2$ para concluir (3).

Las conclusiones [148, (3)–(4)] con el mismo centro de tres correcciones valen ahora para todo $1\le\nu<23/6$ fijo. En efecto en la prueba de [148, §2] la nueva cota de diferencia de centros en $\mathcal D_R$ es
$$
          C_\epsilon R\left(K^{2/3}\ell^{-23/9+\epsilon}
                              +K^{1/3}\ell^{-3/2}\right),
$$
y en una altura basta el primer sumando con $R=1$, $K=k$. Los dos márgenes de potencia son estrictos. Se mantienen la tasa para las perturbaciones y unidades de [87, §1], la conclusión uniforme en probabilidad para los equivalentes deterministas y ambos redondeos de [59], todos los perfiles entre semilla y plano en los mismos relojes y la convergencia en ley para las interpolaciones de [148, §2]. En términos de $k=t^{a+o(1)}$ y $K=T^{a+o(1)}$ esto cubre $0<a<23/29$ fijo.
