# KPZ Universality for Ballistic Deposition and Convergence to the Directed Landscape

*Working draft for discussion* · Versión estable 1 · 15 de diciembre de 2026 · Uso local

**Copia de lectura congelada** · [Artículo de 192 páginas](estable_20261215/BD_KPZ.pdf) · [Revisión de 32 páginas](estable_20261215/CRITICAL_REVIEW.pdf) · [Qué volver a leer](CAMBIOS.md)

**Nota para la lectura.** En el folio 86 del artículo, los tres márgenes de tiempo de (23.1) son positivos uniformemente. En el folio 18 del informe se corrige el encabezado sobre la posibilidad de masa positiva de respuesta cuando la masa de separación es cero. La [hoja de precisiones](desarrollo/Precisiones_v1.pdf) demuestra ambos puntos. No cambian los teoremas A–E. Ver el [registro posterior por folio](CAMBIOS.md).

Los PDF y fuentes de este directorio coinciden con los de [la versión estable](estable_20261215/). Se conservan fijos para la revisión personal. Las modificaciones posteriores se compilan en la carpeta [desarrollo](desarrollo/README.md). Las instrucciones de compilación de abajo describen el procedimiento técnico. Para instalar una nueva compilación usar exclusivamente `desarrollo/` como directorio de trabajo.

- [Artículo en inglés](BD_KPZ.pdf) y [fuente principal](BD_KPZ.tex). El manuscrito contiene la demostración, las figuras, los apéndices y la bibliografía. Se puede leer y compilar por separado.
- [Revisión crítica en español](CRITICAL_REVIEW.pdf) y [fuente principal](CRITICAL_REVIEW.tex). La primera página indica la huella abreviada del PDF revisado. La última propone verificaciones personales. Para seguir los vínculos entre los dos PDF, conservá ambos nombres en el mismo directorio. Algunos visores restringen los saltos entre archivos. Las remisiones impresas se pueden localizar también por sección, enunciado, fórmula y folio del artículo.
- [Estado de las objeciones](REVIEW.md), [dependencias de las demostraciones](DEPENDENCIAS.md), [controles de las fuentes externas](controles/fuentes_externas.md) y [mapa generado de referencias internas](controles/remisiones.md). Son material de revisión interno. El artículo tiene sus propias definiciones, pruebas y citas.

El texto propone una demostración para el modelo bilateral clásico en $\mathbb Z$. Cada sitio tiene un reloj de Poisson de tasa uno independiente de los demás y la actualización es $h_i\leftarrow\max(h_{i-1},h_i+1,h_{i+1})$. La partícula puede adherirse al costado sin agregar una unidad al vecino. Si un camino regresa, usa el mismo reloj. Los dictámenes son intentos de refutación internos. La revisión de especialistas externos sigue pendiente. El borrador se mantiene sin publicar ni distribuir.

## Recorrido por la prueba

| Teorema | Resultado que propone el artículo | Dónde comprobarlo |
| --- | --- | --- |
| A | Equilibrio seleccionado por minimización del flujo menos dirección por pendiente, forma y curvatura | §§1–14 y 38–39 |
| B | Compresibilidad estrictamente positiva y límite browniano espacial | §§15–37, en especial las dos integraciones de §28 y la comparación de leyes de §§32–36 |
| C | Límite conjunto en los cuatro argumentos del núcleo | §§18–22 y 39–48, con la identificación de las unidades en §39 |
| D | Perfiles de semilla, recta y equilibrio, distribuciones y varianzas | §§49 y 51, apéndices A y B |
| E | Convergencia y aproximación de geodésicas, exponente transversal | §§20, 22, 40 y 49–50 |


Las flechas de dependencia son importantes. Las primeras cotas y la compacidad usan diferencias de velocidades antes de conocer la curvatura. La tasa de aproximación de esperanzas de máximos de §37 se usa en §38 para derivar la curvatura. Después de §46 aún hay que identificar la ley conjunta para varias entradas y una sola realización del campo. Ese paso se demuestra en §§47–48. La literatura sobre el paisaje se invoca para el campo de referencia. Ningún resultado inédito de otros proyectos es premisa del artículo.

## Convenciones y alcance

Las direcciones $c$ pueden variar en cualquier compacto interior de $(-1,1)$ a lo largo de sucesiones deterministas. Esto incluye la vertical. Se mantiene una misma dirección entre todas las consultas que forman el campo a cada escala. El precio $r=-g'(c)$ corresponde al perfil $-ri$. Con velocidad $v$, $a=v''(r)$ y compresibilidad $\chi$, las unidades vertical y horizontal son
$$
 D_S=(a\chi^2/2)^{1/3}S^{1/3},
 \qquad L_S^*=(2a^2\chi)^{1/3}S^{2/3}.
$$
La altura de semilla para las afirmaciones de momentos usa $H^+=\max(H,0)$ porque puede faltar acceso a tiempo finito. En la vertical plana la normalización por $D_S$ tras restar $Sv(0)$ deja el factor $2^{-2/3}$ delante de Tracy–Widom GOE y por tanto $2^{-4/3}$ en la varianza. La convergencia del campo tiene lugar en ley sobre compactos de $s<t$. La realización casi segura usa un acoplamiento entre escalas. Para aproximar todas las geodésicas por optimizadores exactos se permite variar los extremos.

## Compilación

Ejecutar desde la carpeta de fuentes correspondiente con Python 3.9 o posterior, pdfLaTeX y BibTeX. Se probó con TeX Live 2023 y Python 3.9.6. El programa usa la biblioteca estándar, trabaja sin acceso a la red y desactiva la ejecución de órdenes externas desde TeX.

```sh
python3 -B herramientas/compilar.py --ejemplos
```


La primera línea de salida identifica un directorio nuevo en `tmp/`. Allí se guardan los dos PDF, citas resueltas, mapa de remisiones, registros y `control.json`. La compilación falla si persisten avisos de maquetación, faltan fuentes locales o no se estabilizan los auxiliares. Estas opciones están disponibles en `compilar.py`.

- `--solo-articulo` prepara sólo la versión inglesa.
- `--ejemplos` añade comprobaciones finitas de las reglas, el orden, las tablas locales, el efecto de los empates y las rampas. Se pueden repetir con `python3 -B herramientas/ejemplos.py`. Detectan errores locales y no verifican argumentos asintóticos.
- `--instalar` reemplaza los dos PDF del directorio de trabajo de [desarrollo](desarrollo/README.md) al terminar la compilación de ambos y actualiza `revision/destinos.tex`, `controles/remisiones.md` y [controles/compilacion.json](controles/compilacion.json). Guardar antes una copia de la edición que se quiera retener. La opción es incompatible con `--solo-articulo`.

Para reproducir los PDF en una misma instalación de TeX, `compilar.py` fija la fecha de metadatos en el primer corte inglés del 15 de diciembre y deriva la semilla del identificador PDF de las rutas relativas y el contenido de las fuentes. Dos compilaciones desde cero en carpetas distintas dieron archivos idénticos byte por byte. Otra versión del motor, paquetes o tipografías puede cambiar la compaginación o los registros binarios. Las huellas en `controles/compilacion.json` corresponden a los archivos que efectivamente se instalaron.

Para compilar el artículo sin herramientas propias basta copiar `BD_KPZ.tex`, [references.bib](references.bib) y las carpetas [sections](sections/), [appendices](appendices/) y [figures](figures/) a un directorio vacío y ejecutar

```sh
pdflatex -halt-on-error -no-shell-escape BD_KPZ.tex
bibtex BD_KPZ
pdflatex -halt-on-error -no-shell-escape BD_KPZ.tex
pdflatex -halt-on-error -no-shell-escape BD_KPZ.tex
pdflatex -halt-on-error -no-shell-escape BD_KPZ.tex
```

Si la distribución de TeX requiere otra pasada para estabilizar el índice, repetir la última orden hasta que las referencias estén resueltas. Para regenerar la revisión tras un cambio en el artículo se recomienda usar `compilar.py`. Las páginas y destinos entre documentos se calculan a partir del nuevo auxiliar inglés. El archivo [revision/destinos.tex](revision/destinos.tex) corresponde a los PDF instalados.


## Verificar la edición

El control adicional usa `pypdf` y `pypdfium2`. La opción `--laminas` necesita también Pillow. Se probaron 6.21.4, 5.13.0 y 13.0.0 respectivamente, con Python 3.12. Para una compilación local, sustituir la ruta de ejemplo por la que se imprime en la primera línea.

```sh
python3 -B herramientas/verificar_pdf.py tmp/compilacion-XXXXXXXX --laminas
```

Al añadir `--instalados` el programa exige coincidencia con los PDF instalados y actualiza [controles/pdf.json](controles/pdf.json) si se comprueban ambos. Valida todos los folios, los destinos internos y entre documentos, las fuentes tipográficas, los marcadores, los márgenes de texto y las citas. Los enlaces bibliográficos se contrastan con los de la base BibTeX. Para la revisión matemática y el cotejo con fuentes primarias ver [REVIEW.md](REVIEW.md). Las láminas sirven para inspección visual.

## Historial

[PLAN.md](PLAN.md) y [el archivo de versiones](historial/) conservan la reconstrucción desde los [capítulos previos](capitulos/) y los sucesivos cortes del manuscrito. Los dictámenes en [controles/referee](controles/referee/) se refieren a versiones concretas. Al leer una observación previa conviene identificar su corte y verificar el pasaje en la fuente vigente. Las ediciones con archivo `SHA256.txt` permiten verificar los materiales de cada una con `shasum -a 256 -c SHA256.txt` desde su directorio.
