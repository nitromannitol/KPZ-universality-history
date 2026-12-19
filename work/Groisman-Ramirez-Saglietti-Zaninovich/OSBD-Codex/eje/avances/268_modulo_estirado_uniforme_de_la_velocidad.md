# Un módulo uniforme de la velocidad hasta el eje

**14 de diciembre de 2026. Objetivo B.** Al ampliar el intervalo de precios hacia $-\infty$ se pierde la compacidad de las direcciones usadas en la prueba interior de velocidad. En el argumento por contradicción, la ventana de direcciones que se pide casi plana controla esa pérdida.

## 1. Resultado y entradas

Sea $R\in I=(-\infty,r_*)$ una pendiente interior fija, con $r_*=\lim_{c\uparrow1}r(c)$, con $v$ de [208]. Hay $C,d>0$ dependientes de $R$ tales que para $r,s\le R$, $r\ne s$,
$$
        \boxed{\displaystyle |v'(r)-v'(s)|\le
             C\exp\{-d\sqrt{\log(2+1/|s-r|)}\}.}                 \tag{1}
$$
La estimación es absoluta, sin normalizar ni $v'$ ni el precio. No se afirma una cota de potencia en $|s-r|$.

Usamos las siguientes versiones de la auditoría de densidad fija en lectura del 14 de diciembre, bajo `../avances/auditoria_kpz/prueba/`.

* `03_equilibrio.md`, cf6eb30e13fe82ad, (Ruido) y el equilibrio ordinario de precio realizado, con $\mathbb E\eta_i=r$, $\mathbb E\eta_i^+=v(r)-1$, independiente de los relojes futuros. Los datos son puntuales. En particular $\mathbb E|\eta_i|=2(v(r)-1)-r$.
* `04_listas.md`, 8498e4198f10e151, (Martingala), (Techo), traslación y (Oscilación). En §3 damos la dependencia para la traslación y la inversión de las trayectorias.
* `06_velocidad.md`, 854da77aad4e8c0d, (Inversas) y la prueba de (Velocidad), que seguimos con los cambios de abajo. De su conclusión se usa sólo el caso de un compacto **fijo**, ya probado. El [dictamen de la prueba común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f, es favorable a 04 y 06 con las entradas 01–03 y 05 allí identificadas. El paso de erosión que usamos está también en `05_semilla.md`, 97d1f8a88caf421a, (Erosión), antes de la estimación local Lipschitz. Basta [223, (3)], con su fuente y verificación en [223, §2].

Las entradas no usan la convergencia límite de semilla al eje, ni (CU) en pendientes móviles, ni el control de contactos. La auditoría integral de la línea interior es independiente de la extensión que damos aquí.

## 2. Elegir escalas y obtener la cota inicial

Por (Velocidad) en compactos fijos y $0\le v'\le1$, si falla (1) hay centros $r\to-\infty$, $H\to\infty$, $B=\sqrt H$ tales que
$$
                       v'(r+e^{-H})-v'(r-e^{-H})
                                  \ge\exp(-o(B)).
$$
En efecto se toman violaciones con $d\downarrow0$, $C\to\infty$, y $e^{-H}$ igual al semilargo. Por [208, (4)–(5)] todas las velocidades en el intervalo de radio uno alrededor de $r$ son $(1+o(1))|r|^{-2}$. Por tanto $\log|r|=o(B)$. Multiplicando el radio inicial por $e^B$ cada vez hasta antes de $e^{-H/2}$, hay al menos $B/3$ pares de radios sucesivos. La suma de los incrementos del logaritmo del ancho en velocidades es $o(B)$. Así existe un radio $\sigma$ con
$$
 \begin{aligned}
 e^{-H}&\le\sigma\le e^{-H/2},\qquad
        a=v'(r-\sigma),\quad b=v'(r+\sigma),\quad w=b-a,\\
 v'(r+e^B\sigma)-v'(r-e^B\sigma)&=(1+o(1))w,\qquad
                    \log(1/w)=o(B).
 \end{aligned}                                                     \tag{2}
$$
Para $j=v(r)$, $e=a,b$ y $\xi=-1,1$ respectivamente,
$$
 \begin{aligned}
    0&\le j-rx-G(x)\le\sigma &&(a\le x\le b),\\
    v(r+\xi\theta)-j-\xi\theta e&\le o(1)\theta w
                         &&(0\le\theta\le e^B\sigma).
 \end{aligned}                                                     \tag{3}
$$
La primera cota usa que el precio de $x$ difiere de $r$ en a lo sumo $\sigma$ y $v$ tiene pendientes en $[0,1]$. La segunda integra (2). Éstas son las condiciones (Ventana) de 06, salvo que los intervalos de velocidades se aproximan a cero.

Sea $c_0=(a+b)/2$, $K=[c_0-w/4,c_0+w/4]$, $\nu=1/16$, $w_0=w^2/(1+B)$, y con $H^+$ de [208] pongamos
$$
 \begin{aligned}
 F(t)&=\sup_{m/t\in K}
       t^{-1/2}\|(jt-rm-H^+(t,m))^+\|_4,\\
 D(T)&=w_0\vee\sup_{1\le t\le T}(t/T)^\nu F(t),\qquad U=D(T)\sqrt T ,
 \end{aligned}                                                     \tag{4}
$$
con supremo vacío cero. Para $t\ge1$,
$$
              F(t)\le C w^{-1}\sqrt{\log(\mathrm e+t)}
                                                 +\sigma\sqrt t .  \tag{5}
$$
En efecto en $K$ se tiene $w/4\le x=m/t\le1/3$ eventualmente. En [223, (3)] tomemos $z=10\log(\mathrm e+t)$, $p=C_0\sqrt{t(\log(\mathrm e+t)+z)}$. Si $t$ es suficientemente grande y $p\le wt/16$, entonces $(m-p/2)/(t-p)\in[w/8,1/2]$. Por concavidad y acotación de $G$ en $[0,1]$ una constante Lipschitz en ese intervalo es $C/w$. Así $H^+(t,m)\ge tG(x)-Cp/w$ salvo fallo $O((\mathrm e+t)^{-10})$. La pérdida positiva en el fallo cuesta a lo sumo $Ct$ porque $j-rx\le G(x)+\sigma$. Si $p>wt/16$ la cota trivial $Ct\le Cp/w$ basta. Los tiempos acotados se cubren aumentando $C$. Se obtiene (5).

Para todo $T$ de la ventana
$$
                e^{-3B/4}\le \sigma\sqrt T\le e^{-B/4}              \tag{6}
$$
resulta $\log T\asymp H$, $|\log D(T)|=o(B)$ y $\sigma T=o(U)$. Las potencias fijas de $|r|,w^{-1}$ y $D(T)^{\pm1}$ son todas $e^{o(B)}$.

## 3. Uniformidad de las dos estimaciones relativas

Verificamos con (4)–(6) las dos entradas cuantitativas de la reducción en 06. Escribimos $Z_z$ para el premio de un camino más $z$ por su avance menos $v(z)$ por su duración.

**Conexiones.** Para $T^{1/2}\le l\le T$ vale (Abanico) de 06 con constantes absolutas. En efecto, con una de las puntas fija se permiten desplazamientos a distancia $\le wl/32$ de $c_0l$. En los cortes a distancias $l_k=2^{-k}l\ge l^{1/4}$ de la punta variable se redondean las prolongaciones de velocidad $c_0$ a mallas de paso $\lfloor w l_k/64\rfloor$. Entre cortes se tienen velocidades en $K$, con $O(2^k)$ pares por nivel, pues $wl^{1/4}\to\infty$ y cada nodo tiene un número acotado de padres. Por (4) la suma de las cuartas normas de las pérdidas máximas por nivel para $Z_r$, con el premio truncado por cero, cuesta
$$
 C U(l/T)^{1/2-\nu}\sum_{k\ge1}2^{-k(1/4-\nu)}.
$$
Todos los desplazamientos son $\le1/2$ por unidad de tiempo, incluido el último tramo sin malla. La falta de algún acceso cuesta $\le C\exp(-d l^{1/4})$ por el cono de Poisson y unión sobre $O(l)$ pares, con $d$ absoluto. La pérdida en el último tramo con acceso es $\le C l^{1/4}$, por (3), y resulta absorbida. La construcción es determinista y vale para las dos orientaciones de la punta fija.

**Ventana de una punta.** Fijemos $A\ge1$ entero, $\tau=T/A$, $\theta=A U/(wT)$, $z=r$ o $z=r+\xi\theta$. Se tiene $\theta\le e^B\sigma$, pues $A D(T)/w=e^{o(B)}$ y $e^B\sigma\sqrt T\ge e^{B/4}$. Todos los precios están realizados. Por (3),
$$
                  v(z)-j-(z-r)c_0\le 2 A U/T .
$$
Para $m$ el entero más cercano a $c_0\tau$, (4) da
$$
          \mathbb E(\tau v(z)-zm-H^+(\tau,m))^+
                           \le U A^{-1/2+\nu}+2U+|z-r| .
$$
Usamos (Oscilación) de 04 con tramo $\tau$ y escala $B_1=C U$, con $C$ absoluto para $T$ grande según $A$. En la traslación de la entrada la probabilidad de falta de acceso es $\le Ce^{-d\tau}$ por $m/\tau\le1/2$. La suma de las medias de las diferencias de alturas sobre el soporte de a lo sumo $\tau^4$ filas es $\le C(1+|z|)\tau^5$ por el primer momento de §1. El término de precio en el fallo cuesta a lo sumo $C(1+|z|)\tau$ antes del factor exponencial. Se absorben los errores uniformemente, incluso al recomenzar desde una lista detenida de ese tamaño, pues $|z|\le e^{o(B)}$. El resto de (Oscilación) usa saltos y suma de tasas por tamaños de salto acotados por $v(z)\le2$, la deriva a parámetro constante que resulta por Taylor y la cola de salida del cono de tasa uno. Por tanto sus constantes son absolutas. La inversión para la punta inicial fija cuesta adicionalmente $|z|$ en 04, absorbido pues $|z|=o(U)$.

En consecuencia el supremo positivo de $Z_z$ a punta fija para duraciones de hasta $2T$ tiene cola $Ce^{-d x}$ al nivel $x\sqrt A\,U$. Al permitir la fila de la punta en una ventana de radio $2wT$ a tiempo fijo y duraciones hasta $T$, dividimos en $O(A)$ ventanas de radio $w\tau/100$. Por las conexiones simultáneas en una losa exterior independiente de largo $\tau$, con pérdida $\le C U$ a precio $z$ con probabilidad $\ge1/2$, cada ventana se reduce a una sola punta. El cambio de precio cuesta $\le 2U+\theta(w\tau/100+1)$ en cada prolongación. La cola es por ello $\le C A e^{-d x}$, y para el supremo positivo $Y$ obtenemos
$$
                 \mathbb E\exp(d'Y/(\sqrt A\,U))\le C' A .         \tag{7}
$$

Las constantes de (7) son comunes a todos los enteros $A$ fijos. El umbral a partir del cual se aplica puede depender de $A$.

## 4. Reducción y contradicción

Precisamos la aplicación de 06, secciones desde (Tira-relativa) hasta (Reducción). Son implicaciones de (3), las conexiones, (7), $\sigma T=o(U)$ y la ley de forma en cada dirección fija. Detallamos la uniformidad en $a,b$.

* En (Tira-relativa), para duraciones $\beta T\le L\le T$ y $\beta>0$ fija, el máximo afín a destino fijo a precio $r$ y duración $(1+\alpha)L$, $0<\alpha<1/4$, centrado por $j(1+\alpha)L$, tiene media no positiva por Jensen con el equilibrio y parte negativa de segunda norma $\le C U$ por dos conexiones centrales de igual duración y (4). Si falta acceso se paga a lo sumo $2jT$ en un evento exponencialmente raro. Así la probabilidad de superar $\epsilon U/2$ está separada de uno uniformemente en $\alpha$. La conexión final de duración $\alpha L$ permite tomar $\alpha$ pequeña y ensayar $\lfloor c\alpha/\eta\rfloor$ tiras independientes de radio $2\eta wL$, de velocidad $e$, con traslaciones enteras separadas, pues $wL\to\infty$. La probabilidad de premio centrado mayor que $\epsilon U$ en una tira tiende a cero al tomar el límite superior seguido de $\eta\downarrow0$. Por (7) con $A=1$ vale el mismo límite para el logaritmo del momento exponencial de la parte positiva en unidades de $U$ a un parámetro fijo suficientemente pequeño.
* En (Variación-relativa) se usa el límite de forma [208, (2)] a velocidad $e$ y horizonte $NL$ con $N\to\infty$ **después de fijados los precios y las duraciones**. Como $e<1$ no interviene el caso de la velocidad superior uno. El premio centrado es $\ge-2\sigma NL$ con alta probabilidad para algún camino. Por (Corte-extremo), si la suma de sus máximas desviaciones de la velocidad $e$ en cada losa está entre $(q-1)wLN$ y $qwLN$, y supera $\mu wLN$, la probabilidad se acota para $N$ grande por
$$
        [C A(q+2)\exp(-d\beta\sqrt A\max(\mu,q-1))]^N .
$$
Aquí se usaron (7) al partir la losa, el costo $o(1)\theta w NL$ de (3) y el conteo de centros en unidades $wL$ de 06. Los números de pruebas por losa no incluyen factores $1/e$ ni $1/w$. Para $\mu>0$ fijo se elige $A$ grande y se suma en $q$.
* El argumento de centros de 06, «Una trayectoria cerca de cada velocidad extrema», aplica entonces literalmente. Para $\delta,\epsilon>0$ fijos, un fallo de probabilidad $\ge p>0$ de alcanzar $-\epsilon U$ dentro de una tira de radio $\delta w L$ obligaría a perder en al menos $pN/4$ losas ordinarias. En efecto el redondeo con memoria a paso $\eta w L$ cuesta tasa de entropía $o_{\mu/\eta\downarrow0}(1)$, y deja a lo sumo $\mu N/\eta$ excepciones. El margen $(\delta-2\eta)wL>1$ absorbe las traslaciones enteras. Las ganancias totales se acotan por $\epsilon p N U/8$ con alta probabilidad, por (Tira-relativa), (7), independencia a lista fija y la unión de 06. Se fijan $\eta$, luego $\mu$, $A$, después $H$ grande y al final $N\to\infty$. La pérdida resultante contradice $\sigma T=o(U)$.
* Para $m/t\in K$, $\beta_0 T\le t\le T$, las duraciones de las dos tiras en «Cierre del descuento» son $\ge t/8$ porque $(m/t-a)/w\in[1/4,3/4]$. Las cuatro conexiones a velocidad $c_0$ y duración $\alpha t$ cuestan $O(\alpha^{1/2-\nu}U)$ en cuarta norma salvo fallo de acceso. Esto da pérdida en unidades de $U$ tendiente a cero en probabilidad. Al partir $m$ en $k$ partes casi iguales de duraciones proporcionales es lícito usar $m\to\infty$ pues $m\ge wt/4$. A $t=T$ la expansión de cuarto momento de 06 deja límite superior $k^{-1+4\nu}$ por (4) e independencia. El error de acceso exponencial es uniforme a $k$ fijo. Resulta $F(T)=o(D(T))$ en toda sucesión de (6).

En $e^{-5B/8}\le\sigma\sqrt t\le e^{-3B/8}$ debe valer $F(t)\le2w_0$. En caso contrario, para un $T\le t$ con $(T/t)^\nu F(T)\ge D(t)/2>w_0$, la nueva (5) todavía da $\log(t/T)=o(B)$. Luego $T$ sigue en (6) y $(T/t)^\nu D(T)\le D(t)$ contradice la reducción.

Finalmente en esta subventana y para $m/t\in K$,
$$
 \mathbb E|h_0(t)-h_{-m}(0)+rm-jt|\le C w_0\sqrt t .
$$
La variable es centrada y su parte negativa se paga por la pérdida. Si falta acceso el precio de la vertical y las diferencias de la entrada cuestan $O((1+|r|)t)$ en media antes del factor exponencial de falta de acceso, por independencia. Para $\sigma\sqrt{t_0}=e^{-B/2}$, $n=\lfloor c_0t_0\rfloor$, $t_1=4n/w$ se tiene $t_1\ge t_0$ eventualmente y $\log(t_1/t_0)=o(B)$. A tiempo $t_1$ se restan las dos variables de desplazamientos $\lfloor(c_0-w/8)t_1\rfloor$ y éste más $n$, ambos en el rango. La entrada en $n$ pasos centrada cuesta $\le Cw_0\sqrt{t_1}$ en primera norma. Aplicando a $n,t_0$ se obtiene
$$
            \mathbb E|h_0(t_0)-h_0(0)-jt_0|
               \le Cw_0\sqrt{t_0/w}=o(\sqrt{t_0}).
$$
Por (Poisson-cx) de 03 esta norma es al menos la desviación absoluta media de una Poisson de media $jt_0$. Dividida por $\sqrt{t_0}$ esa última tiende a $\sqrt{2/\pi}$, pues $j\to1$, $jt_0\to\infty$ y las variables estandarizadas tienen segunda norma uno. Esto concluye la contradicción. $\square$
