# Un intento bajo las dos leyes ponderadas

## 1. El salto de varios niveles

Dos listas tienen las reglas de [muestreo](muestreo.md). Estamos en una pareja de celdas admisibles de igual tamaño $R$, con $u$ niveles por descender hasta el último de longitud $R_m$. En esta nota los índices de profundidad empiezan en cero en esas dos madres. Suponemos que $u$ es mayor que una constante $h$ grande que se fija a continuación. Además de descender hasta $u$, se puede completar con el tiempo restante y la marca individual. Los anclajes en cada madre se hacen a tiempo $-S$, $S=R^{3/2}$. Los datos previos están fijados y los centros se identifican por traslación.

Adaptamos la regla de reinicio de [tasas §3](../tasas/reinicio.md). Aquí el peso terminal es una masa entera sin cota determinista, de modo que hay que volver a normalizar en cada transición. Escribimos $p_i$ para las dos masas esperadas de la madre, $i=1,2$. Usamos (TramoComun) de [empalmar](empalmar.md) a $q=q_h$ con $h$ grande según [mantener](mantener.md), y completamos provisionalmente con los mismos relojes frescos hasta cero. En el éxito de (TramoComun) y $H_h$ las dos listas de unidades terminales dentro de $J_h$ coinciden en posición y número dentro del sitio. Por cada unidad común allí damos al relleno conjunto con esa unidad el peso
$$
                            1/\max(p_1,p_2).
$$
En todo otro caso damos peso cero. Esta submedida se proyecta en la celda descendiente de profundidad $h$ de la unidad y la historia hasta el corte de esa descendiente en cada una de las muestras.


En cada marginal la proyección está dominada por la transición verdadera a profundidad $h$. En efecto antes de imponer el éxito, los relojes de esa muestra tienen exactamente su ley ordinaria desde la madre y el peso usado por unidad es a lo sumo $1/p_i$, que es el de su ley verdadera antes de proyectar. Por (Persistencia), (NormalizarCelda) y el tope de (PiezaFinal), la masa común es al menos
$$
                      p_*=\frac{p_0 d_1}{2C_L}>0 .
$$
Esta cota es uniforme al aumentar $h$ desde el umbral. Completamos por producto normalizado de los residuos de las dos transiciones, declarando fracaso de longitud $h$ en esa parte. En el éxito guardamos los dos pasados y la celda descendiente, que está en $J_h$ en ambas muestras, y olvidamos la parte temporal provisional posterior y la unidad individual.

## 2. Continuar en las celdas identificadas

Si estamos activos a profundidad $j\ge h$, se mantiene (TramoComun) en el corte de profundidad $h$ y se han usado relojes comunes desde ese corte hasta la profundidad $j$, con los éxitos de $H'_i$ para $h\le i<j$. Sean $D_1,D_2$ las celdas actuales identificadas. Dada toda la historia del sorteo, la transición que queremos para cada una es la verdadera desde su propio dato actual, **sin** el condicionamiento por los tests usados para escoger el paso previo. Consideramos de nuevo los rellenos completos restantes en sus coordenadas identificadas, con la misma ley de referencia $\Pi$ de Poisson. Por (Persistencia), sobre $H_j$ los dos conjuntos de unidades de las celdas se corresponden y tienen la misma masa $Z$. Si $p'_i$ es el peso esperado de $D_i$, retenemos el relleno y número común sobre ese test con densidad por unidad $1/\max(p'_1,p'_2)$ respecto de $\Pi$ y conteo. Todas las transiciones se hacen en estados con $0<p'_i<\infty$, como vale casi seguramente por sus marginales.

Escribamos $\varepsilon_i$ para la probabilidad de $H_j^c$ con la ley del futuro ya sesgada por la masa de $D_i$. La submedida común tiene masa
$$
            \frac{\int_{H_j} Z\,d\Pi}{\max(p'_1,p'_2)}
                         =1-\max(\varepsilon_1,\varepsilon_2).
$$
Se completan los residuos con sus leyes respectivas por producto normalizado. La elección del residuo es un fracaso. Si $j<u$, proyectamos en cada muestra a la hija siguiente y su pasado y declaramos también fracaso si en la porción común falló $H'_j$. En otro caso seguimos activos, olvidando los relojes posteriores al corte nuevo y la marca individual. Si $j=u$ completamos realmente la elección hasta el sitio y unidad final. En la porción común el intento tiene éxito. Se identifican el sitio relativo, el número de la unidad y los dos perfiles de gradientes en radio $n$ del sitio, por (Persistencia) y $R\ge n b^{49m}$.

## 3. Costo del fracaso tardío

Desde las dos madres iniciales, aun fijados los datos conjuntos al inicio del intento, el costo de fracasar a profundidad $j$ en el paso del §2 es
$$
                            \le C_p b^{-p j}\qquad(p>0).
 \tag{TardeUnidad}
$$
En efecto la subley de cada dato actual en la parte aún activa es dominada por su transición verdadera desde la madre de inicio. Esto vale al primer salto por §1 y se conserva al componer las transiciones verdaderas descartando los fracasos. Así, al integrar $\varepsilon_i$ se obtiene a lo sumo la probabilidad de fallo de $H_j$ bajo el sesgo por masa terminal de la **madre**. Las pruebas del §2 de [mantener](mantener.md) se calculan siempre en las unidades de esa madre y $H_j$ sólo consulta los relojes restantes. Por lo tanto se puede usar la torre sin sumar por la cantidad de celdas descendientes. Para el fallo de $H'_j$ se usa la misma dominación al completar el sorteo del paso y antes de descartar ese fallo.

Con $E$ cualquiera de las dos excepciones, la cota de su probabilidad bajo ese sesgo es, condicionalmente a los datos iniciales,
$$
       \frac{\mathbb E_{\rm ord}[Z_C\mathbf1_E]}{p_C}
        \le \frac{(C_L R)^{1/2}}{c_*\sqrt R}\,
                         \mathbb P_{\rm ord}(E)^{1/2}
$$
por (CostoMadre) y (NormalizarCelda). Como los datos fijados son anteriores a las pruebas en la continuación ordinaria se aplica (PiezaFinal). Esto demuestra (TardeUnidad) por suma en los dos márgenes. Es importante no aplicar la probabilidad de Poisson ordinario a una pieza futura **dado** el éxito de empalmes anteriores.

Contamos la longitud $L_*$ de un intento hasta el fracaso o el éxito en niveles, contando el último relleno como un paso extra. Elegimos $h$ suficientemente grande para que la suma de (TardeUnidad) para $j\ge h$ con $p=2$ sea menor que $p_*/2$. Es legítimo pues las cotas de (NormalizarCelda), de (PiezaFinal) y del primer salto son uniformes al aumentar $h$. El primer fracaso cuesta $\le1-p_*$ y consume $h$ niveles, los demás consumen $j+1$. Por tanto para alguna $\lambda_*>0$,
$$
   \mathbb E\left[e^{\lambda_* L_*}\mathbf1_{\{\text{fracaso}\}}
             \mid\text{historia al inicio del intento}\right]
                              \le 1-p_*/4 .
 \tag{DuracionUnidad}
$$
Se usa convergencia dominada en la serie geométrica de los mayorantes al bajar $\lambda_*$ a cero. Se mantiene la uniformidad cuando la profundidad final es finita. En estas construcciones todos los acoplamientos y residuos se pueden tomar medibles. Las traslaciones se determinan por las celdas, los premios por listas finitas o supremos numerables, y las submedidas por integración de núcleos y normalización donde la masa es positiva.

