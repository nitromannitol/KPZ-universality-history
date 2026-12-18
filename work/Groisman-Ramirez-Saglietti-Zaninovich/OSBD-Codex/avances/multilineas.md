# Velocidad en un anillo, sesgo de la recta y líneas periódicas de OSBD

**12 de diciembre de 2026.** Se trabaja con la convención de pendiente $\eta_i=h_{i-1}-h_i$. El período $N$ identifica relojes, y la altura en la recta levantada satisface $h_{i+N}=h_i-Nr$. Es importante admitir torsiones reales. Las trayectorias se definen en el levantamiento. Los momentos de la semilla se toman con $H^+$ cuando hay posibilidad de falta de acceso.

**Resultado bajo (CU).** Para cada $2<p\le3$, $\gamma=(p+1)/(p-1)$, las tres cotas siguientes son equivalentes, siempre localmente uniformes en la pendiente.
$$
\boxed{\begin{aligned}
\Delta_b(r)&=O(b^p),\\
D_s(r):=s v(r)-\mathbb E W_s(r)&=O(s^{1/p}),\\
0\le v(r)-v_N(r)&=O(N^{-2/\gamma}).
\end{aligned}}
\tag{Anillo}
$$
Aquí $W_s$ y $v$ corresponden a la recta infinita con relojes independientes y $v_N$ es la velocidad del anillo. En particular $v-v_N=O(1/N)$ equivale a (Objetivo) de [I]. El resultado usa la selección de [I] §7, la potencia $p_0>2$ de [G], los puentes de [F] y la excursión positiva comprobada en [auditoria_vacio.md](auditoria_vacio.md) §3. El confinamiento necesario se demuestra aquí sin (TubBi) ni (TubM). No demuestra todavía la estimación crítica de la velocidad en el anillo.

## 1. Existencia a período finito y comparación exacta

Tomamos $N\ge2$ y relojes de tasa uno independientes para los residuos módulo $N$. Una marca en $j$ actualiza simultáneamente todas sus traslaciones por $N\mathbb Z$. Con $u_i=h_i+ri$, el perfil $u$ es periódico y en cada sitio actualizado
$$
u'_i=1+\max(u_i,u_{i-1}+r).
$$
Sea $W_s^{(N)}(r)$ el valor de $u_0$ desde $u\equiv0$.

Para cada $N,r$ existen leyes estacionarias de los gradientes invariantes por traslación cíclica, independientes de los relojes futuros y con todos los momentos finitos. En efecto consideramos los $u$ módulo constante. Cada marca aumenta el máximo a lo sumo en $1+r^+$ y no disminuye el mínimo. En una unidad de tiempo con exactamente dos barridos completos de los residuos en orden creciente, el máximo inicial se propaga a todos los sitios con pérdida a lo sumo $2N|r|$ y el nuevo rango queda acotado por $2N(1+2|r|)$. Ese evento tiene probabilidad positiva fija para $N$ dado. Desde cero, el tiempo transcurrido desde la última de tales unidades disjuntas tiene cola geométrica hasta el comienzo de la construcción. El número de marcas en ese tramo tiene todos los momentos uniformemente en el horizonte, por suma en el número de unidades y Cauchy–Schwarz con los momentos de Poisson. El rango es por tanto ajustado con todos sus momentos. Los promedios de tiempo tienen límites estacionarios por continuidad de la actualización y conservan la simetría cíclica. No hace falta unicidad.

En una de esas leyes el incremento medio en cada fila por unidad de tiempo es $v_N(r)=\mathbb E f(\eta_0)$ por compensación, con $f(x)=1+x^+$. La suma de los gradientes en un período es $Nr$. Escribimos
$$
M_N(r)=\mathbb E\max_{0\le i<N}(u_i-u_0).
$$
Condicionando en los relojes futuros, el valor en la punta es un máximo de sumas de premios más las alturas iniciales. Con $u_0=0$, las medias iniciales valen cero y Jensen da la primera comparación en
$$
\boxed{\mathbb E W_s^{(N)}(r)\le s v_N(r)\le
\mathbb E W_s^{(N)}(r)+M_N(r).}
\tag{Fin}
$$
La segunda vale camino por camino antes de promediar. Al dividir por $s$ y pasar al límite se ve que la velocidad no depende de la ley estacionaria elegida.

**Desdoblar relojes.** En todo tiempo finito
$$
\mathbb E W_s^{(N)}(r)\le\mathbb E W_s(r),\qquad
v_N(r)\le v(r).
\tag{Clon}
$$
Para verlo, restrinjamos primero los posibles sitios a $[-L,0]$, sin entrada en el extremo izquierdo, y fijemos el destino cero. Interpolamos para cada clase de residuos entre un reloj común de tasa $z$ en todo el grupo de sitios y relojes independientes de tasa $1-z$ en cada sitio, $0\le z\le1$. En un instante sin marcas previas en ese tiempo exacto, insertar el grupo simultáneo tiene como efecto sobre el premio final **el máximo de los efectos de insertar cada marca individual**. En efecto, los sitios del grupo no son vecinos. En esa capa un camino cobra a lo sumo una de las marcas y añadir las restantes no puede disminuir la altura. Equivalentemente el perfil inmediatamente posterior es el máximo coordenada a coordenada de los perfiles de las inserciones individuales, y las actualizaciones posteriores preservan ese máximo. Cada efecto es no negativo.

Por la fórmula de derivación de Poisson, la derivada de la esperanza respecto de $z$ es la integral de la media del efecto del grupo menos la suma de los efectos individuales, sumada sobre los grupos. Es no positiva. La fórmula en esta caja finita se obtiene diferenciando la serie de probabilidades de las cantidades de marcas, con tiempos uniformes condicionales. El crecimiento a lo sumo lineal en las cantidades de marcas justifica la derivación. Al agotar los sitios, los premios aumentan y son no negativos en el destino desde la recta. El caso periódico tiene un número finito de épocas de marca en tiempo acotado. En la recta independiente el cono es finito por [A] (Cam). Esto da (Clon) tras usar (Fin).

La misma prueba compara períodos $N$ y $mN$, con $m$ entero positivo, desdoblando por subgrupos. Además $v_N(r)\to v(r)$, pues para $s,L$ fijos y $N>L$ el premio restringido a $[-L,0]$ tiene la ley de la recta independiente y su media es a lo sumo $sv_N$ por (Fin). Se toma primero $L\to\infty$ y luego $s\to\infty$ en la cota del límite inferior en $N$. En lo que sigue usamos en particular la cota, uniforme en $N$ y en cada compacto de pendientes,
$$
\mathbb E|\eta_i|=2(v_N(r)-1)-r\le 2(v(r)-1)-r.
\tag{LocalN}
$$

## 2. Un récord de presión fuerza sesgo en la recta

Suponemos (CU) en el intervalo abierto. Si falla la cota de presión a potencia $p$ en un compacto, lo incluimos en el interior de un intervalo compacto $I$ todavía interior, con margen exterior para comparaciones. Por [G] (Pol) y el fallo podemos tomar $2<p_-<p_0<p$ con $\Delta_a(s)\le C a^{p_0}$ para $s\in I$, $0<a\le a_0$. La selección de [I] (RecBi) consiste en maximizar, para $\zeta\downarrow0$,
$$
\operatorname{dist}(s,\partial I)^{10^8}
\frac{\Delta_a(s)}{a^p}\min\{1,(a/\zeta)^{p-p_-}\}.
$$
Para $\zeta$ fijo se extiende continuamente por cero en $a=0$ gracias a $p_0>p_-$. El máximo diverge, ya que cualquier par del compacto inicial con cociente grande se puede conservar al elegir $\zeta<a$. Para el maximizador $(\rho,b)$ ponemos
$$
d_0=\operatorname{dist}(\rho,\partial I),\quad
m=\Delta_b(\rho)/b^p,\quad H=1/b,\quad
t=H^p/m,\quad R=\sqrt{tH}.
$$
Tenemos $b\to0$, $m\to\infty$, $H/\sqrt t\to0$, $d_0\gtrsim b^{1/10^8}$. Para esto último basta $m\le C/b$ y que el máximo eventualmente supere uno. En $|s-\rho|\le d_0/10^9$,
$$
\Delta_a(s)\le 2m a^p\max\{1,(b/a)^{p-p_-}\},
\qquad 0<a\le a_0.
\tag{R}
$$
El cociente de los pesos espaciales está acotado por $(1-10^{-9})^{-10^8}<2$ y el cociente de los dos mínimos por el máximo indicado. La rama $a<b$ es esencial en el argumento siguiente.

Por la excursión positiva [G] (PunQ) en esta selección hay $\tau,z_*,\pi>0$ fijos tales que
$$
\mathbb P\{W_{\tau t}(\rho)-\tau t v(\rho)\ge z_*H\}\ge\pi.
\tag{ExcN}
$$
En efecto el puente inclinado de (PunQ) es un candidato para $W$. También se puede usar la prueba en [auditoria_vacio.md](auditoria_vacio.md) §§2–3. Allí para $a\ge b$ se necesita $\Delta_a(s)\le 2 m b^{p-3}a^3$, consecuencia de (R), y para $a<b$ basta convexidad y la cota en $b$. El radio de la ventana de pendientes es un múltiplo fijo de $d_0$ y la cota inferior anterior sobre $d_0$ es suficiente para esos usos. No se usa la implicación hacia la presión de (Vacio).

**Sesgo forzado.** Para $Y=W_{\tau t}(\rho)-\tau t v(\rho)$ y $a=\epsilon/H$, $0<\epsilon<1$, por $e^x\ge1+x+\tfrac12(x^+)^2$, (ExcN) y supermultiplicatividad del momento exponencial,
$$
1-aD_{\tau t}(\rho)+\frac{\pi z_*^2}{2}\epsilon^2
\le\mathbb E e^{aY}
\le \exp\{\tau t\Delta_a(\rho)\}\le e^{2\tau\epsilon^{p_-}}.
$$
La supermultiplicatividad se ve eligiendo un ganador de la última losa y prolongándolo hacia atrás en una losa independiente con la misma pendiente. Elegimos $\epsilon$ fijo suficientemente pequeño usando $p_->2$. Así
$$
\boxed{D_{\tau t}(\rho)\ge c_1 H,\quad c_1>0.}
\tag{SesN}
$$
Como $H/t^{1/p}=m^{1/p}\to\infty$, la cota de sesgo en (Anillo) ya excluye el fallo. Para la dirección directa de presión a sesgo se evalúa en $W_s$ el puente desde $-\lfloor v'(r)s\rfloor$ hacia cero, con la estimación [F] (Pu), (ParPu) y el error exponencial de acceso. El sesgo es no negativo por la superaditividad de la media.

## 3. Puentes restringidos a una banda que cabe en el período

Explicamos las dos escalas en que se usa la misma construcción.

- En el récord de §2, para $1\le w\le t$ tomamos $B_w=\min(\sqrt w,(mw)^{1/p})$, $R_w=\sqrt{w B_w}$. Se usará una duración $u$ que es un múltiplo positivo fijo de $t$, con $u\le t$. La pendiente es $r=\rho$. A partir de cierto índice $B_t=H$ y $R_t=R$.
- Bajo la cota de presión a potencia $p$, sin récord, se toman $B_w=w^{1/p}$, $R_w=w^{(p+1)/(2p)}$ y $u\to\infty$ arbitrario. La pendiente $r$ varía en un compacto interior con las ampliaciones ya indicadas.

**Elección de parámetros para [F] (Pu).** Escribimos $c=v'(r)$. Para $\sqrt u\le w\le u$ y $|s-r|\le w^{-1/12}$, en ambas escalas se tiene
$$
w\Delta_{1/B_w}(s)\le C,\qquad
\left\|(wv(s)-sn-H^+(w,n))^+\right\|_q\le C_q B_w
\quad (|n-wv'(s)|\le 3R_w).
\tag{P}
$$
En el récord $w\ge\sqrt u\gg b^{-1/1000}$ y $w^{-1/1000}=o(d_0)$ para cada múltiplo temporal fijo. Así la ventana de (R) admite esos $s$ con margen para [F] (Pu), pues $R_w/w\le w^{-1/4}$ y por (CU) el margen de velocidades domina $w^{-1/1000}$. Bajo presión se amplía el compacto inicial una vez. Las constantes son independientes del múltiplo temporal fijo al avanzar en el récord.

Verificamos la hipótesis (SupPu) de [F] a $b_*=\vartheta/B_w$, $\vartheta>0$ pequeña fija. En el récord con $B_w=(mw)^{1/p}$ tomamos
$$
M_*=2m b_*^{p-3}\max\{1,(b/b_*)^{p-p_-}\}.
$$
Por (R) se tiene $\Delta_a(s)\le M_* a^3$ en $[b_*,a_0]$. Como $b B_w\le1$, resulta $w M_* b_*^3\le 2\vartheta^{p_-}\le1$ y $(wM_*)^{1/3}\le C B_w$. En la rama $B_w=\sqrt w$ basta [B] con $M_*=C/b_*$. Bajo presión usamos $M_*=C b_*^{p-3}$ porque $B_w^p=w$. Se aumentan los factores constantes para admitir $M_*\ge1$ antes de elegir $\vartheta$. En todos los casos [F] (Pu), (ParPu) dan la cota de déficit, usando $R_w^2/w=B_w$. La primera cota de (P) se obtiene con la misma estimación de presión en $a=1/B_w$. En la segunda norma y en las superiores de (P) sólo la rama de parámetros a partir de $b_*$ interviene. El uso principal de $p_->2$ es (SesN).

**Máximo en una ventana para tiempos menores.** Para $0\le v_0\le w$, una ventana determinista $F$ de longitud a lo sumo $1+R_w$ y $z\ge0$,
$$
\mathbb P\!\left\{\max_{x\in F}\big(W_{v_0}^x(s)-v_0v(s)\big)>zB_w\right\}\le C e^{-z}.
\tag{VenN}
$$
Aquí $W_{v_0}^x(s)$ es la altura desde la recta de pendiente $s$ corregida en $x$ sumando $sx$. Elegimos el destino que maximiza en $F$ y lo prolongamos durante $w$ hasta el entero más cercano al centro de $F$ más $wv'(s)$. Por (P) y el error de acceso exponencial, con probabilidad condicional al menos $1/2$ el premio inclinado de ese puente es al menos $wv(s)-CB_w$. Se aplica Chernoff a parámetro $1/B_w$ en el destino determinista a tiempo $v_0+w$, usando la primera cota de (P) y la supermultiplicatividad del momento de $W$. La prueba admite cualquier traslación determinista de la losa temporal.

**Confinamiento directo del puente fijo.** En la recta, para $|n-cw|\le 3R_w$ y $1\le D\le w^{1/100}$, salvo error $C_q D^{-q}$ hay acceso y todo óptimo de la semilla al destino $x$ queda en la banda de radio $C D R_w$ alrededor de la característica $x-c(w-s')$, $0\le s'\le w$. Para verificarlo pedimos primero que el premio inclinado del óptimo sea al menos $wv(r)-DB_w/2$. (P) y la cola de falta de acceso dan el error indicado. Basta considerar $D$ mayor que una constante.

En la malla diádica hasta el nivel $J_w=\lfloor \frac12\log_2 w\rfloor$ admitimos para el desplazamiento $k$ de una celda de nivel $j$ y duración $l=w2^{-j}$ el error
$$
|k-cl|\le d_j=D R_w 2^{-j/6}.
$$
Si hubiera un punto de la malla con desviación de posición mayor que $C_0 D R_w$, $C_0=\sum_{j\ge0}2^{-j/6}$, recorremos hacia atrás desde la punta las celdas diádicas que llegan a ese punto. Podemos usar a lo sumo una de cada nivel por la expansión binaria del tiempo recorrido. La primera celda que viola la tolerancia tiene su destino a distancia a lo sumo $C_0 D R_w$ del centro en su tiempo final. Entre puntos de la malla final la monotonía del camino y $l\le2\sqrt w$ en ese nivel sólo agregan $2\sqrt w=o(R_w)$ al control.

Fijemos tal celda y separemos las coronas $m' d_j<|k-cl|\le (m'+1)d_j$, $m'\ge1$. Tanto el origen $y$ de la celda como su destino $y'$ pertenecen a ventanas deterministas de longitud $O((m'+1)D R_w)$ alrededor de sus centros respectivos. Si $l_0,l_1$ son las duraciones anterior y posterior y $a=2^{j/3} R_w/w\le w^{-1/12}$, el premio inclinado total del camino está acotado por
$$
W_{l_0}^{y}(r)+W_l^{y'}(r+\sigma a)-\sigma a k
+W_{l_1}^{x}(r),
\qquad \sigma=\operatorname{sign}(k-cl),
$$
con cada máximo calculado en su propia losa. Al restar $wv(r)$, la parte determinista, después de centrar esos tres máximos por sus velocidades, es a lo sumo
$$
C l a^2-a|k-cl|
\le C B_w 2^{-j/3}-m' D B_w 2^{j/6}.
$$
Luego uno de los máximos centrados debe superar $c_0m'D B_w 2^{j/6}$ para un $c_0>0$ fijo si $D$ es grande. Cubriendo los dos intervalos de extremos con $O((m'+1)D)$ ventanas de (VenN) y sumando ambos signos, las celdas y las coronas, el error es a lo sumo
$$
C\sum_{j\ge0}\sum_{m'\ge1}2^j(m'+1)D
 e^{-c_0m'D2^{j/6}}\le C_q D^{-q}.
$$
En particular no se controla un origen elegido adaptativamente aplicando una cota de un solo punto, ni se requiere que las alturas de equilibrio infinito estén definidas en el anillo.

**Paso al anillo.** Existe $K$ fijo suficientemente grande tal que, si $N\ge K R_u$, $|n-cu|\le 2R_u$ y el destino es $x$, podemos construir con los relojes futuros del anillo y azar auxiliar una variable no negativa $E$ y un evento $\mathcal B$ con
$$
\mathbb E E\le C B_u,\qquad \mathbb P(\mathcal B)\le C_A u^{-A}\quad(A\ge1),
\tag{Ban}
$$
de modo que fuera de $\mathcal B$ hay un camino de $x-n$ a $x$ con premio al menos $uv(r)-rn-E$. Esto vale condicionalmente al elegir los extremos a partir del perfil inicial, con las mismas constantes, pues los relojes posteriores son independientes.

Para probarlo dividimos el segmento lineal entre los extremos en $2^j$ partes y redondeamos los nodos espaciales, para $0\le j\le J=\lfloor\frac12\log_2 u\rfloor$. Cada tramo tiene duración $w=u2^{-j}\ge\sqrt u$, y su desplazamiento difiere de $cw$ a lo sumo en $2R_u2^{-j}+2\le 3R_w$ para $u$ grande. Aquí y abajo se usa
$$
(w/u)^{3/4}\le R_w/R_u\le(w/u)^{2/3}.
$$
Aplicamos el paso anterior con $D_j=2^{j/200}\le w^{1/100}$. La banda del tramo tiene en cada instante menos de $N$ sitios, incluyendo un margen de dos filas, si elegimos $K$ grande, porque $D_j R_w\le R_u$. La restricción de los relojes periódicos a esa banda determinista tiene la ley de los relojes independientes. En efecto para cada residuo los distintos levantamientos usan conjuntos de tiempos disjuntos. Completamos los relojes fuera de la banda con azar independiente. No hace falta independencia entre distintas particiones.

Sea $F_j$ el evento de que todos los tramos de la partición tienen un óptimo libre realizable en sus bandas respectivas. Sea $E_j$ la suma de sus déficits positivos con $H^+$ en los entornos completados. Por unión y Minkowski
$$
\mathbb P(F_j^c)\le C_q 2^{j(1-q/200)},\qquad
\|E_j\|_2\le C 2^j B_u.
$$
Tomamos $E$ igual a $E_j$ en el primer éxito y cero si no lo hay. Las cotas de (Ban) se deducen de
$$
\mathbb E E\le\mathbb E E_0+
\sum_{j=1}^J\|E_j\|_2\mathbb P(F_{j-1}^c)^{1/2},
\qquad
\mathbb P(\mathcal B)\le\mathbb P(F_J^c)
$$
tomando $q$ grande. En el éxito sólo se concatenan caminos accesibles y los centrados suman exactamente $uv(r)-rn$. Esta subdivisión evita multiplicar el costo lineal $u$ por una probabilidad de error fija.

## 4. Del puente al sesgo de período finito

**Dirección necesaria.** Si se cumple la cota de presión, tomamos $R_u=N/K$, $u=(N/K)^{2p/(p+1)}$. En (Ban) usamos $n=\lfloor cu\rfloor$ y la entrada lineal. En el fallo tenemos siempre el camino vertical con premio no negativo en el destino. Así por (Fin),
$$
u v_N(r)\ge\mathbb E W_u^{(N)}(r)\ge uv(r)-C B_u,
\qquad
v(r)-v_N(r)\le C N^{-2/\gamma}.
$$

**Oscilación del equilibrio periódico en el récord.** Fijemos $0<\eta<1$ y $N=\lfloor\eta R\rfloor$. Para $\xi=(p+1)/(2p)$ tomamos
$$
u=t(\eta/(2K))^{1/\xi},\qquad
R_u=\frac{\eta R}{2K},\qquad
B_u=H(\eta/(2K))^{2/(p+1)}.
$$
Estas igualdades valen eventualmente para $\eta$ fijo por $H/\sqrt t\to0$. Entonces $N\ge K R_u$ y $N\le 2K R_u$. Partimos de un perfil estacionario del anillo. Dado $z$, en $[z,z+\lfloor R_u\rfloor]$ elegimos $y$ que maximice $u_i(0)=h_i(0)+ri$, con $r=\rho$. Para $x=z+\lfloor cu\rfloor$ escribimos
$$
Y_j=h_x(u)-h_j(0)+r(x-j)-uv(r).
$$
Por estacionariedad y (Clon), $\mathbb E Y_z=u(v_N(r)-v(r))\le0$. En el éxito de (Ban) se cumple $Y_y\ge -E$. En el fallo, por el camino vertical,
$$
Y_y^-\le u v(r)+\sum_{i=1}^N |\eta_i(0)-r|,
$$
pues la oscilación del perfil corregido es periódica. La cota condicional en (Ban), (LocalN) y $N=O_K(u)$ dan $\mathbb E Y_y^-\le C B_u$. En particular
$$
\mathbb E\max_{z\le i\le z+\lfloor R_u\rfloor}(u_i(0)-u_z(0))
=\mathbb E(Y_z-Y_y)\le C B_u.
$$
Concatenando a lo sumo $2K+3$ ventanas consecutivas, cada una con máximo no negativo, resulta
$$
M_N(r)\le C_K H\eta^{2/(p+1)}.
\tag{OscN}
$$
La constante no depende de $\eta$ fijo al avanzar el índice. No se ha supuesto una ley de puente browniano en el anillo.

**Contradicción.** En el tiempo $\tau t$ de (SesN), por (Fin) y (Clon),
$$
c_1 H\le D_{\tau t}(\rho)
\le \tau t(v(\rho)-v_N(\rho))+M_N(\rho).
$$
Fijamos primero $K$ como en (Ban), luego $\eta$ pequeño para que (OscN) cueste a lo sumo $c_1H/2$ y por último avanzamos en el récord. Así
$$
N^{2/\gamma}(v(\rho)-v_N(\rho))
\ge c_2 \eta^{2/\gamma} R^{2/\gamma} H/t
=c_2 \eta^{2/\gamma}m^{2/(p+1)}\to\infty.
$$
Es precisamente la negación de la cota de velocidad en el compacto ampliado. Esto prueba (Anillo).

**Regreso a (Objetivo).** Si se obtiene $v-v_N\le C/N$ en cada compacto, (Anillo) da la cota cúbica en cada compacto. En un compacto inicial y uno ampliado para contener también $r+\delta$, [F] (EspP) a potencia tres acota la probabilidad de que una suma ordinaria de $n$ gradientes se aparte de su media en $n\delta/2$ por $C e^{-c n\delta^2}$. Si las dos pendientes coinciden en todos los gradientes del bloque, una de las dos sumas debe tener esa desviación. Por unión, tomando $n=\lfloor A/\delta^2\rfloor$, después el límite superior en $\delta\downarrow0$ y finalmente $A\to\infty$, se obtiene (Objetivo). Recíprocamente la implicación de (Objetivo) a presión cúbica es [I] (Vacio), con prueba alternativa en [auditoria_vacio.md](auditoria_vacio.md).

## 5. Líneas de igual pendiente en el anillo

Esta sección y la siguiente son independientes de (CU) y de la prueba de (Anillo). Se fija $N\ge2$ y cualquier $r\in\mathbb R$. Se estudian las familias en la **recta levantada**, con relojes repetidos cada $N$ sitios. Dos caminos pueden ocupar filas congruentes y cobran por separado la misma época del reloj si sus filas son distintas. Se exige disjunción en la recta, incluso a ambos lados de cada marca.

Extendamos bilateralmente el equilibrio de §1 en gradientes. Denotamos por $h$ sus alturas con un anclaje aditivo cualquiera. Desde tiempo $-T$ alimentamos todas las líneas con la misma altura $h(-T)$. Para $k\ge1$ sea $H_{k,i}^{[T]}$ el máximo de la suma de premios, incluidos los de entrada, de $k$ caminos disjuntos que terminan en las filas consecutivas $i,\ldots,i+k-1$ en cero. Denotemos
$$
X_{k,i}^{[T]}=H_{k,i}^{[T]}-H_{k-1,i+1}^{[T]},\qquad
Q_{k,i}^{[T]}=h_i(0)-X_{k,i}^{[T]},
$$
con $H_{0,i}^{[T]}=0$. En cualquier corte intermedio usamos las mismas definiciones. En particular $X_1=h$ y $Q_1=0$. El índice $k$ en $Q_k$ cuenta líneas de la misma pendiente. No es la separación de pendientes de $Q^\delta$ en [I].

**Álgebra de la actualización.** Suprimimos $[T]$ y ponemos
$$
Y_{k,i}=X_{k,i-1}-X_{k,i},\qquad
C_{k,i}=\max_{1\le l\le k}(Y_{l,i})^+,\qquad C_{0,i}=0,
\quad q_{k,i}=C_{k,i}-Y_{k,i},\quad
\lambda_{k,i}=C_{k,i}-C_{k-1,i}.
$$
Se aplica [I] (LinK). En una marca de $i$,
$$
X_{k,i}'=X_{k,i}+1+C_{k,i},\qquad
X_{k,i-1}'=X_{k,i-1}-C_{k-1,i}.
\tag{LinN}
$$
En particular, para $k\ge2$, $Q_{k,i}-Q_{k-1,i}$ sube en $\lambda_{k-1,i+1}$ al sonar $i+1$, y al sonar $i$ pasa al mínimo entre su valor y $Q_{k,i-1}-Q_{k-1,i-1}+q_{k-1,i}$. Así $Q_k$ es no decreciente en $k$ desde la entrada común.

Para verificar (LinN) con las convenciones presentes, en una caja finita se puede iniciar una matriz con filas $a=0,1,\ldots$ y columnas $j$ consecutivas desde cero, de entradas $\binom ja z^{h_j(-T)}$. Los menores de las primeras $k$ filas tienen coeficiente positivo por Vandermonde y exponente la suma de las alturas de las columnas. La marca transforma la columna $i$ en $z$ veces la suma de las columnas $i$ e $i-1$. Por multilinealidad cada menor se actualiza por los predecesores disjuntos, con el término de columna repetida igual a cero. Los exponentes principales recuperan los máximos, también con exponentes reales. Para columnas consecutivas la identidad de menores [I] (Band) da $H_{k,i}'-H_{k,i}=1+C_{k,i}$ en una marca del extremo inicial y uno si se actualiza una columna posterior de la lista. Restar las dos actualizaciones de $X$ da (LinN). Las copias simultáneas de una marca son no vecinas y sus operaciones conmutan. En un tiempo acotado hay un número finito de épocas de marcas del anillo, por lo que cualquier trayectoria se restringe a una caja finita. También $X_{k,i+N}=X_{k,i}-Nr$ y $Q_{k,i+N}=Q_{k,i}$.

**Construcción estacionaria y control para muchos niveles.** La pérdida total
$$
F_{k,i}^{[T]}=\sum_{a=0}^{k-1} h_{i+a}(0)-H_{k,i}^{[T]}
=\sum_{a=0}^{k-1}Q_{k-a,i+a}^{[T]}
$$
es no negativa y no decreciente en $T$. En efecto cortar una familia en un tiempo intermedio y optimizar cada uno de los prefijos sin la restricción de disjunción sólo puede aumentar el premio. Para $q<\infty$, $q\ge1$, vamos a probar
$$
\sup_T\|F_{k,i}^{[T]}\|_q\le C_{N,r,q} k^2,\qquad
\sup_T\|Q_{k,i}^{[T]}\|_q\le C'_{N,r,q} k.
\tag{AperN}
$$
Las constantes pueden tomarse uniformes para $r$ en compacto con la ley obtenida por los promedios de §1. No se afirma uniformidad en $N$.

Hacia atrás desde $i+j$, $0\le j<k$, pedimos exactamente $d_j=(N-1)(k-1-j)$ saltos hacia la izquierda. Al completarlos, los sitios $i+j-d_j$ están separados exactamente por $N$. Ejecutamos cada salto en la primera marca de la fila activa después de haberse completado tanto el salto anterior del mismo camino como el salto de igual número del camino inmediatamente a la izquierda, omitiendo restricciones inexistentes. Mientras espera, un camino se queda en su fila y cobra las marcas correspondientes. En el salto número $m$ desde $i+j-(m-1)$ la fila de llegada ya está libre porque el vecino izquierdo completó al menos $m$ saltos. El orden estricto queda preservado.

Sea $\sigma$ la duración hasta terminar. El diagrama de dependencias de los saltos $(j,m)$ tiene aristas desde $(j-1,m)$ y $(j,m-1)$. La época inversa de cada salto es el primer punto del reloj prescrito estrictamente después del máximo de las épocas predecesoras. Como la aplicación de primer punto posterior conserva máximos, $\sigma$ es el máximo sobre cadenas dirigidas del tiempo que tarda la lista de relojes de la cadena. Hay a lo sumo $k\,2^{Nk+1}$ cadenas relevantes y cada una tiene longitud a lo sumo $Nk$. Para una cadena fija se leen exponenciales independientes de tasa uno por la propiedad de Markov fuerte de los $N$ relojes invertidos al recorrer la lista, aunque algunos residuos se repitan. Esto no atribuye independencia a cadenas distintas. Por Chernoff a parámetro $1/2$,
$$
\mathbb P(\sigma>s)\le k\,2^{2Nk+1}e^{-s/2}.
$$

Si $\sigma\le T$, prolongamos la familia hacia el pasado desde esos sitios separados tomando un óptimo ordinario y sus traslaciones exactas por $N$. Cada copia es óptima desde el perfil $h(-T)$ por la torsión. Hasta $-\sigma$ la disjunción ya no cuesta nada. Para $T<\sigma$ usamos los caminos verticales. En ambas situaciones, poniendo $L=\lceil\sigma\rceil$,
$$
F_{k,i}^{[T]}
\le k\left( |r|Nk+\operatorname{osc} u(-L)
 +(1+r^+)\,\mathcal N(-L,0]\right).
$$
En efecto $u_i=h_i+ri$ nunca decrece en un sitio, la altura inicial de cada conector difiere de la del mismo sitio corregido a tiempo $-L$ en sentido favorable, y el aumento del máximo corregido está acotado por $1+r^+$ por marca de la superposición $\mathcal N$ de los $N$ relojes. El término $|r|Nk$ cubre la corrección de inclinación. No se condiciona el perfil estacionario en $L$. Para $L\le C_N k$ se puede utilizar directamente el tiempo determinista $-\lceil C_N k\rceil$ en la misma cota. Para $L>C_N k$ sumamos sobre los enteros posibles de $L$ usando Cauchy–Schwarz, los momentos de §1 y de Poisson a tiempos deterministas, y la cola exponencial anterior con $C_N$ grande. Esto prueba la primera cota de (AperN). La segunda se sigue de la monotonía de $Q$ en el nivel, pues
$$
F_{2k,i}^{[T]}\ge\sum_{a=0}^{k-1}Q_{k,i+a}^{[T]}
\ge\lfloor k/N\rfloor Q_{k,i}^{[T]}.
$$
Para $k<N$ basta $Q_{k,i}^{[T]}\le F_{k,i}^{[T]}$.

Así $F_{k,i}^{[T]}$ converge casi seguramente a una variable finita, y por diferencia convergen los $Q_{k,i}^{[T]}$. El mismo procedimiento en cualquier instante da las pérdidas estacionarias $Q_{k,i}$ acopladas por los mismos relojes. Pasar (LinN) al límite en un intervalo acotado usa sólo un número finito de marcas y la continuidad de los máximos. Por estacionariedad de $Q_k$, compensación y traslación cíclica,
$$
\mathbb E\lambda_{k,i}=v_N(r)-1,\qquad
\mathbb E C_{k,i}=k(v_N(r)-1).
\tag{FlujoN}
$$
En efecto $Q_{k,i}$ sube en $C_{k-1,i+1}$ al sonar $i+1$ y baja en $C_{k,i}-C_{1,i}$ al sonar $i$. Todo está integrado por (AperN). Para $k=1$ se usa $\mathbb E C_{1,i}=v_N(r)-1$.

## 6. Comparación con TASEP y límite en el número de líneas

**Un sitio distinguido con controles uniformes.** Acoplamos una posición $J$ en el anillo que avanza desde $i-1$ hasta $i$ cuando suena $i$ y está en $i-1$. Tomamos el acoplamiento estacionario por los relojes comunes. Se construye desde el pasado porque una palabra ordenada de $N-1$ marcas en residuos consecutivos lleva todas las posiciones al mismo sitio, y hay palabras de este tipo arbitrariamente alejadas en el pasado. Se tiene para todo $k$
$$
\boxed{\mathbb E[C_{k,J}+q_{k,J+1}]=v_N(r)-r-2.}
\tag{SitioN}
$$
En efecto consideramos $X_{k,J}+rJ$ en el levantamiento, bien definido por periodicidad. Su diferencia con $h_0$ es estacionaria e integrable. Esta variable gana $1+C_{k,J}$ al sonar $J$. Cuando suena $J+1$ se traslada la posición y la ganancia es
$$
X_{k,J+1}+1+C_{k,J+1}+r-X_{k,J}=1+r+q_{k,J+1}.
$$
Las tasas de ambos sucesos son uno, con la posición evaluada justo antes de la marca. La compensación da (SitioN). En particular, en el sitio elegido por los relojes $C_{k,J}\uparrow C_{\infty,J}$ con media acotada por $v(r)-r-2$, uniformemente incluso en $N$, a pesar del crecimiento lineal en un sitio ordinario en (FlujoN). La ley de $J$ es uniforme y su dependencia del ambiente es indispensable.

**Límite de ordenamiento.** A $N$ fijo, toda sucesión de niveles $k\to\infty$ tiene una subsucesión a lo largo de la cual los vectores
$$
\left((Q_{k,i}/k)_i,(C_{k,i}/k)_i\right)
$$
convergen en ley y en momentos a $(W_i,D_i)_i$. Por convergencia en momentos se entiende convergencia de todas las esperanzas de monomios. Se tiene
$$
\boxed{D_i=(W_i-W_{i-1})^+,\qquad
\mathbb E (W_i-W_{i-1})^+=v_N(r)-1.}
\tag{OrdenN}
$$
La ley de $W$ es invariante bajo la dinámica de relojes que en una marca de $i$ intercambia $W_{i-1},W_i$ si $W_{i-1}<W_i$ y los deja sin cambio en otro caso. En particular las proyecciones por umbral obedecen TASEP hacia la izquierda.

**Demostración.** (AperN) controla los momentos uniformes de todos los órdenes de $Q_k/k$. También los de $C_k/k$ pues $Y_{l,i}=\eta_i+Q_{l,i}-Q_{l,i-1}$ y $0\le Q_{l,i}\le Q_{k,i}$ para $l\le k$. Por ello se puede pasar a subsucesiones con momentos. Por (FlujoN), $(C_k-C_{k-1})/k\to0$ en primera media y también en segunda por interpolación. La desigualdad $C_{k,i}\ge Y_{k,i}^+$ da $D_i\ge(W_i-W_{i-1})^+$.

En una marca de $i$ las dos variaciones de $Q_k/k$ son $C_{k-1,i}/k$ en $i-1$ y $-(C_{k,i}-C_{1,i})/k$ en $i$. En el límite son $D_i,-D_i$. La estacionariedad de la suma de cuadrados sobre el anillo da al pasar a la subsucesión
$$
0=2\sum_i\mathbb E D_i(D_i-W_i+W_{i-1}).
$$
Cada sumando es no negativo. Esto fuerza (OrdenN) y la fórmula de la esperanza se obtiene de (FlujoN). Para cualquier función continua acotada del vector $Q_k/k$ pasamos igualmente al límite en la identidad de estacionariedad del generador. Con (OrdenN) el generador resultante es el de los intercambios indicados. Como la tasa total es $N$, la identidad del generador equivale a invariancia bajo una marca de índice uniforme, y por iteración bajo el semigrupo de Poisson. No se ha identificado una distribución única de las etiquetas $W$.

**Fórmula de los espaciamientos.** Si $W_{(1)}\le\cdots\le W_{(N)}$ son los valores ordenados,
$$
v_N(r)-1=
\sum_{j=1}^{N-1} \frac{j(N-j)}{N(N-1)}
\,\mathbb E[W_{(j+1)}-W_{(j)}].
\tag{EspacN}
$$
Condicionamos en el multiconjunto de valores, invariante bajo todos los saltos. Donde $W_{(j+1)}>W_{(j)}$, el indicador de pertenecer a los $N-j$ mayores valores es una proyección TASEP con ese número de partículas. Su ley condicional es uniforme. Para comprobarlo, cada estado binario cíclico tiene tantas transiciones $01$ como $10$, así que la medida uniforme es invariante. El grafo no orientado es conexo por intercambios vecinos y el balance de grados en cada vértice implica conectividad fuerte. Esto da unicidad. En una arista fija la probabilidad del par $01$ es entonces $j(N-j)/(N(N-1))$. Descomponiendo el incremento positivo de (OrdenN) en esos saltos de valores se obtiene (EspacN), también con empates porque su espaciamiento se anula.

**Obstáculo.** En (EspacN) el factor combinatorio es explícito. Los espaciamientos dependen del período a través de la ley generada por todas las líneas. La dinámica límite por intercambios conserva cualquier multiconjunto inicial, de modo que su ecuación de estacionariedad por sí sola no fija esos factores. Por ejemplo para todo $a>0$ se puede ordenar en el anillo un multiconjunto con un valor $a$ y los otros cero, con posición uniforme. Su incremento positivo medio es $a/N$. Variar $a$ conserva la regla de intercambios y cambia el flujo. Este ejemplo sólo refuta la identificación del flujo a partir de esa dinámica límite aislada. No construye otros equilibrios de OSBD. El límite a $N$ fijo tampoco justifica enviar $N\to\infty$ en (AperN).

## 7. Control uniforme de los gradientes al borrar un sitio

Volvemos a (CU). La siguiente estimación es previa al exponente crítico. En las leyes estacionarias de §1 se cumple, para todo $q<\infty$ y en todo compacto interior,
$$
\boxed{\sup_{N\ge2}\mathbb E|\eta_0|^q<\infty.}
\tag{MomN}
$$
Para un conjunto finito de períodos se usa directamente §1. Tomamos varias ampliaciones fijas del compacto para los desplazamientos de pendiente que siguen.

**Oscilación sublineal con alta probabilidad.** Basta la cota de presión cuadrática de [B]. En §3 la escala ordinaria $p=2$, $B_w=\sqrt w$, $R_w=w^{3/4}$ cumple sin cambio todas las estimaciones de (P) a (Ban). Además podemos pedir $\|E\|_q\le C_q B_u$ para cada $q\ge1$ fijo en (Ban), aplicando (P) en norma $2q$, Minkowski, y en la suma de los niveles el factor $\mathbb P(F_{j-1}^c)^{1/(2q)}$ con el orden de decaimiento aumentado. El error de falta de acceso se conserva en $\mathcal B$.

Fijamos $K$ de (Ban) para el compacto ampliado, y $u=(N/K)^{4/3}$. Para cada destino $x$ y cada sitio $y$ de partida del anillo escogemos un desplazamiento $n\equiv x-y\pmod N$ con $|n-v'(r)u|\le N$. Para $N$ grande se puede tomar $s$ en el compacto ampliado tal que $v'(s)=n/u$, con $|s-r|\le N/(\kappa u)$ por (CU). Aplicamos (Ban) en $s$, con la misma escala $R_u=N/K$. La pérdida al volver a $r$ es a lo sumo
$$
uv(r)-rn-(uv(s)-sn)\le C u(s-r)^2\le C_K \sqrt u .
$$
Por consiguiente desde cualquier perfil inicial, si $y$ es un maximizador de $u_i(0)=h_i(0)+ri$ elegido antes de ver los relojes futuros, el valor corregido en $x$ satisface
$$
u_x(u)\ge \max_i u_i(0)+uv(r)-C_K\sqrt u-E_x
$$
salvo un evento de probabilidad condicional $O_A(u^{-A})$. En el otro sentido siempre
$$
u_x(u)\le \max_i u_i(0)+W_u^{(N),x}(r),
$$
donde $W_u^{(N),x}$ parte de la recta. Por (Clon) para la exponencial creciente, [B] y Chernoff a parámetro $1/\sqrt u$, la parte positiva de $W_u^{(N),x}(r)-uv(r)$ tiene norma $q$ a lo sumo $C_q\sqrt u$. La extensión de (Clon) vale porque el ganador tras una inserción simultánea conserva la propiedad de máximo también al aplicar una función creciente. Se trabaja en caja finita y se agota por monotonía.

Por unión sobre los $N$ destinos, salvo el fallo de alguno de los puentes, la oscilación $O(u)=\max_i u_i(u)-\min_i u_i(u)$ queda por tanto dominada por una variable de norma $q$ a lo sumo $C_{K,q}N^{1/q}\sqrt u$. En la excepción $\mathcal B'$ usamos $O(u)\le O(0)+(1+r^+)\mathcal N(0,u]$. La probabilidad de $\mathcal B'$ condicionada al perfil inicial es menor que cualquier potencia inversa de $N$. Así
$$
\|O(u)\|_q\le C_{K,q} N^{2/3+1/q}+o(1)\|O(0)\|_q+o(1),
$$
por Cauchy–Schwarz para la cantidad de marcas y tomando $A$ suficientemente grande. Por estacionariedad y la finitud a $N$ fijo se absorbe el segundo término. En particular para cada $a>0$ fijo y todo $j$,
$$
\mathbb P\{O(0)>aN\}\le C_{a,j}N^{-j}.
\tag{RangoN}
$$

**Encaje en un tiempo corto.** Sea $l=N/10$. En la losa que termina en cero, hacia los destinos vecinos $-1,0$, con error $O(e^{-cN})$ los dos conos hacia el pasado están en $[-\lfloor N/2\rfloor,0]$. En efecto, dentro de ese intervalo los relojes son independientes, y alcanzar el borde exige una cadena con cantidad de saltos de orden $N/2$ cuando la media de Poisson es $l$. Completamos a la recta con relojes independientes. En los mismos relojes de la losa consideramos dos primeros perfiles de la recta en equilibrio a pendientes $r-\epsilon,r+\epsilon$, con $\epsilon>0$ fijo pequeño que cabe en la ampliación. Los perfiles de entrada de la losa pueden ser independientes entre sí y del perfil del anillo.

Para los tres perfiles, los desplazamientos ganadores hacia ambos destinos difieren de $lv'(s)$ en menos de $\kappa\epsilon l/4$ salvo error $O_j(N^{-j})$, con $s$ la pendiente correspondiente. En efecto por (RangoN) el perfil del anillo al comienzo de la losa difiere de su recta anclada por menos de $aN$ en todo el cono, salvo ese error. Para las dos entradas de la recta vale lo mismo por [F] (EspP) a potencia dos y unión sobre el intervalo. Luego el ganador al evaluarlo con la recta inicial tiene pérdida a lo sumo $2aN$ frente al óptimo lineal. Para éste y las dos rectas de pendientes $s\pm w$ admitimos errores $aN$ respecto de sus velocidades por [C] (Gauss). Evaluar el mismo ganador en las dos rectas desplazadas muestra que su error de velocidad está acotado por $Cw+C'a/w$. Se fija $w$ pequeño y luego $a$ pequeño.

Los orígenes hacia cero en el perfil de mayor pendiente quedan entonces a la izquierda de los orígenes hacia $-1$ del anillo. Al encontrarse dos de esos caminos se intercambian sus colas y resulta $\eta_0^{(N)}\le\eta_0^{r+\epsilon}$. Para la otra desigualdad se usa el camino hacia cero del anillo y el de la pendiente menor hacia $-1$. Los gradientes de la recta tienen momentos uniformes por [F] (EspP) con longitud uno. Sobre la excepción basta $|\eta_0^{(N)}|\le |r|+O(0)$, la cota polinómica de los momentos de $O(0)$ obtenida antes y Cauchy–Schwarz. Esto prueba (MomN).

## 8. Una desigualdad de borrado suficiente y su error exacto

La hipótesis que sigue está **abierta**. Sea $0<\beta\le1$. Supongamos que para todo compacto interior y todo $r$ en él existen variables $Z$ con ley dependiente de $N,r$ tales que para $N$ grande
$$
\mathbb E Z=0,\qquad \mathbb E Z^2\le C N^{1-\beta},\qquad
v_{N+1}(r)\le \mathbb E v_N(r+Z/N)+ C N^{-1-\beta}.
\tag{Borra}
$$
Entonces
$$
0\le v(r)-v_N(r)\le C' N^{-\beta}.
\tag{Consecuencia}
$$
En particular $\beta=1$ bastaría para (Objetivo). Al borrar un gradiente $\eta_I$ de un perfil de período $N+1$, con $I$ uniforme independiente, la nueva pendiente es $r+(r-\eta_I)/N$. Para $Z=r-\eta_I$ las dos primeras condiciones de (Borra) ya se cumplen para $\beta=1$ por la suma fija y (MomN).

**Demostración de la implicación.** Escribamos $e_N=v-v_N\ge0$. Por (CU), la cota global de Lipschitz de $v$ y la distancia del compacto al borde,
$$
v(r+h)\le v(r)+v'(r)h+C h^2\quad(h\in\mathbb R).
$$
Por tanto $\mathbb E e_N(r+Z/N)\le e_{N+1}(r)+C N^{-1-\beta}$. La velocidad $v_N$ es convexa en $r$ por ser límite de las medias de máximos de funciones afines de la pendiente divididas por el tiempo. Para cualesquiera $x,y$ en un compacto pequeño con $2y-x$ dentro de la ampliación se tiene
$$
e_N(x)\le 2 e_N(y)+v(x)+v(2y-x)-2v(y)
\le 2e_N(y)+C|x-y|^2 .
\tag{CentroN}
$$
En efecto $2 v_N(y)\le v_N(x)+v_N(2y-x)\le v_N(x)+v(2y-x)$.

Fijemos $x$ y $h_0>0$ uniforme con $[x-2h_0,x+2h_0]$ dentro del compacto ampliado. Iteramos desde $M>N$ hacia atrás con partida $s_M=x$ y pasos $s_n=s_{n+1}+Z/n$ mientras $|s_{n+1}-x|\le h_0$, deteniendo el proceso al salir. Si se prefiere evitar cualquier requisito de selección medible, se puede escoger cada ley con soporte finito admitiendo un factor fijo en los errores. En efecto para $Z$ fijada se usa su esperanza condicional en particiones finitas crecientes de la recta, preservando la media y reduciendo el segundo momento. La convergencia en primera media basta para el costo por continuidad y crecimiento a lo sumo lineal de $v_n$ que se sigue de $1\le v_n\le v$. Para cada $n,s_{n+1}$ se precisa sólo un error $n^{-1-\beta}$, y el árbol de elecciones hasta el horizonte finito es finito.

La suma de las varianzas condicionales de los pasos detenidos es a lo sumo $C\sum_{n\ge N} n^{-1-\beta}\le C' N^{-\beta}$. La probabilidad de salida es a lo sumo $C'h_0^{-2}N^{-\beta}$ porque al detener el proceso su distancia final a $x$ sigue siendo mayor que $h_0$. Al sumar las desigualdades para el déficit se conserva el déficit del nivel en que se detuvo si hubo salida. Por no negatividad podemos descartarlo, y obtenemos
$$
\mathbb E[e_N(s_N)\mathbf1_{\{\text{sin salida}\}}]
\le e_M(x)+C' N^{-\beta}.
$$
Aplicamos (CentroN) en el evento de no salida, que tiene probabilidad al menos $1/2$ para $N$ grande. Usando la estimación de varianza se sigue $e_N(x)\le 4e_M(x)+C''N^{-\beta}$. Por §1 $e_M(x)\to0$ a $x$ fijo, y todas las demás constantes son uniformes en $x$ del compacto inicial. Así se prueba (Consecuencia).

### 8.1. La fórmula del error de borrado natural

Sea $x=(x_0,\ldots,x_N)$ un estado de gradientes en un anillo de tamaño $N+1$. Denotemos por $D_i x$ el estado obtenido al omitir la coordenada $i$ y conservar el orden cíclico. Sea $F_t$ la esperanza del incremento medio de altura hasta tiempo $t$ en el anillo de tamaño $N$, desde los gradientes que recibe como argumento. Es una función cíclica, con $F_0=0$. Escribimos $\mathcal L_n$ para el generador de los gradientes en tamaño $n$ y $\bar f_n(y)=n^{-1}\sum_j f(y_j)$. Por compensación y el semigrupo,
$$
F_t=\int_0^t P_s^{(N)}\bar f_N\,ds,\qquad
\partial_t F_t=\bar f_N+\mathcal L_N F_t .
$$
Estas identidades se justifican por la expansión en la superposición de relojes de tasa $N$. Por la actualización, la suma de valores absolutos de los gradientes aumenta a lo sumo en dos por salto, ya que las diferencias de dos estados no aumentan en norma uno con los mismos relojes, y el estado cero pasa a un estado de norma dos en cada salto.

Para una función cíclica $F$ en tamaño $N$ ponemos $B_i(F;x)$ igual a la expresión siguiente, donde $u=x_i$, $y=x_{i+1}$, $z=x_{i+2}$, $a=f(u)$, y la lista $R$ continúa en orden cíclico desde $x_{i+3}$ hasta $x_{i-1}$.
$$
B_i(F;x)=F(u-a,z+a,R)+F(y,z,R)-F(u-a,z,R)-F(y+a,z,R).
$$
Entonces
$$
\sum_i (\mathcal L_N F)(D_i x)
-\mathcal L_{N+1}\Big[\sum_i F(D_i x)\Big]
=\sum_i B_i(F;x).
\tag{Resto}
$$
En efecto una marca de $i$ es idéntica en las dos evoluciones para todo borrado distinto de $i$ e $i+1$. Al borrar $i$ la evolución original incrementa la primera coordenada conservada en $a$, sin contraparte en el anillo menor. Al borrar $i+1$ la evolución original sólo deja la disminución en $i$, y la menor además transfiere $a$ al sitio antes llamado $i+2$. Esto da los dos pares de términos de (Resto).

En el equilibrio cíclico $\mu$ de tamaño $N+1$ a pendiente $r$ resulta
$$
\boxed{\displaystyle
\mathbb E_\mu v_N\!\left(r+\frac{r-\eta_0}{N}\right)-v_{N+1}(r)
=\lim_{T\to\infty}\frac1T\int_0^T
\mathbb E_\mu B_0(F_t;\eta)\,dt .}
\tag{ErrorN}
$$
En efecto se aplica (Resto) a $F_t$, se divide por $N+1$ y se toma esperanza. El término del generador grande se anula por estacionariedad y $\sum_i\bar f_N(D_i x)/(N+1)=\bar f_{N+1}(x)$. Se integra en $t$. Para cada estado inicial $y$, $F_T(y)/T\to v_N(\bar y)$ donde $\bar y$ es la densidad, comparando con la recta de esa pendiente a costo acotado por la oscilación inicial corregida. Para $T\ge1$ dominan $v(\bar y)$ más esa oscilación, de esperanza finita a $N$ fijo por §1.

### 8.2. Una obstrucción al signo puntual

No se puede acotar el promedio sobre sitios de $B_i(F_t;x)$ desde abajo por $-C/N^2$ para todo estado, ni siquiera restringiendo a estados de probabilidad estacionaria positiva y tiempos pequeños fijos.

Tomemos $N+1$ múltiplo de cuatro, pendiente cero y el estado $x$ que repite $(3,-1,-2,0)$. Tiene probabilidad positiva para una ley estacionaria entera obtenida desde cero en §1. En efecto se fija un estado inicial entero con masa positiva. Trasladamos sus alturas por una constante común para escribirlas como enteros. Elevamos con las marcas necesarias todos los sitios de residuo cero módulo cuatro a un mismo nivel suficientemente alto, congelando los demás. Podemos hacerlo porque después de la primera marca cada repetición consecutiva aumenta esa altura en uno. A continuación hacemos sonar una vez todos los sitios de residuo uno, luego los de residuo dos y por último los de residuo tres. Se obtiene el patrón $(3,-1,-1,-1)$ de gradientes. Una marca adicional en cada sitio de residuo dos da el estado deseado. Es una palabra finita de probabilidad positiva.

Para $F=\bar f_N$, el término $N B_i(F;x)$ vale
$$
f(z+a)-f(z)-f(y+a)+f(y).
$$
En los cuatro residuos sucesivos se obtienen $-1,1,0,-1$ respectivamente, cuya suma es $-1$. Además $\mathcal L_N\bar f_N$ es de Lipschitz a lo sumo $C/N$ en norma uno, porque es el promedio de las funciones locales
$$
1-f(u)+f(y+f(u))-f(y)
$$
de dos coordenadas consecutivas. El semigrupo conserva esa cota de Lipschitz por la contracción para relojes comunes. Integrando dos veces,
$$
\left|(F_t-t\bar f_N)(w)-(F_t-t\bar f_N)(w')\right|
\le C t^2\|w-w'\|_1/N.
$$
En cada par de términos de (Resto) se cambia una sola coordenada en $a\le4$ para este estado. En consecuencia
$$
\frac1{N+1}\sum_i B_i(F_t;x)=-\frac{t}{4N}+O(t^2/N)
$$
con constante absoluta. Esto descarta el signo puntual incluso tras promediar sobre los borrados. No refuta (Borra), porque (ErrorN) promedia también sobre la ley estacionaria y sobre tiempos largos. Una cuestión precisa es si la parte negativa que sobrevive a ambos promedios es $O(N^{-2})$.

## 9. El error de borrado como flujo de una medida de masa fija

Esta sección utiliza el par de alturas de [objetivo.md](objetivo.md) §4, pero la primera línea se deja **determinista** hasta aplicar la estacionariedad al final. Probamos las identidades sin (CU). La ventaja sobre (ErrorN) es que no queda un límite temporal. El signo de una correlación sigue abierto.

Escribimos $P=N+1$, $M=Pr$ entero, $h_{i+P}=h_i-M$, $h$ entera, $\eta_i=h_{i-1}-h_i$ y $\ell_i=M-\eta_i=h_i-h_{i+N}$. Para cada entero $k$ usamos un perfil reflejado $b^k_j=\max(a^k_j,a^k_{j+1})$ de torsión $k$ y período $N$, como en (Costura). Tomamos la media sólo en esa línea, denotada por $\mathbb E_b$. Elegimos las constantes de modo que $\mathbb E_b b_j^k=jk/N$, posible por la simetría cíclica. Las alturas pueden anclarse en un entero antes de corregir la constante. Se acoplan los gradientes de $a^k$ a todas las masas enteras con el mismo reloj y en orden creciente. Basta iniciar con todos los gradientes nulos salvo uno de valor $k$ en la misma posición aleatoria uniforme, y promediar en el tiempo. Hay ajuste conjunto por el ajuste de cada marginal en §1, usando en la coordenada $k$ una probabilidad de excepción a lo sumo $\epsilon 2^{-|k|}/3$. La estacionariedad y el orden se comprueban en cada proyección finita. Como en [objetivo.md](objetivo.md) §4.3, los incrementos $b_j^{k+1}-b_j^k$ son escaleras no decrecientes con un salto unitario por período.

Definimos
$$
F_i^k(h)=\mathbb E_b\max_{i<j\le i+N}(h_j+b_j^k),\qquad
G_i^k=F_i^{k+1}-F_i^k-(i+1)/N,\qquad
u_k=N\big[v_N((k+1)/N)-v_N(k/N)\big].
$$
El campo $G^k$ es periódico de período $P$ y toma valores en $[0,1]$. En efecto al anclar cada $b$ en $i+1$, la variación entre las dos masas en la ventana es cero o uno en cada coordenada. Denotamos por $\Phi_j$ la inserción de una marca en $j$ de $h$ en el anillo de tamaño $P$, y por $\mathcal L=\sum_j(\Phi_j^*-1)$ su generador, donde $\Phi_j^*F(h)=F(\Phi_j h)$.

**Proposición.** Los campos
$$
A_i^k=\frac{u_k}{N}-\mathcal L G_i^k,\qquad
B_i^k=\frac1N+G_i^k-G_{i-1}^k
$$
satisfacen, para cada perfil inicial $h$,
$$
\boxed{\displaystyle
0\le A_i^k,B_i^k\le1,\qquad
\sum_{i=1}^P B_i^k=\frac PN,\qquad
\mathcal L B_i^k=A_{i-1}^k-A_i^k.}
\tag{ContinuidadN}
$$
Además $A_i^k$ y $B_i^k$ son no decrecientes en la coordenada $h_i$. Para $B_i^k$ se tiene también monotonía no decreciente en $h_{i-1}$. Aquí se varía una sola clase de residuos de $h$ manteniendo la torsión.

**Prueba de (ContinuidadN).** Ponemos
$$
\begin{aligned}
C_i^k&=\max\Big\{h_{i+1},\max_{i<j\le i+N}
(h_j+b_j^k-b_{i+1}^k-1)\Big\},\\
T_i^k&=\max_{i<j<i+N}(h_j+b_j^k-b_i^k),\\
D_i^k(U)&=(h_i-U_i^k)^+-(h_{i+N}+k-U_i^k)^+ .
\end{aligned}
$$
La comparación de las marcas en (Costura) da para **cada** $h$
$$
\mathcal L F_i^k=v_N(k/N)+\mathbb E_b D_i^k(C),\qquad
F_{i-1}^k-F_i^k=\mathbb E_b D_i^k(T).
\tag{DosD}
$$
En la primera, el crecimiento esperado al mover la línea reflejada es $v_N(k/N)$ con $h$ fijo, porque después de restar $a_0^k$ el máximo sólo depende de los gradientes reflejados y de $h$. En la segunda se comparan ventanas vecinas, cuyos candidatos no comunes son $h_i+b_i^k$ y $h_{i+N}+k+b_i^k$. Por tanto $A_i^k$ y $B_i^k$ son respectivamente las medias de $D_i^k(U)-D_i^{k+1}(U)$ para $U=C,T$. Para ambas elecciones de $U$, $U_i^{k+1}-U_i^k\in\{0,1\}$. Si el incremento es uno, la diferencia de $D$ es el indicador de $h_i>U_i^k$. Si es cero, es el indicador de $h_{i+N}+k\ge U_i^k$. Esto da las cotas. La masa y la ecuación del generador siguen de las definiciones.

Los dos indicadores son no decrecientes en $h_i$, porque los umbrales no usan esa clase de residuos de $h$. Para $T_i^k$ tampoco usan la clase $i-1$ y el segundo indicador es no decreciente en $h_{i+N}=h_{i-1}-M$. Esto prueba las monotonías indicadas.

**Error en el equilibrio.** Tomamos ahora $h$ con ley estacionaria ordinaria cíclica de §1, independiente de las líneas reflejadas. Se tiene $\mathbb E A_i^k=u_k/N$ y $\mathbb E B_i^k=1/N$. Para el primero se usa la estacionariedad y para el segundo la simetría y la masa fija. Sea $m$ cualquier entero y denotemos por $\sum_{k=m}^{l-1}$ la suma orientada, es decir el negativo de $\sum_{k=l}^{m-1}$ si $l<m$. Entonces
$$
\begin{aligned}
v_P(r)-v_N(m/N)
&=\mathbb E\sum_{k=m}^{\ell_i-1} A_i^k,\\
r-m/N&=\mathbb E\sum_{k=m}^{\ell_i-1} B_i^k .
\end{aligned}
\tag{OrientaN}
$$
En efecto $D_i^{\ell_i}(U)=0$ por igualdad de los dos candidatos, para ambos umbrales. Se telescopan las diferencias respecto de $k$ antes de integrar en $h$. Por (DosD) la primera media es $v_P(r)-v_N(m/N)$ usando que $F_i^m-h_i$ es estacionario e integrable. La segunda es $\mathbb E(F_{i-1}^m-F_i^m)=r-m/N$ por traslación de los perfiles. Las sumas son integrables por $|\ell_i-m|\le|M-m|+|\eta_i|$.

En particular con $m=\lfloor Nr\rfloor$, usando la interpolación de [objetivo.md](objetivo.md) §3.2,
$$
\boxed{\begin{aligned}
v_P(r)-v_N(r)&=\mathbb E\sum_{k=m}^{\ell_i-1}(A_i^k-u_m B_i^k),\\
v_P(r)-\mathbb E v_N(\ell_i/N)
&=\mathbb E\sum_{k=m}^{\ell_i-1}(A_i^k-u_k/N).
\end{aligned}}
\tag{BorraFlujo}
$$
En la segunda línea se resta el incremento de velocidad de $m$ a la torsión aleatoria $\ell_i$, que es $Nr+(r-\eta_i)$. Esta es la parte del error de borrado que queda por encima del costo de convexidad. La fórmula es válida a torsión entera del anillo grande.

**Integración por partes.** Para todo entero $m$ fijo se tiene
$$
\boxed{\displaystyle
\mathbb E[(r-\eta_i)A_i^m]
=\frac{v_P(r)}{N}-\mathbb E\big[f(\eta_i) B_{i+1}^m(\Phi_i h)\big].}
\tag{PostN}
$$
En efecto, ponemos $V_j=h_j+rj$ y observamos que $V_j-V_{j-1}=r-\eta_j$. El observable $\sum_j (V_j-h_0)B_{j+1}^m$ es estacionario e integrable. Al sumar por partes en $j$,
$$
\sum_j(r-\eta_j)A_j^m
=\sum_jV_j(A_j^m-A_{j+1}^m)
=\sum_j V_j\mathcal L B_{j+1}^m.
$$
El generador aplicado a $\sum_j V_j B_{j+1}^m$ añade a esta cantidad $\sum_j f(\eta_j) B_{j+1}^m(\Phi_j h)$. Por la masa fija la media de ese generador es $(P/N)v_P(r)$. Al dividir por $P$ y usar traslación se obtiene (PostN). Por monotonía el peso posterior en la derecha es al menos $B_{i+1}^m(h)$, pero falta estimar la correlación con $f(\eta_i)$.

Equivalentemente el primer balance de (BorraFlujo) es
$$
v_P(r)-v_N(r)=\frac{v_P(r)}{N}
-\mathbb E\big[f(\eta_i)B_{i+1}^m(\Phi_i h)\big]
+\mathbb E\sum_{k=m}^{\ell_i-1}(A_i^k-A_i^m).
\tag{DescompN}
$$
Para verlo usamos la primera fórmula de (OrientaN), $\ell_i-m=(r-\eta_i)+(Nr-m)$ y $\mathbb E A_i^m=u_m/N$. Para cada $k\ge m$ fijo se tiene $\mathbb E(A_i^k-A_i^m)=(u_k-u_m)/N\ge0$. Esta identidad de curvatura con signo no controla la suma hasta el extremo aleatorio, ni permite quitar el término de (PostN).

### 9.1. Fallo de la monotonía en la torsión incluso tras integrar la segunda línea

El argumento que controlaría la suma residual en (DescompN) mediante el **módulo** de la variación de $A_i^k$ y después únicamente mediante el salto de velocidad $u_{k+1}-u_k$ tropieza con un fallo ya en $N=2$. Se puede tener
$$
u_2=u_1,\qquad \mathbb E|A_0^2-A_0^1|>0 .
$$

En el anillo de dos sitios con torsión entera $k\ge0$, después de cada marca el gradiente del sitio que acaba de sonar es estrictamente negativo y el otro es estrictamente positivo. Tras el primer cambio de sitio en la palabra de marcas, el gradiente negativo es el opuesto del largo de la última racha de repeticiones de un mismo sitio. En efecto, al cambiar se reinicia en $-1$ y con cada repetición decrece en uno. En equilibrio ordinario la racha tiene media dos por independencia y equiprobabilidad de los símbolos en la superposición de tasa dos. El pasado de esa superposición se obtiene en cualquier horizonte iniciando en equilibrio, y la probabilidad de no haber visto aún un cambio tiende a cero. Así $v_2(k/2)=2+k/2$ y $u_1=u_2=1$. Para la altura reflejada las dos diferencias posibles $b_2^k-b_1^k$ son $0,k$ con probabilidad $1/2$ cada una cuando $k>0$. Esto se ve sustituyendo $b_j^k=\max(a_j^k,a_{j+1}^k)$ y usando que $a_2^k-a_1^k$ es estrictamente negativa o estrictamente mayor que $k$, con probabilidades iguales.

En el anillo directo de tres sitios con torsión cero, el patrón
$$
h_0=0,\qquad h_1=-2,\qquad h_2=-1
$$
módulo constante tiene probabilidad estacionaria positiva. Desde cualquier estado entero fijo de masa positiva se puede hacer sonar $1$ tantas veces seguidas como haga falta para que quede encima de los otros dos, y luego $2,0$ en ese orden. Para este patrón $C_0^k=\max(-2,-2+b_2^k-b_1^k)$. Sustituyendo en (DosD), las medias en la segunda línea de $D_0^1(C),D_0^2(C),D_0^3(C)$ son respectivamente $0,-1,-3/2$. Por ello $A_0^1=1$ y $A_0^2=1/2$. La conclusión vale tras promediar en la ley dual, sin efectuar ningún condicionamiento en sus etiquetas.

Este ejemplo impide una desigualdad sin término adicional que dominara $\mathbb E|A_i^{k+1}-A_i^k|$ por un múltiplo de $(u_{k+1}-u_k)/N$ para todos los períodos y todas las torsiones. No impide una desigualdad con signo para la suma de (DescompN) acoplada al gradiente borrado, ni da un contraejemplo en el régimen asintótico de (CU).

## 10. Colas exponenciales ordinarias y en una etiqueta de masa unitaria

Bajo (CU), en todo compacto interior, para cada $N$ se toma el equilibrio ordinario cíclico de §1. Entonces
$$
\mathbb P\{|\eta_i|>z\}\le C e^{-c z}
\qquad (N\ge2,\ z\ge0).
\tag{ExpN}
$$
Esto refuerza (MomN). Con torsión entera $l$ y el acoplamiento en orden de las masas $l,l+1$, sea $X$ la posición de la unidad extra. Para la pendiente inferior $r=l/N$ se tiene también, para **cualquier** desplazamiento determinista $j$,
$$
N\,\mathbb P\{X=i,\ |\eta_{i+j}|>z\}
=\mathbb P\{|\eta_{X+j}|>z\}\le C e^{-c z}.
\tag{EtiqExp}
$$
Los gradientes son los de la menor masa. La mayor difiere a lo sumo en uno. La observación es en un instante ordinario, con origen trasladado a la etiqueta, sin exigir que esté por moverse. La prueba usa sólo la cota (Gauss) de [C], el cono de [A] y el argumento de cruces. No requiere (Pol) ni (Pu).

### 10.1. Oscilación a escala lineal en el anillo

Fijamos $b\in(0,1]$. Para $N$ suficientemente grande según $b$ y $z\ge b N$, se cumple desde cualquier perfil inicial independiente de los relojes futuros, en tiempo $t=D z/b$ con $D$ grande fijo según $b$,
$$
\boxed{\mathbb P\{\operatorname{osc}(h_i(t)+ri)>z\mid h(0)\}
\le C_b e^{-c_b z}.}
\tag{LinExp}
$$
Pongamos $m_0=\max_i(h_i(0)+ri)$ y elijamos $y$ donde se alcanza. La cota superior en cada sitio $x$ por $m_0+tv(r)+z/2$ salvo error exponencial sigue de la comparación con la recta de pendiente $r$, (Clon) para la exponencial y [C] §2, cota del momento centrado y $\mathbb E W_t\le tv$. En efecto $z/t=b/D$ es una constante positiva fija.

Para la cota inferior tomamos $0<\epsilon<1/4$, que se elegirá después de $D$. Sea $n\equiv x-y\pmod N$ el entero de esa clase más cercano a
$$
(1-\epsilon) t v'(r)+\epsilon t/2.
$$
El error es a lo sumo $N/2\le t/(2D)$. Por (CU), para $D$ suficientemente grande se puede elegir $s$ en la ampliación del compacto de forma que
$$
(1-\epsilon)t v'(s)=n-\epsilon t/2,\qquad |s-r|\le C/D.
$$
Desde $(x,t)$ retrocedemos por $d=\lfloor(1-\epsilon)t/L\rfloor$ losas sucesivas de duración entera $L$, fija y grande según $\epsilon$. Pedimos $N>3L+1$. En cada losa, dado el destino en su extremo posterior, se toma el mejor premio inclinado en $s$ desde la recta admitiendo desplazamientos hasta $3L$. Con probabilidad al menos $1-\epsilon/100$ dicho premio vale al menos $(v(s)-\epsilon)L$ y el desplazamiento elegido difiere de $Lv'(s)$ en menos de $\epsilon L/20$. En efecto las filas que se usan tienen relojes independientes, el cono de Poisson de la recta excede $3L$ con probabilidad exponencialmente pequeña y se aplica [C] (Gauss) en $s$ y $s\pm w$. Al evaluar el mismo ganador en las rectas desplazadas, con errores de premio $aL$ en las tres rectas la diferencia de su velocidad con $v'(s)$ es a lo sumo $Cw+2a/w$. Se elige $w$ pequeño y luego $a<\epsilon$ pequeño según $w,\epsilon$.

El premio inclinado en cada losa es no negativo por la opción vertical. La elección del destino sólo usa las losas posteriores. Se desempata de modo idéntico en todos los sitios. Por independencia temporal y traslación, las indicadoras de fallo en las $d$ pruebas son independientes con la misma ley, uniforme en el sitio de destino. Con error $C_\epsilon e^{-c_\epsilon t}$ hay a lo sumo $\epsilon d/30$ fallos. En ese caso el desplazamiento total $n_0$ difiere de $dL v'(s)$ en a lo sumo $(1/20+3/30)\epsilon t$. Para $N$ suficientemente grande se sigue
$$
\epsilon t/4\le n-n_0\le 3\epsilon t/4.
$$
En la porción restante de duración $t-dL\ge\epsilon t$ se avanza ese número de veces y después se sigue verticalmente. El acceso por la cadena que avanza en cada ocasión falla con probabilidad $\le C_\epsilon e^{-c_\epsilon t}$ por la cola de Poisson. El número necesario de avances se conoce antes de ver esos relojes. Si reaparecen residuos, la misma ley de tiempos de exploración se obtiene por Markov fuerte en el proceso conjunto de los relojes invertidos. La pérdida de inclinación en $s$ es a lo sumo $|s|\epsilon t$. Así, salvo los errores indicados,
$$
\begin{aligned}
h_x(t)+rx
&\ge m_0+(1-\epsilon/30)dL(v(s)-\epsilon)-|s|\epsilon t+(r-s)n\\
&\ge m_0+tv(r)-C(\epsilon+D^{-2})t-C L.
\end{aligned}
$$
Se usa $|n-tv'(s)|\le\epsilon t$ y (CU) entre $s,r$. Primero se fija $D$ grande para $C D^{-2}\le b/(8D)$ y luego $\epsilon$ pequeño para $C\epsilon\le b/(8D)$. Se fija $L$ y se toma $N$ grande para absorber $C L$ en $z/4$. La unión en $x$ prueba (LinExp).

**Constantes para $b$ pequeño.** En equilibrio se obtiene además, para $N$ grande,
$$
\mathbb P\{\operatorname{osc}(h_i+ri)> bN\}\le C e^{-c N b^{12}}
\qquad(N^{-1/20}\le b\le1).
\tag{LinVar}
$$
En efecto se usa la prueba anterior con $z=bN$, $D=D_0/b$, $\epsilon=\epsilon_0 b^2$, $D_0$ grande y $\epsilon_0$ pequeño. Para las tres rectas se toman $w=w_0\epsilon$ y $a=a_0\epsilon^2$ con constantes pequeñas. En $L=\lceil L_0 b^{-9}\rceil$ el error de (Gauss) es $\le C(1+L)e^{-c\epsilon^4L}$, que se hace menor que $\epsilon/100$ para la unión de los fallos eligiendo $L_0$ grande. La cota de Chernoff para el exceso de losas malas da error $C e^{-c\epsilon d}\le C e^{-c' N b^{10}}$, pues $d\ge c N b^8$. Por ejemplo se usa el momento exponencial a parámetro uno y $(e-1)/100<1/30$. El error del tramo final es a lo sumo $C e^{-c\epsilon t}$. El error superior por (Clon) y la cota de momento de [C] es $C e^{-c z^2/t}=C e^{-c' b^3N}$ en cada sitio. Las restricciones de tamaño se cumplen uniformemente ya que $L/(bN)=O(N^{-1} b^{-10})=O(N^{-1/2})$ y $N b^{12}\ge N^{2/5}$. Se absorbe la unión en $N$ y se usa estacionariedad.

### 10.2. Localización del gradiente y de la etiqueta

Por estacionariedad (LinExp) vale en cualquier instante ordinario. En particular, para $z\ge bN$ y $b$ fijo se obtiene (ExpN) por $|\eta_i|\le|r|+\operatorname{osc}(h_j+rj)$ aplicando (LinExp) con $b/2$. En (EtiqExp) se puede pagar incluso el factor $N$ en este rango. Los períodos acotados resultantes de elegir $b$ se tratan con §1. En efecto el número de marcas desde el último doble barrido tiene cola exponencial por la misma suma de §1, aplicando Cauchy–Schwarz al momento exponencial de parámetro suficientemente pequeño para que la probabilidad geométrica domine el factor de Poisson. Esto vale para las leyes construidas allí y, desde una ley estacionaria arbitraria, se hace tender a cero la probabilidad de no haber visto un barrido en el horizonte pasado.

Tratamos ahora $z$ grande y $z<bN$, con $b$ pequeño fijo. Usaremos una losa final de duración $S=N/10$. Para los destinos vecinos $p-1,p$ del levantamiento los conos quedan en $[p-\lfloor N/2\rfloor,p]$ salvo error $C e^{-cN}$. Se completa a la recta con relojes independientes. Fijamos $d_*>0$ pequeño que cabe en la ampliación del compacto, y $0<\theta<1/2$ suficientemente pequeño. Para pasar entre escalas empleamos [palm_unidades.md](palm_unidades.md) §2 (Orden), sólo para destinos vecinos. Indicamos los parámetros porque se usará que cada excepción se observa en un intervalo de relojes de duración controlada.

Elegimos $L_*>1$ fijo tal que $L_*\theta^4\ge2$ y $\log(1/\theta)/\log L_*<1/100$. Partimos de $s_0=z$, tomamos $s_j=L_*^j z$, $a_j=\theta^j d_*$ y paramos en el primer $J$ tal que $s_J\ge S/L_*$. Tomamos $b<1/(10L_*)$ de modo que $J\ge1$. En el último enlace se pone $s_{J+1}=S$, sin variar $a_{J+1}=\theta^{J+1}d_*$. Así $a_{J+1}\ge c (z/N)^{1/100}$.

Por (LinVar) al comienzo de la losa de duración $S$, salvo error $C e^{-c N a_{J+1}^{24}}$, el perfil de entrada del anillo difiere de la recta anclada de pendiente $r$ en menos de $d a_{J+1}^2 N$ en el cono, para $d>0$ fijo pequeño. En efecto $d a_{J+1}^2\ge N^{-1/20}$ para $N$ grande. Por [C] (Gauss) y las dos rectas desplazadas como en §10.1, con una pérdida adicional $2d a_{J+1}^2N$ en el premio del óptimo al medirlo desde la recta original, los desplazamientos de todos los óptimos del anillo hacia los dos destinos están a distancia $<\kappa a_{J+1}S/4$ de $Sv'(r)$. Para las dos rectas de pendientes $r\pm a_{J+1}$ se tiene la misma cota con $v'$ en la respectiva pendiente. Se toma $w=w_0a_{J+1}$ y luego $d$ pequeño, y el nuevo error es $C(1+N)e^{-c N a_{J+1}^4}$. Por el orden de los orígenes los óptimos se cruzan y el gradiente del anillo queda encajado entre los de las dos rectas. En todas estas excepciones se puede pagar un factor $N$, pues $N a_{J+1}^{24}\ge c N^{1-24/100} z^{24/100}\ge c'\max(N^{1/2},z)$.

Para cada $0\le j\le J$, el gradiente de la recta de horizonte $s_j$ con pendiente $r+a_j$ domina al de horizonte $s_{j+1}$ con pendiente $r+a_{j+1}$ salvo un evento de relojes de duración $s_{j+1}$ de probabilidad $\le C(1+s_j)^2 e^{-c s_j a_j^4}$. El orden se invierte para el signo menos. Es la comparación (Orden) citada. Se compara el desplazamiento del ganador corto, separado de $v'(r)s_j$ en el sentido requerido por al menos $3\kappa a_j s_j/4$ tras reducir $\kappa$ si hace falta, con el del tramo final del largo a distancia $\le\kappa a_j s_j/4$. El último control usa $s_{j+1}\le L_*s_j$ y (Gauss) también en la losa restante, con tolerancia fija pequeña por $s_j a_j^2$. La unión sobre los destinos posibles del tramo restante se corta en $3s_j$ desplazamientos por el cono. En $s_0=z$ la diferencia de las alturas de las rectas en los destinos vecinos tiene módulo $\le z$ por (Gauss) salvo error $C e^{-cz}$. Esto prueba (ExpN) ya que $s_j a_j^4\ge d_*^4 2^j z$.

En (EtiqExp), para cada evento $E$ de relojes de duración $T$ que termina en el instante de observación se tiene
$$
N\mathbb P\{X=i,E\}\le \mathbb E[(1+D_i)\mathbf1_E]
\le C(1+T)\mathbb P(E)^{1/2}.
$$
En efecto $D_i$ cuenta los avances del cono hacia atrás por los relojes de la trayectoria de la unidad. Al ir hacia delante desde $q$ se avanza a $q+1$ sólo al sonar $q$. En el sentido inverso se explora por tanto $i-1,i-2,\ldots$, eligiendo la marca más reciente en cada paso. Aun volviendo al mismo residuo la ley de $D_i$ es Poisson de media $T$. La posición al comienzo es uniforme independiente de los relojes posteriores, y hay a lo sumo $1+D_i$ residuos de partida. Se admiten relojes auxiliares independientes en $E$. Aplicamos la desigualdad a las excepciones de cada enlace con $T=s_{j+1}$ y al fallo en el nivel inicial con $T=z$. Los factores polinómicos en $s_j$ son sumables con error $C e^{-cz}$ por la cota geométrica ya indicada. Los errores del encaje de horizonte $S$ se pagaron con $N$. Esto demuestra (EtiqExp).

## 11. Número de casi máximos frente a una línea arbitraria

Esta estimación se refiere al período **común** $N$. Fijamos una pendiente $r$ y un perfil directo determinista $h$ con $h_{i+N}=h_i-Nr$, sin ninguna condición de regularidad. Sea $b$ una línea reflejada estacionaria ordinaria como en §9, con $b_{i+N}=b_i+Nr$. Definimos
$$
M(h,b)=\max_{1\le i\le N}(h_i+b_i),\qquad
K_z(h,b)=\#\{1\le i\le N:h_i+b_i\ge M(h,b)-z\}.
$$
Bajo (CU), para cada $\epsilon>0$, uniformemente en $h,N$ y localmente en $r$,
$$
\boxed{\displaystyle
\mathbb P_b\{K_z(h,b)\ge e^{\epsilon z}\}\le C_\epsilon z^{-1/2}
\qquad(z\ge1).}
\tag{CasiN}
$$
Si en el compacto ampliado se dispone de la presión $\Delta_a=O(a^p)$ con $2\le p\le3$, se obtiene $C_\epsilon z^{1/p-1}$. En particular se admite la potencia previa de [G]. No se usa una estimación de la probabilidad de dos contactos especificados.

### 11.1. Crecimiento esperado tras desplazar la línea reflejada

Con las mismas reglas de §9, escribimos
$$
p_i=\big[1+\max(h_i,h_{i-1})+b_i-M(h,b)\big]^+.
$$
Para **cada** perfil $h$, $\sum_i\mathbb E_b p_i=v_N(r)$ por compensación en la línea reflejada estacionaria. Una inserción en $h$ produce exactamente el mismo aumento $p_i$ que la inserción correspondiente en la línea reflejada. Por tanto si $h(t)$ parte de $h$ y usa relojes independientes de $b$, para $d$ entero y $b^{[d]}_i=b_{i-d}+rd$,
$$
\mathbb E[M(h(t),b^{[d]})-M(h,b)]=t v_N(r).
\tag{DespN}
$$
En efecto $\mathcal F(h)=\mathbb E_b M(h,b)$ satisface $\mathcal L_N\mathcal F=v_N(r)$ en todo estado, y reemplazar $b$ por $b^{[d]}$ conserva $\mathcal F$ por simetría cíclica y centrado del anclaje. Se puede anclar $b$ inicialmente en cero. Las integrabilidades a $N$ fijo siguen de §1. Cada salto de $\mathcal F$ es no negativo y a lo sumo $v_N(r)$.

Además se tiene
$$
\mathbb E_b |M(h,b^{[d]})-M(h,b)|\le C|d|.
\tag{GiroN}
$$
En efecto la media de la diferencia es cero. Para $d=-1$ la parte positiva se acota por
$$
|1+r|+\sum_i[1+h_i+b_{i+1}-M(h,b)]^+
\le |1+r|+\sum_i p_i.
$$
La estimación para los dos signos y para todo $d$ sigue por telescopado e invariancia de las diferencias bajo traslación de $b$ con corrección de la pendiente. Es importante que el control no depende del rango de $h$ ni de $N$.

### 11.2. Un puente de costo exponencial arbitrariamente pequeño por unidad de exceso

Para cada $\epsilon>0$ y cada $r$ en un compacto interior, escribimos $c=v'(r)$. Hay duraciones $t\asymp_\epsilon z$ con $d=ct$ entero, tales que, para $z$ suficientemente grande,
$$
\mathbb P\{H(t,d)+rd>t v(r)+3z\}\ge e^{-\epsilon z/2}.
\tag{EnsayoN}
$$
Aquí la semilla es de la recta independiente y las constantes son uniformes en el compacto. Para verlo fijamos $0<\lambda<\epsilon/40$ suficientemente pequeño. Usamos la separación estricta $L_c(\lambda)>\lambda g(c)$ de [B] §3, revisada abajo, y $g(c)=v(r)-rc$ de [A] (Leg). Tomando $T=n/c$, $n$ entero grande, la esperanza de $e^{\lambda(H(T,n)-T g(c))}$ tiende a infinito. Existe entonces un $n$ fijo y un $a>0$ con
$$
\mathbb P\{H(T,n)-T g(c)>a\}>e^{-2\lambda a}.
$$
De otro modo la integral de la cola positiva daría momento exponencial a lo sumo dos. La desigualdad estricta persiste en un entorno de $r$ con el mismo $n,a$ y con $T=n/v'(r)$ adaptado. En efecto el evento es abierto respecto del umbral y el premio de un rectángulo de $n+1$ filas se mantiene al variar el tiempo en una vecindad casi segura de cada tiempo determinista positivo. Se usa Fatou. Un subcubrimiento finito del compacto da cotas uniformes superior e inferior positivas de $a,T$. Concatenando $\lceil3z/a\rceil$ copias independientes de ese puente se obtiene (EnsayoN) por superaditividad camino por camino y $2\lambda(3z+a)<\epsilon z/2$ para $z$ grande.

**Dependencia de [B].** Explicamos los pasos de la separación que se usan. Con $\gamma=\lambda/2$ y $r'$ en un compacto, la suma $\sum_{n\ge0}\mathbb E\exp(\gamma H(t,n)+\gamma r'n)$ es submultiplicativa por corte temporal. Cada sumando es a lo sumo el momento del máximo libre, y la cola para $n>Dt$ es exponencialmente pequeña por [A] (Cam) aplicado al número máximo de marcas con peso exponencial. Por tanto la tasa de la suma coincide con $P(\gamma,r')$ y hay un $n\le Dt$ que cumple [B] (1). Para $t=2^{3J}$ la aproximación determinista de [B] §3.1 usa las medias de las pendientes diádicas del camino monótono detenidas al superar $8D$. Son martingalas acotadas por $16D$ respecto de un tiempo uniforme. Por ortogonalidad la suma de cuadrados de las normas de sus diferencias está acotada. Las primitivas entre dos mallas consecutivas difieren en norma uno a lo sumo en la anchura gruesa por la norma dos de la diferencia de pendientes, por cancelación en cada celda. La variación media entre pendientes vecinas se estima sumando las variaciones de las diferencias, con la razón entre números de celdas. Las dos sumas geométricas de [B] son por ello acotadas en norma dos sobre los niveles. En algún $J\le j<2J$ ambas cantidades normalizadas son $O(J^{-1/2})$. El conjunto detenido tiene longitud a lo sumo $t/8$, por la media de las pendientes. En ramas no detenidas la primitiva límite coincide con el camino en puntos de continuidad. Redondear sus aproximantes a múltiplos de $w_j=t2^{-j}/\sqrt J$ deja $O(2^j)$ de presupuesto de segundas diferencias enteras y un primer paso $O(\sqrt J)$, de modo que hay a lo sumo $\exp(C2^j)$ elecciones. Esto da ocupación de un corredor de volumen $\le C t w_j$ por tiempo $t/2$ al menos.

Por palomar ponderado hay un nivel y un corredor fijos que conservan el momento de (1) con pérdida de un factor a lo sumo $J\exp(C2^j)$. En ese corredor se agregan marcas de tasa $\alpha$ independientes. El camino elegido puede cobrar las marcas nuevas permaneciendo en su fila, ganando un factor al menos $\exp(\gamma\alpha t/2)$ en el momento sobre ese evento. El momento de orden dos de la densidad del cambio en el campo es $\exp(\alpha^2 V)$, $V$ el volumen. Por Cauchy–Schwarz y la cota de un destino por $e^{tP(\lambda,r')}$ se llega, al elegir $\alpha$ proporcional a $\lambda/w_j$ con constante pequeña, a
$$
t[P(\lambda,r')-2P(\lambda/2,r')]
\ge 2^j(c_0\lambda^2\sqrt J-C_0)-O(\log t).
$$
Se fija $J$ suficientemente grande según $\lambda$. La ganancia es uniforme en $r'$ del compacto. Se pasa a $L_c$ por la dualidad de presión de [A] §11.3 (LPt), (Dual) tomando un minimizador para $\lambda$. Éste queda en un compacto uniforme porque $P(\lambda,r')\ge\lambda\max(1,1+r')$, $P(\lambda,0)=O(\lambda)$ y $c$ está separado de cero y uno. El mismo $r'$ es competidor para $\lambda/2$ y $2L_c(\lambda/2)\ge\lambda g(c)$. No entra la hipótesis (C1).

### 11.3. Pruebas simultáneas desde casi máximos

Fijados $t,d$ de (EnsayoN), definimos
$$
Y=M(h(t),b^{[d]})-M(h,b)-t v(r).
$$
Por (DespN) y (Clon), $\mathbb E Y\le0$. Si $N<e^{\epsilon z}$ el evento de (CasiN) es vacío. En otro caso, para $z$ grande $d+1<N/2$. Elegimos antes de ver los relojes futuros un sitio $i$ que maximiza $h_i+b_i$. Un puente hasta $i+d$ da, en el evento de acceso,
$$
Y\ge H_i(t,d)+rd-tv(r).
$$
El rectángulo usa $d+1$ clases distintas, y condicionalmente en $b$ el premio tiene la ley de la recta. Por (P) de §3 a potencia $p$ la parte negativa en ese evento tiene media a lo sumo $C t^{1/p}$. Aquí $d/t=c$ exactamente. En caso de falta de acceso se tiene todavía
$$
Y\ge M(h,b^{[d]})-M(h,b)-t v(r)
$$
por monotonía temporal de las alturas directas. La probabilidad de la excepción, condicional en $b$, es $\le C e^{-ct}$ por el cono de Poisson y la separación de $v'$ respecto de uno. (GiroN) da por tanto un costo en media $\le C(t+d)e^{-ct}$ sin pagar el rango del anillo. Concluimos
$$
\mathbb E Y^+\le \mathbb E Y^-\le C t^{1/p}.
$$

En $\{K_z\ge e^{\epsilon z}\}$ elegimos antes de ver los relojes al menos $K_z/(2d+1)$ de esos sitios con rectángulos disjuntos en residuos, eliminando tras cada elección a lo sumo $2d+1$ sitios. Los ensayos (EnsayoN) son independientes condicionalmente en $b$. Al menos uno tiene éxito con probabilidad condicional mayor que $1/2$ para $z$ grande, pues $e^{\epsilon z/2}/(2d+1)\to\infty$. En ese caso $Y>2z$. Se obtiene $z\mathbb P_b(K_z\ge e^{\epsilon z})\le C t^{1/p}$, lo que prueba (CasiN).

El teorema se aplica condicionalmente si $h$ es aleatorio e independiente de $b$, y la versión con la cota cuadrática ya es incondicional respecto de la presión. Controla la probabilidad de un número grande de competidores. No se puede pasar sin otra estimación a su esperanza, ni a una ley sesgada por la magnitud de un contacto, ni a una cota para dos sitios especificados a distancia macroscópica.

## 12. Oscilación respecto del desplazamiento relativo

En la misma situación que en §11 con $h$ determinista arbitrario y $b$ ordinario en equilibrio de período común $N$, escribimos $M_d=M(h,b^{[d]})$. Bajo (CU) y la estimación de presión a potencia $2\le p\le3$ en un entorno del compacto en cuestión, para todo entero $D\ge1$ vale
$$
\boxed{\displaystyle
\mathbb E_b\max_{|d|\le D}|M_d-M_0|
\le C\min(D,N)^{2/(p+1)}.}
\tag{OscGiro}
$$
Para $p=2$ basta (CU) por la cota cuadrática. El extremo $p=3$ sólo se incluye como implicación condicional. Se admite $h$ aleatorio independiente de $b$, incluso después de condicionar en $h$. Los dos signos de la oscilación necesitan comparaciones en sentidos distintos. La parte negativa no se deduce de la parte positiva por una unión en $d$.

Es suficiente considerar $D\le N$ por periodicidad. Ponemos $\xi=(p+1)/(2p)$, $R_t=t^\xi$, $B_t=t^{1/p}$ y, para $K_1$ grande fijo mayor que el $K$ de (Ban) en el compacto ampliado,
$$
t=(D/K_1)^{1/\xi},\qquad n=\lfloor t v'(r)\rfloor.
$$
Para $D$ acotado usamos (GiroN). En lo sucesivo $D$ es suficientemente grande. Para $|q-tv'(r)|\le C_0 R_t$ con $C_0$ constante, se admite (Ban) en $r$ a costo $C_{C_0} B_t$ y con momentos de cualquier orden fijo. En efecto elegimos $s$ con $v'(s)=q/t$, que satisface $|s-r|\le C C_0 R_t/t$, aplicamos (Ban) en $s$ y al volver a $r$ perdemos a lo sumo $Ct|s-r|^2\le C_{C_0} B_t$. Los momentos se verifican como en §7, usando a cada nivel la norma de orden doble y la probabilidad del fallo anterior. El piso del ancho de período requerido continúa siendo $K R_t$, pues se centra cada banda en la recta que corresponde a su propio desplazamiento.

### 12.1. Parte positiva

Antes de ver los relojes futuros del perfil directo elegimos $d,i$ que realizan $\max_{|d|\le D} M_d=h_i+b_{i-d}+rd$. Un puente de la fila $i$ hasta $i+n-d$ da, fuera de un evento $\mathcal B$ de probabilidad condicional $\le C_A t^{-A}$ para todo $A$,
$$
M(h(t),b^{[n]})\ge \max_{|d|\le D}M_d+t v(r)-E,
\qquad \mathbb E E\le C B_t.
$$
En efecto el valor dual en la nueva posición es $b_{i-d}+rn$, y el desplazamiento $n-d$ difiere del característico en a lo sumo $(K_1+1)R_t$. En el fallo usamos $M(h(t),b^{[n]})\ge M_n$. El costo después de integrar es a lo sumo
$$
C_A t^{-A}\big[t v(r)+\mathbb E|M_n-M_0|
+\sum_{|d|\le D}\mathbb E|M_d-M_0|\big]
\le C_A t^{-A}(t+D^2)
$$
por (GiroN). Elegimos $A$ grande. Entonces (DespN) y $v_N\le v$ dan $\mathbb E\max_{|d|\le D}(M_d-M_0)\le C B_t$.

### 12.2. Puentes simultáneos para la parte negativa

La evolución de $b$ en una marca de $j$ reemplaza $b_j$ por $1+b_j$ y $b_{j-1}$ por $\max(b_{j-1},1+b_j)$, conservando las demás coordenadas. Un camino desde el sitio $i$ puede llegar al sitio $i-q$ con el premio máximo del problema directo desde $i-q$ hasta $i$ leído en la losa temporal invertida. En efecto cada marca de la dinámica directa tiene como conexiones entrantes hacia $j$ las de $j$ y $j-1$ con premio uno, y en los demás sitios la identidad. Transponer estas conexiones y leer el orden de las marcas al revés da exactamente la actualización indicada. Se utiliza el levantamiento, con todas las traslaciones por $N$ de las marcas. Por tanto valen (Ban) y su extensión de comienzo de §12 también para estos puentes, con el desplazamiento medido hacia la izquierda.

Desde un sitio fijo $i$, para **todos** los enteros $q=n+d$, $|d|\le D$, construimos en la misma losa dual caminos desde $i$ hasta $i-q$ de premios al menos
$$
t v(r)-r q-E_*,\qquad \mathbb E E_*\le C B_t,
\tag{SimN}
$$
fuera de un evento de probabilidad $\le C_A t^{-A}$ para todo $A$. La afirmación es uniforme dado el estado inicial y cualquier elección de $i$ que sólo dependa de él.

Para verlo sea $u_j=t2^{-j}$ y sea $J$ el mayor entero con $u_J\ge t^{1/(2p)}$. A tiempo $t-u_j$ usamos $2^j$ nodos con desplazamientos a izquierda obtenidos redondeando
$$
v'(r)(t-u_j)+c_{j,a},\qquad 1\le a\le 2^j ,
$$
donde $c_{j,a}$ es el centro del $a$-ésimo intervalo de la partición de $[-D,D]$ en $2^j$ partes iguales. Se parte del desplazamiento cero. Del nivel $j-1$ al $j$ se conectan cada padre y sus dos hijos. Cada tramo tiene duración $u_j$ y su desplazamiento difiere del característico en a lo sumo
$$
D 2^{-j}+2\le (K_1+2)R_{u_j}.
$$
Así se aplica (Ban) con el ajuste de pendiente ya explicado. Las probabilidades excepcionales tienen suma $\le C_A t^{-A}$, pues hay $O(t)$ aristas y $u_J\ge t^{1/(2p)}$. Para cualquier $q_0>p$, el máximo de los costos no negativos del nivel $j$ tiene primera media a lo sumo $C_{q_0}2^{j/q_0}u_j^{1/p}$ por la cota de norma $q_0$ de cada arista. La suma sobre $j$ vale a lo sumo $C B_t$.

En la losa final de duración $u_J$, a cada desplazamiento $n+d$ se le asigna el último nodo cuyo intervalo contiene $d$, eligiendo uno en caso de empate. El desplazamiento restante difiere de $v'(r)u_J$ en a lo sumo $D2^{-J}+2\le K_1R_{u_J}+2=o(u_J)$. Por la separación respecto de cero y uno hay acceso por la cadena que avanza en cada ocasión salvo error exponencial en $u_J$ para cada $d$. La unión sobre $2D+1$ opciones es admisible. En esos últimos tramos basta el premio no negativo y pagar $C u_J\le C B_t$ de costo. Al concatenar para cada extremo se suman en ese camino los centrados con desplazamiento exacto, y las desviaciones se dominan simultáneamente por la suma de máximos de nivel y el costo final. Esto prueba (SimN). No se ha supuesto independencia espacial de los puentes.

### 12.3. Parte negativa

Mantenemos ahora $h$ fijo y evolucionamos $b$ con la dinámica reflejada. Antes de ver las marcas elegimos $i$ con $M_0=h_i+b_i$. Por (SimN),
$$
\min_{|d|\le D} M(h,b(t)^{[n+d]})
\ge M_0+t v(r)-E_*
$$
fuera de la excepción. En ella usamos el no decrecimiento temporal de $b$ en cada sitio y (GiroN). Tras tomar esperanza basta el error
$$
C_A t^{-A}\left[t v(r)+\sum_{|d|\le D}\mathbb E|M_{n+d}-M_0|\right]
\le C'_A t^{-A}\big[t+(1+D)(t+D)\big].
$$
La esperanza del mínimo de la izquierda es precisamente
$$
t v_N(r)+\mathbb E\min_{|d|\le D} M_d.
$$
En efecto se resta $b_0(t)$ para aplicar estacionariedad de los gradientes y se traslada el perfil dual en $n$ unidades, con corrección lineal de media cero. El crecimiento medio de $b_0$ es el de $a_0$ por estacionariedad de la diferencia. Así $\mathbb E(M_0-\min_{|d|\le D}M_d)\le C B_t$, y junto con §12.1 se obtiene (OscGiro).

## 13. Testigos raros y pendiente alrededor de sitios con contacto

Mantenemos las hipótesis de §12 y ponemos $\nu=(p-1)/(p+1)$. Sea $h$ determinista, $a$ un perfil reflejado de período $N$ y torsión $Nr$ en equilibrio y $b_i=\max(a_i,a_{i+1})$. Para el instante final de una losa de duración $T$ escribimos
$$
M=\max_i(h_i+b_i),\qquad
p_i=[1+\max(h_i,h_{i-1})+b_i-M]^+.
$$
Tomamos la ley ordinaria de los relojes reflejados y del perfil inicial, con independencia entre los dos. Para todo $c_0,C_0>0$, si $E_i$ es un evento de los relojes de la losa con $\mathbb P(E_i)\le C_0e^{-c_0T}$ para cada $i$, se tiene
$$
\boxed{\displaystyle
\mathbb P\{\exists i:\ p_i>0,\ E_i\}\le C T^{-\nu}.}
\tag{RelojContacto}
$$
Se permiten relojes auxiliares independientes del estado inicial, y no se requiere independencia de los $E_i$ entre sí. Además, dado $\epsilon>0$,
$$
\boxed{\displaystyle
\mathbb P\left\{\exists i:\ p_i>0,\max_{|d|\le D}|a_{i+d}-a_i-rd|>\epsilon D\right\}
\le C_\epsilon D^{-\nu}\qquad(D\ge1).}
\tag{PendContacto}
$$
Las constantes son uniformes en $N$ y en $h$ y locales en $r$. Si $h$ se elige aleatoriamente, independiente de la línea reflejada, se condiciona en su valor. Esto incluye la repetición de una altura de período $N/2$ cuando $N$ es par. Ambas afirmaciones son para la **existencia** de un sitio con las propiedades indicadas, sin ponderar por el número de sitios ni por la magnitud del contacto.

### 13.1. Reducción del número de sitios que hay que inspeccionar

Denotamos por $a^0,b^0$ el estado al comienzo de la losa y $M_d^0=M(h,(b^0)^{[d]})$. Para un entero $s\ge T$ ponemos
$$
g^{(s)}_j=\max_{0\le u\le s+2} h_{j-u},\qquad
L_s=\max_j(g^{(s)}_j+b_j^0).
$$
La altura $g^{(s)}$ tiene la misma torsión que $h$. Por (OscGiro),
$$
0\le L_s-M_0^0
=\max_{0\le u\le s+2}(M_{-u}^0+ru)-M_0^0
\le C_1 s
$$
salvo un evento de probabilidad $\le C s^{-\nu}$, tomando $C_1$ grande según el compacto. Por (CasiN), para cada $\lambda>0$ fijo, el conjunto
$$
\mathcal I_s=\{j\bmod N:\ g^{(s)}_j+b_j^0\ge L_s-(C_1+3)s\}
$$
tiene a lo sumo $e^{\lambda s}$ elementos salvo error $C_\lambda s^{1/p-1}\le C_\lambda s^{-\nu}$. Ambos controles se refieren al perfil de entrada, antes de ensayar los relojes de la losa.

Si $p_i>0$, tomamos $l\in\{i-1,i\}$ con $h_l=\max(h_i,h_{i-1})$, $e\in\{0,1\}$ con $a_{i+e}=b_i$ y un camino de la dinámica reflejada hacia $i+e$ desde un sitio $j=i+e+q$ a tiempo inicial. Se toma un camino que realice $a_{i+e}$ y se denota por $k$ su cantidad de marcas. Se cumple $0\le q\le k$. Si $k\le s$, entonces
$$
g^{(s)}_j+b_j^0\ge h_l+a_j^0>M-1-k\ge M_0^0-1-s.
$$
Aquí $M\ge M_0^0$ porque las alturas reflejadas no decrecen. Fuera de las excepciones anteriores $j\in\mathcal I_s$, y los sitios $i$ posibles son a lo sumo $(s+2)e^{\lambda s}$, determinados por la entrada.

Elegimos $s_0=\lceil C_2 T\rceil$ con $C_2$ grande y $s_m=2^m s_0$. Para $m\ge1$ la probabilidad en un sitio fijo de que exista un camino hacia $i$ o $i+1$ con más de $s_m/2$ marcas es $\le C e^{-c_2s_m}$, por [A] (Cam). La misma prueba vale en el anillo levantado, pues para cada palabra de decisiones la exploración hacia atrás usa la propiedad fuerte de Markov en la superposición de los relojes, aunque se vuelva al mismo residuo. Para el rango $s_m/2< k\le s_m$ se aplica la unión sólo a los $(s_m+2)e^{\lambda s_m}$ sitios posibles del párrafo anterior. Se elige $\lambda$ menor que $c_2/2$ y que $c_0/(4C_2)$, y se suman las excepciones iniciales y las de relojes. Queda un costo $C T^{-\nu}$ para excluir los $k>s_0$. Para $k\le s_0$ se hace la misma unión con $E_i$ y $s=s_0$. Así se prueba (RelojContacto).

### 13.2. El desplazamiento en la losa final

Para $c=v'(r)$ y cada $\delta>0$ fijo suficientemente pequeño, si $N\ge 20T$ entonces salvo probabilidad $C_\delta T^{-\nu}$ todos los caminos elegidos en §13.1 tienen $|q-cT|\le\delta T$. Demostramos esta afirmación para $T$ grande.

En primer lugar, dado $\alpha>0$ fijo,
$$
M\ge M_0^0+T v(r)-\alpha T
\tag{CreceContacto}
$$
salvo probabilidad $C_\alpha T^{-\nu}$. Para verlo se parte de un ganador de $M_0^0$ y se usa un puente dual de desplazamiento $n=\lfloor cT\rfloor$ como en §12.2, para llegar a la posición trasladada en $-n$. Se obtiene $M(h,b^{[n]})\ge M_0^0+T v(r)-\alpha T/2$ salvo error $C_\alpha T^{1/p-1}$ por (Ban) y Markov. Para comparar el máximo trasladado con $M$ se usa (OscGiro) en la ley ordinaria final de $b$.

Se excluyen asimismo, con costo $C_\alpha T^{-\nu}$, los casos en que
$$
\max_{|u|\le s_0+2}|M_u^0-M_0^0|>\alpha T,
$$
con $s_0$ de §13.1, y los $k>s_0$. Para $j=i+e+q$, $l\in\{i-1,i\}$, $u=j-l$, se tiene
$$
h_l+a_j^0\le M_{-u}^0+ru\le M_0^0+\alpha T+r q+2|r|.
$$
Por contacto y (CreceContacto) resulta $k+r q\ge T v(r)-2\alpha T-1-2|r|$.

Finalmente, en cada sitio fijo, salvo error exponencial en $T$, todo camino hacia $i$ o $i+1$ tiene a lo sumo $3T$ avances y
$$
k+(r\pm w)q\le T v(r\pm w)+\alpha T
$$
para $w>0$ fijo pequeño. El cono de Poisson y [C] (Gauss) en la recta reflejada dan esta cota porque las filas requeridas son distintas módulo $N$. Se excluyen ambos fallos en los sitios activos mediante (RelojContacto). Comparando con el minorante para $k+rq$ se obtiene
$$
|q/T-c|\le C w+(3\alpha+(1+2|r|)/T)/w .
$$
Se elige primero $w$ y después $\alpha$ pequeños según $\delta$. Esto demuestra la afirmación.

### 13.3. Comparación con los sitios vecinos

Tomamos $D$ grande, $T=L D$ con $L$ fijo grande, y comenzamos por $N\ge20T$. Usaremos que, para cada $\alpha>0$, existe $\delta>0$ fijo suficientemente pequeño tal que en un sitio $i$ fijo, salvo error $C e^{-c' T}$, se cumplen simultáneamente las dos estimaciones siguientes.

* Todo camino hacia $i$ o $i+1$ con $q$ avances y $k$ marcas cumple $k+rq\le T v(r)+\alpha T$.
* Desde cada $j=i+e+q$, $e=0,1$, $|q-cT|\le\delta T$, hacia cada $i+d$, $|d|\le D$, existe un camino reflejado con premio al menos
$$
T v(r)-r(j-i-d)-\alpha T .
$$

Para la primera se usa (Gauss) como en §13.2. Para la segunda no basta (Ban) con error polinómico. Usamos la estimación exponencial de [A] (Inf), con uniformidad local en la velocidad. Se puede comprobar directamente por la construcción de losas fijas de §10.1, tomando como desplazamiento total $m=j-i-d$ en vez de redondear una clase. Para evitar una condición circular entre $L$, $\alpha$ y $\delta$ damos el detalle de la pérdida. Para cualquier $m/T$ en una ampliación fija del compacto de velocidades, se elige $s$ con $v'(s)=m/T$ y se ejecutan las losas de longitud fija de §10.1 con esa pendiente, desplazamiento elegido dentro de $\epsilon_0/20$ de $v'(s)$ en unidades de velocidad y fracción temporal libre $\epsilon_0$. Con $\epsilon_0$ pequeño y el tamaño de losa grande, se llega a un desplazamiento faltante dentro de $\epsilon_0 T/8$ de $v'(s)\epsilon_0 T$, reduciendo las tolerancias por una constante fija según la distancia de las velocidades a cero y uno. La cadena de Poisson permite completar ese desplazamiento salvo error exponencial. Se obtiene por tanto un premio al menos $T v(s)-sm-C\epsilon_0 T$ salvo error exponencial uniforme. Pasando a $r$, la pérdida total dividida por $T$ está acotada por
$$
C\epsilon_0+C|m/T-c|^2
\le C\epsilon_0+C(\delta+2/L)^2
$$
por (CU). Se elige $L$ grande según $\epsilon$, luego $\alpha=\epsilon/(10L)$, $\delta\le1/L$ y $\epsilon_0$ suficientemente pequeño, de modo que esa pérdida quede bajo $\alpha$. Los $O(T^2)$ pares de extremos se absorben en el error exponencial. Todas las filas necesarias caben en el anillo sin repetición. En la primera estimación el cono superior a $3T$ se incluye en la excepción.

Por (RelojContacto) ambas estimaciones valen en todo sitio con $p_i>0$ salvo un error $C_\epsilon T^{-\nu}$. Por §13.2 se puede usar el segundo puente desde el origen $j$ del ganador de $b_i$. Restando el premio del ganador resulta, simultáneamente para $|d|\le D$,
$$
a_{i+d}\ge b_i+r(d-e)-2\alpha T .
$$
En sentido inverso, si $h_l$ es el elegido por el contacto,
$$
a_{i+d}\le M_{l-i-d}+r(i+d-l)-h_l
\le b_i+r d+|r|+1+\max_{|u|\le D+1}|M_u-M_0|,
$$
aquí con los máximos de la línea final. El último máximo es a lo sumo $\alpha T$ fuera de probabilidad $C_\epsilon T^{-\nu}$ por (OscGiro). Aplicando las dos desigualdades también en $d=0$ y usando $T=L D$ se obtiene (PendContacto).

Para $N<20 L D$ basta una cota global. El error del perfil $a$ respecto de su recta, anclado en cualquier sitio, está dominado por su oscilación corregida sobre un período. Por (LinExp) y estacionariedad esa oscilación supera $\epsilon D$ con probabilidad exponencialmente pequeña en $D$ porque $\epsilon D\ge \epsilon N/(20L)$. Para los períodos acotados se usa el argumento de §10.2. Esto termina la demostración.

## 14. Paso a la ley sesgada por la magnitud del contacto

Con las mismas hipótesis y notación de §13, definimos la ley de una marca por
$$
\mathbb E_{\rm salto} Z=\frac1{v_N(r)}
\mathbb E\sum_{i=1}^N p_i Z(i,a,b),
$$
para funcionales no negativos. Se trata de Palm por unidad de aumento del máximo al evolucionar la línea reflejada, evaluando el perfil justo antes de la marca. Sigue siendo válida para cada $h$ determinista arbitrario. Para $\nu=(p-1)/(p+1)$ se cumple
$$
\boxed{\begin{aligned}
\mathbb E\sum_i p_i\mathbf1_{\{p_i>z\}}&\le C z^{-\nu}
&& (z\ge1),\\
\mathbb E\sum_i p_i^q&\le C_q
&& (1\le q<1+\nu),\\
\mathbb P_{\rm salto}\left\{\max_{|d|\le D}|a_{i+d}-a_i-rd|>\epsilon D\right\}
&\le C_\epsilon D^{-\nu}
&& (\epsilon>0,\ D\ge1).
\end{aligned}}
\tag{PalmContacto}
$$
El perfil reflejado está en equilibrio antes de la ponderación. No se afirma una ley ordinaria del entorno después de trasladar el origen al sitio seleccionado. Las pruebas usan que el máximo es creciente en el tiempo y que se puede estimar el costo de todos sus saltos en un intervalo simultáneamente.

### 14.1. Incremento del máximo a tiempo finito

Dejemos $h$ fijo y pongamos $M(t)=M(h,b(t))$, $W_T=M(T)-M(0)$, $\alpha_0=2/(p+1)=1-\nu$. Para $1\le T\le N/10$ afirmamos
$$
\boxed{\mathbb E|W_T-Tv_N(r)|\le C T^{\alpha_0}.}
\tag{TiempoContacto}
$$
En efecto $W_T\ge0$ y $\mathbb E W_T=Tv_N$ por estacionariedad tras restar el anclaje de la línea reflejada. Basta acotar la parte negativa del incremento centrado, pues ambos signos tienen igual media. En la demostración de (CreceContacto) se obtiene en primera media, para $n=\lfloor v'(r)T\rfloor$,
$$
\mathbb E\big[M(0)+T v_N(r)-M(T)\big]^+
\le C T^{1/p}+\mathbb E|M(h,b(T)^{[n]})-M(T)|
+C_A T^{1-A}.
$$
Para justificarlo se usa el puente (Ban) desde el ganador inicial hacia el sitio desplazado en $-n$, $v_N\le v$ y el costo $Tv_N$ en la excepción por monotonía temporal. El requisito $N\ge K R_T$ se cumple para $T$ grande y $N\ge10T$. Para tiempos acotados basta la media de $W_T$. Por (OscGiro) en la línea final se obtiene (TiempoContacto).

En cada marca de $i$ la magnitud del salto de $W$ es exactamente el $p_i$ previo. En efecto la nueva contribución dual es $1+b_i+\max(h_i,h_{i-1})$ y se conserva el máximo con el valor anterior. Fijemos $V$ cota uniforme de $v(r)$ en el compacto y tomemos $T=z/(2V)$. Si $1\le T\le N/10$, por compensación y no negatividad de los saltos,
$$
T\,\mathbb E\sum_i p_i\mathbf1_{\{p_i>z\}}
\le \mathbb E[W_T\mathbf1_{\{W_T>z\}}]
\le 2\mathbb E|W_T-Tv_N|
\le C T^{\alpha_0}.
$$
Si $T>N/10$ usamos $p_i\le 1+(b_i-b_{i-1})^+$ por la propia definición del máximo, y (ExpN) en los gradientes reflejados. En efecto $b_i-b_{i-1}\le(a_{i+1}-a_i)^+$. La unión con costo $N e^{-c z}$ es admisible en este rango. Para $T<1$ basta la normalización. Se obtiene la primera cota de (PalmContacto). La segunda se deduce integrando la cola bajo el peso $p_i$.

### 14.2. Un intervalo continuo de observaciones

Probamos la tercera cota de (PalmContacto) simultáneamente en un intervalo de tiempos, para evitar perder el factor del número de marcas. Dado $\epsilon>0$ elegimos $L$ grande fijo, $T=L D$, $\alpha=\epsilon/(40L)$ y $T'=(1+\zeta)T$ con $0<\zeta<1/2$ tan pequeño que $V\zeta\le\alpha/4$. Suponemos primero $N\ge 30T$. Sea $\mathcal A$ el suceso de que exista un instante de $[T,T']$ y un sitio $i$ con $p_i>0$ en ese instante y
$$
\max_{|d|\le D}|a_{i+d}-a_i-r d|>\epsilon D.
$$
Se incluyen valores izquierdos y derechos de las alturas en las épocas de marca. Mostramos
$$
\mathbb P(\mathcal A)\le C_\epsilon T^{-\nu}.
\tag{IntervaloContacto}
$$

La reducción de §13.1 se puede usar para **todos** esos instantes a la vez. En efecto si $t\in[T,T']$, se tiene siempre $M(t)\ge M(0)$. Así el número de sitios candidatos para un camino de $k\le s$ marcas se acota exactamente como en §13.1 en términos de la entrada a tiempo cero. Si existe un camino con más de $s/2$ marcas hasta un instante $t\le T'$, prolongarlo verticalmente da uno con al menos tantas marcas hacia el mismo destino en $T'$. Se aplican entonces los mismos argumentos con $s_0=\lceil C_2 T'\rceil$ y $s_m=2^m s_0$. Fuera de probabilidad $C T^{-\nu}$ se excluyen todos los $k>s_0$. Cualquier familia de excepciones de los relojes del intervalo $[0,T']$ de probabilidad exponencialmente pequeña en $T$ para cada sitio fijo se excluye en **todos** los sitios que tengan contacto positivo en algún instante del intervalo de observación, con error $C T^{-\nu}$. Se usa sólo una unión en los sitios de la lista de entrada y en los niveles $m$. No se hace una unión en tiempos.

Precisamos las comparaciones de premios con dos horizontes, pues el ganador de un tiempo intermedio no tiene por qué seguir ganando al final. Por (CreceContacto) para la primera desigualdad y (TiempoContacto) para la segunda, se tiene
$$
M(T)\ge M(0)+T v(r)-\alpha T,\qquad
M(T')-M(T)\le\alpha T
$$
fuera de probabilidad $C_\epsilon T^{-\nu}$. En la segunda usamos estacionariedad de los gradientes, (TiempoContacto) para duración $\zeta T$ y $\zeta V\le\alpha/4$.

Para aplicar el control de desplazamiento con una tolerancia $\delta\le 1/L$ es necesario reducir algunos errores más que $\alpha$. Fijado $\delta$ suficientemente pequeño para los puentes de §13.3, elegimos $w>0$ y después $\alpha_1\le\alpha$ tan pequeños que $Cw+6\alpha_1/w<\delta$ en la comparación de pendientes. Reducimos $\zeta$ aún más para que $\zeta \sup_{s=r,r\pm w}v(s)\le\alpha_1$. Pedimos la primera desigualdad del párrafo anterior con $\alpha_1$ y la oscilación de $M^0_u$ en $|u|\le s_0+2$ menor que $\alpha_1 T$, con el mismo orden de error por (OscGiro). Para un contacto a tiempo $t\in[T,T']$, esta vez $k+r q\ge Tv(r)-2\alpha_1 T-O(1)$. En el otro sentido, prolongando el camino verticalmente hasta $T'$ y usando (Gauss) allí, en los sitios activos y con el costo ya justificado se tiene simultáneamente
$$
k+s q\le T'v(s)+\alpha_1 T\le Tv(s)+2\alpha_1 T
\qquad(s=r,r\pm w).
$$
Así se obtiene $|q-cT|\le\delta T$ para todos los ganadores en el intervalo, si $T$ es grande.

Los puentes inferiores a los vecinos se exigen únicamente en el horizonte $T$, como en §13.3 con pérdida a lo sumo $\alpha T$. Existen para todos los pares de extremos allí especificados y todos los sitios activos por el control simultáneo ya demostrado. Al pasar de $T$ a $t$ las alturas sólo aumentan. Por ello, usando los mismos $l,e,j$ que en §13.1,
$$
a_{i+d}(t)\ge b_i(t)+r(d-e)-3\alpha T.
$$
En sentido inverso comparamos con el máximo desplazado a tiempo $T'$, cuya oscilación en $|u|\le D+1$ respecto de $M(T')$ es menor que $\alpha T$ salvo error $C_\epsilon T^{-\nu}$ por (OscGiro). Como $M(T')-M(t)\le\alpha T$, se obtiene
$$
a_{i+d}(t)\le b_i(t)+rd+1+|r|+2\alpha T .
$$
Estas dos estimaciones se cumplen también con los valores izquierdos. Aplicándolas en $d$ y en cero, la elección de $\alpha$ deja el error total bajo $\epsilon D$ para $D$ grande. Esto prueba (IntervaloContacto).

Finalmente, sea $B_i$ el indicador de la mala desviación en la tercera línea de (PalmContacto), con los valores previos al evaluar una marca. Compensando únicamente en $(T,T']$ se tiene
$$
\begin{aligned}
(T'-T)\mathbb E\sum_i p_i B_i
&\le \mathbb E[(M(T')-M(T))\mathbf1_{\mathcal A}]\\
&\le (T'-T)v_N\mathbb P(\mathcal A)+C(T'-T)^{\alpha_0},
\end{aligned}
$$
por (TiempoContacto). Dividimos por $(T'-T)v_N$, con $T'-T=\zeta L D$ y $v_N\ge1$. En el caso restante $N<30 L D$ el evento malo exige oscilación global mayor que $\epsilon D$, de probabilidad $C e^{-cD}$ como al final de §13.3. La cota $p_i\le1+(a_{i+1}-a_i)^+$, Cauchy–Schwarz y (ExpN) permiten pagar el factor $N$ antes de normalizar. Esto completa (PalmContacto).

La estimación de Palm no da directamente (DosSitios). Aun con gradientes locales de tamaño controlado, el segundo sitio opuesto puede competir a distancia macroscópica por el mismo máximo. La pregunta restante es por la probabilidad o el tamaño de esa coincidencia, que no exige una desviación de pendiente de orden fijo.

## 15. Mejora de momentos de contacto por observación en la característica

**Resultado bajo (CU) y presión a potencia $p$.** Con la notación y uniformidad de §14 se tiene para cada $\delta>0$
$$
\boxed{\begin{aligned}
\mathbb E\sum_i p_i\mathbf1_{\{p_i>z\}}&\le C_\delta z^{1-p+\delta}
&& (z\ge1),\\
\mathbb E\sum_i p_i^q&\le C_q
&& (1\le q<p).
\end{aligned}}
\tag{SaltoN}
$$
En particular, por [G] (Pol), bajo (CU) se obtiene un momento **estrictamente mayor que dos** para la suma de potencias de los contactos. El orden se elige localmente en cada compacto ampliado y la cota es uniforme en la altura determinista $h$ de torsión opuesta a la de $b$. Las dos primeras cotas de (PalmContacto) quedan así reforzadas.

La estimación se refiere a la suma de los momentos individuales. No acota por sí misma el momento de la suma ni la probabilidad de dos contactos simultáneos en sitios opuestos.

### 15.1. Caídas entre dos tiempos alineados

Sea $c=v'(r)$, sea $m_j=\lfloor cj\rfloor$ para $j$ entero no negativo y pongamos
$$
X_j=M(h,b(j)^{[m_j]})-j v_N(r),\qquad
Y_j=M(h,b(j+1)^{[m_j]})-(j+1)v_N(r).
$$
Todas estas variables tienen la misma esperanza por la estacionariedad de los gradientes, la traslación cíclica y la corrección de la pendiente. En cada celda $[j,j+1]$, con desplazamiento congelado en $m_j$, sea
$$
A_j=Y_j-X_j+v_N(r)\ge0.
$$
Es el aumento total del máximo en esa celda, sin modificar el desplazamiento al final. Cada salto es el contacto de la marca con el perfil dual desplazado, con una rotación de los nombres de las marcas. En particular para cada $z>0$,
$$
\mathbb E\sum_i p_i\mathbf1_{\{p_i>z\}}
\le \mathbb E[A_j\mathbf1_{\{A_j>z\}}].
\tag{CeldaN}
$$
Esto se obtiene por compensación durante la celda y la desigualdad camino por camino entre los saltos mayores que $z$ y el aumento total si éste supera $z$. La rotación con corrección no cambia la ley de los contactos, que es invariante por adición de constantes al perfil dual.

Consideremos dos tiempos enteros $s<t$ y dos desplazamientos deterministas $m,l$ con $|l-m-c(t-s)|\le 3$. Para $w=t-s$ grande y $N\ge K R_w$, el defecto
$$
E_{s,t}^{m,l}
=\big[M(h,b(s)^{[m]})+w v_N(r)-M(h,b(t)^{[l]})\big]^+
$$
satisface para cada $q_0>1$, $B>0$ y $z\ge1$
$$
\mathbb E(E_{s,t}^{m,l}-z/4)^+
\le C_{q_0} w^{q_0/p} z^{1-q_0}+C_B w^{-B}.
\tag{BajaN}
$$
En efecto se elige el ganador del primer máximo antes de ver los relojes posteriores a $s$. Si gana el índice $i$ se dirige el puente dual desde $i-m$ hasta $i-l$. Con (Ban) y su extensión de §12, fuera de un fallo de probabilidad condicional $\le C_{B'}w^{-B'}$ para todo $B'$, el defecto está acotado por un error con momento de orden $q_0$ a lo sumo $C_{q_0} w^{q_0/p}$. Se usó $v_N\le v$ y la corrección exacta $r(l-m)$. Sobre el fallo usamos $b(t)\ge b(s)$ coordenada a coordenada, de manera que el defecto se acota por la cantidad medible a tiempo $s$
$$
w v_N+|M(h,b(s)^{[m]})-M(h,b(s)^{[l]})|.
$$
Su media es $O(w)$ por (GiroN). Se elige $B'$ suficientemente grande e integramos la cola sobre $z/4$ en el éxito mediante el momento $q_0$. Esto prueba (BajaN).

### 15.2. Celdas grandes separadas y telescopado

Tomamos $0<\lambda<1/4$ tan pequeño que $2\lambda\le\delta$. Para $z$ grande ponemos
$$
T=\lfloor z^{p-\lambda}\rfloor,\qquad L=\lceil z^\lambda\rceil.
$$
Primero suponemos $N\ge K R_T$. Los índices interiores son $L\le j\le T-L-1$. Se dividen en clases módulo $L$. Dentro de una clase retenemos todos los índices para los que $A_j>z$. La elección puede depender de todas las marcas del intervalo, pues ahora exigiremos una desigualdad camino por camino con un error común a **todas** las elecciones.

Las caídas que aparecen al pasar de $X_0$ al primer $X_j$, de $Y_i$ a un posterior $X_j$ de la misma clase y del último $Y_i$ a $X_T$ tienen la forma de (BajaN). Las duraciones están entre $L-1$ y $T$. En el segundo caso, por ejemplo, $s=i+1$, $t=j$, $m=m_i$, $l=m_j$, con $|m_j-m_i-c(j-i-1)|\le2$. Se incluye también la caída posible de $X_0$ a $X_T$ si no se retiene ninguna celda. Sea $R$ la suma de $(E_{s,t}^{m,l}-z/4)^+$ sobre todas las conexiones posibles, antes de seleccionar las celdas. Hay $O(T^2)$ conexiones y
$$
\mathbb E R
\le C_{q_0} T^2 z^{1-\lambda q_0/p}
+C_B T^2 (L-1)^{-B}\le C,
$$
eligiendo $q_0$ y luego $B$ grandes según $p,\lambda$. No se condiciona el puente en que una celda futura sea retenida.

Para una clase con $k$ celdas retenidas y $S$ suma de los $A_j$ en ellas, telescopar los incrementos da
$$
X_T-X_0\ge S-k v_N-(k+1)z/4-R .
$$
En efecto cada celda aporta $Y_j-X_j=A_j-v_N$ y cada una de las $k+1$ conexiones puede perder $z/4$ más su exceso individual. Como $k z\le S$ y $v_N\le z/4$ para $z$ grande, obtenemos
$$
\tfrac12 S\le X_T-X_0+z/4+R.
$$
También vale si $k=0$ por la conexión directa incluida en $R$. Tomando esperanza resulta $\mathbb E S\le C z$. Sumando en las $L$ clases y usando (CeldaN) en cada índice interior,
$$
(T-2L)\mathbb E\sum_i p_i\mathbf1_{\{p_i>z\}}
\le C L z .
$$
Esto da la primera afirmación de (SaltoN). Para $N<K R_T$ basta $p_i\le1+(a_{i+1}-a_i)^+$, (ExpN) y $N\le C z^{(p+1)/2}$, pues se puede pagar ese factor en una cola exponencial. Para $z$ acotado se usa $\mathbb E\sum_i p_i=v_N$. La segunda afirmación resulta por integración de la primera con $0<\delta<p-q$.

### 15.3. Un incremento elegido por el máximo

Para cualquier $1\le q<p$, $\mathbb E(\max_i p_i)^q\le C_q$. Por ejemplo, si $i$ maximiza $h_i+b_i$, entonces $(b_{i+1}-b_i)^+\le p_{i+1}$, de modo que el momento de orden $q$ de este incremento positivo en el sitio seleccionado queda también acotado uniformemente. No se infiere la cota para su parte negativa por una simetría de dirección.

## 16. Momentos de la oscilación respecto del desplazamiento

Supongamos las mismas hipótesis de §12, en particular (CU) y $\Delta_a=O(a^p)$, $2\le p\le3$. Escribimos $\alpha_0=2/(p+1)$, $\xi=(p+1)/(2p)$. Entonces para cada $1\le q<p$ se cumple la mejora
$$
\boxed{\displaystyle
\left\|\max_{|d|\le D}|M_d-M_0|\right\|_q
\le C_q\min(D,N)^{\alpha_0}.}
\tag{GiroQ}
$$
La elección de $h$ es arbitraria y la media sólo usa la ley de $b$. La prueba por saltos instantáneos trata los dos signos sin suponer invariancia de la ley por reflexión.

### 16.1. Rango global a todos los órdenes

Para todo $q_0\ge1$,
$$
\left\|\operatorname{osc}_i(b_i-ri)\right\|_{q_0}
\le C_{q_0}N^{\alpha_0}.
\tag{GlobalN}
$$
Probaremos la versión para el perfil directo estacionario de período $N$ y $u_i=h_i+ri$, que da la afirmación reflejando el espacio y tomando $b_i=\max(a_i,a_{i+1})$. Para $N$ acotado se usa §1. Elegimos $t=(N/K_1)^{1/\xi}$ con el $K_1$ de §12. Los puentes simultáneos (SimN) desde un sitio $y$ hacia los destinos $y+n+d$, $n=\lfloor t v'(r)\rfloor$, $|d|\le N$, valen para la dinámica directa. Se repite el mismo árbol con desplazamientos a derecha y, en lugar de invertir las conexiones, se usa (Ban) directamente. Además el error común se controla en norma $q_0$ a escala $B_t$, pues se toma en la prueba de (SimN) un orden de momento mayor que $\max(p,q_0)$. Así, eligiendo $y$ con $u_y(0)=\max_i u_i(0)$, salvo excepción de probabilidad condicional $\le C_A t^{-A}$ para todo $A$,
$$
\min_i u_i(t)\ge u_y(0)+t v(r)-E_*,\qquad
\|E_*\|_{q_0}\le C_{q_0} B_t.
$$
Por otro lado,
$$
\max_i u_i(t)\le u_y(0)+\max_{1\le i\le N}W_t^{(N),i}(r).
$$
La parte positiva del último máximo menos $tv(r)$ tiene norma $q_0$ acotada por $C_{q_0} B_t$. En efecto (Clon) vale para la parte positiva a potencia $q_0$ después del máximo en todos los destinos indicados. Se restringe la entrada a una caja que contiene los destinos, se interpola en los relojes y luego se agota. Para una inserción simultánea el nuevo máximo es el máximo de los de las inserciones individuales, propiedad que se conserva bajo la función creciente. En la recta independiente se usa (VenN) en $O(K_1)$ ventanas de longitud $R_t$. Finalmente, en la excepción basta $\operatorname{osc} u(t)\le\operatorname{osc}u(0)+(1+r^+)\mathcal N(0,t]$ como en §7. El costo de $\operatorname{osc}u(0)$ tiene norma a lo sumo $(C_A t^{-A})^{1/q_0}\|\operatorname{osc}u(0)\|_{q_0}$ y se absorbe por estacionariedad. Para el término de Poisson se emplea el momento de orden doble y un $A$ suficientemente grande. Esto prueba (GlobalN) pues $B_t\asymp N^{\alpha_0}$.

### 16.2. Cambio instantáneo de desplazamiento

Fijemos $d$ entero no nulo y $D=|d|\le N$. Para $x$ grande y $0<\lambda<1/4$ fijamos
$$
z=xD^{\alpha_0},\qquad
T=\lfloor z^p x^{-\lambda}\rfloor,\qquad
L=\left\lceil C_1\max\{x^\lambda,D,D^2/z\}\right\rceil
$$
con $C_1$ grande independiente de $x,D$. Se tienen
$$
c_1 x^{p-2\lambda}\le T/L\le C_2 x^{p+1},
$$
pues $\alpha_0 p>1$ y $\alpha_0(p+1)=2$. Si $N<K R_T$, donde $K$ es de (Ban) en el compacto ampliado,
$$
N^{\alpha_0}\le C z x^{-\lambda/p}.
$$
En ese caso $|M_d-M_0|\le\operatorname{osc}_i(b_i-ri)$ y (GlobalN) a orden arbitrariamente alto da $\mathbb P(|M_d-M_0|>z)\le C_B x^{-B}$ para todo $B$.

Supongamos $N\ge K R_T$. Definimos la malla $\mathcal J=\{jL: j\ge1,\ jL\le T-L\}$, de cardinal $m\asymp T/L$. En cada tiempo $s\in\mathcal J$ consideramos dos valores simultáneos
$$
U_s=M(h,b(s)^{[\lfloor cs\rfloor]})-s v_N(r),\qquad
V_s=M(h,b(s)^{[\lfloor cs\rfloor+d]})-s v_N(r).
$$
Ponemos además $U_0,U_T$ por la misma fórmula. Cada $V_s-U_s$ tiene la ley de $M_d-M_0$ y $\mathbb E U_T=\mathbb E U_0$.

Para pasar de $V_s$ al siguiente $U_t$ elegido arbitrariamente más adelante en la malla o al final, el puente disponible tiene duración $w=t-s\ge L$, y desplazamiento $n$ con $|n-cw|\le D+1$. También se admiten conexiones de $U_0$ a cualquier $U_t$. La elección de $C_1$ permite $v'(s')=n/w$ en la ampliación fija del compacto, pues $(D+1)/w\le2/C_1$. El costo determinista al volver de $s'$ a $r$ es
$$
C w|s'-r|^2\le C'(D+1)^2/w\le z/8,
$$
aumentando $C_1$ si hace falta. Aplicamos (Ban) en $s'$ y la comparación de (BajaN) en el fallo, con $|n|\le C w$. La cota de (BajaN) para cada conexión es entonces
$$
\mathbb E(V_s-U_t-z/4)^+
\le C_{q_0}z x^{-\lambda q_0/p}+C_B x^{-\lambda B},
$$
porque $w\le T$ y $w\ge L$. Lo mismo vale con $U_0$ en la primera posición. La suma $R$ de estos excesos sobre todas las conexiones posibles satisface $\mathbb E R\le C z$, eligiendo $q_0,B$ grandes según $\lambda,p$, ya que $m\le C x^{p+1}$.

Retenemos las posiciones de la malla con $V_s-U_s>z$. Si hay $k$ de ellas, telescopando como en §15 obtenemos
$$
U_T-U_0\ge k z-(k+1)z/4-R.
$$
Por tanto $\mathbb E k\le C$ y
$$
\mathbb P(M_d-M_0> xD^{\alpha_0})\le C/m\le C_\lambda x^{-p+2\lambda}.
$$
La cota para $M_0-M_d$ se obtiene usando $-d$ y trasladando el perfil dual. El signo de $d$ fue libre. En particular, eligiendo $2\lambda<p-q$, se obtiene $\|M_d-M_0\|_q\le C_q D^{\alpha_0}$. Para diferencias de dos índices $d_1,d_2$ vale la misma cota en función de $|d_1-d_2|$, por traslación. Si esa distancia excede $N$ basta (GlobalN).

### 16.3. Máximo de las diferencias

Para $D\le N$ y $1\le q<p$ elegimos $q<q'<p$ con $\alpha_0 q'>1$. Se redondea $D$ por exceso a una potencia de dos $D'$ y se usan en $[0,D']$ las mallas de paso $2^{-j}D'$, hasta paso uno. La norma $q'$ del máximo de los módulos de diferencias en pares consecutivos de esa malla es a lo sumo $C_{q'}2^{j/q'}(2^{-j}D')^{\alpha_0}$. La suma en $j$ es $O((D')^{\alpha_0})$ por la elección de $q'$. Escribiendo cada incremento desde cero como suma de a lo sumo uno de esos incrementos por nivel se concluye. Usamos también el intervalo negativo y periodicidad si $D>N$. Esto prueba (GiroQ).

En el extremo condicional $p=3$, el argumento da toda norma $q<3$ a escala $\sqrt D$. Para la potencia previa $p_0>2$ garantiza en particular norma dos a escala $D^{2/(p_0+1)}$ con constantes uniformes en la línea arbitraria.

## 17. Mejora de las desviaciones lineales, también en Palm de contacto

Bajo las mismas hipótesis de §16 y para cada $0<\delta<p-1$ fijo, se puede sustituir el exponente de decaimiento de (CasiN), (RelojContacto), (PendContacto) y la última afirmación de (PalmContacto) por
$$
\boxed{\beta=p-1-\delta.}
\tag{MejoraContacto}
$$
Por [G] (Pol), bajo (CU) se obtiene localmente un $\beta>1$, sin valor numérico fijo a priori. El resultado trata desviaciones de pendiente de **orden fijo** a partir de una marca elegida por su influencia en un máximo. No es una mejor estimación para la primera discrepancia entre pendientes próximas.

### 17.1. Tiempo y desplazamiento de magnitud comparable al exceso

Usamos $M_d(s)=M(h,b(s)^{[d]})$. Para toda constante $C_0$ fija, $z\ge1$, $0\le t\le C_0 z$ y $|d|\le C_0 z$ entero, se cumple
$$
\boxed{\displaystyle
\mathbb E[Z\mathbf1_{\{Z>z\}}]\le C_\delta z^{2-p+\delta},
\quad
Z=M_d(t)-M_0(0)-tv_N(r),
\quad N\ge K(z^{p-\lambda})^\xi,}
\tag{ExcesoN}
$$
con $0<\lambda<\min(\delta,1/4)$ fijo y $\xi=(p+1)/(2p)$. Basta considerar $z$ grande. Se toma $T=z^{p-\lambda}$ y $L=C_1 z$ con $C_1$ grande según $C_0$ y el compacto. Sobre los tiempos $s=j L$, $1\le j\le\lfloor T/L\rfloor-2$, consideramos las dos alturas
$$
U_s=M_{\lfloor cs\rfloor}(s)-sv_N(r),\qquad
V_s=M_{\lfloor cs\rfloor+d}(s+t)-(s+t)v_N(r).
$$
Se emplean $U_0,U_T$ como antes. Por estacionariedad en incrementos y traslación cíclica de los relojes, cada $V_s-U_s$ tiene la ley de $Z$. Toda conexión entre el final elegido de una prueba y el inicio de otra posterior dispone de una duración $w\ge L-t\ge L/2$ y un desplazamiento $n$ con $|n-cw|\le C z$. Esto vale también para las conexiones inicial y final. Por tanto, eligiendo $C_1$ suficientemente grande, la pendiente ajustada para la velocidad $n/w$ está en el compacto ampliado y el costo parabólico $C z^2/w$ es menor que $z/8$. En cada conexión se puede controlar el exceso de la caída sobre $z/4$ en primera media por
$$
C_{q_0} w^{q_0/p}z^{1-q_0}+C_B w^{-B}
\le C_{q_0}z^{1-\lambda q_0/p}+C_B' z^{-B},
$$
como en §16.2. La suma $R$ de todos esos excesos tiene media acotada tomando los órdenes suficientemente grandes porque hay $O(T^2)$ pares posibles.

Retenemos las pruebas con $V_s-U_s>z$. Su suma de ganancias $S$ satisface $U_T-U_0\ge S-(1+S/z)z/4-R$ y por tanto $\mathbb E S\le C z$. Como hay $\asymp T/L$ pruebas, resulta $\mathbb E[Z\mathbf1_{\{Z>z\}}]\le C z^{2-p+\lambda}$, como se quería. El cálculo admite $t=0$.

En particular, para $V$ cota superior de $v$, $T_0$ grande y $N\ge10T_0$,
$$
\mathbb E[W_{T_0}\mathbf1_{\{W_{T_0}>(V+1)T_0\}}]
\le C_\delta T_0^{2-p+\delta}.
\tag{TiempoCola}
$$
Para el rango de períodos de (ExcesoN) se usa $t=z=T_0,d=0$. En el evento indicado $Z>T_0$ y $W_{T_0}\le (1+V)Z$.

**Períodos menores.** Si $10T_0\le N<K(T_0^{p-\lambda})^\xi$, entonces para $t=T_0$, $d=0$ y todo $q_0$ fijo grande se cumple
$$
\|(W_{T_0}-T_0v(r))^+\|_{q_0}
\le C_{q_0}\big(N^{\alpha_0}+\sqrt{T_0}\,\sqrt{\log(2+T_0)}\big).
\tag{CortoN}
$$
En efecto $W_{T_0}\le\max_i(b_i(T_0)-b_i(0))$. Se acota el crecimiento de $a_i$ por la oscilación corregida inicial más el crecimiento en ese sitio desde la recta reflejada. El crecimiento de $b_i$ se acota por el máximo de los de $a_i,a_{i+1}$. Se usa (GlobalN), en su versión para $a$, y para cada sitio el momento exponencial de la recta periódica por (Clon) y [C]. La unión en los $N$ sitios cuesta $O(\sqrt{\log(2+T_0)})$ en la escala gaussiana, pues $N$ es a lo sumo una potencia de $T_0$ por la restricción de este párrafo. Explícitamente se integra la cola $\min(1,CN\exp(-c\min(u^2/T_0,u)))$ partiendo en $u=C'\sqrt{T_0\log(2+T_0)}$ con $C'$ grande. Como $N^{\alpha_0}\le C T_0^{1-\lambda/p}$, el momento de orden suficientemente alto y el umbral $T_0$ prueban (TiempoCola). Con el mismo argumento se obtiene, para cada $a>0$ fijo y $N\ge 10T_0$,
$$
\mathbb P\{W_{T_0}>T_0 v(r)+a T_0\}\le C_{a,\delta}T_0^{1-p+\delta}.
\tag{TiempoSup}
$$
Para compatibilizar el umbral $aT_0$ y el rango en (ExcesoN), el extremo de la zona de períodos menores se puede multiplicar por cualquier constante fija. El signo favorable $v_N\le v$ permite utilizar $v(r)$ en lugar de $v_N(r)$ en (TiempoSup).

### 17.2. Todos los desplazamientos a umbral lineal

Para cada $a>0$,
$$
\boxed{\displaystyle
\mathbb P_b\left\{\max_{|d|\le D}|M_d-M_0|>a D\right\}
\le C_{a,\delta}D^{1-p+\delta}.}
\tag{GiroLin}
$$
Si $N<K(D^{p-\lambda})^\xi$ se usa (GlobalN) con momento suficientemente alto porque $N^{\alpha_0}\le C D^{1-\lambda/p}$. Si no, redondeamos $D$ por exceso a una potencia de dos $D'\le2D$. Consideramos cada pareja consecutiva en las mallas de paso $d_j=D'2^{-j}$ en $[0,D']$ y $[-D',0]$ hasta paso uno. Tomamos tolerancias $z_j=c_aD/(1+j)^2$ con $\sum_j z_j\le aD$. El exceso en un par de la malla tiene la ley de $M_{d_j}-M_0$ y el signo inverso se trata con $-d_j$.

Para cada par repetimos el argumento de §16.2 con
$$
T=D^{p-\lambda},\qquad
L_j=C_a\big(D^\lambda+d_j+d_j^2/z_j\big)
$$
y umbral $z_j$ en vez de $z$. Para $D$ grande la malla temporal contiene $\asymp T/L_j$ pruebas porque $L_j\le C'_a D$. El desplazamiento adicional se absorbe con costo $\le z_j/8$ aumentando $C_a$. La suma de los excesos de caída en todas las conexiones de una malla temporal tiene media acotada, pues
$$
T^{q_0/p}z_j^{1-q_0}
\le C_{a,q_0}D^{1-\lambda q_0/p}(1+\log D)^{2q_0}
$$
y las duraciones son al menos $C_aD^\lambda$. Se eligen $q_0,B$ grandes uniformemente en el nivel. Resulta para cada signo una probabilidad a lo sumo $C L_j/T$. Al unir en los pares, el costo total está acotado por
$$
\frac{C_a}T\sum_{j\le\log_2 D'}2^j
\left(D^\lambda+d_j+\frac{d_j^2}{z_j}\right)
\le C'_a D^{1-p+2\lambda}.
$$
Se usaron las series geométricas para el primer y el tercer sumando y $D\log(2D)$ para el segundo. Tomando $2\lambda\le\delta$, el encadenamiento de §16.3 prueba (GiroLin).

### 17.3. Aplicación a casi máximos y contactos

**Casi máximos.** En §11.3, por transposición de las marcas de la losa y traslación de los relojes invertidos, el par
$$
\big(M(h(t),b^{[d]}),M(h,b)\big)
$$
tiene la ley del par $\big(M_d(t),M_0(0)\big)$ de §17.1. Se parte de la misma $b$ inicial en ambos términos del segundo par. En efecto el operador de cada marca puede pasarse a la otra línea en el máximo, en orden temporal invertido. Los relojes transformados siguen siendo independientes de $b$. Por (ExcesoN), $\mathbb P(Y>2z)\le C_{\epsilon,\delta} z^{1-p+\delta}$ para el $Y$ de §11.3, puesto que $t,d=O_\epsilon(z)$, $v_N\le v$ y $N\ge e^{\epsilon z}$ en el único caso relevante. Como la probabilidad condicional de ese suceso es al menos $1/2$ cuando $K_z\ge e^{\epsilon z}$, resulta la mejora de (CasiN).

**Excepciones en sitios activos.** En §13.1 y su versión para todo el intervalo de §14.2, las dos probabilidades de excepción a la entrada se controlan ahora por $C s^{-\beta}$ usando (GiroLin) y la mejora de (CasiN). Toda la suma geométrica en niveles tiene costo $O(T^{-\beta})$. En §13.2, para (CreceContacto) basta (Ban) en cualquier norma grande y (GiroLin) en la línea final. Las otras oscilaciones al comienzo y al final en §§13–14 cuestan también $O(T^{-\beta})$ por (GiroLin). La cota superior de $M(T')-M(T)$ en §14.2 usa (TiempoSup) con $T_0=\zeta T$ y un margen fijo, posible porque $\zeta V\le\alpha/4$. Quedan reemplazadas todas las excepciones por el mismo orden $C T^{-\beta}$ y se obtienen (RelojContacto), (PendContacto) e (IntervaloContacto) con el nuevo exponente.

**Palm por tamaño.** Finalmente en la última compensación de §14.2, con $T_0=T'-T$, utilizamos
$$
\mathbb E[(M(T')-M(T))\mathbf1_{\mathcal A}]
\le (V+1)T_0\mathbb P(\mathcal A)+C_\delta T_0^{2-p+\delta}
$$
por (TiempoCola). Dividiendo por $T_0 v_N$ se obtiene la mejora de (PalmContacto). Todos los pasos del régimen $N<30LD$ eran exponenciales y no exigen cambios.

**En particular**, por (Pol) se puede elegir $\delta<p-2$. Para los sitios de (PalmContacto) y en la ley de salto, la probabilidad de la existencia de una desviación $|a_{i+d}-a_i-rd|>\epsilon |d|$ en algún $|d|\ge D$ es $O_\epsilon(D^{-\beta})$ por suma sobre escalas diádicas aplicando (MejoraContacto) con tolerancia $\epsilon/2$. Por tanto el último radio de desviación lineal tiene media uniformemente acotada. Esto no estima el radio a tolerancias tendientes a cero, pues no se conserva uniformidad en $\epsilon$.

## 18. Decaimiento del producto de dos contactos interiores

Condicionamos el problema de [objetivo.md](objetivo.md) §8 al caso de índices alejados de los extremos de las máscaras. Para (Doble) a desfase cero basta sumar una cantidad fija de tales bloques, permitiendo elegir las máscaras por bloque. La idea es revelar los relojes de la línea larga desde el extremo final y utilizar el corchete de una martingala de Doob. La trasposición de las marcas permite comparar el integrando con respuestas en las que el ruido de las dos regiones opuestas se promedia por separado.

Fijamos un compacto interior de pendientes, (CU) y una cota de presión a una potencia $2<p\le3$ en una ampliación fija. Escribimos $\xi=(p+1)/(2p)$ y $\alpha_0=2/(p+1)$. Usamos dos perfiles **independientes** en equilibrio ordinario cíclico. El directo $h$ tiene período $2N$ y el reflejado $b_i=\max(a_i,a_{i+1})$ período $N$, con las torsiones correspondientes a $r$. Se levanta $b$ al período $2N$. Sea $o$ un centro entero fijo. Para $N$ suficientemente grande consideramos las ventanas
$$
J=[o-N/16,o+N/16],\qquad
I=[o-N/8,o+N/8],\qquad
A=[o-N/4,o+N/4],\qquad B=A+N .
$$
Los intervalos se intersectan con los enteros y se proyectan al anillo de tamaño $2N$. Para un conjunto $F$ escribimos
$$
M_F=\max_{i\in F}(h_i+b_i),\qquad
p_i^F=[1+\max(h_i,h_{i-1})+b_i-M_F]^+\quad(i\in F).
$$
El resultado es
$$
\boxed{\displaystyle
\mathbb E\sum_{i\in J}p_i^A p_{i+N}^B
\le C_\varepsilon N^{-2(p-2)/(p+1)+\varepsilon}
\quad (\varepsilon>0).}
\tag{ProductoInterior}
$$
La versión con exponente $(p-2)/p$, sin $\varepsilon$, sólo requiere conos ordinarios y se demuestra antes de la extensión a tubos móviles. Las dos versiones son **promedios en ambas líneas**. La uniformidad sobre pesos deterministas que aparece en (Mascara) no se atribuye a (ProductoInterior).

### 18.1. Variación temporal de un máximo en una máscara

Para una altura directa $h(t)$ en equilibrio de período $P=2N$ y una máscara determinista $w_i$ de torsión $+Pr$, con valores reales o $-\infty$ y al menos un sitio finito, ponemos
$$
F(h,w)=\max_i(h_i+w_i),\quad F_d(t)=\max_i(h_{i+d}(t)+rd+w_i).
$$
La dinámica sólo se restringe en el máximo final. Para
$$
N/200\le T\le N^{1/\xi},\qquad d=\lfloor cT\rfloor,\qquad c=v'(r),
$$
se cumple, uniformemente en los valores y soporte de $w$,
$$
\boxed{\displaystyle
\mathbb E|F_d(T)-F_0(0)-Tv_P(r)|^2\le C T^{2/p}.}
\tag{TiempoMascara}
$$

**Prueba.** Los argumentos de (GiroN), (BajaN) valen en el perfil directo con $w$ fijo, como se detalla en [objetivo.md](objetivo.md) §8.1. En particular la diferencia $F_l(s)-F_m(s)$ tiene media cero, y para índices consecutivos la parte positiva en el sentido $F_{d-1}-F_d$ está acotada por $|1+r|$ más la suma de los contactos en la máscara desplazada. Ésta tiene esperanza $v_P$ por compensación en el directo estacionario. La suma telescópica da $\mathbb E|F_l(s)-F_m(s)|\le C|l-m|$. Un ganador a tiempo $s$ en el desplazamiento $m$ se puede propagar a tiempo $t$ al desplazamiento $l$ con pérdida frente a $(t-s)v_P$ acotada en norma $Q$ por $C_Q(t-s)^{1/p}$ fuera de una excepción de probabilidad condicional menor que cualquier potencia inversa de $t-s$, siempre que $|l-m-c(t-s)|\le3$ y $P\ge K R_{t-s}$. Esto es (Ban) y la extensión de momentos de §12. El costo en primera media en el fallo se paga como en (BajaN), con la comparación de desplazamientos recién probada.

Pongamos $Z=F_d(T)-F_0(0)-T v_P$. Para $x$ grande, $z=x T^{1/p}$ y $0<\lambda<\min(1/4,(p-2)/3)$ fijamos
$$
T_*=T x^{p-\lambda},\qquad L_*=3T x^\lambda.
$$
Si $P\ge K R_{T_*}$, probamos incrementos con ley $Z$ en los tiempos $s=jL_*$, $j\ge1$, $s\le T_*-2L_*$. Exactamente como en §17.1, tomamos $U_s=F_{\lfloor cs\rfloor}(s)-sv_P$ y $V_s=F_{\lfloor cs\rfloor+d}(s+T)-(s+T)v_P$. La ley de $V_s-U_s$ es la de $Z$. Cada conexión a un siguiente inicio o al extremo final tiene desplazamiento característico salvo error de redondeo a lo sumo dos, con duración $u$ entre $L_*-T$ y $T_*$. Las conexiones iniciales cumplen lo mismo. El exceso sobre $z/4$ de la caída en una conexión tiene media
$$
\le C_Q z x^{-\lambda Q/p}+C_B x^{-\lambda B}
$$
por (BajaN) en la máscara directa. El número de conexiones posibles es $O(x^{2p})$, así que la suma $R$ de esos excesos tiene media $O(z)$ tomando $Q,B$ grandes. Si se conservan los $k$ incrementos mayores que $z$, entonces $U_{T_*}-U_0\ge k z-(k+1)z/4-R$. La esperanza de la izquierda vale cero. Esto da $\mathbb E k\le C$, es decir
$$
\mathbb P(Z>z)\le C x^{-p+2\lambda}.
$$
Para el signo negativo aplicamos directamente (Ban) durante $T$. Para acotar la contribución del fallo puede usarse ahora que $P\le400 T$. En efecto $Z^-\le T v_P+\operatorname{osc}_i(h_i(0)+ri)$ por no decrecimiento temporal, y el suceso tiene probabilidad condicional $O_B(T^{-B})$. Usando (GlobalN) o los momentos de (MomN) se obtiene en ese suceso una norma de cualquier orden fijo $O(T^{1/p})$. En el éxito la misma cota ya viene del puente. Por tanto la cola negativa cuesta $C_Q x^{-Q}$ para todo $Q$ fijo.

Si $P<K R_{T_*}$, entonces $P^{\alpha_0}\le C T^{1/p} x^{1-\lambda/p}$. La desigualdad
$$
|Z|\le \max_i |h_i(T)-h_i(0)-T v_P|
+\operatorname{osc}_i(h_i(0)+ri)
$$
se puede aplicar con $i$ recorriendo todo el período. Alternativamente, para el signo positivo basta la cota por una vez la oscilación inicial más $\max_i(W_T^{(P),i}-T v(r))^+$ y $T(v-v_P)$. Por (Clon) y la hipótesis de presión, cada máximo desde la recta tiene cola superior $C e^{-u}$ sobre $T v(r)+u T^{1/p}$. La unión cuesta $C_Q T^{1/p}\log(2P)$ en norma $Q$. Además $T(v-v_P)\le C T^{1/p}$ por (Anillo) porque $P\ge T^\xi$. Para que el factor logarítmico no afecte la estimación, se cubren los destinos por ventanas de longitud $R_T$. En cada ventana, (Clon) para una función creciente del máximo y (VenN) dan la misma cola $C e^{-u}$, como en §16.1. El número de ventanas es $O(1+x^{(p-\lambda)\xi})$, así que el costo real es $C_Q T^{1/p}\log(2+x)$. Resulta $\|Z^+\|_Q\le C_Q T^{1/p} x^{1-\lambda/p}$ por (GlobalN).

Para la parte negativa en este último rango, si $P\ge K R_T$ vale todavía el argumento directo de (Ban). Si $P<K R_T$, se reparte el intervalo $T$ en un número acotado de losas iguales. Elegimos $m$ entero fijo tal que $K R_{T/m}\le T^\xi\le P$. Dividimos en $m$ tramos con desplazamientos $\lfloor jcT/m\rfloor-\lfloor(j-1)cT/m\rfloor$, $1\le j\le m$. Cada tramo satisface (Ban) y el total de costos tiene norma $C_Q T^{1/p}$, salvo las excepciones cuya unión tiene probabilidad condicional $O_B(T^{-B})$. Se propaga el ganador del máximo inicial a lo largo de estos tramos, y en el fallo se usa la misma cota por la oscilación inicial. Esta división funciona en todo el rango $P\ge T^\xi$. En particular podemos tomar la cola de ambas partes con exponentes estrictamente mayores que dos, usando un $Q$ con $\lambda Q/p>2$. Al integrar en $x$ se concluye (TiempoMascara).

### 18.2. Corchete de un máximo de máscara

Fijamos $h(0)$ en equilibrio directo de período $2N$ y elegimos $w(0)$ con cualquier ley independiente, admitiendo el valor $-\infty$ fuera de su soporte como en §18.1. En este argumento se condiciona primero en ambos perfiles de entrada. Se evoluciona $w(u)$ durante $T$ por las marcas traspuestas, con $2N$ relojes independientes. En una marca de $i$ se aumenta $w_i$ en uno y se reemplaza $w_{i-1}$ por $\max(w_{i-1},1+w_i)$ con valores previos. Para $s=T-u$ definimos
$$
g_i(u)=\mathbb E_{\rm nuevo}\left(
[1+\max(h_i(s),h_{i-1}(s))+w_i(u)-F(h(s),w(u))]^+
\right).
$$
La parte positiva se toma **antes** de la esperanza, que usa una evolución directa de duración $s$ desde $h(0)$ con relojes nuevos de período $2N$. Si $w_i(u)=-\infty$ se pone $g_i(u)=0$.

La martingala de Doob para $F(h(0),w(T))$ en la filtración de los relojes traspuestos hasta $u$ es
$$
Z_u=\mathbb E_{\rm nuevo} F(h(T-u),w(u)).
$$
En efecto se trasponen al perfil directo las conexiones de la parte posterior de la losa y se invierte el tiempo de esos relojes. La ley de las marcas nuevas es la original e independiente del pasado. Una inserción en $i$ produce en esta martingala el salto $g_i(u-)$ porque la misma marca se puede trasladar al perfil directo al final de su evolución. La compensación de la suma de cuadrados da
$$
\boxed{\displaystyle
\mathbb E\int_0^T\sum_{i=1}^{2N} g_i(u)^2\,du
=\mathbb E\operatorname{Var}\big(F(h(T),w(0))\mid h(0),w(0)\big)
\le C T^{2/p}.}
\tag{CorMascara}
$$
En la igualdad se usó la transposición de toda la losa. La martingala tiene segundo momento a datos fijos, pues el crecimiento de $h$ está acotado por su rango inicial corregido más una constante por cada marca, y el máximo es de Lipschitz uno en norma uniforme de $h$. Entre épocas de marca la función de $u$ es diferenciable por la serie de Poisson de la superposición, con crecimiento a lo sumo lineal en el número de marcas, por lo que la variación cuadrática es la suma de saltos al cuadrado. Para la desigualdad elegimos como predictor medible a tiempo inicial $\max_i(w_i(0)+h_{i-d}(0)-rd)+Tv_P$, con $d=\lfloor cT\rfloor$. El error tiene la misma ley que el de (TiempoMascara) por traslación de $h$, condicional en $w(0)$.

### 18.3. Aplicación con conos cortos

Para $T=N/200$ tomamos $w_i(0)=b_i(0)$ en $I$ y $-\infty$ en el resto, y evolucionamos como en §18.2. Usamos los relojes traspuestos de la vecindad $[o-N/2,o+N/2)$ como los $N$ relojes del perfil reflejado completo $b(u)$ de período $N$. Éste tiene en cada $u$ la ley estacionaria de sus diferencias, independiente del perfil directo. Para un $u$ determinista, con probabilidad $1-O(e^{-c_1 N})$ se cumplen simultáneamente
$$
w_i(u)=b_i(u)\ (i\in J),\qquad
w_j(u)\le b_j(u)\ (j\in A),\qquad
w_j(u)=-\infty\ (j\notin A).
$$
En efecto las conexiones se desplazan sólo hacia la izquierda. Para cada sitio inicial, el mayor número de avances posibles hacia la izquierda desde allí tiene ley $\mathrm{Pois}(u)$, por la exploración que aprovecha la primera marca de la fila ocupada. Para retroceder desde el destino se usa la trayectoria directa en los relojes invertidos, con la misma ley de cono de Poisson. Se puede excluir por unión toda cadena de largo $N/32$ en los perfiles completo y enmascarado. Dentro del sector acoplado las marcas coinciden. Esto da las tres afirmaciones, incluidas las contribuciones de todos los levantamientos.

Para $s=T-u$ y una evolución directa nueva desde $h(0)$, sean $P_i^A$ las ganancias $p_i^A$ con $h(s),b(u)$. La ley no condicionada es la de la fórmula de (ProductoInterior). En el éxito de los conos, para $i\in J$,
$$
P_i^A\le [1+\max(h_i(s),h_{i-1}(s))+w_i(u)-F(h(s),w(u))]^+.
$$
En efecto el valor del candidato se conserva y el máximo que lo recorta sólo puede disminuir. Por tanto, si $G_i^A$ es la esperanza de $P_i^A$ en los relojes directos nuevos, dados $h(0)$ y las dos líneas reflejadas y sus relojes hasta $u$, entonces
$$
\mathbb E\sum_{i\in J}(G_i^A)^2
\le \mathbb E\sum_i g_i(u)^2+C N e^{-c_2N}.
$$
Para la excepción usamos Jensen, $P_i^A\le f(\eta_i(s))$, (MomN) y Cauchy–Schwarz. La constante puede disminuir en la exponencial. Se obtiene la misma cota para $G^B$ por traslación con el experimento centrado en $o+N$, o directamente por igualdad en ley de las dos sumas de cuadrados.

Queda justificar por qué interesa el producto de las dos esperanzas condicionales. En los sectores $[o-N/2,o+N/2)$ y su trasladado por $N$, los relojes de la evolución directa nueva son independientes. Construimos dos evoluciones desde el mismo $h(0)$, la primera usando los del primer sector y la segunda los del segundo. Las completamos fuera de su respectivo sector con nuevas familias independientes entre sí y del resto. Las dos evoluciones son entonces independientes condicionalmente en los datos anteriores, y tienen las marginales directas requeridas. En $A$ y $B$, incluidos los predecesores de los sitios, coinciden con la evolución común salvo probabilidad $O(e^{-c_3N})$ por los conos de Poisson. Al comparar los productos y pagar esa excepción con (MomN) obtenemos
$$
\begin{aligned}
\mathbb E\sum_{i\in J}p_i^A p_{i+N}^B
&\le \mathbb E\sum_{i\in J}G_i^A G_{i+N}^B+C N e^{-c_4 N}\\
&\le \mathbb E\sum_i g_i(u)^2+C' N e^{-c_5N}.
\end{aligned}
$$
En el último paso se usa $2xy\le x^2+y^2$. La cantidad de la izquierda no depende de $u$. Integramos en $0\le u\le T$ y usamos (CorMascara). Resulta el mayorante $C T^{2/p-1}+C'N e^{-c_5N}$, o sea $C N^{-(p-2)/p}$. No se supuso independencia de las dos mitades de la línea estacionaria, que de hecho comparten la entrada $h(0)$.

### 18.4. Tubos móviles en lugar de conos

Elegimos
$$
T=N^{1/\xi-\theta},\qquad
H=N^2/T=N^{\alpha_0+\theta},\qquad 0<\theta<1/\xi-1 .
$$
Para cada tiempo determinista $0\le t\le T$, en un sistema de relojes de período $P=N$ o $2N$, se cumplen las siguientes dos afirmaciones con error $O_B(N^{-B})$ para todo $B$. Sirven tanto para las conexiones directas hacia la derecha como para las traspuestas hacia la izquierda. El premio inclinado de un camino es el número de marcas más $r$ veces la cantidad de avances. Fijamos $a>0$ pequeño, por ejemplo $a=1/100$. Las posiciones se leen en el levantamiento.

1. Existe $d_a>0$ fijo tal que todo camino que, al recorrerlo desde su extremo final hacia atrás, en alguna duración $l\in[0,t]$ haya hecho un número de avances a distancia al menos $aN$ de $cl$, tiene premio inclinado total a lo sumo $tv(r)-d_a H$.
2. Para cada destino existe un camino con premio inclinado al menos $tv(r)-\eta H$ para cualquier $\eta>0$ fijo.

**Prueba.** Consideramos los cortes de la losa en la malla de paso uno en duración hacia atrás, incluyendo ambos extremos de la losa. En las dos partes de cada corte, de duración $w$, para todas las clases de destino simultáneamente y para $s=r,r\pm\lambda N/T$, el máximo lineal inclinado en $s$ es a lo sumo $w v(s)+d H$, con $d>0$ fijo arbitrariamente pequeño y $\lambda>0$ pequeño fijo. Para una losa y un destino esto sigue de (Clon), la supermultiplicatividad del momento de la recta y Chernoff a parámetro $T^{-1/p}$. El error es a lo sumo
$$
C\exp(-d H/T^{1/p}),\qquad H/T^{1/p}=N^{\theta(1+1/p)} .
$$
En la losa traspuesta, el máximo lineal sobre todos los destinos coincide con el máximo sobre todos los destinos directos para las marcas invertidas, por transponer cada camino y contar los mismos avances. Basta esa versión con una unión sobre los $P$ residuos. También la unión sobre los cortes tiene costo polinómico.

Si se supera la tolerancia en algún momento, por monotonía de los avances se supera $aN/2$ en un corte de la malla para $N$ grande. Se toma el corte posterior en duración para un exceso y el anterior para un defecto, pues la parte lineal cambia a lo sumo en uno. En el tramo con tal desviación se usa la pendiente desplazada con el signo de la desviación y en el otro la pendiente $r$. Por (CU) el premio inclinado en $r$ queda acotado por
$$
t v(r)+\big(2d+C\lambda^2-\lambda a/2\big)H.
$$
Elegimos primero $\lambda$ pequeño y luego $d$ pequeño para obtener 1.

Para 2, si $t<N^{1/4}$ basta el camino vertical, pues $t=o(H)$. Para $t\ge N^{1/4}$ aplicamos (Ban) desde la posición a $\lfloor ct\rfloor$ avances del destino, en el sentido correspondiente. Se cumple $P\ge K R_t$ para $N$ grande porque $R_T=N^{1-\theta\xi}$. Las excepciones son menores que cualquier potencia inversa de $N$ y el costo tiene norma de cada orden $Q$ a lo sumo $C_Q T^{1/p}$. Por Markov y la misma razón $H/T^{1/p}$, vale 2 simultáneamente para todos los destinos módulo $P$.

Por (GlobalN) la oscilación de cada perfil ordinario corregido es menor que $\eta H$ salvo el mismo tipo de error, porque $H/N^{\alpha_0}=N^\theta$. Si el perfil de entrada tiene esa propiedad, de 1 y 2 resulta para $\eta<d_a/10$ que todos sus ganadores permanecen a distancia menor que $aN$ de la característica trazada desde el destino. La misma conclusión se aplica a la línea reflejada ordinaria, pues $b$ tiene la torsión de signo contrario y las conexiones traspuestas conservan los premios inclinados.

**Acoplamiento en la línea reflejada.** Se mantiene la máscara $w(0)$ de §18.3 y se alimentan los relojes de $b$ desde los de $w$ en el sector que a tiempo $v$ contiene los $N$ enteros de
$$
[o-cv-N/2,o-cv+N/2).
$$
Es un recorte determinista en tiempo con un representante de cada clase módulo $N$ y $N$ clases distintas módulo $2N$. Las restricciones disjuntas de los procesos de Poisson conservan los relojes independientes de tasa uno. Los levantamientos por $2N$ del sector también usan los mismos relojes en ambas líneas.

Para $u\in[0,T]$ determinista ponemos $o_u=o-\lfloor cu\rfloor$ y $A_u,B_u,J_u$ las ventanas de §18 con ese centro. Desde ahora se trabaja en el éxito de los controles 1 y 2 a tiempo $u$ para ambos sistemas, y de los controles de rango para $b(0)$ y para el perfil directo nuevo $h(s)$, $s=T-u$. Este último es ordinario por estacionariedad. Escribimos $m_b=\max_j(b_j(0)-rj)$. Los valores corregidos $b_j(u)-rj$ están por encima de $m_b+uv(r)-2\eta H$ en todos los destinos. Cada camino de la máscara que se desvíe al menos $aN$ de la característica vale, tras corregir en el destino, a lo sumo $m_b+uv(r)-d_a H$.

Para los destinos en $A_u$ los caminos que no se desvían están en el sector acoplado en todo tiempo, porque $N/4+aN+1<N/2$. Si el destino pertenece a $J_u$, el origen de todo ganador de la línea completa está en $I$ porque $N/16+aN+1<N/8$. Por tanto
$$
w_i(u)=b_i(u)\quad(i\in J_u),\qquad w_j(u)\le b_j(u)\quad(j\in A_u).
$$
Para los destinos exteriores a $A_u$, todo camino viable de la máscara tuvo que desviarse. En efecto un desplazamiento final a menos de $aN$ del característico enviaría un origen en $I$ al interior de $A_u$ módulo $2N$. Así $w_j(u)-rj\le m_b+uv(r)-d_aH$ fuera de $A_u$. Como la oscilación corregida de $h(s)$ no supera $\eta H$, queda
$$
F(h(s),w(u))\le \max_{j\in A_u}\{h_j(s)+b_j(u)\}.
$$
Este último paso sustituye el soporte estricto de los conos cortos. En particular para $i\in J_u$ el contacto $P_i^{A_u}$ queda dominado por el correspondiente con la máscara como en §18.3. La excepción puede depender ahora de $h(s)$. Al tomar la esperanza condicional en el ruido directo nuevo se conserva la desigualdad añadiendo el término $\mathbb E_{\rm nuevo}[P_i^{A_u}\mathbf1_{\rm fallo}]$. Su norma dos no condicionada es $O_B(N^{-B})$ por Jensen, Cauchy–Schwarz y (MomN). Las ganancias positivas para cualquier máscara también están acotadas por $f(\eta_i(s))$, lo cual permite elevar al cuadrado y sumar con error del mismo orden tras aumentar los órdenes de partida.

**Separación de los dos ruidos directos.** En la losa de duración $s$ se usan los sectores de longitud $N$ centrados a tiempo $v\in[0,s]$ en $o_u-c(s-v)$ y en $o_u+N-c(s-v)$, el primero semiabierto a derecha como antes y el segundo su complemento módulo $2N$. Se mantienen los relojes nuevos del primer sector en una réplica y los del segundo en la otra. Se completa cada una con una familia fresca fuera de su sector. Las dos réplicas son independientes condicionalmente en los datos previos. Para los destinos requeridos en cada sector, incluidos los predecesores, los tubos de radio $aN$ están contenidos en el sector correspondiente durante todo el tiempo. Aplicando 1 y 2 con el rango de la entrada a la evolución común y a cada réplica, en el éxito todos los óptimos son realizables dentro de esos tubos. Los valores de los destinos requeridos son por tanto idénticos a los comunes. Los perfiles siguen compartiendo el estado inicial, pero los valores se pueden sustituir por los de las réplicas con error $O_B(N^{-B})$ al integrar los productos, por (MomN).

Finalmente las medias no condicionadas del producto en $J_u$ y en $J$ son iguales por traslación cíclica, estacionariedad e independencia de ambas líneas. Para cada $u$ fijo hemos obtenido
$$
\mathbb E\sum_{i\in J}p_i^A p_{i+N}^B
\le \mathbb E\sum_i g_i(u)^2+O_B(N^{-B}).
$$
Se integra en $u$ y se usa (CorMascara). No hace falta un evento simultáneo en el continuo de valores de $u$. El resultado es $C T^{2/p-1}+O_B(N^{-B})$. Tomando $\theta>0$ suficientemente pequeño se prueba (ProductoInterior).

### 18.5. Alcance del promedio en una constante relativa

En la notación de las intersecciones de [objetivo.md](objetivo.md) §8.2, definimos
$$
Q_J(t)=\sum_{j\in J}[\min(q_j,q_{j+N}+t)-\max(M_A,M_B+t)]^+,
\qquad q_i=1+\max(h_i,h_{i-1})+b_i .
$$
Entonces
$$
\mathbb E\int_{\mathbb R}Q_J(t)\,dt
=\mathbb E\sum_{j\in J}p_j^A p_{j+N}^B
\le C_\varepsilon N^{-2(p-2)/(p+1)+\varepsilon}.
$$
Con torsión entera y alturas enteras se reemplaza la integral por la suma sobre los enteros. Es la identidad de intersecciones de (Producto) aplicada sólo a $J$. Se pueden cubrir los $N$ primeros residuos con un número absoluto de intervalos $J$, seleccionando el par de ventanas por cada intervalo. En $t=0$ el máximo global de (Doble) es al menos el máximo de los dos bloques. Por eso la suma de las $Q_J(0)$ así obtenidas domina el contacto global opuesto. Esta dominación no se necesita para $t\ne0$. El decaimiento de la masa vertical no implica la cota crítica de su valor en cero. En particular, la potencia de (ProductoInterior) es menor que $2(p-1)/(p+1)$ para el valor en cero que ya da (Anillo).

## 19. Eliminación de la pérdida en el producto interior

Se puede alcanzar el tiempo $T\asymp N^{1/\xi}$ sin exigir una probabilidad de fallo menor que toda potencia de $N$ en el tubo más largo. El resultado con las convenciones de §18 es
$$
\boxed{\displaystyle
\mathbb E\sum_{i\in J}p_i^A p_{i+N}^B
\le C N^{-2(p-2)/(p+1)}.}
\tag{InteriorExacto}
$$
En consecuencia la integral o suma de §18.5 admite la misma potencia sin $\varepsilon$. Es crucial que $p>2$. Se necesita un momento de orden algo mayor que dos para el costo de un máximo en máscara, y que el último fallo antes de cada ensayo esté contenido en la información inicial del ensayo.

### 19.1. Dos preparativos

**Corchete con información anterior.** En (TiempoMascara) se demostró en realidad
$$
\|F_d(t)-F_0(0)-t v_{2N}\|_q\le C_q t^{1/p}
\qquad(2<q<p,\ N/200\le t\le N^{1/\xi}).
\tag{OrdenMascara}
$$
Basta tomar $\lambda$ aún menor para que $p-2\lambda>q$ y aumentar los momentos auxiliares en §18.1. El perfil de entrada es ordinario y la máscara independiente. Sea $D_*$ un evento de la información inicial ampliada, admitiendo los dos pasados, con los relojes futuros de la prueba independientes de toda ella. Entonces
$$
\int_0^t\mathbb E\Big[\mathbf1_{D_*}\sum_i g_i(u)^2\Big]du
\le C_q t^{2/p}\mathbb P(D_*)^{1-2/q}.
\tag{CorPeso}
$$
En efecto la igualdad de (CorMascara) se puede multiplicar por cualquier indicador de esa información antes de promediar. Se aplica Hölder al cuadrado del error del predictor de §18.2. La cota de su momento de orden $q$ se usa en la ley **no condicionada** y no necesita independencia del evento con los perfiles iniciales.

**Control en una losa de duración variable.** Sea $K_2$ grande fijo, $T=(N/K_2)^{1/\xi}$, $T_j=T2^{-j}$, $H=N^{\alpha_0}$. Sea $m$ el primer índice con $T_m\le N/50$. Para $N$ grande se tiene $N/100<T_m\le N/50$. Usamos
$$
r_j=a N 2^{-j/8},\qquad
e_j=\epsilon H 2^{-j/(2p)},\qquad
\Lambda_j=r_j^2/T_j,
\qquad 0\le j\le m ,
$$
donde $a>0$ es fijo pequeño con $\sum_j r_j<N/100$ y $\epsilon>0$ será suficientemente pequeño. La letra $r_j$ aquí denota el radio espacial y $r$ sin índice sigue siendo la pendiente. Se cumple $\Lambda_j=a^2 K_2^{1/\xi}H 2^{3j/4}$ porque $2-1/\xi=\alpha_0$.

En un intervalo determinista de longitud $T_j$ y para un sistema de relojes de período $P=N$ o $2N$ se puede exigir, con excepción de probabilidad $C_B 2^{-Bj}$ para cada $B$ fijo, **simultáneamente para todos sus subintervalos** de duración $w$, lo siguiente.

* Todo camino tiene premio inclinado en $r$ a lo sumo $wv(r)+e_j$. Si existe un tramo de duración $l$ con un número $n$ de avances tal que $|n-cl|>r_j$, el premio del camino completo es a lo sumo $wv(r)+3e_j-d_0 \Lambda_j$ para un $d_0>0$ fijo.
* Para cada destino hay un camino desde algún origen al comienzo del subintervalo con premio inclinado en $r$ de al menos $wv(r)-e_j$.

Se admiten tanto las conexiones directas como las traspuestas. Explicamos cómo evitar una unión con factor $N$ en estos controles. En el nivel diádico $b\ge0$ de ese intervalo hay $2^b$ losas de duración $l_b=T_j2^{-b}$. Usamos los niveles hasta el mayor $b$ con $l_b\ge T_j^{1/(4p)}$. En cada losa pedimos las cotas para todos los destinos con error
$$
\epsilon_1 H\,2^{-j/(2p)}2^{-b/(2p)}
$$
para $\epsilon_1$ pequeña según $\epsilon$. La cota superior se pide en $r$ y en $r\pm\lambda_j$, donde $\lambda_j=c_0 r_j/T_j$ con $c_0$ pequeño. Estas pendientes quedan en el compacto ampliado porque $T_j>N/100$ y $r_j/T_j$ está acotado. En una ventana de longitud $R_{l_b}$ la norma de cualquier orden fijo del exceso positivo es $O(l_b^{1/p})$ por (Clon) y (VenN). Para la versión traspuesta, al tomar el máximo **global** en los extremos se transponen las conexiones como en §18.4 y luego se cubren los destinos directos por ventanas. Para la cota inferior en $r$ se usan los puentes de (SimN) como en §16.1, desde un número de orígenes suficiente para cubrir todos los destinos mediante ventanas de longitud $R_{l_b}$. En detalle, con duración $l_b$ se toma una partición de los destinos en ventanas de ese ancho y para cada una se usa como origen su centro desplazado en la dirección opuesta por $\lfloor c l_b\rfloor$. El árbol de (SimN) se aplica con ese radio, sin exigir $R_{l_b}$ entero. Se cumple $P\ge K R_{l_b}$ por la elección de $K_2$. Hay en ambos casos $O(1+N/R_{l_b})=O_{K_2}(2^{(j+b)\xi})$ ventanas. La razón entre el umbral solicitado y la escala $l_b^{1/p}$ es un múltiplo de $2^{(j+b)/(2p)}$. Tomando momentos suficientemente grandes, las excepciones de los dos controles en las ventanas y las $2^b$ losas suman $O_B(2^{-Bj})$. Los fallos de acceso superpolinómicos se absorben porque $l_b\ge (N/100)^{1/(4p)}$ y hay sólo una cantidad polinómica de ensayos en $N$.

Todo subintervalo es unión de a lo sumo dos losas diádicas completas por nivel y de dos restos, de longitud a lo sumo $2T_j^{1/(4p)}$ cada uno. Para la cota superior en los restos se prolonga verticalmente el tramo hasta los extremos de la última celda que lo contiene, sin perder premio, y se paga el centrado adicional. Para la inferior se usan los caminos verticales en los restos y se concatenan hacia atrás los de las otras losas, ya que el destino puede ser cualquiera. Estas comparaciones valen con extremos izquierdos o derechos en una época de marca, usando siempre un convenio de asignación de la marca a sólo uno de los dos tramos adyacentes. El costo $O(T_j^{1/(4p)})$ es $o(e_j)$ uniformemente en $j$, pues $e_j\ge c_\epsilon T_j^{1/p}$. Se suman las series geométricas en $b$ y se obtiene el control ordinario para todos los subintervalos y todas las pendientes solicitadas. Si hay una desviación en un tramo, se usa en él la pendiente $r\pm\lambda_j$ con el signo de la desviación y en las partes anterior y posterior la pendiente $r$. La pérdida determinista es al menos $\lambda_j r_j-C\lambda_j^2 T_j\ge d_0 \Lambda_j$ por (CU) al elegir $c_0$ pequeño. Esto prueba las dos afirmaciones.

### 19.2. Los sectores y la información de cada fallo

Trabajamos en historias estacionarias directas y reflejadas independientes, observadas al final en tiempo cero. Sólo se necesitará un horizonte pasado finito. Las alturas pueden anclarse al comienzo y las igualdades que siguen son invariantes por adición de constantes. Fijamos $\tau\in[1/3,2/3]$ y ponemos
$$
u_j=\tau T_j,\qquad s_j=(1-\tau)T_j,\qquad
u_{m+1}=s_{m+1}=0 .
$$
En la línea directa el tramo de índice $j$ es $[-s_j,-s_{j+1}]$, y en la reflejada es $[-u_j,-u_{j+1}]$. Se usa el mismo índice para dos intervalos de relojes distintos, no necesariamente simultáneos.

A cada lado se añaden familias auxiliares de relojes independientes para construir las réplicas y las máscaras. Todas esas familias se toman desde antes del comienzo de los intervalos utilizados. Para $j<m$, en el extremo posterior del tramo de índice $j$ los dos centros se eligen como los enteros
$$
o_j^h=o-\lfloor cT_{j+1}\rfloor+\lfloor c u_{j+1}\rfloor,\qquad
o_j^b=o+\lfloor c u_{j+1}\rfloor.
$$
Para $j=m$ se toman ambos iguales a $o$. A una distancia temporal $v$ hacia atrás desde ese extremo, el sector directo de $N$ sitios se centra en $o_j^h-cv$, y el reflejado en $o_j^b+cv$, siempre con extremo derecho excluido. Se usan también los sectores opuestos por traslación de $N$. Los centros así definidos están a distancia acotada por dos de $o-cs$ y $o+cu$ a tiempos $-s,-u$. Los cambios de redondeo al pasar de un tramo al siguiente no impiden contener los tubos de §18.4.

En el directo se forman dos sistemas de período $2N$ como en §18.3, uno copiando los relojes originales en el sector principal y otro copiándolos en el opuesto. Cada sistema se completa fuera de su sector con una familia auxiliar propia. Los dos sistemas son independientes entre sí y se acoplan al sistema original. En el reflejado se forman dos sistemas de período $2N$, copiando respectivamente en uno de los dos sectores los relojes originales de período $N$ y completando con familias auxiliares propias. Estos dos últimos sistemas no tienen que ser independientes entre sí. Cada sistema por separado conserva la ley de los relojes de su período, pues el recorte es determinista en tiempo.

**Definición ampliada del evento de fallo $E_j$.** Hacia atrás desde el extremo posterior del tramo de índice $j$, examinamos la duración **completa** $T_j$ en cada una de las dos historias, prolongando las reglas de sector de ese mismo tramo con los mismos centros $o_j^h,o_j^b$ y las mismas familias originales y auxiliares. Esto define sistemas sólo para comprobar el evento. En la parte del tiempo correspondiente al tramo de índice $j$ coinciden con los sistemas realmente usados. Fuera de ese tramo, los centros prolongados para comprobar $E_j$ no necesitan coincidir con los de otros tramos.

Pedimos en esas dos losas ampliadas los controles de §19.1 para los seis sistemas de relojes, contando los dos originales y los cuatro auxiliares acoplados. Para definir el evento se exigen las pruebas suficientes en las mallas diádicas finitas de §19.1. En cada celda se usan directamente los máximos y la existencia de los caminos en los relojes dados. Los acoplamientos para acotar las probabilidades de fallo de los puentes no intervienen en la definición del evento. También pedimos al comienzo de cada losa ampliada que la oscilación corregida del perfil ordinario de ese lado sea a lo sumo
$$
B_j^*=\epsilon H 2^{j/4}.
$$
Sea $E_j$ el fallo de alguna de esas peticiones. Por §19.1 y (GlobalN) para los perfiles ordinarios, $\mathbb P(E_j)\le C_B2^{-Bj}$ para todo $B$. Cuando $E_j$ no ocurre, la oscilación de cada perfil original en el comienzo del tramo real de índice $j$ es a lo sumo $B_j^*+2 e_j$. En efecto, del comienzo ampliado al verdadero se puede aplicar el control superior en todos los caminos y el inferior en cada destino, con el mismo centrado.

**Propiedad clave de la información.** Para $1\le k\le m$, el evento $E_{k-1}$ sólo usa la historia directa hasta $-s_k$ y la reflejada hasta $-u_k$, incluidas las familias auxiliares hasta esos instantes en cada lado. Es, por tanto, anterior a las dos evoluciones de la prueba que empieza en esos tiempos. Además, si ponemos $l=\lfloor c u_k\rfloor$, la ley conjunta de
$$
\big(\mathbf1_{E_{k-1}},\ (h_{i+l}(-s_k))_i,\ (b_{i+l}(-u_k))_i\big)
\quad\text{módulo constantes en los perfiles}
\tag{EntradaFija}
$$
no depende de $\tau$. Para verificarlo se trasladan por separado los dos extremos posteriores de las losas ampliadas a tiempo cero. Las historias de los dos lados son independientes y estacionarias en incrementos. Tras la traslación espacial por $l$, los centros utilizados en la prueba del evento son exactamente $o-\lfloor cT_k\rfloor$ y $o$, independientes de $\tau$. Las dos duraciones ampliadas son $T_{k-1}$ y los controles se piden para todos los subintervalos, sin referencia a la longitud que tendrá la parte usada. Se preserva el acoplamiento de cada familia auxiliar con su propio lado. Esto prueba (EntradaFija). Ampliar el evento sólo en su probabilidad, sin fijar su ley junto a las entradas, no serviría para integrar el corchete.

### 19.3. La prueba después del último fallo

Ponemos $E_{-1}$ igual al espacio completo. Particionamos según $E_m$ y los sucesos
$$
D_k=E_{k-1}\cap\bigcap_{j=k}^m E_j^c,
\qquad 0\le k\le m .
$$
Para cada $k$ ponemos $l=\lfloor c u_k\rfloor$. En todo el espacio muestral, antes de restringir a $D_k$, construimos desde $-s_k$ las dos réplicas directas con entrada común $h(-s_k)$, y desde $-u_k$ dos perfiles enmascarados con entrada $b(-u_k)$ en $I+l$ y $I+N+l$, respectivamente, y $-\infty$ fuera de esas ventanas. Los cuatro sistemas usan los relojes correspondientes ya definidos en los tramos de índices $j\ge k$.

En $D_k$ se cumplen las comparaciones de tubos de §18.4. Justificamos la afirmación porque no se dispone de errores exponenciales en la escala superior. La suma de los errores ordinarios en los tramos posteriores es $\sum_{j\ge k}e_j\le C_p\epsilon H2^{-k/(2p)}$. Si un camino tiene en algún tramo de índice $j\ge k$ una desviación mayor que $r_j$ en cualquier subtramo, su premio inclinado total está por debajo del centrado nominal más $3\sum_{j\ge k} e_j$ menos $d_0 \Lambda_j$. El costo $d_0\Lambda_j$ domina $10(B_k^*+2e_k+\sum_{j\ge k} e_j)$ eligiendo $\epsilon$ suficientemente pequeño, porque $\Lambda_j$ crece como $H 2^{3j/4}$ con factor positivo fijo. Cada destino admite un camino completo desde algún origen con premio no inferior al centrado menos $\sum_{j\ge k}e_j$, por concatenación hacia atrás de los caminos de §19.1. Dadas las oscilaciones de las entradas, ningún camino con tal desviación puede ganar en un perfil completo, sea el original o una réplica directa. Todo camino sin esas desviaciones permanece a distancia $\le\sum_j r_j<N/100$ de la característica trazada desde su destino.

Así las alturas de las réplicas directas en $A,B$ y en sus predecesores coinciden con las originales en el sector respectivo, por realización en los mismos relojes. En la línea reflejada, en $J$ y $J+N$ los valores de las respectivas máscaras coinciden con los completos, pues los óptimos parten del interior de $I+l$ e $I+N+l$. En $A$ y $B$ los valores enmascarados no superan a los completos, y fuera de la ventana $A$ o $B$ de cada máscara los valores sólo se alcanzan mediante una desviación, pues $N/8+N/100+2<N/4$ para $N$ grande. Tales caminos pierden al menos $d_0\Lambda_k$ frente al centrado, salvo los errores ordinarios. Esta pérdida sigue dominando la oscilación de la entrada reflejada y la del perfil directo final de la réplica. Para esta última se suma a la oscilación de entrada a lo sumo $2\sum_{j\ge k}e_j$ por los controles de §19.1. Por tanto el máximo que recorta el contacto en la máscara no supera el de la ventana $A$ o $B$ correspondiente.

Denotemos por $P_i^{(k)}$ el contacto del sitio $i\in J$ calculado en la primera réplica y su perfil enmascarado, y por $P_{i+N}^{(k)}$ el de la segunda. En los dos casos el máximo se toma sobre todo el período de $2N$. Acabamos de ver que en $D_k$
$$
p_i^A\le P_i^{(k)},\qquad p_{i+N}^B\le P_{i+N}^{(k)} .
$$
Como son no negativos, resulta
$$
\mathbb E\Big[\mathbf1_{D_k}\sum_{i\in J}p_i^A p_{i+N}^B\Big]
\le
\mathbb E\Big[\mathbf1_{E_{k-1}}\sum_{i\in J} P_i^{(k)}P_{i+N}^{(k)}\Big].
\tag{Retener}
$$
Se retira el condicionamiento en todos los éxitos futuros **antes** de usar la independencia de las réplicas.

### 19.4. Integración y suma de escalas

En la derecha de (Retener), dadas las entradas, sus pasados y las dos máscaras evolucionadas hasta cero, se pueden promediar los ruidos directos de las dos réplicas independientemente. El evento $E_{k-1}$ es medible en la información inicial. Por $2xy\le x^2+y^2$ el resultado queda acotado por la semisuma de dos expresiones de la forma
$$
\mathbb E\Big[\mathbf1_{E_{k-1}}\sum_i g_i(u_k)^2\Big],
$$
con horizonte $T_k$, una entrada directa $h(-s_k)$ y la respectiva máscara inicial recortada en $I+l$ o $I+N+l$. La suma ya se extendió a los $2N$ sitios. Tras trasladar por $l$ las dos entradas, su ley junto al indicador inicial es la fija de (EntradaFija), con soporte de la máscara $I$ o $I+N$. Las marcas posteriores de cada una de las dos evoluciones traspuestas tienen la ley de los $2N$ relojes independientes, condicionalmente en esos datos iniciales. No se requiere la ley conjunta de ambas evoluciones para esta cota. Para $k=0$ se usa la misma afirmación sin evento inicial, por estacionariedad.

Sumamos primero los mayorantes para los distintos $k$. A la izquierda queda una esperanza que no depende de $\tau$ porque se usó la partición completa, incluyendo $E_m$. Integramos ahora los mayorantes de ley fija en $1/3\le\tau\le2/3$. No se seleccionan realizaciones ni un último fallo simultáneamente para todos los parámetros. Cada una de estas últimas expresiones se integra mediante el cambio $u=\tau T_k$ y (CorPeso), con costo
$$
C_q T_k^{2/p-1}\mathbb P(E_{k-1})^{1-2/q}.
$$
Se puede extender la integral de la derecha a todo $0\le u\le T_k$ por no negatividad. La cota de probabilidad $C_B2^{-B(k-1)}$ hace sumable esta serie en $k$ a costo total $C T^{2/p-1}$, eligiendo $B$ suficientemente grande en función de $p,q$. El término del evento $E_m$ de la partición se paga con $C N\mathbb P(E_m)^{1/2}$ por (MomN) y Cauchy–Schwarz, ya que $p_i^A\le f(\eta_i)$. Es menor que cualquier potencia inversa de $N$ eligiendo $B$ grande pues $2^m\asymp N^{1/\xi-1}$. La suma de las izquierdas de (Retener) más el término de $E_m$ es la cantidad buscada, independiente de $\tau$. Queda la cota $C T^{2/p-1}=C' N^{-2(p-2)/(p+1)}$, que prueba (InteriorExacto).

## 20. Un mayorante de las coincidencias con segunda diferencia controlada

Retomamos $Q_J(t)$ de §18.5, ahora para todo $t\in\mathbb R$. En las hipótesis de §19, sean $T=(N/K_2)^{2p/(p+1)}$ y $H=N^{2/(p+1)}$. Hay una función determinista no negativa $R_N(t)$ construida abajo con las siguientes propiedades. Para cada $B>0$,
$$
\boxed{\begin{aligned}
\mathbb E Q_J(t)&\le R_N(t)+C_B N^{-B},\\
\sup_{t\in\mathbb R}R_N(t)&\le C H/T,\qquad
I_N:=\int_{\mathbb R}R_N(t)\,dt\le C H^2/T,\\
|2R_N(t)-R_N(t+l)-R_N(t-l)|&\le C |l|/T\qquad(t,l\in\mathbb R).
\end{aligned}}
\tag{SegundaDif}
$$
El control puntual resulta también de las dos últimas estimaciones. Separadamente, para cualquier valor de $I_N$,
$$
\boxed{\displaystyle
\sup_t\mathbb E Q_J(t)
\le C\sqrt{I_N/T}+C_B N^{-B}.}
\tag{AreaPico}
$$
La estimación de la segunda diferencia es para el **mayorante**, no para la cantidad que se acota. La construcción usa dos probabilidades de atravesar un umbral bajo relojes independientes, siguiendo la representación por indicadores de [objetivo.md](objetivo.md) §9, y el corte en losas de §19.

### 20.1. Corchete de una indicadora

Con la máscara $w$ y el perfil $h$ de §18.2 y horizonte $T_k$, escribimos para cada umbral real $z$
$$
\psi_i(u,z)=\mathbb P_{\rm nuevo}\{F(h(T_k-u),w(u))\le z
<1+\max(h_i(T_k-u),h_{i-1}(T_k-u))+w_i(u)\}.
$$
Puede elegirse la convención $[F,q_i)$ para los intervalos porque sólo se integrarán en Lebesgue. La dinámica de $h$ nueva se promedia desde el perfil de entrada y $w(u)$ es el resultado de las marcas traspuestas reveladas hasta $u$. Entonces $\int\psi_i(u,z)\,dz=g_i(u)$ por Tonelli. Además, $\psi_i(u-,z)$ es el salto en una marca de $i$ de la martingala de Doob de $\mathbf1_{\{F(h(0),w(T_k))>z\}}$. En efecto se aplica exactamente la transposición de §18.2 al indicador creciente del máximo.

Denotamos por $Y,Y'$ dos copias condicionalmente independientes de $F(h(T_k),w(0))$ dadas las entradas y su información inicial. Para un suceso $D_*$ de dicha información y $\Delta_l f(z)=f(z+l)-f(z)$,
$$
\begin{aligned}
\int_0^{T_k}\mathbb E\Big[\mathbf1_{D_*}\sum_i
\int_{\mathbb R}\psi_i(u,z)^2 dz\Big]du
&=\frac12\mathbb E[\mathbf1_{D_*}|Y-Y'|],\\
\int_0^{T_k}\mathbb E\Big[\mathbf1_{D_*}\sum_i
\int_{\mathbb R}(\Delta_l\psi_i(u,z))^2 dz\Big]du
&=\mathbb E[\mathbf1_{D_*}\min(|l|,|Y-Y'|)].
\end{aligned}
\tag{UmbralN}
$$
Para comprobarlo se aplica la isometría de (CorMascara) con el indicador y con la diferencia de dos indicadores. Cada varianza condicional es la mitad del cuadrado medio de la diferencia de dos copias. La diferencia de las dos indicadoras terminales como función de $z$ es, salvo signo, el indicador de un intervalo de longitud $|Y-Y'|$. Su cuadrado tiene integral $|Y-Y'|$, y el de su diferencia trasladada tiene integral igual a la longitud de la diferencia simétrica, $2\min(|l|,|Y-Y'|)$. Todas las integraciones de cuadrados se justifican por Tonelli. Por (OrdenMascara) y Hölder la primera media de la derecha es a lo sumo $C T_k^{1/p}\mathbb P(D_*)^{1-1/q}$, para un $2<q<p$ fijo. Para la segunda basta $|l|\mathbb P(D_*)$.

### 20.2. Construcción y control de $R_N$

Usamos la partición de §19.3 para cada $\tau\in[1/3,2/3]$. En el suceso $D_k$ allí definido los dos intervalos de contacto en $J,J+N$ están incluidos en los correspondientes intervalos de las réplicas con sus máscaras. En efecto se conserva el valor de cada candidato y sólo disminuye el máximo que lo recorta. Por tanto se preserva la dominación después de trasladar el segundo intervalo por cualquier $t$. En la suma de intersecciones, se mantiene $\mathbf1_{E_{k-1}}$ y se quitan los futuros éxitos como en (Retener).

Para precisar el mayorante podemos poner las dos entradas del índice $k$ en tiempo cero, tras las traslaciones de (EntradaFija). Se anclan las alturas en cero **una vez por línea**, conservando entre las dos máscaras derivadas de $b$ la misma constante. Cada una progresa con el sistema de marcas traspuestas correspondiente de §19.2. Para $u=u_k=\tau T_k$ denotamos por $\psi_i^1(u,z),\psi_i^2(u,z)$ las probabilidades anteriores en las dos pruebas. Los índices de ambas pruebas se trasladan por el mismo entero $\lfloor c u_k\rfloor$. Reemplazar cada perfil inicial por otro que difiere en una constante, con la misma constante en las dos ramas, sólo traslada la variable $z$ de integración. Las dos entradas recortadas no se recentran por separado.

Tras promediar en los ruidos directos independientes y ampliar la suma de sitios a todos los residuos, obtenemos el mayorante
$$
R_N(t)=3\sum_{k=0}^m\frac1{T_k}
\int_{T_k/3}^{2T_k/3}\mathbb E
\left[\mathbf1_{E_{k-1}}\sum_{i=1}^{2N}
\int_{\mathbb R}\psi_i^1(u,z)\psi_{i+N}^2(u,z-t)\,dz\right]du .
\tag{SobreN}
$$
Se entiende el experimento del índice $k$ con $\tau=u/T_k$ en cada integrando. La distribución conjunta de las marcas de las **dos** máscaras puede depender de $u$ por el recorte móvil. Su ley marginal en cada máscara, dados los datos iniciales, es la de los relojes independientes de período $2N$, y la ley inicial es fija por (EntradaFija). Este hecho es suficiente al acotar los productos por semisuma de cuadrados. El factor tres normaliza la longitud del intervalo de $\tau$. El error de $E_m$ es uniforme en $t$, ya que la longitud de una intersección siempre es a lo sumo la longitud de uno de los intervalos. Se aplica (MomN) como en §19.4. Con ello queda demostrada la primera afirmación de (SegundaDif).

Para acotar el área se observa que integrar en $t$ el producto de las dos funciones, ya integrado en $z$, da $g_i^1(u)g_{i+N}^2(u)$. Por (CorPeso), al acotar el producto por semisuma de cuadrados se obtiene el mayorante
$$
C\sum_{k=0}^m T_k^{2/p-1}\mathbb P(E_{k-1})^{1-2/q}\le C T^{2/p-1}.
$$
Para la cota en un $t$ fijo, usamos la primera línea de (UmbralN) después de la misma desigualdad y del cambio de variable en $z$. Se obtiene
$$
C\sum_{k=0}^m T_k^{1/p-1}\mathbb P(E_{k-1})^{1-1/q}\le C T^{1/p-1}.
$$
Para la segunda diferencia usamos la identidad
$$
\begin{aligned}
&\int f(z)[2g(z-t)-g(z-t-l)-g(z-t+l)]\,dz\\
&\hspace{15mm}=\int (\Delta_l f)(z)(\Delta_l g)(z-t)\,dz .
\end{aligned}
$$
Se verifica expandiendo y trasladando $z$. Acotamos el módulo por la semisuma de los dos cuadrados integrados. Por la segunda línea de (UmbralN), el costo total es
$$
C\sum_{k=0}^m |l|T_k^{-1}\mathbb P(E_{k-1})\le C|l|/T .
$$
Las tres series son sumables por el decaimiento de §19.2 y $T^{1/p}\asymp H$. Esto demuestra (SegundaDif).

### 20.3. Una condición suficiente en términos del área del mayorante

Integrando la estimación de segunda diferencia en $l\in[0,L]$ con $L>0$, se obtiene
$$
R_N(t)\le\frac1{2L}\int_{t-L}^{t+L}R_N(u)\,du+C L/T
\le I_N/(2L)+C L/T.
$$
Con $L=\sqrt{T I_N}$ resulta (AreaPico). Para $I_N=0$ se toma $L\downarrow0$. Por (Doble), la simetría cíclica y $M_A,M_B$ menores o iguales que el máximo global, se deduce
$$
0\le v_{2N}(r)-v_N(r)\le C\sqrt{I_N/T}+C_B N^{-B}.
\tag{VelArea}
$$
Así cualquier **mejora de potencia en $I_N$** produce una mejora de potencia en la estimación de velocidad hasta la escala crítica. Concretamente, si en cada compacto para todos los períodos grandes y toda pendiente se probara $I_N\le C N^{-s}$ con $s>2(p-2)/(p+1)$, entonces
$$
\beta'=\min\{1,p/(p+1)+s/2\}>2(p-1)/(p+1)
$$
para $p<3$, y se tendría $v-v_N=O(N^{-\beta'})$ sumando sobre los múltiplos diádicos de cualquier $N$. Por (Anillo) esto da presión a potencia $p'=(2+\beta')/(2-\beta')$ y distancia a exponente $2/\beta'$. Para $p=3$ no se busca mejora más allá de uno en la velocidad.

Como ejemplo condicional, la potencia $s=1/2$ daría $p'>p$ para todo $p<3$. Si se dispusiera de esa condición para cada potencia admisible, las iteraciones se acercarían a tres. Para concluir el extremo faltarían cotas uniformes de las constantes en toda la iteración. En esta nota sólo se probó $s=2(p-2)/(p+1)$, que vuelve a la potencia de partida. No se ha reemplazado el área del mayorante por la del observable original. Las probabilidades de las dos ramas de (SobreN) conservan dependencia a través de las entradas y de parte de los relojes traspuestos. La semisuma de cuadrados no aprovecha que los dos contactos deben ocurrir en el mismo residuo del período corto.

## 21. Mayorante por covarianzas de máximos terminales

Se puede formular la condición pendiente de §20 sin productos de probabilidades integrados en el tiempo. En cada nivel de §19 se obtiene una versión del experimento de [objetivo.md](objetivo.md) §9, con máscaras en el período largo y tiempo de orden de relajación o una fracción diádica de él. No se agrega una condición de independencia entre los sectores de entrada.

### 21.1. Una elección del acoplamiento de las máscaras

En §19.2 formemos un único sistema de relojes traspuestos de período $2N$, copiando en el sector principal los relojes ordinarios de período $N$ y completando fuera de él con una familia auxiliar. Tomemos el sistema para la segunda máscara exactamente igual al primero trasladado por $N$. Es una elección igualmente válida. En el sector opuesto coincide con los relojes de la línea ordinaria, porque allí se repite el mismo reloj módulo $N$. Fuera de su sector se utiliza la traslación de la familia auxiliar, independiente de la línea ordinaria. Para definir los fallos en las losas ampliadas se toma la misma regla de traslación. Los argumentos de §19 requieren independencia entre las dos réplicas **directas**, y sólo las leyes marginales correctas y el acoplamiento de sectores en las máscaras. En particular la nueva elección conserva (EntradaFija). En lo que sigue se usa esta elección también en (SobreN).

Fijemos $k$. Tomamos la ley de entrada de (EntradaFija) después de rotar y de anclar con una constante común por línea, con $D_*=E_{k-1}$. Para $k=0$ es la ley ordinaria y $D_*$ es el espacio completo. Escribamos $h,b$ para los perfiles de entrada. Sea $w_i=b_i$ en $I$ y $-\infty$ fuera, con torsión $2Nr$ en período $2N$. Definimos también $\widetilde h_i=h_{i+N}+Nr$. Empezamos dos evoluciones traspuestas $w^1,w^2$ desde $w$ de duración $T_k$, independientes entre sí y de toda la información inicial $\mathcal G_k$. Pongamos
$$
U_k=F(h,w^1(T_k)),\qquad
V_k=F(\widetilde h,w^1(T_k)),\qquad
V_k'=F(\widetilde h,w^2(T_k)).
$$
En efecto la segunda máscara de §19, trasladada a los índices de la primera, tenía un valor adicional $Nr$ en cada sitio finito y usaba los mismos relojes. Dicho valor se conserva en la evolución y se incorpora a $\widetilde h$. La máscara $w^2$ sólo sirve para expresar la ley condicional independiente al final.

Definimos
$$
\begin{aligned}
D_k^*(t)&=\mathbb E\left[\max(U_k,V_k'+t)-\max(U_k,V_k+t)\mid\mathcal G_k\right],\\
\widehat R_N(t)&=3\sum_{k=0}^m T_k^{-1}\mathbb E[\mathbf1_{E_{k-1}}D_k^*(t)].
\end{aligned}
$$
Aquí no se aleatoriza la longitud de los experimentos, y cada uno usa su propia ley inicial ampliada.

### 21.2. Identidad de corchete cruzado

Para cada $u$ fijo de (SobreN), después de trasladar los índices por $l$ y la segunda máscara también por $N$, el par de campos en el integrando tiene la ley de las dos respuestas a la **misma** marca insertada en la evolución de $w^1$ a tiempo $u$. La primera usa $h$ y la segunda $\widetilde h$. En efecto, dadas las entradas, los relojes de la primera máscara son Poisson independientes en los $2N$ residuos, y el desplazamiento de la segunda respecto de la primera es fijo, aunque hayan variado los centros de los sectores usados para el acoplamiento. Por (EntradaFija) este par y el suceso inicial se pueden evaluar en la ley fija del §21.1 para todo $u$ de integración.

La covarianza condicional de $\mathbf1_{\{U_k>z\}}$ y $\mathbf1_{\{V_k>z-t\}}$ es el valor esperado condicional del corchete cruzado de sus martingalas de Doob, por polarización de la isometría de §20.1. El integrando de este corchete es la suma de los productos de las dos respuestas a las inserciones del mismo sitio. Es no negativo. Al integrar en $z$ obtenemos precisamente $D_k^*(t)$ por el argumento de (DosMax). Se puede integrar por Tonelli después de expresar la covarianza por los productos no negativos. Al ampliar la integración temporal de $[T_k/3,2T_k/3]$ a $[0,T_k]$ resulta
$$
\boxed{\begin{aligned}
R_N(t)&\le\widehat R_N(t),\\
\widehat I_N:=\int_{\mathbb R}\widehat R_N(t)\,dt
&=3\sum_{k=0}^m T_k^{-1}\mathbb E\left[
\mathbf1_{E_{k-1}}\operatorname{Cov}(U_k,V_k\mid\mathcal G_k)
\right].
\end{aligned}}
\tag{CovArea}
$$
Se usó por segunda vez (DosMax) para el área, o equivalentemente se integraron por separado las dos respuestas en el umbral antes de polarizar (CorMascara).

La función $D_k^*$ es no negativa y de Lipschitz uno. Para la segunda afirmación basta observar que ambos máximos, al aumentar $t$ en $l>0$, aumentan entre cero y $l$. Por tanto $\widehat R_N$ es de Lipschitz $C/T$ por la suma $\sum_k T_k^{-1}\mathbb P(E_{k-1})\le C/T$. La misma argumentación que en §20, o la comparación $I_N\le\widehat I_N$, da
$$
v_{2N}-v_N\le C\sqrt{\widehat I_N/T}+C_B N^{-B}.
$$
También $\widehat I_N\le C H^2/T$ por (CorPeso) y Cauchy–Schwarz entre los dos corchetes. La dificultad es ahora ganar en la covarianza frente a las dos varianzas. Una condición **no demostrada** suficiente para el extremo sería $\widehat I_N\le C T/N^2$ uniformemente en los datos de (DosSitios). El peso del último fallo no puede separarse de la covarianza por independencia, porque depende de los perfiles iniciales.

## 22. Promedio sobre traslaciones de los relojes en varias losas

**Resultado parcial bajo (CU).** En el criterio de [cruces.md](cruces.md) basta controlar la covarianza condicional de dos máximos después de promediar cada uno sobre traslaciones independientes de los relojes en un número fijo arbitrario de losas. Los pesos de la máscara pueden mantenerse exactamente como en esa nota. No se requiere que sean regulares en el borde ni se incluyen eventos de selección en la covarianza. En §23 distinguimos esta proyección de la que permite una rotación en cada época de marca.

### 22.1. Definición y positividad

En el experimento de [cruces.md](cruces.md) §1 escribimos $P=2N$, $S_d h=(h_{i+d}+rd)_i$,
$$
h^1=h,\qquad h^2=S_N h,\qquad
U=F(X_\Omega^1(T),w),\qquad V=F(X_\Omega^2(T),w).
$$
Aquí $\Omega$ son los relojes directos de período $P$ comunes a las dos evoluciones $X^a$ desde $h^a$. Se mantienen fijos $h$ y la máscara $w$ al promediar sobre relojes. La información inicial es $\mathcal G=\sigma(h,a)$ con $a$ el perfil reflejado de entrada. En esta sección no se necesita independencia entre $h^1,h^2$. Usamos exactamente la relación por desplazamiento escrita arriba.

Dividamos $[0,T]$ de modo determinista en $n$ intervalos consecutivos. Sea $\mathbf d=(d_1,\dots,d_n)\in(\mathbb Z/P)^n$. En la losa $j$, $R_{\mathbf d}\Omega$ traslada cada marca del sitio $i$ al sitio $i-d_j$. Para un funcional $Y$ escribimos
$$
Y_{\mathbf d}=Y(R_{\mathbf d}\Omega),\qquad
\Pi Y=P^{-n}\sum_{\mathbf d}Y_{\mathbf d}.
$$
El particionado puede variar con $N,r,T$. Las variables de entrada no se trasladan. Se tienen
$$
\begin{aligned}
C(\mathbf d)&=\mathbb E\operatorname{Cov}(U,V_{\mathbf d}\mid\mathcal G)\ge0,\\
\overline C_n&=\mathbb E\operatorname{Cov}(\Pi U,\Pi V\mid\mathcal G)
=P^{-n}\sum_{\mathbf d}C(\mathbf d).
\end{aligned}
\tag{Proy}
$$
En efecto cada $R_{\mathbf d}$ preserva la ley condicional de los relojes. Al desarrollar la doble suma en la segunda identidad se puede restar el desplazamiento de la primera rama en ambas. Para la primera desigualdad, en las martingalas condicionales de Doob de los dos máximos respecto de los relojes comunes cada salto de inserción es no negativo. Agregar una marca aumenta coordenada a coordenada el perfil y las actualizaciones posteriores preservan el orden. La traslación en cada losa sólo cambia el nombre de la marca en la segunda martingala. El cálculo por polarización y compensación de §18.2 es válido entre los extremos deterministas del particionado y no hay saltos en esos extremos casi seguramente. Todo esto vale a entradas fijas, por lo que se puede multiplicar por cualquier indicador inicial antes de integrar.

### 22.2. Módulo espacial sobre los récords

Suponemos que falla la cota de presión de potencia $p$, $2<p\le3$, y usamos la sucesión de [cruces.md](cruces.md) §§2–5, con sus $t,H,r=\rho,N,T$. En particular
$$
N\asymp\sqrt{tH},\qquad T\asymp t,\qquad
H=o(\sqrt t),\qquad T=o(N^{2p/(p+1)}).
$$
Son importantes tanto las cotas de los puentes de esa nota a duraciones que son fracciones fijas de $t$ como la selección de un índice acotado al final. Escribimos $\xi=(p+1)/(2p)$, $\nu=1/\xi$. Para toda $0<\lambda<(\nu-1)/p$ mostramos en la ley directa ordinaria
$$
\boxed{\displaystyle
\limsup_{\rm récord}\ H^{-1}
\left\|\max_{|d|\le\delta N}\|S_d h-h\|_\infty\right\|_2
\le C_\lambda\delta^\lambda\qquad(0<\delta\le1).}
\tag{ModuloR}
$$
La norma uniforme interior recorre todo el período. El límite en el récord se toma para cada $\delta$ fijo. Sin uniformidad a potencia $p$ no se puede aplicar directamente (GiroQ) con esa potencia.

**Prueba.** Pongamos $u_i(s)=h_i(s)+ri$ y $c=v'(r)$. Basta $\delta$ pequeño. Para $\delta^\lambda\le x\le1$ fijamos $0<\epsilon<\nu-1-p\lambda$ y tomamos
$$
L=t\delta^\nu,\qquad S=t\delta^\epsilon x^p,\qquad z=Hx .
$$
Para cada $\delta$ fijo y suficientemente avanzado el récord, uniformemente en ese intervalo de $x$, se tiene $B_w=H(w/t)^{1/p}$ y $R_w=\sqrt{tH}(w/t)^\xi$ para $L\le w\le S$. En efecto la rama $\sqrt w$ de (Escala) deja de ser activa por $H=o(\sqrt t)$. También $P\ge K R_S$ y $S\le T_0$ de [cruces.md](cruces.md) §3 por la elección de $\delta$ pequeño. En particular $R_L\asymp\delta N$ y $B_S= z\delta^{\epsilon/p}$.

Sea $A$ una ventana de a lo sumo $4\delta N+4$ sitios consecutivos. En la malla $s=jL$, $0\le j\le J=\lfloor S/L\rfloor$, trasladamos $A$ por $\lfloor cs\rfloor$ y consideramos
$$
U_s=\min_{i\in A+\lfloor cs\rfloor}u_i(s)-s v_P(r),\qquad
V_s=\max_{i\in A+\lfloor cs\rfloor}u_i(s)-s v_P(r).
$$
La ley de $V_s-U_s$ es independiente de $s$ y $\mathbb E U_s=\mathbb E U_0$ por estacionariedad de los gradientes, simetría cíclica y crecimiento medio de cada altura. Para cada conexión $s<s'$ en la malla el ganador de $V_s$ puede alcanzar **todos** los destinos de la ventana de $U_{s'}$ con las garantías simultáneas de [cruces.md](cruces.md) §3. La tolerancia espacial desde el ganador es $\le4\delta N+6=O(R_{s'-s})$, y la elección del ganador sólo depende del pasado. Así, usando $v_P\le v$, para todo $Q>1$ fijo
$$
\mathbb E(V_s-U_{s'}-z/4)^+
\le C_Q z\delta^{\epsilon Q/p}+o_{\rm récord}(z).
$$
La parte válida fuera del fallo usa el momento $Q$ del déficit a escala $B_S$. En el fallo el camino vertical da $V_s-U_{s'}\le\operatorname{osc}u(s)+(s'-s)v_P$. Se aplican (Rango) y la cota condicional de fallo menor que cualquier potencia inversa de $L$, con $\delta$ fijo. El término pequeño es uniforme en $x$ a $\delta$ fijo.

Hay $O(\delta^{-2\nu})$ conexiones posibles. Sea $R_*$ la suma de todos esos excesos, con $Q$ tal que $\epsilon Q/p>2\nu$. Por tanto $\limsup_{\rm récord}\mathbb E R_*/z\le C$ uniformemente para $x$ en el intervalo elegido. Retenemos las posiciones interiores con $V_s-U_s>z$ y llamamos $k$ a su número. Al telescopar desde $U_0$ hasta $U_{JL}$, usando $V_0\ge U_0$ para la primera conexión, se obtiene
$$
U_{JL}-U_0\ge kz-(k+1)z/4-R_*.
$$
Resulta $\limsup_{\rm récord}\mathbb E k\le C$. Como $J-1\asymp \delta^{\epsilon-\nu}x^p$ para $\delta$ pequeño, la probabilidad de oscilación mayor que $z$ en $A$ es a lo sumo $C\delta^{\nu-\epsilon}x^{-p}$ en el límite superior.

Se cubren todos los pares a distancia $\le\delta N$ con $O(1/\delta)$ ventanas de ese tamaño, tomando por ejemplo una partición en tramos de $\lceil\delta N\rceil$ sitios y ampliando cada tramo por ambos lados. Para $Z=H^{-1}\max_{|d|\le\delta N}\|S_d h-h\|_\infty$ obtenemos
$$
\limsup_{\rm récord}\mathbb P(Z>x)\le C\delta^{\nu-1-\epsilon} x^{-p},
\qquad \delta^\lambda\le x\le1 .
$$
En el segundo momento se paga $\delta^{2\lambda}$ hasta $\delta^\lambda$, y entre $\delta^\lambda$ y uno a lo sumo $C\delta^{\nu-1-\epsilon+(2-p)\lambda}\le C\delta^{2\lambda}$ por integración. La cola sobre uno cuesta a lo sumo $C_Q\delta^{(\nu-1-\epsilon)(1-2/Q)}$ por Hölder y (Rango), que admite $Q$ arbitrariamente alto. Esto prueba (ModuloR).

### 22.3. Consecuencia de la conjugación por traslaciones

En una losa cuya evolución directa es $\Phi$, la evolución de los relojes trasladados por $R_d$ es $S_d\Phi S_{-d}$. Las actualizaciones no expanden la distancia uniforme. Para toda entrada $y$ se tiene por tanto
$$
\|S_d\Phi S_{-d}y-\Phi y\|_\infty
\le\|S_{-d}y-y\|_\infty+\|S_d\Phi y-\Phi y\|_\infty .
\tag{Conj}
$$
Las losas posteriores y $F(\cdot,w)$ tampoco expanden esa distancia. Para pasar de $V$ a $V_{\mathbf d}$ cambiamos una losa por vez. En cada comparación, la entrada y la salida de la losa sin cambiar tienen gradientes con ley ordinaria estacionaria **sin condicionar**. Esto sigue porque todas las traslaciones ya aplicadas son deterministas y la entrada original $S_Nh$ tiene esa ley en gradientes. En particular no se rota la máscara ni se estima su oscilación.

En la sucesión de §22.2 el predictor de [cruces.md](cruces.md) §3 da $\|U-\mathbb E(U\mid\mathcal G)\|_2\le C H$. De (ModuloR), (Conj) y Cauchy–Schwarz resulta, escribiendo $|d|_P$ para la distancia al cero en el ciclo,
$$
\limsup_{\rm récord}\,
\sup_{\max_j|d_j|_P\le\delta N}
\frac{|C(\mathbf d)-C(\mathbf0)|}{H^2}
\le C_\lambda n\delta^\lambda .
\tag{FaseR}
$$
Las constantes son uniformes en los extremos deterministas de las $n$ losas. La prueba sólo usa la norma de $V_{\mathbf d}-V$ para cada vector determinista. No se ha acotado la norma del máximo sobre todas las elecciones de fases dependientes de los relojes.

### 22.4. Mejor dependencia en el número de losas

Para transmitir una cota inferior conviene promediar localmente antes de usar la positividad. Sea $Q_j$ el promedio de traslaciones en la losa $j$ por las fases $0,\dots,\lfloor\delta N\rfloor$ y sea $K_j=Q_j^*Q_j$ en el espacio de norma dos del experimento. Son operadores que dejan fijas las entradas. Los $K_j$ son contracciones autoadjuntas positivas y conmutan, pues las rotaciones en distintas losas conmutan. Sea $K_*=\prod_j K_j$. Se cumple
$$
0\le 1-K_*\le \sum_j(1-K_j)
$$
en el orden de formas cuadráticas. Basta telescopar el producto y usar que los factores previos conmutan con $1-K_j$ y son contracciones positivas. Para $Z=U$ o $V$,
$$
\langle Z,(1-K_j)Z\rangle
=\frac12\mathbb E_{d,d'}\|Z_{d\mathbf e_j}-Z_{d'\mathbf e_j}\|_2^2
$$
con $d,d'$ uniformes independientes en el intervalo indicado y $\mathbf e_j$ el vector coordenado. Por (Conj) y (ModuloR) el límite superior de este término dividido por $H^2$ es a lo sumo $C_\lambda\delta^{2\lambda}$. La misma identidad vale al centrar respecto de $\mathcal G$. Escribiendo $\mathbf d,\mathbf d'$ para vectores de esas fases independientes, Cauchy–Schwarz para $1-K_*$ da
$$
\limsup_{\rm récord}\,
H^{-2}\left|C(\mathbf0)-\mathbb E_{\mathbf d,\mathbf d'}C(\mathbf d-\mathbf d')\right|
\le C_\lambda n\delta^{2\lambda}.
$$
Por (Cov) y (Cruce) de [cruces.md](cruces.md) $C(\mathbf0)\ge c_* H^2$ a lo largo de la sucesión, reduciendo $c_*>0$ si hace falta. Tomemos $\delta=(a/n)^{1/(2\lambda)}$ con $0<a<1$ fijo suficientemente pequeño. Cada valor de $\mathbf d-\mathbf d'$ tiene probabilidad a lo sumo $(\lfloor\delta N\rfloor+1)^{-n}$. Por la positividad en (Proy), $\overline C_n\ge(\delta/2)^n\mathbb E_{\mathbf d,\mathbf d'}C(\mathbf d-\mathbf d')$. Resulta, para cada entero fijo $n\ge1$,
$$
\boxed{\displaystyle
\liminf_{\rm récord}\frac{T^2}{N^4}\overline C_n
\ge c_0\left[\frac12\left(\frac a n\right)^{1/(2\lambda)}\right]^n >0 .}
\tag{Fases}
$$
Aquí $c_0,a$ son independientes de $n$ y se usa $N^2/T\asymp H$. Una misma sucesión de récords sirve para todos los $n$ fijos.

**Criterio.** Por consiguiente bastaría demostrar para algún $n$ fijo y alguna elección determinista de las losas que $\overline C_n=o(N^4/T^2)$ en las sucesiones de la ventana de (Cruce) con $T^3\mathcal S/N^4$ acotado superior e inferiormente por constantes positivas. Para $p=3$ esto implicaría (Objetivo) por §4. La necesidad del decaimiento, si ya vale la potencia $p$ localmente, sigue de (TiempoMascara) y la contracción condicional de $\Pi$ en norma dos. En efecto $\overline C_n\le C T^{2/p}$ y $T^{2+2/p}/N^4\to0$. La cota inferior (Fases) no es uniforme en $n$.

## 23. Qué elimina la proyección por fases

**Resultado demostrado bajo (CU).** Para períodos $P=2N$ y pendiente en un compacto interior, la covarianza condicional del §22 tras proyectar sobre una fase independiente por época de marca satisface
$$
\boxed{\displaystyle
\frac{T}{P}\ \le\
\overline C_\infty:=\mathbb E\operatorname{Cov}
\big(\mathbb E[U\mid\mathcal G,K],\mathbb E[V\mid\mathcal G,K]\mid\mathcal G\big)
\ \le\ C(1+T/P),}
\tag{Cuenta}
$$
donde $K$ es la cantidad total de marcas en la losa de duración $T$. Esto vale para cualquier máscara fija admisible o aleatoria independiente del perfil directo y de los relojes posteriores, incluyendo $-\infty$ fuera de su soporte. En la ventana de (Cruce) con $2<p\le3$ la cota es $o(N^4/T^2)$. En efecto $(1+T/P)T^2/N^4\to0$ incluso para $T=O(N^{3/2})$. El paso entre una fase por marca y un número fijo de fases queda abierto.

### 23.1. Coordenadas que se promedian

Dados $K$ y los tiempos, los nombres $I_1,\dots,I_K$ de las marcas en orden temporal son uniformes independientes en $\mathbb Z/P$. Si $K\ge1$, el cambio de coordenadas a
$$
I_1,\quad D_j=I_j-I_{j-1}\pmod P,\quad 2\le j\le K
$$
es biyectivo. Las nuevas coordenadas son también uniformes independientes. Para el particionado del §22, la proyección $\Pi$ es exactamente la esperanza condicional que conserva, además de $\mathcal G$ y los tiempos, sólo los $D_j$ de pares consecutivos de la **misma losa**. En efecto el nombre de la primera marca en cada losa no vacía se vuelve uniforme independiente y los sucesivos se obtienen sumando esas diferencias. Es equivalente a borrar $I_1$ y las diferencias entre losas no vacías consecutivas. Para $K=0$ no hay coordenadas que promediar. En el máximo basta conservar los conteos por losa en lugar de todos los tiempos pues las actualizaciones sólo usan el orden.

En particular, a $P,T$ fijos, si la longitud máxima de las losas tiende a cero, casi seguramente llega un momento en que cada losa tiene a lo sumo una marca. El promedio de $U$ coincide entonces con $\mathbb E[U\mid\mathcal G,K]$, y análogamente para $V$. La convergencia vale en norma dos porque el máximo se acota después de restar su valor inicial por el rango corregido de la entrada más $(1+r^+)K$. Esto justifica la notación $\overline C_\infty$. No se presupone monotonía de las covarianzas al refinar la partición.

### 23.2. Momento del crecimiento total en tiempo uno

Para $Y(s)=F(h(s),w)$ en la ley directa estacionaria y $q\in(2,p_0)$, con $p_0>2$ de [G] (Pol) en una ampliación del compacto, se tiene
$$
\|Y(1)-Y(0)\|_q\le C_q .
\tag{UnaCelda}
$$
La uniformidad incluye la máscara $w$. Es importante acotar el incremento completo y no sólo la suma de los momentos de los saltos. Para $z$ grande fijemos $0<\lambda<1/4$ con $2\lambda<p_0-q$, $T_*=\lfloor z^{p_0-\lambda}\rfloor$, $L_*=\lceil z^\lambda\rceil$. Si $P\ge K_1 T_*^{(p_0+1)/(2p_0)}$, se usa el telescopado de §15.2 en el perfil directo, tal como se verifica en [objetivo.md](objetivo.md) §8.1 al demostrar (Mascara). Con el desplazamiento $\lfloor cj\rfloor$ congelado en la celda $[j,j+1]$, el aumento $A_j$ tiene la ley de $A=Y(1)-Y(0)$ por simetría cíclica y estacionariedad. Para cada clase módulo $L_*$ la esperanza de la suma de $A_j$ con $A_j>z$ entre los índices interiores de la clase es a lo sumo $Cz$. Es el paso anterior a sustituir la suma de aumentos por la suma de saltos en esa prueba. Al sumar las clases queda
$$
(T_*-2L_*)\mathbb E[A\mathbf1_{\{A>z\}}]\le C L_* z .
$$
Si $P<K_1 T_*^{(p_0+1)/(2p_0)}\le C z^{(p_0+1)/2}$, se usa $A\le\max_i(h_i(1)-h_i(0))$. Cada incremento de altura en un sitio fijo tiene momentos uniformes de todo orden. En efecto, si $B_i$ es la cantidad de marcas en ese sitio y $a>1$,
$$
\mathbb E(h_i(1)-h_i(0))^a
\le \big(\mathbb E B_i^{2a-1}\big)^{1/2}
\left(\mathbb E\sum_{s\in(0,1]\ {\rm marca\ en}\ i}
 f(\eta_i(s-))^{2a}\right)^{1/2}.
$$
Se aplicó Hölder en la suma de saltos y luego Cauchy–Schwarz. El segundo factor está acotado por compensación, estacionariedad y (MomN). Así $\mathbb E[A\mathbf1_{\{A>z\}}]\le C_a P z^{1-a}$ en este rango. Integrando los dos casos con $a$ suficientemente grande se obtiene (UnaCelda).

### 23.3. El reloj total

Sean $Y_j$ los máximos después de las primeras $j$ marcas con nombres uniformes independientes, desde una entrada $h$ de ley ordinaria. La ley estacionaria de gradientes para tiempo continuo es estacionaria también para la cadena de marcas sucesivas. Para funciones acotadas, al derivar la identidad de invariancia en tiempo cero aparece $P$ veces el operador de un paso menos $P$ veces la identidad. El orden de las marcas es independiente de sus tiempos. Para cada $0\le l\le P$,
$$
\|Y_{j+l}-Y_j\|_q\le C_q .
$$
Por estacionariedad de gradientes e invariancia del incremento ante la constante aditiva basta $j=0$. Acoplamos con un reloj total de tasa $P$ durante tiempo dos. Si hay al menos $P$ marcas, todos los incrementos indicados están acotados por $Y(2)-Y(0)$ por monotonía. Ese suceso tiene probabilidad acotada inferiormente por una constante universal e independiente de los nombres y de la entrada. La norma del incremento en tiempo dos se acota por dos usos de (UnaCelda). Al dividir en grupos de tamaño a lo sumo $P$ obtenemos
$$
\|Y_{j+l}-Y_j\|_q\le C_q(1+l/P)\qquad(l\ge0).
$$

Dados los perfiles, sean $f_1(k),f_2(k)$ las esperanzas de los dos máximos tras $k$ marcas uniformes independientes. Para $K,K'$ independientes de ley $\mathrm{Pois}(PT)$, acoplando los nombres por prefijos de una misma secuencia y usando Jensen,
$$
\mathbb E|f_i(K)-f_i(K')|^2
\le C\mathbb E(1+|K-K'|/P)^2\le C'(1+T/P),\qquad i=1,2.
$$
La esperanza aquí incluye los perfiles y los dos conteos. Además, para cualquier estado de la cadena, la elección en la próxima marca de un sitio que realiza el máximo incrementa el valor en al menos uno. La esperanza del incremento dado ese estado es al menos $1/P$. En consecuencia $f_i(k+1)-f_i(k)\ge1/P$ para cada entrada y las diferencias para los dos conteos tienen el mismo signo. Finalmente
$$
\overline C_\infty
=\tfrac12\mathbb E[(f_1(K)-f_1(K'))(f_2(K)-f_2(K'))].
$$
El producto es al menos $(K-K')^2/P^2$ y se acota por arriba por la semisuma de los cuadrados. Queda probado (Cuenta).

**Obstáculo.** En el régimen del récord la contribución del conteo total es despreciable frente a $H^2$. Para un número fijo de losas todas las diferencias entre nombres salvo a lo sumo $n-1$ siguen presentes después de proyectar. Por (Fases), ante un fallo de la potencia, la covarianza que queda tras centrar los dos máximos proyectados por sus medias dadas $\mathcal G,K$ todavía sería de orden $H^2$ para cada $n$ fijo. En efecto por la descomposición de la covarianza la parte sustraída es exactamente (Cuenta). Pasar al límite $n\to\infty$ a $N$ fijo no excluye esa posibilidad.

## 24. Criterio estático con tres perfiles del mismo período

**Teorema bajo (CU).** Sea $P\ge2$ un período y $r$ la pendiente. Tomamos un perfil directo $h$ ordinario estacionario, de torsión $-Pr$, y dos perfiles reflejados ordinarios $a^1,a^2$ de torsión $Pr$, los tres **independientes** y con leyes cíclicas en gradientes como en §1. Las leyes de $a^1,a^2$ son iguales entre sí. Escribimos $b_i^l=\max(a_i^l,a_{i+1}^l)$. Se puede elegir cualquier ley de la clase indicada, también para el perfil directo. Definimos para una copia $b$
$$
\begin{aligned}
F(h,b)&=\max_{1\le j\le P}(h_j+b_j),\qquad
\mathcal F(h)=\mathbb E_b F(h,b),\\
p_i(h,b)&=[1+\max(h_i,h_{i-1})+b_i-F(h,b)]^+,\\
a_i(h)&=\mathbb E_b p_i(h,b)
=\mathcal F(\Phi_i h)-\mathcal F(h),\\
\mathscr D_P(r)&=\mathbb E_h\sum_{i=1}^P a_i(h)^2
=P\,\mathbb E\big[p_0(h,b^1)p_0(h,b^2)\big].
\end{aligned}
\tag{TresPerfiles}
$$
En la notación $a_i(h)$ se indica un incremento medio, distinto de las coordenadas de $a^1,a^2$. $\Phi_i$ es la actualización directa al sonar $i$ y se anclan los perfiles reflejados, por ejemplo, mediante $a^l_0=0$. No hay marcas nuevas en (TresPerfiles), ni ponderación de Palm, ni restricciones a sectores del período.

Para $2<p\le3$ vale la equivalencia, en todos los compactos interiores,
$$
\boxed{\displaystyle
\Delta_b(r)=O(b^p)
\quad\Longleftrightarrow\quad
\mathscr D_P(r)=O\big(P^{-2(p-2)/(p+1)}\big).}
\tag{Difusion}
$$
Las constantes de la dirección directa son uniformes en la elección de las leyes. Para la recíproca basta que para cada $P,r$ exista alguna elección con la cota uniforme. El exponente de distancia $\gamma=(p+1)/(p-1)$ corresponde al exponente $3/\gamma-1$ de $\mathscr D_P$. En particular
$$
\mathbb E\big[p_0(h,b^1)p_0(h,b^2)\big]\le C P^{-3/2}
$$
sería suficiente para (Objetivo) por §4. No se ha demostrado esta última estimación.

### 24.1. La martingala y su varianza

Para **cada** entrada determinista de torsión $-Pr$,
$$
a_i(h)\ge0,\qquad
\sum_i a_i(h)=v_P(r).
\tag{MasaTres}
$$
En efecto en cada marca de $i$ la variación de $F$ es $p_i$ tanto si actualizamos $h$ como si actualizamos $b$ de modo traspuesto. En el segundo caso se comparan las dos nuevas opciones $h_i+1+b_i$ y $h_{i-1}+1+b_i$ con el máximo antiguo. La ley de las diferencias del perfil reflejado es estacionaria y $b_0-a_0$ es integrable y estacionario, así que el crecimiento medio del máximo con $h$ fijo coincide con $v_P(r)$ por compensación, como en §11.1.

Al evolucionar $h$ con relojes directos nuevos, sin volver a anclarlo, resulta que
$$
Z_s=\mathcal F(h(s))-\mathcal F(h(0))-s v_P(r)
$$
es una martingala de cuadrado integrable. Sus saltos tienen tamaño $a_i(h(s-))$ y su corchete predecible tiene densidad $\sum_i a_i(h(s-))^2$. Esto se obtiene restando en cada reloj la integral de su intensidad por el salto predecible. Los saltos están acotados por $v_P(r)$ por (MasaTres), sin necesitar una cota del rango de la entrada. Desde la ley directa ordinaria la estacionariedad da
$$
\boxed{\displaystyle
\mathbb E Z_s^2=s\,\mathscr D_P(r),\qquad
\frac{v_P(r)^2}{P}\le\mathscr D_P(r)\le v_P(r)^2.}
\tag{VarTres}
$$
En particular para $P,r$ fijos $\mathscr D_P$ coincide con el límite de $s^{-1}\operatorname{Var}(h_0(s)-h_0(0))$ al hacer $s\to\infty$. La diferencia entre ese incremento centrado y $Z_s$ tiene segunda norma acotada a período fijo por estacionariedad de $\mathcal F(h)-h_0$ y §1. No se usa uniformidad de esta convergencia en la prueba.

### 24.2. De presión a la cota estática

Supongamos la potencia $p$ en una ampliación fija del compacto. Pongamos $\xi=(p+1)/(2p)$, $s=(P/K_1)^{1/\xi}$ con $K_1$ suficientemente grande fijo, $H=P^{2/(p+1)}$. Por (GlobalN) el rango corregido de $h$ tiene segunda norma $O(H)$. A tiempo $s$ desde el perfil lineal, el exceso positivo del máximo corregido sobre $s v(r)$ también tiene segunda norma $O(H)$ por (Clon) y (VenN) en $O(K_1)$ ventanas. Desde un origen lineal fijo se alcanzan todos los destinos módulo $P$ con déficit simultáneo $O(H)$ en segunda norma salvo fallo menor que cualquier potencia inversa de $s$, por §16.1. En el fallo basta para el mínimo desde la recta el camino vertical de premio no negativo. Así
$$
\left\|\max_{1\le i\le P}
 |h_i(s)-h_i(0)-s v(r)|\right\|_2\le C H.
$$
Para esta comparación se encierra la entrada entre dos rectas paralelas separadas por el rango corregido inicial. La prueba de §16.1 se aplica también a períodos impares. Por la contracción de $\mathcal F$ en norma uniforme y su covariancia ante adición de constantes, la misma cota vale para $\mathcal F(h(s))-\mathcal F(h(0))-sv(r)$. Al centrar por su media sólo puede disminuir la segunda norma. Por (VarTres), $\mathscr D_P\le C H^2/s=C'P^{-2(p-2)/(p+1)}$. Los períodos acotados se cubren por (MasaTres).

### 24.3. Del fallo de presión a una excursión en el anillo

En caso de fallo tomamos la selección bilateral de §2 con (R), $H=1/b$, $t=H^p/m$, $R=\sqrt{tH}$, $\rho$ la pendiente y $c=v'(\rho)$. Se tiene $H=o(\sqrt t)$ y $m\to\infty$. Antes de maximizar en los orígenes en (ExcN), hay constantes $\tau,z,\pi>0$ y un entero determinista $n=c\tau t+O(R)$ con
$$
\mathbb P\{H_{0,\tau t}(-n,0)+\rho n-\tau t v(\rho)\ge z H\}\ge\pi
\tag{PuenteAlto}
$$
en la recta. En efecto es (3) de [auditoria_vacio.md](auditoria_vacio.md) §3. Aclaramos el uso de esa prueba con la presente selección. Para $a\ge b$ la cota que usa es $2m b^{p-3}a^3$ en la ventana de pendientes, y para $a<b$ alcanza convexidad en $a$ desde $b$. Ambas valen por (R). La distancia disponible a pendientes exteriores es ahora $\gtrsim H^{-1/10^8}$, todavía mayor en orden que los márgenes $t^{-1/1000}$ y $R/t$ de la construcción. La aplicación de (Pu) a fracciones fijas del tiempo y hasta múltiplos fijos sigue siendo válida. El bloque de extremos y luego los dos extremos se seleccionan por probabilidades antes de ver los relojes del ensayo.

Veamos que en un anillo de período $P=\lceil A R\rceil$ para $A$ grande **fijo** la probabilidad de (PuenteAlto) es al menos $\pi/2$. Para este paso hace falta confinar un camino de premio alto, y no alcanza con tener un camino de premio típico. Escribimos $u=\tau t$ y ajustamos la pendiente a $\rho'$ con $v'(\rho')=n/u$ por (CU). Se tiene $|\rho'-\rho|=O(R/t)$. Aplicamos el confinamiento directo del puente fijo de §3 a esa pendiente, con la extensión de las escalas a múltiplos fijos de $t$ de [cruces.md](cruces.md) §2. En efecto $R/t=O(t^{-1/4})$, de modo que el cambio de pendiente entra en el margen allí verificado para (P) y (VenN) en las celdas de duración $\ge\sqrt u$. En esta aplicación $B_u\asymp H$, $R_u\asymp R$. El óptimo entre extremos fijos no depende de la pendiente usada para confinarlo. Fijando el factor de anchura $D$ grande obtenemos, salvo probabilidad $\le\pi/2$, que hay acceso y todo óptimo queda en una banda móvil determinista de radio $C D R_u$ alrededor de la recta entre los dos extremos.

La probabilidad de que exista un camino en esa banda que cumpla (PuenteAlto) es por tanto al menos $\pi/2$. Al elegir $A$ suficientemente grande hay menos de $P$ filas en cada corte de la banda, incluso con un margen de dos. La restricción de los relojes periódicos a la banda tiene la ley de la restricción de los independientes porque los distintos levantamientos de un residuo utilizan conjuntos temporales disjuntos. La existencia del camino con ese premio sólo consulta esos relojes. Ésta es la transferencia requerida, válida para cualquier traslación determinista de los dos extremos. Aumentamos $A$ si es preciso para tener además $P\ge K R_t$ en (Ban).

### 24.4. Una ganancia que llega a todos los destinos

Fijamos este $A$. Desde un origen cualquiera, en una nueva losa de duración $t$ se alcanzan simultáneamente representantes de todos los residuos con premio inclinado al menos $t v(\rho)-C_A H$ con probabilidad al menos $1/2$. Se usa la construcción directa de (SimN) en la escala del récord, tal como se verifica en [cruces.md](cruces.md) §3. La tolerancia en los desplazamientos es $P+2=O_A(R_t)$ alrededor de $ct$, y se permiten los subtramos a las escalas de esa prueba. Para precisar el rango de duraciones, se aplica el árbol allí usado a la losa de duración $t$ en vez de $T_0$. La condición de período es $P\ge K R_t$, ya asegurada. Los déficits tienen primera norma $\le C'_A H$ fuera de un fallo de acceso de probabilidad $o(1)$, por lo que basta Markov. La corrección por la pendiente se computa para el desplazamiento exacto hasta cada representante.

Elegimos $J$ entero fijo con $Jz-C_A\ge1$. Condicionalmente al perfil directo inicial, escogemos un sitio $y$ que maximice $h_i(0)+\rho i$. En cada una de $J$ losas consecutivas de duración $u$ pedimos el puente alto desde $y+(j-1)n$ hasta $y+jn$, $1\le j\le J$. Pedimos luego los puentes simultáneos desde $y+Jn$ durante la losa final de duración $t$. Por independencia temporal y la uniformidad en el origen, la probabilidad condicional de éxito es al menos $(\pi/2)^J/2$. Para $s=Ju+t$ en ese evento,
$$
\min_i\big(h_i(s)+\rho i\big)
\ge \max_i\big(h_i(0)+\rho i\big)+s v(\rho)+H.
$$
Los premios inclinados se suman sin error en el levantamiento. Por tanto $\mathcal F(h(s))\ge\mathcal F(h(0))+s v(\rho)+H$ y $Z_s\ge H$ por (Clon). Usando (VarTres) concluimos
$$
\mathscr D_P(\rho)\ge c H^2/t,\qquad
P^{2(p-2)/(p+1)}\mathscr D_P(\rho)
\ge c'\big(H^p/t\big)^{3/(p+1)}=c' m^{3/(p+1)}\longrightarrow\infty .
$$
Esto contradice la cota del lado derecho de (Difusion) en el compacto ampliado y concluye la equivalencia. El número de losas, la anchura relativa del período y la probabilidad del éxito pueden depender del compacto y de la selección. Son fijos al avanzar en el récord.

**Diferencia con la supervivencia en la recta.** La martingala mide la ganancia media ante una sola marca vista por un perfil reflejado estacionario. Aplicando (MasaTres) a las dos evoluciones con y sin inserción, la diferencia de sus valores de $\mathcal F$ es una martingala no negativa en el tiempo posterior. Vale inicialmente $a_i(h)$ y está dominada en todo instante por la máxima diferencia de alturas en el período. En particular su segundo momento inicial se acota por el de la supervivencia en dos réplicas en el anillo. (Difusion) evita convertir esa comparación unilateral en una comparación con la recta. El paso pendiente consiste en acotar la concentración de la distribución aleatoria de masas $a_i(h)/v_P$ en (MasaTres).

## 25. Dinámica de las masas armónicas y segundo momento del número de contactos

**Resultados demostrados.** En la notación de §24, sin (CU), para $P\ge3$ definimos
$$
\begin{aligned}
B_{ij}(h)&=\mathbb E_b\min(p_i(h,b),p_j(h,b)),\qquad i\ne j,\\
J_i(h)&=\mathcal F(\Phi_{i+1}\Phi_i h)-\mathcal F(\Phi_i\Phi_{i+1}h),\\
\mathcal L G(h)&=\sum_i[G(\Phi_i h)-G(h)] .
\end{aligned}
$$
La posición $i+1$ y todas las demás se leen módulo el período conservando las torsiones. Las letras $B,J$ son locales a esta sección. Para cada entrada fija se tiene $J_i\ge0$, $0\le B_{ij}\le\min(a_i,a_j)$ y, escribiendo $a=(a_j(h))_j$ y $e_i$ para el vector unitario,
$$
\boxed{\begin{aligned}
a(\Phi_i h)-a(h)&=\sum_{j\ne i}B_{ij}(e_i-e_j)+J_i(e_{i+1}-e_i),\\
\mathcal L a_i&=J_{i-1}-J_i .
\end{aligned}}
\tag{FlujoTres}
$$
Bajo la ley directa estacionaria, localmente en la pendiente y con constantes independientes del período,
$$
\boxed{\displaystyle
\mathbb E_h\sum_i J_i\le C,\qquad
\mathbb E_h\sum_i\sum_{j\ne i}B_{ij}\le C.}
\tag{ParesTres}
$$
Por consiguiente bajo la ley ordinaria de los dos perfiles independientes,
$$
\mathbb E_{h,b}\int_0^\infty
\big(\#\{i:p_i(h,b)>z\}\big)^2\,dz\le C .
\tag{ConteoTres}
$$
En particular el número de empates en el máximo de $h_i+b_i$ tiene segundo momento uniformemente acotado, pues cada ganador verifica $p_i\ge1$. Si los dos perfiles son enteros, lo mismo vale para la cantidad de contactos estrictamente positivos. Esta última deducción para el nivel cero usa la separación unitaria. No se obtiene con ello una cota de orden $P^{-1/2}$ en (Difusion).

### 25.1. Transporte en cada marca

Si $j\ne i,i+1$, el candidato de $p_j$ queda fijo al actualizar $i$, y el máximo que lo recorta sube en $p_i$. Por tanto $a_j(\Phi_i h)=a_j(h)-B_{ij}$. Lo mismo se aplica a $a_i(\Phi_{i+1}h)$ al ser $P\ge3$. De ahí
$$
a_{i+1}(\Phi_i h)
=a_{i+1}(h)-B_{i,i+1}+J_i(h)\ge J_i(h).
$$
La igualdad se ve restando los incrementos de $\mathcal F$ en los dos órdenes. El signo $J_i\ge0$ resulta porque la actualización de $i+1$ después de la de $i$ permite usar el mayor valor de $h_i$, mientras que la de $i$ no consulta $i+1$. La coordenada $i$ queda determinada por (MasaTres). Al sumar en los sitios de actualización los términos $B$ se cancelan por simetría y queda la segunda igualdad de (FlujoTres).

### 25.2. Una altura de prueba para la corriente

Desde el perfil plano cero evolucionamos una altura auxiliar $X$ de torsión cero con los **mismos** relojes que $h$. En la marca de $i$ actualizamos $X_i'=1+\max(X_i,X_{i-1})$ sin cambiar las otras coordenadas. No se pide equilibrio del auxiliar. Para $G=\sum_i X_i a_{i+1}(h)$, el generador conjunto $\mathcal L_*$ da por (FlujoTres)
$$
\begin{aligned}
\mathcal L_*G
&=\sum_i X_i(J_i-J_{i+1})
  +\sum_i(X_i'-X_i)a_{i+1}(\Phi_i h)\\
&\ge \sum_i(X_i'-X_{i-1})J_i\ge \sum_i J_i .
\end{aligned}
$$
Importa usar la masa **posterior** a la marca en el segundo sumando. Como $G(0)=0$ y $G(s)\le v_P(r)\max_i X_i(s)$, se deduce
$$
\mathbb E_h\sum_i J_i\le v_P(r)v_P(0).
$$
En efecto la suma de los $J_i$ tiene media estacionaria y $\limsup_{s\to\infty}s^{-1}\mathbb E\max_i X_i(s)\le v_P(0)$ a período fijo. Para esta última desigualdad basta comparar desde cero con un equilibrio de torsión cero desplazado verticalmente hasta tener mínimo inicial cero. Su rango corregido tiene primera media finita por §1. Se usa después $v_P(r)\le v(r)$ y la misma desigualdad en pendiente cero. La identidad del generador se integra sin problemas a $P$ fijo, pues los $a_i$ están acotados y $X$ crece a lo sumo linealmente en el número de marcas.

### 25.3. Otra altura de prueba para los contactos trasladados

Sea $d(i,j)$ la distancia de grafo en el ciclo. Ahora desde $X(0)=0$ usamos la regla auxiliar
$$
X_j'=\max\{X_j,X_i+1-d(i,j)\}\quad\text{para todo }j
\quad\text{cuando suena }i .
$$
El perfil sigue siendo $1$-Lipschitz en el ciclo porque se toma el máximo de dos funciones con esa propiedad. Todos los incrementos son no negativos y el de la coordenada $i$ vale uno. Además la velocidad de esta altura está uniformemente acotada. Para $Y=\sum_j e^{X_j}$,
$$
\mathcal L_*Y\le \sum_i e^{X_i+1}\sum_j e^{-d(i,j)}\le C_0Y,
\qquad
\mathbb E\max_i X_i(s)\le\log P+C_0s .
$$
Se usaron Grönwall y Jensen, admisibles porque el máximo sube a lo sumo en uno por marca y el conteo total tiene momentos exponenciales a tiempo fijo.

Aplicando el generador al nuevo $G=\sum_i X_i a_i(h)$,
$$
\begin{aligned}
\mathcal L_*G
&\ge\sum_i (X_{i+1}-X_i)J_i+\sum_i a_i(\Phi_i h)\\
&\ge-\sum_i J_i+\sum_i\left(a_i+\sum_{j\ne i} B_{ij}-J_i\right)
=v_P(r)+\sum_i\sum_{j\ne i} B_{ij}-2\sum_i J_i .
\end{aligned}
$$
El primer renglón usa el incremento de $X_i$ en su propia marca, omitiendo los incrementos no negativos de los demás sitios. Integrando entre cero y $s$, usando $G(s)\le v_P(r)\max_i X_i(s)$ y haciendo $s\to\infty$ para cada $P$ obtenemos
$$
\mathbb E_h\sum_i\sum_{j\ne i} B_{ij}
\le (C_0-1)v_P(r)+2v_P(r)v_P(0).
$$
Esto completa (ParesTres). Por capas, el miembro izquierdo de (ConteoTres) es la última suma esperada más $\mathbb E\sum_i p_i=v_P(r)$. Así (ConteoTres) usa uniformidad en $P$ de las velocidades, sin regularidad de $v$.

### 25.4. Una cota cuadrática para contactos lejanos

Para $0<\delta<1/2$ y $P$ suficientemente grande según $\delta$, sea
$$
L_i^\delta=\sum_{j:d(i,j)\ge\delta P}B_{ij}.
$$
Se cumple
$$
\boxed{\displaystyle
\mathbb E_h\sum_i (L_i^\delta)^2\le C/(\delta P).}
\tag{LejosTres}
$$
En particular $\mathbb E_h(L_0^\delta)^2\le C/(\delta P^2)$. La segunda potencia se toma **después** de la esperanza sobre $b$.

En efecto para cada ventana cíclica $W_l=[l,l+\lfloor P/2\rfloor-1]$ pongamos $m_l=\sum_{j\in W_l}a_j$, con $0\le m_l\le v_P$. Aplicando estacionariedad a $\sum_l m_l^2$ y (FlujoTres),
$$
\mathbb E_h\sum_{l,i}\big(m_l(\Phi_i h)-m_l(h)\big)^2
=-2\mathbb E_h\sum_l m_l(J_{l-1}-J_{l+\lfloor P/2\rfloor-1})
\le 2v_P\mathbb E_h\sum_i J_i\le C .
$$
Para $i$ e $i+1$ ambos en $W_l$ el incremento de $m_l$ al sonar $i$ vale $\sum_{j\notin W_l}B_{ij}$. Elegimos sólo esas ventanas, con $i$ entre sus primeras $\lfloor\delta P/2\rfloor$ posiciones. Quedan fuera todos los $j$ a distancia orientada hacia atrás desde $i$ entre $\lceil\delta P\rceil$ y $\lfloor P/2\rfloor$. Hay $\lfloor\delta P/2\rfloor$ elecciones para cada $i$. Para la otra orientación colocamos $i$ entre las últimas $\lfloor\delta P/2\rfloor$ posiciones excepto la última, de modo que siga entrando $i+1$. Sumando ambos cuadrados y usando $(x+y)^2\le2x^2+2y^2$ resulta (LejosTres).

## 26. Segundo momento del aumento total de un máximo

**Resultado bajo (CU).** Conservamos las leyes ordinarias de dos perfiles **independientes** del mismo período de §24. Para todo compacto interior, uniformemente en $P$ y la elección de las leyes,
$$
\boxed{\displaystyle
\mathbb E_{h,b}\left(\sum_{i=1}^P p_i(h,b)\right)^2\le C.}
\tag{TotalTres}
$$
Se trata de la suma de los aumentos que se obtendrían al ensayar cada marca por separado a partir de los mismos perfiles. No es el aumento al introducir el conjunto de marcas a la vez. La cota mejora (ConteoTres) para los aumentos grandes y se refiere a perfiles estacionarios en **ambas** líneas.

El punto adicional es una cola exponencial para un gradiente observado con el peso de la corriente $J_i$ de (FlujoTres). Para todo desplazamiento determinista $d$ se cumple
$$
\boxed{\displaystyle
\mathbb E_h\sum_i J_i(h)\mathbf1_{\{|\eta_{i+d}|>z\}}\le C e^{-c z}
\qquad(z\ge0).}
\tag{CorrienteTres}
$$
Las constantes son uniformes también en $d$. El peso $J_i$ se evalúa antes de una posible marca. No se lo sustituye por el de la etiqueta de §10.

### 26.1. Sucesos raros de una ventana temporal reciente

Usamos $P\ge3$ y la construcción estacionaria bilateral. Sea $E_i(s)$ un suceso definido por relojes del intervalo $[s-L,s)$, $L\ge1$, de regla invariante por traslaciones temporales. Puede usar además familias auxiliares independientes de Poisson, con la misma restricción temporal. Se supone que el indicador es previsible y que $\mathbb P(E_i(s))\le p_*$ para todo $i$. Para cualquier $L'\ge L$ mostraremos
$$
\mathbb E\sum_i J_i(h(0))\mathbf1_{E_i(0)}
\le C\left((L')^{3/2}\sqrt{p_*}+e^{-cL'}\right).
\tag{RaroTres}
$$
No se requiere independencia espacial entre estos sucesos.

Tomamos una altura auxiliar de torsión cero iniciada en cero. Al sonar $i$ en $s$ se reemplaza
$$
X_i'=\max(X_i,X_{i-1}+\mathbf1_{E_i(s)}).
$$
Como en §25.2 el incremento compensado por unidad de tiempo de $\sum_i X_i a_{i+1}(h)$ es al menos $\sum_i\mathbf1_{E_i(s)}J_i(h(s-))$. En efecto sigue valiendo $X_i'\ge X_i$ y ahora $X_i'-X_{i-1}\ge\mathbf1_{E_i(s)}$. La compensación es respecto de la filtración de los relojes y auxiliares con las entradas al inicio del ensayo y sus historias. Por estacionariedad y (MasaTres), para cada $u>0$,
$$
\mathbb E\sum_i J_i(h(0))\mathbf1_{E_i(0)}
\le \frac{v_P(r)}u\,\mathbb E\max_i X_i(u).
$$

Acotamos la velocidad de $X$. En el levantamiento el máximo representa el mayor número de saltos marcados por $E_i$ en un camino que sólo avanza de $i-1$ a $i$ al sonar $i$ y puede esperar sin premio. En $u=mL'$ dividimos el tiempo en $m$ bloques de duración $L'$. Para un origen $y$ y un bloque $k$ sea $Z_{y,k}$ el máximo de ese número de saltos marcados en el bloque desde $y$. Está dominado por el número $D_{y,k}$ de saltos de la cadena que avanza en cada primera ocasión. Esta variable es Poisson de media $L'$ por Markov fuerte incluso si se repiten residuos. Para un entero $l\ge1$ escribamos $p_l=\sup_{y,k}\mathbb P(Z_{y,k}\ge l)$. Para $l\le4L'$ se cumple
$$
p_l\le C(L')^2 p_*+C e^{-c L'} .
$$
En efecto $\mathbb P(D_{y,k}>4L')\le C e^{-cL'}$, y en el resto basta que alguna de las primeras $\lfloor4L'\rfloor$ filas siguientes al origen tenga en ese bloque una marca con suceso $E_i$ previo. En cada una el número medio de esas marcas es a lo sumo $L'p_*$ por compensación. Para $l>4L'$ basta $p_l\le C e^{-cl}$ por la misma cota de Poisson. Las colecciones completas $(Z_{y,k})_y$ son independientes al tomar bloques de una misma paridad, pues los intervalos ampliados hacia atrás por $L$ no se superponen salvo extremos deterministas.

Descartemos primero los caminos con más de $2mL'$ avances. La contribución a la esperanza del máximo en el suceso de que exista tal camino es $o(mL')$ al hacer $m\to\infty$ a $P,L'$ fijos, por máximo sobre $P$ cadenas rápidas de duración $mL'$ y la cola de Poisson. En el resto, fijada la paridad, sea $K_l$ el mayor número de bloques de esa paridad con $Z_{y,k}\ge l$ al usar los sitios $y$ de entrada de un camino con a lo sumo $2mL'$ avances. Para $1\le j\le m$ una unión sobre los bloques y sus sitios de entrada da
$$
\mathbb P(K_l\ge j)
\le P\binom mj \binom{\lfloor 2mL'\rfloor+j}{j}p_l^j
\le P\left(C L'p_l\,m^2/j^2\right)^j.
$$
En efecto fijamos el origen en un período y los $j$ desplazamientos acumulados son una lista no decreciente entre cero y $\lfloor 2mL'\rfloor$. No se condiciona en el camino elegido. Tomando $j$ por encima de $C'\sqrt{L'p_l}\,m$ con $C'$ grande y sumando la cola se obtiene
$$
\limsup_{m\to\infty}\mathbb E K_l/m\le C'\sqrt{L'p_l}.
$$
Si $p_l=0$ basta la primera unión. Para pasar a la suma en $l$ a $P$ fijo se puede usar $\mathbb E K_l/m\le P p_l$, por unión en cada bloque. Sumando ambas paridades y todos los niveles resulta
$$
\limsup_{m\to\infty}\frac{\mathbb E\max_i X_i(mL')}{mL'}
\le \frac C{L'}\sum_{l\ge1}\sqrt{L'p_l}
\le C'\left((L')^{3/2}\sqrt{p_*}+e^{-c' L'}\right).
$$
El factor $P$ sólo se usó para justificar un límite a período fijo. Las constantes finales son independientes de $P$. Esto prueba (RaroTres).

### 26.2. Aplicación al gradiente

Recordamos cómo se localizan las excepciones de la prueba de (ExpN) en §10.2. Para $z$ grande y $z<bP$ con $b$ fijo suficientemente pequeño, se usan $s_0=z$, $s_j=L_*^jz$ hasta el primer $j_*$ con $s_{j_*}\ge P/(10L_*)$, y $s_{j_*+1}=P/10$. Las pendientes auxiliares se separan inicialmente en $d_*$ y luego en $a_j=\theta^j d_*$. El suceso $|\eta_{i+d}|>z$ está contenido en la unión siguiente, en el espacio ampliado por los relojes auxiliares.

* Un fallo del encaje del anillo en las dos rectas de horizonte $P/10$, incluido el fallo de los conos. Por §10.2 la probabilidad es $\le C e^{-c\max(P^{1/2},z)}$ tras absorber los factores polinómicos. Aquí se paga directamente el factor $P$ usando $J_i\le a_{i+1}(\Phi_i h)\le v_P$.
* Un fallo de la comparación entre rectas sucesivas, para algún $0\le j\le j_*$. Cada fallo usa los relojes de duración $s_{j+1}$ y tiene probabilidad $\le C(1+s_j)^2\exp(-c s_j a_j^4)$.
* Un exceso del gradiente en las rectas de horizonte $z$, de probabilidad $\le C e^{-cz}$ y duración $z$.

Para las dos últimas clases se puede completar la recta para cada destino $i+d$ copiando el sector fijo de §10.2 y usando fuera familias independientes definidas en todo el eje temporal. Los fallos se definen por los premios y desplazamientos en las losas respectivas, sin consultar el equilibrio de entrada ni condicionar en el éxito del encaje. Al terminar una losa en $s$ se usa el intervalo cerrado a izquierda y abierto a derecha. Estos indicadores son previsibles. Se puede primero truncar la recta a una caja, donde las listas de marcas en las losas se obtienen por conteos previsibles y por su orden, y luego agotar las cajas por el cono de Poisson. Las reglas se trasladan en el tiempo. A tiempos deterministas las convenciones de bordes tienen la misma ley que en §10.2.

Aplicamos (RaroTres) en cada uno de esos casos con $L'=L$ igual a la duración indicada. Como $s_j a_j^4=d_*^4 z (L_*\theta^4)^j\ge d_*^4 2^j z$ y $s_{j+1}\le L_* s_j$, la suma de las cotas es $\le C e^{-c'z}$. Para $z\ge bP$ se paga el factor $P$ con (ExpN) y $J_i\le v_P$. Para $z$ acotado se usa (ParesTres). Las cotas no dependen del sitio del gradiente respecto de $i$ porque (RaroTres) no exige localización espacial. Queda demostrado (CorrienteTres).

### 26.3. Integración por partes con la altura verdadera

En la evolución conjunta de $h$ y sus propias masas $a_i(h)$, el observable $\sum_i(h_i+ri)a_i(h)$ menos $v_P(r)h_0$ es estacionario e integrable. Por (FlujoTres) y la regla del producto con la masa posterior,
$$
\begin{aligned}
v_P(r)^2
&=\mathbb E_h\sum_i\left[(r-\eta_{i+1})J_i+ f(\eta_i)a_i(\Phi_i h)\right],\\
\mathbb E_h\sum_i f(\eta_i)\left(a_i+\sum_{j\ne i}B_{ij}\right)
&=v_P(r)^2+
\mathbb E_h\sum_i\big(f(\eta_i)+\eta_{i+1}-r\big)J_i\le C .
\end{aligned}
$$
Para la cota se usó (CorrienteTres) con $d=0,1$ y (ParesTres). El aumento $p_i$ está acotado por $f(\eta_i)$. Entonces $p_i^2\le f(\eta_i)p_i$ y para $i\ne j$ se tiene $p_i p_j\le (f(\eta_i)+f(\eta_j))\min(p_i,p_j)$. Al sumar e integrar primero en $b$ se obtiene (TotalTres). Para el período dos basta (MomN) directamente.

## 27. Identidad de circulación y ensayos de varias marcas

Se usa (FlujoTres), $P\ge3$ y ninguna hipótesis de curvatura. Para dos pendientes denotamos las cantidades anteriores por $a^r,B^r,J^r$ y $a^s,B^s,J^s$. Los dos directos de torsiones $-Pr,-Ps$ son estacionarios conjuntamente bajo los mismos relojes. El orden en gradientes no hace falta en esta sección. Se toman los promedios en el reflejado de cada rama antes de multiplicar. Escribimos $V_r=v_P(r)$, $R_i^r=a_i^r(\Phi_i h^r)$ y análogamente en la otra rama. Para $u,v$ distintos de $i$, $u\preceq_i v$ designa su orden en la lista $i+1,\dots,i+P-1$, admitiendo igualdad.

### 27.1. El potencial de orden en el ciclo

Vale exactamente
$$
\boxed{\begin{aligned}
&\mathbb E\sum_i\left[
 J_i^r R_i^s
 -J_i^s\left(a_{i+1}^r-B_{i,i+1}^r\right)
 -\sum_{u\preceq_i v} B^r_{iu} B^s_{iv}
 \right]\\
&\hspace{18mm}
=\frac1P\left(V_s\mathbb E\sum_i J_i^r
                 -V_r\mathbb E\sum_i J_i^s\right).
\end{aligned}}
\tag{CircularTres}
$$
En particular el miembro derecho es $O(1/P)$ por (ParesTres) pero los sumandos del izquierdo tienen signos opuestos. No se infiere una cota del producto de los contactos por simple positividad.

Para probarlo ponemos $K(x,y)=[y-x]_P/P$, donde el residuo pertenece a $\{0,\ldots,P-1\}$. Denotamos por $K$ también la forma bilineal asociada. Aplicamos estacionariedad a $K(a^r,a^s)$. Por (FlujoTres) los términos lineales del generador conjunto dan
$$
\sum_i\big[J_i^r(a_i^s-V_s/P)+J_i^s(V_r/P-a_{i+1}^r)\big].
$$
Para el término cruzado en la marca $i$ pongamos $L_i=e_{i+1}-e_i$, $T_{iu}=e_i-e_u$. Al sustituir en $K$,
$$
K(L_i,L_i)=-1,\quad K(L_i,T_{iv})=1,\quad
K(T_{iu},L_i)=\mathbf1_{\{u=i+1\}},\quad
K(T_{iu},T_{iv})=-\mathbf1_{\{u\preceq_i v\}} .
$$
Se obtiene entonces
$$
-J_i^r J_i^s+J_i^r\sum_{v\ne i} B^s_{iv}
 +J_i^s B^r_{i,i+1}-\sum_{u\preceq_i v}B^r_{iu} B^s_{iv}
$$
para ese término. Sumando los lineales y usando $R_i^s=a_i^s+\sum_{v\ne i}B^s_{iv}-J_i^s$ se prueba (CircularTres).

### 27.2. Consecuencias para una sola pendiente

Sea $D=\mathscr D_P(r)$, $R_i=a_i(\Phi_i h)$ y $B_i^*=\sum_{j\ne i} B_{ij}$. Con la misma rama en ambos argumentos, el término derecho de (CircularTres) se anula y resulta
$$
\boxed{\displaystyle
\mathbb E\sum_i\left\{\tfrac12(B_i^*)^2+
 \tfrac12\sum_{j\ne i}B_{ij}^2+
 J_i(a_{i+1}-B_{i,i+1})\right\}
=\mathbb E\sum_i J_i R_i.}
\tag{BalanceTres}
$$
Todos los términos son no negativos. Además
$$
\boxed{\displaystyle
\mathbb E\sum_i\left[J_i^2+(B_i^*)^2+R_i^2+
 \|a(\Phi_i h)-a(h)\|_{\ell^2}^2\right]\le C D.}
\tag{NormaTres}
$$
La constante es absoluta. En efecto la identidad del cuadrado aplicada a $\sum_j a_j^2$ da
$$
\mathbb E\sum_i\|a(\Phi_i h)-a(h)\|_{\ell^2}^2
=2\mathbb E\sum_i(a_i-a_{i+1})J_i\le2\sqrt D\,\left(\mathbb E\sum_i J_i^2\right)^{1/2}.
$$
Por $J_i=a_{i+1}(\Phi_i h)-a_{i+1}+B_{i,i+1}$ y $0\le B_{i,i+1}\le a_{i+1}$, si $x^2=\mathbb E\sum_i J_i^2$, entonces $x^2\le4\sqrt D\,x+2D$. Quedan acotadas las normas cuadráticas del flujo y las diferencias. Para terminar usamos $R_i=a_i+(a_i(\Phi_i h)-a_i)$ y $B_i^*=R_i-a_i+J_i$.

Cuando los gradientes son enteros en ambos perfiles, con $q_i=1+\max(h_i,h_{i-1})+b_i$ y $M=F(h,b)$,
$$
R_i=\mathbb P_b(q_i\ge M).
$$
En efecto en una segunda marca en $i$ el candidato se incrementa en uno y el máximo anterior era $\max(M,q_i)$. Así la probabilidad condicional cuadrada de que el candidato llegue al menos al empate está controlada en suma por $C D$. La desigualdad inversa no se deduce de esta identidad, pues $\mathbb E_b(q_i-M)^+$ puede incluir amplitudes mayores que uno.

### 27.3. Palabras de longitud fija

Para una lista determinista $\omega=(i_1,\dots,i_n)$ de residuos permitiendo repeticiones, sea $\Phi_\omega=\Phi_{i_n}\cdots\Phi_{i_1}$ y
$$
A_\omega(h)=\mathcal F(\Phi_\omega h)-\mathcal F(h),\qquad
D_n=\max_{|\omega|=n}\mathbb E\sum_{d=1}^P A_{\omega+d}(h)^2 .
$$
Aquí $\omega+d$ traslada todos los nombres en la palabra. Cada $A_\omega$ está entre cero y $nV_r$ por (MasaTres), y $D_1=D$. Vale con una constante absoluta $C$
$$
\boxed{\displaystyle
D_n\le C^{n-1}((n-1)!)^2 D.}
\tag{PalabraTres}
$$
En efecto, con $\omega j$ para añadir una marca al final y $j\omega$ para añadirla al inicio,
$$
\mathcal L A_\omega
=\sum_{j\in I_\omega}(A_{j\omega}-A_{\omega j}),
$$
donde $I_\omega$ es la unión de los sitios de la palabra con sus dos vecinos. Se restan las dos identidades de deriva $V_r$ en $h$ y $\Phi_\omega h$, y fuera de $I_\omega$ todas las marcas conmutan con la palabra. Con $\Delta_j A_\omega=A_\omega(\Phi_j h)-A_\omega(h)$, la identidad del cuadrado y Cauchy–Schwarz dan
$$
\mathbb E\sum_{d,j}|\Delta_j A_{\omega+d}|^2
\le 4 |I_\omega|\sqrt{D_n D_{n+1}}\le12n\sqrt{D_n D_{n+1}}.
$$
En el lado derecho, para cada $j\in I_\omega$ se traslada ese mismo $j$ por $d$ al sumar las palabras y se usa la definición de $D_{n+1}$. Como $A_{j\omega}=A_\omega+\Delta_j A_\omega+a_j$, se sigue
$$
D_{n+1}\le3D_n+36n\sqrt{D_n D_{n+1}}+3D .
$$
El máximo $D_n$ es no decreciente porque el valor no disminuye al agregar una marca al final. Resolver la desigualdad cuadrática y luego iterar prueba (PalabraTres).

Por ejemplo, para $m\ge0$ entero y cualquier torsión real,
$$
\mathbb E_h\sum_i\big[\mathbb P_b(q_i\ge M-m)\big]^2
\le C^{m+1}((m+1)!)^2 D .
$$
Basta repetir $m+2$ veces el mismo sitio. Si $q_i\ge M-m$, el último candidato es $q_i+m+1\ge M+1$. Esta cota admite cualquier profundidad fija, pero la dependencia en $m$ impide aplicarla directamente a profundidades crecientes a escala de las fluctuaciones.

### 27.4. Mejora a crecimiento a lo sumo exponencial en la longitud

La dependencia factorial de (PalabraTres) se puede eliminar, sin hipótesis adicionales. El punto es estudiar una sola conexión no local entre dos filas. Para $n\ge1$ y $0\le d\le n$ definimos
$$
G_{i,d,n}(h)=\mathbb E_b[h_i+n+b_{i+d}-F(h,b)]^+,\qquad
X_n=\max_{0\le d\le n}\left(\mathbb E_h\sum_i G_{i,d,n}(h)^2\right)^{1/2}.
$$
El subíndice $i$ recorre un período y $i+d$ se lee en el levantamiento. Mostramos con $C$ absoluto
$$
\boxed{\displaystyle
X_n\le C^n\sqrt D,\qquad D_n\le C^{2n}D.}
\tag{ConexionTres}
$$
Se puede aumentar la misma constante para las dos afirmaciones. La primera cota en $n=1$ vale con constante uno porque $G_{i,0,1}\le a_i$ y $G_{i,1,1}\le a_{i+1}$. Además $X_n$ es no decreciente, aumentando el premio de la misma conexión.

Fijemos $d,n$ y para abreviar pongamos $G_i=G_{i,d,n}$. Sea $T_i$ el operador que sólo agrega en $i+d$ la opción $h_i+n$, tomando el máximo con el valor anterior y trasladando la actualización por períodos. Entonces $G_i=\mathcal F(T_i h)-\mathcal F(h)$ y $T_i$ conmuta con $\Phi_j$ excepto posiblemente en $j\in I_i=\{i,i+d,i+d+1\}$ módulo $P$. En efecto sólo puede cambiar la fila de entrada de $T_i$ o puede consultarse o actualizarse su fila de salida. Como en §27.3 resulta
$$
\mathcal L G_i=\sum_{j\in I_i}\big(\mathcal F(T_i\Phi_j h)-\mathcal F(\Phi_j T_i h)\big).
$$
El operador $T_i$ preserva el orden, luego $\mathcal F(T_i\Phi_j h)\ge\mathcal F(T_i h)$. Al aplicar la identidad del cuadrado y sumar en $i$ obtenemos
$$
\mathbb E_h\sum_{i,j}(\Delta_j G_i)^2
\le2\mathbb E_h\sum_i G_i\sum_{j\in I_i} a_j(T_i h).
$$
A período fijo los momentos son finitos por §1. En una marca en $j$, el candidato nuevo respecto de $T_i h$ tiene, además de las opciones desde $h$, a lo sumo las opciones de extender la conexión de premio $n$ a $i+d$ o a $i+d+1$ con premio $n+1$. El máximo que se resta no es menor que $F(h,b)$. En consecuencia
$$
a_j(T_i h)\le a_j(h)+G_{i,d,n+1}(h)+G_{i,d+1,n+1}(h).
$$
Esto vale también si la conexión cruza el período varias veces porque el premio evaluado en las dos alturas de torsiones opuestas es invariante al trasladar ambas por el mismo período. Por Cauchy–Schwarz, sumando las tres traslaciones posibles de $j$ respecto de $i$,
$$
\mathbb E_h\sum_{i,j}(\Delta_j G_i)^2\le C_0 X_n(\sqrt D+X_{n+1}).
$$

Al anteponer a la conexión una marca en $i$ se generan tanto la conexión desde $i$ de premio $n+1$ como la de ese premio desde $i-1$ hasta $i+d$. Por ello
$$
\max(G_{i,d,n+1},G_{i-1,d+1,n+1})
\le \mathcal F(T_i\Phi_i h)-\mathcal F(h)
=G_i+\Delta_i G_i+a_i .
$$
Se cubren así todos los desplazamientos de $0$ a $n+1$ al variar $d$. Tomando normas resulta
$$
X_{n+1}\le X_n+\sqrt D+\sqrt{C_0 X_n(\sqrt D+X_{n+1})}.
$$
La desigualdad cuadrática da $X_{n+1}+\sqrt D\le C_1(X_n+\sqrt D)$, que prueba la primera parte de (ConexionTres).

Para una palabra de $n$ marcas, toda opción que supera el máximo original utiliza alguna marca, y su primer sitio de cobro es uno de los $n$ residuos de la palabra. Su origen es ese sitio o su predecesor, el desplazamiento está entre cero y $n$ y el premio es a lo sumo $n$. Por tanto $A_\omega$ se acota por la suma de a lo sumo $2n(n+1)$ funciones $G_{i,d,n}$, incluyendo las conexiones no realizables si hace falta. La desigualdad triangular para las traslaciones de la palabra da $\sqrt{D_n}\le2n(n+1)X_n$, como se quería.

## 28. Un rival distante del ganador en dos máscaras

**Teorema sin (CU).** En el período $P$ con las leyes de §24, escribamos $S_i=h_i+b_i$, $M=\max_i S_i$, y $d(i,j)$ para la distancia en el ciclo. Para un entero $1\le R\le\lfloor P/2\rfloor$ y un real $z\ge0$ definimos
$$
q_i(R,z;h)=\mathbb P_b\{S_i=M,\ \exists j:\ d(i,j)\ge R,\ S_j\ge M-z\}.
$$
La constante en la siguiente estimación es absoluta:
$$
\boxed{\displaystyle
\mathbb E_h\sum_i q_i(R,z;h)^2\le \frac{C(1+z)^2}{R}.}
\tag{RivalTres}
$$
Se aceptan todos los ganadores en un empate y las torsiones pueden ser reales. El número de competidores a distancia grande sólo entra mediante su existencia.

Para el caso entero bajo (CU), condicionemos en que los dos máximos con máscaras independientes y el mismo directo tienen el mismo ganador $I$ según alguna regla, con el mismo procedimiento de desempate en cada copia y auxiliares independientes. Por (Coincidencia) de [objetivo.md](objetivo.md) §16 también se puede exigir que ambos máximos sean únicos. Con $D=\mathscr D_P$ la probabilidad condicional de que en **alguna** de las dos máscaras exista un rival a distancia al menos $R$ y déficit a lo sumo $z$ es
$$
\boxed{\displaystyle
\le \frac{C_K(1+z)}{\sqrt{R D}} .}
\tag{RivalCond}
$$
Si se requiere un rival de ese tipo en **cada** máscara, la cota es $C_K(1+z)^2/(R D)$. En efecto el denominador de la probabilidad condicional es al menos $c_K D$ y la probabilidad del suceso conjunto con un rival en la primera máscara se acota por
$$
\mathbb E_h\sum_i q_i(R,z;h)\,\mathbb P_b(S_i=M)
\le \sqrt D\left(\mathbb E_h\sum_i q_i(R,z;h)^2\right)^{1/2}
$$
porque $\mathbb P_b(S_i=M)\le a_i(h)$. Con rivales en ambas se usa (RivalTres) directamente. El resultado condicional depende de (Coincidencia), pero la estimación (RivalTres) no utiliza ni (Profundidad) ni (CercaDos).

### 28.1. La variación total de un conjunto de ventanas

Sea $m=\lfloor P/2\rfloor$, $W_l=\{l,\ldots,l+m-1\}$, con índices cíclicos, y para $y\ge0$
$$
F_{l,y}(h,b)=\mathbf1_{\{\max_{j\in W_l} S_j\ge M-y\}},\qquad
g_{l,y}(h)=\mathbb E_b F_{l,y}(h,b).
$$
El insumo de la prueba es
$$
\boxed{\displaystyle
\sum_l \mathbb E_h |\mathcal L g_{l,y}(h)|\le C,}
\tag{VentanasTres}
$$
uniformemente en $y$, donde $\mathcal L$ es el generador de la línea directa.

Para comprobarlo tomamos una losa de longitud $T=P/100$, la entrada directa estacionaria a tiempo cero y la máscara estacionaria a tiempo $T$, independientes de los relojes de la losa y entre sí. Avanzamos $h(s)$ con los relojes hasta $s$ y formamos $b(s)$ al trasponer en orden inverso los posteriores a $s$. A tiempos deterministas sus gradientes son independientes, con las leyes ordinarias respectivas. La identidad del máximo con una marca traspuesta muestra que $M(h(s),b(s))$ es constante en los cortes. Denotemos por $\Psi_i$ la marca traspuesta.

Para cada $l$ sea $V_l$ la variación total en $0\le s\le T$ de $F_{l,y}(h(s),b(s))$. El proceso sólo puede variar en las épocas de marca. Por la fórmula de inserción de Poisson,
$$
\mathbb E V_l=T\sum_i
\mathbb E_{h,b}
\left|F_{l,y}(\Phi_i h,b)-F_{l,y}(h,\Psi_i b)\right| .
$$
En efecto al insertar una marca en un tiempo determinista, los perfiles obtenidos con los relojes estrictamente anteriores y estrictamente posteriores son independientes. Los dos lados de la marca evalúan las dos expresiones indicadas. Se puede justificar la fórmula también condicionando por el número de marcas con tiempos uniformes y nombres uniformes independientes. Por estacionariedad de los gradientes de $b$,
$$
\mathcal L g_{l,y}(h)=
\sum_i\mathbb E_b\left[F_{l,y}(\Phi_i h,b)-F_{l,y}(h,\Psi_i b)\right].
$$
Así basta acotar $\mathbb E\sum_l V_l\le C P$. No se supone que la máscara retrocediendo sea previsible en el tiempo directo.

Fijemos la realización. Consideremos el conjunto de todos los caminos completos cuyo premio, sumado a la altura inicial de su origen y a la máscara final en su destino, alcanza al menos $M-y$. Es un conjunto fijo para todos los cortes. Se toma un solo levantamiento de cada origen, entre $0$ y $P-1$, pues trasladar un período todo el camino conserva el premio total. En tiempo finito hay una cantidad finita de decisiones. Por la concatenación de los dos óptimos en cada sitio,
$$
F_{l,y}(h(s),b(s))=1
\quad\Longleftrightarrow\quad
\text{algún camino de ese conjunto ocupa una fila de } W_l
\text{ en el corte } s .
$$
Se interpreta el lado posterior de una marca para el valor en la marca y el anterior para el límite por la izquierda. No se eligió un solo óptimo ni se impuso unicidad.

Para $P$ grande dividimos los orígenes en ocho intervalos consecutivos de tamaños a lo sumo $\lceil P/8\rceil$. Salvo un evento de probabilidad $\le C e^{-cP}$, **todo** camino desde cualquiera de esos orígenes avanza a lo sumo $P/8$ veces durante la losa. En efecto la cadena que avanza en la primera marca de cada nueva fila domina todos los desplazamientos desde su origen. Su total es Poisson de media $P/100$ y basta una unión sobre los $P$ orígenes. En el éxito, todos los caminos de un mismo grupo permanecen en un intervalo levantado de diámetro a lo sumo $P/4+1<m$. Para un grupo no vacío de los caminos de premio suficiente, sean $a(s),b_*(s)$ las posiciones mínima y máxima en la recta. Ambas son no decrecientes, pues cada trayectoria lo es. Los índices $l$ de las ventanas que toca el grupo son exactamente la proyección de
$$
[a(s)-m+1,\ b_*(s)]\cap\mathbb Z .
$$
En efecto cada posición $x$ aporta los índices de $[x-m+1,x]$ y los intervalos se solapan por la cota del diámetro. La suma sobre $l$ de las variaciones de esas indicadoras se acota por el avance total de los dos extremos, por comparación de las diferencias simétricas antes de proyectar. Es a lo sumo $C P$ por grupo. La variación de la unión de los grupos no supera la suma de sus variaciones, también cuando un grupo es vacío. Así se obtiene la cota en el éxito. En el fallo basta $P$ veces el número total de épocas de marca, de ley Poisson de media $PT$ antes de restringir al fallo. Cauchy–Schwarz y el error exponencial dan una contribución acotada. Para períodos acotados se usa directamente la misma cota sin el evento. Esto prueba (VentanasTres).

### 28.2. Energía de un máximo recortado en una ventana

Definimos
$$
G_l(h)=\int_0^{z+1}g_{l,y}(h)\,dy
=\mathbb E_b\left[z+1+\max_{j\in W_l}S_j-M\right]^+ .
$$
Por (VentanasTres) y $0\le G_l\le z+1$,
$$
\mathbb E_h\sum_{l,i}\big(G_l(\Phi_i h)-G_l(h)\big)^2
=-2\mathbb E_h\sum_l G_l\,\mathcal L G_l
\le C(z+1)^2.
$$
Se usó estacionariedad del perfil directo y la fórmula del cuadrado, sin evolución de la máscara en esta identidad.

Cuando $i\notin W_l$, el máximo interior no cambia en una marca de $i$ y el completo no disminuye. Si además $S_i=M$ y hay en $W_l$ un sitio con $S_j\ge M-z$, el máximo completo sube en al menos uno y el recorte anterior valía al menos uno. Por tanto
$$
G_l(h)-G_l(\Phi_i h)
\ge\mathbb P_b\left\{S_i=M,\ \max_{j\in W_l} S_j\ge M-z\right\}
\quad(i\notin W_l).
$$
El signo fijo impide cancelación al promediar sobre $b$. Para cada $i$ las $R$ ventanas con inicios $i+1,\ldots,i+R$ contienen todas las filas $i+R,\ldots,i+m$ y excluyen $i$. Se usan también las $R$ ventanas reflejadas respecto de $i$, sin reflejar la ley. Al sumar los cuadrados se paga a lo sumo dos veces cada par $(l,i)$. Las dos porciones cubren todas las filas a distancia de grafo al menos $R$. La cota de la energía y $(a+b)^2\le2a^2+2b^2$ dan (RivalTres).

**Escalas.** Por ejemplo, si en una sucesión $D\sqrt P\to\infty$, para $R$ una fracción fija del período y $z=O(P^{1/4})$ el lado derecho de (RivalCond) tiende a cero. A profundidad acotada ya basta $R\ge c\sqrt P$. Estas conclusiones son bajo el condicionamiento especificado. No dan la probabilidad de que ambos ganadores coincidan.

## 29. Etiquetas y cambio de la ley de observación en la masa

**Resultado condicional al fallo.** Usamos las notaciones y el acoplamiento de [objetivo.md](objetivo.md) §§14 y 18. Si bajo (CU) falla la potencia cúbica, consideramos la sucesión de (Separar), con $P\asymp\sqrt{tH}$, $l-k\asymp H$, $H/\sqrt P\to\infty$, y $\rho$ la pendiente del récord. Acoplamos todas las masas enteras desde $k-\lceil 2H\rceil$ hasta $l+\lceil 2H\rceil$ en un equilibrio directo ordenado. Las estimaciones siguen valiendo si ese intervalo se amplía en cualquier múltiplo fijo de $H$. Escribimos
$$
d^j_i=u^{j+1}_i-u^j_i,\qquad
B=H/\sqrt t,\qquad
\mathcal E=\sum_{j=k}^{l-1}\mathbb E\sum_i (d^j_i)^2 .
$$
Aquí $u_i^j$ es la respuesta armónica de la masa $j$, o sea $a_i$ de §24. Se tiene
$$
\mathcal E\asymp H/t,\qquad
\max_j\mathbb E\sum_i (u_i^j)^2\le C B^2
\tag{EscalaEtiqueta}
$$
en la ampliación fijada para la segunda cota. Para sucesos arbitrarios $F(j,i)$ en la ley conjunta directa definamos
$$
Q_*(F)=\frac{1}{HB^2}
\mathbb E\sum_{j=k}^{l-1}\sum_i(u_i^j)^2\mathbf1_{F(j,i)},\qquad
Q_\partial(F)=\frac1{\mathcal E}
\mathbb E\sum_{j=k}^{l-1}\sum_i(d_i^j)^2\mathbf1_{F(j,i)} .
$$
Así $Q_\partial$ es una probabilidad. Su marginal en $j$ pondera por el coeficiente de varianza $\mathcal T_j$ de (VarEtiqueta). $Q_*$ es una medida finita de masa acotada. La estimación de transferencia es
$$
\boxed{\displaystyle
Q_\partial(F)\le C\left(H^{-1}+Q_*(F)^{1/3}\right).}
\tag{CambioEtiqueta}
$$
En particular se puede usar [vueltas.md](vueltas.md) §6 (HuecoBilateral) también bajo el sesgo por los **cuadrados de las diferencias**. Para $g_P$ cualquier entero positivo con $g_P=o(H)$ se obtiene
$$
\boxed{\displaystyle
\lim_{\delta\downarrow0}\limsup_{\rm récord}
Q_\partial\!\left\{\sum_{|x-i|\le\lfloor\delta P\rfloor}
 (\eta_x^{j+g_P}-\eta_x^{j-g_P})>0\right\}=0 .}
\tag{HuecoEtiqueta}
$$
La etiqueta de la clase $j+1$ es una de las unidades ausentes en el arco. Se trata aquí de la respuesta al ensayo de una marca en $i$ y del estado anterior al ensayo. No se está observando la posición de la unidad a un tiempo de transmisión suyo.

### 29.1. Aproximar el cambio por dos secantes

Las constantes pueden depender del múltiplo fijo de $H$ de la ampliación. El control de (EscalaAnillo) de [objetivo.md](objetivo.md) §18, con pendiente a distancia $O(H/P)$ de $\rho$, vale allí con momentos de orden dos en la cota de oscilación. En efecto el árbol de puentes simultáneos se aplica con un momento superior a tres y las excepciones de acceso admiten cualquier potencia inversa, como en [cruces.md](cruces.md) §3 (Rango). En la duración $w\asymp t$ elegida en (EscalaAnillo) se tienen $P\asymp R_w$ y $B_w\asymp H$, con $P\ge K R_w$. Así tanto la oscilación inicial como los errores de crecimiento simultáneos desde la recta tienen segunda norma $O(H)$. Por contracción y covariancia de $\mathcal H_j$ ante adición de constantes, y centrando por la media como en §24.2, se deduce $D_j\le C H^2/t$ por (VarTres). En ese argumento el mínimo desde la recta se controla desde un origen fijo y usando todos los destinos módulo el período. Si falla el acceso simultáneo se usa el camino vertical y se paga el error $O(w)$ con la probabilidad de fallo.

Además, las pendientes de soporte de $v_P$ en esa ampliación varían en $O(H/P)$ por (EscalaAnillo), convexidad, (CU) y secantes de largo $H/P$. Para ello se admite una ampliación ulterior de ese mismo orden. Estos dos controles son independientes de la potencia crítica de presión. El minorante de $\mathcal E$ es (Separar) y Cauchy–Schwarz. El mayorante se obtiene con el refinamiento de [objetivo.md](objetivo.md) §18.2, que detallamos con dos desplazamientos de la malla.

En un intervalo de masas de largo comparable a $H$ que contiene $[k,l]$, interpolamos los vectores $u^j$ linealmente a paso entero. Sobre cada bloque completo de longitud diádica $m\le H$ llamamos $\bar d$ a la media de sus $m$ derivadas $d^j$. En cualquier lista de tales bloques disjuntos de la misma longitud se cumple
$$
\sum_{\text{bloques}}\ \sum_{j\ \text{en el bloque}} \|d^j-\bar d\|^2
\le C m H/P^2 .
\tag{RefinarEtiqueta}
$$
Un bloque $[a,a+m]$ usa los índices $a,\ldots,a+m-1$. La norma es en el espacio de Hilbert de §14 de la nota citada. Para verlo, en cada subdivisión en dos de un bloque de longitud $2n$ y centro $j$ se gana exactamente
$$
\frac{\|u^{j+n}+u^{j-n}-2u^j\|^2}{2n}
\le \tfrac72(V_{j+n}+V_{j-n}-2V_j)
$$
en la energía de la derivada, por (SegundaPendiente). Al mismo nivel la última suma sobre los centros es a lo sumo $C(n/P)(H/P)$ por el orden de las secantes de $v_P$. Sumando los niveles se obtiene (RefinarEtiqueta). Tomando $m\asymp H$ se cubre $[k,l]$ con un número acotado de bloques y la energía de sus medias es $O(B^2/H)$ por el mayorante de $D_j$. Esto prueba (EscalaEtiqueta), pues $H^2/P^2\asymp H/t$.

Para cada $m$ diádico con $4\le m\le H$ tomamos dos mallas de bloques de longitud $m$, una desplazada respecto de la otra en $m/2$. En cada malla incluimos todos los bloques que intersecan $[k,l)$, reteniendo sus extremos enteros, con lo que las dos listas entran en la ampliación. Para cada $k\le j<l$ elegimos un bloque $[a,b]$ de una de las listas con $j-a,b-j\ge m/4$. La media $\bar d=(u^b-u^a)/m$ verifica
$$
\begin{aligned}
\bar d&\le \frac{u^j}{j-a}+\frac{1}{j-a}\sum_{x=a}^{j-1}|d^x-\bar d|,\\
-\bar d&\le \frac{u^j}{b-j}+\frac{1}{b-j}\sum_{x=j}^{b-1}|d^x-\bar d| .
\end{aligned}
$$
Son cotas coordenada por coordenada que usan $u^a,u^b\ge0$. Resulta
$$
|d^j_i|\le \frac{4u^j_i}m+|d_i^j-\bar d_i|
+\frac4m\sum_{x=a}^{b-1}|d_i^x-\bar d_i| .
$$
Al sumar los cuadrados en $i,j$ e integrar, el costo de los dos últimos términos es $O(mH/P^2)$ por (RefinarEtiqueta) en las dos mallas y Cauchy–Schwarz en cada bloque. Para el primero conservamos la restricción a $F(j,i)$. Así
$$
Q_\partial(F)\le C\big((H/m)^2Q_*(F)+m/H\big).
$$
Elegimos $m$ diádico comparable a $\max(4,H Q_*(F)^{1/3})$ si $Q_*(F)\le1$, truncado por $H$. Para $Q_*(F)>1$ basta $Q_\partial(F)\le1$. Esto demuestra (CambioEtiqueta). El uso de dos secantes con extremos a ambos lados del sitio evita estimar una derivada mediante un nivel que puede ser cero.

### 29.2. Uso de los huecos bajo sesgo por contacto

Escribimos $F_\delta(j,i)$ para el evento en (HuecoEtiqueta). Para cada $a_0>0$, las masas $j$ con $D_j<a_0B^2$ aportan a $Q_*(F_\delta)$ a lo sumo $C a_0$. Entre las restantes se aplica (HuecoBilateral) uniformemente con $k_0=j$, $K_0=j-g_P$, $L_0=j+g_P$. Precisamos el rango de ese uso. Se tiene $|j/P-\rho|=O(H/P)$ por (Separar), $P\asymp\sqrt{tH}$ y $D_j\ge a_0 H^2/t$. Son los controles del centro que usa [vueltas.md](vueltas.md) §§5–6. En particular las cotas de secantes y segundas diferencias de (ModuloCov) se tienen alrededor de cada $j$ por §29.1, y las pendientes y los tiempos para (ModuloInterior) están en el margen de [cruces.md](cruces.md) §2. Las estimaciones de las masas vecinas en (NormaContacto) se obtienen por las mismas segundas diferencias y el mayorante de $D$ de §29.1, iterando la relación al doble. La prueba de (HuecoBilateral) no requiere que sea $j$ la masa obtenida por redondeo de la pendiente de (PuenteAlto). Si fallara la uniformidad podríamos seleccionar un centro en cada período de una subsucesión, con estos mismos controles y $g_P=o(H)$, contradiciendo esa prueba.

De ahí y (EscalaEtiqueta) obtenemos $\lim_{\delta\downarrow0}\limsup Q_*(F_\delta)\le C a_0$. Dejando $a_0$ tender a cero y usando (CambioEtiqueta) resulta (HuecoEtiqueta).

**Límite de la transferencia.** Una restricción sobre una máscara colocada dentro del promedio que define $u_i^j$ no es un suceso de $Q_\partial$ en esta prueba. Tampoco se sigue que una respuesta sea igual en masas consecutivas si los perfiles directos coinciden en una vecindad de $i$. Los adelantos de otros candidatos del máximo y el cambio de la ley de la máscara pueden alterar la respuesta.

### 29.3. Suprimir unidades próximas en las máscaras mediante secantes

Sí se puede suprimir una vecindad **menor** de las unidades de las máscaras, si antes se reemplazan las derivadas por secantes. Consideremos enteros $1\le R=o(H^2/P)$ y $RP/H\ll G\ll H$, donde ambas comparaciones indican cociente que tiende a cero. Esto admite $R\to\infty$ porque $H^2/P\to\infty$. En la segunda línea usamos un acoplamiento ordenado de máscaras de masas $j$ y $j+G$, independiente de los directos. Definimos
$$
\begin{aligned}
p^m_i&=M(\Phi_i h^m,b^m)-M(h^m,b^m),\\
A_{j,i}&=\{h^{j+G}-h^j\text{ es constante en }[i-R,i+R]\},\\
B_{j,i}&=\{b^{j+G}-b^j\text{ es constante en }[i-R,i+R]\}.
\end{aligned}
$$
La constancia se lee en el levantamiento y por separado para cada diferencia. Se tiene
$$
\boxed{\displaystyle
\sum_{j=k}^{l-1}\mathbb E\sum_i\left|
d^j_i-\frac{\mathbf1_{A_{j,i}}}G\,
\mathbb E_b[(p^{j+G}_i-p^j_i)\mathbf1_{B_{j,i}}]\right|^2
=o(\mathcal E).}
\tag{SecanteEtiqueta}
$$

Primero, la sustitución de $d^j$ por $(u^{j+G}-u^j)/G$ cuesta $O(GH/P^2)$ después de sumar en $j$. En efecto tomamos dos mallas como en §29.1 con $4G\le m<8G$, de modo que $[j,j+G]$ está incluido en un bloque de longitud $m$. Acotamos el error por la diferencia de $d^j$ con la media del bloque y por la media en $[j,j+G)$ de las diferencias con esa misma media. La suma de los cuadrados queda controlada por (RefinarEtiqueta) por Jensen, contando a lo sumo $G$ veces cada índice interior en los promedios de largo $G$. Este costo es $o(\mathcal E)$. Ahora la restricción a $A_{j,i}$ sólo añade un error de ese orden, por (HuecoEtiqueta) para la derivada original.

La escalera $b^{j+G}-b^j$ tiene saltos enteros no negativos que suman $G$ en un período. Por simetría cíclica $\mathbb P_b(B_{j,i}^c)\le 2RG/P$. Por Cauchy–Schwarz condicional y (TotalTres),
$$
\frac1{G^2}\mathbb E\sum_i
\left|\mathbb E_b[(p^{j+G}_i-p^j_i)\mathbf1_{B_{j,i}^c}]\right|^2
\le \frac{C R}{P G}=o(1/t).
$$
Basta sumar sobre $O(H)$ masas para terminar la prueba.

En $A_{j,i}\cap B_{j,i}$ la diferencia de las ganancias se anula si en ambas parejas hay un ganador previo de $M$ dentro de $[i-R,i+R]$. En efecto tanto los valores del candidato de la marca como los máximos en ese intervalo cambian por la misma constante. De modo que, en (SecanteEtiqueta), se podría restringir el promedio a parejas con un máximo necesariamente lejano en alguna de las dos masas. El radio alcanzado depende de $H^2/P$ y no es todavía proporcional a $P$.
