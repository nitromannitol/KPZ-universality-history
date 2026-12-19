# Segunda lectura de N201 · Prolongar el empalme

**Dictamen del 15 de diciembre de 2026.** Verifico [N201](../alternativas/continuar.md), líneas 5–206, como implicación de los insumos enumerados abajo. La comparación de las leyes condicionales del par en variación total y las dos estimaciones de (Comparar-potencia) son válidas. El costo de un intento fallido debe medirse desde la madre antes de sortear el indicador de inicio. La prolongación sí admite ese cálculo. No encontré una brecha que exija alterar N201.

Tomé como premisas expresas (Contacto-local) de [N200](../revisadas/masa_local_v1.md), (Tres-filas) y (Zona-potencia) de [N192](../alternativas/tres_filas.md). Comprobé los usos del empalme de 44–50 desde las estimaciones ordinarias de preparación, de los premios locales y de la geometría de caminos. Esta lectura no certifica de nuevo los lemas anteriores ni las pruebas internas de N200 y N192. En §§1–5 reconstruyo la implicación y explicito el cambio de banda de índices. Los resultados adicionales de §§6–9 son **propuestas con demostración para una segunda comprobación**. En particular la cota logarítmica para una función Lipschitz en norma supremo usa una cuenta nueva de posiciones en un corte. Nada de §§6–9 se necesita para el dictamen sobre N201.

En todo el informe la pendiente $r$ es determinista en un compacto interior, $0<c=v'(r)<1$, $j_v=v(r)\ge1$, $\eta_i=h_{i-1}-h_i$. Los máximos de composición tienen valor $-\infty$ sin acceso. El piso $H^+$ sólo interviene donde está indicado en los lemas de momentos. Las constantes son uniformes en el compacto, incluidas sucesiones de precios deterministas. Los dos experimentos de tamaños $n\le n'\le2n$ usan el **mismo** precio. No uso (CU), (IB), el paisaje ni una presión. Las referencias del tipo 44.68–83 indican capítulo y líneas de la tabla final. Durante la lectura se conservó N200 como N206 y se precisaron los auxiliares de la consulta en [N207](../alternativas/masa_local.md), líneas 41 y 47. Comprobé que las líneas 5–19 y 169–193, que son las utilizadas, no cambiaron. En esta aplicación no intervienen esos auxiliares.

## 1. Preparación exterior y cambio de banda

Escribo $P$ para el producto bilateral de Poisson de tasa uno, $\lambda=P\otimes\#(di)\otimes du$ en $u<0$. En el fondo sin insertar, $I=I_{0n}$, $Y_n=(I,B_{0n})$, $M_n=\int I\,d\lambda$, $d\nu_n=I\,d\lambda/M_n$. Por 09.19–33,53–57, 17.3–18,100–106 y 34.3–19,

$$
 I\in\tfrac12\mathbb N_0,\quad I>0\ \Longleftrightarrow\ X_0>0,\ d_n>d_0,\quad
 0\le B_{0n}\le2I,\quad
 E_{\nu_n} Z_*=\frac{j_v}{2M_n},\quad j_v/2\le M_n\le C .
$$

Aquí $Z_*=B_{0n}/(2I)$ en el soporte marcado. Las alturas relativas se reconstruyen de los relojes pasados. A nivel $j$ la celda de un ensayo es la de $(u,i-cu)$, con la **fila inferior** también para una separación real. En el dato $G_j=(C,\mathcal O_C)$ se conoce toda la configuración exterior a $U_C$. La densidad del dato a celda fija respecto de su exterior ordinario es $m_C/M_n$. Dado el dato, la ley del relleno con punto es

$$
 \frac{I}{m_C}\,dP_{U_C}\,d\#\,du\quad\text{en }C\cap\{u<0\}.
 \tag{1}
$$

En efecto al integrar el relleno queda la definición de $m_C$ de 49.16–33. Al partir **los puntos** en las hijas $D$ e integrar primero en $U_D$ queda la transición $m_D\,dP_{U_C\setminus U_D}/m_C$, sumando en $D$. La eventual intersección de recintos hermanos no afecta esa identidad. A la inversa, todo dato descendiente determina todos sus antecesores por restricción.

### Índices que realmente se necesitan

Pongo $N=\log_2 n$. Además de los índices de N201.9–10, son admisibles

$$
 j_0=\lfloor bN\rfloor,\qquad j_b=\lfloor 3bN/4\rfloor,\qquad
 j_1=\lceil bN/2\rceil,\qquad 0<b<2/5\ \text{fijo}.
 \tag{2}
$$

Basta tomar $4\eta<b/8$ y $\eta<1/1000$. La comparación de etiquetas, antes de aproximar el perfil, admite incluso $0<a<b<1/(2\Theta)$ fijos con $j_1=\lceil aN\rceil$, $j_b$ en una proporción estrictamente interior y $4\eta N$ menor que la mitad del margen superior. Doy los detalles porque **restringir** 44.5 a la banda nueva no bastaría para $b$ pequeño.

* En 41.3–35,53–90,110 los extremos de la banda sólo deben ser positivos y finitos, con ampliaciones fijas para contener las cajas. En 42.20–45 y 43.82–111 se pide $b<1/(2\Theta)$ y un presupuesto de excepciones positivo arbitrario. Se usa una banda algo mayor $[a_-N',b_+N']$ en cada tamaño, con $0<a_-<a$, $b<b_+<1/(2\Theta)$, $N'=\log_2 n$ o $\log_2 n'$. Contiene los índices comunes para $n$ grande. Esto también deja margen para cambiar $2^j$ en $S=2^j/c$ en 41. En 42 se conserva el ensayo a duración $2^j$ y se usa la monotonía de la pérdida en 44.68–72. El recorte de (Volumen) deja $|s|\gg S$ en el tiempo $s$ de separación.
* Por 22.29–45, $S\gtrsim n^a$, $R=B_S^2\gtrsim n^{2a\theta}$ y $R\lesssim n^{2b\Theta}$. Así $cS=2^j$ y $d_j$ son enteros pares desde el extremo inferior para $n$ grande. Las traslaciones conservan la malla de filas, de tiempos y las subdivisiones. La separación de $R_{2t}/R_t$ respecto de uno en 44.20–32 sólo pide $t$ grande. Siguen valiendo el anidamiento temporal y espacial y el máximo $Cq^{-1-2\Theta}$ de descendientes a razón $q$. El volumen de una celda es $S d_j\lesssim n^{b(1+2\Theta)}$ porque a cada tiempo un intervalo transversal semiabierto de largo entero contiene exactamente $d_j$ filas. Para N200.7–19 se toma un exponente de volumen mayor y $0<\delta<\min(a,2a\theta)$. En efecto la caja física anterior de radio $n^\delta$ desplaza la transversal a lo sumo $2n^\delta$, frente a un margen $\ge R/2$ y a un margen temporal $\ge 3S/2$.
* En 45.7–42,46.15–70,47.18–27,48.4–19 los parámetros de las referencias y los puertos se fijan con los exteriores antes de elegir la razón pequeña $q$. Sólo se necesitan $S$ y $qS$ suficientemente grandes, también uniformemente en las escalas nuevas. La malla finita de ensayos para los puertos es común a los dos tamaños. En 49.74–92 las modificaciones previas tienen radio $O(N)$, que cabe aun en la escala inferior. No se requiere que las duraciones de las madres sean comparables con $\sqrt n$ para la comparación de etiquetas.

### Frecuencia bajo la ley marcada

Para $m_i=f_i+f_{i+1}$ y el número $K_i$ de 09.98, defino $w_C$ por N201.27–32. De $I\le m_i^2\mathbf1_{\{I>0\}}$ y N200 resulta $m_C\le C_0 w_C$ y $E_P[\mathbf1_E w_C]\le C_1P(E)+C_p n^{-p}$ para todo exterior $E$ de esa celda. Aplicando esto a $E_C=\{w_C>2C_1\}$ se obtiene $E_P[\mathbf1_{E_C}w_C]\le2C_p n^{-p}$. La probabilidad marcada en la celda es $E_P[\mathbf1_{E_C}m_C]/M_n$. Para sumar en las celdas, primero se pide en (Zona-potencia) un radio $n^L$ con $L$ fijo tan grande como requiera la precisión final. La ventana toca sólo una cantidad polinómica de celdas sumando todos los índices, ya que $T_n\le C n^{1/(2\theta)}$. Sólo después se toma $p$ en la cota individual. El corte $2C_1$ es el mismo para toda precisión.

Reconstruí la transferencia de frecuencia de N201.39–43 y N194.133–141. Para cada centro entero posible $(i,\lfloor s\rfloor)$ y cada índice se fijan **antes** de observar los relojes todas las celdas que toca esa fila en $[\lfloor s\rfloor,\lfloor s\rfloor+l+1]$, $2\le l\le\log n$. Son a lo sumo cuatro por los dos anchos y la convención semiabierta. El centro temporal queda entre $\lfloor s\rfloor-S/2$ y $\lfloor s\rfloor+l+1+S/2$. El corte 2 queda al menos $3S/2-1\ge2^j$ después de $s$, el corte 3 antes de $s+4S$. El corrimiento transversal está acotado por $R/2+l+1$. Las cajas de 41 con ampliación fija cubren ese cambio. Por 42–43 hay la misma cota inferior de déficit en el corte 2, fuera de los índices permitidos. En 44.74–83 los dos cortes futuros para controlar los precios siguen a distancias entre múltiplos fijos positivos de $S$ del centro entero. En particular la diferencia de precios entre ramas sigue valiendo al menos el déficit normalizado antes de pasar a la malla.

En 44.102–111, dado un centro fijo, el fallo del test condicional de la corona $k$ para cualquiera de esas candidatas sólo usa los relojes de esa corona. La unión en las candidatas multiplica por cuatro la cota de Markov. Para cada $k$ se toma el mayor retraso de fallo o cero. Su suma domina la cantidad de índices fallidos y se mantienen la independencia entre $k$ y los momentos exponenciales próximos a uno. En 44.113–119 se descarta **por candidata** como máximo una opción cercana al centro entero. Para las restantes, las pruebas lejanas se agrupan por lado en bandas de razones de distancia fijas, uniendo una cantidad acotada de pruebas por centro e índice. No se pide que la opción descartada sea la misma para todas las celdas. Cada exterior exitoso admite dos opciones, por lo que dos exteriores cualesquiera admiten una común.

Así, antes de transferir, el costo de fallar la frecuencia para las candidatas de la separación ordinaria es $\le C n^{-\kappa}$, con $\kappa>0$ independiente de $l$ en el rango. El volumen de centros y la unión se cobraron en la ley ordinaria. En (Tres-filas) el rectángulo modificado se queda en todos los $U_C$ del punto, incluidos puntos en los bordes, por los márgenes y $2+cl=O(\log n)$. La llegada tiene $i$ como fila de separación y $s<u<s+l$. El fallo original obliga por ello al único suceso anterior de llegada. Las alturas en otras filas pueden cambiar, pero las pruebas transferidas se calculan enteramente en los exteriores. Con $l=\lfloor a_0\log n\rfloor$ y $a_0$ fijo tan chico que $C'a_0<\kappa$ en el costo $e^{C'l}$ de N192, ambos términos son de potencia inversa. Ajustando los presupuestos antes de elegir constantes, cada lista completa tiene como máximo $2\eta N$ datos inadmisibles salvo costo $C n^{-\epsilon_0}$. Esta afirmación es marginal y no se la condiciona en el resultado de ningún intento.

## 2. La prueba en subintervalos y el costo condicional

Fijo una madre geométrica $C$ a índice $j$, una profundidad $l\ge K$ con $j-l\ge j_1$ y $q=2^{-l}$. Todas las unidades son las de esa madre, también cuando $l$ aumenta. El evento $\mathcal H_l(D)$ de N201.48–59 pide en **cada** subintervalo de la losa $L_D$ el techo $U+k_2q^{-\theta}D'\le q^{\theta/3}$ en radio dos y un enlace en radio dos hacia cada salida en radio uno, de pérdida $\le q^{\theta/3}$ y oscilación $\le q^\theta$. Se leen las dos caras de las marcas. Para justificar la medibilidad incluso en igualdad con una pared, en el recinto finito se enumeran los cobros, los órdenes de los extremos y sus caras. Los premios y las posiciones de los extremos y las caras de saltos son afines en los tiempos una vez fijados esos órdenes. La existencia de un fallo de techo o de una salida sin enlace se reduce por eliminación de dos variables reales en combinaciones finitas de desigualdades afines, estrictas o débiles. Esto evita una dificultad de aproximación en las paredes cerradas.

Para el refuerzo se pide el techo en radio tres, el enlace hacia radio $3/2$ todavía dentro de radio dos, y se dividen las tres tolerancias por diez. Se toma $k_2\le k5^{-\theta}$ desde 45.34, con $k$ de 24.7–19. Para $K$ grande aplico 24 en un intervalo determinista de longitud $S$ centrado en la descendiente, con la recta de referencia materna. Se tiene $(1+s)/S\le 5q$ para todo subtramo físico de duración $s$. En $V\le q^{-\theta/4}$ el término positivo es $\le Cq^{\theta/2}$ y el descuento $\ge k_2q^{-\theta}$. Sumando las dos cotas de signos opuestos en la salida se obtiene $D'\le Cq^{3\theta/2}$ para el enlace, que da la contención y deja margen en las tolerancias. Por los momentos de $V$, a cada orden $h$ el fallo individual cuesta $C_h q^h$. Los ensayos en sí se leen en $U_C$ por $W>4$, aunque el cálculo de ese costo pueda usar una extensión. Para la unión $A_l$ de fallos reforzados de **esta madre**, en la ley ordinaria

$$
 A_l\ \text{es independiente de }\mathcal O_C,\qquad
 P(A_l)\le C_h q^{h-1-2\Theta}.
 \tag{3}
$$

En la integral de contacto en $C$, la cola $m_i+K_i>l$ cuesta a exterior fijo $\le C e^{-dl/2} w_C$. En el resto uso 09.75–111 y 49.74–92. La contracción y las dos inserciones dejan intacto el exterior materno y se hacen dentro de $L_D$ para la hija del punto, pues $3qS/2\gg1$. Verifiqué en particular las dos implicaciones que hacen posible usar (3).

* Una trayectoria de partida se reproduce adelantando sus cobros y conservando sus avances. Dos cobros consecutivos son en filas iguales o vecinas y su orden se conserva. Se prolonga el inicio hacia atrás a lo sumo una unidad, con tope en el borde de la losa. Se conserva el final y se leen las caras adecuadas. La posición en los extremos y a ambos lados de cada salto cambia a lo sumo $c/R$. La oscilación de llegada domina la original menos $2c/R$ y el radio queda dentro de tres. Los posibles nuevos cobros por permanencia son favorables. El costo en el techo es
$$
  v(r)/B+2k_2 c q^{-\theta}/R=O(q^\theta),
$$
pues $B\gtrsim S^\theta\gtrsim q^{-\theta}$ y $R=B^2$.
* Para un enlace del fondo anterior retrocedo desde la salida usando el enlace reforzado en la parte posterior a la unidad afectada, permanencia en la intersección con esa unidad y el enlace reforzado en la parte anterior. Sólo se toman las partes no vacías. La segunda salida está en radio $\le1+q^\theta/10+c/R<3/2$. La pérdida y la oscilación son a lo sumo $q^{\theta/3}/5+v(r)/B$ y $q^\theta/5+c/R$ respectivamente. Se conservan las cotas también si ambos extremos caen dentro de la unidad. Al cortar en $u$ se usa el exterior posterior a la marca añadida, en $u-1$ el exterior anterior. En el fondo original son tiempos sin marca para casi todo punto integrado.

Así el fallo original en la descendiente del punto implica $A_l$ en la llegada. Para todo $E\in\mathcal O_C$ lo mismo vale con la restricción $E$ en ambos lados. En 09 se conserva hasta aplicar la fórmula de inserción la exigencia de que la primera marca sea la última de su fila anterior a la segunda. Con la densidad de la contracción $\le e$, la de la primera época $\le l+1$, $I\le l X_0$ y como máximo $2l+1$ niveles comunes atravesados por el máximo estricto de llegada, la parte no descartada cuesta $\le C l^3 P(E\cap A_l)$. El anclaje puede fijarse antes del intervalo acotado de la madre ampliado una unidad. Al soltar la restricción de pertenencia del punto a $C$, el evento de llegada continúa siendo el mismo para todos los pares.

Con $F_l=\{\mathcal H_l(D_l)^c\}$ para la hija del punto se concluye, por (1) y la libertad de tomar $E$,

$$
 m_C\,\nu_n(F_l\mid G_j=(C,\mathcal O_C))
 \le C_h l^3 q^{h-1-2\Theta}+ C e^{-dl/2}w_C
 \qquad P\text{-c.s. en el exterior}.
 \tag{4}
$$

En particular (Fallo-condicional) de N201.61–87 vale en $m_C\ge b_0>0$, $w_C\le 2C_1$. Incluso se obtiene $C_{p,b_0}q^p$ para cada $p$ fijo, usando el corte $\lceil A l\rceil$ en la transformación con $dA/2>p\log 2$ y $h>p+1+2\Theta$. Los márgenes aún bastan. No se puede volver a usar (4) como cota puntual tras revelar el exterior de la hija.

## 3. El empalme, la proyección y las porciones ya leídas

Desde dos madres admisibles, la referencia de 46 y el segundo sorteo de 47 conservan como marginal, **dado el par de exteriores**, el relleno ordinario de cada madre. Se fija la opción de fechas antes de ambos sorteos y se vuelve a sortear aun ante un fracaso de referencia. El costo $p_*>0$ de (Costo-empalme) no contiene una prueba de la futura hija. La conclusión de 48.4–17 se refiere a todos los reemplazos comunes que pasen los controles de 45.30–42. Es crucial la comparación por intercambio con la palabra trasladada. Identifica los dos incrementos $X,d$ en ambos destinos y por ello las dos etiquetas $I,B_{ab}$ para casi toda época de ensayo.

En el éxito se retienen las dos hijas de profundidad fija $K$ de las separaciones y sus exteriores, junto con la realización exitosa como testigo auxiliar. Para cualquier función no negativa de un dato hijo, la marginal restringida al éxito se domina olvidando el éxito y sumando en las separaciones dentro de la madre. La marca en $i+1$ está en $U_D$ aunque la separación se indexa con $i$, de modo que borrarla conserva el test. Por 37.26–37 y (1), la dominación en cada marginal es por $2m_C\Pi_C$ en la notación de 50.19–27. Evaluando en uno antes de dividir, **cada** madre tiene $m_C\ge p_*/2$. Dividiendo la ley restringida por $2\max_i m_{C^{(i)}}$ se obtiene una submedida de las transiciones, de masa al menos $p_*/(4C_0C_1)$, con la posibilidad de disminuir esta constante a $p\in(0,1)$. Las marginales que deben dominarse son las de los datos hijos. Guardar el testigo sobre la submedida original no impone dominación de la ley de su relleno oculto por (1).

### Preservación de la prueba de la primera hija

Tras el inicio, $L_{D_K}$ está en la losa media y $U_{D_K}$ en radio $1/2$, por 45.28 y la elección de $K$ después de los demás parámetros. En esta losa, en el radio $W$ y fuera de $U_{D_K}$ se tienen relojes comunes. Si se prolonga la pareja hasta $l$, se dispone de los exteriores originales fuera de $U_{D_K}$, de los mismos relojes en la porción revelada de ésta y de los controles de $\mathcal H_t$ restringidos a cada una de las dos porciones temporales $L_{D_t}\setminus L_{D_{t+1}}$, $K\le t<l$. Estas porciones son completamente exteriores al siguiente recinto, también en las filas que quedan fuera del radio espacial de la hija. Las fronteras de las losas, deterministas en la familia numerable de celdas, no tienen marcas en las leyes empleadas.

Al completar $U_{D_l}$ con un relleno común bueno para $\mathcal H_l$, corto cualquier subtramo de $L_{D_K}$ en esas porciones y la central. Hay a lo sumo dos por profundidad, los premios se suman y la suma de oscilaciones domina la de todo el trayecto. Cada descuento es al menos $k_2 q_K^{-\theta}$. Para el enlace retrocedo por los mismos trozos. Desde radio $1/2$, cada nueva salida queda dentro de radio uno. En efecto con $q_t=2^{-t}$,

$$
 2\sum_{t\ge K} q_t^{\theta/3}\le q_K^{\theta/4},
 \qquad
 2\sum_{t\ge K} q_t^\theta\le q_K^{\theta/2}<1/2
$$

para $K$ grande. Esto da las dos pruebas de 45 para $D_K$, incluidos subintervalos que cortan una porción sólo parcialmente. Respecto del testigo inicial, la configuración de ahora es **un solo reemplazo común de $U_{D_K}$**. Se aplica (Empalme) en $D_K$, que contiene la separación del testigo. En particular vale en $D_l$. Sería injustificado exigir que una separación de las versiones posteriores estuviera en $D_l$.

### Submasa exacta

En los datos actuales pongo $m'_i=m_{D_l^{(i)}}$ y $r_i(l)=\nu^{(i)}(F_l\mid G^{(i)}_{j-l})$, usando como madre la de índice $j$ que el dato determina. La losa $L_{D_l}$ se encuentra antes del presente en ambos ambientes, y la traslación lleva el conteo de filas y el tiempo exactamente al otro dominio. En el espacio común de rellenos y puntos las medidas con densidad $I^{(i)}\mathbf1_{\mathcal H_l}$ respecto del producto ordinario coinciden. La prueba es común también donde lee relojes exteriores al recinto de la hija, por lo preservado en radio $W$. En su soporte coinciden las etiquetas. La masa común es

$$
 A=m'_1(1-r_1(l))=m'_2(1-r_2(l)).
$$

Divido por $\max(m'_1,m'_2)$. La masa es $1-\max_i r_i(l)$, incluso si $A=0$. Proyectar **el par** de datos del nivel inmediatamente inferior obtenidos de ese mismo relleno y punto conserva esa masa. Sus marginales se dominan por las verdaderas transiciones porque antes de proyectar cada una está dominada por (1). Se completan los restos de masa $s>0$ mediante su producto dividido por $s$. Cuando $s=0$ no se agrega nada. En la parte común se retira el interior que falta revelar. Los dos intervalos nuevos de la prueba preservada quedaron enteros en lo que conserva la proyección. Regenerar el interior con otra ley común buena en el próximo paso es compatible con todo lo que ya se utilizó.

En $j_1$ se proyecta la misma submedida directamente sobre las etiquetas. La distancia de variación total, con convención de supremo en sucesos, cuesta como máximo $\max_i r_i(j-j_1)$, lo cual mejora el mayorante por suma de N201.133–135. Las construcciones son núcleos medibles por integración en espacios estándar, con mallas y celdas numerables, pruebas medibles de §2 y restricciones por datos proyectados. Las igualdades de rellenos buenos se obtienen en cada testigo antes de integrar. No hace falta que la ley conjunta de los exteriores sea absolutamente continua respecto del producto.

## 4. Longitudes cobradas al reiniciar

Sea $\mathcal F$ la historia conjunta justo antes de un paso, con sus indicadores y testigos ya vistos. Se conoce la longitud siguiente $k\in\{K,1\}$. La duración total del intento puede depender de los sorteos futuros. Al integrar el indicador nuevo cada dato marginal hace la transición verdadera $\Pi_{h,h-k}$ desde su nivel $h$. Para una función acotada $f$ de un dato en $j_1$, sea $f_h(G_h)=E_\nu[f(G_{j_1})\mid G_h]$. Por la torre, $f_h(G_h)$ observada en los datos efectivamente visitados de esa marginal es una martingala en la historia conjunta. Los nulos de cada ley marginal no se cargan al visitar un índice. En efecto cada transición verdadera les da masa cero desde casi todo dato del índice de partida y hay un número finito de niveles y longitudes posibles. La inducción vale también cuando se conservan los testigos.

Se completa hasta $j_1$, congelando después, con un número acotado de pasos. Por la martingala, **desde cualquier inicio de intento y dada la historia anterior a su indicador**, el dato final en cada marginal tiene la ley original de ese dato dada su madre actual. Como el dato final determina por restricción toda la lista, incluidos los índices saltados, la misma identidad vale para la lista completada. También vale desde los datos de partida. No vale en general al añadir una condición sobre el indicador próximo.

Fijo esa historia en un inicio de índice $j$. En caso de alcanzar en pareja la profundidad $l$, la probabilidad de ruptura en el paso siguiente es $\max_i r_i(l)$. Al pagarla retiro la condición de haber llegado en pareja y sumo las dos funciones no negativas de los datos en las listas completadas. Por la identidad anterior y la torre a nivel $j-l$,

$$
 E\left[\sum_i r_i(l)\,\middle|\,\mathcal F_{\rm inicio}\right]
 =\sum_i \nu^{(i)}(F_l\mid G_j^{(i)})
 \le C e^{-d_1 l}.
 \tag{5}
$$

En esta fórmula $r_i(l)$ se calcula también en las listas donde el intento ya cesó. Se aplica (4) a las madres con $b_0=p_*/2$. En $l=j-j_1$ la misma cuenta paga el error de las etiquetas multiplicado por el indicador del éxito definitivo.

Si $L$ es la duración del intento, el fallo inicial cuesta $K$ y una ruptura a partir de $l$ cuesta $l+1$, incluyendo el último paso. Por (5)

$$
 E[\mathbf1_{\rm fallo} e^{\alpha L}\mid\mathcal F_{\rm inicio}]
 \le(1-p)e^{\alpha K}
   +C e^\alpha\frac{\exp[-(d_1-\alpha)K]}{1-\exp[-(d_1-\alpha)]}.
 \tag{6}
$$

Las constantes de (5) y $p$ están fijadas antes de aumentar $K$. Primero tomo $K$ suficientemente grande para que a $\alpha=0$ el segundo término sea $\le p/4$ y valgan las restricciones geométricas. Luego tomo $0<\alpha<d_1/2$ para que la suma sea $\le 1-p/2$. Finalmente aumento $n$ para que $j_b-K\ge j_1$ y se alcancen las escalas exigidas. La duración de un éxito no requiere momento exponencial.

Itero en tiempos de decisión de **intentos completos**, con factor uno en los pasos donde no se intenta, en la terminación y al congelar. La esperanza del producto de los factores de la izquierda de (6) es $\le1$ por la torre, pues la decisión de inicio se toma antes del indicador y hay a lo sumo $j_0-j_1+1$ decisiones. En ausencia de éxito y con las dos frecuencias, los descensos sin intento hasta cruzar $j_b$ son a lo sumo $4\eta N$. Un intento puede cruzar ese índice, en cuyo caso se cobra su duración completa si fracasa. Las longitudes fallidas totalizan al menos $j_0-j_b-4\eta N\ge c_0N$. Para los índices originales el margen asintótico es $1/15-4\eta>0$. Para (2) es $b/4-4\eta>0$. El producto se estima **sin** condicionar en esas frecuencias, que sólo se usan para la inclusión de sucesos. La falta de éxito cuesta a lo sumo $C n^{-\epsilon_0}+e^{-\alpha c_0N}$. Sobre el éxito se paga por (5)

$$
 \sum_{j=j_b}^{j_0} C e^{-d_1(j-j_1)}
 \le C' e^{-d_1(j_b-j_1)} .
$$

Cada comienzo posible se consultó a lo sumo una vez. Estas tres cantidades son potencias inversas de $n$.

## 5. Variación total, masa y prueba de 51

Sea $K_{h,n}=\mathcal L_{\nu_n}(Y_n\mid G_h)$. Integrar $K_{j_1,n}$ en la construcción, dados los dos datos iniciales, devuelve $K_{j_0,n}$ de la marginal respectiva, por la martingala de §4 aplicada a cada átomo. En el espacio común numerable $\mathcal Y\subset (\tfrac12\mathbb N_{>0})\times\mathbb N_0$ se aplica Jensen antes de sumar por Tonelli la semisuma de diferencias absolutas. Resulta

$$
 E\,d_{\rm TV}(K_{j_0,n}^{(1)},K_{j_0,n'}^{(2)})
 \le C n^{-\epsilon_b}.
 \tag{7}
$$

Se parte de datos independientes en sus leyes marcadas respectivas. Esta cota dominante se obtuvo comparando submedidas comunes, sin costo multiplicado por la cantidad de átomos. Es (Par-potencia), y da (Etiqueta-potencia) para cada $\varphi$ común a valores en $[0,1]$. Con $Z_*$ la diferencia de medias es $j_v |M_n-M_{n'}|/(2M_n M_{n'})$. Esto da $|M_n-M_{n'}|\le C n^{-\epsilon_b}$. Con $n'=n$ la independencia inicial y Jensen dan $E_{\nu_n}|g_{j_0}-E_{\nu_n}Z_*|\le C n^{-\epsilon_b}$ para esa prueba.

Verifiqué aparte N201.195–205 con los índices originales. Tomando $0<\delta_0<\min(1/2,1/(2\Theta)-1)$ y $A'>1+1/(2\theta)$, (Zona-potencia) con $L=n^{\delta_0}$ paga a costo $C n^{-\alpha_0\delta_0}$ la salida de

$$
 \mathcal V=\{n\le-u\le n^{A'},\quad |i-cu|\le n^{3/2}\}.
$$

Sus celdas candidatas de $j_0$ son deterministas en número polinómico, con el corte superior antes del presente. Para cualquier evento ordinario $D$ del ambiente, común a todos los puntos y sin ninguna hipótesis de independencia respecto del área,

$$
 \nu_n(\mathcal V\cap D)\le C n^{A'+3/2} P(D)^{1/2}.
 \tag{8}
$$

Se usa Cauchy–Schwarz a punto fijo con $I\le m_i^2$ y 07.88–92. Los fallos simultáneos de los conos hasta el corte superior y de los aumentos $\le n^{9/20}$ en la lista de 51.20–23 tienen costo ordinario de todo orden inverso. En efecto el horizonte es $O(n^{A'})$ y los incrementos en $4S=O(n^{2/5})$ tienen norma de orden $p$ fijo $\le C_p n^{2/5}$ por 08.51–55. Se elige $p$ después del tamaño de la unión y de (8). Omitiendo la losa entera como en 51 se incurre en error $\le 2n^{-1/20}$ por diferencia dividida por $\sqrt n$ en el resto.

Así (7) y la aproximación exterior pagan $|\operatorname{Cov}_{\nu_n}(Z_*,\Phi)|$ con una potencia inversa, uniformemente para la clase de 49.12. Por (Unidad) de 17.75–98, $2M_n E_{\nu_n}(Z_*\Phi)=j_v E_P\Phi+O(n^{-1/2})$. Al restar $2M_n E_{\nu_n} Z_* E_{\nu_n}\Phi=j_v E_{\nu_n}\Phi$ y usar $j_v\ge1$, $M_n\le C$, se obtiene la segunda línea de (Comparar-potencia). El perfil ordinario en esa línea corresponde al **fondo sin las inserciones**. Esto concluye la revisión de N201.


## 6. Propuesta adicional · Ley límite del par y continuidad en la pendiente

Denoto $\pi_{n,r}=\mathcal L_{\nu_n}(Y_n)$. Con (7) se puede precisar [N195](integral_factorizar.md), líneas 244–280. Para cada banda fija de §1 existen $\epsilon,\gamma>0$ y una probabilidad $\pi_r$ en $\mathcal Y$ tales que

$$
 \begin{aligned}
 |M_n-M_\infty(r)|+ E_{\nu_n}d_{\rm TV}(K_{j_0,n},\pi_r)&\le C n^{-\epsilon},\\
 |M_\infty(r)-M_\infty(s)|+ d_{\rm TV}(\pi_r,\pi_s)&\le C |r-s|^\gamma,\\
 E_{\pi_r}Z_*&=j_v/(2M_\infty(r)).
 \end{aligned}
 \tag{9}
$$

En efecto promediando (7) se obtiene la comparación de las leyes entre $n$ y $n'$ con razón $\le2$, y a tamaño igual se obtiene la proximidad en media del núcleo a $\pi_{n,r}$. La serie de errores en $n,2n,4n,\ldots$ vale $O(n^{-\epsilon})$. Comparar cualquier tamaño mayor tras doblar hasta alcanzarlo dentro de un factor dos da el criterio de Cauchy completo para las masas y en $\ell^1(\mathcal Y)$ para las leyes. La media pasa al límite por acotación. En particular el primer control para el núcleo es también el control en variación total de la ley conjunta de $G_{j_0},Y_n$ respecto del producto de la ley **marcada** del dato por $\pi_r$. Se toma en cada dato la sección de átomos donde el núcleo supera a $\pi_r$. Por 15.171–186, $I\le m_i^2$ y truncación, $\sup_{n,r}\int e^{d\sqrt I}d\pi_{n,r}+\sup_r\int e^{d\sqrt I}d\pi_r<\infty$ para algún $d>0$. Esto permite incluso ponderar las diferencias absolutas de átomos en (9) por $e^{d\sqrt I/2}$, con la mitad de la potencia, por Cauchy–Schwarz.

Para el cambio de precio pongo $\Delta=|r-s|$ pequeña, $A'>1+1/(2\theta)$, $n=\lceil\Delta^{-1/(10A')}\rceil$, $T=n^{A'}$. Recorto a $-T\le u<0$, $|i|\le3T$. Por (Zona-potencia) cuesta $C n^{-\epsilon'}$ en cada masa. Uso el acoplamiento ordenado en los mismos relojes de 03.20–28. A punto fijo, los conos de los dos destinos alcanzan $\le4T$ salvo costo $C e^{-dT}$. En el intervalo $[-6T,6T]$ de la entrada a $u$ las dos listas de gradientes coinciden salvo probabilidad $\le C T\Delta$, por orden, integralidad y medias, sin condicionar en los conos. En la intersección de éxitos, ambas lecturas del par coinciden porque se conservan las alturas hasta una constante y los premios físicos. Se incluyen las filas $i-1,i,i+1$. Para toda función $|\psi|\le1$, Cauchy–Schwarz a punto fijo y el volumen $O(T^2)$ dan

$$
 |M_n(r)\pi_{n,r}(\psi)-M_n(s)\pi_{n,s}(\psi)|
 \le C n^{-\epsilon'} + C T^2(\sqrt{T\Delta}+e^{-dT}).
$$

El segundo término es $O(\Delta^{1/4})$. Se toma también $\psi=1$, se usa el piso $M_n\ge1/2$ y se pasa a las dos leyes límite con el primer renglón de (9). Esta deducción usa sólo potencias ya obtenidas antes de conocer una regularidad de la varianza.

## 7. Propuesta adicional · Aproximación exterior simultánea en toda la recta

Hay una mejora de la construcción de 51 y N195.294–313 que evita toda unión sobre las filas de la prueba. Para (2) y cualquier $\zeta>0$ fijo se puede calcular de $G_{j_0}$ un perfil $\widehat h$ en el presente, hasta constante común, de manera que

$$
 \nu_n\left\{\inf_{a\in\mathbb R}
       \sup_{z\in\mathbb Z}|h_z(0)-\widehat h_z(0)-a|>n^{b\Theta+\zeta}\right\}
       \le C_{b,\zeta} n^{-\epsilon_0'}.
 \tag{10}
$$

En las celdas candidatas de §5, pongo $t_-,t_+$ para los cortes de la madre, $s=t_+-t_-=4S$ y $m=\lfloor cs\rfloor$. Sean $p_C,q_C$ dos enteros que encierran todas las filas físicas del recinto entre esos cortes, elegidos redondeando hacia afuera $x_C+ct_C\pm(2cS+WR_S)$. Se tiene $q_C-p_C=O(S)$. Se elimina sólo el Poisson de $U_C$ para avanzar la entrada verdadera hasta $t_+$. En las filas fuera de

$$
 J_C=[p_C,q_C+\lceil 4s\rceil]\cap\mathbb Z
$$

se usa esa evolución como entrada aproximada al corte superior. Dentro de $J_C$ se usa

$$
 \widetilde h_w(t_+)= h_{w-m}(t_-)+j_v s-rm.
 \tag{11}
$$

Se puede redondear el incremento común al entero más próximo si se desea conservar la integralidad. Desde $t_+$ se propaga esta entrada combinada por los relojes verdaderos hasta el presente. Todo se calcula con una misma ancla en el corte inferior y con los relojes del exterior. Fuera de la lista candidata se pone una versión fija cualquiera.

Para una celda determinista en la lista, con fallo ordinario $\le Ce^{-ds}$ la supresión de marcas **no altera nada** en el corte superior fuera de $J_C$. A la izquierda lo da la orientación. A la derecha todo camino que hubiese cobrado una marca suprimida y llegase más allá de ese intervalo exigiría el mismo alcance hacia delante desde $(q_C,t_-)$, esperando allí hasta su paso por esa fila. El alcance tiene ley de Poisson de media $s$ por 01.7–15. Al no ocurrir esto, cada óptimo hacia el exterior conserva sus cobros y la supresión no aumenta las alturas. Dentro del intervalo determinista, el error de (11) en cada fila tiene la ley del tránsito $X_r(s)$ de 19.16–26 y norma de orden $p$ a lo sumo $C_p n^{b\Theta}$ por 22.47–52. Al subir el orden del momento, el costo de exceder $n^{b\Theta+\zeta}$ en algún intervalo de alguna candidata es de todo orden inverso, también permitiendo un redondeo de una unidad.

Se aplican (8) y la excepción de zona. Desde el corte superior el operador de máximo más suma no aumenta la norma supremo de una diferencia de entradas, por cada cono finito de 01.17–22. Vale simultáneamente en todas las filas y en todos los tiempos posteriores por agotamiento de intervalos temporales y filas. Esto prueba (10) y la misma cota de error con la misma constante aditiva para toda la evolución futura, usando los mismos relojes. En cada celda candidata el dato contiene todos los relojes futuros. Fuera de la lista candidata esa información podría faltar, y en los usos de (10) se pone la prueba exterior igual a cero allí.

Esta parte ya permite, sin el §8, la variante de N195.284–315 con una potencia arbitrariamente pequeña $n^\rho$ en lugar de $n^{\Theta/4+\varepsilon}$ y error de potencia inversa en el primer término. Se eligen $b,\zeta>0$ con $b\Theta+\zeta<\rho$ y se usa (Unidad) con la suma de costos. En §9 hago explícita la deducción también para pruebas conjuntas.

## 8. Propuesta adicional · Una cota logarítmica para (Unidad) en norma supremo

La suma de costos por coordenada de 17 puede ser cara para el máximo de un perfil. Fijo dos filas $a<b$ y una lista finita de filas $W$ a tiempo cero. Sea $D=\max_{k\in W\cup\{a,b\}}|k-b|$. Si $\Phi$ es acotada, invariante por constantes y Lipschitz de constante $L$ en la norma supremo de las alturas en $W$, propongo

$$
 \left|\int B_{ab}\Phi\,d\lambda-j_v E_P\Phi\right|
       \le C L\log(2+D).
 \tag{Unidad-sup}
$$

La constante es independiente de la cardinalidad y de las posiciones de la lista. La prueba usa 33 y (Contacto-local) además de los insumos de 17. Por eso esta versión ampliada sólo se invoca **después** de obtenerlos con los enunciados originales.

### 8.1. Pocas posiciones de geodésicas con ambas puntas libres

Fijemos $T\ge1$ y la característica que termina en $b$ al tiempo cero. En $[-2T,0]$ considero **todos** los óptimos inferiores entre sus propias puntas, sin prescribir listas comunes de entrada o de salida. Para $d\ge1$, cuento las posiciones $x$ en el corte $-T$ de los que permanecen en el tubo de radio $dR_T$ y tienen en **cada mitad** premio $Z_r\ge-dB_T$. Denoto el conjunto por $\mathcal X_d$ y su cardinal por $N_d$. Sólo usa los relojes de $[-2T,0]$. Afirmo

$$
                   \|N_d\|_p\le C_p(1+d)^8,\qquad 1\le p<\infty .
 \tag{12}
$$

Elijo un camino por posición distinta. Cada subtramo de un óptimo inferior es el inferior entre sus propias puntas. Sustituirlo por otro de mayor valor o por el inferior distinto violaría su optimalidad o minimalidad, usando 33.46–50. Dos caminos de la selección no se pueden encontrar tanto en la primera mitad como en la segunda. Entre dos encuentros tendrían que coincidir, en contradicción con sus posiciones centrales distintas. Se incluyen las dos caras de cada marca y los encuentros en las puntas físicas. El corte central es determinista y casi seguramente sin marcas.

Para cada mitad ordeno parcialmente los caminos por estar estrictamente uno a la izquierda del otro durante **toda** esa mitad, incluidas las caras. La relación es transitiva. Si dos trayectorias son disjuntas en posiciones, son comparables, por saltos unitarios y ausencia de simultaneidades. Cada par es entonces comparable en al menos uno de los dos órdenes, con orientación dada por el orden en el corte central. Asigno a cada camino las dos longitudes máximas de cadenas que terminan en él. Los pares de longitudes son distintos, ya que una de las dos crece estrictamente en cada comparación. Por tanto

$$
                     N_d\le K_- K_+ ,
$$

donde $K_\pm$ son las longitudes máximas de cadenas en las mitades respectivas. En una cadena las trayectorias están ordenadas y tienen cobros disjuntos. Este argumento evita suponer prefijos comunes entre óptimos de distinta entrada.

Si $N_d\ge k^2$ con $k\ge C(1+d)^4$, alguna mitad admite $k$ caminos de (Grupo), 33.30–44, con radio y pérdida $\le C k^{1/4}$ en sus unidades. Además $k^2\le 2dR_T+1$ por las posiciones posibles, luego $k\le C(1+R_T)$ y la condición de duración para $m=\lceil\sqrt k\rceil$ se cumple para $k$ grande. La probabilidad es $\le 2e^{-c_0 k^{3/2}}$. Sumando esta cola por encima de $C(1+d)^8$ y usando uno por debajo se obtiene (12).

### 8.2. Recortar un contacto a un destino intermedio

Para $k\ne b$ sea $F=\min(k,b)$, $G=\max(k,b)$, en el tiempo cero. Uso en esta sección $l=i+1$ para la fila vecina y $L_0$ para el corte de amplitud. Considero $u\in[-8T,-4T)$ y un ensayo con $I_{FG}>0$. En los premios futuros desde $u$ elijo el óptimo inferior desde $i$ hasta $F$ y el inferior desde $l$ hasta $G$. Ambos existen por 09.24–33. Sea $x$ la fila en $-T$ del camino que termina en $k$, y escribo $e=(x,-T)$ para el destino intermedio. Entonces

$$
 k>b\ \Longrightarrow\ I_{be}>0,\qquad
 k<b\ \Longrightarrow\ I_{eb}>0.
 \tag{13}
$$

Para verlo, llamo $P_x^k$ al premio del sufijo desde $e$ hasta $k$ y $P_i^e,P_l^e$ a los premios desde el corte $u$ hasta $e$. Todos los otros símbolos son los de 09.19–33 para los destinos indicados. Si $G=k$, se tiene $1+b_i'+P_l^e+P_x^k=H_G+d_G$ y $H_e+P_x^k\le H_G$. Así $d_e\ge d_G>d_F$ y se conserva $X_F>0$. Si $F=k$, se tiene $b_i'+P_i^e+P_x^k=H_F$ y $h_e^l+P_x^k\le h_F^l$, luego $X_e\ge X_F>0$ y $H_e=b_i'+P_i^e$. Como $(H_e+d_e)+P_x^k\le H_F+d_F$, se tiene $d_e\le d_F<d_G$. Son pruebas por concatenación, válidas también sin el acceso cruzado. La orientación de las áreas de tiempos distintos en (13) es importante.

### 8.3. Un control de todas las parejas en una franja de edades

Defino $J_b=\mathbf1_{\{\exists k\ne b:\ I_{\min(k,b),\max(k,b)}>0\}}$, permitiendo **toda la recta** en esta sección. La estimación por franja es

$$
         \int_{-8T\le u<-4T} m_i^2 J_b\,d\lambda\le C
                       \qquad(T\ge1).
 \tag{14}
$$

Para $T$ acotado, basta el acceso a $b$ desde $i$ o $l$, condición necesaria para cualquiera de los contactos. El cono futuro es independiente de $m_i$ a punto fijo y el número medio de filas con acceso es $1+|u|$. Por el mismo argumento, para $T$ grande se pueden descartar $|i-b|>32T$ a costo $C e^{-d_0T}$, integrando la cola de Poisson y usando 07.88–92. Queda un dominio determinista de volumen $O(T^2)$.

Separo en clases enteras $m_i+K_i=L_0\ge2$. En cada clase quiero que la fila $x$ elegida en (13) pertenezca a $\mathcal X_{d_{L_0}}$ para $d_{L_0}=C(1+L_0)^P$, con $C,P$ fijos grandes que preciso abajo. Parto la integral según exista o no una pareja testigo que dé esa pertenencia.

**Cuando existe.** Uso la unión en las filas $x$ y en las dos orientaciones de (13), sin unir en $k$. Para $x$ fijo el evento $\{x\in\mathcal X_{d_{L_0}}\}$ sólo mira desde $-2T$ hasta cero. Aplico N200.5–19 a la pareja fija de tiempos distintos, trasladando $-T$ a cero, con parámetro $m=T$, volumen por ejemplo $\le T^4$ y región protegida $\{t<-2T\}$ en los tiempos originales. Contiene todas las cajas anteriores a los puntos del dominio, por ejemplo con $\delta=1/2$. El evento indicado es exterior a esa región. Como $m_i^2\mathbf1_{\{m_i+K_i=L_0\}}\le C e^{-d_1 L_0}e^{d(m_i+K_i)}$ con $0<d_1<d$ de N200, el costo de esta clase está acotado por

$$
 C e^{-d_1 L_0}
 \left(E_P N_{d_{L_0}} + C_p(1+d_{L_0} R_T)T^{-p}\right).
 \tag{15}
$$

El segundo término paga el error aditivo por posición posible. Se toma $p>2\Theta$ y se suma en $L_0$ usando (12). El término de (Contacto-local) proporcional a la probabilidad del evento exterior es el que permite no pagar $R_T$ en el primer término.

**Cuando no existe.** Es necesario controlar la localización que pudo fallar. Para ello realizo la contracción y las dos inserciones de 09.96–104 con corte $L_0$. Los caminos futuros desde $u$ no cambian. En el **ambiente de llegada** el camino desde $i$ a $F$ tiene déficit $d_F\le L_0$ respecto de la altura de equilibrio y el de $l$ a $G$ tiene déficit cero. Se lee en la cara posterior de la segunda inserción, por 09.85–93. Uno de los dos termina en $b$, y sus inicios están separados por una fila.

Explicito un control ordinario simultáneo para usarlo en esa llegada. En $[-8T,0]$ uso $x'=(z-b-ct)/R_T$ y las alturas centradas $h_z(t)+rz-j_v t$ en unidades de $B_T$. Desde un ancla a tiempo $-8T$ en la fila más próxima al eje, las alturas iniciales están en módulo bajo $V_0(1+|x'|)^{3/4}$ con todas las normas de $V_0$ acotadas. Se sigue de 16.3–9 sumando en radios $2^h R_T$ el supremo normalizado por $2^{3h/4}B_T$, de norma $\le C_p 2^{-h/4}$. Para ambas direcciones se traslada la cota espacial de 16. Por 24.7–19 en duración $8T$ y 22.29–45, en las unidades actuales todo camino hacia $x'$ satisface $Z_r/B_T\le V_1(1+|x'|)^\xi-c_1 D'$ y hay uno con $-Z_r$ en la misma desigualdad. Esto vale en todo subintervalo con $D'$ la oscilación en unidades de $R_T$. El techo vale asimismo con la punta inicial prescrita. La desigualdad superior y la de existencia propagan el control de alturas a todos los cortes, absorbiendo $V_0(D')^{3/4}$ con la penalización lineal. Así se obtiene una misma variable $V\ge1$ de todas las normas uniformes para los techos y para las alturas centradas en toda la franja, hasta la constante común.

Para cualquier camino de déficit $\le L_0$ con una punta en radio $A$, el techo desde esa punta y las dos alturas dan

$$
 c_1 D'\le L_0/B_T+C V(1+A+D')^{3/4}+C V(1+A)^\xi .
$$

Por absorción, $D'$ está acotada por un polinomio fijo en $1+V+L_0+A$. Se aplica primero al camino con destino $b$ y luego al otro desde su inicio vecino. Todo subtramo tiene déficit $\le L_0$ por aditividad y no negatividad. Restando las dos alturas se obtiene también el piso de premio en cada mitad de $[-2T,0]$. Por consiguiente, con alguna potencia fija $P$ y constante $C_*$, en la llegada

$$
 x\in\mathcal X_{\mathcal D},\qquad
 \mathcal D=C_*(1+V+L_0)^P.
$$

Los subtramos elegidos son óptimos inferiores entre sus propias puntas. Tomando $d_{L_0}=2^P C_*(1+L_0)^P$, el caso actual obliga a $V>L_0$. En efecto la colección $\mathcal X_{d_{L_0}}$ no cambió, pues todas las operaciones fueron antes de $-2T$. La variable $V$ sí se evalúa en la llegada y no se pretende que su valor se conserve.

Falta justificar que esto paga la **integral** de los fallos. En cada ensayo de partida con $J_b=1$ basta elegir una sola $k$ en orden numerable, con su $x$. Por (13) había un contacto para la pareja fija $b,e$ o $e,b$ en ese mismo ensayo. Por 09.75–104, en la segunda marca de llegada el máximo estricto de esa pareja atraviesa al menos un nivel entero en la ventana de $2L_0+1$ que termina en su primera altura terminal de llegada. Las épocas de ambas coordenadas son posteriores a toda la franja de ensayos. El ancla se fija antes de $-8T-1$. Tras aplicar inserción a pares con la restricción de última marca previa de $i$, en **una misma configuración ordinaria de llegada** cada segunda marca sólo admite una primera y para cada $x$ y orientación se cobran a lo sumo $2L_0+1$ segundas marcas por monotonía. No se multiplica por las $k$ que pudieran dar el mismo $x$. La cantidad de segundas marcas pertinentes en esa configuración es a lo sumo

$$
        2(2L_0+1)\mathbf1_{\{V>L_0\}} N_{\mathcal D}.
$$

Con $m_i^2\le L_0^2$, la densidad de la contracción $\le e$ y la de la primera época $\le L_0+1$, resulta para la parte actual la cota

$$
              C L_0^4 E_P[\mathbf1_{\{V>L_0\}}N_{\mathcal D}].
 \tag{16}
$$

Para cualquier $p$ fijo la esperanza es $\le C_p L_0^{-p}$. Se parte $V>L_0$ en bandas $2^h L_0<V\le 2^{h+1}L_0$, se aumenta $\mathcal D$ en cada banda a $C'(2^h L_0)^P$ determinista y se aplican Cauchy–Schwarz, (12) y un momento de $V$ de orden mayor que $2(p+8P+1)$. La suma de (16) es finita. Esto prueba (14), sin independencia entre las posiciones seleccionadas, los datos de entrada y la existencia de contactos.

### 8.4. Sumar las edades y volver a los potenciales

Restrinjo $J_b$ a $k\in W\cup\{a\}$ y lo denoto por $J_b(W)$. Para $-u<4$ basta el cono de §8.3. Hasta edad $T_*=(2+D)^{A_*}$ hay $O_{A_*}(\log(2+D))$ franjas diádicas de (14). A mayor edad aplico, para cada $k\ne b$ con $m=|k-b|\le D$, Cauchy–Schwarz en la medida $\mathbf1_{\{I_{FG}>0\}}d\lambda$, 15.171–186 e integralidad,

$$
 \int_{u<-T_*}m_i^2\mathbf1_{\{I_{FG}>0\}}\,d\lambda
       \le C\big[2M_m\,\nu_m(-u>T_*)\big]^{1/2}.
$$

Por N192.19–24 y $T_m\lesssim (2+D)^{1/(2\theta)}$ se elige $A_*$ fijo para que el lado derecho sea $\le C (2+D)^{-2}$. Se suman las filas distintas, a lo sumo $2D+1$. Concluyo

$$
                   \int m_i^2 J_b(W)\,d\lambda\le C\log(2+D).
 \tag{17}
$$

Ahora aplico el flujo de 17 en la coordenada $b$. En $\mathcal P_b$ las dos evaluaciones de $\Phi$ de 09.58–64 sólo difieren, salvo un conjunto nulo de niveles de pago, si hay algún contacto de $b$ con otra fila consultada. Esto se sigue de la igualdad del valor absoluto integrado por coordenada con el área en la orientación correspondiente. En cada nivel los perfiles están en la misma caja entre $h$ y $h+m_i$ por coordenada. La diferencia de pruebas es $\le L m_i$ y la longitud es $\le 2m_i$. En $\mathcal P_{b\setminus a}$, donde ambos pagos están activos se tiene la misma cota. Donde los indicadores difieren se reemplaza cada prueba por $\Phi(h)$ con error $\le Lm_i$ y la discrepancia sólo ocurre en $I_{ab}>0$ por 17.83–98. El término firmado de la constante da $B_{ab}\Phi(h)$. Por tanto el error total está dominado por $C Lm_i^2J_b(W)$. Las dos lecturas terminales coinciden y en el pasado se usa (Retirada) con la lista fija antes de cualquier límite de tamaños. Al integrar (17) se obtiene (Unidad-sup).

**Variante si se desea evitar N200 en este lema adicional.** En §8.3 se puede usar $L_0=\lceil C_0\log(2+T)\rceil$ como corte único $m_i+K_i\le L_0$. La cola cuesta $\le C T^2 e^{-dL_0}$ por el acceso a $b$ y la independencia del cono futuro respecto de $m_i,K_i$ en puntos fijos, por 07.88–92 y 09.98. Tomando $C_0$ grande es acotada. Como $L_0/B_T$ es acotado uniformemente, la localización en la llegada da ahora $\mathcal D=C(1+V)^P$. Para todos los contactos recortados se usa directamente la cuenta de (16) sin el indicador, con $E N_{\mathcal D}\le C$ por (12) y las normas de $V$. Así el costo por franja es $O(\log^4(2+T))$. En (Unidad-sup) queda $C L\log^5(2+D)$, que todavía permite cualquier diámetro polinómico. Esta variante sólo retira N200 de §8, no de (7).

## 9. Propuesta adicional · Funciones conjuntas en ventanas grandes

Sea $\Psi(y,h)$ una función medible del par $y$ y las alturas en cualquier lista finita determinista $W$ de filas presentes. Es invariante por sumar una constante al perfil, de módulo $\le A$, y para todo $y$ es Lipschitz con constante $L$ **en la norma supremo** de las alturas. Se admiten centrados deterministas. Pongo $D=\max_{k\in W\cup\{0,n\}}|k-n|$ y $\overline\Psi(h)=\int\Psi(y,h)\pi_r(dy)$. Si se dispone de costos por coordenada de $\overline\Psi$, llamo $\Sigma$ a su suma, y en otro caso se permite $\Sigma=+\infty$. Para cualquier $\rho>0$ fijo, hay $\epsilon_\rho>0$ tal que

$$
 \begin{aligned}
 \left|\int I_{0n}\Psi(Y_n,h)\,d\lambda
              -M_\infty(r) E_P\overline\Psi(h)\right|
 \le C_\rho\left[A n^{-\epsilon_\rho}+n^\rho L
                     +\min\{\Sigma,\,L\log(2+D)\}\right].
 \end{aligned}
 \tag{18}
$$

En particular la función puede depender simultáneamente de toda la ventana y la etiqueta, sin ser un producto. Se escogen $b,\zeta>0$ con $b<2/5$, $b\Theta+\zeta<\rho$. Por (10) sustituyo $h$ por $\widehat h$ en la prueba conjunta y en la promediada. Se toma prueba cero fuera de la lista candidata. Cada error en media marcada es $\le C A n^{-\epsilon_0'}+L n^\rho$. En el medio, condicionar en $G_{j_0}$ y aplicar (9) cuesta $\le C A n^{-\epsilon}$. Por consiguiente

$$
 |E_{\nu_n}\Psi(Y_n,h)-E_{\nu_n}\overline\Psi(h)|
       \le C_\rho(A n^{-\epsilon_\rho}+L n^\rho).
$$

Aplico esta misma última desigualdad con la función $Z_*(y)\overline\Psi(h)$. Por (9) y $2M_n E_{\nu_n}[Z_*\overline\Psi(h)]=\int B_{0n}\overline\Psi(h)\,d\lambda$ se obtiene

$$
 \left|\int B_{0n}\overline\Psi(h)\,d\lambda
        - j_v\frac{M_n}{M_\infty(r)} E_{\nu_n}\overline\Psi(h)\right|
 \le C_\rho(A n^{-\epsilon_\rho}+L n^\rho).
$$

Resta comparar el primer término con $j_v E_P\overline\Psi$ por (Unidad) o por (Unidad-sup). Las dos cotas se pueden tomar por separado y se usa la menor. Multiplicando por $M_\infty/j_v$ y reponiendo la prueba conjunta se llega a (18). Para la versión que sólo cobra $\Sigma$ basta (Unidad) original y se omite todo el §8.

Tres alcances concretos de (18) son los siguientes.

* Para cualquier $\delta>0$ y $A=O(1)$, $L\le C n^{-\delta}$, hay error de potencia inversa en todo diámetro polinómico, incluso para el perfil completo de una ventana, máximos de alturas relativas o módulos Lipschitz en la norma supremo. También se admite $\log(2+D)\le C n^{\delta-\delta'}$ con $0<\delta'<\delta$, tomando $\rho<\delta$. Si se conoce $\Sigma\le C n^{-\delta}$ y la misma cota para $L$, las posiciones pueden ser arbitrarias sin ninguna restricción de diámetro. Se puede siempre tomar $L=\Sigma$ cuando se tienen esos costos uniformemente en $y$.
* Para $h$ observado en un conjunto entero finito, basta que la prueba invariante se dé en alturas enteras con constante $L$ en norma supremo. Sobre las clases por constantes, la distancia real es la mitad de la oscilación de la diferencia. La distancia obtenida minimizando sólo sobre constantes enteras es su techo y vale a lo sumo el doble. Se extiende con constante $2L$ por el ínfimo, sobre las clases enteras numerables, del valor dado más $2L$ por la distancia real a la clase, truncando a $[-A,A]$. Esto conserva medibilidad y permite usar el argumento en los perfiles intermedios reales de 17 para la cota por norma supremo. Para la alternativa que cobra $\Sigma$ se usan los costos de la función extendida.
* Se pueden consultar todos los tiempos $0\le t\le T_f$ en la misma lista de filas, e incluso todos los relojes futuros como argumento adicional, manteniendo la cota por norma supremo con $\log(2+D+T_f)$ en vez de $\log(2+D)$. Se exige medibilidad, invariancia por una constante común y la misma cota Lipschitz en las alturas observadas para cada futuro fijo. En efecto el futuro es independiente de los datos hasta cero tanto bajo $P$ como bajo $\nu_n$, ya que la densidad $I$ sólo usa el pasado. Fijado el futuro, la función de las alturas presentes sólo consulta un intervalo finito de filas y conserva $L$ por contracción. Se aplica (18) a esa función con el término de diámetro. Para cada fila de salida el cono desde $T_f$ cubre los de tiempos anteriores por prolongación vertical. La esperanza del máximo de los alcances se acota por $(2D+1)T_f$ usando la suma de medias. Por Jensen, la media del logaritmo del diámetro ampliado es $\le C\log(2+D+T_f)$. No se ha supuesto que los relojes futuros sean independientes de qué filas se usan para evaluar la función ya compuesta.

Los costos de (10) y (18) no dan variación total para las alturas de la ventana a resolución microscópica. La variación total de (7) y (9) corresponde al par de etiquetas y a su dependencia con el **dato exterior marcado**.

## 10. Versiones de la revisión

Fechas de modificación en America/Santiago, UTC−03. Las rutas son relativas a la carpeta de auditoría. Se indican las líneas usadas para la revisión o las propuestas. Las líneas de N194 y N195 sirven para localizar los argumentos comparados. N087 y N204 se consultaron para contrastar el conteo de parejas y no se usaron como premisas.

| Clave | Archivo | Líneas | Fecha local | SHA-256 |
|---|---|---|---|---|
| N201 | [continuar](../alternativas/continuar.md) | 5–206 | 2026-12-15 00:19:14 | `607b10837aba39d60bf7f2ee356d5eeec47b9c3082759296db4bcc10953a80d5` |
| N200 = N206 | [masa_local_v1](../revisadas/masa_local_v1.md) | 5–19,169–193 | 2026-12-15 00:13:20 | `bb0f696a3a9117c0d126232f8a1daf8744097e4ba07f679b3185f804ec1af219` |
| N207 | [masa_local](../alternativas/masa_local.md) | 5–19,41–47,169–193 | 2026-12-15 00:31:04 | `eb5cfed1d42cc0d09e7d23b0d9518ed647cf662b7589625a2cea97d3b139dbf1` |
| N192 | [tres_filas](../alternativas/tres_filas.md) | 5–24,63–121,124–140 | 2026-12-14 23:53:32 | `ac5fcbeaf2b047af25ba6d3110380ff0242691e9b9e8e3bcbc4d32bf656de8c1` |
| N194 | [tres_filas](../lecturas/tres_filas.md) | 129–141,172–183 | 2026-12-15 00:00:06 | `abd340e86da94255563d0f8720a77a4722c2c41cf98240a87c0523cb262d4292` |
| N195 | [integral_factorizar](../lecturas/integral_factorizar.md) | 244–315 | 2026-12-15 00:02:59 | `0868097f2fb702d4b7ba3d719c50dd310e7715c40f90496c58a693d6d640ce6c` |
| N204 | [antiguedad](../alternativas/antiguedad.md) | 1–135 | 2026-12-15 00:28:04 | `8f5ad8b3015d90a406f44e08e8ce163f808a4246e9899353d42c657674c3037d` |
| N017 | [01_modelo](../prueba/01_modelo.md) | 5–31 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | [03_equilibrio](../prueba/03_equilibrio.md) | 5–28 | 2026-12-14 18:43:54 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N031 | [07_encaje](../prueba/07_encaje.md) | 82–98 | 2026-12-14 18:56:41 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N033 | [08_umbral](../prueba/08_umbral.md) | 47–55 | 2026-12-14 19:01:49 | `9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359` |
| N036 | [09_intercambio](../prueba/09_intercambio.md) | 19–33,51–64,75–122 | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N058 | [15_aristas](../prueba/15_aristas.md) | 171–186 | 2026-12-14 19:32:24 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N055 | [16_difusivo](../prueba/16_difusivo.md) | 3–9,43–49 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N059 | [17_contactos](../prueba/17_contactos.md) | 3–42,45–106,124–133 | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N063 | [19_replicas](../prueba/19_replicas.md) | 16–26 | 2026-12-14 20:39:29 | `fc1d77cac1e6a6401a026dcd8a18631c65b9453bae65e8547c774881f892af60` |
| N068 | [22_escalas](../prueba/22_escalas.md) | 5–52 | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N071 | [24_tramos](../prueba/24_tramos.md) | 3–67 | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N087 | [30_maximos](../prueba/30_maximos.md) | 15–30 | 2026-12-14 21:10:13 | `c5f724c9cb8bdaf29b4ea39b9f6e50ddb2dcaff6e47d8a98e837680a4815dae0` |
| N107 | [33_ramas](../prueba/33_ramas.md) | 30–79 | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [34_palabra](../prueba/34_palabra.md) | 3–19,36–71 | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N116 | [37_borrar](../prueba/37_borrar.md) | 3–37 | 2026-12-14 21:46:18 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| N122 | [41_coronas](../prueba/41_coronas.md) | 3–110 | 2026-12-14 21:57:42 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| N126 | [42_cambio](../prueba/42_cambio.md) | 3–98 | 2026-12-14 22:00:49 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| N128 | [43_recuperar](../prueba/43_recuperar.md) | 1–111 | 2026-12-14 22:04:55 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| N129 | [44_datos](../prueba/44_datos.md) | 3–121 | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N131 | [45_sustitucion](../prueba/45_sustitucion.md) | 3–98 | 2026-12-14 22:12:13 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| N133 | [46_conectores](../prueba/46_conectores.md) | 2–70 | 2026-12-14 22:15:16 | `56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2` |
| N134 | [47_hileras](../prueba/47_hileras.md) | 2–77 | 2026-12-14 22:16:16 | `fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b` |
| N135 | [48_empalme](../prueba/48_empalme.md) | 2–19 | 2026-12-14 22:16:43 | `e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7` |
| N199 | [49_masas](../prueba/49_masas.md) | 3–94 | 2026-12-15 00:08:28 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| N148 | [50_acoplar](../prueba/50_acoplar.md) | 2–79 | 2026-12-14 22:32:02 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| N143 | [51_factorizar](../prueba/51_factorizar.md) | 2–52 | 2026-12-14 22:26:10 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
