# Revisión editorial de los anexos

Se cotejaron S1–S8 y U01–U87 con el [registro](../../REGISTRO.md), los [dictámenes sobre la primera discrepancia](../../avances/revision.md), las demostraciones reunidas en Z1–Z10 y la [revisión de transiciones](../../avances/objetivo_2/transiciones/revision.md). El [archivo de edición](../fuentes/apendices.json) contiene 95 sumarios y 135 sustituciones en 56 unidades. Esta revisión de alcance y dependencias no certifica de nuevo cada prueba auxiliar.

## Qué se deduce del resultado central

En Z8 se prueba (ObjetivoCU) para el acoplamiento ordenado en origen ordinario, localmente en compactos de pendientes bajo (CU). De ahí se obtiene en Z9 (PresionFinal), una cota superior cúbica. El retorno a Palm por eventos de transferencia positiva requiere ponderar por longitud. Los dictámenes §§79–84 no registran objeciones sustantivas pendientes a esa cadena. Ni la optimalidad de la escala ni (CU) se siguen de ella.

Las implicaciones necesarias de las equivalencias dan ahora sus estimaciones críticas. Entre ellas están el sesgo de velocidad de orden a lo sumo $1/N$ en U59, la incidencia temporal de orden a lo sumo $R^{-3/2}$ de U33 por S7 y el déficit medio de la frontera de orden a lo sumo $n^{-1/2}$ en U83. En U56, sumar el sesgo sobre la ventana de orden $\sqrt N$ y usar la no negatividad en (Vuelta) basta para (Comparacion) una vez conocida la presión. Ninguna de estas deducciones constituye una prueba independiente. Siguen separadas las condiciones sólo suficientes, como el producto de dos supervivencias en el mismo origen de S2 y la observación parcial de U86. El capítulo 8 trata la supervivencia en un único futuro.

## Argumentos descartados y reparaciones

- **S5, U14 y U15.** Se descarta la separación estricta del costo por encima de $1-v'(r)$ para la clase completa de ensayos. En la suma de entropías de S5 se lleva un radio a infinito antes de sumar el otro. El argumento inicial con ambos radios finitos invertía la monotonía necesaria (§44 del dictamen).
- **U41, U74 y S7.** Con información reducida se pagan dos actualizaciones (§43). En (DosContinuaciones) el término controlable se resta, de modo que falla el intento de mayorar con él la varianza. (RestoUnaFila) evita ese paso (§64). La cuenta corregida en S7 incluye la fila $-1$ y el producto de saltos (§68).
- **U36.** La palabra artificial cambia la ley. Z4 introduce dos marcas reales y Z8 controla el costo integrado. Los momentos a un corte fijo no justificaban la integración temporal.
- **U72, U73 y U78.** Los contraejemplos invalidan inferencias para modelos auxiliares. Carecen de propiedades de la dinámica original.
- **U87.** (Varias) queda como intento incompleto. El §4 identifica el fallo de las prolongaciones libres. En el capítulo 136, (Finitas) admite incluso posiciones repetidas con su propio presupuesto de parámetros.

## Controles

Se importó el catálogo con Python sin generar cachés. Las claves son únicas y coinciden en orden con las 95 unidades. Cada búsqueda literal dio una coincidencia al aplicar los cambios sucesivamente. Se preservaron todas las expresiones matemáticas del cuerpo, incluidas 5.319 fórmulas desplegadas y 1.971 rótulos, y la numeración de apartados. Se ensayó la conversión a LaTeX y Markdown. Las adiciones no introdujeron destinos ausentes ni nuevas ambigüedades de rótulo. Las homonimias previas del cuerpo se remiten al índice general. La compilación y el examen de los PDF corresponden al control de la edición integrada.
