# Revisión adversarial de [353] · Separación en tres filas y frecuencia de exteriores

15 de diciembre de 2026. Revisión independiente de [353, §§1–4](353_tres_filas_para_transferir_la_frecuencia_de_los_exteriores.md), SHA-256 `7d1b081c41fe09dd04e9767683262e71132d340f30e8db1cdddb6aafeafa1e9d`.

**Dictamen favorable.** Verifico (1) para los dos destinos de §1 y las tres mejoras a potencia inversa de $n$ en [308, (7)], [318, (2)] y [324, (2)]. No encontré una brecha que requiera cambiar la demostración. El precio uniforme del incremento se obtiene ya en la medida de candidatos de [327, §2]. La frecuencia se transfiere para una lista completa en su ley marginal marcada. El argumento para las alturas terminales mantiene el cambio por niveles para el fallo dentro de la lista. Por sí sola esta nota no cambia la velocidad de [323, (1)] ni la de la factorización de [324, (1)].

## 1. Medida usada y soporte de los contactos

Tomo $n\ge1$ entero, $r=r(c)$ determinista, $M=c^{-1/2}$ suficientemente grande, $p=r/M\to-1$. Son los parámetros de [307, §1]. La ley de fondo es el equilibrio ordinario bilateral, con Poisson de tasa uno por fila y por unidad **física**, antes de las inserciones de cálculo. En $\lambda$ se integra $du$ para $u<0$ y se suma en $i$. Las alturas de cálculo son enteras y se comparan con ancla común anterior a los cambios. La versión causal de [306, §1] se obtiene por [304, §2] a precio fijo. El término $2M a_0/B$ de esa aproximación tiende a cero haciendo crecer la distancia a $M$ fijo. La existencia de un encuentro entre los dos elegidos inferiores se sigue también a precio y puntas fijas por unión sobre $n$ vecinos en [269, §2]. Una vez que se tocan comparten prefijos por la regla inferior. Con los conos finitos queda una sola separación, en la marca que hace avanzar la rama derecha. Para estos dos hechos cualitativos alcanza el límite al pasado a cada precio.

Escribo $a=i+1$, $H=h_i+f_i=1+\max(h_i,h_{i-1})$ y $J=1+\max(h_i,h_a)$ en el corte $u$. Para cada destino $y=0,n$ y su lista respectiva $T=P,Q$, sean $F_y$ su valor original y $V_y$ el valor al añadir primero $a$ y luego $i$. La evolución por máximos da
$$
 h_y^a=\max(F_y,J+T_a),\quad V_y=\max(h_y^a,H+T_i),\quad
 X_y=V_y-h_y^a,\quad d_y=(1+H+T_a-V_y)^+ .
$$
La última fórmula incluye el caso $h_a\ge H$, pues entonces $J\ge1+H$. Se deja $-\infty$ donde no hay acceso.

Por [254, §1] y [276, §1] se tiene $I>0$ exactamente en $X_0>0$, $d_n>d_0$. En efecto, si $r_0=(d_n-d_0)^+>0$, basta el sumando de índice cero de $D$ cuando $X_0,X_n>0$. Con $X_0>0=X_n$ se cobra $B_{0n}/2>0$. Además
$$
 0\le I=D+B_{0n}/2\le r_0 X_0\le f_i^2\le m_i^2 .
$$
Para la segunda desigualdad, si $B_{0n}>0$ el sumando de índice cero pierde al menos $B_{0n}$ frente a $X_0$. Se usan $X_0\le f_i$ y $d_n\le(1+H-J)^+\le f_i$. Para los destinos simultáneos $0<n$ el término de borde de [276, (2)] se anula. En particular $\int B_{0n}\,d\lambda=j=v(r)\ge1$, luego $\mathfrak m_n\ge1/2$. [275, (2)] da simultáneamente la finitud uniforme y
$$
 \nu_n(m_i>l)\le 2\int {\bf1}_{\{X_0>0,\ d_n>d_0,\ m_i>l\}}m_i^2\,d\lambda
 \le C e^{-dl}.
$$
Esto confirma el uso de [306, (1)–(2)]. El soporte de $I$ puede incluir $D=0$ y $f_i=1$.

## 2. Preparación de [327] en todo ese soporte

$X_0>0$ implica $V_0=H+P_i>h_0^a\ge F$ y $d_0=(1+P_a-P_i)^+$. Como $d_n>0$ se tiene
$$
  1+H+Q_a=V_n+d_n>G,\qquad
  Q_i+d_n\le1+Q_a,\qquad 1+H>J .
$$
En particular $P_i,Q_a$ son finitos y $H>\max(h_{i-1},h_a)$. Multiplicidad de óptimos, $d_0=0$ y ausencia de acceso cruzado están permitidos. Si existen los dos accesos cruzados, sumar $1+P_a\le P_i+d_0$ y $Q_i+d_n\le1+Q_a$ da $P_a+Q_i<P_i+Q_a$. Si falta alguno la desigualdad estricta sigue. Éste es $J_i$ de [273, §1]. Con su lista y [272, (1)],
$$
 e_i=(P_a-P_i)^+\le f_i,\qquad
 d_i(h)=\max(F-P_i,G-Q_a)-h_i\le H-h_i=f_i .
$$
En la última cota es indispensable la integralidad de $G-Q_a<1+H$. La lista depende del futuro, tiene soporte finito en el cono y su precio en $i$ es al menos cero. A horizonte finito la masa de $J_i$ es finita por el cono del primer destino.

Así, para $-T<u<0$ en $I>0,\ m_i\le l$, el fallo del incremento tiene integral marcada a lo sumo
$$
 2 l^2\mu_l\{h_i(u)-h_i(u-l)>C_0l\}\le C l^2 e^{-dl}.
$$
[327, (2)] está probado con $k=i$ y $L=l$ para **todos** los candidatos antes de la restricción de [327, §3]. Revisé en particular tres posibles restricciones ocultas.

* El supremo de [275, (1)] cubre todos los $z\ge0$ enteros. El corte $M^{1/20}$ de [273, (1)] sólo separa los dos regímenes de la prueba de [275].
* Los ensayos de [327, §2] sobre las últimas $l$ unidades y sobre las rectas de duraciones $T_j=2^j C_2l$ usan [272, (2)] con longitudes físicas deterministas. En el paso largo la pérdida logarítmica en el exponente es $O((1+\log l+j)^{100})$, uniforme frente a $2^{j/2}l$ en el sentido de cociente tendiente a cero. El precio auxiliar superior está fijo en el interior. El cruce y el límite de rectas sólo se usan en su compacto fijo. No hay restricción de $l$ en función de $M$.
* La cota es independiente de $T$. Se puede anclar antes de $-T-l$ al comparar los incrementos y agotar el horizonte por monotonía. Se absorbe $l^2$ disminuyendo el exponente y se aumentan las constantes para $l$ acotado.

En particular no se usa el resultado sobre la integral de $D$ de [327, (1)], cuya prueba impondría restricciones de soporte innecesarias aquí. Tampoco se requiere la cota local de [352].

## 3. Ensayo, desempates y costo integrado

Para el éxito de [353, §2] se usan los valores del original antes de renovar. Dado éste, $K=\lceil(C_0+1)l\rceil\le(C_0+2)l$ y $0\le d_0<d_n\le l$. Las nueve cuentas de la tabla son independientes en el sorteo nuevo y su parámetro es $l/3$ en cada una. El producto es
$$
 e^{-3l}\frac{(l/3)^{K+1+d_0}}{K!\,d_0!}
 \ \ge\ e^{-3l}\,[3(C_0+2)]^{-K}\,(l/3)\,3^{-d_0}
 \ \ge\ e^{-C_1l}.
$$
Admite $d_0=0$. No se fija un orden suplementario dentro de los tercios.

1. El nivel $B$ de $i$ al terminar el primer tercio es al menos $h_i(u-l)+K\ge h_i(u)+l\ge H$. La comparación vale aunque se haya saltado desde la izquierda durante ese tercio.
2. La fila $i-1$ conserva su historia por la orientación. Su altura en el intervalo está siempre por debajo de $B$. La única marca de $a$ ocurre a época $s$ del tercio medio y lee estrictamente $i$, ya que $h_a(u-l)\le h_a(u)<B$. Las marcas finales de $i$ leen siempre $i$. En $u$ quedan $B+d_0,B+1$.
3. La fila $i+2$ queda quieta. Durante todo el intervalo está por debajo o a la altura original de esa fila. A la derecha la misma desigualdad se propaga por monotonía. Este paso protege contra la competencia futura de las filas a la derecha incluso si $B$ es muy grande.
4. Hacia cero se tiene $B+d_0+P_i\ge B+1+P_a$ y la primera cantidad supera $F$. Hacia $n$ se tiene $B+1+Q_a\ge B+d_n+Q_i>B+d_0+Q_i$ cuando $Q_i$ es finito, y ventaja inmediata si falta ese acceso. La opción por $a$ supera $G$. Los otros sitios cuestan a lo sumo $F,G$ respectivamente. Puede haber empate hacia cero aun con $d_0=0$ si $P_i=1+P_a$. El mínimo puntual de óptimos de [308, §2] elige el menor sitio ganador en el corte. Por eso salen $i,a$ en ese orden.

Volviendo desde el corte los dos elegidos se juntan en la cara anterior de la única marca de $a$. Son distintos desde su cara posterior hasta $u$, y no pueden encontrarse después de $u$ porque compartirían prefijos. Quedan identificadas la fila inferior $b=i$ y $l/3<u-s<2l/3$ en tiempo físico. No se confundió esa fila con la de la marca.

Como búsqueda auxiliar de contraejemplos enumeré en memoria los valores $h_i=0$, $h_{i-1},h_a\in[-4,4]$ enteros con $H>h_a$, premios $P_i=Q_a=0$, $P_a,Q_i\in\{-\infty\}\cup[-7,7]$ enteros y máximos rivales de las demás filas en $\{-\infty\}\cup[-5,6]$ enteros para cada destino. Con los tres máximos de §1 en cada destino comprobé las desigualdades de §§1–3 al nivel mínimo $B=H$. Los 365806 casos de contacto incluyeron 164720 con $D=0$, 100800 con $f_i=1$, 40770 empates hacia cero con $d_0=0$ y 78058 con algún premio cruzado inexistente. Las clases se superponen. Este chequeo admite tablas abstractas y sólo sirve para detectar errores finitos. Las desigualdades anteriores prueban el paso sin tope.

Sea $K_{i,u}$ el núcleo de renovación libre. A punto fijo conserva el producto de los relojes con los auxiliares independientes. La causalidad permite usar la misma entrada al comienzo del intervalo. En la parte buena de $E$ la probabilidad por ese núcleo de $A\cap\{b=i,\ s<u<s+l\}$ es al menos $e^{-C_1l}$. Acotando ahí $I/\mathfrak m_n\le2l^2$, soltando luego las condiciones de partida y recién entonces usando la marginal ordinaria,
$$
 \nu_n(E,\mathrm{buena})
 \le 2l^2 e^{C_1l}\,\mathbb E\left[
 {\bf1}_A\sum_i\int_{-\infty}^0 {\bf1}_{\{b=i,\ s<u<s+l\}}\,du\right]
 \le 2l^3 e^{C_1l}\Pr(A).
$$
Es Tonelli para un evento $A$ común sin uso del punto oculto. Sólo una fila contribuye. Los nulos para cada $i,u$ determinista son inocuos bajo las integrales. Se emplea la marginal ordinaria del sorteo libre, sin condicionarla en el éxito. Se absorbe el prefactor ampliando $C_1$ a $C'$. Esto demuestra (1), con $d,C,C'$ uniformes. Si se realizase el cálculo en tiempo reducido, aparecerían $M^2du_*$ y una ventana de largo a lo sumo $l/M^2$, con la misma cancelación.

## 4. Localización y ampliación de la frecuencia ordinaria

En [307, (1)], $\theta=8/25$ y $\Theta=7/20$. De $R_{T_n}=n$ resulta
$$
   d n^{10/7}\le T_n\le C n^{25/16}.
$$
Al tomar $l=\lfloor a_0\log n\rfloor$ con $0<a_0\le1$ fijo, la nueva antigüedad $-s_*$ supera a $-u_*$ en menos de $\log n$ y las dos posiciones transversales difieren en menos de esa misma cantidad. Para los $\epsilon$ de [308, §4] un fallo de localización en la marca implica un fallo ordinario de [308, (6)], por ejemplo duplicando el límite inferior y dividiendo por dos los superiores. La versión con esos factores está en (6). Si el precio ordinario es $C n^{-\kappa_0}$, elegir $C'a_0<\kappa_0/2$ da en (1) un exponente positivo $\min(d a_0,\kappa_0/2)$ hasta ajuste de constantes por la parte entera. Esto prueba la primera mejora de §3.

Para la segunda se ha de evitar aplicar [318] literalmente con una sola unidad adicional. A $M$ fijo grande y $n$ arbitrariamente grande, $l/(3M^2)$ puede superar uno. Rehice la ampliación en la ley ordinaria.

* Fijo de antemano $N=\log_2 n$, $j\in[N/4,N/2]\cap\mathbb Z$, $S=2^j$, $R=B_S^2$, $d_j=2^{\lfloor\log_2 R\rfloor}$. Se tiene $S\ge n^{1/4}$, $d_j\ge R/2\ge c_1 n^{4/25}$. Para $v=\lfloor s_*\rfloor$ la fila $b$ a tiempos $[v,v+1+\log n]$ recorre un intervalo más corto que ambos pasos de la malla. Cada coordenada toca a lo sumo dos intervalos semiabiertos. En total son a lo sumo cuatro celdas por centro e índice, aun en las fronteras. Para cada posible $(b,v)$ ésta es una lista determinista.
* Por [316, (2)] salvo fallo de potencia el centro pertenece a una lista de cardinal $O((1+n^\epsilon T_n)(1+n^{1+\epsilon}))$, polinómica sin factor $M$. Se usan las pruebas de [315] simultáneas en centros antes de leer la separación. Los desplazamientos de $(t_C,x_C)$ respecto de $(v,b-v)$ son a lo sumo $S/2+1+\log n$ y $R/2+1+\log n$. Así $t_C+2S\ge s_*+3S/2-1\ge s_*+S$ y $t_C+3S\le s_*+7S/2+1+\log n<s_*+4S$. Queda margen hasta el presente en (2) de [316]. Para el corte $-2$ se conserva el margen hacia el pasado de la misma caja ampliada.
* Por monotonía de la pérdida de [316, (1)] y [317, (1)] con $a=1/4,b=1/2$ vale [318, (5)] simultáneamente en todas las candidatas del índice regular. La pérdida en el corte $2$ es uno de los dos sumandos no negativos en $(P-Q)(X)-(P-Q)(Y)$ para las posiciones $X<Y$ de las dos ramas, después de dividir la pérdida por $B_S$, como en [318, (4)]. Las comparaciones de altura y de déficit se hacen en la caja $J=j+k_0$ con ampliación fija. Por [307, (1)] el cambio de unidades es acotado. Las pruebas adicionales de acceso y módulo entre $2$ y $3$ de [288] están a distancias entre fracciones positivas fijas de $S$ del centro entero. El precio condicional por grupo de [315, §4] se puede hacer suficientemente pequeño para pagar cuatro candidatas.

## 5. Pruebas condicionales, opciones y transferencia

En [318, (6)] fijo el centro entero y tomo $W_k$ de [315, §2], medible sólo en los relojes de su corona por [313]. Para $r'=J+2-k\ge1$ la probabilidad ordinaria de que la probabilidad condicional de exceder $L_0 2^{r'\theta/16}$ supere $p_0 2^{-r'}$ en alguna candidata es a lo sumo
$$
  4 C_m p_0^{-1}L_0^{-m}\,2^{-r'(m\theta/16-1)}.
$$
Se obtiene por Markov y esperanza iterada. Al integrar ordinariamente en $U_C$ sólo sobreviven los relojes de la corona $k$ exteriores a $U_C$. Para $k,r'$ el índice $j$ está fijado. El máximo de los $r'$ fallidos, cero en ausencia de fallo, domina el número de índices fallidos por $k$. Los máximos de coronas distintas son independientes para este centro. La suma de sus costos con peso $e^{\lambda r'}$ se controla eligiendo primero $\lambda$ para el presupuesto de excepciones y la unión en centros, luego $m$ grande y luego $L_0$ grande. Así los momentos exponenciales de los máximos se acercan uniformemente a uno. La suma en $k$ da el mismo tipo de costo de potencia que en [315]. La suma de los umbrales $p_0 2^{-r'}$ no supera $p_0$ para cada candidata. No se presupone independencia entre celdas de la misma corona.

Para [318, (8)] el ensayo $E$ de [312, (2)] depende del interior del recinto y el evento $G$ sólo de la losa. La media ordinaria de $\Pr(G^c\mid E,\mathcal O_C)$ es $\Pr(G^c\mid E)\le\pi$ por independencia de $E$ del exterior. Su exceso sobre $\sqrt\pi$ cuesta a lo sumo $\sqrt\pi$ y se detecta en esa losa. Por [320, §3] hay tres opciones a distancia mutua al menos $\sigma_0S$ entre sus intervalos. A lo sumo una por candidata puede tener un intervalo a distancia menor que $\sigma_0S/3$ del centro entero. Se agrupan los restantes por lado, con distancias entre $\sigma_0S/3$ y $3S$ para $n$ grande. Se usa [315, §4] con unión acotada. La lista de [321, §2] de consultas posibles se fija antes de reducir $\pi$ y la duración. La opción omitida puede cambiar entre candidatas. Dos exteriores buenos disponen de una opción común al tener al menos dos de tres cada uno.

Se distribuye la tolerancia entre estos grupos y los de §4. El resultado ordinario excluye con probabilidad $\le C n^{-\kappa_0}$ que haya demasiados índices con **alguna** candidata fallida en la lista de la separación. Este único evento ordinario es medible por el centro y sus listas finitas. $\kappa_0>0$ es independiente de $a_0$ porque se preparó la ventana completa hasta $1+\log n$ desde el entero.

En el punto marcado cada reloj cambiado tiene desplazamiento temporal reducido $\le l/M^2$ y transversal $\le 2+l/M^2$. Los márgenes de $U_C$ son por lo menos $3S/2$ y $(W-1/2)R$ en todas las escalas. Por tanto se conservan simultáneamente los exteriores relevantes. La entrada reanclada anterior, las listas futuras, el máximo de caminos que evitan el recinto con ambas caras de los saltos y las integrales ordinarias del interior son funciones de esos exteriores. Las versiones se fijan a la vez en la familia numerable de celdas. El sesgo del exterior de la celda seleccionada tiene densidad $m_C/\mathfrak m_n$ por [322, §1], lo que admite los mismos nulos. El valor de las alturas dentro del recinto sí puede variar.

En la llegada $b=i$ y $s_*\le u_*\le s_*+\log n$. Cada fallo de un índice marcado fuerza el fallo de una candidata de ese mismo índice. Se aplica (1) una sola vez para el exceso total, con la elección de $a_0$ de §4 para este nuevo $\kappa_0$. La independencia de coronas se empleó únicamente en la preparación ordinaria. No se reemplazó la ley interior condicionada de la marca por Poisson ordinario. Lo ordinario en [318, (6),(8)] es la integral que **define** la prueba del exterior.

Para el tamaño determinista $n'\in[n,2n]$ al mismo precio, $N'=\log_2 n'\in[N,N+1]$. Sobre los índices comunes sirven las propias estimaciones en cada tamaño, con presupuestos reducidos si hace falta y ventana $1+\log(2n)$. La cota vale uniformemente para cada pareja y cada radio fijo en el sentido de [318, §2]. No se unió en todos los $n'$ ni se condicionó en el éxito de una exploración.

## 6. Alcance en las listas

**Alturas.** En [324, §2] el test está normalizado por $\|\Phi\|_\infty+M\sqrt n\sum_z L_z\le1$, con invariancia por suma común y filas terminales de módulo $\le n^2$. Para $0<\epsilon<7/16$ también suficientemente pequeño para [308], la zona de §4 está dentro de $n\le-u_*\le n^2$, $|i-u_*|\le n^{3/2}$ para $n$ grande. Por tanto la masa exterior a esa lista de celdas ya cuesta $C n^{-\kappa}$. La lista es determinista, polinómica en $n$, con $S=2^{\lfloor2N/5\rfloor}$.

Verifiqué que no aparece una segunda pérdida subpolinómica. A celda determinista, las dos entradas en $t_+$ son conjuntamente independientes del futuro y tienen incrementos de equilibrio. En [282, (4)] con paso $1/(2B_{-t_+})$ se satisface la condición de escala por $t(B)=4B^2/w_{1/B}(p)$ y la monotonía de $w$ en el paso. El radio de esa cota es $4R_{-t_+}\le C n^{4\Theta}$, absorbido en el corte de filas $n^4$. [278, (1)] con duración física $4M^2S$ y deriva restada da costo en norma fija $C_q M n^{1/5}$. Hasta el umbral $M n^{9/20}/2$ queda una potencia $n^{1/4}$ para pagar uniones en celdas y filas. Por ello el fallo ordinario simultáneo cuesta $C_h n^{-h}$ para cualquier $h$ fijo. La unión sólo usa las filas de destino posibles y admite listas con repeticiones.

En el fallo marcado de la celda de la lista se usa [306, (3)] con $l=\lceil N\rceil$, independientemente del $l$ anterior. La contracción conserva el perfil en el punto y las dos inserciones cambian la altura real a futuro en a lo sumo $l$, mientras quedan intactos el perfil artificial con deriva y los relojes desde $t_+$. Esto fuerza el único fallo ordinario anterior con la mitad del umbral. Para $h=2$ se paga $C l^3 n^{-2}+C e^{-dl}\le C'e^{-d'N}$. En el éxito el costo del test es $\le M n^{9/20}\sum_z L_z\le n^{-1/20}$. Junto con la nueva localización esto prueba la tasa de §4 de [353]. El control de tres filas por sí solo no ofrece la proximidad uniforme de los dos perfiles.

**Listas de datos exteriores.** Como comprobación de interfaz, los índices de [354, §1] entre $\lceil(N+1)/4\rceil$ y $\lfloor 2N/5\rfloor$ pertenecen al rango común. Con [352, (6)] como entrada aparte, la excepción por masa grande cuesta $C e^{-c(\log n)^2}$ ya sumada en índices. La frecuencia de [353, §3] basta entonces para el presupuesto $2\eta N$ por lista, pues $\eta N'\le2\eta N$. Esto sólo usa la ley marginal de cada lista completa de [322]. Una exploración que la conserve al promediar sus indicadores puede pagar el fallo de ambas frecuencias por unión. Esta comprobación se limita al uso de la frecuencia. No certifica la construcción de las transiciones de [354] ni deduce de [353] una cota condicional de los errores interiores.

## 7. Versiones y dependencia de las fuentes

Prefijos de SHA-256 de los textos cotejados. Los lemas de las notas anteriores intervienen con el alcance indicado en los apartados precedentes. Se verificó la interfaz sin redemostrar íntegramente las notas de entrada.

* **Equilibrio y contacto**. [254, §§1–2](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) `5e8145f894c93269`, [269, §2](269_momentos_temporales_con_perdida_logaritmica_uniforme.md) `cbc8c04d04311e8d`, [272, (1)–(3)](272_incrementos_bajo_la_medida_de_aristas_sin_tope_de_edad.md) `d2013a5779e9764c`, [273, §1](273_aristas_de_deficit_moderado_sin_termino_de_horizonte.md) `a82066016d1b5d79`, [275, §§1, 7](275_contacto_exponencial_uniforme_a_todas_las_edades.md) `8cf7e13da53c7a22`, [276, §§1–3](276_exceso_de_contacto_en_orientacion_espacial_y_temporal.md) `98a3861602aec07f`.
* **Cambio de ley**. [304, §§1–2](304_transporte_de_ventanas_a_precios_reducidos.md) `570a3d53be911229`, [306, §§1–3](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md) `0694ac8c487c7e4c`, [327, §§1–3](327_reemplazo_en_cuatro_filas_y_exceso_de_contacto_de_potencia.md) `5f2058952b8c71c4`.
* **Escalas y pruebas**. [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md) `06e004084e229077`, [308, §§2–4](308_ramas_y_localizacion_uniforme_del_contacto.md) `f0e7c89fde017d84`, [288, §1](288_compacidad_del_campo_con_escala_de_radio_finito.md) `3b68188679ed1aad`, [312, §2](312_reunion_y_premios_con_precision_prescrita.md) `dc5c2156690227fc`, [313, §1](313_conexiones_desde_cualquiera_de_las_puntas.md) `30c2058adeddd99b`.
* **Frecuencia**. [315, §§1–5](315_controles_en_coronas_y_ventanas_laterales.md) `b4788655da85b2b3`, [316, §§1–2](316_elegir_las_franjas_para_el_cambio_de_destino.md) `cd13a810d7e39ede`, [317, §1](317_frecuencia_de_perdidas_pequenas_al_cambiar_de_destino.md) `2e3911dfb39be379`, [318, §§1–5](318_las_celdas_y_sus_datos_exteriores.md) `32f6ab8406b10f66`, [320, §§1–3](320_dos_exteriores_y_una_muestra_de_referencia.md) `fbbac1273ed2462d`, [321, §§1–2](321_las_dos_hileras_y_la_identidad_de_contactos.md) `790229f56c92dbda`.
* **Listas**. [278, (1)](278_corriente_browniana_en_toda_duracion_divergente.md) `5fa9c61ca189ef26`, [282, (4)](282_transitos_en_unidades_del_eje_y_escala_local.md) `3d1fa026e6cc9e0e`, [322, §1](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md) `3e976362cd99989f`, [323, §1](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md) `55afe5052117095f`, [324, §§1–3](324_factorizacion_uniforme_sin_cota_sobre_los_conos_fisicos.md) `2673da7a335c1002`.
* **Interfaz posterior, sin uso como premisa de [353]**. [352, §4](352_masa_local_de_contacto_uniforme_sin_restriccion_de_volumen.md) `c66d0a17f425c5db`, [354, §§1, 4](354_prolongar_el_empalme_y_comparar_areas_a_tasa_de_potencia.md) `726899f860164c9b`.
* **Fuentes de densidad fija en sólo lectura**. [N192, §§1, 3–4](../../avances/auditoria_kpz/alternativas/tres_filas.md) `ac5fcbeaf2b047af`, [N194, §§1–3, 6.1](../../avances/auditoria_kpz/lecturas/tres_filas.md) `abd340e86da94255`, [N201, §2](../../avances/auditoria_kpz/alternativas/continuar.md) `607b10837aba39d6`, [N211, §1](../../avances/auditoria_kpz/lecturas/continuar.md) `91194eb30717138f`.

Las cuatro versiones de la línea superior coinciden con la tabla de [353]. N194 revisa N192 y distingue su §6.1 como propuesta, cuya ampliación en los exteriores vuelve a comprobar N211 para N201. Las uso para el mecanismo de renovación y la elección de candidatas. Sus estimaciones de probabilidad a precio físico en un compacto interior no se trasladan al eje. En esta prueba las cotas uniformes provienen de [275], [327, (2)] y las estimaciones ordinarias en unidades de [307]. La única comparación a precio auxiliar interior de [327, §2] se realiza en un compacto fijo. La deducción de [353] no necesita la frecuencia mejorada en ninguna de las premisas.
