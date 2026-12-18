# Revisión adversarial de [181] · Sustitución de los relojes centrales

**13 de diciembre de 2026. Dictamen favorable.** Revisé [181](181_estabilidad_media_de_todas_las_cajas.md), versión 062106855c96, tomando como entrada [180](180_error_medio_en_todas_las_posiciones_de_corte.md), versión dec7cc6b69df, en especial (2) y (3). Se obtiene (2) de [181] para las familias deterministas allí indicadas, con los mismos apoyos fijos de [170, §1] en ambos campos. La independencia adicional se cumple para la copia exacta en (1) y sublistas prefijadas con la separación requerida. No encontré una laguna.

## 1. Bordes de la partición y fila cero

De los pisos resulta $k/B-1\le j-i\le2Bk+1$, así que $j-i\ge50H$ para $n$ grande. Tenemos $q>K/(2\Lambda^6)$, $H>K/(200B)$ y $2q\le H$. Tras descartar las intersecciones vacías hay al menos cincuenta piezas antes de unir. Sólo las dos extremas pueden ser incompletas y sus vecinas interiores son completas y distintas. Una punta que coincide con un corte no genera una pieza de altura cero.

La banda central es $(-q,q]$, de altura $2q$. La fila $-q$ pertenece a $(-2q,-q]$, la fila $q$ a la central y la fila cero sólo se usa si $i<0\le j$. Una intersección parcial con la central en una punta se une a una banda completa de $q$ filas. Si la central está completa, a lo sumo absorbe una parte de una vecina de $q$ filas. En todos los casos hay a lo sumo una pieza central y, si existe, su altura está entre $q$ y $3q$. Puede aparecer aunque no se use la fila cero, por ejemplo si $i=0$.

En las demás piezas, $m$ es la menor altura **original** involucrada, antes de cortar. La altura efectiva está entre $m$ y $3m$ porque se conserva al menos una banda completa y las dos alturas originales posibles difieren por un factor a lo sumo dos. Cada fila de $(m,2m]$ o $(-2m,-m]$ tiene módulo entre $m$ y $2m$. En las bandas exteriores de altura $H$ el módulo es al menos $H$. Si interviene una de éstas, $m\ge H/2$ y $|r|\le (2B+1)K\le400B(2B+1)m$. Así sirve por ejemplo $C_0=400B(2B+1)$ en [180, (1)], también al unir piezas a ambos lados de los niveles $\pm H$. Todas las etiquetas están en el rango diádico permitido.

Cada pieza no central se asigna a una de sus bandas originales de altura $m$. Estas asignaciones son distintas. Para $m<H$ hay a lo sumo dos bandas de altura $m$ fuera de la central. Para $m=H$ hay $O_B(K/H+1)=O_B(1)$ en las filas consultadas. Esto justifica la multiplicidad de (4) y (6). Si se usa alguna fila de módulo $\le\delta K$, la pieza es central o cumple $m\le\delta K$, incluso cuando la fila está justo en el borde de la zona sustituida.

## 2. Controles simultáneos y centro de la pieza central

En cada consulta la pendiente efectiva es $\ell_k(1+O_B(k^{-1/3}))$ por [58, (1)]. Los datos caben en ventanas de grado fijo en $\ell\ge n^{1-b}$. Tomando [167, (1)] y [168, (4)] para los $J+1$ sistemas por su ley marginal, con el exponente aumentado, se cubren simultáneamente las consultas y todos los cortes de todos los óptimos. La desviación respecto de la recta por las puntas en un prefijo de $h$ filas es a lo sumo $C_A\ell(\Lambda^{1/3}h^{2/3}+\Lambda)$, con $h\le2Bk+1$. Para una marca se usan los cortes vecinos y se paga a lo sumo otra fila de diferencia entre niveles. Como la recta se separa de $r\ell_k$ a lo sumo en $Bw_k$, basta un $M$ fijo independiente de la región de copia. La afirmación sobre las marcas en [181, §2] se refiere a las que toman los óptimos.

Para comprobar (3) sin la hipótesis anular, sea $h\in[q,4q]$ la altura de la pieza central, $x',y'$ sus posiciones y $\lambda=\ell_k$. En unidades de $h$ escribimos $z=(y'-x')(k/h)^{2/3}$, de módulo $O_M(\Lambda^{13/3})$. La pendiente efectiva es $\mu=\lambda(1+2h^{-1/3}z)$ y sigue siendo comparable con $\ell$. En [64, (2)] tomamos precisión $H_*> \nu+1$ con $h\le\lambda^\nu$. En unidades $\sqrt\lambda h^{1/3}$ la pérdida al pasar a la tangente es
$$
 \frac{h[g(\lambda)+b_\lambda(\mu-\lambda)-g(\mu)]}
      {\sqrt\lambda h^{1/3}}
 =\frac{4z^2}{(1+\sqrt{\mu/\lambda})^2}
   +O\big(\lambda^{-\gamma}(z^2+h^{2/3}\lambda^{-2H_*})\big)
 =z^2+o(1).
$$
El cambio de denominador cuesta $O(|z|^3h^{-1/3})=o(1)$. Multiplicar por $(h/k)^{1/3}$ da precisamente la parábola que se suma en el residuo. El error de [167, (1)] queda en $O_A(\Lambda^{2/3}(q/K)^{1/3})=O_A(\Lambda^{-4/3})$. Así se cubren también las piezas centrales con una punta móvil o que atraviesan cero.

Para cualquier pieza, $h\ge q$, de modo que con posiciones de módulo $\le4M\Lambda^{1/3}$ el cambio relativo en la duración por fila es $O_M(\Lambda^{19/3}K^{-1/3})=o(1)$. Las secuencias de cortes consideradas tienen tiempos físicos estrictamente ordenados. La viabilidad simultánea resulta de la cuenta anterior y [180, (3)]. En particular no se usa la sustitución por cero de [170, §1] al componer.

## 3. Energía y selección de los índices

La tangente es aditiva por [58, (1)]. Cada valor óptimo de pieza es menos su energía más el residuo de [180, §1]. Al sumar errores absolutos, la multiplicidad anterior da (4). La concatenación y la optimalidad de cada pieza heredada se justifican por [44, (2)], aun si hay marcas en las puntas cerradas. La recta que une los extremos tiene energía $(y-x)^2/((j-i)/k)\le16B^3$. Si el primer radio cubriente es $R>R_0$, algún corte dista de $x$ más de $R/2-B\ge R/4$. Cauchy–Schwarz en el prefijo hasta él da energía al menos $R^2/(16(2B+1))$. Al comparar con la recta,
$$
  2C_B E_k(1,R)\ge R^2/(16(2B+1))-16B^3-O_A(\Lambda^{-4/3}).
$$
Se obtiene (5) para $R_0$ grande. Un solo corte infractor de cualquier consulta u óptimo obliga a esa desigualdad para algún radio. No se suma sobre consultas.

El primer radio de la lista por encima de $M\Lambda^{1/3}$ es a lo sumo $2M\Lambda^{1/3}$ eventualmente. Se usa [180, (2)] en ambas familias con $C_1=4M$, $D=1$ y $J\ge\Lambda^2$. Entonces la media de $E_k(1,R)$ está acotada por $C_A((1+\log R)^{2/3}+R^{1/3}+\Lambda^{-4/9})$. Dividir por el umbral de (5) y sumar en los radios y sistemas deja la serie convergente de §3. Se fija $R_0$ después de sus constantes para que el total sea $\le\xi/2$. La simultaneidad en los radios viene de [180] y sólo se extiende la suma de mayorantes escalares al infinito.

## 4. Reemplazo, orden de elección e independencia

En los índices restantes se conserva exactamente cada pieza que sólo usa filas de módulo $>\delta K$, puesto que sus marcas están en (1) y $|r|\le(2B+1)K$. Para cada otra pieza se usa un óptimo del destino a las mismas puntas. Ambos óptimos de pieza tienen el mismo centro y energía, así que la diferencia de valores es la diferencia de los residuos. Las marcas retenidas pertenecen al sistema de destino, donde no hay empates de tiempo entre filas distintas. Por eso se puede concatenar aunque el corte dependa del sistema de partida. Se aplica el argumento en los dos sentidos. La cota (6) es simultánea y $\widetilde E_k$ representa aquí la suma de [180, §1] en el segundo sistema.

Se promedia el lado derecho no negativo de (6) sobre la lista completa, sin condicionar en los índices retenidos. Con $J\ge C\Lambda^2$ los últimos dos términos de [180, (2)] están acotados por $(R_0/C)^{1/3}$ y $\delta^{1/9}C^{-2/3}\Lambda^{-4/9}$. Los exponentes de fallo y grados se fijan al comienzo. Tras fijar $M,C_0,C_1$ y las constantes de [180] se elige $R_0$, luego $\delta$, luego $C\ge1$ y finalmente el umbral de $n$. Las cotas son uniformes respecto de las regiones deterministas elegidas. La media $\le\xi^2/2$ agrega a lo sumo $\xi J/2$ excepciones. La unión de eventos sólo usa sumas de probabilidades, sin necesidad de independencia entre los dos sistemas.

Si la región conservada es exactamente (1), en una fila común la distancia de centros excede $\delta\ell|k-k'|/4$, también para filas negativas. La suma de radios es a lo sumo $4M\ell K^{2/3}\Lambda^{1/3}$. Sirve $C'>16M/\delta$. La disjunción de las restricciones originales y los relojes privados independientes dan independencia de los sistemas completos de esa sublista antes del acierto. La prueba de (2) permite regiones deterministas mayores, sin extenderles esta última conclusión ni afirmar independencia después de seleccionar índices con los relojes.
