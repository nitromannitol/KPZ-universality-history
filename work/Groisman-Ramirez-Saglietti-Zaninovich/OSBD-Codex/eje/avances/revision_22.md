# Revisión adversarial de las visitas con corrección afín

**13 de diciembre de 2026.** Versión de [22](22_visitas_afines.md) con SHA256 4ca7ad5cab8afef42acb83452d94f1225b60e75f8b9d60edb0f6b9883fe7b72d. La numeración sin prefijo remite a esa versión. Cotejé la prueba con [14](14_separacion_visitas.md) y [revisión de 14](revision_14.md).

**Dictamen favorable con $H\ge\ell^{1+c_1}$ en §4.** Esta hipótesis, que figuraba al discutir la inviabilidad y en la prueba de (8), quedó explícita en el enunciado durante la revisión. Si se lee (8) para todo $H\le H_*$, es falsa. En §1 doy un contraejemplo con $M=H=3$. La corrección no afecta los usos en [23, §2], donde los padres tienen altura al menos $2r\ge\ell^{1+\delta}$. No encontré una pérdida de potencia ni una duplicación de costo en el mecanismo de liberación. En §6 propongo además obtener el lado derecho de (8) para **visitas parciales** en el mismo rango de alturas de padres.

Trabajo bajo (A), (D) y las entradas de [08, §§1–5], [14, §§2–4] y [01, §5]. La ley es la de relojes Poisson independientes de tasa uno por fila en ventana polinómica. Las pendientes temporales divididas por $\ell$ pertenecen a compactos positivos ampliables. Las excepciones de las estimaciones simultáneas se descartan antes de seleccionar extremos o caminos. Las primeras medias son para raíz, franjas del padre e hijos y corte en filas deterministas. Los tiempos de sus extremos son los de la misma canónica raíz. Esta revisión no prueba (A) ni (D) a una altura nueva.

## 1. Por qué importa el rango de los padres en (8)

Tomar $Y=3$, $H_*=\ell$ para $\ell$ entero, $\lambda=\tau=\ell$ y $v(\tau)=\kappa p(\tau)$. Vale (A) por Taylor, con derivada $d$. Vale (D) hasta $\ell$ por [06, §2] y [08, (5)], ya que $h v(\lambda)$ está acotado allí. Sea la raíz de tres filas con duración $3\ell$, el padre toda la raíz, el corte después de la segunda fila y todas las visitas obligatorias.

En $[0,1]$ pedir exactamente la palabra de filas
$$
 1,\ 2,\ 1,\ 1,\ 1,\ 3,\ 3,\ 2,\ 3,\ 3 .
$$
Tiene probabilidad $e^{-3}/10!$. En el sufijo independiente de longitud $u=3\ell-1$ pedir que el libre valga exactamente el número $m$ de sus marcas de fila tres. En el prefijo el óptimo libre recoge las cuatro marcas de fila uno y las cuatro de fila tres. Es la única lista de peso ocho. El óptimo que visita también la fila dos alcanza siete usando la segunda marca de esa fila. En el sufijo nunca se puede ganar más que $m$ y ambos óptimos alcanzan ese adicional. Luego $D_{\rm total}=1$, y el último cruce de la canónica al pasar a la fila tres es el instante de la sexta letra por su izquierda. En el hijo de filas uno y dos el libre vale cuatro y el óptimo de visitas vale dos, pues debe tomar la segunda letra. En el otro hijo el costo es cero. Las tres cajas son viables y $X=2+0-1=1$.

El evento del sufijo tiene probabilidad $\gtrsim1/\ell$. En efecto invertir el tiempo y las filas convierte la condición en que la primera longitud RSK sea el número de unos. Dada la forma $(a,b,c)$, el patrón de Gelfand–Tsetlin es uniforme por [05, §3]. Escribiendo $(x,y)$ en el nivel dos y $z$ en el uno, $a\ge x\ge b\ge y\ge c$ y $x\ge z\ge y$. El número de unos es $z$. Para $z=a$ necesariamente $x=a$ y quedan $b-c+1$ elecciones. La fracción es
$$
 \frac{b-c+1}{\sum_{x=b}^a\sum_{y=c}^b(x-y+1)}
        =\frac{2}{(a-b+1)(a-c+2)} .
$$
Con probabilidad acotada inferiormente los tres procesos de conteo en el sufijo se apartan de su media en todo instante en a lo sumo $C\sqrt u$, por la desigualdad maximal de segundo momento. Entonces $a\le u+6C\sqrt u$ por partición en tres tramos y $a+b+c\ge3u-3C\sqrt u$, luego $a-c=O(\sqrt u)$. Se usa sólo la probabilidad de este conjunto de **formas** al integrar la fracción. Esto prueba la cota.

Así $\mathbb E X\gtrsim\ell^{-1}$, mientras que el lado derecho de (8) sería $O(\ell^{2\theta+\epsilon-3/2})$. Elegir $2\theta+\epsilon<1/2$ da contradicción. La causa es el costo de la última escala, que no queda absorbido por $q_H/s_H$ para esos $H$. El argumento de [22] en el rango $H\ge\ell^{1+c_1}$ está a salvo.

## 2. Mínimo, exenciones y signo de la liberación

En una palabra finita sin saltos simultáneos el tiempo desdoblado es la unión disjunta ordenada de los intervalos cerrados entre marcas sucesivas, con los lados propios en las puntas. Los dos lados de una marca son contiguos y su proyección temporal es la misma. Para cada asignación de trozos a los cortes, el orden da un poliedro compacto, las cuentas por fila están fijadas y la duración cargada es lineal. Una cadena que omite una marca dentro del tramo asignado a su fila puede recogerla sin cambiar los cortes. Basta pues maximizar en las cadenas saturadas. Los valores factibles de (1) se minimizan en una lista finita de vértices, aun si varios cruces tienen la misma proyección temporal. Esto prueba existencia y medibilidad a referencia fija. La hipótesis boreliana añadida sobre $v$ permite también evaluar $T^\tau$ a referencia aleatoria medible. El residuo $\ell^{-10}$ de (A) solo no impone continuidad. Para $X^\tau$ el término en $v(\tau)$ desaparece idénticamente y la dependencia de la referencia es continua en cada realización viable.

Pongo $a_\tau=v(\tau)-\tau d(\tau)$, de modo que $C_\tau(I,V)=a_\tau |I|+d(\tau)V$. Al partir por filas, tanto $|I|$ como las duraciones cargadas se suman. Una fila de $E$ sigue siendo extrema en cualquier restricción que la contenga. Conservar todos los tiempos de la partición y sustituir en una pieza conserva el costo exterior y la viabilidad del resto. Esto prueba la optimalidad de las restricciones para el mismo $\tau$, con $E$ e $I$ intersecados.

En una caja $U$ y una partición por los propios cruces de un óptimo $\gamma$, sea $L_i$ el libre de cada pieza y $L_U$ el de la unión. Entonces
$$
 T_{I,E}^{\tau,U}-\sum_i T_{I_i,E_i}^{\tau,U_i}
      =L_U-\sum_i L_i\ge0 .
$$
Es el déficit de la concatenación **liberada** al mantener los cruces de la rival. Con los cruces de $\pi$ la suma de los libres vale $L_U$ y el costo de imponerlos es en cambio $\sum_i T_i^\pi-T^U\ge0$. Este segundo signo se usa en (5) y (9). Confundir los cruces en las dos identidades cambiaría el signo y el objeto estimado.

## 3. Deducción de (2)

Para $l\le\ell^6$ los cuatro sumandos de (3) divididos por $\sqrt{q_l}$ son, en el orden escrito,
$$
 l^{-1/6}\ell^{-1/2},\qquad l^{1/6}/\ell,\qquad
 \sqrt{q_l}\ell^{-10},\qquad \sqrt{q_l}\ell^{-5/2}.
$$
Todos están acotados. Para el signo alto en $l\ge\ell$, el óptimo libre recortado en $I$ tiene pendiente $\mu$ con $|\mu-\lambda|/\ell\le K l^{-1/3}$ por [08, (2)]. Imponer todas las visitas, aun las exentas, y conservar el resto de la canónica da
$$
 T_{I,E}^\tau\le C_\theta\ell^\theta B_l+
     l\left(v(\mu)-v(\tau)-d(\tau)(\mu-\tau)\right).
$$
Se usa $\rho(x+y)\le2(\rho(x)+\rho(y))$, (3) y (A) con potencia menor que $\min(\theta,\alpha)/4$ para absorber logaritmos. Para $l<\ell$ se amplía a la altura indicada en [22, §2]. Entre cruces canónicos la duración de la ampliación es $O(\ell^2)$, incluso si hubo que tomar toda la caja. Así la sustracción tiene módulo acotado para cualquier recorrido de la ampliación. El intervalo vacío tiene costo cero.

Para el signo bajo, $d<0$ implica $C_\tau(I,V)\le a_\tau l\le C q_l$. Si $l>2\ell$ sólo interesan rivales de valor negativo, de déficit $0\le b\le Cq_l$. En $J=I\setminus E$ quedan $l'\ge l-2$ filas consecutivas. Para las dos posibles filas retiradas basta
$$
 C_\tau(I,V_I)-C_\tau(J,V_J)
       =a_\tau|E|+d(\tau)(V_I-V_J)\le C/\ell .
$$
Se evita así estimar las duraciones particulares de las filas exentas. [08, (2)] da primero comparabilidad de la pendiente $\mu$ de $J$ porque la condición de pequeñez es $\le K l^{-1/3}+C\ell^{-3/4}$. Liberar $J$ conservando sus cortes da $0\le b'\le b-D_{\rm total}^J$ y el mismo cambio relativo $\Delta_J$ ahora satisface (4). Con $0<\alpha'<\min(\theta,\alpha)/5$, el costo de $K l^{-1/3}$ en (4) es $O_\theta(\ell^\theta B_l)$ por (3). Los dos términos restantes en $\ell^{\alpha'}q_l\rho(\Delta_J)$ están acotados, salvo constantes, por
$$
 \ell^{\alpha'-3/2} b',\qquad
 C\ell^{\alpha'-1/2} q_l\sqrt{b'/(\sqrt\ell\,l)}
       \le b'/4+C'\ell^{2\alpha'}q_l\ell^{-5/2}.
$$
El primero se absorbe en otro cuarto de $b'$ y el último por (3). Usando (D) en $J$ y (A) con referencia $\tau$ queda el signo bajo de (2). Para $l\le2\ell$ ya bastaba $b\ge0$. El corolario con $\Delta\le K h^{-1/3}$ usa $q_l\le q_h$ y un exponente más pequeño que $\theta$ al aplicar (2).

## 4. Separación, recortes y nueve cruces

Escribo $\delta=\ell^{-\eta}$ para la pérdida de separación, reservando $d$ para la derivada. Fijo $\chi=\tfrac12\min(1/3,1-Y/6)$ y $\eta<\min(1/10,\chi/4)$. La comparación útil para cualquier $u\le H_*$ es
$$
 \ell^\theta B_u/s_u
 \le C\ell^\theta(\ell^{-1/2}+u^{1/6}/\ell)
 \le C'\ell^{\theta-(1-Y/6)}.
$$
El margen estricto deja absorber constantes en el presupuesto $s_u\ell^{-\chi/2}/2$. No se está invocando la hipótesis (B) de [14] para el nuevo $B$ en todas las alturas. Se reemplazan directamente los dos usos de las estimaciones de visitas en la prueba.

* En $\ell^{19/10}\le h\le\ell^2$, si falla la fracción $\Lambda^{-16}$ de [14, §4], los dos cortes cercanos determinan en la rival una subcaja de altura comparable con $h$ y pendiente a distancia relativa $O_{\log}(h^{-1/3})$ de $\tau$. Su déficit bruto es $\le C q_h+C_\theta\ell^\theta B_h$ por (2) y $d<0$. Aquí $q_h/s_h\le\ell^{-1/6}$. El déficit sigue siendo pequeño en unidades de $s_{h/\Lambda^{12}}$. [08, §3] en la mitad central y [08, (2)] en desplazamientos de $h/(2\Lambda^{12})$ a $h/\Lambda^{12}$ dan separación persistente en $\gtrsim h/\Lambda^{12}$ cortes como en [14].
* En $h>\ell^2$ se fijan $N=\lceil\Lambda\rceil$ grupos y 19 hijos por grupo de escala $l=h/(19N)$. Para cualquier tupla que cumpla [14, (4)], las ocho alturas y la de la unión son comparables con $l$. En todas, el cambio relativo de pendiente de la rival frente a la de la madre se acota por $C\sqrt\Lambda\,l^{-1/3}+C\delta w_h/(l\ell)\le K l^{-1/3}$. Se suma el error de referencia $K h^{-1/3}$. La identidad de §2 de este dictamen y (2) acotan el déficit residual por $C_\theta\ell^\theta B_{\lceil l\rceil}$. No se vuelven a estimar por separado las ocho duraciones de las visitas liberadas.

Confirmé los dos ensayos de [14, §§2–3] en este nuevo uso. Si la cadena liberada comparte marcas con la canónica en dos tramos, se permutan los interiores abiertos entre ellas. La ganancia de la cadena liberada queda acotada por su déficit ante el libre de la unión y se conserva al menos uno de los siete cruces intermedios. La segunda ancla garantiza la lectura del último cruce canónico en la franja interior. El ensayo de [14, (3)] sólo conserva el indicador local de sustitución entre marcas. Por eso los recortes de [02, §2] usan la subdivisión logarítmica de [07, (B3)] y no necesitan transferir ni $T^\tau$ ni las visitas. El costo es $\le K\ell^{-\chi/2}\delta^{-1/2}$. Si no hay dos tramos con marcas comunes, al menos siete pares libres son disjuntos. Se paga una celda por corte de la canónica y se amplía una unidad a cada lado. Al olvidar la coincidencia de tiempos entre piezas, las siete exigencias usan filas disjuntas. [14, (2)] da $K\delta^{-9}(\delta^{3/2})^7=K\delta^{3/2}$.

Para la inducción se mantienen el mismo $\tau$ y la misma madre de $\pi$ al bajar a cada hijo. La tolerancia $K h^{-1/3}$ sólo aumenta y se heredan optimalidad con exenciones y disjunción en marcas. Si falla la conclusión con $p_j=\Lambda^{-16}1000^{-j}$, cada grupo sin la fracción $p_{j-1}/4$ en uno de los hijos pares consume al menos $p_{j-1}l/3$ cortes grandes de la madre, descontando extremos. Hay menos de $57N/1000$ tales grupos. Las fracciones de tuplas necesarias en los restantes son $\ge(p_{j-1}/4)^9=\ell^{-o(1)}$. Se promedian los ensayos sobre las tuplas deterministas y se aplica Markov. Con la referencia lineal de tiempos de [14] fija se mantienen independientes entre grupos, pues se descartaron las condiciones globales y los ensayos no leen $\tau$. El precio de la mitad de éxitos es $\le2^N\ell^{-c_3 N/4}$ para algún $c_3>0$. La unión polinómica usa la malla de la pendiente de la madre y el tiempo de entrada, sin necesidad de mallar la referencia de la función afín.

## 5. Anclas, conservación del cruce y multiplicidad

Tomo $H\ge\ell^{1+c_1}$. En cada una de las tres cajas del padre e hijos, [08, (2)] en la madre canónica da pendiente relativa a la referencia con error $O_{\log}(H^{-1/3})$. (D) asegura viabilidad simultánea, y (2) en esas tres cajas da (6). Para (9), el tramo central se abre **después** de la primera marca real y se cierra **antes** de la segunda. Los extremos ficticios se dejan intactos. Las filas de ancla real incluidas en $I$ se eximen y se cobran. Cada duración exterior de una fila partida queda fija y su término constante $a_\tau$ se asigna una sola vez al interior. La diferencia de costos entre dos interiores coincide con la diferencia de costos de los caminos completos porque se conservan los pesos exteriores, las marcas y las duraciones exteriores. Esto prueba la optimalidad local de la rival. Para la canónica se conserva la optimalidad libre por sustitución. La duración total y las dos duraciones canónicas a los lados del corte se encierran usando las filas contiguas a las marcas reales, variando la altura nominal en a lo sumo dos. Las tres pendientes están a distancia relativa $O_{\log}(h^{-1/3})$ de $\tau$.

Con el cruce de la canónica impuesto en el interior, los óptimos locales de las dos partes se prolongan con las marcas y la **rival** exterior. La suma de los dos costos locales menos el central acota $X^\tau$ por arriba porque el nuevo recorrido es un candidato que impone el corte en el padre. Se deduce (9). Si $h<\ell$, la altura central puede superar $\ell$, pero es $\le2h+2$ y la estimación de [06, §2] con [08, (5)] hasta $4\ell$ basta. La sustracción tiene módulo acotado por la duración total $O(\ell h)$.

Fuera de la escala mínima el fracaso en $h/2$ produce una de dos bandas deterministas sin marcas comunes. El intervalo de distancias $[0.6c'h,0.9c'h]$ queda dentro de $[c'h/2,h/2]$ y entre anclas con márgenes de orden $h$. Para cualquier corte de esa banda se mantiene ahora el cruce de la **rival**. Con déficit central $b\le Cq_h+C_\theta\ell^\theta B_h$ se cumple
$$
 h^{-1/3}\sqrt{\Lambda+b/s_h}
 \le C\sqrt\Lambda\,h^{-1/3}+C\ell^{-3/4}
       +C_\theta h^{-1/3}(\ell^\theta B_h/s_h)^{1/2}=o(1)
$$
en $h\ge\ell$. Se obtienen pendientes comparables para las dos partes. Al liberarlas, la identidad de §2 da exactamente el déficit restante $0\le b'\le b$. Las pendientes siguen idénticas y la central es su promedio ponderado por alturas. Volver a aplicar [08, (2)] con $b'$ da
$$
 \Delta'\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)}.
$$
(2) en la unión y las partes y la absorción de §3 con $\alpha<\theta/5$ dan (10), pues los costos en $b'$ se absorben a la izquierda y $\ell^{2\alpha}q_h\ell^{-5/2}\le\ell^\theta B_h$. Se prolonga esta vez con la **canónica** exterior, lo que conserva exactamente el déficit ante el libre de la raíz. Se puede efectuar una liberación diferente para cada cruce requerido.

En $h\ge\ell^{39/20}$ la banda tiene altura mayor que $\ell^{19/10}$ para $\ell$ grande. Antes de liberar se aplica la separación de §4 de este dictamen. Hay $\gtrsim h\ell^{-\eta}$ cortes separados, cada uno con un testigo global después de liberar. Sean $Q_j$ los eventos de existencia de esos testigos para los $O(h)$ cortes deterministas de las dos bandas, con umbrales fijos de distancia y de déficit. La contribución a esta escala se domina puntualmente en regularidad por
$$
 C_\theta\ell^\theta B_h\,\frac{\ell^\eta}{h}\sum_j{\bf1}_{Q_j}.
$$
[08, (4)] a escala $h\ell^{-3\eta/2}$ cuesta por candidato $K C_\theta\ell^{\theta+\eta/2}B_h/s_h$ más excepción arbitraria. La razón de déficit tiene margen porque $\theta+\eta/2<1-Y/6$. El producto da (11). Para $\ell\le h<\ell^{39/20}$ se tiene $q_h/s_h\le\ell^{-1/5}$. [08, §3] sobre la banda antes de liberar usa $O(\Lambda)$ candidatos y basta [08, (4)] a escala comparable a $h$. En ambas zonas $B_h^2\le4q_h$. La suma diádica está dominada por $q_H/s_H$ por crecimiento de $h^{2/3}$. Elegir además $3\eta/2<\epsilon/2$ deja margen para logaritmos.

## 6. Visitas parciales en los tamaños pequeños

Es correcto que $X^\tau>0$ puede ocurrir sin omisión. En dos filas, si la única marca de la primera ocurre en $a$ y la única de la segunda en $b>a$, la canónica cruza en $b-$, y al exigir sólo la primera fila un óptimo afín cruza en $a+$ para minimizar la duración de la primera fila. Se obtiene $X^\tau=|d(\tau)|(b-a)>0$. En cambio, si se cobran todas las filas del padre, también entre anclas reales se cobra toda la duración. La sustracción es constante y $X>0$ requiere una omisión. El cobro por separado en las dos caras de [14, §5] es válido. (7) también es válida con el tope de (9) sin aprovechar ninguna omisión.

**Refuerzo propuesto para segunda lectura.** En las mismas alturas $H\ge\ell^{1+c_1}$, para $h<\ell$ sea $W$ el número de omisiones de $\pi$ en filas del padre a distancia $\le h+2$ de la división. Si $W=0$, la canónica central ya satisface las exigencias locales. Las filas de las marcas congeladas están exentas y para toda otra fila exigida sus marcas canónicas del padre quedan entre las anclas. Por ello se puede probar directamente con el interior de $\pi$ al imponer el corte, conservando la rival fuera. Si $I_0$ es el intervalo central cobrado y $b$ el déficit bruto de la rival allí, se obtiene
$$
 0\le X^\tau\le
 -b+C_\tau(I_0,V_{I_0}(\gamma))-C_\tau(I_0,V_{I_0}(\pi))
 \le |d(\tau)|\,V_{I_0}(\pi)\le C q_h .
$$
Se usaron $d<0$, la no negatividad de la duración de la rival y la duración canónica central $O(\ell h)$. Sumando el caso $W\ge1$ por (9), en toda escala pequeña elegida se tiene
$$
 X^\tau\le C q_h+C_\theta\ell^\theta W .
$$
Por [01, §5] la media de $W$ es $\le K q_h$, pues las filas están a distancia $\ge cH-\ell-O(1)\ge\ell$ de ambos bordes de la raíz.

En una escala pequeña no terminal, la separación de [08, §3] antes de liberar sigue siendo obligatoria en la banda vacía. El déficit bruto $\le C_\theta\ell^\theta$ es admisible en la banda de altura $\asymp h$, pues $h\ge\ell^\zeta$ y $\theta<1/100$. Para cada candidato se usa [08, (4)] en la raíz con peso uno para el primer término y, para el segundo, con los dos conteos que suman $W$, cada uno en su propia cara. El costo por escala es $\le K C_\theta\ell^{2\theta}q_h/s_h$. En la escala terminal basta la media directa $\le K C_\theta\ell^\theta\ell^{-1+\zeta}$. La suma hasta $\ell$ es $\le K C_\theta\ell^{2\theta}\ell^{-5/6}$ porque $\zeta<1/20$. Se absorbe en el lado derecho de (8). Así el mismo lado derecho de (8) sirve incluso para visitas parciales, sin requerir que incrementar exija omisión. Los testigos y la cuenta $W$ son comunes a todos los intervalos y referencias admisibles, lo que permite también el supremo en ellos con el padre y el corte en filas fijos.

## 7. Comprobaciones finitas

Para el contraejemplo de §1 enumeré los 9841 sufijos de longitud hasta ocho sobre tres letras. En las 41 formas posibles verifiqué la fracción condicional exacta por inserción RSK tras invertir tiempo y filas. Para los 1208 sufijos favorables, la maximización sobre las dos posiciones de cruce en la palabra completa confirmó $X=1$.

Para la aditividad enumeré las palabras de longitud hasta cuatro sobre cuatro filas, con marcas a tiempos $1,4,7,\ldots$ y extremo final $3n+2$ para longitud $n$. Usé los dos lados de cada marca y los extremos como candidatos, todas las intersecciones de un intervalo con exenciones permitidas y el corte central entre las filas dos y tres. Optimicé siete veces el peso menos la duración cargada, suprimiendo las constantes por fila. En 22006 elecciones de óptimo se verificó la optimalidad de las dos restricciones y la identidad de déficit residual de §2, con 2153 residuos positivos. De los 562 incrementos estrictamente positivos con ambas partes viables, 464 tenían una canónica ya admisible para las visitas. En todos éstos se verificó la cota por la duración canónica cargada en las unidades de la prueba. Estas comprobaciones detectan errores finitos. La refutación asintótica de la lectura irrestricta de (8) usa la probabilidad demostrada en §1.
