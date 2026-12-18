# 090 · Una ganancia positiva en la dirección característica

15 de diciembre de 2026, versión 1. BD bilateral clásico en la recta con adhesión lateral, relojes independientes de Poisson de tasa uno, sin renovación en retornos. Usamos la ley ordinaria del ambiente. De las notas anteriores se requieren 001 v2 §§1–4, 002 v2 §4, 046 v1 §1, 082 v1 §§2–4, 085 v1 §6, 086 v1 §§6–13, 087 v1 §§1–3, 088 v1 §§1,2 y 6 y 089 v1 §§1–7. Se adapta la idea del conjunto de costes nulos de [Fluctuations and curvature in planar first-passage percolation, líneas 1758–1902](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex). Aquí se prueba la independencia de los impactos por la regla de pares y la separación de grupos enteros. Se usan dos losas en una suma de exponentes para descartar conexiones largas. No se necesita suponer un límite browniano espacial.

## 1. Resultado y control de una losa

Fijemos un compacto $K$ de pendientes interiores y ampliaciones compactas con margen. Para $q\in K$ escribimos $c=c(q)$, $h=h_T(q)$, $B=\sigma_T(q)$ y $L=B^2$ como en (620). Sea $m_T$ un entero más próximo a $cT$. Denotamos
$$
    Z(i,j)=H_{0,T}(i,j)+q(j-i)-Tv(q).
$$
Aquí $H=-\infty$ en inaccesibilidad. Para cada $A,D>0$ fijos hay $p>0$ y $T_0$ tales que para todo $q\in K$ y $T\ge T_0$,
$$
       \mathbb P\{\ \min_{|i|\le A L,\ |j-m_T|\le A L} Z(i,j)
                                          \ge D B\ \}\ge p .
 \tag{640}
$$
Todas las parejas de la caja se consideran en los mismos relojes. Se admite trasladar conjuntamente ambas ventanas por un entero determinista.

En coordenadas $x=i/L,\ y=(j-m_T)/L$ interpolamos bilinealmente la lectura $Z/B$ con piso cero aplicado antes de las correcciones. La denotamos por $\mathcal H_T(x,y)$. El piso no se necesita en ningún compacto salvo fallo exponencial por (10). Los campos son ajustados en la topología de convergencia uniforme en compactos. En efecto por (622) y (625), en toda caja fija los valores tienen acotadas las normas de cada orden fijo y los incrementos en la malla cuestan $C_p(|x-x'|^{1/2}+|y-y'|^{1/2})$ en $L^p$. Para distancias mayores que uno basta la cota puntual. La interpolación preserva el control ajustando la constante, por linealidad en cada lado de la malla y partición en tramos en ambas coordenadas. En las mallas diádicas de nivel $k$ de una caja fija la norma $p$ del máximo de diferencias vecinas cuesta $C_p 2^{2k/p-k/2}$. La suma con pesos $2^{\gamma k}$, $\gamma<1/2-2/p$, domina salvo constante el módulo Hölder de orden $\gamma$ por aproximación sucesiva de las dos puntas. Esto da el ajuste.

Para la regla de pares escribimos $Z^V$ con $P_T$ en vez de $H_{0,T}$, sin piso. Para $l\in\mathbb Z$ sea $I_l=[l,l+1]$. Uniformemente en $l,k$ enteros, para alguna constante $d>0$ y todo $z\ge1$,
$$
 \mathbb P\left\{\sup_{x\in I_l,\ y\in I_k}
       \frac{\max(Z(i,j),Z^V(i,j))}{B}+d|k-l|\ge z\right\}
                                      \le C_p z^{-p}.
 \tag{641}
$$
El supremo es sobre la malla. Se admite aumentar las celdas en dos sitios. Tomamos $p_\pm=q\pm h$. Para cualquier par,
$$
  Z(i,j)\le W_T(p_\pm;j)-Tv(p_\pm)
      +T[v(p_\pm)-v(q)\mp hc]\mp h(j-i-cT).
$$
Para $Z^V$ rige lo mismo con la corrección de la recta de pares dada tras (632). Por (619) el término de forma es $O(B)$, y (609) con paso $h$ a $p_\pm$ da coste $O(B)$ en cualquier norma fija en un sitio porque $U(p_\pm,h)\le C U(q,h)$. El máximo en la celda de salida cuesta lo mismo por (559) y el control de la corrección como en 089 §3. Para el último término se escoge el signo de $k-l$, usando $h L=B$. Esto prueba (641).

En particular en cualquier límite en ley $\mathcal H$ vale (641) para el supremo continuo de $\mathcal H$ en cada par de celdas, ajustando constantes. Basta aplicar la estimación en la malla ampliada, usar el acceso en la caja fija y pasar en los abiertos. En las dos coordenadas el campo es invariante en ley por traslación común, por aproximación con traslaciones enteras de la malla y ajuste. La ley está asociada en listas finitas de observaciones por monotonía en los relojes como en 089 §5, pasando primero con funciones continuas crecientes acotadas. Se tiene también asociación para sucesos de supremo estrictamente negativo en un compacto. Se aproxima por sucesos de supremo $\le-1/k$ y éstos por desigualdades en subconjuntos finitos de un denso, con aproximaciones continuas decrecientes de los indicadores. Finalmente para cada par determinista $(x,y)$,
$$
                         \operatorname{Var}\mathcal H(x,y)>0 .
 \tag{642}
$$
Esto resulta de (622) por convergencia de momentos, usando un punto de malla vecino y (625).

## 2. Separar dos familias de orígenes

Usamos aquí la regla $V$ y ofertas en enteros para cada una de dos familias finitas de sitios iniciales. Se puede sumar una constante distinta a cada familia. Todos los sitios de A quedan a la izquierda de los de C, con hueco $n$ entre los sitios extremos más próximos. Denotemos por $F,G$ los premios máximos, incluidos sus respectivos precios iniciales, con **un mismo** precio de llegada
$$
                          qy-\psi(y)-b
$$
donde $b$ es constante, $\psi$ tiene constante de Lipschitz $\lambda\le1/4$ suficientemente pequeña según el compacto. Sea $\Delta=F-G$ y $\mathcal C$ el suceso de que los dos máximos admitan un destino óptimo común. Ponemos $U_z=\max(F,G+z)$ y denotamos por $U_z^{\rm sig}$ la misma lectura tras mover una unidad a la izquierda todos los sitios de A sumando $q$ a sus precios iniciales, sin cambiar la penalización terminal.

Para cada intervalo finito $I$ y $\zeta>0$, si
$$
           \int_I\mathbb P\{\mathcal C,\ 1/8<\Delta-z<1/4\}\,dz\ge\zeta
$$
y $n\ge n_0(\zeta)$, se cumple
$$
       \int_I\big(\mathbb E U_z^{\rm sig}-\mathbb E U_z+\lambda\big)\,dz
                                                       \ge\epsilon(\zeta)>0 .
 \tag{643}
$$
Las constantes son uniformes en los precios, $b$, $\psi$, $T\ge2$ y la cantidad de sitios de cada lado.

Detallamos la extensión de (601). El orden de clases en 082 §3 sólo usa la separación inicial de las dos clases y las comparaciones estrictas, válidas para casi todo $z$ por los precios enteros salvo constante de clase. Por el acoplamiento predecible de 082, en el nuevo ambiente $U_z^{\rm sig}\ge U_z-\lambda$ ya que sólo se pierde a lo sumo $\lambda$ al desplazar el destino de una ganadora de A. En el evento de la integral, la diferencia de alturas en el menor destino óptimo común es $g_0=\Delta-z$. Se elige hacia atrás una ruta óptima de C hasta allí por el desempate local de 087 §2. A lo largo de ella la diferencia de alturas, incluida la suma $z$ a C, es no decreciente en sentido directo y todos sus valores finitos están en $g_0+\mathbb Z$. La prueba de la primera marca de cambio se conserva literalmente. Antes hay dos victorias estrictas en los sitios vecinos, después el sufijo es también óptimo de A.

En el análisis de (602) por Mecke sin la marca las dos listas son máximos de premios de sitios de partida en cada grupo, con sus precios salvo constantes de clase. El dato en el sentido invertido tiene gradientes en una banda de radio $\lambda$ en torno a $-q$. Se aplica (575) con $\mathfrak C=1$ porque los grupos de destinos invertidos están separados, a tiempo común y con una sola clase de residuos por grupo. Con peso uno, (581) y el argumento de edades cortas de 087 §2 prueban (603) sin coste por el cardinal. Para descartar el cambio en la primera unidad, los dos conos deben llegar a distancia uno. La unión se paga contando desde los dos extremos interiores. En cada lado, desde un sitio a distancia $l$ del extremo, se necesitarían al menos $(n-1)/2+l$ pasos para alcanzar la zona central si es ese lado el que cubre la mitad del hueco. La suma de las colas factoriales sobre $l\ge0$ tiende a cero. Como en 087 la longitud por ambiente es a lo sumo $1/8$.

Al desplazar la marca con los descendientes inmediatos, los máximos de cada grupo y los desempates se conservan por la conmutación de operaciones disjuntas. Con el silencio obtenido se usa el mismo número $2+\lceil\sup_K|q|\rceil$ de marcas auxiliares de 087 §3. El sufijo mejorado termina en $y-1$ desde la clase C y gana sobre $U_z$ al menos
$$
         1+\lceil\sup_K |q|\rceil-g_0-q+\psi(y)-\psi(y-1)
                                        \ge 1/2 .
$$
La integración en (603) y el coste de la transformación de 087 §3 no dependen del número de sitios. Esto da (643).

## 3. Los orígenes de premio nulo bajo un techo hipotético

Supongamos que para alguna sucesión $T\to\infty$ y $q\in K$ el campo del §1 converge a un límite con
$$
                 \mathcal H(x,y)\le0\quad\text{para todo }x,y
                                     \quad\text{casi seguramente}.
 \tag{644}
$$
Para un intervalo compacto $Y$ sea $\mathcal Z_Y$ el conjunto cerrado de $x$ tales que $\mathcal H(x,y)=0$ para algún $y\in Y$. Si $I,J$ son intervalos compactos con $\max I<\min J$, los sucesos
$$
        \{\mathcal Z_Y\cap I\ne\varnothing\},\qquad
        \{\mathcal Z_Y\cap J\ne\varnothing\}
 \tag{645}
$$
son independientes. Se admiten intervalos puntuales.

Para probarlo fijemos $a,a'$ entre $I,J$ con $\max I<a<a'<\min J$. A tiempo cero de la regla $V$ se eligen los sitios $i$ con $|i|\le T^2$, respectivamente $i/L\le a$ y $i/L\ge a'$, con ofertas
$$
   f_I(i)=\lfloor-qi-B\operatorname{dist}(i/L,I)\rfloor,\qquad
   f_J(i)=\lfloor-qi-B\operatorname{dist}(i/L,J)\rfloor.
$$
En el experimento $l=0,\dots,M=\lceil B\rceil$ se ubican las primeras en $i-l$ con valor $f_I(i)+ql$ y se dejan las segundas sin cambiar. El precio terminal es
$$
               qj-Tv(q)-B\operatorname{dist}((j-m_T)/L,Y) .
$$
Llamemos $F_l,G$ a los máximos de cada grupo y $U_{l,z}$ al combinado con $z$ sumado al segundo grupo. Las pendientes de la penalización terminal tienen módulo $\le1/B$.

Para toda sucesión de $l$ se tiene la convergencia conjunta
$$
 \begin{aligned}
   F_l/B&\ \Longrightarrow\
       S_I=\sup_{x\le a,\ y\in\mathbb R}
          \{\mathcal H(x,y)-\operatorname{dist}(x,I)
                                       -\operatorname{dist}(y,Y)\},\\
   G/B&\ \Longrightarrow\ S_J ,
 \end{aligned}
 \tag{646}
$$
donde $S_J$ usa $x\ge a'$ y la distancia a $J$. En efecto, tras la corrección afín sólo quedan las dos distancias y un error de redondeo de a lo sumo $1/B$. La restricción de A se traslada $l/L=o(1)$ y la variación de la distancia inicial es $\le l/L$. Por (641) fuera de una caja de radio fijo grande la probabilidad de que el máximo corregido en unidades de $B$ supere $-R$ es pequeña para cualquier $R$ fijo. En la suma sobre celdas de índices $u,v$ basta descontar $|u|+|v|-C$ de las dos penalizaciones y sumar colas de orden mayor que dos. Una pareja fija de malla aproximando extremos interiores tiene premio acotado en probabilidad por (622) y (630), también en $V$ en acceso. En cada caja compacta el techo de $Z^V$ se compara con el de $Z$ por (275) con desplazamiento de salida de a lo sumo una unidad y coste $O(1)$, y se aplica el ajuste de §1. Para la cota inferior basta una malla finita densa con $x$ estrictamente del lado correspondiente. En esas parejas (630) y acceso transfieren las lecturas con error $o_{\mathbb P}(B)$. Refinar la malla y después aumentar la caja da (646), incluyendo la convergencia conjunta por las mismas comparaciones. Los supremos se alcanzan casi seguramente por la suma de colas para el límite. Bajo (644) los sucesos de (645) son precisamente $S_I=0$ y $S_J=0$.

Sea $J_\delta=[-3\delta B,3\delta B]$, $0<\delta<1$ fijo. Promediando las respuestas del §2,
$$
 \begin{aligned}
 &\frac1M\sum_{l=0}^{M-1}\int_{J_\delta}
   \left(\mathbb E U_{l+1,z}-\mathbb E U_{l,z}+1/B\right)\,dz\\
 &\hspace{12mm}=\int_{J_\delta}
   \left(\frac{\mathbb E U_{M,z}-\mathbb E U_{0,z}}{M}+1/B\right)\,dz
      \le C\delta .
 \end{aligned}
 \tag{647}
$$
En efecto comparamos los dos términos finales en el mismo campo. Si el origen $i-M$ sigue en el soporte inicial, $f_I(i)+qM\le f_I(i-M)+M/B+1$. Los nuevos sitios al extremo izquierdo están más allá de $-T^2$. Para precisar que su contribución es despreciable, en esos sitios la penalización inicial es al menos $T^2/(2B)$ para $T$ grande. Desde cada uno, el premio antes de penalizaciones, corregido por la pendiente, está acotado por $C(T+N)$ con $N$ el largo máximo de listas iniciadas allí, de cola exponencial desde $C_0 T$ por (562). Hay $M$ sitios nuevos. Un candidato desde la segunda familia que permanece en un sitio de orden $O(T)$ vale al menos $-C T$ aun con el precio de $J_\delta$. Así la contribución positiva al comparar tiene media $o(1)$, porque $T^2/B\gg T$. Esto prueba (647). El error unitario de redondeo se paga una sola vez tras $M$ traslaciones.

Tomemos $l$ determinista que minimice el sumando integrado en (647). Por (643), para esta elección,
$$
 \lim_{\delta\downarrow0}\limsup_{T\to\infty}
 \mathbb P\{\mathcal C_l,\ |F_l|,|G|\le\delta B\}=0 .
 \tag{648}
$$
Aquí $\mathcal C_l$ pide un destino óptimo común. En efecto en ese evento el intervalo $1/8<F_l-G-z<1/4$ está dentro de $J_\delta$ para $T$ grande. Una probabilidad mayor que $\epsilon_0>0$ habilitaría (643) con $\zeta=\epsilon_0/8$ y contradiría (647) para $\delta$ pequeño. Los soportes distan al menos $(a'-a)L\to\infty$ y la constante $ql$ es común a la familia.

Si los dos máximos no tienen destino óptimo común, sus rutas óptimas no pueden coincidir en un sitio al mismo tiempo, pues en todo punto común los dos sufijos tienen que ser óptimos con el mismo precio terminal. Se puede entonces elegir certificados por marcas disjuntas. En una marca de pares usada por las dos rutas sin encuentro, dos saltos en sentidos opuestos son imposibles, ya que las dos permanencias con intercambio de sufijos mejoran el total en uno. Si la usan permaneciendo, la de la derecha puede omitirla. Aplicamos la desigualdad de ocurrencia disjunta de 086 §6 a $\{F_l\ge-\delta B\}$ y $\{G\ge-\delta B\}$, crecientes por adición de marcas. Por (646) y (644), la probabilidad de exceder $\delta B$ en una de las lecturas tiende a cero. Pasando al límite por valores de $\delta$ de continuidad de ambas marginales y usando (648), se obtiene
$$
        \mathbb P\{S_I=S_J=0\}
                  \le\mathbb P\{S_I=0\}\mathbb P\{S_J=0\}.
$$
La asociación da la cota opuesta. Esto prueba (645).

La independencia vale también para las proyecciones en la coordenada terminal cuando se prescribe el intervalo de partida. En efecto el campo límite tiene la misma ley después del cambio $(x,y)\mapsto(-y,-x)$. Para cada colección fija de parejas se usa (630) con acceso para pasar a $P_T$, se traspone simultáneamente por inversión temporal y se refleja el espacio de la regla **clásica** tras volver por (630). Más precisamente $P_T(i,j)$ y $P_T(j,i)$ tienen igual ley conjunta al trasponer toda la lista. En $H_T(j,i)$ la reflexión seguida de traslación da $H_T(m_T-j,m_T-i)$ en ley, y la corrección $q(j-i)$ se conserva. La aproximación en los sitios vecinos se justifica por (625). No hace falta simetría espacial de $V$.

## 4. Dos losas no se pueden unir con coste nulo

Seguimos bajo (644). Para cada intervalo compacto $Y$, $\mathcal Z_Y$ es casi seguramente localmente finito y no contiene ningún punto **prefijado** con probabilidad positiva. En primer lugar para todo $x$ fijo la probabilidad de que $x$ no esté en $\mathcal Z_Y$ es positiva. Para cada $y\in Y$, (642) y (644) dan probabilidad positiva de valor estrictamente negativo. Por continuidad se tiene esa propiedad para el supremo sobre algún entorno compacto de $y$ con $x$ fijo. Un subcubrimiento finito y la asociación de los sucesos decrecientes dan el resultado.

Si un $x$ prefijado fuera alcanzado con probabilidad $p>0$, para $Y'=Y+[-1,1]$ todos los puntos de una sucesión de sitios distintos tendiendo a $x$ tendrían probabilidad de impacto $\ge p$ por traslación, tomando la sucesión a distancia menor que uno. Por independencia dos a dos de (645), la probabilidad de no tener ningún impacto entre $m$ de ellos es $\le1/(mp)$ por la varianza de la cuenta. Se obtendrían impactos arbitrariamente próximos casi seguramente, por lo que $\mathcal Z_{Y'}$ contendría a $x$ casi seguramente al ser cerrado. Esto contradice el primer paso para $Y'$.

Cada punto tiene por tanto un entorno compacto $I_0$ de probabilidad de ausencia positiva por cierre y continuidad de probabilidades. Contemos por $N_k$ las piezas alcanzadas entre las $2^k$ partes iguales de $I_0$. Sus indicadores son independientes dos a dos, encogiendo ligeramente y pasando al límite ya que los extremos fijos no se alcanzan. Así si $\mathbb E N_k>0$,
$$
      0<\mathbb P\{\mathcal Z_Y\cap I_0=\varnothing\}
                                      \le1/\mathbb E N_k.
$$
Como $N_k$ aumenta casi seguramente hasta el número de puntos se obtiene finitud en $I_0$. Un subcubrimiento finito da la afirmación local. Lo mismo vale para la proyección terminal por la simetría de §3.

Sean $\mathcal H_1,\mathcal H_2$ dos copias independientes de $\mathcal H$. Para tres celdas unitarias $I_i,I_j,I_k$ se sigue
$$
   V_{ijk}=\max_{x\in I_i,\,y\in I_j,\,z\in I_k}
          \{\mathcal H_1(x,y)+\mathcal H_2(y,z)\}<0
                          \qquad\text{casi seguramente}.
 \tag{649}
$$
En efecto la proyección terminal de los ceros de la primera losa en esa caja es finita casi seguramente. Condicionalmente en la primera, ninguno de esos sitios pertenece a la proyección inicial de los ceros de la segunda. Usamos que el máximo se alcanza y que ambos sumandos son no positivos.

El argumento que excluye caminos largos se reduce ahora a una serie sumable. Por (641) y (644), para $\lambda\ge1$,
$$
       \mathbb E\exp(\lambda\sup_{I_i\times I_j}\mathcal H)
                                       \le C(1+|j-i|)^{-3}.
$$
Basta separar en $-d|j-i|/2$ y usar (641) con $p=3$ para distancias grandes. El exponente de la suma de los dos supremos da una mayorante de esperanza sumable en $j,k$ a $i$ fijo por independencia. Por (649) y traslación,
$$
             a(\lambda)=\sup_i\sum_{j,k\in\mathbb Z}
                           \mathbb E e^{\lambda V_{ijk}}
                                     \ \longrightarrow\ 0 .
 \tag{650}
$$
Para $2m$ copias independientes, un camino de $x_0=0$ a cualquier $x_{2m}$ con premio total $\ge-b$ determina una lista de celdas a cada paso, iniciada en $I_0$. Se acota su premio cada dos pasos por un $V$ con esas celdas en las losas correspondientes. Markov exponencial y suma sobre listas dan la cota
$$
        \mathbb P\{\exists x_1,\dots,x_{2m}:
                 \sum_{l=1}^{2m}\mathcal H_l(x_{l-1},x_l)\ge-b\}
                                 \le e^{\lambda b}a(\lambda)^m .
 \tag{651}
$$
Se puede sumar desde el último par de pasos sin ninguna restricción transversal.

Sin embargo para $\Theta=1/(2+\alpha)<1/2$ y $b=C m^\Theta$ con $C$ fijo grande, el primer miembro de (651) es al menos $1/2$ para cada entero $m$. Para comprobarlo fijamos $m$ y tomamos en BD clásico $2m$ losas sucesivas de duración $T$ con origen de las coordenadas transversales en $l m_T$ en el corte $lT$. Por (622) en la losa completa y $\sigma_{2mT}\le C(2m)^\Theta B$ de 088 §6, salvo probabilidad $\le1/4$ existe una conexión de $0$ al entero más próximo a $2m c T$ de premio corregido $\ge-b B$. Se incluyó el fallo de acceso en el coste. Por (609) para la recta en esa duración toda conexión así se queda en una ventana de radio $C_m L$ alrededor de la característica salvo probabilidad $\le1/4$. El centro de cada corte cambia sólo en $O(m)$ por redondeo. Cortar la ruta da por suma de las correcciones una lista de posiciones en un compacto fijo para ese $m$ y suma de premios de los núcleos normalizados con piso $\ge-b$. Los campos de las losas convergen conjuntamente a las copias independientes. La condición de existencia de una lista en el compacto, con $x_0=0$ y suma $\ge-b$, es cerrada para convergencia uniforme allí, pues el máximo es continuo en la lista de campos. Se obtiene la cota inferior anunciada. Escoger primero $\lambda$ con $a(\lambda)<1$ y después $m$ grande contradice (651). Esto descarta (644).

## 5. Corregir el desplazamiento

Al no poder darse (644), existen $A_1,\zeta,p_1>0$ fijos tales que, para toda pendiente del compacto y $T$ grande, hay un desplazamiento entero determinista $l$ con
$$
                  |l-cT|\le A_1 L,\qquad
                  \mathbb P\{Z(0,l)\ge\zeta B\}\ge p_1 .
 \tag{652}
$$
Si no, se podría tomar una sucesión con $A_1\to\infty$, $\zeta,p_1\downarrow0$, y extraer el límite de §1. Cada pareja racional tendría premio límite no positivo por traslación, acceso y aproximación desde la malla. La continuidad daría (644).

Vamos a producir una ganancia central para una duración múltiplo **fijo** de $T$. Sea $J$ un entero grande, y tomemos $k$ losas independientes de duración $T$ en las que exigimos el éxito de (652) al recorrer el mismo desplazamiento $l$ en cada paso. Terminan en $kl$ con probabilidad al menos $p_1^k$ de sumar $k\zeta B$ en premio corregido. Con $N=(J+1)k$, el resto de duración $JkT$ ha de recorrer $d=m_{NT}-kl$. Por tanto
$$
                |d/(JkT)-c|\le (A_1+1) U(q,h)/J .
$$
Sea $p$ el precio con $c(p)=d/(JkT)$. Existe en el compacto ampliado y se tiene
$$
                       |p-q|\le C J^{-1/\kappa}h .
$$
En efecto a distancia $s\le h$ la variación a cada lado es al menos $d_0(s/h)^\kappa U(q,h)$ por (619). Tomamos $J$ grande para que la distancia requerida sea $\le h$ y usamos continuidad. La pérdida de centro, respecto de la tangente a precio $q$, es
$$
 0\le JkT[v(q)-v(p)]+(p-q)d
      \le |p-q|\,|d-cJkT|\le C J^{-1/\kappa} k B .
$$
Fijamos $J$ para que sea $\le k\zeta B/4$. Además $U(p,h)\asymp U(q,h)$ por duplicación e inclusión, así que $\sigma_T(p)\asymp B$ por monotonía de la ecuación de (620) y el factor cuadrático de su producto. Por 088 §6 se tiene $\sigma_{JkT}(p)\le C(Jk)^\Theta B$. La cota superior de (622) y (10) en la losa restante aseguran con probabilidad al menos $1/2$ una pérdida adicional de a lo sumo $C'(Jk)^\Theta B$. Al fijar $k$ grande se paga con otro $k\zeta B/4$.
Por independencia y uniformidad queda, tras sustituir el tiempo $S=NT$ y usar $\sigma_{NT}(q)\le C N^\Theta B$,
$$
 \mathbb P\{H_{0,S}(0,m_S)+qm_S-Sv(q)\ge b_0\sigma_S(q)\}
                              \ge p_0,\qquad b_0,p_0>0 .
 \tag{653}
$$
Vale para todo $S$ real suficientemente grande, porque $N$ es un entero fijo común y se puede usar $T=S/N$.

## 6. Amplificar y cubrir la caja

Tomemos $m$ losas consecutivas iguales en la mitad central de $[0,T]$, cada una de duración $s=T/(2m)$. En cada losa exigimos la conexión de (653) con desplazamiento $m_s$ desde la punta prevista. Se obtiene premio corregido total al menos
$$
               m b_0\sigma_s(q)\ge d_0 m^{1-\Theta} B
$$
con probabilidad $\ge p_0^m$ para $m$ fijo y $T$ grande. Elegimos la primera punta en el entero más próximo a $cT/4$. La última dista a lo sumo $m+1$ de $3cT/4$.

En los dos cuartos restantes las escalas de (620) son comparables a las de duración $T$. Todas las conexiones desde la primera ventana de (640) a la primera punta, y desde la última punta a la ventana final, se hallan en un compacto en las coordenadas de §1 para esos cuartos, con margen independiente de $m$ al tomar $L\ge m+2$. Por (622), (625) y acceso, con probabilidad al menos $1/2$ en cada cuarto todas las conexiones pedidas son posibles y tienen premio corregido $\ge-C_A B$, con $C_A$ fijo antes de elegir $m$. Basta tomar $m$ grande para que $d_0 m^{1-\Theta}\ge D+2C_A$ y después $T$ grande. La independencia temporal y la aditividad de la corrección demuestran (640).

La prueba da una probabilidad positiva uniforme para cada nivel fijo. No identifica una ley límite ni presupone que los óptimos de los distintos pares hayan de coincidir en un camino común.
