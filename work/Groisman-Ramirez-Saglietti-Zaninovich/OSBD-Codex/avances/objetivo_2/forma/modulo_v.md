# Un módulo logarítmico para la velocidad característica

**Teorema, sin (CU).** Para cada compacto $K_0\subset(-\infty,r_*)$, con $r_*$ de [concavidad](concavidad.md), se tiene
$$
  \boxed{\quad |v'(r)-v'(s)|\le
     C_{K_0}\left(\log(\mathrm e+1/|r-s|)\right)^{-1/1000}
          \qquad(r,s\in K_0,\ r\ne s).\quad}
 \tag{ModuloV}
$$
El exponente es de conveniencia. El uso es dar un límite cuantitativo a la concentración en pendiente de la variación de $v'$. El argumento conserva dos márgenes al cuantificar [conectores](conectores.md) y [velocidades](velocidades.md). Se ensanchan las pendientes por un factor grande en el que las velocidades apenas cambian en los dos bordes. Y se descuenta una potencia pequeña de la razón de tiempos al medir la pérdida de las semillas más cortas. Esto permite encontrar una mala escala dentro de una ventana de tiempos prescrita.

## 1. Dos radios de pendiente

Suponiendo falsa la cota, trabajamos sobre una sucesión de pares con punto medio $r$, semidistancia $h_0=e^{-H}$, $H\to\infty$, y
$$
                      v'(r+h_0)-v'(r-h_0)\ge H^{-1/1000}.
$$
Los parámetros sin índice pueden depender de la sucesión. Usamos un intervalo compacto de pendientes ligeramente ampliado dentro de $(-\infty,r_*)$ que contiene al casco convexo de $K_0$. Todas las velocidades se mantienen en un compacto de $(0,1)$ por (FormaEstricta). Escribimos $A=\sqrt H$. Multiplicando los radios sucesivamente por $e^A$ desde $h_0$ hasta antes de $e^{-H/2}$, una de las al menos $A/3$ parejas consecutivas $\sigma,d=e^A\sigma$ cumple
$$
 v'(r+d)-v'(r+\sigma)+v'(r-\sigma)-v'(r-d)\le 3/A .
 \tag{Radios}
$$
Esto se deduce sumando por monotonía. Sean
$$
 \begin{gathered}
 a=v'(r-\sigma),\quad b=v'(r+\sigma),\quad
 w=b-a,\quad c_0=(a+b)/2,\\
 \gamma=w/4,\quad K=[c_0-\gamma,c_0+\gamma],\quad j=v(r).
 \end{gathered}
$$
En particular $H^{-1/1000}\le w=o(1)$ por continuidad uniforme. Para $c\in[a,b]$ y para $e=a,b$ con $\xi=-1,1$ respectivamente,
$$
 0\le j-rc-g(c)\le \sigma,\qquad
 v(r+\xi d)-j-\xi d e\le3d/A .
$$
En la primera desigualdad se compara con el minimizador de $v(z)-cz$ dentro de $[r-\sigma,r+\sigma]$, usando que esa función es 1-Lipschitz. La última se sigue por convexidad en el radio exterior. El signo de esa última diferencia es libre.

Para el análisis principal tomamos tiempos reales $T$ en la ventana
$$
                e^{-3A/4}\le \sigma\sqrt T\le e^{-A/4}.
 \tag{Ventana}
$$
Así $d\sqrt T\ge e^{A/4}$ y $\log T$ es comparable a $H$.

## 2. Pérdida descontada

Para $t\ge1$ definimos
$$
 F(t)=\sup_{m/t\in K}t^{-1/2}\|(jt-rm-H^+(t,m))^+\|_4,\qquad
 D(T)=w^2\vee\sup_{1\le t\le T}(t/T)^\nu F(t),\qquad \nu=1/16 .
 \tag{Descuento}
$$
El supremo vacío de valores no negativos se toma cero. Por la primera desigualdad de §1 y [control inicial](puntual.md),
$$
                    F(t)\le C\sqrt{\log(\mathrm e+t)}+\sigma\sqrt t.
 \tag{Inicio}
$$
Probaremos
$$
                         F(T)=o(D(T))
 \tag{Mejorar}
$$
para toda sucesión en (Ventana).

Hay una versión de (Abanico) válida para $T^{1/2}\le L\le T$ con variable de norma cuarta acotada por una constante uniforme y pérdida
$$
                  C D(T)\sqrt L\,(T/L)^\nu U .
 \tag{AbanicoD}
$$
En efecto en la misma malla de paso $\lfloor\gamma l_k/16\rfloor$ de [conectores §2](conectores.md), el número de parejas de nivel $k$ es $\le C2^k$ uniformemente, pues la ventana inicial tiene ancho a lo sumo $\gamma L/4$ y el paso es comparable a $\gamma l_k$. Hasta $l_k\ge L^{1/4}$ esto último vale aun con $w\ge H^{-1/1000}$ variable. El máximo de las pérdidas de nivel $k$ cuesta en cuarta norma
$$
            C 2^{k/4}D(T)\sqrt{l_k}(T/l_k)^\nu ,
$$
sumable con razón $2^{-1/4+\nu}$. La pérdida final $C L^{1/4}$ está absorbida por $D(T)\sqrt L$ uniformemente. Las velocidades están separadas del borde, de modo que el error de acceso sigue siendo $\le C e^{-cL^{1/4}}$.

## 3. Ganancias en losas comparables

Fijamos $\beta>0$ y $\beta T\le L\le T$. En adelante las constantes pueden depender de $\beta$ y del compacto de pendientes. Denotamos por $Y$ un exceso positivo en una losa de longitud $L$ dividido por $D(T)\sqrt L$. Si sólo el destino está restringido a una ventana de longitud $\le2L$, (ExcesoCaja) con (AbanicoD) da
$$
       \mathbb P(Y>x)\le C w^{-1}e^{-c w^4 x}\qquad(x\ge0).
 \tag{CajaD}
$$
En efecto se usan $O(w^{-1})$ conectores de duración $L$, cada uno con probabilidad al menos $1/2$ de costar a lo sumo $C_\beta D(T)\sqrt L$ en la losa posterior. Para $x$ grande se aplica (Techo) con $D(T)\ge w^2$, y para $x$ acotado se amplía la constante. En particular, con $\lambda=c_1 w^4$, $c_1$ suficientemente pequeño,
$$
           \mathbb E e^{2\lambda Y}\le C/w .
 \tag{ExponencialD}
$$

Tomemos $\eta=w^{100}$. Si $Y$ se restringe a caminos contenidos en una tira de radio $2\eta L$ de velocidad $e=a$ o $b$, para cada $\epsilon>0$ fijo vale, uniformemente en el centro,
$$
       \mathbb P(Y>\epsilon)\le C_\epsilon w^{87}\log(1/w),
       \qquad \log\mathbb E e^{\lambda Y}=o(\lambda).
 \tag{FinaD}
$$
Para ver la primera estimación repetimos la construcción de (ExcesoFino) prolongando en una fracción $\alpha=w^{12}$ de $L$. El error de probabilidad para costo superior a $(\epsilon/2)D(T)\sqrt L$ es a lo sumo
$$
           C_\epsilon\alpha^{\,2-4\nu}+C e^{-c(\alpha L)^{1/4}}
                         =o(w^4)
$$
por (AbanicoD). La cota de probabilidad en el destino único de la losa prolongada es a lo sumo $1-c_\epsilon w^4$ por (Techo). Hay $M\ge c w\alpha/\eta=c w^{-87}$ réplicas independientes que caben en la ventana. Por independencia temporal de la prolongación, si $p=\mathbb P(Y>\epsilon)$ se sigue $(1-p)^M\ge c'_\epsilon w^4$, de donde la cota. Para la segunda usamos Cauchy–Schwarz con (ExponencialD) en la excepción, pagando $o(w^4)$, y $e^{\lambda\epsilon}$ en su complemento. Se envía $\epsilon$ a cero. Los signos de las desigualdades se conservan porque los excesos se toman positivos.

## 4. Caminos cerca de $a$ y $b$

Para cada $\epsilon>0$ fijo, cada uno de los dos extremos $e$ y toda tira de velocidad $e$ y radio $2\eta L$ en una losa $\beta T\le L\le T$, se tiene con probabilidad tendiente a uno, uniformemente en el centro, un camino contenido con $Z\ge-\epsilon D(T)\sqrt L$ si se permite **ampliar el radio a $4\eta L$**. Aquí $Z=W+r\Delta i-jL$ y la tira ampliada tiene el mismo centro. Vamos a demostrarlo manteniendo fijos los parámetros de cada elemento de la sucesión al hacer crecer la cantidad $N$ de losas.

Pongamos $\mu=H^{-1/3}$, $M=\lceil8/\mu\rceil$ y $l=L/M$. En (ElegirPartes) de [velocidades §1](velocidades.md) se emplean $z=r+\xi d$ en las partes escogidas y $z=r$ en las restantes. Para toda lista desde la fila cero con desplazamiento total a lo sumo $2NL$, salvo error tendiente a cero en $N$ simultáneamente en las listas y subconjuntos, la suma de los premios centrados en sus pendientes es a lo sumo $d\mu NL/32$. En efecto por (ControlInicial) se puede aplicar Chernoff con parámetro $c d\mu$ y exponente $-c'd^2\mu^2 NL$ antes de la unión. El logaritmo del número de opciones es a lo sumo $NM\log(C(1+L/M))$. La absorción se sigue de $d^2 L\ge\beta e^{A/2}$ y $\log L\le 2H$.

Tomamos la velocidad final $e$ misma, que ahora es interior, y el destino $\lfloor eNL\rfloor$. Por (PuenteForma), continuidad y §1, con probabilidad tendiente a uno en $N$ tenemos un camino con $Z\ge-2\sigma NL$. Como $2\sigma\le d\mu/32$ y $3/A\le\mu/32$ eventualmente, la elección de las partes con $\xi(\Delta i-el)>0$ y (Radios) dan exactamente la primera desigualdad de (VarTrans). En particular se tiene (Centros) a paso $\eta L$ y una proporción excepcional $\le\mu/\eta$. El logaritmo del número de pares de listas y conjuntos dividido por $N$ tiene límite superior
$$
       O((\mu/\eta)\log(\eta/\mu))=o(w^4)
$$
en la sucesión, pues $w\ge H^{-1/1000}$. También $(\mu/\eta)\log(1/w)=o(w^4)$.

Si la probabilidad de fallo en la tira de radio $4\eta L$ fuese al menos $p>0$ en una subsucesión, lo sería en cada tira de radio $2\eta L$ por traslación entera. En una lista determinista hay al menos $pN/2$ fallos salvo probabilidad $e^{-c_p N}$. Para un par de lista y conjunto de excepciones sumamos los excesos normalizados $Y$ de las tiras de radio $2\eta L$ en las losas ordinarias y de las ventanas finales de radio $\eta L$ en las excepcionales. Son independientes. Por (FinaD) y (ExponencialD) el logaritmo del momento de la suma a parámetro $\lambda$ es $N o(\lambda)$, ya que las excepciones pagan $O(\log(1/w))$ cada una. La probabilidad de que la suma supere $\epsilon p N/8$ es a lo sumo $\exp(-\lambda\epsilon p N/16)$ eventualmente. Ambas cotas admiten la unión por la entropía precedente. Con probabilidad tendiente a uno en $N$ queda $Z\le-(\epsilon p/8)ND(T)\sqrt L$ para cualquier camino con esa variación transversal, pues al menos $pN/4$ fallos están fuera de las excepciones. Esto es imposible frente a $Z\ge-2\sigma NL$ por $\sigma\sqrt L\le e^{-A/4}=o(D(T))$. Queda probada la afirmación sobre el radio $4\eta L$.

## 5. Reducción del error

La línea de seis segmentos de [concavidad §1](concavidad.md) funciona con duraciones totales $t\in[\beta_0 T,T]$, $\beta_0>0$ fijo arbitrario, y razones $m/t\in K$. Las dos piezas de velocidades $a,b$ tienen longitudes al menos $c\beta_0T$ para cualquier fracción de conector $\alpha$ positiva pequeña fija, con $c>0$ uniforme por la elección $\gamma=w/4$. En las dos tiras de §4, el radio $4\eta L$ es menor que $\gamma\alpha t/32$ eventualmente. Para la pérdida de los cuatro conectores dividida por $D(T)\sqrt t$ se tiene, salvo el fallo de acceso, una cota en cuarta norma de $C_{\beta_0}\alpha^{1/2-\nu}$ por (AbanicoD). Por tanto uniformemente en estos $t,m$ la pérdida positiva dividida por $D(T)\sqrt t$ tiende a cero en probabilidad, tomando la tolerancia de §4 y luego $\alpha$ arbitrariamente pequeñas.

A $t=T$ dividimos en $k$ tramos como en (Perdida), con $k$ fijo y $t_i/T=m_i/m\to1/k$. Normalizamos la pérdida de cada uno por $D(T)\sqrt{t_i}$. La convergencia en probabilidad anterior se aplica con $\beta_0=1/(2k)$ y las normas cuartas son a lo sumo $(T/t_i)^\nu$. Al expandir la cuarta potencia del total los mixtos se anulan en el límite y los puros dejan a lo sumo $k^{-1+4\nu}$. El error de falta de acceso es a lo sumo $C_k T^2 w^{-8}e^{-c_k T}$. Enviar $k$ a infinito prueba (Mejorar).


## 6. Localización del casi máximo y contradicción

Consideramos ahora cualquier $t$ tal que $e^{-5A/8}\le\sigma\sqrt t\le e^{-3A/8}$. Afirmamos que $F(t)\le2w^2$ eventualmente, uniformemente en este rango. De lo contrario $D(t)>2w^2$ y podemos elegir $1\le T\le t$ con
$$
                (T/t)^\nu F(T)\ge D(t)/2>w^2.
$$
Por (Inicio), $F(T)\le C\sqrt H$. Luego $\log(t/T)=O(\log H)$, de modo que $T$ cumple (Ventana). Además $(T/t)^\nu D(T)\le D(t)$ directamente por (Descuento). Se obtiene $F(T)\ge D(T)/2$ en contradicción con (Mejorar).

Tomemos $t_0$ con $\sigma\sqrt{t_0}=e^{-A/2}$ y $n=\lfloor c_0 t_0\rfloor$. Para $t$ en el rango reducido anterior y $m/t\in K$, el argumento de (CaraEquilibrio) de [concavidad](concavidad.md) da
$$
          \mathbb E |h_0(t)-h_{-m}(0)+rm-jt|\le C w^2\sqrt t .
$$
La independencia del fallo de acceso y el primer momento del perfil inicial dejan $O(te^{-ct})$ uniformemente, pues $\mathbb E|\eta_0|=2(j-1)-r$ y las pendientes están en un compacto. Para medir $S_n-nr$ tomamos $t_1=4n/w$ y $m=\lfloor(c_0-w/8)t_1\rfloor$. Tanto $m/t_1$ como $(m+n)/t_1$ caen en $K$, y $t_1$ está en el rango reducido ya que $\log(t_1/t_0)=O(\log H)$. Restando a destino común se obtiene $\mathbb E|S_n-nr|\le C w^2\sqrt{t_1}$. Volvemos a $t_0$ con $m=n$ y concluimos
$$
              \mathbb E|J_0(t_0)-jt_0|\le C w^{3/2}\sqrt{t_0}.
$$
Esto contradice (RuidoTemporal) de [límite de colas](limite_colas.md), con piso uniforme en el compacto de tasas. Hemos probado (ModuloV).

