# 094 · Estabilidad de un corte elegido por otra lista

15 de diciembre de 2026, versión 1. BD clásico en $\mathbb Z$, adhesión lateral y relojes de Poisson independientes de tasa uno. Fuentes de los argumentos de selección y aislamiento, ../avances/auditoria_kpz/prueba/36_estabilidad.md y ../eje/avances/310_estabilidad_entre_dos_listas_en_un_corte.md del 14 de diciembre. Se da una versión de potencia. Insumos bilaterales, 001 v2 §§1–4, 002 v2 §4, 086 v1 §6, 088 v1 §6, 089 v1 §§1–2, 091 v1 §§1–4, 092 v1 §§2–3 y 093 v1 §§1–3.

## 1. Enunciado

Usamos 091 §1. En las dos caras de una losa de duración $T$ tenemos ventanas de radio $D_*R$ para $R=R_T=B_T^2$, $D_*$ fijo y el mismo centro en la coordenada $i-ct$. Se elige un sentido de lectura. En la cara de entrada se dan dos listas $f,g$ de valores reales en subconjuntos no vacíos de su ventana. Se suma el valor de entrada al premio físico corregido $Z$ del camino. Dadas las dos listas, los relojes de la losa son ordinarios. Las dos listas pueden depender entre sí. Los saltos y cobros se consideran siempre en tiempo físico.

Las fracciones se miden desde la entrada en el sentido elegido, con $0<\beta'<\beta<1$. La posición a fracción $\beta$ del óptimo inferior desde $f$ a la fila accesible $z$ de salida se denota por $p_z$. La posición a fracción $\beta'$ del óptimo inferior desde $g$ hacia $w$ a fracción $\beta$ se denota por $q_w$. Se da por fallida una consulta sin acceso en la segunda elección. Hay $\lambda>0$ y $C<\infty$ tales que para $1/R\le\rho\le1$,
$$
 \begin{aligned}
 \mathbb P\{&\exists z,w,w':\ |w-p_z|,|w'-p_z|\le\rho R,\\
     &q_w\ne q_{w'}\ \text{o falla alguna consulta}\mid f,g\}
                                            \le C\rho^\lambda .
 \end{aligned}
 \tag{681}
$$
Las constantes son uniformes en las listas, la traslación del centro y las fracciones en compactos admisibles, y localmente uniformes en el precio interior $r$. Sirve también la elección superior para toda una lista, con convención posiblemente distinta para la otra. Una coincidencia de los $q$ implica por consistencia la del prefijo completo desde la entrada. Es esencial cubrir las consultas elegidas en la misma realización de los relojes que se usa para responderlas.


## 2. Ventanas de radio creciente

Escribimos $B=B_T$. En la prueba usaremos pérdidas polinómicas en $L\ge2$. Cada exponente indicado por $P$ es fijo y puede aumentarse en un paso posterior, manteniendo la condición $L\le T^{1/P}$ con el exponente mayor. Las potencias de $L$ en los umbrales son independientes del orden de momento o del exponente $p$ pedido para el error. Primero se hacen finitas elecciones de estas potencias, y sólo después se elegirá $L$.

En un intervalo determinista de longitud $t$ comparable con $T$, en las ventanas de radio $LR$ en ambas puntas, los premios máximos crudos corregidos $Z^*(i,j)$ satisfacen, con fallo $\le C_p L^{-p}$ para cada $p$ y a $\rho$ dado en el rango de (681),
$$
 \begin{aligned}
     \max_{i,j}|Z^*(i,j)|&\le C L^P B,\\
     \max_{\substack{i,j,i',j'\\
              |i-i'|,|j-j'|\le\rho R}}
        |Z^*(i,j)-Z^*(i',j')|&\le C L^P \rho^{1/4} B .
 \end{aligned}
 \tag{682}
$$
Se incluye el acceso simultáneo. Para demostrarlo tomemos un par de filas con velocidad $c'=(j-i)/t$. Por (619) se consigue $c'=c(r')$ con
$$
                |r'-r|\le C L^{1/\alpha}/B
$$
en un compacto ampliado si $P$ es grande. En efecto $|c'-c|\le CL R/T=CL U(r,1/B)$ y la masa de cada lado a distancia $C L^{1/\alpha}/B$ supera esa cantidad para $C$ grande. Por (619) y (620), el cociente $B_t(r')/B$ y su inverso son $\le C L^P$. Para una cota se evalúa $t h^2 U(r',h)$ en $h=C L^{1/\alpha}/B$ con $C$ mayor, de modo que el intervalo contenga el de centro $r$ y radio $1/B$. Para la otra, en $h=1/B$ el producto es a lo sumo $CL^{\kappa/\alpha}$ por inclusión, de modo que al reducir $h$ por un factor $CL^{\kappa/(2\alpha)}$ se puede hacer el producto menor que uno. El cambio de centro en el premio cuesta
$$
  t\,|v(r')-v(r)-(r'-r)c'|\le t\,|r'-r|\,|c'-c|\le C L^P B.
$$

Por (622) se tiene en todo orden fijo $m$ la norma $\le C_m L^P B$ para cada valor corregido usando piso en el premio físico. Para un incremento en una punta de longitud $l\le R$ vale $C_m L^P\sqrt l$. En efecto, hasta $l\le B_t(r')^2$ se aplica (625) con el precio $r'$, pagando además $l|r'-r|\le C L^{1/\alpha}\sqrt l$. Si $l$ es mayor vale la cota de cada valor pues $B\le C L^P\sqrt l$. El fallo de acceso en todo el rectángulo es exponencial en $T$ por (10) y unión, al ser las velocidades interiores con margen. En un cuadrado de lado $l\le R$ usamos mallas diádicas con $O(4^k)$ incrementos de longitud $\le C l 2^{-k}$ hasta llegar a unidades. La norma de la oscilación es $\le C_m L^P\sqrt l$ para $m>4$. Para el segundo control de (682) hay $\le C L^2\rho^{-2}$ cuadrados a escala $\rho R$ y sus vecinos. Para el primero basta usar $\rho=1$ y los valores en una punta de cada cuadrado. Tomando $m>8$ y después tan grande como se requiera, y pagando otro factor $L$ en el umbral, se obtiene (682) por Markov.

Para todos los elegidos desde una lista dentro de estas ventanas a todos los sitios de la otra ventana, se sigue, con el mismo tipo de fallo, un tubo de radio $CL^P$ en unidades de $R$ y piso $-C L^P B$ para el premio efectivo de cada subtramo, sin añadir el premio de entrada. Se toma como competidor el punto de máximo premio inicial, se usa (682) y se aplica (655) con $V\le L$ al camino y a sus prefijos y sufijos. De nuevo por (655), para un subtramo de duración $u$,
$$
                    D_{\rm tramo}\le CL^P((1+u)/T)^\theta .
 \tag{683}
$$
Los cambios de $L$ a $C L^{P_0}$ para una potencia ya fijada se absorben aumentando las potencias posteriores. En particular se puede pedir (682) para un tubo previamente determinado por (683), en una segunda aplicación con otras fechas.

## 3. Representantes retenidos

Consideremos una lista y todos sus elegidos a salidas en una ventana de radio $CL^P$. Se puede requerir evitación de una región fija incluidas ambas caras. Se agrupan por la posición a una fracción interior. Por 092 §3 los prefijos de un grupo coinciden. De cada grupo elegimos el primer destino, o de cada grupo el último, pudiendo también considerar cualquier otro representante. Retenemos sólo representantes cuyos tramos desde esa fracción hasta su destino están en un tubo de radio $CL^P$ y tienen $Z\ge-CL^P B$. Para cualquier potencia fija inicial $P$, con $L\le T^{1/P'}$ para $P'$ suficientemente grande, la cantidad $N$ retenida cumple
$$
                            \mathbb E N\le C L^{P'} .
 \tag{684}
$$
Los tramos de representantes de distintos grupos son disjuntos por consistencia y están ordenados. En $N\ge k$ usamos (664) desde el corte, para $k\ge C' L^{4P}$ y $m=\lceil\sqrt k\rceil$. Al tomar $P'$ grande tenemos $k\le C L^P(1+R)$ por la cantidad de destinos, de modo que la duración de un paso es grande para $k$ grande por (654). Por la cuenta que sigue a (664), la cola es $\le C e^{-d k^{3/2}}$. Esto da (684). Basta exigir las restricciones al representante contado. No se condiciona la ley del tubo en la elección.


## 4. Un rival próximo elegido en el mismo ambiente

Tomamos una sola lista irrestricta con ventanas de radio $CL^P$, en una losa de longitud comparable con $T$. En un intervalo de fracciones interiores $[\alpha_1,\alpha_2]$ de longitud y márgenes separados de cero se busca una trayectoria de premio $Z\ge-CL^P B$, siempre estrictamente de un lado del elegido hacia alguna salida y a distancia $\le d_0 R$ de él, en ambas caras de cada marca. Al agrupar los destinos por la posición del elegido a fracción $\alpha_2$, basta examinar el primer destino de cada grupo para un rival a la derecha y el último para un rival a la izquierda, pues usan el mismo prefijo.

Exigimos la retención de ese representante según §3 con esos parámetros de tubo y piso, permitiendo de nuevo aumentar $P$ antes de aplicarla. Para $d_0=L^{-A}$ y $A$ fijo suficientemente grande según $P$, para $L$ grande se tiene
$$
   \mathbb P\{\text{existe tal rival con representante retenido}\}
                  \le C L^{P'}\exp(-d\, d_0^{-1/(2\Theta)}).
 \tag{685}
$$

Fijemos la salida $z$. Describimos al elegido por su lista completa de cobros, incluidos los saltos de pago cero. La lista determina el camino $\pi$ dando la fila de comienzo físico, las filas de las marcas y las decisiones de permanencia o salto desde la fila anterior. Integramos las épocas en orden físico en la losa trasladada a $[0,t]$. Para cada lista factible sea $G_\pi$ el suceso, en el Poisson de fondo $\omega$, de que ese camino con exactamente esa lista sea la elección en $\omega+\pi$. Para cualquier otro indicador $I$ del ambiente, con la convención de evaluar a la derecha el mismo indicador en el ambiente con lista añadida,
$$
 \mathbb E[\mathbf 1_{\{z\text{ accesible}\}} I]
    =\sum_{k,\text{datos}}\int_{0<t_1<\cdots<t_k<t}
              \mathbb E[\mathbf1_{G_\pi} I(\omega+\pi)]
                         \,dt_1\cdots dt_k .
 \tag{686}
$$
Esto sigue de Mecke para tuplas distintas, o de cancelar $n!/(n-k)!$ contra el factorial de la serie de Poisson en cada recinto finito que contiene las marcas de la tupla, condicionando en el resto. Se restringen sólo las marcas de la tupla y luego se agotan las filas por Tonelli. La elección en el ambiente total se conserva en el indicador desde el inicio. Esto evita imponer monotonía a las filas recorridas. Los conos de 001 implican finitud de las listas posibles a salida y ventana dadas en ambas lecturas. La elección en un éxito se cuenta una sola vez, incluyendo el caso de lista vacía.

Una vez fijada la lista, $G_\pi$ es decreciente al agregar marcas al fondo. Si se parte de un éxito se pueden quitar cualesquiera marcas del fondo sin perder cobros de la lista. Las competidoras restantes ya eran admisibles con esos cobros, y no aparece un empate más extremo. La retención del elegido se verifica en la lista misma.

Para el rival a la derecha se revela el fondo a izquierda y sobre el camino determinado, usando su posición posterior en tiempo físico. Las fronteras son deterministas para el fondo y no hay simultaneidad con las marcas dadas. En $G_\pi$, la condición de ser $z$ el primer destino del grupo se verifica en ese lado revelado. En efecto los elegidos de destinos menores, si existen, permanecen a izquierda o sobre el camino por orden, y se conservan restringiendo a esa región en ambas caras. Se comprueba que ninguno está en la fila de la lista a fracción $\alpha_2$. El suceso de rival a derecha depende sólo del sector estrictamente derecho del fondo. En particular no usa ninguna marca de la lista. Es creciente en ese sector. Por asociación del Poisson, dado lo revelado, su intersección con la elección y representación cuesta a lo sumo la probabilidad de elección y representación por la del rival en un sector fresco. Para el otro lado revelamos sobre el camino y a derecha y comprobamos el último destino mediante elecciones a destinos mayores. Sólo se usa el orden en la coordenada espacial y la regla de cobro en tiempo físico. Esto sirve en cualquiera de los dos sentidos y para ambas elecciones extremas.

En el sector fresco completamos con relojes independientes hasta una losa ordinaria sin la lista. Si $d_0R<1$ el rival era imposible. Si $d_0R\ge1$, partimos el intervalo considerado en
$$
                  m=\lfloor a d_0^{-1/(2\Theta)}\rfloor
$$
pasos iguales de duración $s$. Con $a>0$ fijo suficientemente pequeño se tiene $s\ge s_0$ y $2d_0 R+2\le \delta_0 R_s$ por (654), para (663). En los cortes basta imponer proximidad a las posiciones de la lista, deterministas. La suma de los máximos entre ventanas sucesivas debe alcanzar el piso. Por (663) y la independencia en pasos disjuntos, su probabilidad es
$$
        \le\exp\{C L^P m^\Theta-\kappa m\}\le e^{-\kappa m/2}
$$
si $A(1-\Theta)/(2\Theta)>P$ y $L$ es grande. Retiramos este factor uniforme de (686). Al reintegrar y sumar en destinos queda la esperanza del número de representantes retenidos, controlada por (684). Se obtiene (685) sin un factor por la cantidad de filas.


## 5. Aislar una trayectoria

Aplicamos (682)–(683) a $f$ hacia todas las salidas y después a $g$ hasta $\beta$ hacia toda la ventana del tubo ya obtenido para $f$, ampliada en $R$. Con fallo $\le C_p L^{-p}$ tenemos acceso en las consultas y, para los dos conjuntos de elegidos, tubo, piso de cada subtramo y módulo (683) con una potencia fija, escribiendo $P$ para la mayor de las requeridas hasta aquí. En particular todos los representantes requeridos en esos tubos se retienen.

Si ocurre el fallo de (681), las trayectorias elegidas desde $g$ a $w,w'$ son disjuntas desde $\beta'$ hasta $\beta$, pues encontrarse en alguna cara implicaría igualdad de los prefijos. En el tercio medio entre ambas fechas satisfacen el piso requerido en §4. Fijamos $A$ y aplicamos (685) a $g$ en la losa de longitud $\beta T$. Salvo error menor que $C_p L^{-p}$ para todo $p$, en algún corte del tercio medio distan más de $d_0 R$. Una de las dos dista entonces más de $d_0 R/2$ de la de $f$ que va a $z$.

Tomamos una malla de paso $\zeta T$ con $\zeta=L^{-K}$, $K$ fijo con $K\theta>P+A+1$, y exigimos $T\ge L^K$. Hay una parte de esa malla que contiene al corte, con márgenes positivos fijos hasta $\beta'$ y $\beta$ y en la que los tres caminos oscilan menos que $d_0/100$ por (683). En esa parte una franja de radio $D=d_0/10$ en unidades de $R$ contiene en su tercio central a la elegida aislada de $g$, y las otras dos la evitan en ambas caras. Basta una malla transversal de paso $d_0/100$ en el tubo ampliado y por tanto una cantidad polinómica en $L$ de franjas deterministas en total.

## 6. Recuperar la fila de consulta

Para cada franja prohibimos tocarla y calculamos los elegidos de $f$ bajo esa condición hacia las salidas accesibles. Esta selección sólo usa el exterior. Conservamos de cada grupo por posición en $\beta$ una fila $y$ si al menos uno de sus elegidos tiene, desde $\beta$ hasta el final, el tubo y el piso de §5. Su número esperado es polinómico en $L$ por (684), aplicado tomando como representante uno que cumpla esas dos cotas si existe. La lista contiene a $y=p_z$ en la franja identificada, pues el elegido irrestricto que la evita sigue siendo elegido al prohibirla.

Denotemos por $V(y)$ el valor máximo desde $g$ hasta $y$, por $V_0(y)$ el valor evitando la franja y por $V_1(y)$ el valor permaneciendo en ella en su intervalo. $V_0(y)$ es exterior. Fijamos un corte auxiliar a mitad entre el final de la franja en el sentido de lectura y $\beta$. Aplicamos (682) hacia la ventana de consulta en $\beta$, tanto desde todas las filas del tubo en el corte auxiliar como desde todas las filas permitidas de la entrada, con los tiempos físicos correspondientes. En sentido inverso se varía la punta inicial física. Sumando en las franjas y aumentando las potencias de $L$ de la estimación, con fallo $\le C_p L^{-p}$ tenemos oscilación de esos núcleos al cambiar $w,w'$ por $y$ a lo sumo
$$
                          \eta B,\qquad \eta=C L^{P_1}\rho^{1/4}
$$
para una potencia fija $P_1$. En particular $V(w),V(w')$ difieren de $V(y)$ en a lo sumo $\eta B$ por maximización sobre la misma lista. Se puede redirigir cada uno de los dos elegidos a $y$ perdiendo a lo sumo $\eta B$ desde el corte auxiliar. El tramo sustituido era óptimo entre sus extremos. Se mantiene una ruta que evita la franja y una ruta central, ambas con valor al menos $V(y)-2\eta B$. Por tanto
$$
 \begin{aligned}
        V_0(y)&>-\infty,\qquad V_1(y)\le V_0(y)+2\eta B,\\
        \text{valor de la ruta central}&\ge V_0(y)-2\eta B .
 \end{aligned}
$$
El premio efectivo de esa ruta en la franja es el de antes de redirigirla.

## 7. Cerrar los parámetros

Sea $b=\rho^{1/8}$. Tomamos $L=\rho^{-\epsilon}$ con $\epsilon>0$ fijo suficientemente pequeño. Basta $\rho$ pequeño y entonces $L$ es grande. Por $\rho\ge1/R$ y (654) se tiene $bB\ge1$ y $T\ge d\rho^{-1/(2\Theta)}$. Así al reducir $\epsilon$ se pueden exigir todas las restricciones inferiores fijas de potencia en $L$ para $T$ de las secciones previas. También $4\eta<b$, $D\ge C_1 b^{2\theta/\Theta}$ y $\zeta b^{-1/\Theta}$ crece como una potencia de $1/\rho$. En (675) podemos exigir
$$
             m B_s/B\ge d\zeta b^{1-1/\Theta}>CL^P .
$$
Cada condición pide que una potencia fija de $L$ quede dominada por una potencia estrictamente positiva de $1/\rho$.

Aplicamos (672) en la ley ordinaria, sumando sobre todas las franjas y en cada una sobre las $\le C(1+D b^{-2})$ celdas iniciales del tercio central. El fallo es menor que toda potencia de $\rho$. Para el resto basta, por cada franja y $y$ de la lista exterior con $V_0(y)$ finito, el suceso de (674) para $V_1(y)$ con umbral $V_0(y)+2\eta B$. Lo requiere la existencia de la ruta central de §6, pues $4\eta B<bB<B_s$. Se aplica (676) **dado sólo el exterior**, en particular sin dar los elegidos originales, los hechos de (682) o los controles de representantes. Al reintegrar, (684) y la suma sobre franjas dan una cota $C L^{P_2} b^\gamma$ para una potencia fija $P_2$, incluyendo $\zeta^{-1/2}$. Fijamos $\epsilon$ además con $\epsilon P_2<\gamma/16$. Finalmente elegimos $p$ grande para todos los errores $C_p L^{-p}$. Se obtiene (681), por ejemplo con $\lambda=\gamma/16$. La prueba evita condicionar los incrementos del núcleo en las filas de sus propios optimizadores.

