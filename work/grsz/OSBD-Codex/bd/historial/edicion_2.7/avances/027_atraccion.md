# 027 · Atracción por tramos de monotonía y escala espacial

14 de diciembre de 2026, versión 1. BD bilateral clásico a tasa uno en equilibrio minimizante de pendiente $r$ en un compacto interior $K$. Usamos 007 v2 §§2–3, 016 v1, 018 v1 §§1–2, 021 v2 §§1–3 y 025 v2. La comparación de dos perfiles entre cambios de antepasado se inspira en avances/objetivo_2/forma/acoplar.md §1 de densidad fija, copia del 14 de diciembre. Considerar la partición entera permite sumar aun cuando se eligen los tramos después de observar el ambiente. Las últimas dos secciones desarrollan las adendas de la revisión de 025.

## 1. Dos copias bajo los mismos relojes

Empezamos con dos entradas independientes de $\nu^r$, independientes de los relojes futuros comunes. Escribimos $A(t)=\mathbb E|\eta_0(t)-\xi_0(t)|$, $\lambda(t)$ como en (88), $\ell(x)=\log(2+x)$ y $\Delta(d)=v(0)-g(d)$. Para $d>0$ en el rango de (140),
$$
        A(t)\le C\left(\frac{\Delta(d)}d+
                \sqrt{\frac{\lambda(t)}d}\,
                  \ell\big(1/(d\lambda(t))\big)^{3/2}\right).
 \tag{154}
$$
Para $r\ne0$ se puede suprimir el primer término tomando $d=d_r$ de (141). Entendemos como cero la segunda expresión si $\lambda=0$.

Fijemos un entero diádico $n$. En las aristas $1,\ldots,n$ separamos como singulares aquellas para las que hay cambio de antepasado mínimo a edad $t$ entre los dos extremos de la arista en al menos una de las copias. Su número tiene esperanza a lo sumo $2n\lambda(t)$. En cada intervalo restante, todos los destinos tienen el mismo antepasado en cada copia por separado. Así las dos alturas finales allí son constantes respectivas más $H_{0,t}(x_1,y)$ y $H_{0,t}(x_2,y)$ para dos sitios $x_1,x_2$ dependientes del ambiente. Por el cruce de caminos de 016 §1 su diferencia es monótona en $y$, en un sentido u otro. La suma de módulos de la discrepancia de gradientes es por tanto el módulo de su suma en cualquier subintervalo. Esto se cumple también en cada arista singular tomada como intervalo unitario.

Se descompone cada tramo, incluidas las aristas singulares, en subintervalos diádicos maximales de la partición de $[1,n]$. Para cada longitud $l$ se usan a lo sumo dos subintervalos por tramo, pues un par de hijos completos puede reunirse y sólo quedan los dos bordes. Si $N_l$ es el número usado de esa longitud,
$$
                 \mathbb E N_l\le\min(n/l,C(1+n\lambda(t))).
$$
En un intervalo determinista $B$ de longitud $l$, la suma centrada $S^r(B)$ en cualquiera de las dos copias cumple
$$
   \left\|\big(|S^r(B)|-2l\Delta(d)/d\big)^+\right\|_p
                \le C_p\sqrt{l/d}\,\ell(l/d)^{3/2}.
 \tag{155}
$$
Para el signo positivo a $r\ge0$ esto se sigue de (144), y para el otro de (145) junto con (144) para pendiente cero, reservando en cada uno de esos dos pasos una copia de $l\Delta(d)/d$. En la alternativa de cruce por cero de 025 §3 no hay penalización. Para $r<0$ se refleja y para $r\ne0$, $d=d_r$ sin penalización, se usa directamente (141).

Las cantidades deterministas que se restaron en (155) cuestan como máximo $4n\Delta(d)/d$ en total al sumar sobre los subintervalos efectivamente usados en ambas copias. Para la parte restante a longitud $l$ aplicamos Hölder en probabilidad y en la suma de los $n/l$ intervalos posibles, con $p=4$ en (155) y con el indicador de uso. Dividiendo por $n$ resulta
$$
 A(t)\le 4\Delta(d)/d+
 C\sum_{l=1,2,4,\ldots,n}\frac{\ell(l/d)^{3/2}}{\sqrt{ld}}\,
                 \min(1,l(\lambda(t)+1/n))^{3/4}.
$$
Por traslación la primera media del promedio de módulos es $A(t)$. Se hace $n\to\infty$ por dominación de la serie a $d$ fijo. Hasta $l=1/\lambda$ los términos sin el logaritmo crecen como $l^{1/4}$, y después decrecen como $l^{-1/2}$, lo que permite sumar también con el factor logarítmico. Esto prueba (154).


## 2. Cierre con la cola de energía

Uniformemente en compactos de pendientes interiores separados de cero, y también en cualquier compacto interior si $c_*>0$, se tiene para $t\ge2$
$$
 \begin{aligned}
           A(t)&\le C t^{-1/11}\ell(t)^{19/11},\\
      \lambda(t)&\le C t^{-2/11}\ell(t)^{5/11}.
 \end{aligned}
 \tag{156}
$$
En el primer caso $d_r$ está separado de cero, en el segundo se usa $d=c_*>0$ y $\Delta(d)=0$. Por (88) y (154) en la versión sin penalización, para $t$ grande,
$$
                  A(t)\le C\sqrt{\lambda(t)}
                                       \ell(1/\lambda(t))^{3/2}.
$$
Como las colas de ambos gradientes son exponenciales, truncando el módulo de su diferencia a $C'\ell(1/\lambda(t))$ se obtiene para (99)
$$
                  B(t)\le C\sqrt{\lambda(t)}
                                       \ell(1/\lambda(t))^{5/2}.
$$
Para evitar logaritmos de cantidades pequeñas basta distinguir $\lambda(t)\ge t^{-1}$ y su complemento. En el segundo caso se usa la monotonía de $x^{1/2}\ell(1/x)^{5/2}$ para $x$ suficientemente pequeño. También si $\lambda(t)=0$ se tiene $A(t)=B(t)=0$. Así, con $u(t)=\lambda(t)+t^{-1}$, (100) da
$$
              u(t)\le C t^{-1/6}\ell(t)^{5/12} u(t/2)^{1/12}
$$
para $t$ grande, absorbiendo los dos errores con $u(t/2)\ge2/t$. Dividiendo por $t^{-2/11}\ell(t)^{5/11}$ queda una recurrencia sobre edades diádicas para el cociente, acotado por una constante por su valor a media edad a la potencia $1/12$. La acotación a edades iniciales cierra la inducción y (154) da el primer renglón de (156). La primera distancia vale con un factor dos para dos entradas dependientes con esas mismas marginales e independencia conjunta de los relojes futuros. Basta intercalar una entrada independiente de ambas.

En particular la ley estacionaria se puede aproximar a edad $t$ por una función de los relojes en la última ventana, con probabilidad de error en una arista $\le A(t)+Ce^{-bt}$. En efecto por (99) antes de tomar segunda potencia, dos copias condicionales dadas las marcas discrepan con probabilidad a lo sumo $A(t)$. Elegir la moda condicional de ese entero da un error menor o igual, pues para un vector de probabilidades $(p_k)$ se tiene $\sum_k p_k^2\le\max_k p_k$. La misma regla en la caja de (119), calculando la ley con entrada de equilibrio independiente, coincide en su ley condicional con la de toda la recta si no se alcanza el borde. Se fija un mismo desempate. Esto cuantifica la mezcla de los grupos deterministas de 021 §2, incluso si se desconocen las tasas de convergencia de una recta a esa pendiente.


## 3. Primera discrepancia en la comparación ordenada

Para $r_1<r_2$ en el compacto, escribamos $\delta=r_2-r_1$, $d=d_{\delta/8}$ en la notación de (141) y sea $J_\delta$ el primer índice positivo donde los gradientes de dos muestras ordenadas de 007 §2 difieren. El índice es finito casi seguramente por la densidad empírica. Como $\delta/8$ está separado de los extremos del intervalo de pendientes y $\Delta(d)/d\le\delta/8$, se obtiene
$$
       \|J_\delta\|_p\le C_p (1+\delta^{-2})d^{-1}
                            \ell\big((1+\delta^{-1})/d\big)^3
                       \qquad (p\ge1).
 \tag{157}
$$
En efecto, en la coincidencia de los primeros $n$ gradientes, las dos sumas centradas difieren en $\delta n$. Algún módulo es al menos $\delta n/2$ y excede $2n\Delta(d)/d$ en al menos $\delta n/4$. Por (155),
$$
       \mathbb P(J_\delta>n)\le
          C_q\left(\frac{\ell(n/d)^{3/2}}{\delta\sqrt{nd}}\right)^q
$$
para cada $q$ fijo. En múltiplos diádicos $2^k$ del entero superior del lado derecho de (157) sin constante, se obtiene una mayorante $C_q(1+k)^{3q/2}2^{-kq/2}$. Se suma con $q>2p$. En compactos separados de cero se puede usar (141) para ambos perfiles y suprimir la dependencia de $d$ poniendo uno en su lugar en (157). La referencia espacial es determinista.

## 4. Una condición necesaria para una cara

Si $r$ interior fijo admite dos direcciones distintas de apoyo, para $2\le q<7/3$ y $\epsilon>0$,
$$
      \left\|\max_{0\le k\le n}|S_k^r|\right\|_q
            \le C_{r,q,\epsilon}\sqrt n\,
                       \ell(n)^{3/2-7/(2q)+\epsilon}.
 \tag{158}
$$
Se aplica (121) en norma $p<2$ y (141) en orden fijo $P$ arbitrariamente grande, o (140) con $d=c_*$ si $r=0$. La interpolación da para el incremento completo de longitud $l$ la cota $C\sqrt l\,\ell(l)^{3/2-7\theta/4}$ en norma $q'>q$ con $1/q'=\theta/p+(1-\theta)/P$. Se elige $q'$ próximo a $q$, $p$ próximo a dos por debajo y $P$ grande, de forma que el exponente del logaritmo sea menor que $3/2-7/(2q)+\epsilon$. Para el máximo se usa la suma diádica de 025 §4. Si el exponente es negativo, el cociente $\ell(N)/\ell(N2^{-k})$ es a lo sumo $C(1+k)$ para $2^k\le N$, lo que se absorbe al sumar con $2^{-k(1/2-1/q')}$. En particular la segunda norma del máximo es $o(\sqrt n)$ en cualquier cara de anchura positiva. La estimación es condicional y su constante puede depender de esa anchura.

