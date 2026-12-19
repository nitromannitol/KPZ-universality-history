# Costos en una ventana de velocidades casi constantes en sus extremos

**Sin (CU).** Ésta es la primera parte de la mejora de [módulo de la velocidad](modulo_v.md). Se utiliza [oscilación](oscilacion.md) para evitar pagar inversas del ancho de la ventana tanto en la cola del premio como en el conteo de listas. Las hipótesis de sucesión se obtienen abajo por contradicción.

## 1. Hipótesis de fallo

Si en un compacto de pendientes interiores no hay constantes $d,C>0$ tales que
$$
       |v'(r_1)-v'(r_2)|\le C\exp\{-d\sqrt{\log(2+1/|r_1-r_2|)}\},
 \tag{VelocidadIntermedia}
$$
hay una sucesión de pendientes medias $r$, con los dos extremos $r\pm e^{-H}$ en el compacto, $H\to\infty$, y
$$
        v'(r+e^{-H})-v'(r-e^{-H})\ge e^{-o(\sqrt H)}.
$$
En efecto se pueden tomar violaciones con $d\downarrow0$ y $C\to\infty$. Sea $B=\sqrt H$. Empezando en $e^{-H}$, multiplicamos los radios por $e^B$ hasta antes de $e^{-H/2}$. Entre las al menos $B/3$ parejas consecutivas hay una $\sigma,d_*=e^B\sigma$ tal que al escribir
$$
 a=v'(r-\sigma),\qquad b=v'(r+\sigma),\qquad
             w=b-a,\quad c_0=(a+b)/2,\quad K=[c_0-w/4,c_0+w/4]
$$
se tiene
$$
         v'(r+d_*)-v'(r-d_*)=(1+o(1))w,\qquad
                          w\ge e^{-o(B)} .
 \tag{RadiosVentana}
$$
Basta sumar los incrementos del logaritmo de las anchuras, a lo sumo $o(B)$. Todas las velocidades quedan en un compacto interior ampliando ligeramente el de las pendientes. Se tiene $w\to0$ por continuidad uniforme.

Tomamos $T$ en la ventana
$$
                  e^{-3B/4}\le\sigma\sqrt T\le e^{-B/4}.
 \tag{IntervaloT}
$$
Sean $j=v(r)$, $Z(\pi)=H(\pi)+r\Delta i-j\tau$ para un camino de duración $\tau$, y $Z_z$ el mismo centrado a $z$. Usamos la escala de (Descuento) con $\nu=1/16$,
$$
 \begin{aligned}
    F(t)&=\sup_{m/t\in K} t^{-1/2}\|(jt-rm-H^+(t,m))^+\|_4 ,\\
    D(T)&=w^2\vee\sup_{1\le t\le T}(t/T)^\nu F(t),\qquad
    U=D(T)\sqrt T .
 \end{aligned}
$$
Si el primer supremo es vacío ponemos cero. Para $1\le t\le T$, por [ControlInicial](puntual.md) y $0\le j-rx-g(x)\le\sigma$ en $[a,b]$,
$$
          F(t)\le C\sqrt{\log(\mathrm e+t)}+\sigma\sqrt t .
$$
Por tanto $T=e^{\Theta(H)}$, $D(T)\le C B$ y $w,U/\sqrt T\ge e^{-o(B)}$. Los límites siguientes valen para toda elección en (IntervaloT).


## 2. Cambiar el precio

Sean $A\ge1$ entero fijo, $e$ uno de los extremos $a,b$, y $\xi=-1,1$ respectivamente. Para
$$
        \theta=\frac{A U}{wT},\qquad z=r+\xi\theta
$$
se tienen $\theta\le d_*$ y
$$
           v(z)-j-\xi\theta e\le o(1)\,\theta w .
 \tag{CostoExtremo}
$$
En efecto $d_*\sqrt T\ge e^{B/4}$ y $A D(T)/w=e^{o(B)}$ a $A$ fijo. Se usa (RadiosVentana) y se integra la derivada. También para $z=r$, o para cualquiera de estos dos precios,
$$
          v(z)-j-(z-r)c_0\le 2 A U/T .
$$

En [oscilación](oscilacion.md) tomamos duración de tramo $\tau=T/A$ y desplazamiento $m$ entero más cercano a $c_0\tau$. Para $T$ suficientemente grande según $A$, $m/\tau\in K$, y el parámetro $B$ de esa nota, que denotamos aquí por $B_1$, puede tomarse igual a $C U$, uniformemente en $A$. En efecto la primera norma de la pérdida es
$$
       \le U A^{-1/2+\nu}+2U+|z-r| .
$$
A partir de una punta fija de la losa, el supremo de $Z_z$ para duraciones variables entre cero y $2T$, en cualquiera de las dos orientaciones de la punta, tiene así cola $\le C e^{-d x}$ al nivel $x\sqrt A\, U$, por (OscilacionLista) con $\lceil 2T/\tau\rceil=2A$ y la lectura de listas en ambos sentidos. Para $r$ solo se puede usar $A=1$.

Se puede variar la fila de la punta en una ventana de radio $2wT$, dejando fijo su tiempo. Para cualquier centro real, si $Y_z$ es la parte positiva de este nuevo supremo para duraciones hasta $T$, se tiene
$$
       \mathbb P(Y_z>x\sqrt A\,U)\le C A e^{-d x},
       \qquad
       \mathbb E\exp\{d'Y_z/(\sqrt A\, U)\}\le C' A
 \tag{CajaRelativa}
$$
con constantes independientes de $A$ para todo $T$ suficientemente grande según $A$. Para verlo dividimos la ventana en $O(A)$ ventanas de radio $w\tau/100$. En una losa exterior de duración $\tau$ se conectan todas las filas de una de esas ventanas a una fila fija a desplazamiento medio $c_0\tau$ con error de redondeo. Para $Z$ la pérdida es a lo sumo $C U A^{-1/2+\nu}$ con probabilidad $\ge1/2$. En efecto se usa (AbanicoD) en [módulo de la velocidad §2](modulo_v.md), con $\gamma=w/4$. La comprobación sigue igual porque $w$ y $D(T)$ dominan toda potencia inversa de $T$, suficiente en la malla hasta $\tau^{1/4}$ y para absorber la pérdida final. Específicamente hay $O(2^k)$ parejas a duración $2^{-k}\tau$, con norma cuarta del máximo de pérdidas $\le C 2^{-k(1/4-\nu)} U A^{-1/2+\nu}$, y la falta de acceso cuesta $C e^{-d\tau^{1/4}}$. Las constantes no dependen del ancho. El cambio a $Z_z$ cuesta a lo sumo $C U$ por la cota de precio y los desplazamientos de las conexiones. La losa exterior es independiente del suceso inicial. Se prolonga antes o después según la punta de la ventana, y se usa el caso de duración hasta $2T$ a punta fija. Sumando ventanas y luego integrando la cola queda (CajaRelativa).

## 3. Tiras angostas

Fijemos $0<\beta<1$ y $\beta T\le L\le T$. Sea $P(\eta)$ la parte positiva del mayor $Z$ entre los caminos de duración $L$ que permanecen en una tira de radio $2\eta wL$ a velocidad $e=a$ o $b$ y centro arbitrario. Para algún $\lambda>0$ uniforme,
$$
    \lim_{\eta\downarrow0}\limsup
         \sup_{\text{centros},\,L,\,e}\log\mathbb E\exp(\lambda P(\eta)/U)=0 .
 \tag{FinaRelativa}
$$
El límite superior es a lo largo de la sucesión. Por (CajaRelativa) para $r$ basta la pequeña probabilidad uniforme de $P(\eta)>\epsilon U$ a cualquier $\epsilon>0$ fijo, por Cauchy–Schwarz con parámetro $2\lambda$.

Para comprobarla tomamos una prolongación de duración $\alpha L$, $0<\alpha<1/4$ pequeña fija, desde una ventana de radio $w\alpha L/100$ situada en el último corte de la tira hasta una fila fija. Por el mismo abanico de §2 la pérdida de todas las prolongaciones para $Z$ tiene, salvo fallo de acceso de probabilidad tendiente a cero, cuarta norma $\le C\alpha^{1/2-\nu}U$. Por eso la probabilidad de perder más de $\epsilon U/2$ se puede hacer tan pequeña como se quiera. En la duración conjunta $(1+\alpha)L$ el máximo libre $W$ de premio afín de precio $r$ en el destino fijo satisface
$$
       \mathbb E[W-j(1+\alpha)L]\le0,\qquad
       \|[W-j(1+\alpha)L]^-\|_2\le C U .
$$
La primera es Jensen con la entrada ordinaria. Para la segunda elegimos un desplazamiento entero por cada una de dos mitades iguales de la duración conjunta, a velocidad más cercana a $c_0$. Ambas velocidades caen en $K$. Se paga cada pérdida por (Descuento) a duración menor que $T$. En falta de acceso el máximo afín es al menos cero y la probabilidad excepcional es exponencialmente pequeña en $L$. En consecuencia
$$
        \mathbb P\{ W-j(1+\alpha)L>\epsilon U/2\}\le 1-d_\epsilon
$$
para cierta $d_\epsilon>0$ independiente de $\alpha$ en ese rango. En efecto si la probabilidad fuese $p$, entonces $p\epsilon/2\le C\sqrt{1-p}$.

Fijamos $\alpha$ haciendo menor que $d_\epsilon/2$ el fallo de la prolongación. Caben al menos $c\alpha/\eta$ réplicas de la tira por traslaciones enteras con extremos en la ventana, para $\eta$ suficientemente pequeña y la sucesión suficientemente avanzada. Son independientes porque quedan separadas incluso en las filas de sus posibles avances. Si $p_*$ es la probabilidad de éxito a nivel $\epsilon U$ de una tira, la probabilidad de que todas fallen es al menos $d_\epsilon/2$ por la unión de los éxitos y la prolongación. Luego $(1-p_*)^{\lfloor c\alpha/\eta\rfloor}\ge d_\epsilon/2$, lo que demuestra (FinaRelativa).

