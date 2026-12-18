# OSBD a densidad fija

- La [monografía completa](OSBD_Densidad_Fija_Completo.pdf) reúne el problema, la notación, la formulación de los resultados, sus demostraciones, los argumentos auxiliares y las cuestiones abiertas. El índice general lleva a cada libro y su índice de capítulos. Los nombres breves de las fórmulas permiten seguir una prueba entre capítulos. La cabecera vuelve al índice del bloque y el pie ofrece accesos comunes.
- El [resumen ejecutivo](OSBD_Densidad_Fija_Resumen.pdf) tiene [fuentes y controles independientes](resumen/README.md).
- El [índice de resultados](INDICE_RESULTADOS.md) enlaza las páginas del PDF y las anclas de la versión [Markdown](fuentes/OSBD_Densidad_Fija_Completo.md). El [mapa de dependencias](MAPA_DEPENDENCIAS.md) organiza las premisas de cada ruta. El [informe de revisión](INFORME_REVISION.md) identifica el alcance científico y las versiones controladas.

**Dictamen matemático interno favorable para las direcciones interiores.** La [auditoría independiente](../GOAL_AUDITORIA_KPZ.md) conserva una ruta que supone las secantes de (CU) y otra que las deduce. Ambas llevan al paisaje dirigido y a GUE para la semilla con centro exacto. La revisión es interna y la realizaron agentes de IA. Falta el arbitraje externo. El [informe](INFORME_REVISION.md) fija la fecha, los recuentos y el alcance del dictamen. Las cuestiones abiertas del frente rápido son independientes de la identificación interior.

La edición conserva los capítulos hasta XIII.277. La [síntesis de la varianza y la presión](fuentes/OSBD_Densidad_Fija_Completo.md#sR-8) distingue el equilibrio de la semilla. El [regreso a la ley ordinaria](fuentes/OSBD_Densidad_Fija_Completo.md#sR-9) emplea una tasa sumable. [Del perfil al paisaje](fuentes/OSBD_Densidad_Fija_Completo.md#sR-10) expone la identificación. Las [tasas](fuentes/OSBD_Densidad_Fija_Completo.md#sR-11) y la [comparación de potencia del campo](fuentes/OSBD_Densidad_Fija_Completo.md#sR-12) se complementan con las [barreras mixtas](fuentes/OSBD_Densidad_Fija_Completo.md#sR-13), las [densidades condicionales](fuentes/OSBD_Densidad_Fija_Completo.md#sR-14), la [construcción por colas y las marcas locales](fuentes/OSBD_Densidad_Fija_Completo.md#sR-15) y la [caracterización de operadores](fuentes/OSBD_Densidad_Fija_Completo.md#sR-16). El bloque Q reúne el [dictamen](fuentes/OSBD_Densidad_Fija_Completo.md#cQ0), la [prueba principal](fuentes/OSBD_Densidad_Fija_Completo.md#cQ1), la [guía humana](fuentes/OSBD_Densidad_Fija_Completo.md#cQ65), las ampliaciones y el [registro de objeciones](fuentes/OSBD_Densidad_Fija_Completo.md#cQ132). El volumen [Prueba KPZ](../avances/auditoria_kpz/Prueba_KPZ.pdf) se edita aparte. La [tabla de trabajo](../avances/auditoria_kpz/DEPENDENCIAS.md) y el [estado de la investigación](../ESTADO_ACTUAL.md) pueden avanzar después del corte.

<a id="reproducir-y-verificar"></a>
## Reproducir y verificar

Ejecutar desde esta carpeta o anteponer la ruta de la carpeta al nombre del script. El comando predeterminado sólo construye la monografía.

~~~sh
sh reproducir.sh completo
sh reproducir.sh completo --verificar
sh reproducir.sh completo --comparar --limpiar
~~~

- `completo` genera Markdown y TeX desde el catálogo, dibuja la figura de portada con ReportLab y ejecuta dos pasadas de pdfLaTeX desde auxiliares vacíos. Comprueba fuentes, fórmulas, referencias, marcadores, folios y márgenes antes de reemplazar el volumen final. Reconstruye también los índices, el informe y las huellas.
- `--verificar` contrasta las huellas publicadas, vuelve a ensamblar en memoria las fuentes y reexamina todas las páginas del PDF sin compilarlo. Las métricas del registro tipográfico proceden del control de la última compilación. `--comparar` vuelve a calcularlas al compilar desde cero el TeX publicado y exige identidad byte por byte del PDF en el entorno indicado.
- `--borrador` reconstruye las fuentes generadas y verifica una prueba en `tmp/pdfs/` sin sustituir el PDF publicado ni sus tablas de entrega. Tras modificar los insumos hay que completar la publicación para que las huellas reflejen la nueva versión. `--limpiar` retira los auxiliares y los renderizados temporales al terminar. La galería de control se conserva.
- `sh reproducir.sh resumen --limpiar` llama únicamente al editor del resumen. `sh reproducir.sh ambos --limpiar` compila primero la monografía y después el resumen. Ninguna orden reescribe el texto de síntesis del resumen.

Para verificar sólo las huellas con las utilidades del sistema se puede ejecutar lo siguiente desde esta carpeta.

~~~sh
shasum -a 256 -c control/edicion.sha256
(cd .. && shasum -a 256 -c CONSOLIDADO_DENSIDAD_FIJA/control/fuentes.sha256)
~~~

### Entorno

El script busca el intérprete del entorno de Codex, o usa `python3` si aquél no está presente. Se admite `PYTHON=/ruta/al/python3`. El entorno de referencia tiene Python 3.12.14, ReportLab 4.4.9, NumPy 2.3.5, Pillow 13.0.0, pypdf 6.21.4, pypdfium2 5.13.0, pdfplumber 0.11.9 y Poppler con `pdftoppm`. Se usa pdfLaTeX de TeX Live 2023 con los paquetes de [estilo.tex](fuentes/estilo.tex), entre ellos newpx y Source Sans Pro. El proceso funciona sin descargar recursos. El cambio de versión de una biblioteca o de una fuente puede cambiar la composición o la huella.

Para componer el volumen fuera del proyecto bastan el [TeX](fuentes/OSBD_Densidad_Fija_Completo.tex), la [hoja de estilo](fuentes/estilo.tex) y la [figura vectorial](fuentes/arbol.pdf) en la misma carpeta. Allí se ejecuta dos veces `pdflatex -no-shell-escape -interaction=nonstopmode -halt-on-error OSBD_Densidad_Fija_Completo.tex`. El cotejo con los manuscritos requiere la estructura del proyecto.

## Mantener sincronizada la edición

**Dónde editar.** La generación vuelve a escribir `fuentes/OSBD_Densidad_Fija_Completo.md`, `fuentes/OSBD_Densidad_Fija_Completo.tex`, `fuentes/arbol.pdf`, `INDICE_RESULTADOS.md`, `INFORME_REVISION.md` y las tablas y huellas de control. Para una corrección permanente se modifica la fuente correspondiente, preservando los documentos originales.

| Contenido | Insumo de edición |
|---|---|
| Presentación, hipótesis y consecuencias | [Apertura](fuentes/apertura.md), [resultados](fuentes/resultados.md), [perspectivas](fuentes/perspectivas.md) y [alcance](fuentes/alcance.md). |
| Índices, introducciones y precisiones de capítulo | [Guías](fuentes/guias.json), [historia](fuentes/historia.json) y [anexos](fuentes/apendices.json). Los cambios literales requieren una coincidencia única. |
| Orden de los libros y ampliaciones | [Catálogo](scripts/catalogo.py), [Marcas y Local](fuentes/inclusiones.json), [altas](fuentes/altas.json) y [examen adicional](fuentes/auditoria.json). Los once primeros libros se leen del editor de origen. |
| Remisiones y fórmulas | [Conversor](scripts/texto.py), [decisiones sobre homónimos](fuentes/remisiones.json), [referencias de sección](fuentes/secciones.json), [saltos de línea](scripts/formulas.py), [bibliografía](fuentes/bibliografia.json) y [antecedentes](fuentes/antecedentes.json). |
| Informe, dependencias y evidencia | [Plantilla del informe](fuentes/informe_base.md), [mapa lógico](MAPA_DEPENDENCIAS.md), [compilación](scripts/editar.py), [generación de índices](scripts/indices.py), [verificaciones](scripts/verificar.py) y [publicación](scripts/publicar.py). |

### Avance revisado del Objetivo 2

1. Conservar el archivo de prueba y su dictamen en la línea de investigación. Ejecutar `sh reproducir.sh inventario` para detectar notas aún sin asignar en `avances/objetivo_2/` y sus subcarpetas de libro. Los borradores se mantienen fuera de la publicación hasta indicar la revisión.
2. Dar de alta la nota mediante el siguiente esquema. La primera ruta parte de `avances/objetivo_2/` y la de revisión de `avances/`. Reemplazar los valores del ejemplo por los de la prueba. Con `--ensayo` no se escribe en el catálogo.
   
~~~sh
sh reproducir.sh alta local/nueva_nota.md \
  --revision objetivo_2/local/revision.md \
  --lugar '§ del dictamen correspondiente' \
  --parte 'Nombre de la parte' \
  --sumario 'Alcance, hipótesis y paso decisivo de la demostración.' \
  --ensayo
~~~

3. Repetir sin `--ensayo`. La [herramienta de alta](scripts/inventario.py) asigna el siguiente número libre sin alterar los anteriores, registra la huella y la revisión y ejecuta la edición y los controles completos. Por defecto usa como identificador de libro el de la subcarpeta. Se puede indicar `--grupo`. Para un libro nuevo se añaden `--titulo-libro` y `--intro`. Una vez registrada la incorporación, si la composición requiere correcciones se reintenta con `completo`, sin repetir el alta.
4. Si cambia el contenido de un archivo que ya tiene número en [altas.json](fuentes/altas.json), revisar la prueba modificada y sus dependencias. Actualizar el campo `sha256` con la huella de su nueva versión, `revision` y `lugar` con su dictamen y conservar el número. Una inclusión automática puede reconstruir el catálogo y las referencias. La interpretación del alcance debe constar en la guía, el mapa y el resumen.
5. Al cambiar una conclusión, actualizar los enunciados y el mapa. Ajustar el [resumen editable](resumen/Resumen.md) y los cotejos del editor según sus [instrucciones](resumen/README.md). Ejecutar `sh reproducir.sh ambos --limpiar` y comprobar que los dos documentos señalan el mismo estado y la misma última incorporación. Actualizar el registro de investigación y el punto de retorno con el alcance y cualquier diferencia pendiente.

### Actualizar la auditoría, el núcleo y los complementos

El [manifiesto](fuentes/auditoria.json) identifica por SHA-256 el dictamen, los capítulos del [núcleo](../avances/auditoria_kpz/edicion/corte.json) y las pruebas adicionales. La [tabla archivada](fuentes/tabla_auditoria.txt) conserva las filas examinadas en su fecha de corte. El [informe](INFORME_REVISION.md) enlaza copias completas de las fuentes en la carpeta de archivo. Las rutas escritas dentro de esas copias se refieren a la ubicación original. El [corte](fuentes/corte_auditoria.json) registra por separado las huellas del dictamen, la guía humana, las objeciones, los datos adicionales, las rutas y el inventario de versiones. Los editores de ambos PDF leen las copias archivadas aunque la investigación haya avanzado.

1. Revisar las nuevas hipótesis, las refutaciones y los cambios del dictamen. Cotejar las pruebas con la versión examinada. Si cambia el alcance, ajustar [la comprobación del dictamen](scripts/alcance.py), la [apertura](fuentes/apertura.md), la [síntesis](fuentes/resultados.md), el [balance](scripts/inventario.py), el [mapa](MAPA_DEPENDENCIAS.md), el [informe](fuentes/informe_base.md) y el [resumen](resumen/Resumen.md). La automatización detecta discrepancias con el alcance registrado. No evalúa la validez de una demostración nueva.
2. Para una prueba del núcleo, revisar primero la selección en el [editor de Prueba KPZ](../avances/auditoria_kpz/edicion/README.md). La selección debe estar al día y contener la misma versión de cada capítulo que el último asiento correspondiente de la tabla de versiones. Especificar las piezas externas en [suplemento.json](fuentes/suplemento.json). Mantener una ficha por fuente con `archivo`, `sha256`, `parte`, `sumario` y `filas`. Añadir `titulo` si conviene. La ruta parte de la carpeta de auditoría. `apartados` selecciona secciones numeradas de nivel dos. `epigrafes` selecciona por títulos. Omitir ambos campos para incluir todo el documento. La ficha del registro de objeciones tiene `filas` vacío porque conserva pruebas de refutación. Se comprueba la misma huella frente a la copia auxiliar del dictamen. El [selector](scripts/suplemento.py) coteja el conjunto de apartados y exige mencionar las condiciones de las filas condicionales. El [registro](scripts/preparar_auditoria.py) valida huellas, rechaza duplicados y conserva los identificadores de los capítulos anteriores.
3. Ensayar la selección sin escribir documentos. Comprobar el orden y las doce cifras de las huellas. Antes de dar de alta una variante comprobar que no repita un desarrollo ya incluido. La revisión debe distinguir una prueba nueva de una corrección de la prueba anterior. Actualizar las [referencias](fuentes/bibliografia.json) con los números de versión de los artículos utilizados.

~~~sh
sh reproducir.sh actualizar --ensayo
~~~

4. Para editar ambos PDF con el corte nuevo, publicar primero la monografía y luego su resumen mediante la siguiente orden. Esta fija la fecha local de edición salvo que se indique otra con `FECHA_EDICION`. Se comprueban siempre las referencias, la composición y el contenido de los dos documentos. Para repetir los controles y cotejar las huellas sin renovar el corte ver la [guía de la monografía](#reproducir-y-verificar) y la [del resumen](resumen/README.md).

~~~sh
sh reproducir.sh actualizar --limpiar
sh reproducir.sh completo --comparar --limpiar
~~~

- `auditoria --nucleo` registra el mismo conjunto y publica sólo la monografía. Si hay que retocar la tipografía, usar `completo` para conservar el corte. La opción antigua `completo --corte-auditoria` corresponde a ediciones sin capítulos Q y se bloquea si éstos ya existen.
- Q0 designa el dictamen. Q1–Q64 contienen las demostraciones principales y la bibliografía del núcleo. El [capítulo Q59B](fuentes/OSBD_Densidad_Fija_Completo.md#cQ59B) se inserta tras Q59 para preservar las remisiones de la edición anterior. Deduce la ley conjunta de las hojas desde las transiciones de las espigas. Desde Q65 se incorporan la revisión humana, las alternativas, los argumentos adicionales y las aplicaciones. [La selección de informes](fuentes/lecturas.json) declara el código de versión, la copia completa y, cuando corresponde, los apartados de [suplemento](fuentes/suplemento.json). Al incorporar un informe sin reproducirlo en el PDF, guardar su copia de referencia en `fuentes/archivo_auditoria/` con el nombre de su SHA-256 y sufijo `.md` e incluirlo en la selección. El lector coteja cada copia con el inventario de versiones. Usar el campo `subapartados` cuando sólo se incorpore parte de una sección, como en Q162 con el §9.2 de N343. Una ampliación debe cotejarse también con `fuentes/actualizaciones.json`, que conserva las sustituciones de citas históricas por los argumentos vigentes.
- El [lector](scripts/tabla.py) comprueba la huella de la tabla y de las piezas auxiliares, los identificadores, los estados y el orden topológico. El [control lógico](scripts/alcance.py) recorre las 35 rutas reunidas en el archivo del corte, compara las listas de implicaciones y sus aristas y verifica el orden de cada una. Distingue A10 de la unicidad, deja LF6 y LE9 fuera de las leyes límite que se verifican y separa Q22 y Q23 de la identificación del paisaje. En LG8, LM12, LC4 y LY8 excluye la conclusión cualitativa de OSBD. Para LY8 verifica que se usa LT4 y se prescinde de LT8. En LW9 cambia la premisa LF6 por LF8 y exige LF7, sin R10 ni la tasa LG8. En LW11 sí exige LF6 y LG8. En ninguna de las dos rutas usa LZ11 para matrices crecientes. Compara las rutas bajo (CU) con los reemplazos autorizados por el dictamen. La [prueba de archivo](scripts/probar_archivo.py) usa datos sintéticos para probar la reproducibilidad y el rechazo de datos alterados.
- El [control del resumen](resumen/corte.py) contrasta los estados, las filas, las relaciones y la extensión con la monografía publicada. Los cambios científicos exigen además revisar la [figura del orden lógico](resumen/figuras.py) y los [testigos del texto impreso](resumen/verificar.py).

## Ediciones anteriores

El [archivo de la edición N283](ediciones_anteriores/N283.zip) conserva las dos publicaciones, los controles y las fuentes anteriores a [O91](fuentes/OSBD_Densidad_Fija_Completo.md#o91). Se verifica con [su huella SHA-256](ediciones_anteriores/N283.sha256). Se guarda para contraste histórico. La demostración actual usa la prueba directa de [Q59B](fuentes/OSBD_Densidad_Fija_Completo.md#cQ59B) en lugar de los teoremas de caracterización externa.

[La edición N316](ediciones_anteriores/N316.zip), con [huella de verificación](ediciones_anteriores/N316.sha256), conserva el estado anterior a [O92](fuentes/OSBD_Densidad_Fija_Completo.md#o92). El corte N346 usa la versión N333 en Q59B y agrega Q146–Q163 con la comparación de columnas, las tasas de la semilla y el campo, y la geometría de tres geodésicas.

[El archivo N346](ediciones_anteriores/N346.zip) y [su huella](ediciones_anteriores/N346.sha256) conservan el volumen y el resumen previos a la tasa de potencia para el campo. El corte N360 amplía Q160 e incorpora Q164–Q171. Contiene la motivación N354, los antecedentes N356 y la corrección tipográfica de N352.

[El corte N360](ediciones_anteriores/N360.zip) conserva los dos PDF y las fuentes anteriores a la incorporación de LV y LX. Se comprueba con [su huella](ediciones_anteriores/N360.sha256). La edición N399 actualiza el núcleo en Q5 y Q18, incluye O93–O99 en Q132 y añade Q172–Q185. El [informe de revisión](INFORME_REVISION.md) localiza los apartados incorporados y las lecturas completas.

La [objeción O98](fuentes/OSBD_Densidad_Fija_Completo.md#o98) señala una inferencia injustificada en la vía del teorema 1.1 de Dauvergne y Zhang. LX27 prueba por separado el enunciado de su teorema 1.3 con la convención de la fórmula (6). LX29 lo aplica a OSBD. Las variantes II y III de N398 quedan fuera de las rutas incorporadas.

## Evidencia y límites

- [Verificación](control/verificacion.json), [documentos de prueba](control/originales.tsv), [capítulos](control/capitulos.tsv), [enunciados](control/enunciados.tsv) y [rótulos](control/resultados.tsv). El último archivo conserva cada acepción de un nombre. [Consultas](control/consultas.json) indica los casos en que la lectura se remite al índice por homonimia.
- [Marcadores](control/marcadores.tsv), [destinos](control/destinos.tsv), [páginas y márgenes](control/paginas.tsv), [remisiones entre capítulos](control/remisiones.tsv), [enlaces externos](control/enlaces_externos.tsv) y [muestras visuales](control/galeria/). El examen de enlaces externos cubre los destinos y las URL impresas. El contraste del contenido citado corresponde al examen científico.
- Los dictámenes de [equilibrio](control/equilibrio.md), [forma](control/forma.md) y [paisaje](control/paisaje.md) se preservan en su versión inicial, al igual que la [revisión de anexos](control/anexos.md). Los inventarios de integridad de la monografía se restringen a las fuentes propias y a las rutas utilizadas en la investigación a densidad fija. El [control de ámbito](scripts/limites.py) excluye las carpetas de las otras líneas y la de distribución de las aperturas y los recorridos del editor. Los antecedentes se leen de una lista bibliográfica propia. La comparación de las instrucciones de trabajo exige que se conserve el prefijo original y permite las ampliaciones posteriores.
