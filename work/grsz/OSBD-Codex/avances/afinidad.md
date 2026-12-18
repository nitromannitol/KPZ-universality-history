# Cociente entre la primera y la segunda norma del peso de una semilla

**Teorema sin (CU).** En la recta de relojes independientes, sea $H(T,n)$ el premio desde la semilla en cero hasta el destino $n\ge0$ en tiempo $T$, con valor $-\infty$ si no hay acceso. En esta nota el peso en falta de acceso es **cero**. Para $\theta>0$ ponemos
$$
R_\theta(T,n)=
\frac{\mathbb E e^{\theta H(T,n)}}{\big(\mathbb E e^{2\theta H(T,n)}\big)^{1/2}},
\qquad
S_\theta(T)=\sum_{n\ge0}R_\theta(T,n).
$$
Introducimos también $H^{(P)}(T,n),R_\theta^{(P)},S_\theta^{(P)}$ en el levantamiento de un anillo con relojes repetidos cada $P$ filas. El desplazamiento en ese caso sigue siendo el entero $n$, sin agrupar los destinos congruentes.

Para cada $\theta_0>0$ existen $T_0,P_0$ y constantes $c,C>0$, dependientes sólo de $\theta_0$, tales que para $\theta\ge\theta_0$ y $P\ge P_0$,
$$
\boxed{\begin{aligned}
S_\theta(T_0),\ S_\theta^{(P)}(T_0)&\le 1/2,\\
S_\theta(T),\ S_\theta^{(P)}(T)&\le C e^{-cT}\qquad (T>0).
\end{aligned}}
\tag{Afinidad}
$$
La uniformidad incluye todas las direcciones $n/T$, en particular las próximas a cero y a uno. La prueba usa el argumento determinista de [B] §3.1 y el cambio de intensidad de §3.2 directamente para la semilla de **cada** desplazamiento de una losa fija. No necesita una cota de presión en una vecindad de las direcciones extremas. No se afirma uniformidad de $c,C,T_0,P_0$ cuando $\theta_0\downarrow0$.

## 1. Acceso y corte temporal

Los dos momentos son finitos y estrictamente positivos para $T>0$. En la recta basta contar todas las marcas en las filas de $0$ a $n$. En el anillo un camino en el levantamiento cobra a lo sumo una marca por época del sistema de $P$ relojes. En ambos casos hay acceso con probabilidad $\mathbb P(\operatorname{Pois}(T)\ge n)$. En efecto la primera llegada a cada fila se logra avanzando desde la anterior en la primera marca de la nueva fila posterior a su llegada. Las esperas son exponenciales de tasa uno independientes por Markov fuerte, también si vuelve a consultarse un residuo. Tras llegar se puede permanecer en la última fila. Por Cauchy–Schwarz,
$$
R_\theta(T,n),\ R_\theta^{(P)}(T,n)
\le \mathbb P(\operatorname{Pois}(T)\ge n)^{1/2}.
\tag{Acceso}
$$
En particular la cola para $n>4T$ es a lo sumo $C e^{-cT}$ después de sumar, por Chernoff a parámetro uno. Sobre intervalos acotados de $T>0$ la suma total está acotada uniformemente en $\theta,P$.

Al cortar en tiempo $T$ el peso de un camino de duración $T+U$ es el producto de sus dos pesos. Para el óptimo se toma el máximo de esos productos sobre los sitios intermedios $j\in[0,n]$. La esperanza del máximo se acota por la suma de las esperanzas y su segunda norma es al menos la de cada producto. Para cada $j$ hay independencia temporal y la ley de la segunda semilla sólo depende de $n-j$. Por tanto
$$
R_\theta(T+U,n)\le\sum_{j=0}^n R_\theta(T,j)R_\theta(U,n-j),
\qquad S_\theta(T+U)\le S_\theta(T)S_\theta(U).
\tag{CorteAfin}
$$
Las dos fórmulas rigen también en el anillo levantado. No se pidió independencia entre las opciones de un mismo máximo.

## 2. Corredores para todos los desplazamientos hasta cuatro veces el tiempo

Tomemos $J$ entero grande y
$$
T=2^{3J},\qquad N_j=2^j,\qquad l_j=T/N_j,\qquad w_j=l_j/\sqrt J .
$$
Para cada $J\le j<2J$ hay una colección determinista de a lo sumo $\exp(CN_j)$ polígonos. Para todo camino no decreciente $x$ de $0$ a $n\le4T$, existe algún nivel en ese rango y un polígono de ese nivel a distancia $\le C w_j$ de $x$ durante tiempo total al menos $T/2$. Reproducimos la verificación del paso de [B] §3.1.

Para el camino fijado, las pendientes de las interpolaciones en las mallas diádicas son una martingala no negativa en la medida de tiempo uniforme, con media $\le4$. La detención en el primer nivel en que la pendiente supera $32$ deja una martingala $D_j$ acotada por $64$, pues una pendiente hija es a lo sumo el doble de la madre. Las celdas de primera detención tienen longitud total $\le T/8$ por conservación de la masa. Con normas para el tiempo normalizado, escribimos
$$
x_j(u)=\int_0^u D_j(v)\,dv,\qquad
d_m=\|D_m-D_{m-1}\|_2,\qquad
\sum_{m\ge1}d_m^2\le64^2 .
$$
Las primitivas convergen uniformemente por ortogonalidad y Cauchy–Schwarz. Su límite $x_*$ coincide con $x$ fuera de las celdas detenidas en los puntos de continuidad, salvo los extremos de celdas que se pueden omitir. En efecto la detención conserva el incremento total de cada celda detenida y no cambia los nodos de la interpolación en las celdas hasta entonces no detenidas.

Sean $D_{j,k}$ los valores en las celdas de nivel $j$. La variación media entre pendientes vecinas y la distancia media normalizada a la primitiva límite satisfacen
$$
a_j=N_j^{-1}\sum_{k=2}^{N_j}|D_{j,k}-D_{j,k-1}|
\le 2\sum_{1\le m\le j}2^{m-j}d_m,\qquad
b_j=\|x_*-x_j\|_1/l_j\le2\sum_{m>j}2^{j-m}d_m .
$$
Para la primera cota se suma la variación de cada diferencia en su propia malla, a lo sumo dos veces la suma de sus módulos. Para la segunda, la primitiva de una diferencia de nivel $m$ se anula en los extremos de la malla de nivel $m-1$, por lo que su primera norma es a lo sumo $l_{m-1}d_m$. Por la desigualdad triangular en $\ell^2$ para las traslaciones de la sucesión $d_m$ se tiene $\sum_j(a_j^2+b_j^2)\le C$. Existe un $j$ en el rango indicado con $a_j+b_j\le C/\sqrt J$.

Se redondean $x_j(kl_j)/w_j$ a enteros $p_k$ y se interpola entre las alturas $w_jp_k$. La distancia a $x_j$ no supera $w_j$. La cota sobre $b_j$, Markov y la longitud descartada dan la permanencia requerida al aumentar la constante en el radio. Para contar los polígonos, se tiene $p_0=0$, $|p_1|\le64\sqrt J+1$ y
$$
\sum_{k=2}^{N_j}|p_k-2p_{k-1}+p_{k-2}|
\le 2 N_j+\sqrt J N_j a_j\le C N_j .
$$
El número de elecciones de los módulos de esas segundas diferencias está acotado por el número de composiciones débiles de $\lceil C N_j\rceil$ en $N_j$ partes, incluyendo el presupuesto no utilizado. Su logaritmo es $O(N_j)$, como el de las elecciones de signos y primer paso. Esto da la afirmación.

## 3. Ganancia a desplazamiento fijo

Fijemos cualquier $0\le n\le4T$. En acceso elegimos un óptimo medible, por ejemplo ordenando las listas de decisiones en la caja finita. La cobertura de §2 se aplica a su trayectoria. Ponderamos el evento de cobertura por $e^{\theta H(T,n)}$ y usamos primero la unión sobre los $J$ niveles y luego la de polígonos en el nivel elegido. Así hay $j$ y un corredor determinista de radio $Cw_j$, con evento $E$ de ocupación durante al menos $T/2$, tales que
$$
\mathbb E[e^{\theta H(T,n)}\mathbf1_E]
\ge J^{-1}e^{-C N_j}\mathbb E e^{\theta H(T,n)}.
$$
La elección puede depender de $n,\theta,T$, pero el corredor no depende de los relojes una vez elegido. El evento $E$ exige acceso. Su volumen disponible, entendido como longitud de tiempo por número de filas del corredor, es a lo sumo $K T w_j$ con $K$ absoluto pues $w_j\ge1$. Basta usar la intersección con las filas de $0$ a $n$.

Agregamos en el corredor un Poisson independiente de intensidad $\alpha>0$. En $E$ el camino anterior puede conservar todas sus decisiones originales y cobrar cada nueva marca de la fila que ocupa, quedándose en ella. La cantidad cobrada tiene ley condicional Poisson de media al menos $\alpha T/2$ dados los relojes anteriores. En consecuencia el momento a parámetro $\theta$ en el entorno modificado es al menos
$$
J^{-1}\exp\left(-C N_j+\alpha T(e^\theta-1)/2\right)\mathbb E e^{\theta H(T,n)} .
$$
Por otro lado si $V$ es el volumen efectivo, la densidad de la ley de intensidad modificada es $e^{-\alpha V}(1+\alpha)^{K_V}$ donde $K_V$ cuenta las marcas originales en ese corredor. Su segundo momento es $e^{\alpha^2 V}$. Cauchy–Schwarz acota el momento modificado por
$$
\exp(K\alpha^2 T w_j/2)\big(\mathbb E e^{2\theta H(T,n)}\big)^{1/2}.
$$
Con $\alpha=\theta_0/(2K w_j)$ y $e^\theta-1\ge\theta_0$ obtenemos
$$
R_\theta(T,n)\le
J\exp\big((C-\theta_0^2\sqrt J/(8K))N_j\big).
$$
Para $J$ suficientemente grande según $\theta_0$ esta cota es a lo sumo $J e^{-2^J}$, independientemente de $n$ en todo el rango, incluso si la probabilidad de acceso es pequeña. Se suman las $\lfloor4T\rfloor+1$ posibilidades y la cola de (Acceso), y se fija $J$ para que el resultado sea $\le1/2$. Éste da el tiempo $T_0$.

Si $P>4T_0$, todos los caminos a cada $n\le4T_0$ usan filas de residuos distintos y se tiene exactamente la ley de la recta para la semilla correspondiente. Para los demás $n$ sigue valiendo (Acceso) aunque el camino pueda dar vueltas completas. Esto prueba la primera parte de (Afinidad) con $P_0=\lfloor4T_0\rfloor+1$. Para la segunda se aplica (CorteAfin) a $\lfloor T/T_0\rfloor$ losas completas y, de haberlo, al resto de duración menor que $T_0$, usando en él la cota uniforme de §1. No se intercambia el límite en el tiempo con el del período.

## 4. Costo polinómico de la profundidad bajo (CU)

**Teorema.** En las leyes de [objetivo.md](objetivo.md) §15, sea $P$ el período y sean $h,b$ independientes, en equilibrio directo y traspuesto respectivamente. Para la segunda norma con suma en los sitios escribimos $\|Z\|^2=\mathbb E_h\sum_i |Z_i(h)|^2$. Con
$$
M(h,b)=\max_i(h_i+b_i),\quad \mathcal H(h)=\mathbb E_b M(h,b),\quad
u_i(h)=\mathcal H(\Phi_i h)-\mathcal H(h),\quad D=\|u\|^2
$$
usamos
$$
w_i(h)=\mathbb E_b e^{\theta(h_i+b_i-M(h,b))},\qquad S=\|w\|^2 .
$$
Supongamos (CU) y una cota de presión de potencia $2\le p\le3$ en una ampliación del compacto de pendientes. Sean $\xi=(p+1)/(2p)$ y $\gamma=(p+1)/(p-1)$. Para todo $\varepsilon>0$,
$$
\boxed{\begin{aligned}
S &\le C_\varepsilon\, \theta^{-4\gamma-\varepsilon}D
&& (0<\theta\le1),\\
\mathbb E_h\sum_i\mathbb P_b\{h_i+b_i\ge M(h,b)-z\}^2
&\le C_\varepsilon(1+z)^{4\gamma+\varepsilon}D
&& (z\ge0).
\end{aligned}}
\tag{Profundidad}
$$
Bajo (CU) se admite $p=2$ por [B], y también la potencia local de [G] (Pol). La estimación a $p=3$ es sólo condicional. La segunda línea sigue de la primera tomando $\theta=(1+z)^{-1}$. Se admiten pendientes de torsión real y cualquier ley ordinaria de las de [multilineas.md](multilineas.md) §1. Las constantes son uniformes en el período y localmente en la pendiente, con dependencia de la potencia y las constantes de presión. La prueba no usa (CercaDos) para controlar su propia constante.

La construcción usa una sola banda de relojes que contiene al óptimo desde el sitio de prueba hasta una máscara futura. Para pagar el error de confinamiento en la escala relativa a $\sqrt D$ se necesitan sucesos de fallo sobre losas de duración controlada. Una probabilidad pequeña en la ley ordinaria por sí sola daría un costo con factor $\sqrt P$. Se explica primero la localización.

## 5. Desviaciones de un óptimo desde un sitio fijo al perfil traspuesto

Fijemos $\xi<\alpha<1$ y pongamos $w(s)=s^\alpha$, $B_s=s^{1/p}$, $R_s=s^\xi$ y $c=v'(r)$. Usamos $w(s)$ sólo con argumento temporal, para distinguirlo de los pesos $w_i(h)$. Sea $K$ como en [multilineas.md](multilineas.md) §3 (Ban) para el compacto ampliado, aumentando su valor si es preciso. Los siguientes controles se usan para $s$ suficientemente grande y $P\ge K R_s$. Las constantes admiten cualquier potencia de error prescrita.

### 5.1. Puentes con desplazamiento casi característico

Desde un sitio $i$, simultáneamente para todos los desplazamientos enteros $n$ con $|n-cs|\le w(s)$, salvo un suceso de los relojes de duración $s$ y probabilidad $\le C_B s^{-B}$ para todo $B$ fijo, hay acceso y cada óptimo desde $i$ hasta $i+n$ satisface
$$
\left|x(u)-i-(n/s)u\right|\le \lambda w(s)\qquad (0\le u\le s)
\tag{LineaFija}
$$
para cualquier $\lambda>0$ fijado. Aquí y abajo los caminos se leen en el levantamiento.

En efecto para cada $n$ ajustamos $r'$ con $v'(r')=n/s$ por (CU), lo que requiere una distancia $O(w(s)/s)=o(1)$. Definimos $b_s^*=w(s)^2/s$. Por (Ban) con la extensión de momentos de [multilineas.md](multilineas.md) §§7 y 12, la semilla inclinada por $r'$ alcanza $s v(r')-\epsilon_0 b_s^*$ salvo error $\le C_B s^{-B}$ para todo $B$. Esto usa $b_s^*/B_s=s^{2(\alpha-\xi)}$ y $\epsilon_0>0$ fija. La conclusión se pide del premio óptimo mismo, por lo que el suceso de fallo no requiere los relojes auxiliares de la prueba de (Ban).

Para excluir una desviación en tiempo entero $u$, con desplazamiento intermedio $j$, usamos la pendiente $r'+\sigma a$ en el tramo inicial, con $a=\kappa w(s)/s$ y $\sigma$ el signo de $j-un/s$. En el tramo restante usamos $r'$. Un premio inclinado en $r'$ vía ese sitio se acota por
$$
W_u^{(P),i+j}(r'+\sigma a)+W_{s-u}^{(P),i+n}(r')-\sigma a j
$$
en las losas respectivas. Escribimos $W$ para el valor corregido desde la recta. En cada término de duración $l\le s$ el exceso sobre $l v(\cdot)$ es a lo sumo $\epsilon_0 b_s^*$ salvo probabilidad $\le C\exp(-\epsilon_0 b_s^*/B_s)$. En efecto se aplica (Clon) a la exponencial, [A] (Sand) y la cota de presión en $1/B_s$. Por (CU) la parte determinista de la suma tras restar $s v(r')$ es a lo sumo $C s a^2-a|j-un/s|$. Para $|j-un/s|\ge\lambda w(s)/2$ elegimos primero $\kappa$ pequeño y luego $\epsilon_0$ pequeño de modo que ese costo sea $<-3\epsilon_0 b_s^*$. La unión requiere sólo una cantidad polinómica de posibilidades, pues $0\le j\le n=O(s)$. Por monotonía basta excluir las desviaciones en los tiempos enteros y el extremo final para obtener (LineaFija) también entre ellos, pagando a lo sumo dos sitios por redondeo.

### 5.2. Losas sucesivas

Tomemos $T$ grande con $P\ge K R_T$, $s_j=2^j T$ hasta el último índice $J$ que satisface $P\ge K R_{s_J}$. En particular $P\asymp R_{s_J}$. A tiempo $s_J$ colocamos una máscara $b^{(J)}$ de ley ordinaria traspuesta, independiente de los relojes directos en $[0,s_J]$ y del directo inicial $h$. Para $0\le u\le s_J$ sea $b(u)$ la máscara obtenida al trasponer las marcas de $(u,s_J]$ en orden inverso. Entonces $b(u)$ tiene la ley de $b$ en diferencias y es independiente de los relojes directos hasta $u$ y de $h$. Los máximos y los pesos relativos no dependen de su constante. Por trasposición
$$
M(h,b(0))=M(h(u),b(u)).
$$

Desde cada $i$ consideramos un óptimo para $b_i(0)$, es decir un camino que maximiza el premio más la máscara en su sitio final a tiempo $s_J$. Todo prefijo es óptimo entre sus extremos. Sea $n(u)=x(u)-i$. En la duración mayor, salvo probabilidad $\le C_B s_J^{-B}$,
$$
|n(s_J)-c s_J|\le w(s_J)
\tag{Ultima}
$$
para todos esos óptimos desde el sitio fijado. Para verificarlo, en $s=s_J$ la oscilación de $b^{(J)}_l-rl$ tiene momentos de todo orden a escala $P^{2/(p+1)}\asymp B_s$ por (GlobalN). Salvo error de toda potencia inversa vale $\le\epsilon_0 b_s^*$. Hay además un camino desde $i$ a $i+\lfloor cs\rfloor$ de premio inclinado $\ge s v(r)-\epsilon_0 b_s^*$ por (Ban). Para todo desplazamiento desviado $n$ el premio se acota desde la recta de pendiente $r+\sigma a$ como en §5.1, ahora con $u=s$, $\sigma$ el signo de $n-cs$ y $a=\kappa w(s)/s$. Basta controlar los dos máximos desde la recta en los $P$ residuos por periodicidad. La pérdida $a|n-cs|-C s a^2$ paga el exceso de los máximos, el déficit del candidato y la oscilación de la máscara. Esto prueba (Ultima).

Si hay éxito en (Ultima) y en (LineaFija) a todos los tiempos $s_j$, entonces
$$
|n(s_j)-c s_j|\le w(s_j)\quad(0\le j\le J),\qquad
|x(u)-i-cu|\le 2w(T)\quad(0\le u\le T).
\tag{BandaDos}
$$
En efecto se elige $0<\lambda<2^{-\alpha}-1/2$. Dado el control en $s_j$, la desviación en $s_j/2$ es a lo sumo $(1/2+\lambda) w(s_j)\le w(s_{j-1})$. En el último paso se aplica (LineaFija) en la losa de duración $T$.

### 5.3. Pago relativo del fallo

Denotemos por $Y_i=\exp\{\theta(h_i+b_i(0)-M(h,b(0)))\}$. La media condicional de $Y_i$ dado $h$ es $w_i(h)$. Sea $E_i$ el fallo de alguno de los controles anteriores en el sitio $i$. Para cada $A>0$ se tiene
$$
\left\|\big(\mathbb E[Y_i\mathbf1_{E_i}\mid h]\big)_i\right\|
\le C_A T^{-A}\sqrt S.
\tag{FalloDos}
$$
Para el fallo de (Ultima), se usa $Y_i\le1$ e independencia de ese fallo respecto de $h$. Su costo en norma es $\le C_B\sqrt P\, s_J^{-B}$, suficiente porque $\sum_i w_i(h)\ge1$ y por tanto $\sqrt S\ge P^{-1/2}$, con $P\asymp s_J^\xi$.

Para los demás fallos se clasifica por el índice **mayor** $j$ de fallo de (LineaFija), habiendo éxito en (Ultima). Así, aunque falle el confinamiento en esa losa, la llegada $n(s_j)$ todavía satisface $|n(s_j)-c s_j|\le w(s_j)$ por los niveles posteriores. Camino por camino se tiene
$$
Y_i\le
e^{\theta(h_{i+n(s_j)}(s_j)+b_{i+n(s_j)}(s_j)-M(h(s_j),b(s_j)))}.
$$
En efecto la altura directa a tiempo $s_j$ en esa posición admite como candidato al prefijo desde $i$ y el resto realiza el máximo traspuesto. Sumamos el lado derecho sobre los $O(1+s_j^\alpha)$ desplazamientos permitidos. Retiramos todas las condiciones salvo el fallo en $j$, que sólo consulta los relojes directos hasta $s_j$. La máscara $b(s_j)$ se puede entonces promediar de modo independiente y para cada $n$ queda el peso $w_{i+n}(h(s_j))$. Cauchy–Schwarz condicional en $h$ da un costo en norma $\le C_B s_j^{-B/2}\sqrt S$ por desplazamiento, usando estacionariedad del perfil directo en la esperanza del cuadrado del peso. Sumando las posibilidades de $n$ y luego la serie geométrica en $j$ con $B$ suficientemente grande resulta (FalloDos). No se mantiene un éxito posterior al promediar sobre $b(s_j)$.

## 6. Cambio de intensidad con un mismo corredor para todos los destinos de la máscara

Para cada $i$ ensayamos por separado agregar marcas de tasa
$$
\lambda_*=\frac{K_0\log T}{\theta T}
$$
a los relojes de la banda determinista $|j-i-cu|\le2w(T)+2$ en $0<u\le T$, proyectando los sitios al período. Las marcas se agregan una sola vez por residuo y tiempo. Denotemos por $h^{[i]}(u)$ el perfil directo resultante y por $\mathbb E_+$ el promedio condicional de las marcas extra. La máscara $b(T)$ no se altera. La densidad de la ley de los relojes reforzados hasta cualquier $u\le T$ respecto de los ordinarios tiene segundo momento a lo sumo
$$
\exp\left(C\lambda_*^2 T w(T)\right)
=\exp\left(C K_0^2\frac{(\log T)^2}{\theta^2 T^{1-\alpha}}\right).
$$
Elegimos $T$ en función de $\theta$ de modo que este segundo momento esté uniformemente acotado.

En el éxito de (BandaDos), elegimos un óptimo como en §5.2 y conservamos su prefijo de duración $T$. Dadas las marcas ordinarias y la máscara final, ese prefijo puede cobrar un número Poisson de media $\lambda_*T$ de marcas adicionales, continuando por el mismo camino. La probabilidad de cobrar al menos $m=K_0\log T/(2\theta)$ es al menos $1/2$ para $T$ grande. Si $n=n(T)$ es el desplazamiento elegido, en este último evento
$$
h^{[i]}_{i+n}(T)+b_{i+n}(T)\ge h_i+b_i(0)+m .
$$
Con $M'_T=M(h^{[i]}(T),b(T))$ y $M_T=M(h(T),b(T))=M(h,b(0))$, se deduce
$$
Y_i\le
T^{-K_0/2}\, e^{\theta(h^{[i]}_{i+n}(T)+b_{i+n}(T)-M'_T)}
 +\theta(M'_T-M_T).
$$
En efecto primero se aumenta el denominador del peso, con costo a lo sumo $\theta$ por unidad porque el exponente original era no positivo. El aumento de $m$ en el numerador aporta después el factor $e^{-\theta m}$. Ambos términos son no negativos. Se promedia en las marcas extra pagando un factor dos, se amplía el primer término a todos los $n$ con $|n-cT|\le w(T)$ y se retiran los eventos de éxito antes de promediar la máscara $b(T)$ independiente de los relojes hasta $T$. Resulta, con $q_i(h)=\mathbb E[Y_i\mathbf1_{E_i}\mid h]$,
$$
\begin{aligned}
w_i(h)\le q_i(h)
&+2 T^{-K_0/2}\sum_{|n-cT|\le w(T)}
     \mathbb E\big[w_{i+n}(h^{[i]}(T))\mid h\big]\\
&+2\theta\,\mathbb E\big[\mathcal H(h^{[i]}(T))-\mathcal H(h(T))\mid h\big].
\end{aligned}
\tag{SubirDos}
$$

Para cada $u\le T$ y cada desplazamiento determinista $l$, la norma del vector de medias $\mathbb E[u_{i+l}(h^{[i]}(u))\mid h]$ es a lo sumo $C\sqrt D$. En efecto se vuelve a la ley de relojes originales con su densidad, se aplica Cauchy–Schwarz en ellos a entrada fija y se suma en $i$ antes de usar estacionariedad. Se aplica aquí la cota uniforme de segundo momento de las densidades. Análogamente el vector de cada término de la suma en (SubirDos) tiene norma a lo sumo $C\sqrt S$. Aunque los ensayos son distintos para cada $i$, la norma utiliza la suma de los cuadrados de las medias y no hay cambio de ley conjunto.

La deriva ordinaria de $\mathcal H$ es $v_P(r)$ para todo estado por (MasaTres). Luego por compensación a intensidades deterministas, escribiendo $I_i(u)$ para el conjunto de residuos en la banda reforzada,
$$
\mathbb E\big[\mathcal H(h^{[i]}(T))-\mathcal H(h(T))\mid h\big]
=\lambda_*\int_0^T\sum_{j\in I_i(u)}
\mathbb E[u_j(h^{[i]}(u-))\mid h]\,du .
$$
Los desplazamientos de los sitios de $I_i(u)$ respecto de $i$ forman una misma lista determinista de longitud a lo sumo $Cw(T)$ para todos los $i$. Tomando normas en (SubirDos) se sigue
$$
\sqrt S\le
(C_A T^{-A}+ C T^{\alpha-K_0/2})\sqrt S
 + C K_0(\log T) T^\alpha \sqrt D.
$$
Fijamos $K_0$ grande y luego $T=T_*\theta^{-\kappa}$ con $\kappa>2/(1-\alpha)$ y $T_*$ fijo suficientemente grande. La cota de segundo momento de la densidad es uniforme y el coeficiente de $\sqrt S$ en el lado derecho es menor que $1/2$. Para $P<K R_T$ no hizo falta el ensayo, pues $S\le P$ y $D\ge1/P$ por (MasaTres) y el crecimiento mínimo vertical. En ambos casos
$$
S\le C(\log T)^2 T^{2\alpha} D .
$$
Como $\alpha$ se puede tomar arbitrariamente próxima a $\xi$ por arriba y $\kappa$ arbitrariamente próxima a $2/(1-\alpha)$ por arriba, el ínfimo de $2\alpha\kappa$ es $4\xi/(1-\xi)=4\gamma$. Eligiendo los exponentes y absorbiendo los logaritmos se prueba (Profundidad).

## 7. Cantidad media de casi máximos

**Teorema bajo (CU).** Con las leyes ordinarias independientes y las hipótesis de §4, para cualquier $\varepsilon>0$ se cumple
$$
\boxed{\quad
\mathbb E_{h,b}\#\{i\bmod P:h_i+b_i\ge M(h,b)-z\}
\le C_\varepsilon(1+z)^{2\gamma+\varepsilon}
\qquad (z\ge0).
\quad}
\tag{CuentaAfin}
$$
El exponente es $6+\varepsilon$ con sólo la presión cuadrática y se puede mejorar con la potencia local de [G]. Se trata de una esperanza ordinaria, sin dividir por $P$ y sin sesgar por el contacto de dos máscaras. En particular no se obtiene de (Profundidad) sumando por Cauchy–Schwarz, lo que costaría $\sqrt{PD}$. La estimación a profundidad cero también se deduce directamente de (MasaTres).

El argumento de §§5–6 se va a aplicar en primera norma. Hacen falta dos controles para la dependencia de una losa y el directo al final de ella. El primero cierra una desigualdad en la constante desconocida de (CuentaAfin) a período fijo. El segundo da una cota independiente de esa constante para el peso $u_i$ en el costo de la deriva.

### 7.1. Un suceso de la historia directa y un casi máximo

Fijemos $a>0$ y, para $P$ y pendiente dados, pongamos
$$
A_P=\sup_{z\ge0}\frac{\mathbb E\#\{i:h_i+b_i\ge M-z\}}{(1+z)^a}.
$$
Así $1\le A_P\le P$. Usamos leyes invariantes por traslaciones espaciales en las diferencias, de modo que la misma cota con $A_P$ rige para $h_i+b_{i+n}$, con el máximo de esa nueva suma, para cada $n$ entero determinista. Alternativamente se puede definir $A_P$ por el supremo adicional sobre las rotaciones deterministas de las dos leyes, y la prueba que sigue da la misma conclusión.

Tomemos el directo estacionario hasta el tiempo cero, y la máscara independiente $b$ en ese momento. Sean $E_i$ sucesos de los relojes directos de $[-L,0)$, con auxiliares independientes si se desea, $L\ge1$ y $\sup_i\mathbb P(E_i)\le\delta\le1$. Entonces
$$
\mathbb E\sum_i\mathbf1_{E_i}
\mathbf1_{\{h_i(0)+b_i\ge M(h(0),b)-z\}}
\le C_a\delta^{1/2}(1+L)^{a+1}(1+z)^a A_P .
\tag{RaroAfin}
$$
En efecto, ampliamos $L$ hasta una constante grande si es necesario y tomamos las escalas $s_j=2^jL$ hasta la última $s_J$ con $P\ge K R_{s_J}$ como en §5. Sin ninguna escala disponible se concluye con $P\delta\le C L^\xi\delta$. En el resto fijamos un camino óptimo desde $h(-s_J)$ para la altura directa $h_i(0)$, con el extremo final $i$ levantado. Sea $n_j$ su desplazamiento durante los últimos $s_j$ y
$$
I_s=\{n\in\mathbb Z:|n-cs|\le s^\alpha\}.
$$
Por la versión para extremo final de (Ultima), $\mathbb P(n_J\notin I_{s_J})\le C_B s_J^{-B}$ para todo $B$. Para comprobarlo se usa la oscilación de $h_x(-s_J)+rx$ por (GlobalN), el candidato desde $i-\lfloor c s_J\rfloor$ por (Ban) y los dos máximos desde la recta al sitio $i$ con pendientes $r\pm\kappa w(s_J)/s_J$. La pérdida determinista es la misma de §5.2. La contribución de esta excepción a la izquierda de (RaroAfin) es a lo sumo $C_B P\sqrt\delta\,s_J^{-B/2}$ por Cauchy–Schwarz. Basta tomar $B$ grande pues $P\asymp s_J^\xi$.

En cada escala $s=s_j$ imponemos los tres controles siguientes.

1. Todo puente óptimo del punto $i-n$ al punto $i$ en esa losa, para $n\in I_s$, satisface (LineaFija) con $0<\lambda<2^{-\alpha}-1/2$ y tiene premio no mayor que $C s$.
2. Definimos, para cada $n\in I_s$,
   $$
   M_s^n=\max_{x\bmod P}\{h_x(-s)+b_{x+n}\}.
   $$
   Desde un ganador fijado de este máximo se tiene acceso al desplazamiento $n$ en la losa.
3. En la primera condición se exige también acceso a los puentes allí considerados, para usar (LineaFija) con su convención de fallo.

El fallo $F_{i,j}$ de los controles tiene probabilidad $\le C_B s^{-B}$ **condicional en todo el pasado hasta $-s$ y en la máscara $b$**. Para el primero y el tercero usamos §5.1 con unión en los orígenes y la cota superior del premio por el máximo desde la recta de pendiente $r$ al sitio $i$, descontando $rn$. Para el segundo, se elige el ganador mediante una regla determinista, antes de revelar los relojes de la losa. Como $c<1$ con margen fijo y $\alpha<1$, el fallo de acceso desde ese sitio tiene probabilidad exponencialmente pequeña por §1. Se une sólo sobre $n\in I_s$, sin una unión sobre $P$ orígenes.

Si no falla la estimación terminal y hay éxito en todas las escalas desde $J$ hasta $j$ inclusive, entonces $n_j\in I_{s_j}$ por el mismo descenso de §5.2, ahora hacia atrás. También
$$
M(h(0),b)\ge M_{s_j}^{n_j},\qquad
h_i(0)\le h_{i-n_j}(-s_j)+C s_j .
$$
En la primera desigualdad se sigue el camino de acceso del ganador de $M_{s_j}^{n_j}$ y se usa que el premio es no negativo. En la segunda se usa el premio del segmento del óptimo. Por lo tanto un casi máximo en $i$ al tiempo cero requiere
$$
h_{i-n}(-s_j)+b_i\ge M_{s_j}^n-z-C s_j
\quad\text{para algún } n\in I_{s_j}.
\tag{TrasladoAfin}
$$
Los dos perfiles en esta expresión son independientes, y el máximo corresponde a la misma traslación que el candidato.

Si todos los controles tienen éxito, usamos (TrasladoAfin) con $j=0$, retiramos los éxitos y pagamos $\delta$ para $E_i$ independientemente de los perfiles a tiempos $-L$ y cero que intervienen allí. El costo sumado es a lo sumo
$$
C_a\delta(1+L)^{a+1}(1+z)^a A_P
$$
por unión en $n$ y luego suma en $i$. Si el mayor índice fallido es $k<J$, usamos (TrasladoAfin) con $j=k+1$ y retiramos todas las condiciones excepto $E_i\cap F_{i,k}$. Dado el pasado hasta $-s_k$ y la máscara $b$, este evento cuesta a lo sumo $C_B\sqrt\delta\,s_k^{-B/2}$. El evento de (TrasladoAfin) ya es medible en esa información. Por tanto la contribución sumada sobre $i$ es a lo sumo
$$
C_{B,a}\sqrt\delta\,s_k^{-B/2}(1+s_{k+1})^{a+1}(1+z)^a A_P .
$$
Si el mayor índice fallido es $J$ basta la cota directa $C_B P\sqrt\delta\,s_J^{-B/2}$. Sumando con $B$ grande resulta (RaroAfin).

En particular, para $0<\theta\le1$, integrando respecto de $\theta e^{-\theta z}\,dz$,
$$
\mathbb E\sum_i\mathbf1_{E_i}w_i(h(0))
\le C_a\delta^{1/2}(1+L)^{a+1}\theta^{-a} A_P .
\tag{RaroPesoAfin}
$$

### 7.2. Sucesos raros y contactos de una sola máscara

En el mismo marco, para $0<\delta\le1$ se cumple
$$
\mathbb E\sum_i\mathbf1_{E_i}u_i(h(0))
\le C(1+L+\log(1/\delta))^{3/4}\delta^{1/4}.
\tag{RaroUno}
$$
Basta aquí que los $E_i$ trasladados en el tiempo sean previsibles, como sucede para conteos de marcas en las bandas deterministas de §6. No se emplea $A_P$ en esta estimación.

Escribamos $p_i=M(\Phi_i h,b)-M(h,b)$. Construimos una losa de duración $U$ con $h(0)$ directo ordinario, sus relojes e historias anteriores, y $b(U)$ traspuesto ordinario independiente. Consideramos los caminos óptimos entre esas dos fronteras. En una marca de $i$ a tiempo $s$ tal que
$$
p_i(h(s-),b(s))>0,
$$
todo camino óptimo debe cobrar la marca. En efecto, $b(s)$ usa sólo las marcas estrictamente posteriores, y retirando la marca el óptimo baja estrictamente por trasposición. Un camino que no la cobra seguiría disponible con el mismo premio. Esta implicación permite contar las marcas que cumplen la desigualdad sobre un solo camino óptimo, aunque haya empates. Por la identidad de inserción para el Poisson e independencia de $b(s)$ respecto del pasado,
$$
U\,\mathbb E\sum_i\mathbf1_{E_i}\mathbf1_{\{p_i>0\}}
\le \mathbb E\max_\pi \#\{\text{marcas cobradas por }\pi\text{ en que ocurre }E_i(s)\}.
$$
La esperanza izquierda incluye a $b$ ordinario independiente. En la derecha se admite cualquier camino de duración $U$ desde un origen en un período, y $E_i(s)$ usa la ventana anterior a la marca, sin incluir ésta.

La estimación de bloques de [multilineas.md](multilineas.md) §26.1, con $U=mL'$ y $L'\ge L$, acota la derecha dividida por $U$, en límite superior cuando $m\to\infty$, por
$$
C\left((L')^{3/2}\sqrt\delta+e^{-cL'}\right).
$$
Precisamos los cambios al incluir premios por quedarse. Para cada bloque y origen, el desplazamiento sigue dominado por la cadena que avanza en cada ocasión. Para $l\le K_1 L'$ la probabilidad de poder cobrar al menos $l$ veces con el indicador es a lo sumo $C(L')^2\delta+C e^{-cL'}$ por la misma unión sobre las primeras $4L'+1$ filas, incluyendo el origen. Para $l>K_1 L'$ la probabilidad de cobrar $l$ veces aun sin indicador es a lo sumo $2^l\mathbb P(\operatorname{Pois}(L')\ge l)\le C e^{-cl}$ tomando $K_1$ grande. Para cada palabra de $l$ decisiones de cobrar en la misma fila o en la siguiente, el itinerario que cobra en la primera ocasión compatible termina antes que cualquier realización de la palabra. Sus esperas son exponenciales independientes de tasa uno. La independencia entre bloques de la misma paridad y el número de listas de orígenes en §26.1 no cambian. Al descartar caminos con más de $2mL'$ avances se usa ahora Cauchy–Schwarz entre la probabilidad exponencial de que exista uno y el conteo total de marcas en toda la losa, a período fijo. Para la suma sobre $l$ se usa la misma dominación por $P$ veces las probabilidades por bloque antes de pasar al límite en $m$.

Elegimos $L'=C_0(1+L+\log(1/\delta))$ con $C_0$ grande. Por Cauchy–Schwarz en la suma y el espacio de probabilidad, y (TotalTres) de [multilineas.md](multilineas.md) §26,
$$
\begin{aligned}
\mathbb E\sum_i\mathbf1_{E_i}u_i(h(0))
&=\mathbb E\sum_i\mathbf1_{E_i}p_i\\
&\le \left(\mathbb E\sum_i p_i^2\right)^{1/2}
\left(\mathbb E\sum_i\mathbf1_{E_i}\mathbf1_{\{p_i>0\}}\right)^{1/2}
\le C(L')^{3/4}\delta^{1/4}.
\end{aligned}
$$
Esto prueba (RaroUno). La condición (CU) se emplea aquí para controlar los aumentos mediante (TotalTres).

## 8. Prueba de (CuentaAfin)

Fijamos $a=2\gamma+\varepsilon$. Elegimos $\xi<\alpha<1$ y $\kappa>2/(1-\alpha)$ de modo que $\kappa\alpha<a$. En el ensayo de §6 con $T=T_*\theta^{-\kappa}$, $K_0$ se fijará grande y después $T_*$ se tomará suficientemente grande. Cada densidad de cambio de ley $Z_i(u)$ para la banda reforzada desde $i$ hasta tiempo $u\le T$ cumple
$$
\mathbb E Z_i(u)^q\le C_q
$$
para cualquier orden fijo $q>1$. En efecto su momento es $\exp(V[(1+\lambda_*)^q-1-q\lambda_*])$, donde $V\le C T w(T)$ es el volumen reforzado. El exponente es a lo sumo $C_q \lambda_*^2 T w(T)$ para $\lambda_*\le1$, y este último producto tiende a cero uniformemente al aumentar $T_*$. Además hay $\chi>0$ con
$$
\mathbb P\{Z_i(u)>2\}\le C e^{-cT^\chi}.
\tag{DensAfin}
$$
En efecto $\log Z_i(u)$ está acotado por $\lambda_*(N_V-V)$ para $N_V$ Poisson de media $V$. Por Chernoff el exponente disponible en la cola es al menos $c\min(\lambda_*^{-1},(\lambda_*^2 T w(T))^{-1})$, que domina una potencia positiva de $T$ por la elección estricta de $\kappa$.

Para todo desplazamiento entero determinista $d$ se deduce
$$
\begin{aligned}
\mathbb E\sum_i Z_i(u)w_{i+d}(h(u))
&\le C_a(1+T)^{a+1}\theta^{-a}A_P,\\
\mathbb E\sum_i Z_i(u)u_{i+d}(h(u))
&\le C.
\end{aligned}
\tag{MediasAfin}
$$
En estas fórmulas la esperanza es de los relojes ordinarios con el directo ordinario. Para la primera integramos (RaroPesoAfin) en el nivel $x$ de la densidad con eventos $\{Z_i(u)>x\}$, duración $L=T$ y $\delta=\min(1,C_q x^{-q})$, $q>2$. Para la segunda, hasta nivel dos se usa (MasaTres). En el resto se integra (RaroUno) con $\delta=\min(1,C_q x^{-q},C e^{-cT^\chi})$. La función $(1+L+\log(1/\delta))^{3/4}\delta^{1/4}$ es a lo sumo $C(1+T)^{3/4}\delta^{1/8}$. Usando la media geométrica de las dos cotas de cola se obtiene una integral acotada para $q>16$. Los indicadores se trasladan en el tiempo tomando los conteos en bandas con extremos predecibles, sin incluir el instante de evaluación. El valor en extremos deterministas no afecta las esperanzas. El desplazamiento $d$ sólo requiere renumerar los sucesos.

Supongamos primero $P\ge K R_T$. En (SubirDos) sumamos sobre $i$ y promediamos. Para el fallo de (Ultima) el costo es $\le C_B P s_J^{-B}$ y se paga con $P\asymp s_J^\xi$. Para el mayor fallo de (LineaFija) en la escala $s_j$, procedemos exactamente como en §5.3 hasta tener el factor
$$
\mathbb E\sum_i\mathbf1_{\{\text{fallo en }i,j\}} w_{i+n}(h(s_j))
$$
para cada desplazamiento determinista admisible $n$. El evento sólo usa los relojes de la losa de duración $s_j$. Aplicamos (RaroPesoAfin) con $\delta\le C_B s_j^{-B}$, tomando $B$ grande para pagar tanto la unión sobre $n$ como la serie en $j$. Resulta para cualquier $A>0$ que
$$
\mathbb E\sum_i q_i(h)\le C_{a,A}T^{-A}\theta^{-a}A_P .
$$
En el segundo término de (SubirDos) la primera cota de (MediasAfin) se aplica por separado para cada $n$. En el último usamos la identidad de deriva de §6 con la segunda cota de (MediasAfin), sumando los $O(T^\alpha)$ desplazamientos de la banda a cada tiempo. Así
$$
\mathbb E\sum_i w_i(h)
\le \left(C_{a,A}T^{-A}+C_a T^{a+1+\alpha-K_0/2}\right)\theta^{-a}A_P
+C K_0 T^\alpha\log T .
$$
Tomamos $K_0$ grande y luego $T_*$ grande para que el coeficiente entre paréntesis sea menor que $1/(2e)$. El último término es $\le C_{a,T_*}\theta^{-a}$ porque $\kappa\alpha<a$. Para $P<K R_T$ no hace falta ninguna estimación de cambio de ley, pues $\mathbb E\sum_i w_i\le P\le K T^\xi\le C_{a,T_*}\theta^{-a}$.

Finalmente con $\theta=1/(1+z)$ el conteo esperado es a lo sumo $e\,\mathbb E\sum_i w_i$. Dividiendo por $(1+z)^a$ y tomando el supremo se obtiene $A_P\le A_P/2+C_{a,T_*}$. Ésta es una absorción a período fijo, con una constante final independiente del período. Prueba (CuentaAfin).
