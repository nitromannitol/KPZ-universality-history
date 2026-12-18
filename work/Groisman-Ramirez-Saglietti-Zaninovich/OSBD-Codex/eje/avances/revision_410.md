# Revisión independiente de [410] · Ventanas separadas y suma simple

**15 de diciembre de 2026. Dictamen favorable.** Revisé [410, §§1–4](410_ventanas_temporales_separadas_para_un_grupo_retirado.md) con SHA-256 92f3f522cc716c369abc9bb4e911b26563044a5de6c5f6290c330305cf803d92. Obtengo ambas estimaciones de (1) y el módulo de la media de (2). No encuentro una implicación inválida ni una reparación necesaria. Para las alturas pequeñas se reutilizan los argumentos de [389] y [409] en los pasos indicados abajo. Sus enunciados solos no cubren todo el rango.

Trabajo en la ley ordinaria de los relojes independientes de tasa uno, con raíz de $M=\lceil\ell^{120}\rceil$ filas, tiempo $M\lambda$ y $\lambda/\ell$ en un compacto de $(0,\infty)$. La uniformidad es para los datos deterministas de §1, con márgenes, exponentes y número de particiones fijos. Las celdas seleccionadas y los cortes pueden ser aleatorios. No se toma el supremo en la media sobre elecciones de los grupos según los relojes. Las excepciones de viabilidad se tratan con la convención común de [117]. Para todas las cajas de pendiente comparable usadas aquí también puede asegurarse directamente la viabilidad completa, encerrando por dentro con extremos enteros y tomando un subintervalo abierto de longitud $c\ell$ por fila en orden. El costo de fallo tras unión polinómica es arbitrario.

## 1. Presupuestos y geometría

Pongo $u=\lfloor m/2\rfloor$, $a=\min I-1-u$, $h=R+2u$. La banda $V$ va de $a+1$ a $a+h$. Si $p=f-\max A$, se tiene
$$
 m\le p\le C_0R,\qquad f-a=p+R+u,\qquad f-a-h=p-u\ge m/2 .
$$
Las tres longitudes $f-a,f-a-h,h$ son comparables con $R$ y cada fila de $I$ deja al menos $u\ge c(C_0)h$ filas a ambos lados. Esto incluye la primera fila retirada aunque su lado izquierdo esté sujeto a visitas.

Para todo punto $x$ del corredor, incluidos ambos lados de los tiempos de marca, $|x/f-\lambda|\le K\ell M^{-1/3}$. Aquí y abajo $K$ permite polilogaritmos prefijados. En [138, (1)] se limita la altura del intervalo exigido, que aquí es $\le H\le\ell$, y el argumento local de [10, §1] admite esta altura madre. El centro es acotado. Para cualquier $\delta\in(0,1/4)$, pidiendo una pérdida menor, $C_f(x)-C^\pm(x)\le\ell^\delta$ simultáneamente salvo fallo arbitrario. Todo óptimo con $A^-$ tiene también déficit **libre local** $\le\ell^\delta$ entre cualesquiera de sus cortes. Si el libre local mejorara más, la sustitución superaría $C_f(x)$ aun perdiendo visitas. Si $C^->C^+$, cada óptimo con $A^-$ omite por lo menos una fila de $I$.

Para $j\asymp R$ se tiene $j^{-1/3}\sqrt{\Lambda+\ell^\delta/s_j}=o(1)$ y $j|x/f-\lambda|\le K w_j(j/M)^{1/3}$. Así [08, (2)] da (3) de [410] para las tres longitudes anteriores y para $I$. Imponer las visitas en $I$ entre sus propios cortes conserva las de $A^-$ y cuesta $\le\ell^\xi$ con la pérdida adecuada en [138, (1)]. El presupuesto posterior $K s_H$ de selección se usa para ubicar la entrada, sin degradar este control de duración.

## 2. Lista en la copia y primera media

Retirar las $p_0=\max J-f+m\asymp H$ filas y trasladar el tiempo posterior en $p_0\lambda$ da relojes ordinarios en la caja reducida. Por [152, §2], [156, §2] y [339, §2] la selección por el extremo izquierdo de celda localiza **todo nodo seleccionado** a déficit $K s_H$ del libre reducido. El máximo cae en el corredor ampliado y [07, (MC3)] controla la oscilación del perfil reducido en $w_H$ por cancelación de pendientes. La pérdida $\ell^\delta$ del prefijo exigido se absorbe en $K s_H$.

Al sustituir $V$ por una copia independiente, las duraciones en los cortes originales y en los de un nuevo óptimo libre son $h\lambda+O(K w_R)$ por §1 y por [08, (2)] con déficit cero, respectivamente. Para ambas bandas a iguales cortes, [113, (10)] con $\theta$ igual a la duración dividida por $h$ da distancia $\le K s_R$ de la misma forma, simultáneamente con los lados. Sean $L,L'$ los libres reducidos original y nuevo, y $B,B'$ el premio de la testigo original completada y su premio tras reoptimizar en la copia. Al pasar en ambos sentidos,
$$
 L'\le L+K s_R,\qquad B'\ge B-K s_R,\qquad L'-B'\le K' s_H.
$$
No se necesita conservar en la copia la omisión ni las visitas.

En la entrada $a$, [119, (3)] admite ancho $w_H\ell^\delta$ y presupuesto $K's_H$ pues el cociente es $K'\ell^{-\delta/2}\le\ell^{-\delta/3}$ y $H\ll M-p_0$. Después de truncar a $\ell^\delta$ celdas por momentos altos, se necesitan $O(\ell^\delta(H/R)^{2/3})$ subdivisiones por celda y $O(K)$ salidas por subdivisión. Basta listar las compatibles con el rango determinista anterior. Cada par tiene diferencia de centros $h\lambda+O(Kw_R)$, aun con recortes. Se retiran las regularidades antes de condicionar en la copia y sus exteriores. La lista truncada sólo lee esos datos y la banda original es independiente.

En ella [341, (2)] a altura $h$ admite testigos arbitrarias, ancho $\le w_R\le w_h$ y presupuesto $\ell^\delta$. La unión por las $R$ filas cuesta $C_\delta\ell^{5\delta}q_R$ por par. Para un centro de entrada $v$, todos los nodos así justificados cumplen $|x_j-v-(f-a)\lambda|\le K w_R$, luego hay $O(K)$ intervalos por par. Se obtiene
$$
 \mathbb E N_R\le K'\ell^{7\delta}q_R(H/R)^{2/3}+O_A(\ell^{-A}),
 \qquad q_R(H/R)^{2/3}=q_H z .
$$
La pérdida por truncar o descartar excepciones se puede hacer arbitraria dado el número polinómico de nodos.

## 3. Cola e independencia de las ventanas

Se vuelve a los relojes originales. Sea $c_l=t-(f-l)\lambda$. Para dos extremos de las ventanas en $a,a+h$ su diferencia es $h\lambda+O(K_1w_R)$ y la pendiente $\theta$ difiere de $\lambda$ en relativo a lo sumo $C K_1 R^{-1/3}=o(1)$. En una cadena local de déficit $\le\ell^\delta$, para un corte tras $l$ se aplica [08, (2)] al tramo de longitud $\max(l-a,a+h-l)$ desde el extremo correspondiente. Esta longitud está entre $h/2$ y $h$. El error frente a $c_l$ queda acotado por
$$
 K_1w_R+h|\theta-\lambda|+K w_h\le C(K_1+K)w_R.
$$
Para la entrada en la fila $l$ se suma $|c_l-c_{l-1}|=\lambda=O(w_R)$. El intervalo entero entre ambos cortes queda en (4), aun si la fila es vacía. Se fija $K_2$ después de $K_1$ y de esas constantes, antes de consultar los relojes. Los márgenes macroscópicos dejan los tubos en el dominio temporal.

En la regularidad, a cada par de extremos, el máximo restringido coincide con el libre porque también se localizaron todos los óptimos libres. Esto verifica las dos direcciones necesarias. Una ventana con cambio da un ensayo restringido positivo. Un ensayo positivo da alguna omisión con déficit respecto del libre a los mismos extremos. Cubrir por $O(K_1+1)$ celdas de ancho $\le w_R$ por extremo mantiene la diferencia de centros exigida en [341, (2)], con polilogaritmo fijo. Cada indicador cuesta a lo sumo $K\ell^{5\delta}q_R+O_A(\ell^{-A})$ en probabilidad.

El ensayo con máximo restringido y viabilidad se determina por las listas finitas de marcas **dentro** de los tubos, insertando cortes en los intervalos vacíos y ambos lados de las marcas. En cada fila, dos centros de una misma clase de índices distan al menos $\lceil4K_2+10\rceil w_R$. Aunque los intervalos de filas diferentes se superpongan en tiempo, sus relojes son independientes. Así los indicadores restringidos de la clase son independientes sin imponer regularidad ni selección.

En una celda determinista de ancho $w_H$ hay a lo sumo $2+w_H/w_R$ intervalos pertinentes. La media $\mu$ por clase es $\le K'\ell^{5\delta}$ porque $q_H z\le1$. Con $u_*=\lceil\ell^{6\delta}\rceil$, la cota $(e\mu/u_*)^{u_*}$ decrece más rápido que cualquier potencia inversa. Se une sobre todas las clases y celdas deterministas antes de usar que hay $\le\ell^\delta$ celdas seleccionadas, a constante fija, por [152, §2, propiedad 2]. Se obtiene $N_R\le K''\ell^{7\delta}$. Tomar $8\delta<\epsilon$ sirve para ambas cotas de (1). La primera media no se deduce sólo de esta cola.

## 4. Precios de malla a alturas pequeñas

La existencia de $d$ implica $m\ge\ell^{6\eta}$. Reduciendo el exponente de margen se cumplen a la vez $d\ge\sqrt\lambda\,\ell^{\eta'}$, $b\le d\ell^{-\eta'}$, $b\le\sqrt\ell\,\ell^{-\eta'}$ y $d\le s_m\ell^{-\eta'}$. Los cargos nulos y $B=b$ son admisibles por [136, §1]. Se tienen los márgenes de [152, §1], incluso en los dos sentidos, y $m^3/H\ge\ell^\eta$ cubre el de [339, §2] y [348, §5]. Así cada expansión por separado admite [348, (7)].

Para trasladar [409, §2], en cualquier punto a distancia $\le4d^2$ de un corte relevante, [07, (MC3)] en ambas caras da pérdida libre $\le Kd$ por cancelación. El corredor se amplía de forma determinista pues $d^2\ll w_M$. Si los desplazamientos difieren, los cargos y topes comunes exigen $C^->C^+$. Completando el óptimo con $A^-$ por un libre a derecha se obtiene déficit global $\le K'd$. Para $r=\lceil(d/\sqrt\ell)^3\rceil$ se tiene $r\ge\ell^{3\eta}$, $r/m\le\ell^{-3\eta}+1/m$ y $s_r\asymp d$. La banda de $9r$ queda antes de las últimas $\lfloor m/2\rfloor$ filas del prefijo. Por §1 de esta revisión su déficit local es $\le\ell^\delta$ con $\delta$ tan pequeño como requiera [408]. Esto da la testigo de $\mathcal D_I$ de allí.

El nodo malo aporta la pareja con salida común de [126, §2] y [130, §6], disjunta también en la última mitad. En la derecha $Z_R$ de [136, §3] implica la omisión exigida en [408]. Se admite que los cortes sean distintos. La segunda línea de [408, (2)] da entonces, a pérdidas arbitrarias,
$$
 (b/s_m)q_R q_H(d/s_m)^{4\iota}.
$$
En [409, §§3–4] se mantienen la misma partición, los filtros y la separación de al menos dos índices al efectuar el cambio adicional de peso. Los desplazamientos de ambos grupos son invariantes en la fibra por [124, (3)]. Los índices con corte relevante se cuentan por [119, (3)] a ancho $d^2$ porque $20b/d$ pierde una potencia. Para $j\ge1$ el producto reagrupado de orden total $j-1$ cuesta $T_d^{j-1}\le1$ y el término de vecino aporta además $b/d$. Se multiplica el precio anterior por $b_0=b$, con $b(b/s_m)q_R q_H=L_H z^3$. Quedan exactamente $L_H z^3((d/s_m)^4+b/d)$ y, pagando el resto por separado en cada signo, $L_H T_d^n$. Ningún paso de esta extensión usa los antiguos umbrales numéricos de altura de [389].

## 5. Suma simple, residuo y duración

Por [117, (1)] la resta es $\delta(I,J\mid A^-)$ en viabilidad. [126, (4)] da la misma lectura inicial derecha en ambos signos y [156, (6)] el mismo coeficiente en orden uno. Se retiran constantes por [156, §§3 y 6] y se conserva el orden de [368, §4] al separar la duración.

En un intervalo temporal de ancho $w_R$, cada filtro de [156, §2] deja $O_n(1)$ segmentos al cruzar a lo sumo dos celdas de ancho $w_H$. Los segmentos tienen $\le2+w_R/d^2$ índices y $w_R/d^2\ge\ell^{2\eta}$. Para [338, §1] y [346, (6)] la altura de la suma puede ser $R\ge m$. El nivel de entrada $f-m$ y el corredor siguen fijos. Se prolonga la regla interior del déficit a ambos lados, invariante y constante en intervalos de brecha grande por [124, §1]. Así se pueden añadir vecinos auxiliares sin tocar el peso de un índice interior de [125, (3)] ni la convención de desplazamientos nulos en las puntas de la expansión. Para cada signo el precio por intervalo es, salvo pérdidas, $zT_d(d/s_m+zT_d)$ porque $s_R=z s_H$. En ausencia de cambio en los nodos seleccionados los dos pesos coinciden allí.

Por (1) con exponente $\alpha>0$, la diferencia $U$ de sumas simples de cada término de selección admite recorte a
$$
 D_*=C_\alpha\ell^{2\alpha}zT_d(d/s_m+zT_d)
$$
con costo arbitrariamente pequeño en potencias en el producto con el residuo. En efecto el número de nodos, los topes de pesos y la norma de orden dos del total de marcas son polinómicos. El recorte de $U$ dividido por $D_*$ sigue leyendo sólo hasta $f$ y desde $\max J+m+1$, y su soporte tiene probabilidad $P\le C_\alpha\ell^\alpha q_H z$. No entra ningún indicador de tubo o copia en ese test.

Aplicando [372, (3)] y [390, (3)] se paga, hasta pérdidas arbitrarias,
$$
 q_H z T_d(d/s_m+zT_d)
       \left(q_H z H^{-2/3}+\widetilde Z_H(q_H z)/s_H\right).
$$
En efecto $|J|\asymp H$ altera los factores sólo por constantes y las dos alternativas del mínimo son crecientes en $P$, con aumento a lo sumo $v^{3/4}$ al multiplicarlo por $v\ge1$. Se toma $\alpha$ pequeño frente a $\epsilon$. El término con $d/s_m$ es el primero de (2). Para el de $T_d^2$ bastan $z\le1$ y $\widetilde Z_H(q_Hz)\le4$ por la primera alternativa. Los órdenes desde dos admiten el mismo segundo término en cada signo por [348, §5].

Para la duración, $|\kappa_{\sqrt\lambda}p'(\lambda)|w_H\le C q_H H^{-1/3}$. En [156, (7)] el orden $j$ cuesta, incluido el coeficiente, a lo sumo $T_d^{j-1}W_H$ a pérdidas arbitrarias, con $W_H=q_H^2H^{-1/3}b/s_H$. Sumando los dos signos y los órdenes fijos basta $W_H$. Si se usa una segunda malla con los márgenes de [391, §1] y [404, §1], se aplica [404, (1)] a la suma original de primer orden y se conserva $W_H T_d$ para los órdenes mayores como en [405, (6)]. La cota (2) es compatible con ambas elecciones. No se transfiere el ahorro $z^3$ de malla a la duración, ni se estima aquí la media del módulo por (2).

## Versiones consultadas

Prefijos SHA-256 de las entradas empleadas. Tomé [408] y [409] como lemas revisados por separado y verifiqué la extensión de la aplicación.

* [07](07_tres_brazos.md) `8ccef29692a96d46`.
* [08](08_geometria_minima.md) `e290b22afb1755c4`.
* [10](10_cortes_canonicos.md) `01bd2f9fcbc64b07`.
* [113](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`.
* [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`.
* [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`.
* [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`.
* [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`.
* [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`.
* [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`.
* [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`.
* [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`.
* [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`.
* [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`.
* [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`.
* [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`.
* [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`.
* [339](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`.
* [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`.
* [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`.
* [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`.
* [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`.
* [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135`.
* [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`.
* [372](372_el_soporte_en_el_costo_individual_de_visita.md) `0963c1ccd68ea2c2`.
* [389](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85`.
* [390](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) `13287c3256d100cb`.
* [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`.
* [404](404_una_omision_en_la_cara_opuesta_a_la_malla_de_duracion.md) `a776d5c2203386fe`.
* [405](405_tres_correcciones_hasta_orden_79_sobre_34.md) `a3b76872b2ca2177`.
* [408](408_omision_y_nodo_malo_con_testigos_distintas.md) `1f62bd42e40e41ca`.
* [409](409_resta_de_pesos_en_un_nodo_alejado_de_la_lectura.md) `c22f83b84c21ad48`.
* [Dictamen de 389](revision_389.md) `2608eb95bcbe1919`.
* [Dictamen de 408](revision_408.md) `e4212a74658eb96b`.
* [Dictamen de 409](revision_409.md) `9f3110e1bdf5f33e`.
