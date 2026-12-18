# Estabilidad entre dos listas en un corte

**14 de diciembre de 2026. Objetivo B.** Una lista puede elegir, simultáneamente hacia muchos destinos, las posiciones en que se consulta otra lista. La estabilidad que necesitamos es que todas las consultas próximas a cada una de esas posiciones compartan una porción exacta de camino. El control es uniforme en listas y en la dirección del eje.

## 1. Enunciado

Usamos [307]–[309], $R=R_T$, $B=B_T$, un marco determinista de duración reducida $T$ y radio $D R$, $D$ fijo. En un extremo hay dos listas reales $f,g$ de premios centrados de entrada, permitiendo cualquier soporte no vacío en la ventana. Trabajamos con datos deterministas, o condicionando en ambos si son conjuntamente independientes de la losa. En cualquier sentido de lectura se toma el elegido inferior para la suma de entrada y $Z$. Las fracciones se miden desde la entrada en ese sentido. El premio $Z$, las posiciones transversales y los cobros se mantienen en tiempo físico.

Para $0<\beta'<\beta<1$ llamamos $p_z(f)$ a la fila a fracción $\beta$ del elegido con $f$ hacia una fila accesible $z$ de la ventana de salida. Para cada sitio $w$ a esa fracción, $q_w(g)$ denota la posición a fracción $\beta'$ del elegido desde $g$ hacia $w$, o un fallo sin acceso. Entonces
$$
 \boxed{\displaystyle
 \lim_{\rho\downarrow0}\limsup_{M,T\to\infty}\Pr\left\{
 \begin{array}{l}
   \exists z,w,w':\quad |w-p_z(f)|,\ |w'-p_z(f)|\le\rho R,\\
   q_w(g)\ne q_{w'}(g)\ \text{o falla alguna de las consultas}
 \end{array}\right\}=0 .}                                         \tag{1}
$$
Es uniforme en las dos entradas, en traslaciones deterministas y en las fracciones en compactos admisibles. La divergencia de las dos variables no tiene restricción de tasas.

Adaptamos `../avances/auditoria_kpz/prueba/36_estabilidad.md`, 966a54cbd5451d8f, líneas 3–77, y su verificación en `lecturas/estabilidad.md`, 97d9a32b3a6ae2d1, §§1–3, leídas el 14 de diciembre. Las entradas de la prueba son [287]–[288] y [307]–[309]. Detallamos cómo evitar costos por la intensidad de los relojes y la cantidad de sitios del corte.

## 2. Un rival próximo

Consideremos sólo la lista $f$. Para $[\alpha,\gamma]\subset(0,1)$ con longitud y márgenes acotados inferiormente y $A$ fijo, sea $E$ el evento de que en ese tramo haya, para al menos uno de los elegidos, una trayectoria con $Z\ge -A B$ estrictamente a un lado del elegido y a distancia a lo sumo $\rho R$ en todo instante, incluidas ambas caras. La trayectoria puede ser cualquiera. Para $\rho$ pequeño,
$$
                        \Pr(E)\le C e^{-d\rho^{-1/(2\Theta)}} .      \tag{2}
$$
Las salidas accesibles se agrupan por la posición del elegido a fracción $\gamma$. En cada grupo los prefijos hasta allí son comunes por [308, §2]. Si el rival está a la derecha, se puede tomar la primera salida del grupo en orden de filas, si está a la izquierda la última. El número de grupos tiene esperanza acotada por [308, (3)].

Fijamos $z$ y descomponemos su elección por la lista completa de cobros. Se suman el largo $k$, las filas de inicio físico y de las marcas, y las decisiones de avance o permanencia. Se integran las épocas reducidas en orden físico creciente. Para cada lista viable con camino $\pi$ se evalúa, en un fondo de Poisson $\omega$ al que se añade esa lista, la condición $G_\pi$ de ser precisamente el elegido con esos y sólo esos cobros. Para cualquier otro evento $U$ la identidad es
$$
 \Pr(z\text{ accesible},U)
   =\sum_{k,\text{datos}}
       \int_{0<u_1<\dots<u_k<T}
          \mathbb E[\mathbf1_{G_\pi}\mathbf1_{U(\omega+\pi)}]\,
                             (M^2)^k\,d\mathbf u .                 \tag{3}
$$
Se trasladó el origen temporal. Basta un recinto finito por monotonía de las filas físicas y ambas ventanas, agrandado para el rival. En efecto, en la serie de Poisson en el recinto al elegir una tupla de $k$ marcas entre $l$ se cancela $l!/(l-k)!$ contra el factorial de la serie, quedando el fondo y el factor de intensidad indicado. Las épocas ordenadas y la elección única cuentan una sola tupla en cada éxito. Se incluye la lista vacía y se puede integrar además en el exterior.

Fijada la lista, $G_\pi$ es decreciente por adición al fondo. Desde un éxito se pueden quitar marcas del fondo sin perder a $\pi$ ni alterar su valor, pues se fijaron **todos** sus cobros. Las opciones que quedan eran factibles y sólo pueden perder. Incluso un empate después de la retirada ya era un empate antes y no puede dar un camino menor en ningún corte.

Supongamos que se busca un rival a la derecha. Revelamos el fondo sobre $\pi$ y en las filas a su izquierda. Los sectores son deterministas dada la lista. Se puede usar la cara posterior física para definirlos, pues el fondo no tiene marcas simultáneas con las dadas casi seguramente. En $G_\pi$ la condición de ser $z$ el primer destino del grupo se comprueba ya en la parte revelada. Basta resolver hacia todos los destinos menores restringiendo a caminos $\le\pi$ en ambos lados de las marcas. Sus elegidos irrestrictos, si existen, cumplen esto por orden y se conservan. Se obtiene una prueba $C_L$ en el lado revelado que, conjuntamente con $G_\pi$, da la condición exacta.

La existencia del rival depende sólo del sector estrictamente derecho, pues tampoco usa marcas de la lista. Es creciente en ese sector. Por asociación como en [309, §3], condicionalmente en lo revelado, la probabilidad conjunta de $G_\pi,C_L$ y el rival se acota por el producto de la de $G_\pi,C_L$ y la de un rival en el sector fresco. Para la izquierda revelamos el lado derecho y sobre el camino, y verificamos el último destino del grupo mediante los inferiores a destinos mayores restringidos a caminos $\ge\pi$. Se mantiene el mismo argumento incluso leyendo al revés. Sin fijar el lado opuesto no se ha probado monotonicidad de la condición sobre el representante.

Para la prueba fresca completamos el sector con Poisson independiente hasta una losa ordinaria sin la lista. Si $\rho R<1$ el rival es imposible. Si $\rho R\ge1$ dividimos el tramo en
$$
       m=\lfloor c_0 \rho^{-1/(2\Theta)}\rfloor,\qquad
                  s=(\gamma-\alpha)T/m .
$$
Por $R\le C T^{2\Theta}$ y [307, (1)] se puede fijar $c_0$ tan chico que $s\ge s_0$ y $2\rho R+2\le\delta R_s$ para [308, (1)]. En cada corte el rival debe estar en el intervalo de proximidad a la lista, determinista. Liberando la compatibilidad en los cortes, basta exigir que la suma de máximos entre intervalos llegue a $-A B$. El costo por independencia y [308, (1)] es
$$
       \exp\{\lambda A B/B_s-\kappa m\}
                   \le \exp\{C A m^\Theta-\kappa m\} .
$$
Esta cota sale de la integral de (3). El factor por elección y representante reintegrado y sumado en $z$ es la esperanza de la cantidad de grupos en cada lado. Se obtiene (2) sin ningún factor por $M$.

## 3. Aislamiento

Para $\epsilon>0$ usamos [308, §2] con [287] para los elegidos de $f$ a todas las salidas. En la ventana intermedia donde pueden quedar a fracción $\beta$, ampliada por $R$, hacemos lo mismo para todos los elegidos de $g$ hasta ese corte. Se procede en ese orden con radios fijos, usando [307, (1)] para la comparabilidad. Salvo probabilidad $C\epsilon$ para $M,T$ grandes, se obtiene el acceso de todas las parejas de las ventanas, un tubo común de radio fijo en unidades de $R$, piso $-LB$ en **cada subtramo** sin los premios de entrada y módulo de [308, (4)] para ambos conjuntos de elegidos, a $L$ y constantes de módulo fijos.

Si ocurre el fallo de estabilidad, los dos elegidos de $g$ están separados en posiciones desde $\beta'$ hasta $\beta$ por consistencia de prefijos. En el tercio medio de esas fracciones se aplica (2) en la losa de $\beta T$ con el piso ya fijado. Salvo costo $\epsilon$ hay un instante de separación $>dR$ con $d>0$ fijo pequeño. En él uno de los dos está a más de $dR/2$ del elegido de $f$.

Por el módulo, para $\zeta$ suficientemente pequeña y $T$ grande podemos tomar un intervalo de una malla de paso $\zeta T$ que contenga ese instante, con márgenes positivos fijos hasta los dos cortes y oscilación transversal de los tres caminos menor que $dR/100$. En él existe una franja de radio $dR/10$, de centro en una malla transversal de paso $dR/100$, en cuyo tercio central está el elegido aislado de $g$ mientras los otros dos caminos la evitan, contando ambas caras. Sólo hay un número fijo de franjas posibles en el tubo agrandado.

## 4. Centros dados por el exterior

Para cada franja calculamos los elegidos de $f$ prohibiendo tocarla en esa losa, a todas las salidas accesibles bajo esa restricción. Esto es medible en el exterior. Se conservan orden y prefijos comunes por mínimo, máximo y sustitución. Un elegido irrestricto que la evite sigue elegido. Guardamos los caminos que entre $\beta$ y el final quedan en el tubo y tienen $Z\ge-L B$ en ese tramo. La lista de sus filas distintas $y$ a fracción $\beta$ tiene esperanza acotada por la versión restringida de [308, §2]. La lista contiene el $y=p_z(f)$ de interés en el caso de aislamiento descrito.

Sea $V(y)$ el valor irrestricto desde $g$ hacia $y$, $V_0(y)$ el valor evitando la franja y $V_1(y)$ el valor con permanencia dentro durante su losa. $V_0(y)$ es exterior. Para $\eta>0$ pequeña, desde un corte auxiliar a mitad entre el fin de la losa en el sentido de lectura y $\beta$, el premio óptimo desde toda fila del tubo cambia a lo sumo $\eta B$ al mover la salida de $w$ o $w'$ a $y$ en el radio $\rho R$. Lo mismo vale desde el extremo de entrada de $g$, antes de añadir sus precios. Se exige esto con acceso total en esas consultas. Por [288, (1)–(2)] y ajuste en compactos basta elegir $\rho$ pequeño y luego $M,T$ grandes para gastar probabilidad de fallo $\le\epsilon$ sumando en las franjas. En lectura inversa se varía el sitio inicial físico. Las fracciones están uniformemente separadas para las consultas y las filas se obtienen con el piso de [288, (1)] usando coordenadas espaciales a distancia a lo sumo $\rho/2$.

En particular $V(w),V(w')$ difieren de $V(y)$ en a lo sumo $\eta B$. Los dos elegidos se pueden redirigir a $y$ desde el corte auxiliar perdiendo a lo sumo $\eta B$, pues el tramo sustituido era óptimo. Resultan un camino que evita la franja y otro que pasa por su tercio central, de valor al menos $V(y)-2\eta B$ cada uno. Así
$$
       V_0(y)>-\infty,\qquad V_1(y)\le V_0(y)+2\eta B,\qquad
        \text{valor del testigo central}\ge V_0(y)-2\eta B .
$$
Tomamos [309, (5)] con $b=4\eta$ y $M,T$ suficientemente grandes. El testigo mantiene en la losa de la franja su premio efectivo $\ge-LB\ge-m B_s$ a $\eta$ pequeño. Por [309, (1)] cumple la condición de pasos moderados salvo error $C(1+m^{2\Theta})e^{-dm}$ por franja en la ley ordinaria, contando las celdas iniciales del tercio central.

Ahora sólo pedimos para un $y$ de la lista con $V_0(y)$ finito el evento de [309, (4)] con $L$ allí igual a $V_1(y)$ y umbral $z_*=V_0(y)+2\eta B$, pues $B_s>4\eta B$. Sin condicionar en ninguno de los éxitos previos, la unión condicional cuesta $C m^{-(1/2-\Theta)}$ por el tamaño de la lista. Reintegrando se usa su esperanza acotada. Las franjas y cotas sobre listas se fijaron antes de $\eta$. Se elige $\eta$ para hacer menores que $\epsilon$ esos costos y los de pasos moderados en todas las franjas, después $\rho$ y finalmente los umbrales de $M,T$. Esto demuestra (1). $\square$
