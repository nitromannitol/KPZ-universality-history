# Revisión adversarial de [417] · Separación del conteo

**15 de diciembre de 2026. Dictamen favorable.** Verifiqué [417, §§1–4](417_separacion_del_conteo_en_la_suma_simple_de_las_retiradas.md), SHA-256 fd3ab3fab14bcf7e9ae45822024bd0b798e1d1110d2167e1607e47f644a42c54. Obtengo (1) con los cinco juegos de factores de la tabla y los costos de (2). Las precisiones solicitadas sobre las fuentes de los órdenes superiores y el retiro de $m$ filas adicionales para el test de $Y_J$ están incorporadas en §§2 y 4. Al revertir en memoria sólo esos dos pasajes recupero la versión 3477333f7e3d87e3. No encuentro objeciones pendientes.

La ley es la ordinaria de los relojes de Poisson independientes de tasa uno en la raíz de $M=\lceil\ell^{120}\rceil$ filas y duración $M\lambda$. La uniformidad corresponde a los datos deterministas de cada clase, con márgenes, compacto para $\lambda/\ell$, exponentes y orden $n$ fijos. La conclusión controla el módulo de la media. No abarca las restas altas de [412, (4)] ni demuestra por sí sola un nuevo balance del árbol.

## 1. Expansión, signos y costos que ya están pagados

Por [117, (1)] en las restas se toma $\delta(A^+,J)-\delta(A^-,J)=\delta(A^+\setminus A^-,J\mid A^-)$. Escribo $e_J$ para el cargo derecho, distinguiéndolo del paso auxiliar. De [126, (4)] y [156, (5)–(6)], con las extensiones de cada caso, los términos que quedan tras pagar la malla son, salvo error arbitrario,
$$
 \sum_{j=1}^{n}(-1)^{j-1}
       \mathbb E[(S_j^+-S_j^-)\,2\Phi(C_f)].
$$
En una alejada se usa $S_j^-=0$ para $j\ge1$. Cada $S_j^\pm$ es la suma completa sin vecinos del signo correspondiente. La selección en los errores de la recurrencia se hizo dentro de sus propias esperanzas. En particular el coeficiente de $S_1$ es positivo y la lectura $2\Phi(C_f)=D_J-e_J$ es común en la regularidad. La identidad de [248, §3] conserva esta misma lectura en la alejada de altura grande.

* Para las cortas, [410, §4] cuando $H\le\ell$ y [389, §4] con [409, (1)] cuando $H>\ell$ permiten $\theta q_R/Q_H$ en el nodo malo, el cotejo inicial y el vecino. En el primer rango $\theta=1$ y en el segundo $Q_H=1$. El resto de orden $n$ lleva sólo $\theta$.
* Para las medias [379, §3] da $\theta$ en todos esos términos. En las alejadas [348, (7)] y [340, (4)] dan uno. Esto reproduce (2), incluido $Q_H^2$ en $L_H$.
* Para $j\ge2$, si $H\le\ell$ la estimación por signo de [348, §5] usa $m^3/H$ mayor que una potencia positiva, incluso en las cortas por [410]. El soporte cuesta $q_H$ a pérdidas arbitrarias. Para las cortas de $H>\ell$ y las medias se conservan los cargos de $v_2$ y las reglas directas de [389] y [379]. Caben en [156, §§2 y 6] y [155, (1)] pues $H\le\ell^{17/10}$ y $m\le\ell^{6/5}$. En la alejada con $H>\ell$ se aplica [340, §§3–4] con el pago a la entrada de [248], válido hasta $\ell^3$. Así, una vez extraída la duración, $T_d^j\le T_d^2$ da el tercer término de (1).

## 2. La suma completa y la omisión en todos los pasos

La igualdad (3) se comprueba cancelando $\kappa_D N_J$ y sus dos correcciones, con $p'(\lambda)=-1/(\sqrt\lambda(1+\sqrt\lambda)^3)$ y $\kappa_D$ uniformemente acotada por [03, (7)]. Se usa la misma canónica libre de últimos cruces para duración y conteo. Las constantes se retiran por [125, (4)] y el número polinómico de nodos. La descomposición en $S X_J$, $S Y_J$ y el producto con la duración se hace **antes de seleccionar**. Esto permite cambiar de selección de un producto a otro.

Para [415, §1] se puede reducir conjuntamente el exponente de margen. Se tiene $m\le H/4$, $|J|\ge H/4$, $H\le\ell^3$, $H/M$ pequeño como potencia y $1\le b_0\le b$. La regla interior en el corredor ampliado es independiente del paso. Las puntas con instrucción cero en [125] no son pesos interiores de la suma inicial. Para los desplazamientos directos sirve el tope $\max(B,2b)$ por [124, (3), (6)] y [338, §1]. En las medias el tope de la diferencia en el corredor es [379, (2)] incluso si $R>\ell$ y los cargos son distintos. Para las cortas con $H>\ell$ se usa [389, §2] con cargos comunes. Para las alejadas de altura grande el pago de [248, §2] se lee hasta $f-m$ y está en $[0,2b]$. [124, §5] preserva su propagación en las fibras y da constancia en intervalos de brecha $>2b$. Aquí se exige margen entre $2b$ y $d$, aun si $B$ es mayor que $d$.

En los casos con precio adicional de omisión, $m\le\ell$. Si en [415, §2] $d\le a\le s_m\ell^{-\delta}$ con $0<\delta<\eta$, entonces
$$
 \ell^{3\eta}\le r=\lceil(a/\sqrt\ell)^3\rceil
       \le m\ell^{-3\delta}+1,\qquad m\ge\ell^{6\eta},\qquad s_r\asymp a .
$$
Por tanto $9r<m/4$ para $\ell$ grande. El mismo conjunto determinista de filas, con margen macroscópico y anterior a las últimas $m$, sirve en todos los niveles.

* En la alejada con $H\le\ell$ el desplazamiento con cargo cero sólo es no nulo si ningún libre del prefijo alcanza todas las visitas de $A$. La restricción de un óptimo a la banda elegida es libre entre sus cortes, por sustitución. Se usa $|A|/\ell\le q_H$.
* En ambas cortas la igualdad de los cargos y la proyección común implican $C^-(x)>C^+(x)$ donde difieren los desplazamientos. Todo óptimo que visita $A^-$ omite alguna fila de la punta $I$. Para todo $x$ del corredor, $x/f$ sigue siendo comparable con $\ell$. [340, (1)] da déficit libre de ese prefijo a lo sumo
$$
 C\ell^{2/5}+C_\rho\ell^\rho(1+\ell^{1/5})
       \le\ell^{9/20}=o(a)
$$
con $\rho>0$ pequeño. Así [08, (2)] da pendiente comparable en las $9r$ filas entre sus cortes. El premio allí es al menos el del óptimo que visita todas las filas de la banda, pues sustituir el tramo por éste respeta los requisitos anteriores aun si intersecta $A^-$. Por [340, (1)] con $9r\le\ell$ el déficit frente al libre local es $\le\ell^\zeta$ tomando una pérdida anterior menor que $\zeta$. Las estimaciones son simultáneas, incluida viabilidad en las cajas comparables, y preceden a la elección de la fila, del nodo y de los cortes. Se usa $R/\ell=q_R$.

Estas implicaciones en el corredor valen en particular para todo umbral $Ka$ de relevancia exigido por [415]. En las medias y alejadas con $H>\ell$ basta $\mathfrak p=1$. El segundo costo de [415, (1)] es absorbible porque $\theta\mathfrak p\le Q_H$ en los cinco casos.

## 3. Estimar y seleccionar la lectura de $Y_J$

Escribiendo $O_i$ para la omisión en la canónica libre,
$$
 Y_J=\left(D_J-\sum_{i\in J}c_i\right)
                +\sum_{i\in J}(c_i-\kappa_D{\bf1}_{O_i}).
$$
Para $H>\ell$ se usa [155, (4)] con [340, §3] para el primer paréntesis centrado. Para la suma se usa la estimación por fila [151, (3)] con los alcances de [155, §2] y [340, §3], incluido [134, §1] en retardos pequeños. Las piezas geométricas de [348, §4] parten de $\min(m,\lfloor|J|/8\rfloor)$ y cada tamaño final $h$ admite retardo $\lfloor h/8\rfloor$ en ambos lados, de potencia positiva. La suma de $h^{2/3}\ell^{-3/2}$ está acotada por $Cq_H/s_H$. Para centrar se usa también el test uno.

Para $H\le\ell$, por [370, (1) y (4)] el paréntesis cuesta en primera norma $H\ell^{-2}+H^{5/3}\ell^{-5/2}$ a pérdidas arbitrarias, es decir $(q_H/s_H)(s_H/\ell+H/\ell)$. En la suma individual [372, §4] y [390, §2] permiten tomar el menor de
$$
 P^{3/4}+\min(1,(\ell^{1/4}/H)^{2/3}),\qquad
 \ell^{1/4}P^{3/4}
$$
tras extraer $q_H/s_H$. El centrado conserva la cota por $|\mathbb E Z_0|\le P$. Así se obtiene (4) sin incluir la estimación del conteo [348, (6)]. Sustituir $|J|$ por $H$ cuesta sólo constantes, también en el mínimo.

Para insertar los selectores de [156] uso $p_0=\max J-f+m\asymp H$. En la alejada con $H>\ell$ se amplía el retiro de [340, §4]. En [152, §2] se conserva la duración de $p_0$ filas a error $K w_H$ por $b=o(s_m)$, la cancelación de pendientes en el exterior y el conteo de celdas por $H/M$ pequeño como potencia. La invariancia sólo usa la admisibilidad de los índices y los valores del libre en las divisiones. No se necesita $m^3/H$ grande para las tres propiedades del selector en esa clase.

Para $D_J-e_J$ se inserta el selector mediante la lectura acotada $2\Phi(C_f)$ de [156, (4)], pagando las excepciones antes y después. Para $N_J$ se define la lectura de un perfil $C'$ mediante el último maximizador de $C'+F$ con lados y la canónica libre del sufijo desde él, como en [134, §2]. En $C'=C_f$ recupera $N_J$ por herencia. Es medible con esos datos y acotada por $H$, luego se puede normalizar en [156, (3)]. Para cada índice admisible el complemento de su selector es invariante en su fibra. En la regularidad, si falta el selector, no existe corte de déficit $\le20b$ en $I_j$. Cambiar sólo el nodo $j$ altera el perfil a lo sumo en $b$ en $I_j$ y en cero fuera. Todo nuevo maximizador tiene déficit original $\le2b$, de modo que el conjunto de máximos queda intacto, incluso en empate. Así se anula la diferencia de lecturas. El fallo se paga por los topes polinómicos y se obtiene la misma sustitución bajo esperanza para $N_J$ y por linealidad para $Y_J$.

La media de la suma seleccionada con los filtros es de potencia arbitrariamente pequeña por [156, §3]. Se puede retirar $\mathbb E Y_J$ antes del recorte. La suma seleccionada, truncada como función de su propio valor y dividida por el tope, sólo consulta hasta $f$ y desde $\max J+m+1$. Quedan ambos márgenes de [348, §1]. No se multiplica por la regularidad ni por un indicador de omisión. Tampoco se reutilizan los selectores por piezas de [415].

## 4. Tabla y duración

En el tope $T_d(d/s_m)F_2+T_d^2$ y a pérdidas arbitrarias obtengo los siguientes factores.

| Clase | $F_2$ | Cota de soporte usada en (4) | Fuente |
|---|---|---|---|
| Corta con $H\le\ell$ | $z_R$ | $q_H z_R$ | [410, §§3–4] |
| Corta con $H>\ell$ | $\theta\min(1,z_R(1+q_H z_R))$ | $1$ | [416, (2)] |
| Media | $\theta$ | $1$ | [379, §4] y [368, (2)] |
| Alejada con $H\le\ell$ | $1$ | $q_H$ | [348, §5] |
| Alejada con $H>\ell$ | $1$ | $1$ | [346, (6)] con [340, §4] |

En la corta con $H>\ell$ se usa [416, §1] con los cargos comunes. La variante de su §2 lleva otro desplazamiento. En la alejada grande [346, (6)] admite el tope $2b$ del pago de entrada. Los filtros de admisibilidad sólo dejan un número acotado de segmentos por celda. Para $H\le\ell$, $Z(P)$ es creciente y al aumentar $P$ por un factor $v\ge1$ crece a lo sumo por $v^{3/4}$. Así se absorbe la pérdida del soporte y resulta exactamente $P_2$ de la tabla de [417]. Para el término cuadrático basta $Z(P)\le4$.

Por último $|\kappa_Dp'(\lambda)|w_H\le C q_H H^{-1/3}$. Por [156, (7)] y sus extensiones en cada orden $j$ basta $W_H T_d^{j-1}$ con $W_H=q_H Q_H H^{-1/3}b/s_H$. Si se invoca [412, (6)], la primera suma conserva su ley completa para [411, (1)], [391, (1)] o [402, (1)] según la clase y bajo los respectivos márgenes de ambas mallas. Los demás órdenes cuestan $O_n(W_H T_d)$ a pérdidas arbitrarias. No se transfiere a la duración la ganancia de la hipótesis de omisión de [415].

## Fuentes y versiones

Prefijos SHA-256 de las entradas y revisiones cotejadas.

* [03](03_puente_todas_las_escalas.md) `b8acf0e67e56bfe0`.
* [08](08_geometria_minima.md) `e290b22afb1755c4`.
* [20](20_pisos_y_costos.md) `ebd67293dde34abb`.
* [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`.
* [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`.
* [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`.
* [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`.
* [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`.
* [151](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`.
* [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`.
* [155](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`.
* [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`.
* [248](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`.
* [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`.
* [340](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`.
* [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`.
* [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`.
* [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`.
* [370](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) `cf0dcf710ba14ce9`.
* [372](372_el_soporte_en_el_costo_individual_de_visita.md) `0963c1ccd68ea2c2`.
* [379](379_retirada_con_cargo_directo_y_doble_malla.md) `f5f547d59f98df06`.
* [389](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85`.
* [390](390_conservar_el_soporte_en_todas_las_ventanas_aceptadas.md) `13287c3256d100cb`.
* [391](391_precio_de_la_duracion_en_las_dos_sumas_parciales.md) `00309d75ff44922f`.
* [402](402_inversion_de_la_duracion_con_pago_en_la_entrada.md) `68f174f12f7a4373`.
* [409](409_resta_de_pesos_en_un_nodo_alejado_de_la_lectura.md) `c22f83b84c21ad48`.
* [410](410_ventanas_temporales_separadas_para_un_grupo_retirado.md) `92f3f522cc716c36`.
* [411](411_soporte_de_las_sumas_parciales_al_elevar_el_sufijo.md) `b22e285a9d576063`.
* [412](412_retiradas_hasta_la_escala_del_grupo_y_orden_71_sobre_30.md) `fa66e21d7fdd06cd`.
* [414](414_seleccion_en_los_relojes_exteriores_a_una_pieza.md) `6743342ecb544d0d`.
* [415](415_el_conteo_centrado_bajo_las_diferencias_segundas.md) `56cb4b0f06888f88`.
* [416](416_dos_extensiones_para_retiradas_menores_que_ell.md) `ad7691cde2f9b55c`.
* [Dictamen de 415](revision_415.md) `98cc7963fa435154`.
* [Dictamen de 416](revision_416.md) `5d9e0afe09683573`.
