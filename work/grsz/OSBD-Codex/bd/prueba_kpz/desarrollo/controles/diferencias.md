# Correspondencia con la versión estable 1

[Cambios matemáticos por folio](../../CAMBIOS.md) · [Diferencias de fuentes](fuentes.diff) · [Manifiesto de la copia estable](../../estable_20261215/SHA256.txt)

Se comprobaron el sello del manifiesto, sus 99 entradas y la igualdad de las dos copias de lectura para los dos PDF, sus 78 fuentes y las remisiones generadas. Los PDF de desarrollo corresponden a sus fuentes instaladas y al registro de verificación.

## Numeración y folios

De los 724 rótulos originales del artículo, **724** conservan su número, folio y destino PDF.

De los 47 títulos numerados del informe, **47** conservan su texto, número, folio inicial y destino.

- §12 · Márgenes de tiempo y soporte de las medidas · ausente → 33

- §12.1 · Dos intervalos que no se pueden suprimir · ausente → 33

- §12.2 · Antes y después de proyectar sobre la celda y el exterior · ausente → 33

## Comparación visual

Huellas de las páginas renderizadas con PDFium a 108 puntos por pulgada. Una diferencia puede deberse a una sola línea, el índice o la huella de portada. La comparación de imágenes no sustituye la de los vínculos ni la lectura matemática.

| PDF | Estable | Desarrollo | Idénticas | Folios estables diferentes o ausentes | Nuevos |
| --- | ---: | ---: | ---: | --- | --- |
| `BD_KPZ.pdf` | 192 | 192 | 179 | 86, 91, 103, 130, 133–134, 150–151, 154, 162, 164–166 | ninguno |
| `CRITICAL_REVIEW.pdf` | 32 | 33 | 24 | 1–2, 13–14, 18–20, 32 | 33 |

## Fuentes

Los intervalos indican las líneas de los bloques modificados, con dos líneas de contexto. Se excluye la tabla de remisiones que genera el compilador.

| Archivo | Líneas estables | Líneas en desarrollo |
| --- | --- | --- |
| [`CRITICAL_REVIEW.tex`](../CRITICAL_REVIEW.tex) | 138–140 | 138–141 |
| [`revision/05_seleccion.tex`](../revision/05_seleccion.tex) | 4–10 · 53–58 | 4–11 · 54–59 |
| [`revision/06_masas.tex`](../revision/06_masas.tex) | 99–108 · 134–138 · 189–193 | 99–108 · 134–138 · 189–193 |
| [`revision/11_control.tex`](../revision/11_control.tex) | 80–84 | 80–85 |
| [`revision/12_precision.tex`](../revision/12_precision.tex) | — | 1–66 |
| [`sections/23_stability.tex`](../sections/23_stability.tex) | 23–32 | 23–33 |
| [`sections/24_frequency.tex`](../sections/24_frequency.tex) | 244–249 | 244–250 |
| [`sections/27_switching.tex`](../sections/27_switching.tex) | 224–229 | 224–230 |
| [`sections/34_measures.tex`](../sections/34_measures.tex) | 206–208 | 206–208 |
| [`sections/35_rings.tex`](../sections/35_rings.tex) | 253–258 | 253–258 |
| [`sections/42_locality.tex`](../sections/42_locality.tex) | 105–120 | 105–120 |
| [`sections/44_reading.tex`](../sections/44_reading.tex) | 60–65 | 60–64 |
| [`sections/47_horizon.tex`](../sections/47_horizon.tex) | 1–12 · 33–40 · 205–209 · 272–276 | 1–10 · 31–40 · 205–210 · 273–277 |

## Identificación de los documentos

- `estable_20261215/BD_KPZ.pdf` · `9866044b3d8e83adca1fdd36697f984ae294b0325d2903f68a0a1c85a11416a6`
- `desarrollo/BD_KPZ.pdf` · `dfa30879edec27a4d5ea34ee75cca18f7f908481ff3d35879836a23fe9d75d83`
- `estable_20261215/CRITICAL_REVIEW.pdf` · `a6fd60b1c0fe367940dcbbb4dd69e324502e8ec0920dd38198b05311ddd8650e`
- `desarrollo/CRITICAL_REVIEW.pdf` · `f53d067f0caf971da67b7cdc515526bed15fdb2428d90c01ed9f2fdeb30a4a31`
