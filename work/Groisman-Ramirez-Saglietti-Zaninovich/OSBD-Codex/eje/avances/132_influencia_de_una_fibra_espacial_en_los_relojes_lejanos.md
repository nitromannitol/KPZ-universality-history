# Influencia de una fibra espacial en los relojes lejanos

**13 de diciembre de 2026.** Trabajamos en los pivotes de [05, §§1–3]. Para una media con test en filas anteriores se pueden fijar también los tableaux de registro y los tiempos de los dos lados de la palabra. Si al cambiar las primeras longitudes del pivote se modifica un reloj lejano, la inversión de [04] da una brecha pequeña en un sistema duplicado con una salida próxima al pivote.

## 1. Corte temporal y variables de la fibra

Usamos la raíz de [131, §2], con $T=M\lambda$, $D=\sqrt\lambda$, $p=(1+D)^{-2}$. Fijamos $h$ con márgenes $\ge c_0 M$ y un tiempo $z$ en $(0,T)$, que casi seguramente no es marca. En el pasado de $z$ escribimos $A_i$ para el libre hasta la fila $i$. En el futuro escribimos $C_i$ para el libre desde la fila $i$ invirtiendo filas y tiempo. El libre de toda la raíz es $L=\max_i(A_i+C_i)$ por concatenación en el corte temporal. Se usa el pivote en $h$ de [05, §2]: $A_h>A_{h-1}$ y la inserción de una marca de $h$ en $z$ selecciona la etiqueta $h$ en la canónica inferior justo después de la inserción. En particular
$$
                         A_h+C_h\ge L-1.
$$
La medida $d\nu_{h,z}$ es la ley ordinaria de la raíz restringida al pivote, sin normalizar. Se escribe $U_j=A_{h+j}-A_h$, $V_j=C_h-C_{h+j}$.

Sea $n_0=\lceil\Lambda^{12}\rceil$ como en [05], con $\Lambda$ el logaritmo de la ventana. Para un radio entero $n_0\le n<M-h$, se usa la fibra de [05, §3] ampliando su información exterior $\mathcal O_n$ con lo siguiente.

* Se conservan los tiempos ordenados de las marcas en cada lado y los dos tableaux de registro completos.
* En los patrones de inserción se conservan **todas** las partes salvo las correspondientes a $U_j,V_j$, $1\le j<n$.

Denotamos esta información por $\mathcal F_n$. Disminuye al aumentar $n$. La ley de los recorridos, condicionada en $\mathcal F_n$ para $d\nu_{h,z}$, es uniforme con las mismas restricciones de [05, (5)]. En efecto dado el número de marcas y sus tiempos, todas las palabras de etiquetas son equiprobables. La forma terminal de cada lado se mantiene. En cada uno los tableaux de registro son uniformes dada la forma e independientes de la inserción. El pivote impone solamente las desigualdades de [05, §3] sobre las primeras longitudes. Fijados los datos retenidos no se introduce un peso adicional en
$$
 \begin{gathered}
 U_0=V_0=0,\qquad U_n=X,\quad V_n=Y',\\
 U_j\ge\alpha_j,\qquad V_j\le\beta_j,\qquad U_j\le V_j+1\quad (1\le j<n),
 \end{gathered}                                                     \tag{1}
$$
con los dos caminos no decrecientes, $\alpha_j=\lambda^{+,h+j+1}_2-A_h$, $\beta_j=C_h-\lambda^{-,M-h-j+2}_2$ en la notación de [05]. En el extremo se cumple $X\le Y'+1$.

En particular, en cada lado están fijadas la primera línea temporal completa del alfabeto entero y las listas de las letras expulsadas de esa primera línea con sus tiempos. Para ver lo segundo, las filas a partir de la segunda del tableau de inserción son el tableau de inserción de la palabra expulsada. Están fijadas pues las partes inferiores del patrón determinan sus contenidos letra por letra. El tableau de registro de esa palabra está determinado por las filas inferiores del de registro completo, renumerando en orden. Por la biyección RSK queda fijada la palabra expulsada y los tiempos se leen en los mismos índices. Esto identifica los datos de [04, §3], excepto los terminales intermedios que varían en (1).

En el **futuro** todos los relojes de las filas físicas $1,\ldots,h-1$ son fijos en la fibra. Al invertir [124, (1)] en el orden del alfabeto reflejado se empieza por la primera línea completa y los terminales hasta llegar al de la fila física $h$, que permanece fijo. Para recuperar una fila $i<h$ sólo se necesitan entre los terminales los correspondientes a $i$ y $i+1$ además de los datos ya recuperados desde las filas físicas menores. Ningún terminal variable está en esa parte.

## 2. Desenrollar la inversión del pasado

Escribimos $A_i(t)$, $0\le t\le z$, para el perfil del pasado, $A_i(z)=A_i$, y $R_i$ para las letras expulsadas de valor $i$. Denotamos por $L^R_{l+1:i}(t,u)$ el libre de $R_{l+1},\ldots,R_i$ entre los cortes $t,u$, contando los aumentos posteriores al corte $t$ hasta el corte $u$. Se trabaja en los cortes de la palabra, incluyendo ambos extremos. Para cada $l<M$ se tiene
$$
 \begin{split}
 A_l(t)=\min\bigg\{&
    \min_{l\le i<M}\{A_i(z)-L^R_{l+1:i+1}(t,z)\},\\
   &\min_{t\le u\le z}\{A_M(u)-L^R_{l+1:M}(t,u)\}\bigg\}.
 \end{split}                                                       \tag{2}
$$
En [124, (1)] el término terminal al pasar del nivel $i+1$ al $i$ da $A_i(z)-R_{i+1}(z)+R_{i+1}(t)$. El otro da el mínimo de $A_{i+1}(u)-R_{i+1}(u)+R_{i+1}(t)$ con $u\ge t$. Al iterar, la maximización de las cuentas descontadas a través de los cortes sucesivos es el libre indicado. La opción de parar en el terminal $A_i(z)$ contiene la fila expulsada $i+1$.

Fijemos $l\le h-r$ con $r\ge1$ y $l\ge1$. Dentro de la fibra de §1 tomemos dos realizaciones en las que
$$
       |U_j-jD|+|V_j-jD|\le H_1\qquad(0\le j\le n)                 \tag{3}
$$
con $H_1\ge D$. Si los relojes físicos hasta la fila $l$ difieren, por §1 el cambio está en el pasado. En cada realización estos relojes se recuperan de $A_l(\cdot)$ por las inversiones inferiores con los mismos terminales y los mismos $R$. Por tanto $A_l(\cdot)$ cambia y el mínimo en (2) difiere en algún $t$.

Veamos en la primera realización la consecuencia aun si su mínimo es el mayor. Si es el menor, alguna opción de terminal variable realiza el mínimo en ella. Si es el mayor, tomamos la opción que minimiza en la segunda. Es necesariamente de terminal variable y al volver a la primera su valor aumenta a lo sumo $2H_1$ por (3), por lo que está a esa distancia o menos del mínimo en la primera. En ambos casos existe $i$ con $h+1\le i\le h+n-1$ y un corte $t\le z$ con
$$
                  A_l(t)+L^R_{l+1:i+1}(t,z)\ge A_i(z)-2H_1 .
$$
En el sistema duplicado de [124] con entrada $l$ y salida $i+1$ esto implica
$$
 G_{i+1}(z)
   = A_{i+1}(z)-\max_{t\le z}\{A_l(t)+L^R_{l+1:i+1}(t,z)\}
                     \le D+4H_1                                  \tag{4}
$$
por (3). El mismo razonamiento vale en la otra realización.

Por Greene y la sustitución de las copias como en [120, §3], en el pasado hay dos cadenas de peso $\ge A_{i+1}-5H_1$ disjuntas en marcas de $l+1,\ldots,i+1$. Supongamos además en la realización ensayada que $h+n+2\le M$ y
$$
                  |C_{h+j}-C_h+jD|\le H_1\qquad (0\le j\le n+2).
                                                                    \tag{5}
$$
Entonces $A_{i+1}+C_{i+2}\ge L-1-D-2H_1$. Se añade el mismo sufijo desde $z$ en las filas que comienzan en $i+2$. Quedan dos cadenas de déficit $\le10H_1$, con un mismo corte $z$ tras $i+1$ y disjuntas en las últimas $r$ filas hasta esa frontera. Si $H_1=KD\sqrt n$ se ha obtenido $\mathcal A_{h,n,r}$ de [131, §2].

En particular si en la parte de la fibra que satisface (3) hay dos realizaciones con relojes diferentes hasta $l$, toda realización de esa parte que cumpla (5) da la conclusión. Se la compara con alguna otra de la misma parte en la que los relojes hasta $l$ difieran.

## 3. Regularidad y evento exterior malo

Sean $h$ y $r$ como en [131, §2], $1\le l\le h-r$ y
$$
               n_0\le n\le r^{2/3}\ell^{-\rho}
$$
con $\rho>0$ fijo. En los pivotes podemos exigir salvo fallo arbitrario
$$
   |z-h\lambda|\le K w_M,\qquad
   |A_{h+j}-A_h-jD|+|C_{h+j}-C_h+jD|
                      \le K D\sqrt n\qquad(-1\le j\le n+2).        \tag{6}
$$
Precisemos la uniformidad más allá del rango de [05, (10)]. Una cadena de déficit $\le1$ pasa por la fila $h$ al tiempo $z$ pues $A_h+C_h\ge L-1$. El corredor se sigue de [08, (2)] en los cortes de filas $h-1,h$ que encierran el tiempo. Para la variación de un perfil pasado de $a$ a $a+j$ filas evaluado en $z$, con $a$ y $a+j$ entre $h-1$ y $h+n+2$, $j>0$, la fórmula es
$$
     A_{a+j}-A_a=
       \max_{v}\{ A_a(z-v)-A_a(z)+L_j(z-v,z)\}.
$$
$L_j$ usa las $j$ filas añadidas. El tiempo $z$ está en el corredor de $a\lambda$ de ancho $K w_M$ por $n\le M^{2/3}$. Para un óptimo se tiene $v\le K n\lambda$ aplicando [08, (2)] al tramo final de $\max(j,n_0)$ filas. En ese rango de $v$ se tiene
$$
    A_a(z-v)-A_a(z)=-(1+1/D)v+O(KD\sqrt n)
$$
por [07, (MC3)], subdividiendo en un número polilogarítmico de trozos si hace falta. Por [08, (1)] o [113, (10)] el libre de las $j$ filas está acotado superiormente por $(1+1/D)v+jD+K D\sqrt n$. Para la cota inferior se elige $v=j\lambda$ y se usa el mismo valor central con el error opuesto por la cola inferior simultánea en pendientes comparables. Queda la estimación para el pasado y el futuro se invierte en ambos órdenes. Las cotas son simultáneas en los tiempos ordinarios $z$ con los márgenes indicados. También bastan excepciones de potencia arbitraria para cada tiempo fijo antes de integrar.

Eliminando la regularidad de los datos interiores, definimos un suceso **exterior** $\mathcal G_n$ por las condiciones siguientes, con $H_1=K_1D\sqrt n$, $K_1$ un polilogaritmo suficientemente grande.
$$
 \begin{split}
 |X-nD|+|Y'-nD|&\le H_1,\\
   \alpha_j&\le j X/n-H_1,\qquad
   \beta_j\ge j Y'/n+H_1\qquad(1\le j<n).
 \end{split}                                                       \tag{7}
$$
Agregamos que en la parte de la fibra que satisface (3) con ese $H_1$ los relojes físicos hasta $l$ sean idénticos en todas las realizaciones. Se permite la parte vacía. Es una prueba exterior porque se conocen las dos listas de tiempos y se puede invertir RSK sobre todas las alternativas finitas de (1).

En un pivote que cumple (6), eligiendo $K_1$ dominante, se tiene
$$
             \mathcal G_n^c\quad\Longrightarrow\quad
                        \mathcal A_{h,n,r}                         \tag{8}
$$
en la raíz original con umbral $K D\sqrt n$. En efecto (6) implica (3), (5) y la primera condición de (7). Si falla la condición de identidad de los relojes basta §2. En un fallo de la primera pared, la brecha en las dos primeras longitudes del pasado de $h+j+1$ filas es $\le K D\sqrt n$ por (6). En un fallo de la segunda pared lo mismo ocurre en el futuro desde $h+j-1$. Por Greene se tienen dos cadenas disjuntas en toda esa cara de déficit $\le K D\sqrt n$ respecto de su libre. En el primer caso se completan con un mismo sufijo libre desde $h+j+2$ al tiempo $z$ y en el segundo con un mismo prefijo libre hasta $h+j-2$. La pérdida adicional es $\le K D\sqrt n$ por (6) y el pivote. Se conserva la disjunción en las $r$ filas necesarias de la cara y ambas cadenas pasan por el mismo corte en la frontera elegida. Esto prueba (8) y no necesita herencia de paredes entre radios sucesivos.
