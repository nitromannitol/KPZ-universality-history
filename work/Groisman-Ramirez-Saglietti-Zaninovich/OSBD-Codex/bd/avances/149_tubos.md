# 149 · Coste de prescribir un tubo para todas las casi óptimas

15 de diciembre de 2026, versión 1. BD clásico con adhesión lateral en la recta. Ley ordinaria de los relojes unitarios independientes, incluso en los retornos. Partimos de 110 v1 §§1–4 y de la adenda (G7)–(G9) de prueba_kpz/fuentes/ganancia.md con control en prueba_kpz/controles/ganancia.md §7. Usamos 001 v2 §1, 088 v1 §6, 089 v1 §5 para asociación, 090 v1 §1 o 140 v1 §4 para (640), 091 v1 §1 y 148 v1. Para la última traducción usamos 109 v1 §2.

## 1. Consultas múltiples

En las unidades $q,c,B_s,L_s,u,b,M,W,\xi,Z$ de 148 §1, sea $x(i,t)=(\xi(i,t)-a)/W$ para un ancla determinista $a$. Tomamos $m$ entero, $1\le m\le d_* T$. Fijemos $A\ge1$, una curva determinista $f$ en $[0,1]$ de módulo y constante de Lipschitz a lo sumo $A$, tolerancia $\epsilon>0$, déficit permitido $d\ge0$ y ganancia $H\ge0$. Consideramos los dos recintos
$$
 \begin{aligned}
   C_0&=\{(i,s):0\le s/T\le\eta,\ |x(i,s)-f(0)|\le\eta\},\\
   C_k&=\{(j,t):1-\eta\le t/T\le1,\ |x(j,t)-f(1)|\le\eta\} .
 \end{aligned}
$$
Los valores de $k$ y $\eta$ se fijan en la prueba. Pediremos las siguientes consultas en la misma realización.


* Entre cada punta de $C_0$ y cada punta de $C_k$ maximizamos $Z/M$, con valor $-\infty$ sin acceso. Se admiten ambas caras de las marcas.
* Para cada llegada en $C_k$ maximizamos desde tiempo cero con partida libre el premio $Z/M+S_i$, con $i$ la fila de partida. Sea $i_0$ la fila más próxima a $a+Wf(0)$. Admitimos simultáneamente todos los datos con
$$
           S_{i_0}=0,\qquad S_i\le K(1+|x(i,0)|)^{3/4},
 \tag{1079}
$$
para $K\ge1$ fijo. Para un perfil $h$ usamos $S_i=(h_i-h_{i_0}+q(i-i_0))/M$.

Para cada consulta sea $P_*$ el máximo y $\Pi_d$ las rutas con premio normalizado, incluida la entrada en su caso, al menos $P_*-d$. Para ciertos $\eta,d_*,C>0$ según los parámetros y el compacto de precios, a $T$ grande hay un evento de probabilidad $\ge e^{-Cm}$ en el que **en todas las consultas**
$$
       P_*\ge H,\qquad
       \sup_{\pi\in\Pi_d}\sup_{t\ \text{en la ruta}}
                     |x(\pi(t),t)-f(t/T)|<\epsilon .
 \tag{1080}
$$

Se incluyen las dos caras de cada salto. Incluso si se eligen las consultas y los datos permitidos con el ambiente basta el mismo evento medible. El umbral y el coste son uniformes en $f$ dentro de la clase indicada. La curva y los recintos se fijan antes de ver las marcas. Para una entrada aleatoria independiente usaremos también la ley condicional en §6.


## 2. El exterior

Sea $k\ge4$ entero grande y $\eta=1/(8k)$. Para $1\le j<k$ sea $J_j$ un intervalo cerrado centrado en $jT/k$ de una misma longitud $\le T/(4k)$ que fijaremos después. En $J_j$ usamos un cilindro $C_j$ de radio $2/k$ en $x$ en torno a $f(j/k)$ y su núcleo de radio $1/k$. El exterior es el complemento de los núcleos interiores.

Fijamos un evento $O$ medible sólo en las marcas del exterior. Para todo tramo en $[0,T]$ con última punta en $|x|\le A+2$ que use sólo marcas exteriores pedimos
$$
 \begin{aligned}
       Z/M&\le C_0-a_0D/W,\\
       Z/M&\le C_0-a_0 k^\theta D/W
              \quad\text{en duración a lo sumo }2T/k .
 \end{aligned}
 \tag{1081}
$$
En tramos desde tiempo cero pedimos lo mismo sumando al lado izquierdo cualquier entrada permitida, para lo cual basta el techo de (1079). Tenemos $\mathbb P(O)\ge0.99$ con constantes $C_0,a_0>0$ independientes de $k$. Puede bastar $d_*$ pequeño según $k$ y los parámetros que se fijen tras $k$.


En efecto basta exigir los techos sin entrada a todas las rutas del ambiente completo con constantes más estrictas. En (1075) tomamos $n=m$, $s=u$, $J\le C_A m$ y $y=C' m$ para el primer techo. Para el segundo cubrimos todos los intervalos cortos por $O(k)$ losas de largo $3T/k$. Usamos $n=m$, $s=3u/k$, $J\le C_A m k^{2\Theta}$ y $y=C'(m+\log k)$ en cada una. La parte sin penalización cuesta $\le C k^{-\theta}(1+\log k)$ y el coeficiente del diámetro en unidades $W$ es al menos $c_1 b/B_s\ge c_2 k^\theta$ por (654). El fallo total se puede hacer menor que $0.01$ con $C'$ fijo grande. Si corresponde sumar la entrada, su techo cuesta $\le C(1+D/W)^{3/4}$, que se absorbe con media penalización y una constante. Las marcas del núcleo se pueden omitir de toda lista exterior. Así la medición de $O$ se hace en el exterior, incluso respecto de los cortes libres, contando sólo las marcas usadas.

## 3. Enlaces

Sea $F$ la condición de que **todas** las parejas de puntas de cilindros consecutivos, en sus distintas caras y usando el ambiente entero, admitan una conexión con $Z/M\ge-1$. Para $k$ grande se tiene
$$
                        \mathbb P(F)\ge0.99 .
 \tag{1082}
$$
Para cada enlace usamos (1074) en una losa fija de longitud $T'=2T/k$ que contiene los dos recintos, pudiendo prolongar la ley ordinaria. La duración es $\ge T'/4$. Tomamos
$$
     m'=\lceil m/k\rceil+\lceil L\log k\rceil,\quad
     b'=B_{T'/m'},\quad M'=m'b',\quad W'=m'(b')^2 ,
$$
con $L$ fijo grande.


Como $r=m/(k m')\le1$, por (654) se tiene $d_1 r^\Theta\le b'/b\le C r^\theta$. Resulta
$$
         W'\ge d_1^2 (W/k) r^{2\Theta-1}\ge d_1^2 W/k,
      \qquad M'/M\le C k^{-\theta}(m'/m)^{1-\theta}.
$$

El radio transversal necesario para cada enlace es $\le (A+4)W/k$. Por ello las constantes de (1074) son independientes de $L,k$. Se fija $L$ grande para que $k C e^{-c_3 m'}\le0.01$ para todo $k$ suficientemente grande. Después se aumenta $k$, usando $m'/m\le C_L(1+\log k)$, para que el coste $CM'$ quepa en $M$. Se reducirá $d_*$ según $k$ para disponer del umbral de duración $T'/m'$. Esto prueba (1082). El evento $F$ es creciente. Se exige en todas las fechas de la ventana y en ambas caras, y al añadir una marca se la puede omitir aun cuando introduzca nuevas caras en una fecha que antes admitía un único corte. La medibilidad es la de (1073) y (1074).


## 4. Ganancias internas

Sea $N>1$ fijo grande y $\nu\in(0,1)$ fijo pequeño. Tomamos $s$ con $B_s=\nu b$ y $n=\lceil Nm/\nu\rceil$. Por (620),
$$
                 s/u=\nu^2 U(q,1/b)/U(q,1/(\nu b))\le\nu^2.
$$
La duración común de los cilindros será $ns\le 2N\nu T\le T/(4k)$, tomando $\nu$ pequeño. Se reduce $d_*$ para que $s$ exista y supere el umbral de (640). Pedimos una conexión en $J_j$ entre las dos filas centrales redondeadas de cada cilindro interior con premio $Z/M\ge N$. Sin restricción espacial, el coste en probabilidad se acota desde abajo por
$$
                       p_*=p^{n(k-1)}
$$
con $p>0$ fijo. En efecto en los $n$ tramos de duración $s$ en cada cilindro basta ganar $B_s$ de premio corregido, usando las filas centrales redondeadas a cada corte, por (640) a nivel uno con margen de dos y la independencia temporal.

Sea $B$ el suceso de que en alguno de los intervalos $J_j$ completos, incluyendo tramos que cruzan sus subdivisiones, haya un tramo con una punta en el cilindro, $Z\ge0$ y $D/W\ge1/(2k)$. Por (1075), con $W/L_s=m/\nu^2$,
$$
 \mathbb P(B)\le C k(1+m/\nu^2)n^2
                \exp\{Cn-c_4 m/(k\nu^2)\}
                            \le p_*/10 .
 \tag{1083}
$$
Se toma $\nu$ suficientemente pequeño para los $k,N$ ya fijados. Los parámetros de (1075) son independientes de $\nu$. Fuera de $B$, toda conexión de premio suficiente entre las filas centrales queda dentro del núcleo, pues $1/W<1/(2k)$ reduciendo $d_*$.


El éxito $E$ de todas las conexiones restringidas a sus núcleos tiene probabilidad $\ge0.9p_*$ y es independiente de $O$. Por asociación de las condiciones crecientes $E,F$, $\mathbb P(F^c\mid E)\le0.01$. Restamos el coste incondicional de $B$ y queda
$$
                \mathbb P(E\cap F\cap O\cap B^c)\ge p_*/2
                                                    \ge e^{-Cm}.
$$
En esta cuenta los enlaces pueden usar los mismos relojes que determinan $E$.

## 5. Visitas y retornos

En cada $C_j$ interior sea $V_j$ el supremo de $Z/M$ entre puntas de ese cilindro en orden temporal, sin restricción intermedia. En el evento anterior $V_j\ge N$. Para toda consulta admisible, concatenando con $F$ y usando $i_0$ en las primeras puntas libres, obtenemos
$$
                       P_*\ge\sum_{j=1}^{k-1}V_j-k .
$$
Se puede aproximar cada supremo. Las puntas de $C_0,C_k$ no se mueven cuando están prescritas. El criterio $1/W<\eta$ se asegura al final. Los máximos de cada consulta son finitos y alcanzados por finitud de los conos retrospectivos desde las últimas puntas y por el acceso construido.

Sea ahora una ruta de $\Pi_d$. En cada cilindro interior visitado aislamos el tramo desde la primera a la última visita. Se admiten las dos caras de cada marca y las esperas en cada fila forman segmentos cerrados con sus caras, de modo que los extremos existen. Toda marca usada de un núcleo tiene ambas caras de la ruta en su cilindro por $1/W<1/k$. Por tanto cada tramo complementario usa sólo marcas exteriores aunque haya múltiples retornos. También se entiende así un corte anterior o posterior a un cobro sin movimiento.


Sea $U_j$ el premio $Z/M$ en la visita, o cero si no existe. De (1081) en a lo sumo $k$ complementos,
$$
                 0\le\sum_{j=1}^{k-1}(V_j-U_j)
                          \le k(1+C_0)+d .
 \tag{1084}
$$
Los sumandos son no negativos. Elegimos $N>k(1+C_0)+d+H+1$, con lo cual $P_*\ge H$, hay todas las visitas y cada una tiene premio positivo y diámetro $<W/(2k)$ por $B^c$.

En cada complemento el valor, incluida la entrada si corresponde, es al menos $-1-d$ en unidades $M$. En otro caso se lo mejoraría en más de $d$ por $F$, usando $i_0$ en caso de partida libre. Así cada uno, de duración $\le2T/k$, tiene diámetro a lo sumo $(C_0+1+d)W/(a_0 k^\theta)$ por (1081). Tanto en las visitas como en los complementos hay una punta en un cilindro a distancia $\le 2/k$ de la correspondiente muestra de $f$, a tiempo relativo distante de todo el tramo en $\le 2/k$. Por tanto el error máximo en (1080) es a lo sumo
$$
                 (3+2A)/k+(C_0+1+d)/(a_0 k^\theta) .
$$
Se fija $k$ suficientemente grande para (1082) y para que esta cota sea menor que $\epsilon$, después $N$, después $\nu$ y por fin $d_*$ y el umbral de $T$. Queda probado (1080).

## 6. Todas las fechas interiores y un signo prefijado

Para entrada de equilibrio o de edad afín arbitraria, independiente del futuro, la condición (1079) vale con probabilidad $\ge1-\gamma$ para $K$ grande según $A,\gamma$, por (559) o (1024).


Se puede fijar una sola excepción para todas las curvas y todos los $m$ admisibles a $T,q,a$ fijos. En efecto, en torno al entero más próximo al ancla $a$, en radios $2^j L_T$, $j\ge0$, el máximo del módulo de los incrementos corregidos queda bajo $C_\gamma 2^{3j/4}B_T$ simultáneamente salvo fallo de probabilidad $\le\gamma$ por el primer momento y suma geométrica. Como $W\ge c_5 L_T$ y
$$
          \frac{B_T}{M}\left(\frac{W}{L_T}\right)^{3/4}
                           =m^{-1/4}(b/B_T)^{1/2}\le1 ,
$$
basta restar el valor en $i_0$ y ampliar $K$. Luego fuera de esa excepción el piso de (1080) se conserva condicionalmente, como propiedad de la ley de los relojes futuros para cada curva y $m$. La afirmación no exige que un mismo evento de futuro sirva para todas las curvas.

Fijemos $0<\rho<1/2$, signo $e\in\{-1,1\}$ y consultas de duración $T$ con extremos determinados por
$$
              |i-a|,\ |j-cT-a|\le A_0 T^{2/3}.
$$
Son todas las parejas con esas cotas en semilla y todas esas llegadas con partida libre desde la recta, o desde una entrada de las descritas. Para $1\le z\le c_6 T^{1/3}$ y $d_0>0$ suficientemente pequeño, sea $\mathcal P$ la unión sobre las consultas con acceso de las rutas a distancia de premio físico corregido, incluida la entrada, a lo sumo $d_0 z^2 T^{1/3}$ del máximo de su consulta. Entonces

$$
 \begin{aligned}
 e^{-Cz^3}
 &\le \mathbb P\big\{\text{acceso en todas},\
       \inf_{\pi\in\mathcal P}\inf_{t/T\in[\rho,1-\rho]}
                     e(\xi(\pi(t),t)-a)\ge z T^{2/3}\big\}\\
 &\le \mathbb P\big\{\exists\pi\in\mathcal P,\ t\in[0,T]:
                 |\xi(\pi(t),t)-a|\ge z T^{2/3}\big\}
                   \le C e^{-c_7 z^3}.
 \end{aligned}
 \tag{1085}
$$
Se usa aquí la ley ordinaria incluyendo las entradas. Cada familia debe ser no vacía, y se admite una cantidad fija de entradas aleatorias, conjuntamente independientes del futuro.

En efecto, por (795),
$$
               W\asymp m^{1/3} T^{2/3},\qquad
               M\asymp m^{2/3}T^{1/3}.
$$
Para el piso tomamos $f$ nula en los extremos, igual a $2e$ en $[\rho,1-\rho]$ y lineal en ambos intervalos restantes. Tomamos $d=1$, $H=0$, $\epsilon=1/2$ y $K$ adecuado para tener todas las entradas buenas con probabilidad $\ge1/2$. Usamos $m=\lceil J z^3\rceil$, eligiendo $J$ fijo grande para que $W\ge zT^{2/3}$, $\eta W\ge A_0T^{2/3}$ y $M\ge z^2T^{1/3}$. Entonces (1080) implica el primer evento y su coste es el indicado reduciendo $c_6$ según los parámetros. En las entradas libres el ajuste de ancla afecta a todas las ofertas por igual al comparar con el máximo.


Para el techo fijamos en (1074) y 148 §5 el radio $A=1$ y permitimos una pérdida $M$. Con fallo $\le C e^{-c_8 m}$ el diámetro permitido es $\le C_1 W$. Usamos entonces $m=\lfloor \lambda z^3\rfloor$ para $z$ suficientemente grande, con $\lambda>0$ pequeño para que $C_1 W\le zT^{2/3}/3$. Tomamos $d_0\le1$ pequeño para que $d_0 z^2T^{1/3}\le M$. Subimos el umbral de $z$ para incluir las puntas prescritas en $|\xi-a|\le W$ y absorber $A_0 T^{2/3}$. En el buen evento no hay una excursión del tamaño pedido, pues la última punta está prescrita. Para los niveles restantes se amplía el prefactor. Se prueba así (1085) simultáneamente para una ventana de consultas y para todo el intervalo interior, con un mismo signo en el piso. La única intervención de la curvatura clásica fue la conversión final de unidades en (1085).
