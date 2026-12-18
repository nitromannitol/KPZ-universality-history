# Un módulo de velocidad más fuerte que cualquier potencia del logaritmo

**Sin (CU).** Probamos (VelocidadIntermedia) de [ventanas](ventanas.md). En cada compacto de pendientes de $(-\infty,r_*)$ existen $d,C>0$ tales que
$$
      \boxed{\quad |v'(s+h)-v'(s)|\le
        C\exp\{-d\sqrt{\log(2+1/|h|)}\} \quad}
 \tag{ModuloEstirado}
$$
para las dos pendientes en el compacto, $h\ne0$. Trabajamos con toda la notación de [ventanas](ventanas.md), bajo el supuesto de fallo. Los precios se eligen antes de observar los relojes.

## 1. Control de toda la variación dentro de cada losa

Fijamos $0<\beta<1$, $\beta T\le L\le T$, $e=a$ o $b$ y $\xi=-1$ o $1$ respectivamente. Para todo $\mu>0$ fijo y suficientemente lejos en la sucesión, con probabilidad tendiente a uno al crecer $N$ hay un camino de $(0,0)$ a $(\lfloor eNL\rfloor,NL)$ con
$$
 Z\ge -2\sigma NL,\qquad
 \sum_{k=0}^{N-1}\sup_{0\le u\le L}
    |i(kL+u)-i(kL)-eu|\le\mu w NL .
 \tag{VariacionRelativa}
$$
El límite en $N$ es a parámetros fijos, incluso $w$ y $\sigma$. La primera condición sola se obtiene por (PuenteForma) en [cruces](cruces.md) y $0\le j-re-g(e)\le\sigma$.

Para un camino de esos extremos denotemos por $B_k$ el supremo del enunciado y $B'=\sum_k B_k/(wL)$. En los cortes elegimos los enteros $n_k$ más cercanos a $(i(kL)-ekL)/(wL)$, con $n_0=0$. Para $q\ge1$, las listas con $q-1\le B'/N<q$ tienen
$$
               \sum_{k=1}^N |n_k-n_{k-1}|\le(q+1)N .
$$
Son a lo sumo $[C(q+2)]^N$ por signos y composiciones débiles.

En una lista fija, en cada losa cortamos el camino al alcanzar un desvío máximo en módulo (se admite límite por un lado de una marca). Llamemos $d_1,d_2$ a los dos desplazamientos menos $e$ por sus duraciones. Así $|d_1|=B_k$ y para todo el camino la suma de los $d_i$ tiene módulo a lo sumo uno. Usamos el precio $z=r+\xi\theta$ de [ventanas §2](ventanas.md) en las piezas con $\xi d_i>0$, y $r$ en las restantes. Si $Y_k$ es la suma de los cuatro máximos positivos de (CajaRelativa) para los dos precios, todos restringidos a duraciones $0\le s\le L$ dentro de la losa $k$ por dominación, a tiempo inicial en la ventana de radio $wL$ del centro de la lista y a tiempo final en la ventana análoga del centro siguiente, entonces
$$
      Z\le\sum_k Y_k
          -\frac{\theta}{2}\left(\sum_k B_k-1\right)
          +o(1)\theta w NL .
 \tag{PartirExtremo}
$$
En efecto, al restar el término de precio la ganancia a descontar es $\theta\sum(\xi d_i)^+\ge\theta(\sum B_k-1)/2$, y el resto es (CostoExtremo). El prefijo usa el máximo de origen en ventana, con duración libre, y el sufijo el de llegada en ventana. Los dos extremos del corte variable no se enumeran. Esto evita un número de ensayos proporcional a una potencia de $1/w$.

Por Hölder se tiene $\mathbb E\exp(d_1'Y_k/(\sqrt A\,U))\le C_1 A$ con constantes absolutas respecto de $A$, y las variables $Y_k$ son independientes a lista fija en las losas disjuntas. Para cualquier $\mu>0$ fijo elegimos $A$ suficientemente grande según $\mu,\beta$. En una clase $q$ con $B'\ge\mu N$ y $Z\ge-2\sigma NL$, (PartirExtremo) exige
$$
      \sum_k Y_k\ge \tfrac14\beta A U N\max(\mu,q-1)
$$
para cada elemento suficientemente avanzado de la sucesión y $N$ suficientemente grande. Se usaron $\sigma T=o(U)$ y $\theta w T=A U$. El costo de la unión sobre las listas se acota por la suma en $q\ge1$ de
$$
 \left[C_2 A(q+2)
    \exp\{-d_2\beta\sqrt A\max(\mu,q-1)\}\right]^N .
$$
Elegido $A$ grande, los corchetes son menores que $1/2$ y sumables. El costo tiende a cero en $N$. Esto prueba (VariacionRelativa).


## 2. Trayectorias de los dos extremos

Para $\delta,\epsilon>0$ fijos, en cada tira de velocidad $e$ y radio $\delta wL$ hay, con probabilidad tendiente a uno en la sucesión, un camino de duración $L$ con $Z\ge-\epsilon U$ dentro de la tira. La cota es uniforme en $\beta T\le L\le T$ y el centro, sin requerir un evento simultáneo.

Si en una subsucesión el fallo costara al menos $p>0$, fijemos $0<\eta<\min(1,\delta/4)$. Usamos (Centros) de [velocidades §2](velocidades.md) para el camino de (VariacionRelativa) con paso transversal $\eta wL$. Recordamos que se mantiene el centro hasta que el desplazamiento desde él al inicio de una losa es mayor que el paso. Entonces se redondea al múltiplo más cercano. Los centros están medidos después de restar la velocidad $e$. Al cambiar, desde el cambio anterior se consumió al menos medio paso y se paga a lo sumo esa variación más un paso. Por ello en unidades del paso la variación total es $\le3\mu N/\eta$. Fuera de un conjunto de a lo sumo $\mu N/\eta$ losas el camino cabe en la tira de radio $2\eta wL$ de su centro. Las listas y los conjuntos de excepciones tienen costo logarítmico por losa a lo sumo $o_{\mu/\eta\downarrow0}(1)+o_{N\to\infty}(1)$ contando signos, composiciones y subconjuntos.

En una lista fija cada tira reducida falla a nivel $-\epsilon U$ con probabilidad al menos $p$ por traslación, ya que $(\delta-2\eta)wL>1$. Con fallo de probabilidad $\le e^{-d_p N}$ hay al menos $pN/2$ fallos de tira, por independencia. Para la cota superior de ganancias en una lista y conjunto fijos se usan los máximos positivos de las tiras reducidas, sustituidos en las excepciones por los máximos positivos de destino en la ventana de radio $\eta wL$ del centro siguiente y origen libre a duración exactamente $L$. Las prolongaciones exteriores sólo se usan para acotar las leyes marginales. Por (FinaRelativa) y (CajaRelativa) para $r$, el logaritmo del momento de parámetro $\lambda$ de la suma dividida por $U$ es a lo sumo $\lambda\epsilon pN/16$ eligiendo primero $\lambda>0$ pequeño fijo, después $\eta$ pequeña, luego $\mu$ pequeña respecto de $\eta$ y finalmente la sucesión avanzada. Se usa independencia por losas. Así la probabilidad de superar $\epsilon p N U/8$ es a lo sumo $e^{-\lambda\epsilon p N/16}$. Elegimos $\mu/\eta$ menor que $p/4$ y tan pequeño que se conservan ambas estimaciones tras la unión. De este modo la pérdida en al menos $pN/4$ losas ordinarias hace que el premio $Z$ sea a lo sumo $-\epsilon p N U/8$, incompatible con (VariacionRelativa) por $\sigma T=o(U)$.

## 3. Reducción del déficit

Para toda sucesión de (IntervaloT) se cumple
$$
                              F(T)=o(D(T)).
 \tag{DescuentoRelativo}
$$
Para verlo tomamos $\beta_0>0$ fijo, $t\in[\beta_0T,T]$, $m/t\in K$. Usamos la construcción de [concavidad §1](concavidad.md). A reserva de redondear una fila intermedia, se conectan los dos extremos por seis tramos de velocidades $c_0,a,c_0,c_0,b,c_0$. Cada pieza de velocidad $c_0$ dura $\alpha t$, con $\alpha$ pequeña fija. Las otras dos duraciones $L_a,L_b$ son determinadas por
$$
       L_a+L_b=(1-4\alpha)t,\qquad aL_a+bL_b=m-4\alpha c_0t .
$$
Por la elección de $K$, ambas son mayores que $\beta_0 T/8$ para $\alpha<1/16$. Por §2 en cada una hay una trayectoria dentro de radio $\delta wL_e$ con pérdida a lo sumo $\epsilon U$, con probabilidad tendiente a uno para $\delta,\epsilon$ fijos. Redondeamos la fila entre las dos piezas centrales. Cada una de las conexiones de duración $\alpha t$ tiene una punta fija. Con $\delta=\alpha/200$ basta (AbanicoD) como en [ventanas §2](ventanas.md), pues $\delta wt+1\le w\alpha t/100$. La pérdida total de las conexiones, salvo el fallo de acceso que tiende a cero, tiene cuarta norma $\le C\alpha^{1/2-\nu}U$. Tomando $\epsilon,\alpha$ arbitrariamente pequeños se obtiene convergencia a cero en probabilidad de la pérdida dividida por $U$, uniforme para esas duraciones y desplazamientos.

A $t=T$ dividimos $m$ en $k$ enteros $m_i$ que difieren a lo sumo en uno, con duraciones $t_i=T m_i/m$ y $k$ fijo. Para cada pieza independiente la pérdida positiva en unidades de $U$ converge a cero en probabilidad y tiene cuarta norma $\le (t_i/T)^{1/2-\nu}$. La cuarta potencia de la pérdida positiva total en esas unidades tiene entonces esperanza con límite superior $\le k^{-1+4\nu}$. En efecto en la expansión de la suma las potencias mixtas desaparecen por independencia e integrabilidad uniforme a órdenes menores de cuatro. En falta de algún acceso basta $O(T^4/U^4)$ por la probabilidad exponencialmente pequeña para $k$ fijo. Dejar crecer $k$ prueba (DescuentoRelativo).

## 4. La contradicción

En la ventana más chica $e^{-5B/8}\le\sigma\sqrt t\le e^{-3B/8}$ se tiene $F(t)\le2w^2$ eventualmente. Si no, elegimos $T\le t$ con $(T/t)^\nu F(T)\ge D(t)/2>w^2$. Por $F(T)\le C B$ resulta $\log(t/T)=O(\log B+\log(1/w))=o(B)$, de modo que $T$ sigue en (IntervaloT). Pero $(T/t)^\nu D(T)\le D(t)$, contradicción con §3.

Por [concavidad §2](concavidad.md), a cada duración de la ventana más chica y $m/t\in K$,
$$
        \mathbb E|h_0(t)-h_{-m}(0)+rm-jt|\le C w^2\sqrt t.
$$
En efecto la variable es centrada, su parte negativa se paga por la pérdida desde $-m$ y en falta de acceso por $O(te^{-d t})$ en media por independencia de la entrada. Fijamos $\sigma\sqrt{t_0}=e^{-B/2}$, $n=\lfloor c_0t_0\rfloor$, $t_1=4n/w$. A tiempo $t_1$ tomamos $m=\lfloor(c_0-w/8)t_1\rfloor$ y $m+n$. Ambos desplazamientos tienen razones en $K$ y ambas duraciones pertenecen a la ventana más chica por $\log(1/w)=o(B)$. Restando con destino común se obtiene $\mathbb E|S_n-rn|\le C w^2\sqrt{t_1}$. A tiempo $t_0$ y desplazamiento $n$ se deduce
$$
                    \mathbb E|J_0(t_0)-jt_0|\le C w^{3/2}\sqrt{t_0} .
$$
Esto contradice [RuidoTemporal](limite_colas.md), uniforme en las tasas involucradas y con $w\to0$. Queda probado (ModuloEstirado).

