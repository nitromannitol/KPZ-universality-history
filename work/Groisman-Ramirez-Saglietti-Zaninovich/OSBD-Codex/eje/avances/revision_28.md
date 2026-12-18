# Revisión adversarial del suavizado browniano en variación total

**13 de diciembre de 2026. Dictamen favorable con una precisión de cita.** Revisé [28](28_suavizado_browniano.md) con SHA256 ddd12dd49c30a0519737c01ea0c210bd6ed999cdae78c2a99127dfadc7890d21. La numeración sin prefijo es la de esa versión. La prueba conserva la altura absoluta y da (2) para una entrada aleatoria independiente, en una ventana fija. Para el centro exacto de (1) conviene citar directamente el **Teorema 1.3** de Dauvergne, Ortmann y Virág. Incluyo en §6 una verificación de la propiedad de puentes para un número finito de líneas.

## 1. Cotejo de las entradas y de la escala

Cotejé el texto extraído del [PDF de DOV, versión 7](https://arxiv.org/pdf/1812.00309). La comparación histórica con Sarkar y Virág de [28, §1] no se usa como premisa. Tomé los teoremas límite de DOV como entradas y verifiqué su alcance.

* El [Teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309#page=3) da directamente la convergencia uniforme sobre compactos en ley de (1), con $2(y-x)m^{1/6}$ en el centro. En el texto extraído justo antes del [Teorema 8.3, p. 41](https://arxiv.org/pdf/1812.00309#page=41) aparece el mismo término sin el dos. No pude verificar la imagen de esa página. Tomar literalmente esa segunda fórmula desplazaría (1) en $(y-x)m^{1/3}$, lo que destruye la tensión fuera de la diagonal. El factor de [28] es correcto. También concuerda con el [Teorema 2.1, p. 15](https://arxiv.org/pdf/1812.00309#page=15) para las líneas y con el desarrollo de $2\sqrt{m(1+2(y-x)m^{-1/3})}$.
* La [Proposición 4.1, p. 23](https://arxiv.org/pdf/1812.00309#page=23) se aplica con un camino a entradas no negativas, de la línea $m$ a la primera. No se requiere que preserve el máximo hacia una línea intermedia de índice $i>1$, ni que el camino óptimo en los brownianos originales sea el de las líneas ordenadas.
* La monotonía de la trayectoria derecha es la de los [Lemas 3.5–3.6, pp. 19–20](https://arxiv.org/pdf/1812.00309#page=20). El salto relevante es el de $k+1$ a $k$ en las líneas ordenadas. En §3 explicito el orden de los límites de la [estimación (47), p. 36](https://arxiv.org/pdf/1812.00309#page=36), usando la [definición (32), p. 30](https://arxiv.org/pdf/1812.00309#page=30). La fórmula (65) se escribe para salida cero. La conclusión con otras salidas fijas sale ya de (47).

Al dilatar el tiempo por $\lambda m$, los incrementos se multiplican en ley por $\sqrt{\lambda m}$. Por tanto la nueva altura de referencia es $2m\sqrt\lambda+2\sqrt\lambda\,m^{2/3}(y-x)$ y el divisor es $\sqrt{\lambda m}\,m^{-1/6}=\sqrt\lambda\,m^{1/3}$. Una deriva común uno aporta la duración exacta. En las líneas ordenadas de §3 el coeficiente de varianza es $m^{1/3}\cdot 2m^{-1/3}=2$. El centrado común es afín, luego se absorbe en las puntas de cada puente sin cambiar su ley centrada.

Trasladar $I,J$ por la misma constante y trasladar el argumento del perfil equivale en ley a trasladar el origen de los incrementos originales. El cambio de dominio de la salida es una isometría biyectiva que preserva la variación total. Así se puede trabajar con $\inf I>0$. Para invertir la franja se puede tomar
$$
 \widetilde B_i(s)=B_{m+1-i}(1)-B_{m+1-i}(1-s).
$$
La familia tiene la misma ley y el cambio de recorrido da $\widetilde P_m(-y,-x)=P_m(x,y)$, con el mismo centrado.

## 2. Núcleo de un número fijo de líneas

Sea $d_{\rm TV}$ el supremo de la diferencia en módulo sobre eventos. La continuidad que se necesita es la de la ley de $X_1|_{[b_0,b_1]}$ en esa distancia con $a<b_0<b_1<b$. Las dos holguras tienen funciones distintas.

**Densidad de los incrementos.** La fórmula con $\phi$ de varianza $2t$ en §2 resulta de desintegrar el puente libre a tiempo $b_1$. Para comprobar positividad de la aceptación se interpola linealmente entre $p_i,q_i$, obteniendo curvas $l_i$. Se añade a todas $(F+\eta-l_k)_+$ con $\eta>0$ menor que las dos brechas extremas al piso. Esto preserva las puntas y da un tubo abierto permitido de masa positiva. El soporte del puente se ve aproximando una curva por una poligonal, usando la densidad positiva en sus vértices y la probabilidad positiva de que los puentes centrados de los tramos permanezcan en un tubo.

Las fronteras tienen probabilidad cero aun si el piso es sólo continuo. Para un mínimo interior de valor cero basta una de las ventanas racionales estrictamente interiores en que el mínimo sigue siendo cero. Se fijan sólo las puntas del puente completo y se dejan libres las alturas en los bordes de la ventana interior. Se toma una función poligonal que sea uno en la ventana y cero en las puntas completas. La proyección gaussiana asociada a su derivada deja, condicionalmente al residuo y los demás puentes, un coeficiente continuo que traslada el mínimo. Para la diferencia de dos puentes se desplaza uno de ellos. En $b_1$ basta la densidad gaussiana. El mismo razonamiento sirve para los puentes que faltan desde $b_1$ cuando las puntas allí son admisibles. Los casos de igualdad en $b_1$ son nulos bajo Wiener. Con denominadores acotados por abajo localmente y $\phi_{b-b_1}$ acotada se obtiene continuidad en $L^1$ de la densidad respecto de Wiener.

**Separación a tiempo fijo.** Al retirar las entradas que van a $-\infty$ el error en probabilidad tiende a cero para todo el perfil. Basta comparar su aporte máximo, acotado por $c_{r+1}^{(n)}+2k\max_i\|W_i\|_\infty$ si hay cola, con la entrada en línea uno. El problema restante tiene $r$ entradas finitas, y la fórmula de máximo da la cota uniforme $\epsilon_n$ de §2. En (3) el término de máximo acumulado de la línea $i$ sólo puede aumentar en contactos $X_i=X_{i+1}$. Si las líneas $i+1,i+2$ están separadas en $u$, por continuidad el término acumulado de $i+1$ es constante cerca de $u$. Para $i+1=r$ lo es siempre. Ahora un contacto de $i$ en $u$ obligaría a que el máximo de $W_{i+1}-W_i$ se alcance en $u$ en algún intervalo con extremo izquierdo racional y derecho $u$. Para cada tal intervalo invertir los incrementos en $u$ reduce el hecho a que un browniano iniciado en cero permanezca de un solo lado durante tiempo positivo, de probabilidad cero por reflexión. Esto prueba la inducción descendente bajo Wiener y se transfiere por continuidad absoluta.

**Rampa adaptada.** En el intervalo $[u,u+d]$ el desplazamiento del vector de incrementos es medible respecto del pasado hasta $u$ y de norma euclídea $\le\sqrt r\,\epsilon_n$. Condicionalmente a ese pasado, la rampa deja fijos el puente centrado en ese tramo y los incrementos posteriores. Cambia la media de una normal de covarianza $2d$ veces la identidad. Integrando la derivada direccional de su densidad se obtiene $d_{\rm TV}\le C\sqrt r\,\epsilon_n/\sqrt d$. Para una densidad fija $G$ respecto de Wiener $\mathbb W$ y una aproximante continua acotada no negativa $H$, el error de transporte está acotado por
$$
 2\|G-H\|_1+\mathbb E_{\mathbb W}|H(T_n W)-H(W)|
       +\|H\|_\infty\,d_{\rm TV}((T_n)_*\mathbb W,\mathbb W).
$$
Se toma $d$ fijo y $n\to\infty$ antes de hacer pequeño $d$.

Sea $\rho(t)=(t-u)/d$ en la rampa. En el evento de brechas $>5\epsilon_n$, los candidatos para el otro sistema son
$$
 X_i(t)+(1-\rho(t))(X_i^{(n)}(u)-X_i(u)).
$$
Se mantienen ordenados estrictamente, parten de la condición correcta y siguen exactamente los incrementos modificados. Por (3) son la solución. Coinciden con el primer sistema en $u+d$ y a partir de allí, pues (3) se reinicia desde el vector actual. El fallo tiene probabilidad de límite superior que tiende a cero al disminuir $d$, por la separación en $u$ y la continuidad. El caso $r=1$ es inmediato. Esto da un acoplamiento con igualdad exacta en la ventana observada más el costo de transportar la ley. Para parámetros de puente variables se paga primero la distancia de las densidades, usando contracción al aplicar el mismo funcional de salida. No se requiere uniformidad de las rampas en $k$.

## 3. Reducción a las primeras $k$ líneas

Sea $T_{m,k}(x,y)$ el tiempo físico de entrada en las primeras $k$ líneas de la trayectoria derecha en $WB$, con $m>k$. Para cualquier compacto $D\subset(0,\infty)\times\mathbb R$ y umbral fijo $h$ se tiene
$$
 \lim_{k\to\infty}\limsup_{m\to\infty}
 \Pr\left\{\sup_D m^{1/3}(T_{m,k}-1)\ge h\right\}=0 .
$$
En efecto, por (32) y (47) de DOV el error de aproximar el salto reescalado por una cantidad negativa proporcional a $\sqrt k$ tiene, para cualquier tolerancia fija por $\sqrt k$, probabilidades de exceso con límites superiores sumables en $k$. El coeficiente en módulo está separado de cero sobre $D$. Una dilatación por dos en la definición del tiempo reescalado es irrelevante para esta consecuencia. El umbral en la variable física $m^{1/3}(T_{m,k}-1)$ correspondiente al corte de [28] es **$2a$**.

También se obtiene la conclusión por el argumento de subsucesiones de [DOV, (70), p. 43](https://arxiv.org/pdf/1812.00309#page=43). Se puede dominar todo el compacto por una sola esquina racional mayor en ambas coordenadas. Si fallara la afirmación para esa esquina, existirían $m_j>k_j\to\infty$ con probabilidad de fallo $\ge\eta>0$. Para cada índice fijo $l$, el salto de $l+1$ a $l$ es posterior o simultáneo al de $k_j+1$ a $k_j$ para $j$ grande. Al pasar a un límite conjunto y usar el conjunto cerrado $[h,\infty)$ quedaría probabilidad $\ge\eta$ para cada $l$, en contradicción con la divergencia a $-\infty$ de los saltos límite. Así se justifica escoger primero $k$ fijo suficientemente grande y sólo después $m$ grande. No se toma un límite de leyes condicionales con dimensión variable.

Escribamos $u(x)=2xm^{-1/3}$, $t(y)=1+2ym^{-1/3}$. La condición inicial para las líneas del tramo derecho es
$$
 c_i=\max_{x\in I}\left[f_m(x)+m^{1/6}
 \left(WB[(u(x),m)\to(t(a),i)]-2\sqrt m-2(a-x)m^{1/6}\right)\right].
$$
Se cumple $u(x)<t(a)$ para todo $x$ y $m$ grande. Las $c_i$ son decrecientes en sentido débil por la posibilidad de un salto final sin duración. La identidad de DOV se usa para $c_1$, y para el máximo final a la línea uno. La contribución centrada del recorrido desde el corte hasta $y$ es
$$
 m^{1/6}WB[(t(a),i)\to(t(y),1)]-2(y-a)m^{1/3}.
$$
Es exactamente el máximo de incrementos en las $A^{(m)}$ de [28] entre esas coordenadas. El término $2\sqrt m$ se resta sólo en la parte izquierda. Cada concatenación da un competidor del problema completo. La trayectoria derecha en $WB$ da la otra desigualdad simultáneamente si ya ha entrado en las primeras $k$ líneas, porque la línea en el corte y todas las siguientes pertenecen a ellas. La esquina máxima basta por monotonía, también si la entrada óptima depende del ambiente. La coincidencia es en todo $J$, y su fallo se paga por acoplamiento.

Se condiciona en $f_m$, en las líneas inferiores y en el exterior de las primeras $k$ líneas **de $WB$**, sin revelar los brownianos originales ni el éxito de la reducción. El vector $c$ es medible en estos datos. La independencia de la entrada preserva la ley de puentes. Si la independencia se formula sólo respecto del núcleo $P_m$, para esta conclusión marginal se puede sustituir $f_m$ por una copia independiente de todos los brownianos conservando la ley conjunta de $(f_m,P_m)$. En ninguna de las dos lecturas se condiciona al maximizador.

## 4. Compacidad, entradas aleatorias y cambio de escala

Para $k$ fijo se aplica el Teorema 2.1 de DOV a las primeras $k+1$ líneas. Por tensión y separación en las dos puntas, se pueden restringir $p,q,F$ a un compacto con todas las brechas extremas $\ge\eta>0$, perdiendo una masa arbitrariamente pequeña. Se incluye la brecha de la última línea con el piso. También $|c_1-\max_I f_m|\le\sup_I |P_m(x,a)|$. Acotando $|c_1|$ por $H$ quedan las demás entradas en el compacto $[-\infty,H]$, con orden cerrado. No se necesita control de su cola inferior.

La imagen del compacto de parámetros por el núcleo de §2 es compacta en $d_{\rm TV}$. Se elige una red finita y se asigna a cada punto la primera bola que lo contiene, de forma medible por continuidad. Las mezclas aproximadas pertenecen a un simplex compacto. La masa exterior puede enviarse a una sola ley. Esto da precompacidad por redes para la familia completa al sumar el fallo de entrada del §3, que se hace pequeño eligiendo $k$ según la tolerancia. Las probabilidades forman un cerrado del espacio completo de medidas finitas en variación. La construcción funciona también si $J$ es un punto, por restricción desde $[b_0,b_1]$.

En la compactificación $I\times[-\infty,+\infty]$ con distancia de Hausdorff de hipógrafos, el máximo es continuo en los datos con máximo real. Para $f_n\to f$ por hipógrafos y $D_n\to D$ uniformemente en los núcleos continuos, la convergencia de las salidas se obtiene, en cada $y$, aproximando un punto óptimo finito del hipógrafo límite para el signo bajo. Para el signo alto se extraen límites de puntos óptimos de los hipógrafos aproximantes. Su coordenada vertical no se pierde hacia $-\infty$ por el signo bajo, ni hacia $+\infty$ por la cota de los máximos. La convergencia es uniforme en $y$ porque el módulo de $D_n$ domina el de la salida. La independencia da convergencia débil conjunta con el núcleo. La precompacidad ya probada y la unicidad del límite débil implican (2) en variación total.

Para el cambio de escala escribo $s_m$ en lugar del $a_m$ de [28] para distinguirlo del corte $a$. Si $0<c\le s_m\le C$, se extrae $s_m\to s>0$. Los puntos $(x/s_m^2,y/s_m^2)$ están en un compacto con primera coordenada positiva después de la traslación común. Para la entrada se puede elegir cualquier umbral $h<\inf_m 2a/s_m^2$. Las líneas $s_m A_i^{(m)}(\cdot/s_m^2)$ conservan coeficiente de varianza $2s_m^2/s_m^2=2$, y convergen débilmente por cambio continuo de variables sobre un compacto ampliado. Todo el argumento anterior se aplica y el núcleo límite es $s\mathcal S(x/s^2,y/s^2)$. La afirmación de compacidad no necesita un límite único si la sucesión de factores oscila.

## 5. Alcance y dos pruebas contra extrapolaciones

Se puede deducir una uniformidad adicional. Para $0\le H<\infty$ sea $\mathcal H_H$ la familia de hipógrafos con máximo en $[-H,H]$. Es compacta porque los límites cerrados conservan la propiedad de contener todas las alturas inferiores en cada fibra, incluida $-\infty$, y la restricción sobre el máximo. Sea $Q_{m,s}(f)$ la ley de la salida para la entrada determinista $f$ y el núcleo de factor $s$, y $Q_{\infty,s}$ la del núcleo límite. Entonces
$$
 \sup_{f\in\mathcal H_H,\ s\in[c,C]}
       d_{\rm TV}(Q_{m,s}(f),Q_{\infty,s}(f))\longrightarrow0.
$$
En efecto la prueba de §4 da convergencia a $Q_{\infty,s}(f)$ a lo largo de toda sucesión $m\to\infty$, $s_m\to s$, $f_m\to f$. El mapa límite es continuo en variación total por diagonalización. Dada una sucesión de parámetros convergente, se elige para el término $j$ un número de filas $\ge j$ que aproxime su propia ley límite con error $1/j$ y se aplica la convergencia anterior. La uniformidad se sigue por compacidad.

Más aún, el supremo se puede tomar sobre **todos** los perfiles de máximo real. Restar el máximo de $f$ reduce el problema a $H=0$, porque se trasladan ambas leyes por la misma constante y la variación total es invariante por traslación. Por mezcla se obtiene igualmente
$$
 \sup_{\pi,\ s\in[c,C]}
 d_{\rm TV}\left(\int Q_{m,s}(f)\,\pi(df),
                  \int Q_{\infty,s}(f)\,\pi(df)\right)\to0
$$
para cualquier ley $\pi$ del hipógrafo con máximo real, usando esa misma ley independiente en ambos términos. Aquí se compara con una salida límite que puede variar con $m$ por la elección de $\pi$. Para la compacidad de la familia de salidas absolutas de [28] sigue haciendo falta la tensión de los máximos.

El alcance es **una entrada por ley de salida**. Para dos entradas simultáneas sobre el mismo núcleo, tomar $f$ y $f+1/m$ da salidas separadas por la constante $1/m$. Sus leyes conjuntas asignan masa cero a la diagonal y el límite débil le asigna masa uno. Tampoco se puede borrar la independencia. Con $I$ reducido a $x_0$ y $y_0\in J$, la entrada $f_m(x_0)=-P_m(x_0,y_0)+1/m$ tiene máximo tenso, pero fuerza salidas de valor $1/m$ en $y_0$, cuyas leyes son mutuamente singulares. Las dos objeciones respetan los máximos finitos.

Estos resultados son cualitativos en ventanas fijas. No proporcionan una tasa, ni identifican por sí mismos el término de primera variación de [27, §3](27_plan_comparacion_leyes.md), ni amplían el rango de OSBD.

## 6. Verificación auxiliar de la ley de puentes del melón finito

El texto extraído de [DOV, §2.3, p. 14](https://arxiv.org/pdf/1812.00309#page=14) da alturas iniciales $i\varepsilon$ junto a un orden decreciente, incompatibles si se leen literalmente con los mismos índices. El orden correcto de las alturas de aproximación debe ser decreciente. Para no depender de la lectura de ese detalle se puede deducir la propiedad que usa [28] directamente de la versión discreta. El parámetro $m$ se mantiene **fijo** en todo este apartado.

**Identificación por las cadenas.** Tomemos $m$ filas Poisson de tasa $N$ numeradas en el orden de recorrido. Sea $\lambda_i(t)$ la forma RSK a tiempo $t$. La suma de las primeras $r$ longitudes es el máximo peso de $r$ cadenas disjuntas en marcas. Recordemos una prueba para letras con repeticiones. El máximo de letras cubiertas por $r$ subsucesiones débiles se conserva bajo
$$
 xzy\longleftrightarrow zxy\quad(x\le y<z),\qquad
 yxz\longleftrightarrow yzx\quad(x<y\le z).
$$
En el primer movimiento sólo hay dificultad al usar $x,z$ en la misma cadena. Si $y$ está libre se sustituye $z$ por $y$. Si otra cadena usa $y$, se reemplazan $P\,x\,z\,Q$ y $R\,y\,S$ por $P\,x\,y\,S$ y $R\,z\,Q$. La dirección contraria no tiene dificultad y la segunda relación se deduce invirtiendo la palabra y el orden. Estas relaciones transforman toda palabra en la lectura de las filas del tableau de abajo arriba. Al agregar $t$ a la fila superior $A b D$ con primer desplazado $b>t$, se tiene $A b D t\sim A b t D\sim b A t D$, y se itera con $b$ en las filas inferiores. En la palabra de lectura se pueden tomar las primeras $r$ filas. Cada columna leída de abajo arriba aporta a lo sumo $r$ letras a la unión, lo que prueba la cota recíproca.

Para traducirlo a caminos separados durante todo el interior se completan las cadenas a recorridos de filas con cambios en huecos y se ordenan sus etiquetas activas $f_1\le\cdots\le f_r$. Como en [07, §2](07_tres_brazos.md) se sustituyen por
$$
 b_i=\min(m-r+i,\ \max_{j\le i}(f_j+i-j)).
$$
Las nuevas etiquetas crecen estrictamente en $i$ y débilmente en tiempo. Conservan todas las etiquetas presentes, pues el máximo interior avanza de uno en uno o salta a $f_i$, y desde que actúa el tope se rellena hasta $m$. Esto cubre todas las marcas escogidas. Recíprocamente los caminos separados dan cadenas disjuntas. Se admiten saltos instantáneos iniciales y finales. En los tiempos terminales deterministas casi seguramente no hay marcas. Para los relojes de Poisson se usan incrementos en $(u,v]$. El valor de la etiqueta justo antes de una marca interior es el que cuenta y las etiquetas por la izquierda son distintas por la separación en el interior.

Para cada $r$ la función de suma óptima de incrementos sobre esos caminos es $2rm$-Lipschitz en la norma uniforme de los conductores, ya que cada camino usa a lo sumo $m$ incrementos. Al centrar cada reloj por $Nt$ y dividir por $\sqrt N$, la suma se centra por $rNt$ antes de esa división. Los relojes centrados convergen conjuntamente a brownianos estándar en intervalos acotados. En efecto al interpolar en malla $1/N$ el error uniforme se acota por una constante por el máximo de $O(N)$ variables Poisson de media uno más uno, dividido por $\sqrt N$, y tiende a cero en probabilidad. Los incrementos de malla dan la convergencia gaussiana por independencia. El cuarto momento del incremento interpolado entre $s$ y $t$ es $\le C|t-s|^2$ al expandir la suma de variables centradas independientes con pesos fraccionarios en las celdas extremas. Esto da tensión por encadenamiento diádico. Por la [definición de $W$ de DOV, §2.2](https://arxiv.org/pdf/1812.00309#page=14), invirtiendo los índices de filas, se obtiene así, conjuntamente en cualquier lista finita de tiempos,
$$
 \left(\frac{\lambda_i(t)+m-i-Nt}{\sqrt N}\right)_{i=1}^m
        \ \Longrightarrow\ ((WB)_i(t))_{i=1}^m .
$$

**Transición y puentes.** Escribamos $X_i=\lambda_i+m-i$, $\Delta(x)=\prod_{i<j}(x_i-x_j)$. Por [M, §4.1, (4.7)](../notas/osbd_revised.md) la transición en duración $h$ entre estados estrictamente decrecientes es
$$
 \frac{\Delta(z)}{\Delta(x)}
   \det\big[p_{Nh}(z_j-x_i)\big]_{i,j\le m},
 \qquad p_v(l)=\Pr\{\operatorname{Pois}(v)=l\}.
$$
En efecto el cociente telescopa las tasas a lo largo del camino y el determinante corresponde a eliminar las colisiones. En la suma alternada se intercambian las colas de los dos caminos en la primera colisión, cancelando todos los recorridos con encuentro. Para recordar la fórmula de dimensión que da las tasas, dado el tableau de registro de una palabra uniforme, el de inserción es uniforme entre los tableaux semiestándar de forma fijada. El número de éstos es $\det[\binom{x_i}{m-j}]$, proporcional a $\Delta(x)$ por los grados. Se verifica por inducción al retirar las letras máximas. Quedan las coordenadas $x_{i+1}\le y_i<x_i$, y la suma por fila de las binomiales del determinante de orden $m-1$ da las diferencias de las filas consecutivas del de orden $m$, cuya última columna es uno. La razón de los números de tableaux después y antes de agregar una caja, dividida por $m$, es la probabilidad de transición al agregar una letra.

Desde $(m-1,\ldots,0)$ el determinante se evalúa sacando de cada columna $p_{Nt}(z_j)$ y usando factoriales descendentes. Resulta la masa [M, (4.8)], proporcional a $\Delta(z)^2\prod_jp_{Nt}(z_j)$. Tras centrar y dividir por $\sqrt N$ tiende en la cámara a una densidad proporcional a $\Delta(v)^2\prod_j\varphi_t(v_j)$, donde $\varphi_t$ es normal de varianza $t$. Basta el límite gaussiano de las Poisson y la integrabilidad uniforme de los pesos polinómicos por sus momentos centrados reescalados, acotados a cada orden. En particular las puntas a tiempos positivos son estrictas casi seguramente.

En compactos interiores de la cámara, Stirling da para la transición reescalada, tras dividir por el volumen de una celda, el límite uniforme
$$
 \frac{\Delta(w)}{\Delta(v)}
       \det[\varphi_h(w_j-v_i)]_{i,j\le m}.
$$
Los productos identifican todas las densidades conjuntas interiores y las marginales anteriores excluyen masa en sus bordes. Para brownianos el mismo intercambio de colas en el primer encuentro da el determinante de transición matada. Al fijar las dos puntas positivas en tiempo, los factores de Vandermonde entre ellas se cancelan. Se obtiene la ley de puentes brownianos independientes condicionados al orden, aun dando el exterior, por la factorización de las densidades conjuntas y la continuidad de las trayectorias. Al revelar las líneas inferiores, la única restricción adicional sobre las primeras $k$ es superar la línea $k+1$. Este argumento prueba exactamente la ley condicional de [28, §3] tras el cambio de escala. No usa una aproximación de puentes en variación total ni un resultado de mera continuidad absoluta de los incrementos de Airy.
