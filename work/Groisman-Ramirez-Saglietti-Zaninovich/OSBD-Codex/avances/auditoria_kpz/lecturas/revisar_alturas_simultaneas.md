# Impugnación de N377 · Diferencias mixtas y alturas simultáneas

15 de diciembre de 2026, Santiago. Lectura desde los enunciados y las fuentes primarias.

**Dictamen.** No encuentro una objeción sustantiva a N377 §§1–5. Se obtiene el producto de los pasos en la ley conjunta con el exterior, aun cuando las direcciones coinciden. Para extraer las densidades se necesitan las coordenadas equivariantes y el condicionamiento invariante especificados allí. La cota de la norma esencial es en esperanza. La uniformidad incluye compactos con infinitas consultas bajo los márgenes geométricos fijados. El §5 de esta revisión pone a prueba los límites del enunciado. El §6 contiene una deducción adicional de suavidad y una variante cuantitativa, separadas del dictamen. Aquí sólo interviene la ley del paisaje dirigido estándar.

## 1. Material comprobado

|Versión local|Fecha y hora local (UTC−3)|SHA-256 del archivo|
|---|---|---|
|[N377](../alternativas/alturas_simultaneas.md)|2026-12-15 06:06:08|cf06d8c592dead7764e31cda273dcd833d5877e937e13704d8cd5f7634cd747a|
|[N371](../alternativas/trasladar_paisaje.md), insumos §§2–5|2026-12-15 05:56:51|66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c|
|[N361](../alternativas/trasladar_hoja.md), construcción §§2–5|2026-12-15 05:45:26|f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4|

Fuentes cotejadas el 15 de diciembre de 2026. Las huellas externas son de extractos de texto en UTF-8. Se unen con espacio las líneas inclusivas indicadas del visor de PDF, se retiran rótulos de línea y página del visor, se contraen blancos sucesivos a uno y se quitan blancos extremos. No representan el PDF binario.

* [Dauvergne, Ortmann y Virág, *The directed landscape*, v7, 12 de octubre de 2022](https://arxiv.org/pdf/1812.00309v7), en adelante DOV. Teoremas 1.3, 2.1, 2.3, 2.5, lemas 3.5–3.6, §4, lema 6.2, definición 10.1, lema 10.2, proposición 10.6, corolario 10.7 y lema 10.8. Líneas 117–127, 622–642, 674–725, 734–742, 904–932, 1055–1085, 1110–1119, 1385–1397, 1566–1595, 1600–1640, 3465–3484, 3493–3520, 3728–3741, 3836–3885. SHA-256 e795a22f6800f02c4a8159e15a36956b93b92017dd4e7e06c651d1a91adcddca. Verifiqué también el valor absoluto en el corolario 10.7 en [HTML, v7](https://arxiv.org/html/1812.00309v7).
* [Dauvergne y Virág, *Bulk properties of the Airy line ensemble*, v4, 20 de mayo de 2021](https://arxiv.org/pdf/1812.00311v4#page=23), lemas 5.1 y 5.2. Líneas 18–37, 2050–2097. SHA-256 134d30de1680d2e441b0bcdc0360763a0fc41e30b399f9566dd8c6122fb85eff.
* [O'Connell y Yor, *A representation for non-colliding random walks*, versión final aceptada el 28 de julio de 2001, ECP 7 (2002)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9), (2)–(8), (34)–(37) y teorema 7. Líneas 68–76, 88–108, 392–428. SHA-256 098751cb7a7c280df6353db2a2201dc31c66e07f4e4d734479c00c5dbdefeafd.

## 2. Reconstrucción del costo en una hoja

**Ley y escala.** Las dos operaciones de O'Connell y Yor aplicadas a $f,g$ desde cero dan primero $g+\min_{[0,t]}(f-g)$ y luego la otra coordenada determinada por la suma. DOV (17) las ordena al revés. Al aplicar en orden los pares adyacentes $1,\ldots,n-1$, la primera coordenada de O'Connell y Yor queda última y arriba queda la lista de su (8). Iterando sobre esa lista se obtiene la palabra reducida de inversión de DOV (18). DOV 4.1 deja el valor de paso intacto. En un intervalo positivo $[u,v]$ el cuadrado de Vandermonde de la entrada a $u$ multiplicado por el cociente final sobre inicial de la transformación de Doob deja el producto de ambos Vandermonde con el indicador de orden estricto en todo el intervalo. La cámara se invierte junto con los índices.

En una malla con extremos y tiempos de evaluación, el peso con orden en los nodos es logcóncavo. La integral de la gaussiana trasladada por la covarianza libre con una combinación lineal, contra ese peso, es logcóncava en el parámetro de traslación por la integración de secciones de N361 §2. La tangente al logaritmo en cero da la cota gaussiana para la variable centrada. Se pasa al intervalo entero por dominación con pesos polinómicos por exponenciales lineales. En efecto, en los movimientos libres el mínimo de cada diferencia en $[u,v]$ tiene ley continua y la probabilidad límite de respetar el orden es positiva.

En las líneas escaladas de N361 la varianza libre por unidad de tiempo es dos. Para incrementos de $A_i^n(z)+z^2$ en índices y tiempos fijos, DOV 2.1 da tensión. La variable centrada es subgaussiana con parámetro fijo y por tanto tensa. Su diferencia con la primera es determinista y queda acotada. Esto da integrabilidad uniforme y convergencia de las medias a cero por estacionariedad de $B_i(z)=\mathcal A_i(z)+z^2$. Las alturas límite son integrables por los lemas 5.1–5.2 de Dauvergne y Virág. Alternativamente, para el centrado basta estacionariedad e integrabilidad del incremento, truncando las dos alturas por la misma función de Lipschitz uno. Se pasa la cota de Laplace al límite truncando el exponencial desde arriba.

**Paso por las primeras líneas.** Para $k-1$ saltos ordenados en un intervalo de longitud $l$, la función indicadora de la línea activa cambia al mover los saltos sólo en la unión de los intervalos entre tiempos correspondientes. En el cálculo de la varianza libre la diferencia cuesta cuatro por unidad de longitud de desacuerdo y el camino individual cuesta dos. La malla de $k2^j$ intervalos, con ambos extremos, admite $\binom{k2^j+k-1}{k-1}\le(C2^j)^k$ vectores aun con saltos repetidos. Cada vector determina el anterior por redondeo hacia abajo. La suma de los desplazamientos al nivel anterior es a lo sumo $2l2^{-j}$. Por tanto, con umbral $A\sqrt{wl(j+1)}2^{-j/2}$, el costo por vector es a lo sumo $\exp(-A^2w(j+1)/16)$, incluido $j=0$ comparando con cero. Se suma en $j$ para $w\ge k$ y $A$ suficientemente grande. Los umbrales suman $C\sqrt{wl}$, y la continuidad en el simplex da (Paso) de N371, incluido $k=1$.

**Profundidad.** Tras la traslación determinista del cuadrado de radio $D\ge1$, los extremos críticos son $X=Y=2D+1$ y la rampa empieza en $a=0$. En $K_n>k$ el camino de la derecha cruza el nivel $k$ entre $\hat a$ y $\hat Y$, acaso con permanencia cero. Se corta allí, se prolonga en $k$ el tramo inicial hacia adelante hasta $\hat Y$ y el final hacia atrás hasta $\hat a$. Los incrementos añadidos se compensan con los términos de borde en $F,G$ de N361. Se obtiene $S_n(X,Y)\le F_k^n(X,Y)+G_k^n(0,Y)$.

DOV 6.2 aplicado con $x=X$ y $z_k=Y$ fijo en $n$ da para $F$ el límite en ley $2XY-X^2+M_k(0,X)$, pues el término parabólico de los incrementos es $-X^2$. De $G=A_k^n(0)+A^n[(0,k)\to(Y,1)]$ y DOV 2.1 se obtiene en ley $B_k(0)-Y^2+M_k(0,Y)$, manteniendo la dependencia interna. Además $S_n(X,Y)\Rightarrow -(X-Y)^2+\xi$ por DOV 1.3 y las simetrías de la hoja, con $\xi$ de ley Tracy–Widom GUE.

Sea $b=\kappa k^{2/3}/8$, $\kappa=(3\pi/2)^{2/3}$. El suceso $B_k(0)\ge-4b$ requiere al menos $k$ puntos desde $-4b$ hacia arriba. El centro del conteo en el lema 5.2 de Dauvergne y Virág es $2^{-3/2}k$. La diferencia supera el umbral logarítmico para $k$ grande y el costo es $Ce^{-ck}$. Por DOV 2.3 la cola de $\xi\le-b$ satisface la misma cota. Cada paso al menos $b$ también, ya que $C\sqrt{3kD}<b$ si $k\ge C_1D^3$ y $C_1$ es suficientemente grande. Portmanteau para cada semirrecta cerrada excluye salvo ese costo en límite superior
$$
 F\ge 2XY-X^2+b,\qquad G\ge -Y^2-3b,\qquad S_n\le -(X-Y)^2-b
$$
en el sentido de acotar la **unión** de los tres sucesos. Fuera de ella $F+G<-(X-Y)^2-2b<S_n$. Bastan las leyes marginales. Sumando colas sólo hasta cada truncación fija $L$ resulta
$$
 \limsup_n\mathbb P(K_n>k)\le Ce^{-ck}\quad(k\ge C_1D^3),\qquad
 \sup_L\limsup_n\|K_n\wedge L\|_2\le CD^3.
$$

**Traslación elegida mirando las líneas.** El camino de la derecha domina al resto por el máximo puntual de caminos óptimos. También domina en los tiempos comunes a los de la derecha de parejas anteriores, por DOV 3.5–3.6. Se permiten saltos coincidentes incluso en los extremos. El índice después de los saltos en $\hat a$ es medible, pues cada último tiempo posible de salto se caracteriza por la igualdad de máximos en símplices compactos. En $\{K_n=k\}$, elevar con la rampa de altura $h$ las primeras $k$ líneas da a cada camino a lo sumo $h$ y a cada óptimo extremo exactamente $h$. Se preserva el conjunto de óptimos extremos y con él $K_n$. Para cada otra pareja hay un óptimo que gana $h$. Esto vale en todo el espacio de curvas ordenadas, incluso en $k=n$. La aplicación por partes tiene imágenes borelianas disjuntas por índice. No hace falta que sea sobreyectiva.

La rampa tiene $\int(\psi')^2=2h^2$ y se anula a ambos extremos del intervalo físico. El cociente de densidades gaussianas en la imagen y en el origen usa incrementos libres de varianza dos en las coordenadas escaladas. Los puentes intermedios, el producto de Vandermonde y el indicador en los puntos trasladados permanecen intactos. El centrado afín cancela por $\int\psi'=0$. En consecuencia, el peso de imagen es $w=\exp(-V_{K_n}-K_nh^2/2)$ con $V_k=\frac12\sum_{i\le k}\int\psi'\,dA_i^n$. La varianza libre del último es $kh^2$.

Por escala $\mathbb EW_i(t)=m_i\sqrt t$, con $|m_i|\le C\sqrt n$ por DOV 2.5, orden y simetría. Así $|(\mathbb EA_i^n)''(z)|\le C$ para $z\ge0$. Se comparan las dos rampas unitarias a distancia $Y$ y resulta $|\mathbb EV_k|\le CDkh$. La cola subgaussiana centrada sumada sobre $k$ para desviaciones $\sqrt2h(k+t)$ cuesta a lo sumo $\sum_{k\ge1}e^{-(k+t)^2/k}\le Ce^{-2t}$ para $t\ge0$. Luego para $0<h\le1$ y todo $L$,
$$
 \|(1-w)_+\|_2
 \le \mathbb P(K_n>L)^{1/2}
        +Ch(1+D\|K_n\wedge L\|_2).
$$
Primero $n\to\infty$ en límite superior con $D,h,L$ fijos, luego $L\to\infty$. Queda $CD^4h$ sin necesidad de uniformidad de los momentos sin truncar.

## 3. Integrar las diferencias sobre el anillo

Para $\nu=T_*\mu$ y $E=T^{-1}E$ las masas de $\nu,\mu$ en $E$ coinciden. Si $B\subset E$, entonces $T^{-1}B\subset E$ y $T(T^{-1}B)\subset B$. Por ello
$$
 \nu(B)-\mu(B)\le\int_{T^{-1}B}(1-w)\,d\mu\le\int_E(1-w)_+\,d\mu .
$$
El supremo es la masa positiva en $E$, la mitad de $|\nu-\mu|(E)$. Aquí importa la igualdad de indicadores, más fuerte que la inclusión usada en N371 §4. Cada sección en una coordenada de un evento conjuntamente invariante la satisface. Se mayoriza el módulo de la integral por la integral respecto del producto de las variaciones y se sustituye una variación por vez. En cada sustitución la sección es el único factor del integrando que depende de la coordenada correspondiente. Se obtiene $2^m\mathbb E[\mathbf1_E\prod_i(1-w_i)_+]$. Por Cauchy–Schwarz e independencia esto es a lo sumo
$$
 2^m\mathbb P(E)^{1/2}\prod_i\|(1-w_i)_+\|_2.
$$
La comparación de secciones es válida punto por punto también bajo las medidas de variación de las otras coordenadas.

Los incrementos de las losas son mutuamente independientes y también del exterior. Para una cantidad finita de observaciones en las componentes exteriores se refina la partición de tiempos en todos sus extremos y se usa composición. Cada máximo se puede evaluar como supremo numerable por continuidad. Los intervalos elementales se toman semiabiertos como en DOV 10.1. También se pueden separar los extremos compartidos y pasar por continuidad. Una familia numerable densa determina las restricciones continuas en las componentes exteriores completas, incluidas las semirrectas. La independencia así obtenida admite la sustitución conjunta de las hojas por copias finitas independientes.

El patrón de losas atravesadas es localmente constante en $\mathcal K$ y cada clase es compacta. Una consulta sin cortes pertenece al exterior y no entra en el evento anular. Si hay cortes, sea $r=\|z\|_\infty$. Por Cauchy–Schwarz desde el extremo inicial hasta un corte de módulo máximo, la suma de penalizaciones cuadráticas es al menos $cr^2-C$. Los márgenes temporales y DOV 10.7 dan una cota $U(1+r)^{1/4}$ para el error absoluto total, donde $U\ge1$ tiene todos los momentos. Uniformemente $H(q,0)\ge-CU$. Por lo tanto, para $r$ grande, $H(q,z)\ge H(q,0)$ implica $U\ge c r^{7/4}$. Se obtiene la cola $C_M D^{-M}$ y la coincidencia eventual de $Z_D$ con el campo por la composición simultánea de DOV 10.8. Son controles conjuntos antes de desintegrar.

Para cajas de radios $D,2D$ se usa en cada losa la **misma** hoja sobre el radio normalizado $D_i=\max(1,2Dd_i^{-2/3})$. Las evaluaciones, sumas y máximos sobre las clases de consultas y los anillos compactos son continuos en las hojas y el exterior con sus topologías respectivas. El evento anular de N377 §3 es cerrado porque se permite igualdad. Portmanteau da el límite superior $C_M D^{-M}$ de su probabilidad. Cada traslación finita añade $h_i a_i(q)$ independientemente de $z$, por lo que conserva exactamente el evento. Fuera del evento, $Z_D^n=Z_{2D}^n$.

Al insertar el indicador, la expansión de las diferencias en cada recorte coincide término a término con la integración contra $\bigotimes_i(\nu_i-\mu_i)$ y la ley exterior. La invariancia permite incluir el indicador en el integrando de llegada de cada término. Esto vale aunque ciertas direcciones sean iguales. Para $0<h_i\le d_i^{1/3}$, la cota del §2 aplicada con $h_i d_i^{-1/3}$ cuesta $CD_i^4h_i d_i^{-1/3}$ por losa. En la resta original ya sin indicadores se pasa al límite con tests continuos y se obtiene
$$
 C_M D^{4m-M/2}\prod_i h_i .
$$
La caja inicial usa el evento seguro y la serie diádica converge con $M>8m$. El paso negativo se obtiene trasladando el test y cambiando el signo, y los pasos grandes por telescopaje en cada coordenada. Un paso nulo anula el producto. El resultado para tests borelianos sigue de la regularidad de la combinación firmada finita de leyes en los espacios polacos de restricciones continuas. Para subcolecciones se une al exterior cada intervalo omitido y se recupera el exterior original por restricción. Las constantes dependen sólo de los parámetros indicados en N377, sin factor por el tamaño de $\mathcal K$.

## 4. Condicionamiento y bosques

Los espacios de datos y el de valores de $Y$ son borelianos estándar y por ello admiten una ley condicional regular de $X$ dado $Y$. El test de semirrectas con umbrales borelianos según $Y$ tiene diferencia mixta $(-1)^m$ por el indicador de la caja semiabierta correspondiente. Esta identidad depende de la invariancia de $Y$ y la equivariancia de $X$ a lo largo de la órbita. Así se controla la probabilidad por $C$ multiplicado por el volumen aun para la posición de caja elegida según $Y$.

Para cada malla diádica de paso fijo basta seleccionar el primer cubo de masa condicional máxima en una lista inicial finita, selección medible por la propiedad de núcleo de la ley condicional. El límite en la longitud de lista da $\mathbb E B_j(Y)\le C$. El promedio en un cubo padre es el promedio de los de sus hijos, incluidos los puntos de frontera según la convención semiabierta. Así $B_j$ crece y $\mathbb E B\le C$. En la intersección numerable de los eventos de cota se domina $\mu_Y$ por $B(Y)\,dx$ primero sobre uniones finitas de cubos dentro de cada cubo unidad, luego por clase monótona sobre sus borelianos y finalmente en todo el espacio. La diferenciación diádica proporciona conjuntamente una versión de la densidad y la igualdad de su norma esencial con $B(Y)$. Se obtiene así la esperanza del supremo sin intercambiar supremo y esperanza. Para una matriz invertible $P$ aplicada a los incrementos el cambio por $P^{-1}$ cuesta $|\det P|^{-1}$ al volver a la densidad original.

Para los bosques, todo vector de incrementos por arista se escribe como diferencias de potenciales en los vértices. Se integra a lo largo del único camino desde una raíz en cada componente, respetando los signos. Las diferencias consecutivas de esa lista de potenciales dan una preimagen por la matriz de N377 §5. Los vértices aislados admiten cualquier potencial. Se elige un menor cuadrado invertible de orden $m$ con determinante entero no nulo, de modo que el factor anterior es a lo sumo uno. El tercio central de cada intervalo elegido tiene longitud y distancia a los tiempos de consulta al menos un tercio de la separación mínima. Cada arista tiene un compacto no vacío, por lo que el rango sobre las alturas garantiza la inyectividad requerida sobre el campo. Reanclar por cada $\Phi_e$ da campos invariantes incluso si comparten posiciones o vértices. El condicionamiento admite además el exterior. La densidad sin condicionar se obtiene promediando. El número de vértices queda acotado por horizonte y separación, y el costo es uniforme en las elecciones indicadas en N377.

## 5. Intentos de refutación y límites

* En el ejemplo de tres tiempos de N377 §1 el defecto de composición restringida $F$ es no negativo. El máximo sin recorte se alcanza por DOV 10.8, así que $\mathbb P(F=0)$ tiende a uno con el radio del recorte. Sumar $\delta>0$ a los tres campos hace negativo el defecto en ese evento. El ejemplo sí impide la traslación común sin compatibilidad temporal.
* La misma configuración refuta una extensión de la **densidad condicional** a grafos generales. Llámense $H_1,H_2$ los máximos de los dos campos cortos en $[-B,B]$ y $H_3$ la altura directa. Sean $U_1,U_2$ los campos cortos menos sus respectivas alturas. En $F=0$ se tiene
$$
 H_3-H_1-H_2=\max_{|z|\le B}\{U_1(z)+U_2(z)\}.
$$
El lado derecho es medible en los campos reanclados. Una ley condicional absolutamente continua asignaría masa cero a ese hiperplano para casi toda realización de los campos. Esto contradice la probabilidad positiva para $B$ fijo grande. El argumento no decide la densidad marginal de tres alturas puntuales en un ciclo.
* Si dos direcciones coinciden, la diferencia mixta conserva sentido y equivale en esas coordenadas a diferencias sucesivas en una dirección. Pedir dos coordenadas que respondan por separado a la misma traslación sí sería contradictorio. El supuesto de inyectividad evita ese problema. Las elecciones de $Y$ que revelan una componente de $X$ quedan excluidas por invariancia.

## 6. Consecuencia adicional de N377 y variante cuantitativa

**Suavidad por diferencias repetidas.** Bajo las hipótesis de N377 §4, sea $\widehat\mu_Y(\lambda)=\int e^{i\lambda\cdot x}\mu_Y(dx)$. Para $\lambda\ne0$ elijamos $i$ con $|\lambda_i|=\|\lambda\|_\infty$ y fijemos $r\ge1$. Dentro de la losa $i$ se toman $r$ intervalos separados, por ejemplo los tercios centrales de las $r$ subdivisiones de igual longitud. El exterior ampliado contiene por restricción al original. Las $r$ direcciones coinciden con $a_i$. Usemos el test real
$$
 \operatorname{Re}\left(e^{i\lambda\cdot X-i\arg\widehat\mu_Y(\lambda)}\right),
$$
con argumento cero en los ceros. La fase elegida es medible e invariante. Con paso $h=\pi/|\lambda_i|$ cada diferencia multiplica el test por $-2$. La esperanza inicial es $\mathbb E|\widehat\mu_Y(\lambda)|$. Por tanto
$$
 \mathbb E|\widehat\mu_Y(\lambda)|
 \le C_r(1+\|\lambda\|_\infty)^{-r},
$$
usando también la cota uno. Por Tonelli para todos los pesos polinómicos enteros a la vez e inversión de Fourier se obtiene una versión $C^\infty$ casi segura con $\mathbb E\|\partial^\alpha p_Y\|_\infty\le C_\alpha$ para todo multiíndice. Las constantes son uniformes en $X,Y$ bajo la geometría original fija. En los bosques se vuelve por la matriz elegida, de inversa uniformemente acotada para el conjunto finito de matrices posibles con el horizonte y la separación fijados.

**Variante para el costo al subdividir.** En la comparación diádica de N377 §3 se puede usar el evento
$$
 E_n'=\{\exists q,z,\ D\le\|z\|_\infty\le2D,\ H^n(q,z)\ge Z_D^n(q)\}.
$$
Es cerrado, invariante, y fuera de él coinciden las dos cajas. En el límite, su ocurrencia implica la existencia de un maximizador global con una coordenada de módulo al menos $D$. Si el máximo global supera $Z_D(q)$, todo maximizador sirve. Si coincide, sirve el competidor del anillo. Por composición, esa coordenada $z$ en su tiempo $a$ maximiza la suma de los dos tramos de $s$ a $a$ y de $a$ a $t$.

La probabilidad de tal excursión, simultáneamente para todas las consultas y **todos** los tiempos intermedios, es a lo sumo $Ce^{-cD^3}$ con constantes independientes de la subdivisión. Doy los detalles para controlar el crecimiento de $C_r$. Sean $T\ge1$ una cota de las duraciones y $D$ suficientemente grande según la caja original. DOV 10.6 en caja fija excluye con ese costo que algún valor directo sea menor que $-D^2/(8T)$, usando la separación de las duraciones de consulta respecto de cero. En un corte $|z|\ge D$ los desplazamientos de ambos tramos tienen módulo al menos $|z|/2$. Si en ambos tramos el error compensado $R(x',s';y',t')+(x'-y')^2/(t'-s')$ fuese menor que la mitad de la penalización cuadrática del tramo respectivo, la suma sería a lo sumo $-D^2/(4T)$. Así en algún tramo el error debe alcanzar al menos la mitad de su penalización.

Agrupemos $R_0\le |z|\le2R_0$ con $R_0=2^kD$, $k\ge0$, y las duraciones de ese tramo en $(\ell/2,\ell]$, $\ell=2^{-j}T$, $j\ge0$. Se exige error al menos $R_0^2/(8\ell)$. Hay una inclinación entera $c_0$ de módulo $O(R_0/\ell)$ tal que, al transformar la posición en tiempo $t_*$ por $x_*\mapsto x_*+c_0t_*$, los dos extremos quedan a distancia a lo sumo $T$. Basta redondear el negativo de la pendiente. Se añade una traslación espacial entera de módulo $O(R_0/\ell)$ para llevarlos a una caja fija, pues los tiempos están acotados. Se hace la unión sobre los $O((R_0/\ell)^2)$ pares de enteros posibles. Para cada par determinista la ley del campo compensado es invariante por DOV 10.2. En caja fija, DOV 10.6 da probabilidad a lo sumo $Ce^{-cR_0^3/\ell^{3/2}}$ para ese exceso, pues $d^{1/3}\log^{4/3}(4b/d)$ es acotada para duraciones $0<d\le T$ tomando $b$ fijo suficientemente grande. La suma en $j,k$ con el factor polinómico es $Ce^{-c'D^3}$. Se cubren los $D$ pequeños aumentando la constante.

Por Portmanteau esta cola sirve en límite superior para $E_n'$. Con $r$ sublosas de longitud $d'=d_i/(3r)$ se tiene $\max(1,2D(d')^{-2/3})^4(d')^{-1/3}\le CD^4r^3$. Cada costo normalizado del §2 vale a lo sumo $CD^4r^3h$ para $0<h\le(d')^{1/3}$. Multiplicamos, usamos la raíz de la cola y sumamos en las cajas. Luego extendemos el resultado por telescopaje en cada diferencia. Se obtiene
$$
 \left|\mathbb E(\Delta_i^h)^r g\right|
 \le (Cr^3 h)^r\left(1+\sum_{j\ge0}2^{4rj}e^{-c2^{3j}}\right)
 \le (C' r^{13/3}h)^r,\qquad |g|\le1,\quad h>0.
$$
Se usa $\sup_{v\ge0}v^{4r/3}e^{-cv/2}\le(Cr)^{4r/3}$ y se suma la mitad restante del exponencial. Se incluyen en $C$ los factores $2^r$ del producto de variaciones. Con el test anterior, tomar $r$ de orden $\|\lambda\|_\infty^{3/13}$ con prefactor pequeño da
$$
  \mathbb E|\widehat\mu_Y(\lambda)|\le C e^{-c\|\lambda\|_\infty^{3/13}}.
$$
Por consiguiente existe una variable $J$ de esperanza uniformemente acotada tal que, para todo $\alpha$ simultáneamente,
$$
 \|\partial^\alpha p_Y\|_\infty
 \le J C^{|\alpha|}(|\alpha|!)^{13/3}.
$$
En efecto se puede tomar para $J$ una constante por la integral de $|\widehat\mu_Y|$ ponderada por $\exp(c\|\lambda\|_\infty^{3/13}/2)$, y maximizar la potencia de la frecuencia contra el peso inverso. Esta estimación de Gevrey de orden $13/3$ es una consecuencia propuesta aparte. No se afirma optimalidad.
