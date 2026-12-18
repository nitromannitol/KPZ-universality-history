# 123 · Escala transversal hasta las puntas

15 de diciembre de 2026, versión 1. BD bilateral con adhesión lateral, Poisson ordinario de tasa uno en toda la recta y retornos con el mismo reloj. Se desarrolla la adenda (IG14)–(IG16) de revisiones/interior_geodesicas.md del 15 de diciembre, con (902) en lugar de (IG17). Usamos 001 v2 §§1–2, 002 v2 §4, 007 v2 §1, 088 v1 §§1 y 6, 091 v1 §§1–4, 092 v1 §4, 109 v1 §2, 111 v1 §§1, 3 y 6 y 122 v1. Para puntas prescritas no se necesita 122.

## 1. La distancia al borde pertinente

Fijemos $T\ge1$, una época determinista $0\le t\le T$ y el sitio de llegada $y$. Denotamos por $\pi(t)$ la fila de un camino a esa fecha. Se consideran los siguientes problemas, con los centros $b(t)$ y duraciones locales $s$ indicados.

* Origen $x$ prescrito, con $c=(y-x)/T$ en un compacto de $\mathcal I$ con margen. Tomamos $b(t)=x+ct$ y $s=\min(t,T-t)$.
* Origen libre con una recta de precio $q$, incluso de cualquier edad determinista, o el equilibrio minimizante de gradiente medio $q$, en ambos casos independientes de los relojes futuros. El precio está en un compacto interior con margen. Tomamos $c=v'(q)$, $b(t)=y-c(T-t)$ y $s=T-t$.

Sea $\mathcal S$ el conjunto de posiciones en $t$ de **todas** las óptimas. En semilla es vacío si falta acceso y el supremo siguiente es cero en tal caso. Se tiene para todo $1\le p<\infty$ fijo
$$
 \begin{aligned}
   \sup_{z\in\mathbb Z}\mathbb P\{z\in\mathcal S\}
                                      &\le C(1+s)^{-2/3},\\
   \left\|\sup_{z\in\mathcal S}|z-b(t)|\right\|_p
                                      &\le C_p(1+s)^{2/3}.
 \end{aligned}
 \tag{903}
$$
Las constantes son uniformes en los parámetros indicados. Así para $s$ grande cualquier selección medible $Z$ entre los empates tiene
$$
             d\,s^{4/3}\le\operatorname{Var}Z\le C\,s^{4/3}.
 \tag{904}
$$
En falta de acceso asignamos el entero más próximo al centro. En efecto ese fallo tiene probabilidad exponencial en $T$ por (10), y al sumar la primera cota en un intervalo de radio $\epsilon s^{2/3}$ en torno a la media se obtiene probabilidad $\le1/2$ para $\epsilon$ suficientemente chico. La segunda cota da el techo.

Para la entrada libre, en la losa desde el corte hasta el final los datos tienen otra vez una de las leyes permitidas, incluida toda edad determinista de la recta. Cualquier posición de una óptima es un origen ganador para esos datos. Por tanto (902), (668) y (795) dan (903) para $s\ge1$. Si $s<1$ basta el cono desde la llegada. El resto de la prueba es para semilla.

## 2. Suma de las estimaciones de varias direcciones

Para el momento consideramos una duración $L\ge1$, una fecha $u\in[\delta L,(1-\delta)L]$ con $\delta>0$ fija y todas las velocidades efectivas $(j-i)/L$ en un compacto interior ampliado $\mathcal J\subset\mathcal I$ con margen. Se puede fijar una ventana de radio $A L^{2/3}$ sobre un sitio de referencia $i_0$ para las partidas y dejar libres las llegadas, o una ventana igual sobre $j_0$ para las llegadas y dejar libres las partidas. Sea $\mathcal S^{\rm dir}$ el conjunto de posiciones en $u$ de todas las geodésicas de esas parejas. Entonces
$$
               \mathbb P(z\in\mathcal S^{\rm dir})\le C L^{-2/3}.
 \tag{905}
$$
Para la primera ventana, cubrimos las direcciones por $c_l=l L^{-1/3}$ con $l$ entero a distancia en velocidad $\le L^{-1/3}$ del compacto. Si $L$ es grande podemos usar la pendiente dual de cualquiera de esos centros en un único compacto de precios por 109 §2. Para las parejas de velocidad a distancia $\le L^{-1/3}$ del centro, la llegada está en radio $(A+1)L^{2/3}$ de $i_0+c_l L$. Por (810) para una fecha y (795), sumando se obtiene el mayorante
$$
     C L^{-2/3}
           \sum_l(1+|(z-i_0)/L^{2/3}-lu/L|)^{-2}
                      \le C_\delta L^{-2/3}.
$$
Para la ventana final se traslada el eje de centro $c_l$ tomando el sitio inicial más próximo a $j_0-c_l L$. Sale el mismo argumento con $(z-j_0)/L^{2/3}+l(L-u)/L$ y un error de redondeo absorbible. No se ha invertido el sentido de los saltos.

## 3. Anticoncentración local

Si $s$ está acotado basta cambiar la constante. Tomemos primero $s=t$ y sea $\mathcal J$ una ampliación con margen del compacto inicial de direcciones. Escribamos $L_j=2^{-j}T$ y $m$ para el mayor índice con $L_m\ge2s$, de modo que $2s\le L_m<4s$. Para cada ruta de origen $x$ sea
$$
                         c_j=\frac{\pi(L_j)-x}{L_j}.
$$
Para cada $j<m$, salvo fallo $C_p L_j^{-p}$ para todo $p$, simultáneamente para toda geodésica que parte de $x$ con $c_j\in\mathcal J$ tenemos
$$
                      |c_{j+1}-c_j|\le 2 L_j^{-1/6}.
 \tag{906}
$$
En efecto, a cada una de las $O(L_j)$ posibles filas en el corte asignamos su propia pendiente dual. Para esa pareja, el máximo apartamiento de su cuerda en todas las óptimas tiene normas $\le C_r L_j^{2/3}$ a cada orden $r$. Se obtiene de (655) mediante el piso de (657) en la pareja, por integración como en 111 §3, o directamente de (879) con déficit cero, que para esta cota sólo usa esas dos estimaciones y (795). La probabilidad de exceder $L_j^{5/6}$ decae por tanto más rápido que cualquier potencia inversa, aun tras la unión. La restricción de cada geodésica es geodésica entre sus puntas, lo que prueba (906).

La suma de alteraciones de dirección es $O(L_m^{-1/6})$, menor que el margen si $s$ es grande, con fallo $O_p(s^{-p})$ para todo $p$ en el sentido de una cota determinista de probabilidad. Luego en el corte $L_m$ se sigue en $\mathcal J$. Se aplica (905) con $L=L_m$ y $u=t$ en la primera ventana sin fijar la llegada. Esto da la primera de (903), incluso tomando simultáneamente **todos** los destinos de la banda de direcciones del enunciado con la misma partida. Para el otro lado se usan los segmentos de $T-L_j$ a $T$, las velocidades $(y-\pi(T-L_j))/L_j$ y la versión de llegada de (905) con $u=L_m-s$. Se cubren así todos los orígenes admisibles para el mismo destino.

## 4. Momentos locales

Para una sola pareja de extremos con $s=t$ consideramos
$$
          D_j=\sup_\pi|\pi(L_j)-x-c L_j|/L_j^{2/3}
$$
sobre sus óptimas. En particular $D_0=0$. Para una constante fija $1<\lambda<2^{1/3}$ y $h_*\le h\le b_0 s^{1/3}$ pongamos $h_j=h\lambda^{m-j}$. Tenemos $h_j L_j^{-1/3}\le b_0$. Tomamos $b_0$ pequeño según el margen de $\mathcal J$.

Fijado $\epsilon>0$ pequeño, en cada nivel $j\le m$, salvo fallo $C_p h_j^{-p}$ a cualquier orden, para todas las geodésicas de duración $L_j$ desde $x$ hacia una fila a distancia $\le h_j L_j^{2/3}$ de $x+c L_j$, el desvío máximo respecto de la cuerda propia está acotado por $\epsilon h_j L_j^{2/3}$. En efecto cubrimos la ventana de llegadas por $O(1+h_j)$ ventanas de radio $L_j^{2/3}$. Usamos el precio dual del centro de cada ventana y el piso y techo uniformes de §3 en todas las parejas de las ventanas de ese precio. El cambio de cuerda es a lo sumo $L_j^{2/3}$, absorbido tomando $h_*$ grande según $\epsilon$. El número de ventanas se paga aumentando el orden de momentos.

En los éxitos, si $D_j\le h_j$ y $j<m$, se tiene
$$
         D_{j+1}\le(2^{-1/3}+2^{2/3}\epsilon)h_j\le h_{j+1}
$$
para $\epsilon$ elegido según $\lambda$. Por inducción hasta $m$ y usando el éxito también en ese nivel, el desvío en $t$ respecto de la cuerda original es $\le C h s^{2/3}$. El fallo se suma en progresión geométrica y cuesta $\le C_p h^{-p}$. En el último nivel de umbral $h=b_0 s^{1/3}$, para estimar la contribución del fallo se usa Cauchy con el máximo desplazamiento crudo desde $x$ hasta $s$, de norma $O_r(s)$ a cada orden $r$ por el cono. Tomando el orden del fallo suficientemente grande y sumando la cola de los umbrales anteriores se obtiene (903).

Para $s=T-t$ las mismas cuentas usan las filas a fechas $T-L_j$ y la llegada fija $y$. Las conexiones se consultan en sentido físico creciente. El último fallo se estima por el cono hacia $y$ en la duración $s$. Las duraciones acotadas en ambos lados se cubren también por los conos. El control local de (903) es para una fecha prefijada, sin factor que crezca al separar las escalas $s$ y $T$.
