# Cancelación de medias y expansión con error de potencia 235/126

**13 de diciembre de 2026.** Combinamos [126]–[128]. En cada división en mitades dejamos una sola esquina de pares próximos, contada con valor absoluto por [127]. Los otros tres términos se calculan con signo antes de subdividir los grupos. Así se mantiene la ventaja sobre [117] sin un factor por el número de las filas recortadas.

## 1. Reducción a una interacción por intervalo

Sean $\lambda\asymp\ell$ y
$$
        \gamma=\frac2{63},\qquad \alpha=3\gamma,\quad\tau=6\gamma,
        \qquad R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},\quad
                         M=\lceil\ell^{1+\tau}\rceil .
$$
En la raíz determinista de [128, §1] de $M$ filas con duración $M\lambda$ y relojes de Poisson independientes de tasa uno, sea $U$ un intervalo de $R$ filas con márgenes $\ge M/5$. Todos los costos se definen en la raíz completa, con la convención de cero de [117] para la inviabilidad. Afirmamos
$$
         \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
            \le C_\epsilon\ell^\epsilon q_R\ell^{-5/6-\gamma},
                 \qquad q_h=h/\ell .                             \tag{1}
$$
Las constantes son uniformes en la posición y en la comparabilidad de $\lambda/\ell$ en compactos fijos.

Dividimos cada intervalo en mitades hasta filas sueltas. Si $P$ tiene tamaño $H\ge2$ y sus dos mitades son $A,B$, en ese orden, entonces $D_P=D_A+D_B-\delta(A,B\mid\varnothing)$. En cada escala hay $R/H$ sumandos. Para (1) basta probar con pérdidas arbitrariamente pequeñas
$$
          |\mathbb E\delta(A,B\mid\varnothing)|
                     \le C_\epsilon\ell^\epsilon q_H\ell^{-5/6-\gamma}.
                                                                    \tag{2}
$$
Se usará $s_h=\sqrt\ell h^{1/3}$, $B_h=1+\sqrt{q_h}$. Para seguir las potencias en cada escala escribimos
$$
          x=\log_\ell H-1,\qquad p=\tfrac12\max(x,0).
$$
Así $-1<x\le3\gamma$, $q_H=\ell^x$, $B_H\asymp\ell^p$. No se necesita que $x$ sea fijo.

## 2. La esquina de pares que cruzan el corte

Sea $l\le H/2$ un entero. Quitamos de $A$ sus $l$ filas finales y de $B$ sus $l$ iniciales, obteniendo $A',B'$. Con $\delta(I,J)=\delta(I,J\mid\varnothing)$, vale la identidad exacta
$$
 \delta(A,B)=\delta(A',B)+\delta(A,B')-\delta(A',B')
       +\delta(A\setminus A',B\setminus B'\mid A'\cup B').         \tag{3}
$$
Es la diferencia de las cuatro sumas de [117, (2)] al enumerar $A$ en orden creciente y $B$ en orden decreciente. En el término final de (3) sólo intervienen parejas $i<j$ de la esquina de ancho $l$ con exigencias previas en dos intervalos estrictamente a la izquierda de $i$ y a la derecha de $j$. Se usa por tanto el máximo de [127, (1)] en el padre $P$. Hay a lo sumo $l$ filas $i$ y por cada una a lo sumo una $j$ a cada distancia $r\le2l$. Usamos la primera cota de [127, (1)] hasta $r\le\ell^{1/20}$ y la segunda desde ahí, con $\zeta=1/4$ en esa nota pues $H\le\ell^{1+3\gamma}$. Conclusión,
$$
 \mathbb E|\delta(A\setminus A',B\setminus B'\mid A'\cup B')|
        \le C_\epsilon\ell^\epsilon
               \left(H\ell^{-2+1/20}
                        + B_H l^{5/3}\ell^{-5/2}\right).            \tag{4}
$$
El primer término está dentro de (2) ya que $1/20<1/6-\gamma$.

Si $x\le-3\gamma/2$ se toma $l=H/2$. Entonces desaparecen los otros tres términos de (3), y el segundo término en (4), dividido por $q_H\ell^{-5/6}$, es $\lesssim\ell^{2x/3}\le\ell^{-\gamma}$. Se obtiene (2) para esos tamaños.

En el resto suponemos $-3\gamma/2<x\le3\gamma$ y tomamos
$$
            y=\tfrac35(x-p-\gamma),\qquad
            l=\lfloor\ell^{1+y}/16\rfloor .
$$
Se tiene $-3\gamma/2<y\le 3\gamma/10$ y $y\le x$, como se ve por separado para $x\le0$ y $x\ge0$. Por tanto $l$ es de orden $\ell^{1+y}$ con factores uniformes y cabe en cada hijo. Ahora
$$
             p+5y/3-x=-\gamma ,
$$
que da exactamente el precio de (2) para (4).

## 3. Los términos con signo

Para cada uno de los tres primeros términos de (3) hay al menos $l$ filas libres entre los dos intervalos. Usamos [126] con $A_0=B_0=\varnothing$, la frontera en medio del hueco y $m=\lfloor l/4\rfloor$. Los intervalos $A_1,B_1$ son los de ese término. Tomamos los topes de [126, §4] para $H_0=H$ con pérdida $\xi>0$ arbitrariamente pequeña, de modo que $b\lesssim\ell^{p+\xi}$ y $B\lesssim\ell^{2p+\xi}$. Todas las caras tienen márgenes de proporción fija. Por [128, (4)] para el intervalo de la derecha y para toda pérdida $\xi>0$,
$$
                  \mathcal D\le C_\xi\ell^\xi q_H m^{-1/3}.
$$
Se puede usar $c_1=\gamma$ en [128] porque $H/M\le\ell^{-3\gamma}$, y $c_3=1/2$ porque $1+y>1-3\gamma/2$.

Elegimos $d=\ell^{5/6+z}$ en [126], con
$$
        z=-\gamma+x-2p+2y/3=\tfrac75x-\tfrac{12}5 p-\tfrac75\gamma.
$$
Las hipótesis de separación de [126, (1)] tienen margen uniforme. En efecto $z\ge-7\gamma/2$ y $2p\le3\gamma$. Además
$$
        z-y/3=\tfrac65(x-\gamma)-\tfrac{11}5p
                  \le -9\gamma/10 .
$$
La última cota usa $x\le3\gamma$ para $x\ge0$ y es inmediata si $x\le0$. Como $s_m\asymp\ell^{5/6+y/3}$, se puede tomar $\eta=\gamma/4$ para $\xi$ pequeño. En particular no se exige una versión de [126] con separaciones que sólo ganen logaritmos.

Al dividir el lado derecho de [126, (3)] por $q_H\ell^{-5/6}$, aparte de constantes y pérdidas arbitrariamente pequeñas, los tres exponentes son
$$
 \begin{split}
       E_1&=p-1/3+\tau/3-2z-y/3,\\
       E_2&=2p-x+z-2y/3,\\
       E_3&=3p-x-5/6+\tau/3-2z-y/3 .
 \end{split}
$$
Entonces $E_2=-\gamma$, $E_3-E_1=2p-x-1/2<0$, y
$$
 \begin{split}
 E_1+\gamma&=5p-2x-5y/3+3\gamma-(1-\tau)/3\\
            &=6p-3x+4\gamma-(1-\tau)/3\\
            &\le \tfrac{17}2\gamma-(1-6\gamma)/3=0 .
 \end{split}                                                       \tag{5}
$$
En efecto $6p-3x=0$ si $x\ge0$ y $-3x\le9\gamma/2$ si $x\le0$. La igualdad de exponentes es admisible porque se permite pérdida arbitraria en (2). Se usa $\xi$ suficientemente pequeña según $\epsilon$ al aplicar todas las entradas. Valen (2) y, sumando con pérdidas menores en (2) para absorber el logaritmo, (1).

## 4. Forma y centros explícitos

En [128, (5)] los tres números $\rho,\alpha/3,(\tau-\alpha)/3$ valen $\gamma$. De (1) y [123, (2)] en esa versión obtenemos
$$
       v(\ell)=\kappa/\ell-b_P/\ell^{3/2}
                      +O_\epsilon(\ell^{-235/126+\epsilon}),
              \qquad 235/126=11/6+2/63.                          \tag{6}
$$
Conservamos las constantes, escalas y signos de [114, §§1,3–4]. Con $k\to\infty$, $\ell=t/k\to\infty$, $k\le\ell^\nu$ para $\nu<149/42$, se tiene
$$
     \frac{h_G(t,k)-t-2\sqrt{tk}+\kappa k/\ell-b_P k/\ell^{3/2}}
               {\sqrt t\,k^{-1/6}}\ \Longrightarrow\ {\rm TW}_{\rm GUE}.
$$
En el campo de [59, (1)–(2)] con $K\to\infty$, $\ell=T/K\to\infty$, $K\le\ell^\nu$ para el mismo rango de $\nu$, y con
$$
   \sigma\sim\sqrt\ell K^{1/3},\qquad \tau_{\rm esp}\sim2\ell K^{2/3},
   \quad
   \chi_2(z)=K(a_0(\ell)-v_2(\ell))(t-s)
                    +(1+\ell^{-1/2})\tau_{\rm esp}(y-x),
$$
se conserva la convergencia al paisaje. En efecto el error de centros en unidades verticales sobre un compacto de $s<t$ es
$$
         \le C_\epsilon\left(K^{2/3}\ell^{-149/63+\epsilon}
                               +K^{1/3}\ell^{-3/2}\right)         \tag{7}
$$
por (6) y [115, (2)], con sólo el primer término en una altura, con $k$ por $K$. Se puede hacer tender a cero pues $(3/2)(149/63)=149/42<9/2$.

Como en [123, §5] para los crudos se usa el acoplamiento de [59] con convergencia uniforme en probabilidad en cada compacto, ambos redondeos del campo y simultáneamente todos los perfiles entre semilla y plano. La convergencia en ley en el espacio de funciones continuas con la topología uniforme en compactos corresponde a las interpolaciones multilineales en mallas deterministas de paso tendiente a cero, con cero en vértices no admisibles o no finitos. Las selecciones medibles de perfiles pueden usar los relojes, en una altura y en cada vértice por separado. Para $k=t^{a+o(1)}$ o $K=T^{a+o(1)}$ esto incluye todos los exponentes
$$
                            0<a<149/191.
$$
El centro físico conserva el alcance de [59] en todo $0<a<1$ fijo por una demostración distinta. La estimación (6) no decide el valor del siguiente término ni la validez de estas dos correcciones en el borde $149/191$.
