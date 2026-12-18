# Tres bandas para dos omisiones con visitas exteriores

**15 de diciembre de 2026. Objetivo A.** Cuando la tolerancia en el libre ya excede de $\sqrt\ell$, la amplificación de [252] en un rectángulo logarítmico deja de recuperar todo el precio de separación. Aplicamos [343] a una banda de altura de potencia. En la ley de la copia se seleccionan las celdas y se paga la separación a esa misma escala.

## 1. Estimación

En la raíz determinista de [340, §2], con $M=\lceil\ell^{120}\rceil$ y pendiente $\lambda\asymp\ell$, sean $U$ de altura $H$ con márgenes $\ge M/5$, $i<j$ en $U$, $S=S_-\cup S_+$ como en [252, §1]. Así $S_-,S_+$ son intervalos deterministas, eventualmente vacíos, estrictamente a la izquierda de $i$ y a la derecha de $j$, respectivamente, dentro de $U$. Fijemos $0<\rho<1$ y $\gamma,\eta>0$. Escribimos
$$
        r=\lceil\ell^\rho\rceil,\quad h=j-i,\quad
        s_l=\sqrt\ell\,l^{1/3},\quad w_l=s_l^2,\quad
        B_l=1+\sqrt{l/\ell}.
$$
Si $H\le\ell^{2+2\rho/3-\eta}$, entonces para cada $\epsilon>0$
$$
 \boxed{\displaystyle
      \mathbb E|\delta(i,j\mid S)|
         \le C_\epsilon\ell^{-2+\epsilon}
          \begin{cases}
              r^{4/3},&h<r\ell^\gamma,\\
              1/s_h,&h\ge r\ell^\gamma .
          \end{cases}}                                           \tag{1}
$$
Las convenciones de [117] y [252] se mantienen, incluido el cero en inviabilidad completa. La esperanza es respecto de las filas independientes de Poisson de tasa uno. Las constantes pueden depender de todos los márgenes fijos. No se pone un máximo en $S$ dentro de la esperanza.

En particular la esquina de ancho $l$ de [129, (3)] cuesta en primera media a lo sumo
$$
               C_\epsilon\ell^\epsilon
       \left(\ell^{-2+2\gamma}r^{10/3}+\ell^{-5/2}l^{5/3}\right). \tag{2}
$$
En efecto hay a lo sumo $h$ parejas por distancia $h\le 2l$ y se usa [117, (2)] en el orden de [129, §2], con las exigencias exteriores fijas de cada una.

## 2. Dos presupuestos de una cadena

Usamos [08] simultáneamente en la ventana polinómica, $K$ para polilogaritmos, $\Lambda$ como en [07] y $\xi>0$ arbitrariamente pequeño, en particular $\xi<\min(\eta/10,1/20)$. Todas las excepciones de potencia arbitraria se integran usando los momentos del total de marcas y se fijan antes de las uniones. Tomamos un óptimo de cada uno de los cuatro problemas de [117, (1)].

Primero, cada óptimo tiene déficit libre en la raíz a lo sumo
$$
             |S|v(\lambda)+C_\xi K\ell^\xi B_H .                  \tag{3}
$$
Esto es la prueba de [138, (3)] usando [340, (1)]. Se imponen las visitas de los dos intervalos y de $i,j$ en los tramos de la canónica, ampliando los componentes cortos a altura al menos $m_0=\lceil\Lambda^{12}\rceil$ y uniendo solapamientos. Se usan a lo sumo cuatro componentes de longitud total $\le |S|+O(m_0)$. Tienen pendientes comparables y el error agregado por variación del centro en un componente de tamaño $l$ es $\le K (l/\ell)l^{-1/3}\le C K B_H$ por [08, (2)] y el módulo de [340, §1]. Se cubren también los componentes ampliados si $H$ es pequeño.

Conservamos en cada óptimo el tramo entre las filas $i-3r$ y $j+3r$, ambas incluidas, con los cortes exteriores, y reoptimizamos libremente a ambos lados. Por (3) el déficit inicial es $o(s_M)$, con márgenes macroscópicos en esos dos cortes. Las pendientes de las dos caras cambian en relativo a lo sumo $K M^{-1/3}$. Por [340, (1)] se recupera en ellas al menos $(|S|-6r)v(\lambda)-C_\xi'K\ell^\xi B_H$, pues se conservaron a lo sumo $6r$ filas exigidas de $S$ y afuera quedan intervalos. Como $r/\ell\le C$, esta segunda versión de cada óptimo tiene déficit libre global a lo sumo
$$
              b_*=\lceil\ell^{2\xi} B_H\rceil,\qquad
                            b_*/s_r\le\ell^{-\xi'}                 \tag{4}
$$
con algún $\xi'>0$ fijo. En efecto $\sqrt{H/\ell}\le\sqrt\ell\,\ell^{\rho/3-\eta/2}$. Se retienen tanto las omisiones como los tramos en las filas intermedias. La condición de visitas y la comparación con el máximo $L_S$ se usarán en los óptimos originales.

Sea $V$ cualquier banda de $r$ filas en el tramo conservado. De (4) y [08, (2)] su duración difiere de $r\lambda$ en $\le K w_r$. La restricción del óptimo original a $V$ tiene déficit local entre sus cortes a lo sumo $\ell^{2\xi}$ porque allí se podrían imponer todas las visitas con ese costo por [340, (1)], tomando una pérdida a lo sumo $\xi$. De aquí siguen a su vez las duraciones comparables en todas las subbandas de $V$ de al menos $m_0/20$ filas por [08, (2)] a la pendiente local. Se pueden así aplicar [127, §2] y su reparación en las bandas privadas logarítmicas de $i,j$. En ellas el déficit local de los óptimos es a lo sumo $K$, y también el costo de imponer cualquiera de las dos visitas adicionales en cualquiera de los problemas, pues se repara exigiendo todas las visitas en la banda. Es importante pasar por $V$ antes de usar duración a escala $m_0$.

Si la diferencia mixta es distinta de cero, los dos óptimos del lado de mayor suma en [117, §1] proporcionan las dos omisiones y son disjuntos en las filas intermedias. Ambos tienen premio entre $L_S-K$ y $L_S$, y la diferencia mixta tiene módulo $\le K$. En la segunda versión de ambos caminos conservamos la disjunción a presupuesto (4).

## 3. Distancias cortas

Se toman las dos bandas de $2m_0+1$ filas de [127, §3] o una común de $12m_0$ si $h\le4m_0$. Sustituimos sus relojes por copias independientes. En la ley conjunta salvo excepción arbitraria, ambas cadenas reoptimizadas del §2 conservan sus cortes exteriores de estas bandas en la copia con déficit $\le b_*+K\sqrt\ell$. En efecto la duración en cada banda es $\le K\lambda$, como la de la nueva canónica. El cambio del libre local a los mismos cortes es $\le K\sqrt\ell$ por concentración por fila, pasando también la nueva canónica al ambiente antiguo, como en [341, §2].

Ahora se forman listas en la copia a las fronteras de entrada y salida que usa [01, §2]. Se cubren los cortes de déficit $\le b_*+K\sqrt\ell$ por celdas de ancho $w_r$. Por (4) y [119, (3)], para $\delta>0$ arbitrariamente pequeño son a lo sumo $\ell^\delta$ por frontera salvo fallo arbitrario. Se subdividen hasta ancho $\lambda$ y se incluyen las ventanas necesarias para duraciones a lo sumo $K\lambda$. Tras truncar las listas el número es $\le K\ell^\delta r^{2/3}$ por extremo. La ley antigua de las bandas es independiente de la copia y del exterior. Para cada par de ventanas se necesita en las bandas antiguas el ensayo interno de [127, (2)], de precio $\le K\ell^{-2}$, admitiendo pérdida de potencia arbitraria. Allí se usa sólo el déficit local polilogarítmico y la duración de §2, sin requerir que las cadenas de la copia omitan esas filas. Esto incluye el caso de una sola llegada y el de dos llegadas próximas en banda común. La unión en ambas listas y el tope de la diferencia mixta prueban la primera línea de (1) con pérdidas suficientemente pequeñas.

## 4. Las tres bandas de altura $r$

Supongamos $h\ge r\ell^\gamma$. Por [08, §§2–3] en el tercio central de las filas intermedias, con los caminos de presupuesto (4), en alguna frontera $f$ de una malla determinista de $O(K)$ elementos los dos cortes tienen separación al menos
$$
                      U_0=a_0 w_h/\Lambda^3
$$
con $a_0>0$ fijo. En efecto las duraciones tienen pendiente comparable, los déficits locales son a lo sumo $b_*$ y éste es menor que $s_h/\Lambda$ con margen. La separación se conserva en los óptimos originales.

Para $f$ fijo usamos tres bandas disjuntas de altura $r$, las dos centradas en $i$ y en $j$ con redondeo inferior y la tercera inmediatamente posterior a $f$. Esta última está libre de exigencias. En la ley conjunta sustituimos **las tres bandas enteras** por copias independientes. En la copia se conserva una separación $\ge U_0$ en $f$ a déficit libre $\le K_0s_r$. En efecto se retoman los mismos cortes en todas las bandas. Las duraciones de los caminos de (4) y las de la canónica nueva difieren de $r\lambda$ en a lo sumo $K w_r$. Los libres en ambas realizaciones a los mismos cortes difieren en $\le K s_r$ por las colas simultáneas con centro a la duración efectiva de [08, §§1–2], con redondeos interiores y exteriores. Al trasladar las testigos antiguas y el óptimo nuevo se obtiene la afirmación, con fallo arbitrario y con $K_0$ un polilogaritmo determinista prefijado. Se conserva el corte de entrada a la banda del medio. Por [119, (1)] con test seguro, el precio de esta condición en la copia es
$$
                           K s_r/s_h ,                            \tag{5}
$$
pues $K_0 s_r/\sqrt{U_0}$ pierde una potencia.

En la copia se listan también los pares de celdas de ancho $w_r$ para los cortes de entrada y salida en cada banda. Por [119, (3)] en la entrada a ancho $w_r\ell^\delta$ con presupuesto $K_0s_r$, salvo fallo arbitrario bastan $\ell^\delta$ celdas y luego $C\ell^{2\delta}$ subdivisiones en total. Las duraciones de los caminos originales dan $\le K$ celdas de salida por cada una. Se fija el margen logarítmico de la diferencia de centros según esa cota de duración. Recortamos cada lista a $K\ell^{2\delta}$ pares. Para cada omisión usaremos el par que cubre a su testigo, aun si ambas provienen de un mismo camino. En el medio elegimos el par de la primera de las dos testigos de separación. El suceso (5) y las listas sólo leen la caja nueva.

## 5. Condicionar en el orden adecuado

Fijada la caja nueva, tomemos una terna de pares de las listas. Los relojes antiguos en las tres bandas siguen independientes entre sí con sus leyes originales, retiradas las regularidades de la implicación. En las dos bandas laterales se necesita una omisión en la fila central a déficit local $\le\ell^{2\xi}$ entre extremos del par. Por [341, (2)], con $\xi$ como en §2, los dos ensayos en conjunto cuestan
$$
                       C_{\epsilon'}\ell^{-2+16\xi+2\epsilon'} . \tag{6}
$$
Ahora fijamos esas dos bandas antiguas. Los premios $A(x)$ hasta $f$ y $B(y)$ desde la salida de la banda central, con las visitas de $S$ que corresponden a cada lado, quedan determinados para todos los cortes en el tercer par $I,J$ de la lista. Cerramos $I,J$ con ambos lados en el sentido de [342, §1]. Los premios son escalonados con ese convenio, incluyendo la inviabilidad.

Para separar los datos del competidor usamos una franja de tiempos por fila. Sea $t_I$ el centro de $I$. En la fila $f+q$, $1\le q\le r$, conservamos el intervalo de radio $K_1 w_r$ en torno a $t_I+q\lambda$, con $K_1$ polilogarítmico fijo suficientemente grande. Sea $\mathcal T$ la unión de estos intervalos en sus filas respectivas. En la regularidad todos los óptimos libres entre cualquier par de cortes de $I,J$ recorren la banda dentro de $\mathcal T$. En efecto su pendiente difiere de $\lambda$ en $\le K w_r/r$. Por [08, (2)] la duración de cada prefijo de $q\ge m_0$ filas difiere de la recta de esa pendiente en $\le K w_q$. Los prefijos menores se acotan por la duración de $m_0$ filas y $m_0\lambda=o(w_r)$. Esto incluye el tiempo en la fila entera desde su entrada hasta su salida. Los intervalos temporales se pueden cortar en el horizonte de la raíz.

El primer óptimo original se puede usar dentro de $\mathcal T$ en esa banda, porque dentro de ella no tiene exigencias. El otro atraviesa la banda entera fuera de $\mathcal T$. En efecto su tiempo inicial difiere del primero en al menos $U_0$, su duración tiene el mismo control relativo por §2, la restricción es libre, y $U_0\gg K_1 w_r$ con margen de potencia. Para esta última afirmación se usa el mismo argumento de prefijos con el punto de entrada de la segunda cadena como origen, sin exigir que éste esté en $I$.

Sea $P_*$ el máximo crudo de la raíz que satisface $S$ tras borrar las marcas de $\mathcal T$, sin el convenio de cero en inviabilidad completa. Si no es finito se declara falso el ensayo de empate. Se fija con los relojes antiguos fuera de $\mathcal T$ y es finito en el suceso relevante. Para el primer par de cortes del medio usemos el máximo que satisface $S$, cruza en $I,J$ y sólo recoge marcas de $\mathcal T$ en esa banda. Por §2 ambos máximos están entre $L_S-K$ y $L_S$. Sólo este paso usa que $S$ esté fijado y que se tengan los óptimos **anteriores** a la liberación exterior.

Completamos ahora las filas antiguas de $\mathcal T$ por relojes independientes en el complemento de la franja dentro de la banda central. Condicionalmente a la caja nueva, las dos bandas laterales antiguas y el exterior antiguo de $\mathcal T$, esta banda completada tiene la ley de Poisson sin condiciones. El máximo en ella con los premios $A,B$ y los extremos variables en $I,J$ es el mismo que el máximo restringido a $\mathcal T$ con esos extremos, salvo fallo arbitrario. En efecto se aplica la propiedad de todos los libres del párrafo anterior en la **banda completada** con el par prefijado. La implicación de casi empate exige entonces que el máximo de la banda completada caiga a distancia $\le K$ de $P_*$. Por [343, (1)] esto cuesta a lo sumo
$$
                           C_{\epsilon'}\ell^{\epsilon'}/s_r .    \tag{7}
$$
Las excepciones se pueden sumar por terna antes de integrar. De esta forma la prueba no condiciona la ley de [343] en que su óptimo siga un tubo dado.

Multiplicamos (7) por (6), sumamos las $\le K\ell^{6\delta}$ ternas y aplicamos (5) ya en la ley de la copia. Se obtiene la cota $C_{\epsilon'}K\ell^{-2+16\xi+3\epsilon'+6\delta}/s_h$ para la probabilidad en la frontera ensayada, salvo fallo arbitrario. La unión en $f$ y el tope polilogarítmico de la diferencia mixta se absorben tomando $\xi,\epsilon',\delta$ suficientemente pequeños según $\epsilon$ y los márgenes previos. Esto concluye (1). $\square$
