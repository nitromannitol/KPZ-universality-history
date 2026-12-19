# Ventanas múltiples con un presupuesto global de pérdida

**13 de diciembre de 2026.** Queremos contar saltos y pasos rápidos de una trayectoria casi óptima entre posiciones elegidas con los relojes. En una ventana pequeña haremos aumentar el valor del libre en casi $\sqrt\ell$ unidades al retirar la condición de paso rápido. En una lista de ventanas ese aumento permite pagar un único presupuesto de déficit, en lugar de la tolerancia completa en cada una.

## 1. Un paso rápido

Sea $\ell\to\infty$, $D=\sqrt\ell$, $\Lambda=\log(2+\ell)$, $c_0\ge1$ fijo, $n\le M=\lceil\Lambda^{c_0}\rceil$. En $[0,3\ell]$ consideremos $n$ filas de Poisson independientes de tasa uno. El libre $X$ es el de [89]. Usamos como trayectorias las listas de tiempos
$$
            0=u_0\le u_1\le\cdots\le u_n=3\ell.
$$
El peso suma las cuentas de la fila $j$ entre $u_{j-1}$ y $u_j$, incluyendo las puntas. Con probabilidad uno los tiempos de marcas de la caja son distintos, de modo que estas cuentas forman una cadena. Se permiten intervalos nulos y en ese caso se puede recoger una marca en el punto. Toda cadena está contenida en la de alguna lista, y el máximo de pesos es $X$.

Fijamos $c_1\ge1$ y llamamos regular a la caja si para cada fila y todo intervalo $I$ de duración $a$, con cualquier convención,
$$
                        |N(I)-a|\le\Lambda^{c_1}(1+\sqrt a).
                                                                    \tag{1}
$$
Se toman $c_1$ y $\ell$ suficientemente grandes cuando interese la probabilidad de regularidad. Para $w\ge1$ sea $A_w$ el evento de regularidad y existencia de una lista de peso $\ge X-w$ con una fila $j$ estrictamente interior que verifica
$$
          u_{j-1}\in[\ell,2\ell],\qquad 0\le u_j-u_{j-1}\le w^2 .
$$
Todas estas condiciones son medibles, por la lista de marcas y la compacidad de los sistemas de desigualdades de los cortes para las subcadenas posibles.

Tomemos
$$
       e=c_0+c_1+5,\qquad J=\lfloor D\Lambda^{-2e}\rfloor,\qquad
       1\le w\le D\Lambda^{-10e}.
$$
Para todo $b\in\mathbb R$, incluso con desigualdad estricta en ambos lados o con $b=-\infty$, afirmamos
$$
       \Pr(A_w,\ X\ge b)
           \le \delta_w\Pr(X\ge b+J),\qquad
             \delta_w=\Lambda^{14e}\frac{w^2}{\ell}.              \tag{2}
$$
El factor $w^2$ resulta de cuatro diferencias pequeñas entre longitudes y de elegir el tiempo en una malla de paso $w^2$.

## 2. Aumento de la primera longitud en dos tableaux

Si $n\le2$ el evento es vacío. En otro caso tomemos la malla de puntos $s=\ell+k w^2$ con $k\ge0$ entero y $s\le2\ell$. Para una lista testigo usemos el último $s\le u_{j-1}$. Se tiene $u_j-s\le2w^2$. En $[s,u_j]$ podemos retirar la porción de la cadena y recorrer sólo la fila $j+1$, a costo $\le \Lambda^e w-w$ por (1). En efecto las duraciones de los segmentos retirados suman $u_j-s$ y el costo es a lo sumo $(n+1)\Lambda^{c_1}(1+\sqrt2 w)$, permitiendo ambas inclusiones de las puntas. No hay marca en $s$ casi seguramente. Al pegar lo nuevo no contamos dos veces una marca de $j+1$ en $u_j$.

Sean $X_a$ el libre en las primeras $a$ filas hasta $s$ e $Y_a$ el de las filas $a,\ldots,n$ después de $s$. Escribimos $S_a=X_a+Y_a$. Vale $X=\max_a S_a$ por composición a tiempo fijo con omisiones permitidas. Si $i=j-1$ y $B=\lceil\Lambda^e w\rceil$, se tiene
$$
              X_i+Y_{i+2}\ge X-B,\qquad B\le J.                 \tag{3}
$$
Bajo (1), por suma de desviaciones en las filas de cada óptimo,
$$
       X_n\le s+\Lambda^e D,\qquad
       Y_1\le 3\ell-s+\Lambda^e D .
$$
Conservamos sólo estas condiciones sobre los dos tableaux del corte en $s$, junto con (3) y $X\ge b$. Aquí se ha retirado cualquier información restante sobre la lista y la regularidad. Las leyes de los dos tableaux son las de [69, (4)] a sus duraciones, el de la derecha con la inversión de tiempo y letras. Son independientes.

Procedemos como en [91, §3] con $h=2$ y un tamaño $J$ común. En el tableau izquierdo aumentamos la primera longitud mediante dos incrementos enteros arbitrarios en $[0,J]$ en los niveles $i+1,i+2$. En el derecho, avanzando hacia etiquetas menores, usamos un incremento en $[0,J]$ al llegar a $i+1$ y otro en $[5J,6J]$ al llegar a $i$. Los aumentos se acumulan, empezando en cero y conservando el total después del último incremento de cada lado. Se mantienen los entrelazamientos. Las nuevas sumas $S'_a$ aumentaron en la misma cantidad $f\ge5J$ para $a\le i$ y en $\le f-3J$ para $a>i$. Por (3),
$$
    X'=\max S'_a\ge X+J,\qquad
                    i=\max\{a:S'_a\ge X'-B\}.
$$
La recuperación del índice se entiende para cada tiempo de malla fijo, sin necesidad de recuperar el tiempo. En efecto el máximo previo era a lo sumo $B$ mayor que $S_i$, y el nuevo valor en $i$ supera a todos los de la derecha en al menos $3J-B>B$. Conocido $i$, se leen $X_i,Y_{i+2}$ sin cambios y por (3) las cuatro longitudes originales en los niveles de incremento admiten a lo sumo $(1+B)^4$ opciones. Éstas fijan todos los cambios restantes.

Al aumentar la primera longitud final en $q\le 7J$ en un lado de duración $t_0$, la primera coordenada con escalera de la imagen es $z'\le t_0+2\Lambda^e D$. Por [69, (4)] el cociente de masa inicial por masa final es a lo sumo $(z'/t_0)^q$, ya que aumenta el Vandermonde. Es acotado por una constante numérica porque $t_0\ge\ell$ y $J\le D\Lambda^{-2e}$. Contando las $(1+J)^4$ elecciones por original y la multiplicidad en la imagen, la probabilidad en ese tiempo se acota por
$$
       C(1+B)^4(1+J)^{-4}\Pr(X\ge b+J).
$$
El mismo conteo sirve para $X>b$. Sumando en los $\le 2\ell/w^2$ puntos de malla da (2) por $C\Lambda^{12e}\le\Lambda^{14e}$. La restricción de regularidad es necesaria en esta prueba para acotar la razón de masas sin condicionar en el valor del umbral.

## 3. Una lista de ventanas con elección de filas

Consideremos ahora $m$ filas en un intervalo determinista que contenga $p\ge1$ ventanas deterministas de duración $3\ell$, con interiores disjuntos y colocadas en orden temporal. En cada una se ofrecen los intervalos enteros de filas $I=[a,b]\subset[1,m]$ de longitud $1\le b-a+1\le M$. Para cada ventana $j$ y cada oferta $I$ sea $X_{j,I}$ el libre en esas filas y esa ventana. El evento $A_{j,I}$ es el de §1 en esa caja.

Usamos tuplas $\mathbf I=(I_1,\ldots,I_p)$ de ofertas compatibles, lo que significa $\max I_j\le\min I_{j+1}$ para $j<p$. Sea $Z_{\mathbf I}$ la suma de los libres fuera de las ventanas con esas restricciones de etiquetas. Antes de la primera se usan las filas $1,\ldots,\min I_1$, entre dos ventanas las de $\max I_j$ a $\min I_{j+1}$ inclusive, después de la última las de $\max I_p$ a $m$. Las duraciones vacías aportan cero. Casi seguramente no hay marcas en las divisiones. Si $L$ es el libre de toda la caja, se tiene por concatenación
$$
                 Y_{\mathbf I}:=Z_{\mathbf I}
                            +\sum_{j=1}^p X_{j,I_j}\le L .
$$
Para todo presupuesto determinista $b_*\ge0$, con $q=\min(p,\lfloor b_*/J\rfloor)$ se cumple
$$
 \begin{split}
 &\Pr\{\exists\mathbf I\ {\rm compatible}:
      Y_{\mathbf I}\ge L-b_*,\quad A_{j,I_j}\text{ para todo }j\}\\
 &\hspace{18mm}\le (M^2\delta_w)^p
                           \sum_{l=0}^q\binom pl m^{2l}.          \tag{4}
 \end{split}
$$
En particular para $b_*<J$ el último factor es uno. Todos los elementos de la tupla pueden elegirse con los relojes. Para una trayectoria de peso $\ge L-b_*$ cuyos intervalos de filas en esas ventanas son ofertas compatibles, el requisito sobre $Y_{\mathbf I}$ es automático cuando la restricción de la trayectoria a cada tramo exterior está en las filas permitidas.

**Prueba.** Clasificamos los intervalos de cada ventana por su longitud $k$ y el residuo de su primera fila módulo $k$. Hay a lo sumo $M^2$ clases y las ofertas de una clase tienen filas disjuntas. Fijada una clase por ventana, basta comparar las tuplas compatibles de esas clases entre sí. En efecto $Y_{\mathbf I}\ge L-b_*$ implica $Y_{\mathbf I}\ge Y_{\mathbf I'}-b_*$ para todas las otras tuplas de esa lista.

Para una tupla fija $\mathbf I$, condicionemos en todos los relojes exteriores a sus $p$ rectángulos. Cada $Z_{\mathbf I'}$ y todo $X_{j,I'_j}$ con $I'_j\ne I_j$ están fijados. El resto de cada desigualdad es función no decreciente de cada $X_{j,I_j}$ al pasar la diferencia de puntajes a la izquierda. En particular, fijando las otras coordenadas, el conjunto permitido para una coordenada es vacío, la recta o una semirrecta superior.

Aplicamos (2) en las $p$ coordenadas independientes, una a la vez. En cada paso se retira un evento $A_{j,I_j}$, se paga el factor $\delta_w$ y se evalúa la condición creciente en $X_{j,I_j}-J$ en lugar de $X_{j,I_j}$. Se conserva el sentido de monotonía. Tras integrar los datos exteriores, el costo para la tupla $\mathbf I$ es a lo sumo $\delta_w^p$ por la probabilidad, en el mismo modelo original, de las condiciones
$$
       Y_{\mathbf I}-Y_{\mathbf I'}\ge
              J\,d(\mathbf I,\mathbf I')-b_*
                              \qquad\text{para toda }\mathbf I',
$$
donde $d$ cuenta las posiciones distintas. Si dos tuplas satisfacen estas condiciones, al sumar las dos desigualdades cruzadas resulta $Jd\le b_*$. Fijando cualquiera de ellas, las demás están por tanto entre las $\le\sum_{l\le q}\binom pl m^{2l}$ que difieren en a lo sumo $q$ coordenadas, por haber a lo sumo $m^2$ ofertas en cada ventana. Esta cota es determinista para todas las tuplas sobrevivientes en una realización, incluso en los empates. Se suma sobre tuplas tomando la esperanza de ese número, y luego sobre elecciones de clases. Resulta (4).
