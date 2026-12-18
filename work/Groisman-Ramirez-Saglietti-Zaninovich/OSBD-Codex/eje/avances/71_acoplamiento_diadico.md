# Aproximación fuerte elemental en una ventana polinómica

**13 de diciembre de 2026.** Damos una versión suficiente del acoplamiento por cuantiles y subdivisión diádica para sustituir [44, (4)] cuando se busca una mejor tasa. La construcción es del tipo de Komlós, Major y Tusnády. Aquí basta un número fijo de potencias del logaritmo. Incluimos la demostración de la estimación usada.

## 1. Resultado

Fijado $P\ge1$, consideremos a lo sumo $\ell^P$ relojes independientes de tasa uno en un intervalo determinista de longitud $\le\ell^P$. Con $\Lambda=\log(2+\ell)$ se pueden acoplar con movimientos brownianos estándar independientes por fila, de modo que, con probabilidad $1-O_A(\ell^{-A})$ para todo $A>0$,
$$
       |N_i(I)-|I|-(B_i(v)-B_i(u))|\le C_P\Lambda^{11}          \tag{1}
$$
simultáneamente en las filas y todos los subintervalos $I$ de puntas $u\le v$, en cualquier convención. En (1), $N_i(I)$ denota la cuenta de marcas de la fila. La constante se puede fijar antes de la potencia de excepción.

## 2. Cuantiles escalares

Sea $X$ Poisson de media $n$ o binomial de parámetros $n,1/2$, donde $n$ es entero en $[0,\ell^{P'}]$, $P'$ fijo. Sean $\mu,\sigma$ su media y desviación estándar, $F$ su función de distribución y $\Phi,\phi$ la distribución y densidad normales estándar. Para $\ell$ suficientemente grande según $P'$,
$$
       |F^{-1}(\Phi(z))-\mu-\sigma z|\le C\Lambda^{10}
                                     \qquad (|z|\le\Lambda).    \tag{2}
$$
Usamos el cuantil inferior. Si $n\le\Lambda^{10}$ la cota es inmediata para la binomial. Para Poisson se usa $\Pr(X\ge C\Lambda^{10})\le\exp((e-1)n-C\Lambda^{10})$ y $1-\Phi(\Lambda)\ge\phi(\Lambda+1)$.

Sea $n>\Lambda^{10}$. Para $x_j=(j-\mu)/\sigma$ con $|x_j|\le5\Lambda$, Stirling da
$$
             \Pr(X=j)=\sigma^{-1}\phi(x_j)
                                  (1+O(\Lambda^3/\sigma)).
$$
En efecto para Poisson el exponente fuera del prefactor $(2\pi j)^{-1/2}$ es $-n[(1+v)\log(1+v)-v]+O(1/n)$ con $v=(j-n)/n$, por lo que difiere de $-x_j^2/2$ en $O(\Lambda^3/\sqrt n)$. Para la binomial se tiene $v=2(j-n/2)/n$ y exponente $-n[(1+v)\log(1+v)+(1-v)\log(1-v)]/2+O(1/n)$ con el prefactor $(2\pi j(n-j)/n)^{-1/2}$. La misma cota basta. Los dos prefactores cambian respecto de $(2\pi)^{-1/2}/\sigma$ en un factor $1+O(\Lambda/\sqrt n)$. Estas estimaciones están dentro de los soportes.

La suma de las probabilidades con $|x_j|>5\Lambda$ es $\le 2e^{-10\Lambda^2}$ para $\ell$ grande. Se aplica Chernoff en las dos direcciones con parámetro $5\Lambda/\sigma$ en valor absoluto. El logaritmo de la función generadora del conteo centrado es $n(e^v-1-v)$ para Poisson y $n\log\cosh(v/2)$ para la binomial al parámetro $v$, ambos con término principal $\sigma^2 v^2/2$ y resto $O(n|v|^3)$. La cola normal admite la misma mayoración. Para $|x_k|\le2\Lambda$ se deduce
$$
          |F(k)-\Phi(x_k)|\le C_1(\Lambda^3/\sigma)\phi(x_k).   \tag{3}
$$
En efecto para $x_k\le0$ se suma a izquierda incluyendo $k$ y para $x_k>0$ a derecha excluyéndolo. El error de la suma de Riemann de la densidad monótona en la semirrecta es $\le\phi(x_k)/\sigma$. La integral correspondiente es $\le C\phi(x_k)$, y las colas exteriores a $5\Lambda$ son despreciables incluso frente a $\phi(x_k)/\sigma$ pues $\sigma$ está acotada por una potencia fija de $\ell$.

Tomemos $k_\pm=\lfloor\mu+\sigma z\pm C_2\Lambda^3\rfloor$. Para $|z|\le\Lambda$ los dos $x_{k_\pm}$ están en el rango de (3), y la densidad normal entre ellos tiene cociente entre máximo y mínimo $1+o(1)$ por $\sigma\ge\Lambda^5/2$. Fijando $C_2>4(C_1+1)$, se tiene $F(k_-)<\Phi(z)<F(k_+)$. Esto demuestra (2), con sólo $O(\Lambda^3)$ en el caso grande.

## 3. Construcción en una fila

Traslademos y ampliemos el intervalo a $[0,2^m]$ con $m=O_P(\Lambda)$ y $2^m\le 2(1+\ell^P)$. En un árbol de mitades hasta longitud uno usamos normales estándar independientes, una para la raíz global y otra por nodo que se divide. En la raíz de longitud $n=2^m$ tomamos el incremento browniano $\sqrt n Z$ y mediante el cuantil de (2) con la misma $Z$ la cuenta de Poisson de media $n$. Para un nodo $I$ de longitud $l\ge2$, con cuenta $N_I$ e incremento $B_I$, se fija la mitad izquierda por
$$
       N_{I_-}=F^{-1}_{\operatorname{Bin}(N_I,1/2)}(\Phi(Z_I)),
       \qquad B_{I_-}=(B_I+\sqrt l\,Z_I)/2 .
$$
La otra mitad se determina por resta. El reparto condicional de Poisson en dos mitades y la descomposición gaussiana dan en cada ley las marginales exactas, iterando por las normales frescas. Las cuentas unitarias se completan con puntos uniformes independientes dados los totales y el movimiento con puentes ordinarios dados los incrementos. Se usan familias independientes en filas distintas. Los orígenes de los movimientos se pueden reajustar por constantes para realizar incrementos bilaterales.

Con fallo de potencia arbitraria se cumplen en todos los nodos y todas las filas las condiciones siguientes,
$$
        |Z|,|Z_I|\le\Lambda,\qquad
        |N_I-l|\le C(\sqrt l\,\Lambda+\Lambda^2),\qquad
                        |\sqrt{N_I}-\sqrt l|\le C'\Lambda .
$$
La segunda usa Chernoff para Poisson y una unión polinómica, por ejemplo con parámetros $\pm\min(1,\Lambda/\sqrt l)$ y $C$ suficientemente grande. Para la tercera se divide por $\sqrt l$ si $l\ge\Lambda^2$ y se usa la cota directa de ambas raíces en otro caso. En particular todas las cuentas caben en (2) con $P'=P+3$.

Con $E_I=N_I-l-B_I$, la construcción y (2) dan
$$
       |E_{I_\pm}|\le\tfrac12|E_I|
               +C\Lambda^{10}+\tfrac12|\sqrt{N_I}-\sqrt l|\,|Z_I|.
$$
También el error de la raíz es $\le C\Lambda^{10}$ por (2). Se obtiene esa cota con constante mayor en cada nodo. Todo prefijo entero es unión de a lo sumo $m+1$ nodos disjuntos. En los intervalos unitarios las cuentas son $O(\Lambda^2)$ y las oscilaciones brownianas $O(\Lambda)$ con el mismo tipo de excepción, por reflexión y unión. Se pasa así a todos los tiempos y luego por resta a todos los subintervalos, incluidos sus límites laterales. Esto demuestra (1).

## 4. Consecuencia para una franja

En la ventana considerada, simultáneamente para toda franja de $d$ filas, se tiene entre los libres crudos de Poisson y browniano con deriva uno
$$
          |P_{\rm Pois}^{\rm raw}(u,v)-P_d^{\rm raw}(u,v)|
                           \le C_P d\Lambda^{11}                \tag{4}
$$
en el acierto de (1), para cada par de puntas en dicha ventana. Basta comparar todas las particiones con cortes no decrecientes, una fila por intervalo, como en [44, §3]. En particular para tiempos entre $c\ell d$ y $C\ell d$ y $d\le\ell^{1/20}$, por [44, (4a)] el costo de sustituir la ley de visitas por la referencia se acota en unidades $s_d(\lambda)$, $\lambda\asymp\ell$, por
$$
            C_A\ell^{-1/2}(d^{2/3}\Lambda^{11}
                                            +d^{5/3}\Lambda).    \tag{5}
$$
Esto es una cota simultánea con fallo $O_A(\ell^{-A})$. Se puede imponer el piso de [44, §2] porque las visitas son viables en el acierto. Las versiones en norma $L^p$ del error con piso y en ventanas polinómicas se obtienen por el conteo y las oscilaciones, eligiendo la potencia de excepción según el orden y los grados de la ventana y del piso.
