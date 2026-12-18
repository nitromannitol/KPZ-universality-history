# Revisión independiente de [379] · Retirada con cargo directo y doble malla

**15 de diciembre de 2026 UTC. Dictamen favorable para la versión precisada.** Revisé [379, §§1–4](379_retirada_con_cargo_directo_y_doble_malla.md), SHA-256 f5f547d59f98df06e020af7fefcff60a9d585a845acc85013abe4a4a0d25a8ad. Considero justificadas (1) y (2). Se pueden reunir el precio de los restos de [373], el de la suma simple de [368] y el de la duración de [349]. Para ello hay que distinguir las dos reglas recortadas del argumento y reservar los desplazamientos originales para las identidades de medias. La prueba lo hace.

Cotejé los añadidos de §§1 y 4, incluida la línea propia del delimitador de la suma. Al revertir en memoria sólo el delimitador recuperé ce5877c924d70e5b. Al revertir ambas precisiones recuperé la versión inicial f58f5d34d41c999d. En adelante las abreviaturas son prefijos SHA-256.

## 1. Uniformidad, cargos y prueba de (2)

El objeto es el módulo de una esperanza en la ley ordinaria de la raíz determinista. Se fijan el compacto de $\lambda/\ell$, los márgenes, $C_0,C,\xi,\eta$ y el orden $n$. Los pasos se eligen antes de mirar los relojes. La cota uniforme en los datos del enunciado no estima una esperanza de un máximo sobre los datos ni permite hacer crecer $n$.

Con $\zeta=1/4$, $H\le\ell^{17/10}<\ell^{2-\zeta}$, $m\le\ell^{6/5}$ y $M=\lceil\ell^{120}\rceil$ se admiten las dos orientaciones de [152, §1] y [336, §1]. Los extremos lejanos distan $O(H)$ de $f$ y las fronteras $f-m,f,f+m$ tienen márgenes macroscópicos. Se tiene $m^3/H\ge\ell^{1/10}$, $B=O(\ell^{7/10})=o(s_M)$ y $b_0\le b\le B$. De la separación común con $d,e$ se deduce $b/s_m\le\ell^{-2\eta}$. Si algún margen aparece multiplicado por una constante o un polilogaritmo se reduce el exponente fijo. No todas las combinaciones de las cotas sobre $H,m$ admiten pasos. En particular en $H=\ell^{17/10},m=\ell^{3/5}$ se tendría $B\gtrsim s_m$. Se aplica (1) sólo con los pasos admisibles.

El centro $v_2$ de [114, §1] satisface $v_2=O(\ell^{-1})$ y $|v_2'|=O(\ell^{-2})$ en el compacto ampliado. Por [138, §1] se satisfacen [126, (2)] y la cota de la frontera adicional en cada sentido. Al retirar $R\le\ell$ se puede usar $a^+=a^-$, puesto que el desplazamiento del cargo es acotado. En ambos regímenes $a^+-a^-=R v_2(\lambda)+O(1)$. Se elige $C$ para que los tres cargos queden en $[0,B-b]$. Las pérdidas en [138] se piden menores que $\xi$ para absorber las constantes.

Sea $D^\pm(z)=C_f(z)-C^\pm(z)$ y sea $P=A^+\setminus A^-$. Todo $z$ del corredor ampliado da pendiente relativa a distancia $O(KM^{-1/3})$ de la nominal, por $f\asymp M$. En la cota simultánea [138, (1)] del prefijo el costo máximo es $O(\ell^{7/10}+\ell^\alpha(1+\ell^{7/20}))=O(\ell^{7/10})$ para $\alpha<\xi/2$. Para aplicar [08, (2)] a $P$ basta
$$
 R^{-1/3}\sqrt{\Lambda+O(\ell^{7/10}/s_R)}
 \le C\sqrt\Lambda\,\ell^{-6/25}+C\ell^{-13/50}=o(1).
$$
En efecto $\ell^{7/10}/(\sqrt\ell R)\le\ell^{-13/25}$. En los dos óptimos el tramo de $R$ filas tiene ya pendiente comparable. Se usa [138, (1)] a esa pendiente y con los lados efectivos de los dos cortes. El módulo del centro al pasar a $\lambda$ se controla mediante
$$
 q_R M^{-1/3}\le q_R R^{-1/3}
  =\sqrt{q_R}\,R^{1/6}\ell^{-1/2}\le\sqrt{q_R},
 \qquad
 q_R\sqrt{\ell^{7/10}/(\sqrt\ell R)}
     =\sqrt{q_R}\,\ell^{-2/5}.
$$
Si $d^\pm$ es el costo local de todas las visitas en $P$ entre los cortes correspondientes, por sustitución se obtiene
$$
 d^+\le D^+(z)-D^-(z)\le d^-.
$$
A la izquierda se libera $P$ en el óptimo con más requisitos. A la derecha se impone en el otro. La optimalidad local sigue al fijar los cortes, pues todas las demás exigencias se mantienen. Ambos costos son $R v_2(\lambda)+O_\alpha(K\ell^\alpha(1+\sqrt{q_R}))$. La proyección a $[-b,b]$ es contractiva, así que se llega a (2) para todos los cortes del corredor. Esto usa la regularidad simultánea en una ventana de grado fijo que contiene $M\lambda$. No hace falta que los cortes se hayan fijado antes de los relojes ni reoptimizar en el volumen mayor de [373, §2].

## 2. Fibras, selección y productos de pesos

El uso de [373] se hace por su prueba de §§4–5. Su enunciado para $R\ge\ell$ y pagos propagados, tomado por sí solo, no cubre [379]. Aquí $g^\pm$ son las proyecciones directas de [126]. Con $k=f-m$ ambos conjuntos de exigencias izquierdas terminan a más tardar en $k$. Por $a^\pm+b\le B$ cada proyección depende del déficit truncado a $B$ incluso ante inviabilidad. En el tubo bueno de [125] la brecha supera $3\cdot1000Qd>B+2$. [124, (3) y (6)] conserva ambas funciones en todos los tiempos de cada fibra buena y da constancia en los intervalos de brecha mayor que $B$. Esto subsiste en los pasos mayores de la duplicación de [338], con los mismos datos y el corredor ampliado. Los ceros auxiliares en los dos extremos de la malla no sustituyen la regla interior en esa duplicación.

Para momentos se usa $g^\sharp=g^-+[g^+-g^-]_{b_0}$. Queda entre ambos valores y a distancia $\le b_0$ de $g^-$ en toda realización. En [125, (3)] el reparto al activar el nodo se lee con índice $a-g_i$ y, al reindexar la esperanza, el peso tiene $p_{a+g_i}/p_a$. Si uno de los pesos está en su soporte entonces $|a-n_i/2|\le3Qd$. Todos los cocientes consecutivos intermedios son $1+O(Q/d)$ y el cociente acumulado está acotado por $\exp(C Q b/d)=O(1)$. La diferencia de índices entre $g^\sharp$ y $g^-$ cuesta a lo sumo $b_0$ pasos de esa cuenta. Con la pendiente de $\psi$ resulta el tope $K b_0/d$.

Un índice simple en una paridad permite fijar los demás pesos dentro de su tubo, incluso a distancia dos. La media condicional del peso diferencia es de potencia arbitrariamente pequeña por [125, (4)] con lectura constante. En el momento de orden $2p$ los demás productos tienen a lo sumo $p$ índices distintos. Se obtiene $K_p |I|^p(b_0/d)^{2p}$ para cada conjunto determinista, igual que en [373, (5)]. Sólo después se usa (2) de [379] en la ley original para recuperar los pesos efectivos en los topes simultáneos. El cálculo condicional no supone (2).

Al retirar $p_0=\max J-f+m\asymp H$ filas para la selección se conserva la pendiente en la raíz reducida. En [152, §2] basta reemplazar la duración retirada por $p_0\lambda+O(Kw_H)$ y cancelar la primera variación del libre de esa franja con la del perfil exterior por [07, (MC3)]. El umbral de selección sigue siendo $K s_H$. Por [119, (3)] a ancho $w_H\ell^\omega\le w_{M-p_0}$, con $\omega>0$ suficientemente pequeño, la cantidad de celdas seleccionadas es $\le\ell^\rho$ para todo $\rho>0$ salvo fallo arbitrario. A ancho $d^2$ en la raíz original, $20b/d$ decrece como potencia y se controlan igual los índices que contienen cortes relevantes.

Para una tupla de orden $j$ las $j+1$ particiones y la inclusión y exclusión de [156, §2] permiten fijar una sola partición por sumando. Los filtros de admisibilidad son deterministas, y los puntos de división usados para todos los selectores quedan fuera de cada intervalo admisible. Esto da la constancia conjunta en la fibra adecuada. Primero se controlan los segmentos con los filtros deterministas y luego se suman las celdas seleccionadas. Para los pesos interpolados $W^-+u(W^+-W^-)/\theta$ la división es inocua por $b_0/\theta=b$. Se obtienen los topes $T_d$ para la suma simple y $T_d^2$ para la suma de cuadrados a pérdidas arbitrarias. La inducción sin vecinos de [156, §2] y la interpolación en $j+1$ parámetros deterministas permiten comparar $u=0,\theta$ a costo $C_{\alpha,n}\ell^\alpha\theta T_d^j$. Son las dos cotas de [373, (6)], también si $\theta=1$. No se interpolan los cambios de medida.

## 3. Signo y errores de la resta

Escribo $e_J$ para el cargo derecho, distinto del paso $e$. En regularidad, de [126, (4)] se tiene
$$
 2\Phi(C_f-g^\pm)=L_{A^\pm}-L_{A^\pm\cup J}-e_J,
 \qquad 2\Phi(C_f)=D_J-e_J .
$$
El cargo izquierdo de cada problema se cancela entre sus dos supremos. Así
$$
 \delta(A^+,J)-\delta(A^-,J)
 =\delta(P,J\mid A^-)
 =2\{\Phi(C_f-g^-)-\Phi(C_f-g^+)\}.
$$
La primera igualdad vale también al anular conjuntamente en inviabilidad. La segunda se aplica en el acierto. Todos los máximos truncados se realizan en cortes relevantes, pues las perturbaciones valen a lo sumo $b$ por cara. En esos cortes (2) y la constante de Lipschitz uno de $\Phi$ dan el tope $b_0$ entre las dos lecturas.

En [125, §2], por intervalo, para las cuentas reducidas se toman segmentos iniciales de una misma permutación uniforme de los puntos antiguos y para los aumentos, de otra lista independiente de tiempos uniformes. Las cuentas efectivas son no negativas por la regularidad de las cuentas originales y $b\ll d$. La inclusión de las listas hace monótona su diferencia acumulada entre los valores de los nodos, aun con adición en un signo y borrado en el otro. El argumento vale para el mismo segmento inicial de nodos en los dos signos y para el cambio final. Da [373, (7)]. En un mismo signo se puede mantener la igualdad fuera del intervalo del nodo activado.

La detección $\mathcal E$ usa el mismo sufijo para los dos problemas. Al recuperar en $f+m$ el costo derecho menos $b$ se conserva la disjunción a déficit $\le6b$. La probabilidad de $\mathcal E$ se acota por $K b/s_m$. La coincidencia con $\mathcal Z$ requiere además un nodo malo con corte relevante. El test de existencia de ese corte conserva sólo el prefijo y la frontera en [119, (2)]. Por duplicación y salida común en [130, §6] su probabilidad cuesta $K(d/s_m)^4$. Así se obtiene el producto de ambos precios, sin suponer independencia. El cotejo final se equivoca sólo en esta intersección y al restar los errores su amplitud es $\le2b_0$.

En la notación de [373, §5] llamo $U_j^\pm$ a $R_j^\pm$ con el factor $1-\beta_k$ y $N_j^\pm$ al término de vecino con $S_j^\pm(k+3:) W_{k+1}^\pm\Delta_k^\pm$. Antes de seleccionar, [156, (3) y (6)] da, salvo error arbitrario,
$$
 R_j^\pm=U_j^\pm+\mathbb E[S_{j+1}^\pm\Phi(C_f)]
                     -R_{j+1}^\pm-N_j^\pm\qquad(0\le j<n).
$$
Ambos signos menos provienen de $\Psi_{k-1}=\Psi_0-\sum_{l<k}\Delta_l$, distinguiendo $k=l+1$ y $k\ge l+2$. Las inserciones de [156, (4)] se aplican a cada expectativa por separado, con los mismos filtros. El índice que lleva un selector faltante queda a distancia al menos dos de los multiplicadores, incluso del vecino al seleccionar sólo desde $k+3$. Entonces el cambio de una lectura en ese índice sin selector es nulo en regularidad.

La diferencia de productos de la suma seleccionada con $\Delta_k$ cuesta $O_\alpha(\ell^\alpha b_0T_d^j)$ al desarrollar en los dos factores. El vecino aporta $K b/d$ adicional, incluida la diferencia del propio peso a precio $K b_0/d$ acompañada por $\le 2b$. Un paso no nulo requiere $\mathcal E$ y un corte relevante en su intervalo. Con $1-\beta_k$ se exige además $\mathcal Z$. Contando esos intervalos, los precios para las diferencias de $R_n,U_j,N_j$ son respectivamente, a pérdidas arbitrarias,
$$
 \frac{b_0 b}{s_m}\,T_d^n,\qquad
 \frac{b_0 b}{s_m}\,T_d^j(d/s_m)^4,\qquad
 \frac{b_0 b}{s_m}\,T_d^j b/d .
$$
El cotejo inicial entra en el segundo precio a $j=0$. Se usa $b_0 b=\theta b^2$, $T_d\le1$ y $n$ fijo. La iteración de la diferencia parte de $2(R_0^+-R_0^-)$ y deja exactamente la suma alternada escrita en §4, con signo positivo para $j=1$.

## 4. Compatibilidad de las mejoras

En el producto con $2\Phi(C_f)$ se descarta la constante $\mathbb E D_J-e_J$ por [156, (3)–(4)] y se separa
$$
 Z_J=D_J-\mathbb E D_J
       -\kappa_{\sqrt\lambda}p'(\lambda)(V_J-\mathbb E V_J).
$$
El término que se suma de nuevo lleva $+\kappa_{\sqrt\lambda}p'(\lambda)$, con $p'(\lambda)=-1/(\sqrt\lambda(1+\sqrt\lambda)^3)$. Los tres productos con lectura inicial, constante y duración truncada admiten las inserciones de [156, (4)]. Por linealidad se pueden usar esas inserciones sólo para $Z_J$.

Para el orden uno del residuo se usa el peso diferencia original de [368, (2)]. Si $P_R<1$, entonces $H^2R<\ell^3$, luego $R<\ell$ y $H<\ell^{57/50}<\ell^{23/20}$. Se satisfacen todos los márgenes de [367, (1)]. Al tener cargos comunes, la coincidencia de los dos perfiles en un nodo anula el peso diferencia allí. Por tanto una suma seleccionada $U$ de orden uno tiene $\Pr(U\ne0)\le C_\alpha\ell^\alpha P_R$. En el resto del rango basta la unidad.

Para el tope de $U$ se usa ahora $g^\circ=[g^+-g^-]_{b_0}$, que difiere de la primera regla auxiliar $g^\sharp$. Es entera y se prolonga por la misma fórmula a todo el corredor. La constancia en brecha $>B$ permite [338, §1], incluso si $B>2b_0$. En (2) de [379] el recorte no actúa. En la regularidad de [338, (3)] el mismo factor de la parte lineal en los tres pesos deja
$$
 W_i^+-W_i^-=W_i(g^\circ)+O(K b^2/d^2).
$$
Por segmento de longitud $O(1+w_H/d^2)$ esto cuesta $O(KT_d^2)$ en el error, ya que $w_H/d^2\ge1$. [346, (6)] da para la suma principal el tope de orden $\theta T_d(d/s_m+\theta T_d)$. En cada celda seleccionada los filtros dejan sólo $O_n(1)$ segmentos. Por tanto, a pérdida arbitraria, el tope es $\theta T_d d/s_m+T_d^2$. Se recorta y normaliza $U$ mismo, de modo que se conserva el soporte y sólo se leen las filas hasta $f$ y desde $\max J+m+1$. Por [348, (1)] queda el precio
$$
 q_H(\theta T_d d/s_m+T_d^2)(P_R H^{-2/3}+1/s_H).
$$
En el término cuadrático se puede usar $P_R\le1$. Para órdenes $2\le j\le n$ se usa [156, (2)] por signo, con $T_d^j\le T_d^2$. Se recuperan las dos primeras líneas de costos de (1).

Para la duración se conserva en cada signo la suma original. Restar $\lambda |J|$ en vez de la media y truncar la duración sólo cuesta errores arbitrarios por [156, (3)–(4)], [08, (2)] y los momentos polinómicos. En orden uno se trata así exactamente de [349, (1)]. La lectura usa el último máximo en tiempo original, es decir el primero bajo reflexión. La malla del indicador derecho tiene paso $e^2$, independiente en su elección del paso $d^2$. El cargo de la izquierda se recupera en $f-m$ por [138, §1], también cuando se comparte con el intervalo menor. El test recíproco de [155, (1)] puede dejar sólo el exterior inmediato de $A^\pm$. Estas hipótesis se cumplen porque la suma original usa $g^\pm$ directamente. Ninguna de las dos reglas auxiliares se entrega a la inversión recíproca.

Con $T'_e=s_H/e^2$ y $Q_H=1$ el precio normalizado del orden uno es, a pérdidas arbitrarias,
$$
 \frac b{s_m}\{(d/s_m)^4+(e/s_m)^4+T_d+T'_e\}
    +T'_e q_H(H^{-2/3}+1/s_H)+q_H H^{-1/3}/s_H .
$$
Los órdenes siguientes pagan en total $O_n(T_d b/s_H)$ en las mismas unidades, pues [156, (7)] da $T_d^{j-1}b/s_H$ por signo. Al multiplicar ambos precios por $|\kappa_{\sqrt\lambda}p'(\lambda)| w_H\lesssim q_H H^{-1/3}$ se obtiene exactamente $\mathcal W$ de [368]. No se ha asignado a la duración un factor adicional $\theta$. No se precisa $T'_e\le1$. Todos los topes de recorte se pueden tomar a pérdidas auxiliares arbitrariamente pequeñas una vez fijado $n$. Los conteos, recíprocos de las escalas y momentos de las marcas tienen grado acotado, lo que permite elegir las potencias de fallo antes de sumar.

## 5. Control finito complementario del signo

Busqué palabras con ambos signos para descartar una inversión de la resta. Con cinco filas, $A^-=\{1\}$, $A^+=\{1,2\}$, $J=\{5\}$ y $f=3$, enumeré todas las subsecuencias de las dos palabras siguientes. Los máximos se toman sobre las débilmente crecientes que incluyen las filas indicadas.

| Palabra | $L_1$ | $L_{12}$ | $L_{15}$ | $L_{125}$ | $L_1+L_{125}-L_{12}-L_{15}$ |
|---|---:|---:|---:|---:|---:|
| 231112513114523 | 8 | 8 | 8 | 7 | $-1$ |
| 1555521313415113 | 7 | 6 | 6 | 6 | $1$ |

La fórmula con los dos supremos de §3 dio ambos valores con cargos iguales y con cargos distintos, tomando topes amplios. En las 42 701 palabras sobre esas filas de longitud hasta nueve que admiten todas las visitas, comprobé además la orientación de las dos comparaciones locales para todos los cortes óptimos del ejemplo en los prefijos con ambos requisitos viables. En algunos óptimos del problema menor, imponer la punta a esos mismos cortes era inviable. La cota superior por el costo local en esos casos es infinita. Esto explica la necesidad de controlar la pendiente y la viabilidad **antes** de usar el costo local como cota finita, orden que sí respeta [379, §2]. El cálculo discreto sólo contrasta las identidades, sin intervenir en las estimaciones asintóticas.

## 6. Versiones de los insumos cotejados

* **Geometría y centros**. [03](03_puente_todas_las_escalas.md) b8acf0e67e56bfe0, [06](06_puntaje_y_campo.md) 424466b35877c46c, [07](07_tres_brazos.md) 8ccef29692a96d46, [08](08_geometria_minima.md) e290b22afb1755c4, [10](10_cortes_canonicos.md) 01bd2f9fcbc64b07, [114](114_segundo_termino_de_la_forma_y_centrados.md) 6b4723de1a1b8ab8, [138](138_margenes_mas_alla_de_tres_medios.md) b12ddea5a2ca3d20.
* **Diferencias y testigos**. [117](117_diferencias_mixtas_con_exigencias_previas.md) ae6c38970910ce94, [119](119_anticoncentracion_con_testigo_de_un_solo_lado.md) 7841aac02710d3de, [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md) 1ad62b6c014b26ef, [125](125_desplazamientos_en_una_malla_y_momentos_del_peso.md) 6071775aa29ce05a, [126](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md) dcc64de5b6b66256, [130](130_dos_cadenas_disjuntas_con_una_salida_comun.md) 89ff194cf1a01285.
* **Duración, selecciones y productos**. [134](134_duracion_del_sufijo_en_la_correlacion_con_el_peso.md) ea0e4100e2c76963, [151](151_costos_con_relojes_en_ambos_exteriores.md) fe22fac5798d5dff, [152](152_seleccionar_nodos_con_los_dos_exteriores.md) 6b748df8f1d58faf, [155](155_centrar_el_residuo_con_dos_exteriores.md) ebb068e2923cd977, [156](156_cambios_sucesivos_en_una_malla.md) f3a558366d172231.
* **Dos mallas y sumas simples**. [336](336_invertir_la_duracion_por_la_otra_cara_del_corte.md) 3ece84130f911ad8, [337](337_contar_brechas_pequenas_en_tiempos_separados.md) adc9cc1f1bbfd91c, [338](338_cancelacion_de_las_diferencias_segundas_de_la_primera_linea.md) 05a27d2dd2465782, [339](339_errores_de_punta_con_un_test_exterior_separado.md) 7dfe99c5981b76f8, [346](346_el_segundo_precio_de_cada_brecha_en_una_lista_ordenada.md) b0cc7475faa841da, [348](348_el_soporte_completo_del_test_en_el_promedio_por_pivotes.md) 3ff07266e9b43b22, [349](349_el_indicador_binario_y_la_duracion_del_prefijo.md) 1dc9de85547a5066.
* **Retirada y restas**. [367](367_el_prefijo_a_su_propio_extremo_y_las_visitas_finales.md) 56116961474f6135, [368](368_dos_grupos_izquierdos_en_una_malla_comun.md) 6df5a29fb6ca161e, [373](373_diferencia_a_todos_los_ordenes_de_la_malla.md) d98da779f5e9ea84.
