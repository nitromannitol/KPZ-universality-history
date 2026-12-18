# Estabilidad con exponentes locales

**Sin (CU).** Se conservan los dos enunciados (Estabilidad) y (SinParCercano) de [estabilidad §1](../estabilidad.md) en las escalas $B_T,R_T$ de [escalas](escalas.md), en el sentido de sus límites sucesivos. La prueba vale para listas de entrada arbitrarias independientes en conjunto de los relojes de la losa. Se puede leer en ambas orientaciones. En particular no se exige independencia mutua de las listas. Usaremos más adelante también el costo de una prueba en una franja. Damos las cotas adaptadas.

## 1. Aumentar un paso de un testigo

Sea una losa ordinaria de duración $S$, dividida en $m$ intervalos de duración $s=S/m\ge s_0$ con $s_0$ suficientemente grande. En cada corte se usan celdas de ancho $R_s$ en la coordenada transversal. Consideremos trayectorias con un rango determinista de celdas iniciales de cardinal $\le C_* m^{C_*}$, donde $C_*$ es fijo. Salvo probabilidad $C e^{-d m}$, toda trayectoria de premio efectivo centrado $\ge-m B_s$ tiene al menos $m/2$ pasos tales que
$$
     |b-a|\le J,\qquad Z_{\rm paso}\le J B_s
 \tag{ModeradoLibre}
$$
para los índices de celda $a,b$ de entrada y salida, $J$ fijo. En efecto por (ExcesoTotal) se tiene la cota (CeldaUna) de [anticoncentración §2](../anticoncentracion.md), pues la oscilación es al menos $|b-a|-1$ en unidades del paso. Si $U$ es el máximo del paso dividido por $B_s$, $V=(U+2k|b-a|)^+$ tiene momento exponencial uniformemente acotado para $k$ pequeño. Como en (Itinerario), salvo el fallo indicado, en toda lista de celdas se tiene
$$
              \sum_{\rm pasos} (V-k|b-a|)\le C_0 m.
$$
Se usa Chernoff por listas y se suman los incrementos con costo $e^{-\lambda k|b-a|}$. En una trayectoria con el piso de premio requerido resulta $\sum k|b-a|\le (C_0+1)m$ y $\sum V\le(2C_0+1)m$. Esto prueba (ModeradoLibre) por elección de $J$ suficientemente grande. La cota se puede elegir con $J$ independiente de $C_*$ para $m$ grande según $C_*$.

Para una celda inicial y todas las finales con $|b-a|\le J$ existe probabilidad positiva uniforme de poder unir **todas** las parejas con ganancia centrada $\ge(J+1)B_s$ dentro del radio $D_0 R_s$ de su recta central, para cierto $D_0$ fijo. Para cada punto en una losa límite compacta se tiene soporte superior no acotado por (DerechaLibre), pues la tasa de (TasaPropia) es acotada a nivel fijo en las unidades de altura de la losa. Por continuidad se admite un entorno cerrado con probabilidad positiva de superar un umbral algo mayor. Una subcubierta finita y la asociación permiten imponerlo en toda la ventana. El argumento por contradicción de [anticoncentración §2](../anticoncentracion.md) usa sólo esta extracción y el acceso simultáneo. La restricción del radio se obtiene por confinamiento en [puentes §2](puentes.md). El evento es creciente y local a la caja.

En una franja de ancho $D R_T$ y duración $S=\zeta T$, con $D,\zeta>0$ fijos, consideremos una trayectoria testigo que cruza la losa en el tercio central y cumple (ModeradoLibre) en al menos la mitad de los pasos. Se puede consultar sólo esa condición local de cada paso, prescindiendo del piso global. Dentro de la franja se efectúa el acoplamiento creciente de [anticoncentración §3](../anticoncentracion.md). En cada paso se sortea una clase de residuos de las celdas iniciales módulo un entero $b_0>2D_0+4$, independientemente entre pasos. En la clase se seleccionan las cajas cuyas celdas tocan el tercio central, contenidas en la franja para $m$ grande por (Reloj). Se reemplazan, cada una con probabilidad $1/m$ independientemente, mediante el acoplamiento con la ley condicionada al éxito de la ventana. El acoplamiento es por inclusión por Harris y el argumento de conteos finitos de aquella nota.

Hay a lo sumo $C_{D,\zeta} m^{1+2\Theta}$ cajas en cada selección de clases por (Reloj). Para una caja y su suceso $E$ la densidad marginal nueva es $1+m^{-1}(\mathbf1_E/\mathbb P(E)-1)$, de segunda norma al cuadrado $\le1+C/m^2$. Para la ley de todo el interior la distancia de variación es entonces
$$
               \le C_{D,\zeta}m^{-(1/2-\Theta)}
 \tag{VariacionLibre}
$$
por producto, Cauchy–Schwarz y promedio en las clases. Para un testigo elegido antes del acoplamiento, la probabilidad condicional de que en al menos un paso de los indicados se fuerce el suceso es al menos $1-(1-1/(b_0 m))^{m/2}\ge p_0>0$. En ese caso se mejora su premio en al menos $B_s$ sin salir de la franja, por reemplazo del paso conservando sus dos sitios extremos. Los demás pasos siguen disponibles.

En particular dado el exterior de la franja, si se exige que el máximo que cruza por dentro sea $\le z$ y haya un testigo como arriba con valor $>z-B_s$, el costo de la exigencia es $\le C_{D,\zeta}m^{-(1/2-\Theta)}/p_0$ para $z$ determinado por el exterior. Se usa el incremento del indicador de máximo $>z$, no decreciente bajo el acoplamiento. Se admiten premios o restricciones antes o después del tramo fijados al revelar el exterior. Todos los controles auxiliares de la geometría usados para producir el testigo se deben descontar aparte.

Para utilizar este resultado con ganancia $>b B_T$, $0<b<1$, se puede escoger
$$
                    m=\lfloor c_* b^{-1/\Theta}\rfloor
 \tag{ElegirPasos}
$$
con $c_*>0$ suficientemente chico según $\zeta$ y las constantes locales, para $b$ chico. Entonces $B_s>b B_T$ por (Reloj), y $m B_s/B_T\ge d_\zeta m^{1-\Theta}$ crece. Si $b B_T\ge1$, también se puede exigir $s\ge s_0$ simultáneamente al elegir $c_*$, pues $B_T\le C T^\Theta$. A $b$ fijo la restricción sobre $s$ se cumple para $T$ suficientemente grande.


## 2. Excluir dos trayectorias próximas que no se tocan

En [estabilidad §3](../estabilidad.md) se considera cada lista elegida por el desempate inferior, desde una entrada prescrita, hasta el primer destino cuyo óptimo pasa por su posición en el último corte del tramo de prueba. Al estar fijada la lista por Mecke, la condición de elección es decreciente en el fondo. Dada la elección, para comprobar lo del primer destino se usa sólo el lado izquierdo, ya que los elegidos de los destinos anteriores quedan a su izquierda en sentido amplio. La prueba de existencia de un rival estricto a la derecha en el tramo es creciente en el lado derecho y no usa cobros de la lista. Así por Harris se puede pagar por su costo fresco antes de reintegrar las elecciones. A la izquierda se usa el último destino. Los caminos de la misma clase de posición coinciden en el prefijo hasta ese último corte, de modo que esta selección conserva cualquier rival lateral. Este razonamiento, incluido el uso de las marcas en tiempo físico también para la lectura inversa, es independiente de las escalas.

Si el tramo tiene longitud $\zeta T$ y el rival exigido premio centrado $\ge-A B_T$, dividimos en $m$ pasos de duración $s=\zeta T/m$. En cada corte el rival debe estar en un intervalo fijo de longitud $\le 2r_0 R_T+2$ para tolerancia $r_0$ en unidades de $R_T$. Para $r_0$ suficientemente chico según $m$ y $T$ grande esto es $\le\delta R_s$ de (PasoLibre). Por esa cota y la independencia de los pasos en la comparación fresca, el costo es
$$
          \le \exp\{\lambda A B_T/B_s-\kappa m\}
                  \le \exp\{C_\zeta A m^\Theta-\kappa m\}.
$$
La suma de las probabilidades de selección de listas es la esperanza en (RamasLibres) de [ramas](ramas.md), acotada. Se elige $m$ grande antes de reducir $r_0$. Queda (SinParCercano).

## 3. Un corte y dos entradas

Se comprueba ahora (Estabilidad). Describimos la reducción para precisar dónde entra el costo de §1. La probabilidad de que falle el confinamiento en un compacto o el módulo (ModuloPropio) con constante suficientemente grande para las dos listas, o el piso de premio en los subtramos, se hace tan pequeña como se quiera por [ramas §2](ramas.md). Se incluyen todas las consultas de la segunda entrada en el compacto del corte de la primera, ampliado en una unidad propia. Dos óptimos de la segunda con posiciones distintas en el corte anterior permanecen separados en el tramo entre cortes. Por §2, en un subintervalo interior prefijado se separan al menos una distancia fija $d R_T$ en algún momento, salvo otro error arbitrariamente chico. Por el módulo de los tres caminos, en una losa de una malla temporal fija, uno de esos dos se puede aislar en el tercio central de una franja fija que los otros dos evitan. Se usan las mallas de [estabilidad §4](../estabilidad.md), ajustando el paso temporal por la potencia $\theta$ de (ModuloPropio). Hay un número fijo de franjas posibles, elegidas antes de la tolerancia de variación de altura.

Para cada franja se revelan sus relojes exteriores. Las posiciones $y$ que interesan en el corte de la primera entrada se enumeran por los óptimos de esa entrada que evitan la franja, restringiendo desde el corte hasta la salida a premio centrado $\ge-L B_T$ y al compacto ya fijado. El número a enumerar tiene esperanza acotada por (GrupoLibre) como en [ramas §2](ramas.md). El elegido original que evitaba la franja sigue elegido con la restricción de evitarla. En la segunda entrada se compara el máximo $M_0(y)$ hacia $y$ evitando la franja y $M_1(y)$ atravesándola por dentro. El primero es determinado por el exterior.

Si los dos destinos de esa entrada están a distancia $\le r_0R_T$ de $y$, se puede prolongar hasta $y$ desde un corte posterior a la franja, con cambio de premio arbitrariamente pequeño $\lambda' B_T$ en el último tramo y en el valor irrestricto hacia cada destino. Basta el módulo espacial y el acceso de [puentes §2](puentes.md) en las ventanas compactas para el último tramo y para la duración desde la segunda entrada. Se descuenta el fallo antes de condicionar, haciendo $r_0$ pequeño y luego $T$ grande según $\lambda'$. Como en [estabilidad §5](../estabilidad.md), obtenemos $M_0(y)$ finito, $M_1(y)\le M_0(y)+2\lambda' B_T$ y un testigo en el tercio central con valor $\ge M_0(y)-2\lambda' B_T$. Se toma (ElegirPasos) a $b=4\lambda'$. En el tramo de la franja el testigo conserva el piso $-L B_T\ge-mB_s$ para $\lambda'$ pequeña, y se descuenta aparte el fallo de (ModeradoLibre) sobre los comienzos posibles, en número $\le C(1+m^{2\Theta})$.

Para una posición enumerada el costo condicional de estas exigencias, manteniendo sólo las que especifica §1, es $\le C m^{-(1/2-\Theta)}$ por (VariacionLibre). Se multiplica por la esperanza acotada de la cantidad enumerada y se suma sobre las franjas. Se elige $\lambda'$ pequeña después de fijar la geometría. Esto demuestra (Estabilidad) con el orden de límites y en ambas orientaciones. No se usó la velocidad de convergencia de un módulo al pasar de la primera a la segunda entrada.

