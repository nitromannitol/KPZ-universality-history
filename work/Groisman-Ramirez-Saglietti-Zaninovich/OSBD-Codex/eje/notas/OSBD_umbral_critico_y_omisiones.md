# El umbral del centrado de Poisson en OSBD

Un conteo mesoscópico de saltos y el control de los cortes seleccionados

NOTA DE INVESTIGACIÓN

[Índice de las notas](00_Indice_OSBD.md)

---

Sea $L=L(t,k)$ el máximo de Poisson LPP en $k$ filas de tasa uno hasta tiempo $t$, y $h_G=h_G(t,k)$ la altura de OSBD en el acoplamiento de [M], con $S\le G\le F$. Escribimos

$$
\ell=t/k,\qquad g=t+2\sqrt{tk},\qquad \sigma=\sqrt\ell\,k^{1/3},
 \qquad E_k=L-h_F.
$$

**Teorema.** Si $k=t^{a+o(1)}$, con $9/13<a<1$ fijo, entonces

$$
\frac{E_k}{\sigma}\xrightarrow{\mathbb{P}}+\infty,\qquad
 \sup_{S\le G\le F}\frac{h_G-g}{\sigma}\xrightarrow{\mathbb{P}}-\infty.
$$

Más precisamente, existe $c_*>0$ tal que para toda sucesión con $\ell\to\infty$ y $k/\ell\to\infty$,

$$
\mathbb{P}\!\left\{E_k\ge c_* k/\ell\right\}\longrightarrow 1 .
 \tag{1}
$$

En una caja determinista de $m$ filas y duración $m\ell$, con $m/\ell\to\infty$ y las condiciones de aspecto de la sección 1, cada intervalo interior fijo $[um,vm]$ contiene con probabilidad tendiente a uno una fila omitida por todas las cadenas máximas. Esto incluye $m=\ell^{1+o(1)}$ incluso si $m/\ell$ crece arbitrariamente despacio.

El argumento usa la comparación de energías (5) y la geometría de los pivotes de [2], las estimaciones de [M] y la convergencia conjunta de uno y dos caminos de [D]. Son resultados internos del proyecto que se toman como insumos. La identidad exponencial de [BSS], el teorema de solapamiento de [Da] y la existencia de optimizadores disjuntos de [DZ] son los insumos publicados o disponibles en arXiv que se precisan abajo.

**Elección de escala.**

Las secciones 1 y 2 cuentan en $L^1$ los saltos de exactamente dos filas de la cadena canónica. La sección 3 los convierte en omisiones forzosas en una caja de extremos fijos. La sección 4 permite que el camino de OSBD elija los extremos dentro de ventanas KPZ. Las secciones 5 y 6 controlan los itinerarios entre franjas independientes y permiten fijar una altura de franja $M\ell$, con $M$ absoluto. En particular,

$$
\frac{k}{\ell\sigma}=\frac{k^{2/3}}{\ell^{3/2}}
 =\left(\frac{k}{t^{9/13}}\right)^{13/6}.
$$

Cuando $k/t^{9/13}\to\infty$ y $k/t\to0$ ese cociente diverge. Como $L-g=O_{\mathbb{P}}(\sigma)$ y $h_G\le h_F$, se obtienen las dos divergencias afirmadas. En cambio, si $k=o(t^{9/13})$ y $k\to\infty$, [N, N1] da la transferencia al paisaje con el centrado libre.

**En la ventana crítica.**

Cuando $k\sim\beta t^{9/13}$, $\beta>0$, (1) implica que para cada $0<c<c_*$, $\mathbb{P}(E_k/\sigma\ge c\beta^{13/6})\to1$. Todo límite subsecuencial de $(h_G-g)/\sigma$ está dominado estocásticamente por $\mathrm{TW}_{\mathrm{GUE}}-c_*\beta^{13/6}$. Se aplica la desigualdad de colas para cada $c<c_*$ y se envía $c\uparrow c_*$. La tensión de las alturas críticas proviene de [N, N3]. Además, (1) y la estimación media $\mathbb{E} E_k\le (C_0+o(1))k/\ell$ de [N, N2] sitúan $E_k$ en el orden $k/\ell$ en probabilidad para $2/3<a<1$. La ley del defecto normalizado y la ley exacta de la altura crítica quedan abiertas.

<a id="sec-1"></a>

## 1. Conteo de los saltos de longitud dos en una caja determinista

En esta sección $k$ es la altura de la caja, $t=k\ell$, $D=\sqrt\ell$, $p=(1+D)^{-2}$, $\mu=k/\ell$ y $\Lambda=\log(2+kt)$. Suponemos que $k$ y $\ell$ crecen como potencias positivas de $t$, admitiendo factores $t^{o(1)}$. Para la cadena canónica de [2], un hit de desplazamiento $B=2$ pasa de la fila $h$ a la fila $h+2$ y omite $h+1$. Si $0<u<v<1$, sea $H_2[u,v]$ el número de estos hits en el intervalo de tiempo físico $[ut,vt]$.

**Proposición.**

Si $\mu/\Lambda^8\to\infty$, entonces

$$
\frac{H_2[u,v]}{\mu}\longrightarrow v-u\quad\text{en }L^1 .
$$

El mismo resultado vale al restringir la fila omitida a $[uk,vk]$, para hits en una ventana temporal interior que contenga estrictamente a $[ut,vt]$. El enunciado se aplica en particular a $k=\lceil\ell\log^C t\rceil$ con $C>8$. El conteo sólo utiliza saltos de tamaño exactamente dos.

**Los flujos de [2].**

Escribimos $A_i,C_i$ para las alturas del pasado y del futuro en un corte de tiempo $s$, $y_i=A_i-A_{i-1}$, $T_j$ para la actualización del pasado al insertar una marca en $j$, y $J$ para la etiqueta canónica. Un pivote ordinario en $h$ es el suceso $y_h>0$, $J(T_h y)=h$. Su medida es la ley de los dos patrones independientes del pasado y del futuro restringida a este suceso, sumada sobre $h$; la denotamos por $\nu_s$. Su masa integrada es el número medio de hits con $B=0$ y antecesor ordinario. En el flujo con $B=2$, el test del estado posterior se evalúa en $(T_{h+2}y,h+2)$ y la medida es $W\,d\nu_s$, donde

$$
U_j=A_{h+j}-A_h,\qquad V_j=C_h-C_{h+j},\qquad
 W={\bf1}_{\{U_2=V_2=0\}} .
$$

Estas son las identidades por inserción de [2, pp. 2–3]. Los hits que involucran la etiqueta inicial $0$ o la frontera terminal no intervienen, salvo un error despreciable, en una ventana interior de tiempos. Más precisamente, se pueden descartar los cortes fuera de $h\asymp k$, $k-h\asymp k$ y $s\in\mathcal{W}_h$, con $|\mathcal{W}_h|\le C\ell k^{2/3}\Lambda$, con error menor que cualquier potencia inversa fija en las integrales siguientes. En efecto, el corte seleccionado es óptimo a una unidad. Se aplican los dos pasos de localización de [2, pp. 3–4]: primero la pérdida de forma y las cotas a escala $\sqrt t$ excluyen las filas exteriores para $ut\le s\le vt$; después las cotas a escala KPZ localizan en $\mathcal{W}_h$. Los exponentes de error se eligen antes de sumar sobre $h,s$. Las sumas e integrales siguientes se restringen a estos cortes.

**Fibras regulares.**

Tomamos $n=\lceil C_0\Lambda^2\rceil$. Condicionados los exteriores $\mathcal{O}_n$ de [2, pp. 7–8] y el pivote, $(U,V)$ son dos composiciones uniformes con extremos $(X,Y)=(U_n,V_n)$, sujetas a los pisos de $U$, los techos de $V$ y $U_j\le V_j+1$. En el suceso exterior $G$ de [2, p. 11] ambos extremos son $nD(1+O(\sqrt{\Lambda/n}+\Lambda/n))$, y las paredes están fuera de un tubo de anchura $C D(\sqrt{n\Lambda}+\Lambda)$ alrededor de sus cuerdas. La probabilidad de que el puente libre seleccionado salga del tubo es $O((kt)^{-b})$ para $b$ arbitrario, eligiendo la constante del tubo. La fórmula de conteo de [2, pp. 5–7] para la barrera uno da

$$
S=\mathbb{E}(W\mid\mathcal{O}_n,\text{pivote})=(1+o(1))p^2
 \qquad\text{uniformemente en }G.
$$

En efecto, la razón de cuentas para $j=2$ es la razón de cuentas sin barrera por un factor $1+O(1/n)$, y aquella es $(1+O(1/n))[n^2/((n+X)(n+Y))]^2$. La estimación (6) de [2] da $\int \nu_s(G^c)\,ds\le C\ell k^{2/3}\Lambda^{C_1}+o(1)=o(t)$, incluyendo las pendientes excepcionales. Estas cotas geométricas usan $n\ll k^{1/6}$, sin comparar $\mu$ con la escala de fluctuación KPZ.

**Los saltos en fibras irregulares.**

Su masa integrada es $o(\mu)$. Para verlo, pongamos $g=C_h-\lambda_2^{-,k-h+1}$, la brecha del futuro en $h$. Si $g\ge D$ y las pendientes son regulares, el argumento que precede a (7) de [2], para dos pares iniciales nulos, da $\mathbb{E}(W\mid\mathcal{O}_n,\text{pivote}) \le C n^{5}p^2$. En efecto, se eliminan los pisos, se impone $V_{n-1}\le g$ y el nuevo puente seleccionado tiene extremos artificiales $\min(X,g+1),\min(Y,g)$. El coste por las fibras malas es entonces $O(\ell k^{2/3}\Lambda^{C_2}p^2)=o(\mu)$. Las pendientes atípicas tienen probabilidad menor que cualquier potencia prefijada.

Para $g<D$ quitamos el pivote y usamos la independencia del pasado y del futuro al corte determinista $(h,s)$. En el pasado, dados el exterior y $X\asymp nD$, quitar los pisos aumenta la probabilidad de $U_2=0$. Esto se deduce de FKG para la ley uniforme de un camino monótono (las configuraciones forman un subretículo). La probabilidad en el puente libre es $(n-1)(n-2)/[(X+n-1)(X+n-2)]\le Cp$. En el futuro todos los techos están a altura al menos $g$ por entrelazado. Imponer $V_{n-1}\le g$ aumenta la probabilidad de $V_2=0$ (FKG con los techos presentes). En la ley así obtenida, los valores interiores son los de un puente uniforme al extremo $\min(Y,g)$. Por tanto esta probabilidad es a lo sumo $Cn^2[p+(1+g)^{-2}]$ para $Y\asymp nD$. Según [M, Prop. 5.8], $\mathbb{P}(1+g\le z)\le Cz^3/(kD^3)$ en estos cortes interiores. Sumando por partes hasta $D+1$ se obtiene

$$
\mathbb{E}\big[(p+(1+g)^{-2}){\bf1}_{\{g<D\}}\big]\le C/(kD^2).
$$

La cota conjunta para $W=1,g<D$ en un corte determinista es así $Cn^2p/(kD^2)+O((kt)^{-b})$. Como $\sum_h|\mathcal{W}_h|\le C\ell k^{5/3}\Lambda$, su integral es $O(k^{2/3}\Lambda^{C_3}/\ell)=o(\mu)$. Aquí es esencial conservar las dos igualdades iniciales del pasado al descartar la selección.

**Compensador y proyección sobre el pasado.**

Para el conteo real, sin etiquetas auxiliares, la martingala compensada de [2, p. 2] tiene segundo momento igual a $\mathbb{E} H_2=O(tp^2)=O(\mu)$. Separamos en el *compensador* los flujos de $G$ y $G^c$, por desintegración de su medida de aristas. El término de $G^c$ es positivo y ya tiene norma $L^1=o(\mu)$. En $G$ trasladamos el test de $(T_{h+2}y,h+2)$ a $(T_hy,h)$ usando las dos aristas reales con estado intermedio $(y,h)$ como en [2, p. 3]. Si $w_2^G$ es el flujo seleccionado de desplazamiento dos y $w_*$ el flujo de pivote, $0\le w_2^G\le w_2\le w_*$. El coste integrado en energía inversa es a lo sumo $C\int\sum(w_2^G+(w_2^G)^2/w_*)\,ds=O(\mu)$. Por la desigualdad temporal de [2, p. 2], este traslado cuesta $O(\sqrt\mu)$ en $L^2$.

El test trasladado $f(T_hy,h)$ depende del pasado y la etiqueta $h$. Fijado el exterior, depende del interior sólo por $U$. Por ello la fuente con peso $W-S$ puede reemplazarse exactamente por la de peso

$$
b= {\bf1}_{\{U_2=0\}}
       \mathbb{P}(V_2=0\mid U,\mathcal{O}_n,\text{pivote})-S .
$$

Este peso está centrado en la fibra. La probabilidad condicional es a lo sumo $Cp$ en $G$, uniformemente en $U$: para la composición del futuro con sus techos, imponer $V_j\ge U_j-1$ es un condicionamiento creciente que disminuye la probabilidad de $V_2=0$ por FKG. En la ley sin esa última condición, los techos de una fibra buena tienen probabilidad de violación $O((kt)^{-b_0})$ bajo el puente libre y la probabilidad libre de los dos ceros es $O(p)$. Se sigue directamente de $\mathbb{E} W=S\le Cp^2$ y de $0\le b+S\le Cp$ que $\mathbb{E}(b^2\mid\mathcal{O}_n,\text{pivote})\le Cp^3$. Por (5) de [2], la energía inversa integrada de esta fuente es a lo sumo

$$
C n(3+n+X+Y)^2 p^3 t\le C n^3\ell p^3t=O(n^3\mu),
$$

donde en el primer miembro se toma el máximo de $X+Y$ sobre las fibras buenas. La norma $L^2$ del funcional temporal centrado es por ello $O(n^{3/2}\sqrt\mu)=o(\mu)$. Ningún paso usa una martingala del conteo etiquetado por $G$.

**Identificación de la media restante.**

Como $S=(1+o(1))p^2$ en $G$ y el compensador de los pivotes malos tiene masa media $o(t)$, la parte restante es $p^2$ por el compensador de todos los pivotes ordinarios en $[ut,vt]$, con error $o_{L^1}(\mu)$. Dicho compensador difiere del conteo real de hits ordinarios con $B=0$ en $O_{L^2}(\sqrt t)$. El conteo total de hits en esa ventana, dividido por $t$, converge en $L^1$ a $v-u$: se acota como en la sección de conteo local de la nota anterior, entre $L-L_{[0,ut]}-L_{[vt,t]}$ y $L_{[ut,vt]}$, y se usan las cotas de forma de [M]. Los hits con desplazamiento positivo son a lo sumo $k=o(t)$. Así $H_2[u,v]=(1+o_{L^1}(1))(v-u)tp^2$ y $tp^2/\mu\to1$. Para trasladar la afirmación a las etiquetas de fila, se usan dos ventanas de tiempo ligeramente contraída y dilatada y la localización uniforme de los hits indicada al comienzo. En una ventana temporal interior fija la integrabilidad uniforme proviene de la primera afirmación de la proposición.

<a id="sec-2"></a>

## 2. Estimación sin pérdida logarítmica para el conteo

Es posible sustituir $O(n^{3/2}\sqrt\mu)$ por $O(\sqrt\mu)+o(\mu)$ si se conserva el control de primer momento de las fibras malas que acabamos de probar. En particular, para $k/\ell\to M\in(0,\infty)$,

$$
\limsup\mathbb{E}\left|H_2[u,v]-(v-u)\mu\right|\le C\sqrt M .
$$

La constante es independiente de $M$ (con $u,v$ fijos). Para $\mu\to\infty$ se obtiene la convergencia relativa sin una hipótesis logarítmica. Damos los detalles para controlar el efecto de los extremos de una fibra corta.

Dentro de una fibra buena de tamaño $n$ introducimos la fibra inicial de tamaño fijo $j=50$, con $X_0=U_j$, $Y_0=V_j$ y media $S_0=\mathbb{E}(W\mid \mathcal{O}_j,\text{pivote})$. Los exteriores son anidados, por lo que $G$ es medible en $\mathcal{O}_j$. Si $X_0+Y_0\le cD\sqrt{n\Lambda}$, los pisos de la fibra corta están por debajo de cero y sus techos por encima de $Y_0$: esto resulta directamente de la definición del tubo de la fibra grande para los índices $1,\ldots,j-1$. Sólo queda la barrera $U_i\le V_i+1$. Su probabilidad de aceptación es al menos $1/j$ por el determinante de [2, p. 6] o por rotación simultánea de las dos composiciones: con $X_0-Y_0\le1$, una rotación a partir de un máximo de la diferencia respeta la barrera uno. Pongamos $a_0=(1+X_0)^{-1}$, $b_0=(1+Y_0)^{-1}$; las constantes que siguen pueden depender del entero fijo $j$. Las razones de cuentas sin barrera para dos incrementos nulos y la asociación usada anteriormente dan

$$
\begin{gathered}
 S_0\le C a_0^2 b_0^2,\qquad
 \mathbb{E}(W\mid U,\mathcal{O}_j,\text{pivote})\le C b_0^2,\\
 \mathop{\mathrm{Var}}\big(\mathbb{E}(W\mid U,\mathcal{O}_j,\text{pivote})
       \mid \mathcal{O}_j,\text{pivote}\big)\le C a_0^2 b_0^4.
 \end{gathered}
$$

He aquí una justificación del promedio sobre $(X_0,Y_0)$. En las dos composiciones libres e independientes de tamaño $n$, $X_0$ tiene la distribución $\operatorname{Bin}(X,Q)$ con $Q\sim\operatorname{Beta}(j,n-j)$; la misma fórmula vale, con variable independiente, para $Y_0$. Para $1\le r<j$,

$$
\mathbb{E}_0[(D/(1+X_0))^r]\le C_r,\qquad
 \mathbb{E}_0[(1+X_0/D)^r]\le C_r ,
$$

y lo mismo vale para $Y_0$. Para la primera cota se condiciona en $Q$, usando Chernoff para acotar el momento condicional por $C_r D^r(1+XQ)^{-r}$, y la fórmula de momentos negativos de la beta. La segunda cota sigue de los momentos factoriales binomiales. Además $\mathbb{P}_0(X_0+Y_0>cD\sqrt{n\Lambda}) \le C\exp[-c'\sqrt{n\Lambda}]$: la cola de $nQ$ a altura $w\le cn$ se acota por $C_j(1+w)^j e^{-c'w}$ integrando la densidad beta, y se aplica Chernoff condicional. El coste bruto por selección y paredes buenas es a lo sumo $2n$. Los errores de esa cola son por ello menores que cualquier potencia inversa de $kt$, pues $n\asymp\Lambda^2$.

En el rango restante, el sesgo por selección al observar las primeras $j$ partes de los dos puentes es a lo sumo

$$
\frac{H_{n-j}(1+Y_0-X_0,\,1+Y-X;\,X-X_0,Y-Y_0)}
      {H_n(1,\,1+Y-X;X,Y)}
 \le C(1+Y_0/D).
$$

Ponemos el numerador igual a cero si se ha violado la barrera. Los extremos residuales son comparables a $nD$. La cota es el cociente de la cota superior y la inferior de [2, p. 6] para el factor del determinante. Las paredes de una fibra grande buena añaden a lo sumo un factor dos en los promedios no negativos. Los momentos de ambas variables y Hölder dan, uniformemente en tales fibras,

$$
\mathbb{E}[(3+j+X_0+Y_0)^2a_0^2b_0^4]\le CD^{-4},\qquad
 \mathbb{E}[S_0^2]\le CD^{-8}.
$$

En la primera cota, sobre la cola excepcional se usa directamente la varianza acotada por uno y $X_0+Y_0\le CnD$. Se obtiene por tanto la misma cota para el producto con la varianza condicional, que es el que se necesita.

En (5) de [2] tratamos primero la fuente centrada en la fibra corta, tras promediar en el futuro como antes. Su energía integrada es a lo sumo $CtD^{-4}\le C\mu$. Para la fuente $S_0-S$ ya centrada en la fibra grande usamos la misma desigualdad al tamaño $n$. Su energía integrada es a lo sumo $Ctn^3D^2 D^{-8}\le C\mu n^3/D^2=o(\mu)$. No se trasladan tests entre dos espacios de estados: ambas veces (5) acota la proyección sobre el mismo proceso marcado. Sumadas las normas de estos dos términos, las del transporte y la martingala, y los errores de primer momento, se obtiene la variante anunciada.

<a id="sec-3"></a>

## 3. De un salto de dos filas a una omisión forzosa

Consideramos un rectángulo determinista de $m$ filas, duración $v=m\ell$ y $D=\sqrt\ell$. Ponemos $\mu=m/\ell$ y $H=\lceil\log^2(2+mv)\rceil$. Para un intervalo fijo $J\Subset(0,1)$, $C_J$ cuenta los saltos de la cadena canónica de $h$ a $h+2$ con $(h+1)/m\in J$ y tiempo físico en una ventana determinista $[a v,b v]$ con $0<a<\inf J\le\sup J<b<1$. Para las cubiertas pequeñas del final usamos esta misma ventana, ensanchándola de entrada si hace falta. Usamos la ley de los grandes números en $L^1$ para $C_J/\mu$, cuyo límite es $|J|$, y la estimación de los saltos en fibras malas por la derecha. También se pueden imponer fibras buenas por la izquierda. El fallo del tubo o de las pendientes izquierdas es medible en el exterior de la fibra derecha. En las fibras derechas buenas el peso condicional del salto de dos filas es a lo sumo $Cp^2$, con $p=(1+D)^{-2}$. Por tanto el coste restante es a lo sumo $Cp^2\int \nu_s(\text{fallo izquierdo})\,ds=o(\mu)$. Se usa la estimación de pendientes y de paredes de [2, (6)] en los niveles a la izquierda de $h$. Su prueba emplea las mismas ventanas deterministas y la repulsión en niveles vecinos para los dos patrones, intercambiando sus lados. Estamos en el régimen en que $\mu\to\infty$ y $D$ domina las potencias de logaritmos que intervienen en la comparación de fibras.

**Dos separaciones en el perfil pasado.**

En un salto a tiempo físico $s$ evaluamos $A_i=A_i(s-)$ e $y_i=A_i-A_{i-1}$. Descartar los saltos en los que $y_h\le 2H$ o $y_{h+3}\le 2H$ cuesta $o(\mu)$ en esperanza. Detallamos la estimación espacial. En la fórmula de Mecke que inserta la marca del salto en $h+2$, el pivote requiere $y_h>0$ y las dos primeras parejas de incrementos a su derecha son nulas. Fijados el centro, los extremos de los dos puentes espaciales de longitud $n$ y las paredes de las segundas líneas, la selección del máximo impone una condición a cada lado del centro. Las dos leyes condicionadas se factorizan, pues las desigualdades de la izquierda y la derecha comparten sólo los datos fijados. La longitud $n$ es la potencia de logaritmo de la fibra de base. En una fibra buena los totales son comparables con $nD$, y el puente seleccionado libre de paredes satisface las restricciones de pared salvo una probabilidad menor que cualquier potencia inversa necesaria de $mv$, por [2, §6]. Esto sigue valiendo al fijar los dos pares de ceros: su probabilidad en la ley libre de composiciones es de orden $D^{-4}$, y la selección del orden tiene costo a lo sumo polilogarítmico.

A la izquierda escribimos $U_j=A_h-A_{h-j}$ y $V_j=C_{h-j}-C_h$, donde $C_i$ es el perfil futuro. La condición de orden del pivote es $V_j\le U_j$ y el primer incremento de $U$ es $y_h$. Para dos composiciones uniformes con los totales fijados y extremos compatibles, la probabilidad de orden es al menos $1/n$: una rotación cíclica de sus incrementos desde un mínimo de las diferencias parciales da el orden requerido. Esta misma cota vale con la tolerancia de una unidad en el orden derecho. Si se añade $U_1>0$ en la izquierda, se pierde a lo sumo $O(1/D)=o(1/n)$ de probabilidad absoluta antes de condicionar. Una parte $Z$ de una composición uniforme de total $S\asymp nD$ satisface

$$
{\mathbb{P}}(Z\le 2H)\le (2H+1)\frac{n-1}{S+n-1}=O(H/D),
$$

por el cociente de coeficientes binomiales. A la derecha, después de fijar los primeros dos pares nulos, el incremento $y_{h+3}$ es la primera parte de la composición residual de longitud $n-2$ con el mismo total. El orden residual cuesta a lo sumo $n$ y la misma estimación se aplica. Las probabilidades relativas de fallo en la fibra seleccionada son, por tanto, $O(nH/D)+o(1)$ en ambos lados. Al integrar la medida de saltos buenos, cuya masa es $O(\mu)$, y sumar la contribución $o(\mu)$ de los otros saltos, obtenemos la afirmación.

**Control del tiempo hasta la marca anterior.**

En la fórmula de Mecke del salto de fila $h+2$ a tiempo $s$, retiramos temporalmente esa marca y la dejamos fija para la reconstrucción. El perfil pasado se toma hasta $s-$ y el futuro después de $s$. Nos restringimos a $s>H$. En una fila interior los cortes característicos están a distancia mucho mayor que $H$ del borde temporal; también se puede descartar $s\le H$ usando la localización de la cadena y la integrabilidad uniforme de $C_J/\mu$. Con excepción de $o(\mu)$ en esperanza, cada una de las cuatro filas $h,\ldots,h+3$ tiene a lo sumo $2H$ marcas en $(s-H,s)$. En efecto, una malla temporal de paso uno encierra cualquier intervalo de longitud $H$ en un intervalo de longitud $H+2$. La cota de Poisson y una unión en filas y tiempos dan probabilidad $O(m(v+1)e^{-cH})$ de fallo; se puede usar la integrabilidad uniforme del conteo original.

Retenemos los dos huecos mayores que $2H$. Para toda fila $j$ que satisface $y_j(s-)>Q_j((s-H,s))$ se tiene

$$
A_j(s-H)>A_{j-1}(s-).
$$

En efecto, un camino que entra en $j$ después de $s-H$ pesa a lo sumo $A_{j-1}(s-)+Q_j((s-H,s))$, mientras que un camino que ya estaba en $j$ pesa a lo sumo $A_j(s-H)+Q_j((s-H,s))$. La primera cantidad es menor que $A_j(s-)$ y la segunda debe ser al menos $A_j(s-)$.

Fijamos el exterior de las tres filas $h,h+1,h+2$ en $(s-H,s)$, así como la palabra ordenada de sus relojes, incluido el número total $b\le6H$ de marcas. Si alguna realización tiene los huecos retenidos, en cualquiera de ellas $A_h(s-H)>A_{h-1}(s-)$, y el crecimiento de las tres alturas $A_h,A_{h+1},A_{h+2}$ en el intervalo depende sólo de la palabra. En particular, sus valores *al final* son idénticos. Por el hueco en $h+3$, $A_{h+3}(s-H)>A_{h+2}(s-)$; la monotonía temporal mantiene entonces a $A_{h+2}$ por debajo de $A_{h+3}(s-H)$ durante todo arreglo. Los perfiles de $h+3$ en adelante tampoco cambian al final. La etiqueta y el desplazamiento del hit insertado se deciden por este perfil final y el futuro fijo. Así, ser un hit de desplazamiento dos con los huecos y conteos retenidos es constante en esta fibra temporal. Ya no condicionamos en las segundas líneas de las fibras espaciales.

Los $b$ tiempos tienen la ley de los estadísticos de orden de uniformes independientes en $(s-H,s)$. Para $0<d\le1$ la probabilidad condicional de alguna marca en $(s-d,s)$ es a lo sumo $bd/H\le6d$. Sea $G_d(J)$ el número de saltos retenidos con ese intervalo vacío en las tres filas. Por Mecke y las estimaciones anteriores,

$$
\limsup\frac{{\mathbb{E}}[C_J-G_d(J)]}{\mu}\le6d\,|J|. \tag{1}
$$

**Inserción e inversa única.**

En un salto contado por $G_d(J)$ se inserta una marca $z=(h,u)$ con $s-d<u<s$. La cadena canónica había alcanzado $h$ antes de $u$. Su prefijo antes del hit es óptimo para $A_h(s-)$ y debe usar al menos $y_h(s-)>2H$ marcas en $h$. Agregarle $z$ aumenta el máximo de $L$ a $L+1$. Toda cadena que alcanza el nuevo máximo contiene $z$ y al quitarlo se obtiene una cadena máxima original. En el entorno original ninguna máxima puede visitar $h+1$ después de $s$, ya que al corte inmediatamente posterior al hit la menor etiqueta de un maximizador es $h+2$. Antes de $u$ visitar $h+1$ es incompatible con $z$, y entre $u$ y $s$ esa fila está vacía. Por consiguiente, $h+1$ es forzosamente omitida en el entorno modificado.

La cadena canónica anterior con $z$ añadido sigue siendo canónica. En efecto, al quitar $z$ de cualquier máxima nueva sus etiquetas de última marca sólo pueden disminuir. En la antigua canónica añadir $z$ conserva estas etiquetas en cada corte posterior a $u$, pues ya estaba en $h$. El desempate inferior selecciona así el mismo camino de etiquetas y los hits en cada tramo se reconstruyen por la regla inversa de [2, §1]. En particular conserva el hit $h\to h+2$ a tiempo $s$. En la imagen, dados $h$ y el entorno se reconoce $s$ mediante ese salto canónico, que ocurre a lo sumo una vez para cada $h$. Dentro de $(s-d,s)$ hay una sola marca de $h$. Al eliminarla se verifican de nuevo todas las condiciones anteriores. No aparece ningún factor de multiplicidad.

**El evento de vacío.**

Sea $Y_J$ el número de filas forzosamente omitidas con índice en $mJ$, y sea $D_0(J)$ el número de las inversas válidas que devuelven $Y_J=0$. Mecke da la identidad exacta

$$
d\,{\mathbb{E}}\big[G_d(J){\bf1}_{\{Y_J=0\}}\big]={\mathbb{E}}D_0(J).
$$

Además $D_0(J)\le C_J$. Si dos inversas corresponden a filas omitidas $r<r'$, toda máxima final $\pi$ incluye la marca recuperada en $r-1$ y omite $r'$. Al borrar esa marca hay una cadena $\gamma$ de longitud $L-1$ que sí visita $r'$, donde $L$ es ahora el máximo final. Si compartieran una marca de fila en $[r,r'-1]$, el prefijo de $\gamma$ hasta esa marca tendría déficit al menos uno respecto del de $\pi$ (un empate permitiría evitar la marca borrada) y el sufijo tendría también déficit al menos uno (un empate permitiría visitar $r'$). La contradicción demuestra disjunción en la franja intermedia.

Fijemos $\eta>0$ menor que la distancia de $J$ al borde. Si el diámetro de los índices de las inversas supera $\eta m$, la disjunción se verifica en alguna de una familia finita de franjas deterministas de altura $\lfloor\eta m/3\rfloor$. Por el teorema de los dos caminos de la nota anterior, la probabilidad de esta unión tiende a cero. Su aporte a $\mathbb{E} D_0(J)/\mu$ desaparece por integrabilidad uniforme. Si el diámetro es menor, $D_0(J)$ está acotado por el máximo de los conteos $C_{J'}$ de una cubierta finita por intervalos interiores de longitud $2\eta+o(1)$. La convergencia local en $L^1$ acota su esperanza dividida por $\mu$ por $2\eta+o(1)$. Esto incluye los casos de cero o una inversa. Haciendo $\eta\downarrow0$, queda $\mathbb{E} D_0(J)=o(\mu)$ para cada $d$ fijo. Finalmente

$$
|J|\limsup {\mathbb{P}}(Y_J=0)
 \le \limsup\frac{{\mathbb{E}}\big[G_d(J){\bf1}_{\{Y_J=0\}}\big]
                        +{\mathbb{E}}[C_J-G_d(J)]}{\mu}
 \le 6d\,|J|,
$$

donde se usó $C_J/\mu\to |J|$ en $L^1$. Enviando $d\downarrow0$ se prueba la desaparición del vacío en el rectángulo local.

<a id="sec-4"></a>

## 4. La pérdida física para extremos elegidos en una celda

Consideremos las filas $1,\ldots,m$, con relojes bilaterales, duración de referencia $V=m\ell$, $\ell\to\infty$, y escala horizontal $w_m=\ell m^{2/3}$. Para tiempos físicos $x\le y$ sea $P(x,y)$ el valor libre en esas filas durante $(x,y]$. Sea $K(x,y)$ el mayor peso de una cadena entre esos extremos que recoge una marca en cada fila $2,\ldots,m-1$. Si no hay tal cadena, ponemos $K(x,y)=-\infty$. Cada tramo interior de un camino físico que atraviesa la franja cumple esa condición. Esta definición permite cualquier convención de admisibilidad en sus dos filas extremas.

**Proposición.**

Supongamos que $m\to\infty$ y que, en las coordenadas del paisaje de esta caja, se satisface la siguiente hipótesis. Para cada par de puntos racionales deterministas $p,q$ en el interior temporal de la caja, y cada intervalo racional de tiempos del paisaje estrictamente entre los de $p$ y $q$, con probabilidad tendiente a uno alguna fila de ese intervalo es omitida por *todas* las cadenas máximas discretas de $p$ a $q$. Entonces, para cada $R<\infty$ y $B<\infty$ fijos,

$$
\mathbb{P}\!\left(
     \inf_{\substack{|x|\le Rw_m,\ |y-V|\le Rw_m\\x\le y}}
     [P(x,y)-K(x,y)]\le B\right)\longrightarrow 0.
 \tag{U}
$$

Por estacionariedad, se permite cualquier traslación temporal determinista de las dos ventanas a la vez. Los extremos racionales de la hipótesis corresponden a rectángulos con $cm+O(1)$ filas y duración $cV+O(w_m)$ para un $c>0$ fijo. Todos los testigos racionales usados en la prueba pueden elegirse en las filas interiores de la franja.

**Demostración.**

Usamos la convergencia conjunta del campo escalar y del campo de dos cadenas disjuntas de la nota *Dos caminos disjuntos en Poisson LPP cerca del eje*, incluida la cota superior con extremos móviles y repetidos. La escala vertical local es asintótica a $s_m=\sqrt\ell\,m^{1/3}$ y la escala horizontal canónica es asintótica a $2w_m$. El tiempo del paisaje es la fila dividida por $m$. Así, en las coordenadas de la nota los extremos de (U) recorren un compacto, con tiempos del paisaje que tienden respectivamente a $0$ y $1$.

De cada subsucesión extraemos otra y acoplamos los campos para que la convergencia en compactos valga casi seguramente. Podemos realizar también en el acoplamiento las configuraciones discretas con sus leyes condicionales dadas las métricas. Refinando una vez más por diagonalización, los eventos de omisión de la hipótesis ocurren eventualmente casi seguramente para *cada* rectángulo racional y cada subintervalo racional interior. Esto usa la numerabilidad y no exige una tasa. Consideremos una realización con estas propiedades. Si el evento de (U) ocurriera infinitas veces, habría cadenas $\eta_n$ de déficit libre a lo sumo $B$ entre sus propios extremos, que recogen marcas en todas sus filas interiores. Como $B/s_m\to0$, la compacidad de caminos casi óptimos y la convergencia escalar dan una subsucesión de grafos que converge a una geodésica $\eta$ del paisaje entre los extremos límite. La compacidad para extremos móviles se obtiene prolongando los caminos por conectores escalares hasta tiempos exteriores fijos y aplicando la cota parabólica, como en la misma nota. Aquí no se presupone unicidad de la geodésica para esos extremos aleatorios.

Aplicamos el Lema 3.3.1 de Dauvergne, *The 27 geodesic networks in the directed landscape*, a una restricción de $\eta$, por ejemplo a $[1/5,4/5]$. Da una geodésica $\gamma$ entre extremos racionales que coincide con $\eta$ en todo $[1/3,2/3]$ y cuyos extremos tienen tiempos estrictamente entre $0$ y $1$. Sea $\gamma_n$ una cadena máxima discreta entre los extremos de esa geodésica racional. La unicidad para todos los pares racionales y la estabilidad de caminos implican $\gamma_n\to\gamma$. Tanto la elección de $\gamma$ como la extracción de subsucesiones pueden depender de la realización.

Fijemos un intervalo racional $[u,v]\subset(1/3,2/3)$ de longitud positiva. Para todo $n$ suficientemente grande, $\eta_n$ y $\gamma_n$ comparten alguna marca en las filas de ese intervalo. En efecto, si en una subsucesión sus dos tramos fueran disjuntos en marcas, cada tramo tendría déficit a lo sumo $B$ respecto del máximo libre entre sus extremos de corte. Esta propiedad se sigue sustituyendo el tramo por un maximizador y se aplica con déficit cero para $\gamma_n$. Se corta entre filas para conservar la aditividad. Los dos pares de entradas y salidas colapsan respectivamente a $z=\gamma(u)$ e $z'=\gamma(v)$. La cota superior del campo doble, el centrado afín y $B/s_m\to0$ implicarían

$$
2\mathcal{L}(z,u;z',v)\le
   \mathcal{L}_2((z,z),u;(z',z'),v).
$$

Aquí se ordenan las entradas y salidas del par por la planaridad, conservando la unión de sus marcas. La desigualdad opuesta vale siempre. La igualdad y la existencia de un optimizador disjunto del paisaje extendido (Dauvergne–Zhang, *Disjoint optimizers and the directed landscape*, Teorema 1.7) darían dos geodésicas escalares distintas entre estos dos puntos. Ambos están en el interior de $\gamma$, cuyo segmento es la única geodésica entre ellos por el Lema 3.3.3 de Dauvergne. Esto prueba el contacto discreto afirmado.

Tomemos ahora $J=\lfloor B\rfloor+1$ intervalos racionales objetivo, separados y flanqueados por $J+1$ intervalos racionales auxiliares de longitud positiva, todos dentro de $(1/3,2/3)$. Para $n$ grande podemos escoger una marca común en cada intervalo auxiliar y una fila omitida por todas las cadenas máximas del rectángulo racional en cada intervalo objetivo. En cada tramo entre dos marcas comunes sucesivas, la cadena $\eta_n$ visita la correspondiente fila omitida. El tramo de $\gamma_n$ tiene el mayor peso posible entre esas mismas marcas. Si el tramo de $\eta_n$ empatara, al injertarlo en $\gamma_n$ obtendríamos una cadena máxima del rectángulo racional que recoge una marca de la fila omitida. Por integralidad, cada uno de los $J$ tramos de $\eta_n$ pierde al menos una marca. Reemplazar simultáneamente esos tramos por los de $\gamma_n$ aumenta el peso entre los propios extremos de $\eta_n$ en al menos $J$. Las marcas comunes de corte se cuentan una sola vez. Esta contradicción demuestra (U). La misma prueba sólo exige que $\eta_n$ visite las filas del tercio central, pues los intervalos objetivo están contenidos en $(1/3,2/3)$. $\square$

<a id="sec-5"></a>

## 5. Los cortes del camino óptimo de deposición

Fijemos un número $N\to\infty$ de franjas horizontales y dividamos las $k$ filas en $N$ conjuntos consecutivos disjuntos de tamaños $m_i$ que difieren en a lo sumo uno. Sean $m=k/N\to\infty$, $r_i=\sum_{j\leq i}m_j$, $\ell=t/k\to\infty$ y

$$
s_m=\sqrt\ell\,m^{1/3},\qquad w_m=\ell m^{2/3}=s_m^2,\qquad
 \beta=1+\ell^{-1/2}.
$$

Bastan estas escalas, equivalentes a las canónicas por constantes. En el corte $r_i$ dividimos el eje de tiempos físicos en celdas $C_{i,z}=r_i\ell+w_m[z,z+1)$, $z\in\mathbb{Z}$. Todos los rectángulos pueden extenderse a relojes en toda la recta. Para la franja $i$ y $x\le y$ sea $L_i(x,y)$ el máximo libre sobre sus $m_i$ filas, en $(x,y]$. Usamos el centro aditivo $c_i(x,y)=\beta(y-x)+m_i\sqrt\ell$. Para el enlace de celdas $v,z$ sea

$$
U_i(v,z)=\sup_{x\in C_{i-1,v},\ y\in C_{i,z},\ x\le y}
 \frac{L_i(x,y)-c_i(x,y)}{s_m},
$$

con valor $-\infty$ para un enlace vacío.

**Cota exponencial para un enlace.**

Para todo $H>0$ fijo hay una constante $C_H$ tal que, uniformemente en los enlaces y para $m,\ell$ suficientemente grandes,

<a id="eq-s1"></a>

$$
\mathbb{E}\exp U_i(v,z)\le C_H\exp\{-H|z-v|\}. \tag{S1}
$$

Para probarla trasladamos el origen al extremo izquierdo de la celda de entrada y llamamos $V$ al extremo derecho de la de salida. Si el enlace es factible, $V\ge0$. Sean $V_0=m_i\ell$, $d=z-v$ y $V-V_0=(d+1)w_m$. Ponemos $u=1/s_m$, $\zeta=\log\beta$,

$$
(a+b)/2=\zeta-K\operatorname{sgn}(V-V_0)u,\qquad a-b=3u ,
$$

donde $K$ es una constante suficientemente grande en función de $H$. Ambos parámetros son positivos, pues $u/\zeta=O(m^{-1/3})$. Usamos la entrada de Poisson bilateral $\nu^{a,b}$ de tasas $e^a$ a la izquierda y $e^b$ a la derecha de cero y su salida $H^{a,b}$ tras las $m_i$ filas. Por la definición variacional, $L_i(x,y)\le H^{a,b}(y)-\nu^{a,b}(x)$. En el acoplamiento natural $a>b$, los incrementos de $H^{a,b}$ dominan los de $H^{b,b}$. En efecto, la diferencia de las entradas es creciente. Esta propiedad se conserva al aplicar una fila $F$ por $S\mapsto F+\sup_{s\leq\cdot}(S(s)-F(s))$: al comparar dos instantes, se distingue si el máximo anterior se conserva o aparece uno nuevo. La salida homogénea tiene incrementos de Poisson de tasa $e^b$ por Burke.

De aquí, $s_m U_i(v,z)$ está acotado por la suma de $H^{a,b}(V)-\beta V-m_i\sqrt\ell$ y dos variables con ley dominada por $\sup_{0\le h\le w_m}(\beta h-P_{e^b}(h))$. Se usa $x\in[0,w_m]$ y $V-y\in[0,w_m]$. Cada una de las dos últimas variables tiene momento exponencial de parámetro $3u$ acotado por una constante dependiente de $K$. En efecto, $|\beta-e^b|w_m u=O_K(1)$ y la desigualdad maximal para la martingala exponencial del Poisson compensado, con parámetro $6u$, da una cola integrable tras multiplicar por $e^{3u h}$ para el supremo a nivel $h$. Aquí $w_m u^2=1$.

Para el primer sumando la identidad de Busani–Seppäläinen–Sorensen [Lema 4.14, [arXiv:2310.09284](https://arxiv.org/abs/2310.09284)] expresa el logaritmo de su momento de parámetro $3u$ como

$$
\int_b^a\left(V e^w+\frac{m_i}{e^w-1}-\beta V-m_i\sqrt\ell\right)dw .
$$

A $V=V_0$, el integrando es exactamente $V_0(e^w-\beta)^2/(e^w-1)$, cuya integral es $O_K(1)$. El resto es $(V-V_0)\int_b^a(e^w-\beta)dw$. Para $K\ge4$, $e^w-\beta$ tiene signo opuesto a $V-V_0$ y magnitud al menos $cKu$ en el intervalo de integración si $V\ne V_0$. El resto es, entonces, $\le-cK|d+1|$. La desigualdad de Hölder con tres exponentes iguales a tres demuestra (S1) al elegir $K$. En los extremos aleatorios, cualquier convención de inclusión que difiera de $(x,y]$ cambia la cota a lo sumo en dos marcas por enlace; para el empalme usaremos siempre la misma convención.

**Cuántos itinerarios hay que considerar.**

Una cadena del rectángulo global tiene tiempos de cruce $0=x_0\leq\cdots\leq x_N=t$. En la representación reflejada de [M], si el camino plano termina antes de alcanzar cierta franja se prolonga poniendo todos los cruces siguientes en $t$. En la representación contraria se prolonga en cero al inicio cuando parte de una fila interior. Es una prolongación libre de peso cero. Escribamos $x_i\in C_{i,z_i}$, con $z_0=z_N=0$, y $V(\boldsymbol z)=\sum_i|z_i-z_{i-1}|$. Si la cadena tiene peso $W\ge g-Ns_m$, donde $g=t+2\sqrt{tk}$, la aditividad de los centros implica $\sum_i U_i(z_{i-1},z_i)\ge-N$. Por independencia entre franjas, (S1), Markov y una suma sobre todos los itinerarios,

<a id="eq-s2"></a>

$$
\begin{aligned}
 &\mathbb{P}\{\exists\ \boldsymbol z:\ V(\boldsymbol z)>DN,\
                    \textstyle\sum_i U_i(z_{i-1},z_i)\ge -N\}\\
 &\qquad\le e^{-DN}\left(eC_2\sum_{d\in\mathbb{Z}}e^{-|d|}\right)^N .
 \end{aligned} \tag{S2}
$$

Fijamos $D$ para que esto tienda a cero. El número de itinerarios con $V(\boldsymbol z)\le DN$ es a lo sumo $2^N\binom{\lfloor DN\rfloor+N}{N}\le e^{c_DN}$. En cada uno, a lo sumo $N/8$ enlaces cumplen $|z_i-z_{i-1}|>8D$. Además, si $x_i=x_{i-1}$, la definición de las celdas da $|z_i-z_{i-1}|\ge m_i\ell/w_m-1\to\infty$. Por consiguiente los enlaces de desplazamiento acotado corresponden a franjas realmente recorridas, salvo, en su caso, la única que contiene la fila inicial o terminal libre.

**Aplicación de la estimación local.**

Supongamos que para todo desplazamiento de celdas acotado, la probabilidad de que *algún* par de extremos admita una cadena libre óptima que recoge una marca en cada fila interior de la franja tiende a cero. Si la estimación local exige solamente visitar todas las filas del tercio central, vale el mismo argumento. Por traslación horizontal, el máximo $q_m$ de estas probabilidades sobre $|z_i-z_{i-1}|\le8D$ y sobre los dos tamaños de franja tiende a cero. En un itinerario fijo los eventos de excepción de franjas distintas son independientes. La probabilidad de que alguno de los $e^{c_DN}$ itinerarios con variación acotada tenga $N/4$ o más excepciones entre sus enlaces de desplazamiento acotado es a lo sumo $e^{c_DN}2^Nq_m^{\lfloor N/4\rfloor}=o(1)$. Por tanto, fuera de un evento de probabilidad $o(1)$, todo camino admisible de peso $W\ge g-Ns_m$ pierde al menos una unidad de peso libre en al menos $N/2$ franjas. En efecto, al cruzar efectivamente una franja el camino de deposición visita todas sus filas interiores. Sustituyendo sus tramos por óptimos libres entre sus propios cortes, obtenemos una sola cadena libre global. Así $L-W\ge N/2$.

Tomemos $W=h_F$ y supongamos $E_k=L-h_F<N/2$. El límite escalar de Poisson da $L-g=O_{\mathbb{P}}(s_m N^{1/3})$. De aquí, salvo probabilidad $o(1)$, $W\ge g-Ns_m$ sobre ese evento, pues $N^{1/3}=o(N)$ y $s_m\to\infty$. Concluimos que

$$
\mathbb{P}\{E_k\ge N/2\}\longrightarrow1 .
$$

Si $N/\sigma_{t,k}\to\infty$, entonces $E_k/\sigma_{t,k}\to+\infty$ y $\sup_{S\le G\le F}(h_G-g)/\sigma_{t,k}\to-\infty$, ambas convergencias en probabilidad. La segunda conclusión usa $h_G\le h_F$.

<a id="sec-6"></a>

## 6. Una escala fija y la cota para el defecto

Sea $D$ la constante de variación fijada en (S2) y sea $c_D$ la constante en la cota $\exp(c_D N)$ para el número de itinerarios. Denotemos por $q(b,\ell)$ la mayor probabilidad de excepción de la estimación local entre los enlaces de desplazamiento $|d|\le 8D$ en una franja de $b$ filas y pendiente $\ell$. Se usan celdas de anchura $\ell b^{2/3}$. Podemos definir $q$ usando un compacto espacial algo mayor que incluya esas celdas, por ejemplo extremos de entrada y salida en $[-8D-4,8D+4]$ en unidades de $\ell b^{2/3}$, tras trasladar la celda de entrada al origen. Así la misma cota sirve si se emplea una anchura asintóticamente equivalente. La excepción es que exista una cadena libre máxima que visite todas las filas del tercio central, para algún par de extremos de este compacto.

Fijemos $q_* >0$ tal que $e^{c_D}2q_*^{1/4}<1$. Las estimaciones sin pérdida logarítmica del conteo, la inserción y la uniformidad sobre compactos dan

$$
\lim_{M_0\to\infty}\ \limsup_{\ell\to\infty}\
 \sup_{M_0\ell\le b\le 2M_0\ell} q(b,\ell)=0,
 \qquad b\in\mathbb{N}. \tag{S3}
$$

En efecto, de fallar (S3) habría $M_j\to\infty$ y pendientes $\ell_j\to\infty$ arbitrariamente grandes, con enteros $b_j\in[M_j\ell_j,2M_j\ell_j]$ y probabilidad de excepción acotada inferiormente. Podemos elegir $\ell_j\ge M_j^j$, de modo que $b_j=\ell_j^{1+o(1)}$ y $b_j/\ell_j\to\infty$. Es precisamente una sucesión a la que se aplican los resultados locales precedentes, lo que contradice la elección. El paso al supremo en desplazamientos no añade una unión creciente: el compacto es fijo.

Existe, por tanto, una constante fija $M$ tal que, para todo $\ell$ suficientemente grande y $M\ell\le b\le2M\ell$, la probabilidad anterior es menor que $q_*$. Consideremos ahora cualesquiera $\ell=t/k\to\infty$ y $k/\ell\to\infty$. Tomemos $N=\lfloor k/\lceil M\ell\rceil\rfloor$. Entonces $N\to\infty$, todos los tamaños enteros de franja están en $[M\ell,2M\ell]$ para parámetros grandes, y las anchuras calculadas con $k/N$ son asintóticamente equivalentes a las de cada franja. La prueba posterior a (S2) vuelve a dar

$$
e^{c_DN}2^Nq_*^{\lfloor N/4\rfloor}=o(1).
$$

Así, con $c=1/(3M)>0$ y la condición inicial plana,

$$
\mathbb{P}\left(E_k\ge c\,k/\ell\right)\longrightarrow1 .
$$

La única estimación global de forma utilizada aquí es la tensión de $(L-g)/\sigma_{t,k}$, que vale por el límite escalar de Poisson cuando $k\to\infty$ y $\ell\to\infty$.

En particular, si $k/t^{9/13}\to\beta\in(0,\infty)$, $(k/\ell)/\sigma_{t,k}\to\beta^{13/6}$. La cota inferior para el defecto da, para todo $c'<c$, una separación de al menos $c'\beta^{13/6}$ en unidades de fluctuación con probabilidad tendiente a uno. Para cada $x\in\mathbb{R}$ y cada dato entre semilla y plano,

$$
\liminf\mathbb{P}\!\left((h_G-g)/\sigma_{t,k}\le x\right)
 \ge F_{\mathrm{GUE}}(x+c\beta^{13/6}).
$$

Se usa la continuidad de la distribución de Tracy–Widom, tomando primero un desplazamiento estrictamente menor. Con la cota superior de primer momento de N2 se obtiene el orden en probabilidad del defecto crítico. La posible concentración de $E_k/(k/\ell)$ en una constante, su valor y la distribución límite exacta de la altura crítica siguen abiertos.

## Referencias

- **[\[M\]](osbd_revised.md)** *Near-axis fluctuations in one-sided ballistic deposition*, manuscrito del proyecto, revisión del 31 de octubre de 2026. En especial, la representación de caminos, la Proposición 5.8 y la sección 14.

- **[\[2\]](OSBD_conteo_geodesico_3_4.md)** *Las filas omitidas por la geodésica canónica de Poisson LPP*, nota de 12 páginas del 31 de octubre de 2026. Identidad de flujos, desigualdad temporal, fibras seleccionadas, comparación de energías (5) y repulsión (6).

- **[N]** *Nota de trabajo OSBD, versión 2*, 8 de diciembre de 2026. N2 para la cota de la media y N6–N7 para la estrategia de inserción inversa.

- **[D]** *Dos caminos disjuntos en Poisson LPP cerca del eje*, 8 de diciembre de 2026. Límite conjunto en compactos, estabilidad de caminos casi óptimos y exclusión de cadenas disjuntas de déficit acotado en una franja macroscópica.

- **[Da]** D. Dauvergne, *The 27 geodesic networks in the directed landscape*, Lema 3.3. [arXiv:2302.07802](https://arxiv.org/abs/2302.07802).

- **[DZ]** D. Dauvergne y L. Zhang, *Disjoint optimizers and the directed landscape*, Teorema 1.7. [arXiv:2102.00954](https://arxiv.org/abs/2102.00954).

- **[BSS]** O. Busani, T. Seppäläinen y E. Sorensen, *Scaling limit of multi-type invariant measures via the directed landscape*, sección 4.2 y Lema 4.14. [arXiv:2310.09284](https://arxiv.org/abs/2310.09284).
