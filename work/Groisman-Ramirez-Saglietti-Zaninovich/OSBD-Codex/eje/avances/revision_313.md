# Revisión adversarial de [313] · Conexiones con una punta prescrita

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [313](313_conexiones_desde_cualquiera_de_las_puntas.md), SHA-256 6ae1999541102057b3bacd09c47aeaa350ab27aac1a5a2833928cf8e4c023615. Se sostienen (1)–(3) con la ley ordinaria, para cada losa y marco deterministas, uniformemente en su traslación. El mismo control admite elegir después de observar los relojes el subintervalo, las caras de ambos cortes, la orientación y la fila prescrita. La otra fila queda libre en (2). No encontré un error en las estimaciones. En §4 detallo una precisión de medibilidad para los dominios de (3) con bordes incluidos.

## 1. Entradas y cota para toda trayectoria

Cotejé [208, (3)–(4)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd, [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md), 3d1fa026e6cc9e0e, [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 4357eff51d482a00, [286, (1) y §§3–4](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), e6572efdd3fd8256, [287, §1](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), a4f395a2b61a147b, [288, (1)–(2) y §4](288_compacidad_del_campo_con_escala_de_radio_finito.md), 3b68188679ed1aad, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, y [312, §1](312_reunion_y_premios_con_precision_prescrita.md), dc5c2156690227fc. De la línea a densidad fija consulté en lectura [24, líneas 5–19 y 67](../../avances/auditoria_kpz/prueba/24_tramos.md), 8ea7d4b777fcd539, y [su revisión, línea 57](../../avances/auditoria_kpz/lecturas/multiescala.md), 89dba1964f47de10. El argumento de suma final coincide. La cota de conexión y sus constantes en estas unidades salen de [286] y [288], sin presuponer la conexión de [313] en la prueba del campo.

Con $p=r(M^{-2})/M$, $c'=1$ y $j=v(Mp)$, un tramo entre épocas reducidas $u,v$ tiene premio
$$
 Z=\frac{H(\pi)}{M}+p\Delta i-Mj(v-u).
$$
El peso de [286] usa la posición dividida por $R$. En [313] la posición $x$ está en filas y el peso es $(1+|x|/R)^\xi$. El cambio a $\xi=1/40$ sólo modifica la suma sobre índices en [286, §4], que sigue convergiendo a orden mayor que $100$ y $1/\xi$. La absorción del término en $D^\xi$ conserva una fracción fija de la penalización, pues $\delta\le2$ y $\xi<1$. Aumentar el orden previo para la potencia del control da (1) para ambas puntas. Una traslación fraccionaria del marco se absorbe en una fila de error.

Las caras se ordenan cronológicamente, con la izquierda antes de la derecha de una misma marca. En duración cero hay a lo sumo una marca y un avance, casi seguramente en todo el sistema. En particular $Z\le 1/M$ y $D\le1/R$. Tanto $1/(MB)$ como $T^\theta/R$ son $O(T^{-1/4})$ por $B\ge dT^\theta$. Así se incluye también este caso en (1).

## 2. Campo con piso y elección de la fila libre

Sea $u_0$ el comienzo del bloque determinista de longitud a lo sumo $2h$ y $b$ la traslación, con transversal $i-u-b$. En la punta libre de época $w$ se redondea $w+b+(a+1/2)R_h$ al entero más próximo. Esto sirve para la punta inicial libre tanto como para la final. En la consulta de duración $s\in[h/2,h]$ el avance en el sentido del tiempo vale $s+O(R_h+1)$ y es positivo para $h$ grande, pues $R_h=O(h^{2\Theta})$ con $2\Theta<1$.

Tomando $n$ entero más próximo a $u_0+b+(a+1/2)R_h$, la fila $i$ de cualquiera de las puntas a tiempo $w$ queda representada en [288, (1)] tras trasladar en $n,u_0$ mediante
$$
    t=(w-u_0)/h,\qquad z=\frac{i-n-(w-u_0)}{2R_h}.
$$
En efecto $\lfloor ht+2R_h z\rfloor=i-n$. Ambas coordenadas espaciales están acotadas por una constante absoluta, los dos tiempos pertenecen a $[0,2]$ y su separación es al menos $1/2$. Se usa un único compacto ligeramente mayor, por ejemplo con separación mínima $1/3$. La traslación es determinista para cada bloque y celda. No se suman probabilidades por pares dentro del compacto.

La norma del supremo del campo crudo en ese compacto se obtiene sumando las dos cotas de [288, (2)]. El piso se aplica a $H$ antes de centrar. En acceso se tiene $H^+=H$, por lo que $P$ domina el premio de la pareja propuesta. El evento $E$ de algún fallo de acceso se domina por el fallo de [288], de probabilidad $\le C\exp(-dM^2h)$. El campo con piso por sí solo no daría este último paso.

En el paso a las caras se mantienen fijas ambas filas, aun cuando se hubieran calculado por redondeo. Se aproximan los tiempos desde los lados pedidos en el compacto ampliado. Las listas entre dos filas fijas sólo consultan las filas intermedias, con finitas marcas en la ventana ampliada. Por ello se estabilizan tanto el acceso como los premios sin centro. La ampliación sirve para la estimación de ley. El máximo $P$ sólo consulta el bloque original. Las fronteras temporales deterministas están libres de marcas casi seguramente en todas las filas.

## 3. Resguardo vertical sin pérdida en $M$

El tramo vertical de la fila prescrita cobra todas sus marcas incluidas entre los cortes. Es admisible en las dos orientaciones. Si $N_i(t)$ cuenta desde $u_0$ hasta $u_0+t$ y $L_i(t)=N_i(t)-M^2t$, se tiene, tomando los valores laterales correspondientes,
$$
 Z_{\rm vert}=\frac{L_i(v-u_0)-L_i(u-u_0)}M-V_M(p)(v-u).
$$
Por [208] y [282], $V_M(p)=M(G(M^{-2})-1)+r/M=2+p+O(M^{-3})$ es uniformemente acotado. Esta cancelación es esencial para $h$ acotado.

Por la desigualdad maximal y los momentos centrados de Poisson a media $2M^2h\ge1$,
$$
 \left\|\sup_{0\le t\le 2h}|L_i(t)|/M\right\|_{2q}\le C_q\sqrt h,\qquad q\ge1.
$$
El supremo controla también todos los límites izquierdos. El conjunto determinista de filas prescritas al barrer el bloque tiene tamaño $\le 2h+R_h+2=O(h)$, aun para $|a|$ arbitrario. Así, para $A$ el máximo del módulo de los premios verticales en todas esas filas y subintervalos,
$$
    \|A\|_{2q}\le C_q\left(h^{1/2+1/(2q)}+h\right)\le C'_q h,
    \qquad
    \|\mathbf 1_E A/B_h\|_q
    \le C_q(h/B_h)\exp(-dM^2h/(2q)).
$$
La segunda estimación no requiere independencia. Para $1\le h\le h_q$, donde $h_q$ incluye el umbral del compacto para la norma pedida, basta la primera y $B_h\ge B_0$. También cubre duraciones menores que $h/2$, incluso un tramo limitado por las caras de una sola marca. Esto prueba (3) con el mismo funcional $P$ para todos los órdenes.

## 4. Precisión sobre la medibilidad

Para una fila inicial fija, los alcances derechos de todos los subintervalos se dominan extendiendo verticalmente al comienzo del bloque y avanzando por primeras llegadas en filas sucesivas. Para la fila final fija se extiende al final y se retrocede por las últimas marcas disponibles. En ambos recorridos los tiempos de espera sucesivos son exponenciales independientes en filas distintas, luego la cantidad de avances es finita casi seguramente. En una celda hay sólo las $O(h)$ filas prescritas de §3. Por tanto las consultas en el bloque se estabilizan al agotar por franjas finitas deterministas. Esto justifica la existencia del máximo con una punta libre y conserva la medibilidad en los relojes del bloque.

Para (3) conviene explicitar el argumento de [288, final del §4]. Un supremo restringido directamente a parejas racionales podría perder el borde, por ejemplo en un bloque de duración exactamente $h/2$ con extremos irracionales. En una franja finita se separan las épocas de cada corte en intervalos abiertos entre marcas y en caras individuales, incluyendo los bordes del bloque. A fila prescrita fija, en cada pieza las listas admisibles son constantes y sólo varía el centro temporal en $P$. Para verificar que el supremo excede un umbral racional se imponen las restricciones de duración, celda, pieza y umbral. Son desigualdades afines en las épocas, con coeficientes medibles. Se agotan las estrictas por márgenes cerrados $1/n$ y se minimiza el máximo de las violaciones en el cuadrado compacto del bloque. Este mínimo es medible por continuidad y densidad de una lista determinista numerable en el cuadrado. Se toma cero para el supremo positivo vacío y se pasa al límite por estabilización. Así quedan incluidos los bordes de (3).

Para (1)–(2) se puede usar directamente la aproximación lateral sin restricciones de celda o duración de nivel. En una franja finita y a lista fija, $D$ es la diferencia de máximo y mínimo de una lista finita de posiciones que incluye las dos caras de cada salto y las puntas del tramo. Es continua en los tiempos dentro de la pieza correspondiente. Para el control mínimo de (2) se toma el mínimo del cociente requerido entre los caminos de una consulta, antes del supremo sobre consultas. El mínimo se alcanza. Este orden evita exigir una selección conjunta de testigos. La unión sobre filas prescritas y las dos orientaciones es numerable.

## 5. Todas las escalas y signos

Los bloques con origen $mh$ y fin $\min((m+2)h,T)$ para $0\le m<T/h$ cubren cada intervalo de duración a lo sumo $h$ dentro de alguno de ellos, también el corte final degenerado. Con $h=T2^{-l}$ hay $2^l$ bloques. El menor $h\ge s$ de la lista cumple $h/T\asymp(1+s)/T$ y $s>h/2$ salvo en el último nivel, donde $1\le h<2$. Para cualquier norma $q$ se elige $m_0>\max(q,100,1/\xi)$ y se usa (3) a ese orden. La suma de momentos de los controles ponderados está dominada por
$$
 C_{m_0}\sum_{l\ge0}2^{l(1-m_0/100)}
                  \sum_{a\in\mathbb Z}(1+|a|)^{-m_0\xi}<\infty.
$$
Se permite solapamiento de bloques y elección adaptativa de la consulta. Por [307, (1)], $B_h/B\le C(h/T)^\theta$ y $1+|a|\le C(1+|x|/R)(T/h)^{2\Theta}$. La potencia que queda es $8/25-1/100-2(7/20)/40=117/400>1/4$.

En cualquier realizador de $P$, el piso obtenido da $-Z/B\le W'\delta^{1/4}(1+|x|/R)^\xi$. Con la misma punta en (1), la suma de dos veces esta cota y una vez (1) da exactamente el signo de (2) y conserva $k$. Basta tomar $W_T\ge1$ dominando $2W'+W_{(1)}$. Su ley satisface las cotas a cada orden fijo para $M$ suficientemente grande según ese orden, sin relación adicional con $T$. El resultado no exige un único evento uniforme en todas las traslaciones elegidas con el ambiente.
