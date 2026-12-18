# Segunda lectura independiente de N073

14 de diciembre de 2026, Santiago de Chile. Dictamen de un segundo agente de la auditoría. Reconstrucción desde los insumos internos indicados abajo. Los dos textos de contraste sólo se usan para delimitar qué se recupera.

**Dictamen.** Verifico (Cuatro), (Interpolación-propia) y la geometría conjunta del límite de N073, dadas las estimaciones de 01–24. No se necesita 25. En particular se puede reemplazar la parte de compacidad cualitativa de 60 una vez identificadas las escalas hasta factores acotados en ambos sentidos. El exponente de la interpolación de N073 por sí solo es menor que el de 60. En el último apartado matemático doy una deducción adicional candidata bajo (CU) que recupera incluso $T^{-1/40}$ sin usar 60.

Ley de los relojes independientes ordinarios, con equilibrios auxiliares ordinarios independientes del futuro sólo para estimar probabilidades a fechas deterministas. Fijamos un compacto de pendientes interiores y una pequeña ampliación interior. Los controles son uniformes en elecciones deterministas de la pendiente, incluida una sucesión variable. A pendiente dada son simultáneos en las cuatro coordenadas de cualquier compacto interior de $s<t$, con las caras de las marcas. No se concluye simultaneidad en pendientes elegidas mirando el ambiente.

## La ganancia frente a la formulación con límite superior

En el original regularidad.md, líneas 3–7 y 22–30, se fija el radio antes del límite. Para N073, líneas 16–39, hay que volver a 23, líneas 15–40 y 74–100. Tomo $B=B_T$, $R=B^2$, $\ell=\lambda^{\theta/2}$ y $a=\ell^{-1/4}$. Para cualquier duración física $w$ de malla entre $bT/2$ y $CT$, 22, líneas 31–45, da $B_w\asymp B$ y $R_w\asymp R$. Uniformemente en $T^{-1}\le\lambda\le\lambda_0$,
$$
 \frac{a}{B_w^{1/3}}\le C T^{-5\theta/24},\qquad
 \ell R_w\ge d T^{3\theta/2},\qquad
 \frac{B_w^{-1}}{\ell^{1/4}}\le C T^{-7\theta/8}.
$$
El primer cociente habilita los comparadores de 23 con su parámetro $\delta=1/3$. Se toma $\lambda_0$ pequeño para su umbral inferior. Una variación de fila $\le C\ell R+2$ cuesta en deriva $O(a\ell)$ en unidades $B$ y la oscilación centrada de cada equilibrio en uno de los $O(1/\ell)$ intervalos de la cubierta tiene norma $m$ de orden $\sqrt\ell$ por 16, líneas 3–9. Los fallos por comparadores y por oscilaciones a umbral una fracción fija de $\ell^{1/4}$ cuestan en conjunto
$$
 C_m\big(\ell^{m/4}+\ell^{m/4-1}\big)+C e^{-dT}.
$$
Los signos son los de 23, línea 87. La comparación de las entradas utiliza la identidad de máximos de dos vecinos en 23, líneas 89–100. Reemplazar cada dato por ese máximo requiere el módulo de salida a una fila a ambos lados de la reflexión y un costo $O(1/B_w)$ del centrado. Los dos últimos cocientes de arriba permiten pagarlo. Los extremos temporales son deterministas en esta comparación. Las ventanas trasladadas se redondean por un entero y se amplían en un número acotado de filas.

Sumar sobre $O(\lambda^{-2})$ parejas de fechas deterministas permite cualquier exponente $q$ eligiendo $m$ grande. Para los máximos en módulo de los premios de malla se usa 23, líneas 53–72, con costo $C_m\lambda^{m\theta/8-2}$. El control de 24, líneas 7–19, en una sola losa ampliada cuesta $C_m\lambda^{m\theta/8}$. La conversión a las unidades de $T$ sólo cambia constantes. Son estimaciones para cada radio determinista. No se necesita un mismo evento bueno para un continuo de radios.

El acceso simultáneo exponencial de N073, línea 16, se verifica por separado. Por 06, líneas 198–204, $c$ se mantiene en un compacto interior y por 22, línea 45, $R/T=o(1)$. Se elige un paso fijo mucho menor que $b(1-\sup c)$, de modo que al acortar hasta cuatro pasos se mantenga la velocidad en un compacto interior. En las $O(T^2)$ parejas posibles de filas sólo se ensayan intervalos de malla que cumplan esa condición. La cola inferior de la Poisson de 01, línea 9, y la unión dan $C e^{-dT}$. Prolongar por permanencia en ambos extremos conserva el acceso para ambas caras.

## Cortes de borde e interior común

En N073, líneas 41–52, los dos huecos de cada consulta tienen duración física entre $\lambda T$ y $3\lambda T$ y el interior común dura al menos $bT/2$ si $\lambda_0$ es pequeño. Escribo $P$ para el precio centrado de un hueco dividido por $B$ y $D$ para su oscilación transversal dividida por $R$. El peso de 24 se toma siempre en una punta exterior acotada. Usando $(1+3\lambda T)/T\le4\lambda$ en el evento anterior, se obtiene
$$
 P+k'\lambda^{-\theta}D\le C\lambda^{5\theta/8}.
$$
Para la conexión elegida desde la punta inicial, o hacia la punta final, también vale la desigualdad con $-P$. Sumarlas da $D\le C\lambda^{13\theta/8}$. Es esencial sumar ambas, ya que la cota de existencia con $-P$ sola no controla la oscilación. Esto deja los dos extremos interiores en la ventana ampliada. Al pegar por la malla se alcanza un precio total $\ge-C\lambda^{-\theta/8}$.

En un óptimo completo, al quitar sólo el hueco inicial queda la punta exterior final, y recíprocamente al quitar el final. Por ello el complemento cuesta por arriba $C\lambda^{-\theta/8}$ aunque el corte sea aleatorio. La cota inferior total obliga a cada hueco a tener $P\ge-C'\lambda^{-\theta/8}$. La desigualdad anterior da $D\le C''\lambda^{7\theta/8}$. Para comparar el óptimo de una consulta con la construcción de la otra, en cada lado la separación es a lo sumo
$$
 \lambda+2/R+C\lambda^{7\theta/8}=o(\lambda^{\theta/2})
$$
uniformemente al achicar $\lambda$, pues $1/R\le C\lambda^{2\theta}$. Se cambia primero una punta y después la otra en la malla. El interior aporta $2\lambda^{\theta/8}$ y los cuatro bordes a lo sumo $C\lambda^{5\theta/8}$ en el sentido requerido. Invertir las consultas da el módulo. Para el supremo se combinan el piso construido y 24 sobre el camino completo.

El caso extremo de dos caras opuestas de la misma marca con fila fija está incluido. No se comparan directamente los incrementos de altura de esa fila. Se aplican las dos desigualdades de 24 en cada cara prescrita, usando su posibilidad de elegir la otra fila, y se vuelve al mismo intervalo interior. La malla fija no contiene marcas casi seguramente. En una composición cruda general se asigna la marca al primer tramo según 01, líneas 7 y 17–22, o se usan lados compatibles. Un salto de corte cambia la fila de un lado al otro y se cuenta una sola vez. Para medir los supremos en un compacto arbitrario, se puede fijar la lista finita de marcas en las filas posibles, separar pisos y caras, y reemplazar cada desigualdad estricta por margen cerrado $1/n$ con unión sobre $n$. Los testigos restantes se proyectan desde el compacto por condiciones cerradas en cada lista. No hace falta aproximar todas las caras por una familia densa predeterminada.

## Momentos y aproximación

N073, líneas 56–67. Por 01, líneas 9–15 y 22, prolongando por permanencias a toda la caja y usando la unión sobre $O(T)$ filas de llegada, se obtiene $\|S_T\|_{2p}\le C_p(1+T)$ para $S_T=\sup |U_T^+|$. Basta sumar las colas factoriales a partir de un múltiplo grande de $T$. Pongo $\gamma=\theta/8$. Para $C\lambda_0^{-\gamma}\le l\le CT^\gamma$, (Cuatro) con $\lambda=(C/l)^{1/\gamma}$ da cola $\le C_q l^{-q/\gamma}$. Por encima del extremo superior,
$$
 \mathbb E[S_T^p\,;\ S_T>CT^\gamma]\le C_{p,q}(1+T)^pT^{-q/2}.
$$
Esto prueba todas las normas uniformes. El piso sólo se usa antes del centrado. No se integra el valor absoluto del crudo con $-\infty$.

En la ampliación compacta cada vértice está a distancia a lo sumo un paso. Para $h=\max(\lambda_T,T^{-1})$ la convexidad de la interpolación da costo $Ch^\gamma$ en el éxito. En el fallo, Hölder da $C_{p,q}h^{q/(2p)}$ en norma $p$. Se recupera $T^{-\theta/80}$ a la malla indicada, incluso permitiendo en general pasos menores que $1/T$ con el máximo anterior. El módulo a radio fijo, la proximidad uniforme en probabilidad y una exhaustión compacta dan el ajuste de las interpolaciones continuas. Los cambios deterministas de ambas unidades con factores e inversas acotados conservan estas conclusiones.

## Geometría e independencia

N073, líneas 70–88. Para traslaciones comunes $(a,b')$ en espacio y tiempo se desplazan las filas por $\lfloor Ra+cTb'\rfloor$ y los relojes por $Tb'$. El desfase de cada piso es a lo sumo una fila y se paga con un radio $C/R\vee T^{-1}$ que tiende a cero. En cada intervalo determinista se toman listas finitas de evaluaciones crudas con piso. Si los interiores de los intervalos son disjuntos, sus listas dependen de familias independientes de incrementos de Poisson por la convención abierta a izquierda. La factorización contra productos de funciones continuas acotadas pasa al límite por la aproximación, aunque la interpolación pueda usar tiempos de la losa vecina. La continuidad recupera cada restricción desde una familia numerable. La afirmación no abarca intervalos seleccionados mirando los relojes.

Para la composición, los centros se suman exactamente con la misma fila intermedia y la desigualdad para cada $z$ pasa al límite primero en una familia numerable. En un compacto de las variables exteriores con $s<u<t$ aplico 24 al primer tramo con peso en el origen y al segundo con peso en la llegada. Las oscilaciones dominan $|z-x|-2/R$ y $|y-z|-2/R$ hasta constantes de conversión, y los dos descuentos tienen coeficiente separado de cero. Se obtiene $V_T-d|z|$ con todas las normas de $V_T$ acotadas y simultáneamente para todo $z$ en el crudo sin piso. Si falta acceso el mayorante sigue siendo cierto precisamente por el valor $-\infty$.

En $|z|\le M$ fijo el supremo de la suma más $d|z|$ es continuo para la topología local uniforme. Para el abierto de exceso sobre $l$, Portmanteau da como mayorante de la probabilidad límite la inferior límite de las probabilidades aproximantes. Estas tienen superior límite $\le C_p l^{-p}$ usando el umbral crudo $l/2$ y el error en el compacto ampliado. La constante de la cola no depende de $M$. Agotar por enteros da decaimiento al infinito localmente uniforme y existencia del máximo.

En los crudos el candidato $z=0$ da simultáneamente un piso ajustado en ese compacto salvo falta de acceso de probabilidad evanescente. Junto al mayorante, esto confina todos los máximos con probabilidad de fallo de límite superior $\le\epsilon$ para $M=M(\epsilon)$. Se representan todas las filas del corte variando $z$. Por 01 la igualdad restringida es exacta en el éxito. El supremo del defecto absoluto restringido cambia a lo sumo tres veces el error uniforme en la ampliación. Portmanteau a umbral positivo y luego el límite decreciente del umbral dejan probabilidad $\le\epsilon$ de defecto no nulo para ese mismo $M$. La desigualdad para todo $z$ implica que un fallo irrestricto fuerza fallo restringido para cada $M$. Se deja bajar $\epsilon$ y se agota el dominio por compactos. No se intercambió el límite de campos con un máximo no compacto sin el confinamiento previo.

## Alcance respecto de 60 y mejora adicional candidata

Bajo (CU) en una ampliación, $2\kappa h\le w_h(r)\le 2K h$. La ecuación de 22, líneas 31–36, implica $2\kappa T\le B_T^3\le 2KT$ para $T$ grande. Basta entonces N073 para 60, líneas 181–189 y 200–217, en cuanto a ajuste, momentos de supremos, aproximación en probabilidad, composición, independencia y estacionariedad. Si se usan $\sigma,\tau$, hace falta además que ambos y sus inversas estén acotados. Ni la existencia de esos factores ni la identificación de la ley límite se deducen de la compacidad. Tampoco se deducen directamente los descuentos arbitrarios de 60, líneas 24–30 y 73–79, las potencias puntuales de (Malla-E) ni la tasa de las líneas 191–196.

**Deducción adicional de la tasa de interpolación bajo (CU), para revisión.** Se puede recuperar la última tasa conservando en el cálculo el descuento del óptimo. Elijo en 22 $\beta=9/8$, posible por (CU), de donde $\theta=8/25$. Tomo $\xi=1/100$. En 24, líneas 56–67, antes de rebajar la potencia se obtiene en ambas estimaciones $\delta^{5\theta/6}=\delta^{4/15}$, ya que $(5/6+\xi)/(1-\xi)>5/6$ y $\delta\le2$. La suma que controla la oscilación interna de la conexión preserva esta potencia.

Para cada $T^{-1}\le\lambda\le\lambda_0$ impongo con fallo $\le C_q\lambda^q$ la envolvente anterior y los módulos absolutos de los premios de malla acotados por $C\lambda^{-1/100}$. Valen los accesos anteriores. En los huecos del mismo interior común queda, para $D$ en unidades de $R$,
$$
 P+k'\lambda^{-8/25}D\le C\lambda^{77/300}.
$$
En la conexión vale también con $-P$, por lo que $D_{\rm con}\le C\lambda^{173/300}$. Para el óptimo el argumento del complemento da inicialmente $D_{\rm opt}\le C\lambda^{31/100}$.

En las parejas de fechas interiores impongo además el módulo espacial $C d^{9/20}$ para radios diádicos que cubran
$$
 \lambda^{17/30}\le d\le\lambda^{3/10}
$$
con factores dos en los extremos. En 23, líneas 15–40 y 87–100, tomo $a=d^{-1/4}$ y su parámetro $\delta=9/20$. En efecto $a\le C T^{17/120}=o(B_w^{9/20})$, $dR_w\ge cT^{1/10}$ y $B_w^{-1}=o(d^{9/20})$. La deriva cuesta $O(d^{3/4})$. Por 16 y la cubierta espacial, los errores cuestan $C_m(d^{m/4}+d^{m/20-1})$ más el fallo exponencial de acceso. Como $d\le 2\lambda^{3/10}$, la unión en $O(\lambda^{-2})$ pares y $O(1+|\log\lambda|)$ radios admite todo orden.

Sea $D_i$ la oscilación de cada borde del óptimo de la primera consulta. Comparando con las conexiones de la segunda, la separación a cada lado es $\le D_i+C\lambda^{173/300}$, pues $R^{-1}\le C\lambda^{2/3}$. Está por debajo del radio superior para $\lambda_0$ pequeño. Redondear hacia arriba a un radio de la lista, incluso si está por debajo del mínimo, cuesta en el módulo
$$
 C D_i^{9/20}+C\lambda^{(17/30)(9/20)}
       = C D_i^{9/20}+C\lambda^{51/200}.
$$
Se mantienen los términos negativos de los bordes del óptimo. La diferencia dirigida de las consultas es a lo sumo
$$
 C\big(\lambda^{77/300}+\lambda^{51/200}\big)
 +\sum_{i=1}^2\big(CD_i^{9/20}-k'\lambda^{-8/25}D_i\big).
$$
Cada paréntesis se mayora optimizando sobre $D_i\ge0$ por $C'\lambda^{72/275}$. Los tres exponentes superan $1/4$. Invirtiendo las consultas obtenemos la cota $C\lambda^{1/4}$ con fallo $\le C_q\lambda^q$ para todo $q$. El argumento de interpolación anterior da $C_p T^{-1/40}$ en la malla de 60. Esta mejora usa la comparación de escalas de (CU) y es independiente del dictamen favorable sobre N073.

## Versiones consultadas

Fechas locales de modificación en Santiago de Chile, UTC−03, y SHA-256. Las rutas cortas remiten a avances/auditoria_kpz/prueba/. El original de contraste está en avances/objetivo_2/forma/. Al cerrar releí 23 en N076, cuya línea 60 explicita el tratamiento por pareja de los fallos de acceso. No altera el cálculo. Las dos versiones de 25 quedan fuera de la dependencia.

| Archivo | Fecha local | SHA-256 |
|---|---|---|
| 01_modelo.md | 2026-12-14 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| 06_velocidad.md | 2026-12-14 18:54:04 | 854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012 |
| 16_difusivo.md | 2026-12-14 19:30:53 | 035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149 |
| 19_replicas.md | 2026-12-14 20:39:29 | fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60 |
| 22_escalas.md | 2026-12-14 20:46:50 | c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae |
| ../revisadas/23_puentes_v1.md | 2026-12-14 20:49:49 | 433952bdda61465b648de9043b3a73bb1d43098774ec43286ebaed23d66edde3 |
| 23_puentes.md | 2026-12-14 20:56:07 | adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099 |
| 24_tramos.md | 2026-12-14 20:50:43 | 8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a |
| ../revisadas/25_excesos_v1.md | 2026-12-14 20:51:38 | f91aedeb0e5e6b2e7b4bb62ec11264526b70f80755b1341219850b762bf5bf79 |
| 25_excesos.md | 2026-12-14 20:56:08 | 4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb |
| 26_cuatro.md | 2026-12-14 20:54:22 | cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9 |
| 60_compacidad.md | 2026-12-14 18:25:20 | 8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4 |
| regularidad.md | 2026-12-13 23:11:15 | e8a63cedd7f0c0884f79b014629d3a63d6bf26533ccb5fa84d8035ded8cd4898 |
