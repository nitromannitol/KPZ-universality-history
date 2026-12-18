# Traslaciones localizadas de la hoja de Airy

## 1. Representación que se usa del trabajo del eje

Este paso sólo trata la **referencia continua**. Adaptamos [76 de la línea del eje, §§1–5](../../../eje/avances/76_traslacion_de_la_hoja.md) y su [verificación](../../../eje/avances/revision_76.md). Allí se trasladan los precios de una caja por la misma constante. Aquí se necesitan muchos incrementos positivos, distintos y simultáneos, en partes de una coordenada. No se toman estimaciones de aproximación por palabras del régimen de densidad tendiente a cero.

Fijemos $R\ge1$. Usamos la hoja en $[0,2R]^2$ por traslación diagonal de $[-R,R]^2$. Podemos elegir como coordenada de salida cualquiera de las dos, invirtiendo las líneas brownianas y reflejando las posiciones si hace falta. En efecto la inversión temporal desde $1$ y de índices, tomando los incrementos con el sentido que conserva su signo, da la simetría $(x,y)\mapsto(-y,-x)$ del núcleo. Con $m$ líneas brownianas de varianza uno usaremos la aproximación
$$
 P_m(x,y)=m^{1/6}\left[L_m(2xm^{-1/3},\theta(y))
                         -2\sqrt m-2(y-x)m^{1/6}\right],
 \qquad \theta(v)=1+2v m^{-1/3}.
$$
Aquí $L_m(u,v)$ maximiza las sumas de incrementos de $u$ a $v$ pasando por los índices de $m$ a $1$ con tiempos no decrecientes. Usamos [Dauvergne, Ortmann y Virág, teorema 1.3](https://arxiv.org/pdf/1812.00309#page=3) para la convergencia a $R_1$ uniformemente en compactos en ley. Tomamos $32(R+2)\le m^{1/3}$ y usaremos $m\to\infty$ a parámetros restantes **fijos**.

Por [DOV, proposición 4.1 y §2.3](https://arxiv.org/pdf/1812.00309#page=14) se puede reemplazar el conjunto de líneas por su transformación ordenada $W$ desde cero sin cambiar el núcleo. Esa ley es la de las líneas de Dyson desde cero, con varianza uno, en orden decreciente. Usamos también [Biane, Bougerol y O’Connell, teorema 5.6](https://arxiv.org/pdf/math/0403171#page=25) en tipo A con la componente escalar independiente. Al aproximar el origen común se toman puntas estrictamente decrecientes, corrigiendo el signo de las puntas en la descripción de [DOV, §2.3]. Es la transformación de los movimientos matados al chocar por el Vandermonde y, equivalentemente, la ley de los autovalores del browniano hermitiano. Para estas equivalencias usamos la derivación de [31, §2.1 del eje](../../../eje/avances/31_pisos_en_el_maximo.md). El Vandermonde es armónico por alternancia y grado, y la derivada logarítmica en la coordenada $i$ es $\sum_{j\ne i}(\lambda_i-\lambda_j)^{-1}$. La perturbación de autovalores da precisamente esa deriva y martingalas de covariación identidad en la normalización de varianza uno en las diagonales y $1/2$ en las partes reales e imaginarias fuera de ellas. Se identifica en el interior por unicidad hasta la colisión, ausente para la transformación, y se pasa a la entrada común por continuidad en la matriz inicial. En particular en ventanas interiores los puentes de estas líneas son los de brownianos independientes sujetos al orden, porque el cociente de Vandermondes sólo depende de las puntas.

Sea $a=\theta(-1)$ y $z=\theta(2R)$. Denotemos por $Y_k$ la misma función de $W$ que $P_m$, imponiendo que en $a$ el camino pase por una de las primeras $k$ líneas. Por [76, (2)] para $C_0(1+R)^3\le k<m$,
$$
                \mathbb P\{Y_k\ne P_m\text{ en la caja}\}\le C e^{-ck}.
 \tag{CortarLineas}
$$

## 2. Verificación del corte

Recordamos los puntos de la prueba que dan el exponente y el control simultáneo. Escribimos
$$
               Z_i(s)=m^{1/6}(W_i(s)/\sqrt s-2\sqrt m).
$$
En la coordenada $r=\log s$, $e^{-r/2}W_i(e^r)$ son los autovalores de una matriz gaussiana estacionaria reversible con correlación $e^{-|r-r'|/2}$ en cada coordenada real normalizada. La ecuación de los autovalores tiene la deriva anterior menos la mitad de la coordenada. Se puede restar la ecuación hacia atrás a la de ida en cualquier subintervalo compacto alejado de tiempo cero en $s$. La deriva se cancela y
$$
 Z_i(t)-Z_i(s)=\tfrac12 m^{1/6}
 \big[B_i(\log t)-B_i(\log s)
      -\widehat B_i(-\log s)+\widehat B_i(-\log t)\big].
 \tag{DosSentidos}
$$
En cada sentido hay movimientos estándar independientes entre índices. No se requiere independencia de los dos sentidos.

El máximo de $|Z_i(s)-Z_i(z)|$ para $a\le s\le z$, $i\le k$, es $\le C\sqrt{kR}$ salvo costo $Ce^{-ck}$ por reflexión. Con ese costo también
$$
       \left|\sum_{[v,w]}\int_v^w\sqrt s\,d Z_{i(v,w)}(s)\right|
                          \le C\sqrt{kR}
$$
sobre todas las particiones de $[a,z]$ o de $[1,z]$ con índices monótonos entre $1$ y $k$ en cualquiera de los sentidos. Se definen las integrales por partes. En cada familia de (DosSentidos) las integrales con peso $\sqrt s$ tienen incrementos independientes de varianza $w-v$ antes del factor $m^{1/6}/2$, en el sentido correspondiente. Por cambio de signo e inversión basta pagar los máximos de LPP de $k$ brownianos en la duración correspondiente. La cota sigue de [DOV, teorema 2.5](https://arxiv.org/pdf/1812.00309#page=16) con fallo $Ce^{-ck}$. Ambas estimaciones se usan también en las líneas ordenadas $W^*$ de los conductores invertidos desde $z$, para las cuales $W_i^*(z)=W_i(z)$ por invariancia de los pesos de familias disjuntas bajo inversión [DOV, (19) y lema 5.2].

A tiempo $z$ se tiene $D=-Z_k(z)\ge c_* k^{2/3}$ y $Z_1(z)\le c_* k^{2/3}/4$ salvo el mismo orden de fallo. La segunda desigualdad vuelve a ser el teorema 2.5. Para la primera, en la GUE de peso $e^{-x^2/2}$ a tiempo normalizado, el número $N$ de puntos desde $x_0=2\sqrt m-u m^{-1/6}$, $0\le u\le m^{2/3}$, satisface
$$
              \mathbb E\binom Nk\le (\mathbb EN)^k/k!,
          \qquad \mathbb EN\le C(1+u)^{3/2}.
$$
En efecto la densidad es el determinante de la proyección sobre las primeras $m$ funciones de Hermite dividido por $m!$ sin orden, por el Vandermonde al cuadrado. Integrar elimina cada vez una variable del determinante con factor $m-j+1$ al pasar de orden $j$ a $j-1$, por la propiedad de proyección. Hadamard da la primera cota. Para la segunda, por la identidad de Mehler en [76, §2], para $l=m^{-1/3}/(1+u)$ la diagonal está acotada por
$$
                C l^{-1/2}\exp(ml-x^2\tanh(l/2)/2).
$$
Se pondera el cuadrado de la función de grado $j$ por $e^{l(m-j)}$ y se suma hasta infinito. En $x_0$ el exponente está acotado por $C(lu m^{1/3}+ml^3)$. Integrar a la derecha cuesta $C/(l x_0)$, lo que da la cota. Basta $u=c_* k^{2/3}$ con $c_*$ pequeño, usando $k!\ge(k/e)^k$ y absorbiendo $k$ acotados.

Por intercambio de colas basta que la pareja más tardía $u=z-1,z$ tenga un óptimo admitido. El óptimo para una pareja anterior en ambas puntas se puede ordenar con el de la tardía tomando el menor índice para el camino temprano en el intervalo común y el mayor para el tardío. Se mantienen la suma, la admisibilidad con tramos instantáneos y la optimalidad de ambos. Si la pareja tardía no admite el corte, un óptimo pasa por $k$ en algún $s\in[a,z]$. Extender el prefijo por $k$ hasta $z$ y el sufijo hacia atrás por $k$ hasta $a$ da por [DOV, lema 5.3](https://arxiv.org/pdf/1812.00309#page=27) la cota superior cruda
$$
 -W^*[(1,1)\to_{\rm f}(z,k)] + W_k(a)+W[(a,k)\to(z,1)] ,
$$
con ínfimo de índice creciente en el primer término antes de negarlo. Se usó $z-u=1$. Multiplicando por $m^{1/6}$, las partes $2m^{2/3}\sqrt t$ de las líneas telescopan a $2m^{2/3}$. En las partes $\sqrt t\,Z_i(t)$ ya se controlaron los términos con $dZ_i$. En los de $d\sqrt t$ el ínfimo usa la cota inferior $-D-C\sqrt{kR}$ y el máximo la superior $D/4+C\sqrt{kR}$. Junto con $\sqrt a Z_k(a)$ resulta como exceso a lo sumo
$$
               -[1-5(\sqrt z-\sqrt a)/4]D+C\sqrt{kR}.
$$
Esto es $\le-c_* k^{2/3}/4$ por la hipótesis sobre $m$ y la elección de $C_0$ grande. La pareja de duración uno tiene la cota de cola del teorema 2.5 por incrementos estacionarios en los conductores originales. Así se obtiene (CortarLineas).


## 3. Costo simultáneo en muchas ventanas

Fijamos $A,C_1\ge1$, $H\ge1$ grande, $R=A H^{1/3}$, $k=\lceil C_2 H\rceil$ con $C_2$ suficientemente grande según $A$. Todas las conclusiones siguientes valen para $m>k$ suficientemente grande según estos parámetros. Sea una familia determinista de a lo sumo $e^{C_1 H}$ intervalos $I=[u,u+r]$ en la coordenada de salida, $0<r\le1$, con $[u-r,u+2r]\subset[-1,2R+1]$. Escribamos $\psi_I$ para la función que vale uno en $I$, cae linealmente a cero en las dos bandas vecinas de ancho $r$ y es cero en el resto. Para
$$
 A_i(v)=m^{1/6}\big(W_i(\theta(v))-2\sqrt m-2v m^{1/6}\big)
$$
ponemos
$$
      G_I=\frac1{2r}\sum_{i\le k}
     \big[A_i(u)-A_i(u-r)+A_i(u+r)-A_i(u+2r)\big].
$$
Hay un evento $E$ de probabilidad al menos $1-C e^{-cH}$ en el que simultáneamente
$$
                        G_I\le C_3 H/\sqrt r .
 \tag{PendientesLineas}
$$

En efecto, sustituimos cada $Z_i(\theta(v))$ en la combinación por $Z_i(\theta(u))$. Antes de dividir por $2r$, cada suma en los índices de los errores multiplicados por $\sqrt{\theta(v)}$ es de módulo $\le C\sqrt{krH}$ salvo fallo $\le C e^{-(C_1+2)H}$ por (DosSentidos) y la cola gaussiana. Aquí se suman primero los $k$ movimientos independientes de **cada sentido** y se acotan los dos por separado. Con las mismas excepciones $Z_1(\theta(u))\le C H^{2/3}$. El coeficiente restante de $2m^{2/3}+Z_i(\theta(u))$ antes de dividir por $2r$ es
$$
 \sqrt{\theta(u)}-\sqrt{\theta(u-r)}+
 \sqrt{\theta(u+r)}-\sqrt{\theta(u+2r)}\in[0,Cm^{-2/3}r^2]
$$
por concavidad y derivada segunda. Sólo hace falta una cota superior pues el coeficiente es no negativo. Las partes afines se cancelan. Sumando y uniendo los fallos se obtiene (PendientesLineas), ya que $\sqrt{kH/r}+kr\le C H/\sqrt r$.

Sea $\mathcal J$ una subfamilia cuyas bandas ampliadas $[u-r,u+2r]$ tienen interiores disjuntos y sean $t_I\ge0$ deterministas. La transformación $F$ que suma $\sum_{I\in\mathcal J} t_I\psi_I$ a las primeras $k$ líneas $A_i$, dejando el resto fijo, conserva el orden y verifica
$$
                 Y_k\circ F(x,y)=Y_k(x,y)+
                                  \sum_{I\in\mathcal J}t_I\psi_I(y).
 \tag{MoverLineas}
$$
La escritura a la izquierda denota el núcleo calculado con las líneas trasladadas. Desde $a$ un camino admitido sólo usa esas líneas y los incrementos extra telescopan. La identidad no requiere que $Y_k=P_m$ en el ambiente trasladado.

Si $\mathbb P_m$ es la ley de las líneas ordenadas y $D\subset E$ un evento boreliano de ellas, entonces
$$
 \mathbb P_m(FD)\ \ge\
   \exp\left[-\sum_{I\in\mathcal J}
           \left(C_3 H t_I/\sqrt{r_I}+k t_I^2/(2r_I)\right)\right]
                                                   \mathbb P_m(D).
 \tag{CostoTrasladar}
$$
Aquí $r_I$ es el ancho de $I$. En las coordenadas $A_i$ se condiciona en los exteriores de $[-1,2R+1]$ y en todas las líneas inferiores. La ley interior es la de puentes de varianza dos con las puntas dadas, sujetos al orden y a la línea siguiente. La imagen de una configuración admitida sigue admitida. Contra la densidad original, el cociente de densidades en la imagen y en la fuente para la ley conjunta de los nodos de quiebre de las rampas y las fluctuaciones sobre las cuerdas es
$$
          \exp\left[-\sum_{I\in\mathcal J}
                      (t_I G_I+k t_I^2/(2r_I))\right]
$$
evaluado en la fuente. Esto se obtiene por el cociente de las densidades libres de los incrementos y el hecho de que las fluctuaciones de puente sobre las cuerdas no cambian por traslación afín en cada pieza. El normalizador del condicionamiento al orden es común y la imagen exacta lleva el indicador de que la preimagen era admisible. Integrando en $D$ y usando (PendientesLineas) se obtiene (CostoTrasladar). Todas las imágenes son medibles por inversión de la suma de funciones deterministas en el espacio de líneas.

