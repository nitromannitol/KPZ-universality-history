# La corriente de Euler en una sola realización

## 1. Los dos sentidos del tiempo

Usamos la construcción de [aproximación fuerte](fuerte.md). Dado el perfil en cero, completamos el pasado estacionario y tomamos en el futuro relojes independientes del pasado y del browniano. Con la misma ancla para todos los tiempos y posiciones definimos
$$
                A_i(t)=h_i(t)-h_0(0)+\rho i-v(\rho)t,
                          \qquad c=v'(\rho).
$$
Para algún $b>0$ uniforme en compactos interiores
$$
 \mathbb P\left\{\exists n\ge N:
      \sup_{|i|,|t|\le n}|A_i(t)-\sqrt\chi\,\mathcal B(i-ct)|
                                     > n^{1/2-b}\right\}
                         \le C N^{-b}.
 \tag{EulerFuerte}
$$
Aquí $n,N$ son enteros, $i$ entero y $t$ real. También se admite interpolación lineal de las alturas en espacio o bilineal a partir de las mallas enteras de espacio y tiempo.

En efecto, para tiempos enteros $t\ge0$ se compara $A_i(t)$ con $A_{i-\lfloor ct\rfloor}(0)$ por (Transporte) de [varianza](../varianza.md). Si $t<0$ se usa el mismo resultado hacia adelante, de $(i,t)$ a $(i+\lfloor -ct\rfloor,0)$. En ambos casos el costo tiene norma $q$ a lo sumo $C_q(1+|t|)^{1/3}$. Al tomar el máximo de los pares en la caja de radio $2n+2$, el costo es $\le C_q n^{1/3+2/q}$ en esa norma. Para los tiempos intermedios se encierra la altura sin centrar por monotonía, con costo fijo en el centrado. Las variaciones brownianas a distancia $\le4$ en radio $5n+10$ tienen supremo de norma $q$ a lo sumo $C_q n^{1/q}$ por subdivisión en intervalos de longitud acotada. Estas cotas cubren también los redondeos e interpolaciones.

Se usa (IBFuerte) en la caja de radio $5n+10$ y se toma $b<\min(a/2,1/24)$. Markov con $q$ suficientemente grande y la suma en tamaños diádicos dan (EulerFuerte), usando la cota en $2n$ para los tamaños entre $n$ y $2n$. Se conserva el argumento del browniano para **todas las lecturas juntas**. Por ejemplo, para $t>0$ las corrientes de la fila cero antes y después del ancla se aproximan usando respectivamente las dos ramas independientes, con varianza por tiempo $c\chi>v(\rho)$.

## 2. El conjunto de límites del logaritmo iterado

Definamos
$$
 \mathcal H=\left\{ f(x)=\int_0^x u(z)\,dz:\ 
                   u\in L^2(\mathbb R),\
                      \int_{\mathbb R} u(z)^2\,dz\le1\right\}.
$$
En una realización estacionaria, casi seguramente, para $n\to\infty$ entero los campos interpolados
$$
                 (x,s)\longmapsto
                  \frac{A_{nx}(ns)}{\sqrt{2\chi n\log\log n}}
$$
son relativamente compactos localmente en norma uniforme, y el conjunto exacto de límites es
$$
                 \big\{(x,s)\mapsto f(x-cs):f\in\mathcal H\big\}.
 \tag{StrassenEuler}
$$
Se usa $C_{\rm loc}$ para la interpolación bilineal y la convergencia uniforme en compactos de funciones localmente acotadas para las lecturas con saltos temporales. Todos los límites son continuos. Hay una sola restricción de energía para las dos ramas. En particular para cualquier dirección real $d$ la altura $A_{\lfloor dt\rfloor}(t)$ dividida por $\sqrt{2\chi t\log\log t}$ tiene límite superior $\sqrt{|d-c|}$ e inferior $-\sqrt{|d-c|}$, simultáneamente al tiempo $t\to\infty$. El paso de la malla al tiempo real admite $s=t/\lfloor t\rfloor\to1$ por compacidad y el error de (EulerFuerte). En la dirección $c$ esta escala pierde la fluctuación característica.

Damos la verificación browniana del principio de Strassen, con la convención bilateral de [Dümbgen, Wellner y Wolff, (2.1)](https://arxiv.org/pdf/1502.00320#page=3). Por (EulerFuerte) basta tratar $f_n(x)=\mathcal B(nx)/\sqrt{2n\log\log n}$. En un intervalo $[-D,D]$ con $D$ entero y una subdivisión uniforme finita que incluya cero, la energía del interpolante de $f_n$ es una variable $\chi^2$ con tantos grados de libertad como intervalos dividida por $2\log\log n$. Para $n=2^k$ su probabilidad de exceder $1+\epsilon$ es sumable en $k$ por la cola gamma. En una subdivisión de paso $h$, la probabilidad de que la oscilación en algún tramo exceda $\epsilon$ es $\le C(D/h)\exp(-d\epsilon^2\log\log n/h)$ por reflexión. Para cada $\epsilon$ racional positivo se toma $h$ suficientemente pequeño diádico. Se obtienen compacidad y la cota de energía uno en todo límite por las energías en todas las subdivisiones diádicas. En efecto las derivadas de los interpolantes tienen subsucesiones débilmente convergentes en $L^2$ y las integrales en intervalos convergen al incremento de la función. Se agota en $D$. Para tamaños $2^k\le n<2^{k+1}$ se usa $f_{2^k}$ en el argumento multiplicado por $n/2^k$, extrayendo ese cociente. La transformación del límite es $f(x)\mapsto f(ax)/\sqrt a$ para $a\in[1,2]$, que conserva la energía.

Para el recíproco basta aproximar, en cada caja $[-D,D]$, una lista numerable densa de funciones poligonales ancladas con energía $E<1$. Esta densidad en $\mathcal H$ para la convergencia en compactos se obtiene por truncación y aproximación de las derivadas con funciones escalonadas, reduciendo antes su norma si hace falta. Elijamos $p>1$ con $pE<1$ y $n_k=\lfloor \exp(k^p)\rfloor$. En $[-D n_k,D n_k]$ se conserva sólo el movimiento a partir de $\pm D n_{k-1}$ en cada uno de los dos intervalos exteriores, restando su valor inicial y poniendo cero en el centro. Estos procesos son independientes entre $k$. Tras normalizar como $f_{n_k}$, lo retirado tiende a cero casi seguramente en norma uniforme por la compacidad ya probada y $n_{k-1}/n_k\to0$.

También ponemos a cero la derivada de la función elegida en $[-D n_{k-1}/n_k,D n_{k-1}/n_k]$ y se integra desde cero. El cambio uniforme tiende a cero y la energía no aumenta. La probabilidad de una bola de radio fijo alrededor de esta nueva función para el proceso exterior normalizado es al menos
$$
                    \tfrac12 \exp(-E\log\log n_k)
$$
para $k$ grande. En efecto por traslación gaussiana de los incrementos en los tramos lineales se paga la exponencial de la mitad de la energía del corrimiento con signo negativo en unidades brownianas. Los puentes entre extremos quedan iguales tras restar las interpolaciones lineales. El factor lineal en el exponente da al menos uno en media condicionada a la bola centrada, por simetría y Jensen. La probabilidad de esa bola centrada tiende a uno por la normalización. La suma diverge. Por independencia, Borel–Cantelli, numerabilidad y selección diagonal se obtiene la inclusión inversa en todos los compactos. La evaluación en $d-c$ tiene extremos $\pm\sqrt{|d-c|}$ por Cauchy–Schwarz y por las derivadas constantes en el intervalo que une cero con ese punto.

## 3. Las ventanas con oscilación pequeña

También se transfiere la otra ley del logaritmo iterado, en la convención de [Chung para una rama](https://faculty.washington.edu/jonw/COURSES/520s/521/bk521reJaw2012.pdf#page=191). Para todo compacto convexo $K\subset\mathbb R^2$ que contiene al origen, sean $-D_-$ y $D_+$ los extremos de $\{x-cs:(x,s)\in K\}$. Con las mismas interpolaciones, casi seguramente
$$
         \liminf_n\sqrt{\frac{\log\log n}{\chi n}}\,
              \sup_{(x,s)\in K}|A_{nx}(ns)|
                    = \frac{\pi}{\sqrt8}\sqrt{D_-+D_+}.
 \tag{ChungEuler}
$$
Por ejemplo el máximo sobre el perfil en $[-n,n]$ tiene aquí constante $\pi/2$. Para las corrientes de la fila cero en $[0,n]$ es $\pi\sqrt{c/8}$.

En efecto el error de (EulerFuerte) es despreciable. La imagen del compacto es todo el intervalo y basta mirar $M(t)=\sup_{-D_- t\le x\le D_+ t}|\mathcal B(x)|$. Si el largo es cero se termina. En otro caso, con $\alpha=\pi^2(D_-+D_+)/8$,
$$
             \mathbb P(M(1)\le h)\asymp \exp(-\alpha/h^2)
                   \qquad(h\downarrow0).
$$
Para una rama de duración $D>0$ la probabilidad es la supervivencia desde cero en $(-1,1)$ hasta $D/h^2$. La serie de cosenos del dato uno con frontera nula, evolucionada por $\tfrac12\partial_{xx}$ y evaluada en cero, da
$$
    \frac4\pi\sum_{j\ge0}\frac{(-1)^j}{2j+1}
                \exp\big(-\pi^2(2j+1)^2D/(8h^2)\big).
$$
El primer término domina, y las dos ramas aportan por producto. Una rama de duración cero da uno.

Para $b<\sqrt\alpha$ positivo, por cambio de escala la probabilidad de $M(t)\le b\sqrt{t/\log\log t}$ es sumable en $t=q^k$ con $q>1$. Por monotonía entre estos tiempos y luego $q\downarrow1$ se prueba la cota inferior del límite inferior. Para $b>\sqrt\alpha$ se elige $p>1$ con $p\alpha/b^2<1$ y los enteros $n_k$ de §2. Se conservan en cada rama sólo los incrementos en el tramo exterior nuevo. Por independencia de los tramos y la cota anterior las probabilidades de quedar con máximo $\le b\sqrt{n_k/\log\log n_k}$ tienen suma infinita, pues las duraciones se han acortado. La parte retirada es a lo sumo $M(n_{k-1})=O(\sqrt{n_{k-1}\log\log n_{k-1}})$ por §2, despreciable en la escala pedida porque $p>1$. Borel–Cantelli da la otra cota. Por monotonía en cada extremo y aproximación por racionales, incluyendo cero, el resultado se puede usar simultáneamente para todos esos $K$.
