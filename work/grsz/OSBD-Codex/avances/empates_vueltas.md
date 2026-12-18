# Una cota de la curvatura del anillo por empates con vueltas distintas

**Resultado condicional al fallo de una potencia.** Trabajamos en los anillos grandes de [sincronizacion.md](sincronizacion.md) §§1–5. En cada masa de la ventana simultánea obtenemos una cota de potencia para la probabilidad de curvatura entera no nula y para el número medio de vueltas entre dos etiquetas vecinas en una duración comparable con la de sincronización. En particular la energía de la segunda diferencia a paso uno es comparable con la curvatura determinista. La cota para la primera diferencia sigue abierta.

## 1. Enunciado

Tomamos la sucesión de récords de [sincronizacion.md](sincronizacion.md) §1 ante el fallo de una potencia $2<p\le3$ bajo (CU). Así $H\to\infty$, $c_0H^{p_0}\le t\le H^p$ para cierto $2<p_0<p$, $P/\sqrt{tH}\to A$ con $A$ fijo suficientemente grande y $c=v'(\rho)$. Las masas $j,j+1,j+2$ tienen pendientes en (VentanaSinc). Usamos el experimento ordinario de [curvatura_vueltas.md](curvatura_vueltas.md), con los perfiles enteros de esas masas ordenados en cada orientación y estacionarios. Conservamos allí las notaciones
$$
 B_j\in\{0,1,2,3\},\qquad \mathcal Z_j=\mathbb E_b B_j,\qquad
 \kappa_j=V_{j+2}-2V_{j+1}+V_j,\qquad q^j=u^{j+2}-2u^{j+1}+u^j .
$$
En particular $B_j$ usa huecos reducidos en las dos orientaciones. Para toda $\epsilon>0$ fija,
$$
\boxed{\displaystyle
 \mathbb E B_j+t\kappa_j\le C_{\epsilon,A}P^\epsilon\sqrt{P/t}.}
\tag{CurvaturaRara}
$$
El resultado es uniforme en todas las masas indicadas. Como $t\gg P^{4/3}$, el miembro derecho tiende a cero con una ganancia de potencia tomando $\epsilon<1/6$.

Por (MinoranteVuelta) y [objetivo.md](objetivo.md) (SegundaPendiente), se sigue
$$
(1-o(1))\kappa_j\le \|q^j\|^2\le 7\kappa_j .
\tag{EnergiaCurvatura}
$$
En particular hay un rango creciente de pasos para los que se puede usar el minorante con pesos de tienda de [curvatura_vueltas.md](curvatura_vueltas.md) §3 sin pagar una suma grande de las esperanzas de los predictores.

## 2. Dominar por la curvatura entre dos residuos fijos

Escribimos $S=C_A t$ para la duración de un bloque de sincronización, y tomamos $n=\lceil C_*\log P\rceil$ con $C_*$ fijo grande. En la losa de tiempo $[-nS,(n+1)S]$ de duración $T=(2n+1)S$, sea
$$
K_a=\max_{\gamma:0\to0}\{G(\gamma)+(a/P)n(\gamma)\},\qquad
\mathcal K_j=K_{j+2}-2K_{j+1}+K_j ,
$$
con ambos extremos fijos **en residuos**, $G$ el premio y $n(\gamma)$ el número de avances. Hay siempre acceso por la vertical y $\mathcal K_j\ge0$ por convexidad. Pedimos que al menos un bloque de los $n$ primeros y uno de los $n$ últimos sean exitosos como en §4 de la nota citada. La probabilidad de fallo es $\le P^{-10}$ tomando $C_*$ suficientemente grande por la independencia de los bloques.

En el éxito se tiene punto a punto
$$
 \max\{B_j(0),N^F_j(0,S)\}\le \mathcal K_j,
\tag{IncluirVueltas}
$$
donde $B_j(0)$ usa los perfiles ordinarios en el corte cero y $N^F_j$ son las vueltas de la pareja de etiquetas directas en el bloque central. Para verlo, en un corte $s\in[0,S]$ consideramos las alturas
$$
 h^a_x(s)=K^{a/P}_{[-nS,s]}(0,x)-(a/P)x,\qquad
 b^a_x(s)=K^{a/P}_{[s,(n+1)S]}(x,0)+(a/P)x .
$$
Las matrices de los subintervalos se definen como en [sincronizacion.md](sincronizacion.md) §1. La corrección sustraída en el directo y sumada en la máscara da alturas enteras en el levantamiento que evolucionan en cada orientación con la regla original. Toman valores finitos por los éxitos, que también hacen coincidir sus gradientes con los de los perfiles ordinarios evolucionados en esos mismos relojes. Esto vale para cada masa de la ventana. Las diferencias entre masas vecinas se escriben entonces exactamente con $-D_{F_a}$ y $D_{G_a}$ como en [curvatura_vueltas.md](curvatura_vueltas.md) §1, eligiendo los levantamientos para que se obtengan las constantes correctas.

A sitio fijo ambas alturas son convexas en $a$, por lo que esos levantamientos satisfacen $F_{j+1}\ge F_j$ y $G_j\ge G_{j+1}$. En efecto la segunda diferencia de $h$ es $D_{F_j}-D_{F_{j+1}}$ y la de $b$ es $D_{G_{j+1}}-D_{G_j}$, ambas no negativas en todo sitio. Sus huecos pueden exceder un período. Como $K_a=\max_x(h^a_x(s)+b^a_x(s))$ por composición, en cada corte se tiene
$$
 \mathcal K_j=B_j(s)+\left\lfloor\frac{F_{j+1}(s)-F_j(s)}P\right\rfloor
   +\left\lfloor\frac{G_j(s)-G_{j+1}(s)}P\right\rfloor .
$$
El piso directo en $S$ es el piso en cero más $N^F_j(0,S)$. Por tanto en el corte $S$ se tiene $\mathcal K_j\ge N^F_j(0,S)$ y en el corte cero $\mathcal K_j\ge B_j(0)$, lo que demuestra (IncluirVueltas).

## 3. Separación en un tramo determinista

Por [sincronizacion.md](sincronizacion.md) §9 la función de la masa real $a\mapsto K_a$ es afín entre enteros consecutivos. Se maximiza un número finito de funciones afines de pendientes $n(\gamma)/P$. Si hubiese un empate entre dos pendientes distintas con $a$ no entero, intercambiando las colas en el primer instante en que los dos levantamientos de las trayectorias difieren en un período se obtendrían óptimos con números de avances separados por exactamente un período. El empate de estos dos con premios enteros exigiría $a$ entero. Así $\mathcal K_j$ es la diferencia entre el mayor y el menor número de avances de óptimos a $r=(j+1)/P$, dividida por $P$.

Fijemos $0<\eta<1/50$, $M=\lceil P^\eta\rceil$ y $w=S/M$. Dividimos cada bloque de longitud $S$ en $M$ celdas iguales. Excepto en un suceso de probabilidad menor que toda potencia inversa de $P$ se cumplen, para todos los óptimos a $r$ entre los extremos fijos, las cotas siguientes.
1. En cada bloque de longitud $S$ el desplazamiento dista de $c_r S$ a lo sumo $C P^{1+\eta}$, con $c_r=v'(r)$.
2. En cada celda de longitud $w$ la oscilación de la posición menos $c_r$ por el tiempo es a lo sumo $P/100$.

**Prueba.** En cada bloque el premio corregido entre cualquier par de residuos es al menos $Sv(r)-C P^{\eta/2}H$, simultáneamente con la probabilidad indicada. Se usa la prueba inferior de (BordesSinc) a pendiente $r$ en tiempos $2t$, con umbral creciente $P^{\eta/2}H$ y orden de momento arbitrariamente alto. Para $S=(4+J\tau)t$ se conecta en una cantidad fija de losas intermedias de duraciones entre $t/2$ y $t$ por puentes de desplazamiento casi característico desde un sitio fijo por tramo. En las dos losas extremas de longitud $2t$ se admiten todos los pares. Si la duración central es menor que $t/2$, se la trata como una duración fija positiva por $t$ en el mismo argumento. Equivalentemente se puede usar directamente una subdivisión de todo $S$ en tramos comparables con $t$ con finales fijos salvo en el último tramo. Se dispone del margen de pendientes y la tolerancia $O_A(\sqrt{tH})$ como en [cruces.md](cruces.md) §2 y la prueba de (BordesSinc). El fallo de acceso es menor que toda potencia inversa por los mismos puentes. Un óptimo entero restringido a un bloque es óptimo entre sus residuos en ese bloque, pues se pueden trasladar las colas por períodos.

Para los mayorantes usamos cualquier intervalo determinista en un bloque de largo $0\le u\le S$, y la pendiente $y$ igual a $r$, $r\pm H/P$ o $r\pm d$, donde $d=\theta P/w$ y $\theta>0$ pequeño fijo. Estas pendientes están en el margen de (RecBi) de [I] pues $P/w=O_A(P^\eta H/P)=O_A(P^{\eta-1/3})$. A cada destino fijo, (Clon) de [multilineas.md](multilineas.md) §1 para el máximo desde la recta, [A] (Sand) a parámetro $1/H$ y (RecBi) dan
$$
 \mathbb P\{\text{algún camino al destino tiene }G+y n(\gamma)>u v(y)+P^{\eta/2}H\}
 \le C_A e^{-P^{\eta/2}} .
$$
Hay que considerar sólo los destinos módulo $P$. Unimos sobre todos los intervalos con extremos en una malla de cada bloque que incluye sus extremos y los de las celdas y tiene paso a lo sumo uno y $O(1+S)$ puntos.

En el bloque entero, los mayorantes con pendientes $r\pm H/P$ y (CU), comparados con el minorante, dan
$$
 (H/P)|n(\gamma)-c_r S|\le C_A P^{\eta/2} H.
$$
En un subintervalo de la malla dentro de una celda, aplicamos los mayorantes con $r\pm d$ y en los dos tramos restantes del bloque el de $r$. El minorante implica para el desplazamiento $n_*$ en el subintervalo
$$
 d|n_*-c_r u|\le C_A P^{\eta/2}H+C w d^2 .
$$
Dividiendo por $d$ obtenemos $O_{A,\theta}(P^{1-\eta/2})+C\theta P$. Se toma $\theta$ pequeño y luego $P$ suficientemente grande. Entre los puntos de malla se usa monotonía de cada recorrido y que el centrado varía a lo sumo uno. Esto prueba las dos afirmaciones.

En particular fuera de esa excepción $\mathcal K_j\le C_A P^\eta\log P$. Si $\mathcal K_j>0$, desde una misma posición inicial dos óptimos acaban separados en el levantamiento por al menos $P$. En algún instante sus posiciones difieren en $\lfloor P/2\rfloor$ porque los cambios de la diferencia son unitarios. En la celda que contiene ese instante hay una de las bandas deterministas
$$
 \mathcal T_e=\{(x,s): s\text{ en la celda},\
 d_P(x-c_r s,eP/16)\le P/8\},\qquad e=0,\ldots,15,
$$
que contiene al primer camino durante toda la celda y que el otro evita en toda ella. Esto se deduce de la segunda cota anterior eligiendo el centro más próximo a la primera posición corregida en el instante de separación.

## 4. El átomo del premio en una banda

Fijemos la celda y la banda de §3 antes de observar los relojes. Condicionamos en todos los relojes exteriores, incluyendo los de los demás intervalos temporales. Denotamos por $L_1$ el mejor premio corregido en $r$ de un camino de cero a cero que recorre toda la celda dentro de la banda y por $L_2$ el de uno que la evita durante toda la celda. Se toma $-\infty$ si no existe el camino correspondiente. El segundo premio está determinado por el exterior, ya que las marcas del interior no permiten ningún avance que evite la banda en ese instante. Los conjuntos admitidos de filas cambian sólo en una lista determinista finita de instantes y casi seguramente no hay marcas en ellos.

Dentro de la banda, de volumen $V\le P w$, sea $N$ el conteo total de marcas. Para todo umbral real $z$ fijado por el exterior, la inserción de Poisson y la monotonía al agregar marcas dan condicionalmente
$$
\begin{aligned}
\mathbb E[(N-V)\mathbf1_{\{L_1>z\}}\mid\text{exterior}]
 &=\mathbb E\left[\int_{\mathcal T_e}
   \Delta_{x,s}\mathbf1_{\{L_1>z\}}\,d(x,s)
   \ \middle|\ \text{exterior}\right]\\
 &\ge w\,\mathbb P\{L_1=z\mid\text{exterior}\},
\end{aligned}
$$
donde $d(x,s)$ es conteo en residuos por Lebesgue en tiempo. En efecto cuando se da la igualdad se elige un camino ganador y se puede insertar una marca en la fila que ocupa en cualquier instante de la celda salvo un conjunto nulo. Se cobra permaneciendo en la misma fila y se gana una unidad. La identidad se obtiene también condicionando en el número de marcas uniformes independientes. Por Cauchy–Schwarz el primer miembro es a lo sumo $\sqrt V$. En particular,
$$
\mathbb P\{L_1=L_2>-\infty\}\le\sqrt{P/w}.
\tag{AtomoBanda}
$$
No se ha condicionado en que las trayectorias estén confinadas.

Por §3 y unión en las bandas y celdas,
$$
 \mathbb P(\mathcal K_j>0)
 \le C_A (\log P) P^{3\eta/2}\sqrt{P/t}+O(P^{-10}).
$$
La segunda norma de $\mathcal K_j$ es a lo sumo polinómica sin restricciones, por el número total de marcas en la losa. Pagando la excepción de §3 con un orden suficientemente grande y usando el mayorante determinista en su complemento se obtiene
$$
 \mathbb E\mathcal K_j\le C_A (\log P)^2 P^{5\eta/2}\sqrt{P/t}+O(P^{-8}).
$$
Por (IncluirVueltas), la cota de tres para $B_j$ y el control del número de vueltas en el bloque central por el conteo de las marcas de ese bloque, los fallos de sincronización cuestan $O_A(P^{-2})$ por Cauchy–Schwarz. Aquí se usa $t\le C_A P^{3/2}$. Como $\mathbb E N^F_j(0,S)=S\kappa_j$, tomando $5\eta/2<\epsilon$ resulta (CurvaturaRara).


## 5. Variación cuadrática en la pendiente de las ganancias de las etiquetas

Para $a$ entero sea $d^a=u^{a+1}-u^a$ y $c_a=P(V_{a+1}-V_a)$, la velocidad media de la etiqueta entre las masas $a$ y $a+1$. En esta sección las $c_a$ con índice entero de masa son las velocidades periódicas. Si $I=[a,b)\cap\mathbb Z$ es un intervalo de índices $j$ admisibles para §1,
$$
d^b-d^a=\sum_{j\in I}q^j,\qquad
(c_b-c_a)/P=\sum_{j\in I}\kappa_j .
$$
Tomamos una familia determinista $\mathcal I$ de intervalos disjuntos de ese tipo, cada uno de a lo sumo $m$ índices. Se permite que tanto $m$ como la familia dependan del récord. Para toda $\epsilon>0$ fija se tiene
$$
\boxed{\displaystyle
 \sum_{[a,b)\in\mathcal I}
 \left|\,\|d^b-d^a\|^2-\frac{c_b-c_a}P\right|
 \le \frac{C_{\epsilon,A}}t\,m P^\epsilon\sqrt{P/t}.}
\tag{VariacionVelocidad}
$$
En particular para $m\le P^{1/6-\delta}$ con $\delta>0$ fijo, la suma de errores es $o(1/t)$. Es un control absoluto en la ventana, no relativo en cada intervalo. En la suma de normas al cuadrado de los cambios del vector $P d^a$ de la etiqueta, el término correspondiente a $[a,b)$ es $P(c_b-c_a)$ y el costo global es $o(H)$ en ese rango de malla. Usamos la posibilidad de elegir toda la cadena ordenada conjunta con las mismas máscaras en todas las masas de §1, como en [sincronizacion.md](sincronizacion.md) §7.

### 5.1. Dos empates en un intervalo de masas

Usamos los mismos residuos y la misma duración $T$ de la prueba de (CurvaturaRara). Ponemos $K(I)=\sum_{j\in I}\mathcal K_j$. El insumo principal será
$$
 \sum_{I\in\mathcal I}\mathbb E[K(I)(K(I)-1)]
 \le C_{\epsilon,A}\,m P^\epsilon\sqrt{P/t}.
\tag{DosVueltasRaras}
$$
A diferencia de la unión de §4, aquí hay que conservar el costo de al menos un empate al pagar el segundo.

En el éxito de los controles simultáneos de §3, pedidos ahora para todos los índices de la ventana por unión, se tiene
$$
 \sum_{j\text{ de la ventana}}\mathcal K_j\le C_A P^\eta\log P .
\tag{TotalVueltas}
$$
En efecto toda la suma telescopa como la diferencia entre el mayor y el menor número de vueltas óptimas en las pendientes extremas. El desplazamiento en el horizonte $T$ de todo óptimo allí difiere de $cT$ en a lo sumo $C_A P^{1+\eta}\log P$ por la primera cota de §3 y (CU). Se puede pedir también la segunda cota de §3 centrada en $c$ para todas esas pendientes. Basta reducir a la mitad la tolerancia de oscilación en aquella prueba, pues $w|v'(r)-c|=O_A(P^{1-\eta})$ en una celda. Denotamos este éxito por $\mathcal G$.

Si $K(I)\ge2$, existen tres cantidades consecutivas de vueltas $k,k+1,k+2$ con sendas trayectorias $\gamma_0,\gamma_1,\gamma_2$, y dos masas $l_1,l_2$ en $I+1$ con $l_1\le l_2$, tales que
$$
 \gamma_0,\gamma_1\ \text{empatan como óptimas en }l_1/P,\qquad
 \gamma_1,\gamma_2\ \text{empatan como óptimas en }l_2/P .
$$
En efecto la pendiente del máximo como función de la masa entera aumenta por saltos en las masas enteras. En cada salto todos los números de vueltas intermedios permiten óptimos, aplicando repetidamente el intercambio de colas de §3 a los levantamientos separados por un período. Para cada número de vueltas dado basta elegir una trayectoria que maximice el premio sin corrección a desplazamiento fijado. Si un número es óptimo en los dos empates, la misma trayectoria sirve para ambos.

Se pueden escoger las tres trayectorias ordenadas en el levantamiento desde el mismo origen. En efecto el mínimo y el máximo de dos trayectorias hacia extremos ordenados conservan la suma de premios y los respectivos extremos, por intercambio en los encuentros. La pareja de envolventes sigue siendo óptima entre los extremos levantados. Se toma la mínima trayectoria para cada destino levantado, que existe por finitud a tiempo fijo, y se obtiene el orden. En concreto la trayectoria menor hacia el destino menor tiene que ser el mínimo puntual de la pareja, pues ese mínimo también es admisible y óptimo hacia el destino menor.

Las dos distancias consecutivas comienzan en cero y terminan en $P$. En el primer instante en que alguna alcanza $\lfloor P/4\rfloor$, la otra es a lo sumo esa cantidad. En consecuencia, en la celda correspondiente, en $\mathcal G$, una de las dos trayectorias exteriores queda en una banda de las de §3 centrada con velocidad $c$, mientras las otras dos la evitan. Si la primera distancia alcanzó el umbral aislamos a $\gamma_0$, en el otro caso a $\gamma_2$. Basta el centro de la malla más próximo a la posición corregida de la trayectoria aislada, pues en el instante elegido sus dos distancias a las otras trayectorias están entre $\lfloor P/4\rfloor$ y $P/2$, y en toda la celda el cambio de cada distancia corregida es a lo sumo $2P/100$.

Sea $l=l_2$ al aislar $\gamma_0$ y $l=l_1$ al aislar $\gamma_2$. Así las dos trayectorias que evitan la banda son óptimas a $l/P$ y tienen distinta cantidad de vueltas. A esa misma pendiente el premio de la trayectoria aislada dista del óptimo en $l_2-l_1\le m$, por comparación con $\gamma_1$ y la diferencia de un período en sus desplazamientos.

### 5.2. Cuánto cuesta un camino próximo al máximo si ya empatan los otros dos

Fijamos $l$, celda y banda, y condicionamos en el exterior como en §4. Si no hay dos óptimos **entre los caminos que evitan la banda** con cantidades de vueltas distintas y premio común finito $z$ en $l/P$, no se da la situación de §5.1. En el resto fijamos $z$ igual a ese premio, sin mirar los relojes de la banda. Sea $D$ el evento de que ningún camino supere $z$ a esa pendiente, incluyendo los caminos que sólo entran en la banda durante una parte de la celda. Es decreciente en las marcas de la banda. Denotamos por $E$ el evento de que algún camino que atraviesa toda la celda en la banda alcance por lo menos $z-m$. Afirmamos que para cualquier $N\ge1$ fijo,
$$
 \mathbb P(D\cap E\mid\text{exterior})
 \le C_N (m+\log P)\sqrt{(P/w)\log P}\,
         \mathbb P(D\mid\text{exterior})+C_N P^{-N}.
\tag{SegundoEmpate}
$$
Podemos restringirnos al caso en que $(m+\log P)\sqrt{(P/w)\log P}$ es pequeño, pues en el otro basta la inclusión en $D$.

En esta prueba todas las probabilidades son condicionales en el exterior. Aumentamos la intensidad dentro de la banda en $b_*=4(m+\log P)/w$ por un proceso independiente. En $D\cap E$ elegimos un testigo de $E$ con los datos originales. Puede recaudar las nuevas marcas en su propia fila durante la celda completa. La cantidad de esas marcas es condicionalmente Poisson de media $4(m+\log P)$, mayor que $m$ con probabilidad al menos $1/2$ para los períodos grandes. Como $D$ es decreciente, con $\mathbb P_+$ la ley reforzada resulta
$$
 \tfrac12\mathbb P(D\cap E)\le \mathbb P(D)-\mathbb P_+(D).
$$
El cociente de verosimilitud respecto de la ley original es $e^{-b_* V}(1+b_*)^{N_0}$ con $N_0$ el número de marcas en la banda, de volumen $V\asymp P w$. Salvo probabilidad $C_N P^{-N}$ bajo la ley original se tiene $N_0\ge V-C_N\sqrt{V\log P}$ por Chernoff. En ese suceso el logaritmo del cociente es al menos
$$
 -C_N b_* \sqrt{V\log P}-C V b_*^2 .
$$
El segundo término en módulo es menor que un múltiplo del primero en el caso considerado. Por tanto, al integrar la parte positiva de uno menos el cociente sobre $D$ queda (SegundoEmpate).

Al promediar, conservando la exigencia sobre los dos óptimos de la región que evita la banda, el factor $\mathbb P(D\mid\text{exterior})$ cuesta a lo sumo $\mathbb P(\mathcal K_{l-1}>0)$, pues esos dos óptimos empatan globalmente en $D$. La cantidad de bandas y celdas es $O_A(P^\eta\log P)$. Así
$$
 \mathbb P\{K(I)\ge2,\ \mathcal G\}
 \le C_A m P^{3\eta/2}(\log P)^3 \sqrt{P/t}
   \sum_{l\in I+1}\mathbb P\{\mathcal K_{l-1}>0\}
   +O(P^{-10}).
$$
Podemos elegir cualquier orden fijo en el error final aumentando $N$. Para sumar sobre la familia usamos la disjunción de los intervalos y (TotalVueltas), cuyo costo en esperanza sigue siendo $O_A(P^\eta\log P)$ por los momentos del conteo total en el fallo. Para pagar $K(I)(K(I)-1)$ usamos el cuadrado del mayorante de (TotalVueltas) en $\mathcal G$, y la probabilidad de fallo menor que toda potencia inversa con los mismos momentos. Queda (DosVueltasRaras) al tomar $\eta$ suficientemente pequeño para absorber $P^{(9/2)\eta}$ y los logaritmos en $P^\epsilon$.

### 5.3. Sumar la energía entre masas

Para cada $I$ escribimos $\kappa(I),\,B(I),\,n_i(I),\,Z(I)$ para las sumas sobre $I$ de $\kappa_j,B_j,n_i^j,\mathcal Z_j$. Sea $Z_i'(I)$ la suma de los predictores en el directo actualizado por la marca de prueba $i$. Por la identidad de (MinoranteVuelta),
$$
 \left\|\sum_{j\in I}q^j\right\|^2-\kappa(I)
 =\mathbb E\sum_i\left[n_i(I)(n_i(I)-1)+2n_i(I) Z_i'(I)\right]
       -2\kappa(I)\,\mathbb E B(I).
$$
La suma en $I$ del módulo de los últimos términos se acota por
$C_{\epsilon,A}m P^\epsilon\sqrt{P/t}/t$, usando (CurvaturaRara) y $\sum_{I\in\mathcal I}\kappa(I)\le C_A/t$. Para esta última cota basta la suma telescópica de las velocidades de las etiquetas en la ventana, todas a distancia $O_A(H/P)$ de $c$ por las pendientes de soporte de (EscalaAnillo) de [objetivo.md](objetivo.md) §18.3, con ampliación fija.

Para los términos no negativos volvemos al experimento completo de §2 con el bloque central $[0,S]$. Por inserción de Poisson, su suma en expectativa multiplicada por $S$ es igual a la esperanza de
$$
 \sum_{\text{marcas }(i,s)\text{ del bloque}}\;
 \sum_{I\in\mathcal I}
 \left[n(I,s)(n(I,s)-1)+2n(I,s) B(I,s)\right].
$$
Aquí $n(I,s)$ es el conteo real de vueltas directas en la marca y $B(I,s)$ se toma en el corte **posterior** a ella. En efecto al insertar una marca en $(i,s)$ se emplea el directo anterior para el conteo y el directo actualizado con la máscara generada por los relojes estrictamente posteriores para $B(I,s)$. Esa máscara tiene la ley ordinaria independiente a tiempo determinista. La igualdad se hace sin condicionar en ningún éxito de las losas.

En el éxito de sincronización de §2, en cada corte central
$$
 B(I,s)+N^F(I;0,s)\le K(I),
$$
donde el segundo término incluye todas las vueltas directas del bloque hasta $s$ inclusive. Esto sigue por la fórmula de los dos pisos ya usada en (IncluirVueltas), pues el piso directo se ha incrementado en las vueltas cobradas. Para un $I$ fijo, si al comienzo de una marca el conteo acumulado es $k$ y en ella aumenta en $d$, su costo está acotado por
$$
d(d-1)+2d(K(I)-k-d)
=(K(I)-k)(K(I)-k-1)
 -(K(I)-k-d)(K(I)-k-d-1).
$$
La suma telescopa y no supera $K(I)(K(I)-1)$. En el fallo de sincronización, de coste $P^{-10}$ o menor, se usa $B_j\le3$, la cantidad de masas a lo sumo $O(H)$, y los momentos del número de marcas en el bloque. Se puede aumentar $C_*$ de §2 para pagar cualquier potencia inversa fija. Aplicando (DosVueltasRaras) y dividiendo por $S=C_A t$ se obtiene (VariacionVelocidad).

**Consecuencia.** Para una partición de un intervalo $[a_0,b_0)$ de índices admisibles con malla máxima $\le P^{1/6-\delta}$, $\delta>0$ fijo, se tiene en particular
$$
 \sum_{[a,b)\in\mathcal I}\|P d^b-P d^a\|^2
 =P(c_{b_0}-c_{a_0})+o(H).
$$
El resultado controla las diferencias de los vectores de saltos de las martingalas de las etiquetas en términos de la variación de su velocidad. La malla admisible es aún mucho menor que el ancho $H$ de la ventana de sincronización. No se ha acotado la norma de esos vectores sobre la ventana crítica ni se ha deducido una mejora del exponente inicial.


## 6. Matriz de covarianzas y promedios de las segundas diferencias

La misma cota controla **todos los errores entrada por entrada** de la matriz de productos escalares en los intervalos de §5,
$$
 \sum_{I\in\mathcal I}\sum_{j,l\in I}
 \big|\langle q^j,q^l\rangle-\mathbf1_{\{j=l\}}\kappa_j\big|
 \le \frac{C_{\epsilon,A}}t\,m P^\epsilon\sqrt{P/t}.
\tag{MatrizVueltas}
$$
En efecto por polarización de la igualdad (MinoranteVuelta) el error antes del módulo vale
$$
 \mathbb E\sum_i\left[
 n_i^j n_i^l-\mathbf1_{\{j=l\}}n_i^j
 +n_i^j\mathcal Z_l(\Phi_i h)+n_i^l\mathcal Z_j(\Phi_i h)
 \right]-\kappa_j\mathbb E B_l-\kappa_l\mathbb E B_j.
$$
Cada término del corchete tras agrupar los dos primeros es no negativo. Al sumar las dos partes con signo positivo quedan exactamente las cantidades acotadas en §5.3. La polarización sólo necesita usar los pesos de las dos coordenadas y los de su suma.

Sea $J$ un intervalo de índices admisibles y $\kappa(J)=\sum_{j\in J}\kappa_j$. Para $m\ge1$ entero se deduce
$$
\begin{aligned}
 \sum_{a:\,[a,a+m)\subset J}\|d^{a+m}-d^a\|^2
 &=m\kappa(J)+O_{\epsilon,A}\left(
    \frac{m^2}t P^\epsilon\sqrt{P/t}\right),\\
 \sum_{l:\,[l-m,l+m-1)\subset J}\|u^{l+m}+u^{l-m}-2u^l\|^2
 &=\frac{2m^3+m}3\,\kappa(J)+O_{\epsilon,A}\left(
    \frac{m^4}t P^\epsilon\sqrt{P/t}\right).
\end{aligned}
\tag{PromedioVueltas}
$$
Los intervalos aquí son de índices enteros. Para la primera igualdad dividimos los orígenes $a$ según su residuo módulo $m$ y aplicamos (VariacionVelocidad) en cada clase. Cada curvatura aparece $m$ veces salvo a distancia menor que $m$ de un extremo, y el error de borde se acota por $2m^2\sup_{j\in J}\kappa_j$ usando (CurvaturaRara). Para la segunda usamos los pesos $(m-|j+1-l|)^+$ y dividimos los centros $l$ por su residuo módulo $2m-1$. Sus soportes en cada clase son disjuntos y cada producto de pesos está acotado por $m^2$. Aplicamos (MatrizVueltas). Cada sitio de $J$ a distancia al menos $2m$ de los dos extremos recibe peso cuadrático $m^2+2\sum_{a=1}^{m-1}a^2=(2m^3+m)/3$. El costo de borde se paga otra vez por (CurvaturaRara).

La precisión de las dos fórmulas es $o(m/t)$ y $o(m^3/t)$ respectivamente cuando $m\le P^{1/6-\delta}$ con $\delta>0$ fijo. Tanto éstas como las estimaciones precedentes se aplican igualmente a la ventana (CentroMedia) de [predictor_anillo.md](predictor_anillo.md) §4 alrededor de una masa con $D_j\ge d H^2/t$ a distancia $O(H/P)$ en pendiente de $\rho$. En efecto esa nota da la sincronización simultánea en bloques de duración fija por $t$ y los controles de §3 sólo requieren en el récord esa misma ampliación fija de la pendiente. Las constantes adicionales pueden depender de $d$ y de la ampliación.

