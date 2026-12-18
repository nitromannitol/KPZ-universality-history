# Comparación antes del límite · III. Una potencia para las masas de barreras

## 1. Enunciado

En las unidades de [I](finito_entrada.md), sobre $0\le s<t\le1$, usamos dos núcleos independientes. $R_{s,t}$ es el paisaje dirigido y el otro es
$$
 \begin{aligned}
 h_T&=(\tau T^{2/3})^{-1},&
 i_s(x)&=\lfloor\theta+cTs+x/h_T\rfloor,\\
 A_{s,t}(x;y)&=
 \frac{H_{Ts,Tt}(i_s(x),i_t(y))+r(i_t(y)-i_s(x))-T(t-s)v(r)}
             {\sigma T^{1/3}} ,
 \end{aligned}
$$
con fase $\theta\in[0,1)$, uniforme en el sentido de las cotas, determinista. Se usan relojes ordinarios. La ley de $R$ se puede tomar también en tiempos negativos. Los precios $r$ son deterministas en un compacto interior. Para $s=t$ usamos en ambos casos la acción identidad sobre perfiles. Conservamos $-\infty$ sin acceso.

Con $P=A_{0,1}$ o $R_{0,1}$ y las mismas convenciones de [72](../prueba/72_transicion.md), definimos
$$
 K(P;f,g)=\int\mu(dh)\mathbf1_{\{h\ge f\}}\mathbb P\{Ph\le g\}
 =\mathbb E\left[\inf_y\{g(y)-P\beta(y)\}
                 -\sup_x\{f(x)-\beta(x)\}\right]_+ .
$$
Aquí $f$ y $-g$ son finitas en listas no vacías finitas y valen $-\infty$ fuera. $\mu$ es la imagen de $dz\,d\mathbb P$ por $z+\beta$ con browniano de varianza dos por unidad, independiente del núcleo. La finitud y la fórmula se siguen de I §2 y de integrar en $z$.


**Proposición.** Con los insumos de I y [II](finito_visitas.md), hay $\zeta>0$, $T_0$ y $C$ que dependen sólo del compacto tales que para $T\ge T_0$
$$
      \left|K(A_{0,1};f,g)-K(R_{0,1};f,g)\right|
                        \le C T^{-\zeta}
 \tag{Masas}
$$
si todas las posiciones y alturas de las dos listas están acotadas en módulo por $T^\zeta$. No se acota el número de espigas de cada lista. El supremo en fases, precios y listas es exterior.

No se usa la convergencia cualitativa del núcleo de OSBD. Usaremos (Adj) de 70 sólo para $R$, que resulta comparando dos copias de la referencia en 70–72 y usando 73 y 75. En particular la última sección de 72, sobre la ley del campo, no se necesita aquí.

## 2. Restricciones en una losa

Tomemos $m$ entero grande,
$$
 d=1/m,\quad \ell=d^{2/3},\quad l=1/\ell,\quad S=Td,\qquad
 \alpha=q^{0.49}=\ell^{0.4851},\quad \delta=\ell^{0.04}.
$$
Usamos $q=\ell^{0.99}, L_0=Q=\ell^{-0.01}, M=L_0^2$, la malla, las dos leyes de orientación y los errores rápidos de II §4. En la losa $[s,s+d]$ de $A$, el reescalado $x\mapsto\ell x$, $y\mapsto\ell y$ en las posiciones y la división por $\sqrt\ell$ en las alturas dan exactamente (Núcleo-finito) con fase $\{\theta+cTs\}$, trasladando ambas filas por un entero. Exigimos $S\ge l^{a}$ para $a$ suficientemente grande, en particular $h_T\le q$.


Sean $F_0,-G_0$ dos formas independientes conjuntamente de la losa, la entrada y los ruidos de lectura, no necesariamente independientes entre sí. Se recortan a $[-L_0/2,L_0/2]$, donde se admite una restricción de una función continua, una función constante en una partición finita por intervalos semiabiertos o una lista de espigas. Se admiten valores inactivos $-\infty$, incluso en toda la forma, y puntos aislados. Adoptamos la simplificación de [la segunda lectura del lema de huecos](../lecturas/hueco_browniano.md), §5. Llamemos $v$ a una uniforme en $[-\delta,\delta]$ y $b$ a una uniforme sobre $h_T\mathbb Z\cap[-\delta,\delta]$, independientes entre sí y de los demás datos. Se escribe $\mathbb E_*$ para su promedio. Pongamos
$$
 F(x)=F_0(x),\qquad G(x)=G_0(x-b)+v .
$$
Con $K^\pm_M$ definido en [71](../prueba/71_barreras.md) como $2M$ veces la probabilidad en la orientación respectiva de $h\ge F,h'\le G$, probaremos, a formas fijas,
$$
 \mathbb E_*|K^+_M(A_{s,s+d};F,G)-K^-_M(R_{-s-d,-s};F,G)|
                         \le C\ell^{1.8}.
 \tag{Losa-finita}
$$
Los eventos son medibles. Para una forma continua sobre un compacto se usan aproximaciones densas incluyendo extremos en cada intervalo de constancia de la salida de OSBD. Para los escalones se intersectan las particiones y para las listas se verifica cada punto. Los supremos y los ínfimos sobre subintervalos, así como los eventos, se entienden con los lados de las celdas que realmente correspondan. No se supone que el perfil de salida de OSBD sea continuo.


**Búsqueda de contactos.** En las dos orientaciones los incrementos de $h$ son exactamente brownianos. Para una de las formas $U=F_0,-G_0$, un browniano $B$ con esa ley de incrementos y $J_x=[x,x+2q]$, sea $p_U(x)$ la probabilidad de
$$
 S_U(x)=\sup_{J_x} U>-\infty,\qquad
 B(y)-B(x)\ge U(y)-S_U(x)-5\alpha
                   \quad\text{para todo }y.
$$
Con $x_j=x_0+jq$, $0\le j<N$, afirmamos
$$
 \sum_j p_U(x_j)\le C(1+\alpha^2/q),\qquad
 \sup_x\mathbb E_b p_U(x-b)\le C\alpha^2/\delta .
 \tag{Contar}
$$


En efecto, en un mismo browniano, salvo probabilidad $\le C\exp(-c\alpha^2/q)$ por $x$, su oscilación desde $x$ en $J_x$ no supera $\alpha$. En el evento pedido algún punto de $J_x$ dista en altura a lo sumo $7\alpha$ del máximo global de $\overline U-B$, con $\overline U$ la envolvente semicontinua superior. Basta aproximar $S_U(x)$ por abajo a error $\alpha$, pues el supremo global no cambia al tomar la envolvente frente al camino continuo. Si no hay forma activa la afirmación es trivial. Por [el lema de huecos](hueco_browniano.md) el conjunto de tales puntos aproximados de toda la recta se cubre por intervalos de radio $\alpha^2$ en número de media acotada por una constante. Se usa una lista maximal de puntos separados a esa escala. Cada intervalo puede ser tocado por $J_z$ sólo en un intervalo de valores de $z$ de longitud $2\alpha^2+2q$. Éste contiene a lo sumo $C(1+\alpha^2/q)$ puntos de la primera malla y $C(1+\alpha^2/h_T)$ de la malla trasladada de la segunda, ya que $h_T\le q\le\alpha^2$. Al dividir en el segundo caso por un número $\ge\delta/h_T$ de traslaciones y pagar las excepciones gaussianas por su suma o su media según el caso se obtiene (Contar). No se paga una unión sobre un número creciente con $T$.


A $x,b$ fijos, pedimos a la vez la condición para $F_0$ con los incrementos de $h$ y la de $-G_0(\cdot-b)$ con los de $-h$. Su probabilidad es a lo sumo $p_{F_0}(x)p_{-G_0}(x-b)$. En efecto, para un número finito de desigualdades hay monotonicidades opuestas en incrementos independientes de las dos ramas orientadas desde $x$ hacia afuera. La desigualdad de asociación se obtiene con una copia independiente en una coordenada e inducción. Para pasar a todas se eligen a barreras fijas puntos de valor a distancia $1/n$ de cada supremo activo en celdas cerradas de paso $1/n$ en el soporte, para cada $n$. La continuidad de los incrementos implica las desigualdades en todo punto activo al imponerlas en esa lista numerable. La estacionariedad de los incrementos permite trasladar la segunda probabilidad.

**Test.** Salvo probabilidad rápida, la oscilación conjunta de los dos perfiles verdaderos en cada par de celdas consecutivas es $\le\alpha/2$, y la oscilación de cada uno en cada subintervalo fino es $\le\ell^3$. Para la primera cota pedimos oscilaciones individuales de a lo sumo $\alpha/8$ en el par y diferencia de los dos valores en el extremo izquierdo a lo sumo $\alpha/4$. Esta diferencia tiene normas $C_p\sqrt\ell$ como cota por I §2, con $\alpha/\sqrt\ell=\ell^{-0.0149}$. En las oscilaciones individuales se usa I §4 o reflexión para el browniano exacto. Los cocientes de los umbrales por las raíces de los pasos son de orden $\ell^{-0.0099}$ y $\ell^{-2}$. La transformación de unidades deja intactos esos cocientes. Las excepciones se suman sobre mallas deterministas de tamaño polinómico en $l$.


Apliquemos la regla de 71 a **valores presentados**. Al llegar a $x_j$ en el perfil actual, desde su valor presentado $z_j$ se considera segura la primera restricción en una celda si allí $z_j>\sup F+2\alpha$, y la segunda si $z_j<\inf G-2\alpha$. La celda posterior a la última es vacía.

1. Si la restricción del otro perfil para la celda siguiente es segura se lee la celda presente en el perfil actual. En cada subintervalo cerrado se exige que el valor presentado en su extremo izquierdo pase la prueba del perfil actual contra el supremo de $F$ o el ínfimo de $G$ en el subintervalo, según corresponda. Si falla se rechaza.
2. En otro caso se exige seguridad del perfil actual en la celda presente y la siguiente. Si falta, se rechaza. Si se cumple, se cambia de perfil saltando la celda presente.
3. Se acepta al llegar al final sin rechazo.

En el suceso bueno y por el error determinista $\le\ell^{10}$ de II, las seguridades son válidas para los perfiles verdaderos. Al principio la prueba del otro perfil está certificada por vacío. La primera opción deja certificada esa prueba para la celda siguiente y la segunda certifica el perfil abandonado para las dos celdas. Así la aceptación implica las restricciones verdaderas con relajación $2\ell^3$. A su vez, si éstas se verifican con margen $2\ell^3$, no hay rechazo en la primera opción. Pasar entre los eventos con relajación y con margen cuesta $O(\ell^3)$ en masa de nivel, en total. En efecto a demás datos fijos, ambos perfiles son $w$ más funciones que no dependen de $w$. Sólo hay dos umbrales globales que se mueven y se puede intersectar con $[-M,M]$ antes de medir la diferencia. Esta cuenta no requiere fijar el itinerario como función de $w$.


Sea posible un rechazo en la segunda opción bajo las restricciones verdaderas y con buenas oscilaciones. Para $x=x_j$, $S_x=\sup_{J_x}F_0$ e $I_x=\inf_{J_x}G_0(\cdot-b)$ faltó una seguridad de cada tipo. De ahí que
$$
       I_x+v-2\alpha\le z_j\le S_x+2\alpha,\qquad
                      |h(x)-z_j|\le\alpha ,
$$
y ambos extremos sean finitos. En el extremo derecho se pueden extender las cotas de oscilación una celda más, o advertir que allí no se produce tal rechazo por vacío. Escribiendo $B_1=h-w$, las restricciones verdaderas y las oscilaciones dan además
$$
 \begin{aligned}
 S_x-B_1(x)-\alpha&\le w\le S_x-B_1(x)+3\alpha,\\
 w+B_1(x)-I_x-\alpha&\le v\le w+B_1(x)-I_x+3\alpha .
 \end{aligned}
$$
En el soporte global se cumplen $h\ge F_0$ y $h\le G+\alpha$. Sustituyendo las cotas anteriores para $w+B_1(x)$ y $v$, se obtienen las dos condiciones de incrementos utilizadas tras (Contar). Son independientes de $w$ y $v$.


Al quitar las decisiones y contar por celdas, para cada $B_1,b$ se paga en $dw\,dv/(2\delta)$ una masa a lo sumo $C\alpha^2/\delta$. La asociación y (Contar) acotan la masa media total por
$$
 \frac{C\alpha^2}{\delta}\sum_j p_{F_0}(x_j)
                          \mathbb E_b p_{-G_0}(x_j-b)
 \le \frac{C\alpha^4}{\delta^2}(1+\alpha^2/q)
 \le C\ell^{1.8406}.
$$
El exponente es $6(0.4851)-0.99-0.08$. Esta estimación ya incluye la masa del nivel. La excepción de oscilación y el costo de comparación de las aceptaciones por II §4 sí se multiplican por $2M$ y quedan rápidos. Junto con el error fino esto prueba (Losa-finita).

## 3. Composición y cortes

Sea $f,-g$ como en §1 con alturas y posiciones en módulo $\le l^{0.001}$. La ley de $R$ se toma independiente de $A$. Definimos para $s=0,d,\ldots,1$
$$
 J(s)=\mathbb E\mu\{R_{-s,0}^\top f\le h\le -A_{s,1}^\top(-g)\}.
$$
Por la identidad a duración cero, $J(0)=K(A_{0,1};f,g)$ y $J(1)=K(R_{0,1};-g,-f)$, usando estacionariedad de $R$. Se cumple la composición exacta de $A$, pues al maximizar en un tiempo intermedio se recorren todas las filas y el término lineal de centrado se suma exactamente. Para $s<1$ sean
$$
                 F_1=R_{-s,0}^\top f,\qquad
                 G_1=-A_{s+d,1}^\top(-g).
$$

Con $K^\pm$ sin corte sobre el nivel, por (Inversión) de 72 se tiene
$$
 J(s)-J(s+d)=\mathbb E\big[
 K^+(A_{s,s+d};F_1,G_1)-K^-(R_{-s-d,-s};F_1,G_1)\big].
 \tag{Paso-finito}
$$
En efecto en la primera orientación $h'\le G_1$ equivale a $h\le -A_{s,s+d}^\top(-G_1)$. En la segunda, escribiendo $k=-z-\beta$, las restricciones son $k\ge R_{-s-d,-s}^\top F_1$ y $k\le G_1$. Las formas exteriores son independientes de las dos losas, de los perfiles de entrada y de los ruidos. Al usar $g_*=g(\cdot-b)+v$ para $J_*$, a parámetros fijos la ley de las formas en la esperanza es la de $F_1,G_1(\cdot-b)+v$. Esto usa $b/h_T\in\mathbb Z$, por lo que todas las filas de $A$ se trasladan por el mismo entero. No se requiere invariancia temporal de $A$ en las coordenadas macroscópicas.

**Retirada de los cortes.** Comparamos directamente cada masa completa con su restricción en la que primero se recortan las formas no trasladadas a $[-L_0/2,L_0/2]$, se trasladan como antes y se exige $|h(x_0)|\le M$. El costo en media es rápido, uniformemente en $s,b,v$. Lo verificamos para incluir los casos de las losas exteriores de duración cero y los fallos de acceso. En las cotas siguientes $Z\ge1$ denota, aumentando su valor cuando haga falta, un control independiente del nivel vertical con todos sus momentos acotados uniformemente en los parámetros.


Pongamos $D_0=l^{0.001}$ y $G_*(x)=G_1(x-b)+v$. Con constantes uniformes
$$
 F_1(x),\ -G_*(x)
        \le C D_0+Z(1+D_0+|x|)^{1/4}-(|x|-C D_0)_+.
 \tag{Exterior}
$$
Para $R$ se usa (Global) de 70, dominando el descuento lineal por el cuadrático más una constante. Para $A$ usaremos (Tramo) de [60](../prueba/60_compacidad.md) en el horizonte $T$, con peso en el destino terminal de la lista, y descuento elegido para obtener coeficiente al menos uno después de cambiar unidades. El error del piso en las dos coordenadas cuesta $O(T^{-2/3}d^{-1/3})=O(1)$ en ese descuento. Los casos de tiempo nulo son inmediatos en los propios puntos de las listas.

Para los perfiles sin nivel se tiene
$$
           |\beta(x)|+|P_d\beta(x)|\le Z(1+|x|)^{3/4},
$$
donde $P_d$ es el núcleo del paso en una u otra ley. En un intervalo unitario, para la corriente de OSBD se usa (Corriente-finita) en las $O(\ell^{-1})$ ventanas de escala $\ell$ que lo cubren. La norma de orden $p>2$ del máximo se acota por $C_p\sqrt\ell\,\ell^{-1/p}\le C_p$. Al dividir por el peso y sumar las potencias sobre intervalos unitarios se obtiene el control. Para la referencia y el browniano basta (Salida) de 70 y su prueba.


Elijamos un punto determinista de cada lista, $x_f,y_g$, sin optimizar. Entonces
$$
 F_1(x_f)\ge -C D_0-Z(1+D_0)^{1/4},\qquad
 -G_*(y_g+b)\ge -C D_0-Z
$$
salvo para la segunda cota un fallo de acceso de probabilidad $\le C e^{-c_1dT}$. La primera se sigue del candidato diagonal y (Global). Para la segunda, si la duración exterior es positiva, se usa el candidato con coordenada inicial $y_g$ hacia la terminal $y_g$ en el núcleo sin trasladar. En su propio horizonte $S'=(1-s-d)T\ge dT$ satisface (Puente-E) tras trasladar el eje, pues se desvía del desplazamiento característico en menos de una fila. El costo en unidades del horizonte completo trae el factor $(S'/T)^{1/3}$. Si la duración es cero no hay excepción.

Los dos puntos se conservan tras recortar las formas antes de trasladar. Trabajamos con $(z+\beta,z+A_{s,s+d}\beta)$ en una orientación y $(-z-R_{-s-d,-s}\beta,-z-\beta)$ en la otra. Sobre acceso, las restricciones en esos dos puntos obligan en ambos casos a
$$
                  |z|\le C D_0+C Z(1+D_0)^{3/4}.
$$
En $\{Z\le l^{0.001}\}$ esto implica $|z|\le C l^{0.002}$. Cuando $|x|\ge L_0/2-1$, el término lineal de (Exterior) domina a los positivos, a $|z|$ y a $Z(1+|x|)^{3/4}$ simultáneamente para $l$ suficientemente grande, pues $0.001<0.01/4$. Las restricciones omitidas son entonces automáticas. También $|h(x_0)|\le C(l^{0.002}+l^{0.001+0.0075})<M$.


En acceso el costo en media del resto es rápido por momentos de $Z$ en la cota de $|z|$. En fallo, la masa recortada espacial y verticalmente está acotada por $2M$. Para la completa se conserva el punto de $F_1$ y se usa
$$
             x=y_g+b+cS'h_T
$$
en $-G_*$. Da la misma fila física inicial y terminal para el núcleo sin trasladar, y por tanto un premio sin centrar al menos cero. Se obtiene una cota para $|z|$ de norma dos a lo sumo $C(1+D_0+T^{2/3})^2$, por el centrado, la distancia $O(T^{1/3})$ y el crecimiento de los perfiles. Cauchy–Schwarz con $Ce^{-c_1dT}$ paga el fallo a costo rápido, incluso uniformemente en todos los $S=dT\ge l^a$, pues $T=l^{3/2}S$. Así no se multiplica por una potencia de $T$ un error controlado sólo en $l$. El mismo razonamiento para las dos formas en $J(s)$, sin la losa central, prueba su finitud.

## 4. Suma y elección de la escala

La restricción de $-G_1$ a un compacto es del tipo de §2. Si el tiempo exterior es positivo es escalonada y hay finitas filas de origen en el compacto. La forma $F_1$ es continua a tiempo positivo y en tiempo cero hay las propias espigas. En (Paso-finito), usando la igualdad en ley para cada desplazamiento, la triangular para el costo en media de retirar los cortes y (Losa-finita) condicionando en las formas exteriores, se obtiene
$$
           \max_{s=0,d,\ldots,1-d}\mathbb E_*|J_*(s)-J_*(s+d)|
                                      \le C\ell^{1.8}.
$$

Sumamos los $m=\ell^{-3/2}$ pasos con el mismo par de traslaciones. Por (Adj) para $R$ el extremo final se puede escribir $K(R_{0,1};f,g_*)$. El costo medio de comparación es $\le C\ell^{0.3}$.

Por la expresión de §1, volver de $g_*$ a $g$ cambia cualquiera de las masas en a lo sumo
$$
 \delta+\mathbb E\sup_{\substack{|x|,|y|\le D_0+1\\ |x-y|\le\delta}}
                         |P\beta(x)-P\beta(y)|.
$$
Para $R$ se usa (Est) y para $A$ I §4 en el horizonte físico $T$, ambos con umbral $\delta^{1/4}=\ell^{0.01}$. El fallo es rápido y se paga por Cauchy–Schwarz con normas polinómicas en $l$ del supremo por (Corriente-finita) y los máximos brownianos en el intervalo. No se requiere continuidad a $T$ fijo. En consecuencia
$$
        |K(A_{0,1};f,g)-K(R_{0,1};f,g)|
                                  \le C\ell^{0.01}
 \quad(S\ge l^{a},\ l\ge l_0)
$$
para algún $a$ fijo finito. En efecto, a estas alturas se ha exigido sólo una precisión fija en los errores rápidos finales. Los órdenes de los desarrollos finitos de II y los exponentes de las pérdidas intermedias quedan fijados para esa precisión antes de fijar $a$.


Elijamos $0<\lambda<(1+2a/3)^{-1}$ y $m=\lfloor T^\lambda\rfloor$. Entonces $S=T/m\ge l^a$ y $l=m^{2/3}$. Con cualquier $0<\zeta<2\lambda/(3\cdot1000)$ se cumple $T^\zeta\le D_0$ para $T$ grande y queda probada (Masas). La elección sólo da existencia de una potencia. Esta cota compara masas para los dos perfiles en la medida de nivel completa. Para comparaciones de leyes de transición al fijar una entrada singular se debe además controlar el costo de condicionar la entrada.

