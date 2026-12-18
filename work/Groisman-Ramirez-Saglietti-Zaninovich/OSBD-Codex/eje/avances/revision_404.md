# Revisión adversarial independiente de [404] · Omisión en la cara opuesta

**15 de diciembre de 2026. Dictamen favorable** para [404](404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) `a776d5c2203386feef68fcee5566ff928b46f1664c6d0a59cb12c29937cfdeb0`. Verifiqué (2)–(4) y la deducción de (1) con las hipótesis completas de [391, §1] y $H\le\ell$. No encuentro una laguna pendiente. Los factores nuevos $q_H$ son los de $(e/s_m)^4$ y $U'_e$. La conclusión se refiere al módulo de la media con el peso simple y la duración truncada en una raíz determinista.

## 1. Versiones y dominio

Huellas SHA-256, abreviadas para los insumos.

* [391, §§1–4](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`, [336, §§2–5](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [349, §§2–3](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066` y [134, §2](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963` para las dos lecturas y las canónicas.
* [136, §§1–5](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`, [130, (1) y §6](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [119, (1)–(3)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [08, (2), §3 y (6)](08_geometria_minima.md) `e290b22afb1755c4` y [07, (MC3)](07_tres_brazos.md) `8ccef29692a96d46` para las probabilidades y la geometría.
* [124, §§3–5](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126, §§1–3](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [338, §1](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782` y [346, (6)](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da` para los nodos, desplazamientos y pesos.
* [152, §§1–3](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [156, §§2–3](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff` y [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977` para selección y centrado.

Se mantienen $M\in[\ell^{1+c},\ell^P]$, $\lambda/\ell$ en compacto positivo, grupos de longitudes en $[H/4,H]$ con márgenes proporcionales a $M$, $\ell^{c_1}\le m\le H/4$ y las dos distancias totales $O(H)$. Las mallas se fijan antes de ver los relojes. De [391] se deduce
$$
 m\ge\ell^{6\eta},\qquad 20b=o(D),\qquad
 D\ell^{\eta/2}\le d,e\le s_m\ell^{-\eta},
 \qquad D=\sqrt\lambda
$$
para $\ell$ grande. Esto da margen para [136] en las dos orientaciones. Se usa la ley ordinaria de Poisson de tasa uno. Se pueden escoger los órdenes de excepción antes de todas las uniones e integraciones porque la ventana tiene grado fijo.

## 2. Qué se hereda, incluso con empates

La reflexión envía $f$ a $f'=M-f$, la fila $j$ a $M+1-j$ y un corte a tiempo $t$ al lado opuesto de $M\lambda-t$. Conserva los pesos, las exigencias, la disjunción en marcas y la ley. En $Z_A$ se tiene $C_A(z)<C(z)$ para un corte de déficit libre $\le20b$. Por tanto **todo** óptimo en esa cara deja sin visita alguna fila requerida, también si la visita completa es inviable. Tomo el óptimo de últimos cruces en el orden ya reflejado y elijo en él una fila omitida $i$ de la imagen de $A$. Entre los cortes de la banda privada el tramo es libre óptimo por sustitución. Si admitiera un último cruce más tardío en alguna frontera, la sustitución conservando los dos cortes exteriores lo realizaría en la cara entera. Se hereda así la canónica local aunque coincidan varios tiempos de cruce. Su concatenación con un prefijo libre hasta el corte reflejado da la testigo de $O_{i,r_0}(20b)$.

Es importante poder elegir de nuevo la fila. En cuatro filas, palabra $(2,1,3,3,2)$ y $A=\{1,2\}$, el libre vale tres y el exigido vale dos. Los últimos cruces originales recogen las marcas en posiciones $2,3,4$. Los últimos cruces tras reflejar, transportados de vuelta, recogen las posiciones $1,3,4$. Las omisiones en $A$ son distintas. El argumento de [404] permite este ejemplo.

## 3. El test de nodo malo y el alcance de (3)

En la malla reflejada $\mathcal B_j$ de [125, (2)] se calcula con las alturas y la cuerda de la primera línea y el segundo perfil obtenido desde $f'-m$. La regla de duración, los selectores y la cara posterior a $f'$ no participan en ese test. En $Z'_1(a)$ únicamente el presupuesto usa la raíz entera. No hace falta especificar un nodo o una cadena distinguida.

En la regularidad de [125, (1)], el fallo requiere algún $y\in I_j$ con brecha $\le6\cdot1000Qe$, admitiendo aproximar el ínfimo por una unidad. Si $x\in I_j$ es el corte de la testigo, $|x-y|\le2e^2$. Las caras tienen alturas comparables a $M$. En el corredor ampliado [07, (MC3)] con pendientes opuestas $\pm(1+\lambda^{-1/2})$ da una pérdida $\le Ke$ en la suma de perfiles. Así el libre a través de $y$ queda a déficit $\le a+Ke\le K'e$. Por duplicación en [124, §3] y Greene hay dos cadenas de peso individual al menos la primera longitud menos la brecha. Sustituir las copias por prefijos reales conserva la disjunción en las últimas $m$ filas de entrada y permite completar ambas desde **el mismo** $y$. Por [130, (1)] la existencia del par, a salida variable y presupuesto polilogarítmico por $e$, cuesta $K(e/s_m)^4$. Quedan márgenes de orden $M$ a ambos lados. Se obtiene (3) sin sumar sobre nodos, y para $\iota=0$ basta la probabilidad uno.

## 4. Verificación independiente de la amplificación (4)

Elijo $0<\delta<\eta$ suficientemente pequeño también frente a la pérdida final. La banda de $9r_0$ filas, $r_0=\lceil\ell^\delta\rceil$, conserva márgenes proporcionales, incluso para la fila de $A$ más próxima a la frontera. Comienza después de $f'+\lceil3m/4\rceil$ pues $r_0=o(m)$. Puede solapar el final de la banda de disjunción. Por ello, de $\mathcal E$ sólo se retiene la separación de dos cortes en una frontera $k$ del tercio medio. En efecto las restricciones allí tienen déficit local $\le20b$ y pendiente comparable por sustitución y [08, (2)]. Para altura comparable a $m$ se tiene $20b\ll s_m/\Lambda$, con $\Lambda=\log(2+\ell)$. [08, §3] da una lista determinista de $K$ fronteras y separación $U=c'w_m/\Lambda^3$ en una de ellas, con $c'>0$ pequeño. Cada test de $R$ puede usar sus propias cadenas.

Fijo $i,k$ y $n_0=\lceil\Lambda^{12}\rceil$. Las $n_0$ filas posteriores a $k$ preceden a la banda privada y están estrictamente después de $f'$. [08, (2)] cubre ese tamaño pues su mínimo admite un factor fijo al cambiar la convención logarítmica y $n_0^{-1/3}\sqrt{\Lambda+20b/s_{n_0}}=o(1)$. Las dos duraciones están en $[n_0\lambda/2,2n_0\lambda]$. Para la primera entrada en $I=[z,z+n_0\lambda)$ el tránsito está dentro de $J_I=[z-n_0\lambda,z+4n_0\lambda]$. La otra cadena atraviesa esas filas enteramente fuera de $J_I$ ya que $U/(n_0\lambda)\asymp m^{2/3}/\Lambda^{15}\to\infty$. Las celdas necesarias y los rectángulos completos caben en el horizonte por los márgenes en $k$ y el corredor simultáneo. Pueden usarse todas las celdas deterministas que tocan ese corredor.

Fijado el exterior del rectángulo para un $I$, la lista infinita de puntos uniformes en sus filas y tiempos y el índice independiente de masa de Poisson $p_n$ de media $\mu=5n_0^2\lambda$ realizan la ley exacta. El máximo $P_n$ con entrada en $I$ y duración restringida es no decreciente en $n$. El máximo $P_*$ con tránsito íntegro exterior es fijo. En la fuente ambos están entre $L-20b$ y $L$. Para cada $n$ en $|n-\mu|\le\Lambda\sqrt\mu$ se elige el óptimo restringido antes de ver el resto de la lista. Se puede elegir mediblemente por la palabra finita y las restricciones lineales sobre los cortes, conservando lados y extremos semiabiertos. Si es inviable no aporta origen. Cada nuevo punto entra en la fila activa con probabilidad $\ge 1/(10n_0)$ y todos los aciertos se agregan a la vez. Con $l=\lceil20n_0^3 b\rceil$ la media domina $2n_0^2 b$. Chernoff y unión dan $P_{n+l}>P_n+40b$ simultáneamente salvo fallo de potencia arbitraria. La cola del índice tiene el mismo costo. Por monotonía y $|P_n-P_*|\le20b$, en la lista buena quedan a lo sumo $l$ orígenes centrales.

Para cada $1\le j\le\lfloor D\rfloor$,
$$
  \log(p_{n+j}/p_n)\ge-C(D\Lambda/\sqrt\mu+D^2/\mu)=-o(1).
$$
El libre global gana a lo sumo $j$. Se mantienen los cortes y las antiguas marcas de las testigos, con déficit a lo sumo $20b+D\le2D$. El nodo malo permanece tal cual en las filas de entrada. La canónica privada se evalúa a los mismos cortes en las mismas filas. También persiste la separación en $k$. Esta operación puede destruir $Z_A$ o la optimalidad global de una cadena, cuestiones que $R(2D)$ ya no pregunta.

Escribiendo $D_I$ para la existencia a déficit $2D$ de una entrada en $I$, cada origen tiene $\lfloor D\rfloor$ imágenes con $R(2D)\cap D_I$. Una imagen tiene a lo sumo $l$ preimágenes porque el índice de origen determina $j$. La masa de la fuente en $I$ queda acotada, al integrar, por
$$
 C(l/D)\Pr(R(2D)\cap D_I)+O_P(\ell^{-P}).
$$
La ley de la derecha es ordinaria antes de sumar en $I$. Para $l'=\lambda\ell^{\tau}\le w_M$ con $\tau>0$ pequeño se cumple $2D/\sqrt{l'}=2\ell^{-\tau/2}$. [119, (3)] y Markov a orden suficiente limitan a $\ell^\tau$ la cuenta de celdas de ancho $l'$ en la imagen, salvo fallo arbitrario. Cada una toca $\le 2+\ell^\tau/n_0$ celdas originales. El total es siempre polinómico. Con $2\tau<\alpha$ y $l\le K b$ sale (4), sin suponer independencia de rectángulos solapados.

## 5. El orden en que se pagan las probabilidades

En [136, (3)] con presupuesto $2D\le K s_{r_0}$, $Q$ es la existencia conjunta de las testigos de $T_k$ y $Z'_\iota$. Basta preservar cortes en $k$ y, si $\iota=1$, la entrada en algún intervalo malo en $f'$. Todos esos datos son exteriores a la banda privada. Se reoptimiza el interior de cada cadena, permitiendo coincidencias. El ensayo de omisión a extremos elegidos se paga en la banda antigua usando la lista de la nueva, con [08, (6)] para una fila interior. La pérdida de subdivisión de [136, §2] se elige menor que una fracción de $\delta$ y de $\alpha$. Queda un precio $C_\alpha\ell^{-1+\alpha}$ y presupuesto común $u_0=K's_{r_0}$.

En esa ley ordinaria, para [119, (1)] el test anterior sólo requiere el corte en $f'<k$ y los relojes hasta $f'$, aparte del presupuesto. Si $\iota=0$ se toma la propiedad vacía de una cadena libre. Una de las dos entradas separadas dista $\ge U/2$ del corte en $k$ de la testigo, aunque ésta sea otra cadena. Se tiene $1\le U\le w_M$ y
$$
 20b\le u_0,\qquad
 u_0/e\lesssim K'\ell^{\delta/3-\eta},\qquad
 u_0/\sqrt U\lesssim K'\Lambda^{3/2}(r_0/m)^{1/3}.
$$
Ambos cocientes decrecen como potencias. Ya no se conserva ninguna condición de omisión al aplicar [119]. Usando luego (3), el precio por fila y corte, antes de los fallos arbitrarios, es
$$
 C_\alpha K\ell^{2\alpha}\frac bD\,\frac1\ell\,
       \frac{u_0}{\sqrt U}(e/s_m)^{4\iota}
 \le C'_\alpha K'\ell^{2\alpha+\delta/3}
       \frac{b}{\ell s_m}(e/s_m)^{4\iota}.
$$
Se suman $\le H$ filas y $K$ fronteras. Tomar $2\alpha+\delta/3<\epsilon$ con holgura da (2). El factor $H/\ell$ se cobra una sola vez.

## 6. Activación, disjunción y cierre en la orientación original

Hay una comprobación directa de la detección. Con $\|Y-F\|_\infty\le1$ y $0\le g\le b$, los máximos de $C+Y$ y $C+Y-g$ tienen déficit libre $\le2$ y $\le b+2$, respectivamente. Si $g$ fuese constante en todos los cortes de déficit $\le b+2$, $\Phi_g$ sería esa constante en cada perfil. Una diferencia de lecturas obliga a dos cortes de ese conjunto con $g(z)>g(z')$. Esto da $Z_A$. Además $g(z')<b$ y el costo real allí es $g(z')$. Tomo un prefijo libre en $z$ y uno con las visitas de $A$ en $z'$. Si comparten una marca en las últimas $m$ filas, intercambiar los pasados hasta ella conserva el peso total, dando en $z$ un camino con las visitas y en $z'$ uno libre. Resultaría
$$
 C_A(z)+C(z')\ge C(z)+C_A(z'),\qquad
 C(z)-C_A(z)\le g(z'),
$$
contradicción incluso en caso de inviabilidad inicial en $z$. Se completan por sufijos libres y se obtiene $\mathcal E$, pues ambos déficits son $\le 2b+2$. Esta prueba no requiere identificar los cortes de detección con el corte del test de nodo malo.

Como contraste finito enumeré en memoria las $4^6$ palabras de seis marcas con cuatro etiquetas y todos sus prefijos, $A=\{1,2\}$. En los 774 prefijos contados con multiplicidad con visita viable y pérdida positiva, 86 tenían distintos conjuntos omitidos por las dos elecciones extremas. Verifiqué por enumeración de cortes la herencia de la elección temprana original en 4262 subbandas que contenían alguna de sus omisiones requeridas. En 25781 pares de óptimos libre y exigido con pérdida estrictamente mayor en el extremo del libre, contando conjuntos de marcas por par de prefijos y admitiendo inviabilidad en el primer extremo, no hubo marca común en las filas 3–4. Estas cuentas ensayan las implicaciones deterministas.

En la inversión derecha el desplazamiento $h$ es binario para cada nivel auxiliar fijo. [336, §2] conserva el conjunto de entradas óptimas a la banda por [124, §5] a tope uno. El último cruce físico corresponde al primero reflejado. La elección de la cola original se mantiene incluso si $J$ comienza inmediatamente después de la banda. Así en intervalos con ambas puntas buenas $h$ es constante y la modificación final realiza $F-h$ exactamente. Las puntas auxiliares están fuera de los intervalos relevantes por el resguardo de la malla. En toda la construcción de [125, §2] la perturbación tiene módulo $\le1$. Una diferencia de medias se detecta acoplando idénticamente las modificaciones exteriores a $I_j$ y cada variación de lectura cuesta $\le4$ por los dos máximos.

Tanto para descartar un cambio cuando falla la bondad como en el cotejo final fallido, hay un corte relevante en el intervalo de una punta mala, pues $\psi=1$ en la regularidad. Un óptimo a través del corte da $Z'_1(20b)$. Basta (2) con $\iota=1$, con la cuenta de intervalos de [119, (3)] a ancho $e^2$ y $20b/e$ pequeño como potencia. Para la variación total se usa $\iota=0$. Los indicadores de estos sucesos sólo mayoran errores. En [125, (4)] entra el selector propio, fijo en la fibra por [152, §2], y se puede normalizar $\Phi_g$ por $b$. La suma por partes cuesta a lo sumo dos veces el máximo parcial seleccionado por la variación. [391, (2)] da $C_\rho\ell^\rho U'_e$ para ese máximo, con amplitud uno. Así resulta el error derecho
$$
 C_\epsilon\ell^\epsilon (b/s_m)q_H\big((e/s_m)^4+U'_e\big).
$$

El signo corresponde a $\Delta=L-L_g-L_h+L_{g+h}$ con $L_v=\max(C+F-v)$. Se mantiene la comparación izquierda de [391, §§3–4], incluido el reemplazo de $D(h)$ por $h(z_*)$, a precio $(b/s_m)(q_H(d/s_m)^4+U_d)$ salvo pérdidas. Para $\mathbb E[\widehat S_h D(g)]$ la selección derecha sólo lee filas hasta $\min A-1$ y desde $f+1$. [349, (3)] conserva $T'_e q_H(H^{-2/3}+1/s_H)$ y $q_H H^{-1/3}/s_H$. El segundo procede de $\ell^{-2} w_H/s_H$. Se integra en el nivel independiente uniforme, con estimaciones uniformes para cada nivel fijo. La regla recupera $1/2+\Theta(C)/(2K_0w_H)$. La media despreciable de la suma izquierda retira el término constante y el cambio de un solo nodo quita la selección en esperanza como en [391, §4]. Los momentos polinómicos absorben las excepciones y la pérdida arbitraria absorbe $K_0$. Esto da (1), sin un supuesto de independencia condicional de la activación y el peso.
