# Revisión independiente de [354] · Continuación del empalme y variación total

**15 de diciembre de 2026 UTC. Dictamen favorable.** Revisé [354](354_prolongar_el_empalme_y_comparar_areas_a_tasa_de_potencia.md), SHA-256 726899f860164c9b8672974669b49d55c462f094f0a83cfcfd51ff861f4e0764, con [352, §4] y [353, §3] como lemas de revisión separada. No encontré una brecha en (1)–(4) ni en el paso a los límites de las masas y de las leyes del par. La estimación inicial de variación total es **en media** para datos independientes. El precio físico es el mismo en ambos experimentos. Las constantes admiten $M,n$ suficientemente grandes sin otra relación y $n'$ determinista entre $n$ y $2n$.

## 1. Datos, unidades y frecuencias

Los índices $j_1,\ldots,j_0$ pertenecen a las dos bandas de [318, §1], pues $N\le\log_2 n'\le N+1$. Para una madre de índice $j$ y una profundidad $l$ utilizada en la nota, $q_l S=2^{j-l}\ge n^{1/4}$. Por [285, (5)–(6)] y [307, (1)], $B_S\gtrsim S^\theta$, $R=B_S^2$, $R_{q_l S}/R\lesssim q_l^{2\theta}$ y el cociente inverso es $\lesssim q_l^{-2\Theta}$. El margen transversal incluso al nivel menor es de orden al menos $n^{\theta/2}$. Contiene $O(\log n)$ filas alrededor del punto. Los recintos son anidados por [318, (1)], con $W$ fijo de [320, §4], mayor que cuatro. Las traslaciones de las madres conservan las filas enteras y las subdivisiones, aun si dos anchos diádicos sucesivos coinciden. El factor de tiempo físico es $M^2dt$ en ambos experimentos.

En una celda fija $C$, la ley marcada del dato exterior tiene densidad $m_C/\mathfrak m_n$ respecto de la ordinaria. Dado ese dato, el relleno y el punto tienen densidad $I/m_C$ respecto de Poisson interior, conteo y tiempo físico. Se restringe el punto a la parte de $C$ anterior al presente. Al dividir el **dominio de los puntos** en descendientes de una profundidad dada e integrar en el recinto de cada una, se obtiene [322, (2)] aunque los recintos de distintas celdas se solapen. Una descendiente con su exterior determina por restricción todos los datos anteriores.

Por [352, (6)] el exceso de $w_C$ en alguna escala cuesta $Ce^{-c(\log n)^2}$ y $m_C\le C_d w_C$ con las mismas unidades físicas. [353, §3] da la frecuencia con probabilidad de fallo de potencia para los requisitos exteriores de [321], con los índices comunes y $W$ fijo. Se ajusta la tolerancia antes de escoger parámetros para cubrir $N+1$ con el presupuesto $2\eta N$. Es un control de cada lista completa en su ley marginal. El tiempo físico de una celda puede crecer más que cualquier potencia de $n$. La prueba usa la cota conjunta de [352], sin multiplicar una excepción por ese volumen.

## 2. El costo condicional en (2)

Fijo una madre geométrica $C$, $l$ y $q=2^{-l}$. En las unidades de esa madre, [313, (1)–(2)] se aplica en una losa determinista de longitud $S$ que contiene $L_D$, con referencia transversal materna. En todo subintervalo $\delta\le5q$ y en el control aleatorio $\le q^{-\theta/4}$ se obtiene a posiciones acotadas
$$
 C q^{1/4-\theta/4}\le C q^{\theta/2},
 \qquad k\delta^{-\theta}\ge k5^{-\theta} q^{-\theta}.
$$
Aquí $\theta=8/25$. Se fija $k_2\le k5^{-\theta}$ al elegir los parámetros de [319]. Sumando ambos signos para el camino de enlace desde la salida prescrita queda oscilación $\le Cq^{3\theta/2}$. Así se pueden pedir los tres refuerzos con factor $1/10$ y contención en radio dos para salidas de radio $3/2$. Para obtener costo $C_hq^h$ basta un orden fijo de momento $\ge4h/\theta$.

Lo que se reúne en $A_l$ es el fallo de las pruebas reforzadas en los radios indicados. La variable de control de [313] puede usar más relojes, pero la prueba misma sólo lee $U_C$. En un recinto finito hay una lista finita de marcas y de filas posibles. Al fijar los órdenes y lados respecto de los extremos temporales, los cobros se enumeran, y el premio, el radio y la oscilación se prueban mediante desigualdades afines en esos extremos. Las combinaciones booleanas y la eliminación de variables reales admiten desigualdades estrictas y débiles, incluso en las paredes. Así $A_l$ es medible e independiente de $\mathcal O_C$ en la ley ordinaria. La unión sobre las descendientes de esta madre cuesta $C_h q^{h-1-2\Theta}$ por [318, (1)].

En la masa interior sin normalizar, la cola $m_i+k_i>l$ cuesta $\le C e^{-dl/2}w_C$ a exterior fijo, usando $I\le m_i^2$ en el soporte de [352, (1)]. En la parte restante, la transformación de [306, §2] se mantiene dentro de $U_C$ y de $L_{D_l}$, por los márgenes anteriores y la duración física uno. El punto sigue en su celda determinista. Verifiqué las dos implicaciones para **todos** los subintervalos.

* Los cobros consecutivos de una trayectoria se hacen en filas iguales o vecinas. [254, §4] conserva su orden. Se pueden realizar los avances en los tiempos adelantados con extremo final fijo y comienzo extendido hacia atrás a lo sumo una unidad física, limitado por el borde de la losa. Todos los cobros trasladados caben, y los adicionales por permanencia son favorables. Las puntas y las dos caras de cada salto varían en transversal a lo sumo $1/(M^2 R)$. El avance espacial no cambia. Por [282, (1)] los errores en el techo suman a lo sumo $j_p/(MB)+2k_2 q^{-\theta}/(M^2R)=O(q^\theta)$, pues $B\gtrsim q^{-\theta}$ y $j_p$ está acotado. Hay margen frente a $q^{\theta/3}$.
* Para el enlace se retrocede desde la salida por el complemento posterior, la intersección con la unidad modificada por permanencia y el complemento anterior. Las fronteras de la modificación quedan del lado omitido. En la partida no hay marcas en ellas para casi todo punto integrado. Se admiten los complementos vacíos. La segunda salida tiene radio $\le1+q^\theta/10+1/(M^2R)<3/2$. La pérdida es $\le q^{\theta/3}/5+j_p/(MB)$ y la oscilación $\le q^\theta/5+1/(M^2R)$. El coste espacial de la vertical es cero en el premio y su oscilación es $O(q^{2\theta})$.

El fallo original implica entonces $A_l$ en la llegada. Para cualquier $E\in\mathcal O_C$, la llegada conserva además $E$. En la parte truncada de [306, §2], la densidad de la contracción es $\le\mathrm e$, la primera inserción paga $l+1$, $I\le lX_0$ y la segunda cruza niveles de una misma lista de a lo sumo $2l+1$. Se conserva hasta Mecke la unicidad de la primera marca a borrar por cada segunda. El costo queda $\le C l^3\Pr(E)\Pr(A_l)$ sin añadir la cola incondicional de [306, (3)]. La intensidad física es la de $m_C$. Por arbitrariedad de $E$, para casi todo exterior con masa positiva,
$$
 m_C\,\nu_n(\mathcal H_l(D_l)^c\mid G_j)
 \le C_h l^3 2^{-l(h-1-2\Theta)}+C e^{-dl/2}w_C .
$$
Con $h>1+2\Theta$, $w_C\le2C_*$ y $m_C\ge b_0$ resulta (2), con constantes independientes de $K$ grande. La cota no es puntual dado además el exterior de la hija.

## 3. Dos franjas, un solo reemplazo y proyección

En el inicio se aplica [323, §2]. Se puede arrastrar la muestra de éxito ordinario como testigo auxiliar en la submedida antes de proyectar. La dominación requerida es para el **dato** de cada hija. La separación se indexa por la fila inferior y la marca real en la fila siguiente está dentro del recinto. Al borrarla se conserva ese dato. Mecke condicional [306, (6)] da la dominación por $2m_C\Pi_C$ en cada marginal y, con test uno antes de normalizar, $m_C\ge p_*/2$. Dividir por $2\max_i m_{C^{(i)}}$ da una masa al menos $p_*/(2t_*)$. El éxito ordinario de [321] se pide antes de examinar la regularidad de la futura descendiente.

Por el margen de la separación inicial, [319, §1] coloca $U_{D_K}$ en radio $1/2$ y su losa dentro de la media. Los relojes compartidos en radio $W$ cubren entonces el soporte de las pruebas en $L_{D_K}$ incluso donde lean fuera de $U_{D_K}$. Cada paso común expone enteras las dos porciones temporales de $L_{D_t}\setminus L_{D_{t+1}}$. En las filas del test que ya estaban fuera de $U_{D_t}$ se conservan los relojes, y las restantes se leen en la proyección al nuevo exterior. Las fronteras temporales deterministas de las celdas numerables no llevan marcas casi seguramente. La prueba de cada porción depende sólo de esos relojes y cubre los subintervalos que la cortan parcialmente.

Al completar con un relleno común bueno a profundidad $l$, los premios se suman y las oscilaciones parciales sumadas dominan la total. Los descuentos son $\ge k_2 q_K^{-\theta}$. Hay a lo sumo dos porciones por profundidad, incluida la losa central. Las dos series en §3, divididas por sus tolerancias, quedan acotadas respectivamente por
$$
 \frac{2q_K^{\theta/12}}{1-2^{-\theta/3}},
 \qquad \frac{2q_K^{\theta/2}}{1-2^{-\theta}} .
$$
Al ir hacia atrás desde radio $1/2$, toda salida siguiente está en radio uno y cada enlace queda en radio dos. Se obtienen así [319, (1)–(2)] para la **primera hija**. Frente al testigo original todo el cambio constituye un solo reemplazo común de su recinto. [321, (1)] identifica las dos etiquetas en todos los puntos de prueba de $D_l$ salvo épocas nulas. Sólo $D_K$ debía contener la separación inicial.

La celda de integración está íntegramente en el pasado de los dos problemas. En la misma medida de relleno ordinario por conteo y $M^2dt$, las dos densidades $I\mathbf1_{\mathcal H_l}$ coinciden. Su masa común es
$$
 A=m'_1(1-r_1(l))=m'_2(1-r_2(l)).
$$
Dividir por $\max_i m'_i$ da masa $1-\max_i r_i(l)$ aun si $A=0$. Cada marginal está dominada por el relleno con punto verdadero de esa versión. Proyectar el par desde el mismo relleno y el mismo punto mantiene la dominación y conserva las franjas. El producto de los dos restos de masa $s>0$ dividido por $s$ completa las transiciones. En $j_1$ basta proyectar sobre las etiquetas. Por la submedida común la variación total cuesta a lo sumo $\max_i r_i(l)$, suficiente para (3).

## 4. Martingala y potencia final

En la historia conjunta anterior al siguiente sorteo se conoce la longitud del paso, uno o $K$. Al integrar el indicador de ese paso cada marginal tiene su núcleo verdadero. Para un test acotado $\varphi$ del dato final en $j_1$, el proceso observado en los pasos con valores $\mathbb E_{\nu^{(i)}}[\varphi(G_{j_1})\mid G_h]$ en el índice visitado $h$ es por eso una martingala. Para cada nulo marginal del índice de llegada la probabilidad de transición es cero desde casi todo dato de partida. La inducción en pasos y la unión en los índices y longitudes posibles dan continuidad absoluta marginal al visitar un nivel, también al restringir después a un éxito. No hace falta continuidad absoluta de la pareja respecto del producto. La dominación de inicio se toma simultánea sobre los tests mediante un álgebra generadora numerable, como en [323].

Hay a lo sumo $j_0-j_1+1$ pasos antes de congelar. Desde la historia previa al inicio de un intento en $j$, la marginal completada en $j_1$ tiene su ley original dada la madre actual. Su restricción recupera los niveles saltados. Para cada $l$ se puede calcular $r_i(l)$ aun en las listas donde ya no sigue el intento. Por tanto al pagar la ruptura se acota el máximo por la suma y se retira la condición de llegada en pareja. Con $\mathcal F$ la historia **antes del indicador inicial** resulta
$$
 \mathbb E\!\left[\sum_i r_i(l)\mid\mathcal F\right]
   =\sum_i \nu^{(i)}(\mathcal H_l(D_l)^c\mid G_j^{(i)})
   \le C e^{-d_1 l}.
$$
Se usa (2) con $b_0=p_*/2$. La misma cuenta incluye el costo de (3) multiplicado por el indicador de éxito definitivo.

El fallo inicial consume $K$ y una ruptura desde $l$ consume $l+1$. La serie de §4 vale
$$
 C e^\alpha\,\frac{\exp[-(d_1-\alpha)K]}{1-\exp[-(d_1-\alpha)]}
$$
para $0\le\alpha<d_1$. Las constantes y $p>0$ se han fijado antes de $K$. Cabe imponer todas las exigencias geométricas y que a $\alpha=0$ la serie cueste $\le p/4$. Después se elige $0<\alpha<d_1/2$ para que, sumado $(1-p)e^{\alpha K}$, el precio sea $\le1-p/2$. Sólo al final se requiere $j_b-K\ge j_1$ y se elevan los umbrales de $n,M$.

El producto se itera en decisiones de **intentos completos**, con factor cero al tener éxito y uno si no se inicia o se terminó. Su esperanza es a lo sumo uno por la torre, sin condicionar en las frecuencias. En ausencia de éxito y con las dos frecuencias, la suma de longitudes fallidas es al menos $(1/15-4\eta)N-O(1)$, también si un intento sobrepasa $j_b$. El margen es positivo. Para los éxitos $j_b-j_1\ge N/12-O(1)$ y la serie desde $j_b$ cuesta $O(e^{-d_1N/12})$. Ambos términos dan potencias inversas, junto con la probabilidad de fallo de las frecuencias.

La martingala aplicada a cada átomo de la etiqueta condicional en $j_1$ devuelve el núcleo en $j_0$ dado el par de datos iniciales. La integralidad da etiquetas en un espacio numerable y Jensen se aplica antes de sumar la semisuma de diferencias absolutas. Para el test común $B_{0n}/(2I)$, la diferencia de medias es $j_p|\mathfrak m_n-\mathfrak m_{n'}|/(2\mathfrak m_n\mathfrak m_{n'})$. Sirven $j_p\ge1$ y [306, (1)]. Con $n'=n$ la independencia inicial da (4). La serie de comparaciones por factores de dos y un último factor entre uno y dos es sumable desde $n$, uniformemente para toda distancia final mayor, lo que justifica la tasa a los dos límites a precio fijo.

## 5. Versiones cotejadas

Prefijos SHA-256 de los textos consultados. Las dos fuentes de la línea interior aportan el argumento de prolongación. Las constantes para el eje proceden de las estimaciones locales indicadas arriba.

**Unidades, contacto y geometría**

* [254, §§1 y 4](254_exceso_de_contacto_con_gradiente_y_cono_acotados.md) 5e8145f894c93269.
* [275, (2)](275_contacto_exponencial_uniforme_a_todas_las_edades.md) 8cf7e13da53c7a22.
* [282, (1)](282_transitos_en_unidades_del_eje_y_escala_local.md) 3d1fa026e6cc9e0e.
* [285, (5)–(6)](285_escala_movible_y_curvatura_hasta_radios_superpolinomicos.md) 4357eff51d482a00.
* [306, §§1–2 y 4](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md) 0694ac8c487c7e4c.
* [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md) 06e004084e229077.
* [313, §§1 y 3](313_conexiones_desde_cualquiera_de_las_puntas.md) 30c2058adeddd99b.

**Celdas y acoplamientos**

* [318, §§1–2](318_las_celdas_y_sus_datos_exteriores.md) 32f6ab8406b10f66.
* [319, §§1–2](319_sustitucion_en_una_celda_y_dos_inserciones.md) 651f97611050334e.
* [320, §4](320_dos_exteriores_y_una_muestra_de_referencia.md) fbbac1273ed2462d.
* [321, §§1–2 y 4](321_las_dos_hileras_y_la_identidad_de_contactos.md) 790229f56c92dbda.
* [322, §§1 y 3–4](322_masa_de_una_celda_y_fallo_de_la_hija_marcada.md) 3e976362cd99989f.
* [323, §§1–3](323_acoplar_las_transiciones_y_parar_en_el_primer_exito.md) 55afe5052117095f.
* [352, §§1 y 4](352_masa_local_de_contacto_uniforme_sin_restriccion_de_volumen.md) c66d0a17f425c5db.
* [353, §3](353_tres_filas_para_transferir_la_frecuencia_de_los_exteriores.md) 7d1b081c41fe09dd.

**Fuentes de densidad fija leídas el 15 de diciembre**

* [alternativas/continuar, §§3–5](../../avances/auditoria_kpz/alternativas/continuar.md) 607b10837aba39d6.
* [lecturas/continuar, §§1–5](../../avances/auditoria_kpz/lecturas/continuar.md) 91194eb30717138f.
