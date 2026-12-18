# BD bilateral · Reconstrucción del manuscrito

El archivo de lectura es [BD_bilateral.pdf](BD_bilateral.pdf). Lo acompañan [la fuente autónoma de LaTeX](BD_bilateral.tex), [el texto unificado](BD_bilateral.md), [el resumen](Resumen.md), [el mapa](Mapa.md) y [las huellas de contenido](SHA256.txt). La numeración de las demostraciones corresponde a ../avances y la de los dictámenes a ../revisiones.

## Controles reproducibles

Ejecutar desde bd/ con Python 3, TeX Live 2023 o compatible y pdfLaTeX. La verificación estructural utiliza pypdf. Para el render opcional se necesitan Pillow y pdftoppm. Las herramientas crean auxiliares en tmp/pdfs/ y publican sólo la compilación concluida. En esta máquina el Python con pypdf y Pillow está en el entorno de trabajo de Codex.

```sh
python3 -B codigo/palabras.py
python3 -B codigo/trasladar.py
python3 -B codigo/consolidar.py
python3 -B codigo/verificar.py --render
shasum -a 256 -c manuscritos/SHA256.txt
```

Si el Python del sistema carece de pypdf se puede ejecutar la línea de verificación así.

```sh
"$HOME/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python" -B codigo/verificar.py --render
```

Para regenerar sólo las dos fuentes unificadas se usa la opción `--fuentes` de consolidar.py. El programa toma sólo las notas de la lista PUBLISHED y exige que exista un dictamen por cada una. La decisión científica de incorporar una prueba se toma al leer el dictamen, fuera del programa. Los originales y las dos líneas OSBD quedan fuera del proceso de escritura.

La comprobación `trasladar.py` muestra el fallo del signo del intercambio con la traslación de una columna mediante dos palabras concretas. Las dos operaciones están descritas en `../avances/044_traslacion.md`.

El ensayo opcional `python3 -B codigo/covarianza.py` usa NumPy 2.0.2 y reproduce las medias y los errores de muestreo de la nota 046 en un anillo finito. No forma parte de la demostración de varianza sublineal.

La pasada de control revisa errores de TeX, caracteres ausentes, desbordes, unicidad y concordancia de las etiquetas de fórmulas, páginas con texto, enlaces del índice, URLs y huellas SHA-256. Las huellas comprueban la edición local. Entre distribuciones de TeX pueden cambiar las fuentes y los bytes del PDF. Los paneles de páginas para inspección visual quedan en tmp/pdfs/. Ningún control de formato ni enumeración finita sustituye una prueba matemática.
