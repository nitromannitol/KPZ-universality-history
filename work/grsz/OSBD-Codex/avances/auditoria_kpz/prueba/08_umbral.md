# El primer antepasado común y la respuesta a una marca

## Desempate coherente

En la realización estacionaria bilateral, sea $I_y(t)$ el menor origen óptimo a tiempo $-t$ hacia la fila $y$ en cero. Admitimos también el mayor, usando siempre la misma regla en todos los cortes y destinos. En cada marca hacia atrás, si empatan las alturas, elegimos la izquierda para el mínimo y la derecha para el máximo. En efecto al iniciar etiquetas en un corte la lista de orígenes extremos es no decreciente y actualizar una fila conserva ese orden al copiar la etiqueta propia o la precedente. En empate se obtiene entonces el origen extremo requerido. Las trayectorias elegidas coinciden hacia atrás desde un encuentro. Por consiguiente
$$
        \lambda_m(t)=\mathbb P\{I_0(t)\ne I_m(t)\},\qquad m\ge1
$$
es no creciente. Por traslación y el cono, $\mathbb E(I_m-I_0)=m$ y $\mathbb P\{\exists y:I_y(t)=0\}=\lambda_1(t)$. Para esta igualdad se asigna cada origen con descendientes al último destino de su intervalo, finito por el alcance hacia adelante. La suma de las probabilidades del emparejamiento desde cero coincide por traslación con la de las que terminan en cero.

## Proyección de indicadores

Dados los relojes de $(-s,0]$ escribimos $P_i,Q_i$ para los premios desde $i$ en ese corte hacia $0,m$. Con la entrada estacionaria independiente del corte anclada allí,
$$
   F=\max_i(h_i+P_i),\qquad G_0=\max_i(h_i+Q_i),\qquad
   Z=F-G_0=S_m .
$$
En las filas con algún acceso $d_i=P_i-Q_i$ es no creciente en la fila, permitiendo infinitos. La comparación se obtiene intercambiando los tramos cruzados cuando el término que requiere esos dos accesos es finito.

Sea $\mathcal F_s$ la información de esos relojes. Para $l$ entero proyectamos $\mathbf1_{\{Z>l\}}$ en $\mathcal F_s$ al crecer $s$. Su salto potencial al revelar una marca de $i$ justo antes de lo leído es $g_{il}$, la media en la entrada del cambio del indicador por actualizar $h_i$. Se usa la versión continua por derecha en la exploración, con las listas de $(-s,0]$ como valores previsibles. La compensación e isometría dan
$$
 \int_u^\infty\mathbb E\sum_i g_{il}^2\,ds\le
 R_l(u):=\mathbb E\operatorname{Var}(\mathbf1_{\{Z>l\}}\mid \mathcal F_u).
 \tag{Energía-umbral}
$$
En efecto, la proyección se calcula promediando la entrada ordinaria sobre las listas actuales. En una ventana finita es constante entre sus cambios, que son finitos por los dos conos, con número medio de filas activas integrable en tiempo. La suma de los saltos compensados es una martingala y su diferencia con la proyección menos su valor inicial es una martingala continua de variación finita, luego cero. Se aplica la isometría en $[u,T]$ y se hace crecer $T$ usando la cota de varianza residual.


A lista fija el cambio del indicador por actualizar $i$ tiene signo fijo. Si $d_i>l$ sólo puede subir, pues una nueva opción de $G_0$ lleva en $F$ una opción que la supera en más de $l$. Si $d_i\le l$ sólo puede bajar por la comparación inversa. Sea $I_0=k<I_m=b$ y $b-k\le R$ con $R$ entero positivo.

- En el desempate mínimo tomamos $l=Z$. Tenemos $d_k>l$ porque $k$ no realiza $G_0$, y $d_b\le l$. Actualizar $k$ aumenta $F$ al menos en uno y enciende el indicador, incluso si la nueva opción ganara en $G_0$.
- En el máximo tomamos $l=Z-1$. Entonces $d_k>l$ y $d_b\le l$ porque $b$ no realiza $F$ y los valores son enteros. Actualizar $b$ aumenta $G_0$ al menos en uno y apaga el indicador.

La fila actualizada está en una lista determinada sólo por los relojes y $l$, de tamaño $\le R$. En el primer caso se toman los $R$ enteros que terminan en la última fila con $d_i>l$, en el segundo los que empiezan en la primera con $d_i\le l$. Si falta uno de los dos lados usamos lista vacía. Así, para cada nivel, la probabilidad ordinaria del cambio considerado es $\le(\mathbb E R\sum_i g_{il}^2)^{1/2}$ por el signo fijo y Cauchy–Schwarz. Sumando sobre los niveles, cobrando la alternativa $b-k>R$ por Markov y promediando las edades $s\in[t/2,t]$,
$$
       \lambda_m(t)\le\frac mR+\sqrt{\frac{2R}{t}}\sum_l\sqrt{R_l(t/2)} .
 \tag{Balance-umbral}
$$
Para $m=1$, $R_l\le\operatorname{Var}(\mathbf1_{\{\eta_1>l\}})\le C e^{-d|l|}$ por (Gradiente). Con $R=\lceil t^{1/3}\rceil$ para $t\ge1$ resulta
$$
                        \lambda_1(t)\le C(1+t)^{-1/3} .
 \tag{Vecinos}
$$
Sólo intervino el control de una fila.


## Extinción de una inserción

La respuesta a agregar una marca en una fila y época deterministas es la diferencia de alturas con y sin esa marca, anclando antes de la inserción. Se propaga en un intervalo finito a cada tiempo por el cono hacia adelante, es entera no negativa y su máximo $M(t)$ a edad $t$ es no creciente. Al actualizar una fila la nueva respuesta está entre la propia y la anterior, por la regla del máximo. En cada nivel entero positivo el indicador de superarlo o igualarlo conserva su valor o copia el del vecino izquierdo. Empezó en una sola fila o vacío y sigue siendo un intervalo acaso vacío. Así la variación total espacial de la respuesta es exactamente $2M(t)$.

Para $q\ge1$ la suma de amplitudes en una fila durante una unidad tiene norma $q$ a lo sumo $Cq^2$. En efecto si $N$ es el conteo, la potencia $q$ de la suma está acotada por $N^{q-1/2}(\sum f^{2q})^{1/2}$. Cauchy–Schwarz, (Inserción) para los valores previos y (Gradiente) dan el resultado usando $\|N\|_{2q}\le C q$. En particular
$$
       \|J_0(t)-jt\|_q\le C q^2(1+t),\qquad j=v(r).
 \tag{Cruda}
$$

Para $t\ge3$ promediamos la época insertada en la fila cero en $[-1,0]$ con lectura en $t-1$. La edad efectiva es $\le t$. Por monotonía del máximo y (Inserción), $\mathbb E M(t)$ es a lo sumo la media de la suma sobre marcas reales de esa unidad de las pérdidas máximas al retirar cada una. Si una pérdida es positiva en cierto destino, todos los óptimos ordinarios a él cobran esa marca, pues cualquier camino que no la cobrara sobreviviría a la retirada. Por tanto el camino de desempate mínimo desde ese destino tiene a tiempo cero una fila entre cero y $\lceil\log t\rceil$, salvo que el cono desde $(0,-1)$ exceda ese alcance en una unidad. Esta última probabilidad es menor que toda potencia inversa a $t$ grande. Por la asignación de orígenes y (Vecinos), la probabilidad de que alguna retirada produzca pérdida está acotada por $C(1+\log t)t^{-1/3}$, sin condicionar en los caminos. Las pérdidas sumadas están acotadas por la suma de amplitudes de la unidad. Usar su décima norma da
$$
                 \mathbb E M(t)\le C(1+t)^{-1/4}.
 \tag{Extinción}
$$


Para dos destinos $a=(x,u)$ y $b=(y,v)$ a tiempos no negativos, sea $A^a_i$ la respuesta en $a$ a la inserción en $(i,-T)$ y análogamente $A^b_i$. Resulta
$$
 \mathbb E\sum_i |A^a_i-A^b_i|
       \le C(|x-y|+|u-v|)(1+T)^{-1/4}.
 \tag{Respuesta}
$$
Para destinos simultáneos vecinos por traslación la suma en media coincide con la variación total espacial media de la respuesta a una inserción fija. Para una misma fila y tiempos distintos, en cada marca la respuesta cambia a lo sumo en el módulo de la diferencia previa con la fila anterior. Se compensa la suma de esos cambios y se integra la misma cota de vecinos entre $u,v$ por Tonelli. La desigualdad triangular concluye. Esta estimación es para la suma de respuestas de inserciones virtuales, con los mismos relojes de fondo.

A cada destino $a$ escribiremos $L_a=\sum_i A^a_i$. Dado el fondo posterior al corte, $\mathbb E(L_a\mid\mathcal F)=j$ por (Masa) para la lista de premios a ese destino. Las respuestas se acotan por la amplitud en la entrada y sólo importan las filas con acceso. El número de éstas tiene ley de uno más una Poisson de media $T+u$ y es independiente de la entrada. Por la desigualdad triangular condicional y (Gradiente),
$$
                \|L_a\|_q\le Cq(1+T+u+q),\qquad q\ge1 .
 \tag{Masa-cruda}
$$
Aquí se usó que una Poisson de media $b$ tiene norma $q$ a lo sumo $C(b+q)$, por Chernoff a parámetro uno para niveles mayores que $4b$.

