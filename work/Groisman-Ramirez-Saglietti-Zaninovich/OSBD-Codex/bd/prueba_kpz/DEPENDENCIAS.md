# Dependencias de la reconstrucción

Las rutas abreviadas a notas [NNN] se resuelven en ../avances/ y en la copia congelada ../historial/edicion_2.5/avances/. Para los controles rigen los nombres análogos bajo ../revisiones/. La auditoría de varianza se cita en la edición autónoma de 16 páginas del 15 de diciembre. Este mapa documenta la procedencia. Los capítulos contienen las pruebas y usan sólo los precedentes expresos de la reconstrucción y las fuentes externas allí indicadas.

## Capítulo 01 · Relojes

* §§1–3. [001] v2 §§1, 4 y 6 y [002] v2 §1. La regla del cruce se escribe desde los saltos permitidos. Compensación en la coordenada local para gradientes iniciales de primer momento, sin estacionariedad temporal. Se explicitan la asociación y el orden en los dos destinos.
* §4. [002] v2 §§2–3. (1.6) acota las respuestas de la exploración inversa. (1.8) fija el centro sin premisa de curvatura.
* §5. [002] v2 §4. Necesitamos la tolerancia propia de (10), más fina que la elegida para la auditoría de varianza. Se conservan la proporción de tiempos y el control uniforme en todos los precios del argumento original. (1.11) incluye fallo de acceso.

## Capítulo 02 · Diferenciabilidad

* §§1–4 usan (1.2), (1.8), (1.10), (1.11). Se combinan [003] v1 §§1–3, [003b] v2 §1 y [051] v1 §§1–3 con las dos paradas de la auditoría §5.3. Se cambian los exponentes a 12, 60 y 200. La salida es (2.1) con átomos admitidos al comenzar. La masa exterior mínima de (13) aislada tendería a cero, por eso se necesita una comparación relativa.
* §§5–6. [003] v1 §§5–6. El producto para sublistas con marcas disjuntas se demuestra aquí para usarlo en otros capítulos. Los intervalos prolongados de (2.8) no entran en esos certificados. Antecedente metodológico de las franjas en el problema de crecimiento dirigido de Janjigian, Rassoul-Agha y Seppäläinen, [§§4–7](https://arxiv.org/pdf/2611.33433), y adaptación unilateral de OSBD en ../../avances/objetivo_2/forma/. Ningún teorema de esos modelos es una premisa.

## Capítulo 03 · Equilibrio

* §§1–3. [007] v2 §§1–3 y [008] v1 §2. Usa (1.2), (1.3), (1.7), (1.8), la diferenciabilidad de la proposición 3 y la conservación. No se impone unicidad de equilibrio por la sola prescripción de la media.
* §§4–5. [016] v1 §2 y [128] v1 §2. Las tasas (3.4) y la martingala (3.5) sólo usan estacionariedad y primera media. Se formula (3.7) para desplazamientos de prueba cualesquiera con margen frente al borde.

## Seguimiento editorial

Capítulo 01 v1 con control favorable en controles/01.md. Se incorporan en v2 la independencia conjunta de las entradas respecto del futuro común, el alcance a tiempos prefijados y el requisito de lectura finita para hablar de origen óptimo. Original conservado en historial/v1/.

Capítulos 02 v1 y 03 v1 con controles favorables en controles/02.md y 03.md. En 03 v2 se indica expresamente el carácter determinista de la escala y el tratamiento de una marca en el extremo temporal revelado al retroceder. Versión inicial en historial/v1/.

## Capítulo 04 · Franjas

* §§1–3. [132] v1 §§1–4 y su antecedente [128] v1 §§4–5. Insumos internos en la construcción compacta, lema 5 y el acceso del capítulo 01. No se usan las cotas de gradientes en precios interiores para el caso de precio terminal.
* §§4–5. [132] v1 §§5–6. Nuevo argumento de volumen polinómico desde (1.10)–(1.12) con dos precios por sentido, las fronteras de §1.1 y el cambio de densidad de §2.3. El caso interior casi afín se aplica con una reserva más estrecha en el capítulo correspondiente. El dictamen de 132 se refiere a la nota, no a esta edición.

## Capítulo 05 · Gradientes

* §1. (2.1) y (4.10) permiten usar una sucesión explícita de precios en las comparaciones de [004] v1 §§2–4 y [013] v2 §1, como en la auditoría de varianza, §6. Se conservan (5.2) y su tolerancia para reusarlas con otras fechas en la activación. No se presupone un piso de potencia de la curvatura.
* §2. [010] v2 §§1–2. Sólo se requiere (5.4) en la punta de llegada para el argumento de energía.
* §3. [016] v1 §1, [083] v2 §§2–3 y final de §5. Basta la tasa anterior al cierre de la recurrencia. Esta ruta prescinde de [028], [077] y de toda tasa de aproximación al equilibrio.


## Capítulo 06 · Separación exterior

* §§1–3. [081] v1 §§2–4 para la identidad de suma de cambios y la monotonía de clase. [085] v1 §§1–2 para el cálculo a distancia creciente con una columna omitida y los cuatro cambios con una marca. Sólo usan (1.1)–(1.5) y el primer momento para (6.2).
* §4. [134] v1 §§1–2, con (5.1). Se truncan por separado la altura de la prueba convexa y los gradientes ordinarios al cerrar por separado en las dos orientaciones. Se necesita fallo arbitrariamente pequeño de potencia para el control previo de precios vecinos.


Capítulo 04 v1 favorable en controles/04.md. En v2, $\omega\ge0$ explícito como tolerancia y lectura retrospectiva del desplazamiento desde la llegada en el sentido espacial opuesto. Se conserva el original en historial/v1/.


## Capítulo 07 · Pares y marca de cambio

* §§1–2. [046] v1 §1 y [082] v1 §§2–3 con [087] v1 §1. El precio terminal es ya el necesario para el piso de la varianza. El cono y la ocurrencia disjunta se aplican a las dos reglas.
* §§3–4. [082] v1 §§4–5 y [087] v1 §§2–3. Usamos una única compresión en las dos pruebas, orientada hacia el futuro y moviendo la propia marca de cambio, lo que permite incluir edades de partida pequeñas. La pérdida logarítmica inicial exige sólo los conos, el conteo a edad corta y la unicidad de la marca. El control posterior de $N_\rho^+$ pagará la misma ganancia sin pérdida.
* §5. [082] v1 §§2 y 7, [087] v1 §4. Aplicamos directamente la tasa del capítulo 05 antes del cierre de [083]. El piso con pérdida logarítmica en edad es incondicional en este punto. Antecedente de la mejora al separar dos orígenes en [planar.tex, líneas 1177–1667](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex), sin intercambiar los conectores o hipótesis del caso no dirigido.


Capítulo 05 v1 favorable en controles/05.md, con autorrevisión parcial del uso de los niveles. Se indica en v2 la separación del precio auxiliar en (5.3). Original en historial/v1/.


Capítulos 06 y 07 v1 favorables en controles/06.md y controles/07.md. En 06 consta la autorrevisión parcial de la operación local. En 07 v2 se especifican el prefactor constante, la validez del silencio en la imagen aun cuando la edad original es corta y la constante del lema 12. Para la lectura con penalización, el paso a $\tau$ fijo sigue requiriendo la activación con un margen de gradientes acorde. El original está en historial/v1/.


## Capítulo 08 · De las diferencias espaciales a los orígenes y la altura

* §§1–4. [135] v1 §§1–5. La única hipótesis adicional es (8.1). Usa §2.5 para dos certificados de óptimos con orígenes disjuntos y §1.4 para finitud. No usa [030], [032] ni el control de contactos de [086]. Se localizan los orígenes o un corte prefijado.
* §5. [134] v1 y [135] v1 §6 con la mejora de la adenda en revisiones/135.md. Usamos (6.6) y la integración sobre tiempos deterministas en (1.5). La prueba del piso logarítmico en (8.11) sustituye [032] §3. Tras el paso espacial sin pérdidas se reutilizarán (8.3) y (8.9) con otro $A$.


## Capítulo 09 · Geometría en el interior

* §§1–3. [132], [133] v1 con la adenda de edad finita en revisiones/133.md y el parámetro de nivel tangente de la adenda en controles/activacion.md. El umbral en (9.1) usa el caso $|I_q(e^{-L})|\ge e^{-o(\sqrt L)}$ y una sola prueba de piso (7.9). Las dependencias necesarias son §1.5, (4.10), la proposición 6 y el capítulo 07. La segunda pasada por el argumento de competencia no presupone continuidad de $v'$.
* §4. [135] v1 sin activación. Para el programa de la demostración basta (9.2), aplicable aun con desplazamientos logarítmicos pequeños. [136] v1 da una mejora no utilizada de (9.7), con más trabajo de comparación de precios.


Capítulos 08 y 09 v1 favorables en controles/08.md y controles/09.md. La última frase de 09 describe el plan del artículo.

## Capítulo 10 · Travesía alta y dos listas disjuntas

* §§1–5. [086] v1 y fuentes/activacion.md v1 §3, revisada en controles/activacion.md §§2–3. Para (10.3) usamos directamente (9.2), la tolerancia sublineal de (1.11) y §7.1 para la regla de pares. Cada regla tiene un umbral propio. El programa de mezcla es finito. No se presupone una tasa de grandes desviaciones. El recurso a una travesía rara en una región reemplazada tiene antecedente en [planar.tex, líneas 480–714](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex).


## Capítulo 11 · Retirar un intervalo

* §§1–6. [086] v1, fuentes/activacion.md §§4–5 y controles/activacion.md §4. En la reconstrucción usamos sólo datos iniciales de banda determinista a edades finitas y $|j-i|=1$. El insumo de separación de precios en (11.6) se deduce de (8.11) y se usa con (5.2). La proposición 19 se completa en 12. En este punto (11.3) vale con el factor $\mathcal A$ finito que aún hay que acotar uniformemente.


## Capítulo 12 · Activación

* §§1–6. [086] v1, fuentes/activacion.md §§6–7 y controles/activacion.md §§5–7. En (12.6) basta la existencia de la travesía dentro de la región sustituida y una prueba condicional de ausencia de dos listas con puntas en un tubo mayor, sin condiciones intermedias. La selección usa la unión sobre secuencias prefijadas en el §3 y la eliminación de la elección mediante suma en el §6.
* §7. fuentes/activacion.md §8, sólo la transmisión a edades finitas. El cierre de la proposición 19 no usa atracción ni equilibrio.


Control 10 favorable en controles/10.md.

## Capítulo 13 · Control sin logaritmos

* §1. [085] v1 §6, con (11.3) a todo peso de logaritmo de módulo raíz y el coste puntual de la activación para $D'_k$. Variación respecto del truncamiento original. Se elige $\theta$ según el nivel y se consigue la norma $C(\sqrt{np}+p^2)$ antes de conocer las escalas. Es más débil que Bernstein de [129], que en su demostración original depende de la curvatura. 
* §2. [087] v1 §§2–4 y fuentes/activacion.md §9. Invertir después de retirar por (1.5), intercambiar grupos según el sitio de referencia y usar el futuro estricto de (11.1) en esa orientación. No se usa tasa de convergencia al equilibrio.
* §3. [090] v1 §2 con el movimiento de la marca propia del lema 12. En esta versión la separación espacial mínima de las familias sólo ha de ser positiva.


Controles 11, 12 y 13 v1 favorables. En 12 v2 se deja una columna más al prolongar por espera los fragmentos de la prohibición de largo. En 13 v2 el último nivel puede aportar un prefijo interno adicional y se indica el abierto al pasar al equilibrio. Originales en historial/v1/. La extensión del peso a un módulo mayor de [137] no se usa en (13.1).


## Capítulo 14 · Un cruce

* §§1–4. Nueva prueba de fuentes/cruce.md v1 §§1–2 (C1)–(C6) para [088] v1 §6. Usa (13.2) a un solo precio y (8.3) con la pendiente de comparación sin cambiar en la ventana. La oposición de signos se deduce de Jensen e independencia. No se utiliza la estimación (610), ni el control de un equilibrio a precio móvil, ni [137].
* §§5–6. (C7)–(C9) de la fuente, [088] v1 (620), [089] v1 (624) y [135] v1. El test de varianza condicional sólo pide un corte fijo antes de la integración. Las escalas son deterministas. La potencia del corolario 23 incluye la vertical con todas las constantes uniformes en torno a ella.


## Capítulo 15 · Semilla

* §§1–5. fuentes/cruce.md v1 §4, (C10)–(C14). Sustituimos la entrada de [089] v1 §§1–3 por la comparación de orígenes a paso común en la regla de pares en ambas orientaciones y volvemos al núcleo clásico con (7.1), (5.1), (5.3). El traslado de un sitio se controla con normas de todo orden.
* §6. Mismo archivo §5, (C15)–(C16), omitiendo el cambio de precio al ampliar en uno la ventana inicial en (15.1). El flujo de equilibrio es exacto para el precio original con cualquier destino fijo. Dictamen favorable de la fuente y su adenda en controles/cruce.md.


## Capítulo 16 · Proyecciones libres

* §§1–2. [090] v1 §1 con el sesgo (15.6) como único piso. No se necesita (C19) de fuentes/cruce.md ni la varianza de la semilla para probar que la media límite es estrictamente negativa.
* §§3–4. Variante de [090] v1 §§2–4 con segunda punta libre y desplazamiento de una fracción de la primera ventana en lugar de un múltiplo del premio, desarrollada en fuentes/ganancia.md. Se usan (13.4) con penalización nula, el producto de §2.5 y el techo de (15.5). Basta la estimación de impacto de dos intervalos y se obtiene el orden lineal por separación con un hueco. La idea de proyectar los conjuntos de ceros tiene como antecedente [planar.tex, líneas 1758–1902](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex).
* §5. [090] v1 §4, con (8.9) aplicado sólo en un número fijo de cortes deterministas.


## Capítulo 17 · Ganancia y no degeneración

* §§1–2. Variante de [090] v1 §§5–6 por una cantidad de repeticiones dada por el cociente de anchos espaciales de las dos escalas. Se evita una segunda inclinación para corregir el desplazamiento. (17.3) usa la cota ya obtenida en (17.1) con centro entero en cada corte.
* §3. Adenda de fuentes/cruce.md v1 tras (640), controlada en controles/cruce.md. El caso de semilla usa la misma prueba. Se omiten las vías por fijación de [089] y por reordenación de las sumas en (C17)–(C19) de la fuente, independientes y de interés si se quiere el piso antes de (17.1).
* §4. [092] v1 §1, (661). El sesgo de la recta se deduce tras la ganancia, el de la semilla se demostró antes y se usó en (16.2).

* La versión 2 de 17 precisa que en (17.5) se permite un umbral dependiente de $\gamma$. Ver controles/17.md §3 para una versión con umbral común. El archivo auditado sin esa frase queda en historial/v1/.


## Nueva ruta del artículo, 15 de diciembre

Las referencias a la regla de pares de las entradas anteriores describen la versión en historial/antes_del_adjunto/. No aplicar sus controles a la sustitución sin una nueva comprobación. 07 §§1–6 procede de fuentes/piso_invertido.md §§1–6, con el silencio de los dos vecinos de controles/piso_invertido.md para el piso de primera media en todas las distancias. 10–12 sólo se escriben ahora para la dinámica original. En 13 la lectura inversa de 07 da el contacto ordinario al retirar una marca con deuda cero. En 15 (15.2) y (15.4) se usan las comparaciones de la adenda A–C de esa fuente. En 16 el adjunto y la reflexión de la dinámica original dan la simetría y BK usa el emisor común. Quedan preservadas todas las fórmulas necesarias en las notas antiguas.


## Artículo en inglés

- **sections/01_clocks.tex**, `sec:clocks`, corresponde a 01. Desde `eq:update` y `eq:cone`, con soporte aleatorio finito y datos conjuntos independientes, se obtienen `eq:contraction`, `eq:shapes`, `lem:affine`, `prop:connector` y `eq:erode`. Sin premisas externas sobre BD.
- **Corrección en 04 §2**. La versión anterior está archivada en ../historial/2026-12-15_1010/prueba_kpz/. Ver controles/referee/fundamentos.md sobre la dependencia de llegadas libres.

- **sections/02_support.tex**, `prop:diff` y `eq:logmod`, desde `eq:cone`, `lem:affine`, `prop:connector`. Dos paradas en leyes separadas y prueba de `lem:bk`. Método afín a JRS §§4–7, 2611.33433v1. La desigualdad de producto se prueba en el artículo.
- **sections/03_stationarity.tex**, `prop:stationary`, `cor:density` y `lem:onedef`. Desde `eq:contraction`, `eq:shapes`, `prop:diff` e invariancia conjunta. La ley de gradientes de precio dado se identifica entre minimizantes o con densidades empíricas, no por la sola media. En `eq:oneexp` la escala es determinista.

- **sections/04_strips.tex**, `prop:competition` y `prop:terminal`. De `lem:onedef` a `eq:stripmax`, `eq:stripcode`. La independencia exige confinamiento y basta un solo intervalo libre en la cuenta de excepciones. `eq:erode`, `eq:tilttrack`, `eq:fronttrack`, `eq:subpower` y un incremento de intensidad prueban `eq:priceinterval` sin presuponer estimaciones interiores en el precio extremo.

- **sections/05_origins.tex**, `lem:envelope` de `eq:priceinterval`, `eq:logmod` y `eq:agecompare`, `eq:seedgrad`, `eq:lastmark`, `prop:ancestors` por `eq:levelenergy` y `eq:levelsign`, con volumen infinito por Fatou y elección extrema consistente.
- **sections/06_separation.tex**, `eq:gaprate`, `lem:gap` y `eq:convexshift` por la cuenta local. `prop:roughspace` agrega `lem:envelope`, cambio del pasado a corte fijo y cobro de cuatro contribuciones por monotonía en la imagen de Mecke. La cota sin logaritmos usará el mismo cálculo sólo hasta `eq:convexshift`.

- **sections/07_adjoint.tex**, `eq:adjoint`, `eq:moveclock`, `lem:silence`, `eq:zerodebt` y `prop:loglower`. Desde `prop:ancestors`, `eq:mecke` y el adjunto sin pares. `eq:followers` es a punto fijo, se paga aquí con una unión de tamaño polinómico. Para mejorarla hace falta la activación. La inspiración de separar familias se atribuye a Planar §§10–12.

- **sections/08_height.tex**, `prop:height` y `cor:cutpenalty` según `eq:spatialinput` y `eq:preunits`. De `lem:bk` y la comparación de precios. `cor:roughconvex` usa `eq:roughA` de `prop:roughspace` y `eq:mecke` en tubo determinista.
- **sections/09_facets.tex**, `prop:facets`, desde `prop:competition`, `prop:terminal` y `prop:loglower`. `eq:onefloor` usa edad de orden S^5 y el piso con logaritmo. Se obtiene `eq:tangent` sin `cor:roughconvex`, y sin usar la identificación de exponentes. (9.7) no es necesaria para el artículo.

- **sections/10_crossing.tex**, `lem:high` desde `eq:connector`, `eq:tangent`, `eq:affine`, `eq:cone` y `lem:bk`. Ensayo creciente sin recorte en la aplicación del producto, admitiendo todos los retornos.
- **sections/11_contacts.tex**, `eq:strictJ`, `eq:defcontacts`, `prop:contacts` pendiente de la sección siguiente. De `eq:roughconvex`, `eq:agecompare`, `eq:mgf` se obtienen las pruebas `eq:detect`. La absorción de la envolvente sólo justifica `eq:contactrare` con el factor A adicional.

- **sections/12_activation.tex** cierra `prop:contacts`. `eq:tubeold` y `eq:excursion` admiten salidas y retornos. `lem:high` y `eq:selection` permiten `eq:activation` primero para el déficit ordinario y después el trasladado.
- **sections/13_spatial.tex**, `thm:spatial`, por `eq:uniformcost` con `eq:convexshift` y el déficit trasladado. `cor:gain` usa `eq:zerodebt`, `lem:silence`, `eq:young` y el déficit ordinario con las dos orientaciones. El piso de `eq:rootlower` resulta por `prop:loglower` y luego `eq:attraction`.

- **sections/14_scales.tex**, `thm:doubling` de `eq:rootlower`, `eq:stationary`, `eq:height` y `prop:facets`, por un cruce. `eq:units`, `eq:secants` y `eq:timeratio` fijan las escalas. `cor:initialpower`, `eq:quarter` usan `eq:cutpenalty`, `eq:spatial` y `eq:mecke` en un tubo.

- **sections/15_seeds.tex**, `prop:seed` y `prop:seedbias`. Comparación entre H y K en los mismos relojes por `eq:word`, y por `eq:adjoint` en relojes invertidos. `eq:farcell` sin piso y `eq:meanseed` con acceso para Monge. Insumos en `prop:height`, `eq:secants`, `eq:rootlower` y `eq:scaleheight`.
- **sections/16_zeros.tex**, `lem:positive` de `eq:adjointerror`, `eq:zeroceiling`, `eq:uniformgain`, `lem:bk` y `eq:cutpenalty` en un número fijo de cortes. Cita de la idea de proyecciones en Planar §§15–16.
- **sections/17_variance.tex**, `thm:repeat`, `eq:amplify`, `thm:predict` y `eq:linebias`. Orden de elecciones desde `lem:positive` y `eq:timeratio`. La prueba de varianza de semilla pasa por la ganancia.

- **sections/18_segments.tex**, `prop:segment`, `cor:segmentexp`, desde [091] §§1–3, revisiones/091.md §§1–2. Se libera una segunda celda reservando parte del descuento de `eq:farcell`. Los enlaces usan `eq:seed`. Exponencial por `lem:bk`.
- **sections/19_compactness.tex**, `thm:four` y `eq:fourmodulus`. [091] §§4–5, [119] §5. Para las varianzas de la lectura con piso se usa `thm:predict` y el orden de las escalas. La independencia es previa a interpolar. El argumento de ajuste no necesita la positividad de la varianza.

- **sections/20_geodesics.tex**, `lem:penrecord` y `thm:geodesiccompact`. Nueva variante [152] de [091] §§5–6, revisiones/091.md Adenda A y [119] §§1–3. Usa `eq:segment`, `eq:segmentscale` y `thm:four`, sin unicidad ni curvatura. El sorteo condicional sólo se necesita sobre celdas numerables de masa positiva.

- **sections/21_branches.tex**, `eq:smallend`, `lem:branches`, `eq:reps` y `prop:coalescence`. Variante de [092] por `eq:linebias`, `eq:segmentexp`, `eq:inputgrowth` y `lem:bk`, fuentes/tubos_anillos.md §1.
- **sections/22_ties.tex**, `prop:stripac` de TA §§1–2 y [093], desde `thm:repeat`, `thm:four`, `eq:segmentexp` y asociación. `cor:uniqueness` de (TA5) y `thm:geodesiccompact`. Sin necesitar la cuantificación (677)–(679). Se cubren consultas independientes de la losa, incluyendo funciones semicontinuas y premios conjuntos.

- **sections/23_stability.tex**, `prop:stability` desde `eq:smallitinerary`, `eq:reps`, `eq:pathmecke` y `eq:stripac`. Versión de [094] con error fijo arbitrario de revisiones/parejas_simples.md §4 y un solo máximo por ventana de consulta según TA §4. El coste de potencia posterior viene de la reiteración en escalas, sin utilizar el exponente de (681).

- **sections/24_frequency.tex**, `eq:detectpast` y `prop:goodscales`. [095] con elección de velocidades de TA §5. Desde `eq:cutpenalty`, `eq:segmentscale`, `eq:secants`, `eq:segment` y `eq:spatial`. `eq:sidetests` cubre `prop:stability` aplicado entre cortes. `eq:losspath` es para los déficits en equilibrio con una punta en un compacto fijo.

- **sections/25_rewards.tex**, `prop:localreward`, desde TA §1 y §6. `eq:freetouch` requiere `eq:segmentexp`. `eq:doublecost` por contradicción usa niveles fijos previos a la duración. `eq:coverevent` garantiza el coste polinómico de condicionar en pruebas locales. Sólo las excursiones de `eq:shortexcursion` pueden pagar el inverso exponencial.
- **sections/26_gates.tex**, `eq:replaceforce`, `eq:replacecost`, `prop:gate`, `cor:middle`. De §25, `eq:fourmodulus` y `eq:segment`. Versiones TA §§7–8 de [096] y [099], y [099] §6. Los centros y las fechas se fijan antes de los relojes que se van a renovar.

- **sections/27_switching.tex**, `thm:switch`, `eq:switchage`, `eq:switchorder`. [097] con `prop:coalescence`, `prop:goodscales` y `cor:middle`. Se usan los dos grupos ordenados y continuidad de las elecciones extremas por sustitución. 
- **sections/28_recovery.tex**. [098] y TA §7. `eq:oneintegration` usa `prop:stripac` con umbral y finalidad exteriores. `eq:secondintegration` usa `eq:replaceforce` y `eq:replacecost`, recuperación por la última reunión sin conocer el centro. Se suman retardos y pesos después de recuperar las listas.

- **sections/29_exteriors.tex**. `prop:exteriors`, `eq:hidden`, `eq:continuationdef`, `eq:switchedgap`. [100] §§1–2, [101] §§1–4 con `eq:jumpcut` ampliado según fuentes/respuesta_corta.md §3. Se funda en `prop:goodscales`, `thm:switch`, `lem:envelope` y `thm:four`. La prueba (726) no se requiere con la renovación por radios.

- **sections/30_coupling.tex**, `thm:coupling`, `eq:register`, `eq:childtest`, `eq:childbound`, `eq:middlebound`. [100] §§3–5 con [105] §2 y el salto de fuentes/respuesta_corta.md §3. Se necesita el término con ambos lados del salto. `cor:middle` se usa en una completación auxiliar antes de elegir los premios.
- **sections/31_matching.tex**, `eq:requests`, `eq:matchvalue`, `eq:gateupper`, `eq:changesigns`, `eq:couplingprob`. [100] §§6–8 con revisiones/parejas_simples.md §5 y `prop:gate`. La variante usa una sola fecha, ninguna premisa (726). Para cada pareja sólo hace falta una marca común por puerta. Los registros son relativos a los máximos de cada muestra tras el cambio.

- **sections/32_response.tex**. [102] §§1–3, fuentes/alineacion.md §§1–2 y 4.2 pero con las constantes de `eq:coalescence` al precio perturbado, `eq:inputgrowth` y `eq:spatial` en vez de (5.6). `lem:alignment`, `eq:forget` y la suma de `eq:gammas` en `eq:horizon` dan `eq:response`, `eq:oldresponse` y `eq:triangle`. Centrado por segunda entrada independiente en la misma losa. Se cita Planar §§22–25 y 29–30 por ideas.

- **sections/33_auxiliary.tex**. `eq:infcontact` desde `eq:attraction`, `prop:contacts` en Ω=1 y `eq:cone`. `eq:Pi` por `eq:mecke`. Fuentes/respuesta_corta.md §§1–3 sustituye [102] §4 y [104] §1. Densidad `eq:sharp` y `eq:sharpapprox` por `eq:gaplocal`, `eq:oldresponse` y `eq:retreat`, sin independencia después de elegir un ganador. `lem:read` usa los registros ampliados de §30.

- **sections/34_measures.tex**. [104] §2 con densidades `eq:marked` de la alternativa RC. De `eq:Pi`, `thm:coupling` a `eq:pmin`. `eq:massbad`, `eq:integergap`, `eq:massfrequency` y `eq:ratioerror` por fuentes/respuesta_corta.md §§4–5, `eq:retreat` y `eq:exteriors` antes de condicionar en ganadores. La proyección al primer índice admisible sólo acota la parte buena de la medida.

- **sections/35_rings.tex**. `thm:mass`, [105] §§2–5 con RC §6. `eq:ringfailure` por `eq:image` y `eq:segment`, segunda cota con volumen completo sólo en pieza final. `eq:transition`, `thm:coupling`, `lem:read` y `eq:pmin` para `eq:extensionfailure`, `eq:longattempt`, `eq:ratioagreement`. `eq:ratioerror` para volver a la masa y proyección de `eq:mass`.

- **sections/36_compressibility.tex**. [106] con `eq:sharpapprox`, `eq:triangle` y `thm:mass` en la versión RC. Se borra toda la recta. `eq:masslimit`, `eq:responselimit`, `eq:varianceincrement`, `eq:chi`. El piso viene de `eq:rootlower` y las leyes ordenadas de §3, sin curvatura.

- **sections/37_brownian.tex**. `thm:brownian` por fuentes/paisaje_adaptado.md §8 y [107] §4. `eq:normalstep` y `eq:normalgap` desde `eq:responselimit`, `eq:chi`. `eq:gaussianmax` con τ=d₀/3 y `eq:brownian` por diferencias de premios y acoplamiento de celdas. No se emplea la identificación de campos.

- **sections/38_curvature.tex**. `thm:curvature`, [108] y versión corta de controles/referee/curvatura.md §§3–4, fuentes/paisaje_adaptado.md §§2–4. `eq:scalarerror` de `eq:gaussianmax`, `eq:chi`, `eq:stationary` y `eq:moveprice`. `eq:gaussupper` por corte de sitios y `eq:gausslower` por corte de deriva. `eq:twotangents` y `eq:classical` son consecuencias separadas. La segunda requiere control sumable.

- **sections/39_exponents.tex**. `eq:conversion`, `eq:heightorders`, `eq:originorders`, `eq:ageorders`, `eq:shapechange`, `eq:scales`, `eq:standardunits`. [109] con `eq:curvature`, `thm:predict`, `eq:seedbias`, `eq:linebias`, `eq:coalescence`, `eq:splitage`, `eq:chi`, `prop:terminal`.
- **sections/40_transversal.tex**. [110] por la nueva variante [153]. `prop:tube` de `prop:gate`, `eq:segmentscale`, `eq:inputgrowth`, `eq:segment` y momentos de parejas de `thm:four` sin curvatura. `eq:pathorder` y soporte a datos fijos tras `eq:conversion`.

- **sections/41_fields.tex**. `prop:criteria` y `eq:compositionP`, `eq:unitparabola`, `eq:unitflux` de [113] §§1–4. Se reemplaza [112] por `eq:classicalshape`, `eq:scales`, `thm:four`, `thm:geodesiccompact`, `thm:brownian`, `eq:heightorders` y `eq:alloriginstube`. Para la referencia DOV v7 Def. 10.1, Lema 10.2, Prop. 10.6 y Teor. 10.9, BSS v8 §§2.3–2.4 y Teor. 2.1, sólo invariancia.
- **sections/42_locality.tex**. `eq:unitlocal` y `eq:copy` de [113] §5. Se usan `eq:segment`, `thm:four` y `eq:unitgrowth` para BD. Para la referencia, DOV v7 Teor. 1.5 y 11.1 con (112)–(113), `eq:refcontrol` y la extensión a duración positiva `eq:extendDOV`.

- **sections/43_currents.tex**. `eq:fluxseries`, `eq:cubic` desde `eq:unitflux`, `eq:unitlocal` y `sub:envelopeK`. `eq:centraltest` y `prop:long` son [114] §§3–4. Pruebas borelianas y suavización por dos gaussianas independientes sobre los tramos restantes. FPPDL como antecedente del factor cúbico, sin invocar ninguna afirmación de ese manuscrito.

- **sections/44_reading.tex**. [115] §§1–2. `eq:presentations`, `lem:reading`, `eq:allreads` de `eq:unitlocal`, `eq:unitflux` y `prop:long` para la lista común de la malla antes de decidir.
- **sections/45_barriers.tex**. [115] §§3–4. `eq:opposite` por comparación gaussiana y asociación de producto. `eq:barriers` por `lem:reading`, `sub:envelopeK` y la previa `eq:opposite`. Es un control medio de la diferencia absoluta con cuatro desplazamientos y recorte en la primera columna presentada.

- **sections/46_transition.tex**. [116] §§1–4 exclusivamente. `eq:reversal` por `eq:reversetests`, `eq:exchange`, `eq:originalgrowth` y `eq:barriers`. Se conserva el nivel de Lebesgue y se comprueba la finitud en el agotamiento. `eq:transitionlaw` da la salida de un dato por vez mediante soporte y aproximaciones de espigas. Sigue abierta en este punto la identificación conjunta.

- **sections/47_horizon.tex**. [117]. Reducción a una columna `eq:onecolumn` por `eq:transitionlaw` y simetrías de DOV. `eq:SHlist`, `eq:SHinvariance` y `eq:SHpair` desde BSS v8 (D.1), Def. D.1, Obs. D.2, Teor. 2.1. `lem:twoBrownian` por `eq:MongeDL` y esa ley conjunta. `eq:increase` por dos y tres brownianos ordenados en ramas independientes. DZ v3 §§2–4 como antecedente estratégico, sin su teorema de caracterización.

- **sections/48_joint.tex**. [118]. `eq:jointSH` desde `eq:jointgood`, `eq:increase`, `eq:onepatched`, `thm:transition` y `eq:jointcost` conservando todo el vector B de entrada. `eq:ramploss` y `eq:concentratelist` dan las hojas. `thm:landscape` por `thm:four` y `prop:criteria`. No se usa [116] §5. Los precios son deterministas y pueden variar en un compacto, la ley conjunta es para las cuatro coordenadas al precio utilizado.

- **sections/49_profiles.tex**. `thm:profiles` a partir de [119] §§4–5, [121] §§2 y 4 y [154], con `thm:landscape`, `eq:penrecord`, `eq:segment`, `eq:initialrecord` desde `thm:brownian` y `eq:spatial`. El registro adicional `eq:negativerecord` da convergencia casi segura y en normas hasta tiempo cero para las dos entradas libres. `eq:startnear`, `eq:pathmoments` y `cor:uniqueness` para rutas de origen libre.

- **sections/50_exact.tex**. [120]. `eq:discretetraces` por `eq:pathmoments`, `eq:segment` y `lem:branches`. `eq:finitecuts`, `eq:middlepath` por `thm:geodesiccompact` y `cor:uniqueness`. `thm:exact` y `eq:alltraces` por aproximación desde intervalos interiores, hechos continuos también en Networks v2, Lema 3.3, sin requerirlos como hipótesis.

- **sections/51_laws.tex**. [121]. `eq:Airy`, `eq:laws` por DOV v7 Def. 8.1, 10.1 y Teor. 2.3, NQR v3 Cor. 4.2 sólo en tiempo uno, MQR v3 (4.14)–(4.15), CQR v4 Teor. 1 y el apéndice. `eq:meansvars`, `eq:flatlimits`, `eq:timecov` usan `thm:profiles`, `eq:heightorders` y `eq:spatial`.
- **appendices/90_stationary_law.tex**. `eq:BR` por la sustitución de controles/referee/paisaje.md §7 contrastada en fuentes primarias. CFS v3 (2.9) como antecedente. Prueba por MQR v3 (2.1), (3.1), (3.3), §3.1 y Teor. 3.8, 3.13, NQR v3 Cor. 4.2, FS v3 (1.11), (1.14), Teor. 1.2, Cor. 1.3, Prop. A.1.

- **appendices/91_measurability.tex**. Medibilidad de los supremos en compactos arbitrarios por proyección de cerrados y `eq:cone`. Aclaración tras la revisión de perfiles.
- **sections/00_introduction.tex**. Presentación de los teoremas A–E. Referencias primarias del modelo SBD v1, Growth v1, StBD v3, Surf v3 (discreto) y Sud v1. No se usa ninguna conclusión de esos trabajos como insumo en la demostración.

### Control integral del segundo corte inglés

Copia del 15 de diciembre 12:55 en [historial/articulo_20261215_1255/](historial/articulo_20261215_1255/) con su propia lista de huellas. [Relectura del artículo](controles/relectura_articulo.md) con el control de las implicaciones en §§1–51 y apéndices. La ley conjunta requiere §§47 y 48 tras §46, también para los precios no nulos. La identificación de la ley de Baik–Rains se hace después de la identificación del paisaje. Su eventual rechazo no invalidaría la variacional estacionaria.

### Cotejo de las referencias
[Tabla de las diecinueve claves iniciales y tres atribuciones adicionales](controles/fuentes_externas.md), con versiones y condiciones. En §51 la ley GOE ya no usa la transposición espacial aislada ni los resultados de punto fijo de NQR y MQR. GRSZ v2 se agrega como contexto del problema. Sigue excluida cualquier premisa inédita de OSBD.

### Comprobación de remisiones

[Mapa de remisiones explícitas](controles/remisiones.md) y [script reproducible](herramientas/remisiones.py). Para una lectura en orden se coloca el apéndice B después de §1 y A después de §50, antes de §51. En el tercer corte el Lema A.1 usaba la identificación de §48, independiente de las leyes de §51. [Tercer corte](historial/articulo_20261215_1311/) antes de la revisión transversal. El mapa de remisiones no captura afirmaciones sin cita ni acredita su validez.

La observación de paridad al final de §46 descarta concluir sólo de la igualdad de las transiciones para una entrada incluso bajo orden. §§47–48 emplean la composición entre láminas independientes y la invariancia de la referencia. Los indicadores de incompatibilidad anteriores a la lámina permiten cancelar antes de restringir. Ver controles/verificacion_cruzada.md y REVIEW.md.

En la versión de las 13:55 del 15 de diciembre, el apéndice A invoca BSS B.1(i),(iii) directamente para la reflexión temporal, en vez de la deducción a partir de la convergencia a precio cero. Sigue usando el crecimiento de §41 y el espacio de funciones de §46. A no se usa antes de §51. Ver controles/fuentes_externas.md para la métrica de los hipógrafos de MQR y para las atribuciones clásicas incorporadas.

La demostración final de prop:terminal conserva los insumos (4.5) al doble de parámetro, (4.6), (4.9) y (4.10). En vez de cambiar la intensidad y transferir un evento usa (1.5) en (4.5) para estimar directamente la covarianza con el número de marcas. Es una alternativa local, sin dependencias de §5 ni posteriores.

**Separación de estimaciones en §§36–48.** Se distingue la tasa de potencia para las medias de máximos (37.1), necesaria para (38.9), y la tasa para acoplar el proceso (37.2), suficiente para (41.4). A partir de (41.5) se comparan campos continuos. Primero se prueba cada duración y cada lista fija. Las potencias de la malla se usan después. (48.9) tiene una mejora aditiva y el cambio de ley de las rampas se usa tras la igualdad exacta de (48.1), sin exigir integrabilidad uniforme en la intensidad de la perturbación.

**Corte simultáneo.** Los dos PDF de [las 14:38](historial/articulo_20261215_1438/) comparten numeración de secciones y de fórmulas y se enlazan mediante destinos del documento inglés. En el informe crítico, el cuadro de §1.1 y los apartados 2 a 10 distinguen las dependencias necesarias de las aplicaciones que se podrían retirar. El informe no es premisa del artículo.

Para §§1–13, [hipótesis críticas](controles/hipotesis_criticas.md) contrasta el orden de las elecciones con los márgenes en la conexión, la cota uniforme de franjas y el control de los dos déficits de contacto.

**Identificación autónoma, versión de las 14:56.** `thm:spikes` en §§47–48 sustituye en su prueba interior el uso de `thm:transition` por la hipótesis para listas racionales, que se verifica después en BD por `thm:transition` e invariancia temporal. `eq:onecolumn` es ahora para duración $t-s$. `sub:onesheet` recupera la composición y la reducción a hojas sin una hipótesis de curvatura. En la demostración de `eq:jointSH` la entrada única de `eq:highestdrift` reemplaza `eq:onepatched`. Sólo se comparan $i,k$ para $i<k$ en `eq:incompatible`, incluyendo todas las celdas a distancia admisible de $E_i$ aunque $E_k$ esté lejos. Conservar ambos argumentos con su versión respectiva.

En [hipótesis críticas](controles/hipotesis_criticas.md) se explicitan el orden de límites de §16, la estimación a todas las duraciones y el evento exterior de §22. En particular el límite de dos coordenadas no requiere §19.

La copia para lectura personal queda en [estable_20261215](estable_20261215/) con su [mapa exacto](estable_20261215/controles/remisiones.md). Los textos matemáticos de las 14:56 coinciden en el artículo salvo la colocación del rótulo 48.2. En [CAMBIOS.md](CAMBIOS.md) se detallan los pasos de desarrollo posteriores al corte, incluidos los tres márgenes temporales de (23.1) usados en §27.4.

## Resultado de la verificación posterior a la entrega

La implicación cualitativa $p_C=0\Rightarrow m_C=0$ para las observaciones de §34 se obtiene por renovación en una duración elegida **antes** de mirar los relojes para la pareja fija. Su demostración está en [el control puntual](desarrollo/controles/verificaciones.md) y en el informe crítico de desarrollo. No sustituye `eq:ratioerror` ni es premisa de `thm:mass`. El argumento de §§34–35 sólo necesita las cotas cuantitativas ya escritas. El contraejemplo de falta de dominación antes de la proyección se describe en [el dictamen de contraste](controles/referee/contraste_comparacion.md). Se corrige el **informe**, folio 18, sin consecuencias para A–E.
