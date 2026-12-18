# Detección de la segunda línea cerca del máximo de dos perfiles

**13 de diciembre de 2026.** Un ensayo para la primera variación de [27]. La entrada en cada franja puede ser un perfil arbitrario en un compacto. Se controla la cercanía de la primera línea a las restricciones que impedirían remuestrearla como un puente.

## 1. El evento

Usamos las unidades y el orden de límites de [30, §1]. Las dos franjas libres brownianas son independientes. Se admiten distintas cantidades de filas suficientemente grandes según $N$, con la normalización de [28, (1)] en cada una. Los compactos se fijan en las coordenadas comunes. Los perfiles de entrada son deterministas, o bien independientes de los dos ambientes, con máximo real y soporte en los compactos. Se permiten las dependencias entre las entradas, condicionando en ambas. Sea $H$ el perfil de salida de la primera franja y $C$ el de la segunda en dirección opuesta. Se toma un punto determinista $z$ de margen al menos dos. Para $N^{-B}\le r\le1$ con $B$ fijado y factores $K_i$ polilogarítmicos, se define
$$
  \mathcal M_r(z)=\{(H+C)(z)\ge\sup_{[z-1,z+1]}(H+C)-K_1r\}.
$$

En la primera franja se traslada el origen de la transformación $W$ de [28] a la entrada $x_0$ situada a la izquierda de todas las entradas permitidas. Se trasladan los dos argumentos por igual. Sean $A_i$ las líneas ordenadas y centradas como en [28, §3], en esas coordenadas, y $X_i(u)$ el máximo en la representación ordenada con el perfil de entrada dado, terminando en el punto $u$ de la línea $i$. El centrado usa el mismo término afín para todas las líneas. Entonces $A_1$ es la salida de la entrada puntual $x_0$ de altura cero y $X_1=H$. Sólo se usa la preservación de los máximos con llegada a la primera línea. Los $X_i$ son continuos en la ventana, que está entera después de los tiempos de entrada. En dicha ventana
$$
  X_i\ge X_{i+1},\qquad X_i-A_i\ \text{es no decreciente},
$$
y, para $v\ge u$,
$$
  (H-A_1)(v)=\max\left\{(H-A_1)(u),\
                \sup_{u\le s\le v}\big(X_2(s)-A_1(s)\big)\right\}.
                                                                    \tag{1}
$$
Es la recursión de los últimos saltos. Escribimos
$$
                 g=A_1(z)-A_2(z),\qquad h=H(z)-X_2(z).
$$

**Proposición.** Se tiene
$$
        \Pr\{\mathcal M_r(z),\ \min(g,h)\le K_2 r\}\le K r^4.     \tag{2}
$$
Las constantes son uniformes en los perfiles indicados y el punto determinista. La afirmación simétrica se usa para $C$ tras invertir la coordenada. En la demostración sustitúyase la tolerancia en ambos eventos por $\rho=K_3 r$ con $K_3\ge\max(K_1,K_2,1)$ fijado. Si cualquier potencia fija del logaritmo por $r$ es mayor que una constante en algún paso, se puede usar la cota uno con $K$ mayor en (2) para esos parámetros.

## 2. Regularidad y puentes auxiliares

### 2.1. Las primeras dos líneas

Se tiene $\Pr(g\le b)\le C b^3$ para $0<b\le1$ en el orden de límites indicado. Además, para un número polinómico en $N$ de intervalos deterministas de longitudes $0<t\le 2$ en la ventana, las oscilaciones de $A_1,A_2$ en cada uno son $\le K\sqrt t$ salvo excepción arbitraria.

Damos detalles de ambas entradas. Por [DOV, §2.3] la ley de las líneas sin centrar es la del movimiento browniano sin intersecciones desde cero. Se puede usar su realización por los valores propios decrecientes de un browniano hermitiano, con entradas diagonales de varianza uno y componentes real e imaginaria fuera de la diagonal de varianza $1/2$. En efecto en espectro simple la fórmula de perturbación de una matriz hermitiana da para el valor propio $\lambda_i$ martingala de varianza uno y deriva $\sum_{j\ne i}1/(\lambda_i-\lambda_j)$, con covariaciones cruzadas cero. La primera derivada es la diagonal en la base propia y el término de segundo orden suma los cuadrados de los coeficientes no diagonales divididos por las diferencias. Por invariancia unitaria resulta el generador de la transformación de los movimientos matados por el Vandermonde armónico. Este último es armónico por alternancia y grado, y la transformación es conservativa por detención y momentos gaussianos. La unicidad en el interior por localización de la ecuación, y la ausencia de colisiones de la ley transformada, identifican las leyes desde estados estrictos. Se pasa al origen común por continuidad de los valores propios al sumar una diagonal de datos iniciales que tiende a cero.

En tiempo uno la densidad conjunta de los valores propios es proporcional a $\Delta(x)^2\exp(-\sum_i x_i^2/2)$ en la cámara. Esto se ve también haciendo tender a cero las puntas iniciales en la densidad de transición de la transformación, el determinante de gaussianas por el cociente de Vandermondes. Al extraer el factor cuadrático de la primera brecha, la densidad restante es logcóncava, pues los demás factores de diferencias positivas lo son en la cámara. Por marginalización, la brecha en unidades $m^{-1/6}$ tiene densidad $x^2 F(x)$ en $x>0$ con $F$ logcóncava. Por [DOV, Teo. 2.1] hay $0<a<b_0<\infty$ fijos con masa $\ge1/2$ en $[a,b_0]$ para $m$ grande. En algún $y$ de ese intervalo se tiene $F(y)\ge c>0$. Si $0<x<a/2$ y $F(x)>1$, la logconcavidad da $F((1-s)x+sy)\ge c' F(x)^{1/2}$ para $1/4\le s\le1/2$. Integrar la densidad en ese tramo acota $F(x)$ por una constante. Resulta la cota cúbica. La varianza temporal en el punto $z$ es $1+O(K_0m^{-1/3})$ y se absorbe por escalamiento. La densidad $x^2F(x)$ también es logcóncava y sus colas lo son por integración. La tensión y la masa en un compacto dan una cola superior exponencial uniforme usando dos cuantiles separados en probabilidad. Con [DOV, Teo. 2.5] se tiene por tanto en tiempo uno $|\lambda_i-2\sqrt m|\le K m^{-1/6}$ para $i\le2$ salvo excepción arbitraria.

Para los incrementos, sean $M_1,M_2$ matrices independientes de la ley a tiempo uno, $M(\theta)=M_1\cos\theta+M_2\sin\theta$. El par de matrices en tiempos $s<t$ cerca de uno tiene la ley de $\sqrt s M_1,\sqrt t M(\theta)$ con $\cos\theta=\sqrt{s/t}$. Los valores propios de $M(\theta)$ son Lipschitz en $\theta$ en cada realización, y para ángulo fijo su derivada es normal estándar porque $M'(\theta)$ es independiente de $M(\theta)$. Por Jensen aplicado a la integral de la derivada, el incremento tiene cola subgaussiana a escala $\theta\le C\sqrt{t-s}$. La parte que viene de cambiar $\sqrt s$ a $\sqrt t$ se centra por $2\sqrt m(\sqrt t-\sqrt s)$ y se acota con las colas puntuales anteriores. En las coordenadas de $A_i$, restar la tangente en uno en lugar de esa secante cuesta $\le C(1+K_0)|u-v|$ para puntos $u,v$ de la ventana. Se obtiene en distancia $l\le2$ una cota de incremento $C(\Lambda+j)^C\sqrt l$ con fallo $\le C\exp(-c C'(\Lambda+j))$ de constante $C'$ arbitraria ajustando el umbral. Ensayando los $2^j$ incrementos de longitud $2^{-j}t$ y sumando en $j$ se deduce la oscilación requerida. Este argumento sólo usa dos tiempos a la vez.

### 2.2. Tres puentes con dos ya ordenados

Se usarán movimientos y puentes de varianza dos. Para un intervalo de longitud $l$ y tres puentes independientes de puntas ordenadas, condicionar los dos inferiores al orden y exigir además quedar por debajo del tercero cuesta a lo sumo
$$
          C(D_0 D_1/l)^2                                       \tag{3}
$$
en probabilidad, con $D_0,D_1$ los diámetros inicial y final. En caso de puntas desordenadas para la prueba el costo es cero. Para la fórmula se divide el determinante triple de reflexión por el del par y la transición del tercero, se trasladan las primeras alturas a cero, y se sacan los factores gaussianos comunes. Con puntas iniciales $0<a<b$ y finales $y_1<y_2<y_3$ queda el cociente
$$
  \frac{\Delta_{23}G-\Delta_{23}F\,\Delta_{12}G/\Delta_{12}F}
       {G(y_3)},\qquad F(y)=e^{ay/(2l)},\quad G(y)=e^{by/(2l)} .
$$
Aquí $\Delta_{ij}F=F(y_j)-F(y_i)$. Las dos razones de diferencias de $G$ y $F$ son promedios de $G'/F'$ en sus respectivos intervalos. La diferencia entre los promedios se acota por $D_1 (b/a)((b-a)/(2l))e^{(b-a)y_3/(2l)}$. Usar $\Delta_{23}F\le D_1(a/(2l))F(y_3)$ da (3). Las coincidencias se pueden tomar por límite cuando se parta de dos líneas de Dyson desde origen común.

Si el par se condiciona además por un piso inferior continuo, la cota sigue siendo válida. El evento de techo es decreciente en el par, y el piso creciente. La asociación se justifica como en [08, §4], pues cada densidad de transición gaussiana es TP$_2$ y el indicador de orden conserva la propiedad al multiplicar. Se usan mallas anidadas y continuidad, con probabilidad nula de mero toque para los puentes de puntas estrictas por el argumento de [28, §2]. La misma asociación permite quitar pisos para cualquier funcional decreciente del par.
### 2.3. Puentes con separación inicial grande

En un intervalo de longitud $l$ revelemos los datos exteriores de las primeras dos líneas incluidas sus puntas, las líneas inferiores completas y los datos exteriores de cualquier puente independiente usado a la vez. Supongamos que la brecha inicial es $g\gg\Lambda^2 K_4\sqrt l$ y que la desviación de cada punta final respecto de su propia inicial es $\le K_4\sqrt l$, donde $K_4\ge1$ cubre la regularidad de §2.1. Sea $F$ un ensayo de valor en $[0,1]$ de los dos puentes, decreciente en la **segunda** curva con la primera y las puntas fijas. No se exige monotonía en la primera. Para estimar su media en el evento de regularidad, se puede usar como mayorante la media con ambos puentes ordinarios independientes aumentada por un factor $1+O_A(N^{-A})$.

En efecto fijando la segunda curva regular, la primera es un puente que debe superarla. El condicionamiento tiene probabilidad $\ge1-O_A(N^{-A})$ por la cuerda y las colas del puente. Se acota el ensayo por su integral libre en la primera curva, con el factor indicado. Esta integral es decreciente en la segunda. Se retira la condición de regularidad de la segunda antes de promediar con la verdadera ley marginal de esa curva. Por §2.2 se puede retirar su piso inferior manteniendo el orden del par, pues el funcional depende sólo de la segunda. Finalmente para los puentes libres entre las puntas dadas la probabilidad de orden mutuo también es $\ge1-O_A(N^{-A})$. Esto da la comparación. En todo uso, si las condiciones de puntas no se cumplen, la regularidad de la fuente falla, o bien no se aplica la comparación.

### 2.4. Un ensayo de dos filas ante una tercera

Sean $\xi_1,\xi_2,\xi_3$ puentes independientes desde cero de duración $l$ con puntas de módulos $\le K_4\sqrt l$. Entonces
$$
 \Pr\left\{\sup_{0\le s\le u\le l}
  [\xi_2(s)+\xi_1(u)-\xi_1(s)+\xi_3(u)]\le 2\rho\right\}
             \le K\,\rho^2/l+O_A(N^{-A}).                        \tag{4}
$$
En $l'=l/\Lambda^c$ con $c$ suficientemente grande, se retienen realizaciones con valores en $l'$ de módulo $\le K_5\sqrt{l'}$ salvo excepción arbitraria por colas gaussianas. Se fija $K_5$ para esa precisión y $c$ después, haciendo $K_4/\Lambda^{c/2}\le1$. Respecto de tres movimientos independientes la densidad hasta $l'$ es entonces acotada por una constante por el cociente de gaussianas, tomando $c$ aún mayor que dos veces la suma de los grados de $K_4,K_5$. Para los movimientos, el máximo de las primeras dos filas hasta $u$, como proceso en $u$, tiene ley de la línea superior de dos movimientos ordenados desde origen común por [DOV, §2.3]. Se le exige quedar bajo el movimiento independiente $2\rho-\xi_3$. Basta hacerlo hasta $l'$. Si $\rho>\sqrt{l'}$ se usa uno. Si no, las puntas de las tres curvas en $l'$ están en diámetro $\le K\sqrt{l'}$ salvo excepción arbitraria por gaussianas y la ley de dos valores propios. Aplicar (3) con $D_0=2\rho$ y ese diámetro da (4). El uso de (3) en la entrada común se obtiene tomando el límite del par desde puntas distintas, con la ley de las dos líneas en $l'$ convergente y sus puentes condicionados. También se puede aumentar primero el techo arbitrariamente poco para pasar al evento por convergencia uniforme del proceso desde puntas separadas.

## 3. Costo en el pasado de la proximidad a la segunda línea

En todo lo que sigue se reemplazan los incrementos de $C$ por los dos movimientos independientes $B^-,B^+$ de [30, (4)] para obtener condiciones necesarias, pagando la excepción una vez. La condición pasada se relaja a
$$
        E_-=\left\{\sup_{0\le u\le1}
                     [H(z-u)-H(z)+B^-(u)]\le\rho\right\}.
$$
Se toma una potencia $K_6$ suficientemente grande. Se tiene
$$
                \Pr(E_-,h\le\rho,\ g>K_6\rho)\le K r^2.           \tag{5}
$$

Para probarlo fijamos $l_0=(K_7\rho)^2$ con $K_7$ un polilogaritmo suficientemente grande según $K_4$, y $K_6$ bastante mayor que $\Lambda^2 K_4 K_7$. Suponemos $K_6\rho\ll1$, pues el resto se cubre en (2) aumentando $K$. Si $H-A_1$ no aumenta en $[z,z+l_0]$ y $h\le\rho$, la condición necesaria por (1) y la monotonía de $X_2-A_2$ es
$$
 \sup_{0\le u\le l_0}
 [A_2(z+u)-A_2(z)-(A_1(z+u)-A_1(z))]\le\rho .
$$
Los datos de $E_-,h,g$ se leen en el pasado de las líneas ordenadas y en $B^-$. Fijando esos datos a través del exterior se aplica §2.3 al ensayo precedente. Para los dos puentes libres, la diferencia es un puente de varianza cuatro con punto final de módulo $\le 2K_4\sqrt{l_0}$. Por reflexión el costo es $\le C(1+K_4)\rho/\sqrt{l_0}$, menor que $1/3$ al elegir $K_7$ grande. Por tanto en la cuenta de (5) la alternativa sin aumento cuesta a lo sumo la mitad de la probabilidad allí buscada más el fallo de regularidad. La alternativa con aumento cuesta $K r^2$ por [30, (6)] con $T=l_0$. Absorbiendo se tiene (5). No se impone que una salida estacionaria esté fijada al desintegrar los puentes de la representación ordenada.
## 4. El futuro con la restricción del máximo

Sea
$$
        E_+=\left\{\sup_{0\le u\le1}
                  [H(z+u)-H(z)+B^+(u)]\le\rho\right\}.
$$
La ley de $B^+$ es independiente de $B^-$ y de toda la primera cara. La comparación con $C$ ya fue retirada al definir estos dos ensayos.

Si $g\le K_6\rho$, basta la probabilidad de esa brecha acotada por $C(K_6\rho)^3$ y el costo del futuro. En efecto, $E_+$ requiere
$$
           A_1(z+u)\le A_1(z)+\rho-B^+(u)\quad(0\le u\le1).
$$
Con las puntas fijas de los tres procesos y el exterior de las dos líneas superiores, se usa §2.2 con diámetro inicial $g+\rho$, diámetro final $\le K$ por regularidad. Si falta el orden en el extremo se descarta el ensayo. Así se paga a lo sumo $K r^2$ adicional. La contribución es $\le K r^5$.

Supongamos $g>K_6\rho$ y $h\le\rho$. Usamos $d=1$ para $g\ge1$ y clases diádicas $d\le g<2d$ para $g<1$. Sea
$$
                       l=d^2/\Lambda^{c_0},
$$
con $c_0$ suficientemente grande para §2.3 y $l<1/2$. En $[0,l]$ usamos incrementos $\xi_i(u)=A_i(z+u)-A_i(z)$, $i=1,2$, y $\xi_3=B^+$. Para $s\le u$, se puede seguir el óptimo hasta la segunda línea en $z$, continuar en esa línea hasta $z+s$ y acabar en la primera. Como $h\le\rho$, se necesita el ensayo (4) de §2.4. Es decreciente en la segunda curva. En $[l,1]$ basta imponer el techo anterior sobre $A_1$.

Se fijan el pasado de las líneas y $B^-$, las líneas inferiores, las puntas de los tres procesos en $0,l,1$ y los exteriores. La hipótesis de (5) está en los datos. Las dos ventanas de puentes son condicionalmente independientes. En la corta se usa §2.3 y luego (4), lo que da $K\rho^2/l+O_A(N^{-A})$ en la cuenta con regularidad. En la larga, para $d<1$ el diámetro de las tres alturas en $l$ es $\le K d$ ya que $g<2d$, $\rho\le 2d/K_6$ y los tres incrementos están acotados por $K\sqrt l$. En $1$ el diámetro es $\le K$. Por (3) se paga $\le K d^2$. Para $d=1$ basta uno en esa segunda ventana. La regularidad de los incrementos de $B^+$ se obtiene directamente de su ley. Las restricciones de regularidad nunca se usan como condicionamiento en un interior.

El producto cuesta $\le K r^2$ más errores arbitrarios en cada clase. Integrando sobre los datos, (5) paga $K r^2$ adicionales en total. Las clases caben en un número logarítmico, la suma de excepciones se hace con margen. Esto prueba (2). El argumento permite intervalos fijos de longitud positiva distinta de uno a ambos lados de $z$, cambiando constantes, por las mismas cuentas de puentes.

## 5. Paso de un sitio a una ventana

Como consecuencia, en cualquier intervalo determinista de longitud $\le K_8 r^2$ dentro de la ventana con márgenes de al menos dos se tiene
$$
 \Pr\left\{\begin{array}{l}
 \exists x\ \text{del intervalo con }\mathcal M_r(x),\\
 \exists y\ \text{del intervalo con }\
 \min\{A_1(y)-A_2(y), H(y)-X_2(y)\}\le K_2 r
 \end{array}\right\}\le K r^4 .                                   \tag{6}
$$
En efecto en su extremo derecho $z$ se conserva la cercanía al máximo en $[z-1/2,z+1/2]$, con el umbral ampliado a $K r$. La oscilación en la ventana cuesta $K r$ para $H,C$ por [30, (1)] y los módulos brownianos, y para $A_1,A_2$ por §2.1. Para $X_2$ basta $X_2(z)\ge X_2(y)+A_2(z)-A_2(y)$. Se aplica (2) en ese extremo. En particular si $H-A_1$ aumenta en el intervalo, la segunda línea de (6) se cumple por (1). Ninguna de estas afirmaciones supone máxima la entrada de una sola trayectoria determinista entre todas las fuentes.

Cubriendo un compacto de longitud $\le K$ por intervalos de longitud $r^2$, el precio agregado es $K r^2$. Este es un margen de orden cuadrático en la escala local de alturas, después de seleccionar el lugar próximo al máximo. Esta estimación de probabilidad no implica por sí misma una cota de primera variación para las diferencias signadas de [29].
