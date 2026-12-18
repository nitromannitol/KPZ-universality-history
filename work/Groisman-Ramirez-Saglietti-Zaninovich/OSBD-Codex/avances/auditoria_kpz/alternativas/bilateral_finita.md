# Una representación bilateral de la hoja en una ventana finita

## 1. La información que necesita el remuestreo

Sea $S(x,y)=R(x,0;y,1)$ la hoja de Airy con parábola. Fijemos una lista finita determinista de orígenes $a$ a ambos lados de cero, incluido el cero, y una ventana compacta $[l,r]$, $l<r$. La base puede ser cualquier origen de una lista dada por traslación común. Escribimos $H=S(0,\cdot)$, $M_a=S(a,\cdot)-H$. Definimos $y_a=l$ si $a>0$ y $y_a=r$ si $a<0$. En estos casos el recorrido de $y_a$ hasta $y$ se denota por $[y_a,y]_{\rm rec}$, incluyendo ambas puntas.

**Teorema.** Las curvas $S(a,\cdot)$ en la ventana admiten una realización conjunta con un ensamble parabólico de Airy $\mathcal A$ de primera línea $H$ y datos auxiliares $(c_a,K_a)_{a\ne0}$, donde $c_a$ es real y $K_a$ es un compacto de $[l,r]\times[-\infty,+\infty]$ acotado superiormente en altura. Se tiene simultáneamente
$$
        M_a(y)=\max\left(c_a,\
                \sup_{\substack{(u,b)\in K_a\\
                                 u\in [y_a,y]_{\rm rec}}}
                                       (b-H(u))\right),
                 \qquad c_a=M_a(y_a).
                 \tag{Bilateral local}
$$
Para $a=0$ se toma $M_a=0$. Se usa el valor $-\infty$ para un supremo vacío. Las marcas $K_a$ se pueden tomar cerradas hacia abajo. En particular las consultas incluyen sus niveles absolutos.


Condicionalmente a todas las líneas a partir de la segunda, la primera fuera de $(l,r)$ y los datos auxiliares, $H$ en $[l,r]$ sigue teniendo ley de puente de varianza dos entre sus extremos condicionado a mantenerse estrictamente sobre $\mathcal A_2$. Esto implica la misma conclusión, con independencia entre ventanas dadas esas fronteras, si se revela además la primera línea fuera de una unión finita de intervalos deterministas abiertos con cierres disjuntos dentro de $[l,r]$. Ésta es la propiedad de Gibbs en presencia de los datos adicionales.

Se conserva exactamente el máximo al propagar desde cualquiera de los dos extremos. No afirmamos que los datos $K_a$ sean funciones del ensamble límite. Se trata de un acoplamiento, y sólo se exige la propiedad condicional indicada. Tampoco se afirma que valga para una lista elegida mirando la muestra.

La motivación es sustituir el uso de la representación bilateral global de [Dauvergne y Virág v4, teorema 14.2](https://arxiv.org/pdf/2104.08210v4#page=108) en [N340 §7](../lecturas/potencia_matriz.md) y [N348 §5](potencia_campo.md). A la derecha de la base se usará el último salto en las líneas ordenadas. A la izquierda se propaga hasta la base y se necesita recuperar la acción de una entrada arbitraria. Para ello se usará una identidad de menores, seguida de la ley de la información terminal de la transformación de Robinson–Schensted.


## 2. Menores de una matriz de pasos

Sean $f_1,\ldots,f_n$ funciones continuas en $[0,T]$, nulas en cero. La trayectoria de índice inicial $b$ y final $i\le b$ recorre las filas en orden decreciente de índices, sumando sus incrementos. Los saltos consecutivos pueden coincidir. Denotamos el máximo de esas sumas hasta $t$ por $L_{ib}(t)$ y las líneas ordenadas de $f$ por $W=Wf$ en la convención de [Dauvergne, Ortmann y Virág v7, DOV, §4](https://arxiv.org/pdf/1812.00309v7#page=22). Las de la lista truncada $f_1,\ldots,f_b$ se escriben $W^{[b]}$.

Fijado $\beta>0$ sea $Q$ la matriz triangular superior
$$
 \begin{aligned}
  Q(t)&=\operatorname{diag}(e^{\beta f_i(t)})\,U(t),\\
  U(0)&=I,\qquad
  U'_{i,\bullet}(t)=e^{\beta(f_{i+1}(t)-f_i(t))} U_{i+1,\bullet}(t)
                                         \quad(i<n),\\
  U'_{n,\bullet}(t)&=0 .
 \end{aligned}
$$
Para una lista estrictamente creciente de columnas $B=(b_1,\ldots,b_j)$ sea $D_B$ el menor en las primeras $j$ filas y esas columnas. Ponemos $D_\varnothing=1$ y $D_j=D_{(n-j+1,\ldots,n)}$ para $0\le j\le n$.


**Lema de los menores.** Todos los $D_B(t)$ son estrictamente positivos para $t>0$. En todo compacto de $0<t\le T$ se tiene convergencia uniforme
$$
                  \beta^{-1}\log D_B(t)\longrightarrow d_B(t)
                               \qquad(\beta\to\infty).
$$
El límite es continuo. Para una lista consecutiva $B=(b-j+1,\ldots,b)$ vale
$$
                    d_B(t)=\sum_{i=1}^j W_i^{[b]}(t).
                    \tag{Consecutivos}
$$
En particular $d_{(b)}(t)=L_{1b}(t)$.

Para probarlo, consideremos en $U$ cualquier menor de filas estrictamente crecientes $I$ y las columnas $B$. Al derivarlo, cada fila $i\in I$ se puede reemplazar por $i+1$ si $i<n$ y $i+1\notin I$, con el factor positivo de la ecuación anterior. En caso de repetición el determinante se anula. El dato inicial del menor es $\mathbf1_{\{I=B\}}$. La integración repetida desde $I=(1,\ldots,j)$ termina en un número finito de pasos, pues cada sustitución aumenta la suma de los índices. Hay al menos una cadena hasta $B$, por ejemplo moviendo primero el índice mayor hasta su sitio y luego los restantes en orden decreciente. No aparece ningún signo negativo en las cadenas que contribuyen.


Leyendo la cadena en sentido inverso se obtienen $j$ caminos de las posiciones $B$ a $(1,\ldots,j)$, sin coincidencias de fila, que se mueven de uno en uno en tiempos estrictamente crecientes. El producto de los factores de la integral, con las exponenciales finales de $Q$, es la exponencial de $\beta$ por la suma de los premios, pues en cada salto de $i+1$ a $i$ en $u$ queda $f_{i+1}(u)-f_i(u)$. La integral usa Lebesgue en el simplex abierto de tiempos. Se admite una cadena vacía con integral uno para el menor de $U$.

Para cada cadena, cambiando los tiempos a fracciones de $t$, el premio es continuo en $t$ y en el simplex compacto de fracciones ordenadas. El logaritmo normalizado de la integral tiende al máximo sobre ese compacto, uniformemente lejos de cero. En efecto, el factor jacobiano es una potencia fija de $t$. Para el minorante, dada una precisión, la continuidad uniforme da una bola de radio fijo alrededor de cualquier máximo en la que se pierde a lo sumo esa precisión. Su intersección con el simplex tiene volumen acotado inferiormente por una constante positiva, por compacidad y soporte pleno. La suma finita da el máximo entre cadenas.

Para las columnas consecutivas, el máximo es el paso múltiple desde $j$ copias de $(0,b)$ hasta $j$ copias de $(t,1)$ de DOV. Para verlo, las filas al comienzo del intervalo abierto deben ser a lo sumo $b-j+1,\ldots,b$ y al final al menos $1,\ldots,j$. Se realizan las transiciones iniciales y finales de longitud temporal cero. Cualquier movimiento simultáneo entre dos configuraciones estrictamente ordenadas de filas puede desdoblarse moviendo primero la trayectoria superior y luego las siguientes, en orden. Se aproximan los saltos coincidentes en un mismo simplex cerrado. Recíprocamente una cadena con tiempos interiores distintos da caminos admisibles, usando saltos instantáneos en los extremos. Por [DOV, proposición 4.1 y lema 5.1](https://arxiv.org/pdf/1812.00309v7#page=26), el valor es (Consecutivos).


**Recuperación de todos los menores terminales.** Para $a<b<c$ y un conjunto de otras columnas $I$, con subíndices reordenados de menor a mayor, vale
$$
     D_{Iac}D_{Ib}=D_{Iab}D_{Ic}+D_{Ibc}D_{Ia}.
             \tag{Bandera}
$$
En las primeras $|I|+2$ filas, al tomar cociente por las columnas de $I$, el determinante mayor es una forma alternada de dos variables y el menor es una forma lineal sobre el mismo espacio de dimensión dos. La identidad es la relación entre tres vectores en el plano aplicada a la forma lineal. Al poner primero $I$ los signos que se introducen en los dos factores multiplicados son comunes a los tres términos, ya que cada columna $a,b,c$ aparece exactamente una vez. Las columnas comunes son independientes por la positividad ya probada.

Para una lista de longitud $j$ no consecutiva tomamos $a,c$ como sus extremos y $b$ un hueco. La fórmula da $D_{Iac}$ por sumas, productos y cocientes positivos de menores de tamaño inferior o de tamaño $j$ y menor diámetro. Tomando logaritmos normalizados se reemplaza la suma por el máximo. Por inducción, todos los $d_B(T)$ son funciones continuas de la familia triangular
$$
                   \mathcal P(T)=
              (W_i^{[b]}(T):1\le i\le b\le n).
                    \tag{Patrón}
$$
Se evita recuperar un término pequeño como resta de dos particiones.

## 3. Propagación desde el extremo derecho

Fijemos $p\in\mathbb R^n$ y sea $P$ el vector columna con $P_b=e^{\beta p_b}$. Definimos $N_j$ sustituyendo, en $D_j$, la primera columna elegida por $QP$ restringida a esas filas. Entonces
$$
         N_j=\sum_{b\le n-j+1}e^{\beta p_b}D_{(b,n-j+2,\ldots,n)} .
$$


En particular el cociente $R_j^\beta=N_j/D_j$ es positivo para $t>0$. Para $j<n$ se cumple
$$
          (R_j^\beta)'(t)
                =-\frac{N_{j+1}(t)D_{j-1}(t)}{D_j(t)^2},
                      \qquad R_n^\beta=P_1 .
                  \tag{Derivada de bandera}
$$
Aunque $f$ sea sólo continua, el cociente cancela exactamente los factores de fila y se puede derivar en $U$. Escribamos una tilde al calcular los menores en $U$ en vez de $Q$. En cada derivada de un menor de las primeras $j$ filas sólo contribuye la sustitución de la última fila por la siguiente, denotada por un asterisco, con coeficiente $e^{\beta(f_{j+1}-f_j)}$.

Sean $C$ las $j-1$ columnas finales de $U$, $v=UP$ y $b$ la columna de índice $n-j+1$. En $v,b$ se eliminan sus $j-1$ primeras entradas sumando combinaciones de $C$. Esto es posible porque $\widetilde D_{j-1}>0$. Para $j=1$ se dejan intactas. En las nuevas columnas se lee directamente
$$
 \begin{aligned}
   \widetilde N_j^*\widetilde D_j-
                 \widetilde N_j\widetilde D_j^*
      &=\widetilde D_{j-1}^2(v_{j+1}b_j-v_j b_{j+1})\\
      &=-\widetilde D_{j-1}\widetilde N_{j+1}.
 \end{aligned}
$$
En efecto el menor mayor usa las columnas $v,b,C$ en ese orden. Al retornar a $Q$, los factores de fila en el cociente de (Derivada de bandera) producen justo $e^{\beta(f_{j+1}-f_j)}$.


Tomemos $m_j(t)=\lim_{\beta\to\infty}\beta^{-1}\log R_j^\beta(t)$. Estos límites son uniformes en compactos de $0<t\le T$ por §2 y la expansión de $N_j$. Para cada $t<T$ integramos (Derivada de bandera) desde $t$ hasta $T$, de modo que a $R_j^\beta(T)$ se **suma** una integral positiva. Al tomar logaritmos normalizados y usar (Consecutivos) para $D_j$ resulta
$$
 \begin{aligned}
       m_n(t)&=p_1,\\
       m_j(t)&=\max\left(m_j(T),\
              \sup_{t\le u\le T}\{m_{j+1}(u)+W_{j+1}(u)-W_j(u)\}\right)
                                          &&(1\le j<n),\\
       m_1(t)&=\max_{1\le b\le n}\{p_b+L_{1b}(t)\}-W_1(t).
 \end{aligned}
 \tag{Lectura inversa}
$$
La fórmula intermedia se extiende a $t=T$ por continuidad desde la izquierda. Cada $m_j(T)$ es función de $p,\mathcal P(T)$ por (Bandera). En particular $m_2$ en cualquier $[t_0,T]$, $t_0>0$, se recupera de esas marcas terminales y de las curvas $W_2,\ldots,W_n$ en el mismo intervalo. Para $n\ge2$, el segundo renglón con $j=1$ da el máximo corrido de derecha a izquierda con obstáculo $m_2+W_2$ y curva libre $W_1$.


## 4. Qué revela el patrón terminal

Tomemos ahora $f$ compuesto por $n$ movimientos brownianos estándar independientes. En la ley condicional de $\mathcal P(T)$ **dado todo el camino** $W|_{[0,T]}$, la fila superior de longitud $n$ es $W(T)$ y las restantes tienen ley uniforme respecto de Lebesgue en el politopo
$$
       x_i^{[b+1]}\ge x_i^{[b]}\ge x_{i+1}^{[b+1]}
                   \qquad(1\le i\le b<n).
               \tag{Patrón condicional}
$$
En particular la ley sólo depende de $W(T)$. Detallamos la deducción para que no baste una identidad de distribuciones a tiempo fijo.

Sean $n$ procesos de Poisson independientes de tasa $\epsilon^{-2}$ en $[0,T]$. Dada la lista de tiempos de su reunión, la palabra de índices en orden cronológico tiene letras independientes uniformes en $\{1,\ldots,n\}$. Escribimos $N_i(t)$ para sus conteos. El orden de las letras es el de las líneas, con $1$ arriba. Usamos [O'Connell, *A path-transformation for random walks and the Robinson–Schensted correspondence*, v3, (3)–(6) y teorema 3.1](https://arxiv.org/pdf/math/0203177v3#page=10) para la inserción por columnas. Las longitudes de las filas de la forma después de cada prefijo son los valores, **en orden inverso**, de $G^{(n)}$ de los conteos. Los tiempos de las letras sólo reparametrizan los mínimos y máximos.


La restricción del cuadro de inserción a las letras $\le b$ da el cuadro de la subpalabra correspondiente. En efecto, al insertar por columnas una letra, se desplaza hacia la siguiente columna la primera entrada mayor o igual. Una vez que la entrada que se inserta es mayor que $b$ ya no se modifica ninguna entrada $\le b$. Hasta ese instante se efectúan las mismas operaciones que en la tabla restringida, y la primera sustitución de una entrada mayor que $b$ termina la inserción en la restricción. Por tanto el patrón de formas de todas esas restricciones en $T$ está dado por los $G^{(b)}$ en orden inverso, permitiendo pasos nulos al ignorar letras.

Por [O'Connell v3, §6, (31)](https://arxiv.org/pdf/math/0203177v3#page=20), cada par admisible de tabla de inserción semiestándar y tabla de registro estándar de la misma forma tiene la misma probabilidad a longitud dada. La tabla de registro es exactamente la sucesión de formas. Al fijarla y fijar todos los tiempos, queda una tabla semiestándar uniforme de la forma terminal. La tabla está en biyección con los patrones enteros no negativos entrelazados de esa forma, pues al pasar del alfabeto de $b-1$ letras al de $b$ se añaden las casillas con $b$, una tira horizontal. Las desigualdades entrelazadas dicen precisamente que cada tira añade a lo sumo una casilla por columna.


Los procesos $\epsilon N_i(t)-t/\epsilon$ convergen conjuntamente a los brownianos independientes por el principio de invariancia para Poisson. También se obtiene directamente por el límite de los incrementos independientes y la cota de cuarto momento de un incremento centrado en longitud $h$, $3h^2+\epsilon^2h$. En efecto, Doob en tramos de longitud $h$ y unión sobre $O(1+T/h)$ tramos dan tensión con límites continuos al enviar primero $\epsilon$ a cero y después $h$ a cero. Para la convergencia finito-dimensional basta desarrollar el exponente característico de Poisson hasta segundo orden.

Cada operación (3)–(4) de O'Connell, escrita en tiempo continuo, es Lipschitz en norma uniforme, homogénea a factor positivo y conmuta con sumar una función común nula en cero. Lo mismo vale para su composición a $n$ fijo. Al pasar al límite, $G^{(b)}$ en orden inverso da precisamente $W^{[b]}$ por la comprobación de los barridos de [N361 §2](trasladar_hoja.md). Se obtiene así convergencia conjunta del camino de la forma reescalada y de todos los patrones reescalados, restando $T/\epsilon$ en cada entrada terminal tras multiplicar por $\epsilon$.

A lo largo de cualquier sucesión de filas terminales reescaladas que converge a una fila estrictamente decreciente, la uniforme en los patrones enteros reescalados converge a la uniforme de (Patrón condicional). La malla de todas las coordenadas libres tiene paso $\epsilon$ y la misma traslación $-T/\epsilon$. La no negatividad original es automática por entrelazado con la fila superior. Los politopos permanecen en una caja fija y el de la fila límite tiene interior no vacío, tomando sucesivamente valores intermedios estrictos. Los indicadores de los politopos evaluados en puntos de malla que se aproximan a un punto fuera de las finitísimas caras límite convergen al indicador límite. Integrar en cubos de malla da la afirmación por convergencia dominada, también para cualquier test continuo acotado.


Apliquemos la identidad discreta a un test continuo acotado del camino de formas y otro del patrón terminal. Por la convergencia conjunta obtenemos el miembro izquierdo browniano. En el derecho el test de patrón se integra contra la uniforme discreta de la fila terminal. Se puede realizar la convergencia de los caminos de formas casi seguramente en la topología de Skorokhod. Como el límite es continuo, la convergencia es uniforme. La fila terminal límite es estrictamente decreciente casi seguramente por (Orden de Dyson) de N361 §2. La suma de Riemann converge entonces casi seguramente, y basta convergencia dominada para los productos. Una clase monótona da (Patrón condicional).

**Consecuencia para el remuestreo.** Consideremos $0<t_0<T$, y revelemos $W$ hasta $t_0$, las líneas $2,\ldots,n$ entre $t_0$ y $T$ y el punto $W_1(T)$. Por (Orden de Dyson) la ley de $W_1$ en $[t_0,T]$ es la de un puente de varianza uno entre sus extremos, condicionado a mantenerse por encima de $W_2$ estrictamente. Para ver que se incluye todo el pasado basta aplicar esa densidad en $[\eta,T]$ con $0<\eta<t_0$, desintegrar los movimientos libres dados sus extremos en el intervalo de interés y enviar $\eta$ a cero. Los factores de Vandermonde son exteriores y la restricción de orden sobre la curva libre es la indicada. Por (Patrón condicional) se puede añadir $\mathcal P(T)$ a la información revelada, pues su ley condicional dada la trayectoria es función de información ya presente. Se puede también añadir una familia independiente de $f$. No se ha revelado la evolución de ninguna curva tras $T$.


## 5. Los dos sentidos de lectura en última pasada browniana

Sean $B_i$ movimientos brownianos bilaterales independientes de varianza uno, $1\le i\le n$. Aplicamos lo anterior a $f_i=B_i|_{[0,T]}$ con
$$
           \bar a=2a n^{-1/3},\qquad
           \hat y=1+2y n^{-1/3},\qquad
                 t_0=\hat l,\quad T=\hat r .
$$
Tomamos $n\ge2$ suficientemente grande a lista y ventana fijas para que $t_0>0$ y $t_0>\bar a$ para todo $a$. Escribimos
$$
 \begin{aligned}
    \mathcal A_i^n(y)&=n^{1/6}\big(W_i(\hat y)-2\sqrt n-2y n^{1/6}\big),\\
      S_n(a,y)&=n^{1/6}\big(B[(\bar a,n)\to(\hat y,1)]
                                   -2\sqrt n-2(y-a)n^{1/6}\big),\\
      H^n(y)&=S_n(0,y)=\mathcal A_1^n(y),\qquad
        M_a^n(y)=S_n(a,y)-H^n(y).
 \end{aligned}
$$
Sea $c_a^n=M_a^n(y_a)$. Para $a\ne0$ vamos a escribir
$$
 M_a^n(y)=\max\left(c_a^n,\ 
            \max_{u\in[y_a,y]_{\rm rec}}(Y_a^n(u)-H^n(u))\right)
                    \tag{Dobles máximos}
$$
con $Y_a^n$ continua y con $c_a^n,Y_a^n$ medibles respecto de la información que permite revelar el final del §4.


**Lado positivo.** Por [DOV, proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23), en el paso de una sola trayectoria entre los índices extremos podemos usar las curvas $W$ desde $\bar a$. El dato $c_a^n$ se lee antes o en $t_0$. Por el último salto de la línea dos a la uno podemos tomar
$$
 Y_a^n(u)=n^{1/6}\big(W[(\bar a,n)\to(\hat u,2)]
                            -2\sqrt n-2(u-a)n^{1/6}\big).
$$
Si el salto ocurre antes de $t_0$ o en ese instante se obtiene a lo sumo $c_a^n$, que es alcanzable por esa vía. Si ocurre después, al restar la línea uno se cancela el último incremento de ésta y queda el término del máximo en (Dobles máximos). Incluir el instante $t_0$ en ambos máximos es lícito. Para $Y_a^n$ sólo se usaron las líneas inferiores.

**Lado negativo.** Asignamos a cada $a<0$ el vector
$$
                   p_b=B[(\bar a,n)\to (0,b)]\quad (1\le b\le n).
$$
Toda la familia de vectores es independiente de $f$. No se requiere independencia entre los vectores. La composición en cero da el máximo de $p_b+L_{1b}(\hat y)$, con saltos permitidos en cero. Con los $m_j$ del §3 asociados a ese $p$, por (Lectura inversa) se obtiene
$$
 \begin{aligned}
       M_a^n(y)&=n^{1/6}m_1(\hat y)+2a n^{1/3},\\
       Y_a^n(u)&=\mathcal A_2^n(u)+n^{1/6}m_2(\hat u)+2a n^{1/3}.
 \end{aligned}
$$


Aquí $c_a^n=n^{1/6}m_1(T)+2a n^{1/3}$ se lee en la información terminal junto con los $p_b$. Ésta y las líneas inferiores bastan para $Y_a^n$.

Definimos los compactos
$$
        K_a^n=\{(u,b):l\le u\le r,\ -\infty\le b\le Y_a^n(u)\}.
$$
Se tiene $b\le S_n(a,u)$ para todos los pares marcados, por (Dobles máximos) en $u$. La ley de $H^n$ dada
$$
 \mathcal E^n=\left(H^n(l),H^n(r),
        (\mathcal A_i^n|_{[l,r]})_{i\ge2},(c_a^n,K_a^n)_{a\ne0}\right)
$$
es la de puente de varianza dos que evita por arriba la segunda línea. En efecto estas variables están en la información admisible del §4 y contienen los parámetros del puente. La parte afín del cambio de escala lleva cuerdas a cuerdas y el factor de varianza es $n^{1/3}\cdot2n^{-1/3}=2$. Para usar siempre el mismo espacio producto se prolonga la lista de curvas desde el índice $n+1$ por funciones nulas.

## 6. Conservación de los máximos y de Gibbs en el límite

Por [DOV v7, teoremas 1.3 y 2.1](https://arxiv.org/pdf/1812.00309v7#page=4), las familias de hojas y de líneas en la ventana convergen separadamente en ley y son por tanto conjuntamente tensas en las topologías uniformes, para las líneas con la topología producto en el índice. Los $c_a^n$ son diferencias de evaluaciones. Los compactos viven en el hiperespacio de compactos no vacíos de un mismo compacto métrico, usando $\arctan b$ en la altura y distancia de Hausdorff.


Este hiperespacio es compacto, por ejemplo extrayendo un límite uniforme de las funciones distancia, de Lipschitz uno. El conjunto de ceros del límite es no vacío por extracción de puntos en los compactos y su función distancia es el límite por extracción de puntos más próximos.

Extraemos una subsucesión con convergencia en ley de todo el conjunto de datos y realizamos la convergencia casi seguramente. El límite tiene las marginales requeridas. La igualdad $H=\mathcal A_1$ y las identidades de los $c_a$ se conservan por continuidad. Veamos que (Bilateral local) se conserva incluso si la frontera superior de un compacto tiene un pico aislado.

Trabajemos en cualquier muestra con las convergencias y las identidades finitas. Cada límite $K_a$ está cerrado hacia abajo, pues se pueden bajar las alturas de los pares aproximantes, y contiene la base de altura $-\infty$. Si $(u,b)\in K_a$, se aproxima con $(u_n,b_n)\in K_a^n$. Por $b_n\le S_n(a,u_n)$ y convergencia uniforme vale $b\le S(a,u)$, incluyendo así la cota superior uniforme en $u$. La monotonía en el sentido de lectura de $M_a$ se hereda de (Dobles máximos). Por tanto todo término en el máximo de (Bilateral local) es a lo sumo $M_a(y)$.


Cuando $M_a(y)>c_a$, para todo $n$ grande el máximo se alcanza en un $u_n$ del tramo cerrado con
$$
            (u_n,M_a^n(y)+H^n(u_n))\in K_a^n.
$$
Todo límite de una subsucesión convergente de estos pares da la igualdad en el máximo límite, por continuidad uniforme y compacidad del tramo. Si $M_a(y)=c_a$ alcanza la constante. Este argumento determinista sirve para todos los $y$ en la misma muestra.

**Desintegración del límite.** Consideremos el núcleo de puente $Q$ como función de sus dos extremos $x,z$ y de la segunda curva $g$ continua. Es débilmente continuo en los datos con $x>g(l)$ y $z>g(r)$. En efecto se usa un mismo puente centrado añadiendo en cada caso la cuerda. La probabilidad de superar $g$ es positiva por soporte pleno. Para esto último se elige una curva continua estrictamente superior con esos extremos y se aproxima poligonalmente. En una partición suficientemente fina, alcanzar vecindades de los niveles prescritos en todos los vértices interiores tiene probabilidad positiva por densidad gaussiana. Las desviaciones de los puentes de las piezas, independientes dados esos valores, tienen simultáneamente probabilidad positiva de norma uniforme pequeña por escala de puente.


Descompongamos el puente centrado en la función triangular de altura uno en el punto medio multiplicada por el valor gaussiano en ese punto y un residuo independiente, formado por los puentes centrados de las dos mitades. Fijado el residuo, si se toca $g$ sin cruzarla, el punto de contacto es interior y bajar el coeficiente triangular obliga a cruzar. Hay a lo sumo un coeficiente de contacto sin cruce. Al tener densidad condicional, ese suceso es nulo. Numerador y denominador del núcleo convergen por convergencia dominada.

En la identidad
$$
 \mathbb E\big[F(H^n)D(\mathcal E^n)\big]
      =\mathbb E\big[Q_{H^n(l),H^n(r),\mathcal A_2^n}(F)D(\mathcal E^n)\big]
$$
para tests continuos acotados, la separación estricta de los extremos en el ensamble de Airy da el paso al límite. Extendemos por clase monótona. Así $H$ conserva la ley de puente condicionado dados los datos $\mathcal E$ del límite. No se pasó al límite una probabilidad condicional sobre una fibra de marcas fijada de antemano.

Para extender el ensamble a la recta, sorteamos el exterior según la ley canónica condicional dada la restricción de las líneas a $[l,r]$, independientemente del resto dados esos caminos. Los espacios de caminos y de compactos son estándar de Borel. En la ley canónica, el exterior es condicionalmente independiente del interior de la primera curva dados los extremos y las líneas inferiores de la ventana. En efecto, la identidad de puentes sin marcas se obtiene por el mismo paso al límite reteniendo las líneas en cualquier compacto mayor y la primera fuera de $(l,r)$ en ese compacto.


En la aproximación de Dyson se usa entonces (Orden de Dyson) sobre el intervalo mayor sin revelar su patrón, y se agota la recta en la identidad límite. Por lo tanto el núcleo para extender al exterior puede tomarse función sólo de los extremos de $H$ y las líneas inferiores de la ventana. Su adición preserva la identidad con marcas. Por último, si en un puente condicionado se observan los tramos exteriores a varios intervalos disjuntos como en §1, se obtienen puentes independientes en esos intervalos con la restricción de orden correspondiente. Bajo el puente libre son independientes dados los tramos exteriores, y la condición de orden se factoriza con los tramos exteriores fijados. Esto prueba el teorema.

## 7. Uso en la comparación por losas

**Corolario.** En [N340 §§7–10](../lecturas/potencia_matriz.md) y [N348 §§5–7](potencia_campo.md) se puede sustituir la representación de DV 14.2 y el argumento de promedio al infinito por (Bilateral local). El error asignado a los aproximantes de (Corridos) se puede tomar nulo. Se conservan la cuantización y los demás errores.

En efecto, para el pasado de duración $s>0$ se traslada la base $x_{i_*}$ a cero y se divide el espacio por $s^{2/3}$ y las alturas por $s^{1/3}$. Las consultas a todos los orígenes forman una lista finita determinista a cada valor de los parámetros. Incluimos en una ventana determinista el dominio de las mallas, todas las componentes de remuestreo posibles con sus conectores, sus puntas y todos los tramos exteriores entre ellas, con margen a ambos lados. El número de listas puede crecer, pero es finito y el acoplamiento para esa base las sirve a todas.


Para estimar fallos en la ley original se puede completar el pasado dadas las restricciones de la hoja recién construidas, sorteando con su ley condicional, y usar las losas independientes central y futura. **No** se revela ese complemento del pasado al remuestrear. Los descartes por lejanía usan la ley original antes de la reducción. En la integral reducida sólo se necesitan las restricciones y el ensamble, las marcas, los otros datos independientes y las prolongaciones auxiliares del browniano de N340 §8.3. En particular las variables $b_i$ que se reconstruyen se toman en las mallas, y para las pruebas de salida se usa el perfil $f$ prolongado tras trasladar las salidas. Las elecciones de listas se conservan como indicadores dentro de la integral, sin condicionar en ellas.

A lista prefijada se revela la información exterior de §1 para sus ventanas $J_j$. Para dos puntos en orden de lectura $u,w$ con tramo exterior entre ambos vale
$$
 M_a(w)=\max\big(M_a(u),K_a(u,w)\big),\qquad
 K_a(u,w)=
    \sup_{\substack{(v,d)\in K_a\\v\in[u,w]_{\rm rec}}}(d-H(v)).
$$
Es (Propagar), con un segundo término exterior que puede ser $-\infty$. Al principio del recorrido se dispone de $c_a$. Se pueden omitir las actualizaciones de cada $J_j$ copiando el valor de entrada hasta la salida incluida. Para continuar tras esa punta se usa la fórmula con el tramo exterior cerrado desde ella.


Tomar máximo con un mismo número es creciente y no expansivo. Al omitir un intervalo sólo se pierde a lo sumo la variación de $M_a$ allí, acotada por la diferencia de incrementos de los orígenes extremos por cruce. Esto reproduce (Omitir) de N348 sin exigir continuidad de la copia a través de la punta. Asimismo si se guardan valores de $M_a$ en las puntas y en los nodos interiores con precisión $\xi$, los nodos exteriores se recuperan con precisión $\xi$.

Dado $h\in C[l,r]$ en lugar de $H$, la prueba superior $M_a(y)\le e$ en la fórmula de máximos equivale a
$$
        c_a\le e,\qquad
        h(u)\ge b-e\quad ((u,b)\in K_a,\ u\in[y_a,y]_{\rm rec}).
$$
Estas condiciones son borelianas en todos los datos. La existencia de una infracción con margen $\ge1/m$ para un entero $m>0$ es cerrada en la parte de las parejas, extrayendo un testigo en el compacto común por continuidad de la evaluación, incluso en la escala compactificada. La violación estricta es la unión sobre $m$. Lo mismo vale al calcular $K_a(u,w)$.

Dadas las desviaciones de conectores, cada desigualdad sobre $h$ es exterior, o bien impone un piso en una sola posición de $f$, pues su coeficiente es estrictamente positivo cuando interviene. Para los conectores se pueden agrupar los pisos en la punta interior por supremo, usando por ejemplo los conjuntos cerrados con coeficiente $\ge 1/m$ y haciendo crecer $m$. Un supremo $+\infty$ hace imposible el test. En los intervalos interiores se conservan directamente las parejas de la marca, con la traslación correspondiente.


A datos exteriores fijados basta un subconjunto numerable denso **de las parejas**, ya restringidas a cada tramo cerrado requerido, por continuidad de $h$ y cerradura de la desigualdad. Los recortes de N340 §9.2 y N348 §7.3 se aplican antes de pasar a la comparación. Cualquier exigencia superior al rango impuesto sobre $f$ fuerza el exceso real de $f$ en una de las piezas, al igual que con los aproximantes finitos. Los pisos demasiado bajos quedan absorbidos en el piso común. Para usar (Masas) se fija un piso y un techo de salida que dan masa finita y se pasa al límite de los tests finitos. No hace falta una elección medible de subconjunto denso, pues el evento completo ya es medible y la cota se aplica puntualmente con constante uniforme.

Esto justifica la sustitución también en las diferencias de semirrectas semiabiertas del código. No se pidió densidad de los máximos ni una cota del número de restricciones. Las pruebas de aceptación usan el ensamble con su ley canónica. Las constantes de escala y las potencias de los cortes de N340 y N348 quedan intactas.

