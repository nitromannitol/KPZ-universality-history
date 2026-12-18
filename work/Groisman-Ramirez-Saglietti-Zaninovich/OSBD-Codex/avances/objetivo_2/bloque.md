# Probabilidad de ver una discrepancia en un bloque corto

**Hipótesis.** (CU) en un intervalo abierto $I$. Usamos los equilibrios ordinarios simultáneos en la recta, con los mismos relojes bilaterales, de pendientes $\rho$ y $\rho+\delta$ en un compacto interior $K$, $\delta>0$. Ampliamos el compacto con margen dentro de $I$. Se fija un sitio y un tiempo deterministas. No se condiciona en ver una discrepancia. Los argumentos sólo requieren resultados hasta [estabilidad](estabilidad.md) en la cadena del Objetivo 2 y [celdas §3](celdas.md), además de los insumos previos del Objetivo 1. En particular no se usa la identificación del paisaje.

Escribimos $h^-,h^+$ para las dos alturas, respectivamente, $\eta_i^\pm=h^\pm_{i-1}-h^\pm_i$ para sus gradientes, $D_x=h^-_x-h^+_x$ y
$$
 Z_n(x)=D_{x+n}-D_x=\sum_{i=x+1}^{x+n}(\eta_i^+-\eta_i^-),
 \qquad p_n=\mathbb P(Z_n(0)>0).
$$
Los dos signos de $h$ designan aquí pendientes. Mantenemos la convención de $H^+$ para el premio de semilla con piso cero en falta de acceso, y de $-\infty$ sin acceso en fórmulas variacionales. $D$ es creciente en sentido amplio y $\mathbb E Z_n(x)=n\delta$. Su nivel aditivo puede fijarse al principio de cada losa.

**Teorema.** Existen $0<k_K\le C_K<\infty$ tales que, para todo $n\ge1$ y las pendientes indicadas,
$$
 k_K\min(1,\delta\sqrt n)\ \le\
 \mathbb P\{J_\delta(\rho)\le n\}=p_n\
       \le C_K\min(1,\delta\sqrt n).
 \tag{Corto}
$$
Además para $z=\delta\sqrt n\le1$ y cada $a>0$,
$$
 k_{K,a}z\le \mathbb E\left[(Z_n(0)/\sqrt n)^a\right]\le C_{K,a} z .
 \tag{MasaCorta}
$$
Así, si $z\le1$, la masa agregada de una discrepancia visible en el bloque tiene orden $\sqrt n$ condicionalmente en verla, en todos los momentos positivos. En particular la intensidad de sitios ocupados es comparable a $\delta$.

## 1. Rastrear el suceso positivo en los cortes anteriores

Sea $A=\sup_{m\ge1} p_m/(\delta\sqrt m)$ para **la misma pareja**. Es finito para cada $\delta$, por $p_m\le\min(1,m\delta)$. No se toma aún supremo en las pendientes. A tiempo cero, si $Z_n(x)>0$, cualquier óptimo de $h^+$ hacia $x$ y cualquiera de $h^-$ hacia $x+n$ quedan estrictamente ordenados en **todos** los cortes anteriores. En efecto si en un corte $-s$ pasan por $i,j$ respectivamente, por evaluación cruzada se tiene
$$
             D_i(-s)\le D_x(0)<D_{x+n}(0)\le D_j(-s).
 \tag{Rastro}
$$
La desigualdad, válida incluso a ambos lados de una marca con la convención correspondiente, requiere que se propaguen en la losa las dos mismas anclas. Basta luego el incremento espacial y se pueden olvidar las anclas.

Denotamos por $\mathcal F_{-t}$ el pasado de los relojes hasta $-t$. Escribimos $c_\pm=v'(\rho_\pm)$, $\rho_-=\rho$, $\rho_+=\rho+\delta$, $B_t=t^{1/3}$ y $R_t=t^{2/3}$. Consideremos $t$ suficientemente grande, un parámetro $D_0\gg1$ con $D_0 R_t/t$ suficientemente chico y los orígenes de las dos trayectorias de (Rastro) al tiempo $-t$. La localización pide que estén a distancia $\le D_0 R_t$ de $x-c_+t$ y $x+n-c_-t$, respectivamente. Puede exigirse a todos los óptimos. Para cada $q>0$,
$$
 \mathbb P\{Z_n(x)>0,\ \text{falla la localización}\}
       \le C_{K,q}D_0^{-q} A\delta\sqrt{n+D_0 R_t+\delta t}.
 \tag{Fuera}
$$
Y si $\mathbb P(E\mid\mathcal F_{-t})\le b\le1$, entonces
$$
 \mathbb P\{Z_n(x)>0,\ E\}
       \le C_K\sqrt b\, A\delta\sqrt{n+D_0 R_t+\delta t}.
 \tag{Raro}
$$
En (Raro) se puede fijar $D_0$ grande una sola vez, independiente de $t$. La versión con otros $D_0$ no encarece la constante.

**Prueba.** Tomamos $t_l=2^l t$ y $a_l=2^{3l/4}D_0 R_t$. Por (OriM) de [G] y Borel–Cantelli hay casi seguramente un primer $l\ge0$ con localización de todos los orígenes en los dos radios $a_l$ a tiempo $-t_l$, alrededor de sus características respectivas. Por (Rastro), a ese tiempo un intervalo determinista de longitud $\le C_K(n+a_l+\delta t_l)$ contiene una discrepancia. Se usa $c_+-c_-\le\Gamma_K\delta$, incluyendo redondeos en la constante. Es un suceso de $\mathcal F_{-t_l}$ de probabilidad $\le C_K A\delta\sqrt{n+a_l+\delta t_l}$.

Si $l\ge1$, la localización al índice $l$ y su fallo al índice $l-1$ implican el fallo de una prueba de sólo los relojes en $[-t_l,0]$ con probabilidad
$$
                    \le C_{K,m}(2^{(l-1)/12}D_0)^{-m}
$$
para todo $m$. Es exactamente el paso entre dos radios de (HaciaAtras) de [celdas §3](celdas.md), para los dos destinos. Se prolonga el óptimo infractor hacia el pasado hasta $-t_l$. Los puentes desde las dos posiciones extremas del radio $a_l$ al destino acotan todas las posiciones intermedias por orden. La desviación de sus rectas en el corte medio entra en el radio menor porque $a_l/2=2^{-1/4}a_{l-1}$. A las direcciones exactas se les aplica (Tubo) con el margen restante. Los parámetros son uniformes pues $a_l/t_l$ decrece y $a_l/R_{t_l}=2^{l/12}D_0$. No se condiciona en que $l$ sea el primer éxito.

Para (Fuera) basta sumar desde $l=1$ el producto del costo en el pasado por el costo fresco, tomando $m$ grande según $q$. Para (Raro) se agrega el término $l=0$ con factor $b$ y en los demás el mínimo del costo fresco y $b$ por la torre. Su raíz geométrica como mayorante de ese mínimo permite sumar con $m>12$. El factor de crecimiento del costo del pasado es a lo sumo $2^{l/2}$. Esto prueba ambas afirmaciones.

## 2. Dos consecuencias del árbol de una entrada determinista

Consideramos una losa fresca de duración $t$ y una entrada determinista no vacía $f$ sobre una ventana de radio $D R_t$ alrededor de la característica, con $D$ fijo y precios centrados arbitrarios. Usamos la trayectoria inferior en empates.

1. Para un destino fijo en una ventana compacta, dado $\epsilon>0$, existe $\theta>0$ tal que para $t$ suficientemente grande la probabilidad del suceso siguiente es menor que $\epsilon$, uniformemente en $f$. Hay un camino al mismo destino con pérdida $\le\theta B_t$ para esa entrada, disjunto en posiciones del elegido en todo el intervalo de tiempos transcurridos $[t/4,t/3]$. Se consideran sólo destinos con acceso. En efecto normalizamos el mejor precio de entrada a cero. Por el argumento de [estabilidad §2](estabilidad.md) los dos caminos tienen premios centrados sin entrada $\ge -C B_t$ en el intervalo indicado con fallo tan chico como se quiera, uniformemente para $\theta\le1$. Para el segundo camino basta aplicar (ModuloCamino) a todos los de premio total sin entrada $\ge -(L+1)B_t$ y (CeldaUna) en los complementos, tras el minorante sobre la pareja con precio máximo. Se escoge $r$ pequeño por (SinParCercano). Si son disjuntos permanecen del mismo lado por los saltos de una fila. Salvo el fallo de esa prueba deben separarse a distancia $>r R_t$ en algún instante. Por [anticoncentración §§6–7](anticoncentracion.md), (Varios) con $k=2$ en toda la duración excluye tal separación de dos casi óptimos al escoger $\theta$ bastante chico y después $t$ grande. Son pruebas del Poisson fresco con la entrada ya fijada.
2. En una ventana de destinos de longitud $2R_t+2$, si la ventana de entrada tiene radio $D R_t$ en torno a la misma característica, $D\ge1$, el número $N_f$ de posiciones distintas de los elegidos al tiempo transcurrido $t/2$ satisface
$$
                         \mathbb E N_f\le C_K(1+D)
 \tag{RamasD}
$$
para $t$ grande según $D$. Se cuentan sólo los destinos con acceso. Se parte la entrada en $O(1+D)$ intervalos de longitud $\le R_t$. Un ganador de la lista completa sigue elegido al restringir a la parte que contiene su origen. Para cada parte se centra a la dirección exacta entre su centro y el de la ventana final, lo que cambia los precios por términos afines y añade en cada destino una constante independiente del camino. Esta dirección difiere de la anterior en $O((1+D)R_t/t)$, y corresponde a una pendiente de la ampliación por (CU). Se aplica (Ramas) de [estabilidad §2](estabilidad.md) a radio fijo y se suma. Por ello la constante indicada no crece con $D$.

Los dos resultados son uniformes en los desplazamientos deterministas. No se condiciona en la localización de los óptimos de una entrada no recortada para aplicarlos.

## 3. Contracción de la constante de (Corto)

Elegimos $D_0$ grande, $L=\lceil D_0^6\rceil$, $R=Ln$ entero, $t=R^{3/2}$ y $B=\sqrt R$. Para $\delta\sqrt R>1$ tenemos $p_n/(\delta\sqrt n)\le\sqrt L$. Para $n$ por debajo de cualquier umbral fijo $n_0$, la integralidad da $p_n/(\delta\sqrt n)\le\sqrt {n_0}$. Supondremos por tanto $\delta\sqrt R\le1$ y podremos aumentar $n_0$ según las constantes elegidas.

Por estacionariedad promediamos el evento $Z_n(x)>0$ sobre $x=0,\ldots,R-1$. A cada $x$ le aplicamos (Fuera) en los dos óptimos elegidos, con el mismo costo
$$
                 C_{K,q}D_0^{-q}\sqrt{D_0 L}\ A\delta\sqrt n .
$$
En el resto ambos orígenes de (Rastro) están en una ventana común determinista $W$ de radio $C_K D_0 R$ alrededor de $-c_- t$, pues $(c_+-c_-)t\le\Gamma_K R$. En $-t$ distinguimos los sucesos
$$
        U=\{\operatorname{osc}_W D>0\},\qquad
        V=\{\operatorname{osc}_W D>\theta B\},
$$
con $\theta>0$ que fijaremos. La oscilación se calcula en los sitios de $W$. Por (Rastro) se necesita $U$, y por la definición de $A$ y la media del incremento,
$$
       \mathbb P(U)\le C_K \sqrt{D_0 L}\, A\delta\sqrt n,\qquad
       \mathbb P(V)\le C_K\theta^{-1}D_0\sqrt L\,\delta\sqrt n .
$$

Fijamos el pasado hasta $-t$ y usamos el árbol de entrada $f$ de $h^-$ **restringida a $W$**, para los destinos $0,\ldots,2R$ al tiempo cero. Se usa el centrado a pendiente $\rho$, que deja intactas las elecciones al sumar las alturas iniciales y los premios de los caminos. Para los $x$ de interés con (Rastro) y ambos orígenes en $W$, el óptimo elegido de $h^-$ hacia $x+n$ sigue elegido al restringir, y la trayectoria de $h^+$ hacia $x$ atestigua acceso para el árbol restringido hacia $x$.

* Si los dos elegidos del árbol restringido hacia $x,x+n$ tienen distintas posiciones al tiempo $-t/2$, se cuenta ese $x$. En una realización hay a lo sumo $n N_f$ tales $x$. En efecto las posiciones distintas ordenan la lista de destinos con acceso en grupos consecutivos por monotonía, y un cambio de grupo se puede cruzar a lo sumo en $n$ de los intervalos. Esta cuenta vale aunque se descarten destinos sin acceso. Por (RamasD), promediando en $x$ e integrando sólo sobre $U$ el costo es $\le C_K D_0 L^{-1}\mathbb P(U)$.
* Si son la misma posición, comparten el prefijo elegido hasta $-t/2$. Por (Rastro), la trayectoria de $h^+$ hacia $x$ está enteramente separada de ese prefijo. Fuera de $V$, esta trayectoria es candidata para $f$ con pérdida $\le\theta B$ al **mismo** destino $x$. En efecto, su origen está en $W$ y la diferencia de los dos precios de entrada varía allí en a lo sumo $\theta B$. El óptimo de $h^+$ sigue siendo óptimo para su entrada restringida. Por §2.1, eligiendo $\theta$ chico según $\epsilon,D_0$ y luego $n_0$ grande, la probabilidad fresca de que exista tal rival para $f$ es $\le\epsilon$ para cada $x$. El costo al integrar el pasado es $\le\epsilon\mathbb P(U)$. La prueba por existencia del rival en el problema restringido evita condicionar el Poisson fresco en que los dos orígenes estén en $W$.

En consecuencia
$$
 \frac{p_n}{\delta\sqrt n}\le C_K\theta^{-1}D_0\sqrt L+
     \big(C_{K,q}D_0^{-q}+C_K D_0/L+C_K\epsilon\big)\sqrt{D_0 L}\ A .
$$
Tomamos $q=10$, después $D_0$ bastante grande para que los dos primeros coeficientes de $A$ sumen menos que $1/4$, luego $\epsilon$ para que el último sea menor que $1/4$. Las elecciones restantes de $\theta,n_0$ son fijas según $K$. Al tomar supremo en $n$, incluyendo los dos casos iniciales, se obtiene $A\le C'_K+A/2$ y por tanto la cota superior uniforme de (Corto).

## 4. Oscilaciones alrededor de la discrepancia y minorante

Supongamos $z=\delta\sqrt n\le1$. Para $u$ suficientemente grande, el suceso $Z_n(0)>u\sqrt n$ implica una oscilación de más de $u\sqrt n/3$ en una de las dos alturas centradas por su pendiente sobre $[0,n]$. Por [celdas §3](celdas.md), apartado de oscilación, esta excepción se cubre por pruebas de los últimos
$$
              t_j=C_K2^j u n^{3/2}\quad (j\ge0)
$$
con probabilidades $\le C_{K,m} u^{-m}2^{-jm}$ para cada $m$. Para $n$ acotado menor que $d_0$ basta ampliar el intervalo a longitud $d_0$ y ajustar las constantes. A cada prueba, de sólo esos relojes, aplicamos (Raro) con $D_0$ fijo. Como
$$
        n+D_0 R_{t_j}+\delta t_j\le C_K n(1+2^j u),
$$
al usar la cota demostrada de $A$ y sumar en $j$ se obtiene para cada $q>0$
$$
   \mathbb P\{Z_n(0)>u\sqrt n\}\le C_{K,q} z(1+u)^{-q},
                              \qquad u\ge0 .
 \tag{ColaMasa}
$$
Para $u$ acotado se usó directamente $p_n\le C_K z$. Integrar da todos los mayorantes de (MasaCorta). Como $\mathbb E[Z_n(0)/\sqrt n]=z$, la parte hasta un nivel fijo $a_0>0$ pequeño aporta a lo sumo $a_0 C_K z$ y la posterior a un nivel $a_1$ grande a lo sumo $C'_K z/a_1$ por el segundo momento. Por tanto la probabilidad del intervalo $[a_0,a_1]$ es $\ge k_K z$ y se tienen los minorantes. Si $z\ge1$, la segunda norma de $Z_n(0)/\sqrt n$ es a lo sumo $z+C_K$ por (EspP). Cauchy–Schwarz da $p_n\ge z^2/(z+C_K)^2$. Para $z\ge1$, (EspP) acota además todas las normas de orden fijo de $Z_n(0)/\sqrt n$ por $C_{K,a}z$, y Paley–Zygmund da probabilidad uniformemente positiva de superar $z/2$. En conjunto $\mathbb E[(Z_n(0)/\sqrt n)^a]\asymp_{K,a} z(1+z)^{a-1}$ para todo $a>0$. Esto termina la prueba.

**Orden de las dependencias.** (Corto) usa los controles críticos posteriores al Objetivo 1 y se refiere a la cola opuesta a (ColaFinal). No se lo puede usar para iniciar la demostración de (PresionFinal). El único paso de uniformización de una constante dependiente de $\delta$ fue la absorción en §3, siempre dentro de cada pareja de pendientes.
