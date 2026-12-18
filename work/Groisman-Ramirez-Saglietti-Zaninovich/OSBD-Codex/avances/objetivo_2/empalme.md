# Dos exteriores y una zona común de separación

**Hipótesis y escala.** Rige (CU) en un intervalo abierto y usamos una misma pendiente $\rho$ en un compacto interior. Dos experimentos de equilibrio ordinario pueden tener distintos destinos y tamaños. Usamos las unidades y las celdas $C$ de [datos exteriores](datos_exteriores.md) en un mismo índice $j$. En cada uno se fijan los relojes exteriores a $U_C=\{|s|\le2,\ |x|\le W\}$ y se pide un relleno con los relojes de tasa uno en $U_C$. Los valores de las alturas y premios de caminos en la prueba geométrica están centrados y divididos por $B$. Los de $I,B_{ab}$ al final se calculan en unidades originales, con el convenio de [contactos](contactos.md).

## 1. Afirmación de empalme

Para una tolerancia de frecuencia $\eta>0$ fija se pueden escoger los parámetros de [datos exteriores](datos_exteriores.md), $W$ fijo y una constante $p_*>0$ de modo que valga lo siguiente para todo $S$ suficientemente grande. A las celdas cuyo corte superior es anterior al presente se les pone una condición de su **exterior**, con la frecuencia requerida en esa nota. Dados dos exteriores que pasen la condición, se pueden acoplar los rellenos ordinarios con estas propiedades.

1. Los relojes de las cajas se identifican por la traslación de los centros en una sublosa que incluye un intervalo medio $[s_-,s_+]$ de longitud fija pequeña. Se trata de una traslación entera de filas. En la sublosa las dos versiones usan el mismo Poisson en todo $|x|\le W$. En el resto se toman independientes.
2. Con probabilidad $\ge p_*$ hay una separación elegida en cada ambiente y los dos puntos de separación son iguales en las coordenadas trasladadas. Sus tiempos distan de los dos extremos $s_-,s_+$ al menos una constante $\beta>0$ y sus posiciones cumplen $|x|\le w_*/4$. Se usa la fila del camino izquierdo en la separación.
3. En el mismo éxito vale una propiedad estable. Si una celda descendiente de razón temporal $q$ suficientemente chica contiene ese punto de separación, se pueden reemplazar los relojes de su caja (de radio $W q^{2/3}$ y duración $4q$ en estas unidades) por otros cualesquiera comunes a ambas versiones. Exigimos una condición de regularidad en la losa temporal de la hija, descrita en §2, que se lee sólo en $|x|\le2$ en la caja madre. Con esta condición se obtiene simultáneamente para todos los ensayos en la celda hija
$$
           I^{(1)}=I^{(2)},\qquad B_{ab}^{(1)}=B_{a'b'}^{(2)}.
 \tag{Coincidencia}
$$
Se sobreentienden las parejas respectivas en $I$, y se excluyen tiempos de relojes ordinarios en cada ensayo, de medida de Lebesgue cero. El éxito previo no necesita la condición de regularidad de la hija. Las afirmaciones sobre reemplazos se entienden en configuraciones localmente finitas con la evolución definida y sin simultaneidades no prescritas. Se excluyen marcas de los reemplazos en los dos cortes exactos de su losa temporal, una condición de probabilidad uno simultánea en todos los rellenos frescos consultados. En la afirmación se requiere $q S$ suficientemente grande y $S^{-1/3}\le q^{1/4}$ como en §2.

La igualdad para cada ensayo no exige un único sitio que todos los caminos casi óptimos deban atravesar. Se intercambiarán segmentos entre ganadores de dos problemas distintos en dos encuentros, uno a cada lado del ensayo.

## 2. Una sustitución en la losa media

Describimos primero los cálculos de estabilidad que se usarán. La losa media tiene longitud $2a$, $0<a<1/20$, $s_\pm=s_0\pm a$ con $|s_0|<1/8$. En la caja original se dispone en la losa media de (FondoCaja) y (Enlace) con constante fija $L$, en todos los subintervalos. En la losa temporal de la hija, que queda a distancia $\ge\beta/2$ de ambos extremos, imponemos en los relojes **después** de la sustitución la prueba siguiente.

* Cada trayectoria de cualquier subintervalo de esa losa que permanezca en $|x|\le2$ tiene premio centrado
$$
               U\le q^{1/8}-k_1 q^{-1/3}D',
 \tag{HijaSup}
$$
con $D'$ su oscilación espacial en unidades de la madre y $k_1>0$ suficientemente pequeño fijo.
* Para cada sitio de salida de la losa en $|x|\le1/2$ hay un camino a ese sitio en la losa de la hija, contenido en $|x|\le2$, de premio $\ge-q^{1/8}$ y oscilación $\le q^{1/4}$. Llamamos (HijaInf) a este requisito.

Se supondrá $q S$ grande, $S^{-1/3}\le q^{1/4}$ y $W q^{2/3}$ pequeño. Se usarán razones subpolinómicas en la escala grande. Los dos ambientes dan la misma prueba porque el exterior de la hija dentro de la zona consultada era común.

**Control de todas las posiciones.** En las trayectorias de la losa de la hija admitimos también ninguna, una o las dos inserciones de un ensayo, en cualquiera de los órdenes. Se obtiene en la losa completa
$$
      U\le o_q(1)(1+|x|)^\xi-k_2 q^{-1/3}D'
 \tag{HijaTotal}
$$
para cualquiera de las dos puntas $x$. Las constantes de los errores son uniformes en la celda, siendo $L,W$ fijos. En efecto la región alterada queda en $|x|\le 1/2$ pues el punto de separación está en $|x|\le w_*/4\le1/4$. En ausencia de inserciones se parte el recorrido en tramos interiores a $|x|\le2$ y tramos que evitan $|x|\le1/2$. Se comienza con el interior si se está en $|x|\le1$, cambiando al exterior al alcanzar distancia $3/2$ del cero. Desde el exterior se cambia al interior al alcanzar distancia uno. Salvo los dos tramos de borde, cada tramo consume al menos $1/3$ de oscilación, por el tamaño de los saltos para $S$ grande. Se puede asignar el salto de cruce al tramo anterior. Para coincidencias con tiempos de cruce sin salto se parte en ese instante. El número de tramos es finito en el recorrido considerado. En el exterior vale (FondoCaja) original, con error $\le C L q^{1/4}(1+|x'|)^\xi$ y penalización $\ge k' q^{-1/3}$ por unidad de oscilación. En un tramo exterior de la partición con algún cambio de tipo, la punta de cambio $x'$ es acotada. En el interior se usa (HijaSup). Sumando, salvo los bordes, se absorben los errores con la mitad de la penalización y queda ésta para la oscilación total. Si sólo hay un tramo exterior se usa directamente la punta elegida en (FondoCaja). Para las inserciones se parte además en los tiempos anterior y posterior a ellas, admitiendo la opción de ignorarlas. Los nuevos bordes están en el compacto si se usa la marca y el aporte en premio y penalización es $O_K(B^{-1}+q^{-1/3}/R)$. Por tanto el mismo cálculo da (HijaTotal) con o sin inserciones.

Al sumar (FondoCaja) antes y después de la losa de la hija con (HijaTotal), se obtiene en la losa media
$$
        U\le C_L a^{1/4}(1+|x|)^\xi-k_3 a^{-1/3}D'
 \tag{MediaSup}
$$
para $q$ suficientemente chico según $a,L$ y $S$ grande. Se acota cada posición intermedia por $|x|+D'$ y se absorbe el término en $(D')^\xi$ con la mitad de la penalización. La misma cota sin cambios vale en la losa original.


**Preservación del valor en el medio.** Se toma $a$ suficientemente chico según $L,w_*$. Nos restringimos ahora a puntas de la losa media de coordenadas $|x|,|y|\le 2a^{2/3}$. Suponemos que los máximos originales para todas esas parejas son al menos $0$. Por (MediaSup), en todas las versiones del cálculo, incluso las de prueba, un camino de valor $\ge-1$ entre esas puntas permanece en $|x|<w_*/4$ reduciendo $a$ si hace falta. Esto usa $w_*>0$ fijo antes de elegir $a$.

En la losa media se completa el Poisson compartido con uno auxiliar, también común, fuera de $|x|\le W$. Se supone que para los pares anteriores la realización auxiliar da los mismos máximos que las originales, con óptimos interiores. Se pide además el módulo espacial del campo auxiliar sobre los tramos de longitud $\ge\beta/2$ de la losa, en compactos de ambas puntas que incluyen $[-1,1]$, y que todos los óptimos de esos tramos en ese compacto queden en $|x|<W$. Bastará una cota de módulo $\varepsilon_0$ a un radio suficientemente pequeño, para cualquier $\varepsilon_0$ fijo elegido más adelante. Entonces para $q$ suficientemente chico según ese radio
$$
                 |H_{\rm nuevo}-H_{\rm original}|\le 3\varepsilon_0
 \tag{Media}
$$
para los máximos centrados y normalizados en esas parejas.

Para el minorante fijamos un óptimo original y su punto en el corte superior de la losa de la hija. Usamos (HijaInf) para llegar a él. Su origen inferior se aparta $o_q(1)$ del punto correspondiente del óptimo original. En efecto la oscilación de éste en la losa hija es $O_L(q^{1/3})$. Su premio allí está acotado por abajo por una constante negativa porque los dos complementos se acotan por arriba por (FondoCaja) en el compacto y el total es no negativo. Se aplica (FondoCaja) a la losa hija. El premio original allí es también a lo sumo $O_L(q^{1/4})$. En el prefijo se usa el módulo del campo auxiliar para llegar al nuevo sitio de corte, conservando el sufijo. Las inserciones no reducen el premio. Se obtiene pérdida a lo sumo $\varepsilon_0+o_q(1)$.

Para el mayorante se parte de un ganador nuevo, de valor $\ge-1$ por el minorante. Su premio en la losa de la hija está acotado por abajo por una constante por la misma comparación con los complementos. Por (HijaTotal) su oscilación allí es $O(q^{1/3})$ y su premio es $\le o_q(1)$. Se conserva el punto de corte superior y se llega a él en el ambiente original por (Enlace) de la madre, con pérdida $O_L(q^{1/4})$ y oscilación $o_q(1)$. El nuevo sitio de inicio de ese enlace se une como antes mediante el campo auxiliar, pues el prefijo del ganador nuevo circula en la zona común. Los óptimos auxiliares de comparación son realizables en ambos ambientes. Esto prueba (Media). No se pide un mínimo punto a punto entre sitios arbitrariamente próximos en la duración $4q$.

## 3. Fechas y posiciones

Usamos los requisitos de [datos exteriores](datos_exteriores.md). Se empieza por $D,d$ para (Puertos), tomando $d<1$ y después $\lambda<d/1000$ y el radio $\zeta$ de esa nota. En cada exterior se elige la primera pareja admisible $p<q'$ en la malla de puertos. Reservamos $q$ para la razón de la hija. Todos los tamaños y probabilidades a continuación son uniformes sobre los exteriores admisibles.

En la losa media queremos un sitio común en el tercio temporal central para los óptimos originales entre todos los pares de §2. Por (PuntoComun) de [coalescencia §5](coalescencia.md) con radio en unidades propias fijo, hay probabilidad $\ge p_c>0$ de ello y de que todos los premios máximos sean positivos en el ambiente auxiliar. Por ejemplo se puede tomar el parámetro de altura uno en ese lema. Este $p_c$ es independiente de $a$, aumentando después el umbral de $S$. Elegimos el costo de fallo de (FondoCaja) en cada exterior menor que $p_c/100$ y con ello fijamos $L$. Podemos por tanto fijar $a$ como en §2 y $a<1/20$. Exigimos (FondoCaja) también para el ambiente auxiliar en la losa media, con probabilidad de fallo $<p_c/100$, aumentando previamente $L$ si hace falta. Basta [coronas §1](coronas.md) en una losa ampliada de duración comparable a $S$, extendiendo con relojes auxiliares. De este modo, en el evento solicitado de (PuntoComun), los ganadores auxiliares cercanos no salen de $|x|<w_*/4$. Los originales en ambos ambientes alcanzan al menos ese premio y tampoco salen, de modo que valen la igualdad de máximos y la conclusión sobre los óptimos, con las mismas opciones de camino.

Usamos las siguientes losas breves, todas de duración $\sigma$ en unidades de la madre.

* Una losa con un solo centro $0$, que termina en $s_-=s_0-a$.
* Una losa con dos centros $z^-_0=-a^{2/3}$ y $z^+_0=a^{2/3}$, que comienza en $s_+=s_0+a$.
* Una sucesión de $m$ losas de dos centros entre la anterior y el borde superior. La última empieza en $2-b$, donde $b>0$ será fijo pequeño. Las fechas de comienzo se interpolan linealmente entre $s_+$ y $2-b$ y los centros se interpolan también linealmente,
$$
    z^-_l=(1-l/m)z^-_0+(l/m)p,\qquad
    z^+_l=(1-l/m)z^+_0+(l/m)q',\quad 1\le l\le m .
$$
Las dos hileras están separadas por al menos $d_1=\min(2a^{2/3},d)>0$.

Damos el orden de elección de las constantes geométricas. En el último tramo hasta $s=2$, para cualquiera de los dos precios $P,Q$, desde un sitio en radio $r$ del último centro el máximo de premio más precio es el precio del centro con error $\le 3\lambda$. En efecto se impone $r<\zeta/4$. Para desplazamiento mayor que $\zeta/2$ el costo de (FondoCaja) domina la cota superior $D(1+|y|)^{3/4}$ del precio en el extremo libre y deja menos de $-D-1$, tomando $b$ pequeño. Para los menores se usa el módulo de los puertos y el mismo mayorante del premio con error $\le\lambda$. Para el minorante se usa (Enlace) desde el inicio prescrito con pérdida $\le\lambda$ y desplazamiento menor que $\zeta/2$. Se toma siempre $\sigma<b/2$. Llamamos $T^-=p,T^+=q'$ a esos puertos.


Entre las losas de dos centros la duración sin intervenir es comparable a $1/m$ al tomar $\sigma$ suficientemente chico. Si se pasa de una hilera a otra entre dos losas consecutivas, con puntas en los radios $r<d_1/20$, el desplazamiento es $\ge d_1/2$ para $m$ grande. (FondoCaja) impone en tal caso premio $\le-10-2A_0$, donde $A_0$ es una cota fija para los tramos inicial y medio de §4, independiente de $m$. Si se conserva la hilera, en cambio, el premio entre los sitios más próximos a los centros es de módulo $\le1$ en el evento de regularidad que usaremos. Para justificar este último requisito, completamos los relojes en esos tramos por Poisson auxiliar en $|x|>W$. A cada par de centros el desplazamiento transversal es $O_D(1/m)$ y por tanto $O_D(m^{-1/3})$ en unidades propias. Por (Todos), (CeldaUna) y acceso, para $\sigma$ suficientemente chico y $S$ grande, el fallo en la completación tiene probabilidad $O_{K,D,h}(m^{-h/3})$ para cada $h$ fijo. Se toman $h>6$ y $m$ suficientemente grande para que la suma de esos costos, incluso en las dos versiones, sea $<p_c/100$. Esta estimación no requiere una unión sobre los datos de la caja, porque los centros ya están fijados por el exterior y la completación tiene la ley ordinaria.

Se necesitan tres opciones de fechas como en [datos exteriores §4](datos_exteriores.md). Se eligen tres valores distintos de $s_0$ en $(-1/8,1/8)$ y tres de $b$ en un intervalo compacto de longitudes admisibles pequeñas. Los tiempos de los $m+2$ impulsos de cada opción, tomando por el momento $\sigma=0$, se pueden escoger sin coincidencias entre opciones, evitando una lista finita de rectas en $(s_0,b)$. Las estimaciones de $m$ se han elegido uniformes en esas ventanas. La distancia mínima entre fechas de opciones distintas es positiva y se conserva al menos su mitad para $\sigma$ pequeño. En cada par de exteriores que cumple los requisitos se escogerá una opción común, sin mirar los rellenos. Los tiempos centrales $s_\pm$ pueden depender así del par de exteriores.

## 4. Regularidad de los conectores

Llamamos conectores a los tramos entre las losas breves, y a los dos tramos de borde, incluyendo entre los conectores la losa media. Se completa primero con relojes ordinarios toda la caja en cada exterior, idénticos desde el comienzo de la losa de centro único hasta el fin de la primera de dos centros. Esta primera muestra es la de referencia de los conectores. Después se sustituirá dentro de la caja el contenido de cada losa breve por otro independiente, conservando la identidad entre los dos ambientes en las dos primeras. Las decisiones sobre los premios a pedir podrán usar la primera muestra completa. La segunda muestra es ordinaria, y el éxito será un evento en los sorteos, sin cambiar sus leyes.

Precisamos el uso de compactos y constantes. En el conector inicial de duración comparable a uno, maximizar desde $f$ hacia un compacto de salida $|x|\le1$ da un resultado acotado en módulo por una constante $A_0$ y basta un compacto prefijado para los sitios de entrada. Esto se sigue de (FondoCaja), (Enlace), la cota sublineal de $f$ y la penalización lineal. Sea $V$ el máximo al sitio de salida más próximo a cero. Usamos $A_0$ también para los valores en la losa media al unir desde el sitio más próximo a cero hasta los más próximos a $z^\pm_0$. Los denotamos $M^\pm$, los mismos en las dos cajas. Son no negativos por el evento de §3 y se acotan por arriba por (FondoCaja).

Para los dos extremos superiores de la losa media cercanos a $z^\pm_0$, tomaremos $r<a^{2/3}/10$. Cualquier pareja de óptimos con esos extremos distintos y puntas inferiores en la ventana de §2, en el ambiente original, está separada en las últimas $2\beta$ unidades de la losa media, con $\beta>0$ fijo, $\beta<a/10$. En efecto las puntas distan más de $a^{2/3}$. Las oscilaciones en los tramos finales de longitud $2\beta$ se acotan por $C_L(2\beta+S^{-1})^{1/3}$ usando (FondoCaja) y el costo en el complemento, pues el premio total es no negativo y el camino está en el compacto de §2. Se elige $\beta$ suficientemente chico.

Para todos los conectores salvo el último exigimos el módulo espacial simultáneo en sus puntas en los compactos indicados, a precisión $\varepsilon_0>0$ que puede fijarse tan chica como se quiera según $m,\lambda$. Ello permite tomar $r$ chico, de manera que variar cada punta alrededor de un centro en radio $r$ cambie el premio óptimo del conector en a lo sumo $\varepsilon_0$. En el conector inicial se aplica al máximo desde el compacto de sitios y en los intermedios entre hileras basta hacerlo en las conexiones de la misma hilera. Para la losa media pedimos además el módulo y el confinamiento de §2 para todos los tramos auxiliares de longitud $\ge\beta/2$ en esa losa, con precisión $\varepsilon_0$ a radio pequeño fijo.

Damos la justificación simultánea condicional en los exteriores. Completamos cada conector por un Poisson auxiliar como en §3, con la misma completación para la losa media en los dos ambientes. Los premios auxiliares en cada compacto de pares con longitud separada de cero tienen acceso y están ajustados en módulo y en valor absoluto por [G] §§14.1–14.2. Las estimaciones son uniformes en $\sigma$ suficientemente chico porque las longitudes de los conectores quedan en compactos admisibles. En las pruebas auxiliares para todos los tiempos se puede extender el campo de una losa con Poisson fresco en otros tiempos. Por (Trayecto) en la ley auxiliar, el minorante uniforme y las ventanas de las puntas, todos los óptimos auxiliares están en un compacto con probabilidad tan alta como se quiera. En la realización efectiva las conexiones no pueden mejorar saliéndose de un compacto suficientemente grande, por (FondoCaja) y el minorante auxiliar interior. Elegimos $W$ mayor que esos radios, que $D+4$ y que $4$. Se puede elegir $W$ antes de aplicar (FondoCaja) porque la constante $L$ de [datos exteriores §3](datos_exteriores.md) no depende de $W$. Por tanto los valores necesarios de los conectores coinciden con los auxiliares y se heredan sus módulos. Todas las exigencias adicionales de este párrafo se pueden hacer con costo total de fallo $<p_c/10$. No se exige un módulo de los precios de entrada $f$.

Así las exigencias de referencia de §§2–4 tienen probabilidad condicional conjunta $\ge p_c/2$ para la opción de fechas elegida al inicio, usando la unión de los fallos con el evento de paso común del §3. No hay afirmación condicional de probabilidad grande de (PuntoComun) dado un perfil. Se aplica el resultado a la completación auxiliar con ley ordinaria. El evento de referencia puede incluir restricciones a la muestra preliminar de relojes en las losas breves. Cuando se sustituyen, se conservan sólo las conclusiones sobre los conectores.


## 5. Ajustar los premios

Fijamos $\varepsilon_0<\lambda/[100(m+3)]$. Sea $U_l^\pm$ el premio del conector de la hilera indicada desde el centro $l-1$ al $l$, $1\le l\le m$, con los redondeos ya indicados. Estos valores pueden ser distintos en las dos cajas y satisfacen $|U_l^\pm|\le1$. Para cada exterior elegimos
$$
       Z^+=0,\qquad Z^-=\tfrac12[P(q')+Q(q')-P(p)-Q(p)] .
$$
Se tiene $|Z^-|\le2D$. Entre las cantidades $Z^\pm+P(T^\pm)$ se prefiere estrictamente el signo menos, con ventaja al menos $d/2$, y para $Z^\pm+Q(T^\pm)$ se prefiere el signo más con la misma ventaja mínima.

Imponemos en cada losa breve los premios de [premios locales](premios_locales.md), con precisión $\le\varepsilon_0$, parámetro de penalización $\ge1$ y radios $r$. Usamos una altura grande $H$ que se fija enseguida. El premio pedido, con tolerancia $\varepsilon_0$, es $H$ en el centro único y en los dos centros $z_0^\pm$, usando en ambas cajas los mismos relojes y los mismos eventos para esas losas. Para las dos primeras losas se fija una vez la elección de los eventos locales y de fondo en una celda canónica para cada índice y cada opción de fechas, y se transportan esas mismas pruebas por traslación a todas las celdas. En las siguientes se piden las alturas
$$
     H-U_l^\pm -\mathbf1_{\{l=1\}}M^\pm
                                +\mathbf1_{\{l=m\}} Z^\pm
 \tag{Ajuste}
$$
redondeadas en una malla fija con error a lo sumo $\varepsilon_0$. Los valores de (Ajuste) se toman en la muestra de referencia. El propósito de sustraer $U_l^\pm$ es que el costo de pasar de una hilera a la otra no se pueda compensar con una secuencia posterior de premios mayores.

Todos los premios pedidos difieren de $H$ en a lo sumo $C_0=A_0+2D+3$. Escogeremos $H\ge H_0+C_0$ y $H_{\max}=H+C_0$ en (Premios). Aun antes de elegir $\sigma$, el número de consultas posibles del evento (ExteriorPremio) por opción está acotado por la geometría, las mallas de alturas y de puertos y el número de losas. Tomamos $\pi$ tan chico que se pueda imponer la frecuencia de [datos exteriores §4](datos_exteriores.md) y que $2(m+2)\sqrt\pi<1/2$. Fijamos luego $\sigma$ suficientemente chico para aplicar (Premios) y todos los requisitos geométricos precedentes. Así, al hacer la segunda muestra, con probabilidad condicional uniformemente positiva se consiguen los éxitos de todas las losas breves. En efecto, para una losa común el evento local $E$ es el mismo y tiene probabilidad $\ge p$, y dado $E$ la unión de los dos fallos de $G$ cuesta a lo sumo $2\sqrt\pi$. El evento común controla incluso la intersección de caminos de ambientes distintos. Para las otras losas se usan muestras independientes. Las fechas, centros y alturas en estos razonamientos están fijos al condicionar en la primera muestra. La cota de probabilidad puede ser muy pequeña y sólo debe ser uniforme en los tamaños y los exteriores que pasan la condición.

## 6. Qué caminos ganan

Consideramos a la vez la configuración después de las sustituciones de §5 y cualquiera de las versiones de prueba del §1. En éstas se reemplaza una caja hija situada con el margen indicado, cumpliendo la prueba de §2, y se aplican las inserciones que correspondan. En la primera configuración todavía no se conoce la separación. La demostración se aplica primero sin el reemplazo de hija y luego a todo reemplazo en una posición admisible. La losa media satisface (MediaSup) y (Media) en ambos pasos.

Para cualquiera de los dos destinos, digamos con precio $P_e=P$ o $Q$, se puede conseguir, usando todas las losas breves y una misma hilera $\nu\in\{-,+\}$, al menos
$$
      V+(m+2)H+Z^\nu+P_e(T^\nu)-E_0,\qquad
       E_0=3\lambda+10(m+3)\varepsilon_0<d/100.
 \tag{Candidato}
$$
En efecto se concatenan los caminos activos de premio a distancia a lo sumo $\varepsilon_0$ por debajo de lo pedido, los óptimos de los conectores y la continuación por la ventana del puerto final. El máximo de entrada aporta $V$ con error $\le\varepsilon_0$, la losa media $M^\nu$ con error a lo sumo $4\varepsilon_0$ por el módulo y (Media), y los siguientes conectores $U_l^\nu$ con error a lo sumo $\varepsilon_0$ en cada uno. Esto absorbe los redondeos y usa la cota de §3 para el conector final.

**Forzar todos los pasos.** Un camino que evita $U_C$ vale a lo sumo $D$ por el dato exterior. Para cualquier otro camino sea $Z_*$ el máximo del módulo de su coordenada transversal mientras está entre $-2$ y $2$. El costo de los dos datos de borde está acotado por arriba por $2D(1+Z_*)^{3/4}$. En cada losa breve que no usa activamente se aplica (Inactivo). En los conectores se aplica (FondoCaja) o (MediaSup). De este modo, si usa activamente $b_*$ de las $m+2$ losas, el valor total se mayora por
$$
       b_*(H+C_0+1)+2D(1+Z_*)^{3/4}
           +C'(1+Z_*)^\xi-k'[Z_*-W-2(m+2)]^+ .
$$
En efecto visita $|x|\le W$, la oscilación en cada losa activa es a lo sumo $2r$, y todos los demás trozos conservan una penalización por su oscilación con coeficiente acotado por abajo. Las constantes de este mayorante son independientes de $H,\pi,\sigma$ y del $q$ suficientemente chico. El supremo de los últimos tres términos es finito. Por (Candidato) basta tomar $H$ grande para que **todo** ganador sea activo en todas las losas. Esta elección se puede hacer antes de tomar $\pi,\sigma$.

**Forzar la hilera.** Supongamos que las hileras usadas en las losas de dos centros son $\nu_0,\ldots,\nu_m$. Sumando los mayorantes de premios y los de conectores como en (Candidato), resulta
$$
   \text{valor}\ \le\
     V+(m+2)H+Z^{\nu_m}+P_e(T^{\nu_m})+E_0
       +M^{\nu_0}-M^{\nu_1}
       -9\sum_{l=1}^m \mathbf1_{\{\nu_l\ne\nu_{l-1}\}} .
$$
La pérdida de nueve resulta del costo $\le-10$ en un cruce y $|U_l^{\nu_l}|\le1$. Si hay cruce en el primer paso se conserva además la pérdida $2A_0$ provista por el umbral de §3, que absorbe $M^{\nu_0}-M^{\nu_1}$. Es posible porque el coeficiente frente a $d_1$ diverge al aumentar $m$, y $A_0$ sólo usa $D,L$ y la geometría inicial y media, independientemente de $m$. Así el término con las dos $M$ queda absorbido y subsiste la pérdida de nueve por cruce. Se concluye que no hay cambio de hilera y que se usa la prescrita por el destino. Además en cada losa activa el premio está a lo sumo $2E_0$ por debajo del pedido. Para verlo, si en una losa se descuenta la diferencia al pedido del mayorante individual $H_i+\varepsilon_0$, se conserva la misma cota superior total con ese descuento. Se compara con (Candidato) en la hilera ganadora. En particular se supera el umbral $H_i-1$ del cobro común.


## 7. Identidad de la separación y de las inserciones

Consideremos primero los óptimos elegidos **sin** alterar una hija. En la losa media pasan por una marca común en el tercio central por (PuntoComun). Sus puntas superiores son de hileras distintas. Permanecen separados en las últimas $2\beta$ unidades de esa losa por §4. Hacia atrás, al coincidir siguen el mismo prefijo por el desempate. Por tanto el momento de separación está en la losa media con margen al menos $\beta$ de los extremos. La coordenada exigida de fila se cumple por el confinamiento de §2.

Para un mismo destino relativo, por ejemplo el izquierdo, los dos ganadores elegidos en los dos ambientes tienen un cobro común en la primera losa de centro único y otro en la primera de dos centros. En efecto para ese destino relativo siempre usan la misma hilera y los dos premios superan el umbral de [premios locales](premios_locales.md) en ambas losas. Entre los dos encuentros indicados las rutas quedan en los relojes comunes. En las losas breves esto se sigue de la definición de activo y en la media de la cota para ganadores entre puntas en las ventanas, pues el segmento es óptimo entre sus puntas. Se pueden intercambiar los segmentos. Cada uno es el camino inferior óptimo entre los encuentros en su propio ambiente. El intercambio da primero igualdad de los premios de los segmentos y después, por minimalidad en ambos sentidos, igualdad de las trayectorias entre ellos. La misma prueba vale para el destino derecho. Así los puntos de separación son idénticos. La reducción de $q$ necesaria para contener los recintos de las hijas se puede hacer por constantes fijas.

Para el tercer punto del §1 consideremos dos versiones de prueba, una en cada ambiente, con un mismo reemplazo de la hija. Se permite que una de ellas no tenga inserciones y la otra tenga cualquiera de las palabras requeridas por $I,B_{ab}$. Los segmentos de los ganadores en la losa media tienen valor $\ge-1$ por (Media), por lo cual quedan dentro del espacio compartido. Por el mismo argumento de cobro común hay un encuentro inferior y uno superior, antes y después del ensayo, para los dos ganadores de un mismo destino relativo. No se afirma que las trayectorias intermedias sean iguales en presencia de palabras distintas. Sí podemos intercambiarlas junto con las palabras de prueba. Si $F_i(\sigma)$ denota el valor del problema en el ambiente $i$ con palabra $\sigma$, se deduce
$$
               F_1(\varnothing)+F_2(\sigma)
                 \le F_1(\sigma)+F_2(\varnothing).
$$
Se usan las posiciones justo después de las marcas de encuentro para cortar. La suma de los premios de los dos segmentos tras el intercambio es la misma, porque sólo se atribuye la palabra al otro ambiente y los relojes de fondo son iguales allí. Los precios de borde y los centrados tampoco cambian la suma. Intercambiando los papeles de las palabras se prueba la desigualdad opuesta. Así coinciden los incrementos individuales, y al volver a unidades enteras, $X,d$ y los pesos calculados con ellos. Esto prueba (Coincidencia).

## 8. Condicionamientos y orden de constantes

En resumen, se eligen las ventanas y sus márgenes por [datos exteriores §§1–2](datos_exteriores.md). Se fija la cota $p_c$ para la losa media a radio propio constante y por ella se fija $L$ para las cotas de fondo. Luego se toman $a,A_0,\beta$, la ventana de $b$, el número $m$ de conectores y las tres opciones de fechas. Se fijan $\varepsilon_0,r$ y $W$ por los módulos y los compactos necesarios. Las cotas de fondo no dependen de $W$. Se toma la altura $H$ por el mayorante del §6, se enumeran las opciones redondeadas y se eligen $\pi,\sigma$. Los controles de los módulos se usaron uniformemente para $\sigma$ en un intervalo con extremo cero. Los ensayos de (ExteriorPremio) usan losas que siguen a distancia positiva fija de las de otras opciones, aun al reducir $\sigma$. Por último se reducen $q$ y los errores de malla, y se toma $S$ suficientemente grande.

La condición del exterior de §1 es la conjunción de [datos exteriores §§1–4](datos_exteriores.md) con esos parámetros. En los dos experimentos que pasan la condición se elige la primera opción de fechas que ambos admitan. Se hacen los dos sorteos de §§4–5 con traslación común de la zona central. En cada experimento el relleno final es de Poisson ordinario condicional en su exterior. La muestra de referencia se usó como variable auxiliar y la selección de premios no cambia la ley de la segunda muestra. El suceso explícito de éxitos en que se demostró la afirmación tiene probabilidad $\ge p_*>0$ por los dos minorantes condicionales. Por ejemplo sirve $p_*=(p_c/2)p^{2m+2}(1-2(m+2)\sqrt\pi)$ tomando $p$ común a las pruebas locales. Esto termina la prueba.

