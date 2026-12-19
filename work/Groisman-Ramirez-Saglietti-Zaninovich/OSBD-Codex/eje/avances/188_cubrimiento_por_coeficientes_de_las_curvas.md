# Cubrimiento por coeficientes de las curvas

**13 de diciembre de 2026.** Para comparar dos umbrales de déficit muy próximos se necesitará cubrir las curvas de acción acotada inferiormente. La parte del módulo con exponente $1/2$ en [183, (6)] da por sí sola un costo excesivo. Mostramos cómo contabilizarla según las pérdidas locales.

## 1. Resultado

Tomamos $z=(x,s;y,t)\in\mathcal D_B$, $B\ge2$. Sea $M\ge1$ la variable de [183, (2)] y $A\ge1$ fijo. Para $m\ge1$ y $0<r\le1$ sean
$$
      N_*(m,r)=m^{3/4} r^{-3/2}\sqrt{\log(2m/r)}.
$$
En $C([s,t])$ con norma uniforme hay una familia **determinista** de a lo sumo
$$
                      \exp\{C_{B,A} N_*(m,r)\}                    \tag{1}
$$
bolas de radio $r$ que cubre $\mathcal C_z(A m)$ siempre que $M\le m$. Los centros pueden depender de $z,B,A,m,r$. No se usan las realizaciones particulares del paisaje para elegirlos.

En particular, para toda partición determinista con esas puntas, los vectores de posiciones que dan una suma de valores en la partición a distancia $\le A m$ del máximo tienen un cubrimiento en norma del máximo de ese mismo tamaño, independiente del número de tiempos. Basta completar las listas por geodésicas según [183, §2] y evaluar los centros en la partición.

## 2. Las pérdidas locales

Para una curva $\gamma$ de déficit $d$ finito y un subintervalo cerrado $I\subset[s,t]$ no trivial escribimos $d_I$ para el déficit de la restricción entre sus propias puntas. La acción es aditiva en intervalos consecutivos. En efecto podemos restringir el ínfimo de [183, §1] a particiones que incluyan las juntas, y los refinamientos en los distintos intervalos son independientes como elecciones deterministas. Si una acción local fuera $-\infty$ lo sería la total. Por composición resulta
$$
           \sum_{I\in\mathcal P} d_I\le d
$$
para los intervalos de toda partición $\mathcal P$.

Tomemos los intervalos diádicos relativos $I$ de nivel $n\ge0$ y longitud $h_n=(t-s)2^{-n}$. Sean $b_I$ las diferencias entre $\gamma$ en el centro de $I$ y la semisuma en las puntas. Bajo $M\le m$, $d\le A m$, por [183, (4)] toda la curva es de módulo $\le C m$. Aplicando la identidad de tres parábolas al intervalo $I$ como en [183, (5)] se obtiene
$$
            |b_I|\le C\left(2^{-n/2}\sqrt{d_I}
                       +\sqrt m\,2^{-2n/3}\log^{1/3}(C m 2^n)\right).
                                                                    \tag{2}
$$
En la segunda parte se usó la cota global de posiciones para estimar las tres consultas de [183, (2)]. Las constantes dependen sólo de $B,A$.

La suma de la recta inicial y las funciones triangulares, de soporte $I$ y de altura con signo $b_I$ en su centro, representa $\gamma$. En efecto las sumas parciales son interpolaciones diádicas más y más finas. Al cambiar las alturas en el nivel $n$ en módulo a lo sumo $e_n$, el cambio en norma uniforme de su contribución es a lo sumo $e_n$.

## 3. Redondeo en cada nivel

Sea $n_0$ el menor entero no negativo con $N=2^{n_0}\ge C_0 N_*(m,r)$, donde $C_0$ es suficientemente grande según $A,B$. Elegimos
$$
               e_n=c_0 r\,2^{-|n-n_0|/4}
$$
con $c_0>0$ absoluto tal que $\sum_{n\ge0}e_n\le r$. Redondeamos $b_I/e_n$ al entero más cercano $j_I$, usando una regla fija en los empates. Tomamos como centros los interpolantes con coeficientes $e_n j_I$. Para contar las posibilidades escribimos $J_n=(j_I)_I$.

**Niveles gruesos.** Si $n=n_0-k\ge0$ con $k\ge0$, entonces
$$
 \begin{split}
    \|J_n\|_2^2
       &\le C r^{-2}2^{k/2}
               \big(m\,2^{-n}+m\,2^{-n/3}\log^{2/3}(C m 2^n)\big)\\
       &\le C N\,2^{3k/2}.
 \end{split}                                                      \tag{3}
$$
La primera desigualdad usa $|j_I|\le2|b_I|/e_n$, (2) y la suma de pérdidas. Para la segunda usamos
$$
             m r^{-2}\le C N^2,\qquad
      m r^{-2}\log^{2/3}(C m N)\le C N^{4/3}.
$$
En efecto $m\ge1$, $r\le1$ y $\log(C m N)\le C'\log(2m/r)$ para $C_0$ fijo. Por Cauchy, $\|J_n\|_1\le C N\,2^{k/4}$.

Los vectores de $p$ enteros cuya suma de módulos es a lo sumo $L$ son en cantidad a lo sumo
$$
                    2^{\min(p,\lfloor L\rfloor)}
                       \binom{p+\lfloor L\rfloor}{p}.
$$
Se cuentan las asignaciones de módulos por suma y los signos únicamente en las entradas no nulas. Con $p=N 2^{-k}$, $L=C N 2^{k/4}$, el logaritmo de la cota es a lo sumo $C N 2^{-k}(1+k)$ por $\binom{p+l}p\le(e(1+l/p))^p$.

**Niveles finos.** Para $n=n_0+k$, $k\ge1$, la segunda parte de (2), incluida la constante, es $\le e_n/4$ tomando $C_0$ suficientemente grande. En efecto su cociente con $e_n$ se acota por
$$
   C C_0^{-2/3}(1+\log(2+C_0))^{1/3}
                             (1+k)^{1/3}2^{-5k/12}.
$$
Si $j_I\ne0$, la primera parte de (2) es entonces al menos $e_n/4$ y $|j_I|\le C2^{-n/2}\sqrt{d_I}/e_n$. Por la suma de pérdidas,
$$
   \|J_n\|_1\le\|J_n\|_2^2
       \le C m 2^{-n}/e_n^2 \le C N 2^{-k/2}.
$$
La primera desigualdad usa que las entradas son enteras. Para contar, usamos ahora $p=N 2^k$, $L=C N 2^{-k/2}$ y $\binom{p+l}l\le(e(1+p/l))^l$ para $l\ge1$. El logaritmo es $\le C N 2^{-k/2}(1+k)$, pues $l\log(e(1+p/l))$ crece en $l$. Cuando $L<1$ sólo hay un vector posible.

Sumando las dos series de logaritmos se obtiene (1). Los centros son funciones continuas por la anulación de las entradas de niveles suficientemente finos. El error total en norma uniforme es $\le\sum_n e_n$.

El argumento da el costo de la potencia $3/2$ en $1/r$ incluso con déficits positivos. No establece que el logaritmo sea necesario ni que la potencia sea óptima.
