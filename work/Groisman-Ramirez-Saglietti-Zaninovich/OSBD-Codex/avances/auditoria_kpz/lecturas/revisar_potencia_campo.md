# N348 · Revisión adversarial de la tasa de potencia para el campo

15 de diciembre de 2026. Versión examinada [N348](../alternativas/potencia_campo.md), líneas 1–299. Uso los nombres de parámetros de esa versión. La propuesta alternativa de §1 se puede leer por separado.

**Dictamen.** Favorable desde los resultados anteriores indicados en §10. Encontré márgenes positivos para la lista creciente, tanto en los costos anteriores a desarrollar por listas como en la suma después de los cortes. El cambio de ley sobre un ensamble común se hace para cada conjunto de a lo sumo tres índices y cada lista determinista. No hay un pago de aceptación ni una caja nueva por cada una de las $k$ consultas. El paso al campo usa la independencia en ambas leyes de las hojas de intervalos de interiores disjuntos, sin suponer tal independencia para el campo entero condicionado en las matrices.

Se obtiene una potencia de existencia para cada $p$ y compacto interior, con relojes ordinarios, precio determinista en un compacto interior y fase común determinista. La uniformidad en precio y fase es exterior. La tasa en norma de supremo es para la interpolación y para los valores con $H^+$ antes de centrar en el acoplamiento. Con $-\infty$ sin acceso hay que restringir la comparación al acceso. No se identifica aquí una potencia óptima.

## 1. Variante para transferir la columna sin N321 ni cambio de precio en la reflexión

### 1.1. Probar primero una hoja con un solo origen

En N348, para cualquier lista con $x_1=\cdots=x_k$, incluso si sus destinos difieren, $H_i=H$ exactamente y $\mathcal B$ es vacío. En esa lista N348 §§2–8 funciona omitiendo íntegramente la tercera estimación de §2, N340 §4, la representación de otras abscisas y la aproximación por (Corridos). En §6 no hay error. El máximo grueso, la exploración y el test de salida siguen dependiendo de los destinos correspondientes. La derivada completa se lee en el mismo $H$ y en el futuro como en §5. En particular basta probar el resultado especial con $x_i=0$ para todos los índices. El resto de esta lectura verifica las partes de la prueba que utiliza este primer paso.

Hay por ello constantes $C,a_1,U_0$ tales que para $S\ge U^{a_1}$, $U\ge U_0$, toda lista determinista de $m\le U$ destinos $|d_j|\le U$ satisface
$$
 d_{\rm BL}\big((X_S(d_j))_j,(\mathfrak A(d_j))_j\big)\le C/U .
 \tag{Origen}
$$
Aquí $X_S$ es la semilla con piso a precio $r$, fase cero, fila de inicio cero, normalizada a tiempo uno. $\mathfrak A$ es la primera línea **parabólica** del ensamble de Airy y la distancia es entre las leyes en norma máxima. Esta afirmación admite posiciones crecientes y no precisa una cota sobre ortantes inferiores. Los parámetros internos de la prueba de (Origen) ya se fijaron al determinar $a_1$.

### 1.2. Inversión a precio fijo

Para la aplicación a muchos orígenes, sean $w=1-t\ge\gamma$, $S=wT$, $|z|\le3L$ y $J_z=[z-V^{-30},z+V^{-30}]$. Sea $p(u)$ la fila física de entrada en $u$, $j$ la de salida en $y$, $|y|\le v$. En las coordenadas de la semilla después de reflejar las filas y el tiempo y trasladar la fuente $-j$ a cero, ponemos
$$
 d(u)=\frac{j-p(u)-cS}{\tau S^{2/3}}
       =\frac{y-u}{w^{2/3}}+O(S^{-2/3}).
 \tag{Fila}
$$
La fila de llegada de la semilla es exactamente $j-p(u)$. Aquí $c=v_{\rm forma}'(r)$ y no se ha sustituido el precio. La igualdad con error se sigue de tomar ambos pisos con la misma fase y de $\tau$ separada de cero. En particular $|d(u)|\le C v^{600+400/3}\le v^{735}$ para $v$ suficientemente grande.

Para $A_*$ grande $j-p(u)>1$, pues $c$ tiene un piso positivo y $v^{735}=o(S^{1/3})$. Usando los mismos relojes reflejados para todas las posiciones, en cualquier malla determinista de $O(\ell^{-8})$ puntos de $J_z$ tenemos
$$
 \max_u|G(u)-w^{1/3} X_S(d(u))|\le \ell^3
 \tag{Vecinos}
$$
salvo costo $\le C_N\ell^N$ para cualquier orden fijo $N$ requerido. En efecto [60, (Reflejar), líneas 158–166](../prueba/60_compacidad.md) identifica el máximo entre la salida $j$ y su vecina $j-1$ con el máximo entre las salidas $-p(u)$ y $-p(u)-1$ en las filas reflejadas. Se usa el mismo centrado en los dos máximos porque el desplazamiento de la primera opción es $j-p(u)$ en ambas orientaciones. Cada diferencia respecto de la primera opción se paga con un incremento espacial de una fila de salida y $|r|/(\sigma S^{1/3})$ en las unidades del tramo.

Para cuantificarlo se puede usar (Módulo) de N340 §3.1 en cartas fijas solapadas. En unidades de duración uno el costo en cada orientación en cualquier norma fija, con piso, es
$$
 C_p v^C\big(S^{-2(0.499)/3}+S^{-c_*}+S^{-1/3}\big).
$$
Se puede estimar cada pareja de vecinos en su propia carta. El término afín en una fila al volver al centrado original cabe en esta cota. La falta de acceso cuesta $C e^{-c' S}$ por pareja. Markov y la unión sobre la malla dan (Vecinos) al aumentar $A_*$. El núcleo usado en (Origen) permanece al precio $r$. Como en N348 se permiten cartas auxiliares a precio cercano sólo para probar estimaciones de oscilación.

Para la referencia, por intercambio de las coordenadas de la hoja, traslación y reflexión, la ley de $G^R(u)$ es la de $w^{1/3}\mathfrak A((y-u)/w^{2/3})$ conjuntamente en $u$. Usando la misma curva con las posiciones de (Fila), el costo del redondeo es $\le\ell^3$ salvo $C_N\ell^N$. Se aplica el módulo de [DOV v7, proposición 10.5](https://arxiv.org/pdf/1812.00309v7#page=57) al campo compensado, con el precio de restituir la parábola $\le C v^{735}S^{-2/3}$. El logaritmo de $S$ si aparece con $S^{-1/3}$ se absorbe en $S^{-1/4}$, de modo que la conclusión es uniforme en $T\ge\ell^{-A_*}$.

### 1.3. Una rampa en una lista finita

Sea $\Lambda\subset J_z$ una malla determinista de paso a lo sumo $\ell^8$, con $z$ y ambos extremos, de cardinal $\le C\ell^{-8}$. Para el uso concreto la barrera a comparar es
$$
 b(u)=11\beta-H_i(u)+H_i(z).
$$
Se puede usar cualquier constante fija en vez de $11$ y basta que $b$ sea exterior a la columna e independiente de ella, con el módulo fino indicado abajo. Fijados el pasado y la malla, la función
$$
 D_b(X)=\max_{u\in\Lambda}
 \left[w^{1/3}\big(X(d(u))-X(d(z))\big)-b(u)\right]
$$
es $2$-Lipschitz en la norma máxima, incluso si una posición aparece dos veces. Si $G(u)-G(z)\le b(u)$ en toda la ventana, entonces $D_b(X_S)\le2\ell^3$ en (Vecinos). Mayoramos el indicador por la función de $D_b$ igual a uno hasta $2\ell^3$, cero desde $3\ell^3$ y afín en medio. Su norma Lipschitz en la lista es $\le2\ell^{-3}$. Por (Origen) el error al sustituir $X_S$ por $\mathfrak A$ es $\le 2C\ell^{-3}/U$.

Se llega a $G^R(u)-G^R(z)\le b(u)+5\ell^3$ en $\Lambda$ salvo los costos anotados. Las oscilaciones de $H_i,G^R$ a distancia $\ell^8$ en $J_z$ son $\le C v^C\ell^4$ salvo $C_N\ell^N$. Aquí se usa de nuevo el módulo de DOV a tiempos fijos, con $\log(\ell^{-8})\le V$ a $\ell$ pequeño. Esa distancia es menor que el mínimo $q$ de §2 de N348 y requiere aplicar el módulo directamente. Para $\epsilon$ pequeño las dos oscilaciones son $\le\ell^3$, lo que completa la prueba continua con margen $7\ell^3$. No se necesita extender una comparación discreta de OSBD por continuidad.

En suma, para cualquier evento $E$ medible en el pasado, por ejemplo la variación del par de espigas,
$$
\begin{aligned}
 &\mathbb P\big(E,\ G(u)-G(z)\le b(u)\ \forall u\in J_z\big)\\
 &\quad\le\mathbb P\big(E,\ G^R(u)-G^R(z)\le b(u)+7\ell^3\ \forall u\in J_z\big)
 +C_N\ell^N .
\end{aligned}
 \tag{Transferencia}
$$
Se toma $G^R$ independiente del pasado. Se integra la rampa condicional primero y el fallo del módulo del pasado se cobra en su ley original. Para llegar a esta desigualdad se puede excluir la falta de acceso en la ventana por los controles exteriores de N348, o exigir acceso sólo en la malla al formular la implicación inicial. No se ha demostrado una cota uniforme para todas las barreras continuas sin módulo común. La barrera de (Pagar variación) sí queda cubierta.

**Orden de elección.** En la segunda aplicación, fijar $\epsilon$ suficientemente pequeño. Para obtener (Transferencia) a orden $N$ tomar $U=\ell^{-D}$ con
$$
 D>\max\{N+4,\ 9,\ 735\epsilon+1\},\qquad
 A_*>200\epsilon+a_1 D+1.
$$
Así hay espacio para toda la lista y todas sus posiciones y $S\ge\ell^{200\epsilon-A_*}\ge U^{a_1}$. Se aumenta $A_*$ para los otros fallos de (Vecinos), del redondeo y de N348. Para la unión de la §2 de N348 basta aumentar el orden inicial en más de $1+601\epsilon$ por las $\le C v^{601}/r_0$ elecciones. La potencia $a_1$ quedó fijada en el problema de un solo origen, sin esta transferencia. La condición del lema de N326 se preserva porque $11\beta+7\ell^3=O(((C_0+2)r_0)^{0.49})$. Esta vía elimina el uso directo de N321 y de la regularidad Hölder de N245 en (Inversión). No elimina los insumos previos que (Masas) o la curvatura interior requieran en su propia prueba.

## 2. Controles de entrada y uso de N340 §§3–4 en la vía original

### 2.1. Cartas y máximos fuera de la ventana

Los supuestos de [60](../prueba/60_compacidad.md) son (CU), (Momentos-E), la representación ordinaria y que el equilibrio se pueda iniciar independiente de los relojes futuros. (CU) se obtiene al final de [55](../prueba/55_cocientes.md), (Momentos-E) en [61, líneas 5–26](../prueba/61_conversion.md). Por tanto la vía que da $T^{-1/40}$ en 60, líneas 191–196, está disponible aun cuando en 61, línea 52, se enuncie también una tasa menor. Para la fase basta usar la misma traslación fraccionaria de fila en cada argumento y aplicar de nuevo la prueba de (Malla-E) a esa malla. Concatenar y reflejar se hace con tiempos deterministas y filas físicas.

En una carta de horizonte $S$ y tamaño espacial fijo, a tiempo inicial cero y final uno, la suma ponderada de máximos de aristas espaciales hasta la última malla cuesta en norma $p'$
$$
 C_{p'}\sum_{j\ge0}2^{j(0.499+2/p'-1/2)}<\infty
 \qquad (p'>2000).
$$
Las dos coordenadas temporales son vértices de todas las mallas. Por debajo del último paso la interpolación da la misma seminorma, pues la pérdida de una potencia completa de la malla en la pendiente se multiplica por la distancia. El error de la lectura con piso se suma por (Interpolación) de 60. Se puede usar $c_*=1/40$ en (Módulo) de [N340, 56–76](potencia_matriz.md), o disminuirlo. Se conservan todos los órdenes de momentos por aumento de $p'$. Al pedir que la constante aleatoria no supere $v$, las uniones y el orden de fallo $N$ se fijan antes del orden del momento. El exponente de la potencia determinista de $v$ queda independiente de $N$ y de $1/\epsilon$.

En una caja de radio $4L$ a duración $w\ge\gamma$ hay $O((1+L w^{-2/3})^2)$ cartas de tamaño fijo en escala $w$. Centrar cada una en filas $p_0,j_0$ y usar $v_{\rm forma}'(r_*)=(j_0-p_0)/(Tw)$ cuesta
$$
 |r_*-r|\le C\big((1+L)w^{-1}T^{-1/3}+(Tw)^{-1}\big).
$$
Se usa la inversa Lipschitz de (CU). Las constantes de [74, líneas 5–20](../prueba/74_osbd.md) y la comparabilidad de $\tau,\sigma$ y sus inversas en una ampliación compacta permiten medir la caja en las nuevas unidades. La corrección al retornar a $r$ en el centro es de segundo orden a lo sumo $C Tw|r-r_*|^2$ antes de normalizar. En diferencias se usa $|r-r_*|$ por la diferencia de desplazamientos en filas. La corrección de una fila cuenta aun si la distancia macroscópica es arbitrariamente pequeña. Las cotas de N348, líneas 57 y 66, valen con potencias fijas. En la pareja $(x_i,y_i)$ el término parabólico es $\le C v^2/\gamma\le C v^{202}$.

El control sobre todo un semieje se obtiene de (Tramo) de 60 a la duración de la losa, con uno de los pesos centrado cerca de una coordenada fija. Se puede elegir grande la constante del descuento antes de convertir unidades. Cuando la coordenada final recorre la recta sirven también las ventanas de [N326, líneas 241–264](separacion_airy.md) con umbrales $v(1+|j|)^{1/4}$. La suma sobre $j\in\mathbb Z$ de los fallos es rápida por momentos. Para $R$ se usa la parábola y [DOV v7, lema 10.2 y proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) tras reescalar la duración a uno.

Los descuentos en $H_i,G_i$ de al menos $8|x-x_i|,8|z-y_i|$ absorben tanto $C v(1+|z|)^{1/4}$ de la losa breve como $C v^{300}$ del competidor $x=z=y_i$ al salir de la caja de radio $L/2$. En el centro la unión sobre $O(1+L/\ell)$ ventanas finales cuesta una potencia fija de $\ell^{-1}$ y el piso diagonal usa (Puente-E) y el acceso. Para $|z|\le L$ y $|x-z|\ge q$ en la caja doble, $q/\sqrt\ell=\ell^{0.498}$ domina $C v^C\sqrt q=C v^C\ell^{0.499}$ y $C v\sqrt\ell$ si $\epsilon$ es pequeño. Sumando las oscilaciones de $H_i$ en intervalos de tamaño $q$ se mantiene el descuento frente a la diagonal. Fuera de la caja doble ya se tiene $8L/\sqrt\ell$ frente a costos $C v^C$. Se obtienen localización y error $\le\alpha$. El $-\infty$ permanece en las composiciones, con un competidor finito en los sucesos buenos.

### 2.2. Inversión original y potencia de la columna

En la vía de N340 §§4.1–4.2 se piden sólo los rectángulos inferiores de [N321, líneas 7–33 y 336–343](mejora_semilla.md). Se usa $\theta=0$ y el precio $r_*$ de la pareja $p(z),j$ en la carta reflejada, en el compacto ampliado. A diferencia de (Fila), ahora el destino ancla está exactamente en cero y los otros en
$$
 u'=(p(z)-p(u))/(\tau_* S^{2/3}),\qquad
 |u'|\le C(V^{-30}w^{-2/3}+S^{-2/3}).
$$
Estos destinos caben en un compacto fijo. El máximo con la fila vecina cuesta una potencia por (Módulo) en ambas orientaciones. Al corregir el precio, la contribución a $G(u)-G(z)$ es
$$
 \frac{(r_*-r)(p(u)-p(z))}{\sigma T^{1/3}} .
$$
El signo positivo se debe a que en la diferencia el avance $j-p(u)$ se reduce en $p(u)-p(z)$. Por [N245, (Tasas-interiores), líneas 5–19 y 114–148](../alternativas/potencia.md) la expansión de la inversa local tiene resto $O(|\Delta c|^{1+\kappa})$ con algún $\kappa>0$, y los cambios de unidades tienden a uno a tasa de potencia. Esto último no se deduce del módulo de Dini de 55 por sí solo. Como $\Delta c=\tau(y_i-z)/(wT^{1/3})+O(1/S)$ y $\tau^2=2\sigma v_{\rm forma}''(r)$, se obtiene la deriva $2(y_i-z)(u-z)/w$ al volver a las unidades dadas, salvo $C v^C T^{-\kappa'}$ con $\kappa'>0$. Es la deriva correcta para restaurar la parábola de la columna.

En un intervalo semiabierto $(a,b]$ para la altura de la semilla reflejada en cero se usan las desigualdades de los otros destinos con ancla $b$. Restar dos rectángulos inferiores da exactamente la restricción del ancla al intervalo, aunque la lista la repita. La pérdida al restituir el ancla verdadera en Airy es $\le b-a$. Se pagan $O(\ell^{-4})$ intervalos de ancho $\ell^3$ dentro de un radio $O(\ell^{-1})$. Los momentos y el acceso controlan el complemento y $O(\ell^{-4}S^{-\rho})$ es absorbible antes de cualquier unión polinómica fija aumentando $A_*$. En la ley de referencia la variación en las posiciones se paga por el módulo espacial tras tomar la misma curva. En OSBD la prueba sobre una lista numerable densa con extremos se extiende por la continuidad a derecha en cada celda de entrada, incluyendo la última punta. Los anclajes y niveles son deterministas al fijar el pasado. No se reclama una comparación conjunta de varias columnas. Esta prueba de N340 cubre barreras continuas generales. La variante de §1 cubre lo efectivamente usado por N348.

## 3. Separación de Airy y costo global de la variación

Para N348 se pone $Q=(C_0+2)r_0$ en lugar de la variable $q$ de [N326, líneas 27–208](separacion_airy.md). El requisito $Q\le V^{-B_0}$ se satisface con $610 B_0\epsilon<0.974$ estrictamente. También $\log(1/Q)\le V$, $4Q^{0.39}<V^{-30}$, $s,w\ge V^{-1}$ y las posiciones usadas son de módulo $\le V$. Las constantes de longitud, en particular $C_0$ para $M=12000$, han de fijarse antes. La doble comparación se hace a $|z|\le3L$. Si varía $H_k-H_1$ varía $H_k-H_i$ o $H_i-H_1$ por cruce. En el segundo caso se usa la punta derecha y se refleja la coordenada espacial en ambas losas de referencia. El paso de $10\beta$ a $11\beta$ usa el módulo a distancia $Q$. Con cualquiera de las dos transferencias de columna el umbral es $O(Q^{0.49})$ ya que $0.974\cdot0.49=0.47726<0.485$.

Revisé los dos mecanismos que producen (Celda-Airy), en especial el uso de una doble variación en una hoja que posteriormente se condiciona.

* En las líneas 59–79 de N326 se toman parámetros $\pm V^4/2$ en [Busani, Seppäläinen y Sorensen v8, teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7) y [definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242v8#page=63). Las derivas son $\pm V^4$ y la varianza de cada browniano es dos. El supremo en el segundo perfil se toma hacia el pasado espacial. La ley conjunta de incrementos se usa después de retirar la condición de localización de los orígenes. En los dos destinos extremos la deriva desplaza el centro por al menos $V^3/2$ y la localización cuesta radio $V^2$, dejando el margen requerido respecto de las espigas de módulo $\le V$ y de la espiga lejana a distancia de orden $V^6$.
* En la coincidencia se condiciona en la segunda línea y el exterior de la columna de referencia, incluidos el centro y los dos extremos de las cuerdas. El contacto anclado en el centro es decreciente y el orden exigido por Gibbs es creciente. Los puentes libres son un mayorante en probabilidad de esa prueba. En las mitades interiores el cociente de densidades frente a dos brownianos con derivas de las cuerdas es a lo sumo dos en total. Sólo entonces se traslada el ancla en el tercer tramo. Los incrementos del segundo perfil antes de $z-Q^{0.39}$ son funciones de los incrementos anteriores de los dos brownianos de la representación. El evento de récord se conserva únicamente desde $z-Q^{0.39}$ hasta $z$. Ello permite multiplicar los tres costos. El exponente es $3(0.49-0.39/2)+0.49+0.39/2=1.57$. Las derivas quedan acotadas a duración uno porque $V^6\sqrt{V^{-30}}<1$.
* Para la doble variación se usan los dos cuadrángulos estrictos de tres espigas deterministas. [N328, líneas 71–103](disjuntas.md) cubre exactamente esta formulación después de intercambiar orígenes y destinos y reescalar. El radio corto es $Q^{0.39}s^{-2/3}$ y el largo a lo sumo $C V^{20/3}$. La probabilidad cuesta $\le C V^{21}Q^{0.39\cdot1.49}$. No se requiere atribuir a ASV la validez de cada una de las fórmulas discutidas en N328. El pago se hace para el evento sin condicionar.
* Al fijar los dos intervalos $I,J$ y las líneas inferiores, el evento de aumento estricto del máximo corrido es creciente en la primera curva libre. Para un par de puntos interiores del intervalo el candidato de aumento queda fijo y el máximo anterior sólo puede disminuir al aumentar la primera curva. [DV v4, (14.3)](https://arxiv.org/pdf/2104.08210v4#page=108) permite tomar el límite inferior de los eventos en profundidades crecientes para puntos y origen racionales, por estabilización. Para orígenes positivos reales sirve la unión creciente desde abajo por cruce y continuidad. El sentido reflejado conserva la monotonía respecto de los niveles libres en el **mismo** ensamble. La prueba de contacto es decreciente en las dos curvas libres. La asociación del producto de los puentes condicionados se obtiene truncando cada malla por restricciones inferiores sobre la densidad de núcleos gaussianos consecutivos, y pasando a trayectorias como en la línea 184 de N326. Condicionar en una restricción creciente domina al puente libre. El producto de probabilidades de contacto en los tramos libres, calculado con puentes de varianza cuatro, es $\le C V^C Q^{0.98}$ también cuando $b<Q^{0.98}$, al descartar el tramo central en ese caso. Los controles de incrementos usados aquí son sobre extremos fijados. Se llega a $0.39\cdot1.49+0.98=1.5611$ antes del margen hasta $1.55$.

En particular basta una unión sobre dos extremos por índice y $O(1+L/r_0)$ celdas. La pérdida por la malla espacial baja la potencia de $r_0$ de $1.55$ a $0.55$. Los índices multiplican por $k\le v$. La estimación resultante de $\mathcal B$ es para la ley original, sin seleccionar todavía una lista.

## 4. Taylor, pesos y exploración cuando $k$ crece

### 4.1. El ancla común

La malla $\mathcal N$ de la línea 72 de N348 se fija para toda la lista, independientemente de las marcas y de la losa central. El máximo en la red aproxima cada supremo a error $\beta$ incluso si el supremo no se alcanza, porque hay puntos arbitrariamente próximos en valor y basta el módulo en el radio $r_0$. Los márgenes exactos para las dos mallas son
$$
 0.992\cdot0.499-0.494=0.001008,\qquad
 0.974\cdot0.499-0.485=0.001026 .
$$
Se exige $C\epsilon$ por debajo de ambos en los prefactores de oscilación. Las alturas del ancla no se recortan en los sucesos buenos si $C\epsilon<1$ para sus prefactores. Así se tiene $|X_i-b_i|\le\alpha+\beta<B$. Los errores rápidos por los máximos simultáneos permiten completar por cero el vector si es necesario al evaluar un test. Para la identidad de indicadores se conserva siempre el crudo. Si $X_i=-\infty$, el desplazamiento recortado es $-B$.

En la convolución por producto, el costo de alisar en norma máxima es $1/v$ al comienzo y al final, aunque $k$ crezca. Las normas integrales de las derivadas son $\le C_p v^p$ por multiíndice, incluso con repeticiones, porque las demás coordenadas integran uno. El resto en ambas leyes es $\le C v^8\beta^4$ por las $k^4$ entradas del tensor de cuarto orden. Cada coeficiente $\psi$ de grado $p$ cumple $\|\psi\|_\infty\le C v^p$, $\operatorname{Lip}(\psi)\le C k v^{p+1}$. Se mantienen las pruebas en todo el vector para los coeficientes. Hay $O(k^3)$ monomios y a lo sumo siete términos con indicador en cada uno.

Para recortar a $[-B,B]$ se integra la derivada $m(a-b)^{m-1}$ desde el desplazamiento recortado hasta $B$. Esto da la identidad de N348, líneas 98–104, también en la parte negativa para $m$ par. El rango $[-R_0,R_0]$ contiene $[b-B,b+B]$. Cada factor integrado en módulo da $2B^m$, de donde $\int |W|=2^{|S|}B^p$. El signo de $W$ no es constante en general. El término sin indicadores y el término de grado cero son comunes y se cancelan en esperanza.

### 4.2. Muchas marcas

En una posición sin marca el tramo siguiente de longitud $h'$ tiene margen por $\alpha=o(\eta)$ y la oscilación $o(\eta)$. Todo tramo omitido por salto pertenece a $C$. Esto justifica la reducción a $z\in C$ en la lista verdadera, también en el borde final. Con cero marcas el indicador es uno en los controles y el término correspondiente se cancela salvo su error de fallo. Con más de $M$ marcas sólo interesa el suceso de aceptación simultánea, que implica $m_i\le a_i+\alpha$ para todos los índices de $S$ salvo fallo rápido.

Una etiqueta tiene más de $4000$ marcas separadas por $r_0$, porque $|S|\le3$ y los saltos valen al menos $r_0$. Fijemos etiqueta y clase módulo cuatro de las celdas de ancho $p_0=r_0/4$ de [N340, líneas 187–222](potencia_matriz.md). Se intersecta la **celda puntuada** con $[-L,L]$, conservando la celda triple completa para el puente. Las triples de una clase son disjuntas. Se remuestrea únicamente $H_i$, dada su segunda línea y demás exterior y dada la columna independiente. La combinación gaussiana
$$
 Z=\tfrac12(H_i(u_1)-H_i(u_0)+H_i(u_2)-H_i(u_3))
$$
tiene, bajo el puente libre, media cero, varianza $p_0$ y covarianza con $H_i$ igual a $p_0$ por la función de meseta de N340. En efecto los incrementos exteriores de la triple aparecen con signos opuestos y la combinación es independiente del incremento total. Fijado el residuo, el orden trunca $Z$ sólo por abajo. La puntuación central es una constante más $Z$. Los residuos de todas las triples pueden fijarse sin romper la independencia condicional de esos escalares.

Al contar coincidencias en la banda de ancho $\eta+\alpha$ se exige además $|Z|\le D\sqrt{p_0}$ con $D\le\ell^{-0.001}$. El costo de violar esta última cota se paga en la ley original, fuera de la estimación de independencia. Si $Q_j$ es la probabilidad de esa banda restringida y $P_j$ la del exceso sin restricción, cancelar la normalización del truncamiento y usar la razón de riesgo de la normal da
$$
 Q_j\le C(1+D)(\eta+\alpha)p_0^{-1/2}P_j
 \le C\ell^{0.494-0.487-0.001}P_j=C\ell^{0.006}P_j.
$$
La razón se usa sólo si la banda es posible, de modo que su techo estandarizado es $\le D+(\eta+\alpha)p_0^{-1/2}$. La cota para la cola completa no requiere excluir excesos muy grandes. La unión sobre subconjuntos de mil éxitos y ningún exceso da $C\ell^6$ por la cota uniforme de $u^{1000}e^{-u}$ con $u=\sum_jP_j$. No hay costo adicional por el cardinal de la malla. La clase y la etiqueta se eligen por unión finita. Aun rebajando a $\ell^5$, el volumen de niveles $\le C\ell^{-3}$ deja $C v^C\ell^2$.

Con $m$ marcas, los nodos estrictamente entre una marca y el siguiente salto no se visitan. En su ventana extendida a lo sumo diez nodos visitados quedan cerca de los bordes. La unión de ventanas tiene longitud total $\le m(r_0+9h')\le 2mr_0$ a $\ell$ pequeño. La red gruesa, con paso $\ge r_0/2$, añade a lo sumo $5m$ nodos. Se cuentan incluso los bordes para una cota superior. Esto controla el número de alturas que necesitarán códigos sin suponer que $r_0/h'$ sea acotado.

## 5. Información exterior y costo de omitir los incrementos interiores

En cada monomio y conjunto $S$ se fija $i_*\in S$ de forma determinista. Por traslación y escala la primera curva $H$ es la de origen cero de una hoja. [Dauvergne y Virág v4, teorema 14.2, pp. 108–110](https://arxiv.org/pdf/2104.08210v4#page=108) da (14.3) para ambos sentidos usando $A^*(x)=A(-x)$ del mismo ensamble. Al remuestrear una ventana la reconstrucción de los otros orígenes requiere los niveles absolutos, no sólo incrementos. Para un origen positivo racional $a$ y un punto racional $u_0$ anterior a todas las ventanas en las unidades de la hoja, la identidad apropiada es
$$
 S(a,u_0)=\mathbb E A_1(0)+
 \lim_{n\to\infty}\frac1n\sum_{j=1}^n
 \left(S(a,u_0)-S(a,-j)-(-j-a)^2\right).
$$
La fórmula impresa (14.4) usa ambos lados. El [final de la demostración, p. 110](https://arxiv.org/pdf/2104.08210v4#page=110) justifica tomar sólo este lado por mezcla de la curva compensada y el teorema ergódico aplicado a la traslación por menos uno. Se omiten los finitos términos $-j>u_0$ para no consultar el interior. Los demás se leen en (14.3) desde el pasado espacial.

El valor de LPP hasta la línea uno, restado el valor de $A_1$ en el destino, es el supremo corrido de $Y_n-A_1$, donde $Y_n$ ya incluye todas las líneas inferiores que intervienen. El exterior fija $Y_n$, el supremo anterior a $u_0$ y el nivel inicial. Por estabilización sobre racionales, monotonía de los supremos y continuidad de las diferencias límite, la convergencia de (Corridos) de [N340, líneas 281–325](potencia_matriz.md) vale en las posiciones reales. En un tramo exterior $[u,w]$ se toma el límite superior del candidato nuevo en ese tramo. El valor anterior converge y el máximo completo converge, de modo que $M_i(w)=\max(M_i(u),K_i(u,w))$ con $K_i$ exterior, permitido $-\infty$. Este argumento vuelve a funcionar al aproximar un origen real por racionales. Para los orígenes al otro lado se refleja la coordenada, incluido el promedio unilateral. Al fijar niveles de (Corridos) superiores la restricción sobre $H$ sigue siendo inferior.

La fórmula de propagación es una contracción en la entrada desconocida. Copiar el valor de entrada de cada ventana para evaluar $\bar M_i$ produce un déficit no negativo a lo sumo $W_J$, por suma de las variaciones propias en las ventanas. Cada una es acotada por la del par extremo $H_k-H_1$ por cruce, también en orientación decreciente y con orígenes repetidos. El máximo con datos exteriores en los tramos restantes no acumula más error. Los datos que hacen falta para todas las $\bar M_i$ son exteriores y se usan a costo de dimensión cero en las cajas, aun cuando su número crezca. En consecuencia $\|\bar b-b\|_\infty\le W_J\le C_M\beta$ en el control simultáneo. Se pueden usar versiones medibles por máximos sobre densos y límites de sucesiones deterministas.

En la lista verdadera, si $W_J=0$ la localización de los orígenes a distancia $<q$ de cada salida de $C$ da igualdad de las pruebas, ya que esos orígenes pertenecen a la misma ventana. Si $W_J>0$ y $W(b_S,a)\ne0$, toda marca tiene algún testigo $i\in S$ con puntuación al menos $m_i-\beta-B-\eta\ge m_i-4\beta$. Alguna componente con marca contiene variación del par extremo. Así se está en la unión de §3, definida sin depender del vector de niveles ni de la lista. Para una muestra y un vector de niveles hay una sola lista verdadera. En grado al menos dos basta integrar $|W|$ para obtener el factor $C\beta^2$. En grado uno el test de salida sólo observa la curva base y permanece exacto. La diferencia de las derivadas está acotada por $Ckv^2 W_J$ y la integral del peso por $2B$, dando de nuevo $C v^C\beta^2$. En ningún grado se reemplazó $b_S$ en el peso durante esta estimación. Por tanto el costo sumado antes de desarrollar listas es
$$
 C v^C\beta^2 r_0^{0.55}=C v^C\ell^{0.970+0.5357}=C v^C\ell^{1.5057}
$$
más las excepciones rápidas. Elegir un ensamble por $S$ sirve para la ley conjunta original de todas las consultas antes de sumar sobre niveles y listas. No se postula independencia entre las curvas de distintas abscisas.

## 6. Aceptación, conectores y aplicación de (Masas)

### 6.1. Aceptación bajo la ley correcta

Para cada lista determinista, los intervalos $J_j$ tienen longitud $\le C_M r_0$ y normalizada por $s^{2/3}$ tienden a cero porque $0.974-(400/3)\epsilon>0$. [Dauvergne v4, §2, pp. 12–13](https://arxiv.org/pdf/2302.00097v4#page=12) enuncia Gibbs para un intervalo, con varianza dos y restricción inferior de la línea siguiente. Aplicarlo al intervalo que contiene la unión y luego condicionar en los huecos da la independencia de los puentes en la unión determinista. La escala de Airy conserva la varianza por unidad. El futuro permanece independiente.

Verifiqué la especialización de [N328, §§5–6](disjuntas.md) en [N340, líneas 329–345](potencia_matriz.md). Para longitud uno y el puente libre $\nu$ en $[-S_0,S_0]$ de extremos fijos, escribir $N$ para el orden en todo el tramo y $N_0$ para el orden fuera de $(0,1)$. La esperanza del inverso de aceptación interior condicionada en la segunda línea y el exterior largo vale $\nu(N_0)/\nu(N)$. No se la estima en el exterior corto fijo. Con $D,B$ de N340, fijar el residuo de los tramos laterales y levantar ambos niveles internos en $D$ preserva sus restricciones y deja una unidad de distancia de la cuerda interior a la barrera. Basta en dicho tramo un puente libre con desviación menor que uno. El costo de densidad es $\ge\exp(-C(D^2+DB)/S_0)$ al restringir los dos niveles internos por arriba como en N340. Esa restricción retiene una probabilidad condicional positiva uniforme por comparación con extremos externos levantados y acoplamiento monótono.

La cota (O2) de N328 en las dos primeras líneas da $D\le C(1+U)$ y $B\le C(S_0^2+\sqrt{S_0} U)$ por un $U$ de cola $\le Ce^{-c u^2}$ uniforme en $S_0$. El término $S_0 U$ en el exponente admite la cota $C S_0^{5/2}+C S_0^{-1/2} U^2$. Elegir $S_0$ grande fijo hace integrable el inverso. Para un subintervalo de longitud menor que uno se aplica otra vez la fórmula de cociente con $N_0$ en el complemento dentro del intervalo de longitud uno. Basta así $\mathbb E[1/Z_j]\le C$ para cada componente. Markov y unión dan costo $\le C_M\ell^{D_2}$ para descartar un $Z_j<\ell^{D_2}$ antes de desarrollar. No se requiere un momento del producto de los inversos. Para los cortes de los conectores a longitud macroscópica $b=h'$ y de las ventanas a $b\asymp_M r_0$, el parámetro de (O2) se aplica a longitud $b/s^{2/3}$ con umbral $C_N\sqrt{\log(1/\ell)}$. Al volver se gana $s^{1/3}\sqrt{b/s^{2/3}}=\sqrt b$ y la variación parabólica $C v^C b$ es absorbible. Los fallos $\ell^{2N}$ quedan así disponibles.

### 6.2. Una sola medida de entrada para todas las componentes

Sea $U_j=f(u_j)$, $W_j=f(w_j)$, $\Delta_j=u_{j+1}-w_j$ y $g_b(x)=(4\pi b)^{-1/2}\exp(-x^2/(4b))$. Con el indicador de orden en $J$ y las desviaciones libres independientes en los conectores, el peso respecto de $\mu$ es
$$
 \mathcal D=
 \prod_{j=1}^n
 \frac{g_{h'}(c_j+U_j-a'_j)g_{h'}(b'_j-c_j-W_j)}
 {Z_j g_{|J_j|}(b'_j-a'_j)}
 \prod_{j<n}g_{\Delta_j}(U_{j+1}-W_j)^{-1}.
$$
La desintegración de $\mu$ empieza con Lebesgue en $u_1$ y conserva la densidad libre de cada tramo $K_j$. Esas densidades se cancelan con las de los mismos tramos en los puentes sobre $J_j$. El inverso de las densidades de los huecos elimina la dependencia entre puntas de ventanas diferentes que tenía $\mu$. La fórmula restituye la ley original al integrar conjuntamente los residuos de los conectores, $f$ y el orden. No se usa normalización a residuos fijados.

Por la recurrencia de $c_j$, $a'_{j+1}-c_{j+1}=b'_j-c_j$ y
$$
 |U_{j+1}-W_j|\le2C_N\sqrt{h'\log(1/\ell)},\qquad
 2h'\le\Delta_j\le 5L .
$$
Esto vale incluso con brechas diminutas entre ventanas. La cuerda de un hueco oscila en longitud $q$ a lo sumo $C_N q\sqrt{\log(1/\ell)/h'}$, absorbible en $C v^C\sqrt q$. Los huecos son puentes libres dadas las puntas y las prolongaciones son brownianos. Los controles de módulo de las desviaciones y de crecimiento lineal desde las dos puntas extremas se pagan por reflexión o máximo exponencial, bajo la ley auxiliar que restituye el ensamble.

Así (Centro corto) excluye los puntos a distancia $\ge q$ de cada salida permitida al maximizar sobre $f$ en toda la recta. Para los puntos cercanos $q<2h'$ garantiza que permanecen en el mismo $K_j$. En consecuencia $(PH)(z)=c_j+(Pf)(z)$ salvo los fallos previos por lista, y la barrera de salida de N348, líneas 205–211, está fijada por el exterior, los niveles $a$ y el futuro. En particular la losa central actúa sobre el browniano entero. No se impone un piso en los huecos ni se trunca el browniano competidor.

### 6.3. Signos, soporte y masas

Los valores de $H$ en nodos y de $f$ en las puntas se codifican en $[u,w)$ por diferencias de pruebas inferiores. Los supremos de (Corridos) para los índices de $S$ van en $(u,w]$ por diferencias de pruebas superiores. Cada cota superior de ese supremo es una colección de cotas inferiores de $H$ tras verificar el nivel inicial. En los conectores el coeficiente del valor interior es no negativo, en las porciones exteriores se verifica directamente la exigencia. Lo mismo vale para el orden de Gibbs. El orden estricto se puede sustituir por débil antes de la desintegración en los residuos, porque en cada puente original con extremos separados un contacto sin cruzar fija un único valor de una normal independiente con coeficiente triangular positivo en el interior. La semiapertura opuesta para los dos tipos de caja evita pedir continuidad de la distribución de los máximos corridos.

Una cota sobre un conector de coeficiente casi nulo puede traducirse en una altura arbitrariamente grande en una punta. Se mantiene el piso $f\ge-\ell^{-D_3}$ en los $K_j$ y el orden, y se desarrollan primero **sólo** los códigos distintos de las puntas de $f$. Una condición inferior excesiva sobre $f$ aún exige entonces $\sup_{\cup K_j} f>\ell^{-D_3}$ con la caja de puntas intacta. En ella el cociente entre densidad aproximada y verdadera está acotado por dos. Las cajas de puntas son disjuntas. Sumando sobre ellas se controla el error por la ley de $f=H-c_j$ en los $K_j$ originales. Ese exceso cuesta cualquier orden necesario incluso tras multiplicar por las otras cajas, porque se acota con los momentos de las alturas originales, sin usar el suceso de fallo $\ell^{2N}$ de los cortes de conectores. Si el coeficiente vale cero la condición es exterior. Sólo después se desarrollan las puntas mismas.

Cada sumando conserva al menos una prueba inferior de piso y una superior porque $C$ es no vacío. Las restricciones se imponen en listas finitas anidadas que incluyen los extremos necesarios. Las curvas y los candidatos continuos de LPP se leen en densos de cada tramo. Para OSBD se intersectan las particiones en celdas del futuro y de la salida de la losa central y se respetan los valores en los propios bordes. Hay finitas celdas en los compactos a cada $T$, pero ese número puede depender de $T$. Para $R$ la restricción se extiende por continuidad de la acción sobre $f$ por coercividad. La masa inicial es finita con un nodo de cada tipo por [N293, líneas 17–34](../alternativas/finito_barreras.md). Se pasa al límite por continuidad desde arriba. La uniformidad en cardinalidad finita de (Masas) es decisiva aquí.

Bajo $x=\ell x'$ y alturas $\sqrt\ell$ veces las locales, las unidades espaciales y verticales son las de horizonte $Td$ y la fase es $\{\theta+cTs\}$ con un traslado entero común. La ley browniana se reescala exactamente y el nivel Lebesgue aporta $\sqrt\ell$. La diferencia de cada sumando con niveles y posiciones en el dominio de N293 cuesta por tanto $\le C\sqrt\ell(Td)^{-\zeta}$. El exterior común se puede integrar después porque los dos núcleos centrales permanecen independientes de todos los datos fijados, incluidas las desviaciones libres. No se aplica (Masas) a una entrada con una ley condicional diferente de $\mu$. Todos los factores que no son pruebas ya se hicieron constantes en cada término.

## 7. Códigos y orden de potencias

Los números de ventanas y de variables codificadas admiten cotas **absolutas**. Los diez y cinco nodos por marca de §4.2, más los dos bordes, dan a lo sumo $17M$ posiciones. Se puede tomar $80M$ como cota del número total de variables contando $H$ en los nodos, las puntas de $f$ y los máximos de a lo sumo tres consultas. Los $k$ valores de la derivada se calculan con $\bar M_i$ exterior y los mismos códigos de $H$ en la malla gruesa, incluso para los índices fuera de $S$.

Para cualquier lista prefijada y $i\in S$ se pueden tomar orígenes racionales y luego profundidades deterministas con precisión $\xi$ salvo $\ell^{2N}$ en las posiciones requeridas. Es una elección en la ley verdadera para parámetros fijos, independiente de $a$. Se usan continuidad de la hoja y convergencia en probabilidad de una familia finita. Las profundidades no intervienen en el número de códigos y sus posibles exigencias excesivas ya se trataron en §6.3. No se impone el evento de acierto de esas aproximaciones en las restricciones de (Masas). Propagar el valor de la punta anterior hasta un nodo exterior no aumenta el error. Sumando precisión y cuantización del máximo y cuantización de $H$ se obtiene $3\xi$ para $H_i$ y para $b_i$, $i\in S$. La derivada en $\bar b$ cuesta $C k v^{p+1}\xi$.

La lista determinista impone simultáneamente las decisiones de todos los nodos que visitaría. Para cambiar una decisión tras cuantizar se necesita una franja de anchura $\le6\xi$ en algún $a_i$. Los centros verdaderos son independientes del vector $a$, también los $b_i\pm B$ usados en $W$. Por tanto si el número de nodos de cada malla está cubierto por $\ell^{-D_4}$, la unión tiene volumen $\le C\ell^{-D_4-3}\xi$. Fuera, el cambio de la parte polinómica de $W$ es $O(\xi)$ por el soporte y el grado. La prueba de salida permanece exacta y así se evita cobrar una probabilidad de intervalo pequeño del núcleo condicional.

Doy una elección con holgura para comprobar que los exponentes no se definen circularmente.

1. Antes de elegir $\epsilon$ se recogen en una sola potencia $v^{C_*}$ los prefactores de oscilaciones y alturas, las condiciones para la localización, los factores de la separación de §3 y las sumas sobre monomios y derivadas. Se incluye $v^8$ del resto de Taylor. El exponente $C_*$ es fijo porque en las estimaciones por momentos se usa un umbral polinómico fijo y se permite elegir el orden de momento después. El número de ventanas centrales de escala $\ell$ entra en uniones de fallos rápidos, no en los términos de exponente próximo a $3/2$. Se puede exigir simultáneamente $C_*\epsilon<0.0005$, $610B_0\epsilon<0.974$, $\epsilon<10^{-5}$ y las restantes desigualdades estrictas de §§1–6. Sirve aumentar $C_*$ antes de fijar $\epsilon$. Entonces $d=o(v^{-200})$.
2. Con $M=12000$ bastan $D_4=2$, $D_1=3M$. En efecto las mallas tienen $O(\ell^{-0.992-600\epsilon})$ nodos y las listas se determinan con a lo sumo $M$ de ellos. Se toma $N>D_1+D_4+30$, $D_2=3N$ y los cortes gaussianos con una misma constante $C_N\ge1$ a precisión $\ell^{2N}$. Para el piso y los códigos basta $D_3=10$ con la elección anterior sobre el crecimiento de las alturas y con margen en las puntas. Aumentarlo es inocuo si se amplían los cortes.
3. En la caja de puntas, cada derivada logarítmica de $\mathcal D$ en §6.2 está acotada por $C_{M,N}\sqrt{\log(1/\ell)/h'}$. Sirve $D_6=1$ y $D_5=7N$, $\xi=\ell^{D_5}$. La razón máximo a mínimo queda debajo de $\exp(C_{M,N}\ell^{-1}\xi)\le1+\ell^{2N}$. La caja se toma dentro de los intervalos de corte de las puntas. El error de sustituir la densidad se integra sobre la ley verdadera sumando las cajas disjuntas. Las franjas, los errores Lipschitz, los fallos de aproximación y de los cortes cuestan en total $O(\ell^N)$ por lista antes de multiplicar por el número de códigos, aun pagando el volumen $C\ell^{-3}$ y factores $C v^5$.
4. Las densidades de los conectores cuestan $\le C/h'$ por ventana. Cada inverso gaussiano de $|J_j|$ cuesta $\le C_M\ell^{-C_N^2/4}$, y el de cada hueco $\le C\sqrt L\,\ell^{-C_N^2/2}$, usando $\Delta_j\ge 2h'$. Una cota de densidad es $C_{M,N}\ell^{-D_{\rm den}}$ con $D_{\rm den}=M(D_2+2C_N^2+5)$. Para las cajas y las diferencias desarrolladas sirve $D_{\rm cod}=100M(D_3+D_5+2)$ como exponente de $\ell^{-1}$. La cota de exceso de §6.3 se toma con un orden que absorba este exponente a través de momentos de las alturas verdaderas. Las profundidades de LPP no se cuentan.
5. Los niveles y posiciones de (Masas), incluidos los pisos y las pruebas de las puntas, caben tras reescalar en un radio $C_M\ell^{-(D_3+2)}$. Se puede pedir
$$
 \zeta(A_*-3/2)>D_{\rm den}+D_{\rm cod}+D_3+4N+20 .
$$
Esto cubre el dominio y deja costo $O(\ell^N)$ por lista tras multiplicar por el volumen, los coeficientes y las sumas firmadas. Se aumenta $A_*$ para las exigencias polinómicas de cartas y para la transferencia de §1 o §2.2 con los órdenes de fallo fijados. En la vía de §1 los pasos 1–5 se hacen primero sin transferencia para fijar $a_1$, y después para la hoja general. Se puede elegir cada orden de momento requerido para las uniones rápidas sin volver a cambiar la potencia $\epsilon$.

Resulta por paso, tras sumar con las listas de tamaño acotado y los monomios, un costo
$$
 C v^{C_*}\left(\ell^{1.94}+\ell^2+\ell^{1.5057}+
           \ell^{N-D_1}\right)+e=O(\ell^{1.503}).
$$
La suma sobre $\le\ell^{-3/2}$ pasos cuesta $O(\ell^{0.003})=O(1/v)$. Esta desigualdad usa que el costo de las listas largas y el costo de la variación se pagaron sin multiplicar por $\ell^{-D_1}$.

## 8. Extremos del intercambio

Al pasar de la hoja directa al primer tiempo $\gamma$ se deja común la losa larga de OSBD. En el otro extremo se deja común la del paisaje. Se muestrean las losas cortas independientes de la larga común. El competidor de empalme diagonal vale al menos $-C v^4-C v^2\gamma^{1/3}$. El techo de la corta es $C v^2\gamma^{1/3}-8|z-a_i|\gamma^{-1/3}$ para el extremo fijo $a_i$. El de la larga es $C v^2$. Fuera de $|z-a_i|<v^{-40}$ el descuento es de orden al menos $v^{200/3-40}$ y supera al costo diagonal. Se usa aquí la diagonal de la corta y el par original en la larga, con desplazamiento de módulo a lo sumo $2v$ y duración larga $\ge1/2$.

En la carta de la pareja de la larga, la variación sobre el radio retenido es a lo sumo $C v(v^{-19.96}+T^{-c_*}+v^{-40}+T^{-2/3})\le C v^{-18}$. Para $R$ se suma a la parte compensada la derivada de la parábola de orden $O(v)$. Los errores de una fila están incluidos para OSBD. La variación de la corta en la comparación se acota por su techo y piso en la diagonal, dando costo total $C(v^{-18}+v^2\gamma^{1/3})$ en la norma máxima, salvo las uniones de fallos rápidos. El test original se restituye a costo $2/v$. El cono de acceso de cada pareja es interior porque $T^{-1/3}v=o(1)$, de modo que la unión sobre $k\le v$ conserva el error exponencial al tomar el piso al final.

Con $l=\lceil u^{3/(2\epsilon)}\rceil$ se tiene $u\le v\le2u$ y $a>A_*/\epsilon$ cubre $T\ge\ell^{-A_*}$ a partir de $u$ suficientemente grande. Así (Hoja de potencia) es uniforme incluso si algunas de las consultas tienen la misma fila física.

## 9. Paso al campo

Se usa [N319 §§2–5](../alternativas/finito_campo.md) sustituyendo su hipótesis (Matriz) y su módulo elemental. El argumento de (Redondeo) dentro de un compacto ampliado usa $p'>4/\delta$, con $\delta=1/24$, para sumar los $O(2^{4j})$ incrementos de nivel $j$ con peso $2^{j(1/3-\delta)}$. La diferencia con el campo con piso se controla por $T^{-1/40}$ según §2.1. En DOV, proposición 10.5, se trabaja en una caja fija de duración apartada de cero. La exigencia sobre la diferencia temporal sólo importa a distancias pequeñas y se satisface cuando $n$ es grande. Esto da $O(n^{-1/3+\delta})$ en toda norma fija y momentos uniformes de los supremos de ambos campos en la ampliación.

La localización de cada corte usa el prefijo y sufijo completos, con extremos externos en ese compacto. En (Tramo) se escoge el peso en el origen del prefijo y en la salida del sufijo, y los descuentos sobre la posición de corte se suman. La duración relativa es $\ge c/n$, luego el error de una fila en el descuento es $O(n^{1/3}T^{-2/3})$. En el paisaje se absorbe el término de crecimiento sublineal en el descuento cuadrático para el mismo control. Sólo hay un número polinómico de intervalos deterministas. El piso de la consulta completa y los techos de ambos lados del corte, a umbrales de orden $n^{\delta/4}$, dejan un margen creciente fuera de $[-D,D]$ con $D=n^\delta$. El costo del fallo es $O_m(n^{-m})$ para cualquier $m$. No se suman $n$ techos elementales para justificar este radio.

En cada intervalo elemental $S=T/n$, la fase trasladada es la parte fraccionaria de $\theta+cTs$ y se traslada por el mismo entero en ambos extremos. En unidades de la losa el radio es $2D n^{2/3}$ y el movimiento al redondear es a lo sumo $n^{-7/3}$ por extremo. Bastan $O((1+Dn^{2/3})^2)$ cartas solapadas por losa. El nuevo precio difiere del original a lo sumo $CD n^{2/3}S^{-1/3}$. Se aplica (Módulo) en cada carta a umbral $n^\delta$. Los exponentes de los errores son
$$
 \begin{aligned}
 n^\delta n^{-(7/3)0.499}&\le n^{-1+\delta},&
 n^\delta S^{-c_*}&\le n^{-1+\delta},\\
 D n^{2/3}n^{-7/3}&=n^{-5/3+\delta},&
 D n^{2/3}S^{-2/3}&\le n^{-1+\delta},
 \end{aligned}
$$
si $A c_*\ge1$ y $A\ge5/2$ para $S\ge n^A$. Sirve además $A\ge40$ para el redondeo y la interioridad de los precios. Las cartas de referencia usan la misma estimación sin error de discretización física. Se exige acceso de OSBD en todo el cuadrado de cada losa, posible por unión de cartas con fallo exponencial en $S$. El factor de altura $n^{-1/3}$ y la suma sobre $O(n)$ tramos dejan costo $O(n^{-1/3+\delta})$. La cota por abajo aproxima las cadenas del supremo en la red y la de arriba usa que las cadenas discretas eran admisibles. El piso de las matrices se usa en este suceso de acceso.

Hay $O(n^{6+2\delta})$ consultas por matriz, con $6+2\delta=6+1/12<7$. Tomando $\lambda>\max(7,1+p/3)$, $u=n^\lambda$ y $A\ge a\lambda$ se cubren cardinalidad, posiciones y horizonte en (Hoja de potencia). La distancia de transporte truncada $1\wedge\|X-Y\|_\infty$ se controla por la cota de tests tras cuantizar las matrices en un conjunto común finito con error esperado $\le n^{-\lambda}$ por ley. El potencial dual finito se extiende con la misma constante Lipschitz y oscilación a lo sumo uno. El tamaño de esa tabla nunca multiplica el error. La independencia de los códigos de intervalos elementales en cada ley permite tomar el producto de tablas. Condicionar después los dos campos enteros en sus respectivos códigos, integrando sobre la tabla producto, recupera cada ley original con todos sus valores fuera de la red.

La suma de los costos truncados tiene media $\le Cn^{1-\lambda}$. Si es menor que uno, cada costo coincide con la diferencia máxima correspondiente. Comparar cada cadena consigo misma cuesta a lo sumo $n^{-1/3}$ en unidades del campo. Fuera de este control y de los controles geométricos la probabilidad es $O(n^{1-\lambda})$. Se aplica Hölder a los **campos finales en el compacto ampliado**, con momentos uniformes de orden $p'>p$ y $(\lambda-1)(1/p-1/p')>1/3$, que existe por la elección estricta de $\lambda$. Esto deja el mismo orden en norma $p$ del supremo sin necesidad de momentos uniformes de las matrices crecientes. Finalmente $n=\lfloor T^{1/(1+A)}\rfloor$ da $\rho=(1/3-\delta)/(1+A)>0$. El fallo de acceso exponencial $Ce^{-cT}$ se toma directamente sobre el compacto de las consultas originales como en 60, línea 189. El fallo en todas las losas elementales con tasa en $S$ se usó sólo dentro del argumento de acoplamiento.

## 10. Dependencias y alcance de esta lectura

Versiones verificadas contra [VERSIONES.tsv](../VERSIONES.tsv), identificadas aquí por los primeros doce dígitos del SHA-256.

| Versión | Archivo | SHA-256 abreviado |
|---|---|---|
| N348 | [Potencia del campo](../alternativas/potencia_campo.md) | e86719265f23 |
| N340 | [Potencia de matrices](potencia_matriz.md) | 8a0facb39248 |
| N319 | [Campo finito](../alternativas/finito_campo.md) | 05e64be47163 |
| N293 | [Masas](../alternativas/finito_barreras.md) | 2b3b6fbb6157 |
| N326 | [Separación de Airy](separacion_airy.md) | 1fe42614bd6b |
| N328 | [Disjuntas](disjuntas.md) | fd20862db06b |
| N321 | [Semilla](mejora_semilla.md) | 6ae2dc10ccfe |
| N245 | [Tasas interiores](../alternativas/potencia.md) | 93d0ac1ebf1a |
| N151 | [Cocientes](../prueba/55_cocientes.md) | a8f92a16dba8 |
| N001 | [Compacidad](../prueba/60_compacidad.md) | 8d40c343c841 |
| N168 | [Conversión](../prueba/61_conversion.md) | 82b19268d972 |
| N156 | [Unidades de OSBD](../prueba/74_osbd.md) | a6be33d5442d |

La revisión verifica la implicación hasta el campo, la cobertura de los cuantificadores de las estimaciones empleadas y los puntos de las fuentes externas precisados en las secciones precedentes. Tomo como resultados de la línea previa la construcción del equilibrio, las estimaciones que dan (CU) y (Momentos-E), la ley y los controles de la referencia, (Masas) de N293 y el costo de dos cuadrángulos estrictos de N328. En la prueba de transferencia original se agregan (Semilla-potencia) de N321 y (Tasas-interiores) de N245. La vía de §1 evita esos dos últimos usos directos. No volví a certificar desde cero las pruebas de toda la línea anterior de OSBD ni todos los lemas internos de la bibliografía. No encontré que la deducción necesitara una tasa previa de convergencia de la hoja general, una hipótesis de separación de consultas ni una hipótesis adicional de curvatura para el modelo interior de esta línea.
