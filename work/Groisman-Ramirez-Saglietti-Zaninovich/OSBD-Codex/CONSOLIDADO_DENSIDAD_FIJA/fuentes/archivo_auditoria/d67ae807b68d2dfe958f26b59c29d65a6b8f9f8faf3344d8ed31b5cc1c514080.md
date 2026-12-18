# Transición entre niveles fijos y desviaciones moderadas

Implicación posterior a la marginal de semilla en la escala de KPZ. Bajo las hipótesis de [N096](semilla_a_presion.md), para $t\to\infty$, $n/t=c$ en cualquier compacto interior, $r=-G'(c)$, se tiene simultáneamente en el sentido de límites secuenciales
$$
 \begin{aligned}
 \log\mathbb E e^{\lambda[H_{0,t}(0,n)-tG(c)]}
     &=\log M\big(\sigma(r)\lambda t^{1/3}\big)+o(1+\lambda^3 t),
                             &&0<\lambda\to0,\\
 \frac{\log\mathbb P\{H_{0,t}(0,n)-tG(c)
                         \ge u\,\sigma(r)t^{1/3}\}}
         {\log\mathbb P\{\xi\ge u\}}
     &\longrightarrow1, &&0\le u=o(t^{2/3}).
 \end{aligned}
 \tag{Transición-puntual}
$$
La ley es la de la semilla con relojes ordinarios. El coeficiente de la segunda fórmula concierne a **logaritmos**, sin afirmar una equivalencia de probabilidades en la cola. Se usa la [continuidad de la ley GUE, Tracy y Widom, (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7). La cola superior no se anula por el teorema citado en N096 y la media de $\xi$ es no positiva. Esto último se sigue de (GUE-puntual), la segunda norma de (Puentes) y la cota de la media por comparación con el máximo libre de [N092](../prueba/32_derecha.md), en una dirección fija. Luego también hay masa estrictamente por debajo de cero.

Para la segunda fórmula, a $u$ acotado se usan (GUE-puntual) y continuidad, con la cola en un intervalo compacto separada de cero y uno. A $u\to\infty$ basta (Moderadas) y el mismo teorema de Dumaz y Virág que en N096.

Para la primera basta examinar subsucesiones con $r\to r_0$ y $\lambda^3 t$ convergente en $[0,\infty]$. Si el límite es finito, vale (Transformada-semilla), también en cero porque persiste el control de la segunda potencia, $\lambda t^{1/3}\to0$ y la probabilidad de fallo de acceso tiende a cero. Al ser el límite positivo para la esperanza podemos tomar logaritmos.

Supongamos ahora $\lambda^3t\to\infty$. El mayorante de la primera expresión dividido por $\lambda^3t$ tiene límite superior $\le\sigma(r_0)^3/12$ por la supermultiplicatividad puntual y (Dos-coeficientes). Para $s>0$ fijo, repartamos $n$ entre $h=\lfloor\lambda^3 t/s\rfloor$ losas como en la prueba de (Moderadas), con $|t_i-t/h|\le1/c$ y $n_i=ct_i$. Entonces $\lambda^3 t_i\to s$ uniformemente. Cada transformada centrada en la losa converge a $M(\sigma(r_0)s^{1/3})$ por (Transformada-semilla). La supermultiplicatividad de esas transformadas entre extremos prescritos da un límite inferior $\ge s^{-1}\log M(\sigma(r_0)s^{1/3})$ tras dividir por $\lambda^3t$. Hacer crecer $s$ y usar N096 §1 termina la demostración.

## Término transversal

Sea $c$ ahora una dirección de referencia en el compacto, $c'=n/t$, $r'=-G'(c')$. Si $c'-c\to0$ se toma el centro exacto y se resta al premio la cantidad
$$
          A=t[v(r)-rc'-G(c')]\ge0
$$
para pasar al centro tangente. Por (CU), $A=O(t(c'-c)^2)$. Si $c'-c=o(\lambda)$, la primera fórmula con $\lambda^3t\to\infty$ da la fórmula (FinP) de [V323 §2](../../objetivo_2/semilla.md) con el coeficiente $\sigma^3/12$, por continuidad de $\sigma$. Su igualdad con $\chi^2v''/24$ requiere la normalización adicional indicada abajo.

Más generalmente, para $0\le u=o(t^{2/3})$ sea
$$
      u'=\frac{u\sigma(r)t^{1/3}+A}{\sigma(r')t^{1/3}} .
$$
Entonces $0\le u'=o(t^{2/3})$ y la probabilidad del exceso respecto de la tangente tiene logaritmo equivalente a $\log\mathbb P(\xi\ge u')$, aun si $A$ domina al umbral. Cuando además $v''$ es continua positiva y $\sigma^3=v''\chi^2/2$, $\tau=2\sigma^2/\chi$, se tiene
$$
    A=\frac{t(c'-c)^2}{2v''(r)}(1+o(1)),\qquad \tau^2=2\sigma v''(r)
$$
por el desarrollo de $G$ y las definiciones. Por tanto para $u\to\infty$ y $(n-ct)/(\tau\sqrt u\,t^{2/3})\to z$ finito se tiene $u'/u\to1+z^2$. Resulta el coeficiente $-4(1+z^2)^{3/2}/3$ con divisor $u^{3/2}$ de V323 §3. En el mismo régimen de curvatura, si $|n-ct|=O(\lambda t)$ y $\lambda^3t\to\infty$, el logaritmo de la transformada centrada por la tangente dividido por $\lambda^3t$ es
$$
            \frac{\sigma(r)^3}{12}
                   -\frac{(n-ct)^2}{2v''(r)\lambda^2 t^2}+o(1).
$$
La pérdida de centro lleva signo negativo. El término de comparación sólo usa el precio interior móvil $r'$.
