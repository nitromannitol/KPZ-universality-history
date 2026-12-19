# Revisión adversarial de las sustituciones separadas

**13 de diciembre de 2026.** Revisé [29](29_varias_sustituciones.md), SHA-256 767d51322b20d9d9fcf687ef16c97f8b6a139b387a75f86791aad52897b62cfd. Las fórmulas sin prefijo remiten a esa versión. Tomo como entrada la compacidad relativa en variación total de [28, §1 y cambio de escala de §3](28_suavizado_browniano.md), con la coordenada de altura y para un perfil independiente a la vez.

**Dictamen favorable a (1)–(7) en el alcance indicado.** La identificación de (3) es válida para una salida en $C(K)$ y conserva la altura absoluta. En §3 doy un contraejemplo a una extensión tentadora. La seminorma puede anularse entre dos leyes distintas de núcleos continuos que satisfacen incluso la desigualdad cuadrangular estricta. Esto es compatible con lo afirmado en [29]. El precio de (7) corresponde a sustituir los separadores de un producto de probabilidades. El control de orden superior con pérdida $o(1)$ requiere las ventanas y el número de posiciones fijos en esta deducción.

## 1. Hipógrafos, operaciones y seminorma

Se usan intervalos compactos no vacíos, incluidos los reducidos a un punto. En un dominio compacto $E$ igual a un intervalo o producto de intervalos, se puede tomar la altura en $[-\infty,+\infty]$ con la topología de orden. Los hipógrafos forman un cerrado del espacio de compactos no vacíos de $E\times[-\infty,+\infty]$ si se permite de momento cualquier máximo extendido. Las condiciones son contener $E\times\{-\infty\}$ y ser descendentes en altura. Se preservan al pasar al límite de Hausdorff. El máximo es continuo en altura compactificada. Exigir que sea real da un espacio de Borel estándar. Para los núcleos se requiere además una cota inferior real. En una función semicontinua superior el ínfimo coincide con el ínfimo en un denso numerable, pues los subniveles estrictos son abiertos. Así la restricción y la norma de un núcleo son medibles.

Para la composición de perfiles o núcleos se puede restringir el argumento de salida a cualquier rectángulo cerrado del dominio, incluyendo intervalos en dimensión uno. En datos acotados superiormente por la misma constante, el máximo sobre ese rectángulo y las variables interiores es semicontinuo superior. En efecto, de maximizadores a lo largo de una subsucesión que realiza el límite superior se extraen posiciones convergentes. Cada altura límite está por debajo de la del dato límite en su posición por convergencia de hipógrafos. Si alguna tiende a $-\infty$ las cotas superiores de las demás bastan. La misma prueba da semicontinuidad superior del perfil o núcleo resultante respecto de sus argumentos. Las restricciones de cota superior se eliminan por unión numerable.

Los máximos en **rectángulos cerrados** de extremos en un denso numerable con las puntas del dominio generan los datos necesarios para detectar la intersección del hipógrafo con cualquier abierto básico. Basta buscar un rectángulo interior a la base espacial del abierto con máximo por encima de su borde vertical inferior. Si el abierto incluye $-\infty$, la detección es inmediata. De aquí resulta la medibilidad conjunta requerida, también para los productos que siguen siendo núcleos. La composición es asociativa porque los máximos iterados son el mismo máximo en el producto compacto.

Hay una cautela adicional para el acoplamiento de (1). Una diferencia de dos funciones semicontinuas superiores puede tener picos que no se detectan en un denso. Para $t\ge0$ se tiene
$$
 \|D-D'\|_\infty\le t\quad\Longleftrightarrow\quad
 \operatorname{hip}(D)\subseteq\operatorname{hip}(D'+t),\qquad
 \operatorname{hip}(D')\subseteq\operatorname{hip}(D+t),
$$
donde a la derecha se exigen ambas inclusiones. Trasladar la altura por una constante es continuo en la compactificación y la inclusión es cerrada en pares de compactos. Esto justifica la medibilidad de la distancia usada en la esperanza.

Escribo $M(f,D,g)=f\star D\star g$. Para $a=\max f+\max g$,
$$
 |M(f,D,g)-a|\le\|D\|_\infty,\qquad
 |M(f,D,g)-M(f,D',g)|\le\|D-D'\|_\infty .
$$
La cota inferior de la primera se obtiene en máximos de los dos perfiles, incluso si fuera de ellos valen $-\infty$. Así (1) se extiende al espacio vectorial de medidas signadas finitas de masa cero con $\int\|D\|_\infty\,|S|(dD)<\infty$. Se resta $(a-b)_+$ al integrando, lo que da finitud uniforme en $f,g,b$. La homogeneidad y la desigualdad triangular son inmediatas, y el funcional de [27, §1](27_plan_comparacion_leyes.md) difiere por la constante $b$ en el integrando. La segunda cota da la comparación por cualquier acoplamiento. Estos argumentos también sirven para productos, pues $\|D_1\star D_2\|_\infty\le\|D_1\|_\infty+\|D_2\|_\infty$.

Condicionando en los factores independientes de probabilidad anteriores y posteriores se reciben dos perfiles admisibles para el ensayo de la diferencia central. Esto da la contracción de (1). Con $c>0$, reemplazar los núcleos por $D/c$ divide la seminorma por $c$, cambiando los ensayos a $cf,cg,cb$. También se permiten traslaciones comunes de altura y añadir a los núcleos funciones deterministas continuas de entrada más funciones continuas de salida, pues se absorben biyectivamente en los perfiles. Las traslaciones espaciales deben transportar los dominios.

La advertencia sobre inviabilidad es sustancial. Si $X$ es el valor en el par fijado y $\mathbb E X_+<\infty$, entonces
$$
 \lim_{t\to\infty}t^{-1}\mathbb E(X+t)_+=\Pr(X>-\infty)
$$
por dominación por $1+X_+$ para $t\ge1$. Si las probabilidades de viabilidad difieren, los perfiles de un solo punto y $b=-t$ dan seminorma infinita.

## 2. Tensión, variación total e identificación de una salida

Se fijan los intervalos $I,J,K$, y $R_j$ es independiente del núcleo anterior con las alturas de [28] tendiendo a infinito. Para la versión reescalada se requiere el cambio conjunto $a_j P_{m_j}(x/a_j^2,y/a_j^2)$, con $0<c\le a_j\le C$ determinista. En cada $j$ suficientemente grande las ventanas admiten tiempos ordenados. La continuidad del núcleo browniano se obtiene por continuidad de los caminos y maximización en el simplex de las fracciones de duración. Para el primer momento basta dominar el libre en módulo por la suma de las oscilaciones de los movimientos en un compacto temporal que contiene todos los extremos del $j$ dado. El centrado y los factores de escala son deterministas. El perfil de salida es continuo, pues su módulo en $y$ está dominado por el del núcleo $R_j$ uniforme en $x$. Como variable en $C(K)$ es medible por las evaluaciones en un denso numerable.

La traslación común por $-\max f$ preserva la variación total. Tomo cualquier sucesión determinista $f_j$ normalizada a máximo cero. Sean $X_j,Y_j$ los máximos de los dos perfiles inmediatamente antes de $R_j$, en el orden $Q_j,P_j$. El ensayo con $g=0$ y la identidad
$$
 \mathbf1_{\{x>b+u\}}\le
 \frac{(x-b)_+-(x-b-u)_+}{u}
 \le\mathbf1_{\{x>b\}}
$$
dan (4) en ambos órdenes. Para la cola izquierda se obtiene en particular
$$
 \Pr(X_j\le b)\le \Pr(Y_j\le b+u)+2d_j/u .
$$
Con $u=1$, $d_j\to0$ y $|Y_j|\le\|P_j\|_\infty$ en la notación de [29], ambas familias de máximos son tensas. Los perfiles que entran en la franja son medibles e independientes de ella. Se aplica la compacidad relativa de [28] a cada familia, sin necesitar tensión de la norma de $Q_j$.

Extraigo de cualquier subsucesión otra donde las dos leyes de salida convergen en variación total a $\mu,\nu$. Para $g\in\mathcal U(K)$ fijo, $F_g(h)=\max_y(h(y)+g(y))$ es 1-Lipschitz en $C(K)$. Al condicionar en $R_j$, el perfil derecho es $R_j\star g$ en $J$, por lo cual la diferencia de los ensayos de $(F_g-b)_+$ está acotada por $d_j$. La estimación vale para todo $b$. Conviene aplicar (4) **antes** de tomar límites. Por convergencia en variación total, las probabilidades de cualquier evento fijo convergen y se obtiene
$$
 \mu(F_g>b+u)\le \nu(F_g>b)\qquad (u>0)
$$
y la desigualdad inversa con las medidas intercambiadas. Tomando $u\downarrow0$ las colas coinciden incluso en niveles con átomos. Esto evita pasar al límite esperanzas de funciones no acotadas sin integrabilidad uniforme.

Para $y_1,\dots,y_k$ distintos y umbrales $t_i$ reales, el perfil $g(y_i)=-t_i$, $g=-\infty$ fuera, es semicontinuo superior. El evento $F_g\le0$ equivale a todas las desigualdades $h(y_i)\le t_i$. Se identifican así las distribuciones finito-dimensionales de la salida. Basta un denso numerable para concluir $\mu=\nu$ en $C(K)$. Si el supremo de (3) no tendiera a cero, se escogerían entradas deterministas con discrepancia uniformemente positiva en una subsucesión y se llegaría a contradicción. No hay selección medible de entradas aleatorias en este argumento. La dirección contraria usa la misma prueba y el enunciado inverso de [28].

## 3. Contraejemplo a la identificación conjunta de núcleos

La distinción entre una salida para cada entrada y la ley conjunta del operador es necesaria. Doy dos leyes de núcleos en $[0,1]^2$ que (1) no distingue. Sean
$$
 A(x)=(1-4x)_+,\qquad B(x)=(4x-3)_+,\qquad
 D_{uv}(x,y)=-32(x-y)^2+u A(x)B(y)+v B(x)A(y)
$$
para $u,v\in\{0,1\}$. Son continuos y acotados. Para $x<x'$, $y<y'$, el incremento
$$
 D(x,y)+D(x',y')-D(x,y')-D(x',y)
$$
es $\ge32(x'-x)(y'-y)$, pues el término parabólico aporta $64(x'-x)(y'-y)$ y cada producto de funciones 4-Lipschitz resta a lo sumo $16(x'-x)(y'-y)$.

Fijados $f,g$, sean $m_{uv}=M(f,D_{uv},g)$. Se tiene $m_{11}=\max(m_{10},m_{01})$ por disjunción de los soportes de los dos aumentos. Además $m_{10},m_{01}\ge m_{00}$. Si ambos superasen estrictamente $m_{00}$, se tendrían dos puntos $(x,y')$, $(x',y)$ de mejora estricta, con $x,y<1/4$ y $x',y'>3/4$. Los cuatro valores de perfil son finitos. La suma de los dos valores del objetivo base en $(x,y)$ y $(x',y')$ supera la suma de los dos valores base cruzados en
$$
 64(x'-x)(y'-y)>16,
$$
pues los términos de perfiles se cancelan. Los dos aumentos cruzados juntos son a lo sumo dos. Por tanto la suma en los puntos sin cruzar con el núcleo base superaría $2m_{00}$, imposible. Así $\min(m_{10},m_{01})=m_{00}$.

En consecuencia las leyes
$$
 Q=\tfrac12(\delta_{D_{00}}+\delta_{D_{11}}),\qquad
 P=\tfrac12(\delta_{D_{10}}+\delta_{D_{01}})
$$
dan la misma ley de $M(f,D,g)$ para todo $f,g$ y $\|Q-P\|_{\rm max}=0$. Sin embargo, en $Q$ los valores de $D$ en $(0,1)$ y $(1,0)$ son iguales casi seguramente, y en $P$ son distintos casi seguramente. Este ejemplo refuta la identificación conjunta a partir de (1) en la clase de [29]. No refuta (3) ni aborda una caracterización que exija hipótesis adicionales sobre un proceso de núcleos entre muchos tiempos.

Como control finito verifiqué en la malla de paso $1/12$ la cota de los incrementos adyacentes y la identidad de los dos pares de máximos en 4085 ensayos de perfiles. Usé aritmética entera tras multiplicar por 144. Con Python y Random(613), en 4096 intentos recorrí las 13 posiciones en cada perfil, primero $f$ y luego $g$, incluyendo cada una si random() era menor que 0.4 y asignando inmediatamente randint(-10000,10000) en las unidades enteras al incluirla. Omití los intentos con algún soporte vacío. La demostración anterior cubre el continuo y todos los perfiles.

## 4. Productos signados, (5)–(6)

Para una ley $A$ de núcleos, la transición $T_A(h,\cdot)$ es la ley de $h\star D$ con $D$ de ley $A$. La medibilidad del §1 permite integrar estas transiciones y sus diferencias. Cada transición de probabilidad contrae la norma de variación de medidas signadas. Para $L_i=(T_{Q_i}-T_{P_i})T_{R_i}$ y cualquier medida signada finita $\xi$ de perfiles,
$$
 \|\xi L_i\|_{\rm var}
 \le\int\|L_i(h,\cdot)\|_{\rm var}\,|\xi|(dh)
 \le\omega_i\|\xi\|_{\rm var}.
$$
Se usa la norma de masa total en módulo, con dual dado por funciones medibles de módulo $\le1$. La cota para $C(K)$ sigue valiendo al considerar la salida como perfil general por inclusión medible. Si se desea evitar la medibilidad del integrando intermedio basta aplicar la dualidad a cada función de prueba por separado y usar directamente el supremo $\omega_i$. No aparece un factor dos adicional.

Se parte de una masa unitaria en la entrada fija y se integran las transiciones anteriores al último factor signado. La norma resultante está acotada por $\prod_{p<r}\omega_{i_p}$. El resto a la derecha de $S_{i_r}$ sólo contiene factores de probabilidad, incluido su separador si corresponde. Se fijan para obtener un perfil de salida hacia atrás. Contra éste y cualquier perfil recibido por la izquierda la integral en $S_{i_r}$ está acotada en módulo por $d_{i_r}$. Así se obtiene (5), también para $r=1$ por el producto vacío. Es lícito agrupar las integrales porque en cada término de probabilidad de la expansión finita el ensayo tiene primer momento por §1. El último paso usa la cota uniforme **después** de integrar en $S_{i_r}$.

El producto es multilineal en las medidas por ser imagen de un producto de medidas independientes. Para último índice $i$, las posiciones anteriores signadas recorren todos los subconjuntos no vacíos de $\{1,\ldots,i-1\}$ en el residuo. La suma de sus pesos es $\prod_{j<i}(1+\omega_j)-1$. Esto da (6). Con $n$ fijo, las hipótesis de (2) en cada posición y los separadores de §2, el máximo de esos coeficientes tiende a cero. El precio $o(1)\sum_i d_i$ sigue siendo válido si algunos $d_i$ se anulan. Para $n$ variable habría que controlar, por ejemplo, $\sum_{j<n}\omega_j$ mediante una tasa adicional.

## 5. Qué paga (7)

Para cualquier lista fija $A$ de factores de probabilidad denoto por $\Pi_A(U)$ el producto con los separadores $U_i$. Si éstos y los $R_i$ son independientes de los demás factores en sus respectivos productos, de primer momento como en §1 y con los mismos dominios de composición, el telescopado y la contracción dan
$$
 \|\Pi_A(U)-\Pi_A(R)\|_{\rm max}\le
 \Sigma,\qquad \Sigma=\sum_{i<n}\|U_i-R_i\|_{\rm max}.
$$
En particular sirve para comparar $\Pi_Q(U)$ con $\Pi_P(R)$ y luego expandir con los $R_i$ fijos. Si se cambian los separadores de **ambos** productos de una diferencia, el triángulo da $2\Sigma$. Tampoco debe invocarse (7) con precio $\Sigma$ para sustituirlos a la vez en todo el residuo signado de (6). Ese residuo se escribe como el producto de $Q$, más $n-1$ veces el de $P$, menos los $n$ productos de probabilidad con sólo una posición cambiada a $Q$. Para cambiar sus separadores en todos los términos basta $2n\Sigma$.

Para un separador de $\delta m$ filas, en la escala de [27, §1] el costo en unidades físicas es $\delta^{1/3}s_m D$ si la cota $D$ está demostrada en sus propias coordenadas. Para $n-1$ de ese tamaño se obtiene exactamente el factor de (7). La anchura transversal en unidades propias crece como $\delta^{-2/3}$ veces la medida en unidades de $m$. Si se unen dos bordes debe usarse su espesor total. La identificación con una franja browniana única requiere la composición sobre todos los cortes intermedios admisibles y centrados compatibles. Por ejemplo, en dos filas brownianas entre cero y uno se maximiza, salvo un término común, la diferencia de los dos brownianos en el tiempo de corte. Restringirlo a la primera mitad puede bajar estrictamente el valor con probabilidad positiva, por la posibilidad de que el incremento de la diferencia en la segunda mitad supere al final toda su oscilación previa. La restricción de una ventana interior es una condición sustancial.

No obtuve de estos argumentos una tasa para (3), uniformidad al disminuir $\delta$, control de la primera variación o fidelidad de un recorte de los valores inviables de OSBD. [28] entra sólo como resultado supuesto en §2. La expansión de §4 y el precio de §5 son argumentos sobre leyes independientes y no necesitan por sí mismos un límite browniano.
