# OSBD a densidad fija

Por qué falla la cota uniforme de covarianzas

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** ¿Puede decaer a cero, uniformemente bajo inclinaciones espaciales pequeñas, la covarianza de un gradiente de equilibrio con la suma en un intervalo lejano? En lo que sigue

$$
\eta_i=h_{i-1}-h_i,\qquad S(I)=\sum_{i\in I}\eta_i,\qquad
d\mu_z=Z(z)^{-1}e^{-\sum_i z_i\eta_i}\,d\mu,\qquad
\|z\|_{\mathrm{TV}}=\sum_i |z_i-z_{i-1}|.
$$

La ley $\mu$ de los gradientes es estacionaria en espacio y tiempo, con primer momento finito. Los campos tienen soporte finito.

La estimación propuesta en [C] pedía, para algún $p>3/2$ y uniformemente en una bola de variación pequeña,

$$
|\operatorname{Cov}_{\mu_z}(Y_i,S(I))|
\le C(1+\operatorname{dist}(i,I))^{-p},\qquad
Y_i\in\{\eta_i,1+\eta_i^+\}.                                    \tag{CPo}
$$

En (CI) se pide sólo el caso $Y_i=\eta_i$ con un lado derecho que tienda a cero, sin tasa prescrita.

**Resultado principal.** La respuesta es negativa. Para todo $a>0$ tal que las transformadas sean finitas para $z\ge0$, $\|z\|_{\mathrm{TV}}<a$, existen $m<\infty$ y $\epsilon>0$ tales que para todo $R$ hay un campo de esa clase, con a lo sumo $m$ tramos constantes no nulos, y un intervalo finito $I$ con

$$
\boxed{\operatorname{dist}(0,I)\ge R,\qquad
\operatorname{Cov}_{\mu_z}(\eta_0,S(I))\ge\epsilon.}
$$

Incluso un cambio finito de campo en $I$ produce una respuesta que no se anula. Los campos y las longitudes pueden depender de $R$. Se excluyen (CPo), su versión cualitativa (CI) y la hipótesis (C1) de cumulantes. El enunciado deja abierta la cuestión de las covarianzas a campo cero.

Si además $\sup_n n^{-1}\log Z(s_0{\bf1}_{[1,n]})<\infty$ para algún $s_0>0$, para todo $t$ grande se pueden elegir dos intervalos de longitudes y separación comparables a $t$ con $|\operatorname{Cov}_{\mu_z}(S(I),S(J))|\ge c t$. La sección 6.3 prueba esta versión sin signo por diferencias finitas de la presión.

**Idea de la prueba.** Un argumento de dos trayectorias da convergencia exponencial de la presión normalizada y analiticidad para todo parámetro temporal positivo. La estacionariedad y la aditividad de la presión espacial exigirían que la presión dinámica fuese una diferencia de valores de una misma función sobre una familia de pares de parámetros. La analiticidad permite prolongar esa identidad hasta que dos cotas elementales de la dinámica se contradicen.

**Guía de lectura.** Las secciones 1 a 4 son puramente dinámicas. Las secciones 5 y 6 excluyen la aditividad espacial y prueban la cota inferior de respuesta. La sección 7 construye una ley de interfaz para cada inclinación admisible. La sección 8 estudia el desacoplamiento que sí se conserva en equilibrio. Se trata de una nota de investigación. La obstrucción concierne a un método de prueba y es compatible con la conjetura KPZ.

## 1. Presión a parámetro positivo

El modelo tiene relojes independientes de tasa uno en $\mathbb{Z}$. Al sonar la fila $i$ se actualiza $h_i$ a $1+\max(h_i,h_{i-1})$. La altura de la semilla desde cero hasta $n$ en tiempo $t$ es $H(t,n)$ y vale $-\infty$ si no hay acceso. Escribimos $b>0$, $\lambda\in\mathbb{R}$ y

$$
B_t=\sum_{n\ge0} e^{\lambda n}\mathbb{E} e^{bH(t,n)},\qquad
\Phi(b,\lambda)=\lim_{t\to\infty}t^{-1}\log B_t=P(b,\lambda/b).
$$

Usaremos tres notas del proyecto. [A] es *OSBD a densidad fija*, [B] es *OSBD y la expansión cúbica de la presión a densidad fija* y [C] es *De los cumulantes a las covarianzas de intervalos*. De [A] usamos la representación por caminos, de [B] la brecha estricta de presión y de [C] los resultados que dependen de la respuesta espacial. Esta primera parte no supone regularidad de ningún equilibrio.

**Teorema.** La función $\Phi$ es real analítica para $b>0$. Localmente en los dos parámetros hay $C,\delta>0$ y una función $a$ estrictamente positiva tales que

$$
B_t=e^{t\Phi}\{a(b,\lambda)+O(C e^{-\delta t})\}.    \tag{As}
$$

Probamos también una versión desde perfiles finitos. La brecha de dos caminos produce una contracción de la dependencia de los extremos. La demostración trabaja con matrices aleatorias no negativas, actuando por máximo y producto. Sólo el paso al logaritmo de $B_t$ utiliza una prolongación compleja.

### 1.1. Matrices de una losa

Reflejamos las filas en la exploración hacia atrás para que la dirección de movimiento sea positiva. Al sonar $i$ sustituimos simultáneamente

$$
x_i\longleftarrow e^b x_i,\qquad
x_{i+1}\longleftarrow\max(x_{i+1},e^{b+\lambda}x_i)
$$

con los valores anteriores en la derecha. Para un vector $x$ no negativo, no nulo y de soporte finito, escribimos

$$
(M_t x)_k=\max_i (M_t)_{ki} x_i,\qquad S(x)=\sum_i x_i.
$$

El coeficiente $(M_t)_{ki}$ es cero para $k<i$ y para un destino inviable. En otro caso es $e^{bA_t(i,k)+\lambda(k-i)}$, donde $A_t(i,k)$ es el máximo número de marcas cobradas desde $i$ hasta $k$. En ley $A_t(i,k)=H(t,k-i)$. El soporte desde una columna y el soporte de una fila de la matriz son finitos casi seguramente. El número máximo de marcas para un origen prefijado tiene cola a lo sumo $(2t)^m/m!$ a nivel $m$, por la unión sobre palabras de decisiones. Los momentos de todos los órdenes fijos de las sumas de los coeficientes, incluso con factores exponenciales en el desplazamiento, son por tanto localmente acotados en tiempo y parámetros. Para una fila se obtiene lo mismo sumando las normas de los coeficientes a cada desplazamiento, con la misma cola factorial. La concatenación usa el producto por máximos de matrices de losas independientes.

Por traslación, las sumas medias de cualquier columna y cualquier fila son $B_t$. Esta función es submultiplicativa, mientras que la esperanza del mayor coeficiente de una columna es supermultiplicativa. Las dos tienen la misma tasa $\Phi$, pues se puede restringir a $n\le D t$ con costo exponencialmente pequeño para $D$ grande, por la cola factorial. Esto vale asimismo para la mayor entrada de una fila, usando las matrices transpuestas en orden temporal inverso. Así $B_t\ge e^{t\Phi}$ y ambas esperanzas de máximos son a lo sumo $e^{t\Phi}$. La convergencia de $t^{-1}\log B_t$ es localmente uniforme por convexidad y finitud en el abierto considerado.

Por [B], sección 3,

$$
\Phi(b,\lambda)>2\Phi(b/2,\lambda/2).                             \tag{Gap}
$$

La brecha es uniforme en un entorno compacto pequeño de cualquier punto con $b>0$ por continuidad.

**Justificación de la brecha.** Incluimos el argumento de [B] para independizar esta parte de las hipótesis de equilibrio. Escribimos $\gamma=b/2$, $r=\lambda/b$. Para $t$ grande, algún $n\le D_0t$ satisface

$$
e^{\gamma rn}\mathbb{E} e^{\gamma H(t,n)}
\ge e^{t\Phi(\gamma,\gamma r)}/[2(D_0t+1)] .
$$

Esto sigue de la cota inferior para la suma y del corte factorial. Elegimos una trayectoria óptima medible desde la semilla hasta $n$ cuando hay acceso.

Sea $J$ un entero grande, $t=2^{3J}$, $N_j=2^j$, $\ell_j=t/N_j$, $w_j=\ell_j/\sqrt J$. Para $J\le j<2J$ se pueden fijar a lo sumo $e^{C N_j}$ polígonos por nivel de modo que toda trayectoria no decreciente con ese desplazamiento pase al menos la mitad del tiempo a distancia $Cw_j$ de alguno de ellos en algún nivel.

En efecto, con la medida uniforme en $[0,t]$ las pendientes de las interpolaciones diádicas son una martingala no negativa de media a lo sumo $D_0$. Se detiene al pasar $8D_0$. Se descarta así longitud total a lo sumo $t/8$, y las pendientes detenidas $s_j$ quedan acotadas por $16D_0$ porque la pendiente hija es a lo sumo dos veces la madre. Sean $x_j$ sus primitivas desde cero, $x_*$ la primitiva límite y $d_k=\|s_k-s_{k-1}\|_2$. Por ortogonalidad $\sum_k d_k^2\le(16D_0)^2$. Las primitivas convergen uniformemente y fuera de las celdas detenidas el límite coincide casi en todas partes con el camino, por conservación de los incrementos. Con $s_{j,i}$ la pendiente en la celda $i$, se tiene

$$
\frac{\|x_*-x_j\|_1}{\ell_j}\le2\sum_{k>j}2^{j-k}d_k,\qquad
\frac1{N_j}\sum_{i=2}^{N_j}|s_{j,i}-s_{j,i-1}|
\le2\sum_{1\le k\le j}2^{k-j}d_k.
$$

Para la primera cota cada primitiva de una diferencia se anula en los bordes de las celdas del nivel anterior. Para la segunda, la variación de una diferencia en toda malla más fina es a lo sumo el doble de la suma de sus módulos en su malla. Por convolución geométrica la suma de cuadrados de las dos cotas sobre $j$ es acotada. En un nivel del rango indicado ambas son $O(J^{-1/2})$. Redondeando $x_j(i\ell_j)/w_j$ a enteros $p_i$ e interpolando, Markov da la cobertura anunciada. Y $p_0=0$, $|p_1|\le16D_0\sqrt J+1$, $\sum_{i\ge2}|p_i-2p_{i-1}+p_{i-2}|\le C N_j$. El número de opciones se acota por $e^{C'N_j}$ contando signos y composiciones débiles.

Por partición del peso entre niveles y corredores, un corredor determinista de volumen a lo sumo $Ktw_j$ captura la trayectoria durante al menos $t/2$ en un evento cuya contribución al momento inclinado es al menos $e^{t\Phi(\gamma,\gamma r)-CN_j}/[2J(D_0t+1)]$. Añadimos marcas independientes de intensidad $\alpha$ en ese corredor. La trayectoria conserva sus llegadas y cobra las nuevas marcas de su fila activa. Su peso medio condicional aumenta en un factor al menos $e^{\alpha t(e^\gamma-1)/2}$ en ese evento. La razón de verosimilitud del cambio de intensidad tiene segundo momento a lo sumo $e^{K\alpha^2tw_j}$. Por Cauchy–Schwarz y la cota del momento de un destino por el del máximo,

$$
t[\Phi(b,\lambda)-2\Phi(\gamma,\gamma r)]\ge
\alpha t(e^\gamma-1)-K\alpha^2tw_j-2CN_j-2\log(2J(D_0t+1)).
$$

Con $\alpha=b/(4Kw_j)$ los dos primeros términos suman al menos $b^2 N_j\sqrt J/(16K)$. Para $J$ suficientemente grande el lado derecho es positivo. Esto demuestra (Gap) para cada $b>0$.

### 1.2. Dos testigos disjuntos

Usamos la desigualdad de van den Berg y Kesten para ocurrencia disjunta de sucesos crecientes de Poisson. En este caso basta también su versión de Bernoulli. Para dos pares de extremos fijos se trabaja en un número finito de filas y se divide el tiempo en celdas, reemplazando cada celda ocupada de cada fila por una marca. Se fija un orden determinista dentro de los empates. Casi seguramente al refinar se recupera el orden de todas las marcas y la ocurrencia disjunta. Los sucesos de alcanzar cierto premio son crecientes porque se pueden cobrar las marcas nuevas sin cambiar de fila. Una lista de marcas de una trayectoria certifica el premio. La referencia para la versión de Poisson es J. van den Berg, *A note on disjoint-occurrence inequalities for marked Poisson point processes*, J. Appl. Probab. 33 (1996), 420–426.

Sean $M=M_t$ y $E_{ki,lj}$ el suceso de existencia de óptimos de $i$ a $k$ y de $j$ a $l$ sin marcas comunes. Aplicando la desigualdad a cada par de niveles e integrando las colas de las raíces,

$$
\mathbb{E}[{\bf1}_{E_{ki,lj}}\sqrt{M_{ki}M_{lj}}]
\le \mathbb{E}\sqrt{M_{ki}}\ \mathbb{E}\sqrt{M_{lj}}.                   \tag{BK}
$$

No se condiciona la ley a que los óptimos sean disjuntos. En el evento de la izquierda los niveles de premio se certifican disjuntamente.

Para $d>0$ pequeño definimos

$$
\begin{aligned}
D(x)&=\sum_{i,j}e^{d|i-j|}\sqrt{x_i x_j},\\
\Delta(x,y)&=\sum_{i,j}e^{d|i-j|}
\sqrt{|x_i y_j-y_i x_j|},\\
R_t&=B_t(b/2,\lambda/2+d)^2 .
\end{aligned}
$$

La función $\Delta$ es cero en vectores proporcionales. No se necesita la desigualdad triangular. El sentido único de movimiento hace que la suma de $\mathbb{E}\sqrt{M_{ki}}e^{d|k-i|}$ en $k$ sea precisamente $\sqrt{R_t}$. Por (Gap), se puede fijar una duración $T$ y un $d>0$ tales que

$$
e^{-T\Phi}R_T\le q<1/8                 \tag{Bre}
$$

uniformemente en un entorno de parámetros. En lo sucesivo todas las constantes de esta parte pueden tomarse uniformes en dicho entorno.

**Contracción de los menores.** Para todo $t\ge0$ se cumple

$$
\mathbb{E}\Delta(M_t x,M_t y)\le R_t\Delta(x,y).       \tag{Det}
$$

En efecto, si $(Mx)_k(My)_l>(My)_k(Mx)_l$, elegimos ganadores $i,j$ del primer producto. El segundo producto domina tanto a $M_{ki}M_{lj}y_i x_j$ como a $M_{kj}M_{li}x_i y_j$. Luego la diferencia es a lo sumo $M_{ki}M_{lj}(x_i y_j-y_i x_j)$ y $M_{ki}M_{lj}>M_{kj}M_{li}$. Los óptimos respectivos no pueden encontrarse, pues intercambiar las colas produciría el producto cruzado con el mismo peso total. En particular no comparten una marca. Si el signo se invierte elegimos los ganadores de $(My)_k(Mx)_l$ y obtenemos la misma cota con valor absoluto. Para cada par $k,l$ basta por tanto sumar una sola vez sobre todos los pares $i,j$ la raíz del mayorante con el indicador de (BK). Usamos

$$
e^{d|k-l|}\le e^{d|i-j|}e^{d|k-i|}e^{d|l-j|}
$$

y sumamos. Es importante que (Det) no contiene un término aditivo.

**Control de la dispersión.** También se tiene para $0\le t\le T$

$$
\mathbb{E} D(M_t x)\le R_t D(x)+C_T S(x).               \tag{Dis}
$$

En la expansión por ganadores de las dos coordenadas usamos (BK) si hay óptimos disjuntos, lo que da el primer término. En el resto los caminos se encuentran. Por tanto $|k-i|+|l-j|\ge|i-j|$. Para $p=|k-i|$, $r=|l-j|$ se tiene entonces $|k-l|\le 2(p+r)$. Por Cauchy–Schwarz y el conteo factorial, la suma en $k,l$ de $e^{2d(p+r)}\mathbb{E}\sqrt{M_{ki}M_{lj}}$ restringida a $p+r\ge|i-j|$ es a lo sumo $C_T e^{-|i-j|}$, ampliando la constante. La desigualdad $\sqrt{x_i x_j}\le(x_i+x_j)/2$ termina la prueba. Las mismas estimaciones valen para la transpuesta, pues las familias de trayectorias se leen al revés y el desplazamiento absoluto es el mismo.

## 2. Función propia y convergencia exponencial

### 2.1. Comparabilidad uniforme en tiempo

Para $x$ como antes, $x_*=\max_i x_i$ y todo entero $L\ge0$,

$$
S(x)\le(2L+1)x_*+e^{-dL}D(x).                   \tag{Loc}
$$

Se divide $S(x)^2$ en pares a distancia a lo sumo $L$ y los restantes. En estos últimos $x_i x_j\le S(x)\sqrt{x_i x_j}$. Para $e_0$ el vector unitario en cero ponemos

$$
A_t=e^{-t\Phi}\mathbb{E} D(M_t e_0),\qquad b_t=e^{-t\Phi}B_t .
$$

Por (Loc) y la cota para el máximo, $b_t\le 2L+1+e^{-dL}A_t$. Por (Dis) y (Bre),

$$
A_{t+T}\le q A_t+C b_t .
$$

Elegimos $L$ tan grande que $q+C e^{-dL}<1$. Iterando desde $[0,T]$ se acotan uniformemente $A_t,b_t$. Lo mismo vale para la transpuesta. Como $b_t\ge1$, volviendo a (Loc) con $L$ suficientemente grande obtenemos

$$
c e^{t\Phi}\le \mathbb{E}\max_i (M_t)_{0i}\le B_t\le C e^{t\Phi}.         \tag{Fin}
$$

En cada fila de $M_t$ elegimos la columna ganadora con desempate equivariante por traslaciones. Para acotar $S(M_t x)$ por debajo evaluamos en esas columnas sin reoptimizar. Sumando en las filas y usando traslación obtenemos

$$
c S(x)\le V_t(x):=e^{-t\Phi}\mathbb{E} S(M_t x)\le C S(x),\qquad
|V_t(x)-V_t(y)|\le C\|x-y\|_1.                                   \tag{Com}
$$

En efecto, el coeficiente medio de cada $x_i$ en la suma inferior es $\mathbb{E}\max_j (M_t)_{0j}$. La cota de Lipschitz resulta de $|M_t x-M_t y|\le M_t|x-y|$ componente a componente.

Elegimos un límite subsecuencial $V$ de los promedios $U^{-1}\int_0^U V_t\,dt$ cuando $U\to\infty$. Basta extracción diagonal en vectores racionales y (Com). La función $V$ es homogénea de grado uno, invariante por traslación y satisface (Com). Para todo $s\ge0$,

$$
\mathbb{E} V(M_s x)=e^{s\Phi}V(x).                   \tag{Prop}
$$

La prueba promedia la identidad correspondiente con $V_t$ y $V_{t+s}$. El error de los extremos es $O(s/U)$ para $x$ fijo y la dominación al tomar el límite es $C S(M_s x)$.

### 2.2. Acoplamiento de las formas

Normalizamos por $V(x)=1$ e identificamos traslaciones enteras. La transición a tiempo $t$ consiste en tomar $M_t$ con densidad

$$
p_x(M_t)=e^{-t\Phi} V(M_t x)
$$

respecto de la ley de los relojes y devolver $M_t x/V(M_t x)$. Es un semigrupo $Q_t$ por (Prop) y homogeneidad. Las masas $S(x)$ normalizadas quedan entre dos constantes positivas. En particular

$$
Q_T D(x)\le qD(x)+C_0                          \tag{Dr}
$$

por (Dis). La clase de estados es medible, pues se pueden usar representantes con el primer máximo situado en cero y soporte finito.

Para representantes $x,y$ de las dos clases consideramos el costo

$$
d_K(x,y)=\min\{1,K\inf_{j\in\mathbb{Z}}\Delta(x,\tau_j y)\},
$$

donde $\tau_j$ traslada $j$ sitios. El ínfimo se alcanza pues los soportes son finitos y $d>0$. No usaremos que este costo sea una distancia. Para cualquier par de representantes normalizados,

$$
\|x-y\|_1\le C\Delta(x,y).                  \tag{Proy}
$$

En efecto, $\|x S(y)-y S(x)\|_1\le\sum_{i,j}|x_i y_j-y_i x_j|\le C\Delta(x,y)$ por la cota superior de las masas. La cota de Lipschitz de $V$, la homogeneidad y $V(x)=V(y)=1$ permiten acotar también $|S(x)-S(y)|$.

Si $d_K(x,y)<1$, elegimos representantes que realizan el ínfimo. Acoplamos las leyes de las losas con parte común de densidad $\min(p_x,p_y)$ y juntamos arbitrariamente los restos. El costo esperado en la parte común es a lo sumo

$$
\begin{aligned}
K\mathbb{E}\left[\min(p_x,p_y)
\frac{\Delta(M_T x,M_T y)}{\sqrt{V(M_T x)V(M_T y)}}\right]
&\le K e^{-T\Phi}\mathbb{E}\Delta(M_T x,M_T y)\\
&\le q\,d_K(x,y)
\end{aligned}
$$

por (Det). El costo de los restos está acotado por

$$
\tfrac12\mathbb{E}|p_x-p_y|
\le C e^{-T\Phi} B_T\|x-y\|_1
\le (C'/K)d_K(x,y).
$$

Fijamos $K$ tan grande que la suma sea a lo sumo $d_K(x,y)/2$.

**Pares de dispersión acotada.** Para cada $R<\infty$ existe $\epsilon_R>0$ tal que si $D(x)+D(y)\le R$, hay un acoplamiento con costo esperado a lo sumo $1-\epsilon_R$. Mostramos el detalle porque un evento exacto de coalescencia de los soportes no es necesario. En cada perfil trasladamos un máximo al sitio cero. Por (Loc) y la cota inferior de la masa se tiene $x_0\ge c_R>0$ y

$$
\sum_i e^{d|i|}\sqrt{x_i}\le R/\sqrt{c_R}.
$$

En $[0,T]$ congelamos los relojes $-1,1$ y exigimos exactamente $m$ marcas en cero. Las dos entradas finales en $0,1$ son

$$
e^{bm}x_0,\qquad e^\lambda e^{bm}x_0
$$

para $m$ suficientemente grande. El resto es independiente del número de marcas en cero bajo esa congelación. Su suma de raíces con peso $e^{d|i|}$ tiene media condicional a lo sumo $C_R$, por la cota anterior y la suma de las raíces de una columna de duración $T$. Se pueden reponer los relojes eliminados para obtener un mayorante, partiendo de las coordenadas externas con ceros en $0,1$. Por Markov la suma es a lo sumo $2C_R$ con probabilidad condicional al menos $1/2$. Esta cota vale para los dos perfiles por separado.

Al dividir por la primera entrada final, cada perfil en su evento tiene núcleo $(1,e^\lambda)$ y suma ponderada de raíces fuera del núcleo a lo sumo $C'_R e^{-bm/2}$. En $\Delta$ los términos con dos índices en el núcleo son cero. Para los demás se usa $e^{d|i-j|}\le e^{d|i|}e^{d|j|}$ y se separan los dos productos. Por (Com), después de normalizar por $V$ el costo es menor que $1/2$ tomando $m$ grande fijo. La probabilidad de cada evento bajo $Q_T$ está acotada inferiormente por una constante positiva, ya que $p_x\ge c e^{-T\Phi} e^{bm}c_R$ allí. Tomando las dos losas independientes se obtiene la afirmación. La elección se hace uniforme en el entorno donde $b$ está separado de cero.

**Contracción global.** Ponemos

$$
\mathcal{D}(x,y)=
\sqrt{d_K(x,y)\,[1+\gamma D(x)+\gamma D(y)]}.
$$

Hay $\gamma>0$ y $\theta<1$ tales que para cada par se puede realizar un paso con $\mathbb{E}\mathcal{D}(x',y')\le\theta\mathcal{D}(x,y)$. En efecto, si $U=D(x)+D(y)$, Cauchy–Schwarz y (Dr) acotan el cuadrado del cociente por

$$
\frac{\mathbb{E} d_K(x',y')}{d_K(x,y)}
\frac{1+2\gamma C_0+\gamma qU}{1+\gamma U}.
$$

Se elige $R>2C_0/(1-q)$. Para $d_K=1$, $U>R$, el primer factor es a lo sumo uno y el segundo uniformemente menor que uno para $\gamma$ fijo. Para $d_K=1$, $U\le R$, el primer factor es a lo sumo $1-\epsilon_R$. Para $0<d_K<1$ es a lo sumo $1/2$. Basta reducir $\gamma$ en esos dos casos. Si $d_K=0$ las clases coinciden y se usa el mismo paso. Las elecciones son medibles por desempate numerable y las fórmulas de densidades.

### 2.3. De la contracción a la expansión

En la sección normalizada tomamos $f(x)=S(x)$. Es acotada y $|f(x)-f(y)|\le C\mathcal{D}(x,y)$ por (Proy). Iterando los acoplamientos se obtiene

$$
|Q_{nT}f(x)-Q_{nT}f(y)|
\le C\theta^n\sqrt{1+\gamma D(x)+\gamma D(y)}.
$$

Se puede integrar en $y$ de ley $Q_s(x,\cdot)$ para cualquier $s\ge0$. En efecto $\sup_s Q_s D(x)\le C(1+D(x))$ por (Dr) y (Dis) para los restos de duración menor que $T$. Así $Q_t f(x)$ tiene un límite $a_*$ independiente de $x$, entre constantes positivas, con error $C e^{-\delta t}\sqrt{1+D(x)}$. En vectores sin normalizar queda

$$
\boxed{
e^{-t\Phi}\mathbb{E} S(M_t x)
= V(x)\left[a_*+
O\left(e^{-\delta t}\sqrt{1+D(x)/V(x)}\right)\right].}      \tag{EspP}
$$

Esto prueba (As) para $x=e_0$. No se exige continuidad de la elección de $V$ en los parámetros. La estimación y las cotas superior e inferior de la amplitud son localmente uniformes por la construcción.

## 3. Analiticidad en los dos parámetros

La convergencia exponencial real es suficiente. Para $n$ entero las funciones $B_n(b,\lambda)$ son enteras en dos variables al sumar sólo destinos viables, por el conteo factorial y satisfacen $|B_n(z)|\le B_n(\Re z)$ en coordenadas complejas. Fijemos $z_0$ real con primera coordenada positiva, escribamos $p_0=\Phi(z_0)$ y $F_n=e^{-np_0}B_n$. Consideremos

$$
D_n=F_{n+1}F_{n-1}-F_n^2 .
$$

Por (As) existe $\delta>0$ tal que, en un entorno real que podemos reducir, $|D_n|\le C e^{-\delta n+2\varepsilon n}$, donde $|\Phi-p_0|\le\varepsilon$ y $\varepsilon>0$ se elige mucho menor que $\delta$. En el tubo complejo sobre este entorno se tiene $|D_n|\le C e^{2\varepsilon n}$ por la cota de módulo.

Estas dos estimaciones dan en un polidisco complejo más pequeño

$$
|D_n|\le C e^{-\delta' n}           \tag{Hol}
$$

para algún $\delta'>0$. En efecto, se toman discos de una variable con diámetros reales dentro del entorno y se aplica el principio de dos constantes en cada semidisco a $\log|D_n|$. El peso armónico del diámetro es al menos $3/4$ en ambos semidiscos al restringirse a un disco concéntrico suficientemente pequeño, por continuidad en el interior del diámetro. Se hace primero con la otra variable real y después con la primera ya compleja. El peso final de la cota exponencial pequeña es al menos $9/16$, y podemos tomar, por ejemplo, $\varepsilon<\delta/16$.

Explicamos por qué no se necesita excluir a priori ceros complejos de las transformadas para todo $n$. En el punto $z_0$ tenemos $F_n\to a(z_0)>0$ y $F_n/F_{n-1}\to1$ exponencialmente. Fijemos $0<\gamma<\delta'/4$. Para $N$ suficientemente grande, reduciendo el polidisco según $N$, tenemos $|F_N|\ge c>0$ y $|F_N/F_{N-1}-1|\le\epsilon$ uniformemente, donde $c$ se puede tomar independiente de $N$ y $1-2\epsilon>e^{-\gamma}$. Escribamos $r_n=F_n/F_{n-1}$. Mientras $|r_k-1|\le2\epsilon$ hasta $n$, se tiene $|F_n|\ge c e^{-\gamma(n-N)}$ y

$$
r_{n+1}=r_n(1+D_n/F_n^2).
$$

Por (Hol), la suma de las cotas de $|r_{n+1}-r_n|$ para $n\ge N$ es menor que $\epsilon$ si $N$ se tomó grande. Esto cierra la inducción y prueba que los cocientes convergen uniformemente a una función holomorfa no nula. Sobre el abierto real el límite es $e^{\Phi-p_0}$ por (As). Su logaritmo local prueba la analiticidad de $\Phi$ en $z_0$.

**Propiedades en las fronteras.** Permanecer en la fila, avanzar en cada marca y sumar los pesos de todos los caminos dan respectivamente

$$
\max\{e^b-1,e^{b+\lambda}-1\}\le\Phi(b,\lambda)
\le e^b-1+e^{b+\lambda}.       \tag{Fro}
$$

La última cota puede verse aplicando la dinámica a la suma de masas y reemplazando cada máximo por la suma. La función $\lambda\mapsto\Phi(b,\lambda)$ es convexa y no decreciente. Su derivada es estrictamente positiva, pues si se anulara en un punto la función sería constante en un semieje y por analiticidad en toda la recta, contradiciendo (Fro). También

$$
\lim_{\lambda\to-\infty}\partial_b\Phi(b,\lambda)=e^b,\qquad
\lim_{\lambda\to-\infty}\partial_\lambda\Phi(b,\lambda)=0        \tag{FroD}
$$

localmente uniformemente en $b>0$, por (Fro) y encaje entre secantes convexas en cada coordenada. Finalmente,

$$
\lim_{b\downarrow0}\frac{\Phi(b,br)}{b}=v(r)             \tag{Tan}
$$

uniformemente en compactos de $r$, por Jensen y (Ent) de [C]. Aquí $v(r)$ es la velocidad desde el perfil $h_i(0)=-ri$. De [A], $v$ es convexa, no decreciente, 1-Lipschitz, y $v(r)\ge \max(1,1+r)$.

Para la obstrucción basta tomar como $v$ el límite de (Tan), sin identificarlo con la velocidad típica. Damos una verificación directa de las únicas propiedades necesarias. La existencia del límite se sigue de convexidad en $b$ sobre cada semirrecta y la cota $O_r(b)$ para $b$ pequeño. Para esta cota se usa la tasa del máximo y el conteo factorial de marcas, separando a partir de $C t$ marcas con $C$ grande según el compacto de $r$. La convexidad y monotonía en $r$ pasan al límite, y la convergencia es localmente uniforme por convexidad. Si $r'>r$, cada premio inclinado aumenta en a lo sumo $(r'-r)D_t$, con $D_t$ de ley Poisson de media $t$. Cauchy–Schwarz aplicado a la exponencial del máximo da

$$
\Phi(b,br')\le\tfrac12\Phi(2b,2br)+\tfrac12(e^{2b(r'-r)}-1).
$$

Esto prueba la cota de Lipschitz. Las cotas inferiores se siguen de (Fro).

## 4. Una identidad de diferencias que la presión de OSBD no puede satisfacer

**Teorema de obstrucción.** No existen un intervalo abierto no vacío $I$, una función cóncava finita $Q$ en $I$ y una función $J$ tales que para todo $w<u$ en $I$,

$$
\Phi(u-w,Q(u)-Q(w))=J(u)-J(w).                      \tag{Cad}
$$

En particular la obstrucción es local en los parámetros. La prueba usa información global sobre $\Phi$ a través de su analiticidad.

### 4.1. La identidad obliga a que las dos funciones sean analíticas

Supongamos (Cad). Como $Q$ es localmente Lipschitz, (Cad) con un punto izquierdo fijo muestra que $J$ también lo es. Por (Tan), las derivadas derechas satisfacen $J'_+(s)=v(Q'_+(s))$. Denotamos inicialmente estas derivadas por $j(s)$ y $q(s)$. No puede haber un subintervalo donde $Q$ sea afín, pues en él $J$ tendría pendiente $v(q)$ y se contradiría (Gap) al partir una ventana en dos. Así $q$ es estrictamente decreciente en el sentido de orden. Por el mismo argumento, $v$ no puede ser afín en la envolvente de los valores de $q$ de ningún subintervalo. En efecto, si allí $v(r)=a+dr$, la integración de las derivadas daría

$$
J(u)-J(w)=a(u-w)+d[Q(u)-Q(w)]
=(u-w)v\left(\frac{Q(u)-Q(w)}{u-w}\right).
$$

Esto es imposible por (Gap), pues por convexidad en la semirrecta y (Tan) se tiene $\Phi(b,br)>b v(r)$ para $b>0$.

Para cada par $w<u$ escribamos

$$
(a_{uw},d_{uw})=\nabla\Phi(u-w,Q(u)-Q(w)).
$$

Derivando por la derecha en cada punto se obtiene

$$
j(u)=a_{uw}+q(u)d_{uw},\qquad
j(w)=a_{uw}+q(w)d_{uw}.                                  \tag{Sec}
$$

Fijado $u$, existen $w_1,w_2<u$ en $I$ con $d_{uw_1}\ne d_{uw_2}$. De lo contrario (Sec) haría también constante $a_{uw}$ y todos los puntos $(q(w),v(q(w)))$ a la izquierda estarían en una recta. Por convexidad, tres valores distintos alineados fuerzan afinidad entre los extremos, lo cual acabamos de excluir.

Restamos (Cad) para esos dos puntos fijos. La ecuación

$$
\Phi(x-w_1,y-Q(w_1))-\Phi(x-w_2,y-Q(w_2))=J(w_2)-J(w_1)
$$

tiene derivada en $y$ no nula en $(u,Q(u))$. Por el teorema de la función implícita analítica y la continuidad de $Q$, ésta es analítica cerca de $u$. Por (Cad) también lo es $J$. En adelante $q=Q'$ y $j=J'$.

### 4.2. Prolongación y conservación de la concavidad

Sea $(l,r)$ el intervalo máximo común de prolongación real analítica de $Q,J$ que contiene el intervalo original. Las prolongaciones coinciden por unicidad en los solapamientos. Por el principio de identidad en el dominio conexo $l<w<u<r$, la ecuación (Cad) sigue siendo válida para todos sus pares, pues $u-w>0$. Se sigue otra vez por (Tan) que $j=v(q)$ en todo el intervalo. Aunque aún no supusiéramos que $q$ sigue siendo monótona, no puede ser constante en un intervalo, y $v$ no es afín en la imagen por $q$ de ningún intervalo no trivial, por la misma prueba mediante (Gap). En particular $v$ es estrictamente convexa en la imagen total de $q$. En efecto, si tuviera un segmento afín no trivial en ella, por continuidad de $q$ se podría elegir una ventana con imagen dentro del segmento.

Veamos que $q$ sigue siendo estrictamente decreciente. La convexidad conjunta de $\Phi$, derivando (Sec) en el extremo correspondiente, implica

$$
\begin{aligned}
j'(u)-d_{uw}q'(u)&=(1,q(u))\,D^2\Phi\,(1,q(u))^{\mathsf T}\ge0,\\
j'(w)-d_{uw}q'(w)&=-(1,q(w))\,D^2\Phi\,(1,q(w))^{\mathsf T}\le0.
\end{aligned}                                                     \tag{Ori}
$$

Si $q(w)>q(u)$, entonces $d_{uw}$ es la pendiente secante de $v$ entre esos valores. Si $q'(u)>0$, la función $v$ es diferenciable en $q(u)$ por inversión local y $j=v(q)$. La primera desigualdad obligaría a $v'(q(u))\ge d_{uw}$, imposible por convexidad estricta. De igual manera $q'(w)>0$ es imposible por la segunda desigualdad. Para cada punto situado a la derecha del intervalo original, o bien hay un punto anterior con valor mayor, o bien para llegar a su valor se debió atravesar con derivada positiva un nivel estrictamente entre dos valores originales. Este último caso es imposible por el primer argumento. Más explícitamente, fijemos $w_1<w_2$ en el intervalo original. Mientras $u>w_2$ y $q(u)<q(w_1)$, se tiene $q'(u)\le0$, de modo que nunca puede alcanzarse $q(w_1)$. Análogamente hacia la izquierda, usando $w_2$ como extremo derecho. La ausencia de tramos constantes da la monotonía estricta.

**Un extremo finito no puede tener pendiente acotada.** Si $r$ es finito y $q$ es acotada al aproximarse por la izquierda, $Q,J,q,j$ tienen límites finitos allí. La ecuación (Sec) pasa al límite con cualquier $w$ interior fijo. Como antes, hay dos puntos con derivadas $d_{rw}$ distintas, pues de lo contrario $v$ sería afín en la imagen interior. La misma ecuación implícita prolonga $Q$ más allá de $r$, y (Cad) prolonga $J$. Contradicción. En un extremo izquierdo finito se fijan dos puntos a la derecha y se obtiene idéntica conclusión, con el signo opuesto en la derivada implícita.

### 4.3. Los dos extremos son incompatibles

El extremo derecho $r$ es finito. Si $u\to+\infty$ con $w$ fijo, por monotonía de $v$ se tendría $J(u)-J(w)\le (u-w)v(q(w))$, en contradicción con la cota $e^{u-w}-1$ de (Fro). Por lo anterior

$$
q(u)\longrightarrow-\infty\quad(u\uparrow r).
$$

También $Q(u)\to-\infty$. En efecto, existe límite por monotonía eventual. Si fuese finito, para $w$ fijo el término $a_{uw}$ tendría límite finito y $d_{uw}$ límite estrictamente positivo por continuidad y la positividad de $\partial_\lambda\Phi$ en puntos finitos. La primera identidad de (Sec) daría $j(u)\to-\infty$ pese a que $v\ge1$. Luego para todo $w$ fijo se puede usar (FroD) en la segunda identidad de (Sec), obteniendo la fórmula rígida

$$
\boxed{j(w)=e^{r-w}.}                    \tag{Rig}
$$

Si $l$ es finito, (Rig) acota $j(w)$ al aproximarse a $l$. Dado que $v(q)\ge1+q$, esto acota $q(w)$ por arriba y su monotonía da la cota inferior. La prolongación en el extremo izquierdo da una contradicción.

Si $l=-\infty$, fijamos $u$ y enviamos $w$ a $-\infty$. Para $w$ suficientemente negativo, $q(w)>0$ y $v(q(w))\le v(0)+q(w)$. Integrando (Rig) en la parte izquierda se obtiene

$$
Q(u)-Q(w)\ge e^{r-w}-C_u(1+|w|),\qquad
J(u)-J(w)=e^{r-w}-e^{r-u}.
$$

La segunda cota inferior de (Fro) obligaría a

$$
J(u)-J(w)\ge \exp\{u-w+Q(u)-Q(w)\}-1,
$$

lo que es imposible. Quedan excluidos todos los casos y se demuestra el teorema.

## 5. La obstrucción alcanza a la aditividad macroscópica

La incompatibilidad con (Cad) permite ir más allá de las cotas uniformes de covarianzas. Usaremos sólo la evolución estacionaria de los gradientes, sin estimar desviaciones inferiores de los premios de la semilla. El argumento incluye una sola subsucesión de tiempos y campos de un solo signo.

**Hipótesis que se excluye.** Sea $\mu$ una ley de gradientes estacionaria en espacio y tiempo, de primer momento finito. Para un campo no negativo de soporte finito escribimos $Z(y)=\mathbb{E}_\mu e^{-\sum_i y_i\eta_i}$ y $\mu_y$ para la ley así ponderada y normalizada. Supongamos que existen una sucesión $t\to\infty$, un $a>0$ y una función finita $B$ en $[0,a/2)$, sin exigir diferenciabilidad, tales que, para cada número fijo de tramos sucesivos $I_j$ con $|I_j|/t\to l_j<\infty$ y amplitudes fijas $s_j\ge0$ que satisfacen

$$
s_1+\sum_{j=1}^{m-1}|s_{j+1}-s_j|+s_m<a ,
$$

siendo $m$ el número de tramos, se tiene

$$
\frac1t\log Z\left(\sum_j s_j {\bf1}_{I_j}\right)
\longrightarrow \sum_j l_j B(s_j).              \tag{AdM}
$$

Los tramos pueden tener longitud límite cero y se permiten huecos mediante tramos de amplitud cero. Sólo se consideran campos de variación total menor que $a$, contando ambos saltos exteriores. Esta condición debilita la aditividad (E) de [B] y vamos a mostrar que es imposible. Como un solo tramo de amplitud $s$ tiene variación $2s$, basta definir $B$ en $[0,a/2)$.

Por convexidad y Jensen, $B$ es convexa, $B(0)=0$ y $B(s)\ge-s\mathbb{E}_\mu\eta_0$. En particular es continua en cero con derivada derecha finita. Es también Lipschitz en cada $[0,a']$ con $a'<a/2$. Para un número acotado de tramos, longitud total $O(t)$ y variación total de la lista de amplitudes a lo sumo $a/2$, se obtiene uniformemente

$$
\log Z(y)=\sum_i B(y_i)+o(t).                  \tag{Uni}
$$

En efecto, por extracción basta tratar longitudes relativas convergentes y amplitudes $s^{(t)}$ convergentes a $s$. La cota superior se obtiene por convexidad, encerrando las amplitudes en una caja pequeña de vértices fijos admisibles. Para la inferior, escribimos $s+\varepsilon {\bf1}$ como combinación convexa de $s^{(t)}$ y otro vector en un compacto de listas de variación menor que $a$, con peso $\sqrt\varepsilon$ en este último. Esto es posible para $t$ grande y $\varepsilon$ pequeño. Se usa la cota superior para el segundo vector y se hace tender $\varepsilon$ a cero. Todo se entiende a lo largo de la sucesión común.

### 5.1. Un máximo con signo negativo se puede separar

Consideremos una ventana de $D\le 2t$ sitios leídos de derecha a izquierda y sus sumas de prefijos $S(k)$, $0\le k\le D$. El campo exterior $y$ de (Uni) se anula en esa ventana y tiene variación total a lo sumo $a/4$. Para $0<u<a/20$ fijo y premios reales $A_k$ arbitrarios definimos

$$
R(y,A)=\mathbb{E}_{\mu_y}
\exp\{-u\max_{0\le k\le D}(S(k)+A_k)\}.
$$

Afirmamos que

$$
\log R(y,A)=\log R(0,A)+o(t)                   \tag{Sep}
$$

uniformemente en $A,D$ y en los campos exteriores de un número acotado de tramos dentro de una región común de diámetro $O(t)$. No hace falta regularidad del perfil $A$.

Para verlo dividimos los índices en a lo sumo $m+1$ celdas de diámetro $2t/m+1$ y en cada celda no vacía elegimos $k_j$ que maximiza $A_k$ en ella. Para $p_j\ge0$ con $\sum p_j=u$ ponemos

$$
P_i=\sum_{j:k_j\ge i}p_j\quad(1\le i\le D),\qquad
F(p)=\sum_{i=1}^D B(P_i)-\sum_j p_j A_{k_j}.
$$

El campo $P$ se escribe en el orden de los prefijos y se prolonga por cero. Como es monótono en la ventana, su variación total es a lo sumo $2u$, incluso al contar los bordes. Acotando el máximo por debajo por un promedio y aplicando (Uni), para $m$ fijo,

$$
\log R(y,A)\le\min_p F(p)+o(t).
$$

Tomamos ahora un minimizador $p$ y prolongamos $B$ linealmente a la izquierda de cero con pendiente $B'_+(0)$. Por la condición de optimalidad convexa sobre el simplex existen $q_i\in-\partial B(P_i)$ tales que, si $M(k)=\sum_{i=1}^k q_i$, los números $A_{k_j}+M(k_j)$ son máximos entre los representantes siempre que $p_j>0$. En efecto, el objetivo es convexo finito en un entorno del simplex, y sus subgradientes tienen coordenadas $-A_{k_j}-\sum_{i\le k_j}q_i$ por la regla de composición con una aplicación lineal. Uno de esos subgradientes soporta el mínimo en el simplex. Esto último se sigue también separando el epígrafo del objetivo del producto del simplex por el intervalo abierto de valores estrictamente inferiores al mínimo. La componente vertical de la separación es no nula por la finitud local. Podemos usar $q_i$ constante en cada tramo entre representantes consecutivos, pues reemplazarla por el promedio en ese tramo no altera los valores en los cortes. Por elección de los representantes,

$$
u\max_k(A_k+M(k))
\le \sum_j p_j(A_{k_j}+M(k_j))+C(t/m+1).
$$

**Tratamiento de las esquinas.** Fijamos $\varepsilon>0$ pequeño. Hay una malla finita de puntos de diferenciabilidad de $B$ en $(0,a/4)$ tal que para cada $p_0\in[0,u]$ y cada $q_0\in-\partial B(p_0)$, el valor $q_0$ puede aproximarse con error $\varepsilon$ mediante una combinación convexa de dos valores $-B'(s)$ en puntos de la malla a distancia a lo sumo $\varepsilon$ de $p_0$. En efecto, los puntos a izquierda y derecha encuadran todos los subgradientes. Cerca de cero se usa el primer punto positivo, elegido con $B'(s)$ a distancia a lo sumo $\varepsilon$ de $B'_+(0)$.

En cada tramo entre cortes reemplazamos el parámetro $P_i$ por los dos de esa combinación, en dos subtramos de las proporciones correspondientes con redondeo entero. Denotamos por $\widetilde P$ el nuevo campo y por $\widetilde M(k)$ las sumas de los valores $-B'(\widetilde P_i)$ en los prefijos. Se tiene

$$
\max_i|\widetilde P_i-P_i|\le\varepsilon,\qquad
\max_j|\widetilde M(k_j)-M(k_j)|\le 2t\varepsilon+C(m+1).
$$

Bajo $\mu_{y+\widetilde P}$, para $\delta>0$ fijo, con probabilidad tendiente a uno se cumple simultáneamente en $k$,

$$
|S(k)-\widetilde M(k)|\le \delta t.
$$

En efecto, se perturba el campo en un prefijo por $\pm h$. Todas estas operaciones caben en (Uni). Al dividir la ventana en $O(m+1)$ subtramos se aumenta la variación total en a lo sumo $C(m+1)\varepsilon$, y al perturbar el prefijo se añade a lo sumo $2h$. Se toman $\varepsilon$ y $h$ pequeños para $m$ fijo. Como los parámetros de la ventana pertenecen a una malla finita de puntos interiores de diferenciabilidad, por (Uni) el logaritmo de la transformada centrada es a lo sumo $t\,o(h)+o(t)$, uniformemente. Se elige primero $h$ pequeño y luego $t$ grande. Chernoff y una unión sobre los prefijos dan la afirmación. Por el diámetro de cada celda y la acotación de los subgradientes, en este evento $|S(k)-M(k)|\le C(\delta+\varepsilon+1/m)t+O(m+1)$ para todo $k$.

El cambio de medida inverso introduce en el exponente $\sum_j p_j S(k_j)+\sum_{i=1}^D(\widetilde P_i-P_i)\eta_i$, en el orden de los prefijos, y aporta la normalización logarítmica $\sum_i B(\widetilde P_i)+o(t)$. En el evento anterior la suma de los módulos de las sumas de gradientes en los subtramos de $\widetilde P-P$ es a lo sumo $Ct+C(m+1)\delta t$, por la cota uniforme sobre los prefijos respecto de $\widetilde M$. Por tanto

$$
\log R(y,A)\ge\min_p F(p)-
Ct\big(1/m+\delta+\varepsilon+(m+1)\varepsilon\delta\big)-o(t).
$$

Las cotas valen también con $y=0$. Dejando primero crecer $t$ y luego haciendo tender $\delta,\varepsilon$ a cero y $m$ a infinito se demuestra (Sep).

### 5.2. Tres fronteras y dos corrientes de signo positivo

Tomamos $0\le w<u<a/20$ suficientemente pequeños, $M=\lceil4t\rceil$ y $z=u{\bf1}_{(-M,0]}+w{\bf1}_{(0,M]}$. Sea $J_x$ el aumento de altura del sitio $x$ en tiempo $t$. Por estacionariedad,

$$
\mathbb{E}_{\mu_z} e^{-uJ_{-M}+(u-w)J_0+wJ_M}=1.              \tag{Tres}
$$

En efecto, $\eta_i(t)-\eta_i(0)=J_{i-1}-J_i$, de modo que el exponente da el cambio del logaritmo del peso entre cero y $t$. Las esperanzas incluyen los relojes futuros independientes. Para cada $x=-M,0,M$, el cono hacia atrás tiene desplazamiento máximo $D_x$ de ley Poisson de media $t$. En el suceso $D_x\le2t$,

$$
J_x=\max_{0\le k\le D_x}
[S_x(k)+A_x(k)],
$$

con $S_x(k)$ la suma de los $k$ gradientes que terminan en $x$ y $A_x(k)$ el premio desde $x-k$ hasta $x$. Las exploraciones detenidas cuando intentan superar $2t$ usan conjuntos disjuntos de relojes. Restringir (Tres) a los tres sucesos cambia su lado izquierdo en $o(1)$. En efecto, antes de tomar esperanza el peso total respecto de $\mu$ es $e^{-\sum_i z_i\eta_i(t)}/Z(z)$. Cauchy–Schwarz da como cota del error $Z(2z)^{1/2}/Z(z)$ por la raíz de la probabilidad de fallo. Por (Uni) el exponente dividido por $t$ del cociente puede hacerse arbitrariamente pequeño tomando $u$ pequeño, mientras la probabilidad de fallo es exponencialmente pequeña con tasa fija.

Ponemos $Q=-B$ y $b=u-w$. En la ventana central, la exponencial de un candidato a $bJ_0$ cambia $z$ de $u$ a $w$ en el prefijo de longitud $k$. En la derecha un candidato a $wJ_M$ lo cambia de $w$ a cero en el prefijo de longitud $l$. La nueva normalización respecto de la antigua aporta, por (Uni), el factor

$$
\exp\{k[Q(u)-Q(w)]+lQ(w)+o(t)\}.
$$

El nuevo campo sigue anulándose sobre la ventana de la izquierda. Su variación total es a lo sumo $2u+2b+2w=4u<a/4$, aun al representar con tramos vacíos los prefijos de longitud cero. Igualmente $2z$ tiene variación a lo sumo $4u$. Por (Sep), la esperanza del factor negativo en la izquierda se puede reemplazar por la calculada en $\mu$, con error multiplicativo $e^{o(t)}$ uniforme en los candidatos y los relojes. Para los dos máximos de signo positivo sustituimos las exponenciales por las sumas de exponenciales. Esto cuesta a lo sumo $(2t+1)^2$ como factor en las dos comparaciones.

Al promediar sobre los relojes separados resulta, para $w>0$,

$$
0=t^{-1}\log C_t(u)
+\Phi(u-w,Q(u)-Q(w))+\Phi(w,Q(w))+o(1),                    \tag{DosP}
$$

donde $C_t(u)=\mathbb{E}_\mu[e^{-uJ_{-M}}{\bf1}_{\{D_{-M}\le2t\}}]$. En efecto, cada suma positiva promediada con parámetros $(d,\lambda)$ da $B_t(d,\lambda)$ restringida al cono corto. La parte omitida es a lo sumo

$$
B_t(2d,2\lambda)^{1/2}
\left(\mathbb{E}[(1+D_x){\bf1}_{\{D_x>2t\}}]\right)^{1/2}
$$

por Cauchy–Schwarz en el espacio de índices y relojes. Es exponencialmente pequeña pues $|\lambda|\le C d$ por la cota de Lipschitz de $B$ y $\Phi(2d,2\lambda)\to0$ uniformemente en esas direcciones. La suma completa tiene tasa positiva por el término sin avances. Para $w=0$ se omite directamente el factor de la derecha y queda $0=t^{-1}\log C_t(u)+\Phi(u,Q(u))+o(1)$.

Al restar se cancela la única corriente de signo negativo. Con $J(u)=\Phi(u,Q(u))$ obtenemos

$$
\Phi(u-w,Q(u)-Q(w))=J(u)-J(w)
\qquad(0<w<u).
$$

Como $Q$ es finita y cóncava se obtiene exactamente la identidad local (Cad), ya excluida. Esto prueba la imposibilidad de (AdM) y, en particular, de (E).

## 6. Una respuesta a distancia que no desaparece

Sea $\mu$ una ley estacionaria en espacio y tiempo de los gradientes enteros de primer momento finito. Para $z$ de soporte finito escribimos

$$
\|z\|_{\mathrm{TV}}=\sum_{i\in\mathbb{Z}}|z_i-z_{i-1}|,\qquad
S(I)=\sum_{i\in I}\eta_i,\qquad
G(z)=\log Z(z),\qquad G_n(s)=G(s{\bf1}_{[1,n]}).
$$

Contamos en la variación ambos saltos exteriores. Sea $a>0$ arbitrario tal que $Z(z)<\infty$ para los campos no negativos con $\|z\|_{\mathrm{TV}}<a$. No se supone una cota uniforme del tamaño del soporte. Basta la finitud de $Z(s{\bf1}_I)$ para $0<s<a/2$ y todo intervalo finito $I$, pues por descomposición en conjuntos de nivel un campo no negativo es suma de indicadores de intervalos con coeficientes positivos de suma $\|z\|_{\mathrm{TV}}/2$, y se aplica Hölder.

**Teorema.** Existen $m<\infty$ y $\epsilon>0$, que pueden depender de $a$ y de la ley, tales que para todo $R$ se pueden elegir un intervalo finito $I$ a distancia al menos $R$ de cero, un campo $z\ge0$ y un $h>0$ con

$$
\begin{gathered}
z_0>0,\qquad
\|z\|_{\mathrm{TV}},\ \|z+h{\bf1}_I\|_{\mathrm{TV}}<a,\qquad
\mathbb{E}_{\mu_z}\eta_0-\mathbb{E}_{\mu_{z+h{\bf1}_I}}\eta_0\ge\epsilon .
\end{gathered}                                                   \tag{Resp+}
$$

Ambos campos tienen a lo sumo $m$ tramos constantes no nulos. En particular, en un campo intermedio $\widetilde z$,

$$
\operatorname{Cov}_{\mu_{\widetilde z}}
(\eta_0,S(I))\ge 2\epsilon/a .               \tag{Cov+}
$$

Este enunciado no depende de una cota diagonal de las covarianzas. Si, además, $\mathbb{E}_\mu e^{\delta|\eta_0|}<\infty$ para algún $\delta>0$ y $\sup_n G_n(s)/n<\infty$ para cada $s>0$ suficientemente pequeño, también se cumplen (Resp+) y (Cov+) con el signo opuesto, para otras elecciones de campos, intervalos y constantes.

**Estos supuestos adicionales bajo contacto cuadrático.** Con la hipótesis (Q) de [C] en la densidad realizada $\rho$, la estimación (Esp) da

$$
\mathbb{P}_\mu\{|S([1,n])-\rho n|>y\}
\le C(1+n)^2\exp\{-d\min(y^3/n^2,y)\}.
$$

Para $y\ge n$ el exponente es lineal en $y$. Integrando la cola se verifican las condiciones adicionales y la finitud de todas las transformadas en una bola de variación suficientemente pequeña. El resultado de signo positivo sólo necesita la finitud especificada antes del teorema.

### 6.1. Reducción al crecimiento de una caja homogénea

Damos la prueba simultánea con $\sigma=1$ para el primer signo y $\sigma=-1$ para el segundo. Ponemos $F=\sigma G$ y $F_n=\sigma G_n$. Suponemos por contradicción que para cada número fijo $m$ de tramos la parte positiva de

$$
\sigma\,[\mathbb{E}_{\mu_z}\eta_i-\mathbb{E}_{\mu_{z+h{\bf1}_I}}\eta_i]
=\partial_i F(z+h{\bf1}_I)-\partial_i F(z)
$$

está acotada por $\omega_m(R)\to0$ cuando $\operatorname{dist}(i,I)\ge R$, para los campos del enunciado trasladados a $i$. La derivada $\partial_i$ se toma en la coordenada del campo en $i$. Es lícita para $z_i>0$ porque se pueden variar ambas direcciones en esa coordenada conservando la finitud. Las integraciones desde amplitud cero se entienden por continuidad y límite desde el interior, por convexidad de $G$ y dominación por transformadas en los vértices de cajas admisibles.

Para $z$ no negativo con a lo sumo $m$ tramos, variación menor que $a/4$ y $z_i>0$, se tiene

$$
\partial_i F(z)\le C_m.               \tag{LocM}
$$

En efecto, fijo $R_0$ grande según $m$, conservamos primero el campo en $|k-i|<R_0$. La derivada está acotada superiormente en esa caja fija. Para $\sigma=1$ basta controlar $\mathbb{E}_{\mu_z}\eta_i^-$, usando $\eta_i^-\le C_\tau(1+e^{-\tau\eta_i})$, la finitud en una caja algo mayor de amplitudes y Jensen en el denominador. Para $\sigma=-1$ se controla $\mathbb{E}_{\mu_z}\eta_i^+$ por Hölder y el momento exponencial local, reduciendo la bola si es preciso. Los campos en una ventana fija con variación a lo sumo $a/4$ forman un compacto y las cotas superiores para $Z$ se obtienen por convexidad en pequeños rectángulos finitos de amplitudes no negativas. Reponemos ahora un tramo exterior constante a la vez, de adentro hacia afuera en cada lado. Las variaciones intermedias están acotadas por la original al ser restricciones a intervalos. Cada aumento de la derivada está acotado por $\omega_{m+4}(R_0)$, tras contar los posibles cortes. Esto demuestra (LocM).

Sea $a_1>0$ suficientemente pequeño, por ejemplo $a_1<a/100$, y en el caso del segundo signo lo reducimos según los supuestos adicionales. Sea $I$ un intervalo de longitud $n$, $y$ un campo no negativo de a lo sumo $m$ tramos, de variación a lo sumo $4a_1$ y nulo en $I$. Para $0\le s\le h\le a_1$ y $R$ entero suficientemente grande, probamos

$$
\begin{aligned}
&F(y+h{\bf1}_I)-F(y+s{\bf1}_I)\\
&\hspace{8pt}\le F_{(n-2R)^+}(h)-F_n(s)
+C_m R + C_m n\,\omega_{m+8}(R).
\end{aligned}\tag{IncF}
$$

Aquí $F_0=0$ y se toman módulos $\omega_m$ no decrecientes en $m$. Dejamos fijas en $s$ dos franjas extremas de ancho $R$ y subimos primero sólo el núcleo de $I$ a $h$. En cada sitio del núcleo, el cambio de la derivada frente a hacer lo mismo con $y=0$ se acota por arriba agregando los tramos de $y$ uno a uno y usando la hipótesis a distancia $R$. La variación queda dentro del margen indicado, pues cada parte exterior se va recorriendo sin huecos desde el borde próximo a $I$. Integrando en el nivel del núcleo se incurre en el último error de (IncF). Terminar de subir las franjas en el campo con $y$ cuesta a lo sumo $C_m R$ por (LocM). En el campo sin $y$ la expresión final con franjas a nivel $s$ se acota por arriba partiendo del núcleo a nivel $h$ y añadiendo las franjas desde cero hasta $s$, con el mismo tipo de costo. El término inicial en esa comparación es exactamente $F_n(s)$. Si no hay núcleo se hace el cálculo con el núcleo vacío. Así quedan controladas las franjas sin suponer nada sobre la covarianza de sitios próximos.

### 6.2. Existencia del límite y aditividad forzada

Para cada $h\in[0,a_1]$ se tiene $|F_n(h)|\le C n$. La cota superior resulta de (LocM) por integración. Para la inferior se usa Jensen si $\sigma=1$ y el supuesto de crecimiento si $\sigma=-1$. En (IncF) tomamos $s=0$ y anexamos a un tramo homogéneo otro de longitud $k>2R$ y nivel $h$. Iteración y división por la longitud total dan

$$
\limsup_{n\to\infty}\frac{F_n(h)}{n}
\le \frac{F_{k-2R}(h)}k+C R/k+C\,\omega_{9}(R).
$$

Para $R$ fijo tomamos $k-2R$ sobre una subsucesión que realiza el límite inferior y luego enviamos $R$ a infinito. Por tanto existe $B(h)=\lim_n G_n(h)/n$.

En una lista fija de intervalos sucesivos $I_j$ con $|I_j|/t\to l_j$ y campo de variación $<a_1$, añadimos un tramo cada vez de izquierda a derecha. Aplicando (IncF) con $s=0$, dejando crecer $t$ y luego $R$, obtenemos

$$
\limsup_{t\to\infty}t^{-1}F\left(\sum_j s_j{\bf1}_{I_j}\right)
\le \sigma\sum_j l_j B(s_j).
$$

Para la desigualdad opuesta partimos de ese campo y elevamos sucesivamente cada tramo, incluidos los huecos, al nivel común $h=\max_j s_j$, de izquierda a derecha. La parte ya elevada es constante y la variación del exterior de cada tramo es menor que $4a_1$. Aplicando (IncF) con $s=s_j$ a los incrementos, el costo total dividido por $t$ es a lo sumo $\sigma\sum_j l_j[B(h)-B(s_j)]+o(1)$ en el sentido de límite superior. El valor final dividido por $t$ converge a $\sigma B(h)\sum_j l_j$. Esto prueba (AdM) con radio $a_1$, imposible por la sección anterior. Se obtiene (Resp+) con el signo correspondiente.

Por último, el segmento entre los dos campos permanece en la bola de variación. Para $0<r<h$,

$$
\frac{d}{dr}\mathbb{E}_{\mu_{z+r{\bf1}_I}}\eta_0
=-\operatorname{Cov}_{\mu_{z+r{\bf1}_I}}(\eta_0,S(I)).
$$

Hay continuidad en los extremos, usando un margen de transformadas en la coordenada cero, y diferenciabilidad en el interior. El teorema del valor medio y $h<a/2$ dan (Cov+).

**Consecuencia para las notas anteriores.** La cota (CPo) queda refutada ya para $Y_i=\eta_i$ y para campos no negativos. También queda refutada (CI) con cualquier función de distancia que tienda a cero. Si falla la finitud de las transformadas, estas condiciones ya fallan por definición. En todos los casos falla la condición de [B]

$$
\sum_{i_2,\dots,i_l\in\mathbb{Z}}
|\kappa_\mu(\eta_0,\eta_{i_2},\dots,\eta_{i_l})|
\le l! C^l,\qquad l\ge2,                  \tag{C1}
$$

donde se incluyen índices repetidos. En efecto, como en la sección 15 de [C], (C1) implica, para $\|z\|_\infty$ pequeño,

$$
\operatorname{Cov}_{\mu_z}(\eta_0,\eta_j)=
\sum_{k\ge0}\frac{(-1)^k}{k!}\sum_{i_1,\dots,i_k}
z_{i_1}\cdots z_{i_k}\,
\kappa_\mu(\eta_0,\eta_j,\eta_{i_1},\dots,\eta_{i_k}).
$$

Para justificarlo, en cada soporte finito la serie de cumulantes del logaritmo de la transformada converge absolutamente en una bola de radio independiente del soporte, por (C1) y traslación. Al exponenciarla, los coeficientes son los momentos formales. Para cada dirección real, la subserie par da por convergencia monótona la integrabilidad del coseno hiperbólico de la combinación lineal, luego la de ambas exponenciales. Así se identifica la serie con la transformada cerca de cero y se puede derivar dos veces su logaritmo. En el término de orden $k$ del desarrollo de la covarianza, la suma de módulos en $j$ está acotada por $(k+2)(k+1)C^2(C\|z\|_\infty)^k$. Para cada $k$ la cola espacial tiende uniformemente a cero por sumabilidad de los módulos de los cumulantes. La convergencia dominada en $k$ da (CI). La contradicción es con la uniformidad bajo cambios de ley. No se deduce el fracaso de la sumabilidad de las covarianzas ordinarias de orden dos en el campo nulo.

### 6.3. Bloques de longitud comparable a su separación

Podemos precisar la escala si para algún $s_0>0$ se tiene

$$
\sup_{n\ge1}G_n(s_0)/n<\infty .                     \tag{L}
$$

Esta condición se verifica bajo (Q) por la cota anterior. Aquí basta un solo signo de la transformada. Para un campo $y$ escribimos

$$
\Delta_{h,I}G(y)=G(y+h{\bf1}_I)-G(y).
$$

**Teorema.** Bajo (L), para todo $a>0$ existen $c>0$, $C<\infty$ y un entero $m$ tales que para cada $t$ suficientemente grande se pueden elegir dos intervalos $I,J$ y un campo $y\ge0$, todos soportados en $[-Ct,Ct]$, y dos números $h,k\ge c$, de modo que

$$
\begin{gathered}
\min\{|I|,|J|,\operatorname{dist}(I,J)\}\ge ct,\\
\boxed{\left|\Delta_{h,I}\Delta_{k,J}G(y)\right|\ge ct.}         \tag{Mac}
\end{gathered}
$$

Todos los campos $y+r{\bf1}_I+s{\bf1}_J$, $0\le r\le h$, $0\le s\le k$, tienen variación menor que $a$, a lo sumo $m$ tramos constantes no nulos y transformada finita. En particular para algún campo interior $z$ del rectángulo,

$$
\left|\operatorname{Cov}_{\mu_z}(S(I),S(J))\right|\ge c' t,
\qquad
\max_{i\in I}\left|\operatorname{Cov}_{\mu_z}(\eta_i,S(J))\right|
\ge c''>0.                                      \tag{MacCov}
$$

A diferencia de (Cov+), aquí no se prescribe el signo.

**Demostración.** Reducimos $a$ para que $a<s_0$. Para $y\ge0$ de variación menor que $a$, contenido en un intervalo de longitud $D$, se tiene

$$
|G(y)|\le C_0D.                     \tag{Lin}
$$

En efecto se descompone $y$ en intervalos como al comienzo de la sección y se aplica convexidad con los campos $s_0{\bf1}_K$ y el campo cero. Para la cota inferior basta Jensen.

Si el resultado fuera falso, tomando $c=1/n$, $C=m=n$ se tendría una subsucesión $t=t_n\to\infty$ en la que las diferencias mixtas de (Mac) son $o(t)$ para toda geometría en una ventana de tamaño $O(t)$, con un número acotado de tramos, amplitudes de incremento fijas positivas, variación menor que $a$ y las tres magnitudes geométricas acotadas inferiormente por una fracción fija positiva de $t$. Los extremos de los intervalos pueden variar con $t$.

Primero eliminamos la restricción inferior de longitud de los dos intervalos, conservando la de separación. Trabajaremos en adelante con fondos de variación menor que $a/10$ e incrementos de amplitud menor que $a/10$. Si $I$ está a la izquierda de $J$, prolongamos $I$ hacia la izquierda mediante un intervalo adyacente $K$ de longitud $\lceil t\rceil$. Entonces

$$
\Delta_{h,I}G(y)=\Delta_{h,I\cup K}G(y)
-\Delta_{h,K}G(y+h{\bf1}_I).
$$

Hacemos lo mismo a la derecha de $J$. Aplicando ambas identidades, la diferencia original es suma con signos de cuatro diferencias con longitudes suficientes, sin disminuir la separación. En cada nuevo campo la contribución de cada uno de los dos lados a la variación es a lo sumo $4h$ o $4k$, incluidos los desplazamientos del fondo. El radio $a$ alcanza y el número de tramos sigue acotado. Se obtiene la misma estimación $o(t)$.

Fijemos $a_2=a/100$ y una lista de tramos como en (AdM) de variación menor que $a_2$, con amplitudes fijas. Se permiten sus restricciones a intervalos y el corte de un número acotado de subintervalos en los argumentos que siguen, siempre dentro del margen $a/10$. Si se añade un intervalo $K$ de longitud a lo sumo $\delta t+1$ y nivel fijo $h\le a_2$ a un fondo $y$ nulo en $K$, se tiene, en los casos que usaremos,

$$
|\Delta_{h,K}G(y)|\le C_1(\delta t+1)+o(t).      \tag{Fr}
$$

En efecto, se conserva el fondo a distancia menor que $\lceil\delta t\rceil$ de $K$. La variación de esta restricción no aumenta. El resto se reincorpora por tramos constantes, desde el más próximo hacia afuera en cada semieje, de modo que cada fondo intermedio es una restricción del original. El cambio de $\Delta_{h,K}G$ en cada paso es $o(t)$ por la diferencia mixta ya probada, a $\delta>0$ fijo. En el fondo restringido basta (Lin) en una ventana de longitud a lo sumo $3\delta t+3$. El argumento vale también para el fondo cero.

Al añadir a un prefijo de la lista el siguiente tramo $I$ de nivel $h$, separamos de $I$ una franja izquierda de longitud $\min(|I|,\lceil\delta t\rceil)$. Su costo, tanto con el prefijo como sin él, está controlado por (Fr) si añadimos esa franja al final. Los fondos que intervienen son el prefijo, el resto de $I$ o su suma. Su variación es a lo sumo $3a_2$. El costo de añadir el resto de $I$ al prefijo difiere del costo sin prefijo en $o(t)$, pues todo el prefijo está a distancia al menos $\delta t$ y se lo puede agregar por tramos. Sumando, dividiendo por $t$ y haciendo $\delta\downarrow0$, se obtiene

$$
G\left(\sum_j s_j{\bf1}_{I_j}\right)
=\sum_j G_{|I_j|}(s_j)+o(t).              \tag{Sum}
$$

El número de tramos se mantiene fijo al pasar al límite.

Por (Lin) y convexidad, se puede extraer una subsucesión común tal que $G_{\lfloor t\rfloor}(s)/t\to B(s)$ para todo $0\le s<a_2/2$. En detalle, se extrae en los racionales y se usa equicontinuidad en compactos interiores, tomando $B(0)=0$. Para $n/t\to l$ racional, (Sum) con tramos iguales da $G_n(s)/t\to l B(s)$, primero dividiendo $\lfloor t\rfloor$ en partes de una misma longitud con resto acotado y luego concatenando el número requerido de partes. Un cambio de longitud $o(t)$ cuesta $o(t)$ por (Sum) y (Lin). Para $l$ real, las mismas dos estimaciones acotan el error al reemplazarlo por un racional $l'$ por $C_0|l-l'|$ en límite superior tras dividir por $t$. Resulta (AdM) con radio $a_2$ en una subsucesión, contradicción.

Finalmente la continuidad de $G$ en el rectángulo y la diferenciabilidad en las direcciones de los dos intervalos en su interior se siguen del margen en (L). Aplicando dos veces el teorema del valor medio, la diferencia mixta es $hk$ por la covarianza en un punto interior. Como $h,k\le a/2$ y $|I|\le 2Ct+1$, esto da (MacCov).

## 7. Una ley de interfaz sin hipótesis sobre el equilibrio

Esta construcción utiliza (As), su versión para perfiles finitos y la derivabilidad de $\Phi$ en un punto $(b,\lambda)$ tal que

$$
b>0,\qquad 0<c_*:=\Phi_\lambda(b,\lambda)<1 .
$$

No se presupone (CI). Es importante mantener la restricción de velocidad en el argumento de accesibilidad.

Sea $x$ no negativo de soporte finito. Usamos la normalización

$$
V_t^0(x)=\frac{\mathbb{E} S(M_t x)}{B_t},\qquad
V^0(x)=\lim_{t\to\infty}V_t^0(x)=V(x)/V(e_0).
$$

Se tiene $\max_i x_i\le V_t^0(x)\le S(x)$, por comparación con una entrada o con la suma de todas. Por losas independientes y convergencia dominada usando $\mathbb{E} S(M_s x)\le B_s S(x)$,

$$
\mathbb{E} V^0(M_s x)=e^{s\Phi}V^0(x).                \tag{Aut}
$$

En efecto $B_{t+s}/B_t\to e^{s\Phi}$. Construiremos un perfil entero aleatorio $h$ anclado por $h_0=0$, de ley $\nu$, tal que

$$
V^0(x)=\mathbb{E}_\nu\max_i x_i\exp\{b h_{-i}-\lambda i\}.             \tag{Rep}
$$

El signo en $-i$ deshace la reflexión usada en la matriz.

### 7.1. Cambio de ley y acceso desde otra fila

Ponderamos el entorno $\omega$ y una fila final $k$ con la ley

$$
\mathbb{Q}_t(d\omega,k)=B_t^{-1}(M_t)_{k0}\,\mathbb{P}(d\omega).
$$

En esta ley definimos $h_{-i}^{(t)}=A_t(i,k)-A_t(0,k)$, usando $-\infty$ para un origen que no accede a $k$. Entonces

$$
e^{b h_{-i}^{(t)}}=e^{\lambda i}\frac{(M_t)_{ki}}{(M_t)_{k0}},
\qquad \mathbb{E}_{\mathbb{Q}_t} e^{b h_{-i}^{(t)}}\le e^{\lambda i}.    \tag{Raz}
$$

La desigualdad permite al principio una pérdida de masa. Vamos a excluirla en el límite.

Tomemos un óptimo medible de cero a $k$. Sean $m_s$ su desplazamiento y $p_s$ su premio hasta $s\le t$. Para $u,v$ reales pequeños, cortando en $s$ y sumando sobre todas las posiciones de corte,

$$
\mathbb{E}_{\mathbb{Q}_t} e^{u p_s+v m_s}
\le \frac{B_s(b+u,\lambda+v)B_{t-s}(b,\lambda)}{B_t(b,\lambda)}
\le C_{u,v}\exp\{s[\Phi(b+u,\lambda+v)-\Phi(b,\lambda)]\}.
$$

La primera cota usa que cada tramo es óptimo a extremos fijos, y la segunda vale uniformemente en los tiempos por (As) y la acotación en tiempos compactos. Elijamos $\delta>0$ con $2\delta<c_*<1-2\delta$. Por Chernoff, usando $v$ pequeño de ambos signos para el desplazamiento y $u>0$ para el premio,

$$
\mathbb{Q}_t\{m_s\notin[\delta s,(1-\delta)s]
\text{ o }p_s>C_0 s\}\le C e^{-d s}.
$$

Desde la fila fija $i$, el máximo desplazamiento hacia adelante en la representación de $M_s$ tiene ley original $\operatorname{Pois}(s)$, pues se avanza en el primer anillo de la fila activa. La probabilidad de que sea menor que $(1-\delta/2)s$ es también a lo sumo $Ce^{-ds}$ bajo $\mathbb{Q}_t$. En efecto, el evento es decreciente en las marcas mientras cada $(M_t)_{k0}$ es creciente en ellas. Por la desigualdad de asociación de variables independientes, la esperanza de su producto con el indicador se acota por el producto de las esperanzas. Basta aplicar la desigualdad de Harris en celdas de Bernoulli, truncando los pesos, refinar las celdas como en (BK) y retirar el truncamiento. Se suma luego en $k$.

Si $s\ge2|i|/\delta$, fuera de los fallos anteriores se puede llegar desde $i$ a $m_s$ a tiempo $s$, avanzando tan pronto como sea posible y quedándose luego en esa fila. Se toma la continuación del óptimo elegido y se pierde a lo sumo $p_s$. Así, para $2|i|/\delta\le s\le t$,

$$
\mathbb{Q}_t\{h_{-i}^{(t)}<-C_0s\}\le C e^{-ds}.      \tag{AccI}
$$

En particular la falta de acceso tiene probabilidad exponencialmente pequeña en $t$ para cada $i$ fijo. Por cambio de raíz en (Raz) y traslación de las filas,

$$
\mathbb{E}_{\mathbb{Q}_t}\left[e^{b h_{-i}^{(t)}}
{\bf1}_{\{h_{-i}^{(t)}>y\}}\right]
=e^{\lambda i}\mathbb{Q}_t\{-\infty<h_i^{(t)}<-y\}.
$$

Esto excluye la pérdida de masa en todo límite cuando $t\to\infty$. Basta tomar el límite superior en $t$ a $y$ fijo y aplicar (AccI) con $s=y/C_0$. No se precisa una cota uniforme a horizontes cortos.

### 7.2. Determinación de la ley y transporte

Las cotas anteriores dan ajuste de las leyes locales, con límites sobre perfiles enteros. Los posibles valores $-\infty$ desaparecen en cada ventana fija. Para pasar a (Rep) observemos que

$$
0\le V_t^0(x)-
\mathbb{E}_{\mathbb{Q}_t}\max_i x_i e^{b h_{-i}^{(t)}-\lambda i}
\le\sum_{i:x_i>0} x_i\,
\mathbb{Q}_t\{h_i^{(t)}=-\infty\}.
$$

Los términos omitidos son precisamente los destinos $k$ inaccesibles desde cero. Se los mayoró sumando sobre los demás orígenes y se trasladó cada uno a cero. El error tiende a cero y las cotas de colas permiten pasar al límite a lo largo de cualquier subsucesión convergente.

La representación (Rep) determina la ley. Fijemos una lista finita de índices $i\ne0$, enteros $a_i$ y $x_i=e^{b a_i+\lambda i}$ en esa lista. Dejemos cero el resto salvo $x_0=e^{b a_0}$. Al aumentar $a_0$ en uno, el incremento de $V^0(x)$ es

$$
(e^b-1)e^{b a_0}\,
\nu\{h_{-i}\le a_0-a_i\text{ para todo }i\text{ de la lista}\}.
$$

Se usó que las alturas son enteras. Se obtiene la convergencia de toda la familia de leyes y la misma unicidad vale para medidas finitas en vez de probabilidades.

Escribamos $(\tau_j h)_i=h_{i+j}-h_j$. Por (Raz), cambiando el origen a $-j$ en la matriz y pasando al límite con (AccI), para toda función cilíndrica acotada $F$,

$$
\mathbb{E}_\nu[e^{b h_j}F(\tau_j h)]=e^{-\lambda j}\mathbb{E}_\nu F(h).
\tag{Raiz}
$$

En la caja finita el lado derecho se restringe al acceso desde el origen anterior, cuyo fallo tiende a cero. Para las coordenadas con alturas no finitas se puede extender $F$ arbitrariamente de modo acotado, pues bajo la nueva raíz su probabilidad se anula.

Iniciemos ahora OSBD desde $h$ con relojes futuros independientes, sin reanclar las alturas, y pongamos $\widehat h_i(s)=h_i(s)-h_0(s)$. En (Aut) sustituimos (Rep). Por dualidad de caminos, el máximo que aparece al evaluar $V^0(M_s x)$ tiene la misma ley que $\max_i x_i e^{b h_{-i}(s)-\lambda i}$, leyendo los relojes en orden temporal inverso y reflejando las filas. En efecto, al tomar el máximo sobre el índice final $k$, el factor de desplazamiento $e^{\lambda(k-i)}$ cancela $e^{-\lambda k}$ y deja $e^{-\lambda i}$. Por la unicidad de la representación para medidas finitas, se sigue

$$
\boxed{\mathbb{E}_\nu[e^{b h_0(s)}F(\widehat h(s))]
=e^{s\Phi(b,\lambda)}\mathbb{E}_\nu F(h).}         \tag{SemI}
$$

Las identidades se extienden a observadores medibles no negativos por clase monótona. En particular combinando (Raiz) y (SemI),

$$
\mathbb{E}_\nu e^{b h_j(s)}=e^{s\Phi-\lambda j}.
$$

Se obtiene así una ley propia para una inclinación temporal positiva. La demostración no identifica la interfaz con una inclinación espacial de un equilibrio homogéneo ni produce la versión temporal negativa en la misma parametrización.

## 8. Un sitio y todo su exterior en equilibrio

Comenzamos con una propiedad sin hipótesis de regularidad de la forma. Luego, bajo (Q) en una sola pendiente, obtenemos una tasa, incluso para ciertas inclinaciones de campos que cruzan el espacio entre los dos observables. No usamos (CI) ni (CPo).

Sea $f(x)=1+x^+$ y sea $\mu$ el equilibrio de densidad $\rho$ y sean

$$
a_R=\left(\frac{\log(e+R)}R\right)^{1/3},\qquad
\xi(n)=n^{2/3}\log(e+n)^{1/3},\qquad
E_R=\{j\in\mathbb{Z}:|j|\ge R\}.
$$

### 8.1. Desacoplamiento cualitativo sin curvatura

Suponemos únicamente que el equilibrio es de primer momento y densidad espacial determinista. Para todo conjunto fijo finito de sitios $I$, denotando por $\mu_D$ la marginal en $D$,

$$
d_{\mathrm{TV}}(\mu_{I\cup E_R},\mu_I\otimes\mu_{E_R})
\longrightarrow 0.                                  \tag{Ext0}
$$

La convergencia permite medir la configuración exterior entera. Para probarlo se usa de [A] que el equilibrio es función de los relojes pasados. Por convergencia de martingalas, dado $\delta>0$ se puede predecir el vector discreto en $I$ con probabilidad de error menor que $\delta$ usando sólo los relojes de $[-m,m]\times(-m,0]$ para un $m$ fijo suficientemente grande. Basta retener un conjunto finito de valores con probabilidad total alta y aproximar sus indicadores por esperanzas condicionales. Reemplazamos los relojes de esa caja por una copia independiente y calculamos la configuración exterior desde el mismo estado a tiempo $-m$. La nueva configuración exterior tiene ley original y es independiente de la predicción. Para $R>m+1$ nada cambió a la izquierda. Para cambiar algún gradiente de índice $\ge R$ deben sonar en orden al menos los relojes de $m+1$ a $R-1$ en el plazo $m$. La probabilidad está acotada por $\mathbb{P}\{\operatorname{Pois}(m)\ge R-m-1\}$. La desigualdad triangular acota la distancia de (Ext0) por $2\delta$ más este error. Se deja crecer $R$ y luego se hace $\delta\downarrow0$.

Por truncación, para $Y_0$ igual a $\eta_0$ o $f(\eta_0)$,

$$
\sup_{|V|\le1,\ V\text{ medible en }E_R}
|\mathbb{E}[(Y_0-\mathbb{E} Y_0)V]|\longrightarrow0 .
$$

Como consecuencia, para campos reales de soporte finito se tiene

$$
\lim_{a\downarrow0}\ \sup_{\|z\|_\infty\le a}
\left|\mathbb{E}\left[(Y_0-\mathbb{E} Y_0)
\exp\left(\mathrm{i}\sum_j z_j\eta_j\right)\right]\right|=0.
\tag{Im}
$$

En efecto retiramos los sitios $|j|<R$ del campo. El error está acotado por la esperanza de $|Y_0-\mathbb{E} Y_0|$ multiplicado por $\min(2,a\sum_{|j|<R}|\eta_j|)$, que tiende a cero a $R$ fijo. Después se usa la cota exterior y se envía $R$ a infinito. El uso de pesos de módulo uno es esencial para esta prueba.

### 8.2. Tasa bajo contacto cuadrático

Suponemos en lo sucesivo (Q), es decir, que para $|h|$ pequeño, $\kappa h^2\le v(\rho+h)-v(\rho)-ch\le K h^2$ con $\kappa,K>0$ y $0<c<1$. Para $R\ge2$ y cualquier intervalo entero $I\subset[-R/4,R/4]$, se tiene

$$
\boxed{\quad
d_{\mathrm{TV}}\big(\mu_{I\cup E_R},\mu_I\otimes\mu_{E_R}\big)
\le C |I| a_R .\quad}                       \tag{Ext}
$$

El mismo argumento admite conjuntos finitos $I$ en esa ventana. La convención para $d_{\mathrm{TV}}$ es el supremo sobre eventos.

### 8.3. Encaje local desde una pendiente determinista

Recordamos los ingredientes de las secciones 2 y 4 de la nota sobre covarianzas y presión. Con $W_s^x(r)$ el premio óptimo hasta $(x,0)$ desde tiempo $-s$, añadiendo $r$ por cada avance, para $r$ en un compacto y $s\ge1$ se tiene

$$
\mathbb{P}\{|W_s^x(r)-sv(r)|>y\}\le C(1+s)e^{-d\min(y^2/s,y)}.          \tag{Ga}
$$

Además, bajo $\mu$, para $S(J)=\sum_{j\in J}\eta_j$, $m=|J|\ge1$,

$$
\mathbb{P}\{|S(J)-\rho m|>y\}\le C(1+m)^2 e^{-d\min(y^3/m^2,y)} .       \tag{Su}
$$

En particular $\|(S(J)-\rho m)/\xi(m)\|_p\le C p$ para $p\ge1$.

Usaremos perfiles iniciales enteros $h_i(-s)=\lfloor-ri+U\rfloor$, con $U$ uniforme en $[0,1)$ independiente de los relojes. Escribimos $Y_s^r(i)=h_{i-1}(0)-h_i(0)$. En los perfiles de un mismo horizonte se usa la misma $U$. Por traslación, o tomando esperanzas en la ley de la fase trasladada, $\mathbb{E} Y_s^r(i)=r$. La perturbación de cada altura frente al perfil real es de módulo a lo sumo uno, por contracción.

Sea $s$ entero grande y $a>0$ pequeño con $sa^4\ge1$. En un proceso estacionario iniciado a $-s$ con ley $\mu$ independiente de los relojes posteriores y de $U$, se tiene

$$
\mathbb{P}\{Y_s^{\rho-a}(i)\le\eta_i(0)\le Y_s^{\rho+a}(i)\}
\ge1-C(1+s)^2e^{-dsa^4}.                             \tag{EncS}
$$

Detallamos el paso a esta versión estacionaria, donde importa preservar la integridad del gradiente.

En dos horizontes $s$ y $S$ con $L\le S/s\le L^2$ se compara el perfil corto de pendiente $r_\pm=\rho\pm a$ con el largo de pendiente $r'_\pm=\rho\pm a'$, $0\le a'\le\theta a$. Se eligen $\theta$ pequeño y luego $L$ entero grande con $L\theta^4\ge2$. Para el signo menos, el desplazamiento hasta el corte del óptimo corto a $i-1$ dividido por $s$ es a lo sumo $c-(\kappa-2\varepsilon)a$, comparando con $\rho$ y usando (Q), (Ga) con tolerancia $\varepsilon sa^2$. Para el óptimo largo a $i$, el premio en la losa final más $r'_-$ por cada avance es al menos $s v(r'_-)-2\varepsilon sa^2$. En efecto se resta al óptimo total el óptimo en la losa anterior, controlado simultáneamente en las $O(s)$ posiciones de corte posibles. Los desplazamientos mayores que $3s$ cuestan probabilidad exponencial en $s$ por accesibilidad. Se compara entonces en la losa final con $r'_- -\theta a$. Por (Q) el desplazamiento largo hasta el corte dividido por $s$ es al menos $c-(4K\theta+3\varepsilon/\theta)a$. En estas cotas se incluye el redondeo usando en (Ga) la mitad de la tolerancia, pues $sa^2$ tiende a infinito. Para el signo más se intercambian los extremos y se invierten las desigualdades. Se eligen $\theta,\varepsilon$ para que la separación sea al menos $\kappa a/2$. Por orden planar y cruce,

$$
Y_s^{\rho-a}(i)\le Y_S^{\rho-a'}(i),\qquad
Y_S^{\rho+a'}(i)\le Y_s^{\rho+a}(i)
$$

salvo probabilidad $C(1+s)^2e^{-dsa^4}$. Las fases de horizontes distintos pueden ser independientes.

Para todo $T\ge Ls$ se itera con horizontes $L^j s$ y perturbaciones $\theta^j a$, terminando con un solo paso de razón en $[L,L^2]$ hasta $T$ con perturbación final cero. Los exponentes son al menos $d 2^j sa^4$, de modo que se conserva la cota de error con constantes nuevas. Al promediar en $T$ y pasar al límite, la ley en el corte $-s$ del perfil de horizonte $T$ converge en promedio a $\mu$ por la unicidad del minimizador bajo (Q) y la construcción por promedios temporales. Es independiente de los relojes de la losa final y de la fase del perfil corto. Para justificar el límite de la probabilidad de encaje basta restringir el cono de dependencia a una caja finita, usar convergencia de las marginales discretas y luego agotar las filas. Así obtenemos (EncS).

En el evento de encaje, si $\eta_i(0)$ difiere de $Y_s^{\rho-a}(i)$, el ancho entre los comparadores es al menos uno. Su media con signo es $2a$. La parte negativa sólo puede aparecer en el fallo de encaje y el segundo momento de cada comparador es $O((1+s)^2)$ por (Ga) y redondeo. Cauchy–Schwarz da por tanto

$$
\mathbb{P}\{\eta_i(0)\ne Y_s^{\rho-a}(i)\}
\le 2a+C(1+s)^2 e^{-d' sa^4}.                    \tag{Cop}
$$

No se pagó un error de una unidad en el gradiente límite.

### 8.4. Tubos en los relojes

Fijamos $M$ grande, $a=(M\log s/s)^{1/4}$. Para cada extremo fijo $x$ y los perfiles de entrada de pendiente $\rho-a$ redondeada o de equilibrio, salvo probabilidad $C_N s^{-N}$, todo óptimo se mantiene en

$$
|y-(x-cu)|\le B a s,\qquad 0\le u\le s,             \tag{Tub}
$$

donde $y$ es la posición a tiempo $-u$. Aquí $N$ se prefija, $B$ depende de las constantes de (Q) y $M$ puede elegirse según $N$.

Probamos primero en cortes enteros $1\le u\le s$. Sea $A_u^x(m)$ el premio de la losa final con $m$ avances. Basta considerar los $m\le 3s$. Para $r=\rho$ o $r=\rho-a$, por (Ga) en $r,r\pm a$ con tolerancia $s a^2$, salvo probabilidad $C(1+s)^2e^{-d s a^4}$, a la vez en todos los cortes enteros,

$$
A_u^x(m)+r m
\le W_u^x(r)+C_0sa^2-a|m-cu| .
$$

Se usa (Q) al comparar los centros y el signo de $m-cu$ al elegir la inclinación. En particular un óptimo $m_*$ para el perfil lineal en esa losa satisface $|m_*-cu|\le C_0sa$. Para el perfil redondeado de horizonte $s$, los valores en el corte $-u$ en las filas $x-m$, al quitar la parte lineal, difieren entre sí en $O(sa^2)$ por (Ga) en la losa precedente y una unión sobre cortes y filas. El corte $u=s$ sólo introduce el error de redondeo.

Para la entrada de equilibrio se toma $r=\rho$. Escribimos $B_m=h_{x-m}(-u)+\rho(x-m)$. Por (Su), simultáneamente sobre cortes y parejas $m,m'\le3s$ se tiene

$$
|B_m-B_{m'}|\le sa^2+\tfrac14 a|m-m'|
$$

salvo probabilidad $C(1+s)^5 e^{-d s a^4}$. En efecto si $k=|m-m'|\le sa$, entonces $(sa^2)^3/k^2\ge sa^4$, y si $k>sa$ se usa $(ak)^3/k^2\ge sa^4$. La comparación del ganador real con $m_*$ absorbe el término $a|m-m_*|/4$ y prueba (Tub) en la malla. La monotonía de los desplazamientos entre cortes enteros sólo obliga a ampliar $B$ en una constante. Esto prueba (Tub) para $M$ suficientemente grande.

Escogemos $s=\lfloor\epsilon R^{4/3}(\log R)^{-1/3}\rfloor$ con $\epsilon>0$ tan pequeño que $Bas<R/10$. Entonces $a\le C a_R$. Para $i\in I$ calculamos $Y_s^{\rho-a}(i)$ con trayectorias restringidas al tubo determinista $\{|y+cu|\le R/2,\ 0\le u\le s\}$, usando un valor convencional si la restricción no tiene solución. El vector $X$ obtenido depende sólo de la fase y de los relojes del tubo. Por (Cop) y (Tub), $\mathbb{P}\{X\ne\eta_I(0)\}\le C |I|a_R$.

Para el exterior se reemplazan los relojes del tubo por una copia independiente y se conserva el mismo perfil inicial de equilibrio. El vector resultante $Z$ en $E_R$ es independiente de $X$. En cada una de las dos realizaciones basta aplicar (Tub) para los dos extremos $-R$ y $R-1$. Los óptimos correspondientes quedan estrictamente fuera del tubo en sus respectivos lados. Para todos los destinos más alejados se puede escoger un óptimo que quede del mismo lado, tomando el mínimo o máximo puntual de dos óptimos del mismo perfil, que es óptimo por intercambio de tramos. Se obtiene así un camino óptimo que utiliza únicamente la región no modificada para cada destino exterior necesario. Al comparar en ambos sentidos, las alturas en esos destinos son exactamente las mismas en las dos realizaciones. En particular $\mathbb{P}\{Z\ne\eta_{E_R}(0)\}\le C_N s^{-N}$. Por acoplamiento con $(X,Z)$ y la desigualdad triangular para las marginales se concluye (Ext), ajustando constantes para $R$ acotado.

### 8.5. Transferencia a campos que pueden atravesar la separación

Sea $Y_0=\eta_0$ o $Y_0=f(\eta_0)$ y $J$ un intervalo de longitud $n\ge1$ a distancia $R\ge2$ de cero. Para $0<\varepsilon<1$ existe $c_\varepsilon>0$ tal que, si

$$
z=u{\bf1}_{\{0\}}+z^{\mathrm{int}}+z^{\mathrm{ext}},\qquad
|u|\le c_\varepsilon,\qquad
\operatorname{supp} z^{\mathrm{int}}\subset\{0<|i|<R\},\qquad
\|z^{\mathrm{int}}\|_{\mathrm{TV}}\le c_\varepsilon/\xi(R)
$$

y $z^{\mathrm{ext}}$ está soportado en $E_R$ y satisface

$$
\left\|\exp\left(-\sum_i z^{\mathrm{ext}}_i(\eta_i-\rho)\right)
\right\|_{8/\varepsilon}\le C_* ,
$$

entonces

$$
\boxed{\left|\operatorname{Cov}_{\mu_z}(Y_0,S(J))\right|
\le C_{\varepsilon,C_*}\,\xi(n)\,a_R^{1-\varepsilon}.}    \tag{Mix}
$$

Todos los campos son de soporte finito. Una condición suficiente para el requisito exterior es que en cada semieje el soporte de $z^{\mathrm{ext}}$ quede contenido en un intervalo de longitud $D$ y $\|z^{\mathrm{ext}}\|_{\mathrm{TV}}\le c_\varepsilon/\xi(D)$, sin restricción adicional en la distancia de esos dos intervalos al origen. En particular puede inclinarse un conjunto de longitud acotada en cada extremo con un radio fijo independiente de $R$.

Para probarlo denotemos $p=1/\varepsilon$, $W(y)=\exp(-\sum_i y_i(\eta_i-\rho))$ y $X=(S(J)-\rho n)/\xi(n)$. La cota (Su) da $\|X\|_q\le C q$ para todo $q\ge1$. Por sumación por partes, para $y$ soportado en una ventana de longitud $D$, $\log W(y)$ es combinación de sumas centradas en intervalos de longitud a lo sumo $D$, con suma de módulos de los coeficientes a lo sumo $\|y\|_{\mathrm{TV}}$. Por tanto

$$
\|\log W(y)\|_q\le C q\xi(D)\|y\|_{\mathrm{TV}}.
$$

Desarrollando la exponencial, para $q$ fijo y $\xi(D)\|y\|_{\mathrm{TV}}$ suficientemente pequeño según $q$ se tiene

$$
\|W(y)-1\|_q\le C_q \xi(D)\|y\|_{\mathrm{TV}}.
$$

Esto también vale en dos ventanas, tratando ambas por separado y reduciendo la constante. Se deduce la condición suficiente para $z^{\mathrm{ext}}$.

Centramos localmente $Y_0$ por su esperanza $m_u$ bajo el campo $u{\bf1}_{\{0\}}$, y ponemos $U=(Y_0-m_u)W(u{\bf1}_{\{0\}})$. Entonces $\mathbb{E} U=0$ y $\|U\|_{2p}\le C_p$. Por (Ext), para cualquier variable $V$ medible en $E_r$ con $r\ge1$,

$$
|\mathbb{E} UV|\le C_p\|V\|_{2p} a_r^{1-1/p}.
$$

En efecto se integra el producto contra la diferencia entre la ley conjunta y el producto de sus marginales, usando Hölder respecto de la variación total y luego Cauchy–Schwarz. Para $r=1$ basta Hölder. Queremos aplicar la cota a $V=W(z^{\mathrm{ext}})W(z^{\mathrm{int}})X'$ con $X'=X$ o $1$.

Empezamos por $V_0=W(z^{\mathrm{ext}})X'$ para el que se usa $r=R$. Incorporamos después, de fuera hacia dentro, las capas de $z^{\mathrm{int}}$ con $r\le|i|<\min(2r,R)$, para potencias de dos $r<R$. El cambio de $V$ en cada paso es medible en $E_r$ y su norma en $L^{2p}$ es a lo sumo $C_{p,C_*}\xi(r)/\xi(R)$. En efecto es el producto de los cuatro factores $W(z^{\mathrm{ext}})$, $X'$, el peso de las capas interiores ya incorporadas y $W(y)-1$ para el campo de la capa actual. A cada uno se aplica la norma de orden $8p$. El campo de las capas ya incorporadas y el de la capa individual tienen variación total a lo sumo una constante por $\|z^{\mathrm{int}}\|_{\mathrm{TV}}$, pues para cada uno se restringe a dos intervalos. La longitud de la ventana actual es a lo sumo $4r$. Se concluye por telescopio y por

$$
\sum_{r=2^j<R,\ j\ge0}
a_r^{1-1/p}\frac{\xi(r)}{\xi(R)}
\le C_p a_R^{1-1/p}.
$$

Así, $|\mathbb{E} UV|\le C_{p,C_*} a_R^{1-1/p}$ para ambas elecciones de $X'$. Finalmente $\mathbb{E} W(z)\ge1$ por Jensen y $|\mathbb{E}_{\mu_z} X|\le C_{p,C_*}$ por Hölder. Restando las dos expresiones con el centrado correspondiente se obtiene (Mix).

Sin campo, la cota toma la forma

$$
|\operatorname{Cov}_{\mu}(Y_0,S(J))|
\le C\xi(n) a_R\log^2(e+R).
$$

En efecto tomamos $p=\log(e+R)$ directamente en la desigualdad de variación total, usando $\|Y_0\|_{2p}+\|X\|_{2p}\le Cp$. Esta cota tiende a cero uniformemente, por ejemplo, cuando $n\le R^{1/2-\delta}$ con $\delta>0$ fijo. La longitud y la intensidad importan en esta estimación. La sección 6 muestra que extenderla a todos los intervalos bajo campos de variación pequeña fija es imposible. Permanece abierta la estimación para intervalos arbitrariamente largos a campo cero.

## Balance

La presión es analítica para cada $b>0$. Las constantes de la demostración pueden deteriorarse cuando $b$ tiende a cero, de modo que el resultado no proporciona por sí mismo el desarrollo crítico. El paso que falla es representar simultáneamente una familia de presiones mediante diferencias de dos primitivas de equilibrio. Las leyes de interfaz de la sección 7 existen por separado y no se ha probado que tengan una parametrización común en el límite $b\downarrow0$.

La cuestión para la escala KPZ es ahora cuantitativa. Interesa estimar el defecto de aditividad cuando los campos tienden a cero junto con el inverso de la escala espacial. La cota inferior de la sección 6 permite que $\epsilon$ se haga arbitrariamente pequeña al reducir $a$. Por eso no descarta que aquel defecto sea despreciable al orden cúbico en una ventana adecuada.
