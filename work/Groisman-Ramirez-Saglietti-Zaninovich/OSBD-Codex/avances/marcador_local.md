# Concentración de marcadores a una escala intermedia

**Resultado parcial bajo (CU).** Se compara la energía de las ganancias en el período $P$ con la probabilidad de que dos marcadores independientes dado el perfil estén a distancia $R\ll P$. En el lado derecho sólo se pide proximidad a un instante ordinario, sin sesgo por contactos ni por variaciones de una segunda diferencia de alturas. El umbral de exponente para mejorar una potencia de presión $p$ es $2-3\nu$, con $\nu=2/(p+1)$. Falta demostrar una cota de proximidad que lo supere.

## 1. Leyes y estimación

Suponemos (CU) y una potencia de presión $2<p<3$ disponible, localmente en las pendientes. Tomamos un compacto y una ampliación compacta fija dentro de ese abierto. Para $0<\alpha<1$ y $0<\beta<(1-\alpha)\nu$ ponemos
$$
\nu=\frac{2}{p+1},\qquad q=\frac1{2-\nu}=\frac{p+1}{2p},\qquad
R=\lfloor P^\alpha\rfloor,\qquad W=R^{2-\nu},\qquad
m=\lceil P^\beta R^\nu\rceil.
$$
Por tanto $W^q=R$ y $m=o(P^\nu)$. El perfil directo $h$ es un equilibrio ordinario entero de masa $K$ en el anillo, con $r=K/P$ en el compacto. Denotamos por $u_i^K(h)$ y $D_K=\mathbb E\sum_i(u_i^K)^2$ la ganancia media y su segunda norma al cuadrado de [objetivo.md](objetivo.md) §14.1. Fijamos un signo $\sigma\in\{-1,1\}$ y una máscara independiente $b$ de masa $K+\sigma m$, en la ley estacionaria traspuesta de las notas citadas. El marcador $Z_z$ de [marcadores.md](marcadores.md) §6 es el primer sitio de la recta levantada donde $h+b$ alcanza el nivel $z$ al buscar desde la derecha para $\sigma=-1$ o desde la izquierda para $\sigma=1$.

Sea $\mu(h)$ la ley del residuo de $Z_z$ al promediar sobre $b$ y un nivel uniforme en $\{1,\ldots,m\}$ independiente. No depende de los anclajes enteros. Denotamos por $d_P$ la distancia en el ciclo y escribimos
$$
C_m(R)=\mathbb E_h\sum_{x,y}\mu_x(h)\mu_y(h)\,\mathbf1_{\{d_P(x,y)\le R\}} .
$$
Se usan dos máscaras y dos niveles independientes dado $h$, del **mismo** signo y masa. El signo y el período quedan implícitos. Las constantes serán uniformes en las pendientes del compacto y en ambos signos, con $\alpha,\beta,p$ fijos.

**Teorema.** Para todo $\epsilon>0$,
$$
\boxed{\displaystyle
D_K\le C_\epsilon\,m^2
\left(P^{\nu-2}+P^\epsilon\,\frac{C_m(R)}{W}\right).}
\tag{MarcadorLocal}
$$
Así, para mejorar la potencia, bastaría que con alguna elección de parámetros y de signo se tuviera uniformemente
$$
C_m(R)\le C(R/P)^\gamma,\qquad
\gamma>2-3\nu+\frac{2\beta}{1-\alpha}.
\tag{ProximidadLocal}
$$
En efecto, escribiendo
$$
\delta=\min\left\{2(1-\alpha)\nu-2\beta,\
 (1-\alpha)\big(\gamma-2+3\nu\big)-2\beta\right\}>0,
$$
resulta $D_K\le C_\epsilon P^{3\nu-2-\delta+\epsilon}$. Si se cumple (ProximidadLocal) en cada compacto con los mismos exponentes, por (Difusion) y su extensión a potencias de [multilineas.md](multilineas.md) §24 o por la contraposición de [objetivo.md](objetivo.md) §14.3 esto da toda potencia $p'>p$ con
$$
\nu'=\frac2{p'+1}>\max(1/2,\nu-\delta/3).
$$
En una sola ampliación basta aplicar la implicación a los compactos interiores dejando los márgenes de esas notas.

## 2. Movimiento del marcador

En $[0,W]$ evolucionamos el directo hacia delante, y una máscara estacionaria terminal independiente hacia atrás por las mismas marcas. No se reanclan las alturas. Para el experimento temporal $Z(s)$ usamos un mismo nivel uniforme en $\{1,\ldots,m\}$ en todos los cortes y las alturas absolutas del corte, con la marca del instante de corte incluida en el directo. Por (RamaNivel) $Z$ es no decreciente con saltos de tamaño uno. Sea $\mathcal F_s$ la filtración directa, que contiene el perfil inicial y los relojes hasta $s$, ocultando nivel y máscara terminal. Para cada $s$ determinista, la ley condicional de $Z(s)$ módulo $P$ es $\mu(h(s))$, porque la máscara usa sólo el futuro y su constante vertical sólo permuta los niveles módulo $m$.

Pongamos $c=v'(r)$. Para cada $\zeta>0$ fijo, en todo intervalo determinista $[s,s+w]\subset[0,W]$ de largo $w\ge1$, se cumple
$$
\mathbb P\left\{|Z(s+w)-Z(s)-cw|>P^\zeta w^q\right\}
\le C_{\zeta,N}P^{-N}
\tag{MovimientoLocal}
$$
para todo $N>0$. Recordamos la prueba para hacer explícito el exponente $q$. Como en [vueltas.md](vueltas.md) §7.1, hacia delante desde $Z(s)$ se sigue un óptimo hasta la máscara del segundo corte, y desde $Z(s+w)$ se sigue hacia atrás un óptimo del directo. Los sitios obtenidos alcanzan el nivel en el corte opuesto. El orden de búsqueda encierra así el desplazamiento entre los de esos dos óptimos, en un orden o el otro. Ambas entradas respecto de la losa tienen ley ordinaria en sus orientaciones. El cambio de velocidad cuesta $O(w m/P)=o(w^q)$ porque $w^{1-q}\le R^{1-\nu}$ y $m R^{1-\nu}/P=o(1)$.

Para las cotas simultáneas de los óptimos en cada orientación usamos la inducción de [rival_movil.md](rival_movil.md) §2 con la escala ordinaria. Damos los ajustes. Comenzamos en duración $w_0$ entre $\kappa P^{2-\nu}/2$ y $\kappa P^{2-\nu}$ con $\kappa$ pequeña fija y $w_j=w_0 2^{-j}$ hasta $w_J=w$. Se puede prolongar la historia por estacionariedad, conservando el extremo observado y prolongando los óptimos por el otro extremo. Para $w<P^{\zeta/2}$ basta el cono de Poisson. En los demás casos tomamos $B=P^{b}$, con $0<b<\min(\zeta/4,(1-q)\zeta/4)$, y
$$
R_j=w_j^q,\quad B_j=w_j^{1/p},\quad \theta_j=R_j/w_j,\quad w_j\theta_j^2=B_j .
$$
Se exige simultáneamente la banda $|n(w_j)-c_* w_j|\le A B R_j$ con $c_*$ la velocidad en la orientación respectiva. En las mallas de paso $\theta_j$ hasta distancia $C A B\theta_j$ de la pendiente correspondiente, con un paso de margen, se piden los puentes entre todos los extremos a distancia $O(R_j)$ del desplazamiento característico, y los mayorantes inclinados en las mitades en esas pendientes y sus traslaciones por $\pm\theta_j$. Se piden también los mayorantes iniciales en las dos pendientes perturbadas. Los errores admitidos son $B B_j$ en el nivel $j$ y $B P^\nu$ para el rango de la entrada. Por los insumos de la sección citada en la versión ordinaria, con un número polinómico de ventanas y pendientes y duraciones al menos $P^{\zeta/2}/2$, el fallo es $O_{\zeta,N}(P^{-N})$ para todo $N$. En efecto se usa Markov con orden fijo suficientemente grande. Las mallas quedan en la ampliación porque $B\theta_j=o(1)$.

Como en la prueba citada, la comparación inicial con un puente a desplazamiento $\lfloor c_* w_0\rfloor$ da un error $O(B R_0)$ en el desplazamiento. El puente en una pendiente ajustada al desplazamiento entero del nivel $j$, comparado con los mayorantes en las dos mitades, da
$|n(w_{j+1})-n(w_j)/2|\le C B R_j$. Basta fijar $A$ grande con $A/2+C\le A2^{-q}$. Ajustando a una potencia estrictamente menor que $P^\zeta$ se obtiene (MovimientoLocal). Los óptimos del experimento de máscaras se cubren por el mismo argumento con la orientación temporal invertida como en la nota citada. No se condicionan estas estimaciones al sitio seleccionado por el marcador.

## 3. Proyección con el costo de concentración

Tomamos una familia finita de funciones suaves periódicas $g_a$ en el círculo de longitud $P$, con valores en $[0,1]$, de Lipschitz $\le C/R$. Cada una vale uno en un arco de radio $R/8$ y cero fuera del arco concéntrico de radio $R/3$. Se distribuyen los centros $x_a$ con separaciones entre $R/10$ y $R/5$, de modo que los arcos interiores cubran el círculo. La multiplicidad de los soportes es acotada. Para los vectores
$$
V_s^a=g_a(Z(s)-cs),\qquad
U_s^a=\mathbb E[V_s^a\mid\mathcal F_s]
=\sum_j\mu_j(h(s))g_a(j-cs)
$$
afirmamos que, en la norma euclídea sobre $a$,
$$
\boxed{\displaystyle
\mathbb E\int_0^W\sum_i
\left|\left(\sum_j
[\mu_j(\Phi_i h(s-))-\mu_j(h(s-))]g_a(j-cs)\right)_a\right|^2\,ds
\le C_\epsilon P^\epsilon C_m(R).}
\tag{EnergiaLocal}
$$

### 3.1. Estimaciones al revelar hasta el extremo derecho

Si $\lambda$ es una probabilidad sobre el ciclo y $d\ge1$, se tiene
$$
\sum_a \lambda\{y:d_P(y,x_a+v)\le dR\}^2
\le C d^2 \sum_{x,y}\lambda_x\lambda_y\mathbf1_{\{d_P(x,y)\le R\}}
\tag{InflarLocal}
$$
uniformemente en la traslación $v$. En efecto se divide el círculo en arcos de largos entre $R/2$ y $R$. Cada bola está cubierta por $O(d)$ arcos y cada arco aparece en $O(d)$ coberturas. Basta Cauchy–Schwarz. En particular $\mathbb E|U_W|^2\le C C_m(R)$ y $C_m(R)\ge c_0 R/P$ por la misma partición y Cauchy–Schwarz.

Para $b-a_0=w\ge1$, con $a_0,b$ deterministas en $[0,W]$, vale
$$
\left\|\mathbb E[V_b-V_{a_0}\mid\mathcal F_b]\right\|_2
\le C_{\zeta} P^{2\zeta} (w/W)^q\,\sqrt{C_m(R)} .
\tag{ProyectarLocal}
$$
La norma incluye la probabilidad y las coordenadas de los centros. En el acierto de (MovimientoLocal), cada coordenada de la diferencia tiene módulo a lo sumo $C P^\zeta w^q/R$ y se anula salvo a distancia $\le C P^\zeta R$ de $Z(b)-cb$. Tras proyectar, quitando la condición de acierto en esta cota no negativa, se usa la ley $\mu(h(b))$ del marcador en $b$ y (InflarLocal). En el fallo basta Jensen, la norma acotada de $V_s$ y la probabilidad menor que toda potencia inversa. El costo se absorbe por las cotas inferiores polinómicas de $C_m(R)$ y $w/W$. Esta proyección no está condicionada al acierto.

Para $1\le b-a_0<2$ sea $L_{a_0,b}$ el vector de variaciones totales **por coordenada** de $V$ en $[a_0,b]$. Entonces
$$
\left\|\mathbb E[L_{a_0,b}\mid\mathcal F_b]\right\|_2
\le C_\zeta P^{2\zeta} R^{-1}\sqrt{C_m(R)}.
\tag{VariacionLocal}
$$
En efecto, por monotonía de $Z$ y (MovimientoLocal) el recorrido total de $Z(s)-cs$ es a lo sumo $C P^\zeta$ salvo la misma probabilidad de fallo. Se repite la cota de soporte anterior y la de Lipschitz para la variación de cada coordenada. En el fallo se usa la cuarta norma a lo sumo polinómica de las variaciones, directamente por el número de marcas en la losa. La estimación vale para todo $\zeta>0$ fijo.

### 3.2. Prueba de (EnergiaLocal)

Tomamos una prueba vectorial previsible acotada $r_i(s)$ y la martingala vectorial $N$ iniciada en cero que integra esa prueba contra los conteos compensados de todos los sitios. Por inserción de Poisson, el producto de la prueba con el vector de la izquierda de (EnergiaLocal), integrado en tiempo, probabilidad y sitios, vale
$$
\mathbb E\int_{(0,W]} V_s\cdot dN_s
$$
usando en cada marca el valor **posterior** de $V$. En efecto después de insertar la marca se promedia sobre las marcas posteriores, la máscara terminal y el nivel oculto. La ley del marcador es entonces $\mu(\Phi_i h(s-))$ y sin la marca es $\mu(h(s-))$. Se puede verificar primero para pruebas simples mediante la serie de Poisson de los conteos y después por densidad. La integral con el proceso anticipativo se toma trayectoria por trayectoria contra la medida con signo de la martingala a período fijo.

En la malla diádica de paso $w_j=W2^{-j}$ sea $I_j$ la suma de $V_b\cdot(N_b-N_{a_0})$ en sus celdas $(a_0,b]$. Entonces
$$
|\mathbb E I_0|\le C\sqrt{C_m(R)}\|N_W\|_2
$$
por proyección al tiempo $W$. Para $j\ge1$ hasta el último con $w_j\ge1$, la diferencia $I_j-I_{j-1}$ suma, sobre celdas de la malla más gruesa con centro temporal $d$, los productos
$$
(V_d-V_b)\cdot(N_d-N_{a_0}).
$$
La diferencia de $V$ se puede proyectar a $\mathcal F_b$. Por (ProyectarLocal), Cauchy–Schwarz y ortogonalidad de los incrementos de $N$ en intervalos disjuntos,
$$
|\mathbb E(I_j-I_{j-1})|
\le C_\zeta P^{2\zeta}
\sqrt{C_m(R)}\, 2^{j(1/2-q)}\|N_W\|_2 .
$$
La suma converge por $q>1/2$.

En la última malla empleamos integración por partes en cada celda. El error al comparar con la integral exacta es el opuesto de la suma de
$$
\int_{(a_0,b]}(N_{s-}-N_{a_0})\cdot dV_s.
$$
Su módulo en cada celda queda mayorado por el producto escalar de $L_{a_0,b}$ con el vector de supremos por coordenada de los módulos de $N_s-N_{a_0}$. Este último vector es $\mathcal F_b$-medible. Por (VariacionLocal), la desigualdad de Doob por coordenada y Cauchy–Schwarz sobre las celdas, el costo total en esperanza es a lo sumo
$$
C_\zeta P^{2\zeta}\sqrt{C_m(R)}\,\frac{\sqrt W}{R}\|N_W\|_2.
$$
Aquí $\sqrt W/R\le1$. Se concluye por la isometría de $N$, dualidad en segunda norma y elección de $4\zeta\le\epsilon$. La mejora por $\sqrt{C_m(R)}$ en cada estimación proviene de proyectar los incrementos o la variación **antes** de aplicar Cauchy–Schwarz.

## 4. Ganancias por recorridos largos

Para una marca de prueba en $i$ escribimos $Z'_z$ para el marcador con directo actualizado pero manteniendo nivel y máscara. Sea $d_{i,z}=-\sigma(Z'_z-Z_z)\ge0$ el recorrido en el levantamiento. Definimos la suma media de niveles
$$
A_i=\mathbb E_b\sum_{z=1}^m
   \frac{d_{i,z}}P \mathbf1_{\{3P/4<d_{i,z}\le P-R\}} .
$$
Con norma que integra en el directo y suma en los sitios se cumple
$$
\|u^K-A\|^2\le C m^2 P^{\nu-2}.
\tag{LargosLocal}
$$
En efecto aplicamos [vueltas.md](vueltas.md) §7 (DistanciaVuelta) con la potencia disponible, $t=P^{2-\nu}$, $H=P^\nu$. Dicha cota aproxima $u^K$ por todos los recorridos ponderados por $d_{i,z}/P$ y permite retirar los de longitud $\le3P/4$ al precio de (LargosLocal). Para los de longitud mayor que $P-R$ usamos [marcadores.md](marcadores.md) §8.1 (LocalContacto). Salvo un evento de probabilidad menor que toda potencia inversa de $P$, en los dos perfiles de la lista $h+b$ las oscilaciones corregidas a distancias $\le2R$ son $o(m)$ simultáneamente en el período, pues se puede usar pérdida de exponente menor que $\beta$. La diferencia de pendientes cuesta $2Rm/P=o(m)$ y el incremento por la marca es $o(m)$ por (MomN) de [multilineas.md](multilineas.md). Si $Z'_z\equiv i$, usando ese levantamiento de $i$, para $\sigma=-1$ el sitio $i-P+2R$ de la lista anterior ya alcanza el umbral. En efecto su valor es $h_{i+2R}+b_{i+2R}+m\ge z+m-o(m)$. Para $\sigma=1$ se usa $i+P-2R$. Si el marcador cambió, el nuevo necesariamente está en $i$ módulo $P$. Queda excluido el recorrido $>P-R$ en el acierto. En el fallo se usa $d_{i,z}/P\le 2+(1+\eta_i^+)/m$, por comparación con las copias del sitio en períodos sucesivos, y (MomN) a orden cuatro con Jensen y Cauchy–Schwarz. El costo tras sumar en niveles y sitios es menor que toda potencia inversa de $P$. Esto demuestra (LargosLocal).

Para $i,s$ elegimos un $a$ con $g_a(i-cs)=1$. El cambio de su esperanza al actualizar el directo en $i$ es no negativo para cada nivel y máscara antes de promediar, porque el marcador o permanece o se desplaza al sitio de la marca. Si el recorrido está en el intervalo de $A_i$, la posición anterior dista al menos $R$ de ese sitio en el ciclo. El cambio es entonces uno. Por tanto el módulo de la componente $a$ en (EnergiaLocal) es al menos $A_i/m$ en el directo anterior a la marca. Usando estacionariedad en cada tiempo determinista,
$$
(W/m^2)\|A\|^2\le C_\epsilon P^\epsilon C_m(R).
$$
Combinando con (LargosLocal) se sigue (MarcadorLocal).

**Qué falta.** La cota $C_m(R)\le1$ paga $P^{2\beta+\epsilon}R^{3\nu-2}$ en el segundo término de (MarcadorLocal), demasiado grande para mejorar la potencia. Incluso si se estima el número de niveles de un marcador en un arco de largo $R$ por la oscilación local, se paga $O_\epsilon(P^\epsilon R^\nu/m)$ en la probabilidad. Queda un costo $P^{\beta+O(\epsilon)}R^{3\nu-2}$. Se necesita una estimación adicional del sitio en que se logran esos niveles, bajo dos máscaras independientes dado el directo. No se ha deducido (ProximidadLocal).

