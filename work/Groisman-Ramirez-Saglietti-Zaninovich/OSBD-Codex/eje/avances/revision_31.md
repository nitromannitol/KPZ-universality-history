# Revisión adversarial de los pisos cerca del máximo

**13 de diciembre de 2026.** Revisé [31](31_pisos_en_el_maximo.md), SHA-256 81d297bfd395f2741202a629e81bf33aa766e71e95b686b0a004b18444e46702. Las fórmulas sin prefijo remiten a esa versión. Tomé [30, (1)–(4), (6)](30_caras_brownianas.md) como insumo, con la independencia conjunta precisada en su §1.

**Dictamen favorable a (2)–(6).** El costo es $\le K r^4$ para una celda determinista y $\le K r^2$ al cubrir el compacto con las condiciones locales indicadas. La primera comparación de puentes exige conservar la regularidad como indicador en la fuente. El cobro del pasado exige olvidar el acoplamiento estacionario de la primera cara al volver a su ley de líneas. La transferencia al extremo derecho de una celda necesita la variante de [30, (6)] con horizonte pasado $1/2$. En §6 la compruebo con sus propios insumos. No encontré una pérdida de potencia.

## 1. Ley, origen y perfiles admitidos

Tomo $\Lambda=\log(2+N)$ y $K$ para factores polilogarítmicos variables. Se fija $B>0$, $N^{-B}\le r\le1$ y un compacto transversal dentro de $[-K_0,K_0]$, incluidos el origen de referencia $x_0$ y las ventanas con sus márgenes. Primero se fija $N$ y se piden las dos alturas suficientemente grandes según $N$. Después se hace crecer $N$. No se necesita una tasa de convergencia de las líneas en la altura de la franja. Las dos caras son independientes. Se puede condicionar en las dos entradas si **el par** es independiente de los dos ambientes y los auxiliares. Esto permite la dependencia entre las entradas.

Entiendo los perfiles arbitrarios en la clase de [28, §1](28_suavizado_browniano.md). Para entradas deterministas de máximo real sin semicontinuidad superior también sirven supremos y la envolvente semicontinua superior sobre el compacto, pues el peso de cada entrada a una punta fija es continuo en la entrada. Con perfiles aleatorios se requiere la medibilidad correspondiente en hipógrafos. Las estimaciones son uniformes en cada perfil admisible. No se está controlando el suceso de que exista algún perfil elegido después de ver las líneas que haga pequeño el obstáculo.

Sea $m$ la altura de la primera cara. En la transformación desde $x_0$ las coordenadas físicas son $2(x-x_0)m^{-1/3}$ en la partida y $t(y)=1+2(y-x_0)m^{-1/3}$ en la llegada. Todas las entradas son no negativas y anteriores a todas las llegadas para $m$ grande. La [Proposición 4.1 de Dauvergne, Ortmann y Virág, p. 23](https://arxiv.org/pdf/1812.00309#page=23) da la igualdad de máximos desde la línea $m$ hasta la primera. Así $A_1$ es la salida de la entrada puntual de referencia y $X_1=H$ en el mismo ambiente. Los $X_i$ para $i>1$ se definen directamente en las líneas ordenadas.

Concretamente el aporte al máximo $X_i(y)$ desde $x$ es
$$
 f(x)+m^{1/6}\big(WB[(2(x-x_0)m^{-1/3},m)\to(t(y),i)]
                       -2\sqrt m-2(y-x)m^{1/6}\big).
$$
Escribo $g(y)=A_1(y)-A_2(y)$, $h(y)=H(y)-X_2(y)$, $g=g(z)$, $h=h(z)$ y $\rho=K_3 r$ con $K_3\ge\max(K_1,K_2,1)$. El costo centrado de continuar en la línea $i$ entre $u$ y $v$ es $A_i(v)-A_i(u)$, pues se cancela el término inicial. Esto acredita la monotonía de $X_i-A_i$. El salto final sin duración da $X_i\ge X_{i+1}$. Clasificar por haber entrado a la primera línea antes de $u$ o saltar a ella en $s\in[u,v]$ da exactamente (1). La continuidad de los máximos en la salida se deduce del módulo de los núcleos continuos en las dos puntas sobre compactos para $m$ fijo. Se pueden parametrizar los tiempos intermedios por fracciones de la duración en un simplex compacto. Las variables $H$ hasta $z$ y $X_2(z)$ se leen en el pasado de las líneas $WB$, aunque el punto de entrada que optimiza cambie con la punta.

## 2. Ley de las líneas y regularidad uniforme

### 2.1. Identificación de la ley y puentes

Cotejé el [§2.3 de *The directed landscape*, p. 14](https://arxiv.org/pdf/1812.00309#page=14). En el texto extraído aparece la incompatibilidad de índices entre alturas iniciales $i\varepsilon$ y orden decreciente señalada en la [revisión de 28, §6](revision_28.md). No pude comprobar la imagen de esa página. La lectura coherente usa datos iniciales estrictamente decrecientes. La derivación por RSK de dicha revisión da independientemente la ley a partir de la transformación. Detallo además el paso desde la descripción de movimientos condicionados, para precisar por qué la transformación por Vandermonde de [31, §2.1] es la requerida.

En dimensión $m$ fija, en la cámara decreciente, sea $p_t^0(x,y)=\det[\phi_t(y_j-x_i)]$ la transición matada en la primera colisión, con $\phi_t$ normal de varianza $t$. La reflexión en el primer encuentro justifica el determinante. Sea $\Delta$ el Vandermonde positivo en la cámara y $k=m(m-1)/2$. Es armónico por alternancia y grado. Se tiene $\int p_t^0(x,y)\Delta(y)\,dy=\Delta(x)$ por detención y momentos gaussianos. La transición transformada es $p_t^\Delta(x,y)=p_t^0(x,y)\Delta(y)/\Delta(x)$.

Para $a$ interior fijo y $s\downarrow0$,
$$
 \frac{p_t^0(sa,y)}{\Delta(sa)}
 \longrightarrow
 \frac{t^{-k}}{\prod_{j=0}^{m-1}j!}\Delta(y)\prod_j\phi_t(y_j).
$$
Se extraen los factores gaussianos y se expande el determinante de exponenciales. Los menores grados distintos son $0,\ldots,m-1$. El resto dividido por $s^k$ queda dominado por una gaussiana multiplicada por un polinomio y una exponencial lineal en $|y|$, por el resto de Taylor a orden fijo. En particular, para la supervivencia $S_T(x)=S_1(x/\sqrt T)$ se tiene $S_T(x)\sim c_m T^{-k/2}\Delta(x)$ para $T\to\infty$ y $x$ fijo interior o $x=\varepsilon a$, $\varepsilon\downarrow0$. En las densidades conjuntas de tiempos positivos hasta $t$, desde $\varepsilon a$ y condicionadas a supervivencia hasta $T=1/\varepsilon$, aparece el cociente $S_{T-t}(y)/S_T(\varepsilon a)$ en el último estado $y$. La expansión inicial y ese cociente dan la entrada de densidad proporcional a $\Delta^2\prod\phi$ y las transiciones $p^\Delta$. La masa límite es uno por la identidad armónica y la dominación anterior, de modo que se identifican las distribuciones conjuntas.

Para el browniano hermitiano con la normalización de [31], el incremento diagonal en una base propia tiene varianza uno y los productos de los incrementos no diagonales conjugados aportan $dt$ por par. Por perturbación en espectro simple resulta la deriva $\partial_i\log\Delta$ y la matriz de covariaciones identidad. Este es el generador de $p^\Delta$. La localización en compactos interiores da unicidad hasta la salida y la ley transformada es conservativa, sin colisión en tiempos finitos. Desde datos iniciales que tienden a cero se acoplan las matrices sumando una diagonal determinista. La diferencia de valores propios está acotada uniformemente en tiempo por la norma de esa diagonal. Queda justificado usar la ley de valores propios como proceso, incluida la entrada común.

En un intervalo de puntas interiores fijadas los cocientes de Vandermondes se cancelan. Las leyes interiores son de puentes independientes condicionados al orden. Dadas las líneas inferiores, la única restricción adicional para el par superior es superar la tercera línea. Al fijar además las puntas en un tiempo intermedio se factoriza la ley en las dos ventanas, incluidas las respectivas restricciones de orden y piso. El cambio $t(y)$ y la multiplicación por $m^{1/6}$ dan varianza dos. Restar la misma función afín conserva el orden y la descripción por puentes entre las puntas transformadas.

### 2.2. Repulsión y oscilaciones

La primera brecha reescalada a tiempo uno tiene densidad $x^2F_m(x)$ para $x>0$. Después de extraer el factor de la brecha en la densidad anterior quedan una gaussiana y productos de potencias de diferencias positivas en un dominio convexo. La marginal logcóncava se obtiene por el teorema de Prékopa tras un cambio lineal de coordenadas. El [Teorema 2.1 de DOV, p. 15](https://arxiv.org/pdf/1812.00309#page=15) da convergencia y separación estricta de las dos primeras líneas en la escala usada. Por tanto existen $0<a<b_0$ fijos con masa $\ge1/2$ entre ellos, y $F_m(y)\ge c>0$ en algún $y$ de ese intervalo. Para $x<a/2$ y $F_m(x)>1$, los puntos $(1-s)x+sy$, $1/4\le s\le1/2$, forman un intervalo de longitud $\ge a/8$ situado por encima de $a/4$. Allí $F_m\ge c' F_m(x)^{1/2}$. Al integrar se acota $F_m(x)$ uniformemente. Para $b\ge a/2$ basta uno en la cota cúbica. La brecha en $z$ tiene el factor adicional $\sqrt{t(z)}\asymp1$, de modo que $\Pr(g\le b)\le C b^3$ para $0<b\le1$.

La función de supervivencia de esa brecha a tiempo uno es logcóncava, vale uno en cero y es $\le1/2$ en $b_0$. Esto da una cola exponencial uniforme. Con el [Teorema 2.5 de DOV, p. 16](https://arxiv.org/pdf/1812.00309#page=16) para la primera línea se controlan ambas alturas en unidades $m^{-1/6}$ alrededor de $2\sqrt m$.

Para los incrementos tomo $s=t(u)<t=t(v)$ y matrices $M_1,M_2$ estándar independientes. En $M(\theta)=M_1\cos\theta+M_2\sin\theta$ la derivada del valor propio ordenado $\lambda_i$ para cada ángulo fijo es normal estándar, por independencia de $M'(\theta)$ e invariancia unitaria. La trayectoria en ángulo es Lipschitz casi seguramente. Por Fubini y Jensen,
$$
 \mathbb E\exp\!\left(p\,\frac{\lambda_i(M(\theta))-\lambda_i(M_1)}{\theta}\right)
 \le e^{p^2/2},\qquad \theta>0.
$$
No hace falta independencia entre derivadas. Con $\cos\theta=\sqrt{s/t}$ el par de matrices $\sqrt s M_1,\sqrt t M(\theta)$ tiene la ley correcta a los dos tiempos. Se cumple $m^{1/6}\sqrt t\,\theta\le C\sqrt{v-u}$. El otro término aleatorio es $(\sqrt t-\sqrt s)m^{1/6}(\lambda_i(M_1)-2\sqrt m)$ y la diferencia determinista después de centrar es
$$
 2m^{1/3}(v-u)\left(\frac{2}{\sqrt t+\sqrt s}-1\right),
$$
de módulo $\le C(1+K_0)|v-u|$. Para $v-u\le2$ todo queda controlado en unidades $\sqrt{v-u}$. En el nivel diádico $j$ de un intervalo de longitud $t_0$, las $2^j$ pruebas con fallo individual $\le C e^{-C'(\Lambda+j)}$ son sumables con $C'$ suficientemente grande. La suma de los umbrales $C(\Lambda+j)^C 2^{-j/2}\sqrt{t_0}$ da $K\sqrt{t_0}$. El factor puede prefijarse para un número polinómico de intervalos sin conocer sus longitudes.

## 3. Tres puentes, piso y comparación cuando la brecha es grande

**Cociente (3).** Ordeno de abajo arriba. Para puntas iniciales $0,a,b$ con $0<a<b$ y finales $y_1<y_2<y_3$, el cociente de la transición matada triple por la del par inferior y la transición del tercero da la probabilidad condicional buscada. Las varianzas son dos. Sacando los factores gaussianos queda exactamente la expresión de [31, §2.2] con $F(y)=e^{ay/(2l)}$ y $G(y)=e^{by/(2l)}$. Se resta el promedio de $G'/F'$ en $[y_1,y_2]$ del promedio en $[y_2,y_3]$, con pesos $F'$. La diferencia es a lo sumo $D_1\sup(G'/F')'$. Multiplicar por $\Delta_{23}F/G(y_3)$ da la cota $D_1^2 b(b-a)/(4l^2)\le (D_0D_1/(2l))^2$. No hay pérdida al hacer pequeño $a$.

**Asociación.** En malla temporal las transiciones gaussianas son TP$_2$ y los indicadores de orden son estables por mínimo y máximo. La ley del par con orden es asociada por FKG. Se pasa a mallas densas con interpolación lineal. El mero toque tiene probabilidad cero para puntas estrictas, incluso contra un piso continuo fijo por el argumento de [28, §2] con una componente gaussiana constante en cada subintervalo interior. La aceptación del piso es positiva por soporte de los puentes entre puntas estrictas. La asociación pasa primero a funciones continuas acotadas crecientes. Para un conjunto creciente medible se aproxima su masa desde dentro por un compacto $K'$ y se toma su cierre hacia arriba, aún contenido en el conjunto. El indicador de ese cierre es límite de las funciones crecientes continuas
$$
 \left(1-n\inf_{y\in K'}\|(y-x)_+\|_\infty\right)_+ .
$$
Así se obtiene también la asociación para pruebas borelianas acotadas monótonas. Condicionar además por el piso aumenta las curvas en orden estocástico. Se puede eliminar el piso para acotar por arriba una prueba decreciente, manteniendo el orden del par. Para un techo aleatorio independiente cabe fijar primero su trayectoria y luego volver a integrarla.

**Prueba que sólo decrece en la segunda curva.** Sean $X,Y$ los puentes libres independientes de la primera y segunda líneas, y $\nu$ su ley conjunta condicionada a $X>Y>F_0$ con piso fijo. Con la separación y puntas de [31, §2.3] y $\sup|Y-Y(0)|\le K_4\sqrt l$, la cuerda de $X$ supera toda esa curva por al menos $g-2K_4\sqrt l$. Por reflexión, $\Pr(X>Y\mid Y)\ge1-\epsilon_N$ bajo la ley libre de $X$, con $\epsilon_N\le C e^{-c\Lambda^4}$. La probabilidad libre de $X>Y$ también es $\ge1-\epsilon_N$ ajustando constantes.

Para $0\le T(X,Y)\le1$ decreciente en $Y$ y definido en todos los pares, sea $\overline T(y)=\mathbb E_X T(X,y)$ bajo la ley libre. Si $G$ exige al menos la regularidad indicada de $Y$, entonces
$$
 \mathbb E_\nu[\mathbf1_G T]\le
 (1-\epsilon_N)^{-1}\mathbb E_\nu \overline T(Y)
 \le (1-\epsilon_N)^{-1}\mathbb E[\overline T(Y)\mid X>Y]
 \le (1-\epsilon_N)^{-2}\mathbb E T(X,Y).
$$
En el primer paso se integra en la primera curva para cada segunda regular y luego se descarta su regularidad. El segundo paso usa la asociación para una función sólo de $Y$. Esta es una cota de la integral con el indicador de regularidad. Una cota de la esperanza condicionada a esa regularidad requeriría controlar otro denominador. Las dos pruebas de [31, §§3–4] están definidas fuera del orden y son decrecientes en la segunda curva con su valor inicial fijo. No se necesita monotonía en la primera.

## 4. El ensayo de dos filas, (4)

Para un puente desde cero a $p$ en tiempo $l$, sea $l'=\tau l$ con $\tau=\Lambda^{-c}$. La densidad hasta $l'$ respecto de un movimiento de varianza dos, en valor $x$ en $l'$, es
$$
 (1-\tau)^{-1/2}
 \exp\!\left(\frac{2px-x^2-\tau p^2}{4l(1-\tau)}\right).
$$
Para $|p|\le K_4\sqrt l$ y $|x|\le K_5\sqrt{l'}$ se acota uniformemente si $K_4 K_5\sqrt\tau\le1$. Se elige $K_5$ para colas gaussianas de la precisión pedida y luego $c$ suficientemente grande. La media del puente en $l'$ en unidades $\sqrt{l'}$ es de módulo $\le K_4\sqrt\tau\le1$, por lo que la excepción se paga bajo las leyes verdaderas de los tres puentes.

Ahora sólo se exige el ensayo hasta $l'$ con tres movimientos independientes. El máximo $\max_{s\le u}\{\xi_2(s)+\xi_1(u)-\xi_1(s)\}$, $0\le s\le u$, es la primera línea de dos movimientos ordenados de varianza dos desde cero, como proceso. El tercero es $2\rho-\xi_3$. Si $\rho>\sqrt{l'}$, basta uno con un factor $\Lambda^c$ en (4). Si $\rho\le\sqrt{l'}$, las puntas finales tienen diámetro $\le K\sqrt{l'}$ salvo fallo arbitrario por gaussianas y la ley de dos valores propios. Si quedan desordenadas, el evento es imposible.

Para evitar condicionar dos puentes ordinarios al orden desde el mismo punto, se puede realizar el par con una matriz browniana de varianza correspondiente. Se suma la diagonal $(0,-\varepsilon)$, $0<\varepsilon<\sqrt{l'}$. La línea superior sólo puede bajar por el principio variacional. El ensayo de techo del par original implica el del par separado. Su diámetro inicial es $2\rho+\varepsilon$, y el cambio de puntas finales es $\le\varepsilon$. En la realización separada se usa (3) dadas las puntas y se deja $\varepsilon\downarrow0$. El costo es $\le K\rho^2/l'+O_A(N^{-A})$, lo que da (4). Este paso no condiciona la orientación de una trayectoria que realiza el máximo de las dos filas.

## 5. Desintegraciones en el pasado y en el futuro

Se reemplazan los incrementos de $C$ por los menores $B^-,B^+$ de [30, (4)] para obtener $E_-,E_+$ necesarios, con costo de excepción arbitraria. Se olvida la comparación. Los movimientos son independientes entre sí y conjuntamente independientes de la primera cara. Después de fijar sus puntas, la deriva $-D'$ desaparece de la ley de sus puentes. No se revelan los conductores originales de la primera cara ni los auxiliares estacionarios de esa cara al condicionar líneas de $WB$.

**Orden de las elecciones.** Se puede tomar la precisión de excepción con $A>10B+20$ y reservar margen para las uniones. Con los compactos y esa precisión se fijan las derivas de [30]. Se toma $K_4$ para las oscilaciones de las dos líneas y de $B^+$, incluyendo su deriva. Es válido para cualquier lista del tamaño polinómico requerido de intervalos deterministas. Se fijan $K_3$ para las tolerancias, $K_7\ge C(1+K_4)$ con $C$ suficientemente grande y $K_6\gg\Lambda^2 K_4 K_7$. En (4) se toman $K_5,c$ como en §4 de esta revisión, y para la ventana corta de futuro se exige $\Lambda^{c_0/2}\gg\Lambda^2 K_4$. Todo esto se hace antes de los ensayos respectivos. Si $K_6\rho\ge1/4$ la cota uno se absorbe en $K r^4$ y también en $K r^2$. En adelante $K_6\rho<1/4$ y $l_0=(K_7\rho)^2<1$.

**Absorción del pasado.** Escribo $F=\{E_-,\,h\le\rho,\,g>K_6\rho\}$. Si $H-A_1$ no aumenta en $[z,z+l_0]$, se cumple en esa ventana
$$
 X_2(z)+A_2(z+u)-A_2(z)\le H(z+u)=H(z)+A_1(z+u)-A_1(z).
$$
En $F$ esto implica el ensayo de diferencia de [31, §3]. Se fija el exterior de las dos líneas en esa ventana, las inferiores completas, las entradas y $B^-$. El evento $F$ es medible en estos datos. Se aplica §3 de esta revisión a la prueba interior con el indicador de regularidad. La diferencia libre es un puente de varianza cuatro con punta $p$ de módulo $\le2K_4\sqrt{l_0}$. Para $p<\rho$ la probabilidad de permanecer bajo $\rho$ es
$$
 1-\exp\!\left(-\frac{\rho(\rho-p)}{2l_0}\right)
 \le \frac1{2K_7^2}+\frac{K_4}{K_7}.
$$
Para $p\ge\rho$ cuesta cero. Con la elección de $K_7$, aun incluyendo los factores de comparación se paga $\le\tfrac12\Pr(F)+O_A(N^{-A})$ por la alternativa sin aumento. En la alternativa con aumento se olvidan las dos brechas y se usa [30, (6)] con $T=l_0$ y un polilogaritmo prefijado que cubra $D'$ y $(K_7K_3)^2$. Se obtiene $\Pr(F)\le\tfrac12\Pr(F)+Kr^2+O_A(N^{-A})$, que prueba (5).

**Futuro con $g\le K_6\rho$.** La monotonía de $H-A_1$ da el techo $A_1(z)+\rho-B^+(u)$ sobre $A_1(z+u)$. Basta este requisito. Se fijan las puntas y los exteriores, con la línea inferior como piso. La brecha en $z$ es exterior y el diámetro inicial es $g+\rho$. El final es $\le K$ en puntas regulares. Por (3), retirando el piso como en §3, se paga $K r^2$ condicionalmente. Al integrar se multiplica por la probabilidad de la brecha $\le C(K_6\rho)^3$. La contribución es $\le K r^5$ más excepción arbitraria. No se requiere independencia entre la brecha y el futuro.

**Futuro con $g>K_6\rho$ y $h\le\rho$.** Para cada clase diádica $d\le g<2d$ de $g<1$, y para $d=1$ en $g\ge1$, se usa el tiempo determinista $l=d^2/\Lambda^{c_0}$. En $0\le s\le u\le l$, continuar un óptimo de $X_2(z)$ hasta $z+s$ y subir a la primera línea da
$$
 H(z+u)-H(z)\ge -h+\xi_2(s)+\xi_1(u)-\xi_1(s).
$$
En $E_+$ se necesita por tanto (4) con $\xi_3=B^+$. En $[l,1]$ basta el techo usado para $g$ pequeño.

Para la clase fijada se revelan las entradas, el pasado de las líneas, $B^-$, las líneas inferiores, los exteriores de las primeras dos líneas y de $B^+$ y las puntas en $0,l,1$ en coordenadas desde $z$. $F$ y la clase pertenecen a esta información. Las ventanas cortas y largas se desintegran independientemente con sus pisos. Del evento de regularidad sólo se retienen las cotas de puntas y la oscilación de la segunda curva en la ventana corta necesaria en §3. Así se puede multiplicar la cota corta con indicador por la larga. Los perfiles de entrada después de evolucionar en la ventana corta no se condicionan como datos de la larga. En particular el techo de la larga usa $A_1(z)$ y $B^+$, sin exigir el valor de $H(z+l)$.

Se tiene $g/\sqrt l\ge\Lambda^{c_0/2}$. En la corta se usa la prueba decreciente en la segunda curva y luego (4), con costo $\le K\rho^2/l+O_A(N^{-A})$. En la larga para $d<1$ el diámetro inicial de las tres líneas es $\le g+\rho+K\sqrt l\le K'd$ y el final es $\le K'$ en puntas regulares. Por $1-l\ge1/2$ y (3) se paga $K d^2$. Para $d=1$ se usa uno, evitando exigir una cota superior de $g$. El producto está acotado por $K'\rho^2\Lambda^{c_0}$ más excepción arbitraria en ambas ramas. Tras integrar se multiplica por $\Pr(F\cap\{\text{clase}\})$. Las clases son disjuntas en $g$ y hay $O(1+B\log N)$ relevantes. Sumando y usando (5) resulta $K r^4$. Esto prueba (2), también al invertir la coordenada para la otra cara.

## 6. De un punto a una celda

Al trasladar el ensayo al extremo derecho de una celda se acorta el horizonte. Hace falta justificar también el uso de [30, (6)] en el pasado acortado. Sea $a>0$ fijo, por ejemplo $1/2$. Con la comparación de [30, (1)] un techo sobre $H(z-u)-H(z)+B^-(u)$ en $[0,a]$ implica el mismo techo para $U(z-u)-U(z)+B^-(u)$. El aumento de $H-A_1$ exige el de $U-L$. Por [30, (2)–(3)] esta última condición se cobra independientemente del ensayo del pasado, con precio $\le D(C\sqrt T+2DT)$. El ensayo del pasado cuesta $\le C_a(1+D+D')\rho$ para $\rho\le1$, por reflexión de un movimiento de varianza cuatro y deriva $-D-D'$ hasta $a$. Se obtiene el mismo $K r^2$ de [30, (6)] para $T\le K r^2$. La alternativa sin aumento no cambia. En el futuro acortado se toma $l<a/2$ y se reemplaza $1-l$ por $a-l$ en el denominador de (3). Esto da (2) con horizonte $1/2$.

Sea $I$ el intervalo de (6) y $z$ su extremo derecho, tomando la clausura si hace falta. Si $K_8r^2\ge1/2$ basta la cota uno. En el resto, para todo $x\in I$,
$$
 [z-1/2,z+1/2]\subseteq[x-1,x+1].
$$
Las oscilaciones en $I$ de $H,C$ se acotan por las de sus respectivas parejas de [30, (1)] y las colas de oscilación browniana con deriva, dando $K r$ salvo excepción arbitraria. Las de $A_1,A_2$ admiten el mismo control por §2.2. Si $\mathcal M_r(x)$ ocurre, en $z$ se cumple el ensayo acortado con tolerancia $K r$. Para la brecha en $y$ basta observar que
$$
 \begin{split}
 g(z)&\le g(y)+\operatorname{osc}_I A_1+\operatorname{osc}_I A_2,\\
 h(z)&\le h(y)+\operatorname{osc}_I H+\operatorname{osc}_I A_2 .
 \end{split}
$$
En la segunda línea se usó sólo $X_2(z)\ge X_2(y)+A_2(z)-A_2(y)$. No hace falta un módulo bilateral de $X_2$. Se amplían $K_1,K_2$ antes de invocar la cota puntual. Si $H-A_1$ aumenta en el intervalo, por (1) hay un punto donde $X_2-A_1$ alcanza el nuevo máximo y allí $H=X_2$. El aumento estricto permite tomar las puntas de la comparación dentro del intervalo aunque éste sea abierto. Por continuidad las condiciones existenciales sobre intervalos cerrados son medibles y los intervalos abiertos se agotan por cerrados. Se obtiene (6).

La unión sobre $O(1+K/r^2)$ celdas deterministas de longitud $r^2$ da $K' r^2$. Para admitir $|x-y|\le K_8r^2$ a través de fronteras de celda se pueden ampliar las celdas por ese margen, dentro de la ventana de trabajo ampliada de antemano. Este resultado cobra **proximidad espacial** del contacto al punto de casi máximo. Tampoco se deduce la condición bilateral $\mathcal M_r(x)$ de maximizar sobre un compacto truncado si $x$ no tiene espacio para ambos lados.

La revisión verifica el paso nuevo bajo [30] y las entradas de líneas indicadas. No se afirma una cota para la primera variación de [29], una identificación con una franja de OSBD o una mejora del intervalo de exponentes de [26].
