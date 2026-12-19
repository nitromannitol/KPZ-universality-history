# Impugnación independiente de la separación por dos huecos inversos

15 de diciembre de 2026, Santiago.

**Dictamen sobre N381.** No encontré una objeción sustantiva a (Separación por huecos), incluidas la uniformidad para orígenes arbitrariamente próximos, las dos ramas y la variante de orientación explicitada en N383. El muestreo opcional usa el hueco sin condicionar a supervivencia futura. El control de ventanas usa un momento de la **media condicional** del peso inverso. Intercambiar esos órdenes dejaría dos pasos sin justificación. En §5 doy una pequeña mejora del exponente. En §6 reconstruyo la identificación cualitativa desde las espigas y (Transición), prescindiendo del horizonte múltiple. El §7 es una propuesta independiente para sustituir también la marginal de índice cero de la referencia.

## 1. Versiones y alcance

|Archivo|Fecha y hora, UTC−3|SHA-256|
|---|---|---|
|[N381, archivada como N382](../revisadas/dos_huecos_inversos_v1.md)|2026-12-15 06:23:22|d26c28b7ca2f64cf2a01fdb7c154cc7a256dbd664a194827e1f95dc2480180a6|
|[N383](../alternativas/dos_huecos_inversos.md)|2026-12-15 06:25:42|3b3bd1ac73458a37f4db851d8bcf7518a90dacd01e9bdbcf08b4562a0afee13c|
|[N328 §§5–6](disjuntas.md)|2026-12-15 04:43:38|fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4|
|[N326 §§2, 5–7](separacion_airy.md)|2026-12-15 04:35:44|1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a|
|[N361 §2](../alternativas/trasladar_hoja.md)|2026-12-15 05:45:26|f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4|
|[N371 §2](../alternativas/trasladar_paisaje.md)|2026-12-15 05:56:51|66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c|
|[N229](../prueba/70_interfaces.md)|2026-12-15 00:52:20|8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801|
|[N299](../prueba/72_transicion.md)|2026-12-15 03:49:18|cc2807d43605314cba211597b0d4f882fe3241260ab28e5055409851ac89297e|
|[N333](../prueba/72_unicidad.md)|2026-12-15 04:49:48|2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4|
|[N232](../prueba/73_referencia.md)|2026-12-15 00:52:20|7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68|

Para los §§2–5 trabajo en la ley del paisaje dirigido de referencia y con los parámetros de N381. Para el §6 tomo como premisas las hipótesis geométricas de N229 y la igualdad exacta (Transición) de N299 para toda duración y toda entrada determinista de soporte finito. Este argumento no evalúa las tasas de aproximación de columnas discretas de OSBD ni condiciona movimientos de Poisson como si fueran líneas brownianas.

Fuentes primarias cotejadas el 15 de diciembre de 2026. Las huellas externas corresponden al texto extraído de las líneas inclusivas del visor, concatenadas con espacio tras quitar los rótulos del visor, reducir blancos consecutivos a uno y quitar blancos extremos, en UTF-8.

* [Dauvergne, Ortmann y Virág, *The directed landscape*, v7 del 12 de octubre de 2022](https://arxiv.org/pdf/1812.00309v7), DOV. Teoremas 1.3, 2.1, 2.5, proposición 4.1, lemas 5.1–5.3, definiciones 8.1 y 10.1, lema 10.2. Líneas 117–127, 674–698, 734–742, 1110–1119, 1303–1310, 1345–1363, 1385–1397, 1529–1545, 2431–2438, 2522–2532, 3465–3484, 3493–3520. SHA-256 afc735d8afe4e4bc13db7ffe92dedbbbc1219f163bb2bebb709f60af17c4ce20.
* [Corwin y Hammond, *Brownian Gibbs property for Airy line ensembles*, v2 del 5 de marzo de 2013](https://arxiv.org/pdf/1108.2291v2#page=6), CH. Definición 2.3, lemas 2.6–2.7, teorema 3.1. Líneas 294–340, 429–501, 849–859. SHA-256 88a70bd896fb2e3f9ded89c998680ed029535e37a504d41244f4ec66e2958bae.
* [Dauvergne y Virág, *The scaling limit of the longest increasing subsequence*, v4 del 18 de noviembre de 2026](https://arxiv.org/pdf/2104.08210v4#page=108), proposición 14.1. Líneas 7018–7032. SHA-256 614794348810f45e7ca669da9569de6a621ab939f51f9b7e47e7e93c15c70317.

Hay una discrepancia tipográfica en el [HTML de DOV v7](https://arxiv.org/html/1812.00309v7). Con los extremos $2xn^{-1/3}$ y $1+2yn^{-1/3}$ el teorema 1.3 centra por $2\sqrt n+2(y-x)n^{1/6}$, mientras que en la definición previa al 8.3 falta el segundo factor dos. Se usa 1.3 en N381 y aquí. El desarrollo de $2\sqrt{n(1+2(y-x)n^{-1/3})}$ y el teorema 2.1 confirman esa elección.

## 2. Dos mínimos con tiempos sin ordenar

Sean $X_1,X_2,X_3$ movimientos libres independientes de varianza dos, en orden inicial decreciente, con derivas constantes de módulo $\le A$, $A\ge1$. Denoto por $d_i=X_i-X_{i+1}$ los huecos y por $\zeta$ la primera colisión. Para un hueco de valor inicial $d>0$,
$$
 \mathbb P_d(\text{sobrevive hasta }t)\le C d(t^{-1/2}+A).
$$
Basta usar $t\wedge A^{-2}$ y escalar. En tiempo uno, con deriva acotada, se integra la densidad de la diferencia de varianza cuatro absorbida en cero. Sin deriva es la resta de dos gaussianas reflejadas, cuya diferencia para $d\le1$ se acota por $Cd(1+|x|)e^{-c x^2}$ en la posición final $x>0$. La deriva multiplica por a lo sumo $Ce^{C|x|}$. Para $d>1$ en unidades reescaladas basta la cota uno.

Condicional en $X_2$ las dos pruebas de supervivencia son independientes. Sus probabilidades como funciones de la trayectoria de $X_2$ son una decreciente y la otra creciente. Las evaluaciones de $X_2$ en mallas están asociadas al ser funciones crecientes de incrementos independientes. Por mallas densas y pasos a márgenes positivos decrecientes se obtiene la misma desigualdad para estas pruebas. Para duración al menos $1/2$,
$$
 \mathbb P(\zeta>t)\le C A^2 d_1(0)d_2(0).
$$
La correlación negativa entre los incrementos de ambos huecos nunca se sustituye por independencia.

Fijemos plazo $T_0$ de entrada acotado y reservemos al menos media unidad de supervivencia posterior. Para el orden de entradas $1,2$, sea $\sigma$ la primera visita de $d_1$ a $(-\infty,b_1]$. Sólo se continúa si $\sigma\le T_0$, $\sigma<\zeta$ y la visita del otro hueco no fue anterior. Esta información está en la sigma-álgebra de $\sigma$. Sea $\tau$ el mínimo de la primera visita de $d_2$ a $(-\infty,b_2]$ desde $\sigma$, la colisión y $T_0$. Se permiten $\sigma=0$ y $\tau=\sigma$. Por Markov fuerte e integración del control de un hueco,
$$
 \mathbb E(\tau-\sigma\mid\mathcal F_\sigma)
 \le\int_0^{T_0} C b_1(t^{-1/2}+A)\,dt\le C A b_1.
$$
La martingala compensada de $d_1$ puede detenerse en esos tiempos acotados, truncando $\sigma$ en el plazo para las realizaciones sin primera visita. Por tanto
$$
 0\le d_1(\tau),\qquad
 \mathbb E[d_1(\tau)\mid\mathcal F_\sigma]\le b_1+C A^2 b_1.
$$
En el caso de éxito a la segunda parada, la supervivencia que resta cuesta a lo sumo $C A^2 b_2 d_1(\tau)$. La no negatividad permite quitar el indicador de éxito **dentro** de la esperanza que multiplica $C A^2 b_2$. Así resulta $C A^4 b_1b_2$. Con el orden inverso se repite el cálculo. El empate se cubre en cualquiera de los dos. Sin derivas la esperanza se reduce al valor a la primera parada. Para una sola entrada se usa directamente $C A b_i$. Las constantes no dependen del cociente entre umbrales.

## 3. Ventanas y pesos inversos

Hay a lo sumo $(L+2)^2$ pares de celdas enteras que pueden contener las dos visitas en un intervalo de longitud $L$. Se consideran determinísticamente antes de observar las líneas. Cada una se ensancha a tres unidades y se aplica la regla de fusión de N328 §6.2. Si se tocan las ampliaciones de razón $K$ queda una ventana de longitud $\le3(2K+1)$, en otro caso quedan dos con ampliaciones disjuntas. Las visitas buscadas están al menos a una unidad de las fronteras. No hace falta que ocurran en el orden de los índices.

CH 3.1 da Gibbs con varianza dos tras deshacer el factor $2^{-1/2}$ de esa referencia. Fijado el exterior de las tres primeras líneas en la unión de las ventanas $I$, se tienen puentes independientes entre ventanas, con el orden estricto por encima de la cuarta exigido en cada una. Esto se deduce tomando Gibbs en la envolvente total y condicionando luego en el espacio intermedio. Dejamos los normalizadores $Z_I$ completos y quitamos sólo la barrera inferior en el numerador. Restada la recta de la primera cuerda, los módulos de las pendientes restantes se acotan por
$$
 A_I=1+\sum_{x\in\partial I}(\mathcal A_1(x)-\mathcal A_3(x)).
$$
Hasta media unidad antes del final de una ventana de duración $T$, los tres puentes tienen densidad a lo sumo $(2T)^{3/2}$ respecto de movimientos independientes con esas derivas. Es el cociente de las densidades de llegar a los extremos dados en la duración restante y en la duración total, evaluada esta última en la media. El §2 se aplica con plazo $T-1$. En dos ventanas se usan las pruebas de una entrada. En ambos casos queda por promediar como máximo
$$
 C b_1b_2\prod_I\frac{A_I^4}{Z_I}.
$$

Reconstruyo la cuenta del inverso. En una ampliación $J=[-S,S]$, $I=[0,t]$, $S=Kt$, se quita la tangente de la parábola por traslación afín, preservando brechas y probabilidades de aceptación. Se fijan extremos $x,y$ y cuarta curva $f$ según el exterior de $J$. En la ley $\nu$ de puentes libres denotemos por $N$ el orden completo sobre $f$, por $N_0$ el orden sobre $f$ sólo en $[-S,0]\cup[t,S]$ y por $\mu=\nu(\cdot\mid N_0)$. El lema 2.7 de CH permite un subconjunto medible de tiempos, en particular esta unión cerrada. La positividad de la aceptación entre puntas admisibles se obtiene por soporte de los puentes. El cambio de ley exterior a $I$ de $\mu$ hacia la condicional verdadera es $Z_I/\mu(N)$. Como $A_I$ sólo usa las puntas,
$$
 \mathbb E[A_I^4/Z_I\mid\mathcal F_J]=\mu(A_I^4)/\mu(N).
$$

Tomemos $D=\sqrt t+\operatorname{osc}_I f$ y $M=\sqrt S+\operatorname{osc}_J f+\max_{i\le3}|x_i-y_i|$. Al subir ambas puntas de la fila $i$ en $M+(4-i)\sqrt S$, la nueva ley con restricción $N_0$ domina a $\mu$. Bajo la ley libre con esas puntas, desviaciones de las cuerdas de módulo $\le\sqrt S/3$ en todo $J$ tienen probabilidad absoluta positiva y garantizan $N_0$. También garantizan las cotas $B_i(0)\le x_i+C M$, $B_i(t)\le y_i+C M$ para las tres trayectorias $B_i$. Como estas cotas son decrecientes tienen probabilidad uniformemente positiva bajo $\mu$.

Sobre ese evento se agrega a las dos puntas interiores el vector $z_i=(4-i)D$, uniendo por rectas con cero a ambos extremos de $J$. Se preserva $N_0$. El logaritmo del cociente de densidades en imagen y origen es
$$
 -\frac{2(B(0)-x)\cdot z+|z|^2}{4S}
 -\frac{2(B(t)-y)\cdot z+|z|^2}{4(S-t)}
 \ge -C(D^2+DM)/S .
$$
En la imagen los huecos de las puntas interiores son al menos $D$ y la última línea en cada punta supera $\max_I f$ por al menos $\sqrt t$. Basta entonces imponer en los puentes centrales libres desviaciones de módulo $\le\sqrt t/3$ con probabilidad absoluta positiva. Por ello $\mu(N)^{-1}\le C e^{C(D^2+DM)/S}$.

Para controlar este exponencial se puede usar directamente (Incrementos libres) de N371, deducido para líneas compensadas a partir de la logconcavidad de (Orden de Dyson) de N361 y DOV 2.1. En un intervalo determinista de longitud $l$, mallas de pasos $l2^{-j}$ y umbrales $C(u+\sqrt j)\sqrt{l2^{-j}}$ dan oscilación $\le C u\sqrt l$ salvo probabilidad $\le C e^{-c u^2}$ para $u\ge1$. Reponiendo la parábola en las coordenadas locales,
$$
 D\le C(t^2+\sqrt t\,U),\quad M\le C(S^2+\sqrt S\,U),\qquad
 \mathbb P(U>u)\le Ce^{-cu^2}.
$$
Estos controles rigen en la ley original de los exteriores. Al expandir y aplicar Young, $C(D^2+DM)/S\le C_K t^3+C'K^{-1/2}U^2$ con $C'$ independiente de $K$. Se fija $K$ para que $3C'K^{-1/2}<c$. La longitud máxima tras la fusión depende de ese $K$ ya fijo. Así $\|\mu(N)^{-1}\|_3$ es uniformemente acotada para las ventanas necesarias.

También, en ambas puntas interiores, la brecha total se acota por el exceso de la primera línea sobre $f$. Se domina su cuarta potencia por el momento correspondiente de la línea con puntas subidas y condicionamiento $N_0$. Se quita este condicionamiento a costo constante por el minorante anterior. Los momentos gaussianos libres y las definiciones de $M$ y de los extremos dan
$$
 \mu(A_I^4)\le C(1+M+y_1-f(S))^4.
$$
La brecha $y_1-f(S)$ tiene momentos de todo orden por estacionariedad y las colas de un punto de las primeras cuatro curvas de N328 §5. Por Hölder con exponentes de norma $6$ y $3$, la media condicionada de $A_I^4/Z_I$ tiene segunda norma uniformemente acotada. En ampliaciones separadas, dadas las curvas exteriores a **su unión**, las integrales interiores se factorizan y cada media depende sólo de las puntas de su ampliación y la barrera correspondiente. Cauchy–Schwarz al reintegrar da una cota constante para la esperanza del producto. Esto prueba $C(1+L)^2b_1b_2$ sin postular segunda norma del peso inverso original.

## 4. Un solo ensamble invertido

En las coordenadas de N381 §3, $X=(x_j-x_i)s^{-2/3}>0$ es determinista y $\bar X<\hat r$ en las ventanas de interés para $n$ grande. Por DOV 4.1 y 5.1, la primera curva de $W$ da los pasos desde cero y los pasos desde $\bar X$ a la primera curva coinciden con los del ambiente original. DOV 1.3 da la convergencia conjunta en el compacto a los perfiles de los dos orígenes. No se cambia de ensamble para leer el segundo origen. Por prolongación $F_l=Y_l^n-A_l^n$ es no decreciente. Separando el último salto se obtiene el máximo corrido de $F_{l+1}+A_{l+1}^n-A_l^n$. Si $F_l(r)>F_l(a)$ hay un tiempo óptimo $v\in(a,r]$, y
$$
 0\le D_l(r)=Y_l^n(r)-Y_{l+1}^n(r)
 \le (A_l^n-A_{l+1}^n)(r)-(A_l^n-A_{l+1}^n)(v).
$$
La primera desigualdad usa el salto inmediato en $r$, permitido incluso si coincide con otro. La segunda descarta $F_{l+1}(v)-F_{l+1}(r)\le0$.

Para $r$ fijo se invierte el ambiente de movimientos originales alrededor de $\hat r$, cambiando signo e índices y descontando las alturas iniciales. Son nuevamente movimientos independientes hasta $\hat r$. Su transformado $W^*$ es el de DOV (26). Por 5.2 y 4.1 los pasos múltiples desde cero al tiempo $\hat r$ con extremos repetidos coinciden antes y después de invertir. Por 5.1 son las sumas de las primeras $l$ alturas de los respectivos transformados. Al restar sumas consecutivas se obtiene la igualdad de alturas en $\hat r$, camino a camino.

Por DOV 5.3, al paso de $W$ hasta la línea $l$ se le asigna $W_l(\hat r)$ menos el ínfimo del paso de índices crecientes en $W^*$ desde $\hat r-\bar X$ hasta $\hat r$. Para $l\le3<n$, sumando incrementos entre saltos, ese ínfimo es
$$
 W_l^*(\hat r)-W_1^*(\hat r-\bar X)
 +n^{-1/6}\min_{r-X\le v_1\le\cdots\le v_{l-1}\le r}
                      \sum_{a=1}^{l-1}g_a^*(v_a).
$$
Se admite el costo cero de la lista vacía y cualquier línea omitida por saltos instantáneos en los extremos. La identidad de alturas cancela los términos con índice $l$. Por tanto $Y_l^n(r)$ es una cantidad común menos $B_{l-1}^*$, y
$$
 D_l(r)=B_l^*-B_{l-1}^*\ge \min_{[r-X,r]}g_l^* .
$$
Para esta última desigualdad, el prefijo de un minimizador para $B_l^*$ cuesta al menos $B_{l-1}^*$. Se usan ambos huecos del mismo ensamble en el mismo extremo determinista $r=(z+q)'$.

Con $J=[z-\delta,z+q]$, los dos aumentos $E_n,B_n$ exigen por tanto los dos acercamientos en ese único intervalo inverso. En unidades físicas, la compensación parabólica tiene pendiente $O(V^2)$ y la escala de las oscilaciones compensadas en longitud $h$ es $\sqrt h$ por cancelación de $s^{1/3}$ y $s^{-1/3}$. El encadenamiento del §3 y Portmanteau sobre los cerrados de mala oscilación permiten cobrar, en límite superior, $e_V$ para excluir oscilaciones mayores que $CV\sqrt q$ en $I$ y $CV\sqrt\delta$ en $J$, aumentando la constante para incluir las parábolas. En particular $CV\sqrt q\le\alpha$ al elegir $B_0$ grande.

Quedan umbrales deterministas $C V s^{-1/3}\sqrt q$, $C V s^{-1/3}\sqrt\delta$ para los mínimos inversos. La ley del transformado inverso hasta $\hat r$ se extiende prolongando los movimientos originales invertidos con incrementos independientes. DOV 2.1 y Portmanteau en las dos condiciones cerradas permiten aplicar §3 en longitud $X\le2 V^{5/3}$. Se obtiene incluso
$$
 \limsup_n\mathbb P(E_n\cap B_n)\le C V^C\sqrt q\sqrt\delta+e_V.
$$
El argumento no pide independencia de la lectura original e invertida ni una velocidad de convergencia uniforme en $X$. Todos los límites se toman a parámetros fijos y los mayorantes resultantes son uniformes. Para $x_i=x_j$ el incremento estricto es imposible.

## 5. Costos de contacto

Se toma $G$ independiente de la primera losa. Por DOV 8.1, 10.1 y 10.2 la columna tiene la ley de $w^{1/3}\mathcal A_1((y-u)w^{-2/3})$. Se puede añadir el resto de ese ensamble en una realización independiente del pasado. Usar $E_n$ y el contacto estricto con umbral $2c_0\alpha$ da un abierto en las tres curvas que contiene el evento límite de interés. Así basta un mayorante de la suma de los límites superiores de las dos ramas. Los incrementos estrictos y los contactos débiles no exigen excluir átomos.

**Sin segundo aumento.** En $B_n^c$, $\widetilde F_2$ es constante en $J$. En $E_n$ el máximo de $Y_2^n-A_1^n$ sobre la celda, leído en las coordenadas normalizadas, supera el máximo del pasado hasta su punta izquierda. De ahí que $A_2-A_1$ en $[z-\delta,z]$ quede bajo su máximo en $I$, en unidades físicas. Al cobrar las oscilaciones de $I$, queda (Tres movimientos). Sólo pide desigualdades cerradas en el par de curvas y la columna, por lo que se pasa al límite para mayorarlas.

Se fijan los exteriores a las tres primeras curvas en cada una de dos ventanas independientes de longitud natural cuatro, centradas en la imagen de $z$. Las pendientes físicas son $O(V^4)$ salvo $e_V$ por las pendientes parabólicas y la cota subgaussiana de los incrementos compensados en longitud natural cuatro. Es un evento de puntas. Se quitan orden y barrera en los numeradores, manteniendo el producto de dos inversos de aceptación de esperanza acotada por §3 e independencia. Los incrementos libres en el intervalo observado ocupan menos de media ventana. Respecto de movimientos con las derivas de las cuerdas, su densidad es a lo sumo $\sqrt2$ por curva, pues los incrementos del complemento tienen longitud al menos media ventana y se condiciona la suma total a su media. El mayorante deja ramas izquierda y derecha independientes desde $z$. La inversión de la coordenada de la columna sólo cambia los signos de las derivas según la rama leída.

Hacia la izquierda se pide el orden de los incrementos de $A_2,A_1,-G$ con holguras $2\alpha,2c_0\alpha$ y hacia la derecha el de $A_1,-G$ con la segunda holgura. Se aumentan ambas a $C_{c_0}\alpha$ para exigir orden estricto. En tiempos normalizados a uno las derivas quedan acotadas por $C V^4\sqrt{R_*}$. Para $p=2,3$ movimientos, huecos iniciales iguales $h\le1$ y derivas acotadas, la supervivencia cuesta $Ch^{p(p-1)/2}$. En efecto, el determinante de reflexión de N333 se factoriza, sin deriva, como gaussianas por el Vandermonde en $e^{hb_i/2}$ para las posiciones finales $b_i$. Cada diferencia aporta un factor $h$ y una cota de crecimiento a lo sumo exponencial lineal por un polinomio. El mismo tipo de cota absorbe el cociente de densidades con deriva. Si $h>1$ basta la cota uno. El costo integrado es
$$
 C(\alpha/\sqrt\delta)^3(\alpha/\sqrt{R_*})+e_V
 \le CV^C q^{1.60}+e_V.
$$

**Con segundo aumento.** Se mantiene finita la primera losa. En el intervalo físico de Dyson que comienza en $\bar X>0$, el peso de las curvas ordenadas de N361 conserva fijos sus factores de Vandermonde al dejar libres sólo dos intervalos interiores de la curva superior. Para el extremo final puede usarse exactamente la punta derecha fijada del último de esos intervalos. En la columna se usa CH 3.1. Fijando el resto, incluida la celda $I$, hay cuatro puentes independientes de varianza dos condicionados cada uno a una barrera inferior continua. Los intervalos libres de cada curva son $(z-R_*,z)$ y $(z+q,z+R_*)$.

$B_n$ es medible con los datos fijados. $E_n$ es creciente, pues el máximo en $I$ de $Y_2^n-A_1^n$ queda fijo y el máximo hasta la punta izquierda disminuye o se conserva al subir la primera curva. $C_z^n$ es decreciente por estar fijadas ambas alturas en $z$. La asociación de los puentes condicionados usada en N326 §5 se puede verificar directamente. En una malla de tiempos, con restricciones inferiores en sus nodos, el siguiente valor dado el anterior tiene densidad proporcional al núcleo gaussiano del paso por una función no negativa del siguiente valor que incorpora todo el futuro. Al subir el anterior, el cociente de densidades es creciente en el siguiente valor. Por cuantiles sucesivos las coordenadas se generan como funciones crecientes de uniformes independientes. Se obtiene asociación para el producto. Se pasa a mallas densas con margen positivo fijo sobre la barrera, luego al límite del margen decreciente a cero, usando soporte de los puentes, continuidad y las separaciones estrictas en los extremos. Basta primero para funciones continuas acotadas monótonas. Los eventos aquí usados se aproximan por funciones de ese tipo de los máximos, con límites puntuales también en las igualdades. La dominación de los puentes libres al condicionar por barreras inferiores resulta de su propia asociación.

El costo es entonces a lo sumo la probabilidad condicional de $E_n\cap B_n$ por la probabilidad libre del contacto. En la ley original se cobra $e_V$ en límite superior para asegurar las cotas de las puntas de N381 §5. La suma libre en cada intervalo es un puente de varianza cuatro. Si las distancias al techo son $a,b\ge0$, la probabilidad de respeto en longitud $l$ es a lo sumo $1-e^{-ab/(2l)}\le ab/(2l)$, y es cero si un extremo supera el techo. Cada longitud es $\ge R_*/2$, la distancia interior $\le CV^C\alpha$ y la exterior $\le CV^C\sqrt{R_*}$. Se multiplican los dos factores y se reintegra. Queda
$$
 CV^C\alpha^2\limsup_n\mathbb P(E_n\cap B_n)+e_V.
$$
Con los umbrales de N381 da $CV^C q^{1.59}+e_V$, pues $3(0.49)+0.24/2=1.59$. Con el umbral más preciso que ya da el encadenamiento del §4 queda $CV^Cq^{1.60}+e_V$, por $2(0.49)+1/2+0.24/2=1.60$. Los factores polinómicos por errores $e_V$ se absorben en errores del mismo tipo.

**Orientación.** La proposición 14.1 de Dauvergne y Virág autoriza la reflexión espacial de las dos losas conjuntamente como campos. En $[z-q,z]$ se pasa a $[-z,-z+q]$, con el contacto en la punta derecha original transformado en el contacto en la punta izquierda reflejada. Al intercambiar los índices de origen, el cambio de signo del incremento por orientación se cancela con el cambio de signo de la diferencia. Si el centro original es la otra punta, N383 permite pasar primero a la indicada. La oscilación de la suma a distancia $q$ es $\le2\alpha$ salvo $e_V$ y $q+(2V)^{-30}\le R_*$ para $B_0$ suficientemente grande. Se usa $2V$ en el enunciado base aumentando previamente el exponente mínimo de la hipótesis sobre $q$. Esto asegura $q\le(2V)^{-B_0}$, $4\delta<(2V)^{-30}$ y $\log(1/q)\le2V$. La orientación básica basta para §6.

## 6. Identificación cualitativa desde espigas sin horizonte múltiple

Supongo la geometría de N229, (Par) y (Transición) para cada duración. Conocer la ley de cada hoja basta por independencia de hojas consecutivas, composición con supremos sobre racionales y continuidad. Para una duración fija se trasladan y reescalan las coordenadas de los dos campos a tiempo uno. (Par) y las transiciones para todas las listas de espigas se conservan en esas unidades. El candidato no necesita invariancia de escala.

Tomemos $A,R$ independientes y una lista finita de pares $(x_i,y_i)$, $x_i$ no decrecientes. Para $0<s<1$ pongamos
$$
 Y_i^s=\max_x\{R(x_i,0;x,s)+A(x,s;y_i,1)\}.
$$
En $s=0,1$ usamos las respectivas listas de alturas de $A,R$. Para $0<\gamma<1/2$ fijo, en un paso $\gamma\le s<t=s+d\le1-\gamma$, con $d=(1-2\gamma)/n$, sea
$$
 H_i(x)=R(x_i,0;x,s),\quad G_i(z)=A(z,t;y_i,1),\quad
 m_i=\max_z\{H_i(z)+G_i(z)\},\qquad
 V_i(P)=\max_{x,z}\{H_i(x)+P(x;z)+G_i(z)\}.
$$
El exterior formado por todos los $H_i,G_i$ es independiente de la losa $P$ para $P=A_{s,t}$ y para $P=R_{s,t}$. Por composición, los vectores $V(P)$ respectivos tienen leyes de $Y^s,Y^t$.

Una sola columna $G_i$ tiene exactamente la ley de referencia. En efecto, las condiciones $G_i(z_a)\le b_a$ simultáneas se leen como una sola salida a lo sumo cero desde las espigas $(z_a,-b_a)$, combinando repeticiones por máximo de altura. Se aplica (Transición) y luego continuidad. Además las transiciones se extienden a cualquier entrada continua en un intervalo compacto e inactiva fuera, por densificación con listas finitas, y a cada $H_i$ a exterior fijo. Para este último caso (Global) y el decaimiento cuadrático de $H_i$ permiten maximizar en un compacto común para destinos acotados. En particular cada $V_i(P)$ tiene la misma ley a exterior fijo para ambas elecciones de $P$, aunque la ley conjunta esté por determinar.

**Control del paso.** Sean
$$
 \ell=d^{2/3},\quad V=\ell^{-\varepsilon},\quad L=V/8,\quad
 q=\ell^{0.99},\quad \alpha=q^{0.49}.
$$
Elegimos $\varepsilon>0$ suficientemente pequeño al final. Se exige desde ahora $\varepsilon B_0<0.99$ y $\varepsilon<0.0099$. Para $\ell$ pequeño las duraciones exteriores son $\ge V^{-1}$, $\log(1/q)\le V$ y las posiciones de interés quedan en la caja de N381. Llamo rápida a una excepción de probabilidad $O_{b,\gamma}(\ell^b)$ para todo $b>0$, uniformemente por paso y permitiendo dependencia de la lista. Los errores $e_V$ y sus productos por potencias fijas de $\ell^{-1}$ son rápidos.

Por (Global), $m_i,V_i(P)$ tienen todos los momentos uniformes a $\gamma$ fijo. Para el piso basta $x=z=0$ y para el techo se absorben errores de crecimiento $1/4$ en las parábolas de los tramos exteriores. Exigiendo los controles aleatorios de (Global) a lo sumo $V$ salvo excepción rápida, se excluyen en esos máximos $|x|>L$ o $|z|>L$ para $V$ grande. En efecto, los descuentos de los extremos dominan $c(x^2+z^2)-C$ frente a $C V(1+|x|+|z|)^{1/4}$ y el piso $-C_\gamma V$. Lo mismo vale para
$$
 E_i=\{z:H_i(z)+G_i(z)\ge m_i-\alpha\}.
$$

En $[-3L,3L]$ se imponen también las cotas
$$
 |P(x;z)+(x-z)^2/d|\le V\sqrt\ell,\qquad
 \operatorname{osc}_{J}H_i+\operatorname{osc}_{J}G_i\le C_\gamma V\sqrt q
$$
para todo subintervalo $J$ de longitud $\le4q$ en la segunda. Para la primera basta (Par) en $O((1+L/\ell)^2)$ cajas. Para la segunda se usan ventanas de longitud $6q$ de una red de paso $q$, el encadenamiento de §3 y las pendientes parabólicas $O_\gamma(V)$ en la ley marginal de cada curva. Los fallos son rápidos. No hace falta independencia entre columnas distintas.

Sea $D$ la unión de las celdas cerradas de paso $q$ que tocan $[-2L,2L]$. Se admiten $f=H_i|_D$ o cualquier perfil continuo que sobre cada celda copie los incrementos de algún $H_i$ o sea constante, inactivo fuera de $D$. Para $|z|\le L$, $x\in D$ y $b=|x-z|/q$,
$$
 |f(x)-f(z)|\le C_\gamma V\sqrt q(2+b),\qquad
 (x-z)^2/d=b^2\ell^{0.48}.
$$
Para $b\ge1$ este descuento domina al incremento y al error de la losa frente al competidor diagonal. Para $b\le1$ el incremento y el error son $o(\alpha)$, pues $0.495-\varepsilon>0.4851$. De ahí
$$
 (P f)(z)=\sup_{|x-z|<q}\{f(x)+P(x;z)\},
 \qquad |(P f)(z)-f(z)|\le\alpha/3.
$$
La restricción de $H_i$ a $D$ no afecta el máximo conjunto en $V_i(P)$ en los controles. En consecuencia $|V_i(P)-m_i|\le\alpha$ y se puede maximizar en $z\in E_i\cap[-L,L]$.

**Pegado.** Un índice $i$ está activo en una celda de $D$ si su distancia desde $E_i$ es a lo sumo $q$. Si en una celda dos activos $i<j$ tienen diferencia no constante, el exterior es incompatible. Por el máximo corrido y el límite en ley de §4, $H_j-H_i$ es no decreciente casi seguramente. Una diferencia no constante da entonces el incremento estricto de N381. Los orígenes repetidos tienen diferencia idénticamente nula. En la celda $[z,z+q]$, la actividad de $i$ obliga a un punto de $E_i$ a distancia $\le2q$ de $z$. Por la oscilación ya impuesta,
$$
 \sup_{u\in\mathbb R}\{H_i(u)+G_i(u)-H_i(z)-G_i(z)\}\le 2\alpha.
$$
La columna de esa prueba tiene la ley de referencia y es independiente de **todo** el pasado. Basta usar N381 con $c_0=2$, y sumar en $O(V/q)$ celdas y en los pares de la lista. El resultado es
$$
 \mathbb P(\text{incompatible})\le C_\gamma V^{C+1}q^{0.59}
                         +\text{error rápido}.
$$

En un exterior compatible se arma un único $F$ anclado en cero en la punta izquierda de $D$, sumando en cada celda los incrementos del menor índice activo o cero si no hay activos. En $[z-q,z+q]$ para $z\in E_i\cap[-L,L]$ se copian los incrementos de $H_i$ pues todas las celdas tocadas tienen activo a $i$. Por continuidad se incluyen los extremos. En los controles se tiene
$$
 V_i(P)=\max_{z\in E_i\cap[-L,L]}
        \{(P F)(z)-F(z)+H_i(z)+G_i(z)\}.
$$
El lado derecho, definido con valor $m_i$ si el compacto es vacío, tiene la misma ley vectorial a exterior fijo por (Transición) para un único dato. Los supremos, la actividad y el perfil son medibles por continuidad y listas densas, relajando en $1/k$ el umbral del compacto y pasando al límite. En esta comparación de tests acotados se paga sólo la probabilidad **incondicional** de fallos de los controles.

En incompatibilidad se aplica Taylor de orden uno en $m$ a un test acotado con dos derivadas continuas acotadas. El término constante y cada término de primer orden tienen iguales esperanzas a exterior fijo por la igualdad marginal de cada $V_i(P)$. El indicador de incompatibilidad es exterior. El resto cuesta $C\alpha^2$ en los controles y un error rápido en media fuera de ellos por Cauchy–Schwarz y los cuartos momentos. Al sumar en $n=O(\ell^{-3/2})$ pasos, el costo es a lo sumo
$$
 C_\gamma V^{C+1}\ell^{-3/2}q^{0.59+0.98}
   +\text{error rápido}
 =C_\gamma\ell^{0.0543-(C+1)\varepsilon}
   +\text{error rápido}.
$$
Basta exigir además $(C+1)\varepsilon<0.0543$. El exponente $C$ del mayorante de N381 es independiente de $\varepsilon$. Así $Y^\gamma$ y $Y^{1-\gamma}$ tienen igual ley, pues los tests incluyen partes reales e imaginarias de funciones características.

**Extremos.** Cuando $\gamma\downarrow0$, en $Y^\gamma$ el núcleo corto con origen $x_i$ satisface simultáneamente
$$
 |R(x_i,0;z,\gamma)+(x_i-z)^2/\gamma|
 \le C Z_\gamma \gamma^{1/6}(1+|z|)^{1/4}
$$
por (Global), con $Z_\gamma$ tenso. La losa larga tiene máximo superior tenso y valor tenso en $z=x_i$. El descuento excluye $|z-x_i|\ge\gamma^{1/3}$ con probabilidad tendiente a uno, comparando con $z=x_i$. En la ventana restante se usa la continuidad conjunta de $A$ en torno de la consulta de duración uno y el error de la losa corta que tiende a cero en probabilidad. Se obtiene $Y^\gamma\to Y^0$ en probabilidad. En $Y^{1-\gamma}$ se aplica el mismo razonamiento a la columna corta de $A$ y el perfil largo de $R$ alrededor de $y_i$. Se concluye la igualdad de las listas en los extremos. Este paso no emplea BSS ni una entrada estacionaria múltiple.

## 7. Propuesta aparte para la marginal estacionaria de N232

El §6 evita el horizonte múltiple de N333. La prueba de (Est) en N232 aún usa una sola marginal de BSS. Doy una vía directa para obtenerla, que no presupone la identificación de un límite de OSBD.

**Una capa browniana.** Sea $F$ una entrada bilateral con incrementos de movimiento browniano de varianza uno y deriva $\lambda>0$. Su altura en cero es integrable y puede depender de los incrementos. Sea $B$ un browniano bilateral estándar independiente de la entrada. Escribamos
$$
 QF(t)=B(t)+\sup_{u\le t}(F(u)-B(u)).
$$
El supremo es finito y alcanzado por la deriva en el pasado. Se verifica que los incrementos de $QF$ vuelven a ser brownianos de varianza uno y deriva $\lambda$, y $\mathbb E QF(t)=\mathbb E F(t)+1/\lambda$.

Para probarlo, quitemos primero la constante $F(0)$, que se suma después a la salida. Los movimientos $U=(F+B)/\sqrt2$ y $V=(F-B)/\sqrt2$ así anclados son independientes de deriva $\mu=\lambda/\sqrt2$ y varianza uno. Pongamos $M(t)=\sup_{u\le t}V(u)$, $D=M-V$ y $W=M+D$. Se tiene $QF=(U+W)/\sqrt2$ y $QF-F=\sqrt2 D$. Para cada tiempo $t$, $D(t)$ es el supremo sobre el pasado de incrementos leídos hacia atrás con deriva $-\mu$. Tiene densidad $2\mu e^{-2\mu x}$ para $x>0$ por la probabilidad de alcanzar $x$ de un browniano de deriva $-\mu$, obtenida deteniendo la exponencial de parámetro $2\mu$ entre $x$ y $-a$ y dejando $a\to\infty$. Esto da el incremento de la media. Además $D(t)$ es independiente de los incrementos futuros de $V$.

Desde $D(t)=x$ se evoluciona por reflexión en cero del browniano con deriva $-\mu$ iniciado en $x$. El regulador acumulado en duración $h$ es $l=M(t+h)-M(t)$ y el valor final es $y=D(t+h)$. Con $\phi_h$ la densidad normal centrada de varianza $h$, para deriva cero el núcleo conjunto en $(y,l)$ tiene una parte en $l=0$ de densidad
$$
 \phi_h(y-x)-\phi_h(y+x)
$$
respecto de $dy$ y en $l>0$ la densidad
$$
 \frac{2(x+y+l)}{h}\phi_h(x+y+l)
$$
respecto de $dy\,dl$. La primera es la reflexión al tocar cero. Para la segunda, para extremo libre $b$ del movimiento desde cero y mínimo menor que $-x-l$, la densidad reflejada es $\phi_h(b+2x+2l)$ en $b>-x-l$. Se deriva respecto de $l$ con signo negativo a $b$ fijo y luego se sustituye $b=y-x-l$. La deriva multiplica ambas partes por $e^{-\mu(y-x-l)-\mu^2 h/2}$ por cociente de densidades finales, pues dado el extremo los puentes son iguales. Multiplicado por $2\mu e^{-2\mu x}$, el núcleo resultante es simétrico en $x,y$ para cada marca $l$.

Por la propiedad de Markov y esa simetría, al invertir una partición finita se invierte la cadena estacionaria de $D$ con sus incrementos de regulador, preservando la ley con las duraciones en orden inverso. En cada paso el incremento de $W$ es $l+y-x$, transformado por esa inversión en $l+x-y$, el incremento de $V$ en el paso correspondiente. Luego los incrementos de $W$ en la partición son independientes y normales con las medias y varianzas de los de $V$. También son independientes de $U$. Esto prueba la afirmación de una capa, restableciendo la altura inicial.

**Paso al paisaje.** Sea $B_0$ un movimiento bilateral estándar independiente de $n$ filas de movimientos bilaterales del mismo tipo. Entrando con $B_0(u)+\lambda u$ y aplicando la cuenta de una capa desde la fila $n$ hasta la primera, el resultado es
$$
 F_n^\lambda(t)=\sup_{u\le t}
 \{B_0(u)+\lambda u+B[(u,n)\to(t,1)]\},\qquad
 \mathbb E F_n^\lambda(t)=\lambda t+n/\lambda .
$$
Los supremos sucesivos son alcanzados y el despliegue sobre los tiempos ordenados da la expresión anterior. Los incrementos de salida son brownianos de varianza uno con deriva $\lambda$.

Tomemos $t_y=1+2yn^{-1/3}$, $\lambda_0=\sqrt n$ y
$$
 X_n(y)=n^{1/6}\big(F_n^{\lambda_0}(t_y)-2\sqrt n-2y n^{1/6}\big).
$$
Para $y$ fijo o en cualquier lista fija, los incrementos en $y$ son brownianos sin deriva y de varianza dos por unidad. En el recorte $u=2xn^{-1/3}$ con $|x|\le D$, para $n$ grande el supremo centrado es el máximo de
$$
 n^{1/6}B_0(2xn^{-1/3})+
 n^{1/6}\{B[(2xn^{-1/3},n)\to(t_y,1)]-2\sqrt n-2(y-x)n^{1/6}\}.
$$
En compactos los dos sumandos independientes tienen límite conjunto $\beta(x),R(x,0;y,1)$ por escala y DOV 1.3.

Para retirar el recorte usemos las mismas filas y la misma entrada con $\lambda_\pm=\sqrt n\pm n^{1/6}>0$ para $n>1$. Si gana algún origen $|u|>2Dn^{-1/3}$, una de las dos salidas inclinadas supera a la original en al menos $2D$ en unidades de altura normalizadas. El competidor $u=0$ está disponible para $n$ grande y vale $C_n(y)=B[(0,n)\to(t_y,1)]$ para las tres derivas. Los excesos $n^{1/6}(F_n^{\lambda_\pm}(t_y)-C_n(y))$ son no negativos y de media uniformemente acotada para $y$ fijo. En efecto
$$
 n^{1/6}\{\lambda_\pm t_y+n/\lambda_\pm-2\sqrt n-2y n^{1/6}\}
 =\frac{\sqrt n}{\lambda_\pm}\ \pm 2y ,
$$
y $C_n(y)$ tiene media $2\sqrt{nt_y}+O_y(n^{-1/6})$ por DOV 2.5 y escala. El desarrollo de la raíz da el mismo centrado hasta $O_y(n^{-1/6})$. Por Markov el costo de retirar el recorte es $O_y(D^{-1})$, suficiente para cualquier lista finita.

En el límite, (Global) para la referencia y el crecimiento subcuadrático de $\beta$ permiten retirar los recortes casi seguramente. Resulta $X_n\Rightarrow R_1\beta$ en listas finitas. Los incrementos ya identificados y la continuidad implican $R_1\beta-(R_1\beta)(0)\stackrel{\rm ley}=\beta$. Por escala vale para todo tiempo positivo. Así se obtiene (Marginal-referencia) sin BSS y se puede continuar con la cuenta de medias de N232. Es una propuesta adicional a revisar separadamente del dictamen sobre N381.
