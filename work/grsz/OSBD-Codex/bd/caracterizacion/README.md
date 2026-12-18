# Caracterización del paisaje dirigido

Material de trabajo privado. No distribuir. Las notas que siguen al corte del 15 de diciembre son desarrollos separados. Ninguna de las pruebas presupone la universalidad de un modelo de deposición.

## Qué leer

| Archivo | Resultado y alcance |
|---|---|
| [Edición estable v1](estable_v1/identification.pdf) · [Paquete reproducible](identification_v1.zip) | 16 páginas. Teorema 1.1 para núcleos racionales. El perfil de salida completo se prescribe para cada lista de picos, de a una. Corolario 7.4 en p. 15. |
| [Extensión para operadores](operators.pdf) | El teorema 8.1 demuestra el enunciado de DZ 1.3 para operadores monótonos bajo sus cuatro hipótesis. Los §§1–7 son los del artículo. El §8 tiene [fuente propia](extensiones/08_operators.tex). |
| [Informe técnico sobre Dauvergne–Zhang](DZ_ANALYSIS.pdf) · [Guía](DZ_ANALYSIS.md) | 14 páginas en inglés. Examina v3, los problemas de prueba, sus consecuencias, lo que sí se recupera y las diferencias entre los dos teoremas. |
| [Aplicación a Planar Growth](PLANAR_GROWTH_APPLICATION.md) | Verificación del último paso de la proposición 7.1 y mapa de consecuencias en los dos manuscritos. Se indican todos los supuestos previos que se usan. |
| [Nota de investigación sobre las columnas](prelandscape.pdf) | Resultados suplementarios bajo los supuestos originales de DZ 1.1. Para el estado de las deducciones posteriores, leer [la recuperación actual](ESTADO_ACTUAL.md). |
| [Fuentes primarias](fuentes/PRIMARY.md) · [Revisión](REVIEW.md) | Versiones, convenciones y controles independientes. |
| [Objetivo](GOAL.md) · [Estado](ESTADO_ACTUAL.md) · [Registro](REGISTRO.md) | Instrucciones de reanudación, puntos abiertos y cambios cronológicos. |

El teorema 1.1 de la edición estable y el teorema 1.1 de Dauvergne–Zhang **tienen hipótesis diferentes**. El segundo da la historia de una sola cuña desde cada origen en todos los tiempos posteriores. El primero utiliza la transición de cada perfil de picos en un único intervalo. El problema técnico consiste en recuperar el acoplamiento de las entradas de una columna bajo la hipótesis de historia.

## Reproducción sin sobrescribir ningún PDF

Se necesita Python 3.9 o posterior, pdfLaTeX y BibTeX. La comprobación de los PDF usa pypdf y pypdfium2. Abrir la carpeta `bd/caracterizacion/` y ejecutar lo siguiente.

```sh
(cd estable_v1 && shasum -a 256 -c SHA256.txt)
shasum -a 256 -c fuentes/SHA256.txt
python3 -B herramientas/compilar.py identification
```

La primera línea de la última orden identifica un directorio nuevo en `tmp/`. Se puede sustituir `identification` por `operators`, `DZ_ANALYSIS` o `prelandscape`. La comprobación siguiente recibe como argumento el directorio generado, aquí representado por `tmp/NOMBRE-SUFIJO`.

```sh
python3 -B herramientas/verificar.py tmp/NOMBRE-SUFIJO --laminas
```

La compilación valida la estabilización, la bibliografía y el registro de LaTeX. La comprobación adicional recorre fuentes, folios, destinos, enlaces, etiquetas y límites físicos del texto. Las huellas de las fuentes y de cada PDF instalado están en `auditoria/*.build.json`. El corte `estable_v1` se conserva sin nuevas instalaciones. Los PDF posteriores tienen su propia numeración.

En el proyecto de BD, tanto el [corte de lectura](../prueba_kpz/estable_20261215/) como el [desarrollo](../prueba_kpz/desarrollo/) están en pausa. El punto de retorno está en [el estado conservado](../historial/2026-12-15_1811/ESTADO_ACTUAL.md).
