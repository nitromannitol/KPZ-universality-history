# Dos máximos con un mismo ruido en tiempos menores que el crítico

**Resultado parcial bajo (CU).** Damos una condición equivalente a la potencia $p$ de presión, $2<p\le3$, usando la covariación de dos martingalas en un único intervalo de tiempo y sin eventos de selección en el observable. Si falla esa potencia, el producto cruzado alcanza una fracción positiva de la semisuma de cuadrados en ciertas escalas estrictamente anteriores al tiempo $N^{2p/(p+1)}$. Para $p=3$ basta excluir ese comportamiento cuando $T=o(N^{3/2})$. La prueba adapta [multilineas.md](multilineas.md) §§19–20 a los récords de presión, donde las constantes de las cotas a potencia $p$ pueden divergir. No se demuestra aquí que la covariación sea suficientemente pequeña.

## 1. Experimento y enunciado

Sea $r$ la pendiente, con $\eta_i=h_{i-1}-h_i$. Tomamos un perfil ordinario estacionario $h$ de período $2N$, $h_{i+2N}=h_i-2Nr$, y un perfil estacionario reflejado independiente $a$ de período $N$, $a_{i+N}=a_i+Nr$. Se usan leyes de gradientes cíclicamente invariantes, con momentos finitos de todos los órdenes a período fijo, como en [multilineas.md](multilineas.md) §1. Sirve cualquier elección fija de esas leyes para cada período y pendiente. Los resultados son uniformes en la elección. Se ancla cada perfil una vez. Ponemos
$$
b_i=\max(a_i,a_{i+1}),\qquad h^1_i=h_i,\qquad h^2_i=h_{i+N}+Nr.
$$
Ambas entradas directas tienen la misma ley de gradientes. Conservan su dependencia exacta.

Para $I=[-N/8,N/8]\cap\mathbb Z$, la máscara $w(0)$ vale $b_i$ en $I$ y $-\infty$ en los otros residuos de período $2N$, con torsión $+2Nr$. Evoluciona durante $T$ mediante $2N$ relojes independientes de tasa uno, independientes de las entradas. Una marca en $i$ aumenta $w_i$ en uno y reemplaza $w_{i-1}$ por $\max(w_{i-1},1+w_i)$ con el valor anterior de $w_i$. Esta evolución se comparte entre las dos pruebas. Para $F(x,w)=\max_{1\le i\le 2N}(x_i+w_i)$ y $0\le u\le T$, definimos
$$
g_i^d(u)=\mathbb E_{\rm nuevo}
\big[1+\max(x_i,x_{i-1})+w_i(u)-F(x,w(u))\big]^+,
\qquad d=1,2 .
$$
La parte positiva precede a la esperanza y $x$ se obtiene por evolución directa nueva de duración $T-u$ desde $h^d$. Si $w_i(u)=-\infty$ el valor es cero. Escribimos
$$
\begin{aligned}
\mathcal C(N,r,T)
 &=\frac3T\int_{T/3}^{2T/3}\mathbb E\sum_{i=1}^{2N}g_i^1(u)g_i^2(u)\,du,\\
\mathcal S(N,r,T)
 &=\frac3T\int_{T/3}^{2T/3}\mathbb E\sum_{i=1}^{2N}
 \frac{g_i^1(u)^2+g_i^2(u)^2}{2}\,du .
\end{aligned}
\tag{Prueba}
$$
Se tiene $0\le\mathcal C\le\mathcal S$. Al multiplicar por $T/3$ obtenemos la esperanza del producto de los incrementos de las martingalas de Doob de $F(h^d,w(T))$ en el tercio central y la semisuma de sus segundos momentos. En efecto por [multilineas.md](multilineas.md) §18.2 las martingalas son $\mathbb E_{\rm nuevo}F(x,w(u))$ y sus saltos son $g_i^d(u-)$ en las mismas épocas. La fórmula sigue por polarización y compensación, condicionando primero en las entradas. En particular
$$
\frac T3\mathcal C\le
\mathbb E\operatorname{Cov}
\big(F(X^1(T),w(0)),F(X^2(T),w(0))\mid h,a\big).
\tag{Cov}
$$
Aquí $X^1,X^2$ parten de $h^1,h^2$ y usan los **mismos** relojes directos. La covarianza es el corchete sobre todo el intervalo, por trasponer las marcas en orden inverso. La desigualdad usa la no negatividad de cada producto. En cambio, en la definición de $g_i^1g_i^2$ se multiplican dos promedios sobre evoluciones directas nuevas, lo que equivale a usar dos futuros directos independientes dada la máscara hasta $u$.

**Teorema.** Sea $2<p\le3$. Si falla $\Delta_b(r)=O(b^p)$ en un compacto interior, hay un compacto interior ampliado, constantes $0<c_*<C_*<\infty$ y una sucesión de experimentos con pendientes en ese compacto, $N\to\infty$ y
$$
N^{4/3}\le T=o(N^{2p/(p+1)})
$$
tales que
$$
\boxed{\displaystyle
c_*\,\frac{N^4}{T^3}\le\mathcal C(N,r,T)
\le\mathcal S(N,r,T)\le C_*\,\frac{N^4}{T^3}.}
\tag{Cruce}
$$
Se pueden pedir $N$ diádico, $Nr$ entero y las alturas enteras.

En particular basta demostrar $\mathcal C/\mathcal S\to0$ en las sucesiones de esa ventana que cumplen $0<\liminf T^3\mathcal S/N^4\le\limsup T^3\mathcal S/N^4<\infty$. Para $p=3$, poniendo $H_N=N^2/T$, la condición $T=o(N^{3/2})$ es exactamente $H_N^2/N\to\infty$. No se pide esa disminución del cociente cuando $H_N^2$ es comparable con $N$.

De hecho, bajo (CU), la condición
$$
\frac{T^3}{N^4}\mathcal C(N,r,T)\longrightarrow0
\quad\text{en toda sucesión de la ventana anterior, localmente en }r
\tag{Pequeno}
$$
es equivalente a la cota de presión a potencia $p$ en todo compacto interior. Para la necesidad, bajo esa cota, [multilineas.md](multilineas.md) §18.2 (CorMascara) da $\mathcal S\le C T^{2/p-1}$, luego $T^3\mathcal S/N^4\le C(T/N^{2p/(p+1)})^{2+2/p}$. La suficiencia se sigue de (Cruce). Para $p=3$ serían suficientes, por separado, $\mathcal C\le C N^{-1/2}$ o la cota $C N$ para el lado derecho de (Cov) en esa ventana. En ambos casos (Pequeno) es inmediato. Por (Anillo) y el regreso a (Objetivo) de [multilineas.md](multilineas.md) §4, la potencia tres implica la conclusión de [I] para el primer desacuerdo.

## 2. Elegir dos períodos con una diferencia de velocidades grande

Utilizamos [multilineas.md](multilineas.md) §§2–4. Ante el fallo tomamos $2<p_-<p_0<p$ con cota de presión a potencia $p_0$ en el compacto ampliado por [G] (Pol), y los récords (R) de pendiente $\rho$, amplitud $H$, tiempo $t=H^p/m$ y ancho $R=\sqrt{tH}$. Se cumplen
$$
m\longrightarrow\infty,\qquad cH^{p_0}\le t\le H^p,\qquad
H=o(\sqrt t),\qquad D_{\tau t}(\rho)\ge c_1 H
$$
para $\tau,c_1>0$ fijos por (SesN). La cota (R) está disponible hasta distancia $d_0/10^9$ de $\rho$, con $d_0\gtrsim H^{-1/10^8}$. La letra $m$ se reserva para el coeficiente del récord.

Fijamos $\eta>0$ pequeña y $N_0=\lfloor\eta R\rfloor$. Por (OscN), (Fin), (Clon) y (SesN), como en la contradicción de §4 de esa nota,
$$
v(\rho)-v_{N_0}(\rho)\ge c_2 H/t
$$
con $c_2>0$ fijo. Para truncar el telescopio necesitamos la otra desigualdad con una constante pequeña a un múltiplo grande del ancho. Extenderemos la escala del récord a $w\le A t$, con $A>1$ fijo arbitrario, usando
$$
B_w=\min\big\{\sqrt w,\ H\max((w/t)^{1/p},(w/t)^{1/p_-})\big\},
\qquad R_w=\sqrt{wB_w}.
\tag{Escala}
$$
Hasta $t$ es exactamente la escala de (Ban). Para $w\le u$ siguen valiendo
$$
(w/u)^{1/2}\le B_w/B_u\le(w/u)^{1/p},\qquad
(w/u)^{3/4}\le R_w/R_u\le(w/u)^{2/3}
$$
por las potencias de las funciones en el mínimo y el máximo.

**Uniformidad de los puentes.** Justificamos de una vez los usos de (P), (VenN) y (Ban) para duraciones entre $t^{1/16}/2$ y $A t$, admitiendo los subtramos de su prueba hasta duraciones $w\ge t^{1/32}/2$. En la rama $B_w=\sqrt w$ basta la cota cuadrática usada en (P). En la otra rama, para $b_*=\vartheta/B_w$, $0<\vartheta<1$ fijo pequeño, se toma como en (P)
$$
M_*=2m b_*^{p-3}\max\{1,(1/(H b_*))^{p-p_-}\}.
$$
Por (R), $\Delta_a(s)\le M_*a^3$ para $b_*\le a\le a_0$, y
$$
w M_* b_*^3
=2(w/t)\max\{(\vartheta H/B_w)^p,
             (\vartheta H/B_w)^{p_-}\}
\le2\vartheta^{p_-}.
$$
También $w\Delta_{1/B_w}(s)\le C$. Las pendientes usadas abajo se apartan inicialmente en $O(t^{-3/16})$ de $\rho$ y en el ajuste de un puente de duración $w$ se admite además una perturbación $O(R_w/w)=O(w^{-1/4})$ con constante fija. Los desplazamientos internos de la prueba de (Ban) son de orden a lo sumo $w^{-1/12}$ a la duración correspondiente. Todo ello, incluyendo los márgenes de orden $w^{-1/1000}$ de [F] (Pu), es $o(d_0)$ porque $w\ge t^{1/32}/2$. Así la verificación de (P) en la nota citada es uniforme. Las pruebas de (VenN) y (Ban) usan sólo esas estimaciones y los cocientes de escalas. En particular conservan sus constantes al fijar $A$ y avanzar lo suficiente en el récord. El error de (Ban) se toma en cualquier norma fija, por el argumento de §7 de esa nota con momentos de orden doble y la probabilidad de fallo del nivel anterior. Se admite cualquier tolerancia fija $C_0 R_w$ en el desplazamiento, ajustando la pendiente por (CU) como en §12, con costo $O_{C_0}(R_w^2/w)$.

En duración $A t$ tenemos eventualmente $B_{A t}=H A^{1/p_-}$. Si $P\ge K R_{A t}$, la prueba de la primera parte de [multilineas.md](multilineas.md) §4 por (Ban) desde la recta da
$$
0\le v(\rho)-v_P(\rho)\le C A^{1/p_{-}-1}H/t .
$$
La constante es independiente de $A$ fijo por lo anterior. Elegimos $A$ para que el coeficiente sea menor que $c_2/2$ y luego $L$ fijo grande para que $2^L N_0\ge K R_{A t}$. Por el telescopio de $L$ diferencias, algún $N=2^l N_0$, $0\le l<L$, satisface
$$
c_3 R\le N\le C_3 R,\qquad
v_{2N}(\rho)-v_N(\rho)\ge c_4 H/t .
\tag{Elegir}
$$
Todos los parámetros son independientes del índice del récord. No es necesario redondear $\rho$ a una pendiente de torsión entera.

**Restricción opcional a enteros.** También podemos empezar con un diádico $N_0$ entre $\eta R/2$ y $\eta R$. En (OscN) se fija $u=t(\eta/(4K))^{2p/(p+1)}$ y se cubre el anillo con a lo sumo $4K+3$ ventanas, como en [objetivo.md](objetivo.md) §3.2. Tras elegir $N$ por (Elegir) se redondea $\rho$ a un múltiplo $r$ de $1/N$. El cambio en la diferencia de velocidades es a lo sumo $2/N$ por la misma subsección, despreciable frente a $H/t$ porque
$$
\frac{t}{NH}=O(\sqrt{t/H^3})=O(\sqrt{H^{p-3}/m})\longrightarrow0 .
$$
La perturbación $O(1/N)$ cabe holgadamente en el margen de pendientes de los puentes de este apartado. Se admiten leyes ordinarias con alturas enteras, por la construcción estacionaria de [objetivo.md](objetivo.md) §3.2.

## 3. Control de todos los subintervalos y de las entradas

En adelante $r=\rho$ o su redondeo anterior y $N$ es el de (Elegir). Elegimos $\kappa>0$ pequeña fija con $K R_{\kappa t}\le c_3R$ eventualmente, y ponemos $T_0=\kappa t$, $T_j=T_0 2^{-j}$. Sea $M$ el primer índice con $T_M\le t^{15/16}$. Así $2^M\asymp t^{1/16}$ y $T_M>t^{15/16}/2$. En esta sección las constantes pueden depender de $\kappa,c_3,C_3$.

Para $P=N,2N$ y duración $s\in[t^{1/4},T_0]$, en una ventana de ancho $R_s$ son válidas las siguientes cotas de orden $B_s$ en toda norma fija.

* Para el exceso positivo sobre $s v(r')$ del premio inclinado máximo hacia la ventana, a pendiente $r'=r+O(t^{-3/16})$, se usa (Clon) para funciones crecientes y (VenN). En el sistema traspuesto aplicaremos esta comparación al máximo global sobre todos los destinos, tras invertir la losa y luego cubrir por ventanas los destinos directos.
* Para la cota inferior en $r$ se fija un origen opuesto al centro de la ventana en $\lfloor s v'(r)\rfloor$ avances. Se controla simultáneamente el déficit de los mejores premios inclinados desde ese origen hacia cada destino de la ventana, salvo error de probabilidad $\le C_D s^{-D}$ para cada $D$. Valen ambas orientaciones.

Para el segundo punto se usa el árbol de (SimN) de [multilineas.md](multilineas.md) §12.2 con duraciones $u_j=s2^{-j}$ hasta el último nivel con $u_j\ge s^{1/4}$. En las aristas la tolerancia de desplazamiento es $O(R_s2^{-j}+1)=O(R_{u_j})$ y se aplica (Ban) porque $u_j\ge t^{1/16}$ y $P\ge K R_{u_j}$. Los errores de acceso son sumables a toda potencia inversa de $s$. El máximo de los costos en el nivel $j$ tiene norma de orden $q>p$ acotada por $C_q2^{j/q}B_{u_j}\le C_q B_s 2^{j(1/q-1/p)}$. En el tramo final se usa acceso por la cadena más rápida, salvo error exponencial en $s^{1/4}$ por destino, y costo $O(s^{1/4})=O(B_s)$ pues $B_s\ge s^{1/p}$. El mismo argumento admite un ancho $C_0 R_s$ con constante fija.

**Control simultáneo.** Sean $c=v'(r)$,
$$
r_j=a N2^{-j/8},\quad e_j=\epsilon H2^{-j/(2p)},\quad
D_j=r_j^2/T_j,\quad b_j=\epsilon H2^{j/4},
$$
con $\sum_{j\ge0}r_j<N/100$ y $\epsilon>0$ suficientemente pequeña. Se tiene $D_j\asymp H2^{3j/4}$. En una losa de duración $T_j$, salvo probabilidad $\le C_D 2^{-Dj}$ para todo $D$, en cada subintervalo de duración $w$ se cumplen las dos condiciones de [multilineas.md](multilineas.md) §19.1. El premio inclinado de todo camino es $\le wv(r)+e_j$, y hacia cada destino hay uno de premio $\ge wv(r)-e_j$. Si en algún tramo de duración $l$ la cantidad $n$ de avances satisface $|n-cl|>r_j$, el premio de todo el camino es $\le wv(r)+3e_j-d D_j$ con $d>0$ fijo.

En detalle, se usan las celdas diádicas de longitudes $s=T_j 2^{-b}\ge t^{1/4}$ y los umbrales $\epsilon_1H2^{-(j+b)/(2p)}$ con $\epsilon_1$ suficientemente pequeña. Se piden cotas superiores en $r,r\pm c_0 r_j/T_j$ e inferiores en $r$. El desplazamiento de pendiente es $O(t^{-1/4}2^{7M/8})=O(t^{-3/16})$. El número de ventanas es $O(1+N/R_s)=O(2^{3(j+b)/4})$, y la razón del umbral a $B_s$ es al menos $c_{\epsilon_1}2^{(j+b)/(2p)}$. Con momentos suficientemente altos se pagan las ventanas y las $2^b$ celdas, sumando en $b$. Todo subintervalo se descompone en a lo sumo dos celdas completas por nivel y dos restos de longitud $O(t^{1/4})=o(e_M)$, pues $H\ge t^{1/p}$. En los restos se prolongan verticalmente los caminos hasta completar la celda para la cota superior, y se usan tramos verticales para la inferior. Los términos de error de las celdas suman series geométricas. Usar la pendiente desplazada en el tramo con desviación da la pérdida $c_0D_j-Cc_0^2D_j$ por (CU), positiva para $c_0$ pequeño. Como en §19.1 se asigna una marca en un corte a sólo uno de los dos tramos. Se pueden definir los eventos mediante los controles finitos de las celdas, que implican las cotas simultáneas. No intervienen variables auxiliares de la prueba de existencia de los puentes en los eventos así definidos.

**Rango.** Definimos la oscilación corregida como la de $h_i+ri$ o $b_i-ri$, según la orientación. En la ley ordinaria de período $P=N,2N$ se cumple
$$
\|\operatorname{osc}(h_i+ri)\|_q+\|\operatorname{osc}(b_i-ri)\|_q
\le C_q H
\tag{Rango}
$$
para cualquier orden fijo. Basta el caso directo por reflexión y máximo de dos desplazamientos. Se repite [multilineas.md](multilineas.md) §16.1 en duración $T_0$, con $R_{T_0}\asymp N$ y $B_{T_0}\asymp H$. Desde un ganador del perfil corregido inicial se alcanzan todos los destinos en una ventana de radio $P=O(R_{T_0})$ con el déficit simultáneo ya probado, fuera de una excepción de probabilidad condicional $O_D(t^{-D})$. La cota superior se obtiene desde la recta más el máximo inicial en $O(1)$ ventanas. En el fallo basta la oscilación inicial más $(1+r^+)$ veces el número de marcas, de media $PT_0$. El término de la oscilación inicial se absorbe por estacionariedad y la probabilidad condicional del fallo, y el de las marcas por Cauchy–Schwarz con $D$ suficientemente grande. Esto prueba (Rango).

**Corchete uniforme en los tiempos usados.** Para la prueba de §1 con duración $T_k$ y cualquier máscara de entrada independiente del perfil directo, el error de predecir $Y=F(X^d(T_k),w(0))$ por $F(h^d,w(0))+T_k v(r)$ tiene norma $q$ a lo sumo $C_q H$. En efecto se paga la oscilación inicial de (Rango) y las desviaciones de los premios desde la recta hacia todos los destinos. Esas desviaciones cuestan $C_q H$ uniformemente en $k$. Se deduce del control simultáneo para $j=0$ aplicado a una losa de duración $T_0$ que contiene la usada, repitiendo la unión con umbrales $z H2^{-b/(2p)}$, $z\ge1$. Las excepciones de acceso superpolinómicas se pagan por separado, usando para el déficit el camino vertical y la cota $T_0v(r)$, o directamente usando las cotas de las ventanas a duración $T_k$ con $O(2^{3k/4})$ ventanas y momento auxiliar $Q> \max(q,3p/4)$. En esta última verificación $2^{3k/(4Q)}B_{T_k}\le C H$ y la pérdida por acceso en la unión cuesta a lo sumo $C_D T_0(t^{-D})^{1/q}$ tras aumentar el orden inicial.

Por la isometría de §1 para una prueba, en particular
$$
\mathcal S(N,r,T_k)\le C H^2/T_k.
\tag{Cuadrado}
$$
El precio de usar una norma de orden $H$ en vez de $B_{T_k}$ será absorbido por la probabilidad del fallo anterior.

## 4. Un mayorante en cada tiempo sin selección de sucesos

En el experimento de (Prueba) y para $z\in\mathbb R$, sea
$$
\psi_i^d(u,z)=\mathbb P_{\rm nuevo}
\{F(x,w(u))\le z<1+\max(x_i,x_{i-1})+w_i(u)\}.
$$
Para $T=T_k$, permitimos un indicador $D_*$ de la información inicial, que incluye las entradas y puede incluir sus pasados. Los relojes posteriores de $w$ son independientes de toda esa información. Denotemos
$$
\mathcal R_k^{D_*}(l)=\frac3{T_k}\int_{T_k/3}^{2T_k/3}
\mathbb E\left[\mathbf1_{D_*}\sum_i\int_{\mathbb R}
\psi_i^1(u,z)\psi_i^2(u,z-l)\,dz\right]du,
\qquad
\mathcal R_k=\mathcal R_k^{\Omega}.
$$
Por (UmbralN) de [multilineas.md](multilineas.md) §20 y la cota del predictor de §3 se tiene
$$
0\le\mathcal R_k^{D_*}(0)\le
C\frac H{T_k}\mathbb P(D_*)^{1/2}.
\tag{Fallo}
$$
En efecto, al acotar el producto por la semisuma de cuadrados y ampliar el tiempo a todo el intervalo aparece en cada rama la mitad de $\mathbb E[\mathbf1_{D_*}|Y-Y'|]$, para dos copias independientes dada la información inicial. Se usa Cauchy–Schwarz con el error del mismo predictor en ambas copias, en la ley sin condicionar. No se requiere independencia del indicador respecto de las entradas.

Para la versión sin indicador,
$$
\int_{\mathbb R}\mathcal R_k(l)\,dl=\mathcal C(N,r,T_k),
\qquad
|2\mathcal R_k(0)-\mathcal R_k(l)-\mathcal R_k(-l)|
\le C |l|/T_k .
$$
La primera identidad es Tonelli. La segunda se obtiene pasando una diferencia a cada factor en la integral en $z$ y aplicando la segunda línea de (UmbralN). En efecto la integral del cuadrado de la diferencia trasladada de los dos indicadores terminales se reduce a una diferencia simétrica de longitud $\le2|l|$. Al integrar en $0\le l\le L$ y optimizar $L$ como en (AreaPico), obtenemos
$$
\mathcal R_k(0)\le C \sqrt{\mathcal C(N,r,T_k)/T_k}.
\tag{SinFallo}
$$
En la aplicación, para índices pequeños se elimina completamente el indicador usando $\mathcal R_k^{D_*}\le\mathcal R_k$. Para los demás se emplea (Fallo).

## 5. Acoplamiento y selección de un índice acotado

Trabajamos con las ventanas $J=[-N/16,N/16]$, $I$ de §1, $A=[-N/4,N/4]$ y $B=A+N$ intersectadas con los enteros y proyectadas al período $2N$. Con $q_i=1+\max(h_i,h_{i-1})+b_i$, $M_F=\max_{i\in F}(h_i+b_i)$, escribimos
$$
Q_J(0)=\sum_{i\in J}[\min(q_i,q_{i+N})-\max(M_A,M_B)]^+ .
$$
Por (Doble) de [objetivo.md](objetivo.md) §3, el máximo completo recorta más cada sumando, y la simetría cíclica da
$$
\mathbb E Q_J(0)\ge (|J|/N)(v_{2N}-v_N)\ge c_5 H/t .
\tag{Minimo}
$$

Precisamos el acoplamiento de [multilineas.md](multilineas.md) §§19.2–19.4 para que el producto sea el de (Prueba). Se usan las historias ordinarias directas y reflejadas independientes, hasta tiempo cero. Para cada $\theta\in[1/3,2/3]$ fijamos
$$
u_j=\theta T_j,\quad s_j=(1-\theta)T_j,\qquad
u_{M+1}=s_{M+1}=0 .
$$
Los tramos reales de índice $j$ son $[-s_j,-s_{j+1}]$ y $[-u_j,-u_{j+1}]$. En el extremo posterior los centros respectivos son
$$
o_j^h=-\lfloor cT_{j+1}\rfloor+\lfloor c u_{j+1}\rfloor,
\qquad o_j^b=\lfloor c u_{j+1}\rfloor
$$
para $j<M$, y ambos cero al final. Hacia atrás se mueven con velocidades $-c,c$, respectivamente. Se usan los sectores semiabiertos de $N$ sitios centrados en ellos y sus opuestos a distancia $N$. Los centros están a distancia menor que dos de los correspondientes sin redondear.

En el lado directo se forman dos familias de período $2N$ copiando los relojes originales en los sectores respectivos y completando fuera mediante dos familias auxiliares independientes. Son independientes entre sí por el recorte determinista disjunto de las marcas originales. En el reflejado se forma **una** familia de período $2N$ copiando en el sector principal los relojes de período $N$ originales y completando fuera con una familia auxiliar independiente. Para la segunda máscara se traslada esta familia completa por $N$. Por periodicidad copia el mismo sistema original en el sector opuesto. Cada familia montada tiene la ley requerida para su propio período. Los dos lados son independientes. Esta elección de las máscaras conserva los argumentos de §19 de la nota citada, que sólo necesitan la ley marginal de cada máscara y la independencia de las réplicas directas dadas las entradas y los relojes reflejados.

Sea $E_j$ el fallo de los controles simultáneos de §3 en una losa de duración **completa** $T_j$ hacia atrás desde el extremo posterior de cada tramo real, para los sistemas originales y los montados. Se prolongan las reglas de sector del propio tramo usando las mismas familias, sin consultar las reglas de los otros tramos. Se incluye también el fallo de la cota $b_j$ para la oscilación corregida de cada perfil ordinario al comienzo de la losa ampliada correspondiente. Por §3 y (Rango),
$$
\mathbb P(E_j)\le C_D 2^{-Dj}\quad(D>0).
$$
Si hay éxito, en el comienzo del tramo real la oscilación de la entrada ordinaria es $\le b_j+2e_j$ por las cotas simultáneas. Para $k\ge1$, $E_{k-1}$ es medible en el producto de las historias hasta $-s_k$ y $-u_k$, con las auxiliares de cada lado sólo hasta el tiempo de corte respectivo. Se pone $E_{-1}=\Omega$.

**Ley usada para cada $k$.** Tras rotar ambas entradas por $l=\lfloor c u_k\rfloor$, la ley de
$$
\big(\mathbf1_{E_{k-1}},(h_{i+l}(-s_k))_i,(b_{i+l}(-u_k))_i\big)
$$
módulo constantes no depende de $\theta$. Se trasladan por separado los dos extremos posteriores a tiempo cero y se rotan también todas las familias por $l$. Por estacionariedad y simetría cíclica persiste la ley de los pasados. Los centros de las losas ampliadas del fallo pasan a $-\lfloor cT_k\rfloor$ y cero, y las duraciones a ambos lados son $T_{k-1}$, sin referencia al inicio real del tramo. Para $k=0$ basta la estacionariedad. La ley de los perfiles sin indicador es siempre la de §1. La rotación y el anclaje se hacen una sola vez por perfil, manteniendo la constante relativa entre las ramas. Se usarán las leyes conjuntas con el indicador sólo en (Fallo).

Particionamos por $E_M$ y por $D_k=E_{k-1}\cap\bigcap_{j=k}^M E_j^c$, $0\le k\le M$. Para cada $k$ se definen en todo el espacio las dos réplicas directas desde la entrada común $h(-s_k)$ y las máscaras desde $b(-u_k)$ restringido a $I+l$ y $I+N+l$, respectivamente, con valor $-\infty$ en los otros residuos. Se emplean en cada tramo $j\ge k$ los relojes montados de ese tramo. Las máscaras satisfacen exactamente $w^2_{i+N}=w^1_i+Nr$ durante toda la evolución.

En $D_k$ vale la comparación de tubos de §19.3 de la nota citada. En efecto $dD_j$ para $j\ge k$ domina $10(b_k+2e_k+\sum_{j\ge k}e_j)$ eligiendo $\epsilon$ pequeña. Los caminos que se desvían en algún subtramo pagan ese costo frente al centrado, salvo $3\sum e_j$. Hacia cada destino de un perfil completo existe un camino con pérdida a lo sumo $\sum e_j$ por concatenación. Los óptimos completos sólo usan los tubos de radio $\sum r_j<N/100$ desde sus destinos. Por ello, en $A,B$ y sus predecesores coinciden los valores directos con los de la réplica correspondiente. Las máscaras coinciden en $J,J+N$ con los completos por $N/16+N/100+2<N/8$, y no los superan en $A,B$. Fuera de $A$ o de $B$, respectivamente, todo camino de la máscara necesariamente se desvió, por $N/8+N/100+2<N/4$. La pérdida domina también la oscilación corregida final de la réplica directa, a lo sumo $b_k+2e_k+2\sum e_j$. Por tanto el máximo sobre todos los residuos en cada prueba no supera $M_A$ o $M_B$ respectivamente. En los sitios comparados se conserva el candidato y aumenta por inclusión su intervalo de contacto.

Así, en cada $D_k$ la suma de longitudes de intersección de esos intervalos en las réplicas domina $Q_J(0)$. Quitamos los éxitos posteriores antes de promediar. Dados los pasados respectivos y los relojes de las máscaras, las réplicas directas son independientes. Se promedian sus intervalos mediante $\psi^1,\psi^2$ y se amplía la suma a los $2N$ sitios. Giramos ambas entradas por $l$ y además reescribimos la segunda rama en coordenadas del primer sector. En esta última, $h_{i+N}$ se reemplaza por $h_{i+N}+Nr$ y $w^2_{i+N}$ por $w^2_{i+N}-Nr=w_i^1$, conservando cada intervalo. Queda el experimento de (Prueba) con la única máscara compartida e indicador $E_{k-1}$ en la ley inicial descrita. Por (MomN) e intersección de longitud a lo sumo $1+\eta_i^+$ en el perfil directo original, el término de $E_M$ cuesta $C N\mathbb P(E_M)^{1/2}=o(H/t)$, pues $2^M\asymp t^{1/16}$.

La desigualdad así obtenida vale para cada $\theta$ fijo. Se integra el mayorante escrito con las leyes iniciales fijas en $k$, usando $u=\theta T_k$ y normalizando por tres. Los integrandos son medibles por la construcción con una cantidad finita de épocas en un horizonte acotado. No hace falta una selección simultánea de los $D_k$ en $\theta$. Por (Minimo) resulta
$$
c_5 H/t\le\sum_{k=0}^M \mathcal R_k^{E_{k-1}}(0)+o(H/t).
$$
Por (Fallo), los términos de $k>K_0$ suman a lo sumo
$$
C_D(H/t)\sum_{k>K_0}2^k 2^{-D(k-1)/2}.
$$
Fijamos $D>2$ y luego $K_0$ grande fijo para que el coeficiente sea inferior a $c_5/4$. Entre los restantes hay algún $0\le k\le K_0$ con $\mathcal R_k(0)\ge c_6 H/t$, ya sin indicador. Aplicando (SinFallo) y (Cuadrado) a este $k$ obtenemos
$$
c_7 H^2/t\le\mathcal C(N,r,T_k)
\le\mathcal S(N,r,T_k)\le C_7 H^2/t
$$
porque $T_k\asymp t$. Finalmente $N\asymp\sqrt{tH}$ implica $N^4/T_k^3\asymp H^2/t$,
$$
\frac{T_k}{N^{4/3}}\asymp (t/H^2)^{1/3}\longrightarrow\infty,
\qquad
\frac{T_k}{N^{2p/(p+1)}}\asymp (t/H^p)^{1/(p+1)}
=m^{-1/(p+1)}\longrightarrow0.
$$
Esto prueba (Cruce).

## 6. Una versión en probabilidad, sin martingalas en el criterio

Sea $V_{12}(h,a)$ la covarianza condicional del lado derecho de (Cov), antes de la esperanza exterior. Sean $V_{11},V_{22}$ las respectivas varianzas condicionales. Se tiene $0\le V_{12}\le (V_{11}+V_{22})/2$ casi seguramente, por la isometría con los mismos relojes y los saltos no negativos. Si falla la potencia $p$, en la misma sucesión de (Cruce) y con $H_N=N^2/T\asymp H$, existen $\delta>0$ y $L<\infty$ fijos tales que
$$
\boxed{\displaystyle
\mathbb P\{\delta H_N^2\le V_{12}\le (V_{11}+V_{22})/2\le L H_N^2\}\ge\delta .}
\tag{CovGrande}
$$
La probabilidad es sobre las entradas ordinarias independientes $h,a$. En efecto por (Cruce) y (Cov) tenemos $\mathbb E V_{12}\ge c H_N^2$. La cota del predictor en §3 a orden cuatro y Jensen condicional dan $\mathbb E V_{dd}^2\le C H_N^4$, $d=1,2$. Por Cauchy–Schwarz al restringir a $V_{12}\ge c H_N^2/2$ resulta una probabilidad positiva uniforme, y Markov permite quitar el exceso de la semisuma eligiendo $L$ grande.

En sentido inverso, si se tiene la potencia $p$, (CorMascara) da $\mathbb E V_{dd}\le C T^{2/p}=o(H_N^2)$ en la ventana de §1. Por tanto también es equivalente a la potencia $p$ exigir $V_{12}/H_N^2\to0$ en probabilidad en esa ventana, localmente en la pendiente. Para la suficiencia alcanza la convergencia restringida a $V_{11}+V_{22}\le L H_N^2$ para cada $L$ fijo, entendida como convergencia en probabilidad del producto por el indicador, sin condicionar. La equivalencia utiliza la selección anterior y no supone integrabilidad uniforme de la covarianza reescalada fuera de los récords.

**Obstáculo que queda.** La coincidencia de las dos máscaras es compatible con todo el acoplamiento. Al usar el mismo ruido, el criterio sólo pide una ganancia en el producto cruzado donde la semisuma está en la escala indicada. Incluso bajo una hipótesis de independencia de las dos entradas directas, el condicionamiento en el ruido compartido dejaría un producto de promedios dependientes de la misma máscara. La eliminación de esa contribución, o una cota independiente en (Cov), sigue abierta.
