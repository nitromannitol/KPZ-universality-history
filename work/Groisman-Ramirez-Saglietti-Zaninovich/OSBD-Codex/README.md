# OSBD a densidad fija · Paquete para Codex

**Corte del 12 de diciembre de 2026** · KPZ Universality

## Cómo empezar

1. Descomprimí el ZIP y abrí la carpeta `OSBD-Codex` como proyecto en Codex. Si ya está abierta, iniciá otro chat en ese directorio.
2. Pegá el mensaje del comienzo de [TRASPASO_OSBD.md](TRASPASO_OSBD.md). También podés usar la versión breve que sigue.
3. Para la siguiente sesión alcanza con conservar la carpeta, los nuevos avances y el [registro](REGISTRO.md).

> Continuemos la investigación de OSBD. Leé TRASPASO_OSBD.md, REGISTRO.md y PRIMER_PROBLEMA.md. Verificá la reducción de [I] §§10 y 13 y atacá (Objetivo) mediante el primer desacuerdo en una fila y la cola estacionaria de [A] §5. Dejá por escrito los pasos demostrados y las hipótesis pendientes.

## Qué contiene

| Material | Uso |
|---|---|
| [Traspaso](TRASPASO_OSBD.md) | Pregunta, convenciones, resultados disponibles y problemas abiertos. |
| [Primer problema](PRIMER_PROBLEMA.md) | Una sesión de trabajo sobre el primer desacuerdo y los intervalos entre transmisiones. |
| [Mapa](MAPA.md) | Las nueve notas con enlaces y un recorrido para auditar (Vacio). |
| [Índice](INDICE.tsv) y [consulta](consulta.py) | 757 rótulos con la ubicación en ambas fuentes de texto. |
| [Registro](REGISTRO.md) y [orientaciones](AGENTS.md) | Contexto que se puede mantener entre sesiones. |
| `notas/A` a `notas/I` | Nueve notas en Markdown, LaTeX y PDF. Para empezar, [I](notas/I/OSBD_varias_lineas.md) y [A](notas/A/OSBD_integrabilidad_bulk.md). |
| `codigo/A` y `codigo/I` | Certificados y comprobaciones finitas que acompañan las notas. |

El paquete está dedicado a la dirección macroscópica. El archivo histórico de la comparación cerca del eje y los artículos externos citados en las notas quedan fuera. Las fuentes LaTeX incluidas son los documentos completos, por lo que no se requieren los archivos de ensamblado del proyecto de origen.

## Consultar sin cargar las nueve notas

Desde la carpeta raíz, con Python 3.8 o posterior, sin instalar dependencias, podés ejecutar por ejemplo

~~~sh
python3 consulta.py
python3 consulta.py I
python3 consulta.py I --seccion 10
python3 consulta.py A --seccion 5.2
python3 consulta.py I Hueco --contexto 18
python3 consulta.py G Pol --tex
python3 consulta.py F EspP --contexto 14
python3 consulta.py --verificar
~~~

La letra sola lista los rótulos de esa nota. Un mismo rótulo puede significar cosas distintas en notas diferentes. Los números de línea empiezan en uno. El índice se refiere a estas copias. La comprobación de integridad usa `SHA256SUMS` y excluye el registro editable, los archivos de avances posteriores y el propio manifiesto.

## Reproducir comprobaciones finitas

Para [I], ejecutar `python3 codigo/I/OSBD_verificacion.py`. Se cotejan (LinK), (MaxDos) y (ColorK) en 97 656 palabras y 1 464 840 ventanas. El programa no simula el equilibrio estacionario.

Para [A], seguir [las instrucciones del certificado](codigo/A/LEEME.md) desde `codigo/A`. Se requieren Python y, para el núcleo de ancho dos, un compilador de C++17 con enteros de 128 bits. En esta entrega se reprodujeron el recuento acumulado de 55 034, los techos de la iteración 14 de 14 407 524 y 11 600 737, y las comparaciones racionales.

Los PDF ya están incluidos. Para recompilar una nota con TeX Live conviene copiar su `.tex` a un directorio de trabajo y ejecutar `pdflatex` dos o tres veces para resolver el índice. La lectura y la consulta funcionan sin TeX.
