# Revisión adversarial de [402] · Invertir la duración con un cargo grande

**Dictamen favorable** sobre [402, §§1–4](402_inversion_de_la_duracion_con_pago_en_la_entrada.md) `68f174f12f7a4373a9c9976762fecbcc2032e4ffe6af56456e646efa3bc3fe1f`. Se obtiene (1) para el módulo de la media en la raíz ordinaria indicada. No encontré una brecha después de las precisiones sobre el parámetro de altura de la malla, los intervalos y parámetros deterministas y la duración en $J$. El argumento verifica los usos de [391] por separado, lo cual es necesario porque sus hipótesis originales sobre $m,H,B$ pueden fallar aquí.

## 1. Fuentes y márgenes

Versiones cotejadas, con prefijos SHA-256.

* Centro e intervalos en [03](03_puente_todas_las_escalas.md) `b8acf0e67e56bfe0`, [10](10_cortes_canonicos.md) `01bd2f9fcbc64b07`, [115](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [128](128_cortes_y_costos_interiores_uniformes_en_la_altura_madre.md) `ee76f4540f1ee741`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`.
* Duración, cruces y testigos en [07](07_tres_brazos.md) `8ccef29692a96d46`, [08](08_geometria_minima.md) `e290b22afb1755c4`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`.
* Pago, inversión y selección en [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`.
* Pesos y producto recíproco en [151](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [155](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`, [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`.

Trabajo con filas independientes de Poisson de tasa uno sobre $[0,M\lambda]$, con $\lambda/\ell$ en un compacto positivo. Los márgenes de [152, §1] sitúan a $A$ antes de $f$ y a $J$ después, con $\max A\le f-m$, $\min J\ge f+m+1$ y márgenes exteriores proporcionales a $M$. Así $f$, $f-m$, $f+m$ y las fronteras de ambos intervalos son interiores. Se tiene $M\ge H\ell^{c_2}>\ell^{1+c_2}$ y la ventana completa es de grado fijo. Los grupos, las longitudes y las mallas se fijan antes de ver los relojes.

Para $d_0=d,e$ las separaciones implican
$$
 m\ge\ell^{6\eta},\qquad
 20b/d_0\le10\ell^{-\eta},\qquad
 20b/s_m\le10\ell^{-2\eta},\qquad
 d_0^2/w_H\le\ell^{-2\eta}.
$$
Por tanto se puede reducir el margen de potencia para absorber constantes y polilogaritmos en [119], [125], [130], [337] y [338]. El resguardo de dos intervalos en cada extremo del corredor de [126, §2] deja interiores ambas puntas de toda celda que contenga un corte relevante. Las ampliaciones para [338] requieren sólo $O(w_m)$ de ancho adicional. Cabe todo en la raíz por $w_M/(M\lambda)=O(M^{-1/3})$.

La condición $B=o(s_M)$ figura por separado y se utiliza en las dos caras de altura comparable con $M$ antes de hacer cambios de ley. Por ejemplo, a $H=\ell^3$ el término $q_H=\ell^2$ exige $M/\ell^{9/2}\to\infty$. A esa altura el cargo de un intervalo comparable puede exceder $d$, mientras que
$$
 \frac{q_H}{d^2}\le\frac{q_H}{b s_H}
       \le\ell^{-\xi}\frac{H^{1/6}}{\ell}
       \le\ell^{-1/2-\xi}.
$$
Es adecuada la distinción introducida entre altura $d$ y paso temporal $d^2$. No se ha supuesto que $B$ sea pequeño frente a $d$, $e$ o $s_m$.

## 2. Igualdades del pago en la ley original

En $i=f-m,f$ los cortes de presupuesto $50B$ dan pendientes $\lambda_i$ con $|\lambda_i-\lambda|/\ell\le K M^{-1/3}$ por [08, (2)]. Aquí y en lo que sigue $K$ admite factores polilogarítmicos. El costo simultáneo de imponer $A$, incluso si llega hasta la última fila de la cara, se estima con [340, (1)] a la pendiente de esa cara. Es la versión por intervalos de [10, §1] y sólo requiere control de visitas completas hasta el tamaño del intervalo. El módulo de [340, §1] a partir de [115] da
$$
 |A|\,|v(\lambda_i)-v(\lambda)|
       \le K q_H M^{-1/3}
       \le K\sqrt{q_H}\, H^{1/6}/\sqrt\ell
       \le K\sqrt{q_H}.
$$
El redondeo cuesta a lo sumo una unidad. Tomando la pérdida en [340, (1)] menor que $\xi$ resulta la primera línea de (2) con $0\le a\le B-b$. El uso de la forma exacta en este paso sólo requiere el módulo y el control previos de [340]. No requiere la expansión que se busca mejorar.

En la cara izquierda, $k=f-m$ y $D_k(s)=+\infty$ si no se puede visitar $A$ hasta $s$. El pago $E(s)=b+[D_k(s)-a]_b$ se calcula siempre en esa cara, incluso en las realizaciones excepcionales. La anulación conjunta de [117] se usa para la pérdida de la raíz completa. Anular el pago según la viabilidad global podría revelar la otra cara y no es la definición de [248].

Para salida $t$ y entrada $s\le t$ sea $u_s=C_f(t)-C_k(s)-P(s,t)\ge0$, donde $P$ es el libre en la banda. Las dos cantidades que se comparan son
$$
 D_f(t)-a=\min_s(u_s+D_k(s)-a),\qquad
 g^*(t)=\min_s\big(u_s+[D_k(s)-a]_b\big).
$$
La segunda está en $[-b,b]$ siempre porque algún $u_s=0$. En un corte relevante de presupuesto $20b$ la primera también está en ese intervalo. Al recortar por abajo se aumentan candidatos y al recortar por arriba quedan al menos en $b$. En un minimizador real se tiene $u_s\le D_f(t)\le a+b\le B$. En $k$ el corte elegido tiene déficit libre a lo sumo $20b+B\le21B$ por concatenación con el sufijo libre. El recorte no altera ese candidato. Así se verifica la segunda línea de (2).

En particular $D(g)=D_A-a$ para $g=g^*$ en la regularidad. Para comprobar que no se perdió un máximo remoto, un óptimo real con $A$ pierde a lo sumo $a+b\le B$ por comparación en el mejor corte libre. En su propio corte el costo es al menos $a-b$, luego el déficit del corte en la suma libre es a lo sumo $2b$. Un óptimo con $g$ acotado tiene también déficit de corte $\le2b$. En ambos se aplica (2). La probabilidad de inviabilidad completa se acota por $Me^{-\lambda}$ usando una ventana sucesiva de longitud $\lambda$ por fila. Para integrar la excepción basta Cauchy–Schwarz con los momentos del número total de marcas.

## 3. Qué se mantiene fijo al invertir

**En la izquierda.** Para [125] se invierte el libre real hasta $k$. En cada tubo bueno el margen $3\cdot1000Qd$ supera $2b+2$ allí donde se mueve la primera línea. Los terminales, las expulsadas y la inversión de [124, (2)–(3)] fijan los relojes hasta $k$, y con ellos el pago entero $E$ en todos los cortes. Por [124, §5] con tope $2b$ el déficit propagado coincide en toda la fibra. Está ya entre cero y $2b$, de modo que al restar $b$ queda común el perfil $g^*$ entero. Por [124, (6)] es constante en cada intervalo de brecha $>2b$. Esto vale para cualquier malla de las usadas sin imponer (2) en la fibra.

**En la derecha.** Escribo $T=M\lambda$, $r=M-f$ y $k'=r-m$. Se invierten filas, tiempo y lados. Para la salida $t=T-z$ de la cara reflejada, el conjunto
$$
 \mathcal S(t)=\{s\le t:C^*_{k'}(s)+P^*(s,t)=C^*_r(t)\}
$$
se obtiene consultando un pago de entrada cero en el corte $s$ e infinito en los otros. El déficit truncado a uno es cero exactamente en caso de admisibilidad. [124, §5] conserva todas las respuestas en la fibra y las hace constantes en intervalos de brecha $>1$. Se pueden insertar los instantes consultados en la lista común como símbolos vacíos, incluidos los dos lados de las marcas. El último cruce físico en $f+m$ es el **primero** de $\mathcal S(t)$ en el orden reflejado. Los relojes posteriores a $f+m$ en la orientación física son comunes. Desde ese cruce la herencia de últimos cruces de [134, §2] fija el tramo en $J$, incluso cuando $\min J=f+m+1$. Se preserva así la duración en $J$ y, para cada $u$ fijo, la regla entera $h$. Este argumento incluye los empates y no escoge la canónica inferior de la caja reflejada para representar la original.

Las dos reglas son medibles por listas finitas, independientes de los pasos y de amplitudes $b$ y uno. Los ceros en las puntas auxiliares de [125] sólo completan el vector de desplazamientos en ese cálculo. En [338] se puede evaluar la regla real en los vecinos adicionales de la malla doble porque $W_j$ en [125, (3)] sólo usa el desplazamiento del nodo propio. En la inversión derecha con funcional $\Phi_g$ de módulo hasta $b$ se puede aplicar [125, (4)] a $\Phi_g/b$ y volver a multiplicar por $b$. Este factor sólo afecta al error de potencia arbitraria. Los pesos y momentos derechos siguen siendo los de amplitud uno.

## 4. Detección y recuperación del cargo

Denoto $L_v=\max(C_f+F-v)$. Las dos lecturas de [336] producen la misma cantidad
$$
 \Delta=L-L_g-L_h+L_{g+h}
       =\Phi_h(C_f)-\Phi_h(C_f-g)
       =\Phi_g(F)-\Phi_g(F-h).
$$
No hay factor de un medio. En [125, (4)] restar el desplazamiento equivale a comparar el reparto $j$ con $j-g_i$ o $j-h_i$, lo que deja el cociente de masas con índice del numerador $j+g_i$ o $j+h_i$ al reindexar. Cada comparación mantiene fija la regla de la otra cara.

Para $\Phi_h$, dos lecturas distintas bajo perturbaciones de módulo $\le b$ exigen valores distintos de $h$ en cortes de déficit libre $\le4b$. Si los sufijos libres canónicos compartiesen una marca en las primeras $m$ filas, toda la cola posterior a la marca tendría los mismos últimos cruces, incluidas las dos fronteras de $J$. Completando con los mejores prefijos se obtiene disjunción a la derecha con déficit $\le20b$. La misma detección sirve si $D(h)\ne h(z_*)$, con $z_*$ el último maximizador físico libre.

Para $\Phi_g$ los dos máximos en cada perturbación de $F$ de módulo $\le b$ se restringen a cortes de déficit $\le4b$. Allí $C_f-g=C_{f,A}+a$ por (2). Al pasar los términos negativos al otro lado, una desigualdad estricta da en el lado mayor un prefijo libre y uno exigido. Una marca común entre $k+1$ y $f$ permitiría intercambiar las partes anteriores a ella conservando los tiempos en $f$, las perturbaciones asociadas a esos tiempos y el único cargo $a$ en la suma. Quedarían candidatos del otro lado con la misma suma. La contradicción da la disjunción. Completando con sufijos libres reales, la cadena que impone $A$ cuesta a lo sumo $a+5b\le5B$. En su corte en $k$ la suma libre tiene entonces déficit $\le5B$, dentro del rango de la primera línea de (2). Al liberar el prefijo hasta ese corte se recupera al menos $a-b$. La nueva cadena tiene déficit $\le6b$ y conserva las marcas de la banda. La otra tenía déficit $\le4b$. El argumento no exige que el cargo grande sea pequeño frente a la brecha de la malla.

## 5. Selección, pesos y dos telescopados

Los tamaños retirados son $p_g=\max J-f$ y $p_h=f+1-\min A$, ambos entre $H/4$ y $C_0H$. Las dos raíces reducidas de [152, §2] tienen pendiente $\lambda$ y altura $M-p_i\asymp M$. Un corte de déficit $\le20b$ da duración $p_i\lambda+O(Kw_H)$ en el tramo retirado por [08, (2)]. Al comparar con el libre reducido se cancelan el término lineal del peso del tramo y el de la cara exterior por [07, (MC3)], con error $O(Ks_H)$. Incluso para $p_i>\ell^3$ sólo se usa aquí el libre a alturas de grado fijo. Para la cuenta de celdas de longitud $w_H$ se puede tomar $w_H\ell^\omega\le w_{M-p_i}$ reduciendo $\omega>0$ según $c_2$ y la pérdida pedida. El cociente $Ks_H/\sqrt{w_H\ell^\omega}$ tiene margen de potencia en [119, (3)]. Se recuperan la cobertura y la cuenta de [152].

En las dos particiones desplazadas, el intervalo del nodo cabe en el interior de la celda asignada porque $d_0^2/w_H$ tiende a cero con margen. El indicador propio consulta sólo puntos de división exteriores al intervalo modificado. Es fijo al aplicar [125, (4)] en ese nodo. No se fijan todos los indicadores simultáneamente. La selección izquierda usa filas hasta $f$ y desde $\max J+1$. La derecha usa filas hasta $\min A-1$ y desde $f+1$, con los lados incluidos. Tampoco se incorpora a los indicadores el evento de éxito de la cobertura. Con lectura constante, la media de cada suma seleccionada es de potencia arbitrariamente pequeña.

Para una regla de amplitud $b_0$ en la malla $d_0$, [346, (6)] bajo [337] y [338, §1] da en cada segmento de hasta $2+w_H/d_0^2$ índices, a pérdidas arbitrarias,
$$
 T_0(d_0/s_m+T_0),\qquad T_0=b_0s_H/d_0^2 .
$$
El soporte en el paso de altura $a_0$ de las mallas sucesivas cuesta $w_H/w_m$ salvo pérdidas. Su raíz por $b_0/a_0$ da $(b_0s_H/a_0^2)(a_0/s_m)$, que absorbe el costo de puntas $b_0/a_0$. La segunda potencia procede del error cuadrático. Las cotas se aplican simultáneamente antes de elegir celdas y cada celda aporta un segmento al cortar una suma parcial. Con $(b_0,d_0)=(b,d),(1,e)$ quedan $U_d,U'_e$ respectivamente. No se requiere $T'_e\le1$. Para la cota alternativa $T'_e$ usada al final, [125, (5)] da directamente $\sqrt{1+w_H/e^2}/e=O(T'_e)$ por segmento, de nuevo antes de seleccionar.

En la regularidad un nodo malo con algún corte relevante en su intervalo tiene una brecha libre de tamaño $\le Kd_0$ en ese intervalo. Por [07, (MC3)] se puede completar desde el corte de brecha pequeña a déficit $\le K'd_0$, por cancelación de pendientes a distancia $\le2d_0^2$. Allí la duplicación de [124] usa el libre sin el pago. Las dos testigos disjuntas en la banda modificada tienen salida común. [130, (1) y §6] cuesta $K(d_0/s_m)^4$. Para retener además la disjunción opuesta se conserva en [119, (2)] la existencia a déficit $20b$ de una cadena cuyo corte cae en un intervalo malo. Esa pertenencia sólo lee la cara de la malla y el corte de la testigo. El costo conjunto es $K(b/s_m)(d_0/s_m)^4$, sin imponer la regularidad auxiliar en el test.

Cada cambio de lectura exige un intervalo con corte relevante y la correspondiente disjunción opuesta. [119, (3)] a ancho $d_0^2$ da a lo sumo $C_\alpha\ell^\alpha$ de tales intervalos con fallo arbitrario. El solapamiento de intervalos de vecinos es acotado. En el cotejo final, si las dos puntas de una celda relevante son buenas, la brecha da un desplazamiento constante en toda la celda y [125, §2] mantiene allí las marcas. El error restante y los pasos descartados por nodo malo se pagan con la intersección anterior. La variación por cambio cuesta a lo sumo uno en $\Phi_h$ y cuatro en $\Phi_g$, pues en esta última los dos máximos se evalúan con perfiles a distancia a lo sumo uno de $F$.

En cada telescopado, con $\varepsilon_j$ el indicador propio, $\Psi_j$ la lectura auxiliar y $\widehat S_k$ la suma parcial seleccionada, queda la identidad
$$
 \sum_j\varepsilon_j W_j(\Psi_{j-1}-\Psi_0)
  =\sum_{k=1}^{N-1}(\widehat S_N-\widehat S_k)(\Psi_k-\Psi_{k-1}).
$$
Se paga el doble del máximo parcial por la variación total. Para la disjunción sin nodo malo [119, (2)] cuesta $K b/s_m$. Esto da las dos desigualdades (3) de [402] y explica que el coeficiente exterior sea $b/s_m$ en ambos sentidos.

## 6. Retorno de la duración y cierre

En la suma seleccionada derecha se ensaya primero la duración $V_A$ en la raíz física. Para cada nodo, [125, (4)] con selector propio y lectura de duración normalizada cambia sólo ese nodo en una unidad como máximo. El último corte en el tiempo original es el primero al reflejar. Los prefijos elegidos en los dos casos, completados con los sufijos libres originales, tienen déficit $\le2$. El cambio exige un corte de ese presupuesto en el intervalo, de modo que se usa [119, (3)] con $2/e$ pequeño como potencia.

Si una marca es común, la optimalidad y el desempate por último cruce fijan el pasado hasta justo antes de ella, incluida la frontera anterior a su fila. Si está después de $\max A$, la lectura coincide. En otro caso, sea $f+1-t$ la fila de la primera marca común al retroceder desde $f$, dentro de las últimas $p_h$ filas. Se cumple $m\le k_A=f-\max A<t\le p_h$. Elegimos $l=m2^j$ con $l<t\le2l$. Hay disjunción en las últimas $l$ filas. La entrada de $A$ y la frontera antes de la marca son comunes. Desde esa frontera y desde la salida de $A$ hasta $f$ las duraciones son $t\lambda+O(Kw_l)$ y $k_A\lambda+O(Kw_l)$ por [08, (2)], ya que ambas alturas están entre $m$ y $2l$. Restando se acota el movimiento de la salida por $K'w_l$, incluso si $t-k_A=1$. Sin marca común en esas $p_h$ filas se usa el tope de la lectura. [119, (2)] con presupuesto dos da en suma el precio de [349, (2)] a pérdidas arbitrarias,
$$
 \sum_{l=m,2m,\ldots\le p_h} w_l/s_l + w_H/s_{p_h}
       \le C w_H/s_H .
$$
La retirada del recorte de $V_A$ se paga con [08, (2)] y el horizonte polinómico. La media del peso permite cambiar el centro determinista.

Para el residuo se trunca $\widehat S_h$ a $C_\alpha\ell^\alpha T'_e$ y se divide por ese mismo tope. Es un test de los dos exteriores de [151, §1]. Se cumplen las hipótesis de [155, (1)] con el alcance de [340, §3] porque $H/4\le |A|\le H\le\min(\ell^3,M\ell^{-c_2})$ y las dos filas límite del test son $\min A-1,f+1$. El test no necesita separación adicional. Si $|A|\le\ell$ todavía rige el caso corto de [155] con [128, (3)]. En el extremo superior la estimación de cuatro ceros de [340, §3] mantiene $n\le\ell^2$ y $np^2=O(1)$ para $p=(1+\sqrt\lambda)^{-2}$. No se usa [134, (1)] por piezas, que en [138] introducía el techo $m\le\ell^{6/5}$.

En la media contra $\widehat S_h$ se reemplaza $D(g)$ por $D_A-\mathbb E D_A$ con error de potencia arbitraria. [155] acota el residuo tras quitar $\kappa_{\sqrt\lambda}p'(\lambda)(V_A-\mathbb E V_A)$. El residuo cuesta $T'_e q_H(H^{-2/3}+1/s_H)$ a pérdidas arbitrarias. Para el término lineal se conserva el peso al ensayar la duración. Por [03, (13)] y $p'(\lambda)=-1/(\sqrt\lambda(1+\sqrt\lambda)^3)$ el precio es $O_\epsilon(\ell^\epsilon\ell^{-2}w_H/s_H)=O_\epsilon(\ell^\epsilon q_H H^{-1/3}/s_H)$.

En la otra orientación se reemplaza $D(h)$ por $h(z_*)$ con costo $O_\epsilon(\ell^\epsilon U_d b/s_m)$ usando §4 de este dictamen y el máximo parcial. La suma izquierda no depende del umbral $u$. Para cada $u$ determinista se han obtenido cotas de constantes uniformes, suficientes para Fubini. El promedio de $h(z_*)$ da $1/2+\Theta(C_f)/(2K_0w_H)$. Se elimina la constante por la media despreciable. Para retirar el selector izquierdo en el producto con $\Theta$ se aplica [156, (3)] al nodo único con el complemento de su indicador. En la regularidad un nodo no seleccionado carece de cortes relevantes en su intervalo y el cambio no altera el último máximo ni el sufijo. Es una sustitución en esperanza. Los errores se absorben con los topes y momentos polinómicos y se reservan pérdidas menores que $\epsilon$ para $2K_0$ y los factores de las sumas. Así se obtiene exactamente (1). El cargo redondeado de $J$ no desempeña ningún papel en este cálculo binario.

## 7. Control finito adversarial

Como comprobación adicional enumeré en memoria las $5^7=78\,125$ palabras de cuatro filas con símbolo vacío y siete instantes, con nivel de entrada dos. Calculé las entradas óptimas enumerando cortes de las dos últimas filas y leí la duración en la fila dos mediante los primeros cruces reflejados, con coordenadas de corte $t_j=j(j+1)$. Para $A=\{2\}$, $a=2$, $b=1$ calculé también el pago propagado desde la entrada, incluidos los cortes inviables. Comparé palabras distintas con terminales y expulsadas iguales. En los 780 pares con ambas brechas al menos tres donde cambiaba la primera línea coincidieron las listas óptimas y la duración. En los 92 pares con margen al menos cuatro coincidió también el desplazamiento del pago. En 8 359 salidas con mínimo real en $[-1,1]$ y algún minimizador de entrada sin recorte comprobé la igualdad de los mínimos. El control detecta errores de orientación o de truncamiento en listas cortas. Las cotas de probabilidad y su uniformidad proceden de los argumentos anteriores.
