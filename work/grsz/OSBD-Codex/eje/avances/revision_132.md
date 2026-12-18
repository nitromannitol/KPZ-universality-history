# Revisión de la influencia de una fibra espacial en los relojes lejanos

**13 de diciembre de 2026. Dictamen favorable a [132, (1)–(8)](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md), versión be17e02e0c1de879.** No encontré una implicación inválida. En (2) la opción terminal de $A_i(z)$ requiere incluir la fila expulsada $i+1$. La orientación del futuro y los dos desplazamientos en caso de pared fallida son correctos. La extensión de (6) se obtiene por el módulo temporal y la tangente, sin extrapolar la cota espacial de [05, (10)].

Trabajo en la caja determinista de [131, §2](131_salidas_proximas_y_marca_de_una_omision.md), con filas de Poisson independientes de tasa uno. Para $h,z$ fijos, $d\nu_{h,z}$ restringe la ley al pivote sin dividir por su masa. La inversión y las implicaciones entre configuraciones son deterministas. La excepción de (6) se paga en la ley ordinaria, también al integrar en $z$ o sumar en $h$ tras aumentar el grado. No se afirma una probabilidad de fallo uniforme condicionada a cada pivote o a cada exterior.

## 1. Información retenida y ley del pivote

Los tiempos de cada lado son los del proceso superpuesto en ese lado, en orden y sin etiquetas. En el futuro se invierte el tiempo y se sustituye cada etiqueta física $i$ por $M-i+1$. La primera parte del nivel $q$ de ese patrón es $C_{M-q+1}$. La biyección y la restricción a subalfabetos de [69, §2](69_bordes_colas_superiores.md) se aplican a las dos palabras finitas. Dados los tiempos, todas las palabras de cada lado tienen el mismo peso. Los dos registros fijan las formas terminales y son compatibles con cualquier inserción de esas formas. Cada par de patrones admisibles determina exactamente un par de palabras.

Después de insertar la marca en $h$ justo en $z$ los pasados son $\widehat A_i=A_i$ para $i<h$ y $\widehat A_i=\max(A_i,A_h+1)$ para $i\ge h$. Por la elección del menor índice en [05, §§1–2](05_conteo_interior.md), además de $A_h>A_{h-1}$, se requiere
$$
 A_i+C_i\le A_h+C_h\quad(i<h),\qquad
 A_i+C_i\le A_h+C_h+1\quad(i>h).
$$
En la derecha basta la segunda desigualdad porque $C_i\le C_h$. Las condiciones de la izquierda ya están fijadas. En la parte variable queda $U_j\le V_j+1$ y el extremo satisface $X\le Y'+1$. En particular $A_h+C_h\ge L-1$ en la raíz anterior a la inserción.

Al variar una primera parte del nivel $q$, además de la monotonía en el nivel se necesita que domine la segunda parte del nivel $q+1$. Ésta ya domina a la segunda del propio nivel. Para $q=h+j$ se obtiene la pared $\alpha_j$. Para $q=M-h-j+1$ en el futuro se obtiene la pared $\beta_j$ con la desigualdad invertida al restar de $C_h$. Los demás entrelazamientos están fijados. Así la ley es uniforme sobre todos los pares enteros de (1) para casi todo dato exterior de la medida restringida al pivote. No se conservan las multiplicidades originales por etiqueta. Al crecer $n$ sólo se omiten nuevas primeras partes y quedan los mismos tiempos y registros, por lo que $\mathcal F_n$ decrece.

## 2. Expulsiones e inversión

Los aumentos temporales de la primera longitud del alfabeto completo son los índices de creación de casillas de la primera fila del registro. Los demás índices son exactamente los instantes en que se expulsa una letra de esa fila. Las filas inferiores del patrón de inserción reconstruyen las filas inferiores del tableau, pues sus longitudes en cada nivel especifican las multiplicidades por letra. Son la inserción de la palabra de expulsiones. Las filas inferiores del registro, renumeradas, son su registro. La inversión RSK identifica las expulsiones con sus etiquetas y tiempos. También se ve que son las de [04, §3](04_costos_y_omision.md). Si $Y_i$ es el contador físico en el orden usado, las copias de $i$ aún presentes en la primera fila son $A_i-A_{i-1}$. Por tanto
$$
 R_i=Y_i-(A_i-A_{i-1})=A_{i-1}-K_i .
$$

En el futuro, al descender desde el nivel reflejado $M$ se recupera primero el reloj de la fila física $1$. Para recuperar el de $i<h$, se dispone del perfil correspondiente a $C_i$ y del terminal $C_{i+1}$, que permite fijar el último $K$ restando la cuenta de expulsiones de ese nivel. Hasta $i=h-1$ inclusive basta llegar al terminal fijo $C_h$. Esto conserva esos relojes en todo el futuro. En el pasado, si se conoce $A_l(\cdot)$, los terminales por debajo de $l$ y los $R_i$ recuperan todos los relojes hasta $l$ por [124, (1)](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md). De aquí que una discrepancia en los relojes hasta $l$ implique una discrepancia en el perfil pasado $A_l$.

Escribo $\Delta R_j(t,u)=R_j(u)-R_j(t)$. La inversión de un nivel es
$$
 A_i(t)=\min\left\{A_i(z)-\Delta R_{i+1}(t,z),\quad
         \min_{t\le u\le z}\{A_{i+1}(u)-\Delta R_{i+1}(t,u)\}\right\}.
$$
Iterando desde $l$, si se elige el terminal de nivel $i$ se descuentan las filas $l+1,\ldots,i$ hasta el corte de llegada a $i$ y todavía la $i+1$ hasta $z$. Maximizar lo descontado sobre cortes ordenados da $L^R_{l+1:i+1}(t,z)$. Si se llega hasta $A_M(u)$, se descuentan las filas $l+1,\ldots,M$ hasta $u$. Así se obtiene (2), con el mismo lado en los extremos compartidos. Por ejemplo, en la palabra $(2,2,1)$ con $M=2,l=1$, tras la primera letra $A_1=0$. El término terminal correcto resta la expulsión de $2$ y vale cero, mientras que la opción con $A_2(u)$ tiene mínimo uno. Omitir esa fila del término terminal daría un valor falso.

## 3. De dos realizaciones a una pareja de cadenas

Aunque los terminales variables impiden aplicar directamente [124, (3)], la identidad de la segunda longitud del sistema duplicado de [124, §3] vale en cada realización. En (2) son comunes todas las opciones salvo los terminales $i=h+1,\ldots,h+n-1$. En un corte $t$ donde difieren los mínimos, una opción que minimiza en la realización de menor valor debe ser variable. Su valor cambia a lo sumo $2H_1$ por (3) y la invariancia de $R$. Por tanto en **cada** realización esa opción está a distancia a lo sumo $2H_1$ del mínimo correspondiente. Se deduce
$$
 \max_{v\le z}\{A_l(v)+L^R_{l+1:i+1}(v,z)\}\ge A_i(z)-2H_1 .
$$
Como $A_{i+1}(z)-A_i(z)\le D+2H_1$, la diferencia respecto de la primera longitud en $i+1$ es $\le D+4H_1\le5H_1$. Es (4). El extremo $i=h+n-1$ sólo necesita $U_n$.

En la duplicación los dos aumentos de cada par van en orden decreciente de etiquetas. Una cadena toma a lo sumo uno de ellos. Por Greene la suma óptima de dos cadenas disjuntas es $2A_{i+1}-G_{i+1}$ y cada una pesa al menos $A_{i+1}-5H_1$. Reemplazar las copias de cada una por un prefijo óptimo real hasta su propio cruce conserva la disjunción en $l+1,\ldots,i+1$. El uso de (3) y (5) en la realización ensayada da
$$
 A_{i+1}+C_{i+2}\ge A_h+C_h-D-2H_1\ge L-1-D-2H_1 .
$$
Las dos cadenas pueden usar el mismo sufijo desde $z$ empezando en $i+2$. El déficit de cada una es $\le1+D+7H_1\le10H_1$ para $\ell$ grande. La frontera $i+1$ está a distancia $\le n$ de $h$ y tiene las $r$ filas previas dentro de la disjunción por $l\le h-r$.

Si la identidad de los relojes falla en la parte de la fibra de (3), cada realización de esa parte tiene alguna otra con relojes distintos. Sólo se usa (5) en la que ha de producir las cadenas. No hace falta que la alternativa elegida satisfaga (6).

## 4. Justificación simultánea de (6)

En la raíz ordinaria se concatenan los óptimos de $A_h$ y $C_h$. La misma fila $h$ puede cubrir las dos porciones contiguas del tiempo, sin duplicar ninguna marca. Se pueden completar los cortes en $h-1,h$ a ambos lados de $z$. El déficit es $\le1$. Por [08, (2)](08_geometria_minima.md), las dos fronteras tienen tiempos a distancia $\le K w_M$ de sus tiempos característicos, y $\lambda=O(w_M)$. Se obtiene $|z-h\lambda|\le K w_M$. Para el futuro la referencia de la fila reflejada $M-h+1$ difiere en una unidad de fila de $(T-h\lambda)/\lambda$, lo que también cabe.

Si $a,a+j$ están en el intervalo de §3 de [132] y $j>0$, entonces $a\asymp M$, $1\le j\le n+3$, $z/(a+j)\asymp\ell$ y $|z-a\lambda|\le K w_M$. En efecto $n\lambda\lesssim w_M\ell^{-\rho}$. En un óptimo hasta $a+j$ filas la duración $v$ de las últimas $j$ está acotada por la de las últimas $\max(j,n_0)$ filas. Esta altura es $\gtrsim\Lambda^{12}$ y su duración $\le C n\lambda$ por [08, (2)] aplicado en la propia caja hasta $z$. También el candidato $v=j\lambda$ cabe en $[0,z]$. Por [07, (MC3)](07_tres_brazos.md) en ese corredor, con $\mu=1+1/D$,
$$
 A_a(z-v)-A_a(z)=-\mu v+O(KD\sqrt n).
$$
El desplazamiento está dentro del alcance del módulo porque $v\le K n\lambda=o(w_a)$ y el error del módulo es $\le K(1+\sqrt v)$. Por [113, (10)](113_colas_de_charlier_por_el_semigrupo.md) el libre de las filas añadidas es $\le\mu v+jD+KD\sqrt n$, incluso para $j=1$ y duración nula. En efecto $\sqrt\ell(\Lambda j^{1/3}+\Lambda^2j^{-1/3})\le K D\sqrt n$. Para $v=j\lambda$ la forma es exactamente $\mu v+jD$ y vale la cota inferior con el mismo orden de error. La maximización cancela $\mu v$ y da $jD+O(KD\sqrt n)$.

Se resta en el sentido opuesto para obtener $j=-1$. En el futuro se toma como tiempo $T-z$ y para $j>0$ se calcula el incremento de $M-h-j+1$ a $M-h+1$ filas. Es $C_h-C_{h+j}$, con centro $jD$. Para $j=-1$ el incremento de una fila es $C_{h-1}-C_h$. Esto verifica los signos y el rango requerido. Se usan ventanas de grado mayor que $P+1$ y sólo uniones polinómicas para los anclajes deterministas antes de seleccionar los tiempos. El rango $n\le M^{1/3}$ del argumento de [05] no interviene en esta deducción.

## 5. Exterior y fallos de pared

Los extremos y las paredes de (7) se leen en $\mathcal F_n$. Se puede enumerar el conjunto finito de pares de (1) que satisfacen (3) y comparar los relojes recuperados en todos ellos. La constancia así comprobada es exterior, aunque el cumplimiento de (3) por la muestra concreta pueda depender del interior. Fijo $K_1$ en $H_1=K_1 D\sqrt n$ después de las constantes de (6). En el acierto de (6) la parte comprobada contiene la muestra, valen (3), (5) y la primera condición de (7). Los márgenes y $n=o(M)$ aseguran $h+n+2\le M$.

* Si falla la pared de $\alpha_j$, la brecha del pasado hasta $h+j+1$ es $U_{j+1}-\alpha_j\le D+3H_1$. Se usa $U_{j+1}\le(j+1)D+H_1$ y $jX/n\ge jD-H_1$. Se completa después de la frontera $h+j+1$ con $C_{h+j+2}$.
* Si falla la pared de $\beta_j$, la brecha del futuro desde $h+j-1$ es $\beta_j-V_{j-1}\le D+3H_1$. Se usa $jY'/n\le jD+H_1$ y $V_{j-1}\ge(j-1)D-H_1$. Se completa antes de la frontera $h+j-2$ con $A_{h+j-2}$. Precisamente $j=1$ requiere el término $A_{h-1}$ de (6).

En ambos casos Greene da disjunción en toda la cara de la brecha. La suma de los libres de la cara y del complemento es $\ge L-1-D-2H_1$ por el pivote y (6). Las fronteras están a distancia $\le n$ de $h$, y del lado correcto caben las $r$ filas de [131, §2]. Esto prueba (8) junto con §3, en la raíz **sin** la marca de Mecke. Sólo se utilizó aquí la definición de $\mathcal A_{h,n,r}$. La estimación de su probabilidad en [131] es un paso aparte. La prueba no exige herencia de $\mathcal G_n$ entre radios ni constancia de los relojes fuera de la parte comprobada.

## 6. Control finito auxiliar

En memoria comprobé (2) con inserción directa y libre por subsecuencia creciente débil en las expulsiones, para las $19531$ palabras de hasta seis letras sobre cinco filas, todos los cortes y $1\le l<5$. Coincidieron las $527344$ comparaciones. Para comprobar (1) agrupé por registros, partes inferiores y primeras partes retenidas todas las palabras de siete filas con cinco marcas pasadas y dos futuras, $h=2,n=3,l=1$. De los $265293$ pares de palabras que cumplían la regla de pivote tras inserción resultaron $108263$ fibras. En cada una los pares de recorridos posibles coincidieron con los de (1) y los datos de expulsiones permanecieron fijos. En $320$ fibras cambiaba el reloj pasado de la primera fila, mientras que su reloj futuro permanecía fijo. Estas pruebas de índices y de la biyección son finitas y no se usan como cotas asintóticas.
