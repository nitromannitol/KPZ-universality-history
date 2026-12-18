# Revisión independiente de [333] · Restricción a una franja

**15 de diciembre de 2026. Dictamen favorable para la versión corregida** de [333](333_restriccion_a_una_franja_de_ancho_transversal_con_momentos.md), SHA-256 abreviado 6984ad2c5078a429. Verifiqué (2), (3), la localización simultánea de todos los casi óptimos y el traslado final a los campos de [326]. Rigen la ley ordinaria de los relojes y los dos parámetros deterministas $m,\ell\to\infty$ sin relación de crecimiento. Los umbrales pueden depender del orden de momento o de cola solicitado.

Tomé como entradas [286, (1) y su versión de trayectoria] e6572efdd3fd8256 y [326, §§1–2] 4381f4a96a32cd89. Cotejé las convenciones en [209, §3] a5a137f18955c4ec, [282, (1)] 3d1fa026e6cc9e0e, [291, §§1–2] 7986eed44eba5379 y [325, §5] 9c3bed007210d13f. La prueba usa el campo irrestricto ya identificado. Esta aplicación de [326] no puede servir a su vez para demostrar ese insumo.

## 1. Qué caminos se comparan

En la versión ad5b9acc9f452cd6 la comparación entre máximos requería precisar la asignación de las marcas de las puntas. Con los intervalos por defecto de [326], la llegada a $j$ podría usar la única marca de esa fila, justo en $b$ elegido con los relojes. Las visitas cerradas serían viables y la semilla con la punta derecha excluida podría ser inviable.

Comprobé las dos precisiones incorporadas. En §2 se exige comparar con las mismas convenciones o minorar por visitas estrictamente interiores. En §1 se permite reoptimizar entre todos los caminos de flechas de la región. En efecto, la expansión recursiva de la actualización física permite escoger cualquiera de los dos predecesores, cobrando una vez la marca de llegada. Dada una lista de visitas, se salta al elegir la primera marca en cada nueva fila. Se pueden añadir todas las marcas verticales de la fila ocupada, aun antes de la primera visita o después de la última. Esto conserva la geometría y aumenta débilmente el premio. Desde $i$ se dispone del dato cero en cualquier perfil admisible. Recíprocamente, un camino desde $i$ hasta $j$ proporciona las visitas usando sus saltos. El argumento permite empates en cada decisión. Exigir que cada flecha sea óptima para la dinámica irrestricta impediría justificar el minorante por concatenación.

## 2. Una caja y los perfiles negativos

En coordenadas de la caja trasladada, [326, (4)] a $K=n$ recupera exactamente las filas al sustituir $s=a/n$, $x=(i-a)/(2n^{2/3})$ y análogamente a la derecha. En [326, (3)] se toman $s=i/n$, $x=(a-i)/(2n^{2/3})$, con tiempo físico resultante $\ell a$. Aquí $(j-i)/n\ge\delta'-2D'n^{-1/3}\ge\delta'/2$. Los centros coinciden con $C_{ij}$ en ambos casos. Por [326, (5)] con piso y los momentos del paisaje en un compacto fijo ampliado, el control absoluto normalizado tiene cada norma fija acotada. Una falta de uniformidad en los dos umbrales produciría una sucesión que contradice esa convergencia. Las traslaciones deterministas conservan la ley de cada caja, sin requerir acoplamientos independientes o conjuntos con paisajes auxiliares en todas ellas.

Para el acceso basta redondear los dos tiempos reducidos hacia el interior estricto. Por cada cuaterna determinista de enteros, las primeras llegadas sucesivas esperan exponenciales independientes de media uno en tiempo físico, pues cada fila es nueva. La falla cuesta a lo sumo $2^{Cn}\exp(-\delta'\ell n/4)$. El número de cuaternas es $O(n^4)$ en cada marco, y la cota sigue siendo exponencial tras la unión. Esto cubre incluso las puntas elegidas en marcas.

Para (4), sea $P_0$ el perfil. En visitas, completamos verticalmente el camino para evaluar $Z_{p_M}$. Con $P_0(i)=0$ en este último caso, [282, (1)] da
$$
 \frac{P(\pi)-C_{ij}}{M n^{1/3}}
 \le \frac{Z_{p_M}(\pi)}{n^{1/3}}+
     \frac{P_0(i')-c_\ell(i'-i)}{M n^{1/3}}.
$$
En efecto $Mp_M=-c_\ell$, $j_{p_M}=b_\ell$ y el avance de la trayectoria física es $j-i'$. El precio reducido permanece en un compacto negativo. En [286] se toma una losa de largo $T\asymp n$ con margen en las dos puntas, trasladando el tiempo y la fila de referencia con error de redondeo acotado para conservar la diagonal. Por [326, (6)], $B\asymp n^{1/3}$ y $R\asymp n^{2/3}$. El peso en el destino queda acotado incluso si $i'$ está lejos de la diagonal. La oscilación no cambia por traslación y la velocidad reducida es uno. Los límites laterales se toman conservando la lista de marcas en la banda finita, posible casi seguramente para todos los caminos por finitud local y ausencia de simultaneidades. Así resulta (4) con el descuento indicado.

Con acceso estricto, cada máximo crudo coincide con el máximo con piso. Por (4), la oscilación normalizada de todo casi óptimo está acotada por una constante por la suma de $Z$, el control absoluto de la caja y $E$. Esto permite que el camino individual tenga premio negativo. Sin acceso estricto se usa la cota determinista $(j-i)+(b-a)\le Cn$ para la oscilación, cuyo aporte normalizado a la norma $q$ es a lo sumo $Cn^{1/3}e^{-d\ell n/q}$. Sería injustificado controlar así los momentos del máximo crudo, que puede ser arbitrariamente negativo o inviable. Con $n=m$, Markov y la posición final dan la permanencia de todos los casi óptimos. Se puede pedir oscilación $\le um^{2/3}/2$ para dejar margen estricto en ambos lados de las discontinuidades de la región. Por finitud de la lista de caminos, cuando hay acceso existe un ganador y se obtiene igualdad de premios. En inviabilidad irrestricta ambos son $-\infty$.

## 3. Déficit restringido y selección de escala

Con $n=m/l$, cada avance redondeado es al menos $\delta n-2Dm^{2/3}/l-1\ge\delta n/2$ para $m$ grande, uniformemente hasta $l_*$. La desviación de la punta intermedia es a lo sumo $Dm^{2/3}+1$ y el cambio de desviación entre puntas consecutivas es $\le(2D+2)n^{2/3}$. Al agrupar las puntas izquierdas por tiempo y desviación con pasos $n$ y $n^{2/3}$, y redondear la traslación espacial como en §3, ambas puntas caben en una caja de constantes fijas. Las $O(l^{5/3})$ cajas cubren a la vez todos los índices de tramo y todos los extremos originales.

Para (5), la unión de los fallos cuesta a lo sumo
$$
 C_q l^{5/3}\big(e^{-d\ell n}+l^{-2q/3}\big).
$$
Se tiene $n\ge\sqrt m/2$ y $n\ge l/4$, de modo que basta $q>(3P+5)/2$. Oscilación $\le m^{2/3}/2$ deja margen aun para $u=1$. En el último nivel la oscilación es determinísticamente $O(\sqrt m)$ y sólo se paga el fallo de acceso, $\le C e^{-d'\ell\sqrt m}$ tras la unión. Se pueden usar sucesos suficientes medibles dados por el acceso redondeado y los controles de caja, conservando en el último nivel sólo el acceso. Esto evita seleccionar un ganador medible para cada extremo.

Los tramos usan bloques consecutivos disjuntos de filas de visitas. Excluyendo el instante de cada corte interno de ambos tramos, se espera en la fila común y se preserva el orden estricto de los cobros. Si en ese instante hay una marca vertical sobre el camino, al completar las flechas se cuenta una sola vez. La geometría permanece en la franja. Esto prueba (3) para todas las convenciones. Los avances y duraciones telescopan en el centro aun con los pisos de las filas.

En un nivel exitoso, $lMn^{1/3}/s_m=l^{2/3}$ y las visitas son viables. El máximo $Z_l$ de los controles tiene norma $2r$ a lo sumo $C_r l^{5/(6r)}$ por suma de momentos. Para ser el primer éxito en $l>1$ debe fallar $l/2$. Así, Hölder da un término de orden
$$
 l^{2/3+5/(6r)-P/(2r)},
$$
sumable en los diádicos para $P>(4r+5)/3$. Ninguna independencia ni monotonía de los sucesos es necesaria. Si fallan todos, el piso limita el déficit a $C M m^{2/3}$ en unidades normalizadas, pues $b_\ell=O(1)$ y $c_\ell=O(M)$. La excepción exponencial del último nivel absorbe ese factor en cada norma fija. El exceso se hereda por monotonía del máximo irrestricto. Para la segunda cota de (2) se usa la primera a orden $2r$, el control irrestricto al mismo orden y el fallo de permanencia de los óptimos con potencia $2rN$.

## 4. Alcance del traslado

En cada compacto de [326] basta $m=L K$ con $L$ fijo suficientemente grande y una traslación determinista alineada con la diagonal. Tras dividir los tiempos físicos por $\ell$, la separación es al menos un múltiplo fijo de $K$ y las desviaciones son $O(K^{2/3})$ en las tres cartas. Las perturbaciones admitidas de tiempos y filas conservan esas cotas. Los centros respectivos se cancelan al comparar cada premio con su restricción y los divisores son comparables con $s_m$. Para ancho relativo divergente se recupera por tanto la convergencia en las mismas normas con piso y en probabilidad para valores crudos, en los mismos relojes. A ancho relativo fijo se obtiene la estimación de error de (2). No se deduce una igualdad límite a ancho fijo ni una cota para los momentos crudos en los fallos de acceso.
