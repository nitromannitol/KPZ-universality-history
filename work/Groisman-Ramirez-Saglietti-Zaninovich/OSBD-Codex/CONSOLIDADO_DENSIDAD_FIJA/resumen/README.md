# Resumen ejecutivo de OSBD a densidad fija

El [PDF de treinta páginas](../OSBD_Densidad_Fija_Resumen.pdf) se puede leer sin las notas de trabajo. Para una primera lectura, las páginas 2, 6–8, 12–16 y 29–30 reúnen el enunciado principal, el orden de prueba, las herramientas nuevas y las preguntas abiertas. La [versión Markdown de esta edición](Resumen_edicion.md) lleva los mismos datos de corte.

**Dictamen matemático interno favorable para las direcciones interiores.** La prueba parte de los relojes, deduce (CU) y obtiene la convergencia del campo al paisaje dirigido y la ley de la altura de una semilla centrada en su dirección exacta. También se comprobó la implicación bajo la sola hipótesis de secantes de (CU). La revisión matemática es interna y la realizaron agentes de IA. Falta el arbitraje externo. Las otras entradas, los caminos, los tiempos locales y el frente de acceso tienen hipótesis propias.

## Qué versión se reproduce

La [monografía](../OSBD_Densidad_Fija_Completo.pdf) y el resumen utilizan la misma [tabla archivada](../fuentes/tabla_auditoria.txt), el mismo [corte](../fuentes/corte_auditoria.json) y el mismo [dictamen](../fuentes/OSBD_Densidad_Fija_Completo.md#cQ0). Las cifras y la hora que aparecen en la página 8 se calculan en cada compilación. El [informe de revisión](../INFORME_REVISION.md) explica los límites. La [tabla de trabajo](../../avances/auditoria_kpz/DEPENDENCIAS.md) puede avanzar tras el corte.

- [Control de la edición actual](controles/lectura_actual.md). Distinciones científicas, referencias y verificaciones prioritarias.
- [Correspondencia con las fuentes](controles/correspondencia.tsv). Asigna a cada resultado seleccionado y a cada implicación de la tabla una página temática del resumen y una línea de su fuente. Las asignaciones son orientativas. La tabla clasifica también pasos que el resumen no enuncia individualmente.
- [Correspondencia con la monografía](controles/monografia.tsv). Indica la página y el ancla de los rótulos seleccionados y los capítulos Q, desde el dictamen hasta la auditoría de operadores de Q185.
- [Cotejo independiente](cotejar_localizadores.py). Se contrasta cada rótulo con su línea en la fuente, cada código con su fila de la tabla y cada destino archivado con los folios de Poppler. Se ejecuta en la compilación y en la verificación del PDF publicado. Requiere `pdfinfo` de Poppler.
- [Informe técnico](controles/verificacion.json). Incluye las huellas, los números de enlaces, los localizadores, los márgenes de cada página y las 35 rutas cotejadas.
- [Lectura previa](controles/lectura.md) e [inventario de una revisión anterior](controles/avance_auditoria.json). Se conservan como antecedentes históricos, con sus respectivos cortes.

## Reproducir y comprobar

Ejecutar desde la raíz del proyecto. La primera orden reproduce el PDF de la edición publicada desde auxiliares vacíos y exige que coincidan los bytes del resultado, los originales usados y las evidencias. La segunda comprueba el PDF existente sin compilar ni reemplazar los controles.

~~~sh
sh CONSOLIDADO_DENSIDAD_FIJA/resumen/reproducir.sh --comparar --limpiar
sh CONSOLIDADO_DENSIDAD_FIJA/resumen/reproducir.sh --verificar
~~~

Para comprobar sólo las huellas de los archivos o cotejar la tabla con el texto de la síntesis se puede ejecutar lo siguiente.

~~~sh
shasum -a 256 -c CONSOLIDADO_DENSIDAD_FIJA/resumen/controles/fuentes.sha256
(cd CONSOLIDADO_DENSIDAD_FIJA/resumen && shasum -a 256 -c controles/resumen.sha256 controles/replica.sha256)
python3 -B CONSOLIDADO_DENSIDAD_FIJA/resumen/corte.py
python3 -B CONSOLIDADO_DENSIDAD_FIJA/resumen/cotejar_localizadores.py
~~~

En la edición actual, [Q59B](../fuentes/OSBD_Densidad_Fija_Completo.md#cQ59B) contiene la prueba directa de unicidad de N333. Se conservan las advertencias de [O91](../fuentes/OSBD_Densidad_Fija_Completo.md#o91) y [O92](../fuentes/OSBD_Densidad_Fija_Completo.md#o92). La página 16 distingue la transición para cada entrada de la identificación conjunta. Las páginas 17 y 18 distinguen la estimación para varias geodésicas, la comparación de rectángulos de una matriz y la tasa para el campo completo en norma uniforme. La página 29 conserva el problema del signo en el frente. Cada edición contrasta las 35 rutas del corte, los apartados publicados del suplemento y las referencias a esas piezas en el texto impreso.

La edición N399 añade los [rectángulos mixtos](../fuentes/OSBD_Densidad_Fija_Completo.md#sR-13) en la página 6 y la [regularidad de alturas](../fuentes/OSBD_Densidad_Fija_Completo.md#sR-14) en la 27. Las páginas 16 y 18 distinguen la [vía por colas y niveles locales](../fuentes/OSBD_Densidad_Fija_Completo.md#sR-15) de la [prueba para operadores](../fuentes/OSBD_Densidad_Fija_Completo.md#sR-16). LX27 demuestra por separado la conclusión del teorema 1.3 de Dauvergne y Zhang con la convención de su fórmula (6). [O98](../fuentes/OSBD_Densidad_Fija_Completo.md#o98) afecta un paso en la prueba de su teorema 1.1. El dictamen vigente excluye las variantes aún candidatas de N398.

## Renovar el resumen

1. Completar la revisión científica del nuevo corte y seguir las [instrucciones de la edición integral](../README.md). Actualizar los pasajes de [Resumen.md](Resumen.md) y los rótulos de las [figuras](figuras.py). Indicar los nuevos localizadores y testigos en [verificar.py](verificar.py) y [corte.py](corte.py). Los identificadores Q se cotejan con el registro de versiones y con el índice del volumen.
2. La orden conjunta `sh CONSOLIDADO_DENSIDAD_FIJA/reproducir.sh actualizar --limpiar` edita la monografía antes del resumen. Si la monografía ya está publicada, usar las tres órdenes siguientes para ensayar la composición del resumen, publicarlo tras los controles y comprobar su reproducibilidad.

~~~sh
sh CONSOLIDADO_DENSIDAD_FIJA/resumen/reproducir.sh --borrador
sh CONSOLIDADO_DENSIDAD_FIJA/resumen/reproducir.sh --limpiar
sh CONSOLIDADO_DENSIDAD_FIJA/resumen/reproducir.sh --comparar --limpiar
~~~

3. El borrador permite detectar desbordamientos y cambios de paginación en `tmp/pdfs/Resumen.pdf`. Regenera las fuentes y las ilustraciones, conserva el PDF entregado y no renueva las huellas de publicación. Revisar las planchas de seis páginas en controles tras publicar. Actualizar el [registro de lectura](controles/lectura_actual.md) si cambia la conclusión de un examen editorial.

## Fuentes y entorno

[Resumen.md](Resumen.md) es la plantilla de edición. Las variables entre corchetes dobles se sustituyen en [Resumen_edicion.md](Resumen_edicion.md) y en [Resumen.tex](Resumen.tex). El [conversor](compilar.py) lee también [estilo.tex](estilo.tex). Las diez figuras tienen versiones PDF vectoriales para la composición y PNG para la lectura en Markdown. Para compilar fuera del proyecto alcanzan Resumen.tex y la carpeta [figuras](figuras/) con los archivos PDF.

Cada ancla HTML inicia una página. El título de primer nivel y el comentario que lo sigue fijan el título, el color, la sección, el antetítulo y el cuerpo de letra. Las tablas tienen dos o tres columnas. «Clave» destaca una consecuencia. «Lectura» reserva las referencias al pie. Los folios del índice se deducen de las anclas.

El script prefiere el intérprete de Codex si está instalado. Se admite la variable PYTHON con la ruta de otro intérprete. El entorno de edición utiliza Python 3.12, ReportLab, Pillow, pypdf y pdfplumber. Se necesitan también Poppler con pdftoppm, kpsewhich, pdfLaTeX, los paquetes de la hoja de estilo y Open Sans de TeX Live. La compilación no descarga recursos.
