# Intercambio de filas y comparación de listas por monotonía

Lectura independiente del 15 de diciembre de 2026, hora de Santiago. La parte I examina la candidata [N387](../alternativas/colas_horizonte.md). Las partes II y III son propuestas de demostración a cotejar, sin usar la conclusión del teorema de caracterización de Dauvergne y Zhang. La parte II va directamente de la transición de una sola entrada a la ley de cualquier lista de espigas y toma como lema (Separación por huecos) de [N383](../alternativas/dos_huecos_inversos.md). La parte III indica una variante desde N387, con una aproximación final más corta. En ambas se permite que el operador desconocido sólo tenga orden y traslaciones verticales, junto con las hipótesis temporales que se precisan abajo.

## I. Impugnación de N387

**Resultado.** Verifiqué el intercambio, el borrado de índices, la evolución simultánea por una fila común y el límite. No encontré una objeción a la ley conjunta afirmada. El dato que se conserva es la lista de perfiles tras quitar **una constante por componente**. Es esencial distinguir esta conservación de la fórmula de medias antes de quitar las constantes.

### I.1. Orden de los operadores y aleatoriedad de los anclajes

Escribo $d=g-f$, $M(t)=\max_{u\le t}d(u)$, $D=f+M$, $C=g-M$. Con la convención de N387, al fijar el punto de entrada $u\le t$, el valor en $L_fL_g h$ menos $f(t)+h(u)-g(u)$ es $\max_{[u,t]}d$. El mismo descuento en $L_D L_C h$ deja
$$
 M(t)+M(u)+\max_{[u,t]}(d-2M).
$$
Cuando $M$ es constante en el intervalo los dos valores coinciden. Cuando crece, el máximo de $d$ allí es $M(t)$ y $d-2M\le-M(u)$, con igualdad en la primera llegada a $M(u)$, que puede ser $u$. Así el intercambio es puntual antes de optimizar sobre $u$. Las inclinaciones en el extremo izquierdo garantizan finitud también en el orden nuevo. El cálculo cubre empates, orígenes negativos y tiempos de permanencia nulos.

Para verificar la parte probabilística volví a calcular el núcleo con marca de N387 §2. Escribiendo $V=(g-f)/\sqrt2$, $\mu=(\lambda-\rho)/\sqrt2$, $m=M/\sqrt2$, $Z=m-V$, $W=m+Z$, en un paso de longitud $h$ con $x=Z(t)$, $y=Z(t+h)$, $l=\Delta m$, la inclinación del movimiento libre lleva exponente $-\mu(y-x-l)-\mu^2h/2$. Al añadir el exponente estacionario $-2\mu x$ queda $-\mu(x+y-l)-\mu^2h/2$ en las dos partes, incluido el átomo en $l=0$. El término en $l>0$ se obtiene derivando la cola a incremento libre fijo antes de sustituir $v=y-x-l$. Se conserva la simetría para cada marca. Como el estado inicial depende sólo de los incrementos anteriores, la simetría se itera en particiones, aun cruzando el ancla determinista del movimiento bilateral. En el paso invertido $\Delta V=l-(x-y)$ recupera el incremento original $\Delta W$. Se preserva así la ley de los incrementos de $V$ con su deriva y se obtiene la independencia de $[D],[C]$ al recombinar $[W]$ con la suma independiente $(f+g)/\sqrt2$. El exceso $D-g=\sqrt2 Z$ tiene media $1/(\lambda-\rho)$ en varianza uno.

En cada paso de la inducción sólo entran los perfiles anclados. Si se trasladan los dos argumentos por $c,e$, la primera salida cambia en $e$ y la segunda en $c$. Por ello, aunque las constantes puedan revelar información sobre los incrementos, para la inducción basta la independencia de
$$
 [D_1],\dots,[D_{j-1}],[C_{j-1}],b_j,\dots,b_k.
$$
Al aplicar la transformación a las posiciones $j,j+1$ de esta lista queda justamente la siguiente lista independiente. Con el intercambio determinista se obtiene la misma fila de operadores $L_{D_1},\ldots,L_{D_{i-1}}$ para cada prefijo de longitud $i$, con los **mismos** $D_r$ en todos ellos. Esta coincidencia prueba la invariancia conjunta por una fila.

Al borrar $j<k$ hay que aplicar esa invariancia a la **cola entera** $b_{j+1},\ldots,b_k$ con fila adicional $b_j$, antes de aplicar los operadores del prefijo. El vector reanclado obtenido con esa fila es independiente de $b_1,\ldots,b_{j-1}$ y tiene la ley del vector de la cola sin la fila. Reponer el prefijo conserva a la vez las correlaciones con sus propias salidas, pues se usa el mismo prefijo en todo el vector. Si $j=k$ basta truncar. La iteración permite borrar índices no consecutivos. Todo esto concuerda con las identidades de [Seppäläinen y Sorensen, v5, lema 7.6 y teoremas 7.9 y 7.11](https://arxiv.org/pdf/2112.10729v5#page=35) en la versión de N387 de máximos hacia el pasado. Para verificar el sentido del tiempo, pongamos $Jh(t)=-h(-t)$ y tomemos $f,g$ anclados. En sus [fórmulas (3.8)–(3.11)](https://arxiv.org/pdf/2112.10729v5#page=12) el máximo corre hacia el futuro. Al sustituir $Z=Jg,B=Jf$ los supremos desde $t$ y desde cero dan $M(-t)$ y $M(0)$, respectivamente. Así
$$
 D_{\rm SS}(Jg,Jf)=J[D],\qquad R_{\rm SS}(Jg,Jf)=J[C].
$$
La inversión de ambos signos preserva la deriva. La reducción a servicio de deriva cero y varianza uno, si se desea, se obtiene restando la misma función lineal y cambiando la escala vertical de todas las filas.

### I.2. Límite y remoción del recorte

La varianza de $n^{-1/6}b_i(n^{1/3}u/2)$ por unidad es uno. El cambio común de tiempo, escala y función lineal conmuta con todos los $L$ y con el reanclaje. Las derivas $\sqrt n + a_i n^{1/6}/2$ son positivas para $n$ grande. Después de aplicar cualquier número de filas desde la más interna queda un vector con ley de incrementos $U(b^n)$, independiente de las filas aún sin utilizar. Las traslaciones horizontales simultáneas seguidas de reanclaje también conmutan con $U$. Esto justifica mover el ancla de $0$ a $1$ en (Exacta). Restar $2y n^{1/6}$ antes de multiplicar por $n^{1/6}$ cancela precisamente la parte de deriva $\sqrt n$.

Al desplegar las $n$ optimizaciones entra el último paso de $(u,n)$ a $(t_y,1)$ con las $n$ líneas, incluidos ambos extremos. Para $u=2xn^{-1/3}$ el centrado residual es
$2\sqrt n+2(y-x)n^{1/6}$, con el factor 2 que figura en [DOV v7, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3). A $D$ fijo, eventualmente todo $[-D,D]$ está disponible para cada destino de la lista. La convergencia uniforme en esa caja se usa una única vez para todas las componentes. El acoplamiento con el error de ese teorema se puede tomar independiente de las entradas por producto.

Para verificar la integrabilidad del recorte basta la ley **marginal** de la entrada inclinada. Una inclinación puede destruir el orden frente a otra fila de entrada, pero conserva el orden con cada fila del ambiente si $n$ es grande. Si la deriva es $\lambda=\sqrt n+\eta n^{1/6}>0$, la media del valor sin anclar es $\lambda t+n/\lambda$ por telescopía de los excesos de una fila. Cada exceso es invariante al trasladar el dato, aunque pueda estar correlacionado con la constante trasladada. Rehaciendo el centrado a $t_y=1+2yn^{-1/3}$ queda
$$
 n^{1/6}(\lambda t_y+n/\lambda-2\sqrt n-2yn^{1/6})
 =\eta^2\sqrt n/\lambda+2y\eta.
$$
En el mismo ambiente, el competidor $u=0$ es admisible y vale lo mismo para la entrada original y para ambas modificaciones. El exceso sobre ese competidor es no negativo y tiene media acotada en las unidades reescaladas, usando DOV 1.3 en $(0,y)$ y (Par) para el límite. Un ganador ordinario fuera del recorte obliga a un exceso superior a $2D$ en alguna de las inclinaciones. Markov y la unión finita bastan. La cota es uniforme en $n$ grande a **lista fija**. No se infiere una cota uniforme sobre el continuo de destinos de esa unión.

Para retirar el recorte en el límite bastan (Global) y el crecimiento a lo sumo lineal de cada entrada. Se incorpora cero a cada lista de destinos antes de reanclar y se pasa de las leyes finitas a perfiles mediante continuidad. Finalmente $s^{-1/3}h(s^{2/3}x)$ cambia las derivas a $s^{1/3}a_i$ sin cambiar la varianza. Se recuperan así (Horizonte-estacionario) y (Pareja) de [N333](../prueba/72_unicidad.md), así como la marginal de [N232](../prueba/73_referencia.md). En ninguna de esas aplicaciones hace falta independencia de la altura en cero.

Como cotejo de alcance, en [Busani, Seppäläinen y Sorensen v8, (D.1) y definición D.1](https://arxiv.org/pdf/2203.13242v8#page=63) la operación sobre perfiles anclados es $[L_f g]$. Su recursión retira primero la fila exterior y luego la aplica a toda la cola. Con $\xi_i=a_i/2$ y coeficiente de difusión $\sqrt 2$ se obtiene exactamente la ley de $U(b)$. N387 demuestra la parte de invariancia del [teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7) para listas finitas. La construcción de una versión càdlàg en el parámetro de deriva y la atracción desde otros datos quedan fuera del alcance de esa deducción.

## II. Acciones sobre espigas sin aproximación final por horizontes

### II.1. Qué se supone y cómo se extienden las entradas

Sea $R$ el paisaje dirigido de DOV con $R_{a,b}f(y)=\sup_x(f(x)+R(x,a;y,b))$. Sea $K_{a,b}$ una familia como en el [teorema 1.3 de Dauvergne y Zhang, v3, en adelante DZ](https://arxiv.org/pdf/2412.13032v3#page=5). Usaremos únicamente las cuatro hipótesis. En tiempos racionales $a\le b$ y para cada dato $f$ en $\mathrm{NW}$, combinación finita de espigas de posiciones y alturas racionales e inactivo fuera de esas posiciones, se tiene
$$
 K_{a,b} f\ \stackrel{\mathrm{ley}}=R_{a,b} f
 \quad\text{como perfil para cada } f \text{ fijo}.
 \tag{Una entrada}
$$
En duración cero se usa la identidad. Se pide independencia conjunta de los operadores de intervalos cerrados disjuntos, la implicación
$$
 g\le K_{a,c} f\ \Longrightarrow\ K_{c,b}g\le K_{a,b}f
 \qquad (a\le c<b,\ f,g\in\mathrm{NW})
 \tag{Orden temporal}
$$
y conmutación con las constantes racionales en duración positiva. La hipótesis de ley equivale a la de DZ por su propia definición de punto fijo, cotejada al final. Si se admite el dato vacío, se conserva idénticamente por (Una entrada) y se omite en los argumentos de finitud. Escribimos $\delta_x$ para la espiga de altura cero, con valor $-\infty$ fuera de $x$. Por numerabilidad se toman simultáneamente la identidad en duración cero, las relaciones de orden y desplazamiento y la continuidad finita de cada salida no vacía en duración positiva. Al poner $a=c$ queda la monotonía ordinaria.

**Intervalos contiguos.** Para $a<b$ y $y$ racional, con $h\downarrow0$ racional, se tiene
$$
 K_{a,b}f(y)\ \ge\
 K_{a,b-h}f(y)+K_{b-h,b}\delta_y(y).
$$
Se prueba tomando niveles racionales bajo $K_{a,b-h}f(y)$ en la espiga de $y$ y pasando al supremo por (Orden temporal). El último sumando va a cero en probabilidad por escala. Los dos primeros términos tienen leyes que tienden a la misma ley por continuidad de $R$ a duración positiva. Todo límite conjunto de la pareja, que es tensa, está ordenado y tiene marginales iguales. Está por tanto en la diagonal. Esto prueba convergencia en probabilidad en cada coordenada. En una familia finita de intervalos de interiores disjuntos se acortan por la derecha todos los de duración positiva y se pasa la independencia en cada lista finita de datos y de evaluaciones racionales. Esas evaluaciones determinan los operadores, porque sus salidas son continuas y el dominio es numerable. Los operadores de duración cero son deterministas.

**Extensión.** Para un perfil continuo real $f$ con cota superior $f(x)\le C(1+|x|)$ se define puntualmente
$$
 K_{a,b} f=\sup\{K_{a,b}g:g\in\mathrm{NW},\ g\le f\},\qquad a<b .
 \tag{Extensión}
$$
Aquí y en adelante la cota se impone sólo por arriba, de modo que admite perfiles parabólicos negativos. La misma fórmula sirve para espigas finitas con alturas reales en abscisas racionales y recupera el operador original por monotonía. Al usar una enumeración del dominio, los máximos **en la entrada** de los primeros datos admisibles dan una sucesión cofinal $g_j$ creciente. Ningún paso requiere que $K$ conmute con esos máximos. Para la referencia se tiene $R_{a,b}g_j\uparrow R_{a,b}f$ por densidad y continuidad, localmente uniforme por Dini. La continuidad de la salida límite se sigue del descuento cuadrático en (Global) de [N229](../prueba/70_interfaces.md), que permite el mismo recorte para destinos en un compacto.

Las leyes de $K_{a,b}g_j$ convergen por (Una entrada) en $C_{\rm loc}$. La sucesión es creciente y resulta de Cauchy en probabilidad en ese espacio. En efecto, para cualesquiera dos subsucesiones comparadas en orden creciente de los índices, la pareja es tensa y todo límite conjunto está ordenado con marginales iguales, luego es diagonal por evaluación en los racionales. Una subsucesión converge casi seguramente en $C_{\rm loc}$ y por orden lo hace toda la sucesión. Su límite coincide con (Extensión) **en toda la recta** y tiene la ley requerida. El orden y la conmutación con constantes racionales valen por la propia fórmula y pasan a constantes reales por encaje. Las salidas satisfacen a su vez una cota lineal superior casi segura por (Global) y su ley, absorbiendo $|x-y|$ en el descuento cuadrático y comparando en un punto activo fijo para la cota inferior en compactos.

La construcción es medible. Las pruebas $g\le f$ usan sólo un número finito de evaluaciones y la construcción como límite en $C_{\rm loc}$ en el evento de convergencia da una versión boreliana, que puede definirse arbitrariamente fuera de ese evento. En particular las conclusiones se aplican a cualquier lista finita de datos aleatorios independiente de la losa, condicionando primero en la lista. Se usan eventos de probabilidad uno para los datos efectivamente consultados, sin exigir un mismo evento para todo perfil continuo.

**Composición.** Para un $f$ fijo del dominio ampliado y $a<c<b$, se tiene
$$
 K_{c,b}(K_{a,c}f)=K_{a,b}f\quad\text{casi seguramente}.
$$
En efecto, si $g\in\mathrm{NW}$ está bajo $K_{a,c}f$, para $\varepsilon>0$ racional basta tomar $j$ grande para que $g-\varepsilon\le K_{a,c}g_j$ en todas las abscisas activas de $g$, usando la construcción anterior. Por (Orden temporal) y desplazamiento, $K_{c,b}g-\varepsilon\le K_{a,b}f$. Al tomar el supremo se obtiene la desigualdad hacia la derecha. La independencia contigua, (Una entrada) extendida y la composición de $R$ dan la misma ley a los dos miembros. El orden obliga a la igualdad. El argumento condicional extiende esta conclusión a datos independientes del bloque de operadores utilizado.

Para el campo $A$ de N333, (Una entrada) viene de (Transición) de [N299](../prueba/72_transicion.md) y la traslación temporal. La composición, la independencia y la extensión en ese caso ya son propiedades de los núcleos.

### II.2. Influencia esperada y cancelación de primer orden

Para una losa $P$ de $K$ o de $R$, dos perfiles continuos $f,g$ como arriba y un destino fijo $y$, sean $\mathcal R$ una losa fresca de la referencia de igual duración y $f\vee g,f\wedge g$ el máximo y el mínimo puntuales. Entonces
$$
 \mathbb E_P |P f(y)-P g(y)|
 \ \le\ \mathbb E_{\mathcal R}
 \big[\mathcal R(f\vee g)(y)-\mathcal R(f\wedge g)(y)\big].
 \tag{Influencia}
$$
El miembro izquierdo se domina por la diferencia de las dos salidas ordenadas de $P$. Se calculan sus medias por separado usando (Una entrada). La integrabilidad para datos fijados se obtiene por (Global), la cota lineal superior y la comparación en cero. Se puede promediar después sobre cualquier pareja independiente de la losa. El lado derecho permite usar un mismo paisaje para ambas optimizaciones, incluso cuando se ignora el acoplamiento de las dos salidas de $K$.

Fijemos una lista finita de pares $(x_i,y_i)$ con $x_1\le\cdots\le x_k$ en el conjunto permitido de abscisas. Las repeticiones son admisibles. Se busca la ley conjunta de $K_{0,1}\delta_{x_i}(y_i)$. Para una duración racional $T$ cualquiera se pasa a las unidades $T^{2/3},T^{1/3}$ de espacio y altura. Las abscisas y niveles permitidos pasan a $\mathbb Q/T^{2/3}$ y $\mathbb Q/T^{1/3}$, aún densos y numerables, y los niveles forman un grupo aditivo. El cambio afín de tiempos preserva la racionalidad. No se usa invariancia de escala de $K$.

Tomamos $K,R$ independientes. Fijado $0<\gamma<1/2$ racional, dividimos $[\gamma,1-\gamma]$ en $n$ intervalos $[s,t]$ de longitud $d=(1-2\gamma)/n$. En cada paso sean
$$
 H_i=R_{0,s}\delta_{x_i},\qquad P=K_{s,t}\ \text{o}\ R_{s,t},\qquad
 F=K_{t,1},\qquad m_i=F H_i(y_i).
$$
En cada elección la losa $P$ es independiente del exterior $(H,F)$. Las salidas $T_i(P)=F(P H_i)(y_i)$ son los dos extremos del paso de interpolación entre
$Y_i^s=K_{s,1}(R_{0,s}\delta_{x_i})(y_i)$ e $Y_i^t$ por composición. Definimos
$$
 \begin{aligned}
 J_i&=\max\{-\alpha,\min\{\alpha,P H_i-H_i\}\},\\
 V_i(P)&=F(H_i+J_i)(y_i),&
 W_i(P)&=F(H_i+J_k)(y_i).
 \end{aligned}
 \tag{Truncación}
$$
Por orden y desplazamiento ambos están en $[m_i-\alpha,m_i+\alpha]$. Condicionados $H,F$, cada $V_i$ por separado tiene la misma ley para ambas elecciones de $P$. El vector $W$ completo tiene la misma ley, pues toda la dependencia de $P$ pasa por el único perfil $P H_k$. Para $\varphi\in C_b^2(\mathbb R^k)$, en el segmento entre los dos vectores se obtiene
$$
 |\varphi(V)-\varphi(W)-\nabla\varphi(m)\cdot(V-W)|
 \le C_{\varphi,k}\alpha\sum_i|V_i-W_i|.
$$
Al restar ambas elecciones se cancelan las esperanzas condicionales de la prueba en $W$ y del término lineal. Basta pues acotar
$$
 C_{\varphi,k}\sum_{P,i}\big(\mathbb E|T_i(P)-V_i(P)|
                   +\alpha\,\mathbb E|V_i(P)-W_i(P)|\big).
 \tag{Costo de un paso}
$$
El control de la segunda diferencia se reduce a lugares de separación de $H_i,H_k$. El factor adicional $\alpha$ permite sumar el costo sobre las losas.

### II.3. Localización y comparación de los incrementos truncados

Usaremos los parámetros
$$
 \ell=d^{2/3},\qquad q=\ell^{0.99},\qquad
 \alpha=q^{0.49}=\ell^{0.4851},\qquad V=\ell^{-\epsilon},\qquad L=V/8.
$$
Aquí $V$ sin índice es un parámetro determinista, distinto del vector de (Truncación). Elegiremos $\epsilon>0$ fijo, suficientemente pequeño. Un costo rápido es $O_b(\ell^b)$ para cada $b>0$, con constantes permitidas dependientes de la lista, $\epsilon,\gamma$ y uniformes en el paso. Se conserva esta propiedad al sumar una cantidad polinómica de términos o después de Cauchy–Schwarz con momentos de crecimiento polinómico.

Denotemos por $Q(x,z)$ una losa corta de referencia de duración $d$ y por $G(z)$ una columna de referencia de duración $w=1-t$ hacia $y_i$, independientes de los datos al aplicar cada vez (Influencia). La ley de $(H_i,P H_i)$ es exactamente la de las dos secciones de una espiga de referencia a tiempos $s,t$, por (Una entrada) y composición. **Esta afirmación se hace para un índice a la vez.** En particular las estimaciones siguientes se pueden reunir por unión finita.

1. Para $H_i,P H_i,G$ el error frente a sus parábolas respectivas es a lo sumo $Z(1+|z|)^{1/4}$ por (Global), donde $Z$ tiene momentos de todo orden uniformes. Las parábolas son $-(z-x_i)^2/s$, $-(z-x_i)^2/t$ y $-(z-y_i)^2/w$. Al tomar $Z\le V$ se pierde una probabilidad rápida. En los máximos contra $G$ de cualquiera de los datos $H_i$, $P H_i$, $H_i+J_i$, $H_i+J_k$ o de máximos y mínimos de esos datos del mismo índice, se excluye $|z|>L$ comparando con $z=0$. En efecto, el costo cuadrático domina allí $C_\gamma(1+V(1+|z|)^{1/4})$ con un factor que crece. Los valores absolutos de esos máximos tienen momentos de todo orden uniformes aun antes de restringir $Z$, por la misma comparación en cero y absorción de la potencia subcuadrática.

2. En $[-3L,3L]$, sobre distancias a lo sumo $4h$ para $h=q$ y $h=\ell^{10}$, cada perfil de la lista anterior $H_i,P H_i,G$ tiene oscilación a lo sumo $C_\gamma V\sqrt h$ salvo probabilidad rápida. Para la parte compensada se usa [DOV v7, (104)](https://arxiv.org/pdf/1812.00309v7#page=57) en una dirección espacial a la vez. A través de las escalas de altura y espacio se conserva el factor raíz de la distancia. En cada intervalo de longitud $8h$ se suman las cotas subgaussianas de las aristas diádicas a tolerancia $C(V+\sqrt j)2^{-j/2}\sqrt h$ en el nivel $j$. La suma sobre $O(V/h)$ intervalos solapados sigue siendo rápida. La derivada de la parábola aporta $O_\gamma(Vh)$. En particular $V\sqrt q=o(\alpha)$ si $\epsilon<0.0099$.

3. Sobre $[-3L,3L]^2$ se tiene
$$
 \left|Q(x,z)+(x-z)^2/d\right|\le V\sqrt\ell
$$
salvo probabilidad rápida, por (Par) en unidades de la losa y unión sobre un número polinómico de cajas. Fuera de ese cuadrado se dispone de (Global) con $Z\le V$ al mismo costo.

Fijemos $|z|\le L+1$, pongamos $c=H_k(z)-H_i(z)$ y consideremos como entradas $H_i,H_k-c$ y su máximo y mínimo. Todas coinciden en $z$. Para cualquiera de ellas, al optimizar contra $Q(\cdot,z)$ en los sucesos buenos, todo ganador tiene $|x-z|<q$. Para $|x|\le3L$ y $b=|x-z|/q$, la variación de la entrada se acota subdividiendo por $C_\gamma(1+b)V\sqrt q$. El descuento es $b^2 q^2/d=b^2\ell^{0.48}$ y el error de la losa es a lo sumo $V\sqrt\ell$. Para $b\ge1$ se pierde frente a $x=z$ uniformemente. Para $|x|>3L$ se usa $|c|\le C_\gamma V^2$ y $|x-z|\ge |x|/2$ para $V$ grande. El descuento a escala $d$ domina las cotas globales y el costo en $z$. Esta prueba es simultánea en $z$. En particular, para la entrada $H_i$,
$$
 \sup_{|z|\le L+1}|QH_i(z)-H_i(z)|
 \le C_\gamma V(\sqrt q+\sqrt\ell)=o(\alpha).
$$
La última cota se transfiere a $P H_i$ por (Una entrada). En (Influencia) para la losa $F$ y los datos $P H_i,H_i+J_i$, las dos envolventes coinciden ahora en toda la caja relevante salvo probabilidad rápida. Con los momentos del punto 1 resulta
$$
 \mathbb E|T_i(P)-V_i(P)|\ \text{es rápida}.
 \tag{Pérdida por truncar}
$$

Para transferir la comparación simultánea de dos incrementos de la losa corta hace falta otro argumento. Llamemos regular a $z\in[-L,L]$ cuando $H_k-H_i$ es constante en $[z-2q,z+2q]$. En un punto determinista $v$ de la malla de paso $r=\ell^{10}$ en $[-L-1,L+1]$, sea $D_v$ el suceso de constancia en $[v-q,v+q]$. Dado $H$, apliquemos (Influencia) en $v$ a la losa **corta** $P$ y las entradas $H_i,H_k-c_v$, donde $c_v=H_k(v)-H_i(v)$. Al multiplicar por $\mathbf1_{D_v}$ las optimizaciones de referencia sobre el máximo y mínimo coinciden salvo probabilidad rápida por la localización recién probada. La diferencia de los dos valores tiene segunda norma de crecimiento a lo sumo polinómico, usando el competidor $x=v$, (Global) y $|v|\le L+1$. Por desplazamiento y la contracción de la truncación obtenemos
$$
 \mathbb E[\mathbf1_{D_v}|J_i(v)-J_k(v)|]
 \le\mathbb E[\mathbf1_{D_v}|P H_i(v)-P H_k(v)+c_v|]
 \ \text{rápida}.
$$
Markov a umbral $\ell^4$ y la unión en la malla cuestan todavía una probabilidad rápida. Para cada $z$ regular hay un $v$ a distancia a lo sumo $r$ con $D_v$ cierto. Por el punto 2 para ambos $H$ y ambos $P H$, la interpolación cuesta $O_\gamma(V\ell^5)$. Así, salvo probabilidad rápida,
$$
 |J_i(z)-J_k(z)|\le 2\ell^4\qquad\text{en todo punto regular}.
 \tag{Incrementos regulares}
$$
La comparación no utiliza una representación por caminos para $P$. La malla evita condicionar la losa en un punto de observación escogido a partir de sus propias salidas.

### II.4. Una sola separación cerca de un máximo

Aplicamos (Influencia) ahora a $F$ y los datos $H_i+J_i,H_i+J_k$. En el miembro de referencia denote $M=\sup_z(H_i(z)+G(z))$. Cualquier ganador del máximo de los dos datos contra $G$ satisface $H_i(z)+G(z)\ge M-2\alpha$ por el tamaño de las modificaciones. Evaluando el mínimo de los datos en el mismo punto, la diferencia de las optimizaciones se acota por $2\ell^4$ si el punto es regular y rige (Incrementos regulares), y siempre por $2\alpha$. Resta estimar
$$
 \mathbb P\{\exists z\in[-L,L]\text{ irregular con }
              H_i(z)+G(z)\ge M-2\alpha\}.
 \tag{Cercanía}
$$

Este suceso es medible. La irregularidad equivale a que la oscilación del perfil diferencia en el intervalo móvil sea positiva. Se puede pedir que sea al menos $1/m$ y tomar la unión en $m$. A cada $m$ fijo, la existencia del punto es una prueba cerrada sobre un compacto para las funciones continuas y el nivel $M$, que es medible por separabilidad.

Si $x_i=x_k$ no hay puntos irregulares. En otro caso $H_k-H_i$ es no decreciente. Se sigue del intercambio de colas en el cruce de dos caminos de última pasada browniana con extremos invertidos, seguido de [DOV 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) primero en una malla numerable y luego por continuidad y escala. Para puntos fijos de la malla todos los extremos son admisibles para $n$ grande. El centrado afín se cancela en la desigualdad de cuatro puntos.

Por tanto hay una celda $[p,p+q]$ de $q\mathbb Z$ con $|z-p|\le3q$ y $\Delta_{[p,p+q]}(H_k-H_i)>0$. Por el punto 2 y $V\sqrt q=o(\alpha)$, salvo probabilidad rápida,
$$
 H_i(p)+G(p)\ge M-3\alpha.
$$
Esto implica la prueba de contacto de N383 centrada en el extremo izquierdo de la celda, con $c_0=3$. Aquí los dos perfiles proceden del mismo paisaje pasado, y la columna independiente usada en (Influencia) tiene la ley de una columna de referencia que comienza en $s$ y dura $w$, por traslación temporal. El intervalo corto interpuesto no cambia esa ley. Las posiciones fijas y $|p|\le L+3q$ están bajo $V$ para $n$ grande, y $s,w\ge\gamma\ge V^{-1}$. Con $\epsilon B_0<0.99$ y $B_0$ suficientemente grande se cumplen $q\le V^{-B_0}$, $4q^{0.24}<V^{-30}$ y $\log(1/q)\le V$. Se aplica sólo la orientación directa de N383. Sumando sobre $O(V/q)$ celdas,
$$
 \mathbb P(\text{suceso en Cercanía})
 \le C V^{C+1}q^{0.59}+\text{costo rápido}.
$$
Todos los errores $e_V$ de N383 siguen siendo rápidos porque $\epsilon$ es fijo y se dispone de cualquier potencia. Se concluye
$$
 \mathbb E|V_i(P)-W_i(P)|\le
 2\ell^4+C\alpha V^{C+1}q^{0.59}+\text{costo rápido}.
$$
En particular la suma de (Costo de un paso) se acota, aparte de errores rápidos, por
$$
 C_{\gamma,\varphi,k}\ell^{-3/2}
 \left(\alpha\ell^4+ V^{C+1}q^{0.98+0.59}\right).
$$
El exponente de $\ell$ en el segundo sumando es $0.0543-(C+1)\epsilon$. Se elige $\epsilon$ después de fijar el exponente de N383, satisfaciendo también las restricciones anteriores. La suma tiende a cero. Se han igualado las leyes de los vectores $Y^\gamma,Y^{1-\gamma}$ para cada $\gamma$ racional fijo.

### II.5. Los dos extremos e identificación del campo

Para $r$ próximo a $1$ se tiene
$$
 b_i(r)=\mathbb E R(x_i,0;y_i,r)
       =\kappa r^{1/3}-(x_i-y_i)^2/r,
 \qquad \kappa=\mathbb E R(0,0;0,1).
$$
Se usa la estacionariedad de la hoja compensada y la escala. En particular $|b_i(1)-b_i(1-\gamma)|=O(\gamma)$ a lista fija.

En el extremo inicial, tanto $Y^\gamma_i$ como $Y^0_i=K_{0,1}\delta_{x_i}(y_i)$ se escriben $K_{\gamma,1}f_i(y_i)$, con $f_i$ igual a la espiga evolucionada por $R$ o por $K$ hasta $\gamma$, respectivamente. Cada una tiene media $b_i(1)$ por composición o por (Una entrada) con independencia. Por orden y desplazamiento cada una está por encima de
$$
 K_{\gamma,1}\delta_{x_i}(y_i)+f_i(x_i).
$$
La primera parte es común y $\mathbb E|f_i(x_i)|=O(\gamma^{1/3})$ por escala. Así la distancia en primera norma a esa primera parte es a lo sumo $|b_i(1)-b_i(1-\gamma)|+2\mathbb E|f_i(x_i)|$, usando $|u|=u+2u^-$.

En el extremo final se comparan $Y^{1-\gamma}_i,Y^1_i$ con $H_i(y_i)$ para $H_i=R_{0,1-\gamma}\delta_{x_i}$. Para cada uno por separado, el par con $H_i$ tiene la ley de la evolución de referencia por independencia y (Una entrada). En esa ley la diferencia frente a $H_i(y_i)$ domina el valor diagonal de la última losa, de primera norma $O(\gamma^{1/3})$. La misma cuenta de medias da la cota anterior. Pasando $\gamma\downarrow0$ por racionales y usando pruebas $C_b^2$, quedan identificadas las leyes de las listas de espigas de una duración.

Para una combinación $f$ finita en $\mathrm{NW}$,
$$
 K_{a,b}f\ \ge\ \bigvee_{x\text{ activo}} (f(x)+K_{a,b}\delta_x).
$$
Por la ley conjunta de las espigas el miembro derecho tiene ley $R_{a,b}f$, también la del izquierdo. El orden da igualdad casi segura y se puede tomar la intersección numerable de todos los tiempos y datos. Esto prueba la preservación de máximos que faltaba. Queda identificada la ley del **operador entero** entre dos tiempos.

Para una lista finita de tiempos, los operadores elementales entre tiempos consecutivos son independientes. Los demás se reconstruyen por composición, usando (Extensión) como función medible de los elementales. Para la reconstrucción desde una entrada determinista se parte el intervalo **por su último corte** y se itera sustituyendo sólo el primer factor temporal, que sigue teniendo esa entrada determinista. De este modo ni siquiera se requiere independencia de familias de subintervalos solapados.

Las evaluaciones racionales de la familia $K_{a,b}\delta_x(y)$ tienen pues la ley conjunta de las de $R$. El evento de extensión continua desde el denso es medible por el criterio de continuidad uniforme en una exhaustión compacta racional con $b-a$ separado de cero. Tiene probabilidad uno por igualdad de leyes. La extensión define sobre el mismo espacio un paisaje de ley $R$. Por continuidad de las salidas y la igualdad de máximos se recupera (7) de DZ simultáneamente para sus tiempos y datos y para todos los destinos. En N333 la continuidad del campo original identifica directamente $A$ con esa extensión en ley.

Esta vía evita la preparación estacionaria y la concentración de entradas en este paso de unicidad. Conserva como insumo independiente la estimación de N383. Tampoco reemplaza las premisas previas que conducen a (Transición) para el modelo.

## III. Variante desde N387 con una única modificación común de las entradas

Esta alternativa sustituye (Separación por huecos) por el argumento de dos máximos de N333 y la invariancia verificada en I. Incluye una concentración final elemental. La parte II permite prescindir de esa concentración por completo.

### III.1. Interpolación sobre las entradas estacionarias

Elijamos pendientes reales estrictamente crecientes arbitrarias, fijas durante la interpolación. Sean $B$ las entradas brownianas independientes de N387 y $U=U(B)$, independientes de $R,K$. Tomamos ahora $0\le s<t\le1-\gamma$, con $d=(1-\gamma)/n$, y $H_i=R_{0,s}U_i$, incluyendo $H_i=U_i$ en $s=0$. Varias consultas del mismo perfil pueden repetirse con distintos destinos. Se permite un factor boreliano de $B$ acotado por uno en la prueba de II.2, pues se puede añadir $B$ al exterior al efectuar la cancelación. Esto dará la ley de las salidas **junto con $B$**.

Las estimaciones de II.3 se aplican con los siguientes cambios. Por N387 los perfiles reanclados de $H_i$ y, marginalmente por (Una entrada), los de $P H_i$, son brownianos de varianza dos y deriva fija. Las constantes en cero tienen momentos uniformes de todo orden. Para verlo se optimiza $U_i(x)+R(x,0;0,s)$ usando (Global), el competidor cero y $|U_i(x)|\le |a_i|\,|x|+Z(1+|x|)^{3/4}$, y se hace lo mismo a tiempo $t$ para $P H_i$. Las cotas globales de estas entradas son así de tipo $C(1+|z|)+Z(1+|z|)^{3/4}$. Con $Z\le V$ el descuento cuadrático de $G$ por sí solo permite el recorte en $|z|\le L$, pues $V L^{3/4}=o(L^2)$. Los módulos pequeños se obtienen por reflexión browniana. Para la losa corta la misma comparación da localización en $q$, incluso para el máximo y mínimo con el perfil trasladado, ya que $|c_v|\le C V^2$ en el evento bueno. Se conservan (Pérdida por truncar) e (Incrementos regulares).

Para (Cercanía), por la proyección de N387, en cada pareja distinta $i,k$ las diferencias de valores son las de
$$
 C_1,\qquad C_1+\max_{v\le\,\cdot}(C_2-C_1)(v)
$$
con $C_1,C_2$ brownianos independientes de las dos derivas y varianza dos, independientes de la columna fresca $G$. Las constantes desaparecen en todas las pruebas. Si el segundo perfil se separa del primero en una celda de extremo **derecho** $p$ a distancia $\le3q$ de un punto que da (Cercanía), el récord de $C_2-C_1$ hasta $p$ se alcanza en la celda. Salvo fallos rápidos de los módulos, para $u\ge0$ se tiene
$$
 \begin{aligned}
 C_1(p\pm u)-C_1(p)+G(p\pm u)-G(p)&\le3\alpha,\\
 C_2(p-u)-C_2(p)-C_1(p-u)+C_1(p)&\le 2\alpha .
 \end{aligned}
$$
Probamos esto sólo para $u\le V^{-4}$. En (Columna) de N333, con $D=w^{2/3}$, el intervalo cabe en la primera mitad de ambos puentes y las pendientes de las cuerdas desde el centro son $O_\gamma(V)$ salvo probabilidad rápida por el descuento parabólico y (104) a distancia $D$. Se pagan los fallos antes de reemplazar la columna. Condicionando en el exterior de la columna y su centro se conserva la ley original independiente de $C_1,C_2$. A $C_1,C_2$ fijos, (Columna) permite el reemplazo por dos brownianos independientes con esas pendientes a costo de un factor 2 en la prueba superior.

Tras multiplicar las alturas por $V^2$ y llevar el tiempo a uno, las derivas son uniformemente acotadas. Con $h=4\alpha V^2<1$, la prueba hacia la derecha exige orden de dos movimientos independientes con separación inicial $h$. La de la izquierda exige orden de tres, $C_2^- -h<C_1^-<-G^-+h$, en las coordenadas de incrementos reescalados del reemplazo. Las ramas son independientes en este mayorante dadas las pendientes. Para $j=2,3$ el costo del orden es $O(h^{j(j-1)/2})$ por el determinante de reflexión de [N333, Dos-máximos](../prueba/72_unicidad.md). En efecto, con inicios equiespaciados, al extraer las gaussianas queda el Vandermonde de las exponenciales de $h b_r/2$ en los destinos $b_r$. Cada diferencia aporta $O(h)$ con un factor de crecimiento a lo sumo exponencial integrable contra las gaussianas, también después de inclinar por derivas acotadas.

Se obtiene $O_\gamma(\alpha^4 V^8)$ por celda más errores rápidos. La unión sobre $O(V/q)$ celdas y la cancelación de II.2 cuestan en toda la interpolación a lo sumo
$$
 C\ell^{-3/2}\big(\alpha\ell^4+V^9\alpha^6/q\big)+\text{costo rápido}.
$$
El exponente de la segunda contribución es $0.4206-9\epsilon>0$ para la elección anterior. El intervalo final de longitud $\gamma$ cuesta $O(\gamma^{1/3})$ por índice. En sus unidades, la entrada reanclada en el destino es browniana de deriva $a_i\gamma^{1/3}$ y se usa el recorte de la corriente de N229 para la referencia, trasladado a $K$ por (Una entrada). No hay intervalo inicial pendiente. Queda (Acciones) para cualquier lista fija de derivas, con constantes que pueden depender de esa lista.

### III.2. Un desplazamiento poligonal en lugar de las rampas

Sean $x_1<\cdots<x_k$ las abscisas **distintas** de las espigas deseadas, con tantos destinos por abscisa como se quiera. Para $N$ entero grande usemos derivas $a_i=2N x_i$ en III.1. La igualdad de leyes ya está probada para cada $N$, luego aquí no se necesita uniformidad en esas derivas. Sea $D=N^2$ y sea $\psi_N$ la interpolación poligonal de $-N u^2$ en los nudos distintos
$$
 \{-D,0,D,x_1,\ldots,x_k\},
$$
constante de valor $-ND^2$ en cada semirrecta exterior. La ley de $B+\psi_N$ en todas las componentes es absolutamente continua respecto de la de $B$. Basta cambiar las densidades gaussianas positivas de los incrementos entre nudos, pues se conservan los puentes condicionales y los incrementos exteriores, y $\psi_N(0)=0$. Además
$$
 L_{f+\psi_N}(g+\psi_N)=L_fg+\psi_N,\qquad
 U_i(B+\psi_N)=U_i(B)+\psi_N.
$$
Reponderando (Acciones) por el cociente de densidades, por truncación si hace falta, se obtiene igualdad conjunta de las acciones sobre los datos
$$
 f_{i,N}(u)=U_i(B)(u)+\psi_N(u)-U_i(B)(x_i)-\psi_N(x_i).
$$
En este paso se usa la igualdad conjunta con $B$ para poder normalizar cada dato por su valor en $x_i$ y la conmutación con constantes reales.

Por orden, para $P=K_{0,1}$ o $R_{0,1}$,
$$
 0\le P f_{i,N}(y)-P\delta_{x_i}(y).
$$
Su esperanza se calcula íntegramente en la referencia por (Una entrada). Allí, para cada índice basta usar **un** browniano centrado $B_*$ de varianza dos independiente de $R$, ya que $U_i(B)$ tiene marginal browniana de deriva $2Nx_i$. Tras quitar $B_*(u)-B_*(x_i)$, la parte determinista del dato es
$$
 2Nx_i(u-x_i)+\psi_N(u)-\psi_N(x_i)
 \le -N(u-x_i)^2\qquad(|u|\le D)
$$
por concavidad de la parábola, con igualdad en $x_i$. Para $|u|>D$ la parte determinista vale $2Nx_i u-Nx_i^2-ND^2\le u^2/4$ para $N$ grande, por $2N|x_i u|\le u^2/4+4N^2x_i^2$. Todas las optimizaciones en este acoplamiento marginal quedan dominadas por
$$
 \sup_u\{B_*(u)-B_*(x_i)+u^2/4+R(u,0;y,1)\},
$$
que es integrable y cuya función bajo el supremo tiende a $-\infty$ en ambos extremos por (Global). En cada realización los maximizadores permanecen en un compacto fijo porque se dispone de $x_i$ y, dentro del compacto, convergen a $x_i$ por el término $-N(u-x_i)^2$. Por continuidad y convergencia dominada, la media del exceso tiende a cero. Esto da convergencia en primera norma para ambos operadores en cada componente y por unión finita para la lista. La igualdad de leyes de sus aproximaciones da la igualdad de las listas de espigas. Se termina como en II.5.

Esta variante concentra entradas, pero el costo se reduce a una diferencia de medias por índice. La lista de derivas grandes sólo se toma después del límite de la interpolación. Usar directamente una parábola sin truncar en las dos semirrectas no justificaría el cambio de medida browniano.

## IV. Cotejo de la referencia y versiones

[DZ v3, (6), p. 4](https://arxiv.org/pdf/2412.13032v3#page=4) escribe el origen $y$ en la primera coordenada espacial de $\mathcal L(y,0;x,t)$ y el destino $x$ en la segunda. Tras la observación 2.2, [p. 12](https://arxiv.org/pdf/2412.13032v3#page=12), adopta explícitamente esa evolución como definición de la ley del punto fijo. Por tanto la hipótesis 1 de su teorema 1.3 equivale a (Una entrada) en la convención de N229 sin simetría adicional. Las otras tres hipótesis se corresponden con las usadas en II.1, en particular la independencia se enuncia para intervalos cerrados disjuntos y el orden temporal admite $a=c$. La conclusión (7) es precisamente la obtenida en II.5.

Si se quiere además identificar la transición con la convención del proceso de Matetski, Quastel y Remenik, [Nica, Quastel y Remenik v3, §4, fórmulas (4.1), (4.2) y corolario 4.2](https://arxiv.org/pdf/2002.02922v3#page=8) suministran la ley a dato fijo. Hay que atender al orden de las variables. En (4.1) la hoja $\mathcal A$ está compensada, se descuenta $(x-y)^2/t$ y se escribe el argumento de salida $x$ primero. A duración fija, la ley de la **hoja entera** coincide con la de su traspuesta por [Dauvergne y Virág v4, proposición 14.1, (14.2)](https://arxiv.org/pdf/2104.08210v4#page=108) y escala. Por ello se obtiene la misma ley del perfil de salida que en (6), para cada entrada de $\mathrm{NW}$. Se usa esta referencia sólo para identificar la transición de un tiempo. La trasposición espacial a un tiempo no autoriza trasponer todas las hojas dejando fijos los tiempos en el acoplamiento completo.

**Versiones locales.** Fechas del 15 de diciembre de 2026 con huso $-03$. SHA-256 de los archivos examinados.

| Versión | Hora | SHA-256 |
|---|---|---|
| N387, colas del horizonte | 06:45:39 | `119b22efe7af4455e33a0f91f30cc8b835329e6a21dbd3da0b898addb087d601` |
| N333, unicidad | 04:49:48 | `2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4` |
| N383, separación por dos huecos | 06:25:42 | `3b3bd1ac73458a37f4db851d8bcf7518a90dacd01e9bdbcf08b4562a0afee13c` |
| N229, interfaces | 00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| N299, transición | 03:49:18 | `cc2807d43605314cba211597b0d4f882fe3241260ab28e5055409851ac89297e` |
| N232, referencia | 00:52:20 | `7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68` |

**Fuentes primarias consultadas.** Fechas de la versión arXiv indicada en cada PDF. Para que las huellas sean interpretables, aquí se registra SHA-256 de los **extractos** del visor en UTF-8. Se tomaron los intervalos inclusivos de líneas en orden, se quitaron las etiquetas de línea y página, se concatenaron con un espacio, se redujeron las secuencias de espacios en blanco a uno y se recortaron los extremos. Los enlaces del texto remiten a las fuentes y páginas. La fecha impresa en el encabezado del manuscrito de DZ es 11 de septiembre de 2025.

| Artículo | Fecha arXiv | Líneas del visor PDF | SHA-256 del extracto |
|---|---|---|---|
| DOV, 1812.00309v7 | 12 oct 2022 | 117–127, 3691–3694 | `2bdbde28b23d069e2ac4078a207a0d214da74e5548d85be3e2ae290db799d5c3` |
| Seppäläinen y Sorensen, 2112.10729v5 | 7 jun 2023 | 718–734, 771–788, 3332–3341, 4344–4349, 4423–4424 | `fa5641de67f9ad920e0002ec6d207568e0c0a9087554759a3e27353217c6eb3f` |
| Busani, Seppäläinen y Sorensen, 2203.13242v8 | 13 oct 2023 | 394–403, 7140–7164 | `c94d0a222f3c8d04ed2f37b9a0ff5b62960f3f3adb5b6cfadf32745d3094dc34` |
| DZ, 2412.13032v3 | 9 ago 2025 | 157–162, 217–232, 581–588 | `b1d0243a663d083efb0cdff9cd6f668ba565a1b36d781f263bb0125744596809` |
| Nica, Quastel y Remenik, 2002.02922v3 | 27 ago 2021 | 882–922, 1087–1088 | `76826de3cb22277124606fda0f05e41d3a1fcd18d1fdcde787006eb764fa1f5e` |
| Dauvergne y Virág, 2104.08210v4 | 18 nov 2026 | 7018–7032 | `614794348810f45e7ca669da9569de6a621ab939f51f9b7e47e7e93c15c70317` |
