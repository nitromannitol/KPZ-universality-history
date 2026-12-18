# BD bilateral · Registro cronológico

## Preparación del 14 de diciembre de 2026

Quedan definidos el modelo, los objetivos y las primeras rutas en GOAL_BD.md. Los cinco antecedentes de noviembre se conservan en PDF y LaTeX. Las propuestas nuevas quedan pendientes de prueba. La primera sesión debe registrar su fecha efectiva y el alcance de las verificaciones.

Para cada entrada posterior indicá fecha y hora, problema, archivo y sección, hipótesis, resultado probado o intento, estado de revisión, objeciones y próximo paso.

## 2026-12-14 18:04:28 -0300 (America/Santiago) · Activación y representación

La carpeta de destino no existía. Se copió con protección contra sobrescritura y se verificó la igualdad. Leídas las cinco notas y las dos inclusiones. La nota 001 v2 §§1–5 demuestra la identidad con dos futuros, masa media uniforme mediante contracción de gradientes y piso logarítmico con coeficiente en función del flujo. Dictamen independiente favorable con precisiones incorporadas sobre silencio, dominación común, traslaciones y muestreo. Regla lateral, plano, recta, lectura vertical ordinaria. §6 reduce la cola a un costo seleccionado. Sigue 002 sobre la forma.

## 2026-12-14 18:06:18 -0300 (America/Santiago) · Concentración preliminar

002 v1 §§1–4 da en borrador concentración alrededor de la media para cualquier pendiente normalizada, sesgo a escala raíz con logaritmo y colas puntuales en direcciones interiores. Por estacionariedad espacial y 001 no necesita equilibrio. En revisión independiente. Sigue probar una restricción a la concentración de los apoyos de la forma.

## 2026-12-14 18:06:33 -0300 (America/Santiago) · Revisión de la base

002 v2 detalla malla y elección de constantes tras el dictamen favorable. Ver revisiones/001.md y revisiones/002.md. Próximo paso 003.

## 2026-12-14 18:09:35 -0300 (America/Santiago) · Coronas de direcciones

003_coronas.md v1 §§1–6 en revisión. Candidata (13) a partir de 002. Se adaptan cruces de JRS a apoyos aproximados, dos conectores a extremos fijos y retorno libre. Se recurre a ocurrencia disjunta sólo para los certificados de las etapas. Sigue 004, construir una sucesión ordenada con pérdidas de Jensen controladas en la rama de forma no constante.

## 2026-12-14 18:12:20 -0300 (America/Santiago) · Árbol de pendientes

003 v1 dictamen favorable comunicado. 004_gradientes.md v1 §§1–4 en revisión. Si g no es constante se construyen secuencias de pendientes que dan testigos de gradientes con radio aleatorio de cola estirada en el plano, sin asumir curvatura. Próximos pasos 003b para continuidad de los apoyos y 005 para influencias.

## 2026-12-14 18:13:57 -0300 (America/Santiago) · Gradientes y variante de corona

004 v1 favorable en revisiones/004.md. Se registró 003b_diferenciabilidad.md v2, con el primer cruce exitoso y un solo conector, mejora a exponente 12 sugerida en revisiones/003.md. Falta segunda lectura independiente. No entra en la ruta principal. Sigue 005.

## 2026-12-14 18:15:30 -0300 (America/Santiago) · Energía para la forma no constante

005_influencias.md v1 §§1–3 propone (27) y (31) por conteo de variación total de las celdas y por el promedio de traslaciones en un único ambiente. En revisión junto con 003b v2. Siguiente problema, tratar la forma constante usando los dos extremos y ventanas seleccionadas con poca variación transversal.

## 2026-12-14 18:16:55 -0300 (America/Santiago) · Prueba candidata de la meta principal

006_constante.md v1 §§1–4, en revisión, logra (36) bajo la hipótesis g constante en todo el interior. El prefactor de la cola positiva de 002 es esencial. Así (31) y (36) dan juntas una candidata sin hipótesis a O(T/log T). Se esperan revisiones de 005, 006 y 003b. Sigue auditar la cadena y estudiar el flujo límite.

## 2026-12-14 18:21:36 -0300 (America/Santiago) · Flujo y revisiones

Dictámenes favorables de 003b v2, 005 v1 y 007 v1, guardados en revisiones/. Incorporadas precisiones de legibilidad sobre bits auxiliares y leyes iguales para pendientes iguales. 007_equilibrio.md v2 §§1–4 da por minimización y contracción la atracción de la ley de pendientes desde el plano y el límite del flujo. En (40) el coeficiente del piso logarítmico pasa a v(0)²/2. Pendiente 006. Sigue integrar la disyunción y ampliar la atracción.

## 2026-12-14 18:23:43 -0300 (America/Santiago) · Primera meta por disyunción

006 revisada favorablemente e incorporadas dos precisiones en v2. (31) y (36) dan sin hipótesis (41), Var(B_T) ≤ CT/log(2+T), sin constante efectiva. 008_disyuncion.md v1 §§1–4 incluye una consecuencia para los dos futuros, extensión de la atracción y la masa predecible (43). Propone (45) según la semilongitud c_* de la zona plana, en revisión global. La adenda A de revisiones/006.md propone un refuerzo bajo forma constante. Sigue intentar contradecirlo por reponderación en tiras estrechas.

## 2026-12-14 18:25:58 -0300 (America/Santiago) · Zona plana y contradicción en el frente

008 v1 §§1–4 dictamen conjunto favorable, incluido el primer objetivo y el piso (45). En 009_frente.md v1 §§1–5 (en revisión) se propone refutar g constante. Con esa hipótesis, mejorar la cota del déficit por una recursión y deducir excesos positivos raros a toda escala de potencia. Elegir entonces una ventana cercana al frente y usar una nueva comparación de probabilidad (52). Las cotas bajo la hipótesis refutada permanecerían sólo dentro de la prueba por contradicción. Sigue completar el traslado de técnicas y estudiar la rama efectiva.

## 2026-12-14 18:29:35 -0300 (America/Santiago) · No constancia revisada

009 v1 recibió dictamen favorable, con dos precisiones incorporadas en v2. La no constancia da sin hipótesis (24)–(31) y c_*<1 en (45), además de una familia no trivial de leyes estacionarias. Los pasos (46)–(51) son sólo de la reducción al absurdo. La reponderación (52) vale por sí misma. Siguiente objetivo, momentos y semilla. Se prepara el consolidado.

## 2026-12-14 18:31:52 -0300 (America/Santiago) · Transferencia y controles finitos

avances/transferencia.md v1 registra fuentes primarias, los cinco antecedentes y pasos válidos e inválidos de cada OSBD. codigo/palabras.py verificó 7186 palabras, 186117 inserciones, la inversión retardada con destino fijo y las tablas de ocho y trece marcas. Estos controles no son estimaciones asintóticas. Sigue compilar y revisar el consolidado.

## 2026-12-14 18:35:53 -0300 (America/Santiago) · Consolidado 1.0

Manuscritos en manuscritos/BD_bilateral.md, .tex y .pdf. Portada con ejemplo de (2), resumen, mapa de pruebas, índice, notas 001 a 009 incluidas 003b y fuentes. codigo/consolidar.py y codigo/verificar.py y comandos en manuscritos/README.md. 39 páginas, 54 etiquetas, controles favorables tras corregir operadores acentuados en la fuente matemática y cortes de página. Sigue la semilla vertical.

## 2026-12-14 18:38:06 -0300 (America/Santiago) · Semilla de dirección interior

010_semilla.md v1 §§1–4 en revisión independiente. Candidata (53) para H^+ con constantes uniformes en compactos de |R(c)|<r_*, lo que cubre la vertical. La inversión retardada (54) permite pasar a la otra orientación temporal para cobrar borrados de la primera mitad. Se mantiene siempre el ambiente original. Sigue intentar todas las normas por la energía (59).

## 2026-12-14 18:41:11 -0300 (America/Santiago) · Candidata de todos los momentos

011_momentos.md v1 §§1–3. Se aplican las estimaciones de influencia a la exponencial con ambos signos y se conserva la parte de aumentos invirtiendo bits en la contribución excepcional. Sobre el apoyo interior, propuesta de cola exponencial a escala S_T. En revisión. Sigue mejorarla por bloques con precios arbitrarios.

## 2026-12-14 18:43:24 -0300 (America/Santiago) · Dos revisiones favorables y bloques

010 v1 y 011 v1 favorables para (53)–(66). 012_bloques.md v1 propone (67)–(71) revelando losas inversas. Para cualquier dato inicial Lipschitz de constante p<r_* y cualquier lista final con diámetro polinómico, se usa la energía a lo largo de la losa para la media condicional. No hace falta equilibrio inicial. En revisión. Sigue penalización de los orígenes de la semilla y mejora del error determinista.

## 2026-12-14 18:45:05 -0300 (America/Santiago) · Perfiles penalizados y presión

013_penalizacion.md v1 §§1–4, en revisión, con (72) para incrementos espaciales de rectas con cualquier margen fijo, penalización de la semilla con error de cola exponencial, control de la presión y propuesta de (76) para el sesgo del plano. 010 v2 precisa las celdas parciales invertidas del borrado. Sigue 014 sobre el extremo inicial y final por separado.

## 2026-12-14 18:46:14 -0300 (America/Santiago) · Concentración de listas

Dictamen favorable 012 v1. Se incorporó en v2 la ampliación comprobada en el dictamen, con cardinal polinómico sin limitar distancias. Con dato inicial y precios aleatorios conjuntamente independientes del ambiente se centra en su media condicional. Sigue 014 para el piso de semilla y 015 para el sesgo puntual.

## 2026-12-14 18:47:48 -0300 (America/Santiago) · Dos ventanas y perfil local

014_piso.md v1 §§1–4 enviado a revisión. Propone (77), coeficiente 2v(r)²/(β−α) para el piso en unidades de log T de la semilla en direcciones que convergen a c con apoyo r=R(c) interior y [α,β]=∂v(r). Se obtuvo localización con error exponencial en la distancia temporal al extremo, mediante (72), y un argumento de equilibrio local. Sigue 015 sobre el sesgo puntual.

## 2026-12-14 18:48:48 -0300 (America/Santiago) · Aclaración de equilibrio y simplificación del sesgo

013 v2 incorpora la objeción de que (72) para el equilibrio exige la ley minimizante o densidad empírica determinista. Las mezclas con igual media no quedan cubiertas. Dictamen favorable para las demás partes. Para 015 se prefiere el método de Monge y la concavidad exacta de la media penalizada, sugerido en la adenda a esa revisión. Alternativa pendiente sin necesidad en el caso Lipschitz, modificar (11) con fracciones λ_j=ε(j+1)^(-2/3), escoger q₂ si deja z_* entre ganadores y q₁ si no para c≥0, reflejando para c<0. Se escapa del compacto a lo sumo en O(λ_j²) por paso y se suma un error O(√(t_j/λ_j)) hasta duración √T. No se usa este intento sin revisar.

## 2026-12-14 18:49:50 -0300 (America/Santiago) · Sesgo puntual en revisión

015_sesgo.md v1 §§1–4 (83)–(87) usa la concavidad exacta en desplazamiento de la media del núcleo con perfil inicial de cono. Se obtiene una candidata O(√t) para el sesgo en semilla y un evento simultáneo para todos los perfiles de una misma constante Lipschitz interior, incluso elegidos a posteriori. En revisión. Próximo, equilibrio y contactos.

## 2026-12-14 18:52:13 -0300 (America/Santiago) · Piso de semilla y espacio de perfiles revisados

014 v1 favorable para (77)–(82) y mejora de (60)–(61), con corolario uniforme añadido en v2. 015 v1 favorable para (83)–(87), con la identidad de la revisión que asegura la medibilidad de (86) en v2. El sesgo es O(√t) tanto en rectas como en semilla para los compactos interiores permitidos. Se integraron 010–015 en la edición 1.1. Próximo, densidad de antepasados y extinción.

## 2026-12-14 18:52:49 -0300 (America/Santiago) · Edición 1.1 verificada

Compilación en tres pasadas con el resumen de plano y semilla, 58 páginas, 19 entradas en el índice y 89 etiquetas. codigo/verificar.py --render favorable, revisión visual de las novedades incluida la redistribución de 014. Sigue 016 por aristas estrictas y energía en los destinos.

## 2026-12-14 18:54:59 -0300 (America/Santiago) · Predicción inversa y aristas

016_antepasados.md v1 §§1–5 en revisión. En equilibrio con pendiente interior, la energía de la diferencia de proyecciones inversas en dos destinos y la monotonía del supremo dan una candidata (89) de tasa t^(-1/3). La suma en destinos de las aristas estrictas por origen aprovecha (57) y (89) para proponer t^(-1/6) de coalescencia, además de extinción. Queda la cuestión de la selección del lugar cuando el pasado es común.

## 2026-12-14 18:57:50 -0300 (America/Santiago) · Comparación de flujos en revisión

017_acoplamiento.md v1 §§1–4 (93)–(98). Por conservación y precio de las correcciones al formar los extremos de dos gradientes, (93) controla la brecha de convexidad en función de la distancia a la comparación ordenada. Se propone atracción de orden (log log T)^(-1/11), y defecto de orden O(D^(-3/2) T^(-1/2)) para apoyos separados D. Hecho condicional adicional bajo cota de potencia para la convexidad. En revisión independiente de 016.

## 2026-12-14 18:59:16 -0300 (America/Santiago) · Coalescencia revisada

Dictamen favorable de 016 v1 para (88)–(92). Sus adendas sugieren una pequeña o uniforme aprovechando la cola de la energía, variación de las respuestas y extinción de perturbaciones finitas. Para 018 se intentará conservar el exponente 1/6, salvo logaritmos, comprimiendo sólo el pasado de la columna modificada como en la técnica unilateral.

## 2026-12-14 19:04:02 -0300 (America/Santiago) · Atracción revisada, extinción en revisión

Dictamen favorable de 017 para (93)–(98), v2 explicita el ajuste para la uniformidad en κ. 018_extincion.md v1 §§1–5 (99)–(104) en revisión. La compresión permite añadir incluso un número variable de marcas con un costo m!(C log t)^m y conservar los demás precios. Próximo, estimar la concentración de Lévy y aislar una contribución gaussiana explícita a la altura mediante funciones de prueba y una deformación de los relojes.

## 2026-12-14 19:05:44 -0300 (America/Santiago) · Anticoncentración en revisión

019_anticoncentracion.md v1 (105)–(109). Prueba de recorte y pesos en los conos para el plano, recta, semilla y entradas arbitrarias. En equilibrio la suma de las respuestas de un recorte de la diferencia de alturas es cero, lo cual permite sumar dos ventanas finales con signos opuestos y el mismo costo por átomo que en una sola. Comienza 020, prueba de funciones características con inclinación compleja, para estudiar una componente normal independiente.

## 2026-12-14 19:09:17 -0300 (America/Santiago) · Extinción y anticoncentración revisadas

Favorable 018 v1 (99)–(104) y 019 v1 (105)–(109). La adenda II de 018 sugiere un cambio de medida para alturas de tamaño logarítmico. 020_componente.md v1 (110)–(116) en revisión. El generador del par de perfil e integral compensada reemplaza la inclinación compleja y sólo requiere dos derivadas, incluso si las alturas centradas no son ajustadas a escala √log T. Próximo, reformular las consecuencias cuantitativas de atracción, mezcla, extinción a altura logarítmica y fluctuaciones estacionarias.

## 2026-12-14 19:11:22 -0300 (America/Santiago) · Edición 1.2 y ruta de contactos

BD_bilateral 1.2 con pruebas hasta 019, 72 páginas, 23 entradas de índice y 111 etiquetas. Compilación y verificación con render satisfactorias. Se normalizaron los dos delimitadores de fórmulas y se limitaron las huellas a los dictámenes publicados. Leídas en densidad fija las pruebas dos_bloques.md, momentos_tiempo.md y momentos_espacio.md. Para r=0 hay un reemplazo de la separación espacial cuantitativa de la actividad, promediar el tiempo terminal de referencia a gran distancia y comparar el crecimiento medio con la semilla vertical. Explorar el intercambio bilateral con las dos orientaciones.

## 2026-12-14 19:13:47 -0300 (America/Santiago) · Componente normal revisada y notas de escalas

Dictamen favorable de 020 v1 para (110)–(116), incluida la comparación conjunta sin ajuste del residuo. La escala es √log T y la aproximación a una convolución en distancia de funciones de distribución. No identifica la ley a escala KPZ. 021_escalas.md v1 en revisión para (117)–(124). Próximo, coste de contactos entre dos destinos sin imponer un orden a sus tiempos.

## 2026-12-14 19:16:31 -0300 (America/Santiago) · Intercambio bilateral en revisión

022_contactos.md v1 §§1–4 (125)–(129). Para cada arista se suman las dos posiciones de la marca real antes de orientar según los valores resultantes. El máximo de comparación estricta salta para ambos sentidos de transmisión. Esto permite proponer la cota de logaritmo al cubo para el potencial con pesos. En 023 se usará directamente la diferencia de potenciales de dos lecturas, y luego se promediará un destino de referencia en tiempos futuros sin exigir una tasa de mezcla.

## 2026-12-14 19:18:28 -0300 (America/Santiago) · Escalas revisadas y primer control uniforme de la corriente en revisión

021 v1 favorable para (117)–(124), v2 precisa los grupos deterministas de lecturas. 023_bloques.md v1 en revisión bajo 022. Se restan directamente dos potenciales en el corte remoto, usando (101) y (104) incluso con distintos tiempos de observación. La estimación espacial |c|Var S_n ≤ C n^{3/2} log(2+n) se emplea con n=⌊|c|t⌋ para proponer (136) uniforme en pendientes interiores. Sigue el promedio temporal remoto en 024.

## 2026-12-14 19:21:28 -0300 (America/Santiago) · Contactos revisados y momento de la corriente en revisión

Favorable 022 v1, incluida orientación al sumar ambos papeles de los operadores y el precio de la marca de llegada. 024_corriente.md v1 (137)–(139) en revisión bajo 023. Propone para cada norma fija de la corriente centrada O(√t log^{3/2} t) sin restricción de velocidad. En 025 se comparará un óptimo que nace a la derecha del origen con el mismo óptimo desde la entrada ordenada del equilibrio a pendiente cero, reteniendo la penalización de forma v(0)−g(d).

## 2026-12-14 19:22:57 -0300 (America/Santiago) · Comparación espacial en revisión

025_espacio.md v1 (140)–(146) bajo (137). Para una ruta desde x≥0 se usa el orden inicial de los equilibrios ν^r y ν^0, que acota el signo difícil por dos corrientes y el equilibrio a pendiente cero. Si x<0 se usa un cruce por cero con tiempo libre. Resultado propuesto para cada norma fija, máximo espacial ≤ C(√(n/d) log^{3/2}(2+n/d)+n(v(0)−g(d))/d) y cota sin penalización en la secante d_r para r no nula. Próximo, integración editorial y cuantiles conjuntos.

## 2026-12-14 19:24:13 -0300 (America/Santiago) · Corriente uniforme revisada

Dictámenes favorables de 023 y 024. Resultado firme (137), ||J_0(t)−v(r)t||_q ≤ C_q√(1+t) log^{3/2}(2+t) en cada norma fija, uniformemente en compactos interiores de pendientes sin excluir cero. Se pasa a 026, proyección normal conjunta con grupos de extremos que se distinguen según su distancia a distintas potencias de T, extendiendo la adenda de 020. Queda 025 en revisión.

## 2026-12-14 19:27:19 -0300 (America/Santiago) · Momentos espaciales revisados y proyección conjunta en revisión

Favorable 025 v1, en v2 se explicitan los relojes auxiliares en el redondeo hacia arriba. 026_conjunta.md v1 para una familia finita de lecturas y sus grupos a distintas escalas de separación en revisión. La edición 1.3 compilada hasta 024 tiene 88 páginas, 28 entradas de índice, 141 etiquetas, controles y render favorables. Próximo, controlar la atracción en cada pendiente no nula mediante la longitud de los intervalos de monotonía entre dos campos de alturas.

## 2026-12-14 19:29:22 -0300 (America/Santiago) · Atracción para equilibrios en revisión

027_atraccion.md v1 §§1–4 (154)–(158). Al descomponer en bloques diádicos cada tramo de monotonía se retienen los momentos de (141) aun con una partición elegida por los dos perfiles. Las tasas propuestas en compactos sin pendiente cero son t^(−1/11) y t^(−2/11), salvo logaritmos, para la distancia media y la coalescencia. También primera discrepancia y condición necesaria o(√n) para la segunda norma del máximo sobre una cara. Próximo, una comparación determinista de la variación por un número dado de tramos entre el dato inicial y el final, para incluir la recta.

## 2026-12-14 19:32:38 -0300 (America/Santiago) · Proyección conjunta revisada y variación en revisión

Favorable 026 v1 (147)–(153), con varios exponentes de separación de extremos y ley conjunta sin ajuste del residuo. 028_variacion.md v1 en revisión, proyección de la variación con número fijo de tramos sobre las alturas iniciales. En 029 se pasa a pruebas de exceso de corriente para lograr colas superpolinómicas a escala √t log² t. Objetivo siguiente, réplicas de perfiles afines en franjas disjuntas y cota de varianza t^{2/3} salvo logaritmos para casi toda pendiente, separando el coste de la vertical.

## 2026-12-14 20:30:04 -0300 (America/Santiago) · Atracción desde perfiles revisada y coste localizado

Favorable 027 v1 para (154)–(158) y favorable 028 v1, v2 precisa la segunda entrada estacionaria. 029_excesos.md v1 (164)–(167) en revisión, cola de corriente y perfil a coste log² a alta probabilidad. Próximo, 030 adapta franja.md y replicas.md de la línea de densidad fija usando una dirección común en varios precios cercanos, con la oscilación espacial de 025. Apunta a escala t^(1/3) log² t para toda pendiente no nula con contacto superior cuadrático de v, permitiendo curvatura cero.

## 2026-12-14 20:33:00 -0300 (America/Santiago) · Colas revisadas y franjas en revisión

Favorable 029 v1 (164)–(167) por localización de las pruebas de exceso y recurrencia temporal. 030_franjas.md v1 (168)–(174) en revisión. Se mueve la pendiente en los sufijos, se domina el coste del recorrido por un máximo en una franja y se comparan dos ambientes que reutilizan las mismas marcas en las franjas disjuntas. Se propone una recurrencia en tres pendientes para la oscilación a velocidad fija c y la localización simultánea de óptimos de recta o equilibrio. Próximo, iterar en pendientes y contrastar la cota de los momentos con la inserción a lo largo del tubo.

## 2026-12-14 20:34:15 -0300 (America/Santiago) · Cota de varianza típica en revisión

031_pendientes.md v1 (175)–(181). Por iteración de (169) con centro de velocidad común se propone ||W_T−Tv||_p y ||X_r(T)||_p ≤ C T^(1/3) log² T bajo contacto superior cuadrático de v en la pendiente r y (168) en un entorno. Incondicional para casi toda pendiente en Lebesgue, con constante controlada por la raíz cúbica de la función maximal de v′′ como medida, integrable al cuadrado sobre compactos separados de cero. Queda la vertical fuera de la conclusión a.e. Próximo, cota opuesta desde (174).

## 2026-12-14 20:37:45 -0300 (America/Santiago) · Iteración de alcance acotado y paso a semilla

031 dictamen favorable bajo 030 pendiente. 032_apoyos.md v1 en revisión para (182)–(187). La malla con paso reducido a la mitad mejora log^8 a log^6 en el piso cúbico. Para 033 se elige el lado más ancho δ del subnivel Δ_r(±δ)=(T^{1/3} log² T)/T y se usa la recta en su punto medio. Esto localiza el origen a radio B/δ. En la losa invertida se comparará con equilibrios de pendiente a distancia Aδ escogidos donde la medida de v′′ tiene maximal controlada. La ganancia de la tangente controla cuadráticamente el cambio de velocidad de ese comparador aunque el otro lado del subnivel sea mucho más corto.

## 2026-12-14 20:40:08 -0300 (America/Santiago) · Cota típica de varianza y módulo de apoyo revisados

Dictámenes favorables 030, 031 y 032. Firmes (169), (178)–(181) y (184)–(187) en su alcance. Para casi toda pendiente interior en Lebesgue las dos varianzas de (178) están entre c_r T^(1/3)/log T y C_r T^(2/3) log^4 T. Para compactos separados de pendiente cero la convexidad de v admite el piso cúbico con pérdida log^6 y R es 1/2 Hölder salvo log^3. No se ha excluido ninguna cara interior adicional.

## 2026-12-14 20:44:51 -0300 (America/Santiago) · Semilla en revisión y dos propuestas

033_semilla.md v1 (188)–(196) en revisión para el paso a H^+ en direcciones v′(r) de pendiente típica. Usé el lado más largo del subnivel y comparadores en puntos de maximal controlada. La adenda a 030 propone una vía para contacto Hölder de exponente arbitrario. La adenda a 032 propone un piso y una anticoncentración para las sumas espaciales por franjas disjuntas. Próximo, aislar las dos extensiones y estudiar colas exponenciales del máximo recto.

## 2026-12-14 20:45:46 -0300 (America/Santiago) · Transferencia a semilla revisada

033 con dictamen favorable. En v2 se explicita en (195) la restricción |n|≤T para los tiempos acotados. (196) extiende al BD de semilla el intervalo de exponentes de varianza en c=v′(r) para Lebesgue casi toda pendiente interior. Se pasa de (188) al contacto de orden 1+α, 0<α≤1, tomando M efectivo proporcional a h^{α−1}. Revisar junto con el módulo en los dos extremos propuesto por el dictamen de 033.

## 2026-12-14 20:47:57 -0300 (America/Santiago) · Edición 1.4 verificada

Actualizados Resumen, Mapa, transferencia y fuentes integradas Markdown y LaTeX hasta 033 v2. PDF de 120 páginas, 37 capítulos y 198 fórmulas numeradas. Tres corridas de pdfLaTeX, pypdf con huellas e índice, render y paneles, enumeración de palabras y comprobación SHA-256 favorables. Próximo, 034 para rugosidad espacial, 035 sobre el premio de un intervalo arbitrario en una franja mediante subintervalos diádicos y reinicios, con aplicación a la presión.

## 2026-12-14 20:49:02 -0300 (America/Santiago) · Rugosidad y varias lecturas en revisión

034_rugosidad.md v1 (197)–(201) en revisión. Los rellenos de franjas disjuntas permiten condicionar en la entrada y multiplicar las cotas por inserciones para intervalos sobre un árbol de diferencias de altura. Se propone un piso matricial de orden 1/μ([r−h_n,r+h_n]) para h_n=A log^{3/2}(2+n)/√n. Próximo, intervalos arbitrarios en una franja y presión.

## 2026-12-14 20:51:38 -0300 (America/Santiago) · Premios de intervalos arbitrarios en revisión

035_intervalos.md v1 (202)–(207) en revisión. Se propone una cola exponencial a escala B del supremo de premios centrados de cualquier duración y con un extremo en una celda, incluida una penalización positiva hD del desvío. Se descompone el tiempo en intervalos diádicos y se ordenan los cobros con paradas al recorrer cualquier número de celdas en las dos direcciones. Próximo, 036 sobre presión y desviación superior.

## 2026-12-14 20:53:15 -0300 (America/Santiago) · Presión a pequeña intensidad exponencial en revisión

036_presion.md v1 (208)–(213) en revisión con 035. Al componer los núcleos entre celdas móviles se propone una cota O(λ³ log^6(1/λ)) para el exceso de presión en pendientes típicas. Para la desviación superior, exponente 3/2 con escala T^{1/3}log². El desvío de competidores con déficit s² a radio s propone una cola cúbica. Queda el desvío inferior del máximo. Próximo, 037 para regularidad del núcleo en ambos extremos.

## 2026-12-14 20:54:39 -0300 (America/Santiago) · Primer piso espacial de potencia revisado

034 v1 dictamen favorable para (197)–(201). En casi toda pendiente interior varianza de S_n al menos c_r √n/log^{3/2}(2+n). Las adendas proponen sumar franjas a distintas edades, quitar el coste del número de destinos y avanzar en predicción lineal. 037 y 038 en preparación para el núcleo.

## 2026-12-14 20:55:58 -0300 (America/Santiago) · Intervalos revisados y módulo en revisión

035 favorable para (202)–(207). Su adenda propone una mejora relacionada con (212). 037_extremos.md v1 (214)–(218) en revisión para el módulo en ambos extremos de semilla y el contacto de exponente 1+α. Próximo, comparar el núcleo completo en ventanas pequeñas con dos equilibrios independientes, uno en el sentido inverso con la transformación B de la última marca.

## 2026-12-14 20:57:03 -0300 (America/Santiago) · Presión y desviación superior revisadas

036 v1 dictamen favorable para (208)–(213). En casi toda pendiente interior la presión excede λv en O_r(λ³ log^6(1/λ)). Cola superior de tipo exp(−a x^{3/2}) hasta el cruce con la cota exponencial, con x medido en T^{1/3}log²T. Se mantiene (75) en la vertical. Adendas a 035–036 sugieren log adaptativo a la desviación e intervalos arbitrarios a todo nivel.

## 2026-12-14 20:58:58 -0300 (America/Santiago) · Dos perfiles independientes en revisión

038_independencia.md v1 (219)–(229). Una identidad de trasposición transforma el perfil en el origen por la aplicación simultánea de la lista de tres precios. Separando la losa en dos se propone una aproximación exacta con alta probabilidad del campo de diferencias en cajas de extremos de ancho o(T^{1/6}/log^{7/2} T) por dos equilibrios independientes, uno transformado. Próximo, proyección sobre la respuesta lineal y predicción de gradientes.

## 2026-12-14 21:03:23 -0300 (America/Santiago) · Continuidad revisada y proyección en revisión

037 v1 dictamen favorable a (214)–(218). Adenda A.1–4 propone paso del sesgo a los gradientes mediante variación de Monge, incluso en vertical. 039_proyeccion.md v1 (230)–(238) en revisión. Se propone sumar las contribuciones de edades distintas a la varianza y un piso logarítmico para la predicción lineal de un bloque desde un solo lado, incluido cero. Próximo, 040 con el argumento de promediación de 037.

## 2026-12-14 21:06:03 -0300 (America/Santiago) · Dos extremos revisados y paso a la vertical en revisión

038 v1 favorable para (219)–(229). 040_sesgo_local.md v1 (239)–(244) en revisión. Da el acoplamiento con error C l δ0 para δ0 mayor longitud del subnivel del error de la tangente a altura T^{-1/2} o B/T con (188). En vertical δ0=ψ(T^{-1/2}), ψ inversa de v−v(0) en pendientes positivas. Próximo, 041 para predicción no lineal con un lado, separando los relojes por el cono o por las franjas, y 042 independencia del ancla según adenda a 038.

## 2026-12-14 21:08:50 -0300 (America/Santiago) · Predicción lineal revisada y experimento con información exterior

039 v1 dictamen favorable. (237) piso c log(1+n) para la predicción lineal de S_n desde un solo lado, y (238) piso de potencia al usar ambos lados bajo (176) y (168). 041_puente.md v1 en revisión para la varianza condicional media y la probabilidad de acierto del mejor predictor de la altura en n desde todas las alturas en i≤0 e i≥2n ancladas en cero. Se conservan la pendiente cero y los dos extremos exteriores en (245).

## 2026-12-14 21:10:16 -0300 (America/Santiago) · Atracción vertical y separación en ventanas revisadas

040 v1 dictamen favorable a (239)–(244). En particular E|η_0^plano(T)−η_0^eq(T)| y error de corriente media ≤Cψ(T^−1/2), ψ(u)=sup{z≥0:v(z)−v(0)≤u}. En semilla vertical el campo de diferencias en las dos ventanas de extremos se acopla con dos perfiles independientes con fallo ≤ C l ψ(T^−1/2). Adenda propone evolución durante ventanas temporales enteras. Próximo, 042 usar comparación desde el mismo extremo para recortar las dos ventanas sin separación al medio.

## 2026-12-14 21:11:40 -0300 (America/Santiago) · Ventanas de tiempo en revisión

042_ventanas.md v1 (250)–(253) en revisión, tanto para el plano como para el núcleo con dos ventanas completas de tiempo y espacio. Próximo, 043 para separar el ancla respecto de esas observaciones en semirrectas de la función de distribución. Extender en la vertical y en pendientes típicas.

## 2026-12-14 21:14:28 -0300 (America/Santiago) · Separación por umbrales escrita

043_ancla.md v1 (254)–(259) enviada para lectura después de 041. Se propone independencia del ancla en umbrales arbitrarios y cualquier evento local de espacio y tiempo. Para ventanas fijas incluye el plano y la semilla vertical. Para pendientes típicas la ventana llega a o(T^{1/9}log^{−13/3}T), con recorte de un extremo por vez en (259). No afirma variación total en el ancla.

## 2026-12-14 21:17:48 -0300 (America/Santiago) · Predicción no lineal y ventanas temporales revisadas

041 y 042 favorables para (245)–(253). El experimento condicionado en alturas exteriores, incluida la diferencia entre las dos puntas, preserva un piso de varianza con constante v(r)^2/|∂v(r)| en unidades de log n. Ventana de tiempo del plano con error C(|J|+b)ψ(T^−1/2) para la trayectoria completa. Las adendas a 041 plantean una versión casi segura y una componente normal condicional. Se explora un desplazamiento espacial en un corte para atacar (168) sin velocidad distinta de cero.

## 2026-12-14 21:22:52 -0300 (America/Santiago) · Traslación integrada y un signo refutado

044_traslacion.md v1 (260)–(263) en revisión. Se traslada el perfil estacionario una columna en un corte. La combinación de respuestas con signo tiene como integral temporal la varianza de dos bloques salvo constantes y un coste local acotado. Un control logarítmico por pareja sería suficiente para la varianza espacial, sin factor de velocidad. El signo local falla ya con la palabra de codigo/trasladar.py. Queda abierto cómo estimar la contribución con dos perfiles y el mismo futuro.

## 2026-12-14 21:24:37 -0300 (America/Santiago) · Separación central revisada

043 v1 favorable para (254)–(259). Para el plano y la semilla vertical en ventanas fijas los incrementos convergen en variación total a las observaciones de equilibrio indicadas, con separación uniforme en los umbrales de la altura central. En pendientes típicas se obtienen ventanas de potencia mediante (259). Queda abierta la variación total conjunta. Consolidación 1.5 en curso.

## 2026-12-14 21:28:04 -0300 (America/Santiago) · Edición 1.5 verificada

Consolidado hasta 043. Índice en dos páginas por grupos de resultados, Resumen, Mapa, Markdown, LaTeX y PDF actualizados. Salida de 153 páginas, 47 capítulos y 261 etiquetas. Controles de compilación, render, paneles, palabras e integridad SHA-256 favorables. Próximo, identidad de pares de discrepancias de los equilibrios ordenados en el bilateral, donde hay movimiento simultáneo en sentidos opuestos.

## 2026-12-14 21:32:56 -0300 (America/Santiago) · Frecuencia de adelantamientos y pendiente vertical

044 favorable para (260)–(262), (263) condicional y refutación de signo. En su adenda se reduce a horizonte polinómico por (161). 045_pares.md v1 (264)–(272) pendiente de revisión. Tres equilibrios ordenados en los mismos relojes, la densidad de pares que cambian orden por unidad de tiempo es el producto de las densidades de clases por la diferencia de velocidades secantes, contando el salto simultáneo sólo una vez. Una ventana con dos clases en el orden correcto da una cota inferior para v(h)−v(0) mediante coalescencia. Pendiente justificar probabilidades de potencia a escala polinómica.

## 2026-12-14 21:40:32 -0300 (America/Santiago) · Actualización simétrica y movimiento efectivo

046_vecinas.md v1 (273)–(281) enviada a revisión. Lh_i=max(h_i,h_{i−1}−1) entrelaza U_i con la matriz simétrica de dos alturas V_i. En m_i=(Lh)_{i−1}−(Lh)_i la transferencia a ambos lados depende sólo del sitio. Para dos equilibrios ordenados, una unidad elegida con ponderación por el número local tiene entre t/4 y t pasos en media, incluso con velocidad secante cero. Sigue el problema de los retornos. Se documentan (280)–(281) y el ensayo finito en anillo de codigo/covarianza.py, sin extrapolar el signo.

## 2026-12-14 21:44:55 -0300 (America/Santiago) · Cruces revisados y selección de un precio cercano

045 favorable para (264)–(272). Su adenda propone pasar de log log a log para el módulo de R y será evaluada aparte. Para el módulo temporal del núcleo, el recorte en (259) se extenderá comparando a un precio q obtenido en el primer subnivel que duplica lentamente y estimando el tramo corto a otro precio z. La localización global a radio Q controla la sustitución sin cota cuadrática inferior.

## 2026-12-14 21:47:05 -0300 (America/Santiago) · Cota temporal en todo el horizonte escrita

047_tiempo.md v1 (282)–(288) en revisión. Propuesta de exponente 1/[2(1+α)] a escala de tiempo T, con (168) y masa μ([r−h,r+h])≤C h^α. A α=1 da 1/4 para casi toda pendiente interior sin piso cuadrático, y 1/3 si D=δ/h acotado. Próximo, el módulo del núcleo en cuatro variables y localización uniforme de óptimos.

## 2026-12-14 21:48:11 -0300 (America/Santiago) · Movilidad revisada y aplicaciones del recorte temporal

046 favorable para (273)–(281), simulación reproducida también con enteros de 64 bits. Su adenda mejora a t/3 y amplía la desigualdad de parejas a coexistencia en cualquier orden mediante una partición en intervalos sin defectos. En preparación el módulo de cuatro variables y el control transversal uniforme para todos los óptimos en ventanas de extremos de escala Q y tiempo proporcional a T.

## 2026-12-14 21:50:28 -0300 (America/Santiago) · Cuatro coordenadas temporales y espaciales

048_cuatro.md v1 (289)–(290) en revisión supuesta 047. Módulo en las dos posiciones, los dos tiempos y ajuste de las interpolaciones en el cubo. La caja se toma de anchura Q=B/δ y tiempos de longitud T/8 en cada extremo. Próximo, estimar simultáneamente la desviación y la variación de todos los óptimos eligiendo una pendiente según el número de tramos disjuntos.

## 2026-12-14 21:52:52 -0300 (America/Santiago) · Desvío simultáneo a escala de todas las duraciones

049_recorridos.md v1 (291)–(295) en revisión. El cambio de precio según la duración da módulo transversal de exponente 1/(1+α) a escala R=B/h y localización simultánea Q=B/δ si ambos extremos están en la ventana. Para los recorridos sólo se usa la pérdida respecto de la tangente. Al sustituirla por la del óptimo se usa (289). Próximo, variaciones controlando las salidas con paradas de Poisson.

## 2026-12-14 21:55:42 -0300 (America/Santiago) · Módulo temporal y núcleo revisados, variaciones escritas

047 v1 y 048 v1 favorables para (282)–(290), con referencia adicional a 002 v2 §4 para (10). Ajuste de las interpolaciones del núcleo en el cubo normalizado de dos posiciones y dos tiempos de 048, con exponente temporal inferior a 1/4 y espacial inferior a 1/2 en casi toda pendiente interior. 050_variaciones.md v1 (296)–(301) en revisión. Se proponen cotas de las sumas de módulos de desplazamiento y peso centrados sobre cualquier familia de n tramos disjuntos, respectivamente R n^{1−2θ} y B n^{1−θ} por una variable de cola exponencial más el déficit. En pendientes típicas implica variaciones de orden p>3/2 y q>3.

## 2026-12-14 22:00:09 -0300 (America/Santiago) · Desvío revisado

049 v1 favorable (291)–(295). La cota en términos de pérdida afín tiene factor aleatorio con cola exponencial. En la caja de 048, para todos los óptimos, se conservan todas las normas fijas. En la aplicación de (294) el umbral se toma con la longitud redondeada. 050 sigue en revisión. El control de edición hasta 048 pasó sin advertencias. Se prepara el cierre 1.6 al término de la revisión.

## 2026-12-14 22:01:32 -0300 (America/Santiago) · Variaciones revisadas

050 v1 favorable para (296)–(301). En particular para casi toda pendiente interior las variaciones de posición a orden p>3/2 y de premio a q>3 están acotadas en todas las normas tras normalizar por R y B. Las cotas valen para tramos arbitrarios en todos los óptimos de la caja de 048. En el Mapa consta la convención de cortes del dictamen. Edición 1.6 a control de compilación y render.

## 2026-12-14 22:04:23 -0300 (America/Santiago) · Cota logarítmica escrita

051_logaritmo.md v1 (302)–(308) en revisión. Conectores sobre las direcciones de la corona a coste proporcional a la variación de la pendiente, con grado inicial fijo de la malla. De ser correcta, la propuesta da error O(log^{−γ} T) para el gradiente del plano y la velocidad media instantánea, uniformidad en ventanas de ancho o(log^γ T) y cota de rugosidad espacial O(n/log^γ n) en toda pendiente interior.

## 2026-12-14 22:04:57 -0300 (America/Santiago) · Edición 1.6 verificada

Notas 001 a 050 y 003b, resumen, mapa y apéndice actualizados. Índice en tres hojas con notas numeradas. Manuscrito de 177 páginas, 54 capítulos, 303 etiquetas. Se verificaron las palabras, la compilación, la estructura del PDF y los paneles de las páginas nuevas, y las huellas SHA-256 después de terminar las adendas de revisión. La nota 051 queda separada hasta dictamen.

## 2026-12-14 22:08:25 -0300 (America/Santiago) · Módulo de una sola potencia del logaritmo

051 v1 favorable (302)–(308), incluido el argumento de prolongación de tiempos libres y el cambio de tasa. Al usar la perturbación se toma m≤1 para radios pequeños por continuidad uniforme de R. Se reduce el coste de atracción del plano en vertical y el error de velocidad a O(log^{−γ} T), con γ pequeño no optimizado. Sigue la distribución espacial de las pendientes que producen discrepancias bajo los mismos relojes.

## 2026-12-14 22:11:27 -0300 (America/Santiago) · Dos losas para las pendientes de salto

052_pendientes.md v1 (309)–(316) candidata en revisión. Para un separador fijo entre clases de discrepancias, las dos expresiones de (88) dan una estimación conjunta para los adelantamientos pasados y futuros. La propuesta implica equivalencia entre las intensidades de pares distintos en dos o más sitios y Lebesgue en el triángulo. Se estudia el diámetro de las pendientes presentes, la segunda diferencia vertical y la tasa de pasos en la regla transformada.

## 2026-12-14 22:15:41 -0300 (America/Santiago) · Transferencia bajo el peso de contactos

Se inicia 053–056 a partir de forma/testigos.md, aristas.md y difusivo.md de densidad fija. Objetivo local (176) en r y (168) con margen. Para q a distancia N^{−ε}, las estimaciones de aristas hasta antigüedad N sólo requieren tubos sublineales en losas de longitud acotada por una potencia pequeña de N. El coste para déficit superior se absorbe con un peso polinómico alto, usando la masa bruta de las aristas. Se evita así suponer regularidad de v en todas las pendientes de una vecindad.

## 2026-12-14 22:19:01 -0300 (America/Santiago) · Dictamen de 052 y selección ponderada

052 v1 favorable (309)–(316), precisión de cero interior en (315). Ver adenda con mejoras a revisar. 053_testigos.md v1 (317)–(322) en revisión. Se acota el coste de retroceder un corte elegido por los precios futuros y el déficit, y se comparan rectas de horizontes crecientes usando el piso (184). Las cotas (319)–(322) se proponen también para una pendiente vecina q con s|q−r|≤1, con regularidad superior en r únicamente.

## 2026-12-14 22:22:02 -0300 (America/Santiago) · Coste de contactos sin logaritmos en revisión

054_aristas.md v1 (323)–(330) en revisión con dependencia de 053. Los ganadores de las dos clases por nivel, en caso de no haber aumentado su puntaje, fuerzan un camino disjunto en una mitad. Se proponen dos cambios de tasa para aislar las rutas y luego pagar cada arista por una subida de un máximo de clase. La medida de contactos tendría cola exponencial de la actividad y la cantidad de antecesoras, uniformemente hasta edad N para pendientes a distancia N^{−ε}.

## 2026-12-14 22:23:52 -0300 (America/Santiago) · Pruebas ponderadas revisadas y cota de corriente

053 v1 favorable (317)–(322). Se deja explícita la necesidad de fijar la lista por Mecke antes de aplicar (322) a cajas elegidas por un óptimo, tratada en 054 §§3–5. 055_difusion.md v1 (331)–(334) en revisión bajo (330). Se propone la cola exp(−c√x) para la corriente en unidades √T con un error U^{−A} eliminable en r, todas las normas del máximo y, fuera de cero, la cota espacial sin logaritmos. 054 sigue en revisión.

## 2026-12-14 22:27:47 -0300 (America/Santiago) · Contactos y cotas difusivas verificados

054 v1 favorable para (323)–(330), con las listas de marcas usadas y el control de conteos en el ambiente completo. 055 v1 favorable para (331)–(334) con ese insumo ya revisado. Se conserva la dependencia del horizonte en la pendiente vecina y el requisito de estar fuera de cero para el paso espacial. 056 en desarrollo para las cotas sin logaritmos a escala característica.

## 2026-12-14 22:30:28 -0300 (America/Santiago) · Escalas puras a pendiente típica escritas

056_potencias.md v1 (335)–(341) en revisión. Se usan radios de inclinación locales y (333) en intervalos de tamaños polinómicos con pendiente variable. Se propone el piso cúbico sin logaritmos en esas pendientes y, para Lebesgue casi toda pendiente interior, varianzas entre c_r T^{1/3} y C_r T^{2/3} para recta, tránsito y semilla. Para seguir hacia la cota integrada se analizará la dependencia en M(r) de (179).

## 2026-12-14 22:33:18 -0300 (America/Santiago) · Varianzas en pendientes típicas verificadas

056 v1 favorable (335)–(341) para los precios y direcciones indicados, con piso cero sólo en la lectura de semilla. La cota superior ya es C_r T^{2/3} y el piso c_r T^{1/3} en casi toda pendiente interior. 057_integracion.md v1 (342)–(345) en revisión. Propone costes √p(p+log(2+M))^{3/2} para los máximos y M^{1/3}log²(2+M) para las escalas típicas, con M la maximal de v″. Se busca el control integrado de los momentos de orden p<3.

## 2026-12-14 22:37:56 -0300 (America/Santiago) · Dos colas propuestas y prueba de edición

058_colas.md v1 (346)–(353) en revisión con insumos 055–056. Bisección temporal del déficit, la falta de acceso en cada hija se cubre al nivel de su madre. Se propone exponente 3/2 para ambas colas de la altura a escala T^{1/3}, presión cúbica por arriba y desvíos de óptimos con cola cúbica en el rango sublineal a escala T^{2/3}, para casi toda pendiente. Referencia temática consultada Ganguly y Hegde, arXiv:2007.03594. La edición de prueba hasta 056 compiló y tiene 203 páginas y 343 etiquetas. 057 sigue en revisión.

## 2026-12-14 22:42:16 -0300 (America/Santiago) · Integral de la varianza verificada

057 v1 favorable (342)–(345) en los compactos separados de cero. (345) da O(T^{p/3}) integrado para p<3, incluidas las tres lecturas en p=2. La adenda A de revisiones/057.md propone una suma de intervalos pesados para p=3 con logaritmos. Se trabajará primero con franjas de ancho fijo en cada losa y un abanico de caminos para reforzar la cola inferior sin piso cuadrático.

## 2026-12-14 22:43:55 -0300 (America/Santiago) · Dos colas verificadas y prueba de franja

058 v1 favorable para (346)–(353), colas de exponente 3/2 para casi toda pendiente en desviaciones sublineales, presión a lo sumo cúbica sobre la tangente para esas pendientes y desvíos con exponente tres. Adenda al dictamen para considerar a escala Q. 059_franjas.md v1 (354)–(359) en revisión, control del déficit restringido mediante bisección con accesos largos asegurados.

## 2026-12-14 22:45:40 -0300 (America/Santiago) · Abanico de caminos sin piso cuadrático

060_abanico.md v1 (360)–(367) en revisión, dependiente de 059. Propuesta de cola inferior acotada por C exp(−d min(a³,aT^{1/3})) a escala T^{1/3} en Lebesgue casi toda pendiente interior. Los tramos cercanos a los dos extremos se acortan según (363) para permitir k corredores disjuntos aun si Q es pequeña. La rama lineal se alcanza al congelar el destino. No se demuestra el piso de la probabilidad en la rama cúbica.

## 2026-12-14 22:49:46 -0300 (America/Santiago) · Franja verificada y módulo en revisión

059 v1 favorable (354)–(359). Para (356) la referencia a (10) es 002 v2 §4. Sus adendas proponen la ley de acceso a franjas móviles y una cota más precisa para el premio restringido. 061_nucleo.md v1 (368)–(372) en revisión para el módulo en cuatro variables sin pérdidas logarítmicas, con mejora adicional por duplicación unilateral. La compilación de prueba hasta 058 dio 209 páginas y 355 etiquetas sin advertencias. Próxima cuestión, la alternativa entre tangente cuadrática no degenerada y curvatura cero en una pendiente típica.

## 2026-12-14 22:51:34 -0300 (America/Santiago) · Cola inferior verificada

060 v1 favorable para (360)–(367), con 059 revisada aparte. Para casi toda pendiente interior, la pérdida de aT^{1/3} se acota por C exp(−d min(a³,aT^{1/3})). En la rama lineal con aT^{1/3}≤εT hay la inversa salvo constantes. El exponente cúbico es sólo cota superior de la probabilidad. Las pruebas de palabras e intercambio siguen favorables. La primera compilación hasta 060 se renderizó en 214 páginas. Se reajustan dos finales cortos y se actualizarán las huellas tras completarse el dictamen de 060. Su adenda propone un argumento para la tasa de desviaciones negativas grandes en vertical.

## 2026-12-14 22:55:51 -0300 (America/Santiago) · Módulo verificado y presión negativa vertical en revisión

061 v1 favorable (368)–(372), con la precisión de que se usa el factor P(fallo)^{1/(2m)} al aplicar Cauchy en norma m y el argumento de (333) se aplica a la distancia real. 062_silencio.md v1 (373)–(378) en revisión. Para el plano original y la semilla vertical se propone presión negativa exacta min(λ v(0),1) con error en el logaritmo O(T^{3/4}log^{−1/4}T). El argumento con ambas semirrectas aplicadas tras la última espera permite estimar la propia duración del silencio condicionada en el déficit. La edición 1.7 hasta 060 tiene 212 páginas, 64 capítulos y 369 etiquetas verificadas. Se completaron compilación, render, corrección de dos finales y huellas.

## 2026-12-14 23:00:56 -0300 (America/Santiago) · Grandes déficits del plano verificados

062 v1 favorable (373)–(378). Para una pérdida x entre 0 y v(0)T el logaritmo de la probabilidad es −x/v(0)+O(E_T), E_T=T^{3/4}log^{-1/4}(2+T), para el plano y la semilla vertical. Condicionalmente el último silencio es x/v(0)+O_p(E_T). 063_rectas.md v1 (379)–(386) en revisión para la estimación en compactos de direcciones interiores y la presión negativa de las rectas. Falta decidir si el frente y el silencio dan toda la presión a precios grandes. Siguiente paso, amplitud de la presión negativa y ley en el condicionamiento.

## 2026-12-14 23:04:11 -0300 (America/Santiago) · Prefactor y corredores de desplazamiento común

064_espera.md v1 (387)–(393) en revisión. Se propuso una representación exacta para alturas finales bajas y para las leyes con parámetro superior al crítico. En el trabajo sobre 063 llegó una vía para cerrar (383). El dictamen sugiere trasladar en cada losa los k sitios por el mismo desplazamiento limitado por el menor de sus alcances de Poisson. Con esto la ralentización se paga una sola vez y no se pierden las rutas de mal premio. Para la tasa de déficit, usar los precios sucesivos crecientes en la exploración hacia atrás y sumar por partes. Adenda de 062, para revisar, sobre mejora a T^{2/3}log^{-1/3} del resto en vertical.

## 2026-12-14 23:07:47 -0300 (America/Santiago) · Desviaciones de las rectas y fórmula propuesta

063 v1 favorable (379)–(386). Se obtienen el exponente lineal uniforme sobre compactos de direcciones para grandes pérdidas y los dos intervalos de la presión. El argumento de desplazamiento común de su adenda A se desarrolló en 065_presion.md v1 (394)–(398), en revisión. Se propone presión exacta min(1,min_{0≤q≤r} λv(q)+1−exp(−λ(r−q))) para r≥0 y por simetría. Se añade el control del error a tiempo finito de orden T^{5/6} en compactos y T^{3/4} en compactos interiores, mediante una apertura al más rápido de ambos lados y la erosión (11) cerca de la frontera. Próximo paso, obtener la tasa exacta de las desviaciones lineales de la recta.

## 2026-12-14 23:09:30 -0300 (America/Santiago) · Alturas bajas verificadas e idea para la tasa de semilla

064 v1 favorable (387)–(393) para los niveles fijos, la espera y las leyes por encima del parámetro crítico. Para imponer un desplazamiento de semilla, se propone tomar en cada losa el alcance mínimo sobre todos los puntos de partida posibles. La unión sobre esos puntos es polinómica. Se eligen después las velocidades de las losas para que sumen el desplazamiento exacto, penalizando sólo una fracción pequeña de losas sin garantía simultánea de premios entre k sitios separados. Candidato de tasa a c≥0 y altura w≥0, inf_{r≥0} J_r(w+rc), con J_r la tasa de la recta obtenible por las adendas de 063.

## 2026-12-14 23:12:13 -0300 (America/Santiago) · Construcción de la tasa de déficit con desplazamiento impuesto

066_tasa.md v1 (399)–(402) en revisión para las rectas. Para la semilla se trabajará con τ=L−O(L^{2/3}) entero por losa de duración L. Los alcances mínimos truncados a τ se pagan por su probabilidad Poisson, omitiendo a lo sumo una franja de premio tocada por el testigo del mínimo. El error de los premios se integrará exponencialmente junto al coste de los alcances. Reservar dos unidades entre τ y la duración usada en (11) permite redondear sin un coste de pendiente del borde.

## 2026-12-14 23:15:26 -0300 (America/Santiago) · Presión y tasa de rectas verificadas, semilla en revisión

065 v1 favorable (394)–(398) y 066 v1 favorable (399)–(402), con dependencias revisadas por separado. Se obtiene para todo precio la presión negativa exacta y para toda altura lineal la tasa J_r como envolvente de los costes de silencio del destino y ralentización del frente. 067_desplazamiento.md v1 (403)–(410) en revisión para K(c,w)=inf_{r≥0}J_r(w+rc) en la semilla en valor absoluto de la dirección, con error superior en el logaritmo de orden T^{5/6}log^{1/6} T e inferior O(√(T log T)), sin excluir el frente. Próximo paso, optimizar la fórmula de K y examinar los regímenes de pérdida.

## 2026-12-14 23:21:00 -0300 (America/Santiago) · Tasa de semilla verificada y geometría en revisión

067 v1 favorable (403)–(410), tasa K(c,w) hasta el frente con constantes uniformes para la lectura con piso. 068_geometria.md v1 (411)–(416) en revisión. Se propone identificar el extremo exacto de la meseta de K mediante dos tipos de mezcla y obtener g(1)≥19/18 y un régimen de equivalencia con la inaccesibilidad mediante excursiones en rachas de un solo vecino. Las adendas de 065–067 proponen nuevas mejoras de los errores y una fórmula de la presión de semilla.

## 2026-12-14 23:23:13 -0300 (America/Santiago) · Transición de acceso para la semilla redactada

069_transicion.md v1 (417)–(424) en revisión, con (414) de 068 como insumo paralelo. Se propone la presión min(I(c),λg(c)) para H^+ y una ventana de transición de ancho 1/T con pesos logísticos entre falta de acceso y altura típica. Se centra en el punto de igualdad de contribuciones a tiempo finito, desplazado al menos por (log T/2−C)/(Tg(c)) respecto del límite en compactos de 0<c<1.

## 2026-12-14 23:27:49 -0300 (America/Santiago) · Geometría y ley inclinada verificadas

068 y 069 v1 favorables (411)–(424). Con piso cero en la lectura de la semilla y en compactos de 0<c<1 la ley a precio λ_T+z/T da peso logístico a la altura típica por unidad de tiempo y al fallo de acceso. La edición 1.8 está en preparación. Se estudiará el desarrollo de K en la altura típica hasta orden dos y su relación con la regularidad de R.

## 2026-12-14 23:31:06 -0300 (America/Santiago) · Expansión de la tasa y compilación

070_tangente.md v1 (425)–(432) en revisión. Mediante el primer tramo de J y el recorte de precios se propone la corrección de orden dos al coste inicial del déficit en cada dirección con derivada derecha finita de R. El borrador 1.8 compiló en 241 páginas. Se repiten huellas tras la adenda al dictamen de 069. Próximo paso, costes de tiempo finito por losas y después primer acceso al frente.

## 2026-12-14 23:32:49 -0300 (America/Santiago) · Edición 1.8 verificada

241 páginas, 73 capítulos y 426 fórmulas numeradas. Se incluyen 061–069. Se verificaron las palabras finitas, el ejemplo de ambos signos, fuentes, compilación, huellas y render. Se prepara una cota uniforme de tiempo finito con recorte de dirección por el coste de acceso.

## 2026-12-14 23:33:34 -0300 (America/Santiago) · Tasa revisada y desplazamiento del precio de ensayo

070 v1 favorable (425)–(432). Para controlar toda dirección hasta el frente se probará en 071 una cota λ(1+q)^2≤C para un precio dual que alcance el coste recortado. Se propone mover q a R(d+t) en el último cruce de 1+R(d+t)=εkt para absorber uniformemente los fallos del control (11).

## 2026-12-14 23:36:22 -0300 (America/Santiago) · Ensayo de precio y erosión hasta el frente

071_erosion.md v1 (433)–(440) en revisión para tiempo finito. En el último cruce con 1+R(d+s)=εks se acota λ(1+q)^2 y se controla la pérdida de premio con el cuadrado del tiempo de erosión de (11). El coste propuesto es CT^{3/4}log^{1/4} hasta el frente y menor en algunos dominios.

## 2026-12-14 23:40:52 -0300 (America/Santiago) · Candidato de centrado a la escala de concentración

072_centrado.md v1 (441)–(451) en revisión. Prolongando una fracción de la duración a partir del máximo de cada grupo y usando el soporte de la media penalizada se obtiene una contracción conjunta de los sesgos de semilla y recta. La iteración dura orden log log T y admite ensanches O(log^{−γ} T) de los precios por etapa. Esto permitiría mejorar más la adenda a 062 para los déficits verticales.

## 2026-12-14 23:44:35 -0300 (America/Santiago) · Error uniforme de semilla verificado, mejora vertical en revisión

071 v1 favorable (433)–(440). 073_vertical.md v1 (452)–(461) en revisión con 072 bajo examen separado. Para los déficits verticales se combina una prueba de salida a tiempo libre mediante prolongación de circuitos con las etapas de apertura de la adenda de 062. Coste propuesto (T/log T)^{2/3}, cola de exponente min(x,x⁴ log² T/T²).

## 2026-12-14 23:48:08 -0300 (America/Santiago) · Centrado verificado sin coste de máximo espacial

072 v1 favorable (441)–(451) para la recta y la semilla en compactos interiores, incluida la vertical. Cuando p en (442) no cubre el compacto de rectas se aplican las cotas por separado. Con esto la segunda norma respecto de la forma queda también en escala √(t/log t). La adenda de 072 trata simultaneidad en ventanas espaciales y tiempos libres.

## 2026-12-14 23:49:07 -0300 (America/Santiago) · Déficits verticales revisados

073 v1 favorable (452)–(461), con 072 ya revisada por separado. Para la semilla de cero a cero y para el plano en cero se obtiene la precisión (T/log T)^{2/3} en la tasa lineal y en la edad de la última marca bajo el condicionamiento. Se prepara el coste inverso por cambios de intensidad cerca de los extremos.

## 2026-12-14 23:52:11 -0300 (America/Santiago) · Cambio de intensidad y traslado de cuantiles

074_conos.md v1 (462)–(469) en revisión. Se propone para cada cola a distancia x de la mediana, √log T ≪ x ≪ T, un piso con exponente (D/(2k v²)+o(1))x²/log(T/x). El parámetro D es la longitud del conjunto de apoyos. El mismo cambio de tasa para momentos fijos daría el desplazamiento del cruce de masas de (469).

## 2026-12-14 23:55:58 -0300 (America/Santiago) · Tiempo de llegada conjunto y niveles bajos

075_maximo.md v1 (470)–(478) en revisión. Para el máximo de semilla, los tiempos de llegada de los niveles de m a 2m admiten un acoplamiento con desplazamiento común al cambiar la tasa en un cono. Se propone una aproximación por convolución normal en variación total de todo el vector, conservando la ley conjunta de las diferencias. Se aplica también al piso de A_m del plano y la semilla.

## 2026-12-15 00:03:15 -0300 (America/Santiago) · Cambios de tasa y ley crítica revisados

Dictámenes favorables para 074 v2 (462)–(469), 075 v1 (470)–(478) y 076 v1 (479)–(484). El cruce vertical da una altura menor que v(0) por el tiempo de la última marca, con pérdida al menos logarítmica en ese tiempo bajo la inclinación. Paso a usar losas de coalescencia y un cobro adicional para medir la regularidad de la ley en niveles enteros vecinos.

## 2026-12-15 00:06:53 -0300 (America/Santiago) · Subida común en una losa

077_losas.md v1 (485)–(487) en revisión. Propuesta de coalescencia uniforme en la edad de entrada del plano o la recta a partir de la energía inversa. Inserción tras un cobro para subir un nivel en la ventana con segunda marginal dominada por una constante, por borrado pivotal. Sigue la extracción de monedas en losas separadas.

## 2026-12-15 00:14:10 -0300 (America/Santiago) · Cambio de prioridades y auditoría de (41)

Se conservaron copias del encargo, estado y registro en historial/2026-12-15_0010/ con SHA-256. Se actualizan GOAL_BD.md, AGENTS.md y ESTADO_ACTUAL.md y se deja RETORNO_DESVIACIONES.md. [077] v1 (485)–(487) y [078] v1 (488)–(493) favorables tras revisar ambos. En pausa extensiones sobre desviaciones, llegadas, presión negativa y leyes locales. Se abrió auditoria_varianza/ con dos revisiones nuevas de geometría e influencias y una tercera investigación paralela sobre (168). Rehacer [001]–[009] desde cero y contrastar escalas adaptadas con el caso bilateral.

## 2026-12-15 00:27:42 -0300 (America/Santiago) · Reconstrucción de la primera parte y nuevo cierre de la rama constante

Revisiones de geometría e influencias de la cadena original favorables. Borrador de auditoria_varianza/Prueba_varianza_sublineal.md hasta §4. Uso de conectores a error t^{4/5} obtenidos desde un minimizador de la esperanza afín a tiempo finito. Combinación de la codificación de [006] y la transformada de [009] con dos copias, a precio L^{-1/100}. Da Var ≤ CT^{1−1/150} sólo bajo forma constante en todo el interior. Pendiente auditar la versión breve. En paralelo se trabajan el centrado y la adaptación de [282]–[284] de eje.

## 2026-12-15 00:36:26 -0300 (America/Santiago) · Borrador completo de la prueba independiente

Prueba_varianza_sublineal.md §§1–8, (1)–(32). Dos anchos de franja, cruces entre tiempos fijos tras dos extensiones independientes en sentidos opuestos, producto por paradas de la lista temporal y módulo logarítmico de las pendientes sin árbol auxiliar. Para las influencias, recuento esperado directo de sublistas, vaciado por cuantiles y condicionamiento en el número de marcas. revision_disyuncion.md favorable para la cadena de [008], nuevas revisiones del artículo en curso. Hay una propuesta de debilitamiento de (168) en revisiones/vertical_centrado.md.

## 2026-12-15 00:46:53 -0300 (America/Santiago) · Una recursión para una faceta horizontal

[079] v1 (494)–(502), solicitada revisión. Bajo c_*>0 se propone Var B_T=O_ε(T^ε) para cada ε positivo, y análogo para los desvíos respecto del centro en la semilla estrictamente dentro de la faceta. Normalizar por el déficit, comprimir itinerarios con precisión fija y usar una ruta de reserva donde cada caja corta es independiente de todas las franjas salvo una. El PDF de varianza ya compila en 16 páginas con DEPENDENCIAS.md y revisión favorable de su §5.

## 2026-12-15 00:51:56 -0300 (America/Santiago) · Forma de un posible borde y separación de dos orígenes

[080] v1 (503)–(505), pendiente dictamen, usa [079] y (52). Con faceta, una franja de coste bajo no puede tener radio T^{1−κ}. El cociente de la velocidad sobre su tangente tendría por tanto que decaer más lentamente que cualquier potencia. Nueva estrategia para (168) tras la consulta del borrador Fluctuations and curvature in planar first-passage percolation de FPP-fluctuations, versión del 13 de diciembre. Separar dos familias en la regla V de [046] al tiempo del corte.

## 2026-12-15 01:06:47 -0300 (America/Santiago) · Estimación espacial uniforme por el corte y un precio

[081] v1 (506)–(515), pendiente revisión independiente. La interfaz se paga con dos inserciones que fuerzan un salto en la clase que pierde en el adjunto. Los cambios de momentos son de orden logarítmico a edad fija. El doble de edad se compara mediante (161) y (485). [079] y [080] con revisión favorable. Dictamen integral favorable de la auditoría del artículo, con precisiones menores por incorporar.

## 2026-12-15 01:14:03 -0300 (America/Santiago) · Dos semillas con un hueco y una contradicción con la faceta

[082] v1 (516)–(526), revisión solicitada. Se integra la ventaja al separar una unidad dos semillas en la regla de pares al precio terminal afín común. Una ruta de la segunda atraviesa el cambio de clase y permite una mejora de coste logarítmico. El piso temporal de potencia no usa (168). La consecuencia espacial usa (515). En la auditoría se incorporaron las precisiones de las dos revisiones y se recompiló el PDF con controles favorables.

## 2026-12-15 01:18:17 -0300 (America/Santiago) · Cierre del artículo de varianza y revisión favorable de (168)

Completos y comprobados los seis entregables en auditoria_varianza/. Artículo de 16 páginas con ampliaciones sobre el original guardado en historial/2026-12-15_auditoria/, 16 objeciones y dictamen interno favorable. Bibliografía consultada al 15 de diciembre. Se conserva la disyunción, más breve que incorporar toda [009]. [081] v1 (506)–(515) con dictamen independiente favorable para todas las pendientes interiores. [082] en curso.

## 2026-12-15 01:23:52 -0300 (America/Santiago) · Exclusión de la faceta horizontal

Dictamen independiente favorable de [082] v1 (516)–(526) incluyendo el control de la hipótesis [079]. Así $c_*=0$ y $v'(0)=0$. Se obtiene $\inf_m\mathbb E |B_T-m|\ge c T^{1/12}/\log(2+T)$ y varianza al menos $c T^{1/6}/\log^2(2+T)$, también para las rectas. (525)–(526) usan adicionalmente [081]. Quedan abiertas la tangencia de potencia y la exclusión de toda faceta oblicua.

## 2026-12-15 01:31:59 -0300 (America/Santiago) · Energía de niveles y consolidado 1.9

[083] v2 (527)–(539) con dictamen favorable, se corrigió la potencia de logaritmo en (529) y se guardó la primera versión en historial/variantes/. Piso de varianza $cT^{2/5}/\ell(T)^{13/5}$ en los perfiles afines incluido el plano. Consolidado 1.9 compilado y revisado hasta [082], 297 páginas, 86 capítulos y 528 etiquetas. Huellas, render, palabras y traslaciones verificados. 1.8 preservada.

## 2026-12-15 01:42:58 -0300 (America/Santiago) · Una cuerda móvil en las dos velocidades extremas

[084] v1, revisión pendiente. Candidata a (540)–(552). La martingala de listas con el apoyo trasladado evita la pérdida de la concentración cruda al seguir las dos velocidades. Para el máximo sobre cortes se usan paradas con lectura directa e inversa, prolongación a una malla y un código grueso anterior al de franjas. La independencia se exige sólo con centros y códigos fijos. Eje consultado hasta [341], densidad fija hasta LB10.

## 2026-12-15 01:46:22 -0300 (America/Santiago) · Módulo inverso y activación de contactos

Revisión independiente favorable de [084] v1 comunicada. El módulo suministra la hipótesis angular (A) de revisiones/ganancia_tubo.md. Borrador de activación en revisiones/activacion_contacto.md. Controlar gradientes en el máximo modificado de dos grupos mirando el ganador ordinario a tiempo $u-L$ con $L$ fijo grande. Una marca basta para hacer llegar su altura a la columna trasladada. Esta solución se encontró independientemente en la revisión paralela.

## 2026-12-15 01:51:46 -0300 (America/Santiago) · Una marca y criterio para un momento exponencial

Dictamen escrito favorable de [084] y adenda sobre bisección. [085] v1 (553)–(559) escrita y solicitada revisión adversarial. Para (559) basta probar (558) con peso futuro $w_N(Q_{k+1}-P_k+rn)$ y normalización por el supremo en edades. En revisiones/activacion_contacto.md v1 la cota sin ese peso, en elaboración su versión ponderada. La separación hacia afuera de §1–3 ya gana media potencia de logaritmo sobre (506).

## 2026-12-15 01:57:46 -0300 (America/Santiago) · La interfaz ponderada y la lectura inversa de un encuentro

[085] favorable con el insumo (558) explícito para (559). [086] v1 copiada de revisiones/086_activacion.md, pendiente dictamen de los pesos. [087] v1 integra la ganancia con precio terminal y el piso puro para el equilibrio con esa regla, en revisión. Encontrada una prueba corta candidata de duplicación de la medida v'' por cruce de una recta con un óptimo de equilibrio. Usar dos equilibrios independientes entre sí al comienzo, permitiendo origen de recta independiente de la primera entrada y comparación con la segunda salida.

## 2026-12-15 02:01:48 -0300 (America/Santiago) · Control espacial sin pérdidas y dos pruebas para la forma

[086] y [087] con revisión favorable. El máximo de las sumas centradas en equilibrio y desde recta tiene momento exponencial en unidades $\sqrt n$. Ambos signos en equilibrio tienen probabilidad uniforme a esa escala. En recta y plano se prueba el piso de varianza $cT^{2/5}$. [088] en revisión. Desde (607), dos rectas exteriores en (611) fuerzan contracción de la masa de v'' y dan (613), $\operatorname{Var}B_T\le CT^{1-\epsilon}$. Para la duplicación (614), si la masa a izquierda es pequeña, una recta cercana proporciona una candidata de coste bajo para una primera entrada. El óptimo de un segundo equilibrio tiene origen a izquierda con alta probabilidad por (618). Un solo cruce contradice dos signos independientes.

## 2026-12-15 02:04:22 -0300 (America/Santiago) · Primer objetivo de potencia y escalas relativas

[088] v1, dictamen favorable en revisiones/088.md. Verificados márgenes de (615)–(618) uniformes en $R$, la elección de parámetros, la independencia entre signos a instantes diferentes y el cruce. (619)–(621) dan las dos escalas y el coste de forma sin suponer $v''$ absolutamente continua. Incorporar al consolidado.

## 2026-12-15 02:06:54 -0300 (America/Santiago) · Edición 2.0 y fijación de un destino

Consolidado hasta [088], 347 páginas, índice de 92 capítulos, 623 fórmulas numeradas. Compilación y controles favorables, incluidas las enumeraciones finitas y la inspección de la nueva parte. En la escala de (620) basta en la fijación un precio pequeño fijo y un intervalo de longitud fija, independiente de T, al usar (601) y la contracción (612).

## 2026-12-15 02:11:59 -0300 (America/Santiago) · Fijación y no degeneración en las escalas de secantes

[089] v1, en revisión. Dos precios secundarios $q\pm b h_T$ con paso fijo $h_T$ y la comparación invertida dan (625). Se impide concentración puntual en todo un rectángulo, usando el destino penalizado y (601) con radio y precio fijos. Para pasar a un solo par se usa Monge y asociación. Para la recta y el equilibrio se asocian los fallos de pocos bloques dados los datos. Consecuencias (638)–(639), si se valida el argumento.

## 2026-12-15 02:18:07 -0300 (America/Santiago) · Orden de varianza y no degeneración revisados

[089] v1 dictamen favorable. En plano se obtiene $dT^{1/2}\le d'\sigma_T^2\le\operatorname{Var}B_T\le C\sigma_T^2\le C'T^{1-\epsilon}$ y el orden adaptado para recta, tránsito y semilla. La adenda de revisiones/089.md da ejemplos triádicos de que la duplicación sola no asegura densidad. Para la ganancia positiva central se encontró una vía por proyección del conjunto de ceros en [FPP-fluctuations](https://raw.githubusercontent.com/scottnarmstrong/FPP-fluctuations/main/research/archive/20261213T145302Z/planar.tex) líneas 1758–1902, con simplificaciones dirigidas. Se evita así el paso de 30_maximos.md de la auditoría a densidad fija que requiere una identidad unilateral de contactos.

## 2026-12-15 02:23:17 -0300 (America/Santiago) · Ganancia positiva por dos losas consecutivas

[090] v1 escrita, dictamen solicitado. Si las lecturas con centro de tangente tuvieran techo cero en algún límite, (643) y (647) darían independencia de impactos de los ceros en intervalos separados. Por (642) y asociación las proyecciones son localmente finitas, sin átomos, por lo que dos losas no se unirían con coste nulo. (650)–(651) contradicen el coste sublineal de una conexión larga. El regreso de §5 y la amplificación dan (640).

## 2026-12-15 02:27:06 -0300 (America/Santiago) · Campo en cuatro coordenadas y composición en escalas adaptadas

[091] v1 escrita. En §§1–4 se desarrollan (T),(E),(C) de revisiones/barreras_contacto.md con una prueba directa de la cola exponencial usando BK también para el diámetro. En §§5–6 se prueba el ajuste conjunto, (658) y (660) incluso sin curvatura cuadrática. Para el paso de [308] de eje se encontró un argumento que evita su piso browniano de entrada, comparando la varianza de dos lecturas de equilibrio con las de sus candidatos fijos trasladados.

## 2026-12-15 02:32:10 -0300 (America/Santiago) · Ramas en la escala adaptada y revisiones de las dos losas y del campo

[090] y [091] con dictámenes favorables en revisiones/090.md y revisiones/091.md. [092] v1 completa y enviada. (661) usa concatenación de premios independientes de rectas y un techo menos que difusivo de la suma óptima. (663) da media exponencial negativa y (664) permite contar ramas. Las probabilidades (667), (669) y (671) se obtienen por traslación, orden y localización. Revisé los estados OSBD hasta DE5 y [354].

## 2026-12-15 02:35:52 -0300 (America/Santiago) · Anticoncentración y unicidad para extremos dados

[092] tiene dictamen favorable. [093] v1 enviada. Se eligió el número de pasos de una franja según el margen, conservando el argumento de covarianza con cajas de ganancia de [090]. La estimación vale para diámetros y duraciones pequeños. (679) controla candidatos casi óptimos separados, incluso con pagos conjuntos arbitrarios en las dos puntas. Una unión en tiempos racionales y sitios intermedios da unicidad de geodésicas para cada pareja en el límite de [091].

## 2026-12-15 02:38:27 -0300 (America/Santiago) · Edición 2.1 verificada

Se archiva la 2.0. Actualizados el resumen, el mapa y las fuentes para incorporar [089]–[092]. Recompilación tras la adenda final de revisiones/092.md. Favorables las pruebas de palabras, los dos signos de intercambio, controles de compilación, huellas e inspección del render.

## 2026-12-15 02:40:40 -0300 (America/Santiago) · Unicidad revisada y estabilidad de dos listas

[093] v1 dictamen favorable. Adendas de revisiones/093.md sobre puntos excepcionales y coincidencia local. [094] v1 enviada a dictamen. Para las ventanas variables se mueve el precio con (619) y se controlan las pérdidas polinómicas. El peso de una trayectoria elegida se trata fijando la lista y revelando el lado opuesto al del rival, aun con retornos.

## 2026-12-15 02:43:37 -0300 (America/Santiago) · Consultas estables y corona de controles

Dictamen favorable de [094]. [095] escrita y enviada. El paso común en (609) y el control de gradientes a edad afín acortan [314] de eje. (687) encapsula una oscilación grande en tiempos finitos y permite multiplicar costes en losas disjuntas. La frecuencia resultante se une a la de las pruebas de un solo lado para controlar anclas determinadas por el ambiente.

## 2026-12-15 02:45:41 -0300 (America/Santiago) · Un relleno local a escala de premio fija

[096] v1 escrita y dictamen pedido. La cota inferior de un premio muy alto en (694) se obtiene por m pasos de interpolación usando (640), sin precio auxiliar. En (698) se selecciona el nivel antes del muestreo y en §5 se incluye el coste condicional del fallo de la reposición dado el exterior.

## 2026-12-15 02:49:14 -0300 (America/Santiago) · Preparación uniforme en dos grupos

[095] v1 favorable. [097] v1 enviada a dictamen. A diferencia de la prueba para dos terminales fijos se usa un horizonte de preparación elegido en uno de O(log n) rangos según la edad de la separación. Las pruebas de una orientación se reúnen por separado aplicando (690).

## 2026-12-15 02:52:28 -0300 (America/Santiago) · Recuperación sin sumar sobre los centros

[096] y [097] con dictámenes favorables. [098] v1 enviada a revisión. El rango hasta cuatro índices antes de la edad real da (718) incluso en un intervalo largo de pérdida constante. (711) para beta 4/5 cubriría la hipótesis (E1) de revisiones/exteriores.md. Dictamen favorable sobre la deducción de curvatura bajo (M) en revisiones/control_curvatura.md. Consulta periódica de los proyectos OSBD hasta N277, DE12 y eje [359].

## 2026-12-15 02:54:47 -0300 (America/Santiago) · Pérdida macroscópica revisada y ajuste de premios

[098] v1 favorable para las dos pérdidas y su aplicación a (E1) en revisiones/exteriores.md. [099] v1 enviada a revisión. Para un compacto de extremos hay probabilidad positiva uniforme de reunión simultánea de todos los óptimos en un punto del tercio central, en escalas adaptadas y con ancla transversal redondeada.

## 2026-12-15 02:59:19 -0300 (America/Santiago) · Reunión y conservación de valores relativos

[099] v1 dictamen favorable. [100] v1 enviada. La condición exterior permite dos opciones entre tres para evitar condicionar en el propio encuentro. El ancho se fija antes de la ganancia. La identificación de registros usa intercambio entre dos marcas, incluso con un salto artificial de cuatro filas. El paso de (711) a la frecuencia de las condiciones del empalme está revisado a partir de la propuesta de revisiones/exteriores.md.

## 2026-12-15 03:01:44 -0300 (America/Santiago) · Frecuencia de exteriores antes de marcar la separación

[101] v1 enviada. La condición (738) procede de (E8) de revisiones/exteriores.md ya revisado y usa sólo los relojes del anillo respectivo por Markov y la torre. (741) identifica la suma de pérdidas en posiciones de las ramas y da la ventaja para las dos ofertas posteriores sin condicionar las estimaciones del núcleo en esas posiciones.

## 2026-12-15 03:05:11 -0300 (America/Santiago) · Empalme y frecuencia revisados

[100] y [101] favorables en sus primeras versiones. La precisión sobre el salto opcional se incorpora al mapa. Edición 2.2 a prueba. Objetivo siguiente, controlar la ley ponderada que describe la variación de una comparación al separar dos grupos terminales una unidad adicional.

## 2026-12-15 03:08:03 -0300 (America/Santiago) · Identidad de respuesta y edición 2.2

[102] v1 (743)–(751) enviada a revisión. El corte remoto en la identidad (744) se controla incluso para las filas casi óptimas mediante escaleras enteras, comparación de frecuencias y conservación del orden. Corrección triangular exacta de masa r²/2. Se confirmó la compilación de la 2.2 con 416 páginas, 105 capítulos y 744 etiquetas, los índices, pruebas de palabras, paneles y SHA-256. La copia previa quedó en historial/edicion_2.1/.

## 2026-12-15 03:12:24 -0300 (America/Santiago) · Control del coste exterior y propuesta de tasa

[102] v1 con dictamen favorable. [103] v1 enviada a revisión. Se acorta el exceso central por concatenación de (640) a duración fija con (654). Se prueban sólo las bandas en el ambiente combinado para todas las traslaciones. En revisiones/tasa_browniana.md se propone acoplar en la ley de separación y comparar las masas al final. Se pidió revisión independiente. También en revisión la ruta al paisaje por dos corrientes de borde y deriva gaussiana a una sola pendiente.

## 2026-12-15 03:15:14 -0300 (America/Santiago) · Dos medidas y recorte de la proyección

[104] v1 enviada a revisión. Se usa un traslado distinto según cuál es la clase de mayor precio en el borde, antes de condicionar. Las funciones de los exteriores de celdas se comparan a índice intermedio deteniendo en la primera admisible posterior. La masa singular se descuenta por (761) en la medida combinada. El próximo paso es el acoplamiento sólo en la ley de separación.

## 2026-12-15 03:17:22 -0300 (America/Santiago) · Tasa de potencia por anillos en la separación

[103] v1 con dictamen favorable para la transferencia y el exceso corto. [105] v1 enviada. La comparación de (763) prescinde de los lemas localizados de masa. A cada etapa de un intento iniciado en un exterior admisible se vuelve a comprobar la cola de los anillos invisibles, conservando sólo la proyección. Desde el inicio se controla la duración total de fallos. Al llegar al índice central las razones de masas se comparan una sola vez.

## 2026-12-15 03:18:59 -0300 (America/Santiago) · Compresibilidad y suma simétrica de covarianzas

[106] v1 obtiene (772)–(777) desde (763). Se identifican las sumas parciales simétricas de covarianzas, incluso en la vertical. La constante es 2M∞−r², acotada por arriba y separada de cero y localmente Hölder. Revisión favorable de la propuesta de tasa en curso de redacción. Consulta de las dos líneas OSBD, eje hasta [366] y densidad fija hasta N283. La división por la característica de [356] y el primer paso por columna de [365] no se trasladan en cero.

## 2026-12-15 03:20:43 -0300 (America/Santiago) · Comparación de máximos e invariancia del perfil

[107] v1 (778)–(781) terminada para revisión. El suavizado es un entero aleatorio con media condicional igual al valor de la normal y se usa para todos los pasos que acortan un intervalo. Los premios físicos se mantienen enteros durante toda la comparación. Se ha obtenido una prueba candidata del límite browniano funcional y de la estimación de potencia en el test de máximos con precios, partiendo del acoplamiento por anillos. (TB1)–(TB15) con dictamen favorable como implicación.

## 2026-12-15 03:23:51 -0300 (America/Santiago) · Piso gaussiano y curvatura en radios móviles

[104] y [105] con dictamen favorable, se revisaron los estados de probabilidad cero y el sesgo por selección. [106] favorable bajo sus insumos ya revisados. [108] v1 enviada a revisión. La ganancia de (640) para dos ofertas a ±2n permite probar un piso uniforme para la segunda derivada al desplazar la entrada browniana. En la interpolación se puede usar cualquier orden fijo para llegar a todo exponente menor que τ/2 en v'' y g''. En control_ruta_paisaje.md se verificó la reducción condicional sin presuponer C².

## 2026-12-15 03:29:49 -0300 (America/Santiago) · Curvatura revisada y deducción del orden de la varianza

[107], [108] v1 favorables con sus insumos. [109] v1 enviada a revisión. Se concluye el orden T^{2/3} de la varianza uniforme en compactos interiores, incluidas la vertical y las entradas de semilla y tránsito sobre la característica. El sesgo de la recta es de orden T^{1/3}. No se invoca todavía identificación de ley alguna en ese tiempo. Los exponentes y el alcance están especificados en (791)–(801). Copia de la edición 2.2 y el estado largo hasta 108 en historial/edicion_2.2/.

## 2026-12-15 03:34:01 -0300 (America/Santiago) · Dictamen de exponentes y edición 2.3

Revisión interna favorable de [109] para la deducción de (791)–(801) y complemento sobre tiempos acotados en revisiones/109.md. Versión 2.3 del consolidado con fuentes, mapa y dictámenes hasta [109]. 451 páginas, controles y render verificados, incluidas las huellas.

## 2026-12-15 03:37:59 -0300 (America/Santiago) · Soporte y dispersión en tiempos intermedios

[110] v1 en revisión. Los premios locales se imponen mediante núcleos disjuntos y se cobra el supremo entre la primera y la última visita a cada cilindro. Los conectores son crecientes y la imposición de techos en cada paso cuesta a lo sumo el inverso de una probabilidad local. Soporte uniforme de casi óptimos y varianza transversal de orden T^{4/3} por dentro, incluso con extremos prescritos. Se revisaron los estados externos a las 03:37. Densidad fija compara transiciones y eje trabaja el desarrollo en la pendiente grande.

## 2026-12-15 03:41:59 -0300 (America/Santiago) · Densidad en varias fechas y control estable de los conectores

Dictamen favorable de [110]. [111] v1 en revisión para (809)–(816). Se obtiene una cota de densidad conjunta en m fechas interiores separadas, aun permitiendo geodésicas diferentes para cada fecha y todos los extremos en ventanas. Se inserta una marca en cada losa, se conserva el piso de referencia con una fila distinta a esa hora y se cuentan en la imagen las marcas de todas las restricciones inferiores centrales. El caso de una fecha se basa en la propuesta independiente interior_geodesicas.md de revision_coronas.

## 2026-12-15 03:46:20 -0300 (America/Santiago) · Tangente con escalas adaptadas y corrección de la convención de acceso

[112] v1 en revisión. (817)–(826) recuperan la tangente cuadrática desde una sola sucesión de equilibrios, incluso sin [108]. La vía directa de §2 con (779) evita el cambio de deriva de §3. Segunda auditoría de los fundamentos antes de [079] favorable, incluida simplificación para [084] que prescinde de (441). Se precisó en [046] §1 el alcance de la convención de inaccesibilidad y en [085] se explicitaron las dependencias (23) y (184). Versiones anteriores en historial/edicion_2.3/. El PDF 2.3 corresponde a esas versiones y las precisiones entran en 2.4.

## 2026-12-15 03:49:04 -0300 (America/Santiago) · Normalización y acoplamiento espacial de los dos núcleos

[111] favorable. [113] v1 para revisión. Se deducen parábola uniforme, equilibrio con flujo exacto y localización de las corrientes en tubos independientes tanto para BD como para la referencia. Contraste directo con la versión 7 de Dauvergne, Ortmann y Virág y la 8 de Busani, Seppäläinen y Sorensen. Las referencias sobre identificación y alturas se cotejaron también para los siguientes pasos.

## 2026-12-15 03:50:40 -0300 (America/Santiago) · Corrientes y separación en variación total

[114] v1 (837)–(841) enviada a control. Igualdad a cada orden fijo del factor de dos transiciones de frontera, condicionando pruebas del tramo central. Por recorte exacto y suavizado con los dos incrementos laterales, ley producto común a las dos losas con error rápido en la longitud de separación. La longitud central es libre. No se exige determinación por momentos o integrabilidad exponencial de la corriente.

## 2026-12-15 03:52:51 -0300 (America/Santiago) · Lectura adaptativa y barreras

[113] con dictamen favorable para los insumos declarados. [115] v1 (842)–(846) redactada para revisión. Se comparan las leyes de las lecturas de una malla finita, aun si se cambia de perfil de forma adaptativa. Dos contactos de signo contrario y los desplazamientos de altura permiten un error d^{6/5} en el promedio de las diferencias absolutas entre las masas de barrera.

## 2026-12-15 03:54:59 -0300 (America/Santiago) · Comparación de pares e identificación candidata del campo

[116] v1 (847)–(854) redactada para revisión. El control de barreras de [115] se aplica a las dos formas traspuestas. La inversión de medidas de pares se obtiene al comparar la referencia con una copia de sí misma. La igualdad de cada transición para listas finitas y el teorema 1.3 de Dauvergne y Zhang v3 dan identificación conjunta. No se usa [108] para las escalas adaptadas. Segunda lectura [079]–[092] favorable, con precisiones menores que se incorporarán al editar. Control favorable de la tasa W₁ en control_vector.md.

## 2026-12-15 03:58:02 -0300 (America/Santiago) · Objeción O91 a la prueba citada y sustitución del último paso

Consulté el estado de OSBD, O91 y N297 (6343eccc7c41). Cotejé la versión 3 de DZ, fin de §3. Para i=1 y la función identidad, la desigualdad sobre el lado derecho del pico tiene resta invertida. La pendiente afirmada de filas anteriores también falla. Queda en suspenso [116] §5, que usa el enunciado original. Se mantienen (847)–(853). Preservé v1 en historial/2026-12-15_0356_O91/. Voy a reemplazar esta parte por la comparación del horizonte, con una cota propia desde dos perfiles estacionarios en vez de invocar las densidades de Wiener de Airy.

## 2026-12-15 04:00:38 -0300 (America/Santiago) · Acoplamiento de una columna sin densidades de Airy

[117] v1 (855)–(863) a revisión. Para cada celda se usa sólo una columna. En el paisaje reflejado se compara con el horizonte a derivas opuestas. El mayor hacia la izquierda y el menor hacia la derecha tienen incrementos independientes por la fórmula (858), de modo que se acota la proximidad de un contacto a una separación por la no colisión de tres y de dos brownianos independientes. El precio por celda es O(ℓ²u^72) y al unir da O(ℓ^0.921). No se exige independencia condicionado en el éxito.

## 2026-12-15 04:02:55 -0300 (America/Santiago) · Identificación candidata sin el teorema de caracterización

[115] y [116] §§1–4 favorables, con autorrevisión de la idea de base y control separado en control_comparacion_paisaje.md. Reserva editorial en [116] §5 explicada en [117]. [118] v1 (864)–(873) termina una demostración candidata de la identificación de la ley del campo sin DZ. Se cancelan las contribuciones de orden uno en el exterior incompatible. Los términos restantes cuestan ℓ^1.89 por losa. Las rampas penalizan la lista entera, admiten repeticiones y preservan la ley conjunta tras el cambio de medida. Segunda auditoría de [106]–[109] favorable con adendas de simplificación y de mejora para revisar.

## 2026-12-15 04:07:51 -0300 (America/Santiago) · Dictámenes favorables sin (854) y acoplamiento de [119]

[117] y [118] reciben dictámenes internos favorables. En revisiones/117.md hay una reparación local de la cuenta de pendientes de DZ §3, innecesaria para la prueba nueva. [119] v1 (874)–(879) realiza convergencia conjunta casi segura para todo el campo crudo y la entrada de equilibrio con los dos registros lineales de puntas libres. Se compactan casi óptimos y se obtiene convergencia en todas las normas para óptimos exactos de extremos prefijados o libres con destino prefijado. Contraejemplo para el paso a normas sólo con déficit pequeño casi seguro.

## 2026-12-15 04:09:45 -0300 (America/Santiago) · Geodésicas excepcionales y representación finita

[120] v1 (880)–(885) a revisión. (664) limita los representantes inferiores en ventanas separadas. Por densidad se obtiene la composición por un conjunto finito por caja. Dos representantes de losas exteriores permiten aplicar (680) a todas las porciones internas y deducir (883), sin suponer independencia del camino y la losa. Aproximación exacta de toda geodésica variando sus puntas y momentos de todo orden para el número de restricciones interiores. Se cita el antecedente de Dauvergne v2 lema 3.3.

## 2026-12-15 04:12:03 -0300 (America/Santiago) · Leyes de altura y tránsito sobre la característica

[121] v1 (886)–(892) a revisión. La ley de la semilla con centro de tangente es GUE, la plana lleva el factor 2^{-2/3} delante de la GOE y el equilibrio tiene ley Baik–Rains. Se cotejaron las convenciones de NQR v3 (4.2) y corolario 4.2 con MQR v3 (4.14)–(4.15) y el orden de las coordenadas a una fecha. Se añade la convergencia hasta la entrada para recta y equilibrio y la covarianza temporal estacionaria. Segunda auditoría [093]–[105] favorable con tres precisiones editoriales. Lectura de ambos OSBD a las 04:11, densidad fija LE9, N314 y proyecto N317 de tasas en la hoja. Eje [376].

## 2026-12-15 04:15:16 -0300 (America/Santiago) · Revisión de los caminos y precisiones de la edición 2.4

Dictámenes favorables de [119] y [120] v1. Se guarda en historial/edicion_2.3/ el material anterior. Se precisaron [046], [079], [084], [085], [091]–[093], [096], [098]–[099], [101] y [106] tal como indica el mapa, sin alterar resultados. En particular el uso de una marca común en (701) puede ser un salto de premio nulo. Se actualizaron los preliminares y el guion de compilación hasta [121].

## 2026-12-15 04:26:23 -0300 (America/Santiago) · Leyes dictaminadas y nueva cota de orígenes sin pérdidas

[121] con dictamen favorable. Segunda auditoría de identificación favorable para (802)–(853) y (855)–(873). Se está verificando la edición 2.4. [122] v1 (893)–(902) a revisión. El control anterior (669) contaba sólo orígenes extremos. La posibilidad de un precio cercano en (IG17) de interior_geodesicas.md daba una potencia para todos los empates. Aquí se cobra una inserción en cada origen con la identidad (895), que la transforma en borrados sobre una trayectoria en ambiente adaptativo. El recorte (898) paga el peso de una decisión rara sin condicionar en ella. Para (901) un primer intento con segundos momentos de los sitios empatados carecía de estimación. Se resuelve repitiendo la inserción interior con dos ejes distintos y un desvío que sobrevive al borrado. Se obtiene (894) aun a edad cero del plano.

## 2026-12-15 04:29:01 -0300 (America/Santiago) · Edición 2.4 verificada

Consolidado con resumen y guía actualizados hasta [121]. El PDF tiene 501 páginas, 125 capítulos y 894 fórmulas numeradas. Recompilé tras la adenda a la revisión de [121], controlé todas las huellas, las etiquetas y los marcadores, render completo, inspección de paneles y paginación, sin errores de TeX ni desbordes. El PDF especial de varianza sigue verificado separadamente.

## 2026-12-15 04:30:35 -0300 (America/Santiago) · Todos los empates y escala local de las puntas

Dictamen favorable de [122] v1 completo, incluida la cuenta (901) después de Mecke. [123] v1 (903)–(906) a revisión. Para el tiempo s hasta la punta prescrita más próxima se obtiene cota puntual C(1+s)^{-2/3} simultánea en los empates y momentos de la excursión del orden s^{2/3}. El piso de varianza para cualquier elección es de orden s^{4/3} al crecer s. Los datos libres necesitan (902) sólo para la estimación de probabilidad hacia la entrada. Consulta OSBD 04:30, densidad fija LM12 y N321, N323, eje en régimen de series del borde.

## 2026-12-15 04:34:28 -0300 (America/Santiago) · Dos inducciones en la cola de ventanas y revisión del horizonte

[124] v1 (907)–(914) a revisión. La primera inducción toma una cubierta móvil sobre dos extremos temporales. La segunda refina las fechas exteriores antes de dividir para conservar las longitudes nominales totales a parámetro exponencial fijo. Así se obtienen colas exp(−d z^{3/2}) y exp(−d u³) para alturas y geodésicas en cuatro coordenadas. Dictamen favorable de revisiones/horizonte_multiple.md v1 por control_horizonte_multiple.md §§1–21. Falta lectura propia e incorporación. Actualizadas las tareas de verificación.

## 2026-12-15 04:38:20 -0300 (America/Santiago) · Módulo uniforme y premios de la geodésica

[123] con dictamen favorable. [125] v1 (915)–(919) a revisión. Recentrando el ángulo de las consultas y controlando las cuerdas en intervalos anidados se obtiene módulo de posición a escala r^{2/3} con logaritmo a potencia 1/3, y del premio a escala r^{1/3} con logaritmo a potencia 2/3. Falta separar los intervalos microscópicos en la fórmula y se paga un término aditivo ya incluido en (915). Convergencia conjunta en todas las normas del premio y de la geodésica bajo unicidad. Control favorable de las tres adendas en revisiones/control_adendas_energia.md.

## 2026-12-15 04:43:21 -0300 (America/Santiago) · Respuesta en dimensión arbitraria

[126] v1 (920)–(926), pendiente dictamen de esta redacción. Descomposición exacta por pares de etiquetas simples de las derivadas de máximos en los precios. El vector reconstruido contiene las ofertas de todos los competidores, con la fila omitida. Basta usar (763) para las listas de un solo destino. [124] v1 con dictamen favorable. Incorporada precisión sobre h_* y referencias en 123, original en historial/edicion_2.4/avances/.

## 2026-12-15 04:45:13 -0300 (America/Santiago) · Acoplamiento funcional con tasa de potencia y revisión del módulo

[127] v1 (927)–(930) a revisión. Una sola convolución de pruebas Lipschitz da el coste de acortar todos los intervalos y sustituir por gaussianas. En W₁ uniforme en compactos se obtiene C n^{-d/7} log(2+n), d del orden de la menor potencia de (763), (772) y 1/6, a una pendiente por vez. [125] v1 dictamen favorable, con un atajo para la convergencia casi segura de los premios. En revisiones/124.md (B1)–(B3) se propone mejorar (559) a Bernstein.

## 2026-12-15 04:51:27 -0300 (America/Santiago) · Exclusión de las facetas del frente y perfil funcional

Dictámenes favorables de [126]–[127] v1, añadida la precisión de integrabilidad de 127 §5. [128] v1 (931)–(940) a revisión. Una martingala de lista controla la prueba exponencial en la propia escala de los déficits de una faceta oblicua. Si toca el frente, la misma escala es al menos (t/log t)^{1/4} por una franja de radio C√(t log t) e incremento de tasa, contradicción. Dictamen favorable de la adenda de [120] en control_densidad.md. OSBD densidad fija consultado hasta N325 y programa de tres geodésicas N327, eje hasta [384].

## 2026-12-15 04:53:27 -0300 (America/Santiago) · Bernstein uniforme desde la recta

[129] v1 (941)–(944) a revisión. Recurrencia en edad finita con horizonte HJn/a, precio de anomalía a y parámetro m=a²n. El parámetro crece al menos cuatro veces en cada radio hijo y la edad se reduce en una unidad o más. Se obtiene la cola subgaussiana hasta el tamaño del radio sin apelar a (559) para extinguir un resto de tiempo infinito. Paso por (39). Mejora del módulo (915) en entradas de equilibrio y de (927) en W₁.

## 2026-12-15 04:57:59 -0300 (America/Santiago) · Módulos para todas las trayectorias y alcance en velocidad

[128] v1 favorable. Se cubre cualquier compacto de velocidades en (−1,1), sin estimación uniforme hasta el frente. Los límites de (184)–(186) para simplificar (551) están explicados en revisiones/128.md. [130] v1 (945)–(949) a revisión. Para déficit físico E, los costes adicionales en un intervalo de largo l son C(√(lE)+E) en recorrido y CE en premio, simultáneamente. Convergencia uniforme casi segura del premio para casi óptimas en el acoplamiento. Paso a curvas de longitud finita del paisaje.

## 2026-12-15 05:00:32 -0300 (America/Santiago) · Una banda de aperturas vista desde una punta

[131] v1 (950)–(955) a revisión. Control exponencial simultáneo en todo horizonte L≥s y velocidad en una ventana de radio A s^{-1/3}. Se cobra la malla angular a cada escala con el logaritmo del índice efectivo, se acota por el máximo normalizado B y se cierra B≤C(1+log(2+B))^{1/3}. Toda geodésica semiinfinita tendría una dirección. Densidad fija estudiando N330, N340 y N342, eje hasta [384].

## 2026-12-15 05:05:53 -0300 (America/Santiago) · Nueva verificación de los anillos y Bernstein

[129] v1 favorable y tercer examen de [093]–[105] favorable en revisiones/tercera_auditoria_anillos.md, con autorrevisión de partes de la construcción y propuesta para omitir 102 §4. Se incorpora a [100] la precisión de que el salto dentro de la prueba de comparación de la losa se hace a la fecha de ensayo que pertenece a la pieza sustituida. Original en historial/edicion_2.4/avances/. Entrada cuantitativa v1 en revisiones/entrada_cuantitativa.md, pendiente verificación. Nueva búsqueda de bibliografía sobre BD bilateral 05:04 sin un resultado anterior más próximo que Sudijono para la cota sublineal.

## 2026-12-15 05:11:48 -0300 (America/Santiago) · Edición 2.5 y nueva reconstrucción crítica

Dictámenes de 130 y 131 favorables. Adendas sobre convergencia del déficit y simultaneidad en las edades pendientes de control. Edición 2.5 comprobada y archivada con 546 páginas y fórmulas (1)–(955) además de (13b,c). Pruebas finitas, TeX, PDF, render, controles y huellas favorables, incluidas las del archivo de la edición. En revisiones/control_atajos.md favorable a la omisión de 102 §4 para el error absoluto de (762) y a la mejora de exponente de la adenda de 129. Iniciado prueba_kpz/PLAN.md para una reconstrucción desde cero con controles por capítulo.

## 2026-12-15 05:17:58 -0300 (America/Santiago) · Dos capítulos desde los relojes sin hipótesis de curvatura

prueba_kpz/capitulos/01_relojes.md y 02_diferenciabilidad.md v1 a control. Rehechas (1.1)–(1.13), (2.1)–(2.9), incluyendo el conector a precisión gaussiana y las dos paradas de la auditoría para una comparación proporcional de la masa interior de direcciones aun con átomos al principio. En revisiones/control_entrada_cuantitativa.md favorable a E1–E31 con extensión indicada en §8. La adenda de codificación sigue pendiente de control.

## 2026-12-15 05:27:28 -0300 (America/Santiago) · Competencia de franjas con reserva confinada

[132] v1 (956)–(965) a revisión. El mismo número fijo de copias puede tratar el frente y una banda de direcciones que se contrae si los recorridos de reserva se mantienen en franjas proporcionales a la apertura. Se usa N=techo(t³) y unión sobre posiciones y cortes. Escrito el capítulo 03 de equilibrio y control por una conexión. Capítulos 01–02 favorables y precisión de la independencia conjunta en 01 v2. OSBD consultado, densidad fija hasta N349 y eje hasta [389] sobre anchura de ventanas y tasas.

## 2026-12-15 05:33:02 -0300 (America/Santiago) · Una estimación angular intermedia más fuerte

[133] v1 (966)–(974) a control. En la etapa anterior a la activación se propone U_p(L)≤exp(−d√L) con constantes uniformes en el compacto, incluida la vertical. (967) usa (525) disponible antes de los contactos de 086. La prueba emplea el criterio general [132], el precio auxiliar más lejano y los mismos techos en la reserva. Para las tres líneas se ha pedido nueva revisión adversarial. En control_deficit.md favorable a la adenda de 130 en su lectura por realización, con reserva concreta a interpretarla como medibilidad universal de las perturbaciones en uniforme.

## 2026-12-15 05:41:08 -0300 (America/Santiago) · Reducción a perfiles de edad finita y coalescencia por niveles

[132] y [133] tienen dictamen favorable, también el capítulo 03, que incorpora precisiones en v2. En prueba_kpz/ están escritos además los capítulos 04 y 05, con (5.6) de orden s^{-1/3} por (5.7)–(5.8). Para este uso no hace falta la renovación de 083 ni la comparación 028. En fuentes/activacion.md §10 se propone una vía completa a través de rectas de edad finita y un programa sobre mezclas finitas de bloques.

## 2026-12-15 05:45:34 -0300 (America/Santiago) · Separación con dos truncamientos

[134] v1 a revisión. (975)–(977) comprueban las colas con parámetro p explícito sin usar contactos ni la comparación de edades. Capítulo 06 escrito. En 04 v2 se incorporan dos precisiones del dictamen favorable. En prueba_kpz/controles/activacion.md favorable a la nueva propuesta de prueba desde el control a edades finitas. En la alternativa de parejas, pendiente resolución editorial del signo de una desigualdad de selección de radios opcional detectado en control_parejas_simples.md.

## 2026-12-15 05:51:02 -0300 (America/Santiago) · Ganancia por un solo cambio de tiempo y control de alternativas

Capítulo 05 v2 con separación del precio de prueba, control favorable y autorrevisión parcial de la idea de niveles. Capítulo 07 escrito. Para el piso (7.9) se mueve el propio punto y sólo sus descendientes, y se reusa la misma comparación después de la activación. La v2 de revisiones/parejas_simples.md corrige §6.3 con el radio ampliado del dictamen. El §8, revisado por separado, permite prescindir de §§6.1–6.3. Se conservaron las versiones previas. OSBD a las 05:49, N358 y N361 sobre tasas del campo y traslación, eje [395] sobre pesos en intervalos. Sin importar ninguna hipótesis al bilateral.

## 2026-12-15 05:57:14 -0300 (America/Santiago) · Competencia de orígenes en un único corte

[135] v1 a revisión. (980) compara las colas a un destino con la oscilación hacia otro y la coincidencia de orígenes. Sin origen común dos óptimas no pueden compartir marcas. La tendencia de la media se corrige con (984) a todas las edades manteniendo el orden del momento. Las consecuencias a un corte (985)–(986) y el piso h³/log⁶ en (988) podrían reemplazar 030–032 y el arranque A2 en la reconstrucción. Dictámenes favorables para 06, [134], control_parejas_simples.md v2 incluida la corrección, y control_codificacion.md con dependencia adicional de (559).

## 2026-12-15 06:00:16 -0300 (America/Santiago) · Estimación angular antes de controlar contactos uniformemente

[135] con dictamen favorable y nueva adenda para h³/log⁴, [136] a revisión. En (990) se propone una mejora de exponente L/log L mediante la inversión desde la última marca y la cota adaptada para los precios auxiliares. [136] no necesita (515) ni (525). Capítulo 07 con dictamen favorable y precisiones v2.

## 2026-12-15 06:09:26 -0300 (America/Santiago) · Edición 2.6 y primera prueba breve sin facetas

Dictámenes de [136], 08 y 09 favorables. La prueba de 09 deduce (9.2) con la escala de [133] y el control de (8.3) previo a activar los contactos. Único recorte temporal en el que se usa el piso de pares. Control de la edición 2.6 completo, palabras finitas, traslado, triple compilación, verificación de fórmulas, render, inspección y SHA-256. Se conserva en historial/edicion_2.6/.

## 2026-12-15 06:13:53 -0300 (America/Santiago) · Dos listas disjuntas y ley en un contacto

En prueba_kpz/ escritos 10 y 11. El lema 18 se obtiene de (9.2), (1.10)–(1.11), la regla de pares y un programa de mezcla finita. Para la proposición 19 se retiró un intervalo al contacto, con (8.11) en la envolvente corta. Se han solicitado controles. Candidata nueva de piso de semilla por la suma reordenada de k núcleos, en desarrollo por revision_base. Se acorta el estado guardando el detalle completo en el corte de la edición 2.6.

## 2026-12-15 06:21:54 -0300 (America/Santiago) · Control espacial y una candidata de potencia independiente de la activación

10 y 11 con controles favorables. Prueba de cierre de los contactos a edades finitas en 12, y cota C(√(np)+p²) con la misma clase de pesos en 13. En fuentes/cruce.md v1, (C4) admite derivadas laterales y (C19) se apoya en reordenación de sumas sobre k losas. Candidata significativa por revision_coronas en revisiones/135.md segunda adenda V.2–V.9, potencia vertical antes de la activación. Huella fb44b5008ce0 registrada sin modificar el PDF. OSBD revisado a las 06:20, eje [404] sobre visitas a intervalos y densidad fija N377–378 sobre suavidad de consultas, mecanismos a examinar independientemente.

## 2026-12-15 06:26:43 -0300 (America/Santiago) · Reutilizar la mejor mejora del bloque

Dictámenes favorables de 11 a 13, nuevas precisiones 12–13 v2 con v1 archivadas. Control favorable de fuentes/alineacion.md, incluidas las variantes por dos copias. [137] v1 a revisión. El paso nuevo (1000) exige pisos de conexión al redibujar por asociación condicional y comparte la mejor travesía, incluidos todos los retornos, para ambos destinos. Se propone la cota C(√(np)+p log¹⁰⁰(C+p)) antes de la duplicación y (1002) para órdenes variables de 135.

## 2026-12-15 06:32:46 -0300 (America/Santiago) · Una sola entrada y dos ofertas

[138] a revisión y capítulos 14 y 15 de la reconstrucción escritos. Dictamen favorable de fuentes/cruce.md, (C1)–(C21) y su adenda. En 15 §6 se prescinde además del cambio de precio al usar el flujo a la llegada donde se mide la desviación. Para la proyección de ceros de [090] basta (15.6), sin recurrir a un piso previo de varianza. Surge la posibilidad de no restringir la segunda punta. Se actualizan las huellas de 136 por precisión bibliográfica y se conserva el histórico.

## 2026-12-15 06:43:02 -0300 (America/Santiago) · Una prueba de piso sin activación de una ventana

[137] y [138] v1 y capítulos 14 y 15 favorables. [139] v1 y capítulos 16–17 a revisión. (1008) por dos ofertas y reordenación de itinerarios. En 16 se usa sólo la primera línea en la proyección de ceros con destino libre. La recuperación del piso para cualquier entrada en (17.4) usa una única oferta alta independiente de la entrada. Dos nuevos frentes de simplificación, la adenda de Bernstein en revisiones/137.md y la potencia previa a los contactos. Esta última tiene un primer dictamen favorable en revisiones/control_potencia_previa.md, con adenda de simplificación propia a revisar.

## 2026-12-15 06:49:50 -0300 (America/Santiago) · Dos extremos de cola antes de la ley límite

Controles favorables de 16–17 y [139] con precisiones de umbral en 17 v2 y anclaje en 139. [140] y [141] v1 a revisión. Se gana todo el campo en una ventana con coste exp(−Ck) y se obliga a perder incluso a todos los caminos con una punta en la caja pagando exp(−Ck²) en nivel kσ_{T/k}. Tras [109] y con silencio terminal se obtienen los pisos condicionales de (1023), coste z^{3/2} a derecha y mín(z³,zT^{1/3}) a izquierda. Un techo cúbico para la izquierda tendría rango a lo sumo T^{1/6}. El control de Bernstein previo a la semilla es favorable con variante propuesta que sólo emplea órdenes fijos de (559).

## 2026-12-15 06:57:39 -0300 (America/Santiago) · Coste del silencio y Bernstein con tres precios

Controles favorables de 140 y 141, con propuesta para conservar diámetro y exigir sólo primer momento del máximo de entrada en revisiones/141.md. [142] v1 usa (1028) con dos cantidades distintas de losas para reducir a tres los precios y sólo órdenes fijos de (559). Controles de P1–P8 favorables en revisiones/control_potencia_abreviada.md. Preparación de una alternativa por Efron–Stein sin usar la regla de pares. Consulta OSBD hasta N386–389 y eje [411], ambas de sólo lectura.

## 2026-12-15 07:04:25 -0300 (America/Santiago) · El mismo primer cruce desde una hipótesis de varianza grande

Control favorable de 142, autorrevisión de partes comunes con la fuente. [143] v1 a revisión. Al retirar una losa y trasladar conjuntamente el futuro en un desplazamiento determinista se compara el original con el redibujo mediante la misma lectura. Efron y Stein y una elección de edad por promedio fuerzan (1035) a todas las escalas intermedias si falla toda mejora de potencia. [144] v1 aplica el mismo índice (1046) en el escenario V de varianza o en H que sí usa (524). Se obtienen los datos (1052)–(1054) sin comparar las longitudes de los dos lados. Control de fuentes/cola_kpz.md favorable con candidata a techo de cola izquierda de coste mín(z³,zT^{1/3}) sobre cuatro coordenadas.

## 2026-12-15 07:13:12 -0300 (America/Santiago) · Comparación de franjas y colas de la altura

[143]–[145] con controles favorables, incluidas ambas rutas de entrada. [146]–[147] v1 a revisión, con prueba del techo de déficit de una consulta o de la peor en toda la ventana de cuatro coordenadas por canales disjuntos. Junto a (1023) fija el exponente del coste de la cola izquierda como mín(z³,zT^{1/3}) y a derecha z^{3/2}. Al pedir el déficit en todas las llegadas en una ventana de radio R√z T^{2/3}, [147] propone que se recupera Rz³ sin el cambio de régimen en el plano y precios suficientemente próximos. Primera verificación de la adenda de ganancia de tubos en su fuente, falta desarrollo numerado.

## 2026-12-15 07:20:34 -0300 (America/Santiago) · Desviaciones por secantes y precisión al promediar

[146] v1 con dictamen favorable tras incorporar la suma por coronas de (1024) para la cola derecha de equilibrio promediada. La excepción de entrada de probabilidad fija sólo basta para pisos. Original en historial/antes_de_2.7/. [148] v1 en revisión. Se propone una estimación sobre los cuatro extremos en radio ampliado W=mσ²(T/m) y con fallo exponencial en m, anterior a (795). Para encoger las escalas en el primer momento exponencial se necesitan N hijos con N fijo grande y no basta invocar el factor de las potencias puras de 124. En la segunda etapa basta interpolar anclas sin moverlas según la consulta. Recibidas las fuentes piso_invertido.md y paisaje_adaptado.md, sin elevar a resultados.

## 2026-12-15 07:22:54 -0300 (America/Santiago) · Edición consolidada 2.7 hasta 147

Dictamen favorable de [147] con repetición del margen angular en (1072). Con [146] se distingue el coste del déficit de una lectura de la exigencia simultánea en todas las llegadas. Consolidados Markdown, TeX y PDF de 612 páginas, 151 capítulos y 1074 etiquetas. Compilación, controles de palabras y traslación, enlaces, render e inspección de los añadidos correctos. Rehechas las huellas tras el dictamen completo de 147 y repetido el verificador. Copia en historial/edicion_2.7/.

## 2026-12-15 07:27:24 -0300 (America/Santiago) · Tubo de trayectorias y primer encuentro inverso

[148] v1 control favorable. [149] v1 a revisión extiende las prescripciones a todos los extremos de dos recintos, todas las entradas bajo una sola envolvente y todas las casi óptimas. (1085) plantea coste cúbico para una excursión de signo fijo durante todo un intervalo interior, usando (1074) sin malla de inclinaciones. Control favorable de la propuesta de primer encuentro en el adjunto en prueba_kpz/controles/piso_invertido.md. Consulta externa sólo en lectura a N398–401, en particular operadores desde espigas, y eje hasta [417] en revisión.

## 2026-12-15 07:33:00 -0300 (America/Santiago) · Correlación del plano y separación en dos futuros

Dictamen de [149] favorable con precisión de intervalo completo en (1083) y una adenda para el techo condicional fuera de una sola excepción de entradas. [150] en revisión. Dos umbrales de alturas diferentes, (1024) y (1015) dan un piso de covarianza y de mezcla que coincide en orden del exponente con el techo de 148. El régimen n≫T se paga por listas. (1094) identifica la ley de la distancia bajo el peso cuadrático de las influencias en el experimento de [001].

## 2026-12-15 07:38:11 -0300 (America/Santiago) · Una marca común y oscilación del núcleo a dos puntas

[151] v1 candidata. Una diferencia de niveles finita da (1098) para aplicar BK sin conocer la constante de la cola derecha. Con el control espacial (1099) y el traspuesto (1100) se logra una marca común a todas las óptimas y ausencia de dos casi óptimas disjuntas. Probabilidad de orden exponencial en el índice de inversión del ancho W, en particular exp(−Θ(n³/T²)) para T^{2/3}≤n≤T después de (795). Cubre todas las semillas de una ventana por un lado, perfiles próximos a la recta por otro. El coste de transición angular de revisiones/coste_angular.md recibió primer dictamen favorable para (CA1)–(CA10).

## 2026-12-15 10:13:19 -0300 (America/Santiago) · Objetivo prioritario de artículo autónomo

Cambio de instrucción a las 10:10 Santiago. Archivados AGENTS, GOAL, estado, registro y todo el árbol de producción previa de prueba_kpz/ en historial/2026-12-15_1010/. GOAL_BD.md v3 y AGENTS.md locales fijan el objetivo de artículo en inglés y revisión crítica separada. Los tres revisores nuevos trabajan sin heredar los dictámenes de los anteriores. [150] tiene dictamen. La revisión de [151] quedó interrumpida y se relega por el objetivo nuevo.

## 2026-12-15 10:19:21 -0300 (America/Santiago) · Paso al adjunto y reservas iniciales

Actualizados los capítulos españoles 10–13 y 15–16 para usar el capítulo 07 nuevo, sin trasladar automáticamente los dictámenes de la regla de pares. Reserva de fundamentos en 04 sobre independencia entre intervalos sin confinamiento. Hay que separar el máximo real y el producto auxiliar. Reserva en la aplicación a Baik–Rains de [121] sobre la prueba general de CFS, verificar la vía de MQR y Ferrari–Spohn. Los tres lectores a ciegas siguen trabajando.

## 2026-12-15 10:24:52 -0300 (America/Santiago) · Relojes, forma y dos primeras reservas

Primera sección matemática inglesa desde la actualización hasta el conector con dos ofertas de precio. 04 §2 de los capítulos españoles ahora aclara que se impone confinamiento para la independencia. Dictámenes y alcance en prueba_kpz/REVIEW.md. Al enfocar [106] no mezclar los pesos de [104] y RC.

## 2026-12-15 10:29:33 -0300 (America/Santiago) · Diferenciabilidad y equilibrio en inglés

Secciones 02 y 03. Se prueba la variación logarítmica uniforme de las pendientes de apoyo, permitiendo átomos al principio. El equilibrio minimiza el flujo menos precio por dirección. Se obtiene el acoplamiento como función del pasado con la condición correcta de densidad y el control de martingala por una sola prueba a desplazamiento determinista. Las dos pasadas TeX con BibTeX de prueba no señalan errores ni referencias ausentes. Tres informes recibidos y tres nuevas revisiones ciegas activas.

## 2026-12-15 10:31:48 -0300 (America/Santiago) · Exclusión de facetas terminales en el manuscrito

La prueba recoge el mecanismo de [128] con la competencia de [132]. La estimación del máximo en una losa admite un intervalo libre. Sólo el producto de ensayos disjuntos se usa para los recorridos confinados y las reservas deterministas se pagan una a una. En el precio extremo hipotético sólo entra primera media. La ley de la forma al frente no se identifica con una ley a distancia fija del extremo.

## 2026-12-15 10:35:31 -0300 (America/Santiago) · Coalescencia y cota espacial preliminar

Secciones 05 y 06 escritas, compiladas sin alertas. Las proyecciones inversas se acotan nivel por nivel primero en cajas. El conjunto de testigos para orígenes separados hasta M se elige con el futuro. En el cambio de la distancia de los destinos se comparan cuatro saltos con dos lecturas ordinarias en integrales distintas y se paga logaritmo de la edad.

## 2026-12-15 10:38:47 -0300 (America/Santiago) · Primer encuentro por el núcleo adjunto

Sección 07 de la versión inglesa. La familia ganadora se transporta por el reloj emisor y la perdedora llega al hueco que puede recibir un reloj auxiliar. La primera intersección se conserva al comprimir una familia posterior recuperable, sin parar en una fecha elegida por óptimas. En la ley al retirar la marca del encuentro la deuda es cero y se usa la regla original. Piso inicial del orden de la raíz dividido por logaritmo de edad. Revisar esta prueba otra vez al recibir el informe de contactos.

## 2026-12-15 10:42:47 -0300 (America/Santiago) · De las oscilaciones al primer control de la tangente

Secciones 08 y 09. Las escalas de secantes se controlan sin suponer unicidad de la dirección. Se elige una edad comparable a S^5 para el piso de la tangente y se demuestra concavidad estricta en todo el intervalo sin activar contactos. Esto todavía no da un desarrollo parabólico. Incorporar las precisiones de contactos y anillos de los últimos informes.

## 2026-12-15 10:46:55 -0300 (America/Santiago) · Calibración del cruce y ley de un contacto

Secciones 10 y 11 del artículo. Umbral S(c,h) por una mezcla finita y dos listas disjuntas sin restricción intermedia. La retirada de un intervalo da el control de las pruebas raras multiplicado todavía por el supremo normalizado de los contactos. Llegó el último informe de la primera ronda ciega, de curvatura. Estudiar su simplificación §§3–4 y el argumento de PA §8 al cerrar las tasas.

## 2026-12-15 10:50:18 -0300 (America/Santiago) · Ley de contacto y oscilación espacial sin pérdida

Secciones 12 y 13. La selección adaptativa se elimina en eq:selection antes del cambio en ley. La prueba de los dos máximos recorta la ganancia incluyendo todas las excursiones de regreso. La tabla de donante y espera del corolario de ganancia da déficit ordinario cero en las dos orientaciones. En cada orden fijo la norma del máximo de los incrementos corregidos es O(√n), uniforme en las edades, y en el equilibrio hay piso para ambos signos. No se usa una simetría temporal de la regla.

## 2026-12-15 10:54:07 -0300 (America/Santiago) · Escalas intrínsecas

Sección 14. La comparabilidad de las masas se obtiene por el cruce con una única entrada aleatoria a precio q. Se usa v C¹, ya obtenido. La cota de potencia se deduce de la distancia en norma a corte fijo y el piso T/L de una inserción en un tubo determinista, que también da B⁴≥dT. Sigue pendiente probar el piso de orden B².

## 2026-12-15 10:58:08 -0300 (America/Santiago) · Dos extremos y piso intrínseco

Secciones 15–17 integradas y compiladas. Sólo H y el adjunto en los mismos relojes para (15.2), el traspuesto al invertirlos para calcular la simetría en ley en el límite. La proyección de los ceros usa una punta libre y un desplazamiento determinista para producir certificados disjuntos salvo coste pequeño. Ganancia uniforme en la ventana y piso intrínseco también para la varianza condicional media. Control para las futuras cajas de cuatro variables desde thm:predict. No se usaron exponentes KPZ ni una definición del paisaje.

## 2026-12-15 11:01:14 -0300 (America/Santiago) · Ajuste en cuatro variables

Secciones 18–19. (655) se obtiene por bisección con ambos signos. El descuento completo se recupera aplicando el techo otra vez a la conexión. (656) usa testigos crecientes de existencia de un fragmento, aun si el camino que motiva la partición reutiliza relojes. Para el módulo se comparan con un par de fechas comunes interiores. Comprobados el error en probabilidad de la lectura cruda y los momentos con piso. Se admite desde el comienzo el cambio acotado de ambas unidades.

## 2026-12-15 11:03:28 -0300 (America/Santiago) · [152] · Cota transversal funcional y geodésicas

Nueva nota avances/152_registro_transversal.md con (1104)–(1106). La sección 20 de prueba_kpz/ reemplaza los registros (875) y la doble prolongación para (876) de [119] por un único supremo ponderado por cada horizonte. Se deja margen en posición, duración y descuento. Es un funcional que converge conjuntamente en cuanto converge el campo. Con el sorteo por celdas se obtiene una realización de todos los experimentos sin extraer otra subsucesión. Se cubren consultas adaptativas y caminos de déficit o(escala). No se deduce aún la unicidad de las geodésicas ni la identificación. Pedido control ciego específico.

## 2026-12-15 11:07:17 -0300 (America/Santiago) · Ramas y unicidad para datos independientes

Secciones 21 y 22. La llegada física libre de costes de origen usa el sesgo de 17 y permite (664) con sólo m etiquetas. Para orígenes de equilibrio y edad finita se usa una sola cota de crecimiento ponderado desde el centro de la ventana. Para el máximo con precio de dos puntas, (TA5) y la aproximación de toda geodésica por casi óptimas de la sección 20 implican directamente (680) a través de franjas deterministas de radio y duración positivos. La prueba de inexistencia de átomos emplea un umbral fijo y la de unicidad el máximo exterior que evita una franja. Ningún dato dependiente de los relojes se da por independiente.

## 2026-12-15 11:08:19 -0300 (America/Santiago) · Control independiente de [152]

Recibido controles/referee/registro_transversal.md sobre §§18–20 y los insumos declarados. Se incorporaron precisiones en las secciones 19 y 20, incluida la selección explícita del nivel para la aproximación de caminos y el carácter local del umbral de acceso.

## 2026-12-15 11:09:40 -0300 (America/Santiago) · Consulta elegida con los mismos relojes

Sección 23. (681) en la versión cualitativa uniforme que basta para (690). Mecke para todos los cobros del elegido, sector opuesto revelado en la tupla fija y dominación por asociación en el sector libre. Se resolvió la consulta elegida con una lista de posiciones exterior y el máximo para destinos en un único intervalo por posición, permitiendo que las rutas aislada y exterior terminen en sitios distintos. Compilación provisional limpia, 82 páginas.

## 2026-12-15 11:11:48 -0300 (America/Santiago) · Frecuencia de las pruebas de trayectoria y de entrada

Sección 24. Detector de oscilación de equilibrio por una pareja de velocidades y una secuencia de comparaciones en edades diádicas. Los testigos se leen en tiempos finitos. Se pagan por una extracción de intervalos disjuntos, sin multiplicar probabilidades sobre el equilibrio mismo. Pruebas adaptadas a un solo lado por torre y presupuestos fijados antes de mirar el centro. Se demuestran los controles simultáneos en los centros de una lista polinómica.

## 2026-12-15 11:15:27 -0300 (America/Santiago) · Renovar una franja y prescribir dos premios

Secciones 25–26. Una visita interior se estima cortando y usando una unión. Para obtener el premio elegido hay un índice determinista de prefijo con probabilidad suficiente. Su suceso local queda contenido en un suceso creciente con coste relativo polinómico. Control de todos los caminos que salen y vuelven y de dos operaciones distintas, sustitución de una banda para listas diversas y prescripción de niveles con encuentro por una pareja de intervalos cortos. Se obtuvo la reunión de las geodésicas entre extremos en ventanas fijas en el tercio medio.

## 2026-12-15 11:20:48 -0300 (America/Santiago) · Coste de cambiar de grupo en la muestra de separación

Secciones 27–28 reconstruidas. Se fija el intervalo posible de edad antes de condicionar, se cobran las consultas aisladas de más tarde a más temprano, se renuevan franjas y se recuperan sus fechas y ubicaciones en orden inverso desde el ambiente modificado. El coste de la lista se paga con los pesos y retardos de los aumentos estrictos, también cuando las ofertas son reales. Compilación limpia, 101 páginas provisionales.

## 2026-12-15 11:23:21 -0300 (America/Santiago) · Datos exteriores con saltos de consulta y posiciones libres

Sección 29. La probabilidad condicionada se obtuvo integrando las intersecciones de coronas temporales con cada recinto fijo. El control de ofertas aprovecha la pérdida de cambio en un corte común. El control del salto admite hasta 2⌈log² n⌉ filas, desplazamiento de la pareja polilogarítmico y el uso de los dos lados de las marcas por Mecke. Compilación limpia.

## 2026-12-15 11:26:39 -0300 (America/Santiago) · Empalme con una sola fecha y conservación de registros

Secciones 30–31. Sustitución de una hija de la separación común. La suma de diámetros de las excursiones paga todas las vueltas. Estabilidad por enlace hacia la salida y corrección del prefijo. Se resortean sólo radios fijos de las puertas incluso si falló la preparación. Las exigencias se prueban primero en completaciones auxiliares, la clasificación se transfiere al ambiente efectivo por prolongaciones a radio W/2. Independencia a ciegas pedida para §§24–31. Compilación limpia, 112 páginas.

## 2026-12-15 11:28:45 -0300 (America/Santiago) · Alineación y respuesta al trasladar un grupo

Sección 32. El conteo de orígenes para una entrada ligeramente inclinada da el control de todas las fases de las escaleras. El olvido de dos entradas independientes a la misma edad tiene cota por arista CT^(-1/8) por la variación en dos ramas y [092]. Se obtiene la identidad de respuesta integrada en el pasado, con resta de r²/2 para ambos signos del precio y error de potencia en la masa de edades grandes.

## 2026-12-15 11:30:31 -0300 (America/Santiago) · Una evolución auxiliar y dos densidades

Sección 33. Fatou para déficits y envolvente en el equilibrio. Para sucesos condicionales se rehízo el retiro de la última losa. Se paga una espera en la columna del ganador ordinario o una marca en su vecina. Las lecturas en el perfil real sólo aparecen en el test al final. Se demuestra que las dos densidades son funciones exactas de los registros truncados, incluso para filas sin acceso.

## 2026-12-15 11:31:47 -0300 (America/Santiago) · Transformar una respuesta en una separación

Sección 34. Resorteo en cuatro columnas antes del corte con una o dos copias estrictas para forzar la separación de los ganadores mínimos. Usamos una única arista y un intervalo de fechas de longitud L, tanto en proyección como para la frecuencia. El recorte del cociente a la escala de observación conserva el error absoluto en los estados con denominador cero.

## 2026-12-15 11:33:37 -0300 (America/Santiago) · Acoplamiento por anillos y comparación única del cociente

Sección 35. La ley de separación conserva cada marginal condicional por la torre bajo descensos de duración previsible. El fallo de continuación se mide al comienzo del intento y se cancela el denominador con el peso de la transición. El coste de exponer la respuesta sólo se paga en la pieza final. Se obtuvo el control de las masas totales y de sus proyecciones a la primera escala con la nueva densidad. Compilación limpia.

## 2026-12-15 11:34:33 -0300 (America/Santiago) · Compresibilidad y control de las pruebas Lipschitz

Sección 36. Al borrar la losa entera de la primera celda se obtiene una prueba exterior común a ambas medidas con error O(n^(-1/6)). La proyección da el test de respuesta, el incremento de la varianza de las sumas espaciales, la cota positiva y la continuidad Hölder de χ, sin hipótesis de sumabilidad absoluta.

## 2026-12-15 11:35:52 -0300 (America/Santiago) · Control ciego de las secciones 24–31

Se completó el informe puertas_ingles.md. El lector comprobó la clasificación de las bandas y su transferencia, condicionado a los insumos anteriores. Corregidas en las secciones 27 y 28 dos remisiones a 12 en lugar de 26. Queda para la revisión integral de las referencias el control semántico que no detecta LaTeX.

## 2026-12-15 11:37:25 -0300 (America/Santiago) · Límite browniano y comparación de máximos

Sección 37. Comparación por suavizado gaussiano para cada hueco completo de sitios, con redondeo de premios una sola vez por intervalo. El nivel común sale de la esperanza aunque se cruce el origen. Identificación por ortantes y cota de acoplamiento para el perfil en compacto. Solicitada lectura ciega de §§32–37. El borrador compila limpio, 130 páginas.

## 2026-12-15 11:39:33 -0300 (America/Santiago) · De la respuesta a la curvatura clásica

Sección 38. Una sola familia de máximos y el mismo browniano para los precios vecinos. Se restringen los orígenes para derivar por cambio de media normal. Para el piso se recorta sólo la deriva, se conserva todo el conjunto de ofertas y se transfiere la cota por el orden de dos coeficientes. Se obtienen las dos tangentes y después la convergencia sumable de las diferencias segundas. No se utilizó ningún límite de campos. Compilación limpia.

## 2026-12-15 11:43:46 -0300 (America/Santiago) · Exponentes, normalización y soporte por empalmes temporales

Secciones 39–40. Escalas s³=aχ²/2, ℓ³=2a²χ, altura T^(1/3), posición T^(2/3) y cola de separación. Nueva nota [153]. El soporte simultáneo de las casi óptimas se prueba con una sola puerta por tiempo y conectores independientes de esas puertas. El control del soporte funciona antes de conocer la curvatura. Lectura ciega pedida de las secciones 38–40, incluyendo esta variante y sus constantes. Compilación limpia, 138 páginas.

## 2026-12-15 11:46:59 -0300 (America/Santiago) · Control de las masas de respuesta

Revisadas las observaciones de masas_ingles.md. Se especifican el régimen de n y la inclusión que permite usar el certificado de reemplazo aun para descendientes que ya no contienen el punto de separación. Nueva revisión integral al terminar el artículo.

## 2026-12-15 11:48:23 -0300 (America/Santiago) · Coeficientes verticales y prueba de soporte

Llegó soporte_ingles.md, lectura independiente de [153] y §§38–40. Se aclaró el contraste entre las dos derivadas segundas de Legendre en la vertical.

## 2026-12-15 11:50:51 -0300 (America/Santiago) · Comparación de núcleos y localización exacta

Secciones 41 y 42 en inglés. Comprobaciones de (827)–(830) en unidades clásicas desde el campo reescalado, la invariancia, la compresibilidad y el control de excursiones. Para la referencia, DOV v7, incluidos el control de cuatro variables y la aproximación en última pasada browniana, y BSS v8 para invariancia. Toda igualdad de ruido se exige sobre las dos copias y las listas antes del paso al límite. 143 páginas, compilación limpia.

## 2026-12-15 11:53:29 -0300 (America/Santiago) · Factor cúbico y comparación en variación total

Sección 43. La media en deriva fija la serie cúbica mediante un cociclo. Se separan las inclinaciones gaussianas reales de la serie formal y el paso por dos convoluciones independientes. Se cita el antecedente del factor cúbico verificado en la fuente de FPP. 146 páginas, compilación limpia.

## 2026-12-15 11:55:29 -0300 (America/Santiago) · Itinerarios adaptativos y barreras

Secciones 44–45. La suma de leyes restringidas sobre finales de visita da un núcleo de probabilidad en cada prefijo. Se acotan los dos contactos necesarios en la primera columna mediante traslaciones gaussianas y asociación en sentidos opuestos. Se obtiene error medio de orden d^(6/5) para una losa de duración d. Compilación limpia, 150 páginas.

## 2026-12-15 11:57:07 -0300 (America/Santiago) · Identificación de la acción sobre una entrada

Sección 46. Se obtiene la igualdad para la medida de parejas incluyendo el nivel absoluto, la continuidad en bolas de perfiles sublineales y las aproximaciones por listas de espigas. Enviadas §§41–46 a lectura ciega. Compilación limpia, 153 páginas.

## 2026-12-15 11:59:03 -0300 (America/Santiago) · Control de cercanía con ramas brownianas independientes

Sección 47 por [117]. Contrastadas (D.1) de BSS y la objeción al final de la sección 3 de DZ v3. Se recupera la ley de una sola columna, y un par de cotas inferiores independientes en el acoplamiento para esa columna. La estimación de probabilidad para una variación junto al máximo alcanza el exponente 0,921 antes de redondearlo a 0,9. No se condicionan las ramas al éxito de las comparaciones.

## 2026-12-15 12:01:08 -0300 (America/Santiago) · Reconstruida la identificación del campo

Sección 48. Exterior medible y lectura única para consultas compatibles. En incompatible, se cancelan los términos lineales antes de restringir por el éxito y se paga sólo el resto cuadrático. El vector conserva B al completo. Se pondera su ley y se comprueba la pérdida de todas las rampas en cada lista ordenada. Teorema del paisaje en el artículo con controles de insumos en curso, sin recurrir al teorema reservado. Solicitada nueva lectura ciega de la identificación conjunta. Borrador de 161 páginas.

## 2026-12-15 12:02:32 -0300 (America/Santiago) · Nueva nota [154], acoplamiento hasta la fecha de entrada

Se agrega el registro del déficit de la recta y se demuestra su convergencia conjunta mediante el acoplamiento previo de [152]. La segunda realización con el registro negativo retiene el control casi seguro a duraciones pequeñas. Se prueba (1109) simultáneamente para recta y equilibrio, sin continuidad en tiempo cero para la semilla. Pendiente de revisión.

## 2026-12-15 12:04:02 -0300 (America/Santiago) · Perfiles en los mismos relojes y fecha cero

Sección 49 con [154]. Convergencia conjunta de las tres lecturas en cada norma de error uniforme sobre compactos, incluso a.s. hasta cero para la entrada libre. Identificados los orígenes y caminos en unicidad, con distinción entre exactos y aproximados para momentos. 163 páginas, compilación limpia.

## 2026-12-15 12:06:11 -0300 (America/Santiago) · Aproximación por geodésicas exactas

Sección 50. Se deduce la unicidad entre tiempos estrictamente interiores desde un número finito de trazas y la anticoncentración de §22, condicionando sólo en información exterior. Cotejo de Dauvergne, redes, v2 lema 3.3 como antecedente. Las aproximaciones por óptimos exactos pueden variar los extremos cuando el par límite no tiene unicidad. Solicitada lectura ciega de 49–50, incluida [154]. 166 páginas, compilación limpia.

## 2026-12-15 12:08:50 -0300 (America/Santiago) · Tres leyes y varianzas. Apéndice de la identificación estacionaria

Sección 51 y apéndice A. Leyes Tracy–Widom con 2^(-2/3) para GOE y unidad para GUE en coordenadas normalizadas. Cotejadas en origen las constantes y convenciones del apéndice sobre Baik–Rains. Hay un problema en la inclusión de CFS (2.16), registrado en REVIEW.md. La ley de equilibrio queda por la comparación de MQR y FS con NQR a una fecha. Covarianza al borde con [154]. Compilación limpia, 170 páginas provisionales.

## 2026-12-15 12:09:50 -0300 (America/Santiago) · Control de la identificación inglesa

Recibida y examinada conjunta_ingles.md. La revisión admite las premisas de §§1–40 y contrasta la aplicación posterior, incluidos los orígenes coincidentes de las perturbaciones del horizonte. Los dos controles análogos de transición y de perfiles continúan.

## 2026-12-15 12:14:54 -0300 (America/Santiago) · Teoremas principales y medibilidad de lecturas

Incorporados portada, introducción, bibliografía del modelo y cinco teoremas principales. Contrastados Seppäläinen, Penrose, Chatterjee y Sudijono. Se recibió perfiles_ingles.md. El apéndice B prueba la medibilidad sobre compactos arbitrarios por proyección de condiciones cerradas en volumen finito. Se precisan el sentido casi seguro y la unicidad referida sólo al límite. Borrador 177 páginas.

## 2026-12-15 12:17:26 -0300 (America/Santiago) · Primer artículo íntegro para la revisión de conjunto

Se cerró el corte de 180 páginas de las 12:16, con resumen, cinco enunciados principales, guía de prueba, siete partes de 51 secciones, apéndices y bibliografía. Se archivaron fuentes, PDF y huellas en prueba_kpz/historial/articulo_20261215_1216/. Se inició el control independiente integral en el texto inglés, comenzando por §§1–4 y §§5–9. Todos los dictámenes son internos.

## 2026-12-15 12:23:23 -0300 (America/Santiago) · Relectura de los fundamentos del artículo

En prueba_kpz/controles/relectura_articulo.md se registran la reconstrucción y las pruebas de refutación de §§1–4, con especial control de la extensión en los dos sentidos, los límites de promedios estacionarios y el uso de las franjas de [128]. Ampliadas las justificaciones en el texto inglés. Lecturas independientes aún abiertas.

## 2026-12-15 12:27:41 -0300 (America/Santiago) · Segundo tramo de la relectura del artículo

Releídas las secciones 5–9 sobre el corte íntegro, ampliado el control de la energía inversa y precisado el cambio de perfil en la comparación local de la sección 6. Agregada la tabla del adjunto para ambos sentidos del encuentro, el cómputo de la igualdad tras borrar la marca y detalles de escalas en §§8–9. Compilación limpia de las correcciones en tmp/pdfs/. Ver controles/relectura_articulo.md y las revisiones independientes.

## 2026-12-15 12:31:45 -0300 (America/Santiago) · Control de contactos y primer informe integral

Recibido el informe independiente integral_01_04.md sobre el artículo fijado. Ampliaciones en §§0–4. Releídas §§10–13, incluidos la calibración de una y dos listas y los detalles de la ley tras sustitución. Agregadas precisiones sobre los datos condicionados y el orden de eliminación de las restricciones. Encargada la revisión integral independiente de esas cuatro secciones.

## 2026-12-15 12:35:53 -0300 (America/Santiago) · Comparación de escalas y segundo dictamen integral

Releídos el argumento de las masas de secantes, el de los dos núcleos en los mismos relojes, el del conjunto de ceros y los pisos de varianza. Recibido integral_05_09.md con contraejemplo a la frase ambigua de §6. Su reparación coincide con la ya escrita. Se documentaron los ejemplos en REVIEW.md y se aclararon en la introducción las dos vías previas al control de contactos.

## 2026-12-15 12:39:11 -0300 (America/Santiago) · Ajuste en cuatro coordenadas, ramas y unicidad

Relectura propia hasta §22 registrada. Precisadas la malla para la interpolación, la convergencia conjunta con los controles de tiempos cortos, la orientación en el conteo, la hipótesis de datos iniciales uniformes y el orden de constantes para la anticoncentración. Los extremos de tiempos aleatorios se controlan con un registro del propio campo. Se conserva la copia inicial leída por los revisores.

## 2026-12-15 12:43:22 -0300 (America/Santiago) · Elección de consultas y premios en regiones prefijadas

Ampliada la explicación de la comparación de un camino con un rival después de insertar todas sus marcas y del precio y fecha elegidos por probabilidades en las modificaciones de §§23–26. Recibido el informe integral_14_17.md con los ejemplos de alcance ya atendidos. Iniciada lectura integral independiente de §§18–22.

## 2026-12-15 12:47:49 -0300 (America/Santiago) · Coste de cambiar de grupo y acoplamiento exacto de valores

Relectura registrada hasta §31. Se incorporaron las precisiones de integral_10_13.md y las del recálculo de §§27–31. Ampliados los cinco tipos de pruebas con constantes en orden, la eliminación de centros y la comparación de cuatro máximos después de cambiar los relojes. Ver controles/relectura_articulo.md. En curso las lecturas independientes de §§18–22 y §§23–26.

## 2026-12-15 12:50:11 -0300 (America/Santiago) · Respuesta y comparación de las dos medidas

Completada la lectura propia de §§32–35. Añadidas la justificación precisa del uso de §21 para la inclinación, la comparación en tres orígenes, la decisión de los dos ganadores por diferencia entera, la cancelación del denominador en cada transición y la desigualdad cuando el numerador puede cargar un estado no visitado. En tmp/pdfs/ compilación limpia de 183 páginas hasta §31.

## 2026-12-15 12:50:58 -0300 (America/Santiago) · Tasa de comparación browniana y curvatura clásica

Auditoría propia hasta §40. Constatada la necesidad de una tasa sumable de segundas diferencias a una escala común. Registrados normalizaciones, comparación truncada y soporte. Prueba local de compilación a 184 páginas sin avisos.

## 2026-12-15 12:56:12 -0300 (America/Santiago) · Segunda versión completa, identificación y aplicaciones

Releídos §§41–51, dos apéndices y enunciados de los teoremas A–E. Precisadas la ley de una visita en la presentación negativa, la medición del evento de casi contacto, la inversión, la cancelación antes de recortar, la libertad de los destinos y la recuperación de la ley estacionaria. Recibido integral_18_22.md y atendidas las dos precisiones. Dictamen de la transición en curso. Segunda versión íntegra de 185 páginas en prueba_kpz/historial/articulo_20261215_1255/ y BD_KPZ.pdf, con SHA-256 d36a9ebc80605668ef4c286456b53d21721df251027b1131fb6de8bb033e6781. Compila a tres pasadas y BibTeX sin avisos. La relectura propia de §§1–51 y ambos apéndices se encuentra en controles/relectura_articulo.md.

## 2026-12-15 12:59:43 -0300 (America/Santiago) · Selección de un representante y precio de la oscilación

Recibido integral_23_26.md. Incorporadas en §§24–26 las precisiones comprobadas sobre los desvíos del orden, la duración completa, la alineación de ejes y los requisitos de la comparación en dos muestras. La desigualdad explícita en §23 ya estaba en la segunda versión. Iniciada la lectura independiente de §§29–31.

## 2026-12-15 13:05:34 -0300 (America/Santiago) · Control de fuentes y alcance de la transición única

Cotejadas las veinte referencias de la bibliografía con las versiones indicadas en prueba_kpz/controles/fuentes_externas.md. GRSZ v2 citado como antecedente público del modelo unilateral, independiente de la demostración. Recibido el dictamen de transición y precisadas las decisiones en §§44–45. Para GOE basta ahora el giro de una hoja con DOV y CQR en §51. Se inició la evaluación independiente de §§32–33.

## 2026-12-15 13:11:22 -0300 (America/Santiago) · Tercera versión íntegra con lectura de §§27–31 y remisiones

Corte inglés a las 13:11 en prueba_kpz/historial/articulo_20261215_1311/, SHA-256 f28781231fdcb97f35dc76f9d9ccba97d440ee287e7920902c2ed3fcb9e997c9, 187 páginas, 711 rótulos, 1393 remisiones, compilación limpia. Corrección al registro de las 13:05, el número de claves de la bibliografía es diecinueve, cotejadas una por una. El Lema A.1 separa el cálculo con una hoja. El apéndice B parte sólo de los conos. Recibidos integral_27_28 e integral_29_31, precisiones incorporadas sobre el anclaje, las prohibiciones, la ventana extendida, los llenados y los cruces de muestras. El alcance de los controles ciegos y de las alteraciones se desarrolla en REVIEW.md.

## 2026-12-15 13:20:27 -0300 (America/Santiago) · Controles locales y tasa para la respuesta

Nuevo control de la cadena entre §§1–13 en prueba_kpz/controles/verificacion_cruzada.md y pruebas de refutación finita en herramientas/ejemplos.py. Precisión del costo en §6. Recibidos integral_32_33 e integral_34_35. En §32 se explicitó una tasa C n² T^{-1/10} en la cola y las restas de integrandos, en §§33, 35 se aclararon filtros y certificados. Se encargaron dos lecturas independientes del tercer corte.

## 2026-12-15 13:29:23 -0300 (America/Santiago) · Del control de las medias a la curvatura

Segunda reconstrucción propia de §§14–40 en controles/verificacion_cruzada.md. Se incluyeron los controles de integral_36_40.md en §§36, 38 y 40, y se agudizó el coste del acoplamiento del perfil en §37. Recibidos los informes de 41–43 y 44–46. Se encargó también el examen externo de cada una de las fuentes y de los últimos teoremas del corte 13:11.

## 2026-12-15 13:33:04 -0300 (America/Santiago) · Transición individual y ley conjunta

Recibidos integral_41_43, 44_46 y 47_48 sobre el corte 13:11. Segunda relectura propia de la comparación y precisiones en §§41–44, 46–48. Nuevo contraejemplo de paridad incluso para matrices estrictamente Monge. Se ensayaron 459.503 listas de rampas en herramientas/ejemplos.py. Dos apéndices, fuentes y lógica reciben controles ciegos adicionales.

## 2026-12-15 13:35:31 -0300 (America/Santiago) · Cuarto corte inglés y cierre de otra lectura propia

Corte de las 13:35 en prueba_kpz/historial/articulo_20261215_1335/, 188 páginas, 712 rótulos, 1401 remisiones y 19 referencias, sin avisos de compilación, SHA-256 19d21496fa6b95bd0f1737bc6e3c05fdeb7054ea9ec0e9b175644756302540bb. Concluida una nueva reconstrucción de §§1–51 y A–B en controles/verificacion_cruzada.md. Aclarada en §51 el ancla de equilibrio en caso de empate de redondeo.

## 2026-12-15 13:45:47 -0300 (America/Santiago) · Teorema D, acoplamiento entre escalas y navegación de las pruebas

Incorporado integral_49_51 y precisada la ley de los relojes en §§0,49,51. La misma muestra física en todas las escalas impediría la convergencia en probabilidad de la altura plana, como muestra la nueva observación en §51. Agregados guía y figuras en §§4,7,14,28,31 con control de destinos y numeración. Compilación de trabajo de 191 páginas en prueba_kpz/tmp/pdfs/.

## 2026-12-15 13:56:20 -0300 (America/Santiago) · Quinto corte inglés con contraste de las referencias y de la lógica

Artículo en prueba_kpz/historial/articulo_20261215_1355/ y BD_KPZ.pdf, 193 páginas, 722 rótulos y 1443 remisiones, huella 6b2c2fffd0801e3a16c63209ed65314251b02d84ac52d38772a60b4bd76b3801. Añadidas las figuras de §§35,44,47 y 48. Incluye los cambios de §§12,24,28,35 tras el informe lógico, transposición por BSS B.1 y control de hipógrafos de MQR en el apéndice A. Se retomaron ataques dirigidos tras una interrupción del servicio.

## 2026-12-15 14:04:49 -0300 (America/Santiago) · Transiciones condicionadas y comprobación de los PDF

Incorporados los informes ataque_identidades y ataque_masas, la cota Π≤1 en §33, la identidad de expectativas marginales dada la historia conjunta en §35 y los cortes temporales de la rejilla en §30. Nuevos controles en herramientas/compilar.py y verificar_pdf.py. Compilación de ensayo en tmp/compilacion-cm9m1l7v con artículo de 190 páginas, 29 fuentes incrustadas y 722 rótulos, todos con el folio esperado. Ensayada la crítica con nueve enlaces entre archivos.

## 2026-12-15 14:09:56 -0300 (America/Santiago) · Dos obstrucciones para una faceta terminal

Integrado el ataque adversarial de la forma. La prueba del borde en §4 usa ahora la covarianza del máximo exponenciado con el conteo de la franja al insertar una permanencia. La revisión crítica incluye también la demostración por superposición. Artículo de desarrollo y siete primeras páginas del informe compilados, con 61 enlaces al artículo.

## 2026-12-15 14:14:56 -0300 (America/Santiago) · Muestreo en los contactos y recuperación en la selección

Recibidos controles/referee/ataque_contactos y ataque_estabilidad, integrados en REVIEW.md. El informe crítico suma 10 páginas y 97 enlaces. Verificados con aritmética exacta la subida de media unidad y el fallo de transmisión de (0,M,0). Registro de las dos absorciones, telescopado del sesgo y convenios del adjunto.

## 2026-12-15 14:21:58 -0300 (America/Santiago) · Revisión cruzada de escalas, estabilidad y acoplamientos

En artículos y críticas se distinguen los dominios de las consultas individuales y de las pruebas simultáneas, el margen de crecimiento de las ventanas y las regiones modificables. Actualizados §§16,20,30,31,36,37 del artículo tras tres dictámenes. La tabla del informe crítico distingue seis protocolos de selección y renovación, y las dos integraciones de la recuperación de franjas.

## 2026-12-15 14:26:28 -0300 (America/Santiago) · Recorte de razones y dos dependencias necesarias

Relectura de §§32–35 y sexta sección de la revisión crítica, 183 vínculos. Se incluye un contraejemplo para la reutilización del interior provisional y otro para el uso de Jensen con sólo las marginales. Comprobados el triángulo de coste r²/2 y la pérdida única de masa singular tras proyección. Nueva revisión de §§49–51 y apéndices en curso.

## 2026-12-15 14:30:20 -0300 (America/Santiago) · Recuperación de la curvatura y segunda comparación de campos

Incluidas en el informe crítico las dos tasas de aproximación browniana, el paso a A_h sin presuponer control de H/U y las pruebas de dispersión. Revisados los dos informes de identificación. §44 precisa los radios y fija el momento de paso a la malla. §48 da una cota aditiva sobre la concentración de la lista incluso con abscisas repetidas. Sometida a 459.503 controles combinatorios en herramientas/ejemplos.py. Artículo temporal 190 páginas y crítica temporal 22 hasta §40.

## 2026-12-15 14:42:26 -0300 (America/Santiago) · Primera versión conjunta del artículo y su revisión crítica

En prueba_kpz/ y su historial/articulo_20261215_1438/, BD_KPZ.pdf de 190 páginas y CRITICAL_REVIEW.pdf de 31. Ambos compilados desde cero sin avisos, cotejados 722 rótulos y 262 enlaces entre documentos y revisadas las láminas. Incluye la objeción a la ruta de [116], el paso alternativo y la guía de relectura personal. Recibidos ataque_equilibrio y ataque_marginal. Dos aclaraciones adicionales de mesurabilidad y anclaje en §§23 y 28. Tres nuevas lecturas independientes en curso.

## 2026-12-15 14:49:28 -0300 (America/Santiago) · Reproducción de los PDF y verificación del argumento de contactos

En prueba_kpz/ se preparó README.md, se aisló el efecto del identificador del directorio temporal que introducía pdfTeX y se reprodujeron los dos PDF con fuentes posteriores al corte de las 14:38. Con --ejemplos y sin esa opción coinciden los SHA de cada uno. Control de las implicaciones de §§1–13 en controles/hipotesis_criticas.md. No se usan en ningún punto las afirmaciones de universalidad de los otros proyectos.

## 2026-12-15 14:57:58 -0300 (America/Santiago) · Identificación desde listas racionales mediante el perfil de mayor deriva

Nueva versión de §§47 y 48, con la ley de una columna por igualdad exacta de sus ortantes. Teorema para funciones continuas de cuatro coordenadas con desigualdad de composición, independencia de hojas sucesivas y transiciones para cada lista de picos racionales. El lema de incremento de §47 basta para usar un solo perfil, el de mayor deriva. La salida anterior conserva su prueba por perfiles pegados. Versión de las 14:56 bajo refutación independiente. Fuente para la cota aislada en el paisaje de referencia, DOV v7 lema 10.4. En la crítica, matriz de ejemplo para la insuficiencia de la comparación de ortantes de DZ y prueba de 2.535 casos.

## 2026-12-15 17:42:38 -0300 (America/Santiago) · Cotejo de escalas, cortes y recuperación del artículo tras la interrupción

Se preservó el estado de las 14:57 en historial/2026-12-15_1740/. Objetivo persistente de esta conversación reactivado. Controles nuevos de §§14–22 en prueba_kpz/controles/hipotesis_criticas.md. Se verificó la discrepancia de folio del teorema de convergencia y se corrigió. Dos dictámenes sobre la copia de las 14:56 sin cierre escrito, se pidió su sustitución. El de identificación sobre las 14:38 dejó informe y un control adicional de DZ a tratar por separado.

## 2026-12-15 17:47:45 -0300 (America/Santiago) · Primera versión estable entregada al usuario y desarrollo separado

Se entregaron los PDF congelados en prueba_kpz/estable_20261215/ a las 17:44 de Santiago. Artículo inglés de 192 páginas (9866044b3d8e83ad) e informe en español de 32 (a6fd60b1c0fe3679), 78 fuentes exactas y manifiesto de 99 archivos. Las copias directas en prueba_kpz/ coinciden y quedan fijas. Instrucciones actualizadas en AGENTS.md y GOAL_BD.md v4. Precisión de los márgenes de (23.1), de las pruebas en tiempos deterministas, de la medibilidad en §42 y de los datos de la lectura en §44 sólo en desarrollo/. Ver CAMBIOS.md. Se recibieron los informes ciegos de la copia de las 14:56. Sin objeción abierta identificada que afecte A–E. Sigue el contraste de §§32–36. No iniciar nuevas rondas generales sin objeción concreta.

## 2026-12-15 17:58:36 -0300 (America/Santiago) · Comparación de masas y distinción entre pesos y proyecciones

En respuesta a la lectura puntual de §§32–36 se detectó un error en el título de una objeción del informe crítico estable, folio 18. La desigualdad $\Pi=0<\mathcal H^\sharp$ puede ocurrir en un fondo completo. Una intervención de cuatro columnas en duración diádica adaptada a la pareja fija prueba $p_C=0\Rightarrow m_C=0$ casi seguramente para las proyecciones. No da uniformidad de la razón. El razonamiento del artículo en los folios 130 y 133 sigue siendo válido sin esta implicación. Se corrigió el desarrollo y se anotó en CAMBIOS.md. Control independiente en contraste_comparacion.md. Se terminaron los cálculos de §§23–40 en desarrollo/controles/verificaciones.md, en particular $H^\eta=\lambda^4$ en la recuperación de la curvatura. No se identificó una laguna abierta que afecte A–E. Ningún cambio de los dos PDF congelados.

## 2026-12-15 18:08:47 -0300 (America/Santiago) · Cierre de los controles en curso y hoja de precisiones de la versión estable 1

Se completaron las verificaciones puntuales y se incorporaron los dictámenes recibidos. La [hoja para el lector](prueba_kpz/desarrollo/Precisiones_v1.pdf) aclara los tres márgenes de (23.1) y demuestra la rectificación del folio 18 del informe. Ninguna de las dos afecta los teoremas A–E según la revisión interna. La caracterización de [116] §5 sigue fuera de la prueba. Se usa la identificación conjunta de §§47–48. El registro por folio está en [CAMBIOS.md](prueba_kpz/CAMBIOS.md).

El artículo y el informe de lectura se mantienen intactos, 192 y 32 páginas. En [desarrollo](prueba_kpz/desarrollo/README.md), dos compilaciones independientes dieron archivos idénticos de 192 y 33 páginas. Se comprobaron los 724 rótulos y los 47 títulos originales, los 277 vínculos del informe nuevo y los once de la hoja hacia el artículo estable. Se preservaron las trece fuentes añadidas o modificadas y se cotejaron las 79 huellas del desarrollo a partir del corte estable y estas trece fuentes. Los controles puntuales figuran en desarrollo/controles/verificaciones.md. No se inició otra ronda general. Sin distribución externa.

## 2026-12-15 18:15 · Santiago de Chile · Nuevo objetivo

Queda en pausa el trabajo sobre BD. Se conservan las dos versiones del artículo y todos los controles. Estado e instrucciones del corte anterior en `historial/2026-12-15_1811/`. El nuevo trabajo se registra en [caracterizacion/REGISTRO.md](caracterizacion/REGISTRO.md), con [objetivo](caracterizacion/GOAL.md) y [estado](caracterizacion/ESTADO_ACTUAL.md) propios.
