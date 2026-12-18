# Estabilidad de un corte entre dos entradas

Retomamos las elecciones consistentes del capítulo de ramas. Usamos una losa de largo $T$ en cualquiera de los dos sentidos de lectura. Los tiempos que se dan como fracciones se miden **desde la entrada en el sentido de lectura**. Cobros, avances y coordenadas transversales se calculan siempre en el tiempo físico. En un extremo de la losa se dan listas de precios $f,g$ como para (Ramas), ambas con algún sitio permitido, en una ventana transversal de radio $D R_T$. Usamos la elección inferior. Se puede condicionar en los datos si conjuntamente son independientes de los relojes de la losa. No hace falta independencia mutua. Ponemos $R=R_T$, $B=B_T$.

Para $0<\beta'<\beta<1$ y una salida accesible $z$ en la ventana de radio $D R$ denotemos por $p_z(f)$ la fila del elegido desde $f$ a fracción $\beta$. Para una fila $w$ a esa fracción, $q_w(g)$ es la fila a fracción $\beta'$ del elegido hacia $w$ desde $g$. Vamos a probar
$$
 \lim_{\rho\downarrow0}\limsup_{T\to\infty}
   \mathbb P\left\{
    \begin{array}{l}
     \exists z,w,w':\quad |w-p_z(f)|,\ |w'-p_z(f)|\le\rho R,\\
     q_w(g)\ne q_{w'}(g)\ \text{o alguna de las dos consultas falla}
    \end{array}\right\}=0 .
 \tag{Estabilidad}
$$
Falta una consulta si no hay acceso. La uniformidad es local en la pendiente y las fracciones admisibles, para todo $D$ fijo, todas las listas y traslaciones deterministas. Se permite $f=g$.

## Un rival que no toca al elegido

Fijemos un tramo $[\alpha,\gamma]$ de fracciones interiores, $\alpha<\gamma$, y $A$ fijo. Consideremos el evento de que, para alguna de las salidas de $f$, durante ese tramo exista una trayectoria de premio centrado $\ge-A B$ estrictamente a un lado del elegido y a distancia siempre $\le\rho R$, incluidas ambas posiciones en cada marca. Puede ser cualquier trayectoria. Para $\rho$ pequeño la probabilidad de este evento es a lo sumo
$$
                      C e^{-d\rho^{-1/(2\Theta)}} .
 \tag{Rival}
$$
Las constantes pueden depender de $A$ y los compactos de fracciones.

Agrupamos las salidas según la posición del elegido a fracción $\gamma$. Si hay un rival a la derecha, basta la primera salida en orden de filas de la clase correspondiente, por los prefijos comunes. A la izquierda basta la última. La cantidad de clases tiene esperanza acotada por (Ramas).

**Cálculo para un rival a la derecha.** Fijamos la salida $z$. Por (Inserción) escribimos la probabilidad con elección de un camino y de su **lista completa** de marcas cobradas como integral sobre listas determinadas, reinsertadas en un Poisson de fondo. Se especifican también la fila de inicio y las decisiones de avance o permanencia. Concretamente se suma en los largos, filas, decisiones y sitio inicial, integrando los tiempos en orden físico creciente, sin factor factorial adicional. Cabe la lista vacía. Se puede restringir a un recinto finito por las ventanas extremas y el orden de las filas en tiempo físico, ampliándolo para el rival. Para cada ambiente y salida accesible hay una sola lista completa elegida, de modo que al reintegrar no se cuenta multiplicidad.

Fijada una lista factible con su trayectoria $\pi$, el evento de ser exactamente la elegida para $z$ es decreciente en el fondo. Si al retirar marcas del fondo se parte de ese evento, el valor de $\pi$ no cambia porque se especificaron todos sus cobros. Las demás trayectorias que subsisten ya eran factibles con valor mayor o igual, así que no aparece una mejora ni un nuevo empate con una trayectoria más baja. Esto incluye el requisito de que no haya sobre la trayectoria cobros del fondo no listados.


En el evento de elección, para comprobar si $z$ es la primera de su clase sólo se necesita el lado izquierdo, incluyendo la propia lista y el fondo sobre ella. En efecto todos los destinos menores que sean accesibles tienen sus elegidos $\le\pi$ en cada corte por orden. Se los obtiene restringiendo a esos caminos, pues se conserva el elegido inferior y ningún nuevo acceso puede aparecer. Estos caminos no cobran marcas del lado estrictamente derecho. Aquí el lado se determina con la posición de $\pi$ posterior en tiempo físico, que fuera de las marcas de la lista coincide con la anterior casi seguramente.

Fijemos el fondo a la izquierda y sobre $\pi$. Queda un Poisson en el sector derecho, definido por la lista antes de mirar el fondo. El indicador de elección junto con ser el primer destino es decreciente en este sector por la comprobación anterior. El rival a la derecha en el tramo, de existir, no usa cobros de la lista, ya que su fila es estrictamente mayor en ambas caras. La prueba de existencia del rival depende sólo del sector derecho del fondo y es creciente en él. Por asociación, la probabilidad condicional conjunta es a lo sumo la de elección y primer destino por la de un rival en el sector fresco. Para mayorar esta última completamos independientemente el sector hasta un Poisson en toda la losa, sin la lista. Conservamos únicamente el piso de premio y las condiciones de proximidad en una malla de cortes prefijada respecto de $\pi$. Para el otro lado se revela el sector derecho y sobre $\pi$, comprobando el último destino por los elegidos mayores restringidos a caminos $\ge\pi$, que incluyen a los inferiores de cada uno de esos destinos. El argumento sigue válido en la lectura inversa.

**Costo fresco.** Si $\rho R<1$ no existe el rival. En otro caso tomamos
$$
                 m=\lfloor c_0\rho^{-1/(2\Theta)}\rfloor,\qquad
                 s=(\gamma-\alpha)T/m .
$$
Con $c_0$ pequeño tenemos $s\ge s_0$ por $R\le C T^{2\Theta}$ y $2\rho R+2\le\delta R_s$ por (Reloj), con $\delta,s_0$ de (Paso-negativo). En cada corte de estos $m$ pasos, el rival debe estar en un intervalo determinista de esa longitud. Incluso liberando la compatibilidad en los cortes interiores basta exigir que la suma de máximos entre intervalos llegue a $-AB$. Por independencia y (Paso-negativo) el costo es
$$
         \le\exp\{\lambda A B/B_s-\kappa m\}
              \le\exp\{C A^+ m^\Theta-\kappa m\}.
$$
Es uniforme en la lista. Al reintegrar por (Inserción) y sumar en las salidas, el factor de elección con primer o último destino da precisamente la esperanza de la cantidad de clases en cada sentido. Esto prueba (Rival).


## Aislar una trayectoria

Demos una tolerancia de probabilidad $\epsilon>0$. Aplicamos (Ramas) y las cotas que preceden a (Módulo-trayecto), primero a $f$ y luego a $g$ con duración $\beta T$. En el primer paso obtenemos una ventana fija que incluye a todos los $p_z(f)$ y sus vecindarios de radio $R$ a fracción $\beta$. En el segundo consultamos a $g$ desde todos los sitios de esa ventana, usando las unidades comparables de (Reloj). Se obtiene, salvo costo $\le\epsilon$ para $T$ suficientemente grande, el acceso en todas esas consultas, un compacto transversal común en unidades de $R$, el módulo (Módulo-trayecto) con constante fija y el piso $-L B$ del premio sin el dato para todos los subtramos de los elegidos de ambas familias. Las constantes se fijan según $\epsilon$ y los compactos.

En el suceso de (Estabilidad) que se quiere excluir, los dos elegidos de $g$ tienen posiciones distintas a fracción $\beta'$. Por prefijos son disjuntos en posiciones de ahí en adelante. Fijemos un subintervalo cerrado de largo positivo estrictamente dentro de $(\beta',\beta)$, dejando márgenes uniformes, por ejemplo el tercio medio. Aplicando (Rival) a la familia de $g$ en ese tramo, con $A$ dado por el piso anterior en las unidades de $\beta T$, salvo otro costo $\epsilon$ se separan en algún instante a distancia $>dR$ fijando $d$ suficientemente chico. En ese instante al menos uno de los dos está a distancia $>dR/2$ del elegido de $f$.

Por el módulo, durante un intervalo de largo $\zeta T$ que contenga ese instante, la variación transversal de cada uno de los tres es menor que $dR/100$ para $\zeta$ suficientemente chica y $T$ grande. Se elige dicho intervalo entre los de una malla de paso $\zeta T$ con margen positivo fijo hasta los cortes $\beta',\beta$. Se emplean franjas de radio $dR/10$ en ese intervalo con una malla transversal de centros de paso $dR/100$ en el compacto agrandado. Así el camino aislado de $g$ está dentro del tercio central de alguna franja y los otros dos la evitan. Sólo hay un número fijo de franjas posibles, todas deterministas. Se cuentan ambas caras de los saltos.

## Enumerar con el exterior

Para una de esas franjas prohibimos tocarla durante su losa, con la misma regla en ambos lados de las marcas, y consideramos los elegidos inferiores desde $f$ hacia las salidas alcanzables bajo esa restricción. Se conocen dado el exterior de la franja, pues ningún paso puede utilizar un cobro interior. El orden y los prefijos comunes se conservan por mínimo y máximo y sustitución hasta un encuentro. En particular un elegido irrestricto que la evita sigue elegido. Retenemos los que entre el corte $\beta$ y la salida permanecen en el compacto y tienen premio centrado $\ge-LB$ en ese tramo. Enumeramos las filas distintas $y$ que usan a fracción $\beta$. Por la versión restringida de (Ramas) el tamaño de esta lista tiene esperanza acotada. El sitio $y=p_z(f)$ que interesa pertenece a la lista en el caso de aislamiento de esa franja y éxito de las estimaciones anteriores. En ningún momento se sumarán errores por las $O(R)$ posiciones de un compacto.

Para el dato $g$ y cada $y$ enumerado sean $M_0(y)$ el máximo de valor hacia $y$ evitando la franja y $M_1(y)$ el que exige permanecer dentro durante su losa. Sólo el primero tiene que ser conocido al fijar el exterior.


## Descartar el casi empate

Fijemos $\eta>0$ pequeño. Para cada franja tomamos un corte auxiliar entre el fin de su losa y $\beta$, a distancia positiva fija de ambos. Desde las filas del compacto en ese corte, cambiar un destino $w$ a distancia $\le\rho R$ de $y$ por $y$ cuesta a lo sumo $\eta B$ en premio óptimo centrado, en cualquiera de los sentidos del cambio. Lo mismo vale para la duración completa de $g$ hasta la fracción $\beta$, simultáneamente para todas las filas iniciales permitidas. Por (Módulo-espacial) y acceso para ambas consultas se puede pedir todo esto salvo costo $\epsilon$ para $\rho$ pequeño según $\eta$ y $T$ suficientemente grande, aun sumando en las franjas. En la lectura inversa se usa el módulo al variar la fila inicial física.

El máximo irrestricto $M(y)$ desde $g$ difiere de cada uno de los valores irrestrictos a $w,w'$ en a lo sumo $\eta B$, tomando máximos sobre la misma entrada. Prolonguemos nuevamente los dos caminos desde el corte auxiliar hacia $y$, donde el tramo que se cambia ya era óptimo entre sus extremos. Se obtiene un camino que evita la franja y otro cuyo paso por la franja está en su tercio central, ambos de valor $\ge M(y)-2\eta B$. Por tanto $M_0(y)$ es finito,
$$
    M_1(y)\le M_0(y)+2\eta B,\qquad
    \text{el testigo central tiene valor}\ \ge M_0(y)-2\eta B .
$$

Usamos (Pasos) con $b=4\eta$ en cada franja. El testigo conserva en la losa de la franja el premio efectivo $\ge-LB\ge-mB_s$ a $\eta$ pequeña. Por (Moderado) podemos exigir sus pasos moderados salvo error $\le C(1+m^{2\Theta})e^{-dm}$ por franja, pues la cantidad posible de índices iniciales allí tiene esa cota polinómica por (Reloj). Éste y todos los errores anteriores se pagan sin condicionar en los éxitos.

Quedan para cada franja una lista de $y$ dada por el exterior y, donde $M_0(y)$ es finito, la prueba de (Casi-empate) con $z=M_0(y)+2\eta B$, pues $B_s>4\eta B$. Al condicionar y sumar en la lista se gasta a lo sumo $C m^{-(1/2-\Theta)}$ multiplicado por la esperanza de su tamaño. Toda la geometría se fijó antes de $\eta$. Elegimos $\eta$ tan pequeña que estos costos y los de (Moderado) sumados en las franjas sean menores que $\epsilon$. Después se elige $\rho$ pequeña y al final $T$ grande. El costo total arbitrariamente pequeño prueba (Estabilidad).

