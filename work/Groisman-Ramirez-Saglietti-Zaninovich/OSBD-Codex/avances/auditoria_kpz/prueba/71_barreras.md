## Una losa con dos barreras

Para $0<d\le1$ trabajamos en las coordenadas de $P_d$ y ponemos
$$
 \ell=d^{2/3},\quad q=\ell^{0.99},\quad \alpha=q^{0.49},
 \quad L=Q=q/\ell=\ell^{-0.01},\quad M=L^2,\quad
 x_0=-q\lceil L/q\rceil .
$$
Tomamos $d$ suficientemente pequeño, en particular $Q\ge64$. Aquí $L$ es el radio espacial de trabajo. Para $Y=P_d\beta$, en la medida producto $dz\,d\mathbb P$ consideramos dos maneras de presentar los perfiles de entrada y salida al observador,
$$
             (h,h')=(z+\beta,z+Y)
                 \quad\text{o}\quad(h,h')=(-z-Y,-z-\beta).
$$
Las llamamos orientaciones directa e inversa, indicadas por $+$ y $-$. En ambos casos cortamos por $|h(x_0)|\le M$ y dividimos por $2M$. El cambio de variable a $w=h(x_0)$ a incrementos y núcleo fijos da $w$ uniforme en $[-M,M]$ independiente de ellos. Los perfiles bajo la ley normalizada son
$$
 \begin{aligned}
 +\quad &(w+\beta-\beta(x_0),\ w+Y-\beta(x_0)),\\
 -\quad &(w-Y+Y(x_0),\ w-\beta+Y(x_0)).
 \end{aligned}
 \tag{Orientación}
$$
En particular ambos tienen incrementos brownianos por (Est), y $h'-h=Y-\beta$ en los dos casos. El corte siempre se hace en el primer perfil presentado.

Sean $f,-g$ semicontinuas superiores con valores en $[-\infty,\infty)$, cada una finita al menos en un punto y $-\infty$ fuera de $[-L/2,L/2]$. Pueden variar con $d$. Para $a,b,u,v$ independientes uniformes en cuatro intervalos acotados fijos de longitud positiva, independientes de los demás datos, sea
$$
 \begin{aligned}
 F(x)&=f(x-a)+u,\qquad G(x)=g(x-b)+v,\\
 K_M^\pm(P_d;F,G)&=2M\,\mathbb P_\pm\{h\ge F,\ h'\le G\},
 \end{aligned}
$$
usando las probabilidades normalizadas de (Orientación) a barreras fijas. Denotamos el promedio de las cuatro traslaciones por $\mathbb E_*$. Probaremos
$$
 \mathbb E_*|K_M^+(A_d;F,G)-K_M^-(R_d;F,G)|
 \le C\ell^{9/5}=Cd^{6/5}.
 \tag{Barreras}
$$

La constante y el umbral sólo dependen de los intervalos y las cotas uniformes de la comparación. La altura, regularidad adicional y tamaño efectivo de los soportes no intervienen. Por condicionamiento se admiten formas aleatorias, dadas por hipógrafos cerrados medibles, conjuntamente independientes de la entrada, la losa y las cuatro traslaciones. Pueden depender una de otra.

## Localización de contactos opuestos

En cada orientación podemos usar para esta cuenta un browniano $\beta$ con la ley de los incrementos de $h$ anclados en cero. Para $x$ determinista pongamos $J_x=[x,x+2q]$, $f_a=f(\cdot-a)$. Consideremos la condición $E_x(f,a)$
$$
 \sup_{J_x}f_a>-\infty,\qquad
 \beta(y)-\beta(x)\ge f_a(y)-\sup_{J_x} f_a-4\alpha
 \quad\text{para todo }y.
$$
Para todo $p>1$ fijo vale
$$
 \mathbb E_a\mathbb P(E_x(f,a))\le C_p\alpha^2(1+L/\alpha^2)^{1/p}.
 \tag{Lugar}
$$
Al integrar en $a$, la estacionariedad de incrementos permite trabajar sobre un mismo browniano en las coordenadas de $f$, con origen de la desigualdad en $z=x-a$. Para cada $z$, salvo una probabilidad menor que cualquier potencia de $\ell$, la oscilación desde $z$ en $J_z$ es a lo sumo $\alpha$, por $\alpha/\sqrt q=q^{-0.01}$. En un maximizador de $f$ en $J_z$ el valor de $f-\beta$ dista a lo sumo $5\alpha$ de su máximo global si ocurre la condición trasladada. Esto se obtiene restando la desigualdad a $f(y)$ para todos los $y$ y evaluando por separado en aquel maximizador.

Cubramos $[-L/2,L/2]$ por celdas cerradas consecutivas de longitud $\alpha^2$, completas también en los extremos. Para cada celda $I$ levantamos $f-\beta$ en ella en $6\alpha$, con transición lineal a cero en las dos celdas vecinas y cero fuera de las tres, cuya unión denotamos $I^+$. A la modificación del browniano se le resta su valor en el ancla. Esto sólo añade una constante al perfil. Si $I$ contenía un punto a distancia vertical a lo sumo $5\alpha$ del máximo, todo maximizador modificado queda en $I^+$. La energía de la modificación $\psi$ es $\int(\psi')^2=72$. Para un cambio de deriva a trozos en varianza 2, la densidad es
$$
 \exp\left\{\tfrac12\int\psi'\,d\beta-\tfrac14\int(\psi')^2\right\}.
$$
Se comprueba por cociente de densidades de incrementos en los intervalos de deriva constante, cuyos puentes no cambian. Su norma $p$ es $\exp(18(p-1))$. Por Hölder la probabilidad de la condición sobre $I$ es a lo sumo $C_p\mathbb P(Z_0\in I^+)^{1-1/p}$, siendo $Z_0$ el primer máximo global de $f-\beta$ antes de modificarlo. Existe por semicontinuidad y se elige mediblemente comparando máximos en compactos. El solapamiento de los $I^+$ es acotado. Sumando por Hölder se esperan a lo sumo $C_p(1+L/\alpha^2)^{1/p}$ celdas de este tipo. Para cada una, el conjunto de $z$ con $J_z$ tocándola tiene longitud a lo sumo $\alpha^2+2q\le3\alpha^2$. Integrar en $z$, incluido el error gaussiano para cada $z$, prueba (Lugar).

La condición opuesta para $g_b=g(\cdot-b)$ exige ínfimo finito en $J_x$ y que los incrementos desde $x$ sean a lo sumo $g_b(y)-\inf_{J_x}g_b+4\alpha$ en todos los puntos. Para $a,b$ fijos la primera condición es creciente y la opuesta decreciente en los incrementos **orientados desde $x$ hacia afuera** en las dos ramas. En una lista finita éstos se forman con sumas de incrementos independientes. Para funciones de monotonicidad opuesta la esperanza del producto es a lo sumo el producto de esperanzas, por comparación con copia independiente en una variable e inducción condicionando de a una. Para cubrir todos los puntos se eligen maximizadores deterministas de $f_a$ y $-g_b$ en los intervalos cerrados de mallas que refinan, cuando el máximo es finito. La continuidad de $\beta$ extiende las condiciones en esa unión numerable a todo punto activo. Esta precaución cubre picos aislados aun fuera de las mallas. Por independencia de $a,b$ y (Lugar), la probabilidad media de las dos condiciones simultáneas se acota por
$$
 C_p\alpha^4(1+L/\alpha^2)^{2/p}.
 \tag{Opuestos}
$$

## Recorrido con cambios de perfil

Dividimos $[x_0,-x_0]$ en $N=2\lceil L/q\rceil$ celdas $[x_j,x_{j+1}]$ de longitud $q$ y cada una en $\lceil q/\ell^{10}\rceil$ subintervalos iguales. Se incluyen los extremos. Hay $N=O(\ell^{-1})$ celdas y $H=O(\ell^{-10.01})$ puntos de malla en total. Los soportes trasladados dejan más de dos celdas vacías a cada extremo para $\ell$ pequeño.

Se comienza en el perfil $h$, conociendo $h(x_0)=w$. Al llegar a $x_j$ se conoce el valor del perfil actual, $h$ o $h'$. Un procedimiento común a las dos leyes, basado sólo en lo observado y las barreras, puede detenerse, leer la malla de la celda actual en el mismo perfil, o saltar esa celda y conocer únicamente el valor del otro perfil en $x_{j+1}$, pasando a éste. Las leyes de los historiales con $A$ directo y $R$ inverso distan en variación total menos que cualquier potencia de $\ell$, uniformemente en el procedimiento.

Usamos como intermediario un sistema con el mismo nivel inicial $w$. Cada lectura sin cambio entrega los incrementos de un browniano de varianza 2 dentro de la celda. Cada paso de $h$ a $h'$ entrega, en unidades $\sqrt\ell$, un incremento de ley $\rho$ de (TV) y cada paso de $h'$ a $h$ uno de ley $\check\rho$. En cada operación los datos nuevos son independientes del pasado dada la instrucción. Se reconstruyen los valores absolutos por suma desde el último valor conocido.

En la lista completa de la malla dividida por $\ell$ aplicamos (Tubos) con $D=\sqrt Q/8$. Sustituimos $Y$ por $\beta$ más $\sqrt\ell$ veces la corriente localizada, también en $x_0$ en ambas columnas de la segunda fila de (Orientación). Se mantiene fijo $w$. El costo en probabilidad es $\le C_j H D^{-j}$ por la escala browniana.

Agrupamos las operaciones por visitas al perfil que usa $Y$, incluso si éste ocupa la primera columna. Cuando se decide en $a_0-q$ pasar al perfil con $Y$, agrupamos el cambio, todas las lecturas en ese perfil hasta el último extremo $b_0$ y el retorno en $b_0+q$. En caso de detenerse en $b_0$ se omite el retorno. Es posible $a_0=b_0$. Para extremos prefijados los datos de una visita completa, relativos al valor anterior, se reconstruyen en la orientación directa de (Trozo) con $a=a_0/\ell$, $b=b_0/\ell$, lista de la malla entre los extremos y alturas en unidades $\sqrt\ell$. En la inversa son los tres negativos. Como entonces se pasa primero de $h'$ a $h$ y luego de $h$ a $h'$, las leyes del intermediario son precisamente las de (TV) con los signos correspondientes, por simetría del vector browniano central. Al empezar en $x_0$ en la orientación inversa se omite el primer cambio, usando la marginal de la terna sin su primer escalar. Al detenerse en el perfil con $Y$ se descarta el último escalar. Los pasos sin cambio en el perfil con incrementos de $\beta$ suministran incrementos brownianos en ambas orientaciones.

Para una visita con extremos prefijados, los siguientes tres grupos son independientes.

* El prefijo usa $w$, incrementos hasta $a_0-q$ y auxiliares de centros a lo sumo $a_0-2q$. Si se empieza en $x_0$ en la orientación inversa sólo usa $w$.
* La visita usa incrementos internos a $[a_0-q,b_0+q]$ y auxiliares de centros en $[a_0,b_0]$.
* Tras el retorno, los incrementos nuevos comienzan en $b_0+q$ y los auxiliares usados tienen centros a partir de $b_0+2q$.

En efecto, los intervalos de incrementos tienen interiores disjuntos y los grupos de centros distan más de $2\ell D$. (Tubos) vale para grupos separados de la lista aunque queden puntos sin consultar. Para cada itinerario prefijado resulta la ley producto de los tramos restringida por los indicadores de sus decisiones. Para un prefijo numérico fijado y cada final posible de la visita, se restringe la ley de la terna a las decisiones que conducen a ese final, incluida la de detenerse o retornar, determinada sin observar el valor al retorno. Esta restricción y la reconstrucción de niveles cuestan a lo sumo la distancia de (TV) al comparar con el intermediario. No se divide por la probabilidad de elegir ese final. La suma sobre finales es un núcleo de masa uno para cada prefijo, pues todas las visitas localizadas se calculan con una misma lista y en el intermediario se pueden sortear los incrementos por adelantado. La construcción sucesiva por estos núcleos da así la ley de los historiales al sumar sobre itinerarios.

Hay a lo sumo $2(N+1)$ finales por inicio y $N+2$ pasos agrupando las visitas y completando con pasos inertes. Como los núcleos de probabilidad contraen la variación total, el costo, incluidos los reemplazos iniciales, es a lo sumo
$$
 C_j\big\{H D^{-j}+(N+2)^2(1+H)Q^{-j}\big\}.
 \tag{Lectura}
$$
El orden $j$ se elige después de la potencia deseada. En particular $j=4000$ basta para un costo $O(\ell^4)$. Queda controlada la adaptabilidad sin multiplicar el error por el número de itinerarios.

## Construcción de la prueba y costo por celda

Volvamos a los perfiles verdaderos. Salvo probabilidad menor que cualquier potencia de $\ell$, en cada par de celdas consecutivas la oscilación conjunta, incluyendo diferencias entre ambos perfiles, es a lo sumo $\alpha$. En cada subintervalo de malla cada perfil por separado oscila a lo sumo $\ell^3$. En efecto, podemos exigir oscilaciones individuales de $\alpha/4$ por la ley browniana de cada perfil en incrementos. En los extremos de celda la diferencia tiene normas de orden $m$ acotadas por $C_m\sqrt\ell$ para todo $m$, y $\alpha/\sqrt\ell=\ell^{-0.0149}$. Para los subintervalos basta $\ell^3/\ell^5=\ell^{-2}$. Se suma sobre las listas deterministas. Estas estimaciones usan la ley normalizada, sin condicionar en decisiones.

En cada subintervalo cerrado comparemos en su extremo izquierdo $h$ con el supremo de $F$ y $h'$ con el ínfimo de $G$. El cambio de la prueba continua a la intersección de estas pruebas modifica en a lo sumo $\ell^3$ cada uno de los **dos umbrales globales** para $u,v$ en el evento bueno. Promediando las dos traslaciones verticales se paga $C\ell^3$ más la excepción.

Desde el valor conocido $z_j$ llamamos segura a la prueba de entrada en una celda si $z_j>\sup F+2\alpha$ allí, y a la de salida si $z_j<\inf G-2\alpha$. Las celdas inactivas para la prueba son seguras. Consideramos vacía la siguiente a la última.

1. Si la prueba del otro perfil en la celda siguiente es segura, se lee el perfil actual en la presente y se verifica en ella su prueba de malla. Si falla, se rechaza. Si pasa, se conserva el perfil.
2. En caso contrario se exige seguridad del perfil actual en la celda presente y en la siguiente. Si falta, se rechaza. Si se cumple, se salta la celda presente y se cambia de perfil en el extremo derecho.
3. Se acepta si se llega al final sin rechazo.

A la llegada a cada celda la prueba del otro perfil ya está certificada por seguridad, al comienzo por vacío. La primera opción certifica la del otro perfil para la celda siguiente, la segunda certifica la del perfil abandonado para ambas. Las buenas oscilaciones hacen válidas todas las certificaciones. Por inducción no hay aceptación falsa frente a la malla.

Supongamos ahora verdaderas las restricciones continuas y las de malla, con buenas oscilaciones. El único rechazo posible ocurre en la segunda opción. Para $x=x_j$, $J=J_x$ implica
$$
 \inf_J G-2\alpha\le z_j\le\sup_J F+2\alpha,\qquad |z_j-h(x)|\le\alpha ,
$$
pues faltó una seguridad de cada tipo. Los dos extremos de barrera son finitos. Puesto que $h\ge F$ y $h\le G+\alpha$ en los respectivos soportes, se cumplen las dos condiciones de (Opuestos) en $x$. Además, escribiendo $S=\sup_J f_a$, $I=\inf_J g_b$,
$$
 \begin{aligned}
 h(x)-S-3\alpha&\le u\le h(x)-S+\alpha,\\
 h(x)-I-\alpha&\le v\le h(x)-I+3\alpha.
 \end{aligned}
$$
Para la cota superior de $u$ y la inferior de $v$ se usa la oscilación conjunta en un punto extremo de cada barrera. Los intervalos sólo dependen de $h,a,b$ y de las formas. Para cada $x_j$ determinista podemos quitar todas las decisiones anteriores y la salida de las condiciones necesarias. El costo medio resulta a lo sumo $C_p\alpha^6(1+L/\alpha^2)^{2/p}$ por celda, por (Opuestos) y las longitudes verticales.

Comparamos ahora las aceptaciones por (Lectura), sumamos los errores frente al evento pedido para las dos orientaciones y restituimos la masa $2M$. Para $p=100$ el costo total es a lo sumo
$$
 C M\big[\ell^3+N\alpha^6(1+L/\alpha^2)^{2/p}\big]+O(\ell^3).
 \tag{Costo}
$$
Como $\alpha=\ell^{0.4851}$, el segundo exponente es $2.9106-1-0.02-0.019604=1.870996>9/5$. Queda probado (Barreras).
