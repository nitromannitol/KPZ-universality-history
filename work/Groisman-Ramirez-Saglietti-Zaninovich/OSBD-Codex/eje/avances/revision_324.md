# Revisión independiente de [324] · Omisión de la losa y factorización

**15 de diciembre de 2026 UTC. Dictamen favorable.** Verifiqué [324](324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md), SHA-256 `2673da7a335c1002a23a6674f02d5a21424b1f1ce5fe5c31b20c40ad536c916d`. La extensión para alturas enteras añadida respecto de `2119d1e7ffc1f1da` resuelve la precisión sobre la deriva fraccionaria. Se sostienen (1) y (2) para $M,n$ suficientemente grandes sin relación entre ambos. Junto con [323, (1)] esto verifica **las dos hipótesis de [305, (1)]** en cualquier compacto de precios reducidos negativos, en particular con $P_0=40$. No encontré objeciones pendientes.

## 1. Insumos y alcance

Los identificadores cortos son prefijos SHA-256. Tomé los resultados ya revisados en los siguientes alcances.

| Fuente local | Versión | Uso |
|---|---|---|
| [254, §§1,2,4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) | `5e8145f894c93269` | Fondo sin las inserciones, cono de dos puntas y conservación del estado al contraer |
| [271, §1](271_secantes_uniformes_en_precios_y_velocidades_reducidos.md) | `c7842253db8d9aeb` | Velocidad en un compacto de precios reducidos negativos |
| [278, (1)](278_corriente_browniana_en_toda_duracion_divergente.md) | `5fa9c61ca189ef26` | Corriente física centrada a fila y cortes deterministas |
| [282, (1),(4)](282_transitos_en_unidades_del_eje_y_escala_local.md) | `3d1fa026e6cc9e0e` | Confinamiento ordinario de todos los óptimos, empates incluidos |
| [285, §2](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) | `4357eff51d482a00` | Reloj con factor cuatro, sin presuponer [285, (9)] |
| [304, §1](304_transporte_de_ventanas_a_precios_reducidos.md) | `570a3d53be911229` | Masa y comparación con $B_{0n}$ para una lista finita |
| [305, §1](305_de_la_comparacion_de_contactos_a_la_curvatura_uniforme.md) | `b475554bbd3bd301` | Hipótesis a probar |
| [306, §§1–2 y final de §4](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md) | `0694ac8c487c7e4c` | Causalidad, pesos, traslado por niveles e intensidad |
| [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md) | `06e004084e229077` | $M=c^{-1/2}$, marco transversal y potencias del reloj |
| [308, (7)](308_ramas_y_localizacion_uniforme_del_contacto.md) | `f0e7c89fde017d84` | Localización bajo $\nu_n$ |
| [318, §§1,5](318_las_celdas_y_sus_datos_exteriores.md) | `32f6ab8406b10f66` | Geometría de todas las celdas deterministas y sus márgenes |
| [322, §1](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md) | `3e976362cd99989f` | Información $G_j$ y proyección $g_j$ |
| [323, (1)](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md) | `55afe5052117095f` | Comparación de masas y desviación en primera norma de la etiqueta condicional |

Cotejé en sólo lectura [51, líneas 2–52](../../avances/auditoria_kpz/prueba/51_factorizar.md), `f89b4836e4b2742a`, [la revisión de la parada, §5](../../avances/auditoria_kpz/lecturas/parada.md), `031c7d588cc22c4f`, y [la de las listas, líneas 11–29](../../avances/auditoria_kpz/lecturas/browniano.md), `6d142f9c97972021`. La ampliación a multiplicidad arbitraria se explica en el conjunto de esas líneas. El esquema interior usa aumentos crudos y alcances de conos a precios en un compacto físico. Aquí se recalculan los dos costos. Para la retirada del sesgo comprobé además [17, líneas 73–106](../../avances/auditoria_kpz/prueba/17_contactos.md), `054ba929901b8b99`, con la uniformización de [304, §1] y [su revisión, §2](revision_304.md). La cota por suma de costos es posterior a retirar el pasado a lista y precio fijos. El umbral de potencia de [304, §4] concierne la aplicación de la ecuación de transporte.

## 2. Información y lista determinista

Fijo el precio y uso el mismo $W$ y el mismo $j_0$ que [323, §1]. Con $\theta=8/25$, $\Theta=7/20$, la condición $B_{T_n}=\sqrt n$ da
$$
   d n^{10/7}\le T_n\le C n^{25/16}.
$$
Se puede elegir $\epsilon>0$ dentro del alcance de [308, (7)] con $10/7-\epsilon/2>1$, $25/16+\epsilon<2$ y $1+\epsilon<3/2$. Así, salvo el costo de esa fórmula, la celda del punto está en la lista $\mathscr C$ de [324, §2]. Para $S=2^{j_0}$ vale $n^{2/5}/2<S\le n^{2/5}$. Una cota suficiente es
$$
 \#\mathscr C\le C(1+n^2/S)(1+n^{3/2}/d_{j_0})\le C n^{7/2}.
$$
Se cuentan intervalos en tiempo reducido y posición transversal. Por la semianchura temporal $S/2$ de la celda y los cortes $t_\pm=t_C\pm2S$, se cumple $n/2\le -t_+\le 2n^2$. Todos los puntos de esas celdas tienen un margen temporal de al menos $3S/2$ hasta los cortes. La pertenencia de la **celda** a la lista se lee en $G_{j_0}$, aun si el punto preciso no se conoce.

El ancla de cada cálculo está en la fila cero en $t_-$. Rehacer el anclaje cambia las alturas terminales en una misma constante. Por [306, §1] todo $h^-$ con esta ancla es función de los relojes anteriores. Análogamente la evolución desde una entrada dada en $t_+$ emplea sólo relojes posteriores. Ambas partes son exteriores a $U_C$ salvo las fronteras deterministas nulas. La propagación se puede evaluar fila por fila en conos casi seguramente finitos a tiempo físico finito, sin estimar cuántas filas contienen. Estos hechos valen a la vez en la lista por ser determinista y finita. Los nulos ordinarios del fondo siguen siendo nulos bajo la marginal de $\nu_n$, de densidad $\mathcal I_{0n}/\mathfrak m_n$. Se obtiene un test medible en el par celda y exterior de [322] al poner cero en las demás celdas.

Verifiqué la extensión de las líneas 35–39. Para $a\ge b$,
$$
   \int_0^1|\lfloor a+u\rfloor-\lfloor b+u\rfloor|\,du=a-b
$$
por orden y por la integral del piso. Al variar una sola coordenada las demás permanecen idénticas con el mismo $u$, luego se conserva su costo. La periodicidad por suma entera común da invariancia por cualquier traslación real al integrar en un período. Se recuperan los valores enteros y la norma suprema. Así se puede suprimir la deriva **al evaluar el test**, manteniéndola en la diferencia de alturas que se va a estimar. Esta integral es determinista y no supone añadir un auxiliar dependiente del punto.

## 3. Dos localizaciones en la ley ordinaria

Sea $T=-t_+$ y sean $K_C(z,y)$ los premios físicos posteriores desde $z$ a $y$, con $-\infty$ si no hay acceso. Defino el error terminal con signo
$$
   \Delta_C(y)=
     \max_z(h_z^++K_C(z,y))-
     \max_z(\widehat h_z^++K_C(z,y)),\qquad
   \widehat h_z^+=h_z^-+4j_p M^2S .
$$
Al menos la opción vertical da acceso. Los dos máximos usan exactamente los mismos premios. El perfil real tiene incrementos estacionarios en $t_+$, y el artificial los de $t_-$. Ambos son conjuntamente independientes del futuro de $t_+$ **para la celda determinista en la ley ordinaria**. Las constantes de anclaje se pueden restar separadamente para averiguar los orígenes. Al calcular $\Delta_C$ se conserva una sola ancla.

Para el paso $\delta=1/(2B_T)$ se cumple
$$
 T w_\delta(p)\le T w_{1/B_T}(p)\le 4B_T^2=\delta^{-2}.
$$
Esto comprueba la hipótesis exacta de [282, (4)], con el precio de prueba igual al central y radio base $4R_T$. Como $C_M(p)=1$, un origen hacia $y$ se centra en $y-T=y+t_+$. Para $|y|\le n^2$ dicho centro tiene módulo $\le3n^2$ y $R_T\le C n^{4\Theta}$. Para rebasar $n^4$ en módulo hay que superar por lo menos $d n^{4-4\Theta}=d n^{13/5}$ radios base. En cada problema el fallo cuesta a lo sumo $C_q n^{-13q/5}$ a orden fijo $q$. Se cubren incluso los empates.

En las filas $|z|\le n^4$, las diferencias de entrada se calculan en la **misma fila** y en tiempo físico. Por [278, (1)],
$$
 \|h_z^+-\widehat h_z^+\|_l
   =\|h_z^+-h_z^--4j_p M^2 S\|_l
   \le C l^3 \sqrt{1+4M^2 S}\le C_l M n^{1/5}.
$$
Éste es el signo de la deriva que se necesita. No se desplaza la fila al omitir la losa. Escribo $A_n=M n^{9/20}$. Markov al nivel $A_n/2$ cuesta $C_l n^{-l/4}$ por fila de entrada. Cuando ambos máximos se realizan en el intervalo, su diferencia se acota por el máximo de las diferencias absolutas de entrada allí, comparando en los dos sentidos. Se pueden ignorar los $z$ sin acceso en los dos máximos. La unión sobre $\mathscr C$, filas de destino para la localización y filas de entrada para la corriente da
$$
 \mathbb P(\mathcal A)
 =\mathbb P\left\{\max_{C\in\mathscr C,\ |y|\le n^2}
                         |\Delta_C(y)|>A_n/2\right\}
 \le C_q n^{11/2-13q/5}+C_l n^{15/2-l/4}.
$$
Dados los órdenes se eligen los umbrales de $M,n$. Para el costo $O(n^{-2})$ bastan $q=4,l=40$. La unión no consulta las marcas una a una ni exige que el cono posterior de dependencia sea pequeño.

## 4. Implicación necesaria para [306, (3)]

Bajo $\nu_n$ uso el evento $E$ de que la celda $C$ del punto esté en $\mathscr C$ y algún $|y|\le n^2$ tenga $|\Delta_C(y)|>A_n$. Aquí $C$ es la celda **de partida**. Tomo $L=\lceil N\rceil$ para el corte $m_i+k_i\le L$. Aunque es mayor que el usado en [318, §5], las operaciones ocurren en $[u-M^{-2},u]$ en tiempo reducido y a distancia transversal $\le L+2+M^{-2}$ del punto. Ello cabe en los márgenes pues $S\asymp n^{2/5}$ y $R_S\ge d n^{4\theta/5}$. En particular quedan intactas la altura anclada de entrada en $t_-$ y todas las marcas posteriores a $t_+$. El cálculo artificial para esa celda queda idéntico.

Por [254, §4] se conserva el orden de las actualizaciones de filas iguales o vecinas y con ello el perfil en $u$ después de contraer, antes de insertar. El vacío en las cuatro filas permite pasar la primera inserción hasta inmediatamente antes de la segunda en la comparación del estado. Para $a=i+1$, en alturas físicas previas $h$ los incrementos resultantes son
$$
 f_i,\qquad
 1+\max(h_a,h_i+f_i)-h_a\le f_a+f_i\le L.
$$
Los demás son cero. La evolución posterior por los mismos máximos preserva el orden entre el perfil original y su traslación por $L$. Esta comparación vale para cada destino terminal y da $|\Delta'_C(y)-\Delta_C(y)|\le L$. Sirve para ambos signos del error, incluso si el óptimo cambia. Como $L<A_n/2$, el ambiente modificado verifica $\mathcal A$ para casi todo primer tiempo de inserción.

El evento $\mathcal A$ está definido por **toda la lista determinista** y por los relojes de llegada. Es un solo evento ordinario para todo punto. Puede depender del interior. No se exige que la llegada identifique $C$ ni que conserve los orígenes, el contacto o la posición de una separación. No hay auxiliares retenidos. El tiempo físico de la segunda inserción se integra con $M^2du$ en la coordenada reducida, igual que la intensidad correspondiente en Mecke. La primera inserción se sortea en un intervalo de longitud física $1/(L+1)$ como en [306, §2]. Por (3) de esa nota y $\mathfrak m_n\ge1/2$,
$$
  \nu_n(E)\le C L^3 n^{-2}+C e^{-d L}\le C' e^{-d'N}.
$$
La forma del evento evita suponer una ley de equilibrio condicional al punto marcado. En particular una cota sobre la mera probabilidad ordinaria de perder el confinamiento habría sido insuficiente sin la implicación que se acaba de verificar.

## 5. Listas, retirada del sesgo y unidades finales

Reunir las repeticiones de una fila cuesta a lo sumo la suma de los costos de sus apariciones, por telescopado. Se agregan $0,n$ con costo cero si faltan. La unión anterior cubre todas las filas distintas del radio, incluso para multiplicidad arbitraria. Tras normalizar el paréntesis de [324, (1)] a lo sumo uno, en la lista y fuera de $E$ el error del test es a lo sumo $A_n\sum_z L_z\le n^{-1/20}$. En el resto basta dos. Con el fallo de localización de [308, (7)] se obtiene [324, (2)]. El caso de norma nula es inmediato.

Pongo $\bar Z=j_p/(2\mathfrak m_n)$. Al descomponer la covarianza, el término con $\widehat\Phi$ es $\mathbb E_{\nu_n}[(g_{j_0}-\bar Z)\widehat\Phi]$, acotado por [323, (1)] en primera norma. El otro se controla con (2) porque $|Z_*-\bar Z|\le1$. Como $\log n/\log\log n$ domina $N^{1/5}$, resulta el costo $C e^{-dN^{1/5}}$. Para el fondo sin inserciones la identidad exacta es
$$
 j_p(\mathbb E_{\nu_n}\Phi-\mathbb E\Phi)
    =\int B_{0n}\Phi\,d\lambda-j_p\mathbb E\Phi
        -2\mathfrak m_n\operatorname{Cov}_{\nu_n}(Z_*,\Phi).
$$
El primer error es $\le C\sum_z L_z\le C/(M\sqrt n)$ por [304, (1)]. Se divide por $j_p\ge1$. La marginal marcada da $\mathbb E(\mathcal I_{0n}\Phi)=\mathfrak m_n\mathbb E_{\nu_n}\Phi$. Multiplicando por $\mathfrak m_n\le C$ y deshaciendo la normalización se obtiene (1).

Finalmente para $r=M_0 z$ en las unidades de [305] se tiene
$$
 M=\frac{M_0}{\sqrt{C_{M_0}(z)}}\asymp M_0,\qquad
 p=z\sqrt{C_{M_0}(z)}\longrightarrow -1
$$
uniformemente en el compacto negativo por [271, §1]. Es el mismo cambio en las dos distancias, con idéntico precio físico y pesos en alturas físicas. Basta reemplazar $M$ por $C M_0$ en el costo Lipschitz. El exponencial en $N^{1/5}$ se acota por $C(\log(2+n))^{-1024}$. Así queda satisfecha la premisa de [la implicación revisada de 305](revision_305.md). Las estimaciones son uniformes para cada elección determinista de parámetros y test. La selección de la celda por los relojes y el punto sí está incluida en (2). No se afirma un control para listas o funciones arbitrariamente seleccionadas con información adicional del ambiente, ni se eliminan aquí las hipótesis interiores separadas del empalme de [292, §2].
