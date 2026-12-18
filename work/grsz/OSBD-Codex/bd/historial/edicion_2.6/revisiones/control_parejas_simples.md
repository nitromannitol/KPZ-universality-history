# Control adversarial de «Comparar sólo respuestas de parejas»

**Dictamen favorable a la vía corta y a la adenda (PS5).** En [parejas_simples.md](../prueba_kpz/historial/v1/revisiones/parejas_simples.md), v1, SHA-256 43238e8127b8052a5c024ad2b19517e376e3961996b6326cc9b4a68fdbd93a92, verifiqué las reducciones de §§1–5, 7 y 8. En el §6 opcional encontré invertido el sentido de una comparación de escalas, al deducir la segunda desigualdad de §6.3. Da la cota superior donde hace falta la inferior. Se repara ampliando el radio como en §7 del presente dictamen. No afecta a los demás atajos, y el §8 da directamente la afirmación geométrica de §6.

**Comprobación de la [v2](parejas_simples.md), SHA-256 be239708b30eb10f18ac5a5fa394dd9112e2d0b55fb4740f689576244166a3e7.** El autor corrigió §6.3 durante esta revisión. Verifiqué el cambio del radio y el signo de las desigualdades, únicos cambios matemáticos de esa versión. Dictamen favorable también al §6 opcional de v2.

15 de diciembre de 2026, Santiago de Chile. Revisión de la propuesta de otro investigador. Conocía de primera mano la construcción de la respuesta con marcas, parte de las pruebas de frecuencia exterior, una vía de acoplamiento y la sugerencia de posponer el techo de masa uniforme. La revisión de esa última sugerencia es una autorrevisión. Para este examen rehice los pasos sobre las fuentes de avances, sin usar conclusiones de otros dictámenes. Uso el BD bilateral clásico en $\mathbb Z$, con marcas de tasa uno, adhesión de premio cero por salto de una fila y permiso de omitir cobros. Los equilibrios son los minimizantes de [007] v2, con media $r$ de $h_{i-1}-h_i$ y gradientes enteros por su §2. En cada corte determinista se usan relojes futuros frescos, sin renovar por retornos.

## 1. Qué se puede suprimir

* Se llega a (763) sin la transferencia de [103], sin (748), sin el techo integral (749) previo y sin la estimación de (751) para trasladar la medida de respuesta. Se conservan la cota local (555), la cola de edad (746), las dos restricciones geométricas y la estimación ordinaria de los gradientes viables en [102] §5. El techo uniforme se deduce *después*.
* El §4 cualitativo basta para los usos de [094] en [097]. No produce el enunciado de potencia de (681) en todo su rango. Las probabilidades de fallo de potencia en $n$ que se necesitan en (711) y (763) son posteriores a la elección de constantes de esta versión cualitativa.
* La reducción de §5 a una opción de fechas es válida con la sustitución **sólo de las bandas** de las puertas y el argumento de prolongación. Mantiene la losa media compartida en el recinto entero. Así prescinde de (726) y (742). Reducir a una opción al tiempo que se resortea el recinto completo en cada puerta dejaría sin probar el control condicionado en el exterior.
* Para (775), (920), (921), (927) y el insumo que [108] toma de (778) basta (763) para pares simples, sin premios. Se sigue usando (744) a premios reales de grupos para casi todo precio. En [090] §2, anterior al acoplamiento, se aplica un resultado distinto de activación para familias en la regla de pares. La reducción de (763) por sí sola no elimina ese uso.
* La prueba abreviada de §7 debe leerse como cambios en la cadena numerada, conservando las demostraciones de (714)–(718), de (759)–(760) y del acoplamiento en [105]. No hace falta incorporar las dos vías de alineación. Recomiendo el §8, que da (PS5) y emplea solamente un comparador inclinado entre las entradas iniciales.

La versión compacta puede conservar únicamente [093] §§1–3 en la dependencia de [094] y [097]–[098], sin invocar (679) para (PS5). Eso no elimina (679) donde se pruebe unicidad en el campo límite por [093] §6. Los parámetros y el paso a los límites son locales uniformes en un compacto interior ampliado con margen. Las probabilidades son para cada elección determinista de datos y pendiente, simultáneas en los cortes o etiquetas indicados en cada prueba.

## 2. Dos ofertas distintas junto a una marca

### 2.1. Entrada excepcional

En la cara posterior de la marca se tienen las alturas físicas ordinarias $h_k,h_l$, $l=k+1$, y se siguen estrictamente los relojes futuros. Sean $F,G$ los dos máximos y $P,Q$ las dos listas de continuación con sus respectivos premios físicos. En (PS1) las ofertas cruzadas satisfacen
$$
   P_l-P_k\le h_k-h_l+d,\qquad
   Q_l-Q_k\ge h_k-h_l-d .
$$
La desigualdad de suma de $J_k$ da orden estricto de los extremos, admitiendo el izquierdo $-\infty$ y el derecho $+\infty$. Son enteros cuando son finitos, incluso si se admite una constante real por grupo en todos sus premios enteros. Con $\Delta=h_k-h_l$ se puede elegir $s\in\mathbb Z+1/2$ en el intervalo abierto y en $[\Delta-d-1,\Delta+d+1]$, aun si la ventana sólo toca un extremo antes de ampliarla en uno.

Las alzas son ambas mayores que $d$ y dejan diferencia de alturas exactamente $s$. Por tanto en el primer problema gana forzosamente $k$ y en el segundo $l$, incluidos los competidores que no se modificaron. Si las rutas ganadoras tocaran un sitio común incluso en una sola cara, la permuta de los dos sufijos, con sus respectivos premios terminales, daría $P_k+Q_l\le P_l+Q_k$. El orden nunca se invierte porque sólo entra en una marca una fila vecina o se permanece. Esta demostración vale para todos los ganadores, antes de seleccionar los mínimos.

A partir de esa cara se emplean las mismas marcas, con ambas entradas y una sola ancla. Si se fijan las dos puntas de una trayectoria, el premio corregido $Z$ es idéntico. En las dos diferencias de alturas de los extremos, el cambio al usar el sombrero está en $[0,A]$ con $A=6(d+2)$. Por eso
$$
     |\widehat{\operatorname{def}}-\operatorname{def}|\le A.
$$
Esto se refiere también a un trayecto de un subintervalo y a la pérdida de una oferta terminal con el mismo premio en ambas muestras. No hace falta proponer una actualización física de BD que produzca el perfil modificado. Sólo se sigue la evolución desde la entrada de ese corte.

### 2.2. Condicionamiento en (690)

El problema real al elevar los dos sitios es que se conoce la posición del intervalo de $s$ por las continuaciones futuras. El ensayo correcto usa las etiquetas deterministas de §1.2. Hay una cantidad polinómica de sitios, unidades de tiempo y rangos. Los $\lceil n\rceil$ primeros rangos bastan por la cola de un Poisson de media dos y unión sobre el volumen.
Para cada rango y entero $m$ permitido, la entrada de prueba en la fracción $0.2$ es medible en la historia hasta ella, puesto que $u_0+1<u_0+0.2 S_j$. Se puede usar la ordinaria ante la ausencia del rango. El error $\le A$ vale para todas las pruebas, pues $|s-\Delta|\le d+4$. En esa historia sólo se fijan la lista y su reanclaje. La comprobación de éxito del ensayo directo pertenece a la historia hasta $0.9$. En las dos pruebas inversas desde $0.9$ las listas se leen en los relojes futuros ordinarios y no se pide información de la entrada. La prueba de relojes del reemplazo tampoco necesita la etiqueta. La consistencia con la etiqueta que gane se exige después de todas ellas.

En una clase módulo $l_0$ las ventanas a probar a la derecha de $u_0$ son disjuntas al tomar $2^{l_0}>0.9/0.2$. Una historia anterior al comienzo de la ventana de mayor índice ya conoce todos los fallos directos anteriores de la misma etiqueta. Para los inversos se invierte el orden. Así sigue valiendo (690) para los ensayos de cada etiqueta sin condicionar en su selección. Se pide una potencia que supere el grado de la unión polinómica. Hay un número fijo de grupos de pruebas por etiqueta. La tolerancia de fracasos **por etiqueta** sigue siendo una fracción fija de $N$.

Las cajas de (688) y (689) se prueban primero en la ley ordinaria por [095] §§2–4 con todos los centros enteros. Para el perfil modificado es suficiente $t\ge u$. Por (654), $A/B_j=o(1)$ uniformemente en ese rango de índices. Un tramo extremo de la entrada modificada, o que siga a $Y$ y después a $W(t)$ con $\widehat D(t)\le B_j$, tiene déficit ordinario a lo sumo $A$ o $B_j+A$, respectivamente. El argumento de (691) da el compacto, piso de premio y módulo para ese tramo y sus restricciones. Se conserva la prueba de (708) con sombreros, que compara con $\widehat H$ en la misma fecha y usa el puente en la misma losa.
Para los recortes del extremo hacia atrás, se parte de una fila en el compacto a fecha $\ge0.4$ y se corta en $0.2$, siempre después de $u$. La aproximación de los dos perfiles por sí sola no conservaría estos prefijos. El ensayo directo de estabilidad debe hacerse en la entrada con sombreros. En cambio, las continuaciones desde cada fila consultada hasta los grupos, cuya oferta modificada sigue a distancia $\le C B_j$ del máximo, se recortan en $0.9$ sin cambio, pues los óptimos ordinarios desde esa fila tienen el mismo premio de continuación que los modificados.

### 2.3. Estabilidad cualitativa de la consulta

Verifiqué el §4 del informe en los dos sentidos de lectura. Daré precisiones que conviene mantener si se suprimen [094] §§2–7.

1. Fijadas la lista y la salida, la expansión de Mecke es sobre tiempos físicos ordenados y la fila inicial física, con todas las posiciones de las marcas usadas. Un salto a una columna vecina usa esa marca aunque no dé premio. En una permanencia en la columna que suena un elegido siempre cobra. Luego el camino extremo y su lista exacta son únicos. Se incluye la tupla vacía. La suma cuenta una vez cada elección accesible. Omitir de la tupla los saltos podría destruir a la candidata al retirar marcas del fondo.
2. Para esa tupla fija, que sea elegida con esa lista exacta es decreciente en el fondo. Al retirar marcas del fondo subsiste su valor y todo competidor restante ya existía. Para el rival derecho, condicionalmente en el fondo a izquierda y sobre la ruta, que sea el primer destino de su grupo equivale, **sobre el éxito de la elección**, al ensayo en ese lado de que ningún destino menor accesible lo acompaña en el corte $b$. Los elegidos de destinos menores se mantienen allí por orden incluso en las dos caras. Restringir en ese lado los caminos preserva accesibilidad y extremalidad de cualquier consulta menor accesible. Se obtiene así en el sector derecho el producto de una constante y el indicador decreciente de elección. El rival derecho estrictamente separado utiliza sólo el fondo de ese sector y da un suceso creciente. Por asociación, la probabilidad condicional conjunta se acota por el producto de la de representación y la de rival en fondo fresco.
3. Completando con fondo independiente se liberan los enlaces entre ventanas sucesivas en $m$ pasos. Las ventanas son deterministas a tupla fijada. Para $m$ grande fijo y $d$ pequeño fijo, $2d R+2\le\delta_0R_{(b-a)T/m}$ para todo $T$ suficientemente grande. Por (663), con $s=(b-a)T/m$, el coste es $\le\exp(\lambda C B_T/B_s-\kappa m)\le \exp(C' m^\Theta-\kappa m)$. Al reintegrar la tupla sólo multiplica la esperanza del número de primeros destinos de grupo, acotada por (665). El caso de rival izquierdo usa los últimos destinos y el lado opuesto. En lectura inversa la prueba usa las marcas en los mismos sitios físicos y el orden de extremos desde la entrada en ese sentido. En particular se revela el sitio posterior **físico** de cada marca de la tupla.
4. Las dos rutas de $g$ con $q_w\ne q_{w'}$ no se encuentran desde $\beta'$ hasta $\beta$, por consistencia. En una ventana del tercio medio se separan en más de $d R$, fuera del fallo arbitrariamente pequeño del paso anterior. Una de ellas dista de la ruta de $f$ más de $dR/2$. El módulo (666), para las tres familias en ventanas fijas, permite una malla de tiempo y posición fija que aísla a esa ruta. Se eligen el tubo y el piso de todos los elegidos antes de la malla. La lista de $y$ obtenida imponiendo evitación a $f$ depende sólo del exterior. Para el número de filas retenidas basta usar en cada grupo un representante cuyo tramo posterior ya tenga el piso y el tubo. La parte con prohibiciones de (665) vale porque sólo se cuentan esos tramos y son disjuntos en la ley irrestricta.
5. Para la redirección de $w,w'$ a $y$ se usan los núcleos desde la entrada y desde el corte posterior a la franja hasta $\beta$. El segundo reencamina cada ruta desde ese corte, el primero controla la variación del máximo total. Son dos costes distintos. Con (657) pedimos $\le bB/8$ en cada uno, en los compactos ya fijados.
   Queda $V_1\le V_0+bB/4$ y el candidato central llega a $V_0-bB/4$ o más. Así está a distancia $\le bB/2<B_s$ del umbral de (674). El fallo de moderación se paga en la ley ordinaria, pues $mB_s/B\to\infty$ a duración fija de franja en unidades normalizadas al reducir $b$ en (675). La suma del error de (672) usa $O(1+b^{-2})$ celdas por franja. En (674) sólo se fija el exterior, la lista y la fila de ese exterior, sin exigir el buen módulo ni la pasada de ninguno de los elegidos. La integración de (676) usa sólo la esperanza acotada de la cantidad de filas retenidas y la cantidad fija de franjas.

Se eligen el presupuesto, los compactos y pisos, $m,d$, la malla, $b$, $\rho$ y el umbral de $T$ en ese orden. Puede elegirse un mismo umbral para las fracciones en los compactos de [097] porque los márgenes de todas las fechas empleadas en los puentes tienen piso positivo. En [097] se elige la cantidad de ventanas de (709) antes de reducir $\rho$, pues es independiente de $\zeta$. Se puede prescribir un fallo suficientemente pequeño para (690) sin convertirlo en una tasa de (681). Ésta es la razón de que el reemplazo cualitativo alcance.

## 3. Coste de las franjas sin multiplicidad de testigos

### 3.1. El sentido de las comparaciones

Con sombreros, el aumento estricto de $\widehat D$ hasta $\tau_j$ excluye todo encuentro del sufijo $W(t_+(j))$ con $Y$ desde $\tau_j$, ya que un prefijo de $Y$ hasta un encuentro tiene al menos el premio del de $W$ entre las mismas puntas. Se usa el corte posterior de $\tau_j$. En particular, el testigo $X$ evita cada franja y cada $W(t_+(j))$ evita las posteriores, aunque pueda haber retornos espaciales a una misma columna en otros intervalos. Lo asegura (704), el orden de las $W$ en el tiempo de partida, más la separación del rival en la franja elegida. No se invoca la optimalidad ordinaria de $X,Y$.
A índices, pesos $w_j$, retrasos $l_j$, índice de edad y lista absoluta de franjas dados, $E$ es una existencia. Para un testigo cualquiera se retiran las alzas y se antepone a cada rama el prefijo ordinario a su sitio en $u$. Todos esos prefijos quedan antes de las franjas de la lista. El valor con prohibición de las posteriores y evitación de la actual satisface $V_0\ge\widehat F-A\ge F-A$. Con prohibición de las posteriores y permanencia en la actual, el máximo $V_1$ cumple $V_1\le F$. El candidato por $Y$ y luego por $W(t_+(j))$ alcanza al menos $\widehat F-\widehat D_j-A$. Por tanto
$$
         V_1\le V_0+A,\qquad
   \text{valor del candidato}\ge (V_0+A)-(\widehat D_j+2A).
$$
El $+A$ del umbral es esencial. Por (PS3), $\widehat D_j+2A<2^{-w_j}B_j<B_{s_{w_j}}$. La parte del candidato en la franja permanece en el tercio central y tiene moderación por los ensayos de [097] §6.

El suceso relajado de (674) se formula con los $V_i$ ordinarios, no requiere identificar la marca ni la etiqueta. Las franjas son absolutas. Su umbral se conoce sin leer la actual ni ninguna posterior. Las prohibiciones se refieren a las dos caras de cada salto, por lo que no se consulta una marca dentro de una franja prohibida ni se usa para un salto de premio cero. Reteniendo $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$ y relajando la condición restante se integra de la última franja a la primera. Así se obtiene (714) para el suceso de existencia, con la misma constante. Hacer la unión ordinaria sobre los testigos tras estimar cada suceso por separado perdería la potencia en este paso.

### 3.2. Recuperación en la muestra de llegada

En el otro sentido se verifica la estabilidad de las **continuaciones** antes de quitar las alzas.
* Con las prohibiciones posteriores, en la entrada original modificada el primer máximo sigue siendo $\widehat F$ y su mínimo sigue siendo $X$. Desde la banda de radio $10\rho R_j$ en la salida de la losa la continuación mínima coincide desde $0.8$ con $W(t_+(j))$, por la prueba inversa. Por tanto evita las prohibiciones posteriores.
* En el segundo problema el destino auxiliar del índice siguiente $j'$ está en $t_-(j')$ a distancia a lo sumo $(2+1/3)\rho R_{j'}+1$ de $Y$ y a su derecha. En la entrada con sombreros su ganador mínimo coincide por la prueba directa con $Y$ hasta $0.3$ de $j'$, posterior a $0.9$ de $j$. En el último índice basta el segundo grupo. Con el puente de (708), cada lista cumple (700) en relación con el máximo de su propio problema en la muestra original modificada. En particular el error del auxiliar se paga en las unidades de $B_j$, aunque su fecha se elija en $j'$.
* El primer dato de continuación no lee ningún cambio posterior. El segundo termina al comienzo de la siguiente losa, sin marcas en ese instante de malla, o en el grupo final si no hay cambios posteriores. Así las listas coinciden exactamente desde $t_+(j)$ en las dos muestras. El error **de entrada** al resolver sin sombreros en la llegada es a lo sumo
$$
             A+(H_*+14C)\sum_{j'<j}B_{j'}\le B_j .
$$
Aquí se suma sobre los seleccionados, (702) se aplica en el proceso ordinario con la estimación (699) ordinaria y se usa contracción tras cada cambio. La misma (699) con constantes fijas aumentadas es cierta en la partida modificada. Se elige $H_0$ después de $H_*$ para que la suma cueste $B_j/2$ y después $n$ grande. Se tiene exactamente la tolerancia de entrada de [096] §6 respecto de la partida con sombreros.
* En consecuencia (701) da dos recorridos con puntas en la banda y una marca común de uso. En efecto $J\ge100(C+1)$ y $(6/5)J-19C-2\ge J$. Compartir la marca asegura sitio posterior común.

La primera continuación nueva coincide con $W(t_+(j))$ desde $0.8$. Para la segunda, por estabilidad inversa desde su fila de salida, la continuación mínima hasta el segundo grupo coincidiría con $Y$ desde $0.8$. A la fecha del auxiliar, si lo hay, queda a su izquierda. El orden de las mínimas desde la misma salida obliga por tanto a la dirigida al auxiliar a quedar a la derecha de $Y$ en sentido amplio desde $0.8$. Sin auxiliar hay coincidencia con $Y$. Desde $\tau_j$ esto deja separación estricta respecto de la primera. Se obtiene (717) también en el último índice si $\tau_j=0$, por las posiciones terminales estrictamente ordenadas. Se toma el supremo de las fechas de coincidencia, admitiendo su límite izquierdo.

El árbol de lectura decreciente usa sólo la fecha común de inicialización, la entrada ordinaria, los relojes de llegada, las mallas y las propuestas posteriores. Del último encuentro se infieren $\le2+2^{l_j}/\omega$ comienzos y, a cada uno, $\le402$ centros usando la primera ruta. Los cinco éxitos del relleno tienen probabilidad condicional al menos $p_*^k$ para $k$ franjas de la lista absoluta, pues ésta ya está determinada y los ensayos de las respectivas losas son disjuntos en tiempo. El procedimiento no pide cuál de los posibles testigos en la muestra de partida se usó.

Escribiendo $e$ para la probabilidad condicionada de $E$ y $q$ para la de inclusión en el árbol, ambas dado el exterior de la lista, se tienen dos interiores independientes con ese exterior y $eq\ge e p_*^k$. Por tanto $q\ge p_*^k\mathbf1_{\widehat E}$. Integrar primero para cada lista y luego sumar permite usar la misma ley ordinaria de llegada para todos los procedimientos, con la misma cota determinista de hojas. Esto da (715). Cambiar la lista a posteriori dentro del segundo sorteo condicionado no justificaría esta desigualdad.

### 3.3. La suma de pesos y el paso al exterior

En cada grupo consecutivo de valor constante de $\widehat D_j$, el denominador $1+2A+\widehat D_j$ es constante incluso en los índices irregulares.
Para todo peso mínimo fijo $w_*$ se toma $n$ tal que $(1+2A)/B_j\le2^{-w_*-2}$ desde $N/4$. Si se viola la frecuencia de pérdida, hay con margen suficientes regulares a los que asignar al menos $w_*$. Por (654) el último de $m$ tales regulares en su grupo recibe $\ge w_*+\theta(m-1)-C$ y por monotonía de $B_j$ sólo lo siguen irregulares hasta el primer aumento o el final de la preparación. El extremo en $h_*+1$ cobra $\widehat D(0)=+\infty$. De ahí (718) y la misma eliminación de retrasos largos. La clase de peso máximo módulo $H_0$ cumple (712). Los productos de (714) y (715) se multiplican por las opciones de índices, pesos y retrasos de [098] §4 y por $O(N)$ opciones de edad, sin otra opción de testigo. La suma da una potencia inversa de $n$ al elegir $w_*$ grande **después** de $p_*,H_0,\gamma$. Para la tolerancia en $I$ hay que usar en (711) una constante del orden de $\eta/100$ porque $|I|\sim N/12$.

Para [101] el compacto en las caras 2 y 3 se obtiene del déficit ordinario $\le A$. El puente del corte 2 al sitio de la rama en 3 pierde a lo sumo $O(B_j)+A$ frente al máximo ordinario. Esto da (739) y (740) sin cambiar de perfil, y a continuación el módulo de las listas en el compacto con la misma losa entre 2 y 3. El signo de (741) lo da
$$
 B_j\Delta(P-Q)=
 \widehat D(t_2)+
 \widehat F_2-\widehat H(t_2,X_{t_2})-P^2_{t_2}(X_{t_2}),
$$
donde $\Delta(P-Q)$ es la diferencia entre las lecturas ancladas y normalizadas en $X_{t_2},Y_{t_2}$, en ese orden. Las anclas se cancelan y el último déficit es no negativo. Sólo se usa una dirección de cambio. La cota $\widehat D(u+S_j)\ge\delta B_j$ permanece intacta.

Las pruebas del salto artificial de hasta cuatro sitios son todas en el perfil ordinario. Para ellas se suman los conos retrospectivos permitiendo $9(m+1)$ lugares y amplitudes del salto junto a una lista física de $m$ marcas. Las uniones en gradientes antes de cada marca de una caja polinómica se hacen por Mecke con la ley del corte determinista. Después de la marca basta una constante y gradientes previos vecinos. Así el margen de (740) absorbe $O(\log^2 n)/B_j$, aun en filas elegidas por la ruta. La estimación (738) conserva la independencia entre los $k$ de [095] §3 porque el fallo condicionado de cada prueba es función sólo de los relojes del intervalo de ese $k$ fuera del recinto. No se condiciona en la existencia de la marca de (PS1). Todo esto otorga la frecuencia ordinaria simultánea anunciada en §1 del informe.

## 4. Del corte sin punto a la frecuencia en masa absoluta

En [104] §1 se fija $z$ antes de cualquier traslación de ley. El corrimiento $b=-\mathbf1_{\{e>f\}}$ sólo usa el futuro estricto. Por invariancia espacial de los gradientes a corte fijo se obtiene (755) en esperanza y sin filtro. La igualdad no se aplica bajo la condición de pertenecer a una mala celda. Se trabaja con $\widetilde\Gamma$ ya trasladada y después se imponen los filtros. El primero de los dos términos en cada caso termina en $R$ si es positivo, el segundo en $y+\min(e,f)$. En el volumen polinómico, la pérdida total por (756) es superpolinómicamente pequeña por (555), el cono y la cola de los gradientes de las filas viables ampliadas, pues $V\le\log^2 n$ fuerza el filtro para $n$ grande y el coste por arista fuera de él es $\le C V^2$.

### 4.1. Imágenes

* En $\Pi$, tras insertar, las dos ofertas son óptimas en las filas indicadas, y la del grupo derecho en $j$ vence estrictamente a $k$, por ser la mínima posición ganadora. De ahí $J_k$ por suma. Los prefijos consistentes dan una sola separación efectiva.
* En cada término positivo de $\Gamma^\flat$ las filas $k,j$ pertenecen a clases estrictas opuestas para casi todo $z$. El futuro estricto no cambia al insertar en $k$ o en $j$. Por (756) los déficits ordinarios de las dos ofertas centrales antes de insertar son $\le L$, y la única altura actualizada sube en $\le L+1$. En los dos grupos, los máximos suben a lo sumo eso y las ofertas individuales ordinarias no bajan. Las nuevas pérdidas son $\le2L+1<d$ y se conserva $J_k$.
* Las inserciones se hacen dentro de todos los recintos de la arista. En particular el dato exterior se conserva para cada incidencia de mala admisibilidad. Cada versión de la probabilidad condicional es una función del exterior de una celda determinista. Se pueden elegir las versiones una vez para todo el volumen finito, sin interpretar sus valores como nuevas pruebas en la muestra sesgada.

### 4.2. Suma por Mecke

Después del corrimiento $b$ la altura del cobro de [085] §2 es siempre la ordinaria. Comprobé las cuatro elecciones de columna con el adjunto. Si $e>f$ se cobra en el máximo derecho. Insertar en $k$ retira $j$ a la derecha en la cara anterior, y en la posterior da $w+f$. Insertar en $j$ deja en la anterior un techo $\max(R,B)$ y en la posterior al menos $y+f$. Si $f>e$ el cobro es en el máximo izquierdo. Insertar en $j$ retira de la clase izquierda a $k$ en la anterior y permite $x+e$ en la posterior. Insertar en $k$ da en la anterior un techo $\max(R,A)$ y en la posterior al menos $y+e$. En los términos con fila retirada se usa sólo el techo $R_{\ne j}$ o $R_{\ne k}$ para el valor previo. Aquí $A,B,x,y,w$ son los de (554), independientes de la notación de alzas.

La banda de (756) implica, en la imagen con marca y con los máximos terminales $F',G'$,
$$
 |z-(G'-F')|\le C(1+L),\qquad
 \text{intervalo pagado}\ \subseteq\
 [\,\max(F',G'-z)-C(1+L),\max(F',G'-z)\,].
$$
Para lo segundo, el extremo superior está bajo el máximo por la oferta que se consigue después de la marca. Está a distancia $O(1+L)$ de él por las dos ofertas centrales, (756) y la cota de actualización. La longitud cuesta $O(1+L)$ por (555).

Hay que volver de la variable $a=z-X$ al precio $z$ **antes de Mecke**. En cada imagen ordinaria fijemos $z$ y la misma ancla en el tiempo. Cada máximo de clase es no decreciente porque un sufijo ganador conserva la prioridad de su clase al avanzar por él, y el nuevo perfil domina la oferta que se propagó. Por caso de la tabla sólo hay una arista a considerar por marca. Por ello la suma de los intervalos recortados en cada caso cuesta $O(1+L)$, incluso si el primer salto parte de $-\infty$. Después la integración en la banda de precio de esa imagen cuesta otro factor $O(1+L)$. En $\Pi$ se paga uno por la unicidad de la separación.

Todas las imágenes procedentes de la excepción tienen el **mismo indicador mayorante**, el fallo simultáneo del §1 del informe en la única realización ordinaria. Aplicando Mecke en todo el volumen de una vez, las dos masas absolutas de frecuencia mala son a lo sumo $C(1+L)^2 n^{-\kappa}$. La suma de (760) sobre celdas con un solo coste probabilístico común referido al espacio entero no daría esta conclusión. Para (765) se mantiene la versión local de (760), con la unión de los fallos reforzados que admite borrar una marca sin perder las condiciones originales de los anillos. No se emplea allí la transferencia simultánea.

### 4.3. Orden de las masas

A datos fijos, (744) da masa finita por (747), ya que las medias de $X,Y$ coinciden y sus segundos momentos son finitos. Tras (746), el recorte geométrico de [102] §5 con margen para eliminar las celdas parciales de mayor escala y el filtro de [104] dan
$$
  \mathsf P(1)=1+O(n^{-4}),\qquad
  \mathsf M(1)=1+M+O(n^{-4}),\qquad
  \mathsf M(1)\ge\mathsf P(1).
$$
Aún no está dado $\mathsf M(1)\le C$. En particular la no parada de (762) se paga con la estimación **absoluta** anterior. Al parar, $m_C\le A_n p_C$ por (759) y (760) en cada estado admisible. La primera parada se detecta por el propio estado porque los recintos son anidados. Proyectar las submedidas detenidas y sumar da (762) y, en especial,
$$
    |\lambda-\mathbb E_{\mathsf P^\circ} f|
          \le C n^{-\kappa_0},\qquad
      \lambda=\mathsf M(1)/\mathsf P(1),\qquad
      0\le f\le A_n=O((1+\log n)^6).
$$

En [105] §3 sólo se normalizan transiciones de la medida de separación. En la continuación a una edad $h$ del intento se usa la igualdad de registros del par de prueba, sólo fuera de $F_{\ge h}$ y para el mismo relleno. Se calcula primero una submedida de la transición verdadera, después se revela la parte exterior de la hija y se completan con los residuos ambas transiciones. No hay que condicionar el futuro de una hija en los éxitos de su madre. Los denominadores pequeños de (766) se cancelan con la transición desde la madre inicial, al integrar sobre todo el estado marginal que domina la rama todavía activa. En (770) se cancela el denominador con el mismo procedimiento, pagando una única vez $1+A_n$.
Así (765)–(771), Jensen para la ley marginal y proyección de (762) requieren la razón exacta, sin techo uniforme de masa. Tómense ahora pares $(0,j)$ sin premios a parámetro $n$, $\lceil n\rceil\le j\le\lfloor2n\rfloor$. Por (747)
$$
       2 M_j=r^2+\operatorname{Var}(h_{j+1}-h_0)
                         -\operatorname{Var}(h_j-h_0).
$$
Al sumar, el coste de los dos extremos es $O(n)$ por (559). Algún $M_j$ es $\le C$, y su razón de masas también. Aplicando la primera de (763) sale $\lambda\le C$ en todo el alcance de esa comparación. Sólo ahora se concluyen el techo uniforme para $M$ y $\lambda=1+M+O(n^{-4})$. La segunda cota de (763) conserva la misma prueba incluso en estados de proyección nula para la separación, pues (762) controla allí la masa omitida.

## 5. Una fecha de puerta en lugar de tres opciones

### 5.1. Qué se condiciona

Entiendo «una fecha» como una opción fija de $(s_0,b)$ y por tanto una lista completa de losas, con las puertas dobles adicionales en (730). Se conservan las puertas a ambos lados de la media. Se toma primero el $V_0$ de la admisibilidad por (738) y el control auxiliar con $p_c$ de [099] §6. Los márgenes, $a,\beta$, el número de puertas y las mallas se eligen como en [100] §§4–6. Se amplía $W$ para que las bandas queden en $|x|<W/8$ e incluya todos los compactos de las referencias. Se fija después $H$ por (733), con lista de alturas redondeadas de cardinal acotado antes de reducir $\pi,\sigma$. El descuento $L_1=8$ en [099] es fijo y no interviene en $H$ para el resultado final a descuento uno.

Dadas las dos informaciones exteriores, los dos centros posibles $T^\pm$ de cada muestra se pueden elegir por la primera opción de la malla que verifique (725) y sus módulos. En particular las regiones a renovar se fijan antes de realizar las referencias.
En cada auxiliar se completan los relojes exteriores con Poisson independiente nuevo. Sea $O$ su restricción al resto de una losa de puerta, quitando los radios que se renovarán. Para cada nivel de la lista, con $\mathbb P_*$ la ley dada la información exterior de partida, se tiene
$$
        g(O)=\mathbb P_*(G_0^c\mid O,E),
 \qquad \mathbb E_*g(O)=\mathbb P_*(G_0^c\mid E)\le\pi .
$$
La igualdad del medio usa que $E$ sólo consulta los radios y éstos son independientes de $O$ en el auxiliar ordinario. Valen también las dos identidades al usar una nueva muestra ordinaria en los radios. Marcar como malo $\{g(O)>\sqrt\pi\}$ y unir sobre toda la lista cuesta $C_{\rm lista}\sqrt\pi$. Aquí se integra **antes** de pedir la reunión, el control efectivo o el nivel de (731). El éxito conjunto de las referencias cuesta como mínimo $p_c/2$ por [100] §6 y, por resta, unido al nuevo control conserva piso $p_c/4$.

Se resortean los radios independientemente de los éxitos, con ley ordinaria y compartiéndolos en las dos primeras puertas. Los $2m+2$ sucesos locales $E$ son independientes dados los datos previos, identificando por traslación el mismo evento en cada puerta compartida porque se pide el mismo $H$. Al condicionar en todos esos éxitos, la ley de los nuevos radios de una puerta es la condicionada en su propio $E$, pues los pedidos ya estaban fijados. Cada $G_0$ en el auxiliar correspondiente falla con probabilidad $\le\sqrt\pi$. Basta la unión en los $2(m+2)$ ensayos. Queda el piso de §5.1, positivo, uniforme, previo a la elección de la hija. No hay un factor $1/p_\sigma$ en el coste de la lista y se conservan las marginales ordinarias porque se reemplazan los mismos radios en las ramas de fracaso.

### 5.2. Rutas que salen y vuelven

Retener del auxiliar sólo (720) para trayectos confinados a $|x|\le W$ no controlaría una ruta que recoge un premio alto y sale al exterior efectivo. Verifiqué la reparación propuesta.
Un trayecto que sale pero evita los radios renovados sigue en la referencia efectiva. Para $\Delta\le 2\sigma$, (655) allí da (720) con $L_1=1$, pues se puede exigir $V_0(2\sigma)^{\theta/2}\le\varepsilon_0$ y $k(2\sigma)^{-\theta}\ge4$. El primer caso, el de rutas confinadas, hereda todos los éxitos del auxiliar, incluidos los activos que alcanzan el piso.

Para quienes salen y visitan los radios, retengamos los componentes de $|x|\le W/2$ que los visitan, cortando en caras compatibles y asignando las marcas de cruce una vez. En cada lista física finita hay una cantidad finita de componentes, incluyendo los intervalos sobre el borde si la velocidad del eje es cero. El error de posición al cortar es $\le1/R$. Cada componente retenido tiene al menos una punta en módulo $W/2+O(1/R)$ porque hubo salida de $|x|\le W$. Visita $|x|<W/8$, de modo que $D_i\ge W/4$. Las puntas que deben prolongarse hasta completar la losa están siempre junto a $W/2$ en módulo.

Se prolonga cada una con el enlace hacia atrás o adelante de (655) de la referencia efectiva **previa** al cambio. El pago negativo es $\le V_0(2\sigma)^{\theta/2}(2+W)^\xi$ y el diámetro está acotado por $k^{-1} V_0(2\sigma)^{3\theta/2}(2+W)^\xi$, sumando los dos signos de (655). Ambas cotas son menores que uno para $\sigma$ chico a $W,V_0$ fijos. Esos enlaces permanecen en la zona común, fuera de los radios, y quedan disponibles en el auxiliar posterior. Se puede cortar incluso en la cara de una marca, cobrando la misma a lo sumo una vez. El recorrido prolongado es inactivo por diámetro, así que
$$
       U_i\le2+\varepsilon_0(1+W)^\xi-8D_i\le-4D_i
$$
con $W$ grande de antemano.

Los tramos restantes evitan todo radio renovado y tienen al menos una punta de módulo $\le W/2+1$. Cada uno cuesta $\le1-4D_i'$ por (655) efectivo previo. Para $M\ge1$ componentes retenidos se tienen a lo sumo $M+1$ tramos restantes y $M+1\le2M\le(8/W)\sum_iD_i$. Esto da $U\le-D$ para el diámetro total porque la suma de diámetros lo domina. Los complementos pueden visitar el exterior múltiples veces y el número de retornos no modifica la constante. Las prolongaciones se usan una a una para estimar tramos, sin exigir compatibilidad entre sus cobros para distintos tramos.

### 5.3. Holgura de premios y registros

Los controles de conectores y de la losa media en [100] §§4–6 siguen disponibles. El salto artificial se prueba en la media, jamás en las puertas. Para una hija de razón $q$ pequeña con $qS$ grande el margen $\beta$ sitúa todo su recinto allí. La estabilidad admite el coste $O(B^{-1}+q^{-\theta}/R)=O(q^\theta)$ del salto de hasta cuatro filas. En los dos sentidos de (728)–(729) se aprovechan los enlaces hacia cada salida y los módulos de **prefijos** con duración $\ge\beta/2$. El recorte $-10L$ se paga en unidades $10L/B=o(1)$.

Con el descuento uno restituido, en (733) el supremo de la parte adicional a $b_*(H+C_0+1)$ es finito antes de determinar $H$. Una ruta que pierde una puerta o evita el recinto queda a más de uno del piso ordinario. En (732) se pagan $\varepsilon_0$, $4\varepsilon_0$, $m\varepsilon_0$, $(m+2)\varepsilon_0$, $m\varepsilon_0$ y $3\lambda$, en total $E_0=3\lambda+(3m+7)\varepsilon_0$ como coste efectivo, dentro del $3\lambda+(3m+8)\varepsilon_0$ presupuestado allí.
En (734) un cambio de signo pierde al menos $9+2A_0$ al sustituir la conexión del signo de llegada, y se puede cargar la diferencia de $M^\pm$ al primer cruce si ocurre allí. El signo incorrecto final pierde $d/2$. Con $\delta_0=\min(1,d)/10$, $\varepsilon_0<\lambda/[100(m+3)]$, $100\lambda<\min(1,d)$ y el $E_0$ de [100], $2E_0+\delta_0<\min(1,d/2)$. Se conservan el signo, el premio solicitado menos uno en cada puerta y $\ge-1$ en la media de toda ruta en el margen.

Es suficiente que las dos primeras puertas compartan los radios. En efecto los dos activos correspondientes de un mismo grupo permanecen allí y, por la primera pieza de [099], comparten una marca usada, aunque sea por salto. La losa intermedia de ambos trayectos queda en $|x|<1/8$. Entre las dos caras posteriores comunes se pueden permutar los tramos. Antes de la sustitución los mínimos son óptimos en ambos sentidos y coinciden allí por minimalidad. También la separación de los dos grupos es la misma por traslación. Después de la sustitución se permuta un candidato con salto y una óptima ordinaria, cada cual comparado con su propio máximo posterior al cambio. Esto da la desigualdad entre registros del mismo grupo y la inversa cuando corresponde. Los registros no realizables por encima del piso en ninguna muestra son iguales después del recorte. Así basta (727) para todas las filas y en las dos orientaciones, incluidas las consultas de $\Pi$ sin (756). No se necesita que la separación siga en la hija después de resorteada, ni una marca que compartan todas las parejas a la vez.

## 6. De parejas simples a todo el vector

Leí la derivación de [126] §§1–6 y [127] §§1–5 con la comparación de masas **sólo para dos destinos sin premios**. No entran por otro lado ni (773) ni las masas uniformes para grupos.

* [106] §§1 y 3. Comparar las distancias $m,2m$ y la diádica superior a parámetro común $n=m$, con el techo ya recuperado, da (772) en pares simples.
  La suma de las diferencias de varianzas de (747) da (775), con piso de (606), techo de (559) y módulo de (776) por orden de los equilibrios. El exponente se puede reducir a cualquier $d_0$ suficientemente pequeño.
* En [126] §2 se usa (744) para **dos máximos de grupos** y premios físicos reales. Para cada vector $a$ se retiran los $z\in\bigcup_{\alpha\in A,\beta\in B}(a_\beta-a_\alpha+\mathbb Z)$. El paso a edad infinita de [102] §§2–3 usa la alineación de lecturas individuales sin premios y el carácter entero de sus gradientes. Si una fila está a pérdida $w$ del grupo, está a pérdida $\le w$ del destino que realiza su oferta en la fila. Esto basta para las comparaciones de (745) con premios reales. Las diferencias de dos máximos se controlan por la norma uniforme en destinos tras reanclar. Integración en $z$ de los dos errores y (559) dan (744) para casi todo precio. Los dos lados dependen de $(a,z)$ por $a-z\mathbf b$. Por Fubini, a $z=-r$ hay igualdad para casi todo $a$. No se deduce de fijar el valor $z$ en una igualdad sólo casi segura en precio. Los empates de premios del mismo lado se retiran por hiperplanos.
* Al escribir $f(s)=\Phi(X+a+sr\mathbf b)$ se tiene en distribuciones $f(1)-f(0)-f'(1)=-\int_0^1s f''(s)\,ds$. Queda el signo negativo de (922), para ambos signos de $r$. A este punto sólo se ha integrado la respuesta de grupos contra pruebas compactas de $a$. Su integrabilidad local vale por la primera diferencia en la fórmula de $I(a)$, que se domina por gradientes en un conjunto finito de destinos, y la derivada acotada.
* En las ofertas de las dos filas de interfaz se eligen $\alpha,\beta$ a precio genérico. Restando $a_\alpha$, $t=-r+a_\alpha-a_\beta$, el máximo, con la fila de la tabla omitida, sólo puede bajar al reducir a la pareja.
  Por cruce, al volver a incorporar todas las etiquetas basta imponer las dos familias de restricciones de [126] §4, incluidas las dos preferencias de futuro en $k,j$ aun si una de ellas se omite en el máximo de nivel. Es exactamente (923). Se tiene $U_\alpha=0$, $V_\beta=t$ y el jacobiano de sustituir $a_\beta$ por $t$ tiene valor absoluto uno. En el producto de indicadores que acompaña a $-\partial_\alpha\partial_\beta\Phi$ no queda ningún factor de normalización de la delta.
* Las cuatro posibilidades de fila omitida y orientación en la tabla corresponden a (554). La masa de cada $\nu_{\alpha\beta}$ es la obtenida a precio relativo variable para dos destinos sin premio por (755), antes de aplicar cualquier función del perfil. Por (555) el nivel $\rho$ dista $O(V)$ del máximo ordinario de la pareja desplazada en precio y las dos ofertas centrales tienen el margen de (926). Para etiquetas izquierdas, las ofertas de $i\le k$ aparecen en $U_\lambda$, incluida $k$ si se omite, y las de $i\ge j$ se dominan cruzando con $j\to x_\beta$. A derecha se procede con $k\to x_\alpha$. Hay acceso a los núcleos exigidos por esos cruces, también cuando uno de los orígenes coincide con el de comparación. Esto da finitud y (925) sin pedir acceso universal en las puntas.
* La recuperación por $(-1)^{m-1}\partial_1\cdots\partial_m$ de [126] §4 se verifica contra $g(-a)\omega(a_1)$ de soporte compacto. El resultado de aplicar el operador al máximo es la delta de las $m-1$ diferencias. Integrar da $g$ por invariancia aditiva. Se permite derivar respecto del vector de traslación para las dos derivadas restantes. A $m$ fijo los derivados de la prueba quedan acotados y las masas de pareja son finitas. La supresión del recorte de soporte sólo exige crecimiento lineal de $g$ y cota de derivadas positivas hasta orden dos. La exactitud de (920) evita cualquier acumulación de error al diferenciar en $m$ variables.
* En el volumen, la unión para $V$ usa los conos de todos los $\le 2n^2+1$ destinos con siete vecinos, y la integración en $t,\rho$ a arista y corte fijos cuesta $C V^2$. El control $V\le C_0\log n$ cuesta $O(n^{-4})$ y da (756) por (926) y $L=\log^3 n$. La sustitución $\widehat X\to X$ cuesta en la prueba normalizada $O((\log n)/\sqrt n)$. La supresión de **toda la losa temporal** en el estado de índice cero es la parte elemental de [106] §2 repetida en [126] §6. Los conos y el perfil inferior se controlan antes de elegir la celda, con error menor que cualquier potencia en el volumen polinómico y densidades $\le C(1+L)^2$. Queda un coste $O(n^{1/3}/\sqrt n)=O(n^{-1/6})$. La única invocación de (763) para la prueba se hace sobre esta pareja. Para retirar la separación usando Mecke basta la cota de gradientes vecinos al sitio insertado. El cambio $\le C\log n$ de esa altura se propaga a todos los destinos por contracción. Así (921) es uniforme en $m$ y en los datos, al precio de los recortes declarados.
* En (928) se aplica (921) sólo a las $|A||B|$ derivadas mixtas. Por invariancia aditiva su suma equivale a $-D_B^2$. El coeficiente queda $M_\infty-r^2/2=\chi/2$ y el resto normal y el triangular son de orden $n^{-3/2}$ por pareja. Con $a=2d/7$, $b=d/7$, tras alisar a $\epsilon=n^{-b}$, el coste de los $O(n)$ pasos es $O(n^{2a+2b-d})=O(n^{-b})$. El residual $n^{a/2-1/10}$ es admisible por $d<1/6$. Al fijar las normales anteriores el ensayo es una traslación determinista independiente del perfil. La contracción se efectúa manteniendo la separación requerida en cada paso.
  El argumento de plan finito de [127] §4 prueba la existencia de un acoplamiento sin constantes de dimensión en el coste límite y la oscilación entre nodos cuesta $O(n^{-a/2}\log n)$ por (559). Para recuperar (778) basta [127] §5. Se puede reducir $d$ hasta $d\le d_0$ para tener $\tau=d/20$ dentro de la tolerancia de [108] §2 al cambiar la amplitud browniana.

En suma, el atajo por [126] permite prescindir de [107] en la deducción de [108]. Los grupos de premios reales en la identidad (922) no se seleccionan mirando a los ganadores de la muestra. La selección interna de una pareja se trata por la identidad exacta de la medida y las restricciones en $a$, antes de la única comparación con error.

## 7. Alineación opcional del §6 y corrección de una desigualdad

En el §6.1 la extensión de (668) a déficit $T^\delta$ usa $T^\delta/B_T=o(1)$ en el descuento lineal desde una punta fija. En radio $MR_T$ el máximo de la entrada centrada cuesta $O_p(\sqrt M B_T)$ en toda norma fija. Como $M=T^\nu$, $\nu<\xi_0$, se puede exigir $Z\ge-C l B_T$ con $l=T^{\xi_0}$ y fallo menor que cualquier potencia prefijada usando órdenes suficientemente altos. Los techos (656) requieren unión sobre $O(M)$ celdas de inicio y una de llegada. Ya con esos controles ordinarios, el resto de (679) se aplica porque hay tubo $Cl$, piso $-Cl B_T$ y módulo $C l^2\Delta^\theta$ para los candidatos. Al condicionar en la entrada y el exterior de cada franja sólo se mantienen los ensayos de (674). Es importante que el margen $b_0 B_T$, $b_0=T^{-1/8}$, domina $T^\delta$ estrictamente. Por (667) y unión en salidas se obtiene la ventana anunciada.

El cruce con el origen mínimo común en el §6.2 es estricto cuando falla una diferencia de núcleos, incluido el caso de un acceso imposible. La fila más cercana en valor a un terminal lo es a fortiori respecto del otro si la normalización por la altura propia favorece a este otro. Las dos filas de la consulta ampliada están juntas en radio fijo en todas las escalas porque $-\xi_0+2\Theta(1-a)<0$. La restricción al exponente $b<\beta/(2\Theta)$ de [097] se usaba para deducir (705). Con edad determinista $T$, $a<b<1$ da los márgenes requeridos hasta $h_*-4$ para $T$ grande. Las pruebas por etiqueta siguen siendo polinómicas y $A=o(B_j)$.

**Reparo en §6.3.** El producto $s h^2U(r',h)$ de (620) es estrictamente creciente. Mostrar que queda por debajo de uno en $h=1/(C M^{\kappa/(2\alpha)}B_T)$ da $h_s(r')\ge h$ y por tanto una cota **superior** para $B_s(r')$. Para la cota inferior requerida usemos, a partir de la estimación ya probada $|r'-r|\le C M^{1/\alpha}/B_T$,
$$
      h_+=(2+2C M^{1/\alpha})/B_T,\qquad
 [r-B_T^{-1},r+B_T^{-1}]\subset[r'-h_+,r'+h_+] .
$$
Se toma $\nu$ pequeño para que $h_+\to0$. Como $s=T-2^j\ge T/2$ en los índices de interés,
$$
       s h_+^2 U(r',h_+)
        \ge (s/T)(2+2C M^{1/\alpha})^2\ge2 .
$$
Así $B_s(r')\ge B_T/(2+2C M^{1/\alpha})$. Esto reemplaza la reducción del radio en el texto y justifica la aplicación de (625). No hace falta la cota superior en ese uso.

Con $\nu/\alpha+2/D<1/4$, $T\ge (2+n)^D$, los dos costes $2n^2|r'-r|$ y $2n^2/B_s(r')^2$ tienden a cero. A cada $z,t$ determinista del rango se aplica (625) antes de la unión sobre la caja polinómica. Los dos signos de corrección de los premios se compensan en la expresión de $D(t)$, y $2A+2+CnT^{1/20}=o(B_j)$ por $a>3/4$, $\delta<1/8$ y $D$ grande. La contradicción con (711) ocurre en la intersección de dos conjuntos de más de tres cuartos de los índices. La elección de la potencia de fallo a pareja dada precede al aumento final de $D$ para sumar en las parejas.

En el §6.4, en el éxito de (PS4) y de las dos restricciones $4U,4V\le T^\delta$, todo ganador trasladado sigue siendo una fila próxima de una lectura individual. La subida que realiza sobre esa lectura se puede realizar sobre todas, luego $X_m=X$. Por traslación espacial,
$$
 \mathbb E\big[(D_0+r)\mathbf1_{\{X>z\}}\big]
    =\frac1{p_T}\sum_{m=0}^{p_T-1}
          \mathbb E\big[(D_m+r)\mathbf1_{\{X_m>z\}}\big].
$$
La sustitución de indicadores bajo la integral absoluta se paga por $\|V+|r|\|_4\|X_m-X\|_4$ veces la raíz de la probabilidad de fallo. La suma de los $D_m+r$ da $G_{p_T}-G+rp_T$ de media cero y módulo $\le U$. Se puede restar el indicador en el precio determinista centrado por las pendientes como en el texto y se llega al coste $C n\log T/\sqrt{p_T}$. El error de (745) integrado usa $8 V^2$ en el fallo y es igualmente de potencia. El resultado de §6.4 puede aplicarse directamente después del §8, sin la prueba geométrica de §§6.1–6.3.

## 8. El nuevo argumento de escaleras del §8

Con $a=\lceil z\rceil+2$, $b=\inf_{K'}B_T$, $L=\lfloor b\rfloor$, a $T$ grande tenemos $L\ge b/2$. El caso de $a/L$ superior al margen entre compactos se absorbe en la constante de (PS5) porque $m\ge1$. Considero sucesivamente cada signo y tomo $H_i^*=H_i\pm a i/L$, $r'=r\mp a/L$.

**Orden y medias.** La diferencia de las dos alturas a una actualización cae entre el menor y el mayor de los tres valores anteriores de la diferencia. Si era monótona se preserva esa monotonía. Por los conos el razonamiento vale en toda la recta. Las dos entradas tienen gradientes estacionarios en espacio de primer momento, y la evolución finita conserva esas medias por la identidad de corrientes de [007] §1. Así la distancia esperada por arista entre gradientes de la inclinada y la base es exactamente $a/L$. Aquí la inclinada no tiene por qué ser un equilibrio del precio $r'$.

**Número de orígenes.** En la inclinada los incrementos espaciales centrados a precio $r'$ son idénticos a los de la base centrados a precio $r$. En la prueba de (668) se mantienen por tanto las cotas en todos los órdenes para los máximos de $S_i$ y la independencia de la losa. La comparación con la fila $y-\lfloor c(r')T\rfloor$ usa (622) y el techo (656) a precio $r'$. Para una ventana de $1+\lfloor B_T(r')^2\rfloor$ destinos se usa el orden para el tubo de todos sus elegidos, el mismo origen de comparación para su piso uniforme por (625) y la malla de [092] §2. Se aplica (664) a las rutas de orígenes distintos pues no se encuentran. Así $\mathbb E K_{1+\lfloor B_T(r')^2\rfloor}\le C$, donde $K_l$ cuenta los orígenes mínimos distintos de los $l$ destinos.
Por estacionariedad espacial y orden de los orígenes, $\mathbb E K_l=1+(l-1)\mathbb P(I_0^*\ne I_1^*)$. El fallo de origen común por arista cuesta $\le C/b^2$.

**Variación de la discrepancia.** A fase fija la diferencia entre la escalera y la inclinada tiene oscilación inicial $\le a$. Por máximos con el mismo núcleo toda diferencia final queda en ese mismo intervalo de longitud $a$. En un tramo consecutivo de destinos con el mismo origen mínimo $i$ en la inclinada, para cada $k\le i$ se tiene $K_k(x)-K_i(x)$ no creciente en la posición terminal $x$ dentro del tramo. Incluso en inaccesibilidad, si $x<y$ y $K_k(y)$ es finito, se cruzan la ruta $k\to y$ y la de $i\to x$, obteniendo acceso y la desigualdad. Para $k\ge i$ es no decreciente. Maximizar después de sumar la diferencia de entradas correspondiente a cada $k$ da un máximo de dos ramas monótonas opuestas. La variación en el tramo cuesta $\le2a$ y entre dos tramos $\le a$.

En $M$ aristas la variación esperada para cada fase respecto de la inclinada es $\le 2a+3aMC/b^2$. La suma en las $L$ fases es estacionaria en las aristas, ya que trasladar una fila permuta las fases y sólo añade constantes a las alturas. Dividiendo por $M$ y agotando se obtiene
$$
 \mathbb E\max_U|\eta^U-\eta|
 \le \mathbb E|\eta^*-\eta|+
               \sum_U\mathbb E|\eta^U-\eta^*|
 \le a/L+C'La/b^2.
$$
El primer término se paga una sola vez por signo. La base y cada escalera tienen gradientes finales enteros. Basta Markov a umbral uno y la unión en signos y aristas para obtener el fallo $C m a/b$. Se agrega $C m/b^2$ por la base sin origen común.

**Del perfil a las filas.** En el éxito, si $i$ es el origen común y $l>i$ una fila a déficit $\le z$ en algún destino, se elige la escalera creciente con salto en $l$. La ganancia sobre el destino testigo supera la variación permitida desde toda fila $<l$ ya que $a>z$. Por igualdad de gradientes esa misma ganancia ocurre en el extremo izquierdo. Un ganador allí nace en $i'\ge l$. Al cruzar con las rutas de $i$ hacia todas las salidas se obtiene acceso de $i'$ a todas. El acceso de $l$ resulta cruzando su ruta testigo con las de $i'$ hacia los destinos menores y las de $i$ hacia los mayores. Con referencia en el extremo izquierdo, la diferencia de núcleos en $l$ queda entre la de $i$ y la de $i'$ por orden. La primera es la variación final de la base y la segunda es a lo sumo esa variación por optimalidad de $i'$ al extremo izquierdo y la igualdad de gradientes. Para $l<i$ se usa la escalera decreciente y el extremo derecho. Vale para todas las filas simultáneamente sin unión en orígenes. Se obtiene (PS5).

Como consecuencia, se puede tomar $z=T^\delta$, $0<\delta<1/4$, y $m\le 2 n^2$ con $T\ge(2+n)^D$, $D>2/(1/4-\delta)$. Hay una potencia positiva de fallo para (PS4). Para (745) basta $z$ logarítmico y la cola de $V$. El costo es uniforme en la pendiente interior con $b\ge c T^{1/4}$ obtenido por (624), sin curvatura exacta. Una vez demostrada (782) se puede escribir $b\asymp T^{1/3}$. El paso de característica adaptada a clásica es una consecuencia posterior.

## Adenda propia. Dos variantes de alcance

**Premios físicos reales.** La vía recomendada por [126] permite fijarse en parejas simples. Si se desean además (711) simultánea en las marcas de (PS1) y (763) para dos grupos de premios reales deterministas, se puede evitar el uso de extremos enteros en la elección de $s$.
Sean $\mathcal R$ los residuos módulo uno de cero y de todas las diferencias de dos premios **del mismo grupo**, tomados en ambos grupos. Son $O(n^4)$. En
$$
        \mathcal T=\mathcal R+\mathbb Z
$$
los huecos son de longitud a lo sumo uno. Cada extremo finito de $(P_l-P_k,Q_l-Q_k)$ pertenece a $\mathcal T$ por integralidad de las ganancias físicas. Para cualquier intervalo abierto no vacío con esos extremos, incluso infinitos, que cumpla las dos comparaciones de §2.1, hay un punto medio de un hueco de $\mathcal T$ contenido en el intervalo y a distancia $\le d+1$ de $\Delta$. Basta tomar un hueco interior adyacente al extremo más próximo si $\Delta$ no cae en el intervalo, y en otro caso el que lo contiene o uno de los dos adyacentes. Se ensayan las etiquetas
$$
 s=\lfloor\Delta\rfloor+m+t,\qquad |m|\le d+3,
$$
donde $t\in[0,1)$ recorre los residuos de los puntos medios. La lista sigue siendo polinómica y se fija antes de los relojes. El margen frente al otro sitio puede ser arbitrariamente pequeño, pero la prueba sólo usa que sea estricto. En (718) tampoco hace falta un tamaño mínimo de salto. Las comparaciones de cada extremo con los sitios no modificados conservan todo su margen.

Para llevarlo a (763) basta usar (744) a datos fijos reales y retirar el conjunto numerable de precios relativos no genéricos. El piso uno de longitud del intervalo de precios en [102] §5 puede fallar, pero no entra en la prueba sin [103]. El resto de los controles de §4 se conserva. Queda una comparación uniforme en datos deterministas sin invocar ninguna hipótesis diofántica ni de separación de residuos. Este agregado no implica la estimación de activación de [086] para grupos con residuos arbitrarios.

**Centrado corto sin segunda entrada.** Si para el texto se desea evitar incluso la mención directa a (604) en [102] §3, puede tomarse sólo el §8 del informe y tres líneas del §6.4. En (PS5) se usa $z=T^{1/8}$, $m\le2n^2$, de modo que el error es $\le C n^2 T^{-1/8}$. Para $p=\lfloor T^{1/8}\rfloor$ y las $p+1$ traslaciones, el máximo de módulos $U$ de las variaciones centradas iniciales sobre las filas con acceso tiene norma cuarta $\le C\sqrt p\log(2+T+n)$ por (559), conos y unión. Análogamente el máximo $V$ de los gradientes individuales tiene norma cuarta $\le C\log(2+T+n)$. Por las colas exponenciales, $4U,4V\le z$ salvo coste menor que toda potencia de $T^{-1}$ si $T\ge(2+n)^D$, $D$ grande. Cada fila ganadora en la entrada trasladada estaba a pérdida $\le 2U$ en el destino correspondiente, por lo que las ganancias de los traslados son constantes en todas las salidas fuera de la excepción de (PS5). La sustitución de indicador y el telescopado de §7 de este dictamen cuestan a lo sumo
$$
     C n(\log(2+T+n))\big(nT^{-1/16}+p^{-1/2}\big)
$$
y el término de (745) se acota por $C(\log(2+T+n))^2 nT^{-1/16}$ por Cauchy. Se obtiene (746) de la forma requerida. La comparación con una segunda entrada mediante (604) sigue siendo más breve si ya se dispone de ella en capítulos previos.

