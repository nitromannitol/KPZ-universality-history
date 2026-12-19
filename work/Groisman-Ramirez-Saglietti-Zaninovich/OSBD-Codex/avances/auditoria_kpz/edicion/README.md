# Edición autónoma de la prueba KPZ

La [monografía](../Prueba_KPZ.pdf), su [fuente LaTeX](../Prueba_KPZ.tex) y la [versión Markdown](../Prueba_KPZ.md) proceden del mismo [corte](corte.json). La portada indica el alcance de la revisión interna por IA. El [dictamen](../DICTAMEN.md) distingue el resultado interior de las aplicaciones y la [guía de revisión](../REVISION_HUMANA.md) localiza cinco verificaciones humanas prioritarias. El [archivo del corte anterior](anteriores/ed5e0e9c26aad613f42d511cc5a6d4415d89708e9a80d664e32f6ebf348109a7.zip) preserva sus fuentes, programas, PDF, inventario y controles.

La edición sólo lee originales numerados de [prueba/](../prueba/). Los toma en el orden lexicográfico de su nombre. Excluye siempre `04_caras.md` y requiere `04_listas.md`. El primer corte seleccionó los prefijos 01–12 y 60–76 disponibles el 14 de diciembre de 2026. La segunda edición del mismo día incorporó los originales 13–17 y la tercera añadió 18–28. El [inventario vigente](corte.json) identifica las versiones exactas de la entrega publicada. Los archivos 71–72 continúan el capítulo de 70 y los de 75–76 continúan el de 74.

## Reproducir la edición publicada

Los ejemplos parten de `avances/auditoria_kpz/`. Desde la raíz del proyecto se antepone esa ruta al nombre del script.

~~~sh
sh edicion/reproducir.sh --verificar
sh edicion/reproducir.sh --comparar
shasum -a 256 -c edicion/control/edicion.sha256
~~~

- `--verificar` reconstruye el Markdown y el TeX en memoria, comprueba los archivos y las huellas y vuelve a recorrer y rasterizar el PDF. Usa el [registro tipográfico](control/tipografia.json) del corte.
- `--comparar` además recompila desde auxiliares vacíos, repite los controles de composición y exige identidad byte por byte de las entregas y tablas. Ninguna de estas dos órdenes publica cambios.
- Sin opciones, el script recompone y publica los originales del corte congelado. La verificación y la reproducción usan los bytes preservados en `edicion/cortes/<sha256_zip>.zip`. No hace falta que los originales vivos conserven su versión. Se avisa si hay versiones distintas o archivos nuevos.
- `--conservar` guarda las páginas PNG y los auxiliares propios en un subdirectorio nuevo de `edicion/tmp/pdfs/`. Una ejecución fallida conserva sus archivos para diagnóstico. Por defecto sólo se retiran los temporales de la ejecución satisfactoria en curso.

El TeX es autónomo. En otra carpeta bastan ese archivo, pdfLaTeX y los paquetes indicados en su preámbulo. Se ejecuta dos veces `pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error Prueba_KPZ.tex` o hasta estabilizar las referencias. La figura de portada está trazada en TikZ. [El generador](transcribir.py) usa relojes simulados con semilla fija, actualiza las alturas con la regla de OSBD y conserva la fila en los empates. Es una ilustración del modelo.

## Añadir capítulos y fijar un corte

La opción `--nucleo` usa los originales de la ruta A09, la introducción y la bibliografía. Ejecuta los controles de versiones y de rutas, incluida la versión AC3 bajo (CU). El núcleo de diciembre incluye los prefijos 00–26, 28–55, 61 y 70–77, siempre con la exclusión indicada. Las pruebas opcionales de 27 y 60 se conservan fuera de esta edición. Para obtener un corte nuevo, una vez revisada cada modificación matemática, usar

~~~sh
sh edicion/reproducir.sh --inventario --nucleo
sh edicion/reproducir.sh --actualizar --nucleo --borrador
sh edicion/reproducir.sh --actualizar --nucleo
sh edicion/reproducir.sh --verificar
sh edicion/reproducir.sh --comparar
~~~

`--actualizar` sin selección toma todos los archivos elegibles existentes. `--tramos` acepta prefijos aislados o intervalos cerrados, separados por comas. `--lista` admite en su lugar una lista exhaustiva de nombres de archivo, separados por comas, para no incluir originales aún en edición. El programa ordena los nombres antes de componer. Cada corte conserva el inventario y las huellas SHA-256 de los originales. Los ZIP anteriores se preservan.

La fecha predeterminada es la local. Se puede indicar `--fecha 2026-12-15`. Al cambiar el alcance hay que revisar el texto de portada y, si procede, proporcionar `--aviso "..."` junto con `--actualizar`. Para un cierre de la auditoría se toma el conjunto exacto de `--nucleo`. Los ensayos parciales se prueban con `--borrador`. El control de versiones no sustituye la revisión científica de los cambios.

La publicación se prepara en un espacio temporal separado y verifica después de la composición que los originales seleccionados no hayan cambiado. Cada archivo publicado se sustituye sólo tras superar los controles. Un borrador se prepara de la misma manera, pero conserva el PDF en temporales y no altera el corte.

## Convenciones de fuente

- Un archivo `NN_nombre.md` con `# Título` en la primera línea abre un capítulo. El prefijo 00 corresponde al capítulo introductorio 0. Los demás se numeran correlativamente. Los capítulos iniciados desde el prefijo 60 se agrupan en la segunda parte. Para agregar conclusiones o bibliografía al final se pueden usar prefijos 98 y 99. Un archivo que comienza con `## Apartado` continúa el capítulo anterior.
- Se aceptan dos niveles de apartados, párrafos de una línea, listas simples, negritas, cursivas, código en línea, enlaces HTTP o HTTPS y fórmulas en línea entre signos de dólar. Las ecuaciones destacadas llevan los delimitadores `$$` en líneas propias y, opcionalmente, un único `\tag{Nombre}`. La transcripción conserva el cuerpo matemático y agrega el mismo número de capítulo y fórmula en ambas versiones.
- Una mención `(Nombre)` en prosa remite al único rótulo homónimo de todo el corte o, en caso de homonimia, al de su propio archivo. [La tabla HOMONIMOS](transcribir.py) fija por separado la remisión de `07_encaje.md` a (Costo) en `03_equilibrio.md`. Se detiene la compilación ante ambigüedades restantes. Las menciones de (CU) e (IB) sin ecuación rotulada se registran expresamente y pasan a enlazarse cuando se incorpore la etiqueta. Los nombres impresos junto a las fórmulas vuelven a su entrada exacta en el índice.
- El generador no reduce el tamaño de las fórmulas. Si una expresión excede la caja, [saltos.json](saltos.json) admite un objeto por SHA-256 del cuerpo UTF-8 sin etiqueta y sin blancos iniciales o finales. La propiedad `tex` contiene la composición ajustada. Antes de aceptarla, el editor contrasta los tokens tras retirar espaciados, saltos de línea y marcas de alineación permitidas. Si cambia el original el ajuste pierde su clave.
- La transcripción cubre las convenciones usadas en estas pruebas. No es un conversor general de Markdown. Para tablas, notas al pie, enlaces relativos u otras construcciones nuevas hay que ampliar el conversor y el cotejo.

## Controles y entorno

El [informe](control/verificacion.json) y la [muestra de páginas](control/muestra.jpg) corresponden al corte publicado. El control recorre todos los folios con pypdf y PDFium y todos los rasterizados de Poppler a 100 ppp. Comprueba el tamaño A4, los folios impresos, las cabeceras, la ausencia de páginas vacías, las cajas de glifos, los márgenes de la tinta, los enlaces y sus coordenadas, los marcadores, los rótulos junto a cada fórmula y su folio en el índice. Una apertura de capítulo breve admite un cuerpo desde 22 mm de extensión vertical. Las demás páginas requieren al menos 45 mm. Se comprueban las fuentes incrustadas y el registro de LaTeX, incluidos los avisos de desborde o caracteres faltantes. En cada modificación conviene inspeccionar las páginas afectadas y sus vecinas.

Las tablas detallan [páginas y márgenes](control/paginas.tsv), [destinos por original y línea](control/destinos.tsv), [remisiones](control/remisiones.tsv), [menciones sin fórmula](control/sin_formula.tsv) y [URL externas](control/externos.tsv). Las URL se contrastan con los originales sin consultar la red. Los controles no emiten un dictamen matemático sobre el texto ni comprueban el contenido de los trabajos citados.

El entorno de referencia usa Python 3.12.14, NumPy 2.3.5, Pillow 13.0.0, pypdf 6.21.4, pypdfium2 5.13.0, Poppler con `pdftoppm` y TeX Live 2023 con pdfLaTeX, newpx, Source Sans Pro y TikZ. Se usa el intérprete de Codex cuando está disponible y se puede indicar `PYTHON=/ruta/a/python3`. La versión de las fuentes, el motor de TeX y la rasterización afectan a la identidad binaria.
