# N340 · Segunda lectura de la potencia para matrices de dimensión fija

15 de diciembre de 2026. Leí de extremo a extremo [potencia_matriz.md](potencia_matriz.md), versión N340, líneas 1–517. Las referencias sin nombre de archivo corresponden a ese texto.

## 1. Dictamen

**Favorable bajo los insumos de la línea 3.** Se obtiene (Matriz-potencia) para $k$ fijo, listas deterministas en un compacto fijo, uniformidad exterior en esas listas, en el precio de un compacto interior y en la fase. Se usan los relojes ordinarios. El control de rectángulos alcanza el crudo con $-\infty$ sin acceso. La afirmación de transporte se refiere a las versiones reales especificadas. No encontré una primera desigualdad falsa en el argumento. En §9 exhibo un orden de potencias que cierra todos los costos, sin exigir una tasa en el teorema bilateral de DV.

Separé las cuestiones con mayor riesgo de circularidad.

* Sólo se transfiere una prueba de incrementos de **una** columna por vez. El número de filas físicas no multiplica la tasa de N321.
* La cantidad de marcas se controla antes de seleccionar una lista, sólo en el evento en que algún rectángulo completo podría aceptar. Descartarlo en toda la ley de la exploración sería injustificado.
* El error de segundo orden se paga antes de enumerar listas. La estabilidad de sus versiones aproximadas se paga después, para cada lista determinista y antes de enumerar códigos.
* El nivel absoluto de cada diferencia de perfiles se puede leer desde el exterior del lado apropiado. El promedio unilateral en DV y la estabilización bilateral intervienen en lugares distintos.
* Al desintegrar los puentes es esencial dividir por las densidades gaussianas de los huecos del browniano común. Para retirar barreras de altura excesiva todavía hay que conservar la caja completa de las puntas. Sólo después se puede desarrollar esa caja por diferencias.

Tomo como resultados de entrada [N293, (Masas), 5–34 y 172–196](../alternativas/finito_barreras.md), [N321, (Semilla-potencia), 7–24 y 336–343](mejora_semilla.md), los momentos y controles de 60–61 y [N245, 5–19](../alternativas/potencia.md). Comprobé la adecuación de esos enunciados. La lectura completa previa de N321 está en [N325](revisar_potencia_semilla.md). Para [N326, 27–209](separacion_airy.md) parto de [mi lectura N343](revisar_separacion_airy.md) e inspecciono aquí la sustitución por [N328](disjuntas.md). No vuelvo a certificar las demostraciones de todo el núcleo anterior de OSBD ni las pruebas internas de los teoremas externos. No se necesita una identificación conjunta previa de la ley límite del campo.

## 2. Sustitución del insumo de tres caminos y control de las líneas

Revisé la vía de N328, 71–103, que necesita sólo dos desigualdades cruzadas estrictas en los dos pares adyacentes. Es exactamente lo que produce (Dos variaciones) de N326, 129–141. La inversión de los dos extremos y de los índices conserva los signos. En las variables de N326 la duración es $s$, el radio de la ventana pequeña antes de escalar es $\delta_0=q^{0.39}$ y en la otra cara sirve $C V^6$. Por tanto la segunda cota (D) de N328 da
$$
 C(V^{20/3})^3(\delta_0s^{-2/3})^{1.49}
 \le C V^{21}\delta_0^{1.49}.
$$
Es el mismo factor de §5.1 de N343, sin depender de una separación mínima entre orígenes. Esta sustitución permite conservar $C V^{80} q^{1.55}+e_V$ en (Celda-Airy), con $q\le V^{-1000}$ y $\log(1/q)\le V$ para $V$ grande. Aquí $e_V$ admite cualquier potencia inversa de $V$. La verificación que sigue usa la vía de incrementos estrictos, sin recurrir al teorema de identificación del paisaje extendido.

### 2.1. Del cuadrángulo estricto a las tres brechas

En [DOV v7, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) la hoja ordinaria se aproxima uniformemente en cada caja mediante las abscisas $2p n^{-1/3}$, $1+2q n^{-1/3}$ y el centrado de N328, 83. Para cada $h,v$ de N328 hay $n$ suficientemente grande para ordenar todos los inicios antes de los destinos. El evento de estrictas es abierto. En el modelo finito dos óptimos diagonales contiguos que se tocasen, incluso en un salto vertical, permitirían intercambiar las colas y contradecir la desigualdad estricta. Con extremos en orden la primera y la tercera también están separadas. El déficit de la terna es entonces cero.

El [lema 2.4 de Dauvergne y Zhang v5](https://arxiv.org/pdf/2102.00954v5#page=18) compara las dos ternas de extremos con sus mínimos y máximos coordenada a coordenada. Los términos afines se cancelan. Interponer $p\wedge0$ cuesta dos diferencias para la hoja de tres y dos para cada una de las tres hojas individuales, acotadas a su vez por las oscilaciones con destino común $-v$ o $v$. Queda el factor ocho de (Extremos). Para esta comparación no se transforma por RSK un inicio negativo.

Para el déficit con inicio común cero sí se cumplen las hipótesis de [DOV, proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23) y [lema 5.1 y fórmula (25)](https://arxiv.org/pdf/1812.00309v7#page=26). Se pueden mantener las tres primeras líneas del melon hasta el primer destino. Después el segundo camino salta de 2 a 1 en $u$, el tercero de 3 a 2 en $r$ y de 2 a 1 en $w$. El orden exige $q_1\le u\le q_2\le w\le q_3$ y $u\le r\le w$. Son restricciones suficientes y admiten igualdad. Para esas tres trayectorias, la pérdida respecto de $\sum_{i=1}^3 A_1(q_i)$ es la suma de brechas $g_1(u)+g_2(r)+g_1(w)$, con $g_i=A_i-A_{i+1}$. El centrado común a las líneas se cancela en cada brecha. Para las oscilaciones con destino común se usa [DOV, lema 5.2](https://arxiv.org/pdf/1812.00309v7#page=26) en ese destino, dando inicios cero y destinos de coordenadas $b-p_k,\ldots,b-p_1$ para $b=\pm v$. Las tres colecciones de líneas requeridas son conjuntamente ajustadas por ajuste marginal y [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15). Los funcionales de brechas, máximos y oscilaciones son continuos por el número acotado de incrementos y los dominios compactos fijos de optimización. La primera desigualdad de N328, 91–93, usa el abierto de la hoja ordinaria y la última el cerrado definido por la cota del déficit por ocho veces la oscilación sobre una subsucesión de las tres colecciones. No se pide que estas colecciones sean independientes.

### 2.2. Colas y aceptación

Comprobé los signos en N328, 105–210. La estacionariedad y la reflexión de $F_i(u)=A_i(u)+u^2$ siguen de [DV v4, proposición 3.2](https://arxiv.org/pdf/2104.08210v4#page=30). La cola de un punto se obtiene al pasar [Dauvergne y Virág, Bulk properties v4, teorema 3.1, (5)–(6)](https://arxiv.org/pdf/1812.00311v4#page=11) al límite por DOV 2.1, primero a umbral fijo. La [propiedad de Gibbs de Corwin y Hammond v2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12) usa varianza uno al dividir las líneas parabólicas por $\sqrt2$. Deshaciendo ese cambio se obtiene varianza dos, como en [Dauvergne v4, §2.2](https://arxiv.org/pdf/2302.00097v4#page=12). Los [lemas 2.6–2.7 de Corwin y Hammond](https://arxiv.org/pdf/1108.2291v2#page=7) dan las dos comparaciones estocásticas de barrera y extremos. El segundo admite la exigencia de orden sobre el subconjunto de los dos tramos exteriores.

Para la caída de $F_k$ en tiempo $r$ con umbral $a\ge C(\sqrt r+r^2)$, se remuestrea en $[0,T']$, $T'=a/(8r)$. Quitar la barrera y bajar los extremos de la línea $i$ en $i\sqrt r$ da un minorante estocástico. La caída original implica para el último puente la prueba con umbral $a+r^2-k\sqrt r$ de N328, 132. Para los puentes libres la caída tiene varianza $\le2r$ y media $rT'+(r/T')(F_k(0)-F_k(T'))$. La media supera $a/4$ sólo en un exterior de probabilidad $\le C e^{-c a^2/r}$ por la cola de un punto. La probabilidad de orden de los libres es $\ge c(r/T')^6$ para $k\le4$, por reflexión y Vandermonde a brechas $\sqrt r$ en ambos extremos, luego monotonía de las cuerdas. Sale (O1). En la suma diádica de N328, 141–157, el término de orden $l^{-9}$ del prefactor para $l$ pequeño se absorbe exigiendo $B^2\ge C\log_+(1/l)$ en (O2). En particular a $l$ pequeño y con cualquier precisión prescrita sirven umbrales $C_N\sqrt{l\log(1/l)}$.

En §6.1 de N328 el cociente de aceptación es el correcto. Al condicionar sólo en el orden de las piezas exteriores, la densidad relativa sobre esas piezas al agregar el orden central se multiplica por la aceptación central y se divide por su promedio. El inverso promediado bajo la ley completa es por ello el inverso de ese promedio. Para los tres puentes la traslación interior $(3D,2D,D)$ aumenta las brechas y preserva el orden de las piezas exteriores. El costo de los dos tramos laterales tiene los signos de 190–191 y sólo usa cotas superiores en las puntas interiores respecto de las exteriores. El argumento de subida de los extremos, el control de $D,M$ por (O2) y el término $C' K^{-1/2}U^2$ de 202 permiten tomar tercera norma de la **esperanza condicional** del inverso. Para hasta tres ventanas se fusionan primero las ampliaciones que se tocan. En las ampliaciones separadas el remuestreo factoriza y Hölder se aplica a esas esperanzas condicionales. En §6 de este informe verifico además la especialización de una línea que vuelve a usarse directamente en N340.

### 2.3. Numeradores para las tres brechas

En N328, 225–285, las brechas son de puentes libres con el indicador de orden incluido. Con amplitudes de extremos $\le L_0=\log(e/h)$, umbral $\delta=C\sqrt{h L_0}$ y $N_0=\lceil L_0^2/\delta^2\rceil$, la malla conserva los acercamientos a costo $O(h^3)$ y margen positivo en los extremos. La desigualdad (K) para tres líneas se deduce de las dos pruebas sobre el puente medio, una creciente y una decreciente, y de la asociación del puente libre. Dados los cortes sólo se conservan en ellos las restricciones que impone el módulo. Comprobé los costos sumados.

* Un tiempo cuesta $C L_0^2\delta^3 N_0$. Dos acercamientos adyacentes en el mismo tiempo cuestan $C L_0^4\delta^6N_0$, suficiente incluso para tres si se descarta el restante.
* Dos tiempos distintos separados por $a$ dan dos brechas distintas de densidad conjunta acotada, condicionando en el puente medio. Las no prescritas en los cortes son $O(L_0\sqrt a)$. El producto de (K) cancela $a^{-2}$ y el costo sumado es $C L_0^8\delta^6 N_0^2$.
* Para tres tiempos a separaciones $a,b$ las brechas no prescritas dan el factor $ab\min(a,b)$ frente a $a^2 b^2$ en el denominador. La densidad de las tres prescritas cuesta a lo sumo $C(a+b)^{-1/2}$, por el determinante $4t_1(1-t_3)(t_3-t_1)$ del primer puente y el margen interior. En conjunto queda la singularidad $(ab)^{-3/4}$, sumable con costo $O(N_0^2)$ para los dos saltos. El término es $C L_0^{10}\delta^9 N_0^3$.

Resulta $C\delta^n L_0^{6n}$ para cada bloque de $n$ acercamientos. El producto de los numeradores y (Ventanas) paga las tres exigencias en conjunto. La unión sobre $O(v^3)$ posiciones de las ventanas de N328 da $C v^3 h^{3/2}\log^{20}(e/h)$ y por tanto el exponente $1.49$ usado arriba. En este paso no se necesitan las reparaciones de una aceptación general para cualquier número de ventanas ni la cota sin logaritmos.

## 3. Cortes, módulo y transferencia de una columna, líneas 20–165

### 3.1. Un paso y sus controles de potencia

En cada paso interior se comparan las leyes de
$$
 Y_i^s=\sup_u\{R_{0,s}(x_i;u)+A_{s,1}(u;y_i)\},
 \qquad Y_i^t=\sup_z\{R_{0,t}(x_i;z)+A_{t,1}(z;y_i)\}.
$$
Por [01, 5–22](../prueba/01_modelo.md), la marca en un corte se cobra en el primer tramo. Las fases son comunes a las dos apariciones de la fila de corte. Para un inicio $s'$ y una duración $w'$, poniendo $S=w'T$,
$$
 i_{s'+w'u}((w')^{2/3}b)-\lfloor\theta+cTs'\rfloor
 =\lfloor\{\theta+cTs'\}+cSu+\tau S^{2/3}b\rfloor .
$$
La coordenada real recorre todas las filas y los términos $r\Delta i-T\Delta s\,v_{\rm forma}(r)$ se suman exactamente. La composición cruda da $X(A_{s,t})=Y^s$ y la de [DOV v7, definición 10.1](https://arxiv.org/pdf/1812.00309v7#page=54) da $X(R_{s,t})=Y^t$. Ambas losas de prueba son independientes del pasado de referencia y del futuro ordinario. A destino fijo la columna futura de OSBD tiene casi seguramente un conjunto finito no vacío de filas de origen viables, por alcance de Poisson y permanencia. Los supremos mixtos son reales aunque no se alcancen en una celda física semiabierta.

En [60, 168–196](../prueba/60_compacidad.md) las aristas espaciales tienen costo $C_p2^{-j/2}$ en norma $p$ en un compacto, hasta la malla final. Con tiempos cero y uno, ambos vértices temporales de todas las mallas, el máximo de las aristas espaciales cuesta $\le C_p2^{-j(1/2-2/p)}$. La serie ponderada por $2^{0.499j}$ converge para $p>2000$, lo que da todos los órdenes menores también. El encadenamiento y la interpolación bilineal espacial por debajo de esa malla dan la seminorma del interpolado. El error en el supremo con piso tiene norma $p$ a lo sumo $C_p S^{-1/40}$. Sirve $c_*=1/50$ en (Módulo), absorbiendo el error en otra variable con todos los momentos. Las constantes admiten el redondeo de fase y [61, 37–65](../prueba/61_conversion.md). Para la referencia se usa [DOV, proposiciones 10.5–10.6](https://arxiv.org/pdf/1812.00309v7#page=57) en caja fija.

Para comprobar las cartas fuera de la diagonal, sea $p_0,j_0$ la pareja de filas del centro, $c_*'=(j_0-p_0)/S=v_{\rm forma}'(r_*)$. Una elección exacta de posiciones en la carta de fase cero es
$$
 \hat x=\frac{\theta+cTs'+\tau T^{2/3}x-p_0}{\tau_* S^{2/3}},
 \qquad
 \hat y=\frac{\theta+cT(s'+w')+\tau T^{2/3}y-j_0}{\tau_* S^{2/3}}.
$$
La pareja de pisos en la carta produce las dos filas originales menos $p_0$. La diferencia de numeradores al volver al precio $r$, para desplazamiento $m$ en filas, es
$$
 (r-r_*)(m-c_*'S)
  -S\big[v_{\rm forma}(r)-v_{\rm forma}(r_*)-c_*'(r-r_*)\big].
$$
Por [74, 5–20](../prueba/74_osbd.md) los factores y sus inversas son acotados. En radio $4L$ y $w'\ge\gamma$, se tiene $|c_*'-c|+|r_*-r|\le C v^{800}T^{-1/3}$, dejando los precios en un compacto interior ampliado. El término de valor absoluto en unidades finales es $O(v^{1600})$ por Taylor y $m-c_*'S=O(S^{2/3})$ en la caja. Su incremento cuesta $O(v^{800}(u+T^{-2/3}))$. Si ambas posiciones son de un compacto fijo, se puede usar $|r_*-r|\le C_K(w')^{-1}T^{-1/3}$ y el costo queda en $O_K(1+(w')^{-1})$. Esto explica el piso de $-Cv^{300}$ en las posiciones propias.

Bastan $O(v^{1500})$ cartas solapadas, pues en cada eje hay $O(1+L\gamma^{-2/3})$. Sobre ellas se exige el control del módulo a umbral $v$ en cada carta. A distancias mayores que el ancho de una carta se puede usar la cota de valor con un factor adicional $C v^{(400/3)0.499}$. Se obtiene uniformemente para $q\le u\le1$ el módulo $C v^{5000}u^{0.499}$, y para $H_i$ el de $C v^{5000}\sqrt u$ por N343 §2 y $V^6=v^{3660}$. Los exponentes son holgados. Los errores de malla se absorben con $A_*$ grande. El costo de contar parejas de filas en las ventanas de acceso es polinómico también en $T$, pero la cola de fallo es $C e^{-c' w'T}$ incluso cuando $w'=d$, porque la desviación de la velocidad es $O((1+T^{2/3}L)/(Tw'))$. Sólo para ese costo se usa la unión sobre filas físicas.

Para (Un extremo) y (Centro corto) basta [60, 24–71 y 97–117](../prueba/60_compacidad.md) como en N343 §6.2. En la losa corta las ventanas unitarias se toman en coordenadas divididas por $\ell$, con $O(1+L/\ell)$ de ellas en la zona local. A umbral $v$ se pueden elegir los órdenes de Markov después de conocer $\epsilon$. Con un extremo fijo sirven en las ventanas lejanas los umbrales $v(1+|n|)^{1/4}$ del índice relativo, sumables en probabilidad y absorbibles en parte del descuento. La diagonal da el piso simultáneo salvo falta de acceso. El competidor $x=z=y_i$ da el piso global $-C v^{300}$ y los techos lineales en $|x-x_i|,|z-y_i|$ dominan el término $C v(1+|z|)^{1/4}$, por lo que basta radio $L/2$.

En (Aproximar) el término lineal de las oscilaciones de $H_i$ en 91 se divide por el descuento de (Centro corto) a costo $C v^{5000}\sqrt{\ell/q}=C v^{5000}\ell^{0.001}$. Queda margen para excluir $|x-z|\ge q$, también frente a la diagonal. Fuera de $[-2L,2L]$ basta $L/\sqrt\ell\gg v^{5000}$. La desviación dentro del radio $q$ es $O(v^{5000}\sqrt q+v\sqrt\ell)=o(\alpha)$. Finalmente
$$
 0.992\cdot0.499=0.495008>0.494,\qquad
 0.974\cdot0.499=0.486026>0.485.
$$
Son los dos márgenes necesarios al explorar. En §9 fijo un $\epsilon$ que conserva todos ellos.

### 3.2. Una sola semilla invertida

Para 106–150, $p_0=p(z)$ y $j$ son deterministas a columna y centro fijos. Se tiene $j>p(u)+1$ en $J_z$ para $T$ grande. La identidad de [60, 158–166](../prueba/60_compacidad.md) involucra el máximo con $j-1$ en el problema original y con $-p(u)-1$ en el reflejado. La inversión usa **una misma** familia de relojes reflejados para todas las entradas. Restar esos máximos de las evaluaciones centrales cuesta en unidades propias el módulo a distancia $O(S^{-2/3})$ más $O(S^{-1/3})$ por el precio de una fila. La cota del módulo simultáneo es suficiente en las dos orientaciones. No se pide una cota por fila que deba multiplicarse por su cardinal. Tras trasladar el origen reflejado $-j$ a cero, la posición
$$
 u'=\frac{p_0-p(u)}{\tau_* S^{2/3}}
$$
da exactamente $\lfloor c_*' S+\tau_* S^{2/3}u'\rfloor=j-p(u)$. En particular se lee la semilla en cero para $z$, con fase cero. Las posiciones y sus vecinos caben en un compacto fijo por $R_* w^{-2/3}\ll1$.

Puesto que el desplazamiento disminuye en $p(u)-p_0$, al restar el ancla la diferencia entre los centrados de precio $r$ y $r_*$ es $+(r_*-r)(p(u)-p_0)$. Para $\omega\in(0,1]$ un exponente común de [N245, (Tasas-interiores)](../alternativas/potencia.md), se tiene
$$
 r_*-r=(c_*'-c)/v_{\rm forma}''(r)+O(|c_*'-c|^{1+\omega}),
 \qquad c_*'-c=\frac{\tau(y_i-z)}{w T^{1/3}}+O(1/S).
$$
Además $p(u)-p_0=\tau T^{2/3}(u-z)+O(1)$. Con $\tau^2=2\sigma v_{\rm forma}''(r)$ el término lineal resultante es $2(y_i-z)(u-z)/w$. Los tres residuos de 139–142 se pueden acotar por $C v^{5000}T^{-\omega/3}$. Para el acoplamiento de la curva de referencia basta la misma muestra de Airy con su módulo en un compacto, y elegir $A_*$ de modo que el error sea $\le C\ell^3$ salvo $e$. Por [DV v4, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108), la columna de referencia se realiza con argumento $(y_i-u)/w^{2/3}$. Tras trasladar el compensado al argumento de $z$, la parábola deja exactamente el término positivo calculado arriba y el argumento relativo $-(u-z)/w^{2/3}$.

Para transferir el evento se conservan las desigualdades en una lista finita y se usa primero (Inversión). El factor positivo $w^{1/3}\sigma_*/\sigma$ es común a todas ellas. Dividir los umbrales por él no introduce restricción sobre su tamaño en N321. Se particiona el ancla de la semilla en intervalos $(a,b]$ de largo $\le\ell^3$, cubriendo por ejemplo $(-2\ell^{-1},2\ell^{-1}]$. La cola exterior cuesta $e$. Usar $b$ para todas las cotas en el intervalo da un mayorante cuya masa es la diferencia de dos rectángulos, con las demás cotas idénticas y el ancla $\le b$ o $\le a$. Esto comprende lecturas repetidas de la misma fila. En la referencia, al sumar en los intervalos disjuntos y devolver el ancla real se pierde a lo sumo $C\ell^3$ en las unidades iniciales. El costo de transferencia es $O(\ell^{-4}S^{-\rho_s})$ para el exponente $\rho_s$ de N321, independientemente de la cantidad de abscisas. Finalmente se aumenta la lista hasta un denso con ambos extremos, por continuidad de la barrera, continuidad en la referencia y continuidad por derecha del escalonado efectivo. El margen $C\ell^2$ absorbe los errores. La barrera puede fijarse por el pasado independiente.

### 3.3. Incompatibilidad

La malla de 165 da un mayorante medible del evento de 154–158 y puede usarse directamente. Un intervalo testigo queda cubierto por uno de largo $Q=(C_0+2)r_0$. Como $H_k-H_1=(H_k-H_i)+(H_i-H_1)$ y los dos sumandos son no decrecientes, al menos uno varía en él. Por el módulo a esta distancia la puntuación del índice $i$ en el extremo correspondiente tiene déficit $\le4\beta$. Implica todas las pruebas de la ventana centrada en ese extremo, con barrera $4\beta-H_i(u)+H_i(z)$. Al usar (Columna) sólo se conserva la variación, que es medible en el pasado. El contacto anterior con $m_i$ ya se eliminó. La reflexión en el segundo caso se hace luego en ambas losas **de referencia**. Queda $i$ como origen menor. Se tiene $4\beta+C\ell^2\le C' Q^{0.49}$, puesto que $0.974\cdot0.49=0.47726<0.485$. Por §2 y la unión en $O_k(1+L/r_0)$ intervalos,
$$
 \mathbb P(\mathcal B)\le C_k v^{49400} r_0^{0.55}+e .
$$
Las consultas tienen $s,1-t\ge v^{-200}$, $|z|\le 3L$ y $Q\le V^{-1000}$ si $\epsilon$ es suficientemente pequeño. La probabilidad obtenida es anterior a toda exploración.

## 4. Exploración de niveles y cancelación, líneas 167–271

### 4.1. Geometría y decisiones deterministas

Para una marca $p$ la regla omite todos los nodos estrictamente entre $p$ y $p+r'$ y no lee puntos fuera de la malla. Si ese salto sobrepasa $L$, el intervalo de salidas llega hasta $L$. Los demás tramos de la exploración avanzan de a $h'$. Por ello todo punto de $[-L,L]\setminus C$ está a distancia $\le h'$ de un expuesto sin marca. La puntuación estaba allí estrictamente por debajo de $a_i-\eta$ para cada $i$. Por el módulo $o(\eta)$ y $\alpha=o(\eta)$, tampoco tras aplicar $P$ puede producir una violación en ese punto. Para descartar el exterior de $[-L,L]$ basta la exclusión en el supremo global. Si todos los aportes interiores están bajo el nivel, también lo está el supremo global. Sobre la malla entera todo punto está a distancia a lo sumo $r'<2r_0$ de algún expuesto. Esto prueba $0\le m_i-\widetilde m_i\le\beta$ sin exigir realización del máximo.

Las componentes ampliadas se unen aun cuando sólo se toquen. Cada $z$ de salida dista al menos $3h'$ de los extremos de su componente $J_j$, y al menos $2h'$ de los extremos de $K_j$. Se tiene $r_0\le |J_j|\le M(r'+8h')\le 2Mr_0$ para $\ell$ pequeño. En cada intervalo ampliado individual quedan expuestos a lo sumo los cinco nodos de $[p-4h',p]$ y los cinco de $[p+r',p+r'+4h']$. La unión tiene a lo sumo $10M$ tales nodos en total. Esto vale para las listas admisibles por la regla. Al enumerar se pueden omitir las estructuralmente imposibles, como una marca en el interior de un salto anterior. Para cada lista admisible todos los expuestos, los intervalos y las posiciones de corte son deterministas. Un nodo marcado exige la disyunción de las pruebas de sus índices, sin necesidad de recordar cuál de ellos la activó.

### 4.2. Celdas altas sin exceso

Supóngase $m_i\le a_i+\alpha$ para todo $i$. Más de $4000k$ marcas darían para algún $i$ más de $4000$ valores de $H_i+G_i$ en $[a_i-\eta,a_i+\alpha]$ separados por al menos $r_0$. En celdas de paso $p_0=r_0/4$ son posiciones de celdas distintas, incluso asignando una sola celda por frontera. En alguna clase módulo cuatro se obtienen al menos $1000$ supremos en la franja y ningún supremo por encima del techo. Se usan **supremos** sobre las intersecciones efectivas con $[-L,L]$. El escalonado $G_i$ puede impedir que se alcancen. Las celdas de una clase, al alargarse un paso en cada lado sin recortar, tienen separación al menos $p_0$.

Se fija la clase completa y el índice antes de leer la exploración. Se remuestrea sólo la primera curva de Airy que da $H_i$, condicionando en las líneas inferiores, en su exterior y en $G_i$ independiente. La varianza es dos por unidad de la coordenada original porque la escala vertical al cuadrado coincide con la horizontal. El producto de puentes con orden se deduce remuestreando primero la envolvente y fijando después los intervalos intermedios, por la propiedad de Gibbs. No se fija el resto de los $H_j$.

En un puente libre de duración $3p_0$ se pueden pensar los tres incrementos de un browniano de varianza dos condicionados a la suma dada. $Z=(X_1-X_3)/2$ es independiente de esa suma, tiene varianza $p_0$ y covarianza con la altura en $x$ igual a $p_0\psi(x)$. La función $\psi$ de 198 vale uno en el tercio central y cero en las dos puntas exteriores. Por gaussianidad $Z$ es independiente del residuo $H-Z\psi$. Dados todos los residuos, la exigencia de Gibbs sólo trunca cada $Z$ por abajo, con un umbral propio por puente. Los $Z$ continúan independientes entre celdas en esta ley condicional. El supremo de la puntuación en la celda central es $d_j+Z_j$, omitiendo las celdas completamente inactivas.

La cota $|Z_j|\le D\sqrt{p_0}$ se pide en la ley original, con $D=C v^{5000}\le\ell^{-0.001}$ y coste de fallo $e$ por unión. En la cuenta condicional se incluye sólo en los éxitos de franja. Para precisar 209–213, sea $t=(a_i+\alpha-d_j)/\sqrt{p_0}$ y $r=(\alpha+\eta)/\sqrt{p_0}$. Si el éxito tiene masa positiva, $t\le D+r$ y el nivel inferior de truncamiento de la normal estándar es menor que $t$. La masa de normalización se cancela en $Q_j/P_j$. Para la cola normal $\overline\Phi$ se obtiene
$$
 \frac{Q_j}{P_j}
 \le \frac{\overline\Phi(t-r)}{\overline\Phi(t)}-1
 \le \exp(C(1+D+r)r)-1
 \le C'\ell^{0.006}.
$$
En efecto $\varphi(x)/\overline\Phi(x)\le C(1+x_+)$ por integración a derecha y $r=O(\ell^{0.494-0.487})$. El caso de una franja vacía es inmediato. La truncación superior artificial sobre $|Z_j|$ no se introduce en la ley condicionada ni en $P_j$.

Para un subconjunto de $m=1000$ éxitos se paga el producto de los $Q_j$ y el de $1-P_j$ en los restantes. La suma de productos de $m$ términos $P_j$ sin repetición es $\le(\sum_jP_j)^m/m!$. Con $x=\sum_jP_j$, el factor $x^m e^{m-x}$ está acotado por una constante dependiente sólo de $m$. Se obtiene $C_m\ell^6$ más la excepción original, suficiente para (Listas) tras sumar clases e índices, uniformemente a niveles fijos. Este argumento sería inválido si se eligiera el subconjunto a partir de la exploración y se usase todavía la independencia de los puentes.

### 4.3. Dónde se paga el resto

Para cada $P$ escribo $B_i=\mathbf1_{\{X_i(P)\le a_i\}}$, $D_i=\mathbf1_{\{m_i\le a_i\}}$ y $E_i=\mathbf1_{\{\widetilde m_i\le a_i\}}$. En buen control, si $a_j<m_j-\beta-\alpha$, los tres indicadores de $j$ son cero. Eso anula los dos productos y cada término $(B_i-D_i)\prod_{j\ne i}E_j$. Si ningún $B_i$ difiere de $D_i$ hay igualdad. Si alguno difiere, $|a_i-m_i|\le\alpha$, y para que la aproximación por términos lineales falle hace falta otro $j\ne i$ con $|a_j-m_j|\le\beta+\alpha$. De otro modo las otras coordenadas son idénticas en los tres productos. Esto demuestra las condiciones necesarias de 244–253, incluyendo los niveles de frontera.

Cuando además se cumplen $a_j\ge m_j-\beta-\alpha$ para todos los índices, cada marca aporta un testigo de valor al menos $m_i-\beta-\alpha-\eta\ge m_i-3\beta$. Cada componente contiene una marca y en incompatibilidad hay una componente con variación estricta de $H_k-H_1$. Por tanto basta exigir $\mathcal B$ con $C_0=2M$, condición sobre campos, y la proximidad de dos niveles independientes distintos. Se pueden eliminar el resto de las pruebas de selección. A campos fijos, la probabilidad de las dos franjas es $\le4\alpha(\beta+\alpha)/\lambda^2$. El resto está acotado en módulo por $2+k$. La unión en pares y §3.3 dan
$$
 C_k v^{49402}\ell^{\,0.497+0.485+0.974\cdot0.55}+e
 =C_k v^{49402}\ell^{1.5177}+e.
$$
Para $k=1$ la rama es vacía. Este costo se paga por paso, sin factor de cardinalidad de las listas.

En la diferencia de las dos leyes se cancelan los términos que sólo dependen de $m$, de los expuestos y de las decisiones, pues el exterior sigue siendo el mismo. Cero marcas da ambos indicadores iguales a uno en los controles. Para más de $M$ se descarta directamente la diferencia de indicadores completos por (Listas), dado que cualquiera de ellos igual a uno implica $m_i\le a_i+\alpha$ para todos. Sólo para las listas restantes se usan las comparaciones de 268–269. Cada término individual admite una elección distinta de curva base porque ya se trata de una suma de medias. No se suman aproximaciones de los productos de indicadores bajo leyes exteriores incompatibles entre sí.

## 5. Qué información de la hoja queda fuera, líneas 273–325

Para una lista y un índice base $i_*$ fijos antes de sortear el campo, la traslación y escala de [DOV 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) hacen $H=H_{i_*}$ igual a la primera línea parabólica en las unidades indicadas en 283. Se realiza la **hoja completa** en un solo ensamble por [DV v4, teorema 14.2, (14.3)–(14.4)](https://arxiv.org/pdf/2104.08210v4#page=108). Para orígenes positivos se usa $A$, para los negativos $A^*(u)=A(-u)$. No se introducen dos ensambles independientes. Esta representación de la hoja pasada es independiente del futuro, los niveles, la tolerancia y la losa de prueba.

Fijemos un origen racional $a>0$. Tomemos $u_0$ racional estrictamente anterior al primer intervalo y a las lecturas de interés. Para $n$ suficientemente grande la partida $b_n=-\sqrt{n/(2a)}$ precede a $u_0$. Por la convención de trayectorias de [DV, (2.1)–(2.3)](https://arxiv.org/pdf/2104.08210v4#page=25), separando el último salto se obtiene
$$
 A[(b_n,n)\to(u,1)]-A_1(u)
 =D_n(u)=\sup_{b_n\le x\le u}\big(Y_n(x)-A_1(x)\big),
$$
donde $Y_n$ usa sólo las líneas inferiores. Los saltos de duración cero están permitidos y el primer término de la derecha es continuo como función del destino, por optimización de sumas continuas en un simplex de tiempos reparametrizado en $[0,1]$. La diferencia $D_n(u)-D_n(u_0)$ se estabiliza en los destinos racionales y queda encerrada por los valores en racionales adyacentes para los demás destinos. Así converge en todo destino real a $M(u)-M(u_0)$ en un evento común de probabilidad uno, por monotonía de $D_n$ y continuidad de $M$.

### 5.1. Nivel inicial y propagación en el exterior

El promedio unilateral de 290–295 merece una comprobación propia. Para $S(a,u)$ el proceso $F(u)=S(a,u)+(u-a)^2$ tiene la ley de la primera curva estacionaria compensada por [DV, final de la demostración de 14.2](https://arxiv.org/pdf/2104.08210v4#page=110). La [definición 1.11 y proposición 1.13 de Corwin y Sun v2](https://arxiv.org/pdf/1405.0464v2#page=4) dan mezcla fuerte. En particular la traslación de paso uno y su inversa son ergódicas, propiedad que la mera ergodicidad bajo el grupo completo de tiempos reales no bastaría para deducir. El valor inicial es integrable por la cola de un punto. Por tanto
$$
 \frac1N\sum_{j=1}^N\big(S(a,u_0)-S(a,-j)-(-j-a)^2\big)
 =S(a,u_0)-\frac1N\sum_{j=1}^N F(-j)
 \ \longrightarrow\ S(a,u_0)-\mathbb E A_1(0).
$$
Tras omitir los finitos $-j>u_0$, cada diferencia de hoja es medible por (14.3) en las líneas inferiores completas y la primera sólo hasta $u_0$. Así se recupera $M(u_0)$ con su nivel propio, sin conocer la primera curva libre.

Para $u_0\le c\le u$ en un mismo tramo exterior de la orientación de lectura,
$$
 M^{(n)}(u)=\max\left(M^{(n)}(c),\
       M(u_0)+\sup_{c\le x\le u}
          (Y_n(x)-D_n(u_0)-A_1(x))\right).
$$
El segundo término es exterior. El límite superior del máximo de dos sucesiones es el máximo de sus límites superiores. El primer término converge, de modo que (Propagar) vale con el límite superior del segundo, posiblemente $-\infty$. No puede dar $+\infty$ salvo en un conjunto nulo. Para $a$ real se toman primero racionales deterministas que converjan a él y se repite el paso con el límite superior por continuidad de la hoja. En la orientación reflejada la información anterior procede de la derecha de la coordenada original, con la misma fórmula de máximo y el mismo signo. Para orígenes iguales al base la diferencia es cero.

En una brecha exterior se toma el extremo anterior del intervalo remuestreado en la orientación correspondiente, o bien $u_0$ si no hay ninguno. $x\mapsto\max(x,K(c,u))$ es una contracción para el error absoluto. Por consiguiente las muchas lecturas exteriores pueden reconstruirse sin publicar una variable de código por nodo. El escalar exterior $K(c,u)$ nunca pasa a ser el umbral de una prueba de (Masas).

### 5.2. Aproximación por máximos finitos

Se guardan a lo sumo $12M$ posiciones por diferencia, entre dos extremos por componente y $10M$ expuestos interiores. Por continuidad en el origen y la convergencia anterior se pueden elegir para cada lista, $i_*$ y parámetros deterministas aproximaciones racionales y luego profundidades finitas que den error simultáneo $\le\xi$ con probabilidad de fallo $\le\ell^{2N}$. La elección se hace en la ley original antes de los cortes y de fijar el exterior aleatorio. Las profundidades pueden depender de las posiciones, de $T$ y de la lista, pues la cota que se cobrará por la masa no depende de ellas. No se da por supuesta convergencia uniforme en los orígenes ni se integran elecciones no medibles en los niveles aleatorios.

En las unidades de (Corridos) y con $b\ge M(u_0)$, la prueba $M^{(n)}(u)\le b$ equivale a
$$
 A_1(x)\ge Y_n(x)-D_n(u_0)+M(u_0)-b
                    \quad (u_0\le x\le u).
$$
Para $b<M(u_0)$ es imposible. El tramo de $b_n$ a $u_0$ sólo entra mediante datos exteriores. En particular los cambios de línea internos a $Y_n$ no demandan código ni restricciones en otras curvas libres. Los supremos, límites y pruebas de tramos continuos son medibles por posiciones densas y extremos. Se usan versiones en todo el espacio, pagando la probabilidad del error de aproximar, sin integrar un indicador adicional de acierto.

## 6. Aceptación y representación conjunta, líneas 327–404

### 6.1. La cota de una línea

Verifiqué la especialización de N328, 163–210. Tras trasladar el inicio e incorporar la corrección afín de la parábola a ambas líneas, basta el intervalo $[0,1]$ dentro de $[-S,S]$. Sea $\nu$ la ley libre con los extremos $x,y$ fijados y $f_2$ la segunda curva fijada. Sea $N_0$ el orden en $[-S,0]\cup[1,S]$ y $N$ el orden completo. El puente interior está libre dados los dos tramos exteriores bajo $\nu(\cdot\mid N_0)$. En casi toda muestra de esos tramos sus extremos son estrictamente admisibles, así que $Z_I>0$ por soporte. La ley de los tramos exteriores bajo $\nu(\cdot\mid N)$ tiene respecto de la anterior densidad $Z_I/\nu(N\mid N_0)$. De ahí
$$
 \mathbb E[Z_I^{-1}\mid\mathcal F_{[-S,S]}]=\nu(N_0)/\nu(N).
$$
Es esencial que la ley de la esperanza de la izquierda sea la de Gibbs con orden completo.

Con $D,B$ de 338–339, se suben ambos extremos exteriores en $B+2\sqrt S$. Una desviación absoluta $\le\sqrt S/3$ respecto de la cuerda elevada en todo $[-S,S]$ tiene probabilidad absoluta positiva y asegura $N_0$ y las cotas $U\le x+CB,\ W\le y+CB$ en $U=H(0)$, $W=H(1)$. En efecto $B$ cubre la oscilación de la barrera y $|x-y|$. Condicionar la ley elevada en $N_0$ mantiene este minorante de la probabilidad de ambas cotas. Al bajar de nuevo los extremos, las pruebas son decrecientes y se aplica la monotonía de Corwin y Hammond comprobada en §2.2.

Bajo el orden exterior original, en esa región de masa positiva se suben ahora los dos valores interiores en $D$, dejando iguales las tres desviaciones respecto de las cuerdas. La imagen conserva $N_0$. La densidad de los cortes cambia en una razón de logaritmo
$$
 -\frac{2D(U-x)+D^2}{4S}
 -\frac{2D(W-y)+D^2}{4(S-1)}
 \ge -C(D^2+DB)/S.
$$
Se cancela el costo del tramo central. Sus dos extremos desplazados superan el máximo de la barrera interior por al menos uno, y en la imagen su desviación sigue libre porque los requisitos usados sólo miraron los tramos exteriores y sus extremos. Una probabilidad absoluta positiva alcanza para el orden central.

Por (O2), $D\le C(1+U_0)$, $B\le C(S^2+\sqrt S\,U_0)$ con cola $C e^{-c u^2}$ para $U_0$. El término cruzado $S U_0$ se absorbe en $C S^{5/2}+C S^{-1/2}U_0^2$ y quedan $C_S+C' S^{-1/2}U_0^2$ en el exponente. Basta $S$ grande fijo. Para un intervalo más corto contenido en uno de longitud uno se repite la identidad de cociente condicionando en el exterior del mayor. El numerador está acotado por uno y el denominador es su aceptación. Esto prueba (Una aceptación) uniformemente. Dado $|J_j|/s^{2/3}\le1$, la unión sobre $j$ de $Z_j<\ell^{D_2}$ cuesta $\le C M\ell^{D_2}$ en la ley exterior ordinaria. No se necesita un momento del producto de los inversos para $M$ arbitrario.

### 6.2. Identidad de medidas

Para abreviar, sean $U_j=f(u_j)$, $W_j=f(w_j)$ y $\Delta_j=u_{j+1}-w_j$. Las alturas de $H$ en las puntas interiores son $c_j+U_j,c_j+W_j$. Los $c_j$ de 351–353 dependen sólo de las puntas exteriores, y el cambio de variables tiene jacobiano uno. Cada puente libre de $J_j$, desintegrado en esas puntas, aporta a la densidad respecto de $dU_j\,dW_j$ el factor
$$
 \frac{g_{h'}(c_j+U_j-a'_j)\,
       g_{w_j-u_j}(W_j-U_j)\,
       g_{h'}(b'_j-c_j-W_j)}
      {g_{r_j-l_j}(b'_j-a'_j)} .
$$
Dadas las puntas, las desviaciones de los tres trozos son puentes libres independientes. Para Gibbs se incluye el indicador de orden en los trozos **reales** y el divisor $Z_j$. Las componentes son independientes dado su exterior por remuestreo de la envolvente y fijación de sus huecos.

En cambio bajo $\mu$, reanclar el nivel Lebesgue en $u_1$ traslada ese nivel por una constante a incrementos fijos. La densidad de todas las puntas respecto del producto Lebesgue es
$$
 \prod_j g_{w_j-u_j}(W_j-U_j)
 \prod_{j<n}g_{\Delta_j}(U_{j+1}-W_j).
$$
Su ley a puntas fijas contiene los puentes en los $K_j$, otros independientes en los huecos y las dos prolongaciones brownianas. El cociente da exactamente $\mathcal D$ de 360–371, con el producto de inversos de los huecos. Para $n=1$ ese producto es vacío. Las desviaciones libres de los conectores se integran en una probabilidad adicional. Al multiplicar por $\mathcal D$ y el orden e integrar las variables adicionales se recupera la ley condicional verdadera de $H$. La construcción de la hoja a partir de ese ensamble recupera la ley conjunta de las diferencias. La ley de $f$ con desviaciones de conectores ya fijadas no tiene por qué tener masa uno. Las estimaciones probabilísticas sobre los datos originales se usan al integrar la representación completa.

### 6.3. Cortes, huecos y maximización sobre el browniano entero

Los incrementos de las dos puntas exteriores y de cada conector se cortan en la distribución de $H$, a orden $\sqrt{r_0\log(1/\ell)}$ y $\sqrt{h'\log(1/\ell)}$, respectivamente. En las coordenadas del ensamble, para un tramo de longitud $b$ en la losa se tiene $l'=b/s^{2/3}$, con $\log_+(1/l')\le C\log(1/\ell)$ en estos tramos. El cambio de altura $s^{1/3}$ cancela la raíz de la escala espacial en (O2). La variación de la parábola es $O(v^{800} b)=o(\sqrt b)$ porque $b\le 2Mr_0$. Por tanto un $C_N$ suficientemente grande da costo $\ell^{2N}$ hasta constantes para cada lista. El corte de los conectores se hace mediante dos intervalos separados.

La elección de niveles satisface exactamente
$$
 a'_{j+1}-c_{j+1}=b'_j-c_j,\qquad
 b'_j-c_j=\sum_{i\le j}(b'_i-a'_i).
$$
En los cortes, $|U_{j+1}-W_j|\le2C_N\sqrt{h'\log(1/\ell)}$ y $2h'\le\Delta_j\le5L$. Sin ese reanclaje las densidades inversas de brechas pequeñas podrían crecer más que cualquier potencia. Ahora los denominadores y las derivadas logarítmicas están controlados en cada caja de puntas. En §9 doy los exponentes.

Con las puntas fijadas en sus cortes, el puente añadido en un hueco tiene una cuerda cuya variación a distancia $q$ es $\le C_N q\sqrt{h'\log(1/\ell)}/(2h')=o(\sqrt q)$. La desviación se controla como browniano menos su cuerda aleatoria, con oscilación $\le Cv\sqrt q$ sobre cada celda de paso $q$ salvo $e$ por reflexión y unión. En los $K_j$ rigen los incrementos de $H$. Los intervalos interiores y huecos tienen longitudes $\gg q$, así que sólo un número acotado de piezas interviene en cada celda. Las prolongaciones exteriores tienen, además de esta cota local, el control $v+|x-x_0|$ para el módulo del incremento desde su extremo, con fallo $\le 2e^{-v}$ por el máximo con deriva de un browniano de varianza dos. En la envolvente de los $K_j$, $|f|$ es $\le C_M v^{5000}$ salvo $e$ en los controles usados, por la cota de $H$, los desplazamientos y los puentes de largo a lo sumo $5L$. Se utilizan estas estimaciones en la medida conjunta verdadera, sin pedirlas después de desarrollar la densidad en coeficientes firmados.

El descuento de (Centro corto) absorbe los incrementos de $f$ por la cuenta de §3.1. Fuera de $[-2L,2L]$ las puntas extremas están en $[-L-o(1),L+o(1)]$ y $|z|\le L$, de modo que basta absorber el crecimiento lineal exterior y los costos de altura en $8|x-z|/\sqrt\ell$. En $C\cap J_j$ queda así sólo $|x-z|<q$, dentro de $K_j$ por el margen de §4.1. Allí $H(x)=c_j+f(x)$. Aplicado también (Aproximar) a $H$, esto da (Trasladar salida). La comparación de masas se hará para la acción **sin** restricción de orígenes. Los huecos de la medida común no se desactivan ni se sujetan a una barrera de entrada.

## 7. De los datos a una prueba de (Masas), líneas 406–448

### 7.1. Signos y extremos

Se fijan exterior, niveles, tolerancia y desviaciones de conectores. En $K_j$ una cota inferior sobre $H(x)$ es una sobre $f(x)$ después de restar $c_j$. En un conector, con $p$ su punta interior y $t(x)$ la fracción lineal desde la punta exterior hacia ella, la altura es
$$
 H(x)=(1-t(x))H_{\rm ext}+t(x)(c_j+f(p))+\text{desviación}(x).
$$
En los dos conectores $0\le t(x)\le1$. A $t(x)=0$ sólo se verifica un dato exterior. Para $t(x)>0$ se divide por un número positivo y se obtiene una cota inferior sobre $f(p)$. Múltiples restricciones se combinan por supremo. Esto vale tanto para el orden de Gibbs como para los nodos de $H$ y las desigualdades de §5.2, incluso cuando se leen hacia atrás. Ni las puntas de los huecos ni $Y_n$ introducen una variable adicional de la losa central.

La condición estricta del puente de cada $J_j$ sobre una barrera continua fija se puede sustituir por la débil en la integral. A extremos estrictos, se descompone el puente en su desviación normal en el punto medio multiplicada por la función triangular positiva en el interior, más un residuo independiente. Dado el residuo, tocar sin atravesar exige a la normal el único valor del supremo del umbral dividido por la función triangular. Un contacto necesariamente es interior y la normal es continua. Se aplica esto antes de fijar las desviaciones de conectores. Por tanto el cambio cuesta cero en la representación integrada. Tampoco es necesario afirmar ausencia de átomos en los máximos corridos.

Para los valores de $f$ y $H$ la caja $[u,w)$ se desarrolla como diferencia de los indicadores de $\ge u$ y $\ge w$. Para las diferencias aproximadas de perfiles se usa $(u,w]$ y la diferencia de los de $\le w$ y $\le u$. Si es necesario se deja margen en las dos cotas globales de codificación. Los cortes de puntas admiten cualquier convención en el borde por la densidad de las puntas de los puentes. Se conserva la disjunción de las cajas. Las decisiones de marca, rama y demás factores son funciones arbitrarias del código y los datos fijos. No se necesita ninguna monotonía de estas decisiones como funciones de la curva.

### 7.2. Orden para cortar las barreras altas

Este es el paso donde una expansión prematura perdería la medida que controla el error. Sea $U=\ell^{-D_3}$ y considérese la integral de un término con la densidad constante de una caja de puntas $B$. Procede el siguiente orden.

1. Se conserva el orden de Gibbs y se añade $f\ge-U$ en todos los $K_j$, a costo $e$ en la ley verdadera. Se mantiene este piso en cada término y en las puntas. En particular se pueden elevar a $-U$ las barreras más bajas sin cambio adicional.
2. Dejando intacto $\mathbf1_B$, se desarrollan por diferencias las otras variables. Si una prueba obliga a $f(x)>U$ en algún $K_j$, se omite ese término. Esto incluye un umbral después de dividir por $t(x)>0$ en un conector, por pequeño que sea el coeficiente. Si lo exige el orden se puede omitir la caja entera. Un supremo $+\infty$ es imposible para puntas finitas. Sólo se decide la omisión mirando barreras dadas por el exterior y los conectores, no la muestra de $f$.
3. En valor absoluto el error de una omisión queda limitado por dos veces la masa verdadera de $\{\sup_{\cup K_j}f>U\}$ en esa caja de puntas. En efecto aún se tienen el orden y $\mathbf1_B$, todos los otros indicadores son $\le1$ y la densidad constante es $\le 2\mathcal D$ en $B$. Integrando y sumando cajas de puntas disjuntas se puede usar la ley de $H$. El evento de exceso tiene costo $e$ a cualquier potencia solicitada, pues en los $K_j$ se tiene $f=H-c_j$ y los $c_j$ son sumas de una cantidad fija de valores de $H$. Este control procede directamente de las alturas verdaderas, sin incorporar los fallos de aceptación, precisión de máximos corridos ni cortes gaussianos con sus exponentes ya fijados. Es suficiente para absorber el número polinómico de otros códigos.
4. Sólo entonces se desarrolla $\mathbf1_B$ por diferencias. Sus niveles son polinómicos por §6.3. Aunque desaparezcan las cotas superiores sobre las puntas, queda siempre el piso en $K_j$ y quedan barreras inferiores de niveles acotados. Los puntos exteriores a $\cup K_j$ tienen barrera $-\infty$.

Este orden comprueba 425–429 sin acotar el valor de la LPP finita en las líneas inferiores y sin una estimación bajo una ley de nivel Lebesgue sola para el exceso.

### 7.3. Salida y masa finita de las pruebas

Para el término conjunto se tiene $0\le\Delta_{J_j}(H_i-H_1)\le\upsilon$ en compatibilidad verdadera. Así, para cada $z\in C\cap J_j$, el reemplazo de $(P H_i)(z)$ por
$$
 (P f)(z)+c_j+\widehat M_i(l_j)
$$
cuesta a lo sumo $\upsilon+2\xi$ en los controles, por las dos localizaciones en $|x-z|<q$ y el código del desplazamiento. En el término individual de índice base $i$ es una identidad con desplazamiento cero. Al pasar todos los términos al mismo lado se obtiene precisamente el mínimo de techos de 435–437, o el único techo individual. $C$ es no vacío para todas estas listas. Los valores $G_i(z)$ se toman en la columna futura ordinaria original. Su acceso y sus cotas de altura en la ventana se pueden exigir como condición sobre el exterior independiente del centro.

Para la entrada se puede usar una familia numerable de pruebas gracias a la continuidad en los tramos de $Y_n$ y de las curvas, conservando los nodos aislados y los extremos. Los supremos de umbrales de los conectores son medibles por aproximación sobre cerrados donde $t(x)\ge1/m$ y luego unión en $m$. Para la salida se conservan los cortes de celdas y los extremos con el valor real que les da el piso. En el interior de cada pieza sirven listas densas. El futuro es escalonado. La salida del centro de OSBD es escalonada en esas mismas filas de corte y la de $R$ es continua casi seguramente por coercividad, pues el browniano con nivel crece a lo sumo linealmente. No se confunden en una frontera las dos filas vecinas. El conjunto de restricciones contiene al menos una inferior y una superior en cada término desarrollado.

Para ver directamente que el límite decreciente de pruebas finitas es legítimo, una sola exigencia $f(x)\ge b$ y otra $(P f)(y)\le g$ dejan, al integrar el nivel de $f=z+\beta$, una longitud
$$
 [g-P\beta(y)-b+\beta(x)]_+ .
$$
Es integrable en cada ley. En OSBD se puede minorar $P\beta(y)$ por la opción de permanencia en la fila física de $y$, con un desplazamiento determinista finito. En $R$ basta la diagonal y su momento. Se preservan dos pruebas fijas de este tipo desde la primera lista. Incluso después de quitar la caja de puntas no hay sustracción de masas infinitas.

Al dividir posiciones por $\ell=d^{2/3}$ y alturas por $\sqrt\ell$, los incrementos brownianos vuelven a tener varianza dos por unidad y $dz=\sqrt\ell\,dz'$ para el nivel. La fase es $\{\theta+cTs\}$ por §3.1. (Masas) se aplica para $S=Td$ a cada término finito, con techo sólo en las posiciones activas de salida. Su costo es $C\sqrt\ell\,(Td)^{-\zeta}$, uniforme en la cardinalidad, y pasa al límite por continuidad de la medida desde arriba. A exterior fijo el coeficiente es el mismo para ambos centros. Después se integra en la probabilidad de los conectores y del exterior, sin requerir acoplamientos medibles. Esto prueba (Pagar).

## 8. Estabilidad y contabilidad, líneas 450–479

A lista determinista se usan códigos a resolución $\xi$ en las variables de §5.2, los valores interiores expuestos de $H$ y las puntas de $f$. La aproximación de (Corridos) y el representante de la caja cuestan $\le2\xi$ en cada $M_i$, simultáneamente salvo el fallo elegido antes de codificar. (Propagar) conserva este mismo error para los nodos exteriores. El costo de $H_i$ es $\le3\xi$, incluyendo la lectura de $H$ cuando corresponde.

Se comparan los indicadores verdaderos y codificados en la medida original, aumentada por los puentes de relleno. Las siguientes cotas se pagan quitando primero los demás indicadores y conservando sólo condiciones necesarias para que cambie la decisión.

* Para alterar la regla de exploración en esta lista hace falta que en alguno de sus nodos expuestos un $a_i$ esté a distancia $\le3\xi$ del valor verdadero $H_i(p)+G_i(p)+\eta$. Para alterar un factor de $\widetilde m_j$ basta la misma cuenta sin $\eta$. Estas cantidades verdaderas en los nodos de una lista prefijada son independientes de los niveles. Se paga $C_k\ell^{-D_4}\xi/\lambda$.
* En la prueba de rama basta el error de los incrementos extremos de $M_k-M_1$, a lo sumo $8\xi$. Se paga $16n\xi\ell^{-D_0}$ usando la uniforme independiente $\upsilon$. No se pide densidad cerca de cero de una diferencia de perfiles.
* Si no cambió la decisión de lista, cuando ésta es la verdadera basta leer el supremo de salida en $C$ por §4.1. Sin cambio de rama se usa compatibilidad verdadera en la comparación conjunta de §7.3. Para que altere el indicador se necesita que alguna coordenada del verdadero supremo restringido a ese $C$ diste $\le 2\ell^{D_0}+2\xi$ de $a_i$. Al quitar el indicador de selección de la lista se trata otra vez de un supremo sobre un conjunto fijo independiente de los niveles. El costo es $\le C k(\ell^{D_0}+\xi)/\lambda$. Para las comparaciones individuales no se redondea la salida.

Las aproximaciones no necesitan definirse mediante una selección que respete todas las propiedades de la hoja para un código imposible. Basta una regla medible de decisión por representantes, con los mismos tests en ambas leyes. Se paga el error sobre muestras verdaderas antes de desarrollar las cajas. Del mismo modo, los requisitos geométricos que involucran el centro, la exactitud de los máximos corridos y los controles de los huecos se usan sólo para acotar los errores. No se agregan como restricciones al test de (Masas).

## 9. Comprobación de que hay un único horizonte suficiente

La siguiente es una elección holgada para auditar los cuantificadores de 454–459. Denoto por $\rho_s,\zeta,\omega$ los exponentes positivos de N321, N293 y la regularidad de forma de N245 en los compactos ampliados necesarios. No se requieren valores numéricos para ellos.

1. Tomar $\epsilon=10^{-9}$. Entonces $v^{5000}=\ell^{-0.000005}$ y todas las pérdidas de §3.1 caben en los márgenes estrictos de las potencias. Se tiene $Q\le V^{-1000}$ para $\ell$ pequeño, $\log(1/Q)\le V$, $|J_j|/s^{2/3}=o(1)$ y $v^{49402}\ell^{1.5177}=\ell^{1.517650598}$. Las constantes que dependen de $k,K$ quedan fijas. Los costos con orden de momento arbitrario se toman a umbral $v$ después de fijarlo.
2. Sirven $D_4=2$, $D_1=3M$, pues hay $O(1+L/h')=O(\ell^{-0.992-600\epsilon})$ nodos y se eligen a lo sumo $M$ marcas. Tomar $N=D_1+D_4+21$, $D_0=D_2=3N$ y los cortes gaussianos de §6.3 a precisión $\ell^{2N}$. Sea $C_N\ge1$ una constante común de dichos cortes por separado en cada conector. Para el límite de alturas de codificación y el piso común basta $D_3=10$, con margen para las cantidades que sólo se usan como niveles de salida. En efecto las alturas verdaderas y los desplazamientos se acotan por $C_M v^{5000}$ salvo $e$, y $|a_i|\le\ell^{-1}+1$ tras truncar los niveles. Las aproximaciones de las diferencias se limitan con margen después de fijar su error en la ley original.
3. En la caja de puntas, cada derivada de $\log\mathcal D$ es $O_M(C_N\sqrt{\log(1/\ell)}/\sqrt{h'})$, por los dos cortes y $\Delta_j\ge2h'$. Se puede tomar $D_6=1$ en la razón de densidades. Sirve $D_5=7N$ para $\xi=\ell^{D_5}$. En cada caja de puntas la razón máximo a mínimo es $\le\exp(C_{M,N}\ell^{-1}\xi)\le1+\ell^{2N}$. Así, antes de la expansión, el error de sustituir la densidad por una constante se integra con la masa original de cada caja y cuesta en total $O(\ell^{2N})$ por lista. También se pueden fijar ahora las profundidades finitas de §5.2 con error $\xi$ salvo $\ell^{2N}$, eligiéndolas para cada lista y cada valor determinista de los parámetros. Con estas potencias todos los costos de §8 son $O_k(\ell^N)$ antes de sumar listas.
4. Para acotar el costo de (Pagar), los factores $Z_j^{-1}$ cuestan $\ell^{-D_2}$ cada uno. Se tiene
$$
 g_{|J_j|}(b'_j-a'_j)^{-1}\le C_M\ell^{-C_N^2/4},\qquad
 g_{\Delta_j}(U_{j+1}-W_j)^{-1}\le C\sqrt L\,\ell^{-C_N^2/2}.
$$
Las dos densidades de conector de cada componente cuestan juntas $C/h'$. La densidad está acotada por $C_{M,N}\ell^{-D_{\rm den}}$ con $D_{\rm den}=M(D_2+2C_N^2+5)$. Hay a lo sumo $12M(k+1)$ variables escalares de código por §4 y §5, incluidas las puntas. Sus cajas y el desarrollo en diferencias admiten en total la cota $C_{M,k}\ell^{-D_{\rm cod}}$ con $D_{\rm cod}=16M(k+1)(D_3+D_5+2)$. La cantidad de nodos expuestos **fuera** de los intervalos no aparece en este exponente. Después de las omisiones de §7.2, en unidades del tramo todas las posiciones y alturas de (Masas) son $\le C_M\ell^{-11}$ en módulo, incluyendo los niveles de las pruebas de puntas.
5. Se pueden exigir simultáneamente
$$
 \begin{aligned}
 A_*&>1000,\qquad A_*\omega/3>100,\\
 \rho_s(A_*-200\epsilon)&>4N+6,\\
 \zeta(A_*-3/2)&>D_{\rm den}+D_{\rm cod}+4N+12 .
 \end{aligned}
$$
La primera línea absorbe las potencias físicas del módulo y los errores de cartas en (Inversión) y (Columna), incluso aplicando un módulo espacial de exponente $1/3$ a los errores de argumento. La segunda basta para la transferencia de la columna y sus uniones. La última usa $Td\ge\ell^{-(A_*-3/2)}$, cubre el dominio de (Masas) y deja costo $\le C\ell^{2N}$ por lista tras multiplicar por los coeficientes. Se puede aumentar $A_*$ si se exigen otras precisiones. Los errores de altura en la omisión de barreras se pagan por momentos de orden que absorba $D_{\rm cod}$, usando §7.2. Para las restantes uniones de excepciones del tipo $e$ también se eligen órdenes después de todos estos exponentes. La elección de los momentos no cambia las potencias de $v$ en los umbrales.

Se obtiene por paso un error acotado por $C_k(\ell^{N-D_1}+\ell^5+\ell^{1.51})$ más las excepciones de precisión arbitraria. La suma sobre a lo sumo $l=\ell^{-3/2}$ tramos cuesta $O_k(\ell^{0.01})$. Se conservan los mismos niveles promediados en todos los tramos. La comparación por términos no exige un acoplamiento simultáneo de los tramos de todo el telescopio.

## 10. Extremos, transporte y alcance, líneas 481–491

El redondeo de $\gamma=d\lceil v^{-200}/d\rceil$ asegura que $\gamma,1-\gamma$ están en la malla y que $\gamma\le2v^{-200}$ para $\ell$ pequeño. En el primer extremo se mantiene común $A_{\gamma,1}(\cdot;y_i)$ y se compara la acción de los dos cortos desde $x_i$. El competidor $z=x_i$ usa la fila $i_\gamma(x_i)$ de corte, a desplazamiento $cT\gamma+O(1)$ de la inicial. En el otro extremo se mantiene común $R_{0,1-\gamma}(x_i;\cdot)$ y los cortos hacia $y_i$ tienen competidor $z=y_i$. El techo corto y el piso diagonal disponibles en §3.1 excluyen $|z-x_0|\ge v^{-40}$, pues $\gamma^{-1/3}v^{-40}\ge2^{-1/3}v^{80/3}\gg v^4$. Sobre el tramo largo, de duración $>1/2$, el compacto es fijo. Su variación a esa distancia cuesta $\le Cv(v^{-40\cdot0.499}+T^{-1/50})=O(v^{-18})$. En particular está cubierta la **entrada** de la columna larga de OSBD. También $v^2\gamma^{1/3}=O(v^{-194/3})$. Las dos comparaciones de extremos cambian las probabilidades promediadas en $O_k(v^{-18}/\lambda)$ al unir en las coordenadas y quitar los fallos. El crudo directo se compone en acceso y se puede pagar la falta de acceso por la cota del indicador.

La truncación preliminar de niveles a $[-\ell^{-1},\ell^{-1}]$ cuesta $e$ por los momentos finales de todo orden, [60, 181–198](../prueba/60_compacidad.md) y el acceso. Las dos cajas de promedios encajonan la probabilidad puntual por monotonía. Basta pagar las franjas marginales en la referencia. Por [N321, 237–243](mejora_semilla.md) con $D^3=a'\log(1/\lambda)$ y $a'>0$ pequeño, cuestan $\le C_k\lambda^{\eta_0}$ para algún $\eta_0>0$ local. La referencia usa las posiciones $y_i-x_i$ de un compacto fijo. El rango requerido para $D$ cabe en el de N321. El resultado queda acotado por
$$
 C_k\big(\ell^{0.01}+\ell^{17\epsilon}+\ell^{\epsilon\eta_0}\big)
$$
ajustando los errores menores. Con $l=\lfloor T^{1/A_*}\rfloor$ se cumple $\ell^{-A_*}=l^{2A_*/3}\le T^{2/3}\le T$ y $\ell\asymp T^{-2/(3A_*)}$. Resulta una potencia positiva para (Matriz-potencia).

El acceso simultáneo se controla por el cono y unión en las parejas de filas del compacto. Pasar al piso conserva los indicadores en ese acceso y normalizar sobre él altera la probabilidad de cualquier evento a lo sumo en la probabilidad del fallo. Para interpolar basta desplazar los niveles en $\pm T^{-1/80}$ y usar Markov con el error $O(T^{-1/40})$, seguido de la misma anticoncentración de referencia. Tomando $\rho$ común a estas versiones reales, las cajas de [N321, 356](mejora_semilla.md) tienen lado $\le T^{-\rho/(4k)}$ y probabilidad no emparejada total $O_k(T^{-\rho/2})$ por diferencias de rectángulos y momentos altos en las colas. Por Hölder con momentos de orden $2p$ se puede tomar en $W_p$ el exponente $\min(\rho/(4k),\rho/(4p))$. La expansión de diferencias de monomios y Hölder dan los momentos conjuntos fijos. Las repeticiones y parejas que coinciden en una fila por redondeo no causan divisiones por distancias. El argumento no da una potencia uniforme en la dimensión ni para el supremo sobre consultas de cuatro variables.

## 11. Fuentes locales y versiones

Las referencias de líneas, fecha de modificación en Chile y SHA-256 corresponden a los archivos de `avances/auditoria_kpz/`. Para las fuentes externas se indican junto a los argumentos la versión y el enunciado utilizado. La lectura de N326 y las comprobaciones de 60–61 se hicieron en continuidad con N343. En N328 sólo se necesita la vía del cuadrángulo estricto y las estimaciones de las líneas. La extensión al evento general de geodésicas con extremos compartidos no es una premisa de este dictamen.

| Archivo | Líneas | Modificación | SHA-256 |
|---|---|---|---|
| `lecturas/potencia_matriz.md` | 1–517 | 2026-12-15T04:56:19.086470-03:00 | `8a0facb39248921963f579d4d2cd68e24860e6ec1a0db993cc3f3fa1bca83f34` |
| `alternativas/finito_barreras.md` | 5–34, 172–196 | 2026-12-15T03:33:52.761764-03:00 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| `alternativas/finito_entrada.md` | 18–44, 68–70, 83–90 | 2026-12-15T03:25:44.803594-03:00 | `1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b` |
| `alternativas/potencia.md` | 1–27 | 2026-12-15T01:15:26.613048-03:00 | `93d0ac1ebf1a3cfbc75640b48c241f883dadc4a4d6237771b06ce214ffe4adb4` |
| `lecturas/mejora_semilla.md` | 1–40, 165–244, 314–360 | 2026-12-15T04:16:32.132221-03:00 | `6ae2dc10ccfe8cfbfe4b1d1f47ae978d0a31e129537aa3c977c3fa59de48f184` |
| `lecturas/revisar_potencia_semilla.md` | 121–179 y lectura propia previa | 2026-12-15T04:34:24.907185-03:00 | `49ef1030289a6a88a2cd62bcb5221dc83fbe1c706d8e4e525706906f47e0823f` |
| `lecturas/separacion_airy.md` | 1–384, en particular 27–209, 241–365 | 2026-12-15T04:35:44.967193-03:00 | `1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a` |
| `lecturas/revisar_separacion_airy.md` | 1–416, en particular §§2–6 y 8–9 | 2026-12-15T04:59:45.569118-03:00 | `e5124d2977ac5729efe7da509e96b2d7c0d3a72bc0696b2c0c2fdfbb2960b6d0` |
| `lecturas/disjuntas.md` | 1–312 | 2026-12-15T04:43:38.847043-03:00 | `fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4` |
| `prueba/01_modelo.md` | 1–42 | 2026-12-14T18:43:33.111771-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `prueba/60_compacidad.md` | 1–202 | 2026-12-14T18:25:20.142475-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| `prueba/61_conversion.md` | 1–79 | 2026-12-14T23:02:18.471511-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| `prueba/70_interfaces.md` | 38–62 | 2026-12-15T00:52:20.153603-03:00 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `prueba/74_osbd.md` | 1–22 | 2026-12-14T22:45:07.819386-03:00 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
