# Una martingala para precios de llegada

## Masa total de las respuestas

Sea $z=r(c)$ un precio realizado en alguna dirección interior y $j_z=v(z)$. Sólo necesitamos que $z$ sea acotado y que existan los equilibrios ordinarios integrables usados a continuación. En particular
$$
 \mathbb E_{\mu_z}|\eta_0|=2(j_z-1)-z
$$
está acotada uniformemente en tales precios. Para una lista $A$ de soporte viable finito no vacío, completada por $-\infty$, escribimos
$$
 V_z(A)=\mathbb E_{\mu_z}\max_i\{A_i+h_i\},\qquad h_0=0 .
$$
Sea $A_s$ el resultado de propagar $A$ hacia el pasado por $s$. Por cada marca inversa de $i$ se aplica $R_i$, que sustituye $A_i$ por $1+A_i$ y $A_{i-1}$ por $\max(A_{i-1},1+A_i)$ usando los valores previos. Es la operación adjunta de actualizar $h_i$ en el máximo. Para $p_i(A)=V_z(R_i A)-V_z(A)$,
$$
                   p_i\ge0,\qquad \sum_i p_i=j_z .
 \tag{Masa}
$$
En efecto en la evolución directa sin reanclar, la media del máximo a lista fija aumenta en $j_z t$ por estacionariedad de las diferencias y la media de la altura de cero. Sólo los relojes en el soporte modifican directamente el máximo. Su incremento está acotado por $f(\eta_i)$ y su media a cada tiempo fijo es $p_i$ por estacionariedad. La compensación prueba (Masa).

En la filtración de los relojes revelados hacia atrás,
$$
                  M_s=V_z(A_s)-V_z(A)-j_zs
 \tag{Martingala}
$$
es una martingala de saltos entre cero y $j_z$, con tasa de variación cuadrática predecible $\sum p_i^2\le j_z^2$. Se localiza en el número de marcas efectivas y la cota de segundo momento permite retirar el corte, pues el alcance implica no explosión. La deriva relativa de su exponencial de parámetro $\theta$ es
$$
         \sum_i(e^{\theta p_i}-1-\theta p_i)
                  \le e^{\theta j_z}-1-\theta j_z .
$$
La desigualdad se sigue por convexidad y (Masa) para ambos signos. Descontamos esta tasa y usamos Fatou al quitar el corte. Para la lista de único valor cero en la fila cero, $V_z(A_s)\ge W_s(z)$ por Jensen en la entrada. Se deduce
$$
 \mathbb E e^{\theta(W_s(z)-j_zs)}
           \le \exp\{s(e^{\theta j_z}-1-\theta j_z)\},\qquad\theta\ge0 .
 \tag{Techo}
$$

## Traslación de una entrada de prueba

Para $b$ grande y $m/b$ en un compacto interior de direcciones, supongamos
$$
         B_1\ge 1+\mathbb E(b j_z-zm-H^+_{0,b}(0,m))^+ .
$$
Si $A$ tiene a lo sumo $b^4$ entradas finitas, $\mathbb E|M_b|\le C B_1$. Para verlo tomemos una entrada $\xi$ de ley $\mu_z$ anclada en cero, independiente de los relojes. Por traslación la media de $\max_i(A_i+\xi_{i-m})$ es $V_z(A)+zm$. Elegimos un índice $x$ del máximo por la entrada sola. En $V_z(A_b)$ usamos la conexión de $x-m$ a $x$ si hay acceso. Si falta, usamos la vertical desde $x$ con premio no negativo. Restamos el máximo trasladado y $bj_z-zm$ y usamos Jensen para la parte negativa al promediar la entrada. Así
$$
 \mathbb E M_b^-\le
 \mathbb E(bj_z-zm-H^+_{0,b}(0,m))^+
       +Ce^{-d b}\left(b+\sum_{i:A_i>-\infty}
                             \mathbb E|\xi_{i-m}-\xi_i|\right) .
$$
Dada la entrada, la ley de la conexión es la de cualquier fila fija. El gradiente del sitio elegido podría estar sesgado. La suma sobre el soporte lo evita. Es $O(b^5)$ y el centrado prueba la cota.


## Oscilación en tramos

Sean $T^{2/3}\le b\le T$, $0<L\le3T$, $n=\lceil L/b\rceil$. Si $A$ está apoyada en un intervalo de a lo sumo $T^2$ filas,
$$
 \mathbb P\{\sup_{s\le L}|M_s|> xB_1\sqrt n\}\le C e^{-d x},
                     \qquad x\ge0 .
 \tag{Oscilación}
$$
Detenemos al salir del intervalo inicial ampliado en $\lceil T^2\rceil$ filas por lado. La salida antes de $3T$ requiere esa cantidad de anillos sucesivos del borde izquierdo y cuesta $\le C e^{-d T^2}$. Desde una parada anterior a la salida quedan menos de $b^4$ filas viables para $T$ grande. Por la propiedad fuerte de Markov continuamos desde esa lista sin detener durante $b$. La cota anterior y Jensen condicional por muestreo opcional acotan por $C B_1$ la media condicional del módulo del cambio de la martingala detenida hasta cualquier parada a distancia $\le b$.

En cada uno de $n$ tramos consecutivos de longitud $\le b$, desde cualquier parada del tramo la probabilidad condicional de alcanzar distancia $2CB_1$ antes del fin es $\le1/2$ por la cota aplicada a esa primera llegada. Reiniciando y usando que el exceso en cada paso es $\le j_z$, el supremo desde el comienzo del tramo tiene cola exponencial condicional en unidades de $B_1$. El incremento $U$ de la martingala detenida tiene media condicional nula, luego por Taylor su momento exponencial condicional está acotado por $\exp(C_1\theta^2 B_1^2)$ para $|\theta|B_1\le d_1$. Iterando y usando la desigualdad maximal para las dos exponenciales en todo el intervalo a $|\theta|=d_1/(B_1\sqrt n)$ se obtiene (Oscilación) con el costo adicional de la salida. Para $x<T^2$ se absorbe en la misma cota. Para $x\ge T^2$ se aplica la cota de deriva exponencial a parámetro fijo de ambos signos sin detener y la desigualdad maximal, con costo $\le2\exp(C_2T-d_2 x B_1\sqrt n)$.

Con $Z_z=W+z\Delta i-j_z\Delta t$ para un camino, (Oscilación) controla también la parte positiva de su supremo a **destino fijo** y tiempo inicial variable, pues por Jensen está dominada por el supremo de la martingala desde una sola fila. Para **origen fijo** $i$ y tiempo de llegada variable, reflejamos filas e invertimos el tiempo. La lista original de cobros de una trayectoria hasta $y$ empieza en $i$ o $i+1$, termina en $y$ si no es vacía, y tiene pasos de cero o uno. La lista invertida se puede cobrar desde $-y$ hasta $-i$ o $-i-1$, permitiendo permanencias adicionales. La diferencia de términos de precio es a lo sumo $|z|$. La lista vacía usa la vertical. Por ello bastan dos destinos fijos en la imagen, absorbiendo $|z|$ en las constantes. En un extremo variable que cobre una marca, al invertir puede quedar en el borde abierto. Se prolonga por permanencia una duración que decrece a cero, salvo marca en el borde determinista del horizonte, suceso nulo. El supremo incluye por aproximación los cortes laterales de las marcas y se obtiene con tiempos densos numerables y sus límites. El proceso adaptado a la lectura inversa se toma por derecha, lo cual no altera las lecturas deterministas.

