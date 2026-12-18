# Auditoría de la separación, la jerarquía afín y el arranque directo

**13 de diciembre de 2026. Dictamen favorable para [115, (1)](115_arranque_directo_y_pendiente_de_apoyo.md), en todo $3<Y<6$ fijo, con las entradas especificadas a continuación.** Revisé [14](14_separacion_visitas.md), [22](22_visitas_afines.md), [23](23_jerarquia_afin.md), [24](24_iteracion_afin.md) y [115, §§1–2]. Prefijos SHA-256 respectivos 25c93e89269f808b, 4ca7ad5cab8afef4, 06abc5cdc98b63cd, 539a994f7e0c8ec3 y 46c6907530d1f715. No hallé una dependencia matemática faltante en esta implicación. Para incorporarla hay que conservar las siguientes distinciones.

* La primera etapa extiende **las pruebas** de [23] y [24] a $P=8/3$. Los enunciados impresos empiezan en $P=3$. Toda la etapa usa la hipótesis ordinaria. Tampoco se puede aplicar literalmente [14, (B)] con el error afín en las alturas grandes.
* La regla individual localizada debe exigir la visita de la fila omitida. En el costo afín una fila de ancla real puede quedar eximida de la visita y seguir cargada por su duración. Eliminar el cargo completo invalidaría el empalme.
* [112] sustituye (SP). Sigue haciendo falta la estimación de omisión de **una fila determinada**, incluida la versión con márgenes proporcionales para la banda de [21, §5]. En la raíz auxiliar se necesita el argumento adicional de esa sección, pues el enunciado de [18, (1)] sólo llega a $C\ell^6$.
* El cálculo de [14, (2)] admite el ancho de potencia por ser de dos líneas. El ensayo de tres brazos se usa con ancho logarítmico y exponente $9/8$. Las esperanzas se estiman en datos deterministas antes de seleccionar cajas. Ningún paso usa una ley condicional de geodésicas con tiempos elegidos por un óptimo de visitas.

## 1. Entradas, escalas y orden lógico

La ley es el producto de relojes de Poisson de tasa uno por filas. Se fija una ventana de grado polinómico arbitrario y la pendiente temporal $\lambda$ satisface $\lambda/\ell$ en un compacto de $(0,\infty)$, ampliable. Las cotas simultáneas admiten ambos lados de cada punta, todos los intervalos de filas y fallo $O_A(\ell^{-A})$ para todo $A$ fijo, aumentando constantes. Se elige la potencia de fallo antes de las uniones e integraciones con costos polinómicos. Con $\Lambda$ como en [08] y $K$ una constante por una potencia fija de $\Lambda$, uso
$$
 q_h=h/\ell,\quad B_h=1+\sqrt{q_h},\quad s_h=\sqrt\ell\,h^{1/3},\quad
 w_h=s_h^2,\quad p(\lambda)=(1+\sqrt\lambda)^{-2},\quad d=\kappa p'.
$$
En los términos principales se usa la pendiente verdadera. Las escalas de cotas con $\sqrt\lambda$ y $\sqrt\ell$ son comparables.

Tomo como entradas [01]–[08], [10]–[13], [18], [20]–[21], con los alcances que verifico abajo y las precisiones de las auditorías de [ahorro](auditoria_coeficiente_ahorro.md), [conteos](auditoria_coeficiente_conteos.md) y [geometría](auditoria_coeficiente_geometria.md). El dictamen comprueba la implicación desde esos insumos. En particular se conservan la restricción de $P_*$ fuera de $J_I$ durante **todo** el paso por $U$ en [01], la visita obligatoria en [02, §2] y [20, §3], el criterio corregido de [04, (V)] en vez de la frase falsa de [P, Lema 6], los datos exteriores y los dos valores $I(H)$ al desintegrar en [04], y la justificación de la isometría de [05]. Se usa [06, (3)](06_puntaje_y_campo.md) para $D_{\rm total}$ con inviabilidad de costo infinito. No interviene una identificación con perfiles físicos en puntas marcadas.

**Geometría.** [113, (1), (2), (10)](113_colas_de_charlier_por_el_semigrupo.md) aporta la cola escalar en $t\ge n$, las brechas estrictas y la tangente para **toda duración**, también $t<n$. Así queda cubierto el insumo separado de [08, (1)](08_geometria_minima.md). De [08, (2)] uso para cada subfranja de $l\ge c_0\Lambda^{12}$ filas de una cadena de déficit $b$
$$
 \left|\frac{V_l/l-\lambda}{\ell}\right|
 \le C\sqrt\Lambda\,l^{-1/3}+C\sqrt{\frac{b}{\sqrt\ell\,l}}
$$
cuando el lado derecho tiende a cero. El déficit de la subfranja no aumenta por restricción. El módulo [07, (MC3)](07_tres_brazos.md) se obtiene en los corredores requeridos por las secantes verificadas en la auditoría geométrica, §3. La versión fina se usa en [08, §3]. La anticoncentración [08, (4)] permite peso uno o un costo de la canónica en **una** cara, en caja y corte deterministas y con cociente de tolerancia decreciente como potencia.

En [112, (2)](112_dispersion_en_todas_las_cadenas_casi_optimas.md) basta $r=1$, $a=b=0$ en su notación. La cuenta de omisiones de cada óptimo en $J$ es $\le K(1+|J|/\ell)$, incluso al tocar bordes. Para $\Pr(O_i)\le K/\ell$ en [22, §4] se usa [01, §5](01_dos_omisiones.md), con altura de al menos $\ell^{1+c}$ y márgenes de al menos $\ell$. Para una altura de potencia con márgenes proporcionales se conserva [08, §5, primer apartado], según la auditoría de conteos, §§5.4 y 6.1. La versión en celdas para una fila en [21, §5] resulta de ese apartado y la recursión de puntajes canónicos.

**Qué se toma de [15]–[17].** Se usa la receta de [15, (1)](15_centro_canonicidad.md) también a tamaños mayores, como define [23]. En una raíz determinista de $M_0=\lceil\ell^{120}\rceil$ filas de duración $M_0\lambda$, bloque de $R$ filas con margen izquierdo $\lfloor(M_0-R)/2\rfloor$, se pone
$$
 v_R(\lambda)=R^{-1}\mathbb E[D^\pi(R)\wedge\ell^{10}],
$$
entre los últimos cruces de la canónica libre inferior de la raíz. El centro es boreliano y es el mismo para todas las elecciones de pérdidas, grados y precisiones auxiliares. En particular condicionalmente al número de marcas la palabra de filas es uniforme y la regla del costo sólo usa el orden. También se usan las reglas locales y la partición de [15, §§2,4], y el árbol definido en [16, §2]. Se prescinde de todas las conclusiones de comparación de [15]–[17].

## 2. Costo afín y conservación de los cruces en [22]

Escribo $v$ para el centro determinista de una etapa. Con $\rho(x)=x^2+\ell^{-1/2}|x|+\ell^{-10}$ se suponen [22, (A), (D)] hasta $H_*\le\ell^Y$, $3\le Y<6$. La pérdida fija $\theta$ de (D) es menor que $\min(1/100,(1-Y/6)/20)$. La de (A) es arbitraria. Para $I$ intervalo de $l$ filas y $E$ formado por algunas de las extremas de la caja pertenecientes a $I$, se resta
$$
 C_\tau(I,V)=l v(\tau)+d(\tau)(V-\tau l).
$$
Se minimiza el déficit menos este término exigiendo visitas en $I\setminus E$. Se tiene $C_\tau\le Cq_l$ siempre, pues $V\ge0$ y $d<0$. Si $I$ es vacío, $T=0$.

En la palabra finita se desdobla cada marca en su lado anterior y posterior, en orden, y se usan los intervalos compactos entre marcas con los lados correspondientes. En cada elección de esos intervalos para los cortes queda un poliedro compacto ordenado, cuentas constantes y costo afín en tiempos reales. La inviabilidad se trata aparte. Esto permite mínimos medibles y supremos en celdas a referencia fija, incluso con cortes de duración cero. Se pueden saturar las marcas disponibles entre cortes. Los mínimos y máximos coordenados de dos tablas de cruces conservan el peso agregado. Por ello existe la canónica de últimos cruces simultáneos, ordenada al mover ambas puntas y hereditaria entre sus vértices por sustitución. En el interior, el cruce se lee justo antes de la primera marca recogida en filas posteriores, cuando existe.

Hay dos restas de signos opuestos. Si se mantienen los cortes de una minimizadora $\gamma$ de $T$, sus restricciones minimizan el problema correspondiente y los cargos afines se suman. El déficit que queda al liberar todas las piezas es
$$
 L-\sum_i L_i=b_\gamma-\sum_i b_{\gamma,i}
       =T_{\rm padre}^{\tau}-\sum_i T_i^{\tau,\gamma}\ \ge0 .
$$
Los $L_i$ son los libres en las piezas entre esos cortes. Si se imponen los cortes de la canónica $\pi$, se tiene $L=\sum_i L_i^\pi$. El incremento por esa imposición es $\sum_i T_i^{\tau,\pi}-T_{\rm padre}^\tau\ge0$. En ambas fórmulas se intersecan las exigencias y exenciones con las filas de las piezas y se conserva $\tau$.

**Control de un intervalo.** Para $1\le l\le\ell^6$ se verifica
$$
 q_l(l^{-2/3}+\ell^{-1/2}l^{-1/3}+\ell^{-10}+\ell^{-5/2})\le C B_l.
$$
Los dos primeros sumandos divididos por $\sqrt{q_l}$ son $l^{-1/6}/\sqrt\ell$ y $l^{1/6}/\ell$, y $\sqrt{q_l}\le\ell^{5/2}$. Para el signo alto de [22, (2)] se fijan los cruces libres de $I$ y se visita todo el intervalo. Si $l\ge\ell$ el error relativo de pendiente frente a la madre es $\le K l^{-1/3}$. Si $l<\ell$ se amplía a $\min(h,\max(l,\lceil\Lambda^{12}\rceil))$, donde $h$ es la altura de la caja. Esa pendiente es comparable, la duración a lo sumo $C\ell^2$ y el cargo en $I$ acotado en módulo. Se usa (D) hasta $h$.

Para el signo bajo basta $C_\tau\le Cq_l$ cuando $l\le2\ell$. En otro caso, si la rival da costo negativo, $b\le Cq_l$. En $J=I\setminus E$ quedan al menos $l-2$ filas consecutivas y al retirar los cargos extremos se pierde por arriba a lo sumo $C/\ell$. La primera aplicación de duración da pendiente comparable por $K l^{-1/3}+C\ell^{-3/4}=o(1)$. Liberar $J$ da $0\le b'\le b-D_{\rm total}^J$. La misma duración, ahora con $b'$, da un error relativo frente a la madre de a lo sumo
$$
 K l^{-1/3}+C\sqrt{b'/(\sqrt\ell\,l)}.
$$
Al aplicar (A) con $\alpha'<\min(\alpha,\theta)/5$, la contribución cuadrática de la raíz se acota por $C\ell^{\alpha'-3/2}b'$ y la lineal por $b'/4+C\ell^{2\alpha'}q_l\ell^{-5/2}$. El primer término de duración se absorbe con la cuenta anterior, incluidos los logaritmos. Así, con $\Delta=|\lambda-\tau|/\ell$,
$$
 |T^\tau_{I,E}|\le C_{\theta,\alpha}
        \big(\ell^\theta B_l+\ell^\alpha q_l\rho(\Delta)\big).
$$
Si $\Delta\le K h^{-1/3}$ se obtiene $C_\theta\ell^\theta B_h$ eligiendo $\alpha$ menor. Este argumento controla intervalos y no presupone una estimación ordinaria de visitas parciales a altura $h$.

## 3. Separación de [14, §§2–4] con la sustitución de [22, §3]

La desigualdad $q_h h^{-1/3}/\sqrt{q_h}=h^{1/6}/\sqrt\ell$ muestra la dificultad de invocar directamente [14, (B)] sobre $\ell^3$. Revisé cada uso de las hipótesis ordinarias. Se pueden reemplazar por las dos comparaciones afines en la base y en el grupo de ocho tramos.

### Ensayos deterministas

Fijo $\chi=\frac12\min(1/3,1-Y/6)$ y $a=\ell^{-\xi}$ con $0<\xi<\min(1/10,\chi/4)$. Este $a$ es el ancho relativo llamado $d$ en [14]. Para $l\gtrsim\ell^{3/2}$ y dos intervalos de extremos de anchos $\le K a w_l$, con pendiente comparable entre centros, [14, (2)] cuesta $K a^{3/2}$ más un fallo arbitrario. Para verificar la extensión al ancho indicado se comparan la suma de los dos libres de los pares **originales** y el máximo doble de conexiones ordenadas. La construcción de tablas separadas de [07, §2] con dos cadenas pierde a lo sumo $O(1)$ en las marcas extremas. La desigualdad cuadrangular se sigue tomando mínimos y máximos de esas tablas. La suma de tangentes por las duraciones es invariante por el reordenamiento. La variación al mover las entradas se encierra entre las variaciones con ambas salidas en un extremo común de la ventana, invirtiendo tiempo y filas. Para mover las salidas desde un origen común se usa, sin escalera,
$$
 P_2(u,v)=X_1(u)+X_1(v)-\min_{[u,v]}(X_1-X_2).
$$
Es la fórmula de una inserción de [07, §2]. Por (MC3), en esos anclajes deterministas las variaciones centradas de simples y doble son $\le K(1+\sqrt a\,s_l)$. Aquí $K a w_l=o(w_l)$ y $a w_l$ crece como potencia. En el par de centros comunes la primera brecha estricta queda $\le K'\sqrt a\,s_l$ por Greene. [113, (2)] en ese punto da el exponente $3/2$. La cota impresa de [08, (3)] sola, con su ancho logarítmico específico, no bastaría.

Para el ensayo de [14, (3)] las dos marcas de ancla en la franja interior $J$ encierran el corte $j$. La segunda asegura que la marca que determina el último cruce está en $J$. La sustitución entre ellas de pérdida $\le b$ da una rival global con el mismo cruce al prolongar con la canónica. A extremos fijos se usa [08, (4)] con peso uno y $h'\asymp a^{3/2}l\gtrsim\ell^{27/20}$. Sus márgenes son suficientes, $w_{h'}\asymp a w_l$ y si $b+1\le s_l\ell^{-\chi/2}$,
$$
 (b+1)/s_{h'}\lesssim\ell^{-(\chi-\xi)/2}.
$$
El indicador de la sustitución interna es local y hereditario. La transferencia a celdas de radio $K w_l$ usa [02, §2](02_induccion_cajas.md) con los márgenes que conservan $J$. No se ha usado un peso dependiente de ambas caras en anticoncentración.

Para precisar esta transferencia y la de [24, (6)], tras fijar datos deterministas se ensaya un borde de orden $M/\Lambda$ en la altura inicial $M$, con ancho de entrada $\delta_b w_{\rm borde}$ y $\delta_b=\Lambda^{-B}$. Se permiten hasta $\lceil\Lambda\rceil$ recortes de una fracción suficientemente pequeña por paso, conservando márgenes interiores fijos y altura $\ge M/2$. La duración de los dos flancos sitúa sus salidas en ventanas deterministas de ancho $K w_{\rm borde}$. Si se mueve la punta opuesta dentro de una celda, el error adicional es $O(({\rm borde}/M)w_M)=O(w_{\rm borde})$. Los desplazamientos acumulados de los centros en los recortes son $K w_M$ por la recursión de [02]. Estos exponentes son independientes de $B$.

En el fallo de un lado se olvida la subdivisión del otro. Se suman $\le K\delta_b^{-1}$ piezas del lado ensayado. [07, (B3)] da $K\delta_b^{9/8}$ por pieza para la existencia de las tres cadenas en el borde, con exponentes independientes de $B$ y ensanchamientos fijos absorbibles. El suceso ampliado usa sólo ese borde. El supremo residual en celdas deterministas usa sólo las filas restantes. Se retira el evento global de duración antes de usar independencia. La contracción $K\delta_b^{1/8}\le\Lambda^{-2}$ con $B$ suficientemente grande permite parar con cualquier tope polinómico. En los aciertos se paga un número polilogarítmico de vértices deterministas. Para la canónica, dos encuentros con la misma geodésica de vértices implican coincidencia entre ellos por herencia. El caso de testigo de visitas se detalla en §6.

### Base, liberación y multiplicidad de cortes

Se conserva la pendiente de la madre de $\pi$ y la misma referencia $\tau$ al descender. La condición $|\tau-\lambda|/\ell\le K h^{-1/3}$ se debilita. No se impone pendiente a la rival inicial. Para $\ell^{19/10}\le h\le\ell^2$, si no hay la proporción $\Lambda^{-16}$ de separaciones $\ge a w_h$, se encuentran dos cortes cercanos en los segundos octavos desde los bordes. Por las duraciones de $\pi$, la pendiente intermedia de la rival difiere de $\lambda$ relativamente en $O(\sqrt\Lambda\,h^{-1/3})$. Su déficit allí es $\le Cq_h+C_\theta\ell^\theta B_h$ por §2 y $d<0$. Como $q_h/s_h\le\ell^{-1/6}$, se puede aplicar [08, §3] en la mitad media para obtener un corte separado por $\gtrsim w_h/\Lambda^3$. A distancias a su derecha en $[h/(2\Lambda^{12}),h/\Lambda^{12}]$ los cocientes de déficit crecen a lo sumo por $C\Lambda^4$ y aún decrecen como potencia. El cambio de la diferencia de cruces es $\le C\sqrt\Lambda\,w_h(\Lambda^{-8}+\Lambda^{-12})$, conservando la separación requerida en más de $\Lambda^{-16}h$ cortes.

Para $h>\ell^2$, $N=\lceil\Lambda\rceil$, $l=h/(19N)$, las divisiones equilibradas dejan todos los hijos de altura $\asymp l$. Dada una elección interior en cada uno de los nueve hijos pares de un grupo que satisface [14, (4)], las ocho cajas de la rival y la que las reúne tienen pendiente próxima a $\tau$ con error relativo $\le K l^{-1/3}$. Se usa $w_h/w_l=O(\Lambda^{2/3})$. En las ocho piezas se libera todo, conservando los nueve cortes. Por la primera identidad de §2 el déficit resultante de $\Gamma$ es $\le C_\theta\ell^\theta B_{\lceil l\rceil}$. Como $B_l/s_l\le C(\ell^{-1/2}+l^{1/6}/\ell)$ y $l\le\ell^Y$, es $\le b=s_l\ell^{-\chi/2}/2$. Sólo en esta comparación y en la base se necesitaba el costo de visitas.

Si dos tramos distintos comparten una marca cada uno con $\pi$, se escogen esas dos marcas y un corte intermedio separado. La mejora posible al insertar la porción de $\pi$ en $\Gamma$ es $\le b$ contra el libre del tramo completo, sin exigir los nueve cortes a ese competidor. Por intercambio, el injerto en $\pi$ cuesta $\le b$ conservando ambas marcas y el cruce intermedio de $\Gamma$. Se aplica [14, (3)] con márgenes del primer y último hijo. Si esto no ocurre hay al menos siete tramos con dos geodésicas disjuntas en marcas. Se coloca el cruce de $\pi$ en una de $K/a$ celdas de ancho $a w_h$ en cada corte, ampliando una vecina a cada lado para el de $\Gamma$. Por cada elección determinista se independizan los siete tramos en filas al olvidar la exigencia de compartir exactamente los tiempos. El precio es
$$
 K a^{-9}(K a^{3/2})^7\le K' a^{3/2}.
$$
La disjunción original se usa para la inducción en los hijos. Quienes intervienen en esta cuenta después de liberar son $\Gamma$ y $\pi$.

Se redondean una entrada de $\pi$ a entero y la pendiente de su madre a paso $\ell^{-P_{\rm vent}-3}$, con $P_{\rm vent}$ dominando los grados de altura. Las ventanas de radio $K w_h$ valen por duración en los prefijos utilizados. Dada esa referencia y la tupla fija, la unión de los dos ensayos anteriores cuesta $\le\ell^{-c_3}$ para algún $c_3>0$ y sólo lee el grupo. No intervienen $\tau$ ni las condiciones globales de regularidad. Para $p_j=\Lambda^{-16}1000^{-j}$ y $h\le\ell^2 N^j$ los hijos de la etapa superior a la base están entre $\ell^{19/10}$ y $\ell^2 N^{j-1}$. Hay $O(\log\ell/\log\Lambda)$ etapas y $p_j\ge\ell^{-o(1)}$. Si la madre falla, cada grupo en que algún hijo par no conserva una fracción $p_{j-1}/4$ de cortes interiores de [14, (4)] consume al menos $p_{j-1}l/3$ cortes grandes, aun perdiendo los dos extremos. Habría menos de $57N/1000$ de tales grupos.

En cada grupo restante **todas** las tuplas de los nueve subconjuntos fuerzan el ensayo. El promedio del indicador en el producto uniforme determinista de las elecciones debe superar o igualar $(p_{j-1}/4)^9$. Por Markov cada éxito así definido cuesta $\le\ell^{-c_3/2}$. Son independientes entre grupos para la referencia fija. La cota $2^N\ell^{-c_3N/4}$ admite la unión polinómica en franjas, escalas y referencias. Se agregan los fallos simultáneos previos. Esto verifica [14, (1)] en el alcance de [22, §3] sin condicionar a los subconjuntos elegidos por los caminos.

## 4. Incrementos y precio de un segundo corte

En [22, §4] la raíz de $M$ filas es determinista, al igual que el intervalo, el padre de altura $\ell^{1+c_1}\le H\le H_*$ y la división con ambas partes $\ge c H$. Los tiempos son los de la canónica raíz. Con $|\tau-\lambda|/\ell\le K M^{-1/3}$ la cota de §2 aplica a padre e hijos y da $X^\tau\le C_\theta\ell^\theta B_H$. La altura de la madre que suministra la canónica puede exceder $H_*$. Se usa cero en inviabilidad de cualquiera de esas cajas. El fallo de viabilidad es arbitrario por (D) y duración. Fuera de regularidad y con costos finitos basta el total de marcas más una cota polinómica del cargo.

Se buscan anclas comunes de $\pi$ y una minimizadora del padre en la menor escala de la lista $H,H/2,\ldots$ hasta $[\ell^\zeta,2\ell^\zeta)$, $0<\zeta<1/20$, con distancias entre $c'h$ y $h$ y $0<c'<\min(c/2,1/8)$. Sólo en la mayor se admiten las puntas ficticias. La caja central, de altura $\asymp h$ y contenida en el padre, comprende las filas de las dos anclas pero excluye las marcas reales congeladas. Acotar una punta real entre los dos cruces contiguos de $\pi$ altera la cuenta de filas de una duración en a lo sumo dos, por lo que la pendiente central y las dos a ambos lados del corte de $\pi$ difieren relativamente de la de la raíz en $\le K h^{-1/3}$. La canónica es libre en el centro.

Se exime de visita la fila de cada ancla real que pertenecía al intervalo. Los segmentos exteriores de esas filas permanecen fijos, incluyendo sus duraciones. La variación del costo del padre es exactamente la del centro **cargando** las filas de ancla que correspondan. Si el ancla es ficticia se mantiene también la visita exigida. Imponer dentro de las anclas el cruce de $\pi$ y prolongar con el exterior de la rival da un candidato para el problema con corte. Por la segunda resta de §2,
$$
 0\le X^\tau\le T_1+T_2-T_{\rm central}\le C_\theta\ell^\theta B_h,
$$
con las intersecciones y exenciones indicadas. En $h<\ell$ las cajas tienen a lo sumo $2h+2\le4\ell$ filas y duración $\le C\ell^2$, cubiertas también por [06, (3)] y el control de omisiones.

Si $h$ no es terminal, al fracasar $h/2$ queda en algún lado un tramo de distancias $[0.6c'h,0.9c'h]$ sin marcas comunes y con márgenes $\gtrsim h$. Allí se elige un segundo corte $j$ de la rival. Antes de liberar el déficit central es $b\le Cq_h+C_\theta\ell^\theta B_h$. Tras liberar ambas piezas conservando ese cruce queda $0\le b'\le b$. Si $h\ge\ell$, la primera cota permite duración en las dos piezas de alturas $\asymp h$. La raíz cuadrada del término de $q_h$ en el error relativo es $O(\ell^{-3/4})$ y $\ell^\theta B_h/s_h=o(1)$. Aplicando duración con $b'$ y usando la primera resta de §2 se obtiene
$$
 \Delta'\le K h^{-1/3}+C\sqrt{b'/(\sqrt\ell\,h)},\qquad
 b'\le C_{\theta,\alpha}\big(\ell^\theta B_h+\ell^\alpha q_h\rho(\Delta')\big).
$$
Aquí $\Delta'$ es el máximo error de pendiente frente a $\tau$ en unidades de $\ell$. Se absorbe como en §2 con $\alpha<\theta/5$, obteniendo $b'\le C'_\theta\ell^\theta B_h$. Si $h<\ell$ basta $b'\le b$. Prolongar con las anclas y el exterior de $\pi$ transfiere ese déficit a la raíz y conserva el cruce en $j$.

* Para $h\ge\ell^{39/20}$ el tramo sin marcas comunes ya tiene altura $\ge\ell^{19/10}$. La separación del §3 se aplica **antes** de liberar. Hay $\gtrsim h\ell^{-\xi}$ cortes separados por $\gtrsim w_h\ell^{-\xi}$. En cada uno de los $O(h)$ candidatos fijos la rival liberada da [08, (4)] a escala $h\ell^{-3\xi/2}$, a constantes fijas. La tolerancia dividida por la nueva escala vertical es $\le C_\theta\ell^{\theta+\xi/2}B_h/s_h$, que decrece como potencia con $\xi$ pequeño. Al dividir por la multiplicidad y multiplicar por el tope del incremento resulta $K C_\theta\ell^{2\theta+3\xi/2}B_h^2/s_h$.
* Para $\ell\le h<\ell^{39/20}$ se tiene $q_h/s_h\le\ell^{-1/5}$. Se usa la malla de [08, §3] antes de liberar con el déficit bruto, y la anticoncentración con el liberado. Hay sólo $O(\Lambda)$ candidatos por lado. En los dos rangos $B_h^2\le4q_h$ y $q_h/s_h$ crece como $h^{2/3}$, así que la suma diádica se controla en $H$.
* Para $h<\ell$ y visitas parciales basta el tope $C_\theta\ell^\theta$ en la escala elegida. La duración variable impide deducir una omisión de $X^\tau>0$ en general. Cuando se exige todo el padre el cargo es constante también en el centro. Si $\pi$ cumple sus visitas allí, completando las filas de las anclas con sus marcas reales, el incremento local es cero. Así $X>0$ exige una omisión a distancia $\le h+2$ del corte inicial. Los márgenes son $\gtrsim H\gg\ell$. En cada candidato de la malla se separa el número de esas omisiones en sus dos caras y se usa [08, (4)] dos veces, manteniendo una cara en cada aplicación. La media de la cuenta es $\le K q_h$. La contribución es $\le K C_\theta\ell^{2\theta} q_h/s_h$ por escala. En la terminal se cobra sólo la omisión y el tope. La suma cuesta $\le K C_\theta\ell^{2\theta}(\ell^{-1+\zeta}+\ell^{-5/6})$, absorbible por $K C'_\theta\ell^{2\theta}q_H/s_H$.

Esto da [22, (7)] con $1+q_H/s_H$ y [22, (8)] con $q_H/s_H$ tomando $\xi$ suficientemente pequeño para la pérdida final. Son medias uniformes para los datos fijos citados. No se usa el alcance de [14, (7)] para padres arbitrariamente pequeños.

## 5. Construcción de [23] y verificación de las entradas de conteo

### Alturas en [18], [20] y [21]

La entrada ordinaria [18, (1)](18_conteo_con_duracion.md) se usa en [21, §3](21_sumas_con_duracion.md) con $M\le2\ell^6$, $|J|\ge M/2$, márgenes proporcionales y $|J|\ge\ell^{1+d_0}$. La ampliación de [05, (N)] hasta $M\le C\ell^3$ en [18, §5] usa la prueba de [revisión de 11, §4](revision_11.md). En efecto $n_*\asymp M^{1/3}\lesssim\ell$, de modo que $np=O(1)$ basta para absorber $p^3$ en $O(p^2/n)$, y las raíces de los costos de energía de las escalas posteriores suman a lo sumo $K\sqrt{q n_*/\ell}$. También $qM^{-1/3}=O(\sqrt q)$, con $q=M/\lambda$. En la frontera se requieren cotas por constante. No se usan las conclusiones de dos retardos de [11].

En la raíz auxiliar de $M=M_0$, [21, (3)] necesita el argumento de [21, §5]. El cálculo de [18, §§2–5] se detiene ahora en $n_*\asymp M^{1/3}\le M^{5/12}$. Usa la suma completa de $g_p$ en fibras buenas y la restricción a $E$ **antes** de Poincaré de [18, (3)]. Aquí $n_*p$ puede crecer. La estimación de energía posterior es $K q/\ell$ por escala y las transiciones de indicadores cuestan $C_\alpha K\ell^\alpha q n^{5/2}M^{-5/3}$. Para el promedio de la mitad central el error queda acotado por
$$
 \frac{K C_\alpha}{M}\left(\sqrt q+
 \ell^\alpha q\ell^2 M^{-5/3}
 +\ell^\alpha q M^{5/6-5/3}+q/n_*+q M^{-1/3}\right).
$$
Con $q\asymp\ell^{119}$ y $\alpha<1$ es $o(\ell^{-37})$ aun tras la suma logarítmica. Por [12, (2)](12_reinsercion.md) en el indicador de omisión de una fila interior, banda de $9\lceil\ell\rceil$ y retardo una fracción pequeña de $M$, pasar de la media a cada fila cuesta $C_\alpha\ell^{\alpha-1}(\lceil\ell\rceil/M)^{1/3}$. Aquí se usó (G) por [08, (6)] como en §1. Se obtiene [21, (7)].

Para [20, (8)](20_pisos_y_costos.md) se usa la estimación **por fila** de la prueba con test uno, $C_\alpha\ell^\alpha/(\ell s_m)$. La cota agregada no autorizaría dividir por el número de filas. La cuenta por fila de [20, §2] y luego [20, (6)] y [12, (1)–(2)] para las diferencias de radios sí lo permiten. Se tiene $M_0\le2\ell^{120}$ y $r\ell^\gamma\le m\le c_0 M_0/10$ para una fracción suficientemente pequeña de $M_0$. Resulta el error $\ell^{-30}$ de [21, (3)]. Los retardos de [21, §3] para las tiras cortas también están dentro de [20, (8)] desde $k\ge\ell^{1+2\delta}$, con $m=\lfloor c_1 k\rfloor\ge r\ell^{\delta/2}$ y lectura hasta $i-k+r$.

En [21, (2), (8)] se conserva $a_r=\kappa_D p+\varphi_r$, $D=\sqrt\lambda$, con $d=\kappa p'$. El cambio de $\kappa_D$ a $\kappa$ en el coeficiente de duración cuesta $\le K(1+q_u/s_u)$ por [20, (2)]. El módulo de $(\kappa_D-\kappa)p$ se controla por las diferencias de sus dos factores y [20, (7)] da el de $\varphi_r$. Los $z_h$ de [20] corresponden a diferencias de radios y son distintos de los que siguen. [21, (2)] es simultánea hasta longitud de tira $\ell^6$ en madres polinómicas con $r$ filas de lectura a ambos lados. No requiere (D) a la altura de la tira.

### Arranque y puntajes

En la primera etapa $P=8/3$, $R=2^{\lfloor P\log_2\ell\rfloor}$ y $v_0=v_2=\kappa/\lambda-b_P/\lambda^{3/2}$. [06, (3)] da [23, (1)] pues $h\ell^{-11/6}/\sqrt{q_h}=\sqrt h\,\ell^{-4/3}\le1$ para $h\le R$. Aunque [02, (U)] usa un exponente estricto, [06, (3)] ya cubre esta altura. Se tiene $0\le v_2\le C/\ell$ para $\ell$ grande y
$$
 v_2'(\lambda)=-\kappa/\lambda^2+3b_P/(2\lambda^{5/2}),\qquad
 d(\lambda)=-\kappa\lambda^{-1/2}(1+\sqrt\lambda)^{-3}
            =-\kappa/\lambda^2+O(\ell^{-5/2}).
$$
Así (A) vale por Taylor con $|v_2''|\le C\ell^{-3}$. Se toma $Y=3$ en [22] con $H_*=R$. En las etapas siguientes el centro de la etapa anterior aporta directamente (A) y [23, (1)].

Se elige $\delta>0$ suficientemente pequeño para [21] y la precisión de [23]. El diádico $r=2^{\lceil(1+\delta)\log_2\ell\rceil}$ divide $R$ y está entre $\ell^{1+c}$ y $\ell^{3/2}$. Se usan en todas las cajas idénticas reglas de lectura de $3h$ filas, verificando (G) en una banda de $9h$.

* Para $h=r$ la corrección con signo de [10, (7), (11)](10_cortes_canonicos.md) es el costo completo menos la suma de costos individuales localizados de [20, §3], con tope individual $\log^{200}(2+\ell)$. Se usa $L_r=\ell^\delta q_r$ y $g_r=q_r\ell^{-5/6}$. La prueba de [10] tolera la razón de redondeo diádico acotada. El tope del puntaje no actúa salvo excepción arbitraria por [06, (3)] y [112].
* Para $2r\le h\le R$ diádico se toma el incremento completo de la mitad, con $g_h=q_h/s_h$ y $L_h=\ell^\delta B_h$. Los padres tienen altura $\ge\ell^{1+\delta}$ y ambas partes iguales. Para (G) se aplican [22, (6), (8)] en cada vértice determinista de los recortes, con $\theta$ arbitrariamente pequeño frente a $\delta$ y a la pérdida pedida, y transferencia como en §3. El incremento completo es independiente de la referencia. Las madres de esos vértices pueden exceder $R$, pues (D) se pide sólo hasta el padre. En la madre verdadera se usa el tope simultáneo de [22, (6)].

En ambos niveles se buscan las marcas que determinan los cortes dentro del radio de lectura y se usa cero si faltan, con las convenciones de inviabilidad y truncamiento de [23, §2]. Una franja tan larga sin marcas recogidas permitiría duración cero en una subfranja de altura comparable, excluida simultáneamente por [08, (2)]. Las reglas son medibles, locales, invariantes por traslación de tiempo e independientes de la pendiente. Se comprueba para todos estos $h$
$$
 0<g_h\le L_h,\qquad L_h\le C\ell^{2\delta}B_h,\qquad
 g_h L_h\le C\ell^{2\delta}q_h,\qquad
 g_h h^{1/3}/q_h\le C\ell^{-1/2+\delta/3}.
$$
En $r$ se usa $q_r\asymp\ell^\delta$, y en los padres $B_h/s_h\lesssim1$ hasta $\ell^6$.

### Centro y tiras

En $M_0$ se comparan los bloques truncados de tamaño $R$ con márgenes $\ge M_0/5$ mediante [12, (2)] con $g=\ell^{10}$, test uno y $m=\lfloor M_0/20\rfloor$. El margen anterior a la banda es $\ge M_0/5-4R\ge2m$ y $m/R$ crece como potencia. La diferencia de medias es $\le C\ell^{11}(R/M_0)^{1/3}+O_A(\ell^{-A})\le\ell^{-26}$. La regla auxiliar puede diferir de la definición del centro si faltan marcas para leer los cortes. Se paga el tope en ese fallo arbitrario.

Para comparar $v_R$ con $v_0$, en una tira de $N$ de esos bloques con $NR\asymp M_0$ se aplica [23, (1)] en cada bloque, se cambia a la pendiente de la raíz por (A) y se conserva el término lineal. Los errores son $\le C_\alpha\ell^\alpha B_R$ por bloque por la cuenta de §2. La duración conjunta da
$$
 \frac{|d(\lambda)|}{N}|V-\lambda NR|\le K q_R M_0^{-1/3}.
$$
Integrando el promedio truncado resulta $\ell|v_R-v_0|\le C_\epsilon\ell^\epsilon/\sqrt{q_R}$ y $0\le v_R\le C/\ell$. Aplicar valor absoluto al término lineal de cada bloque por separado podría perder esta precisión. No se aplica [21, (2)] a la tira de orden $M_0$.

Para los puntajes $F$ y $X_h$ del apartado anterior, se fijan las precisiones de [12, (3)] antes del horizonte, con exponente superior a 100 y al umbral de grados de [13, §1](13_sumas_canonicas.md). Se usan los mismos números $z_h$ en ambas ventanas. El telescopado a lo largo del bloque central da
$$
 v_R=a_r+z_r/r-\sum_{h=2r,4r,\ldots,R} z_h/h+e_R,\qquad
 \ell |e_R|\le\ell^{-22}.
$$
Los signos proceden de $D_{\rm hijo\,1}+D_{\rm hijo\,2}=D_{\rm padre}+X$. Los errores en unidades de $\ell$ se acotan por $\ell^{-29}+C_\alpha\ell^\alpha\sum_h(g_h/q_h)(h/M_0)^{1/3}$ más fallos arbitrarios. Se usan [21, (3)] por fila y [12, (2)] por puntaje. En dos pendientes con diferencia $\Delta$ en unidades de $\ell$, la variación de la corrección, en las mismas unidades de costo, es a lo sumo
$$
 C_\alpha K\ell^{\alpha+\delta/3-1/2}\Delta+\ell^{-50}+2\ell^{-22}.
$$
Con [21, (8)] y $\alpha,\delta$ suficientemente pequeños se obtiene (A) para **el mismo** $v_R$.

En una tira efectiva de $u=nR\le\ell^6$ con márgenes $\ge R$ se aplica [21, (2)] una sola vez a los costos individuales con su duración verdadera. En cada tamaño hay $u/h$ puntajes consecutivos con su lectura dentro de la caja, condición suficiente de [13, (1)]. Su error es
$$
 C_\alpha\ell^\alpha
 \left(L_h+\sqrt{(u/h)g_h L_h}+(u/h)^{2/3}g_h\right)
 \le C'_\alpha\ell^{\alpha+2\delta}(B_u+q_u/s_u).
$$
En el último término se usa $q_u/s_u\propto u^{2/3}$ y para $h=r$, $g_r/(q_r/s_r)\lesssim\ell^{\delta/3}$. Se tiene $q_u/s_u\le\sqrt{q_u}$ y $q_u\ell^{-22}\le\ell^{-17}$. La suma diádica da [23, (4)]. Hasta $R$ se pasa de $v_0$ a $v_R$ por $q_h/\sqrt{q_R}\le\sqrt{q_h}$. Para $R<H\le\ell^6$ se usan las hojas consecutivas de $R$ filas, juntando el último resto con la previa y repartiéndolos en dos tamaños de $[R/3,R]$. La tira de hojas regulares con márgenes $\ge R$ usa (4). Las a lo sumo cuatro restantes usan (D) hasta $R$, (A) y duración. Los términos lineales suman cero y la concatenación da el signo alto [23, (5)].

## 6. Recuperación de la media y extremos móviles en [24]

Para el primer paso $P=8/3$, $Y=7/2$, se tiene $1+P/3-Y/2=5/36>0$ y $q_H/s_H\gtrsim\ell^{5/18}$ en los padres de altura $\gtrsim R$. La cota $\gtrsim\ell^{1/2}$ escrita para $P\ge3$ sólo se usa para absorber el uno de [22, (7)]. Para cualquier etapa se fija
$$
 0<\eta<\min\big(\epsilon/2,1/100,(1-Y/6)/100,(1+P/3-Y/2)/100\big).
$$
Supuesto (D) con pérdida $\eta$ para $v=v_R$ hasta $R\le H_0\le\ell^Y$, se necesita recuperar $\mathbb E(-T_J^\tau)_+\le C_\alpha\ell^\alpha B_M$ con pérdida **arbitraria** para $M\le H_0$, raíz, intervalo y referencia deterministas con $|\tau-\lambda|/\ell\le K M^{-1/3}$.

Para $M\le R$ vale por (D) con pérdida arbitraria, §2 y el tope $Cq_M$ de la parte positiva. Para $M>R$ el árbol divide por mitades el número de hojas de la partición de §5. Cada hijo tiene al menos un noveno del tamaño del padre. Los cruces son los de la misma canónica raíz y se interseca $J$ en todos los niveles. La suma $U$ de los $T^\tau$ en hojas sólo cobra un número acotado de parciales, irregulares o sin márgenes, cada una por §2 hasta $R$. La tira restante de longitud $u$ se controla por [23, (4)]. Cambiar en ella de referencia $\lambda$ a $\tau$ cuesta por (A), $|d'|\le C\ell^{-3}$ y duración
$$
 C_\beta\ell^\beta q_u\rho(\Delta)+C K q_u\Delta u^{-1/3},
 \qquad \Delta=|\tau-\lambda|/\ell\le K u^{-1/3}.
$$
Es $\le C_\beta K'\ell^\beta B_u$. Esto da [24, (4)] con pérdida arbitraria. Cuando todos los nodos son viables, $U-T_J^\tau=\sum X^\tau$. En cada generación $\sum q_H\le q_M$, de modo que [22, (7)] con $\theta=\eta$ y pérdida adicional $\eta$ da
$$
 \sum\mathbb E X^\tau\le C_\eta K\ell^{3\eta} q_M/s_R
       \le C'_\eta K\ell^{3\eta+Y/2-1-P/3}B_M=o(B_M).
$$
Los incrementos son no negativos con la convención en inviabilidad. Se puede quitar el indicador de acierto en esa suma de medias. En el fallo basta $(-T_J^\tau)_+\le Cq_M$, incluso cuando vale cero por inviabilidad. Queda [24, (3)].

**Empalme para [24, (6)].** En un nodo de $\ell^2\le M\le H_0$ se mantienen fijos el centro de filas $J$ y $\tau$. Optimizar libremente las dos franjas de prueba exteriores de una testigo conserva las visitas y los dos cruces que delimitan $J$. En una fila $i$ el camino ocupa el intervalo cerrado entre los cortes $t_{i-1}$ y $t_i$ en el orden de tiempos desdoblados. El encuentro se entiende en un vértice común de esos intervalos, sin identificar los dos lados de una marca.

Los flancos son las canónicas de las dos esquinas ordenadas de una pareja de piezas de extremos. En el borde izquierdo, si la testigo encuentra al flanco inferior, encuentra también a la canónica de cualquier esquina con esa misma entrada y salida superior. En efecto esta última domina al flanco y empieza debajo o a la altura de la testigo. De no encontrarla la testigo permanecería estrictamente por encima fila por fila, incompatible con el encuentro indicado. Para el flanco superior se invierte el orden. Desde el borde derecho se razona en sentido inverso. Así la esquina con la entrada del primer flanco tocado y la salida del segundo encuentra a la testigo en ambos bordes, incluso en el caso mixto. Al insertar el tramo entre encuentros en esa geodésica se conservan **exactamente** los cruces de $J$ y su duración. El déficit local de lo insertado es a lo sumo el de la testigo por sustitución. Si falta un encuentro en un borde, en él la testigo libre está estrictamente entre los dos flancos, dando tres libres disjuntos en marcas. Retirar ese borde conserva los datos de $J$ y sólo puede disminuir el déficit.

Por tanto se aplica la recursión de §3 al supremo de $(-T_J^\tau)_+$ con tope $Cq_M$. En los vértices de los recortes la pendiente real difiere de $\tau$ en $\le K\ell M^{-1/3}$. [24, (3)] es uniforme para esos datos y deja absorber los factores logarítmicos. Esto prueba (6) sin una cota de variación de la duración seleccionada.

## 7. Aumento de altura y cierre

Se eligen $0<\delta_1<\eta/100$, $0<\alpha<\delta_1/10$ en [24, §§3–4]. Para $H_0<H\le\min(\ell^Y,\ell^{\delta_1}H_0)$, $N=\lceil 2\ell^{\delta_1}\rceil$, $v_b=2^{-8}$ y $J_*=\lceil4\delta_1\log\ell/\log(1/v_b)\rceil$, la altura del nodo en la generación $j$ es $\asymp H\ell^{-\delta_1}v_b^j$ por suma geométrica de los errores de redondeo. Los primeros bloques tienen altura $\le H_0$. Se tiene $2^{J_*}\lesssim\ell^{\delta_1/2}$ y $O(\ell^{3\delta_1/2})$ piezas finas, contando centros y hojas, con alturas $\ge L=cH\ell^{-5\delta_1}\ge\ell^2$ incluso en el arranque.

Si una cadena visita todas las filas y tiene déficit $b<Hv(\lambda)\le Cq_H$, se fijan de una vez sus cortes de la partición fina y se liberan los interiores. La primera duración da $\Delta\le K L^{-1/3}+C\ell^{-3/4+5\delta_1/2}=o(1)$ para el máximo cambio relativo de pendiente en las piezas. En cada una el ahorro domina el déficit completo entre esos cortes. Al usar (D) anterior y (A) en $\lambda$ los términos lineales suman cero. El resultado liberado tiene déficit $b'\le b$ y los mismos cortes. Por tanto
$$
 b'\le C\ell^{\eta+3\delta_1/2}B_H+C_\alpha\ell^\alpha q_H\rho(\Delta),
 \qquad
 \Delta\le K L^{-1/3}+C\sqrt{b'/(\sqrt\ell\,L)} .
$$
La primera parte del error de $\Delta$ cuesta $K\ell^{\alpha+10\delta_1/3}B_H$. El cuadrado de la segunda cuesta $C\ell^{\alpha-3/2+5\delta_1}b'$, la parte lineal $\le b'/4+C\ell^{2\alpha+5\delta_1}q_H\ell^{-5/2}$. Por §2 resulta
$$
 b'\le C\ell^{\eta+8\delta_1}B_H,\qquad
 b'/s_L\le C\ell^{\eta+8\delta_1+5\delta_1/3+Y/6-1}.
$$
La última potencia es estrictamente negativa. Se obtiene duración en todos los nodos, sus centros y hojas, y posición de entrada por los prefijos de la partición. Corresponden a los cortes originales de la testigo.

Redondear los dos tiempos raíz a enteros fija una referencia $\tau$ con $\Delta\le 2/(\ell H)$ respecto de $\lambda$. [24, (9)] cuesta $o(\ell^\eta B_H)$. En (10), liberar los dos bordes entre los mismos cortes baja el déficit en la suma de los déficits locales de los bordes, dejando intacto el centro. La aditividad de los cargos da el signo inferior indicado. La suma de déficits de los $N$ bloques iniciales está dominada por $b$. Las hojas cuestan en total
$$
 C N2^{J_*}\ell^{\eta-5\delta_1/2}B_H=O(\ell^{\eta-\delta_1}B_H).
$$
Los datos redondeados dan $K(H/M)^{2/3}\le K'\ell^{10\delta_1/3}$ pares de celdas por nodo interno. La posición está en radio $K w_H$ y, elegida la celda de entrada, la salida está en radio $K w_M$. Los máximos de los supremos positivos se truncan en $C_1\ell^\eta B_M$. Ese tope cubre los valores efectivos por [22, (2)] a altura $\le H_0$ y la localización recién probada.

En cada generación las variables truncadas son independientes, por lectura de filas disjuntas con datos deterministas. No se añade el indicador de localización. Su tope común es $C_2\ell^{\eta-\delta_1/2}B_H$ y por (6) la suma de medias sobre todos los niveles internos es
$$
 \le C_\alpha K\ell^{\alpha+10\delta_1/3+\delta_1/2}B_H
 \sum_{j\ge0}(2\sqrt{v_b})^j
 =o(\ell^\eta B_H/J_*).
$$
La desigualdad $\mathbb E e^{X/R'}\le1+(e-1)\mathbb E X/R'$ para $0\le X\le R'$ da por generación fallo $\le\exp(-c\ell^{\delta_1/2}/J_*)$ al umbral $\ell^\eta B_H/(3J_*)$. Admite la unión polinómica en los datos redondeados, las filas y las generaciones. El signo alto ya proviene de [23, (5)]. Se recupera la misma pérdida fija hasta la altura nueva.

Se necesitan finitas subidas con estos parámetros fijos, ampliando compactos y grados cuando haga falta. Se establece cada etapa con todas las pérdidas y ventanas antes de usarla en [23]. La de $P=8/3$ llega a $Y=7/2$ y deja disponibles (A) y (D) en $R_3$. A partir de $P_0=3$ se usa el caso ordinario con $P_i=6-3(5/6)^i$ y $Y_i=P_{i+1}<2+2P_i/3$. Para cada $3<Y<6$ basta una etapa con $Y_i\ge Y$. Esto da exactamente [115, (1)] con centro determinista de esa etapa. No se requiere uniformidad al tender $Y$ a seis. La precisión bilateral en $Y=6$ y la identificación de la pendiente física quedan fuera del dictamen.

## 8. Controles finitos auxiliares

Hice dos búsquedas exhaustivas en palabras cortas para intentar refutar los empalmes. Usé tiempos $1,4,10,11,16$, puntas $0,19$, la lista ordenada de doce ubicaciones que duplica cada marca en sus dos lados, y costos proporcionales a $A\,\operatorname{def}+V_I$ para $A=1,7,53$, omitiendo constantes independientes de los cortes.

* En las $5^5$ palabras de cinco filas con $I=\{3\}$, para las ternas de entradas y de salidas de índices desde cero $(0,1,6\,|\,7,10,11)$, $(0,2,3\,|\,8,9,11)$ y $(0,3,4\,|\,7,9,11)$, comprobé 160179 empalmes entre contactos, 69034 de esquina mixta. Se preservaron los dos cruces del centro y el déficit no aumentó. En 26115 casos de borde sin encuentro los flancos estaban separados allí.
* En las $4^5$ palabras de cuatro filas, todos los intervalos no vacíos y los pares de anclas comunes de filas distintas, con las ficticias admisibles, comprobé 430405 restricciones de óptimos y 895009 desigualdades entre incremento del padre y del centro. En 239913 restricciones se cargaba al menos una fila exenta. Esa enumeración no presentaba incrementos completos estrictamente positivos y finitos. Como comprobación aparte, la palabra $121313$ en tres filas tiene peso libre y de visitas completas cuatro. La canónica tardía cruza las dos fronteras después de la quinta marca, omite la fila dos, y al fijar el segundo cruce el peso con todas las visitas baja a tres.

Estas verificaciones sólo detectan errores finitos. El argumento uniforme es el de §§1–7.
