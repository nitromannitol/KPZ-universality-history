# 127 · Acoplamiento uniforme con el perfil browniano con tasa de potencia

15 de diciembre de 2026, versión 1. BD bilateral de adhesión lateral, Poisson unitario independiente por columna de $\mathbb Z$. Se usa el equilibrio minimizante a una fecha determinista, de gradiente medio $r$ en un compacto interior $K$, incluyendo la vertical si $0\in K$. Usamos 085 v1 §6 con 086 v1 §13, 106 v1 §§1–3 y 126 v1 §§1–6. Desarrollamos (B41), (B49)–(B51) de revisiones/curvatura_browniana.md §16 del 15 de diciembre, con las precisiones de revisiones/control_vector.md.

## 1. Resultado

Sea $\mathcal W$ un browniano bilateral estándar, con dos mitades independientes y ancla en cero. Sea $Z_n^{\rm lin}$ la interpolación lineal en $i/n$ de $Z_i/\sqrt n$ donde $Z_i=h_i(0)-h_0(0)+ri$. Tomemos $d$ como en (921) y $\chi(r)$ de (775). Para cada $n\ge2$, $r\in K$ y $D>0$ fijo hay un acoplamiento tal que
$$
  \mathbb E\sup_{|u|\le D}
      |Z_n^{\rm lin}(u)-\sqrt{\chi(r)}\,\mathcal W(u)|
            \le C_{K,D}\,n^{-d/7}\log(2+n).
 \tag{927}
$$
Esta cota de transporte mejora (779). Para las sumas de gradientes centrados se cambia el signo de ambos perfiles. Podemos agregar relojes futuros independientes de los dos. La construcción es para una escala y pendiente por vez.

## 2. Separar por una columna

Usamos las notaciones de 126 §1. Tomemos $f$ lisa, Lipschitz, invariante por suma común y con derivadas de orden dos acotadas y Lipschitz. Sea
$$
 L_2(f)=\max_{\alpha\in A,\ \beta\in B}
     \left(\|\partial_\alpha\partial_\beta f\|_\infty+
                 \operatorname{Lip}_\infty(\partial_\alpha\partial_\beta f)\right).
$$
Escribimos $Z(x)=(Z_{x_\lambda})_{\lambda=1}^m$. Para $p\in\mathbb R^m$ determinista y $\xi$ normal centrada de varianza $\chi(r)$ independiente del perfil,
$$
 \left|\mathbb E f\big(Z(x+\mathbf b)/\sqrt n+p\big)
 -\mathbb E f\big((Z(x)+\xi\mathbf b)/\sqrt n+p\big)\right|
       \le C_K|A||B|\,n^{-1-d}L_2(f).
 \tag{928}
$$

En efecto con $g(w)=f((w+rx)/\sqrt n+p)$ la primera lectura es $g(Y)$. En (920) se aplica (921) a cada derivada mixta de $g$, a coste $C_K n^{-1-d}L_2(f)$ por pareja. Por invariancia,
$$
            D_B^2 f=-\sum_{\alpha\in A,\ \beta\in B}
                                       \partial_\alpha\partial_\beta f .
$$
Así el primer término de (920) queda en $M_\infty(r)\mathbb E D_B^2g(X)$ salvo el error. En el término triangular, al suprimir $sr\mathbf b$ se paga $\le C_K|A||B|n^{-3/2} L_2(f)$. El coeficiente neto de $\mathbb E D_B^2 g(X)$ es $M_\infty(r)-r^2/2=\chi(r)/2$. Por Taylor en la dirección $\mathbf b$,
$$
 \left|\mathbb E[g(X+\xi\mathbf b)-g(X)]
              -\frac{\chi(r)}2\mathbb E D_B^2 g(X)\right|
   \le \tfrac16\mathbb E|\xi|^3\,\operatorname{Lip}_\infty(D_B^2g)
   \le C_K|A||B|n^{-3/2} L_2(f).
$$
Aquí $\|\mathbf b\|_\infty=1$ y (775) acota el tercer momento absoluto. Esto prueba (928) uniformemente en $p$.

## 3. Malla creciente

Tomemos $a=2d/7$, $b=d/7$, $\epsilon=n^{-b}$ y $s_n=\lceil n^{1-a}\rceil$. La lista $x$ consiste en todos los múltiplos de $s_n$ entre los dos primeros que encierran a $[-Dn,Dn]$. Incluye cero, $m\le C_D n^a$, y para $n$ suficientemente grande queda dentro de $[-n^2,n^2]$. Sea $f_0$ invariante por suma común, Lipschitz de constante a lo sumo dos en la norma uniforme. Con $N$ de coordenadas normales estándar independientes suavizamos **una sola vez** por $f(w)=\mathbb E f_0(w+\epsilon N)$. Se conserva la invariancia y
$$
 \|f-f_0\|_\infty\le C\epsilon\sqrt{\log(2+m)},\qquad
                 L_2(f)\le C\epsilon^{-2}
$$
para toda división en grupos. La primera cota usa la media del máximo de las normales en módulo. Para $\alpha\ne\beta$,
$$
      \partial_\alpha\partial_\beta f(w)
        =\epsilon^{-2}\mathbb E[f_0(w+\epsilon N)N_\alpha N_\beta].
$$
Se resta en la esperanza el valor de $f_0$ con $N_\alpha$ puesto a cero para obtener la cota $C\epsilon^{-1}$ de la norma. La diferencia a dos argumentos da la constante Lipschitz $C\epsilon^{-2}$, sin coste de dimensión.

Acortamos sucesivamente cada intervalo entre dos sitios hasta longitud $\lambda=\lceil n^{4/5}\rceil$, de una columna en una, trasladando el sufijo entero. Son $\le C_D n$ pasos y todos los datos cortos de (928) son admisibles. En cada paso añadimos una nueva copia independiente de $\xi/\sqrt n$ a todas las coordenadas del sufijo. Condicionando en las normales previas, ajenas al perfil, el error al sumar las diferencias de esperanzas de la misma función $f$ es $\le C_{K,D}m^2 n^{-d}\epsilon^{-2}$.

Restando una constante común, se suprime la parte residual de $Z$ en un intervalo de largo $(m-1)\lambda$ con coste $\le C_K\sqrt{m\lambda/n}$ por (559) y estacionariedad espacial de los gradientes. Reponemos incrementos independientes normales de varianza $\lambda\chi(r)/n$ en cada intervalo, con el mismo coste por el máximo de las sumas parciales. Ahora hay incrementos independientes de varianza exacta $s_n\chi(r)/n$. Al anclar en la fila cero se tiene la ley de la malla del browniano bilateral de (927).

Al volver a $f_0$ en los dos extremos, el coste total en la malla es
$$
 C_{K,D}\left(n^{-b}\sqrt{\log(2+n)}
         +n^{2a+2b-d}+n^{a/2-1/10}\right)
       \le C'_{K,D} n^{-d/7}\sqrt{\log(2+n)} .
 \tag{929}
$$
Aquí $1-a>4/5$, $2a+2b-d=-d/7$ y $a/2-1/10\le-d/7$ pues $d<1/6$. La cota vale para cualquier prueba Lipschitz de constante uno sobre los vectores anclados. Basta componer con la resta de la coordenada de la fila cero, que da una función $f_0$ admisible.

## 4. Pasar de pruebas a perfiles acoplados

Incluimos el argumento de transporte. Para dos leyes de soporte finito tomamos un plan $\pi$ de coste medio mínimo en distancia uniforme, existente por compacidad. En la unión de los soportes trazamos todas las aristas dirigidas $i\to j$ de coste $\operatorname{dist}(i,j)$, y además $j\to i$ de coste $-\operatorname{dist}(i,j)$ si $\pi(i,j)>0$. No hay ciclo de coste negativo. En efecto se pueden comprimir las cadenas de aristas ordinarias por triangularidad y separar las inversas consecutivas por aristas ordinarias de coste cero. Un ciclo alternante negativo permitiría retirar masa pequeña de las parejas de las inversas y ponerla sobre las ordinarias, contando multiplicidades. Esto preserva las marginales y mejora el coste.

La distancia dirigida mínima desde un vértice fijo da $u$ con $u(j)-u(i)\le\operatorname{dist}(i,j)$ e igualdad sobre el plan. Luego el coste mínimo es la diferencia de las medias de esta función Lipschitz de constante uno, extendida al espacio por el mínimo de $u(i)+\operatorname{dist}(i,\cdot)$. Discretizamos ahora ambas leyes de malla en una caja finita con error arbitrariamente pequeño en primera norma, poniendo el resto en cero. Tienen primeros momentos finitos. La extensión anterior y (929) dan la misma cota para el coste de las discretizadas salvo los dos errores. Muestreamos los perfiles completos según sus leyes respectivas en las celdas correspondientes del plan finito. Los errores adicionales pueden tomarse menores que $n^{-d/7}$, lo que da (929) en acoplamiento ajustando la constante.

En cada intervalo la oscilación de los dos perfiles tiene cola exponencial en unidades $\sqrt{s_n/n}$ por (559) y el máximo browniano. Para el interpolado basta el máximo sobre las filas. La media de la mayor oscilación en la malla cuesta así $\le C_{K,D} n^{-a/2}\log(2+n)$. Sumando a (929) se obtiene (927). Se cubren los tamaños acotados de $n$ por los primeros momentos.

## 5. Ventanas que crecen

Aplicando (927) a $N=\lceil n^{1+\sigma}\rceil$ y $D=1$, con el cambio de escala browniano, en $[-n^\sigma,n^\sigma]$ y unidades $\sqrt n$ se obtiene coste
$$
              C_{K,\sigma}n^{\sigma/2-(1+\sigma)d/7}\log(2+n).
 \tag{930}
$$
Es de potencia para $0\le\sigma<2d/(7-2d)$. La elección $\sigma=d/20$ da (778) con $\tau=\sigma$, por la constante de Lipschitz uno de cualquier máximo con premios, también sobre listas y premios aleatorios independientes de los dos perfiles si las lecturas son integrables. Sin esa condición queda la cota para la esperanza de la diferencia acoplada, o se resta el mayor premio común antes de tomar las esperanzas. En particular esta vía proporciona el insumo de 108 v1 §1 sin recurrir al redondeo de 107. En ventana fija el acoplamiento da también tasa de potencia en toda norma $L^p$ fija interpolando con los momentos uniformes de las dos marginales, sin afirmar un acoplamiento común a todas las escalas.
