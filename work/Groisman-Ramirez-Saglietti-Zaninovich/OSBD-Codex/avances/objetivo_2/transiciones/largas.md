# Transiciones a través de ventanas largas

## 1. Datos y escala

En las unidades de [tubos](tubos.md) usamos una duración física $s$ y la referencia de duración uno. Fijemos $a,b,A\ge1$. Para algún $\epsilon>0$, si $H$ es entero suficientemente grande y
$$
                       H\le\epsilon(\log s)^{1/40},
$$
se tiene el siguiente resultado. Las familias finitas no vacías de entradas $(x_i,f_i)$ y pruebas $(y_j,g_j)$ son deterministas, con alturas y umbrales reales, en la red $\Delta_s\mathbb Z$, y están contenidas espacialmente en un intervalo de longitud a lo sumo $e^{aH}$. Pedimos
$$
 \begin{gathered}
       \min_i|x_i-y_j|\le 1 \quad\text{para todo }j,\\
       |f_i-f_l|\le A\big(H^{2/3}+H^{1/3}|x_i-x_l|\big)
                              \quad\text{para todo }i,l .
 \end{gathered}
 \tag{EntradaLarga}
$$
Entonces uniformemente en estos datos, localmente en la pendiente,
$$
 \begin{split}
   &\big|\mathbb P\{f_i+D_s(x_i;y_j)\le g_j\ \forall i,j\}\\
   &\hspace{7mm}-\mathbb P\{f_i+R_1(x_i;y_j)\le g_j\ \forall i,j\}\big|
                                                         \le e^{-bH}.
 \end{split}
 \tag{VentanaLarga}
$$
La restricción de red en la referencia permite usar exactamente las mismas posiciones que en OSBD.

## 2. Localización conjunta en dos sentidos

Se escribirá $q=H^{1/3}$. Fijemos un costo deseado $e^{-M_0 H}$ por intervalo de longitud $q$, con $M_0\ge1$ arbitrario. Usaremos en ambas leyes dos hechos cuyo costo puede hacerse así de pequeño, con constantes que dependen de $A,M_0$.

**Orígenes para un intervalo de destinos.** Para $y_j$ en un intervalo fijo de longitud $q$, simultáneamente, los valores de $\max_i(f_i+P(x_i;y_j))$ se obtienen usando sólo $|x_i-y_j|\le L q$ con $L$ constante. En efecto se traslada el centro a un nodo cercano y se aplican (TechoRecta) y (PisoCaja) de [techos](../cuantitativo/techos.md) con parámetro $D=C_0 q$, $\eta=1$, y caja de radio $3D$ para el piso. Salvo el costo enunciado
$$
        P(x_i;y_j)\le C D^2-kD|x_i-y_j|,\qquad
        P(x_{i_0};y_j)\ge -C D^2\quad (|x_{i_0}-y_j|\le1).
$$
Se toma $C_0$ para tener el costo deseado y $k C_0>2A$. (EntradaLarga) y la disponibilidad de $i_0$ dan el resultado eligiendo $L$ suficientemente grande.

**Copias para las parejas próximas.** En OSBD para todos los $y_j$ de ese intervalo y $|x_i-y_j|\le Lq$, hay acceso y los óptimos se mantienen en un tubo de radio $L' q$ desde el centro del intervalo alrededor de la característica, salvo el costo deseado. La posición transversal del tubo se mide en unidades de $\tau s^{2/3}$, incluyendo un margen para las marcas de salto y para el desplazamiento central $cs+O(1)$. Para verlo usamos (PisoCaja) para una caja de radio $(L+3)D$ y el control con oscilación de camino de (Multiescala) como en [tubos §2](tubos.md). En esa última aplicación, para los orígenes dentro de la caja se conserva el término de oscilación en la prueba de (TechoRecta). El precio de cada camino más $kD$ veces la oscilación de su desplazamiento desde la característica es entonces $\le C_L D^2$ porque los orígenes están a distancia $\le(L+3)D$ del centro trasladado. El piso para los óptimos es $-C'_L D^2$. Se elige aquí $D=C'_0 q$ con $C'_0$ suficientemente grande **después** de $L$ y luego se toma $L'$ suficientemente grande. Las condiciones superiores sobre $D$ son válidas para $s$ grande.

Partimos ahora la ventana en bloques consecutivos de longitud $B q$ con $B$ entero fijo mayor que $4L'+4$, cubriendo el borde con un último bloque completo. Agrupamos cada bloque en $B$ intervalos de longitud $q$. Para cada bloque construimos una copia del núcleo completo conservando los relojes en la unión de los tubos de sus intervalos y renovando todos los demás con un ambiente independiente propio. Los tubos de bloques no vecinos son disjuntos. La familia de copias tiene dependencia de alcance uno y marginales originales. Para cada bloque, los precios de todas las parejas próximas con destinos en él son los del original salvo costo $\le 2B e^{-M_0H}$, aplicando el control en los tubos en ambas realizaciones.

En la referencia se dispone de las mismas copias para las listas finitas. Fijadas las listas y los parámetros, se usa OSBD con otras duraciones $s'\to\infty$ y una dirección interior fija, redondeando todos los puntos en las nuevas redes. Se admiten márgenes de una unidad de distancia en los intervalos y en $Lq$, incluidos en la elección de $L'$. Se conservan los mismos bloques y tubos en las coordenadas escaladas, con redondeos de una fila. Por (Paisaje) se pueden extraer límites conjuntos de las evaluaciones de los núcleos completos y del original, usando $H^+$ y acceso en las listas con probabilidad tendiente a uno. La igualdad de las evaluaciones próximas es cerrada y pasa al límite con su cota inferior de probabilidad. Las independencias entre subfamilias separadas se conservan por convergencia de productos. Sólo entonces se aplican las pruebas con sus umbrales.

## 3. Ensayos de grupos de bloques

Para el bloque de índice $l$ sea $X_l$ el indicador de que algún destino del bloque incumple su cota al usar la copia del bloque, permitiendo para cada $y_j$ sólo orígenes con $|x_i-y_j|\le Lq$. Para un bloque vacío es cero. En cada modelo estos indicadores tienen dependencia de alcance uno. Si $N$ es la cantidad de bloques, con costo $\le 3BN e^{-M_0 H}$ coinciden todos a la vez con los indicadores de incumplimiento por bloque en el núcleo original con la lista completa de entradas. Además, en ese evento, para cualquier sublista de bloques se obtienen los mismos indicadores usando en el original una **lista común** de entradas que incluya todas las próximas a sus destinos y no añada entradas nuevas. Esto último resulta del primer control de §2.

Usamos (RachasCortas) de [rachas](rachas.md) con $a+1,b+1$ y los correspondientes $K,M$. En efecto $N\le e^{(a+1)H}$ para $H$ grande. Elegimos $M_0>M+a+b+5$ antes de fijar $L,L',B$. Para una sublista de bloques en un intervalo de hasta $KH$ bloques, en el núcleo original se usan todas las entradas en ese intervalo ampliado $Lq$ por cada lado y sólo los destinos de la sublista. El caso sin destinos no necesita comparación. Tras una traslación común por un nodo, todo queda en radio
$$
                          (KB+2L+2)H^{4/3}.
$$
Se aplica (TransicionGeneral) de [selección](adaptativa.md) con parámetro $H^4$ y constante espacial $KB+2L+2$. Esto requiere precisamente $H^4\le\epsilon'(\log s)^{1/10}$. Su costo $C e^{-c H^4}$, más los dos costos de §2 sobre el total de bloques, es $\le e^{-M H}$ para $H$ grande. Constituye la estimación de (RachasCortas) en todas las sublistas requeridas. Al volver al evento completo se pagan otra vez los costos de las copias y de la localización, dando (VentanaLarga). Todas las constantes elegidas antes de $\epsilon$ son independientes de $s,H$.

