# Revisión independiente de [414] · Selección exterior a una pieza

**15 de diciembre de 2026. Dictamen favorable.** Revisé [414, §§1–3](414_seleccion_en_los_relojes_exteriores_a_una_pieza.md), SHA-256 6743342ecb544d0d5dd09ad73d1522fab2508b831932db0bac56a5409c47af9d. Obtengo las tres propiedades de los indicadores y (1)–(3) en la ley ordinaria de la raíz determinista. La precisión que pedí sobre $S$ está incorporada en §3. Al retirar en memoria sólo la palabra «determinista» en ese lugar se recupera la versión inicial a63f905cbbac60d9. No encuentro una objeción pendiente.

## 1. Conservación del corte con la pieza intermedia

Los márgenes dan
$$
 m\ge\ell^{6\eta},\qquad \ell^{3\eta}\le r\le m\ell^{-3\eta}+1,\qquad
 s_r\asymp a,\qquad w_r\asymp a^2,\qquad r/M=O(\ell^{-4\eta}).
$$
Se retiran $p_0=h+2r-2\asymp r$ filas. Se tiene $l_0\ge f+m+1-r>f$, y los márgenes macroscópicos subsisten en $M'=M-p_0$. Las restricciones y la traslación en filas disjuntas producen exactamente relojes independientes de tasa uno sobre $[0,M'\lambda]$. Para cortes del corredor, los perfiles $C$ y $B_f$ son los mismos, pues las recurrencias directas de [124, §1] sólo usan la palabra hasta el corte. La reducción del horizonte sí puede alterar datos terminales. Aquí no se utilizan para comparar las brechas.

Para una testigo original de déficit $\le K_1a$ que pasa por $x$ en $f$, [08, (2)] sitúa sus cortes macroscópicos en los corredores de ancho $K w_M$. En particular su corte $y$ en $l_0$ cabe en el horizonte reducido. La duración en las filas eliminadas es $p_0\lambda+u$ con $|u|\le K w_r$ porque $K_1a/s_{p_0}$ es polilogarítmico y $p_0$ crece como potencia. Con $\mu=1+\lambda^{-1/2}$ y $G=p_0(\lambda+2\sqrt\lambda)$, [113, (10)] a la pendiente efectiva y Taylor dan para el libre del tramo
$$
 G+\mu u+O(Ka),\qquad
 \frac{u^2}{p_0\lambda^{3/2}}\le K\sqrt\ell\,r^{1/3}.
$$
Para el sufijo desde $g_0$ quedan $n=M-g_0+1\asymp M$ filas. En tiempo invertido se pasa de longitud $T-y-p_0\lambda$ a $T-y-p_0\lambda-u$. Ambas están en $n\lambda+[-K,K]w_M$ y $|u|\ll\lambda n^{2/3}$. Por [07, (MC3)] la diferencia es $-\mu u+O(Ka)$ para ambos signos de $u$, también en los lados de las marcas.

El tramo entre $f$ y $l_0$ se conserva íntegro hasta $y$. Unido al sufijo desde $y+p_0\lambda$ trasladado, el premio de la parte conservada hasta $y$ más ese libre queda acotado por $\bar R(x)$. De aquí $L-K_1a\le\bar R(x)+G+Ka$. A la inversa, en el corte de un óptimo reducido en $l_0$ se insertan las filas retiradas a duración exacta $p_0\lambda$. Excluir las marcas extremas cuesta como máximo dos y preserva los lados de los tramos exteriores. Así $L\ge\bar L+G-Ka$, que da (2). No se necesita estimar la duración de la distancia entre $f$ y la pieza mediante la escala de ésta.

## 2. Paridades, número de índices y brecha

Ampliada la malla de forma determinista, cada máximo reducido tiene un nodo de cada paridad a distancia $\le 2a^2$ en la regularidad. En el perfil reducido en $f$ las derivas de las dos caras son opuestas. Por [07, (MC3)] la oscilación para separaciones $\le(K_2+4)a^2$ es $\le Ka$, pues este ancho es $o(w_{M'})$. Para activar $e_j$ se compara un corte de $I_j$ de (2) con $x_{j-1}$, a distancia $\le2a^2$, y se usa que el máximo de la paridad contraria es $\le\bar L$. Para deducir la tercera propiedad se emplea la cota inversa de ese máximo, $\ge\bar L-Ka$. Así $K_5$ puede fijarse antes de elegir el $K_3$ correspondiente a cada $K_2$.

El máximo y el nodo de referencia sólo consultan $C$ en puntos de paridad contraria a $j$. Ninguno cae en el interior de $I_j$. Los demás datos provienen de las filas posteriores a $f$ fuera de la banda retirada. Esto garantiza la invariancia de $e_j$ en su propia fibra de [125, §3] y evita exigirla para todos los indicadores simultáneamente.

Para [119, (3)] a ancho $a^2\ell^\beta$ en $f$, el cociente del presupuesto con la raíz del ancho es $K_3\ell^{-\beta/2}\le\ell^{-\beta/3}$. El ancho cabe en $w_{M'}$ para el $\beta$ de §2. Cada nodo seleccionado está en una celda relevante. Los momentos altos acotan su número de celdas por $\ell^\beta$ salvo fallo arbitrario y cada una contiene $\le2+\ell^\beta$ nodos. Se obtiene el tope solicitado.

Si hay una brecha pequeña en $z$, la duplicación de [124, §3] y Greene producen dos cadenas disjuntas en la palabra duplicada con suma $C(z)+B_f(z)$. Como cada una vale a lo sumo $C(z)$, ambas valen al menos $C(z)-G_f(z)$. Antes de las últimas $m$ filas se sustituye el tramo de copias en cada cadena por un prefijo libre real hasta su cruce. El orden decreciente de cada par duplicado impide cobrar dos veces un aumento en la misma cadena. La sustitución mantiene la disjunción en las $m$ filas finales y el corte común $z$ en $f$. Completando por el mismo libre reducido salen dos cadenas de déficit $\le(K_2+K_3)a$. [130, (1)] en $M'$ da directamente (1), sin pérdida por contar índices. La condición $m\le\ell$ sólo se agrega en §3.

## 3. Omitir y conservar la pareja en la copia

El prefijo de $\mathcal D_j$ hasta $t$ se completa en la raíz reducida a déficit $\le(K_2+K_3)a$. Conserva el déficit local exigido, que es una hipótesis adicional del ensayo. Para $d_0=1$ se tiene además la pareja de §2 en un corte $z$ posiblemente distinto. Se olvidan los indicadores y la brecha después de obtener estas existencias. La primera línea de [408, (4)] con $T_k$ omitido requiere repetir su argumento. Verifiqué los pasos siguientes.

* Para cada $i\in S$ fijo las $9r$ filas dejan márgenes macroscópicos y terminan antes de las últimas $m'=\lfloor m/2\rfloor$ filas hasta $f$, incluso si $i=f-m$. [08, (2)] controla a la vez las duraciones de las testigos y de un óptimo de la copia en $9r\lambda+[-K,K]w_r$. Por [113, (10)] los dos libres locales a iguales extremos distan $\le Ka$. Pasando el nuevo óptimo a la caja anterior y las testigos en sentido inverso se conserva un presupuesto $K'a$ en la copia con los mismos cortes exteriores. Subsisten la salida común y la disjunción en las $m'$ filas.
* En la entrada, [119, (3)] con ancho $w_r\ell^\delta$ admite ese umbral por $s_r\asymp a$ y $r/M'=O(\ell^{-4\eta})$. Se trunca a $\ell^\delta$ celdas, se subdivide a ancho $w_r$ y por cada subdivisión bastan $O(K)$ salidas compatibles con la duración original. La lista de $\le K\ell^{2\delta}$ pares y el suceso de pareja en la copia se leen sin la banda antigua. Al quitar las regularidades, esa banda sigue teniendo su ley producto condicional en toda la caja nueva.
* [341, (2)] admite celdas de ancho $\le w_r$ con diferencia de centros $9r\lambda+O(Kw_r)$, fila central interior y umbral $\ell^\zeta\le\ell^{1/4}$. Acepta testigos no canónicas. Se paga por par $C_\delta\ell^{-1+\delta+4\zeta}$ y en toda la lista $\le C'_\delta\ell^{-1+4\delta+4\zeta}$. El costo de la pareja en la copia es $\le K(a/s_m)^4$ por [130, (1)] con $m'$ y margen de potencia reducido. Para $d_0=0$ este costo es uno.
* Se suma en las $R_0$ filas deterministas, sin ninguna independencia entre bandas de filas distintas. Tomando $4\delta+4\zeta<\epsilon$ con holgura para los polilogaritmos se obtiene (3). Todas las excepciones son absorbibles por las cotas polinómicas de tamaños y escalas. Si $S$ es vacío la afirmación es inmediata.

## Entradas cotejadas

Prefijos SHA-256 de las fuentes para las implicaciones anteriores.

* [07](07_tres_brazos.md) `8ccef29692a96d46`.
* [08](08_geometria_minima.md) `e290b22afb1755c4`.
* [113](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`.
* [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`.
* [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`.
* [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`.
* [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`.
* [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`.
* [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`.
* [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`.
* [408](408_omision_y_nodo_malo_con_testigos_distintas.md) `1f62bd42e40e41ca`.
* [Dictamen de 408](revision_408.md) `e4212a74658eb96b`.
