# Revisión de [111] · Ventanas múltiples con un presupuesto global

**13 de diciembre de 2026. Dictamen favorable.** Revisé [111, §§1–3](111_ventanas_multiples_con_un_presupuesto_global.md), prefijo SHA-256 b2c131a821b60e95. No encontré una implicación inválida en (1)–(4). El desplazamiento de (2) mantiene el sentido estricto o débil del umbral. La suma en (4) cubre todas las selecciones de intervalos de filas con los relojes, para las $p$ ventanas temporales deterministas del enunciado. El presupuesto global interviene una sola vez por comparación.

## 1. Puntas, regularidad y corte en la malla

El libre de [89, §1](89_omision_en_una_ventana_competitiva.md) usa tiempo estrictamente creciente y etiquetas débilmente crecientes. Casi seguramente cada tiempo de marca de la caja es distinto de todos los demás. En una lista cada fila tiene un solo intervalo. Aunque coincidan varios cortes, una marca en ese tiempo sólo puede contribuir una vez, incluso en una fila con duración cero. En sentido inverso, se puede cortar entre las marcas consecutivas de distintas etiquetas de una cadena, repitiendo cortes en las filas omitidas. El máximo coincide con $X$.

La regularidad (1) se exige en $A_w$. La prueba de (2) no carga una probabilidad de fallo de (1). Para comprobar la medibilidad basta aproximar los extremos de los intervalos de duración positiva desde el lado correspondiente a su inclusión o exclusión, por un conjunto denso numerable con los extremos de la caja. Hay sólo finitas marcas y las duraciones convergen. Las duraciones cero satisfacen (1) de por sí. Dada la configuración ordenada, basta luego recorrer las subcadenas finitas de peso suficiente y pedir que sus marcas estén contenidas en los intervalos cerrados de la lista. Estas condiciones y las del paso rápido son cerradas en los cortes de un compacto. No hace falta imponer que la lista excluya otras marcas.

Para $n\le2$ falta la fila interior. En otro caso, fijado $w$ admisible, la malla es finita y casi seguramente no contiene marcas. Si $i=j-1$, el último $s\le u_{j-1}$ deja $0\le u_j-s\le2w^2$. La porción estrictamente anterior a $s$ usa etiquetas $\le i$ y la estrictamente posterior a $u_j$ usa etiquetas $\ge i+2$. Al retirar todas las marcas de la lista en $[s,u_j]$ y poner las de $j+1$ allí, una eventual marca de esa fila en $u_j$ se cuenta una sola vez. Los fragmentos retirados tienen duración total $u_j-s$ y hay a lo sumo $n$ de ellos, incluidos los degenerados. Por (1) la pérdida se acota por
$$
 (n+1)\Lambda^{c_1}(1+\sqrt2\,w)\le(\Lambda^e-1)w .
$$
Se usa $w\ge1$, $n\le\lceil\Lambda^{c_0}\rceil$ y $\ell$ suficientemente grande según $c_0,c_1$. Al sumar el déficit inicial $w$ se obtiene (3), pues el nuevo tramo desde $s$ sólo requiere filas $\ge i+2$. Con los redondeos del texto,
$$
 B\le D\Lambda^{-9e}+1\le\lfloor D\Lambda^{-2e}\rfloor=J,\qquad J\ge1.
$$
Para cada lado de duración $t_0\in[\ell,2\ell]$, la desviación superior de su libre se acota por $n\Lambda^{c_1}(1+\sqrt{2\ell})\le\Lambda^eD$.

En un corte determinista $s$ las cadenas de $X_a,Y_a$ concatenan. Toda cadena completa admite una etiqueta intermedia entre la última del prefijo y la primera del sufijo, también cuando alguno es vacío. Así $X=\max_a S_a$. Se toma la unión sobre tiempos deterministas e índices de los sucesos expresados en las longitudes, conservando (3), las dos cotas superiores y el umbral. Ser el corte escogido y la regularidad dejan de imponerse antes de usar las leyes independientes de los dos lados.

## 2. Configuraciones RSK y recuperación de todas las elecciones

Verifiqué la identidad exacta de [69, §2, (4)](69_bordes_colas_superiores.md) que se usa aquí. La inserción por filas sustituye la primera letra estrictamente mayor. La primera longitud da la subsecuencia débilmente creciente y restringir a letras $\le a$ equivale a insertar la subpalabra correspondiente. En el lado derecho se invierten simultáneamente el tiempo y el orden de las letras, por lo que $Y_a$ corresponde al nivel $n+1-a$. El corte fijo da dos palabras independientes.

En cada lado una palabra concreta de $N$ letras tiene masa $e^{-nt_0}t_0^N/N!$. La configuración completa de formas entrelazadas determina el tableau de inserción. Para la forma final $\lambda$ con $N=|\lambda|$ y $z_r=\lambda_r+n-r$, el número de registros estándar es $N!\Delta(z)/\prod_r z_r!$, con $\Delta(z)=\prod_{r<d}(z_r-z_d)$. Tras sumar esos registros queda **un solo** Vandermonde. La identidad es válida para todo $n$ finito. Las restricciones de tamaño de [69, (3)] no entran en este cálculo.

Comprobé el cambio de [111, §2] con la recuperación de [91, §3, (5)](91_dos_tableaux_y_el_indice_del_salto.md). Denoto por $\alpha,\beta,\gamma$ los tres incrementos enteros en $[0,J]$ y por $\theta$ el de $[5J,6J]$. Con $f=\gamma+\theta$, los aumentos respectivos de $X_a,Y_a$ son
$$
 (0,f)\quad(a\le i),\qquad
 (\alpha,\gamma)\quad(a=i+1),\qquad
 (\alpha+\beta,0)\quad(a\ge i+2).
$$
En el orden de niveles de cada tableau la primera longitud recibe un aumento no negativo y no decreciente. Esto preserva las dos desigualdades $\lambda_1^{(r+1)}\ge\lambda_1^{(r)}\ge\lambda_2^{(r+1)}$ y deja intactos los demás entrelazamientos. También vale si $i=1$ o $i+2=n$.

Por (3) y monotonía $S_i\ge X-B$. Todos los incrementos de las sumas son $\le f$, y a la derecha de $i$ son $\le2J\le f-3J$. Por tanto
$$
 X+f-B\le S'_i\le X'\le X+f,\qquad
 S'_i-S'_a\ge 3J-B>B\quad(a>i).
$$
En particular $S'_i\ge X'-B$ aun si hay empate a distancia $B$ por la izquierda. Ningún índice mayor puede estar a distancia $\le B$ del nuevo máximo, incluso si $B=J$. El último índice admisible recupera $i$. Asimismo $X'\ge X+J$, lo que lleva $X\ge b$ a $X'\ge b+J$ y $X>b$ a $X'>b+J$, sin quitar átomos. Para $b=-\infty$ ambas pruebas son vacuas en el umbral.

Al combinar (3) con $S_{i+2},S_i\le X$ se obtiene
$$
 X_i\le X_{i+1}\le X_{i+2}\le X_i+B,\qquad
 Y_{i+2}\le Y_{i+1}\le Y_i\le Y_{i+2}+B.
$$
Los dos extremos inferiores se leen intactos. Elegidas las cuatro longitudes restantes, las diferencias con la imagen en esos cuatro niveles determinan los incrementos acumulados, luego los individuales y ambas prolongaciones. La fibra de tamaño $\le(1+B)^4$ incluye el índice, la configuración y las elecciones. Si varios índices sirven para la misma configuración inicial se puede contar cada pareja configuración e índice. El tiempo $s$ queda fijo en esta cuenta.

## 3. Uniformidad del cociente y suma sobre tiempos

El incremento final $q$ de un lado es $\le7J$ y la primera coordenada con escalera de la imagen satisface
$$
 z'_1\le t_0+\Lambda^e D+n-1+7J\le t_0+2\Lambda^eD .
$$
El Vandermonde es no decreciente al aumentar $z_1$. El cociente de masas inicial sobre final resulta a lo sumo
$$
 t_0^{-q}\frac{z'_1!}{z_1!}
 \le (z'_1/t_0)^q
 \le \exp(14\Lambda^{-e}),
$$
usando $t_0\ge\ell$ y $D^2=\ell$. La constante del producto de los dos lados es numérica. Cada original con índice aporta exactamente $(1+J)^4$ elecciones. Sumadas las masas por imágenes con la multiplicidad indicada, éstas se pueden mayorar usando sólo el nuevo umbral en la ley original de los dos tableaux. En particular no se requiere regularidad en la imagen y no hay error aditivo que dependa de la cola elegida.

Hay a lo sumo $2\ell/w^2$ tiempos. Por $1+B\le3\Lambda^e w$ y $1+J\ge D\Lambda^{-2e}$ el factor tras la unión es a lo sumo
$$
 C\frac{\ell}{w^2}\left(\frac{\Lambda^{3e}w}{D}\right)^4
 = C\Lambda^{12e}\frac{w^2}{\ell}\le\delta_w .
$$
Esto confirma (2) uniformemente en $b,n,w$ en el rango enunciado.

## 4. Tuplas elegidas y presupuesto común

Las ventanas temporales se fijan de antemano. Si se tocan, no hay marcas en las divisiones casi seguramente. La igualdad $\max I_j=\min I_{j+1}$ es admisible aun con tramo exterior vacío por el orden débil de etiquetas. La concatenación da $Y_{\mathbf I}\le L$. Una trayectoria con las restricciones indicadas en cada tramo y peso $\ge L-b_*$ garantiza la cota inferior de $Y_{\mathbf I}$. Los sucesos $A_{j,I_j}$ de (4) siguen siendo hipótesis locales separadas, con tolerancia $w$ y regularidad de sus respectivas cajas.

Para cada longitud $k$ hay a lo sumo $k$ residuos del inicio. En una clase dos inicios distintos distan al menos $k$, de modo que las ofertas son disjuntas incluso en las filas extremas. Hay a lo sumo $M(M+1)/2\le M^2$ clases. Fijada una clase por ventana, sea $\mathscr T$ la familia determinista de tuplas compatibles resultante. Para una tupla fija $\mathbf I$ se reemplaza primero $Y_{\mathbf I}\ge L-b_*$ por todas las comparaciones con $\mathbf I'\in\mathscr T$, válidas porque $Y_{\mathbf I'}\le L$. Esto permite eliminar $L$ antes del condicionamiento.

El exterior de los $p$ rectángulos de $\mathbf I$ se lee como las restricciones de las medidas puntuales a su complemento. Los interiores tienen sus leyes originales independientes, aunque dos ventanas disjuntas en tiempo usen la misma fila. No se condiciona en que $\mathbf I$ haya sido elegida ni en que haya competido con éxito. Los $Z$ sólo usan el exterior. Para $D'= \{j:I'_j\ne I_j\}$ también los $X_{j,I'_j}$ con $j\in D'$ están fijados por la disjunción dentro de la clase. Las otras coordenadas se cancelan exactamente. Con $x_j=X_{j,I_j}$ queda
$$
 \sum_{j\in D'}x_j+
 \left(Z_{\mathbf I}-Z_{\mathbf I'}-\sum_{j\in D'}X_{j,I'_j}\right)
 \ge-b_* .
$$
Al congelar las demás cajas, el conjunto permitido para una coordenada es vacío, toda la recta o una semirrecta superior cerrada. Los otros eventos locales quedan fijados. Por (2) se retira el evento local de esa coordenada al precio $\delta_w$ evaluando las comparaciones en $x_j-J$. Estas mismas secciones persisten en los pasos siguientes. La evaluación es algebraica y admite $x_j-J<0$. Tras los $p$ pasos, cada comparación acumula exactamente $J|D'|$ en el lado derecho. Al integrar el exterior queda el factor $\delta_w^p$ por la probabilidad del evento
$$
 E_{\mathbf I}=
 \{Y_{\mathbf I}-Y_{\mathbf I'}\ge Jd(\mathbf I,\mathbf I')-b_*
                    \text{ para toda }\mathbf I'\in\mathscr T\}.
$$

**Punto decisivo de la suma.** Los exteriores usados al condicionar dependen de la tupla fija. Tras integrarlos todos los $E_{\mathbf I}$ son sucesos en la misma ley original de relojes, de modo que $\sum_{\mathbf I\in\mathscr T}\Pr(E_{\mathbf I})$ es la esperanza del número de tuplas supervivientes en una sola realización. Dos de ellas satisfacen ambas comparaciones cruzadas. Sumarlas da $0\ge 2Jd-2b_*$. Por ello la distancia entera es a lo sumo $q=\min(p,\lfloor b_*/J\rfloor)$, con igualdad admisible cuando $b_*=Jd$. Si hay alguna superviviente, tomando cualquiera como referencia el número total queda acotado por $\sum_{l=0}^q\binom pl m^{2l}$, ya que cada posición tiene a lo sumo $m^2$ ofertas. Para $b_*<J$ hay a lo sumo una, incluso en presencia de empates en los puntajes originales.

La unión sobre a lo sumo $(M^2)^p$ elecciones de clases da (4). El recuento justifica la selección de las filas con toda la configuración. El enunciado conserva ubicaciones temporales deterministas, así como $w$ y $b_*$ prefijados. Una selección adicional de ubicaciones temporales entre varias listas queda fuera de esta cuenta.
