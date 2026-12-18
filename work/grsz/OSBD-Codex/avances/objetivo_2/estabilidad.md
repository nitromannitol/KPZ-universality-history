# Estabilidad en un corte para trayectorias que continúan

**Régimen.** Suponemos (CU) con $\rho$ en un compacto interior $K$. Valen $c=v'(\rho)$, $v=v(\rho)$, $R=T^{2/3}$ y $B=T^{1/3}$. Se mide el espacio en la coordenada $x-ct$ en tiempo físico, con una traslación fija común a voluntad. La ley es la de una losa fresca de duración $T$. La entrada puede ser determinista o se puede condicionar en datos exteriores independientes. No se requiere estacionariedad en esta nota.

Admitimos las dos orientaciones de lectura de la losa, hacia adelante y hacia atrás. En la segunda, la entrada es un premio terminal y se optimiza desde cada sitio en un corte anterior hacia esa entrada. La coordenada transversal sigue referida al tiempo físico y se usan las mismas palabras, leídas en orden inverso. En ambas orientaciones el máximo del peso centrado entre dos extremos es $H+\rho(x_{\rm tarde}-x_{\rm temprano})-v(t_{\rm tarde}-t_{\rm temprano})$, con $-\infty$ sin acceso. Para el peso de un camino se reemplaza $H$ por sus cobros efectivos. Se maximiza la suma del dato de entrada y el peso centrado. Todos los desempates toman la trayectoria inferior en el orden de filas a cada tiempo, incluidas ambas posiciones en una marca. Existe por mínimo y máximo como en [anticoncentración §1](anticoncentracion.md). La trayectoria elegida comparte el prefijo con la elegida hacia cada uno de sus puntos, en el sentido de la lectura. Esto usa el desempate consistente y vale en ambas orientaciones. No se intercambia la distribución de premios de una sola pareja con su reflejada.

## 1. Enunciados

En coordenadas transversales fijamos una entrada $f$ en cualquier conjunto no vacío de sitios de $[-D R,D R]$, con precios reales arbitrarios. Los demás se prohíben. Se consideran los óptimos elegidos desde ella hacia **todos** los sitios en $[-D R,D R]$ del corte de salida a duración $T$ que tengan acceso. Sea $p_z(f)$ su posición en el corte de duración $\theta T$ desde la entrada, $0<\theta<1$. Para otra entrada $g$ del mismo tipo y un sitio $w$ de ese corte, sea $q_w(g)$ la posición del elegido desde $g$ hacia $w$ a duración $\theta' T$ desde la entrada, $0<\theta'<\theta$. Aquí $D$ y las fracciones son constantes. Usamos los mismos relojes para ambas entradas.

Entonces, con límites uniformes en $f,g,\rho$ y en la traslación,
$$
 \boxed{\displaystyle
 \lim_{r\downarrow0}\limsup_{T\to\infty}
 \mathbb P\{\exists z,\ w,w':\
   |w-p_z(f)|,\ |w'-p_z(f)|\le rR,\quad q_w(g)\ne q_{w'}(g)\}=0 .}
 \tag{Estabilidad}
$$
La falta de acceso en alguna de las dos consultas a $g$ se considera fallo. El evento sólo usa $z$ en la ventana de salida. En particular se puede usar $f=g$. Valen las afirmaciones si las dos fracciones y sus separaciones de cero, de uno y entre sí varían en compactos admisibles. Con lectura hacia atrás se aplica, por ejemplo, a dos listas de precios futuros.

Usaremos también la siguiente propiedad sin la segunda entrada. Para $0<\alpha<\beta<1$, $A$ fijo, es posible excluir, con probabilidad de fallo que tiende a cero en el mismo orden, la existencia de uno de los óptimos elegidos y de un camino en el tramo $[\alpha T,\beta T]$ que

1. permanezca estrictamente de un lado del óptimo todo el tramo a distancia a lo sumo $rR$,
2. tenga premio centrado al menos $-A B$ en ese tramo.

Se designa esta exclusión por (SinParCercano). El otro camino no necesita optimizar. Basta la disyunción en posiciones durante el tramo, incluyendo antes y después de cada marca.

## 2. Estimaciones uniformes para una entrada

Restamos el máximo a los precios de entrada. Elegimos un sitio que lo logra. Por [G] §14.1 (Todos), (CeldaUna) y acceso, las parejas desde ese sitio a la ventana de destinos dan simultáneamente valores centrados $\ge -L B$ salvo probabilidad $C_{D,p}L^{-p}+C_D(1+R)^2e^{-dT}$, $p$ arbitrario, $L\ge1$. Las mismas cotas de puente sirven con las dos ventanas intercambiadas y con ventanas compactas mayores. Para el valor absoluto simultáneo basta (Todos) para la parte inferior y (CeldaUna) en un número fijo de pares de celdas para la superior. El fallo de acceso se cuenta por separado.

Por comparación y los precios no positivos, los óptimos elegidos tienen premio centrado sin precios al menos $-L B$. El (ModuloCamino) de [anticoncentración §5](anticoncentracion.md) da confinamiento en radio $C_D L R$ y módulo común para esos óptimos, salvo errores del mismo tipo. También tienen premios centrados $\ge-C_D L B$ en cada uno de un número fijo de subintervalos prefijados que dejan trozos complementarios de longitud positiva comparable a $T$, o de longitud cero. En efecto en los complementos se usa (CeldaUna) en $O_D((1+L)^2)$ pares de celdas para las puntas en el tubo y una cota superior de orden $L B$. Se aumenta $C_D$ si hace falta. El módulo y los premios se usan en las dos orientaciones con extremos en compactos, de modo que el extremo en tiempo físico inicial también está en una ventana determinista.

En particular el número $N$ de posiciones diferentes en el corte de duración $\beta T$ sobre la lista al tiempo de salida tiene
$$
                       \sup_{f,T\ge1}\mathbb E N^p\le C_{K,D,\beta,p}
                       \qquad (p<\infty).
 \tag{Ramas}
$$
Se toma un destino por posición y se observan desde ese corte hasta la salida. En ese tramo son ordenados y disjuntos en posiciones por la propiedad de los prefijos. No comparten cobros, pues la marca cobrada prescribe el mismo sitio justo después de ella en tiempo físico. Con $L=k^{1/4}$, si $N\ge k$, fuera de los fallos anteriores se da (Paquete) de [coalescencia §§2–3](coalescencia.md) para $k$ rutas de duración $(1-\beta)T$ con ambos parámetros $O_{D,\beta}(k^{1/4})$. Como $k\le C_D(1+R)$, para $k$ grande se pueden tomar $\lceil k^{1/2}\rceil$ pasos. La cota rápida de (Paquete) y los fallos a orden arbitrario bastan. Que la prueba de (Paquete) enumere los itinerarios en tiempo físico creciente no exige que el árbol haya sido elegido en esa dirección.

## 3. Condicionar en el primer destino con un antepasado dado

Fijemos una trayectoria elegida hacia un destino $z$, especificando su punto inicial y la lista de todas las marcas cobradas con los pasos de avance o permanencia, en tiempo físico. Una trayectoria óptima cobra todas las marcas verticales disponibles. En Mecke multivariado la lista especificada $\pi$ se reinserta en un Poisson de fondo. Se puede confinar el cálculo a un número finito de filas entre las dos ventanas extremas, pues el movimiento físico es a la derecha. Para una prueba adicional en un lateral ampliamos el rango o tomamos el resto del Poisson independiente. Las reglas siguientes son para cada lista admisible prefijada, también si es vacía.

La condición de que se elija exactamente $\pi$ es decreciente en el fondo. Una trayectoria factible con un certificado de marcas sigue siendo factible si se agregan otras, admitiendo omitir cobros verticales. Si la nueva configuración elige la lista especificada, antes también la elegía, pues no puede aparecer un competidor mejor o un empate con un camino más bajo al quitar marcas del fondo. En el mismo sitio de $\pi$ se exige ausencia de marcas de fondo que permitieran un cobro vertical adicional. El uso de listas completas hace único el certificado elegido.


Imponemos además que $z$ sea el **primer** destino de la lista con la posición de $\pi$ a duración $\beta T$. Una vez elegida $\pi$, la verificación de esta condición sólo necesita las marcas de la lista y las de fondo estrictamente a la izquierda de $\pi$. En efecto para destinos menores, los caminos elegidos están débilmente a su izquierda. Esto se sigue por mínimo y máximo, que intercambian los precios iniciales sin alterar su suma. Se puede calcular ese árbol restringiendo a caminos $\le\pi$, pues incluye al elegido para cada uno. Ninguna marca de fondo a la derecha puede ser cobrada por un camino así, ya que en el instante físico posterior el sitio de esa marca está a la derecha, y la posición de $\pi$ no cambia allí. En ausencia de camino el destino se omite. La condición de ser el último se comprueba simétricamente con las marcas a la derecha.

Fijamos por tanto el fondo a la izquierda y sobre la trayectoria y conservamos fresco el sector estrictamente derecho, definido por la lista antes de observar el fondo. Para la condición de elección y primer destino basta la condición decreciente y el indicador de la comprobación ya fijada. Por Harris el costo de imponer a la vez una prueba creciente del sector derecho se acota por el de la elección con primer destino multiplicado por su probabilidad fresca. Si la prueba exige sólo un camino estrictamente a la derecha en el tramo, sin cobrar marcas de la lista, se puede mayorizar la probabilidad fresca por la de un Poisson ordinario sin la lista en todo el tramo. La misma cuenta sirve al otro lado con el último destino. No se supone que toda la condición adicional sea decreciente en el conjunto de los relojes.

**Prueba de (SinParCercano).** Cualquier testigo a la derecha también lo es para el primer destino de su clase de posición en $\beta T$, porque comparte el mismo prefijo hasta ese corte. Para una lista fija dividimos el tramo en $m$ partes iguales de duración $s$. En cada corte, la posición del rival está en un intervalo prescrito de largo $\le2rR+2$ alrededor de la lista. Por (PasoNegativo), si $r$ es suficientemente chico según $m$ y después $T$ suficientemente grande, el costo fresco de una trayectoria así de premio al menos $-AB$ es a lo sumo
$$
            \exp\{\lambda A(m/(\beta-\alpha))^{1/3}-\kappa m\}.
$$
Sólo se acotan los máximos de cada paso entre los intervalos y se usa independencia. La existencia de tal trayectoria en el sector con la restricción de permanencia es creciente. Al reintegrar las listas, la suma de costos de elección con primer destino es $\mathbb E N$, acotada por (Ramas). Se cuenta el otro lado con el último destino. Hacer crecer $m$ prueba la afirmación en el orden de límites fijado. Incluso el fallo es $\le C e^{-d r^{-3/2}}$. Si $rR<1$ no hay rival estrictamente separado en ese radio. De lo contrario se toma
$m=\lfloor(\beta-\alpha)(\delta_0/(4r))^{3/2}\rfloor$ con $\delta_0$ de (PasoNegativo) reducida para que $\delta_0\le4s_0^{-2/3}$. Así $s\ge s_0$ y $2rR+2\le\delta_0 R_s$. La pérdida positiva del exponente es $O(m^{1/3})$.

## 4. Separar un rival de otros dos

Tomemos $f,g$ y los cortes de §1. Para cada $\epsilon>0$ se puede elegir un compacto transversal y una cota $L$ tales que, salvo probabilidad $\epsilon$ para $T$ suficientemente grande, se cumplen los hechos siguientes.

* Todas las posiciones $p_z(f)$ y sus vecindarios de radio $R$ entran en una ventana compacta $C_1$ en unidades de $R$. Todos los sitios de esa ventana se consultan en $g$ al tiempo $\theta T$. Tienen acceso. Los caminos elegidos de ambas listas permanecen en un compacto $C_2$ y tienen módulo (ModuloCamino) con constante $L$ y premios sin precios $\ge-L B$ en sus respectivas duraciones. También se puede pedir esa cota en cualquier número fijo de trozos comparables especificados de antemano, cambiando $L$. Es §2, eligiendo primero $C_1$ y luego las otras constantes.
* En un subintervalo fijo $[aT,bT]$ con $\theta'<a<b<\theta$ los dos caminos hacia $w,w'$ con $q_w(g)\ne q_{w'}(g)$ tienen separación mayor que $dR$ en algún punto, con $d>0$ suficientemente chico. En efecto son disjuntos allí por el prefijo elegido, así que se aplica (SinParCercano) **para $g$** con ventana final $C_1$ y duración total $\theta T$. Se permite otro error $\epsilon$.

Por el módulo, en una de una cantidad fija de losas dentro de $(\theta',\theta)$, de una longitud $\zeta T$ suficientemente pequeña pero fija, se puede aislar uno de los dos caminos de $g$ tanto del otro como del camino de $f$ que pasa por $y=p_z(f)$. Precisamente se usan intervalos espaciales en la coordenada transversal de radio $dR/10$ centrados en puntos de malla de paso a lo sumo $dR/100$ en $C_2$. En el momento de separación uno de los dos caminos está a distancia $\ge dR/2$ de la referencia. Durante la losa elegida la variación transversal de cada uno es menor que $dR/100$ al tomar $\zeta$ chica. Se usa una malla de tiempos de paso $\zeta T$, con una losa que toca ese momento, dejando margen fijo hasta los bordes del intervalo mayor. Así el camino aislado queda en el tercio central de una franja mientras que los otros dos la evitan. Se trabaja con ambas posiciones en los saltos. Todas las listas de tiempos y centros son deterministas.

Para tal franja, llamamos $M_1(y)$ al valor máximo desde $g$ hacia $y$ con permanencia en la franja durante esa losa y $M_0(y)$ al máximo evitándola durante la losa. Si el camino de referencia pasa por $y$ y la evita, se tiene una lista de posibilidades para $y$ que se puede obtener **sólo con el exterior**. Se eligen por el mismo desempate los óptimos desde $f$ a la salida con la restricción de evitar la franja, se conservan los que en el tramo desde $\theta T$ a la salida permanecen en $C_2$ y tienen premio centrado al menos $-L'B$, y se enumeran sus posiciones distintas en $\theta T$. Aquí $L'$ se puede elegir al principio para que pasen todos los óptimos no restringidos en el éxito anterior. El árbol restringido comparte prefijos, incluso si hay más de una componente admisible. Por (Paquete) aplicado al tramo posterior, el número de posiciones a enumerar tiene esperanza acotada uniformemente. En efecto se aplica la misma cuenta del §2, ahora con parámetros fijos en lugar de $O(k^{1/4})$. No se requiere cota de la probabilidad de acceso al problema restringido. El óptimo considerado en el suceso original sigue elegido al restringirlo, así que su $y$ figura ahí.


## 5. La comparación en una franja fija

Fijemos un corte entre el fin de la losa de aislamiento y $\theta T$ con margen positivo a ambos lados. En el tramo de ese corte hasta $\theta T$, por acceso y el módulo espacial del campo de premios de [G] §§14.1–14.3, para toda $\delta>0$, salvo error que se hace menor que $\epsilon$ al tomar $r$ suficientemente chico y después $T$ grande, se puede reemplazar cualquiera de los extremos $w,w'$ por $y$ al costo de $\delta B$, si distan a lo sumo $rR$ de $y$. Esto vale para los sitios del corte auxiliar en $C_2$, simultáneamente en los pares. Se usa el módulo del premio centrado al variar la coordenada final en el sentido de la lectura, que puede ser la inicial en tiempo físico. Se impone también el acceso y el módulo en las parejas entre los sitios de entrada $g$ y $C_1$ para el tramo completo, lo que da una diferencia $\le\delta B$ entre los valores sin restricción a $y$ y a $w,w'$. El número de franjas a probar se fijó antes de elegir $\delta,r$.

En consecuencia en el evento a descartar, para algún $y$ enumerado, $M_0(y)$ es finito, $M_1(y)\le M_0(y)+2\delta B$ y hay un testigo del primer tipo, en el tercio central de la franja, con valor al menos $M_0(y)-2\delta B$. En efecto se prolonga de nuevo cada uno de los dos prefijos de $g$ desde el corte auxiliar hasta $y$. El valor irrestricto a $y$ es un mayorante común. No se necesita que el testigo alcance $M_1$.

Usamos la sustitución de [anticoncentración §§2–3,6](anticoncentracion.md) dentro de la franja. Detallamos las condiciones para no condicionar erróneamente en los buenos eventos. A las trayectorias originales aisladas se les pide un premio efectivo centrado $\ge-L'' B$ en la losa de aislamiento, salvo otro fallo $\epsilon$ aumentando $L''$ tras fijar las losas. Se obtiene por §2 para todas las posibilidades. Ponemos
$$
 m=\left\lfloor\frac{\zeta T}{s_2(1+4\delta B)^3}\right\rfloor,\qquad
 s=\zeta T/m .
$$
Aquí $s_2$ es fijo suficientemente grande para tener $B_s>4\delta B$ y usar (Moderado). Para $\delta$ pequeño y luego $T$ grande, $m$ es comparable a $\zeta\delta^{-3}$ y $mB_s\ge L'' B$. Por (Itinerario) salvo probabilidad $C e^{-k m}$, todos esos testigos tienen al menos $m/2$ pasos con desplazamiento de índices acotado y **premio efectivo** $\le J B_s$. La cantidad de índices iniciales en la unión es $O_{C_2,\zeta}(1+m^{2/3})$. La lectura en tiempo físico es válida en las dos orientaciones. Las prolongaciones no cambian los pasos de esa losa.

Ahora se revela el exterior. Para cada $y$ enumerado y con $M_0(y)$ ya fijo, se ensaya únicamente la condición sobre $M_1$, el testigo en el tercio central y los pasos efectivos moderados. Las cajas que se pueden utilizar están en la franja para $\delta$ chico. Hay $O_{d,\zeta}(m^{5/3})$ de ellas. Con parámetro de sustitución $1/m$ la distancia de variación es $\le C_{d,\zeta}m^{-1/6}$. Cuando se cumple la prueba, con probabilidad condicional al menos $p>0$ se eleva el valor de ese testigo en más de $4\delta B$ conservando la restricción, de modo que $M_1$ cruza $M_0(y)+2\delta B$. Como $M_1$ nunca baja, el costo condicional de la prueba es $\le C_{d,\zeta}m^{-1/6}/p$. No se condicionó en la validez de ningún módulo, premio o control de itinerario no observable en esta prueba.

Se multiplica por la cota de la esperanza del número de posiciones enumeradas y se suma sobre las franjas. Después de fijar $\epsilon$ y la geometría, se elige $\delta$ suficientemente pequeño y luego $r$ suficientemente pequeño. El error total se puede hacer arbitrariamente chico. Esto concluye (Estabilidad).

