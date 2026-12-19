# 003 · Una restricción cuantitativa a la concentración de los apoyos

14 de diciembre de 2026, versión 1. Regla lateral bilateral con semilla y premios de caminos de 001 v2 §1. Ley ordinaria de Poisson. Usamos sólo 002 v2 §§1–4. La estrategia de cruces y tiempos libres procede de [Janjigian, Rassoul-Agha y Seppäläinen, §§4–7](https://arxiv.org/pdf/2611.33433) para otro modelo y de la adaptación unilateral de `../avances/objetivo_2/forma/{cruces,extremos,diferenciabilidad}.md` (copia del 14 de diciembre). Aquí los apoyos son aproximados, las escalas finitas, y se usan dos conexiones a puntos fijos para comparar una sola esperanza.

## 1. Enunciado

En $(-1,1)$ sea $R=-g'_+$, no decreciente y continua por la derecha, y $\mu=dR$ su medida de Stieltjes. La familia de minimizadores de $v(r)-rc$ es $[R(c-),R(c)]$. Son precisamente los negativos de las superpendientes de $g$ por la dualidad de 002 §1. Escribimos $B(c,d)=[c-d,c+d]$.

**Proposición.** En cada compacto interior existe $\rho_0>0$ tal que para $0<\rho<\rho_0$ y $c$ en el compacto,
$$
 \mu(B(c,\rho^{1000}))\ge \rho^{1/10000}
 \quad\Longrightarrow\quad
 \mu(B(c,\rho)\setminus B(c,\rho^{1000}))>\rho^{1/4}.
 \tag{13}
$$

Supongamos, en una sucesión $\rho\downarrow0$, que se cumple la premisa y falla la conclusión. Pongamos
$$
 m=\rho^{1/10000},\quad d_0=\rho^{1000},\quad
 r_-=R((c-d_0)-),\quad r_+=R(c+d_0),\quad
 r_0=(r_++r_-)/2,\quad \sigma=(r_+-r_-)/2\ge m/2 .
$$
Las pendientes están acotadas en un compacto ampliado. Para todo $r\in[r_-,r_+]$ vale
$$
 0\le v(r)-rc-g(c)\le C d_0 .
 \tag{14}
$$
Basta verificarlo en los extremos por convexidad, usando que son apoyos a distancia $d_0$. Para $\xi=\pm1$, $0\le z\le\rho$,
$$
                 g(c+\xi z)\ge g(c)-r_\xi\,\xi z-\rho^{1/4}z .
 \tag{15}
$$
Se integra la derivada y se usa el control en la corona exterior. En la parte interior basta el orden de pendientes.

En un camino $X$ en $[a,b]$ escribimos $y(u)=X(u)-cu$ y $Z_r=W-g(c)(b-a)+r(y(b)-y(a))$ para su premio $W$ con corrección afín. Es aditivo incluso partiendo en una marca. Sólo cuentan marcas del intervalo abierto por la izquierda.

## 2. Cruces entre tiempos fijos

Para $\rho^{-6}\le s\le\rho^{-80}$, $0<n\le 10s^3$, en cualquier tubo $|y-z|\le 8s$ sobre un intervalo fijo de duración $n$, con ambos sitios extremos libres, vale para $\xi=\pm1$
$$
 \mathbb P\{\exists X\text{ contenido en el tubo con } Z_{r_\xi}>m s/1000\}
                 \le \rho^{1/20}.
 \tag{16}
$$
La misma afirmación para $r_0$ vale con el doble por linealidad.

Supongamos una probabilidad mayor. Anteponemos y posponemos intervalos de duración $d=\rho^{-2}s$, iniciando en $(0,0)$. En el intervalo central colocamos $M=\lceil\rho^{-1/10}\rceil$ traslados del tubo con centros transversales a distancia a lo sumo uno de $\xi 30ks$, $1\le k\le M$. Las traslaciones espaciales se eligen enteras para reproducir la prueba original tras trasladar el tiempo. Los tubos son disjuntos y los cruces se deciden con las marcas interiores, ya que una trayectoria sólo necesita las marcas de sus posiciones inmediatamente posteriores. Salvo probabilidad $\le \exp(-\rho^{-1/20})$ hay un cruce exitoso. Fijamos como destino final el entero más cercano a $c(n+2d)+\xi 30(M+1)s$.

Los desplazamientos transversales $b$ de las dos conexiones a cada posible extremo de cada tubo cumplen $0<\xi b\le C M s$ y $|b|/d\le\rho$. Por (15) su premio de forma da $Z_{r_\xi}\ge-C\rho^{1/4}Ms$. Por (10) de 002, en todas las conexiones a la vez podemos pedir $Z_{r_\xi}\ge-ms/4000$ salvo error menor que cualquier potencia de $\rho$. En efecto $\rho^{1/4}M=o(m)$, hay sólo polinomialmente muchas parejas en $\rho^{-1}$ y $(ms)^2/d=m^2\rho^2 s\ge \rho^{-4+2/10000}$. El total lleva $Z_{r_\xi}>ms/2000$. La diferencia entre la corrección usada y la de $v(r_\xi)$ es $O(d_0(n+2d))=o(ms)$ por (14). En el fallo, el premio afín libre de ese destino es al menos cero por permanencia, con pérdida $O(n+2d)$ respecto a la velocidad correspondiente. La esperanza del premio afín superaría $(n+2d)v(r_\xi)$, contradiciendo la definición de 002. Esto prueba (16).

## 3. Primer tiempo de cruce raro y escala elegida

Fijemos $q_0\in(0,1/2)$ suficientemente pequeño, independiente de los parámetros, como en §6. Para $s$ diádico en el rango anterior sea $P_s(n)$ la probabilidad de un camino en $[0,n]$, $|y|\le3s$, con $Z_{r_0}\ge-\sigma s$. Sea $N(s)$ el primer entero positivo con $P_s(n)\le q_0$. Se cumple
$$
                          s<N(s)\le s^3 .
 \tag{17}
$$
Para $n\le s$ basta permanecer en cero si $n\le c_1 m s$ con $c_1$ pequeño. En otro caso se va desde cero al entero más próximo a $cn$ con pérdida menor que $\sigma s$ por (10), uniforme pues puede pedirse un error de tamaño $c_2 m n$ con $c_2$ pequeño y $m^2 n\to\infty$ a tasa de potencia. Salvo fallo exponencial en $s$, ningún camino desde cero en tiempo $\le s$ alcanza distancia mayor que $2s$ por los frentes de Poisson, lo que garantiza el confinamiento aun con retornos.

En $n=s^3$ se agrega dentro del tubo un proceso independiente de tasa $(\sigma+2)s^{-2}$. La densidad respecto de la ley inicial en ese volumen $V$ tiene segundo momento $\exp(V(\sigma+2)^2s^{-4})\le C$ por la serie de Poisson. Condicionando en el ambiente inicial, cualquier camino elegido mediblemente en el éxito gana por permanencia una Poisson de media $(\sigma+2)s$. El camino se selecciona antes de agregar las marcas, enumerando las sublistas de una caja finita. Salvo error exponencial en $s$ pasa a tener $Z_{r_0}>ms/1000$. Por Cauchy y (16), $P_s(s^3)(1-o(1))\le C\rho^{1/40}$, lo que basta.

Tomemos $s$ minimizante de $N(s)/s^4$ en el rango diádico y $n=N(s)$. El valor del cociente es $\le 2\rho^{80}$ evaluando en el mayor ancho. Como $N(s)\ge1$, $s\ge 2^{-1/4}\rho^{-20}$. Para $s_j=2^{-j}s$ aún en el rango se tiene
$$
                        N(s_j)\ge 2^{-4j}n .
 \tag{18}
$$
En lo sucesivo sólo se usa este ancho elegido y sus subescalas.

## 4. Extensión a tiempos libres

Afirmamos que en cualquier caja temporal de largo $3n$ y radio transversal $3s$,
$$
 \mathbb P\{\exists\text{ subintervalo y camino contenido en él y en la caja},
                 \ \max_{\xi=\pm1} Z_{r_\xi}>\sigma s/4\}=o(1).
 \tag{19}
$$
La caja puede trasladarse arbitrariamente con centro transversal fijo. Basta tratar tiempo inicial cero y $|y|\le4s$ por traslaciones temporales y espaciales enteras en la segunda coordenada. Se pueden añadir relojes de Poisson fuera de la caja y en tiempos negativos. Todos los eventos de existencia de caminos aquí son medibles. En una región acotada se enumeran las sublistas y los saltos elegidos. Entre marcas el desvío transversal es afín. El confinamiento y el premio comparado con una constante imponen un número finito de desigualdades lineales estrictas o débiles en los dos tiempos libres, eliminables por comparación de extremos.

Tomemos $3n\le2^h<6n$, $l_j=2^{h-5j}$ y
$$
 J=\lceil 10^{-3}\log_2(1/\rho)\rceil,\qquad
 j_*=\max\{j:l_j\ge s^{9/10}\}.
$$
Para $\rho$ pequeño, $j_*>J$ porque $n>s$ y $s\ge2^{-1/4}\rho^{-20}$. Se tiene $2^{j_*}\le C s^{21/50}$, $s_{j_*}\ge C^{-1}s^{29/50}\ge\rho^{-6}$, y $l_{j_*}<32s^{9/10}$. Para $J\le j\le j_*$, (18) da $l_j<2^{-4j}n\le N(s_j)$.

Fijemos $\zeta>0$ tan pequeño que $[c-5\zeta,c+5\zeta]$ esté en un compacto interior fijo. Para cada intervalo de malla $[t,t+l_j]$ de paso $l_j$ en $[-2^{h+1},3\cdot2^h]$ y cada centro $b$ múltiplo de $d_j=\min(s_j,\zeta l_j)$ con $|b|\le 6s$, pedimos que entre todas las parejas de extremos con $|y-b|\le 2d_j$ en ambos tiempos haya una conexión tal que
$$
 \min_\xi Z_{r_\xi}\ge -C(j+1)s_j,\qquad
       |y(w)-b|\le C(j+1)s_j
 \tag{20}
$$
en toda la conexión. Hay a lo sumo $C2^{10j}$ pruebas de intervalo y centro porque $n\ge s$. Las parejas posibles para cada una son polinomialmente muchas en $s$.

Para verificarlo, fijemos $M_j=\lceil A(j+1)\rceil$, $\lambda_j=\lceil B(j+1)s_j\rceil$, primero con $A$ tan grande que $\sum_{j\ge J}2^{10j}(1-q_0)^{M_j}=o(1)$, luego $B$ tan grande que $(8M_j+7)s_j+2\le\zeta\lambda_j$. Para $l_j\le2\lambda_j$ se conectan los extremos por saltos monótonos con velocidad de desplazamiento en $[c-4\zeta,c+4\zeta]$, salvo error $\le C e^{-d l_j}$ por pareja. El premio sin centrar es no negativo y tanto la desviación como la pérdida son $O(l_j)$ además del desplazamiento inicial $\le2d_j$. Para $l_j>2\lambda_j$ se dejan dos intervalos extremos de largo $\lambda_j$. En el central de duración entera positiva menor que $N(s_j)$ se prueban $M_j$ copias de $P_{s_j}$ en tubos de centros a distancia a lo sumo uno de $b+8ks_j$, $1\le k\le M_j$, por traslación entera espacial y la correspondiente traslación de tiempo. Son independientes y cada una tiene probabilidad mayor que $q_0$. El éxito de una sola da el tramo central con $Z_{r_0}\ge-\sigma s_j$, de modo que los dos apoyos pierden a lo sumo $7\sigma s_j$. Los dos conectores se piden para todos los extremos posibles por saltos monótonos, con diferencia respecto a $c$ en velocidad $\le\zeta$. Su pérdida y desvío son $O(\lambda_j)$. Los errores exponenciales se suman sobre todas las elecciones, pues las longitudes de los conectores usados son al menos una potencia positiva de $s$. Esto demuestra (20) simultáneamente con probabilidad $1-o(1)$.

Para prolongar un extremo $(X(u),u)$ de tiempo real hacia el futuro se espera en esa fila hasta $\lceil u\rceil$ y se llega al primer múltiplo de $l_{j_*}$ que quede al menos $l_{j_*}$ después de $\lceil u\rceil$. Se toma allí la fila más próxima a $ct+y(u)$, donde $t$ es ese múltiplo. En la extensión al pasado se usa $\lfloor u\rfloor$ y el último múltiplo al menos $l_{j_*}$ antes, con el mismo criterio de fila. Las conexiones entre tiempos enteros se exigen simultáneamente, por saltos monótonos. Sus velocidades están a $O(1/l_{j_*})$ de $c$, y hay polinomialmente muchas parejas, de modo que el fallo total es $o(1)$. La pérdida y desviación son $O(l_{j_*})$.

Después, para llegar a un múltiplo de $l_J$ en el sentido deseado, se usan hasta 31 intervalos de cada malla $j>J$, pasando siempre al múltiplo más próximo en ese sentido de la malla inmediatamente más gruesa. En los nodos se toma la fila más próxima a $ct+y(u)$ con el mismo $y(u)$ original. Los centros más próximos a $y(u)$ en cada nivel permiten aplicar (20). La pérdida y desviación total por lado son a lo sumo
$$
 C\left(s^{9/10}+s\sum_{j>J}(j+1)2^{-j}\right)=o(ms).
$$
Las extensiones quedan en el rango de mallas indicado, pues cada lado agrega a lo sumo $l_J+3l_{j_*}=o(n)$. Por tanto un exceso de (19) produciría un cruce entre dos tiempos de la malla $J$, de duración $\le 4n$, en radio $8s$, con exceso $>ms/1000$ en alguno de los dos apoyos. Por (16), la unión sobre las $O(2^{10J})$ parejas cuesta $O(\rho^{1/20-1/100})=o(1)$. Esto prueba (19).

## 5. Certificados disjuntos

Para sucesos crecientes de las marcas en una región de volumen finito, que se pueden certificar por sublistas de puntos presentes, la probabilidad de tener certificados disjuntos para una lista de sucesos es a lo sumo el producto de sus probabilidades. Incluimos la prueba. Para dos eventos crecientes de bits de parámetro $p\le1/2$ escribamos $A_i,B_i$ para las secciones según el último bit y $a_i,b_i$ para sus probabilidades. Si el último bit es cero, hay ocurrencia disjunta precisamente en $A_0\mathbin{\square}B_0$. Si es uno, se requiere $A_1\mathbin{\square}B_0$ o $A_0\mathbin{\square}B_1$, cuya intersección incluye $A_0\mathbin{\square}B_0$. Por inducción en la cantidad de bits la cota es
$$
 (1-2p)a_0b_0+p(a_1b_0+a_0b_1)
     \le ((1-p)a_0+pa_1)((1-p)b_0+pb_1).
$$
La ocurrencia disjunta sigue siendo creciente, de modo que se itera. Para Poisson se parte de una intensidad multiplicada por $l\ge2$ y se retiene cada punto con probabilidad $1/l$. Se aplica la desigualdad condicional en la lista inicial. Cada probabilidad condicional converge en segunda media a la probabilidad ordinaria, porque dos retenciones independientes dada la lista comparten sólo un proceso de intensidad $1/l$ y las partes exclusivas son procesos independientes de intensidad $1-1/l$. El error de acoplar a dos listas independientes en esa región tiende a cero. Pasar al límite en el producto prueba la afirmación, incluso con repeticiones. En particular se aplica a los excesos de §4 y a los cruces de §3, que se certifican mediante las marcas usadas por los caminos.

## 6. Etapas y contradicción

Sea $h_*=\sigma s/4$. Para enteros $k,b$ se toman las celdas de inicio $kn\le u<(k+1)n$, $bs\le y(u)<(b+1)s$. La caja asociada cubre $[kn,(k+3)n]$ en radio transversal $3s$ alrededor de
$$
          z=\lfloor c(k+1)n+bs\rfloor-c(k+1)n .
$$
Declaramos evento de la caja la unión de un cruce de su intervalo temporal central, en ese radio, con $Z_{r_0}\ge-4h_*$, y un exceso de (19) en cualquier subintervalo. La primera prueba tiene probabilidad $\le q_0$ por traslación exacta y la elección de $n$. La unión cuesta $\le2q_0$ para $\rho$ pequeño.

Tomemos un camino desde cero hasta tiempo $T$ real arbitrariamente grande. Desde su instante actual $a$ se cierra una etapa al transcurrir $2n$ o al alcanzar por primera vez $|y(u)-y(a)|\ge s$, lo que suceda antes. Si no alcanza el tiempo se conserva un resto. El desvío en la etapa no excede $s+1$, también en una salida por salto. Se tiene un número finito $M$ de etapas completas por la finitud del cono y la duración necesaria para salir sin saltos, con $M\ge T/(2n)-1$. Cada pieza cabe en la caja de su celda inicial. Una etapa completa con $Z_{r_0}>-2h_*$ certifica el evento de su caja. En la salida transversal, $\max_\xi Z_{r_\xi}=Z_{r_0}+\sigma|\Delta y|>h_*$. En la salida temporal se cubre todo el intervalo central. Si su $Z_{r_0}$ es menor que $-4h_*$, uno de los otros dos tramos tiene $Z_{r_0}>h_*$ y por tanto hay un exceso. La convención de cortes vale aun si una marca coincide con la salida.

Dentro de cada etapa o resto se reinicia el recuento de $Z_{r_0}$ cada vez que, desde el reinicio anterior, supera $h_*$. El proceso decrece entre marcas a tasa $g(c)+r_0 c\ge1-Cd_0$ por (14), con saltos acotados por $1+|r_0|<h_*$. Cada fragmento cerrado aporta a lo sumo $2h_*$ y certifica un exceso. Si hay $d$ fragmentos cerrados, la pieza lleva $Z_{r_0}\le(2d+1)h_*$. Se cuenta $D=d$ salvo si $d=0$ en una etapa completa con $Z_{r_0}>-2h_*$, donde se cuenta $D=1$ con el certificado de la etapa. Así,
$$
 Z_{r_0}(\text{etapa})\le-2h_*+5h_*D,\qquad
 Z_{r_0}(\text{resto})\le h_*+5h_*D .
$$
Todos los certificados contados son disjuntos por sus intervalos de tiempo, aunque se repitan cajas y sitios.

La primera celda es fija y entre celdas sucesivas el índice temporal aumenta en cero, uno o dos y el transversal cambia a lo sumo en dos. Para $M$ etapas hay a lo sumo $15^M$ listas incluyendo la celda del resto, que puede ser vacío. Si el total supera $-Mh_*$ se necesitan más de $(M-1)/5$ certificados. Para $M$ grande se retienen $l=\lfloor M/10\rfloor$, distribuidos entre las $M+1$ posiciones de a lo sumo $2^{M+l}$ maneras. Por §5 el costo probabilístico para una distribución es $\le(2q_0)^l$. Fijando $30(4q_0)^{1/10}<1$ la suma sobre $M\ge T/(2n)-1$ tiende a cero cuando $T\to\infty$ a parámetros ya fijos.

En consecuencia con alta probabilidad todo camino desde cero tiene $Z_{r_0}\le -T h_* /(4n)$ para $T$ suficientemente grande. Pero el destino entero más cercano a $cT$ admite con probabilidad tendiente a uno un camino con $Z_{r_0}\ge-Th_* /(8n)$ por (10), a tolerancia positiva fija, pues el redondeo cuesta $O(1)$. Es la contradicción que prueba (13).
