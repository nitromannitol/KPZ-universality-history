# Revisión adversarial de [144] · Traslado de la interacción vecina

**Dictamen favorable a (1)–(3).** Revisé [144](144_cambio_de_raiz_de_la_interaccion_vecina.md), versión e23bd0609b3fa348, con (TRm) de [02, §2] en [el tomo II](manuscrito_forma.md), versión 0cefbd61c0388144. Las hipótesis de [12, (2)] se satisfacen con $g=\ell^{-2}$. No encontré una pérdida de potencia ni un cambio ilícito de ley. Hay precisiones útiles para explicitar la viabilidad, la posición fija de la regla al recortar y el doble uso de la banda de omisiones.

## 1. Las anclas y el signo

En una caja determinista de $N$ filas, duración $N\mu$, $\mu\asymp\ell$, agregar a la regularidad de §2 la viabilidad de **todas** las filas de la caja. Su fallo cuesta a lo sumo $N e^{-\mu}$, reservando para cada fila una de las $N$ franjas sucesivas de tiempo de largo $\mu$. Esto también servirá a puntas deterministas en cada recorte de (TRm). Es necesario tenerlo en cuenta porque la convención de [117, §2] anula todos los costos en la inviabilidad de la raíz, mientras que el puntaje entre anclas se rige sólo por la existencia de los datos locales. No se incorpora la viabilidad de la raíz a la regla local.

Sean $(a,t_-)$ y $(b,t_+)$ la primera marca recogida en $I_-$ y la última en $I_+$. En la regularidad de [08, (2)] hay ambas, pues un bloque omitido de $r+1$ filas admite cortes de duración cero. Sus filas cumplen $a<i<i+1<b$ y los tiempos están estrictamente ordenados. Se usa para los cuatro máximos el intervalo de filas $[a,b]$ y los tiempos **estrictamente** entre $t_-$ y $t_+$. La escritura con cortes es desde $t_-$ por el lado que deja su marca en el prefijo hasta $t_+-$, con la marca de $t_+$ en el sufijo. Permitir nuevamente las filas $a,b$ es necesario. En particular, el máximo libre local no pierde marcas de esas filas recogidas después de la primera ancla o antes de la segunda.

Para $S\subseteq\{i,i+1\}$ llamo $L_S$ al máximo global y $P_S$ al interior sin las dos marcas. Sea $C$ el peso fijo de la canónica hasta la primera ancla y desde la segunda, incluyéndolas. Se tiene
$$
 P_\varnothing+C=L_\varnothing,\qquad
 P_S+C\le L_S,\qquad
 0\le L_\varnothing-L_S\le P_\varnothing-P_S\le K.
$$
La primera igualdad es sustitución libre. La última cota se obtiene en una banda de $O(n_0)$ filas centrada en la pareja y estrictamente entre las filas de las anclas. Por [08, (2)] tiene duración comparable con $n_0\mu$ en la canónica. La reparación de [127, §2] mueve los cortes de un libre local a lo sumo $O(n_0\log\ell)$, conserva los dos exteriores e impone todas las visitas de la banda, a costo polilogarítmico. Los tiempos admiten los dos lados en los extremos compartidos. Se deduce la viabilidad de los cuatro problemas locales y la inactividad del tope.

Si los dos puntajes difieren, alguna desigualdad $P_S+C\le L_S$ es estricta. Si un óptimo para ese $S$ toca a la canónica en una marca de $I'_-$ y otra de $I'_+$, se dejan esas marcas una vez, se conserva el interior de dicho óptimo y fuera se usa la canónica. Cada tramo canónico exterior es libre óptimo con el encuentro fijado, por sustitución. Las obligaciones quedan íntegramente en el interior, así que el nuevo peso es al menos $L_S$ y por admisibilidad es igual. Incluye las dos anclas en el exterior prescrito, contradicción. La conclusión necesaria es la unión de las dos posibilidades de disjunción, sin requerir que el mismo lado falle para todos los óptimos.

Al menos uno de los puntajes es distinto de cero. En el sistema correspondiente, global o anclado, si el signo es positivo todo óptimo sin requisitos omite las dos filas. De visitar una, el libre y ese máximo individual coincidirían y el signo sería no positivo. Si es negativo, todo óptimo que exige sólo una de las dos omite la otra, por el mismo argumento de inclusión. Esta prueba de [117, §1] necesita únicamente que los cuatro máximos sean finitos, lo que evita pedir visitas a todas las filas entre anclas. Al completar fuera con la canónica se conservan las omisiones porque ninguna fila de la pareja puede aparecer en el exterior. Los déficits respecto del libre de la raíz están acotados por $K$ por las desigualdades anteriores. Nada obliga a que estos óptimos sean las testigos de la disjunción.

## 2. Precio del ensayo y copia independiente

La banda común $B_0$ de $12n_0$ filas es determinista. Para $\ell$ grande queda entre $I'_-$ e $I'_+$ y tiene ambas filas con márgenes $\ge3n_0$. Las dos omisiones obtenidas arriba tienen testigos de déficit global $\le K\le\sqrt\mu$ y de déficit local $\le K$ en $B_0$ por sustitución. [127, §3, (2)] sólo requiere esos presupuestos para los ensayos. El valor de las anclas o las restricciones que definieron a las testigos ya se olvidan.

En particular, dada la sigma álgebra exterior $\mathcal E$ de $B_0$, se pueden usar dos celdas de la lista de entradas, con repetición, pagando a lo sumo $(Z_1+Z_2)^2$. A cada testigo le corresponde su propia ventana de llegada de longitud $K\mu$. No hace falta que coincidan. En saltos de largo al menos tres se cobra una sola llegada mediante tres gradientes por lado, con costo $K\mu\ell^{-3}$. Esto incluye la llegada única. Para dos saltos de largo dos los pares de aristas difieren en un índice, aun tratándose de vecinas. Para tiempos cercanos los reinicios comunes caben por los márgenes de duración de ambas testigos. Tras Mecke doble se aumentan los umbrales en dos. Los precios exteriores y los de los dos tercios interiores dan, con $s$ la separación de tiempos,
$$
 K\ell^{-2}\mu\int_0^\infty
     \frac{\min(1,(1+s)/\mu)}{(1+s)^2}\,ds
       =K\ell^{-2}(1+\log\mu).
$$
Para tiempos alejados bastan lecturas disjuntas y un área $K\mu^2$. Se obtiene así el ensayo $\mathcal B$ de costo condicional $\le K\ell^{-2}(Z_1+Z_2)^2$. La regularidad que da la necesidad de estos ensayos se retira en la ley original. No se aplica la segunda cota de [127, (1)] a una separación de una fila.

Sea $\widetilde L$ el máximo libre con los relojes de $B_0$ renovados. Para tránsitos de duración $v\le Cn_0\mu$, cada uno de los dos libres de $B_0$ dista de $v$ en $\le K\sqrt\mu$. Para la cota inferior basta una fila y para la superior se suman las fluctuaciones en una partición de $v$, con regularidad uniforme por fila. Se conserva el mismo lado en cada corte tanto para la parte no tocada como para el nuevo tramo. Al llevar la canónica nueva al ambiente antiguo resulta $\widetilde L\le L+K\sqrt\mu$. Las testigos antiguas de la disjunción pasan al nuevo ambiente con peso $\ge L-K-K\sqrt\mu$. Estas dos comparaciones usan [08, (2)] sólo con presupuestos cero y $K$, y las filas de $I'_\pm$ quedan intactas. El evento necesario en la copia es la existencia de alguna pareja disjunta con déficit $\le K'\sqrt\mu$, olvidando por completo las omisiones y anclas del ambiente original.

Si $E'$ denota este evento para un bloque fijo, fuera del error conjunto se cobra la intersección de $\mathcal B$ y $E'$. Para $T=\{Z_1+Z_2\le\ell^\theta\}\in\mathcal E$,
$$
 \Pr(T\cap\mathcal B\cap E')=
 \mathbb E[\mathbf1_T\Pr(\mathcal B\mid\mathcal E)\Pr(E'\mid\mathcal E)]
 \le K\ell^{-2+2\theta}\Pr(E').
$$
Se usa la independencia condicional sólo después de retirar toda condición conjunta sobre caminos o regularidad. El complemento de $T$ cuesta cualquier potencia eligiendo el momento de las listas en función de $\theta$ y el grado deseado. En [119, (2)] con test seguro se tiene $h=|I'_\pm|\asymp r$, fronteras con márgenes de proporción fija, y $K'\sqrt\mu/s_h\lesssim K''r^{-1/3}$, menor que una potencia negativa fija de $\ell$. El precio de $E'$ es por tanto $\le K r^{-1/3}$ en la ley marginal ordinaria de la copia. Sumando las dos opciones y usando la cota $K$ en el acierto y momentos polinómicos en la excepción se obtiene (3) con $2\theta<\epsilon$, reservando holgura para los logaritmos.

## 3. De (TRm) a [12, (G)]

En la banda de $9r$ el soporte fijo
$$
 J_*=[i-2r,i+1+2r]
$$
tiene márgenes $\ge2r$ a ambos lados para $r$ grande. En [02, §2, (TRm)] se puede tomar por ejemplo $\alpha=1/5$. Las celdas de [12, (G)] tienen ancho $\le w_r\le w_{9r}$ y diferencia de centros $9r\lambda+O_{\log}(w_{9r})$. Se aplica (TRm) al **módulo** del puntaje truncado. Se mantienen fijos los índices de la pareja dentro de la banda original, las cuatro bandas de anclas y prueba, el radio $r$, el tope $\ell$ y la alternativa de cero. En particular no se vuelve a centrar la pareja al quitar filas de un extremo. Sólo se leen para el puntaje las marcas canónicas en $I_\pm$ y los relojes de $J_*$ entre anclas. Las franjas $I'_\pm$ se usan para la demostración.

Con los dos lados de cada salto ordenados, los últimos cruces de un óptimo libre canónico son hereditarios por sustitución. Restringir entre cortes de la canónica da las mismas marcas que optimizar canónicamente en esa banda con ambos extremos fijados. Esto incluye entradas justo anteriores a una marca y salidas que toman la marca de la punta. Entre los dos encuentros del caso de éxito de (TRm) se conservan las marcas del soporte, y en el fallo se conservan al recortar. Conservar esas marcas fija la identidad y el lado de lectura de las anclas, o su ausencia. Las marcas interiores disponibles para la optimización siguen siendo las mismas. La definición usa sólo una lista finita en cada ventana acotada y el orden de los cortes respecto de sus puntos. El supremo es medible. A duración nula no caben ambas anclas y el valor de [12] es cero. La regla es invariante por traslación temporal. El $n_0$ de la demostración puede variar entre cajas sin variar la regla.

Cada caja determinista de la derecha de (TRm) tiene altura $N\asymp r$ y pendiente $\mu$ con $\mu/\lambda=1+O_{\log}(r^{-1/3})$. En ella siguen siendo interiores $J_*$ y $I'_\pm$. La prueba de (3) sólo usa esos márgenes y $r\ge\ell^{1+c}$. Se puede repetir sin exigir $N\ge r\ell^{c'}$, condición reservada para el retardo de [12]. En particular [127, (1)] se aplica al intervalo de **dos filas** en esta caja, incluso si $N>\ell^{3/2}$. Se obtiene
$$
 \mathbb E|\widehat Z_i|\le \mathbb E|Z_i|+
      \mathbb E|\widehat Z_i-Z_i|\le C_{\epsilon'}\ell^{-2+\epsilon'}.
$$
También bastaría aquí la sola implicación de $\widehat Z_i\ne0$ a los ensayos de omisión del §2 de este informe. Tomando $\epsilon'<\epsilon$ en los vértices, (TRm) permite absorber los logaritmos y da (G) en la ley de las solas filas de la banda. Este argumento no evalúa una media puntual condicionando a la selección de los cortes.

## 4. Comparar las dos medias

En cada raíz, si $f$ precede a la primera fila de $B$, se tiene $f,M-f-9r\gtrsim M$ por los márgenes de la pareja y $r/M\le\ell^{-c'}$. Basta $m=\lfloor f/2\rfloor$ en [12, (2)], con $m\ge r\ell^{c'/2}$ para $\ell$ grande. Se toma el test constante. Al identificar las dos bandas por traslación de filas, la regla incluye la misma posición relativa $\lfloor9r/2\rfloor$. Se usa el mismo grado de ventana, el mismo ancho auxiliar $R$ de [12, §2], el traslado $\lambda_0=\lambda$ y un único horizonte $U_\infty$ suficiente para ambas raíces. Por [12, §3] la ley de referencia es idéntica. No se necesita su estimación de variación en la pendiente.

La suma de los dos precios de [12, (2)] es a lo sumo $C_\epsilon\ell^{-2+\epsilon}(r/(M\wedge M'))^{1/3}$. Las dos comparaciones locales (3) agregan $C_\epsilon\ell^{-2+\epsilon}r^{-1/3}$. Esto da (1) para la diferencia de esperanzas en raíces deterministas, uniformemente en las posiciones y en el compacto de pendientes. Al promediar sobre las $R-1$ parejas de [142, (3)] con divisor $R$, se paga además $R^{-1}|\mathbb E_{M'}Z_{i'}|\le C_\epsilon R^{-1}\ell^{-2+\epsilon}$. Para $r=\lceil\ell^{9/8}\rceil$ los exponentes de ganancia son $3/8$ y $(77/50-9/8)/3=83/600$, y $R^{-1}=O(\ell^{-1.53})$. Se obtiene (2) con el signo indicado.

## 5. Ensayo finito de las implicaciones entre anclas

Como búsqueda independiente de contraejemplos usé programación dinámica sobre 12000 palabras aleatorias viables con 18 filas, $r=2$, pareja $9,10$, conservando los cuatro máximos y los encuentros en las filas 8 y 11. En 11929 casos hubo anclas y se podían realizar ambas visitas entre ellas. En cinco hubo discrepancia global y local. Para cada exigencia con pérdida estricta verifiqué que ningún óptimo global encontraba a la canónica en los dos bloques. También comprobé la herencia del tramo libre y los signos de las omisiones. En 14 casos prohibir volver a utilizar las filas de las anclas alteró la diferencia mixta aun manteniendo viables los cuatro máximos restringidos. Esto ilustra la importancia de la convención correcta del §2 de la nota. El ensayo no aporta estimaciones de probabilidad asintóticas.
