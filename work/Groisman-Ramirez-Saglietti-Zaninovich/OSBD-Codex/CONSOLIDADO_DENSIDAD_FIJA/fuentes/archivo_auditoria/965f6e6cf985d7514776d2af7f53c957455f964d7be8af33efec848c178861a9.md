# Concavidad estricta y módulo de la velocidad

Probamos a la vez que $v$ es diferenciable y que en cada compacto de $I=(-\infty,r_*)$, $r_*=\lim_{c\uparrow1} r(c)$, existen $C,d>0$ tales que
$$
    |v'(r_2)-v'(r_1)|\le C\exp\{-d\sqrt{\log(2+1/|r_2-r_1|)}\},
                           \qquad r_1\ne r_2 .
 \tag{Velocidad}
$$
Por la continuidad y monotonía de $r(c)$ y la positividad de las subderivadas de $v$, su límite cuando $c\downarrow0$ es $-\infty$. Todo precio de $I$ está realizado y todas sus subderivadas pertenecen a $(0,1)$. En efecto, subderivada uno impondría pendiente uno a la derecha por convexidad, dejando sin realizar precios mayores de $I$. Si $r_*<\infty$, $v$ es afín de pendiente uno a la derecha. Un precio que admita varias subderivadas, incluso $r_*$, está realizado por una dirección interior entre dos de ellas.

## Dos posibles fallos

Trabajaremos con una sucesión, $H\to\infty$, $B=\sqrt H$, y datos $r,\sigma,a,b,w=b-a>0$. El precio $r$ estará realizado, $j=v(r)$, $0<a<b\le1$, $c_0=(a+b)/2$, $K=[c_0-w/4,c_0+w/4]$. Las $K$ quedan en un compacto interior común. Tendremos
$$
 \begin{gathered}
 e^{-H}\le\sigma\le e^{-H/2},\qquad \log(1/w)=o(B),\\
 0\le j-rx-G(x)\le\sigma \qquad(x\in[a,b]\cap(0,1)),\\
 v(r+\xi\theta)-j-\xi\theta e\le o(1)\,\theta w,
           \qquad 0<\theta\le e^B\sigma ,
 \end{gathered}
 \tag{Ventana}
$$
para $(e,\xi)=(a,-1),(b,1)$. Siempre se usan precios en un intervalo acotado.

**Esquina de $v$.** Si para algún $r$ la subdiferencial es $[a,b]$ de ancho positivo, mantenemos fijos esos datos y tomamos $\sigma=e^{-H}$. Las cotas resultan de la afinidad de $G$ entre esas velocidades y de las derivadas laterales en $r$. Para $b<1$ los precios auxiliares son realizados a $H$ grande. Si $b=1$, faltará posiblemente el precio superior, caso tratado expresamente abajo.

**Fallo del módulo después de excluir las esquinas.** Una función convexa diferenciable tiene derivada continua. Si fallase (Velocidad), tomando $d\downarrow0$ y $C\to\infty$ tendríamos pares $r\pm e^{-H}$ en un compacto de $I$ con diferencia de velocidades $\ge e^{-o(B)}$. Multiplicamos los radios sucesivamente por $e^B$ hasta antes de $e^{-H/2}$. Hay al menos $B/3$ pares consecutivos y los incrementos del logaritmo de la anchura de velocidades son no negativos y suman $o(B)$. Para algún par $\sigma,e^B\sigma$, las velocidades $a=v'(r-\sigma)$, $b=v'(r+\sigma)$ tienen entonces ancho $w$ y las exteriores ancho $(1+o(1))w$. Las exteriores se apartan de las correspondientes interiores en $o(w)$. Integrar la derivada al cambiar el precio prueba la última desigualdad de (Ventana). Para la anterior se compara con un minimizador entre $r-\sigma$ y $r+\sigma$, usando que $v(z)-zx$ es $1$-Lipschitz en $z$. Todos los precios pertinentes están en una ampliación compacta interior. Aquí $w\to0$.

## Descuento entre escalas

Fijamos $\nu=1/16$, $w_0=w^2/(1+B)$ y
$$
 \begin{aligned}
 F(t)&=\sup_{m/t\in K} t^{-1/2}
           \|(jt-rm-H^+_{0,t}(0,m))^+\|_4,\\
 D(T)&=w_0\vee\sup_{1\le t\le T}(t/T)^\nu F(t),\qquad U=D(T)\sqrt T .
 \end{aligned}
 \tag{Descuento}
$$
Un supremo vacío en $F$ vale cero. Usaremos tiempos
$$
                   e^{-3B/4}\le \sigma\sqrt T\le e^{-B/4}.
 \tag{Tiempos}
$$
Por (Puntual) y (Ventana), $F(t)\le C\sqrt{\log(\mathrm e+t)}+\sigma\sqrt t$. Por tanto $\log T\asymp H$, $e^{-o(B)}\le D(T)\le C B$, $\sigma T=o(U)$. El factor $1/(1+B)$ del piso permite tratar también el ancho constante. Todos los límites siguientes son válidos a lo largo de cualquier sucesión en (Tiempos).


**Abanico.** En una losa de longitud $T^{1/2}\le l\le T$ se puede conectar una punta fija con todas las filas del otro extremo con desplazamientos $|m-c_0 l|\le w l/32$, fijando la punta inicial o la final. Salvo fallo de probabilidad $\le C e^{-d l^{1/4}}$, hay caminos con
$$
      Z_r\ge- U(l/T)^{1/2-\nu} V,\qquad \|V\|_4\le C .
 \tag{Abanico}
$$
Todo se mide en esa losa. Para salida fija y llegada $y$, a tiempos $l-l_k$ con $l_k=2^{-k}l\ge l^{1/4}$, $k\ge1$, aproximamos $y-c_0 l_k$ por la fila más próxima en una malla de paso $\lfloor w l_k/64\rfloor$. El error de desplazamiento es $\le wl/32+w l_1/64$ en el primer tramo y $\le w(l_{k-1}+l_k)/64$ en los demás. Sus duraciones son $l_k$, con velocidades en $K$. Como $w$ domina toda potencia inversa de $T$, el paso de la malla es comparable a $w l_k$. Hay $O(2^k)$ hijos y un número acotado de padres posibles por hijo. Por (Descuento) la norma cuarta del máximo de las pérdidas con $H^+$ por nivel es
$$
           \le C2^{k/4} U(l_k/T)^{1/2-\nu},
$$
sumable geométricamente. La pérdida del último tramo es $O(l^{1/4})$ con acceso, absorbida por la escala anunciada. El fallo de acceso simultáneo cuesta lo indicado por unión sobre $O(l)$ parejas con velocidades en un compacto interior. Para llegada fija usamos nodos próximos a $x+c_0 l_k$ en tiempos $l_k$ desde cada salida $x$, leyendo los premios hacia adelante.

## Variación de precio y máximos en una ventana

Sea $A\ge1$ entero fijo y
$$
        \theta=\frac{A U}{wT},\qquad z=r+\xi\theta,\qquad \tau=T/A .
$$
Como $e^B\sigma\sqrt T\ge e^{B/4}$ y $A D(T)/w=e^{o(B)}$, rige (Ventana). En particular $v(z)-j-(z-r)c_0\le 2A U/T$. Estas cotas se usan con $A$ fijo antes del límite, aunque lo podamos elegir tan grande como necesitemos.

Consideremos la parte positiva $Y_z$ del mayor $Z_z$ de duración variable entre cero y $T$ con tiempo de inicio fijo y fila inicial en una ventana de radio $2wT$, o bien con la restricción correspondiente en el destino. Se cumple para $z$ y para $r$,
$$
 \mathbb P(Y_z>x\sqrt A\,U)\le CA e^{-d x},\qquad
 \mathbb E\exp\{d'Y_z/(\sqrt A\,U)\}\le C'A ,
 \tag{Caja-relativa}
$$
con constantes independientes de $A$ para índices suficientemente avanzados según $A$. Para $r$ solo se puede tomar $A=1$.

En efecto, para un precio realizado aplicamos (Oscilación) a duración de tramo $\tau$ y $m$ entero más próximo a $c_0\tau$. Vale $m/\tau\in K$ y la pérdida positiva en primera norma es a lo sumo
$$
       U A^{-1/2+\nu}+2U+|z-r|
$$
por (Descuento) y el cambio de precio. Podemos tomar $B_1=C U$ con $C$ independiente de $A$. A punta fija se obtiene la cola en (Caja-relativa) hasta duración $2T$ con $n=2A$. Dividimos la ventana en $O(A)$ de radio $w\tau/100$. Para cada una se antepone o agrega una losa independiente de longitud $\tau$ que conecte simultáneamente sus filas a una punta fija, a desplazamiento central $c_0\tau$ salvo redondeo. Por (Abanico) la pérdida en $Z_r$ es $\le C U A^{-1/2+\nu}$ con probabilidad al menos $1/2$, y en $Z_z$ el costo adicional es $\le C U$ por la cota de precio y el error de desplazamiento. Se usa la cola a punta fija, se suman las ventanas y se integra con $0<d'<d$.


**Precio por encima del intervalo realizado.** En el caso restante $b=1$, $z=r+\theta$, la convexidad y el techo uno de las subderivadas dan $v(z)=j+\theta$. Para cada camino,
$$
           Z_z=Z_r+\theta(\Delta i-\Delta t).
$$
Desde una fila fija a tiempo fijo, el máximo número de avances posibles como función de la duración es un proceso de Poisson de tasa uno, en la dirección de exploración requerida. Esto vale hacia atrás y hacia adelante, usando límites laterales en los extremos. Para $x\ge1$ la probabilidad de que el término adicional supere $x\sqrt A\,U$ en alguna duración hasta $T$ desde alguna fila de la ventana es a lo sumo
$$
 C(1+T)\exp\{-d\min(x^2 w^2 T/A,\ x w T/\sqrt A)\}.
$$
En efecto se aplica la desigualdad maximal a la exponencial de Poisson centrada al umbral $x wT/\sqrt A$, optimizando el parámetro hasta uno, y se unen las filas. Aquí $w$ es incluso fijo y positivo. Para $T$ grande según $A$ se absorbe el prefactor en una cola exponencial en $x$. La cota para $r$ da (Caja-relativa) sin postular un equilibrio a $z$.

## Excesos en tiras angostas

Fijemos $0<\beta<1$ y $\beta T\le L\le T$. Fijado un intervalo temporal determinista de longitud $L$, sea $P(\eta)$ la parte positiva del supremo de $Z_r$ sobre trayectorias que lo recorren en la tira $|i(u)-eu-y|\le 2\eta wL$, con extremos libres, $e=a$ o $b$. Por estacionariedad se traslada el intervalo a $[0,L]$ ajustando $y$. La uniformidad en el intervalo queda fuera de la esperanza. Para algún $\lambda>0$ uniforme,
$$
 \lim_{\eta\downarrow0}\limsup_{H\to\infty}\sup_{e,y,L}
           \log\mathbb E\exp(\lambda P(\eta)/U)=0 .
 \tag{Tira-relativa}
$$
Por (Caja-relativa) con $A=1$ y $2\lambda\le d'$ basta que la probabilidad de superar $\epsilon U$ tienda a cero con esos límites para todo $\epsilon>0$.

Tomamos una duración de prolongación $\alpha L$, $0<\alpha<1/4$ pequeña fija. El máximo de origen libre a precio $r$ hacia un destino fijo en duración $(1+\alpha)L$, centrado por $j(1+\alpha)L$, tiene media no positiva y parte negativa de norma segunda $\le C U$ independientemente de $\alpha$. Para lo segundo imponemos en cada mitad un desplazamiento entero próximo a $c_0$ por la duración de la mitad. Las dos duraciones son menores que $T$ y ambas razones están en $K$. Aplicamos (Descuento), usando la cota por $j(1+\alpha)L$ para la parte negativa en los fallos de acceso exponencialmente raros. Si la probabilidad de exceder $\epsilon U/2$ es $p$, entonces $p\epsilon/2\le C\sqrt{1-p}$. De aquí $p\le1-d_\epsilon$ con $d_\epsilon>0$ independiente de $\alpha$.

En la prolongación conectamos por (Abanico) todas las filas de una ventana de radio $w\alpha L/100$ al destino fijo elegido a desplazamiento aproximadamente $c_0\alpha L$. Tomamos $\alpha$ tan pequeña que salvo probabilidad $\le d_\epsilon/2$ la pérdida sea $\le\epsilon U/2$. En esa ventana caben los destinos de al menos $\lfloor c\alpha/\eta\rfloor$ traslaciones enteras de la tira con centros separados por más de $4\eta wL$, para $\eta$ suficientemente pequeña y después $H$ grande. Los ensayos de exceso $\epsilon U$ son independientes por separación de las regiones de marcas y tienen la misma probabilidad $p_*$. Un éxito y la conexión implicarían el exceso anterior. Por tanto $(1-p_*)^{\lfloor c\alpha/\eta\rfloor}\ge d_\epsilon/2$. Esto prueba (Tira-relativa).


## Variación de una trayectoria larga

Para cada $\mu>0$ fijo y $H$ suficientemente grande, con probabilidad tendiente a uno al crecer el entero $N$ existe un camino desde la fila cero en $[0,NL]$ tal que
$$
 Z_r\ge -2\sigma NL,\qquad
 \sum_{k=0}^{N-1}B_k\le\mu wNL,\qquad
 B_k=\sup_{0\le u\le L}|i(kL+u)-i(kL)-eu| .
 \tag{Variación-relativa}
$$
En el límite en $N$ todos los demás parámetros quedan fijos. Tomamos como destino $\lfloor e'NL\rfloor$ con $e'=e$ si $e<1$ y $e'=1-\sigma$ si $e=1$. Este último caso tiene $w$ fijo, así que $e'\in(a,b)$ para $\sigma$ pequeño. Por (Forma) y (Ventana) existe con alta probabilidad un camino de esos extremos que cumple el requisito de premio.

Para acotar la variación de todos ellos, elegimos $n_k$ entero más próximo a $(i(kL)-ekL)/(wL)$, con $n_0=0$. En la clase $q\ge1$ entera definida por
$$
      q-1\le \sum_k B_k/(wNL)<q
$$
se tiene $\sum_{k=1}^N|n_k-n_{k-1}|\le(q+1)N$, luego a lo sumo $[C(q+2)]^N$ listas por signos y composiciones.

En cada losa cortamos al alcanzar el desvío máximo, admitiendo un límite lateral de marca. Para los dos tramos sean $d_i=\Delta i-e\Delta t$ sus desvíos. El módulo del primero es $B_k$ y la suma con signos de todos los $d_i$ tiene módulo $\le1+\sigma NL$. En los tramos con $\xi d_i>0$ cambiamos el precio de $r$ a $z=r+\xi\theta$ de (Caja-relativa), conservando $r$ en los demás. La suma de los desvíos positivos en esa orientación es al menos $(\sum B_k-1-\sigma NL)/2$. Para cada lista determinista, sea $Y_k$ la suma de cuatro máximos positivos, uno por cada precio y elección de punta de tiempo fijo, en la ventana de radio $wL$ del centro indicado por la lista en ese corte. Restringimos las duraciones a la losa misma. Por (Ventana),
$$
    Z_r\le\sum_k Y_k-\frac{\theta}{2}\left(\sum_k B_k-1-\sigma NL\right)
                           +o(1)\theta wNL .
 \tag{Corte-extremo}
$$
En los cortes laterales, el tramo que excluye la marca se aproxima por tiempos sin ella, y el otro la incluye, con el precio y duración correspondientes. No se enumeran las filas del corte variable.

Las $Y_k$ son independientes a lista fija por separación de losas y satisfacen por Hölder $\mathbb E\exp(d_1Y_k/(\sqrt A\,U))\le C_1 A$. Para $\sum B_k\ge\mu wNL$ y $Z_r\ge-2\sigma NL$, como $\sigma T=o(U)$ y $\sigma=o(w)$, (Corte-extremo) exige
$$
             \sum_k Y_k\ge(\beta/4) A U N\max(\mu,q-1)
$$
si primero fijamos $A$, después tomamos $H$ grande y al final $N$ grande. Chernoff y la unión sobre listas dan
$$
 \sum_{q\ge1}\left[C_2 A(q+2)
      \exp\{-d_2\beta\sqrt A\,\max(\mu,q-1)\}\right]^N .
$$
Elegimos $A$ grande según $\mu,\beta$ de modo que los corchetes sean $\le1/2$ y sumables. El costo tiende a cero con $N$, lo que da (Variación-relativa).


## Una trayectoria cerca de cada velocidad extrema

Para $\delta,\epsilon>0$ fijos en cualquier tira de radio $\delta wL$ y velocidad $e$ hay una trayectoria en toda la duración $L$ de $Z_r\ge-\epsilon U$ con probabilidad tendiente a uno en la sucesión. Se afirma uniformidad de la probabilidad en el centro, $e$ y $L\in[\beta T,T]$.

Si el fallo tuviese probabilidad $\ge p>0$ en una subsucesión, fijemos $0<\eta<\min(1,\delta/4)$ por disminuir. En un camino de (Variación-relativa), para $y_k=i(kL)-ekL$ elegimos centros múltiplos de $l=\eta wL$ empezando en cero. Mantenemos el anterior si dista de $y_k$ a lo sumo $l$, en otro caso tomamos el múltiplo más próximo a $y_k$. Cada cambio consume variación de al menos $l/2$ desde el anterior y mueve el centro a lo sumo esa variación más $l$. En unidades de $l$ la variación de la lista es $\le3\mu N/\eta$. Excepto en un conjunto $E$ de a lo sumo $\mu N/\eta$ losas, el camino está en la tira de radio $2l$ del centro correspondiente al comienzo de la losa. En efecto basta $B_k\le l$. Para $d=\lfloor3\mu N/\eta\rfloor$ el número de listas con conjunto de excepciones es a lo sumo
$$
            2^d\binom{N+d}N\sum_{s\le\mu N/\eta}\binom Ns .
$$
La tasa logarítmica por losa puede hacerse arbitrariamente pequeña tomando $\mu/\eta$ pequeño y $N$ grande.

Cada tira reducida de la lista tiene probabilidad de fallo al menos $p$, pues por traslación en tiempo y entera en espacio puede incluirse en la del supuesto fallo, usando $(\delta-2\eta)wL>1$. En una lista determinista hay al menos $pN/2$ fallos salvo probabilidad $\le e^{-d_p N}$ por independencia. En las losas fuera de $E$ mayoramos los excesos positivos por los de las tiras reducidas. En las de $E$ usamos los de destino en la ventana de radio $l$ centrada en el centro elegido para el corte siguiente, sumándole $e$ por el tiempo de ese corte. Así se cubren todos los destinos incluso con variaciones grandes. No se condiciona en las prolongaciones usadas para estimar las leyes marginales.

A lista y $E$ fijos estos mayorantes son independientes. Fijamos un $\lambda>0$ pequeño para (Tira-relativa) y (Caja-relativa) con $A=1$. Fijamos $\eta$ pequeña para que fuera de $E$ el logaritmo del momento exponencial a parámetro $\lambda$ en unidades de $U$ sea $\le\lambda\epsilon p/32$ para $H$ grande. En $E$ está acotado por $C$. Tomamos $\mu/\eta\le p/4$ y $C\mu/\eta\le\lambda\epsilon p/32$. Por Chernoff la suma de los mayorantes supera $\epsilon pNU/8$ con probabilidad $\le e^{-\lambda\epsilon pN/16}$. Disminuimos $\mu$ para que el conteo tenga tasa inferior a $\min(d_p,\lambda\epsilon p/16)$. Con esos parámetros fijamos $A$ en la prueba de (Variación-relativa), elegimos $H$ grande y luego enviamos $N$ a infinito. Con alta probabilidad todo camino del control de variación tiene al menos $pN/4$ fallos fuera de $E$, y por ello $Z_r\le-\epsilon pNU/8$. Contradice (Variación-relativa) por $\sigma T=o(U)$.


## Cierre del descuento

Para $\beta_0>0$ fijo, $t\in[\beta_0T,T]$, $m/t\in K$ y $0<\alpha<1/16$ fijamos
$$
 L_a+L_b=(1-4\alpha)t,\qquad a L_a+b L_b=m-4\alpha c_0t .
$$
Ambas longitudes son al menos $\beta_0T/8$. Consideramos la línea quebrada desde cero hasta $m$ con pares de duración y velocidad
$$
 (\alpha t,c_0),\ (L_a,a),\ (\alpha t,c_0),\
                  (\alpha t,c_0),\ (L_b,b),\ (\alpha t,c_0).
$$
Fijamos por redondeo la fila entre los dos tramos centrales. En las piezas segunda y quinta usamos las trayectorias anteriores con $\beta=\beta_0/8$, $\delta=\alpha/200$, a pérdida conjunta $\le2\epsilon U$ con alta probabilidad. Las restantes piezas tienen una punta fija y requieren error de desplazamiento $\le\delta wt+1\le w\alpha t/100$. Por (Abanico) conectan simultáneamente las filas necesarias, con pérdidas totales de norma cuarta $\le C\alpha^{1/2-\nu}U$ salvo fallo de acceso de probabilidad tendiente a cero. Tomando $\epsilon,\alpha$ arbitrariamente pequeños se obtiene convergencia a cero en probabilidad de la pérdida dividida por $U$, uniforme en $t,m$ indicados.

A $t=T$ dividimos $m$ en $k$ enteros $m_i$ lo más iguales posible y $T$ en las duraciones $t_i=T m_i/m$. A $k$ fijo las pérdidas en unidades de $U$ de cada pieza son independientes, de norma cuarta $\le(t_i/T)^{1/2-\nu}$ y tienden a cero en probabilidad, aplicando lo anterior con $\beta_0=1/(2k)$. Salvo fallo de acceso de probabilidad $\le C_k e^{-d_k T}$ la pérdida positiva total se acota por la suma. En la excepción es a lo sumo $C T/U$ tras normalizar. En la cuarta potencia de la suma los términos mixtos tienden a cero por independencia y convergencia de momentos de orden menor. Los puros dejan un límite superior $\le k^{-1+4\nu}$. Al crecer $k$ obtenemos para cada sucesión de (Tiempos)
$$
                           F(T)=o(D(T)).
 \tag{Reducción}
$$
En la subventana $e^{-5B/8}\le\sigma\sqrt t\le e^{-3B/8}$ se cumple $F(t)\le2w_0$ eventualmente. En efecto, si no, elegimos $T\le t$ tal que $(T/t)^\nu F(T)\ge D(t)/2>w_0$. Por $F(T)\le CB$ resulta $\log(t/T)=O(\log B+\log(1/w))=o(B)$. Así $T$ sigue en (Tiempos). Pero $(T/t)^\nu D(T)\le D(t)$ por la definición, en contradicción con (Reducción).


## Contradicción por el ruido

En $\mu_r$ ordinaria la variable $Y_m(t)=h_0(t)-h_{-m}(0)+rm-jt$ tiene media cero. Con acceso su parte negativa se acota por la pérdida de la semilla desde $-m$. Sin acceso se acota por $jt+|r|m+|h_0(0)-h_{-m}(0)|$ de media $O(t)$, independiente del fallo exponencial. Por tanto en la subventana,
$$
 \sup_{m/t\in K}\mathbb E|Y_m(t)|
             =2\sup_{m/t\in K}\mathbb E Y_m(t)^-\le C w_0\sqrt t .
$$
Sea $\sigma\sqrt{t_0}=e^{-B/2}$, $n=\lfloor c_0t_0\rfloor$, $t_1=4n/w$. Ambas duraciones están en la subventana por $\log(1/w)=o(B)$. Tomamos $m=\lfloor(c_0-w/8)t_1\rfloor$. Los avances $m,m+n$ tienen razones en $K$. Restando ambas variables a destino común y trasladando resulta
$$
          \mathbb E|h_0(0)-h_n(0)-rn|\le C w_0\sqrt{t_1}.
$$
Por la cota para $Y_n(t_0)$ se deduce
$$
        \mathbb E|J_0(t_0)-jt_0|\le Cw_0\sqrt{t_0/w}
                     =C\frac{w^{3/2}}{1+B}\sqrt{t_0}.
$$
Esto contradice (Ruido), uniforme en las tasas consideradas. La comparación (Poisson-cx) se aplicó sólo a la corriente, con las dos observaciones en la misma fila. Su orientación no permite aplicarla directamente a $Y_m(t)$ para $m>0$.

Primero se excluyen todas las esquinas de $v$. Resulta $v\in C^1(\mathbb R)$ y
$$
           v'\colon I\longrightarrow(0,1),\qquad
            -G'\colon (0,1)\longrightarrow I
 \tag{Inversas}
$$
son homeomorfismos inversos estrictamente crecientes, pues cada dirección tiene un único precio y ahora cada uno de estos precios tiene una sola dirección. En particular $G$ es estrictamente cóncava y $v$ estrictamente convexa en $I$. Después la misma contradicción excluye el fallo de (Velocidad). La compacidad local en una variable equivale a la de la otra. La cota obtenida no da todavía curvatura de segundo orden.

