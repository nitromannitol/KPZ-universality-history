# Dictamen de la auditoría de varianza

15 de diciembre de 2026, Santiago de Chile. Corte dedicado a [008] v1 §1.

## Decisión

**Dictamen interno favorable.** La reconstrucción desde la ley ordinaria y las revisiones adversariales no identificaron una brecha que impida concluir
$$
          \operatorname{Var}h_0(T)\le C T/\log(2+T),\qquad T>0.
$$
La afirmación corresponde a $h_i\gets\max(h_{i-1},h_i+1,h_{i+1})$ con perfil inicial cero sobre $\mathbb Z$, relojes independientes de Poisson unitarios y tiempo determinista. El centro es la media verdadera. La prueba no da un valor numérico de $C$.

El [manuscrito autónomo](Prueba_varianza_sublineal.pdf) contiene la demostración completa y se conserva en [Markdown](Prueba_varianza_sublineal.md) y [LaTeX](Prueba_varianza_sublineal.tex). Sigue siendo pertinente un arbitraje humano externo.

## Alcance de la auditoría

1. Se reconstruyó la cadena de (41) y se separaron las partes no necesarias de [001]–[009]. Ver [dependencias](DEPENDENCIAS.md). Las tres lecturas nuevas se ocupan de [inserciones, selección adaptativa e influencias](revision_influencias.md), [geometría de la forma y gradientes](revision_geometria.md) y [disyunción y exclusión de la forma constante](revision_disyuncion.md).
2. En la nueva prueba basta un conector con error $t^{4/5}$ obtenido por una mezcla de desplazamientos extremos a tiempo finito. En la rama constante se usan dos franjas y una exponencial. En la otra se evita el árbol de precios con una estimación de coronas, dos anchos y una cuenta por finales sucesivos. La reducción al cubo incluye la prueba de la desigualdad funcional. Se justifica la representación con dos futuros y se indica qué parte de la proposición 2 se usa.
3. La redacción nueva recibió [otra lectura del argumento geométrico](revision_articulo_geometria.md) y una [lectura integral independiente](revision_articulo_integral.md). Los dictámenes previos del proyecto no se usaron como premisas. La [versión leída](../historial/2026-12-15_auditoria/Prueba_varianza_sublineal.md) tiene SHA-256 b651ea32b8d3017ea61c55aef179464f563ecea41853398d4d261550649d0c62. Se incorporaron las precisiones descritas al final de [objeciones](OBJECIONES.md), preservando las estimaciones, hipótesis y numeración.
4. La exclusión posterior [009] es compatible con el resultado. Usarla directamente exige aún buena parte de la codificación de [006] y la estimación adicional del frente. Elegimos mantener la disyunción más corta. La potencia de (15) tiene una hipótesis falsa para el modelo. El dictamen incondicional se limita a (1). Las investigaciones nuevas sobre la faceta local y el equilibrio a pendiente cero son lógicamente posteriores.

## Literatura y novedad

Consultas en buscadores generales y en literatura matemática el 15 de diciembre de 2026, por autor y título y con combinaciones de «ballistic deposition», «sublinear variance», «superconcentration», «Poisson clocks», «continuous time», «flat» y «KPZ». Se cotejó la regla en los textos de las fuentes principales. Se distinguieron la dimensión espacial, el dato inicial, la actualización secuencial, el pago del salto y la variable de interés.

| Fuente | Comparación con el teorema |
|---|---|
| [T. Sudijono, A Linear Variance Bound for Ballistic Deposition](https://arxiv.org/pdf/2609.24056), (1) y teorema 1.1 | La misma regla y entrada plana. La cota es $O(T)$ para $T\ge1$ en toda dimensión positiva. Es la referencia superior más próxima localizada. |
| [M. D. Penrose, Growth and roughness of the interface for ballistic deposition](https://arxiv.org/pdf/math/0608540), §2, (2.10) y teorema 2.2 | La especialización a vecinos inmediatos incluye el piso logarítmico en una dimensión. La anchura al cuadrado es la varianza de la altura puntual en la ley infinita. |
| [S. Chatterjee, Superconcentration in surface growth](https://arxiv.org/pdf/2103.09199), §2.2 | Obtiene superconcentración para una versión con tiempos discretos, actualización simultánea y alturas aleatorias de ladrillos. Cambian el espacio de variables y la regla. |
| [T. Sudijono, estudio del modelo RSOS](https://arxiv.org/pdf/2304.07160) | El proceso de superficie restringida usa otro criterio de admisión de marcas. Sus cotas no resuelven la adhesión bilateral de este artículo. |

Se verificó también la procedencia de los métodos. La identidad de Poisson se compara con [Last y Penrose, §3](https://arxiv.org/pdf/1001.3972). El antecedente de traslaciones e influencias pequeñas es [Benjamini, Kalai y Schramm, §§3–4](https://arxiv.org/pdf/math/0203262). La idea geométrica para las coronas se compara con [Janjigian, Rassoul-Agha y Seppäläinen, §§4–7](https://arxiv.org/pdf/2611.33433). Las partes empleadas se demuestran en el artículo para sus propios relojes.

**Conclusión bibliográfica.** La mejora por un factor logarítmico frente a la cota lineal sería nueva para el modelo exacto entre las fuentes localizadas. No apareció una cota superior sublineal previa para esta combinación de regla, ley y observable. La búsqueda no excluye manuscritos privados, publicaciones no indexadas o una aparición contemporánea. Esta constatación no certifica prioridad histórica.


## Control reproducible

Desde la carpeta bd se pueden ejecutar los comandos siguientes. Se requiere Python 3 con pypdf y Pillow, una instalación de pdfLaTeX con las fuentes y paquetes del preámbulo, y pdftoppm para las imágenes de control.

```sh
python3 -B auditoria_varianza/compilar.py
python3 -B auditoria_varianza/verificar.py --render
shasum -a 256 -c auditoria_varianza/SHA256.txt
```

El corte tiene 16 páginas, 25 marcadores y 32 fórmulas numeradas. Se cotejaron los números de las fórmulas entre ambas fuentes, el árbol de navegación y las referencias externas. Se comprobaron el registro de compilación y las páginas renderizadas. La verificación de archivos comprueba la edición. La validez matemática depende de las pruebas y de las objeciones anteriores.
