# BD bilateral · Desarrollo posterior a la versión estable 1

*Working draft for discussion* · 15 de diciembre de 2026 · Uso local

[Artículo de trabajo](BD_KPZ.pdf) · [Informe de trabajo](CRITICAL_REVIEW.pdf) · [Hoja para la primera lectura](Precisiones_v1.pdf)

La [versión estable 1](../estable_20261215/README.md) conserva sus dos PDF y todas sus fuentes. Las correcciones del texto se hacen exclusivamente en esta carpeta. Para anotar sobre el artículo de lectura consultá el [registro por folio](../CAMBIOS.md). Los once vínculos de la hoja de precisiones apuntan al [artículo congelado](../estable_20261215/BD_KPZ.pdf). El informe completo de esta carpeta enlaza en cambio al artículo de desarrollo.

## Primera revisión después de la entrega

Los [controles matemáticos puntuales](controles/verificaciones.md) precisan el uso de los márgenes temporales en (23.1) y demuestran la corrección del folio 18 del informe estable. Se conserva la comparación cuantitativa de §§34–35. La identificación conjunta se apoya en §§47–48. No se identificó ninguna objeción abierta que afecte los teoremas A–E por esta vía. El dictamen es interno y queda pendiente la evaluación externa.

El [cotejo con la versión de lectura](controles/diferencias.md) comprueba los 724 rótulos del artículo y los 47 títulos numerados preexistentes del informe. Todos conservan número, folio de inicio y destino. La única hoja añadida es el folio 33 del informe. Véanse también la [comparación de las fuentes](controles/fuentes.diff), el [mapa de remisiones](controles/remisiones.md) y el [control de los PDF](controles/pdf.json).

## Reproducción

Antes de instalar cambios, guardar la edición de desarrollo que se desee conservar. Ejecutar desde `bd/prueba_kpz/desarrollo/`. El primer programa imprime un directorio de compilación nuevo. Sustituir `tmp/compilacion-XXXXXXXX` por ese directorio en las dos órdenes siguientes.

```sh
python3 -B herramientas/compilar.py --ejemplos --instalar
python3 -B herramientas/verificar_pdf.py tmp/compilacion-XXXXXXXX --instalados --laminas
python3 -B herramientas/diferencias.py tmp/compilacion-XXXXXXXX
```

La compilación usa Python 3.9 o posterior con la biblioteca estándar, pdfLaTeX y BibTeX. Se usó TeX Live 2023. Para verificar y comparar se usaron Python 3.12, pypdf 6.21.4, pypdfium2 5.13.0 y Pillow 13.0.0. Las compilaciones independientes `s1cuox69` y `cqq8l9c3` produjeron los mismos bytes para cada PDF y el mismo [registro de compilación](controles/compilacion.json). Un cambio de sistema TeX puede afectar la paginación.

El programa `python3 -B herramientas/precisiones.py` reproduce la hoja separada únicamente con las huellas exactas del primer informe de desarrollo y del artículo estable. No usarlo para reemplazar la hoja al cambiar el informe. Mantener [la hoja entregada](Precisiones_v1.pdf) en esta ubicación para conservar sus remisiones.

Registrar cada cambio posterior en [CAMBIOS.md](../CAMBIOS.md) con los folios de la versión estable y su efecto sobre los resultados. Para la historia de las verificaciones ver [REVIEW.md](../REVIEW.md).

### Recuperar el primer desarrollo

En [el corte de las 18:01](controles/corte_20261215_1801/SHA256.txt) se conservaron las trece fuentes nuevas o modificadas, los destinos, índices, auxiliares y comprobaciones. Para reconstruir la versión en caso de cambios posteriores, partir de una copia de las fuentes de la versión estable en un directorio nuevo dentro de `desarrollo/`. Superponer allí los archivos de este corte respetando los subdirectorios. Regenerar los PDF sin tocar la copia de lectura. Las 79 huellas de las fuentes resultantes se cotejaron con [el registro de ese corte](controles/corte_20261215_1801/controles/compilacion.json).
