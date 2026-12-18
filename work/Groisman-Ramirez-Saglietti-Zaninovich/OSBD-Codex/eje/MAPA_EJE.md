# Guía de fuentes y comprobaciones

**Prioridad de lectura** · Empezar por [E15](notas/OSBD_hacia_15_19.md) §§15–16. En la misma nota, (A+) mejora (A) y §15 actualiza §10. El índice antiguo [00_Indice_OSBD.md](notas/00_Indice_OSBD.md) corresponde a [34] y sus referencias. Las claves de bibliografía se definen en cada nota. Por ejemplo, la [D] de [E15] es la nota posterior a tres cuartos, mientras que la [D] de [L] se refiere a los dos caminos disjuntos.

## Notas de esta línea

| Clave | Documento | Copias | Para qué consultarlo |
|---|---|---|---|
| E15 | Hacia el exponente 15/19 | [MD](notas/OSBD_hacia_15_19.md) · [PDF](pdf/OSBD_hacia_15_19.pdf) · [TeX](tex/OSBD_hacia_15_19.tex) | Estado principal. §§4–5 para concentración, §§11–16 para la mejora y las preguntas. |
| D | Después de tres cuartos | [MD](notas/OSBD_despues_de_3_4.md) · [PDF](pdf/OSBD_despues_de_3_4.pdf) · [TeX](tex/OSBD_despues_de_3_4.tex) | (Am), (C3), (PL), (PLT), (PR) y §10.2. |
| 34 | Hasta el exponente tres cuartos | [MD](notas/OSBD_tres_cuartos.md) · [PDF](pdf/OSBD_tres_cuartos.pdf) · [TeX](tex/OSBD_tres_cuartos.tex) | (Dur), (Sep), (SP), (AC1), (AC2), bordes y arcos. |
| K | Convergencia en compactos | [MD](notas/OSBD_compactos_5_7.md) · [PDF](pdf/OSBD_compactos_5_7.pdf) · [TeX](tex/OSBD_compactos_5_7.tex) | Mallas, conectores, redondeos y paso a todos los perfiles. |
| M | Near-axis fluctuations in one-sided ballistic deposition | [MD](notas/osbd_revised.md) · [PDF](pdf/osbd_revised.pdf) · [TeX](tex/osbd_revised.tex) | Modelo, reflexión, Teorema 3.3 y campo libre. |
| RP | Revisión de Palm y de κ_D | [PDF](pdf/OSBD_revision_Palm_y_kappa_D.pdf) | Auditoría del lema 6 de [P], detención y costo local. |
| P | La ley de Palm de una fila omitida | [MD](notas/palm_fila_omitida.md) · [PDF](pdf/palm_fila_omitida.pdf) | Factorización, desintegración y costo de insertar una fila. Leer junto con [RP]. |
| 2 | Filas omitidas por la geodésica canónica | [MD](notas/OSBD_conteo_geodesico_3_4.md) · [PDF](pdf/OSBD_conteo_geodesico_3_4.pdf) | Flujos, fibras y segundo momento del transporte. |
| 4 | Dos cotas para el defecto | [MD](notas/OSBD_estimacion_4.md) · [PDF](pdf/OSBD_estimacion_4.pdf) · [TeX](tex/OSBD_estimacion_4.tex) | Conteo y empalmes en franjas de extremos móviles. |
| T | Tres caminos disjuntos | [MD](notas/OSBD_tres_caminos_y_rango_supercritico.md) · [PDF](pdf/OSBD_tres_caminos_y_rango_supercritico.pdf) · [TeX](tex/OSBD_tres_caminos_y_rango_supercritico.tex) | Tres brazos, localización y estimaciones de Charlier. |
| R | Separación en el cruce maximizador | [MD](notas/OSBD_separacion_D3_y_rango_147_211.md) · [PDF](pdf/OSBD_separacion_D3_y_rango_147_211.pdf) · [TeX](tex/OSBD_separacion_D3_y_rango_147_211.tex) | Separación de líneas de Charlier y activación en el cruce. |
| L | Ley límite en la ventana crítica | [MD](notas/OSBD_ley_critica_demostracion_completa.md) · [PDF](pdf/OSBD_ley_critica_demostracion_completa.pdf) · [TeX](tex/OSBD_ley_critica_demostracion_completa.tex) | Constantes de Palm y desintegración de Mecke. |
| S | Cotas supercríticas | [MD](notas/OSBD_cotas_supercriticas.md) · [PDF](pdf/OSBD_cotas_supercriticas.pdf) · [TeX](tex/OSBD_cotas_supercriticas.tex) | Núcleo terminal y test exterior. |
| C | Cierre de la estimación de Palm | [MD](notas/OSBD_cierre_Palm_sin_logaritmo.md) · [PDF](pdf/OSBD_cierre_Palm_sin_logaritmo.pdf) · [TeX](tex/OSBD_cierre_Palm_sin_logaritmo.tex) | Regularidad de incrementos y estimaciones ponderadas. |
| U | Umbral del centrado de Poisson | [MD](notas/OSBD_umbral_critico_y_omisiones.md) · [PDF](pdf/OSBD_umbral_critico_y_omisiones.pdf) · [TeX](tex/OSBD_umbral_critico_y_omisiones.tex) | Pivotes, cirugía y celdas. |
| F | Fijación y selección | [PDF](pdf/OSBD_fijacion_y_seleccion.pdf) · [TeX](tex/OSBD_fijacion_y_seleccion.tex) | Forma y condiciones iniciales. Verificar qué enunciados se refieren a radio dos. |

Las 14 notas en Markdown permiten buscar texto y fórmulas. En [2] y [P] conviene contrastar la transcripción con el PDF. Las 13 fuentes TeX conservan las figuras de [M] y, donde había módulos, se reunieron en un solo archivo por nota para facilitar la recompilación. En [L] se sustituyó la orden final `\endinput` del módulo bibliográfico incorporado por un comentario para que el documento completo llegue a `\end{document}`. Conservar la ruta `tex/figures/` para compilar [M] desde `tex/`. Las copias de autores y notas internas se entregan para trabajo de investigación.

## Cinco PDF auxiliares

- [OSBD en la escala crítica y convergencia en compactos](apoyo/OSBD_escala_critica_y_convergencia_en_compactos.pdf).
- [Dos caminos y omisiones](apoyo/OSBD_dos_caminos_y_omisiones.pdf).
- [Inserción en tándem, borde terminal y ahorro colectivo](apoyo/OSBD_tandem_borde_y_ahorro_colectivo.pdf).
- [Excursiones y repulsión de Charlier](apoyo/OSBD_excursiones_y_repulsion_Charlier.pdf).
- [Retornos de Palm y costos de inserción](apoyo/OSBD_retornos_Palm_y_costos_de_insercion.pdf).

## Referencias históricas adicionales en línea

Estas cuatro referencias se identificaron por nombre, pero sus archivos no pudieron incorporarse al ZIP. Los enlaces requieren acceso a la cuenta correspondiente. Las notas principales se pueden leer sin esas descargas. Si una prueba remite a un lema de estos antecedentes, obtener el enunciado y comprobarlo o reconstruirlo antes de marcar esa dependencia como verificada.

- [N2 · Estimaciones cuantitativas de Charlier](https://chatgpt.com/library?file_id=libfile_fde3_f-c75088d5629c819191ec31ce4511c768_e633aa66f98c819190e0b89221d7d8cc&account_id=personal)
- [N3 · Retornos físicos tardíos](https://chatgpt.com/library?file_id=libfile_fde3_f-0dbc20ee93b48191b809cfb19e4170a2_e633aa66f98c819190e0b89221d7d8cc&account_id=personal)
- [N · Nota de trabajo, primera versión](https://chatgpt.com/library?file_id=libfile_fde3_f-fd80d11586308191b42084fe1b65f9cb_e633aa66f98c819190e0b89221d7d8cc&account_id=personal)
- [N · Nota de trabajo, versión 2](https://chatgpt.com/library?file_id=libfile_fde3_f-b4f50f7a50fc81919f0eb33ac09bed29_e633aa66f98c819190e0b89221d7d8cc&account_id=personal)

## Recorrido de una auditoría

1. En [E15] §12 rehacer (DosA) y el paso a (UnP), incluida la elección de omisiones y la viabilidad de los injertos. Para verificar la escala leer también [D] §10.2 y [M] §12.
2. En [E15] §§4–5 separar $S_J-\kappa_D N_J$ del error de conteo. Ubicar en [D] (C3) dónde se usan segundos momentos y qué términos se pagan en primera media.
3. Auditar la extensión de (Sub) y (Prom) en §13. Para cada uso de independencia identificar los bloques disjuntos y los datos deterministas. Rastrear (Caja) a §7 sin invocar (Caja+) para probarse a sí misma.
4. En §14 revisar (Int+), los recortes y las sumas por generaciones. Comprobar cómo se seleccionan las franjas del híbrido, las dos aplicaciones de (Dur+) y el precio del cambio de pendiente.
5. En §15 volver a las identidades de §10. Pasar de la altura al campo por [D] §1 y [K], identificando qué colas se usan para cada signo.

## Herramientas locales

Desde `eje/`, con Python 3.9 o posterior y sin dependencias externas, se pueden ejecutar los siguientes comandos.

~~~sh
python3 -B consulta_eje.py
python3 -B consulta_eje.py E15 --seccion 16
python3 -B consulta_eje.py E15 'Glob+' -C 8
python3 -B consulta_eje.py D C3
python3 -B consulta_eje.py 34 --seccion 6.2
python3 -B consulta_eje.py --verificar
python3 -B codigo/escalas.py 2/3 67/100 3/4 1
python3 -B codigo/ejemplo_seis.py
~~~

`consulta_eje.py` busca primero etiquetas LaTeX exactas y después texto literal. En [RP] indica la ruta al PDF. `SHA256SUMS` cubre las copias de referencia y el material de inicio, excluidos el registro y los avances.

Las pruebas adicionales `codigo/check_collective_tree.py`, `codigo/check_collective_cut.py` y `codigo/check_bonus_pair_threshold.py` usan `codigo/check_pair_savings.py`. En el cálculo por máscaras el valor centinela representa inviabilidad. Los ensayos del árbol usan costos truncados, incluso en filas vacías. Respetar las convenciones de [E15] al trasladar una identidad al problema físico. Los ejemplos finitos permiten detectar errores deterministas. Cualquier conclusión asintótica requiere una prueba aparte.
