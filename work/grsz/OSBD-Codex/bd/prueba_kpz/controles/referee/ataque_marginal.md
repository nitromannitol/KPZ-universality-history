# Revisión independiente de las franjas y las frecuencias de separación

15 de diciembre de 2026, Santiago de Chile. Versión examinada en `historial/articulo_20261215_1355/`. Las líneas citadas corresponden a los archivos de `sections/` de esa versión.

**Dictamen.** No encontré una implicación sin justificar en la cadena de §§21–29. En particular, las dos integraciones de §28 sí evitan pagar por todos los centros posibles, y la frecuencia de §29 se obtiene en la ley de la separación efectivamente elegida en equilibrio. El traslado a los pesos de §34 necesita un argumento adicional y tiene un costo que recalculo abajo. Recomiendo explicitar dos detalles de mesurabilidad y normalización. Ninguno requiere cambiar los enunciados.

Examiné en el artículo los insumos de §§1–3, 5, 7–8 y 10–20 que intervienen aquí y los usos posteriores de §§30–35. El dictamen se limita a las implicaciones examinadas. En particular, no certifica por separado todos los resultados de regularidad de la forma, de contactos, de acoplamiento ni de identificación del paisaje.

## Ley y alcance de los controles

En una franja determinista uso la restricción del proceso de Poisson de intensidad uno por columna y unidad de tiempo, independiente de la restricción complementaria. La ley inicial en los argumentos estacionarios es la de gradientes \(\nu^r\) de §3, con pasado independiente del futuro en cortes deterministas y altura anclada antes de las intervenciones. En los problemas con listas de entrada, basta que los relojes del intervalo conserven la ley ordinaria dadas las listas conjuntamente. El precio está en un compacto interior. Escribo \(c=c(r)\) para la velocidad y \(d>0\) para constantes positivas que pueden cambiar entre estimaciones. Los grupos, los premios terminales y las convenciones extremas se fijan antes de mirar los relojes. La uniformidad en esos datos da cotas para cada elección determinista, sin autorizar la selección retrospectiva de grupos.

Se optimiza con \(H\), con valor \(-\infty\) si falta acceso. Los momentos de §15 para \(H^+\) sólo se usan junto con la cota de acceso correspondiente. En todas las lecturas mantuve \(Z=P+r(j-i)-v(r)t\) en el sentido físico. Al leer hacia atrás se invierte la exploración, conservando el sitio de llegada físico de cada marca. Un salto de premio nulo necesita su marca. En §7 la regla adjunta usa la marca en la salida y §16 emplea justamente esa regla para las dos ofertas.

## 1. Qué se puede multiplicar en §§21–23

**Itinerarios.** La cota de sesgo de la línea de §17 procede de concatenar, hacia atrás, tramos de longitud \(s\) con destino determinado por los tramos futuros. La ley común de las ganancias y su independencia se siguen de traslación y de los intervalos de tiempo disjuntos. El término \(m^{1/2}\) domina \(m^\Theta\) porque \(\Theta<1/2\). En §21, líneas 11–37, el máximo sobre una ventana de diámetro \(\delta_0 R_s\) aumenta la media normalizada a lo sumo en \(O(\sqrt{\delta_0})\) por §13. Su parte negativa tiene segundo momento acotado por un destino fijo. La cola exponencial de la parte positiva viene de §18. Así se puede fijar un mismo parámetro pequeño de Laplace con esperanza menor que uno. La suma de máximos independientes se hace sobre **llegadas físicas** aun en las lecturas inversas.

Para \(k\) representantes distintos se usan sus sufijos desde el corte hacia las consultas. Si dos compartieran una marca, su coincidencia en la cara física posterior y la consistencia hacia la lista les darían el mismo sitio en el corte. Los certificados disjuntos de §2 permiten multiplicar las probabilidades de los eventos crecientes de itinerario con etiquetas fijas. Las prohibiciones y la selección de los ganadores se descartan antes de aplicar esta cota. Con \(m=\lceil\sqrt k\rceil\), el logaritmo del número de etiquetas por corte es \(O(k^{1/4+\Theta}\log(k+2))=o(k)\) cuando \(A,D=O(k^{1/4})\). El costo \(A m^\Theta=o(m)\) deja la cola \(\exp(-d k^{3/2})\). Para el conteo sin prohibiciones y listas arbitrarias, probar el máximo de la lista da la cota inferior simultánea de recompensa. En este paso sí se necesita la independencia de la lista. La cota con prohibiciones en §21, líneas 94–109, sólo cuenta representantes con las propiedades requeridas.

**Anticoncentración.** En §22 el pago de las dos caras puede depender conjuntamente de los dos sitios. Fijados esos sitios, debe permitirse cualquier conexión interior. Verifiqué las dos aplicaciones decisivas en §23, líneas 144–175, y §28, líneas 69–106. En la segunda, prohibir las franjas posteriores en el sufijo conserva la libertad de la conexión actual. En ambas, el valor de evitación y los dos pagos se calculan sin relojes de la franja. Un máximo exterior ausente se maneja por separado.

La escala más peligrosa es \(bB=1\). Con \(m=\lfloor a_0\zeta b^{-1/\Theta}\rfloor\), \(s=\zeta T/m\), se tiene \(s\ge d/a_0\) y \(B_s>bB\) tomando \(a_0\) pequeño. En las conexiones largas de duración \(u=\zeta T/\lfloor\sqrt m\rfloor\), \(u\gtrsim\sqrt m\). La razón \(wR/R_u\gtrsim m^{\theta-\nu}\) supera \(m^\epsilon\) para el \(\epsilon\) indicado. A la vez \(wR/(\lfloor\sqrt m\rfloor R_u)=o(1)\). El control simultáneo del núcleo de §19 y la cola de §18 permiten cubrir todas las parejas por celdas, con un número polinómico en \(m\). Completar con relojes exteriores independientes prueba la existencia de conexiones que usan sólo el interior. La probabilidad condicional de que falle esto o la cota de pasos moderados es a lo sumo \(C_p m^{-p}\) para cada \(p\).

Para una caja \(Q\), al fijar todo lo de fuera de \(Q\), si existe un relleno con testigo moderado, el evento de conexiones altas \(E_Q\) implica \(F=\{L>z\}\) mediante reemplazo del paso entero. Sigue siendo cierto si el paso original salía de \(Q\). Si el conjunto de testigos tiene probabilidad cero, la asociación de \(F,E_Q\) basta. El mínimo simultáneo de §17 y la cola de §18 dan \(p_Q\ge p_0>0\). El solapamiento acotado da

\[
\frac m2\big(\Pr(A\mid\mathrm{ext})-C_p m^{-p}\big)
\le C\sqrt{m(1+wR/R_s)}.
\]

Primero se fija el umbral de moderación \(J\), luego el radio de las cajas, después se reduce \(a_0\). El exponente resultante es \(\gamma=1/(2\Theta)-1>0\). En §28 se usa con \(\rho,\zeta\) ya fijos, eligiendo \(w_0\) suficientemente grande para que \(b=2^{-w}\) entre en el rango cada vez que \(2^{-w} B_j\ge1\).

**Representante.** En §23, líneas 55–116, la fórmula de Mecke iterada se integra sobre tiempos ordenados, sin factor adicional. Cada óptimo usa todas las permanencias disponibles en su sitio. Su trayectoria y la configuración fijan una única lista completa de usos. Con la tupla insertada, borrar otras marcas conserva su factibilidad, valor y prioridad extrema. De ahí que \(G_\pi\) sea decreciente. Para un rival derecho, en \(G_\pi\) las consultas menores mantienen sus óptimos en la restricción a la izquierda de \(\pi\), incluyendo las dos caras de cada salto. El test \(H_\pi\) de ser el primero del grupo puede evaluarse en esa restricción y sólo se usa multiplicado por \(\mathbf1_{G_\pi}\). El rival estricto no comparte marcas con la tupla, y su existencia es creciente en el sector opuesto. Por asociación condicional,

\[
\mathbb E[\mathbf1_{H_\pi G_\pi R_\pi}\mid\mathcal D]
\le \mathbf1_{H_\pi}\Pr(G_\pi\mid\mathcal D)\Pr_{\rm fresco}(R_\pi).
\]

En el último factor se completa el sector sin la tupla, con ventanas de llegada deterministas dadas por \(\pi\). El costo de reintegrar es el número esperado de representantes. El caso izquierdo invierte el orden de las consultas. Luego la lista de posibles \(p_z\) se recalcula prohibiendo toda la franja y se conserva sólo el sufijo calificado. Se obtiene una lista exterior de esperanza acotada. El módulo simultáneo de §19 controla los valores variando la consulta incluso con premios desiguales, por maximización de funciones con el mismo módulo. Se usa para la inclusión de eventos y se descarta antes de condicionar. La elección sucesiva de tubo, distancia de separación, malla, \(b\), radio de consulta y duración respeta el orden de los límites.

## 2. Frecuencias con pasado estacionario y futuro común

En §24, líneas 27–98, comparé de nuevo las dos líneas de cada signo a edades \(s_k,2s_k\) y la línea de edad \(s_k\) con el equilibrio. La cota de §8 para un corte determinista, con \(h=1/B_{s_k}\) y horizonte \(2s_k\), da desviación de norma \(p\) a lo sumo

\[
C_p\big(h^{-2}+2s_k U(z,h)\big)
\le C'_p s_k\mu (b2^k)^{-\alpha\theta}.
\]

La separación de las posiciones de referencia es al menos \(d s_k\mu 2^{-\lambda k}-L\), positiva de ese orden para \(b\) grande. Se gana cualquier potencia de \(b2^k\) porque \(\lambda<\alpha\theta\). El precio mayor da el incremento menor de altura de izquierda a derecha, por intercambio al cruzar. Si pasan las comparaciones entre líneas, las cotas inferiores crecen y las superiores decrecen. Borel–Cantelli garantiza las comparaciones con el equilibrio para todo \(k\) suficientemente grande, casi seguramente. Por eso los eventos \(G_k\) usados para contar fallas sólo necesitan las líneas de edades deterministas y la oscilación inicial. La afirmación no presupone independencia de dos perfiles estacionarios.

Para las fallas espaciales se asigna a cada testigo un intervalo de índices \([j,j+h]\). Los intervalos disjuntos usan tiempos disjuntos en el pasado de un centro fijo, y el costo reunido a \(j,h\) fijos es \(\le C_p2^{-p(h+1)}\) para todo orden. La extracción por mayor longitud conserva al menos un tercio de la cardinalidad cubierta. La suma ponderada de §24, líneas 221–230, alcanza cualquier potencia requerida antes de unir los centros. Para los segmentos se usan en cambio las variables \(V_k\) medibles en bandas temporales disjuntas construidas en §18. El nivel cero reúne el intervalo central y sus dos primeras alas. Los costos logarítmicos de las excepciones tienen todos los momentos exponenciales a parámetro fijo aumentando el umbral.

En §27 se requieren cinco familias de pruebas. La siguiente distinción permite usar la estimación por clases de residuos de §24.

| Prueba | Información fijada para el ensayo | Motivo del control |
|---|---|---|
| Puentes de \(0.4\)–\(0.65\) a \(0.9\) | Ventanas deterministas | Módulo y acceso simultáneos de §19 |
| Rivales en \(0.47\)–\(0.54\) | Pasado hasta \(0.2\) | Lista de equilibrio recortada y reanclada, todas las consultas |
| Coincidencia de prefijos | Pasado hasta \(0.2\) | Dos copias de la misma lista, cortes \(t_-\) y \(0.3\) |
| Coincidencia de sufijos | Relojes desde \(0.9\) | Parejas \((P^2,P^1)\), \((P^2,P^2)\) recortadas juntas, cortes \(t_+\) y \(0.8\) |
| Condiciones de reemplazo | Bandas espaciales y ventanas de tiempo prefijadas | La probabilidad exterior de §26 se calcula dentro de la misma ventana temporal |

La coincidencia de sufijos se estima en filtración inversa. Los ensayos no condicionan adicionalmente por \(Y\), por la separación, por la cota de déficit o por el éxito de otro ensayo. Para \(2^{l_0}>0.9/0.2\), dentro de cada clase módulo \(l_0\) el costo de \(m\) fallas prescritas es \(\le p^m\) en la dirección correspondiente. La unión entre familias basta. El umbral para el test de rivales se fija antes del número de ventanas. Luego se fija \(\omega\), se elige \(\rho\) uniformemente en los cortes con márgenes y se reduce \(\zeta\) con el número de franjas ya acotado. La probabilidad mínima \(p_*>0\) por reemplazo puede ser muy pequeño y queda fijo antes de los pesos de §28.

## 3. Ganancias locales y costo de condicionar

En §25 las probabilidades \(p(h),q_4(h)\) se toman bajo la ley ordinaria. La cota inferior de \(p(h)\) usa \(k'\asymp(1+h)^{1/(1-\Theta)}k\) avances deterministas, con la probabilidad de §17 por avance. La constante en el exponente es independiente del extremo superior del compacto de niveles si primero se fija ese compacto y luego se reduce \(\delta\). Las excursiones de diámetro \(\gtrsim a_*\) cuestan \(\exp(-d a_* k^2)\) y \(a_* k\to\infty\). Por traslaciones enteras de un número acotado de intervalos de la cara inicial se obtiene \(q_4(h)\le C_0p(h)\) sin multiplicar por el número \(M\) de tiempos. La recurrencia en \(-\log p(h_j)\) forzaría crecimiento exponencial en \(j\) frente a la cota polinómica si fallara la desigualdad de costo doble en todos los niveles. Esa elección del nivel de encuentro es determinista.

El primer cruce observado de \(h\) en la malla es un recurso para probar existencia. Tras eliminar sobrepasos grandes, excursiones, testigos exteriores a \(K_1\) y, cuando corresponde, dos certificados disjuntos por BK, queda un índice **determinista** \(j_*\) con probabilidad de éxito de prefijo al menos \(p(h)/(2M)\). Un testigo de diámetro menor que \(a_*/4\) que sale de \(K_2\) evita \(K_1\), así que su costo se multiplica por \(p(h)\). El evento conservado ya no exige el cruce original en \(K_1\). La conexión en el resto usa relojes independientes con probabilidad al menos \(1/2\).

| Uso de la ley condicionada por \(E\) | Factor suficiente |
|---|---|
| Falla decreciente o evento tras refrescar todos los \(K_2\) | \((4C_0M)^a\), con \(a=1,2\) centros, por el recubrimiento creciente de §25 |
| Exceso en el resto dentro del \(K_4\) de un centro | \(2\), por independencia del prefijo y de los demás centros |
| Excursión que toca un \(K_2\) pero no es activa | \(e^{Ck}\), absorbido por \(e^{-d a_* k^2}\) |

En §26 la conexión hacia cada salida en \(K^+\) tiene falla decreciente. El resto de las condiciones se obtiene con las cotas precedentes o con la ley ordinaria para la muestra original. Como \(E\) vive dentro de \(K\), Markov sobre su exterior da éxito condicional al menos \(\Pr(E)/2\) salvo probabilidad \(C_p\sigma^p\). El control del perfil nuevo por contracción usa \(H+14C\) para el mismo perfil original y propaga aparte la diferencia acumulada de entradas. En la segunda construcción, los dos intervalos cortos están separados por un tramo con test local independiente. Para alcanzar \(H_i-1\) hay que activar ambos, lo que fuerza en el primero al menos \(h_i^0-2\). Las decisiones del primer intervalo se pueden fijar antes de especificar \(H_i\). La clasificación de un camino que sale y vuelve paga al menos \(D-2a_*\) de diámetro fuera de sus partes activas. Esto también cubre el cambio de centro.

## 4. Dos integraciones para la separación real

Fijé edad discretizada, índices, pesos, demoras y una lista de franjas por sus etiquetas **absolutas**. La edad es una condición de \(\mathcal E\), sin cambiar la medida de partida. La monotonía de \(D\) se obtiene siguiendo \(Y\) hasta un corte posterior. Un incremento estricto excluye cualquier encuentro posterior de una continuación óptima anterior con \(Y\). De otro modo sustituir hasta ese encuentro por \(Y\) probaría el orden inverso de costos. El orden de las continuaciones implica que cada sufijo seleccionado evita todas las franjas posteriores.

1. Para \(A_j\) de §28, líneas 80–103, el valor de evitación usa el perfil original a \(t_-(j)\), evita \(K_j\) y prohíbe todas las franjas posteriores. La oferta para cruzar permite cualquier conexión interna y conserva esas prohibiciones en el sufijo. El testigo sigue \(Y\) hasta \(t_+(j)\) y luego \(W(t_+(j))\). El término \(1+D_j\le2^{-w_j}B_j\) asegura el umbral estricto aun con costos reales. Para \(i<j\), \(A_i\) es medible fuera de \(K_j\). Se integra del mayor al menor reteniendo la proyección \(\widehat{\mathcal E}=\{\Pr(\mathcal E\mid\mathcal O)>0\}\), medible fuera de todas las franjas. El costo es \(\Pr(\widehat{\mathcal E})\prod_j C_0 2^{-\gamma w_j}\).
2. Dados los mismos exteriores, tomo dos rellenos independientes. Sobre \(\mathcal E\) en el primero, la probabilidad de reemplazos satisfactorios en el segundo es al menos \(p_*^k\) por disjunción de las ventanas temporales. Las entradas cambian a lo sumo en \(B_j\) porque se eligió \(H_0\) con \((H+14C)C'\sum_{a\ge1}2^{-\theta H_0 a}\le1\). El destino auxiliar a la derecha de la siguiente franja se ubica en su corte inicial sin marcas. La estabilidad de prefijos lo vincula con el \(Y\) original hasta pasado \(0.9\) del índice actual. La de sufijos conserva la continuación al primer grupo con las prohibiciones. Las dos optimizaciones nuevas tienen así las ofertas exigidas por §26 y comparten una marca. Desde \(\tau_j\) la primera está estrictamente a la izquierda de \(Y\) y la segunda débilmente a la derecha hasta el destino auxiliar, por orden desde el mismo sitio de salida.
3. El último encuentro observable \(s'\) satisface \(0\le s'-t_-(j)\le 2^{l_j}S_j\). Las etiquetas posibles suman a lo sumo \(402(2+2^{l_j}/\omega)\) por etapa. Para \(e=\Pr(\mathcal E\mid\mathcal O)\) y \(q'\) la probabilidad condicional de recuperar esa lista con el segundo relleno, la independencia condicional da \(e q'\ge e p_*^k\). Sólo se divide donde \(e>0\). Al integrar cada \(q'\) respecto de su propio exterior se vuelve a la misma ley ordinaria y al mismo algoritmo, cuya entrada ignora centro y separación originales. Por eso \(\sum \Pr(\widehat{\mathcal E})\le p_*^{-k}\prod_j C_2 2^{l_j}\).

En los grupos de costo constante, tras el último regular elegible quedan sólo índices irregulares. El cierre artificial en \(h+1\) agrega como máximo cinco unidades. Así \(\sum(l_j-1)\le\epsilon N+5\). Borrar \(l_j>\gamma w_j/4\) cuesta a lo sumo \(8(\epsilon N+5)/\gamma\) en peso. Elegir la clase más pesada módulo \(H_0\) en el orden de los grupos restantes da ambas separaciones de índices. Queda peso \(\ge\theta\eta N/(2H_0)\). El costo por índice es ahora \(C'_3 2^{-3\gamma w_j/4}\). Se reserva \(\gamma/4\) por unidad de peso para una potencia de \(n\). El resto es sumable aun con \(O(w_j)\) posibles demoras por peso tomando \(w_*\) al final. Esta cuenta acepta aumentos estrictos arbitrariamente pequeños.

## 5. Del centro efectivo a los exteriores y a los pesos

En §29, líneas 143–188, para cada centro entero prefijado hay a lo sumo cuatro celdas candidatas por índice para desplazamientos de tamaño \(A(\log n)^A\). La diferencia de ejes controlada por \(O(n^{-1/12})\) en unidades transversales se absorbe también para duraciones cortas. Para \(k\) fijo, todas las probabilidades condicionadas de la prueba de \(V_k\) se calculan integrando sólo la parte interior de sus bandas de tiempo. Son funciones de los relojes en esas mismas bandas. El máximo en las celdas e índices que usan \(k\) mantiene esa propiedad. La independencia es entre bandas de \(k\) para un centro prefijado. La cota de Markov con \(g=j+2-k\) da \(C_p p_c^{-1}L_*^{-p}2^{-g(p\theta/16-1)}\). Se puede tomar el momento exponencial necesario antes de unir los centros, con umbral independiente de \(W\).

El puente de la cara \(2\) a la \(3\) se exige para todos los pares del compacto. Para cada grupo da una pérdida acotada y por tanto confina los continuadores óptimos. La maximización en ese compacto mayor preserva el módulo del núcleo. En las posiciones de \(X,Y\) la diferencia de preferencias entre grupos es la suma de las dos pérdidas de intercambio dividida por \(B\). Como \(t_2\ge u+S\), basta la cota de una dirección de §28. Primero se usa el módulo a tolerancia \(\delta/8\) para obtener distancia positiva. Después se fija \(d\), se afina el módulo y se elige una pareja de malla con datos exclusivamente exteriores. El salto artificial de §29, líneas 271–305, cuesta en unidades normalizadas \(O((\log n)^4/B)=o(1)\). La unión sobre el cono ampliado usa a lo sumo \((4R_0+1)(m+1)\) opciones extra para una lista de longitud \(m\). Para el gradiente previo a una marca sirve Mecke a intensidad uno. La cota sobre el posterior usa la actualización local.

**Cambio de ley en §34.** La ley de §29 es la ordinaria antes de borrar la marca separadora. Para \(\mathsf P\), la inserción de §33 conserva todos los exteriores de las celdas del par y Mecke cuenta una única separación. Para la parte buena del peso adicional de respuesta, los premios físicos son enteros por §32, líneas 132–140. Esto permite el \(D_*\) de §34. La intervención de cuatro columnas durante \(L\) fija la diferencia a ese entero con costo a lo sumo \(e^{C_9L}\) en la comparación de masas. Se refresca para cada par fijo antes de integrar. La falla de frecuencia sobrevive y el nuevo punto separador difiere en tiempo a lo sumo en \(L\le\log n\). Aplicando §29 con \(A=2\) y sumando en el orden indicado, obtengo

\[
\mathsf M_g(\mathcal B)-\mathsf P(\mathcal B)
\le C L^2 e^{C_9L}\,\mathbb E\!\left[
\mathbf1_{\{\text{falla de §29}\}}
\int_{\mathcal V}\mathbf1_{\{i_*=k,\ u_{\rm sep}\in[u-L,u]\}}\,du
\right]
\le C L^3 e^{C_9L}n^{-\kappa_F}.
\]

La integral incluye la suma en \(k\). La unicidad da el factor \(L\) sin pagar el volumen de las celdas. Para el resto se paga una vez \(Ce^{-dL}\) según la estimación de §33. Con \(L=\epsilon\log n\) y la elección de §35, líneas 314–321, queda una potencia negativa de \(n\). Este uso exige la simultaneidad de §29 para puntos próximos, porque un desplazamiento diminuto puede cambiar la etiqueta de la celda.

## 6. Pruebas de refutación finita

Hice enumeración exhaustiva sin archivos auxiliares. Usé tres sitios \(0,1,2\), seis tiempos ordenados, una opción por tiempo entre silencio o una marca en uno de los sitios, y fronteras cerradas. En cada palabra enumeré las trayectorias desde los tres sitios por recursión. En un sitio marcado se toma la permanencia, pues omitirla es estrictamente peor con los mismos sitios. En un vecino se bifurca entre esperar y saltar a la marca. Guardé la sucesión de posiciones, el conjunto de marcas usadas y el premio. Tomé \(r=0\). Para comparar trayectorias con un extremo fijo se puede absorber el término de precio en la otra lista.

* En las \(4^6=4096\) palabras, con las 26 listas no vacías en \(\{-\infty,0,1\}^3\), ambas direcciones y ambas convenciones, verifiqué que los extremos lexicográficos eran extremos punto a punto, el orden y la consistencia en 425984 familias. Entre 1189960 elecciones accesibles, las 2606796 eliminaciones de una marca no usada conservaron la trayectoria elegida. Borrando el sector opuesto y reteniendo la tupla, comprobé la identidad del indicador de representante en 4759840 pruebas, para los dos lados y cortes 2 y 4.
* Para las ocho entradas en \(\{0,1\}^3\), usé los tres pares de grupos unitarios ordenados y los dos pares con un grupo doble adyacente y uno unitario, variando la diferencia de premios del grupo doble en \(\{-1,0,1\}\). En 589824 pares de elecciones extremas verifiqué monotonía de \(D\), orden de las continuaciones y exclusión de encuentro tras un aumento estricto, con 635253 aumentos entre cortes sucesivos.

**Falla de una relajación.** Con entrada \((0,1,0)\), marcas sólo en la columna 0 en tiempos 4 y 6, destinos 0 y 1 con premios cero y convención superior, \(X\) salta de 1 a 0 en 4 y cobra en 6. \(Y\) permanece en 1. Se obtiene \(D(4)=D(5)=1\) en la cara posterior y \(W(4)\) todavía está en 1 al tiempo 5. La desigualdad débil no sirve para el último encuentro de §28. La prueba exige correctamente una estricta.

**Sesgo por selección.** Con \(m\) ensayos Bernoulli independientes de parámetro \(p\), si se elige el primer éxito, el evento de que se elija \(j\) tiene proyección positiva sobre el exterior de \(j\) precisamente cuando todos los anteriores fallaron. La suma de probabilidades de esas proyecciones es \((1-(1-p)^m)/p\). La probabilidad de éxito dada la elección es uno. Este cálculo descarta una aplicación directa de la anticoncentración condicionando por el selector. La segunda integración de §28 proporciona el control adicional que hace falta.

Estas comprobaciones detectan errores discretos y ponen a prueba las hipótesis de los argumentos. Las cotas uniformes en la duración proceden de las estimaciones analíticas anteriores.

## Precisiones sugeridas

1. En §23, líneas 74–99, haría explícita la definición de \(H_\pi\) fuera de \(G_\pi\). Basta probar la ausencia de consultas menores en el grupo en el problema restringido a las dos caras de \(\pi\), con la tupla impuesta. Sólo su intersección con \(G_\pi\) debe coincidir con el suceso de representación. Los tests en volumen finito son comparaciones de listas y desigualdades afines en los tiempos. La exhaustión por conos y el argumento del apéndice de mesurabilidad permiten elegir versiones medibles incluso al integrar las probabilidades de las decisiones de §25.
2. En §28, líneas 236–244, conviene recordar que para cada lista el estado temprano queda anclado en el mismo sitio y tiempo deterministas, y que la medida del exterior al integrar \(q'\) es la marginal ordinaria de esa lista. Esto hace visible la razón por la cual las probabilidades recuperadas se pueden sumar en un solo espacio. La especificación de §28, líneas 29–38 y 218–222, ya da lo necesario.
