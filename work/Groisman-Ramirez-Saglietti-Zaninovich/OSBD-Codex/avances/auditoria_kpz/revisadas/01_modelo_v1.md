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

**Origen libre.** Fijado $r$, en una losa de duración $b$ sea $Z$ el mayor valor de $W_b(r)$ entre destinos en un bloque de ancho $w=\lceil\delta b\rceil$, usando el desplazamiento desde el origen de cada camino. Una losa ulterior de duración $2w$ conecta todos esos destinos al extremo derecho, con pérdida en el precio de a lo sumo $|r|w$ y probabilidad tendiente a uno por la ley del alcance. Así $Z/b\le v(r)+(2v(r)+|r|)\delta+o_{\mathbb P}(1)$ en sentido de cota superior. Las exponenciales de todo múltiplo fijo de $Z/b$ son uniformemente integrables al crecer $b$, por unión sobre $w$ destinos en (Palabras) para $l\ge 4\mathrm e b$.

En tiempo $t=Lb$, en $D_t\le 2t$, las listas de bloques de los destinos sucesivos son monótonas y el descenso total de índices es a lo sumo $3L/\delta$ para $\delta<1$. Hay $\le C_\delta^L$ listas por composiciones débiles, con bloque final fijo. Para cada lista determinista los $Z$ son independientes. Elegimos $\delta$ pequeño para que el costo adicional anterior sea menor que $\epsilon/4$, luego $\lambda$ grande y por último $b$ grande para que
$$
 \mathbb E\exp\{\lambda[Z/b-v(r)-\epsilon/2]\}\le (2C_\delta)^{-1}.
$$
La unión y Chernoff dan $2^{-L}$ más la cola de $D_t$. Alargar por permanencia al múltiplo siguiente con tolerancia interna menor trata los demás tiempos. En $D_t\le2t$ interpolamos desde una red finita de precios por Lipschitz. Esto prueba (Forma).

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

