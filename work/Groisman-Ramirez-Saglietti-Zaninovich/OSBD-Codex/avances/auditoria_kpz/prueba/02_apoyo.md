# Un apoyo único para cada dirección

Fijemos $c\in(0,1)$. Para un camino definimos la posición transversal $y(u)=i(u)-cu$ y el exceso aditivo
$$
 Z_r=W-G(c)\Delta t+r\Delta y=W+r\Delta i-v(r)\Delta t,\qquad r\in I_c .
$$
Probaremos que $I_c$ es un punto. El esquema de cruces y etapas procede de Janjigian, Rassoul-Agha y Seppäläinen, [*Differentiability of the shape function in the planar corner growth model*, v1](https://arxiv.org/pdf/2611.33433v1), §§3–7, en particular proposición 4.4 y lema 5.2. Damos el argumento para la regla de acceso de OSBD. En este capítulo la dirección es fija.

## Cruces de duración prescrita

Para $R,\epsilon>0$ y $r=r_\pm$,
$$
 \lim_{s\to\infty}\sup_{n>0,\,a,z\in\mathbb R}
 \mathbb P\{\exists\,\pi\text{ en }[a,a+n],\ |y-z|\le Rs
               \text{ en todo el tramo},\ Z_r>\epsilon s\}=0 .
 \tag{Cruce}
$$
Basta $a=z=0$ aumentando el radio en una unidad de escala por las traslaciones enteras en espacio. La cota se transmite a todas las pendientes del intervalo por linealidad.

Usamos este hecho elemental. En la malla cuadrada con pasos positivos de coordenada, si para todo conjunto finito $E$ la probabilidad de que todos sus vértices estén cerrados es $\le q^{|E|}$, para $q$ bastante pequeño hay probabilidad positiva de camino infinito abierto desde el origen. En efecto, si el origen está abierto y no hay tal camino, la región alcanzable es finita por ramificación finita. La frontera exterior de la unión de cuadrados unidad centrados en sus vértices admite un recorrido cerrado de aristas distintas con el conjunto a izquierda. Se sigue la cara no acotada del grafo conexo de todos los lados, en el que ninguna arista es puente porque pertenece a un cuadrado. Puede repetirse un vértice. De $m$ lados del recorrido, exactamente $m/2$ tienen normal exterior positiva en una coordenada por cierre. Los vecinos por esos lados están cerrados y cada uno se usa a lo sumo dos veces. Hay $\le C m^2 4^m$ recorridos por la distancia al origen y las elecciones de paso. Basta tomar $q$ con $q+\sum_{m\ge4}C m^2 4^m q^{m/4}<1$.

Si (Cruce) falla, en alguna sucesión $s\to\infty,n=n_s$ la probabilidad es $\ge p>0$. Usemos $e=1$ para el extremo mayor y $e=-1$ para el menor. Elegimos $m$ con $(1-p)^m\le q/2$, $D>2R+4$, $A=4mD$. En el vértice $(k_1,k_2)$ de capa $k=k_1+k_2$ empezamos en $t_k=k(n+Ls)$, con $L$ por fijar. Colocamos $m$ copias del tubo en las posiciones transversales
$$
 \lfloor ct_k+e[A(k_1+2k_2)+lD]s\rfloor-ct_k,\qquad 1\le l\le m .
$$
Pedimos éxito en alguna copia. Las pruebas usan regiones disjuntas dentro de una capa y tiempos disjuntos entre capas. Cada marca necesaria está en el tubo en el instante de su cobro.

En los $Ls$ siguientes pedimos conexión de toda fila terminal posible de esas copias a toda fila inicial de ambos sucesores, con $Z_r\ge-\epsilon s/2$. Para cada desplazamiento transversal $b$ se tiene $0<eb\le4As$ para $s$ grande. Las derivadas laterales de $G$ permiten tomar $L$ grande para que las direcciones pertenezcan a un compacto interior y
$$
 Ls\,G(c+b/(Ls))\ge Ls\,G(c)-rb-\epsilon s/4 .
$$
Por (Forma) con tolerancia $\epsilon/(4L)$ y unión sobre $O_m(s^2)$ parejas, la probabilidad de fallo tiende a cero. El ensayo sólo usa filas entre los extremos por monotonía. La anchura transversal necesaria es $O_{A,L,R}(s)$. Podemos colorear los vértices de la capa por $k_2$ módulo $B$ para un $B$ fijo, de modo que estas pruebas sean independientes dentro de un color, también entre capas. Son independientes de todos los ensayos de cruces.

Declaramos abierto un vértice si cumple los dos requisitos. Para $s$ grande el segundo falla con probabilidad $\le(q/2)^B$. En cada partición de $E$ según el tipo de fallo, retenemos del segundo tipo el color más numeroso, al menos la fracción $1/B$. La suma sobre particiones da la cota $q^{|E|}$. Con probabilidad positiva podríamos por tanto concatenar indefinidamente y obtener a tiempo $k(n+Ls)$ un exceso $\ge k\epsilon s/2$ en uno de $O_{s,n}(k+1)$ destinos. Contradice (Forma) para origen libre, con tolerancia fija $\epsilon s/(4(n+Ls))$ al crecer $k$.

## La longitud que permite prolongar

Sean $r_0=(r_-+r_+)/2$, $K>0$ y $0<q_0<1$. Denotemos por $P_s(n)$ la probabilidad de algún camino en $[0,n]$ con $|y|\le3s$ y $Z_{r_0}\ge-Ks$. Tomamos el **primer** entero $N(s)\ge1$ con $P_s(N(s))\le q_0$. Para $s$ grande existe y
$$
 N(s)/s\to\infty,\qquad N(s)\le\lceil s^3\rceil .
 \tag{Longitud}
$$
En efecto, hasta $n=\delta s$ con $\delta$ pequeño basta quedarse. Para $\delta s<n\le Cs$ dividimos en más de $4C+2$ trozos iguales, en número fijo, imponiendo las filas $\lfloor cu\rfloor$ en los cortes. Por monotonía se respeta el tubo. Por (Forma), con tolerancia $K/(4(C+1))$, y continuidad de $G$, la pérdida total cumple el requisito salvo error que tiende uniformemente a cero.

Para $n=\lceil s^3\rceil$ agregamos en el tubo una intensidad independiente $\gamma=(2K+4)/s^2$. El segundo momento de la densidad es $\le\exp(\gamma^2(6s+2)n)=O_K(1)$. Sobre el suceso original fijamos un camino testigo por enumeración y cobramos a lo largo de él todas las marcas nuevas, permaneciendo en ellas. Dado el ambiente original ganamos una $\mathrm{Pois}(\gamma n)$, mayor que $(K+1)s$ salvo $o(1)$. Por Cauchy–Schwarz $P_s(n)(1-o(1))$ está acotada por una constante por la raíz de la probabilidad original de un cruce con $Z_{r_0}>s$. Se aplica (Cruce).

Tomemos $s=2^k$ por mínimos sucesivos de $N(2^k)/2^{4k}$ desde un $k_0$ suficientemente grande. Hay infinitos y, para $s_j=2^{-j}s\ge2^{k_0}$,
$$
 N(s_j)\ge2^{-4j}N(s).
 \tag{Récord}
$$

## Dos tiempos elegidos por el camino

Sobre esta sucesión, con $n=N(s)$, para $C,R,\epsilon>0$ fijos,
$$
 \sup_{a,z}\mathbb P\{\exists\,[u,v]\subset[a,a+Cn],\
   \exists\,\pi\text{ allí},\ |y-z|\le Rs,\
   \max(Z_{r_+},Z_{r_-})>\epsilon s\}\longrightarrow 0.
 \tag{Subtramo}
$$
Reducimos a $a=z=0$, $C\ge1$. Sea $Cn\le2^h<2Cn$, $l_j=2^{h-5j}$ y $j_*$ el último índice con $l_j\ge s^{9/10}$. Así $j_*\to\infty$, $2^{j_*}=O(s^{21/50})$, $s_j\ge c_1s^{29/50}$ para $j\le j_*$. Desde un entero fijo $J$ grande, $l_j<N(s_j)$ por (Récord).

Sea $\zeta=\min(c,1-c)/20$ y $d_j=\min(s_j,\zeta l_j)$. En cada intervalo de malla de paso $l_j$ contenido en $[-2^{h+1},3\cdot2^h]$ y para cada múltiplo $b$ de $d_j$ con $|b|\le(R+2)s$, pedimos conexión entre **todas** las filas extremas con $|y-b|\le2d_j$, de costo y desvío acotados por
$$
 \max\{-Z_{r_-},-Z_{r_+},\sup|y-b|\}\le C_2(j+1)s_j .
 \tag{Red}
$$
La probabilidad total de excepción es $\le C_3 e^{-J}+o_s(1)$, con constantes independientes de $J$. Para probarlo, los números de intervalos y centros son cada uno $O(2^{5j})$ pues $n\ge s$. Tomemos $M_j=\lceil A(j+1)\rceil$ con $A$ tal que $\sum_{j\ge J}2^{10j}(1-q_0)^{M_j}\le C e^{-J}$. Sea $\lambda_j=\lceil B(j+1)s_j\rceil$ con $B$ tan grande que $(8M_j+7)s_j+2\le\zeta\lambda_j$.

Si $l_j\le 2\lambda_j$, las velocidades pedidas distan a lo sumo $4\zeta$ de $c$ y basta acceso, por no negatividad del premio y monotonía de la fila. En otro caso, en el intervalo central dejando $\lambda_j$ a cada lado, colocamos $M_j$ tubos de radio $3s_j$ con centros $b+8m s_j$ para $1\le m\le M_j$, redondeados de forma que en el comienzo central la fila del centro sea entera. Las pruebas son independientes, con probabilidad de éxito mayor que $q_0$ por ser la duración un entero positivo menor que $N(s_j)$. En un éxito se pierde a lo sumo $(K+6|r_+-r_-|)s_j$ en ambos apoyos. En cada borde conectamos todas las filas consultadas a todas las posibles del tubo con la orientación correspondiente. Las velocidades distan a lo sumo $\zeta$ de $c$ y el costo y desvío son $O(\lambda_j)$. El fallo de acceso en cualquiera de las construcciones es despreciable por unión polinómica y duraciones $\ge c_2 s^{29/50}$. Los fallos centrales se suman con la elección de $M_j$.

Para prolongar hacia el futuro desde un punto $(i,u)$ de transversal $y$, nos quedamos hasta $\lceil u\rceil$ y llegamos al primer múltiplo $t'$ de $l_{j_*}$ posterior o igual a $\lceil u\rceil+l_{j_*}$ en la fila $\lfloor ct'+y\rfloor$. Hacia el pasado usamos $\lfloor u\rfloor$ y el último múltiplo anterior o igual a $\lfloor u\rfloor-l_{j_*}$. Las parejas entre tiempos enteros se piden simultáneamente por acceso, con un número polinómico de pruebas y duraciones entre $l_{j_*}$ y $2l_{j_*}$. La pérdida y el desvío son $O(l_{j_*})=o(s)$. Enlazamos después cada malla con la anterior en el sentido de la prolongación, hasta $J$, con a lo sumo 31 pasos por nivel. Usamos siempre la misma transversal de partida, redondeando la fila en cada tiempo. El múltiplo $b$ más próximo a esa transversal sirve en (Red) porque $d_j$ diverge uniformemente. Los tiempos caben en la extensión prevista. En cada lado el costo y el desvío relativos al punto de partida son a lo sumo
$$
 C_4 s\sum_{j>J}(j+1)2^{-j}+o(s).
$$
Fijamos $J$ grande para que sean $\le\min(1,\epsilon/4)s$. Un éxito en (Subtramo) daría entonces un cruce de exceso $>\epsilon s/2$ dentro de radio $(R+1)s$ entre una de $O(2^{10J})$ parejas de tiempos deterministas. Aplicamos (Cruce) a $J$ fijo y luego enviamos $J$ a infinito.

## Etapas y repeticiones

Supongamos $\kappa=(r_+-r_-)/2>0$. Fijemos $K=\kappa$, $h_0=\kappa s/4$ y $q_0$ tan pequeño que $30(4q_0)^{1/10}<1$. Usamos $n=N(s)$ como en (Subtramo). Para la celda inicial $mn\le u<(m+1)n$, $bs\le y<(b+1)s$, la caja asociada tiene intervalo $[mn,(m+3)n]$ y radio $3s$ alrededor de $\lfloor c(m+1)n+bs\rfloor-c(m+1)n$. El ensayo es la unión de dos condiciones sobre caminos contenidos en ella.

1. En el intervalo completo del medio hay uno con $Z_{r_0}\ge-4h_0$.
2. En algún subintervalo hay uno con $\max(Z_{r_-},Z_{r_+})>h_0$.

La probabilidad es $\le2q_0$ para $s$ grande por traslación exacta en la primera condición y (Subtramo) en la segunda.

En un camino desde cero hasta tiempo $T$ terminamos cada etapa a las $2n$ unidades de duración o al primer desplazamiento transversal de módulo al menos $s$, lo que ocurra antes. Quedan $M\ge T/(2n)-1$ etapas completas y un resto posiblemente vacío. Hay sólo finitos saltos y la deriva entre ellos es $-c$. El desplazamiento transversal hasta cada terminación es a lo sumo $s+1$ en módulo, por lo que la etapa cabe en su caja. Una etapa completa con $Z_{r_0}>-2h_0$ certifica su ensayo. Para salida transversal usamos $\max Z_{r_\pm}=Z_{r_0}+\kappa|\Delta y|$. Para salida temporal, si pierde más de $4h_0$ en el intervalo del medio, una de las otras dos piezas supera $h_0$ en el precio medio.

En cada etapa y en el resto reiniciamos el conteo del exceso medio cada vez que supera $h_0$. Cada fragmento así cerrado da un certificado propio de la segunda condición y gana a lo sumo $2h_0$ porque los saltos son $\le1+|r_0|$ y el exceso decrece entre marcas. Sea $D$ su número, aumentado a uno si era cero en una etapa completa de exceso $>-2h_0$ usando el certificado anterior. Así
$$
 Z_{r_0}(\text{etapa})\le-2h_0+5h_0D,\qquad
 Z_{r_0}(\text{resto})\le h_0+5h_0D.
$$
Los certificados usan marcas disjuntas por la convención de corte, incluso en celdas repetidas. El índice temporal avanza en $0,1,2$ y el transversal cambia en a lo sumo dos. Hay a lo sumo $15^M$ listas. Si el exceso total supera $-Mh_0$, hay más de $(M-1)/5$ certificados. Conservamos $d=\lfloor M/10\rfloor$ distribuidos en a lo sumo $2^{M+d}$ formas entre etapas y resto. Por (BK) en la unión de las cajas de cada lista, la probabilidad de existencia de tal camino se acota por
$$
 \sum_{M\ge T/(2n)-1}15^M 2^{M+d}(2q_0)^d=o_T(1)
$$
a $s,n$ fijos. En cambio (Forma) hacia $\lfloor cT\rfloor$ da con alta probabilidad exceso mayor que $-h_0 T/(4n)$ usando tolerancia $h_0/(8n)$ y continuidad. Esto es imposible para $T\ge4n$.

Queda demostrado que $I_c=\{r(c)\}$. Por compacidad local y unicidad, $r(c)$ es continua y no decreciente. Así $G\in C^1(0,1)$ y $G'(c)=-r(c)$. El desarrollo de primer orden es localmente uniforme por continuidad de la derivada. Todavía es necesario excluir que varias direcciones tengan el mismo precio.

