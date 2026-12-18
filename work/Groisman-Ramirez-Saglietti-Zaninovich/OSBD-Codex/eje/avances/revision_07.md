# Revisión adversarial de [07] · Tres brazos

**13 de diciembre de 2026. Dictamen favorable para (B3).** Revisé la versión de [07](07_tres_brazos.md) cuyo SHA256 empieza por 8ccef29692a9. No encontré una implicación inválida en (P3), (C), la suma de la malla ni la reducción de §6 al límite escalar. La potencia $9/8$ basta para los empalmes de [02, §2] y [06, §3]. En §5 de este dictamen compruebo también cómo obtener [34, (TRm), (OC), (SP)] en los rangos necesarios, incluyendo el caso en que el cociente de filas sobre pendiente tiende a cero.

La identidad de tres salidas de [07, §2] proviene de mi [revisión de 02, §8](revision_02.md) y ya fue revisada por separado en [revisión de brazos, §3.1](revision_brazos.md). Mi control independiente se concentra en las partes nuevas. La única entrada de límite que conservo para la estimación de brazos es la tensión escalar de [M, (3.1)]. Se usan además RSK, Greene, la marginalización MTP$_2$ de [M, (E3)] y las identidades finitas indicadas abajo. No cotejé la fuente bibliográfica original del límite escalar.

La ley es la de filas deterministas de Poisson de tasa uno independientes. Uso $S=\sqrt\lambda\,n^{1/3}$, $W=S^2$, $a=\sqrt\delta$, $\Lambda=\log(2+\ell^{2P+4})$, $\lambda\asymp\ell$, $\ell^c\le n\le\ell^P$. La probabilidad de (B3) incluye la elección de extremos dentro de las dos ventanas deterministas. La transferencia a una caja seleccionada usa una recursión posterior. No se puede condicionar la ley de los puentes a la selección de la terna.

## 1. Comprobación de la vía escalar de §6

A tiempo fijo $t\ge n$ escribo $e_n=(\sqrt t+\sqrt n)^2$, $s=\sqrt t\,n^{-1/6}$. La primera partícula estricta es $L(t,n)+n-1$. La escala de [M, (3.1)] dividida por $s$ pertenece a $[1,2^{2/3}]$ y falta una unidad en el centro de la partícula. La tensión uniforme para $t\ge n$ se deduce por contradicción secuencial. La logconcavidad de la masa de esa partícula, si se quiere obtener directamente la cola de [M, Lema 14.13], sale de la prueba de [M, Lema 5.5] conservando todos los cuadrados del Vandermonde y dejando sin sumar la primera coordenada y la traslación. La marginal TP$_2$ es el núcleo de diferencias de la masa buscada. El argumento de cuantiles de 14.13 da la cola exponencial.

**Núcleo y tercer cuantil.** La media del producto de las dos generatrices es $e^{tuv}$. Así $\mathbb E_{\pi_t} P_iP_j={\bf1}_{i=j}t^j/j!$ y el coeficiente líder de $P_j$ es $1/j!$. Por [M, (4.8)] la densidad en configuraciones estrictas es proporcional al cuadrado del determinante de las primeras $n$ funciones ortonormales. Al sumar por Cauchy–Binet sobre subconjuntos, cada configuración se cuenta una vez. El determinante de Gram con pesos $1+f(x)$ da las ocupaciones de uno y dos sitios al extraer coeficientes. De allí la varianza de la cuenta en cualquier conjunto es a lo sumo su media. También $K_n(x,x)\ge K_{n_j}(x,x)$ a $t$ fijo porque las funciones son las mismas.

Para $n_j=n-\lfloor C_4 j n^{1/3}\rfloor$ con $0\le j<20$, la escala al variar $n_j$ entre $n/2$ y $n$ es a lo sumo $2^{1/6}s$. Por eso se puede elegir $C_5$ antes de $C_4$. Las distancias entre centros consecutivos son al menos $(C_4 n^{1/3}-1)(1+\sqrt{t/n})$, y la máxima separación al centro original es a lo sumo $19 C_4 n^{1/3}(1+\sqrt{2t/n})$. Tras elegir $C_4$ grande, los veinte intervalos de radio $C_5s$ son disjuntos y caben en uno de radio $C_6s$. El número medio de partículas de la ley de $n$ en su unión es $\mu_0\ge15$ por monotonía de la diagonal, sin acoplar las veinte leyes. La probabilidad de a lo sumo dos es $\le15/169<1/8$. Se elige asimismo $C_6$ para que la primera partícula exceda $e_n+C_6s$ con probabilidad $\le1/8$. Quedan las tres primeras dentro del intervalo con probabilidad $\ge3/4$.

**Bessel.** Sea $R_p$ el núcleo de adelgazamiento binomial y adición de un Poisson de media $t(1-p)$. La reversibilidad se comprueba con el Poisson común y los dos privados. La composición da $R_uR_v=R_{uv}$ y la esperanza de la generatriz sustituye su argumento por $p$ veces el original. Por tanto, para $A_p=\operatorname{diag}(\sqrt{\pi_t}) R_p\operatorname{diag}(1/\sqrt{\pi_t})$ en $\ell^2$ con medida de conteo, la raíz $A_{\sqrt p}$ es autoadjunta, acotada por uno, y
$$
 \sum_{j<n} p^j\phi_j(x)^2
 =\sum_{j<n}|\langle A_{\sqrt p}\mathbf e_x,\phi_j\rangle|^2
 \le \|A_{\sqrt p}\mathbf e_x\|^2=R_p(x,x).
$$
La dirección es la necesaria. No hay que completar el sistema ortonormal. Para $\theta=n^{-1/3}$ y $p=e^{-\theta}$ se paga $e^{n\theta}$ al retirar los pesos.

Comprobé que la inclinación compensa este factor uniformemente incluso para $t/n\to\infty$. Si $|x-e_n|\le C_6s$, entonces $x\ge t$ para $n$ grande y
$$
 |\sqrt x-\sqrt{e_n}|\le C_6 n^{-1/6},\qquad
 |(\sqrt x-\sqrt t)^2-n|\le 2C_6 n^{1/3}+C_6^2 n^{-1/3}.
$$
Con $q=\sqrt{x/t}$ y $r=1-p$, bajo la inclinación $q^Y$ los sumandos siguen independientes y el de Poisson tiene media $trq\gtrsim t\theta$. La masa en un punto de la suma es $\le C/\sqrt{t\theta}=C/s$. La razón que la multiplica, incluyendo $e^{n\theta}$, tiene logaritmo
$$
 n\theta+x\log(1-r(q-1)/q)+tr(q-1)
 \le n\theta-(\sqrt x-\sqrt t)^2(r+r^2/2).
$$
El resto cuesta $O(1)$ porque $n\theta^3=1$ y $n^{1/3}\theta=1$. Esto prueba $K_n(x,x)\le C/s$.

La cuenta esperada de parejas en el intervalo a distancia entre uno y $d$ es a lo sumo $Csd/s^2$ por la fórmula de dos sitios. Eligiendo $d=\lfloor c's\rfloor$ con $c'$ pequeño, se pierde a lo sumo $1/4$. Con probabilidad al menos $1/2$ las dos brechas superan $d$. Así ambas medias son $\gtrsim s$. El cuantil anterior da además probabilidad al menos $3/4$ de que las dos sean $\le2C_6s$. En el corredor $s\asymp S$. Esto basta tanto para el paso de repulsión cúbica como para la cola superior de las brechas. No se requiere un límite conjunto de líneas.

## 2. Repulsión de dos brechas y módulo

En la prueba de [M, Lema 5.5] aplicada al par de índices $j,j+1$ se retira solamente su factor cuadrático, manteniendo el orden estricto. Se dejan libres esas dos coordenadas y se suma también la traslación. Resulta logcóncava la masa de la brecha dividida por su argumento al cuadrado, tanto para $j=1$ como para $j=2$. No hay huecos internos en el soporte. La media inferior de §1 y [M, Lema 5.6] dan las dos cúbicas marginales. La masa original es también logcóncava y su cola superior lo es por los cocientes sucesivos. El cuantil superior de §1 da decaimiento exponencial en unidades $S$ para cada brecha.

En (P3) se retira en cambio el factor cuadrático entre la primera y la tercera coordenadas. Anclar $v_2=0$ deja exactamente una traslación por configuración original. Las sumas MTP$_2$ se pueden efectuar en cajas finitas y pasar al límite por monotonía. Para $F(g,h)=p(g,h)/(g+h)^2$, la segunda coordenada libre es $-h$, de modo que para $g\le g'$, $h\le h'$ se obtiene
$$
 F(g,h)F(g',h')\le F(g,h')F(g',h).
$$
En particular, el sentido de la desigualdad de [07, §3] es correcto. Si $g\le d\le e$, $h\le e$, $g',h'\ge c_1S$, el cociente antes de elevar al cuadrado se acota por $2e(1/g'+1/h')\le4e/(c_1 S)$. Al sumar, el lado izquierdo de la desigualdad para $p$ contiene la probabilidad buscada multiplicada por una probabilidad $\ge1/2$ eligiendo $c_1$ pequeño. El derecho es a lo sumo
$$
 C(e/S)^2\Pr(G\le d)\Pr(H\le e)\le C'(d/S)^3(e/S)^5 .
$$
Los factores surgen de la suma cruzada. No se supuso independencia de las brechas.

Para (MC3) bastan las cotas de punta de §1 y de las brechas. Al sumar las primeras $j\le3$ partículas, condicionar en las puntas y en la palabra de saltos conserva como única restricción temporal el piso. En la construcción por dos listas de [R, §2] aumentar en uno el número de tiempos a la izquierda aumenta el número de letras ya leídas en cada instante. Todas las alturas suben o quedan iguales, luego el piso trunca por abajo la binomial de primera mitad. El incremento izquierdo es al menos $N/2-C\sqrt{N\Lambda}$ salvo fallo de potencia arbitraria, con $N$ el total y $C$ ajustable. La otra mitad tiene la cota superior recíproca. Al duplicar un intervalo de longitud $u$, las raíces de las secantes correspondientes difieren en la dirección requerida en $\le C'\sqrt{\Lambda/u}$, también cuando $N=0$. Se duplica hacia la derecha para la cota inferior y hacia la izquierda para la superior.

En longitudes entre $W$ y $2W$ las puntas y la variación de la derivada en el corredor ampliado dan error de secante $\le C(\Lambda+\Lambda^{C_0+2})/S$. Sumando en las duplicaciones y elevando al cuadrado se obtiene el error de [R, (MF2)] con parámetro $C_A\Lambda$. Para $u\le2W$, $u/S\le\sqrt{2u}$. La unión sobre extremos enteros y el redondeo por monotonía de las sumas dan (MC3) al restar sumas sucesivas. Se puede ampliar el máximo a $2W+2$ al redondear. Es una unión polinómica que cubre las tres anclas deterministas de §2 de [07] y no usa la resolución $\delta$.
## 3. Del origen común a la estimación condicional

En [07, §2] se deben conservar los tres libres escalares con los emparejamientos originales hasta mover las entradas al origen común. La ordenación de las etiquetas activas conserva la disponibilidad de las filas iniciales. Antes de aplicar el tope, la recurrencia es $m_i=\max(f_i,m_{i-1}+1)$ y una fila repetida que se desplaza ya está cubierta por la sucesión anterior. Desde la primera saturación se cubre el sufijo hasta $n$. Al ingresar una trayectoria en la fila uno, los rangos anteriores aumentan en uno sin alterar sus topes. Al retirar la mayor, se relajan los topes restantes. Por tanto los recorridos ordenados se pueden completar entre marcas. Basta que el peso no disminuya salvo el costo de retirar marcas de extremos. Eventuales marcas extra al completar ayudan a la desigualdad. Las tablas de cortes separadas están cerradas por máximo y mínimo, y la suma de cuentas se conserva en cada fila al intercambiar los cortes. Esto valida la cuadrangular, con error acotado por el número de extremos cuando se admiten límites laterales.

Restar la suma de centros afines no cambia la cuadrangular. Las dos anclas de salida común en los extremos de $J$ se reflejan para aplicar (R3) con las salidas en una ventana de tamaño $\delta W$. Las oscilaciones de las brechas y los incrementos centrados allí son $\le K(1+a S)$ por (MC3). La tercera ancla es la entrada común en el borde de $I$. Después de pasar a ella, la suma de los libres escalares ya es independiente del emparejamiento. El mínimo de (R3) queda acotado por el déficit original más $K(1+a S)$. Al sumar la escalera cada brecha aumenta en uno. Como $aS$ crece al menos como una potencia para $B$ fijo, se obtiene (T). Esta secuencia de operaciones evita la inclusión falsa en [T, §4]. Todos los tiempos desde las anclas, incluso ampliando $J$ una celda y agregando los puentes, caen en el corredor de (MC3), pues $\Lambda^{C_0+2}W=o(n\lambda)$.

**Control de los radios.** Si $K_1\le C\Lambda^{k_1}$ en $L=K_1 aS$ y el factor de (MC3) es $\le C\Lambda^{k_2}$, alcanza tomar $C_2>\max(2k_2+2,2)$ y después $C_3$ con $3C_3/4>k_1+C_2/2+1$. En efecto, para $a\le\Lambda^{-C_3}$ y $\rho\ge a^{1/4}/4$,
$$
 \frac{L}{\sqrt U}\le C\Lambda^{k_1+C_2/2}a^{3/4}=o(1),\qquad
 \frac{K_{\rm MC}(1+\sqrt{3U})}{\rho S}=o(1).
$$
Aquí $U=\rho^2 W/\Lambda^{C_2}$ y la segunda desigualdad usa que $\rho S$ crece como potencia para $B$ fijo. El paso $a^2 W$ también crece como potencia. No se requiere que el número de ventanas elegidas sea independiente de $B$.

**Desintegración en (C).** En el centro fijo $x$ con $G(x)\le L$ y $H(x)\ge\rho S/2$, la regularidad da las dos brechas de punta $g_0,g_1\le K\sqrt U$ y los desplazamientos cruzados $2\mu U+O(K\sqrt U)$. La recta de pendiente $\mu$ desde $X_2(x)$ difiere de la cuerda de la segunda en $\le K(1+\sqrt U)$, y vale la misma estimación para la tercera desde su propia altura. El margen sobre el piso resulta $\ge\rho S/4$. Son condiciones de puntas y de la tercera línea, medibles sin revelar el interior de las dos primeras. Se retienen estas condiciones y se descartan la regularidad y la prueba de $H(x)$ antes de condicionar.

La transformada de Doob de [M, (4.7)] deja, con puntas fijadas, la ley de puentes libres condicionados al orden y al piso. Tras trasladar, las alturas iniciales en orden creciente son $0,g_0$ y las finales $b+g_0,b+g_0+g_1$. El cociente de las probabilidades de conexiones permutadas y directas es
$$
 \frac{(b+g_0)!(b+g_1)!}{b!(b+g_0+g_1)!}
    =\prod_{j=1}^{g_0}\frac{b+j}{b+g_1+j}.
$$
Como todos los desplazamientos son comparables con $U$, el logaritmo del inverso es comparable con $g_0g_1/U$. La diferencia a uno del producto da (O). La cola del puente inferior respecto de su cuerda por los tiempos uniformes de salto cuesta $\le C\exp(-c\rho^2 S^2/U)$. Es despreciable incluso frente a $1/U$, que basta por las brechas estrictas enteras.

Bajo los puentes libres la masa de una diferencia central entre $1$ y $L$ es $\le CL/\sqrt U$ por la mayor masa binomial. Las dos mitades tienen desplazamientos cruzados comparables con $U$ salvo probabilidad libre $\le Ce^{-cU}$, por concentración alrededor de los puntos medios y los diámetros de punta. Condicionando en las alturas centrales y retirando sólo en el numerador el piso, el orden doble cuesta $\le C g_0g_1 L^2/U^2$. Dividir el producto por la aceptación anterior da
$$
 C\max(1,g_0g_1/U)(L/\sqrt U)^3+CUe^{-cU}
 \le K(a/\rho)^3 .
$$
Esto vale para cada contorno admisible, salvo conjuntos nulos. En dos ventanas disjuntas se fija el exterior común y todas las líneas inferiores. Las dos leyes interiores se factorizan por la misma cancelación de la transformada de Doob, incluso antes de retirar pisos en los numeradores.

## 4. Malla, pérdidas y orden de los parámetros

Se redondea con un mismo mapa no decreciente. Hay $K a^{-2}$ sitios y el umbral ampliado es $L$. Para $a$ pequeño se tiene $L\le a^{1/4}S$ y $2a^{1/8}\le c_1$. Los redondeos enteros de las brechas se absorben porque $L\to\infty$.

* Si $d_*\le a^{1/4}$ basta un sitio con ambos ensayos. El costo es $K a^{-2}a^3 a^{5/4}=K a^{9/4}$.
* En el caso intermedio se fijan primero la escala diádica $\rho$ y el extremo al que se cobrará el mínimo. El otro está a distancia $>3U$ de $y$, pues una variación de $H$ de $\rho S-L$ en menos tiempo violaría (MC3). Como $x\le y\le z$, la ventana del otro extremo deja fuera el extremo mínimo. Se descarta la elección del mínimo y se conserva en ese sitio únicamente $G\le L$, $H\le2\rho S$. La cota condicional (C) en el otro se integra contra estos ensayos exteriores. No hace falta sumar en $y$. Queda $K a^{-4}a^3\rho^5(a/\rho)^3=K a^2\rho^2\le K a^{9/4}$.
* Si $d_*>a^{1/8}$, con $\rho=a^{1/8}$ ambas ventanas son disjuntas y dejan $H(y)$ exterior. Los dos costos condicionales multiplican la cúbica ordinaria de $H(y)$. Resulta $K a^{-6}(a/\rho)^6 a^3=K a^{9/4}$.

Las coincidencias de sitios redondeados sólo pueden contribuir al primer caso si alguno de los extremos coincide con $y$. En los dos últimos se conservan las restricciones de distancias entre posiciones deterministas que se dedujeron en el evento regular. El descarte de ese evento antes de desintegrar no elimina esas restricciones geométricas. El fallo de regularidad se paga una vez.

El costo de sumar escalas es $\le C(1+B\log\Lambda)$, dominado por $C'\Lambda$ para $\ell$ suficientemente grande según $B$. Si $a>\Lambda^{-C_3}$, $1\le\Lambda^{9C_3/4}a^{9/4}$. Los exponentes de todos los factores de $\Lambda$ se fijan antes de $B$, incluida esta rama trivial. La tolerancia adicional $K_0aS$ se incorpora en $k_1$ si su potencia se prefija. Con $a^{9/4}=\delta^{9/8}$ queda (B3).
## 5. Verificación de los empalmes y la dispersión

**Recortes.** Tanto en [02, §2] como en [34, §3] se recortan bandas de altura $h\asymp M/\Lambda$ hasta profundidad $d_0=\lceil\Lambda\rceil$. Si $M\ge\ell^c$, entonces $h\ge\ell^{c/2}$ para $\ell$ grande. Las dos celdas originales tienen ancho $\le w_M=\ell M^{2/3}$. La variación que introduce todo el extremo opuesto en la salida de una banda es $\le O((h/M)w_M)=O(w_h)$. Para la propia entrada se usa una sola pieza de ancho $\delta w_h$. La localización por (Dur) da radio $K w_h$. La desviación de la duración respecto de la pendiente base después de cada recorte satisface
$$
 |E_{j+1}|\le (1-h/M')|E_j|+C(w_M+K w_h).
$$
Por tanto sigue siendo $O_{\log}(w_M)$ y la pendiente se mantiene en un compacto positivo de múltiplos de $\ell$. El exponente $C_0$ de las ventanas puede elegirse antes de $B$. Para usar $W=\lambda h^{2/3}$ en (B3) se amplía $\delta$ por un factor acotado $\ge1$ si hace falta. Sigue siendo $\le1$ para $\ell$ grande. Cambiar entre logaritmos comparables equivale, si hace falta, a permitir la cota inferior $\Lambda^{-(B+1)}$ para el parámetro de (B3).

En la rejilla dirigida común se cuentan encuentros en vértices, incluidos los pasos verticales. Para la canónica, dos encuentros conservan por herencia las marcas y los pasos del tramo intermedio. Si se necesitan flancos distintos, la esquina que toma el tiempo inicial del primero y el final del segundo queda ordenada entre los flancos y empieza del mismo lado de la testigo que el primero. En ausencia de encuentro en la entrada impediría el encuentro de la testigo con el primero. La argumentación desde la salida da el segundo encuentro. En [02, §2, segundo signo] se optimizan libremente los bordes de la testigo antes del argumento. Al empalmar se conservan las visitas de $J$ y el déficit global de la cadena de vértices injertada es el del tramo intermedio frente al libre entre encuentros. Por sustitución está dominado por el déficit original.

Sin encuentro en un borde, la testigo está entre ambos flancos hasta el corte, y los flancos tampoco pueden encontrarse. Las tres restricciones son óptimos del borde. Al olvidar el resto, basta (B3) con disjunción en marcas. En la reflexión del borde final se pueden retirar de cada cadena sus marcas de extremos y ajustar las convenciones laterales. Cada extremo puede costar una unidad por pérdida de una marca recogida o por disponibilidad de una marca nueva en el libre. El déficit total adicional es a lo sumo seis. Las posiciones de columnas auxiliares en huecos se pueden representar en su orden en esos huecos, ampliando las ventanas una unidad si hace falta.

El evento ampliado de brazos se define **sólo en las filas retiradas** y para la pieza de entrada de ese borde, con la ventana de salida común a la celda opuesta entera. El residual usa sólo las otras filas, tras cubrir la ventana de salida y mantener íntegra la celda opuesta. Se retira la localización antes de multiplicar las dos probabilidades o la probabilidad y la media del supremo residual. El número de piezas de un borde es $O(\Lambda^{2/3}\delta^{-1})$. Las cubiertas de salida tienen tamaño polilogarítmico independiente de la subdivisión. Así, con $F_j$ el supremo de medias o probabilidades en profundidad $j$, se obtiene
$$
 F_j\le K_B F_{\rm det}+C\Lambda^{C_*}\delta^{1/8}F_{j+1}
                  +O_A(\ell^{-A}).
$$
Sólo el término de vértices paga pares de piezas. Se fija $B>8(C_*+3)$ y se itera con terminal polinómico. Las excepciones soportan todos los factores logarítmicos fijados. No se hace una unión sobre todas las ramas de profundidad $d_0$. Esto valida (TRm) para los puntajes locales y (TR) para las omisiones. En [02, §2] se conserva el radio de lectura $\lfloor\ell/100\rfloor$ y en [06, §3] los radios $6L_0$ y el margen $10L_0$ porque allí $M\ge\ell^{1+\zeta}$ con $\zeta>0$ fijo. Se mantiene el mismo centro de referencia en todos los recortes.

**Entrada determinista de (OC).** Para evitar extrapolar el teorema de conteo de [05] a alturas menores, basta la estimación directa de $W_2$ de [revisión de 05, §5](revision_05.md). En una caja determinista recortada de $m'\asymp m$ filas, $\ell^c\le m\le2\ell$, el predecesor $h$ de un salto que omite una fila interior sigue siendo interior salvo fallo de potencia arbitraria. En efecto, (Dur) en $n_0=\lceil\Lambda^{12}\rceil$ filas impide desplazamientos mayores que $n_0$ y tramos vacíos de ese tamaño. Por Mecke, la media de omisiones interiores está acotada por $n_0^2\int W_2\,d\nu_z\,dz$ más la excepción, sumando el pivote en el interior ligeramente ampliado.

En las fibras buenas de $n_0$, la primera cota de [05, (12)] da $\mathbb E_{n_0}W_2\le Cp^2$ con $p=(1+\sqrt\lambda)^{-2}$. La masa de pivotes es $\le\mathbb E L\le C m'\lambda$. En las malas, el cálculo propio de $W_2$ en [05, prueba de (11)] da $Kp^2/m'$ por fila y corte en el corredor de longitud $K\lambda(m')^{2/3}$. Se usan (10) sólo hasta $2n_0+3$, la repulsión cúbica ordinaria y las dos cuentas de ceros tras quitar el pivote. Esos argumentos requieren $n_0$ polilogarítmico y $m',\lambda$ crecientes como potencias, condiciones satisfechas. No se usa la estimación del término $pW_1$ en (11), que sí impondría otra comparación de tamaños. El resultado es $K(m'+(m')^{2/3})/\lambda\le K'm/\ell$. Markov y (TR) dan (OC). Esto evita cualquier uso de (SP) para probar su propia entrada.

**De (OC) a (SP).** Con $\eta=\varepsilon/10$, cada padre de longitud $R>\ell^{3\eta}$ en los trozos iniciales de [34, §3] tiene $b=\lceil\ell^\eta\rceil$ hijos equilibrados de tamaños $r\asymp R/b$. Se cumple $3r\ge\ell^\eta$ y $3r\le2\ell$ para $\ell$ grande. Fijado el entero de entrada del padre, un hijo fuera de los ocho extremos requiere una omisión central en una de $O_{\log}((R/r)^{2/3})$ parejas de celdas de su ampliación a $3r$ filas. La primera celda cubre el corredor de ancho $K w_R$ y la segunda se cubre con $K$ opciones dadas la primera y la duración de $3r$ filas. La condición de duración alcanza ambas distancias. Por (OC) cuesta $\le K b^{-1/3}R/\ell\le K\ell^{-4\eta}$. Los sucesos ampliados de una clase módulo cinco usan filas disjuntas para ese entero fijo. La probabilidad de $L$ hijos ocupados en una clase es $\le\ell^{-2\eta L}$ para $L$ fijo y $\ell$ grande. La unión polinómica incluye los enteros de entrada, los nodos, los intervalos y, si varía la pendiente, una malla relativa de paso $\ell^{-P-2}$ como en [02, §3]. No se condiciona en la hora real de entrada. La profundidad es acotada y hay $O(\ell^{4\eta})$ trozos iniciales por intervalo de longitud $\le\ell$. Las hojas tienen a lo sumo $\ell^{3\eta}$ filas. Esto da $O(\ell^{7\eta})$ omisiones en tal intervalo y (SP) por concatenación.

## 6. Alcance y comprobaciones finitas

La prueba de [07] sustituye [T, (B)] en los usos descritos con $\theta_0=1/8$. El enunciado general de [T] para otros exponentes o anchos de potencia queda fuera de este dictamen. También quedan fuera la convergencia del libre al paisaje y las demás partes de la comparación física. El argumento de una punta de [07, §6] permite prescindir de las fórmulas a varios tiempos de [revisión de brazos, §§5–8] para estos usos.

Como control de signos, enumeré en memoria las configuraciones estrictas en $\{0,\ldots,12\}$, $3\le n\le6$, $t\in\{1,n,2n\}$, con pesos enteros $\Delta(x)^2\prod_i t^{x_i}12!/x_i!$. Verifiqué los 52 272 productos cruzados de [07, §3] para pares estrictamente crecientes de índices en $\{1,\ldots,12\}$. Para (O) conté por recurrencia las intercalaciones ordenadas de $b+g_0$ saltos inferiores y $b+g_1$ superiores, con $1\le g_0,g_1\le5$, $0\le b\le5$. Las 150 razones coincidieron exactamente con el producto complementario. Las pruebas de las cotas uniformes son las de las secciones anteriores.
