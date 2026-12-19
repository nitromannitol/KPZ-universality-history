# Revisión independiente de [286] · Tramos simultáneos y reloj variable

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [286](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), SHA-256 40a69f411476ca6d00f0da6ecb66f4d5a08188b9b0b254cc7ec152ba81e41cf2. Se sostiene (1) para el premio crudo, con los dos pesos y la versión de oscilación, sin restricción de crecimiento de $T$ con $M$. No encontré una implicación inválida. Conviene explicitar que para cada orden fijo $q$ las cotas son uniformes desde un umbral $M_q$ como en [282, §1]. La construcción del control y el descuento son los mismos para todos los órdenes. La simultaneidad comprende las puntas, los cortes y las trayectorias en un marco determinista dado. Los precios, la traslación del marco y el horizonte total se fijan antes de observar el ambiente.

## 1. Fuentes y unidades

Los demás identificadores son prefijos SHA-256. Cotejé [01, Geometría y acceso y (Caminos)](../../avances/auditoria_kpz/prueba/01_modelo.md), 93ea5f5cd5d0db5a, [60, líneas 22–79](../../avances/auditoria_kpz/prueba/60_compacidad.md), 8d40c343c8410f87, y [su segunda lectura, Parte I](../../avances/auditoria_kpz/lecturas/compacidad.md), 61580b5457ffcc7d. La estructura de las cajas coincide. Aquí el descuento final es una constante positiva fija, el exponente es $8/25$ y las estimaciones de equilibrio se comprueban en las unidades del eje. No hace falta importar las constantes interiores de (CU), ni la posibilidad de prescribir cualquier descuento de (Tramo).

Por [208, (3)–(5)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, la inversión de [268, §1](268_modulo_estirado_uniforme_de_la_velocidad.md), b426b9325e78f91f, y [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md), c7842253db8d9aeb, en las ampliaciones compactas de precios negativos se tiene
$$
 C_M(z)=z^{-2}+O(M^{-3}),\qquad
 M_z=M/\sqrt{C_M(z)}\asymp M,\qquad r(M_z^{-2})=Mz,\qquad
 V_M(z)=M(j_z-1)=O(1).
$$
El centrado usa el valor exacto de $j_z$. La ley es la ordinaria de [211, §§1–2](211_oscilacion_ordinaria_y_origen_estacionario.md), 87629ecc0263d104. Al trasladar el ancla en un corte determinista, los gradientes tienen la ley estacionaria y son independientes de los relojes siguientes.

Usé [278, (1)](278_corriente_browniana_en_toda_duracion_divergente.md), 5fa9c61ca189ef26, y [279, (1)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md), 4f5f067faf61517a, a parámetro $M_z$, con las unidades de [282, (1)–(4)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e. Los otros insumos son [283, (1) y §6](283_duplicacion_uniforme_de_la_variacion_de_velocidad.md), 194247a162f267fe, [284, (2)](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), c4a94a736373f5e1, y [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00. Cotejé las versiones con los dictámenes de [282](revision_282.md), [283](revision_283.md), [284](revision_284.md) y [285](revision_285.md). La precisión posterior a la primera lectura de [283] sobre los centros de (6) mantiene (1) y §6. [284] entra por la comparación de radios en [285]. Ningún paso usa [285, (9)], la variante de su revisión o un equivalente absoluto de la curvatura a todo radio.

## 2. El reloj, los precios y las dos puntas deterministas

Para $\eta=1/12$ las potencias de [285, (5)] son $12/37>8/25=\theta$ y $12/35<7/20=\Theta$. La meseta inicial de $B_p$ termina en $4B_0^2/w_{1/B_0}(p)$, acotado uniformemente por [271, (1)] a radio fijo. Así
$$
 c s^\theta\le B_s\le C s^\Theta,\qquad R_s/s\le C,\quad s\ge1 .
$$
Se puede tomar $B_0$ grande y $\epsilon$ chico de modo que los precios, los radios de duplicación y los auxiliares de [282] queden en ampliaciones fijas.

Sea $H=a_0/B$ con $1\le a_0\le\epsilon B$. Las masas de las mitades del intervalo de radio $H$ son comparables por [283, §6]. Por inclusión en el radio doble desde el otro centro y [283, (1)], $w_H(z)\asymp w_H(p)$ para $|z-p|\le H$. A $|z-p|=H$, [285, (3)] y $Tw_{1/B}(p)=4B^2$ dan las dos cotas de velocidad de (2). El resto convexo está entre cero y $T H|C_M(z)-C_M(p)|\le C a_0^{2+\eta} B$. Para $T$ por encima del umbral común, si $B_z(T)\ge B$,
$$
 4 B_z(T)^2 \le T w_{1/B}(z)
 \le C a_0^{-1+\eta}T w_H(z)
 \le C a_0^{2\eta} B^2 .
$$
Esto da precisamente la potencia $\eta$ tras extraer la raíz. Para desplazamientos menores sólo se usan las cotas superiores. A tiempos acotados y paso $1/B_s$, la acotación uniforme del reloj y de $C_M,V_M$ basta para las cotas superiores usadas en §3.

Para (3), desde $(i,v)$ se va primero hasta la fila $i+\lfloor C_M(z)w\rfloor$ a tiempo $v+w$. La diferencia de $Y_z$ tiene ley $X_z(w)$ por traslación. En [282, (4)] se recentra el precio base en $z$ y se toma $h=1/(2B_z(w))$ cuando el reloj es exacto. Entonces
$$
 w\,w_h(z)\le w\,w_{1/B_z(w)}(z)=4B_z(w)^2=h^{-2}.
$$
Los costos son $2B_z(w)$ en altura y $4B_z(w)^2$ en radio, salvo constantes. El radio también controla todos los orígenes óptimos hacia un destino determinista, integrando [282, (4)] a orden mayor que el solicitado y tomando $u=w$. Para $w$ acotado se usa [282, (2)]. El cambio restante de filas en el último corte cuesta $C_q\sqrt{1+|j-i-C_M(z)w|}$ e incluye $w=0$. En este paso los extremos de (3) son deterministas.

## 3. Tiempo continuo y cajas

En una fila fija el incremento de $Y_z$ en duración reducida $u$ es la corriente física centrada por $M^2j_z u$ y dividida por $M$. Interpolando la corriente centrada en la malla física de paso uno desde un origen determinista, su incremento a distancia física $w$ tiene norma $\ell$ acotada por $C_\ell\sqrt w$. Para $w<1$ bastan dos fracciones de aristas de longitud total $w$ y para $w\ge1$ se usa [278, (1)] en la parte entera y las puntas. Con $\ell>\max(q,2)$, el encadenamiento en $[0,DM^2]$ cuesta
$$
 C_\ell M\sqrt D\sum_{k\ge0}2^{-k(1/2-1/\ell)} .
$$
La diferencia entre la corriente y su interpolación se acota por el mayor aumento físico sin centrar en las unidades atravesadas, por monotonía y cancelación de la recta de centrado. Cuesta $C_{D,\ell}(1+M^2)^{1/\ell}$ por [278, (1)] y $j_z\le C$. Dividir ambos costos por $M$ justifica el supremo temporal, incluidos límites laterales. La monotonía sola en una unidad reducida no habría bastado.

En el bloque desde $v$, el mapa de la caja es $u=v+st$, $i=\lfloor c'u+(d+\zeta)R_s\rfloor$, $0\le t\le2$, $0\le\zeta\le1$. Cubre cada sitio pedido. Un vértice redondeado puede quedar una fila fuera, donde (3) sigue vigente. Tomando como última malla diádica $\lambda\in[1/s,2/s)$, en las aristas temporales
$$
 B_z(\lambda s)\le C\lambda^\theta B_z(s)\le C\lambda^\theta B_s,
 \qquad |j-i-C_M(z)\lambda s|\le 1+C\lambda R_s .
$$
Para las horizontales basta el segundo control con duración cero. Se tiene $1+\sqrt\lambda B_s\le C B_s\lambda^\theta$ pues $s\lambda\ge1$ y $\theta<1/2$. Los enlaces con la malla anterior usan un número acotado de aristas y los máximos cuestan en total $C_q B_s\sum_\lambda\lambda^{\theta-2/q}$ a orden $q>2/\theta$. En el último rectángulo la lista determinista de filas tiene tamaño $O(1+|c'|s\lambda+R_s\lambda)=O(1)$. Se une cada fila a un vértice a la época inferior y después se usa el supremo temporal en esa fila. Sobre $O(s^2)$ rectángulos cuesta $C_qs^{2/q}\le C_qB_s$. Este paso cubre también los saltos en el interior de una celda. Para dos cajas se unen las referencias a tiempo $v$, separadas por a lo sumo $R_s|e-d|+1$ filas, y se obtiene la raíz de $1+|e-d|$.

## 4. Comparadores y selección después de mirar los relojes

Por (Caminos), en la misma evolución se tiene
$$
 Y_z(j,b)-Y_z(i,a)\ge H_{M^2a,M^2b}(i,j)/M+z(j-i)-M j_z(b-a).
$$
La diferencia $M(j_z-j_p)=V_M(z)-V_M(p)$ da (4) con sus dos signos. Es una desigualdad trayectoria por trayectoria en el bloque, válida para todo corte. El cono desde el extremo derecho del bloque cubre toda consulta anterior en una fila dada. Se intersecta sobre filas enteras. Al elegir $z=p+\operatorname{sgn}(e-d)/B_s$, el término lineal tras dividir por $B_s$ es a lo sumo $1-|e-d|$ por las dos anchuras de caja, y el resto convexo cuesta $O(1)$ pues $b-a\le2s$.

Con $n=|e-d|$ y $l$ suficientemente grande, la suma de las cotas de Markov se controla por
$$
 C_m\sum_{n\ge0}(1+n)^{m/2}(l+n)^{-m}\le C'_m l^{1-m/2}
$$
separando en $n\le l$ y $n>l$, con multiplicidad a lo sumo dos. Para la norma $q$ sirve $m>2q+2$. El cálculo es idéntico al fijar el índice inicial. Cada pareja es determinista al pagar la probabilidad. Basta agregar un equilibrio ordinario de ese precio para estimar la probabilidad marginal del suceso de relojes. No se condiciona el equilibrio a que la pareja gane.

El supremo crudo es medible. Al limitar las filas hay listas finitas de marcas en el bloque y las trayectorias avanzan sólo entre sus filas extremas. Fijados la lista y el convenio de extremos, las restricciones en los tiempos son lineales, débiles o estrictas, y el premio corregido es afín entre cambios de lista. Agotar las estrictas mediante márgenes positivos da supremos medibles sobre polígonos compactos, con el valor $-\infty$ si están vacíos. Luego se abre el radio por enteros. Se pueden incluir ambos límites de las marcas. Casi seguramente ninguna marca está en las fronteras temporales deterministas ni en el instante en que una pared determinista cruza su fila, por numerabilidad. Al cortar se cobra cada marca una sola vez según $(a,b]$.

## 5. Suma global y oscilación

Para $s=T2^{-k}$, $0\le k\le\lfloor\log_2 T\rfloor$, se pueden restringir los bloques a la losa y estimar su ley por los extendidos. El máximo ponderado de §4, más uno y con ambas versiones, da un único $Z^0$ de los relojes. A orden $q>100$ basta sumar
$$
 C_q\sum_{k\ge0}2^{k(1-q/100)}
          \sum_{e\in\mathbb Z}(1+|e|)^{-q\xi}<\infty .
$$
Las normas inferiores se obtienen aumentando el orden. Para la mínima escala que cubre $b-a$, $s/T\asymp\delta$, también si $b-a<1$ o $T=1$. Las desigualdades de índices usan $R_s\le R$ y errores de piso de a lo sumo uno en cada diferencia de coordenadas fraccionarias. El costo positivo lleva el factor
$$
 (B_s/B)2^{k/100}(R/R_s)^\xi
 \le C(s/T)^{\theta-1/100-2\Theta\xi}
 = C(s/T)^{11/40},
$$
y $11/40>1/4$. El descuento tiene coeficiente $B/(2B_s)\ge c\delta^{-\theta}$. El redondeo cuesta $O(B_s/B)\le C\delta^{1/4}$. Un cambio del horizonte por un factor acotado en ambos sentidos preserva las comparaciones por [285, (5)], usando la meseta o una losa de longitud uno si la duración resultante es menor que uno.

Para la oscilación $D$, un corte a distancia al menos $D/2$ de la transversal final deja el descuento del sufijo, pues cada $\delta$ parcial es menor o igual que la total. Una punta inicial extrema usa el tramo entero. Si la distancia se alcanza justo antes de la marca final se toman cortes interiores tendiendo a ella, conservando el cobro en el sufijo. El término extra se absorbe mediante
$$
 2 Z^0 D^\xi\le \varepsilon D+C_\varepsilon (Z^0)^{1/(1-\xi)}
$$
tras absorber las constantes anteriores en $Z^0$. Como $\delta\le2$, basta $\varepsilon$ fijo chico para retener un cuarto del descuento inicial y aumentar el control a $C(1+Z^0)^2$. Para el peso en el origen se mide desde la punta inicial y se guarda el descuento del primer tramo. Así queda la afirmación simultánea incluso para elecciones que dependan de los relojes dentro de la losa. No se concluye un supremo sobre todas las traslaciones ni una cota del premio con piso cero en ausencia de acceso.
