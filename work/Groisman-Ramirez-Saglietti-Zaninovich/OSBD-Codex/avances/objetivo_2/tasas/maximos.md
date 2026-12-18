# Un funcional de máximos que se reproduce con error relativo pequeño

Con las notaciones de [losa](losa.md) y [balance](balance.md), usaremos el browniano bilateral con caída lineal $W_i=Z_i-\chi |x_i|/2$ y $W'=KW$. Para un vector determinista $a=(a_i)_{i\in\mathbb Z}$ no negativo de soporte finito, sea
$$
              \mathcal D(a)=\mathbb E\max_i a_i e^{W_i}.
$$
Es el funcional de exponentes de un proceso de Brown–Resnick, véase [Kabluchko, Schlather y de Haan](https://arxiv.org/pdf/0806.2780). Demostramos directamente las propiedades necesarias. El resultado de esta nota es que para algún $\beta>0$, uniformemente en $a$ y en compactos interiores de pendientes,
$$
 \boxed{\quad
   \left|\mathbb E\max_i a_i e^{W'_i}-\Lambda\mathcal D(a)\right|
                   \le C b^\beta\mathcal D(a),\qquad
               \Lambda=\exp(\chi^2 v''(r)/24).
 \quad}
 \tag{MaximosPropios}
$$
El punto es la uniformidad aun cuando el soporte se haga arbitrariamente grande para $b$ fijo pequeño. Se usará (VentanaPropia), que en cambio se demostró en radio $O(\log(1/b))$ en las unidades $x_i$.

## 1. Traslación y dos bloques a distancia

Por inclinación gaussiana, para todo sitio $z$ y toda función medible no negativa $\Phi$ que satisfaga $\Phi(g+\ell)=e^\ell\Phi(g)$ al sumar una constante, se tiene para $V=W,W'$
$$
              \mathbb E\Phi((V_{i+z})_i)=\mathbb E\Phi(V).
 \tag{TrasladarMax}
$$
En efecto $\mathbb E e^{W_z}=1$ y bajo esa densidad $(W_{i+z}-W_z)_i$ tiene la ley de $W$. La covarianza de los incrementos es la misma, y el cambio de media del incremento es
$\chi(|x_{i+z}|-|x_i|-|x_z|)/2$, que deja media $-\chi |x_i|/2$. Para la salida se resta también $W_z$ y se trasladan los relojes. La matriz $K$ tiene ley invariante por traslación simultánea de ambos índices, independiente de la entrada incluso bajo el cambio de ley.

Sean $J_j=[jN,(j+1)N)\cap\mathbb Z$, $a_j^*=\max_{i\in J_j}a_i$ y $U_j(V)=\max_{i\in J_j}a_i e^{V_i}$. Para $V=W,W'$,
$$
 \mathbb E U_j(V)\le C a_j^*,\qquad
 \mathbb E\min(U_j(V),U_k(V))
       \le C e^{-d|j-k|}\sqrt{a_j^*a_k^*}.
 \tag{Solapamiento}
$$
Para la primera se usa (TrasladarMax) y luego la cota de un máximo browniano en longitud acotada o (ColaLosa). Para la segunda tomamos $z=jN,z'=kN$ y acotamos el mínimo por la media geométrica. Extraemos el factor
$$
         \mathbb E e^{(W_z+W_{z'})/2}
                   =e^{-\chi |x_{z'}-x_z|/8}.
$$
Bajo la inclinación normalizada por ese factor, la media del perfil es el promedio de las dos medias obtenidas inclinando en $z$ o en $z'$ por separado. Los incrementos mantienen la covarianza browniana con una deriva de constante Lipschitz $\le\chi/2$ en las coordenadas físicas reescaladas, incluso al cruzar los puntos de cambio. Por tanto los dos máximos de $V_i-W_z$ y $V_i-W_{z'}$ en sus bloques respectivos tienen momentos exponenciales de parámetro uno uniformemente acotados, también para la salida por (ColaLosa) aplicada tras trasladar y volver a anclar la entrada. Por Cauchy–Schwarz se obtiene la estimación, usando $N b^2\ge1$.

En particular existen $d_0,C>0$ tales que
$$
          d_0\sum_j a_j^* \le\mathcal D(a)\le C\sum_j a_j^* .
 \tag{BloquesMax}
$$
La cota superior es directa. En cada bloque $\mathbb E U_j(W)\ge a_j^*$ usando un sitio de coeficiente máximo. Seleccionamos una clase módulo $h$ cuya suma de coeficientes máximos sea al menos $1/h$ de la total. El máximo de ese grupo es al menos su suma menos la suma de todos los mínimos por pares, como se ve al conservar los pares con un máximo. Por (Solapamiento) y $2\sqrt{xy}\le x+y$, la pérdida en promedio es a lo sumo $C\sum_{l\ge1}e^{-dlh}$ veces la suma seleccionada. Fijar $h$ grande prueba el minorante.

## 2. Descomponer el máximo en récords locales

Usamos $L=\lfloor\epsilon_0\log(1/b)\rfloor$ como en (VentanaPropia), para una constante de test absoluta suficientemente grande. Escribimos
$$
         T_j(V)=\left(U_j(V)-\max_{j-L\le k<j} U_k(V)\right)^+ .
$$
El telescopio de máximos desde la izquierda da
$$
   0\le\sum_j T_j(V)-\max_i a_i e^{V_i}
              \le\sum_j\sum_{k<j-L}\min(U_j(V),U_k(V)).
$$
En efecto, si se usaran todos los bloques anteriores, la suma sería el máximo. La diferencia en el sumando $j$ es a lo sumo el mínimo de $U_j$ y el máximo omitido. Por (Solapamiento) la esperanza del error para cada una de las dos listas es $\le C e^{-d L}\sum_j a_j^*$.

Para cada $j$ se traslada el inicio de $J_j$ a cero por (TrasladarMax). Se divide por $A_j=\max_{j-L\le k\le j}a_k^*$, omitiendo si es cero. El funcional $T_j/A_j$ trasladado depende de los valores en $[-L N,N-1]$ y tiene la homogeneidad de (TrasladarMax). Sobre perfiles anclados satisface las dos cotas de test de [losa §2](losa.md) con constante absoluta, independientemente de los coeficientes y del número de sitios. Basta aplicar $|e^x-e^y|\le|x-y|(e^x+e^y)$ a cada sitio y tomar el máximo. Su media en $W$ está uniformemente acotada por el primer bloque. Para la salida el valor antes de anclar es precisamente $e^{(KW)_0}$ veces el test anclado. Por (VentanaPropia),
$$
              |\mathbb E T_j(W')-\Lambda\mathbb E T_j(W)|
                                 \le C A_j b^{\eta'} .
$$
Sumando y usando $\sum_j A_j\le (L+1)\sum_j a_j^*$ se obtiene error total a lo sumo
$$
              C\big(e^{-d L}+(1+L)b^{\eta'}\big)\sum_j a_j^* .
$$
Es una potencia de $b$ por $\epsilon_0>0$ fijo. (BloquesMax) permite expresarlo como error relativo y prueba (MaximosPropios).
