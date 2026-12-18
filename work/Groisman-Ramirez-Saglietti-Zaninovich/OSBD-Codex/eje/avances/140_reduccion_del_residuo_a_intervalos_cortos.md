# Reducción del residuo de la forma a intervalos cortos

**13 de diciembre de 2026.** Se puede pasar la barrera de la potencia dos en la contribución de todas las escalas grandes. Para ello se combinan [138], [139] y el balance de [137], cobrando en la esquina sólo los pares que efectivamente cruzan su frontera.

## 1. Enunciado

Sea $0<\rho\le 1/20$ fijo. Fijamos
$$
   \delta=\rho/5,\qquad \Gamma=1/6+\delta,\qquad
   \theta=\delta,\qquad \alpha=3\Gamma,\qquad \tau=3\Gamma+\theta .
$$
En [138, (4)] tomemos los tamaños
$$
 M=\lceil\ell^{1+\tau}\rceil,\qquad R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},
                   \qquad H_0=2^{\lfloor\rho\log_2\ell\rfloor}.
$$
Usamos una caja de $M$ filas de Poisson independientes de tasa uno y duración $M\lambda$, con $\lambda/\ell$ en un compacto de $(0,\infty)$. Sea $U$ un intervalo determinista de $R$ filas con márgenes $\ge M/5$. Sea $\mathcal Q$ la partición de $U$ en subintervalos consecutivos de $H_0$ filas. Todas las visitas se exigen en la **caja entera**. Escribimos $D_I$ para el costo de exigir $I$ en ella y $c_i=D_{\{i\}}$, con la convención de cero en inviabilidad de la raíz. Ponemos $\Delta_M(I)=\mathbb E D_I-\sum_{i\in I}\mathbb E c_i$.

Con las constantes de [138, (4)] se tiene uniformemente, para todo $\epsilon>0$,
$$
    \left|v(\lambda)-\kappa_D p(\lambda)
                    -\frac1R\sum_{Q\in\mathcal Q}\Delta_M(Q)\right|
                          \le C_{\epsilon,\rho}\ell^{-2-\delta+\epsilon}.
                                                                    \tag{1}
$$
No sustituimos $\kappa_D p$ por $v_2$ a este orden.

## 2. Divisiones con hijos de al menos $H_0$ filas

En cada padre $P$ del árbol diádico desde $U$ hasta las hojas de $\mathcal Q$ denotemos por $A,B$ las dos mitades y $H=|P|>H_0$. Se conserva la notación de [137, §§1–2] con los exponentes
$$
        x=\log_\ell H-1,\qquad p=\tfrac12\max(x,0),
                   \qquad u=\min(x,0).
$$
Como allí, $p$ sin argumento sólo denota un exponente. Buscamos
$$
         |\mathbb E\delta(A,B\mid\varnothing)|
                             \le C_\epsilon\ell^\epsilon
                                   q_H\ell^{-5/6-\Gamma}.          \tag{2}
$$
En $\delta(A,B\mid\varnothing)$ usamos la letra de [117] para la diferencia mixta, distinta de la constante $\delta=\rho/5$.

Apliquemos [129, (3)] con esquina de ancho $l$. Para cualquier distancia $h=j-i$ hay a lo sumo $h$ parejas de la esquina, pues $i,j$ deben estar a distintos lados de la frontera. En [138, §2] podemos usar $\zeta=1/3$ pues $1+\alpha\le1.53$. Las exigencias previas de la esquina son dos intervalos exteriores. Hasta $h\le\ell^\delta$ usamos la primera cota de [127, (1)] extendida allí, y desde esa escala usamos la segunda con $\gamma=\delta$. El precio en media absoluta queda en
$$
          C_\epsilon\ell^\epsilon
                    \left(\ell^{-2+2\delta}
                           +\ell^p l^{5/3}\ell^{-5/2}\right) .      \tag{3}
$$
En la segunda parte también se puede usar la cuenta de [129]. Como $H>H_0$ y $3\delta<\rho$, se tiene $\ell^{-2+2\delta}\le H\ell^{-2-\delta}=q_H\ell^{-5/6-\Gamma}$ para $\ell$ grande. La primera parte queda así absorbida, lo que no ocurriría con la cota de $H$ parejas a toda distancia.

Para $x\le-3\Gamma/2$ usamos $l=H/2$ y en el resto
$$
       y=\tfrac35(x-p-\Gamma),\qquad
       l=\lfloor\ell^{1+y}/16\rfloor,\qquad
       m=\lfloor l/4\rfloor.
$$
El cálculo de [137, §1] para el segundo término de (3) no usa $\Gamma<1/6$. El exponente después de normalizar por $q_H\ell^{-5/6}$ es $2x/3\le-\Gamma$ en el primer caso y $p+5y/3-x=-\Gamma$ en el segundo. Sólo en este segundo caso quedan las tres diferencias mixtas con grupos separados.

## 3. El término crítico en los pares separados

Para los tres grupos de [129, (3)] se usa [137, (4)] sin cambiar $a_d$ ni $d=s_m\ell^{-a_d}$. En efecto $-3\Gamma/2<y\le3\Gamma/10$, $\theta\le a_d\le3\Gamma/10+\theta$, y
$$
        d\gtrsim \ell^{5/6-4\Gamma/5-\theta}
                         \ge\ell^{2/3}.
$$
Los topes de [126] cumplen $B\lesssim\ell^{2p+\xi}$ con $2p\le3\Gamma\le0.53$ y $\xi$ arbitrariamente pequeño. Para $x\le0$ se usan los de [136]. Así $d$ supera tanto $B$ como $\sqrt\lambda$ con margen de potencia y $d/s_m\le\ell^{-\theta}$. Se tiene $H/M\le\ell^{-\theta}$ y $\ell^{7/10}\le m\le\ell^{6/5}$ para $\ell$ grande. Por [138, §1] la estimación [137, (5)] se mantiene en todo este rango. En ella el sumando $\ell^{-5/6}$ de [134, (4)] se absorbió en $m^{-2/3}$.

Para $x\le0$ todo el grupo izquierdo queda a distancia entre $m$ y $H$ de la frontera de la malla, y
$$
            w_H/w_M\lesssim\ell^{2(x-\tau)/3}
                         \le\ell^x=q_H
$$
pues $x\ge-3\Gamma/2>-2\tau$. Por [139] el primer término de [137, (5)] gana $\ell^{u/2}$, uniformemente en los dos casos de signo de $x$ (para $x>0$ este factor es uno). Dejamos sin usar la mejora en el tercer término.

Por consiguiente sólo hay que cambiar $E_1$ por $E_1+u/2$ en [137, §2]. La primera línea de la cuenta de máximos pasa a ser
$$
 \begin{split}
 E_1+u/2+\Gamma
   &=\tfrac{19}{10}p+u-\tfrac9{10}x
                  +\tfrac{17}5\Gamma-\tfrac23+\tfrac73\theta\\
   &\le\tfrac{71}{20}\Gamma-\tfrac23+\tfrac73\theta<0.
 \end{split}
$$

En efecto la parte que depende de $x$ es $x/10$ en $x\le0$ y $x/20$ en $x\ge0$. Las otras tres cantidades relativas al objetivo están acotadas por
$$
  -4\theta,\qquad \tfrac{73}{20}\Gamma-\tfrac56+\tfrac73\theta,
                  \qquad \tfrac75\Gamma-\tfrac13
$$
respectivamente. Todas son negativas. Para las tres comparaciones que aumentan con $\Gamma,\theta$ basta evaluar en $\Gamma=53/300$, $\theta=1/100$. Se eligen las pérdidas después de fijar $\rho$ y se obtiene (2).

En cada generación se suma $q_H$ a $q_R$ y el número de generaciones es logarítmico. La identidad $D_{A\cup B}=D_A+D_B-\delta(A,B\mid\varnothing)$ sigue siendo válida con los ceros convencionales en inviabilidad. Sumando hasta las hojas y absorbiendo el logaritmo se obtiene
$$
     \frac1R\left|\Delta_M(U)-\sum_{Q\in\mathcal Q}\Delta_M(Q)\right|
                 \le C_\epsilon\ell^{-11/6-\Gamma+\epsilon}.
$$
Como $1/(\ell s_R)\asymp\ell^{-11/6-\Gamma}=\ell^{-2-\delta}$ se concluye por [138, (4)]. El tamaño de la caja en (1) sigue siendo $M$. En particular no se puede reemplazar una hoja por una caja aislada de $H_0$ filas con duración $H_0\lambda$.
