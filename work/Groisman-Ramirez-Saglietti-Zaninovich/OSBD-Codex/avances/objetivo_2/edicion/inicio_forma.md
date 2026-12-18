# OSBD a densidad fija · III. La curvatura de la forma

Desde las colas estacionarias y la primera discrepancia hasta el límite browniano y la curvatura estricta en cada dirección interior.

## Teoremas del tercer tomo

**Forma.** En la deposición balística unilateral con relojes de Poisson de tasa uno, $g$ es estrictamente cóncava en $(0,1)$ y $v$ es convexa y de clase $C^1$ en la recta. Sea $r_*=\lim_{c\uparrow1}(-g'(c))$, admitiendo el valor infinito. Las funciones $v'$ y $-g'$ son inversas crecientes entre $I_*=(-\infty,r_*)$ y $(0,1)$. Se tiene
$$
  \boxed{\quad v\in C^2(I_*),\qquad v''(r)>0,\qquad
      g\in C^2((0,1)),\qquad g''(v'(r))=-1/v''(r).\quad}
$$
La curvatura queda acotada por arriba y separada de cero en valor absoluto en cada compacto interior. Esto verifica la hipótesis (CU) de los dos tomos anteriores.

**Equilibrio.** Antes de establecer la curvatura se obtiene, para cada pendiente $r\in I_*$, una ley ordinaria de equilibrio $\mu_r$ de densidad determinista $r$. Para $S_n=h_0-h_n$ y $B_n^r$ el perfil interpolado en la malla $i/n$ con valores $(h_i-h_0+r i)/\sqrt n$, se prueba
$$
     \frac{\operatorname{Var}_{\mu_r}S_n}{n}\longrightarrow\chi(r)>0,
     \qquad B_n^r\Longrightarrow\sqrt{\chi(r)}\,\mathcal B
                      \quad\text{en } C_{\rm loc}(\mathbb R).
$$
El browniano $\mathcal B$ es bilateral estándar con ramas independientes. La función $\chi$ es continua. Los errores de la varianza por sitio y de la ley en distancia acotada Lipschitz a radio fijo son menores que toda potencia inversa del logaritmo. Las estimaciones son uniformes en compactos de $I_*$.

**Consecuencias.** El capítulo 103 conecta estas pruebas con los resultados de los tomos I y II. En particular el coeficiente cúbico de las presiones es $\chi^2v''/24$ y la escala de la semilla en dirección $c$ es $(\chi^2v''/2)^{1/3}T^{1/3}$ con las funciones evaluadas en $r=-g'(c)$. La identificación del campo límite con el paisaje dirigido usa la demostración adicional del tomo II. La dirección de la semilla es $c=(k-1)/T$ y se considera en un compacto de $(0,1)$.

