# Una unidad elegida por su celda final

**14 de diciembre de 2026.** Se investiga la ley a escala de un sitio. Los resultados macroscópicos de [unidad](../unidades/unidad.md) no bastan por sí mismos para este problema. En esta parte trabajamos directamente con las configuraciones enteras, usando (CU) localmente en las pendientes, (Corto), las comparaciones de óptimos y la convergencia al paisaje a razones de escalas fijas.

## 1. Las leyes

Sea $I=(\rho_-,\rho_+]$ un intervalo determinista de pendientes de longitud $\delta>0$ en un compacto interior. A tiempo ordinario cero usamos sus dos equilibrios simultáneos en la recta con el mismo pasado de relojes. Los signos de altura y gradiente indican las pendientes. Ponemos
$$
     \omega_i=\eta_i^+-\eta_i^-\ge0,\qquad
     d\mathbb P_I^{\rm u}=\frac{\omega_0}{\delta}\,d\mathbb P.
$$
En la ley sesgada sorteamos además $k$ uniformemente en $\{1,\ldots,\omega_0\}$, la numeración de izquierda a derecha en el sitio. Sea $\Pi_I^n$ la ley de
$$
                  ((\eta_i^+,\eta_i^-)_{|i|\le n},k)
$$
bajo este muestreo. Buscamos comparar $\Pi_{I_1}^n,\Pi_{I_2}^n$ para dos intervalos cualesquiera dentro de un tramo de longitud $\varepsilon$ con $\varepsilon\sqrt n$ pequeño. La estimación deberá ser independiente de las razones $\delta_i/\varepsilon$, incluso cuando éstas bajen a cero.

Tomamos una pendiente común $r_0$ del tramo, $c=v'(r_0)$, $v=v(r_0)$. Cada perfil se centra con $r_0$, y para el premio de un camino se suma $r_0\Delta i-v\Delta t$. Los anclajes de las dos alturas pueden renovarse por separado en cada corte antes de consultar el futuro. Toda conexión ausente vale $-\infty$ en la maximización.

Una celda terminal $C=(a,a+R]$ contiene $R$ sitios enteros a tiempo cero. Sea
$$
  Z_C=\sum_{i\in C}\omega_i,\qquad T_C=R^{3/2},\qquad
  o_C=a+R/2,\qquad x_C(i,t)=\frac{i-o_C-ct}{R}.
$$
Usamos la ley de todos los relojes sesgada por $Z_C/(\delta R)$, y dado el resultado sorteamos una de las $Z_C$ unidades uniformemente. Denotamos por $j$ su sitio y por $k$ su número en ese sitio. Tras trasladar por $-j$ tenemos exactamente la ley anterior para la observación, por traslación y cancelación del denominador $Z_C$. Esto vale aunque el radio del test exceda el de la celda.

## 2. Datos revelados y transiciones

Dividimos una celda inicial en $b$ hijas iguales por paso hasta un nivel prefijado de malla, con longitudes enteras. Siempre guardamos la celda que contiene a la unidad sorteada. A cada nivel la información es la celda $C$ y el pasado completo hasta $-T_C$. Incluye toda la información de niveles anteriores. Sea
$$
      p_C=\mathbb E[Z_C\mid\mathcal F_{-T_C}]
$$
en la ley ordinaria. Dada esa información en la lista sesgada, los relojes restantes tienen densidad $Z_C/p_C$ respecto del Poisson fresco, y se sigue eligiendo la unidad de manera uniforme en la celda. Casi seguramente $0<p_C<\infty$ en la lista. En efecto, respecto de la ley ordinaria del pasado y la cuenta de celdas del nivel, la densidad es $p_C/(\delta R_{\rm inicial})$.

En particular la transición a una descendiente $C'$ en cualquier profundidad fija y al nuevo pasado tiene densidad
$$
                       p_{C'}/p_C
 \tag{TransicionUnidad}
$$
respecto de la cuenta de descendientes y el Poisson entre los dos cortes. La torre y la aditividad de $Z$ prueban la normalización. Al completar hasta tiempo cero, la versión sobre relojes y elección de sitio $j$ y número $k$ en la celda actual tiene densidad $\mathbf1_{\{1\le k\le\omega_j\}}/p_C$ respecto de Poisson y conteo. Se usan estos núcleos sólo donde están definidos, pudiendo completarlos en conjuntos nulos. Todos los espacios de historias son estándar de Borel.

## 3. Escalas y requisitos

Fijamos $b=2^{2J}$ con $J$ suficientemente grande, según el compacto. Usaremos $m$ grande, $n\ge1$ y
$$
       R_j=n b^{50m-j},\qquad T_j=R_j^{3/2}
       \quad(0\le j\le m),\qquad \varepsilon\sqrt{R_0}\le1.
$$
La celda inicial tiene largo $R_0$. A cada celda en la lista le asociamos a tiempo $-T_C$ las entradas $f^+,f^-$, sus alturas centradas por $r_0$, ancladas en la fila de coordenada $x_C$ más próxima a cero y divididas por $\sqrt R$. Se consideran sobre las coordenadas de la malla, con $R=|C|$. La diferencia $f^--f^+$ es no decreciente.

Tomamos los parámetros
$$
      \alpha=1/1000,\qquad D=b^\alpha,\qquad L=b^{\alpha/4}.
$$
Distinguimos tres requisitos que se leen al conocer el dato de la celda.

* **Acotación.** $|f^\pm(x)|\le L(1+|x|)$ en toda la malla.
* **Actividad.** $\operatorname{osc}_{[-D,D]}(f^--f^+)>0$.
* **Masa suficiente.** La oscilación anterior es $\ge d_0$ para $d_0>0$ fijo que se elige después de $b$.

Una celda será admisible si cumple acotación y masa suficiente. No exigimos conocer el sitio contado dentro de ella. El control de la frecuencia de los tres requisitos se hará en la ley de la celda elegida por masa. Las estimaciones de una losa entre cortes se probarán primero en la ley ordinaria.

