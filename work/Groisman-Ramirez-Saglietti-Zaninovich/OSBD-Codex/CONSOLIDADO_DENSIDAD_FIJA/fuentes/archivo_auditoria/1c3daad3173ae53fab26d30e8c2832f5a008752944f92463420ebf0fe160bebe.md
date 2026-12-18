# Revisión independiente del paso de masas a espigas

Dictamen del 15 de diciembre de 2026, lectura del agente interno «afinar_losas». El objeto de esta revisión es [N296](espigas_cuantitativas.md), incluido el argumento de reconstrucción de la sección 6. Parto de (Masas) de [N293](../alternativas/finito_barreras.md), líneas 5–34, ya revisada en [N294](finito_entrada.md), §§6–10. Conservo los insumos de OSBD de N296 y verifico por separado las propiedades de la referencia que usa esta implicación. No se necesita conocer la ley de ningún límite de OSBD.

**Fallo.** Verifico (E1), (GUE-tasa), (Forma-tasa), (E2) y la extensión de cardinalidad de N296.58, como consecuencias bajo esos insumos. No encontré una objeción matemática sustantiva pendiente. La última sección de este informe contiene una mejora **candidata**, separada del dictamen.

## 1. Cuantificadores, ley y versiones

En N296.7–62 y 488–493, las dos filas con fase son exactamente las de N293 para los cortes 0 y 1. La ley ordinaria de los relojes y la ley del paisaje se usan por separado. La medida común de la entrada es Lebesgue en la altura en cero por la ley de un browniano bilateral de varianza 2 por unidad, independiente del núcleo. Para la acción de $A$ sobre esa entrada, el cono inverso deja sólo finitas celdas por destino. Sus supremos se pueden tomar en las clausuras conservando la recompensa de la celda. La prueba no exige que un óptimo de la entrada continua se realice en la celda semiabierta. Una condición inferior y una superior dan masa finita por la fórmula de intervalo en la altura de N293.17–23. Así (K) es (Masas), con todas las listas finitas no vacías y sin pérdida por su cardinalidad.

En los resultados para espigas la lista es determinista, no vacía y acotada en posición y altura. Los controles son uniformes en listas, consultas permitidas, precio en compacto interior y fase determinista. No suponen que una misma muestra sirva a todos esos parámetros. Se compara la transición de una entrada por vez. Quedarían por justificar una tasa conjunta de varias entradas en los mismos relojes o una tasa del campo completo.

Dos precisiones evitan lecturas incorrectas.

- «En valores reales» en N296.44, 295 y 308 se refiere a las versiones con piso, interpoladas con piso o condicionadas al acceso. La ley extendida del crudo admite el control de funciones de distribución. Si se incluyeran sus momentos sin condicionar, una sola espiga con desplazamiento $j-i\ge1$ daría masa $\mathbb P(\operatorname{Pois}(T)<j-i)>0$ en $-\infty$, por N017.7–15. Se conservaría la cota de distribución pero no habría costo finito en $W_p$ usual.
- La independencia de JP8 y de la regularidad Hölder afirmada en N296.62 vale **a partir de (K)**. La demostración disponible de (Masas) sí usa JP8 y JQ3 aguas arriba. El (Perfil-normal) de N241 basta para la geometría de N296 y el (Módulo-curvatura) de N151 para (Forma-tasa).

Verifiqué la coincidencia de los prefijos SHA-256 de N296.510–530 con los ejemplares en [prueba](../prueba/) y las versiones de [VERSIONES.tsv](../VERSIONES.tsv). Las fechas y los prefijos del cuadro de N296 individualizan también los ejemplares de esta lectura. Inventario de [corte](../edicion/corte.json) de SHA-256 `33a75026b8bb8d9a2efb069a2571c41bacf4136244964a06ef5c44ddb3aa73fb`. En el texto uso los números de línea con blancos desde uno. Al cerrar esta lectura se habían sustituido tres archivos. Los ejemplares auditados se conservan en [N298](../revisadas/72_transicion_v2.md), [N302](../revisadas/76_conclusion_v2.md) y [N304](../revisadas/77_bibliografia_v2.md). Comparé las diferencias respecto de N299, N303 y N305 del 15 de diciembre a las 03:49 de Santiago, con prefijos SHA-256 `cc2807d43605314c`, `0b8d03a06fbd66ef` y `911047f5d4f63d0b`. Cambió el paso cualitativo a la ley del campo, ajeno a esta implicación. Se conservan el desarrollo para la semilla y las propiedades de la referencia que se usan aquí. Los tres documentos específicos de la revisión corresponden al 15 de diciembre en Santiago.

| Versión | Hora | SHA-256 |
|---|---|---|
| N293 | 03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| N294 | 03:39:07 | `f4a2b40d40cc9950fd7cf20627c31b1f22cf1220773646bece127c0b89c49192` |
| N296 | 03:41:54 | `3ffef8a1a4c09df1d0a9ccbd619757442b56ca2089f248de4399abeb1b1bc59e` |

## 2. Ventanas crecientes de OSBD

Uso $B=T^{1/3}$, $N=B^2$, $L_T=(\log T)^{1/5}$, $u_0\le u\le\alpha L_T$, $\Delta=2^{-\lceil u/\log2\rceil}$ y $b_u(s)=\sqrt{us}+us$ como en N296.67–84. Siempre se amplía el compacto interior de precios antes de considerar inclinaciones. Por N151.60–71, N168.5–11 y N156.5–10, las equivalencias $B_T(z)\asymp B$, $R_T(z)\asymp N$, $\sigma,\tau\asymp1$ tienen constantes uniformes allí.

### 2.1. Exceso, perfil y tránsito

En N296.95–102 es esencial la versión terminal de N078.3–35. Verifiqué el paso exponencial. Por N071.7–19 y 45–64 el premio sobre umbral $l_0B_T(z)$ entre dos celdas $a,a'$ en un intervalo libre cuesta $C_p(1+l_0+|a-a'|)^{-p}$, también para los dos precios adyacentes con cambio $b/B_T(z)$. El cambio de eje transversal en toda la losa es acotado en celdas. Fijando un extremo, la suma sobre el otro puede hacerse $\le1/2$. Al mirar desde el destino, el corte inmediatamente **antes** de la marca de cruce asigna la marca al fragmento ya explorado. La subida en cada marca es $\le1+|z|$ y la deriva entre ellas es no positiva. Así $m$ veces el umbral con el margen de salto fuerza $m$ éxitos con listas de cobros disjuntas. En el producto de N017.121–134 cada evento permite tiempos libres y sólo exige un premio mínimo. Las marcas de las listas son certificados positivos aun cuando la trayectoria también pudiera cobrar otras. Para una lista de celdas fijada interviene un recinto finito. Sumar el producto en orden inverso al de exploración da $2^{-m}$.

La oscilación $D$ en unidades transversales exige un punto a distancia al menos $D/2$ del extremo terminal. Inclinar el sufijo desde ese corte con el signo del desplazamiento transversal gana $bD/2$ en unidades de altura. El resto de tangente antes de dividir es a lo sumo $bT w_{1/B_T}(z)/B_T=bB_T$. Para $D\in[q,q+1)$ hay $O(1+q)$ celdas en el corte. La suma geométrica con este factor conserva la exponencial descontando un múltiplo positivo de $D$. La distancia transversal entre extremos es menor o igual que la oscilación. Esto da (G1) para todos los orígenes y una celda terminal, incluidas ambas caras de los saltos. Cubrir $|y|\le 2u$ cuesta $O(1+u)$ celdas. El error de las partes enteras es a lo sumo dos filas y $|x-y|\ge |x|-2u$, de donde resulta el primer control de (G). La unión de fallos de acceso en las ventanas de radio $CuN$ cuesta $O((1+uN)^2)e^{-dT}$ porque las velocidades permanecen en un compacto interior de $(0,1)$. No se usa el piso para el descuento en la recta.

Para (G2) de N296.104–111, la norma uniforme de la interpolación en $[-1,1]$ es el máximo en los nodos. El test que sube de 0 a 1 entre $\lambda-1$ y $\lambda$ de esa norma está en la bola de N241.4–19. Como $M\ge T^{1/2}$, $L_M\ge 2^{-1/5}L_T$. La reflexión en cada rama del browniano de varianza $\chi(z)$ da la cola $Ce^{-d\lambda^2}$ por $\lambda-1\ge\lambda/2$. Son perfiles ordinarios en centros y cortes deterministas, en una misma evolución por precio. No se necesita independencia entre esos cortes.

En N296.115–140 el máximo de (Caminos) de N017.17–22, tras centrar, da exactamente $X_j$ al sumar y restar la altura en $i_0$. La pareja $i_0,j$ cabe en un radio fijo tras trasladar ambas filas. Por N168.37–48 y el acceso, se puede fijar $C_0$ para lograr $Z_z\ge-C_0 B$ con probabilidad al menos $3/4$. Si un camino de ese premio sale de la franja prescrita, su oscilación es al menos $C_1$ en unidades de $N$ hasta un margen de redondeo. El descuento anterior permite que esto cueste a lo sumo $1/4$. Probar la existencia **dentro** de la franja sólo lee los relojes en ella, con una fila de margen. Sus $\lceil u\rceil$ traslaciones son disjuntas como conjuntos de pares fila–tiempo, aunque sus proyecciones sobre el eje de filas se superpongan. De ahí el costo $2^{-\lceil u\rceil}$ de que no haya una conexión. En la pareja acertada se aplica la fórmula variacional trasladada tras pedir (G2) en dos ventanas deterministas que cubren de antemano los ensayos. Cada oscilación cuesta a lo sumo $C\sqrt{u}\sqrt{uN}=CuB$. La selección del ensayo no exige independencia adicional.

Para acotar todos los orígenes se usa el cono inverso a costo exponencial en $T$. En una corona de radios $aN,2aN$, con $a=2^l C_*u$, (G2) con $\lambda=c_1\sqrt a$ y $c_1$ pequeño da oscilación a lo sumo $(k_0/2)aB$. Se elige $C_*$ grande también para que $\lambda\ge2$. El peor valor de la corona en unidades de $B$ es $Cu-k_0 a/2+O(1/N)$ por (G1), menor que el piso recién obtenido si aumenta $C_*$. Las excepciones suman $Ce^{-du}+O(\log T)e^{-d_0L_T}\le C'e^{-d'u}$. Se obtiene (G3) con estricto descarte incluso en caso de empates en el máximo.

### 2.2. Piso y módulo simultáneos

Rehice la comparación de N296.142–176 contra N001.104–117, 121–143 y 158–166 y N076.89–100. Los centros de origen se desplazan por $\mp\Theta(A_0uN)$ a precios $r\pm A_0u/B$ por (CU). Una inversión en el orden de los orígenes menores a dos salidas daría, por cruce de trayectorias con colas intercambiadas, una suma igual de premios óptimos con un origen menor en la primera salida. Es imposible por la elección del origen. Basta imponer (G3) a los dos extremos de salida por precio y orientación. Se fija $A_0$ una vez obtenidos los radios de (G3) para el compacto ampliado. Se conservan varias filas de margen y todos los elegidos están a distancia $O(uN)$ de la ventana inicial de su orientación.

Para el origen elegido $i$ hacia $j$, anclando en la pareja determinista $i_0^*,j^*$ de un extremo de salida, se tiene
$$
 Z_z(i,j)=X_{j^*}+
 [U^z(j,T)-U^z(j^*,T)]-[U^z(i,0)-U^z(i_0^*,0)].
$$
Los dos últimos términos están controlados simultáneamente por (G2). La vuelta a $r$ suma un resto de tangente no negativo y un término de módulo $\le C u^2 B$. El camino de la derecha hacia $j$ usa $z_-$ directo. El que sale de $i$ hacia la derecha se obtiene de $z_+$ reflejado hacia $-i$. La inversión de la lista desde origen reflejado $l$ termina en $-l$ o $-l-1$. Es una lista no vacía porque el avance es de orden $T$. Los cobros omitidos al completarla sólo mejoran el premio, con error de precio a lo sumo $|r|$ por una fila. El cruce de ambas trayectorias da la cota inferior de N296.158, pues la suma de desplazamientos se conserva. El último término de esa línea se resta usando la cota **superior** en todas las posibles celdas terminales ampliadas por $O(u)$, sin seleccionar un extremo aleatorio para un test puntual. Esto verifica el segundo control de (G).

En el incremento de salida el equilibrio procedente de la izquierda a $z_+$ da el minorante, al cruzar su óptimo hacia $j_2$ con el de la semilla hacia $j_1$. El orden inverso a $z_-$ da el mayorante. Por cada paso $s$ de la malla, el cambio de pendiente tras normalizar es $O(u(s+1/N))$ y (G2) da variación $O(\sqrt{us})$ en ventanas solapadas de radio $C sN$. Para $s\ge\Delta$ se tiene $\Delta N/T^{1/2}\to\infty$. El costo total es
$$
 C u^2e^u\big(e^{-d C_{10}^2u}+e^{-d_0 L_T}\big)\le C'e^{-d'u}
$$
fijando primero $C_{10}$ grande y tomando $\alpha<d_0/4$. Un paso comparable por arriba a la distancia, con mínimo $\Delta$, basta para no perder constante.

Al variar la entrada, $j-i>1$ en toda la ventana. Las listas de N076.89–100 identifican los máximos de cada par de opciones que difieren en una fila de salida. Los avances de las dos primeras opciones en las orientaciones opuestas son ambos $j-i$. Por tanto, al usar el máximo crudo y volver, se paga sólo el incremento vecino normalizado y $|r|/(\sigma B)$ por lado. Ambos se absorben en $C b_u(\Delta)$. Una variación de altura en $A$ por mover los dos argumentos se acota por la suma de los dos módulos. Esto también trata la fase fija de N296.488–493.

## 3. Comprobación directa de la referencia

En N296.180–182 comprobé las fuentes externas en las versiones indicadas. El [lema 10.2 de DOV v7](https://arxiv.org/pdf/1812.00309v7#page=54) y el centrado de su [fórmula (101)](https://arxiv.org/pdf/1812.00309v7#page=55) implican por traslación y cizalla la estacionariedad bajo traslaciones separadas de $K_R=R+(x-y)^2$ en duración uno. La [proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) con caja fija de radio 2 y duración uno da en el cuadrado unidad la cola $Ce^{-d l^{3/2}}$. Trasladar primero el cuadrado evita una pérdida que dependería de su distancia. Pedir el control a nivel $u+|i-j|$ para las parejas de cuadrados de N296.180 cuesta a lo sumo
$$
 C(1+u)\sum_{h\ge0}e^{-d(u+h)^{3/2}}\le C'e^{-d'u}.
$$
La parábola absorbe $|i-j|$ y deja un descuento lineal positivo en $|x|$ pagando $O(u)$ por $|y|\le 2u$. Dentro de la ventana el valor absoluto cuesta $O(u^2)$.

La [ecuación (104) de DOV v7](https://arxiv.org/pdf/1812.00309v7#page=57) para incrementos espaciales de $K_R$ a tiempos fijos 0 y 1 da el exponente cuadrático requerido. En el nivel $k$ hay $O(4^k)$ aristas de longitud $s_k\asymp u2^{-k}$. A umbral $C'\sqrt{(u+k)s_k}$ los costos suman $Ce^{-du}$ para $C'$ grande. Dos nodos próximos en el primer nivel comparable se unen con un número acotado de aristas. Para aproximar luego cada extremo se paga
$$
 \sum_{h\ge k}\sqrt{(u+h)u2^{-h}}\le C\sqrt{(u+k)u2^{-k}} .
$$
Por continuidad se incluyen los puntos fuera de malla y basta empezar con $s_k\asymp s\vee\Delta$, luego $k=O(u)$. El término de la parábola es $O(us)$.

La [definición 10.1 de DOV](https://arxiv.org/pdf/1812.00309v7#page=53), su [definición de la hoja de Airy](https://arxiv.org/pdf/1812.00309v7#page=40) y el [teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) identifican la sección $R(0;y)$ y su marginal en el origen. La [fórmula (4.14) de Matetski, Quastel y Remenik v3](https://arxiv.org/pdf/1701.00018v3#page=26) usa la convención en que sumar $y^2$ a la sección de cuña centrada da el proceso estacionario $\mathcal A_2$. Así $R(x;y)$ tiene ley $W-(x-y)^2$ con $W$ GUE de Tracy–Widom. El momento de orden dos de $W$ también se deduce de la cota de cuadrado.

En [Tracy y Widom v2, (21), (22) y (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7) comprobé la fórmula para $F_2$ y la solución real de Painlevé II con asintótica de Airy. Para evitar una posible confusión de signo con la expresión intermedia que precede a (24), basta derivar (24) con el extremo inferior variable. El término de borde es cero y el signo de $F_2\int_s^\infty q^2$ es positivo, como en N296.280. Si $a=|q(s)|$ excede $C\sqrt{1+|s|}$, elegir el signo de $q$ y la orientación del intervalo unitario desde $s$ da $v(0)=a$, $v'(0)\ge0$. Allí $v''\ge v^3$ mientras $v\ge a$, lo que preserva el crecimiento y da $(v')^2\ge(v^4-a^4)/2$. El tiempo para alcanzar cualquier valor mayor que $a$ está acotado por
$$
 \sqrt 2\,a^{-1}\int_1^\infty (y^4-1)^{-1/2}\,dy<1
$$
para $C$ grande. Contradice la existencia global. La integrabilidad de $q^2$ en el semieje positivo y la cota resultante dan $F_2'(s)\le C(1+s_-^2)F_2(s)\le C'$ usando el momento de orden dos. Esto verifica (D) de N296.267–285 con la potencia lineal. No hay independencia de los $m$ competidores a una misma salida. Si su máximo cae en un intervalo, al menos uno cae allí. Para $q$ salidas se paga la unión sobre $mq$ pares.

Para N296.343–350 contrasté el [teorema 2.1 de Busani, Seppäläinen y Sorensen v8](https://arxiv.org/pdf/2203.13242v8#page=7) con [sus §§2.3–2.4](https://arxiv.org/pdf/2203.13242v8#page=6). El horizonte independiente del paisaje, en la componente de índice cero, empieza con browniano bilateral de varianza 2 y deriva cero. En duración uno mantiene esa ley **al reanclar**. Se obtiene la ley conjunta de todos los incrementos de $R\beta$, como en N232.9–14. No se deduce independencia del nivel absoluto ni invariancia tras imponer la caja.

## 4. Masa, aproximación y espigas de cardinal fijo

En N296.186–214 todos los nodos son múltiplos de $\Delta$, incluido $J=\lceil u\rceil$. Hay $\le C m u$ porque $\log(2J/\Delta)=O(u)$. La densidad conjunta tiene un factor gaussiano por hueco de longitud $l$ con varianza $2l$. En el semieje negativo la inversión de orientación sólo cambia el signo del incremento, y el nivel en cero contribuye Lebesgue. El máximo de las puntas tiene el mismo módulo $M b_u$ que cada punta, por subaditividad. Así el exponente pagado en ese hueco es
$$
 \le \frac{(M b_u(l)+\sqrt\Delta)^2}{4l}\le C_M(u+u^2l).
$$
La suma sobre todos los huecos es $O_M(m u^2+u^3)$. Incluir cada ancho vertical $\sqrt\Delta$ y el factor $(4\pi l)^{-1/2}$ pierde a lo sumo $O(u)$ en logaritmo por nodo. La restricción en cero sola da el otro sentido $p_E\le\sqrt\Delta$. Esto verifica (M) incluso si todas las posiciones reales se redondean a un solo nodo.

En N296.218–247, **condicionando en los niveles de toda la malla**, los puentes de varianza 2 tienen probabilidad de desviación de la cuerda mayor que $\sqrt{ul}$ acotada por $2e^{-u}$. Las ramas exteriores tienen incrementos brownianos nuevos. Para cada punta de centro $a_i$ un hueco se sitúa en el primer tramo de longitud $\Delta$ o dentro de un intervalo entre distancias $2^k\Delta,2^{k+1}\Delta$. El corte por $\pm J$ sólo puede acortarlo. Así si $d_i=|x-a_i|>\Delta$ las distancias de ambos extremos son $\ge d_i/2$. Siempre $l\le d_i\vee\Delta$, también cuando $x$ es nodo fronterizo del hueco. Aplicar la cota en **cada** punta, luego tomar el mayor de los dos extremos y agregar el error del puente da
$$
 h(x)\le \max_i\{f_i-(M/2-1)b_u(d_i)\}+C_M b_u(\Delta).
$$
El sesgo del núcleo al volver a $x_i$ es a lo sumo $C[b_u(d_i)+b_u(\Delta)]$ por (G). Se toma $M>2(C+1)$ y para el otro sentido se ensaya cada $a_i$, donde $h(a_i)\ge f_i$. Aunque se reúnan alturas diferentes, el competidor retiene al menos la mayor.

En los extremos $J-|a_i|\ge u/2$ da la reserva $Mu^2/2$. Si $B_2(s)$ es un incremento browniano de varianza $2s$, la martingala $\exp((k/2)B_2(s)-(k^2/4)s)$ paga $e^{-ku^2/2}$ para el cruce de $u^2+(k/2)s$. El descuento global de (G) absorbe el resto del crecimiento. Aumentando $M$ se cae debajo de $-D-Cu^2\le Y_P(y)$ en todo el exterior. En este paso se necesita la acción del crudo, pues el piso en sitios inaccesibles no satisface el descuento requerido. El núcleo conserva su ley ordinaria bajo el condicionamiento, y las excepciones de puentes y semiejes se calcularon dadas todas las alturas nodales. Ninguna de estas excepciones lleva $p_E^{-1}$. Al pasar de la evaluación finita a la interpolación, los tiempos 0 y 1 son nodos de N168.52–65 y el paso espacial es $\le 2T^{-1/10}<\Delta$. Un máximo de opciones con perturbaciones todas acotadas por $C b_u(\Delta)$ se perturba en a lo sumo eso. Esto verifica (C) con las tres convenciones y también al interpolar la salida en filas.

En N296.251–261 la expansión de la caja por diferencias de indicadores inferiores en la entrada deja una condición por nodo y $2^{|\mathcal M|}$ sumandos, todos permitidos por (K). Ahora sí aparece $p_E^{-1}$, común a ambas leyes, de donde (O). Los intervalos $(a,b]$ de la salida son diferencias de semirrectas terminadas en el umbral incluido. Las semirrectas con extremo infinito se tratan por complemento u omisión y el test de salida vacío tiene discrepancia cero. Sirve incluso si la salida tiene átomos.

Con $u=\alpha L_T$ y $m$ acotado, $m u^2+u^3=o(\log T)$ y $\delta_E\le T^{-\zeta/2}$. Pueden truncarse los umbrales a $\pm C_0u^2$ con $C_0$ mayor que la constante de (G) más el margen de las alturas. Por (C) seguida de (O) y luego la (C) inversa, el error de probabilidad de rectángulo es a lo sumo
$$
 C(1+mu)e^{-du}+\delta_E+Cmq\,b_u(\Delta).
$$
La última contribución aplica (D) al desplazamiento de las caras en cada sentido. Se obtiene (E1). Para $W_p$ en dimensión fija, la suma de discrepancias de las cajas de paso $e^{-b L_T}$ en el cubo cuesta $C (1+u^2)^q e^{-(d-bq)L_T}$ por diferencias de rectángulos. Fuera de la coincidencia de caja se aplica Hölder a orden doble con N168.37–48 y la cota de la referencia en cajas fijas. Los momentos conjuntos de grado fijo se tratan con el mismo acoplamiento y órdenes aumentados. Esto verifica N296.289–295.

En N296.299–317 y 488–493, $c=(k-1)/T$ implica exactamente $i=0$, $j=k-1$ para toda fase en $[0,1)$. La identidad $TG(c)=Tv(r)-rj$ da (GUE-tasa), y la tasa de los dos primeros momentos normalizados da los errores de la media y la varianza al multiplicar por $\sigma B$ y $\sigma^2B^2$. En filas vecinas, $j/T-c=\tau y/B+O(1/T)$. Tras cancelar la tangente, el término cuadrático de $TG$ en unidades de $\sigma B$ es
$$
 -\frac{\tau^2}{2\sigma v''(r)}y^2+O_{D'}(1/N)=-y^2+O_{D'}(1/N),
$$
puesto que $\tau^2=2\sigma v''(r)$. El resto está controlado por el módulo de $G''$ en N151.74–83 a distancia $O_{D'}(T^{-1/3})$. Resulta (Forma-tasa). Al restar la forma exacta se suma la parábola para pasar a $\mathcal A_2$. Interpolarla sobre filas de paso $1/(\tau N)$ cuesta $O(N^{-2})$.

## 5. Reconstrucción de la curva, N296 §6

### 5.1. Tamaños y ley del evento de energía

En N296.323, con $m$ fijo, $n=\lfloor a\log T/\log\log T\rfloor$ y $u=H\log n$, el número de cajas es $\exp[O(n\log n)]$, incluidas las diferencias de indicadores. Un $a$ suficientemente pequeño permite multiplicarlo por $\delta_E\le T^{-\zeta/2}$. Se emparejan las salidas condicionadas, se usa (C) sólo después de acoplar y el error entre nodos es $O(\sqrt{\log n/n}+\log n/n)$. Es la tasa breve indicada.

En N296.325–341 se cambia a $n=\lfloor a\log T\rfloor$. Para $m\le n/(\log n)^2$ se tiene $mu^2+u^3\le C_H n$ y $u\le\alpha L_T$ eventualmente. Fijado $b>2p+4$, se elige $H$ para que $C(1+mu)e^{-du}\le n^{-b}$, $C b_u(\Delta)\le n^{-b}$ y $\Delta\le n^{-4}$, por ejemplo aumentando $H$ hasta que $dH>b+2$ y $H/2>b+2$. Ninguna de las constantes de (P) necesita depender de $a$.

Para un evento de incrementos de $V_R$, trasladar $h$ por una constante traslada $Rh$ por la misma constante. Por ello, al abandonar todas las condiciones de (Caja) salvo la de $h(0)$, la integración en la altura multiplica por $\sqrt\Delta$ exactamente. Por §3 de este informe la probabilidad restante tiene la ley de los incrementos de un browniano de varianza 2. Tras dividir por $p_E$ se obtiene (Br), con costo $\le e^{C_H n}$. No hay derecho a usar esa dominación para el primer valor absoluto. Ese valor se paga por (C) y (G) según N296.414.

### 5.2. Descripciones admisibles y errores de predicción

Con $K_n=\lceil(\log_2 n)/2\rceil$ y $n_j$ de N296.354, el menor $n_j$ es $\ge\sqrt n/2$, $N_0=\sum n_j\le Cn$ y $r_j/r_{j+1}$ y su inverso son acotados. En un extremo común a dos intervalos unidad, elegir el menor de los dos pasos garantiza precisión en ambos. El redondeo superior de nivel cero tiene celdas $(Q-s_w,Q]$ aun en puntos de frontera. En un punto medio, escribir $e=V(w)-q_w$ distingue la celda cero $(-t_l r_j,t_l r_j]$ de sus dos semirrectas complementarias. En ellas $\lceil4e/r_j\rceil$ es no nulo y su signo fija el lado. Cada restricción de etiqueta no nula sigue siendo un intervalo semiabierto tras la intersección, posiblemente vacío. Los valores reales determinan una única descripción. A la inversa, todas las predicciones de una descripción fijada son números deterministas.

La precisión de un padre de nivel anterior es $\le t_{l-1}r_j$ aunque provenga de un nivel mucho menor. En una celda cero se admite error $t_lr_j$, en una no nula el error es $\le r_j/4$. Por tanto en un punto medio no nulo
$$
 |D_w|\ge |e|-\left|\tfrac12(V(x)-Q_x+V(z)-Q_z)\right|
 \ge (t_l-t_{l-1})r_j=\Lambda r_j2^{-l/4}.
$$
El signo débil en la cota inferior incluye el primer extremo excluido del intervalo de etiqueta cero. El mismo cálculo vale cuando falla un cero de una descripción propuesta si los niveles **anteriores** son correctos. No exige que las predicciones de los niveles futuros coincidan con las reales.

Para N296.375–399, un intervalo del nivel cero tiene longitud $r_j^2$. Las dos mitades en la bisección de nivel $l$ tienen incrementos independientes de varianza $2r_j^22^{-l}$. La semidiferencia tiene varianza $r_j^22^{-l}$ y covarianza nula con la suma. Iterando la independencia gaussiana, los $X$ y $Z$ de N296.378–380 son normales estándar independientes en la ley browniana, incluso en el semieje negativo. La colección finita de todos ellos consta sólo de incrementos.

Hasta $J_n=\lceil\log_2 n\rceil$, $k_l\le Cn2^{-l/2}$ y $N_l/k_l\le C2^{3l/2}$, luego $\sum_l(1+l)k_l\le Cn$. Para el conteo de subconjuntos se multiplica el binomio de nivel $l$ por peso $t^h$, $t=\min(1,k_l/N_l)$, y se divide por $t^{k_l}$. Da la cota $(1+t)^{N_l}t^{-k_l}$ aun para $k_l\ge N_l$. El producto es $\le e^{Cn}$, independientemente de $\Lambda$. Fijados los subconjuntos ensayados, el momento exponencial de la energía con parámetro $1/4$ es $2^{(N_0+\sum_l|S_l|)/2}\le e^{Cn}$. Unión y (Br) dan exactamente
$$
 \mathbb P_E^R(\mathcal B)\le \exp\{(C_H+C-\Lambda^2/4)n\}.
$$

En N296.401–414, $k_l$ detalles grandes en un nivel implicarían energía $\ge k_l\Lambda^22^{l/2}\ge 2\Lambda^2n$. Fuera de $\mathcal B$ se puede por tanto elegir como $S_l$ el conjunto de etiquetas no nulas efectivamente observadas, pues el control de energía es simultáneo. La suma de $1+4t_{l-1}$ sobre esos puntos es $O((1+\Lambda)n)$. El sumando restante satisface
$$
 \sum_l\sum_{w\in S_l}2^{-l/2}|Z_w|
 \le \left(\sum_l 2^{-l}|S_l|\right)^{1/2}
      \left(\sum_l\sum_{w\in S_l} Z_w^2\right)^{1/2}
 \le C\Lambda n .
$$
En el nivel cero la etiqueta $Q_z/s_z-\lceil Q_x/s_z\rceil$ mide el incremento dividido por $s_z$ con error acotado por $2+s_x/s_z$. Por comparabilidad su módulo es $\le C(1+|X_{xz}|)$. La suma obedece el mismo tope por Cauchy–Schwarz.

La primera altura redondeada en $[-n,n]$ tiene $O(n^{3/2}+1)$ opciones. En el éxito de (C) y (G) cumple esta restricción porque $K_n<u$, $u^2=o(n)$. Tras elegir posiciones, las dos listas de enteros tienen longitud total $\le Cn$ y suma de módulos $\le C(1+\Lambda)n$. Añadiendo ceros se pueden contar por signos y composiciones con suma acotada. Se obtienen $\le e^{Cn\log(2+\Lambda)}$ descripciones, con $C$ independiente de $\Lambda$. El nivel cero parte de módulo $\le n$ y paga $O(1)$ por paso más una constante por unidad de suma de módulos. Promediar padres no sube el máximo y las correcciones posteriores están acotadas por la segunda suma. Incluso la cota más holgada $O_\Lambda((1+n)^2)$ de N296.412 basta para verificar el dominio de (O). El descarte de la referencia cuesta (Raro) más $n^{-b}$.

### 5.3. Bonferroni y soporte del resto

En N296.420–436 se tiene $I_w=A_w\prod_l I_l$, $I_l=\mathbf1_{\{s_l=0\}}$, por inducción en los niveles con las predicciones fijadas. La suma alternada hasta $k_l$ par es 1 en cero y $\binom{s_l-1}{k_l}$ si $s_l>0$. Así $0\le I_l\le U_l$, $U_l-I_l\le C_l$. La diferencia $\prod_l U_l-\prod_l I_l$ se descompone en una suma telescópica de un factor $U_l-I_l$ por los factores anteriores de un producto y los posteriores del otro. Sustituir estos últimos por los $U_h$ correspondientes sólo aumenta cada término. Se obtiene (B) punto por punto. No hace falta que $U_w-D_w^*$ sea positivo.

La primera posibilidad de error relevante es la línea 439. Ensayé descripciones que fallan desde el primer cero y cuyos padres posteriores quedan arbitrariamente mal predichos. Si $D_w^*>0$, necesariamente $A_w=1$. En el primer nivel fallido $l_0$, si $0<s_{l_0}<k_{l_0}$, se anulan a la vez $U_{l_0}$ y $C_{l_0}$, luego cada sumando de $D_w^*$ es cero. Si $s_{l_0}=k_{l_0}$ puede sobrevivir el sumando $C_{l_0}$, pero ya se dispone de los $k_{l_0}$ fallos necesarios. En todos los casos de resto positivo todos los padres de ese nivel satisfacen sus restricciones anteriores, y cada fallo implica (Detalle). Se eligen $k_{l_0}$ de ellos y los conjuntos vacíos en los otros niveles. La energía supera el umbral de $\mathcal B$, aun si los errores posteriores fueran arbitrarios. Al acotar cada factor por la suma binomial de su nivel y absorber el número de niveles se obtiene $D_w^*\le e^{Cn}\mathbf1_{\mathcal B}$. Reproduje también las 31 944 combinaciones de N296.502 para (B) y el soporte con tres niveles. La comprobación general procede de las identidades precedentes.

En N296.441, toda selección de subconjuntos ensaya a lo sumo $\sum_l k_l$ fallos de cero además de las condiciones de $A_w$, éstas en $\le N_0+1+\sum_l k_l$ nodos. El fallo de cero a predicción fija es la suma de las dos semirrectas complementarias a un intervalo $(a,b]$. Cada factor se expresa como combinación de a lo sumo tres indicadores de semirrectas inferiores o la constante. La expansión completa, contando multiplicidad y suma de niveles, cuesta $\le e^{Cn}$ por (Contar). Todas las posiciones y alturas son admisibles por §5.2. Que existan del orden de $n^2$ nodos disponibles no introduce un factor $2^{n^2}$.

Para la transferencia de N296.443–454, escribo $L_w=U_w-D_w^*$ y $\mathbb E_A,\mathbb E_R$ bajo la caja. Se tienen las dos desigualdades
$$
 \begin{aligned}
 (\mathbb E_A-\mathbb E_R) I_w
 &\le (\mathbb E_A-\mathbb E_R) U_w+\mathbb E_R D_w^*,\\
 (\mathbb E_R-\mathbb E_A) I_w
 &\le (\mathbb E_R-\mathbb E_A) L_w+\mathbb E_R D_w^* .
 \end{aligned}
$$
En particular en ambas orientaciones basta el resto **en la referencia**. Por (O), (Cantidad) y (Raro), al sumar en las descripciones guardadas se obtiene
$$
 C e^{[C_H+C\log(2+\Lambda)]n}
 \left(T^{-\zeta}+e^{-\Lambda^2 n/4}\right).
$$
Fijados $b,H$, el costo combinatorio tiene a lo sumo crecimiento logarítmico en $\Lambda$ en el exponente. Se elige $\Lambda$ hasta que $C_H+C\log(2+\Lambda)<\Lambda^2/8$ y sólo entonces $a$ pequeño para que $a[C_H+C\log(2+\Lambda)]<\zeta/2$. Ambas pérdidas son exponencialmente pequeñas en $n$.

### 5.4. Acoplamiento y recuperación de listas arbitrarias

En N296.458–474, si $p_w,q_w$ son las masas guardadas, entonces
$$
 1-\sum_w \min(p_w,q_w)\le 1-\sum_w q_w+\sum_w|p_w-q_w|
 \le n^{-b}+Ce^{-dn}.
$$
Así basta la cota de descarte en la referencia. Se restringen las leyes conjuntas del núcleo y la entrada a cada descripción y se empareja la masa común. Se completa con los restos normalizados. Integrando estas restricciones se restituye cada marginal conjunta inicial, de modo que (C) se usa una sola vez por lado tras el emparejamiento. No se requiere que siga valiendo (C) dentro de una descripción rara.

Si la descripción es común y ambas aproximaciones tienen éxito, el error sobre los nodos de la última malla del intervalo $[j,j+1]$ es $\le 2n^{-b}+2\sup_l t_l\,r_j$. El paso terminal es $\le C n^{-3/2}$ y $b_u(C n^{-3/2}\vee\Delta)=o(n^{-1/2})$ porque $u=H\log n$, $\Delta\le n^{-4}$. Se interpola en las salidas de espigas con (G), sin requerir un módulo adicional de $V_R$ o $V_A$. En $[-k,k]$ los $r_j$ pertinentes son $\le 2^{k/2}/\sqrt n$. Ponderar por $2^{-k}$ y añadir $2^{-K_n}\le n^{-1/2}$ da (Acoplar). La excepción de probabilidad $O(n^{-b})$ cuesta $O(n^{-b/p})$ en la métrica acotada y $O(n^{-b/(2p)})$ en la norma $p$ del supremo en un compacto fijo por Hölder y los momentos uniformes de orden doble. La elección inicial de $b$ sobra. Condicionar las evaluaciones crudas al acceso en un compacto se puede implementar resorteando sólo en el fallo de probabilidad exponencial en $T$. No se condiciona en acceso global.

Por último, $n/(\log n)^2\sim a\log T/(\log\log T)^2$. En N296.478–484, retener la espiga más alta por intervalo de la partición cuesta por (G), para todas las salidas consideradas y a cada lado del acoplamiento, a lo sumo
$$
 C b_u((2D/m_0)\vee\Delta)
 \le C_{D,H}\left((\log n)^{3/2}n^{-1/2}+(\log n)^3 n^{-1}\right).
$$
La lista original se evalúa sobre el mismo núcleo de cada marginal recuperada. No se hace unión por la cantidad de espigas. Los momentos de supremos en ventanas fijas también son simultáneos en las posiciones. Se obtiene así el último rango de (E2) y la pérdida declarada para cardinalidad arbitraria.

## 6. Mejora candidata de (E1) y de la tasa de semilla

**Propuesta nueva para revisión ajena.** No la usé en el dictamen. Si se admite además JP8, parece posible sustituir $e^{-d(\log T)^{1/5}}$ por
$$
                         e^{-d\sqrt{\log T}}
$$
en (E1) y (GUE-tasa), incluidos los errores de momentos a órdenes fijos con las mismas versiones finitas. Para (Forma-tasa) se añade JQ3. Estos dos insumos de potencia aparecen ya en la ruta a (Masas), con la verificación de N294.35–50. Detallo la reducción para poder impugnar las constantes.

### 6.1. Inclinación adicional y ventana más corta

Sea $u_0\le u\le\alpha\sqrt{\log T}$, $w=\sqrt u$, $\Delta$ como en N296 y
$$
 b_u^\sharp(s)=\sqrt{us}+ws.
$$
Busco la variante de (G) con ventanas de radio $2w$, techo global $Cu-kw|x|$, control absoluto $Cu$ y módulo $C b_u^\sharp(s\vee\Delta)$. El costo objetivo sigue siendo $Ce^{-du}$.

En (G2), JP8 sobre $[-1,1]$ cambia el segundo error a $CT^{-\gamma}$ con algún $\gamma>0$ porque $M\ge T^{1/2}$, conservando el primer error $Ce^{-d\lambda^2}$. Las uniones de $O(u^2 e^u+\log T)$ peticiones toleran este cambio incluso para $u=\alpha\sqrt{\log T}$. El piso $X_j\ge-CuB$ permanece válido por los mismos $\lceil u\rceil$ ensayos de N296.127–134, aún con ventanas de radio $O(uN)$ **en ese paso**.

Para un precio $z$, aplicar (G1) simultáneamente a $z'=z\pm w/B$ en la ventana terminal prescrita de radio $O(wN)$, a costo $Ce^{-du}$. Las celdas a cada precio se fijan determinísticamente y son $O(1+w)$. Para cada pareja tomar el signo de $d_{ij}=j-i-c_z T$, con cualquiera de los dos si es cero. Al descartar el descuento de (G1) a esos precios,
$$
 \begin{aligned}
 \frac{Z_z(i,j)}B
 &=\frac{Z_{z'}(i,j)}B-w\frac{|d_{ij}|}{N}
 +\frac{T}{B}\big[v(z')-v(z)-(z'-z)c_z\big]\\
 &\le Cu-w\frac{|d_{ij}|}{N}.
 \end{aligned}
$$
La última desigualdad usa $T w^2/B^3=u$ y (CU) en el compacto ampliado. El signo elegido después de ver la pareja es legítimo porque se exigieron ambas cotas. Se obtiene el techo global a precio $r$ usando $|y|\le 2w$. Para el radio de orígenes de (G3) tomar ahora coronas $aN,2aN$ desde $a=C_*w$. Por (G2) reforzado, con $\lambda=c_1w\sqrt a$ y $c_1>0$ pequeño, la oscilación es a lo sumo $waB/2$ salvo costo $Ce^{-dua}+CT^{-\gamma}$. De ahí que todos los candidatos en las coronas den $\le (Cu-wa/2+O(w/N))B$, menor que el piso para $C_*$ grande. La cota de cono y la suma en las coronas son las de §2.1.

En §2.2 se usan ahora $z_\pm=r\pm A_0w/B$ y radios $O(wN)$. La separación de los centros es $\asymp A_0 w N$ y la oscilación de equilibrio a escala de ventana con $\lambda=C\sqrt u$ es $\le C\sqrt{uw}B\le CuB$. La vuelta de precio y el cruce cuestan $O(w^2 B)=O(uB)$. El precio residual en el módulo es $O(ws)$ y la oscilación $O(\sqrt{us})$ tras dividir por $B$, hasta el paso mínimo $\Delta$. El reflejo y el redondeo se absorben como antes. En la referencia se mantienen los controles sobre cuadrados del §3, con $|x|,|y|\le 2w$ en la parte local. En el exterior la parábola menos un término lineal domina $k w|x|-Cu$ porque $|y|\le 2w$, $w^2=u$. El encadenamiento empieza aún en índice $O(u)$ y la derivada de la parábola en la ventana es $O(w)$. Esto da la variante propuesta de (G).

### 6.2. Costo de la entrada

Tomar $J=\lceil w\rceil$ y usar $b_u^\sharp$ en las puntas. El número de nodos sigue siendo $\le Cmu$. Para un hueco de longitud $l$ el exponente pagado es ahora $\le C_M(u+ul)$. Por $\sum l=2J=O(\sqrt u)$ y el mismo costo logarítmico de anchos y normalizaciones,
$$
                    p_E^{-1}\le \exp(C m u^2).
$$
La prueba interior por puentes es idéntica porque el primer término de $b_u^\sharp$ es $\sqrt{us}$. En los extremos la reserva vertical es $\ge Mu/2$ por $J-|a_i|\ge w/2$. En cada semieje exterior se exige incremento $\le u+(k/2)s$ salvo costo $e^{-ku/2}$, suficiente frente al descuento $kw|x|$ y al piso $-Cu-D$. Así se recupera (C) en la ventana $|y|\le w$ con error $C b_u^\sharp(\Delta)$ y mismo costo excepcional.

Para $m,q$ acotados, fijar $u=\alpha\sqrt{\log T}$ con $\alpha$ pequeña de modo que, tras absorber el factor $2^{|\mathcal M|}$, $C m\alpha^2<\zeta/2$. Entonces $\delta_E\le CT^{-\zeta/2}$. En las ventanas fijas el recorte de umbrales usa ahora $\pm C_0u$, y el desplazamiento $C b_u^\sharp(\Delta)$ cuesta $Ce^{-du}$ por (D). Las cajas para $W_p$ de dimensión fija se toman con paso $e^{-b\sqrt{\log T}}$ y $b$ pequeño según $q$. El cálculo de §4 da la tasa propuesta para la distribución y los momentos. Si se usa además la regularidad Hölder de $v''$ de JQ3, también la de $G''$ por (CU), el resto de Taylor de (Forma-tasa) cuesta una potencia inversa de $T$, absorbida por la nueva cota. No se desprende de este cambio una tasa mejor para el acoplamiento de toda la curva en (E2).
