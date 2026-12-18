# Factores que acompañan el puente

**14 de diciembre de 2026. Objetivo A.** En la identidad de [299] calculamos las funciones que multiplican al único puente expuesto entre caras, en norma uniforme y también cuando la coordenada tiende a infinito a tasa crítica. La uniformidad en la altura del umbral será necesaria para sumar las probabilidades de cola.

## 1. Notación para las dos estimaciones

Escribimos $U=A,B$, con $\bar U$ la otra cara, y usamos $h,h_U,h_k$ y las matrices de [299]. El índice de un estado en una cara es $m=i+y$, también en cero. Con $q=(1+x)^{-1}$ denotamos la transposición con peso por
$$
          P^\dagger(n,m)=q^{m-n}P(m,n).
$$
En una cara, si $P$ actúa en funciones con peso $h_U$, usaremos su transpuesta sobre funciones con peso $h_{\bar U}$. No presuponemos continuidad de la transposición en esas normas. En particular [297, (1)] y [299, (3)] dan
$$
                 G_U^\dagger=G_{\bar U},\qquad
                 L_U^\dagger=L_{\bar U}.                          \tag{1}
$$

Para una función usamos la norma de supremo tras dividir por su peso. Para una matriz de filas con peso $h_1$ y columnas con peso $h_2$ se normalizan las entradas multiplicando por $h_2(z')/h_1(z)$ y se toma la norma de filas absolutas. En $\mathcal S$ se usa $h$. Un cambio a pesos $h_k$ cuesta a lo sumo $(1+k)^2$ en cada espacio.

Usaremos dos propiedades de las funciones $f(x)$ con un peso $h_1$. La variable $x$ se toma en $[0,x_0]$ con $x_0>0$ absoluto suficientemente pequeño.
$$
 \begin{aligned}
  &\|f(0)\|+\|f^{[1]}\|\le C_f,\quad
    \|f(x)-f(0)-x f^{[1]}\|\le C_f x^{1+1/16},                    \tag{2}\\
  &\left| f(0,m)/h_1(m)- f^\infty \right|
                  \le C_f(1+m)^{-1/4}.                            \tag{3}
 \end{aligned}
$$
En $\mathcal S$ el límite $f^\infty$ puede depender de la cara sobre la cual se toma. En las funciones de probabilidades se usa peso uno. No se requiere límite en (3) para la primera variación. Usaremos (2) también para matrices. Las constantes que siguen se acotan por $C(1+k)^C$ salvo indicación de una mejora.

## 2. Resultados para las matrices elementales

Todas las matrices $G,L,G_U,L_U,M_U,M_U^{\rm par},M_U^\dagger,E_U,E_U^0$ cumplen (2), con las convenciones de dominios de [299]. Para las matrices iniciales $M_U,M_U^{\rm par},M_U^\dagger,E_U^0$ se puede tomar $C e^{-d k}$. Además en $E_U$ y $E_U^0$ las normas fila por fila de cada cota de (2) ganan un factor $C e^{-dm}$ reduciendo $d$ si es necesario.

Para $G$ y sus bloques es [300, (7)]. En los tramos bajos es consecuencia de las cotas de [299, §3] por longitud $l$, pues el cociente de pesos es $\le1+l$. Para $M_U^\dagger$ hay a lo sumo $2l+1$ índices posibles a longitud $l$, el factor $q^{m-n}$ está acotado por $(1+x_0)^l$, y las dos derivadas de ese factor cuestan a lo sumo $C(1+l)^2$ adicional. Elegir $x_0$ suficientemente pequeño retiene una cola exponencial. Esto justifica la afirmación para la transpuesta en el peso indicado.

A $x=0$, en todas esas matrices normalizadas se tiene
$$
     \sup_z \sum_{z'} |\widetilde P(z,z')|
                        (1+|m-m'|)^{1/4}\le C ,                    \tag{4}
$$
donde $m,m'$ son los índices y $\widetilde P$ incluye el cociente de pesos. Para los tramos bajos se usa otra vez la longitud. Para $G$ en cada fila el costo de $t\ge1$ sin el último factor es $C t^{-25/16}$ por [300, (6)]. La longitud a tiempo $t$ mayor que $10t$ aporta un término exponencialmente pequeño aun con los pesos, por Chernoff para una Poisson de media $4t$ y el cociente de pesos $\le1+l$. Para $l\le10t$ basta agregar $C t^{1/4}$, integrable contra la cota anterior. Para $t\le1$ se usan los momentos de $l$. En (4) se gana $C e^{-dk}$ en los tramos iniciales. Este argumento controla también la suma con $(1+l)^{1/4}$ por trayectoria en lugar del peso de desplazamiento.

Definimos la sucesión de [03, §2] en el punto crítico y los números
$$
 T_0=0,\quad T_1=1,\quad T_{j+1}=3T_j-T_{j-1},\qquad
 s_k=\frac1{T_{k+1}},\quad l_k=\frac{T_k}{T_{k+1}},\quad
                            g_0=G_1\ \text{de [03]} .              \tag{5}
$$
A $x=0$ las sumas de fila de las matrices normalizadas, desde una de las dos caras y hacia esa misma cara, tienen los siguientes límites.
$$
\begin{array}{c|c}
 \text{matriz} & \text{límite}\\ \hline
 G,\ G_U & g_0\\
 L,\ L_U & l_k\\
 M_U,\ M_U^{\rm par},\ M_U^\dagger & s_k\\
 E_U,\ E_U^0&0
\end{array}                                                       \tag{6}
$$
El error es $\le C(1+m)^{-1/4}$ con mejora exponencial en $k$ en las matrices iniciales. La masa dirigida a la otra cara es del orden del error, incluso si se le asigna todo el vértice.

**Prueba de (6).** A longitudes $l<m/2$ la cola inicialmente larga no se vacía. El cociente de pesos sobre la misma cara vale uno salvo un error $O(l/(1+m))$. Los demás caminos y ese error de pesos se pagan por los momentos de longitud anteriores, también en los modelos sin vaciado de la cola larga que describimos a continuación.

Desde $A$ el retorno en $G_A$ da (2) de [297]. Desde $B$ en el modelo sin vaciado de $i$ se exige $P\ge N$ en prefijos, $P(t)=N(t)=c$, y $N'\le P$ en sufijos. Se olvida $E$. Esto equivale a $L_{N,P,N'}(t)=c$ con esos totales de $P,N$. Como en [297, §2] las formas son $(c),(c,c),(c,c,w)$ con $w=N'(t)\le c$, luego la masa es también $p_t^1$ de [03]. Para esta última ley, contando incluso las marcas de $E$, el momento integrado de orden $1/4$ es finito por [03, (5)] y Chernoff. La misma observación vale en $A$.

En la cara $A$ un tramo bajo individual se lee con aumentos $P$, disminuciones $E$ y fracaso en $N$. En $B$ sin vaciado de $i$ las letras son $P,N,N'$ en esos papeles. Se olvidan respectivamente $N'$ y $E$. A tasa crítica la probabilidad de llegar al umbral $k$ antes de fracaso o muerte desde $j<k$ es $T_{j+1}/T_{k+1}$ por la ecuación de tres términos con valores cero en $-1$ y uno en $k$. Esto da $s_k$ desde cero y $l_k$ desde $k-1$ tras una bajada de tasa uno. En ambos modelos la cola de longitud es exponencial por la letra prohibida. Los defectos $E_U,E_U^0$ cumplen las cotas ya probadas y no influyen en el límite.

Para la transpuesta inicial en la fila $m$ a longitud $l<m/2$, cada palabra del modelo sin vaciado da exactamente un índice de partida de la matriz original que permite terminar en $m$. En efecto la coordenada larga suma un desplazamiento independiente de su inicio, de módulo $\le l$, y la trayectoria que termina en $m$ la mantiene positiva. La coordenada inicialmente nula y el nivel $j$ no dependen de ese valor inicial mientras no haya vaciado. El cociente de pesos bajo transposición es otra vez $1+O(l/(1+m))$ y $q=1$. Esto concluye la prueba.

## 3. Paso por los operadores de vuelta

Las propiedades (2)–(3) se conservan al aplicar las matrices anteriores a funciones con esas propiedades. Para los límites se multiplica por (6) en la cara de partida. En efecto para (2) se multiplican las expansiones en norma. Para (3) se usa
$$
           (1+m')^{-1/4}\le
                     (1+|m-m'|)^{1/4}(1+m)^{-1/4}
$$
y (4)–(6), pagando por separado la masa de cambio de cara. Los límites y las estimaciones son compatibles con un único valor en el vértice porque el error allí sólo requiere una cota constante. Se conservan los factores exponenciales de las matrices iniciales.

Lo mismo vale al aplicar cualquiera de
$$
        (1-GL)^{-1},\qquad R_U=(1-G_U L_U)^{-1},\qquad
               R_U^\dagger=(1-L_{\bar U}G_{\bar U})^{-1}.            \tag{7}
$$
El multiplicador del límite es $r_k=(1-g_0 l_k)^{-1}$. En efecto $g_0<1$ por [03, §4] y $0\le l_k\le1$. Las dos primeras series de Neumann convergen con norma total $\le C(1+k)^2$ en los pesos $h$ por [299, (4)]. La tercera es $1+L_{\bar U}R_{\bar U}G_{\bar U}$ por las series y es la transpuesta con peso por (1) y positividad, con norma total $\le C(1+k)^C$. Para un producto $P(x)$ de los que se invierten en $1-P$, la identidad
$$
  R(x)-R(0)=R(x)(P(x)-P(0))R(0)
$$
da (2) para $R$ iterándola una vez. La parte de primer orden es $R(0)P^{[1]}R(0)$.

Damos el detalle para (3), pues dividir el error por $(1+m)^{-1/4}$ directamente en la serie geométrica podría perder la contracción. En $x=0$ normalizamos y ponemos $W_J(m)=\min(J,(1+m)^{1/4})$. Para $\widetilde P$ en cada producto la norma de $[W_J,\widetilde P]$ está acotada independientemente de $J$ por (4), la desigualdad de Hölder para la potencia $1/4$ y la regla del conmutador de un producto. Escribimos $\widetilde f=f(0)/h_1$ y sea $v$ constante por cara con valor $r_k f^\infty$, tomando por ejemplo el valor de $A$ en el vértice si se usan ambas caras. Entonces
$$
           b=\widetilde f-(1-\widetilde P)v
$$
es de orden $C C_f(1+m)^{-1/4}$ por (6) aplicado al producto. Para $u=(1-\widetilde P)^{-1}b$,
$$
      (1-\widetilde P)W_J u=W_J b+[W_J,\widetilde P]u .
$$
La norma del miembro derecho se acota por $C(1+k)^C C_f$ uniformemente. Aplicamos la inversa ya acotada y tomamos $J\to\infty$. Esto prueba (3) para el resultado de aplicar (7).

## 4. Las funciones de ambos extremos

Tomamos $k\ge1$ y escribimos
$$
         \psi_k=s_k r_k=\frac{1}{T_{k+1}-g_0 T_k},\qquad
         \alpha_k=l_k r_k=T_k\psi_k .
$$
Se extienden por $\psi_0=1,\alpha_0=0$. Sea $v(x,m)$ una función con (2)–(3) en peso uno y constante $C_v$. Con $F$ de [299, (5)] ponemos
$$
 \begin{aligned}
    \Phi&=h_{\bar U} v,\qquad
    \Xi= R_U^\dagger M_U^\dagger \Phi,\qquad
    \Psi={\bf1}_{\{m>0\}}(L F)|_{\bar U}.
 \end{aligned}                                                   \tag{8}
$$
Entonces las siguientes funciones cumplen (2) y (3) con los pesos y límites de la tabla, donde las cotas de la última columna sirven para ambas propiedades. Las constantes son uniformes en la cara y el umbral.
$$
\begin{array}{c|c|c|c}
      &\text{peso}&\text{límite en (3)}&\text{cota}\\\hline
 F &h & r_k &C(1+k)^C\\
 a_{U,k},\, b_{U,k} &1 & \psi_k & C e^{-dk}\\
 \Xi & h_{\bar U}& v^\infty\psi_k & C C_v e^{-dk}\\
 \Psi &h_{\bar U}& \alpha_k &C(1+k)^C
\end{array}                                                       \tag{9}
$$
Es consecuencia inmediata de [299, (5)–(6)] y §§2–3. Para $k=0$ sólo usamos las probabilidades, idénticas a uno.

Finalmente, con $\langle f,g\rangle_q=\sum_{m\ge0}q^m f(m)g(m)$ se tiene para $x>0$
$$
\boxed{\begin{aligned}
 \sum_{m\ge0}q^m(m+1)v(m)\Delta_{U,k}(m)
   ={}&\langle\Phi,E_U^0 F\rangle_q
       +\langle G_{\bar U}\Xi,E_U F\rangle_q\\
     &+\langle\Xi,G_{U\bar U}\Psi\rangle_q .
\end{aligned}}                                                   \tag{10}
$$
En efecto $h_U h_{\bar U}=1+m$. Es [299, (6)] trasladando por transposición el factor $M_U R_U$ y en el término de la excursión excedente también $G_U$. Las series para el traslado son absolutamente convergentes por la positividad de las matrices, (9) aplicado también con $v$ reemplazado por una cota constante, y $q<1$. El paso en $x=0$ en el término final se estudiará con las masas de [298].

Los primeros dos términos del miembro derecho admiten (2) como escalares, a costo $C C_v e^{-dk}$. En efecto en cada uno hay decaimiento exponencial en $m$ de una fila de defecto y en $k$ de una matriz inicial, que absorbe las pérdidas polinomiales aun al derivar $q^m$ dos veces. Esta conclusión conserva las excursiones cercanas al vértice en la parte lineal. $\square$
