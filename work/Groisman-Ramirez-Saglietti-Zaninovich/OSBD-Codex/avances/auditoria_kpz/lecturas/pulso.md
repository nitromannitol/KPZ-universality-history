# Relectura adversarial de la pared con transferencia

15 de diciembre de 2026. Dictamen sobre [N255](../alternativas/pulso.md), SHA-256 `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334`. Los números de línea se refieren a esa versión.

**Dictamen favorable.** Verifiqué (Pulso), (Precio-borrado), (Velocidad-pared), (Borrado-finito), (Supervivencia) y la uniformidad declarada. Las conclusiones usan los insumos de 01, 03, 06 y N251 §§1–5. Como autor de N251, aquí tomo ese insumo explícitamente y no doy una segunda lectura independiente de mi propia nota. La curvatura interviene sólo en el equivalente de N255 L129–135 y en sus consecuencias numéricas de orden. Los §§5–9 siguientes son extensiones candidatas, sin revisión independiente. En particular se puede decidir si **algún refuerzo inicial finito, elegido tras ver la muestra, sobrevive** con probabilidad cero o uno. Esto difiere de fijar el tamaño del refuerzo antes de ver la muestra.

## 1. Modelo, borrado y pared, L7–53

Los estados son gradientes de alturas $x_j=h_{j-1}-h_j$. Escribo $f(x)=1+x^+$, $d(x)=1+x^-$, de modo que $x=f(x)-d(x)$. En la entrada baja $x$ se toma el semieje $j\ge1$ del estado ordinario $\xi$ en la recta. En la alta se agrega $P=f(\xi_0)$ a $x_1$. Este pulso no tiene por qué ser integrable para $U$, pero es finito casi seguramente. Los relojes del futuro son independientes de toda la entrada. El mismo cálculo de masa vale al agregar una cantidad entera fija $l\ge0$ cualquiera.

En un descarte $J$ se retira el exceso $x'_1-x_1$ y se agrega $f(x'_1)-f(x_1)$ a la coordenada que pasa a ser primera. La pérdida es $d(x_1)-d(x'_1)\ge0$. Las otras marcas conservan exactamente el exceso total. En tiempo acotado el soporte sigue siendo finito. En coordenadas físicas una transferencia ordinaria sólo puede adelantar la punta en una fila y a tasa a lo sumo uno, y los descartes son finitos. En particular las dos configuraciones siguen ordenadas y no hay que operar con diferencias de infinitos.

En la pared se aplica en el descarte la marca de la nueva fila, y se mira el perfil desde esa fila. La nueva altura de borde es la anterior más $1+(h_{N+1}-h_N)^+=d(x_1)$. La primera arista que queda es $x_2+f(x_1)$. Entre descartes se usan los relojes de filas estrictamente superiores al borde. Condicionando en $N$, son incrementos independientes de relojes ordinarios en los intervalos correspondientes, lo que da $K^\alpha$. La compensación en (Altura-pared) usa el valor previo y la filtración directa, sin condicionar en $N$. Para la entrada de semilla se puede pasar desde la recta $h_j=-aj$ con $a\uparrow\infty$ en cada cono finito. Así se justifica la expresión con gradientes infinitos aunque dos alturas vecinas puedan valer $-\infty$.

## 2. Acoplamiento y formas, L55–84

### El posible sesgo del alcance

La construcción de L55–57 es correcta en ley para cada horizonte fijo $t$. Se puede comenzar con las filas ordinarias en coordenadas relativas al destino, con colores independientes que aceptan con probabilidad $\alpha$. Desde cero se retrocede hasta la primera aceptación y se pasa a la fila anterior. Cada tiempo de comienzo en una fila nueva depende sólo de filas ya visitadas. Las nuevas esperas son exponenciales de tasa $\alpha$ independientes, hasta el corte del horizonte. Al abandonar una fila, el reloj de la parte anterior en tiempo físico aún es fresco, independiente de la espera y de las decisiones sucesivas en las otras filas. Se deja el reloj entero en esta parte. En el tramo que ocupó la punta sólo se conserva la aceptación, si la hubo. En la última fila visitada se puede haber inspeccionado sin aceptación hasta agotar el tiempo. No se añade entonces ninguna marca de borde.

Condicionado en los tiempos de la punta, las partes estrictamente a su derecha que hacen falta son exactamente los incrementos frescos recién descritos. Al invertir los tiempos de la punta de tasa $\alpha$ en $[0,t]$ y trasladar por su cantidad de saltos se obtiene la pared física. Reponer las marcas rechazadas da el ambiente ordinario original, que admite todos los caminos considerados. Se puede cobrar toda marca suplementaria permaneciendo en la fila. El ambiente ordinario condicionado en el alcance no tiene por qué seguir siendo producto. N255 sólo necesita la ley ordinaria **antes de condicionar**, y la independencia de la entrada inicial.

### El mayorante

Si $p=\min(s,r(\alpha))$ y $m=N_t-j$, con $j\ge0$, tenemos $-sj\le-pj=pm-pN_t$. En la semilla sólo hay $j=0$. Esto prueba la cota por $W_t(p)-pN_t$, con el error indicado para $s$. Hasta largo $n$ determinista el máximo de la desviación respecto de la recta dividido por $n$ tiende a cero casi seguramente por la ley de grandes números espacial en 03. Está dominado por el promedio de los módulos de los gradientes centrados. Son uniformemente integrables por truncamiento e igualdad de las leyes de cada coordenada. Al promediar en $N_t$, independiente de la entrada, la media del error sigue siendo $o(t)$. Esto permite usar el límite de $W_t(p)/t$ en $L^1$, sin intercambiar la ley condicionada de ese máximo con la ordinaria. Para $U$ basta la comparación ordenada con $\mu_{r(\alpha)}$ y la semilla, sin estimar sus alturas absolutas en media.

### Los extremos de las rectas inferiores

Si $c_s<\alpha$ y $j=\lfloor(\alpha-c_s)t\rfloor$, la recta hasta $N_t$ en $(1-\epsilon)t$ queda por encima de $\alpha u$ en ambas puntas con márgenes asintóticos $(\alpha-c_s)t$ y $\alpha\epsilon t$. La pendiente del tramo tiende a $c_s/(1-\epsilon)$, interior si $\epsilon<1-c_s$. Que $N_t$ dependa de descartes posteriores al tramo no sesga sus relojes ordinarios. El final por permanencia es válido incluso después de la última llegada de la pared a $N_t$.

Para la semilla, en la primera parte sólo se exploran los relojes hasta el corte $\epsilon t$. La diferencia entre la punta directa más rápida y la pared aumenta a tasa uno mediante el reloj de la siguiente fila. Cuando es positiva baja a tasa $\alpha$ y cuando es cero una llegada de la pared deja la diferencia en cero. Es una reflexión de la diferencia de dos conteos independientes. Esto también se ve construyendo las oportunidades ordinarias con un Poisson fresco, por la propiedad de incrementos independientes en cada cambio de la siguiente fila y la independencia del reloj de descartes. El regulador es acotado en ley para $\alpha<1$, y tiene cola geométrica por la ruina de una caminata con probabilidades $1/(1+\alpha)$ y $\alpha/(1+\alpha)$. El uso de un regulador de tamaño acotado no sería válido en $\alpha=1$.

Basta $0<\epsilon<\min(\alpha,1-\alpha,1/2)$ para que $(\alpha-\epsilon)/(1-2\epsilon)$ esté en $(0,1)$. En los tiempos $\epsilon t,(1-\epsilon)t$ las diferencias con la línea $\alpha u$ son $(1-\alpha)\epsilon t+o_{\mathbb P}(t)$ y $\alpha\epsilon t+o_{\mathbb P}(t)$. Eligiendo cualquiera de los dos ensayos anteriores, sea $b$ el menor de los dos márgenes asintóticos dividido por $t$. En la losa central se piden errores de la recta y la pared menores que $bt/8$ cada uno. Se usan más de $4/b$ tramos iguales. Para $t$ grande la fila inicial de cada tramo redondeado supera a la pared incluso al final del tramo, pues la subida de la línea $\alpha u$ allí es a lo sumo $bt/4$. Por monotonía de la pared todos los caminos entre los extremos prescritos usan únicamente las marcas ordinarias. La consulta de las dos puntas y de la recta no emplea esos relojes. Sirve (Forma) de 01 en un compacto interior después de fijar $\epsilon$. La unión es finita. El límite $\epsilon\downarrow0$ se toma al final.

Esto justifica los dos límites inferiores de L77, incluyendo el término $-s(\alpha-c_s)$ con ese signo. Para $c_s=\alpha$ se requiere el piso de la semilla y no el argumento de la primera recta con margen inicial cero. Para $c_s>\alpha$ y para $U$ el encierro de L79 tiene los sentidos correctos, porque la altura del borde es suma de $d$ decrecientes. En todas esas entradas la velocidad resulta también en probabilidad y en $L^1$ por la cota superior y la no negatividad. Para la semilla, a cada $\alpha\in(0,1)$ fijo, el error de cualquier tolerancia lineal fija tiene probabilidad $\le C e^{-at}$ por los mismos argumentos. Se usan Chernoff para los conteos y el regulador, (Forma) para las dos comparaciones y el hecho de que $\epsilon$ y la partición se pueden fijar antes de aumentar $t$. Sólo en este último caso no hay error del perfil inicial.

## 3. Generador y fórmula de respuesta, L87–115

Para la restricción $\pi$ de cualquier entrada admitida, $\pi J$ es la ley de la entrada alta. Se obtiene trasladando a la izquierda el índice en $(\xi_2+f(\xi_1),\xi_3,\ldots)$ bajo la ley de la recta. Para un cilindro acotado de $n$ sitios, el término $\pi(J-I)$ representa así la marca ordinaria de la fila cero de la recta. Los demás términos representan las marcas de $1$ a $n$. La suma es cero por invariancia de la recta, también para $U$ pues sólo hay un número finito de relojes que modifican directamente el cilindro. En el generador $\mathcal A$ a tasa uno,
$$
    \|\mathcal A^l g\|_\infty\le
      2^l (n+l)!\,\|g\|_\infty/n!.
$$
La compensación iterada da el resto de L96. Para $t<1/2$ basta esta estimación, y la igualdad de leyes en cilindros se itera por el semigrupo. Esto comprueba $\pi K^1_t=\pi$ sin integrabilidad positiva.

Para (Duhamel) se puede evitar toda cuestión de dominio del generador mediante un telescopio exacto. Se agregan descartes de tasa $1-\alpha$ a los de tasa $\alpha$. Con el mismo ambiente ordinario se compara el resultado al activar las primeras $k$ marcas suplementarias con el de activar sólo las primeras $k-1$, en orden cronológico. En la diferencia correspondiente a $u$ están activas todas las suplementarias anteriores a $u$ y ninguna posterior a $u$. Por la inserción de 01, al sumar y tomar medias desde $\pi$,
$$
  \pi K^1_tg-\pi K^\alpha_tg
      =(1-\alpha)\int_0^t\pi K^1_u(J-I)K^\alpha_{t-u}g\,du .
$$
El valor absoluto de la suma está dominado por dos veces la norma uniforme por el número de marcas suplementarias. Se usaron las marcas de los relojes en las coordenadas del semieje. La invariancia recién comprobada y el cambio $u\mapsto t-u$ dan L101 para todo test boreliano acotado.

Con $g_M=d(x_1)\wedge M$ el integrando después de cambiar el signo es la esperanza de $g_M(x(u))-g_M(x'(u))$, no negativa y no decreciente en $M$. Se pone el miembro con $\pi g_M$ en el lado aditivo y se toma convergencia monótona. La compensación de los descartes da
$$
   \alpha\mathbb E_\rho d(x_1(t))
      =\alpha b_\rho+(1-\alpha)\mathbb E_\rho E_t^\alpha.
$$
La finitud de la izquierda se comprueba con $1+N_t$ valores iniciales y los relojes de ese prefijo en el intervalo. En coordenadas del semieje son independientes de $N_t$ y ninguna operación aumenta la deuda heredada en más de uno por marca interior. No se resta $\mathbb E P$ cuando puede valer infinito. Como la derecha es creciente, su límite es el de sus promedios de Cesàro, que se identifican por (Altura-pared). Se obtiene (Pulso).

## 4. Signos, extinción y uniformidad, L118–145

Para $\rho=s$ se tiene $\mathbb E_sP=v(s)$. Si $c_s\le\alpha$, la media borrada es exactamente $v(s)$. La masa residual entera no negativa y decreciente se anula en tiempo finito casi seguramente. Para $\alpha<c_s$ queda la brecha $[v(s)-\alpha s-G(\alpha)]/(1-\alpha)>0$. Como $G'(c_s)=-s$ y $G''(c_s)=-1/v''(s)$ tras 54–55, sale el equivalente de L132 con $1-c_s$ en el denominador. Los restos son uniformes en compactos interiores por continuidad de $G''$ y cotas de curvatura en la ampliación. Si $h=c_s-\alpha>0$, la parte de la masa residual con $P>C\log(1/h)$ es $o(h^2)$ en media para $C$ fijo bastante grande, por (Gradiente) de 07. El recorte permite el piso para la probabilidad de supervivencia, y la integralidad da el techo. No queda probado un equivalente para esa probabilidad.

La uniformidad de la convergencia en (Borrado-finito) sigue por Dini. A tiempo fijo, en pendientes cercanas el acoplamiento ordenado de entradas tiene diferencia absoluta media por sitio igual a la separación de las pendientes. Para los descartes se puede tomar un reloj de tasa uno con colores y cambiar el corte. Se recorta por el conteo total del reloj hasta el horizonte. La continuidad en probabilidad de los valores finitos que quedan y la dominación de las partes negativas por el menor precio de la ampliación dan la continuidad de las medias. Con $U$ fijo se conserva el argumento al variar $\alpha$, incluso sin integrabilidad del pulso. La monotonía en tiempo permite interpolar los enteros. El alcance es el declarado en L137.

Para $U$, las identidades de N251 y la concavidad de $G$ dan
$$
     \mathbb E_U E_\infty^\alpha-\beta
       =\frac{G(\alpha)-\beta}{1-\alpha}
       =\frac1{1-\alpha}\int_\alpha^1 r(u)\,du.
$$
La integral impropia converge para cada $\alpha<1$ porque $G(1-)=\beta$ y $r$ es creciente y finita en el interior. El promedio crece estrictamente en $\alpha$ y tiende a $r_*$ en sentido extendido. Para $r_*<\infty$, al restarlo de $r_*$ se obtiene la fórmula residual de L142. Para $r_*=+\infty$ la masa residual tiene media infinita a cada tasa subcrítica, pues su complemento borrado tiene media finita. El criterio de signo en L40 queda verificado como equivalencia.

## 5. Una ventaja entera en la pared

Desde aquí son propuestas adicionales a N255. Salvo indicación expresa, la tasa $\alpha\in(0,1)$ es fija y las leyes son ordinarias en la recta, con un reloj de pared independiente. Escribamos $H_t^{\mathrm p}(j)$ para el premio desde $(j,0)$ hasta $(N_t,t)$ en el ambiente físico de la pared. Las marcas activas son las de filas estrictamente por encima de la pared y las marcas de llegada de la propia pared. Los caminos deben permanecer en el semieje disponible y cobran las marcas como en 01. Se mantiene $H=-\infty$ sin acceso. Todos los $0\le j\le N_t$ tienen acceso. Hasta la llegada de la pared a $j$ se puede permanecer allí y después seguirla. El premio $H_t^{\mathrm p}(0)$ es finito para todo $t$.

Para $j\ge1$ definimos
$$
   B_j(t)=H_t^{\mathrm p}(j)-H_t^{\mathrm p}(0),\qquad
   C_t(x)=\max_{1\le j\le N_t}\left\{B_j(t)-\sum_{i=1}^j x_i\right\},
   \qquad B_0(t)=0.
 \tag{Ventaja}
$$
Un máximo vacío vale $-\infty$. Si $x$ tiene coordenadas finitas, $C_t(x)$ es la ventaja del mejor rival de la semilla sobre la propia semilla, normalizando la altura de la fila cero en cero.

**Monotonía en el horizonte.** Para $t<t'$ con $j\le N_t$, un camino desde cero al borde de $t'$ está en una fila $\ge N_t$ al tiempo $t$. En el tramo común se cruza con uno desde $j$ al borde de $t$. El intercambio de colas conserva la viabilidad, incluido un encuentro en un descarte, porque ambos caminos usan el mismo conjunto de filas activas y los saltos son unitarios. La suma de premios se conserva por la convención de 01. Al tomar óptimos,
$$
      H_{t'}^{\mathrm p}(0)+H_t^{\mathrm p}(j)
               \le H_t^{\mathrm p}(0)+H_{t'}^{\mathrm p}(j).
$$
Para $j>N_t$ la monotonía es inmediata. Así todos los $B_j(t)$ y $C_t(x)$ crecen en sentido amplio en el mismo ambiente. Se denotan sus límites por $B_j$ y $C_\infty(x)$. Casi seguramente $N_t\to\infty$, luego los límites son enteros o $+\infty$, y
$$
        C_\infty(x)=\sup_{j\ge1}\left\{B_j-\sum_{i=1}^j x_i\right\}
 \tag{Ventaja-límite}
$$
para toda entrada finita. La propiedad $C_\infty<\infty$ no cambia al modificar un número finito de gradientes porque los cambios de las sumas parciales están acotados en toda la semirrecta.

**El pulso.** Agregar $l\in\mathbb N$ a $x_1$ equivale a subir $h_0$ en $l$ dejando las otras alturas fijas. En cada descarte la ganancia del borde pierde exactamente la masa borrada de esa marca. Ambos términos entre descartes son constantes. Por tanto el exceso residual $R_t(l)$ es la diferencia entre los dos valores finales del borde. Por (Caminos) en el sistema con pared,
$$
  R_t(l)=\max(l,C_t)-\max(0,C_t)
         = l-(C_t^+\wedge l),\qquad
  R_\infty(l)=l-(C_\infty^+\wedge l).
 \tag{Recorte}
$$
Vale para todo $l$ en la misma muestra, y en particular para $l=P$. Cuando $C_t=-\infty$ se entiende $C_t^+=0$. La posibilidad de que sobreviva algún pulso finito elegido con la muestra equivale a $C_\infty<\infty$. La supervivencia de un pulso fijo exige $C_\infty<l$.

## 6. Dicotomía casi segura para el rival

Para $\rho=s$ interior o $\rho=U$, con las convenciones de N255,
$$
  \boxed{\displaystyle
   \mathbb P_\rho\{C_\infty<\infty\}=
         \begin{cases}
             0,&c_\rho\le\alpha,\\
             1,&c_\rho>\alpha.
         \end{cases}}
 \tag{Rival}
$$
Se afirma para cada par determinista. La construcción de la pared sigue siendo independiente del estado inicial sin sesgo por $P$.

### 6.1. Extinción de todos los refuerzos a la izquierda del umbral y en él

Cuando $c_s\le\alpha$, (Supervivencia) da $R_\infty(P)=0$ casi seguramente. Si $C_\infty<\infty$ tuviera probabilidad positiva, para algunos enteros fijos $k,m\ge1$ se tendría $C_\infty<k$ y $\xi_0\ge-m$ con probabilidad positiva. Se puede exigir a la vez que no haya marcas en $-1$ ni en cero en $(-\delta,0]$ para algún $\delta>0$ determinista, pues la unión de esas condiciones al disminuir $\delta$ tiene probabilidad uno.

En ese intervalo insertamos $k+m$ marcas en la fila $-1$, independientes y uniformes. La ley resultante es absolutamente continua respecto de la original por la fórmula de inserción de 01 o por las densidades de los conteos y las listas de Poisson. El argumento vale con el reloj de pared y los relojes futuros conjuntos. El estado de la recta se construye con el pasado hasta $-\delta$ y luego con las marcas de esa ventana, por 03. Cada marca insertada envía al menos una unidad a la fila cero y no había marcas originales de $-1$ en ese intervalo cuyo envío pudiera disminuir. Así $\xi_0$ sube en al menos $k+m$. No hay cambios en el sufijo $\xi_1,\xi_2,\ldots$ porque la fila cero no transmite. Por tanto $C_\infty$ permanece idéntico y el nuevo pulso original del sistema vale al menos $k$. Por (Recorte) sobrevive. La absoluta continuidad contradice su extinción casi segura. Esto prueba la primera rama y la extinción simultánea de todos los pulsos finitos.

### 6.2. De probabilidad positiva a probabilidad uno

Si $c_\rho>\alpha$, N255 da $\mathbb E_\rho R_\infty(P)>0$. Para $U$ con $r_*<\infty$ el promedio de $r_*-r(u)$ es estrictamente positivo y para $r_*=\infty$ la media residual es infinita. Como $P$ es finito casi seguramente, en todos los casos $\mathbb P_\rho(C_\infty<\infty)>0$. Probamos que esta última probabilidad vale uno. No se afirma que el pulso original sobreviva casi seguramente.

Realicemos la recta estacionaria bilateral completa con relojes físicos $\mathcal N$, usando 03 o la construcción de $U$ desde arriba en N251. Independientemente tomamos el reloj bilateral de pared, con $N_0=0$ y $N_t-N_s$ el número de saltos en $(s,t]$. Desde tiempo cero mantenemos dos evoluciones con la misma entrada anclada en cero y los mismos relojes ordinarios. En la libre se usan todas las marcas de la recta y ninguna de la pared. En la otra se quitan las marcas en filas menores o iguales a la pared, se agrega una actualización cuando entra una fila nueva al borde y se descarta lo que quede detrás. Sea $z^{\rm lib}(n)$ el semieje de gradientes de la primera a partir de la arista que llega a $N_n+1$ a tiempo entero $n\ge0$, y $z^{\rm p}(n)$ el de la segunda en esas mismas posiciones.

Casi seguramente, para cada $n$ las dos secuencias difieren sólo en un prefijo finito. Para verlo, se fijan los descartes hasta $n$. Puede haber un número infinito de marcas suprimidas en la recta a la izquierda, pero toda influencia que llegue a las filas $>N_n$ debe atravesar la fila $N_n$, ya que los cambios sólo se transmiten de izquierda a derecha. Las actualizaciones adicionales en los saltos de $N$ están también en filas $\le N_n$. En las filas $>N_n$ las dos evoluciones tienen las mismas alturas iniciales y los mismos relojes. Toda diferencia en ellas en el intervalo $[0,n]$ necesita una cadena de marcas desde la fila $N_n$ en ese intervalo. El alcance más rápido, aun permitiendo la diferencia ya en tiempo cero en $N_n$, tiene ley $\mathrm{Pois}(n)$ condicionalmente en los descartes. Basta sumar una arista para controlar las diferencias de gradientes. Esta comparación cubre asimismo las diferencias que causan las marcas añadidas de la pared. En particular permite cambiar $z^{\rm lib}(n)$ por $z^{\rm p}(n)$ al decidir la finitud de la ventaja futura, por (Ventaja-límite).

Para cada entero $n$, hacemos el ensayo $A_n$ de finitud de la ventaja usando $z^{\rm lib}(n)$ en la pared $N_n$ y los mismos relojes posteriores a $n$, incluidas las llegadas futuras a la pared. La sucesión de ensayos es estacionaria y ergódica. En detalle, en la losa $[k,k+1)$ trasladamos los relojes ordinarios por $-N_k$ en espacio y por $-k$ en tiempo. Guardamos además las posiciones temporales de los saltos de pared dentro de esa unidad. Condicionando en el reloj de pared las traslaciones espaciales son deterministas y las losas ordinarias siguen siendo iid con ley independiente de esa pared. Al reunir cada losa con su lista de saltos se obtiene una sucesión bilateral iid. Desde el marco de $N_n$ se recuperan las traslaciones relativas de todos los intervalos anteriores y posteriores por las sumas de los conteos. El perfil libre ordinario en esa referencia es una función de las losas anteriores por la representación del pasado que conmuta con traslaciones espaciales. El ensayo usa esa función y las losas posteriores mediante una regla que no depende de $n$. Esta representación como función de un desplazamiento iid prueba la afirmación. El posible cambio de extremos de los intervalos en tiempos enteros no importa porque casi seguramente no son marcas.

En particular $\mathbb P(A_n)=\mathbb P(A_0)>0$ y casi seguramente ocurre algún $A_n$ con $n\ge0$. Para ese $n$ vale la finitud también desde $z^{\rm p}(n)$. Hay entonces un refuerzo entero finito $l$ en la propia altura de la pared a tiempo $n$ que conserva una ventaja de al menos uno en todos los bordes posteriores, por (Recorte). Un refuerzo ya en tiempo cero puede conseguirlo. En efecto el candidato que parte sólo de cero alcanza el borde de $n$ con premio finito $H_n^{\mathrm p}(0)$, y la altura baja allí es $Z_n<\infty$. Tomando en cero un refuerzo $L\ge Z_n-H_n^{\mathrm p}(0)+l$ se obtiene, en el instante $n$, un perfil que domina coordenada a coordenada al perfil bajo de la pared a ese tiempo con su altura de borde reforzada en $l$. Fuera del borde basta la monotonía respecto de la entrada en tiempo cero. Por la misma monotonía esa dominación continúa hasta cualquier tiempo posterior. Así $R_\infty(L)\ge1$ en la muestra original. La segunda rama de (Rival) queda probada.

### 6.3. Soporte del par de ventaja y pulso

Hay una precisión sobre la parte aleatoria de la supervivencia. Para $c_\rho>\alpha$,
$$
      \mathbb P_\rho\{C_\infty=b,\ P=p\}>0
           \qquad(b\in\mathbb Z,\ p\in\mathbb N_{\ge1}).
 \tag{Soporte-pulso}
$$
En esta rama la ventaja es entera finita casi seguramente. Tomamos una última ventana de longitud fija sin marcas en $-2,-1,0,1,2$, de probabilidad positiva. En ella se pueden insertar listas ordenadas finitas prefijadas de esas filas con ley absolutamente continua, por ejemplo en subintervalos disjuntos. Se opera primero en $-1$, luego en cero. Ambas quedan con gradiente a lo sumo $-1$. A continuación se hacen $m>\max(b,0)$ marcas en uno, dejando $\xi_1\le-m$. Ya se tiene $C_\infty\ge m$ porque $B_1\ge0$. En efecto el camino óptimo desde cero pasa a la fila uno en su primera entrada a ella. Partiendo de uno se puede permanecer hasta esa marca y continuar el mismo camino, cobrando al menos lo mismo, una vez que $N_t\ge1$. La ventaja sigue finita porque sólo se modificó un prefijo. Podemos restringirnos a un evento de probabilidad positiva donde su valor después de esas inserciones sea un entero fijo $b'\ge m$, y donde $\xi_0$ tenga valor entero fijo $k\le-1$.

Se añaden $b'-b$ marcas en cero. Son todas unitarias, incrementan $x_1$ en $b'-b$ sin modificar los demás gradientes del semieje y dan $C_\infty=b$. Si el valor de $\xi_0$ resultante es $k'=k-(b'-b)$, se añaden en $-1$ exactamente $p-1-k'$ marcas, todas ellas con transferencia uno por el reinicio previo y la prohibición en $-2$. No alteran el semieje y dejan $\xi_0=p-1$, luego $P=p$. Las longitudes de las listas son fijas sobre el evento de probabilidad positiva elegido. La absoluta continuidad en el sistema bilateral concluye.

En particular, a la derecha del umbral cada pulso entero prefijado $l\ge1$ tiene probabilidad de supervivencia estrictamente entre cero y uno. Para el pulso aleatorio de N255 cada una de las masas residuales $0,1,\ldots,p$ ocurre con probabilidad positiva dado $P=p$. A la izquierda y en la igualdad no sobrevive ninguno, ni siquiera cuando su tamaño finito se elige después de observar todo el ambiente.

## 7. Perfil de ventajas y localización de los orígenes

Para $0<\alpha<1$, únicamente en los relojes futuros de la pared y de las filas,
$$
         B_j\in\mathbb Z\quad(j\ge1),\qquad
         \lim_{j\to\infty}B_j/j=r(\alpha)\quad\text{casi seguramente}.
 \tag{Perfil-pared}
$$
Los límites de cada $B_j(t)$ se alcanzan en tiempo finito por su monotonía e integralidad. La aseveración vale a $\alpha$ fijo. El momento de cada coordenada se trata aparte en §8.

Para el techo elegimos una sucesión de precios interiores $s\downarrow r(\alpha)$ con $c_s>\alpha$ y usamos entradas ordinarias de esas leyes independientes de la pared. Por (Rival) y (Ventaja-límite),
$$
       B_j\le C_\infty(\xi^s)+\sum_{i=1}^j\xi_i^s
                          \qquad\text{para todo }j.
$$
La ley de grandes números espacial da el techo a cada $s$, y el suceso final sólo se refiere a los relojes futuros. Para el piso tomamos $0<u<\alpha$ y $t_j=j/(\alpha-u)$. En $[0,(1-\epsilon)t_j]$ se busca una conexión desde $j$ a $N_{t_j}$ como en la primera recta de §2, ahora con velocidad límite $u/(1-\epsilon)$. Los márgenes en las puntas son $(\alpha-u)t_j$ y $\alpha\epsilon t_j$ salvo desviaciones de los conteos. Se continúa por permanencia hasta $t_j$. A $\epsilon$ pequeño fijo, para cada tolerancia lineal fija el fallo de cobrar al menos $(1-\epsilon)t_jG(u/(1-\epsilon))$ menos la tolerancia cuesta $C e^{-a t_j}$ por (Forma), la partición fija y el control uniforme del Poisson en el intervalo. Se omite toda entrada aleatoria en este ensayo porque se trata de una conexión entre dos filas. Para la semilla a la pared, §2 da $H_{t_j}^{\mathrm p}(0)/t_j\to G(\alpha)$ casi seguramente por suma de los errores. Así por Borel–Cantelli y $\epsilon\downarrow0$,
$$
      \liminf_{j\to\infty} B_j/j
            \ge \frac{G(u)-G(\alpha)}{\alpha-u}.
$$
Basta tomar una sucesión de $u\uparrow\alpha$ y usar $-G'(\alpha)=r(\alpha)$.

Si $c_\rho>\alpha$ y la entrada es la de N255, existe casi seguramente un número finito de filas que incluye **todos los orígenes a pérdida acotada del ganador en la pared, para todos los tiempos**. En efecto para cualquier tolerancia fija $M\ge0$ y $j$ suficientemente grande,
$$
      H_t^{\mathrm p}(j)+h_j(0)-H_t^{\mathrm p}(0)
                    \le B_j-\sum_{i=1}^j\xi_i^\rho<-M
                      \qquad(t\ge0).
$$
Se usó la ley de grandes números espacial y, para $U$ aun con media infinita, la dominación de una entrada $s>r(\alpha)$ interior. El umbral aleatorio de filas puede depender de $M$. Se obtiene incluso un descuento lineal en $j$ para los precios separados. Para $c_s\le\alpha$ se tiene en cambio $C_t\uparrow\infty$ por (Rival). Todos los orígenes a pérdida acotada terminan saliendo de cualquier prefijo fijo porque la ventaja de cada uno de sus miembros se queda acotada por su propio $B_j+h_j(0)$. Para $c_s<\alpha$ se tiene además
$$
   C_t^+/t\longrightarrow v(s)-\alpha s-G(\alpha)>0\quad\text{en }L^1,
$$
por la diferencia de las dos alturas en §2, y para $c_s=\alpha$ el límite es cero aun cuando $C_t$ diverge.

La dicotomía espacial sigue valiendo para cualquier entrada real con pendiente media $s$ estrictamente distinta de $r(\alpha)$ en el sentido $h_j(0)/j\to-s$. Es una consecuencia determinista de (Perfil-pared) en su suceso de probabilidad uno. En la igualdad, la divergencia de $C_t$ de esta nota se afirmó únicamente para la entrada de equilibrio.

## 8. Identidad para la primera ventaja y finitud incluso a tasa uno

El perfil de §5 admite un cálculo directo que no usa el signo del extremo. Para $0<\alpha\le1$,
$$
      \boxed{\displaystyle
      \mathbb E B_1=
        \begin{cases}
            G(\alpha)-1-\alpha,& \alpha<1,\\
            \beta-2,&\alpha=1.
        \end{cases}}
 \tag{Primera-ventaja}
$$
Todos los $B_j$ son finitos e integrables también a $\alpha=1$.

Para comprobarlo invirtamos la pared hasta un horizonte determinista $t$, como en §2. En el tiempo de exploración $u$ se mantienen los premios de cada origen intermedio, numerados desde el borde correspondiente hacia la derecha, y se escriben $A_0(u),A_1(u),\ldots$. La lista en $u=0$ empieza con cero y el resto vale $-\infty$. Al revelar una marca ordinaria en $k\ge1$, $A_k$ sube en uno y $A_{k-1}$ se reemplaza por $\max(A_{k-1},1+A_k)$ con los valores previos. En un salto de la pared hacia atrás la lista pasa a
$$
             (A_0+1,A_0+1,A_1,A_2,\ldots).
$$
Esto se obtiene transponiendo la aplicación de la marca adicional en la nueva fila de borde en el tiempo directo. Dado el Poisson de pared invertido, las marcas interiores tienen la ley de relojes independientes de tasa uno por la descomposición en intervalos entre saltos. Equivale a usar relojes en coordenadas móviles independientes del Poisson de tasa $\alpha$. Para cada $u$ la ley de $A_0(u)$ y de las diferencias $A_j(u)-A_0(u)$ coincide con la de $H_u^{\mathrm p}(0)$ y $B_j(u)$ del experimento directo. No se emplea monotonía de las diferencias en el experimento inverso, donde pueden decrecer.

Por compensación en la lista inversa,
$$
      \mathbb E H_t^{\mathrm p}(0)
         =\alpha t+\int_0^t\mathbb E(1+B_1(u))^+\,du .
$$
En efecto sólo la marca del borde y la de uno cambian $A_0$. En la segunda se gana $(1+A_1-A_0)^+$. No se agrega una unidad cuando $A_1=-\infty$. Las integraciones son de cantidades no negativas y a duración fija la media es finita por el acoplamiento superior y (Palabras). Para $\alpha<1$ el cociente de la izquierda por $t$ tiende a $G(\alpha)$, y para $\alpha=1$ coincide con $\mathbb E F_t/t$ de N251 porque el camino más rápido inverso usa entonces la primera marca ordinaria sin adelgazamiento. Los caminos del ambiente ordinario hacia ese origen extremo no pueden ir más lejos que la punta en ninguna edad, de modo que no se pierde ningún candidato al restringirse a la pared. Como $B_1(u)\ge0$ desde la primera llegada de la pared y en el experimento directo es no decreciente, por Cesàro y convergencia monótona se obtiene (Primera-ventaja).

A $j\ge2$ fijo, en la lista inversa durante una unidad adicional se exige que no haya salto de la pared y que las únicas marcas en $1,\ldots,j$ sean $j,j-1,\ldots,2$ en ese orden. La probabilidad es $e^{-\alpha-j}/(j-1)!$. La base $A_0$ queda intacta y $A_1$ queda al menos en el valor previo de $A_j$ más $j-1$ cuando éste era finito. Las marcas más a la derecha no perjudican. En consecuencia
$$
   \frac{e^{-\alpha-j}}{(j-1)!}\,\mathbb E B_j(t)^+
                     \le\mathbb E B_1(t+1)^+\le\mathbb E B_1.
$$
Se pasa al límite creciente en el experimento directo. Para la parte negativa del límite se mira en tiempo directo la llegada $T_j$ de la pared a $j$. El premio desde $j$ allí es no negativo y el de la semilla está acotado por $j$ más el conteo de las marcas ordinarias de las filas $1,\ldots,j$ hasta $T_j$. Esta cota tiene media finita por independencia de $T_j$ y de esos relojes. Desde $T_j$ la ventaja no baja. Queda probada la integrabilidad para todo $j$.

Como consecuencia, a tasa uno el argumento inferior de §7 sigue dando
$$
              \liminf_{j\to\infty} B_j/j \ge r_*
                    \quad\text{casi seguramente}.
$$
La recta de la partida $j$ tiene ambos márgenes positivos para cada $u<1$ y $\epsilon<1-u$ aunque la pared tenga tasa uno. Para la semilla se usa la cola (Frente) de N251 en la orientación inversa. El límite de las secantes en $1$ se entiende en sentido extendido. No se deduce un techo por la misma prueba de §7, pues no hay precio interior con $c_s>1$.

## 9. Sobre el signo

(Primera-ventaja) da otra versión del blanco de D07. Denotando por $b(\alpha)$ la media de $B_1$ para cada tasa, se cumple
$$
        r_* =\lim_{\alpha\uparrow1}
          \left(\frac{b(\alpha)-b(1)}{1-\alpha}-1\right).
$$
Así bastaría encontrar $\alpha<1$ con $b(\alpha)>b(1)+1-\alpha$. La resta de una unidad es necesaria por el premio propio de cada salto de la pared. El hecho de que $B_1$ sea no negativo da por sí solo $\beta\ge2$. No comparé puntualmente $B_1$ entre tasas, pues los calendarios de sus desplazamientos y el conjunto de relojes consultados cambian. La igualdad de §8 y la finitud o divergencia de §6 se obtuvieron sin resolver el signo de $r_*$.

## Versiones

Fechas locales de Santiago, SHA-256 sobre los archivos leídos. N255 emplea sólo el semigrupo a tasa uno de la referencia del cono y distingue la pared con olvido puro. El cálculo de la presente lectura no usa ningún resultado de una pared con otra regla de actualización.

| Fuente | Fecha | SHA-256 |
|---|---|---|
| [N255](../alternativas/pulso.md) | 2026-12-15 | `00009d36a05fe05a31761508ec27c8394b5a53dbc68226df0a872a294815d334` |
| [N251](../alternativas/critica_colas.md) | 2026-12-15 | `525b9b25b9283aa3a10a59b898e6a2afeb500c1b231b0a5bf4531a6fb787bd49` |
| [01](../prueba/01_modelo.md) | 2026-12-14 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [03](../prueba/03_equilibrio.md) | 2026-12-14 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [06](../prueba/06_velocidad.md) | 2026-12-14 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [07](../prueba/07_encaje.md) | 2026-12-14 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| [54](../prueba/54_curvatura.md) | 2026-12-14 | `0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7` |
| [55](../prueba/55_cocientes.md) | 2026-12-14 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| [Cono inverso](../../cono_inverso.md) | 2026-12-13 | `317ea8eda4a591a07a292511edd531fe96faf05a7840fed96b37c0729e6d0bb8` |
| [Frontera crítica](../../frontera_critica.md) | 2026-12-13 | `2e336f5aba09d8bd845c62e5d02c73f24b7dc2fb09b6ef0374e861a2c7fca020` |
