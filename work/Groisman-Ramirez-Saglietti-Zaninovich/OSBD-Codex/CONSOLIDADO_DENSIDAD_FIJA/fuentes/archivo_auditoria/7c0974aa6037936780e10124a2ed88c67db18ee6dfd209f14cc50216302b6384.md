## Primera desigualdad para una lista fija

Fijemos índices crecientes en el rango de preparación. Para cada uno fijamos enteros $w_j\ge w_0$, $l_j\ge1$, con $2^{-w_j}B_j\ge1$. Para seleccionados consecutivos $j<j'$ imponemos
$$
                  j'-j\ge H,\qquad j+l_j\le j'-4
 \tag{Espaciado}
$$
con $H\ge6$ que se fijará según las constantes anteriores. Sean $k$ el número de índices seleccionados y $K_j$ franjas deterministas de las respectivas mallas globales, en losas disjuntas en ese orden y en el rango temporal permitido por (Volumen). No fijamos el punto de separación.

Sea $E$ el suceso de (Volumen), éxito global de la preparación, regularidad de los índices seleccionados para el centro de la separación, y para cada uno
$$
 \begin{gathered}
       1+D_j\le2^{-w_j}B_j,\qquad
       \tau_j=\min(0,u+2^{j+l_j}),\qquad D(\tau_j)>D_j ,
 \end{gathered}
 \tag{Ensayo}
$$
con la selección de las franjas $K_j$ según la preparación. Se toma como rival en la primera $X$ y en cada otra la continuación $W(t_+)$ desde la posición de $Y$ en la salida del ensayo inmediatamente anterior. La selección incluye que la franja correspondiente tenga a $Y$ en el tercio central y sea evitada por el rival y los caminos a su izquierda. Puede usarse una primera opción en un orden determinista. Por (Espaciado) el aumento anterior ocurrió antes de $0.2$ del ensayo siguiente, y las continuaciones anteriores están a la izquierda de la usada como rival, en sentido amplio. En particular $X$ evita todas las franjas seleccionadas y la continuación de cada ensayo evita todas las posteriores.

Para $\mathcal O$ los relojes fuera de la unión de estas franjas sea $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$. Usaremos una misma ancla de alturas anterior a todo el rango posible de (Volumen) y los ensayos. La entrada allí es exterior por la construcción causal. Probaremos
$$
       \mathbb P(E)\le\mathbb P(\widehat E)
                       \prod_j C_* 2^{-\gamma w_j},
                 \qquad \gamma=(1/2-\Theta)/\Theta>0 .
 \tag{Precio-lista}
$$

En el ensayo $j$ prohibimos, para ir a cero, tocar cualquiera de las franjas posteriores. Denotamos por $F_0$ el máximo con esas prohibiciones que evita además la franja actual y por $F_1$ el que la atraviesa por dentro durante su losa. Para ambos se maximiza desde la misma entrada común anterior. En $E$ se tiene $F_0=F$ por $X$, y $F_1\le F_0$. Un testigo del segundo máximo sigue $Y$ hasta $t_+(j)$ y continúa por $W(t_+(j))$. Su costo es $D(t_+(j))\le D_j<B_{s_{w_j}}$, y cruza en el tercio central con suficientes pasos efectivos moderados.

Conservemos sólo la prueba de que $F_0$ es finito, $F_1\le F_0$ y existe un testigo admisible de valor $>F_0-B_{s_{w_j}}$ que atraviesa la franja en el tercio central con esos pasos moderados. Se olvidan la identidad del testigo, los eventos de regularidad y las condiciones sobre la separación. La prueba no lee ningún reloj de las franjas posteriores. En efecto la prohibición evita ambas caras de todo salto y ningún camino permitido puede usar tales cobros. Revelados todos los relojes salvo los de la franja presente, $F_0$ está fijado y el costo es $\le C m_{w_j}^{-(1/2-\Theta)}\le C_*2^{-\gamma w_j}$ por (Casi-empate). Integramos de la última a la primera, conservando siempre $\mathbf1_{\widehat E}$ y las pruebas de los índices menores. Son medibles fuera de la franja integrada. Como $E\subseteq\widehat E$ salvo nulos, resulta (Precio-lista).


## Modificar y volver a localizar las franjas

Para las mismas escalas y enteros, variando las franjas, afirmamos
$$
                \sum_{(K_j)}\mathbb P(\widehat E)
                         \le p^{-k}\prod_j C_2\,2^{l_j}.
 \tag{Recuperar}
$$
La dificultad es que el suceso exterior cambia con la lista. Usaremos un solo procedimiento para enumerar las listas en una realización de llegada **sin conocer la realización de partida**.

Para una lista fija partamos de una realización de $E$ y muestreemos de nuevo en cada $K_j$ con relojes ordinarios independientes, conservando el exterior. Por las pruebas de la preparación y la disjunción temporal, con probabilidad condicional $\ge p^k$ se verifican los cinco requisitos de relleno en todas las franjas. En efecto cada una de esas pruebas usa sólo su losa, de la que se conserva el exterior de su núcleo. En esta situación la alteración de todo el perfil de entrada a cada ensayo $j$ es de norma supremo en unidades físicas a lo sumo
$$
       (M+14 C)\sum_{\substack{i'<j\\\text{seleccionado}}} B_{i'}
              \le (M+14C)B_j\sum_{l\ge1}C'2^{-\theta H l}\le B_j ,
 \tag{Presupuesto}
$$
eligiendo $H$ suficientemente grande. Esto usa (Reloj), (Cambio-perfil) aplicado siempre a las entradas originales y contracción hasta cada nueva entrada.

Recorremos los índices de mayor a menor. Una vez propuestos todos los $K_{j'}$ posteriores al actual, definimos dos problemas sobre los relojes modificados, sin usar el $K_j$ que se quiere recuperar.

1. El primer destino es cero a tiempo cero prohibiendo tocar las franjas posteriores propuestas. No se prohíbe la presente.
2. El segundo destino es $n$ a tiempo cero si $j$ es el mayor. Si sigue el ensayo $j'$, es una fila auxiliar a tiempo $t_-(j')$ cuya coordenada transversal absoluta se toma a $2r_0 R_{j'}$ a la derecha del centro de la franja de $j'$, redondeando hacia arriba en filas. No hay prohibiciones.

Se toman los elegidos inferiores con la misma entrada y ancla anteriores al rango. En caso de inaccesibilidad se descarta la propuesta. Verifiquemos lo que ocurre si todas las propuestas posteriores son las verdaderas.

**Datos en la salida actual.** En el ambiente original el primer ganador sigue siendo $X$ por evitación y desempate. El ganador original para la fila auxiliar coincide con $Y$ hasta $0.3$ del ensayo siguiente, en particular más allá de $0.9$ del presente. En efecto, en $t_-(j')$ la fila auxiliar está estrictamente a la derecha de $Y$ y a distancia $\le(2+1/3)r_0 R_{j'}+1\le20r_0 R_{j'}$ de ella para $n$ suficientemente grande. Se aplica la estabilidad de prefijos obtenida en el ensayo siguiente. En el mayor ensayo sirve directamente $Y$.

Desde cualquier fila de salida de la losa actual a distancia $\le10r_0 R_j$ de su centro, la continuación inferior original hacia cero coincide desde $0.8$ con $W(t_+(j))$ por la estabilidad de sufijos en el ensayo actual. Evita entonces las prohibiciones posteriores, todas después de $0.8$, sin bajar su premio ni cambiar la elección. En el núcleo de salida los dos problemas cumplen (Salida-cercana) por (Precios-rama), incluyendo la versión para el segundo destino que coincide a través de $0.9$.

Desde la salida actual, los datos futuros con las respectivas restricciones son **idénticos en ambos ambientes**. El primer problema evita toda modificación posterior. El segundo, cuando hay ensayo siguiente, termina al comienzo de éste, en una época de malla determinista sin marcas casi seguramente. Se usa la intersección de estos éxitos sobre la malla numerable. Por (Presupuesto) y (Ganador-relleno), ambos nuevos ganadores visitan la franja, tienen puntas a distancia $\le10r_0 R_j$ del centro y cobran alguna marca común durante esa losa. No se exige que esa marca esté en el núcleo.


**Último encuentro.** Desde $0.8$ del ensayo actual el primer elegido nuevo sigue exactamente $W(t_+(j))$, pues su punto de salida está en el radio de estabilidad y su continuación elegida es la misma con las prohibiciones. Por (Ensayo) y $D(t_+(j))\le D_j$ está estrictamente a la izquierda de $Y$ desde $\tau_j$.

Para el segundo elegido nuevo, si el destino es $n$ basta la estabilidad hacia $n$ desde la salida. En otro caso, desde su nuevo punto de salida consideremos la continuación inferior original hacia $n$. Coincide desde $0.8$ con $Y$. Al truncarla en el tiempo del destino auxiliar termina a la izquierda de éste, y es el óptimo inferior entre sus propias puntas. Por el orden para un origen común, el óptimo inferior desde ese mismo punto de salida al destino auxiliar queda a su derecha en sentido amplio. Este último camino es exactamente la continuación del segundo elegido nuevo, porque en ese segmento no se han alterado los relojes.

Por (Espaciado), $\tau_j$ es posterior a $0.8$ y, si sigue otro ensayo, anterior al destino auxiliar. Así desde $\tau_j$ hasta el segundo destino, inclusive, los dos elegidos nuevos están separados. Sea $s'$ el supremo de los tiempos de coincidencia de ambos hasta el segundo destino. Es observable en el ambiente nuevo y, por el cobro común,
$$
                   t_-(j)\le s'\le \tau_j,\qquad
                      0\le s'-t_-(j)\le 2^{l_j} S_j .
$$
Se usó $t_-(j)>u$, y se permite que el supremo se lea como límite desde la izquierda. Se descarta una propuesta sin coincidencia observable.


**Enumerar.** De la malla global el comienzo $t_-(j)$ tiene a lo sumo $2+\omega^{-1}2^{l_j}$ posibilidades leyendo $s'$. Para cada una, la posición del primer elegido nuevo en ese instante determina el centro transversal salvo $10r_0R_j$. Con el paso $r_0R_j/20$ sólo hay una cantidad absoluta de propuestas. Se retienen todas y se pasa al índice menor, incluyendo allí como prohibiciones las franjas que se acaban de proponer en esa rama. En cada nueva realización el procedimiento da a lo sumo $\prod_j C_2 2^{l_j}$ listas completas, y en el éxito de los rellenos incluye a la verdadera. El procedimiento sólo requiere relojes de la realización de llegada, los índices y niveles fijados y los parámetros globales. Todas las pruebas usan mallas numerables y elecciones medibles en conos finitos.

Formalmente, para la lista fija sean $e=\mathbb P(E\mid\mathcal O)$ y $q$ la probabilidad de que el procedimiento la incluya bajo un nuevo sorteo ordinario dado el mismo exterior. Por dos sorteos independientes dado el exterior, el éxito de todos los rellenos en el segundo cuando se obtuvo $E$ en el primero da $e q\ge e p^k$. Así $q\ge p^k\mathbf1_{\widehat E}$. Integramos en el exterior correspondiente a cada lista y sumamos. La probabilidad de inclusión tras integrar es la de un mismo procedimiento en el ambiente ordinario para toda lista consultada. La cota sobre el número de listas que produce prueba (Recuperar).


## Elegir las escalas y cerrar la estimación

Desde el comienzo de la preparación tomamos
$$
 \epsilon<\min\{(1/(2\Theta)-b)/2,\ \eta/4,\ \theta\eta\gamma/200\}.
$$
Las constantes de las pruebas se fijan con este presupuesto y después se fija $H$. Queda libre aumentar $w_*\ge\max(w_0,8/\gamma)$ y tomar $\delta=2^{-w_*-2}$.

Si se viola (Cambio-destino) en (Volumen) y el éxito global, en el rango completo de preparación hay más de $(\eta-\epsilon)N$ índices regulares con $1+D_j\le2^{-w_*} B_j$. En efecto $B_j\to\infty$ uniformemente desde el extremo inferior del rango, para $w_*$ fijo. Reunimos los índices consecutivos de $D_j$ constante, incluidos los irregulares. En cada grupo con $m\ge1$ regulares que cumplen la condición, tomamos el último de esos $m$ y le asignamos el peso
$$
   w_j=\lfloor\log_2(B_j/(1+D_j))\rfloor
          \ \ge\ \max\{w_*,w_*+\theta(m-1)-C\}\ \ge\ \theta m
$$
por (Reloj) desde el primero, con $w_*$ suficientemente grande. El retraso $l_j$ es la distancia al primer índice posterior con aumento estricto. Para el grupo final usamos como extremo $\lceil\log_2 T_n+\epsilon N\rceil+1$, que por (Volumen) da $\tau_j=0$ y por tanto aumento estricto. Entre el elegido y el fin de su grupo dentro del rango sólo puede haber irregulares por monotonía de $B_j$. Así
$$
        \sum_j(l_j-1)\le\epsilon N+2\epsilon N+3.
$$

Eliminamos los grupos con $l_j>\gamma w_j/4$. Allí $l_j\ge2$ y el peso eliminado es a lo sumo $(8/\gamma)(3\epsilon N+3)\le\theta\eta N/4$ para $N$ grande. Del peso inicial $\ge\theta(\eta-\epsilon)N$ queda al menos $\theta\eta N/2$. Numeramos los grupos restantes en orden y elegimos la clase módulo $H$ de mayor peso. El total seleccionado es $\ge\theta\eta N/(2H)$ y entre dos seleccionados hay al menos $H-1$ grupos intermedios. Esto da (Espaciado), incluida la distancia desde el primer aumento estricto hasta el índice siguiente. Ahora existen las franjas de (Ensayo), seleccionándolas en orden creciente.

Para una elección fija de índices, pesos y retrasos, (Precio-lista) y (Recuperar) acotan la probabilidad unida sobre todas las franjas por
$$
         \prod_j C_3\,2^{l_j-\gamma w_j}
                  \ \le\ \prod_j C_3\,2^{-3\gamma w_j/4}.
$$
Retiramos el factor $2^{-\gamma\theta\eta N/(8H)}$ proporcionado por un tercio del exponente. Restan por índice la opción de omitirlo y para cada peso $w\ge w_*$ a lo sumo $C w$ retrasos. La suma de los productos restantes está acotada por
$$
                 \left(1+\sum_{w\ge w_*} C_4 w\,2^{-\gamma w/2}\right)^{C_5 N}.
$$
Se elige $w_*$ tan grande que el logaritmo en base dos de esta última cota sea $\le\gamma\theta\eta N/(16H)$. La potencia inversa de $n$ así obtenida, junto a los fallos de (Volumen) y de la preparación, prueba (Cambio-destino). La elección de todas las constantes se puede hacer sobre el compacto inicial de precios.

