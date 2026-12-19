# Revisión independiente de [397] · La columna y la variación cerca del máximo

**Dictamen favorable** para [397, §§1–3](397_columna_y_variacion_cerca_del_maximo_sin_cambiar_de_precio.md) `8f6b800feb3007178d78cc720b7e6c16494e5b6d44c05069acef059800d05453`. La estimación (1) se sigue para un paso interior con los parámetros deterministas de [393], la ley ordinaria y la fase común, uniformemente para $0<c\le c_0<1$. No encuentro una brecha pendiente en esta versión. Para la conclusión basta acoplar cada columna por separado y estimar un mayorante en la ley original antes de seleccionar listas.

## 1. Versiones y dependencia

Las huellas siguientes son prefijos SHA-256.

* Inversión y unidades en [288](288_compacidad_del_campo_con_escala_de_radio_finito.md) `3b68188679ed1aad`, [381](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) `83d506387d026a6a`, [383](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) `e0e5a99d5e110c98`, [386](386_consultas_repetidas_con_precision_y_probabilidad_separadas.md) `a7c3b5e01ffe59ae`. De [288, §2] se utiliza la identidad combinatoria de los dos máximos. De [386, §2] se usa la transformación de las filas. Las estimaciones que justifican su uso cuantitativo aquí son [381, (1)–(2) y §5] y [383, (1)–(2)].
* Escalas y tasa en [393](393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md) `d08bd260af7289fa`, [395](395_comparacion_con_pesos_integrados_en_una_lista_de_intervalos.md) `4edc0e89e65f39ab`, [396](396_una_fila_de_la_hoja_con_tasa_de_potencia_hasta_el_eje.md) `74301b059acbcab3`. El [dictamen de 396](revision_396.md) `f7677c784055a625` es favorable para la misma versión. Uso [396, (1)] como lema, con su $a_1$ ya fijado. Los controles [393, (3)] admiten un paso mínimo $b^8$. El argumento de [396] para una fila común no necesita (1) de la nota revisada, ni ninguna comparación previa de la ley de varias columnas.
* Línea a densidad fija en [N326](../../avances/auditoria_kpz/lecturas/separacion_airy.md) `1fe42614bd6b9606`, [N328](../../avances/auditoria_kpz/lecturas/disjuntas.md) `fd20862db06b1671`, [N343](../../avances/auditoria_kpz/lecturas/revisar_separacion_airy.md) `e5124d2977ac5729`, [N350](../../avances/auditoria_kpz/lecturas/revisar_potencia_campo.md) `c8e53f5e4572e34e`. Cotejé LT1–4, LY1–4 y LW4 en la tabla de dependencias tanto en la versión citada, `91d9639fcf0bcb80`, como en [el corte posterior](../../avances/auditoria_kpz/DEPENDENCIAS.md) `24a08ffbf4a49ef5`. Siguen verificadas. N350 §1 contiene la idea de obtener primero la fila y girar. Aquí se comprueba de nuevo el costo en unidades reducidas. Se usa (Celda-Airy) de N326 §§2–5 con la vía de N328 §4 para (Tres). N343, en §§2–5, verifica los parámetros y las ramas de la estimación. Su §5.1 tomaba como dato un teorema externo para tres geodésicas. La variante de N328 §4 cubre directamente las dos desigualdades estrictas requeridas. No hay dependencia de una tasa de OSBD para muchas filas.

## 2. La inversión con redondeo

Pongo $X=u/w^{2/3}$, $Y=y_i/w^{2/3}$, $S=wK$, $D_S=\omega S^{2/3}$, $\theta'=\{\theta+Kt\}$. En las unidades de la losa las filas, tras restar el mismo entero, son
$$
 i'=\lfloor\theta'+D_S X\rfloor,\qquad
 j'=\lfloor\theta'+S+D_S Y\rfloor.
$$
Se tiene $S\ge b^{-A_*+200\epsilon}$ y
$$
 |X|\vee|Y|\le3v^{600+400/3},\qquad
 j'-i'\ge S-Cv^{734}S^{2/3}-1 .
$$
Basta exigir $(A_*-200\epsilon)/3>734\epsilon$ con holgura. Se obtiene $j'>i'+1$ y la caja de radio $4v^{734}$, aun con unos pocos desplazamientos de una fila, entra en el rango de [383] para duración uno y horizonte $S$.

Al invertir el tiempo y negar las filas, una lista de cobros que empieza en $i'$ o $i'+1$ y termina en $j'$ o $j'-1$ pasa a empezar en $-j'$ o $-j'+1$ y terminar en $-i'$ o $-i'-1$. Las diferencias entre filas sucesivas siguen siendo cero o uno. Se maximiza sobre la unión de las dos opciones en cada sentido. Se admiten opciones inaccesibles y se puede tomar el piso cero de los dos máximos. Los mismos relojes reflejados sirven en todas las filas, pues a los dos tiempos deterministas no hay marcas casi seguramente. Al aplicar el centro de [381], las primeras alternativas tienen exactamente el mismo avance $j'-i'$ y las segundas tienen avance $j'-i'-1$. Usar el centro de la primera para el máximo añade a la segunda, ya centrada con su propio avance, $p/(\alpha S^{1/3})$ en cada orientación. Su módulo es uniforme al eje. No se invierte el signo del precio.

Con $m=\lfloor-\theta'-S\rfloor$, $\theta''=\{-\theta'-S\}$, las filas de la nueva muestra a $(-Y,-X)$, trasladadas por $m$, valen
$$
 \lfloor-\theta'-S-D_S Y\rfloor,\qquad
 \lfloor-\theta'-D_S X\rfloor .
$$
Cada una es la fila deseada o su vecina de índice menor, pues $\lfloor a\rfloor+\lfloor-a\rfloor$ vale cero o $-1$. Esto incluye las abscisas sobre las fronteras y requiere una sola traslación entera para toda la columna. Los cambios de las primeras opciones por los máximos y los cambios de filas se pagan a distancias de a lo sumo $3/D_S$. En [383, (1)] se toma diferencia temporal cero y exponente auxiliar $1/1000$. La parte fluctuante cuesta $C_q v^C S^{-0.999/3}$ en la norma $q$ del supremo. Para la forma, [383, (2)] da $C v^{734} S^{-2/3}$. Con la corrección del centro se reproduce la cota de §1 y sólo se multiplica por $w^{1/3}\le1$ al volver. Es un control simultáneo, sin sumar en una cantidad de filas que crezca con $K$. Por Markov a umbral $b^3$ se obtiene cualquier fallo $O_N(b^N)$ aumentando $A_*$. La falta de acceso en la ventana cuesta $C\exp(-d_0M^2S)$, absorbible uniformemente. La comparación en norma usa piso hasta este punto.

Como control auxiliar, verifiqué en memoria las dos alternativas de la inversión en las 82 072 palabras de longitud de cero a seis sobre las filas $0,\dots,k$ para $k=2,\dots,5$. Comprobé también el signo del error de ambos pisos en 1 166 886 casos racionales con fronteras incluidas. La prueba uniforme es la biyección y el cálculo anterior.

## 3. De la fila a la columna completa

El [lema 10.2 de Dauvergne, Ortmann y Virág, v7](https://arxiv.org/pdf/1812.00309v7#page=54) da inversión de tiempo con negación e intercambio de extremos y la escala de las hojas como leyes de funciones. Por tanto la columna de referencia tiene conjuntamente en $u$ la ley de la fila desde $-Y$ hacia $-X$ a duración uno multiplicada por $w^{1/3}$.

Una subdivisión de $[-3L,3L]$ con $\lceil6L/b^8\rceil$ espacios contiene a lo sumo $b^{-10}$ nodos para $600\epsilon<2$ y $b$ pequeño. Tanto el número de consultas como las posiciones reescaladas caben en $U=b^{-D}$ con $D>10$, $\epsilon$ pequeño. Son deterministas y se permite repetir filas. Para pedir fallo $O_N(b^N)$ basta $D>N+3$ además y $A_*>Da_1+200\epsilon$. Así $S\ge U^{a_1}$.

En el espacio finito de respuestas con distancia $\rho(x,y)=1\wedge\|x-y\|_\infty$, toda función 1-Lipschitz para $\rho$ y anclada en cero tiene módulo a lo sumo uno y es 1-Lipschitz para la norma máxima. La dualidad de transporte aplicada a [396, (1)] da costo esperado para $\rho$ de a lo sumo $C b^D$. No hace falta una constante dependiente de la dimensión. Para $b<1$ la probabilidad de superar $b^3$ es a lo sumo $C b^{D-3}$. Se conservan las leyes completas al desintegrar los relojes reflejados y la referencia sobre los respectivos vectores finitos. Se puede volver a los relojes originales por la misma inversión. Los espacios de procesos puntuales por fila y de funciones continuas con convergencia local uniforme admiten esas leyes condicionales. El producto con el pasado conserva su ley conjunta, incluidas las otras filas de $H$.

Se suman por separado el error de inversión, el de transporte y los dos módulos entre nodos para las columnas en coordenadas totales. En [393, (3)] se usa $b^8$ en lugar del mínimo ordinario $b^{0.998}$. Resulta $C v^C b^{3.996}\le b^3$ para $\epsilon$ pequeño, aumentando $A_*$ para el término microscópico. No hace falta interpolar el escalonado. Esto prueba (2) a cada orden fijado previamente. Pedir un orden mayor puede cambiar el acoplamiento y la potencia de horizonte. Se mantiene la uniformidad en dirección y fase deterministas.

## 4. Alcance y potencias de (3)

En N326 §2 el parámetro de celda se llama $q$. En [397] es $Q$, distinto de la escala de localización de [393]. El contacto se pide con la espiga menor en la celda derecha, con el valor anclado en su extremo izquierdo $z$. El destino de la columna independiente puede ser cualquier posición determinista en $[-V,V]$. Se permiten $s,w\in[V^{-1},1]$ sin imponer que sumen uno. La cota vale para cada elección determinista de orígenes, destino y celda con constantes uniformes. No es una probabilidad para la unión sobre todos esos parámetros. La condición de N326 es $0<Q\le V^{-B_0}$ con $B_0$ suficientemente grande, $\log(1/Q)\le V$ y $4Q^{0.39}<V^{-30}$. No se exige separación cuantitativa entre las dos espigas. Con empate la desigualdad estricta es imposible.

Verifiqué la precisión de §2 en la versión final. Las dos derivas pertenecen a **un mismo horizonte estacionario** inicialmente independiente de las losas. En el [teorema 2.1 de Busani, Seppäläinen y Sorensen, v8](https://arxiv.org/pdf/2203.13242v8#page=7) la invariancia es conjunta después de anclar. La [definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242v8#page=63) a parámetros $\pm V^4/2$ da, salvo constantes, $C_1$ y $C_1+\sup_{u\le\cdot}(C_2-C_1)(u)$ con $C_1,C_2$ brownianos independientes de varianza dos y las derivas indicadas. La espiga $x_-=x_i-s^{2/3}\lceil V^6/s^{2/3}\rceil$ está a la distancia indicada y tiene coordenada relativa negativa entera. Completar cuadrados centra las entradas de deriva $a$ en $u+as/2$. El corrimiento tiene módulo al menos $V^3/2$ frente al error $V^2$ de N326 §3.1 y está muy por debajo de la distancia a $x_-$. Esto da en la ventana el orden de incrementos $H_-\preceq h_-\preceq H_i\preceq H_j\preceq h_+$ con la excepción de esa fuente. La ley conjunta estacionaria se usa tras pasar a condiciones necesarias y soltar ese orden.

**Coincidencia.** Escribo $R_*=V^{-30}$, $A_0=Q^{0.49}$, $\delta=Q^{0.39}$. Si el perfil inferior y $H_i$ coinciden en incrementos desde $z-\delta$ hasta $z$, el récord de $C_2-C_1$ se retiene sólo en ese tramo. El ancla en $z$ mantiene decreciente la condición de contacto al liberar la columna. El nuevo anclaje de la rama exterior se hace después. Reanclados en $z-\delta$, los incrementos del horizonte superior a su izquierda sólo leen los incrementos anteriores de $C_1,C_2$, pues se cancela el nivel común en los dos supremos corridos. Con los incrementos libres de la columna, y a extremos originales fijados, los tres tramos del mayorante tienen los costos de N326 §3.2. El producto es a lo sumo
$$
 C(A_0/\sqrt\delta)^3
 (A_0/\sqrt{R_*})
 (V^6\sqrt\delta/\sqrt{R_*-\delta})
 \le C V^{36}Q^{1.57}.
$$
Se empleó $4\delta<R_*$ y $4\cdot0.49-0.39=1.57$. Retener el récord anterior a $z-\delta$ habría impedido esta multiplicación.

**Dos variaciones.** En la rama complementaria quedan dos cuadrángulos estrictos para los orígenes $x_-,x_i,x_j$ y destinos $z-\delta,z,z+Q$. Tras invertir y centrar la hoja, los radios en N328 §4 son $h_0=\delta s^{-2/3}$ y $v_0\le C V^{20/3}$ con $v_0\ge1$. La cota (D) aplicada a (Estricto) da
$$
 C v_0^3 h_0^{1.49}
 \le C V^{20}s^{-149/150}\delta^{1.49}
 \le C V^{21}\delta^{1.49}.
$$
El paso por el modelo browniano auxiliar mantiene esos radios fijos mientras se toma el límite. Hay un abierto para las dos desigualdades estrictas y un cerrado para el déficit pequeño. No se usa uniformidad de convergencia en los radios ni una identificación de todas las geodésicas del paisaje extendido.

En cada anillo izquierdo $J$ se conserva la prueba de variación en él y en la celda derecha. Al fijar ambas curvas en esos intervalos y el exterior de la zona libre, el evento de variación tiene versión creciente en la primera curva libre del pasado por los máximos corridos en los dos sentidos del [teorema 14.2 de Dauvergne y Virág, v4](https://arxiv.org/pdf/2104.08210v4#page=108). Para un origen positivo real se usa la unión de pruebas de incremento estricto para racionales crecientes, por cruce y continuidad. En la otra orientación se refleja el mismo ensamble. El ancla $z$ está fija y la prueba del techo es decreciente. La asociación se aplica bajo la ley con barrera y la dominación por la prueba de puentes libres sólo al factor decreciente. La cota geométrica de los dos cuadrángulos se usa al integrar de vuelta, nunca como probabilidad condicional dada esa información.

Para controlar la ganancia de contacto revisé también los anillos muy pequeños. Con $J=[z-2r,z-r]$, el producto de los tres costos de reflexión para la suma de puentes libres de varianza cuatro se acota por $C V^C$ multiplicado por el producto de
$$
 \frac{\sqrt r+A_0}{\sqrt{R_*}},
 \qquad 1\wedge\frac{(\sqrt r+A_0)A_0}{r},
 \qquad \frac{A_0}{\sqrt{R_*}}.
$$
Se imponen los módulos sólo en las puntas ya fijadas. Para $r\ge A_0^2$ se cancela $\sqrt r$ y para $r<A_0^2$ se usa uno en el centro. En el intervalo final de largo entre $Q$ y $2Q$ sólo quedan las dos piezas exteriores y $\sqrt{2Q}\le\sqrt2 A_0$. En todos los casos se paga $C V^C A_0^2$ incluyendo $R_*^{-1}$. Los anillos cuestan $O(1+\log(1/Q))=O(V)$, y $2\cdot0.49+0.39\cdot1.49=1.5611$. Ambas ramas admiten el exponente $1.55$, por ejemplo con prefactor $C V^{80}$ por las cotas de N343 §§4–5 con la misma potencia geométrica de N328. La excepción $O_m(V^{-m})$ se conserva a cada orden fijo. El exponente del prefactor es independiente de la potencia negativa elegida para $Q$.

## 5. Mayorante medible y suma

Una cobertura explícita empieza en $-2L$ con paso $r_0$ hasta el último punto de malla $\le2L$, tomando celdas cerradas de longitud $Q=(C_0+2)r_0$. El punto de malla inmediatamente anterior o igual a la izquierda del intervalo testigo da una celda que lo contiene. Los extremos y las ventanas de radio $V^{-30}$ correspondientes están en $[-3L,3L]$ para $b$ pequeño. Por cruce, al ampliar el intervalo se conserva la variación estricta. La descomposición
$$
 H_k-H_1=(H_k-H_i)+(H_i-H_1)
$$
es suma de funciones no decrecientes. En al menos un sumando el incremento es estricto. Para cada celda $[a,a+Q]$ e índice $i$, pongo por tanto dos eventos, cada uno con los dos requisitos de su fila.

| Incremento estricto en la celda | Requisito de altura |
|---|---|
| $H_k-H_i$ | $H_i(a)+G_i(a)\ge m_i-11\beta$ |
| $H_i-H_1$ | $H_i(a+Q)+G_i(a+Q)\ge m_i-11\beta$ |

Su unión, más los fallos de acceso y módulo, mayora $\mathcal B$. En efecto, por [393, (3)] el costo de trasladar desde cualquier punto de la celda al extremo indicado es a lo sumo $C v^C Q^{0.4995}=o(\beta)$ ya que
$$
 0.974\cdot0.4995-0.485=0.001513>0.
$$
Basta tomar supremo en esta desigualdad, aun si el escalonado impidiera alcanzar el valor buscado. Las pruebas son medibles. El supremo $m_i$ se lee en las celdas de la fase con origen accesible, casi seguramente finitas para cada destino por [381, §1]. Se usan puntos densos y extremos con su convención real. Los fallos se pueden incluir por los mayorantes de [383]. No hace falta decidir mediblemente un intervalo testigo.

Para cada $i$ se agrupan las celdas y se aplica (2) una sola vez. En el acierto, para el extremo $z$ usado y $|u-z|\le V^{-30}$,
$$
 H_i(u)-H_i(z)+G^R(u)-G^R(z)
 \le m_i-H_i(z)-G_i(z)+2Cb^3
 \le11\beta+2Cb^3.
$$
Aquí el máximo sigue siendo el original. No se cambia por el máximo de una columna acoplada fuera de la ventana. Como $0.485-0.974\cdot0.49=0.00774>0$, el techo entra en (3) con una constante fija. En la segunda fila se refleja el espacio de ambas losas de referencia por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108). La celda pasa a $[-a-Q,-a]$, $-x_i$ es el origen menor y el incremento de $H_1(-\cdot)-H_i(-\cdot)$ es el de $H_i-H_1$ antes de reflejar. No se ha supuesto reflexión espacial aislada de OSBD.

Finalmente $s,w\ge v^{-200}\ge V^{-1}$, $3L\le V$ para $v$ grande. Basta tomar $610\epsilon B_0<0.974$ y $30\cdot610\epsilon<0.39\cdot0.974$ además de los márgenes anteriores. A $\epsilon>0$ fijo, $\log(1/Q)\le V$ para $b$ pequeño. Uniendo sobre ambas orientaciones, $k\le v$ y $O(1+L/r_0)$ celdas, el término principal es a lo sumo
$$
 C vL V^{80}r_0^{0.55}=C v^{49401}r_0^{0.55}
$$
con la elección ilustrativa anterior. La excepción sumada es $O_m(b^{610m\epsilon-601\epsilon-0.974})$. Se puede elegir $m$ después de $\epsilon$ y del orden de fallo buscado. A continuación se ajustan $D,A_*$ para los costos de las columnas y los controles físicos. Esto da (1) sin condicionar en una lista ni pagar su cardinalidad. No se concluye un acoplamiento simultáneo de todas las columnas con un único paisaje, ni una estimación para parámetros macroscópicos elegidos observando el campo.
