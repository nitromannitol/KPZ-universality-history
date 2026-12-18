## Modelo y orden de las dependencias

**Convenciones.** En cada marca de la fila $i$ se actualiza $h_i\gets1+\max(h_i,h_{i-1})$. Las filas son enteras y sus relojes de Poisson independientes. Sean $\eta_i=h_{i-1}-h_i$ y $f_i=1+\eta_i^+$. Al remontar las marcas desde una fila se cobra uno y se puede permanecer o retroceder una fila. Para los premios máximos $H_{s,t}(i,j)$ se asigna $-\infty$ a una conexión inexistente. En los momentos puntuales de la semilla se usa $H^+$, con cero en el fallo. Si hay empates se indica cuándo se elige el óptimo inferior.

**Velocidades.** Para la entrada afín de pendiente $r$ se escribe
$$
 \begin{aligned}
    W_t(r)&=\max_i\{H_{0,t}(i,0)-r i\},&
    v(r)&=\lim_{t\to\infty}t^{-1}\mathbb E W_t(r),\\
    g(c)&=\min_r\{v(r)-cr\},&
    P(b,r)&=\lim_{t\to\infty}t^{-1}\log\mathbb E e^{bW_t(r)} .
 \end{aligned}
$$
El término lineal del premio es $+r$ por avance. El equilibrio ordinario se observa a tiempo y sitio fijos y se deja independiente de los relojes futuros. Se distinguen siempre la ley ordinaria y la ley ponderada por un contacto.

**Qué se reutiliza.** Las notas [A] a [I] se identifican en el [mapa](../../MAPA.md). Se parte de la construcción de la forma y los equilibrios en [A](../../notas/A/OSBD_integrabilidad_bulk.md). Las referencias a las pruebas del [Objetivo 1](../prueba_objetivo.md) y al [tomo I](manuscrito_equilibrio.md) hasta el capítulo 102 reutilizan pasos específicos. Se vuelven a demostrar los controles que dependían de (CU). El capítulo 103 ya aplica directamente las conclusiones bajo (CU).

**Cómo consultar el texto.** Los números de capítulo continúan desde el tomo II. Los rótulos son locales al tomo, las secciones a cada capítulo y las letras auxiliares a sus cálculos. Los superíndices como I.3 indican el tomo y capítulo de otra prueba. La edición en Markdown mantiene además los enlaces a las notas de referencia. Los [dictámenes](forma/revision.md) especifican las objeciones y las reparaciones. Se conserva por separado el [programa exploratorio](forma/programa.md).

