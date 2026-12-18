# Celdas próximas al máximo en una hoja

## 1. Máximos con bonos arbitrarios

Fijemos $A,C_1,B\ge1$. Sea $H$ un entero grande y $R=A H^{1/3}$. Tomamos una lista finita determinista no vacía $(x_i,y_i,b_i)$ con $|x_i|,|y_i|\le R$ y $b_i\in\mathbb R$, sin restricción sobre el número de elementos ni sobre los bonos. Sea
$$
                        M=\max_i (R_1(x_i;y_i)+b_i).
$$
En una coordenada elegida, por ejemplo $x$, tomamos una partición regular de la recta en celdas de ancho $h\in[e^{-C_1H},1]$, con origen determinista y asignación determinista de las fronteras a una de las celdas vecinas. Contamos las celdas en que **algún** punto de la lista da un valor al menos $M-B\sqrt{hH}$. Para su número $N$ se tiene
$$
                  \mathbb P\{N>C H^4\}\le C e^{-c H}.
 \tag{Celdas}
$$
La misma conclusión se aplica a cualquier subfamilia de celdas de la partición, contando siempre desde el máximo sobre toda la lista. La elección de la coordenada es indistinta. En particular sirven los bonos $b_{ij}=f_i-g_j$ en todos los pares, aunque los precios de prueba $g_j$ no tengan ninguna regularidad.

## 2. Demostración

Usamos [traslaciones](trasladar.md) con la coordenada elegida como salida, trasladando la caja a $[0,2R]^2$ y reflejando de ser necesario. Ponemos $d=2 B\sqrt{hH}$ y $r=C_4 H^3 h$ con $C_4$ grande a fijar. Si $r>1$, a lo sumo $2+2R/h\le C H^{10/3}$ celdas tienen puntos. Supongamos ahora $r\le1$. Cubrimos $[0,2R]$ con intervalos consecutivos de longitud $r$ empezando en cero. En el último intervalo que sobresalga a la derecha usamos también la longitud $r$, ampliando en una unidad el margen derecho disponible para las rampas. Concretamente aplicamos [traslaciones](trasladar.md) con $R'= (A+1)H^{1/3}$ y la caja ya trasladada contenida en $[0,2R']^2$. Asignamos cada punto a un solo intervalo. Hay a lo sumo $e^{C'_1 H}$ intervalos. Separamos sus índices por residuos módulo tres. Dentro de cada clase las bandas ampliadas tienen interiores disjuntos. Omitimos los intervalos sin puntos.

Trabajamos primero con $Y_k$ de (CortarLineas), con $k=\lceil C_2H\rceil$ según la caja ampliada. Para una clase no vacía, sea $V_I$ el máximo de los valores con sus bonos para los puntos asignados a $I$, y $V$ el mayor $V_I$ de la clase. Mostraremos que, salvo probabilidad $\le C e^{-cH}$, hay a lo sumo $H$ índices con $V_I\ge V-d$. Esta estimación sólo usa la clase considerada.

Intersecamos el evento de por lo menos $H+1$ índices con $E$ de (PendientesLineas). Lo partimos según el conjunto $\mathcal J$ de los $H$ mejores índices, desempatando por posición. Denotamos por $D_{\mathcal J}$ las partes resultantes. Para cada parte se consideran las $2^H$ transformaciones de (MoverLineas) con
$$
                          t_I\in\{4d,8d\},\qquad I\in\mathcal J .
$$
El costo logarítmico en (CostoTrasladar) por índice es a lo sumo
$$
               8 C_3 H d/\sqrt r+32 k d^2/r
                          \le C/\sqrt{C_4}+C/C_4 .
$$
Se elige $C_4$ para que este costo sea menor que $(\log 2)/2$. Las constantes del corte y de (PendientesLineas) se pueden fijar antes de $C_4\ge1$, pues la cota exponencial de la cantidad de intervalos sólo usa $r\ge h$.

Todas las imágenes para todos los conjuntos y todas las elecciones son disjuntas. En efecto los $H$ mayores valores de la clase tras el cambio identifican $\mathcal J$, porque en ellos hubo aumentos de por lo menos $4d$ partiendo de valores en $[V-d,V]$. Los restantes no se movieron. El mejor de los restantes da una altura $V_0\in[V-d,V]$. Midiendo los $H$ valores nuevos desde $V_0$, los intervalos $[3d,5d]$ y $[7d,9d]$ identifican los dos posibles aumentos. Sólo se usan para esta recuperación los valores calculados con la **restricción** $Y_k$ en la imagen.

Por (CostoTrasladar), la suma de las probabilidades de las imágenes es al menos
$$
                  2^{H/2}\sum_{\mathcal J}\mathbb P_m(D_{\mathcal J}).
$$
Es a lo sumo uno por disjunción. Sumando el fallo de $E$ y las tres clases obtenemos la cota deseada sobre los intervalos. Todo punto a menos de $d$ del máximo global tiene un intervalo entre los contados en su clase. Un intervalo de longitud $r$ intersecta a lo sumo $3+r/h$ celdas. Esto da el umbral $C H^4$ con la tolerancia $d$ en $Y_k$. Por (CortarLineas) vale también para $P_m$ con costo adicional $C e^{-cH}$.

Por último, para $H$ y la lista fijos, el evento de que haya más de $C H^4$ celdas con algún valor estrictamente mayor que el máximo menos $d$ es abierto en las evaluaciones de la hoja. Se pasa a $m\to\infty$ con la cota sobre $P_m$. Se obtiene (Celdas) por la reserva del factor dos en $d$. El argumento no usa la ley condicional de las evaluaciones cercanas dado el máximo.

