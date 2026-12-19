## Modelo y dependencias

**Modelo.** En cada fila $i\in\mathbb Z$ suena un reloj de Poisson de tasa uno, independiente por fila. Cada vez se actualiza $h_i\gets 1+\max(h_i,h_{i-1})$. Los caminos cobran una marca quedándose en su fila o llegando desde la fila anterior. El premio de la semilla $H$ vale $-\infty$ si no hay acceso. Para momentos puntuales e interpolación, $H^+$ usa cero en ese caso. El equilibrio de pendiente $r_0$ es la ley ordinaria de los gradientes $h_{i-1}-h_i$ en la recta, de media $r_0$, con relojes futuros independientes.

**Hipótesis.** Se usa (CU) en un intervalo abierto o la verificación para todas las direcciones interiores del [tomo III](forma/aplicacion.md). La velocidad temporal es $v(r_0)$ y la forma de la semilla en la dirección $c$ es $g(c)=v(r_0)-cr_0$. El coeficiente de la varianza espacial $\chi(r_0)$ y el coeficiente cúbico de la presión $\sigma^3/12$ se identifican en el [tomo I](coeficiente.md).

**Insumos.** Se utilizan la identificación cualitativa del paisaje dirigido del [tomo II](paisaje/osbd.md) y las estimaciones cuantitativas de [perfiles](tasas/perfil.md), [curvatura](tasas/curvatura.md), [colas](tasas/losa.md) y [balance](tasas/balance.md) del tomo IV. La tasa para la ley de semilla a niveles fijos requiere una comparación de distribuciones a escala de fluctuaciones.

**Consulta.** Los capítulos continúan la numeración del tomo IV. Los superíndices remiten a otro tomo y capítulo. El [mapa](../../MAPA.md) identifica las referencias A a I y los [dictámenes](cuantitativo/revision.md) documentan las revisiones de los argumentos de este tomo. La edición en Markdown conserva los enlaces a las notas de investigación.

