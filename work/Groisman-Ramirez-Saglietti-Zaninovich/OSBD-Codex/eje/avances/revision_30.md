# Revisión adversarial de [30] · Los dos perfiles estacionarios

**13 de diciembre de 2026. Dictamen favorable** a [30, (1)–(6)](30_caras_brownianas.md) con entradas deterministas o con el conjunto de entradas independiente del par de ambientes, tomando auxiliares nuevos independientes. Vale condicionalmente a esas entradas aun si dependen entre sí. Conviene decirlo explícitamente en §1 para la independencia exacta al final de §5. La independencia de cada entrada respecto de su propia franja, tomada aisladamente, no la garantiza. El §6 de esta revisión da el fallo bajo esa lectura débil. La formulación de [31, §1](31_pisos_en_el_maximo.md) ya adopta la hipótesis suficiente.

La revisión usa la definición de [28, §1, (1)](28_suavizado_browniano.md) y dos cotas externas de la primera línea que detallo abajo. No requiere el teorema de variación total de [28], ni una ley de aproximación a OSBD. El resultado es para franjas **libres brownianas**. Con $N$ fijo se toma $m\ge m_0(N)$ en cada franja y después $N\to\infty$. Las potencias logarítmicas pueden depender de las cotas fijadas sobre las ventanas, los umbrales, el exponente $B$ y la precisión de los fallos. El sitio de los ensayos es determinista.

## 1. Qué invierte la prueba de Burke

En [30, §2] hay que usar el pasado de **incrementos** en $(-\infty,t]$. En particular a tiempo negativo la prueba no debe usar la filtración de niveles de dos movimientos bilaterales anclados en cero. Escribo $Z=B-X$, $d=\mu-\nu>0$, con varianza $2v$ por unidad. Casi seguramente $Z(s)\to-\infty$ al tender $s\to-\infty$, de modo que $J(t)=\sup_{s\le t}Z(s)$ es finito y continuo. Tanto
$$
 G(t)=\sup_{u\ge0}\big(Z(t-u)-Z(t)\big)
$$
como todos los incrementos anteriores de $J=G+Z$ se leen en ese pasado. Los incrementos futuros de las entradas son independientes de todo ello junto con los incrementos anteriores de $B,X$. El proceso en el supremo tiene deriva $-d$, así que detener su martingala exponencial de parámetro $d/v$ en el cruce de $a>0$, primero hasta tiempo finito y luego hasta infinito, da $\Pr(G(t)\ge a)=e^{-ad/v}$. Se domina la martingala detenida por $e^{ad/v}$. La estacionariedad conjunta de $G$ sigue de los incrementos estacionarios de $Z$.

Desde cualquier tiempo fijo la reflexión está determinada por $G$ inicial y el nuevo ruido $-\Delta Z$, independiente del estado. Esto da la propiedad de Markov usada en la prueba del resolvente. La densidad $\pi(x)=(d/v)e^{-dx/v}$ escribe el generador como $v\pi^{-1}(\pi u')'$ con condición $u'(0)=0$. Para $\alpha>0$ las raíces de $v r^2-dr-\alpha=0$ son de signos opuestos. La construcción del resolvente en [30, §2] da una función acotada con derivada acotada, ambas de decaimiento exponencial al infinito para segundo miembro suave de soporte compacto. En Itô el término del regulador se anula en cero. Las integraciones por partes tienen ambos términos de frontera nulos. La simetría resultante para todo $\alpha$ se traslada al semigrupo por unicidad de Laplace y continuidad temporal de las correlaciones. Por Markov y estacionariedad resulta reversibilidad en todo intervalo finito.

La medida de Lebesgue del conjunto de ceros en cada intervalo es casi seguramente nula por la marginal de $G$. Tanaka para la parte positiva y la densidad de ocupación con $d[G]_u=2v\,du$ dan $\Delta J$ igual a la mitad del tiempo local derecho en cero, con coeficiente $v/\epsilon$ como en la nota. Para invertir basta la convergencia en probabilidad simultánea en **listas finitas** de intervalos de esa fórmula, seguida de continuidad de los procesos. En el sentido directo,
$$
 G(t)-G(t+u)+J(t+u)-J(t)=Z(t+u)-Z(t).
$$
La inversión conserva la expresión del incremento del regulador como ocupación. Por tanto el proceso
$$
 G(t)-G(t-u)+J(t)-J(t-u)
    =-(Z(t)-Z(t-u))+2(J(t)-J(t-u))
$$
tiene deriva $d$, varianza $2v$ y ley browniana independiente de $G(t)$. Es el incremento pasado, de $t-u$ a $t$, de $U-R$. El movimiento $B+X=U+R$ tiene incrementos independientes del proceso completo de incrementos de $Z$ por gaussianidad e igualdad de varianzas. Al tomar las semisumas y semidiferencias se obtienen dos pasados brownianos independientes de derivas $\mu,\nu$, conjuntamente independientes de $G(t)$. Los futuros originales son independientes del conjunto por la primera observación. Esto confirma el alcance conjunto de [30, (3)]. En niveles sería falso, pues en el anclaje usual $U(0)=G(0)$.

## 2. Preservación de la pareja y normalización

Con $Z=B_--X$ y $V=X+J$, $R=B_--J$ los máximos de dos filas en $[s,t]$ valen
$$
 \begin{split}
 X(t)-B_-(s)+\max_{[s,t]} Z,\qquad
 X(t)-B_-(s)+J(t)+J(s)+\max_{[s,t]}(Z-2J).
 \end{split}
$$
Si $J(t)>J(s)$, el último máximo es a lo sumo $-J(s)$ y se alcanza cuando $Z$ llega por primera vez desde $s$ a $J(s)$, incluido $s$ si ya hay contacto. El otro máximo es $J(t)$. Si $J(t)=J(s)$ el regulador es constante dentro y los términos se cancelan. Esto cubre todos los intervalos en una misma realización y justifica volver a maximizar sobre $s$ con entrada $B_+(s)$. El orden de lectura es primero $R$, después $V$.

En incrementos $R$ tiene la deriva de $X$, $V$ la de $B_-$ y ambos son independientes entre sí y de $B_+$ como par. Por ello $\mathscr D(B_+,R)$ tiene en incrementos la ley de $B_+$ y es independiente de los incrementos de $V$. Las constantes aleatorias de los conductores se cancelan algebraicamente y las de los perfiles de entrada pasan sumadas a todo el perfil de salida. Así el par actualizado es en ley de incrementos
$$
 \big(V,\mathscr D(\mathscr D(B_+,R),V)\big)
 \ \stackrel{\rm inc}{=}\ \big(B_-,\mathscr D(B_+,B_-)\big).
$$
La construcción sólo necesita las filas ya recorridas. Se puede repetir con la siguiente independiente sin una hipótesis nueva de estacionariedad.

Sea $a_x=2xm^{-1/3}$, $b_y=1+2ym^{-1/3}$. Para una entrada $F$ en tiempo original, sumar a $P_m(x,y)$ la cantidad
$$
 m^{1/6}\{F(a_x)-F(0)-\sqrt m\,a_x\}
$$
da $m^{1/6}\{F(a_x)-F(0)+L_m^B(a_x,b_y)-2\sqrt m-2ym^{1/6}\}$. El máximo en $x$ es por tanto la salida de las $m$ filas con el mismo descuento de pendiente $\sqrt m$ en incrementos. Las derivas $\sqrt m\pm Dm^{1/6}/2$ son mayores que la de los conductores originales para $m^{1/3}>D/2$. En unidades de salida quedan $\pm D$ y varianza $m^{1/3}\cdot 2m^{-1/3}=2$. Descontar una misma recta a ambas entradas de la operación $\mathscr D$ descuenta esa recta a la salida. El cambio de origen tampoco altera la ley de incrementos. La tasa exponencial es $(2D)/2=D$.

Esto prueba [30, (2)] para el **par** de salidas. La representación con $W_\pm$ puede usarse directamente para calcular la probabilidad de condiciones necesarias escritas sólo con incrementos de $L,U$. Si se pide presencia simultánea de $W_\pm$ en el acoplamiento, se toma su ley condicional dada la pareja de incrementos de (2) anclada en cero, aplicada a la pareja obtenida en las filas. Son espacios de caminos continuos con convergencia uniforme local y el supremo del pasado se lee en un denso numerable. No se transfiere a las filas originales la independencia de los ruidos de esta representación.

## 3. Cotas externas y localización sin perder uniformidad

Para una salida determinista $y$ se invierten tiempo y orden de las filas, usando
$$
 \widetilde B_j(u)=B_{m+1-j}(b_y)-B_{m+1-j}(b_y-u),\qquad u\ge0 .
$$
Son movimientos estándar independientes. Así $t\mapsto L_m^B(b_y-t,b_y)$ es en ley la primera línea $W_1^m(t)$ **como proceso** por la identidad de una trayectoria en [Dauvergne, Ortmann y Virág, *The directed landscape*, versión 7, §2.2](https://arxiv.org/pdf/1812.00309#page=14). Cotejé las dos cotas en [DOV, Teorema 2.5 y Proposición 2.7](https://arxiv.org/pdf/1812.00309#page=16). Con error $\le Ce^{-cu^{3/2}}$ cada una, se tiene
$$
 \begin{split}
  &m^{1/6}|W_1^m(1)-2\sqrt m|\le u,\\
  &m^{1/6}(W_1^m(t)-2\sqrt{mt})
   \le\sqrt t\big[u+C\log^{2/3}(1+m^{1/3}|\log t|)\big]
           \quad\text{para todo }t>0 .
 \end{split}
$$
La primera se escala a un tiempo fijo multiplicando el umbral por $\sqrt t$. La segunda ya incluye el supremo temporal requerido. Se puede tomar $u=\Lambda^2$. Para los incrementos de la entrada centrada $W$, la estimación de [30, §4] sale de reflexión en ambos sentidos hasta distancia $2^{j+1}$, $j\ge0$, con umbral $C2^{j/2}(\Lambda+j)$, y suma de fallos $\le C e^{-c\Lambda^2}$.

Poniendo $d=x-y$ y $t=1-2dm^{-1/3}$, la parte determinista tras restar el valor de la entrada en $y$ es
$$
 \eta d-m^{2/3}(1-\sqrt t)^2
       =\eta d-4d^2/(1+\sqrt t)^2 .
$$
En $d=\eta/2$, con $\eta=\pm D$ fijo según $N$, tiende a $D^2/4$. Este punto pertenece al dominio de la entrada estacionaria aunque quede fuera del compacto de prueba. Los errores puntuales son a lo sumo $D^2/50$ con las cotas precedentes para $D\ge C(1+K_0+\Lambda^2)$ y $C$ grande. En la región prohibida $\eta d\le2DK_0$ para ambos signos. En $1/2\le t\le2$, $m^{1/3}|\log t|\le C|d|$ y la penalización es al menos $cd^2$. La suma de errores superiores se acota por $cd^2/2+C'(1+\Lambda^2)$ usando $\Lambda\sqrt{|d|}\le\epsilon d^2+C_\epsilon\Lambda^{4/3}$ y absorbiendo los logaritmos. Para $D$ como arriba con $D\ge100(1+K_0)$, la región prohibida queda estrictamente por debajo del punto de comparación.

Fuera de ese intervalo la penalización domina $c m^{2/3}(1+t)$. Dividiendo por $m^{2/3}(1+t)$, el valor absoluto del término lineal y las cotas de los dos errores suman a lo sumo
$$
 C\left(\frac D{m^{1/3}}+
       \frac{\Lambda+\log(2+m)}{\sqrt m}+
       \frac{\Lambda^2+\log^{2/3}(2+m)}{m^{2/3}}\right).
$$
En efecto $|d|\le m^{1/3}(1+t)/2$ y tanto $\log(2+t)/\sqrt{1+t}$ como $\sqrt t\log^{2/3}(1+|\log t|)/(1+t)$ están acotadas. En $t=0$ el libre vale cero antes de centrar y no hay error de esa fuente. La última cota tiende a cero uniformemente en la región al fijar $N$. Además la existencia de máximos simultánea en la ventana vale casi seguramente aun fuera de estos controles. Para $m$ finito cada fila sin deriva crece sublinealmente en el pasado y el supremo de sus incrementos entre $a_x$ y un extremo acotado es $o(|a_x|)$ al ir $x$ a $-\infty$. La deriva original positiva de la entrada estacionaria fuerza la suma a $-\infty$ uniformemente en las salidas de la ventana.

## 4. Orden para todo perfil y giro de la segunda franja

Para $x_1\le x_2,\ y_1\le y_2$ con $a_{x_2}\le b_{y_1}$, tomar mínimo y máximo coordenada a coordenada entre dos listas óptimas de tiempos de salto de los pares $(x_1,y_2),(x_2,y_1)$ da dos listas admisibles de los pares ordenados. La suma de los valores se conserva fila por fila, también tras el centrado afín. Por tanto
$$
 P_m(x_1,y_1)+P_m(x_2,y_2)\ge P_m(x_1,y_2)+P_m(x_2,y_1).
$$
Si dos maximizadores de una misma entrada invierten el orden, intercambiarlos también da dos maximizadores. En consecuencia el mínimo y el máximo de los puntos de entrada óptimos son no decrecientes. Basta ensayar $y=K_0$ para la mayor entrada óptima de deriva negativa, y $y=-K_0$ para la menor de deriva positiva. Los dos fallos se suman sin exigir independencia entre los perfiles estacionarios.

En la comparación entre dos entradas, elegir un óptimo de la primera para $y_2$ y uno de la segunda para $y_1$. Si sus posiciones son $x_1\le x_2$, la misma desigualdad da el orden de los incrementos. La factibilidad cruzada está incluida por la elección en $y_1$. Para $m$ grande todos los pares del compacto son factibles, incluido $x_0$. Se obtienen sucesivamente las tres comparaciones de [30, (1)], incluso con empates, soportes puntuales y valores $-\infty$ permitidos. Es un solo evento medible determinado por los dos ensayos extremos, suficiente para **todos** los perfiles. No se selecciona un evento excepcional por perfil.

Al girar una franja por $s\mapsto 1-s$ e invertir sus filas, los argumentos del núcleo pasan de $(x,y)$ a $(-y,-x)$, sin cambiar el signo de la altura ni el término $y-x$. Si $C(z)=H^{\rm der}(-z)$, en [30, (4)] corresponden
$$
 \begin{split}
 B^-(u)&=L^{\rm der}(-z+u)-L^{\rm der}(-z),\\
 B^+(u)&=U^{\rm der}(-z-u)-U^{\rm der}(-z).
 \end{split}
$$
La primera expresión usa el futuro de $W_-$ y la segunda el pasado de incrementos de $U$ leído hacia atrás. Ambas tienen deriva $-D'$, y son independientes por (3). Se construyen con la segunda franja y sus auxiliares. La elección de entradas no interviene en su definición.

## 5. Costos de pasado y futuro

En el lado izquierdo de una cara ordinaria el menor incremento desde $z$ es el de $U$ hacia atrás, por $H\preceq U$. En el lado derecho se usa $L$ hacia adelante. Son dos movimientos independientes de deriva $-D$ como antes. En [30, (5)] los movimientos de las dos caras se suman lado a lado y las dos sumas son independientes. Para una suma de varianza cuatro con deriva $\gamma$ y valor final $b$ en tiempo uno, la probabilidad de respetar un techo $a\ge0$ es cero para $b\ge a$ salvo casos nulos, y para $b<a$ vale $1-\exp[-a(a-b)/2]$. Su promedio es a lo sumo $Ca(a+1+|\gamma|)$, que da $Kr$ si $a=K_1r$ y la deriva es polilogarítmica. Aparece el producto $K r^2$ antes de agregar las excepciones.

En [30, (6)] el techo pasado implica el mismo techo para $U(z-u)-U(z)+B^-(u)$. Es suficiente que $B^-$ sea independiente de la pareja $(H,A_1)$ para usar una copia independiente de toda la construcción de la primera cara en este cálculo de probabilidad. A la vez
$$
 0<\Delta(H-A_1)\le\Delta(U-L)
$$
en $[z,z+T]$. En la representación (2), la última variación positiva equivale a $M_T>G(z)$, donde
$$
 M_T=\sup_{0\le u\le T}\big[(W_+-W_-)(z+u)-(W_+-W_-)(z)\big].
$$
Por el §1 de esta revisión los dos datos $M_T,G(z)$ son independientes entre sí y juntos son independientes del pasado de $U$. Con la copia independiente de $B^-$ la probabilidad de las condiciones necesarias factoriza. La del segundo evento es
$$
 \mathbb E(1-e^{-D M_T})\le D\,\mathbb E M_T
     \le D\big(2DT+C\sqrt T\big)\le K r
$$
para $T\le K_2r^2$, $r\le1$. La del primero es a lo sumo $K r$ por el cálculo de puente. Se suma el fallo del orden **después** del producto. Para $r\ge N^{-B}$ basta tomar la potencia de fallo mayor que $2B$. En particular no se necesita reversibilidad condicionada al acierto de la localización.

Los cálculos son uniformes en $z$ determinista con los márgenes indicados. No otorgan la cota en un sitio seleccionado por el máximo. Tampoco dan independencia del aumento real de $H-A_1$ respecto de los incrementos futuros de $H$. Incluso el ensayo necesario $M_T>G(z)$ usa incrementos futuros de $L$. No se puede multiplicar por la probabilidad de otro techo sobre ellos alegando (3).

## 6. Qué independencia hace falta en la última frase de [30, §5]

Si los datos de entrada son independientes del par de franjas y se agregan auxiliares independientes, $B^+$ es independiente del conjunto formado por $B^-$, la primera franja y los datos de entrada. Esto demuestra la independencia exacta indicada después de (6), sin imponer los aciertos de (1) o (4). Es la hipótesis que conviene escribir en [30, §1]. La siguiente prueba de tensión muestra por qué importa en la construcción propuesta.

Supóngase sólo que cada entrada es independiente de su propia franja. Fijemos $m\ge2$ grande, un $T>0$ admisible y $K_1r>0$. Sean $p(x)$ las probabilidades de (6) con $H=P_m(x,\cdot)$, $x>x_0$, y $B^-$ de la segunda cara. Podemos elegir $x_0<x_1<x_2$ en el compacto de modo que $p(x_1)<p(x_2)$.

* Para $x_2$ fijo, con $a_{x_0}<a_{x_2}<b_z<b_{z+T}$, hay probabilidad positiva de aumento estricto de $H-A_1$. Basta aproximar por soporte browniano un ambiente con todas las filas nulas salvo la primera recorrida. En ésta se dibuja un pico de altura dos entre $a_{x_0}$ y $a_{x_2}$, se deja la fila en cero desde $a_{x_2}$ hasta $b_z$, y se dibuja otro pico de altura uno entre $b_z$ y $b_{z+T}$. En este ejemplo el libre antes de centrar es el máximo de la primera fila en el intervalo menos su valor inicial. El aumento estricto persiste para entornos uniformes suficientemente pequeños con $m$ fijo. Se pueden anclar las curvas en cero restando constantes. Para cada perfil continuo así obtenido, el techo pasado tiene probabilidad positiva por soporte pleno de $B^-$ y tolerancia positiva. Luego $p(x_2)>0$.
* Al acercar $x$ a $x_0$ por la derecha, en ambos extremos $b_z,b_{z+T}$ existe casi seguramente una trayectoria óptima desde $a_{x_0}$ que permanece un tiempo positivo en la primera fila. Si saltara de inmediato hasta alguna fila posterior donde recorre el primer intervalo positivo, podría mejorar demorando esos saltos por la oscilación positiva de la diferencia de ambas filas inmediatamente después del tiempo inicial determinista. Hay sólo finitas parejas. Por ello para $x$ suficientemente próximo se pueden recortar ambas trayectorias hasta $a_x$ sin perder optimalidad, pues toda trayectoria nueva se prolonga hacia atrás por esa primera fila. La diferencia de valores al cambiar el inicio es entonces la misma en ambos extremos, también tras centrar. Por convergencia dominada $p(x)\to0$.

Considérese primero el selector que elige $x_2$ si $B^+(\delta)>0$ y $x_1$ en otro caso. El evento de (6) tiene probabilidades condicionales distintas $p(x_2)$ y $p(x_1)$ en esas dos alternativas por la independencia de la primera franja y de $B^-$. Se puede incluso hacer que la elección dependa sólo de las filas originales de la segunda franja, antes de agregar auxiliares. En la construcción del §4 de esta revisión, $B^+$ es un incremento hacia atrás de la última actualización de $U^{\rm der}$. En el tiempo determinista final la brecha de esa actualización es estrictamente positiva casi seguramente por §1. En un entorno aleatorio de ese punto el regulador es constante. Así $B^+(\delta)$ coincide para todo $\delta>0$ suficientemente pequeño con el incremento hacia atrás de la última fila conductora, reescalado y con el mismo descuento lineal determinista. Seleccionando por el signo de ese último dato de la franja, la probabilidad de cambiar la elección tiende a cero cuando $\delta\downarrow0$ con $m,N$ fijos. Como $\Pr(B^+(\delta)>0)\to1/2$, la covarianza del indicador de (6) con el de ese signo de $B^+$ tiende a $(p(x_2)-p(x_1))/4>0$. La entrada aleatoria de la primera cara es independiente de su propia franja y la otra entrada puede ser fija.

Esto invalida la deducción de independencia exacta **sólo bajo la lectura débil**. La cota numérica de (6) resiste incluso ese selector si el movimiento de ensayo es el de la segunda cara y se amplía directamente a los dos ensayos necesarios del §5 en el acoplamiento universal. La hipótesis conjunta evita el problema en el uso posterior. Esta revisión no evalúa las estimaciones adicionales de pisos de [31].

