# Acoplamiento de separaciones con reinicio en caso de fallo

El argumento de [comparación](../forma/comparacion.md) pasaba por transiciones bajo la ley marcada $\nu_n$, de masa condicional posiblemente grande. Aquí se comparan **separaciones ordinarias**. La masa de cada celda condicionada por su exterior es a lo sumo uno. La segunda modificación es seguir explorando los datos conjuntos a través de rellenos parciales. El fallo a profundidad $m$ de un intento tiene probabilidad exponencialmente pequeña en $m$, condicionalmente en los dos datos al comienzo de ese intento.

## 1. Dos listas ordinarias

Trabajamos en un compacto interior de pendientes, con las unidades y las cotas de [escalas](../forma/escalas.md). Se usan (Tramos) y (TramosInf) de [premio superior](../forma/premio_superior.md), [datos](../forma/datos.md) y [empalme](../forma/empalme.md). Para $n\le n'\le2n$, a la misma pendiente $r$, se considera para cada tamaño el dato $G_j$ consistente en la celda $C_j$ de la separación ordinaria y todos los relojes $\mathcal O_{C_j}$ fuera de su recinto $U_{C_j}$. Se escribe $N=\log_2 n$ y se usan
$$
 j_0=\lfloor 2N/5\rfloor,\qquad j_2=\lfloor N/3\rfloor,\qquad
                   j_1=\lceil(N+1)/4\rceil .
$$
Se admite en la partición de [datos §1](../forma/datos.md) trasladar el origen de los tiempos en $A/c$ y el de la coordenada transversal en $B_0$, con $A,B_0$ enteros fijos, manteniendo la traslación en todos los niveles de ambas muestras. El sitio físico del nuevo origen está desplazado en $A+B_0$. Las subdivisiones y las identificaciones por traslación son las mismas. La frecuencia de datos admisibles sigue valiendo uniformemente en los desplazamientos. En efecto la prueba de [datos §2](../forma/datos.md) ensaya un número acotado de celdas por índice para cada centro entero del volumen polinómico de separaciones. El control de las coronas, los márgenes respecto del centro y los cortes y las opciones de fechas usan sólo esas cotas y el tamaño de la celda. En particular, dado $\eta>0$, la probabilidad de tener más de $\eta N$ datos no admisibles es $\le C n^{-\kappa_\eta}$ en cada lista, usando tolerancia $\eta/2$ para $n'$ si hace falta.

Sea $p_C=\mathbb P(\text{separación en }C\mid\mathcal O_C)$, usando en cada lista su tamaño propio. La ley de $G_j$ en la celda determinista $C$ es la ley ordinaria de $\mathcal O_C$ multiplicada por $p_C$. Dado ese dato de probabilidad condicional positiva, el interior tiene la ley de Poisson condicionada en que la separación pertenezca a $C$. La transición a cualquier nivel inferior pide la celda descendiente $D$ y los relojes de $U_C\setminus U_D$ con densidad $p_D/p_C$ respecto de Poisson y conteo de las descendientes. Son probabilidades por desintegración, pues la celda final y su exterior determinan todos los datos previos.

Llamaremos **testigo de empalme** al par de rellenos de éxito producido en [empalme](../forma/empalme.md), incluidos sus auxiliares. En cada par de datos admisibles, por el éxito de probabilidad $\ge p_*$, ambas masas $p_C$ son $\ge p_*$. En efecto la separación ocurre estrictamente dentro de la madre. El margen $1/8$ de posición sirve para la celda de ancho $>1/2$, incluso contando el salto de una fila. Se usa el mismo desempate inferior en ambas listas.

## 2. Criterios que se pueden verificar por tramos

En las unidades de una madre $C$ de duración de celda $S$, para una descendiente $D$ a profundidad $m$ escribimos $q_m=2^{-m}$. El intervalo temporal $J_D$ de $U_D$ tiene longitud $4q_m$. Para una hija $D'$ a un paso, $J_{D'}\subset J_D$. En lo que sigue $m\ge k$ y $k$ se fijará suficientemente grande. Los tiempos físicos de la última celda siguen siendo grandes. En las coordenadas $s,x$ de la madre, para un intervalo $J$ de longitud $\le4q_m$ consideramos el test siguiente, usando sólo los relojes de $J$ en $|x|\le2$.

- Todo tramo en esa zona durante cualquier subintervalo de $J$ tiene, en las unidades de la madre, precio y oscilación que satisfacen
$$
                 Z/B\le q_m^{\theta/2}-k' q_m^{-\theta}D_{\rm osc}.
$$
- Para cada subintervalo de $J$ y cada salida en $|x|\le1$ existe una conexión hacia atrás en esa zona, con precio dividido por $B$ al menos $-q_m^{\theta/2}$ y oscilación a lo sumo $q_m^\theta$.

Se toman los límites a ambos lados de las marcas y $k'>0$ fijo suficientemente chico. Verificamos el test en $J_D$ y por separado en las dos componentes de $J_D\setminus J_{D'}$ para cualquiera de las posibles hijas a un paso. En los cortes deterministas se usa la misma convención para incluir cada cobro una sola vez. Bajo Poisson, para $C$ fija y dado su exterior, la probabilidad de algún fallo de esos tests para las descendientes a profundidad $m$ es
$$
                        \le C_h 2^{-hm}\qquad(h>0).
 \tag{Piezas}
$$
En efecto todas las pruebas están dentro de $U_C$. En la losa madre prolongada con relojes ordinarios, para cualquier subintervalo probado tenemos $\delta\le C q_m$ en (Tramos) y (TramosInf). Con $V\le q_m^{-\theta/8}$ las cotas de error en la zona de las puntas son $O(q_m^{5\theta/8})$ y la conexión inferior tiene oscilación $O(q_m^{13\theta/8})$. Sirven las versiones con llegada prescrita, por lo que el camino inferior permanece en la zona. Se usa la cota de cada momento fijo de $V$. Incluso una unión sobre $O(q_m^{-1-2\Theta})$ celdas y un número acotado de hijas por celda queda absorbida.

Fijemos un testigo de empalme en el par de madres y su descendiente común $D_k$ de la separación. En todo lo que sigue se entiende que los rellenos verifican las convenciones de [empalme §1](../empalme.md), incluyendo las exclusiones de simultaneidades y marcas en los cortes. Tomamos $k$ grande para que el recinto de esa descendiente quepa en la región de relojes compartidos y sirva el reemplazo de [empalme §1](../forma/empalme.md). En particular, todo $J_{D_k}$ en $|x|\le2$ queda en el intervalo común, con $W>2$. Recorremos descendientes identificadas
$$
                           D_k\supset D_{k+1}\supset\cdots\supset D_m .
$$
Se conserva el exterior de $U_{D_k}$ de cada testigo. Los nuevos relojes en $U_{D_k}\setminus U_{D_m}$ se toman iguales en los dos sistemas. Suponemos exitosos los tests de las dos componentes a cada paso desde $k$ hasta $m-1$. Esos tests se leen en los exteriores ya revelados, pues no intervienen tiempos del intervalo siguiente. Completamos con relojes iguales en $U_{D_m}$ que pasen el test en $J_{D_m}$, incluido lo ya conocido en la parte de ese intervalo fuera de $U_{D_m}$. Toda la lista resultante satisface las dos pruebas del reemplazo de $D_k$.

En efecto cualquier tramo en $|x|\le2$ se corta en a lo sumo dos partes por nivel y una última. El costo positivo total es $\le C q_k^{\theta/2}\le q_k^{\theta/4}$ y se conserva un descuento de al menos $k' q_k^{-\theta}$ por la oscilación total, que es a lo sumo la suma de las parciales. Se reduce a $k'$ la constante admisible de (HijaSupLibre), si es necesario. Para el enlace desde la salida de módulo $\le1/2$ se procede hacia atrás, con el mismo error de precio y suma de oscilaciones $\le C q_k^\theta\le q_k^{\theta/2}$. Todas las salidas intermedias siguen en módulo $\le1$.

Por tanto, para las dos realizaciones completadas, se cumplen simultáneamente
$$
 \begin{aligned}
 &\mathbf1_{\{\text{separación en } D_m\}}^{(1)}
       =\mathbf1_{\{\text{separación en }D_m\}}^{(2)},\\
 &\text{en caso afirmativo, las separaciones coinciden por traslación},\\
 & I_{0,n}(i,u)^{(1)}=I_{0,n'}(i',u')^{(2)}
             \qquad\text{para todo ensayo identificado en }D_m .
 \end{aligned}
 \tag{Estables}
$$
La última afirmación es (CoincidenciaLibre) aplicada al reemplazo de $D_k$, ya que los ensayos están en esa celda. Para las otras dos, después del reemplazo y sin inserciones, para cada destino relativo hay aún un cobro común antes y otro después de la losa media. Los óptimos superan el umbral del cobro común en las dos primeras losas breves y quedan entre ellas en los relojes comunes por el argumento de [empalme §3](../forma/empalme.md). Al intercambiar los segmentos entre los dos encuentros se obtiene igualdad de las trayectorias inferiores en el intervalo medio. El desempate inferior da el menor segmento entre esos extremos, como en [el tomo I, empalme §7](../empalme.md). Así las dos trayectorias de cada sistema, comparadas destino a destino con las del otro, coinciden en las fechas de $D_m$ por traslación. Una separación en ese intervalo se reconoce por las posiciones justo antes y después de la marca. No se requiere el punto común auxiliar de la losa media después del reemplazo, ni que la nueva separación siga en $D_k$.

## 3. Duración del intento fallido

Partimos de dos datos admisibles a índice $j\ge j_2$. El intento explora transiciones de las dos listas hasta fracasar o llegar a $j_1$ sin fallo. Exigimos $n$ suficientemente grande para que $j_2-j_1>k$. Sea $L$ la cantidad de niveles consumidos por el intento. Con $k$ fijo suficientemente grande hay $\lambda>0$ fijo tal que, dada la historia al iniciar el intento,
$$
              \mathbb E[e^{\lambda L}\mathbf1_{\rm fracaso}
                                \mid\text{historia}]\le1-p_*/4 .
 \tag{CostoReinicio}
$$
Describimos los sorteos y probamos la desigualdad.

**El primer paso.** Tomamos la submedida del acoplamiento ordinario de los dos rellenos en el suceso de empalme, guardando el testigo como auxiliar. Se proyecta en cada margen a la descendiente de la separación a profundidad $k$ y a su exterior. Esta submedida de masa al menos $p_*$ tiene cada proyección dominada por la transición verdadera de profundidad $k$. En efecto, al proyectar la ley ordinaria restringida a separación en la madre se obtiene esa transición multiplicada por $p_C\le1$. Se completa la submedida por el producto normalizado de las dos diferencias de medidas, declarando fracaso de longitud $k$ en el complemento. En el éxito sólo se usa el testigo para justificar las propiedades de §2. A partir de este paso cada nueva transición marginal se sortea con su ley verdadera dado su propio dato, también condicionalmente en toda la historia conjunta hasta antes de ese sorteo, incluidos los auxiliares.

**Continuación.** Supongamos que el intento sigue a profundidad $m\ge k$, $j-m>j_1$. Escribimos $D=D_m$. Las condiciones de §2 hasta $m-1$ se conservan. En el interior de la celda actual identificada, sean $\Pi$ la ley de Poisson sobre $U_D$ y $A_i$ el evento de separación en $D$ para la lista $i=1,2$ con su exterior correspondiente. Las leyes a proyectar para el paso siguiente son $\Pi(\cdot\mid A_i)$, pues cada $p_D^{(i)}>0$ casi seguramente en su propia lista. Sea $H$ el test de §2 en $J_D$ y $\varepsilon_i=\Pi(H^c\mid A_i)$. El test es común porque en su losa temporal y su radio el exterior ya es el mismo. Por (Estables) los eventos $A_i\cap H$ coinciden y en ellos coinciden las separaciones. Retenemos la submedida común de masa
$$
                  \Pi(A_1\cap H)/\max(p_D^{(1)},p_D^{(2)})
                      =1-\max(\varepsilon_1,\varepsilon_2).
$$
Se usa el relleno idéntico en esta porción y se completan los restos por producto normalizado. Proyectamos al nuevo dato en cada lista. Se declara fracaso si se usó el complemento o si algún test de las dos componentes de $J_D\setminus J_{D_{m+1}}$ falló en la parte común. En otro caso se conserva exactamente la condición de §2 para $m+1$. La condición $H$ usada al elegir la porción común **se olvida** al pasar al siguiente dato. El interior que se rellenará luego sólo queda condicionado por la separación en la nueva celda, cada vez con su propia ley. Todo sorteo puede realizarse con núcleos medibles por integración en espacios de configuraciones de Poisson y normalización de medidas finitas en los conjuntos de masa positiva.

**Control desde la madre inicial.** La probabilidad de fracaso en el paso de $m$ a $m+1$, dada la historia al comienzo del intento, es a lo sumo
$$
                               C_h p_*^{-1} 2^{-hm},\qquad h>0 .
 \tag{FalloTardio}
$$
Para verlo, la subley de cada uno de los datos de profundidad $m$ restringida a los intentos que siguen activos está dominada por la transición verdadera desde la madre inicial. La afirmación vale para el paso largo por construcción y sigue por composición de las transiciones verdaderas, pues en cada historia sólo se pierde masa al restringir al éxito. Al integrar $\varepsilon_i$ bajo esa transición se obtiene la probabilidad, en la ley ordinaria dada la separación en la madre, de fallo del test de $J_D$ en la descendiente de profundidad $m$ de la separación. Se acota por (Piezas) dividido por $p_C\ge p_*$. Para las dos componentes se usa la misma dominación después del paso a $m+1$, pues el evento se lee ya en el dato de ese nivel, fijado el índice inicial. El ancestro a profundidad $m$ se deduce de ese dato. Esto prueba (FalloTardio). No se aplica (Piezas) bajo un condicionamiento arbitrario en los relojes ya revelados.

Tomando por ejemplo $h=2$, la parte del fracaso posterior al primer paso cuesta en probabilidad $\le p_*/2$ eligiendo $k$ grande. El primer fracaso cuesta $\le1-p_*$. Como $k$ está fijo y la otra cota es geométrica desde $k$, se puede elegir $\lambda>0$ suficientemente pequeño para (CostoReinicio), uniformemente en el nivel terminal.

## 4. Comparación en la última celda

Tomamos los dos datos iniciales de índice $j_0$ independientes con sus leyes ordinarias, fijado el desplazamiento de la partición. Mientras el índice sea $\ge j_2$, si los dos datos son admisibles se realiza el intento de §3 y se reinicia en caso de fracaso con los dos datos alcanzados. Si alguno no es admisible se baja un paso con transiciones independientes. Si se supera el límite de inicio de intentos sin éxito se completan las listas hasta $j_1$ con transiciones verdaderas. Para cada lista la ley del dato final dada la pareja inicial sigue siendo la transición desde su propio dato inicial. En efecto para cualquier función acotada de su dato final, la media condicional calculada desde su dato actual bajo la ley verdadera es una martingala en los pasos conjuntos. Cada paso, largo o corto, preserva la media **antes** de revelar su indicador y testigos. El número de pasos está acotado. Como el último dato determina los anteriores, esto da también la ley verdadera de cada lista.

Con probabilidad al menos $1-C n^{-\kappa}$ se llega a $j_1$ por un intento que no fracasó y empezó a índice $\ge j_2$. Para probarlo usamos la frecuencia de §1 con $\eta<1/200$. Fuera de un evento de probabilidad $C n^{-\kappa_\eta}$ se saltan a lo sumo $2\eta N$ índices por inadmisibilidad. En ausencia de éxito la suma de las longitudes de los intentos fallidos debe ser entonces $\ge j_0-j_2-2\eta N\ge d N$. El producto de los factores $e^{\lambda L}\mathbf1_{\rm fracaso}$ sobre los intentos tiene esperanza a lo sumo uno. Basta aplicar (CostoReinicio), contando cada intento como un paso, y completar con factores uno en los restantes pasos hasta $j_0-j_1+1$. Se obtiene el costo $e^{-d\lambda N}$ sin condicionar en la frecuencia futura.

En conclusión, llamando $D$ a la celda final de cada lista, con error de probabilidad $\le C n^{-\kappa}$ hay una madre de cada una, en un mismo nivel $j\ge j_2$, con los datos finales identificados en la región de §2. Para **todo** relleno común que satisfaga el test del intervalo $J_D$ en las unidades de esas madres valen las tres afirmaciones de (Estables), con
$$
              q_m=2^{-(j-j_1)}\le C n^{-1/12}.
 \tag{Reinicio}
$$
En la afirmación final no se exige haber conservado el interior original del testigo. La probabilidad del fallo del test en un nuevo relleno arbitrariamente condicionado podría ser grande. Se controlará integrando de nuevo con las leyes verdaderas.
