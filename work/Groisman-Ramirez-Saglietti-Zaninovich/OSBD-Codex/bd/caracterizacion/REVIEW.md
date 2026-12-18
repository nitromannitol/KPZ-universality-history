# Estado de la revisión científica

15 de diciembre de 2026 · Documento de trabajo privado. Los informes son lecturas internas independientes, sin validación editorial externa. La numeración primera corresponde exclusivamente a [la versión estable](estable_v1/identification.pdf).

## Dictamen y límites

No se ha identificado una objeción matemática abierta que impida el teorema 1.1 del artículo o el corolario 7.4 con sus hipótesis explícitas. La prueba es una reconstrucción del resultado para núcleos, sobre datos racionales. La noción de caracterización y la estrategia con el horizonte se atribuyen a [Dauvergne y Zhang, v3](https://arxiv.org/pdf/2412.13032v3). No se reivindica prioridad del enunciado ni se presupone la corrección de los pasos discutidos de su artículo.

El teorema 8.1 de [la extensión para operadores](operators.pdf) tiene el alcance del **teorema 1.3 de DZ**. También se da la conclusión de su corolario 1.5 a duración positiva. Esta extensión tiene un control específico propio. El **teorema 1.1 de DZ**, a partir de un solo origen a varios tiempos, exige otro argumento. El problema de la comparación de ortantes no se resuelve por disponer del resultado para operadores. Véase [el estudio privado](DZ_ANALYSIS.md). El artículo de BD, las investigaciones de OSBD y los manuscritos de Planar Growth no son premisas de las demostraciones.

## Controles adversariales

Se encargaron por separado y sin circular los dictámenes. A–F examinaron los tramos del razonamiento original y sus reformulaciones. G leyó el artículo completo en inglés con la [copia identificada](auditoria/texto_G/SHA256.txt) antes del cierre. H se ciñó al nuevo argumento posterior a la entrega. En la columna final se indican los controles que conviene repetir si se modifica un argumento.

| Informe | Punto delicado | Cómo se resuelve y dónde mirar |
|---|---|---|
| [A](auditoria/A.md) | Una fila marginal no identifica una columna. El supremo en un denso puede perder masa al infinito. | Para cada vector de umbrales un único máximo de picos prueba **igualdad** de la función de distribución. Luego confinamiento y comparación por orden e igualdad en ley. Lemas 2.2–2.3, pp. 3–4. |
| [B](auditoria/B.md) | La invariancia browniana preserva los incrementos. Dos comparaciones de la misma columna podrían ser dependientes. | Proyección de todo par del horizonte. Para la rama izquierda se usa la deriva alta, para la derecha la baja en coordenadas invertidas. La independencia se afirma antes de condicionar en el éxito. Lema 3.1, pp. 5–7. |
| [C](auditoria/C.md) | Una selección con información del intervalo central falsearía la ley de una entrada. | El exterior sólo fija los caminos, la hoja inicial y la hoja posterior. La elección de la deriva mayor es determinista. Se descuenta el fallo de localización sin insertar su indicador en la igualdad condicional. §5, pp. 8–11. |
| [D](auditoria/D.md) | El conteo de contactos por sí solo no se puede sumar sobre la partición. | Tres trayectorias ordenadas a la izquierda y dos a la derecha cuestan $O((4\alpha\Lambda)^4)$ por celda. Las partes de una sola coordenada de la función característica se cancelan. El resto da $O_\gamma(\varepsilon^4r^{39})$ por intervalo y $O_\gamma(\varepsilon^{25/64})$ en total. Lema 4.1 y §5.4. |
| [E](auditoria/E.md) | La referencia a (30) de DZ no justificaría la concentración. Empates y centros aleatorios. | Se retienen los brownianos impulsores, se cambia su ley para cada entero fijo y se restan los niveles de entrada. Los dos supremos penalizados tienen el mismo conjunto de ceros, sin unicidad de las listas. Lema 6.1, pp. 11–12. El informe también da una reparación con las rampas originales. |
| [F](auditoria/F.md) | Pasar de una hoja completa a intervalos solapados, y no perder los datos racionales. | Se acorta el extremo derecho antes de usar independencia. Las hojas de una partición determinan todas las consultas y las coordenadas racionales determinan la extensión medible por compactos. Lemas 2.1 y 2.3, fin del §6. |
| [G](auditoria/G.md) | Circularidad, versiones externas, cuantificadores temporales de la aplicación. | La demostración de invariancia de BSS se apoya en la construcción independiente de la referencia. El corolario 7.4, p. 15, exige todas las duraciones racionales y una sola normalización por ley límite. [Cotejo de U y D](PLANAR_GROWTH_APPLICATION.md). |
| [H](auditoria/H_operadores.md) | Un operador monótono podría no preservar máximos. El máximo en una celda depende del medio. | Se comparan esperanzas de dos entradas ordenadas y se usa la misma hoja sólo en la referencia. El recorte es previo, los indicadores sólo dependen del exterior y no se selecciona un punto adaptado. En la concentración basta el orden con cada cuña. Lema 8.2 y §8.3 de la extensión. |

## Dependencias y controles negativos

* DOV construye la referencia y provee continuidad, escala, simetrías, orden planar y momentos espaciales. La candidata no se identifica por unicidad de DOV sin haber identificado antes la hoja conjunta.
* Las hipótesis racionales implican composición por cada corte fijo. En el intercambio sólo intervienen tiempos racionales y dos campos independientes. La aleatoriedad de un sitio de optimización no se usa como una razón para atribuirle una ley marginal determinista.
* BSS identifica el horizonte de la **referencia** anclado y su ley en pares no necesariamente consecutivos. Los niveles se tratan aparte. El lema de orden browniano se demuestra en el artículo. La aproximación al pico usa un cambio de media finito de incrementos gaussianos, sin un límite uniforme en las densidades.
* La hipótesis de continuidad previa se puede eliminar. La independencia de intervalos contiguos es consecuencia de la independencia conjunta de cerrados separados, la desigualdad triangular y las leyes puntuales. El corolario 7.1 alcanza con leyes completas en una colección generadora por concatenación, conservando las leyes puntuales en los otros intervalos.
* Ejemplo 1.2 prueba que una acción aislada puede esconder información conjunta, aun con orden planar estricto. El ejemplo 7.2 muestra que omitir la desigualdad triangular sí permite pegar hojas de referencia de modo incorrecto. No se ha establecido minimalidad de las restantes hipótesis.
* La prueba de los picos y (6.3) usa primero dos experimentos, cada uno con su propia pareja entrada–salida. Igualar las leyes marginales de la salida para una entrada aleatoria sin observar la entrada no bastaría para el argumento por condicionamiento.

## Historial y reproducción

1. El dictamen G se refiere a la versión previa de §§1–7 guardada en [texto_G](auditoria/texto_G/). En el cierre se precisaron dos frases en §§1, 5 y el cuantificador universal de la comparación en §7, la extensión por continuidad a tiempos reales y la conversión de varianza browniana. El resto de los archivos matemáticos leídos por G coincide con los del corte.
2. Dos compilaciones independientes de la versión estable produjeron exactamente los mismos bytes. [Datos de compilación](auditoria/identification.build.json) y [verificación PDF](auditoria/identification.pdf.json) documentan 16 páginas, 64 etiquetas, 134 vínculos internos, 17 marcadores y 11 entradas bibliográficas. Se revisó también la composición visual. Los [archivos fijos](estable_v1/SHA256.txt) incluyen las fuentes, herramientas y controles del PDF.
3. La primera extensión usa los mismos siete archivos de secciones y añade una presentación independiente y [§8](extensiones/08_operators.tex). [Compilación](auditoria/operators.build.json) y [verificación](auditoria/operators.pdf.json) documentan 21 páginas y 73 etiquetas. Los paréntesis en (8.5) y la definición separada de $X_i(1)$ se aclararon antes de instalar el PDF. La extensión tiene paginación propia. Nada se reinstala sobre la edición fija.

## Controles de las extensiones sobre las tres hipótesis de DZ

Estos controles se refieren a [la nota de columnas](prelandscape.pdf), posterior a los dos manuscritos, y no alteran los documentos entregados. No se ha obtenido una prueba del lema 3.2 mediante las estimaciones solas.

* [Control I](auditoria/I_particiones.md). La selección del maximizador se hace tras sustituir la esperanza del perfil de referencia por la del browniano inicial. La cota de duración queda sin logaritmo. Incluidos el argumento de contenido, la equivalencia para la holgura de composición y el ejemplo numérico abstracto de Cantor.
* [Control J](auditoria/J_rugosidad.md). Para la separación se necesitan sólo las leyes marginales de cada fila y la comparación hacia adelante. Para la rugosidad se usa la mezcla de dos zonas alejadas en la referencia por [Himwich y Parekh, prop. 3.3](https://arxiv.org/pdf/2404.16801v3#page=13). Los índices admisibles se determinan por la columna futura, independiente de la hoja corta. No intercambiar con independencia condicional dada la columna larga. El corolario 5.2 no implica que la variación cuadrática converja al valor de referencia.
* [Control K](auditoria/K_dinamica.md). Aisló la restricción a ventanas en una única prueba de niveles auxiliares y la cota de pérdida de malla (proposición 6.2). La unicidad de la versión con límites por la derecha se formula en el semieje completo. Cada recta y tiempo se eligen de forma determinista antes de aplicar las afirmaciones puntuales.
