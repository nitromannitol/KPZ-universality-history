# De los relojes al problema dual

## Geometría y acceso

En $\mathbb Z\times\mathbb R$ tomamos procesos de Poisson independientes $N_i$ de tasa uno en cada fila $i$. «Ordinario» designa un corte a tiempo determinista. Los estados en ese corte son independientes de los relojes posteriores, salvo indicación expresa. Los resultados uniformes en un compacto de pendientes se refieren a supremos de cotas o a sucesiones deterministas. Una estimación simultánea en el mismo ambiente se declara aparte.

Al sonar $i$ hacemos $h_i\gets1+\max(h_i,h_{i-1})$. Un camino en $[a,b]$ es constante por tramos, continuo por derecha y avanza sólo de $i-1$ a $i$ en una marca de $i$. Su premio $W$ suma una unidad por marca de su fila inmediatamente posterior a la marca, contando $(a,b]$. Incluye las permanencias. El máximo con filas extremas $i,j$ es $H_{a,b}(i,j)$, con valor $-\infty$ sin acceso. Reservamos $H^+$ para su parte positiva, que vale cero sin acceso. En una composición se usa siempre $H$. Con semilla en cero y observación en la columna $k$ numerada desde uno, el desplazamiento es $m=k-1$.

Al retroceder desde un extremo se cobra cada marca encontrada, eligiendo permanecer o retroceder una fila. Para retroceder lo más lejos se elige siempre lo segundo. Cada nueva fila se alcanza entonces a la mayor época posible. Así el alcance $D_t$ en duración $t$ tiene ley $\mathrm{Pois}(t)$ y se realiza cualquier cantidad menor de avances por permanencia tras el último. Análogamente, hacia adelante se puede ir lo más lejos usando siempre la primera llegada. Para el máximo $M_t$ de marcas cobrables hacia atrás desde un destino,
$$
 \mathbb P(M_t\ge l)\le 2^l\mathbb P(\mathrm{Pois}(t)\ge l)
             \le (2t)^l/l! .
 \tag{Palabras}
$$
En cada palabra de decisiones las esperas sucesivas son exponenciales independientes por exploración de lo aún no revelado. En particular $\mathbb E M_t\le C t$, $\|M_t\|_q\le C_q t$ para $t\ge1$ y hay momentos exponenciales a tiempo fijo. La primera cota usa directamente la serie si $t\le1$ y el corte $l=4\mathrm e t$ en otro caso.

La dependencia finita justifica por inducción
$$
 h_j(b)=\max_i\{h_i(a)+H_{a,b}(i,j)\}.
 \tag{Caminos}
$$
Para índices finales finitos y todo un intervalo temporal acotado basta mirar desde su extremo derecho, prolongando por permanencia. Esto da una realización simultánea. Partir en cualquier tiempo, asignando la marca de corte al primer tramo, da la composición por máximo más suma. Dos caminos de órdenes extremos invertidos se encuentran porque los saltos son unitarios y en distintas filas no hay anillos simultáneos. Se intercambian sus colas sin alterar la suma de premios, aun si uno saltó al punto de encuentro. Usaremos esta propiedad de cruce también en intervalos que sólo se solapan parcialmente, verificando el orden en el intervalo común.

## Potencial y semilla

Sean
$$
 W_t(r)=\max_m\{H_{0,t}(-m,0)+rm\},\quad
 v_t(r)=t^{-1}\mathbb E W_t(r),\quad v(r)=\sup_{t>0}v_t(r).
$$
Estas funciones de precio medio son convexas, no decrecientes, $1$-Lipschitz por $\mathbb E D_t=t$, y dominan $1+r^+$. El supremo es finito por (Palabras). La esperanza de $W$ es superaditiva al continuar desde un óptimo de la losa superior en la inferior independiente. Concatenando $\lfloor t/b\rfloor$ óptimos de duración $b$ y quedándose el resto se obtiene una suma de premios iid como minorante. Su ley de grandes números da $\mathbb P(W_t(r)/t<v(r)-\epsilon)\to0$ al elegir bien $b$. Por no negatividad y la cota de la media se obtiene convergencia en $L^1$, uniforme en compactos por la cota de Lipschitz en esa norma. Si al anclar en cero la altura inicial independiente satisface $h_{-m}(0)/m\to r$ casi seguramente, $J_0(t)/t=(h_0(t)-h_0(0))/t$ tiene el mismo límite en probabilidad, pues en $[0,2t]$ el error inicial máximo es $o(t)$ y $\mathbb P(D_t>2t)$ decrece exponencialmente.

Para $0<c<1$ definimos
$$
 G(c)=\min_{r\in\mathbb R}(v(r)-cr),\qquad
 I_c=[r_-,r_+]=\arg\min_r(v(r)-cr).
 \tag{Dual}
$$
Escribimos también $G_b$ al usar $v_b$. Los mínimos existen por la cota $1+r^+-cr$ y los minimizadores están en un compacto común para $c$ en un compacto interior. Por ello $G_b\to G$ localmente uniforme. La función $G$ es cóncava y continua. Sus derivadas por izquierda y derecha son $-r_-$ y $-r_+$. En efecto al aumentar $c$ todo nuevo minimizador es $\ge r_+$ por suma de las desigualdades de soporte y al volver a $c$ debe tender a $r_+$ por compacidad. Las mismas desigualdades encierran el cociente incremental. Por izquierda se usa el extremo menor.

Para $\epsilon>0$ y constantes positivas que pueden depender de los compactos y de $\epsilon$, valen
$$
 \begin{aligned}
 \mathbb P\{H_{0,t}(0,m)<t(G(m/t)-\epsilon)\}&\le C e^{-d t},\\
 \mathbb P\{W_t(r)>t(v(r)+\epsilon)\}&\le C e^{-d t}.
 \end{aligned}
 \tag{Forma}
$$
La primera es localmente uniforme en $m/t\in(0,1)$, la segunda en $r\in\mathbb R$. Dan el límite de la semilla con centro $tG(m/t)$ y, por (Palabras), el de $H^+/t$ en cada $L^p$ finito.

**Prescribir avances.** A dirección $w$ fija, en un minimizador para $G_b(w)$ las medias de los números mínimo y máximo de avances óptimos, divididas por $b$, son las derivadas laterales de $v_b$, por dominación por $D_b$. Sorteemos entre ambos con una probabilidad fija para que las medias de avances y de marcas sean $wb,bG_b(w)$. En $\lfloor(1-\delta)t/b\rfloor$ bloques sucesivos hacia atrás los pares son iid con momentos exponenciales. Para $m/t$ suficientemente próximo a $w$ el defecto de avances queda entre $w\delta t/2$ y $(1+w)\delta t/2$, salvo error exponencial por Chernoff. En el tiempo sobrante se completa, con el mismo tipo de error por la ley de $D$. El premio acumulado es al menos $(1-\delta)t G_b(w)-o_b(t)-\epsilon t/4$ salvo error exponencial, donde basta el redondeo de un bloque para $o_b(t)$. Se eligen $b$ grande y $\delta$ pequeño y se aplica continuidad y recubrimiento finito.

## Concentración desde la recta a todo precio

Probaremos el segundo renglón de (Forma) en una versión bilateral que necesitaremos incluso para pendientes no acotadas. Ponemos $a=(1+|r|)^{-1}$, $\lambda=ar$ y escalamos todas las alturas por $a$, de modo que se pagan $a$ por marca, la entrada es $-\lambda i$ y $m(t)=\mathbb E[aW_t(r)]\le C t$ por (Palabras).

**Cota puntual del flujo.** Los gradientes $X_i=h_{i-1}-h_i$ en esta escala envían $f_a(x)=a+x^+$ y retienen $\min(0,x)-a$. Por compensación y traslación $\mathbb E X_i(t)=\lambda$ y $m'(t)=\mathbb E f_a(X_0(t))$. La continuidad de las medias se sigue de la ausencia de marcas a tiempo fijo y dominación en intervalos acotados por (Palabras), prolongando por permanencia. Escribamos $D(t)=\mathbb E|X_0(t)-\lambda|$. En dos evoluciones acopladas por los mismos relojes, de ley conjunta invariante por traslación, la discrepancia absoluta media por fila no aumenta. En efecto los dos fragmentos de la discrepancia tienen el mismo signo débil y, tras sumar el cambio propio y el de la llegada por compensación, queda sólo la pérdida por cancelación. El argumento vale para gradientes reales integrables con flujos localmente integrables.

Comparando durante $s$ la evolución desde el estado de tiempo $t-s$ con la iniciada en la recta, por la desigualdad triangular obtenemos $D(t)\le D(t-s)+D(s)$. Además
$$
 D(s)=2\mathbb E(X_0(s)-\lambda)^+\le2m'(s)+2|\lambda|.
$$
Integrar la subaditividad en $0\le s\le t$ da $tD(t)\le4m(t)+4t|\lambda|$. Así $0\le m'(t)\le C_0$ con $C_0$ absoluto, sin suponer un equilibrio para el precio.

**Cuerda de la exponencial.** Para una lista $A$ de soporte viable finito no vacío, completada por $-\infty$, sea $V_s(A)=\mathbb E\max_i(A_i+h_i(s))$. Al revelar los relojes al revés una marca de $i$ aplica $R_i$ dado por
$$
 A_i\gets A_i+a,\qquad A_{i-1}\gets \max(A_{i-1},A_i+a)
$$
con valores anteriores a derecha. Es la operación adjunta a actualizar $h_i$ en el máximo. Por compensación en las filas del soporte y traslación de los gradientes,
$$
 0\le p_i=V_s(R_i A)-V_s(A)\le m'(s),\qquad
                     \sum_i p_i=\partial_s V_s(A).
$$
Son medias de los incrementos directos del máximo. La derivabilidad se justifica como para $m$. Para $\theta\ne0$ tomemos la constante $b_\theta=(e^{\theta C_0}-1)/(\theta C_0)>0$. Por la cuerda en $[0,C_0]$, para ambos signos de $\theta$,
$$
          \sum_i(e^{\theta p_i}-1)\le b_\theta\theta\,\partial_s V_s(A).
$$
Desde la lista de único valor cero en la fila cero, revelamos durante $0\le u\le t$ los relojes hacia atrás. El proceso $\exp\{\theta V_{b_\theta(t-u)}(A_u)\}$ tiene deriva no positiva por la última desigualdad. Se detiene al llegar a un número fijo de marcas activas y se aplica Fatou al retirar el corte, válido por el alcance y la finitud de las marcas en el cono. El valor de $V$ en el extremo final es $aW_t(r)$ y en el inicial es $m(b_\theta t)$. Como $|b_\theta-1|\le C|\theta|$ para $|\theta|\le1$ y $m$ es Lipschitz,
$$
         \log\mathbb E e^{\theta(aW_t(r)-m(t))}\le C\theta^2 t .
 \tag{Recta}
$$
Para el signo positivo podemos sustituir $m(t)$ por $ta v(r)$, obteniendo (Forma) por Chernoff.

**Sesgo.** Para $0<\theta\le\theta_0$ pequeño sea
$$
 S(t)=\sum_{n\ge0}\mathbb E e^{\theta a(H_{0,t}(-n,0)+rn)} .
$$
Es finito por (Palabras) y submultiplicativo por (Caminos), mayorando el máximo de exponentes por su suma antes de separar las losas. Como $S(kt)\ge e^{\theta m(kt)}$, resulta $S(t)\ge e^{\theta atv(r)}$. Para $t\ge1$ los términos con $n>Dt$ contribuyen a lo sumo $e^{-t}$ si $D$ es grande. La suma en el ambiente con destino común se acota allí por $(1+M_t)e^{\theta M_t}\mathbf1_{\{M_t>Dt\}}$ usando $a+|\lambda|=1$. Los demás términos suman a lo sumo $(1+Dt)e^{\theta m(t)+C\theta^2t}$ por (Recta). Tomando $\theta$ un múltiplo pequeño de $\sqrt{\log(\mathrm e+t)/t}$ se obtiene
$$
      0\le atv(r)-m(t)\le C\sqrt{t\log(\mathrm e+t)}.
$$
Por Chernoff en (Recta), absorbiendo el sesgo con un prefactor para umbrales menores que el doble de esa cota,
$$
 \mathbb P\{|W_t(r)-tv(r)|>(1+|r|)z\}
     \le C(1+t)\exp\{-d\min(z^2/t,z)\},\quad t\ge1,\ z\ge0 .
 \tag{Afín}
$$
Todas las constantes de este apartado son absolutas.

## Propiedades de los precios extremos

Para todo $r$ finito, $v(r)>1$. En duración uno se puede elegir entre quedarse en cero y usar la fila $-1$ hasta la primera marca de cero posterior a $1/2$. En el evento de que exista esa marca la ganancia es al menos $r+N_{-1}(0,1/2]-N_0(0,1/2]$. Ese evento es independiente de la diferencia, cuya parte positiva tras sumar $r$ tiene media positiva.

Además $v(r)\to1$ cuando $r\to-\infty$. En $M_t\le Dt$ con $D$ grande, una opción ganadora para $r<0$ hace a lo sumo $Dt/|r|$ avances. Para $l=\lceil(1+\epsilon)t\rceil$ la probabilidad de cobrar $l$ en esas condiciones se acota por
$$
 \mathbb P\{\mathrm{Pois}(t)\ge l\}\sum_{a\le Dt/|r|}\binom la .
$$
La tasa logarítmica en $t$ del segundo factor se hace arbitrariamente pequeña por $\binom la\le(\mathrm e l/a)^a$ para $a>0$. El primer factor y la excepción de $M_t$ son exponencialmente pequeños. El límite de $W_t/t$ da la afirmación. En particular toda subderivada de $v$ a precio finito es estrictamente positiva.

## Cálculo con listas de Poisson

Usaremos sin cambio de ley implícito tres operaciones. Para marcas en una región determinista de medida finita $\Lambda$, la densidad de una lista sin orden de $k$ puntos es $e^{-\Lambda}\prod_{\ell=1}^k \lambda(dx_\ell)/k!$, con $\lambda$ la medida de intensidad. Distinguir un punto y cancelar el factor $k$ prueba la identidad de Mecke
$$
 \mathbb E\sum_{x\in N}F(x,N)
   =\int\mathbb E F(x,N+\delta_x)\,\lambda(dx).
 \tag{Inserción}
$$
Vale por agotamiento y condicionamiento exterior para funciones no negativas y por integrabilidad absoluta para las demás. Se itera para puntos distintos. Si el integrando sólo lee el pasado estricto en el punto, se omite la inserción en el segundo miembro. Para un cambio a intensidad $(1+\gamma)\lambda$ en esa región el cociente de densidades es $e^{-\gamma\Lambda}(1+\gamma)^{N}$ y su segundo momento es $e^{\gamma^2\Lambda}$.

Para ensayos crecientes por adición de marcas tenemos asociación positiva y la cota
$$
 \mathbb P(\text{hay sublistas disjuntas que dan }A_1,\ldots,A_d)
                      \le\prod_\ell \mathbb P(A_\ell).
 \tag{BK}
$$
Damos los detalles para regiones finitas y ensayos medibles. En bits independientes la asociación se obtiene condicionando sucesivamente por el último bit y usando la covarianza de dos funciones monótonas de un bit. Para dos ensayos y parámetro $p\le1/2$ del último bit, escribamos $A_i,B_i$ para sus secciones, $C_{ij}=A_i\mathbin{\square} B_j$ para ocurrencia disjunta en los demás bits y $a_i,b_j$ para sus probabilidades marginales. Los certificados usan sólo unos por monotonía. La sección cero es $C_{00}$ y la sección uno se incluye en $C_{10}\cup C_{01}$ cuya intersección contiene $C_{00}$. Por inducción la probabilidad total es a lo sumo
$$
 (1-2p)a_0 b_0+p(a_1 b_0+a_0 b_1)
 \le [(1-p)a_0+p a_1][(1-p)b_0+p b_1],
$$
pues la diferencia es $p^2(a_1-a_0)(b_1-b_0)$. La inducción arranca sin bits. Se itera tomando la unión de los certificados ya elegidos.

Condicionemos ahora en una lista de intensidad $m\lambda$ y retengamos cada marca con probabilidad $1/m$, $m\ge2$. La probabilidad condicional de cada ensayo converge en $L^2$ a su probabilidad ordinaria. En efecto dos retenciones independientes dada la lista tienen partes propias independientes y parte común de intensidad $\lambda/m$. Reponer las partes faltantes con dos copias privadas cuesta en probabilidad a lo sumo $3\Lambda/m$. Esto prueba la convergencia del segundo momento y permite pasar en el producto de probabilidades condicionales. Así resultan asociación y (BK), incluso para ensayos repetidos. Si intervienen caminos con tiempos libres, se enumeran en el recinto finito las marcas que se exige cobrar y las elegidas para saltar. Los tiempos extremos satisfacen desigualdades afines estrictas o débiles, verificando los tubos también a ambos lados de los saltos. La factibilidad se decide por eliminación de los extremos. El uso de certificados positivos se justifica porque las marcas añadidas se pueden cobrar permaneciendo en la fila.

