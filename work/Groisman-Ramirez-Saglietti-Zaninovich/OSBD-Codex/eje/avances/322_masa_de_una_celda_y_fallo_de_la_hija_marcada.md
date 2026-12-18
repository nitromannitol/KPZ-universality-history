# Masa de una celda y fallo de la hija marcada

**14 de diciembre de 2026. Objetivo B.** En las celdas de [318] estudiamos la ley del punto marcado de [306]. Volvemos a pesos calculados en alturas enteras. El tiempo $t$ sigue en unidades de $M^2$ y se conserva el factor de intensidad en las masas.

## 1. Información observada

Fijado el precio físico y los destinos $0,n$, usamos
$$
     I=I_{0n},\quad Z_*=\frac{B_{0n}}{2I},\quad
       0\le Z_*\le1,\quad d\nu_n=I\,d\lambda/\mathfrak m_n,
       \qquad \mathbb E_{\nu_n} Z_*=\frac{j_p}{2\mathfrak m_n}.
$$
Se pone cero en el cociente si $I=0$. El índice de escala se denota por $j$ y $j_p=v(r)$ es la velocidad de altura. Por [306, (1)] se tiene $1/2\le\mathfrak m_n\le C$. En cada índice de [318] definimos
$$
               m_C=M^2\int_{-\infty}^0
                   \sum_{i:(t,i-t)\in C}
                    \mathbb E[I(i,t)\mid\mathcal O_C]\,dt ,
               \qquad \sum_C\mathbb E m_C=\mathfrak m_n .          \tag{1}
$$
La notación $I(i,t)$ significa la prueba a época física $M^2t$. La integración condicional es con Poisson ordinario en $U_C$. Llamamos $C_j$ a la celda del punto bajo $\nu_n$, $G_j$ al par de esa celda y el registro exterior y
$$
                            g_j=\mathbb E_{\nu_n}(Z_*\mid G_j).
$$
Al bajar de índice se revela más, pues la hija determina a la madre y su recinto es menor.

Por Tonelli la ley de $G_j$ en una celda $C$ es la ley ordinaria del exterior multiplicada por $m_C/\mathfrak m_n$. Dado el dato, el interior con punto tiene densidad $I/m_C$ respecto de Poisson ordinario en $U_C$, conteo de filas y $M^2dt$ en la porción de celda anterior al presente. Así, para una madre $C$ y sus hijas $D$ de un nivel inferior, la transición que conserva el exterior previo es
$$
             \Pi_C(D,d\omega)=
                      \frac{m_D}{m_C}\,d\mathbb P_{U_C\setminus U_D}(\omega). \tag{2}
$$
Se suma en $D$ y se calcula $m_D$ en el exterior ampliado. Se usan las versiones por integración de configuraciones de Poisson que se pueden codificar por listas finitas ordenadas en cada fila y unidad de tiempo, en espacios borelianos estándar. Las identidades se pueden tomar simultáneamente en las celdas, una familia numerable, fuera de nulos de exteriores. Sólo interesan datos de masa positiva finita.

Se adapta `../avances/auditoria_kpz/prueba/49_masas.md`, 4b9bcdcc6c613f54, líneas 14–94, con la verificación de `lecturas/parada.md`, 031c7d588cc22c4f, §1, consultadas el 14 de diciembre. Además de [306] y [318] usamos [313] y [319]. Las dos estimaciones siguientes no requieren todavía el éxito de [321].

## 2. Cola de la masa que ve el punto

Para $N=\log_2 n$ y $t$ suficientemente grande hasta cualquier potencia fija de $N$,
$$
                   \nu_n\{m_{C_j}>t\}\le C e^{-d t^{1/3}} .         \tag{3}
$$
En efecto para $A_C=\{m_C>t\}$,
$$
      \mathbb P\left(\bigcup_C A_C\right)
           \le t^{-1}\sum_C \mathbb E[m_C\mathbf1_{A_C}]
           =t^{-1}\mathfrak m_n\nu_n(A_{C_j}) .
$$
Tomamos $l=\lfloor\alpha t^{1/3}\rfloor$ con $\alpha>0$ pequeño. Aun en el borde de la celda el recinto contiene las filas a distancia $\le l+2$ de la del punto durante la unidad física anterior, pues $S\ge n^{1/4}$ y $R\ge d n^{\theta/2}$. Usando [306, (3)] con el evento exterior,
$$
           \mathfrak m_n\nu_n(A_{C_j})
              \le C l^3t^{-1}\mathfrak m_n\nu_n(A_{C_j})+C e^{-d l}.
$$
Se absorbe el primer término con $\alpha$ suficientemente pequeño y se usa $\mathfrak m_n\ge1/2$.

## 3. Una hija irregular

Sean $j,j-k$ índices del rango, con $k$ suficientemente grande y $q=2^{-k}$. Sea $F_j$ el fallo de [319, (1)] o [319, (2)] en el fondo sin las inserciones, para la hija del punto de índice $j-k$ en unidades de su madre de índice $j$. El ensayo se define para toda hija, contenga o no una separación. Para $b_0,h>0$ fijos,
$$
              \boxed{\displaystyle
     \nu_n\{m_{C_j}\ge b_0,\ F_j\}\le C_{b_0,h}q^h .}               \tag{4}
$$

Para cada pareja determinista reforzamos el techo de [319, (1)] exigiéndolo en $|x|\le3$ con el mismo descuento y el término positivo dividido por diez. Para [319, (2)] se exige en cada subintervalo un enlace hacia cada extremo de salida en $|x|\le1$, contenido en $|x|\le2$ y con ambas tolerancias divididas por diez. Incluimos ambas caras de las marcas. En [319, §2] se obtiene también esta versión eligiendo $k_2$ suficientemente chico desde el comienzo. En posiciones acotadas el error era $\le Cq^{\theta/2}$ y la oscilación del enlace $\le C q^{3\theta/2}$. El costo de fallo para cada pareja es $\le C_m q^m$ para todo $m>0$ fijo y $M$ suficientemente grande según $m$. El ensayo sólo lee relojes del recinto materno, aunque se haya usado una extensión auxiliar para estimar su probabilidad.

Sea $A$ la unión ordinaria de los fallos reforzados de alguna hija de alguna madre con $m_C\ge b_0$. El ensayo reforzado de cada hija fija es independiente de $\mathcal O_C$. Por [318, (1)] y (1) de esta nota
$$
       \mathbb P(A)\le C_m q^{m-1-2\Theta}
                \sum_C\mathbb P(m_C\ge b_0)
              \le C_m q^{m-1-2\Theta}\mathfrak m_n/b_0 .           \tag{5}
$$

## 4. Conservar un control de subintervalos al cambiar los tiempos

Aplicamos [306, (3)] al evento de (4). En el corte $m_i+k_i\le l$ con $l=\lceil C'_h k\rceil$, toda la transformación está en el recinto materno por $l=O_h(N)$ y en el intervalo físico $[u-1,u]$ dentro de la losa temporal de la hija, donde $u$ es la época física del punto. Este último hecho se debe a que el punto cae en la celda hija y $qS$ es grande. La masa $m_C$ no cambia. Vamos a verificar que si después de las operaciones se cumple el refuerzo para esa hija, entonces antes valían ambas pruebas originales.

**Techo.** Tomemos un camino de un subintervalo del fondo de partida en $|x|\le2$. Trasladamos sus cobros a las épocas correspondientes después de la contracción. Los consecutivos se hacen en filas iguales o contiguas y por tanto conservan su orden por [254, §4]. Realizamos los mismos saltos en los nuevos tiempos y las mismas permanencias. Se extiende el comienzo del subintervalo hacia atrás en una unidad física, deteniéndose en el borde de la losa, y se conserva la época final. Caben todos los cobros pues los tiempos sólo se adelantan y las marcas movidas están en la losa. Las caras de corte se toman de modo que siempre se incluyan los cobros trasladados. Se admiten los cobros adicionales por permanencia.

La posición transversal en los extremos y a cada lado de cada salto cambia a lo sumo $1/(M^2 R)$ en unidades de la madre. Entre saltos es afín, luego el camino nuevo está en $|x|\le3$ y su oscilación es al menos $D'-2/(M^2R)$ para $D'$ la original. El avance de filas es el mismo y el premio pierde a lo sumo $j_p/(MB)$ por la extensión en tiempo físico. Las marcas agregadas no perjudican. Por el techo reforzado, antes de las operaciones
$$
           U\le q^{\theta/4}/10-k_2 q^{-\theta}D'
                        +\frac{j_p}{M B}+\frac{2k_2 q^{-\theta}}{M^2 R}.
$$
Los dos últimos términos son $O(q^\theta)$ por [307, (1)], $qS\ge1$ y $j_p\le C$. Esto da el techo requerido. La preservación de las alturas al final de la unidad física por la contracción sola no habría dado este control de todos los subintervalos.

**Enlace.** Para una salida en $|x|\le1/2$ usamos el enlace reforzado hacia esa salida en la parte posterior a la unidad física afectada, permanecemos en la fila durante esa unidad y usamos el enlace reforzado en la parte anterior hacia la posición resultante. En los dos bordes de la unidad se corta antes de todas sus marcas en el inferior y después en el superior. En los dos complementos los relojes no han cambiado. Para pedir el segundo enlace la posición tiene módulo $\le1/2+q^{\theta/2}/10+1/(M^2R)<1$. En la vertical se puede ignorar todo cobro al estimar el piso. La pérdida total es $\le q^{\theta/4}/5+j_p/(MB)$ y la oscilación $\le q^{\theta/2}/5+1/(M^2R)$. Esto prueba el enlace requerido con su contención.

Así el fallo marcado en el corte obliga al evento ordinario común $A$. Usando [306, (3)] y (5), la probabilidad de (4) es a lo sumo
$$
                    C_{m,b_0} l^3 q^{m-1-2\Theta}+C e^{-d l}.
$$
Basta tomar $m>h+1+2\Theta$ y $d C'_h>h\log 2$. Se ha preservado el factor $M^2$ de (1) en el traslado de [306], pues es la intensidad de inserción en el mismo tiempo reducido. $\square$
