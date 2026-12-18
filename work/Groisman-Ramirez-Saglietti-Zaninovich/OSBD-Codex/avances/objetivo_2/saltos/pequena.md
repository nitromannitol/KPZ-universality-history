# Saltos pequeños y separación de cambios de pendiente hasta una unidad

## 1. Estimaciones

Bajo (CU) tomamos equilibrios ordinarios simultáneos en la recta en un tiempo fijo y un bloque de $n\ge1$ gradientes desde un sitio fijo. Fijamos dos pendientes $\rho<\rho+\delta$ en un compacto interior y ponemos $z=\delta\sqrt n$. Como en [saltos del tomo II](../paisaje/saltos.md), $Z_n$ es el incremento del total de gradientes entre las dos pendientes, $N_n$ el número de pendientes distintas de salto del bloque en el intervalo y $m_j$ sus masas. Se cuentan pendientes sin multiplicidad, usando las versiones laterales. Casi seguramente $N_n$ es finito y $\sum_j m_j=Z_n$.

Existen $b,d>0$ localmente uniformes tales que para $0<\theta\le1$ se cumple
$$
   \boxed{\quad
       \mathbb P(0<Z_n\le\theta\sqrt n)
          \le\mathbb E\#\{j:0<m_j\le\theta\sqrt n\}
          \le C z\theta^b .
          \quad}
 \tag{PequenaPotencia}
$$
Para $0<z\le1$ se tiene
$$
                  \mathbb E(N_n-1)^+\le C z^{1+d}.
 \tag{SeparadosPotencia}
$$
Ambas mejoran las estimaciones cualitativas de [saltos §§1–2](../paisaje/saltos.md). En particular no hay una restricción de orden de límites ni una excepción que dependa sólo del tamaño del bloque.

## 2. La estimación para la masa total

Basta $\theta$ suficientemente pequeño, por (Numero). Si $\theta\sqrt n<1$ no hay masa en ese rango. Supongamos entonces $n\ge\theta^{-2}$ y usemos (IntercambioPotencia) de [pérdidas](perdidas.md) con $\epsilon=1/2$. Fijamos $0<\gamma<a_1/10$ para el $a_1$ de esa nota. Tomemos
$$
    r=\theta^{1/300},\quad D_0=r^{-\gamma},\quad
           L=\lceil D_0^6\rceil,\quad R_0=L n,\quad T=R_0^{3/2}.
$$
En particular $T\ge r^{-900}$. Primero suponemos $z\sqrt L\le1$.

Promediamos el suceso en los bloques $(x,x+n]$ con $0\le x<R_0$ entero. Usamos el instante $-T$ para el dato inicial de las dos trayectorias inferiores elegidas por pendiente y destino. Las exteriores son la de pendiente mayor hacia $x$ y la de menor hacia $x+n$. Por (Fuera) y (Corto) de [bloque](../bloque.md), exigir masa positiva y fallo de localización de los dos orígenes exteriores cuesta a lo sumo
$$
                        C_q D_0^{-q}\sqrt{D_0 L}\, z.
$$
En efecto $D_0 R_0/T=o(1)$, $\delta T\le R_0$ y la constante de (Corto) está ya probada. Fuera de este fallo los cuatro orígenes están en la ventana común $W$ de radio $C D_0 R_0$ en torno a $-cT$, $c=v'(\rho)$. Usamos el orden en los destinos y el orden opuesto en las pendientes de los predecesores inferiores. En una marca de la fila $i$ se toma el predecesor $i-1$ para $\eta_i\ge0$, y el gradiente crece con la pendiente. Los centros característicos difieren en a lo sumo $C\delta T$.

Recortamos las dos entradas a $W$ y centramos ambas con $\rho$. La pendiente menor da $f$ y la mayor da $g$ en la notación de [intercambio](intercambio.md). En el éxito de localización se conservan los cuatro elegidos, pues los elegidos sin recortar están admitidos. Por (Rastro) de [bloque](../bloque.md) la masa positiva implica que los exteriores están estrictamente ordenados en todos los tiempos y que al tiempo $-T$ la diferencia de las dos alturas en $W$ no es constante. Esta última condición, que llamamos $U$, se lee antes de la losa y cuesta a lo sumo $C\sqrt{D_0 L}\, z$ por (Corto).

En cada entrada recortada se agrupan los destinos con acceso de $[0,2R_0]$ por la posición del elegido a tiempo $-T/2$. Por orden y (RamasD), como en [bloque §3](../bloque.md), condicionalmente en el pasado el número esperado de $x$ cuyos dos destinos tienen acceso y cruzan un cambio de grupo es $\le C n D_0$. Aquí se divide la ventana inicial en $O(D_0)$ celdas de ancho $R_0$ con dirección entre centros en el compacto ampliado. Cada frontera de grupo cuenta para a lo sumo $n$ valores de $x$. Por lo tanto el costo promedio de cualquiera de las dos entradas con prefijos distintos, incluyendo $U$, es a lo sumo
$$
                       C (D_0/L)\sqrt{D_0 L}\, z .
$$
En lo que queda, por consistencia del desempate, se tienen los dos prefijos comunes hasta la mitad. La pérdida de intercambio de la suma es exactamente $Z_n(x)/(\sigma\sqrt{R_0})$ en unidades centradas, pues las constantes de las dos entradas y los centrados de los destinos se cancelan. Para el suceso a estimar está entre cero y $C\theta/\sqrt L\le r^{120}$. Tras trasladar las filas por un entero próximo a $cT$, los radios en las unidades de $\tau R_0$ son $\le C(D_0+1)$ y el inverso de la separación final es $\tau L$. Ambos son $\le r^{-a_1}$ para $r$ pequeño. Por (IntercambioPotencia) la prueba en las entradas recortadas, dado el pasado y para cada $x$, cuesta $\le C r^{3/2}$. Se olvidó el éxito de localización al realizar las dos estimaciones condicionales.

En suma,
$$
    \mathbb P(0<Z_n\le\theta\sqrt n)
       \le C z\sqrt{D_0 L}\left(D_0^{-10}+D_0/L+r^{3/2}\right)
       \le C' z r^\gamma .
$$
Usamos $\sqrt{D_0 L}\le C D_0^{7/2}$ y $\gamma$ pequeño fijo. Esto vale en el rango $z\sqrt L\le1$, con $b=\gamma/300$.


## 3. Saltos individuales y momentos

Para cualquier $z$ partimos el intervalo de pendientes diádicamente hasta que cada subintervalo esté en el rango anterior. Sumando el resultado del §2 la esperanza de la cantidad de subintervalos con masa total positiva $\le\theta\sqrt n$ es $\le C z\theta^b$. Al refinar aún más, esa cantidad se estabiliza casi seguramente en la cuenta de saltos pequeños por la finitud de los saltos y su ausencia en los puntos prefijados. Esto se usa para cada $n$ fijo con cotas independientes de $n$. Por Fatou se obtiene la última desigualdad de (PequenaPotencia). La primera se sigue por positividad.

Tomamos ahora $\theta=z^{1/6}$ para $0<z\le1$. Por (GrandesCerca) de [masa](masa.md) el exceso sobre uno de los saltos grandes, en parte positiva, tiene esperanza $\le C z^{1+1/8}$. Sumando la cuenta de los pequeños se obtiene (SeparadosPotencia) con $d=\min(b/6,1/8)$.

Dos consecuencias sin reordenar los límites son, para $0<u<b$ y $0<v<d$,
$$
 \begin{aligned}
   \mathbb E\sum_{j=1}^{N_n}(m_j/\sqrt n)^{-u}&\le C_u z,\\
   \mathbb E[N_n^{1+v}\mathbf1_{\{N_n\ge2\}}]&\le C_v z^{1+d}
                                                   \quad(0<z\le1).
 \end{aligned}
 \tag{MomentosSaltos}
$$
La primera se obtiene por capas diádicas de masas hasta $\sqrt n$ y (Numero) por encima. Para la segunda dividimos el intervalo en $M$ subintervalos iguales. Se tiene $(N_n-M)^+\le\sum_{i=1}^M(N_{n,i}-1)^+$ donde las cuentas son las de cada subintervalo. Su esperanza se acota por $C z^{1+d} M^{-d}$. Sobre $N_n>2M$ esto controla en media $N_n/2$, y se suman las capas $M=2^k$, cubriendo también $N_n=2$ con (SeparadosPotencia).

Bajo la ley ordinaria condicionada a $Z_n>0$, para $0<z\le1$ se obtiene además
$$
            \mathbb E[(Z_n/\sqrt n)^{-u}\mid Z_n>0]\le C_u ,
$$
por (Corto) y la primera cota de (MomentosSaltos). Para los momentos positivos ya se disponía de (MasaCorta).

