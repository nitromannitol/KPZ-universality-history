# Revisión independiente de las colas de Charlier

**13 de diciembre de 2026. Dictamen favorable.** Revisé [113](113_colas_de_charlier_por_el_semigrupo.md), SHA256 de prefijo 46a233703d17, con la palabra, la biyección y la masa por patrón de [69, §2] como única entrada del modelo. No encontré un error en (1), (2) ni (10). En particular la cota inferior de la diagonal no requiere información asintótica de las primeras partículas. Las constantes son uniformes en $t\ge n\ge J$ para $J$ fijo. Las probabilidades de (1)–(2) son puntuales con extremos deterministas. La simultaneidad sobre cajas y pendientes es la de (10).

## 1. Normalización, ocupación y espectro

Para $x_i=\lambda_i+n-i$ la fila precedente cumple $x_{i+1}\le z_i<x_i$. Estas elecciones representan automáticamente una fila estrictamente decreciente no negativa. En el determinante de coeficientes binomiales del nivel $n-1$ la suma por cada fila da
$$
 \sum_{z=x_{i+1}}^{x_i-1}\binom z{n-1-j}
      =\binom{x_i}{n-j}-\binom{x_{i+1}}{n-j}.
$$
La última columna de unos del determinante de nivel $n$ da estas diferencias y el menor sin cambio de signo. Los grados decrecientes dan $\Delta(x)/\prod_{j<n}j!$. Al multiplicar por [69, (4)] se usa $|\lambda|=\sum_i x_i-\sum_{j<n}j$. Sale exactamente (3) sobre configuraciones ordenadas. El alcance restringido de [69, (3)] no afecta a la identidad finita anterior.

La esperanza del producto de generatrices da $e^{tuv}$ y por tanto $\langle P_j,P_k\rangle_{\pi_t}={\bf1}_{j=k} t^j/j!$. Para $b\in\ell^2$, la serie $\sum b(x)\sqrt{\pi_t(x)}z^x$ converge absolutamente y uniformemente en compactos por Cauchy–Schwarz y la generatriz de Poisson en $|z|^2$. La ortogonalidad a todas las $\phi_j$ anula la función entera tras la sustitución y multiplicación de §2, luego $b=0$. La completitud es necesaria para la igualdad en (5) tal como se usa en el argumento inferior.

El líder de $P_j$ es $1/j!$, de modo que el peso ordenado es el determinante al cuadrado, sin factor $n!$. Al truncar las columnas en sitios $0,\dots,R$ y multiplicar el peso de cada sitio de $A$ por $z$, Cauchy–Binet da el determinante de Gram modificado. Para $R\to\infty$ se obtiene la identidad de (4), por ortonormalidad y la igualdad de determinantes con factores permutados. Se puede tomar $0\le z\le1$ y extender por identidad polinómica. En uno o dos sitios el coeficiente lineal o cuadrático en $z-1$ da las ocupaciones usadas. Los autovalores de la compresión están en $[0,1]$. Con $z=e^{-1}$, Markov en $e^{-N_A}$ y $\log(1-v)\le-v$ dan la cota de (4).

La pareja estacionaria de la transición se obtiene como suma de un Poisson común de media $tp$ y dos independientes de media $tr$. La transición es reversible y contractiva por Jensen. Dado $x$, la media de la generatriz en $Y$ es $e^{-tpu}(1+pu)^x$. Por tanto las funciones conjugadas diagonalizan la transición con autovalores $p^j$. Desarrollar el vector unitario del sitio $x$ en esa base da (5). Todos los sumandos son positivos o nulos, lo que permite las comparaciones a tres valores de $\theta$.

## 2. Retorno en la ley inclinada

Puse $\alpha=r(q-1)/q$. El factor para deshacer la inclinación en el sitio $x$ es $e^{n\theta}q^{-x}\mathbb E_x q^Y$, con logaritmo $n\theta+x\log(1-\alpha)+tr(q-1)$. Los dos primeros términos del logaritmo aportan, tras sumar $tr(q-1)$,
$$
 -x\alpha+tr(q-1)=-t(q-1)^2r,\qquad
 -x\alpha^2/2=-t(q-1)^2r^2/2 .
$$
Para $q\ge1$ los términos siguientes son no positivos. El máximo átomo de la parte Poisson inclinada de media $\mu=trq$ es $\le C/\sqrt{t\theta}$ para $0<\theta\le1$, incluso si la cota supera uno. Así se obtiene (6).

Para (7), $1\le q\le2$, $\alpha\le1/2$ y $x\alpha^3\le D(x)r^3\le n\theta^3\le1$. El reemplazo de $r+r^2/2$ por $\theta$ cuesta también $O(n\theta^3)$. El logaritmo entero es $u\theta+O(1)$, en ambos sentidos. Bajo la inclinación el número de fallos de los $x$ ensayos tiene parámetro $r/(r+pq)$ y media $\mu/(1-\alpha)$. Se tiene
$$
 \operatorname{Var}A\le2\mu,\qquad
 \frac{(\mathbb E A-\mu)^2}{\mu}
 \le4\mu\alpha^2
 =4D(x)r^3/q\le4n\theta^3.
$$
Aquí $\mu\asymp t\theta$ y $\mu\ge 1-e^{-1}$ por $\theta\ge1/n$. Chebyshev sitúa $A$ en $|A-\mu|\le C\sqrt\mu$ con probabilidad al menos $1/2$. Para $\mu$ grande Stirling da en cada entero de ese intervalo masa Poisson al menos $c/\sqrt\mu$. Para $\mu$ acotada basta el mínimo positivo en un compacto de medias separado de cero y un conjunto finito de enteros no negativos. Al condicionar en $A$ se obtiene la minoración de $\Pr_{\rm incl}(A=B)$ requerida.

## 3. Diagonal y colas

Para $u\ge2a n^{1/3}$, $u\le n$ y $\theta=a/u$, los parámetros $\theta/2,\theta,2\theta$ pertenecen al dominio de (7) si $a\ge2$. Los términos $j\ge n$ de (5) pesan a lo sumo $T(\theta/2,x)$ y los de $n-j>3u$ a lo sumo $e^{-3a}T(2\theta,x)$. Divididos por $T(\theta,x)$ dan a lo sumo $C(e^{-a/2}+e^{-2a})$, con $C$ independiente de $a$. Una vez elegido $a$ para que esto sea menor que $1/2$, los índices restantes satisfacen $0<n-j\le3u$. El factor exponencial de cada uno es $\le e^{3a}$. Así
$$
 K_n(x,x)\ge \tfrac12 e^{-3a}T(\theta,x)
          \ge c e^{-2a}\sqrt{u/(at)}.
$$
Esto verifica (8), también cuando el intervalo de índices termina en cero. Si no existe $u$ en ese rango no se usa (8).

La función $D(x)=x+t-2\sqrt{tx}$ es convexa, con $D(e)=n$ y $D'(e)=\sqrt{n/t}/(1+\sqrt{n/t})$. Para $x\ge e$ se deduce (9) de (6), usando $r+r^2/2\gtrsim\theta$ y $\theta-r-r^2/2=O(\theta^3)$. Para $t\le x<e$ a distancia $C_0s$ se usa el mismo soporte afín con la derivada exacta, y $\theta=n^{-1/3}$ deja un exponente $O(1+C_0)$. Si $x<t$ en esa ventana, $2n^{2/3}\le C_0$. Entonces $e^{n\theta}$ es acotado según $C_0$ y en (5) basta la masa máxima de $\operatorname{Pois}(tr)$. Se obtiene en toda la ventana $K_n(x,x)\le C_{C_0}/s$.

En la suma sobre $x\ge e+ys$, la razón geométrica da un factor $O((\theta\sqrt{n/t})^{-1})$. Combinado con el prefactor de (9) da $O((\sqrt n\,\theta^{3/2})^{-1})$, acotado para $\theta=c_0\min(1,\sqrt y\,n^{-1/3})$, $y\ge1$. El término positivo del exponente es absorbible pues $n\theta^3\le c_0^2 y n^{1/3}\theta$. El redondeo del primer sitio hacia arriba sólo ayuda. La probabilidad de ocupación de al menos un sitio es menor o igual a la suma, que da la primera cola.

Para la inferior verifiqué los tres tramos.

* Si $C_1\le y\le n^{2/3}/2$, $ys\le\sqrt{nt}/2$. Desde $e-3ys/4$ hasta $e$ se tiene $x-t\asymp\sqrt{nt}$ y $x\asymp t$, luego $D'(x)\asymp\sqrt{n/t}$. En $A$ resulta $u\asymp y n^{1/3}$. Tomar $C_1$ después de $a$ hace aplicable (8) y garantiza $\gtrsim ys$ sitios. La traza es $\gtrsim ys\sqrt{y n^{1/3}/t}=y^{3/2}$ salvo un factor constante. Todos esos sitios están estrictamente por encima de $e-ys$. La condición $X_J\le e-ys$ fuerza $N_A<J$ y (4) da la cola.
* Entre $n^{2/3}/2$ y $8n^{2/3}$ el argumento por monotonía sólo cambia la constante del exponente por un factor acotado. Cuando $n^{2/3}/2<C_1$ todo este tramo tiene $y<16C_1$ y basta uno con ajuste de constante. Lo mismo vale bajo $C_1$.
* Si $y\ge8n^{2/3}$, $ys\ge8\sqrt{nt}$ y $2\sqrt{nt}+J\le3\sqrt{nt}$. Borrar las letras mayores que $J$ da las mismas primeras $J$ filas de relojes y el entrelazamiento implica $X_J\ge X_J^{(J)}+n-J$. El suceso obliga a $X_J^{(J)}\le t-ys/2$. En la densidad de (3) respecto del producto Poisson de tamaño $J$ se incluye el indicador de orden. Cada diferencia de la Vandermonde viene dividida por $\sqrt t$ y el segundo momento de la densidad queda acotado por momentos fijos de variables Poisson centradas y divididas por $\sqrt t$. Éstos son uniformes para $t\ge1$ porque $t(e^{u/\sqrt t}-1-u/\sqrt t)$ es acotada para cada $u$ fijo. Para umbral no negativo, Cauchy–Schwarz y Chernoff en la coordenada $J$ del producto dan $C_J\exp(-c y^2n^{-1/3})$. Para umbral negativo la probabilidad es cero. La potencia del exponente domina $y^{3/2}$ en este tramo.

Estos pasos incluyen $n=1$ y $J=n$ cuando $J$ está fijado. Las constantes de la segunda cola pueden depender de $J$.

## 4. Brechas

La marginalización en §6 es válida también con ceros. Para $W>0$ la identidad $(W-U)(W-V)\ge0$ implica $U+V\le W+UV/W\le W+Z$. Si $W=0$ ambos sumandos son nulos. Las contribuciones de niveles iguales se acotan por la desigualdad MTP$_2$ a ese nivel. La traslación común se realiza en $\mathbb Z$ extendiendo $\pi_t$ por cero. Se usan primero cajas finitas y después límites crecientes, con marginales puntuales finitas porque al fijar las coordenadas retenidas cada configuración admisible tiene una única traslación. Retirar un factor cuadrático conserva MTP$_2$ si se mantiene el indicador estricto. Los factores de diferencia logcóncavos se verifican comparando pares de la misma suma.

La cota de dos sitios y el máximo $C_{C_0}/s$ sobre el intervalo de §4 dan costo $\le C_{C_0}d/s$ para la existencia de una pareja a distancia $\le d$ en él, ya que $s\ge1$. Si $d<1$ es imposible. (1) sitúa las primeras $J$ partículas en ese intervalo con probabilidad al menos $7/8$. Queda masa al menos $3/4$ para todas las brechas en $[c_0s,2C_0s]$ eligiendo $c_0$ después de $C_0$.

Sea $F(g)=p_i(g)/g^2$. En un sitio $m$ de aquel intervalo $s^3 F(m)\ge c'>0$ por promediar la masa. Si existe $1\le j\le c_0s/4$, se tiene $m\ge4$ y $j\le m/4$. Para $m/2\le k\le3m/4$, el peso de $j$ en la cuerda de $\log F$ es $(m-k)/(m-j)\ge1/4$. Si $s^3 F(j)\ge1$, la suma de $k^2F(k)$ sobre esos enteros es por tanto $\gtrsim (m/s)^3(s^3F(j))^{1/4}$. Como es a lo sumo uno y $m/s\ge c_0$, se obtiene $F(j)\le C/s^3$. Para los demás $j$ hasta el umbral vale directamente si $s^3F(j)<1$. Se suma hasta $d$ y para $d>c_0s/4$ se ajusta la constante usando uno.

Para las adyacentes se deja fijo $v_{i+1}=0$ y se retiene $(v_i,v_{i+2})=(g,-h)$. El signo invertido de la segunda coordenada da exactamente la desigualdad cruzada de §6. El cociente de sumas es $\le 2f(1/g'+1/h')\le C f/s$. Sumando se obtiene en la izquierda la probabilidad buscada por una probabilidad $\ge3/4$. En la derecha quedan dos marginales cúbicas y el factor $C(f/s)^2$. Resultan las potencias $3,5$ de (2).

## 5. Todas las cajas y alcance del reemplazo

En $d$ filas $L_d=X_1-d+1$ y $e-d=v+2\sqrt{dv}$. La unidad adicional se absorbe en el error dado que $s\ge1$. En (1) con $y=C_A\Lambda$ ambas colas quedan acotadas por $C e^{-c C_A\Lambda}$, suficiente para todas las franjas y pares enteros en la ventana ampliada. Cuando $v<d$, el intervalo exterior puede requerir prolongar los relojes fuera de la ventana inicial un largo $d+2$ a costo de una ampliación polinómica determinista. La ley restringida al volver es la original. Para $v\ge d$ el cambio de la forma en dos unidades de duración es $\le4$ y la escala sigue siendo comparable. Para la inferior basta redondear estrictamente hacia dentro cuando $v/d\asymp\ell$ y entonces la duración redondeada sigue superando $d$.

Escribiendo $z=\sqrt v-\sqrt{d\theta}$, la pérdida exacta sobre la tangente es $z^2/\sqrt\theta$. En $C_A\Lambda\sqrt v\, d^{-1/6}$ la parte en $\sqrt{d\theta}$ da el primer error de (10) y la restante es a lo sumo
$$
 \frac{z^2}{2\sqrt\theta}+C_A'\Lambda^2\sqrt\theta\,d^{-1/3}.
$$
Para $v<d$ la prolongación da $O_A(d+\Lambda d^{1/3})$, a lo sumo $d\sqrt\theta/2$ para $\ell$ grande, y $z^2\le d\theta$ en ese rango. Esto incluye $v=0$ y todos los lados de los cortes. La elección de $\theta$ viene después de la unión, con constantes uniformes para su compacto reescalado.

**Conclusión.** Se justifica (10) con la pérdida logarítmica de [08, (1)] para toda duración y hasta $d=1$. Con $J=3$, (1) da las colas de las primeras tres partículas y sus sumas en las unidades de [07] y (2) da las dos repulsiones. Esto permite sustituir [07, §6] y la entrada escalar de [08, §1] en su dominio sin usar una convergencia de valores ni de líneas. El módulo temporal, las desintegraciones y los pasos a pruebas sobre cortes escogidos siguen requiriendo sus argumentos propios.
