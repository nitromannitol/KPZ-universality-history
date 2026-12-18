# Revisión de dos cadenas disjuntas con salida común

**13 de diciembre de 2026. Dictamen favorable a [130, (1), (2) y (9)](130_dos_cadenas_disjuntas_con_una_salida_comun.md), versión 89ff194cf1a01285.** No encontré una brecha en la cuarta potencia. Hay dos distinciones importantes para leer la prueba. El techo (7) se deduce después de la amplificación temprana, para mayorar la probabilidad ordinaria del test conservado. Incorporarlo al test de [119] leería la cara que se modifica. Y (8) es una cota de probabilidad de la **intersección** con los requisitos de puntas. Condicionadas las puntas, la brecha central ya está decidida y todavía hay que integrar su costo cúbico.

Uso la ley de Poisson independiente de tasa uno en filas, con caja, frontera y banda deterministas y $\lambda/\ell$ en un compacto positivo. En (2) también $y$ es determinista y la ley es la de la caja de $f$ filas hasta $y$. En (1) el corte de las dos cadenas en $f$ puede elegirse con todo el ambiente. En (9) se mantienen todas las hipótesis de [126, §1](126_peso_de_la_interaccion_con_visitas_en_ambos_extremos.md), en particular la cota inferior suplementaria en $f+m$. El resultado controla el módulo de la esperanza y deja $\mathcal D$ como dato.

## 1. El corte intermedio y el primer techo

Pongo $n=\lfloor m/2\rfloor$, $k=f-n$. Para las aplicaciones con alturas $\asymp m$ puede usarse el exponente mínimo $\eta/2$ una vez que $\ell$ es grande. En [08, (2)](08_geometria_minima.md) con [113, (10)](113_colas_de_charlier_por_el_semigrupo.md) se tiene $Kd/s_n\le K'\ell^{-\eta}$ para cualquier polilogaritmo prefijado. La duración de cada restricción al bloque de $n$ filas es $n\lambda+O(Kw_m)$, porque en (2)
$$
 n|y/f-\lambda|\le K n w_M/f\le K' w_m .
$$
En (1), la duración en las $f$ primeras filas da el corredor de $y$. En ambos casos $n\lambda\gg K w_m$. Los márgenes también dan $M\lambda\gg K w_M$. La ventana para las estimaciones simultáneas puede tomarse de grado mayor que $P+1$. Cada restricción entre cortes conserva déficit $\le Kd$ por sustitución.

**Dos entradas y una salida.** Ordeno todos los cortes por tiempo y, en caso de igualdad, el lado anterior antes del posterior. Uso el mismo corte para terminar una pieza y comenzar la siguiente. Al reflejar invierto los lados y las filas. Toda familia de cadenas disjuntas se transporta por inversión de las letras y complemento de sus etiquetas. Por Greene esto conserva la forma de cada subpalabra. Para verificar la fórmula de [07, §2](07_tres_brazos.md) en el caso de dos salidas $s\le r$, inserto tras $s$ un bloque de $N$ copias de una letra mayor que todas las reales, $N$ mayor que el largo de la palabra. En un óptimo doble aumentado al menos una cadena usa el bloque y termina allí. Se le pueden asignar todas las letras artificiales sin perder las reales de la otra. En el otro sentido, a la cadena que sale en $s$ se le agrega el bloque completo. Así la suma de las dos primeras longitudes menos $N$ es el máximo doble buscado.

En la notación sin escalera de [07], la nueva primera longitud en $r$ es $X_1(s)+N$. En la segunda fila, cada incremento del $X_1$ original después de $s$ trae una letra artificial y cada incremento de $X_2$ retira una si queda. Por reflexión el número restante es $G(r)-\min_{[s,r]}G$, $G=X_1-X_2$. La segunda longitud es por tanto $X_1(r)-\min_{[s,r]}G$. Al volver a las entradas $a\le a'$ se obtiene exactamente el mínimo de [130, §2], incluidos los extremos y el caso de igualdad. Cada índice de la palabra entre las dos salidas corresponde a algún corte entre $a,a'$. Las dos restricciones de las testigos pierden en suma a lo sumo dos veces el umbral, absorbible en $Kd$. Esto prueba (3) para un $t$ que puede depender de ambas cadenas.

**Paso a (4).** Para $x\in\{a,a'\}$, sea $p_x$ el peso del prefijo de la cadena correspondiente. Para cualquier $u$ admisible,
$$
 p_x+V(x,u)+F(u)\le L\le p_x+V(x,y)+F(y)+Kd .
$$
Si $x\le x'\le z\le z'$, las listas de cortes de óptimos de $V(x,z')$ y $V(x',z)$ tienen mínimo y máximo coordenados admisibles para $V(x,z)$ y $V(x',z')$. La suma de diferencias de cuentas se conserva. Resulta
$$
 V(x,z')+V(x',z)\le V(x,z)+V(x',z').
$$
Para acotar $V(t,u)-V(t,y)$ por arriba se usa $a'$ si $u\ge y$ y $a$ si $u\le y$, en el orden de cortes indicado. Ambas entradas preceden a todo el intervalo de $u$ de (4). No se reoptimiza una presunta testigo con entrada $t$.

Como control finito independiente comprobé en memoria las $9841$ palabras de hasta ocho letras sobre tres filas. Calculé el máximo doble manteniendo los dos últimos niveles y permitiendo a la segunda cadena comenzar sólo después del índice de entrada elegido. Las $83653$ comparaciones con el mínimo de brecha y las $4159879$ desigualdades cuadrangulares con cuatro cortes ordenados coincidieron. Los argumentos anteriores justifican el alcance general.

## 2. Malla y test que sobrevive al cambio temprano

Para redondear ambos extremos uso [07, (MC3)] en el intervalo de longitudes $n\lambda+[-K w_m,K w_m]$ en los dos sentidos. Se admite anclaje variable. En efecto se unen las estimaciones para anclajes enteros y se encierran las dos puntas de una subpalabra entre sus redondeos interiores y exteriores. Cada longitud individual es creciente bajo extensión por la derecha, y por la izquierda por reflexión. La diferencia entre las dos cajas enteras se estima moviendo primero una punta y después la otra, siempre con la opuesta entera, a costo $O(K)$ para estos ajustes unitarios. Esto incluye tiempos elegidos y sus dos lados.

Para una variación de entrada $\Delta$ de módulo $\le d^2$ el cambio en ambas longitudes es $-\mu\Delta+O(Kd)$, $\mu=1+\lambda^{-1/2}$. Para una variación de salida es $\mu\Delta+O(Kd)$, y en $F$ es $-\mu\Delta+O(Kd)$. El error de usar la misma tasa en todo el corredor es admisible pues $Kd^2/s_m\le Kd$. Se cancelan por separado las pendientes de la brecha, las de las dos evaluaciones de $V$ al mover $t$ en (4), y las de $V,F$ al mover $y$ en el lado derecho. Como $d^2=o(w_m)$ queda el intervalo entero $|u-y_0|\le w_m$. Para (2) se deja $y_0=y$. Las dos entradas originales quedan a distancia $\le K w_m$ de $t_0$. Esto da (5) y la testigo de §3.

Tomo la subbanda temprana de alturas a distancia entre $3m/4$ y $7m/8$ de $f$. Es de altura $\asymp m$, está dentro de la disjunción y termina estrictamente antes de $k$. Sea $B_*=K_*d$ un umbral común para la testigo y la pareja disjunta, fijado antes de elegir ningún corte. En cada frontera $r$ de la malla de separación de esa subbanda, la propiedad adicional de la testigo usa sólo sus cortes en $k,f$ y las filas posteriores a $k$, incluso para verificar (5) en todos los $u$. Se permiten los relojes completos de esas filas. La comparación con $L$ sólo ocurre en el propio umbral de la testigo. No se incluyen ni el acierto de duración, ni el de regularidad, ni la identidad de la pareja disjunta, ni (7). Todos los tests se expresan en palabras finitas, intervalos y cortes laterales.

En la caja completa hay márgenes proporcionales y se aplica directamente [119, (2)](119_anticoncentracion_con_testigo_de_un_solo_lado.md) en orientación reflejada. Para la caja de extremo fijo rehice el paso de [119, §2] sin pedir margen proporcional en la cara que se conserva.

* Por [08, §§2–3], en algún $r$ de $O(\log\ell)$ opciones deterministas hay separación $\ge U=c' w_m/\Lambda^3$, $\Lambda=\log(2+\ell)$. Se tiene $B_*/\sqrt U\le\ell^{-\eta/2}$ eventualmente. Para la testigo de corte $z$ en $r$ se cumple $|z-r(y/f)|\le K w_M$ y, **por duración en el lado corto**, $y-z=(f-r)y/f+O(K w_m)\gtrsim m\lambda$. El corredor del lado largo por sí solo podría no asegurar esto. Las celdas de largo $l=U/10$ y sus dos vecinas caben. El perfil creciente del prefijo de $r\asymp M$ filas cumple (MC3) con pendiente temporal $y/f$.
* Una cadena de la separación cruza fuera de la terna de la testigo. Se fija el sufijo entero. En la cara larga se fijan las puntas, las líneas inferiores, la inserción terminal, el exterior de la primera longitud, los saltos centrales sin altura de base y el total $N$ en las vecinas. El reparto $j,N-j$ tiene en las listas de uniformes peso binomial por el indicador de piso y un normalizador común. En la fuente $N\asymp l$, $|2j-N|\le K_1\sqrt l$. Hay $\gtrsim\sqrt l/K_2$ aumentos enteros $q>3B_*$ hasta $\sqrt l/K_2$ con razón de masas acotada por abajo, tomando $K_2$ suficientemente grande frente a $K_1$. Se conserva el piso porque se adelantan aumentos. El logaritmo de la razón binomial se acota inferiormente por $-C(qK_1/\sqrt l+q^2/l)$.
* El máximo sube entre $q-B_*$ y $q$. La testigo toma el nuevo prefijo óptimo hasta su corte y conserva todo el sufijo desde $r$, con los mismos cortes posteriores y déficit $\le B_*$. A listas fijas el supremo central es afín de pendiente uno en $j$ y el de fuera de la terna es constante. En la fuente distan a lo sumo $B_*$, dejando $\le 2B_*+3$ índices. En la imagen todos los óptimos pasan por la terna, de modo que al sumar las celdas basta multiplicidad acotada. Esto da el factor $K d/s_m$ multiplicando la probabilidad ordinaria de $\mathcal Z_y$.

Así se justifican ambas líneas de (6). A $y$ fijo hay $\le K w_m/d^2$ entradas posibles. En cada una la duración determinista es comparable con $n\ell$ y la escala $\sqrt{y-t_0}\,n^{-1/6}\asymp s_m$. La brecha estricta es $V-V_2+1$. [113, (2)] da precio $\le K(d/s_m)^3$ por entrada. Se deduce $\Pr(\mathcal Z_y)\le K d/s_m$ y por (6) la cota (2).

## 3. El techo de la raíz

Para mayorar $\Pr(\mathcal Z)$ se vuelve a la ley original. A par de malla fijo, $|t_0-k\lambda|\le K w_M$ y $|y_0-f\lambda|\le K w_M$. Si $v$ es una duración de las $n$ filas con $|v-n\lambda|\le K w_m$, por [113, (10)] se tiene simultáneamente
$$
 V(x,x+v)=\mu v+n\sqrt\lambda+O(Ks_m),\qquad
 \frac{(\sqrt v-\sqrt{n\lambda})^2}{\sqrt\lambda}
       \le C K^2\frac{w_m^2}{n\lambda^{3/2}}\le K' s_m .
$$
Esto se aplica también a $v=y-a$. En $A$ y $F$ los cambios de $t_0,y_0$ a $a,y$ son $\mu(a-t_0)+O(Ks_m)$ y $-\mu(y-y_0)+O(Ks_m)$. Si el recorrido de longitud $K w_m$ excede el alcance directo de (MC3), se subdivide en $O(K)$ piezas de longitud $\lesssim w_m$ en el corredor ampliado. Al sumar con la variación de $V$ se anula toda la parte lineal. El peso de la testigo da
$$
 L\le A(t_0)+V(t_0,y_0)+F(y_0)+K s_m .
$$
Para cada traslado común de las puntas de módulo $\le4w_M$, la nueva suma de los tres libres queda debajo de $L$ y el término $V$ tiene la misma duración. Sus fluctuaciones están acotadas por la estimación simultánea anterior, incluso cuando el traslado supera la duración del bloque. Las puntas siguen dentro de la raíz por los márgenes. Se obtiene (7). Es esencial haber eliminado de este techo el libre intermedio trasladado.

## 4. Qué se condiciona para cobrar los dos techos

Para cada par determinista retiro la condición de existencia de la testigo y las condiciones de regularidad de las trayectorias después de deducir (5), (7) y las cotas de puntas. Los tres procesos RSK de $A$, $V(t_0,\cdot)$ y $F$ pertenecen a grupos disjuntos de filas. El último crece al invertir tiempo y filas. El de $V$ se necesita sólo en $[y_0-w_m,y_0+w_m]$ y ese intervalo está después de $t_0$.

Condiciono en las alturas de las puntas, incluidos los centros, en el exterior de cada porción retenida de las líneas y en las líneas inferiores completas. Puede fijarse la forma terminal de cada proceso. La ley de [08, §4] se obtiene del registro RSK uniforme dada la forma y las épocas ordenadas de las letras. Antes del orden son puentes independientes con las cantidades de saltos fijadas por las puntas. El orden y los pisos se imponen por intervalo. Para $F$ las cuatro ventanas se separan precisamente al fijar los valores en $y_0$ y $y_0\pm w_m$ además de las dos puntas lejanas. Se retiene el par de $V$ en las dos interiores y la primera de $A$ en las dos exteriores. De este modo los cuatro ensayos son condicionalmente independientes. Las cotas de incrementos desde el centro hasta ambas escalas son condiciones de puntas.

Con las puntas fijadas los techos son decrecientes en las alturas físicas. Por asociación de los puentes con orden se eliminan los pisos, conservando el orden del par $V,V_2$. En una malla las transiciones son logcóncavas en la diferencia y los indicadores de orden son MTP$_2$, mientras que el piso es un suceso creciente. Mallas densas dan el resultado para todos los cortes por finitud de los saltos. Se refleja $F$ contra cada techo sólo después de este paso. En tiempo físico creciente, constante menos $F$ es un puente creciente de saltos unitarios.

**Ventanas interiores.** Se ordenan estrictamente $V_2,V+1,V(t_0,y_0)+F(y_0)+\lceil Kd\rceil+3-F$. La brecha de (5) da diámetro $\le Kd$ en el centro. Los incrementos centrados de las tres líneas, en módulo $\le K s_m$ hasta la otra punta, dan allí diámetro $\le K s_m$ cuando hay orden. Los desplazamientos cruzados son $\mu w_m+O(Ks_m)\asymp w_m$.

Verifiqué el cociente de [08, §4]. Para inicios $0,a,a+b$ y finales $z_1<z_2<z_3$, sea $D_0=a+b$, $D_1=z_3-z_1$. Poniendo $p(z)=(z)_{\underline a}$ y $q(z)=(z)_{\underline{a+b}}$, el determinante de tres transiciones dividido por el del par y la transición de la tercera da
$$
 \frac{\Delta_{23}p}{q(z_3)}
 \left(\frac{\Delta_{23}q}{\Delta_{23}p}
       -\frac{\Delta_{12}q}{\Delta_{12}p}\right),
 \qquad \Delta_{ij}p=p(z_j)-p(z_i).
$$
Las razones son medias de $(a+b)(z-a+1)_{\underline b}/a$. Acotando su diferencia por $D_1$ veces la máxima diferencia unitaria, el numerador queda $\le D_1^2(a+b)b(z_3)_{\underline{a+b-2}}$. Los dos factores restantes del denominador son de orden $w_m$. Esto da $C(D_0D_1/w_m)^2\le K(d/s_m)^2$ por mitad, también si el centro es la punta final.

**Ventanas exteriores.** La pareja de $A$ y la reflexión de $F$ contra (7), con una unidad añadida al umbral entero, tiene diámetros $\le K s_m$ a distancia $w_m$ y $\le K s_M$ a distancia $4w_M$. Los desplazamientos cruzados son comparables con $4w_M-w_m$. Con distancias inicial y final $a,b$ y desplazamiento inferior $p$, la razón de transiciones permutadas a directas es
$$
 \frac{p!\,(p+b-a)!}{(p-a)!\,(p+b)!}
   =\prod_{j=1}^a\left(1-\frac b{p+b-a+j}\right).
$$
El complemento cuesta $\le C ab/w_M\le K s_m/s_M$ por mitad. Si el orden requerido falla en una punta, la correspondiente probabilidad es cero.

El producto **condicional** da $K(d/s_m)^4(s_m/s_M)^2$. Integrando sólo sobre puntas compatibles con la brecha, de probabilidad ordinaria $\le K(d/s_m)^3$ por [113, (2)], sale (8). La malla tiene $\le K s_M^2 s_m^2/d^4$ pares. Tras la unión queda $K(d/s_m)^3$ para $\Pr(\mathcal Z)$ y (6) da (1). No se condiciona en que una pareja de la malla haya sido seleccionada. Las excepciones simultáneas se pueden fijar menores que cualquier potencia necesaria para las sumas porque todos los tamaños son polinómicos. La reflexión completa conserva la ley y la disjunción, con el convenio de lados del §1.

## 5. Aplicación a [126]

Denoto por $\mathcal Z_{\rm mal}$ el suceso de [126, §2] y por $\mathcal E$ la disjunción a la derecha con déficit $\le20b$. Aquí $k_0=f-m$ es el nivel de duplicación de [124, §3](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md), distinto del $k=f-n$ anterior. Las hipótesis de [126, (1)] implican $d\ge\ell^\eta$ y $20b/s_m\le20\ell^{-2\eta}$. Hay márgenes proporcionales a ambos lados de la banda izquierda.

En el acierto de [125, (1)](125_desplazamientos_en_una_malla_y_momentos_del_peso.md), el fallo de un nodo en $I_j$ da un $y$ con $G_f(y)\le6H$ por (2) de esa nota y aproximación del ínfimo. Si hay allí un corte relevante $z$, entonces $|y-z|\le2d^2$ y $C(y)+F(y)\ge L-Kd$ por cancelación de las pendientes. Greene da en el prefijo duplicado hasta $y$ dos cadenas disjuntas de suma $C(y)+B_f(y)$, cada una de peso $\ge C(y)-G_f(y)$. Cada cadena toma a lo sumo una letra de cada par duplicado, por el orden decreciente. Hasta su propio cruce hacia las últimas $m$ filas se puede sustituir ese prefijo por uno real sin perder peso. Las dos restricciones disjuntas permanecen y ambas terminan en $y$ con el mismo lado. Puede usarse el mismo libre posterior. Así $\mathcal Z_{\rm mal}$ implica $\mathcal P$ salvo fallo arbitrario, sin sumar en $j$.

Para aplicar [119, (2)] a la derecha se conserva la definición de $\mathcal Z_{\rm mal}$ por una cadena de déficit $\le20b$ con cruce en algún intervalo de nodo malo. La propiedad sólo lee ese cruce y los relojes izquierdos. Se descartan las condiciones simultáneas usadas para la implicación anterior. En consecuencia
$$
 \Pr(\mathcal Z_{\rm mal})\le K(d/s_m)^4,\qquad
 \Pr(\mathcal Z_{\rm mal}\cap\mathcal E)
 \le K(b/s_m)(d/s_m)^4 .
$$
La segunda estimación usa la tolerancia $20b$ de la testigo original, aunque para obtener la primera hayan servido dos cadenas de tolerancia $Kd$.

Finalmente rehice la cuenta de [126, §§2–3]. Cuando difieren dos funcionales perturbados, intercambiar colas en un encuentro en las $m$ filas derechas contradiría la desigualdad estricta. Las cadenas reales de ese argumento tienen déficit $\le4b+e_i+b\le5B$. Por tanto la hipótesis en $f+m$ permite recuperar $\ge e_i-b$ al liberar lo posterior preservando la disjunción. Queda déficit $\le6b$, suficiente para $\mathcal E$. El número $N_*$ de intervalos relevantes es $\le\ell^{\epsilon'}$ salvo fallo arbitrario por [119, (3)] con $20b/d\le20\ell^{-\eta}$. El error de la aproximación final y las variaciones omitidas en nodos malos están dominados conjuntamente por
$$
 2b(1+N_*)\mathbf1_{\mathcal Z_{\rm mal}\cap\mathcal E}
$$
en la regularidad. Se usa la constancia del déficit truncado en intervalos buenos de [124, (6)] y que dos pasos consecutivos de [125, §2] pueden acoplarse iguales fuera de $I_j$. Truncar $N_*$ y aplicar la intersección mejorada sustituye [126, (6)] por un costo $\le K\ell^{\epsilon'}(b^2/s_m)(d/s_m)^4$.

Las otras dos contribuciones conservan su tamaño. Con $S_u=\sum_{j\le u}W_j$, [125, (4)–(6)] y $\sqrt N\le K s_M/d$, la suma de $(S_N-S_l)(\Psi_l-\Psi_{l-1})$ se paga por $4bN_*\max_u|S_u|\mathbf1_{\mathcal E}$. Como $\Pr(\mathcal E)\le K b/s_m$ resulta $K\ell^{2\epsilon'}(b^2/s_m)(b s_M/d^2)$. Para $S_N\Psi_0$ se usa $2\Psi_0=Z-(e_1-e_0)$ y la media despreciable de $S_N$. Tras centrar $Z$ se trunca sólo $S_N$ al nivel $\ell^{\epsilon'}\sqrt N\,b/d$, dejando un test en las primeras $f$ filas. Se obtiene $K\ell^{\epsilon'}(b s_M/d^2)\mathcal D$. Las excepciones se integran por los topes, los momentos del total de marcas y el grado fijo de la malla. Cabe absorberlas aun con $\mathcal D=0$ pues $b^3s_M/(s_m d^2)\ge 1/s_m^2$. Con $\epsilon'<\epsilon/4$ y la identidad de las dos perturbaciones de [126, (4)] resulta (9).
