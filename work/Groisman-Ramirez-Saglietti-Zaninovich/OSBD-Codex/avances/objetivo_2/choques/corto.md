# Precio en la escala característica

## 1. Control de momentos a separaciones pequeñas

Conservamos las variables de [seguir](seguir.md). Admitimos también $\delta=0$ con la ley puntual $\Pi_\rho$, $b=c=v'(\rho)$, $\bar v=v(\rho)$, $\bar\rho=\rho$ y $V=0$. Siguen valiendo (AlturaChoque), los momentos de $D_{X(t)}(t)$ y los incrementos estacionarios por las mismas demostraciones. Si $t\ge1$ y $\delta^3t\le A$ fijo, para $p\ge1$ se tiene
$$
        \|X(t)-bt\|_p\le C_{A,p}t^{2/3},\qquad
                    \|Y(t)\|_p\le C_{A,p} t^{1/3}.
 \tag{MomentoCorto}
$$
Para $0\le t\le1$ ambos supremos en ese intervalo tienen momentos de todos los órdenes uniformes. En particular (MediaChoque) vale también a $\delta=0$ proyectando el resultado sobre $Y$ y usando $\mathbb E X(t)=ct$ por [infinita](../microscopico/infinita.md). En efecto la media de $Y$ es aditiva y (MomentoCorto) da crecimiento sublineal.

La primera desigualdad es (ColaPosicion) de [colas](../microscopico/colas.md) con cambio de centrado de velocidad $\le C\delta$. Para el control a tiempos acotados, $X$ es creciente y $X(1)$ se domina en ley por Poisson de media uno. Para $0\le s\le1$ y $0\le j\le n$, los extremos en tiempo cero y uno acotan $h^-_j(s)$ por monotonía. La entrada en $[-n,n]$ tiene máximo en módulo de norma $p$ a lo sumo $C_p(1+n)$ por (ColaUnidad). En duración uno, el cono de dependencia hacia el pasado desde $j$ supera una distancia $m$ a coste a lo sumo $1/m!$, por la cadena ordenada de relojes requerida. Si su radio es $\le m$, el valor en $j$ se acota por el máximo inicial sobre $[j-m,j]$ más el total de marcas en esas filas hasta tiempo uno. Por (ColaUnidad), los momentos de Poisson y Cauchy–Schwarz sumado sobre los valores de ese radio, resulta $\|h^-_j(1)\|_p\le C_p(1+j)$. Esta cota polinómica, la de tiempo cero y la cola factorial de $X(1)$ bastan, sumando sobre $j$ con el indicador $X(1)\ge j$. Con el mismo argumento en $(0,t]$, usando $t^m/m!$ y Poisson de media $t$, se obtiene la cota
$$
          \left\|\sup_{0\le s\le t}|Y(s)|\right\|_p
                        \le C_p (1+t)^{C_p},\qquad t\ge1.
$$
En esta última suma sólo se usa la cola de los radios y del avance para niveles mayores que $3e t$, donde es exponencial.

Para $1\le u\le a t^{1/3}$ con $a$ suficientemente pequeño fijo, mostraremos
$$
            \mathbb P\{|Y(t)|>C_A u^2t^{1/3}\}\le C_A e^{-d_A u^3}.
 \tag{PrecioCorto}
$$
En las unidades $x=i/t^{2/3}$ e $y=(j-ct)/t^{2/3}$, $c=v'(\bar\rho)$, basta $|y|\le u$ por (ColaPosicion). Para el premio desde $x$ a $y$, centrado por $\bar\rho$ y $v(\bar\rho)$ y dividido por $t^{1/3}$, (TechoRecta) y (PisoCaja) de [techos](../cuantitativo/techos.md) dan el techo $C u^2-k u|x|$ y el piso $-C u^2$ desde $x=0$, para todos esos destinos salvo el costo anunciado. Se absorbieron redondeos y factores de escala acotados y separados de cero. Para la entrada $(h^-_i(0)+\bar\rho i)/t^{1/3}$ basta el mayorante $C u^2+(k/2)u|x|$, que se obtiene para $u$ grande según $A$ sumando (ColaUnidad) en radios $\lceil 2^m u t^{2/3}\rceil$ a umbrales proporcionales a $2^m u^2t^{1/3}$. El exponente es al menos $d2^m u^3$ y la deriva en esas unidades es a lo sumo $A^{1/3}|x|/2$. Por la fórmula variacional se obtiene la cota del precio en todos los destinos del intervalo. El costo de cambiar $v(\bar\rho)$ por $\bar v$ es $\le C\delta^2t\le C_A t^{1/3}$. Esto prueba (PrecioCorto), aumentando las constantes para los $u$ acotados. Para el momento de orden $p$ se integra la cota hasta el último nivel, usando luego la cota polinómica en norma $2p$ con Cauchy–Schwarz y el fallo $\le C e^{-dt}$ allí. Así se obtiene (MomentoCorto).

## 2. Una cota común para el régimen difusivo

Para $\delta>0$, $p\ge1$ y $t\ge1$, por [seguir](seguir.md) y §1,
$$
   \|V(t)\|_p\le C_p\sqrt{\delta t},\qquad
   \|Y(t)\|_p\le C_p(\sqrt{\delta t}+t^{1/3}).
 \tag{IncrementoChoque}
$$
En efecto para $\delta^3t\le1$ se usa $\delta t^{2/3}\le\sqrt{\delta t}$. Por estacionariedad las cotas se aplican a cualquier incremento en un intervalo determinista de esa duración.
