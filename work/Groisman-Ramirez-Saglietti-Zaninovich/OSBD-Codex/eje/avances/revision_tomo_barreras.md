# Revisión editorial independiente del tomo XX · Barreras y cortes en el paisaje de OSBD

**15 de diciembre de 2026. Dictamen favorable para la edición corregida de 54 páginas.** Las tres precisiones de alcance de la portada y los dos enlaces del título de [384, §5] están incorporados en el PDF. No queda una reparación editorial pendiente. Revisé la integración y sus dependencias, contando con los dictámenes individuales para las demostraciones.

## 1. Edición y capítulos cotejados

Archivo | SHA-256
---|---
[portada_barreras.md](portada_barreras.md) | `1aea7b005be380a18187e66f5bb34e3102ffc592bf68a08252dfa38ddb9467ad`
[tomos_eje.py](tomos_eje.py) | `ebf10b93078f3a718570bffa87fd21e2ca780259c51c5c8ebad44e43d0cbb61b`
[manuscrito_barreras.md](manuscrito_barreras.md) | `6a74209ae324c3a6770fac4c4ecdc53c39280a687befed966db45be62a1556a8`
[manuscrito_barreras.tex](manuscrito_barreras.tex) | `572988e2ad33cf770e8ef6b1dc355452a32ddf81a24620f007a1b03ed1c9de2f`
[manuscrito_barreras.pdf](manuscrito_barreras.pdf) | `850302ced2bcdbc739a48cc5abffdd86958bb8aa1fa2df7e0b0f5b816d503b37`

Los prefijos de la tabla siguiente son de SHA-256. Para cada prueba cotejé la huella completa de la fuente con la registrada en su dictamen favorable. El orden y el salto de [378] a [381] corresponden al plan del tomo.

Capítulo | Fuente | Revisión | Página inicial | Etiquetas
---|---|---|---:|---:
[376](376_identificacion_con_parabolas_truncadas_y_puntos_repetidos.md) | `89ecd94953beeeac` | [`74b4ca0223cc15f0`](revision_376.md) | 5 | 6
[377](377_intercambio_cuantitativo_hasta_el_ultimo_intervalo.md) | `85384874a7160103` | [`444b18cf3d202220`](revision_377.md) | 9 | 9
[378](378_cuspides_de_raiz_y_precio_logaritmico_de_fijar_los_origenes.md) | `d500083694d0279c` | [`b1949f049ffeaa4d`](revision_378.md) | 15 | 8
[381](381_equilibrio_aproximado_y_tubos_en_tiempo_reducido.md) | `83d506387d026a6a` | [`f181b67373ce754b`](revision_381.md) | 19 | 6
[382](382_comparacion_de_masas_de_barreras_con_fase_y_direccion_variables.md) | `94fe0cb3cc1559c9` | [`ff62b5efdcf83148`](revision_382.md) | 24 | 7
[383](383_modulo_en_ventanas_crecientes_y_cartas_inclinadas.md) | `e0e5a99d5e110c98` | [`47ddba094d8cb2b6`](revision_383.md) | 31 | 6
[384](384_condicionar_la_entrada_sin_regularidad_ni_cota_de_cardinalidad.md) | `63d193349438f232` | [`4d9b9beec387394e`](revision_384.md) | 35 | 8
[385](385_cortes_casi_optimos_simultaneos_por_dos_horizontes.md) | `3eba4c4c3c0e254f` | [`953f3c5e03d9f5b1`](revision_385.md) | 38 | 8
[386](386_consultas_repetidas_con_precision_y_probabilidad_separadas.md) | `a7c3b5e01ffe59ae` | [`f0ce38d50922c655`](revision_386.md) | 42 | 10
[387](387_busqueda_adaptativa_en_una_lamina_de_ancho_creciente.md) | `66e0af13ec2a290d` | [`b4b866284b7e057f`](revision_387.md) | 48 | 4
[388](388_tasa_del_campo_por_cortes_adaptativos.md) | `08ab770af0269c3f` | [`db5b1f3517f9db41`](revision_388.md) | 52 | 7

## 2. Fidelidad y navegación

* Comparé por separado cada original con el bloque comprendido entre sus anclas en el Markdown integrado. Al normalizar títulos, fecha y rótulo de objetivo, viñetas, espacios, citas locales convertidas a [DFK] y los ajustes de fórmulas indicados abajo, coinciden todos. La portada coincide con el inicio del manuscrito. El verificador en modo de lectura confirmó 11 capítulos, 53 secciones y subsecciones, 179 fórmulas separadas, 1794 en línea y 79 etiquetas. Coinciden el PDF distribuido y el de compilación.
* Se trasladaron fuera de los alineados las etiquetas [376, (5)], [377, (1)], [378, (4) y (6)], [383, (1) y (5)], [386, (7)] y [388, (5)]. El espacio tras $V'(p)=1$ en [381, (1)] pasa a salto de línea. Se conservan los signos, factores y numeración. Cotejé también las series de etiquetas impresas en el margen con las originales por capítulo.
* En el PDF comprobé las entradas del índice, sus destinos efectivos, las cabeceras de capítulo y los marcadores. Hay 24 marcadores, 198 destinos identificados y 456 anotaciones de navegación interna con destino existente. No observé páginas vacías, texto recortado ni fórmulas fuera de caja. El título de la página 37 dirige ahora a las páginas 9 y 15.
* Las 213 referencias numéricas tienen enlace. Las 129 del tomo van al capítulo correspondiente. Las otras 84 llevan a la ficha del tomo que efectivamente contiene el capítulo citado, según sus anclas. Son 4 del I, 3 del V, 40 del X, 5 del XIII, 2 del XVII y 30 del XVIII. Las 18 citas externas conservan sus 11 URL distintas y páginas de destino entre Markdown, TeX y PDF. En este último ocupan 23 anotaciones por los cortes de línea. El cotejo es de los destinos consignados en las fuentes.
* De las 16 fuentes de prueba y lectura de [DFK] identificadas por huella en el texto, 15 coinciden con sus archivos de consulta actuales. La otra es N297, prefijo `6343eccc7c41dc28`. Verifiqué la copia idéntica [N332](../../avances/auditoria_kpz/revisadas/72_unicidad_v1.md) y la correspondencia en [VERSIONES.tsv](../../avances/auditoria_kpz/VERSIONES.tsv). En [376] y [377] se leen las líneas 1–216 de ese corte, hasta (Acciones). Las líneas de la redacción posterior N333 tienen otra numeración. Las huellas de inventarios de dependencias corresponden a las fechas de consulta de cada capítulo.

## 3. Alcance y sustituciones

**Identificación.** En el [tomo X](manuscrito_escala.md) `b2534675d23110dd`, [290, §§2 y 4], y en el [tomo XVIII](manuscrito_frontera.md) `66d9cbe51475d033`, [360, §2], se distingue el inventario histórico del paso empleado tras O91. Se conserva la igualdad de transiciones para cada entrada. Desde ella [377, §6] toma $\delta_1=\delta_2=0$, obtiene (Acciones) con el ruido incluido y suministra [376, (3)]. La concentración conjunta de [376] termina la identificación, incluso con puntos repetidos. Queda excluido el paso con rampas de N297. Esta vía exacta precede a los resultados de tiempo finito. El uso posterior del límite cualitativo en [383] y [385] no presupone la tasa de [388].

**Barreras y selección.** La entrada de [384] es determinista, acotada en su conjunto activo no vacío contenido en el compacto e inactiva fuera. El resultado compara salidas recortadas para cada entrada y permite que el acoplamiento dependa de ella. [385] cuenta celdas en el corte para todas las parejas de extremos. La adaptación de [387] se justifica por la comparación de transcripciones para conjuntos de consultas, sin aplicar [386] condicionalmente a una lista elegida en la misma losa. [388] usa el producto para intervalos de malla deterministas y recupera las respectivas leyes completas.

**Escalas y tasa.** La portada respeta [360, (1)] y [388, (1)]. El piso se toma antes de centrar, el centro que se resta es $T(t-s)v(r)-r(j-i)$ con $r=-G'(c)$ y avance efectivo. Se usan $\sigma(c)T^{1/3}$ y $\tau(c)T^{2/3}$. La dirección y la fase común son deterministas. Para $0<c\le c_0<1$ y $K=cT\to\infty$ hay simultaneidad de extremos sobre cada compacto de $s<t$. El control en $L^p$ vale con $1\le p<\infty$ fijo, y para el crudo se pone cero en el fallo de acceso simultáneo. Un solo paisaje puede acompañar la sucesión. Las constantes dependen del compacto, de $c_0$, de $p$ y de $\gamma$.

En [388] el requisito de [387] da $n^\eta Y^3D^6=n^{2+10\delta}$ en cada paso de horizonte $K/n$. Lo cubre $\log\log K\ge n^{2+11\delta}$. El error $O(n^{-1/3+\delta})$ permite todo $0<\gamma<1/6$ al elegir $\delta$ suficientemente pequeño. La tasa corresponde a semilla en unidades exactas. Para perfiles entre semilla y plano y escalas clásicas del eje la portada mantiene la conclusión cualitativa de [326] con $K,T/K\to\infty$, que requiere además $c\to0$.
