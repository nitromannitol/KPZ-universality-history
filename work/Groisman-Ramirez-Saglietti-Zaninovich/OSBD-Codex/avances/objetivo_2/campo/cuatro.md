# Módulo del núcleo en las cuatro variables

## 1. Ventanas y redondeos

En (EscalasCampo) de [geometría](geometria.md) pongamos
$$
      L=n^{1/200000},\qquad
      \Delta=1/\lceil L^{20}\rceil,\qquad \Lambda=\log(2+n).
$$
En esta parte $\Delta_T=1/(\tau T^{2/3})$ sigue denotando la **malla espacial**, y $\Delta$ es el paso temporal. Usamos $P^T_{s,t}$ de [cortes](../transiciones/cortes.md) en el marco móvil, con $m(s)=\lfloor cTs\rfloor$. Escribimos $P(x,s;y,t)=P_{s,t}(x;y)$ en ambas leyes. Sea
$$
          \mathcal K_L=\{(x,s;y,t): |x|,|s|,|y|,|t|\le L,\
                                            t-s\ge 1/L\}.
$$
En OSBD las dos posiciones están en la red. Para todo $p$ fijo, salvo probabilidad $\le C_p n^{-p}$ hay acceso en $\mathcal K_L$ y, para dos argumentos allí,
$$
 \begin{gathered}
   \max(|s-s'|,|t-t'|)\le 3\Delta,\qquad
   \max(|x-x'|,|y-y'|)\le 3\Delta^{2/3}\\
    \Longrightarrow\quad
   |P(x,s;y,t)-P(x',s';y',t')|
             \le C_p \Lambda^{2/3}\Delta^{1/3}\le L^{-6}.
 \end{gathered}
 \tag{ModuloCuatro}
$$
Vale también para la referencia con posiciones reales. Se admiten múltiplos constantes en el radio $L$, en la cota inferior $1/L$ y en las tolerancias de los argumentos, con constantes ajustadas. La prueba explicita los márgenes para que se puedan mover los puntos de la ventana al redondearlos.

## 2. Tiempos de dos mallas vecinas

Consideremos primero OSBD. Refinamos $\Delta$ con $d_j=\Delta 2^{-j}$ hasta el último $j_*$ con $d_{j_*}\ge T^{-5/6}$. Sea $Q_j=(\Lambda+j)^{1/3}$. En cada nivel trabajamos en la red temporal $d_j\mathbb Z$ en radio $2L$ y para pares con duración $w\in[(2L)^{-1},4L]$. Hay a lo sumo $C(1+L/d_j)^2$ parejas. Verificamos los siguientes hechos por pareja con costo de fallo $\le C_B e^{-B(\Lambda+j)}$ para $B$ suficientemente grande y arbitrario. Se pueden ampliar las constantes de $L$ y $1/L$ usadas aquí si se amplían en el enunciado.

* **Precios del par largo.** En radio $3L$ en ambas posiciones hay piso $-C(L^3+L^{1/3}Q_j^2)$, y si sólo una de ellas queda allí hay techo $C(L^3+L^{1/3}Q_j^2)$. Se aplican (PisoCaja) y (TechoRecta) de [techos](../cuantitativo/techos.md) en las unidades de $Tw$ con $D=C_0(Lw^{-2/3}+Q_j)$, tomando $C_0$ grande. El término de la posición menor se absorbe en $D^2$ en esas unidades, y $w^{1/3}D^2\le C(L^2/w+w^{1/3}Q_j^2)$.
* **Variaciones del par largo.** Para ambas posiciones en radio $3L$, a distancia de hasta $4 Q_j d_j^{2/3}$ en cada posición los incrementos cuestan $\le C Q_j^2 d_j^{1/3}$. En (ModuloCaja) de [módulo](../cuantitativo/modulo.md) usamos el mismo $D$, $h=4 Q_j(d_j/w)^{2/3}$ y $u=C_0\sqrt{\Lambda+j}$. La distancia es menor que uno y admisible en la red, pues $Td_j\ge T^{1/6}$. El número de ventanas se absorbe aumentando $C_0$. Para el término de deriva basta que $L d_j^{1/3}/w$ y $(d_j/w)^{1/3}$ sean acotados, lo que se cumple ya en $j=0$. El término de red cuesta $O(T^{-1/3}(\Lambda+j))$, absorbido también en el último nivel. Por encadenamiento en una posición, un movimiento de longitud $h'$ en la caja cuesta por tanto
$$
               C_1(Q_j^2 d_j^{1/3}+Q_j d_j^{-1/3}h').
$$
* **Precio de un tramo de duración $d_j$ adyacente.** Si una punta $v$ está en radio $2L$, se dispone de ambas cotas de (CruceCorto) con $Q_j$ en vez de $q$ y $d=d_j$, para el orden correspondiente de las puntas. Se toma $\lambda>C_1+1$. Basta cubrir con $O(1+L d_j^{-2/3})$ cajas de radio dos en las unidades de $Td_j$ y usar $D'=C_2 Q_j$ con $C_2$ grande. En todas estas aplicaciones se tiene $D\ll(Tw)^{1/3}$ y $D'\ll(Td_j)^{1/3}$ porque $L=T^{o(1)}$ y $Q_j=O((\log T)^{1/3})$.

Para agregar el tramo corto en cualquiera de los dos extremos temporales manteniendo fijas las dos coordenadas móviles en radio $2L$, el cambio de precio cuesta en módulo a lo sumo
$$
                          C Q_j^2 d_j^{1/3}.
 \tag{AgregarTiempo}
$$
En efecto, el corte con la posición móvil de la punta que se modifica usa el piso diagonal. Para la cota superior, si la posición del corte dista a lo sumo uno de esa punta, se usa la variación del par largo y la penalidad de la pieza corta. Si dista más, el techo y el piso del par largo bastan, porque
$$
              \sup_{0\le j\le j_*}
            \frac{L^3+L^{1/3}Q_j^2}{Q_j d_j^{-1/3}}\longrightarrow0
$$
por $d_j\le L^{-20}2^{-j}$. Esto incluye el movimiento de la punta inicial al componer en el otro orden. Las mismas cotas controlan retirar el tramo usando como par largo el que queda.


## 3. Conectores finales

Unimos en niveles y parejas, tomando $B$ con margen sobre $p$. Así (AgregarTiempo) se aplica simultáneamente a todos los pasos de las mallas. Para ir de los tiempos redondeados a paso $\Delta$ hasta los redondeados a paso $d_{j_*}$ se requieren a lo sumo dos pasos por nivel, uno por extremo, usando siempre los mismos sentidos de redondeo. Tanto para ir hacia dentro como hacia fuera del intervalo temporal, los pares intermedios se mantienen en el rango de §2. La suma cuesta
$$
                  C\sum_{j\ge0} Q_j^2 d_j^{1/3}
                         \le C'\Lambda^{2/3}\Delta^{1/3}.
$$

Para $[s,t]$ del enunciado lo encerramos por sus redondeos exterior e interior a paso $d_{j_*}$, conservando las filas físicas fijas. En cada extremo, este último requisito cambia la posición transversal en a lo sumo $C(Td_{j_*}+1)\Delta_T\le C' T^{-1/2}$ en los dos pares redondeados. En todas las parejas de la malla fina esta alteración simultánea cuesta $\le T^{-1/5}$ en el precio normalizado, salvo fallo $\le C T^{-2}$. En efecto en (ModuloCaja) se toma distancia $C'T^{-1/2}w^{-2/3}$, $D=C_3(Lw^{-2/3}+(\log T)^{1/3})$, $u=C_3\sqrt{\log T}$. Tras volver a las unidades de la fórmula, los términos son $\le T^{-1/4+o(1)}$, pues $L=T^{o(1)}$. La elección de $C_3$ cubre un número polinómico en $T$ de ventanas y pares.

Por monotonía del premio crudo al ampliar el tiempo a filas fijas se tiene acceso desde el redondeo interior y se acotan los premios originales por ambos redondeos. Esperar en la fila en cada extremo preserva el acceso y no resta marcas. El centrado por la diferencia de filas no cambia y el cambio en el término de tiempo es $O(T^{2/3}d_{j_*})=O(T^{-1/6})$. Así cada precio queda entre los valores con tiempos redondeados a paso $\Delta$ en ambos sentidos, más o menos $C\Lambda^{2/3}\Delta^{1/3}$ según el lado. Para cualesquiera dos precios del enunciado sus redondeos se comparan con un número acotado de pasos de (AgregarTiempo) y el módulo espacial del nivel cero. Esto prueba (ModuloCuatro). Toda la estimación es sobre un mismo evento medible de las listas de malla. Se mantienen esos eventos con los márgenes indicados, sin exigir continuidad del premio de OSBD al mover simultáneamente los dos tiempos.

## 4. Referencia

Fijamos $n$ y aplicamos a listas finitas la prueba de OSBD con duraciones físicas tendiendo a infinito y redondeos de posiciones. Se amplían ligeramente las constantes del dominio y de las distancias para los redondeos. Por (Paisaje) y acceso con probabilidad tendiente a uno en cada lista, la cota para el fallo por exceso estricto pasa por apertura al límite. Se usan sucesivamente las listas de un denso numerable de las parejas de argumentos que están en los rangos de la prueba. Por continuidad se obtiene (ModuloCuatro) en la referencia sin una estimación de velocidad en ese límite previo.

