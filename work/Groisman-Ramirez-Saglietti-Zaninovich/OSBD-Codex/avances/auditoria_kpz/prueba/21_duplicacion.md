# Duplicación de la variación de velocidad

Sobre cada compacto interior existen $C,h_0>0$ tales que
$$
                    w_{2h}(r)\le C w_h(r),\qquad 0<h<h_0 .
 \tag{Duplicación}
$$
Probaremos que, en el régimen de (Corto), una trayectoria procedente de lejos debe pagar repetidamente el precio de (Cruce-costoso). Los errores se estimarán en todas las distancias a la vez.

## Llegada a una celda

En esa sucesión seguimos con $B=1/h$, $R=B^2$, $m=\lfloor cT\rfloor$. Usamos la anchura $\eta_iR$ de (Barrera-corta) y $a_n=n\lceil R\rceil$, $n\in\mathbb Z$. En tiempos cero y $T$ las celdas de índice $n$ tienen radio $2\eta_i R$ y centros $a_n$ y $a_n+m$ respectivamente. Contienen las puntas de cualquier barrera del capítulo anterior trasladada en $a_n$, incluido el error de redondeo.

Denotemos por $Y_n$ la parte positiva del supremo de $Z_r/B$ sobre caminos de duración $T$ hacia la celda de salida $n$, con origen libre. Uniformemente en $n$ y para todo $A\ge1$, desde cierto índice de la sucesión,
$$
 \begin{aligned}
   \mathbb P\{Y_n>A\}&\le C e^{-d\sqrt A},\\
   \mathbb P\{\exists\pi\text{ hacia la salida }n:\ Z_r(\pi)\ge-LB,\
         \sup_{u\le T}|i(u)-a_n-cu|>A R\}
                  &\le C_L e^{-d_L\sqrt A}.
 \end{aligned}
 \tag{Llegada}
$$
La segunda línea exige duración completa y $L>0$ fijo. Para desvío entre $sR$ y $2sR$, cortamos en el máximo. El sufijo difiere del desplazamiento característico en al menos $(s-2)R$. En la cota por los máximos de (Franja) usamos precio $r$ en el prefijo y $r\pm h/4$ en el sufijo según el sentido. El descuento es al menos $(s-2)B/4-h T w_h(r)$. Los tres máximos posibles tienen cola exponencial en unidades $C\sqrt s\,B$ por (Local-exacto). Para $s$ grande según $L$ obtenemos el coste $Ce^{-d\sqrt s}$, sumable en $s=2^k A$. Para la primera línea tomamos también la franja central de radio $A R$, donde basta (Franja) con precio $r$. No hay suma sobre las filas de llegada.


## Pares de celdas

Fijemos $L>1$. Para $\sigma=\pm1$ y $l\ge0$ usemos $n=\sigma(2l+1)$ y $n'=\sigma(2l+2)$. Sea $G_l^\sigma$ el indicador de que existen barreras en ambas franjas trasladadas por $a_n,a_{n'}$ y **no** hay camino de la entrada $n'$ a la salida $n$ con $Z_r\ge-L B$. Por (Barrera-corta), (Cruce-costoso) y traslación, $\mathbb E G_l^\sigma\to1$ uniformemente en los pares. Sea
$$
                    V_l^\sigma=Y_n+Y_{n'}+4-LG_l^\sigma.
$$
Para todo $p\ge2$ y $k\ge1$,
$$
     \left\|\sum_{l=0}^{k-1}(V_l^\sigma-\mathbb E V_l^\sigma)\right\|_p
                                \le C_{L,p}\sqrt k .
 \tag{Sumar-celdas}
$$
En efecto, al calcular $V_l^\sigma(A)$ se exige que todos los caminos permanezcan en la unión de las dos franjas de radio $AR$ centradas en $a_n+cu,a_{n'}+cu$, con $A\ge4$. Las barreras no cambian. Por (Llegada) la probabilidad de alterar los máximos positivos o la existencia de la conexión es $\le C_L e^{-d_L\sqrt A}$, pues para perder un testigo de conexión se necesita una salida de la franja de su destino. Las normas de orden $2p$ de ambas versiones están acotadas uniformemente en $l,A$. Luego
$$
               \|V_l^\sigma-V_l^\sigma(A)\|_p
                         \le C_{L,p} e^{-d_{L,p}\sqrt A}.
$$
Para $A$ fijo hay independencia dentro de cada clase módulo $\lceil4A+8\rceil$ por disjunción de regiones de relojes. Para acotar una suma de $k$ variables centradas independientes de normas $2q$ a lo sumo $b$, expandimos el momento de orden $2q$ entero par. Sólo aportan productos en los que cada índice aparece al menos dos veces. Hay $O_q(k^q)$ de esos productos y cada uno cuesta a lo sumo $b^{2q}$ por Hölder. Obtenemos la cota $C_q\sqrt k\, b$ en norma $2q$.


Tomamos $2q\ge p$ y descomponemos cada variable centrada en la versión de $A=4$ más las diferencias centradas de $2A$ y $A$ para $A=4,8,\ldots$. En cada diferencia usamos las clases de $2A$ y sumamos por la triangular. El coste de todas las clases de esa escala es $\le C_{L,q}A\sqrt k\,e^{-d_{L,q}\sqrt A}$. Se suma y se pasa al límite en norma $p$, lo que da (Sumar-celdas).

## Cruzar por orden

Para cualquier trayectoria desde $x$ hasta $m$ en tiempo $T$, $\sigma=\operatorname{sgn}(x)$ y
$$
             k=\max\left(0,\left\lfloor
                       \frac{|x|/\lceil R\rceil-1}{2}\right\rfloor\right),
$$
se tiene simultáneamente
$$
                 Z_r/B\le Y_0+\sum_{l<k} V_l^\sigma .
 \tag{Atravesar}
$$
Para $x=0$ se usa la suma vacía. Conservemos de $0\le l<k$ solamente los pares con $G_l^\sigma=1$ y tomemos sendas barreras para sus dos índices. Sus franjas son estrictamente ordenadas desde cierto índice de la sucesión. La trayectoria empieza más lejos que todas ellas del lado $\sigma$, porque $|x|\ge(2k+1)\lceil R\rceil$ si $k\ge1$, y termina al otro lado. Encontramos sucesivamente las barreras desde la más lejana a la más cercana. Al encontrarnos con una aún estamos al lado exterior de todas las siguientes. Se usa el orden de filas, los saltos unitarios y que no hay marcas simultáneas en filas distintas. Cuando el encuentro es por un salto se toma la coincidencia después de la marca, que se cobra sólo en el primer tramo. La trayectoria que llega o permanece cobra en los dos casos la marca de la fila posterior.


Cada tramo entre dos encuentros se completa con el prefijo de la primera barrera y el sufijo de la segunda. Cada complemento tiene precio corregido $\ge-B$. Dentro de un par se obtiene una conexión de la entrada lejana a la salida cercana, por lo que el tramo tiene precio corregido en unidades de $B$ a lo sumo $2-L$. Entre pares se paga $2+Y_j$ donde $j$ es el índice de la barrera de llegada. Al principio sólo se agrega un sufijo, pagando $1+Y_j$, y al final sólo un prefijo, pagando $1+Y_0$. Si hay $b$ pares conservados, el coste constante es $2b+2(b-1)+2=4b$ para $b\ge1$, con cada $Y$ pagado a lo sumo una vez, además del descuento $-Lb$. Sin pares conservados basta $Y_0$. Añadir los términos no negativos de los demás pares prueba (Atravesar). No se ha condicionado una estimación a los tiempos de los encuentros.

## Probar en otra pendiente

Por (Llegada) y la convergencia de las probabilidades de éxito fijamos $L$ tal que desde cierto índice $\mathbb E V_l^\sigma\le -40$ para ambos signos y todo $l$. Escribimos $D_k^\sigma$ para las sumas centradas de (Sumar-celdas). Entonces
$$
      F=Y_0+\sum_{\sigma=\pm1}\sum_{k\ge1}(D_k^\sigma-10k)^+
                 \quad\text{satisface}\quad\mathbb E F\le C,
$$
pues cada parte positiva cuesta $O_p(k^{1-p/2})$ a orden $p>4$. Por (Atravesar) se tiene $Z_r/B\le F-30k$. Como $|x|/R\le 4k+6$, para todos los orígenes y trayectorias hacia $m$,
$$
                         Z_r/B\le F+36-6|x|/R.
 \tag{Precio-lejano}
$$


Sea $z=r\pm 3h$. En la entrada ordinaria de precio $z$, independiente de los relojes posteriores, escribimos $S_z(x)=h_x(0)-h_0(0)+zx$. Por (Difusivo),
$$
               \mathbb E\sup_{x\in\mathbb Z}
                       (S_z(x)/B-|x|/R)\le C .
$$
Basta el máximo en radio $R$ y las coronas de radios $2^lR$ a $2^{l+1}R$. En éstas, Markov integrado con una norma $p>2$ del máximo da coste positivo $O_p(2^{l(1-p/2)})$. Por (Caminos), la media exacta de la altura en el equilibrio y (Precio-lejano),
$$
 \begin{aligned}
 T(v(z)-j)-(z-r)m
   &=\mathbb E\max_{x,\pi:x\to m}
                  \{S_z(x)+Z_r(\pi)-(z-r)x\}\\
   &\le C B .
 \end{aligned}
$$
En efecto la perturbación se paga con $3|x|/R$ en unidades de $B$. Sumando las dos desigualdades se cancela $m$, sin necesidad de sustituirlo por $cT$. De este modo
$$
                 hT w_{2h}(r)\le T\int_0^{3h}w_u(r)\,du\le 2CB .
$$
Si (Duplicación) fallara, podríamos tomar una sucesión con $h\downarrow0$ y $w_{2h}(r)/w_h(r)\to\infty$. Ambas variaciones son positivas por (Inversas). Para $T=R/\sqrt{w_h(r)w_{2h}(r)}$ se cumple (Corto), mientras que $hT w_{2h}(r)/B\to\infty$. La contradicción prueba (Duplicación).

