# Densidad uniforme para dos perfiles y probabilidad de una desviación inferior

**13 de diciembre de 2026.** Se mejora [38, (1)] sin recurrir a la estimación de pisos en el máximo. El argumento usa logconcavidad de la función de distribución y asociación de las restricciones superiores en cajas de tiempos. El punto que requiere una cota nueva es la probabilidad de que **todas** las trayectorias den un valor bajo, uniformemente en el número de filas.

## 1. Enunciado

Sea $P_m$ de [28, (1)] y $P_\infty=\mathcal S$ la hoja de Airy parabólica. Sean $f,g$ semicontinuos superiores de máximos reales, admitiéndose el valor $-\infty$, con soportes en dos intervalos de longitud a lo sumo uno de centros $x_*,y_*$. Hay constantes absolutas $m_*,C$ tales que si $m\ge m_*$ y
$$
                  1/2\le 1+2(y_*-x_*)m^{-1/3}\le 2
$$
con $m^{-1/3}=0$ en el caso infinito, entonces para todo $u>0$,
$$
       \sup_v\Pr\{ f\star P_m\star g\in[v,v+u]\}\le C u .       \tag{1}
$$
La cota es uniforme incluso para perfiles aleatorios y umbral conjuntamente independientes del núcleo, por condicionamiento. Para soportes en intervalos de longitud $\le R$ con $R\ge1$ se puede tomar $CR^2 u$ si la condición sobre centros se verifica para las piezas de una cubierta por intervalos cerrados de longitud a lo sumo uno, a razón de a lo sumo $1+\lceil R\rceil$ por lado. Basta ensayar en qué par de piezas se realiza el máximo, omitiendo las restricciones vacías.

Una estimación usada en la prueba tiene interés por separado. Para todo $m\ge m_*$, incluido infinito, y todo $r\ge0$,
$$
        \Pr\{\sup_{[-1,1]^2}P_m\le-r\}
                    \ge \exp\{-C(1+r)^3\}.                       \tag{2}
$$
Las dos cotas se prueban primero para $m$ finito. Como en [38, §1] se reducen los dos intervalos de (1) a $[-1,1]$. En efecto normalizar el tiempo por la duración del par central lleva las coordenadas a $(x-x_*)/t_0,(y-y_*)/t_0$ con $t_0=1+2(y_*-x_*)m^{-1/3}$. El cambio de centro es afín y se reparte entre perfiles, y el núcleo nuevo está multiplicado por $\sqrt{t_0}$. Se puede restar a cada perfil su máximo ajustando el umbral. Así, en la demostración de (1) suponemos $\max f=\max g=0$ en el cuadrado fijo.

## 2. Control de una caja de una franja

Escribamos $\psi(z)=z^2/(1+|z|)$, convexa, par y nula en cero. Para $d$ filas definimos
$$
 Q_d(x,y)=P_d(x,y)+c_0\psi(y-x),\qquad
 T=1+2(y-x)d^{-1/3}.
$$
Tomamos $P_d=-\infty$ si $T<0$. Para $T=0$ el peso sin centrar es cero. Existen $c_0>0$, $d_0$ entero, $\delta\in(0,1)$ y $p_0>0$ tales que, en todo cuadrado $B$ de lados paralelos a los ejes, longitud $\delta$ y centro $(a,b)$, con $d\ge d_0$,
$$
 \begin{split}
       \Pr\{\sup_B Q_d\le -1\}&\ge p_0,\\
       \Pr\{\sup_B Q_d> -1+h\}&\le C_p(1+|b-a|+h)^{-p}
                                      \qquad(h\ge0,\ p\ge1).    \tag{3}
 \end{split}
$$
Los supremos se restringen a la parte de duración no negativa. Una caja enteramente inviable no impone ninguna restricción.

Para abreviar escribamos $D=|b-a|$ y $T_*=1+2(b-a)d^{-1/3}$. La pérdida determinista en las unidades de [28, (1)] es
$$
 J_d(z)=d^{2/3}\left(\sqrt{1+2zd^{-1/3}}-1\right)^2
       =\frac{4z^2}{(1+\sqrt{1+2zd^{-1/3}})^2}\ge \psi(z) .
                                                                    \tag{4}
$$
La última desigualdad sigue de $(1+\sqrt T)^2\le2(1+T)$. El residuo sobre la forma es $P_d(x,y)+J_d(y-x)$, de ley $\sqrt T\,P_d(0,0)$ en cada punto admisible.

Si $D\le d^{1/3}/8$, todas las duraciones están en $[1/2,2]$ para $d$ grande y lado $\le1$. El supremo del módulo del residuo en la caja tiene momentos uniformes de todo orden fijo. En efecto, por traslación y cambio de tiempo, tiene la ley del supremo en las coordenadas
$$
 x'=(x-a)/T_*,\qquad y'=(y-b)/T_*
$$
del módulo de $\sqrt{T_*}(P_d(x',y')+J_d(y'-x'))$. La estimación en este compacto se sigue de [DOV, Teo. 1.3 y Prop. 10.6], como en [44, §4]. Con $c_0=1/4$, (4) da la segunda línea de (3), usando momentos y que $\psi(z)\ge |z|-1$.

Para $D>d^{1/3}/8$ extendemos todas las trayectorias de la caja al tiempo de entrada mínimo y al de salida máximo. Si la caja tiene parte admisible, la duración extendida $T_+$ es no negativa y corresponde a la diferencia $z_+=b-a+\delta$. La extensión se hace sólo en la primera y la última fila del recorrido. Por oscilación de esos dos brownianos,
$$
   \sup_B P_d\le -J_d(z_+)+\sqrt{T_+}\,\chi_d
                                      +4d^{1/3}+W .
$$
Aquí $\chi_d$ tiene la ley de $P_d(0,0)$ si $T_+>0$, y el término que la contiene se omite si $T_+=0$. La variación de la parte lineal del centro es a lo sumo $4\delta d^{1/3}$. La variable no negativa $W$ tiene momentos uniformes de todo orden pues los dos intervalos de oscilación tienen longitudes $\le2d^{-1/3}$ antes del factor $d^{1/6}$. No hace falta independencia.

Por (4), $J_d(z_+)\ge cD d^{1/3}$ en este rango si $d_0$ es grande. En efecto $|z_+|\ge D/2$ y el denominador es $\le C D d^{-1/3}$. Así los sumandos $4d^{1/3}$, $c_0\sup_B\psi(y-x)$ y la unidad se absorben en la mitad de $J_d(z_+)$ aumentando $d_0$. Como $\sqrt{T_+}\le C\sqrt{1+D}$ y $\chi_d$ tiene momentos uniformes por [DOV, Teo. 2.5], se obtiene la segunda línea de (3) con momentos de orden $2p$. La prueba vale para cualquier lado $\le1$.

Por esa cota, para $D$ mayor que una constante absoluta hay probabilidad al menos $1/2$ en la primera línea de (3). En el rango acotado restante, aumentando $d_0$ se tiene $1/2\le T_*\le 2$. En las coordenadas primadas basta que
$$
                \sup_{[-\delta,\delta]^2}(P_d+J_d)<-2 ,
$$
donde $J_d$ se evalúa en la diferencia de argumentos. En efecto (4) absorbe la penalización añadida y $2\sqrt{T_*}>1$. Por [DOV, Def. 1.2 y Teo. 2.3], $\mathcal S(0,0)$ tiene la ley GUE de Tracy–Widom. Que $\Pr\{\mathcal S(0,0)<-4\}>0$ se sigue por ejemplo de [Tracy y Widom, *Airy Kernel and Painlevé II*, (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7), cuya integral es finita en todo punto real. Por continuidad, para $\delta$ suficientemente chico hay probabilidad positiva de que el supremo de $\mathcal S(x,y)+(y-x)^2$ en ese cuadrado sea menor que $-3$. Ahora se usan [DOV, Teo. 1.3] y la convergencia localmente uniforme de $J_d(z)$ a $z^2$. Esto fija $p_0$ y el último aumento de $d_0$ en (3).
## 3. Asociación y una restricción en toda la franja

Para $\varepsilon>0$ fijo y entero $k\ge1$, la probabilidad de que simultáneamente en todo $x,y$ se tenga
$$
       P_d(x,y)\le -1-c_0\psi(y-x)+\varepsilon\psi(x/k)          \tag{5}
$$
es al menos $\exp(-C_\varepsilon k)$ para cualquier $d\ge d_0$. En efecto, cubrimos el plano con los cuadrados de lado $\delta$ de centros $(a,b)\in\delta\mathbb Z^2$. En cada uno imponemos que $\sup_B Q_d\le-1+h$, tomando $h=\varepsilon\inf_B\psi(x/k)$. La probabilidad de éxito es al menos $p_0$, con fallo a lo sumo
$$
                    C_{p,\varepsilon}
                         (1+|b-a|+|a|/k)^{-p}.
$$
Se aplicó (3) junto con $\psi(z)\ge |z|-1$. Para $p>2$ la suma de los fallos es $\le C_\varepsilon k$, sumando primero en $b-a$ y luego en $a$.

Las restricciones están asociadas positivamente. Justificamos este uso pese a los extremos continuos y a los solapamientos. Para un número finito de cajas interpolamos linealmente cada browniano en una malla común de un compacto de tiempos que contenga todos los intervalos relevantes. Se puede restar el valor del movimiento en la primera punta de la malla. Un incremento a lo largo de un intervalo orientado hacia el futuro es combinación lineal con coeficientes no negativos de los incrementos de la malla, incluso en tiempos negativos. Cada supremo es por tanto creciente en el vector de incrementos independientes. Funciones acotadas del mismo sentido de monotonía tienen covarianza no negativa, por la fórmula con dos copias independientes en una coordenada e inducción condicionando en las demás. Se itera para productos de funciones no negativas decrecientes.

Aplicamos primero la desigualdad con funciones continuas decrecientes de cada supremo que interpolan entre uno en el umbral y cero un poco por encima. Las interpolaciones de caminos convergen uniformemente casi seguramente. El error en cualquier supremo no supera $2d$ veces el máximo error de los movimientos por $d^{1/6}$. Se pasa primero al límite en la malla y después en las aproximaciones de los indicadores cerrados por convergencia acotada. Se obtiene una minoración por el producto de las probabilidades, sin suponer que los supremos eviten átomos. Como $-\log p\le (1-p)/p_0$ para $p\ge p_0$, se puede agotar la familia numerable con el costo anunciado. Esto prueba la estimación de (5).

## 4. Composición de las restricciones y demostración de (2)

Si $m\ge2d_0 k$, dividamos las $m$ filas en $k$ grupos sucesivos de alturas equilibradas $d_i$ y escribamos
$$
    \beta_i=(d_i/m)^{1/3}=k^{-1/3}a_i,\qquad
               2^{-1/3}\le a_i\le 2^{1/3}.
$$
El tiempo del corte $i$ se escribe
$$
            \frac{d_1+\cdots+d_i}{m}
                  +2m^{-1/3} k^{-2/3} X_i ,
$$
incluidas las puntas $X_0=k^{2/3}x$ y $X_k=k^{2/3}y$. Al optimizar con cortes fijos el valor centrado es
$$
   k^{-1/3}\sum_{i=1}^k a_i
           P_{d_i}^{(i)}(X_{i-1}/a_i^2,X_i/a_i^2).              \tag{6}
$$
En efecto cada duración se mide con la unidad $d_i/m$, las partes constantes del centro suman $2\sqrt m$ antes de normalizar y las partes lineales telescopan. Los núcleos completos en (6) son independientes por disjunción de filas.

Imponemos (5) en cada grupo. Por §3 se paga probabilidad al menos $\exp(-C_\varepsilon k^2)$. Para $b$ en un compacto positivo, $\psi(bz)$ está entre $\min(b,b^2)\psi(z)$ y $\max(b,b^2)\psi(z)$. Luego la suma de (6) antes del factor $k^{-1/3}$ está acotada por
$$
       -c_1 k-c_2\sum_{i=1}^k\psi(X_i-X_{i-1})
                    +C_1\varepsilon\sum_{i=1}^k\psi(X_{i-1}/k).
$$
Los tres coeficientes son positivos y absolutos. Por convexidad y $\psi(2z)\le4\psi(z)$,
$$
 \begin{split}
 \psi(X_{i-1}/k)
    &\le 2\psi(X_0/k)+2\psi((X_{i-1}-X_0)/k)\\
    &\le 2+\frac2k\sum_{j<i}\psi(X_j-X_{j-1})
                               \qquad (|x|\le1).
 \end{split}
$$
Para la última línea se completó la lista de incrementos con ceros hasta longitud $k$. Fijamos $\varepsilon$ tan chico que la cota de (6) sea $\le -c_1 k^{2/3}/2$ para todos los cortes. Esto incluye tiempos parciales arbitrariamente largos respecto de la duración del grupo y duraciones nulas. Se elige $k=\lceil C_2(1+r)^{3/2}\rceil$ con $C_2$ suficiente. Resulta (2) cuando $m\ge2d_0 k$.

En el caso $m_* \le m<2d_0 k$, tomemos $m_*$ tal que $2m^{-1/3}\le1/8$. Toda trayectoria del cuadrado recorre el intervalo temporal $J=[1/4,3/4]$ en su totalidad. Proyectemos los movimientos $B_j$ sobre
$$
                 Z=(m|J|)^{-1/2}\sum_{j=1}^m
                                 (B_j(3/4)-B_j(1/4)).
$$
La variable $Z$ es normal estándar. El residuo es independiente de $Z$ y el aporte de la proyección al valor de cada trayectoria es $\sqrt{|J|}m^{-1/3}Z$, ya que la suma de las longitudes recorridas en $J$ es $|J|$. Por tanto el supremo de (2) tiene forma
$$
                    W_m+\sqrt{|J|}m^{-1/3}Z,\qquad W_m\perp Z.
$$
El supremo es tenso uniformemente en $m$ por [DOV, Teo. 1.3], así que $\Pr\{W_m\le C_3\}\ge1/2$ para una constante. Por la cola normal, integrando por ejemplo en un intervalo de longitud uno, la probabilidad de (2) está minorada por $\exp(-C m^{2/3}(1+r)^2)$. Esto basta porque $m\le C'(1+r)^{3/2}$. En todo el argumento se puede aumentar $m_*$ por una constante absoluta.
## 5. Logconcavidad de la distribución y demostración de (1)

Pongamos $M=f\star P_m\star g$ en el cuadrado fijo, con ambos máximos de perfil iguales a cero, y $F(v)=\Pr\{M\le v\}$. Por (2), $F$ es estrictamente positiva en toda la recta y
$$
                 -\log F(v)\le C(1+|v\wedge0|)^3 .
                                                                    \tag{7}
$$
Por otro lado, fijando como testigos sendos máximos de los perfiles,
$$
                 F(-r)\le C e^{-c r^{3/2}}\qquad(r\ge0)           \tag{8}
$$
por (4), la duración acotada por arriba y separada de cero y [DOV, Teo. 2.5].

La función $F$ es logcóncava. En efecto, en la interpolación por mallas de §3 el funcional $M_n$ es convexo en el vector $z$ de los incrementos puesto que es un supremo de funciones afines. Es real y continuo, por la cota de errores del mismo apartado. Si $\phi_n$ es la densidad gaussiana del vector, para cada $q>0$ la función
$$
             (z,v)\longmapsto
             \phi_n(z)\exp\{-q(M_n(z)-v)_+\}
$$
es logcóncava. Por marginalización lo mismo vale para su integral en $z$. Aquí basta la siguiente prueba del principio de Prékopa para densidades positivas continuas con mayorante gaussiana en las variables de integración. Se integra una coordenada por vez. Sean $A,B$ las secciones en dos puntos y $H$ la sección en su interpolado de peso $\theta\in(0,1)$ para el segundo punto. El transporte creciente $T$ entre las secciones normalizadas satisface
$$
             B(T(x))T'(x)=A(x)\frac{\int B}{\int A}
$$
por igualdad de las distribuciones acumuladas. El cambio de variable $y=(1-\theta)x+\theta T(x)$ recorre la recta y tiene derivada al menos $T'(x)^\theta$. Por logconcavidad,
$$
      \int H\ge\int A(x)^{1-\theta}B(T(x))^\theta T'(x)^\theta\,dx
                  =(\int A)^{1-\theta}(\int B)^\theta .
$$
Se itera usando continuidad por la mayorante. Tomando primero $n\to\infty$ y luego $q\to\infty$, la convergencia acotada de las esperanzas da $F$ como límite puntual de funciones logcóncavas, lo que prueba la afirmación.

Al ser finita y cóncava, $\log F$ es localmente Lipschitz. Casi en todo $v$,
$$
 0\le F'(v)
    \le F(v)\big(\log F(v)-\log F(v-1)\big)
    \le F(v)(-\log F(v-1))\le C
$$
por (7)–(8). Esto da (1) por continuidad absoluta local, sin presuponer la existencia de densidad. La logconcavidad se usa para perfiles deterministas, antes de tomar mezclas.

Por [DOV, Teo. 1.3], los funcionales de máximo con perfiles fijos en compactos convergen en ley al aplicarlos a $P_m$ porque son 1-Lipschitz en norma uniforme. En (1) se pasa por un intervalo abierto apenas mayor y se disminuye su longitud hasta $u$. En (2) se usa directamente el cerrado $(-\infty,-r]$. Queda incluido $m=\infty$.

La constante en (1) no depende de los módulos de continuidad ni de las formas de los soportes de los perfiles. Tampoco se ha usado que la ley conjunta de las alturas en una caja tenga una densidad. El costo de cubrir ventanas grandes es una unión sobre subcajas y los perfiles se mantienen independientes de la franja que aporta la regularización.
