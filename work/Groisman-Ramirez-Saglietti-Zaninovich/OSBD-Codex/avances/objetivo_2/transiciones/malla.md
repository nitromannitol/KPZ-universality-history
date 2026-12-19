# Una entrada con alturas prescritas y descensos locales

## 1. Nodos, tramos y escalas

Los centros, las alturas, los destinos y los umbrales son deterministas, y $m$ cuenta los centros.

Sean $H\ge H_0$ y $p=m+1$ enteros, con $m\ge1$, $H\ge\log p$, $pH\le\epsilon_0\log T$, y
$$
                L=A_0(pH)^{1/3},\qquad \rho=e^{-H}
$$
como en [dominio](dominio.md). Tomemos $m$ centros $u_i$ de la red $\Delta_T\mathbb Z$ ordenados, a distancias mutuas $\ge 8\rho$, en $[-L/2,L/2]$. Sean $f_i$ alturas reales de máximo cero. Los $p$ huecos serán los $m-1$ intervalos entre centros consecutivos y los dos intervalos entre el primer o último centro y el correspondiente extremo de $[-L,L]$.

Partimos cada hueco interior de longitud $d$ en dos mitades de radio $r=d/2$ medido desde cada centro vecino hacia el punto medio. Cada hueco exterior es una sola parte de radio $r=d$ medido desde su centro. En cada parte ponemos los nodos, en distancias crecientes desde el centro,
$$
          0,\quad l_0=r2^{-n},\quad l_1=2l_0,\ \ldots,\ l_n=r,
      \qquad n=\lfloor\log_2(r/\rho)\rfloor .
$$
De ese modo $\rho\le l_0<2\rho$, $n\ge2$ y cada punto medio común es un único nodo. Denotamos por $e$ los tramos entre nodos consecutivos, por $d_e$ sus longitudes, y por $d(q)$ la distancia de un nodo $q$ al centro más próximo en ese hueco, usando $d(q)=\rho$ en los centros mismos. Las longitudes son $\ge\rho$ y para cada extremo $q$ del tramo $e$,
$$
                    d_e/2\le d(q)\le 2d_e .
$$
El número de tramos en cada hueco está acotado por $C_* H$ con $C_*$ fijo, pues $\log(2L)=O(H)$ cuando $\log p\le H$. Los nodos auxiliares no tienen por qué estar en la red de OSBD.

En un hueco se llaman bordes fijos los primeros nodos a distancia $l_0$ de los centros y, si el hueco es exterior, también el extremo de $[-L,L]$. Los tramos desde un centro a su primer nodo se llaman tramos iniciales. Los nodos estrictamente entre los dos bordes fijos de cada hueco son sus nodos variables, al menos uno. En ellos se toma una lista $k$ como en [diferencias](diferencias.md), con el orden espacial, independiente en sentido funcional de las listas en los otros huecos. En los bordes fijos se pone $k_q=H$. No se imponen restricciones de razón con esos bordes. Los centros no llevan índice $k_q$.

## 2. Perfil aleatorio para cada elección de las listas

Definimos $l(x)$ por interpolación lineal de $f_i$ entre centros y extensión constante en los huecos exteriores. Sea $d_*(x)$ la distancia al centro más próximo. Es lineal en cada tramo. Tomamos constantes $B,\Lambda\ge1$ que elegiremos después. El valor nodal del perfil $h_k$ es
$$
  h_k(q)= l(q)-B L d_*(q)-
                \Lambda\sqrt{d(q) k_q}\,\mathbf1_{\{q\text{ no es centro}\}}
                  +\sqrt{d(q)}\,V_q ,
 \tag{DatoNodal}
$$
donde el término con $k_q$ se omite en los centros y los $V_q$ son uniformes independientes en $[0,1]$. Dentro de cada tramo se interpola por la cuerda y se suma un puente de cero a cero de varianza dos. A partir de los dos extremos de $[-L,L]$ se prolonga con incrementos brownianos libres de varianza dos. Todas estas fuentes son independientes entre sí y del núcleo. Se usan las **mismas** uniformes, puentes y prolongaciones en todas las listas. Con $P=D_T$ se lee el resultado sólo en los nodos de la red original para la acción del núcleo. Con $P=R_1$ se usa la maximización en el continuo.

## 3. Comparar con las opciones puntuales

Sea $\mathcal Y\subset[-L/2,L/2]\cap\Delta_T\mathbb Z$ una familia no vacía de destinos y $g_y$ umbrales reales. Trabajamos en el suceso de (ControlHoja) de [dominio](dominio.md). Supongamos que los centros cumplen la prueba
$$
                         f_i+P(u_i;y)\le g_y
                                  \quad(i\le m,\ y\in\mathcal Y).
 \tag{Centros}
$$
Tomamos $B\ge2 C_K$ con $C_K$ la constante de la deriva en (ControlHoja). Para $x$ en un tramo $e$, sean $w_q(x)$ los dos pesos baricéntricos de los extremos. Existen cantidades $Z_e\ge1$ tales que, simultáneamente en todas las listas, puntos admisibles del tramo y destinos,
$$
   h_k(x)+P(x;y)-g_y
      \le \sqrt{d_e}\left(Z_e-
                  \frac{\Lambda}{\sqrt2}
                      \sum_{q\in\partial e,\ q\ {\rm no\ centro}}
                                       w_q(x)\sqrt{k_q}\right).
 \tag{Suprimir}
$$
Se pueden usar cantidades que cumplen en cada hueco $I$
$$
                   \sum_{e\subset I} Z_e^2
                         \le C\sum_{e\subset I} W_e^2 ,
 \tag{SumaLocal}
$$
con $W_e$ de (Oscilaciones), y $C$ independiente de $B,\Lambda,K$.


En efecto, en un hueco interior de extremos $u,v$ escribimos $x=(1-\theta)u+\theta v$. Por (Centros),
$$
 \begin{split}
     l(x)+P(x;y)-g_y
         \le &(1-\theta)(P(x;y)-P(u;y))\\
                 &+\theta(P(x;y)-P(v;y)).
 \end{split}
$$
En un hueco exterior usamos sólo su centro. La distancia media ponderada de $x$ es $2\theta(1-\theta)(v-u)\le 2 d_*(x)$ en el primer caso y $d_*(x)$ en el segundo. La deriva se absorbe con el descuento $B L d_*(x)$. Las uniformes, el puente del tramo y el término $\rho^2$ de (ControlHoja) aportan en conjunto a lo sumo $C W_e\sqrt{d_e}$. El descenso de las alturas de los extremos del tramo tiene el signo y el tamaño de (Suprimir) por el control de $d(q)$. Resta estimar los incrementos brownianos de (ControlHoja).

Para la parte de radio $r$ del centro más próximo a $x$, al sumar desde ese centro se paga en unidades $\sqrt{d_e}$ a lo sumo
$$
                C\sum_{a\preceq e}\sqrt{d_a/d_e}\,W_a ,
$$
donde $a$ recorre los tramos hasta $e$ inclusive en orden creciente de distancia. Al sumar los cuadrados de estas expresiones en $e$ el costo es $\le C\sum_a W_a^2$ porque los pesos están dominados por $C2^{-j/2}$ a $j$ posiciones de distancia. Se puede usar Cauchy–Schwarz con estos pesos y sumar la progresión geométrica dos veces. Para el otro centro, si existe, el peso es $\le 2 d_e/(v-u)$. Se agrega por tanto a la cota de cada $Z_e$ a lo sumo
$$
        C\sqrt{d_e/(v-u)}\sum_{a\subset I}\sqrt{d_a/(v-u)}\, W_a.
$$
La suma de sus cuadrados se acota por $C\sum_{a\subset I}W_a^2$ por Cauchy–Schwarz y $\sum_{a\subset I}d_a=v-u$. Esto prueba (SumaLocal). En el punto medio se usa en cada tramo el centro de su propia parte.

