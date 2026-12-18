# El frente accesible y la pendiente crítica de OSBD

Candidata para revisión adversarial de D07, 15 de diciembre de 2026, Santiago. Este archivo es independiente del argumento interior de identificación del campo.

## 1. Resultado y alcance

Con las convenciones de los capítulos 01, 03 y 06, sean
$$
 r_* = \lim_{c\uparrow1}r(c),\qquad
 \beta=\lim_{a\to+\infty}(v(a)-a),\qquad
 F_t=H_{0,t}(-D_t,0).
$$
Aquí $D_t$ es el máximo número de avances posibles al retroceder desde el destino cero. En $F_t$ se maximiza el premio **entre todos los caminos** con ese origen. El camino que retrocede en cada marca determina el origen, pero puede no maximizar el premio. El origen es accesible, de modo que para $F_t$ no hay distinción con $H^+$. En todos los problemas de maximización se mantiene $H=-\infty$ sin acceso.

A tiempo ordinario cero en la recta entera, ponemos todos los gradientes $\eta_i=h_{i-1}-h_i$ iguales a $+\infty$ a tiempo $-T$ y los evolucionamos con los mismos relojes para todo $T$. Escribimos $U_i^T$ para el resultado y $U_i=\lim_{T\to\infty}U_i^T$.

**Proposición.** Sin (CU), con los insumos de los capítulos 01, 03 y 06, hay finitud casi segura de $U_i$ y se cumplen
$$
 \frac{F_t}t\longrightarrow\beta=1+\mathbb E U_0^- =\lim_{c\uparrow1}G(c)
       \quad\text{en }L^1,
 \qquad
 U_i=\lim_{c\uparrow1}\eta_i^{r(c)},\qquad
 r_*=\mathbb E U_0\in\mathbb R\cup\{+\infty\}.
 \tag{Extremo}
$$
La igualdad de gradientes se refiere al acoplamiento por los relojes del pasado a lo largo de una sucesión determinista cofinal. Se obtiene también $\beta$ como velocidad del premio desde una semilla en la última fila accesible **hacia adelante**. Son afirmaciones de extremo a precio o dirección dados, sin estimar el error uniformemente al aproximarse al borde desde el interior.

En particular basta para D07 que
$$
      \sum_{k\ge1}\mathbb P(U_0\ge k)>\beta-1.
 \tag{Signo}
$$
La proposición identifica una única ley sin parámetro, construida desde arriba. No se presupone primer momento de su parte positiva. El signo estricto sigue pendiente en esta versión. El §6 incluye la ley de grandes números de la semilla en la ventana de acceso y el §7 da minorantes verificables mediante palabras finitas. El §8 añade una tasa condicional en el caso de extremo finito.

## 2. El estado desde arriba y la velocidad de la última fila

La marca en $i$ envía $f(x)=1+x^+$ a $i+1$ y retiene $R(x)=-1-x^-$ en $i$. En $+\infty$ envía $+\infty$ y retiene $-1$. La construcción en el cono finito se extiende por monotonía. El resultado al corte decrece con $T$ porque la entrada desde un pasado anterior está por debajo del estado todo infinito en $-T$. Domina al equilibrio de cualquier precio interior tomado en los mismos relojes. Por tanto no puede tender a $-\infty$ y su parte negativa está dominada por una variable integrable.

Para ver la finitud superior, fijemos $T$ y usemos primero gradientes iniciales constantes $a$ finitos. A cada destino $i$ corresponde una fila inicial mínima $b_i(T)$ dada por el camino que retrocede en cada marca. En el cono finito la altura final en $i$ vale $-a b_i(T)$ más el premio máximo desde $b_i(T)$ para $a$ suficientemente grande, dependiente de la realización. En consecuencia
$$
       U_i^T=+\infty \quad\Longleftrightarrow\quad b_{i-1}(T)<b_i(T).
$$
Esos dos caminos retroceden con tasa uno independiente hasta el encuentro y luego coinciden. La distancia es una caminata simétrica continua de tasa total dos, absorbida en cero. Para distancia inicial entera $d\ge1$ la probabilidad de no encontrarse hasta $t\ge1$ es a lo sumo $C d/\sqrt t$. En efecto, a $n$ pasos la reflexión en el primer toque de cero resta en la semirrecta las probabilidades de llegar desde $d$ y desde $-d$, dejando la masa de a lo sumo $2d$ enteros de una caminata desde cero. La masa máxima es $O((1+n)^{-1/2})$ por la cota binomial central. Se integra en el conteo Poisson de media $2t$, separando $n<t$. Ello da la finitud pedida. Los límites en tiempos separados son compatibles con la evolución por el cono finito y la eventual estabilización de cada entrada entera. Así $U$ es estacionario en tiempo y espacio, función de los relojes pasados e independiente del futuro.

Para la recta de gradientes constantes $a\ge0$, sea $X_i^a(s)$ la evolución en tiempo $s$. Por conservación y traslación tiene media $a$. Por compensación,
$$
       \mathbb E W_t(a)-at=\int_0^t (1+\mathbb E (X_0^a(s))^-)\,ds.
$$
A la izquierda, $W_t(a)-aD_t$ decrece hacia $F_t$ entre cero y el máximo de marcas $M_t$ de 01. A la derecha los gradientes crecen hacia la ley de $U_0^s$ y para $a\ge0$ sus partes negativas se dominan por las de la entrada plana, integrables localmente en $s$ por (Palabras). Al pasar al límite resulta
$$
   \mathbb E F_t = \int_0^t(1+\mathbb E (U_0^s)^-)\,ds,
   \qquad t^{-1}\mathbb E F_t\uparrow b:=1+\mathbb E U_0^- .
 \tag{Última}
$$

Al componer dos intervalos sucesivos en la exploración hacia atrás, los orígenes mínimos se componen por la regla de retroceder en cada marca. Los premios óptimos entre los extremos así fijados se pueden concatenar. Por tanto $F_t$ domina la suma de $\lfloor t/l\rfloor$ variables independientes de ley $F_l$ para todo $l$ fijo. La traslación aleatoria de la fila al entrar en un intervalo pertenece a los intervalos anteriores de la exploración. En el resto basta llegar al origen mínimo. La ley de grandes números y (Última) dan $\mathbb P(F_t/t<b-\epsilon)\to0$ para $\epsilon>0$, y por no negatividad y convergencia de medias se obtiene $F_t/t\to b$ en $L^1$. Como $W_t(a)\ge aD_t+F_t$, se tiene $b\le\beta$.

Por convexidad y la cota de Lipschitz, $v(a)-a$ decrece hacia $\beta$ finito. Para $c$ próximo a uno los $r(c)$ están acotados por abajo. Tenemos
$$
   \beta+(1-c)r(c)\le G(c)\le v(a)-ca \quad(a\in\mathbb R).
$$
Tomando primero $c\uparrow1$ y después $a\to\infty$ obtenemos $G(1-)=\beta$. Esto aún no justifica el intercambio entre el límite en el precio y el de la duración en (Última).

## 3. Prolongación por coalescencia en una celda difusiva

Trabajamos primero con los caminos explorados hacia atrás, usando $x=-i$ y el tiempo de exploración creciente. Un camino puede aumentar $x$ en uno en una marca de la fila que abandona, y cobra la marca tanto si aumenta como si se queda. El camino más rápido usa siempre el aumento. Para una punta de partida fija el máximo número de pasos en un intervalo de duración $u$ tiene ley $\mathrm{Pois}(u)$, y los caminos más rápidos desde puntas diferentes son independientes hasta el encuentro. Vale lo mismo si se trabaja hacia adelante en coordenadas físicas, con saltos permitidos en marcas de la fila de llegada.

Sean $L=l^2$ con $l$ entero, $A\ge1$ entero fijo y $\epsilon>0$. En la exploración hacia atrás se cumple
$$
 \mathbb P\left\{\begin{array}{l}
  \text{hay camino en }[0,L]\text{ con origen en }[0,l],\\
  \text{final en }[L-Al,L+Al]\text{ y premio }>(b+\epsilon)L
 \end{array}\right\}\longrightarrow0 .
 \tag{Celda}
$$
El ensayo sólo lee los relojes de la losa central.

En efecto, prolongamos con relojes nuevos. Sea $w=(2A+3)l$. Partimos de cero a tiempo $-w$. A tiempo cero se llega simultáneamente como opciones a todas las filas de $[0,l]$, salvo error $o(1)$ por Poisson. En $[L,L+w]$ se puede llegar desde cada final admisible a $y=L+Al$ salvo error $o(1)$, por el mismo cálculo y unión sobre $2Al+1$ filas. En ambos barridos basta tomar el número prescrito de pasos rápidos y quedarse después. Los premios son no negativos.

A tiempo $L+w$ el camino más rápido desde $(0,-w)$ está en una posición $Z$ de ley $\mathrm{Pois}(L+2w)$, con $\mathbb E|Z-y|\le C_A l$. En la prolongación independiente de duración $KL$, los caminos más rápidos desde $Z$ e $y$ se encuentran antes del final salvo probabilidad $\le C_A/\sqrt K$, por §2. Si se encuentran, el premio de la última fila desde $(0,-w)$ en la duración $(K+1)L+2w$ es como mínimo el premio de cualquier trayectoria del ensayo más el premio de la última fila desde $(y,L+w)$ en $KL$. En efecto ambos destinos extremos son el mismo. El certificado de la coalescencia usa los caminos más rápidos y permite tomar cualesquiera óptimos que lleguen a esas filas.

A $K$ fijo, por la ley de grandes números de §2, la diferencia de esos dos premios dividida por $L$ converge a $b$ en probabilidad. No es necesario que ambos premios sean independientes entre sí ni del ensayo. Queda un límite superior $C_A/\sqrt K$ para la probabilidad en (Celda), que se anula al hacer $K\to\infty$.

## 4. Entropía de los caminos casi a velocidad uno

Mostramos $G(1-)\le b$. Conservamos las coordenadas de exploración del apartado anterior. Dividimos $[0,NL]$ en $N$ intervalos de longitud $L$ a $l$ fijo. Para un camino desde cero escribimos
$$
      k_j=\left\lfloor\frac{x(jL)-jL}{l}\right\rfloor,\quad k_0=0,
      \qquad V=\sum_{j<N}|k_{j+1}-k_j|.
$$
En la celda $k$ del intervalo $j$, el mayor desplazamiento hacia la derecha desde su extremo inicial derecho $jL+(k+1)l$ tiene ley $P\sim\mathrm{Pois}(L)$. Por orden de las puntas más rápidas acota la posición alcanzable desde toda la celda al sumarle dicho extremo inicial. En consecuencia,
$$
 (k_{j+1}-k_j)^+\le B_{j,k_j},
 \qquad B_{j,k}=1+(P-L)^+/l .
$$
Para algún $C$ absoluto $\mathbb E e^{B_{j,k}}\le C$, ya que $L(e^{1/l}-1-1/l)$ está acotado. A lista de celdas determinista hay independencia entre losas.

Consideramos finales $x(NL)\ge (1-1/l)NL-1$, por lo que $k_N\ge-N-2$. Se sigue $V\le 2\sum_{j<N} B_{j,k_j}+N+2$. Para cada $q\ge1$ entero las listas con $qN\le V<(q+1)N$ son a lo sumo $[C_1(q+2)]^N$, por signos y composiciones. Chernoff y unión dan para la existencia de uno de esos caminos la cota
$$
       e\,[C_1 C(q+2)e^{-(q-1)/2}]^N.
$$
Así hay $Q$ fijo, independiente de $l$, para el cual todos los caminos de los finales indicados cumplen $V\le QN$ con probabilidad que tiende a uno al hacer $N\to\infty$. Quedan a lo sumo $C_Q^N$ listas.

Llamemos $M_{j,k}$ al máximo premio en toda la losa desde la celda $k$ con final libre. Por (Palabras) y unión en $l+1$ sitios hay $C_0,d>0$ absolutos tales que
$$
  \mathbb P(M_{j,k}>uL)\le C e^{-d uL}\qquad(u\ge C_0).
$$
Podemos aumentar $C_0$ una vez para que, para cada $\lambda>0$ fijo, $\mathbb E\exp\{\lambda(M_{j,k}/L-C_0)^+\}\to1$ al crecer $l$. Se integra la cola con $dL>2\lambda$. Dado $A\ge2$, sea $E_{j,k}$ el fallo de la cota de premio de (Celda) con parámetro $A+1$ y tolerancia $\epsilon$, trasladado al origen izquierdo de la celda. Vale $\mathbb P(E_{j,k})\to0$. Por tanto
$$
    Z_{j,k}=(M_{j,k}/L-C_0)^+ + C_0\mathbf1_{E_{j,k}},
    \qquad \mathbb E e^{\lambda Z_{j,k}}\to1
$$
para cada $\lambda$ fijo, por Cauchy–Schwarz.

A lo sumo $QN/A$ incrementos de la lista de variación acotada superan $A$ en módulo. En los demás el final cae en la ventana de (Celda). El premio total dividido por $NL$ está acotado por
$$
    b+\epsilon+C_0 Q/A+\frac1N\sum_{j<N}Z_{j,k_j}.
$$
Fijamos $A$ para que $C_0Q/A\le\epsilon$ y luego $\lambda$ para que $\lambda\epsilon>2+\log C_Q$. Para $l$ suficientemente grande la probabilidad de que alguna de las listas tenga promedio de $Z$ mayor que $\epsilon$ es a lo sumo $e^{-N}$, por Chernoff e independencia entre losas a lista fija.

Para cada uno de esos $l$ fijos y cada $1-1/l\le c<1$ fijo aplicamos ahora (Forma) de 01 con el final $\lfloor cNL\rfloor$. Al hacer $N\to\infty$ se obtiene $G(c)\le b+3\epsilon$. Se usó (Forma) sólo a dirección interior fija. Quedan $\beta\le b$ y la igualdad en (Extremo).

El argumento prueba además el mismo límite en $L^1$ para el premio desde una semilla a la última fila accesible hacia adelante. En esa orientación hay de nuevo superaditividad al continuar desde la punta más rápida. Para la integrabilidad y la cola del máximo de premio desde una fila con destino libre se suma (Palabras) hacia atrás sobre los $O(uL)$ destinos posibles hasta desplazamiento $\lceil uL\rceil$ y se añade la cola de Poisson de un desplazamiento mayor. Así existe una velocidad $b'$ por superaditividad de medias y concatenación en bloques. Para $b'\le\beta$, en un ambiente con origen fijo la punta de destino está en $[0,2t]$ salvo error exponencial y su desplazamiento dividido por $t$ tiende a uno. A precio $a$ fijo (Forma) de 01 y unión sobre los $O(t)$ destinos dan $b'+a\le v(a)$. Para $b'\ge\beta$ funcionan (Celda) y las listas en esta orientación, con la cota de premio recién indicada.

## 5. Igualdad de los acoplamientos

Tomemos $c_n\uparrow1$, $r_n=r(c_n)$, en los mismos relojes bilaterales que $U$. Por 03 y 06 se pueden realizar las leyes de equilibrio ordinarias como funciones del pasado en orden creciente. Su límite $V_i=\lim_n\eta_i^{r_n}$ es casi seguramente finito y $V_i\le U_i$, pues cada ley está dominada por toda entrada todo infinito desde un tiempo anterior. El par $(V,U)$ es conjuntamente estacionario por el cono finito. Por dominación por la parte negativa del primer estado y las identidades de flujo,
$$
   1+\mathbb E V_0^- =\lim_n(v(r_n)-r_n)=\beta=1+\mathbb E U_0^-.
$$
Si $r_*<\infty$ se usó la afinidad de pendiente uno a su derecha, válida por convexidad. Por orden, las partes negativas coinciden en todos los sitios a cada tiempo fijo.

Si con probabilidad positiva $U_i>V_i$, necesariamente $U_i>V_i\ge0$ en ese evento. Se pueden fijar los valores de los dos estados en $i,i+1$ en un cilindro de probabilidad positiva. Durante una unidad de tiempo se congela $i-1$, se hace sonar $i+1$ un número fijo suficientemente grande de veces para que ambos gradientes queden por debajo de $-f(U_i)-1$, y después se hace sonar $i$ una sola vez. No se permiten otras marcas en esos tres sitios. La lista tiene probabilidad positiva independiente de los valores previos, y deja partes negativas distintas en $i+1$. Es imposible. Esto da $V=U$. La convergencia monótona en las partes positivas y la dominada en las negativas dan $\mathbb E U_0=r_*$ en sentido extendido.

En particular, si $r_*$ es finito, el equilibrio extremo existe, es función del pasado y tiene primer momento finito y densidad determinista $r_*$ por ergodicidad espacial. Por orden desde todo infinito, ninguna ley invariante en la recta de primer momento finito puede tener media estrictamente mayor. Si $r_*=+\infty$, el estado superior tiene todavía gradientes finitos, con media positiva infinita.

## 6. Cola del estado superior

Para cada $\epsilon>0$ fijo existen $C_\epsilon,d_\epsilon>0$ tales que
$$
       \mathbb P(|F_t-\beta t|>\epsilon t)
                  \le C_\epsilon e^{-d_\epsilon t}\qquad(t\ge1).
 \tag{Frente}
$$
Para la cola inferior basta elegir $l$ fijo con $\mathbb E F_l/l>\beta-\epsilon/2$ y usar los bloques independientes de §2 con Chernoff. Para la superior se elige $a\ge0$ finito con $v(a)-a\le\beta+\epsilon/3$. Se usa $F_t\le W_t(a)-aD_t$ y (Forma) de 01, junto con la cola inferior del Poisson para $D_t$. La dependencia de las constantes en $\epsilon$ no está cuantificada.

Si $U_i^T$ es finito, es exactamente la diferencia de los premios de las últimas filas en los dos destinos consecutivos, sin condicionar sus leyes marginales al estimar sus colas. Por §2 y (Frente), para cada $K\ge1$ fijo, $x,T\ge1$, tomando $s=\min(T,Kx)$, se tiene
$$
   \mathbb P(U_i^T>x)\le\mathbb P(U_i^s>x)
      \le C s^{-1/2}+C_K e^{-d_K s}.
$$
En la segunda desigualdad usamos $x\ge s/K$ y separamos el caso infinito antes de la unión en los dos destinos. Para $U_i$ podemos tomar $s=Kx$ directamente. Enviando primero $x\to\infty$ y luego $K\to\infty$ se obtiene
$$
   \mathbb P(U_i>x)=o(x^{-1/2}),\qquad
   \mathbb E (U_i^+)^p<\infty\quad(0<p<1/2).
 \tag{Cola}
$$
Este control superior es uniforme en los equilibrios de todos los precios interiores por orden. En la parte negativa se tiene control exponencial por comparación con un precio interior menor fijo y (Gradiente) de 07. El exponente de esa comparación vale para $U$ y para todo precio por encima del fijado, sin uniformidad hacia $-\infty$. La parte positiva de (Cola) no necesita 07.

### Ventana de acceso para la semilla

En la orientación directa (Frente) vale también para el premio de la semilla a la última fila accesible. La prueba de la cola inferior usa la concatenación directa de §4 y la de la superior agrega una unión sobre los $O(t)$ destinos hasta desplazamiento $2t$, pagando la cola de Poisson para los demás.

Se obtiene un enunciado simultáneo. Fijemos $A,d,\epsilon>0$ y un horizonte $T\ge1$. Para algún $\delta>0$ y constantes positivas $C,a$, salvo una excepción de probabilidad a lo sumo $Ce^{-aT}$, para todos los $0\le u<w\le T$ con $l=w-u\ge dT$, todos los enteros $|i|\le AT$ y todos los desplazamientos $m$ se cumple
$$
   m\ge (1-\delta)l,\quad H_{u,w}(i,i+m)>-\infty
   \quad\Longrightarrow\quad
   | H_{u,w}(i,i+m)-\beta l |\le\epsilon l.
   \tag{Accesibles}
$$
Para la cota superior prolongamos por permanencia a $[\lfloor u\rfloor,\lceil w\rceil]$. El desplazamiento máximo hasta horizonte $T$ desde cada uno de los $O(T)$ orígenes considerados, iniciando a tiempo cero, es a lo sumo $2T$ salvo coste exponencial. Basta (Forma) de 01 en un precio $z\ge0$ con $v(z)-z\le\beta+\epsilon/4$, tolerancia $\epsilon/4$, y $z\delta<\epsilon/4$, uniendo sobre los dos tiempos enteros y los destinos posibles. Los redondeos se absorben al crecer $T$.

Para la inferior seguimos el camino más rápido desde $(i,u)$ hasta $u'=\lceil u\rceil$. Su posición $i'$ satisface $0\le i'-i\le\delta dT/2$ salvo error exponencial simultáneo, acotando los pasos en cada intervalo unitario completo con inicio en una de las filas de partida. En la duración entera $l'=\lfloor(1-3\delta)l\rfloor$ desde $(i',u')$ tomamos el premio óptimo en la última fila accesible. Su desplazamiento es a lo sumo $l'+\delta dT/2$ y su premio al menos $(\beta-\epsilon/4)l'$ salvo error exponencial por Poisson y (Frente) directo, mediante unión sobre los tiempos y filas de la malla entera. Elegimos $\delta$ pequeño según $\beta,\epsilon$ y luego $T$ grande, de modo que la duración quepa, la posición alcanzada sea a lo sumo $i+m$ y el premio al menos $(\beta-\epsilon)l$. La trayectoria empalma en la punta del camino más rápido inicial y desde ese punto se puede continuar hasta cualquier final accesible por delante de ella. En particular sigue habiendo acceso a $i+m$, aun si se exigió velocidad uno o ligeramente mayor. Tanto los redondeos como los recortes se hicieron sin condicionar en la accesibilidad del final.

Por tanto para $m/t\to1$ se tiene
$$
    H^+_{0,t}(0,m)/t-\beta\,\mathbf1_{\{D_t^{\to}\ge m\}}
        \longrightarrow0\quad\text{en todo }L^p\text{ finito},
$$
con $D_t^{\to}$ el alcance directo y $H^+=0$ en su fallo. Se usa el momento del máximo de premio desde origen fijo de §4 para la integrabilidad uniforme. En particular, para $m=t+x\sqrt t+o(\sqrt t)$, $x$ fijo, la ley límite es $\beta$ por una Bernoulli de parámetro $1-\Phi(x)$ por el límite normal del alcance Poisson. Para un mismo origen y tiempo, la versión conjunta en una lista finita de $x$ usa un único normal estándar $Z$ y los indicadores $\mathbf1_{\{Z\ge x\}}$. Si se lee en el tiempo aleatorio de primer acceso $T_m$ a la fila $m$, se obtiene también $H_{0,T_m}(0,m)/m\to\beta$ con probabilidad de desvíos lineales exponencialmente pequeña. En efecto $T_m/m$ se mantiene arbitrariamente cerca de uno salvo tal excepción por su ley gamma, y se aplica (Accesibles) con horizonte $2m$ y duración al menos $m/2$.

## 7. Minorantes finitos para la media crítica

Hay una forma de obtener un minorante desde arriba sin una hipótesis de primer momento ni de tasa de convergencia de los gradientes. Se paga con el defecto de la media de la parte negativa. Escribamos
$$
    q_T=\mathbb E(U_0^T)^-,\quad q=\beta-1,\quad
    M\ge1\ \text{entero},\quad
    n=M+2,\quad s=n/3,\quad p_M=e^{-n}s^n/n!.
$$
Acoplemos $U^T\ge U$ en el corte cero. Durante $(0,s]$, en los tres relojes $-1,0,1$ pedimos exactamente $n-1$ marcas de la fila uno, luego una de cero y ninguna otra en esos tres relojes. La probabilidad es $p_M$ independientemente del pasado. Inmediatamente antes de la última marca los dos gradientes de uno son a lo sumo $-M-1$, pues la primera marca retiene a lo sumo $-1$ incluso desde $+\infty$ y las restantes restan uno cada vez. La última llegada envía $1+(U_0^T)^+$ en el alto y $1+U_0^+$ en el bajo. La diferencia entre la deuda del bajo y la del alto, entendiendo por deuda la parte negativa, es por lo menos
$$
      D=( (U_0^T)^+\wedge M )-( U_0^+\wedge M ).
$$
En efecto, si $U_0^+\ge M$ basta el orden. En otro caso el bajo queda con deuda al menos $M-U_0^+$ y la diferencia de deudas es como mínimo el menor entre esa cantidad y la diferencia de los envíos. Esto incluye el caso $U_0^T=+\infty$. En el complemento del ensayo se mantiene el orden.

La ley alta tras el ensayo sin condicionar es la de $U^{T+s}$, y la baja sigue siendo la de $U$. Por tanto
$$
  p_M\,\mathbb E D\le q-q_{T+s}.
$$
Se obtiene
$$
 \boxed{\displaystyle
 r_*\ \ge\ \mathbb E\left[(U_0^T)^+\wedge M\right]
             -q-\frac{q-q_{T+s}}{p_M}.}
 \tag{Minorante}
$$
Para cada $M$ fijo el miembro derecho tiende a $\mathbb E(U_0^+\wedge M)-q$ al crecer $T$, por convergencia dominada y (Última). Al hacer después $M\to\infty$ tiende a $r_*$ en sentido extendido. En particular, certifica estrictamente $r_*>0$ si su lado derecho es positivo para una sola pareja $(T,M)$, y esa pareja existe si $r_*>0$. El criterio no requiere una tasa desconocida para retirar los topes.

También se puede obtener un criterio de aproximación local para el estado sin truncar. Si $U_0^T\ne U_0$ y coinciden las partes negativas, o bien $D\ge1$ o bien $U_0\ge M$. Si difieren las partes negativas su diferencia en valor absoluto es al menos uno. Por tanto
$$
 \mathbb P(U_0^T\ne U_0)
       \le q-q_T +(q-q_{T+s})/p_M+\mathbb P(U_0\ge M).
$$
La última probabilidad es $o(M^{-1/2})$ por (Cola). La estimación vale para cada coordenada ordinaria, también tras traslación.

### El dato $q$ en el minorante

Se puede sustituir $q$ en (Minorante) por toda cota superior. Hay cotas con precisión arbitraria que usan sólo alturas a duración finita de la recta, sin elegir ninguna pendiente de equilibrio. Para $a\ge0$, $\theta>0$ y $u\ge1$ sean
$$
   B(u,a,\theta)=
      \frac1{\theta u}\log\sum_{m\ge0}
        \mathbb E\exp\{\theta(H_{0,u}(-m,0)+am)\}-a-1 .
$$
Para un término sin acceso el exponencial es cero. El argumento de submultiplicatividad de 01 da $q\le v(a)-a-1\le B(u,a,\theta)$. Para cada $a$ fijo, $B(u,a,u^{-1/2})\to v(a)-a-1$ cuando $u\to\infty$, usando (Recta) y el corte de la suma de 01. En detalle, se pone $b=1/(1+a)$ en esa estimación de la recta, con parámetro $u^{-1/2}/b$ para el exponente aplicado a $b W_u(a)$. La suma sobre $m\le D u$ es a lo sumo $(1+D u)\exp\{u^{1/2} v(a)+O_a(1)\}$ y el resto es exponencialmente pequeño para $D$ fijo suficientemente grande por (Palabras). Se hace después $a\to\infty$.

Estas cotas y los otros promedios del minorante se aproximan determinísticamente con errores arbitrarios. A horizonte fijo se recorta el desplazamiento a $m\le R$, y para la suma exponencial se usa como cola
$$
   \sum_{l>R}(1+l)e^{\theta(1+a)l}(2u)^l/l!
$$
por (Palabras). Para $U_i^T$ se leen los dos destinos necesarios en el cono recortado, con el estado $+\infty$ registrado explícitamente cuando difieren los orígenes mínimos. Se acota el error en los observables acotados por su cota por la probabilidad de que alguno de los desplazamientos máximos exceda $R$. Para las deudas se puede usar además $(U_i^T)^-\le N_i(-T,0]$, por la actualización en la entrada todo infinito y la no negatividad de las llegadas, y aplicar Cauchy–Schwarz. En el cono recortado se condiciona en el conteo total de los relojes y se promedian las palabras ordenadas de filas, de probabilidades explícitas por independencia e igualdad de tasas. Para retirar una cola del conteo total sirven las mismas cotas de momentos y la cola de Poisson. De este modo un signo positivo admite un certificado estrictamente finito en términos de los relojes, por caro que resulte calcularlo. No se afirma que se haya encontrado tal certificado.

## 8. Una potencia si la pendiente extrema es finita

**Proposición condicional.** Si $r_*<\infty$, existen $0<\gamma<1/2$ y $C<\infty$ tales que, con la exploración hacia atrás de §2,
$$
      \|(\beta t-F_t)^+\|_2\le C t^{1-\gamma},
      \qquad q-q_t\le C t^{-\gamma}
      \quad(t\ge1).
 \tag{Potencia-frente}
$$
La hipótesis se satisface en particular en el caso que se quiere excluir, $r_*\le0$. En esa hipótesis se puede mantener el precio auxiliar en cero. No se presupone tasa de curvatura en el extremo.

### 8.1. Probabilidad positiva de una buena travesía

Fijamos $a\ge0$ finito con $v(a)=a+\beta$. Lo permite la afinidad a partir de $r_*$. Para $L=l^2$, $B_L=\sqrt{L\log(\mathrm e+L)}$, existen constantes $p>0$, $A\ge1$ entero y $C_1$ tales que para todo $l$ grande
$$
 \mathbb P\left\{\begin{array}{l}
   \text{hay camino en }[0,L]\text{ con origen en }[0,l],\\
   \text{final en }[L-Al,L+Al]\text{ y premio }\ge\beta L-C_1B_L
 \end{array}\right\}\ge p .
 \tag{Travesía}
$$
El premio se mide en la exploración hacia atrás de §3.

En la celda inicial $k$ de la losa $j$ de §4 tomamos el máximo de la parte positiva del exceso $W+a\Delta x-v(a)L$, con destino libre, y lo denotamos $Z_{j,k}$. A fila inicial fija se usa $W_L(a)$ de 01. Por (Recta) y Chernoff, para $u>0$,
$$
      \mathbb P(Z_{j,k}>u)\le C(l+1)\exp[-d\min(u^2/L,u)].
$$
En particular $\sup_{l,j,k}\mathbb E e^{Z_{j,k}/B_L}<\infty$ para $l$ suficientemente grande. Para integrarlo se toma $u=xB_L$ con $x$ mayor que una constante, de manera que el exponente en módulo domine $2x+2\log(l+1)$. Por independencia a lista fija y unión entre las listas de variación $\le QN$ de §4, con probabilidad tendiente a uno al crecer $N$ todas ellas tienen $\sum_{j<N}Z_{j,k_j}\le C_2 NB_L$ para una constante $C_2$ independiente de $l$.

A $l\ge2$ fijo aplicamos (Forma) a $c=1-1/l$ hacia $\lfloor cNL\rfloor$ con tolerancia $1/l$. Por §2, $G(c)\ge\beta+(1-c)r(c)\ge\beta-C/l$ con $C$ uniforme para $c\ge1/2$. La continuidad de $G$ a cada $c$ permite absorber el redondeo haciendo crecer $N$. Así con probabilidad tendiente a uno hay un camino desde cero cuyo exceso total a precio $a$ es por lo menos $-C_3 Nl$. Por la variación de §4 y la cota de los $Z$ anteriores, en ese camino la suma de las partes negativas de los excesos es a lo sumo $(C_2+C_3)NB_L$. En al menos la mitad de las losas se cumplen a la vez
$$
        |k_{j+1}-k_j|\le4Q,\qquad
        W+a\Delta x-v(a)L\ge -4(C_2+C_3)B_L .
$$
En ellas $|\Delta x-L|\le(4Q+1)l$. Por tanto ocurre una traslación del ensayo (Travesía) con $A$ y $C_1$ suficientemente grandes y fijos. Si la probabilidad de ese ensayo en una celda fuera $p_l$, la probabilidad de encontrar una lista así estaría acotada por $C_Q^N 2^N p_l^{N/2}$, tomando la unión sobre los subconjuntos de losas y usando sólo las losas centrales disjuntas de cada lista determinista. Luego $p_l\ge(2C_Q)^{-2}$ como se quería. No se usó una tasa de (Forma) al variar $l$.

### 8.2. Una pérdida casi lineal se concentraría

Escribimos $D(t)=(\beta t-F_t)^+$ y $A(t)=\|D(t)\|_2$. En la concatenación de §2 se tiene $D(t+u)\le D_1(t)+D_2(u)$ con los dos sumandos independientes de las leyes indicadas. Por tanto $A$ es subaditiva y $A(t)\le\beta t$.

Si fallara toda potencia de (Potencia-frente) para $A$, habría $T\to\infty$ con $A(T)/B_T\to\infty$ y
$$
       A(s)\le (1+o(1))(s/T)^{1-\delta_T}A(T)
                 \quad(1\le s\le T), \qquad \delta_T\downarrow0.
 \tag{Récord-frente}
$$
En efecto para $\delta=1/n$ con $n\ge3$ la razón $A(t)/t^{1-\delta}$ sería no acotada. Se toma un casi máximo hasta un horizonte en que el supremo supera $n$, con error relativo $1/n$. Esto permite hacer crecer $T$ y garantiza la separación de $B_T$.

Si $s/T\to\alpha\in(0,1]$, entonces $A(s)/A(T)\to\alpha$ para $s\le T$. La cota inferior usa $A(T)\le A(s)+A(T-s)$, aplicando (Récord-frente) al resto o $A(u)\le\beta u$ si $u<1$. De aquí $2A(s/2)/A(s)\to1$. Al partir en dos mitades, con $R=D_1(s/2)+D_2(s/2)$, se tiene
$$
    A(s)^2\le \mathbb E R^2
       =2 A(s/2)^2+2(\mathbb E D(s/2))^2
       \le 4 A(s/2)^2=(1+o(1))A(s)^2 .
$$
Así $R/A(s)\to1$ en $L^2$, por la expresión de su media y de su segundo momento. Dado que $0\le D(s)\le R$, la diferencia en norma cuadrática al cuadrado está acotada por $\mathbb E[R^2-D(s)^2]=o(A(s)^2)$. Se concluye
$$
               D(s)/A(T)\longrightarrow\alpha
                         \quad\text{en }L^2 .
 \tag{Pérdida-determinista}
$$
Todas las comparaciones en esta cuenta se hacen en acoplamientos de las dos mitades. La conclusión sólo necesita la ley de la pérdida correspondiente.

### 8.3. Contradicción y consecuencias

Tomamos $K$ entero fijo tan grande que el costo $C_A/\sqrt K$ de §3 sea menor que $p/4$ de (Travesía). Para cada $T$ del récord elegimos el mayor entero $l$ tal que
$$
      S=(K+1)L+2w\le T,\qquad L=l^2,\quad w=(2A+3)l.
$$
Así $S/T\to1$ y $KL/T\to K/(K+1)$. Con probabilidad al menos $p/2$ para $T$ grande ocurren (Travesía), los dos barridos y la coalescencia de §3. Para los premios de toda la prolongación y de su último tramo de duración $KL$ desde $y$ se tiene en ese evento
$$
                D(S)\le D^{\rm fin}(KL)+C_1B_L+2\beta w .
$$
Pero tras dividir por $A(T)$ los dos primeros términos aleatorios convergen en probabilidad respectivamente a $1$ y $K/(K+1)$ por (Pérdida-determinista), y el resto tiende a cero. Esto es imposible. Se obtuvo la primera cota de (Potencia-frente). La segunda sigue por (Última) y la monotonía de $q_t$, pues
$$
        t(q-q_t)\le\int_0^t(q-q_s)\,ds=\beta t-\mathbb E F_t\le A(t).
$$

En particular, bajo $r_*<\infty$ hay una tasa local desde arriba a tiempo ordinario,
$$
        \mathbb P(U_0^T\ne U_0) = o\big(1/\log T\big).
$$
En §7 se elige $M=\lfloor b\log T\rfloor$ con $b>0$ suficientemente pequeño. Se tiene $1/p_M\le (3\mathrm e)^{M+2}$ por la cota elemental del factorial. El error de deuda es entonces de potencia, y $\mathbb P(U_0\ge M)=o(1/M)$ por integrabilidad en esta hipótesis. Aún falta un control inferior de la parte positiva suficiente para (Signo).

## 9. Lo que no prueba el método

El indicador de infinito de $U_i^T$ desaparece con probabilidad de fallo $O(T^{-1/2})$. Aunque $U_i^T$ sea finito ya para ese $T$, su valor puede bajar al retroceder más. La igualdad de los dos antepasados extremos a duración $T$ no exige que el óptimo desde el pasado más remoto elija ese antepasado en el corte. Así el truncamiento $U_i^T\mathbf1_{\{U_i^T<\infty\}}$ no da por este argumento un minorante de la media crítica. La comparación incondicional para $M>0$ es en la otra dirección,
$$
   \mathbb E(U_i\wedge M)
       =\lim_{T\to\infty}\mathbb E(U_i^T\wedge M)
       \le\mathbb E(U_i^s\wedge M)\quad(s>0).
$$
El límite en $T$ usa dominación por la parte negativa de un estado de equilibrio interior y por $M$. El límite en $M$ del primer miembro da $r_*$. No se intercambian los límites.

Una palabra muestra el problema puntual. Congelamos $-2$ y, en el intervalo de duración $T$, prescribimos en las filas $-1,0$ sólo las marcas $-1,0,-1,-1$, en ese orden. Desde todo infinito queda $U_0^T=1$. Si anteponemos en otro intervalo de duración $T$ la palabra $-1,0,0,0$ en las mismas condiciones, a la entrada del intervalo final los dos valores son $-1,-3$ y al final $U_0^{2T}=-1$. Ocurre con probabilidad positiva. La pérdida del gradiente finito no queda contenida en el evento de que fuera infinito a duración $T$.

En particular la finitud local desde arriba no justifica pasar a la media de los valores finitos sin truncar. Los cálculos exploratorios en anillos y en un frente móvil de ancho finito sólo sirvieron para elegir preguntas. No se usa su signo ni se atribuye a esas aproximaciones un error uniforme. Queda abierta la positividad de la expresión de §7 para alguna pareja concreta, o una cota estructural de la parte positiva de $U$ que permita evitar el costo $p_M^{-1}$.

## Versiones leídas

Fechas locales en Santiago y SHA-256 de los archivos de esta copia de trabajo.

| Fuente | Fecha | SHA-256 |
|---|---|---|
| [Datos, §4](../OTROS_DATOS.md) | 2026-12-14 | `95ff93862f95c0bb575715e0d5f4ae114348a3c4e44f1617dfe08d70f88aca7a` |
| [01, geometría, (Palabras), (Forma)](../prueba/01_modelo.md) | 2026-12-14 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [03, densidad y orden](../prueba/03_equilibrio.md) | 2026-12-14 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| [06, (Inversas)](../prueba/06_velocidad.md) | 2026-12-14 | `965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9` |
| [07, entrada desde rectas](../prueba/07_encaje.md) | 2026-12-14 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| [A, §§1–5](../../../notas/A/OSBD_integrabilidad_bulk.md) | 2026-12-12 | `0ee03802ef56c913eb9dccceeb131bc878d53747e5b022954ef9f3be946dd197` |
| [Cono inverso, §1](../../cono_inverso.md) | 2026-12-13 | `317ea8eda4a591a07a292511edd531fe96faf05a7840fed96b37c0729e6d0bb8` |
| [Frontera crítica, §§1–2](../../frontera_critica.md) | 2026-12-13 | `2e336f5aba09d8bd845c62e5d02c73f24b7dc2fb09b6ef0374e861a2c7fca020` |
