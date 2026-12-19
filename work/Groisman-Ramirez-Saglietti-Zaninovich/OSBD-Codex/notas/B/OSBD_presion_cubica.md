# OSBD y la expansión cúbica de la presión a densidad fija

**Nota de trabajo · 12 de diciembre de 2026**

**Resultado principal.** Para la semilla en una dirección interior, la presión se separa estrictamente de su tangente y el exceso es a lo sumo cuadrático. Bajo una cota de cumulantes espaciales en un único equilibrio, el exceso es cúbico con coeficiente positivo y resto de orden cinco. La cota de cumulantes (C1) sigue abierta para OSBD.

**Guía de lectura.** Las secciones 2 y 3 prueban las cotas sin hipótesis adicionales. Las secciones 5 a 8 establecen la identidad de corriente y explican el factor $1/24$. Las secciones 11 y 12 reducen el resultado a (C1) y deducen la curvatura estricta. La sección 13 da otra vía para obtener sólo la cota superior cúbica.

## 1. Modelo y notación

Al sonar un reloj de Poisson de tasa uno en la fila $i$, la altura pasa a ser uno más el máximo de la propia y la de su vecina izquierda. Los relojes son independientes. Sea $H(t,n)$ la altura a $n = k - 1$ avances desde la semilla en cero. En ausencia de acceso vale menos infinito y su peso exponencial a parámetro positivo es cero. Trabajamos en direcciones interiores $0 < c < 1$.

$$
\begin{aligned}
F_\beta(t,n)&=\mathbb E e^{\beta H(t,n)},&
L_c(\beta)&=\lim_{t\to\infty,\ n/t\to c}t^{-1}\log F_\beta(t,n),\\
g(c)&=\lim_{t\to\infty,\ n/t\to c}H(t,n)/t,&
\Delta_c(\beta)&=L_c(\beta)-\beta g(c).
\end{aligned}
$$

El límite de altura es en probabilidad. Se usan los resultados de la nota previa *OSBD a densidad fija*, secciones 2, 3, 5 y 11.3. Desde $(0,t)$ se lee un camino hacia atrás, cobrando uno en cada marca de la fila activa y eligiendo quedarse o pasar a la izquierda. El vector $A$ de premios óptimos hasta cada fila inicial $i$ tiene soporte viable de $-D$ a 0, con $D$ de ley Poisson de media $t$. $A(-n)$ tiene la ley de $H(t,n)$. Para el perfil inicial lineal se escribe

$$
W_t(r)=\max_i\{A(i)-ri\},\quad
v(r)=\lim_t t^{-1}\mathbb E W_t(r),\quad
P(\beta,r)=\lim_t t^{-1}\log\mathbb E e^{\beta W_t(r)}.
$$

Ambos límites son supremos por concatenación. Se usan las dualidades

$$
g(c)=\min_r(v(r)-cr),\quad
P(\beta,r)=\sup_{x\ge0}(L_x(\beta)+\beta r x),\quad
L_c(\beta)=\min_r(P(\beta,r)-\beta r c).
$$

La presión puntual existe para toda dirección positiva y en $x = 0$ se toma el valor de cero avances. Para cada $c$ interior hay un minimizador de la forma que admite equilibrio estacionario en espacio y tiempo de los gradientes $\eta _{i} = h_{i-1} - h_{i}$ con primer momento finito y densidad determinista. Se puede elegir un extremo del intervalo de minimizadores.

**Teorema sin hipótesis adicionales.** Uniformemente para $c$ en compactos interiores y $\beta$ positivo suficientemente pequeño,

$$
\boxed{
e^{-C/\beta^4}
\le L_c(\beta)-2L_c(\beta/2)
\le\Delta_c(\beta)\le C\beta^2.}
$$

## 2. Una martingala hacia atrás

Tomemos un equilibrio $\mu$ de densidad $r$, corriente media $j = v(r)$ y alturas ancladas en cero. Para todo vector $A$ de soporte viable finito no vacío definimos

$$
V(A)=\mathbb E_\mu\max_i(A(i)+h_i).
$$

Al incorporar una marca de $i$ por el extremo pasado, la operación $R_{i}$ aumenta $A(i)$ en uno y reemplaza $A(i-1)$ por el máximo entre su valor y el nuevo $A(i)$. Se tiene la identidad puntual

$$
p_i(A)=V(R_iA)-V(A)\ge0,\qquad
\boxed{\sum_i p_i(A)=j.}
$$

En efecto, anteponemos una losa de duración $u$ al máximo con $A$ fijo. Por estacionariedad de los gradientes la esperanza aumenta $ju$, correspondiente al desplazamiento del ancla. Por otro lado, telescopando los cambios al sonar los relojes, sólo contribuyen las filas del soporte de $A$. Cada cambio depende de los gradientes previos y está acotado por uno más la parte positiva del gradiente local. Por compensación y estacionariedad el aumento esperado es exactamente $u$ por la suma de los $p_{i}$.

Sea $A_{s}$ el vector tras $s$ unidades de exploración hacia atrás desde un único extremo en cero. Entonces $M_{s} = V(A_{s}) - js$ es una martingala. Sus saltos son no negativos y a lo sumo $j$. La suma de sus cuadrados predecibles por unidad de tiempo es a lo sumo $j^{2}$, lo que justifica retirar la localización en soportes finitos. Por convexidad, para todo $\theta$ real,

$$
\sum_i(e^{\theta p_i}-1-\theta p_i)\le e^{\theta j}-1-\theta j,
\qquad
\mathbb E e^{\theta M_t}\le
\exp\{t(e^{\theta j}-1-\theta j)\}.
$$

La segunda afirmación sigue de la exponencial compensada y Fatou. Como $W_{t}(r) \le V(A_{t})$ por Jensen, a parámetro positivo $P(\beta ,r) \le \exp(\beta j)-1$. Eligiendo $r$ minimizante de la forma queda

$$
0\le\Delta_c(\beta)\le e^{\beta v(r)}-1-\beta v(r).
$$

La primera desigualdad se sigue de la ley de grandes números. Los minimizadores quedan en un compacto uniforme por $v(r) \ge \max(1,1+r)$.

### 2.1. Extensión a todas las inclinaciones

Incluso sin equilibrio de densidad $r$ se puede partir de $h_{i}(0) = -ri$ y usar

$$
V_T(A)=\frac1T\int_0^T\mathbb E\max_i\{A(i)+h_i(s)-h_0(s)\}\,ds .
$$

Las diferencias ancladas tienen esperanza $-ri$. La media temporal de la parte positiva del gradiente es la corriente media menos uno. Como la media con signo es $r$, se acotan los primeros momentos absolutos promediados en tiempo. Por extracción diagonal hay un límite de $V_{T}$ simultáneo para todos los vectores con entradas enteras o menos infinito y soporte finito.

Por compensación, la suma de los cambios de $V_{T}$ es la diferencia de las esperanzas del máximo sin anclar entre tiempos $T$ y 0, dividida por $T$. Tiende a $v(r)$ por la convergencia en primera media para cada fila del soporte finito. El límite satisface por tanto la misma identidad de suma y la misma desigualdad de Jensen. En particular, para $r$ en compactos, $s \le t$ y $0 \le u \le C_{0}t$, se obtiene eligiendo el parámetro proporcional a $u/t$

$$
\mathbb P\{W_s(r)>s v(r)+u\}\le e^{-a u^2/t}.
$$

## 3. Positividad por cambio de intensidad

Sea $\gamma = \beta /2$. Permitimos $|\beta r| \le R$. Cortar en un tiempo determinista y mayorar el máximo por la suma da submultiplicatividad para la suma siguiente. Como domina el momento de $W_{t}(r)$, resulta

$$
B(t)=\sum_{n\ge0} e^{\gamma rn}F_\gamma(t,n)\ge e^{tP(\gamma,r)}.
$$

Integrando en las $n$ marcas de llegada, la suma de pesos esperada sobre todos los caminos a $n$, antes de maximizar, es $\exp((q-1)t)(qt)^{n}/n!$, con $q = \exp(\gamma )$. Cada llegada aporta $q$ y las demás marcas de la fila activa se ponderan durante un tiempo total $t$. Esto permite eliminar $n > Dt$ con error $\le \exp(-t)$ para $D$ suficientemente grande. Para $t$ grande existe $n \le Dt$ con

$$
e^{\gamma rn}F_\gamma(t,n)\ge\frac{\exp(tP(\gamma,r))}{2(Dt+1)}.\tag{1}
$$

### 3.1. Aproximación determinista de caminos

Tomamos $J$ entero grande y

$$
t=2^{3J},\qquad N_j=2^j,\quad \ell_j=t/N_j,\quad w_j=\ell_j/\sqrt J .
$$

Para cada nivel $J \le j < 2J$ hay una familia de a lo sumo $\exp(CN_{j})$ polígonos tal que todo camino no decreciente $x$ de 0 a $n \le Dt$ permanece a distancia $\le Cw_{j}$ de algún polígono en algún nivel durante al menos $t/2$. Las constantes dependen sólo de $D$.

Bajo la medida uniforme en el tiempo las pendientes de las interpolaciones diádicas forman una martingala no negativa de media $\le D$. La detenemos al superar $8D$. Las pendientes detenidas $S_{j}$ son $\le 16D$ porque una pendiente hija es a lo sumo dos veces la madre. Los intervalos de primera detención tienen longitud total $\le t/8$. Con normas para la medida normalizada,

$$
x_j(s)=\int_0^s S_j(u)\,du,\quad
d_r=\|S_r-S_{r-1}\|_2,\qquad
\sum_{r\ge1}d_r^2\le (16D)^2.
$$

Por convergencia en segunda media las primitivas convergen uniformemente a $x_{*}$. Fuera de los intervalos detenidos, $x_{*}$ coincide con $x$ en sus puntos de continuidad por conservación del incremento total en cada intervalo detenido. Definimos

$$
b_j=\|x_*-x_j\|_1/\ell_j,\qquad
a_j=N_j^{-1}\sum_{k=2}^{N_j}|S_{j,k}-S_{j,k-1}|.
$$

La primitiva de cada diferencia de martingala se anula en los extremos de las celdas del nivel precedente. La variación de cada diferencia en una malla más fina no supera dos veces la suma de sus módulos en su malla. Por tanto

$$
b_j\le2\sum_{r>j}2^{j-r}d_r,\qquad
a_j\le2\sum_{1\le r\le j}2^{r-j}d_r .
$$

Convolución con una geométrica da una cota uniforme para la suma sobre $j$ de los cuadrados de ambas cantidades. En algún nivel del rango elegido $a_{j} + b_{j} \le C/\sqrt J$. Se redondea $x_{j}(k\ell _{j})/w_{j}$ al entero $p_{k}$ más próximo y se interpola entre los valores $w_{j}p_{k}$. Markov y la cota de la longitud descartada dan la permanencia requerida. Además

$$
p_0=0,\quad |p_1|\le16D\sqrt J+1,\quad
\sum_{k=2}^{N_j}|p_k-2p_{k-1}+p_{k-2}|
\le2N_j+\sqrt J N_j a_j\le C N_j .
$$

Contar signos y composiciones débiles del presupuesto de segundas diferencias da $\exp(CN_{j})$ posibilidades, sin un factor $\log J$ en el exponente.

### 3.2. Ganancia en un corredor

Elegimos una geodésica medible de la semilla al destino de (1) en el evento de acceso. Por la cobertura sobre niveles y luego sobre polígonos, algún corredor determinista captura durante al menos $t/2$ a la geodésica en un evento $E$ con

$$
\mathbb E[e^{\gamma(H(t,n)+rn)}{\mathbf{1}}_E]\ge
\frac{\exp(tP(\gamma,r)-C N_j)}{2J(Dt+1)}.\tag{2}
$$

Añadimos marcas independientes de tasa $\alpha$ dentro del corredor, de volumen $\le Ktw_{j}$. La trayectoria original conserva las llegadas y cobra toda marca extra en la fila que ocupa. Condicionalmente al entorno original, su número en $E$ es Poisson de media $\ge \alpha t/2$. El momento con la nueva intensidad es al menos (2) multiplicado por $\exp(\alpha t(\exp(\gamma )-1)/2)$.

El segundo momento de la razón de verosimilitud es $\exp(\alpha ^{2}V)$, donde $V$ es el volumen del corredor. Cauchy–Schwarz y la cota del momento inclinado de un destino por $\exp(tP(\beta ,r))$ acotan el nuevo momento a parámetro $\gamma$ por

$$
\exp\{(tP(\beta,r)+K\alpha^2tw_j)/2\}.
$$

Tomando $\alpha=\beta/(4Kw_j)$ obtenemos

$$
t[P(\beta,r)-2P(\gamma,r)]
\ge N_j\left(\frac{\beta^2\sqrt J}{16K}-2C\right)-2\log(2J(Dt+1)).
$$

Para $J = \lceil A\beta ^{-4}\rceil$ con $A$ suficientemente grande, el miembro derecho supera $2^{J}$. Al dividir por $t$ se obtiene el resultado para $P$. Para transferirlo a $L$ se elige $r$ minimizante para $\beta$ y se usa ese mismo $r$ como competidor para $\gamma$. La desigualdad $P \ge \beta v$ y la cota superior de la sección 2 dan por coercividad una cota uniforme de $r$ en compactos interiores. Por último $2L(\beta /2) \ge \beta g$.

## 4. Una cota de potencia bajo curvatura local

Sea $\rho$ tal que $v(\rho )-c\rho = g(c)$. Supongamos que para $z$ pequeño y constantes positivas $a$, $b$,

$$
a z^2\le v(\rho+z)-v(\rho)-cz\le b z^2 .\tag{3}
$$

Basta, en particular, una expansión de segundo orden con coeficiente positivo en ese punto. Entonces para $\beta$ pequeño,

$$
\boxed{\Delta_c(\beta)\ge C_1\,\frac{\beta^8}{\log^4(1/\beta)}.}\tag{4}
$$

Tomamos $t = A\beta ^{-8} \log^{5}(1/\beta )$, $A$ grande fijo, y

$$
w=B t^{3/4}(\log t)^{1/4},\qquad u=\varepsilon w^2/t.
$$

$B$ es grande y $\varepsilon$ pequeño, independientes de $A$. Sea $r$ minimizante para $\beta$. Si $t\Delta \ge \log t$ ya se obtiene (4). En el caso opuesto, por coercividad, unicidad del minimizador de la forma por (3), y $P \ge \beta v$,

$$
|r-\rho|^2\le C\frac{\log t}{\beta t}=o((w/t)^2).
$$

Para el $n$ de (1), descartamos los caminos que en un tiempo entero $s$ o en el tiempo final están en una fila $i$ con $|i-cs| \ge w$. Acotemos la probabilidad de que alguno tenga premio inclinado por $r$ de al menos $tv(r)-u$. Para el primer tramo de duración $s$ usamos inclinación $r+z$ con $z$ de módulo $\kappa w/t$ y signo de $i-cs$. Para el segundo usamos $r$. Por la sección 2, salvo probabilidad $\exp(-a'u^{2}/t)$ por tramo, sus premios totales con inclinación $r$ suman a lo sumo

$$
s v(r+z)-zi+(t-s)v(r)+2u
\le t v(r)-\kappa w^2/t+b t(|r-\rho|+|z|)^2+2u.
$$

Primero elegimos $\kappa$ pequeño y luego $\varepsilon$ pequeño para que la última expresión sea menor que $tv(r)-u$. Hay $O(t^{2})$ pares $(s,i)$ pues $n \le Dt$. Eligiendo $B$ grande queda probabilidad excepcional $\le t^{-12}$. Un camino dentro del corredor en la malla está dentro de la anchura $2w$ todo el tiempo por monotonía.

Para el peso a parámetro $\gamma$, la parte descartada de premio bajo aporta a lo sumo $\exp(\gamma (tv(r)-u))$. La parte excepcional aporta a lo sumo $t^{-6} \exp(tP(\beta ,r)/2)$ por Cauchy–Schwarz. Ahora

$$
0\le P(\beta,r)-2P(\gamma,r)\le\Delta_c(\beta),\qquad
\gamma u/\log t\longrightarrow\infty .
$$

Queda así al menos la mitad del miembro derecho de (1) en un único corredor. El cambio de intensidad de la sección 3 da

$$
t\Delta_c(\beta)\ge a''\beta^2t/w-C'\log t.
$$

El primer término es asintótico a una constante positiva por $A^{1/4} \log t$. Tomando $A$ grande se contradice el caso $t\Delta < \log t$. Queda probado (4).

## 5. Una cola inferior lineal para la semilla

Para todo compacto $K$ interior existen $a$ y $d_{0}$ positivos tales que para cada $0 < d < d_{0}$,

$$
\limsup_{t\to\infty}\frac1t\log\sup_{n/t\in K}
\mathbb P\{H(t,n)<t(g(n/t)-d)\}\le-ad .\tag{5}
$$

El umbral temporal puede depender de $d$. Esta afirmación concierne a déficits macroscópicos fijos.

Reservamos $rt$ al inicio y al final y ponemos $T = (1-2r)t$. En la parte intermedia tomamos $M$ franjas paralelas de partidas $z_{j}$, desplazamiento $l$ y semiancho w dados por

$$
z_j=\lfloor jrt/(8M)\rfloor,\qquad
l=n-\lfloor rt/2\rfloor,\qquad w=rt/(32M),\qquad 1\le j\le M.
$$

La pendiente $x = l/T$ permanece en un compacto interior. Las franjas son disjuntas para $t$ grande. Salvo error $M \exp(-\kappa rt)$, desde cero se llega a cada partida en la reserva inicial por la ley de Poisson del máximo número de avances. Desde cualquiera de las filas entre $n-3rt/4$ y $n$ se completa en la reserva final salvo error $O(t) \exp(-\kappa rt)$.

En una franja dividimos $T$ en bloques de duración $b$ y un resto menor que $b$. Ponemos

$$
d_i=\lfloor ibx\rfloor-\lfloor(i-1)bx\rfloor\le(1-\delta)b
$$

para $b$ grande. Desde la posición al inicio de cada bloque se intenta llegar al objetivo del final con máximo premio. Si es imposible se avanza todo lo posible. En el resto se permanece. Se comienza sin la restricción de franja. Por exploración ávida en losas nuevas el retraso satisface

$$
X_0=0,\qquad X_i=(X_{i-1}+d_i-P_i)_+,\qquad
P_i\text{ independientes de ley Poisson de media }b .
$$

Para $\theta$ pequeño fijo el momento de $\exp(\theta (d_{i}-P_{i}))$ es $\le \exp(-\kappa 'b)$ uniformemente. Representando el retraso como máximo de sumas de sufijos y tomando unión, la probabilidad de que algún retraso exceda $w/2$ es $\le C(T/b) \exp(-\theta w/2)$. Si esto no ocurre, por monotonía y porque $b$ es fijo, el camino queda en la franja para $t$ grande y su posición final sirve para la última reserva.

El número de bloques que comienzan con retraso se acota por la suma de $(d_{i}+1-P_{i})_{+}$ pues

$$
X_i\le X_{i-1}-{\mathbf{1}}_{\{X_{i-1}>0\}}+(d_i+1-P_i)_+.
$$

Los sumandos son independientes y de medias exponencialmente pequeñas en $b$. Desde la posición real al comienzo de cada bloque se ensaya además el trayecto de $d_{i}$ avances. El indicador de que su premio óptimo sea menor que $b(g(x)-r)$ tiene media que tiende a cero uniformemente por la ley de grandes números y continuidad de $g$. Los indicadores son independientes entre bloques por traslación condicional. Pueden depender de $P_{i}$ dentro del bloque.

Elegimos $b$ grande según $r$. Chernoff para cada recuento da probabilidad $\le 2 \exp(-\alpha _{r}t)$ de que alguno exceda la fracción $r$, con $\alpha _{r} > 0$ independiente de $M$. Por tanto, excepto por los errores indicados, la franja contiene un camino apto con premio al menos

$$
(1-2r)\lfloor T/b\rfloor b(g(x)-r)\ge t(g(n/t)-C_0r).
$$

Se usó Lipschitz local de $g$, aumentando $C_{0}$ para absorber redondeos. La existencia de tal camino depende sólo de las marcas dentro de la franja. Aunque el algoritmo auxiliar haya consultado marcas exteriores, los eventos de inexistencia son independientes para las $M$ franjas. Al multiplicar las cotas se obtiene para el logaritmo dividido por $t$ un límite superior $\le -\min(\theta r/64,M\alpha _{r})$. Primero elegimos $r = d/C_{0}$ y luego $M$ grande según $r$. Sumando los errores de las reservas se obtiene (5).

**Corolario.** Para $\beta$ positivo suficientemente pequeño y $n/t$ tendiendo a $c$ interior,

$$
\lim_{t\to\infty}\frac1t\log
\mathbb E[e^{-\beta H(t,n)}\mid H(t,n)>-\infty]=-\beta g(c).
$$

Para la cota superior dividimos el déficit normalizado en escalones de anchura $\varepsilon$ hasta $d_{*}$ fijo menor que $d_{0}$. En el escalón de índice $l$ positivo la probabilidad tiene exponente a lo sumo $-al\varepsilon /2$ y el incremento del exponente del peso es a lo sumo $\beta (l+1)\varepsilon$. Para el resto usamos altura no negativa al haber acceso y (5) en $d_{*}$. Tomando $\beta$ pequeño y después $\varepsilon$ tendiendo a cero resulta la cota. La inferior sigue de la ley de grandes números. La condicionalización es esencial.

## 6. Identidad de presión de la cola estacionaria

Sea $r$ una densidad determinista realizada por un equilibrio $\mu _{r}$ con primer momento finito. En la realización bilateral definimos

$$
S(k)=h_{-k}(0)-h_0(0),\qquad J(t)=h_0(t)-h_0(0),\qquad
a_r(\beta)=\limsup_{t\to\infty}t^{-1}\log\mathbb E e^{-\beta J(t)} .
$$

Por traslación, $-S(n)$ tiene la ley de $h_{n}(0)-h_{0}(0)$. Si $a_{r}(\beta ) < 1-\exp(\beta )$, entonces

$$
\boxed{B_r(\beta):=\limsup_{n\to\infty}n^{-1}\log\mathbb E e^{-\beta S(n)}
=\sup_{x>0}\frac{L_x(\beta)+a_r(\beta)}x .} \tag{6}
$$

En efecto, por la representación bilateral de la sección 5 de la nota anterior, iteramos la recursión de cola desde la fila cero. Para $n$ fijo positivo,

$$
h_n(0)-h_0(0)=\sup_{u\ge0}\{H^*(u,n)-[h_0(0)-h_0(-u)]\}.
$$

El camino de $H^*$ en $(-u,0]$ sólo cobra en las filas 1 a $n$ y la primera llegada es posterior a $-u$. El supremo permite aproximar desde la izquierda esa primera llegada. Las filas de la derecha son independientes de toda la entrada de la fila cero. La iteración es válida porque la corriente determinista excede uno y desaparece la opción de permanecer indefinidamente en cada fila.

Para una cota inferior tomamos $u$ determinista y exigimos una llegada a la fila 1 en la primera unidad de tiempo. Después queda un proceso ordinario de semilla a $n-1$ avances durante $u-1$ unidades, independiente de la entrada y del evento anterior. Se obtiene

$$
\mathbb E e^{-\beta S(n)}
\ge(1-e^{-1})e^\beta F_\beta(u-1,n-1)\mathbb E e^{-\beta J(u)} .
$$

Tomamos una sucesión que realiza el límite superior de $a_{r}$ y $n/u$ tendiendo a $x$. Para la cota superior agrupamos $u$ por partes enteras $l$, prolongamos la ventana de $H^*$ a $l+1$ y acortamos la de la corriente a $l$. Añadiendo en la fila cero un reloj independiente para mayorar $H^*$ se obtiene

$$
\mathbb E e^{-\beta S(n)}
\le\sum_{l\ge0} F_\beta(l+1,n)\mathbb E e^{-\beta J(l)} .
$$

Para $\varepsilon > 0$ el segundo factor es $\le C_\varepsilon\exp((a_r+\varepsilon)l)$. Si $l/n$ está entre dos constantes positivas, el máximo exponente normalizado se acota por el supremo de (6), con error que se anula con $\varepsilon$, usando la existencia de los límites a lo largo de todas las sucesiones. Para $l/n$ pequeño usamos el primer momento de la sección 3 y $n! \ge (n/e)^{n}$. El exponente normalizado queda acotado por

$$
(e^\beta-1)(l+1)/n+1+\beta+\log((l+1)/n),
$$

que tiende a menos infinito al reducir el corte. Para $l/n$ grande, el mismo argumento incorpora $(a_{r}+\varepsilon )l/n$. El coeficiente lineal neto es negativo y domina al logaritmo, dando una cola geométrica de exponente normalizado arbitrariamente negativo. Queda probado (6). El supremo se alcanza a distancia positiva de cero e infinito.

## 7. Del equilibrio espacial a la corriente temporal

Aquí comienza la reducción condicional al equilibrio espacial. Fijamos un equilibrio de densidad $r$.

**Hipótesis E.** Para $s$ en $[0,s_{0})$ la función $B_{r}(s)$ es finita y continuamente diferenciable, con derivada derecha en cero igual a $-r$. Para toda partición entera de longitud fija, con $k_{0} = 0$, $k_{i}/t$ tendiendo a $x_{i}$ finitos no decrecientes y parámetros $s_{i}$ en $[0,s_{0})$, se tiene

$$
\lim_{t\to\infty}\frac1t\log\mathbb E
\exp\left\{-\sum_{i=1}^m s_i[S(k_i)-S(k_{i-1})]\right\}
=\sum_{i=1}^m(x_i-x_{i-1})B_r(s_i). \tag{E}
$$

Se admiten $x_{i}$ repetidos. Es una aditividad del logaritmo a escala lineal. Los gradientes pueden ser dependientes. Definimos

$$
q_s=-B_r'(s),\qquad x_s=v'_+(q_s).
$$

Suponemos que los $x_{s}$ quedan en un compacto interior para $s$ pequeño. Por convexidad de $B_{r}$ la función $q$ es continua no creciente y por convexidad de $v$ la función $x$ también es no creciente.

**Proposición.** Para $\beta$ positivo suficientemente pequeño existe el límite temporal y vale

$$
\boxed{a_r(\beta)=-\int_0^\beta v(q_s)\,ds.} \tag{7}
$$

### 7.1. Cota superior

Partimos $[0,\beta ]$ en intervalos de longitudes $b_{j}$ con puntos medios $s_{j}$. Usamos

$$
k_j=\lfloor tx_{s_j}\rfloor,\qquad
Z=\max_j\{S(k_j)+tg(k_j/t)\}.
$$

Condicionado al perfil elegimos un índice que maximiza $Z$. El camino de semilla desde esa fila da por (5) probabilidad de $J(t) < Z-dt$ a lo sumo $\exp(-adt/2)$ para $d$ fijo suficientemente pequeño y $t$ grande, uniformemente en el perfil. Como en el corolario de (5), dividimos el déficit en escalones de anchura $\varepsilon$ hasta $d_{*}$ fijo. Para el último error usamos $J(t) \ge 0$. Así, reduciendo $a$ si hace falta,

$$
\mathbb E e^{-\beta J(t)}\le C_\varepsilon e^{\beta\varepsilon t}
\mathbb E e^{-\beta Z}+e^{-ad_*t/4}.
$$

La cantidad $-\beta Z$ es a lo sumo el negativo de la suma de las opciones ponderadas por $b_{j}$. Al ordenar los puntos espaciales, la parte aleatoria se expresa como una inclinación escalonada de los incrementos, con parámetro

$$
p_m(x)=\sum_j b_j{\mathbf{1}}_{\{x\le x_{s_j}\}},\qquad
p(x)=\int_0^\beta {\mathbf{1}}_{\{x\le x_s\}}\,ds .
$$

Por (E), al hacer $\varepsilon$ tender a cero y refinar la partición, el exponente de la primera contribución es a lo sumo

$$
\int_0^2 B_r(p(x))\,dx-\int_0^\beta g(x_s)\,ds
=-\int_0^\beta [q_s x_s+g(x_s)]\,ds .
$$

La igualdad resulta de Fubini, pues $B_{r}(z)$ es la integral de $-q$ y los conjuntos en $s$ son intervalos iniciales. El integrando entre corchetes es $v(q_{s})$ por dualidad. La segunda contribución tiene exponente estrictamente más negativo para $\beta$ pequeño.

### 7.2. Cota inferior

Definimos en $[0,2]$

$$
Q(x)=\int_0^x q_{p(y)}\,dy,\qquad
g_I(x)=\min_{q\in I}\{v(q)-xq\},\qquad I=[q_\beta,r].
$$

Para cada $y$, $q$ evaluada en $p(y)$ minimiza $v(q)-yq$ sobre $I$. Para $s < p(y)$ se tiene $v'_{+}(q_{s}) \ge y$ y para $s > p(y)$ se tiene la desigualdad opuesta. La continuidad de $q$, la monotonía y la regla de minimización en los extremos dan la afirmación. Derivando la función restringida casi en todas partes e integrando desde cero, y usando que $v$ es no decreciente, se obtiene

$$
Q(x)=v(q_\beta)-g_I(x).
$$

Por tanto $Q(x)+g(x) \le v(q_{\beta})$ en $[0,1]$, con igualdad en cada $x_{s}$. En los extremos usamos la extensión de $g$ por ínfimo de las rectas de soporte.

Cambiamos sólo la ley del perfil inicial. Para $m$ fijo y $\delta$ pequeño tomamos como densidad normalizada la exponencial de menos la suma de los incrementos de $S$ multiplicados por la función escalonada $u(x) = p_{m}(x)+\delta$ en $[0,2]$, con cortes redondeados hacia abajo. Bajo esta ley,

$$
\sup_{0\le k\le 2t}\left|
\frac{S(k)}t-Q_u(k/t)\right|\longrightarrow0
\quad\text{en probabilidad},\qquad
Q_u(x)=\int_0^x q_{u(y)}\,dy.
$$

Para cualquier sucesión $k/t$ tendiendo a $x$ variamos $u$ en ambas direcciones por una constante pequeña en el prefijo $[0,k/t]$. Por (E) el límite del logaritmo normalizado del momento centrado tiene derivada cero en el origen. Chernoff da decaimiento exponencial para desviaciones fijas. Se obtiene uniformidad extrayendo, si hiciera falta, una subsucesión de los peores $k$ con $k/t$ convergente y usando la hipótesis para particiones con cortes coincidentes en el límite. Basta entonces una unión sobre $O(t)$ índices. El $\delta$ positivo permite variar en ambos sentidos sin hipótesis de momentos de signo contrario.

Los relojes futuros conservan su ley. Por la fórmula de caminos se tiene con probabilidad tendiente a uno, para todo $\varepsilon > 0$,

$$
J(t)/t\le\max_{0\le x\le 1}(Q_u(x)+g(x))+\varepsilon.
$$

Para verlo se cubre $[0,1]$ por un número finito de vecindades en las que una recta apropiada $v(z)-xz$ sumada a $Q_{u}$ está por debajo del máximo más $\varepsilon /2$. Se usa la ley de grandes números para esos perfiles lineales. Las mismas vecindades cubren hasta $D/t$ con alta probabilidad. Invirtiendo el cambio de densidad en el evento típico se obtiene

$$
\liminf_t t^{-1}\log\mathbb E e^{-\beta J(t)}
\ge-\beta\max_{[0,1]}(Q_u+g)
+\int_0^2[B_r(u(x))+u(x)q_{u(x)}]\,dx .
$$

Al hacer $\delta$ tender a cero y refinar la partición se tiene convergencia uniforme de $Q_{u}$ a $Q$ por dominación. Finalmente

$$
\int_0^2 p(x)q_{p(x)}\,dx
=\int_0^\beta Q(x_s)\,ds
=\beta v(q_\beta)-\int_0^\beta g(x_s)\,ds .
$$

Al sustituir se cancelan los términos restantes y se obtiene la otra desigualdad de (7).

## 8. Coeficiente cúbico y pendiente óptima

Sea $\rho$ una pendiente con $c = v'(\rho )$ interior. Supongamos $v$ de clase $C^{2}$ con $v''$ positiva en un intervalo compacto $I_{0}$ alrededor de $\rho$. Suponemos que cada $r$ de $I_{0}$ admite un equilibrio de densidad determinista y satisface (E) con $s_{0}$ común. Finalmente pedimos que $q_{s}(r)$ sea continua conjuntamente y

$$
q_s(r)=r-\chi(r)s+o(s)
$$

uniformemente en $r$, con $\chi$ continua positiva. Podemos reducir el intervalo para trabajar siempre en direcciones interiores. El umbral de (7) se toma común por (5) y las cotas uniformes de $v$. La condición de (6) vale para $\beta$ pequeño porque $v(r)>1$ uniformemente en el compacto.

**Teorema condicional.** Bajo estas hipótesis,

$$
\begin{aligned}
L_c(\beta)&=\min_{r\in I_0}
\int_0^\beta [v(q_s(r))-c q_s(r)]\,ds ,\\
\Delta_c(\beta)&=\frac{v''(\rho)\chi(\rho)^2}{24}\,\beta^3+o(\beta^3).
\end{aligned}
$$

Por (6) y (7) cada $r$ da una cota superior. Sea $p_{\beta}$ una pendiente de soporte de la función cóncava $x \mapsto L_{x}(\beta )$ en $c$. El cociente $p_{\beta}/\beta$ tiende a $g'(c) = -\rho$ por encaje entre secantes y convergencia de $L_{x}(\beta )/\beta$ a $g(x)$. La derivada existe por unicidad del minimizador en la dualidad de la forma, consecuencia de la curvatura positiva local y convexidad global. Así

$$
a^*=cp_\beta-L_c(\beta),\qquad a^*/\beta\longrightarrow-v(\rho).
$$

Como $a_{r}(\beta )/\beta$ tiende uniformemente a $-v(r)$ y es continua por (7), existe $r_{\beta}$ en $I_{0}$ para el cual la presión temporal es $a^*$. Aquí usamos que $v$ es estrictamente creciente en el intervalo. Por soporte, el supremo de (6) vale exactamente $p_{\beta}$ y se alcanza en $c$. Esto prueba la igualdad variacional.

El competidor $r = \rho + \chi (\rho )\beta /2$ da una cota superior de orden cúbico para el exceso. Todo minimizador queda a distancia $O(\beta )$ de $\rho$ por la cota cuadrática inferior de $v(q)-cq-g(c)$ y $q_{s}(r)=r+O(\beta )$. En esta ventana el exceso del funcional es, uniformemente,

$$
\begin{aligned}
&\frac{v''(\rho)}2\int_0^\beta(r-\rho-\chi(\rho)s)^2\,ds+o(\beta^3)\\
&=\frac{v''(\rho)}2\left[
\beta(r-\rho-\chi(\rho)\beta/2)^2+
\frac{\chi(\rho)^2\beta^3}{12}\right]+o(\beta^3).
\end{aligned}
$$

Se obtiene el coeficiente y la localización $r_{\beta} = \rho + \chi (\rho )\beta /2 + o(\beta )$. Usando sólo el equilibrio en $\rho$ con sus hipótesis puntuales se obtiene la cota superior con coeficiente $v''(\rho )\chi (\rho )^{2}/6$. El factor cuatro de mejora procede de centrar el intervalo de pendientes.

$\chi$ se define aquí por la expansión de la presión espacial. Identificarla con el límite de la varianza espacial dividida por la longitud requiere justificar la derivación del límite. No se hace ese intercambio.

## 9. Criterio suficiente mediante cumulantes espaciales

La sección anterior se puede reducir a una condición concreta de sumabilidad. Supongamos $v$ de clase $C^{2}$ con $v''$ positiva y $0 < v' < 1$ en un entorno de $\rho$. En un intervalo compacto contenido en ese entorno cada $r$ es el único minimizador para la dirección $v'(r)$. Por el resultado de existencia de la nota previa hay equilibrio de densidad determinista $r$. En particular, bajo esta hipótesis de forma no hace falta postular por separado la existencia de la familia.

Denotemos por $\kappa _{r}$ los cumulantes conjuntos de los gradientes en ese equilibrio y por $D$ la máxima distancia al origen entre los índices de una tupla. Una condición suficiente, aún no establecida, es que todos los momentos existan y que para cada entero $l \ge 2$,

$$
\sup_r \sum_{i_2,\ldots,i_l\in\mathbb Z}
(1+D)\left|\kappa_r(\eta_0,\eta_{i_2},\ldots,\eta_{i_l})\right|
\le l!\,C^l,\qquad D=\max_{2\le j\le l}|i_j| .\tag{C}
$$

Entonces se cumplen las hipótesis de la sección 8 y

$$
\chi(r)=\sum_{i\in\mathbb Z}\operatorname{Cov}_r(\eta_0,\eta_i)>0.
$$

### 9.1. Aditividad y continuidad

Para una suma ponderada de gradientes con pesos de módulo $\le 1$ y soporte de longitud $n$, el cumulante de orden $l$ está acotado en valor absoluto por $n l! C^{l}$, anclando el primer índice. La serie de cumulantes dividida por $n$ converge absolutamente en un disco común independiente de $n$. Es la serie del logaritmo del momento exponencial sobre el segmento real correspondiente. En efecto, al exponenciar formalmente se obtiene la serie de momentos por la fórmula de particiones. La convergencia de su parte par implica integrabilidad exponencial dentro del disco mediante la serie del coseno hiperbólico. Esto justifica la identidad analítica cerca de cero y luego en todo el segmento real por continuación.

Para pesos escalonados con un número fijo de tramos, a desplazamientos relativos fijos sólo una fracción que tiende a cero de las anclas cruza cortes de los tramos. Aplicando convergencia dominada primero en los desplazamientos y después en $l$ se obtiene (E) y, con la convención de que $K_{1}(r) = r$,

$$
B_r(s)=\sum_{l\ge1}\frac{(-s)^l}{l!}K_l(r),\quad
K_l(r)=\sum_{i_2,\ldots,i_l}\kappa_r(\eta_0,\eta_{i_2},\ldots,\eta_{i_l})
\quad(l\ge2).
$$

Para dos densidades deterministas el acoplamiento ordenado de la sección 3 de la nota anterior da diferencia absoluta media de cada coordenada igual a la distancia entre densidades. Los momentos uniformes de todo orden que siguen de (C) implican continuidad de cada cumulante de un número finito de coordenadas. El factor $1+D$ permite retirar la truncación espacial uniformemente. Así las sumas $K_{l}$ son continuas y la expansión requerida en la sección 8 vale con $\chi = K_{2}$ y error uniforme $O(s^{2})$ en $q_{s}$.

### 9.2. Por qué la susceptibilidad es estrictamente positiva

Probamos primero un hecho general para cualquier equilibrio de densidad determinista con segundo momento finito. Con $j = v(r)$,

$$
\boxed{\liminf_{n\to\infty}
\frac{\operatorname{Var}_r S(n)}{\log n}\ge 2j^2 .} \tag{8}
$$

Sea $b_{x}(u)$ la esperanza del aumento en la altura de la fila $x$ al insertar una marca en la fila 0 a tiempo $-u$ antes de observar a tiempo cero, partiendo del equilibrio. Por propagación y por la identidad de suma de la sección 2, aplicada al vector aleatorio de premios futuros de duración $u$ y promediada,

$$
b_x(u)=0\ (x<0),\qquad 0\le b_x(u)\le j\,\mathbb P\{\operatorname{Pois}(u)\ge x\}\ (x\ge0),
\qquad\sum_x b_x(u)=j .
$$

La desigualdad usa que el efecto está acotado por el salto local inicial y para llegar a $x$ debe atravesar $x$ relojes independientes en orden. Se puede construir el proceso en un intervalo finito desde un perfil estacionario independiente de los relojes de ese intervalo. Para la variable $h_{n}(0)-h_{0}(0)$, de la misma varianza que $S(n)$, su proyección sobre las integrales de funciones deterministas contra los relojes compensados en el intervalo de duración $T$ da

$$
\operatorname{Var}_r S(n)\ge
\int_0^T\sum_{x\in\mathbb Z}[b_{x+n}(u)-b_x(u)]^2\,du .
$$

En detalle, la covarianza con una integral de soporte finito es la integral de la función de prueba por la esperanza del cambio al añadir una marca, por Mecke. La varianza de esa integral es la norma cuadrática de la función de prueba. Se optimiza por Cauchy–Schwarz y se agotan las filas. Esta cota no necesita construir un equilibrio como función de todo el pasado.

Tomemos $T = n/3$ y $0 < \varepsilon < 1$. Para $u$ grande hasta $T$, usemos las ventanas enteras de 0 a $l$ y de $-n$ a $-n+l$, donde $l = \lfloor (1+\varepsilon )u\rfloor$. En la segunda ventana la suma de las diferencias es al menos $j-O(\exp(-\kappa u))$, pues la respuesta sin trasladar es cero. En la primera, la suma con signo opuesto tiene la misma cota inferior. Esto se sigue de la cola de Poisson sumada más allá de $l$. Por Cauchy–Schwarz en cada ventana el integrando es al menos dos veces el cuadrado de esa cota dividido por $l+1$. Integrando y haciendo $\varepsilon$ tender a cero se obtiene (8).

Bajo (C), la suma ponderada de covarianzas converge absolutamente y el conteo de pares da

$$
\operatorname{Var}_r S(n)
=n\chi(r)-\sum_{i\in\mathbb Z}\min(n,|i|)\operatorname{Cov}_r(\eta_0,\eta_i).
$$

El último término es acotado en $n$. La posibilidad $\chi = 0$ contradice (8) y $\chi$ negativa es imposible. Así el coeficiente de la sección 8 es positivo bajo (C) y la hipótesis de curvatura.

## 10. Se puede quitar el peso de los cumulantes

En esta sección se conserva la hipótesis de regularidad de $v$ de la sección 9, pero se reemplaza (C) por la misma condición sin el factor $1+D$. Esta versión también basta para la expansión cúbica. Hay que sustituir los argumentos de positividad de $\chi$ y de continuidad en la densidad.

### 10.1. Positividad por analiticidad

La prueba de (E) para cada $r$ fijo y la expansión convergente de $B_{r}$ siguen siendo válidas. Además la serie compleja límite cumple

$$
\Re B_r(z)\le B_r(\Re z)
$$

en un disco común, pues la desigualdad correspondiente antes del límite se deduce de la desigualdad triangular aplicada al momento exponencial. La convergencia de las series de logaritmos normalizados en el disco y su identificación con los momentos al exponenciar siguen del mismo argumento de particiones de la sección 9.

Si $\chi (r)=0$ y la serie de $B_{r}(z)+rz$ no fuese idénticamente cero, por convexidad real a ambos lados del origen su primer término no nulo sería de grado par $l \ge 4$ con coeficiente positivo. Tomando $z$ con argumento $2\pi /l$ y módulo pequeño se obtiene una contradicción, pues $\Re(z^l)>(\Re z)^l$. Queda sólo $B_{r}(s) = -rs$. Pero en ese caso $q_{s}(r)$ es constante, y (6) y (7) implican que $L$ en la dirección $v'(r)$ es a lo sumo $\beta$ por la forma, contradiciendo la positividad estricta de la sección 3. Por tanto $\chi (r)>0$.

### 10.2. Continuidad de la susceptibilidad sin continuidad de los demás cumulantes

Para $r' > r$ el orden de los equilibrios implica $B_{r'}(s)\le B_r(s)$ para $s$ positivo y la desigualdad opuesta para $s$ negativo. Usando la expansión hasta grado dos con resto uniforme de orden tres, para $s$ pequeño positivo obtenemos

$$
|\chi(r')-\chi(r)|\le 2|r'-r|/s+C s .
$$

Con $s$ igual a la raíz cuadrada de la distancia se deduce continuidad. En particular la expansión de $q_{s}(r)$ de la sección 8 sigue siendo uniforme. No hemos probado continuidad conjunta de toda la función $q$.

### 10.3. Sustitución del argumento del valor intermedio

Sea $\varepsilon > 0$ fijo y tomemos las seis pendientes

$$
r_j=\rho+\tfrac12\chi(\rho)\beta+j\varepsilon\beta,\qquad j=\pm1,\pm2,\pm3 .
$$

Por (6) cada recta $\ell_j(x)=x B_{r_j}(\beta)-a_{r_j}(\beta)$ domina $L_{x}(\beta )$ y lo toca en algún $x_{j}$ positivo. La expansión de la sección 8 en $c$, que para cada competidor sólo usa (7), da para estos índices fijos

$$
\begin{aligned}
\ell_j(c)&=\beta g(c)+
v''(\rho)\left(\frac{\chi(\rho)^2}{24}
+\frac{j^2\varepsilon^2}{2}\right)\beta^3+o(\beta^3),\\
\ell_i'-\ell_j'&=-(i-j)\varepsilon\beta^2+o(\beta^2).
\end{aligned}
$$

En $x_{2}$ la recta de índice 2 está debajo de las rectas de índices 1 y 3. Restando las expansiones y usando las pendientes se obtiene

$$
\tfrac32 v''(\rho)\varepsilon\beta+o(\beta)
\le x_2-c\le
\tfrac52 v''(\rho)\varepsilon\beta+o(\beta).
$$

Análogamente para $c-x_{-2}$. Así los puntos de contacto encierran a $c$. Por concavidad interpolamos los dos valores exactos en esos puntos. Al restar una pendiente común, por ejemplo la de la recta 1, las pendientes residuales son $O(\varepsilon \beta ^{2})+o(\beta ^{2})$, y los desplazamientos son $O(\varepsilon \beta )$. Se obtiene

$$
\liminf_{\beta\downarrow0}\Delta_c(\beta)/\beta^3
\ge v''(\rho)\chi(\rho)^2/24-O(\varepsilon^2).
$$

La cota inversa sigue de la recta de índice 1 con el mismo orden de error. Haciendo $\varepsilon$ tender a cero se prueba el coeficiente de la sección 8 bajo la condición de cumulantes sin peso. Este argumento identifica el término cúbico y no requiere afirmar que el mínimo exacto sobre $r$ se alcance para cada $\beta$.

### 10.4. Consecuencia de la sola hipótesis E en un extremo

Incluso sin regularidad de $v$, supongamos que su gráfica contiene un segmento afín de pendiente $c$ interior, y sea $r$ el extremo derecho del intervalo completo con esa pendiente. Existe equilibrio de densidad $r$ por la nota anterior. Si dicho equilibrio cumpliera (E), entonces $q_{s} \le r$ y $q_{s}$ tiende a $r$ al tender $s$ a cero. Por ello $q_{s}$ queda en el segmento para $s$ pequeño. En la sección 7 se puede elegir $x_{s} = c$ como subgradiente constante, incluso si $q_{s} = r$. La prueba usa sólo la minimización de $v(q)-cq$ y el orden de las elecciones, que aquí se cumplen. Las fórmulas (6) y (7) darían

$$
L_c(\beta)\le\int_0^\beta[v(q_s)-cq_s]\,ds=\beta g(c),
$$

imposible por la sección 3. Por tanto (E) en todos los equilibrios de los extremos derechos excluiría los segmentos afines de pendiente interior. Esto todavía no da una segunda derivada estrictamente positiva.

## 11. Reducción a un único equilibrio

Esta sección da la versión más fuerte del criterio. Permite prescindir de las hipótesis de regularidad de $v$ y de la familia previa de equilibrios de las secciones 8 a 10.

Fijemos una dirección interior $c$ y un minimizador $\rho$ de $v(r)-cr$ que admita equilibrio $\mu$ de densidad determinista. Por la sección 1 siempre se puede elegir uno. La única hipótesis adicional de este criterio es la existencia de todos los cumulantes en ese equilibrio y la cota, para $l \ge 2$,

$$
\boxed{\sum_{i_2,\ldots,i_l\in\mathbb Z}
|\kappa_\mu(\eta_0,\eta_{i_2},\ldots,\eta_{i_l})|
\le l!\,C^l.} \tag{C1}
$$

Se permiten índices repetidos. La constante es independiente del orden. La condición no se deduce de la mezcla cualitativa del equilibrio.

**Teorema condicional.** Bajo (C1), $\chi = B''(0)$ es positiva, $v$ es analítica en un entorno de $\rho$, $c = v'(\rho )$ y $v$ no es afín en ningún subintervalo de un entorno suficientemente pequeño. Si $k$ es el primer orden $\ge 2$ con derivada no nula en $\rho$, entonces $k$ es par y

$$
\boxed{
\Delta_c(\beta)=
\frac{v^{(k)}(\rho)\chi^k}{k!(k+1)2^k}\,
\beta^{k+1}+O(\beta^{k+3})\qquad(\beta\downarrow0).} \tag{9}
$$

En particular, salvo eventuales ceros aislados de la curvatura en este entorno, el término es cúbico con resto de orden cinco. La sección 12 excluye estos ceros bajo la misma hipótesis. La prueba de (C1) en un equilibrio concreto de OSBD sigue abierta.

### 11.1. Inclinación de la ley espacial

Escribimos $B$ para la serie de la sección 9 en $\mu$. Para $s$ real de módulo pequeño y $\Lambda _{n} = [-n,n]$ entero, definimos

$$
\frac{d\mu_s^n}{d\mu}=
\frac{\exp(-s\sum_{i\in\Lambda_n}\eta_i)}
{\mathbb E_\mu\exp(-s\sum_{i\in\Lambda_n}\eta_i)} .
$$

Para cualquier conjunto fijo de índices, las derivadas del logaritmo del momento exponencial dan

$$
\kappa_{\mu_s^n}(\eta_{i_1},\ldots,\eta_{i_k})
=\sum_{l\ge0}\frac{(-s)^l}{l!}
\sum_{j_1,\ldots,j_l\in\Lambda_n}
\kappa_\mu(\eta_{i_1},\ldots,\eta_{i_k},\eta_{j_1},\ldots,\eta_{j_l}).
\tag{10}
$$

Para $k = 1$, $l = 0$ se usa la media original. Para justificar la identidad se desarrolla la función generatriz con campos en la caja y en los índices de prueba. Si la norma máxima de los campos es pequeña, el término de orden $m \ge 2$ está acotado en valor absoluto por el tamaño del soporte por la potencia $m$ de $C$ por esa norma. La identificación del desarrollo con el momento se hace como en la sección 9, primero en una dirección real y luego por derivación en los campos de prueba. El radio de los campos puede elegirse independiente del tamaño del soporte.

Por (C1) la serie es absolutamente convergente incluso si sumamos en todos los índices menos el primero. Para $k \ge 2$ la suma de módulos, con esa suma adicional, está acotada por

$$
\sum_{l\ge0}\frac{|s|^l}{l!}(k+l)!\,C^{k+l}
=\frac{k! C^k}{(1-C|s|)^{k+1}}.
$$

Esto da momentos exponenciales unipuntuales uniformes, incluso para puntos en los bordes de la caja. Por convergencia dominada cada cumulante local converge al reemplazar la caja por la recta en (10). La tightness local y la determinación por momentos exponenciales dan una ley límite $\mu _{s}$ invariante por traslaciones. Sus covarianzas son absolutamente sumables, luego la densidad es determinista por convergencia de los promedios en segunda media y el teorema ergódico espacial. Sumando (10) sobre desplazamientos se obtiene

$$
q_s=\mathbb E_{\mu_s}\eta_0=-B'(s),\qquad
B_{\mu_s}(u)=B(s+u)-B(s). \tag{11}
$$

La segunda igualdad vale para $s$ y $u$ pequeños de ambos signos. Se sigue comparando las series de cumulantes. En particular las leyes límite tienen la propiedad (E) con radio común.

### 11.2. Estacionariedad en tiempo de la ley inclinada

El paso decisivo consiste en conservar la invariancia temporal al inclinar. El reloj de $i$ transfiere $f(\eta _{i}) = 1 + (\eta _{i})_{+}$ de $i$ a $i+1$. Sea $L$ el generador de los gradientes. Para un cilindro acotado $F$ de soporte fijo y $n$ grande, ningún reloj modifica simultáneamente $F$ y la suma en la caja. Esta última sólo cambia en las dos fronteras. Aplicando estacionariedad en $\mu$ al producto de $F$ y la densidad inclinada, y luego a la densidad sola, se obtiene

$$
\mathbb E_{\mu_s^n} LF=
-\operatorname{Cov}_{\mu_s^n}\left(F,
e^{-s f(\eta_{-n-1})}+e^{s f(\eta_n)}\right). \tag{12}
$$

Para cada $n$ fijo se justifica la fórmula del generador por truncación o compensación, pues sólo intervienen finitos relojes y los valores antes y después del salto son integrables por los momentos conjuntos para campos pequeños. En particular el cambio en la frontera izquierda es una entrada de masa y el signo de su exponente es negativo.

La covarianza del miembro derecho tiende a cero. Todo cumulante mixto de una lista local y de una coordenada fronteriza contiene en (10) al menos una distancia que tiende a infinito. Anclando en uno de los índices locales se acota por la cola de la suma absoluta en (C1) para cada $l$, y la serie en $l$ admite el mayorante uniforme anterior. Así los cumulantes mixtos se anulan en el límite. En toda subsucesión de leyes conjuntas convergentes del bloque local y la coordenada remota hay independencia por los momentos exponenciales uniformes. Las variables son enteras, de modo que cualquier cilindro acotado sobre el bloque fijo es continuo en la topología discreta. Reduciendo $|s|$ se obtiene también integrabilidad uniforme de las exponenciales fronterizas. Esto demuestra la convergencia en (12).

Por consiguiente la integral de $LF$ en $\mu _{s}$ es cero para todo cilindro acotado. Para pasar al semigrupo, si $F$ depende de un intervalo de longitud $m$, cada aplicación de $L$ extiende el intervalo a lo sumo una fila a la izquierda y multiplica la norma por a lo sumo dos veces la longitud anterior más dos. La expansión iterada de la fórmula de Dynkin tiene resto de orden $k$ acotado por

$$
\|F\|_\infty\frac{(2t)^k}{k!}(m+1)\cdots(m+k).
$$

Para $t < 1/2$ tiende a cero. Las integrales de todas las potencias positivas de $L$ aplicadas a $F$ se anulan y se obtiene invariancia para esos tiempos, luego para todos por iteración.

### 11.3. Analiticidad de la corriente

La demostración de positividad de $\chi$ de la sección 10 funciona ya en $\mu$. Si $B$ fuese lineal se elegiría $x_{s} = c$ constante en (7), pues $\rho$ es un minimizador para esa dirección. De este modo $\chi > 0$ sin suponer diferenciabilidad de $v$. Así $s \mapsto q_{s}$ es analítica e invertible localmente.

Por la ley de grandes números de la nota anterior y la estacionariedad de $\mu _{s}$,

$$
v(q_s)=\mathbb E_{\mu_s} f(\eta_0).
$$

Damos el argumento para la analiticidad del miembro derecho porque $f$ no es un polinomio. La serie (10) muestra que la función $M(s,z)=\mathbb E_{\mu_s} \exp(z\eta_0)$ tiene una prolongación holomorfa conjunta en un pequeño polidisco en torno a cero. Para $s$ real en $[-d,d]$, con $d$ suficientemente pequeño, es además holomorfa y uniformemente acotada en una franja $|\Re z| < b$ por los momentos exponenciales uniformes.

Sean $a_{k}(z)$ los coeficientes de Fourier en $\theta$ de $M(d \cos \theta ,z)$. Están uniformemente acotados en la franja y en un disco pequeño alrededor de $z = 0$ decrecen como $C \exp(-\kappa |k|)$, desplazando el contorno de $\theta$ una distancia fija dentro del dominio de analiticidad. Esta última cota se propaga, con otra constante positiva $\kappa$, a todo el segmento $z = b/2 + iu$, $|u| \le \pi$. En efecto, se recubre un camino compacto en la franja desde el disco inicial y a lo largo del segmento por una cadena finita de discos de radio $R$, con los discos de radio $4R$ aún en la franja y centros sucesivos a distancia $\le R$. El teorema de los tres círculos de Hadamard con radios $R$, $2R$ y $4R$ transmite la cota exponencial al disco siguiente reduciendo a lo sumo a la mitad el exponente en cada paso.

Como $\eta _{0}$ es entera, por inversión de Fourier el coeficiente de orden $k$ de la corriente evaluada en $s = d \cos \theta$ es

$$
{\mathbf{1}}_{\{k=0\}}+\sum_{l\ge1}l e^{-lb/2}
\int_{-\pi}^\pi a_k(b/2+iu)e^{-ilu}\frac{du}{2\pi}.
$$

Por tanto decrece exponencialmente en $|k|$. La corriente es continua para $s$ real por convergencia local de leyes e integrabilidad uniforme. Su serie de Fourier la identifica entonces con una función analítica de $\theta$, y por inversión del coseno cerca de $\pi /2$ es analítica en $s$ cerca de cero. Como $q$ es localmente invertible se concluye la analiticidad de $v$ cerca de $\rho$.

La convexidad implica $v'(\rho ) = c$. Si $v$ fuera afín en un entorno, la fórmula (7) con la dirección constante $c$ y (6) contradirían la sección 3. Por analiticidad tampoco puede tener un subintervalo afín dentro del entorno conexo. El primer término no lineal en $\rho$ tiene orden par $k$ y coeficiente positivo. Los ceros de $v''$ son aislados.

### 11.4. El intervalo óptimo y el resto de orden superior

Se aplica el argumento de soporte de la sección 8, usando (11) y la continuidad analítica. Sólo se requiere unicidad local y global del minimizador de la forma en $\rho$ y crecimiento estricto de $v$ cerca de $\rho$. Para $d$ pequeño fijo y $\beta$ positivo pequeño queda

$$
L_c(\beta)=\min_{|s|\le d}\int_s^{s+\beta} F(z)\,dz,
\qquad F(z)=v(q_z)-c q_z .
$$

$F$ decrece estrictamente hasta cero y crece estrictamente después, y vale $g(c)$ en cero. El mínimo se alcanza en un único $s$ en $(-\beta ,0)$ que satisface $F(s+\beta )=F(s)$. La expansión de $F$ es

$$
F(z)=g(c)+A z^k+O(z^{k+1}),\qquad
A=\frac{v^{(k)}(\rho)\chi^k}{k!}>0.
$$

Escribimos $s = \beta (y-1/2)$. Dividimos la ecuación de los extremos por $\beta ^{k}$. La extensión analítica en $\beta = 0$ es $A[(y+1/2)^{k}-(y-1/2)^{k}]$. Su raíz en $y = 0$ es simple. El teorema de la función implícita da una solución analítica $y(\beta )$, única cerca de cero. Por simetría $y(-\beta ) = -y(\beta )$. En particular el centro $\beta y(\beta )$ del intervalo es par y de orden $\beta ^{2}$.

La integral óptima, prolongada con orientación para $\beta$ negativo, es una función analítica impar. Su término más allá del lineal se obtiene integrando $Az^{k}$ en el intervalo centrado en cero, lo que da (9). Esta continuación analítica de la rama positiva no coincide en general con la presión física a parámetro negativo de la sección 5.

## 12. Exclusión de los ceros de curvatura bajo la misma hipótesis

Se puede descartar la alternativa $k \ge 4$ de la sección 11 sin reforzar (C1). El argumento combina la inclinación de los equilibrios con la ganancia de una trayectoria en un corredor. En particular la salvedad sobre los puntos aislados de la sección anterior se elimina.

**Teorema principal condicional.** Bajo la sola condición (C1) en el equilibrio de densidad determinista $\rho$ que minimiza para la dirección interior $c$,

$$
\boxed{\begin{aligned}
v'(\rho)&=c,\qquad v''(\rho)>0,\qquad \chi(\rho)>0,\\
L_c(\beta)&=\beta g(c)+
\frac{v''(\rho)\chi(\rho)^2}{24}\,\beta^3+O(\beta^5).
\end{aligned}} \tag{10a}
$$

### 12.1. La presión inclinada en una ventana del orden del parámetro

Consideremos las leyes $\mu _{s}$ de la sección 11 y un parámetro $b > 0$ pequeño. Por (6), eligiendo el parámetro espacial de modo que la recta de soporte sea horizontal después de inclinar, resulta

$$
P\left(b,-B_{\mu_s}(b)/b\right)=-a_{\mu_s}(b).
$$

En efecto, todos los valores de $L_{x}(b)-xB$ son a lo sumo $-a$ por (6), con igualdad en el contacto y con el valor de $x = 0$ estrictamente menor por la condición de (6). Sustituyendo (7) y (11) tenemos la identidad exacta

$$
r=\frac1b\int_s^{s+b} q_z\,dz
\quad\Longrightarrow\quad
P(b,r)=\int_s^{s+b}v(q_z)\,dz. \tag{12a}
$$

La función $q$ tiene derivada estrictamente negativa cerca de cero. Para $\beta$ pequeño, $b$ igual a $\beta$ o $\beta /2$ y $|r-\rho | \le \beta$, se puede elegir $s$ de módulo $O(\beta )$ para realizar esa media. Esto se sigue del valor intermedio y de una cota inferior positiva para el módulo de la derivada. La expansión de $v$ en $\rho$ con primer término no lineal de grado $k$ da, uniformemente,

$$
0\le P(b,r)-b[v(\rho)+c(r-\rho)]\le C\beta^{k+1}. \tag{13}
$$

El término lineal se integra exactamente porque $r$ es la media sobre el intervalo.

### 12.2. Localización en la medida ponderada

Supongamos $k \ge 4$ y tomemos

$$
\gamma=\beta/2,\qquad t=\beta^{-(k+1)},\qquad
w=B\beta^{-2}\log t ,
$$

con $B$ suficientemente grande. Usamos (1) con $r = \rho$ y elegimos una trayectoria óptima hasta el $n$ resultante. Para un tiempo entero $u$ entre 0 y $t$ o para $u = t$, consideremos la contribución de las trayectorias elegidas que en $u$ pasan por la fila $i$ con $|i-cu| \ge w$. En el tramo inicial usamos la inclinación $\rho +z$ con $z$ igual a $\beta$ por el signo de $i-cu$. En el final dejamos $\rho$.

Al cortar el camino, cada uno de sus premios queda acotado por el óptimo de su tramo entre los extremos fijados. Por independencia de las dos losas y por la cota de tiempo finito por la presión, la contribución a la esperanza de $\exp(\gamma (H(t,n)+\rho n))$ para esa pareja $(u,i)$ es a lo sumo

$$
\begin{aligned}
&\exp\{uP(\gamma,\rho+z)+(t-u)P(\gamma,\rho)-\gamma zi\}\\
&\quad\le\exp\{tP(\gamma,\rho)+Ct\beta^{k+1}-\gamma\beta w\}
=\exp\{tP(\gamma,\rho)+C\}\, t^{-B/2}.
\end{aligned}
$$

La desigualdad usa (13) dos veces. Hay sólo $O(t^{2})$ parejas porque $n \le Dt$. Para $B$ grande la suma descartada es menor que la mitad de (1). Los caminos restantes están durante todo el tiempo en el corredor de anchura $2w$ alrededor de la recta de pendiente $c$, por monotonía entre puntos de la malla. Es crucial que la localización es para la esperanza ponderada que se quiere aumentar.

### 12.3. Contradicción por aumento de intensidad

Aplicamos la misma comparación de la sección 3 dentro de este único corredor. El costo de seleccionar un destino en (1) es $O(\log t)$ en el logaritmo. Con una intensidad adicional proporcional a $\beta /w$ se obtiene

$$
t[P(\beta,\rho)-2P(\beta/2,\rho)]
\ge a\,\frac{\beta^2 t}{w}-C'\log t
=\frac{a}{B}\frac{\beta^{3-k}}{\log t}-C'\log t .
$$

Si $k \ge 4$, el miembro derecho diverge. En cambio, (13) acota el miembro izquierdo por $C$, pues la definición de $t$ cancela exactamente el factor $\beta ^{k+1}$. La contradicción obliga a $k = 2$. Sustituyendo en (9) se obtiene (10a). El argumento también se aplica a las pendientes vecinas de la familia inclinada.

### 12.4. Consecuencia a tiempo finito

En particular, por (12a) y la expansión de $v$ en una ventana proporcional al parámetro,

$$
P(\beta,\rho)\le\beta v(\rho)+C\beta^3 .
$$

Por superaditividad del logaritmo del momento de $W$, esta cota se aplica antes de tomar el límite temporal. Para $n = \lfloor ct\rfloor$ se sigue, ajustando una constante por redondeo,

$$
\mathbb P\{H(t,n)\ge tg(c)+|\rho|+z t^{1/3}\}
\le \exp(-a z^{3/2}),
\quad 0\le z\le a' t^{2/3}.
$$

Basta elegir $\beta$ proporcional a $\sqrt z\, t^{-1/3}$. Es una cota superior condicional. La expansión de la presión por sí sola no controla a precisión de orden uno la transformada centrada cuando $\beta$ es comparable con $t^{-1/3}$.

## 13. Para la cota superior bastan momentos espaciales de Bernstein y regularidad de la corriente

Esta es una ruta independiente a la cota superior cúbica. No requiere (E) ni controlar los cumulantes conjuntos. Supongamos que en un intervalo de pendientes alrededor de $\rho$ existen equilibrios deterministas $\mu _{r}$, la derivada de $v$ es Lipschitz y las sumas espaciales centradas satisfacen uniformemente

$$
\log\mathbb E_{\mu_r}
\exp\{\lambda(h_i-h_j+r(i-j))\}\le C\lambda^2 |i-j|,
\qquad |\lambda|\le\lambda_0. \tag{B}
$$

Para $c = v'(\rho )$ interior, se obtiene

$$
0\le\Delta_c(\beta)\le P(\beta,\rho)-\beta v(\rho)\le C'\beta^3 .
$$

La primera parte de la prueba da localización de los saltos de la martingala de la sección 2. La segunda usa dos copias separadas espacialmente para mejorar esa localización. La última lleva la cota de probabilidad a la presión.

### 13.1. Martingalas desde dos extremos

Sea $M_{s}^{x}(r)$ la martingala de la sección 2 para el extremo $x$, anclando la altura inicial de equilibrio en $x$. Acoplamos todos los extremos por los mismos relojes. Para cada $s$ fijo la diferencia de dos martingalas es la esperanza sobre el perfil de equilibrio de la diferencia de alturas finales menos la diferencia inicial. Por estacionariedad, Jensen y Cauchy–Schwarz, para $k = |x-y|$ positivo,

$$
\log\mathbb E\exp\{\lambda(M_s^x-M_s^y)\}\le C'\lambda^2 k,\quad
|\lambda|\le\lambda_0/2 .
$$

En particular la diferencia tiene norma en $L^{1}$ $O(\sqrt k)$ y una cola de Bernstein con escala de varianza $k$.

Fijemos $T$ grande y escribamos $L = \log T$. Supongamos que para cada $s \le T$, cada $x$ y todas las pendientes de un intervalo se tiene

$$
\mathbb P(|M_s^x(r)|>R)\le T^{-N},\qquad
R\ge T^{1/3}(NL)^{2/3},\qquad R=o(T).
$$

Aquí $N$ es grande y puede ser de orden $\log \log T$. La probabilidad se acota por separado para cada $s$. Elegimos $d = K\sqrt {TR}$, $h = \kappa d/T$ con $\kappa$ pequeño y $K$ grande. Trabajamos en el intervalo interior donde $r$ y $r\pm h$ son admisibles.

### 13.2. Localización de la respuesta

Sea $m = x-i$, $u = sv'(r)$, y sea $A(i)$ el premio del camino desde la fila $i$ hasta el extremo $x$ en la losa de longitud $s$. Fuera de un evento de probabilidad $\le 3T^{-N}$ más una cola exponencial, los tres valores de las martingalas en $r$ y $r\pm h$ tienen módulo $\le R$ y el soporte tiene desplazamientos hasta $3T$. Comparando con los dos perfiles lineales vecinos y usando la cota de Lipschitz de $v'$ se obtiene

$$
A(i)+rm\le sv(r)+R+CTh^2-h|m-u|
\le sv(r)-\tfrac34h|m-u|\quad (|m-u|\ge d).
$$

Se eligen $\kappa$ y después $K$ para que $R$ y $CTh^{2}$ sean cada uno $\le hd/8$.

Para el perfil independiente de ley $\mu _{r}$, centramos su ruido en la fila de desplazamiento $m_{0}$ más cercano a $u$. Ponemos

$$
Z_m=h_{x-m}-h_{x-m_0}-r(m-m_0).
$$

Este cambio de ancla no altera el promedio del máximo una vez añadido $rm$. Por (B), salvo un evento en el perfil de probabilidad $\le T^{-4N}$, simultáneamente para todos los enteros $0 \le m \le 3T+1$,

$$
|Z_m|+f(\eta_{x-m})\le
\tfrac1{16}h\max(d,|m-u|).
$$

En efecto, el exponente de Bernstein para $Z$ es al menos una constante por $h^{2}d$ y para $f$ es al menos una constante por $hd$. Aumentando $K$ se tiene $h^{2}d \ge C_{0}NL$ para $C_{0}$ arbitrario. El costo en primera media del máximo de los errores en el evento malo es despreciable por Cauchy–Schwarz y (B).

El máximo determinista de $A(i)+rm$ tiene que ser al menos $sv(r)-hd/3$. De otro modo, en los sitios cercanos al añadir $Z$ quedaría a lo sumo $sv(r)-hd/3+hd/16$ y en los lejanos se tiene la cota anterior. Promediar contradiría $V \ge sv(r)-R$. El máximo determinista se alcanza en la zona cercana. En el buen evento del perfil ese competidor sigue superando a cualquier sitio lejano incluso si se inserta allí una marca. En la representación hacia adelante la inserción sólo aumenta la altura de ese sitio en $f(\eta _{i})$.

Se concluye, usando la suma exacta de la sección 2 en el evento malo de los relojes, que para cada $s \le T$

$$
\mathbb E\sum_{|x-i-sv'(r)|\ge d}p_i(A_s^x)\le C T^{-N}.
\tag{14}
$$

En el evento bueno de los relojes basta sumar las esperanzas de $f$ restringidas al mal evento del perfil sobre a lo sumo $3T+1$ filas.

### 13.3. Remuestreo y mejora de la escala

Para $Y = M_{t}^{x}(r)$, $t \le T$, la diferencia al añadir una marca en tiempo inverso $s$ en la fila $i$ es no negativa. Su esperanza condicional dados los relojes anteriores en la exploración inversa es $p_i(A_s^x)$. En efecto, desde cualquier vector inicial la esperanza del valor $V$ tras las restantes $t-s$ unidades aumenta exactamente $j(t-s)$, por la suma constante de la sección 2. Esta contribución se cancela entre ambos procesos.

Reemplazamos los relojes fuera del tubo $|x-i-sv'(r)| < d$ por relojes privados independientes y llamamos al resultado $\widetilde Y$. Por (14),

$$
\mathbb E|Y-\widetilde Y|\le 2CT^{1-N}.
$$

Para justificar la desigualdad se asignan etiquetas uniformes independientes a los puntos originales y a los privados. $A$ medida que el umbral sube de cero a uno se quitan los originales y se insertan los privados de etiquetas inferiores al umbral. La ley intermedia sigue siendo Poisson de tasa uno. Por Mecke y monotonía, la esperanza de la suma de variaciones absolutas es dos veces la integral de la esperanza de la diferencia por inserción en la región reemplazada. Se comienza en cajas finitas y se pasa al límite por el cono finito de dependencia y Fatou.

Tomemos $y = x+\lceil 3d\rceil$ y hagamos el mismo reemplazo con otra copia privada. Los tubos son disjuntos, luego las dos variables reemplazadas son iid y centradas. La norma en $L^{1}$ de su diferencia es $O(\sqrt d)$ por comparación con las originales. Por Jensen lo mismo vale para cada una. Si $b = C_{1}\sqrt {dNL}$ con $C_{1}$ grande, la probabilidad de que la segunda tenga módulo $\le b$ es al menos $1/2$. Por independencia, desigualdad triangular y Markov,

$$
\mathbb P(|M_t^x|>2b)
\le 2\mathbb P(|M_t^x-M_t^y|>b/2)+O(T^{1-N}/b)
\le T^{-(N-4)}.
$$

La última desigualdad usa Bernstein para la diferencia original. Las constantes pueden elegirse uniformemente porque $d$ es mucho mayor que $NL$.

### 13.4. Iteración

Fijamos $N_{*}$ grande, $J = \lceil \log_{4} L\rceil$ y $N_{j} = N_{*}+4(J-j)$. La concentración de la sección 2 en ambos signos para la martingala permite comenzar con $R_{0} = C\sqrt {TN_{0}L}$. Iteramos

$$
d_j=K\sqrt{TR_j},\qquad
R_{j+1}=C_2(TR_j)^{1/4}(N_j L)^{1/2}.
$$

La recurrencia preserva las cotas que permiten aplicar el paso anterior y el margen perdido en pendientes es $O(J\sqrt {R_{0}/T})$, que tiende a cero. En detalle,

$$
T^{1/3}(N_j L)^{2/3}\le R_j\le R_0,\qquad U_j=\frac{R_j}{T^{1/3}L^{2/3}},\qquad
U_{j+1}=C_2 U_j^{1/4}\sqrt{N_j}.
$$

Como $4^{J}$ es al menos $L$, la contribución inicial al logaritmo de $U$ al final de la iteración queda acotada. La suma geométrica ponderada de los logaritmos de los $N_{j}$ también está acotada. En particular

$$
\mathbb P\{W_T(\rho)-Tv(\rho)>C_{N_*}T^{1/3}(\log T)^{2/3}\}
\le T^{-N_*}.
$$

### 13.5. De la cola a la presión sin perder logaritmos

Sea $X_{t}$ la parte positiva de $W_{t}(\rho )-tv(\rho )$. Para $t$ diádico $\ge 2$ y $b$ pequeño probamos por inducción

$$
b_t=b\left(\frac{\log t}{t}\right)^{1/3},\qquad
\mathbb E e^{b_t X_t}\le t .
$$

Cortamos en $t/2$. $X_{t}$ está acotada por $X$ de la primera mitad de la exploración más el máximo de las copias trasladadas de $X$ de la segunda mitad sobre las $D+1$ posiciones accesibles de la primera. Elegimos $q = 1.1$. El cociente de los parámetros satisface

$$
q b_t/b_{t/2}\longrightarrow q\,2^{-1/3}<1 .
$$

La unión condicional en las copias de la segunda mitad y Hölder para el producto de la primera exponencial por $D+1$ dan

$$
\begin{aligned}
\mathbb E e^{q b_t X_t}
&\le \mathbb E e^{q b_t X_{t/2}}\,
\mathbb E[(D+1)e^{q b_t X_{t/2}}]\le C t^3 .
\end{aligned}
$$

Aquí $D$ en el segundo factor procede de la misma mitad que $X$. Se usó que cada norma de orden fijo de $D+1$ es $O(t)$. En el evento bueno de la iteración la exponencial a parámetro $b_{t}$ es $\le \sqrt t$ eligiendo $b$ pequeño. El resto aporta a lo sumo

$$
(Ct^3)^{1/q}t^{-N_*(1-1/q)} .
$$

Tomando $N_{*} = 100$ se cierra para $t$ grande. Se reduce $b$ para los tiempos iniciales finitos.

Finalmente, la suma de (1) a parámetro $\beta$, antes de elegir $n$, se acota por $(Dt+1)$ veces el momento de $W$ más la cola $\exp(-t)$. Por submultiplicatividad y la inducción,

$$
P(\beta,\rho)-\beta v(\rho)\le C\log(t)/t\qquad (0<\beta\le b_t).
$$

Tomamos un diádico $t$ comparable con $\beta ^{-3} \log(1/\beta )$, con constante suficientemente pequeña para cumplir $\beta \le b_{t}$. Esto prueba la cota cúbica. La misma optimización exponencial que al final de la sección 12 da la cola superior de exponente $3/2$ para la semilla.

## 14. Estado del problema

Las secciones 1 a 3 y 5 dan resultados sin condiciones de regularidad espacial adicionales. La sección 4 necesita curvatura local. La sección 6 es una identidad bajo la condición explícita sobre la presión temporal. Las secciones 7 a 12 reducen la expansión exacta a (C1) en un único equilibrio. La sección 13 ofrece un objetivo intermedio con (B) y regularidad de $v$, sin recurrir al desarrollo de cumulantes.

La primera estimación por verificar en el modelo es un control cuantitativo de las sumas de gradientes en el equilibrio construido por promedio temporal. El primer momento finito y el hecho de que el equilibrio sea función de los relojes pasados no implican (B) ni (C1). Aun verificando (C1), para obtener Tracy–Widom quedaría controlar el paso de la presión a la transformada centrada a tiempo finito en la ventana crítica.
