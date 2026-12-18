# Revisión independiente de [395] · Comparación con pesos integrados

**Dictamen favorable** para [395, §§1–4](395_comparacion_con_pesos_integrados_en_una_lista_de_intervalos.md) `4edc0e89e65f39ab491623e9a25808e71f981445b71199c0dd77958d4e20a17e`. La desigualdad (2) se deduce de los insumos indicados. No encuentro una objeción matemática pendiente en esta versión. Vale como diferencia de integrales para cada lista determinista, uniformemente en los datos permitidos. El exponente exigido al horizonte se elige después del orden de precisión. No se obtiene la misma cota para una ley condicionada a realizar una lista de probabilidad pequeña.

## 1. Fuentes y alcance

Las siguientes huellas son prefijos SHA-256. Cotejé los enunciados utilizados y las respectivas unidades.

* En el eje, [381](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) `83d506387d026a6a`, [382](382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) `94fe0cb3cc1559c9`, [393](393_intercambio_a_horizonte_polinomico_con_tiempo_reducido.md) `d08bd260af7289fa`, [394](394_pruebas_exactas_para_las_diferencias_de_la_hoja_de_airy.md) `59b55d2e36f0b7bb`. Las revisiones [revision_393](revision_393.md) `7153d5d5b5afb524`, [revision_394](revision_394.md) `66488288169f8dca` corresponden a las mismas dos últimas versiones.
* En la línea a densidad fija, [N328](../../avances/auditoria_kpz/lecturas/disjuntas.md) `fd20862db06b1671`, [N340](../../avances/auditoria_kpz/lecturas/potencia_matriz.md) `8a0facb392489219`, [N349](../../avances/auditoria_kpz/lecturas/revisar_matriz.md) `9c9462615b84e521`, [N348](../../avances/auditoria_kpz/alternativas/potencia_campo.md) `e86719265f23ff2d`. Usé en particular N328 §§5–6, N340 §§7–9, N349 §§5–7 y N348 §7.
* En [la tabla de dependencias](../../avances/auditoria_kpz/DEPENDENCIAS.md) `91d9639fcf0bcb80` siguen verificados LT1–2, LZ6–10 y LW6. La huella global que dio [393] era la de una versión anterior de la tabla. Coinciden las huellas de las pruebas. El argumento de [395] toma la construcción browniana y el orden de las operaciones de esas fuentes. La comparación de masas uniforme hasta el eje se obtiene de [393, (6)] y [382], y la representación exacta de los niveles de [394, (4)].

Releí los tres cambios de §1 respecto de la primera versión examinada. La nueva redacción fija la ley común de la ampliación del exterior, precisa la medibilidad conjunta y da el rótulo LW6 de N348 §7. El primer punto importa incluso con $p=0$. Con dos leyes diferentes se podría tomar por peso una variable exterior que valiera siempre uno en un experimento y siempre cero en el otro. Con una sola salida, techo $b^{-D}$, origen y salida cero y $s$ fijo interior, la probabilidad de éxito tendería a uno por [393, (4)] y la ley de $H(0)$. El texto vigente excluye ese ejemplo.

Se considera el pasado con el ensamble acoplado, independiente de la losa central. Se pueden realizar las dos losas de prueba con el mismo pasado ampliado. Sólo se revela de éste la información de [394, §2] y la variable independiente adicional. Revelar arbitrariamente otras filas de la hoja en el interior antes del remuestreo podría destruir la ley de Gibbs. La formulación permite el futuro independiente. Permite también $U$ vacío, puntos repetidos, componentes sin salidas y orígenes iguales al base. El conjunto total de salidas debe seguir siendo no vacío. Para (1) se necesita el control en todo par de vectores, incluso fuera del soporte condicional de las lecturas, a exterior fijado. Esto permite evaluar el peso en los representantes. Si se usa una subcaja se considera su extensión por cero.

## 2. Puentes y aceptación

El [teorema 3.1 de Corwin y Hammond, v2](https://arxiv.org/pdf/1108.2291v2#page=12) divide la línea parabólica por $\sqrt2$ para obtener Gibbs de varianza uno. Deshacer ese factor da la densidad $g_t^0$ de (4). Trasladar el origen y escalar abscisa y altura por $s^{2/3},s^{1/3}$ conserva la difusión. También la conserva la corrección afín común a las líneas al recentrar una parábola. Condicionar el puente de la envolvente en los tramos complementarios deja puentes libres independientes en los $J_j$ antes de exigir el orden, y el orden se factoriza por intervalo. El exterior añadido es independiente y no produce una inclinación de esta ley.

La razón $|J_j|/s^{2/3}$ es a lo sumo $C_{m_0} b^{0.974-(400/3)\epsilon}$ porque $s\ge\gamma\ge v^{-200}$. Por tanto se aplica la aceptación unitaria hasta las duraciones menores admitidas. Verifiqué el argumento del inverso sin suponer un momento de un producto. En la escala unitaria uso $T$ para la semilongitud grande fija de §2, distinta del horizonte reducido de la losa. Bajo la ley libre $\nu$ en $[-T,T]$, la ley de los tramos exteriores al intervalo corto bajo orden completo tiene densidad $Z_I/\nu(N_1\mid N_0)$ respecto de su ley bajo orden sólo exterior. Los extremos admisibles son estrictos, y el soporte del puente da $Z_I>0$ allí. Integrar $1/Z_I$ bajo la ley con orden completo da $\nu(N_0)/\nu(N_1)$. Al ampliar el hueco a $[0,1]$ aumenta el numerador y el denominador se conserva.

Llamemos $x,y$ a las puntas largas y $U_0,W_0$ a las alturas en $0,1$. La monotonía por extremos del [lema 2.7 de Corwin y Hammond](https://arxiv.org/pdf/1108.2291v2#page=7) permite imponer orden únicamente sobre $[-T,0]\cup[1,T]$. Con los dos extremos elevados en $B_0+2\sqrt T$, una desviación absoluta de a lo sumo $\sqrt T/3$ respecto de la cuerda elevada asegura dicho orden y las cotas $U_0\le x+CB_0$, $W_0\le y+CB_0$. Esta intersección tiene probabilidad inferior constante antes de condicionar. Tras condicionar y volver a bajar los extremos queda un minorante constante para las dos cotas, que son decrecientes.

Sobre esa región se suben las alturas $U_0,W_0$ en $D_0$, preservando las tres desviaciones de las cuerdas. El jacobiano es uno. El logaritmo del cociente de densidades de los dos puntos es
$$
 -\frac{2D_0(U_0-x)+D_0^2}{4T}
 -\frac{2D_0(W_0-y)+D_0^2}{4(T-1)}
 \ \ge -C(D_0B_0+D_0^2)/T .
$$
Se conserva el orden exterior y la cuerda central queda al menos una unidad sobre toda la barrera del centro. La desviación central aún es libre y con probabilidad inferior constante su módulo es menor que uno. Esto da el minorante para $\nu(N_1\mid N_0)$ con el signo necesario. Por N328 (O2) en longitudes $1,2T$, añadiendo la parte determinista de la parábola, se pueden usar simultáneamente $D_0\le C(1+Z)$ y $B_0\le C(T^2+\sqrt T Z)$ con cola $C e^{-c z^2}$ para $Z$. El término $TZ$ se absorbe en $C T^{5/2}+C T^{-1/2}Z^2$, y la constante que multiplica a $T^{-1/2}Z^2$ es uniforme en $T$. Fijar $T$ grande permite integrar. La unión de los descartes por $Z_j<b^{2B}$ cuesta entonces $O_{m_0}(b^{2B})$ sin ninguna independencia entre aceptaciones.

## 3. Cálculo de la densidad y de sus cortes

Puse $X_j=f(u_j)$, $Y_j=f(w_j)$, $\delta_j=w_j-u_j$, $\Delta_j=u_{j+1}-w_j$. Bajo el puente libre de extremos $a'_j,b'_j$ la densidad de las dos puntas, en las variables trasladadas, es
$$
 \frac{g^0_{h'}(c_j+X_j-a'_j)\,g^0_{\delta_j}(Y_j-X_j)\,
 g^0_{h'}(b'_j-c_j-Y_j)}
 {g^0_{|J_j|}(b'_j-a'_j)} .
$$
Para Gibbs se añade el indicador del orden del puente completo y el divisor $Z_j$. En $\mu$ se reancla el nivel de Lebesgue en $u_1$ a incrementos fijados. La densidad respecto del producto de Lebesgue de las puntas es
$$
   \prod_j g^0_{\delta_j}(Y_j-X_j)
   \prod_{j<n} g^0_{\Delta_j}(X_{j+1}-Y_j).
$$
El cociente recupera (4), incluido el inverso de la densidad del incremento de cada hueco y el producto vacío si $n=1$. Los puentes interiores coinciden al fijar las puntas. Se integran por separado dos desviaciones libres por intervalo, una por conector. La medida ponderada por (4) y el orden recupera la ley verdadera al integrar también estas variables. Su masa para unas desviaciones específicas no tiene por qué ser uno. Los puentes añadidos en los huecos y las dos prolongaciones no intervienen en el peso de recuperación ni en el orden de Gibbs. Dadas las puntas conservan sus leyes libres.

Para (5) se usa N328 (O2) con longitud $a/s^{2/3}$, $a=h'$ o $a=|J_j|$. En ambos casos $\log_+(s^{2/3}/a)=O(\log(1/b))$ y la longitud reescalada es menor que uno. La tolerancia $C_B\sqrt{\log(1/b)}$ da fallo $O(b^{2B})$ y el factor de altura convierte la raíz de la longitud en $\sqrt a$. En el peor extremo, $|x|\le 2L$, el cambio de la parábola $-(x-x_*)^2/s$ es $O(v^{800}a)=o(\sqrt a)$ para $\epsilon$ pequeño. Los dos cortes de conectores se separan, por lo que delimitan una caja convexa a exterior fijado.

La elección de traslaciones da
$$
 a'_{j+1}-c_{j+1}=b'_j-c_j=\sum_{i\le j}(b'_i-a'_i).
$$
Incluso si las brechas entre $J_j$ tienden a cero con cualquier rapidez, $\Delta_j\ge 2h'$ y $|X_{j+1}-Y_j|\le 2 C_B\sqrt{h'\log(1/b)}$. Por consiguiente en (4) el inverso de la densidad de cada hueco es $\le C\sqrt L\, b^{-C_B^2/2}$ y el de cada intervalo completo es $\le C_{m_0}\sqrt{r_0}\, b^{-C_B^2/4}$. Los dos numeradores por intervalo dan a lo sumo $C/h'$, y el divisor de aceptación cuesta $\le b^{-2B}$. Cada derivada del logaritmo en las puntas cuesta $O_{m_0,B}(\sqrt{\log(1/b)/h'})$. Esto justifica un único $D''$ para la densidad y su gradiente logarítmico, uniforme en posiciones, separaciones y ley exterior aceptada.

## 4. Traslado de la salida bajo la ley verdadera

Las alturas de $H$ y de las filas consultadas de la hoja están dentro del alcance de [393, (3)] con duración $s$, incluso en los conectores. Los $c_j$ son sumas finitas de las mismas alturas. En los $K_j$, $f=H-c_j$. Se obtiene (6) con $D'$ fijo antes de pedir el orden $R$ del fallo. La cota no resulta de condicionar en (5) ni de volver a cobrar su fallo de orden $2B$.

Condicionalmente a las puntas, cada relleno centrado tiene la ley de un browniano de difusión dos menos su cuerda aleatoria. Sobre celdas de largo $q$ se aplica reflexión y se suma sobre $O_{m_0}(1+L/q)$ celdas ampliadas. El término de la cuerda aleatoria cuesta a lo sumo $C vq/\sqrt{\Delta_j}\le C v\sqrt q$ con fallo exponencial en $v^2$, y la desviación global cuesta a lo sumo $C v\sqrt L$ con el mismo tipo de fallo. En (5) la cuerda de los extremos reales varía a lo sumo en $C_B q\sqrt{\log(1/b)/h'}=o(\sqrt q)$ porque $q/h'\le 2b^{0.006}$. En cada prolongación el máximo con deriva da probabilidad $\le 2e^{-v}$ de violar el control lineal desde su punta, además del control por celdas en la caja. Las puntas pueden estar tan lejos como $2L$ del origen, y $|x-z_0|\le |x|+2L$ sigue dando el crecimiento admitido en [393, (5)]. Al unir piezas se suman a lo sumo $2m_0+1$ módulos.

En los intervalos $K_j$ se conserva el módulo $C v^C q^{0.4995}$ del pasado. El margen relevante es
$$
 q/\sqrt b=b^{0.498},\qquad q^{0.4995}=b^{0.498501}.
$$
Para $\epsilon$ suficientemente pequeño el descuento domina este módulo y $v\sqrt b$. Fuera de $[-2L,2L]$ el descuento desde $|z|\le L$ domina el crecimiento lineal. El margen de $C$ a la frontera de la pieza es al menos $2h'>q$. Por [393, (4)–(5)] ambos supremos se localizan a la vez y $(P f)(z)=(P H)(z)-c_j$, con el signo de (7). Esto precede a toda sustitución por pesos constantes. La prueba trasladada usa $\sup_x$ en la recta entera, incluidos los huecos. No se inserta un indicador de acierto que dependa de $P$ al comparar las masas.

## 5. Pruebas, cajas y decisiones de descarte

Para una barrera continua con separaciones estrictas en los extremos, descomponer el puente en su normal del punto medio por la función triangular y el residuo independiente deja a lo sumo un valor posible de la normal para tocar sin cruzar. Esto prueba la igualdad de integrales con orden débil antes de fijar conectores. Después se mantiene la versión débil, que puede leerse en un denso con los extremos.

El [teorema 14.2 de Dauvergne y Virág, v4, (14.3)](https://arxiv.org/pdf/2104.08210v4#page=108) usa el mismo ensamble en ambos sentidos y refleja las abscisas para el segundo. [394] recupera el nivel inicial en el exterior y sus listas para las dos orientaciones. En unidades del ensamble estándar, el origen relativo es $(x_i-x_*)/s^{2/3}$ y cada coordenada de lectura se traslada por $-x_*$ y se divide por $s^{2/3}$. Multiplicar las alturas por $s^{1/3}>0$ preserva el signo. Se dispone de un punto anterior a todos los intervalos en cada orientación. [394, (4)] da, en un evento de probabilidad plena previo a los umbrales, una decisión exterior y cotas $H(z_\nu)\ge e_\nu-u$ para $M_i(t)\le u$. En el caso de origen base la diferencia es cero. Esta representación, que incluye una lectura en una punta exterior, no dice que toda diferencia en esa punta sea exterior.

Con la caja de puntas y el orden aún presentes se puede trabajar en la ley verdadera, también tras sustituir la densidad por un representante, ya que en cada caja la densidad nueva está dominada por el doble de la anterior. En particular, las igualdades de [394] siguen siendo válidas para las pruebas de cada término en ese momento. Hay que usar los indicadores
$$
 \mathbf1_{[u,w)}(H)=\mathbf1_{\{H\ge u\}}-\mathbf1_{\{H\ge w\}},
 \qquad
 \mathbf1_{(u,w]}(M)=\mathbf1_{\{M\le w\}}-\mathbf1_{\{M\le u\}} .
$$
La segunda igualdad contempla átomos. En $U$ se cuenta en (6) la frontera extrema eventualmente excluida. En las puntas la distribución de puente a exterior fijado es absolutamente continua respecto de la libre y los extremos de las cajas de (5) son exteriores. Los representantes pueden escogerse por puntos medios y las particiones por subdivisiones deterministas de cada intervalo de la caja con sus extremos exteriores.

Sobre un conector la expresión, con $p_j$ su punta interior y $t$ la fracción desde la punta exterior, es
$$
 H(x)=(1-t)H_{\rm ext}+t(c_j+f(p_j))+\mathrm{desv}(x),\qquad 0\le t\le1.
$$
A $t=0$ decide sólo el exterior. Para $t>0$ la cota inferior se divide por un número positivo, sin requerir separación uniforme de cero. Esto vale también en el conector derecho. En las piezas $K_j$ basta restar $c_j$. La condición de que alguno de los umbrales resultantes exceda $b^{-D'}$ es medible en los datos fijados, pues las listas son numerables. El piso absorbe todos los umbrales menores que $-b^{-D'}$. Si alguna exigencia excede $b^{-D'}$, el término, para contribuir, exige $\sup_{\cup K_j}f>b^{-D'}$. Continúan presentes el orden y la caja de puntas. Vale entonces la cota de §4 con (6) incluso si el exceso nace de una exigencia del propio orden. Se paga una vez por sumando, independientemente del número de exigencias.

Sólo después de descartar los términos anteriores se desarrollan las cajas de puntas por diferencias inferiores. Las listas que quedan se interpretan literalmente como restricciones sobre $f$. No se necesita reconstruir ninguna fila de una hoja de Airy bajo $\mu$ sin ponderar. La decisión exterior, la traslación de los techos y todos los coeficientes son comunes a ambas leyes, y a exterior, desviaciones y $a$ fijados son independientes de la muestra de $P$.

## 6. Integrabilidad y balance

Para comprobar la finitud de cada término firmado elijo un $z\in C\cap K_j$ para alguna pieza con salida. El piso en ese mismo punto y la salida (7) acotan la longitud de niveles Lebesgue admisibles para $f=y+\beta$ por
$$
 \left[b^{-D'}+g_a(z)-c_j+\beta(z)-(P\beta)(z)\right]_+ .
$$
Hay una cota integrable común en los datos exteriores retenidos a parámetros fijos. Para OSBD se puede usar en el supremo el candidato $x=z+dK^{1/3}/\omega$, que da $i_s(x)=i_{s+d}(z)$ exactamente por [381, §5]. Este candidato es accesible incluso cuando falla el acceso de la diagonal espacial. Para la referencia basta la diagonal. Alternativamente para el crudo sirve el momento de [381, (3)] a escala de la losa. Así se puede integrar término a término y pasar de listas finitas a numerables por continuidad desde arriba con ambos anclajes conservados. La única estimación de diferencia de masas que se precisa uniforme en $c,K$ es [393, (6)].

Sea $D_v=D(m_0+1)$. Una elección explícita compatible con el orden de [395] es la siguiente.

1. Fijar $\epsilon$ pequeño según los controles geométricos de [393] y los de arriba. Tomar $B>N+D_v+10$. La cota absoluta del peso por el volumen es $\le 2^{m_0}b^{-D_v}$, también para $p=0$. Por ello los descartes iniciales de probabilidad $O(b^{2B})$ cuestan $O(b^B)$.
2. Fijar $D'$ con holgura para las alturas y $D''>0$ para la densidad y sus derivadas logarítmicas. Elegir $J>D''+B+2$. En una caja de lado $b^J$ la variación de $\log\mathcal D$ es $O_{m_0}(b^{J-D''})$. El error relativo es $\le b^B$, con costo integrado $O(b^{B-D_v})$. Por (1) el error integrado de sustituir $U$ cuesta $\le 2 b^{J-D}$, usando la dominación de densidades y que el representante de $U$ y el propio $U$ son fijos al integrar $a$. Se acota el indicador de salida por uno. No se multiplica este segundo costo por el volumen ni por la cantidad de cajas.
3. Las $2n+\dim U\le 3m_0$ coordenadas acotadas dan a lo sumo $C b^{-F}$ sumandos, por ejemplo con $F=3m_0(D'+J+2)$ aumentando previamente $D'$ para abarcar las puntas. Los signos aportan un factor $\le 2^{3m_0}$. Pedir (6) con $R>F+B+D_v+2$ absorbe todos los términos descartados por barreras altas. Este pedido posterior no cambia $D'$ ni $D''$. No se vuelve a multiplicar por la cantidad de sumandos el fallo de los cortes iniciales.
4. Se puede tomar $D_1$ mayor que los exponentes de $2L$, $b^{-D'}$, $b^{-D}$, los $c_j$ y las puntas retenidas. Los coeficientes, el volumen y la suma cuestan a lo sumo $C b^{-D_2}$ con $D_2=F+D''+D_v+1$. La fase al reescalar es $\{\theta+Ks\}$, la duración reducida es $S=dK$ y $b=d^{2/3}$. Se dividen las posiciones por $b$, los niveles por $\sqrt b$ y la integración de nivel aporta $\sqrt b$. Basta aumentar al final $A_*$ hasta cumplir las exigencias de fallo de [393] y
$$
 (A_*-3/2)\zeta>\max\{D_1+1,\ D_2+N-1/2\}.
$$
En efecto $S\ge b^{3/2-A_*}$ cubre el dominio de [382, (1)] y $b^{-D_2}\sqrt b\, S^{-\zeta}=O(b^N)$. La cantidad de restricciones sobre la salida no entra en esta cuenta.

La prueba también cierra con el ensamble marginal cuando todas las lecturas son de $H$. Se omiten entonces las diferencias de [394]. No hay paso que autorice seleccionar libremente la lista a partir del campo central, permitir que $g_a$ dependa del interior sin codificarlo, o estimar el error después de dividir por la probabilidad de aceptar una lista.
