# Auditoría integral de los momentos, los cortes y los centros

**13 de diciembre de 2026. Dictamen favorable en el alcance indicado.** Rehice las cuentas de [43]–[48] y [50] y el paso por las interfaces con [49] y [51]–[55]. En particular usé la base actual de [44, §§3–6] y la bisección actual de [46, §3]. No encontré una falla que obligue a cambiar el teorema de [55, §1]. En §7 indico una convención sobre las dos constantes de [48, §4] y verifico dónde se cumple. En §10 compruebo directamente la hipótesis gruesa para el centro de [54] antes de comparar los centros de la altura nueva.

Tomé de las notas anteriores las conclusiones analíticas de [28]–[30], [36], [38], [41] y [42] en los lugares que se precisan abajo. Esta auditoría verifica las hipótesis de sus aplicaciones geométricas y las deducciones ulteriores. La demostración interna de la calibración, los puentes y la primera variación tiene sus propios controles. El resultado de esta cadena se refiere al núcleo de visitas. La identificación de la ley conjunta, el centro de la forma y el paso a la deposición requieren además [56]–[59].

## 1. Normalización, insumos externos y dominio de las cartas

La ley real en [44, §2] usa filas independientes, cada una con un reloj de Poisson bilateral de tasa uno. El valor crudo exige visitar cada fila en orden y usa ambas puntas cerradas. En una realización localmente finita sin coincidencias entre marcas, las cadenas de dos bandas contiguas en $[u,z]$ y $[z,v]$ se concatenan en el corte común $z$, aun si una de ellas usa una marca en el instante del corte. La aditividad se refiere a este máximo crudo. Sobre cada compacto la enumeración finita de las cadenas da semicontinuidad superior y medibilidad del máximo. Se aplica el piso negativo después de maximizar. Una malla entera y el costo exponencial de un hueco de longitud proporcional a $\ell$ dan viabilidad simultánea en toda ventana polinómica con duraciones $\ge c d\ell$ en $d$ filas. Se asignan a las filas subintervalos consecutivos de longitud $c\ell$ y se usan marcas interiores. Esto justifica retirar el piso allí, incluso para puntas elegidas con los relojes.

En la referencia, cada fila tiene deriva uno y movimiento browniano estándar, de modo que la deriva total es $V$. Al dilatar el tiempo por $d\lambda$, el núcleo de [44, (3)] queda en ley
$$
 d^{1/6}\left[
 L_d^B(2xd^{-1/3},1+2yd^{-1/3})-2\sqrt d-2(y-x)d^{1/6}
 \right].
$$
Se ordenan las filas desde la $d$ hasta la $1$ en la convención de la fuente. Contrasté las entradas externas directamente con [Dauvergne, Ortmann y Virág, *The directed landscape*, versión 7](https://arxiv.org/pdf/1812.00309v7).

* [Teorema 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) da esta normalización y aproximación uniforme en compactos fijos con control exponencial estirado del error. [Proposiciones 10.5 y 10.6, pp. 57–58](https://arxiv.org/pdf/1812.00309v7#page=57) controlan el campo con la parábola sumada. En tiempo uno el factor espacial es logarítmico y la cola tiene prefactor polinómico en el tamaño de la caja. Se obtienen todos los momentos en un compacto fijo. Ésta es también una vía a la cola puntual de [44, (6c)] para $d$ grande. Para los restantes $d$ bastan las oscilaciones gaussianas, o directamente el [teorema 2.5, p. 16](https://arxiv.org/pdf/1812.00309v7#page=16).
* Por la [definición de la transformación en §2.3, p. 14](https://arxiv.org/pdf/1812.00309v7#page=14), en el caso de una sola línea superior se tiene exactamente el valor desde el origen. Al partir en $k,d-k$ filas, trasladar y llevar la duración a uno, el proceso a maximizar es la suma de dos de esas primeras líneas independientes, una en tiempo invertido. Es el proceso del [lema 9.3, p. 47](https://arxiv.org/pdf/1812.00309v7#page=47). Su conclusión cubre el conjunto entero de cortes maximizantes. En una mitad redondeada y duración comparable a $\lambda d$ se obtiene una cola $C\exp(-c r^{3/4})$ a distancia $r\lambda d^{2/3}$ de la recta. Para ordenar las trayectorias se puede usar el [lema 3.6, p. 20](https://arxiv.org/pdf/1812.00309v7#page=20), o la prueba por mínimo y máximo de §5. Estos usos no requieren interpretar el condicionamiento de líneas desde puntos iniciales separados que se discute en la [auditoría de puentes, §1](auditoria_integral_puentes.md).
* La [definición 1.2, p. 3](https://arxiv.org/pdf/1812.00309v7#page=3) y el [lema 9.1, p. 46](https://arxiv.org/pdf/1812.00309v7#page=46) dan estacionariedad de $\mathcal S(x,y)+(y-x)^2$ en los dos argumentos, conjuntamente como función trasladada. Vale en cada escala con la parábola correspondiente. Es la propiedad necesaria en [48, §5] y [50, §3]. La ley en el origen que se usa al final de [55] se identifica por la misma definición y el [teorema 2.3, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15).

Para el resto fijamos $\nu$, los exponentes de [44, §1] y $r_0=\ell^{-1/1000}$. El margen desde $J_d$ hasta la frontera de $J_l$, para $l<d$, es $\ell r_0\log(d/l)$. Hay que disponer de la comparación en todas las pendientes intermedias. En [43, §2] la cantidad común a las dos cartas es la diferencia de medias de los pesos sin centrar, con el mismo piso en la ley real. En [43] y [50] la media cruda de visitas siempre se interpreta con el piso. Con el valor $-\infty$ en inviabilidad esa media no sería finita. En un paso de longitud $\le\min(w_d(\lambda),w_d(\mu))/(4d)$, evalué ambos ajustes en $d\mu$ y $d\mu+w_d(\mu)/4$. Las duraciones caen en las dos ventanas de radio uno pues $w_d(\lambda)/w_d(\mu)\to1$ en tales pasos. El primer punto da el error local del término constante y la resta divide el error de las medias por $w_d(\mu)/4$ para controlar la pendiente. Con $Z=d^{1/3}|\mu-\lambda|/\ell$ se necesitan $O(1+Z)$ pasos en el intervalo común. El error en las pendientes se suma linealmente y en el término constante se suma además la pendiente acumulada multiplicada por cada paso. En unidades $w_d/s_d,d/s_d$, respectivamente, se obtienen $C e_d(1+Z)$ y $C e_d(1+Z)^2$, como en [43, (3)]. No se necesita continuidad de los ajustes.

Para $V=d\lambda+w_d z$ la identidad exacta es
$$
 \frac{V+2\sqrt{dV}-\mathcal T_{d,\lambda}(V)}{s_d(\lambda)}
       =-\frac{(\sqrt V-\sqrt{d\lambda})^2}{s_d(\lambda)\sqrt\lambda}
       =-\frac{4z^2}{(1+\sqrt{V/(d\lambda)})^2}.
$$
Da [43, (4)] al insertar la corrección entre cartas. En una caja unitaria de la referencia se toma la pendiente de la duración central y se interpone esta forma entre las dos tangentes. El máximo error de Taylor sobre $R\le R_e$ es $O(R_e^3m_0^{-1/3})=o(1)$. Los momentos de la norma del error sobre la parábola en cada caja son uniformes. Para pasar a la ventana se acota la norma del máximo de $C R^2$ errores mediante un momento de orden $q'\ge\max(q,2/\rho_0)$. El factor $R^{2/q'}$ queda absorbido por $R^{\rho_0}$. Así se usan los compactos fijos de la fuente en [44, §4].

## 2. Arranque y estimaciones gruesas

### 2.1. El acoplamiento en [44, §3]

Sea $Z$ una variable Poisson de media uno menos uno, de masas $p_j$. El umbral $J$ de masas $(j+1)p_j$ para $j\ge0$ está normalizado y tiene media $\mathbb E[Z(Z+1)]=1$. Dado $J=j>0$, al salir de $(-1,j)$ la probabilidad de terminar en $j$ es $1/(j+1)$ y el tiempo medio es $j$. Para $j=0$ se detiene en el acto. Por tanto la posición tiene ley $Z$ y el tiempo medio es uno. El intervalo simétrico de radio $1+j$ da momentos de todos los órdenes. La repetición con nuevos umbrales produce pares independientes por Markov fuerte, aunque en cada par haya dependencia entre tiempo y posición. Añadir uno a cada incremento y ubicar las marcas uniformemente dado su número produce la ley correcta de la fila.

Incluso hasta $C\ell^{21/20}\log^2\ell$ pasos, el fallo de la precisión $\ell^{56/100}$ de todos los tiempos en todas las filas de la banda tiene cota
$$
 C_q\ell^{1/20+21/20-(\,112/100-21/20\,)q}
             (\log\ell)^{2q+2}.
$$
Usé el momento $2q$ de la suma centrada hasta cada paso. El margen $112/100-21/20=7/100$ permite cualquier potencia de fallo. Para las oscilaciones del movimiento original en intervalos de tamaño $\ell^{56/100}$, reflexión en una cubierta de doble longitud da costo exponencial en $\ell^{6/100}$ al nivel $\ell^{31/100}$. Las cuentas unitarias y el cambio de la deriva dentro de cada unidad se incluyen en ese error. Los dos límites de la cuenta acumulada permiten intervalos cerrados, incluso degenerados. Sumando dos errores por fila se obtiene $C d\ell^{31/100}$ en el máximo libre, simultáneamente en los subintervalos de la caja determinista acoplada.

Para las visitas tomé $L=C_A\log\ell$. Con fallo arbitrario en cualquier ventana polinómica, cada intervalo de longitud $L$ tiene una marca interior por fila y cada intervalo de longitud $\le dL$ tiene $\le C dL$ marcas por fila. Se sigue por redondeo interior y exterior respectivamente y unión en la malla entera. La transformación de [44, (4a)] conserva las dos puntas, añade al menos $L$ a cada duración comprimida y mueve cada corte en $\le dL$. El coeficiente de compresión es positivo para $V\asymp d\ell$. Se pierden $\le2C dL$ marcas por fila. En unidades $s_d$, hasta $d=m_b$, los dos errores son de órdenes
$$
 O(\ell^{-19/100+1/30}),\qquad
 O_A(\ell^{-1/2+1/12}\log\ell).
$$
Ambos son $o(\ell^{-1/8})$. Las cuentas en toda la caja, el piso y la suma de oscilaciones gaussianas tienen momentos de crecimiento a lo sumo polinómico para cada orden fijo. Hölder permite por tanto [44, (5)] en $L^q$. La construcción sólo promete un acoplamiento por caja determinista. Al unir sobre cajas, primero se transfiere la probabilidad a la ley de los relojes.

### 2.2. Signos de [44, (6a)–(9)]

Para $v\le T=\ell^{21/20}\log^2\ell$ los extremos enteros se tratan por la cuenta precedente y la cola puntual de §1, con margen de dos unidades. En el signo superior se redondea hacia afuera, también si $v=0$. Para el inferior, usado en $v/d\asymp\ell$, se redondea hacia adentro y se resta el costo de visitas. El cambio de forma es $O(1+\sqrt d)$. Poniendo $x=v/(\theta d)$, el error variable de [44, (6c)] cuesta $K_{\log}\sqrt\theta\,d^{1/3}\sqrt x$. Su parte en $|\sqrt x-1|$ se absorbe por
$$
 \tfrac12\sqrt\theta\,d(\sqrt x-1)^2+
                       C K_{\log}^2\sqrt\theta\, d^{-1/3}.
$$
Para $v>T$ la cota simultánea de cuentas en toda fila, sumada en una partición de tiempo arbitraria, da
$$
 v+C_A(\sqrt{dv\log\ell}+d\log\ell)=v+o(v/\sqrt\theta)
$$
porque $v/(\theta d)\ge c\log^2\ell$. Queda espacio en la tangente aun descontando media pérdida cuadrática. Las uniones preceden a la elección de $\theta\asymp\ell$ y de los cortes. Los factores de comparabilidad y el grado de la ventana son fijos.

En altura superior a $m_b$, las $\lceil d/m_b\rceil$ partes equilibradas miden entre $m_b/3$ y $m_b$. En el signo alto se aplica la misma tangente a cualquier partición inducida por el camino. La convexidad de $(\sqrt x-1)^2$ con pesos proporcionales a las alturas retiene la pérdida global. El error por unidad de $d\sqrt\ell$ es $\le C K_{\log}m_b^{-2/3}=o(\ell^{-1/200})$. En el signo bajo, los cortes proporcionales producen una cadena con todas las visitas y conservan exactamente la forma. Con [44, (7)], el costo adicional en el signo alto se absorbe usando $|x-1|\le(\sqrt x-1)^2+2|\sqrt x-1|$. En particular
$$
 r_0^2 d^{2/3}\gg K_{\log}+\ell^{-1/200}d^{2/3}
                      \qquad(d\ge m_0).
$$
La desigualdad se mantiene con cualquier múltiplo positivo fijo del lado izquierdo. Éste es el margen que se necesita posteriormente en los bordes del dominio de pendientes.

## 3. Las cuatro pruebas en la base

En [44, §5] la distancia de (B) resulta del acoplamiento por ser la prueba 1-Lipschitz en el núcleo. Para (C), (U), (S) el costo por el mismo procedimiento es $\le6\ell^{-1/8}$, acoplando en el máximo independiente dos pares independientes. Si $D<\ell^\zeta$ con $\zeta=1/(100(h+1))$, la cota requerida con $C_*=2$ es al menos $2^{1-h}\ell^{-1/500-\zeta h}$. La potencia y el orden de las elecciones son suficientes aun para $h$ muy grande fijo.

Para $D\ge\ell^\zeta$ la unión de las cajas unitarias de §1 y el acoplamiento dan $\|K-p_0\|\le D/4$ con fallo de toda potencia en $\ell$ para cada ley. Desaparecen ambas colas y el efecto de suprimir opciones. En (S) queda el problema de la dependencia entre los dos rectángulos. Para un prefijo de $j$ filas y duración $v$ de un óptimo con visitas en la base, sumé [44, (6a)] en los dos trozos a pendiente $\theta=V/d$ y comparé con [44, (6b)] en el total. Resulta
$$
 (\sqrt v-\sqrt{\theta j})^2\le K_{\log}\ell d^{1/3},
 \qquad |v-\theta j|\le K_{\log}\ell d^{2/3},
$$
pues la suma de raíces es $\le2\sqrt V$. Las cotas son simultáneas en puntas y cortes y el radio polilogarítmico cabe en $\sqrt D/4$ en unidades espaciales propias. Para la referencia, la prueba de bisección de §5 da también el fallo requerido, en forma independiente del argumento real de [45]. Se aplica aquí la construcción con incrementos en tubos disjuntos de §5. En la discrepancia se resta de cada versión la misma prueba parabólica. Esto cancela cualquier nivel arbitrario de los perfiles, incluso si uno de los grupos tiene máximo interno muy bajo. El costo excepcional en esperanza se estima entonces por las normas de los errores de las tres muestras y Cauchy–Schwarz. Dado que $D\le R_e^2$, basta una potencia fija grande de $\ell^{-1}$ para cubrir el mínimo de la cota requerida. Este paso sólo prueba las cuatro distancias en la base. La probabilidad de desacoplamiento con $D$ lentamente creciente se obtiene por separado.

## 4. Amplificación de [45] sin pérdida inductiva de momentos

### 4.1. Qué se supone a cada altura

Fijé la primera altura eventual $m>m_b$ de fallo de la inducción. Para este análisis sólo necesito (B) y las comparaciones de centros a las alturas anteriores sobre **todo** $J_d$. En $m$ uso el centro provisional de altura $\lfloor m/2\rfloor$, o las variantes de [45, §1]. Por [43, (12)] desde $m_0$,
$$
 \frac{|A_d-a|}{\sqrt\ell}+\sqrt\ell\, |B_d-b|
 \le C A_0 C_* e_{m_0}(m_0^{-2/3}+m_0^{-1/3})
                         =o(\ell^{-1/200})
$$
para las alturas comparadas. También vale para la provisional en la ampliación de $J_m$ de radio $\ell r_0/100$. En esa ampliación se hace el análisis local con la provisional, incluso si se dispone de otros centros en $J_m$. Una variante perturbada requiere [44, (7)] como en el enunciado de [45].

El intervalo $[u_0/20,u_0]$ sólo requiere el traspaso por (B) a alturas **menores**. Para el signo alto se toma el máximo con perfiles constantes en el cuadrado de radio $\gamma\sqrt u$ de [45, (3)]. Para el bajo basta el punto $(0,0)$. Restar dos pruebas positivas a distancia uno da el traspaso de cola. Se puede también usar la parte negativa, cuya diferencia se controla por dos pruebas básicas. Primero se elige la potencia $P$ de [45, (4)] y luego $u_0$ suficientemente grande. En este intervalo la referencia tiene margen por los momentos de §1, por ejemplo con $\rho_0=1/4$. El error $C_{u_0} e_d$ es uniforme y el diámetro cabe en $R_c$ al hacer crecer $\ell$. La altura nueva nunca requiere ese traspaso.

Para $u\ge r_0^2d^{2/3}$ hasta $\ell^{L_0}$, con $L_0$ fijo, sirve §2.2. En la cola superior $V\ge0$ implica $\mathcal Z_{d,\lambda}(V)>0$ porque $A_d-\lambda B_d=\sqrt\lambda+o(\sqrt\ell)$ y $B_d>0$. El piso jamás produce la superación. En la cola inferior el piso sólo aumenta el valor. Por encima de $\ell^{L_0}$ el signo inferior es imposible tomando, por ejemplo, $L_0=20+10\nu$. En el signo superior la media del total de marcas disponible es $\le C\ell(d^2+d^{5/3}\sqrt u)\le u/4$ y se necesitarían por lo menos $u s_d$ marcas. Chernoff da holgura. En el rango restante de la base $d\le m_b$ la caja de radio $\gamma\sqrt u$ puede exceder $R_e$, pero tiene duración abarcadora $\le C\ell^{21/20}$ y todas las duraciones son comparables a $d\ell$. Se usa el mismo acoplamiento de §2.1. En $O(1+u)$ cuadrados unitarios la referencia tiene momentos uniformes respecto de la forma exacta, por cambio de pendiente. La forma está por debajo de la tangente original, suficiente para el signo superior sin expandir a orden dos en toda esa caja.

### 4.2. Potencia uniforme en la división por mitades

Para $d>m_b$ y $u_0\le u\le r_0^2 d^{2/3}$, separemos las dos mitades redondeadas $d_i$. Las dos puntas iniciales del ensayo de cola superior tienen módulo $\le\gamma r_0 d^{1/3}$, $\gamma=10^{-6}$. En el corte $z$, las proporciones $V_i/(d_i\lambda)$ factibles son $\le3$. Para $|z|>10^{-3}r_0 d^{1/3}$, [44, (8)] con las dos tangentes y sus centros da pérdida $\ge c z^2$ antes de los errores. Éstos son $o(r_0^2 d^{2/3})+o(1)(1+|z|)$, absorbibles por §2.2. Se razona aquí con el máximo crudo. Dentro del rango restante ambas bandas son viables con fallo arbitrario. Para cada mitad y cada punto central determinista de una caja de [45, §3],
$$
 |\mu_i-\lambda|\le(4+o(1))\lambda(10^{-3}+\gamma)r_0
                  <\ell r_0/20 .
$$
Incluso sumando el radio extra de $J_m$, el margen disponible desde $J_d$ hasta el borde de $J_{d_i}$ es $\ge\log(5/3)\ell r_0$. Todas las pendientes intermedias de [43, (3)] están por tanto autorizadas. Ningún paso requiere trasladar el centro ya ajustado de la altura nueva en el dominio extra.

En la zona central $v=u$, y en el anillo de inicio $a=2^k\sqrt u$ se usa $v=u+a^2/10$. Las tres coordenadas se cubren por un número absoluto de cajas de lado $\eta_1\sqrt v$. La constante $\eta_1$ se fija antes de $P$ para que las puntas en la carta de cada mitad quepan en radio $\gamma\sqrt{v/20}$. Los dos supremos positivos $Z_i$ sobre esos cuadrados son independientes para la caja fijada. El cociente de alturas $s_{d_i}(\mu_i)/s_d(\lambda)$ tiende uniformemente a $2^{-1/3}<0.80$. Al interponer la forma exacta, la pérdida en unidades del padre en la carta original es
$$
 \frac{4d/d_i}{(1+\sqrt{V_i/(d_i\lambda)})^2}\Delta_i^2,
                 \qquad (\Delta_1,\Delta_2)=(z-x,y-z).
$$
La pérdida en la nueva tangente, que entra con signo contrario, cuesta $\le C\eta_1^2v$. La corrección afín se estima con [43, (3)] en $d_i$, sumando el producto de la diferencia de pendientes por $V_i-V_i^*$. Cuesta $C e_{d_i}(1+\sqrt v)^2=o(v)$. Con [45, (5)] la suma de todos los errores se puede hacer $\le v/100$. Fuera de la zona central la media suma de los cuadrados de los dos desplazamientos es al menos $(1-\gamma)^2 a^2$. Así la superación exige $Z_1+Z_2>1.20v$. En la cola baja puntual basta concatenar en el único corte recto y repetir la cuenta con las partes negativas en cero.

Si ningún término pasa $1.10v$, ambos deben pasar $v/20$. Los cuadrados usados están contenidos en los necesarios para ambos niveles de la hipótesis. Por independencia de filas el costo por ensayo es
$$
 2(1.10v)^{-P}+(v/20)^{-2P}.
$$
La suma de $(u/v)^P$ en los anillos es acotada uniformemente para $P\ge2$. El número de cajas es fijo por anillo. Primero se absorbe el primer término al aumentar $P$, después el segundo al aumentar $u_0$. El fallo de potencia arbitraria cuesta menos que el margen restante porque $u$ en esta parte está acotado por una potencia fija de $\ell$. Esto prueba [45, (4)] por inducción interna sobre $d$ con **una sola potencia** $P$ en las dos mitades. La zona $[u_0/20,u_0]$ de §4.1 cubre el posible umbral menor. No se necesita independencia entre cajas ni se ha aplicado la hipótesis a un corte ya seleccionado.

### 4.3. De la cota puntual inferior al cuadrado

Para cada par en el compacto fijo se usan los redondeos prescritos en [45, §4] a distancias $n_j=\lfloor d/2^{j+2}\rfloor$ de los extremos. El bloque central mide $\le d/2+2$, los intermedios $n_j-n_{j+1}\ge n_{j+1}\ge m_0$ y los últimos están entre $m_0$ y $2m_0+1$. Como $d>m_b$, todos son de altura $l\le3d/5$. El costo espacial entre redondeos consecutivos es $O(2^{-2j/3})$ en unidades del padre, acotado en las del bloque. La pendiente de duración efectiva se aparta de $\lambda$ en $\le C\ell l^{-1/3}=o(\ell r_0)$ y pertenece a $J_l$. Para cada pareja fija se usa [43, (4)] y la cola puntual en cero. Las dos puntas exteriores aún variables se pagan por el acoplamiento en la base.

Por nivel hay a lo sumo $C2^{4j/3}$ parejas. El máximo de los costos negativos en norma $L^q$ recibe el factor $2^{4j/(3q)}$. Se concatenan cadenas de visita en el acierto común de viabilidad y se cambia al centro del padre por [43, (12)] o por comparación con la semialtura. Una perturbación $o(1)$ en unidades del padre cuesta por bloque, en sus unidades, $o(1)((l/d)^{2/3}+(l/d)^{1/3})$. Al volver a las unidades del padre queda la serie $\sum_j2^{-j/3+4j/(3q)}$, convergente para $q>4$. El fallo se paga con el piso. Para momentos de orden menor basta aumentar $q$. La unión se hace entre parejas de cada nivel, sin multiplicar el número de secuencias de cortes.

Por último, en [45, §5] el desplazamiento desde la carta original a la central de una caja unitaria es $O(\ell R_e m_0^{-1/3})=o(\ell r_0)$. Se aplica la cota local con la provisional en la carta nueva y [43, (3)] en la semialtura a las dos pendientes. Con los centros comparados se pagan
$$
 C e_m(1+R)+C e_m(1+R)^2+C R^3m^{-1/3}
$$
por la conversión inicial a la provisional, las correcciones entre cartas y la referencia. Para la variante de [45, §1] el primer costo queda acotado por hipótesis. Los demás son $o(1)$ hasta $R_e$. La unión de §1 da [45, (2)]. Para una altura anterior se repite el argumento tomándola como techo, con su propia ampliación de pendientes. Las constantes de los momentos se pueden tomar independientes de $A_0,C_*$ una vez que $\ell$ supera los umbrales que sí dependen de ellos.

## 5. Cortes elegidos con los relojes

### 5.1. Orden y prueba browniana previa a la inducción

En [46, §2] el mínimo de dos secuencias de cortes contiene en cada fila el intervalo de la menor punta derecha prolongado a la izquierda, el máximo contiene el de la mayor izquierda prolongado a la derecha. Se conservan la positividad de las cuentas y la suma de pesos, ya que la cuenta es $N(t_j)-N(t_{j-1}-)$ con la convención acumulada adecuada. Los intervalos de longitud cero tampoco presentan duplicación entre filas. El conjunto de óptimos viables es compacto y estable bajo mínimo y máximo. Las extremas en todas las coordenadas se obtienen reuniendo un número finito de testigos. Para problemas con extremos ordenados se conservan los valores óptimos al tomar mínimo y máximo, pues se conserva su suma y las dos fronteras. Se ordenan las dos extremas del mismo tipo. Toda restricción de óptimo es óptima entre sus puntas, por sustitución. Para la referencia la prueba usa sólo la aditividad de incrementos y la continuidad.

Verifiqué de forma separada el argumento de [44, §4] para que la base no dependa de [45]. En un nodo de $l$ filas, nivel $k$ de la bisección equilibrada de $d$, hay $\le C(1+r)2^{2k/3}$ puntos por punta en la malla de paso $\lambda l^{2/3}$. Para $1\le r\le d^{1/12}$ el lema 9.3 citado en §1 da costo total acotado por
$$
 C(1+r)^2 \sum_{k\ge0}2^{7k/3}
      \exp(-c r^{3/4}(k+1)^{3/2})\le C_A r^{-A}.
$$
Sólo se ensayan parejas deterministas de duración entre $\lambda l/4$ y $4\lambda l$. Para descender un nodo de tamaño $l\ge C_3 r^3(k+1)^6$, la suma del efecto de los desvíos anteriores sobre la pendiente está acotada por $C\lambda r(k+1)^2 l^{-1/3}$. Se hace $<\lambda/8$ fijando $C_3$ grande. Ambos redondeos en el mismo sentido entran en el ensayo y su paso se absorbe en la cota de desvío. El radio inicial de malla se fija por la suma convergente de $(k+1)^2 2^{-2k/3}$. La constante local en el desvío se elige independientemente del radio, que sólo entra en el prefactor de fallo.

En un nodo detenido se usa monotonía temporal, con costo $\le C\lambda r^3(1+\log d)^6=O(rw_d)$ en el rango de $r$. Más allá de $d^{1/12}$ se aumenta la potencia de fallo en ese tope y se usa el límite determinista $O(d^{1/3})$ en unidades $w_d$. Esto basta para la localización browniana de la base para todo radio necesario.

### 5.2. Mitad de un tramo determinista en la ley de visitas

En [46, §3] se necesita la mitad de **cada** tramo de $l\ge d_*=\lceil\ell^{1/200}\rceil$ filas con las pendientes admitidas allí. Para $l>m_b$ ambas mitades tienen centros comparables a la pendiente original, aun a distancia $\ell r_0/20$ de $J_l$. El cambio de pendiente al centro de cada intervalo unitario de cortes con $|z|\le10^{-3} r_0 l^{1/3}$ cuesta $\le\ell r_0/20$, dentro del margen de ambas mitades. Se usa el mismo centro crudo de la primera mitad en las dos. El costo del traslado en la segunda es $\le C e_{l_2}(1+|z|)$ en unidades del total, por [43, (12)]. La cuenta de §4.2 con ancho unitario y los momentos de [45, (2)] en las mitades dan en cada intervalo
$$
  \text{valor centrado}\le -c z^2+C+Y,\qquad
                       \|Y\|_{L^p}\le C_p.
$$
Para el resto de los cortes [44, (8)] da directamente la pérdida cuadrática. La parte negativa del valor en el corte recto tiene momentos por [45, (2)] en las dos mitades salvo inviabilidad, que se paga aparte. Para $|z|\ge r$ se compara con el testigo recto al nivel $-c r^2/2$ y se suma $C_p\sum_{j\ge r-1}(1+j)^{-2p}$ con ajuste en radios pequeños. El resultado cubre todos los óptimos.

Para $d_*\le l\le m_b$, incluso bajo $m_0$, no hay que suponer las cotas inductivas en ninguna de las dos mitades. Sus alturas son $\ge d_*/3$ y las pendientes de las cajas centrales son comparables a $\ell$. El argumento de §2.1 vale directamente en esas cajas deterministas por la cota de longitud física, con error en unidades del total
$$
 C l^{2/3}\ell^{-19/100}+C_A l^{5/3}\ell^{-1/2}\log\ell=o(1).
$$
La referencia en cada carta nueva se estima en un compacto fijo. Para $|z|>c_1l^{1/3}$ con $c_1>0$ pequeño fijo, [44, (6a)] descuenta $c l^{2/3}$ en unidades normalizadas, superior al error polilogarítmico ya para $l=d_*$. Para minorar el valor en el corte recto se usa el acoplamiento de §2.1 y la cola baja de la referencia en las dos mitades. El resultado de [46, (2)] es por pareja determinista y se transfiere a la ley real antes de cualquier unión.

### 5.3. Mallas y dos filas interiores

En [46, §4] tomé $0<\beta<\min(\zeta,10^{-5}/\nu)$ y $1\le r\le\ell^{1/10000}$. Todas las mallas se fijan antes de revelar los caminos. El número de parejas del nivel $k$ es $\le C r^2 2^{7k/3}$. El fallo de la cota local $C r2^{\beta k}\mu l^{2/3}$ se suma con un momento $p$ tal que $p\beta>7/3$ y $p>q+2$ para obtener $C_q r^{-q}$. Sólo se incluyen pendientes admisibles. La suma geométrica de los cambios de pendiente de los antecesores, dividida por $C\mu$, y el error de redondeo en las mismas unidades se controlan por
$$
 r2^{\beta k}l^{-1/3}
   \le C\ell^{1/10000+10^{-5}-1/600}=o(r_0).
$$
Como la pendiente original dista a lo sumo $\ell r_0/100$ de $J_d$, los dos redondeos quedan en el ensayo de radio $\ell r_0/20$ de $J_l$, o bien en $[\ell/3,3\ell]$ para $l<m_0$. La suma de desplazamientos, ahora con factores $2^{-k(2/3-\beta)}$, cubre las puntas reales en las mallas elegidas. La trayectoria mínima de la pareja redondeada hacia abajo y la máxima de la pareja redondeada hacia arriba encierran todo óptimo entre las puntas reales. Éste es el paso que legitima la bisección en extremos adaptativos.

Las correcciones lineales por nivel tienen norma $O(r2^{-k(2/3-\beta)})$ y constante de Lipschitz $O(r2^{k(1/3+\beta)})$ en el tiempo de fila dividido por $d$. Sumando el mínimo de ambas cotas de incremento antes y después de $2^k\asymp s^{-1}$ se obtiene $C r s^{2/3-\beta}$. En los nodos terminales la duración sigue acotada por $C\mu d_*$ gracias al último desvío. El error de monotonía $C d_*/d^{2/3}$ cabe en $C(d_{**}/d)^{2/3-\beta}$ pues $d_{**}=\lceil\ell^{1/100}\rceil$. El cociente restante en [46, (1)] es a lo sumo polinómico determinísticamente, lo que permite pasar del tope de $r$ a cualquier momento fijo aumentando la potencia de fallo.

Para dos cortes interiores y extremos variables una resta entre trayectorias extremas diferentes no controlaría los incrementos de una misma trayectoria. En [46, §5] verifiqué la segunda construcción. Se cubren desde el inicio las posiciones de todas las rectas con las mismas mallas de paso $\lambda l^{2/3}$. Se multiplica el radio local por $R^{\chi'}$, $0<\chi'<\min(\chi,1/10)$, y se agrega $CRw_d$ a la cubierta de cada punta. El costo de cardinalidad se absorbe con $R^{2+(2-p)\chi'}$ tomando $p$ grande. Para $r\le\ell^{1/20000}$ se tiene $rR^{\chi'}\le\ell^{1/10000}$. Las pendientes originales cambian en $O(\ell R_e d^{-1/3})=o(\ell r_0)$ y el cálculo anterior se conserva. Se obtiene [46, (4)] simultáneamente para los extremos y filas del enunciado. Para escoger un mayorante medible basta ensayar radios diádicos hasta el tope, tomar el primero en que pasan todas las pruebas de las mallas y, en su defecto, el tope polinómico determinista. El suceso de no haber obtenido un radio hasta cierto nivel implica el fallo en ese nivel. Esto basta para los momentos sin exigir que los sucesos de éxito estén anidados.

### 5.4. Copias

Para rectángulos fijados basta ensayar las dos parejas diagonales por rectángulo. El orden probado en §5.1 encierra entre ellas los cortes necesarios. Dos haces de interpolantes con hueco $\sqrt D$ en ambas puntas conservan ese hueco en cada fila. Al pasar de posiciones de corte a intervalos horizontales se agrega un paso $O(d^{-1/3})$ en unidades espaciales propias. Para $D$ grande caben tubos deterministas de radio $\sqrt D/4$, disjuntos por fila. En cada copia se guardan las marcas o incrementos del tubo pertinente del ambiente inicial y se rellenan los demás con ruido nuevo independiente. Las copias son mutuamente independientes porque las partes conservadas son disjuntas. Si los óptimos están encerrados en el original y en la copia correspondiente, las restricciones coinciden en todo el rectángulo. Se suma el fallo en las realizaciones pertinentes, incluida la viabilidad. El costo es $C_q(1+D)^{-q}$ por pareja, también en $D$ acotado aumentando la constante. Para la base de §3 basta allí el radio polilogarítmico real. Para todas las alturas y radios ahora sirve [46, (1)]. En particular en [51] los rectángulos del último tramo se fijan antes del muestreo y se suman las probabilidades sobre las listas deterministas.

## 6. Regularidad y unidad de muestreo en [47]

Con $t\in(0,1/4)$ fijo, $l=\lfloor tm\rfloor$ satisface $l\gg m_0,d_{**}$ para $m>m_b$ y $\ell$ grande. Por [46, (4)] el corte queda a distancia $O(t^{2/3-2\chi})$ de la punta en las unidades del padre, con fallo $O_q(t^q)$ al exigir $Z'\le t^{-\chi}$ y usar un momento suficientemente alto. Mover la salida en $t^{2/3}$ conservando el corte exige una ventana de tamaño $O(t^{-2\chi})$ en las unidades de $l$. Bastan $O(t^{-2/3})$ ventanas deterministas para el compacto de salidas. [45, (2)] con exponente $1/4$ da por ventana costo $O(t^{-\chi/2})$ en cada norma fija para el error parabólico. Se absorbe la unión al nivel $t^{-2\chi}$ con un momento alto. El valor total, incluida la parábola, está acotado por $C t^{-4\chi}$. El cambio de centro cuesta $O(e_l(1+t^{-2\chi}))$ allí por [43, (12)] con la altura actual o la provisional. Para una perturbación $o(1)$ basta quitarla en el compacto del padre.

La concatenación con las mismas filas iniciales conserva el centro aditivo y da pérdida $O(t^{1/3-4\chi})$ en el padre. Intercambiar las dos salidas y repetir en la otra punta da el módulo de [47, (1)]. Es importante tomar primero $\ell$ grande con $t$ fijo. La prueba es simultánea en los cortes por la cubierta determinista y el evento común de viabilidad.

Para [47, (2)] entra **además** (B) a la altura que produce el perfil. Normalizando $\max f=0$, la norma de la salida está acotada por la del núcleo y su módulo por el de la segunda coordenada. Las interpolaciones son tensas y el error uniforme tiende a cero en probabilidad. Frente a cada $g$ de soporte finito la rampa de [29, (4)] identifica la ley del máximo en los dos límites. Con $g(y_i)=-u_i$ se obtienen todas las distribuciones conjuntas de una salida. El argumento por sucesiones incluye $f$ variable. Se acoplan las interpolaciones y se desintegran las leyes de las filas dadas esas interpolaciones. Para medir la distancia de dos perfiles reales semicontinuos superiores en un compacto se puede tomar el supremo de las diferencias absolutas de sus máximos en subintervalos cerrados de extremos en un denso numerable con las puntas incluidas. La igualdad se sigue estrechando hacia cada punto y usando semicontinuidad. Se evita así exigir separabilidad en norma del espacio entero de perfiles crudos. La aproximación es para una entrada por vez. Al fijar otros datos debe conservarse la ley de la franja.

## 7. Ventanas para productos y variación con signo

### 7.1. Reunión al tope exterior de [48]

El cambio de unidades de una pieza de fracción $\tau$ es $\tau^{1/3}$ en altura y $\tau^{2/3}$ en espacio. La referencia parabólica en el producto es $-(y-x)^2/\tau$. En [48, (1)] se tiene
$$
 8 W\kappa^{2/3}\le 8\ell^{1/20000+1/90000}=o(R_e),
 \qquad \kappa W^{\rho_0}=o(W^2)
$$
con margen de potencia. El costo del traslado de centro de la pieza en su ventana propia es a lo sumo $A e_{t_i}(1+R_e)=o(1)$ para $A$ fijo. Aplicando [45, (2)] o la referencia en esa ventana y multiplicando por $\tau^{1/3}$ se obtiene exactamente el factor $\tau^{(1-2\rho_0)/3} T^{\rho_0}$ de [48, (4)].

Escribiendo $v_i=x_i-l_i$ con $v_0=v_b=0$, la suma de las energías menos la de la recta es $\sum_i (v_i-v_{i-1})^2/\tau_i$, pues el término mixto telescopa. Cauchy–Schwarz antes y después de $j$ da $v_j^2/[r_j(1-r_j)]$. Tras reunir grupos homogéneos con los mismos dos coeficientes de centro, la suma de las normas de error es $\le W^2/100$ con fallo de cualquier potencia, por Minkowski y Markov. Como $R=o(W)$, comparar con las rectas de las mismas puntas expulsa todo corte restante de módulo mayor que $W/3$. En cada grupo reunido se aplican las esquinas diagonales de §5 a ese cuadrado, con margen $\gtrsim W$ en unidades propias. La unión sobre $\le\kappa$ grupos no afecta el carácter arbitrario de la potencia de fallo.

En el acierto común de viabilidad y localización cada óptimo reunido se puede realizar con sus cortes intermedios en $[-W,W]$. La desigualdad inversa es la de la composición cruda de [44, (2)]. Se puede acoplar todo el argumento usando las filas subyacentes de los factores de la misma naturaleza. Tras quitar $\max f+\max g$ a los dos valores, sus segundas normas son a lo sumo polinómicas por [48, (4)], evaluando para minorar en los dos máximos de entrada y sus cortes rectos. Se paga Cauchy–Schwarz en el fallo. Para dos máximos independientes se acota el cambio por la suma de los dos cambios individuales, lo que permite quitar constantes diferentes en cada producto. Todo es uniforme en el umbral. Esta reunión sólo se usa con la precisión de potencia arbitraria en $W$.

### 7.2. Una posición, dos copias y flancos fijos

En [48, §3] se fijan todos los factores salvo $j$. Las opciones anteriores y las que tocan algún corte $|x_i|\ge T$ son familias cerradas, con doble inclusión posible en la frontera. Maximizar en cada lado produce perfiles semicontinuos superiores que se reúnen por máximo. El contacto con el tope se incluye también en una punta interna de $j$. La opción nueva puede ser vacía. Un testigo del valor parabólico global se elige **antes** de los exteriores. Si éstos pasan las cotas indicadas al nivel $T^2/(100b)$, toda alternativa nueva frente a $\pi_j$ pierde al menos
$$
 4(T-R)^2-2T^2/100\ge T^2/2,\qquad T\ge4R .
$$
La misma conclusión persiste pagando $4T$ adicional con $T\ge20+4R$ para las inclinaciones de [50]. El testigo inferior sigue siendo el de la prueba sin inclinación.

En unidades propias se toman $r=4T\tau^{-2/3}$ y $D=T^2\tau^{-1/3}/2$, con $D\le r^2$. El costo de (U) en el acierto tras volver a las unidades comunes es
$$
 C e B_2\,\tau^{(1-2p+(1-2\rho)h)/3}
                       T^{p-(2-\rho)h}.
$$
En el fallo se paga dos veces (B) con factor de escala $\tau^{(1-2p)/3}$. El fallo es exterior a la pieza y tiene probabilidad $\le C_q b^{q+1}T^{-(2-\rho_0)q}$ por la unión y [48, (4)]. La misma cuenta controla el valor absoluto de la diferencia condicional ya integrada en $j$. Para $T$ diádico hasta $W$, ambos términos se suman con las condiciones de [48, §4], incluido el último paso truncado. Una cota de probabilidad de fallo usada directamente para sustituir la diferencia de leyes perdería el factor $e$.

En dos copias se condiciona en los dos exteriores y se cambia la ley en **ambas** posiciones. Para reemplazar las versiones grande y pequeña de una de ellas se descompone la diferencia cambiando primero su ley y luego la ley de la otra. En la segunda variación se acoplan los umbrales inducidos por el mismo núcleo antes y después de la supresión. El término extra es como máximo dos veces la cota básica de la otra copia por la probabilidad de discrepancia, según [39, (6)]. Esta probabilidad está acotada por [39, (4)] en la pieza al nivel $D/3$. Repitiendo para la segunda supresión se obtiene [48, §4].

**Convención sobre las constantes.** La absorción de ese término extra en el primer término de [48, (7)] usa $B_2\ge B_1$, como indica [48, §4]. La fórmula [48, (6)] por sí sola permite constantes en cualquier orden. Siempre se puede tomar $\max(B_1,B_2)$ como nueva constante fuerte. En la aplicación a las dos copias de [49, §2] ambas son iguales en [49, (1)]. No hay pérdida dependiente de $k$ o de $C_*$ en esa absorción. Para la prueba negativa se agrega el costo de la media mediante la identidad de las partes positiva y negativa.

La mejora [48, (9)–(10)] es posterior al límite en $\ell$ con $T$ fijo, número acotado de factores y fracciones de límites positivos. En cada exterior se cubre con $O((1+T)^2\tau_i^{-4/3})$ cajas unitarias de sus propias coordenadas. Restar la tangente en la caja cambia sólo los perfiles y una constante y cuesta un error parabólico acotado. Para la condición superior se usa (B) y la rampa de anchura uno en el máximo de esa caja, para la inferior sólo el testigo puntual. En cada compacto propio fijo la referencia se aproxima uniformemente a la hoja. La estacionariedad del residuo de §1 elimina la distancia entre los centros de las dos coordenadas. El nivel es de orden $T^2/(b\tau_i^{1/3})$ salvo constantes. Para $b$ acotado, después de la unión basta $C b(1+\kappa)^2(1+T)^2 e^{-c T^2}$ en límite superior. Con las fracciones fijadas, la serie de [48, (8)] domina la suma sobre niveles y permite usar esta mejora en cada nivel por separado. No se aplica el límite de compactos a una lista de fracciones que decrezcan con $\ell$.

## 8. Cierre de centros de [43] y [50]

Fijé $\lambda\in J_m$. Para $t=i+j\le m$, $t>m_b$, $1/4\le i/j\le4$, los dos sumandos son menores que $m$ y tienen fracciones entre $1/5$ y $4/5$. Para $z=0,1$ escribí la suma centrada en los centros propios, con inclinación $q(x-\tau z)$, $\tau=i/t$. Hasta radio 32 se telescopan dos expectativas condicionando en la otra pieza. El costo es $C e_t$ por (B). Desde allí a $W$ vale §7 con $B_1=1,B_2=C_*$ y $e=e_t$. Así
$$
  \sup_{|q|\le1}|\Psi_t(q)-\Psi_t^B(q)|\le C C_* e_t
$$
con $C$ independiente de $A_0,C_*$. Para recuperar la media **cruda** al restituir los centros se puede utilizar la misma provisional de altura $\lfloor t/2\rfloor$ en ambas bandas y en el total, por [43, (12)] en las alturas menores. En el acierto se cancela ese centro aditivo. Alternativamente §5 en el par de puntas fijas da un óptimo con corte en la ventana con fallo arbitrario. Las cuentas, el piso y las oscilaciones gaussianas dan los momentos crudos polinómicos en el fallo. Esta verificación no presupone control del centro candidato cuando $t=m$.

En cada subsucesión con $\tau\to\tau_0$, la referencia en compactos converge a dos hojas independientes de escalas $\tau_0^{1/3}$ y $(1-\tau_0)^{1/3}$. En el anillo $T\le |x|\le 2T$ la diferencia determinista frente a $x=\tau z$ es $\le-cT^2$ para $T\ge32$ y $|q|\le1$. El momento $k$ suficientemente grande de los errores en el anillo y en el testigo da cota $C_k T^{k\rho_0-2(k-1)}$ al exceso positivo esperado, sumable sobre radios diádicos. Para las hojas sirve §1. Al pasar a la recta, la suma de los dos residuos es estacionaria en $x$ por independencia. La parte determinista inclinada es
$$
 -z^2-\frac{(x-\tau_0 z-\tau_0(1-\tau_0)q/2)^2}
                      {\tau_0(1-\tau_0)}
      +\frac{\tau_0(1-\tau_0)}4q^2 .
$$
Así [50, (3)] se obtiene por subsucesiones y por la comparación anterior vale también para $\Psi_t$ a cada $q$ fijo. El signo y el factor $1/4$ son relevantes.

Para $0<|q|\le r\le1$ la pendiente secante de $\Psi_t$ desde cero queda entre las secantes a $-r$ y $r$. Por tanto para cualquier $C_0$ fijo,
$$
 \limsup_{\ell\to\infty}
 \sup_{|q|\le C_0 e_t}\frac{|\Psi_t(q)-\Psi_t(0)|}{e_t}
 \le C_0 r/16.
$$
En esta fórmula se puede tomar el supremo también en los índices del paso. Se fija $r$, se pasa al límite y se manda $r$ a cero. Para restituir los centros el coeficiente es $q=(w_t/s_t)(V_i-V_j)$, acotado por $C A_0 C_* e_t$ según [43, (12)] en sumandos menores. La parte que queda al nivel $z$ es $w_t z(iV_i+jV_j)/t$ en crudo. Se puede pagar $\le e_t$ por la inclinación una vez fijados $A_0,C_*$. Usando en $t$ sólo las medias en $z=0,1$ se obtienen [50, (5)] para $tU_t,tV_t$ con constante $C_1 C_*$ y $C_1$ independiente de ambas constantes inductivas. Si $t\le m_b$ estas diferencias aditivas son cero.

Verifiqué el paso entero de [43, §3]. Con $u=\lfloor m/6\rfloor$, la reflexión de $k\in[u,3u]$ en la construcción de esa sección usa dos descomposiciones de $2k\le m$ con sumandos en $[u,3u]$. Tras quitar la recta por los dos extremos el mayor residuo $M$ cumple $M\le E+M/2$. La relación en $2u$ acota el término independiente por $3E$. Las tres partes equilibradas de $j\in[m/2,m]$ están en ese intervalo y las dos sumas son admisibles. El error respecto de la parte lineal es $\le3(2E+3E)+2E=17E$. Se aplica por separado con $E=C_1 C_* e_m s_m$ y $E=C_1 C_*e_m m s_m/w_m$. Ambos topes son crecientes con $m$. Se repite esta deducción en cada altura menor a la pendiente fijada para obtener la **misma cota mejorada** de [43, (11)] antes de duplicar. Las series para (12) tienen razones $2^{\xi-2/3}$ y $2^{\xi-1/3}$. El anidamiento de los dominios conserva $\lambda$ en toda la cuenta. De este modo se fija $A_0$ independientemente de $C_*$ y se evita multiplicar el tope de partida por la constante de la progresión.

## 9. Propagación en diámetro y en las pruebas fuertes

### 9.1. Ventanas grandes de [51]

Con los centros de la altura actual ya comparados por §8, el paso de cada banda o grupo a su centro común cuesta en sus unidades $J(d)\le A_0 C_* e_d$ por [43, (12)]. [39, §4] se usa para **ese desplazamiento**. La norma en diámetro $r$ es $\le J(d)r=o(1)$ hasta $R_e$. Sus efectos en las pruebas fuertes se multiplican por el fallo de una ley cuando $D$ domina la norma, y para los otros $D$ se usa Lipschitz. Como $p\ge1$ y $\rho_0\le\rho$, las constantes de [51, (3)] son uniformes en $d,r$.

En [51, §2] para $k=\lceil R^{12}\rceil$ las alturas son $\gtrsim\ell^{1/20-12/10^6}\gg m_0$ y $\kappa\le C\ell^{12/10^6}<\ell^{1/60000}$. Tras telescopar al tope $W$ se reúne cada lado puro. Sólo entonces se usan $b\le3$ y $T=8R$ en [48, (7)–(8)]. La pérdida del segundo término es $\le C e_m R^{9p-(2-\rho_0)q}$ porque $\tau\asymp R^{-12}$. El primer término tiene $\lambda_h>0$. Queda el costo anunciado $\le C e_m R^{-100}$ por cambio. El intervalo de trabajo propio tiene longitud $O(R^9)=o(R_e)$. Queda al menos un flanco de altura $l\ge m/3$. Se puede reflejar el tiempo e invertir las filas, intercambiando las puntas, sin alterar las duraciones ni los incrementos en ley.

Para $L=8d$ o $L=\lceil dR^{3/4}\rceil$, en las unidades espaciales de $L$ la contribución de la recta del flanco es $O(R(L/m)^{1/3})=o(1)$ al crecer $R$. El término de [46, (4)] es $\le C Z'(Rl/L)^\chi$ pues $L\gg d_{**}$. Con $\chi=10^{-5}$ y $Z'\le R^{1/1000}$ resulta la potencia $1/1000+13\chi<1/400=\delta/2$. El fallo cuesta $C_A R^{-A}$ para el orden fijo elegido. Para el primer $L$ el error de las parábolas terminales se controla simultáneamente al nivel $R^{1/100}$, pues $9\rho_0<1/100$. Conservar el corte y reemplazar el tramo final da la desigualdad de [51, §3] para $F(x)-F(y)$. Con $D=R^{1/20}$ y $\delta=1/200$, comparar cada pareja activa con $(y,y)$ da
$$
 |x-y|^2\le R^{1/20}+\tfrac18(|x-y|+R^\delta)^2+2R^{1/100},
$$
suficiente para [51, (7)]. El otro perfil puede tener huecos.

Para el segundo $L$ se usan intervalos terminales deterministas. Al ir a las unidades de $L$, la escala espacial se divide por $(L/d)^{2/3}\asymp R^{1/2}$, la altura por $(L/d)^{1/3}\asymp R^{1/4}$. Tras ampliar los intervalos de partida, los diámetros conjuntos son $O(R^\delta)$ y los huecos $\gtrsim R^{1/10}$. Las copias de §5.4 se construyen independientemente del perfil anterior a esas $L$ filas y del flanco opuesto. La identidad con los ensayos de los óptimos completos se usa quitando el fallo al final. Condicionalmente a $(F_0,G)$ las nuevas pruebas son independientes. Los traslados afines de la franja caben en los perfiles.

Un intervalo de longitud $2D$ en altura tiene longitud $\le u=C R^{-1/5}$ en las unidades propias de $L$. En [38, (1)] las distancias entre centros de las cajas unitarias son $\le C R^\delta=o(L^{1/3})$, y $L$ domina las potencias fijas de $\log(1/u)$. Con el traspaso de (B) a esa altura anterior se paga
$$
 C R^{2\delta-2/25}(\log R)^C+
                         C R^{-1000+\delta p+1/5}=o(1),
$$
pues $e_L\le\ell^{-1/1000}\le R^{-1000}$. Para $R$ grande la probabilidad es $\le1/2$. Si los $\lfloor R^{1/10}\rfloor$ máximos independientes caben en algún intervalo de longitud $D$, todos salvo el primero caen en un intervalo de longitud $2D$ determinado por el primero. Esto cuesta $\le 2^{1-\lfloor R^{1/10}\rfloor}$. La prueba evita condicionar en el nivel aleatorio $v$ o en el acierto de localización.

Si una componente de celdas activas tuviera diámetro $>R^{3/4}$, el espaciado $2R^{3/5}$ entre comienzos permite la lista anterior porque $1/10+3/5<3/4$. Cada tramo de longitud $10R^{1/2}$ del interior contiene una celda activa completa por la regla de huecos de cuatro índices. Se une sobre los posibles inicios deterministas, en número $O(R^9)$. La ampliación de las segundas coordenadas en $R^{1/4}$ conserva huecos mayores que $\sqrt D$. Por [42, (1)] se cobra a lo sumo el lado derecho de [51, (10)] por posición. En esa regla se conserva un grupo de máximo global al desprender extremos, de modo que se preserva el margen cruzado. El evento de la cubierta sólo depende de exteriores a la pieza variada. En sus fallos se dispone de (B) condicional. Finalmente $9p-(1/20-9\rho)h<0$ y $21+3p/4<p$. El umbral $R_0$ se fija sin usar los parámetros de la subdivisión de [54].

### 9.2. Propagación de [49]

La saturación por encima de $R_c$ usa [39, (9)], válida por §§1–5. En efecto $e_m R_c^p\ge\ell^{8/1000}$ domina $C R_e^{\rho_0}$ y el fallo tiene exponente suficiente también para las pruebas fuertes. Por debajo de $R_c$, con $X=D/R^\rho>\Lambda$, se consideran $k$ partes equilibradas con $k$ fijo. En [49, (1)] la constante multiplicativa de $C_* e_m$ puede depender de $A_0$ y de los exponentes y se toma independiente de $k,C_*$ por el mismo cálculo de traslado de §9.1. El costo de reducir de $W$ a $8R$ relativo a $\mathcal E=C_*e_m R^p(1+X)^{-h}$ es
$$
 C k^{1-\lambda_h}+C_{q,k}\Lambda^{h-q}+o(1)
$$
por §7, pues $X\le R^{2-\rho}\le R^{2-\rho_0}$. Así la reducción de diámetro es válida también en la diferencia de una ley común contra el par independiente de (S).

Para cambiar la posición $j$ se fijan los exteriores, ya acoplados con las copias en (S). El fallo de [49, (3)] cuesta $C_{q,k} X^{-q}$ por los momentos. En el acierto el error en el valor parabólico al atravesar los exteriores es $\le\gamma D$ por cada ensayo, con $\gamma=10^{-4}$. Esto deja los márgenes para ambos signos de (C) y para (U). En (S) las envolventes interpoladas engrosadas en $\delta\sqrt D$, $\delta=1/10$, mantienen huecos $\ge(1-2\delta)\sqrt D$ incluso junto a las puntas extremas. El fallo del acoplamiento de sus rectángulos tiene el mismo orden por §5.4. Son rectángulos deterministas y los acoplamientos se toman independientes por posición. La pieza $j$ conserva su ley.

Una opción eliminada del mismo grupo toca la clausura exterior de un corredor en algún corte y pierde al menos $4\delta^2D$ por la energía. Los cruces pierden al menos $D$ frente al testigo global. Se conservan las rectas de los testigos internos. Se puede por tanto suprimir con margen $(4\delta^2-2\gamma)D$ en el ensayo común y respecto del máximo **interno propio** en cada ensayo de las copias. Tras las supresiones, los perfiles son idénticos en el ambiente común y la copia correspondiente. Sus huecos en unidades propias son $\ge(1-2\delta)\sqrt D\,\tau_j^{-2/3}\ge\sqrt{D'}$ para $D'=10^{-2}D\tau_j^{-1/3}$. El margen cruzado permanece. Vale (S) en la pieza con ese $D'$ y $r=16R\tau_j^{-2/3}$. El posible cambio de umbral en la otra copia se cobra como en §7.2.

Cada costo fuerte relativo es $O(\tau_j^{\lambda_h})$ por $D'/r^\rho=c X\tau_j^{-(1-2\rho)/3}$. En los fallos se paga la prueba básica condicional. Sumando resulta la misma forma de cota relativa anterior. Se fija $q>h$ suficientemente grande, luego $k$ porque $\lambda_h>1$, después $\Lambda$ y finalmente $C_*\ge3(1+\Lambda)^h$. Para $X\le\Lambda$ bastan tres costos básicos. El orden es compatible con §8 y con la elección posterior de $R_0$.

## 10. Subproductos, centros candidatos y cierre uniforme

### 10.1. Qué se necesita de [52]–[53]

Para una franja real de altura $d_i<m$ con cambio afín de tamaño $J_i\le A e_{d_i}$, las pruebas de [52, §1] cuestan $C E_i$ por el factor de diámetro y el de margen correspondientes, donde $E_i=e_{d_i}+J_i$. La constante es independiente de $A$ porque $J_i R_e=o(1)$ una vez fijado $A$. Los momentos de las leyes trasladadas tienen la misma uniformidad. Se conserva $E_i$ en las cuentas, incluso cuando $A$ pueda crecer al modificar parámetros después del límite en $\ell$.

En [52, §2] con fracciones de límites positivos y tope $T$ fijo, las seminormas de las posiciones variadas de [29, (5)] son $O_{T,A,\{\tau_j\}}(e_m)$. Los separadores inmediatamente posteriores tienen filas que tienden a infinito y escala común con factores acotados y separados de cero. La tensión de la referencia se verificó en §1. Por [29, (6)] el resto de la expansión es $o(e_m)$ en esa ventana. Comparar los errores a $T$ y $W$ telescopando los dos productos en el mismo orden permite usar §7.2 tanto en el cambio de todas las posiciones del producto como en cada variación individual. Se obtiene después de dividir por $e_m$ un límite superior que se anula al enviar $T$ a infinito. La compacidad en variación total de [28] sólo se usa en intervalos fijos.

En [52, §3] el flanco hasta la punta viene de una única franja. Para $M=(\gamma^0/\tau^0)^{1/3}$ fijo, $T=\log^4(2+M)$ y fracciones límite $\ge c_0\tau^0$, §7.2 da en límite superior una cola relativa $O(M^{-2})$, puesto que $\kappa\le C_{c_0}M^3$ en el límite. El perfil de la franja real se aproxima por [47, (2)] a la referencia con error que sigue tendiendo a cero tras multiplicar por el cociente de alturas, convergente a $M$. Se usa aquí (B) a la altura menor del flanco. Las otras entradas permanecen independientes del par acoplado. El tamaño en unidades del flanco es $O_{c_0}(T)$ y en unidades de la pieza es $O_{c_0}(T M^2)$. El escalamiento de [30] mantiene varianza dos y divide las derivas por un factor equivalente a $M$. Con [42, (4) y §6] el costo relativo en las unidades de la pieza es $M^{6p\alpha+o(1)}$ salvo el error que desaparece con $\ell$ para $M$ fijo. En el fallo del acoplamiento de perfiles se usa la cota condicional $C E_i M^{3p}$. Al volver al producto se tiene $(\tau^0)^{1/3}M^{1/4}\le(\tau^0)^{1/4}$ por $6p\alpha<1/4$ y $\gamma^0\le1$. Las constantes de esta cota límite no contienen $A$.

En [53, §2] se usa (B) en $u<m$ hasta $R_e$. Para $lL\le R_e$ la distancia de las leyes de celda es $\le e_u\epsilon^{1-2p} l^p$. Las longitudes auxiliares tienen leyes idénticas antes del ajuste y son admisibles porque [34] no exige consistencia entre longitudes. Para cada lista finita que exige [36, §6] basta primero fijar $n$ y después tomar $\ell$ grande. El cambio de escala de $a_c+b_c(y-x)$ da $a=a_c/\epsilon$, $b=b_c/(\epsilon L)=\epsilon b_c$. Por tanto $J(u)\le C e_u\epsilon^{-2p-1}$ y el centro crudo tiene los dos signos de [53, (2)]. La misma elección se mantiene en cada sustitución.

Para la sustitución interior, $N=r^{1/3}$ y $r\ge n^{10\eta}$ dan $N^{-1/2}\le\epsilon\le N^{-\sigma}$ y $L\le N$. El redondeo del tope al múltiplo de $L$ en [53, §3] sitúa el radio del producto entre $T_0$ y $2T_0$. En §7.2 se puede usar para el paso parcial el fallo definido en la caja completa de radio $2T_0$, sea cual fuere el redondeo. En límite superior el costo relativo a $e_u$ es $\le C_{c_0}\epsilon^{-2p-1}r^{-2}$. En las unidades de $u$ los flancos tienen escalas entre $c_0^{1/3}N$ y $2^{1/3}N$. Las franjas marginales de ancho $3N^2$ están a distancia de orden $T_0$ del origen en unidades de los flancos. El testigo de las entradas en cero y las parábolas en esas franjas dan margen $cNT_0^2$ una vez que el error en cada flanco propio sea una fracción pequeña de $T_0^2$. Por §1, tomando el exponente del logaritmo grande y después las alturas grandes, el fallo es $\le N^{-100(p+10)}$. El margen supera $2/\epsilon$. Se satisfacen [41, (1)–(3)] uniformemente en los intervalos resultantes. Con $n,r$ fijos, sus puntas son múltiplos de $L$ en un compacto fijo, aunque el redondeo pueda variar con $\ell$. La estimación de [41, (10)] se multiplica por $\tau^{1/3}\le N^{-1}$ al volver a las unidades comunes, de donde $N^{-3}=r^{-1}$ en [53, (3)]. Se usa aquí el módulo de la diferencia después de promediar los dos flancos.

### 10.2. Centro de [54] antes de [50]

Con $\theta,n,\omega$ fijos y $u=\lfloor m/(n+(n-1)\omega)\rfloor$ se tiene $u\gg m_0$ y $v_j=\omega u+O(1)\gg m_0$. Todo grupo propio, incluidos los grupos reunidos de un solo flanco, tiene altura menor que $m$. Para $u\le d<m$ se pasa de las unidades de $u$ a las de $d$ con costo de conversión máximo $(d/u)^{2/3}$. Para $d\le u$ se usa $(d/u)^{1/3} e_u\le e_d$. Por [43, (12)] en alturas menores y el ajuste anterior se recupera [54, (3)] sin potencia negativa de $\omega$. En particular $J(d)=O_n(e_d)$ en todas las alturas menores.

En $d=\lfloor m/2\rfloor$ esta cuenta y la razón acotada respecto de $m$ dan diferencia $O_n(e_m)$ entre el centro candidato y el provisional, en unidades de $m$. Su producto por $R_e$ tiende a cero. La hipótesis [44, (7)] se verifica también antes de [50]. La contribución de la provisional se acotó en §4.1 y el costo adicional es
$$
 O_n(e_m)(m^{-2/3}+m^{-1/3})=o(\ell^{-1/200})
$$
por $m>m_b$. Por eso [45]–[46] y [48, §2] se aplican incluso al producto completo con los coeficientes candidatos. La aclaración para [54, §2] en [la edición](edicion_eje.py) coincide con esta cuenta.

Para un intervalo propio de $r$ piezas principales se tienen dos pruebas de media en $(0,0)$ y $(0,1)$ en la definición de $D(I)$. Junto con (B) a esa altura dan [54, (2)] por sustracción, pues se acotan la constante y su suma con el coeficiente lineal. Si $r<n^{10\eta}$, la primera cota de [54, (3)] da para $J(t(I))/e_m$ la potencia $-\xi+(2p+1+20/3)\eta<0$ de $n$. Para $r\ge n^{10\eta}$ cada bloque extremo de $\lfloor\theta r\rfloor$ piezas tiene fracción entre $\theta/4$ y $2\theta$. Se puede exigir $\theta r\ge2$ al fijar $n$.

Durante los cambios de separadores de izquierda a derecha, el tramo completo a la derecha todavía es real y tiene fracción $\ge\theta/4$. Su reunión se hace en $W$ con la misma pareja de coeficientes. Las fracciones límite de los separadores son las mínimas y valen $\omega/(r+(r-1)\omega)$. [52, (3)] da entonces costo relativo total $C_{\theta,n}\omega^{1/4}$ con constante independiente de $\omega$. Tras la expansión de [52, (2)] se reúnen los flancos de referencia de cada variación individual, también en $W$. En el interior se paga [53, (3)] a lo sumo $r$ veces, con $e_u/e_m\le n^{-\xi}$. Los extremos usan [52, (3)] con dos factores y fracción del flanco $\ge1/2$. El factor $C\theta^{1/4}$ multiplica $e_{t(I_\pm)}+J(t(I_\pm))$ con $C$ independiente de $\theta,n,\omega$. Esto requiere conservar $E_i$ hasta aquí.

Tomando los límites superiores de [54, §5] hay sólo un número finito de subproductos para $n$ fijo. En $X$ intervienen sólo subproductos propios. Su finitud sigue de la cota inicial y la de $Y$ de la expansión. Los dos términos independientes de $X$ en [54, (7)] se reducen a $1/16$ cada uno fijando primero $\theta$ para $C_0\theta^{1/4}\le1/100$, después $n$ por $-\xi+(4p+3)\eta<0$ y al final $\omega$. Con $X\le4+3Y$ resulta $Y\le(1/8+5/100)/(1-3/100)<1/4$. El producto entero interviene en $Y$. La holgura da $e_m/2$ en el compacto para $\ell$ grande uniforme por contradicción con una sucesión.

## 11. Resultado y orden de los cuantificadores

Los exponentes de [55, §2] satisfacen simultáneamente los umbrales de [49], [51], [52] y [53]. Se fija $A_0$ por §8, después $k,\Lambda,C_*$ por §9.2, $R_0$ por §9.1 y $\theta,n,\omega$ por §10.2. Sólo después crece $\ell$. Para cada potencia requerida de fallo o de momento, §§2–5 usan un número finito de órdenes auxiliares, aunque pueda ser grande y depender de $\nu$. La bisección llama a [45] para esos órdenes. [45] vuelve a las distancias en alturas menores y cierra internamente una cola de potencia fija. Así no aparece una sucesión de órdenes de momentos que aumente con el número de alturas.

Si hubiese una primera altura de fallo para una sucesión de $\ell$ divergentes, se dispondría en cada una de los dominios completos a alturas menores. §10 da (B) en el compacto a la altura nueva y las dos medias requeridas por §8. Éste cierra los centros en altura. §1 usa las medias en el intervalo de radio uno para las cartas de pendiente, ya en todo $J_m$. §9.1 amplía (B) hasta $R_c$ y §9.2 recupera las tres pruebas fuertes y todo el rango hasta $R_e$. La base de §§2–3 y este paso excluyen el fallo. La elección de ajustes se usa en parámetros deterministas. No se deduce que una carta escogida con el ambiente conserve la ley marginal de una franja fija.

En [55, §4] el cambio del piso negativo al piso cero en las dos duraciones de prueba tiene costo de potencia arbitraria por viabilidad y la magnitud polinómica del piso. Las dos medias determinan $\bar A_d,\bar B_d$ con error normalizado $\le C e_d$. La razón $e_j/e_i=(j/i)^\xi$, $\xi<1/3$, conserva [55, (2)] para esos centros. Con la referencia de §1 queda la ley puntual GUE de Tracy–Widom, sin quitarle su media, y los momentos de cada orden fijo en la versión finita. La uniformidad de los ensayos es sobre datos deterministas o condicionamientos que conserven la ley. El módulo de [47] y los ensayos contra perfiles identifican una salida por vez. La convergencia del campo de todas las cajas requiere la identificación adicional de [58].

Revisé las versiones de [43]–[55] con prefijos SHA-256, en orden, 39584578, 6534cdb4, c0aa2649, 06194ba0, a28aa668, 7e4691fb, 73fe6a38, 793921d5, 87a3cf7d, da1565b9, 453c0c0a, 097975b9 y fc2ca46c.
