## Modelo y dependencias

**Convenciones.** En cada marca de un reloj de Poisson de tasa uno, independiente por fila $i\in\mathbb Z$, se actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Las trayectorias que remontan el tiempo pueden cobrar la marca quedándose en su fila o retrocediendo una fila. $H$ indica el premio máximo de la semilla con valor $-\infty$ sin acceso, y $H^+$ usa cero sin acceso para los momentos puntuales y la interpolación. Los gradientes son $\eta_i=h_{i-1}-h_i$ y las actividades $f_i=1+\eta_i^+$. El equilibrio de ley $\mu_r$ se toma en la recta, independiente de los relojes posteriores a su corte inicial.

**Parámetros.** La pendiente de entrada $r$ corresponde a la dirección $c=v'(r)$ y al centrado de semilla $g(c)=v(r)-cr$. La entrada afín $-ri$ produce un premio adicional de $r$ por avance cuando se centra el tránsito. Se usa $P(b,r)$ para la presión de esa entrada y $L_c(b)$ para la de la semilla. Las definiciones y la dualidad se detallan en el [tomo I, capítulo 23](coeficiente.md). Los cálculos se hacen en compactos de $I_*=(-\infty,r_*)$, que por el tomo III corresponden a compactos de $(0,1)$.

**Dependencias.** Los capítulos 104–107 usan insumos del tomo III anteriores a su prueba de la curvatura. Los restantes admiten (CU) como hipótesis o aplican el resultado del tomo III. Las pruebas de presión no utilizan las leyes límite de la semilla ni la identificación del paisaje.

**Consulta.** Los números de capítulo continúan desde el tomo III. Los superíndices remiten a otro tomo y capítulo. El [mapa](../../MAPA.md) da las referencias A a I. Los [dictámenes](tasas/revision.md) documentan las revisiones y los intentos descartados. La edición en Markdown conserva los enlaces originales del proyecto.
