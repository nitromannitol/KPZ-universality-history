# 141 · Forzar un déficit simultáneo en la escala de fluctuación

15 de diciembre de 2026, versión 1. BD clásico bilateral de tasa uno en la recta, adhesión lateral, ley ordinaria de los relojes con retornos. Trabajamos en compactos interiores de precios con ampliaciones y $c=v'(q)$. Estudiamos los pisos de cola y la separación de las leyes condicionales a escala KPZ. No se usa una función de grandes desviaciones ni se prolonga el estudio de las presiones. Usamos 001 y 002 v2, 085 v1 §6, 088 v1 §6, 089 v1 §§1–2 y la asociación de §5, 090 v1 §1 hasta (641), 091 v1 §§1–3, 135 v1 §§3–5 y 139 v1 §§1–2. Para la comparación final usamos también 109 y 140 v1.

## 1. Una franja con una punta libre

Sea $B_s=\sigma_s(q)$, $L_s=B_s^2$, con las relaciones (620) y (654). Para una trayectoria $\pi$ con extremos $(i,s),(j,t)$ escribimos
$$
       Z(\pi)=P(\pi)+q(j-i)-(t-s)v(q),\qquad
       d(\pi)=|j-i-c(t-s)| ,
$$
donde $P(\pi)$ cuenta las permanencias cobradas. La posición transversal es $i-cs$. Se conserva $-\infty$ al maximizar sin acceso. Las fechas y sitios de las consultas de una ventana pueden elegirse después de ver los relojes.

En una losa determinista de duración $u$ grande y para cualquier intervalo transversal $I$ de largo $L_u$, hay constantes $a,b,p_0>0$ tales que
$$
 \mathbb P\left\{\sup_{\pi}
             \left(\frac{Z(\pi)}{B_u}+a\,\frac{d(\pi)}{L_u}\right)
                        \le-b\right\}\ge p_0 .
 \tag{1017}
$$
El supremo recorre los caminos que usan la duración entera y tienen **al menos una** punta en $I$. Ésta puede ser la primera o la última.

Para verlo, supongamos primero que ambas puntas están en una ampliación fija de $I$ por $R L_u$ a cada lado. Por traslación y redondeo se puede estudiar una caja fija de $\mathcal H_u$ en las coordenadas de 090 §1. En cualquier límite hay probabilidad positiva de supremo estrictamente negativo sobre esa caja. En efecto, cada punto prefijado tiene media estrictamente negativa por la primera línea de (1008) y convergencia de primeras medias. Por continuidad casi segura hay un entorno compacto de ese punto en que el supremo es estrictamente negativo con probabilidad positiva. Se elige un subcubrimiento finito y se aplica la asociación a los sucesos decrecientes, pasando como en 090 §1 por densos numerables. Este argumento no impone un techo casi seguro en toda la caja.

Por compacidad esto da, para $u$ grande, un nivel $-2b_R<0$ y una probabilidad $p_R>0$ uniformes para el supremo de $Z/B_u$ en la caja. De fallar, se extraería una sucesión con $u\to\infty$, niveles tendiendo a cero y probabilidades tendiendo a cero. Pasando en los abiertos de supremo menor que un nivel negativo fijo se contradice la propiedad de cualquier límite. El piso cero en la construcción del campo sólo aumenta el premio en ausencia de acceso.

Por otra parte (656) da constantes $a_0,C,d>0$ tales que para todas las trayectorias de **subintervalos** de la losa con al menos una punta en $I$,
$$
 \mathbb P\left\{\sup_\pi
        \left(\frac{Z(\pi)}{B_u}+2a_0\frac{d(\pi)}{L_u}\right)>l\right\}
                               \le C e^{-d l}\qquad(l\ge1).
 \tag{1018}
$$
El diámetro paga el desplazamiento y se suman las dos orientaciones. Fijemos $R$ tan grande que con probabilidad $\ge1/2$ el supremo de (1018) sea $\le a_0R-1$. En este suceso, al salir de la caja en una de las dos puntas, el supremo de (1017) con $a\le a_0$ es $\le-1$. Elegimos $b=\min(1,b_R)$ y $a\le a_0$ positivo con $a(2R+1)\le b$. En la caja basta entonces el suceso de probabilidad $p_R$. Es decreciente en los relojes, como la condición de (1018), así que podemos tomar $p_0=p_R/2$.

## 2. Todos los caminos largos

Fijemos $0<\delta<1$, $A,D>0$. Para cada entero $1\le k\le d_0 T$ sea $u=T/k$. Sea $\mathcal P_k$ la familia de todas las trayectorias en $[0,T]$ de duración al menos $\delta T$ con al menos una punta en la ventana transversal $[-A k L_u,A k L_u]$. Se permite una traslación determinista de la ventana. Tenemos
$$
 \mathbb P\left\{
     \sup_{\pi\in\mathcal P_k}
       \left(Z(\pi)+a_1\,\frac{d(\pi)}{B_u}\right)
                              \le-D k B_u\right\}\ge e^{-C k^2}.
 \tag{1019}
$$
Aquí $a_1>0$ puede elegirse independiente de $D,A,\delta$, y $d_0>0$ suficientemente pequeño según los parámetros fijos.

Dividimos la duración en $M=J k$ losas de largo $r=T/M$ con $J$ entero grande a elegir. En cada losa dividimos la transversal en celdas indexadas por $n\in\mathbb Z$, de extremos $nL_r,(n+1)L_r$ respecto del centro de la ventana. Para todo camino con al menos una punta en la celda $n$ pedimos
$$
     \frac{Z(\pi)}{B_r}+a\frac{d(\pi)}{L_r}
          \le
       \begin{cases}
        -b+\xi |n|/M & \text{si ocupa la losa completa},\\
        C_0+\xi |n|/M & \text{para un subintervalo cualquiera}.
       \end{cases}
 \tag{1020}
$$
Fijamos $C_0$ para que la segunda condición tenga probabilidad $\ge1/2$ por (1018). El parámetro $\xi>0$ se elegirá pequeño. Para cada celda la conjunta tiene probabilidad $\ge p_0/2$ por (1017) y asociación, y para $|n|\ge C_\xi M$ la probabilidad de fallo es $\le C\exp(-d\xi |n|/M)\le1/2$ por (1018). Por asociación y continuidad desde arriba, ambas exigencias en todas las celdas de una losa tienen probabilidad $\ge e^{-C_\xi' M}$. En efecto se multiplican primero para una familia finita y en las colas se suma una serie geométrica usando $\log(1-z)\ge-2z$ si $0\le z\le1/2$. La medibilidad de la segunda condición se obtiene como en la prueba de (656). Por independencia entre losas el coste total es a lo sumo $C_\xi' M^2$ en el logaritmo negativo.

En ese suceso cortamos una ruta cualquiera de $\mathcal P_k$ por las fronteras de las losas. En las fechas deterministas de corte no hay marcas casi seguramente. Hay al menos $\delta M-2$ losas completas y a lo sumo dos fragmentos. Sea $V$ la suma de los desplazamientos absolutos transversales de las piezas en unidades de $L_r$. Empezando por la punta prescrita en la ventana, en cualquiera de los dos sentidos, todos los índices usados verifican
$$
              |n|\le1+A k L_u/L_r+V\le C_A M+V .
$$
Aquí $C_A$ es independiente de $J$ porque $L_u/L_r\le C J^{2\Theta}$ y $2\Theta<1$. Por (1020) y aditividad,
$$
                 Z(\pi)/B_r\le -b(\delta M-2)+2C_0+
                                       \xi C_A M-(a-\xi)V .
$$

Tomamos $\xi\le a/2$ con $\xi C_A\le b\delta/4$ y $J$ grande para dejar $-b\delta M/2$ en los términos independientes de $V$. Se tiene $B_r V\ge d(\pi)/B_r\ge d(\pi)/B_u$ y $M B_r\ge d J^{1-\Theta} k B_u$ por (654). Elegimos $J$ según $D$ y luego $d_0$ para que $r$ esté en las estimaciones anteriores. Resulta (1019) con $a_1=a/2$. La reducción de probabilidad depende de $J$, que ya está fijado.

## 3. Ambas colas ante una entrada aleatoria

Sea $y$ determinista, $l_0$ un entero más próximo a $y-cT$ y $\mathcal G$ la información inicial. Tomemos la lectura compensada
$$
                        Y=h_y(T)-f_{l_0}+q(y-l_0) .
$$
Suponemos $f$ independiente de los relojes futuros y que $S_i=f_i-f_{l_0}+q(i-l_0)$ satisface
$$
             \left\|\max_{|i-l_0|\le n}|S_i|\right\|_8
                                          \le C(\sqrt n+1).
$$
Se permiten la recta, el plano y el equilibrio por (559). También tomamos $Y=H^+_{0,T}(x,y)+q(y-x)$ si $|y-x-cT|\le A_0 L_T$, con $\mathcal G$ trivial.

Dados $0<\gamma<1$, $D>0$ y $k,u$ como en §2, fuera de entradas de probabilidad $\le\gamma$, para $T$ grande y $d_0$ pequeño según los datos,
$$
 \begin{aligned}
       \mathbb P\{Y-Tv(q)\ge D k B_u\mid\mathcal G\}
                               &\ge e^{-C k},\\
       \mathbb P\{Y-Tv(q)\le-D k B_u\mid\mathcal G\}
                               &\ge e^{-C k^2}.
 \end{aligned}
 \tag{1021}
$$
La constante y el umbral son uniformes. Incluso se puede tomar una sola excepción de entradas para todos los $k$ a $T$ fijo.

Para el primer piso se usa (1015) con una sola oferta, desde $l_0$ o $x$, trasladando la ventana de modo que contenga las puntas. Para el segundo, primero por la prueba de (983) y Markov, fuera de la excepción indicada,
$$
                 |S_i|\le C_\gamma B_T+\frac{a_1}{B_T}|i-l_0|
                                     \quad(i\in\mathbb Z).
$$
En efecto en radio $B_T^2$ basta la hipótesis y en coronas dobles desde ese radio se suman en primera norma los excesos usando $(x-a)^+\le x^4/a^3$ para $x\ge0$. La desigualdad es simultánea en los sitios y no depende de $k$. Como $B_T\le C k B_u$ y $B_T\ge B_u$, basta usar (1019) con nivel fijo ampliado y ventana centrada en $y-cT$. La penalización allí paga el término lineal porque $|i-l_0|\le d(\pi)+1$ desde $i$ hacia $y$. Los futuros a entrada fija tienen su ley ordinaria.

Para la semilla también se aplica (1019). Hace falta que añadir el piso cero no supere el umbral. En efecto $Tv(q)-q(y-x)=Tg(c)+O(L_T)$ con $g(c)$ uniformemente positivo. Basta recorrer a velocidad de espera media uno las columnas hasta el destino en una fracción de tiempo fija mayor que $|c|$ y quedarse allí el tiempo restante. El acceso en esa fracción tiene probabilidad tendiendo a uno y el premio final es Poisson en el intervalo restante, lo que da el piso para la forma por convergencia en media. Además $D k B_u/T=D B_u/u$ es uniformemente pequeño para $u$ grande por (654). Esto cubre aun los casos sin acceso.

## 4. Una obstrucción en una sola columna

En el mismo alcance, fuera de la misma excepción tras reducir $a_1$ a lo sumo a $1/16$ en la cota de entrada, se obtiene
$$
       \mathbb P\{Y-Tv(q)\le-D k B_u\mid\mathcal G\}
                          \ge \exp\{-C\min(k^2,k B_u)\}.
 \tag{1022}
$$
Para el segundo coste pidamos silencio en la columna $y$ durante las últimas $\tau=J_1 k B_u$ unidades con $J_1$ fijo grande. Elegimos luego $d_0$ pequeño para que $\tau<T/2$. Esta condición cuesta $e^{-\tau}$ y es independiente de lo ocurrido hasta $T-\tau$. En el silencio la coordenada no cambia, aun cuando suenen ambos vecinos.

En la duración $s=T-\tau$ sea $l_s$ un entero más próximo a $y-cs$. Por (985) desde la recta, en el horizonte de referencia $T$ con paso $1/B_T$ y una sola penalización, con probabilidad $\ge1/2$ toda ruta desde cualquier $i$ hacia $y$ en duración $s$ cumple
$$
            P(\pi)+q(y-i)\le s v(q)+C B_T-\frac{|i-l_s|}{8 B_T}.
$$
Usando $|l_s-l_0|\le\tau+1$ y la cota de entrada, al añadir $S_i$ resulta un techo $s v(q)+C'_\gamma B_T+(\tau+1)/(16B_T)$. Para la semilla basta el techo de la recta y el piso se trata como antes. Como $v(q)\ge1$ por la espera en una columna y $B_T\le C k B_u$, este valor es $\le T v(q)-D k B_u$ eligiendo $J_1$ grande. Así obtenemos también el coste $k B_u$ tras absorber el factor $1/2$.

Tras usar (795) de 109 v1 §2 y escoger $k$ de orden $z^{3/2}$ se llega, para $1\le z\le d T^{2/3}$ con $d$ pequeño, a
$$
 \begin{aligned}
     \mathbb P\{Y-Tv(q)\ge z T^{1/3}\mid\mathcal G\}
                           &\ge e^{-C z^{3/2}},\\
     \mathbb P\{Y-Tv(q)\le-z T^{1/3}\mid\mathcal G\}
                           &\ge e^{-C\min(z^3,z T^{1/3})}.
 \end{aligned}
 \tag{1023}
$$

El redondeo se hace hacia arriba con un factor constante que cubra la comparación $B_u\asymp u^{1/3}$. Se pueden imponer las dos cotas para todo el intervalo de niveles a la vez como propiedades de la ley condicional. En efecto se usa un único conjunto de entradas buenas para los enteros $k$, con el núcleo condicional de los relojes ordinarios.

Hay dos consecuencias. Primera, una cota superior $C\exp(-d z^3)$ para la cola izquierda de una lectura puntual, con constantes fijas, no puede extenderse a escalas $z/T^{1/6}\to\infty$ en el rango de (1023). Basta el coste del silencio. Segunda, para cualquier límite subsecuencial de $(Y-Tv(q))/T^{1/3}$ las dos colas son al menos $e^{-C z^{3/2}}$ a derecha y $e^{-C z^3}$ a izquierda para todo $z\ge1$, por integración con $\gamma=1/2$ y paso en los cerrados. Se obtiene así soporte no acotado en ambos sentidos antes de identificar una ley de un punto.

Para una familia continua de consultas la parte cúbica de la cota inferior tiene una forma distinta. En (1019) vale $kL_u\asymp\sqrt z T^{2/3}$. Tomando $A$ suficientemente grande, con probabilidad $\ge e^{-C z^3}$ se obliga al déficit $zT^{1/3}$ simultáneamente en todas las duraciones $\ge\delta T$ con al menos una punta en una ventana de ese radio transversal. Se habla del núcleo verdadero, sin piso. El argumento del silencio en cambio usa una llegada fija.

