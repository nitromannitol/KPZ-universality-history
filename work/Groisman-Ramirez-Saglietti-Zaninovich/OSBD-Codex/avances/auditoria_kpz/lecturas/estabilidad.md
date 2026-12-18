# Segunda lectura de la estabilidad en un corte y del borrado de una separación

**Dictamen.** Verifiqué [N115](../prueba/36_estabilidad.md) y [N116](../prueba/37_borrar.md) a partir de los lemas anteriores, sin (CU). En [V150](../../objetivo_2/forma/cambio.md) los usos de estos controles de estabilidad son válidos con los recortes y el orden de parámetros que detallo en §4. Ese dictamen sobre los usos deja pendientes las pruebas independientes de coronas y relleno, y el cierre global de (CambioLibre). Hice la reconstrucción de N115 antes del contraste con los dictámenes. Las líneas de cada cita corresponden al archivo de la tabla final.

## 1. Lista completa, sector y representante de la clase

**N115, líneas 3–35.** Trabajo a $r$ en un compacto interior, $c=v'(r)$, $j=v(r)$, $R=R_T=B_T^2$. Ley ordinaria de una losa fresca, condicionalmente en las dos listas de entrada si son independientes en conjunto de la losa. La probabilidad se acota uniformemente en listas, traslación y fracciones en compactos admisibles. Esto permite sucesiones deterministas de esos parámetros. La simultaneidad dentro de un mismo ensayo abarca las salidas y los sitios intermedios, sin tomar un supremo aleatorio sobre las entradas o los tiempos de corte.

El premio efectivo centrado es la cantidad de marcas cobradas más $r$ por el avance físico menos $j$ por la duración. En ambas lecturas se cobra en la fila inmediatamente posterior en tiempo físico. Se usa $H=-\infty$ sin acceso, y sólo $H^+$ en los controles de momentos con piso de los lemas previos, descontando aparte la falta de acceso. N017, líneas 5–22, y N107, líneas 48–50, dan el orden necesario. Al tomar mínimo y máximo de dos trayectorias, cada cara de cada marca conserva el multiconjunto de filas. El único salto disponible llega a la fila de la marca y el reordenamiento conserva su admisibilidad. Se preservan la suma de cobros, la suma de avances y el par de precios de entrada salvo permutación. La suma óptima hacia dos salidas ordenadas obliga a la optimalidad individual. Hay un menor camino punto a punto, monótono en la fila de salida. Sustituir hasta un punto de encuentro demuestra el prefijo común en el sentido de lectura. En lectura inversa ese prefijo es un sufijo físico. No se precisa una simetría en ley del premio bajo reflexión.

Para una salida $z$, sumo en el largo $k$, fila inicial física, filas de las marcas, decisiones de salto y tiempos físicos crecientes de las marcas. Las filas están en un recinto finito por monotonía física y las ventanas de los extremos. Amplío ese recinto en $\lceil\rho R\rceil+2$ para el rival. En cada lista $\pi$ compatible llamo $E_\pi$ al evento de que ésta sea exactamente la lista completa elegida, en el fondo con la lista añadida. Por N017, líneas 113–119, para todo ensayo adicional $A$ se obtiene la identidad
$$
 \mathbb P(z\text{ accesible},A)
 =\sum_{k,\,\mathrm{datos}}
 \int_{0<t_1<\cdots<t_k<T}
 \mathbb E\big[\mathbf1_{E_\pi}\mathbf1_{A(\omega+\pi)}\big]\,d\mathbf t .
$$
La restricción temporal elige una sola ordenación de la tupla de Mecke. Las permanencias se incluyen y la lista vacía tiene masa de integración uno. Para un ambiente y un $z$ accesible sólo una trayectoria con su lista completa contribuye. Un fondo con un cobro vertical adicional en la trayectoria no cumple $E_\pi$.

Al quitar marcas del fondo en $E_\pi$, $\pi$ sigue disponible con valor inalterado. Cada competidor que queda ya estaba disponible con valor al menos igual al que conserva. Si ahora empata, empataba antes, así que tampoco puede ser menor en un corte. Ésta es la monotonía decreciente que se necesita, aun con empates y precios reales arbitrarios.

Para un rival a la derecha, llamo $L$ al fondo en filas $i\le\pi(t)$ y $R^+$ al de las filas $i>\pi(t)$, con $t$ físico. Son sectores deterministas dada la lista de integración. Se pueden descartar coincidencias de tiempos del fondo con la lista. Para cada destino menor calculo el elegido restringiendo a caminos $\le\pi$ en ambas caras de cada marca. El cálculo usa sólo $L$ y la lista. En $E_\pi$ todo destino menor accesible conserva su elegido global por orden, y uno inaccesible no adquiere acceso. Sea $C_L$ el resultado de comprobar con este cálculo que ningún destino menor accesible usa la fila de $\pi$ en el corte de fracción $\gamma$ desde la entrada. Entonces
$$
 \mathbf1_{E_\pi}\mathbf1_{\{z\ \mathrm{primero}\}}
       =\mathbf1_{E_\pi}\mathbf1_{C_L}.
$$
El indicador de la derecha es decreciente en $R^+$ a $L$ fijo. Un rival estrictamente mayor en ambas caras no cobra ninguna marca de $\pi$. Su existencia $A_+$ se decide en $R^+$ con $\pi$ como frontera dada, y es creciente porque un cobro vertical añadido conserva el recorrido y mejora el premio. Aplicando la asociación de N017, líneas 121–134, al complemento del indicador decreciente,
$$
 \mathbb P(E_\pi,C_L,A_+\mid L)
 \le \mathbb P(E_\pi,C_L\mid L)\,\mathbb P_{R^+}(A_+).
$$
Para la izquierda se revela el fondo sobre la lista y a su derecha. En $E_\pi$ los **inferiores** de destinos mayores ya cumplen $\ge\pi$ y subsisten al restringir, lo que prueba la regla del último destino. La distinción primero o último responde al lado del rival en filas físicas, independientemente del sentido de lectura. Todos los destinos de una clase comparten el camino hasta $\gamma$, por lo que cambiar de representante conserva el testigo del tramo.

**Intento de refutación.** Es falso que elección y primer destino sean decrecientes en el fondo entero. Fijemos $T=1$, $\gamma=0.4$, entradas $-1,0$ con precios $f(i)=ri$, ventanas suficientemente grandes y sólo dos marcas relevantes, en fila $1$ a $0.6$ y fila $0$ a $0.8$. Para $z=1$ se elige partir de $0$ y saltar en la primera marca. Hacia $0$ empatan los orígenes $-1,0$ y gana $-1$, que salta en la segunda. Por ello $1$ es primero en su clase. Retirar la segunda marca conserva la lista a $1$ pero ahora $0$ permanece en $0$ y es primero en esa clase. Los tiempos se pueden mover en intervalos disjuntos. La retirada ocurrió en el lado que N115 fija antes de Harris.

## 2. Costo fresco y aislamiento

**N115, líneas 37–47.** Completo $R^+$ con un Poisson independiente en el resto, sin reinsertar $\pi$. El rival sobrevive. Sólo retengo su piso de premio y los intervalos de proximidad en las puntas de cada paso. Si $\rho R<1$ no hay rival. Si $\rho R\ge1$, pongo $h=\gamma-\alpha$ y $m=\lfloor c_0\rho^{-1/(2\Theta)}\rfloor$. Por N068, líneas 31–45,
$$
 T\ge (C\rho)^{-1/(2\Theta)},\qquad
 s=hT/m\ge d_h/c_0,\qquad
 \frac{2\rho R+2}{R_s}\le4C\rho(m/h)^{2\Theta}\le 4C(c_0/h)^{2\Theta}.
$$
Para $\rho$ pequeño se excluyeron automáticamente tiempos acotados. Se fija $c_0$ pequeño para lograr $s\ge s_0$ y el ancho de N107, líneas 7–14. Con los intervalos deterministas de la lista, el máximo de cada paso se consulta en orden físico y se permite desacuerdo entre sitios de pasos consecutivos en el mismo intervalo. Los máximos usan tiempos disjuntos. La exponencial vale cero sin camino. Por independencia y Markov el costo es
$$
 e^{\lambda A B/B_s-\kappa m}
 \le e^{C_h |A|m^\Theta-\kappa m}
 \le C e^{-d\rho^{-1/(2\Theta)}}.
$$
Al retirar el condicionamiento, volver a integrar y sumar los $z$, el factor restante es, por cada lado, $\mathbb E N_\gamma$ de N107, líneas 59–64. Así se obtiene (Rival), sin pagar una potencia de $R$.

**N115, líneas 50–56.** Por N107, líneas 52–57, con N071, líneas 5–19, y N076, líneas 53–60, salvo error arbitrariamente pequeño hay una primera ventana determinista que cubre todos los $p_z(f)$ y su vecindad de radio $R$. En la duración $\beta T$ se consulta a $g$ en toda esa ventana. El acceso simultáneo, el radio de un segundo compacto, el módulo y el piso de todos los subtramos están disponibles con constantes fijas, pues $B_{\beta T}\asymp B$ y $R_{\beta T}\asymp R$. Si las filas elegidas a $\beta'$ difieren, los caminos de $g$ no se encuentran después en el sentido de lectura, ya que compartirían su prefijo. Se aplica (Rival) a **$g$** en el tercio medio de $(\beta',\beta)$, dividiendo las fracciones por $\beta$ y convirtiendo el piso y el radio a sus unidades. Fuera de otro error prefijado, en algún instante la distancia supera $dR$.

Uno de esos dos caminos dista más de $dR/2$ del de $f$ en ese instante. Puesto que $\theta>0$, se puede fijar $\zeta$ y luego exigir $T$ grande para que las tres variaciones transversales en los intervalos de longitud $\zeta T$ sean menores que $dR/100$. Una celda temporal que contenga el instante queda con márgenes positivos hasta los dos cortes. El error del centro de malla es a lo sumo $dR/200$ y la suma $3dR/200$ es menor que el radio del tercio central $dR/30$. Las otras dos trayectorias quedan fuera del radio $dR/10$. Esto vale para las dos caras de los saltos. El número de franjas es fijo antes de afinar la tolerancia de premio.

## 3. Lista exterior y descarte del casi empate

**N115, líneas 58–77.** Para una franja determinista $K$, al exigir que el camino evite $K$ en las dos caras y durante toda su duración, ni su factibilidad ni sus cobros leen marcas interiores. El mínimo y máximo de dos caminos siguen fuera, pues en cada cara se reordenan las mismas filas. Vale la sustitución hasta un encuentro. Se forma primero el árbol inferior evitando $K$ y sólo después se filtran las salidas por confinamiento y piso de premio en el tramo desde $\beta$ hasta la salida. La lista $\mathcal Y_K$ de filas a $\beta$ es medible respecto del exterior con las entradas fijadas. Un camino global elegido que evita $K$ sigue elegido. Para filas distintas de la lista, los tramos finales representativos son ordenados, disjuntos en posiciones y en cobros. La última afirmación de N107, línea 64, da $\mathbb E|\mathcal Y_K|\le C$ por la cuenta de (Grupo) en duración $(1-\beta)T$. La prueba no condiciona en el éxito de las restricciones.

Sea $M$ el máximo irrestricto de $g$. Para el tramo desde un corte auxiliar posterior a $K$ en la lectura y para el trayecto completo de $g$ se aplica N076, líneas 76–100. Ambos largos son comparables a $T$ y las ventanas son deterministas. En lectura inversa se varía la fila inicial física. A $\eta$ fijo se toma $\rho$ pequeño y después $T$ grande de modo que la pérdida sea $\le\eta B$ simultáneamente para todos los pares pertinentes en cada consulta. El máximo con datos conserva esa oscilación porque las filas permitidas son las mismas. Para cada $v=w,w'$ el segmento posterior al corte auxiliar del elegido era óptimo entre sus extremos. Se reemplaza hasta $y$ conservando toda la parte anterior. El nuevo valor es $\ge M(v)-\eta B\ge M(y)-2\eta B$. Se producen así un camino evitante y un testigo central. Resulta
$$
 M_0(y)>-\infty,\qquad M_1(y)\le M(y)\le z=M_0(y)+2\eta B,\qquad
 V_{\rm testigo}\ge z-4\eta B>z-B_s .
$$
La desigualdad estricta usa N108, líneas 77–84, con $b=4\eta$. Allí $m\asymp_\zeta\eta^{-1/\Theta}$ y $mB_s/B\ge d_\zeta m^{1-\Theta}$, así que el piso en la franja sigue siendo $-LB\ge-mB_s$. Los índices iniciales físicos del tercio central se cubren por $C(1+R/R_s)\le C_\zeta(1+m^{2\Theta})$ celdas, también al leer en sentido inverso. El fallo de N108, líneas 7–26, se paga una sola vez por franja antes de condicionar.

En concreto, si $G$ agrupa los buenos controles anteriores y $A$ es el fallo buscado, se tiene
$$
 \mathbb P(A)\le\mathbb P(G^c)+
 \sum_K \mathbb E\sum_{y\in\mathcal Y_K}
 \mathbf1_{\{M_0(y)>-\infty\}}
 \mathbb P(C_{K,y}\mid\mathcal O_K).
$$
Aquí $\mathcal O_K$ incluye el exterior y las dos entradas. $C_{K,y}$ sólo pide $M_1(y)\le z$ y la existencia de un testigo admisible central a distancia estrictamente menor que $B_s$ por debajo de $z$, con al menos $m/2$ pasos efectivos moderados. Se omiten la identidad del testigo, las elecciones irrestrictas y $G$. La condición interior permite cualquier enlace dentro de $K$ con las mismas puntas. Por N108, líneas 58–75, el costo condicional es $\le C_{d,\zeta}m^{-(1/2-\Theta)}$. Con el tamaño medio de la lista, la suma se hace pequeña al disminuir $\eta$ porque $\Theta<1/2$. Se fijan geometría, $\eta$, $\rho$ y finalmente $T$, en ese orden. Esto prueba exactamente (Estabilidad).

## 4. Alcance en el cambio de destino

**V150, líneas 20–35, y V072, líneas 31–55.** Se usa la separación ordinaria de N111, líneas 15–19, y la losa de fracciones $[.2,.9]$ respecto de un centro entero determinista $(z,u_0)$ y $S=S_j$. Se prueba en todos los centros necesarios antes de evaluar en $(i,\lfloor u\rfloor)$. Para precios futuros sólo interesan centros que llegan a $.9$ antes del tiempo final. Esto se cumple en la zona útil desde $|u|\ge n^{-\epsilon/2}T_n$ y $S\le n^{-\epsilon}T_n$. El corrimiento por redondeo de $u$ es menor que una unidad. En esta losa $T=.7 S$ y las unidades son comparables con las de $S$.

Las siguientes aplicaciones requieren las ventanas, el módulo y los pisos de la preparación de V150, línea 24. Su alcance se comprueba a partir de las cotas allí solicitadas de V155, líneas 40–53 y 95–100. En efecto, sobre $Y$ el déficit es nulo y el déficit respecto de equilibrio al prolongar hacia cero desde $Y_t$ es $D(t)$. Es no negativo y aditivo por subtramos. Si $D(u+S)\le B_j$, las prolongaciones desde $Y_t$ que interesan quedan en compacto hasta $.9$. Para sitios a distancia $\le R_j$ de $Y_t$ se mantiene la continuación desde $.9$ y se cambia el puente desde $t$. El acceso y el piso de todos esos puentes, junto con la oscilación del perfil, dan déficit $O(B_j)$. Así los elegidos relevantes aún llegan en un compacto a $.9$. Para los prefijos hacia los mismos sitios, el déficit nulo y el extremo final en compacto localizan el paso por $.2$. Al truncar basta preservar el elegido inferior original en cada problema, pues al restringir no aparece un candidato mejor ni uno más bajo. Los compactos se fijan antes de la anchura y la duración de las franjas.

* **Separación.** Como entrada en $.2$ se toma la altura centrada de equilibrio truncada y reanclada en ese corte. Su ley usa sólo el pasado. Se aplica (Rival) con tramo $[.47,.54]$ y salida $Y_{.9}$ entre las permitidas. Si $W$ procede de un ensayo anterior, un aumento estricto de $D$ previo a $.2$ prohíbe todo encuentro de $W$ con $Y$ en el tramo. Un encuentro permitiría seguir $Y$ hasta él conservando la optimalidad hacia cero y contradiciendo el aumento. El orden coloca $W$ a la izquierda. Lo mismo vale para $X$ por separación. El cuantificador directo es que cada rival se separa en algún instante, que puede depender de él. Para una lista de ensayos basta el rival más reciente. Al partir éste de $Y$, los anteriores están débilmente a su izquierda y siguen así por orden de los inferiores hacia cero. Por ello el mismo instante sirve para toda esa lista.
* **Prefijos.** Para el comienzo $t_-$ de fracción $a_-$ se usa la misma entrada dos veces. Se toma $\beta=(a_--.2)/.7$, $\beta'=.1/.7$, $z=Y_{.9}$ como fila de salida y una de las dos consultas en $Y_{t_-}$. La igualdad en $.3$ se prolonga a todo el pasado por prefijos comunes en la ley sin truncar.
* **Sufijos.** En $.9$ se toman los precios futuros centrados $Q$ hacia $n$ y $P$ hacia cero, prohibiendo las filas inaccesibles. Son funciones de los mismos relojes posteriores y conjuntamente independientes de la losa. Se aplica la lectura inversa a $(Q,Q)$ y $(Q,P)$, con $\beta=(.9-a_+)/.7$, $\beta'=.1/.7$, $a_+$ la fracción de $t_+$ y la salida $Y_{.2}$. El tramo de $Y$ desde $.2$ es el inferior a origen fijo hacia $n$ porque toda mejora o empate más bajo en ese tramo se podría prolongar hasta $n$ y concatenar con su pasado. Así $p_z(Q)=Y_{t_+}$. Para cada destino por separado, la igualdad a $.8$ implica la coincidencia de los sufijos hasta el destino original. La entrada de precios vacía se declara vacua en el ensayo. En el uso efectivo las continuaciones de la preparación aseguran su no vacuidad.

Los cortes $a_\pm\in[.4,.65]$ dejan márgenes uniformes. Se escoge primero $d$ para la separación, luego el paso $\omega$ para su persistencia por el módulo, después $r_0$ para las pruebas de estabilidad en radio $20r_0 R_j$ y al final $\zeta<\omega$ para que $Y$ quepa en el tercio central. Sólo se prueban $O(1+1/\omega)$ comienzos por centro e índice y una cantidad fija de consultas por comienzo. Cada una cubre simultáneamente todas las posiciones. Se pide el fin para la única duración finalmente fijada, con cota uniforme al elegirla. El número de centros espaciales por comienzo para las pruebas de relleno y moderación puede depender de $r_0$ y permanece fijo al reducir $\zeta$. En V155, línea 93, las pruebas con entrada de equilibrio y las de precios futuros forman grupos separados. En cada clase módulo $k_0$ con $2^{k_0}>.9/.2$ las losas son disjuntas. La torre da la potencia del costo de los fallos en orden de pasado para las primeras y de futuro para las segundas. No se condiciona en $(i,u)$ ni en el valor de $D$.

**V150, líneas 40–66, y V072, líneas 68–141.** En una lista fija el tiempo del aumento de cada ensayo es anterior al $.2$ del siguiente por $j+l_j\le j'-4$. Así cada continuación hacia cero desde $Y_{t_+}$ evita las franjas posteriores. Con un ancla común anterior al rango, el máximo $F_0$ hacia cero evitando la franja actual y todas las posteriores es exterior a esas franjas y en $E$ conserva el valor original por $X$. El máximo $F_1$ con permanencia en la actual y prohibición de las posteriores es $\le F_0$ en $E$. El testigo por $Y$ hasta $t_+$ y luego hacia cero tiene pérdida $D(t_+)\le D_j< B_{s_w}$. N108 se aplica con $z=F_0$ y sólo la existencia de un testigo moderado. El costo es $C m_w^{-(1/2-\Theta)}\le C'2^{-\gamma w}$, $\gamma=(1/2-\Theta)/\Theta$. Con $2^{-w}B_j\ge1$ la elección de $c_*$ da $s_w\ge s_0$ aun al crecer $w$. La unión de los fallos de moderación se paga fuera de esta cuenta. Las pruebas así reducidas para índices menores nunca leen relojes de las franjas posteriores. Se integra de mayor a menor conservando $\widehat E$, medible fuera de todas. Esto justifica la primera desigualdad de (ListaLibre) para los ensayos preparados.

Para la recuperación, el sitio auxiliar a $2r_0 R_{j'}$ del centro siguiente hacia la derecha queda a la derecha de $Y$ y a distancia $\le(2+1/3)r_0 R_{j'}+1<20r_0 R_{j'}$ de ella. Su ganador original coincide con $Y$ hasta $.3$ del ensayo $j'$, más allá de $.9$ del actual. Todos los sitios de salida en el radio $10r_0 R_j$ quedan dentro de la estabilidad alrededor de $Y_{t_+}$. Sus inferiores hacia cero coinciden desde $.8$ con la continuación que evita prohibiciones posteriores. Con la localización y el cobro común pedidos al relleno en V188, líneas 51–61, esos sufijos se conservan en el primer problema nuevo. Cuando hay ensayo siguiente, el segundo problema termina al comienzo de su franja, antes de cualquier modificación futura relevante. Desde su nuevo sitio de salida, el inferior original hacia $n$ coincide con $Y$ desde $.8$. Al truncarlo en el tiempo auxiliar llega a la izquierda del sitio auxiliar. Por orden desde ese mismo origen, el inferior al auxiliar queda débilmente a su derecha. Para el último ensayo se usa directamente el destino $n$. En consecuencia desde $\tau=\min(0,u+2^{j+l_j})$ hasta ese segundo destino los dos nuevos caminos están separados. La estabilidad se usó sólo en las realizaciones originales. El último encuentro $s'$ queda entre el comienzo $t_-(j)$ y $\tau$. Como $t_-(j)\ge u$ para $S_j$ grande, se tiene $s'-t_-(j)\le 2^{l_j}S_j$. La malla de paso $\omega S_j$ deja a lo sumo $2+\omega^{-1}2^{l_j}$ comienzos. Para cada uno, el radio de salida o entrada $10r_0R_j$ y el paso $r_0R_j/20$ dejan a lo sumo $402$ centros. Esto justifica la enumeración de V072, líneas 126–133.

## 5. Borrar una marca que separa

**N116, líneas 3–24.** Con alturas enteras sin centrar y $l=i+1$, el predecesor elegido de $l$ implica $h_i\ge h_l$, permitiendo empate. La comparación posterior al salto da $P_i\ge1+P_l$ y $Q_i<1+Q_l$, porque la igualdad en la segunda comparación obligaría a elegir $i$ hacia $b$. En el fondo borrado la reinserción en $l$ restaura $(F',G')$. Al aplicar N036, líneas 19–33 y 53–57, escribo $f=f_i$. Se obtiene
$$
 X_a=f,\qquad H_a=F'+f,\qquad R_a\le F'+f,\qquad
 X_b=(f+Q_i-1-Q_l)^+\le f-1,\qquad H_b=G'+X_b,\qquad R_b=G'+f.
$$
Aquí $H$ es el vector de (Datos-arista). Las cuentas valen con $P_l$ o $Q_i$ igual a $-\infty$. En particular $d_a=0$, $d_b=f-X_b$. Por N059, líneas 3–18,
$$
 B_{ab}=f-X_b\ge1,\qquad
 I_{ab}=\int_0^{f-X_b}(X_b+s)\,ds=(f^2-X_b^2)/2\ge1/2.
$$
El cociente es $1/(f+X_b)$. Para comprobar la necesidad del desempate tomé $a=i$, $b=l$, $h_i=0$, $h_{i-1}=h_l=-1$ y tres marcas sucesivas $l,i,l$ sin otras relevantes. Con desempate superior se separan en la primera, pero $Q_i=2=1+Q_l$, $f=X_b=1$ y el área se anula. El inferior excluye precisamente esta posibilidad.

**N116, líneas 26–37.** Mecke en la fila $l$ da exactamente la integral de $U(i,u,\omega)$ por el indicador de que añadir $(l,u)$ produce la separación elegida allí. En el fondo, ese indicador es $\le B_{ab}\le2I_{ab}$, por el cálculo anterior y (Mitad). La región de condicionamiento debe contener las posibles marcas de la fila $i+1$, con la entrada fijada antes de la losa. Un ensayo exterior se conserva al borrar. Para un ensayo general se evalúa el fondo borrado en el sumando. El agotamiento por horizontes con entrada causal conserva las elecciones ya leídas por N111, líneas 17–19. Hay una sola separación casi seguramente. Por N059, líneas 100–105, y N111, líneas 3–13, resulta la dominación de la proyección por $2M_{b-a}\nu_{b-a}$. La dominación no transporta al fondo sin cambios un ensayo que inspeccione la marca suprimida.

## 6. Contraste y versiones

V141, líneas 42–76, y V168, líneas 39–58, usan la misma selección lateral. El argumento por covarianzas N108 permite prescindir del acoplamiento de V168, líneas 20–29. El cálculo del borrado coincide con V196, líneas 5–33. En V002, líneas 125 y 137, y V003, líneas 165–167, leo la regla del primer y último destino según el lado físico del rival. Intercambiarlos sólo por invertir el tiempo de lectura dejaría sin justificar Harris. Los dos ejemplos finitos anteriores refutan extensiones de las pruebas y no los enunciados revisados.

Revisión independiente interna del 2026-12-14T21:50:11-03:00, hora de Santiago. Verifiqué los siguientes SHA256 de los archivos consultados contra el registro de versiones.

| Versión | Archivo | Fecha local de la versión | SHA256 |
|---|---|---|---|
| N115 | [36_estabilidad.md](../prueba/36_estabilidad.md) | 2026-12-14T21:45:19-03:00 | `966a54cbd5451d8fbc0c1e48dcfc9bd526369afb0262758180b806489deabd2a` |
| N116 | [37_borrar.md](../prueba/37_borrar.md) | 2026-12-14T21:46:18-03:00 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N036 | [09_intercambio.md](../prueba/09_intercambio.md) | 2026-12-14T19:04:10-03:00 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N059 | [17_contactos.md](../prueba/17_contactos.md) | 2026-12-14T20:30:07-03:00 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 2026-12-14T20:56:07-03:00 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 2026-12-14T20:50:43-03:00 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N107 | [33_ramas.md](../prueba/33_ramas.md) | 2026-12-14T21:39:00-03:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [34_palabra.md](../prueba/34_palabra.md) | 2026-12-14T21:41:55-03:00 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N108 | [35_franja.md](../prueba/35_franja.md) | 2026-12-14T21:41:44-03:00 | `ee89d1bd3f7bf51390dc00fb683408615c600777072f5ba78edac04cfefb083b` |
| V141 | [estabilidad.md](../../objetivo_2/estabilidad.md) | 2026-12-13T18:17:43-03:00 | `35d6bba2b043e06408a6b5fc590326d4cfa1149f1110e50f8a10a9159b3eeae0` |
| V168 | [estabilidad.md](../../objetivo_2/forma/estabilidad.md) | 2026-12-13T23:11:16-03:00 | `f2d1c22681fb823746474240fba531150041a9b29c2c3df501785eeae2611010` |
| V150 | [cambio.md](../../objetivo_2/forma/cambio.md) | 2026-12-13T23:42:17-03:00 | `715ea81cce729e5f52511ee7f9b7f073b924f23b0523cf87e569d6d1253f854e` |
| V072 | [cambio_destino.md](../../objetivo_2/cambio_destino.md) | 2026-12-13T19:05:51-03:00 | `715753f6115f66fe34e9d1676ebf77a70601ea5097726c2292e61dd6819279ff` |
| V155 | [coronas.md](../../objetivo_2/forma/coronas.md) | 2026-12-13T23:17:24-03:00 | `50c22f822cb8a8019fb855456b24131be227f10034ff64cff84b4cb15744092a` |
| V188 | [relleno.md](../../objetivo_2/forma/relleno.md) | 2026-12-13T23:17:24-03:00 | `35a538d88fdc4ae93e57544c523271a227594da367cb53df29647c9d7f6a3a9e` |
| V196 | [inversa.md](../../objetivo_2/inversa.md) | 2026-12-13T18:35:44-03:00 | `f986a7d9d3040a0a5af5d4c240d511e69f9d533ec599e9b72ed8d5cc21f9f67a` |
| V002 | [equilibrio.md](../../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md) | 2026-12-14T17:20:07-03:00 | `edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7` |
| V003 | [forma.md](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) | 2026-12-14T17:19:15-03:00 | `ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d` |
