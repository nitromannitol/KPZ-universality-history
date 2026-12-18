# Una estimación exponencial para la martingala inversa a partir de una sola conexión

**Sin (CU).** Se trabaja con $z$ en un compacto de $(-\infty,r_*)$ y $j_z=v(z)$. Se usarán precios adicionales, y las constantes serán uniformes en ese compacto. Sea $V_z(A)$ la media de $\max_i(A_i+h_i)$ en la ley ordinaria $\mu_z$, con $h_0=0$, para una lista determinista con soporte viable finito no vacío. Fuera del soporte el precio es $-\infty$. Para $A_s$ obtenido propagando los premios hacia el pasado por tiempo $s$, [UnDestino](conectores.md) da la martingala
$$
       M_s=V_z(A_s)-V_z(A)-j_zs ,
$$
cuyos saltos están entre cero y $j_z$. En esta nota la martingala se estima a la escala de la pérdida de **un solo desplazamiento**. La posibilidad de empezar en cualquier lista de soporte acotado en tamaño permite repetir la estimación tras tiempos de parada.

## 1. Trasladar el perfil de prueba

Sea $b$ grande, $m$ entero con $m/b$ en un compacto interior de $(0,1)$, y
$$
         B\ge 1+\|(b j_z-zm-H^+(b,m))^+\|_1 .
$$
Si la lista $A$ tiene a lo sumo $b^4$ términos finitos, entonces
$$
                         \mathbb E |M_b|\le C B .
 \tag{ListaDesplazada}
$$
En efecto escribamos $\xi$ para la altura de una entrada de ley $\mu_z$ independiente de los relojes. La cantidad $\max_i(A_i+\xi_{i-m})$ tiene media $V_z(A)+zm$ por traslación. Elegimos un índice $x$ del máximo por la entrada solamente. En el cálculo de $V_z(A_b)$ se puede usar el camino desde $x-m$ hasta $x$ en caso de acceso. Si falta, se usa la vertical en $x$, con premio no negativo y con altura de partida $\xi_x$. Condicionalmente en los relojes restamos el máximo trasladado y $bj_z-zm$, y por convexidad de la parte negativa resulta
$$
 \mathbb E M_b^-\le
    \mathbb E(bj_z-zm-H^+(b,m))^+
     +C e^{-d b}\left(b+\sum_{i:A_i>-\infty}
                                      \mathbb E|\xi_{i-m}-\xi_i|\right).
$$
El primer término usa que, dada la entrada, la ley de la conexión en $x$ es la de cualquier fila prescrita. El segundo usa la misma independencia para la probabilidad de falta de acceso y no supone que el gradiente en el índice elegido sea ordinario. Es acotado por los momentos de un sitio. El centrado da (ListaDesplazada).


## 2. Oscilación en varios tramos

Sea $T\ge b$ con $b\ge T^{2/3}$, y supongamos $A$ apoyada en un intervalo de a lo sumo $T^2$ filas. Para $0<L\le 3T$, $n=\lceil L/b\rceil$,
$$
     \mathbb P\{\sup_{s\le L}|M_s|>x B\sqrt n\}
        \le C e^{-d x}+C e^{-d T^2}
                   \qquad (x\ge0).
 \tag{OscilacionLista}
$$
Sin el segundo término, el argumento vale para la martingala detenida al salir del intervalo inicial ampliado en $\lceil T^2\rceil$ filas por lado. La salida antes de $3T$ tiene probabilidad $\le C e^{-dT^2}$, pues para mover el extremo izquierdo son necesarias esas llegadas en orden prescrito. El derecho no avanza.

Llamemos $\widetilde M$ a la martingala detenida. En cada tiempo de parada $\tau\le L$, la esperanza condicional del módulo del cambio hasta cualquier tiempo de parada entre $\tau$ y $\tau+b$ está acotada por $C B$. En efecto, si aún no se ha salido, se continúa **sin detener** durante $b$ desde la lista actual, cuyo tamaño es menor que $b^4$ para $T$ grande. Se usa la propiedad fuerte de Markov de los relojes y (ListaDesplazada), y se vuelve al tiempo de parada deseado, o a la salida si fue anterior, por Jensen condicional y muestreo opcional. La martingala es integrable en segunda media en cada horizonte acotado por la suma de cuadrados de sus saltos potenciales $\le j_z^2$. Esto justifica el muestreo.

Dividimos $[0,L]$ en $n$ tramos de duración a lo sumo $b$. En un tramo, desde su comienzo o desde cualquier parada dentro de él, la probabilidad condicional de que la martingala detenida cambie en módulo por $2CB$ antes de su fin es a lo sumo $1/2$, parando al alcanzar esa distancia. Se aumenta $C$ si hace falta. Por repetición y porque el exceso en cada llegada es a lo sumo $j_z$, el supremo de la oscilación desde el comienzo del tramo tiene cola exponencial en unidades de $B$, condicionalmente en el pasado. El incremento $U$ de $\widetilde M$ en el tramo tiene media condicional cero. Por Taylor, para $|\theta|B\le d_0$,
$$
   \mathbb E(e^{\theta U}\mid\text{comienzo del tramo})
                                \le\exp(C_0\theta^2 B^2).
$$
Se itera sobre los $n$ tramos y se aplica la desigualdad maximal a la exponencial de cada signo en todo el intervalo, con $|\theta|=d_0/(B\sqrt n)$. Esto da la afirmación.

También se puede quitar el segundo término de (OscilacionLista) con otro $C,d$. En efecto (MGInterior) de [presión subcuadrática](subcuadratica.md), a parámetro fijo pequeño de cada signo y con Doob hasta $\lceil 3T\rceil$, da para el máximo sin detener la cota $2\exp(C_1 T-d_1 x B\sqrt n)$. Para $x\ge T^2$ basta ésta y para $x<T^2$ se absorbe el término de salida en el primero.


## 3. Lectura hacia ambos extremos

Si la lista sólo da premio cero en una fila, por Jensen el exceso afín con ese destino a duración $s$ se acota por $M_s$ en los mismos relojes. El máximo afín permite todos los orígenes. En consecuencia el supremo de los excesos a tiempos de partida variables con destino fijo satisface (OscilacionLista) sin término adicional.

Para el origen fijo y tiempo de llegada variable se usa la inversión de las listas de puntos de [presión §1](../presion.md). Con $H$ el premio de origen $i$ y destino $y$, $y>i$, el camino invertido, negando los índices e invirtiendo el tiempo, se puede empezar en $-y$ y terminar en $-i$ o $-i-1$. En efecto la lista original de cobros tiene primer índice $i$ o $i+1$, último $y$ y pasos de cero o uno. Al invertir queda una lista válida de cobros en la otra dirección, permitiendo omisiones verticales. Si $y=i$ se usa la vertical, incluida la lista vacía. La diferencia entre los términos de precio es a lo sumo $|z|$. Por lo tanto basta el máximo de dos pruebas a destino fijo en los mismos relojes transformados más $|z|$. A tiempos intermedios variables se puede usar el supremo sobre cortes en un denso numerable y sus límites laterales. Si el extremo final variable cobra una marca, al invertirla puede quedar justo en el extremo abierto de partida. Se prolonga por una vertical de duración $\epsilon\downarrow0$ para incluirla, salvo marca en el extremo determinista del horizonte, de probabilidad cero. En las aplicaciones se podrá partir una trayectoria justo antes o justo después de una marca sin contarla dos veces.

