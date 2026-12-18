# Edición de las pruebas a densidad fija

La fuente son las notas individuales de la carpeta superior y de las subcarpetas de paisaje, forma, tasas, aproximación cuantitativa y transiciones. Los seis manuscritos en Markdown se generan en la carpeta superior. Los PDF, sus fuentes de LaTeX y las seis ilustraciones de portada quedan en [la carpeta de salida](../output/pdf/). Cada capítulo corresponde a una nota con su propia numeración de secciones y rótulos. En PDF los superíndices I.19 y similares remiten al tomo y capítulo de las otras partes. Los enlaces a las referencias internas del proyecto y a los dictámenes se conservan en la versión Markdown.

Desde la carpeta de este archivo se pueden ejecutar en orden

~~~sh
python3 -B compilar.py --pdf
python3 -B verificar.py --paginas
~~~

Para generar sólo Markdown y TeX se omite la opción de PDF. Se usa Python 3.9 o posterior. La producción de los PDF requiere ReportLab y pdfLaTeX con los paquetes indicados en [el estilo](estilo.tex). Las figuras dibujan trayectorias óptimas de un ejemplo finito con relojes seudoaleatorios de semilla fija. Se emplean sólo como ilustraciones. Los controles usan pypdf y, para el análisis de márgenes, pdfplumber.

Se tomó de [la edición de la línea cerca del eje](../../../eje/avances/consolidar_general.py), consultada el 13 de diciembre de 2026, la idea de producir ambos formatos a partir del mismo cuerpo y cotejar las etiquetas. El programa es autónomo y sólo escribe dentro de la carpeta del Objetivo 2. Las notas de trabajo, las revisiones y las pruebas exploratorias se conservan por separado.
