# Varianza sublineal en la deposición balística bilateral

**Resumen.** Para la regla clásica de adhesión lateral sobre la recta entera, con entrada plana y relojes de Poisson de tasa uno, demostramos que la varianza de la altura en un sitio es $O(T/\log(2+T))$. Una sola marca puede cambiar esa altura en una cantidad arbitrariamente grande. Para controlar la suma de sus influencias construimos sucesos locales que detectan gradientes grandes y estimamos cuántos de ellos puede visitar un camino elegido después de ver todos los relojes. La construcción se apoya en una estimación de la variación de las pendientes de la forma. Tratamos por separado la eventualidad de una forma constante. La demostración incluye los argumentos de concentración, la representación de Poisson y la desigualdad en el cubo que utiliza.

## 1. Ley y teorema

En cada $i\in\mathbb Z$ tenemos un proceso de Poisson $N_i$ de intensidad uno. Son independientes y una marca en $i$ aplica la operación $U_i$ que cambia sólo
$$
                h_i\ \longleftarrow\ \max(h_{i-1},h_i+1,h_{i+1}).
$$
Trabajamos con el mismo reloj de cada sitio en todas sus visitas. En la ley principal, $h_i(0)=0$ para todo $i$ y $B_T=h_0(T)$. Escribimos $b(T)=\mathbb E B_T$. Las expectativas son bajo la ley ordinaria sin elegir previamente ningún camino.

**Teorema 1.** Existe $C<\infty$ tal que, para todo tiempo real determinista $T>0$,
$$
       \mathbb E (B_T-b(T))^2 \ \le\ C\,\frac{T}{\log(2+T)}.
 \tag{1}
$$
Por traslación se puede leer en cualquier otro sitio determinista.

**Estrategia.** Primero acotamos la ganancia media de añadir una marca, sumada sobre las columnas a un instante dado. La misma cantidad permite controlar las desviaciones para datos iniciales afines mediante una exploración hacia atrás. 
Así definimos la forma de crecimiento sin suponer propiedades de un equilibrio. Si la forma es constante, dos franjas disjuntas cerca de la frontera de acceso dan directamente (1). Si varía, una comparación de cruces en dos anchos de franja proporciona una sucesión de pendientes auxiliares. Con ellas localizamos los gradientes grandes. El argumento termina combinando promedios espaciales con una desigualdad de influencias en bits independientes.

### 1.1. Caminos y conos finitos

Un camino en $(u,v]$ es una lista cronológica de marcas usadas. Puede cobrar uno en su columna o saltar desde un vecino a la columna que suena, cobrando cero. Entre usos espera y puede omitir marcas. Tomamos la posición después del salto en su instante, de modo que una marca en un corte pertenece al primer tramo. Escribimos $H_{u,v}(x,y)$ para el mayor cobro con origen $x$ y destino $y$, con valor $-\infty$ si no hay camino. Con las convenciones usuales para sumar a $-\infty$,
$$
             h_y(v)=\max_x\{h_x(u)+H_{u,v}(x,y)\}.
 \tag{2}
$$
En una caja de enteros donde se omiten los vecinos exteriores y se prohíbe salir, esto se prueba por inducción sobre las marcas.

Sea $L_t$ la máxima longitud, incluidos los saltos, de las listas que terminan en un destino dado en duración $t$. Para $n\ge1$ las últimas $n$ marcas tienen a lo sumo $3^{n-1}$ palabras de sitios. Por los momentos factoriales de Poisson,
$$
       \mathbb P\{L_t\ge n\}\le 3^{n-1} t^n/n!.
 \tag{3}
$$
En efecto, incluso para sitios repetidos, al sumar sobre puntos distintos e integrar sobre tiempos ordenados queda el volumen $t^n/n!$. En una caja la fórmula se obtiene condicionando en el número de puntos uniformes y separando los $n$ indicados. Con una función no negativa del punto y de las demás marcas, la misma cuenta para un punto da
$$
    \mathbb E\sum_{z\in N} f(z,N\setminus\{z\})
       =\sum_i\int \mathbb E f((i,s),N)\,ds .
 \tag{4}
$$
Aquí $N$ es el campo de marcas. Para pasar a todo el espacio se condiciona en el exterior de la caja y se agota el dominio de $z$ por monotonía. Llamaremos a (4) fórmula de Mecke.

El origen y todos los sitios de una lista están a distancia a lo sumo $L_t$ del destino. Por (3) y $n!\ge(n/\mathrm e)^n$, $\mathbb E L_t\le Ct$, $\mathbb E L_t^p\le C_p(t+t^p)$ para $p\ge1$ y $\mathbb P(L_t>R)\le C e^{-d R}$ para $R\ge6\mathrm e t$. Las constantes $C,d>0$ podrán cambiar. Para el plano, al restringir a $[-R,R]$,
$$
                 0\le B_T-B_T^{(R)}
                       \le L_T\mathbf1_{\{L_T>R\}} .
$$
Esto da estabilización y convergencia en toda norma finita a $T$ fijo. La misma estabilización da (2) para entradas afines. El proceso entero queda definido simultáneamente por los conos hacia cada sitio a horizontes enteros, pues se puede esperar al final. Las listas desde un origen tienen un control igual salvo un factor tres. Los desempates que necesitemos pueden hacerse enumerando las listas en esos conos finitos.

En cada sentido, el alcance desde un sitio hacia adelante es un proceso de Poisson de tasa uno en la duración. Para avanzar la frontera de accesibilidad se espera la siguiente marca del sitio adyacente exterior. Hacia atrás desde un destino la primera expansión usa la marca del propio destino y luego las del extremo actual. Las esperas sucesivas para cada lado son exponenciales independientes por los incrementos de Poisson. Los alcances de ambos lados pueden ser dependientes.

### 1.2. Actividad

Sea $\eta_i=h_{i-1}-h_i$ y $a_i=\max(1,\eta_i,-\eta_{i+1})$, la ganancia de una marca. En gradientes el par $(u,v)=(\eta_i,\eta_{i+1})$ pasa a
$$
     \big(\min(u-1,0,u+v),\,\max(v+1,u+v,0)\big).
$$
El mapa conserva la suma y es creciente en cada entrada. Por tanto preserva el orden de dos campos con los mismos relojes. También contrae la distancia de suma de módulos del par, por comparación con el mínimo coordenado de ambas entradas y conservación. Para dos campos de gradientes $\eta,\xi$ de ley conjunta invariante en espacio, con futuro independiente de las entradas, resulta
$$
       \mathbb E|\eta_0(t)-\xi_0(t)|\le\mathbb E|\eta_0(0)-\xi_0(0)|.
 \tag{5}
$$
En efecto, por (4) la variación media es la integral de las dos contribuciones de los relojes que tocan la coordenada cero. Por traslación su suma es el cambio medio para un par al sonar un reloj, que es no positivo. Para las entradas que usamos, rectas o perfiles desde ellas a edades finitas, los momentos necesarios a tiempos acotados se siguen de (3). Para una recta inicial $h_i=-ri$, el aumento en un sitio es a lo sumo $(1+|r|)L_t$.

Por (4), $b'(t)=\mathbb E a_0(t)$, usando continuidad de la media por (3) y ausencia de marcas en tiempos deterministas. Para el plano $D(t)=\mathbb E|\eta_0(t)|\le2b'(t)$ por la media nula y $a_0\ge\eta_0^+$. Aplicando (5) al plano y al perfil de edad $u$ con los mismos relojes frescos de duración $t$ se obtiene $D(t)\le D(u)+D(u+t)$. Promediar en $0\le u\le1+t$ y usar $b(s)\le Cs$ da $\sup_t D(t)<\infty$. Comparando a su vez con una recta por (5),
$$
             1\le\mathbb E a_0^r(t)\le C(1+|r|),
 \tag{6}
$$
donde el índice superior especifica la pendiente inicial y $a_0\le1+|\eta_0|+|\eta_1|$.

## 2. Inserciones y masa media

Para la lectura del plano sea $D_{i,s}B_T$ su aumento al insertar una marca en $(i,s)$. Fijado $0<s<T$, sean $K_i=H_{s,T}(i,0)$, $h=h(s-)$ y $M=\max_j(h_j+K_j)$. Sólo cambia un candidato de (2), luego casi seguramente
$$
 D_{i,s}B_T=(h_i+a_i+K_i-M)^+
       \le a_i\mathbf1_{\{K_i>-\infty\}} .
 \tag{7}
$$
La fórmula admite empates y que un perdedor pase a ganar. El segundo miembro es integrable al cuadrado sobre sitios, tiempos y probabilidad por independencia entre las dos partes del corte. En efecto la suma de probabilidades de acceso es $1+2(T-s)$ por los alcances y las segundas normas de $a_i$ a $T$ fijo se acotan por (3).

**Proposición 2.** Con $\mathcal F_{s-}$ el pasado estricto de todos los relojes y $q_i(s)=\mathbb E[D_{i,s}B_T\mid\mathcal F_{s-}]$, se cumplen
$$
 \begin{aligned}
       \sum_i\mathbb E D_{i,s}B_T &= b'(T),\\
       \operatorname{Var}B_T
          &=\int_0^T\sum_i\mathbb E q_i(s)^2\,ds
            =\int_0^T\sum_i\mathbb E[D_{i,s}^{(1)}B_T\,D_{i,s}^{(2)}B_T]\,ds.
 \end{aligned}
 \tag{8}
$$
Las dos evaluaciones comparten el pasado y usan futuros completos condicionalmente independientes. En particular (1) acota la última integral. Sólo se usa la primera línea de (8) para demostrar (1).

**Demostración.** En caja finita, sea $P_t$ el semigrupo, $f(h)=h_0$ y $\mathcal L f=\sum_i(f\circ U_i-f)$ con los bordes de §1. La ecuación $\partial_tP_t f=P_t\mathcal L f=\mathcal L P_t f$ se obtiene diferenciando la serie de Poisson del número total de marcas. 
El crecimiento de cada lectura está acotado por la norma inicial más ese conteo. Insertar el generador entre $P_s$ y $P_{T-s}$ y evaluarlo al final prueba la primera línea en caja, con segundo miembro $\mathbb E a_0^{(R)}(T)$.

El proceso $P_{T-s}f(h(s))$ tiene saltos
$$
     q_i^{(R)}(s)=P_{T-s}f(U_i h(s-))-P_{T-s}f(h(s-))
$$
y deriva entre marcas $-\sum_i q_i^{(R)}(s)$. Cada integrando es predecible por continuidad por la izquierda y adaptabilidad, y es la esperanza condicional de la respuesta de caja incluso dado el pasado completo. De aquí
$$
     B_T^{(R)}-\mathbb E B_T^{(R)}
          =\sum_i\int_0^T q_i^{(R)}(s)(dN_i(s)-ds).
$$
La segunda norma al cuadrado del lado derecho es $\int\sum_i\mathbb E(q_i^{(R)})^2$. Para funciones escalonadas que usan sólo el pasado al comienzo de cada intervalo esto sigue de la ortogonalidad de incrementos compensados y de su varianza condicional. La aproximación por pasos izquierdos converge en la norma del integrando por el conteo a horizonte fijo y da la isometría por continuidad.

Extendemos por cero los integrandos fuera de la caja. En la recta, a sitio y tiempo fijos estabilizan los valores con y sin la marca, pues sólo se agregan como posibles predecesores en el corte el sitio y sus vecinos, con conos finitos. La dominación de (7) vale en caja sustituyendo $a_i$ por $1+h_{i-1}(s-)+h_{i+1}(s-)$ del plano en la recta y conservando el acceso de la recta. Es sumable y de cuadrado sumable a $T$ fijo por el cálculo anterior. Esto permite pasar a la primera línea y, por contracción de la esperanza condicional, al límite en segunda norma de las funciones predecibles. La versión límite coincide casi por doquier con la proyección indicada. 
Por la isometría y la convergencia de $B_T^{(R)}$ queda la representación de Clark–Ocone y la segunda línea de (8), donde el último paso usa independencia condicional.

## 3. Crecimiento desde rectas y conexiones

Definimos el premio corregido en el destino $y$ y la media
$$
 W_t(r;y)=\max_x\{H_{0,t}(x,y)+r(y-x)\},\qquad
 m_r(t)=\mathbb E W_t(r;0).
$$
Es la altura desde $-ri$ corregida en $ry$. La ley es invariante al trasladar el destino. Eligiendo un óptimo en la última losa temporal y tomando la media del tramo inicial independiente hacia su origen se ve que $m_r$ es superaditiva. Por (3), $0\le m_r(t)\le C(1+|r|)t$. Dividir un horizonte arbitrario en tramos de una duración fija y usar la no negatividad en el resto da
$$
 v(r)=\lim_{t\to\infty}m_r(t)/t=\sup_{t>0}m_r(t)/t,\qquad
 g(c)=\inf_{r\in\mathbb R}\{v(r)-rc\}.
 \tag{9}
$$
La función $v$ es par y convexa. Es de constante Lipschitz uno porque el máximo de los alcances a cada lado dividido por $t$ converge a uno en primera media. Por permanencia o usando la frontera de signo favorable, $m_r(t)\ge t\max(1,|r|)$. Así $g$ es par, cóncava, finita entre cero y $j=v(0)=g(0)$ en $[-1,1]$, y $-\infty$ fuera. Es continua hasta los extremos por concavidad y semicontinuidad superior. En compactos interiores la coercividad acota los minimizadores y $g$ es Lipschitz. Para $c$ en el intervalo de pendientes de apoyo de $v$ en $r$, que denotamos $\partial v(r)$, se tiene $v(r)=g(c)+rc$. Con ello $v(r)=\max_{|c|\le1}(g(c)+rc)$.

### 3.1. Cambio de tiempo

**Lema 3.** Uniformemente en cada compacto de pendientes, para $|\theta|\le1$ y $t>0$,
$$
 \log\mathbb E\exp\{\theta(W_t(r;0)-m_r(t))\}\le C\theta^2 t .
 \tag{10}
$$
Para $t\ge1$ se tiene además
$$
 \begin{aligned}
 0&\le tv(r)-m_r(t)\le C\sqrt{t\log(2+t)},\\
 \mathbb P(|W_t(r;0)-tv(r)|>z)
       &\le C(1+t)^C \exp\{-d\min(z^2/t,z)\}\qquad(z\ge0).
 \end{aligned}
 \tag{11}
$$

**Demostración.** Sea $A$ una lista de soporte finito no vacío, con valores reales en el soporte y $-\infty$ en el resto. Para la altura desde la recta ponemos $V_s(A)=\mathbb E\max_i(A_i+h_i^r(s))$. Retroceder por una marca de $i$ sustituye la lista por $R_i A$, subiendo $A_i$ en uno y llevando $A_{i\pm1}$ al máximo entre su valor y el **antiguo** $A_i$. En efecto $\max_k(A_k+(U_i h)_k)=\max_k((R_i A)_k+h_k)$. Por compensación en el soporte y (6),
$$
         p_i=V_s(R_i A)-V_s(A)\in[0,M],\qquad
                         \partial_s V_s(A)=\sum_i p_i .
$$
Aquí $M$ es una constante del compacto. La ganancia se acota por la actividad en $i$ y la continuidad de su media y la de cada incremento probado se deducen del cono como en §1.

Sea $\mathcal R$ el generador de la lista con saltos $R_i$ de tasa uno. Para $0<|\theta|\le1$, la cuerda de la exponencial en $[0,M]$ da
$$
     \mathcal R e^{\theta V_s}
       \le c_\theta \,\partial_s e^{\theta V_s},\qquad
              c_\theta=\frac{e^{\theta M}-1}{\theta M}.
$$
En particular la desigualdad de la cuerda $e^{\theta p}-1\le\theta c_\theta p$ conserva el sentido para $\theta<0$. Partimos de la lista con único valor cero en el destino y leemos las marcas hacia atrás durante $u$, llamando $A(u)$ a la lista resultante. La expresión
$$
                \exp\{\theta V_{c_\theta(t-u)}(A(u))\},
                       \qquad 0\le u\le t,
$$
tiene deriva no positiva. Para integrar basta detener al cabo de un número fijo de marcas efectivas. Hasta entonces el soporte y los valores finitos están acotados, y se suma el cambio entre saltos y el compensador de los saltos. En duración finita hay casi seguramente sólo un número finito de marcas efectivas por (3). Por Fatou,
$$
             \mathbb E e^{\theta W_t(r;0)}
                       \le e^{\theta m_r(c_\theta t)} .
$$
Como $|c_\theta-1|\le C|\theta|$ y $0\le m'_r\le M$, vale (10).

Para el sesgo usemos $\theta>0$ pequeño y
$$
            Z(t)=\sum_{n\in\mathbb Z}
                \mathbb E e^{\theta(H_{0,t}(-n,0)+rn)} .
$$
La inaccesibilidad aporta cero. Por (2), al mayorar el máximo de exponenciales por la suma sobre el corte, y por independencia de los dos intervalos, $Z$ es submultiplicativa. Luego $Z(t)^k\ge Z(kt)\ge e^{\theta m_r(kt)}$ por Jensen, así que $Z(t)\ge e^{\theta tv(r)}$. Los términos con $|n|>Dt$ suman como máximo
$$
       \mathbb E[(1+2L_t)e^{C\theta L_t}\mathbf1_{\{L_t>Dt\}}]
              \le e^{-t},
$$
por (3) para $D$ grande y $t\ge1$. Los demás aportan a lo sumo $(1+2Dt)e^{\theta m_r(t)+C\theta^2t}$ por (10). 
Tomamos $\theta$ proporcional a $\sqrt{\log(2+t)/t}$ y obtenemos la primera línea de (11). Para la segunda aplicamos Markov exponencial en (10) con ambos signos y módulo $\min(1,d z/t)$, y usamos la primera línea, haciendo trivial la cota en la zona del sesgo. En particular, por integración de la cola centrada en la media obtenida de (10), $\|B_T-b(T)\|_4\le C\sqrt T$ para $T\ge1$.

### 3.2. Un conector entre dos sitios

**Lema 4.** Para $t$ grande y $c=n/t$ en un compacto $J\subset(-1,1)$, $n$ entero,
$$
       \mathbb P\{ H_{0,t}(0,n)<t g(c)-C_J t^{4/5}\}
                   \le C_J e^{-d_J t^{1/10}} .
 \tag{12}
$$
Se incluye la falta de acceso entre los fallos.

**Demostración.** Sea $\ell=\sqrt t$. Tomemos un minimizador $r$ de $m_r(\ell)-rc\ell$. Existe y pertenece a un compacto dependiente sólo de $J$ porque $m_r(\ell)\ge|r|\ell$ y $m_0(\ell)\le C\ell$. En una losa de longitud $\ell$ hacia un destino fijo, los desplazamientos mínimo y máximo entre ganadores de $W_\ell(r)$ son las derivadas izquierda y derecha del máximo de funciones afines. Sus medias encierran $c\ell$, por minimización y porque (3) domina por $L_\ell$ los cocientes de diferencias. Elegimos entre ambos desplazamientos con una moneda independiente de parámetro determinista para obtener $D$ de media $c\ell$. El premio de la ruta elegida es $W_\ell(r)-rD$.

Reservamos al principio $b=t-k\ell$ con $k=\lfloor(t-t^{4/5})/\ell\rfloor$. Desde el destino $n$ elegimos hacia atrás en las $k$ losas finales mediante esa regla con monedas frescas. Las parejas de desplazamiento y premio son independientes con la misma ley. En efecto en cada paso el destino lo fija lo ya explorado y la losa nueva es independiente e invariante por traslación espacial.

Para cualquiera de las dos variables centrada y dividida por $\ell$ hay un momento exponencial del módulo uniformemente acotado por (3). Por Taylor su logaritmo de transformada es $\le C\theta^2$ para $|\theta|$ pequeño. Para cada $\delta>0$, el fallo de que las dos sumas estén a distancia $\le\delta b$ de sus medias cuesta así
$$
   \le4\exp\{-d_\delta\min(b^2/(k\ell^2),b/\ell)\}
         \le4e^{-d_\delta t^{1/10}} .
$$
La media del premio total es $k(m_r(\ell)-rc\ell)\ge(t-b)g(c)-C_J t^{3/4}\sqrt{\log t}$ por (11). En el éxito el sitio de entrada a estas losas dista a lo sumo $\delta b$ de $cb$. Con $\delta$ pequeño según $J$ se llega allí monótonamente desde cero en el intervalo inicial independiente, salvo fallo exponencial en $b$ por el alcance de Poisson. Su premio es no negativo y $b<t^{4/5}+\ell$. Esto demuestra (12), pues si la conexión deseada es imposible en los relojes originales fallan todas las elecciones auxiliares.

## 4. El caso de forma constante

Supongamos $g(c)=j$ para $|c|<1$. Escribamos $T=L+D$, $D=L^{3/5}$, con $L$ real grande, y fijemos
$$
           w=L^{11/20},\qquad \mu=L^{-12/25},\qquad
           \rho=\mu L/w=L^{-3/100},\qquad \lambda=L^{-1/100}.
$$
En una losa de duración $L$, sea $W$ el mayor premio de un camino con ambos extremos libres, contenido en $|X(u)-u+L|\le4w$ en toda la duración, donde $X$ es su posición. Usamos $W=-\infty$ si no existe. Probaremos
$$
          Y=e^{\lambda(W-jL)/\sqrt L},\qquad
          \mathbb E Y\ge1-C\rho\log L .
 \tag{13}
$$

### 4.1. Pocas descripciones de una trayectoria rápida

Fijamos $L$ y hacemos crecer $N$ entero. Por (12) hacia el entero más próximo a $(1-\mu/10)NL$ existe con probabilidad tendiente a uno una trayectoria desde cero con premio $\ge jNL-o(NL)$. La dirección queda en un compacto interior que puede depender de $L$. Podemos exigirle a la vez
$$
    \sum_{k=0}^{N-1}\ \sup_{0\le u\le L}
              |X(kL+u)-X(kL)-u|\le\mu NL .
 \tag{14}
$$

En efecto, para sitios fijos $x_k$ en los cortes sea $U_k$ el máximo del alcance a derecha desde $x_k$ menos la duración transcurrida en la losa. Sea $V_k$ el correspondiente máximo retrospectivo a izquierda desde $x_{k+1}$. Ambos tienen la ley del supremo de una Poisson compensada de tasa uno hasta $L$. Para $z>0$,
$$
            \mathbb P(U_k>z)\le e^{-d\min(z^2/L,z)} .
$$
Esto se ve deteniendo la martingala $e^{\theta N(u)-u(e^\theta-1)}$ de una Poisson de tasa uno en el primer cruce, con $\theta=\min(z/(2L),1/2)$. La martingala se verifica por incrementos independientes y la detención acotada por aproximación en mallas, dominando por $e^{\theta N(L)}$. Integrar la cola en $[0,L]$ completando el cuadrado y en $[L,\infty)$ por la exponencial, y usar Cauchy, da $\mathbb E e^{\theta(U_k+V_k)}\le C e^{C\theta^2 L}$ para $\theta>0$ pequeño. Las parejas son independientes entre losas a sitios fijos.

Por (3) y su versión hacia adelante basta considerar $x_0=0$ y listas con variación total $\le C_0 NL$ para una constante grande. Hay a lo sumo $[C(1+L)]^N$ por distribución de los incrementos absolutos y elección de signos. 
Con $\theta$ un múltiplo pequeño de $\mu$, la probabilidad de $\sum(U_k+V_k)>\mu NL/10$ para alguna de ellas es $\le[C(1+L)e^{-d\mu^2L}]^N=o(1)$ porque $\mu^2 L=L^{1/25}$. Para una trayectoria con estas posiciones y $D_k=x_{k+1}-x_k-L$,
$$
        D_k-V_k\le X(kL+u)-x_k-u\le U_k,\qquad D_k\le U_k .
$$
Se usan los dos alcances, con sus límites laterales en saltos. El módulo se acota por $2U_k+V_k-D_k$, y $-\sum D_k\le\mu NL/10+1$ para la llegada indicada. Resulta (14).

Para codificar la ruta tomamos $n_0=0$ y centros $w n_k$ que siguen a $y_k=x_k-kL$. Conservamos el último centro si dista a lo sumo $w$ de $y_k$ y, si no, pasamos al múltiplo de $w$ más cercano. Cada cambio consume desde el cambio anterior una variación de $y$ mayor que $w/2$ y mide a lo sumo esa variación más $w$. Por (14) se tiene
$$
       |y_k-w n_k|\le w,\qquad \sum_{k=1}^N|n_k-n_{k-1}|\le3\rho N .
$$
Exceptuando $\le\rho N$ losas con supremo en (14) mayor que $w$, la trayectoria se mantiene en radio $2w$ respecto de $kL+u+w n_k$ en la losa $k$. Con $a=\lfloor3\rho N\rfloor$ hay a lo sumo
$$
        2^a \binom{N+a}{a}\sum_{m\le \rho N}\binom{N}{m}
              \le \exp\{C N\rho\log(1/\rho)+o(N)\}
$$
elecciones conjuntas de centros y excepciones, usando $\binom{n}{m}\le(\mathrm e n/m)^m$.

### 4.2. Dos copias y una conexión

Para cada descripción fija tomamos máximos independientes entre losas. En las ordinarias imponemos la franja de radio $2w$. Tras trasladar por un entero, ésta cabe en la de (13), por lo que el momento de la exponencial correspondiente es a lo sumo $m=\mathbb E Y$. En las excepcionales sólo restringimos la posición al final al intervalo de radio $w$ dado por el centro siguiente. La exponencial media de ese máximo es $\le C L$ por suma sobre los destinos en (10), pues el origen es libre y $m_0(L)\le jL$.

Si $m<1$, para que una de estas descripciones dé la trayectoria de §4.1, el producto de las exponenciales debe ser al menos $\exp(-o(N))$, a $L$ fijo. Por Markov y la unión sobre las descripciones,
$$
      1-o(1)\le e^{C N\rho\log L+o(N)} m^{(1-\rho)N} .
$$
Esto implica (13) haciendo $N\to\infty$. Para $m\ge1$ ya vale.

Trasladamos la franja de (13) en $\lceil10w\rceil$ sitios. La copia $Y'$ es independiente porque las listas contenidas sólo consultan marcas dentro de cada franja, disjuntas en cada instante. Pongamos
$$
        A=\max(Y,Y'),\qquad Z=\exp\{\lambda(B_T-jT)/\sqrt L\}.
$$
Si $A>0$, después de elegir la mejor ruta unimos su salida a cero en el intervalo fresco de longitud $D$. El desplazamiento es de módulo $\le15w\le D/2$ para $L$ grande. Por (12) y la hipótesis sobre $g$, salvo fallo de probabilidad condicional $\le L^{-10}$, el premio es $\ge jD-C D^{4/5}$. Por ello $Z\ge A\exp(-C\lambda L^{-1/50})$ en ese éxito. Si $A=0$ la desigualdad es automática. Dado que $\mathbb E Z\le e^{C\lambda^2}$ por (10) y $b(T)\le jT$, obtenemos
$$
 \begin{aligned}
       1-C\lambda^2\le m&\le \mathbb E A
          \le (1-L^{-10})^{-1} e^{C\lambda L^{-1/50}}\mathbb E Z
          \le1+C'\lambda^2,\\
       \mathbb E(A-Z)^+ &\le (C\lambda L^{-1/50}+L^{-10})\mathbb E A .
 \end{aligned}
$$
Se usó $\rho\log L=O(\lambda^2)$. Entonces $\mathbb E|Y-m|\le\mathbb E|Y-Y'|=2(\mathbb E A-m)=O(\lambda^2)$ por independencia y Jensen. Se sigue $\mathbb E|A-1|=O(\lambda^2)$ y, por las dos líneas, $\mathbb E|Z-1|=O(\lambda^2)$.

Como $\mathbb E Z\le\exp\{\lambda(b(T)-jT)/\sqrt L+C\lambda^2\}$, la cota inferior recién obtenida da $0\le jT-b(T)\le C\lambda\sqrt L$. Por $x^+\le(e^x-1)^+$ se tiene también $\mathbb E(B_T-jT)^+\le C\lambda\sqrt L$. Esto implica $\|B_T-b(T)\|_1\le C\lambda\sqrt L$. Interpolando con la cuarta norma de §3.1,
$$
                   \operatorname{Var}B_T\le C T\lambda^{2/3}
                              \le C' T^{1-1/150}.
 \tag{15}
$$
Esto basta en el caso considerado. La estimación de potencia de (15) es condicional a la forma constante en todo el interior.

## 5. Separación cuantitativa de pendientes

En adelante podremos usar que $g$ varía en $(-1,1)$. Primero probamos un lema de regularidad que en sí mismo no requiere esa condición. Presentamos los detalles porque una separación cualitativa sin tasa podría exigir escalas espaciales demasiado grandes para sumar las influencias.

**Lema 5.** La función $g$ es diferenciable en $(-1,1)$. En cada compacto interior, para ciertas constantes $C,\gamma>0$ y $x\ne y$,
$$
         |g'(x)-g'(y)|\le C\,\big[\log(\mathrm e+|x-y|^{-1})\big]^{-\gamma}.
 \tag{16}
$$

**Demostración.** Sea $R=-g'_+$, inicialmente definido mediante la derivada derecha. Es no decreciente, continua por la derecha y localmente acotada. Escribimos $\nu=dR$, de modo que las pendientes de apoyo de la convexa $-g$ en $c$ forman $[R(c-),R(c)]$. Por (9) esas pendientes minimizan $v(r)-rc$. Con $I(c,a)=[c-a,c+a]$ ponemos
$$
       d_0=\rho^{500},\qquad
       m=\tfrac12\nu(I(c,d_0)),\qquad
       b=\nu(I(c,\rho)\setminus I(c,d_0)).
$$
Afirmamos que para $c$ en un compacto interior y $\rho>0$ suficientemente pequeño, con $\epsilon>0$ uniforme,
$$
                     m\ge\rho\quad\Longrightarrow\quad b\ge\epsilon m .
 \tag{17}
$$
Esto implica el lema. En efecto, tomamos $\rho_{k+1}=\rho_k^{500}$ partiendo de $\rho_0$ pequeño. La masa a radio $\rho_{k+1}$ está acotada por el máximo entre $2\rho_k$ y $(1+\epsilon/2)^{-1}$ veces la masa a radio $\rho_k$. Por iteración vale a lo sumo $C q^k$ para cierto $q<1$. Desaparecen los átomos y, para $\rho_{k+1}\le|x-y|\le\rho_k$, la cota a radio $\rho_k$ centrado en $x$ da (16) con $\gamma=\log(1/q)/\log500$. Las distancias mayores se cubren por compacidad.

Trabajaremos por contradicción en una sucesión $\rho\downarrow0$ con $m\ge\rho$, $b=o(m)$. 
Definimos $r_-=R((c-d_0)-)$, $r_+=R(c+d_0)$ y $r_0=(r_++r_-)/2$, de modo que $r_\pm=r_0\pm m$. Están en un compacto fijo. Para $r\in[r_-,r_+]$, $\xi=\pm1$ y $0\le z\le\rho$,
$$
 \begin{aligned}
  0\le v(r)-rc-g(c)&\le C d_0,\\
           g(c+\xi z)&\ge g(c)-r_\xi\,\xi z-bz .
 \end{aligned}
 \tag{18}
$$
La primera línea vale en los extremos por apoyo a distancia $d_0$ y Lipschitz, y en el intervalo por convexidad. La segunda sigue integrando la derivada con el orden de $R$ y la masa exterior al intervalo pequeño.

En un camino de posición $X$ escribimos $y(u)=X(u)-cu$. Para un tramo de duración $t$ y premio $W$ ponemos
$$
             Z_r=W-tg(c)+r\,\Delta y.
$$
Se suma al concatenar. Los acontecimientos en franjas finitas de espacio y tiempo que usamos son medibles. Para extremos fijos basta enumerar las sublistas en el recinto. Entre saltos $y$ es afín, así que se puede comprobar la restricción a la franja en ambos extremos de cada parte lineal. Para extremos temporales libres cada sublista da un sistema finito de inecuaciones afines, estrictas o débiles, en el comienzo y el final. Se eliminan ambas variables comparando cotas superiores e inferiores y conservando la desigualdad estricta cuando lo es al menos uno de los dos límites. Para las cotas de probabilidad usaremos mallas y una holgura en el radio.

### 5.1. Cruces con tiempos fijos

Sean $\rho^{-20}\le s\le\rho^{-120}$ y $0<t\le 4s^3$. Los parámetros de la franja se fijan antes de observar las marcas. Uniformemente en ellos, en cualquier franja $|y-z|\le8s$ en un intervalo fijo de duración $t$, para $\xi=\pm1$,
$$
  \mathbb P\{\text{existe camino contenido con }Z_{r_\xi}>ms/1000\}=o(1).
 \tag{19}
$$
Ambos sitios extremos son libres. Vale también para $r_0$ por la linealidad en $r$ y unión.

Si la probabilidad fuera $\ge p>0$ en una subsucesión, colocaríamos $M=\lceil\rho^{-1/2}\rceil$ copias en el intervalo $[0,t]$, con centros transversales a distancia $\le1$ de $-\xi 30 k s$, $1\le k\le M$. Se traslada el tiempo y se elige para cada copia una traslación espacial entera. Las pruebas son independientes por disjunción. Con probabilidad al menos $1-e^{-pM}$ hay éxito, y el primer índice exitoso $K$, definido como cero si no lo hay, cumple $\mathbb E K\le 1/p$.

En caso de éxito elegimos una ruta de esa copia y unimos su salida al entero más cercano a $c(t+D)$ en una losa nueva de largo $D=s/\rho^2$. La variación transversal $a$ requerida cumple $0<\xi a\le C K s$ y $|a|/D\le\rho$. Por (18) y (12), con fallo condicional menor que cualquier potencia de $\rho$,
$$
        Z_{r_\xi}(\text{conector})\ge-C b K s-C D^{4/5}.
$$
En promedio $b\,\mathbb E K=o(m)$ y $D^{4/5}/(ms)\le\rho^{7/5}$. Además $d_0(t+D)=o(ms)$. Por tanto en el destino fijado la esperanza del máximo afín a pendiente $r_\xi$ sería mayor que $(t+D)v(r_\xi)$. En los fallos basta usar que ese máximo es no negativo y que $t+D$ está acotado por una potencia fija de $\rho^{-1}$. La contradicción con (9) prueba (19).

### 5.2. Primer cruce raro

Fijemos $q\in(0,1/2)$ suficientemente pequeño, como se indica al terminar el argumento. Para $s$ potencia entera de dos en el rango anterior, sea $P_s(l)$ la probabilidad de que en $[0,l]$ haya un camino en $|y|\le3s$ con $Z_{r_0}\ge-ms$. Sea $N(s)$ el primer entero positivo $l$ tal que $P_s(l)\le q$. 
Afirmamos que
$$
                     s/\rho^3<N(s)\le s^3 .
 \tag{20}
$$

He aquí una estimación de confinamiento que también usaremos en una conexión. En una losa de duración real $l\le 2s/\rho^3$, consideremos caminos desde un sitio fijo, medidos respecto de la recta de velocidad $c$ que arranca allí. Con probabilidad $1-o(1)$ todo camino con $Z_{r_0}\ge-Ams$ tiene desviación transversal a lo sumo $(A+1)s$, para cada $A\ge0$ fijo. En efecto, por el alcance desde el origen basta considerar posiciones a distancia $\le 6s/\rho^3$. En cada corte a edad entera, para todo prefijo y sufijo, pedimos
$$
                    Z_{r_\pm}\le ms/8 .
$$
Para ello se acotan los máximos afines con destino en cada sitio del recinto, a duraciones fijas. Por (18) el error determinista es $o(ms)$ y por (11) el fallo es menor que cualquier potencia de $\rho$ incluso tras la unión polinómica, pues $(ms)^2/(2s/\rho^3)\ge s\rho^5/2$. Para duraciones menores que uno sirve (3). Si la variación transversal hasta ese corte es $u$, se aplica en el prefijo el signo de $u$ y en el sufijo basta $r_0$, obteniendo $Z_{r_0}$ total a lo sumo $ms/4-m|u|$. En cada intervalo restante de longitud a lo sumo uno desde los cortes basta pedir menos de $s/2$ saltos para todos los orígenes del recinto por (3). Esto prueba el confinamiento.

Para $1\le l\le s/\rho^3$ se puede permanecer en cero si $l\le c_1ms$ con $c_1>0$ suficientemente pequeño. Para $l$ mayor, desde cero al entero más próximo a $cl$ obtenemos por (12) un camino con $Z_{r_0}\ge-ms/2$ salvo fallo $o(1)$, por $l^{4/5}=o(ms)$ y Lipschitz. El confinamiento anterior lo mantiene en el radio requerido. 
Resulta el lado inferior de (20).

Para el otro lado tomamos $l=s^3$. En $|y|\le3s$ agregamos un proceso independiente de tasa $2(m+1)s^{-2}$. Por la serie de Poisson la densidad de la nueva ley respecto de la original tiene segundo momento $\exp(4V(m+1)^2s^{-4})\le C$, donde $V\le(6s+2)s^3$ es el volumen de la región en conteo por tiempo. En el éxito de $P_s(l)$, después de elegir una ruta en las marcas originales, ésta puede cobrar además las marcas añadidas en su columna a cada instante. Su número condicional es Poisson de media $2(m+1)s$. Excepto con probabilidad exponencial en $s$, la ruta pasa a satisfacer $Z_{r_0}>ms/1000$. Por Cauchy y (19) ese exceso bajo la ley aumentada tiene probabilidad $o(1)$. Así $P_s(s^3)=o(1)$, como se quería.

Minimizamos $N(s)/s^4$ sobre los anchos diádicos del rango y ponemos $n=N(s)$ en un minimizador. El cociente es $\le2\rho^{120}$ por (20) en el mayor ancho, por tanto $s\ge2^{-1/4}\rho^{-30}$. Fijemos una constante diádica $\delta=2^{-k}$ pequeña y pongamos $s'=\delta s$. Para $\rho$ suficientemente pequeño,
$$
          s'\ge\rho^{-20},\qquad
                    N(s')\ge \delta^4 n .
 \tag{21}
$$

### 5.3. Dos paradas para extremos libres

En una losa fresca de largo $l$ entre $D'=s'/\rho^2$ y $\delta^4 n/2$ fijemos un sitio en uno de sus dos extremos temporales. El intervalo de duraciones es no vacío pues $D'=o(\delta^4 n)$ por (20). Con probabilidad $\ge q/2$ existe una conexión hasta el otro tiempo, con el otro sitio libre, que verifica
$$
              \min_\xi Z_{r_\xi}\ge-C_1ms',\qquad
                 |y(u)-y_{\rm fijo}|\le C_1s'
 \tag{22}
$$
en todo su recorrido, con $C_1$ independiente de $\delta$.

Dejamos junto al sitio fijo una losa de duración $D''\in[D',D'+1)$, de modo que el tiempo restante sea entero. Si es positivo, es $<N(s')$ por (21). En ese resto pedimos un cruce de la definición de $P_{s'}$ con el centro trasladado a distancia a lo sumo uno de $y_{\rm fijo}$ por traslación espacial entera y cambio de origen temporal. Su probabilidad supera $q$ y para ambos precios da $Z_{r_\xi}\ge-7ms'$ por la restricción de radio. Si el resto es cero elegimos directamente el entero más próximo a la línea de referencia en el extremo libre.

Elegido el cruce, en la duración $D''$ falta una conexión entre dos sitios dados con variación transversal $|a|\le 3s'+1$. Se pide siempre en sentido cronológico, también si se fijó el sitio final. Como $|a|\le\rho D''$, por (18) el desajuste del premio de forma para cada precio es a lo sumo $(2m+b)|a|$. 
Por (12) el coste adicional es $O((D'')^{4/5})=o(ms')$ con probabilidad $1-o(1)$. Por el confinamiento de §5.2 a ancho $s'$ la conexión queda en radio $C s'$ respecto de su extremo inicial, que dista a lo sumo $3s'+1$ en transversal del fijado. Estos controles son condicionales en el cruce por disjunción temporal. Queda probado (22).

Tomemos $\delta$ con $2C_1\delta<1/10$. Para cualquier caja de tiempo de duración $3n$ y radio transversal $3s$ se tiene
$$
  \mathbb P\{\text{algún tramo en la caja con }
                      \max_\xi Z_{r_\xi}>ms/4\}=o(1).
 \tag{23}
$$
Para precisarlo basta probar la cota para tiempos de una malla finita arbitraria, incluso ampliando el radio a $4s$. Partimos el intervalo temporal en $O(\delta^{-4})$ intervalos de longitud $\le\delta^4 n/4$. Elegimos uno para el comienzo y otro para el final, pudiendo coincidir, y fijamos el signo. Sea $a$ el extremo izquierdo del primero menos $D'$, y $b'$ el extremo derecho del segundo más $D'$. Se agregan relojes independientes fuera del dominio inicial si hace falta.

Leemos hacia adelante y paramos en el primer final de malla que admita el exceso requerido con un comienzo permitido. Si existe, elegimos una ruta y su sitio final usando sólo lo leído. Por (22) la podemos prolongar hasta $b'$ con probabilidad condicional $\ge q/2$, pues el tiempo restante pertenece al rango indicado. En consecuencia la probabilidad del suceso inicial multiplicada por $q/2$ se acota por la de una ruta con comienzo en la primera malla y final en $b'$, radio $5s$ y premio $Z_{r_\xi}>ms/4-C_1ms'$.

Estimamos este segundo evento de nuevo en la ley ordinaria. Leemos desde $b'$ hacia atrás hasta el último comienzo admisible, el primero descubierto en esa lectura. El tiempo aún fresco hasta $a$ permite aplicar (22) en el otro extremo, con otro factor $q/2$. 
Ambas independencias se verifican sumando sobre los instantes deterministas de la malla. Se obtiene así una cota por $4/q^2$ veces la probabilidad de un cruce entre $a$ y $b'$ en radio $6s$, con $Z_{r_\xi}>ms/1000$. Como $b'-a\le4n$, (19) y la unión sobre un número acotado de opciones dan $o(1)$. Las mallas diádicas crecientes, incluyendo los bordes, bastan para los excesos estrictos de radio $3s$. Se puede esperar por ambos lados ampliando el intervalo en una cantidad que tiende a cero, con pérdida y desviación adicionales que tienden a cero. Esto prueba (23).

### 5.4. Etapas en un camino largo

Sea $h=ms/4$. Indexamos celdas por $k,b_1$ enteros, con $kn\le u<(k+1)n$ y $b_1s\le y(u)<(b_1+1)s$. La caja asociada tiene tiempos $[kn,(k+3)n]$ y radio transversal $3s$ con centro
$$
                 z=\lfloor c(k+1)n+b_1s\rfloor-c(k+1)n .
$$
En ella consideramos dos tipos de testigos. El primero es un cruce de todo el intervalo central $[(k+1)n,(k+2)n]$ con $Z_{r_0}\ge-4h$. El segundo es un exceso como en (23) en cualquier subintervalo. La probabilidad de que exista algún testigo es $\le2q$ para $\rho$ pequeño, por traslado exacto de $P_s(n)$ y (23).

Para cualquier lista fija de $l$ cajas, aun repetidas, la probabilidad de hallar en ellas testigos en ese orden temporal con intervalos sucesivos disjuntos salvo extremos comunes es a lo sumo $(2q)^l$ si los testigos son de malla. La malla diádica común incluye los extremos centrales, enteros. Paramos en el primer final posible de un testigo de la primera caja. Si la lista se podía realizar, los restantes pueden comenzar a esa hora o después. 
Condicionados en la parada, sus pruebas usan sólo las marcas posteriores y su probabilidad conjunta se acota por la de la lista restante en la ley ordinaria sin restricción de comienzo, reponiendo el pasado con marcas frescas. Si $T_1$ es ese primer final, infinito en caso de fallo, $P_l$ la probabilidad buscada y $P_{l-1}^{\rm cola}$ la de la sublista, resulta
$$
              P_l\le\sum_{t<\infty}\mathbb P(T_1=t)P_{l-1}^{\rm cola}
                       \le 2q P_{l-1}^{\rm cola}.
$$
Esto prueba el producto por inducción. La cota vale también para testigos centrales exactos y excesos estrictos de radio $\le2s+2$ con extremos reales. Redondeamos los dos extremos de cada exceso hacia arriba, en la misma malla, conservando el orden. Para cada lista finita y malla suficientemente fina, se mantienen las marcas usadas, estrictamente posteriores al comienzo, se espera al final y se respeta el radio $3s$ y el umbral estricto. Los extremos superiores de las cajas son enteros. Basta tomar la unión creciente de las mallas.

Consideremos ahora una trayectoria desde cero hasta tiempo $T$. A partir de su instante actual $a$ cerramos una etapa al transcurrir $2n$ o al alcanzar por primera vez $|y(u)-y(a)|\ge s$, lo que ocurra antes. Dejamos un posible resto. Hay un número finito $M$ de etapas completas por la finitud de la lista de saltos, y $M\ge T/(2n)-1$. Toda pieza está en su caja inicial en radio $2s+2$ porque el desvío en la etapa es a lo sumo $s+1$.

Cada etapa con $Z_{r_0}>-2h$ da un testigo. Si sale por desvío, $\max_\xi Z_{r_\xi}=Z_{r_0}+m|\Delta y|>h$. Si dura $2n$ cubre el intervalo central, y si allí $Z_{r_0}<-4h$, uno de los dos tramos restantes da un exceso $>h$.

Para contar además ganancias grandes, reiniciamos en cada pieza el cálculo de $Z_{r_0}$ cada vez que supera $h$ desde el reinicio anterior. Entre marcas el premio corregido decrece a tasa $g(c)+cr_0\ge1-C d_0$ por (18). Sus saltos miden a lo sumo $1+|r_0|<h$. Así cada fragmento cerrado aporta a lo sumo $2h$ y da un testigo. 
Si se cerraron $d$ fragmentos contamos $D=d$ testigos, salvo cuando $d=0$ en una etapa completa con $Z_{r_0}>-2h$, donde contamos el testigo de esa etapa y $D=1$. Por tanto
$$
   Z_{r_0}(\text{etapa})\le-2h+5hD,\qquad
   Z_{r_0}(\text{resto})\le h+5hD .
$$
Todos los testigos contados tienen intervalos temporalmente ordenados.

La primera celda está fijada. Entre comienzos sucesivos el índice temporal crece en cero, uno o dos y el transversal cambia a lo sumo en dos. Hay a lo sumo $15^M$ listas de celdas incluyendo el resto, que puede ser vacío. Un total $Z_{r_0}>-Mh$ exige más de $(M-1)/5$ testigos. Para $M$ grande retenemos $l=\lfloor M/10\rfloor$ y los distribuimos entre las $M+1$ posiciones de a lo sumo $2^{M+l}$ maneras. El coste por cada distribución es $\le(2q)^l$ por la cuenta anterior. Tomando $30(4q)^{1/10}<1$, la suma de las probabilidades sobre $M\ge T/(2n)-1$ tiende a cero cuando $T\to\infty$ a parámetros ya fijos.

Así con probabilidad que tiende a uno toda ruta desde cero satisface $Z_{r_0}\le-Th/(4n)$ a $T$ grande. Sin embargo, al destino más próximo a $cT$ hay con probabilidad tendiente a uno una ruta con $Z_{r_0}\ge-C T^{4/5}$ por (12). Esta contradicción prueba (17) y el lema.

## 6. Testigos locales de gradientes grandes

Suponemos ahora que $g$ varía en $(-1,1)$. Para $z=(i,k)$, $i\in\mathbb Z$, $k\ge0$ entero, llamamos celda a $\{i\}\times[k,k+1)$. Denotamos por $U_z$ el mayor módulo de $\eta_i,\eta_{i+1}$ del plano justo antes de las marcas de esa celda, con cero en vacío.

**Lema 6.** Se tiene $\sup_{t\ge0}\mathbb P(|\eta_i(t)|>x)\le C e^{-d x}$ para $x\ge0$. Además, para $R=1,2,4,\ldots$ hay sucesos $E_R(z)$ determinados por marcas a distancia supremo $\le C R$ de la celda, con
$$
       \mathbb P(E_R(z))\le C e^{-d R^{1/5}},\qquad
       U_z^p\le C_p\Big(1+\sum_R R^p\mathbf1_{E_R(z)}\Big),
                        \quad p\ge1 .
 \tag{24}
$$
Las constantes son uniformes en las celdas.

### 6.1. Una sucesión de pendientes

Por simetría, el lema 5 y la hipótesis, $R(c)=-g'(c)$ toma el valor cero en cero y algún valor positivo en $c_1\in(0,1)$. Tomemos $a>0$ con $2a<R(c_1)$ y
$$
             r_j=a(1+(1+j)^{-1}),\quad j=0,1,\ldots .
$$
Toda pendiente de apoyo de $v$ en $[a,2a]$ pertenece a $[0,c_1]$ por orden, y para tal apoyo $c$ en $r$ se cumple $R(c)=r$. Si $p=r_j$, $q=r_{j+1}$ y $h=p-q$, la separación entre apoyos para dos precios de $[q,p]$ distantes al menos $h/2$ es $\ge\exp(-C h^{-1/\gamma})$ por (16). 
Integrando $v'(p-z)-v'(q+z)$ para $0\le z\le h/2$ y usando la separación en el primer cuarto de $[0,h]$ obtenemos
$$
       A_j=v(p)+v(q)-2v((p+q)/2)
                     \ge (h/4)\exp(-C h^{-1/\gamma}).
$$
Como $h=a/((j+1)(j+2))$, $\log^+(1/A_j)$ crece a lo sumo polinomialmente en $j+1$. Por tanto existe $B$ fijo tan grande como se quiera con
$$
                A_j\ge B^{-\beta_j/16},\qquad \beta_j=(3/2)^j .
 \tag{25}
$$

### 6.2. Comparación de dos edades

Fijados un tiempo final $u$ y una arista $i$, escribimos $Y_s^r$ para su gradiente $\eta_i$ desde la recta de pendiente $r$ iniciada en $u-s$, en los mismos relojes. Para $1\le s\le S\le u$, si $s A_j$ es suficientemente grande,
$$
    \mathbb P(Y_S^q>Y_s^p)
             \le C(1+S)^C\exp(-d s^2 A_j^2/S).
 \tag{26}
$$
Tomemos óptimos desde $q$ al sitio $i-1$ y desde $p$ al sitio $i$. Sean $k_q,k_p$ sus respectivos desplazamientos en las últimas $s$ unidades, $w_q,w_p$ los premios allí. Pongamos $e=sA_j/10$. Salvo el error de (26),
$$
 \begin{aligned}
      w_q+q k_q&\ge s v(q)-2e,\qquad
               w_p+p k_p\ge s v(p)-e,\\
      w_r+\tfrac{p+q}2 k_r&\le s v((p+q)/2)+e,\qquad r=q,p .
 \end{aligned}
$$
Para el primer óptimo exigimos en (11) la cota inferior a duración $S$ y la superior a duración $S-s$ hacia todos los posibles sitios del corte. 
El alcance permite restringirlos a distancia $4S+3$ salvo probabilidad $Ce^{-dS}$. Para las otras desigualdades usamos (11) hacia los dos destinos en la losa final. Para duraciones menores que uno basta (3), que da $Ce^{-de}$ para un exceso $e\ge1$. Como $e\le CS$, la unión de errores cuesta lo indicado. Sumando resulta
$$
            (p-q)(k_p-k_q)/2\ge s A_j-5e.
$$
Por tanto $k_p-k_q>1$. Las posiciones invierten el orden entre el corte y los destinos. Los caminos se encuentran porque cada salto tiene tamaño uno y en una marca sólo se puede saltar hacia el sitio que suena. Intercambiar las continuaciones desde el encuentro, dejando el premio de la marca en el tramo anterior, conserva las dos entradas y la suma de premios. La suma de las lecturas desde $q$ a $i$ y desde $p$ a $i-1$ es al menos la de las lecturas originales. Esto da $Y_S^q\le Y_s^p$.

Como suceso local de fallo se toma la violación de esta última desigualdad en una caja de radio $\lceil5S+5\rceil$ o que se alcance su borde hacia atrás desde alguno de los destinos en la duración $S$. El coste añadido es $\le Ce^{-dS}$. Si no ocurre el fallo local, las lecturas en la caja y en la recta coinciden.

### 6.3. De un gradiente a una celda

Para $n\ge1$ entero elegimos $s_j=n B^{\beta_j}$. Con $s=s_j$, $s_j\le S\le s_{j+1}$ y $B$ suficientemente grande, (25) da
$$
      s_j^2 A_j^2/S\ge n B^{3\beta_j/8}.
$$
El fallo local de (26) tiene probabilidad $\le C\exp(-d n B^{\beta_j/3})$ tras absorber el prefactor.

Si $s_k\le u<s_{k+1}$ el gradiente del plano en $u$ es a lo sumo $Y_u^{r_{k+1}}$ por el orden de §1.2. Fuera de los fallos locales se lo acota sucesivamente por $Y_{s_k}^{r_k},\ldots,Y_{s_0}^{r_0}$. Esta última variable es a lo sumo $C_0 n$ salvo un fallo inicial de probabilidad $Ce^{-dn}$, pues las dos alturas relativas a la entrada están acotadas por $(1+2a)L_{s_0}$ en sus respectivos destinos. Para $u<s_0$ basta este mismo argumento para el plano a duración $u$. El fallo inicial se prueba en caja de radio $Cn$ incluyendo que se alcance el borde. Para la otra cola se refleja el espacio. Sumando en $j$ resulta la cola exponencial en $n$ del enunciado.

Tomemos ahora $n$ diádico. Agrupamos el fallo inicial por el menor diádico $R\ge s_0$ y cada fallo de índice $j$ por el menor $R\ge s_{j+1}$, aun si $S=u<s_{j+1}$. En el primer grupo $n\ge R/(2B)$ y en el segundo $n B^{\beta_j/3}\ge (R/2)^{2/9}$. Por clase hay a lo sumo $C(1+\log(2+R))^2$ pares de índices. Definimos $E_R(z)$ tomando la unión sobre ellos, las dos aristas, los dos signos y todas las marcas de la celda, con el tiempo de lectura justo antes de cada marca. Por (4) la esperanza del número de marcas de fallo se calcula integrando las probabilidades a tiempos fijos, pues la prueba sólo usa el pasado estricto. La cota resultante es $\le C\exp(-d R^{1/5})$ y la localidad se conserva.
Si $U_z>C_0$ tomamos el mayor diádico $n$ con $C_0n<U_z$. Debe ocurrir un fallo de clase $R\ge n$, luego $U_z\le2C_0R$, lo que prueba (24).

## 7. Influencias de caminos elegidos en el ambiente

Trabajamos aún en la rama no constante y con $T\ge2$. Se admite información auxiliar independiente por celdas, incluyendo las variables usadas para generar sus marcas en §7.2. Sea $V_z\ge0$ medible en la celda y sus dos vecinas de la misma banda, con momentos de todo orden uniformemente acotados. Escribimos $N_z$ para el número de marcas de la celda completa, $B_z=1+N_z+U_z+V_z$ y $\mathcal C(\pi)$ para las celdas distintas donde el camino $\pi$ usa una marca en $(0,T]$, incluyendo saltos.

**Lema 7.** Para $p\ge1$ y destino fijo, el supremo sobre todos los caminos hacia ese destino cumple
$$
             \mathbb E\sup_\pi\sum_{z\in\mathcal C(\pi)} B_z^p\le C_p T.
 \tag{27}
$$
En particular para todo $p\ge1$,
$$
               \int_0^T\sum_i\mathbb E (D_{i,s}B_T)^p\,ds\le C_pT .
 \tag{28}
$$

### 7.1. Conteo con retornos

Agrandamos $E_R(z)$ por el evento $N_z+V_z>R$. Sigue valiendo la cota de pesos de (24) con $B_z$ en vez de $U_z$ cambiando $C_p$. La localidad tiene radio $CR$ y la probabilidad máxima $q_R$ es $\le C_l R^{-l}$ para todo $l>0$. Se usa aquí el supremo sobre celdas y se permite que $V_z$ dependa de $T$ con las mismas cotas.

Tomemos como destino cero. En $L_T\le DT$, con $D$ una constante grande, leemos los caminos desde $(0,\lfloor T\rfloor)$ hacia atrás y anotamos las primeras visitas a celdas usadas. En cualquier sublista la variación espacial es $\le DT$ y la temporal $\le T+1$. Para longitud $m\le DT$ hay a lo sumo
$$
             4^m \binom{\lfloor DT\rfloor+m}{m}
                      \binom{\lfloor T+1\rfloor+m}{m}
                      \le(C_D T^2/m^2)^m
$$
listas posibles, por composiciones de los módulos de los incrementos y elección de signos.

Sea $M_R$ la mayor longitud, entre todos esos caminos, de una sublista de celdas con fallo en clase $R$ separadas dos a dos por distancia supremo mayor que $2CR+2$. Para una lista determinista así separada hay independencia. Por unión,
$$
        \mathbb P(M_R\ge m,\ L_T\le DT)\le(C_D T^2 q_R/m^2)^m .
$$
Tomando $A=T\sqrt{C_D q_R}$ y sumando los mínimos entre uno y $(A/m)^{2m}$ se obtiene $\mathbb E[M_R\mathbf1_{\{L_T\le DT\}}]\le C A$. Para $A\le1/2$ basta una serie geométrica, y para $A>1/2$ se suma uno hasta $2A$ y una serie geométrica después. La eliminación sucesiva de vecindades muestra que una ruta visita a lo sumo $C R^2 M_R$ celdas distintas con fallo de esa clase. Como $\sum_R R^{p+2}\sqrt{q_R}<\infty$, esto da (27) en $L_T\le DT$.
En $lDT<L_T\le(l+1)DT$, $l\ge1$, la suma de $B_z^p$ en todo el recinto de radio espacial $(l+1)DT$ y duración $T$ tiene norma dos $\le C_p(l+1)T^2$ por (24) y la desigualdad triangular. Sumamos aplicando Cauchy–Schwarz con (3).

Por (4) el miembro izquierdo de (28) es la media de la suma de las pérdidas a potencia $p$ al borrar de a una las marcas de la configuración. Si el borrado baja la lectura, todo óptimo usa la marca. La pérdida es a lo sumo $1+U_z$ por la amplitud en el momento de la marca y la contracción en norma uniforme de las actualizaciones posteriores. Por tanto basta aplicar (27) con exponente $p+1$ para incluir $N_z$.

### 7.2. Codificación por bits

Usamos por celda una uniforme de conteo con los cuantiles de Poisson de media uno y una sucesión de uniformes de posición, tomando las $N_z$ primeras. Todas se producen con bits justos independientes. En la última banda pueden sobrar marcas después de $T$. Escribimos $\Delta_e F=F(\omega)-F(\omega^e)$ para el cambio al invertir un bit $e$ y $F=h_y(T)$ para la lectura en un sitio fijo.

Hay una cota $K_z$, del tipo de $V_z$, al número de bits de $z$ que pueden cambiar $F$ en una realización. En efecto, un bit de peso $2^{-j}$ del conteo sólo importa si la distancia de la uniforme al borde del intervalo de cuantiles es a lo sumo $2^{-j}$. Dado $N_z=n$, el intervalo tiene longitud $\mathrm e^{-1}/n!$ y la distancia relativa al borde más próximo es uniforme en $[0,1/2]$. El número de bits relevantes es a lo sumo una constante más el logaritmo en base dos del inverso de la distancia absoluta, con momentos finitos de todo orden tras promediar en $n$.

Para posiciones sólo importan las usadas y que puedan cruzar el tiempo de corte $T$ o la posición de otra marca de la celda o de una vecina. Las actualizaciones a distancia al menos dos conmutan, porque ninguna modifica una entrada de la otra. Se puede proceder en caja finita y luego usar estabilización simultáneamente para todas las inversiones por numerabilidad y conservación de la ley. Condicionalmente a los tres conteos, de suma $n$, la probabilidad de que la menor distancia relevante sea $\le2^{-j}$ es $\le C(1+n)^2 2^{-j}$. Se usa para todas las posiciones la misma profundidad máxima posible de bit según esa distancia. Al sumar esta cola, multiplicar por el número de posiciones y promediar en los conteos se obtiene la cota local $K_z$ con los momentos requeridos.

Sea $F^{[z]}$ la lectura sin marcas de la celda. Por monotonía $F(\omega^e)\ge F^{[z]}$ para todo bit de $z$. Si ocurre una disminución, cualquier óptimo elegido en $\omega$ usa $z$. Al omitir cada marca en el perfil modificado, la mayor diferencia de alturas entre ambos perfiles aumenta a lo sumo en la ganancia de esa marca en el perfil original. Entre omisiones hay contracción. Así $F-F^{[z]}\le N_z(1+U_z)$. Para $p=1,2$, por simetría de la inversión,
$$
 \begin{aligned}
     \sum_e\mathbb E|\Delta_e F|^p
      &=2\mathbb E\sum_e((\Delta_e F)^+)^p\\
      &\le 2\mathbb E\sup_\pi\sum_{z\in\mathcal C(\pi)}
                         K_z N_z^p(1+U_z)^p\le CT
 \end{aligned}
 \tag{29}
$$
por (27) con $V_z=K_z$.

### 7.3. Promedio espacial

Sea $f_n=\mathbb E[F\mid N_z=n]$ para una celda fija $z=(i,k)$. La sucesión es creciente por acoplamiento añadiendo una posición uniforme. Así
$$
 \begin{aligned}
  \mathbb E[F-F^{[z]}]
     &=\sum_{n\ge0}(f_{n+1}-f_n)\mathbb P(N_z\ge n+1)\\
     &\le(\mathrm e-1)\sum_{n\ge0}(f_{n+1}-f_n)\mathbb P(N_z=n)\\
     &=(\mathrm e-1)\int_{[k,k+1)\cap[0,T]}
                            \mathbb E D_{i,s}F\,ds .
 \end{aligned}
$$
La desigualdad usa $n!/(n+l)!\le1/l!$ para $l\ge1$. Por traslación y (8), al sumar sobre $i$ el resultado es a lo sumo $(\mathrm e-1)b'(T)\le C$ en cada banda.

Tomamos en los mismos relojes
$$
     L=\lfloor T^{1/4}\rfloor,\qquad
                  \bar F=L^{-1}\sum_{y=0}^{L-1} h_y(T).
$$
El lema 6 da $\|\bar F-B_T\|_2\le CL$ telescopando, y (29) vale para $\bar F$ por Jensen. Para $e$ en $z$ se cumple $\mathbb E|\Delta_e F|\le2\mathbb E[F-F^{[z]}]$. Al trasladar los $L$ destinos al origen, la celda $z$ ocupa $L$ sitios distintos de la misma banda. Por la estimación anterior y (29) con $p=1$ obtenemos
$$
       \sup_e\mathbb E|\Delta_e\bar F|\le C/L,\qquad
       \sum_e(\mathbb E|\Delta_e\bar F|)^2\le CT/L.
 \tag{30}
$$

## 8. Hipercontractividad y fin de la prueba

Identificamos cada bit con un signo simétrico. Para $0\le z\le1$, el operador $P_z$ promedia tras conservar cada signo con probabilidad $z$ y remuestrearlo con la probabilidad restante, independientemente. Demostramos que
$$
                 \|P_z f\|_2\le\|f\|_{1+z^2}.
 \tag{31}
$$
Para un signo $\omega$ y $1<p<2$, la segunda derivada de $\varphi(t)=(\mathbb E|a+t b\omega|^p)^{2/p}$ satisface
$$
   \varphi''(t)\ge 2(p-1)b^2(\mathbb E|a+t b\omega|^p)^{2/p-1}
                             \mathbb E|a+t b\omega|^{p-2}
                  \ge 2(p-1)b^2 .
$$
Se descarta un término no negativo y se usa la convexidad de $x^{(p-2)/p}$ en $x>0$. El caso $a=0$ es inmediato y los posibles ceros aislados del argumento se atraviesan por continuidad de la primera derivada. Por paridad e integración, $\varphi(1)\ge a^2+(p-1)b^2$. Esto da (31) para $p=1+z^2$ en un signo. Para dos grupos $x,y$ se aplica la desigualdad en $x$ al resultado del promedio en $y$, después
$$
             \|f\|_{L_y^2 L_x^p}\le\|f\|_{L_x^p L_y^2}
$$
por Minkowski, y finalmente la desigualdad en $y$. Se itera, se pasa por densidad a funciones de cuadrado integrable de una familia numerable y se incluyen los extremos por continuidad.

Sea $\partial_e f$ la semidiferencia de las secciones con signo positivo y negativo en $e$, función de los demás signos. Los productos de signos de conjuntos finitos son una base ortonormal, por independencia y aproximación mediante funciones de una cantidad finita de bits. El cuadrado de un coeficiente de grado $k\ge1$ tiene peso $k r^{k-1}$ en el integrando de la identidad
$$
            \operatorname{Var} f=
                         \int_0^1\sum_e\|P_{\sqrt r}\partial_e f\|_2^2\,dr ,
 \tag{32}
$$
pues $P_z$ multiplica por $z$ por cada signo que queda. Así (32) se sigue por integración y Tonelli.

Aplicamos (31) y (32) con $f=\bar F$. Para $\gamma=(1-r)/(1+r)$ interpolamos entre las normas uno y dos en (31), y luego usamos Hölder en la suma. Por (29), (30) y $2|\partial_e f|=|\Delta_e f|$ el integrando es a lo sumo
$$
      \left(\sum_e\|\partial_e f\|_1^2\right)^\gamma
      \left(\sum_e\|\partial_e f\|_2^2\right)^{1-\gamma}
                 \le CT L^{-\gamma}.
$$
Como $\gamma\ge(1-r)/2$, integrar da $CT/\log(1+L)$, incluyendo $L=1$ con una constante ajustada. En consecuencia,
$$
    \operatorname{Var}B_T
        \le2\operatorname{Var}\bar F+2\mathbb E|\bar F-B_T|^2
        \le C\,T/\log(2+T).
$$
Esto resuelve el caso de forma no constante. El otro quedó cubierto por (15) para $T$ grande. En cualquier intervalo acotado de tiempos basta (3) y $0\le B_T\le L_T$. Queda probado el teorema 1.

## Referencias y alcance

El teorema 1 corresponde a la recta entera con adhesión lateral. La mejora sobre la cota superior lineal es logarítmica. La prueba no presupone la existencia de equilibrios de pendiente ni la curvatura de la forma. Las referencias permiten comparar los modelos y rastrear las ideas empleadas.

**M. D. Penrose.** [Growth and roughness of the interface for ballistic deposition](https://arxiv.org/pdf/math/0608540), teorema 2.2. Su cota inferior logarítmica para la varianza incluye la regla aquí considerada.

**T. Sudijono.** [A Linear Variance Bound for Ballistic Deposition](https://arxiv.org/pdf/2609.24056), teorema 1.1. Para esta regla en toda dimensión espacial positiva obtiene una cota de orden $T$. En §3.1 del presente artículo usamos una exploración desde el destino con cambio de tiempo para rectas iniciales.

**S. Chatterjee.** [Superconcentration in surface growth](https://arxiv.org/pdf/2103.09199), §2.2. La aplicación a deposición balística es en tiempo discreto con actualización simultánea y alturas aleatorias de los ladrillos.

**G. Last y M. D. Penrose.** [Martingale representation for Poisson processes with applications to minimal variance hedging](https://arxiv.org/pdf/1001.3972), §3. La representación de §2 es un caso particular de la fórmula de Clark–Ocone para procesos de Poisson.

**C. Janjigian, F. Rassoul-Agha y T. Seppäläinen.** [Differentiability of the shape function in the planar corner growth model](https://arxiv.org/pdf/2611.33433), §§4–7. El argumento geométrico de cruces a distintas escalas en ese modelo motivó §5.

**I. Benjamini, G. Kalai y O. Schramm.** [First passage percolation has sublinear distance variance](https://arxiv.org/pdf/math/0203262), §§3–4. Antecedente del uso de traslaciones e influencias pequeñas en §§7–8.
