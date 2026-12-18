# Revisión adversarial independiente de [380] · Tres correcciones hasta orden 41/18

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión precisada.** Revisé [380, §§1–5](380_tres_correcciones_hasta_orden_41_sobre_18.md) `0adaa42b9acc73002f99764f720b3d446201ac3ab7c554f5a04645c124899ad9` y [balance_380.py](balance_380.py) `42e2c348d5a79b8e8e10f77ebf70c8639beda86d86e7618275cf8a2a202b1442`. Coinciden las 21 filas de la tabla al recalcularlas desde los productos de los lemas. Se justifican (1), el grado suficiente $\nu<25/6$ y el exponente suficiente $a<25/31$. Verifiqué las dos precisiones incorporadas en §§2 y 5 sobre los selectores con margen derecho y la fuente de la positividad de $c_{\rm fis}$. No encontré una brecha pendiente.

## 1. Entradas y versiones

Los códigos abreviados son prefijos SHA-256. Tomé como lemas los resultados anteriores y revisé su alcance en esta combinación. Los puntos de cotejo fueron los siguientes.

* Árbol, hojas y esquina en [117, (1)–(2)](117_diferencias_mixtas_con_exigencias_previas.md) `ae6c38970910ce94`, [129, §2](129_cancelacion_y_expansion_con_error_235_sobre_126.md) `1f0dcbbaa32d79ce`, [252, (2)](252_amplificar_con_las_visitas_exteriores_fijas.md) `0ae71438f3f3acc1`, [340, §§2–4](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) `206eaa709a4ecfe5`, [344, (1)–(2)](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) `41b429163c066cef` y [370, (4)](370_parejas_con_exigencias_intermedias_y_borde_exacto.md) `cf0dcf710ba14ce9`.
* Cargos y selección en [126, §§1–2 y 4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) `dcc64de5b6b66256`, [138, §1](138_margenes_mas_alla_de_tres_medios.md) `b12ddea5a2ca3d20`, [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) `fe22fac5798d5dff`, [152, §§1–2](152_seleccionar_nodos_con_los_dos_exteriores.md) `6b748df8f1d58faf`, [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) `ebb068e2923cd977`, [156, §§1–3 y 5–6](156_cambios_sucesivos_en_una_malla.md) `f3a558366d172231` y [248, §§1–2](248_centrar_antes_de_la_ultima_banda_libre.md) `466963f942d4039b`.
* Suma simple, soporte y duración en [336, §1](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) `3ece84130f911ad8`, [337, §1](337_contar_brechas_pequenas_en_tiempos_separados.md) `adc9cc1f1bbfd91c`, [338, §1](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) `05a27d2dd2465782`, [339, §2](339_errores_de_punta_con_un_test_exterior_separado.md) `7dfe99c5981b76f8`, [346, (6)](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) `b0cc7475faa841da`, [348, (1) y (7)](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) `3ff07266e9b43b22`, [349, (1)](349_el_indicador_binario_y_la_duracion_del_prefijo.md) `1dc9de85547a5066`, [350, (4)](350_tres_correcciones_hasta_orden_227_sobre_102.md) `8d4c35545cb0d157` y [372, (3)–(4)](372_el_soporte_en_el_costo_individual_de_visita.md) `0963c1ccd68ea2c2`.
* Diferencias y balance previo en [367, §1](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) `56116961474f6135`, [368, §§1–2](368_dos_grupos_izquierdos_en_una_malla_comun.md) `6df5a29fb6ca161e`, [373, (1)](373_diferencia_a_todos_los_ordenes_de_la_malla.md) `d98da779f5e9ea84`, [374, §§1–2](374_retirar_por_etapas_las_visitas_proximas_al_corte.md) `80959e04ce394865`, [375, §§1–5](375_tres_correcciones_hasta_orden_359_sobre_158.md) `78cb60f0ec2ad04e` y [379, §§1–4](379_retirada_con_cargo_directo_y_doble_malla.md) `f5f547d59f98df06`. La versión de [379] coincide con la de su [dictamen favorable](revision_379.md) `d032b40dc14360c0`.
* Signos y centros en [143, (1)](143_tercer_termino_del_costo_individual.md) `08e20f4c5a0f0836`, [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) `1372af17861c2b17`, [161, §1](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) `d76daca9c3cc9f84`, [163, (1)](163_signo_estricto_de_la_interaccion_vecina.md) `8ba876194373670d`, [265, §§1–2](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) `afb4f0a5c0201a82`, [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md) `46c6907530d1f715`, [63, (1)](63_densidad_uniforme.md) `e0da2775f98d7d15`, [75, (1)](75_tasa_puntual.md) `4bee087ffeedde6f`, [87, (1)](87_tasa_del_campo_en_un_dominio_creciente.md) `05b957ece069efd0`, [209, §1](209_campo_en_tiempos_fisicos.md) `a5a137f18955c4ec`, [260, §3](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) `b0b83da01f3dc4da` y [326, (2)–(5)](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) `4381f4a96a32cd89`.

## 2. Calibración, despiece y esquina

La ley es la ordinaria de las $M=\lceil\ell^{120}\rceil$ filas de Poisson independientes a tasa uno durante $M\ell$. Dentro de cada $U$ determinista de [265] cabe el bloque de longitud $R_*$ de [340] conservando el margen $M/5$. Se puede redondear su punto medio al más próximo. Los bloques diádicos de altura $R_{\rm alto}$ y $H_0$ dividen a los mayores. No se identifican medias de hojas distintas por traslación. Las tres potencias por fila de la calibración, el error interior de hoja y el borde de vecinas son
$$
 -1-\tfrac12-\tfrac79=-\tfrac{41}{18},\qquad
 -\tfrac52+\tfrac29=-\tfrac{41}{18},\qquad
 -2-\tfrac13=-\tfrac73.
$$
Se aplican [340, (3)] con $R_{\rm alto}\asymp\ell^{7/3}$, [370, (4)] con $H_0\asymp\ell^{1/3}$ y [265, §2] con [160, (1)]. La corrección de borde usa las medias de pares que faltan respecto de una pareja por fila, a razón de una por hoja. En [117] se mantiene el cero conjunto en inviabilidad. Cambiar a la convención de los individuales de [265] sólo cuesta la excepción ya contabilizada allí.

Cada padre cumple $H\ge2H_0>\ell^{1/3}$ y $H\le R_{\rm alto}\le\ell^{7/3}$. Por tanto $-2/3<x\le4/3$, $y=3x/5-4/15\le x$, $l\le H/16$ y $1+y\ge1/3$. Si $A',J'$ omiten respectivamente las $l$ últimas y las $l$ primeras filas, las tres diferencias separadas son
$$
 \delta(A',J)+\delta(A,J')-\delta(A',J').
$$
Se añade con signo positivo la diferencia de las puntas omitidas dadas $A'\cup J'$. Enumerar la punta izquierda en orden creciente y la derecha en decreciente deja dos intervalos estrictamente exteriores a cada par de [117, (2)]. Son deterministas. En particular la primera media de la esquina se controla sin un máximo en las exigencias.

Con $x\le49/50$ se admite $H\le\ell^{2-1/50}$ en [252]. Por encima de ese umbral, [344] permite $0<\rho<1$ y deja el margen $2+2\rho/3-\eta-7/3=1/750$. La contribución $\ell^{-5/2}l^{5/3}$ dividida por $P_H$ tiene exponente $5y/3-x+\Gamma=0$. Las otras dos contribuciones tienen exponentes relativos a lo sumo $-58/1125$ y $-67/4500$, respectivamente, usando $r=\lceil\ell^\rho\rceil$, $\rho=101/200$, $\iota=\gamma=\eta=1/500$. Así se paga la esquina en primera media. Para los otros tres términos basta el módulo de la media.

## 3. Filas retiradas, márgenes y medibilidad

El hueco inicial es de $l$ o $2l$ filas y cada grupo tiene tamaño entre $7H/16$ y $H/2$. Se toma la frontera en la mitad del hueco, con redondeo entero. En una diferencia se conserva esa frontera y el margen anterior a la retirada. La frontera nueva se usa al estimar el grupo alejado.

En $[-1/5,1/3]$ los márgenes mínimos de $y+2/5$, $Y_*-y$ y $\min(0,x)-Y_*$ son $1/75,1/50,7/150$. En la parte no negativa $y+7/25\ge1/75$. Antes del paso $j$ se retiraron $R_j-l$ filas y el hueco ya tiene al menos $R_j$. Por eso cabe $\lfloor R_j/4\rfloor$ a ambos lados. La última retirada tiene longitud entre $\ell^{1+Y_*}/32$ y $\ell^{1+Y_*}/16$, con el extremo inferior abierto. El total retirado es menor que dos veces esa longitud y es $o(H)$ uniformemente. Para el término alejado sirve la cuarta parte entera de la última retirada. Se conserva $R_j\asymp\ell^{1+Y_j}$ con constantes uniformes, pues el error relativo del piso inicial es el mismo tras multiplicar por $2^j$. Se tiene $y\le Y_j\le Y_*+O(1/\log\ell)$.

Para $x\le0$ entran los tamaños de [374, §1], con $H\ge\ell^{4/5}$ y $m_1,R_j\ge\ell^{3/5}$ eventualmente. Para $0<x\le1/3$ se usa [379] con $\ell<H\le\ell^{4/3}$ y $\ell^{18/25}\le m_1,R_j\le\ell$. De [374, §2] sólo hace falta la construcción y la identidad telescópica en el tramo que llega más allá de $3/10$. No se extiende su lema probabilístico a alturas mayores que las permitidas. En las dos retiradas únicas, con incremento $h=1/32$ o $1/8$ según el caso, $y\ge7/75$ y $x-y-h\ge1141/2400$. Así $R\ge\ell$, $R=o(H)$ y la interacción alejada admite $\lfloor R/4\rfloor$ de margen. La intermedia tiene $H\le\ell^{5/3}<\ell^{17/10}$ para [379]. La alta cumple $H\le\ell^{7/3}<\ell^3$ para [373]. Todos los grupos conservan tamaño al menos $H/4$, extremos lejanos a distancia $\le2H$ y márgenes macroscópicos en la raíz, también al invertir filas y tiempo.

Recalculé los márgenes tomando la clausura de cada regla, con los dos extremos de $Y$ en las etapas. Para $a_d,D,z,\sigma$ de [380], antes de $\theta,\xi$, resultan
$$
 \begin{aligned}
 &\min\Delta=\min a_d=0,\quad \min(D-1/2)=1/12,\quad
 \min(D-p)=89/288,\quad \max z=-1/144,\\
 &\min_{x\le2/3}(D-2p)=1/9,\qquad
 \min_{x\le2/3}(6/5-1-Y)=17/480,\\
 &\min_{-1/3\le x\le2/3}(\sigma-1/10-1/2)=7/90,\quad
 \min_{-1/3\le x\le2/3}(\sigma-1/10-2p)=1/9,\\
 &\min_{x\le0}\{3(1+Y)-(1+x)-1/2\}=1/6 .
 \end{aligned}
$$
En la última desigualdad, el margen permite $m_1^3/H\ge\ell^{1/2}$ para $\ell$ grande. Siempre $m_1\ge\ell^{3/10}$ eventualmente. Además $d/s_{m_1}\le\ell^{-\theta}$ aun al agotarse $a_d$. Con pérdidas pequeñas existen márgenes de potencia comunes. Se puede usar $\zeta=1/4$ en [138] y [152] hasta $x=2/3$. El cargo compartido de [379] para $R\le\ell$ sólo varía en $O(1)$ respecto del propio. Por encima de $x=2/3$ se conservan $2b\ll d$, $B=o(s_M)$ y el pago propagado de [248] con los centros de [340, §4]. Exigir allí $B\ll d$ o $m_1\le\ell^{6/5}$ perdería el alcance. La cota de [346, (6)] admite el tope de brecha $2b$ para esa propagación y el tope $B$ en el caso directo con margen.

Las particiones de [156, §2] se fijan antes de leer los relojes. Para $n=64$, $2d^2<w_H/(n+1)$ eventualmente por el margen frente a $s_{m_1}$. El selector de la raíz reducida depende de los relojes y se introduce en las medias por [156, (4)]. En la variante precisada de [380, §2] se retiran $p_0=\max J-f+m_1\asymp H$ filas para [348], [368] y [379] al requerir dos márgenes. Así el test del residuo lee hasta $f$ y desde $\max J+m_1+1$. Retirar sólo hasta $\max J$ bastaría para [155] pero no para [348, (1)] ni [372, (3)]. Los filtros de admisibilidad se mantienen, y en el primer orden de duración [349] actúa sobre la suma original con cargo directo antes de la selección. La comparación de las dos mallas no exige que coincidan sus selectores.

## 4. Reconstrucción desde los productos

Escribo $[X]$ para la potencia de $\ell$ en el costo $X$ antes de pérdidas, $h_H=1+x$ y $S=1/2+h_H/3$. El divisor es $[P_H]=h_H-q=x-5/6-\Gamma$. Las entradas son
$$
 \begin{aligned}
 [q_H]&=x,&[Q_H]&=u,&[b]&=p,&[s_H]&=S,\\
 [s_{m_1}]&=\sigma,&[d]&=D,&[T_d]&=p+S-2D,&[T'_e]&=S-2\sigma+1/5 .
 \end{aligned}
$$
En particular $2p+u=x$. Del producto $b^2Q_H^2/s_{m_1}$ queda $\Delta$ tras dividir. El nodo malo multiplica por $(d/s_{m_1})^4$, el vecino por $b/d$ y el resto por $T_d^{64}$. En las etapas negativas no hay mejora de malla y $p=0$. En las positivas [379] da $[b_0/b]=-p$. En las retiradas únicas $[b_0/b]=(y+h-x)/2$. Así corresponden las tres primeras filas con $-g_*$ en las tres, incluida la del nodo malo.

Para los grupos sin resta se usa [348, (7)] en los cortos y [156, (1)] o [340, (4)] en los mayores, mejorando el orden uno por [346, (6)] donde corresponde. Al multiplicar $q_H$ por $T_d d/s_{m_1}$ o por $T_d^2$ y dividir por $P_H$ quedan $J$ y $K_2$. Los dos factores finales aportan $u-2h_H/3$ y $-S$. Hasta $x=-1/4$ la segunda parte del orden uno recibe las cuatro potencias de [372]
$$
 3x/4,\qquad -1/2-2x/3,\qquad -1/6+x/3,\qquad x .
$$
La condición $H>\ell^{1/3}$ permite abrir el mínimo de (3) de esa nota. Para los órdenes mayores basta $Z_H(q_H)=O(1)$. En las restas por etapas [368] y [379] autorizan cambiar el $u$ del primer sumando simple por $-p+\min(0,(2x+Y)/3)$ y acotar la razón de amplitudes por uno en el otro. En la intermedia se acotan por uno tanto esa razón como el soporte de la suma simple. En la alta se usa [373, (1)] en todo el producto con el residuo, con potencia inicial $J+a_d-g_*$ y sin pagar además una suma de los productos anteriores.

Por [156, (7)] la duración de orden $j$ incluye $T_d^{j-1}Q_H b/s_H$ en unidades de $w_H$. Al reponer $|\kappa_{\sqrt\ell}p'(\ell)|w_H\lesssim q_H H^{-1/3}$, resulta $W_H$ con potencia relativa $w$. En la zona de dos pasos esto se usa desde $j=2$, dando $w+z$. En el primero [349, (1)] da exactamente los siguientes productos después de recuperar ese mismo factor.
$$
 \begin{aligned}
 &q_H H^{-1/3}(b/s_{m_1})
       \{(d/s_{m_1})^4+(e/s_{m_1})^4+T_d+T'_e\},\\
 &q_H H^{-1/3}\{T'_e q_H H^{-2/3}
                         +T'_e q_H/s_H +q_H H^{-1/3}/s_H\}.
 \end{aligned}
$$
El primero parte de $E$ y suma $-4a_d,-2/5,z,z_e$. En el segundo quedan $\Gamma-1/6+z_e$, $\Gamma-1/3+x/3+z_e$, $\Gamma-2/3$. Ninguna duración usa $-g_*$. Se verifica por tanto la compatibilidad de [350, (4)] con la mejora del residuo de [372], el precio de [368] y la malla de [379].

## 5. Extremos y programa

Para las restas por etapas, $a_d$ tiene derivada $-1/12$ en $Y$ y $D,z,J,z_e$ tienen derivadas $5/12,-5/6,-3/4,-2/3$. La variación del soporte es a lo sumo $1/3$. Los términos de cuarta potencia que contienen $-4a_d$ son constantes en $Y$ y los restantes costos no aumentan. Por tanto basta $Y=y$ para los máximos, con la comprobación adicional de los márgenes de $\Delta,a_d$ hasta $Y_*$. En $Y=y$ la potencia de la fila de etapas cambia de pendiente en $0$ y $4/39$. El término $\beta=-p/4$ aporta $-x/8$ en la parte positiva. Las pendientes sucesivas son $1/3,-1/24,-109/120$, dando máximo cero en $x=0$.

Recalculé en memoria los productos como sumas de exponentes racionales, restando al final $1+x-q$. Tomé por separado cada regla en su intervalo cerrado. En las etapas comprobé también la intersección $2x+Y_*=0$ en $22/345$, que deja de ser necesaria al aplicar la monotonía. La tabla conserva el orden de [380, §4].

| Filas | Máximos relativos |
|---|---|
| Malla, 1–3 | $0,\ -1/36,\ -371/720$ |
| Simple con $H^{-2/3}$, 4–6 | $-1/225,\ -1/900,\ 0$ |
| Simple con $1/s_H$, 7–8 | $0,\ -1/36$ |
| Residuo desde orden dos, 9–10 | $-1/6,\ 0$ |
| Resta alta, 11–12 | $-4/9,\ -5/18$ |
| Duración, 13–14 | $0,\ -8/45$ |
| Duración simple, 15–18 | $0,\ -1/45,\ -2/225,\ -1/18$ |
| Duración simple, 19–21 | $-7/45,\ -1/6,\ -2/9$ |

Ejecuté `python3 -B avances/balance_380.py` y contrasté sus funciones con el recálculo, incluyendo once abscisas racionales equiespaciadas por tramo con sus extremos. Coincidieron las 2.541 comparaciones de valores, contando los extremos compartidos por reglas, y los 21 máximos agrupados. El control continuo se debe a la afinidad por tramos y a la monotonía anterior. El programa ensaya ambas elecciones en $-1/3$, los cuatro sumandos de $Z_H$ por separado y la regla sin ese factor también en $-1/4$. Los cambios en $-1/5,1/3,3/5,2/3,1$ están cubiertos por las reglas a ambos lados. El umbral $49/50$ sólo afecta a las comprobaciones de esquina. La etiqueta «corta» del programa corresponde a la resta intermedia y «resta» a la alta.

La fila 7 se agota en el límite $x\downarrow-2/3$ por el segundo sumando de $Z_H$. La fila 10 se agota en $x\uparrow1$ por la regla previa a la retirada alta. La duración directa da cero en las clausuras en $-1/3$ y $2/3$. También se agota $E-4a_d$ en el tramo de ajuste negativo. Estos ceros admiten pérdidas arbitrarias pero no autorizan mejorar el orden con el mismo balance.

Se fija primero la pérdida por padre, luego $\theta>0$ suficientemente pequeño y después $\xi>0$ y las demás pérdidas, tomando en particular $\xi+2\theta<1/144$. Las perturbaciones de las potencias están acotadas por $C_{64}(\theta+\xi)$ además de las pérdidas libres. Los techos y pisos alteran los exponentes en $O(1/\log\ell)$ uniformemente y los errores de fallo se piden con el grado necesario antes de sumar. Las $O(\log\ell)$ etapas caben en la pérdida prefijada. Así se obtiene (2).

## 6. Signos, valores y campos

Al reconstruir el padre se resta la interacción por [117, (1)]. Hay $R_*/H$ padres a cada altura, luego tras dividir por $R_*$ la contribución por nivel es $O_\alpha(\ell^{-q+\alpha})$. Se absorben los niveles restantes tomando $\alpha<\epsilon/2$. Las medias por fila y por vecina en [265, §2] tienen errores respectivos $O(\ell^{-30})$ y $O_\alpha(\ell^{-12+\alpha})$. Por tanto
$$
 \begin{aligned}
 v&=\kappa_{\sqrt\ell}(1+\sqrt\ell)^{-2}
                 -\ell^{-2}j(\ell)+O_\epsilon(\ell^{-q+\epsilon})\\
  &=\kappa/\ell-b_P/\ell^{3/2}+(c_{\rm ind}-J_*)/\ell^2
                  +O_\epsilon(\ell^{-q+\epsilon}).
 \end{aligned}
$$
La expansión individual [143] y la tasa de [160] bastan para esta identidad. La positividad estricta procede de [163, (1)]. En $g=\ell+2\sqrt\ell-v$ el signo es negativo. Por [265, (2)] se tiene $g-g_3=\ell^{-2}(j-J_*)-T(\ell,U)+O(\ell^{-5/2}\log\ell)$ uniformemente en los $U$ deterministas de esa nota. Resolver para $T$ da (1). Queda sin decidir la contribución total de orden cinco medios.

En la altura se traslada el umbral de [75, (1)] y se usa [63, (1)] en la hoja límite con dos espigas en cero. El costo adicional respecto de la ley GUE es $O_\epsilon(k^{2/3}\ell^{-25/9+\epsilon})$. Se cuentan $k$ columnas. Para el campo se usa por separado [115, (2)], que da error de apoyo $O_\epsilon(\ell^{-5/2+\epsilon})$. En perfiles los coeficientes de forma y apoyo son $K(t-s)$ y $\widehat w(y-x)$. En visitas son $j-i$ y $v-u-\ell(j-i)=w_K(y-x)$ para los tiempos nominales. En cortes físicos son $j-i$ y $T(t-s)-\ell(j-i)$, usando los índices efectivos en ambos centros. En compactos son de órdenes $O(K)$ y $O(\ell K^{2/3})$ incluso con $E_K=o(2K^{2/3})$. Dividir por la escala comparable a $\sqrt\ell K^{1/3}$ da los dos precios de §5.

En el uso directo de [87] a unidades exactas la consulta física se hace en $s'=i/K$ y $X=(Ts+\delta-\ell i)/w_K$, y análogamente en la otra punta. Se tiene $X\to-x$ uniformemente, con el signo positivo en las otras dos cartas. Las perturbaciones de tiempo $|\delta|\le D_K=o(s_K)$ se absorben en la coordenada y cuestan $O(D_K+1)$ en el centro antes de normalizar, incluyendo el encierro de las inclusiones de marcas en visitas. Los perfiles y las elecciones de extremos de [326] se admiten simultáneamente sobre compactos por el mismo acoplamiento. Basta ampliar el compacto, usar continuidad del paisaje y las equivalencias de unidades. Se obtiene la reflexión espacial del mismo paisaje en la carta física.

Por último, $q+1/2=25/9$ exige $2\nu/3<25/9$ para esta deducción y el apoyo exige $\nu/3<2$. El requisito conjunto es $\nu<25/6$. Para aplicar las estimaciones de grado al menos uno a grados menores se toma uno en el insumo y el grado efectivo en los errores de centro. En las sucesiones de potencia fija basta $a/(1-a)<25/6$, es decir $a<25/31$. No se resuelve la igualdad ni la optimalidad del umbral.
