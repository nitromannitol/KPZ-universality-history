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

Sean $b>0$ y $m$ entero con $0\le m\le b$. Ponemos $a=bj_z-zm$ y
$$
            D=\mathbb E(a-H^+_{0,b}(0,m))^+ .
$$
Para toda lista de soporte viable finito tenemos $\mathbb E|M_b|\le 2j_z D$. Tomemos una entrada $\xi$ de ley $\mu_z$ anclada en cero, independiente de los relojes. Sea
$$
           F_q=\max_i\{A_i+\xi_{i-q}\},\qquad q=0,\ldots,m .
$$
Para el paso de una fila, definimos también $F_1$ si $m=0$. Sea $F_0^{[i]}$ el nuevo máximo al actualizar una vez la fila $i$ en la entrada sin reanclar. Entonces
$$
        1+(F_1-F_0)^+\le \sum_i (F_0^{[i]}-F_0).
$$
Los sumandos son no negativos. Actualizar un ganador de $F_0$ aporta al menos uno, y actualizar uno de $F_1$ aporta al menos $1+F_1-F_0$. Basta el mayor de esos dos aportes. El miembro derecho tiene media $j_z$ por (Masa). Las diferencias no cambian por reanclaje. Por traslación espacial de los gradientes y suma de los pasos,
$$
        \mathbb E(F_m-F_0)^+\le m(j_z-1),\qquad
        \mathbb E F_m=V_z(A)+zm .
$$

Sea $Q_b=\max_i(A_i+h_i(b))$ a partir de esa entrada. Su media en la entrada sola es $V_z(A_b)$ por la adjunción. Elegimos un ganador $x$ de $F_m$ antes de ver los relojes. Con acceso, $Q_b\ge F_m+H_{0,b}(x-m,x)$. Si falta acceso, usamos $Q_b\ge F_0$ por todas las verticales. La ley de la conexión, dada la entrada, es la misma que a fila fija. Denotemos por $p$ la probabilidad del fallo. Como $j_z\ge 1+z^+$, se tiene $a\ge b$ y $D\ge pa\ge pm$. Por Jensen para la parte negativa al promediar $Q_b-F_m-a$ en la entrada,
$$
       \mathbb E M_b^-\le D+p\mathbb E(F_m-F_0)^+
                              \le j_z D.
$$
En efecto, $D$ ya incluye el costo $a$ en el fallo. El centrado da la cota.


## Oscilación en tramos

Sean $B_1\ge 1+D$, $L>0$, $n=\lceil L/b\rceil$. Para toda lista de soporte viable finito no vacío se cumple
$$
 \mathbb P\{\sup_{s\le L}|M_s|> xB_1\sqrt n\}
        \le C e^{-d\min(x^2,x\sqrt n)},\qquad x\ge0 .
 \tag{Oscilación}
$$
En particular la cola es a lo sumo $C'e^{-d x}$.

Desde cualquier parada acotada, la lista observada tiene soporte viable finito y por la propiedad fuerte de Markov vale el control condicional de primera norma $C_0B_1$ para el incremento en las siguientes $b$ unidades. Por Doob para el módulo, la probabilidad condicional de alcanzar distancia $2C_0B_1$ en ese plazo es a lo sumo $1/2$. Dividimos $[0,L]$ en $n$ tramos deterministas de duración a lo sumo $b$. Reiniciando a cada llegada en el mismo tramo y usando que el exceso es a lo sumo $j_z$, el supremo desde el comienzo del tramo tiene cola exponencial condicional en unidades de $B_1$. Es lícito prolongar los relojes independientemente si quedan menos de $b$ unidades.

El incremento $U$ del tramo tiene media condicional nula, luego por Taylor y la cola su momento exponencial condicional está acotado por $\exp(C_1\theta^2 B_1^2)$ para $|\theta|B_1\le d_1$. Iteramos en los $n$ tramos y aplicamos la desigualdad maximal para ambas exponenciales de la martingala en todo $[0,L]$. Se obtiene la cota $2\exp(C_1 n\theta^2 B_1^2-|\theta|xB_1\sqrt n)$. Basta tomar $|\theta| B_1=\min(d_1,x/(2 C_1\sqrt n))$ para $x>0$.

Con $Z_z=W+z\Delta i-j_z\Delta t$ para un camino, (Oscilación) controla también la parte positiva de su supremo a **destino fijo** y tiempo inicial variable, pues por Jensen está dominada por el supremo de la martingala desde una sola fila. Para **origen fijo** $i$ y tiempo de llegada variable, reflejamos filas e invertimos el tiempo. La lista original de cobros de una trayectoria hasta $y$ empieza en $i$ o $i+1$, termina en $y$ si no es vacía, y tiene pasos de cero o uno. La lista invertida se puede cobrar desde $-y$ hasta $-i$ o $-i-1$, permitiendo permanencias adicionales. La diferencia de términos de precio es a lo sumo $|z|$. La lista vacía usa la vertical. Por ello bastan dos destinos fijos en la imagen, absorbiendo $|z|$ en las constantes. En un extremo variable que cobre una marca, al invertir puede quedar en el borde abierto. Se prolonga por permanencia una duración que decrece a cero, salvo marca en el borde determinista del horizonte, suceso nulo. El supremo incluye por aproximación los cortes laterales de las marcas y se obtiene con tiempos densos numerables y sus límites. El proceso adaptado a la lectura inversa se toma por derecha, lo cual no altera las lecturas deterministas.

