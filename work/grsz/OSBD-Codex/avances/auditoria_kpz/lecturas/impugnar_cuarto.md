# Auditoría de la separación y el contacto de cuarto orden

Revisión adversarial independiente del 15 de diciembre de 2026 de [N402, contacto_cuarto.md](../alternativas/contacto_cuarto.md), SHA-256
~~~
f04da0418d632bb72c378926fc8ae14e632db9b5ce8f12f57371f64563bd13b8
~~~

**Dictamen favorable.** Reconstruí la cota desde las definiciones de $E$ y $C_\theta$. No encontré un contraejemplo ni una objeción sustantiva. La prueba da, con constantes absolutas,
$$
 \mathbb P(E\cap C_\theta)
 \le C\left[B\left(1+\log(1/q)\right)\right]^c
       \sqrt q\,(\theta+\sqrt q)^3.
$$
La probabilidad es bajo las dos losas independientes del paisaje dirigido. Los parámetros de cada prueba son deterministas. Es una estimación uniforme en ellos, sin una afirmación simultánea para centros escogidos del campo. El factor de cuarto orden en las alturas da $q^2$ con tolerancia $O(\sqrt q)$, salvo el prefactor. No se obtiene optimalidad de ese exponente. La mejora de §7 vale para el término de separación en la comparación de operadores continuos de N395.

Los puntos más sensibles son cuáles datos se revelan al quitar las dos primeras líneas en el centro, la extracción del costo del hueco antes de liberar sus incrementos y el sentido de cada paso de Portmanteau. Los detallo a continuación. Propongo una precisión editorial en §8.

## 1. Premisas, cambio de escala y un par de perfiles

Uso la normalización de [73](../prueba/73_referencia.md). La [definición 10.1 de Dauvergne, Ortmann y Virág, v7, en adelante DOV](https://arxiv.org/pdf/1812.00309v7#page=54) da hojas de escala $s^{1/3}$ y $w^{1/3}$ independientes por tratarse de intervalos con interiores disjuntos. La [proposición 14.1 de Dauvergne y Virág, v4](https://arxiv.org/pdf/2104.08210v4#page=108) da ambas simetrías de la hoja, incluida la reflexión simultánea en las dos abscisas. Para contacto del origen mayor en $z+q$ hay que usar $x'_i=-x_j<x'_j=-x_i$, $y'=-y$ y $z'=-z-q$. La diferencia de filas cambia de signo pero también se invierte el intervalo, por lo que el incremento conserva el signo. El nuevo $B$ crece a lo sumo en uno.

Trabajo con la construcción de [N383 §3](../alternativas/dos_huecos_inversos.md). Escribo $X=(x_j-x_i)s^{-2/3}>0$, $\bar X=2Xn^{-1/3}$, $\hat a=1+2an^{-1/3}$ y $a=(u-x_i)s^{-2/3}$. En una ventana fija, $0<\bar X<\hat a$ para todo $n$ suficientemente grande. En la transformación $W$ de los brownianos, los valores de paso desde cero son $W_1$ y desde $\bar X$ se toma el paso a la primera línea. Esto usa [DOV, proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23) para ambos orígenes y [lema 5.1](https://arxiv.org/pdf/1812.00309v7#page=26) para el primero. La [convergencia de la hoja, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) es conjunta para ese par y uniforme en el compacto. El [teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15) da por separado la convergencia conjunta de las primeras tres líneas a las parabólicas. Las convergencias marginales citadas bastan para las dos operaciones de límite distintas de N402.

La transformación física multiplica en altura por $s^{1/3}n^{1/6}$ y en el reloj browniano por $2n^{-1/3}s^{-2/3}$ por unidad de $u$. La varianza por unidad de cada puente libre resulta exactamente dos. La resta de la función afín común conserva la desintegración en puentes y el orden. Para comprobarla a $n$ finito usé [O’Connell y Yor, (4)–(8)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=3) y [teorema 7, (34)–(37)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9). La pareja transformada, leída en orden inverso, coincide con [DOV (17)](https://arxiv.org/pdf/1812.00309v7#page=22). Haciendo las operaciones sucesivamente en los índices $1,\ldots,n-1$ se deja la primera componente infimal de O’Connell y Yor en el fondo y se itera sobre las demás. La entrada de Dyson en tiempo positivo tiene factor $\Delta^2$ con la gaussiana. La evolución posterior aporta $\Delta_{\rm fin}/\Delta_{\rm ini}$ y el indicador de orden. Se recupera (Orden de Dyson) de [N361 §2](../alternativas/trasladar_hoja.md). En particular, al dejar abiertos sólo unos tramos de líneas interiores, las dos Vandermonde de los extremos globales están fijas.

## 2. Un solo tiempo para los dos excesos

Al separar el último salto de $l+1$ a $l$ queda
$$
 U_l(e)=\max\{U_l(d),\max_{[d,e]}(U_{l+1}-g_l)\},\qquad
 D_l(e)=g_l(e)+U_l(e)-U_{l+1}(e).
$$
$U_l$ usa sólo las líneas $l,l+1,\ldots,n$ desde el segundo origen hasta el argumento. Es continuo y creciente en el sentido débil por prolongación del paso. El salto instantáneo implica $D_l\ge0$. Si hay aumento en $[d,e]$, con un ganador $v\in(d,e]$ se tiene
$$
 D_l(e)=g_l(e)-g_l(v)+U_{l+1}(v)-U_{l+1}(e)
       \le\operatorname{osc}_{[d,e]} g_l .
$$
El signo de la última diferencia es importante.

Verifiqué por qué se obtiene la ley conjunta necesaria para la estimación (En una sección). En un único tiempo final determinista $\hat a$ se invierten los brownianos en tiempo e índice con cambio de signo y reanclaje, y se aplica la transformación ordenada. Este $W^*$ tiene la ley de $W$ hasta $\hat a$. Las sumas de las $l$ primeras alturas finales coinciden para ambos ensambles por la inversión de las $l$ rutas completas, como en [DOV (26), lema 5.2](https://arxiv.org/pdf/1812.00309v7#page=26) y [la cuenta posterior a (31)](https://arxiv.org/pdf/1812.00309v7#page=29). Restando se recupera la coincidencia de cada altura final.

Por [DOV, lema 5.3 y (27)](https://arxiv.org/pdf/1812.00309v7#page=27) el paso a $l$ es $W_l(\hat a)$ menos el paso mínimo de índices crecientes en el ensamble inverso entre $\hat a-\bar X$ y $\hat a$. Este último, con saltos en $t_j$, tiene valor
$$
 W_l^*(\hat a)-W_1^*(\hat a-\bar X)
       +\sum_{j<l}(W^*_j-W^*_{j+1})(t_j).
$$
El signo de cada hueco es positivo. Los saltos pueden coincidir, también en los extremos por continuidad. El mínimo de la suma de los primeros $l$ huecos con tiempos ordenados es al menos el mínimo para $l-1$ más el mínimo individual del último hueco. Se aplica para $l=1,2$ restando los tres pasos en el mismo $W^*$, con $n>3$. Así se acotan inferiormente $D_1,D_2$ por los dos mínimos inversos multiplicados por $s^{1/3}$ en las unidades de Airy. Se utiliza un intervalo de longitud $X$ en esas unidades. La convergencia de las tres líneas inversas se puede leer extendiendo sus brownianos de entrada independientemente después de $\hat a$. Los mínimos son continuos en norma uniforme. Para umbrales deterministas $d_1,d_2>0$ se obtiene por cerrados
$$
 \begin{split}
 \limsup_n\mathbb P\{D_1(u)\le d_1,D_2(u)\le d_2\}
   &\le C(1+X)^2 s^{-2/3}d_1d_2,\\
 \limsup_n\mathbb P\{D_1(u)\le d_1\}
   &\le C(1+X)s^{-1/3}d_1 .
 \end{split}
$$
No se condiciona en la lectura directa. Los factores son polinómicos en $B$ incluso si $x_j-x_i$ se aproxima a cero. El tamaño de $n$ necesario para hacer los cálculos puede depender de los parámetros, porque sólo se toma el límite para cada elección fija.

### 2.1. Revisión del costo de los mínimos de Airy

Rehice los pasos de [N383 §2](../alternativas/dos_huecos_inversos.md). En una ventana de longitud acotada con búsquedas a distancia al menos uno de sus extremos se sustituye el numerador de Gibbs por tres puentes libres conservando su orden. Se resta la recta de la primera cuerda, y las derivas de los movimientos que dominan hasta media unidad antes del fin se acotan por $A=1+\sum_{\partial I}(\mathcal A_1-\mathcal A_3)$. El cociente de densidades está acotado por $(2|I|)^{3/2}$. Para los huecos iniciales $d_1,d_2$, sobrevivir al menos media unidad cuesta $C A^2d_1d_2$, por asociación del movimiento intermedio con las dos pruebas de signos opuestos y la reflexión para cada pareja.

Supongamos que se llega primero al umbral $a_1$. Después de esa entrada se para en el umbral $a_2$, la primera colisión o el vencimiento del plazo de búsqueda. El tiempo medio hasta esa segunda parada está acotado por $C A a_1$ integrando $C a_1(t^{-1/2}+A)$ en un horizonte acotado. El primer hueco en la segunda parada tiene esperanza condicional a lo sumo $a_1+2A\cdot C A a_1$, por parada acotada. Es no negativo en todos los modos de terminar. En el éxito se multiplica por $C A^2 a_2$ para sobrevivir después. Invirtiendo el orden de las entradas se obtiene el costo $C A^4 a_1a_2$. Para una entrada basta $C A a_1$. Los intervalos de búsqueda se cubren con ventanas unitarias y margen uno, fusionando cuando se tocan las ampliaciones deterministas de [N328 §6](../lecturas/disjuntas.md). Hay $O((1+X)^2)$ elecciones para dos entradas y $O(1+X)$ para una. Las dos ventanas separadas admiten desintegración independiente dados sus exteriores. El siguiente control de aceptación justifica que el peso de derivas no gaste potencias de los umbrales.

### 2.2. Aceptación en una ventana y pesos exteriores

Comprobé el paso de [N328 §6.1](../lecturas/disjuntas.md) para el único inverso de §5 de N402 y para su uso ponderado en N383. La [definición 2.3 y el lema 2.7 de Corwin y Hammond, v2](https://arxiv.org/pdf/1108.2291v2#page=6) incluyen la monotonía en extremos con orden restringido a un conjunto de tiempos. El [teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12) divide las curvas parabólicas por $\sqrt2$ para tener varianza uno. Aquí se usan sin ese divisor.

En unidades de Airy se pone $I=[0,t]$, $J=[-S,S]$, $S=K_0 t$, con $K_0$ fijo grande, después de quitar la parte afín de la parábola. Se fija el exterior de las tres curvas en $J$ y la cuarta curva $f$. Sea $\mu$ la ley de tres puentes libres en $J$ condicionados al orden sobre $f$ sólo fuera del interior de $I$, y $N$ el orden completo. En el exterior de $I$ la ley verdadera tiene peso $Z_I/\mu(N)$ frente a $\mu$, con $Z_I$ la probabilidad de aceptación de los puentes en $I$. Así la esperanza condicional de $A^4/Z_I$ es $\mu(A^4)/\mu(N)$, y la de $1/Z_I$ es $1/\mu(N)$.

Para la cota inferior se usan $D=\sqrt t+\operatorname{osc}_I f$ y $M=\sqrt S+\operatorname{osc}_J f+\max_i|x_i-y_i|$, con $x,y$ los extremos en $J$. Subiendo ambos extremos de cada puente en $M+(4-i)\sqrt S$ se domina al sistema original condicionado al orden exterior. El tubo de radio $\sqrt S/3$ alrededor de las nuevas cuerdas garantiza ese orden y cotas superiores $x_i+CM,y_i+CM$ en los cortes $0,t$. Tiene probabilidad libre positiva absoluta. Las cotas superiores, decrecientes, valen también con probabilidad al menos constante bajo $\mu$. Elevar ahora en ambos cortes por $(4-i)D$ e interpolar hasta cero en los extremos preserva el orden exterior. En esas cotas el cociente de densidades de los cortes es al menos $\exp[-C(D^2+DM)/S]$, porque sólo cambian los desplazamientos en los dos tramos exteriores, de longitud al menos $S/2$. Los nuevos huecos en los cortes son al menos $D$ y la última cuerda supera el máximo de $f$ en $I$ por al menos $\sqrt t$. El tubo de radio $\sqrt t/3$ en el interior aporta otra constante.

Para $t$ entre uno y una constante, los incrementos compensados de [N371 §2](../alternativas/trasladar_paisaje.md) dan $D\le C(t^2+\sqrt t\,U)$, $M\le C(S^2+\sqrt S\,U)$ con $U$ de cola subgaussiana uniforme. Por tanto $C(D^2+DM)/S\le C_{K_0}t^3+C'K_0^{-1/2}U^2$. Fijar $K_0$ grande da tercera norma acotada de $1/\mu(N)$. La comparación por extremos altos también da $\mu(A^4)\le C(1+M+y_1-f(S))^4$ comparando la línea superior con $f$ en ambos cortes, pues la tercera está sobre $f$ allí. Las alturas compensadas de índices fijos tienen momentos de todo orden por [Dauvergne y Virág, Bulk properties, (5)–(6)](https://arxiv.org/pdf/1812.00311v4#page=11) y DOV 2.1, pasando al límite a umbral fijo. Hölder da segunda norma acotada de la esperanza condicional ponderada. Para dos ampliaciones disjuntas se usa la independencia condicionada y Cauchy–Schwarz al integrar. Basta el primer momento de $1/Z_I$ en la ventana única de N402, de longitud cuatro en Airy. No se usó una segunda norma del propio inverso.

## 3. Cortes, límites y columna

En adelante $\lesssim$ permite $C K^c$ de N402. Como $R\ge1/(8B)$, si $q\ge R/8$ se tiene $\sqrt q\,b^3\ge q^2\ge(64B)^{-2}$. En el régimen restante la pendiente en valor absoluto de la parábola $-(u-x_i)^2/s$ en las ventanas pedidas está acotada por $C B^2$. Lo mismo vale para la de $G$. La anchura física $h$ produce oscilaciones de escala $s^{1/3}\sqrt{h/s^{2/3}}=\sqrt h$ en las líneas compensadas.

Para verificar el insumo de [N371 §2](../alternativas/trasladar_paisaje.md), en el Dyson de §1 el peso de malla con las Vandermonde en los extremos y el indicador de orden en cada nodo es logcóncavo. Completando cuadrados para la transformada de Laplace de una diferencia lineal y usando la logconcavidad de la integral de [N361 §2](../alternativas/trasladar_hoja.md), la tangente en cero da la cota subgaussiana centrada con varianza de la diferencia libre. El límite de mallas es válido por dominación, separación posible a tiempo positivo y probabilidad nula de contacto libre sin cruce. La tensión de la diferencia bajo el reescalamiento de DOV 2.1 junto a la cota centrada acota sus centros y da integrabilidad uniforme. El incremento compensado límite tiene media cero por estacionariedad. Así se obtiene el control con varianza $2h$ incluso para las líneas inferiores fijas.

A escala $h$ basta sumar sobre las aristas de paso $4h2^{-m}$ los fallos al umbral $C_0(K+\sqrt m)\sqrt{h2^{-m}}$. La suma de probabilidades queda acotada por $C\sum_m 2^m e^{-c C_0^2(K^2+m)}$. Encadenar da oscilación $\lesssim\sqrt h$ y la unión sobre las escalas aún cuesta $Cq^4$ eligiendo $C_0$ absoluto grande. Las pendientes en la columna agregan $1/\sqrt{L'}\le B^{1/3}$ para la fluctuación. Para $\mathcal B$ basta reflexión y $\Lambda h\le\Lambda\sqrt h$. Los cortes se pagan en la ley original de cada cálculo, antes de condicionar o dividir por aceptaciones.

Distingo tres usos de Portmanteau.

1. Exceso de oscilación. Para el límite superior se agranda el fallo estricto a la desigualdad débil cerrada de la oscilación, que es continua en la ventana fija. Se puede dejar margen en la elección de $\Lambda$.
2. Aumento y contacto. El evento $E\cap C_\theta$ implica aumento estricto y supremo en radio $R$ estrictamente menor que $b=\theta+\sqrt q$. Este último evento conjunto es abierto. Su probabilidad límite queda por debajo del límite inferior de las aproximantes, y por tanto también del superior. Sirve asimismo el abierto de aumento solo. El corte en $q$ y §2 dan $\mathbb P(E)\lesssim\sqrt q$. Esto liquida $b^2\ge R/8$, pues entonces $b^{-3}\lesssim1$.
3. Numeradores de §5. Al pasar de los eventos finitos a las líneas de Airy se retienen sólo desigualdades débiles de incrementos, alturas y cuerdas en intervalos deterministas compactos. Son conjuntos cerrados. No se pasa al límite conservando la condición de aumento estricto ni condicionando en una fibra de extremos finitos.

La columna se mantiene en su ley límite, independiente de la primera losa a cada $n$. Se fija el exterior de la línea superior en $(z-L',z+L')$, su centro y las curvas inferiores, como en [72, Columna](../prueba/72_unicidad.md). Quedan dos puentes independientes sobre pisos. La prueba superior disminuye al elevar cualquiera de las ramas. La asociación permite quitar cada piso y el cociente de densidades en la primera mitad de cada puente cuesta $\sqrt2$. Con las pendientes admisibles $m_\pm\ge-\Lambda$, reemplazarlas por $-\Lambda$ sólo facilita esa prueba. Resulta la cota de N402 con factor dos y error absoluto $Cq^4$. La independencia entre la primera losa y los nuevos movimientos vale en este mayorante. En particular se hace la sustitución con centro en $z$ antes de formar restricciones trasladadas.

## 4. Costos de orden y las dos pruebas exteriores

Con tiempo $h$ y derivas $\mu_i$ tales que $|\mu_i|\sqrt h\le A$, basta mirar hasta $h/A^2$. En tiempo unitario los huecos pasan a $e_i=A d_i/\sqrt h$. Para dos movimientos la reflexión con cociente de densidades de llegada da $C e_1$. Para tres, si uno de los $e_i$ supera uno, la prueba de la otra pareja ya es a lo sumo $C e_1e_2(e_1+e_2)$. En otro caso las posiciones iniciales trasladadas son $0,e_1,e_1+e_2\le2$. Para la densidad sin deriva, se alternan los destinos y se emparejan los términos tras la primera colisión como en [72, Dos-máximos](../prueba/72_unicidad.md). Con los núcleos de varianza dos, en el determinante se restan columnas consecutivas originales y se divide por los dos huecos. La nueva diferencia entre los promedios de derivadas se acota por $(e_1+e_2)$ veces una segunda derivada en el intervalo de partida. Cada fila tiene envolvente $C e^{-c v_i^2}$ y la corrección por derivas acotadas a extremos dados cuesta a lo sumo $C e^{C\sum|v_i|}$. La integración devuelve el producto requerido. La cota es válida para orden débil porque tras un primer contacto en tiempo interior el cruce es inmediato casi seguramente y un empate final es nulo.

En un puente libre de duración $T$ con deriva de su cuerda, el peso sobre los incrementos de un intervalo de longitud $a$ queda acotado por $\sqrt{T/(T-a)}$. El incremento restante se evalúa por su densidad máxima y el total por la densidad en la media. La misma cota cubre todos los incrementos interiores tomados juntos, incluidos los leídos hacia atrás desde el centro, que en el movimiento libre tienen la deriva de signo opuesto. No se requiere fijar la altura del centro del puente.

Para un puente con piso, los núcleos gaussianos de transición en una malla condicionada dan razón de densidades creciente en el nuevo valor cuando sube el anterior. El peso de continuar y el piso se cancelan en la razón. Los cuantiles con uniformes independientes dan asociación. Al densificar, el orden débil coincide casi seguramente con el estricto en el caso de puntas admisibles. En efecto, dado el residuo al quitar la función triangular por el valor del puente centrado en la mitad, hay a lo sumo un coeficiente con contacto sin cruce. El coeficiente que se sortea para reconstruir el puente tiene ley normal independiente del residuo y por tanto probabilidad cero de igualar ese valor excepcional, como en [N386 §6](../alternativas/bilateral_finita.md). Una prueba de máximo estricta sobre un compacto se representa por unión de márgenes positivos y cotas débiles en un conjunto denso. Esto basta para los eventos presentes. La asociación del puente condicionado separa una prueba creciente y otra decreciente. La del puente libre permite además eliminar el piso en el segundo factor, conservando el primer factor condicionado.

Para (Dos tramos) se dan todas las curvas ordenadas salvo la primera en los dos abiertos exteriores. Las puntas y el indicador de los desplazamientos $P$ quedan fijos. Las pruebas sobre los incrementos de la primera curva desde $p=a,c$ son decrecientes con $\mathcal B$ fijo. El primer factor, el de $D$, sólo consulta la primera losa y por tanto se puede integrar $\mathcal B$ en el segundo factor. Sus incrementos de ambos lados hacia afuera son independientes con deriva $-\Lambda$. Cada tramo tiene longitud al menos $3R/4$. Los puentes libres en las primeras mitades cuestan un factor dos en total, con derivas en módulo $\le 2\Lambda/\sqrt R$ por $P$. Sumando los movimientos de $\mathcal B$, en cada lado queda un movimiento de varianza cuatro que debe mantenerse bajo $\lambda$. Como diferencia de dos de varianza dos, la cota anterior da $C(1+\Lambda)\lambda/\sqrt R$. Multiplicando y reintegrando,
$$
 \mathbb P(D\cap P\cap T_\lambda)
      \le C(1+\Lambda)^2 R^{-1}\lambda^2 \mathbb P(D).
$$
Aquí importa la monotonía de $D$ con los demás datos fijos. No se ha factorizado $D$ respecto del contacto bajo la ley de partida.

## 5. La partición y el primer caso

Si $b^2<R/8$ se tiene $q\le h_0=b^2$ y $R/8<H=h_J\le R/4$. El número de escalas es $O(1+\log(1/q))$. Se mira el primer índice con $U_2(z-h_j)<U_2(z+q)$. Si es cero estamos en el caso 1. Si no existe, en el 2. Si es $j+1$, la monotonía implica aumento entre $z-2h_j$ y $z-h_j$ y constancia desde $z-h_j$ hasta $z+q$. No se condiciona en el valor de un tiempo aleatorio de último aumento.

En el caso 1, $D$ consiste en el aumento en la celda y el de $U_2$ en $[z-h_0,z+q]$. Sin imponerle contacto ni cortes, su probabilidad en límite superior cuesta $\lesssim\sqrt q\,b$. Se aplican los controles de oscilación a las dos escalas y la sección única de §2 en $z+q$ con umbrales $2\Lambda\sqrt q,2\Lambda b$. Con las dos puntas interiores de los tramos exteriores $a=z,c=z+q$ fijas, elevar $A_1$ en los abiertos exteriores disminuye en sentido débil el máximo previo de $U_2-g_1$ hasta $z$ y deja fijo el máximo en la celda. El segundo aumento sólo usa curvas inferiores. Por tanto $D$ es creciente. El traslado del nivel del contacto a $z+q$ cuesta a lo sumo $\Lambda\sqrt q+3\Lambda\sqrt q$ además de $b$. Los cortes implican $P$ y $T_{6\Lambda b}$. La cota de §4 multiplica el costo de $D$ por $\lesssim b^2$, como se necesita.

## 6. Las pruebas centrales y la ventana grande

En los otros casos se pone $u=z-\delta$ con $\delta=H$ o $h_j$. Como $U_2$ es constante en $[u,z+q]$, el aumento estricto del primer máximo implica
$$
 g_1(x)\ge\min_{[z,z+q]}g_1\ge g_1(z)-2\Lambda\sqrt q
                  \qquad(u\le x\le z).
$$
Por ello al recorrer a izquierda se exigen los órdenes
$$
 A_2^-(t)-2\Lambda\sqrt q\ \le\ A_1^-(t)\
                 \le\ -\mathcal B(z-t)+b .
$$
A derecha sólo se necesita $A_1^+(t)\le-\mathcal B(z+t)+b$. En movimientos libres el producto de huecos y su suma de la izquierda vale $2\Lambda\sqrt q\, b(2\Lambda\sqrt q+b)\lesssim\sqrt q\,b^2$. Se obtiene un costo $\lesssim\sqrt q\,b^2/\delta^{3/2}$ a duración $\delta$ o $\delta/2$ y $\lesssim b/\sqrt d$ a derecha a duración $d$. Las derivas por las raíces de las duraciones están acotadas por un polinomio fijo en $K$ en todos los usos.

En la ventana grande de longitud $4L$ las cuerdas desplazan a lo sumo $\Lambda\sqrt L$. Los datos exteriores determinan esas cotas. Después del límite por cerrados y de Gibbs se deja el inverso de aceptación $1/Z$ y se quita el orden en el numerador, conservando sólo las pruebas necesarias. La aceptación es invariante al quitar una función afín común y al deshacer la escala física. En unidades originales la ventana tiene longitud cuatro. Por §2.2, $\mathbb E(1/Z)$ es absoluta. Las estimaciones del numerador son uniformes sobre las puntas permitidas. No hace falta independencia de $Z$ y las cuerdas. El reemplazo de incrementos en $[z-R,z+R]$ por movimientos libres está permitido por $2R\le 2L$, con derivas de módulo $\le\Lambda/(4\sqrt L)$.

**Caso 2.** Basta duración $H/2$ a cada lado. Los lados son independientes después de liberar los incrementos. El producto es $\lesssim\sqrt q\,b^3/H^2\lesssim\sqrt q\,b^3$.

**Caso 3, algún hueco pequeño.** Para $l=1$ o $2$, de $0\le g_l(z)\le20\Lambda\sqrt\delta$ y el corte a escala $\delta$ se sigue $g_l(u)\le22\Lambda\sqrt\delta$. El orden da las dos restricciones exteriores de incrementos en N402 con margen $24\Lambda\sqrt\delta$. Todas las pruebas que se retienen son cerradas.

Bajo los tres puentes libres, dados sus incrementos en $[z-R,z+R]$ y $\mathcal B$, los incrementos de cada línea en los dos segmentos restantes tienen suma fijada. Cada segmento mide $2L-R$. Antes de fijar la suma las dos varianzas son $2(2L-R)$, y después la del primer incremento es $2L-R$. Las líneas son condicionalmente independientes. El hueco en $z$ tiene entonces varianza $2(2L-R)$ y densidad $\le C/\sqrt L$. El primer costo es $\lesssim\sqrt\delta$. Extraído éste, todas las demás pruebas sólo usan incrementos. Sería incorrecto tratar el hueco central como independiente de ellos.

* De $u$ hacia $z-R$, duración al menos $3R/4$, la supervivencia de la diferencia cuesta $\lesssim\sqrt\delta$.
* De $z$ hacia $u$ el orden triple cuesta $\lesssim\sqrt q\,b^2/\delta^{3/2}$.
* De $z$ hacia $z+R$, el contacto cuesta $\lesssim b$ y la supervivencia $\lesssim\sqrt\delta$. Para $l=2$ usan movimientos independientes. Para $l=1$ se condiciona en el movimiento superior. La probabilidad del contacto decrece al subirlo y la de supervivencia de $A_1^+-A_2^+$ crece. Las variables restantes son independientes. Por asociación del superior se acota por el producto de las probabilidades marginales.

Los tramos de incrementos son disjuntos, incluso cuando se recorren hacia atrás. Se obtiene
$$
 \sqrt\delta\ \sqrt\delta\
 \frac{\sqrt q\, b^2}{\delta^{3/2}}\ b\sqrt\delta
 =\sqrt q\,b^3
$$
salvo el prefactor permitido. Basta sumar en los dos índices, aunque ambos huecos puedan ser pequeños.

## 7. Caso 3, dos huecos grandes

Aquí la prueba es a $n$ finito. Sea $v=z+\delta$. Para el primer exceso en $u$,
$$
 D_1(u)\le g_1(u)-\min_{[z,z+q]}g_1
                  \le 2\Lambda\sqrt\delta,
$$
por aumento de $U_1$ en la celda, constancia de $U_2$ a partir de $u$ y $q\le\delta$. Para $D_2(u)$ el aumento en $[z-2\delta,u]$ da la misma cota por §2. Los umbrales $4\Lambda\sqrt\delta$ son suficientes y
$$
 \limsup_n\mathbb P(D_{\rm pas})\lesssim\delta .
$$
Los dos contactos exteriores se trasladan a $u,v$ con gasto a lo sumo $b+4\Lambda\sqrt\delta\le 6\Lambda\sqrt\delta$. Las cuerdas de las dos primeras líneas en $[u,v]$ difieren de sus alturas en $z$ en a lo sumo $\Lambda\sqrt\delta$ y lo mismo vale para la tercera línea respecto de su valor central. Por tanto las separaciones exigidas en $Q$ por $5\Lambda\sqrt\delta$ se deducen de las separaciones centrales por $20\Lambda\sqrt\delta$ y los cortes. $Q$ sólo usa cuerdas y la tercera línea.

### 7.1. Primera desintegración

Los datos que dejo fijos son las curvas ordenadas $A_{3:n}$ completas en la ventana determinista de trabajo, $A_{1:2}$ fuera de $(u,v)$ y los dos procesos de diferencias
$$
 (\mathcal B(x)-\mathcal B(u))_{z-R\le x\le u},
 \qquad
 (\mathcal B(x)-\mathcal B(v))_{v\le x\le z+R}.
$$
Con ellos quedan fijos $D_{\rm pas},P,Q,T_{6\Lambda\sqrt\delta}$. En particular los excesos en $u$ se conocen sin explorar ninguna línea superior después de $u$. No se revelan las alturas de $\mathcal B$ en $u,v$, los huecos en $z$ ni la elección de la escala por los aumentos.

La restricción central de $\mathcal B$ a distancia $\le\delta/2$ es independiente de esos datos. Por la densidad de Dyson, las dos líneas abiertas tienen ley de puentes independientes dados sus extremos, condicionados al orden sobre la tercera línea. En $Q$ el tubo de radio $\sqrt\delta$ para cada puente centrado implica aceptación. La probabilidad conjunta de esos tubos es una constante positiva por escala. Al acotar el numerador sólo por las pruebas centrales, la división por la aceptación cuesta a lo sumo una constante. Los incrementos usados de cada línea ocupan un intervalo de longitud $\delta$ dentro de $2\delta$, exactamente el caso límite del cociente $\sqrt2$. Las derivas en valor absoluto son $\le\Lambda/(2\sqrt\delta)$. La cota de §6 en ambas mitades de longitud $\delta/2$ es uniforme sobre $Q$.

Así se obtiene
$$
 \lesssim \frac{\sqrt q\,b^3}{\delta^2}\,
   \mathbb P(D_{\rm pas}\cap P\cap T_{6\Lambda\sqrt\delta}),
$$
porque al reintegrar se puede descartar $Q$. La probabilidad de la derecha está en la ley de partida. El acotamiento del numerador interior no deja una medida de puentes libres en los intervalos exteriores.

### 7.2. Segunda desintegración

Ahora se deja abierta sólo la primera curva en $(z-R,u)$ y $(v,z+R)$. Al subirla, el valor de $U_1(u)$ sólo puede disminuir por el máximo pasado de $U_2-g_1$, con las puntas fijas. $U_2(u)$, $g_1(u)$ y $D_2(u)$ están fijos. Luego $D_{\rm pas}$ es creciente en las curvas abiertas, que es el signo necesario. El §4 aporta $\lesssim\delta\,\mathbb P(D_{\rm pas})$. El producto final por escala en límite superior es
$$
 \frac{\sqrt q\,b^3}{\delta^2}\,\delta\,\delta=\sqrt q\,b^3
$$
salvo $C K^c$. En particular, en la escala menor $\delta=b^2$ no se pierde ningún factor de $\sqrt q/b$ al mezclar los dos condicionamientos.

## 8. Pruebas de extremos, precisión de exposición y aplicación

Probé las degeneraciones $\theta=0$, $q=b^2$, $b^2$ junto a $R/8$, orígenes arbitrariamente próximos, $s$ o $w$ pequeños, y $r$ mayor que las dos escalas espaciales. Con $\theta=0$ la apertura por $b>0$ sigue disponible y $q=b^2$ permite que $v$ coincida con el extremo derecho de la celda. Las puntas permanecen fuera de los abiertos. Si $b^2$ es grande se usa sólo el aumento, sin introducir escalas fuera del intervalo admitido. La proximidad de los orígenes no requiere dividir por $X$. Los costos inversos en $s,w,R,L,L'$ son polinómicos en $B$ y para $r$ grande sólo se restringe el radio de prueba. En todos los casos $q^4\le q^2\le\sqrt q\,b^3$. La suma de la lista finita, incluida su longitud logarítmica, se absorbe en $K^c$. No se ha intercambiado el límite en $n$ con uno en $q$.

Como precisión editorial, en §§3.3 y 6.2 convendría decir expresamente que al dar el resto de la losa finita se da el resto de las **líneas ordenadas** en una ventana que comienza en $\bar X$, con los datos exteriores de $\mathcal B$ expresados por diferencias como en §7.1 de esta lectura. Revelar los brownianos originales que generan las líneas, o conservar entre los datos condicionados los máximos que recorren los interiores abiertos, invalidaría el argumento. La enumeración actual de los datos y el uso de (Orden de Dyson) ya permiten la lectura correcta. La cota de las cuerdas en la ventana grande también debe entenderse sólo como cota de desplazamientos entre puntas, tal como se usa en §5 de N402.

En [N395 §§5–7](../alternativas/identificar_espigas.md) la celda ampliada es $[z-q,z+2q]$. Se usa el origen menor, centro $z-q$, ancho $3q$, radio $V^{-30}$ y tolerancia $3\alpha$ con $\alpha=q^{0.49}$. Si los orígenes coinciden, la celda es buena. El máximo global que usa N395 implica el contacto restringido al radio. Después del contraste en el futuro se tiene una sola columna de referencia independiente del pasado, y puede trasladarse el tiempo de esa columna. La unión se hace en celdas deterministas, sin fijar un ganador aleatorio. Para $\ell$ pequeño, $K\le C V^{31}$, $3q\le1$ y $3\alpha+\sqrt{3q}\le C q^{0.49}$. Por tanto
$$
 \begin{aligned}
 \text{una celda}&\ \le C V^C q^{0.5+3(0.49)}=C V^C q^{1.97},\\
 \text{unión de celdas}&\ \le C V^{C+1} q^{0.97},\\
 \text{término de separación sumado}
    &\ \le C\ell^{-3/2} V^{C+1}q^{0.98+0.97}
      =C\ell^{0.4305-(C+1)\epsilon}.
 \end{aligned}
$$
Esto usa las dos apariciones de $\alpha$ en (Reemplazo) y (Resto). Los demás errores rápidos de N395 subsisten. El cálculo comprueba la sustitución indicada en N402, sin una nueva auditoría integral del teorema de operadores ni una afirmación de tasa para OSBD microscópico.

## 9. Versiones consultadas

Archivos locales consultados el 15 de diciembre de 2026. Los identificadores son SHA-256 en el orden indicado.

~~~
3b3bd1ac73458a37f4db851d8bcf7518a90dacd01e9bdbcf08b4562a0afee13c  alternativas/dos_huecos_inversos.md
66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c  alternativas/trasladar_paisaje.md
f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4  alternativas/trasladar_hoja.md
d2ea1e3c4c1d61ca351a6e988bdd86fdcd58a5bc085bf35042410050a8c10f1e  alternativas/bilateral_finita.md
730fea45144cf712d52e151cb8b510154c5bc704259ae701764d7ac5fe68bf6c  alternativas/identificar_espigas.md
1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a  lecturas/separacion_airy.md
fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4  lecturas/disjuntas.md
2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4  prueba/72_unicidad.md
7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68  prueba/73_referencia.md
~~~
