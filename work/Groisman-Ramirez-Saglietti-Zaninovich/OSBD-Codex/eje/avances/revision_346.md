# Revisión independiente de [346] · Los dos precios de la brecha

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [346, §§1–5](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md), SHA-256 b0cc7475faa841da5aceade478c782fe0d4585a796bb3f62bce3ac2921d56d01. Considero demostradas (1)–(6) bajo los enunciados previos citados y con el alcance de [337, §1] y [338, §1], respectivamente. No encontré una brecha que requiera corregir la prueba. En particular, el ensayo auxiliar debe olvidar las regiones posteriores en **los dos máximos** y en el ensayo final. La versión leída lo hace.

## 1. Entradas y alcance

Usé las siguientes versiones, con prefijos SHA-256.

* [119, §1](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de, [337, §§1–3](337_contar_brechas_pequenas_en_tiempos_separados.md) adc9cc1f1bbfd91c y [124, §§1 y 3](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) 1ad62b6c014b26ef para la ventana, los cortes, la duplicación y el ensayo local.
* [02, §1](02_induccion_cajas.md) c96ff8c783388a64, [07, (MC3)](07_tres_brazos.md) 8ccef29692a96d46, [08, (2) y §3](08_geometria_minima.md) e290b22afb1755c4 y [130, §2](130_dos_cadenas_disjuntas_con_una_salida_comun.md) 89ff194cf1a01285 para los déficits, el módulo, la duración y la separación.
* [341, §1](341_cruces_canonicos_exactos_y_omisiones_con_extremos_moviles.md) a312217bfff95b6e, [342, §1](342_anticoncentracion_de_una_entrada_arbitraria_con_un_nivel_en_la_cola.md) 9be1630a1aa1ab6e y [343, (1)](343_anticoncentracion_del_libre_con_premios_en_los_dos_extremos.md) 5a8ec9e37e632f40 para los datos admisibles y la anticoncentración. Cotejé el uso del completamiento de [344, §5](344_tres_bandas_para_dos_omisiones_con_visitas_exteriores.md) 41b429163c066cef.
* [125, §§1 y 3](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) 6071775aa29ce05a y [338, §§1–5](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) 05a27d2dd2465782 para los pesos. Para las sumas seleccionadas, [152, §§2–3](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf y [156, §2](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231.

Se usa la ley ordinaria de las filas independientes de Poisson de tasa uno. Para el momento se fija la caja, $f,m,D$, el corredor, la malla y el segmento antes de observar los relojes. El margen a ambos lados de $f$ y a izquierda de $f-m$ es una fracción positiva de $M$. Los grados de crecimiento son fijos. Las uniones de probabilidad alta permiten elegir después segmentos y miembros de las familias deterministas cubiertas. Los dos lados de un salto se toman en el orden de los cortes, usando el mismo lado para concatenar. Las marcas que se cobran pueden ser una subsecuencia. Las esperas siguen permitidas al borrar una región.

## 2. Radios y ensayo final después del borrado

El rango de $D$ implica $m\ge\ell^{6\eta}$ y $R\ge\ell^\eta$. Tomo $0<\beta<\eta$. El primer índice siempre se retiene. Para $j>1$ con $0<r_j<m$ se tiene
$$
 w_{r_j}\le D^2l_j/K_*<w_{r_j+1}\le 2^{2/3}w_{r_j}.
$$
Esto da (2) en el caso retenido y $l_j<2^{2/3}K_*\ell^{2\beta}$ si se descarta. Con $r_j=0$ la última conclusión sigue de $D^2 l_j/K_*<w_1\le D^2$. Si $r_j=m$ el precio cuadrático es $R^{-2}$. El vecino considerado es el inmediatamente anterior de la tupla distinta **completa**, aunque se haya descartado. Para todo posterior retenido $v>j$,
$$
 y_{i_v}-y_{i_j}=(i_v-i_j)D^2\ge l_vD^2\ge K_*w_{r_v}.
$$
Esta desigualdad sólo exige el radio del índice posterior.

Para $r=r_j$ retenido se tiene $r\ge\ell^{3(\eta+\beta)}$. Con $r'=\lfloor r/4\rfloor$ y $h=\min(r',r_v)$ para $v>j$ retenido, $D/s_h\le C\ell^{-\beta}$. Se puede usar [337, §2] en $r'$ y [08, (2)] hasta alturas $h/2$ con déficit $K D$, pues $h^{-1/3}\sqrt{\Lambda+K D/s_{h/2}}=o(1)$. Todos los corredores caben por los márgenes y $K w_M/(M\lambda)=o(1)$.

Por la duplicación de [124] y Greene, $A_{i_j}$ da dos cadenas con peso agregado al menos $2C_f(y)-K_1D$ tras sustituir los prefijos duplicados por prefijos reales óptimos. Esta sustitución puede compartir marcas antes de las últimas $m$ filas. Cada cadena real vale a lo sumo $C_f(y)$, luego tiene déficit $\le K_1D$. Cada restricción tiene ese mismo tope respecto de su propio libre por sustitución. Las entradas a las últimas $r'$ filas satisfacen [337, (4)] en la regularidad simultánea.

Para los extremos $a,y$ permitidos en el ensayo de [337], la pendiente $\theta=(y-a)/r'$ cumple $|\theta-\lambda|\le K w_{r'}/r'$. Si $z_u$ es el corte tras la fila $u$ en las últimas $h$ filas, [08, (2)] en el tramo de altura $h$ y en la parte de altura al menos $h/2$ da
$$
 |z_u-y+(f-u)\theta|\le K w_h.
$$
Se resta de la duración del tramo si la cola desde $u$ es corta. Al reemplazar $y,\theta$ por $y_0,\lambda$ el costo adicional es a lo sumo
$$
 K_0D^2+K h w_{r'}/r'\le (K_0+K)w_h.
$$
Para una marca en la fila $u$ se utilizan los cortes $z_{u-1},z_u$ y se absorbe un $\lambda=O(w_h)$. Es esencial aquí que la ventana de salida de [337] tiene radio $K_0D^2$, aun si $r_v\ll r'$. Así las marcas de todas esas cadenas casi óptimas quedan fuera de $\mathcal T_v$ por la elección de $K_*$. Esto incluye los óptimos completos entre los extremos admitidos. El recorte propio de [337] también los contiene.

Denoto por $U$ la región de ese ensayo final y por $L_W$ el libre que usa sólo marcas de $W$. En la regularidad original vale, simultáneamente entre los extremos permitidos,
$$
 L_{\rm completo}=L_{U\setminus\mathcal D_j}=L_U .
$$
La primera igualdad resulta de conservar un óptimo completo y de la monotonía. Por tanto sobreviven las dos testigos necesarias para $B'$. A la inversa, las cadenas del ensayo reducido todavía sirven en $U$ con el mismo déficit, incluso si aparecen marcas adicionales en las esperas. En esta dirección basta la igualdad de los valores de comparación. No hace falta un teorema de localización para el óptimo en una caja con agujeros. Pagando la excepción en la ley original, [337, (3)] da (4) porque $s_{r'}\asymp s_r$. Además $B'$ es medible en $U\setminus\mathcal D_j\subset\mathcal T_j\setminus\mathcal D_j$, región determinista. Su probabilidad condicionada al exterior de esta última es la de (4).

## 3. Cambio de salida, separación y banda

Antes de cambiar la salida aplico [08, §3] a las restricciones en la banda a distancias entre $r/2$ y $3r/4$ de $f$. Tiene altura $h_0\asymp r$ después de redondear. Por [08, (2)] en el prefijo de pendiente $y/f$, la duración en esa banda es $h_0\lambda+O(Kw_r)$, pues $h_0|y/f-\lambda|\le K w_{h_0}$. El déficit de las dos restricciones es $\le K_1D\le s_{h_0}/\Lambda$. Se dispone de disjunción en marcas y de una malla determinista con $O(\Lambda)$ fronteras, incluidos sus extremos. La separación en alguna $g$ es al menos $a_0 w_r/\Lambda^3$.

Sea $a$ el corte de una de las cadenas en $f-r'$, $U_a$ el peso de su prefijo y $V(a,t)$ el libre de las $r'$ filas restantes hasta $t$. Tanto $y-a$ como $y_0-a$ son $r'\lambda+O(Kw_{r'})>0$, aun al acortar el horizonte. Si $\Delta=y_0-y$, se tiene $|\Delta|\le K_0D^2=o(w_{r'})$ y $w_{r'}\asymp\lambda (r')^{2/3}$. Por [07, (MC3)] en ambas cajas, con $\mu=1+\lambda^{-1/2}$,
$$
 V(a,y_0)-V(a,y)=\mu\Delta+O(KD),\qquad
 C_f(y_0)-C_f(y)=\mu\Delta+O(KD).
$$
Para el extremo móvil $a$ se aplican previamente los módulos con anclas enteras en las dos orientaciones. Por monotonía se encierra el valor entre dos anclas distantes a lo sumo una unidad del corte. Su diferencia es $O(K)$ por el módulo inverso, redondeando también la salida por monotonía y el módulo directo. Esto cubre ambos lados y los dos signos de $\Delta$. El corredor para $C_f$ es el de altura $f\asymp M$.

Como $U_a+V(a,y)\ge C_f(y)-K_1D$, las diferencias anteriores dan $U_a+V(a,y_0)\ge C_f(y_0)-K_4D$. Se dejan intactos los cortes en $g$. Puede perderse disjunción en las últimas $r'$ filas, ya utilizada para $B'$ con el corte original. Para cada $v>j$ retenido se aplica ahora [08, (2)] a la cadena reoptimizada en el ambiente original, con $r_v|y_0/f-\lambda|\le K w_{r_v}$. Repetir la estimación de §2 en las últimas $r_v$ filas excluye todas las marcas de $\mathcal T_v$. Al borrar $\mathcal D_j$ el valor libre sólo puede bajar y las dos cadenas siguen disponibles. El déficit respecto del nuevo libre queda entre cero y $K_4D$.

Con $q=\lfloor r\ell^{-\beta}\rfloor$ se obtiene
$$
 q\ge \tfrac12\ell^{3\eta+2\beta},\qquad
 s_q\asymp s_r\ell^{-\beta/3},\qquad
 D/s_q\le C\ell^{-2\beta/3},\qquad
 w_r/w_q\asymp\ell^{2\beta/3}.
$$
La banda de filas $g+1,\ldots,g+q$ termina a distancia $\ge r/3$ de $f$ para $\ell$ grande. Por duración, el primer corte de la cadena elegida tiene un corredor determinista de radio $K w_r$ y el segundo está a $q\lambda+O(K w_q)$ **del primero**. Por ello hay $\le K w_r/w_q$ pares en total por $g$, pues a cada celda de entrada de ancho $w_q$ le corresponden sólo $K$ de salida. Se pueden cerrar las celdas en el orden de los cortes. La duración $q\lambda$ domina los desfases polilogarítmicos en unidades de $w_q$.

En la banda, las dos cadenas siguen a distancia $\le K w_q$ de sus propias rectas de pendiente $\lambda$ por [08, (2)] en el lado de al menos $q/2$ y por la duración total. Como $K w_q=o(w_r/\Lambda^3)$, se puede tomar $\mathcal S$ de radio $K_5w_q$ que contenga las marcas de la primera y excluya las de la segunda. El mismo ancho se toma suficiente para los óptimos de todos los pares de cortes de las dos celdas en una banda homogénea. Luego se fija $K_2$ para contener $U$ y todas las franjas de la lista dentro de $\mathcal T_j$. Si una $\mathcal T_v$ llega a estas filas, $r_v\ge r/3$, de modo que $w_r\le3^{2/3}w_{r_v}$. Se elige al final $K_*$ para la exclusión de §2, la del prefijo reoptimizado y esta comparación de semianchos. La elección es uniforme en todos los radios admisibles y asegura $\mathcal S\subset\mathcal T_j\setminus\mathcal D_j$ para cada candidato de la lista.

## 4. Ley condicional e integración en orden inverso

Para una tupla fija pongo $F_j=\mathcal T_j\setminus\mathcal D_j$ y denoto por $\mathscr H_W$ la información de los relojes originales fuera de una región determinista $W$. Para un candidato fijo $(g,I_0,J_0)$, en el ambiente que borra $\mathcal D_j$, llamo $P_1$ al máximo por ambas celdas usando sólo marcas de $\mathcal S$ en la banda y $P_2$ al máximo sin marcas de $\mathcal S$. Sea $Q$ el suceso de finitud y $|P_1-P_2|\le K_4D$. Para el candidato dado por las testigos los dos valores pertenecen al mismo intervalo de longitud $K_4D$ debajo del máximo borrado. Por ello basta $E_j=B'\cap\bigcup Q$. No se impone en $E_j$ la regularidad ni la elección de una testigo del ambiente original.

Fijo $\mathscr H_{\mathcal S}$. El valor $P_2$ y $B'$ son datos fijos. Para $P_1$ se tienen los premios
$$
 A(x)=L^{\rm borrado}_{0,g}(0,x),\qquad
 B(z)=L^{\rm borrado}_{g+q,f}(z,y_0)
$$
en las celdas de entrada y salida. Sólo leen filas exteriores a la banda. Son escalonados con piezas finitas en cada realización, subdividiendo por todos los tiempos de las respectivas marcas exteriores y conservando los dos lados. Los cortes en las celdas y la concatenación de ambos tramos con el central se deciden en tiempo físico. El tablero de tiempos de las marcas borradas no es un dato necesario. Por la misma razón $P_2$ y los ensayos de existencia son medibles, incluso si se permiten tiempos arbitrarios en un intervalo sin marcas.

Dada $\mathscr H_{\mathcal S}$, los relojes en $\mathcal S$ tienen la ley original. Se les agregan **nuevos** relojes independientes en el resto de la banda, aun donde se había borrado. La banda completada es homogénea en esta ley condicional. Por el control uniforme de §3 para todos los pares de cortes en las celdas, en ella los libres coinciden con los restringidos a $\mathcal S$ salvo $O_P(\ell^{-P})$. Este fallo se calcula en la banda completada para un par determinista de celdas y es uniforme en los datos exteriores. El nivel $P_2$ queda calculado con el exterior original. Se aplica [343, (1)] con $n=q$, premios $A,B$, nivel $P_2$ si es finito y tolerancia determinista $K_4D$. La versión de esa nota es uniforme en el número y las alturas de los escalones, y se puede tomar la pérdida $\beta/2$ para absorber $K_4$. Por tanto
$$
 \Pr(Q\mid\mathscr H_{\mathcal S})
 \le C_\beta\ell^\beta D/s_q+O_P(\ell^{-P}).
$$
Como $\mathscr H_{F_j}\subset\mathscr H_{\mathcal S}$, la torre y la medibilidad de $B'$ en $\mathscr H_{\mathcal S}$ dan
$$
 \Pr(B'\cap Q\mid\mathscr H_{F_j})
 \le \big(C_\beta\ell^\beta D/s_q+O_P(\ell^{-P})\big)
          \Pr(B'\mid\mathscr H_{F_j}).
$$
El último factor es $\Pr(B')$ por §2. Esto permite que $B'$ y el nivel o los premios estén correlacionados. Se unen las fronteras y los pares sin exigir disjunción entre sus franjas. El término principal tiene cota
$$
 C_\beta K \ell^{(2/3+1+1/3)\beta}(D/s_r)^2
 \le C'_\beta\ell^{3\beta}(D/s_r)^2.
$$
Es la segunda línea de (3). La primera sólo usa excepciones en la ley original. Es importante mantenerlas separadas del costo condicional.

Para $i<j$ retenidos, $\mathcal D_i$ contiene $\mathcal T_j$ y todo $E_i$ es medible en $\mathscr H_{F_j}$. Esto sigue también para los máximos globales que definen el casi empate, porque en ambos se efectuó el borrado. Se aplica la torre desde el índice mayor retirando cada vez un suceso. No se condiciona en las brechas $A_{i_j}$ ni en un resultado de selección. Las excepciones de la primera línea de (3) se suman una sola vez por tupla. En la segunda se puede truncar cada factor principal en uno y sumar los errores aditivos.

## 5. Suma de momentos y paso a [338]

Cada índice retenido aporta $\le C_\beta\ell^{3\beta}(R^{-2}+K_*/l_j)$, con el primer factor $\le C_\beta\ell^{3\beta}R^{-2}$. Los descartados se cubren por $1\le C K_*\ell^{2\beta}/l_j$. Absorbiendo $K_*$ en $\ell^\beta$ se obtiene (5). Para $u$ índices distintos en el momento de orden $p$ hay a lo sumo una constante de $p$ asignaciones de las posiciones. Con $N\ge1$, la suma de los términos principales para ese $u$ se acota por
$$
 C_{\beta,p}\ell^{4u\beta}\frac{N}{R^2}
       \left(\frac{N}{R^2}+C\log(2N)\right)^{u-1}.
$$
La potencia logarítmica proviene de sumar $1/l$ una sola vez por distancia. El caso $u=1$ conserva el precio del primer índice. El caso vacío es inmediato. Como $N$ es polinómico se elige la potencia de las excepciones para absorber $N^p$ y se puede tomar $4p\beta<\epsilon/2$ antes de fijar los polilogaritmos. Esto prueba (1).

Si $N\le C(1+w_H/D^2)$, se tiene $1+N/R^2\le C'(1+w_H/w_m)\le 2C'w_H/w_m$ por $H\ge m$. Markov con orden suficientemente grande y pérdida inicial menor da el enunciado simultáneo tras la unión polinómica. Las constantes y el grado se fijan antes de la elección de una ventana con los relojes.

En [338] sea $\eta'>0$ un margen común permitido y $d\le a\le s_m\ell^{-\eta'/2}$. La malla doble tiene parámetro $D=\sqrt2a$ y satisface el rango de (1) reduciendo el margen a $\eta'/3$. En la regularidad de [338, (2)] cada $\gamma_j=0$ requiere una brecha $\le 4002QD$ dentro de la celda doble por [337, §3]. Aquí $Q$ es el polilogaritmo de [125]. Ampliar el segmento fino un índice por lado y contar cada par fallido y sus dos vecinos cuesta una constante. El número de restos $r_j\ne0$ de [338] queda acotado por $C_\rho\ell^\rho U$, donde $U=w_H/w_m\ge1$.

La cuenta afecta sólo a los productos sin índice simple. Los de índice simple se cancelan antes de imponer la regularidad, por la hipótesis de invariancia de $g$ y la lectura de $\gamma$ en los extremos y en $B_f$ de [338, §4]. Las tres clases de esa prueba evitan leer la primera línea en el interior de la fibra que se modifica. En el resto del momento de orden $2p$ hay a lo sumo $p$ índices distintos. Con pérdida inicial $\rho/2$ se acota la suma de módulos en el acierto del soporte por
$$
 C_{p,\rho}(\ell^{\rho/2}U)^p(Kb/a)^{2p}.
$$
Los fallos se pagan con topes polinómicos después de fijar $p$. Markov y la unión en segmentos y niveles dan el nuevo tope, a pérdida arbitraria,
$$
 (b/a)\sqrt U=b s_H/(a s_m)=T_a\,a/s_m .
$$
Absorbe $K b/a$ con la pérdida disponible. Las cotas de error cuadrático y la identidad de diferencias segundas de [338, §§2 y 5] no cambian. Al pasar de $a$ a $\sqrt2 a$ los términos $T_a a/s_m$ y $T_a^2$ bajan por factores $2^{-1/2}$ y $1/4$. La última malla tiene $a_*^2>s_m^2\ell^{-\eta'}/2$ y [125, (5)] cuesta $T_{a_*}$ a pérdida arbitraria. Como $d/s_m\le\ell^{-\eta'}$,
$$
 T_{a_*}/T_d\le 2\ell^{\eta'}(d/s_m)^2\le 2d/s_m .
$$
Esto prueba (6).

La selección de [152] asigna un segmento por celda y las restricciones de [156, §2] dejan $O_n(1)$ segmentos por celda para orden fijo. Las listas tienen a lo sumo $\ell^\rho$ celdas salvo fallo arbitrario. Se usa (6) simultánea antes de elegir y se suman las pérdidas. Se mantienen las hipótesis adicionales de [338, §1], incluido el margen inferior para $d$ y la invariancia del desplazamiento en cada malla. El ahorro se refiere a sumas simples con signo. La cota de cuadrados sigue siendo la anterior, sin deducir un ahorro por factor en productos de orden mayor.
