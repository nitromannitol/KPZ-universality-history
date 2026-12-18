# Revisión independiente de [389] · Ventanas con cambio y precio integrado

**15 de diciembre de 2026. Dictamen favorable.** Revisé [389, §§1–4](389_numero_de_ventanas_con_cambio_y_precio_integrado_del_pivote.md) `5d61c1b0e0671c85226e150754804822ee09a8e5cdbfcbca924e915d7e82fb8a`. Obtengo (1) bajo los márgenes declarados. Cotejé la precisión final de §2. Al revertir sólo esa frase en memoria se recupera la versión inicial de prefijo SHA-256 `f3a597fd4c060e79`. La precisión distingue el uso del déficit del prefijo para obtener la cota local de su uso al completar en la raíz reducida. No encuentro una objeción pendiente.

La ley es la ordinaria de los relojes de Poisson independientes de la raíz determinista. Se fijan el compacto de $\lambda/\ell$, los márgenes de proporción fija de [367] y [374], $C_0$, los exponentes de los topes y pasos de [368], y el orden $n$. Se pide uniformidad en esos datos geométricos y pasos admisibles elegidos antes de mirar los relojes. La selección de celdas de [156] sí depende de los relojes. La conclusión estima el módulo de una media.

## 1. Tres estimaciones distintas de déficit

Pongo $l=\max A^-$ y $I=[l+1,l+R]$. Para cualquier extremo $z$ del corredor ampliado de [126], $|z/f-\lambda|\le K\ell M^{-1/3}$. En [138, (1)] cabe $\zeta=1/4$ pues $H\le\ell^{7/5}$. Esta cota es simultánea en cajas comparables con ambos lados de los tiempos por [06, (3)] y [10, §1]. La altura sujeta al techo es la del intervalo de visitas, aunque la cara tenga orden $M$. Con $v_2$ de [114, §1], $|v_2|\lesssim \ell^{-1}$, y pérdida $\rho>0$ pequeña,
$$
 0\le C_f(z)-C^-(z)
 \le C q_H+C_\rho\ell^\rho(1+\sqrt{q_H})
 \le\ell^{9/20}.
$$
Vale también para $C^+$. Se trabaja en la regularidad simultánea de viabilidad. Para $h\ge\ell^{1/30}$ el cociente $\ell^{9/20}/s_h$ es a lo sumo $\ell^{-11/180}$. Se cumple la pequeñez requerida en [08, (2)] para toda subfranja. Cambiar $z/f$ por $\lambda$ cuesta $K w_h(h/M)^{1/3}$. Así (3) vale incluso hasta $h\le C'H$ con $C'$ fijo.

Se conserva un óptimo de $C^-(z)$ hasta su cruce tras $l$ y desde ahí se elige una canónica libre de últimos cruces hasta $z$. El tramo $I$ de esta cadena tiene pendiente comparable por (3). Imponer todas sus visitas entre sus propios cortes conserva lo exigido fuera. Por [138, (1)] en esa caja el costo frente al libre local es $O_\rho(1+\ell^\rho)$ pues $R\le\ell$. Por tanto para $\rho<\xi$ suficientemente pequeña,
$$
 0\le C^-(z)-C^+(z)\le\ell^\xi\le b_0
$$
simultáneamente en todos esos extremos. Este es el control necesario para [379, (2)] cuando los cargos coinciden.

Para un nodo seleccionado se completa el prefijo en la raíz de $M'=M-p_0$ filas con $p_0=\max J-f+m\asymp H$. El perfil reducido es $C_f(z)+F^{\rm ext}(z+p_0\lambda)$. Según [152, §2] y [156, §2] su valor en el nodo dista del libre reducido en a lo sumo $Ks_H$. En efecto el máximo se localiza en el corredor y el módulo de ambas caras en una celda $w_H$ cancela las pendientes. El criterio en el punto de división izquierdo sirve entonces para la celda entera. Como $\ell^{9/20}=o(s_H)$, la cadena completada con el prefijo exigido tiene déficit $\le K's_H$. Este presupuesto global permite localizar las entradas al remuestrear. Usarlo para estimar la duración en una banda mucho menor que $H$ perdería la precisión de (3).

Finalmente, si el nodo cambia, la cadena elegida omite alguna $i\in I$. Cuando $i-l>\ell^{1/20}$, la banda centrada de $9r$ filas con $r=\lfloor\min(i-l,f-i)/20\rfloor$ queda enteramente en el sufijo libre. Se tiene $r\ge\ell^{1/30}$ para $\ell$ grande porque $f-i\ge m$. Por herencia del último cruce su restricción es canónica a sus propios extremos. Para $i-l\le\ell^{1/20}$ sirve $r=\lfloor R/40\rfloor$, pues $f-i\ge m+R-\ell^{1/20}$ y el margen izquierdo es macroscópico. La banda puede contener requisitos. Por (3) su pendiente es comparable y $9r\le\ell$. El costo de imponer todas las visitas en ella, por [138, (1)], es $\le\ell^{1/10}$ a pérdida previa menor. Una restricción con mayor déficit frente al libre local admitiría una mejora estricta conservando las exigencias de $A^-$. Este es el tercer presupuesto, apto para [341, (2)] incluso sin canonicidad local, ya que $\ell^{1/10}\le\ell^{1/4}$.

## 2. La lista y el número de intervalos

Para cada $i$ determinista sustituimos sus $9r$ filas por una copia independiente en la raíz reducida. Se pueden tomar copias separadas para todos los $i$, sin suponer independencia entre las cajas resultantes. En los cortes de la testigo original y en los de un óptimo de la caja nueva las duraciones están en $9r\lambda+[-K,K]w_r$, respectivamente por (3) y por [08, (2)] a déficit cero. Por [113, §1] en ambas bandas el libre a iguales cortes dista de la misma forma en $\le Ks_r$, por redondeo interior y exterior a paso uno y unión polinómica. Los lados se conservan al empalmar. Si $L,L'$ son los dos libres reducidos y $V$ era el peso de la testigo, al llevar el óptimo nuevo a la caja antigua y al reoptimizar la testigo en la copia se obtiene
$$
 L'\le L+Ks_r,\qquad V'\ge V-Ks_r,\qquad
 L'-V'\le L-V+2Ks_r\le K's_H.
$$
No se requiere que la omisión o los requisitos sobrevivan en la copia.

La frontera de entrada tiene ambos márgenes macroscópicos. Para [119, (3)] vale $w_H\ell^\zeta\le w_{M'}$ y $K's_H/\sqrt{w_H\ell^\zeta}\le\ell^{-\zeta/3}$ para $\zeta>0$ fijo pequeño. Por momentos altos hay $\le\ell^\zeta$ celdas relevantes salvo fallo arbitrario. Cada una necesita $O(\ell^\zeta(H/r)^{2/3})$ subceldas de ancho $\le w_r$. Para cada subcelda basta listar todas las celdas de salida de ancho $w_r$ compatibles con el rango determinista de duraciones. Son $O(K)$ y sus centros tienen diferencia $9r\lambda+O(Kw_r)$. El recorte a la cardinalidad anunciada se puede hacer en orden determinista. La lista sólo usa la caja nueva.

Sea $k_i$ la frontera de entrada, $h=f-k_i$ y $a$ el centro de una subcelda de entrada. La hipótesis adicional sobre el hueco da
$$
 m\le h\le f-l+O(r)\le C'R .
$$
Cada nodo $x_j$ justificado por ese par tiene un corte de entrada $u$ en tal subcelda **en la cadena original**. Por (3),
$$
 |x_j-a-h\lambda|\le |x_j-u-h\lambda|+|u-a|
                    \le K w_h+w_r\le C K w_R .
$$
Así quedan cubiertos $O(K)$ intervalos semiabiertos de ancho $w_R$, uniformemente en el origen de la partición. Importa contar los pares con la etiqueta de la fila $i$. No se exige que una sola cadena dé todos los nodos.

En el acierto conjunto, $N_R$ es a lo sumo $CK$ veces la suma en $i$ y en sus pares listados de los indicadores de ensayo positivo en la banda antigua. En la esperanza se retiran las regularidades de ese mayorante antes de condicionar en la caja nueva de cada $i$. Para cada $i$ la banda antigua es independiente de su lista por construcción. La existencia con extremos móviles del par cuesta $K/\ell$ por [08, (6)] o $C_\zeta\ell^{-1+\zeta}(1+\ell^{1/10})^4$ por [341, (2)]. Se admiten ambos lados de cada corte. Para la primera suma se usa
$$
 \sum_{i-l>\ell^{1/20},\,i\in I} r^{-2/3}
 \le C\sum_{i\in I}\{(i-l)^{-2/3}+(f-i)^{-2/3}\}\le C'R^{1/3}.
$$
Para la segunda, el factor adicional frente a $R^{1/3}$ es a lo sumo $C\ell^{1/20+4/10}/R\le C\ell^{-3/20}$. Se absorben los polilogaritmos con $3\zeta<\alpha$. Las excepciones cuestan una potencia arbitraria porque $N_R$ está acotado por el número polinómico de nodos. Se obtiene (2) con $\ell^{-1}H^{2/3}R^{1/3}=q_H(R/H)^{1/3}$, aun si supera uno.

## 3. La suma a dos escalas

La igualdad de cargos e indicadores da cancelación exacta en [125, (3)] donde coinciden $C^+$ y $C^-$. En una partición fija cada intervalo de ancho $w_R\le w_H$ corta a lo sumo dos celdas efectivas. La selección es constante en cada una y los filtros de admisibilidad quitan los entornos de $O_n(1)$ divisiones de las demás particiones. Quedan $O_n(1)$ segmentos consecutivos. En particular se suman segmentos enteros, sin imponer en cada índice el cambio de perfil.

En [338, §1] se puede tomar como parámetro de longitud $h=R$ o $h=H$. En ambos casos $h\ge m$, $w_h/d^2\ge\ell^{2\eta}$ y las condiciones sobre $d$ y el nivel $f-m$ permanecen fijas. [346, §5] da el control simultáneo para segmentos de hasta $2+w_h/d^2$ índices antes de seleccionar. La regla interior $g^\circ=[g^+-g^-]_{b_0}$ es común en las fibras buenas a todo paso y constante en intervalos de brecha $>B$ por [124] y [125]. Se usa la regla completa fuera de los nodos y la variante de [338] para $B>2b_0$ si corresponde. Los ceros auxiliares de los extremos de la malla no alteran esta regla.

Por §1 el recorte no actúa en los nodos originales en el acierto. [338, (3)] deja $W_j(g^\circ)+O(Kb^2/d^2)$ en la diferencia, con idéntico factor lineal. Por [346, (6)] y la suma del error el precio de un segmento, salvo pérdidas menores, es
$$
 \frac{b_0s_h}{d s_m}+O\left(\frac{b^2 w_h}{d^4}\right)
 =F(h/H)^{1/3}+O\left(T_d^2(h/H)^{2/3}\right).
$$
Para $h=H$ se suma sobre las celdas seleccionadas de [156], en número $\le C_\alpha\ell^\alpha$ con excepción arbitraria. Para $h=R$ sólo se suman los intervalos contados en $N_R$. Esto da ambas cotas de (4). La segunda con (2) produce $Fq_H(R/H)^{2/3}+T_d^2R/\ell$ a pérdidas menores. Como $R/\ell\le Q_H$ y la saturación del primer factor implica $Q_H=1$, se obtiene (5) usando además la primera cota. El ahorro nuevo es de primera media, sin afirmar la misma mejora para la probabilidad de soporte.

## 4. Integración del precio y cierre de la expansión

Para $L_Y=\|Y\|_\infty$ se tiene
$$
 Y=\int_0^{L_Y}\operatorname{sgn}(Y)\mathbf1_{\{|Y|>u\}}\,du .
$$
Cada test de nivel es exterior y tiene módulo $\le1$. [348, (1)] es uniforme en el test y $X_J$ es integrable. Fubini y la triangular dan (6) porque la integral de las probabilidades es $\mathbb E|Y|$, mientras el segundo sumando se integra contra $L_Y$. Los dos factores $q_{|J|}|J|^{-2/3}$ y $q_{|J|}/s_{|J|}$ son crecientes en $|J|$.

Para $Y$ se trunca $U$ al primer tope determinista de (4). Sólo se leen las filas hasta $f$ y desde $\max J+m+1$. Ambas separaciones cumplen [348] y $|J|\asymp H$ cabe en sus márgenes. Ninguna selección adicional por $N_R$ o por regularidad entra en el test. Se usa (5) para el primer sumando de (6), y para el segundo el tope sin ahorro. La retirada del truncamiento cuesta potencia arbitraria por Cauchy–Schwarz, los momentos del número total de marcas y los topes polinómicos. Quedan exactamente los dos primeros costos de (1).

Para comprobar el resto, por [117, (1)] la diferencia es $\delta(I,J\mid A^-)$ en viabilidad y se anula en inviabilidad. En regularidad, por [126, (4)] es $2(\Phi(C_f-g^-)-\Phi(C_f-g^+))$. El término inicial común cumple $2\Phi(C_f)=D_J-e_J$ con $e_J$ el cargo derecho. Por [156, (3)–(6)] los productos principales aparecen como $(-1)^{j-1}(S_j^+-S_j^-)\,2\Phi(C_f)$ en media. Se pueden retirar las constantes y seleccionar sólo para el producto con $X_J$ por linealidad, aplicando [156, (4)] también a la duración truncada. Para $j\ge2$, $T_d^j\le T_d^2$. A cada signo le basta el soporte $O_\alpha(\ell^\alpha Q_H)$ de [348, §5] y [339, §2] si $H\le\ell$, o la unidad si $H>\ell$.

* Para $H\le\ell$ se tiene $\theta=1$ y los cargos son nulos. Los márgenes de [374, §1] se cumplen. [136, (4)] conserva los dos factores $q_H$ en los errores de aproximación y nodos de [156].
* Para $H>\ell$ se traslada la prueba de [379, §§3–4]. El §2 de [389] sustituye los dos usos del límite inferior $R\ge\ell^{18/25}$, en amplitud sobre el corredor y en soporte. El cargo común cambia el centro de la izquierda en $O(R/\ell+1)=O(1)$, absorbido con pérdidas menores que $\xi$. [138] conserva las exigencias de [126] en ambas orientaciones, incluidas las fronteras tras las bandas libres. Se tiene $m\le\ell$, $m^3/H\ge\ell^{2/5}$ y $p_0\asymp H$. Las particiones de [156] usan $2d^2<w_H/(n+1)$ y las separaciones con $B$ se mantienen.
* En este segundo rango se usa para momentos la regla $g^-+g^\circ$, entre ambos valores y a distancia $\le b_0$ de $g^-$ en toda fibra buena. [125] y [373, §§4–5] como en [379] dan el tope de diferencia $K b_0/d$ por nodo y $C_{\alpha,n}\ell^\alpha\theta T_d^j$ en la suma seleccionada. En la ley original se recuperan los pesos verdaderos por el control del corredor. Las modificaciones anidadas dan diferencia de lecturas $\le2b_0$. Con el precio $K b/s_m$ de disjunción y el factor adicional $(d/s_m)^4$ para nodo malo por [130, §6], el vecino a precio $K b/d$ y el resto a orden $n$ dan la tercera línea de costos. No se usa la regularidad como condicionamiento en las fibras.
* En ambos rangos se devuelve $+\kappa_{\sqrt\lambda}p'(\lambda)(V_J-\mathbb E V_J)$. En orden uno se usa [349, (1)] por signo antes de seleccionar, con desplazamientos originales y el último corte en tiempo original. La cota en la otra orientación usa [155] para los exteriores inmediatos del grupo izquierdo. Desde orden dos [156, (7)] cuesta $O_n(T_dQ_H b/s_H)$ en unidades de $w_H$, salvo pérdidas. Multiplicar ambos costos por $|\kappa_{\sqrt\lambda}p'(\lambda)|w_H\lesssim q_H H^{-1/3}$ da $\mathcal W$ de [368], sin suponer $T'_e\le1$.

Los errores por excepciones se absorben fijando $n$ antes de elegir órdenes de momentos y potencias de fallo. El argumento no da el factor adicional en $1/s_H$, en la duración ni para la media del valor absoluto de la interacción.

## 5. Versiones de las entradas

Las huellas abreviadas son prefijos SHA-256. Cotejé los usos de los lemas previos con estos textos.

* Geometría y centros en [06](06_puntaje_y_campo.md) `424466b35877c46c`, [08](08_geometria_minima.md) `e290b22afb1755c4`, [10](10_cortes_canonicos.md) `01bd2f9fcbc64b07`, [113](113_colas_de_charlier_por_el_semigrupo.md) `46a233703d175e83`, [114](114_segundo_termino_de_la_forma_y_centrados.md) `6b4723de1a1b8ab8`, [138](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [341](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) `a312217bfff95b6e`.
* Signo, cortes, pesos y detección en [117](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) `7841aac02710d3de`, [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) `1ad62b6c014b26ef`, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) `6071775aa29ce05a`, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) `89ff194cf1a01285`, [136](136_precio_de_dos_omisiones_en_la_malla.md) `5cefd1c4237c5d20`.
* Selección y duración en [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) `ea0e4100e2c76963`, [151](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [155](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [156](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231`, [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [339](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`.
* Brechas, diferencias segundas y residuo en [337](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`.
* Visitas y restas en [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135`, [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`, [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`, [374](374_retirar_por_etapas_las_visitas_proximas_al_corte.md) `80959e04ce394865`, [379](379_retirada_con_cargo_directo_y_doble_malla.md) `f5f547d59f98df06`.
* Contexto de la retirada por etapas en [380](380_tres_correcciones_hasta_orden_41_sobre_18.md) `0adaa42b9acc7300`.
