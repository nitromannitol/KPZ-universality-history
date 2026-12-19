# Las velocidades extremas de una cara

Supongamos por contradicción $\partial v(r)=[a,b]$, $0<a<b\le1$. En cada $a<c<b$ el precio $r$ es $r(c)$, se dispone de $\mu_r$ y $G(c)=j-rc$, $j=v(r)$. Sea $Z=W+r\Delta i-j\Delta t$.

## Martingala de un destino

La cuenta vale para cualquier precio realizado. Para una lista $A$ de soporte finito no vacío, completada por $-\infty$, sea
$$
 V_r(A)=\mathbb E_{\mu_r}\max_i\{A_i+h_i\},\qquad h_0=0 .
$$
Una marca inversa en $i$ reemplaza $A_i$ por $1+A_i$ y $A_{i-1}$ por $\max(A_{i-1},1+A_i)$ con valores previos. Es la operación adjunta de actualizar $h_i$ en ese máximo. Sea $p_i(A)$ el incremento de $V_r$ por ella. Se tiene
$$
 p_i\ge0,\qquad \sum_i p_i=j .
 \tag{Masa}
$$
En la evolución directa sin reanclar, la media del máximo a lista fija aumenta en $jt$ por estacionariedad de las diferencias y media de la altura de cero. Sólo los relojes en el soporte lo modifican. El incremento por cada reloj está acotado por $f(\eta_i)$ y su media en cada tiempo determinista es $p_i$ por estacionariedad. La compensación prueba (Masa).

Al revelar hacia atrás los relojes desde una lista fija, $V_r(A_u)-V_r(A_0)-ju$ es una martingala con saltos entre cero y $j$. En efecto se localiza en el número de marcas activas y se quita el corte por el alcance y (Palabras), que acotan todos los momentos de los premios y del número de filas a horizonte fijo. En la lista iniciada por un único valor cero en cero se tiene $V_r(A_L)\ge W_L(r)$ por Jensen en el perfil. La deriva de la exponencial de la martingala dividida por su valor previo se acota para $\lambda\ge0$ por
$$
 \sum_i(e^{\lambda p_i}-1-\lambda p_i)\le e^{\lambda j}-1-\lambda j .
$$
Se descuenta esa tasa, se detiene y se usa Fatou. En particular
$$
 \begin{aligned}
 \mathbb E e^{\lambda(W_L(r)-jL)}&\le\exp\{L(e^{\lambda j}-1-\lambda j)\},\\
 \mathbb P(W_L(r)-jL\ge x\sqrt L)&\le e^{-d\min(x^2,x)}
                                  \quad(L\ge1,\ x>0).
 \end{aligned}
 \tag{Techo}
$$
La segunda sigue tomando $\lambda$ un múltiplo pequeño de $\min(x/\sqrt L,1)$. Importa que es estrictamente menor que uno incluso con $x$ pequeño. Las constantes son uniformes para $j$ en compactos.

## Abanico de conexiones

Fijemos $K=[c_0-\gamma,c_0+\gamma]\subset(a,b)$ y definamos
$$
 D(T)=1\vee\sup_{1\le t\le T,\,m/t\in K}
 \frac{\|(jt-rm-H^+_{0,t}(0,m))^+\|_4}{\sqrt t}\le C\sqrt T .
 \tag{Pérdida}
$$
Para $1\ll L\le T$ se puede conectar una punta fija a todas las filas del otro extremo con desplazamiento $|m-c_0 L|\le\gamma L/8$, en cualquiera de las dos orientaciones de la punta fija. Con probabilidad al menos $1-Ce^{-dL^{1/4}}$ hay para cada una camino con $Z\ge-D(T)\sqrt L\,U$, con $U\ge0$ de norma cuarta acotada por una constante, todo en esa losa.

En efecto, para salida fija y llegada $y$, en los tiempos $L-l_k$ con $l_k=2^{-k}L\ge L^{1/4}$, $k\ge1$, aproximamos $y-c_0 l_k$ por la fila más próxima en una red de paso $\lfloor\gamma l_k/16\rfloor$. En el primer tramo el error es $\le\gamma L/8+\gamma l_1/16$, después $\le\gamma(l_{k-1}+l_k)/16$. Las duraciones hasta esos nodos son $l_k$, las razones están en $K$ y hay $O_K(2^k)$ parejas por nivel porque a cada hijo le corresponden $O_K(1)$ padres posibles. La norma cuarta del máximo de las pérdidas con $H^+$ es $\le C_K 2^{k/4}D(T)\sqrt{l_k}$ y se suma geométricamente. Para el último tramo basta la cota $O_K(L^{1/4})$ de pérdida por no negatividad del premio. El acceso simultáneo de todas las parejas, incluidas las finales, falla con la cota indicada por el cono y la unión sobre $O_K(L)$ parejas. Para llegada fija y salida $x$ se usan nodos cerca de $x+c_0 l_k$ en tiempos $l_k$ leyendo los premios hacia adelante.

## Excesos en tiras

Sea $P_L(I)$ la parte positiva del supremo de $Z$ en una losa de duración $L$ con destinos en $I$ y orígenes libres. Para $|I|\le R L$ y $1\ll L\le T$,
$$
          \mathbb P(P_L(I)>xD(T)\sqrt L)\le C_R e^{-d_R x}.
 \tag{Caja-cara}
$$
Dividimos $I$ en $O_{K,R}(1)$ intervalos de longitud $\le\gamma L/8$. Desde cada uno prolongamos durante $L$ hasta un destino fijo próximo a su centro más $c_0 L$. Por el abanico la conexión simultánea con pérdida $\le C D(T)\sqrt L$ tiene probabilidad al menos $1/2$ en los relojes posteriores independientes. Aplicamos (Techo) en $2L$ para cada intervalo. El abanico sólo usó longitudes $\le T$.

Para $e\in[0,1]$, $z\in\mathbb R$, sea $P_L(e,z,\eta)$ la parte positiva del supremo de $Z$ sobre caminos contenidos en $|i(u)-eu-z|\le\eta L$, extremos libres. Para algún $\lambda_0>0$,
$$
 \lim_{\eta\downarrow0}\limsup_{L\to\infty}\sup_{T\ge L,\,z}
 \mathbb E\exp\{\lambda_0 P_L(e,z,\eta)/(D(T)\sqrt L)\}=1.
 \tag{Tira-cara}
$$
Fijemos $\epsilon>0$ y escribamos $p$ para la probabilidad de superar $\epsilon D(T)\sqrt L$. Para prolongar durante $\alpha L$, $\alpha<1$, el umbral resultante tras perder la mitad estaría al menos en $(\epsilon/3)\sqrt{(1+\alpha)L}$. Sea $q<1$ la cota de (Techo) correspondiente. Tomemos $\alpha$ pequeño para que con probabilidad mayor que $(1+q)/2$ el abanico desde una ventana de longitud $\gamma\alpha L/8$ centrada en $eL+z$ a un destino fijo pierda a lo sumo $(\epsilon/2)D(T)\sqrt L$ para todo $L$ grande. En esa ventana caben los destinos de $M=\lfloor c_K\alpha/\eta\rfloor$ traslaciones enteras de la tira con centros separados más de $2\eta L$, para $\eta$ pequeña y después $L$ grande. Los ensayos son independientes por separación de las regiones de marcas y tienen igual ley. En consecuencia
$$
              [1-(1-p)^M](1+q)/2\le q .
$$
Se deduce $p=O_\epsilon(1/M)$. La cota (Caja-cara) da integrabilidad uniforme para las exponenciales a parámetro pequeño y prueba (Tira-cara).


## De una trayectoria larga a una tira prescrita

Para $e=a,b$ y $\delta,\epsilon>0$, con probabilidad tendiente a uno al crecer $L$, uniformemente en $T\ge L,z$, hay en la tira $|i(u)-eu-z|\le\delta L$ durante toda la losa un camino con
$$
                    Z\ge-\epsilon D(T)\sqrt L .
 \tag{Extremo}
$$
Vamos a demostrarlo sin exigir acceso de una pareja prescrita a velocidad $b$.

**Variación.** Para cada $\mu>0$ pequeño y $L$ suficientemente grande se puede pedir, con probabilidad tendiente a uno al crecer el entero $N$, un camino desde cero en $[0,NL]$ tal que
$$
 Z\ge-\omega NL,\qquad
 \sum_{k=0}^{N-1}\sup_{0\le u\le L}|i(kL+u)-i(kL)-eu|\le\mu NL .
 \tag{Variación}
$$
Se puede fijar cualquier $\omega>0$ después de $L$. Sea $\varepsilon_e=-1$ para $a$ y $1$ para $b$. Tomemos $h>0$ con
$$
 0\le v(r+\varepsilon_e h)-j-\varepsilon_e h e\le h\mu/32 .
$$
Dividimos cada losa en $M$ partes de duración $l=L/M$, con $1/M\le\mu/8$. En cada parte permitimos $z=r$ o $z=r+\varepsilon_e h$. Con probabilidad tendiente a uno cuando $N\to\infty$, simultáneamente para caminos de desplazamiento total $\le 2NL$ desde cero y elecciones de precios,
$$
 \sum_{\rm partes}(W+z\Delta i-v(z)l)\le (h\mu/32)NL .
$$
En efecto para ambos precios y $\xi=h\mu/64$, (Recta) da $\mathbb E\exp\{\lambda(W_l(z)-v(z)l)\}\le e^{\lambda\xi l}$ para algún $\lambda>0$ pequeño. Para listas fijas de destinos los máximos son independientes. El número de listas y precios es a lo sumo $2^{NM}\binom{\lfloor2NL\rfloor+NM}{NM}$ por monotonía, con tasa por unidad de tiempo tendiente a cero al crecer $L$ a $M$ fijo. Se aplica Chernoff.

Para cualquier camino con $Z\ge-h\mu NL/32$ usamos el precio modificado donde $\varepsilon_e(\Delta i-el)>0$. La suma de esas partes positivas es $\le3\mu NL/32$. Si la velocidad total dista de $e$ a lo sumo $\mu/8$, la suma de los módulos es $\le(6/32+1/8)\mu NL$. Dentro de una parte, el desvío adicional se acota por $|\Delta i-el|+l$ por monotonía, de modo que al tomar supremos se paga sólo un $l$ adicional por losa. Para obtener el camino basta escoger $c\in(a,b)$ a distancia menor que $\mu/16$ de $e$ y aplicar (Forma) hacia $\lfloor cNL\rfloor$ con tolerancia menor que $\min(\omega,h\mu/32)$. Esto prueba (Variación), incluso si $b=1$.

**Listas.** Con $w=\eta L$ y $y_k=i(kL)-ekL$ usamos centros $z_k=w n_k$ empezando en cero. Mantenemos el anterior si $|y_k-z_{k-1}|\le w$, en otro caso tomamos el múltiplo más próximo a $y_k$. En cada cambio se ha acumulado desde el anterior una variación de al menos $w/2$ y el centro salta a lo sumo esa variación más $w$. Así $|y_k-z_k|\le w$, $\sum|n_k-n_{k-1}|\le3\mu N/\eta$. Excepto en un conjunto $E$ de a lo sumo $\mu N/\eta$ losas, la trayectoria está en la tira de radio $2w$ de centro transversal $z_k$. Para $d=\lfloor3\mu N/\eta\rfloor$ las listas y excepciones se cuentan por
$$
           2^d\binom{N+d}{N}\sum_{s\le\mu N/\eta}\binom Ns .
$$
Su tasa por losa puede hacerse arbitrariamente pequeña al tomar $\mu/\eta$ pequeño, por las cotas binomiales.

**Contradicción.** Si (Extremo) falla con probabilidad $\ge p>0$ en una sucesión, tomamos $2\eta<\min(\delta,1)$. Cada tira de la lista tiene probabilidad de fallo $\ge p$ para el mismo umbral, pues por traslación temporal y espacial entera puede incluirse en la tira del supuesto fallo. Para una lista determinista hay al menos $pN/2$ fallos salvo probabilidad $\le e^{-d_p N}$ por independencia. En las losas fuera de $E$ acotamos la parte positiva del premio centrado por $P_L(e,ekL+z_k,2\eta)$ en tiempo relativo. En las de $E$ usamos $P_L(I_k)$ con $I_k$ de radio $w$ en $e(k+1)L+z_{k+1}$. Así se cubren los destinos incluso con saltos grandes del centro.

Dividamos estos mayorantes por $D(T)\sqrt L$. Para lista y $E$ fijos son independientes. Por (Caja-cara) y (Tira-cara) fijamos un $\lambda>0$ que acota el logaritmo del momento exponencial en las excepciones por $C$, y luego $\eta$ pequeño para que en las demás sea $\le\lambda\epsilon p/32$ para $L$ suficientemente grande. Fijamos $\mu/\eta\le p/4$, $C\mu/\eta\le\lambda\epsilon p/32$. Por Chernoff la suma excede $\epsilon pN/8$ con probabilidad $\le e^{-\lambda\epsilon pN/16}$. Disminuimos $\mu$ para que la tasa del conteo sea menor que $\min(d_p,\lambda\epsilon p/16)$. Tomamos $L$ grande de la sucesión con su $T$, y luego $N\to\infty$. Con alta probabilidad todo camino con el control de variación tiene al menos $pN/4$ fallos fuera de $E$ y exceso total $\le-(\epsilon p N/8)D(T)\sqrt L$. Contradice (Variación) con $\omega=\epsilon p/(16\sqrt L)$. Queda probado (Extremo).


## Del interior de la cara al equilibrio

Para $m/t\in K$ y $\alpha>0$ pequeño resolvemos
$$
 L_a+L_b=(1-4\alpha)t,\qquad aL_a+bL_b=m-4\alpha c_0t.
$$
Por la separación de $K$ de los extremos, ambas longitudes son al menos un múltiplo fijo de $t$. En la línea quebrada con pares sucesivos de duración y velocidad
$$
 (\alpha t,c_0),\ (L_a,a),\ (\alpha t,c_0),\
                 (\alpha t,c_0),\ (L_b,b),\ (\alpha t,c_0)
$$
fijamos la fila central por redondeo. En las piezas segunda y quinta (Extremo) con $\delta=\alpha\gamma/32$, $T=t$, da pérdida conjunta a lo sumo $2\epsilon D(t)\sqrt t$ con alta probabilidad. Cada una de las otras cuatro piezas tiene una punta fija. Desde ella o hacia ella se puede conectar simultáneamente toda fila requerida, pues el error de desplazamiento es $\le\delta t+1\le\gamma\alpha t/8$. El abanico da pérdida conjunta a lo sumo $\sqrt\alpha D(t)\sqrt t$ por una variable de norma cuarta acotada salvo fallo que tiende a cero. Por tanto
$$
 X(t,m)=\frac{(jt-rm-H^+_{0,t}(0,m))^+}{D(t)\sqrt t}
                       \longrightarrow0
$$
en probabilidad, uniformemente en $m/t\in K$, tomando $\epsilon$ y después $\alpha$ pequeños.

Para el cuarto momento repartimos los avances en $k\ge2$ enteros lo más iguales posible $m_i$, en duraciones $t_i=tm_i/m$ que conservan exactamente la razón incluso en los bordes de $K$. Las pérdidas normalizadas por $D(t)\sqrt{t_i}$ en esas piezas son independientes, tienden a cero en probabilidad por monotonía de $D$ y tienen cuarto momento $\le1$. Salvo fallo de acceso de probabilidad $\le C_k e^{-d_k t}$, $X$ está acotada por su suma con pesos $\sqrt{t_i/t}$. En el fallo $X\le C\sqrt t$. En la cuarta potencia todos los términos mixtos tienden a cero por independencia y convergencia en momentos de orden menor. Queda un límite superior $\le\lim\sum_i(t_i/t)^2=1/k$. Así $\|X\|_4\to0$ uniformemente. Si $D$ fuera no acotada, tomando casi máximos de (Pérdida) y acortando el horizonte al tiempo elegido habría una sucesión de esos tiempos tendiente a infinito con $\|X\|_4\ge1/2$. En consecuencia $D$ está acotada y la pérdida tiene norma cuarta $o(\sqrt t)$.

En $\mu_r$ ordinaria sea $Y_m(t)=h_0(t)-h_{-m}(0)+rm-jt$, de media cero. Con acceso su parte negativa se acota por la pérdida de la semilla. Sin acceso se acota por $jt+|r|m+|h_0(0)-h_{-m}(0)|$ de media $O(t)$, independiente del fallo exponencial. Luego
$$
 \sup_{m/t\in K}\mathbb E|Y_m(t)|=2\sup_{m/t\in K}\mathbb E Y_m(t)^-
                      =o(\sqrt t).
$$
Fijemos $c_1<c_2$ interiores a $K$. Para $t=n/(c_2-c_1)$ y $m=\lfloor c_1 t\rfloor$ restamos $Y_m,Y_{m+n}$. Por traslación obtenemos $\mathbb E|h_0(0)-h_n(0)-rn|=o(\sqrt n)$. Volviendo a $Y_{\lfloor c_1t\rfloor}$ a tiempo general resulta $\mathbb E|J_0(t)-jt|=o(\sqrt t)$, en contradicción con (Ruido).

## Dominio interior

Hemos excluido toda subdiferencial no trivial a precio finito. Por convexidad $v$ es $C^1$. Como cada $c\in(0,1)$ tiene un único $r(c)$ y $\partial v(r(c))=\{c\}$, $r(c)$ es estrictamente creciente. Su extremo izquierdo es $-\infty$ por positividad de $v'$ y el derecho se denota $r_*=\lim_{c\uparrow1}r(c)\le+\infty$. Con $I=(-\infty,r_*)$,
$$
   v'\colon I\longrightarrow(0,1),\qquad
   -G'\colon (0,1)\longrightarrow I
 \tag{Inversas}
$$
son homeomorfismos inversos. Si $r_*<\infty$, $v'=1$ a su derecha. En sus respectivos abiertos interiores $v$ es estrictamente convexa y $G$ estrictamente cóncava. La compacidad local en una variable equivale a la de la otra. Hasta aquí los restos de primer orden son localmente uniformes sin ninguna cota bilateral de segundo orden.

