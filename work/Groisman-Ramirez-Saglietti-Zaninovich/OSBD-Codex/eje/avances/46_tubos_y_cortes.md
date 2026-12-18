# Tubos de trayectorias y cortes próximos a un extremo

**13 de diciembre de 2026.** Complemento geométrico de [45]. Deducimos el acoplamiento de [39, §2] para la ley con visitas y una versión de la localización en tramos cortos. Se usan las mismas hipótesis a alturas menores que en [45, §1]. Las estimaciones para la franja actual se obtienen sin usar sus distancias. Las medidas del ambiente se entienden siempre antes de seleccionar las trayectorias.

## 1. Enunciado

Usamos los parámetros, coordenadas físicas y centros de [44]. Para una franja de $m_0\le d\le m$ filas consideremos un par determinista de extremos $a,b$ con $\mu=(b-a)/d$ a distancia $\le\ell r_0/100$ de $J_d$, donde $r_0=\ell^{-1/1000}$. En particular para $\lambda\in J_d$ están cubiertas las puntas de [44, (3)] con $|x-y|\le R_e$ porque $R_e d^{-1/3}=o(r_0)$. En la referencia se admite el mismo rango. Sean
$$
        b_j=a+\mu j,\qquad 0\le j\le d,\qquad
                        w=2\mu d^{2/3}.
$$
Una trayectoria se especifica por los cortes físicos $t_j$ al terminar las primeras $j$ filas, incluidos $t_0=a,t_d=b$. Sean $d_*=\lceil\ell^{1/200}\rceil$ y $d_{**}=\lceil\ell^{1/100}\rceil$.

**Proposición.** Para todo $\zeta>0$ pequeño fijo existe una variable $Z$ con momentos uniformes de cada orden fijo, tal que simultáneamente para todas las trayectorias óptimas y todos $i,j$,
$$
        |(t_i-b_i)-(t_j-b_j)|
             \le Z w\left(\frac{|i-j|+d_{**}}{d}\right)^{2/3-\zeta}.
                                                                    \tag{1}
$$
Se usa el núcleo crudo con visitas en el evento de viabilidad y se declara excepcional la inviabilidad, de probabilidad menor que toda potencia fijada de $\ell^{-1}$. La misma afirmación vale en la referencia. En particular hay cola menor que toda potencia fija en el radio de un tubo de contención de una trayectoria óptima, en unidades $w$.

Para los usos en los que sólo se necesitan momentos de un orden fijado, las constantes son uniformes para $\ell$ suficientemente grande según el orden, los parámetros de [44] y las hipótesis de [45]. En (1) y las deducciones se puede aumentar la potencia de cola solicitada en [45]. Las constantes de momentos no dependen del tope fijo de la comparación previa de centros una vez elegido $\ell$ suficientemente grande.

## 2. Orden de los cortes

En el modelo con visitas el peso de una secuencia de cortes no decrecientes es la suma de las cuentas sobre $[t_{j-1},t_j]$ en cada fila, con cada cuenta positiva. Para dos secuencias viables, sus mínimo y máximo coordenados son viables. En cada fila la menor punta derecha tiene una marca desde la correspondiente punta izquierda y el mínimo de las puntas izquierdas sólo prolonga el intervalo. Para la mayor de las izquierdas ocurre lo análogo prolongando a la derecha. La suma de los dos pesos se conserva exactamente, porque la cuenta de un intervalo cerrado es una diferencia de dos funciones de las puntas tomadas en sus lados respectivos. No hay repeticiones entre filas por ausencia de coincidencias.

La viabilidad para puntas fijas es cerrada por la descripción mediante marcas de [44, §2] y los pesos son semicontinuos superiores. En caso viable hay trayectorias óptimas con valores simultáneamente máximos y mínimos de todos los cortes. En efecto cada coordenada alcanza su extremo en el conjunto compacto de óptimos, y se puede tomar el máximo o mínimo coordenado de los finitos testigos. Estas dos trayectorias son no decrecientes en ambas puntas cuando los dos problemas son viables. Tomando por ejemplo óptimas máximas para dos parejas de puntas ordenadas, al tomar el mínimo y el máximo los dos valores vuelven a ser óptimos, por la conservación de la suma y por tener los mismos problemas de frontera. De ello se sigue el orden de las máximas. Funciona igualmente para las mínimas, y para la referencia continua sin la condición de visitas. Además la restricción de una óptima a un subintervalo de filas es óptima con sus dos cortes, y la de una extrema es extrema en el mismo sentido, por sustitución y [44, (2)]. Las coordenadas extremas y el peso en los ensayos deterministas son medibles por maximización compacta, o directamente a partir de las listas de marcas.
## 3. Una bisección en puntas deterministas

En todo intervalo de $l\ge d_*$ filas con $l\le d$, fijemos dos puntas deterministas cuya pendiente $\lambda$ esté a distancia $\le\ell r_0/20$ de $J_l$ si $l\ge m_0$, y en $[\ell/3,3\ell]$ si $l<m_0$. Sea $z$ el desvío del corte tras $\lfloor l/2\rfloor$ filas respecto de la interpolación lineal, en unidades $w_l=2\lambda l^{2/3}$. Para todo $q$ fijo se tiene
$$
            \Pr\{\text{algún óptimo tiene }|z|>r\}
                                      \le C_q r^{-q},\quad r\ge1. \tag{2}
$$
La probabilidad de inviabilidad es de potencia arbitraria y se puede incluir hasta el máximo desvío posible $C l^{1/3}$. En la referencia (2) se sigue de [DOV, Lema 9.3] por escalamiento y la ley de la línea superior desde cada punta [38, §3].

Para $l>m_b$ usamos en la franja real las dos piezas de alturas $l_1,l_2$. Para no requerir una carta del padre ni siquiera en la pendiente indicada tomemos el **mismo** centro en ambas piezas, el de $l_1=\lfloor l/2\rfloor$ a pendiente $\lambda$. La inclinación común no cambia los óptimos al variar el corte. En la segunda pieza, el cambio respecto de su centro propio cuesta $\le C e_{l_2}(1+|z|)$ en unidades $s_l$ por [43, (12)]. El valor normalizado de la suma en el corte recto tiene parte negativa con momentos de todo orden por [45, (2)], exceptuando la inviabilidad. Para $|z|\ge 10^{-3} r_0 l^{1/3}$, la suma de los pesos menos los centros, dividida por $s_l$, es $\le-c z^2$ salvo fallo arbitrario. En efecto se aplican [44, (7)–(8)] a las piezas y los cocientes de duración por fila respecto de $\lambda$ no superan tres.

Queda $|z|\le 10^{-3} r_0 l^{1/3}$. Cubrimos por intervalos unitarios deterministas con punto de referencia $z_0$ en el rango. En cada pieza se toma la carta $\mu_i$ de la duración correspondiente a $z_0$. Tanto ésta como $\lambda$ pertenecen a $J_{l_i}$ pues el margen a altura menor es al menos $(\log(3/2)-1/20)\ell r_0$ y el cambio de pendiente es $\le \ell r_0/20$ para $\ell$ grande. La comparación de tangentes de [45, (6)] se aplica a ventanas unitarias, con error $C+C e_l(1+|z|)^2$ entre las dos cartas después de extraer la pérdida cuadrática. En detalle, interponer la forma $V+2\sqrt{l_i V}$ produce para la tangente de $\lambda$ una pérdida $\ge c z^2$, para la tangente de $\mu_i$ una pérdida acotada, y el cambio de correctores está acotado por [43, (3)]. En la carta de $\mu_i$ el peso restante varía en un compacto fijo y su norma tiene momentos uniformes por [45, (2)]. En conclusión, en cada intervalo unitario la suma centrada es $\le -c z^2+C+Y_{z_0}$ con $\|Y_{z_0}\|_{L^p}\le C_p$ para todo orden fijo, además de los fallos arbitrarios. Usamos el piso para una cota superior si fuera necesario. Para deducir (2) se coteja con el valor en cero, se separa el evento de que éste sea $<-c r^2/2$ y se suma el resto en los intervalos unitarios usando momentos de orden suficientemente alto. Las puntas de todos los ensayos de momentos se fijaron de antemano.

Cuando $d_*\le l\le m_b$ se toma la tangente de referencia en ambas piezas. Para $|z|\le c_1 l^{1/3}$ con $c_1$ suficientemente pequeño absoluto, las dos duraciones son comparables con las nominales. En la misma cubierta por intervalos unitarios se cambia a la pendiente central respectiva $\mu_i\asymp\ell$. Para cualquier pareja de alturas de las mitades, incluso bajo $m_0$, [44, (4), (4a)] da la comparación con la referencia con error $o(s_l)$ para las dos piezas en cada ventana con fallo arbitrario. En efecto las dos alturas son $\ge d_*/3$, toda la longitud física es $\le C\ell^{21/20}$ y $l^{2/3}\ell^{31/100-1/2}+l^{5/3}\ell^{-1/2}\log\ell=o(1)$. La comparación se usa sólo para transferir las probabilidades en cada ventana determinista. En el browniano los momentos en compactos son uniformes por [44, §4] que sólo usa que el número de filas tiende a infinito. Se utiliza la resta exacta de tangentes, sin correctores, con la misma cota $-c z^2+C+Y_{z_0}$ en cada intervalo. Para la minoración en el corte central basta el mismo argumento en cero. Para $|z|>c_1 l^{1/3}$ se aplica [44, (6a)] a los dos trozos con $\theta=\lambda$. La pérdida normalizada es $\ge c l^{2/3}$ en módulo porque los cocientes de duración por fila respecto de $\lambda$ son acotados y uno al menos se aparta de uno por una constante. El error de potencia logarítmica se absorbe por $l\ge d_*$. Se suman los intervalos como antes y se obtiene (2). Esta es la única modificación necesaria respecto del argumento corto de la [versión previa](previa_46.md).

## 4. Todos los cortes por bisección

Tomemos $0<\beta<\min(\zeta,10^{-5}/\nu)$ y $1\le r\le\ell^{1/10000}$. Partimos las filas de $d$ en mitades redondeadas hasta detener cada nodo al quedar con menos de $d_*$ filas. Cada nodo interno en el nivel $k$ tiene longitud $l$ comparable con $2^{-k}d$. Ensayamos en sus dos puntas la malla de paso $\mu l^{2/3}$ dentro de distancia $C_0 r w+2\mu l^{2/3}$ de las dos posiciones de la recta original, respectivamente. Para todas las parejas de puntos de malla con pendiente a distancia $\le\ell r_0/20$ de $J_l$ cuando $l\ge m_0$, o entre $\ell/3$ y $3\ell$ cuando $l<m_0$, exigimos viabilidad y desvío en la mitad a lo sumo
$$
                         C r\, 2^{\beta k}\mu l^{2/3}.           \tag{3}
$$
La constante local $C$ se toma absoluta. El parámetro $C_0$ se elige grande después, como en [44, §4]. Hay $\le C'(1+r)2^{2k/3}$ puntos por malla y $\le2^k$ nodos. Por (2), para todo $q$ el fallo total cuesta $\le C_q r^{-q}$, pues en el nivel $k$ basta sumar
$$
               C_{p,C_0} r^{2-p} 2^{(1+4/3-p\beta)k}
$$
con $p$ suficientemente grande. La viabilidad simultánea tiene fallo de potencia arbitraria en $\ell^{-1}$.

En el acierto, para cualquier trayectoria óptima, el desvío en la mitad de cada nodo respecto de la recta entre sus puntas verdaderas queda acotado por (3) con una constante absoluta ampliada. La prueba se hace desde la raíz. Los desvíos de los ancestros suman a lo sumo $C' r w\sum_{j\ge0}2^{-(2/3-\beta)j}$, de modo que $C_0$ se puede fijar antes de la unión para cubrir todas las puntas y sus redondeos. El efecto sobre la pendiente del nodo de longitud $l$ es
$$
                 \le C'\mu r 2^{\beta k}l^{-1/3}=o(\ell r_0)
$$
al sumar la progresión de desvíos por fila. Se usaron $l\ge d_*$, $2^k\le C\ell^\nu$ y la elección de los exponentes. Redondear ambas puntas en el mismo sentido cambia la pendiente en $\le C\mu l^{-1/3}$, también $o(\ell r_0)$. Como $J_d\subset J_l$ cuando $l\ge m_0$, las dos parejas redondeadas son de las ensayadas. La menor de las trayectorias óptimas en la pareja inferior y la mayor en la pareja superior encierran todos los posibles cortes por §2. El costo del redondeo se absorbe en (3). Esto da el paso inductivo y no requiere que la trayectoria elegida sea extrema.

La interpolación lineal en los nodos terminales, en la variable de fila dividida por $d$, tiene tras descontar la recta original e ir a unidades $w$ un módulo $\le C r s^{2/3-\beta}$ en distancia $s$. En efecto la corrección de nivel $k$ es lineal por partes con norma $\le C r\, 2^{-k(2/3-\beta)}$ y pendiente acotada por $C r\,2^{k(1/3+\beta)}$. Sumando las cotas por pendiente hasta $2^k\le s^{-1}$ y las de norma después resulta el módulo. Dentro de un nodo terminal basta la monotonía de los tiempos de corte y la cota de la pendiente de su interpolación física por $C\mu$. Este último hecho se sigue del cálculo inductivo incluyendo el último desvío. Se paga $\le C d_*/d^{2/3}\le C(d_{**}/d)^{2/3-\beta}$ en unidades $w$. Esto explica el término adicional de (1) a distancias pequeñas.

Se tiene por tanto (1) con $Z\le C r$ salvo fallo de orden $C_q r^{-q}$ para todo $q$ en el rango fijado. Fuera de él basta tomar la potencia de fallo en $r=\ell^{1/10000}$ suficientemente grande, pues el lado izquierdo dividido por el factor determinista de (1) está acotado por un polinomio en $\ell$ por monotonía y el tope de alturas. Esto justifica los momentos de $Z$, por ejemplo tomando para él el menor valor que funciona en todos los cortes óptimos y cero en inviabilidad.
## 5. Uniformidad y copias independientes

Volvamos a una pendiente fija $\lambda\in J_d$ y a una ventana de argumentos $I$ de longitud $\le R$ con $1\le R\le R_e$. En las unidades $w_d(\lambda)$ pongamos
$$
           z_j=(t_j-j\lambda)/w_d(\lambda),\qquad
                     l_j(x,y)=(1-j/d)x+(j/d)y
$$
con $z_0=x,z_d=y$, descontando el origen común. Para todo $\chi>0$ pequeño se tiene simultáneamente en $x,y\in I$ y en todos los óptimos
$$
  |(z_j-l_j)-(z_i-l_i)|
       \le Z' R^\chi \left(\frac{|i-j|+d_{**}}d\right)^{2/3-\chi}
                                                                    \tag{4}
$$
con $Z'$ de momentos uniformemente acotados. Se puede pagar aparte el fallo arbitrario de viabilidad simultánea. En efecto ensayemos valores diádicos $s$ para acotar por arriba el argumento de la potencia en (4), hasta $s\asymp d_{**}/d$, incluyendo $s=2$. A cada nivel se redondean ambos extremos hacia arriba y hacia abajo en una malla de paso $s^{2/3}$, ampliando la ventana por ese paso. Para los $\le C R^2 s^{-4/3}$ pares se usa (1) con $\zeta<\chi/2$ y con $Z$ acotado por $Z' R^\chi s^{-\chi/2}$. Tal $Z'$ tiene los momentos pedidos por suma de potencias suficientemente altas sobre las mallas y los niveles. Las nuevas pendientes están en el intervalo de §1. El orden de §2 encierra los cortes de cada trayectoria entre los de las dos extremas de las parejas de malla. Para comparar incrementos en dos filas distintas no basta invocar sólo este encierro si las dos extremas pueden estar lejos en una de las filas. De forma inmediata el argumento da (4) cuando $i=0$ o $j=d$, pues en esa punta el error de posición está acotado por el paso de malla.

Para justificar la versión con dos filas interiores se procede como sigue. En vez de deducirla por resta entre extremas distintas, se aplica directamente el ensayo de §4 a la familia de extremos. En cada nodo se amplían las mallas para cubrir todas las interpolaciones posibles, agregando $C R w_d(\lambda)$ a los dos radios. El número de pares se multiplica a lo sumo por $C(1+R)^2$. Se toman en (3) y en el radio original $r R^{\chi'}$ en lugar de $r$, con $0<\chi'<\min(\chi,1/10)$, y se permite $1\le r\le\ell^{1/20000}$. El producto no supera $\ell^{1/10000}$ para $\ell$ grande. La suma de fallos usa $p$ suficientemente grande para pagar $R^2$ por $R^{-p\chi'}$. Se ensayan sólo los pares de pendientes admisibles como en §4, y las mallas tienen paso $\lambda l^{2/3}$ para todo el nodo, independiente de los extremos. El resto de la prueba funciona simultáneamente. Así (4) se tiene realmente para todos los pares de filas. Esta segunda prueba da también directamente el caso de una punta.

Para dos rectángulos de [39, §2] la constante en (4) no es necesaria. Tomemos en cada rectángulo las dos parejas diagonales de esquinas y sus trayectorias extremas exteriores. Basta aplicar (1) a esas cuatro parejas deterministas. Por §2 toda trayectoria óptima del rectángulo está entre las dos correspondientes, siempre que haya viabilidad. Los segmentos rectos de las dos familias están separados en todas las filas por $\sqrt D$ unidades de $w_d(\lambda)$. Un paso de la recta en tiempo físico dividido por $w_d$ cuesta $O(d^{-1/3})$. Por ello para $D$ mayor que una constante, salvo probabilidad $\le C_p D^{-p}$ para todo $p$ fijo, los tubos deterministas de margen $\sqrt D/4$ encierran también los intervalos recorridos en cada fila y están separados dentro de cada fila. Las excepciones de viabilidad se absorben pues $D\le R_e^2$.

Se conserva el ambiente de cada tubo y se completa fuera de él con muestras nuevas independientes, usando incrementos si es browniano y relojes si es Poisson. Hay dos copias independientes y, si las contenciones valen en el ambiente inicial y en la copia correspondiente, se conserva el máximo en todo el rectángulo usando sólo las trayectorias internas al tubo. También se conserva su versión con piso. Así se tiene el acoplamiento de [39, §2], incluso con fallo $C_p(1+D)^{-p}$ aumentando la constante para $D$ acotado. Para cualquier número finito de intervalos de entrada ordenados y de salida en el mismo orden se puede hacer lo mismo con tubos separados simultáneamente, sumando las probabilidades de fallo. Las afirmaciones de acoplamiento son para rectángulos fijados antes de muestrear los ambientes. Al usar una familia aleatoria se deberá mantener esa independencia o probar previamente un evento simultáneo sobre una cubierta determinista.
