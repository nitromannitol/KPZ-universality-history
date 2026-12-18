# Invariancia del déficit al variar la primera línea de RSK

**13 de diciembre de 2026.** El test de inversión de [04, §3] conserva los relojes iniciales y el último cruce de la canónica. Se demuestra que, con un margen en la brecha, conserva también **el perfil completo de los déficits truncados** al pedir visitas en esas filas iniciales. Incluye los puntos exteriores a la ventana que se cambia. La proposición es determinista.

## 1. Enunciado

Trabajamos con $f$ filas y palabras finitas. Dos realizaciones se escriben en una lista común de $N$ instantes que contiene todos sus tiempos de salto. En cada instante cada sistema tiene a lo sumo una marca, permitiendo el símbolo vacío. El corte $t$, $0\le t\le N$, incluye los primeros $t$ instantes. Se representan así los dos lados de cada tiempo. En cada realización el contador de la fila $i$ es $Y_i$ y el perfil libre de las primeras $i$ filas es $C_i$, con $C_0=0$. Por [04, §3],
$$
 K_i(t)=\max_{0\le s\le t}(C_{i-1}(s)-Y_i(s)),\qquad
 C_i=Y_i+K_i,\qquad R_i=C_{i-1}-K_i.
$$
La condición de que a lo sumo una fila tenga una marca en cada tiempo permite usar un mismo corte para la llegada y la salida. Se tiene
$$
 K_i(t)=\min\{K_i(N),\min_{u\ge t}(C_i(u)-R_i(u))\}.              \tag{1}
$$
En efecto $C_i(u)-R_i(u)=K_i(u)+Q_i(u)$ con $Q_i=C_i-C_{i-1}\ge0$. Si $K_i$ aumenta después de $t$, justo antes de su primer aumento $Q_i$ es cero. Si no aumenta se usa el terminal.

Fijamos $1\le k<f$ y definimos, a partir de $C_k$,
$$
 B_k=C_k,\quad B_i(t)=\max_{s\le t}\{B_{i-1}(s)+R_i(t)-R_i(s)\},
 \quad G_i=C_i-B_i\qquad (k<i\le f),
$$
con $G_k=0$. Se tiene $G_i\ge0$ por (1) o por inducción. $G_f$ es la cantidad llamada $G_k$ en [120, (4)], donde el subíndice indicaba el nivel de entrada. Aquí todos los subíndices de $G$ indican el de salida.

Sean dos realizaciones con los mismos $R_i$ y los mismos terminales $C_i(N)$ en todos los niveles. Una tilde denota la segunda realización. Dado un entero $b\ge1$, supongamos
$$
 C_f(t)\ne\widetilde C_f(t)
   \quad\Longrightarrow\quad
           \min(G_f(t),\widetilde G_f(t))\ge b+2.                 \tag{2}
$$
Para $A\subseteq\{1,\ldots,k\}$, sea $C_{i,A}$ el perfil que exige una visita en cada fila de $A$ para $i\ge k$, igual a $-\infty$ en inviabilidad, y
$$
            d_i(t)=\min\{b,C_i(t)-C_{i,A}(t)\}.
$$
Entonces coinciden los relojes hasta $k$ y, simultáneamente para todos los conjuntos $A$ y todos los cortes de la lista,
$$
                   d_i(t)=\widetilde d_i(t)\qquad(k\le i\le f).
                                                                    \tag{3}
$$
Además dentro de un intervalo de cortes donde $G_i>b$ el valor de $d_i$ es constante. Esto último vale con una sola realización.

## 2. Propagación hacia atrás

Por (1) e igualdad de terminales, si $C_{i-1}(t)<\widetilde C_{i-1}(t)$, entonces $K_i(t)<\widetilde K_i(t)$. En la primera realización hay un $u\ge t$ donde
$$
 K_i(t)=C_i(u)-R_i(u),\quad C_i(u)<\widetilde C_i(u).
$$
En particular $K_i$ es constante de $t$ a $u$ y $Q_i(u)=0$. De aquí y de las definiciones se deduce
$$
 G_i(u)\le G_{i-1}(t),\qquad G_i(u)\le G_i(t).                   \tag{4}
$$
Para la primera desigualdad se prueba $s=t$ en $B_i(u)$ y se usa $C_i(u)=R_i(u)+C_{i-1}(t)-R_i(t)$. Para la segunda, $B_i(u)\ge B_i(t)+R_i(u)-R_i(t)$ y $C_i(u)\le C_i(t)+R_i(u)-R_i(t)$.

Bajando desde (2), en todo punto donde difieren los dos perfiles $C_i$ la brecha $G_i$ de la realización **menor en ese punto** es $\ge b+2$. En efecto el paso de $i$ a $i-1$ usa (4) en el mismo sistema, y si el orden se invierte se intercambian los nombres. Esto implica $C_k=\widetilde C_k$ porque $G_k=0$ en ambas realizaciones. Por (1) se recuperan de forma única todos los relojes hasta $k$. Ahora $B_i=\widetilde B_i$ en cada nivel y el mismo margen de brecha vale también para la realización mayor donde $C_i$ difiere. Además
$$
 C_{i-1}(t)\ne\widetilde C_{i-1}(t)
       \quad\Longrightarrow\quad\min(G_i(t),\widetilde G_i(t))\ge b+2 .
                                                                    \tag{5}
$$
Si $C_i(t)$ difiere ya lo sabemos. Si coincide se usa la segunda desigualdad de (4) en el sistema que da el valor menor en $i-1$.

## 3. Cuándo puede variar el costo a lo largo del tiempo

Para $i>k$ y $t\ge1$ vale
$$
                   d_i(t-1)\ne d_i(t)\ \Longrightarrow\ G_i(t)\le b.
                                                                    \tag{6}
$$
En efecto tomemos en el corte con el mayor valor de $d_i$ un óptimo libre y en el otro un óptimo con las visitas de $A$, que allí es viable con déficit $\le b-1$. Si comparten una marca de las filas $k+1,\ldots,i$, intercambiamos los prefijos hasta esa marca. Se obtiene una cadena de visitas al corte de mayor déficit y una libre al otro con la misma suma de pesos, contradicción incluso si el primero era inviable. Así son disjuntas en esas filas.

Apliquemos la duplicación de [04, §3] en el nivel $k$. Se ponen antes de las filas $k+1,\ldots,i$ dos copias de $C_k$, con cada par de aumentos en orden decreciente de etiquetas. Las dos primeras longitudes de la palabra hasta $t$ son $C_i(t)$ y $B_i(t)$. Para comprobarlo, la entrada en el resto tras las dos copias es $C_k$, pues no se toman los dos aumentos de un par. En la palabra de las letras expulsadas de la primera línea aparece además de $R_{k+1},\ldots,R_i$ una copia de $C_k$ como letra menor. En cada par duplicado, si hay una expulsión en el resto ésta viene antes de la expulsión de la copia alta por la baja. Así el libre de la palabra expulsada cumple exactamente la recursión de $B_i$, ya que letras simultáneas en orden decreciente no se pueden acumular en una misma cadena. La primera longitud de la palabra expulsada es la segunda original por la inserción RSK.

En cada cadena anterior se sustituye el prefijo hasta $k$ por la lista de aumentos de $C_k$ hasta su cruce usando una copia distinta en cada una. Esto no baja los pesos, y deja las cadenas disjuntas en todo el sistema duplicado. Se miran ambas hasta $t$, sin necesidad de utilizar el último instante. La pérdida total respecto de $2C_i(t)$ es a lo sumo $b-1+1$, pues $C_i(t)-C_i(t-1)\le1$. Por Greene,
$$
                     C_i(t)+B_i(t)\ge2C_i(t)-b ,
$$
que da (6).

## 4. Propagación hacia adelante

Para $i>k$ la regla exacta en un instante es
$$
 d_i(t)=\min\{b,\ d_i(t-1)+K_i(t)-K_i(t-1),\ d_{i-1}(t)+Q_i(t)\}.
                                                                    \tag{7}
$$
Se separa el cruce a la última fila en $s=t$ o $s\le t-1$, y en este último caso se añaden las marcas de la fila $i$ del instante $t$. Al restar de $C_i(t)$ aparecen los dos cargos no negativos de (7). Por su signo se pueden truncar ya a $b$ los déficits de entrada. El mismo argumento comprende valores infinitos antes del truncamiento.

Inducimos en $i$ y luego en $t$. El nivel $k$ se conoce por §2 y en $t=0$ el dato sólo depende de si $A$ es vacío. Si coinciden $K_i(t),K_i(t-1),Q_i(t)$ en las dos realizaciones se usa (7). En caso contrario difieren $C_i(t)$, $C_{i-1}(t)$ o $C_{i-1}(t-1)$ porque $K_i=C_{i-1}-R_i$. En los dos primeros casos ambas brechas de nivel $i$ en $t$ son $\ge b+2$ por §2. En el último lo son en $t-1$ por (5) y por tanto en $t$ son $\ge b+1$. En efecto $B_i$ aumenta a lo sumo una unidad por instante por el orden de las expulsiones de §3. En todos estos casos (6) muestra que los dos déficits truncados conservan sus valores del instante anterior. Esto termina la inducción, incluyendo los instantes vacíos de uno de los sistemas.

## 5. Dos extensiones y control finito

Se puede sustituir $C_{k,A}(s)$ por $C_k(s)-e(s)$ para cualquier función común $e$ de los cortes con valores en los enteros no negativos o $+\infty$. Por definición se maximiza en el corte $s$ de entrada al resto y se usa ese pago, sin imponer visitas adicionales. La operación de §3 intercambia los datos de entrada junto con el tramo hasta la marca común y conserva la suma, y al sustituir por las copias de $C_k$ se usa $e(s)\ge0$. Por tanto (3), (6), (7) valen también en esta variante. Esto incluye exigir un solo corte de entrada al resto.

En los datos de [120, §3] basta tomar $k$ anterior a una banda libre de visitas y posterior o igual a la última exigencia de la cara. Con el test (5) de esa nota y $2H\ge b+2$ todas las realizaciones legales dentro del tubo de ese test tienen brecha $\ge b+2$ en la celda. Por (3) y (6) de aquí, el costo truncado exacto al nivel $f$ es **común en toda la fibra del tubo y en todos los cortes de la celda**. Fuera de la celda todo el perfil de costos truncados coincide entre realizaciones, sin exigir allí una brecha. La aplicación admite cualquier número finito de grupos de visitas a la vez. Esto evita la aproximación de [120, §2]. No se ha supuesto que la línea interpolada sea una realización de los relojes.

El programa [ensayo_inversion.py](ensayo_inversion.py) sirvió para buscar un contraejemplo antes de la demostración. Con $k=1$ ensaya el desplazamiento de un aumento de primera línea a través de una expulsión, conservando **el tiempo de la expulsión** al alinear las dos listas. En cada entrada compara el costo de cruzar inmediatamente después del aumento elegido de la fila uno, incluyendo el corte cero. Recorre todas las palabras de nueve instantes con tres y cuatro letras, respectivamente, y dos muestras de palabras más largas. Entre los $14046+203153+94749+109001$ pares aceptados con brecha mínima positiva no se encontró un cambio de esos costos a profundidad estrictamente menor que la brecha. La verificación no se usa para reducir el margen de (2).
