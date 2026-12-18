# Cancelaciones cuando se cambia el nivel de ocupación

## 1. La suma con signos

Trabajamos con una semilla y $N_j=H^+_{0,T}(0,j)$ para $|j-cT|\le L_0 B^2$, $B=T^{1/3}$, $b_0=\sigma B$ bajo (CU) y en compactos interiores. En una lista, con posibles repeticiones, escribimos los índices en orden $j_1\le\cdots\le j_m$ y ponemos
$$
       d_a=j_a-j_{a-1}\ (a\ge2),\qquad
       W_m=\prod_{a=2}^m\frac{B}{\sqrt{1+d_a}},\qquad W_0=W_1=1.
$$
Sean $B^{-1}\le\delta\le1$, y para cada posición una función $\psi_a$ de un entero, de suma cero, con $\sum_k|\psi_a(k)|\le C$ y diámetro de soporte a lo sumo $C\delta B$. Llamamos aislada a una posición si todas las demás distan de ella más que $B^2\delta^{1/8}$. Sea $p$ su número. Entonces
$$
          \left|\mathbb E\prod_{a=1}^m b_0\psi_a(N_{j_a})\right|
                             \le C_m W_m\,\delta^{p/16}.
 \tag{SumaAislada}
$$
Basta la suma cero y el diámetro prescrito en las aisladas. En todas las demás se admite cualquier función de primera norma acotada. Para ello y para las repeticiones vale siempre la cota sin $\delta^{p/16}$ por (MasaCercana) de [cercanos](cercanos.md). En efecto agrupando iguales hay una potencia adicional de $b_0$ por repetición y los índices distintos tienen huecos de al menos uno. Aplicamos (MasaCercana) a cada asignación de enteros coherente y sumamos los módulos. Cabe suponer $p\ge1$ y $\delta$ suficientemente pequeño según los parámetros fijos.

## 2. Copias independientes en los tubos finales

Tomemos $U=\delta^{-\theta}$ con $\theta$ suficientemente pequeño, menor que $1/32$. Para los intervalos de [anillos](anillos.md) usamos $b_k=r_k^{1/3}$ sólo con $k\ge1$ y mantenemos $b_0=\sigma B$ como unidad global. Escojamos $l\ge1$ con
$$
               B\delta^{1/8}\le b_l<2^{1/3} B\delta^{1/8}.
$$
Se cumple $l+2\le M(U)$ para $\delta$ pequeño, ya que $B\ge\delta^{-1}$. En el intervalo $[T-r_l,T]$ trazamos alrededor de la recta de llegada de cada aislada un tubo de radio $C_* U b_l^2$. Son disjuntos y con holgura frente a las rectas de las demás consultas porque $U b_l^2\le C B^2\delta^{1/4-\theta}$. Para cada aislada completamos el ambiente original en su tubo con una copia fresca independiente fuera del tubo durante ese intervalo. Para las no aisladas usamos un ambiente común que conserva los relojes originales **fuera** de los tubos y usa otra copia nueva dentro de su unión. Todos conservan el pasado hasta $T-r_l$. Condicionalmente en ese pasado, los ambientes del tramo final de las distintas aisladas son independientes entre sí y del ambiente del grupo restante.

En los nuevos ambientes usamos los valores originales de $H^+$ para las no aisladas, calculados ahora en su copia. Para cada aislada imponemos dos restricciones. El camino debe estar a distancia $\le C_1 U b_l^2$ de su recta de llegada en **ambos** tiempos $T-r_l,T-r_{l+1}$. Tomamos el máximo crudo, con prueba igual a cero si falta acceso. Denotamos todos estos nuevos valores por $\widetilde N_a$. No se imponen restricciones entre los cortes.

Sea $E$ la unión de los fallos de (AnillosElegidos) para todos los pares consultados en el ambiente original y el correspondiente nuevo, con índices $l,l+1,M(U)$. Su cubierta por fallos de un solo intervalo tiene suma de probabilidades $\le C_m e^{-d U^3}$. Fuera de $E$ hay igualdad de los valores consulta por consulta, tomando $C_1$ de acuerdo con (Anillos) y $C_*$ suficientemente mayor. En efecto todos los ganadores de las dos muestras se transportan en su tramo final, y los ganadores de las aisladas satisfacen las dos restricciones. La contribución en la esperanza original sobre $E$ es $\le C_m W_m e^{-d' U^3}$ por (MasaExcepcion) y la agrupación del §1.

## 3. Por qué se recorta en dos cortes

Demostramos que la esperanza con los nuevos valores, en módulo dentro de la integral sobre $E$, cuesta $\le C_m W_m e^{-d''U^3}$. Separamos la cubierta en los fallos de $I_l$ y todos los demás. En cada grupo queda libre uno de los dos intervalos de duración $r_l/2$. En el primer grupo dejamos libre todo $[T-r_{l+1},T]$ y en el segundo $I_l$. Condicionamos en todos los relojes salvo los que forman los ambientes nuevos de las aisladas en el intervalo libre. Dado que los tubos son deterministas, se dejan libres precisamente las porciones independientes utilizadas en la construcción de esos ambientes, en los originales y en las copias auxiliares. Los valores de las no aisladas y el evento de fallo del grupo están fijos. Así la opción del primer grupo termina en la propia llegada. Ambas opciones tienen duración $r_l/2$ y sus caras de radio $C_1 U b_l^2$ o reducidas a un punto, con los precios de las restricciones restantes incorporados en los datos exteriores. Este es el motivo de los dos cortes.

Como en [cercanos §4](cercanos.md), la probabilidad condicional de cada valor entero en la opción elegida es a lo sumo $C U^2/b_l$ y estas estimaciones se multiplican entre las aisladas. Para las no aisladas aplicamos (MasaExcepcion) sumando sobre la misma cubierta de $E$ en sus ambientes. Si el grupo está vacío basta el costo de $E$. El resultado es
$$
              C_m (U^2 B/b_l)^p\, W_{\rm resto}\, e^{-d' U^3}
                           \le C_m W_m e^{-d'' U^3},
$$
donde $W_{\rm resto}$ se calcula con la sublista de las no aisladas. La agrupación de fallos en dos sucesos permite aplicar (MasaExcepcion) una sola vez por grupo y evita un factor por la cantidad de intervalos. El paso a $W_m$ usa que al suprimir un índice sólo se quita un factor acotado inferiormente y, en el interior, se alarga el hueco del otro. La pérdida polinómica en $\delta^{-1}$ se absorbe en el exponencial.


## 4. Cancelar en el segundo intervalo

Para la esperanza de las copias sin restricción al fallo dejamos ahora libre, en los ambientes de las aisladas, todo el intervalo $[T-r_{l+1},T]$. Las alturas de las no aisladas están fijas en este condicionamiento. Para cada aislada se tiene un problema con lista de precios de entrada arbitraria en radio $C_1 U b_l^2$, proveniente del primer corte y de los relojes hasta el segundo, y destino único. Si no hay precio finito la prueba vale cero. En caso contrario usamos (Inversion) de [bandas](bandas.md) a escala $b_{l+1}$ y $L=\delta^{-1/4}$, con $\beta=3/4$ y con la corrección de los precios de [cercanos §4](cercanos.md). En efecto $L\le\pi b_{l+1}/8$ si $\delta$ es pequeño y $C U\le L^\alpha$ tomando $\theta<\alpha/4$ estrictamente para ese resultado. Todos los valores finitos son enteros.

La diferencia entre dos probabilidades condicionales de masa en enteros del soporte de $\psi_a$ es a lo sumo
$$
       \frac C{b_{l+1}}\left(L^{-3/4}+
                           L^2\delta B/b_{l+1}\right)
              \le \frac C{b_{l+1}}
                         (\delta^{3/16}+\delta^{3/8}).
$$
Se ha usado la cota $C L^2$ de la derivada del núcleo. Se resta una de las masas contra la suma cero y se multiplica por $b_0$, de modo que cada aislada cuesta a lo sumo $C\delta^{1/16}$. La independencia condicional da el producto. Para las no aisladas integramos los módulos con (MasaCercana) como en §1. Las dos contribuciones del evento $E$ se absorben en la cota resultante, lo que prueba (SumaAislada).

