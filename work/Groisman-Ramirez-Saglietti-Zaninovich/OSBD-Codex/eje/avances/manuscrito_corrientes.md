# Corrientes y perfiles de OSBD cerca del eje

**Contacto a todas las edades y movimiento browniano sin restricción de grado**

**Manuscrito de investigación · Tomo IX · 14 de diciembre de 2026**

## Resumen

Para el equilibrio ordinario de OSBD obtenemos un principio de invariancia de la corriente en el tiempo y del perfil en el espacio. Basta que diverjan el tamaño observado y el módulo de la pendiente. Los dos límites se prueban con aproximaciones en norma uniforme media que no requieren fijar una relación entre esas escalas.

La estimación central controla el exceso de contacto para dos destinos deterministas distintos, el de la izquierda a una época igual o posterior o ambos en la misma fila, en la suma sobre todas las aristas y todas las edades. Al pasar una marca de prueba por las demás, contamos las capas enteras desde el extremo izquierdo. El costo en el generador temporal queda acotado precisamente por ese exceso y por la contribución del borde de cada lectura anterior.

El tomo presupone las entradas de equilibrio a precio fijo enumeradas en los capítulos. La aplicación de la identificación interior de varianza se separa de las cotas directas en tiempo y espacio. La auditoría integral de la línea interior sigue abierta.

## Modelo y ley de observación

En la recta, en cada marca del reloj de tasa uno de la fila $i$ ponemos $h_i\gets1+\max(h_i,h_{i-1})$. La pendiente media de los gradientes $\eta_i=h_{i-1}-h_i$ es $r=r(c)$, con velocidad $c=v'(r)>0$ y flujo $j=v(r)$. Ponemos $M=c^{-1/2}$. Así $r\sim-M$ y $j-1\sim M^{-1}$ al acercarse al eje.

Los cortes son deterministas. El perfil de gradientes en cada corte tiene la ley ordinaria de equilibrio independiente de los relojes posteriores. En una fila $y$ fijamos
$$
  Y_t=h_y(t)-h_y(0)-jt,\qquad S_n=h_{y-n}(0)-h_y(0)-rn.
$$
Una marca incrementa la altura de su fila en $f_i=1+\eta_i^+$. Se toma $V(t)=\mathbb E Y_t^2$. Las constantes valen para cada elección de las puntas, sin tomar un supremo en la ley de una punta elegida después de observar los relojes.

## Varianza y normalización

Para algún $d>0$, con $\epsilon_M=\exp(-d\log M/\log\log M)$ y $M$ suficientemente grande, se tienen
$$
 \begin{aligned}
             0&\le V'(t)-j\le C\epsilon_M,\qquad t>0,\\
 j&\le\liminf_n\frac{\mathbb E S_n^2}{M^2 n}
       \le\limsup_n\frac{\mathbb E S_n^2}{M^2 n}\le j+C\epsilon_M .
 \end{aligned}
$$
Por tanto si existe a cada pendiente fija la varianza por sitio $\chi(r)=\lim_n\mathbb E S_n^2/n$, resulta $\chi(r(c))\sim1/c$. En [276] se encuentra otra vía desde la identidad interior de contactos. La prueba de [279] da los dos límites inferior y superior directamente, sin esa identidad.

## De los momentos al contacto

En [268]–[271] se controlan los cambios de velocidad y los momentos a duraciones y longitudes arbitrarias, todavía con pérdidas. Los capítulos [272]–[275] sustituyen el costo de una unión sobre un horizonte creciente por estimaciones bajo la medida de aristas. Para los déficits grandes se emplean dos bandas de trayectorias y el crecimiento obligado de un máximo lateral.

En [276] se combinan esas cotas con la modificación local del tomo VIII. Para una punta tardía a la izquierda o en la misma fila se descuenta la respuesta en el borde de la lectura temprana. Este descuento domina la pérdida de masa de las separaciones.

## Aristas y capas enteras

La comparación de recorridos de [277] permite reemplazar una variación por inserción por la diferencia hacia adelante a tasa media. El test es invariante por traslación vertical y lee sólo una punta $a=(x,t)$ y una lista finita de otras puntas $b=(y,s)$ con $y\ge x$ y $s\le t$, todas deterministas. El error se acota por $C\epsilon_M$ multiplicado por la suma de sus constantes de Lipschitz en esas coordenadas $b$. El control se obtiene antes de normalizar las alturas.

En [278] se comparan incrementos sucesivos con los de un proceso de Poisson independiente de tasa $j$. Para $T\ge1$ el suavizado de poligonales y las cotas de momentos dan un acoplamiento con un browniano estándar sobre $[0,1]$ para $Y_{T\cdot}/\sqrt T$ de costo medio en supremo a lo sumo $C(\epsilon_M+T^{-1/2})^{1/8}$.

## Perfil a toda escala

En [279] se combina el régimen polinómico del tomo V con una extensión de la comparación de bandas. Para $S$ interpolado, $n\ge1$ entero y algún $d_0>0$,
$$
    \left\|\sup_{0\le u\le n}|Y_{M^2u}-S_u|\right\|_4
             \le C M\sqrt n\exp(-d_0\sqrt{\log(2+n)}).
$$
En particular para $n,M\to\infty$ arbitrarios el perfil $S_{n\cdot}/(M\sqrt n)$ converge a movimiento browniano estándar en norma uniforme bajo un acoplamiento. La ley bilateral se obtiene reanclando un intervalo mayor. Para comparar $h_{y+k}(0)-h_y(0)+rk$ con una corriente se reancla también ésta, usando la diferencia entre los tiempos $M^2(n-k)$ y $M^2n$ en la fila $y+n$.

## Alcance para la semilla

Se dispone así de la entrada de equilibrio con la difusividad del eje en toda escala. La ley estacionaria no afirma que la altura de semilla en su característica esté gobernada por un browniano. Faltan la forma en intervalos arbitrariamente pequeños de velocidad y el paso al campo límite fuera del rango del tomo I.

## Bibliografía

* **[Vol]** *Deposición balística unilateral cerca del eje. Fluctuaciones Tracy–Widom GUE y convergencia localmente uniforme al directed landscape*. Tomo I de la investigación cerca del eje, diciembre de 2026.

* **[Forma]** *La forma física de OSBD cerca del eje. Costo de las visitas, pendiente y tres correcciones al centro*. Tomo II de la investigación cerca del eje, diciembre de 2026.

* **[Obs]** *OSBD en un mismo ambiente cerca del eje. Direcciones, acoplamiento y leyes empíricas de las alturas y los campos*. Tomo III de la investigación cerca del eje, diciembre de 2026.

* **[Curvas]** *Trayectorias de OSBD cerca del eje. Acción, confluencia y saltos de las geodésicas del directed landscape*. Tomo IV de la investigación cerca del eje, diciembre de 2026.

* **[Equil]** *Equilibrio y discrepancias de OSBD cerca del eje. Del horizonte estacionario a las brechas entre sitios y entre eventos*. Tomo V de la investigación cerca del eje, diciembre de 2026.

* **[Muestreo]** *Dos leyes de muestreo en OSBD y el modelo libre. Acoplamientos por unidad de masa y observación desde un sitio ocupado*. Tomo VI de la investigación cerca del eje, diciembre de 2026.

* **[Expansion]** *Expansiones de la forma física de OSBD. Grupos de visitas, intervalos certificados y el logaritmo del costo individual*. Tomo VII de la investigación cerca del eje, diciembre de 2026.

* **[Unif]** *Perfiles y contactos de OSBD cerca del eje. Comparación sin restricción de grado y estimaciones de equilibrio a edades crecientes*. Tomo VIII de la investigación cerca del eje, diciembre de 2026.

* **[DFC]** Auditoría de OSBD a densidad fija. Segunda lectura de la prueba común de concavidad y velocidad, versión e25ef6f25cfe027f. Los capítulos [268] y [277] especifican los resultados empleados.

* **[DFA]** Auditoría de OSBD a densidad fija. Segunda lectura de los testigos y las aristas, versión 860f8c6e090241d2. El alcance se detalla en [273]–[275].

* **[DFF]** OSBD a densidad fija, tomo III. Forma y curvatura, versión 1c082de9ff1a19bb. La identificación por ese tomo se invoca por separado en [276, §4].

## Índice de la demostración

### I. Velocidad y momentos preliminares

- [268 · Un módulo uniforme de la velocidad hasta el eje](#capitulo-268)
- [269 · Momentos temporales con dependencia logarítmica en la pendiente](#capitulo-269)
- [270 · Dos signos espaciales por entrada desde una fila](#capitulo-270)
- [271 · Secantes uniformes en precios y velocidades reducidos](#capitulo-271)

### II. Déficits y bandas de trayectorias

- [272 · Incrementos bajo la medida de aristas sin tope de edad](#capitulo-272)
- [273 · Aristas de déficit moderado sin término de horizonte](#capitulo-273)
- [274 · Dos bandas y ahorro uniforme en tiempos largos](#capitulo-274)

### III. Contacto espacial y temporal

- [275 · Contacto exponencial uniforme a todas las edades](#capitulo-275)
- [276 · Exceso de contacto en orientación espacial y temporal](#capitulo-276)

### IV. De la inserción a la ley browniana

- [277 · Capas enteras para una lista espaciotemporal](#capitulo-277)
- [278 · Corriente browniana en toda duración divergente](#capitulo-278)
- [279 · Viaje uniforme y perfil browniano sin grado](#capitulo-279)

---

<a id="capitulo-268"></a>

## [268] Un módulo uniforme de la velocidad hasta el eje

Al ampliar el intervalo de precios hacia $-\infty$ se pierde la compacidad de las direcciones usadas en la prueba interior de velocidad. En el argumento por contradicción, la ventana de direcciones que se pide casi plana controla esa pérdida.

### 1. Resultado y entradas

Sea $R\in I=(-\infty,r_*)$ una pendiente interior fija, con $r_*=\lim_{c\uparrow1}r(c)$, con $v$ de [208]. Hay $C,d>0$ dependientes de $R$ tales que para $r,s\le R$, $r\ne s$,
$$
        \boxed{\displaystyle |v'(r)-v'(s)|\le
             C\exp\{-d\sqrt{\log(2+1/|s-r|)}\}.}                 \tag{1}
$$
La estimación es absoluta, sin normalizar ni $v'$ ni el precio. No se afirma una cota de potencia en $|s-r|$.

Usamos las siguientes versiones de la auditoría de densidad fija en lectura del 14 de diciembre, bajo `../avances/auditoria_kpz/prueba/`.

* `03_equilibrio.md`, cf6eb30e13fe82ad, (Ruido) y el equilibrio ordinario de precio realizado, con $\mathbb E\eta_i=r$, $\mathbb E\eta_i^+=v(r)-1$, independiente de los relojes futuros. Los datos son puntuales. En particular $\mathbb E|\eta_i|=2(v(r)-1)-r$.
* `04_listas.md`, 8498e4198f10e151, (Martingala), (Techo), traslación y (Oscilación). En §3 damos la dependencia para la traslación y la inversión de las trayectorias.
* `06_velocidad.md`, 854da77aad4e8c0d, (Inversas) y la prueba de (Velocidad), que seguimos con los cambios de abajo. De su conclusión se usa sólo el caso de un compacto **fijo**, ya probado. El dictamen de la prueba común [DFC], e25ef6f25cfe027f, es favorable a 04 y 06 con las entradas 01–03 y 05 allí identificadas. El paso de erosión que usamos está también en `05_semilla.md`, 97d1f8a88caf421a, (Erosión), antes de la estimación local Lipschitz. Basta [223, (3)], con su fuente y verificación en [223, §2].

Las entradas no usan la convergencia límite de semilla al eje, ni (CU) en pendientes móviles, ni el control de contactos. La auditoría integral de la línea interior es independiente de la extensión que damos aquí.

### 2. Elegir escalas y obtener la cota inicial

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

### 3. Uniformidad de las dos estimaciones relativas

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

### 4. Reducción y contradicción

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

---

<a id="capitulo-269"></a>

## [269] Momentos temporales con dependencia logarítmica en la pendiente

Para uniformar los momentos de la corriente evitamos el encaje de una entrada con velocidades próximas. Para la parte negativa de un gradiente basta una cuarta norma. Los órdenes crecientes se piden sólo para las amplitudes de las marcas, que miran la parte positiva.

### 1. Afirmación y dependencias

Sea $M=c^{-1/2}$ suficientemente grande, $r=r(c)$, $j=v(r)$, $Y_t=h_0(t)-h_0(0)-jt$ en el equilibrio ordinario de [211]. Para $q\ge2$, $t\ge0$, con constantes absolutas,
$$
 \boxed{\displaystyle
 \begin{aligned}
    \operatorname{Var}Y_t&\le C t\log^3(2+t+M),\\
    \|Y_t\|_q&\le C q^4\sqrt{2+t}\log^{3/2}(2+t+q+M).
 \end{aligned}}                                                   \tag{1}
$$
No se restringe la duración. Estas cotas no emplean [268] ni el resultado de [258].

Seguimos las pruebas de `../avances/auditoria_kpz/prueba/` en las siguientes versiones leídas el 14 de diciembre. Los SHA-256 se indican abreviados.

| Archivo | Versión | Uso |
|---|---|---|
| `07_encaje.md` | 2bdf74abb1464766 | (Gradiente) en una pendiente auxiliar fija |
| `08_umbral.md` | 9b95059957277a42 | (Balance-umbral), extinción y respuesta |
| `09_intercambio.md` | e22f03afb8a2c047 | (Potenciales), (Peso-áreas), (Niveles-peso) |
| `10_ruido.md` | b82efe7e6875045f | Comparación diádica y telescopía |
| `11_momentos.md` | 0f729054bc455110 | Promedio en el pasado e inducción |

El dictamen de `lecturas/diadica.md`, 7e6344a04a5c7e4e, es favorable para 08–10 y el de `lecturas/secantes.md`, c8ccf52a4b2cf049, para 11 con las entradas indicadas allí. Se usan el equilibrio entero, la ley de corriente a cada precio fijo y las identidades de inserción y comparación a horizonte finito. Se emplea la curvatura media a distancias polinómicas en [216] por [208] y [64]. No se necesita (CU) interior ni una cota puntual de $v''$, ni el cierre de la auditoría integral de la identificación del paisaje. Para la única entrada de 07 también sirve el comparador de [255, §3].

### 2. Respuesta uniforme de una inserción

Escribimos $\eta_i=h_{i-1}-h_i$ y $f_i=1+\eta_i^+$. Según [216, (2)] a orden cuatro y [255, §3] por orden con una pendiente auxiliar **fija** con (Gradiente),
$$
           \|\eta_i\|_4\le CM,\qquad
             \mathbb E\exp(d f_i)\le C .                            \tag{2}
$$
En 08 usamos el menor origen óptimo $I_y(t)$ en el corte $-t$ hacia $(y,0)$ y $\lambda_m(t)=\Pr(I_0(t)\ne I_m(t))$. Por (Balance-umbral), para todo entero $R\ge1$ y $t>0$,
$$
   \lambda_1(t)\le R^{-1}
      +\sqrt{2R/t}\sum_{l\in\mathbb Z}
                    \sqrt{\operatorname{Var}{\bf1}_{\{\eta_1>l\}}}.
$$
En efecto la energía de la martingala inversa del indicador por nivel está acotada por su varianza ordinaria. El tope del desplazamiento entre los dos orígenes cuesta $1/R$ por la media uno. A cada nivel se piden a lo sumo $R$ filas determinadas por los premios futuros, con signo de la variación prescrito. Es la proyección de 08 anterior a la cota exponencial de gradientes. La suma es $\le CM$ por (2), separando en $|l|\le 2M$ y sumando $CM^2/l^2$ en el resto. Con $R=\lceil(1+t)^{1/3}\rceil$,
$$
                         \lambda_1(t)\le CM(1+t)^{-1/3}.
$$

En los ensayos de inserción seguimos el convenio de 01 y 09 de densidad fija. Anclamos antes de insertar y la lectura en la época terminal incluye la marca de prueba si coincide con ella. Esto importa en la primera de (3) para $T=u=0$ o $T=v=0$. Las marcas ordinarias no caen en los cortes deterministas casi seguramente.

Si $A_i^a$ denota el aumento de la altura en un destino $a=(x,u)$ al añadir una marca en $(i,-T)$, con $T,u\ge0$, entonces para $b=(y,v)$, $v\ge0$ y $q\ge1$,
$$
 \begin{aligned}
       \mathbb E\sum_i|A_i^a-A_i^b|
          &\le CM (|x-y|+|u-v|)(1+T)^{-1/4},\\
       \Big\|\sum_i A_i^a\Big\|_q
          &\le Cq(1+T+u+q),\\
       \|Y_t\|_q&\le Cq^2(1+t).
 \end{aligned}                                                     \tag{3}
$$
En la primera desigualdad se usa la prueba de (Extinción) y (Respuesta) de 08. Recordamos la dependencia. El máximo de la respuesta de una inserción fija es no creciente con la edad, y la variación total en las filas es su doble por la propiedad de intervalo en cada nivel. A edad $t\ge3$ se promedia la época de inserción en la última unidad antes de cero leyendo el máximo en $t-1$. Cada retirada que cause pérdida en algún destino obliga a cobrar la marca en todos sus óptimos. Salvo exceso del alcance de una unidad por encima de $\lceil\log t\rceil$, ha de haber un origen elegido a tiempo cero en un intervalo de largo $O(1+\log t)$. Cada fila lo es con probabilidad $\lambda_1(t-1)$ por transporte, sin condicionar en la marca retirada. La cola del alcance es menor que cualquier potencia inversa. La suma de amplitudes en esa unidad tiene norma $q$ a lo sumo $Cq^2$ por (2), Cauchy–Schwarz con el conteo de Poisson y Mecke para las amplitudes previas, como en (Cruda). Con $q=10$ se obtiene el precio $CM(1+t)^{-1/4}$ en la esperanza del máximo. La variación total, la traslación y la compensación de los cambios en una fila dan la primera de (3). La segunda usa el cono de longitud en ley $1+\mathrm{Pois}(T+u)$ independiente de la entrada y (2). Para la tercera se suman las normas en unidades sucesivas.

### 3. Truncamiento a horizonte finito y varianza

En el cálculo de 09 se promedia en la época de inserción una suma sobre filas de potenciales. Para el destino $a$, con $h$ el vector de alturas terminales, $A$ su respuesta y $\Phi$ función de diferencias, el potencial por fila es
$$
                 \int_0^{A_a}\Phi(h+(A-w)^+)\,dw .
$$
Las alturas se anclan antes de la losa. En los tramos sin destino el cambio en la suma promediada se acota para $\Phi=Y_t^{p-1}$, $p\ge2$ par, por (Peso-áreas) de 09. Con $F=(0,t)$, $G=(0,0)$ y $m_i=f_i+f_{i+1}$, el mayorante integrado es
$$
  (p-1)(|Y_t|+2m_i)^{p-2}
       \sum_{k\in\{F,G\},\,k\ne a}(I_{ak}+I_{ka}).
$$
Los pesos $I_{ak}$ de (Área) cumplen $0\le I_{ak}\le f_i^2$ y se anulan después del primer destino del par. En la restricción $m_i,K_i\le b$, $K_i$ el cono reciente de 09, se integra y suma cada peso por (Niveles-peso) con costo
$$
                   \mathrm e\,b(b+1)(2b+1)\mathbb E(|Y_t|+4b)^{p-2}.
                                                                    \tag{4}
$$
Para $p>2$ se exige que $F,G$ sean posteriores a la operación. Para $p=2$ basta que lo sean los destinos del área. La contracción de los antecesores y el conteo de niveles en la realización de llegada en 09 no contienen constantes del precio. $K_i$ tiene cola exponencial absoluta por la unión sobre palabras de una unidad. Los costos de los bordes en las épocas terminales son de orden $Cp\,\mathbb E[f_0^2(|Y_t|+2f_0)^{p-2}]$, además de los términos principales de actividad, pues sólo una marca en la propia fila interviene y cambia cada altura en a lo sumo $f_0$.

Para $V(t)=\mathbb E Y_t^2$ se usa la comparación de 10 entre los potenciales de $F$ y de $(0,2t)$ con $p=2$. Tomamos
$$
                   T=(2+t+M)^{64},\qquad b=\lceil C_0\log T\rceil .
$$
Al tiempo $-T$ los intervalos de integración difieren por las respuestas de esos dos destinos. Sobre $f_i(-T)\le b$ en los conos y $|Y_t|\le C(1+t)b^2$ el costo es
$$
                  \le C(1+t)b^2 M t(1+T)^{-1/4}\le C'
$$
por (3). Con $C_0$ grande la excepción cuesta $O(T^{-20})$ en probabilidad, por (2), Mecke y la cota del conteo como en 10. La norma segunda del costo está acotada por $CT^2$ por (3), usando la suma de las masas en los tres destinos. En los tramos abiertos el resto fuera del truncamiento de (4) cuesta $CT^2e^{-d b}$ en $[-4T,0]$ por (2) y Cauchy–Schwarz, y $CT^2 e^{-d T}$ fuera por acceso. Los bordes cuestan $C$ por (2). Así
$$
       |\mathbb E[(f_0(t)-f_0(2t))Y_t]|\le C\log^3(2+t+M).
$$
Por compensación $V'(t)=2\mathbb E[(f_0(t)-j)Y_t]+\mathbb E f_0^2$ y por incrementos estacionarios $\mathbb E[(f_0(2t)-j)Y_t]=(V'(2t)-V'(t))/2$ para $t>0$. Luego $|2V'(t)-V'(2t)|\le C\log^3(2+t+M)$. Para **cada** $M$ fijo, $V'(s)/s\to0$ por la ley de corriente, (3) a orden cuatro y (2). Al telescopar hacia tiempos mayores, la suma $\sum_{k\ge0}2^{-k-1}\log^3(2+2^kt+M)$ es $\le C\log^3(2+t+M)$ sin usar una tasa para el límite puntual. La integración prueba la primera de (1).

### 4. Órdenes crecientes

Para $p\ge2$ par ponemos
$$
 \begin{aligned}
 n_*&=2+t+p+M,\qquad D=\lceil n_*^{1000(p+1)}\rceil,\qquad T=D^{100},\\
 b&=\lceil C_*p\log T\rceil\le C p^2\log n_*.
 \end{aligned}
$$
Como en 11 se comparan los potenciales de $F$ y $(0,z)$, $-D\le z<0$. Para el segundo no hay tramos de área posteriores a $z$, y para el primero el único par posible requiere $G$ posterior. Así se cumple la hipótesis temporal de (4). Al pasar por $z$ el potencial de $F$ no paga borde porque el test sólo usa $F,G$. En la propia terminación del segundo se pueden mover **ambas** coordenadas del test, como se permitió en §3.

Al inicio la parte truncada cuesta por (3)
$$
            [C(1+t)b^2]^{p-1} C M D(1+T-D)^{-1/4}\le C' .
$$
En efecto $M\le n_*$, $b\le C n_*^3$ y $D$ contiene $1000(p+1)$ potencias de $n_*$. El precio de las excepciones es uniforme en $p$. La probabilidad de truncar en el inicio es $\le CT^{-50p}$ para $C_*$ grande por (2), unión sobre los conos en $[-4T,0]$, sus colas fuera y el conteo y amplitudes en $[0,t]$. La norma segunda del costo se acota por $(Cp^2T)^p$ por (3), usando como multiplicador la masa total de los tres destinos y sumando el doble de esa masa a $|Y_t|$ en la potencia $p-1$. En los tramos y bordes la norma segunda de $m_i^2(|Y_t|+2m_i)^{p-2}$ y la análoga con $f_0$ es $\le[Cp^2(1+t)]^p$. La integral excepcional se acota por
$$
           C p T^2 [Cp^2(1+t)]^p(e^{-d b}+e^{-d T})
$$
por (2), el cono y Cauchy–Schwarz, incluso sumando los bordes. Con los parámetros elegidos estas excepciones cuestan $O(1)$ aun multiplicadas por $p^2$.

Aplicando (4) y los bordes obtenemos
$$
 |\mathbb E[(f_0(t)-f_0(z))Y_t^{p-1}]|
          \le C+C p b^3\,\mathbb E(|Y_t|+4b)^{p-2}.
$$
La norma segunda del promedio de $f_0-j$ en $[-D,0]$ es $\le CD^{-1/2}\log^{3/2}(2+D+M)$ por la primera de (1) y la isometría de la corriente compensada con (2). Al promediar en $z$, reemplazar ese promedio centrado por cero cuesta a lo sumo dicha norma por $[Cp^2(1+t)]^{p-1}$, acotado uniformemente.

Con $m_p(t)=\mathbb E Y_t^p$ y $m_0=1$, la compensación y el resto de Taylor en las marcas, $\le C p^2\mathbb E[f_0^2(|Y_t|+f_0)^{p-2}]$, truncado como los bordes, dan
$$
              m_p'(t)\le C p^2 b^3
                    \big(m_{p-2}(t)+(8pb)^{p-2}\big).
$$
Se usa $(x+4b)^{p-2}\le\mathrm e\,x^{p-2}+(8pb)^{p-2}$ para $x\ge0$, y se entiende la desigualdad en forma integrada, justificada por (2)–(3). El número $R=C_1p^4\log^{3/2} n_*$ domina $8pb$ y $\sqrt{2C p^2 b^3}$, también para tiempos y órdenes menores. Por inducción e integración hasta cualquier $s\le t$ resulta $m_p(s)\le R^p(2+t)^{p/2}$. Se redondea el orden al par superior. $\square$

---

<a id="capitulo-270"></a>

## [270] Dos signos espaciales por entrada desde una fila

Damos una cota difusiva con pérdidas logarítmicas para el perfil a cualquier distancia. Para forzar que el camino óptimo entre desde la izquierda basta comparar la corriente con la parte superior de las sumas espaciales a un precio doble. Así no se precisa primero una cota de la cola negativa de los gradientes a órdenes crecientes.

### 1. Resultado

Usamos [269, (1)] y sus convenciones. Ponemos $S_n=h_0(0)-h_n(0)$, $S_0=0$. Para $M=c^{-1/2}$ suficientemente grande, $n\ge1$ entero sin tope y $q\ge2$, en la ley ordinaria,
$$
  \boxed{\displaystyle
       \left\|\max_{0\le l\le n}|S_l-rl|\right\|_q
                 \le C M^2\sqrt n\,(q+\log(2+M+n))^{12}.}           \tag{1}
$$
Usaremos además la siguiente localización. Para $x\ge1$ definimos
$$
       L=x+\log(2+M+n),\qquad
       T=\lceil C_0 M^2(n+M^2 L^{12})\rceil .                       \tag{2}
$$
Salvo probabilidad $\le C e^{-x}$, todo óptimo hacia $(n,0)$ desde el corte $-T$ parte en una fila estrictamente negativa. La afirmación es relativa al perfil ordinario aleatorio en ese corte, con sus relojes posteriores independientes. No se pide una localización simultánea para tiempos de origen arbitrarios.

Usamos la idea de (Entrada) del capítulo 11 de la auditoría de densidad fija, `11_momentos.md` en [269, §1], con el dictamen allí citado. Cambiamos la prueba de localización previa, los tiempos y el control del costo de los fallos. No se usa un encaje de los precios a distancias arbitrariamente chicas, ni un equivalente de $\chi$.

### 2. Una cota unilateral

Con $B$ fijo tan grande como se quiera, excepto por probabilidad $\le C_B e^{-B L}$ se tiene
$$
                     S_n-rn\le C_B M^2\sqrt n\, L^6.               \tag{3}
$$
Por (2) de [269] podemos pedir $\max_{1\le i\le n}\eta_i^+\le C_B L$. Si $n\le C_1 M^2 L$ esto da $S_n-rn\le n(C_B L+2M)$, suficiente con $C_1=C_1(B)$ fijo. Suponemos ahora $n>C_1 M^2 L$. Sea $t=n/c=M^2 n$. La comparación de semilla desde $(0,-t)$ da, en acceso,
$$
           S_n-rn\le h_0(0)-h_0(-t)-jt+tG(c)-H_{-t,0}(0,n).
$$
Por [269, (1)] y Markov a orden $\lceil (B+2)L\rceil$, la corriente centrada tiene módulo $\le C_B\sqrt t L^6$ salvo la probabilidad admitida. En [223, (3)] tomamos $z=(B+2)L$ y el recorte $p\le C_B\sqrt{t L}$. Para $C_1$ grande se admite $z$ y se tiene $p\le n/2$. Por tanto $(n-p/2)/(t-p)\in[c/2,2c]$ y un módulo Lipschitz de $G$ allí es $CM$ por [208, (3)–(4)]. Con la probabilidad indicada hay acceso y el término de semilla es $\le C_B M\sqrt{tL}$. Esto prueba (3). Vale asimismo en cualquier corte determinista por estacionariedad.

En todo precio $z\in\{r,2r\}$, $v(z)\le2$. Para el máximo afín $W_u^{(n)}(z)$ desde el corte $-u$ hacia $(n,0)$ con precio $z$ por avance, (1) de [267] por Chernoff implica, para $u>0$,
$$
        \Pr\{W_u^{(n)}(z)-u v(z)>C_B(\sqrt{uL}+L)\}
                                              \le e^{-B L}.         \tag{4}
$$
Basta acotar el exponente centrado por $C u\alpha^2$ para $0<\alpha\le1$ y tomar $\alpha=\min(1,\sqrt{L/u})$.

### 3. Forzar la entrada sin usar el signo opuesto

Por [208, (4)–(5)] para $M$ grande,
$$
                  j-v(2r)\ge 1/(3M),\qquad |r|\le 2M .
$$
Tomamos $B=100$ en §2. Con $C_0\ge1$ fijo tenemos $\log(2+M+T)\le C L$ para $M$ grande según $C_0$, con $C$ absoluto, pues entonces $C_0\le M$. En particular podemos pedir las siguientes cotas con constantes independientes de $C_0$ y probabilidad de fallo total $\le C e^{-4L}$.

* En el corte $-T$, para todo $0\le l\le n$ se cumple $h_{n-l}(-T)-h_n(-T)\le rl+C M^2\sqrt n L^6$. Se aplica (3) sustituyendo $x$ por $L-\log(2+M+l)$.
* $h_n(0)-h_n(-T)\ge j T-C\sqrt T L^6$ y para $0\le m\le T$ entero, $|h_0(0)-h_0(-m)-jm|\le C\sqrt T L^6$, por [269, (1)] y Markov al orden $\lceil 100 L\rceil$.
* Se cumple (4) como cota superior del exceso a $2r$ en $T$ y a $r$ en cada $1\le m\le T$ entero.

En las uniones basta $T\le C\exp(18L)$, inmediato de (2) y $C_0\le M$. Si algún óptimo parte de $n-l\ge0$, con $l\ge0$ por la orientación, entonces
$$
 \begin{aligned}
       jT-C\sqrt T L^6
       &\le h_n(0)-h_n(-T)\\
       &\le W_T^{(n)}(2r)-rl+C M^2\sqrt n L^6\\
       &\le T v(2r)+2Mn+C(\sqrt T+M^2\sqrt n)L^6 .
 \end{aligned}
$$
La desigualdad intermedia usa que las marcas de ese camino valen a lo sumo $W_T^{(n)}(2r)-2rl$. La conclusión es imposible para $C_0$ grande, ya que $T/M$ domina $Mn,M^2\sqrt n L^6,\sqrt T L^6$ con factores al menos $\sqrt{C_0}$ por (2). Esto prueba la localización, con la probabilidad de fallo más fuerte $C e^{-4L}$.

### 4. La marca de entrada y las normas

En ese suceso el óptimo cruza de la fila cero a la uno en alguna marca a tiempo $-u$ con $0\le u<T$. La altura previa en cero es a lo sumo $h_0(-\lfloor u\rfloor)$ por monotonía. Con $m=\lfloor u\rfloor+1\le T$ se puede esperar en cero desde $-m$ hasta la transición. Así el premio de la transición en adelante vale a lo sumo $W_m^{(n)}(r)-rn$. El número de avances en esta comparación es exactamente $n$. Por tanto
$$
 \begin{aligned}
  rn-S_n
      &\le j+
         \max_{0\le l\le T}|h_0(-l)-h_0(0)+jl|
               +\max_{1\le m\le T}(W_m^{(n)}(r)-jm)^+\\
      &\le C \sqrt T L^6\le C' M^2\sqrt n L^{12},
 \end{aligned}
$$
con máximos enteros y $C_0$ ya fijado. Las construcciones no requieren independencia de la marca y los sucesos de comparación.

Juntando con (3) y repitiendo para las longitudes $1\le l\le n$ con el mismo $L$ se tiene
$$
   \Pr\left\{\max_{0\le l\le n}|S_l-rl|>C M^2\sqrt n L^{12}\right\}
                                  \le C n e^{-4 L}\le C e^{-x}.
$$
Para el máximo en (1) se domina entonces en ley por $C M^2\sqrt n(\log(2+M+n)+C'+E)^{12}$ con $E$ exponencial de media uno y $C'$ grande. Su norma cumple (1) pues $\|E\|_{12q}\le C q$. La traslación y la unión sobre longitudes dan el mismo precio si se fija la fila derecha. $\square$

---

<a id="capitulo-271"></a>

## [271] Secantes uniformes en precios y velocidades reducidos

Usamos $M$ como unidad de precio, $M^{-2}$ como unidad de velocidad y $M^2$ como unidad de tiempo. Los compactos en estas unidades se trasladan con $M\to\infty$.

### 1. Enunciado

Fijemos $0<a<b<\infty$. Para $M$ suficientemente grande según ese intervalo definimos
$$
               C_M(p)=M^2 v'(Mp),\qquad -b\le p\le-a .
$$
Para cada $\epsilon>0$ fijo hay $d_\epsilon>0$, $C,d>0$ tales que para $-b\le p<p+h\le-a$,
$$
 \boxed{\displaystyle d_\epsilon h^{2+\epsilon}
   \le C_M(p+h)-C_M(p)
   \le C\exp(-d\sqrt{\log(2+1/h)}) .}                              \tag{1}
$$
El umbral de $M$ puede depender también de $\epsilon$. Si $p_1<p_2<p_3$ en el intervalo y $u_{ij}=(v(Mp_j)-v(Mp_i))/(M(p_j-p_i))$, entonces
$$
            M^2(u_{23}-u_{12})
                 \ge d_\epsilon\min(p_2-p_1,p_3-p_2)^{2+\epsilon}. \tag{2}
$$
En particular para velocidades reducidas $x,y$ en cualquier compacto fijo de $(0,\infty)$ y $P_M(x)=r(x/M^2)/M$, $0<|y-x|\le1$, se tiene
$$
 \exp(-C\log^2(C/|y-x|))\le |P_M(y)-P_M(x)|
                         \le C_\epsilon|y-x|^{1/(2+\epsilon)} .     \tag{3}
$$
Son cotas de dos lados y no se concluye todavía un equivalente de la curvatura puntual.

Para la parte superior, por [208, (4)–(5)] y (Inversas) como en [268] se tiene $C_M(p)=p^{-2}+O(M^{-3})$ uniformemente en el compacto, luego la diferencia es $\le C(h+M^{-3})$. Si $h\ge M^{-2}$ basta esta cota. Para $h<M^{-2}$ ponemos $u=\log(1/h)$. Por [268, (1)] la diferencia es también
$$
                 \le C M^2 e^{-d_0\sqrt{u/2}} .
$$
Si $\sqrt u\ge (6/d_0)\log M$ basta esta última y si no basta $CM^{-2}$. Así vale la segunda parte de (1).

### 2. Costos de los bloques y del origen común

Trabajamos en el acoplamiento ordenado estacionario de leyes ordinarias a precios $Mp_i$ de [211]–[212], con las entradas independientes del futuro. Si $S_l=h_0-h_l$, para cada $\delta>0$ y $q\ge2$ **fijos** tenemos uniformemente en $p\in[-b,-a]$ y $m\ge1$
$$
          \left\|\max_{0\le l\le m}|S_l-Mpl|\right\|_q
                              \le C_{q,\delta}M m^{1/2+\delta}.      \tag{4}
$$
En efecto $M_p=v'(Mp)^{-1/2}\asymp M$ por (3) de [208] y su expansión. Hasta $m\le M^{4/\delta}$ usamos [216, (2)] con un grado fijo suficientemente grande y $\ell=M_p^2$. Para $m>M^{4/\delta}$, (1) de [270] con $M_p$ y $q$ fijo sirve pues $M_p\le C m^{\delta/4}$ y el factor logarítmico a la potencia doce se paga con $C_{q,\delta}m^{\delta/2}$. Esta combinación no da control uniforme en $q$ para (4). Cuando se requieren órdenes crecientes conservamos [270].

Sea $\lambda_m(t)$ la probabilidad de distintos orígenes óptimos a edad $t$ de los destinos $0,m$ bajo una de las dos reglas extremas de 08 de densidad fija. Usamos (Balance-umbral) de 08 con versión y auditoría en [269, §1], esta vez para distancia $m$. La suma de las raíces de las varianzas de los indicadores $\{S_m>l\}$ es $\le C_\delta M m^{1/2+\delta}$ por (4) con $q=4$, centrando la suma de niveles en $Mpm$ y usando la cota de Markov fuera de ese ancho. Así para todo entero $R\ge1$,
$$
            \lambda_m(t)\le \frac mR+
                    C_\delta\sqrt{R/t}\,M m^{1/2+\delta},\qquad t>0.
$$
Si $t\ge M^2 m^{2+2\delta}$ tomamos $R=\lceil m(t/(M^2m^{2+2\delta}))^{1/3}\rceil$ y de otro modo usamos la cota uno. Resulta
$$
                  \lambda_m(t)
                 \le C_\delta\left(\frac{M^2m^{2+2\delta}}{t}\right)^{1/3}.
                                                                    \tag{5}
$$

### 3. Adelantamientos con costo uniforme

Aplicamos (Adelantamientos) del capítulo `12_secantes.md` de la auditoría de densidad fija, versión e412e98c7777514d, con el dictamen de `lecturas/secantes.md` c8ccf52a4b2cf049, leídos el 14 de diciembre. Para la identidad de flujo basta un promedio de Cesàro y (4) en vez de la representación por filas independientes. Precisamos la deducción para separar las constantes.

Sea $f(\eta)=1+\eta^+$. Escribamos $a_i,b_i$ para las diferencias de los gradientes 2 menos 1 y 3 menos 2, y $A_i,B_i$ para las diferencias correspondientes de $f$. Son masas y cantidades que se mueven de $i$ a $i+1$ en la marca de $i$. Sus respectivas medias son $\alpha,\beta,\alpha u_{12},\beta u_{23}$ con $\alpha=M(p_2-p_1)$, $\beta=M(p_3-p_2)$. La identidad del generador para $b_0 a_k$ y $k\ge1$ es
$$
       0=\mathbb E[(B_{-1}-B_0)a_k+b_0(A_{k-1}-A_k)
                                            -{\bf1}_{\{k=1\}}B_0 A_0].
$$
Por estacionariedad, (4) y Cauchy–Schwarz todos los términos de compensación son integrables. Como $(b_0-B_0)A_0=0$, al sumar sobre $k=1,\ldots,N$ y trasladar se obtiene
$$
           \mathbb E B_0a_1=\mathbb E[B_0a_{N+1}-b_0 A_N].
$$
Promediando en $N$, los promedios de $a_{N+1}$ convergen en segunda norma a $\alpha$ por (4) con $\delta<1/2$. Para $A_N$ basta trasladar, dejando $A_0$ y promediando $b_{-N}$. Esto da $\mathbb E B_0 a_1=\alpha\beta(u_{23}-u_{12})$. Los límites se toman con los tres precios fijos.

Para $\mathcal H$ el suceso de un origen óptimo común a tiempo $-T$ hacia $0,2n$ en el equilibrio 2, el conteo de 12 da
$$
 \mathbb E\left[{\bf1}_{\mathcal H}
        \left(\sum_{i=1}^n a_i(0)\right)
        \left(\sum_{i=n+1}^{2n} b_i(0)\right)\right]
                       \le nT\alpha\beta(u_{23}-u_{12}).             \tag{6}
$$
En efecto la comparación con los dos caminos desde el origen común $z$ da $h_0^1(0)-h_0^2(0)\ge h_z^1(-T)-h_z^2(-T)$ y $h_{2n}^2(0)-h_{2n}^3(0)\le h_z^2(-T)-h_z^3(-T)$ con anclas enteras iniciales. Las unidades de la primera suma se encontraban a la derecha de $z$ y las de la segunda a su izquierda o en $z$, por la lectura de etiquetas de 12. Las fronteras de etiquetas se extienden al infinito por (4) en sucesiones diádicas y monotonía a inicio y fin, y son no crecientes en tiempo en cada fila. Las unidades $b$ van delante de las $a$ en cada fila, y si sale alguna $a$ salen todas las $b$ de esa fila. Asignando los $B_i a_{i+1}$ adelantamientos anteriores a la actualización a la fila final de la unidad $a$, la esperanza por fila se conserva por transporte estacionario. Cada pareja requerida tuvo un adelantamiento. La compensación y la identidad de flujo prueban (6).

Tomamos $0<\delta<1/2$, $h=\min(1,p_2-p_1,p_3-p_2)$ y
$$
    n=\lceil C_0 h^{-2/(1-2\delta)}\rceil,\qquad
    T=C_1 M^2 n^{2+2\delta}.
$$
La probabilidad de que alguna suma sea menor que la mitad de su media es $\le C_\delta h^{-4} n^{-2+4\delta}$ por (4) a orden cuatro. Elegimos $C_0$ suficientemente grande para que sea $\le1/4$. Por (5) con $m=2n$, para $C_1$ grande $\Pr(\mathcal H)\ge3/4$. De (6) obtenemos
$$
             M^2(u_{23}-u_{12})\ge M^2 n/(8T)
               \ge d_\delta h^{2(1+2\delta)/(1-2\delta)} .
$$
Elegimos $\delta$ chico para que el exponente sea $\le2+\epsilon$. La cota de las separaciones por $b-a$ permite retirar el tope uno reduciendo la constante. Esto demuestra (2). Por convexidad, tomando el precio intermedio en el punto medio de los extremos se concluye la primera parte de (1). Las inversas en (3) quedan en un compacto de precios reducidos negativos por [208, (4)] y se obtiene (3) al despejar en (1), aumentando $C$ para diferencias acotadas lejos de cero. $\square$

---

<a id="capitulo-272"></a>

## [272] Incrementos bajo la medida de aristas sin tope de edad

Un cambio de peso permite consultar los relojes hasta tiempos exponenciales en un cuadrado logarítmico y conservar la absorción de fallos por el método de [255]. Con [268] y [271] dos comparaciones sucesivas con rectas de alturas dan el control espacial relativo necesario para retirar el término de horizonte de [257].

### 1. Una clase de candidatos

Sea $r=r(c)$, $M=c^{-1/2}$ grande y sea $h$ el equilibrio ordinario. En un intervalo temporal determinista acotado consideramos, para cada corte $u$ y fila $i$, un evento $J_i$ de los relojes futuros, y sobre él una lista de precios $b_{i,k}$ con soporte finito, $b_{i,i}\ge0$, y un umbral $e_i\in[0,\infty)$, también del futuro. Admitimos $-\infty$ fuera del soporte. Suponemos medibilidad conjunta y $\int \mathbb E\sum_i{\bf1}_{J_i}\,du<\infty$. Definimos
$$
 \begin{aligned}
  d_i(h)&=\max_k(h_k+b_{i,k})-h_i,\\
  \mu_z(X)&=\int\mathbb E\sum_i{\bf1}_{J_i}
              {\bf1}_{\{e_i\le z,\ d_i(h(u))\le z\}} X_i(u)\,du ,\\
  w(z)&=(1+z)^{210}\exp[(\log(2+z))^{100}],\qquad
  A=\sup_{z\in\mathbb Z_{\ge0}}\mu_z(1)/w(z).
 \end{aligned}                                                       \tag{1}
$$
El valor de $A$ es finito, sin suponer por ahora una cota uniforme. Para la elección de [255] basta tomar $e_i=(P_{i+1}-P_i)^+$. No requerimos tiempos iguales de los destinos. Llamamos $\mathcal G_u$ a la información de los relojes posteriores a $u$ y $\mathcal F_v$ al pasado hasta $v$, con el perfil en diferencias. Sólo se trasladan en el tiempo los observables del perfil, sin mover la lista.

Para todo entero $z\ge0$ se cumplen las siguientes desigualdades con constantes independientes del intervalo, de la elección de candidatos y de $M$.

* Sea $D\ge1$ determinista y $E$ un evento por índice con probabilidad condicional $\le\delta$ en $J_i$ dada $\mathcal G_u\vee\mathcal F_{u-D}$. Se permiten auxiliares independientes. Entonces
$$
               \mu_z({\bf1}_E)\le C A w(z)
                   \exp[C\log^{100}(2+D)]\sqrt\delta .              \tag{2}
$$
* Para cualquier fila $k=k_i(u)$ elegida por $\mathcal G_u$, $a\ge0$ determinista e $y\ge1$,
$$
          \mu_z({\bf1}_{\{\eta_k(u-a)>y\}})
              \le C A w(z)\exp[C\log^{100}(2+a)-d y] .              \tag{3}
$$
* Sean $b_0>0$ fijo, $s\ge M^8$ determinista y $1\le n\le s$ entero determinista. Para $Y=h_k(u-a)-h_{k+n}(u-a)$ y $M$ suficientemente grande según $b_0$, hay $C_2=C_2(b_0)$ tal que
$$
 \begin{aligned}
   &\mu_z({\bf1}_{\{|Y-rn|>M^2\sqrt n\,(\log s)^{C_2}\}})\\
   &\hspace{12mm}\le C A w(z)\exp[C\log^{100}(2+a)-(\log s)^{b_0}].
 \end{aligned}                                                       \tag{4}
$$
Se puede reemplazar $s$ por un múltiplo fijo para cubrir $n\le C_1 s$, aumentando $C_2$.

Las fuentes de la línea de densidad fija son `07_encaje.md`, 2bdf74abb1464766, y `14_testigos.md`, 32ed25d81821bcc7, en `../avances/auditoria_kpz/prueba/`, leídas el 14 de diciembre. Se usan (Desde-recta) en cada precio fijo, (Testigo) en un precio auxiliar fijo y el método de (Consulta) e (Intervalo). Para el argumento de 07 usamos la concentración afín de [223, (2)] y la separación por [268]. Consultamos en `lecturas/` de la misma auditoría `encaje.md`, c8c9a1f144bbe9ea, `testigos.md`, a86d95eda01fbb7d, y `arista_nueva.md`, 860f8c6e090241d2, con revisiones favorables al encaje, al cambio de medida y a su precisión de varias escalas. Las constantes de (Local) e (Intervalo) del interior no se extrapolan. Evitamos el uso de (CU) incluso para el testigo de una sola fila mediante la versión de 07.

### 2. Retirar la entrada

Para $u_0,v\ge0$ se tiene
$$
         w(u_0+v)/w(u_0)\le C\exp[C\log^{100}(2+v)] .
$$
Para $u_0\le(1+v)^2$ basta el numerador. En el resto el incremento de $\log w$ se acota por $Cv(1+\log^{99}(2+2u_0))/(1+u_0)$ que permanece acotado. Como en [255, §2] introducimos
$$
       B_*=\sup_{z,k}\mu_z(\exp\sqrt{\eta_k^+(u)})/w(z) .
$$
Es finito por [269, (2)], la integrabilidad de $\sum_i{\bf1}_{J_i}$ y la elección de la fila por el futuro. El argumento de retroceso de [255] vale con el umbral $e_i$ en vez del precio cruzado, pues al ampliar $z$ se conserva $e_i\le z$.

En detalle, clasificamos la máxima cantidad de marcas cobrables hacia $i$ en las últimas $D$ unidades en $[0,v_0]$ y $(v/2,v]$ con $v_0=\lceil16D\rceil$, $v=2^l v_0$ para $l\ge1$. En la clase de tope $v$, si $y$ es el máximo de $\eta^+$ en $i-v+1,\ldots,i$ a tiempo $u-D$, es necesario $d_i(h(u-D))\le z+v(1+y)$. Por estacionariedad, independencia y unión sobre esas filas el costo con ese $y$ es a lo sumo
$$
    v e^{-\sqrt y} B_* w(z)
       C\exp[C\log^{100}(2+v)+C\log^{100}(2+y)] .
$$
Se suma en $y$ y se paga antes de integrar la probabilidad condicional de la intersección de $E$ con la clase. Es $\le\delta$ para la primera y $\le C\sqrt\delta e^{-d v}$ para las demás por la cuenta de palabras. Sumando se obtiene (2) con $B_*$ en lugar de $A$.

Para un precio fijo mayor que todos los $r$ considerados, (Testigo) de 07 cubre cualquier exceso $\eta>y$ con $y$ grande, salvo nulo, por ensayos de los relojes anteriores a ese corte. Por orden de los dos equilibrios en los mismos relojes sirve la misma inclusión al precio $r$. Los ensayos tienen duraciones $R\ge c_* y$ en número acotado por intervalo diádico y probabilidades $\le C\exp(-d_* y(R/y)^{2/9})$, ajustando constantes. La cobertura se puede aplicar a $k$ elegido por el futuro por unión numerable y Tonelli en el corte. Usando la versión obtenida de (2) a duración $a+R$ y sumando las raíces de las probabilidades con costo $\exp(C\log^{100}(2+R))$ resulta (3) con $B_*$. A $a=0$ la integral contra la derivada de $e^{\sqrt y}$ a partir de $y_0$ grande cuesta $\le B_* w(z)/2$. El costo inicial es $\le A w(z)e^{\sqrt{y_0}}$. De aquí $B_*\le C A$ y se cierran (2)–(3). En particular en (2) el costo adicional es menor que $\exp(D^\gamma)$ a $D$ grande para todo $\gamma>0$ fijo.

### 3. Comparación con rectas mediante ensayos de relojes

Sea $s\ge M^8$, $\Delta=s^{-4}$ y
$$
              T=\exp(C_0\log^2 s),\qquad T_j=T^{(3/2)^j}.
$$
En un corte determinista y dos filas a distancia $1\le n\le s$ tomamos $S_n^z$ la altura izquierda menos la derecha en el equilibrio de precio $z$. Denotamos por $Y_t^z(n)$ la diferencia análoga a partir de una recta real de pendiente $z$ en la convención de [208], es decir de alturas iniciales $-zi$ a duración $t$ antes del corte. Para $c'\in\{c,c+2\Delta,c-2\Delta\}$ tenemos
$$
          Y_T^{r(c'-\Delta)}(n)\le S_n^{r(c')}
                                      \le Y_T^{r(c'+\Delta)}(n)       \tag{5}
$$
salvo nulo y unión de ensayos de relojes de duración $T_{j+1}$ para $j\ge0$, de probabilidades $\le C\exp(-d T_j^{5/12})$. Todos los precios usados son interiores y de módulo comparable con $M$ por [208, (4)].

En efecto a horizontes $t=T_j$, $t'=T_{j+1}=t^{3/2}$ comparamos los precios en $c'\pm2^{-j}\Delta$ con los correspondientes en $c'\pm2^{-j-1}\Delta$. Para un lado fijo sean $z_1<z_2$ ambos precios ordenados y $\lambda=v'(z_2)-v'(z_1)=2^{-j-1}\Delta$. Se tiene $n\le t\lambda/4$ para $C_0$ grande. Queremos la diferencia de alturas del precio menor acotada por la del mayor, en cualquiera de las dos asignaciones de los horizontes.

El argumento de cruce de 07 exige, en la losa común de duración $t$, que el desplazamiento de todo óptimo del menor precio hacia la fila izquierda sea $\le t(v'(z_1)+\lambda/3)$, y el de todo óptimo del mayor precio hacia la derecha sea $\ge t(v'(z_2)-\lambda/3)$. Así se invierte el orden de filas al principio de la losa común y se intercambian las dos continuaciones en un encuentro. Es un intercambio que deja sin cambiar los dos orígenes y sus respectivos precios, aunque los tiempos iniciales sean distintos.

Para imponer lo primero consideramos $z'=r(v'(z_1)+\lambda/4)$. Por [268, (1)], $z'-z_1\ge\exp[-C\log^2(C/\lambda)]$. Exigimos error afín $\le \epsilon t$ con $\epsilon=\exp[-C_1\log^2(C_1/\lambda)]$ y $C_1$ grande. Se pide para el máximo completo, para la parte anterior de duración $t'-t$ si la hay en cada fila intermedia posible en radio $3t$ de la punta y para el máximo a precio $z'$ en la losa común. El exceso del cono sobre ese radio cuesta $C e^{-d t}$. El óptimo completo debe tener entonces premio con precio en el tramo común al menos $tv(z_1)-2\epsilon t$. Por el máximo a $z'$, su desplazamiento $m$ satisface
$$
   (z'-z_1)m\le t(z'-z_1)(v'(z_1)+\lambda/4)+3\epsilon t .
$$
Basta $3\epsilon\le(z'-z_1)\lambda/12$. Para el otro signo se usa $r(v'(z_2)-\lambda/4)$ y la desigualdad de desplazamiento inversa. La prueba es enteramente sobre los relojes, sin usar un perfil aleatorio en la losa anterior. Por [223, (2)] los fallos cuestan en total a lo sumo
$$
         C(1+t')^2\exp\left[-d\frac{t^2}{t'}\frac{\epsilon^2}{M^2}\right]
                         +C e^{-d t}.
$$
Para $C_0$ suficientemente grande, $\epsilon^2/M^2\ge t^{-1/12}$ en todos los niveles, pues $\log^2(C_1/\lambda)\le C(1+j)^2\log^2 s$ y $(1+j)^2/(3/2)^j$ es acotado. Esto da los costos afirmados, bajando $d$.

En ausencia de fallos, las dos cadenas de rectas así obtenidas encierran los límites de sus diferencias. A $M,s,n$ fijos, (Desde-recta) de 07 da convergencia en primera norma a la diferencia en el equilibrio correspondiente en los mismos relojes. El desplazamiento del precio respecto del límite cuesta en primera norma $n$ por la diferencia de precios por monotonía y conservación de la media. Se extrae una subsucesión con convergencia casi segura y se obtiene (5), sin un error terminal. Los nulos son inocuos para traslaciones a los índices de (1) por Tonelli y unión numerable en las filas. Aquí $s,a,n$ son deterministas.

### 4. El segundo uso de las rectas

Para (4) aplicamos primero (5) con $c'=c$ en el corte $u-a$. Las dos rectas extremas son funciones de los relojes de las últimas $T$ unidades antes de ese corte. La probabilidad **ordinaria** de su exceso unilateral se estima usando (5) con $c'=c+2\Delta$ para acotar la superior por arriba y $c'=c-2\Delta$ para acotar la inferior por abajo. Por [271, (3)] con exponente $1/3$,
$$
    n|r(c\pm2\Delta)-r|\le C M n (M^2\Delta)^{1/3}
                                   \le C M^{5/3}s^{-1/3}\le C .
$$
La cota (1) de [270] a esos dos precios da, para todo $b_1$ fijo, salvo probabilidad $\le C\exp[-(\log s)^{b_1}]$, errores de los incrementos $\le M^2\sqrt n\,(\log s)^{C_2}$ incluyendo la diferencia de medias. Basta Markov con $q=\lceil(\log s)^{b_1+2}\rceil$ y $C_2$ suficientemente grande. Los errores de comparación de §3 caben en esa probabilidad. Se obtuvo así una cota ordinaria para el evento peligroso de **las rectas solas**.

Aplicamos (2) a ese evento con $D=a+T$, pudiendo elegir la fila por el futuro. Escogemos $b_1>b_0+202$ para absorber $\log^{100}(2+T)$. Para los fallos de la primera comparación aplicamos (2) con $D=a+T_{j+1}$ en cada nivel. La suma de
$$
        \exp[C\log^{100}(2+T_{j+1})-d T_j^{5/12}/2]
$$
es menor que $\exp[-2(\log s)^{b_0}]$ para $s$ grande. Se conserva el factor en $a$ de (4) porque $\log^{100}(2+a+v)\le C(\log^{100}(2+a)+\log^{100}(2+v))$. Esto prueba (4). Los eventos de perfil que se usaron para acotar la probabilidad ordinaria de las dos rectas no se transfirieron directamente bajo el peso de déficit. $\square$

---

<a id="capitulo-273"></a>

## [273] Aristas de déficit moderado sin término de horizonte

Retiramos el término de horizonte de [257] y permitimos destinos a épocas cualesquiera. En esta nota el control de la masa es relativo al supremo de todos los déficits. Se requiere todavía una estimación para los déficits altos.

### 1. Candidatos a tiempos distintos

Tomemos $M=c^{-1/2}$, $\rho=r(c)$ y el equilibrio ordinario. Fijemos dos destinos, con épocas no negativas cuya mínima es cero, en cualquier orden de tiempos y filas. Denotemos los premios hacia ellos desde $(p,u)$ por $P_p,Q_p$ y las alturas finales por $F,G$. Para $N>0$ finito y $-N<u<0$ usamos (1) de [272] con $j=i+1$ y
$$
 \begin{aligned}
       J_i&=\{P_i,Q_j>-\infty,\quad P_i+Q_j>P_j+Q_i\},\\
       b_{i,k}&=\max(P_k-P_i,Q_k-Q_j),\qquad e_i=(P_j-P_i)^+.
 \end{aligned}
$$
Se incluyen los valores infinitos de precios cruzados inexistentes con el convenio de [255]. La masa de los $J_i$ es finita pues para el destino de época cero la longitud del cono de orígenes tiene media $1-u$. Sea $C_i(z)$ el evento de $J_i,e_i\le z,d_i\le z$ de (1) de [272], y sean $w,A$ los de esa nota.

Para cualquier $\eta>0$ fijo hay $C_\eta,M_\eta<\infty$ tales que si $M\ge M_\eta$,
$$
         \boxed{\displaystyle
         \sup_{0\le z\le M^{1/20}}\frac{\mu_z(1)}{w(z)}
                                    \le C_\eta+\eta A .}            \tag{1}
$$
Los umbrales se toman enteros. No hay restricción sobre $N$ ni sobre los dos destinos.

### 2. La comparación de máximos con tiempos distintos

Usamos (Cruce-único) de `../avances/auditoria_kpz/prueba/15_aristas.md`, 83f93389ec01586b, líneas 21–39, leídas el 14 de diciembre. El dictamen correspondiente [DFA], 860f8c6e090241d2, §§ sobre cruces y conteo, revisa la versión previa 6c15b6af4a1193a4. El cambio posterior en la inclusión por asociación no interviene. Damos el argumento.

Fijados el corte y un entero $l$, las clases de [256, §2] son $Q_p\le P_p+l$ y $Q_p>P_p+l$ sobre la lista con algún acceso. A lo sumo una arista puede pasar de la primera clase a la segunda en ese orden espacial. En efecto, si $F$ se lee antes o al mismo tiempo que $G$, llamemos $x$ a su fila, $H(k,y)$ al premio hasta esa época y $C_y$ al posterior desde $y$ hacia $G$, que a tiempos iguales se concentra en el propio destino. Entre las filas con acceso a $x$ pertenecer a la segunda clase equivale a tener algún $y$ tal que
$$
                       H(k,y)+C_y>H(k,x)+l .
$$
Para $y\le x$ la condición por $y$ es inicial en esa lista. Si $k'<k$ accede a $x$, se cruzan sus caminos hacia $x$ con los de $k$ hacia $y$ y la diferencia de premios hacia $y$ frente a $x$ en $k'$ es al menos la de $k$, incluido el acceso. Para $y\ge x$ el segmento es final. El acceso a $x$ forma un intervalo y los demás viables pertenecen a la segunda clase. Así la primera es un intervalo. Si $G$ es anterior intercambiamos los dos destinos y cambiamos $l$ por $-l-1$, usando integralidad. Ahora la segunda clase es un intervalo. En ambos casos hay a lo sumo un cambio en el sentido indicado.

Los máximos laterales siguen siendo no decrecientes hasta la primera época terminal por empalme con el mismo destino en [256, §2]. Por tanto [256, (1)] continúa válido. En efecto la elección del nivel en [256, (2)] sólo exige $P_j-P_i\le z$, $Q_i-Q_j\le z$ e integralidad en $J_i$. Los premios son los posteriores a $u$. La contracción, el control al añadir las marcas admisibles, las dos comparaciones de altura y la multiplicidad inversa en [256, §§3–4] se desarrollan antes de $u$ o se comparan con estos premios fijos. El crecimiento de algún máximo usa las dos clases disjuntas, no la monotonía en la fila. El único uso de ésta en el conteo queda sustituido por el resultado anterior. La lista de valores posibles para $l$ conserva longitud $\le8(z+1)+1$ por $G-F$ en cada ambiente final anclado antes de la losa. En particular se mantiene el costo $CS(z+1)^2$ de [256, (5)].

### 3. Final de la iteración con semillas

Sea $r$ entero suficientemente grande, $r\le M^{1/10}$, $S=r^{200}$ y $\epsilon=1/r$ como en [257]. Probamos que para todo $q>0$ fijo
$$
      \mu_z({\bf1}_{V_i(S,\epsilon)^c})\le C_q r^{-q} w(z) A .       \tag{2}
$$
En el intervalo de desplazamientos enteros $S/r^4\le D_0\le4S$ queremos excluir $h_i-h_{i-D_0}<r^3 D_0$ en la entrada a $u-S$. Usamos las semillas deterministas de [257, §3] a distancias $D_{k+1}=\lceil D_k^{6/5}\rceil$ con $b_k=4^{k+1}r^3$. Esta vez paramos en el primer $J$ con $D_J\ge M^{24}$. Como $D_0\le4M^{20}$, se tiene $D_J\le 2M^{144/5}$, $J=O(1+\log\log M)$, $b_J\le M^{1/2}$ y $b_k\le D_k^{1/40}$ por las mismas desigualdades de esa nota.

Por el cruce de [257] el suceso a excluir implica un fallo [257, (6)] o, en el último intervalo de longitud $D_J$ con sus dos filas fijadas dado $i$, que la altura derecha menos la izquierda es $<b_J D_J/2$. En el primer caso los ensayos del nivel $k<J$ se realizan con relojes de duración $\le C D_k^2$ desde $u$, con probabilidad de fallo $\le C\exp(-d D_k^{1/20})$ dados el futuro y la historia anterior. Por [272, (2)] su suma cuesta
$$
       C A w(z)\sum_{k<J}
              \exp[C\log^{100}(2+D_k)-d D_k^{1/20}/2]
               \le C A w(z) e^{-d' D_0^{1/20}}.
$$
En el caso terminal aplicamos [272, (4)] con $s=n=D_J$, antigüedad $S$ y $b_0=102$. El desvío de la media ha de ser al menos $M D_J/2$ pues $-\rho\sim M$. Para $M$ grande,
$$
   M^2\sqrt{D_J}(\log D_J)^{C_2}=o(MD_J),\qquad
   C\log^{100}(2+S)-(\log D_J)^{102}\le-(\log M)^{101}.
$$
La contribución se acota por $C A w(z)e^{-(\log M)^{101}}$. Podemos sumar los dos costos sobre las $\le4S$ distancias iniciales pagando $\le C_q A w(z) r^{-q}$, pues $D_0\ge r^{196}$ y $S\le M^{20}$. En ningún punto se ha pagado por el número de aristas en el horizonte.

Por [257, §4] los conteos restantes son ensayos en la losa de duración $S$ de probabilidad de fallo $\le C e^{-d r^{1/2}}$. Aplicando de nuevo [272, (2)] se obtiene $C A w(z)\exp(C\log^{100}(2+S)-d r^{1/2}/2)$, que cabe en el mismo resto. El argumento determinista sobre la longitud y los tiempos admisibles de [257, §4] prueba (2).

### 4. Absorción parcial

Sea $r=r_0(1+z)$ con $r_0$ entero grande a fijar y $0\le z\le M^{1/20}$, de modo que $r\le M^{1/10}$ para $M$ grande. Tomamos $K=r$ en [256, (1)]. El costo del cono reciente de más de $K$ marcas es $\le C A w(z)e^{-d r}$ por [272, (2)] a duración uno y la cuenta de [255, §3]. Por §2 y (2) con $q=1$,
$$
              \mu_z(1)\le C r^{203}+C A w(z)(e^{-d r}+r^{-1}).
$$
En efecto para $m=4(z+1)$ el factor de [256, (1)] elevado a $m$ se acota por $\exp(Cm/r+Cm(m+1)/S)\le C$. Tras dividir por $w(z)$ el primer término es $\le C r_0^{203}$. Elegir $r_0$ grande según $\eta$ da (1). $\square$

---

<a id="capitulo-274"></a>

## [274] Dos bandas y ahorro uniforme en tiempos largos

Extendemos a las pendientes del eje el argumento de dos réplicas en bandas disjuntas con un umbral explícito de la forma $\exp(C\log^2 M)$. Para la transferencia a la medida de aristas usamos [272] sin tope de horizonte y con el peso de esa nota.

### 1. Las estimaciones

Sea $c=M^{-2}$, $r=r(c)$, $j=v(r)$ y el equilibrio ordinario a ese precio. Para $s>1$ sea
$$
    L_s=\exp(\kappa\sqrt{\log s}),\qquad R_s=s L_s^{-8},\qquad
               a_s=\sqrt s L_s^{-3},\quad m=\lfloor cs\rfloor .
$$
En la losa de duración $s$ hacia la fila $y$ en la época $v$, escribimos
$$
 \begin{aligned}
 X_y&=h_y(v)-h_{y-m}(v-s)+rm-js,\\
 W_y&=\max_{\pi:\pi(v)=y}\big(H(\pi)+r\Delta i\big),\\
 V_y&=\max\big(0,\max_{\pi:\pi(v)=y,\ 
         |\pi(v-t)-y+ct|\le R_s,\ 0\le t\le s}\big(H(\pi)+r\Delta i\big)\big).
 \end{aligned}
$$
Los dos máximos son de origen libre y $H(\pi)$ cuenta marcas. El perfil no se usa en ellos. La notación $\pi$ da la fila en cada época, contando ambos lados de los saltos en las restricciones de banda.

Hay $\kappa>0$ absoluto tal que, para $M$ suficientemente grande y
$$
                    M\le L_s^{1/8},                                \tag{1}
$$
las siguientes afirmaciones valen para todos los parámetros deterministas. Un fallo es pequeño a escala $s$ si para todo $B>0$ fijo tiene probabilidad $\le C_B\exp(-(\log s)^B)$, con constantes uniformes en (1). Los umbrales de $s$ pueden depender de $B$.

* Salvo fallo pequeño, **todo** óptimo $\pi$ desde el perfil hacia la punta indicada cumple
$$
 \begin{aligned}
     \sup_{0\le t\le s}|\pi(v-t)-y+ct|&\le R_s,\\
     |X_y|+|W_y-js|+|V_y-js|+|H(\pi)+r\Delta i-js|
                                                &\le C a_s .
 \end{aligned}                                                       \tag{2}
$$
* Dada una región determinista medible con $\le C_0 L_s$ filas por instante, una lista determinista de $\le C_0 s^2$ filas terminales y $\epsilon>0$ fija, salvo fallo pequeño **no existe** un camino de duración $s$ que termine en la lista, pase tiempo $\ge\epsilon s$ en la región y tenga
$$
                         H(\pi)+r\Delta i-js\ge-\sqrt s L_s^{-2}.
                                                                    \tag{3}
$$
Las constantes admiten dependencia de $C_0,\epsilon$.
* Para los datos de [272, (1)] y $v=u-a$, con $a\ge0$ determinista, $y$ elegible por los relojes posteriores a $u$, el fallo de (2) satisface, para cada $B>0$ fijo,
$$
    \mu_z({\bf1}_{\{\text{falla (2)}\}})\le
       C_B A w(z)\exp[C\log^{100}(2+a)-(\log s)^B].                 \tag{4}
$$
El costo $C a_s$ de (2) es admisible también en esta transferencia. En (3) y (4) el umbral inicial de $M$ puede aumentarse según las constantes fijas.

Adaptamos (Ahorro) y (Delgada) de `../avances/auditoria_kpz/prueba/13_bandas.md`, 26876aafe01f85b2, y las consultas de `14_testigos.md`, 32ed25d81821bcc7, leídas el 14 de diciembre. El dictamen `lecturas/testigos.md`, a86d95eda01fbb7d, verifica la primera y la versión previa de la segunda, incluida la necesidad de precisar los parámetros temporales. `lecturas/arista_nueva.md`, 860f8c6e090241d2, revisa esa precisión. Separamos el ajuste del centro en la ley ordinaria de la transferencia. No suponemos información sobre $\chi$ ni un equivalente de curvatura.

### 2. Localizar los óptimos

Admitimos uniones de hasta $C s^C$ fallos pequeños, subiendo el exponente pedido en cada uno. En los tiempos $t=s$ y $t$ enteros con $\sqrt s\le t\le s$ ponemos $m_t=\lfloor ct\rfloor$. Por el cono, hacia la punta todos los desplazamientos viables en la losa de duración $t$ son $\le3t$ salvo fallo pequeño. Además
$$
     H_{v-t,v}(y-m_t,y)+r m_t\ge tj-t^{2/3}                         \tag{5}
$$
salvo fallo pequeño. En efecto $m_t/t\in[c/2,2c]$ por (1), para $s$ grande. En [223, (3)] con parámetro $t^{1/10}$ la erosión cuesta $O(t^{11/20})$ en tiempo y avance, de orden $o(ct)$, por (1). El cambio de forma cuesta $O(M t^{11/20})$ por [208, (3)–(4)] y el redondeo $O(M)$, con suma $o(t^{2/3})$. Los poderes fijos de $M$ son $s^{o(1)}$ uniformemente en (1).

En cada entrada a $v-t$ y para $0\le l\le3t$ entero,
$$
   |h_{y-l}(v-t)-h_{y-m_t}(v-t)-r(l-m_t)|\le t^{2/3}               \tag{6}
$$
salvo fallo pequeño. Esto sigue de [270, (1)] a órdenes de la forma $\lceil(\log s)^{B+2}\rceil$ y Markov. Por (5) y la propiedad de optimalidad del segmento final desde el corte, para cualquier óptimo de equilibrio de desplazamiento $l$ en ese segmento, su premio en marcas más $rl$ es $\ge tj-2t^{2/3}$. Comparamos con el máximo afín de precio $r'=r\pm t^{-1/8}$ con el signo de $l-ct$. A este precio el exceso afín está acotado por $t^{2/3}$ salvo fallo pequeño por [267, (1)] y $v(r')\le2$. Por [268, (1)],
$$
 \begin{aligned}
 t^{-1/8}|l-ct|
    &\le 3 t^{2/3}+t[v(r')-v(r)-c(r'-r)]\\
    &\le 3 t^{2/3}+ C t^{7/8}\exp(-d\sqrt{\log s}) .
 \end{aligned}
$$
Elegimos $8\kappa<d$. El desvío es $O(s^{19/24}+s e^{-d\sqrt{\log s}})=o(R_s)$. Entre cortes interpolamos por monotonía de la fila. El tramo hasta $\lceil\sqrt s\rceil$ se paga entero con el mismo argumento y $c\lceil\sqrt s\rceil=o(R_s)$. Esto prueba el primer renglón de (2). Para un óptimo libre de $W_y$ el argumento a $t=s$, sin (6), localiza su **origen** en la banda inicial. No precisamos la banda completa para este último camino.

### 3. Dos réplicas y su centro

En los dos cortes $v-s,v$ toda lista determinista de $O(s)$ incrementos espaciales de longitudes $\le10R_s+10$ tiene errores absolutos respecto de las medias $\le a_s$ salvo fallo pequeño, por [270]. En efecto
$$
         M^2\sqrt{R_s}\,(\log s)^D
             \le a_s L_s^{-3/4}(\log s)^D=o(a_s)
$$
para cualquier $D$ fijo. En el corte inicial pedimos esto para los orígenes de la banda respecto de $y-m$. Resulta, por la comparación de todos esos premios con la entrada y por §2,
$$
            |X_y+js-W_y|\le a_s,\qquad |X_y+js-V_y|\le a_s .       \tag{7}
$$
En efecto, el óptimo de equilibrio pertenece a la banda completa y puede leerse sin el perfil cambiando el puntaje ajustado en a lo sumo $a_s$. Inversamente todo origen de la banda inicial se puede usar en el equilibrio. El piso en $V_y$ está inactivo porque $X_y+js\ge js-s^{2/3}$ por (5) en $t=s$.

Tomamos $y'=y+\lceil4R_s\rceil$. Las dos diferencias espaciales dan $|X_y-X_{y'}|\le2a_s$ salvo fallo pequeño, y por ello $|V_y-V_{y'}|\le4a_s$ con el mismo tipo de fallo. Los máximos restringidos son independientes e idénticamente distribuidos por las bandas deterministas disjuntas incluso con una fila de margen. Al cruzar cada exceso con el semieje opuesto del otro máximo, para cualquier mediana $d_s$ de $V_y$ se deduce que $|V_y-d_s|>4a_s$ tiene probabilidad pequeña. Se tiene $|d_s|\le Cs$ por la cuenta de palabras de [255, §2] y $r<0$, pues $V_y$ es no negativo y no supera el máximo conteo. También $\mathbb E X_y=0$, y $\|X_y\|_2\le Cs$ por [269, (1)] y [270, (1)] bajo (1). En los fallos usamos Cauchy–Schwarz. Tomando la media de $X_y+js-d_s$ se concluye $|d_s-js|\le5a_s+o(1)$. Ahora (7) y la comparación de premios a todos los orígenes de la banda prueban (2). Las cotas para $V_y,W_y$ son ya de eventos de los relojes de la losa.

### 4. Cambio de tasa en un conjunto delgado

En el evento de existencia de un camino como en (3) fijamos uno antes de añadir marcas. Es una elección medible por la lista finita de cobros y decisiones en los conos de las puntas. En la región determinista de volumen $D\le C_0 s L_s$ añadimos un Poisson independiente de tasa $\lambda=1/(\sqrt s L_s)$. La ganancia cobrable por el camino sin alterar sus avances es de media al menos $\epsilon\sqrt s/L_s$. Con probabilidad condicional $\ge1/2$ supera la mitad de esa cantidad para $s$ grande. Por (3) esto obliga a que uno de los máximos de origen libre en la ley aumentada supere $js+C a_s$, con $C$ el de (2). El segundo momento de la densidad aumentada respecto de la ley ordinaria vale $\exp(\lambda^2D)\le e^{C_0/L_s}$. Por Cauchy–Schwarz y la unión sobre la lista terminal el costo es pequeño a escala $s$. Esto demuestra la segunda afirmación de §1. La región es fija antes del ensayo.

### 5. Transferencia relativa

Para (4) se imponen los controles de $W_y,V_y$ de §3 mediante [272, (2)], pues a punta elegida por el futuro de $u$ sólo se consulta la losa de duración $s$ terminada en $v=u-a$. El costo adicional de la raíz y de $\log^{100}(2+a+s)$ se absorbe subiendo el exponente requerido en la probabilidad ordinaria y conservando el factor de $a$ de (4). Igualmente se imponen los conos, (5) y los máximos afines a precios $r'$ de §2. Para (6) y el control fino en el corte inicial se usa [272, (4)] con parámetro $4s$ y antigüedad $a+t$, para cada longitud fijada después de elegir $s,t$. Se cumple $s\ge M^8$ eventualmente por (1). Los factores $M^2$ y logarítmicos en las tolerancias se absorben como en §§2–3, y $\log^{100}(2+a+t)$ se trata como antes. Todos los parámetros temporales son deterministas y se han incluido los cortes de duración $s$ aun si no es entero. La fila base puede depender del futuro. Pedimos los controles simultáneamente para todas las filas o longitudes que el ganador pudiera seleccionar de las listas prescritas.

Fuera de esos fallos la deducción determinista de la banda y (7) es la misma. La cota para $V_y-js$ ya transferida permite concluir (2) también para $X_y$ y el premio de cualquier óptimo. No se necesita independencia de las dos bandas bajo $\mu_z$ ni centrar de nuevo con esa medida. Así se obtiene (4). $\square$

---

<a id="capitulo-275"></a>

## [275] Contacto exponencial uniforme a todas las edades

Cerramos el supremo de [272] para aristas de dos destinos arbitrarios. Los déficits altos permiten usar bandas a horizontes muy grandes. Cambiamos la tolerancia para dominar el gradiente de signo negativo, cuya magnitud típica ya no está acotada en las unidades de las marcas.

### 1. Afirmaciones

Fijamos los dos destinos y los eventos de [273, §1], con $M=c^{-1/2}$ suficientemente grande, $\rho=r(c)$, $j_1=i+1$, $J_i$, precios $P_k,Q_k$ y $b_{i,k}$ de esa nota. Usamos la ley ordinaria, la medida $\mu_z$ y el peso $w$ de [272, (1)], en $-N<u<0$, para la elección $e_i=(P_{j_1}-P_i)^+$. Para $N>0$ arbitrario,
$$
                  \boxed{\displaystyle A=\sup_{z\ge0}
                                    \frac{\mu_z(1)}{w(z)}\le C .}  \tag{1}
$$
Los umbrales $z$ son enteros. La constante es independiente de $M,N$, de las posiciones de los destinos y de la separación de sus épocas.

Para las dos inserciones de [254, §1] a tiempo $u$, la coordenada del primer destino se llama $F$ y la del segundo $G$ como sus alturas. Usamos $X=h^{j_1i}-h^{j_1}$, $d=h^{ij_1}-h^{j_1i}$, los incrementos $f_i=1+\eta_i^+$ y el cono reciente $k_i$ de [254] con las dos puntas. Hay $d_0>0$ fijo tal que, en la misma uniformidad y con la menor época terminal trasladada a cero,
$$
 \boxed{\displaystyle
  \int_{-\infty}^0\mathbb E\sum_i{\bf1}_{\{X_F>0,\ d_G>d_F\}}
                  \exp\{d_0(f_i+f_{j_1}+k_i)\}\,du\le C .}         \tag{2}
$$
En los capítulos 09 y 15 de la auditoría interior se usa un cono de una punta, contenido en éste. No se impone un tope de edades dependiente de la separación.

Seguimos la prueba de (Aristas) del capítulo `15_aristas.md` de la auditoría de densidad fija, versión 83f93389ec01586b, leída el 14 de diciembre, con la revisión `lecturas/arista_nueva.md`, 860f8c6e090241d2, de la versión 6c15b6af4a1193a4. Conservamos la inclusión precisada tras la revisión en el paso de asociación. Las pruebas relativas se obtienen de nuevo con [272]–[274]. No se usa la constante de (Aristas) en ningún compacto de precios.

### 2. Déficit alto y tolerancias

Por [273] basta probar el control de $z>M^{1/20}$. Para estos $z$ escribimos
$$
 \begin{aligned}
 h&=(2+z)^{100},\qquad g_0(x)=\lceil\exp[(\log(2+x))^4]\rceil,\\
 P&=g_0(h),\qquad W=10P,\qquad Z=W^4,\\
 L&=g_0(Z),\qquad a=L g_0(L),\qquad S=2a .
 \end{aligned}                                                       \tag{3}
$$
En estas fórmulas $h$ sin índice es un número y $P$ sin índice una duración. Se tiene $M\le h^{1/5}$. Para las escalas $s=P,L,a,S$ se cumple [274, (1)] porque $\sqrt{\log P}\ge\log^2 h$. En la notación de [274], $L_P,L_L,L_a$ dominan respectivamente cualquier potencia fija de $h,Z,L$. Además $\log S\le C\log^{64} h$.

Escribimos $\mu(X)=\int_{-N}^0\mathbb E\sum_i{\bf1}_{J_i}X_i\,du$. Un error en masa significa una cantidad de módulo $\le C_B A\exp(-(\log h)^B)$ para todo $B>0$ fijo a $M$ suficientemente grande según $B$. Se pueden pagar potencias fijas de $S$ y de $w(Z)$ aumentando $B$. Sobre $e_i\le Z,d_i\le Z$ tienen ese costo los siguientes fallos, simultáneamente en cualquier lista prefijada de longitud polinómica en $S$.

* Los de [274, (2)] para las escalas indicadas y antigüedades deterministas $\le S$, por [274, (4)]. Podemos relajar la tolerancia en altura de una escala $s$ a $\sqrt s/L_s^2$.
* Los de pruebas de los relojes de las últimas $S$ unidades con probabilidad pequeña a escala $h$, incluso con auxiliares independientes, por [272, (2)].
* Los excesos $|\eta_k|>h$ en filas prefijadas con antigüedades deterministas $\le S$, por [272, (4)] con $s=h^2,n=1$. En efecto $s\ge M^8$, $|\rho|\le2M$ y
$$
                        M^2(\log s)^{C_2}=o(h)
$$
para cualquier $C_2$ fijo. Al elegir el exponente de error se absorben $w(Z)$ y el costo de la antigüedad, ambos exponenciales en potencias del logaritmo de $h$. Este es el uso de la tolerancia ampliada.

Todas las listas de filas se fijan antes de considerar los relojes de la losa, pudiendo trasladarse con $i$. Cuando se seleccionen con esos relojes se usará una lista previa que las cubra. En los pagos con $e_i$ siempre se mantiene el futuro posterior a $u$.

### 3. Acercar los ganadores a la fila probada

Sea $Y=h_i(u)$. En $J_i$ definimos $E$ por $e_i\le z$ y
$$
 \begin{aligned}
 h_k(u)+b_{i,k}&\le Y-3h &&(|k-i|>W),\\
 h_k(u)&\le Y+Z,\quad b_{i,k}\le Z,\quad
 h_k(u)+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{aligned}                                                       \tag{4}
$$
En particular $\mu(E)\le\mu_Z(1)\le A w(Z)$, donde en las integrales usamos los eventos también como indicadores. Se tiene
$$
                        \mu_z(1)\le C\mu(E)+\text{error}.          \tag{5}
$$
En efecto, añadimos en la banda de [274] hacia $(i,u)$, durante $P$, un Poisson independiente de tasa $\lambda=12h/P$. Con el déficit original $\le z$ y $e_i\le z$, salvo error, un óptimo está en la banda. Elegido antes de añadir, admite cobros extras de media $12h$, con probabilidad $\ge3/4$ de ganar al menos $6h$. La densidad de la ley aumentada respecto de la ordinaria en la banda es $e^{-\lambda V}(1+\lambda)^m$ en el conteo final $m$, con volumen $V$ tal que $\lambda^2 V\le C h^2/L_P^8$. Su logaritmo bajo la ley aumentada tiene media $O(\lambda^2 V)$. Superar $\log 2$ exige desvío al menos $d/\lambda$ y tiene probabilidad $\le C\exp(-d'\min((\lambda^2 V)^{-1},\lambda^{-1}))$, pequeña a escala $h$. El fallo se cobra antes del cambio con los auxiliares.

La banda cabe en el radio $2P$. Salvo fallo exponencial en $P$ de los relojes con auxiliares, ninguna altura exterior al radio $W$ mejora. Hacia la izquierda no se puede y a la derecha haría falta un avance desde $i+2P$ de al menos $8P$ en duración $P$, dominado por el cono a tasa dos. En la misma dominación cada camino de llegada en el radio $W$ cobra a lo sumo $40P$ marcas salvo el mismo tipo de fallo, por la cuenta de palabras. Imponiendo también los gradientes de módulo $\le h\le P$ en radio $60P$ a principio y fin de esa losa antes de añadir, el aumento de cada altura interior es $\le CP^2$ comparando con la vertical y los valores iniciales. Las diferencias anteriores con $Y$ eran $\le CP^2$. De $d_i\le z$ se sigue $b_{i,k}\le z+CP^2$ en ese radio. Las condiciones interiores de (4) quedan satisfechas y la ganancia de $6h$ basta en las exteriores. Así la masa con $E$ en el nuevo ambiente y densidad $\le2$ es $\ge (3/4)\mu_z(1)$ salvo error. Es a lo sumo $2\mu(E)$ al retirar las restricciones adicionales, por el cambio de ley a $i,u$ fijos y la invariancia del futuro. Esto prueba (5).

### 4. Elegir una lista y excluir competencia alejada

Fijamos entrada a $u-S$ y futuro posterior a $u$. Para llevar la altura hasta $(i,u)$, fijamos un orden medible de certificados, que especifican los tiempos, cobros, filas y pasos. Permitimos omitir permanencias, lo que no puede mejorar un óptimo. Elegimos el de mejor valor, y en empate el primero por una prioridad que no varíe al añadir marcas, por ejemplo longitud, palabra de decisiones y orden lexicográfico de tiempos. Hay una cantidad finita por el cono, incluyendo la lista vacía. Escribimos $\chi_0$ para la lista elegida.

Por Mecke múltiple se puede insertar primero una lista fija $\pi$ y medir en los relojes restantes, llamados fondo, el evento $E_\pi$ de que se cumpla $E$ y se elija $\pi$. Al integrar en las listas y las demás variables se recupera exactamente $\mu(E)$ por la elección única, contando listas en orden temporal con sus decisiones de camino. Con la lista fija $E_\pi$ es decreciente en el fondo. Se excluyen todos los certificados preferibles y en (4) $Y$ pasa a ser el valor fijo $Y_\pi$ de esa lista, quedando sólo cotas superiores para otras alturas. Esta propiedad se usa antes de imponer restricciones adicionales.

Dividimos $[u-S,u]$ en $S/L$ tramos de duración $L$ y en cada uno usamos cajas de anchura $\lceil R_L\rceil$ en la coordenada lateral $x-i+c(u-t)$ para la fila $x$ a tiempo $t$. Las paredes se toman en múltiplos de la anchura. Conservamos las cajas que tocan $[-4R_S,4R_S]$, cuya unión $\mathcal B$ tiene volumen $\le CS R_S$. De ellas retiramos las que tocan en sus cierres a $\pi$, incluyendo las dos filas en un avance y los dos lados de los cortes de tiempo. Sean $\mathcal U_\pi$ la unión retirada y $\mathcal R_\pi$ el resto. Se toman bordes semiabiertos para los conteos. No hay puntos de la lista en $\mathcal R_\pi$.

Decimos que $\pi$ es regular si se retiran $\le C_0$ cajas por tramo, con $C_0$ grande fijo. La masa de $E$ con $\chi_0$ irregular es un error. En efecto pedimos (2) de [274] para la duración $S$ hacia $i$ y para la duración $L$ en cada tramo y cada fila a distancia $\le 3S$ de $i$ al término del tramo. Todo prefijo del óptimo realiza allí la altura ordinaria, luego su rango lateral en un tramo es $\le2R_L+2$. Para una lista regular cada sección temporal de $\mathcal U_\pi$ tiene a lo sumo $C R_L$ filas.

Sea $Q_\pi$ la existencia de un camino de esa entrada a una fila de radio $W$ en $u$, con valor $\ge Y_\pi-2Z$ y con tiempo $\ge S/4$ en $\mathcal R_\pi$. Se permiten marcas de la lista. Se cumple
$$
                 \mu(E)\le4\mu(E,Q_{\chi_0}^c)+\text{error}.        \tag{6}
$$
Para cada lista fija aumentamos la tasa del fondo en $\mathcal R_\pi$ en $\lambda=40Z/S$. De valer $E_\pi,Q_\pi$ antes del cambio, se pueden agregar al certificado del competidor cobros de media $\ge10Z$. Una ganancia mayor que $3Z$ violaría la cota $h_k\le Y_\pi+Z$. Como $E_\pi$ es decreciente, en la ley aumentada
$$
           \Pr_+(E_\pi)\le\Pr(E_\pi,Q_\pi^c)+C e^{-dZ}\Pr(E_\pi).
$$
El último término integrado es un error ya que $\mu(E)\le A w(Z)$.

Para el miembro izquierdo integramos la densidad de la ley aumentada bajo la original. En $\mathcal R_\pi$ el conteo del fondo es el total con la lista. Para $\mathcal B$ y para cada caja se impone que el conteo original difiera del volumen $V$ en a lo sumo $(1+\sqrt V)(\log S)^{B_2}$. Son pruebas de relojes en cajas deterministas, con fallo de probabilidad $\le C e^{-d(\log S)^{B_2}}$ cada una por Chernoff. Hay una cantidad polinómica en $S$ y para cada exponente de error requerido elegimos $B_2$ suficientemente grande. Tras reintegrar, el costo de fallar bajo $E$ se paga por [272, (2)]. Para una lista regular se restan a lo sumo $C S/L$ cajas de volumen $\le C L R_L$ cada una. Así el logaritmo de la densidad en módulo vale a lo sumo
$$
 \begin{aligned}
 & C\lambda^2 S R_S+
     C\lambda(\log S)^{B_2}\left(\sqrt{S R_S}+(S/L)\sqrt{L R_L}\right)\\
 &\hspace{10mm}\le C Z^2 L_S^{-8}
            +C Z(\log S)^{B_2}(L_S^{-4}+L_L^{-4})=o(1).
 \end{aligned}
$$
Aquí $\log S=O(\log^4 L)$ y $L_L$ domina todo producto de potencias fijas de $\log S,Z$. La estimación simultánea se puede aplicar a las cajas elegidas por la lista sin imponer los conteos en la ley aumentada. Al reintegrar, el miembro izquierdo vale al menos $\mu(E)/2$ salvo error. Esto demuestra (6) con margen.

### 5. Competencia cercana sin cobrar la lista

Sea $Q'_\pi$ la existencia, en una de las dos mitades de duración $a$, de un camino que no cobra marcas de la lista, termina la mitad a distancia $\le3S$ de $i$, ocupa $\mathcal U_\pi$ por tiempo $\ge a/2$ y cumple
$$
                       H+\rho\Delta i-v(\rho)a\ge-\sqrt a/L_a^2.
$$
Éste implica la existencia en el fondo solo de un camino con las tres últimas propiedades, pues retirando la lista el camino sobrevive. Sólo se usa esta inclusión. En particular no se necesita que un camino del fondo siga evitando las marcas al reinsertar la lista. El evento del fondo solo es creciente. Para $\pi$ regular su probabilidad es pequeña a escala $a$ por [274, (3)], pues $CR_L\le L_a$ para $h$ grande y hay $O(S)$ destinos, con $S=2a$. Las secciones de la región son deterministas al fijar $\pi$.

Por asociación de los relojes de fondo, la probabilidad conjunta con $E_\pi$ se acota por el producto para cada lista regular. Se puede justificar la asociación proyectando a conteos en particiones finitas crecientes, con puntos uniformes acoplables por inclusión dentro de cada celda, y pasando al límite por convergencia de martingalas. La entrada, la lista y el futuro se fijaron antes de usarla. Tras la integración en Mecke se paga $\mu(E)\le A w(Z)$ por el factor decreciente y el costo de la irregularidad ya acotado. Por consiguiente
$$
                      \mu(E,Q'_{\chi_0})\le\text{error}.             \tag{7}
$$

### 6. Crecimiento forzado de un máximo lateral

Sobre $E$, salvo errores, se tiene $|h_{j_1}(u)-Y|\le h$. Pedimos [274, (2)] a duración $S$ para todo óptimo a una fila de radio $W$ de $i$, y para las dos mitades de duración $a$ hacia todas las filas posibles en radio $3S$ de $i$ al término de cada una. Los óptimos de duración $S$ considerados están en $\mathcal B$ porque $W=o(R_S)$, pasan por el radio $3S$ en la mitad y satisfacen la cota inferior del premio centrado de §5 en cada mitad por optimalidad desde el perfil de su corte.

Como en [273, §2] tomamos la primera clase $Q_k\le P_k+l$ y la segunda $Q_k>P_k+l$. En $u$ elegimos el entero $l$ más próximo a $Q_{j_1}-P_i$ entre los que ponen a $i$ en la primera y a $j_1$ en la segunda. Por $J_i$ existe, y la distancia es $\le Z+1$ por $b_{i,i},b_{i,j_1}\le Z$. Sean $M_l^F,M_l^G$ los máximos respectivos de $h_k+P_k,h_k+Q_k$ en esas dos clases al mover el corte. En $u$ se tiene $F-Y-P_i\in[0,Z]$, $G-Y-Q_{j_1}\in[-h,Z]$ y por tanto
$$
       |l-(G-F)|\le5Z,\qquad M_l^F(u)\ge F-Z,\qquad
                                        M_l^G(u)\ge G-2Z .          \tag{8}
$$
Los ganadores en ambas clases están a distancia $\le W$ de $i$, pues en el exterior el puntaje tras descontar el respectivo precio base es $\le Y-3h$, y las filas $i,j_1$ compiten con puntaje descontado $\ge Y-h$. Las alturas ordinarias de los ganadores son $\ge Y-2Z$ por los techos interiores de $b_{i,k}$.

En $E$ bajo los controles anteriores de banda y gradientes, con los dos eventos $Q_{\chi_0},Q'_{\chi_0}$ ausentes, alguno de los máximos debe crecer en $[u-S,u]$. Si ambos permanecieran constantes, desde un ganador de cada clase en $u-S$ se podrían seguir continuaciones óptimas a sus respectivos destinos. Estos caminos $\pi_F,\pi_G$ conservan su clasificación y realizan en cada corte las alturas ordinarias y los máximos de su lado, pues de lo contrario mejoraría el máximo posterior correspondiente. En particular llevan las alturas indicadas en $u$.

Si se puede ir de $\pi_F$ a $\pi_G$ en ese orden por un tramo de $\chi_0$ entre dos encuentros, el origen $k$ de $\pi_F$ puede obtener hacia $G$ el valor $M_l^G$ por empalme en las alturas ordinarias. Por su clasificación inicial,
$$
                M_l^G\le h_k(u-S)+Q_k(u-S)\le M_l^F+l .
$$
En el orden inverso se obtendría $M_l^G>M_l^F+l$ por la clasificación estricta del origen de $\pi_G$. Los encuentros se toman en los cortes inmediatamente previos o posteriores a cada marca, con ese orden. Si ambos caminos encontrasen a $\chi_0$ en cada mitad se realizarían los dos órdenes, lo cual es imposible. En alguna mitad uno de los dos caminos evita a $\chi_0$ y no cobra ninguna de sus marcas.

Ese camino tiene valor al menos $Y-2Z$ en $u$ y permanece en $\mathcal B$. Por ausencia de $Q_{\chi_0}$ pasa menos de $S/4$ en $\mathcal R_{\chi_0}$. Entonces en la mitad disjunta está en $\mathcal U_{\chi_0}$ por al menos $S/4=a/2$, lo que implica $Q'_{\chi_0}$. Esto concluye la contradicción.

### 7. Cierre y peso de contacto

Anclamos antes de $-N-S$. En una realización hay a lo sumo $10Z+1$ niveles en (8), pues $G-F$ es fijo. Por [273, §2] para cada nivel sólo hay una arista posible en cada corte. Para uno de los dos máximos hubo un aumento en las últimas $S$ unidades y el último de ellos llegó a la ventana de tamaño $2Z$ bajo la cota terminal. Hay a lo sumo $2Z+1$ aumentos de ese tipo por máximo y nivel, por monotonía e integralidad, incluido el primero si viene de $-\infty$. Los conos son finitos en el horizonte fijado. Cada aumento cubre una longitud de cortes de a lo sumo $S$. Por (5)–(8) esto implica
$$
                      \mu_z(1)\le C S Z^2+C'A/h,\qquad z>M^{1/20}.
$$
Las constantes son independientes de $z,M,N$ para $M$ grande. Como $\log(SZ^2)\le C(1+\log(2+z))^{64}$ por (3), se tiene $\sup_{z>M^{1/20}} S Z^2/w(z)\le C''$. Aumentando el umbral de $M$ queda $\mu_z(1)/w(z)\le C'''+A/2$ en este rango. Para los demás $z$ se aplica [273, (1)] con $\eta=1/2$ en el **mismo** peso y supremo. Como $A$ es finito a $N$ fijo, la absorción prueba (1).

Por último, para $X_F>0,\ d_G>d_F$, la comparación de [254, (4)] da con $b'=h_i(u)+f_i$
$$
       b'+P_i>F,\qquad d_F=(1+P_{j_1}-P_i)^+,\qquad
       1+b'+Q_{j_1}>G,\qquad
       d_G\le(1+Q_{j_1}-Q_i)^+,\qquad d_G\le f_i .
$$
Son desigualdades por separado en cada destino, válidas también si sus épocas son distintas. Se deduce $J_i$, $e_i\le f_i$ y $d_i\le f_i$ por la integralidad. En la clase $f_i+f_{j_1}+k_i=l$ basta el umbral $z=l$. Para $l$ grande alguna de $\eta_i^+,\eta_{j_1}^+,k_i$ supera $l/4$. Usamos [272, (3)] en antigüedad cero y [272, (2)] a duración uno con la cola exponencial de $k_i$ de [255, §3]. Por (1) la masa de la clase cuesta $\le C w(l)e^{-d l}$. Los $l$ acotados se pagan directamente con (1). Puesto que $\log w(l)=o(l)$ se suma con peso $e^{d_0 l}$ para $0<d_0<d$ y se envía $N\to\infty$ por convergencia monótona. Esto demuestra (2). $\square$

---

<a id="capitulo-276"></a>

## [276] Exceso de contacto en orientación espacial y temporal

El contacto entre la altura tardía en una fila y una lectura anterior en esa misma fila admite el mismo control de exceso que para filas distintas en un corte. La masa de separación ya no es uno. La diferencia se compensa por una respuesta en la época de la segunda lectura.

### 1. Enunciado

En el equilibrio ordinario de [269] sea $\rho=r(c)$, $M=c^{-1/2}$ grande, $v=v(\rho)$. Fijemos dos puntas deterministas
$$
                  a=(x,t),\qquad b=(y,0),\qquad x\le y,\quad t\ge0,
                                                                    \tag{1}
$$
con traslación simultánea admisible. Se excluye la igualdad de las dos puntas. En $u<0$ tomamos la arista $i,j=i+1$ y $h^j,h^{ji},h^{ij},X,d,B,D$ de [254, §1], mirando estas dos puntas. En particular
$$
 \begin{aligned}
      X&=h^{ji}-h^j,\quad d=h^{ij}-h^{ji},\quad r_0=(d_b-d_a)^+,\\
      B&=\min(r_0,(X_a-X_b)^+),\qquad
      D=\sum_{q=0}^{r_0-1}\min(X_a,X_b+q).
 \end{aligned}
$$
Se integra con $d\lambda$ de [254] sobre todas las aristas y todo $u<0$. Usamos $E$ para la separación elegida, definida en §3. Sea $p$ la probabilidad de que el menor origen óptimo de $a$ en el corte cero sea $y$ y sea $R$ el aumento en $a$ por una única marca adicional de $y$ justo en cero. A tiempo cero se incluye esa marca en las alturas de prueba. Para $x<y$ se tiene $p=0,R=0$.

Entonces
$$
 \begin{gathered}
   B\ge E,\qquad \int B\,d\lambda=v-\mathbb E R,\qquad
   \int E\,d\lambda=1-p,\qquad \mathbb E R\ge p,\\
   0\le\int(B-E)\,d\lambda\le v-1,                                 \end{gathered}\tag{2}
$$
$$
   \boxed{\displaystyle
   0\le\int D\,d\lambda\le C\exp\left(-d_*\frac{\log M}{\log\log M}\right)}
                                                                    \tag{3}
$$
con $d_*>0$ independiente de las dos puntas y $M$ grande. En particular se retira la restricción de edad de [258, (2)] uniformemente en la separación de destinos simultáneos.

Para la identificación de la varianza por el resultado interior, con $\chi(\rho)=\lim_{n\to\infty}\operatorname{Var}(S_n)/n$, se obtiene
$$
       0\le c\chi(\rho)-v\le C\exp\left(-d_*\frac{\log M}{\log\log M}\right),
       \qquad \chi(r(c))\sim 1/c .                                \tag{4}
$$
(4) usa además [254, (2)], con las fuentes y alcance de esa nota. La prueba de (2)–(3) no requiere conocer la existencia del límite que define $\chi$.

### 2. La masa de $B$ y el borde anterior

Usamos la integración de dos inserciones de [269, §1], capítulo 09 de la auditoría interior. Para el cálculo de la masa también cotejamos (Unidad) de `../avances/auditoria_kpz/prueba/17_contactos.md`, 054ba929901b8b99, dictamen favorable `lecturas/flujo.md`, 9e7821466d55b431, leídos el 14 de diciembre. Esa fórmula trata destinos simultáneos. Damos el cálculo para (1) con prueba constante.

Al insertar una marca en $i,u$ escribimos $A^a_i,A^b_i$ para las dos respuestas desde una misma ancla anterior. El potencial a promediar y sumar en las filas es $P(A)=(A_b-A_a)^+$. En $u=-T$ su media total tiende a cero por [269, (3)] a puntas y precio fijos. Justo antes de cero la media total tiende a
$$
                        \mathbb E(f_y(0)-R)^+=v-\mathbb E R .
$$
Sólo la marca en $y$ afecta a $b$ en el límite. Por contracción $0\le R\le f_y(0)$. El paso al borde se justifica en los conos finitos de un horizonte acotado usando (3) de [269] para integrabilidad uniforme. Si $x=y$ y el camino elegido hacia $a$ usa el origen $y$ a tiempo cero, la marca eleva ese origen al menos en uno, dejando intacto el futuro. Así $R\ge1$ en ese evento y $\mathbb E R\ge p$.

Para precisar el integrando, escribamos $H=h^{ji}=h^i\vee h^j$ y $U=H-h^i$. La variación al mover la marca de prueba hacia delante por la arista en el fondo sin las dos marcas es
$$
             P(U+d)-P(U)-P(X+d)+P(X)
                       =P(d)-P(X+d)+P(X).
$$
En efecto, si $U_k>0$ para una coordenada, $d_k$ alcanza el techo común $(1+h'_i-h'_j)^+$ con $h'_i,h'_j$ las alturas tras las marcas simples. Esto da $P(U+d)=P(U)+P(d)$, considerando si son positivas ambas coordenadas de $U$, una o ninguna. La fórmula de variación sale por compensación de los dos órdenes, como en (Rutas) de 09. Sólo intervienen filas contiguas. En cada horizonte finito el paso de sumas e integrales es válido por las cotas de conos y (2)–(3) de [269] para las respuestas.

Se cumple $d_a>d_b\Rightarrow X_b=0$. Si $d_a>0$ y $X_b>0$, entonces hay acceso de $j$ a $a$ y de $i$ a $b$. La primera trayectoria a tiempo cero está en una fila $\le x\le y$. Por cruce e intercambio se tiene $1+P_j-P_i\le1+Q_j-Q_i$ con $P,Q$ los premios hacia $a,b$. De $X_b>0$ se sigue que la opción desde la altura $h'_i$ gana frente a $h^j$ en $b$. Así
$$
                 d_a\le(1+P_j-P_i)^+
                       \le(1+Q_j-Q_i)^+=d_b.
$$
En conclusión la variación es
$$
           (d_b-d_a)^++(X_b-X_a)^+-(X_b-X_a+d_b-d_a)^+=B .
$$
Integrando antes de cero y enviando $T\to\infty$ se obtiene la primera identidad integral de (2).

### 3. Separación y cobro del exceso

Elegimos los caminos por el predecesor izquierdo en los empates, como en [269, §2]. Sea $E$ la indicadora de que al añadir una sola marca de $j$ a tiempo $u<0$ los dos caminos elegidos pasan de estar juntos en $i$ a quedar en $i$ hacia $a$ y en $j$ hacia $b$. Para ver $B\ge E$ usamos (Borrar) de I.14 de densidad fija, versión de [254, §1], con el siguiente argumento determinista. En la separación, las alturas previas verifican $h_i\ge h_j$ y los valores con la marca son $h_i+P_i$, $1+h_i+Q_j$. Por el desempate,
$$
                           P_i\ge1+P_j,\qquad Q_i<1+Q_j.
$$
La segunda es estricta porque un empate permitiría el sitio izquierdo inmediatamente después de la marca en el camino elegido hacia $b$. Se admiten $P_j,Q_i=-\infty$. De ahí
$$
       X_a=f_i,\quad d_a=0,\quad X_b=(f_i-(1+Q_j-Q_i))^+\le f_i-1,
                         \qquad d_b=f_i-X_b .
$$
Por tanto $B=f_i-X_b\ge1$ y la presencia de las dos épocas no altera la conclusión.

A tiempo cero las filas elegidas son $I_x(t)\le x\le y$ e $y$. Cuando difieren, los caminos ordenados tienen una sola separación al leer hacia delante desde un origen común, por la regla coherente de desempate. Cuando coinciden no hay tal separación antes de cero. A precios fijos la coincidencia en el pasado remoto tiene probabilidad que tiende a uno. En efecto $I_x(t)$ tiene distancia a $y$ acotada en probabilidad por el cono a duración fija. Para todos los sitios en un intervalo fijo hasta $y$ se pide la coincidencia de sus orígenes elegidos a tiempo $-T$, de probabilidad tendiente a uno por [269, §2] y la unión en los vecinos. Se retira luego el intervalo. Esto no supone independencia de $I_x(t)$ y los caminos anteriores. Por Mecke y convergencia monótona resulta $\int E\,d\lambda=1-p$. Junto con §2 se obtiene (2).

La prueba de [254, (3)] se mantiene con (1). En efecto [254, (4)–(5)] sólo compara los valores terminales con los dos precios en la arista y usa integralidad. La palabra de [254, §3] ocurre íntegramente en la unidad anterior a $u<0$, con nuevo ensayo en $u-\tau/2$, también antes de ambos destinos. Impone $B=1$ y $E=0$ allí por $h_i<h_j$ en el nuevo ensayo. La contracción y la multiplicidad de [254, §4] no usan el orden de las épocas. Se puede hacer primero en $-N<u<0$ y ampliar el dominio de cobro de $B-E$ a todas las edades por positividad. Por (2) queda, con $k_i$ de [254] y todo entero $L\ge2$,
$$
              \int D{\bf1}_{\{f_i\le L,k_i\le L\}}\,d\lambda
                       \le(CL)^{CL}(v-1).
$$
El resto es $\le C e^{-dL}$ por [275, (2)], pues $D\le f_i^2{\bf1}_{\{X_a>0,\,d_b>d_a\}}$. Por [208, (4)] se tiene $v-1\sim1/M$. Tomando $L=\lfloor c_*\log M/\log\log M\rfloor$ con $c_*>0$ suficientemente chico, el primer costo es $O(M^{-1/2})$. Así se obtiene (3).

### 4. Escala de varianza

Para los destinos $(0,0),(n,0)$, $n\ge1$, el integrando $I$ de [254] satisface $I=D+B/2$, por lo que la masa $M_n(\rho)=\int I\,d\lambda$ cumple
$$
             v/2\le M_n(\rho)\le v/2+
                             C\exp(-d_*\log M/\log\log M).
$$
Bajo (VarianzaLibre) de III.101, versión 1c082de9ff1a19bb del tomo III de densidad fija con el estado de revisión precisado en [254, §1], $c\chi=2\lim_n M_n$ a cada precio fijo. Se deduce (4), en la convención de gradientes enteros y varianza por sitio. No se usó una tasa de convergencia uniforme de $M_n$ ni se pasó primero al límite de precio en una integral de edad acotada. La identificación interior es un insumo adicional en este último paso. $\square$

---

<a id="capitulo-277"></a>

## [277] Capas enteras para una lista espaciotemporal

A escala difusiva la actividad de la última lectura se puede comparar con la tasa media en tests suaves de todo el pasado de esa fila. Usar los extremos izquierdos de las capas retira exactamente la parte de contacto de orden uno.

### 1. Interpolación local

Ley ordinaria de [269], $r=r(c)$, $M=c^{-1/2}$ grande, $j=v(r)$. Sea $a=(x,t)$ y sea $\mathcal B$ una lista finita de puntas $b=(y,s)$ distintas entre sí y de $a$, con
$$
                              y\ge x,\qquad s\le t .
$$
Los puntos son deterministas. Leemos las alturas $h=(h_k)$ en ellos y en $a$, desde un ancla común. Sea $\phi$ una función de las alturas enteras, invariante por sumar una constante entera, con constantes de Lipschitz $L_b$ en cada una de las coordenadas $b\in\mathcal B$. Esto implica la cota $\sum_b L_b$ para la última coordenada. Usamos $e_k$ para los versores, $f_a=1+\eta_x(t)^+$ y
$$
                 \epsilon_M=\exp(-d\log M/\log\log M)
$$
para $d>0$ suficientemente pequeño. Se tiene
$$
 \boxed{\displaystyle
 \left|\mathbb E\sum_{l=0}^{f_a-1}\phi(h+l e_a)-j\mathbb E\phi(h)\right|
                           \le C\epsilon_M\sum_{b\in\mathcal B} L_b .} \tag{1}
$$
La constante es absoluta, sin pérdida en la separación, las épocas ni el número de puntos. La diferencia dentro del módulo es no negativa si $\phi$ es no creciente en todas las coordenadas $b$.

Se usan las versiones de 07–11 de la auditoría de densidad fija indicadas en [269, §1], la comparación (Origen) de 07 a precios fijos y las identidades de 09. El informe de 07 es `lecturas/encaje.md`, c8c9a1f144bbe9ea. En `../avances/auditoria_kpz/prueba/` se cotejaron además (Capas) de `03_equilibrio.md`, cf6eb30e13fe82ad, (Masa) de `04_listas.md`, 8498e4198f10e151, y (Retirada) de `17_contactos.md`, 054ba929901b8b99. La primera inspira el cálculo, que aquí se hace en la recta. Las otras dos cuentan con las revisiones favorables `lecturas/comun.md`, e25ef6f25cfe027f, y `lecturas/flujo.md`, 9e7821466d55b431, respectivamente. Lectura del 14 de diciembre. Las entradas de equilibrio y orden son las de [269] y [211]. No usamos la identificación de la varianza de [276, §4].

### 2. Las dos puntas del cálculo

Supongamos primero $\phi$ acotada y traslademos el primer tiempo a cero. Para la respuesta $A=h^i-h$ a la marca en la fila $i$ a tiempo $u\le t$ escribimos
$$
  P(h,A)=\sum_{w=1}^{A_a}\phi(h+(A-w)^+),\qquad
                      K(u)=\mathbb E\sum_i P(h,h^i-h).
$$
Una respuesta en una coordenada retirada, leída antes de $u$, es cero. Anclamos antes de las inserciones. Por el cono a horizonte finito y la ausencia de marcas ordinarias en los cortes, en el límite por la izquierda en $t$ sólo contribuye la fila $x$, y la respuesta en las demás coordenadas es cero. Así $K(t-)$ da el primer término de (1). Si todas las lecturas son simultáneas vale el mismo argumento. En cada horizonte finito la integrabilidad necesaria para límites y saltos se sigue de [269, (2)–(3)] y la cota de 09 después de (Rutas). En efecto para actuar a distancia $m\ge2$ las dos inserciones requieren una cadena con al menos $m-2$ avances ordinarios y a lo sumo dos avances omitidos. Con duración acotada por $T_*$, la unión cuesta $\le C(1+m)^2(1+T_*)^m/(m-2)!$. Las amplitudes simples y dobles se dominan a un tiempo dado por la suma de las dos actividades simples y en una unidad por las actividades al inicio más los crecimientos de los vecinos izquierdos. Basta aplicar Cauchy–Schwarz y sumar las colas.

En el otro extremo,
$$
                          \lim_{T\to\infty} K(-T)=j\mathbb E\phi(h). \tag{2}
$$
Precisamos (Retirada) para nuestra lista. Si la respuesta es común en todas las alturas, el test se conserva en cada capa. En otro caso alguna diferencia respecto de $A_a$ tiene módulo al menos uno. Por [269, (3)], truncando las actividades en los conos a $C_0\log(2+T)$, sustituir $K(-T)$ por $\mathbb E[L_a^*\phi(h)]$, $L_a^*=\sum_i A^a_i$, cuesta $o(1)$ con la lista y el precio fijos. En efecto el costo truncado es a lo sumo
$$
   2\|\phi\|_\infty C_0\log(2+T)
                     \sum_{b\in\mathcal B}\mathbb E\sum_i|A^a_i-A^b_i|.
$$
El complemento se paga con la norma segunda de $L_a^*$ y (2) de [269] con $C_0$ grande.

Dados los relojes posteriores a $-T$, el premio futuro hacia $a$ es una lista finita en el corte. Condicionalmente la media de $L_a^*$ vale $j$ por (Masa). Para cualquier lista determinista no vacía de soporte finito, el máximo de las alturas de equilibrio más la lista tiene incremento medio $j$ por unidad de tiempo por estacionariedad de diferencias. La compensación iguala esa tasa a la suma de las medias de sus respuestas a inserciones, que sólo pueden actuar en su soporte.

Truncamos a un intervalo finito de filas a tiempo cero que contenga los conos de las lecturas. El fallo tiene probabilidad arbitrariamente pequeña al elegir grande el intervalo y depende sólo de los relojes posteriores a cero, así que con peso $L_a^*$ cuesta exactamente $j$ veces esa probabilidad. En $-T$ introducimos entradas auxiliares a precios $r\pm\delta$ en acoplamiento ordenado, independientes conjuntamente de la entrada original y de los relojes posteriores. Las propagamos por los mismos relojes. En el intervalo fijado, a tiempo cero la entrada original propagada queda entre ellas en orden de gradientes salvo probabilidad $O_{r,\delta}(\exp(-d_{r,\delta}T^{1/3}))$. En efecto (Origen) para las tres velocidades estrictamente separadas y el cruce entre óptimos a filas vecinas dan ese orden, como en (Retirada). Para el comparador superior, el origen hacia $i$ está a la izquierda del original hacia $i-1$ y el cruce da $h_i^++h_{i-1}\le h_{i-1}^++h_i$. La otra desigualdad se recibe con los papeles intercambiados. Por la segunda norma de $L_a^*$ el fallo cuesta $o(1)$ también con el peso.

En el intervalo los auxiliares difieren en algún gradiente con probabilidad $O(\delta)$ por orden, integralidad y las medias. Con peso cuesta $j$ veces esa cantidad por (Masa), válida también dando ambas entradas auxiliares. En ausencia de los tres fallos se conserva $\phi(h)$ al usar la entrada auxiliar inferior en los mismos relojes. Esa evaluación tiene esperanza ponderada exactamente $j$ veces su esperanza ordinaria. Enviamos $T$ a infinito, después $\delta$ a cero y al fin ampliamos el intervalo. Esto prueba (2) sin una tasa simultánea de separación de precios.

### 3. Variación entre lecturas

En la arista $i,i+1$ y la notación vectorial de [276, §2], por (Intercambio) la variación al mover la inserción hacia delante se obtiene integrando y sumando en el fondo sin las dos marcas el término
$$
 P(H-U,U+d')-P(H-U,U)-P(H-X,X+d')+P(H-X,X).
$$
Aquí $d'$ es el vector llamado $d$ en esa nota. Las dos marcas en filas iguales o no adyacentes conmutan. En las adyacentes, integrar la marca real por Mecke da los dos cambios de orden con signos opuestos. Si $U_k>0$, $d'_k$ es el techo común $D_0$ de (Datos-arista) de 09. Para $w>D_0$ se cumple $(U+d'-w)^+=(U-(w-D_0))^+$ y para $1\le w\le D_0$ vale $U+(d'-w)^+$. Si $U_a=0$ sólo se cobran las últimas $d'_a$ capas. La suma se reduce a
$$
                   P(H-X,X)+P(H,d')-P(H-X,X+d').                   \tag{3}
$$
Se comparan los dos recorridos a nivel $H_a+z$, $-X_a\le z<d'_a$. Para cada coordenada $b$ todavía activa las alturas relativas a $H_b$ en el recorrido separado y en el unido son respectivamente
$$
 C_b(z)=
 \begin{cases}
     \max(-X_b,z),&z<0,\\
     (d'_b-d'_a+z)^+,&z\ge0,
 \end{cases}
 \qquad
 Q_b(z)=\max(-X_b,d'_b-d'_a+z).
$$
Las coordenadas retiradas son idénticas. Por [276, §2], si $d'_a>d'_b$ entonces $X_b=0$, con lo que $Q_b=C_b$. Si $r_0=d'_b-d'_a\ge0$, $Q_b\ge C_b$ con igualdad para $z\ge0$ y
$$
  \sum_{z=-X_a}^{d'_a-1}(Q_b(z)-C_b(z))
   =\sum_{z=-X_a}^{-1}\sum_{l=0}^{r_0-1}{\bf1}_{\{z+l\ge-X_b\}}
   =\sum_{l=0}^{r_0-1}\min(X_a,X_b+l)=D_{ab}.
$$
Esta es la suma entera de [276, (3)]. Por tanto (3) tiene el signo afirmado para un test decreciente en las otras variables. Su módulo está acotado por $\sum_{b\ \mathrm{activo}} L_bD_{ab}$. Para cada $b$ se integra sólo hasta su propia época $s$. El resultado de [276] da en total $\le C\epsilon_M\sum_b L_b$.

### 4. Pasar una lectura temprana

Al atravesar $s<t$ hacia adelante se suprimen las respuestas de sus destinos. Para cada uno sólo la inserción en su propia fila $y$ contribuye al cambio. Si $A^a_y$ es su respuesta en $a$, con $f_b=1+\eta_y(s)^+$ se paga a lo sumo
$$
  L_b\mathbb E\sum_{w=1}^{A^a_y}(f_b-w)^+
      \le L_b\mathbb E[f_b(f_b-1)/2]\le C L_b M^{-1/2}.
$$
La última desigualdad usa $\Pr(f_b>1)\le j-1=O(1/M)$ y [269, (2)]. El cambio es no negativo para el mismo test decreciente. La cota se puede reemplazar por cero si $y>x$ por falta de acceso. Sumando y usando (2) se prueba (1) para tests acotados. El recorte de los valores a $[-R,R]$ mantiene las constantes y el signo. Para quitarlo se usa la integrabilidad del producto de $f_a$ con la suma de los módulos de las diferencias de alturas y con $f_a$ mismo, por [269] y la finitud de la lista.

### 5. Varianza temporal

Para $Y_t=h_0(t)-h_0(0)-jt$ y $V(t)=\mathbb E Y_t^2$,
$$
                      0\le V'(t)-j\le C\epsilon_M,\qquad t>0.       \tag{4}
$$
En efecto con $a=(0,t)$, $b=(0,0)$ y $\phi=Y_t$, la diferencia de (1) vale $\mathbb E[(f_a-j)Y_t]+\mathbb E[f_a(f_a-1)]/2$. La identidad por compensación de [269, §3] da (4). La derivada es continua a tiempos positivos por ausencia de marcas fijas e integrabilidad de los supremos en intervalos acotados. En particular (4) controla **todas** las duraciones simultáneamente en cuanto a constantes, incluso las menores que una unidad. $\square$

---

<a id="capitulo-278"></a>

## [278] Corriente browniana en toda duración divergente

El régimen incluye duraciones mayores que cualquier potencia de $M$. La tasa de aproximación a un movimiento browniano que obtendremos se hace pequeña al divergir ambas escalas. No afirma un límite con coeficiente $j$ a precio fijo.

### 1. Resultados

Usamos [277] en equilibrio ordinario, $r=r(c)$, $M=c^{-1/2}$ grande, $j=v(r)$, $Y_t=h_x(t)-h_x(0)-jt$. Entonces para $p\ge2$ y $t\ge0$,
$$
                       \|Y_t\|_p\le Cp^3\sqrt{1+t}.                 \tag{1}
$$
Sea $T\ge 1$ real. Interpolamos linealmente el proceso $Y$ entre tiempos físicos enteros para definir $\bar Y$, y ponemos $Z_T(u)=\bar Y_{Tu}/\sqrt T$, $0\le u\le1$. En distancia de Wasserstein de orden uno para la norma uniforme, con $B$ movimiento browniano estándar y $\epsilon_M$ de [277], se tiene
$$
 \boxed{\displaystyle
 W_1(\mathcal L(Z_T),\mathcal L(B))
               \le C(\epsilon_M+T^{-1/2})^{1/8}.}                   \tag{2}
$$
Se puede realizar con ese mismo costo medio, hasta constante absoluta, usando las corrientes sin interpolar. Se afirma existencia de un acoplamiento en ley, sin pedir que $B$ sea la aproximación fuerte del reloj de $x$. Vale para cada fila y origen temporal deterministas, con las mismas constantes.

Para (1) adaptamos (Dos-pesos) del capítulo `16_difusivo.md` de la auditoría de densidad fija, versión 035086319a91b677, leído el 14 de diciembre con la revisión `lecturas/flujo.md` de [277]. La interpolación se inspira en el argumento para convexas de 03, en la versión indicada allí. En ambos casos se hace el cálculo de nuevo con [275]–[277]. No se usa (VarianzaLibre), ni el paisaje, ni curvatura de segundo orden.

### 2. Momentos sin logaritmos

Fijemos $p\ge2$ par y $t>0$. En [277] elegimos $a=(x,t), b=(x,0)$. Usamos como test
$$
                      \phi(h)=(Y_t+1)^p-Y_t^p ,
$$
primero recortado en valores a $[-R,R]$. Recordemos la variación (3) de esa nota. Por el teorema del valor medio, antes de la época cero la cota para su módulo es
$$
                p^2 D_{ab} (|Y_t|+3m_i)^{p-2},\qquad
                        m_i=f_i+f_{i+1}.
$$
En efecto las coordenadas leídas son alturas del fondo desplazadas en $[0,m_i]$ y queda un paso adicional en el test. El recorte no aumenta diferencias. Entre cero y $t$ la variación es cero. Al cruzar la época cero, análogamente el costo es a lo sumo
$$
                 p^2\,\mathbb E[f_b^2 (|Y_t|+3f_b)^{p-2}].
$$
La retirada al pasado se hace con $R$ fijo. En los dos términos exteriores de [277, (1)] se puede quitar el recorte por [269, (2)–(3)].

Sea $\nu=D_{ab}\lambda$ en el fondo anterior a la doble inserción. Para $B_i=m_i+K_i$ con el cono reciente de una punta de 09, y $l\ge1$ entero,
$$
 \begin{aligned}
     \nu(B_i\ge l)&\le C e^{-d_1 l},\\
    \int_{\{B_i\le l\}} (|Y_t|+3m_i)^p\,d\nu
            &\le C l^3\mathbb E (|Y_t|+5l)^p .                      
 \end{aligned} \tag{3}
$$
La primera se sigue de [275, (2)] por $D_{ab}\le f_i^2{\bf1}_{\{X_a>0,d'_b>d'_a\}}$ en los símbolos de [277]. En la segunda $D_{ab}\le I_{ab}$ por ser suma izquierda de una función creciente. Se aplica (Niveles-peso) de 09, versión de [269, §1], a orden $p+2$. El cambio de $2m_i$ a $3m_i$ se paga con $5l$ porque se contrae antes de ambos destinos y la doble inserción cambia la diferencia de alturas en a lo sumo $2l$. El conteo de $2l+1$ niveles y el costo $\mathrm e\,l(l+1)$ son idénticos.

Por Hölder en cada clase $B_i=l$, con $x_t=\|Y_t\|_p$,
$$
 \begin{aligned}
 \int (|Y_t|+3m_i)^{p-2}d\nu
      &\le C\sum_{l\ge1} e^{-2d_1l/p}l^3(x_t+5l)^{p-2}\\
      &\le C p^4 \big(x_t^{p-2}+(Cp^3)^{p-2}\big).
 \end{aligned}
$$
Tomamos $0^0=1$. Para la segunda cota se separa en $x_t\ge5pl$ y su complemento y se usa $l^{p-2}e^{-d_1l/p}\le (Cp^2)^{p-2}$. Para el borde, Hölder y (2) de [269] dan $\|f_b\|_p^2(x_t+3\|f_b\|_p)^{p-2}$, dominado por el mismo último miembro. El resto de Taylor de la diferencia unitaria al restar $pY_t^{p-1}$ es a lo sumo $p^2(|Y_t|+1)^{p-2}$.

Por compensación, con $m_p(t)=\mathbb E Y_t^p$,
$$
 \begin{aligned}
   m_p'(t)&=\mathbb E\sum_{l=0}^{f_a-1}\phi(h+l e_a)
                                   -pj\mathbb E Y_t^{p-1}\\
          &\le Cp^6\big(m_p(t)^{1-2/p}+(C_1p^3)^{p-2}\big).
 \end{aligned}
$$
Aquí se usó el telescopado en el test sin recorte. La igualdad en forma integrada se justifica por [269] a horizonte fijo. Integrando la derivada de $(m_p(t)+(C_1p^3)^p)^{2/p}$, acotada por $Cp^5$, y redondeando al par superior resulta (1).

### 3. Sustitución por intervalos

Sea $0=t_0<t_1<\cdots<t_m=T$. En los intervalos de esa partición escribamos $U\in\mathbb R^m$ para los incrementos centrados de la corriente divididos por $D>0$ y $U^{\rm P}$ para los de un proceso de Poisson de tasa $j$ con el mismo centro y divisor. Si $F$ es suave con derivadas primeras y segundas acotadas y $H_2=\max_{i,k}\|\partial_i\partial_k F\|_\infty$, entonces
$$
          |\mathbb EF(U)-\mathbb EF(U^{\rm P})|
                       \le C\epsilon_M\,m T D^{-2} H_2 .           \tag{4}
$$
En el intervalo $t_{i-1}<u<t_i$ dejamos la corriente real hasta $u$ y completamos con una copia independiente de Poisson después de $u$. Sea $F_u$ el test promediado en ese futuro, usando en cada intervalo el centro determinista correspondiente a su duración completa, $j(t_k-t_{k-1})$ incluso en el intervalo en curso. Su argumento son los incrementos reales sin centrar, divididos por $D$, hasta $u$, con ceros en los intervalos aún no empezados. Para $a=(x,u)$, $h$ las alturas en $t_0,\dots,t_{i-1},u$ y $w(h)$ ese vector, escribimos
$$
           \phi(h)=F_u(w(h)+e_i/D)-F_u(w(h)).
$$
La derivada respecto de $u$ del promedio de Poisson en cada argumento fijo es $-j$ por esa diferencia. La marca real de tamaño $f_a$ da la suma telescópica de las $f_a$ diferencias hacia delante. Así la derivada de la esperanza interpolada es la expresión con signo de [277, (1)]. El test es invariante por traslación y las constantes $L_b$ para las épocas precedentes son $\le 2H_2/D^2$, porque una altura afecta a lo sumo dos incrementos. De [277] se sigue el integrando de (4). Se integra y suma, con continuidad de la esperanza en los cortes. Estas operaciones son válidas por el crecimiento a lo sumo lineal, la cota de las derivadas y la compensación de las marcas a horizonte finito.

En (4) se admite también como argumento de $F$ un vector adicional
$$
    W=\big((h_{y_k}(s_k)-h_x(0)-b_k)/D\big)_{1\le k\le l},
                  \qquad y_k\ge x,\quad s_k\le0 ,
$$
con datos fijos. Se deja ese mismo vector al sustituir la corriente por el Poisson independiente de $W$, usando $m+l$ en lugar de $m$ en (4) y tomando todas las derivadas mixtas en $H_2$. En efecto se agregan las lecturas en [277], agrupando si coinciden. La suma de los módulos de los coeficientes de las alturas anteriores en los argumentos es $\le 2(m+l)/D$.

Sea $U^{\rm G}$ el vector de incrementos de $\sqrt j B$ dividido por $D$ en la misma partición física y con independencia de $W$. Si $H_3=\max_i\|\partial_i^3 F\|_\infty<\infty$, entonces
$$
              |\mathbb EF(U^{\rm P})-\mathbb EF(U^{\rm G})|
                              \le C T D^{-3} H_3 .                  \tag{5}
$$
En efecto se interpola como antes entre Poisson centrado y el promedio gaussiano posterior. Por unidad de tiempo en el intervalo $i$ se compara, en el test promediado,
$$
       j\left(F(w+e_i/D)-F(w)-D^{-1}\partial_i F(w)\right)
              \quad\text{con}\quad \frac j{2D^2}\partial_i^2F(w).
$$
El resto de Taylor da (5). Alternativamente se puede condicionar en $W$ en este paso.

### 4. Control en norma uniforme

Primero tomamos $D=\sqrt T$ y sin argumentos adicionales. Evaluamos un test 1-Lipschitz de caminos en la poligonal sobre $m$ intervalos iguales construida a partir de sus incrementos, con inicio cero. Como función de los incrementos es 1-Lipschitz en cada uno. La regularizamos añadiendo ruido gaussiano independiente de desviación $\sigma$ en cada incremento. El costo es $\le 2\sigma\sqrt m$ por la desigualdad maximal cuadrática para sumas parciales. La función resultante tiene $H_2\le C/\sigma$ y $H_3\le C/\sigma^2$, pues se deja una derivada en la función Lipschitz y se aplican una o dos derivadas a la densidad producto, cuyas respectivas normas uno tienen esas cotas. Por (4) y (5) el costo total de comparación de las dos poligonales es
$$
                 C\big(\sigma\sqrt m+
                     \epsilon_M m/\sigma+T^{-1/2}/\sigma^2\big).    \tag{6}
$$
El factor $\sqrt j$ cuesta además $C/M$ por [208, (4)] y la norma máxima media de $B$.

Para el costo de la poligonal, por (1) e incrementos estacionarios,
$$
                \|\bar Y_s-\bar Y_t\|_4\le C\sqrt{|s-t|}.
$$
Para distancias menores que uno basta la interpolación en a lo sumo dos intervalos, y para las demás la cota en los enteros. Por encadenamiento diádico la norma cuarta de la oscilación de $Z_T$ en cada intervalo de longitud $1/m$ es $\le C/\sqrt m$. En efecto en el nivel $k$ se paga $C2^{k/4}2^{-k/2}/\sqrt m$. El máximo en los $m$ intervalos cuesta así $\le Cm^{-1/4}$. La misma prueba sirve para $B$. Entre cada par de tiempos físicos enteros, el módulo de la diferencia de $Y$ y $\bar Y$ está dominado por el incremento no centrado en esa unidad. Por (1) el costo medio de su máximo dividido por $\sqrt T$ es $\le CT^{-1/4}$. Esto permite tomar los nodos reales de (4), incluso cuando no son tiempos enteros.

Con $\delta=\epsilon_M+T^{-1/2}$ tomamos $m=\lceil\delta^{-1/2}\rceil$, $\sigma=\delta^{3/8}$ si $\delta\le1$. Cada costo queda acotado por $C\delta^{1/8}$. Para $\delta>1$ basta el costo del máximo. La dualidad de Kantorovich y Rubinstein en el espacio separable de caminos continuos da (2). Un acoplamiento de las poligonales a tiempos físicos enteros y el movimiento browniano se extiende por desintegración a las corrientes y su ambiente. Se usa la cota de la interpolación para el supremo en las trayectorias originales. $\square$

---

<a id="capitulo-279"></a>

## [279] Viaje uniforme y perfil browniano sin grado

Se extiende el ahorro de dos bandas a partir de una potencia fija grande. La comparación con [217] y la identidad de [277] permiten determinar la escala espacial de varianza sin usar la fórmula interior de identificación.

### 1. Puente de la corriente al perfil

Tomamos la ley ordinaria de [278], $r=r(c)$, $c=M^{-2}$, $j=v(r)$. Fijemos la fila $y$ y el tiempo cero. Para $u\ge0$, $k\ge0$ entero, escribimos
$$
 Y_u=h_y(u)-h_y(0)-ju,\qquad
       S_k=h_{y-k}(0)-h_y(0)-rk,\qquad S_0=0 .
$$
Con $S$ también denotamos su interpolación lineal. Sea $a(n)=\exp(-d_2\sqrt{\log(2+n)})$ con $d_2>0$ suficientemente pequeño. Para $n\ge1$ entero, $M$ grande y cada $p\ge2$ fijo,
$$
 \begin{aligned}
 \|Y_{M^2 n}-S_n\|_p&\le C_p M\sqrt n\,a(n),\\
 \left\|\sup_{0\le u\le n}|S_u|\right\|_p&\le C_p M\sqrt n .         
 \end{aligned} \tag{1}
$$
La primera cota vale también para $n$ real $\ge1$ con $S_{\lfloor n\rfloor}$ a la derecha de la resta. El umbral inicial de $M$ puede depender de $p$. Se tiene además
$$
 \begin{aligned}
 \left\|\sup_{0\le u\le n}|Y_{M^2 u}-S_u|\right\|_4
                &\le C M\sqrt n\,a(n),\\
 W_1\!\left(\mathcal L\!\left(\frac{S_{n\cdot}}{M\sqrt n}\right),
                                      \mathcal L(B)\right)
                &\le C(\epsilon_M^{1/8}+a(n)),\\
 \left|\frac{\mathbb E S_n^2}{M^2 n}-j\right|
                &\le C(\epsilon_M+a(n)) .                           
 \end{aligned} \tag{2}
$$
En la primera línea se entiende la norma cuarta de la variable supremo. $B$ es el movimiento browniano estándar en $[0,1]$ con la métrica de [278]. Por tanto se tiene un principio de invariancia simultáneo al divergir $n$ y $M$ de manera arbitraria. También valen las correspondientes versiones espaciales en dirección opuesta y en intervalos bilaterales fijos tras anclar en el punto deseado.

A precio fijo para el cual valen las cotas,
$$
 j\le \liminf_{n\to\infty} \frac{\mathbb E S_n^2}{M^2 n}
 \le \limsup_{n\to\infty} \frac{\mathbb E S_n^2}{M^2 n}
                  \le j+C\epsilon_M .                              \tag{3}
$$
Así, si se concede **sólo la existencia** de $\chi(r)=\lim_n\mathbb E S_n^2/n$, resulta $0\le c\chi(r)-j\le C\epsilon_M$ y $\chi(r(c))\sim1/c$. Las cotas (1)–(3) no requieren esa existencia ni (VarianzaLibre).

### 2. Ampliación del rango de las dos bandas

Probaremos una estimación algo más fuerte para los tiempos grandes. Dado $A\ge8$ fijo tomemos
$$
 P=4096 A,\qquad s\ge M^P,\qquad
 L_s=M^A\exp(\kappa\sqrt{\log s}),\quad R_s=sL_s^{-8},\qquad
                  b_s=\sqrt s\,L_s^{-3}.
$$
Se puede tomar $\kappa>0$ absoluto. El contenido de (2) de [274] vale con $R_s,b_s$ en lugar del radio y el error allí indicados y la misma noción de fallo pequeño. En particular para $m=\lfloor cs\rfloor$ y $p$ fijo,
$$
                     \|Y_s-S_m\|_p\le C_p b_s .                     \tag{4}
$$
Esto emplea [269]–[270], sin [278]. Detallamos las potencias para la extensión de [274, §§2–3].

Para $t\in[\sqrt s,s]$ se tiene $M\le t^{2/P}$. Así $M^2t^{-9/20}$ y $Mt^{-7/60}$ tienden a cero uniformemente y la erosión de [223, (3)] prueba [274, (5)] para los cortes de su §2. Por [270, (1)] la pérdida $M^2(\log s)^D$ es $o(t^{1/6})$ para todo $D$ fijo. Esto prueba [274, (6)] con la misma unión en tiempos enteros y en $s$. Los techos afines de [267, (1)] permanecen válidos al perturbar $r$ en $\pm t^{-1/8}$ ya que $v$ en esos precios es menor que dos.

Aquí se necesita una mejora del módulo absoluto en el extremo inferior del nuevo rango. Tomemos
$$
                      \delta_0=M^{-32 A},\qquad c_\pm=c\pm\delta_0 .
$$
Por [208, (7)] en $[3c/4,3c/2]$, con potencia fija suficientemente grande según $A$, se tiene
$$
            |r(c_\pm)-r(c)|\ge d_3 M^3\delta_0 > s^{-1/16}
                                                       \ge t^{-1/8}
$$
para $M$ grande. De aquí, por inversión monótona y [268, (1)],
$$
 \begin{aligned}
  |v'(r\pm t^{-1/8})-c|
   &\le \min\{M^{-32A}, C e^{-d_4\sqrt{\log s}}\}\\
   &\le C M^{-16A}e^{-(d_4/2)\sqrt{\log s}}=o(L_s^{-8}),
 \end{aligned}
$$
donde $8\kappa<d_4/2$. No se dedujo de [208] una cota diferencial en todo intervalo.

El desvío estimado en [274, §2] queda así en $O(s^{19/24})+o(sL_s^{-8})=o(R_s)$, pues $L_s\le s^{1/2048}$ para $s$ suficientemente grande. La monotonía de la fila entre cortes y el costo de $\lceil\sqrt s\rceil$ en el primer tramo siguen dando la banda completa para todo óptimo de equilibrio y el origen para $W_y$. En los dos cortes separados por $s$, cada oscilación necesaria de [274, §3] se paga con $b_s$ ya que
$$
            M^2\sqrt{R_s}(\log s)^D
            = b_s M^2 L_s^{-1}(\log s)^D=o(b_s).
$$
La comparación de bandas disjuntas y el centrado por la media se aplican sin cambios. En efecto $b_s\to\infty$, $R_s\to\infty$, $R_s=o(s)$ y la norma segunda de $Y_s-S_m$ es $O(s)$ por [269]–[270]. Los fallos pequeños aportan también $o(1)$ en norma $p$ por esas dos notas a orden $2p$. Así se obtiene (4).

### 3. Empalme y ley de los caminos

Tomamos $A=8$ en §2. Para $M^2 n\ge M^P$, (4) da la primera de (1) con $\exp(-d_5\sqrt{\log(2+n)})$ y $d_5>0$ absoluto. Para $1\le n\le M^{P-2}$, incluso real, [217, (1)] con $\ell=M^2$, $K=n$ y un grado **fijo** que cubra ese intervalo da
$$
                  \|Y_{M^2n}-S_{\lfloor n\rfloor}\|_p
                           \le C_p M n^{1/3}.
$$
En efecto la variable característica de [217] trasladada a la punta $y$ es exactamente la diferencia indicada. Esto sirve con toda pérdida $\exp(-d_5\sqrt{\log(2+n)})$ tras ajustar la constante. El caso de un orden fijo de [217] se toma con las entradas de equilibrio y semilla polinómica de esa nota. No se aplica con el grado variable.

Por [278, (1)] se deduce $\|S_n\|_p\le C_p M\sqrt n$ para cada entero $n\ge1$. Por incrementos estacionarios e interpolación se tiene $\|S_u-S_v\|_p\le C_p M\sqrt{|u-v|}$ en tiempos reales, usando la pendiente lineal en cada tramo para distancias menores que uno. Encadenando en una malla diádica a orden $\max(p,4)$ se obtiene el máximo de (1).

Para los supremos en (2) usemos $\bar Y$ de [278]. El costo de sustituir $Y$ por $\bar Y$ en el intervalo de tiempo físico $[0,M^2 n]$ es $\le C(M^2 n)^{1/4}$ en norma cuarta, por el máximo de los incrementos no centrados en las unidades. Dividido por $M\sqrt n$ es $\le C n^{-1/4}$. Para cada $0\le u\le n$,
$$
            \|\bar Y_{M^2 u}-S_u\|_4
              \le CM\sqrt n\exp(-d_6\sqrt{\log(2+n)})
$$
con algún $d_6>0$. Para $u\ge\sqrt n$ se usa la primera cota de §3 y el costo $O(M)$ de interpolar. Para $u<\sqrt n$ bastan las normas $\le C M n^{1/4}$ de ambas variables. Usamos ahora $m=\lceil \exp(d_6\sqrt{\log(2+n)})\rceil$ intervalos iguales. En sus nodos pagamos el factor $(m+1)^{1/4}$ sobre la última cota. En cada intervalo las oscilaciones de ambos procesos tienen cuarta norma a lo sumo $C M\sqrt{n/m}$ por la cota de incrementos y el encadenamiento de [278, §4]. Su máximo paga $m^{1/4}$ más. Esto demuestra la primera cota de (2), reduciendo $d_2$.

La segunda resulta de la misma prueba para $\bar Y$, (2) de [278] a $T=M^2n$ y la desigualdad triangular. En particular se admite un acoplamiento en ley del perfil con $B$. Para conservar en un desarrollo ulterior la independencia de los relojes futuros respecto del par acoplado basta tomar una extensión de ese acoplamiento usando sólo el perfil y un azar independiente. El transporte mismo sí usa los relojes posteriores. Las otras orientaciones del perfil se obtienen invirtiendo el intervalo y restando el nuevo valor de anclaje, a costo a lo sumo el doble. En un intervalo bilateral recortamos un intervalo desde su extremo derecho que lo cubra, usando un múltiplo entero fijo de $n$, y aplicamos el cambio de escala browniano y la resta del valor en cero.

Por (4) de [277] y $V(0)=0$ se tiene $j\le \mathbb E Y_{M^2n}^2/(M^2 n)\le j+C\epsilon_M$. Por (1) y Cauchy–Schwarz el costo de pasar a $S_n$ en el segundo momento normalizado es $\le C a(n)$. Esto prueba la tercera cota de (2) y (3).

### 4. Secantes y probabilidad de no coalescencia

En [271, (4)] se puede tomar $\delta=0$ por (1) a $M_p=v'(Mp)^{-1/2}\asymp M$, uniformemente en el compacto de precios reducidos negativos de esa nota. Con la misma regla extrema para los dos orígenes, ahora
$$
       \lambda_m(t)\le C (M^2m^2/t)^{1/3}.
$$
En efecto la desigualdad anterior a [271, (5)] usa sólo el cuarto momento en esa cota de perfil. En (6) de [271] tomando $n=\lceil C_0 h^{-2}\rceil$, $T=C_1 M^2 n^2$, las dos excepciones vuelven a tener probabilidades cuya suma es a lo sumo $1/2$ por las mismas elecciones sucesivas de $C_0,C_1$. Así las cotas inferiores de [271, (1)–(2)] se cumplen con exponente **dos** y la cota superior de [271, (3)] con exponente $1/2$. No se ha establecido la linealidad uniforme de las secantes de velocidad. $\square$
