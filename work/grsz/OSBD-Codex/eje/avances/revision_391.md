# Revisión adversarial independiente de [391] · Precio de la duración

**15 de diciembre de 2026. Dictamen favorable.** Verifiqué (1) y (2) de [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md), SHA-256 `00309d75ff44922f775997bfc9bbca04bb4503be064163b93aa1897e8511c965`. No encuentro una brecha que requiera reparar la prueba. La conclusión de (1) es sobre el módulo de la media en la raíz determinista, con la duración truncada y el peso simple original. La estimación de (2) es para sumas parciales seleccionadas con signo, para cada umbral determinista de la regla derecha.

## 1. Insumos y dominio

Cotejé estas versiones locales, indicadas por los primeros 16 dígitos de SHA-256.

* [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`.
* [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`.
* [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [151](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [155](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`.
* [03](03_puente_todas_las_escalas.md) `b8acf0e67e56bfe0`, [07](07_tres_brazos.md) `8ccef29692a96d46`, [08](08_geometria_minima.md) `e290b22afb1755c4`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`.

Se mantienen las hipótesis de [152, §1] por [336, §1] y [349, §1]. En particular $\ell^{1+c}\le M\le\ell^P$, $\lambda/\ell$ en un compacto positivo, $\ell^{c_1}\le m\le H/4$, $m\le\ell^{6/5}$ y $H\le\min(M\ell^{-c_2},\ell^{2-\zeta})$. Los márgenes de los dos grupos son proporcionales a $M$. Se usa la ley ordinaria de las filas independientes de tasa uno, con todos los datos de la caja y de las mallas fijados antes de mirar los relojes. Al reflejar las filas y el tiempo, la frontera pasa de $f$ a $M-f$ y cada tiempo $z$ a $M\lambda-z$ con el lado opuesto. Los dos corredores y sus ampliaciones conservan márgenes. El tamaño retirado al elegir la lista es $\max J-f$ o $f+1-\min A$, en ambos casos comparable a $H$.

Pongo $a_0=d$ o $e$. La separación de [391] da $m\ge\ell^{6\eta}$, $a_0^2/w_H\le\ell^{-2\eta}$ y $20b/a_0\le20\ell^{-\eta}$. También $20b/s_m$ decrece con margen de potencia. Se puede reducir el exponente fijo para absorber constantes, en particular para usar $\sqrt{\lambda}$ en [136] y para pasar a mallas dobles en [338]. Con $H>\ell$ se conservan los cargos y las cotas en las dos fronteras de [126] con [138, §1], en especial la cota inferior en $f-m$ para la lectura reflejada.

## 2. Las condiciones de [346, (6)] en las dos caras

**Izquierda.** Si $a$ es el cargo de $A$, se tiene $0\le a\le B-b$. El valor $g=[C-C_A-a]_b$ queda determinado por $\min(B,C-C_A)$ incluso en inviabilidad de esa cara. Como $A\subseteq[1,f-m]$, [124, (3) y (6)] lo conserva en todos los cortes de una fibra buena y lo hace constante en cualquier intervalo con brecha $>B$. Si $B>2b$ se usa expresamente la variante del final de las hipótesis de [338, §1]. La condición $B\le a_0\ell^{-\eta}$ basta también al subir el paso.

**Derecha.** Para $u$ fijo, la regla $h$ lee la canónica libre del sufijo. En la cara reflejada pongo $r=M-f$, $k=r-m$, y denoto por $C_i^*$ sus perfiles. A una salida $t$ corresponde el conjunto de entradas
$$
 \mathcal S(t)=\{s\le t: C_k^*(s)+L^*_{k+1:r}(s,t)=C_r^*(t)\}.
$$
Para cada $s$, pedir entrada exclusivamente en ese corte en [124, §5] y truncar el déficit a uno da cero exactamente en $\mathcal S(t)$. Si $s>t$ es inviable. Esto cubre también $s=t$ y los dos lados. Al comparar dos realizaciones se alinean sus marcas físicas en una lista común, insertando los tiempos consultados como instantes vacíos cuando corresponda. La propiedad determinista vale para todo par de cortes. Así se evita confundir el ordinal cambiante de una marca con el tiempo del cruce.

En la fibra buena el margen $3\cdot1000Qa_0$ de [125, §3] excede el tope más dos, y lo mismo sucede en los niveles mayores. Son comunes todos los conjuntos $\mathcal S(t)$ y los relojes hasta $k$ reflejado. Se usa el **menor** $s$ reflejado, último en la orientación física. La canónica en las filas originales posteriores a $f+m$ queda determinada desde ese cruce por herencia. Si $\min J=f+m+1$, la propia entrada de $J$ ya es ese cruce. La otra frontera sigue determinada, aun si hay filas con duración cero. En una sola realización [124, (6)] conserva las mismas respuestas a lo largo de todo intervalo de salidas con brecha $>1$. Se obtienen la invariancia de la función completa en la fibra y la constancia local de $h$ exigidas por [338]. La elección en huecos y extremos de meseta se hace en una lista finita con sus dos lados.

Las construcciones de $g,h$ son independientes del paso. Los ceros auxiliares en las puntas de [125] sólo completan el vector de desplazamientos. La ampliación usada para [338] evalúa la regla real en los vecinos añadidos, sin cambiar los pesos interiores, que en [125, (3)] sólo consultan el desplazamiento propio. En particular ni la bondad, ni $\psi$, ni el cociente binomial para $h_j$ cambian al tomar tope uno para los pesos derechos. Para la identidad de [125, (4)] con $\Phi_g$ se puede normalizar el funcional por $b$ y recuperar después ese factor en los errores arbitrarios.

**Escalas y selección.** Para amplitud $b_0=b$ o $1$ y paso temporal $a^2$ en la iteración, el precio de soporte de [346] es $O_\rho(\ell^\rho w_H/w_m)$. El tope del resto lineal de [338] es por tanto, salvo pérdidas,
$$
 (b_0/a)\sqrt{w_H/w_m}=T_a\,a/s_m,
 \qquad T_a=b_0s_H/a^2.
$$
Absorbe $b_0/a$ de las puntas. El precio cuadrático es $T_a^2$. Al duplicar el paso temporal, estos dos términos decrecen respectivamente en razón $2^{-1/2}$ y $1/4$. La última malla $a_*\asymp s_m\ell^{-\eta'/2}$ con un margen permitido $\eta'>0$ da $T_{a_*}/T_{a_0}\le2\ell^{\eta'}(a_0/s_m)^2\le2a_0/s_m$. Se pueden elegir a la vez los polilogaritmos para los corredores ampliados y los niveles deterministas, con margen reducido en [337] y [346]. Esto verifica los dos usos de [346, (6)].

En [152, §2] cada celda asignada aporta un segmento de a lo sumo $2+w_H/a_0^2$ índices, también al intersectarlo con un prefijo de malla. Se usa la cota simultánea en segmentos antes de seleccionar las $O_\rho(\ell^\rho)$ celdas. El selector propio de cada nodo es fijo en su fibra porque consulta el perfil en puntos exteriores a su intervalo. No se necesita conservar los demás selectores. Se obtiene [391, (2)] con $U_d$ y $U'_e$, eligiendo pérdidas menores al principio. Las constantes son uniformes para cada $u$ fijo porque la prueba sólo usa el tope uno y las dos invariancias. No hace falta un evento simultáneo en $u$.

## 3. La media mixta, los nodos malos y una sola activación

Escribo $L_v=\max(C+F-v)$ y $L=L_0$. En las dos orientaciones se compara la misma cantidad
$$
 \Delta=L-L_g-L_h+L_{g+h}
       =\Phi_h(C)-\Phi_h(C-g)=\Phi_g(F)-\Phi_g(F-h).
$$
El signo es el que corresponde a restar el desplazamiento y pasar del reparto $a_j$ al reparto $a_j-g_j$ o $a_j-h_j$ en [125]. Se procede en dos identidades separadas. La otra cara se mantiene fija en cada una.

Toda lectura sólo usa máximos con déficit libre $\le4b$. En la primera orientación $0\le\Phi_h\le1$. Si dos lecturas difieren, $h$ toma ambos valores entre cortes relevantes. Sus sufijos canónicos difieren en duración en $J$. Una marca común en las primeras $m$ filas del sufijo obliga al mismo resto después de ella, incluido el último cruce de su propia fila. Incluso si esa fila es $f+m$, fija la primera frontera posible de $J$. Completando por los prefijos libres se tiene la disjunción derecha $\mathcal E$ a déficit $20b$ de [136]. En particular la detección no consulta una visita en $J$.

En el sentido inverso cada perfil auxiliar dista a lo sumo uno de $F$, pues los cambios en cada intervalo son monótonos entre las perturbaciones de sus puntas. La diferencia entre dos valores de $\Phi_g$ es a lo sumo cuatro por los dos máximos. La detección reflejada de [126, §2] usa los costos reales centrados en los cortes relevantes. Una marca común permitiría intercambiar los tramos hacia las visitas manteniendo los cargos, contradicción. Las cadenas antes de recuperar el cargo cuestan $\le4b+a+b\le20B$. Reoptimizar antes de $f-m$ recupera al menos $a-b$ en la cadena exigida y conserva la disjunción, quedando déficit $\le6b$. Sirve la misma cota $20b$.

En un paso no nulo se acoplan las modificaciones de los otros intervalos idénticamente. Por ello algún corte relevante está en $I_j$. El número de esos intervalos es $O_\rho(\ell^\rho)$ salvo fallo arbitrario por [119, (3)] a ancho $a_0^2$, con solapamiento acotado. En la suma por partes los coeficientes son $\widehat S_N-\widehat S_k$, de módulo a lo sumo dos veces el máximo parcial. La variación total está acotada por cuatro veces el número anterior y exige disjunción en la cara opuesta. Por [119, (2)] el costo de ese evento es $K b/s_m$. Aplicar (2) de [391] antes de integrar da el precio $(b/s_m)(U_d+U'_e)$ salvo pérdidas.

En la malla derecha, y en la izquierda si $H>\ell$, una punta mala con corte relevante en su intervalo cuesta $K(a_0/s_m)^4$ por [130, (1) y §6]. El test conservado en [119, (2)] es la existencia a déficit $20b$ de una cadena cuyo corte cae en un intervalo malo. Sólo la pertenencia del corte a tal intervalo se prueba en la cara que se modifica. Así se conserva el factor $b/s_m$ sin multiplicar probabilidades por independencia.

Para la malla izquierda con $H\le\ell$ los cargos son nulos y $g\ge0$. Verifiqué por separado los dos descartes.

* Si se descarta un paso no nulo, el nodo es malo pues $\psi(a_j)=1$ en la regularidad. Además $g(x_j)>0$, ya que con desplazamiento nulo los dos vectores coinciden. Es una activación en el mismo $I_j$ donde se detecta el corte.
* Si falla el cotejo del perfil final con $C-g$, hay una celda con corte relevante donde los perfiles difieren. Las dos puntas son interiores por el corredor con resguardo. Si ambas son buenas, la brecha da constancia en toda la celda y se conservan sus marcas, con traslación exacta. Si una es mala y $g$ se anula en todo su $I_j$, ambos desplazamientos de la celda son cero y otra vez coinciden. Por tanto hay punta mala y activación en su $I_j$, aunque la activación y el corte puedan ser distintos.

En ambos casos se exige $Z_1(20b)\cap\mathcal E$. Este suceso es exactamente el de la **segunda** línea de [136, (4)]. Sus datos no incluyen la regla $h$ de aquella nota ni $Z_R$. El radio privado $r_1=\lceil(d/\sqrt\ell)^3\rceil$ crece como potencia, con $r_1/m=O(\ell^{-3\eta})$, de modo que el ensayo de una omisión conserva las últimas $\lfloor m/2\rfloor$ filas. La cota es $C_\rho\ell^\rho (b/s_m)q_H(d/s_m)^4$. La cuenta de intervalos y la cota constante sobre cambios bastan para integrarla. Los indicadores de activación y disjunción sólo acotan errores.

## 4. Recuperación de la duración y costos restantes

De las dos comparaciones anteriores se obtiene, salvo pérdidas arbitrarias y errores menores que cualquier potencia prefijada,
$$
 |\mathbb E[\widehat S_g D(h)]-\mathbb E[\widehat S_h D(g)]|
 \lesssim_\epsilon \ell^\epsilon\frac b{s_m}
    \left[Q_H(d/s_m)^4+(e/s_m)^4+U_d+U'_e\right].
$$
Por [336, (3)] sustituir $D(h)$ por $h(z_*)$ cuesta a lo sumo el sumando con $U_d$ una vez más. Ambos valores pertenecen a $[0,1]$ y basta integrar el máximo parcial sobre la excepción de disjunción.

En la otra orientación $D(g)=D_A-a$ en la regularidad. La suma seleccionada derecha sólo lee filas hasta $\min A-1$ y desde $f+1$. Por la media despreciable del peso se centra por $\mathbb E D_A$. Para el residuo tras restar $\kappa_{\sqrt\lambda}p'(\lambda)(V_A-\mathbb E V_A)$, [155, (1)] admite este test exterior truncado y dividido por el tope anterior $C_\rho\ell^\rho T'_e$ de [336, (4)]. Se conserva $T'_e q_H(H^{-2/3}+1/s_H)$.

Para la parte lineal se conserva [349, (2)]. Al perturbar sólo un nodo derecho el último máximo físico se lee como el primero reflejado. Los dos prefijos reales se completan en la raíz original a déficit dos. Si comparten una marca en fila $r>\max A$, el pasado común hasta justo antes de la marca fija ambas fronteras de $A$. Si la mayor fila compartida en las últimas $p=f+1-\min A$ filas está en $A$, se tiene $k=f-\max A<t=f+1-r\le p$. Para $l=m2^j$ con $l<t\le2l$ hay disjunción en las últimas $l$ filas. Restar los controles de [08, (2)] para $t$ y $k$, ambos entre $m$ y $2l$, controla el cambio de la salida de $A$ por $K w_l$. La entrada está fijada por la marca. Sin marca común en esas $p$ filas se usa el tope de la lectura. Con [119, (2)–(3)] el precio es, salvo pérdidas,
$$
 \sum_{l=m,2m,\ldots\le p} w_l/s_l+w_H/s_p=O(w_H/s_H).
$$
Como $p'(\lambda)=-1/(\sqrt\lambda(1+\sqrt\lambda)^3)$ y $\kappa_{\sqrt\lambda}=O(1)$, el producto cuesta $O(\ell^{-2}w_H/s_H)=O(q_H H^{-1/3}/s_H)$, sin un factor $T'_e$ adicional.

Finalmente $\widehat S_g$ no depende de $u$. Por Fubini el promedio de $h(z_*)$ es $1/2+\Theta(C)/(2K_0 w_H)$. El término constante se retira por la media despreciable. Para quitar la selección en el producto con $\Theta(C)$ se aplica [125, (4)] al cambio de un nodo con el complemento de su selector propio. Si falta la selección no hay corte relevante en el intervalo, de modo que el último corte y el sufijo elegido permanecen iguales. La sustitución por $S_1$ vale en esperanza. Se absorben los errores mediante los momentos polinómicos y $2K_0$ mediante pérdidas intermedias menores. Resulta (1) con los factores indicados en [391], incluida la segunda línea intacta de [349, (1)].
