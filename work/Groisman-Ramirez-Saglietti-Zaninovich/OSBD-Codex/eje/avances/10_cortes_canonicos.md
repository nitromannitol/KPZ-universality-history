# Precio de imponer cortes de la geodésica libre

**13 de diciembre de 2026.** Primera parte de [09]. Se distingue el incremento no negativo al imponer un corte de la corrección con signo dentro de un bloque. Se prueba un enunciado reutilizable con cualquier centro de la regularidad indicada. Las primeras aplicaciones pueden usar la comparación ya obtenida en [06].

## 1. De visitas completas a visitas de un intervalo

Como en [08] las cajas son de relojes de Poisson de tasa uno independientes en una ventana polinómica. Se fija $D=\sqrt\ell$, $q_h=h/\ell$, $s_h=D h^{1/3}$, $w_h=s_h^2$ para toda la ventana. Se usan los últimos cruces de la canónica inferior $\pi$. En cada caja se entiende $D_I$ como déficit respecto del libre para imponer todas las visitas en $I$. $K$ permite factores polilogarítmicos, y cada cota simultánea tiene fallo $O_A(\ell^{-A})$ para cualquier $A>0$. Los extremos físicos admiten límites laterales. Los centros pueden depender de $\ell$.

Sea $5/6\le\xi\le1$. Para un centro $v_*(\lambda)$ se pide en compactos de $\lambda/\ell\in(0,\infty)$
$$
 0\le v_*(\lambda)\le C/\ell,\qquad
 \ell|v_*(\lambda)-v_*(\lambda')|\le
 C_\epsilon\ell^\epsilon\left(|\lambda-\lambda'|/\ell+\ell^{-\xi}\right)
                                                               \tag{V}
$$
para todo $\epsilon>0$. Supongamos que simultáneamente en todas las cajas de alturas $h$ y pendientes temporales comparables $\lambda$,
$$
 |D_{\rm total}-h v_*(\lambda)|\le C_\epsilon\ell^\epsilon B_h,\qquad
 B_h=1+\sqrt{q_h}+q_h\ell^{-\xi}.                                \tag{D}
$$
Es [06, (3)] cuando $\xi=5/6$ y $v_*=v$ de [02]. En el uso local de este apartado basta conocer (D) hasta la altura en estudio, en compactos ampliados. En todas las implicaciones con pérdida arbitraria $\ell^\epsilon$ se aplica la hipótesis con una pérdida menor, por ejemplo $\epsilon/20$.

Se tiene entonces simultáneamente
$$
 |D_I-|I|v_*(\lambda)|\le C_\epsilon'\ell^\epsilon B_{|I|}
                 \quad\text{para todo intervalo }I.             \tag{1}
$$

**Prueba.** Sea $l=|I|$. Para $l\le\ell$ basta encerrar $I$ en un tramo de $l'=\min(h,\max(l,\lceil\Lambda^{12}\rceil))$ filas consecutivas y usar la restricción de la canónica entre sus propios cortes. La pendiente es comparable por [08, (2)] o por ser toda la caja. Se imponen todas las visitas allí, de costo $O_\epsilon(\ell^\epsilon)$ por (D), y se conserva fuera la canónica. Incluimos el intervalo vacío con costo cero. Para $l\ge\ell$ se hace esto mismo en $I$ sin ampliación. La pendiente relativa cambia en $\le K l^{-1/3}$ por [08, (2)] y
$$
 q_l l^{-1/3}\le B_l.                                             \tag{2}
$$
En efecto si $l\le\ell^3$ es a lo sumo $\sqrt{q_l}$ y si $l\ge\ell^3$ es a lo sumo $q_l/\ell$. Se obtiene el signo alto por (V).

Para el signo bajo basta un óptimo de visitas de pérdida $b<l v_*(\lambda)\le C q_l$. Por [08, (2)] en la restricción a $I$, su cambio relativo de pendiente es
$$
 \Delta\le K l^{-1/3}+C\sqrt{b/(Dl)}
          \le K(l^{-1/3}+\ell^{-3/4}).
$$
Esta restricción visita todas las filas entre sus propios cortes. Reoptimizarla libremente reduce el déficit global a un valor no negativo
$$
 b'\le b-D_{\rm total}^{I}\le
 C_\eta\ell^\eta\big(B_l+q_l K\ell^{-3/4}\big)
$$
por (D), (V), (2) y la pendiente ya comparable, para $\eta$ arbitrario. Se conservan los cortes, por lo cual
$$
 q_l\Delta\le K q_l l^{-1/3}
             +C q_l\sqrt{b'/(Dl)}
 \le C_\eta'\ell^{2\eta} B_l .
$$
En la última desigualdad se usó $B_l/q_l\le 2q_l^{-1/2}+\ell^{-\xi}$ y
$\ell^{-3/4}\sqrt{B_l/q_l+\ell^{-3/4}}\le C B_l/q_l$, pues $B_l/q_l\ge\ell^{-1}$. Las dos aplicaciones de duración son admisibles por el margen verificado en la primera. Aplicar de nuevo (V) y (D) al costo que ya se pagó en $I$ demuestra (1). Esta prueba controla el cambio de centro de una restricción sin suponer convexidad de $v_*$.
## 2. Un solo corte en un padre escogido por la canónica

En una caja raíz **determinista** de $M\le\ell^3$ filas, pendiente $\lambda\asymp\ell$, sea $P$ una franja determinista de $H$ filas, $\ell^{1+c}\le H\le M$ para $c>0$ fijo. Se elige un corte determinista $f$ en su tercio medio, con hijos $P_1,P_2$. Las cajas sobre estas franjas usan siempre los cortes temporales de la canónica **raíz**. Sea $J$ un intervalo de visitas de la raíz. Para una franja $U$ escribimos $D^\pi(U)=D^{U}_{J\cap U}$ calculado entre esos tiempos. Ponemos
$$
 X(P,f)=D^\pi(P_1)+D^\pi(P_2)-D^\pi(P)\ge0.                        \tag{3}
$$
La desigualdad es concatenación y aditividad del libre a lo largo de $\pi$. En caso de inviabilidad en alguna de las tres cajas ponemos $X=0$. Por (D) y [08, (2)] esto sólo puede suceder en la excepción simultánea. Los cálculos son uniformes en $J$ y la mayoración vale incluso para el supremo en $J$ con esa convención.

Sea $\ell^{1+c}\le r\le H$, $r\le\ell^{3/2}$. Para una partición jerárquica del intervalo de $M$ filas en bloques terminales de tamaños $\asymp r$, con divisiones en el tercio medio, admitiendo ajustar constantes fijas en las cotas de altura, se tiene bajo (V) y (D)
$$
 \mathbb E\sum_{P\ {\rm interno}} X(P,f_P)
 \le C_\epsilon \ell^\epsilon q_M
 \left(\frac1{s_r}+\frac{1+q_M\ell^{-2\xi}}{\ell^{5/4}}\right).
                                                                  \tag{4}
$$
Basta una partición determinista de profundidad logarítmica en la que todos los padres tienen altura al menos $c' r$ y están contenidos en la raíz, incluso si sólo se parte una subfranja. La regularidad para la demostración se pide en toda la ventana antes de seleccionar los tiempos. En particular se puede telescopar (3) en el evento simultáneo.

### 2.1. Anclas de un incremento positivo

Fijemos un óptimo restringido del padre. Una marca común es una que recoge también $\pi$. Para $h$ en la lista $H, H/2,H/4,\ldots$ que se detiene en $[\ell^\delta,2\ell^\delta)$ con $0<\delta<\min(c/4,1/16)$, buscamos una marca común a cada lado de $f$ a distancia en filas entre $h/8$ y $h$. Las distancias se miden desde la frontera del corte (las filas más cercanas están a distancia $1/2$). Se admiten los extremos del padre como anclas ficticias en $h=H$. Elegimos la **menor** escala con ambas anclas y congelamos esas dos marcas reales o los extremos usados. El redondeo de las fracciones no altera las comparabilidades.

La subcaja central entre anclas incluye la fila de cada marca real, pero el tiempo va desde justo después de la primera hasta justo antes de la segunda, omitiendo ambas marcas. Para un extremo ficticio se usa el mismo corte del padre. La canónica restringida es libre entre estos extremos por sustitución, y la rival es óptima para las visitas de $J$ en las filas interiores, quitando de la exigencia cualquier fila de una marca congelada. El intervalo resultante $I$ puede ser vacío. No se elimina una fila del borde ficticio. Las dos rutas se prolongan hacia las marcas congeladas sin conflicto, incluso si se recogen más marcas en la fila de la ancla. La altura $n$ es comparable con $h$. En esta caja las duraciones libres total y hasta y desde $f$ tienen pendientes relativas a $\lambda$ iguales a $1+O_{\log}(h^{-1/3})$. En efecto el tiempo de cada marca de $\pi$ está entre sus dos cortes contiguos. Cada duración se encierra por duraciones canónicas con diferencia de a lo sumo dos filas y se usa [08, (2)]. El mismo argumento vale con una marca de borde y un extremo ficticio.

Sea $b$ el déficit de la rival en esta caja y sea $\mu$ su pendiente de caja. Se tiene $b=D_I$ por optimalidad, con $b\le C_\eta\ell^\eta q_h$ si $h\ge\ell$ y $b\le C_\eta\ell^\eta$ si $h<\ell$, por (1). Para imponer $f$ en el padre basta sustituir dentro de las anclas por dos óptimos de las visitas en los dos lados del corte canónico. Antes y después de las anclas permanecen los tramos de la rival. La concatenación es viable y las filas con marcas congeladas siguen visitadas. Por (1), (V) y (2), el déficit de ese reemplazo frente al libre central es $\le |I|v_*(\mu)+C_\eta\ell^{2\eta}B_h$, mientras que $b\ge |I|v_*(\mu)-C_\eta\ell^\eta B_h$. Por tanto
$$
 X(P,f)\le C_\eta'\ell^{2\eta}B_h.                               \tag{5}
$$
Si $X(P,f)>0$, debe además haber una **omisión de la canónica** en $I$, pues en otro caso la canónica central ya visita $I$, tiene déficit cero y respeta el cruce impuesto. Así, en la escala mínima basta una omisión a distancia $\le 3\ell^\delta$ del corte.
### 2.2. El precio de la escala elegida

Fuera de la escala mínima, la escala anterior $h/2$ fracasó en algún lado del corte. En ese lado el tramo de distancias entre $7h/100$ y $h/10$ no contiene marcas comunes, porque está dentro de $[h/16,h/2]$. También está estrictamente entre las anclas elegidas y a distancia $\gtrsim h$ de ellas, incluso si se utilizó un extremo ficticio. En cualquier corte $f'$ de ese tramo mantenemos el cruce **de la rival** y liberamos las dos partes de la caja central. Afirmamos que se obtiene una cadena de déficit $\le C_\eta\ell^{5\eta}B_h$ en la raíz, prolongando con $\pi$ fuera de las anclas.

Para $h<\ell$ basta el déficit $b$ ya acotado. Para $h\ge\ell$, las dos duraciones de la rival tienen pendientes comparables a $\mu$ por [08, (2)], pues
$$
 h^{-1/3}\sqrt{\Lambda+b/s_h}
     \le K h^{-1/3}+C_\eta\ell^{\eta/2-3/4}.
$$
El costo agregado de las visitas en las dos subcajas acota por abajo la ganancia al liberarlas, por (1) con los intervalos correspondientes. Así, si $\Delta$ acota los dos cambios relativos de pendiente y $b'$ es el déficit restante, entonces
$$
 b'\le C_\eta\ell^{2\eta}(B_h+q_h\Delta).
$$
Se vuelve a usar [08, (2)] con $b'$ conservando el cruce, como en §1. Se obtiene $q_h\Delta\le C_\eta\ell^{2\eta}B_h$ (aumentando el exponente en $\eta$ si se absorben logaritmos), y de ahí la afirmación. La subcaja central se prolonga con las marcas congeladas y con $\pi$, por lo que su déficit se transfiere sin costo a la raíz.

Fijamos un parámetro $0<\zeta<1/20$ y usamos dentro del tramo vacío de marcas comunes bloques completos de una malla determinista de tamaño
$$
 m=\lfloor\min(h/1000,\ell^{9/4-\zeta})\rfloor.
$$
Hay $\gtrsim h/m$ bloques. La suma de los déficits locales de la rival original en ellos es $\le b$, por sustitución en la caja entre anclas. Para $h\ge\ell$ la fracción que supera $s_m/(2\Lambda)$ es por tanto
$$
 \le K\ell^\eta q_m/s_m\le K\ell^{\eta-2\zeta/3}=o(1)
$$
si $\eta<\zeta/4$. Si $h<\ell$, $b\ll s_m/\Lambda$ directamente. La duración de $\pi$ en los bloques es comparable por [08, (2)]. Por [08, §3], en cada bloque restante hay una frontera de su malla en que los tiempos de la rival y de $\pi$ difieren al menos en $w_m/\Lambda^3$. Se requieren así $\gtrsim h/m$ cortes distintos, entre $O_{\log}(h/m)$ candidatos en los dos tramos deterministas. La disjunción se usó antes de liberar, la separación se conserva en el corte elegido al liberar.

Por [08, (4)] de peso uno en la raíz, la probabilidad para cada corte de un testigo con el déficit anterior es $\le K\ell^{5\eta}B_h/s_m$ más el fallo arbitrario. En efecto, los márgenes son $\gtrsim h$. El cociente $B_h/s_m$ tiende a cero con margen de potencia. Hasta $m\asymp h$, el último término de $B_h/s_h$ es $h^{2/3}\ell^{-3/2-\xi}$ y los otros dos son $\le C(\ell^{-1/2}+h^{1/6}/\ell)$. Después del tope $s_m\asymp\ell^{5/4-\zeta/3}$ y $B_h\le C\ell^{7/6}$ para $h\le\ell^3$. Se toma $\eta$ suficientemente pequeño. Al multiplicar (5) por la cuenta de testigos y dividir por la multiplicidad necesaria se obtiene para $h\ge\ell$
$$
 \mathbb E[ X(P,f){\bf1}_{\{\text{escala } h,\ {\rm regular}\}} ]
 \le K\ell^{7\eta} B_h^2/s_m+O_A(\ell^{-A}).                     \tag{6}
$$

Para $h<\ell$ usamos además la omisión necesaria de §2.1. En cada corte candidato cobramos el número de omisiones de $\pi$ a distancia $\le 2h+2$ de $f$, a un lado y al otro de ese candidato separadamente. Por [01, §5] cada una tiene probabilidad $\le K/\ell$, ya que $f$ dista $\gtrsim H\gg\ell$ de los bordes de la raíz. Se conserva la canónica con su costo en esa cara al usar [08, (4)]. El precio es $\le K\ell^{7\eta}q_h/s_h$ en lugar del derecho de (6), porque $m\asymp h$ y $B_h=O(1)$. En la escala mínima el precio directo de §2.1 es $\le K\ell^{2\eta+\delta-1}$. Esta cantidad es $O(K\ell^{2\eta}\ell^{-5/6})$. Los fallos de regularidad global se pagan por momentos polinómicos de las marcas con la convención de (3).

### 2.3. Suma

En $h\ge\ell$, $B_h^2\le C q_h(1+q_h\ell^{-2\xi})$. Para un padre de altura $H$, la suma diádica de $q_h/s_h$ hasta $H$ es $O(q_H/s_H)$, por crecimiento como $h^{2/3}$. Los términos que incluyen $q_h\ell^{-2\xi}$ antes del tope tienen este factor acotado, pues $9/4-\zeta<1+2\xi$. Desde el tope se usa $\ell^{-5/4+\zeta/3}(1+q_M\ell^{-2\xi})$ por $q_h$. Las escalas pequeñas cuestan a lo sumo $K\ell^{7\eta}q_\ell/s_\ell$ por padre. Como $H\gtrsim r$, el precio combinado por padre es
$$
 \le K\ell^{7\eta} q_H\left(s_r^{-1}+
           (1+q_M\ell^{-2\xi})\ell^{-5/4+\zeta/3}\right).
$$
La suma de $q_H$ en los padres es $O(q_M\log M)$. Escoger primero $\zeta$ y luego $\eta$ suficientemente pequeños según $\epsilon$ da (4). Para una selección diferente del óptimo se puede sumar sobre los mismos testigos necesarios. En particular no se condicionó la ley de los tiempos del padre a la decisión de imponer el corte.
## 3. Puntaje local de un bloque completo

Fijar $r=\lceil\ell^\alpha\rceil$, $1<\alpha\le3/2$. Todos los parámetros se toman a la escala común $\ell$. En un bloque $P_i$ de $r$ filas de la canónica, sea $D_i^\pi$ el déficit de las visitas a **todas** esas filas entre sus propios cortes canónicos. Escribamos $S_i^{[r]}$ por la suma en el bloque de los costos individuales que se obtienen entre dos marcas canónicas a distancia $\le r$ en filas a ambos lados de la fila omitida, manteniendo ambas. Cada costo se trunca por arriba en $K_*$ suficientemente grande, se usa ese tope si no hay candidato y se usa cero si la fila está visitada. Se consideran bloques con márgenes $\ge4r$ en la caja. Por (Dur) hay marcas cercanas y el corte canónico al entrar o salir del bloque se lee allí. Más precisamente, el último cruce antes de la siguiente marca recogida se toma justo antes de esa marca, y si no hay marca en el radio de lectura $r$ se define todo el puntaje siguiente como cero. Esta última convención falla con probabilidad de potencia arbitraria. Definimos
$$
 F_i=[D_i^\pi-S_i^{[r]}]_{-L}^{L},
 \qquad L=\ell^\eta q_r,\qquad g_r=q_r\ell^{-5/6}.                 \tag{7}
$$
Los corchetes son recorte al intervalo indicado, con saturación en $L$ para inviabilidad. Aquí $\eta>0$ puede ser arbitrariamente pequeño. La regla es invariante bajo traslaciones temporales, sólo lee la canónica y los relojes del bloque ampliado en $r$ filas a cada lado, y no depende de la pendiente. Las marcas posteriores al corte de salida no se usan dentro del cálculo del libre del bloque. En la rejilla de la palabra, si no se abandona la fila hasta el último instante antes de una marca situada varias filas más arriba, todos los cortes intermedios se hacen en ese límite lateral. El último cruce se determina así por la lista de marcas recogidas.

En el evento simultáneo, por [06, (3)] y (SP), no actúa el recorte de (7) tomando pérdidas de potencia menores que $\eta$. Para una caja raíz determinista de altura $M$ y un bloque con esos márgenes,
$$
 \mathbb E |S_i^{[r]}-S_{P_i}|\le K q_r/s_r.                      \tag{8}
$$
En efecto la discrepancia exige, salvo excepciones de inserción corta, que el arco de la visita individual tenga longitud $\ge r$ en un lado. En una banda de altura comparable con $r$ de ese lado se usan (Sep) y (4) de [08] en la raíz con costo la omisión por $\pi$ en la fila. La probabilidad de omisión es $\le K/\ell$ por [01, §5]. El número de candidatos por fila es polilogarítmico y el costo de la discrepancia también, salvo las excepciones pagadas por momentos.

**Primera media en una caja de altura comparable con $r$.** Si $M\asymp r$ y los márgenes son sólo $\ge c' r$ para una constante $c'>1$ fija, entonces
$$
 \mathbb E|F_i|\le C_\epsilon\ell^\epsilon g_r.                    \tag{9}
$$
Se puede disminuir el margen de (8) hasta el mismo valor manteniendo el radio $r$. En el signo bajo de $D_i^\pi$ se usa que imponer sólo las visitas del bloque a nivel de la caja raíz cuesta a lo sumo $D_i^\pi$. El ahorro frente a $S_{P_i}$ se acota por [01, (5)] y [02, §5] en la raíz, con la potencia $5/6$. En el paso de [02, §5] del evento simultáneo (U) al ahorro de arcos largos se puede tomar cualquier intervalo de visitas, pues el conteo de cortes usa $M$ y en cada subcaja (U) vale para cualquier intervalo. La condición $|J|\ge M/2$ fue necesaria para invocar (I) en la inducción que ya dio (U). Se usan aquí $M\asymp r\le C\ell^{3/2}$ y $M\ge\ell^{1+c}$ con $c<\alpha-1$.
En el signo alto de $D_i^\pi$ se usa la prueba de [06, §§1–2] **respecto de la canónica raíz**. Llamamos fallidas del bloque a las omisiones de $\mathcal X$ de [01, (4)] y a las otras cuyo injerto aislado de costo $c_j$, elegido como en [06, §1], no deje $3d_j$ filas hasta ambos bordes del bloque. Aquí $d_j$ es el máximo de la longitud de su arco y $\lceil\ell^{1/8}\rceil$. Las restantes se reparan dentro del bloque con ese injerto. Los intervalos de radio $2d_j$ son disjuntos y tienen marcas en los extremos. Se aplica la reparación de [06, §2] en el bloque entre cortes canónicos. La inserción de los injertos no toca los cortes de borde ni las últimas $m$ filas de la escalera terminal de esa prueba. El costo es a lo sumo
$$
 S_{P_i}+K\,\#\{\text{fallidas del bloque}\}.                     \tag{10}
$$
Aquí **no** se agrega una constante polilogarítmica si la cuenta es cero. Si no hay fallidas, insertar todos los arcos en $\pi$ visita ya todas las filas entre los dos cortes y basta. Si hay una o más se cobra la escalera adicional a una de ellas. La falta de una marca en la última fila queda así incluida. Las excepciones se pagan en el puntaje truncado.

Por [01, (4)] el costo esperado de las primeras fallidas es $\le C_\epsilon\ell^\epsilon g_r$. Para las segundas, las omitidas en las $O(\ell^{1/8})$ filas extremas cuestan $K\ell^{-7/8}$. Si el arco tiene largo en $[h,2h)$ con $h\gtrsim\ell^{1/8}$ y $h\le2\ell$, la visita individual da una rival de déficit polilogarítmico disjunta de $\pi$ en el interior del arco. En una banda de altura $\asymp h$ estrictamente interior se aplica (Sep). Los candidatos de la malla a distancia $O(h)$ del borde artificial son polilogarítmicos y tienen márgenes en la raíz de orden $r$. En (4) de [08] se cobra el número de omisiones en las $O(h)$ filas de borde, a un lado y otro del candidato separadamente. La cuenta esperada es $K q_h/s_h$ por escala. Su suma es $K\ell^{-5/6}\le K g_r$. Esto acredita (10) en media en el evento regular y con (8) prueba (9).

**Supremo en los extremos de la banda.** En la banda determinista de $9r$ filas centrada en $P_i$, sean las entradas y salidas dos celdas deterministas de anchura $\le K w_r$, diferencia de centros $9r\lambda+O_{\log}(w_r)$. Entonces
$$
 \mathbb E\sup_{\text{dos extremos}} |F_i|\le C_\epsilon\ell^\epsilon g_r .
                                                                  \tag{11}
$$
Se aplica [02, §2, (TRm)] usando (9) en los vértices de todos los recortes. Los recortes dejan en cada lado más de $2r$ filas desde el bloque, conservan el radio de lectura, la regla y el truncamiento. En caso de coincidencia entre encuentros, los tiempos de los cortes del bloque se conservan porque se leen en las propias marcas interiores. En la excepción en que falta una marca en el radio se usa la misma regla local de cero. El valor absoluto es un puntaje canónico local no negativo, acotado por el polinomio $L$. Los anchos polilogarítmicos se cubren primero con celdas de ancho $w_r$. La pérdida de potencia de entrada en (9) se toma menor que $\epsilon$. Esto prueba (11) y concluye la parte de [09] que no requiere la ley de reinserción.
