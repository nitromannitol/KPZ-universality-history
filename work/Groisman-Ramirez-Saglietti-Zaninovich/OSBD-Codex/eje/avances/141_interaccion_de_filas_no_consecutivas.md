# Interacción de filas no consecutivas y tiempos de salto de las consecutivas

**13 de diciembre de 2026.** Una diferencia mixta no nula da dos cadenas de óptimos que se pueden comparar en una fila durante un intervalo posterior a un salto. Se reserva ese intervalo al cobrar las pruebas de gradientes. Si las dos filas no son consecutivas se transportan dos gradientes adicionales por lado para tiempos de llegada cercanos.

## 1. Resultado

Sea $M\in[\ell^{1+c},\ell^P]$, $c>0$ fijo. Usamos la ley de Poisson independiente de tasa uno en la caja de $M$ filas con tiempo $M\lambda$, $\lambda/\ell$ en un compacto de $(0,\infty)$. Sea $Q$ un intervalo determinista de a lo sumo $\ell$ filas con márgenes de proporción fija en la caja. Sean $i<j$ filas de $Q$ y $S\subseteq Q\setminus\{i,j\}$ un conjunto **determinista**. Denotemos por $\delta(i,j\mid S)$ la diferencia mixta de [117, (1)], cero en inviabilidad de la caja. Se tiene uniformemente para todo $\epsilon>0$
$$
           \mathbb E|\delta(i,j\mid S)|\le
                            C_\epsilon\ell^{-5/2+\epsilon}
                       \qquad\text{si }j-i\ge2.                    \tag{1}
$$
Para $j=i+1$ la cota de [127, (1)] es $C_\epsilon\ell^{-2+\epsilon}$. Damos además una cota de cola para los tiempos de llegada en esta pareja.

Cuando $\delta\ne0$ tomamos los dos problemas del lado de mayor suma en [117, (1)]. Para $\delta>0$ elegimos óptimos de $S$ y $S\cup\{i,j\}$ y el primero omite las dos filas. Para $\delta<0$ elegimos óptimos de $S\cup\{j\}$ y $S\cup\{i\}$, que omiten respectivamente $i,j$. En las filas estrictamente intermedias las dos cadenas son disjuntas en marcas. Todo esto vale para elecciones cualesquiera por [117, §1].

En la cadena indicada para cada omisión marcamos el primer punto en fila estrictamente posterior a la omitida. Es la llegada del salto que la cruza. Para $j=i+1$ y $1\le L_0\le\lambda$, sea $E(L_0)$ la existencia de estas elecciones con $\delta\ne0$ y llegadas distintas a distancia temporal $\ge L_0$. Admitimos en $E$ la falta de una de las llegadas. Se tiene
$$
    \mathbb E\{|\delta(i,i+1\mid S)|\mathbf1_{E(L_0)}\}
                            \le C_\epsilon\ell^{-2+\epsilon}L_0^{-1/2}.
                                                                    \tag{2}
$$
Se distinguen (1)–(2) de una cota para un máximo sobre $S$. En el paso de anticoncentración se mantendrá fija la lista de exigencias.

## 2. Localizar las llegadas

Ponemos $\Lambda=\log(2+M^2\lambda)$, $n=\lceil\Lambda^{12}\rceil$, $D=\sqrt\lambda$ y $K$ para polilogaritmos de $\ell$ con exponentes fijos que pueden cambiar. Las equivalencias de las distintas elecciones de logaritmo se admiten eligiendo esta misma $\Lambda$ en las bandas de [01]. Se pueden ajustar las constantes de toda la regularidad simultánea para que falle con probabilidad $O_A(\ell^{-A})$ para cualquier $A$. Las excepciones se integran con el segundo momento del total de marcas. En el acierto se cumplen las condiciones siguientes.

* Los cuatro óptimos tienen déficit respecto del libre $\le D$ por [10, (1)] y [06, (3)] aplicados a todas las visitas de $Q$. Una sola visita suplementaria cuesta $\le K$ por [127, §2], incluidas las visitas previas arbitrarias. Así la diferencia entre los dos pesos elegidos es $\le K$ y $|\delta|\le K$. La restricción de cada óptimo a una banda de $O(n)$ filas entre sus cortes con duración comparable a $n\lambda$ tiene déficit local $\le K$ por la misma reparación.
* Para $j-i\le4n$ se usa la banda común de $12n$ filas de [01, §2], con márgenes $\ge3n$ para las filas marcadas. Para $j-i>4n$ se usan las dos bandas de $2n+1$ filas centradas en las respectivas filas. Por [08, (2)] todos los tránsitos de las cadenas elegidas en bandas de alturas comparables a $n$ tienen duración comparable a la altura por $\lambda$, incluso en subbandas de altura $\lfloor n/10\rfloor$. La primera y última marca alrededor de cada omisión existen y el salto tiene largo $<n/4$. En efecto, un segmento de $\lfloor n/10\rfloor$ filas sin marca recogida puede atravesarse en tiempo cero sin perder la cadena. Se contradice así la duración. En particular las llegadas quedan en las respectivas bandas, a distancia $\ge c_1n\lambda$ en tiempo de los cortes de entrada y salida de su testigo, para algún $c_1>0$ fijo.
* Las listas de [01, §2] leídas en el exterior de la unión de las bandas cubren las entradas a la primera y salidas de la última de todas estas testigos. Por la duración, para cada par de celdas de las listas, las dos llegadas están en sendas ventanas deterministas dado el exterior de longitud $\le K\lambda$. Para la banda común se toman dos celdas de la lista de entrada, una por testigo, con repetición. El número de pares ordenados se paga con el segundo momento de la lista. En $a\le\lambda$ se integra el tiempo anterior en su ventana y luego la diferencia de tiempos. En $a>\lambda$ se usa el área del producto. No hace falta que las dos ventanas sean vecinas. Para dos bandas usamos la entrada en la primera y la salida de la segunda, aunque las testigos sean distintas. Los números de celdas de las listas tienen momentos de todo orden acotados por polilogaritmos.

Pagada la excepción, fijamos el exterior y un par de celdas. En el interior de las bandas aplicamos Mecke a la marca de llegada si coincide para las dos omisiones y Mecke doble a las dos si son distintas. Las posibles etiquetas de las llegadas están en las bandas y sumarlas cuesta un polilogaritmo. En las pruebas de gradientes se retiran las marcas señaladas aumentando en dos las tolerancias. Para la comparación de los pesos se conservan ambas en los datos, a tiempos ahora fijos. Todas las regularidades usadas para deducir las condiciones necesarias se retiran antes de estimar su probabilidad. La única información aleatoria requerida del exterior en esta cuenta es la posición de las ventanas y su número. Las cotas condicionales que siguen son uniformes incluso en los demás relojes exteriores.

## 3. Banda común y gradientes transportados

En un salto de la fila $l$ a la fila $r$ al tiempo $t$, ambos perfiles libres de la banda leídos hasta ese tiempo y desde él satisfacen
$$
              A_r(t-)-A_l(t-)\le K,\qquad
                   C_l(t)-C_r(t)\le K .
$$
Son las condiciones de [01, §2] por sustitución en la banda con el déficit local, antes de retirar las marcas, incluyendo la unidad de la llegada en el segundo test. En cada orientación esto acota por $K$ cada gradiente de las aristas de filas $(a-1,a)$ con $l<a\le r$. Se admite reiniciar todos los gradientes a cero en tiempos más cercanos a la llegada en el sentido de lectura, por monotonía. Recordemos [D, (Par1)] de [01, §2]. En un intervalo de tiempo determinista de longitud $V\ge256N$ sobre $N$ filas se tiene, para un conjunto de índices distintos,
$$
  \Pr\big\{y_a\le b_a\ \text{para cada índice}\big\}
      \le\prod_a\min\{1,16(1+b_a)\sqrt{N/V}\}+C e^{-cN}.          \tag{3}
$$
Aquí los $y_a$ son los gradientes al final, con inicio a cero, en la orientación directa o inversa. El argumento de comparación estacionaria admite umbrales diferentes. Usamos $N$ comparable a $n$, de modo que el último sumando se absorbe en excepciones de potencia arbitraria. En particular el costo de dos gradientes de cota $K$ es $\le K'/(1+V)$ para cualquier longitud polinómica $V$, usando uno para los tamaños menores que $256 N$.

Si las dos omisiones tienen una única llegada y $j-i\ge2$, el salto tiene longitud al menos cuatro. En lecturas de duración $\lambda$ antes y después de la llegada se exigen cuatro gradientes en cada una. Por (3) e independencia, incluida la integral sobre el tiempo de la marca, el precio es $\le K\lambda\lambda^{-4}$. Esto basta para (1). Una llegada común no forma parte del evento de (2).

Sean ahora $u<v$ las llegadas distintas, $a=v-u$, $a_*=\min(a,\lambda)$. Para cada omisión de $i$ o $j$ usamos las dos aristas inmediatamente adyacentes a la fila omitida. La unión de los dos pares tiene tamaño $2+k$, con $k=2$ si $j-i\ge2$ y $k=1$ si $j-i=1$.

Si $a\le\lambda$, reiniciamos la lectura directa de ambas testigos en $u-\lambda$ y la inversa en $v+\lambda$. Los extremos elegidos están permitidos por los márgenes temporales de §2. Los gradientes directos en $u$ del primer par cuestan umbral $K$, los del otro par no incluidos en el primero cuestan allí umbral $K\sqrt{1+a}$. En efecto en cada nivel el incremento de altura entre $u$ y $v$ es $a+O(K\sqrt{1+a})$. La cota inferior usa sólo la propia fila y la superior añade al valor inicial el libre de $O(n)$ filas en esa duración, por monotonía de los valores iniciales en las filas. Las cotas simultáneas de Poisson por fila y suma de los errores en las particiones dan la estimación, con el mismo orden si se borran las marcas. Se restan niveles contiguos. En la lectura inversa en $v$ se intercambian los papeles. Si $a>\lambda$ sólo se exige el par de $u$ a la izquierda y el de $v$ a la derecha con los mismos reinicios. Por (3) el precio conjunto en $[u-\lambda,u)$ y $(v,v+\lambda]$ es
$$
            \le K\lambda^{-2}
                 \min\left(1,\frac{1+a}{\lambda}\right)^k.        \tag{4}
$$
En estas condiciones necesarias los gradientes transportados se ensayan sólo en los exteriores.

Se añaden los dos gradientes inversos de $u$ con reinicio en $u+a_*/8$, y los dos directos de $v$ con reinicio en $v-a_*/8$. Tienen umbrales $K$ y costo conjunto $\le K/(1+a_*)^2$ en dos intervalos disjuntos, distintos de los de (4). Así se ha dejado sin consultar toda la ventana
$$
                         I=(u+a_*/4,u+a_*/2).                     \tag{5}
$$

## 4. Un intervalo libre para comparar los máximos

Marcamos la cadena $\gamma$ de la primera llegada y llamamos $\gamma'$ a la otra cadena elegida. Si ambas omisiones están asignadas a $\gamma$, ésta es el óptimo de $S$ del caso positivo. Situamos $\gamma$ en la fila de la última marca recogida hasta cada tiempo, cambiando de fila en las llegadas. Entre dos marcas sucesivas no puede haber ninguna marca no recogida de la fila activa, pues se podría añadir sin violar ninguna exigencia.

Durante el intervalo (5) la fila de $\gamma$ permanece en la banda de su primera llegada. Esto se deduce de los márgenes de tiempo de §2 usando esos mismos cortes. Si $\delta>0$ está en filas estrictamente intermedias entre $i$ y $j$, pues ya pasó de $i$ y aún no tomó su primera marca posterior a $j$. Por disjunción en las filas intermedias, $\gamma'$ no recoge ninguna marca que $\gamma$ recoja allí. Si $\delta<0$ y la primera llegada cruza $i$, hasta $v$ la segunda cadena sólo usa filas menores que $j$ y la primera sólo filas mayores que $i$ desde $u$. Las filas en las que podrían compartir marcas son otra vez estrictamente intermedias. Si la primera llegada cruza $j$, las etiquetas están incluso separadas por el orden inverso. Por tanto en todos los casos ninguna de las marcas recogidas por $\gamma$ en (5) está en $\gamma'$.

Dividimos (5) en $4N$ subintervalos iguales, $N$ la altura de la banda de la primera llegada. Como las etiquetas de $\gamma$ son no decrecientes, hay un subintervalo abierto durante el cual permanece en una sola fila de la banda. Para alguno de los $\le4N^2$ pares de subintervalo $I'$ y fila $e$, la cadena $\gamma$ recoge todos los puntos de $\{e\}\times I'$ y $\gamma'$ ninguno. No hay marcas de Mecke en esa región. No se exige a la segunda cadena permanecer en una fila fija.

Para un par fijo y una de las asignaciones de problemas de §1, condicionamos en todos los datos salvo los puntos del rectángulo $\{e\}\times I'$ de área $t'$. Los ensayos de gradientes se han dejado enteros en esos datos. El máximo con requisitos de $\gamma$ y permanencia en $e$ en $I'$ vale, si la cuenta $Z$ es positiva,
$$
                                P_0+Z
$$
con $P_0$ fijo. En efecto se elige un prefijo hasta el principio del intervalo y un sufijo desde el final, en filas respectivamente $\le e$ y $\ge e$, cumpliendo entre ambos todos los requisitos salvo, eventualmente, $e$. El tránsito en $e$ satisface este último si se exige. El máximo para las exigencias de $\gamma'$ evitando todas las marcas del rectángulo vale $P'_0$ fijo. En el evento estudiado ambos máximos restringidos alcanzan los valores de los dos óptimos de la raíz. Si alguno de los problemas restringidos es inviable se omite el caso. Como los dos pesos distan a lo sumo $K$, la cuenta $Z$ ha de pertenecer a un conjunto de tamaño $\le2K+4$ determinado por los datos fijados, agregando el valor cero. La estimación por un átomo de Poisson y la unión sobre los pares y asignaciones dan el factor condicional
$$
                     K/\sqrt{1+a_*}                              \tag{6}
$$
pues $t'=a_* /(16 N)$. Se puede usar un mismo $K$ determinista para las tolerancias por la regularidad inicial. El condicionamiento se hace tras Mecke, con las dos marcas indicadas fijas y con los requisitos $S$ deterministas. No se ha condicionado a que los óptimos reales se comporten de este modo al variar la cuenta.

Para la banda común se integran (4), los dos ensayos interiores y (6). En $a\le\lambda$, aparte de la suma polilogarítmica de etiquetas, orientaciones y celdas, la cota es
$$
       K\lambda^{-1-k}
        \int_{a_0}^{\lambda}(1+a)^{k-5/2}\,da,
        \quad a_0=0\text{ si } k=2,\quad a_0=L_0\text{ si } k=1.
$$

En efecto la primera llegada se integra sobre longitud $\le K\lambda$. Para $k=2$ resulta $K\lambda^{-5/2}$ y para $k=1$ sale $K\lambda^{-2}L_0^{-1/2}$. Para $a>\lambda$ el área de integración está acotada por $K\lambda^2$, y el producto es $\le K\lambda^{-4-1/2}$. Esto concluye la estimación en banda común.

## 5. Bandas distintas

Ahora $j-i>4n$ y sólo hace falta (1). Una llegada única no puede pertenecer a ambas bandas. Por los márgenes de tiempo y la monotonía de reinicio se usan en cada llegada los dos pares de gradientes a ambos lados con duración $\lambda/8$. Cada pareja de filas y ventanas fijadas da precio conjunto $\le K\lambda^{-4}$ por (3). La independencia subsiste cualquiera que sea el orden de los tiempos, pues los ensayos de las dos llegadas están en bandas de filas disjuntas.

Para el intervalo de comparación se usa $I=(u+\lambda/4,u+\lambda/2)$, donde $u$ es la primera llegada. Si $v-u\ge\lambda$ la demostración de §4 vale sin cambio. Si $v-u<\lambda$, las cadenas de las dos llegadas son distintas. En efecto en todo el intervalo de comparación la cadena con llegada en $u$ está en su primera banda y la de la segunda llegada está en la otra, por los márgenes de duración de §2 en ambas direcciones. Para la lectura por última marca se pueden usar los cortes que cambian de etiqueta justo en cada llegada, completando las filas no visitadas con tránsito de duración cero. Luego la segunda cadena evita los puntos del rectángulo de la primera también en este caso. El ensayo de gradientes de la segunda banda puede leer tiempos de $I$, pero nunca esa fila. La cuenta de Poisson de §4 da por tanto $K/\sqrt\lambda$. El área de integración $\le K\lambda^2$ concluye otra vez el precio $K\lambda^{-5/2}$.

En todos los casos se vuelve a la ley original para sumar los pares de celdas de las listas usando sus momentos. Fuera de la excepción inicial $|\delta|\le K$. Absorbiendo los logaritmos en las pérdidas se obtienen (1) y (2).
