# Una pareja de filas entre dos pares ordenados de Poisson

**13 de diciembre de 2026.** En una raíz de grado grande el problema de las vecinas se puede calcular alrededor de la última caída del máximo privado, con dos caras armónicas. Se trunca la ganancia respecto de la caja privada antes de aproximar la ley. El alcance en la forma se deduce usando [142] y [144].

## 1. Funcional en la raíz y su truncamiento

Usamos la ley de [141, §1], con $S=\varnothing$, $j=i+1$, y $\lambda=\ell$. En este capítulo elegiremos el parámetro auxiliar $\ell$ igual a la propia duración por fila, lo cual basta para desarrollar la función escalar $v(\lambda)$ cuando $\lambda\to\infty$. Definimos
$$
        L_0=\lambda^{1/50},\qquad
        b=\lceil\lambda^{1/40}\rceil,\qquad
        U=\lambda^{20},\quad V=\lambda^{40}.
$$
Conservamos las letras $K$ para polilogaritmos y $D=\sqrt\lambda$. Al borrar las dos filas se tiene el libre privado $L^\circ=\max(A+C)$, sin cambio de la duración, donde $A$ es el libre hasta la fila $i-1$ y $C$ desde la $i+2$ al final, crecientes cada uno en su sentido. En particular $C$ es decreciente en el tiempo original. Para cada sucesión no vacía de marcas de las dos filas en tiempo creciente y fila no decreciente, de tamaño $k$, primera en $u$ y última en $w$, su ganancia es
$$
                        A(u-)+k+C(w)-L^\circ.                       \tag{1}
$$
Las marcas de las dos filas y las de las caras no coinciden casi seguramente. Denotamos por $x,y,z$ las ganancias máximas en las clases que usan sólo $i$, sólo $j$ o ambas, respectivamente. Se usa $-\infty$ para el máximo vacío. En viabilidad
$$
 \begin{split}
 G&=\max(0,x,y,z)=L-L^\circ,\\
 Z_i&=G+z-\max(x,z)-\max(y,z).
 \end{split}                                                        \tag{2}
$$
Dada una ventana que contiene el último cruce óptimo privado, se puede usar (1) sólo para las marcas del interior de esa ventana. Para esta operación, en cualquier caso reemplazamos $x,y,z$ por su máximo con $-b$, cada uno por separado, y calculamos (2) con estos datos. Definimos $\Psi_b$ como el segundo resultado multiplicado por el indicador de que el primero es $\le b$. Así $|\Psi_b|\le4b$ incluso en inviabilidad.

En la ventana física total, para todo $\epsilon>0$,
$$
          \mathbb E|Z_i-\Psi_b|
                        \le C_\epsilon\lambda^{-2-1/100+\epsilon}. \tag{3}
$$
Primero, salvo fallo arbitrario, $L-L_{\{i,j\}}\le K$ por [127, §2]. Puesto que $L_{\{i,j\}}=L^\circ+z$, resulta $G-z\le K$. Por tanto $z\ge-K$ y el tope inferior no cambia (2). Los fallos se pagan por momentos del total. Para $Z_i>0$ un óptimo sin exigencias omite las dos filas por [117, §1], luego $G=0$.

Para $Z_i<0$ se tiene $x>z$ e $y>z$ por (2). Tomemos un óptimo $X$ de la primera clase y otro $Y$ de la segunda completados en la raíz. Sea $u$ la primera marca de $j$ en $Y$ y $v$ la primera marca en filas $>j$ de $X$. Son las llegadas de [141, (2)]. Basta el caso $|u-v|<L_0$ con ambas presentes, pues el resto, ponderado por $|Z_i|$, ya cuesta el lado derecho de (3). Los tiempos están en el corredor de $i$ de ancho $K w_M$ por [08, (2)] en las caras macroscópicas, aplicable con déficit $\le K$. Se usan las elecciones de cortes justo antes de las llegadas.

* Si $u<v$, el óptimo $X$ recoge $k_X$ marcas de $i$, de las cuales $p$ están en $(u,v)$, y $Y$ recoge $k_Y$ marcas de $j$, con $q$ en $[u,v)$, incluida la de $u$. Si $k_X=p$, entonces $x\le p$ por monotonía de las caras y la definición de $L^\circ$. Si $k_X>p$, enlazamos $X$ hasta antes de $u$ con $Y$ desde $u$ inclusive. El peso posterior a las marcas de $i$ en $X$ es $C(v-)$ por optimalidad, y el prefijo de $Y$ sin la primera marca de $j$ tiene peso $A(u-)$. Luego
$$
               z\ge x+y-p+L^\circ-A(u-)-C(v-)\ge x+y-p.
$$
  Como $z<y$ se tiene $x<p$. En la otra dirección, si $k_Y=q$ entonces $y\le q$. Si $k_Y>q$, tomamos $X$ hasta antes de $v$ y $Y$ desde después de $v$. Conservamos todas las marcas de $i$ y al menos una de $j$. La misma cuenta da $z\ge x+y-q$ y $y<q$. Cada uno de $p,q$ es $\le K(1+L_0)$ por Chernoff simultáneo en intervalos enteros ampliados.
* Si $v<u$, tomando el prefijo de $X$ anterior a $v$ y el sufijo de $Y$ desde $u$ se obtiene $z\ge x+y+L^\circ-A(u-)-C(v-)$. Por tanto $x,y\le C(v-)-C(u-)$. El módulo simultáneo de [07, (MC3)] en la cara derecha da $C(v-)-C(u-)\le K(1+L_0)$.

En ambos órdenes resulta $G\le b$ para $\lambda$ grande. Este argumento usa el precio de [141] para testigos óptimos del lado mayor, sin requerir control de las horas de llegada para testigos elegidos de un supremo de cajas. Así se prueba (3).

## 2. La ley de dos semiejes

Sea $\mu=1+1/\sqrt\lambda$. En cada uno de dos semiejes independientes se toman $P,Q$ como en [12, (10)], es decir dos relojes de Poisson independientes de tasa $\mu$ transformados por $P-Q+1$ con orden débil $P\ge Q$. En el tiempo físico medido desde cero,
$$
 \begin{array}{ll}
 A(-r)=-P^-(r), & C(-r)=Q^-(r),\\
 A(r)=Q^+(r), & C(r)=-1-P^+(r)
 \end{array}                                                       \tag{4}
$$
para $r>0$ fuera de saltos, con los límites laterales naturales y $\max(A+C)=0$ en $0-$. Tomamos dos filas de tasa uno independientes entre sí y de los semiejes. Escribimos $\mathbb E_* \Psi_b(U)$ para el funcional de §1 en $[-U,U]$ con estas caras y $L^\circ=0$. Se cumple
$$
             v(\lambda)=\kappa_D p(\lambda)-\mathbb E_* \Psi_b(U)
                      +O_\epsilon(\lambda^{-2-1/100+\epsilon}).     \tag{5}
$$
La ley de (4) usa la última caída, sin sesgo por longitud de meseta.

**Localización antes del cambio de ley.** Por [144, (2)] usamos la altura $M'=\lceil\lambda^{120}\rceil$ y $i=\lfloor M'/2\rfloor$ para el cálculo del término de [142, (3)]. Sólo en esta prueba denotamos esa altura por $N$. Sea $s$ el último cruce del máximo privado de la caja de $N-2$ filas de duración $N\lambda$, de pendiente $\theta=N\lambda/(N-2)$. Es una caída de $C$ con la convención de [12, §2], salvo fallo arbitrario por [08, (2)], y hay espacio físico para $[s-V,s+V]$ por esa misma cota.

En la raíz completa, para cada una de las cuatro optimizaciones de (2) bastan el libre y los tres problemas con visitas a $i$, a $j$ y a ambas. En estas dos primeras exigencias se admite visitar la otra. Cada óptimo tiene déficit $\le K$. Entre los cortes de entrada y de salida de las dos filas transcurre tiempo $\le K\lambda$ por [08, (2)] en una banda central de altura polilogarítmica. Para un óptimo que recoge al menos una marca en esas filas tomamos los cortes justo antes de la primera y justo después de la última marca en ellas, en tiempos $e,f$. En la caja privada se puede conservar el prefijo, usar la fila $i-1$ durante ese intervalo y luego pasar al sufijo. El peso baja a lo sumo $KD$. En efecto las dos partes en las filas retiradas usan intervalos disjuntos de longitud total $\le f-e$ y en cada fila las cuentas en cualquier intervalo de longitud $\le K\lambda$ difieren de su longitud en $\le K'D$ por Chernoff y unión polinómica. La pérdida unitaria de extremos se absorbe. El cruce privado así construido en $f$ tiene déficit $\le KD$, aumentando $K$, porque $L^\circ\le L$.

Si $|f-s|\ge U/2$, en esa caja privada se cumple el suceso de [119, (1)] a distancia $U/2$ con déficit $KD$. Su probabilidad es $\le K'D/\sqrt U+O_A(\lambda^{-A})$ con test uno, pues $U\le w_{N-2}$ y la razón decrece como potencia. Por tanto se pueden recortar las dos filas al intervalo $[s-U,s+U]$ para los cuatro problemas, pagando $O(\lambda^{-8})$ en media para el funcional acotado. En esta deducción el óptimo privado se conserva y al restringir no aumentan los máximos. Que las tres clases exactas puedan perder algún valor que no interviene en (2) es inocuo al truncar, pues se trunca también la tercera clase y se toma el máximo.

**La ley en la ventana recortada.** En la caja privada, sin condicionar por las dos filas borradas ni por su efecto, se fija en cada cara la segunda longitud como piso de la primera. Se fijan también $s$, los perfiles en el exterior de $(s-V,s+V)$ y los dos lados en $s$. Usamos la ley de puentes de [07, §1] o la desintegración de [12, §4] sin el test del prefijo. Concretamente, en la densidad de saltos se marca la única caída de $C$ elegible como último máximo y se integra su tiempo con medida de Lebesgue. Los incrementos desde ese punto, orientados como en (4), deben satisfacer en cada lado $P\ge Q$, ya que se reserva la unidad de caída en el futuro. Es la única condición interior además de los pisos y las puntas. Las dos parejas de puentes quedan independientes con esas restricciones. Las dos filas siguen siendo independientes de estos datos, también al trasladarlas por $s$.

Por el módulo de [07, (MC3)] y [08, (2)], salvo probabilidad arbitraria las puntas de los cuatro incrementos a distancia $V$ están a distancia $\le K\sqrt V$ de $\mu V$. Se usa $\sqrt V\,|\theta^{-1/2}-\lambda^{-1/2}|\le1$. Basta una cota para el fallo de que las cuatro cuerdas estén separadas de sus pisos por $\sqrt V$ veces un polilogaritmo prefijado. Cubrimos el corredor determinista del cruce de ancho $K w_{N-2}$ por malla de paso $V$. Por (MC3) para las dos líneas en cada cara, un fallo obliga a que la brecha en un centro a distancia $\le V$ de $s$ sea $\le K'\sqrt V$. La pendiente de referencia es común a las dos líneas y se resta del cálculo de las cuerdas y del piso en toda la ventana. En cada centro determinista, [113, (2)] da el precio $K''(\sqrt V/s_{N-2})^3$ en la ley sin condicionar, incluida la unidad de escalera. Uniendo los centros y caras basta pues
$$
          K\sqrt V/s_{N-2}+O_A(\lambda^{-A}).
$$
Se cumplen $V\ll w_{N-2}$ con margen de potencia y $s_{N-2}\asymp\lambda^{40+1/2}$.Se descartan esos fallos en la ley original. En los datos restantes los pisos se quitan en variación total con error de potencia arbitraria por Chernoff, pues el precio de condicionar por los órdenes es polinómico por [12, §3]. En los prefijos de radio $U$ la ley de cada par sin pisos difiere de la de (4) en variación total $\le K\sqrt{U/V}+O_A(\lambda^{-A})$ por [12, (12)]. Al multiplicar por $4b$ el error sigue siendo $O(\lambda^{-8})$. Sólo se leen las diferencias de los niveles desde $s$ porque el valor privado se resta en (1). Esto completa (5) por (3), [144] y [142].

El truncamiento en (5) es importante. El suceso que limita la ganancia por el nivel $b$ impone una condición sobre las dos caras y las dos filas, además del orden privado. Para tomar el límite hay que estudiar esa condición en la escala de su propia probabilidad.
