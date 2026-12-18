# Revisión independiente de la integración del tomo X

**15 de diciembre de 2026 UTC. Dictamen favorable con precisiones de exposición.** Contrasté la [portada](portada_escala.md), el [manuscrito](manuscrito_escala.md), la [fuente LaTeX](manuscrito_escala.tex), las 44 páginas del [PDF](manuscrito_escala.pdf) y el [integrador](tomos_eje.py) con los capítulos y sus dictámenes. La edición conserva los resultados del reloj a radio finito para toda sucesión determinista, el rango suficiente para las unidades usuales y el carácter condicional del empalme. No encontré una brecha matemática de integración. En §5 indico precisiones para que la portada y la última sección puedan leerse sin la consigna del proyecto.

Los identificadores son prefijos SHA-256. La portada es 37ad66fc1f39b350, el Markdown 2e989cd65ccd40a2, la fuente LaTeX 52e991ad5c8a5384, el PDF ad41683361f26706 y el programa e5a644fef415e1ec. Tomé las pruebas con dictamen favorable como entradas y comprobé sus interfaces, cambios posteriores y alcance en el tomo.

## 1. Versiones y cambios posteriores

| Capítulo y páginas | Fuente integrada | Dictamen individual |
|---|---|---|
| [282](282_transitos_en_unidades_del_eje_y_escala_local.md), 7–10 | 3d1fa026e6cc9e0e | [Versión corregida](revision_282.md) |
| [283](283_duplicacion_uniforme_de_la_variacion_de_velocidad.md), 11–15 | 194247a162f267fe | [Sobre 01d226b9681188ca](revision_283.md) |
| [284](284_curvatura_relativa_por_perfil_en_una_escala_mayor.md), 16–18 | c4a94a736373f5e1 | [Misma versión](revision_284.md) |
| [285](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md), 19–21 | 4357eff51d482a00 | [Misma versión](revision_285.md) y [variante](revision_285_variante.md) |
| [286](286_cotas_simultaneas_de_tramos_con_reloj_variable.md), 22–24 | e6572efdd3fd8256 | [Sobre 40a69f411476ca6d](revision_286.md) |
| [287](287_puentes_simultaneos_entre_ventanas_con_escala_variable.md), 25–27 | a4f395a2b61a147b | [Sobre 31cddc2155536e70](revision_287.md) |
| [288](288_compacidad_del_campo_con_escala_de_radio_finito.md), 28–31 | 3b68188679ed1aad | [Misma versión](revision_288.md) |
| [289](289_leyes_limites_y_equilibrio_en_las_unidades_del_reloj.md), 32–35 | 9b4c417df89128ae | [Misma versión](revision_289.md) |
| [290](290_identificacion_del_paisaje_con_reloj_a_radio_finito.md), 36–38 | 4fbb368284592d60 | [Versión aclarada](revision_290.md) |
| [291](291_tres_cartas_y_tracy_widom_en_un_regimen_superpolinomico.md), 39–41 | 7986eed44eba5379 | [Sobre 2d0c9f11fa74677c](revision_291.md) |
| [292](292_equivalencia_entre_normalizacion_y_curvatura_en_todos_los_radios.md), 42–44 | 42a3b49bbff0fb89 | [Sobre 9932079cf1c8503d](revision_292.md) |

En la p. 8, $F_p$ admite toda lista de soporte finito no vacío. La cota de diámetro se aplica al inicio o reinicio. En la p. 13, [283, (6)] restringe las dos celdas a deterministas. Las pp. 22 y 25 permiten que el umbral de $M$ dependa del orden fijo. En la p. 25 los tiempos se trasladan en común, y lo mismo vale para las dos ventanas de filas. Traslaciones independientes arbitrarias podrían invertir el orden de todas las parejas. Estas precisiones se conservan en los usos de [288]. Verifiqué también que retirar en memoria la aclaración de celdas en [283], la de umbral en [286] y la de tolerancia en [291] restituye en cada caso la huella del dictamen individual.

La p. 37 precisa la vía alternativa de referencia de [290]. La ley de los incrementos a deriva nula se acompaña de la media en cero para las demás derivas. La p. 39 exige $E_K=o(W_K)$ determinista y prefijado. Las pp. 43–44 exigen en el empalme el modo de aproximación de la línea 9 de [76](../../avances/auditoria_kpz/prueba/76_conclusion.md), 831245e42aff7668, con el campo de [74](../../avances/auditoria_kpz/prueba/74_osbd.md), 408431ab65a73087. La interpolación común queda justificada en cada extracción por el error crudo en un compacto ampliado y el módulo del aproximante continuo. Esto cubre las precisiones de los tres últimos dictámenes.

## 2. Reloj, centros y perfiles

El gradiente ordinario es $h_{i-1}-h_i$. Con $M^2=\ell$, $c=M^{-2}$ y $r=r(c)=-c_\ell$, se tiene $b_\ell=v(r)$, $g(\ell)=\ell b_\ell+c_\ell$ y $C_M(p_M)=M^2v'(Mp_M)=1$. En [282]–[290] la duración reducida de la losa es $K$ en las unidades de la portada y de [291]. El tiempo físico total es $T=M^2K$. La definición del reloj de la p. 2 es exacta una vez superada la meseta inicial de [285, §2], de duración acotada uniformemente. Escribiendo $w_h(p)=C_M(p+h)-C_M(p-h)$, se obtiene
$$
 K w_{1/B}(p_M)=4B^2,\qquad
 \frac{B^3}{K}=\frac{w_{1/B}(p_M)}{4/B}
             =\frac{D_{1/B}(p_M)}{2}(1+o(1)).
$$
Para usar el presupuesto de [282, (4)] basta el paso $1/(2B)$ por monotonía de $w_h$, como en [286, §2]. El radio auxiliar $B^2$ pasa a ancho de filas $W_K=2B^2$ y el divisor físico es $S_K=MB$. Las dos últimas líneas de [285, (7)] dan los coeficientes $u$ y $+u^2$. Son compatibles con la parábola negativa del núcleo y la respuesta positiva a la entrada de deriva $2u$ de [289, (2)–(3)].

En [291, (2)] se resta $T(t-s)b_\ell-r(j-i)$ con índices efectivos. La visita a $(i,j]$ tiene por primera columna $i+1$. De ahí la entrada espacial $-x+1/W_K$ y el exceso de centro $c_\ell$ en (3) sobre (8). En (4) el exceso es $c_\ell(K(t-s)-(j-i))$. Para $k$ columnas y $K=k$ el avance es $k-1$ y el centro de (8) es $kg(T/k)-c_\ell$. Estos errores cuestan $O(1/B)$ tras normalizar. En los cortes físicos se reflejan simultáneamente las dos coordenadas espaciales del paisaje usado en visitas y perfiles del tomo I. Los tres campos se comparan en los mismos relojes de cada experimento.

El traslado de [247, (2)](247_sufijos_y_perfiles_sin_restriccion_polinomica.md) cubre todos los perfiles de [59, §1](59_transferencia_osbd.md) en (2) y (4), y las visitas completas de (3), aun sin [291, (7)]. Los intervalos nominales se extienden o acortan en tiempo dentro de la misma caja determinista. Las elecciones con los relojes respetan $E_K$ en (2) y $D_K=o(S_K)$ en las tres cartas. El supremo se controla en probabilidad para los crudos y en cada $L^q$ finito con piso cero antes de centrar, con norma exterior cuando corresponda. En el fallo, la norma $2q$ del total de marcas cuesta $O(T^2)$ y basta el exponente de probabilidad $A>4q$. El acoplamiento conserva la ley de los relojes de cada experimento sin exigir independencia entre experimentos distintos.

La sustitución de $B$ por $K^{1/3}$ en el rango de la p. 3 usa en (2) y (3) la reparametrización espacial por $K^{2/3}/B^2$, manteniendo los centros exactos de los puntos representados. En (4), las escalas libres ya son admisibles. Una aproximación relativa del gran término lineal de centrado, sin mover los puntos, podría exceder $S_K$. Se obtiene el divisor $\sqrt{T}\,k^{-1/6}$. La cota $\log K\le R(M)$ incluye cada potencia fija de $\log\ell$ como cota de $\log K$. Para $k=\lfloor T/\log T\rfloor$ y $k=\lfloor T/\log\log T\rfloor$ se tiene respectivamente $\log k\sim M^2$ y $\log k\sim\exp(M^2)$. La normalización a radio finito cubre ambas familias.

## 3. Compacidad, identificación y condiciones pendientes

[286] controla simultáneamente todos los tramos de un marco determinista. El máximo bilateral de [287] se refiere a premios con piso, dos épocas deterministas y ventanas de separación característica. El acceso simultáneo falla con probabilidad exponencialmente pequeña en tiempo físico. La prolongación en la última fila y el control del conteo centrado en [288, §4] evitan pérdidas en $M$. El ajuste de [288] se entiende a lo largo de sucesiones $M,K\to\infty$, con umbrales que pueden depender del compacto. La identificación de [289]–[290] requiere además $p\to-1$, satisfecho por $p_M$. En [289, (4)] se usa una sola familia para la lista de destinos, con independencia conjunta de grupos separados y costo por destino.

Comprobé las huellas citadas de las pruebas 18–22, 60, 70–76 de densidad fija y las lecturas de franja, losa corta, duplicación, compacidad, losa, aplicación y referencia. También coinciden [DFF, cap. 102](../../avances/objetivo_2/manuscrito_forma.md#capitulo-102), 1c082de9ff1a19bb, y su [dictamen de edición](../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md), ccadfc8c44ba228a. Cotejé el [dictamen general de densidad fija](../../avances/auditoria_kpz/DICTAMEN.md) en los cortes 0e1f044b0d860682 y f68875ea24ed92f6, posteriores al 6a3f4c124fae1a2c de la p. 36. Mantienen verificadas la implicación L01–L16 y la referencia R01–R07, y distinguen la aplicación condicional A01–A08. El testigo de [290, §3] sólo emplea [209, (1)–(2)](209_campo_en_tiempos_fisicos.md) en grado uno. La inversión (2) conserva el nivel absoluto en la ley de referencia. No vi uso circular del paisaje interior de OSBD.

La condición cuarta de [292, §1] equivale al resultado en las unidades usuales para toda sucesión. La razón de dilatación de la variable puntual es $B_{p_M}(k)/k^{1/3}$. La implicación inversa del reloj hacia la curvatura permite fijar cada radio pequeño tomando $K=4h^{-2}/w_h(p_M)$. Así se preserva la distinción entre los rangos suficientes $\log(1/h)\le R(M)$ y $\log K\le R(M)$. La condición sexta excluye además una parte singular por continuidad absoluta local de $v'$.

[285, (9)] queda abierta y es suficiente. En [285, §3] se supone adicionalmente la existencia de $\chi$ para enunciar las escalas. En [292, §2] se justifica esa existencia bajo (9) por la [variante del §6](revision_285.md), cdb98b50d53b849c, con [segunda lectura](revision_285_variante.md), 1f94c9d9566647a4. Se comparan amplitudes en un prefijo común para $N\le N'\le2N$ a $M,p$ fijos. La suma diádica converge y [279, (1)](279_viaje_uniforme_y_perfil_browniano_sin_grado.md) permite pasar a segundos momentos. En $p_M$ la unidad de [279] es $M$ y resulta $\chi(r(c))\sim M^2$. Con $v''(r(c))\sim2M^{-3}$ se confirman $G''(c)\sim-M^3/2$, $\sigma(c)\sim M^{1/3}$ y $\tau(c)\sim2M^{-4/3}$.

Para el empalme de semilla de [292, (6)] se supone la conclusión en unidades usuales del eje y, en el interior, curvatura clásica positiva continua, existencia y continuidad positiva de $\chi$ y el límite del campo de semilla con la aproximación indicada. Ahí se usa $K=k-1$, $c=(k-1)/T$ y $Tv(r(c))-r(c)(k-1)=TG(c)$. El resultado para $\limsup(k-1)/T<1$ conserva estas hipótesis. No se extiende la uniformidad en perfiles al interior.

## 4. Control del integrador y del PDF

Ejecuté `python3 -B avances/tomos_eje.py escala --verificar --pdf` en modo de lectura y comparé por separado cada cuerpo con el original. Quitadas fechas, anclas y jerarquía de títulos, los cuerpos de [285], [287] y [288] coinciden literalmente. Las intervenciones restantes acortan rutas, adaptan referencias a [DFK], [DFF] y [Var], uniforman listas o cambian espacios en la tabla de [290]. La reformulación de [282, (4)] conserva la posibilidad de cualquier óptimo, incluidos los empates. Su etiqueta en la p. 7 y la de [286, (2)] en la p. 22 cubren las alineaciones completas. El cambio de espacio antes de $L$ en [284, §2] preserva la fórmula. La p. 42 mantiene numeradas y en orden las seis condiciones de [292].

La portada aparece íntegra antes del índice. Las cuatro partes contienen once capítulos y 44 secciones. Coinciden entre Markdown y LaTeX las 136 fórmulas separadas y las 1376 en línea. Las 61 etiquetas aparecen en el PDF en orden. Cotejé las 221 remisiones numéricas en prosa, de ellas 173 internas y 48 a los tomos I, V, VIII y IX. Las llamadas calificadas remiten a secciones y etiquetas presentes en las versiones integradas.

El PDF coincide con la copia de compilación. Comprobé los 25 marcadores, los destinos de las 427 anotaciones internas y las nueve anotaciones externas correspondientes a seis URL distintas con sus páginas. Cotejé el índice, los pies, la prosa extraída por bloques y las páginas renderizadas en memoria. No observé pérdida de contenido, superposición de ecuaciones ni recortes en los cambios de página.

## 5. Precisiones para lectura autónoma

* **Pp. 1 y 3.** Las duraciones comparables se cotejan con el mismo par $(M,p_M)$. Para $d$ en un compacto de $(0,\infty)$ las razones de divisores y anchos son $d^{1/3}+o(1)$ y $d^{2/3}+o(1)$. Conviene decir «para dos duraciones comparables a la misma pendiente». A igual tiempo físico $T=N^6$, las elecciones $M=N$ y $M=N^2$ ya dan divisores de órdenes $N^{7/3}$ y $N^{8/3}$.
* **Pp. 1–2.** Puede expresarse el alcance completo con «Para toda sucesión determinista, los tres campos se acoplan en los mismos relojes de cada experimento, uniformemente en probabilidad sobre compactos, con los perfiles de [291] y las unidades de radio finito. Con piso cero antes de centrar vale también la convergencia en cada norma finita». Esto aclara que los perfiles se admiten fuera del rango de normalización usual.
* **P. 3.** En el paso de [284] diría «una pendiente por comparación, con cotas uniformes en la caja de precios y una amplitud browniana común». Se usan entradas de precios $p+Hz$ distintos con $|z|\le1/4$. Sus leyes se comparan por separado con la amplitud $\gamma=C_M(p)^{-1/2}$.
* **Pp. 4 y 43.** El rótulo «objetivo B» queda sin definición explícita en el tomo. Basta añadir «Llamamos objetivo B a la condición 2 de [292, §1]» o sustituir sus dos apariciones por «la condición 2 de §1». Esa condición exige las unidades usuales para toda sucesión.
* Para facilitar la localización de [Var] se puede añadir `revision_285_variante.md` en la ficha de la p. 5. La tabla de la p. 36 conserva las huellas, aunque los espacios de los nombres impresos corresponden a guiones bajos. Al adoptar «los capítulos» en [282]–[283] conviene concordar «consultados» y «cotejados» en las pp. 7 y 11.

Estas sugerencias afectan la exposición. Los enunciados y demostraciones del cuerpo proporcionan los cuantificadores y reservas anteriores.
