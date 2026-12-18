# El precio del borde a número de bajadas fijo

Revisión adversarial interna por el agente «corte_excursion», 15 de diciembre de 2026, Santiago. Los números de línea cuentan desde uno e incluyen los blancos. Las versiones se identifican al final.

**Dictamen.** La ley de la excursión, el máximo en contactos, la serie con la corrección $v/2$ y los demás cálculos de [N282](../alternativas/excursiones.md) son válidos con las hipótesis allí enunciadas. También son válidos los §§5–8 de [N281](compacto_frente.md), incluido el caso de media infinita en (Media sin infinitos). La corrección en el centro $v/2$ se debe a que ya se cobró la marca inicial de activación al empezar a contar la duración. La parte de segundo orden exige finitud de la pendiente extrema. No detecté una implicación circular con los resultados del interior.

El §4 verifica también el paso a cada tamaño y duración prescritos de [N284](../alternativas/excursion_fija.md). En §§5–8 propongo para revisión varios refuerzos, en particular una expresión del signo por la diferencia de dos contribuciones al borrar una marca y un piso de varianza de orden raíz de $k$ al conocer los dos bordes. Sigue abierta la comparación de las dos contribuciones.

## 1. Convenciones, premisas y tiempos elegidos

Se emplean los relojes ordinarios de tasa uno y la pared de [N255, líneas 43–57](../alternativas/pulso.md). Su fila es $N_t$, la última fila activa se escribe $P_t=N_t+R_t$, el premio de la semilla en la pared es $A_t$. El primer estado consiste sólo en la fila cero a altura cero. Se congelan las filas al llegar a la pared, cobrando una marca en cada llegada. Se conserva $H=-\infty$ sin acceso en los premios entre dos extremos. $H^+$ no interviene. La tasa alternativa de los saltos de pared se indica en §3. Todo lo que sigue se refiere al borde de velocidad uno, sin una uniformidad en la pendiente al acercarse desde el interior.

Uso de [N251, líneas 16–31, 35–56, 125–145 y 164–173](../alternativas/critica_colas.md) la identificación de $\beta=G(1-)=1+\mathbb E U_0^-$, $q=\beta-1$, $r_*=\mathbb E U_0$ en sentido extendido, el acoplamiento de los infinitos y las cotas de primer orden del premio de frente. Supuesto $r=r_*<\infty$, $v=v(r)=\beta+r$. Tomé como premisas de segundo orden (Recta-extrema) de [N259, líneas 13–19](../alternativas/escala_extrema.md) y (Fila-exacta) en ambas orientaciones de [N266, líneas 14–25 y 124–134](../alternativas/fila_exacta.md). No he repetido la prueba de cada una de sus dependencias. Para el tubo uso [N279](../alternativas/compacto_frente.md). Comprobé en particular que sus resultados con una selección de extremos pueden preceder a los argumentos de excursión de N281.

### Terminal fijo, tiempos de primer acceso y subintervalos

En N279, líneas 35–62, la imagen de una lista inicial de radio $C\sqrt{2t}$ por el mapa de alcances a tiempo $t$ tiene cardinal medio a lo sumo $1+C'C$. Se suma la probabilidad de no reunión de las parejas contiguas. Ésta vale $p_0(t)\sim(\pi t)^{-1/2}$ por reflexión de dos puntas rápidas. Para el máximo de pérdidas en la segunda losa la potencia $p$ del máximo es a lo sumo la suma de las potencias sobre los valores distintos de la imagen, que ya se conoce en la primera. En la primera se pagan dos ventanas a escala $t$. El factor de contracción $2^{1/p-1/2}$ es menor que uno para $p>2$. La parte positiva usa la recta de extremo libre en el sentido inverso, no sólo el máximo hacia la propia punta.

El segundo recinto de N279, líneas 66–88, encierra todas las trayectorias entre dos cortes de una misma punta rápida, directa o inversa, iniciada en el tubo original. Las posiciones de esa punta están dentro del primer recinto, de radio efectivo $3m\sqrt T/2+2$. Las guías exteriores quedan a distancia al menos $2m\sqrt T-1$ del centro. La suma por intervalos diádicos tiene en escala $2^{-j}T$ costo relativo $C_p(m+1)^{1/p}2^{-j(1/2-3/(2p))}$ por el número de ventanas y de intervalos. Los recortes admiten la cota de palabras de [N017, líneas 5–22](../prueba/01_modelo.md) prolongando por permanencia a la celda completa. El argumento para la parte negativa usa óptimos entre posiciones sucesivas de la trayectoria rápida, que se pueden concatenar. La parte positiva divide el propio óptimo. Esto verifica el uso simultáneo de N281, línea 48.

En particular en N281, líneas 96–105, el primer acceso directo a $k$ usa la marca en $T_k$ y la pieza desde $T_h$ excluye la de $T_h$. Con $l=k-h$ el exceso es exactamente $H-\beta l-v(T_k-T_h-l)$. Si $T_n>2n$, el premio máximo de las piezas se domina por el que conecta el origen con $(n,T_n)$, prolongando a lo largo de la punta. Una vez estratificado en $j<T_n\le j+1$ con $j\ge2n$, se paga a orden $2p$ el máximo hacia $n$ en el intervalo determinista completo, de norma $O_p(1+j)$. Cauchy–Schwarz con $\mathbb P(T_n>j)\le e^{-c j}$ cubre los errores, incluidos los centros. La conclusión gaussiana en el índice $n$ usa las esperas independientes de la punta. No se puede emplear su ley a un índice seleccionado arbitrariamente. En la lectura hacia atrás la marca de llegada en edad inversa cae en el extremo temporal abierto y se requiere el límite desde duraciones mayores.

### Infinitos y selección de contactos

En N281, líneas 109–166, $B_i$ es el origen mínimo de la fila $i$ y $I_i$ indica $B_i>B_{i-1}$. El conjunto de filas con un mismo mínimo es un intervalo. La suma sobre cualquier prefijo de la ventana, omitiendo los infinitos, telescopa en cada uno de esos intervalos. El costo de centrar las coordenadas omitidas es $|r|\sum I_i$. Verifiqué el control exponencial del conteo. En la filtración conjunta, para cada brecha de una sublista la probabilidad de supervivencia al final, evaluada a la distancia actual, es una martingala acotada. Antes del primer cierre de una brecha seleccionada las parejas tienen interiores disjuntos aun si hay brechas no seleccionadas ya cerradas. Una marca que afecta dos parejas sólo mueve el extremo derecho de una y el izquierdo de la otra, de modo que los dos incrementos de las probabilidades tienen signos contrarios. Ninguna marca tiene un producto no nulo de tres incrementos. El producto de todas las martingalas queda anulado al primer cierre y es supermartingala por la regla del producto. La expansión en sublistas da la cota exponencial de la línea 131.

Con $n$ de orden $\sqrt t$ el máximo de los errores en los dos extremos de todos esos intervalos es $o_{L^p}(\sqrt t)$ por N279. Hölder con el conteo anterior da (Bloques sin infinitos). La traslación y el uso de $n=\lfloor\sqrt t\rfloor$ dan la convergencia de la media del gradiente recortado a $r$. La parte negativa está dominada por $U_0^-$. En el caso finito hay convergencia de medias de las partes positivas y junto con la convergencia casi segura esto da la convergencia en primera norma. En el caso infinito basta Fatou en la parte positiva y dominación en la negativa.

Con $J=B_1-B_0$ se tiene $\mathbb E\widetilde X_1=\mathbb E[(F_1-F_0)I_1]$ porque $\mathbb EF_1=\mathbb EF_0$. La ley de $J$ en los enteros positivos es la diferencia de los dos núcleos libres iniciados en $1,-1$, por reflexión. Así, al sumar desde $j\ge1$, queda $\mathbb P(S_t=j-1)+\mathbb P(S_t=j)$ para la caminata libre iniciada en cero. El equivalente local normal en cada $j/\sqrt t\to x\ge0$ se obtiene por Fourier con función característica $\exp[-2t(1-\cos u)]$ y dominación por una gaussiana después de cambiar de escala. El cociente con $p_0(t)$ tiende a $e^{-x^2/4}$. Para los momentos, sobre los enteros positivos, la suma con peso $j^{p-1}$ está dominada por una constante por $\mathbb E(1+|S_t|)^{p-1}$ para $p\ge1$. Esto da todos los momentos condicionales normalizados. El máximo de errores sobre $n$ destinos y la suma de los $I_i$ permiten estimar $e_1-e_0$ en esa ley rara. Se recupera $F_1-F_0=r(J-1)+e_1-e_0$ con el signo indicado.


## 2. Contactos y serie en su orden natural

**N282, líneas 5–19.** A distancia positiva $w$ los dos tipos de cambio de ancho tienen tasa uno cada uno y las $w$ filas interiores tienen tasa uno. Se puede generar primero el ancho por los dos relojes de tasa uno y, dados los cambios, añadir las marcas en las filas $N_t+1,\ldots,P_t$. Los relojes que estuvieron a cargo de activar una fila dejan una continuación independiente en ella. Mientras $R=0$, las dos tasas son las de una marca de pared neutra y una activación. Las esperas $L$ hasta la siguiente activación tienen media uno y, dado $L$, el número $J$ de neutras es Poisson de parámetro $L$. La salida a uno deja la pared con su misma altura y la fila vecina más alta en una unidad. En un retorno no hay ninguna fila viable por delante y basta reanclar en la pared.

Desde una salida hasta el retorno escribimos $F,D,K$ para la ganancia de la pared, la duración y el número de bajadas. Dado $K=k$, el esqueleto de la excursión completa es un camino de $2k$ signos, estrictamente positivo en su interior, con primera subida ya ocurrida a tiempo cero. Son equiprobables los $C_{k-1}$ caminos de esta clase entre las palabras de $2k-1$ signos posteriores. Los intervalos entre signos son independientes exponenciales de tasa dos, luego
$$
 p_k=\frac{1}{k\,2^{2k-1}}\binom{2k-2}{k-1},\qquad
 \mathbb E[D\mid K=k]=k-\tfrac12,\qquad
 \operatorname{Var}(D\mid K=k)=(2k-1)/4 .
$$
La primera y la última marca están forzadas. Añadir una espera exponencial más alteraría la media condicional. Los conteos entre decisiones se dominan por geométricas de media $k/2$ y por tanto $\|F\mid K=k\|_p\le C_p k^2$ a todo orden fijo. Esta cota sólo se necesita para $k$ fijo y para errores de probabilidad exponencialmente pequeña.

**N282, líneas 22–46.** La entrada es (Contacto exacto) de [N272, líneas 162–183](fila_exacta.md). En la orientación inversa el evento de contacto a duración $t$ es la supervivencia de dos puntas vecinas hasta $t$. Para el signo positivo se mayoran las alturas por la recta y se usa el segundo momento del número de brechas con la cota simultánea de N259, como en [N263, líneas 101–127](escala_extrema.md). Para el signo negativo se usa el defecto $D_t$ de N266, líneas 82–86. El contacto a duración $2t$ implica el de la primera losa de la exploración hacia atrás. Antes de exigir supervivencia en la segunda losa, su defecto en el sitio elegido por la primera tiene la ley del defecto ordinario a duración $t$. Minkowski produce el factor $2^{-1/2}(p_0(t)/p_0(2t))^{1/p}\to2^{-1/2+1/(2p)}<1$ para $p>1$. Con el error de N266 tendente a cero, la iteración desde cualquier banda inicial real de extremos $t_0,2t_0$ da la conclusión. El caso $p=1$ se obtiene desde un orden mayor.

En el proceso de la pared en tiempo directo, para $X_t=A_t+rN_t-vt$ y $p>1$ esto da
$$
 U_p(T)=\int_0^T\mathbb E[|X_s|^p\mathbf1_{\{R_s=0\}}]\,ds=o(T^{(p+1)/2}).
$$
La primera llegada durante un contacto al umbral $|X|\ge b$ es tiempo de parada. Los saltos en un horizonte acotado son localmente finitos y sobre cada intervalo de permanencia en cero se puede comprobar el cruce hasta cualquier instante dado, incluyendo los saltos neutros. Si sólo se alcanza $b$ en el límite al salir, ese cruce se omite. El evento de máximo estrictamente mayor que $b$ queda cubierto. En el tiempo de parada hay contacto real y la prolongación se reinicia. El cálculo de N282, líneas 41–46, da
$$
 \mathbb P(M(T)>b)\le \min\{1,\,C_p b^{-p} U_p(3T)/\sqrt T\}.
$$
La integración a un orden estrictamente menor da $o(\sqrt T)$ en cada norma reclamada. No se selecciona un contacto por la longitud de la espera posterior.

**N282, líneas 48–99.** El exceso de cada espera es $B=(1+r)J-vL$, de media $-q$. El de una excursión es $Y=F+rK-vD$. Para $a_k=\mathbb E[F\mid K=k]$ se obtiene
$$
       \mathbb E[Y\mid K=k]=a_k-\beta k+v/2.
$$
El tiempo $S_m$ anterior a la primera excursión con $K>m$ usa el futuro y no es un tiempo de parada para los relojes naturales. A $a>0$ pequeño,
$$
 \mathbb E e^{a S_m/m}
   =\frac{\delta_m}{1-a/m-\sum_{k\le m}p_k(1-a/(2m))^{1-2k}},
       \qquad \delta_m=\sum_{k>m}p_k .
$$
Por $k\le m$ la contribución de la exponencial sobre uno cuesta a lo sumo $Ca\,m^{-1}\sum_{k\le m}kp_k\le C'a/\sqrt m$. Como $\delta_m\asymp m^{-1/2}$, el denominador queda al menos $\delta_m/2$. Para pagar $|X_{S_m-}|$ se toma en $jm\le S_m<(j+1)m$ el máximo en contactos hasta $(j+1)m$. La norma de cada pieza dividida por $\sqrt m$ es $o(1)$ a $j$ fijo y se domina por $C_p\sqrt{1+j}e^{-aj/(2p)}$ usando Hölder. En particular $\mathbb E X_{S_m-}=o(\sqrt m)$.

Cada espera se paga si todos los índices anteriores son a lo sumo $m$. Cada excursión exige lo mismo y que su índice actual también sea a lo sumo $m$. Las sumas son absolutamente integrables a $m$ fijo. Así $\delta_m\mathbb E X_{S_m-}=-q+\mathbb E[Y\mathbf1_{\{K\le m\}}]\to0$. Queda
$$
 \lim_{m\to\infty}\sum_{k=1}^m p_k(a_k-\beta k)
      =q-v/2=\tfrac12(\beta-2-r).
$$
Esto verifica (Serie-pendiente) en su orden natural y el criterio suficiente de la línea 97. La desigualdad $\beta>2$ que allí se usa también resulta del evento de dos avances seguidos y dos envíos de [N261, líneas 94–106](pulso_dos.md).

**N282, líneas 101–126.** Al contar las excursiones largas basta sumar en el índice de salida mediante Markov fuerte y después aplicar compensación al contador de salidas, de intensidad $\mathbf1_{\{R_{s-}=0\}}$. La duración posterior no se trata como un suceso previsible. Puede haber a lo sumo tres salidas en $[0,m]$ con $m/2\le D\le4m$. Las dos alturas de contacto de cada una se controlan por el máximo hasta $5m$. La probabilidad de $D\notin[m/2,4m]$ a $K=k\in[m,2m]$ es exponencialmente pequeña por la ley gamma, por lo que la cota de momento cruda basta en ese resto. Sale (Bloque-excursiones). Para la cola de $Y$ en $b$ se suman los bloques hasta $b^2$ usando segundo momento y en los superiores se combinan esa cota y la masa $O(m^{-1/2})$ del bloque. Se deduce $b\mathbb P(|Y|>b)\to0$. En la regresión se paga la covarianza de $Y,D$ por el producto de las raíces de la suma de segundos momentos de $Y$ y de la suma de varianzas de $D$ bajo los pesos $p_k$. Lo primero es $o(m^{1/4})$ y lo segundo de orden $m^{1/4}$.

**N282, líneas 129–145.** Para $k=1$ hay dos marcas forzadas y un número de media $1/2$ en la única fila móvil. Para $k=2$ el tramo en ancho dos comienza, salvo traslación de alturas, en $(X,Z')=(0,1)$. En la primera fila cada marca interior es vertical de premio uno porque la pared congelada ya era más baja. En la segunda se hace $Z'\gets1+\max(X,Z')$. La bajada pone la pared en $X+1$. La última etapa, aun sin marcas interiores, agrega uno al mayor de $X+1$ y $Z'$, más sus cobros interiores. De aquí $a_2=9/2+\mathbb E[(Z'-X-1)^+]$. Para la diferencia final los valores $j\le0$ sólo reciben de $j+1$, los $j\ge2$ reciben de los dos vecinos. La razón geométrica a la derecha es la raíz sumable de $\theta^2-4\theta+1=0$ y la de la cola izquierda es $1/4$. La normalización y la suma ponderada de la derecha dan exactamente la línea 143.


## 3. Excursiones abiertas, colas y tasa de pared

**N281, líneas 168–192.** En el ambiente ordinario de duración $T$ se fija el destino $\lfloor T\rfloor$ y se considera $b_s=B_{s,T}(\lfloor T\rfloor)$. Al aumentar $s$ se saltan hacia delante las marcas que cambian la primera fila accesible. La trayectoria así construida tiene saltos de Poisson de tasa uno. La exploración hacia atrás de cada fila sólo determina la espera hasta su primera marca en ese sentido. El tramo estrictamente anterior a esa marca en tiempo físico tiene la ley ordinaria independiente dado lo ya revelado. Las partes de fila que quedan por encima de la pared tienen así la ley requerida, también conjuntamente al condicionar en todos los saltos. Trasladar las filas por $-b_0$ no cambia la ley condicional de las porciones libres. Sobre la pared se cuenta la marca de llegada y no hay otra en esa fila hasta el siguiente salto de la pared.

Para $s<t$, $B_{s,t}(b_t)=b_s$. Una trayectoria que llegase a $b_t$ tras haber estado estrictamente por debajo de $b_u$ a alguna hora $u\in[s,t]$ podría prolongarse hasta el destino de $T$, contradiciendo la minimalidad de $b_u$. La identificación de todos los prefijos es conjunta. Aplicar las cotas sobre subintervalos de la misma punta rápida del §1 da (Pared en el tiempo). En $[0,t]$ hay a lo sumo una salida con excursión posterior de duración mayor que $t$. Desde esa salida se compensa como en §2 y la ganancia centrada se acota por el doble del máximo absoluto hasta $2t$. El producto de la esperanza del conteo de salidas $\int_0^t p_0(s)\,ds$ por la supervivencia $p_0(t)$ tiende a $2/\pi$. Para $t<D\le2t$ se usa la diferencia $p_0(t)-p_0(2t)$ y hasta $3t$. Éste es el control que permite observar la excursión en su propio retorno.

**N281, líneas 194–236.** Si $C$ cuenta los saltos de la caminata libre hasta $t$ y $D_t'$ es su distancia con inicio en uno, la supervivencia implica $2\mathcal N_t=C+1-D_t'$. La caminata absorbida tiene media uno a tiempo determinista. La supervivencia en $j$ pasos vale $g(j)=2^{-j}\binom j{\lfloor j/2\rfloor}$. La diferencia $g(j+1)-g(j)$ es cero desde un impar y de orden $O((1+j)^{-3/2})$ desde un par. Aplicando la identidad de Poisson a $C$ se obtiene $\mathbb E[(C-2t)\mathbf1_{\{D>t\}}]=O(t^{-1/2})$. Por consiguiente
$$
 \mathbb E[(\mathcal N_t-t)\mathbf1_{\{D>t\}}]\to-\tfrac12,\qquad
 \mathbb E[(\mathcal A_t-\beta t)\mathbf1_{\{D>t\}}]\to r/2 .
$$
En el segundo límite se aplicó el primer momento de (Excursión larga) multiplicado por la probabilidad de supervivencia.

Con $d(t)=q-\mathbb E(U_0^t)^-$ y $h$ de N263, línea 138, al compensar la última salida aún abierta se obtienen $1=p_0+p_0*p_0$ y $\mathbb E(U_0^t)^-=(p_0*h)(t)$. El segundo miembro es la media de la deuda que observa la pared, pues es cero en los contactos y la compensación de las marcas de pared en N255 junto con N251, línea 53, da esa media. Basta igualdad casi en todo tiempo para las integrales. De aquí
$$
 b(t)=q+\int_0^t(qp_0(s)-h(s))\,ds=d(t)+(p_0*d)(t).
$$
El exceso de la excursión parada en $D\wedge t$ tiene media $q-b(t)$ por compensación, incluyendo la marca de retorno. La estimación $b(t)\le C\int_0^td(s)\,ds/\sqrt t$ para $t\ge1$ usa que $d$ es no creciente y no negativa, separando las dos mitades de la convolución. Por N266, $\int_0^td(s)\,ds=o(\sqrt t)$. Restar la media en las aún abiertas da $q-r/2$ en (Retorno truncado). Coincide con el corte por $K$ porque el término de la serie de §2 se corrige ahora con $\beta/2$ en vez de $v/2$.

A tasa $\alpha=1+\delta>1$, esperar una unidad en promedio a que se abra una excursión da $\alpha$ de premio medio y el tiempo de retorno tiene media $1/\delta$. La velocidad de renovación de N272, líneas 185–196, resulta $(\alpha+\mathbb E_\alpha F)/(1+1/\delta)$. Sustituyendo la secante límite $-r$ da $\lim_{\alpha\downarrow1}\mathbb E_\alpha(F-\beta D)=q-r$. No se igualan los dos procedimientos de límite.


**N281, líneas 238–267.** Escribiendo $V=D-K$, resulta $F-\beta D=Y+rV$ con $Y$ del §2. La cola de $Y$ es despreciable a orden inverso, ya sea por el corte en duración de N281 o por el corte en $K$ de N282. La ley condicional de $V/\sqrt{k/2}$ converge a una normal estándar por las $2k-1$ esperas exponenciales y tiene momentos uniformes de todos los órdenes. Para $k$ entre $a x^2$ y $b x^2$, a $0<a<b<\infty$ fijos, la suma de las colas de $\pm V$ en $x$, por $x$, es una suma de Riemann de
$$
 \frac{y^{-3/2}}{2\sqrt\pi}\left(1-\Phi(\sqrt{2/y})\right).
$$
El tramo de $k$ menores se acota por $C_p a^{(p-1)/2}$ usando orden $p>1$, el de $k$ mayores por $C/\sqrt b$. La integral total vale $1/(2\pi)$ mediante $z=\sqrt{2/y}$. La exclusión del error $|Y|>\epsilon x$ comprueba las dos constantes de (Colas a retorno), también cuando $r=0$. Si $r\ne0$ ambas partes del exceso $F-\beta D$ tienen media infinita.

**N281, líneas 269–301.** Al variar la tasa real a $1+x$ se deja fija la tasa $\delta$ del intento de aceptación en contacto. El primer tiempo aceptado tiene media $(1+1/x)/\delta$ y el cambio de ley de la pared a tiempo fijo usa $(1+x)^{N_t}e^{-xt}$. La densidad de aceptación añade el factor $\delta e^{-\delta\ell_t}\mathbf1_{\{R_t=0\}}$. Juntos dan exactamente el prefactor $\delta^2 x/(1+x)$ de N281, línea 281.

Tomemos $p>2$, $s=p/(p-1)$ y $\lambda=|1+x|^s$. En el factor de Hölder de orden $s$ se omiten los saltos neutros al mirar sólo la trayectoria de la distancia. Comparar las trayectorias de cero a cero de tasas $1,\lambda$ con las de tasas $\sqrt\lambda,\sqrt\lambda$ no aporta producto neto de tasas porque hay tantas subidas como bajadas. Las esperas aportan el factor $\exp[-(\sqrt\lambda-1)^2t+(\lambda-\sqrt\lambda)\ell_t]$. Como $\lambda-\sqrt\lambda=(s/2)\operatorname{Re}x+O_s(|x|^2)$, en $|x-\delta|\le a\delta$ a $a$ pequeño se absorbe el tiempo de contacto por $-s\delta\ell_t$. El exponente restante por unidad de tiempo es
$$
   2(|1+x|^{s/2}-1)-s\operatorname{Re}x
   =-\tfrac14s(2-s)(\operatorname{Re}x)^2
          +\tfrac s2(\operatorname{Im}x)^2+O_s(\delta^3)\le-c_s\delta^2 .
$$
El otro factor de Hölder usa (Contacto exacto). El producto de las dos probabilidades de contacto a sus respectivas potencias absorbe $\sqrt t$ y deja la integral $o(\delta^{-2})$ uniforme en el disco, separando un tramo inicial y la parte de $t$ grande. La holomorfía a tiempo fijo se obtiene por los momentos del premio y los exponenciales del contador de Poisson, y la cota integrable autoriza la holomorfía de la integral. Se llega a $o(\delta)$ para el resto de la velocidad respecto a la tangente. Las desigualdades de Cauchy en el disco de radio $a\delta/2$ dan (Derivadas) para cada orden fijo.


## 4. Excursión a tamaño y duración prescritos

**Dictamen complementario.** Recibí N284 durante la preparación de este informe, después de obtener de forma independiente el corte central y la inversión de la excursión a $K=k$. Verifiqué (Porción-libre), (Excursión-fija), incluidas sus leyes condicionadas a $D=d$, y (Respuesta-excursión). El control uniforme para $|d-k|\le C\sqrt k$ usa la versión por el simplex que especifica la línea 7. A continuación doy el detalle y otra forma de controlar el prefijo con el tubo de N279.

### 4.1. Qué se revela al condicionar

Dada la palabra de subidas y bajadas, el instante inicial es cero con la marca que activa la fila uno ya puesta. Entre los signos $i$ e $i+1$ hay una espera $E_i$ exponencial de tasa dos. Son independientes de los signos. Las filas activas estrictamente sobre la pared en ese tramo llevan procesos de Poisson independientes, dados los signos y las esperas. En cada fila $j=1,\ldots,k$ se puede agrupar este proceso entre la activación $u_j$ y la congelación $b_j$, ambas con una marca fija. Es esencial retirar del Poisson interior las dos marcas de frontera. Aunque la activación dependió de la búsqueda en la propia fila, la continuación de ese reloj usa incrementos frescos.

En N284, líneas 31–40, la inversión $(j,t)\mapsto(k+1-j,D-t)$ sobre las marcas intercambia las dos sucesiones, invierte los intervalos y cambia cada subida por una bajada. Conserva la positividad estricta del esqueleto y la ley uniforme sobre sus palabras. Conserva también la ley de las esperas condicionadas a su suma, por permutación del simplex. Una lista de cobros que empieza en uno y termina en $k$ visita toda fila intermedia y entre dos cobros consecutivos se queda o aumenta una fila. Es realizable pues el paso a $j$ se hace a lo sumo en $b_j$. Se puede permanecer en $j-1$ hasta ese instante aun cuando la fila se haya congelado. Si la lista omite marcas de permanencia se las puede añadir. La inversión preserva la longitud de toda lista admisible y por ende el óptimo. No se afirma que cada trayectoria temporal invertida sea ya una trayectoria ordinaria con la misma convención de los extremos.

### 4.2. La cota sobre una porción libre

Para N284, líneas 43–73, tomemos el ambiente de §3 hasta $3T$, con $b_s=B_{s,3T}(\lfloor3T\rfloor)$. En cualquier salida $u\le T$ la marca inicial de la excursión está en $b_u+1$. Para incluirla se toma el inicio en $u-$ y en la fila $b_u$. Es un límite desde tiempos anteriores sin otras marcas en las filas pertinentes de la pieza inicial. El criterio de accesibilidad desde ese inicio hasta el instante $u+s$, antes del retorno o en él, coincide en la región entre la pared y la punta con el del ambiente ordinario. En efecto si una trayectoria a $j\ge b_{u+s}$ bajase de la pared a tiempo $w$, su posición sería menor que
$$
          B_{w,u+s}(b_{u+s})=b_w
                    \ \le\ B_{w,u+s}(j),
$$
lo cual es imposible. En la pared se respetan las marcas de entrada y las ausencias entre entradas. La última fila accesible desde la salida hasta ese instante se obtiene siguiendo la punta ordinaria. Una bajada del ancho cae en una fila ya activada y no le da otro avance. Esto incluye el retorno desde ancho uno. En particular los premios de la pared y de la última fila son premios extremos en sentido inverso y directo, respectivamente.

El argumento de los radios $m,4m,16m$ de N284 funciona incluso en los instantes de salto. Para fijar los márgenes, en unidades $L=\sqrt{3T}$ la curva determinada por el destino está a distancia a lo sumo $3m/2+2/L$ del eje. Las guías siguientes quedan a cada lado a distancia al menos $2m-1/L$, y una punta rápida iniciada en la curva queda entre ellas, a distancia a lo sumo $6m+2/L$. Los extremos intermedios están entre la pared y esa punta. Las guías del radio $16m$ quedan a distancia al menos $8m-1/L$ y encierran los óptimos con radio $32m$. Se toman $m\ge8$ y $T$ grande. El redondeo adicional de una fila en un corte por izquierda se absorbe con ese margen. A $m$ fijo el costo de N279, líneas 74–88, sólo cambia por el múltiplo del radio y por usar $3T$ en lugar de $T$. Se aplica a todos los subintervalos del recorrido de la pared y a las conexiones rápidas desde la salida, y da el techo para cualquier otro destino. Con el máximo de las guías simultáneas no se toma una ley condicionada a una salida adaptativa. La suma en el primer radio admisible se hace por Hölder con cola exponencial antes de integrar las salidas.

Al contar las salidas se usa la ley marginal del proceso físico de pared, donde sí son tiempos de parada. La información empleada para el acoplamiento en la recta no se agrega a la filtración de esas paradas. Como las excursiones con $D\ge T/8$ iniciadas en $[0,T]$ son a lo sumo nueve y sólo se les observa hasta edad $2T$, la esperanza de la suma cuesta $o(T^{p/2})$. Por Markov fuerte en cada salida equivale a $\int_0^Tp_0(u)\,du$ veces la media de la línea 55, dando exactamente (Porción-libre).

Hay una comprobación adicional si se usa el §4 entero de N279, en vez de sólo las conexiones rápidas. Para $0<\gamma<1$ se puede reemplazar la expresión en N284, líneas 47–51, por el módulo de la puntuación en **todas** las filas activas y tomar el supremo en $\gamma T\le s\le2T\wedge D$, con valor cero en vacío. A radio determinista se usa (Tubo-frente) con fracción $\gamma/3$ para ambos signos. El argumento de N279, línea 112, con la banda ampliada de las tres parejas de guías da, a radio elegido $m$, una cota en unidades $L$ por el costo simultáneo de las conexiones rápidas más $C_\gamma(1+m)$. En efecto basta seguir la punta hasta un tramo final de longitud $C(1+m)L$ que alcance a corregir la diferencia de filas, y pagar el último tramo por $H\ge0$. Si esa longitud supera la disponible se paga así todo el tramo. Se obtienen momentos de todo orden de esa cota por la cola de $m$. Retirar el radio determinista primero en probabilidad y luego en norma por integrabilidad uniforme da la misma estimación para esta versión. Se usa la igualdad de premios en el ambiente ordinario demostrada arriba.


### 4.3. El corte y las dos densidades

En N284, líneas 78–99, el signo uno es la salida, de modo que se consultan $k-1$ signos aleatorios y $k$ esperas completas. No se consulta el signo $k+1$. El corte temporal es
$$
                  s=\sum_{i=1}^{k-1} E_i+ E_k/2.
$$
En la ley sin condición sobre $K$ esto requiere que las primeras $k$ decisiones no hayan cerrado la excursión. Es el evento $2K>k$. Al condicionar en $K=k$, dado ese prefijo y su ancho $w$, se exige para la caminata libre un primer cero tras otros $k$ signos. Por reflexión hasta el instante anterior al último paso,
$$
 \frac12\{\mathbb P(S_{k-1}=1-w)-\mathbb P(S_{k-1}=1+w)\}
                  =\frac wk\,\mathbb P(S_k=-w)\le C/k .
$$
La diferencia de binomiales da la igualdad incluyendo las paridades. El máximo se acota por la masa central $O(k^{-1/2})$ por el producto de cocientes consecutivos hasta $w$, de orden a lo sumo $C\exp(-c w^2/k)$. Dividir por $p_k$ cuesta así a lo sumo $C\sqrt k$ sobre la ley libre restringida. El ancho antes de la espera $E_k$ ya está fijado y esa espera es independiente del signo posterior, aun en caso de que éste sea el de retorno. Los procesos interiores hasta $s$ conservan sus leyes dado el prefijo.

Sea $S=\sum_{i=1}^k E_i$. En $k/8\le S\le2k$ se tiene $D\ge k/8$ y $s\le2k$, justificando el uso de (Porción-libre) con $T=k$. La parte complementaria bajo $K=k$ es exponencialmente pequeña por la gamma de $S$ y las normas crudas de los conteos crecen a lo sumo polinómicamente. Por tanto el máximo en el corte es $o_{L^p}(\sqrt k)$. En la comprobación adicional del §4.2, como $s\ge S/2$, basta tomar $\gamma=1/16$.

Al condicionar además en $D=d$, las $k-1$ esperas restantes son independientes de la información inicial antes de fijar la suma. Para $g_j(x)=2^j e^{-2x}x^{j-1}/(j-1)!$ en $x>0$ y cero en $x<0$, la proyección del simplex tiene densidad
$$
                     \frac{g_{k-1}(d-S)}{g_{2k-1}(d)}
$$
respecto de las primeras $k$ esperas sin condicionar a su suma. El numerador es a lo sumo $C/\sqrt k$ por Stirling en su modo. Para el denominador el modo es $k-1$ y la razón en $d$ respecto a éste tiene logaritmo
$$
        (2k-2)\left[\log\left(1+\frac{d-k+1}{k-1}\right)
                         -\frac{d-k+1}{k-1}\right] ,
$$
uniformemente acotado por debajo para $|d-k|\le C_0\sqrt k$. Se obtiene un piso $c(C_0)/\sqrt k$. La densidad adicional está uniformemente acotada para $k$ grande. Esta afirmación sobre la proyección no sería válida en la ley conjunta de todas las esperas. Se usa por separado para cada mitad con su propia inversión. La mitad compartida de la espera central no produce ningún costo de independencia.

### 4.4. Empalme y respuesta

En N284, líneas 101–109, si al corte hubo $h$ descensos, la punta reflejada lleva $k-h\ge1$ avances. Desde la pared $h$ un óptimo de la primera porción se puede continuar por la lista invertida de cualquier óptimo a esa punta reflejada, porque su primer cobro al volver a las coordenadas físicas es en $h+1$. La primera lista puede ser vacía si $h=0$. Las dos posiciones suman $k$ antes de traducir la segunda a coordenadas físicas. Para el techo, una lista óptima atraviesa el corte con última fila anterior $x$ y primera posterior $y=x$ o $y=x+1$. El corte no es una decisión y, dadas las esperas, tampoco contiene marcas interiores casi seguramente. Las posiciones de lectura en las dos mitades suman $k$ o $k+1$. El costo extra es a lo sumo $|r|$. Esto prueba (Excursión-fija), y la ley gamma de $D$ da (Excursión-normal), sus momentos y la regresión a $k$ fijo. En particular la regresión de §2 se fortalece de un bloque a cada tamaño.

En N284, líneas 114–141, con el esqueleto y sus tiempos fijos la densidad relativa del proceso interior de volumen $V$ y conteo $N$ es $a^N e^{(1-a)V}$. A $k$ fijo, $V\le kD$ y $F\le N+2k$ justifican la diferenciación en una vecindad de uno. La identidad de Poisson o la integración en las listas da el costo de borrado. Reescalar las esperas por $a$ conserva sus proporciones e induce la densidad $a^{1-2k}e^{2D(1-1/a)}$. Su derivada en uno es $2D-(2k-1)$, dando $2\operatorname{Cov}_k(F,D)$. Para $a=1+s/\sqrt k$ complejo, en cada disco fijo de $s$ y $k$ grande, la media del módulo al cuadrado de la segunda densidad es
$$
 \left[|a|^2(2\operatorname{Re}(1/a)-1)\right]^{-(2k-1)}
                          =(1-|a-1|^2)^{-(2k-1)}.
$$
Es acotada localmente de manera uniforme. El error de la recta a orden dos sigue siendo $o(\sqrt k)$ tras integrar contra esa densidad, cuya integral es uno y cuya media ponderada de $D$ vale $a(k-1/2)$. Las cotas en discos algo mayores permiten derivar cada orden fijo por Cauchy. Queda verificado el límite local.


## 5. Una cota sin hipótesis de precio y la derivada en la duración

### 5.1. Primer orden a tamaño prescrito

La concentración lineal de $F$ a $K=k$ no requiere finitud de $r_*$. Para cada $\epsilon>0$ se tiene
$$
       \mathbb P_k(|F-\beta k|>\epsilon k)\le C_\epsilon e^{-c_\epsilon k}.
 \tag{Lineal-excursión}
$$
En efecto, realizar la primera espera de la pared en cero. La condición $L\le1$, $J=0$ tiene probabilidad $\int_0^1e^{-2s}\,ds>0$ e independencia de la excursión. En ese evento $A_{L+D}=F$. A $K=k$ la probabilidad de $|D-k|>\gamma k$ es exponencialmente pequeña a $\gamma>0$ fijo por la ley gamma. Si $|D-k|\le\gamma k$, la monotonía de $A$ acota el premio por sus dos valores a tiempos deterministas $(1-\gamma)k$ y $(1+\gamma)k+1$. Cada uno tiene la ley inversa del frente a ese horizonte por §3. Tomar $\gamma<\min(1/2,\epsilon/(4\beta))$ y usar (Frente) de N251 en ambos tiempos. Se divide la unión de los fallos ordinarios por $p_k\int_0^1e^{-2s}\,ds$, de orden $k^{-3/2}$. El costo restante es exponencial. La dominación de §2 permite concluir $F/k\to\beta$ a todo orden finito en estas leyes y en particular $a_k/k\to\beta$.

También se tiene (Lineal-excursión) en $\mathbb P_{k,d}$ para $|d-k|\le C\sqrt k$, con constantes que pueden depender de $C$. A proporciones fijas de las esperas, multiplicar su suma por una constante deja fijas las marcas de ambas fronteras en el tiempo relativo, y aumenta con la suma la intensidad de las interiores en esa variable, admitiendo un acoplamiento por inclusión. Así la cola superior del premio es no decreciente en $d$ y la inferior no creciente. En la mezcla gamma bajo $K=k$ las probabilidades de $D\ge d$ y de $D\le d$ tienen piso uniforme en el intervalo por el límite normal. La cota de cada cola se obtiene de la no condicionada en $d$ dividiendo por ese piso. La cota cruda de momentos aquí se sigue de $F\le 2k+\operatorname{Pois}(kd)$ en dominación.

### 5.2. Respuesta en la duración bajo el simplex

Sea $f_k(d)=\mathbb E_{k,d}F$ y $L_{\rm int}=\sum_z(F-F^{\setminus z})$ con la suma sobre marcas interiores de N284. Se tiene para cada $k\ge1$ y $d>0$
$$
                        d f_k'(d)=\mathbb E_{k,d} L_{\rm int}.
 \tag{Respuesta-duración}
$$
Para verlo se pasan las esperas al simplex unitario, cuya ley no depende de $d$. A signos y proporciones fijos, la intensidad de las marcas interiores es $d$ en un dominio de volumen a lo sumo $k$. Se deriva la densidad de Poisson, lo que es legítimo en compactos de $d>0$ a $k$ fijo, y se aplica la fórmula de inserción a cada marca. El premio es no decreciente y crece a lo sumo con el número de marcas más $2k$.

Si $r_*<\infty$, (Excursión-fija) en la ley a duración prescrita da, para $s$ en compactos,
$$
 \frac{f_k(k+s\sqrt k)-\beta k}{\sqrt k}\longrightarrow vs
$$
uniformemente. Integrando (Respuesta-duración), se deduce
$$
 \int_a^b
   \frac{\mathbb E_{k,k+s\sqrt k}L_{\rm int}}{k+s\sqrt k}\,ds
             = v(b-a)+o(1)
 \qquad(-C\le a\le b\le C),
 \tag{Respuesta-intervalos}
$$
con resto uniforme. El denominador se puede sustituir por $k$ porque los integrandos son no negativos, con integral total acotada. No se ha supuesto convergencia de las derivadas en cada $s$.


## 6. Franjas determinadas por la trayectoria del ancho

Los cálculos que siguen usan $r_*<\infty$ y (Excursión-fija). Valen tanto a $K=k$ como a $K=k,D=d$ con $|d-k|\le C\sqrt k$, con los errores uniformes a $C$ fijo. Escribo $\mathbb E_\star$ para cualquiera de estas esperanzas.

Sea $\mathcal S$ la información de los signos y de todas las esperas. Para cada tiempo estrictamente entre dos decisiones escribimos $a(t)$ para la pared y $b(t)$ para la punta, y denotamos el dominio interior por
$$
 \mathcal D=\{(i,t):0<t<D,\ a(t)<i\le b(t)\}.
$$
Se excluyen los instantes de decisión, que tienen medida temporal nula. La medida $dz$ es tiempo por conteo de filas. Para $z\in\mathcal D$ escribimos $F^{+z}$ para el óptimo al agregar una marca ordinaria y
$$
             m(z)=\mathbb E_\star[F^{+z}-F\mid\mathcal S].
$$
La notación $F^{+z}$ no aplica un piso. Los incrementos son no negativos. Se tiene
$$
 \mathbb E_\star\int_{\mathcal D}m(z)^2\,dz
        \le\mathbb E_\star\operatorname{Var}_\star(F\mid\mathcal S)
        \le\mathbb E_\star|F+rk-vD|^2=o(k).
 \tag{Energía-interior}
$$
En efecto, condicionalmente a $\mathcal S$ y para $g$ acotada elegida con esa información, la covarianza con $\sum_z g(z)$ sobre marcas interiores es $\int g m$ por la inserción de Poisson. La varianza de la suma es $\int g^2$. Cauchy–Schwarz con $g=m\wedge n$ y el límite monótono dan la primera desigualdad. La segunda usa que $vD-rk$ es $\mathcal S$-medible.

En particular, en toda región $\mathcal B\subset\mathcal D$ elegida con $\mathcal S$ y con volumen medio a lo sumo $C_1k$, el costo medio de borrar marcas una por vez es sublineal,
$$
 \mathbb E_\star\sum_{z\in\mathcal B}(F-F^{\setminus z})
     =\mathbb E_\star\int_{\mathcal B}m(z)\,dz=o(k).
 \tag{Borrado-franja}
$$
Es otra aplicación de Cauchy–Schwarz y (Energía-interior). Se permiten auxiliares independientes del interior dados los signos y las esperas. Una banda de ancho fijo junto a una o ambas fronteras satisface la hipótesis porque $\mathbb E_\star D=O(k)$.

### 6.1. Ocupación simultánea de los óptimos

Para cualquier trayectoria óptima $\pi$ y una época $t$ que no sea marca, sea $i_\pi(t)$ su fila física y pongamos
$$
         j_\pi(t)=\max(i_\pi(t),a(t)+1).
$$
Si $i_\pi(t)>a(t)$, una marca suplementaria en $j_\pi(t)$ permite permanecer en la fila y cobrar una unidad más. Si $i_\pi(t)=a(t)$, la trayectoria puede usar la marca para subir inmediatamente a la primera fila sobre la pared, y permanecer en ella hasta su antigua subida. La pared está congelada, de modo que no se pierde ningún cobro. La antigua subida debe producirse a más tardar en la siguiente bajada del ancho. La primera fila sobre la pared ya está activa. Así
$$
  \mathbf1_{\{\exists\,\pi\ \text{óptima con } j_\pi(t)=i\}}
                          \ \le\ F^{+(i,t)}-F .
$$
En particular, por (Borrado-franja), el tiempo en que **algún** óptimo tenga $j_\pi(t)$ dentro de $\mathcal B$ es $o(k)$ en media. Las trayectorias se pueden tomar entre las listas finitas de decisiones y cobros, por lo que los supremos y uniones en esta prueba son medibles. Para dos ambientes con el mismo $\mathcal S$ y marcas interiores independientes dadas las de frontera, el tiempo en que existan sendos óptimos a distancia $\le h$ tiene media $o(k)$ a cada $h$ fijo. En efecto en las filas transformadas la distancia sería $\le h+2$. Condicionando en $\mathcal S$, la probabilidad se acota por
$$
       \sum_{|i-j|\le h+2}m(i,t)m(j,t)
                       \le (2h+5)\sum_i m(i,t)^2
$$
para $h$ entero, extendiendo por cero fuera del dominio. Se integra y se aplica (Energía-interior).


### 6.2. Extensión a pérdidas subdifusivas

Si $\epsilon_k\downarrow0$, para el conjunto de trayectorias $\pi$ de premio $\ge F-\epsilon_k\sqrt k$ se tiene
$$
 \mathbb E_\star \sup_\pi
       \int_0^D\mathbf1_{\{(j_\pi(t),t)\in\mathcal B\}}\,dt=o(k).
 \tag{Tiempo-franja}
$$
Aquí se toma el supremo del tiempo individual, lo que difiere de medir la unión temporal de todos los óptimos de §6.1.

Primero restrinjamos el volumen de $\mathcal B$ a $C_2 k$, sustituyéndola por el vacío si excede ese umbral. En la región se añaden marcas a tasa $k^{-1/2}$ independientemente del proceso interior antiguo dados los datos de elección de la franja. La densidad de la nueva ley tiene segundo momento a lo sumo $e^{C_2}$ por el cálculo de Poisson. El esqueleto permanece fijo. Por (Excursión-fija) y Cauchy–Schwarz, tanto el óptimo original como el aumentado están a distancia $o(\sqrt k)$ en primera norma de $vD-rk$. Un camino antiguo en el supremo se elige antes de añadir marcas. Puede cobrar todas las marcas agregadas en las filas $j_\pi(t)$ a los instantes del integrando. Cuando el camino antiguo estaba en la pared se sube en la primera marca añadida elegible de ese tramo y se cobran las demás permaneciendo hasta la antigua subida, como en §6.1. Cada permanencia en la pared termina con una subida y después se vuelve a coincidir con el camino antiguo. No se pierde premio entre esas operaciones. El aumento esperado del óptimo es entonces al menos el tiempo medio seleccionado multiplicado por $k^{-1/2}$, menos $\epsilon_k\sqrt k$. Esto da la cota con el truncamiento. Su costo en unidades de $k$ es a lo sumo $\|D/k\|_{2,\star}(C_1/C_2)^{1/2}$ por Markov y Cauchy–Schwarz. El primer factor es uniformemente acotado. Se deja crecer $C_2$ después de $k$.

### 6.3. Marcas de las dos fronteras

Sea $\mathcal F_\partial$ el conjunto de las $2k$ marcas de decisión. Para los mismos caminos del §6.2, incluyendo los óptimos, se tiene
$$
        \mathbb E_\star\sup_\pi\#(\pi\cap\mathcal F_\partial)=o(k).
 \tag{Cobros-frontera}
$$
Para una subida que el camino cobra, inmediatamente después está en la punta y no puede dejarla hasta la siguiente decisión. Para una bajada que cobra está en la pared y no puede dejarla hasta la siguiente decisión o una marca en la fila inmediatamente superior. Salvo en la bajada terminal, puede usarse como tiempo mínimo de permanencia el menor de la espera a la siguiente decisión y el tiempo hasta una marca interior en esa fila superior, deteniendo esta segunda búsqueda en el fin del intervalo de espera. Para las subidas basta la primera espera sola.

Para $\eta>0$ fija, la probabilidad de una espera inferior a $\eta$ es a lo sumo $2\eta$ sin condicionar en la duración. Dado $D=d$ en la ventana central, cada una de las esperas dividida por $d$ tiene función de distribución $1-(1-x)^{2k-2}$ en $[0,1]$. Por tanto la misma probabilidad es a lo sumo $4\eta$ a $k$ grande. Una marca interior en la fila indicada antes de $\eta$ suma a lo sumo $\eta$ a la probabilidad. Se cuentan como excepcionales esos casos para **todas** las decisiones sin fijar un óptimo. El número esperado de excepciones se acota por $10 k\eta$. Cada decisión restante que el camino cobra, salvo la terminal, da un intervalo de longitud $\eta$ en la punta o en la pared y esos intervalos son disjuntos. Aplicar (Tiempo-franja) al conjunto de la primera y la última fila activas por encima de la pared. Así el número esperado de cobros en el supremo es a lo sumo $1+10k\eta+o(k)/\eta$. Se toma primero $k$ grande y luego $\eta\downarrow0$.


## 7. Una reducción del signo a marcas evitables y cobros únicos en una fila

Para una marca interior $z$ sea $\Delta_z=F-F^{\setminus z}$. Una marca es obligatoria si pertenece a todas las listas óptimas. La equivalencia $\Delta_z>0$ con la obligatoriedad de $z$ se sigue de la caracterización por listas. La supresión de una marca interior no quita ninguna de las opciones de paso forzosas de los dos bordes. Si algún óptimo cobra $z$ y al menos otra marca en su misma fila, entonces $\Delta_z\le1$. En efecto borrar sólo $z$ de la lista deja una lista válida, pues conserva por lo menos un cobro en esa fila y los pasos entre filas siguen siendo unitarios o nulos. Así $\Delta_z>1$ obliga a que **todo** óptimo use $z$ como único cobro de su fila.

Denotemos
$$
        Q_k=\sum_{z\ \mathrm{interior}}(\Delta_z-1)^+,\qquad
        O_k(\pi)=\#\{z\in\pi\text{ interior que falta en algún óptimo}\}.
$$
Para una lista óptima cualquiera $\pi$ existe la identidad determinista
$$
            L_{\rm int}-F
          = Q_k-O_k(\pi)-\#(\pi\cap\mathcal F_\partial).
 \tag{Exceso-borrado}
$$
En efecto cada marca interior obligatoria aporta primero una unidad a $L_{\rm int}$ y el resto es $Q_k$. Para completar el tamaño $F$ de $\pi$ hay que agregar las interiores que algún óptimo evita y las dos clases de marcas de frontera.

Por (Cobros-frontera), (Variación-local) de N284 y (Lineal-excursión), cuando $r_*<\infty$ se tiene
$$
   \boxed{\displaystyle
         \lim_{k\to\infty}\frac{\mathbb E_k[Q_k-O_k(\pi)]}{k}=r_* .}
 \tag{Signo-borrado}
$$
El error es uniforme en la elección medible de un óptimo. A duración fijada en la ventana central se tiene asimismo
$$
   \frac1k\int_a^b\mathbb E_{k,k+s\sqrt k}
                       [Q_k-O_k(\pi)]\,ds
        =r_*(b-a)+o(1),\qquad -C\le a\le b\le C,
$$
por (Respuesta-intervalos) y la misma identidad determinista.

Por tanto bastaría mostrar una separación lineal positiva de las dos contribuciones de (Signo-borrado) a lo largo de una subsucesión para obtener $r_*>0$, aun sin decidir a priori si $r_*$ es finito. Sería suficiente también que la razón careciera de límite finito para concluir $r_*=+\infty$.

Las dos clases de contribuciones pueden existir. Sea $k=3$ con todas las subidas antes que todas las bajadas. Prescribir entre la tercera subida y la primera bajada sólo $l$ marcas en uno, luego una en dos y después $n$ en tres, con $l,n\ge1$, sin otras marcas interiores. Se trata de un evento de probabilidad positiva. El paso desde la primera fila con sus $l$ cobros adicionales a la marca de dos, seguido de los $n$ cobros en tres y la bajada terminal, da $l+n+3$. Sin esa marca de dos se cobra a lo sumo $\max(l+4,n+4)$, pues se debe usar la subida inicial a dos o la bajada a dos. Ambos valores se realizan. La pérdida de borrar el paso es $\min(l,n)-1$, que puede ser arbitrariamente grande. Para $l=n=1$ la marca es evitable y hay un óptimo que la cobra. Este ejemplo invalida reemplazar las pérdidas por el mero número de cobros y muestra por qué no basta probar positividad local de una sola contribución. No tengo una comparación de las dos densidades medias que decida el signo en el límite.


## 8. Un piso de varianza aunque se conozca el esqueleto completo

Esta última consecuencia **no requiere finitud de $r_*$**. Se consideran las dos familias de leyes de §6. Hay $c>0$ tal que para $k$ suficientemente grande,
$$
       \mathbb E_\star\operatorname{Var}_\star(F\mid\mathcal S)
                                     \ge c\sqrt k .
 \tag{Piso-excursión}
$$
El umbral de $k$ puede depender de la constante $C$ de la ventana de duraciones. Condicionada toda la información de los dos bordes, resta por tanto una fluctuación de al menos orden $k^{1/4}$ en norma cuadrática promediada. No se afirma una ley límite en esa escala.

La primera desigualdad de (Energía-interior) es incondicional. Por la inserción del §6.1, a casi todo tiempo hay al menos una marca agregable con ganancia $\ge1$, sea cual sea el óptimo. Luego $\int_{\mathcal D}m\ge D$ casi seguramente. Cauchy–Schwarz en tiempo, filas y esqueleto da
$$
    \mathbb E_\star\operatorname{Var}_\star(F\mid\mathcal S)
        \ge \mathbb E_\star\int_{\mathcal D}m^2
        \ge \frac{(\mathbb E_\star D)^2}
                 {\mathbb E_\star\operatorname{vol}(\mathcal D)} .
$$
El numerador es de orden $k^2$. Para acotar el denominador, sea $W_h$ el ancho después del signo $h$, con $1\le h\le2k-1$. La reflexión del §4.3 aplicada a la parte inicial invertida y a la parte final da, a $w\ge1$,
$$
 \mathbb P_\star(W_h=w)=\frac{2}{p_k}\,
       \frac wh\,\mathbb P(S_h=w)\,
       \frac w{2k-h}\,\mathbb P(S_{2k-h}=-w).
$$
En efecto una caminata positiva desde cero hasta $w$ se cuenta invirtiéndola como un primer descenso de $w$ a cero. El factor dos corrige la primera subida ya dada. La duración no cambia la ley de los signos. Con $l=\min(h,2k-h)$, la cota local binomial de §4.3 domina este miembro por $C_0 w^2 l^{-3/2}\exp(-c_0 w^2/l)$. Por suma $\mathbb E_\star W_h\le C_1\sqrt l$. Las esperas son independientes de los anchos y de media acotada uniformemente, ya sea $1/2$ o $d/(2k-1)$. Por tanto $\mathbb E_\star\operatorname{vol}(\mathcal D)=\sum_h\mathbb E_\star[W_h E_h]\le C_2 k^{3/2}$. Esto completa el piso.


## 9. Cortes verificados

Fechas de modificación de las fuentes en Santiago. Los SHA-256 se volvieron a calcular sobre el contenido efectivamente consultado.

| Clave | Fuente | Fecha UTC−03 | SHA-256 |
|---|---|---|---|
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N251 | [critica_colas.md](../alternativas/critica_colas.md) | 2026-12-15 01:37:38 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
| N255 | [pulso.md](../alternativas/pulso.md) | 2026-12-15 01:49:24 | `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334` |
| N259 | [escala_extrema.md](../alternativas/escala_extrema.md) | 2026-12-15 02:09:53 | `e4f6f24350e868b4e5d7df3865291b09a366706496853f671d613b2674d5ae88` |
| N261 | [pulso_dos.md](pulso_dos.md) | 2026-12-15 02:19:25 | `f9c3934f2033574d4ae4698ffc31af04bd6c815b5913195f24fe536731241618` |
| N263 | [escala_extrema.md](escala_extrema.md) | 2026-12-15 02:20:42 | `da0a63afcdc0ec29a14713647560a9b955a5e49f969e844a11555b73a4dcb584` |
| N266 | [fila_exacta.md](../alternativas/fila_exacta.md) | 2026-12-15 02:26:17 | `643a03b4eee12f400ac0e07d8d3e322f0bd42f91aadb818833a607d1d49c325d` |
| N272 | [fila_exacta.md](fila_exacta.md) | 2026-12-15 02:37:02 | `eb6a26a8bf2ac85965ffe5090d6f3a4d0c28030282d42fb55667b76133de2b14` |
| N279 | [compacto_frente.md](../alternativas/compacto_frente.md) | 2026-12-15 02:51:18 | `edef45eb1c13611b77ad2f2e8996f4e07d957ba1b9fa376209c95aaee63cfb6b` |
| N281 | [compacto_frente.md](compacto_frente.md) | 2026-12-15 02:59:59 | `88c8de84f96c95d8b1bf3ccbc1a03cf951cf9a4b76db476f2e7ab40065571273` |
| N282 | [excursiones.md](../alternativas/excursiones.md) | 2026-12-15 03:01:03 | `a1584871d5b2e8c5b24948e6ddd725cc51f65e2133e86d70964c178d9f92f3de` |
| N284 | [excursion_fija.md](../alternativas/excursion_fija.md) | 2026-12-15 03:10:03 | `8d211430ecffd4bf0aefd2c1dbfd75e235ce3d48b3d2b7bc71326fe8c2e5b322` |
