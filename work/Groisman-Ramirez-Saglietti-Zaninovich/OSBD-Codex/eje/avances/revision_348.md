# Revisión independiente de [348] · Soporte del test en la medida de pivotes

**15 de diciembre de 2026 UTC. Dictamen favorable.** Cotejé [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md), SHA-256 3ff07266e9b43b22718ad3b685ec0b034947fd7cf5273dfc756ae3e44843c2e2, tras las precisiones de §§1, 3 y 5. Usé [347, (6)](347_tres_potencias_de_la_disjuncion_sin_leer_los_exteriores.md), a2526898fcd974fc, como lema en sus dos orientaciones, con [revisión separada](revision_347.md). No queda una objeción matemática a (1)–(7). La ley de (1) es la ordinaria de la raíz determinista de [151, §1], con la extensión de [340, §3]. La ganancia $P$ corresponde al término $H^{-2/3}$. El término $1/s_H$ y la duración de primer orden de (7) conservan sus precios.

## 1. Geometría y copia privada

Sean $S=\{Y\ne0\}$ y $R=\lfloor\bar r/2\rfloor\asymp r$. Por $r\le H\le M\ell^{-c_2}$, los márgenes de la raíz siguen siendo macroscópicos después de todos los desplazamientos de la frontera en §2. En la disjunción anterior se mueve la frontera a $i-\lceil4n\rceil-4$. El corrimiento efectivo desde la frontera testigo es positivo y a lo sumo $6n+7=o(r)$. Quedan las $R$ filas disjuntas anteriores. Para la disjunción posterior se toma $i+\lceil4n\rceil+4$ y quedan las $R$ posteriores. Las bandas completas de $2R$ filas caen estrictamente entre $l$ y $g$, incluso tras redondear. Así $S$ es exterior a cada una. Basta una unión de dos sucesos.

En [131, §2] la ampliación a $u=\lceil 10n\log^C(2+\ell)\rceil=o(r)$ da duración $O_{\log}(n\lambda)$ en el tramo movido, pues $u^{-1/3}\sqrt\Lambda+K n^{1/4}/\sqrt u=o(1)$ eligiendo $C$ grande. De la coincidencia en el corte móvil se deduce la proximidad requerida en el fijo. Se usa de [131, §1] la implicación geométrica por duplicación, Greene y el módulo (MC3) de las dos caras. La brecha pequeña admite un corte físico entre las dos salidas, a una unidad de error, y se cancelan las pendientes en el valor total. Resultan dos testigos a presupuesto $K'd$, disjuntas en esas filas con el mismo corte. Se conserva el lado de la marca. En la reflexión se invierten tiempos, filas y lados, sin imponer un desempate reflejado a la canónica original.

Las regularidades son simultáneas y sus excepciones se descartan antes de aplicar (6) de [347]. Para $d=\sqrt{n\lambda}$ se tiene $d\gtrsim\sqrt\ell$ y $d/s_R\lesssim\ell^{-\rho/2}$. Cabe elegir un margen positivo menor en [130], [131] y [347], también al cambiar $r$ por $\bar r$. Queda $(d/s_R)^3\lesssim n^{3/2}/r$ y se obtiene (2) sin costo por posibles ubicaciones del corte.

En (3) distingo el radio inicial del pivote y el de la banda privada de [131, §3]. Esta última conserva el radio de la prueba de una omisión, aun si el inicial del pivote se aumenta a otra potencia del logaritmo. Se fija $L_0$ mayor que ambos desplazamientos posibles, con el margen de [131]. En la frontera exterior $i\pm L_0$ los cortes ya están próximos **antes** del cambio. La reoptimización entre los cortes de la banda conserva las marcas disjuntas del lado exigido. La comparación en sentido inverso para el óptimo nuevo acota el aumento del libre. El error es $\le KD$ por concentración en duraciones $\le K\lambda$ en las filas privadas. En la copia se pide sólo la geometría, ahora a escala $d=D$.

Escribo $\mathcal X$ para el exterior de la banda antigua, $\mathcal T$ para el ensayo necesario de omisión y $\mathcal T'$ para la unión de los ensayos geométricos en la copia. Retiradas las excepciones conjuntas, la probabilidad a acotar se mayora por
$$
 \mathbb E\big[\mathbf1_S\Pr(\mathcal T\mid\mathcal X)
                        \Pr(\mathcal T'\mid\mathcal X)\big]
 \le K\ell^{-1+\alpha/4}\Pr(S\cap\mathcal T')+O_{A_*}(\ell^{-A_*}).
$$
En efecto $S$ y la cuenta $Z$ son exteriores, el ensayo privado cuesta $KZ/\ell$ y $Z>\ell^{\alpha/4}$ tiene probabilidad de potencia arbitraria. La banda nueva puede estar dentro de las $2R$ filas de [347]. La estimación se aplica en la **ley marginal ordinaria de la copia** al último factor, obteniendo $C_\alpha\ell^{\alpha/4}P/r$ más excepción. No se condiciona (6) de [347] a $\mathcal X$, ni se exige que la omisión persista tras el recambio.

## 2. Las tres masas de (4) y la cancelación

La ley restringida al pivote de $i$ se integra en $z$ sin normalizar. Se fija $K_1$ de [132, (7)] suficientemente grande para la potencia de fallo, luego $n_0$ polilogarítmico con $K_1=o(\sqrt{n_0})$ según [133, §3]. Para $\rho$ pequeño frente a la potencia inferior de $r$ y a la pérdida permitida, $n_*$ crece como potencia, $n_*\le M^{2/3}$ y $n_*\le\ell^2$. Todos los índices $i+j$ con $0\le j\le n_0$ son interiores a $(l,g)$.

* Para $n<n_*$, $I_n$ implica fallo a $2n$. Por [132, (8)] y [151, §2] basta $\mathcal A_{i,2n,\bar r}$ en uno de los lados tras retirar [132, (6)] fallida. Al insertar en $i$ se conservan las cadenas ignorando la nueva marca, con déficit aumentado a lo sumo en uno. Si el tiempo coincide con el corte se toma el mismo lado en ambas. El evento ampliado en la imagen es común a todas las posibles preimágenes. Por [05, §2], $W_0=1$ permite cobrar a lo sumo $K\ell$ saltos de la canónica en la fila, por duración y concentración. Con (2) da la primera línea.
* En $n_*$ basta la misma inserción sin fallo geométrico. La prueba de [249, (2)] sólo usa una banda polilogarítmica y los márgenes de la raíz en esta cuenta. Es válida también para $H>\ell$.
* Si ningún radio sirve falla $n_0$. Se descompone $|W|$ por suma de módulos y se inserta en $i+j$ para $W_j$. Los términos $j=0,1$ cuestan $K\ell p^2$ y $O(p)$ por la cuenta anterior y la unicidad del salto positivo desde $i$, respectivamente. Se multiplican por (2) en $n_0$. Para $j\ge2$ la canónica de la imagen omite $i+1$, de modo que basta (3) con pérdidas menores. El número de términos y sus pesos son polilogarítmicos.

En los tres casos el soporte queda intacto por la inserción. Los fallos previos se integran a horizonte polinómico y los posteriores al contar saltos se pagan con momentos del total de marcas. Esto justifica las tres líneas de (4).

Las informaciones $\mathcal F_n$ decrecen al crecer el radio, por lo que el mayor éxito $I_n$ se decide en $\mathcal F_n$ sin herencia de éxitos. Se elige una versión medible del test en sus relojes y se lee $Y_n$ en la primera alternativa de la fibra que cumpla [132, (3)], o cero si no existe. En $I_n$ coinciden el valor y su indicador de soporte en toda esa parte por las dos pruebas de identidad. El resto tiene medida de potencia arbitraria. Se promedia $W$ en la fibra **entera**, utilizando $Y_n I_n$ fuera de esa media.

Dados los totales $X,Y'$ de la fibra, $v=n^2/((n+X)(n+Y'))$ satisface $|v-p|\le Kp/\sqrt n$. La ley uniforme de [132, (1)] permite quitar paredes individuales, conservando el orden, a costo arbitrario por [05, §5]. Para $1\le j\le4$ el cociente de composiciones con $j$ ceros iniciales es $v^j(1+O(1/n))$, pues $H_{n-j}/H_n=1+O(1/n)$ con los totales fijos. La suma generatriz de los coeficientes del salto vale $(v-p)^2/(1-v)^2$. El error del primer término contiene el factor $g_p(1)=O(p)$ y los términos desde el cuarto están dominados en módulo por $K W_4$. El precio $K(p^2/n+p^4)$ cabe en $K'p^2/n$ hasta $n=\ell^2$, como en [155, §2] y [340, §3]. Así, a radios menores que el máximo, la suma es a lo sumo
$$
 C_\alpha K\ell^{-1+\alpha}P\,\sqrt{n_*}/r
    \le C_\alpha K\ell^{-1+\alpha}P r^{-2/3}
$$
más el error arbitrario. El mayor radio paga $K\ell^{-1+\rho}P r^{-2/3}$. El término sin éxito paga a lo sumo el de los radios menores. Esto da (5) aun para $P$ superpolinómicamente pequeño, conservando aditivo el error.

## 3. Puntas, signo y centrado

El regreso de Mecke se aplica por separado para cada predecesor. Por [133, §4] la suma de pesos ensayada es
$$
 N_I-2ph+p^2(h+L_I)
$$
salvo las omisiones cercanas a las puntas y $O(K/\ell)$ en regularidad. Cada fila ensayada en la corrección de puntas dista al menos $r-n_0-1$ de los relojes exteriores. Sirve la prueba de [339, (2)] con $a=\lfloor r/30\rfloor$, pues la banda de $9a$ filas es interior, $a$ crece como potencia y $a/M\le\ell^{-c_2}$. En [136, (3)] se pide sólo el soporte exterior con presupuesto $u=1$. No se usa para ello la conclusión global de [339, (1)] por encima de su rango.

En las duraciones simultáneas de [08, §§1–2] la aproximación de $L_I$ es $h(\lambda+2D)+(1+1/D)(V_I-\lambda h)+O(Ks_h)$. De $p^2(1+\lambda+2D)=p$ y $p'=-p^2(1+1/D)$ sale el signo de (6). Los errores en el soporte se absorben por $\ell^{-1}+p^2s_h\lesssim h^{1/3}/\ell\le q_h r^{-2/3}$. Las excepciones se suman en una ventana de grado fijo.

[151, (3)] cuesta $C_\epsilon\ell^\epsilon q_h/s_r$ por pieza. La estimación por fila de [20, §2] y su extensión [134, §1] se aplican con $\lfloor r/4\rfloor$ o un redondeo comparable. Se retiene $1/s_r$ aun para $r>\ell^{3/2}$. Con $a_j=2^j h_0$, la distancia disponible antes de cada pieza es al menos $a_j$ y el tamaño final es $<3a_j$. El otro margen supera $h/8$ y $h_0$ tiene una potencia inferior común. Por lo tanto se pueden sumar $q_h r^{-2/3}$ y $q_h/s_r$ por dos series geométricas de exponentes $1/3$ y $2/3$. Los cortes de todas las piezas pertenecen a una sola canónica, lo que conserva $V_J$.

Para centrar se resta la misma cuenta con test uno multiplicada por $\mathbb E Y$, de módulo $\le P$. Se usa exactamente [155, (4)] para el residuo colectivo **centrado**, extendido en [340, §3] a $H\le\ell^3$. Su precio carece del factor $P$. Los errores arbitrarios restantes se absorben por $q_H/s_H=H^{2/3}\ell^{-3/2}$. Esto da (1).

## 4. Inserción en [156]

En los datos cortos de [152, §1], $p_0=\max J-f+m\asymp H$ y la raíz reducida tiene pendiente $\lambda$. Sólo se usa esa raíz para la lista. La lectura y los sucesos que detectan sus cambios se mantienen en los relojes originales. Por [339, §2] las propiedades 1–3 de [152, §2] persisten, con la propiedad 3 aplicada a todos los indicadores de la partición común de cada producto de [156]. En efecto, para un índice admisible ninguna división de esa partición toca $I_i$ y las otras restricciones de admisibilidad son deterministas. Como $d^2/w_H$ pierde una potencia, las $j+1$ particiones sirven para cualquier orden fijo $j$.

La precisión añadida a §5 es pertinente. El valor de $\Psi_0$ por sí solo no localiza un índice. En [156, (3)–(4)] se anula la **diferencia** de dos lecturas con y sin el nodo $i$ cuando $1-e_i^a\ne0$, porque ningún corte relevante cae en $I_i$. Esto se aplica también a las dos bases del término $\Delta_k$ y a la lectura de duración. Los pesos y factores auxiliares de índices separados quedan fijos en la fibra de $i$. La media de cada suma seleccionada de orden positivo es arbitrariamente pequeña en potencias por el mismo cambio con lectura constante.

Para el soporte, un producto seleccionado no nulo exige un índice con $g(x_j)>0$ y por tanto una omisión del prefijo original en $A$ a déficit global $\le K s_H$ en la raíz reducida. Los radios $r_i=\lfloor\min(H,f-i)/20\rfloor$ son $\gtrsim m$ y $H^{1/6}/\sqrt{r_i}\lesssim\ell^{-\omega/6}$. Se justifica así el uso de [250, §§2–3] con el margen de [339, §2] en vez de $m\ge\sqrt\ell$. La suma de $(H/r_i)^{5/6}$ sobre $i\in A$ es $O(H)$, sin multiplicación por la cantidad de nodos. La probabilidad que cubre todos esos productos es $\le C_\alpha\ell^\alpha q_H$.

Para orden uno, $d\ge D\ell^\eta$ implica $d\ge\sqrt\ell\,\ell^{\eta'}$ para $0<\eta'<\eta$ y $\ell$ grande. La regla interior de desplazamiento a tope $B=b$ prolongada en todo el corredor cumple [338, §1]. Por celda seleccionada las restricciones dejan $O_n(1)$ segmentos consecutivos. [346, (6)] se aplica simultáneamente a éstos, conservando los desplazamientos nulos en las puntas del telescopado original. Para órdenes $j\ge2$ se usa $T_d^j\le T_d^2$ en [156, (2)]. El truncado escalar mantiene el soporte y la lectura hasta $f$ y desde $\max J+m+1$. Así (1) con $|J|\asymp H$ cobra a lo sumo, a pérdidas arbitrarias,
$$
 T_d(d/s_m+T_d)q_H(q_H H^{-2/3}+1/s_H).
$$
Los precios de [156, (5)–(6)] conservan $L_H((d/s_m)^4+b/d+T_d^n)$. En [156, (7)] el factor $|\kappa_D p'|w_H\lesssim q_H H^{-1/3}$ da $T_d^{j-1}q_H^2H^{-1/3} b/s_H$. El orden uno no gana $T_d$. La suma hasta orden fijo prueba (7). No se ha condicionado la ley a la selección ni a la ocurrencia del soporte.

## 5. Versiones cotejadas

Prefijos SHA-256 de los textos usados, además de los dos indicados al inicio. La revisión de [347] corresponde a 74ae9fe30bc72919.

**Regularidad y medida de pivote**

* [03, (7), (13)](03_puente_todas_las_escalas.md) b8acf0e67e56bfe0.
* [05, §§1–2 y 5](05_conteo_interior.md) 39da3a4378805f2e.
* [07, (MC3)](07_tres_brazos.md) 8ccef29692a96d46.
* [08, §§1–3](08_geometria_minima.md) e290b22afb1755c4.
* [130, §1](130_dos_cadenas_disjuntas_con_una_salida_comun.md) 89ff194cf1a01285.
* [131, §§1–3](131_salidas_proximas_y_marca_de_una_omision.md) 26f6623e4467947a.
* [132, §§1–3](132_influencia_de_una_fibra_espacial_en_los_relojes_lejanos.md) be17e02e0c1de879.
* [133, §§2–4](133_correlacion_del_conteo_con_duracion_y_relojes_anteriores.md) 8ce5392a19b997ad.
* [249, §2](249_test_exterior_de_soporte_pequeno.md) ddaf3d3136cedcc1.

**Errores individuales y residuo**

* [20, §2](20_pisos_y_costos.md) ebd67293dde34abb.
* [134, §1](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) ea0e4100e2c76963.
* [136, §§2–3](136_precio_de_dos_omisiones_en_la_malla.md) 5cefd1c4237c5d20.
* [151, §§1–3](151_costos_con_relojes_en_ambos_exteriores.md) fe22fac5798d5dff.
* [155, §§2 y 4–5](155_centrar_el_residuo_con_dos_exteriores.md) ebb068e2923cd977.
* [339, §§1–2](339_errores_de_punta_con_un_test_exterior_separado.md) 7dfe99c5981b76f8.
* [340, §3](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) 206eaa709a4ecfe5.

**Selección y desplazamientos**

* [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de.
* [125, §§1–3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) 6071775aa29ce05a.
* [126, §§2–3](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256.
* [152, §§1–3](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf.
* [156, §§2–6](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231.
* [250, §§2–3](250_probabilidad_de_activar_los_nodos_seleccionados.md) bfe9a02ea9cba2c4.
* [337, §1](337_contar_brechas_pequenas_en_tiempos_separados.md) adc9cc1f1bbfd91c.
* [338, §§1 y 5](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) 05a27d2dd2465782.
* [345, §3](345_tres_correcciones_con_resto_de_orden_487_sobre_222.md) c0776eee1a580634.
* [346, §5](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) b0cc7475faa841da.
