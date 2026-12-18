# Restricción a una franja de ancho transversal con momentos

**15 de diciembre de 2026. Objetivo B y preparación del cálculo de A.** Una franja de un número grande de anchos transversales contiene con alta probabilidad las trayectorias relevantes. Para aproximar medias hay que controlar también los premios en el complemento, aun si el ancho permanece fijo en esas unidades. Damos ese control simultáneamente en un compacto y con constantes uniformes al tender la dirección a cero.

## 1. Formulación

Sean $m,\ell\to\infty$ sin otra condición, $M=\sqrt\ell$, $s_m=M m^{1/3}$. Medimos el tiempo en unidades de $\ell$ y las filas en enteros. Dados $D\ge1$, $0<\delta<1$, consideramos
$$
 \mathcal Q_m=\{(i,a;j,b):\,0\le a<b\le m,\ b-a\ge\delta m,\
                   |i-a|,|j-b|\le Dm^{2/3}\}.
$$
Para $m$ grande es $i<j$. En tiempos físicos $\ell a,\ell b$ sea $H$ cualquiera de los premios crudos de [326, §1], con perfil entre semilla y plano en $[i,j]$, o visitas en $(i,j]$. La trayectoria de visitas se espera en $i$ hasta la primera marca elegida en $i+1$, sin cobrar en $i$, y se espera en $j$ después de la última. Los puntajes de perfil incluyen su valor inicial. Centremos con
$$
           C_{ij}(a,b)=\ell b_\ell(b-a)+c_\ell(j-i),
              \qquad c_\ell=g(\ell)-\ell b_\ell .
$$
Sea $H^{\mathcal F}$ el premio restringiendo a las trayectorias cuyas filas $k$ a todo tiempo reducido $v$ de su intervalo, incluidos los dos lados de un salto, pertenecen a una región determinista $\mathcal F$ que contiene
$$
            |k-v|\le (D+u)m^{2/3},\qquad 0\le v\le m,\quad u\ge1.
                                                                    \tag{1}
$$
Admitimos por ejemplo la franja de (1) y las ampliaciones escalonadas que usaremos para muestrear. En discontinuidades de la región se piden ambos lados, siempre conservando la franja. Puede tomarse probabilidad y norma exterior. El superíndice $+$ aplica piso cero al premio, antes de centrar. Para perfiles la restricción es al camino desde la fila efectivamente elegida para empezar. Se maximiza sobre todos los caminos de flechas permitidas en la región. Sus elecciones intermedias de predecesor pueden diferir de las óptimas para el problema irrestricto.

**Proposición.** Fijados $r,N\ge1$ y $E\ge0$, con constantes y umbrales que pueden depender de ellos, de $D$ y de $\delta$, se cumple
$$
 \begin{aligned}
  \left\|\sup_{\mathcal Q_m,H}
           \frac{|(H^{\mathcal F})^+-C_{ij}(a,b)|}{s_m}\right\|_r
       &\le C_r,\\
  \left\|\sup_{\mathcal Q_m,H}
           \frac{|(H^{\mathcal F})^+-H^+|}{s_m}\right\|_r
       &\le C_{r,N}u^{-N}.
 \end{aligned}                                                     \tag{2}
$$
Con probabilidad al menos $1-C_{E,N}u^{-N}$, para todos los extremos y perfiles, **toda** trayectoria de puntaje finito a distancia a lo sumo $E s_m$ del máximo crudo irrestricto permanece en (1). En particular los premios crudos coinciden simultáneamente en ese suceso, admitiendo igualdad por inviabilidad. Además
$$
    \Pr\{\text{alguna falta de acceso con la restricción}\}
                   \le C\exp(-d\ell\sqrt m) .                      \tag{3}
$$
Para las trayectorias usamos las elecciones de visitas y de predecesores de la dinámica física, con tiempos deterministas o elegidos en el compacto. Las marcas en las puntas se pueden incluir o excluir como en [326].

## 2. Estimaciones para una caja

En una escala $n\to\infty$ usamos la misma clase de extremos que en $\mathcal Q_n$, admitiendo tiempos entre $-C n$ y $C n$, separación al menos $\delta' n$ y distancias transversales acotadas por $D'n^{2/3}$ para constantes fijas. Se permiten traslaciones deterministas del marco en tiempo y en filas. El supremo de
$$
                   |H^+-C_{ij}(a,b)|/(M n^{1/3})
$$
en esa caja tiene todas las normas fijas acotadas uniformemente. Para los perfiles se aplica [326, (4)–(5)] a $K=n$, con coordenadas temporales $a/n,b/n$ y espaciales $(i-a)/(2n^{2/3}),(j-b)/(2n^{2/3})$. Para visitas se toman $i/n,j/n$ y $(a-i)/(2n^{2/3}),(b-j)/(2n^{2/3})$ en [326, (3)]. La separación de las dos coordenadas temporales queda $\ge\delta'/2$ para $n$ grande. Se trabaja en compactos ampliados fijos. Los índices y centros se recuperan exactamente y las normas están acotadas por esa convergencia con piso y los momentos del paisaje.

La probabilidad de falta de acceso en alguna pareja es $\le C e^{-d\ell n}$. Basta el premio de visitas. En cada pareja se retraen los tiempos a enteros reducidos estrictamente interiores a distancia a lo sumo dos de cada punta. Para cada elección de las filas y esos dos enteros se necesitan $O(n)$ esperas exponenciales de media uno con una duración disponible $\ge \delta'\ell n/2$ física. La cota exponencial, por ejemplo a parámetro $1/2$, absorbe la unión de $O(n^4)$ posibilidades.

Sea $\pi$ una trayectoria con puntaje finito $P(\pi)$ y extremo efectivo inicial $i'\ge i$. En visitas se usa $i'=i$. Por [286, (1)] en su versión de trayectoria y [326, (6)] a escala comparable con $n$, simultáneamente
$$
  \frac{P(\pi)-C_{ij}(a,b)}{M n^{1/3}}
      \le Z-d_0\,\frac{\operatorname{osc}(\pi(v)-v)}{n^{2/3}}
                  -\frac{c_\ell(i'-i)}{M n^{1/3}} .                \tag{4}
$$
Aquí $d_0>0$ y $Z$ tiene todas las normas fijas acotadas, siempre con umbrales según el orden. Se usa $p=p_M$ de [325, §5] con $C_M(p_M)=1$, y una traslación determinista si hay tiempos negativos. En [286] el peso del extremo final queda acotado. El término inicial del perfil es no positivo y $c_\ell>0$ para $\ell$ grande. En visitas, esperar sin cobrar en $i$ sólo disminuye el puntaje respecto de cobrar todas las marcas verticales de esa espera en la misma trayectoria. La afirmación vale también para puntos extremos en marcas. Se puede tomar un intervalo ligeramente ampliado en las puntas que se cobran o retraído en las que se excluyen, manteniendo las mismas marcas del camino y pasando al límite en los tiempos. Para cada camino finito se usan la ausencia de simultaneidades y la finitud local en el rango finito de filas.

En la comparación entre perfil y visitas de este párrafo y de §3 se eligen para las visitas las mismas convenciones de puntas que para el premio comparado. También se puede usar como minorante el premio auxiliar de visitas con ambas puntas estrictamente excluidas. Con convenciones comunes, el máximo de perfil es al menos el de visitas. Si este último es viable, se puede cobrar en $i$ antes del salto inicial para realizar en la semilla al menos ese valor. Si no es viable, una trayectoria de perfil finita tiene puntaje posiblemente negativo. Para controlar el lado inferior **crudo** en ese caso observamos que, si existe una trayectoria desde la semilla $i$, su cadena de saltos visita todas las filas y sirve para visitas. La falta de acceso en visitas es, pues, el único caso en que puede faltar ese control. Para cualquier trayectoria de la caja, por monotonía de sus filas y las cotas de las puntas,
$$
                \operatorname{osc}(\pi(v)-v)\le C n .
$$
En la excepción de probabilidad $Ce^{-d\ell n}$ esa cota da todas las normas de la oscilación dividida por $n^{2/3}$. En el resto, (4) y el control de premios con piso acotan en las mismas normas el supremo de esas oscilaciones normalizadas sobre las trayectorias a distancia $\le E M n^{1/3}$ del máximo. Esto prueba la afirmación sobre trayectorias de §1 por Markov con $n=m$, usando que la punta final ya está dentro de $Dm^{2/3}$ de la diagonal.

## 3. Concatenación de puentes dentro de la franja

Para dominar el lado inferior del premio restringido tomemos $l=1,2,4,\ldots,l_*$, con $\sqrt m\le l_*<2\sqrt m$ y $n=m/l$. Entre las puntas dadas interpolamos linealmente los tiempos en $l$ partes iguales y las filas tomando pisos de la interpolación. Los tiempos consecutivos están a distancia entre $\delta n$ y $n$ y las diferencias de filas son positivas para $m$ grande. Cada extremo intermedio tiene desviación respecto a su tiempo a lo sumo $Dm^{2/3}+1$. En cada una de las $l$ parejas sucesivas la diferencia de desviaciones es a lo sumo
$$
              2Dm^{2/3}/l+2\le (2D+2)n^{2/3}.
$$
Simultáneamente para todos los extremos originales, las parejas sucesivas quedan cubiertas por $C l^{5/3}$ cajas de §2 a escala $n$. En efecto se divide el tiempo inicial en unidades de $n$ y la desviación inicial en unidades de $n^{2/3}$. Hay $O(l)$ y $O(l^{2/3})$ opciones. Trasladando por el borde de tiempo y por la fila entera más cercana a ese tiempo más el borde de desviación, ambas puntas entran en una caja ampliada por constantes fijas.

Sea $G_l$ el suceso de acceso para todas las parejas de esta construcción en visitas y de permanencia de sus óptimos de visitas en (1). Basta que la oscilación de cada uno no supere $m^{2/3}/2$, por la posición de la punta final. Por §2 con $E=0$ y la unión en las cajas tenemos, para todo $P>0$,
$$
              \Pr(G_l^c)\le C_P l^{-P} .                           \tag{5}
$$
En efecto el umbral en las unidades de la caja es $l^{2/3}/2$ y $n\ge\sqrt m/2$. En $l=l_*$ la oscilación es determinísticamente a lo sumo $Cn\le C\sqrt m$ por monotonía, suficiente para la permanencia. La excepción de acceso en ese nivel tiene probabilidad $\le C e^{-d\ell\sqrt m}$ después de pagar las cajas. En $G_l$ podemos concatenar las visitas de los tramos, pues se empieza cada trayectoria siguiente en la última fila anterior y se cobra sólo desde la siguiente fila. Se evitan duplicaciones en los cortes, por ejemplo excluyendo sus instantes en los dos lados. Las convenciones externas se mantienen. El concatenado es admisible en visitas y su puntaje es alcanzado o superado con la semilla en la misma franja. Esto da (3) por $G_{l_*}$.

Sea $Z_l$ el máximo de los controles absolutos de premios con piso de las cajas a escala $n$, en las unidades $Mn^{1/3}$. Para cada $q\ge1$, $\|Z_l\|_q\le C_q l^{5/(3q)}$. En $G_l$, por suma exacta de los centros, el supremo de los déficits positivos de los premios restringidos con piso, dividido por $s_m$, es a lo sumo
$$
                         l^{2/3} Z_l .
$$
El piso en los tramos viables de visitas no cambia nada. Usamos el primer nivel con $G_l$ cierto. En norma $r$ el costo total se acota por
$$
   \|Z_1\|_r+
   \sum_{2\le l\le l_*}^{\rm diádicos}
       l^{2/3}\|Z_l\|_{2r}\Pr(G_{l/2}^c)^{1/(2r)}
       + C M m^{2/3}\Pr(G_{l_*}^c)^{1/r}.
$$
El último término paga el centro con el piso cero y usa la excepción exponencial. La suma es acotada por (5) con $P$ grande según $r$. Para el exceso basta el premio irrestricto con piso, de §2. Esto prueba la primera línea de (2) incluso para $u=1$. Para la segunda línea se usa la desigualdad de Hölder con el orden $2r$ y la probabilidad de salida de §2 con potencia $2rN$. No se supuso que la elección del nivel, del perfil o de una trayectoria óptima fuese independiente de los relojes. $\square$

En particular una franja cuyo múltiplo de $m^{2/3}$ tienda a infinito a cualquier velocidad basta para recuperar los campos de [326] en las mismas normas y los mismos relojes, tomando una traslación y ampliación fijas del marco para cada compacto. Para las puntas en tiempo de visitas o de perfiles, la franja se mide después de transformar el tiempo físico a tiempo reducido. Para un múltiplo fijo (2) es una estimación cuantitativa del error, sin afirmar que la ley resultante coincida con la ley irrestricta.
