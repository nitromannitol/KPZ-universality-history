# Coalescencia en presencia de empates y pendientes simultáneas

Se supone (CU) en el intervalo abierto $I$. Para $\rho\in K\Subset I$ usamos $c=v'(\rho)$ y las versiones laterales de [Busemann](busemann.md). Tomamos $B=T^{1/3}$, $R=T^{2/3}$, $T\ge1$. Por disjunción se entiende disjunción en posiciones, incluyendo ambos lados de cada marca. En toda la prueba se usan los relojes ordinarios y se permite elegir los desempates mirando la realización completa.

## 1. Estimación y alcance

Para un subintervalo determinista $J$ de $K$ y $1\le n\le R$ entero, sea $E(J,n,T)$ la existencia de **una misma** pendiente de $J$ y **una misma** versión en ella, con dos caminos calibrados que llegan a filas de $[0,n]$ en tiempo cero y son disjuntos en $[-T,0]$. No exigimos el mismo desempate. Se pueden usar los dos destinos extremos y los caminos inferior hacia cero y superior hacia $n$, por orden. Para todo $\epsilon>0$,
$$
 \boxed{\quad
       \mathbb P(E(J,n,T))\le C_{K,\epsilon}
                    (1+|J|B)(n/R)^{1-\epsilon}.
 \quad}
 \tag{Empates}
$$
Para una pendiente fija el menor de los órdenes a comparar es $n/R$ por (DosOrigenes) de [coalescencia §4](coalescencia.md), con un desempate fijo común. En (Empates) no afirmamos la eliminación de $\epsilon$.

En particular casi seguramente **en cada pendiente de $I$ y dentro de cada versión** todos los caminos calibrados hacia cualquier caja acotada de puntas comparten una sucesión de marcas a antigüedades que crecen a infinito. Para verlo se toma $\epsilon<1/2$ y un agotamiento de $I$. A una misma época entera, desde toda ventana finita de filas, el camino inferior hacia la fila mínima y el superior hacia la máxima de la ventana se encuentran en el pasado simultáneamente para cada pendiente y versión, en el sentido de que la afirmación de existencia de encuentro vale para todas ellas. En efecto el costo de fallo tiende a cero a $n$ fijo. Los dos extremos encierran todos los demás, aun con elecciones variables en los empates. Desde una posición de encuentro se retrocede a la última marca de esa fila, que todos cobran, consultando el lado correcto de una marca si el encuentro se da allí. Esto se aplica en cada tiempo entero anterior a la caja a un intervalo finito que cubra el cono de la caja. Por numerabilidad se obtienen marcas comunes a antigüedades arbitrariamente grandes. La marca puede depender de la pendiente y versión.

Esta conclusión complementa [punta](punta.md). La cota de potencia de allí para caminos que admiten pérdidas sólo se pide en torno a una pendiente determinista. Aquí se obtienen encuentros simultáneos en toda la familia de pendientes para óptimos exactos. Las dos versiones distintas en un salto deben considerarse separadamente.

## 2. Un empate a un destino fijo con orígenes en una ventana creciente

Probaremos una estimación auxiliar, detallando la uniformidad al crecer el radio. En una losa fresca de duración $t$ ponemos $b=t^{1/3}, w=b^2$. Fijamos $s$ grande con $s\le C_* w$, $r=s^{-1/1000}$, $\lambda=r^{-1/10}$. Los orígenes están dentro de un radio $D w$ respecto de la característica de un destino fijo, con $1\le D\le r^{-1/40}$, y se imponen precios deterministas arbitrarios en cualquier subconjunto no vacío. Entonces
$$
 \mathbb P\left\{\begin{array}{l}
   \text{los elegidos inferior y superior para ese destino tienen acceso}\\
   \text{y son disjuntos en el tramo de tiempos transcurridos }[t/4,t/3]
        \end{array}\right\}
          \le C_{K,C_*}s^{-23/100}.
 \tag{DosEmpates}
$$
El centrado afín $\rho(j-i)-vt$ puede incorporarse a los precios para ese destino. Restamos el mayor precio centrado de todos ellos. Desde el mejor precio el costo de tangencia del puente es a lo sumo $C_K(1+D)^2 b$ por (CU), usando la pendiente de la dirección exacta en una ampliación interior fija. Como $D^2=o(\lambda)$ y $D/b=o(1)$, por (Pu) y acceso, salvo probabilidad $O_p(r^p)$ para todo $p$, todo óptimo tiene premio centrado sin precios al menos $-\lambda b$.

Usamos [anticoncentración §§2, 5–6](anticoncentracion.md) y precisamos los factores que dependen de $D$. Para (ModuloCamino) se divide el intervalo inicial en $O(1+D)$ trozos de longitud $w$. Basta la cota a radio fijo con la recta trasladada en cada trozo, pues el módulo usa diferencias de posiciones y se aplica a todos los caminos con el umbral precedente. Queda un tubo total de radio $C\lambda w$ y el módulo con constante $C\lambda$, con el mismo orden rápido de fallo. Para un número fijo de subintervalos interiores fijos como $[t/4,t/3]$ los premios centrados sin precios allí son al menos $-C\lambda b$ con igual control, restando los complementos con (CeldaUna) en el tubo, que sólo exige un número polinómico en $\lambda$ de pares de celdas. Aumentando la constante se puede tomar el mismo control para complementos de intervalos de longitud $r^4 t$ situados dentro de $[t/5,t/2]$ en una malla determinista de $O(r^{-4})$ tiempos, pues las dos duraciones complementarias son comparables a $t$.

Para excluir que los caminos permanezcan a distancia $\le r w$ uno del otro en $[t/4,t/3]$ usamos la prueba de (SinParCercano) de [estabilidad §3](estabilidad.md) para el inferior y su rival derecho. Con destino único no se necesita contar destinos representantes. Dados los cobros del inferior, la condición de seguir elegido es decreciente en las marcas de fondo. La existencia del rival en ese tramo, a distancia $\le r w$, sin usar esos cobros y a su derecha, con premio centrado $\ge-C\lambda b$, es creciente en las marcas de fondo. Se usa Mecke y Harris como allí. Al subdividir el tramo en $m\asymp r^{-3/2}$ partes, con la constante de proporcionalidad suficientemente pequeña para (PasoNegativo), la probabilidad fresca se acota por
$$
                    \exp(C'\lambda m^{1/3}-\kappa m).
$$
Las celdas de cada corte se toman en torno al inferior ya fijado. Los redondeos se absorben porque $rw\to\infty$. Este costo es $O_p(r^p)$ para todo $p$. Queda el caso de separación $>r w$ en algún punto del tramo.

**Separación.** Hay una sublosa determinista de la malla de duración $u=r^4 t$ dentro de $[t/5,t/2]$ en que la separación es $\ge r w/2$ en todo el tramo y cada óptimo tiene oscilación transversal $\le rw/100$. Esto se refiere a la existencia entre $O(r^{-4})$ opciones prefijadas que cubren $[t/4,t/3]$, por (ModuloCamino) y $\lambda r^{4/3}=o(r)$. En ambos cortes de la sublosa se usan celdas deterministas de ancho $w_u=u^{2/3}=r^{8/3}w$. Para las dos puntas del inferior hay a lo sumo $C(1+\lambda w/w_u)^2\le C r^{-6}$ pares de celdas en el tubo. Conservamos los pares con desplazamiento transversal de centros $\le rw/50$ y ponemos una franja de radio $rw/8$ en torno a la recta que une sus centros. El inferior queda dentro de su franja y el superior fuera, con margen.

Para un par prefijado, revelamos todos los relojes fuera de esa franja de la sublosa. El máximo global con la restricción de evitar la franja durante la sublosa es un número $Z$ conocido. Si la pareja de caminos existe para esta elección, $Z$ es finito e igual al máximo global. El máximo restringido a pasar por las dos celdas y permanecer en la franja durante la sublosa también debe ser $Z$. Para estimar este empate completamos los relojes interiores con relojes independientes en el exterior durante la sublosa. El campo completado es independiente de lo revelado. Con fallo $O_p(r^p)$ para todo $p$, en él todos los premios óptimos entre las dos celdas se pueden calcular dentro de la franja. Se aplica (Tubo) en los extremos con la dirección entre centros y con radio, por ejemplo, $rw/16$ en unidades físicas. El radio relativo a $w_u$ es del orden de $r^{-5/3}$, grande y $o(u^{1/3})$, y el cambio de dirección es $O(r^{-3}/b)=o(1)$. El orden permite el encaje simultáneo. En ese éxito el máximo restringido en la franja coincide con el máximo entre esas celdas en el campo completado, añadiendo los precios de prefijo y sufijo en los dos cortes, ya conocidos. El cambio de centrado se incluye en esos precios. Si no hay parejas con precios finitos, el evento es vacío.

Por (Intervalo) con $\gamma=1/2$ de [anticoncentración §§1 y 8](anticoncentracion.md) en la dirección corregida y ventanas de radio fijo, el costo del empate por par y sublosa es a lo sumo
$$
      C u^{-1/6}+O_p(r^p)=C r^{-2/3}w^{-1/4}+O_p(r^p).
$$
Se suma sobre $\le C r^{-10}$ opciones. Como $s\le C_* w$, el costo total es $O(s^{-23/100})$, con margen, probando (DosEmpates). Esta variante de la prueba de (Varios) evita usar constantes no controladas al crecer la ventana de orígenes.

## 3. Una cuenta recursiva con precios arbitrarios

Fijemos $0<\eta<1/2$ y luego
$$
             0<\zeta<\min(\eta/30,10^{-6}).
$$
Tomemos $1\le n\le R$, $s=R/n$. En la losa de duración $T$, sea $f$ una entrada determinista con precios arbitrarios sobre cualquier subconjunto de la ventana inicial de radio $s^\zeta R$ centrada en $-cT$. Los destinos ocupan una ventana de longitud $R$ empezando en cero, con un margen añadido de $n$ a la derecha. Se permite trasladar conjuntamente los centros con fase real arbitraria, consultando sólo filas enteras. Sea $Q(f)$ el número de posiciones enteras $x$ en la ventana de longitud $R$ tales que hay dos óptimos desde $f$ hacia $x,x+n$ disjuntos en posiciones en toda la duración. Se exige acceso para ambos y se cuenta a lo sumo una vez por $x$. Probaremos
$$
                   \mathbb E Q(f)\le C_{K,\eta} n s^\eta .
 \tag{CuentaEmpates}
$$
En la recursión sólo se mantiene el mismo $c$ y la misma pendiente de referencia. Cuando se cambie de centrado en una prueba de puentes se usa una ampliación interior fija de $K$.

**Recorte en un corte próximo a la salida.** Para $s$ grande elegimos $T'=2^{-j}T$ con $j$ entero de modo que
$$
 R'=(T')^{2/3},\qquad s'=R'/n\asymp s^{4/5},
 \qquad s^{4/5}/2\le s'\le s^{4/5},\qquad M=s^{\zeta/2}.
$$
Trabajamos en $[-T,0]$. Con fallo $O_p(s^{-p})$ para todo $p$, para todos los destinos $y$ de la ventana ampliada y todo óptimo con origen permitido se tiene
$$
                 |i(-T')-y+cT'|\le M R'.
 \tag{CorteEmpates}
$$
Damos el argumento de puentes para entradas sin ninguna regularidad. Se divide la ventana final en $O(1+R/R')$ grupos de longitud $\le R'$. Para los dos destinos extremos de cada grupo usamos como en (HaciaAtras) de [celdas §3](celdas.md) los tiempos $t_l=2^lT'$ y radios $a_l=2^{3l/4} M R'/4$ hasta $l=j$. En $-T$ el radio cubre todos los orígenes, pues
$$
        a_j/R=(M/4)(R/R')^{1/8}\ge (M/4)s^{1/40}
                                      \gg s^\zeta+2.
$$
Para el paso de $l+1$ a $l$, sobre las dos filas extremas del radio de partida se aplica (Tubo) hacia el destino con la dirección exacta de cada puente. El cociente $a_l/t_l$ es uniformemente pequeño y $a_l/R_{t_l}=2^{l/12}M/4$. La desviación de la recta a mitad de duración es $\le 2^{-1/4}a_l+1$. Por ello con error $\le C_q(2^{l/12}M)^{-q}$ la posición de todo óptimo intermedio en ese corte está en el radio $a_l$. Se usa acceso de los extremos y orden, como en (HaciaAtras). Se puede aplicar el mismo encaje al grupo entero usando como pares extremos el origen permitido mínimo al primer destino y el máximo al último, con los óptimos inferior y superior. Los desplazamientos de los destinos en el grupo son $\le R'$, absorbidos en $MR'$ para $s$ grande. Uniendo sobre grupos y niveles y tomando $q$ suficientemente grande se obtiene (CorteEmpates). Los orígenes permitidos pueden omitirse si la lista es vacía.

**Selección anterior al último tramo.** Repartimos las posiciones $x$ en bloques de longitud a lo sumo $R'$, con $O(1+R/R')$ bloques consecutivos. Usamos la malla real de paso $R'$ y el último bloque posiblemente incompleto. Para el bloque que empieza en $z$ consideramos en tiempo $-T'$ el intervalo $W_z$ de radio $3M R'$ centrado en $z-cT'$. Por (CorteEmpates) contiene las dos posiciones necesarias, pues $n\le R'$.

En la losa inicial de duración $t=T-T'$ seleccionamos el bloque si entre los sitios de $W_z$ hay dos con óptimos disjuntos desde $f$. Se pide disjunción en toda esa losa. La selección sólo usa los relojes hasta $-T'$. Probamos que el número $N$ de bloques seleccionados satisface
$$
                             \mathbb E N\le C_K s^{3\zeta/2}.
 \tag{Seleccion}
$$
En primer lugar en la ventana que contiene todos los $W_z$, de longitud $O(R)$ ya que $M R'=o(R)$, consideramos por separado las dos reglas de elección inferior y superior desde $f$. Para cada regla las posiciones en el corte transcurrido $t/2$ son no decrecientes en los destinos con acceso. La esperanza de su número de valores distintos es $\le C_K s^\zeta$ por la prueba de (RamasD) de [bloque §2](bloque.md). Se divide la entrada en $O(1+s^\zeta)$ grupos de tamaño $R_t=t^{2/3}$, la salida en un número acotado de grupos de ese tamaño y se aplica (Ramas) a dirección corregida entre centros, cuyo cambio es $O_K((1+s^\zeta)/B)=o(1)$. Con probabilidad $1-O_p(s^{-p})$ para todo $p$ todos los destinos consultados tienen acceso desde cualquier sitio permitido, por la cola del cono de Poisson, la dirección interior y una unión polinómica en $T$. Si la entrada es vacía tomamos cuenta cero.

Cada cambio de una de las dos posiciones elegidas a mitad de tiempo puede afectar a lo sumo $C M$ de los $W_z$ por solapamiento. Así la cantidad media de bloques cuyo intervalo contiene un cambio es $\le C_K M s^\zeta$. En un bloque restante con todos los accesos, **cada regla tiene un único prefijo** hasta el corte medio, común a todos los destinos de $W_z$, por la consistencia del desempate. Si además se selecciona el bloque, los elegidos inferior hacia la fila menor de $W_z$ y superior hacia la mayor están disjuntos por encaje. Luego los dos prefijos hacia un mismo destino fijo del intervalo también son disjuntos. Se aplica (DosEmpates) hacia ese destino con el mismo $s$ y $D\le C_K(1+s^\zeta)\le r^{-1/40}$, pues $t\asymp T$ y las ventanas tienen la misma referencia característica. La suma de costos es $\le C_K(1+s^{1/5})s^{-23/100}$. El fallo de acceso se paga con el número total de bloques. Estos controles prueban (Seleccion).

**Paso de la cuenta.** En un bloque seleccionado se toma como dato nuevo el perfil a tiempo $-T'$ obtenido desde $f$, recortado a $W_z$. Su radio es $\le(s')^\zeta R'$ para $s$ suficientemente grande. Hasta aquí sólo se usaron los relojes hasta ese corte en la selección y en el dato nuevo. En el éxito de (CorteEmpates) toda pareja contada en $Q(f)$ está en un bloque seleccionado y deja en la losa final dos óptimos disjuntos desde el dato nuevo. En efecto sus prefijos hacia el corte son óptimos y los sufijos siguen siendo óptimos con esos precios tras recortar los orígenes. Es una inclusión de sucesos. Para estimar la cuenta final condicional en el corte se olvida el éxito de (CorteEmpates).

Si la cota (CuentaEmpates) con constante $A$ vale a la razón $s'$, resulta
$$
 \mathbb E Q(f)\le C_K s^{3\zeta/2} A n(s')^\eta+
                           C_{K,p} (R+1)s^{-p}.
$$
El primer término es a lo sumo $A n s^\eta/2$ para $s$ grande, porque $3\zeta/2<\eta/5$. Con $p=2$ y $A$ suficientemente grande la cota se conserva. Para razones acotadas sirve $Q(f)\le R+1$. La inducción se puede hacer en intervalos diádicos de $s$ ya que $s'\le s/2$ para $s$ grande. Se demuestra (CuentaEmpates).

## 4. Conclusión para todas las pendientes

Basta $|J|\le 1/B$ por subdivisión determinista. Promediamos por traslación sobre $0\le x<R$ entero con destinos $x,x+n$. En $-T$ se toma una ventana de radio $s^\zeta R$ con la característica del extremo inferior de $J$, para $s$ grande. Por (TubM) y el orden en destino y pendiente, con fallo $O_p(s^{-p})$ para cada $p$, todos los orígenes de interés quedan en la ventana. El desplazamiento de características es $O_K(R)$ y basta consultar dos destinos y dos pendientes extremas con desempates adecuados. Las versiones en extremos deterministas coinciden casi seguramente.

Recortamos todas las entradas a esa ventana y las anclamos allí. Por (Numero) de [saltos](paisaje/saltos.md) hay en media $\le 1+C_K s^{\zeta/2}$ listas distintas, determinadas por el pasado hasta $-T$. Si la pareja original existe en el éxito de localización, sigue siendo óptima y disjunta con alguna de esas listas en la losa independiente. Condicionando sólo en el pasado, (CuentaEmpates) y la traslación dan
$$
             \mathbb P(E(J,n,T))\le C_{K,p}s^{-p}
                       + C_{K,\eta}s^{-1+\eta+\zeta/2}.
$$
Tomamos $\eta<\min(\epsilon/2,1/2)$ y absorbemos el rango acotado de $s$ en la constante. Esto prueba (Empates). La ganancia de exponente en esta prueba proviene de volver a exigir disjunción en la losa final con su cuenta espacial completa, aun si el intervalo anterior contenía un cambio del árbol. Pagar ese cambio como fallo terminal en vez de continuar la cuenta perdería la ganancia.

