# Conexiones desde cualquiera de las puntas

**14 de diciembre de 2026. Objetivo B.** Para controlar muchas escalas a la vez necesitamos que en subintervalos arbitrarios se pueda prolongar una trayectoria desde el extremo prescrito. Usamos el campo de [288] y una opción vertical en intervalos cortos o sin acceso. Esto evita transferir al eje un costo crudo de orden de la duración física.

## 1. Enunciado

Para una losa prefijada de duración $T\ge1$ en las unidades de [307], con traslación fija, tomamos $B=B_T,R=R_T,\xi=1/40$. En cualquier subintervalo de duración $s$ ponemos $\delta=(1+s)/T$. Escribimos $x$ para la posición transversal de una de las puntas **en filas**, $D=\mathcal D/R$ para la oscilación en unidades de $R$. Hay $k>0$ y una variable $W_T\ge1$ medible en los relojes de esa losa con toda norma fija acotada uniformemente para $M$ suficientemente grande según el orden, tales que simultáneamente

- para toda trayectoria y cualquiera de las dos puntas se tiene
$$
           Z/B+k\delta^{-\theta}D
                 \le W_T\delta^{1/4}(1+|x|/R)^\xi ,                \tag{1}
$$
- para cada sitio en cualquiera de los dos extremos del subintervalo existe un camino con esa punta que satisface
$$
          -Z/B+k\delta^{-\theta}D
                 \le W_T\delta^{1/4}(1+|x|/R)^\xi .                \tag{2}
$$

Se admiten los dos lados de las marcas. (1) es [286, (1)] con el exponente de [312, §1]. El enunciado (2) reemplaza (Conexión) de `../avances/auditoria_kpz/prueba/24_tramos.md`, 8ea7d4b777fcd539, líneas 5–19,67, revisado en `lecturas/multiescala.md`, 89dba1964f47de10, línea 57, consultado el 14 de diciembre. En nuestra prueba la oscilación se obtiene de (1) del mismo tramo una vez garantizado el piso.

## 2. Un piso con una punta prescrita

Fijemos una escala $h\ge1$ y un intervalo de tiempo determinista de longitud a lo sumo $2h$. Dentro del intervalo examinamos todas las parejas de épocas con duración en $[h/2,h]$ y una fila en cualquiera de las dos puntas en la celda transversal $[aR_h,(a+1)R_h)$ con $a$ entero. En cada consulta sea $P$ el máximo de $Z$ con la otra punta libre. Los conos son finitos. Entonces
$$
                \left\|\sup(-P/B_h)^+\right\|_q\le C_q             \tag{3}
$$
para cada $q\ge1$ fijo, uniforme en $a,h$. También vale para duraciones de cero a $h$ si $h$ está acotado por una constante fija, admitiendo dependencia de ella.

Para $h$ grande, en la punta libre elegimos la fila más cercana al centro de esa celda. Por [288, (1)–(2)], para todas esas épocas y parejas de filas, el máximo del módulo del premio óptimo con piso en unidades $B_h$ tiene toda norma fija acotada. La probabilidad de falta de acceso en alguna pareja es $\le C e^{-dM^2h}$. En efecto por traslación de tiempo y filas se usa un compacto fijo en las coordenadas de [288] con separación temporal $\ge1/2$ y error de redondeo a lo sumo una fila en el centro. Se puede ampliar ligeramente el compacto y pasar a límites de los dos lados de cada extremo manteniendo las filas fijas. En un recinto finito las listas admisibles se estabilizan de ese lado. La consulta se hace en el intervalo indicado, aunque para acotar su ley se pueda prolongar el ambiente.

En el fallo de acceso se toma la vertical de la punta prescrita. Se necesitan a lo sumo $C(1+h)$ filas por $R_h\le C h^{2\Theta}$. Para cada una, el máximo del módulo del conteo centrado en subintervalos dividido por $M$ tiene norma $q$ a lo sumo $C_q\sqrt h$, por la estimación de la martingala compensada de [288, §4]. El costo de la deriva en el puntaje es $\le C h$, pues $M(j-1)=V_M(p)$ está acotado por [208], [282, (1)] y la forma en la característica. Por ejemplo, $j=G(c)+rc$ con $G(c)=1+2/M+O(M^{-4})$ y $r/M\to-1$. Así la cota vertical simultánea en norma $2q$ crece a lo sumo polinómicamente en $h$, y Cauchy–Schwarz paga el fallo de acceso. Para $h$ acotado usamos directamente la vertical, incluyendo tramos entre caras de una misma marca. Esto prueba (3).

## 3. Reunión de escalas

En $h=T2^{-l}$ hasta el último $h\in[1,2)$ cubrimos los intervalos de duración $\le h$ con bloques de longitud $2h$ espaciados $h$, cortando en el borde de la losa. Para (3) usamos en el último nivel también las duraciones menores que $h/2$. El supremo de los controles de (3) dividido por $2^{l/100}(1+|a|)^\xi$ sobre bloques, niveles y celdas tiene toda norma fija acotada, por unión a orden mayor que $\max(100,1/\xi)$ y porque hay $O(2^l)$ bloques por nivel.

Para una consulta tomamos el menor $h\ge s$ en la lista. Entonces $h/T\asymp\delta$, $1+|a|\le C(1+|x|/R)(T/h)^{2\Theta}$ por [307, (1)]. Al multiplicar el costo por $B_h/B$ queda una potencia de $h/T$ al menos $\theta-1/100-2\Theta\xi>1/4$. En el elegido que realiza $P$ obtenemos
$$
                  -Z/B\le W'\delta^{1/4}(1+|x|/R)^\xi.
$$
Sumando dos veces esta desigualdad y una vez (1) con su control original queda (2), con un control ampliado que sirve en ambos casos.

Por último se pueden tomar los controles mínimos suficientes, aumentados hasta uno. Para épocas racionales y filas enteras cada máximo es medible. En un recinto finito se recuperan los dos lados en las épocas de marcas por límites, incluyendo duraciones tendientes a cero. Para extremos variables de la consulta de (3) el cono de una punta en toda la celda y el bloque está casi seguramente en algún recinto finito por monotonía y finitud de los conos de las filas extremas. En (3) se incluyen también los bordes de las restricciones de duración y de celda. A recinto finito se parte cada época en intervalos abiertos entre marcas, bordes del bloque y caras de marcas. Por pieza se fijan las listas admisibles. Exceder un umbral en el supremo equivale allí a factibilidad de desigualdades afines en las dos épocas. Se agotan las estrictas con márgenes cerrados $1/n$, y la mínima violación en el cuadrado compacto de tiempos se calcula por densidad numerable. Se pasa a recintos crecientes por estabilización. Para (1)–(2) sin las restricciones de (3) basta aplicar directamente la aproximación lateral a los subintervalos de la losa a cada fila prescrita y después unir en filas. La derecha de ambas desigualdades es continua a fila y lado fijados. Los controles sólo usan la losa. $\square$
