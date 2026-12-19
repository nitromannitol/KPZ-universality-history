# Revisión independiente de [369] · Tres correcciones hasta nueve cuartos

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [369, §§1–5](369_tres_correcciones_hasta_orden_nueve_cuartos.md), SHA-256 964e2af86621338f960ad51190e6eeb8e3679f7259f9c9317fbf276242ad835d, y [balance_369.py](balance_369.py), SHA-256 4b95fd1bfe0c6bed5c185008b5ea487be29fe94a42b6b8e402ed043549ed2e5f. Tomé [368, (1)](368_dos_grupos_izquierdos_en_una_malla_comun.md) 6df5a29fb6ca161ed7bb9e13bc420c97a2a67638e6801d38dd14e2a2f3998d5c como lema. Su [dictamen separado](revision_368.md) 6ae0be4a98f715a9 es favorable sobre esa versión. Recalculé los costos a partir de los productos de los lemas, incluidos los dos extremos de altura y el paso de orden dependiente de la pérdida. No encontré una brecha. Se justifican (1), el mismo orden para el grupo $T$ en el alcance de [265] y las consecuencias con centros explícitos en los rangos estrictos de §5.

## 1. Árbol de calibración, esquina y márgenes en filas

Se toman la ley ordinaria de $M=\lceil\ell^{120}\rceil$ filas de Poisson independientes a tasa uno y el horizonte $M\ell$ de la raíz determinista. Un grado 122 cubre la ventana. En [340, §2] se escoge $U_*$ determinista de $R_*$ filas y márgenes $\ge M/5$. Las hojas posteriores heredan los márgenes. Los tres tamaños son diádicos. Por los pisos y $0<\alpha<1/100$ se tiene para $\ell$ grande
$$
 \ell^2<R_{\rm alto}\le\ell^{9/4-3\alpha}<\ell^3,\qquad
 \tfrac12\ell^{1/4}<H_0\le\ell^{1/4},\qquad
 -3/4<x\le5/4-3\alpha .
$$
El extremo inferior usa $H\ge2H_0$. En [340, (3)] se puede tomar $c_2=1$ para $R_{\rm alto}$. El costo de calibrar la media de esas hojas por fila es $O_\alpha(\ell^{-9/4+2\alpha})$ porque $R_{\rm alto}>\ell^{9/4-3\alpha}/2$. No se identifica la media de cada hoja con ese promedio.

La identidad de [129, (3)] tiene signos $+,+,-,+$. En su esquina, por [117, (2)] con las listas en orden opuesto, cada par lleva dos intervalos deterministas previos estrictamente exteriores al par, admitiendo vacíos. La anulación conjunta en inviabilidad mantiene la identidad. Para esta esquina se estima la media del módulo. Para las otras tres interacciones se estima el módulo de la media, antes de partir los grupos. Escribo $P=x-5/4$ para la potencia de $P_H$.

* En $x\le1/2$ cabe [252, (2)] con $\zeta=1/4$ e $\iota=\alpha$. La potencia relativa del término fijo, incluida la pérdida exterior, es $-3/4-x+3\alpha\le3\alpha$.
* En $x>1/2$ se tiene $H\le\ell^{2+2(3/8)/3-2\alpha}$ con holgura de potencia $\alpha$. En [344, (2)] el factor $\lceil\ell^{3/8}\rceil^{10/3}$ cuesta $O(\ell^{5/4})$. Con $\gamma=\alpha$ la potencia relativa es $1/2-x+3\alpha\le3\alpha$. Ambas cuentas permiten que $x$ se acerque al extremo de su rango con $\ell$.
* El término variable de la esquina completa da $2x/3+5/12\le0$ hasta $x=-5/8$, antes de la pérdida libre. Después, $1+y=3/4+3x/5$ y la potencia relativa es cero. Se tiene $y\le x$, luego $l\le H/16$. Las longitudes restantes son $\ge7H/16$ y el hueco mide $l$ o $2l$. Sus pisos permiten $m=\lfloor l/4\rfloor$ a ambos lados de una frontera central, con distancias extremas $\le2H$.

En el intervalo cerrado (3), las potencias de $H,m,R$ antes de constantes son $h=1+x$, $r=1+y$ y $r_+=r+1/16$. Se satisfacen
$$
  9/10\le h\le23/20,\qquad r-3/5\ge9/100,\qquad
  r_+-18/25\ge13/400,\qquad \min(1,h)-r_+\ge39/400 .
$$
Así $R\le\min(\ell,H)$ y $R=o(H)$ con margen, aun en los extremos. $A^-$ conserva al menos $H/4$ filas. Para $\delta(A^-,J)$ la nueva frontera deja espacio para $m'=\lfloor R/4\rfloor$ a ambos lados. Para la diferencia se usan $f,m$ originales y la misma malla en los dos grupos izquierdos. Se satisfacen [367, §1] y [368, §1], con $m^3/H\gtrsim\ell^{117/100}$ en este tramo. En $H>\ell$ el cargo común de [368, §2] difiere del cargo por separado a lo sumo en $O(1)$ ya que $R\le\ell$. La interacción alejada lleva su propia malla. La igualdad de las diferencias se toma en la misma raíz ordinaria.

## 2. Aplicación de las expansiones

Pongo $r_1=1+Y$, $S=1/2+h/3$, $\sigma=1/2+r_1/3$, $u=\min(x,0)$ y $p=\max(x,0)/2$. En los tramos separados se tiene
$$
 3/8\le r_1\le3/2,\qquad 3r_1-h\ge3/4,\qquad
 m_1\asymp\ell^{r_1},\qquad \ell^{1/3}\le m_1\le H/4 .
$$
Los márgenes macroscópicos sirven también en la orientación recíproca. Para $Y=y$ obtuve
$$
 \Delta=1/2+u-x/5,\quad
 D=5/8+p/2,\quad z=x/3-5/12 .
$$
Para el grupo alejado en (3), $\Delta$ disminuye $1/48$, $D$ aumenta $5/192$ y $z$ disminuye $5/96$. Así $0\le\Delta\le1/2$, $D-1/2\ge1/8$ y $D-p\ge5/16$. En $x\le1/2$ también $D-2p\ge1/4$ y $6/5-r_1\ge3/20$. Para $-1/4\le x\le1/2$ el paso recíproco cumple
$$
 \sigma-1/10-1/2\ge1/10,\qquad
 \sigma-1/10-2p\ge1/4,\qquad
 z_e\le-9/20,\qquad z_e+p\le-1/4 .
$$
Esto deja una misma separación de potencia para $d,e$ respecto de $\sqrt\ell,B,s_{m_1}$ en el uso de [336] y [349]. En particular $B\lesssim\ell^{2p+\xi}$ y el margen superior de $d$ lo asegura $\theta>0$ aun al tender $\Delta$ a cero. Para $x>1/2$ se conserva $B=o(s_M)$.

* En $x\le0$ se aplica [348, (7)] con cargos nulos y $b=B$, admitiendo $\omega=1/2$ en la condición $m_1^3/H\ge\ell^\omega$. La selección de [339, §2] conserva los dos exteriores libres para [348, (1)]. Sólo el término con $H^{-2/3}$ recibe el factor de soporte.
* En $0<x\le1/2$ sirven [126, §4], [138, §1] y [152, §1] con el centro $v_2$ y pérdida de regularidad menor que $\xi$. Se cubre la frontera tras la banda y su reflejo. Si $B>2b$ se dispone de la variante con ese tope de [338, §1]. Se usa [156] con $Q_H=1$.
* En $x>1/2$ es esencial [340, §§3–4]. Cerca de $5/4$ se tiene incluso $D-2p\to-5/16$ en la clausura de los rangos. La inversión usa el pago de entrada a tope $2b$ de [248], admisible porque $D>p$ estrictamente. El tope $B$ se usa antes para recuperar los cargos con $v$. [340] elimina el techo $\ell^{6/5}$ sobre la banda y admite hasta $H=\ell^3$. También [130, §§1 y 6] y [337, §1] admiten estas bandas de grado fijo.

Para $n$ arbitrario fijo, $d^2/w_H\lesssim\ell^{-2\theta}$, luego $2d^2<w_H/(j+1)$ simultáneamente para $j\le n$ cuando $\ell$ es suficientemente grande. En las particiones de [156, §2] las restricciones deterministas dejan una cantidad acotada en función de $n$ de segmentos por celda seleccionada. [346, (6)] con las reglas interiores prolongadas de [338] controla la suma simple sobre esos segmentos. Se conservan los cuadrados y los órdenes $j\ge2$ de [156, (2)] con $T_d^j\le T_d^2$. Los selectores se insertan en la media según [156, (4)], sin condicionar en la lista. Así se obtiene la versión de [350, (3)] con $n$ en vez de 12 y con $m_1$ como margen. No se extrapola la tabla numérica de [350].

El factor de la duración satisface $|\kappa_{\sqrt\ell} p'(\ell)|w_H\lesssim\ell^{-2}w_H=q_H H^{-1/3}$ para $p(\ell)=(1+\sqrt\ell)^{-2}$. En el tramo recíproco se usa [349, (1)] para $S_1$ antes de seleccionar y [156, (7)] en los órdenes desde dos. Se conserva $W_H T_d$ además del corchete de [350, (4)]. Para la diferencia de malla común [368, (1)] ya incluye estos precios. En el resto del rango se puede pagar $W_H$.

## 3. Cálculo independiente y control del programa

Usé primero exponentes de cada factor de los productos en [350, (3)–(4)] y [368, (1)]. Sean
$$
 L=2p+2u-\sigma,\quad C=x-h/3,\quad W=C+u+p-S,\quad
 F=z+D-\sigma,\quad A_R=\min(0,x+(r_+-h)/3).
$$
Aquí $L,C,W,F$ corresponden a $L_H$, $q_H H^{-1/3}$, $W_H$ y $T_d\,d/s_{m_1}$. Resultan $L-P=\Delta$ y $L+4(D-\sigma)-P=0$. La tabla resta $P$ a cada expresión bruta. Los extremos se entienden por clausura. La columna final da un punto de supremo.

| Uso | Potencia bruta | Supremo relativo | $x$ |
|---|---|---|---|
| Vecino | $L+p-D$ | $-1/16$ | $5/4$ |
| Simple fuera de (3) | $x+F+u-2h/3$ | $-1/1200$ | $3/20$ |
| Simple alejada | $x+F+u-2h/3$ con $r_1=r_+$ | $-1/192$ | $0$ |
| Simple del cambio | $x+F-p+A_R-2h/3$ | $-37/2496$ | $15/208$ |
| Simple con inversa de altura | $x+F-S$ | $0$ | $-5/8$ |
| Cuadrático | $x+2z+u-2h/3$ | $-1/4$ | $0$ |
| Cuadrático con inversa de altura | $x+2z-S$ | $0$ | $5/4$ |
| Duración sin mejora | $W$ | $0$ | $-1/4,\ 1/2$ |
| Duración desde orden dos | $W+z$ | $-1/4$ | $1/2$ |
| Duración simple | $C+p-\sigma+4(D-\sigma)$ | $0$ | $-1/4$ |
| Duración simple | $C+p-\sigma-2/5$ | $-1/10$ | $-1/4$ |
| Duración simple | $C+p-\sigma+z$ | $-1/10$ | $1/2$ |
| Duración simple | $C+p-\sigma+z_e$ | $-3/20$ | $-1/4$ |
| Duración simple | $C+z_e+x-2h/3$ | $-1/5$ | $-1/4$ |
| Duración simple | $C+z_e+x-S$ | $-1/4$ | $1/2$ |
| Duración simple | $2C-S$ | $-1/4$ | $0$ |

En el cambio, $A_R=\min(0,13x/15-1/16)$. La reducción en amplitud resta $p$ y el reemplazo de $Q_H$ por $P_R$ sustituye $u$ por $A_R$. La cuarta fila relativa es $-1/48+x/3$ hasta cero, $-1/48+x/12$ entre cero y $15/208$, y decrece con pendiente $-47/60$ después. En la tercera fila el ahorro frente a $Y=y$ es $5/96-1/192=3/64$. El término $1/s_H$ admite omitir la mejora de amplitud. Se conserva completo el sumando cuadrático incluso en la diferencia.

Las potencias son afines al partir en los ocho puntos de [369, §4], con los intervalos de uso de las filas 2–4 y 8–16. Los extremos de cada intervalo bastan. Ejecuté el programa con Python sin generar caché y cotejé también por separado los valores extraídos del Markdown con las dieciséis salidas de la función de máximos. En el código J2 designa la quinta fila y K1, K2 las dos siguientes. Para contrastar las fórmulas en el interior usé las expresiones brutas de mi tabla sobre 101 puntos racionales por intervalo entre nudos, con las tres ramas donde corresponden. Las 15 424 comparaciones con la función de cotas coincidieron. La justificación para todos los $x$ proviene de la afinidad, incluidas las ramas a cada lado de los cambios de regla.

### Pérdidas y límite de la altura

El programa comprueba el balance antes de pérdidas. El término $L_H T_d^n$ requiere aparte el recorte del árbol. En $x=5/4$ sin recorte se tendría $z=0$ y $\Delta=1/4$, así que ningún orden fijo corregiría esa estimación. Con la altura usada en [369], $z\le-\alpha$ en toda la región. Las potencias reales de $b,d,T_d$ son $p+\xi,D-\theta,z+\xi+2\theta$. Por ejemplo, se pueden tomar en orden
$$
 n=\lceil 2/\alpha\rceil,\qquad
 \theta=\frac{\alpha}{100(n+1)},\qquad \xi=\theta/10 .
$$
El margen de malla puede ser $\theta/2$ y se eligen después pérdidas de regularidad menores que $\xi$. Los factores constantes de pisos y techos se absorben al aumentar el umbral de $\ell$. Así $T_d\le1$ uniformemente y
$$
 \Delta+2\xi+n(z+\xi+2\theta)
 \le \tfrac12+2\xi-\tfrac34 n\alpha\le -1+2\xi .
$$
El precio relativo de $L_H(d/s_{m_1})^4$ aumenta en $2\xi-4\theta$. Para las dieciséis filas las variaciones son, en orden,
$$
 \begin{gathered}
 3\xi+\theta,\quad
 \xi+\theta,\quad\xi+\theta,\quad\xi+\theta,\quad\xi+\theta,\quad
 2\xi+4\theta,\quad2\xi+4\theta,\quad\xi,\\
 2\xi+2\theta,\quad \xi-4\theta,\quad\xi,\quad
 2\xi+2\theta,\quad\xi,\quad0,\quad0,\quad0 .
 \end{gathered}
$$
Se tienen pérdidas arbitrariamente pequeñas en las estimaciones elegidas a $n$ fijo y se fijan los momentos y fallos con margen para las uniones polinómicas de ese grado. No se necesita uniformidad de las constantes en $n$ ni en $\alpha$. Esto da (2) con la reserva de $4\alpha$, también para tamaños que se aproximan a los cambios de régimen.

## 4. Medias, signos y centros

Cada nivel aporta por fila $O_\alpha(\ell^{-9/4+4\alpha})$ ya que hay $R_*/H$ padres. Se absorbe el número logarítmico de niveles con $5\alpha<\epsilon$. En las hojas [141, §1] y [142, (1)] dan la suma individual menos las vecinas internas, a costo por fila $O_\alpha(H_0\ell^{-5/2+\alpha})$. [265, §2] utiliza la misma raíz y sus estimaciones por fila o pareja se aplican en $U_*$. Incluso puede ampliarse $U_*$ a un intervalo de $\lceil\ell^{60}\rceil$ con los márgenes requeridos. Hay $R_*(1-1/H_0)$ parejas interiores a hojas. Sustituir el factor por uno cuesta $O(\ell^{-2}/H_0)$ por [160, (1)]. Ambos errores caben justo al orden requerido con pérdidas.

Con $v=\ell+2\sqrt\ell-g$, queda $v=\kappa_{\sqrt\ell}p(\ell)-\ell^{-2}j(\ell)+O_\epsilon(\ell^{-9/4+\epsilon})$. [143, (1)] y [160, (1)] dan $c_{\rm ind}-J_*$ en $v$ y su opuesto en $g$. En [265, (2)] el grupo residual aparece con signo negativo y la diferencia $\ell^{-2}(j-J_*)$ y el término logarítmico son $O_\epsilon(\ell^{-5/2+\epsilon})$. Se obtiene (1) uniformemente para esos $U$ deterministas. No se identifica la corrección total en cinco medios.

Para una altura el cambio de umbral en [75, (1)] es $k^{2/3}|g-g_3|/\sqrt\ell$. Se aplica [63, (1)] al núcleo límite con dos puntas deterministas en cero para sumar esa magnitud en distancia de Kolmogórov. Se conserva el alcance de perfiles medibles entre semilla y plano. Un grado inferior a uno se cubre con el grado uno en [75].

En el campo se usa [115, (2)] para el error independiente de apoyo. Los coeficientes respectivos de $g-g_3$ y $b_\ell-\widehat b_\ell$ en el cambio de centro son
$$
 \begin{array}{c|cc}
 [326,(2)] & K(t-s)&\widehat w(y-x)\\
 [326,(3)] & j-i&w_K(y-x)\\
 [326,(4)] & j-i&T(t-s)-\ell(j-i).
 \end{array}
$$
Se utilizan las épocas nominales y en la última línea los índices efectivos. La identidad es $-r(c)=g-\ell b_\ell$. Incluso con las perturbaciones permitidas de índices, las columnas de la tabla son $O_{\mathcal C}(K)$ y $O_{\mathcal C}(\ell K^{2/3})$ respectivamente. Al dividir por la escala equivalente a $\sqrt\ell K^{1/3}$ resultan los dos costos de [369, §5] por el reagrupamiento de [260, §3]. El apoyo solo admite $\nu<6$ y el valor exige $2\nu/3<11/4$, o sea $\nu<33/8$. La holgura permite tomar $\epsilon$ pequeño. Se preserva el acoplamiento conjunto uniforme en probabilidad en compactos de $s<t$, con reflexión espacial de ambos argumentos para los cortes físicos. Si $k=t^{a+o(1)}$, se tiene $k=\ell^{a/(1-a)+o(1)}$, por lo que basta $0<a<33/41$. Estas estimaciones dejan abierta la igualdad para las tres correcciones y conservan la conclusión sin tope de grado para el centro exacto.

## 5. Versiones de las demás entradas

Los códigos abreviados dan los primeros dieciséis caracteres del SHA-256.

* **Árbol y esquinas**. [117, §§1–2](117_diferencias_mixtas_con_exigencias_previas.md) ae6c38970910ce94, [129, (3)](129_cancelacion_y_expansion_con_error_235_sobre_126.md) 1f0dcbbaa32d79ce, [252, (2)](252_amplificar_con_las_visitas_exteriores_fijas.md) 0ae71438f3f3acc1, [340, §§1–4](340_calibracion_y_grupos_separados_hasta_altura_cubica.md) 206eaa709a4ecfe5, [344, (2)](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) 41b429163c066cef, [345, §5](345_tres_correcciones_con_resto_de_orden_487_sobre_222.md) c0776eee1a580634, [350, §§1–5](350_tres_correcciones_hasta_orden_227_sobre_102.md) 8d4c35545cb0d157.
* **Topes y cargos**. [126, §§1,4](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256, [130, §§1,6](130_dos_cadenas_disjuntas_con_una_salida_comun.md) 89ff194cf1a01285, [136, §1](136_precio_de_dos_omisiones_en_la_malla.md) 5cefd1c4237c5d20, [138, §1](138_margenes_mas_alla_de_tres_medios.md) b12ddea5a2ca3d20, [152, §1](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf, [248, §§1–3](248_centrar_antes_de_la_ultima_banda_libre.md) 466963f942d4039b.
* **Selección y expansión**. [151, §1](151_costos_con_relojes_en_ambos_exteriores.md) fe22fac5798d5dff, [155, (1)](155_centrar_el_residuo_con_dos_exteriores.md) ebb068e2923cd977, [156, §§1–6](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231, [336, §1](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) 3ece84130f911ad8, [337, §1](337_contar_brechas_pequenas_en_tiempos_separados.md) adc9cc1f1bbfd91c, [338, §1](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) 05a27d2dd2465782, [339, §2](339_errores_de_punta_con_un_test_exterior_separado.md) 7dfe99c5981b76f8, [346, (6)](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) b0cc7475faa841da, [348, §5](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) 3ff07266e9b43b22, [349, (1)](349_el_indicador_binario_y_la_duracion_del_prefijo.md) 1dc9de85547a5066, [367, §1](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) 56116961474f6135.
* **Medias y forma**. [141, §1](141_interaccion_de_filas_no_consecutivas.md) 3278f133bd31a67e, [142, (1)](142_reduccion_a_una_pareja_de_vecinas.md) b6e1f399152abcd5, [143, (1)](143_tercer_termino_del_costo_individual.md) 08e20f4c5a0f0836, [160, (1)](160_tasa_de_raiz_cuadrada_en_la_ley_de_una_pareja.md) 1372af17861c2b17, [161, §1](161_tres_correcciones_hasta_treinta_y_nueve_cuarenta_y_nueveavos.md) d76daca9c3cc9f84, [265, §§1–2](265_forma_con_el_grupo_interior_y_corrimiento_logaritmico.md) afb4f0a5c0201a82.
* **Centros y cartas**. [59, §1](59_transferencia_osbd.md) ee11e302642973a4, [63, (1)](63_densidad_uniforme.md) e0da2775f98d7d15, [75, (1)](75_tasa_puntual.md) 4bee087ffeedde6f, [115, (2)](115_arranque_directo_y_pendiente_de_apoyo.md) 46c6907530d1f715, [209, §1](209_campo_en_tiempos_fisicos.md) a5a137f18955c4ec, [260, §3](260_serie_por_volumen_y_orden_arbitrario_con_dos_duraciones.md) b0b83da01f3dc4da, [326, §§1–3](326_osbd_hasta_el_eje_sin_restriccion_de_crecimiento.md) 4381f4a96a32cd89.
