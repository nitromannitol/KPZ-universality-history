# Revisión independiente de [317] · Frecuencia de pérdidas pequeñas

**15 de diciembre de 2026 UTC. Dictamen favorable.** Leí [317](317_frecuencia_de_perdidas_pequenas_al_cambiar_de_destino.md), SHA-256 2e3911dfb39be37919b577aa4d5beb84a3caba167a9eb385baa08ce6b24cbf8f, tomando [316](316_elegir_las_franjas_para_el_cambio_de_destino.md), cd13a810d7e39ede, como entrada. No encontré una implicación inválida en (1)–(7). El control es de **frecuencia en el equilibrio ordinario** con la separación aleatoria de los dos elegidos inferiores. Es uniforme para $M,n$ suficientemente grandes sin relación entre ellos, fijados $a,b,\eta$. No se deduce aquí una cota de fallo en cada índice individual, ni se cambia a la ley con punto marcado.

## 1. Fuentes, lista y escalas

Cotejé [306, §1](306_del_punto_marcado_a_la_ley_ordinaria_y_regreso.md), 0694ac8c487c7e4c, [307, §1](307_exceso_de_tramos_y_cola_derecha_uniformes.md), 06e004084e229077, [308, §2 y (6)](308_ramas_y_localizacion_uniforme_del_contacto.md), f0e7c89fde017d84, [309, §§1,3–4](309_probabilidad_de_casi_empate_en_una_franja.md), 86c7826cf9b6f1aa, y [311, §§3–4](311_un_premio_local_y_el_cambio_de_perfil.md), 0f4f187dabbaba6e. La preparación de [316, §§2–5] incorpora [310](310_estabilidad_entre_dos_listas_en_un_corte.md), d9a164c0f2383a2e, y [315](315_controles_en_coronas_y_ventanas_laterales.md), b4788655da85b2b3. También cotejé la versión de [su dictamen](revision_316.md), f39e27d8987c9c29. Los identificadores abreviados son prefijos SHA-256.

Consulté en lectura [43, líneas 1–111](../../avances/auditoria_kpz/prueba/43_recuperar.md), 7c0974aa60379367, y [la revisión de destino, §§3–5](../../avances/auditoria_kpz/lecturas/destino.md), ff0d689924ae974e. El argumento de recuperación es el allí verificado. Para trasladarlo bastan las entradas locales indicadas. En particular no se importa una probabilidad positiva dependiente de una dirección interior fija.

Escribo $u_0=\lfloor u\rfloor$ y $t_\alpha(j)=u_0+\alpha S_j$ para las fracciones de [316]. El tiempo se divide por $M^2$, la altura por $M$ y la transversal absoluta en el corte $t$ es la fila menos $t$. Los términos afines de la altura se cancelan por concatenación en la pérdida. En [316, (2)–(3)] se tiene
$$
  4S_{J_*}/|u|\le4n^{-\epsilon/2},\qquad
  \log_2 T_n-\epsilon N\ge (1/(2\Theta)-\epsilon)N-O(1).
$$
Así se cubre el intervalo pedido y $u+2^{bN}<0$. Todas las franjas potenciales se enumeran en mallas absolutas sobre una unión finita de centros deterministas. Se cuenta una vez cada tupla de ubicaciones, aunque pueda provenir de varios centros. Etiquetar la misma tupla por todos esos centros en la suma (5) introduciría una multiplicidad que el algoritmo no recupera. La unión y la suma de [317, §§2–3] están planteadas por ubicaciones.

Una época de anclaje común posible es $-\lceil n^\epsilon T_n\rceil-5$, con altura de referencia en fila cero allí. Los gradientes en ese corte son funciones del pasado por [306, §1]. La época queda antes de todas las losas candidatas, aun con el ensanchamiento de [316, §2]. En lo que sigue cada elección se hace a partir del perfil completo en ese corte. La evolución por máximos reproduce en el ambiente original los elegidos inferiores del equilibrio. Con destino en fila y tiempo fijados hay conos anteriores finitos casi seguramente. Si se prohíben franjas, los caminos admisibles se conservan al tomar mínimo y máximo fila por fila en ambas caras, y se preserva la suma de premios por [308, §2]. Hay inferior siempre que haya acceso. Todo tramo es inferior entre sus puntas bajo las restricciones correspondientes, por sustitución. Esto vale también en ramas hipotéticas del procedimiento, descartando las inaccesibles.

## 2. Selección en orden creciente y costo (4)

Sobre $E$, en cada $j$ de la lista se tiene
$$
 u<t_-(j)<t_+(j)\le t_{0.65}(j)<u+S_j,\qquad
 \tau_j>t_{0.8}(j).
$$
La segunda desigualdad usa $l_j\ge1$ y $u+4S_j<0$. Si sigue $j'$, entonces
$$
 \tau_j\le u_0+1+S_{j'}/16<t_{0.2}(j').
$$
Por [316, §1] la continuación $W(t_+(j))$ existe, y desde la cara posterior en $\tau_j$ está estrictamente a la izquierda de $Y$, pues $D(\tau_j)>D_j\ge D(t_+(j))$. El orden subsiste en ambas caras posteriores a ese tiempo. Por eso el rival es admisible en el siguiente ensayo aun cuando allí se lo determine leyendo otras escalas. Las continuaciones anteriores y $X$ quedan a su izquierda en sentido amplio. Por inducción $X$ evita todas las franjas y cada continuación evita las posteriores. El solo orden débil con $Y$ no bastaría para esta deducción.

Para una tupla fija, sean $\xi_j$ los relojes en la franja $K_j$, $\mathcal O$ su exterior conjunto y
$$
 \mathcal F_j=\sigma(\mathcal O,\xi_i\text{ de seleccionados }i\le j).
$$
Escribo $\mathcal F_{j^-}$ para la información inmediatamente anterior. El máximo $F_0$ de §2 es $\mathcal F_{j^-}$-medible. La prueba reducida $G_j$ de que $F_0$ es finito, $F_1\le F_0$ y hay un testigo central con los pasos requeridos de valor $>F_0-B_{s_{w_j}}$ es $\mathcal F_j$-medible. Las prohibiciones futuras impiden que un reloj omitido cambie un cobro o un movimiento permitido. Se prohíben las dos caras. En particular se pueden evaluar las pruebas con todos los núcleos prohibidos vaciados. No se consulta en $G_j$ la separación original.

En $E$ se alcanza $F_0=F$ por $X$. El empalme de $Y$ con $W(t_+(j))$ tiene valor $F-D(t_+(j))>F_0-B_{s_{w_j}}$ y está permitido en el problema de $F_1$. No necesita alcanzar $F_1$. El premio efectivo en la losa es $\ge-C B_j$ y [316, §5] da la moderación en al menos la mitad de los pasos. El problema deja libre cualquier enlace en la franja actual entre las mismas puntas. Por [309, (4)] con $z=F_0$ al condicionar en todo el exterior de $K_j$, y luego por la torre,
$$
 \Pr(G_j\mid\mathcal F_{j^-})
 \le C m_{w_j}^{-(1/2-\Theta)}
 \le C_*2^{-\gamma w_j},\qquad
 \gamma=(1/2-\Theta)/\Theta=3/7.
$$
En el vacío de $F_0$ la prueba falla. El corte $2^{-w_j}B_j\ge1$ es precisamente el de [316, (6)] y [309, (5)] que mantiene $s_{w_j}\ge s_0$ y el margen estricto. El uno vale $M$ de altura física.

Como $E\subseteq\widehat E$ salvo nulos y $\widehat E\in\mathcal O$, basta integrar $\mathbf1_{\widehat E}\prod_j\mathbf1_{G_j}$ de mayor a menor. Al sacar el último indicador, todos los restantes son medibles para la información anterior. Esto da (4) sin condicionar en la preparación, el rival elegido ni los controles de pasos. La sola cota de cada ensayo dado su exterior individual no daría el producto si faltara la exclusión de las franjas posteriores.

## 3. Renovación simultánea y precios de continuación

En una realización inicial de $E$, la condición exterior de cada reemplazo está garantizada por [316, §5]. Cada uno de los cinco requisitos de [311, §3] sólo lee su losa. Las losas de los seleccionados son temporalmente disjuntas, así que al rellenar los núcleos con Poisson fresco e independiente la probabilidad conjunta es al menos $p_*^k$. Son ensayos para franjas deterministas en un **segundo sorteo**. La ley del primer relleno dado $E$ puede estar muy sesgada.

Para las sucesivas entradas, [311, (9)] compara el efecto del reemplazo aislado partiendo de la entrada original. Allí se usan (6) de esa nota y sus requisitos 3 y 4 originales. Por contracción, el cambio de entrada acumulado se suma a ese efecto. En unidades de altura dividida por $M$, el error de la entrada en $j$ dividido por $B_j$ queda acotado por
$$
 (H_0'+14C)\sum_{i<j,\ i\ \mathrm{seleccionado}} B_i/B_j
 \le (H_0'+14C)C'\frac{2^{-\theta H}}{1-2^{-\theta H}} .
$$
Se fija $H\ge6$ entero para que esto sea $\le1$. Tanto los requisitos de éxito como esta estimación preceden al examen de ganadores de la recuperación. Ninguna prohibición impuesta al primer problema de §3 afecta la entrada al ensayo actual.

Supuse correctas sólo las ubicaciones propuestas de índices mayores que $j$. Comprobé por separado las dos listas de continuación desde $t_+(j)$.

- Hacia cero se prohíben todas las franjas posteriores. En el ambiente original se conserva el inferior $X$ y por tanto el valor completo. Para cualquier salida del radio $10r_0R_j$, la distancia a $Y$ es $\le(10+1/3)r_0R_j$. Por [316, §4] el inferior hacia cero coincide con $W(t_+(j))$ desde $t_{0.8}(j)$. Así evita las modificaciones posteriores y permanece inferior con el mismo premio. Esto conserva [316, (4)] en las salidas necesarias.
- En el mayor índice la segunda lista lleva a $n$. Si sigue $j'$, sea $c_{j'}$ el centro transversal absoluto de $K_{j'}$. La fila auxiliar es
$$
 a'=\lceil t_-(j')+c_{j'}+2r_0 R_{j'}\rceil .
$$
Supera estrictamente a $Y_{t_-(j')}$ y la distancia es $\le(2+1/3)r_0R_{j'}+1\le20r_0R_{j'}$ uniformemente a $n$ grande. La estabilidad de prefijos en $j'$ asegura coincidencia del elegido original con $Y$ hasta $t_{0.3}(j')>t_{0.9}(j)$. Esto autoriza la versión de [316, (4)] para el valor de ese destino.

Para **todas** las salidas, aun fuera del radio de estabilidad, las listas con las restricciones respectivas son idénticas desde el corte de salida en ambos ambientes. El primer problema evita los núcleos modificados posteriores. El segundo termina antes de su interior temporal y el inicio del siguiente ensayo es un corte de malla determinista sin marcas casi seguramente. Para el último índice no hay modificaciones futuras. Basta la intersección numerable de los sucesos de ausencia de marcas en cortes candidatos, a $M,n$ fijados. Las desigualdades de cercanía sólo se necesitan en el núcleo. Dividiendo por $B_j$, se tienen [311, (6)–(7)] en el ambiente original y la perturbación admisible de la entrada. Por (8) de allí ambos nuevos ganadores visitan el núcleo y tienen las dos puntas en radio $10r_0R_j$. El requisito 2 fuerza algún cobro común en la losa completa, que puede estar fuera del núcleo.

## 4. Recuperación decreciente y multiplicidad (5)

El primer elegido de llegada sigue a $W(t_+(j))$ desde $t_{0.8}(j)$ por la estabilidad recién comprobada y la consistencia de inferiores. Queda estrictamente a la izquierda de $Y$ desde $\tau_j$. Si el segundo termina en $n$, coincide con $Y$ desde $t_{0.8}(j)$.

Para el destino auxiliar, la estabilidad de sufijos de [316] sólo se concede hacia cero y $n$. Hay que usar la fila **real de salida del segundo ganador nuevo**. Desde ella el inferior original hacia $n$ sigue a $Y$ desde $t_{0.8}(j)$. Recortado en $t_-(j')$ sigue siendo inferior entre sus puntas y acaba en $Y_{t_-(j')}<a'$. El inferior hacia $a'$ desde el mismo origen queda a su derecha en sentido amplio por orden. En ese intervalo sin modificaciones es el sufijo del segundo ganador nuevo. De aquí se obtiene separación estricta de los dos ganadores desde $\tau_j$ hasta el segundo destino. El caso $\tau_j=0$ sólo puede darse para el último índice y los destinos son distintos.

El cobro común proporciona una coincidencia al menos en la cara posterior. El supremo $s'$ de los encuentros hasta el segundo destino admite las caras izquierdas. La separación desde la cara posterior en $\tau_j$ y en ambas caras después da $s'\le\tau_j$ incluso si hay contacto por izquierda justo allí. Por otro lado $s'\ge t_-(j)>u$, de donde
$$
                   s'-t_-(j)\le 2^{l_j}S_j.
$$
Se puede leer $s'$ sin saber $u$, $Y$, el centro original ni la ubicación actual. Los destinos, la entrada y las prohibiciones sólo requieren el ambiente de llegada, las constantes fijas y las propuestas posteriores. En particular, al pasar al índice menor se recalculan los dos problemas con las prohibiciones y el destino auxiliar actualizados.

El intervalo $[s'-2^{l_j}S_j,s']$ da $\le2+2^{l_j}/\omega$ puntos de malla. Para cada comienzo el primer ganador tiene una fila conocida, así que el centro ha de quedar en un intervalo de longitud $20r_0R_j$ con paso $r_0R_j/20$. Hay a lo sumo $401$ posibilidades, cubiertas por $402$. Se descartan ramas fuera de horizonte, con tiempos incompatibles, sin acceso o sin encuentro. La cota por rama también vale cuando las propuestas posteriores son falsas, pues se enumeran sólo los candidatos dentro de esos intervalos. Por inducción descendente siempre queda la rama verdadera en el éxito de renovación. En total quedan $\le\prod_j C_2 2^{l_j}$ listas. Todo se decide por las mallas y por inspección de los caminos en conos finitos desde el ancla.

Para una lista $L$ escribo $\mathcal O_L$ para su exterior y $A_L$ para la inclusión por el procedimiento. En dos sorteos independientes dado $\mathcal O_L$, el primero admisible y los éxitos en el segundo implican $A_L$ en el segundo. Con $e_L=\Pr(E_L\mid\mathcal O_L)$ y $q_L=\Pr(A_L\mid\mathcal O_L)$ se sigue
$$
 e_L q_L\ge e_L p_*^k,\qquad
 \Pr(A_L)\ge p_*^k\Pr(\widehat E_L).
$$
Sólo se divide en $e_L>0$. La segunda desigualdad ya integra el exterior de esa lista. Recién entonces se suma sobre $L$, pues cada $\Pr(A_L)$ se evalúa en la misma ley ordinaria con el mismo algoritmo. La cota determinista anterior da (5). Se evita así toda comparación entre versiones condicionales sobre exteriores distintos.

## 5. Mesetas, retrasos y potencia final

Tomé $\epsilon$ en el rango de §1 antes de fijar la preparación. Una violación de (1) sobre los éxitos de [316, §2] deja más de $(\eta-\epsilon)N$ regulares con pérdida $<\delta B_j$ en el rango pedido. Con $\delta=2^{-w_*-2}$, $B_j\ge d n^{a\theta}$ absorbe el uno a $n$ suficientemente grande después de fijar $w_*$. Para agrupar se usa **todo** el rango hasta $J_*$ y la condición $1+D_j\le2^{-w_*}B_j$.

Si $i,j$ son el primero y el último de los $m$ regulares elegibles de una meseta, $j-i\ge m-1$ y
$$
 w_j\ge w_*+\theta(j-i)+\log_2 d-1\ge\theta m
$$
para $w_*$ grande por [307, (1)]. También $w_j\ge w_*$. Este peso cumple $2^{-w_j}B_j\ge1+D_j$. Después de $j$ y dentro de la meseta sólo quedan irregulares por monotonía de $B_j$. Se cobran una sola vez los $l_j-1$ puestos hasta el próximo aumento, excluido ese aumento. Para la meseta final se agrega como máximo la distancia desde $J_*$ hasta $\lceil\log_2T_n+\epsilon N\rceil+1$, acotada por $2\epsilon N+3$. Ese extremo da $\tau_j=0$ y $D(0)=+\infty$, suficiente para el aumento estricto desde la pérdida finita elegida. Se obtiene $\sum_j(l_j-1)\le3\epsilon N+3$ sin suponer una cota inferior al tamaño de cada aumento positivo.

Al descartar $l_j>\gamma w_j/4$ se tiene $l_j\ge2$ y $w_j<8(l_j-1)/\gamma$. La pérdida total es $\le(8/\gamma)(3\epsilon N+3)\le\theta\eta N/4$ a $N$ grande. La masa inicial era al menos $\theta(\eta-\epsilon)N$, por lo que queda $\ge\theta\eta N/2$. La clase módulo $H$ se toma en la numeración de las mesetas retenidas. La mejor aporta $\ge\theta\eta N/(2H)$. Entre $j$ y el seleccionado siguiente $j'$ hay al menos $H-1$ mesetas retenidas intermedias, cada una con algún índice en $[j+l_j,j'-1]$. Esto da $j'-(j+l_j)\ge H-1$ y $j'-j\ge H$, suficientes para (2).

Las listas geométricas se suman por (4) y (5) antes de sumar índices, pesos y retrasos. El precio por índice queda acotado por $C_3'2^{-3\gamma w_j/4}$. Extraer $\gamma w_j/4$ y permitir libremente la omisión de cada índice y hasta $Cw$ retrasos deja el mayorante
$$
 2^{-\gamma\theta\eta N/(8H)}
 \left(1+\sum_{w\ge w_*}C_4w\,2^{-\gamma w/2}\right)^{C_5N}.
$$
Aquí $C_5$ es fijo por la cota de $T_n$ en [316, §2]. El resto de las constantes, incluido $p_*^{-1}$, el paso de malla, el entero $H$ y el umbral $w_0$, se fijó antes de $w_*$. Se elige este último grande y se toman los umbrales de $M,n$ al final. Sumando los dos fallos de preparación sirve
$$
             \kappa=\min\{2,\kappa_0,\gamma\theta\eta/(16H)\}
$$
con $\kappa_0$ de [316, (2)]. No identifiqué una dependencia circular ni una pérdida de potencia adicional. Las convenciones de contar ubicaciones sin repetirlas y de elegir $H$ entero se desprenden respectivamente de §§2–3 y §4.
