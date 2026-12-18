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
