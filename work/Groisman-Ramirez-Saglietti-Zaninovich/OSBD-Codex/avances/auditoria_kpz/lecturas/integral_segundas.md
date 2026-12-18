# Lectura integral de III.101–102 y de la conversión a las unidades de KPZ

15 de diciembre de 2026, Santiago de Chile. Segunda lectura interna de [54](../prueba/54_curvatura.md), [55](../prueba/55_cocientes.md) y [61](../prueba/61_conversion.md), con el enlace de [52](../prueba/52_abrir.md) y [53](../prueba/53_browniano.md). Las líneas incluyen las vacías. El inventario final identifica los textos.

**Dictamen.** Verifico J59–J64, U01–U04 y UC1–UC2 desde sus insumos en la ley y con la uniformidad que se detallan abajo. No encontré brecha en las versiones N149, N151 y N168. Para el paso a la curvatura hace falta la aproximación cuantitativa del perfil en un intervalo fijo. La prueba no presupone la tangente cuadrática, (CU), una identificación del campo ni un coeficiente de presión. Bajo las secantes de (CU) puede suprimirse la demostración de (Duplicación) y deducirse el segundo orden por una comparación aditiva. En §7 dejo dos variantes candidatas que no intervienen en el dictamen.

Tomo como insumos las leyes de equilibrio, la parametrización de primer orden, las estimaciones de tránsito y de parejas, la ecuación de ventanas, la comparación de masas y las cotas del dato exterior. Reconstruyo su uso, incluido J51–J57. Quedan fuera de este dictamen las pruebas internas de la construcción y el empalme de las celdas, los controles de cuatro variables de 26 antes de cambiar unidades y la identificación posterior del paisaje. Este dictamen es local a los enlaces indicados.

## 1. Alcance cuantitativo del perfil

Trabajo con compactos de precios deterministas $K\Subset\operatorname{int}K_1\Subset\operatorname{int}K_2\Subset I$ y ampliaciones interiores adicionales si se precisan. Se pueden tomar intervalos. Las constantes son locales y sirven para sucesiones deterministas de precios. Los relojes de filas distintas son Poisson independientes de tasa uno, con cobros en $(a,b]$. A un tiempo determinista la ley ordinaria $\mu_r$ de $\eta_i=h_{i-1}-h_i$ tiene media $r$, flujo $j=v(r)$ y es independiente del futuro. Uso 01, líneas 5–22 y 33–39, 03, líneas 12–28 y 62–69, y 06, líneas 198–204. En este punto $v'$ y $-G'$ son homeomorfismos inversos estrictamente crecientes, $0<c=v'(r)<1$, sin invocar segunda derivada.

### Del área al test de una lista creciente

En 17, líneas 3–16 y 73–106, 49, líneas 3–12, 50, líneas 69–79 y 51, líneas 4–52, la medida de área de la pareja $a<b$ es $I_{ab}\,d\lambda/M_D$, $D=b-a$. El fondo de $\lambda$ es ordinario sin las inserciones de prueba, con integración del tiempo negativo y conteo de la fila. Llamo $\nu$ a esta ley trasladada. La etiqueta $Z_*=B_{ab}/(2I_{ab})$ toma valores en $[0,1]$ en $\nu$, con media $j/(2M_D)$ y $j/2\le M_D\le C$. La comparación entre $n$ y $n'\in[n,2n]$ da en $n=2^k$ el error sumable $C e^{-d k^{1/5}}$. Reservando medio exponente para la suma, y comparando los pasos intermedios con su extremo inferior, resulta
$$
  |M_n-M_\infty|\le C e^{-d' L_n},\qquad
  L_n=(\log(2+n))^{1/5},\qquad
  0<j/c\le\chi=2M_\infty/c\le C_K .
$$
Hasta aquí $\chi$ se define por contactos.

Para 52, líneas 23–37, intenté aplicar sólo la segunda cota de 49, líneas 7–12. Ese enunciado admite un número fijo de posiciones y no justifica el paso. En cambio, si $n^{4/5}\le D\le C_A n$, todas las filas distintas de la lista, tras la traslación, caben en $[-D^2,D^2]$ para $n$ grande. En la prueba de 51, líneas 12–27, aumentar el radio polinómico de los conos sigue dejando una unión polinómica. Se aumenta el orden fijo del momento de los incrementos entre cortes antes de esa unión. La implicación al cambiar los tiempos de la marca sigue válida para toda la lista a la vez. El cono hacia el corte superior no cambia y el incremento no centrado entre cortes sólo puede crecer. En el éxito del test exterior, reanclando en el mismo corte anterior, el error por altura es $\le D^{9/20}$. El número de argumentos repetidos no afecta el evento. Así, para un test invariante $F$ con costos individuales $L_i$ y su aproximante exterior $\widehat F$,
$$
 \mathbb E_\nu|F-\widehat F|
 \le C\|F\|_\infty e^{-d\sqrt{\log D}}+D^{9/20}\sum_i L_i .
$$
Es suficiente condicionar en el dato inicial para el producto con $\widehat F$. Por (Etiqueta-inicial), el valor absoluto de $\operatorname{Cov}_\nu(Z_*,F)$ queda acotado por el lado derecho anterior más $C\|F\|_\infty e^{-d L_D}$. Por (Unidad),
$$
 |j(\mathbb E_\nu F-\mathbb EF)|
 \le C\sum_i L_i +2M_D|\operatorname{Cov}_\nu(Z_*,F)|.
$$
Esa desigualdad se aplica a la lista finita de cada tamaño ya fijado. Se retira el horizonte antes de cambiar el tamaño. Como $j\ge1$, $L_D\ge d L_n$ y $(1+D^{9/20})/\sqrt n=O_A(n^{-1/20})$, se obtiene (Lista-perfil) con el costo $\|F\|_\infty+\sqrt n\sum_i L_i$ al volver a $I_{ab}\,d\lambda$ y sustituir $M_D$ por $M_\infty$.

### Signo, escala y dimensión en el paso normal

En 29, líneas 34–47 y 65–89, y 52, líneas 41–111, sea $\ell=\lfloor n^\delta\rfloor$,
$\max\{4/5,1/[2(1-\Theta)]\}<\delta<1$ y $0<\epsilon<1/2-\Theta$. Por 22, líneas 36–45, $\Theta<1/2$. Se desplaza el grupo final $J$ de ventanas $A_i=(a_i,a_i+\ell]$. Si $Y(A)=\sum_{k\in A}(\eta_k-r)$, el cambio de cada media normalizada desplazada es
$$
 \Delta Q_i=-\frac{Y(A_i+1)}{\ell\sqrt n}.
$$
Cambiar $A_i+1$ por $A_i$ en el término lineal cuesta $O(D_G\sqrt n/\ell)$ tras multiplicar por $cn$. El segundo orden de Taylor cuesta $O(D_G/\ell)$ por Cauchy–Schwarz y (Difusivo). Aquí $D_G$ suma el supremo y las normas supremo de todas las derivadas hasta orden tres. En (Campo-finito) se usa $\phi=\partial_iG$. Las potencias dominantes en el resto son $n^{1/2-\delta(1-\Theta)}$ y $n^{\delta(\Theta-1/2+\epsilon)}$, ambas decrecientes. Al factorizar $\partial_{ij}G(Q)$ en cada pareja larga, el costo Lipschitz total en las alturas es a lo sumo $n^{-1/2}\sum_h\|\partial_{ijh}G\|_\infty$. Aun con ventanas idénticas hay a lo sumo $C\ell n^{4/5}$ parejas cortas de las $\ell^2$, tratadas por (Masas). Se suma contra $D_G$, sin un factor adicional por dimensión.

Si el hueco abierto es $\ge\ell$, los términos internos de $J$ se anulan por antisimetría y para $i\in J$, $j\notin J$ el signo es $-1$. Por $\sum_j\partial_{ij}G=0$, el término que queda en el incremento de la esperanza es $+(M_\infty/(cn))\mathbb E\partial_J^2 G$. Coincide con Taylor para un normal común de varianza $\chi/n$ en $J$, con resto $O(D_G n^{-3/2})$. Un paso de hueco corto cuesta $C D_G/n$. Desde todas las posiciones en la menor se dan $O_A(n)$ pasos y a lo sumo $m\ell$ cortos. Promediar el test por los incrementos normales posteriores conserva la invariancia y contrae $D_G$. El valor inicial común desaparece. La suma telescópica da (Lista-normal) con error $C_A D_G(e^{-d_A L_n}+m\ell/n)$ para incrementos ordenados, incluso cruzando cero o con posiciones repetidas.

### Una tasa sobre el intervalo fijo

En 53, líneas 4–20, la malla contiene el cero y cubre $[-A,A]$ desde fuera con $m=O_A(P)$ nodos de la red, $P=\lceil e^{\omega L_n}\rceil$. En cada nivel diádico $k$, por 16, líneas 63–68, la octava norma del máximo de incrementos vecinos multiplicado por $2^{k/4}$ cuesta $O_A(2^{-k/8})$ también en la ley gaussiana. Interpolar cuesta $C_A P^{-1/4}$. Restar el valor del nodo cero da un test invariante de constante dos y pasar de nodos a medias cuesta $C_A P\sqrt{\ell/n}$. Suavizar con gaussianas independientes de desviación $P^{-2}$ cuesta $O_A(P^{-1})$. Cada derivada de orden $e\le3$, aun repetida, cuesta $C_eP^{2e}$ por la norma integral de la derivada del núcleo. Así $D_G\le C_A P^9$. Los errores restantes $P^9e^{-d_A L_n}$ y $P^{10}\ell/n$ admiten tasa $C_A e^{-d_A' L_n}$ tomando $9\omega<d_A/2$. Esto verifica (Perfil-normal) para tests acotados por uno y de constante uno en supremo.

En 53, líneas 24–49, $B_n^r(1)=-(h_0-h_n-nr)/\sqrt n$ está centrada. El cuadrado truncado a altura $U^2$ cuesta $U^2$ en el test para $U\ge2$, con error de corte $O(U^{-2})$ por las cuartas normas. Tomar $U=2e^{d L_n/4}$ identifica la varianza por sitio con $\chi$ en el límite y conserva una tasa del mismo tipo. En el acoplamiento ordenado de dos precios, la diferencia de las variables centradas anteriores cuesta $\le2\sqrt n|r-s|$ en primera norma y $O(1)$ en cuarta. La segunda interpolada usa peso $1/3$ en la primera. Cauchy–Schwarz al restar los cuadrados y $n=\lceil |r-s|^{-1}\rceil$ dan el módulo de la varianza. De aquí y del ajuste de 16 se sigue (IB) ordinario para precios deterministas convergentes, con momentos de funcionales de crecimiento polinómico en un compacto por (Difusivo). En el paso siguiente se usan la tasa de la ley del perfil en $[-1,1]$ y el módulo de $\chi$. La mera convergencia débil de (IB) no da el error que se dividirá por el cuadrado de un paso decreciente.

## 2. Una sola semilla para todos los pasos

En 54, líneas 7–35, pongo $B=\sqrt n$, $H=1/B$, $t=n/w_H(r)$, $m=\lfloor ct\rfloor$, $r_z=r+Hz$, $c_z=v'(r_z)$ y $|z|\le1$. Distingo este paso $H$ del premio $H_{0,t}$. Para cada $z$ uso una entrada ordinaria de precio $r_z$ anclada en cero e independiente de la losa. Las expectativas se calculan separadamente, con la misma ley de los relojes para todos los precios. Sea
$$
 A_i=\frac{H_{0,t}(i,m)+r(m-i)-tv(r)}B,\qquad
 X(z)=\max_i\{A_i+B_n^{r_z}(i/n)-zi/n\}.
$$
El máximo se toma con valor $-\infty$ sin acceso y siempre se puede permanecer en $m$. Por 16, líneas 63–66, tras multiplicar por $B$ los términos de $i$ se cancelan exactamente. La altura final media es $tv(r_z)-r_zm$, de modo que
$$
 \mathbb E X(z)=Q(z)+z(ct-m)/n,\qquad
 Q(z)=\frac{v(r_z)-v(r)-cHz}{H w_H(r)} .
$$
El signo del término de redondeo se invierte al despejar $Q$, y dicho término es afín. La duración y el destino permanecen fijos incluso al evaluar $Q(-z)$.

Por monotonía de la velocidad, $0\le Q(z)\le1$ y $t|c_z-c|\le n$. El desplazamiento $i_z=m-\lfloor c_z t\rfloor$ tiene módulo $\le n+1$. Por 22, líneas 5–26 y 31–52, $B_t(r_z)\asymp B$. En detalle, $w_H(r_z)\asymp w_H(r)$ por inclusión en el doble radio en ambos centros y (Radios), luego $t_{r_z}(B)\asymp t$ y se invierte con (Reloj). El tránsito de 18, líneas 3–12, trasladado a $i_z$, cuesta $C_p B$ en norma $p$, y el incremento centrado inicial entre cero e $i_z$ cuesta $C_p\sqrt{|i_z|}$. Por la triangular y el confinamiento de 22, línea 52, resulta
$$
 \sup_{|z|\le1}\|X(z)\|_p\le C_p,\qquad
 \sup_{|z|\le1}\mathbb P\{\exists\text{ óptimo con }|i|>nL\}\le C_p L^{-p}
$$
para $L$ grande y todo orden fijo. En la segunda cota se resta primero la distancia al centro desplazado y se aplica el confinamiento a un múltiplo pequeño fijo de $L$. El supremo está fuera de la probabilidad.

En 54, líneas 40–73, $F$ restringe a $|i|\le nL$ y agrega el valor constante $-L$. Si el máximo libre $X(z)$ cae por debajo de $-L$, o el confinamiento falla, la diferencia en módulo es $\le|X(z)|+L$. Fuera de la unión es cero. Tomar momentos y costos de fallo de orden suficientemente grande da error medio $\le C_pL^{-p}$ para cada $p$. La opción $-L$ cubre incluso una ventana sin acceso. Sustituir $H_{0,t}$ por $H^+_{0,t}$ en el máximo libre invalidaría la identidad de media. La finitud del término independiente de la entrada se sigue de 25, líneas 3–9, hacia una salida fija, o de la cota más breve de §7.

Condiciono en la losa y considero
$$
 {\cal T}_z(U)=F\big(\sqrt L\,U(\cdot/L)-z\,\mathrm{id}\big)-F(-z\,\mathrm{id}).
$$
En $C([-1,1])$ su constante es $\le\sqrt L$ y su módulo $\le\sqrt L\|U\|_\infty$, independientemente de los premios. La identidad de mallas $B_n^{r_z}(y)=\sqrt L\,B_{nL}^{r_z}(y/L)$ es exacta por $L$ entero y la interpolación lineal. Para el browniano es en ley. Truncar el test en $\pm L^2$ cuesta a cada lado $C_q L^{2-3q/2}$ por los momentos de los supremos, usando $q$ grande. En el semieje negativo se puede trasladar el extremo izquierdo a cero y pagar dos máximos de sumas parciales por el ancla. El cambio de ley para el test truncado cuesta $C L^2 e^{-d_1 L_{nL}}$ al precio $r_z$, usando independencia y **sólo** $A=1$ en 53. El mismo browniano para el cambio de coeficiente da error $C\sqrt L e^{-d_2 L_n}$ por el piso y el módulo de $\chi$, pues $|r_z-r|\le n^{-1/2}$. Así, con $f(z)=\mathbb E F(\sqrt{\chi(r)}\,\mathcal B-z\,\mathrm{id})$,
$$
 \sup_{|z|\le1}|Q(z)-f(z)|
 \le C_pL^{-p}+CL^2 e^{-d_1L_n}+C\sqrt L e^{-d_2L_n}+n^{-1}.
$$
Elijo $0<d_*<\min(d_1,d_2)/2$, luego $0<\alpha_0<d_*/4$, $L=\lceil e^{\alpha_0 L_n}\rceil$ y finalmente $p>d_*/\alpha_0$. El resultado es $C_{\alpha_0}e^{-d_* L_n}$. La constante sí puede crecer al reducir $\alpha_0$. El exponente $d_*$ queda fijo antes de esa elección. Toda la función $f$ usa un solo coeficiente gaussiano y una sola ley de $A_i$.

## 3. La curvatura de una mezcla y el error relativo

En 54, líneas 78–109, $Z=\sqrt{\chi(r)}\,\mathcal B$ es bilateral con ramas independientes y $N=(Z(L)-Z(-L))/(2L)$. Para $y<0$ la covarianza con $Z(-L)$ es $\chi(r)|y|$, con signo negativo al restar. Así en ambas ramas $\operatorname{Cov}(Z(y),N)=y/V$, $\operatorname{Var}(N)=1/V$, $V=2L/\chi(r)$. La independencia de $N$ y $Z_0=Z-\mathrm{id}\,N$ se comprueba en listas finitas gaussianas y se extiende a la trayectoria continua. Los relojes son independientes de ambos.

La opción constante del recorte conserva la convexidad y la cota $L$ para la constante de Lipschitz de $\phi(z)=\mathbb E F(Z_0-z\,\mathrm{id})$. Su segunda derivada distribucional es la medida de Stieltjes $\mu$ de la derivada derecha, con masa $\le2L$. La convolución en la variable de precio da $f=\phi*G_V$, $g=f''=\mu*G_V$, donde $G_V$ es la densidad de varianza $1/V$. La primera derivación admite dominación por $L$ y la segunda se obtiene promediando la función de distribución de $\mu$ contra el núcleo. No se requiere unicidad de ganadores ni derivar $X(z)$.

Probé como caso adverso una masa situada toda a distancia mucho mayor que $L$. El cociente de dos núcleos puede ser arbitrariamente grande en esa región. En $|u|\le L$ y $|x|\le z_0\le L^{-2}$, en cambio,
$$
 \left|\log\frac{G_V(x-u)}{G_V(-u)}\right|
 =|Vxu-Vx^2/2|\le C L^2 z_0.
$$
El exponente está acotado, de modo que el error relativo cuesta $C L^2z_0$. Multiplicar por la medida positiva da ese factor por $g(0)$. Para $|u|>L$, $L\ge2$, las dos integrales suman a lo sumo $C L^{3/2}e^{-dL^3}$ por la masa total. De ahí
$$
 \sup_{|x|\le z_0}|g(x)-g(0)|
 \le C L^2 z_0 g(0)+C'e^{-d'L^3}.
$$
La cola se paga en valor absoluto. Aún no se divide por $g(0)$.

## 4. Escalas, signo y convergencia de las diferencias

En 55, líneas 4–38, la primera derivada continua y (Radios) de 22 bastan para
$$
 A_z=D_z^2 Q(0)
 =\frac{\int_0^{Hz}w_s(r)\,ds}{H w_H(r)z^2}
 =\frac H{w_H(r)}D_{Hz}^2 v(r)
 \asymp\frac{w_{Hz}(r)}{z w_H(r)}\ge d z^{\beta-1}\qquad(0<z\le1).
$$
En la mitad superior de la integral, $w_s\ge w_{Hz}/(C2^\beta)$ y en todo el intervalo $w_s\le w_{Hz}$. La última desigualdad usa $w_H/w_{Hz}\le C z^{-\beta}$. Estos dos usos de la misma cota superior permiten $\beta$ arbitrariamente grande y finito.

Para $R=(\log(1/h))^{1/5}$ y $0<b_*<d_*/[2(\beta+1)]$, tomo $n=\lfloor h^{-2}e^{-2b_*R}\rfloor$, $z_0=h\sqrt n$. Entonces $\log n=2\log(1/h)-2b_*R+o(1)$ y $z_0=e^{-b_*R}(1+o(1))$. Para $h$ pequeño, $R\le L_n\le2R$. Con $0<\alpha_0<\min(d_*/4,b_*/8)$ resulta $L^2 z_0\le C e^{-b_* R/2}$. Todos los redondeos son independientes de $r$.

Las diferencias segundas $D_z^2 f(0)$ promedian $g$ con densidad $(z-|x|)^+/z^2$ de masa uno. En $z_0/2\le z\le z_0$, para $D_*=g(0)$, los dos errores de §§2–3 dan
$$
 |A_z-D_*|\le 4 C_{\alpha_0}z^{-2} e^{-d_* L_n}
       +C'e^{-d'L^3}+ C L^2 z_0 D_* .
$$
Al dividir **sólo los dos primeros sumandos** por $A_z$, sus cotas son $C e^{[-d_*+(\beta+1)b_*]R}$ y $C e^{(\beta-1)b_*R-d'e^{3\alpha_0 R}}$. Para $\eta=C e^{-dR}<1/2$ queda $|A_z-D_*|\le\eta(A_z+D_*)$. Por $A_z>0$, esto obliga a $D_*>0$ y encierra $A_z/D_*$ entre $(1-\eta)/(1+\eta)$ y su inverso. El mismo $D_*$ y el factor $H/w_H(r)$ se cancelan entre $z=s/H$ y $z_0=h/H$. Se obtiene, localmente uniforme,
$$
 \sup_{r\in K,\ h/2\le s\le h}
 |\log D_s^2v(r)-\log D_h^2v(r)|\le C e^{-dR}.
$$

En 55, líneas 43–83, para $h_0$ bastante pequeño $\log D_{h_0}^2v$ es continua y acotada en $K$ por primera derivada estrictamente creciente. La serie desde cualquier $h\le h_0$ tiene cola $\le C e^{-d R/2}$ al separar la mitad del exponente para sumar en el índice diádico. La comparación en el intervalo entero entre dos pasos consecutivos identifica un único límite continuo de los logaritmos para todos los pasos. Exponenciar conserva la tasa, con límite $\lambda$ de mínimo positivo y máximo finito en $K$.

La convergencia de las diferencias centradas en un punto aislado no garantiza la derivada segunda. En un compacto $[x,y]\Subset I$, $h=(y-x)/m$, se tiene exactamente
$$
 h\sum_{i=1}^{m-1}D_h^2v(x+ih)
 =\frac{v(y)-v(y-h)}h-\frac{v(x+h)-v(x)}h .
$$
El error al reemplazar las diferencias por $\lambda$ es $\le(y-x)\sup_K|D_h^2v-\lambda|$. Por suma de Riemann queda $\int_x^y\lambda=v'(y)-v'(x)$ y por continuidad $v''=\lambda$. La inversa da $G''(v'(r))=-1/\lambda(r)$. Integrar en la envolvente convexa del compacto prueba (CU) por primera vez en esta ruta. Recién ahora $|\partial_r D_h^2v|\le2C_K/h$ en una ampliación. Tomando $h=\sqrt{|r-s|}$ se conserva el módulo $C\exp[-d(\log(2+|r-s|^{-1}))^{1/5}]$. Es de Dini por integración con $u=\log(1/|r-s|)$. La inversa tiene constante de Lipschitz acotada localmente y el recíproco se toma con piso positivo, por lo que el mismo tipo de módulo pasa a $G''$.

## 5. Conversión del reloj y del campo completo

**Unidades.** En 61, líneas 5–11, (CU) en el intervalo ampliado da $2k h\le w_h(r)\le2C h$. Por 22, líneas 31–45, el umbral a partir del cual rige la igualdad del reloj es uniforme. Entonces $B_T^3\asymp T$, $R_T=B_T^2$ y, sólo una vez probado el segundo orden continuo,
$$
 B_T^3/T=B_T w_{1/B_T}(r)
 =\int_{-1}^1 v''(r+u/B_T)\,du\ \longrightarrow\ 2v''(r)
$$
uniformemente. Por debajo del umbral se mantiene un piso constante para $B_T$, lo que autoriza $1+T$ en (Unidades).

**Momentos.** En 61, líneas 13–48, el tránsito y los dos puntos se toman en la misma evolución. Para $Y_z(i,s)=h_i^z(s)+zi-sv(z)$ se descompone la diferencia atravesando $i+\lfloor c_z w\rfloor$ a tiempo $s+w$. Por 16 y 22 queda $C_p[(1+w)^{1/3}+\sqrt{1+|j-i-c_zw|}]$ en norma $p$. Es una cota para fechas y sitios deterministas. En (Origen-E) se toma el supremo de los orígenes ganadores para **una** llegada determinista y se integra la cola $C_q l^{-q}$ de 22, línea 52, con $q>p$. El redondeo del centro cuesta a lo sumo una fila. En (Puente-E), en cambio, el máximo sobre ambas ventanas viene dentro de la norma de 23, líneas 3–11 y 53–72. Basta ampliar su radio por un factor fijo pues $T^{2/3}/R_T$ está acotado para $T\ge1$. Se toma $D\ge1$ y se permiten traslaciones deterministas comunes por un entero. $H^+$ reemplaza a $H$ antes del centrado.

**Campos.** En 61, líneas 52–67, para unidades positivas con cotas bilaterales, escribo
$$
 \gamma_T=B_T/(a_T T^{1/3}),\qquad \delta_T=b_TT^{2/3}/R_T .
$$
En el campo con piso vale exactamente $A_T^+(x,s;y,t)=\gamma_T U_T^+(\delta_T x,s;\delta_T y,t)$, y también en el crudo conservando $-\infty$. Los pisos de fila coinciden. Para $T\ge1$ los factores y sus inversas están acotados. La imagen de un compacto interior está en otro fijo. De 26, líneas 12–29 y 54–67, el costo de acceso se conserva exponencial. En cada celda de la nueva malla de paso $\lambda_T=2^{-\lfloor(\log_2T)/10\rfloor}$ se usa el módulo de la antigua a radio $(1\vee\delta_T)\lambda_T$. Los vértices están dentro de una ampliación interior para $T$ grande. Los pesos multilineales son convexos y coinciden desde las dos celdas sobre la cara común. En el fallo del módulo, Hölder con la norma doble del supremo y un orden de probabilidad tan grande como se necesite da junto al éxito
$$
 \left\|\sup_C|\widetilde A_T-A_T^+|\right\|_p
 \le C_{C,p}\lambda_T^{\theta/8}\le C'_{C,p}T^{-\theta/80}.
$$
No se traslada la identidad cruda a dos interpolaciones de mallas distintas. El ajuste sigue del módulo en cada radio fijo y la aproximación en una exhaustión numerable. La tasa en norma sería falsa para el crudo con $-\infty$. Para una pareja con desplazamiento positivo la ausencia de anillos de la fila final tiene probabilidad positiva a todo tiempo finito, dando distancia infinita. La aproximación de ese crudo vale en probabilidad.

En 26, líneas 70–88, la traslación común por $(a,b)$ en las nuevas coordenadas pide trasladar los relojes por $Tb$ y las filas por $\lfloor cTb+b_T T^{2/3}a\rfloor$. El error de una fila desaparece por el módulo. La independencia para intervalos de interiores disjuntos se verifica en listas finitas de crudos deterministas usando $(Ts,Tt]$, y pasa a restricciones continuas por densidad numerable. Una interpolación finita que lee tiempos a ambos lados de un corte no tiene por qué preservar esa independencia. Al componer sólo con $H$, la fila $\lfloor cTu+b_TT^{2/3}z\rfloor$ recorre todos los enteros y los centrados se suman exactamente. El descuento global de 24, líneas 7–19, y 26, líneas 79–86, se transforma en $\gamma_T V_T-d\gamma_T\delta_T|z|$, con pendiente separada de cero. El competidor $z=0$ es accesible y acotado inferiormente en probabilidad sobre cada compacto exterior. Se restringe a $|z|\le M$ con una excepción uniforme arbitrariamente pequeña, se pasa al máximo continuo restringido y se agota el eje. El mayorante penalizado pasa al límite primero en $M$ fijo por Portmanteau en abiertos, con cola uniforme, luego en $M$ creciente. Esto da existencia del máximo, la identidad simultánea y su extensión a todos los cortes mediante compactos numerables. No se requiere convergencia de $\gamma_T,\delta_T$.

Para 74, líneas 5–26, ya se puede elegir $a_T=\sigma$, $b_T=\tau$, pues $\sigma^3=v''\chi^2/2$ y $\tau=2\sigma^2/\chi$ tienen las cotas necesarias. Dan $\chi\tau/\sigma^2=2$ y $\tau^2/(2\sigma v'')=1$. Con estas mismas unidades para $S=dT$ y $T$ a precio común, la relación cruda al cambiar de escala es exacta para cada $d>0$ fijo. Esto no presupone autosimilitud ni identifica la ley.

## 6. Ruta alternativa si se concede (CU)

En 61, líneas 69–79, concedo solamente $k(s-r)\le v'(s)-v'(r)\le C(s-r)$ para $r<s$ en las ampliaciones, con los demás insumos de primer orden. Conviene distinguir dos sustituciones.

1. Cada intervalo de longitud $h$ tiene masa entre $kh$ y $Ch$ para $dv'$. Así $w_{2h}/w_h\le2C/k$, las mitades adyacentes son comparables y (Radios) vale debilitando a cualesquiera $0<\alpha<1<\beta$. En 22, líneas 5–26, esto reemplaza exactamente la conclusión de duplicación usada allí. En 27, línea 54, si se lo usa, $w_{a_l/2}/w_{a_l}\ge k/(2C)$ permite elegir $L\ge16C/k$ para duplicar $N_l$, y el hueco entre velocidades adyacentes es al menos $k a_l/2\ge k w_l/(4C)$. La cota de celda en 22, líneas 57–72, repite el corte de 21, línea 24, usando $Tw_{1/B}\le B^2$, (Franja) y (Local-exacto). No se deduce (Precio-lejano) de las secantes. El control de perfil de §1 todavía requiere los lemas de contacto y factorización.
2. Para la media, tomo $t=n^{3/2}$ y $Q(z)=[v(r_z)-v(r)-cHz]/H^2$. Entonces $t/B=H^{-2}$, el redondeo es el mismo, $kz^2/2\le Q(z)\le Cz^2/2$ por integración y $|i_z|\le Cn+1$. No se requiere $B_t^3/t\to2v''$. En la vía directa, (Momentos-E) sigue de 19, líneas 100–111, y 16. (Origen-E) y (Puente-E) están en 60, líneas 81–117. En particular, (Tramo) de 60, líneas 24–71, aplicado en el eje de la llegada, da una penalización lineal en $|i-i_z|/n$ que domina el crecimiento de los incrementos centrados de la entrada de potencia $3/4$ en ese radio. El máximo total tiene todas las normas por (Momentos-E), por lo que los orígenes quedan acotados por un polinomio de los controles. Esto verifica el alcance requerido de K04. El radio de K05 debe tomarse fijo. Sólo se necesita finitud de la constante restada en el test, que también sigue de §7.

Hay una comprobación directa de los controles de §2 en ambas rutas. Aplico 19, líneas 100–109, **centrando en $r_z$** y con unidad $B'=A B$ para un número fijo $A$ grande. En la ruta sin (CU), $w_{1/B'}(r_z)\le w_{2H}(r)\le C w_H(r)$ y $t=n/w_H$. En la ruta con (CU), $w_{1/B'}(r_z)\le2C H/A$ y $t=n^{3/2}$. En ambas $t w_{1/B'}(r_z)\le(B')^2$ si $A$ es suficientemente grande. El precio consultado coincide con el centro, por lo que no se viola la restricción de un cuarto del paso de (Escala-propia). Este argumento, también advertido en [N164, línea 21](diferencias.md), evita usar U01–U04 o K04–K05 para recuperar la curvatura al conceder las secantes. Estos controles siguen siendo pertinentes para el campo.

Repitiendo el cambio gaussiano se mantiene (Suavizar). En esta normalización $D_z^2Q(0)=D_{Hz}^2v(r)$. La masa $\le2L$ y $\|G'_V\|_\infty=V/\sqrt{2\pi e}$ dan $\|f'''\|_\infty\le C L^2$. Basta en la octava
$$
 |D_{Hz}^2v(r)-f''(0)|\le4 C_{\alpha_0} z^{-2}e^{-d_*L_n}+C L^2z_0 .
$$
Elijo $2b_*<d_*$ y $0<\alpha_0<\min(d_*/4,b_*/8)$. Los dos errores son sumables en las escalas diádicas de $h$ por las cuentas de §4. La comparación es aditiva y cada $D_h^2v$ está entre $k$ y $C$ por integración de $2k s\le w_s\le2Cs$. De ahí el mínimo positivo del límite y el mismo telescopio de secantes. Una mera concesión de (CU) no daría Taylor de segundo orden en toda pendiente. Por ejemplo $v(x)=c_0 x+x^2/2+(x^+)^2/2$ cerca de cero tiene $0<v'<1$ para un intervalo suficientemente pequeño si $0<c_0<1$. Las secantes de $v'$ están entre uno y dos, pero las derivadas laterales de $v'$ en cero difieren. No se trata de una forma de OSBD.

## 7. Dos variantes candidatas para revisión independiente

### 7.1. Integrabilidad del máximo por la entrada ordinaria

En 54, línea 59, el enunciado de cola exponencial citado sí se sigue de (Exceso-total) a una celda de llegada fija. Para (Suavizar) cabe retirar esa dependencia directa, tanto allí como en 61, línea 73, donde (Puente-E) sólo tiene constantes para un radio fijo. Sea $\mathcal F$ la información de los relojes de la losa. En cada fila $i$ la entrada centrada a $r_z$ tiene media condicional cero. Por la desigualdad variacional hacia ese $i$ en el evento $\mathcal F$-medible de acceso,
$$
 \sup_i (A_i-z i/n)\le \mathbb E[X(z)\mid\mathcal F]\quad\text{c.s.}
$$
Basta la intersección numerable para un $z$ determinista. El supremo incluye la vertical desde $m$. Por Jensen condicional,
$$
 \|(\sup_i(A_i-z i/n))^+\|_p\le\|X(z)\|_p,\qquad
 \|F(-z\,\mathrm{id})\|_p\le L+\|X(z)\|_p .
$$
Así se tiene finitud en toda ventana creciente, con una cota explícita sin invocar uniformidad en el radio de puentes. Para todo $z$ real fuera de $[-1,1]$ basta la cota a cero y la constante Lipschitz $L$. Sólo se ha retirado una dependencia directa de este cálculo. Esto no elimina el uso indirecto de excesos en la construcción previa del perfil.

### 7.2. Cambio de centro en la mezcla sin separar colas

Con $g=f''$ de §3 y $M=2L\sqrt{V/(2\pi)}$, si $g(x)>0$ defino la probabilidad
$$
 \rho_x(du)=G_V(x-u)\mu(du)/g(x).
$$
Por cancelación del factor gaussiano y Jensen,
$$
 \frac V2\,\mathbb E_{\rho_x}(u-x)^2
 \le \log \mathbb E_{\rho_x}e^{V(u-x)^2/2}
 \le \log(M/g(x)).
$$
Para $\Delta=y-x$ resulta
$$
 \log\frac{g(y)}{g(x)}
 =-\frac V2\Delta^2+\log\mathbb E_{\rho_x}e^{V\Delta(u-x)}
 \ge -\frac V2\Delta^2-|\Delta|\sqrt{2V\log(M/g(x))}.
$$
La primera cota garantiza integrabilidad. La última usa Jensen y Cauchy–Schwarz. Si ambos valores están por encima de $m_0>0$, intercambio $x,y$ y obtengo
$$
 |\log g(y)-\log g(x)|
 \le V\Delta^2/2+|\Delta|\sqrt{2V\log(M/m_0)} .
$$

Sea $E=\sup_{|z|\le1}|Q(z)-f(z)|$. Para $z_0/2\le z\le z_0\le1$, (Piso-relativo) y el error $4E/z^2$ implican
$$
 D_z^2 f(0)\ge A_z/2\ge d_0 z_0^{\beta-1}
 \quad\text{si}\quad E z_0^{-(\beta+1)}\le c'
$$
con $d_0>0$ local y $c'>0$ fijo suficientemente pequeño. Por la fórmula triangular y continuidad existe $x_z\in[-z,z]$ tal que $g(x_z)=D_z^2 f(0)$. Esto excluye la mezcla nula antes de cualquier división y da un piso en **los puntos que se comparan**. No se pide un piso a priori en cero. Para $x_z,x_{z_0}$ la distancia es $\le2z_0$. Como $M\le C L^{3/2}$ y el error relativo entre $A_z$ y $D_z^2f(0)$ es $\le C E z_0^{-(\beta+1)}$, se obtiene
$$
 \sup_{z_0/2\le z\le z_0}|\log A_z-\log A_{z_0}|
 \le C\left[
 E z_0^{-(\beta+1)}
 +L z_0^2
 +z_0\sqrt{L(1+\log L+|\log z_0|)}
 \right].
$$
Esta vía permite $z_0$ mayor que $L^{-2}$ y cubre también medidas concentradas lejos del origen. Con los parámetros de 55 reproduce la tasa de (Comparación-relativa).

**Consecuencia para el orden de momentos.** Una vez dados (Perfil-normal), el módulo y las cotas bilaterales de $\chi$, la identidad de media y (Piso-relativo), basta para este último tramo un orden fijo
$$
 q>(\beta+3)/2
$$
en las normas de $X(z)$ y del supremo del perfil en $[-1,1]$, junto con la cola $C_qL^{-q}$ de la falta de confinamiento de §2. Como $\beta>1$, se tiene $q>2$. El primer recorte cuesta $C L^{1-q}$ por Hölder con exponente $q$ y Markov en $\{X<-L\}$. El segundo cuesta $C L^{2-3q/2}\le C L^{1-q}$. Para algún $d>0$ fijo,
$$
 E\le C[L^{1-q}+L^2 e^{-d L_n}+n^{-1}].
$$
Fijo $1/2<\nu<(q-1)/(\beta+1)$, tomo $a>0$ pequeño tal que $a(2+\nu(\beta+1))<d$ y pongo $b=a\nu$, $R=(\log(1/h))^{1/5}$. Elijo $n=\lfloor h^{-2}e^{-2bR}\rfloor$, $L=\lceil e^{aR}\rceil$ y $z_0=h\sqrt n$. Como $L_n\ge R$ para $h$ pequeño, al multiplicar el error por $z_0^{-(\beta+1)}$ las dos primeras tasas tienen exponentes
$$
 -a(q-1)+b(\beta+1)<0,\qquad -d+2a+b(\beta+1)<0
$$
en unidades de $R$, y el redondeo $n^{-1}$ es aún menor. Los otros términos de la comparación son $O(e^{-(2b-a)R}+\sqrt{1+R}\,e^{-(b-a/2)R})$. Todos dan una cota $C e^{-d'R}$ con $d'>0$, sumable como en §4. Esto reduce el orden necesario en la transferencia final. No da por sí solo una reducción del orden en las pruebas de los insumos ni afirma optimalidad del umbral.

## 8. Contraste posterior, límites y versiones

Contrasté las cuentas con [N150, líneas 3–91](browniano.md), [N154, líneas 5–137](cocientes.md), [N160, líneas 7–50](ensamblado.md), [N164, líneas 7–45 y 106–110](diferencias.md), [N040, líneas 150–201](curvatura.md) y [V003, líneas 204–235](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md). Coinciden sobre los signos, la necesidad del control del exterior y la comparación entre pasos con una sola convolución. La tasa de N145 es más fuerte que la de los textos originales, que usaban potencias inversas del logaritmo. [N163, líneas 3–47](tangentes.md) y [N157, líneas 7–55](../alternativas/tangentes.md) se consultaron para separar la hipótesis cualitativa de la cuantitativa. Ningún resultado de tangentes es premisa de esta lectura.

El cotejo de [N161](../revisadas/61_conversion_v1.md) con [N168](../prueba/61_conversion.md) confirma las precisiones de [O66](../OBJECIONES.md), línea 218, y la incorporación de la prueba de segundo orden bajo (CU). [O64](../OBJECIONES.md), línea 212, indica correctamente el peligro de sumar diferencias absolutas sin piso. En efecto, para $v(x)=c_0 x+|x|^{2+\gamma}$, $\gamma>0$, las diferencias en cero son $2h^\gamma>0$, sus incrementos aditivos diádicos son sumables y sin embargo su límite es cero. La comparación de logaritmos excluye ese comportamiento.

En [DEPENDENCIAS](../DEPENDENCIAS.md) cotejé J51–J57, J59–J64, U01–U04, UC1–UC2, S14, S17–S20 y K01–K05, y en [RUTAS](../RUTAS.md) las líneas 5–10 y 115–121. La sustitución de S17 por UC1 se limita a la duplicación usada en S18, con la misma justificación para B03 si interviene. La aparición de S14 en el control de celdas reutiliza la estimación de franja anterior al argumento de inmovilidad. La vía aditiva no usa J62–J64. La revisión avala las implicaciones que conducen a la conversión y al segundo orden. No certifica por separado la identificación del paisaje, las referencias externas de ese tramo ni la totalidad de las demás dependencias.

### Fuentes consultadas

Fechas locales de modificación en Santiago, UTC−03. SHA-256 calculados sobre los bytes de cada archivo. Los identificadores se verifican contra el inventario para la versión efectivamente leída. Los documentos vivos se identifican por la instantánea tomada durante esta lectura.

| Clave | Archivo | Modificación | SHA-256 |
|---|---|---|---|
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [prueba/03_equilibrio.md](../prueba/03_equilibrio.md) | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N173 | [prueba/06_velocidad.md](../prueba/06_velocidad.md) | 2026-12-14 23:10:56 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| N055 | [prueba/16_difusivo.md](../prueba/16_difusivo.md) | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | [prueba/17_contactos.md](../prueba/17_contactos.md) | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N062 | [prueba/18_franja.md](../prueba/18_franja.md) | 2026-12-14 20:38:10 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N063 | [prueba/19_replicas.md](../prueba/19_replicas.md) | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N067 | [prueba/21_duplicacion.md](../prueba/21_duplicacion.md) | 2026-12-14 20:45:24 | `c5bc3bcceeb6fc6052903e6e9397ee63d6c898f3e56ab23cc87fc09bdce648b8` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [prueba/23_puentes.md](../prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [prueba/25_excesos.md](../prueba/25_excesos.md) | 2026-12-14 20:56:08 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N181 | [prueba/26_cuatro.md](../prueba/26_cuatro.md) | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| N079 | [prueba/27_bernstein.md](../prueba/27_bernstein.md) | 2026-12-14 20:57:47 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N086 | [prueba/29_ventanas.md](../prueba/29_ventanas.md) | 2026-12-14 21:08:21 | `d862fd27913b5f9c2ee6c4e200e4b464d3a3348791b3f7c16da050c59769bbed` |
| N141 | [prueba/49_masas.md](../prueba/49_masas.md) | 2026-12-14 22:24:46 | `4b9bcdcc6c613f54b101b03b781770b6de39805a38b8e9c1236970bdb6b88fca` |
| N148 | [prueba/50_acoplar.md](../prueba/50_acoplar.md) | 2026-12-14 22:32:02 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| N143 | [prueba/51_factorizar.md](../prueba/51_factorizar.md) | 2026-12-14 22:26:10 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| N144 | [prueba/52_abrir.md](../prueba/52_abrir.md) | 2026-12-14 22:30:17 | `da6a27a6cc74151042307a23432ba12936991b6364111b8417c4a0317c387cc3` |
| N145 | [prueba/53_browniano.md](../prueba/53_browniano.md) | 2026-12-14 22:30:50 | `b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47` |
| N149 | [prueba/54_curvatura.md](../prueba/54_curvatura.md) | 2026-12-14 22:34:49 | `0b4bcebb8463b280fb5f0c2c672e8ba449d8e81abb858033cfffd61bc5e3a5e7` |
| N151 | [prueba/55_cocientes.md](../prueba/55_cocientes.md) | 2026-12-14 22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| N001 | [prueba/60_compacidad.md](../prueba/60_compacidad.md) | 2026-12-14 18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| N168 | [prueba/61_conversion.md](../prueba/61_conversion.md) | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| N156 | [prueba/74_osbd.md](../prueba/74_osbd.md) | 2026-12-14 22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| N150 | [lecturas/browniano.md](../lecturas/browniano.md) | 2026-12-14 22:35:09 | `6d142f9c97972021511aa69519df00625a3b4c25ca53d781e4176106ec7c625f` |
| N154 | [lecturas/cocientes.md](../lecturas/cocientes.md) | 2026-12-14 22:43:34 | `6a88110b15df7128bee47f65a28805ede52518ea41268025c69c9bedf1ac9205` |
| N160 | [lecturas/ensamblado.md](../lecturas/ensamblado.md) | 2026-12-14 22:52:12 | `95d70f2bfda0fbe205d7e8fdc8138c3b08b6354e80fbbece1628683bdb570393` |
| N164 | [lecturas/diferencias.md](../lecturas/diferencias.md) | 2026-12-14 22:56:57 | `df09535330b40341352a573d7170439117789f751b7cc9701a6a401bdb4e1b47` |
| N040 | [lecturas/curvatura.md](../lecturas/curvatura.md) | 2026-12-14 19:06:45 | `bb3860563e56af82205834ef83e6a13989e07c9a7217399a8a6454f3acfd26d0` |
| N163 | [lecturas/tangentes.md](../lecturas/tangentes.md) | 2026-12-14 22:54:04 | `e6b1b2a3eb34dbf3a05f15de39ab8a29ded4b8ec7f0face93edfb31a3114fc29` |
| N157 | [alternativas/tangentes.md](../alternativas/tangentes.md) | 2026-12-14 22:48:11 | `02e70f1ce944234f57d3c9cc9d8e4b8680e1e4f466330815b85cc0aa8f3916a6` |
| N161 | [revisadas/61_conversion_v1.md](../revisadas/61_conversion_v1.md) | 2026-12-14 22:43:00 | `4684655f3f909ca6b6975b82ab93f6e4f606a46027a06a36a53a83421027118b` |
| V003 | [CONSOLIDADO_DENSIDAD_FIJA/control/forma.md](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) | 2026-12-14 17:19:15 | `ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d` |
| vivo | [DEPENDENCIAS.md](../DEPENDENCIAS.md) | 2026-12-15 00:06:12 | `4ccdcd08e661a79292ee5e850578ed733b7a765e5aa1628bb9da6243edafffa0` |
| vivo | [RUTAS.md](../RUTAS.md) | 2026-12-15 00:06:12 | `0e7423ac101b313d214ca9bbad039433ff455833602d7eddcaf521f60a30590b` |
| vivo | [OBJECIONES.md](../OBJECIONES.md) | 2026-12-15 00:06:11 | `54758c33dc67784041ae2c629e65d6cacf9928d9befd0d147320e8269500721d` |
