# Revisión independiente de los segmentos, el registro y las geodésicas

**Fecha local** 2026-12-15 11:07:21 -0300 (America/Santiago)

**Dictamen.** No encontré una brecha matemática sustantiva en las secciones 18–20 para la versión identificada al final. En particular, `lem:penrecord` permite acoplar la sucesión que converge en ley sin una extracción ulterior para controlar los tramos cortos. La conclusión sobre caminos contempla consultas y elecciones de caminos dependientes de los relojes, incluso después de elegir el acoplamiento. Es esencial que los precios, las unidades y los ejes de las estimaciones sean deterministas, con las cotas de comparabilidad prescritas, y que el par límite tenga duración positiva.

Revisé a ciegas las pruebas de esas tres secciones y las hipótesis de los insumos enumerados abajo. No certifico aquí las demostraciones internas de las secciones 1–17, la identificación de la ley límite ni una unicidad de geodésicas. El trabajo se refiere a BD bilateral en la ley ordinaria de relojes de Poisson independientes de tasa uno. Las constantes son uniformes en un compacto interior de precios fijado de antemano. En los enunciados casi seguros la simultaneidad corresponde a un solo acoplamiento de una sucesión determinista dada.

## 1. Insumos y convenciones comprobados

- En §1, `sub:lists`, `eq:cone`, `eq:composition` y `eq:monge`, se puede esperar ignorando marcas, el uso de un salto vale cero y el de una permanencia vale uno. En el intervalo físico \((a,b]\) el corte postmarca adjudica la marca al tramo que termina. La finitud por conos vale a la vez para sitios enteros y ventanas acotadas, por extensión a tiempos enteros. El radio marginal de acceso en cada sentido tiene ley Poisson de parámetro igual a la duración. Ninguna aplicación que revisé exige independencia entre los dos radios.
- En §2, `lem:bk` permite repetir eventos crecientes en volumen finito. El testigo tiene que realizar el evento con el subconjunto de marcas por sí solo. La repetición de un sitio no implica la repetición de una marca.
- En §9, `prop:facets` y el párrafo que sigue dan el margen uniforme \(|c(r)|\le 1-\epsilon\) en compactos interiores. En §14, `eq:units`, `eq:timeratio` y `eq:quarter` permiten tomar \(\theta=\min(1/4,1/(2+\kappa))\) y \(\Theta=1/(2+\alpha)<1/2\). Se obtiene \(R_S=B_S^2\ge dS^{1/2}\) y \(R_S=o(S)\). Extender por uno por debajo del umbral sólo cambia constantes.
- En §15, `eq:seed` da momentos e incrementos en la ventana característica para el observable con piso aplicado **antes** del término lineal. En cambio `eq:farcell` es una cota superior para el núcleo sin piso en celdas arbitrarias. La interpolación y el encadenamiento en §16, `sub:fixedcompact`, son de dos coordenadas a tiempo fijo. En §17, `eq:predict` incluye explícitamente la semilla con información inicial trivial en esa ventana. No se usa una varianza condicional a los puntos elegidos adaptativamente.

## 2. Piezas, excursiones y testigos en §18

**Piezas deterministas.** En `sub:segmentpiece` (líneas 64–84), desplazar el origen de ambas familias de celdas y reemplazar \(cu\) por su entero más próximo cubre cada par por un número acotado de pares de `eq:farcell`. Las diferencias de índices cambian en \(O(1)\). Con un extremo libre, reservar una fracción del descuento da una suma de colas acotada por \(C_p\sum_{n\in\mathbb Z}(1+l+|n|)^{-p}\), con \(p\) arbitrariamente grande. Para el camino de conexión todos los intentos con avance \(\lfloor cu\rfloor\) caben, tras traslación entera, en una caja fija de la semilla. En acceso se puede retirar el piso. En fracaso el camino vertical tiene pérdida a lo sumo \(C(1+u)\) en un evento de probabilidad exponencialmente pequeña, incluida la unión sobre los sitios de una celda. Para \(u\) acotado basta el cono y la espera.

**Ambas caras de un salto.** En `prop:segment` (líneas 88–140), casi seguramente las fronteras deterministas de la bisección carecen de marcas. En una hoja de longitud entre uno y dos, la extensión por espera permite incluir una pieza reducida a una marca, con sus dos caras, sin costo de orden creciente. Para el signo superior hay que cortar en los dos extremos de la trayectoria transversal, que pueden ocurrir a un mismo tiempo en caras distintas. Se ordenan primero por tiempo y luego por cara. El salto queda en una sola pieza y \(D_*\ge D\). Para la conexión elegida el desplazamiento neto por pieza sí puede omitir una excursión. La prueba recupera el diámetro entero mediante \(2(-U)+(U+k\Delta^{-\theta}D)\), operación válida sobre ese mismo camino.

**Suma de escalas.** La variable \(W\) puede construirse sólo con las piezas deterministas y una constante para las hojas. La suma sobre niveles y celdas converge para \(p>\max(16/\theta,1/\xi)\) y de ahí se obtienen los órdenes menores. En unidades globales el descuento de desplazamiento tiene factor \((B_u/B)(R/R_u)=B/B_u\). El costo tiene exponente \(\theta(1-2\xi)-\theta/16>5\theta/6\). Al absorber la potencia \(D_*^\xi\) queda el exponente \((5\theta/6+\theta\xi)/(1-\xi)>3\theta/4\). La pérdida de constantes cuando \(1<\Delta\le2\) es acotada. Es válida la referencia a cualquiera de los extremos, también para una conexión construida hacia atrás.

**Pruebas adaptativas.** En `cor:segmentexp` (líneas 144–192) intenté romper la factorización haciendo volver a la trayectoria al mismo reloj y cortándola en la primera superación de un nivel. El puntaje es subaditivo al dividir el camino, porque las dos piezas comparten la posición de corte. Entre usos varía continuamente y la subida en un uso está acotada por \((1+|r|)/B+k'/R\). Si se llega al umbral en la cara izquierda se puede cortar allí. Si se llega al usar la marca, se conserva en la pieza explorada y se reinicia del otro lado. La exploración inversa usa sufijos con las recompensas físicas originales.

Después de fijar la **lista de celdas**, los eventos para aplicar `lem:bk` sólo exigen existencia de un tramo con aquel puntaje. No imponen primer cruce, horario de corte, ni elección de óptimo. Las marcas usadas por cada tramo, incluidos los saltos de premio cero, bastan por sí solas. Se permiten tiempos arbitrarios y por ello eliminar una marca ignorada en un corte no invalida el testigo. En cada caja la existencia se reduce a listas finitas y desigualdades en los tiempos, considerando por separado las posiciones extremas. Se agota el espacio antes de sumar las listas de celdas. Anclar en la celda fijada da sumas por fila y por columna de a lo sumo \(1/2\) al nivel alto elegido, y por tanto \(2^{-m}\) para \(m\) tramos. No se condiciona el futuro en un tiempo elegido con conocimiento de todo el ambiente. Esta cola exponencial tampoco es necesaria para `lem:penrecord`.

## 3. Uniformidad de las cuatro coordenadas en §19

En `sub:fourmodulus` (líneas 51–113), el margen de velocidad interior permite elegir una grilla temporal de paso fijo pequeño respecto de la separación mínima \(b\). Esperar en los extremos deja una velocidad estrictamente interior entre los tiempos de grilla. Hay \(O(S)\) sitios por extremo en la caja ampliada. La unión polinómica por pares y la cola Poisson prueban acceso simultáneo aun si la consulta incluye una marca limítrofe.

Para cada par de tiempos separado por \(b/2\), la duración física es comparable a \(S\), de modo que todo el conjunto espacial ampliado se ubica tras traslación en una ventana fija de `eq:seed`. Se puede encadenar en la interpolación espacial del retículo físico y ampliar cada cuadrado de radio \(h=\rho^{\theta/2}\) por unas pocas mallas para leer sitios redondeados. En efecto \(1/R_S\le C\rho^{1/2}=o(h)\). En cada cuadrado el encadenamiento cuesta \(C_m\sqrt h\) por la suma de \(2^{j(2/m-1/2)}\), \(m>4\). La unión de \(O(h^{-2})\) cuadrados y \(O(\rho^{-2})\) pares temporales, con Markov al nivel \(\rho^{\theta/8}\), da exactamente \(C_m\rho^{m\theta/8-\theta-2}\).

Las conexiones cortas desde los extremos externos tienen \(\Delta\le4\rho\) y el suceso común impone \(V\le\rho^{-\theta/8}\). Resultan la pérdida \(C\rho^{5\theta/8}\) y, por ambos signos, el desplazamiento \(C\rho^{13\theta/8}\). Ya se puede usar el núcleo central en la caja ampliada para acotar por debajo el valor total. En el camino óptimo, sustraer la cota del complemento desde el extremo opuesto deja una cota inferior \(-C\rho^{-\theta/8}\) para cada tramo corto. Su desplazamiento entonces es \(O(\rho^{7\theta/8})\). La distancia de comparación de los extremos interiores es menor que \(h\), pues \(7\theta/8>\theta/2\). Este orden de las operaciones evita presuponer el confinamiento que se quiere demostrar.

En `thm:four` (líneas 117–149), sobre una ampliación del compacto las esquinas de la malla de interpolación tienen duración positiva para \(S\) grande. La media convexa de sus valores se compara con el dato crudo mediante `eq:fourmodulus` a \(2/S\). El último radio diádico en \([1/S,2/S)\) controla las diferencias vecinas y por tanto las pendientes coordenada por coordenada, aun cruzando varias caras. Esto da el módulo debajo de la malla. Sobre la excepción a \(1/S\), el cono tras extender por espera da un costo polinómico para el **observable con piso**, suficiente por Cauchy–Schwarz. Un núcleo crudo con valor \(-\infty\) no tendría ese momento. La varianza de la semilla se transfiere por integrabilidad uniforme y comparabilidad de unidades. La independencia de restricciones se deduce de las evaluaciones crudas en intervalos deterministas y después de familias densas. Los interpolantes de intervalos contiguos podrían usar relojes comunes y no se les atribuye independencia.

## 4. Registro transversal y ley conjunta en §20

**Medibilidad.** En `eq:penrecord` (líneas 13–27) se pueden aproximar ambos tiempos desde la derecha, manteniendo cada sitio mediante una perturbación espacial racional hacia el interior de su celda de redondeo. En una ventana ampliada el cono deja sólo finitas marcas relevantes para ese par de sitios. Las lecturas constantes de los núcleos físicos cercanos conservan también una eventual inaccesibilidad. La corrección temporal converge. La apertura de las cajas de error en `sub:coupling` permite la misma enumeración racional para sus supremos, incluidos los infinitos.

**Descuento y truncaciones.** En `eq:penrecordbound` (líneas 35–50), aplicar `eq:segment` en la franja de longitud \(2mS\) con el eje físico \(i-ct\) da, al cambiar de unidades, un múltiplo positivo de \(\Delta^{-\theta}|x-y|\). Se escoge \(2k_m\) por debajo de ese múltiplo, uniformemente en la sucesión. La pérdida de redondeo dividida por la potencia de la derecha es a lo sumo
\[
 C_m R_S^{-1}\Delta^{-7\theta/4}
 \le C'_m S^{7\theta/4-1/2}\le C'_m.
\]
Usar los dos extremos da el peso en \(w=\min(|x|,|y|)\). Para el límite, el máximo de las razones positivas sobre cualquier lista racional finita hereda los momentos por convergencia de esas evaluaciones y truncación. La sucesión creciente de máximos y la continuidad agotan el dominio de duración positiva. No hace falta acoplar \(V_{S,m}\).

Intenté mantener positivo un aporte que escapara de todo compacto. La cota de la razón del registro es \(V_{S,m}\Delta^{\theta/4}(1+w)^{-\xi}\). Esto excluye en probabilidad las duraciones menores que \(\eta\) al tomar primero el límite superior en \(S\), y también ambos extremos lejanos. Si \(w\le N\) y el otro extremo supera \(2N\) en módulo, el descuento reservado obliga a
\[
 V_{S,m}\ge k_m N(2m+1)^{-7\theta/4}(1+N)^{-\xi}
\]
para un numerador positivo. El umbral diverge. Las tres exclusiones valen asimismo para el límite. En la región restante la clausura compacta está separada de la diagonal temporal. El supremo del interpolante continuo en esa región coincide con el de la clausura, y la diferencia respecto del supremo crudo se controla por el error uniforme en la clausura. No se requiere continuidad del núcleo crudo en la frontera. Los coeficientes con \(1/S\) convergen allí uniformemente. Esto prueba la convergencia conjunta finita en `lem:penrecord` (líneas 29–65). La estrechez en el producto numerable se obtiene distribuyendo errores sumables entre las coordenadas.

**Acoplamiento completo.** En `sub:coupling` (líneas 67–105), los errores tienden a cero en probabilidad en la semirrecta compactificada y se adjuntan al registro sin alterar su límite. Las bolas asignadas por orden y refinadas sólo requieren sustracciones e intersecciones finitas para cada celda particular, por lo que las fronteras siguen siendo nulas para la ley límite. A nivel fijo, las masas de la celda elegida y de sus finitos hermanos anteriores convergen. El uniforme evita todos los extremos de intervalos de todas las leyes casi seguramente. La coincidencia eventual a ese nivel sigue por inducción. El representante límite puede estar en la clausura de la celda, lo cual conserva la cota de diámetro. La mezcla de las leyes originales restringidas a preimágenes de celdas de masa positiva conserva la ley entera de cada experimento, incluidos sus relojes. No exige independencia entre experimentos distintos.

Se obtiene un solo suceso con convergencia de todos los registros. Para cada compacto existe una caja abierta de la familia que lo contiene, y desde un índice dependiente de la caja hay acceso y convergencia uniforme. No hay un índice universal para todo el dominio. El control incluye cajas y consultas escogidas después de conocer el ambiente. De la mera estrechez de las constantes de §18 no se habría podido deducir su acotación a lo largo de la sucesión acoplada.

## 5. Casi óptimos, recuperación de curvas y orden

En `thm:geodesiccompact` (líneas 123–197), sea \(K\) un compacto de pares separados y tómese \(m\) con margen temporal. En el suceso común, un camino con déficit normalizado a lo sumo uno tiene recompensa corregida al menos \(-C_K\). En un corte interior con posición \(z\), el prefijo y el sufijo son admisibles para sus respectivos núcleos crudos. Cada uno tiene un extremo exterior acotado. Como \(\Delta\le2m+1\), `eq:penrecord` acota cada recompensa por \(C_K-k|z|\) con \(k>0\). La suma da confinamiento. Sustraer del total las cotas superiores del prefijo y del sufijo que rodean un tramo arbitrario da una cota inferior uniforme para ese tramo. Si una pieza exterior es vacía su valor es cero. Aplicar el registro al tramo confinado da `eq:pathmodulus`.

Comprobé en particular el peligro de una marca elegida adaptativamente en un corte. El sitio postmarca reproduce exactamente el índice entero bajo el redondeo y la marca se adjudica a la pieza izquierda. Para obtener la posición premarca se toma el límite temporal por la izquierda. Una cara inicial anterior o una cara final anterior también pueden leerse mediante aproximaciones de los tiempos desde el lado adecuado, conservando los sitios y dentro de una caja ampliada. En duración cero el registro no se evalúa directamente. Un salto tiene tamaño a lo sumo \(1/L_S^*\le CS^{-1/2}\), admisible en el módulo con malla.

La interpolación en tiempos físicos separados entre uno y dos dista \(O(S^{-\theta})\) del camino, aun con múltiples usos en la misma pieza. Para distancias normalizadas menores que \(1/S\) sus pendientes son \(O(S^{1-\theta})\), y para distancias mayores se usa el módulo original más el error. Así hay equicontinuidad tras el cambio afín a \([0,1]\). Una partición finita del intervalo límite se transporta por ese cambio y conserva una separación mínima positiva para la cola de la sucesión. Los máximos de sus piezas tienen suma entre la recompensa real y el óptimo global, pues las correcciones se suman y la concatenación usa cada marca a lo sumo una vez. La convergencia local uniforme da `eq:length` para cada partición en el mismo suceso. La concatenación a través de posiciones arbitrarias da la desigualdad triangular inversa y una subsucesión de optimizadores alcanza la igualdad en `eq:limitcomp`.

Para recuperar una geodésica dada, en cada nivel diádico \(j\) se puede elegir un índice \(n_j\) estrictamente creciente desde el que todas sus piezas tengan acceso y el déficit total sea a lo sumo \(2^{-j}\). Usar ese nivel para \(n_j\le n<n_{j+1}\) resuelve el posible problema de acumular errores en un número creciente de piezas. Todo límite pasa por la familia densa de nodos y por continuidad es la curva elegida. Esta construcción necesita casi óptimos. No asegura aproximación por optimizadores exactos de cada geodésica cuando hay empates. El registro límite da el mismo confinamiento y módulo sin malla y la identidad de particiones es cerrada con extremos convergentes. Finalmente, la ordenación en líneas 199–211 conserva ambas igualdades por `eq:monge` y `eq:limitcomp`. El mínimo y máximo de la integral seleccionan las curvas extremas por continuidad y cierre bajo mínimos y máximos puntuales.

## 6. Precisiones editoriales opcionales

- En §19, línea 131, «raw moment bound» se refiere al momento bruto del observable con piso. Escribir «polynomial moment bound for the floored observable» evitaría confusión con el núcleo crudo inaccesible.
- En §20, líneas 103–105, se puede hacer explícito «for each compact set, eventually» para que el índice dependa inequívocamente del compacto.
- En §20, líneas 166–169, se puede añadir la cota de pendiente \(CS^{1-\theta}\) para el interpolante de los caminos. El argumento de compacidad ya se deduce de `eq:pathmodulus`.

Estas aclaraciones no cambian el resultado y no requieren una nueva hipótesis.

## Identificación de la versión

SHA256 de los bytes de cada sección. La primera huella corresponde sólo al prefijo de `BD_KPZ.tex` hasta la línea `\begin{document}` inclusive, con su salto de línea. Las huellas 01–17 identifican el conjunto de fuentes de las dependencias, sin ampliar el alcance de revisión indicado al comienzo.

```text
847328ee76038b21ee0b206c7aaf7a91ae7ddfffed34b4e2e065a3d3bca62ed6  BD_KPZ.tex [preámbulo]
4f77fde512fa32f9753c7c04fbc610aab74d3a684105dada803d0d6fd58dfc75  sections/01_clocks.tex
d2ad67d81b6c35ced7ef508079def9aaa912c8bb31403775964392cdfae658e3  sections/02_support.tex
92d90682b78a45c9a8d48252dc658dcb082864899d364210bad0791e7a66bc39  sections/03_stationarity.tex
7386d9f04ae86bc1f5fbe13281a64a5fc27ebb3978755aad4f26a9a61f2b34ed  sections/04_strips.tex
dc15b579aae44f33248b8051d95554bdfac8c5f7cb92260d9f36116b9ff3089d  sections/05_origins.tex
805b2de670638855026232e689633e4a5b1a1f9e279f829256245b0b302852cb  sections/06_separation.tex
fe62cc80f2485b196c45f9917c304228e8866e54084fb9876236ad0cb0523c40  sections/07_adjoint.tex
58dbbbf9968aaacfcf3822bb3fcbbde1e821495ca632ddaa65c7c0cbad2dea79  sections/08_height.tex
127c127c8b827351d942fea82e1d4889fb6e0ac67a2224f9643fd49e0e1d4755  sections/09_facets.tex
ffe377200014dce6bd3079dc309e8bbf703153c15ede865d1d2ade582113e2dd  sections/10_crossing.tex
16e370d089d97a3f20b28c7a1ecf0b908c91fd9c275c08e879dee809e758d729  sections/11_contacts.tex
eb848ae2cd8c2ee8d18e5a6e37cdf1c85fc6ed2dc6c75722c68b31733a13ffff  sections/12_activation.tex
43c458478da665c67c6c013f71ea330beb325fc432612de5881e166b184dce4f  sections/13_spatial.tex
cf63b20ac53572a4e5a7cfdcc3fbba20f0d259a582d9ca0dd90915aa05294e10  sections/14_scales.tex
4dd46a2d4b6e22e6f25a3f0c48f419984613b38ad75bd12c83e3e4fc5bfea382  sections/15_seeds.tex
30a3dd9fbb166e422d9089a061050252cdaa9b35979e7832e3e5ad41efd01775  sections/16_zeros.tex
c4d5d5ac24876327c86ce30fab5590302541476f0fb207c5c6e7c61f7573abe1  sections/17_variance.tex
be8e81b82094e74198456af977f68d9a947631f1483b1a5c74f8807c7fafc6c2  sections/18_segments.tex
fabd0f569c47d11532ef0e7f7122c527445b97172ac190a7ecc018f483a4c8e9  sections/19_compactness.tex
1e464db3ca99f71207cc16b2a19eb3360039dacca1ddf8e4875072846811eda5  sections/20_geodesics.tex
```
