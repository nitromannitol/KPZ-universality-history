# Suavizado en variación total por una franja browniana

**13 de diciembre de 2026.** Lema para el ensayo de [27, §3]. Se conserva la altura absoluta, no sólo los incrementos. Se usa como referencia LPP browniano de un número finito de filas que tiende a infinito. La estimación es cualitativa, uniforme para ventanas transversales de tamaño acotado en las coordenadas propias de la franja.

## 1. Enunciado y entradas

Sean $B_1,\ldots,B_m$ brownianos estándar independientes de dos lados. Con la convención de [DOV] sea $L_m^B(u,v)$ el máximo de la suma de incrementos de esos caminos de tiempo $u$ a $v$, recorriendo las líneas $m,m-1,\ldots,1$ en ese orden, con saltos a la siguiente línea a tiempos no decrecientes. Escribimos
$$
  P_m(x,y)=m^{1/6}\left[L_m^B(2xm^{-1/3},1+2ym^{-1/3})
                -2\sqrt m-2(y-x)m^{1/6}\right].                  \tag{1}
$$
En compactos fijos de $x,y$ los tiempos están ordenados para $m$ grande. Por escalamiento browniano esto equivale a tiempos $2\lambda m^{2/3}x,\lambda m+2\lambda m^{2/3}y$, centro $2m\sqrt\lambda+2\sqrt\lambda\,m^{2/3}(y-x)$ y divisor $\sqrt\lambda\,m^{1/3}$. Para añadir deriva uno se resta también la duración. El factor dos en las coordenadas de (1) armoniza la ley con la convención del paisaje.

Para intervalos compactos no vacíos $I,J$ y un perfil $f:I\to[-\infty,\infty)$ semicontinuo superior con $\max_I f$ finito, denotemos
$$
          (f\star P_m)(y)=\max_{x\in I}\{f(x)+P_m(x,y)\},
                           \qquad y\in J .
$$
Tomamos la ley de esta función en $C(J)$, con la norma uniforme. Para un perfil aleatorio independiente de la franja basta usar la ley de su hipógrafo, con la altura compactificada, y la mezcla correspondiente. Dos perfiles que dan los mismos supremos contra funciones continuas son equivalentes para este paso.

**Teorema.** Si $m\to\infty$ y $\max_I f_m$ es una familia tensa de variables reales, con $f_m$ independiente de la franja, las leyes de $f_m\star P_m$ son relativamente compactas en **variación total**. En particular, si los hipógrafos de $f_m$ convergen en ley al de $f$ con máximo finito, entonces
$$
    \mathcal L(f_m\star P_m)\longrightarrow
                   \mathcal L(f\star\mathcal S)
                     \qquad\text{en variación total},             \tag{2}
$$
donde $\mathcal S(x,y)=\mathcal L_{\rm DL}(x,0;y,1)$ es una hoja de Airy independiente de $f$. La letra $\mathcal L$ sin subíndice en (2) denota ley. También vale la afirmación al invertir la franja y usar entradas por su otro lado. La conclusión se refiere a un perfil de entrada a la vez.

**Referencias.** En esta nota [DOV] es [D. Dauvergne, J. Ortmann y B. Virág, *The directed landscape*](https://arxiv.org/pdf/1812.00309). Se usan los siguientes resultados de LPP browniano como entradas.

* La transformación $W$ a líneas ordenadas desde el origen y la preservación de todos los máximos de la línea $m$ a la $1$ para tiempos de entrada no negativos [DOV, Prop. 4.1]. La ley de las líneas es la de movimientos brownianos sin intersecciones [DOV, §2.3]. En una ventana interior sus primeras $k$ líneas, dadas las demás y el exterior, son puentes brownianos condicionados a estar ordenados por encima de la siguiente. Esto también se obtiene por la propiedad de Markov de los movimientos matados y su transformación por Vandermonde, cuyos factores terminales desaparecen al fijar las dos puntas. Para el punto de entrada común se aplica esta descripción lejos del tiempo inicial, donde los estados ya están en el interior.
* La convergencia de las líneas ordenadas en la escala de [DOV, Teo. 2.1] al conjunto de líneas de Airy parabólicas, con separación estricta. La convergencia de (1) en ley, uniformemente en compactos, a $\mathcal S$ [DOV, Teo. 1.3 y §8]. Para el factor dos en el término lineal se usa directamente el Teo. 1.3, como se explica en [revisión de 28, §1](revision_28.md).
* El control de los tiempos de salto en la representación ordenada, [DOV, Lema 7.1, (47)] y su consecuencia (65). Para $x>0$ y $y$ fijos, la última trayectoria óptima, al recorrerla desde $2xm^{-1/3}$ a $1+2ym^{-1/3}$, ha entrado en las primeras $k$ líneas antes de $1+2a m^{-1/3}$, $a<y$ fijo, con probabilidad que tiende a uno al tomar primero $m\to\infty$ y luego $k\to\infty$. En efecto en toda subsucesión se puede extraer una con convergencia conjunta de los tiempos de salto reescalados de cada índice fijo. En el límite el tiempo de entrada en las primeras $k$ líneas tiende a $-\infty$ en esas coordenadas. La monotonía de los tiempos de salto en ambos extremos [DOV, Lema 3.6 y §7] da el uso uniforme que se precisa abajo.

La reducción a un número finito de líneas se relaciona con la prueba de continuidad absoluta de [S. Sarkar y B. Virág, *Brownian absolute continuity of the KPZ fixed point with arbitrary initial condition*, §§4–5](https://arxiv.org/pdf/2002.08496). Damos el argumento adicional de compacidad en variación total incluyendo la altura y las entradas variables.

## 2. Una cantidad fija de líneas

Sean $a<b_0<b_1<b$, un entero $k$ fijo y $c_1\ge\cdots\ge c_k$ con $c_1$ real, admitiendo $-\infty$ en una cola. Para incrementos $W_i$ desde cero en $a$ definimos, omitiendo líneas de entrada $-\infty$,
$$
 X_i(t)=\max_{i\le j\le k}
    \big\{c_j+W[(a,j)\to(t,i)]\big\}.
$$
Las líneas omitidas no modifican las demás. Si $r$ es el último índice de valor inicial finito,
$$
 X_r=c_r+W_r,\qquad
 X_i(t)=W_i(t)+\max\{c_i,\sup_{a\le u\le t}(X_{i+1}(u)-W_i(u))\}.
                                                                    \tag{3}
$$
El perfil que interesa es $X_1$ sobre $[b_0,b_1]$.

Tomemos $W_i(t)=Z_i(t)-Z_i(a)$, con $Z_i$ puentes de varianza dos entre $p_i,q_i$ en $[a,b]$, condicionados a su orden estricto por encima de un piso continuo $F$. Se supone $p_1>\cdots>p_k>F(a)$ y $q_1>\cdots>q_k>F(b)$. Entonces la ley del perfil en $[b_0,b_1]$ es continua en variación total al variar $p,q,F,c$, con la norma uniforme en $F$, convergencia usual de $p,q$ y de $c_1$, y extendida en $c_i$, $i>1$.

### Densidad de los caminos conductores

Las distribuciones de los incrementos $W$ en $[a,b_1]$ tienen densidades continuas en $L^1$ en los parámetros $p,q,F$, respecto de $k$ movimientos brownianos independientes de varianza dos. Sin el condicionamiento, la densidad es
$$
      \prod_i\frac{\phi_{b-b_1}(q_i-p_i-W_i(b_1))}
                         {\phi_{b-a}(q_i-p_i)}
$$
con $\phi_t$ la densidad normal de varianza $2t$. Se multiplica por el indicador de orden y piso en $[a,b_1]$, por la probabilidad de orden y piso en los puentes restantes, y se divide por la probabilidad de aceptación de los puentes completos. Esa probabilidad es positiva por soporte pleno entre puntas estrictas, eligiendo curvas separadas que superen el piso. Las igualdades de mínimo cero para las diferencias y la distancia al piso tienen probabilidad cero. Para comprobarlo se cubre el interior por intervalos cerrados estrictamente interiores, en cada uno de los cuales se puede separar en el puente un coeficiente gaussiano no degenerado con función igual a uno en el intervalo y cero en los extremos. Basta la proyección sobre una función lineal a trozos en el espacio de Cameron–Martin. Para un mínimo interior cero del intervalo completo, en alguna de esas ventanas el mínimo es cero, lo que es nulo condicionalmente a las demás componentes. En puntas internas fijas basta la densidad gaussiana. Con este argumento y los mismos puentes centrados para la parte restante se obtiene la continuidad por convergencia dominada, pues los denominadores están separados de cero localmente.

### Sincronización después del inicio

Fijada una ley de los incrementos de densidad $L^1$, tomemos $c^{(n)}\to c$. Podemos retirar las entradas que tienden a $-\infty$ de todos los cálculos de $X_1$ con error de probabilidad que tiende a cero. En efecto el aporte de cualquier camino de las $k$ líneas está acotado en módulo por $2k\max_i\|W_i\|_\infty$. Quedan $r$ entradas finitas, y mirando los mismos incrementos todas las funciones $X_i^{(n)}, X_i$ distan a lo sumo $\epsilon_n=\max_{i\le r}|c_i^{(n)}-c_i|$.

Con la ley de Wiener, para $a<u<b_0$ fijo se tiene $X_i(u)>X_{i+1}(u)$ casi seguramente para $i<r$. En efecto $X_{i+1}=W_{i+1}+A$ con $A$ no decreciente. Se precisa que $A$ sea constante inmediatamente antes de $u$. Esto se cumple para $i+1=r$, y al subir se conserva por continuidad y separación estricta en (3). Si $X_i(u)=X_{i+1}(u)$ el máximo de $W_{i+1}-W_i$ en algún intervalo de extremo derecho $u$ se alcanzaría en ese extremo, lo que tiene probabilidad cero por oscilación browniana, usando extremos izquierdos racionales. Se ha probado la separación por inducción también bajo cualquier densidad $L^1$.

Para $0<d<b_0-u$ sumemos a $W_i$ para $i\le r$ una rampa nula hasta $u$, lineal en $[u,u+d]$ y constante después, con incremento
$$
                  X_i(u)-X_i^{(n)}(u).
$$
Denotemos esta transformación por $T_n$. Depende del pasado hasta $u$ y el módulo de la amplitud está acotado por $\epsilon_n$. Su efecto sobre la ley de Wiener en variación total es $O_k(\epsilon_n/\sqrt d)$, condicionando al pasado y cambiando sólo el vector gaussiano de los incrementos en el tramo. También $\|(T_n)_*(G\,d\mathbb W)-G\,d\mathbb W\|_{\rm TV}\to0$ para $d$ fijo y toda densidad $G\in L^1(\mathbb W)$. En efecto se aproxima $G$ en $L^1$ por una función continua acotada, se usa $T_nW\to W$ uniformemente y la estimación en la ley de Wiener.

Con probabilidad tan próxima a uno como se quiera bajo $G\,d\mathbb W$, eligiendo $d$ pequeño y luego $n$ grande, todas las separaciones del sistema de $c$ superan $5\epsilon_n$ en $[u,u+d]$. Esto se sigue de la separación en $u$ y continuidad, con el caso $r=1$ inmediato. En ese tramo los incrementos de los $X_i$ son los de $W_i$ porque no hay contacto. También para el sistema de $c^{(n)}$ con $T_nW$ basta sumar los incrementos a los valores de $X_i^{(n)}(u)$. Esos candidatos distan de los primeros en $\le\epsilon_n$ por interpolación y conservan el orden estricto. Al final de la rampa los dos vectores coinciden exactamente y los incrementos futuros son los mismos. La recursión (3) los conserva iguales hasta $b_1$. Tomando primero $n\to\infty$ y luego $d\downarrow0$ se obtiene la convergencia en variación total del perfil de salida. La continuidad en $L^1$ ya probada permite cambiar simultáneamente los demás parámetros por el triángulo.
## 3. Paso al número creciente de filas

Trasladando ambos argumentos en (1) por una constante fija, podemos suponer $I\subset(0,\infty)$, por estacionariedad de los incrementos originales. Elijamos $a<b_0\le\inf J\le\sup J\le b_1<b$, con $b_0<b_1$. Se trabaja con la representación $W B$ de [DOV]. Escribamos $A_i^{(m)}$ para las líneas de esa representación en las coordenadas
$$
 A_i^{(m)}(y)=m^{1/6}\big[(W B)_i(1+2ym^{-1/3})
                         -2\sqrt m-2ym^{1/6}\big].
$$
Las varianzas de los puentes son dos. Para $i=1,\ldots,k$ sea $c_i$ el máximo hasta el punto de coordenada $a$ en la línea $i$, con el perfil $f_m$, en las mismas unidades del núcleo (1). Es decir se sustituye $y$ por $a$, la llegada a $1$ por la llegada a $i$ y el ambiente por $W B$. Las $c_i$ son decrecientes en sentido débil por la posibilidad de subir líneas sin tomar duración al final. Sólo dependen de los datos hasta la coordenada $a$ y del perfil. Además
$$
          c_1=(f_m\star P_m)(a).
$$
Esta variable es tensa, porque su diferencia con $\max_I f_m$ está acotada por $\sup_{x\in I}|P_m(x,a)|$ y los núcleos convergen en ley uniformemente sobre compactos.

Si la trayectoria derecha de $(\max I,\max J)$ ya ha entrado en las primeras $k$ líneas en $a$, lo mismo ocurre para todas las trayectorias derechas de $I\times J$ por monotonía. En este evento, al partir en la coordenada $a$, el perfil buscado es en todo $J$ exactamente el de (3) con datos $c_1,\ldots,c_k$ e incrementos de $A_i^{(m)}$ desde $a$. Los términos lineales del centrado se suman al partir. La probabilidad de fallo tiene límite superior arbitrariamente pequeño al tomar $k$ fijo suficientemente grande, por [DOV, §7] en el alcance indicado en §1. Se aproxima por el perfil de $k$ líneas definido en **todo** el espacio de probabilidad. No se condiciona a que las trayectorias hayan entrado.

Con $k$ así fijo y $m>k$ se revela la entrada, las líneas inferiores y los tramos exteriores de las primeras $k$ líneas. La ley condicional en $[a,b]$ está dada por los puentes de §2 con $F=A_{k+1}^{(m)}$, $p_i=A_i^{(m)}(a)$, $q_i=A_i^{(m)}(b)$. El conjunto de parámetros aleatorios $(p,q,F,c)$ es tenso en el dominio de continuidad de §2. En efecto, los datos de líneas son tensos por [DOV, Teo. 2.1], y las brechas en los extremos de los puentes, incluida la de la última línea con su piso, están separadas de cero con probabilidad arbitrariamente alta al elegir el umbral pequeño. Para $c$ basta la tensión de $c_1$ y la compactificación por abajo de las demás entradas.

Así, por §2, salvo una masa arbitrariamente pequeña, la ley condicional del perfil truncado a $k$ líneas pertenece a un compacto en variación total. Las mezclas de un compacto de probabilidades forman una familia totalmente acotada en esa norma. En efecto se aproxima el compacto por una red finita y se usa el simplex de mezclas de esa red. Se puede reemplazar la parte de parámetros fuera del compacto por una sola ley con error a lo sumo su masa en la convención $\sup_E|\mu(E)-\nu(E)|$. Finalmente el fallo de entrada se acota por acoplamiento con la salida original. Eligiendo todas las precisiones para una tolerancia arbitraria y usando completitud se obtiene la compacidad relativa enunciada.

Si los hipógrafos convergen en ley, la independencia y la convergencia de (1) dan la convergencia débil de la salida a $f\star\mathcal S$. Para ver la continuidad determinista usada aquí, se aproxima por una sucesión de puntos del hipógrafo cada maximizador del límite para la cota inferior. Para la superior se extrae una subsucesión de maximizadores y se usa la inclusión de sus límites en el hipógrafo. El límite es finito por la hipótesis en el máximo y la compacidad. El módulo de continuidad de los núcleos en $y$ domina el de las salidas. Por tanto se obtiene la norma uniforme. La unicidad del límite débil y la compacidad relativa en variación total prueban (2). La inversión del tiempo, signo de los caminos e índices de filas lleva la ley al mismo problema con argumentos $(-y,-x)$.

**Cambio de escala.** Vale la misma compacidad para $a_m P_m(x/a_m^2,y/a_m^2)$, $0<c\le a_m\le C$ determinista. Se extrae una subsucesión con $a_m\to a_*>0$ y se repite la prueba. Se traslada $I$ al semieje positivo en las coordenadas comunes. Los puntos de entrada y salida para el uso de [DOV, §7] están en compactos fijos y se elige el punto extremo que domina a todos por monotonía. El umbral de entrada se toma antes de todos los $a/a_m^2$. Las líneas reescaladas $a_m A_i^{(m)}(y/a_m^2)$ conservan la varianza dos de sus puentes y convergen débilmente con las mismas propiedades de separación. Para la compacidad en variación total es relevante esa igualdad de varianzas. Sin ella, reparametrizar en tiempo una familia de leyes brownianas puede cambiar la variación cuadrática y producir singularidad.

## 4. Alcance

Se obtuvo compacidad en variación total para una salida en una ventana compacta fija, incluso con perfiles de entrada al azar independientes, con la condición de tensión de su altura máxima. Ninguna estimación cuantitativa en el ancho de ventana o en $m$ se desprende de la prueba. El suavizado permite tratar dos sustituciones separadas en una comparación de leyes. Por sí solo no mejora la potencia de altura de [26].
