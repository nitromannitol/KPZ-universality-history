# Prolongar el empalme y comparar áreas a tasa de potencia

**15 de diciembre de 2026. Objetivo B.** Combinamos [352] y [353] con las pruebas de [319]–[323]. Un empalme observado a una profundidad fija se prolonga revelando los relojes de a un nivel. En cada continuación se conservan las restricciones de las dos franjas que quedaron visibles.

## 1. Resultado y preparación

A precio común $r=r(c)$, $M=c^{-1/2}$, sean $n\le n'\le2n$. En las leyes con punto $\nu_n,\nu_{n'}$ de [306] sea $Y_n=(I_{0n},B_{0n})$ el par en el punto antes de imponer las inserciones virtuales, calculado sobre el fondo con las pruebas de [254, §1]. Escribimos $G_j$ para los datos de [322, §1] a las escalas de [318]. Tomemos
$$
       N=\log_2 n,\qquad j_0=\lfloor2N/5\rfloor,\quad
       j_b=\lfloor N/3\rfloor,\qquad j_1=\lceil(N+1)/4\rceil .
$$
Los índices se usan en común para los dos tamaños. Sea $\pi_{n,r}$ la ley marcada de $Y_n$ y $K_{j,n}$ su ley condicional dado $G_j$. Para los datos de partida independientes existe $e>0$ tal que
$$
 \boxed{\displaystyle
   \mathbb E d_{\rm TV}(K_{j_0,n},K_{j_0,n'})
              +|\mathfrak m_n-\mathfrak m_{n'}|
                      \le C n^{-e} .}                              \tag{1}
$$
La distancia de variación es el supremo sobre eventos. El radio $W$ del recinto es el de [321] para una tolerancia fija $\eta<1/1000$. La cota es uniforme en $M,n$ suficientemente grandes sin otra relación y en $n'$ determinista en ese rango.

Usamos `../avances/auditoria_kpz/alternativas/continuar.md`, 607b10837aba39d6 §§3–5, y su lectura `lecturas/continuar.md`, 91194eb30717138f §§1–5, consultadas el 15 de diciembre en modo de sólo lectura. Se adaptan la prueba en subintervalos, el núcleo de un nivel y el argumento del costo de los fallos. Aquí las unidades de la madre son las de [318], con $S=2^j$ en época reducida, $B=B_S$ en altura reducida y $R=B^2$ en filas. No se presupone [325]. El insumo de paisaje usado en [321] es el de escala adaptada.

Un dato de una madre $C$ es **admisible** si cumple el requisito exterior de [321, §1] y $w_C\le2C_*$ en [352, (6)]. Salvo probabilidad $\le C n^{-e_0}$, una lista completa tiene a lo sumo $2\eta N$ índices no admisibles por [353, §3] y [352, (6)], con $e_0>0$. La masa de un dato admisible es $\le t_*=2C_dC_*$ con la notación de [352, §4]. En cada pareja admisible el acoplamiento de [321] tiene éxito ordinario con probabilidad $\ge p_*>0$. Por [323, (4)] esto da en ambas madres $m_C\ge p_*/2$. Todas las afirmaciones condicionales se usan en versiones fuera de nulos para los datos, con la justificación de §4.

## 2. Una descendiente bajo la ley de la madre

Escribamos $q_l=2^{-l}$ y tomemos una descendiente $D$ a profundidad $l$, con $l\ge K$ suficientemente grande fijo y $j-l\ge j_1$. El recinto $U_D$ tiene losa temporal $L_D$ de longitud $4q_l$ en unidades de la madre. Sea $\mathcal H_l(D)$ la conjunción de estos requisitos en **todo subintervalo** de $L_D$ para el fondo antes de las inserciones.

* Cada camino en radio $|x|\le2$ tiene premio $U$ y oscilación $D'$ que cumplen $U+k_2 q_l^{-\theta}D'\le q_l^{\theta/3}$.
* Hacia cada salida en $|x|\le1$ existe un camino contenido en $|x|\le2$ con $U\ge-q_l^{\theta/3}$ y $D'\le q_l^\theta$.

Usamos $k_2>0$ suficientemente pequeño, el mismo en [319, (1)]. Se consideran ambas caras. Se leen en estos radios las filas y épocas en la losa. En recinto finito se pueden enumerar los cobros y el orden de los dos extremos temporales respecto de ellos. Una vez fijados los órdenes y lados, las restricciones son combinaciones finitas de desigualdades afines en las épocas de los extremos, con cada brazo de una oscilación probado en sus puntas y saltos. La eliminación de las variables reales en estas desigualdades da la medibilidad también para los tests universales.

Para la celda del punto $D_l$ bajo $\nu_n$ y casi todo dato de la madre que satisface $w_C\le 2C_*$ y $m_C\ge b_0>0$, se tiene
$$
      \nu_n(\mathcal H_l(D_l)^c\mid G_j)
                             \le C_{b_0}e^{-d_1 l}.               \tag{2}
$$
Lo mismo vale para la otra distancia. Precisemos por qué (2) es condicional en la madre. En la ley ordinaria reforzamos el techo a radio tres, el enlace a salidas de radio $3/2$ con contención en dos, y dividimos por diez las tres tolerancias positivas. La prueba de [319, §2] para todo subintervalo como en [322, §3] cuesta a lo sumo $C_h q_l^h$ en fallo por descendiente para cada $h$ fijo. En efecto con el control de [313] a lo sumo $q_l^{-\theta/4}$ la tolerancia de premio es $O(q_l^{\theta/2})$, el descuento por oscilación al menos $k_2 q_l^{-\theta}$ y la oscilación del enlace $O(q_l^{3\theta/2})$. Usamos $(4q_l S+1)/S\le5q_l$ y $q_l S$ suficientemente grande. Para la unión $A_l$ de fallos reforzados de todas las descendientes de esa profundidad de una madre fija, [318, (1)] da
$$
                \Pr(A_l)\le C_h q_l^{h-1-2\Theta}.
$$
La unión es independiente de $\mathcal O_C$, pues sólo necesita el recinto materno.

En la masa interior de $C$, la parte $m_i+k_i>l$ de [306] cuesta a lo sumo $C e^{-d l/2}w_C$ por definición del peso en [352]. En el resto usamos el cambio por niveles de [306, §2]. El soporte de la contracción y de las dos inserciones queda en $U_C$ y en la losa de $D_l$, porque los desplazamientos en filas son $O(l+1)$, la duración física es uno y las dimensiones reducidas tienen márgenes de potencia en $n$. Si en la llegada se cumple el refuerzo para la descendiente, en la partida valen las dos pruebas.

En detalle, para el techo se realiza el mismo camino adelantando los cobros contraídos y respetando su orden por [322, §4], con extensión a lo sumo de una unidad física del extremo inicial, recortada en el borde de la losa. Los extras respecto del techo reforzado son
$$
              \frac{j_p}{M B}+\frac{2 k_2 q_l^{-\theta}}{M^2 R}
                       \le C q_l^\theta
$$
por [307, (1)], donde $j_p=v(r)$. El radio aumentado alcanza para los desplazamientos de los saltos. Para el enlace de un subintervalo se mantiene la fila a través de la intersección con la unidad física modificada y se usan los enlaces reforzados en los dos complementos no vacíos, empezando por el posterior. Si no hay tal intersección basta un enlace. Se cargan las fronteras de esa unidad hacia la parte modificada, como en [322]. La segunda salida queda en radio $1+q_l^\theta/10+1/(M^2 R)<3/2$, la pérdida se acota por $q_l^{\theta/3}/5+j_p/(MB)$ y la oscilación por $q_l^\theta/5+1/(M^2R)$. Por tanto un fallo marcado implica $A_l$ tras las operaciones.

Multiplicando por cualquier indicador $E$ de $\mathcal O_C$ y usando el conteo de [306, §2] en la parte no descartada, sin cobrar dos veces su cola, se obtiene
$$
 \begin{split}
   &\mathbb E\left[\mathbf1_E m_C
       \nu_n(\mathcal H_l(D_l)^c\mid G_j=(C,\mathcal O_C))\right]\\
   &\hspace{5mm}\le C l^3\Pr(E)\Pr(A_l)
                    +C e^{-d l/2}\mathbb E[\mathbf1_E w_C] .
 \end{split}
$$
La expectativa exterior es ordinaria. En efecto en el conteo queda un mismo suceso de llegada $E\cap A_l$ para todos los puntos de la madre y se usa tiempo físico, que da $M^2dt$ en la celda. La arbitrariedad de $E$ da la desigualdad entre integrandos exteriores. Con $h>1+2\Theta$ fijo se concluye (2). La afirmación no presupone que la ley observada al llegar a la descendiente sea la de una muestra ordinaria.

## 3. Mantener las regiones ya vistas

A un índice $j\ge j_b$ con dos madres admisibles se intenta el paso de profundidad fija $K$, con $j-K\ge j_1$ para $n$ grande. Se aplica [323, §2] con esa profundidad, reteniendo en la parte de éxito también las realizaciones ordinarias testigos de [321]. Al promediar el indicador del paso se tienen las transiciones marginales verdaderas de [322, (2)]. La probabilidad de éxito inicial es al menos
$$
              p=\min\{1/2,p_* /(2t_*)\}>0 .
$$
Los dos datos de llegada en ese éxito corresponden a la misma hija $D_K$ por traslación, que contenía la separación de los testigos. No se retiene como dato del núcleo marginal el interior sorteado por los testigos.

Para una pareja que se sigue desde el éxito inicial hasta profundidad $l\ge K$ se conserva lo siguiente.

1. Las descendientes $D_K,\ldots,D_l$ coinciden por traslación. Cada versión conserva su exterior de la realización testigo fuera de $U_{D_K}$. En el radio $W$ de la madre dentro de $L_{D_K}$ los relojes fuera de $U_{D_l}$ coinciden por traslación.
2. Para $K\le t<l$ se cumplen en cada una de las dos franjas de $L_{D_t}\setminus L_{D_{t+1}}$ las condiciones de $\mathcal H_t$ restringidas a los subintervalos de esa franja. Esta información es exterior a $U_{D_l}$.

Inicialmente la primera condición sigue de [319, §1] y [321, §1] y la segunda es vacía. En efecto $L_{D_K}$ es interior a la losa media y $U_{D_K}$ está en radio $1/2$ de la madre para $K$ grande. Los bordes temporales deterministas no portan marcas casi seguramente en la familia numerable de celdas.

Consideremos ahora un relleno común de $U_{D_l}$ que satisface $\mathcal H_l(D_l)$. Las pruebas de [319, (1)–(2)] se cumplen para la **primera hija** $D_K$. Para el techo cortamos cualquier tramo de $L_{D_K}$ en las franjas anteriores y la losa central. Los premios se suman, la suma de oscilaciones domina la oscilación total y cada descuento es al menos $k_2q_K^{-\theta}$. Para el enlace partimos desde la salida en radio $1/2$ y atravesamos las mismas franjas hacia atrás. Basta tomar $K$ grande para que
$$
       2\sum_{t\ge K}q_t^{\theta/3}\le q_K^{\theta/4},
       \qquad
       2\sum_{t\ge K}q_t^\theta\le q_K^{\theta/2}<1/2.
$$
Así las salidas sucesivas quedan en radio uno y los enlaces dentro de radio dos. Las dos versiones completadas proceden de los testigos de éxito inicial por un solo reemplazo común de $U_{D_K}$. De aquí, por [321, (1)], en todos los puntos de prueba de $D_l$ salvo épocas nulas coinciden el área $I$ y el valor de $B_{0n}$ con el de $B_{0n'}$ respectivo. No se pide que una separación posterior pase por $D_l$.

Sean $m'_i$ las dos masas actuales, $i=1,2$, y
$$
          r_i(l)=\nu^{(i)}(\mathcal H_l(D_l)^c\mid G_{j-l}^{(i)}).
$$
Para cada experimento la madre inicial se conoce por restricción, dado su índice $j$. En el espacio común de rellenos y puntos, con la medida de Poisson ordinaria por el conteo de filas y $M^2dt$, la medida de densidad $I\mathbf1_{\mathcal H_l}$ es la misma en ambas versiones y lleva las mismas etiquetas $Y$. En efecto las pruebas pueden leer fuera del recinto actual pero sólo en la parte común de radio $W$ a esas fechas. El dominio trasladado se encuentra antes del presente en ambos experimentos. La masa es $m'_i(1-r_i(l))$ para los dos $i$.

Si $j-l>j_1$ dividimos esa medida por $\max_i m'_i$ y proyectamos en los dos datos del nivel siguiente inducidos por el mismo relleno con punto. Se obtiene una submedida con marginales dominadas por las transiciones verdaderas de un nivel y masa $1-\max_i r_i(l)$. La completamos, si es necesario, con el producto de los restos normalizado por su masa común. Si se elige la primera parte se continúa, olvidando el interior oculto de la nueva descendiente. Las franjas recién expuestas satisfacen la segunda condición porque $\mathcal H_l$ incluía todos los subintervalos. En caso de usar el resto, el intento termina con fallo al nivel alcanzado. Los núcleos son medibles por [322, §1] y la descripción de las pruebas en §2. Al llegar en pareja a $j_1$ se tiene éxito definitivo. En ese caso la misma submedida, ahora proyectada sobre las etiquetas, da
$$
                d_{\rm TV}(K_{j_1,n},K_{j_1,n'})
                           \le r_1(j-j_1)+r_2(j-j_1).             \tag{3}
$$

## 4. Duración de intentos fallidos y conclusión

Partimos en $j_0$ de datos independientes. Con índice al menos $j_b$ se intenta si los dos son admisibles y en otro caso se baja una unidad con transiciones independientes. Un inicio fallido consume $K$ niveles. Después de cada fallo se vuelve a la regla en el índice alcanzado. Un intento en curso se continúa incluso por debajo de $j_b$ y se completa siempre la exploración hasta $j_1$, usando los núcleos verdaderos si no quedan intentos.

Como en [323, §3], en cada paso dada toda la historia conjunta previa se conoce la longitud de la transición y cada marginal nueva promediada en su indicador tiene el núcleo verdadero a esa distancia. Se aplica la torre a las esperanzas condicionales de cualquier función acotada del dato de $j_1$, que son así martingalas observadas en los pasos. La inducción de [323] para los nulos se mantiene con las dos longitudes $1,K$, y se llega en un número acotado de pasos. Luego cada marginal completada tiene su ley marcada y su lista reconstruida por restricción también. Esto vale además desde cualquier inicio dada su historia previa, partiendo de cada ley condicional de la madre. En particular se usa la torre **antes** de condicionar en el indicador de éxito del paso.

Dada esa historia al comienzo de un intento, la probabilidad de ruptura de $l$ a $l+1$ es a lo sumo la esperanza de $\sum_i r_i(l)$ en las listas completadas. En efecto si se llega en pareja al nivel respectivo el costo condicional es el máximo de esos dos valores, y al acotar por la suma se puede soltar la restricción de llegada. Por la torre y (2) con $b_0=p_*/2$, la cota es $C e^{-d_1 l}$. La misma cuenta en $l=j-j_1$ da el costo medio de (3) multiplicado por el indicador de éxito definitivo.

Para el número $D$ de niveles gastados en un intento y $\alpha>0$,
$$
    \mathbb E[\mathbf1_{\{\text{fallo}\}}e^{\alpha D}
                    \mid \text{historia al inicio}]
         \le (1-p)e^{\alpha K}
                   + C\sum_{l\ge K} e^{-d_1l}e^{\alpha(l+1)} .
$$
Las constantes $p,C,d_1$ son independientes de $K$ grande. Primero lo tomamos suficientemente grande para que con $\alpha=0$ la suma con su factor cueste a lo sumo $p/4$. Después elegimos $\alpha>0$ suficientemente pequeño para que el lado derecho sea $\le1-p/2$. Se eleva el umbral de $n$ al final.

Por la torre, el producto de los factores de fallo ponderado en los intentos tiene media $\le1$, con factor uno en las decisiones sin inicio y tras terminar. Si no hubo éxito definitivo y se cumplen ambas frecuencias de §1, las longitudes de los intentos fallidos suman al menos $j_0-j_b-4\eta N\ge c_0 N$, con $c_0>0$. Se concluye que la probabilidad de no tener éxito es $\le C n^{-e_0}+e^{-\alpha c_0N}$. En los éxitos, la esperanza del costo de (3) con sus indicadores se acota por
$$
                   \sum_{j=j_b}^{j_0} C e^{-d_1(j-j_1)}
                               \le C' n^{-e_1}
$$
para $e_1>0$. En el resto se paga uno. Para cada par inicial las leyes condicionales de sus etiquetas son las medias de sus respectivas leyes a la llegada a $j_1$ por la propiedad de las listas. Por convexidad de la variación total en la pareja resulta la cota sobre los núcleos de (1). Las etiquetas viven en un conjunto numerable por [254, §1].

Promediando se tiene la misma cota para $d_{\rm TV}(\pi_{n,r},\pi_{n',r})$. El test $Z_*=B_{0n}/(2I_{0n})\in[0,1]$ tiene esperanza $j_p/(2\mathfrak m_n)$ por [306, (1)]. Usar $j_p\ge1$ y las masas acotadas prueba (1). Con $n'=n$ y Jensen en los datos independientes resulta también
$$
      \mathbb E_{\nu_n}d_{\rm TV}(K_{j_0,n},\pi_{n,r})
                    \le C n^{-e}.                                 \tag{4}
$$
Comparando las distancias $n,2n,\ldots$ con el último factor en $[1,2]$ y sumando la serie geométrica, tanto $\mathfrak m_n$ como $\pi_{n,r}$ tienen límites con error $C' n^{-e}$, en variación total para la segunda por completitud de $\ell^1$. Se mantienen las mismas unidades en cada comparación de separaciones a un precio dado. $\square$
