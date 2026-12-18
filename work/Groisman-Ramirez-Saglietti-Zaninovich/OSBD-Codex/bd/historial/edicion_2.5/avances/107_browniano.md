# 107 · Máximos con premios libres e invariancia browniana

15 de diciembre de 2026, versión 1. BD bilateral clásico de adhesión lateral en $\mathbb Z$. Equilibrio minimizante a pendiente $r$ en un compacto interior $K$, en una fecha determinista de la evolución con relojes de Poisson unitarios. Usamos 013 v2 §1, 085 v1 §6 con 086 v1 §13 y 102–106 v1. Desarrollamos revisiones/browniano.md v1 §§10 y 12, y revisiones/tasa_browniana.md (TB14)–(TB15) del 15 de diciembre. La comparación que sigue trata los perfiles con signo de altura. La identificación de la constante es (775).

## 1. Resultados

Sea $\mathcal W$ un browniano bilateral estándar anclado en cero, con mitades independientes. Escribamos $Z_i=h_i-h_0+ri$ para todo entero $i$. Hay $\tau>0$ uniforme en $K$ tal que para toda lista finita no vacía $D\subset[-n^{1+\tau},n^{1+\tau}]\cap\mathbb Z$ y premios reales deterministas $u_i$,
$$
 \left|\mathbb E\max_{i\in D}(Z_i+u_i)
       -\mathbb E\max_{i\in D}(\sqrt{\chi(r)}\,\mathcal W(i)+u_i)\right|
                       \le C\sqrt n\, n^{-\tau/4}.
 \tag{778}
$$
Se admiten listas y premios independientes de los perfiles, por condicionamiento, si son integrables las lecturas. Las constantes no dependen del número de sitios, los premios ni su magnitud.

Denotemos por $Z_n^{\rm lin}(t)$ el interpolado lineal de los valores $Z_i/\sqrt n$ en $t=i/n$. Para todo $D_0>0$ fijo, en el espacio de funciones continuas de $[-D_0,D_0]$ con norma uniforme, para $n\ge3$ se tiene en distancia de Wasserstein de orden uno
$$
 W_1\!\left(\mathcal L(Z_n^{\rm lin}),
                    \mathcal L(\sqrt{\chi(r)}\,\mathcal W)\right)
       \le C_{D_0}\frac{\log^{3/2}(2+\log n)}{\sqrt{\log n}} .
 \tag{779}
$$
Para el interpolado del incremento centrado de los gradientes se cambia el signo del perfil, lo que da la misma conclusión por simetría browniana. El control de potencia de (778) es para **esperanzas de máximos**. La prueba del proceso entero por ortantes dará el coste mayor de (779).

## 2. Un desplazamiento con premios enteros

Fijemos un entero $d\ge1$ con $d\chi_*\ge1$ en (775). Hay una variable entera $J$ de soporte acotado uniformemente y con
$$
                \mathbb E J=-rd,\qquad \operatorname{Var}J=d\chi(r).
$$
En efecto la distribución en los enteros adyacentes a la media, admitiendo una masa puntual, tiene varianza $\le1/4$. En los enteros obtenidos al alejarlos a ambos lados una misma distancia entera $L_0$ se puede conservar la media y obtener varianza al menos $L_0^2$. Basta mezclar ambas leyes con $L_0^2>d\chi^*$.

Tomemos $0<\epsilon\le1$, una normal centrada $Z$ de desviación $\epsilon\sqrt n$ y densidad $\rho$. Redondeamos $Z$ a un entero $K_0$ entre su piso y techo con media condicional $Z$. En particular
$$
                     \mathbb E f(K_0)=\mathbb E f(Z)
$$
para toda función afín en cada intervalo entre enteros sucesivos, de crecimiento a lo sumo lineal. Las variables de reemplazo y de suavizado son independientes del perfil y entre sí, salvo el acoplamiento del redondeo con su normal.

Consideremos dos grupos con premios físicos enteros como en 102. Sea $F$ la lectura izquierda y $G_a$ la del grupo derecho trasladado $a$ sitios a derecha con sus mismos premios. Para $0\le a\le d$ entero pedimos las condiciones de posiciones y separación de 102 §1. Podemos anclar $h_0=0$. Afirmamos
$$
 \begin{aligned}
 &\left|\mathbb E\max(F,G_d-K_0)
          -\mathbb E\max(F,G_0+J-K_0)\right|\\
 &\hspace{30mm}\le
      \frac{C}{\epsilon^2\sqrt n}\,n^{-d_0}
                  +\frac{C\log n}{\epsilon^2 n}.
 \end{aligned}
 \tag{780}
$$
Aquí $d_0$ es el exponente de (773). Los precios $G_a-F$ son enteros. Por tanto podemos reemplazar $K_0$ por $Z$ exactamente en la diferencia. Pongamos
$$
       X_a=G_a-F,\qquad \bar X_a=X_a+ra,\qquad
       f(y)=\mathbb E(y-rd-Z)^+,\qquad f''(y)=\rho(y-rd).
$$
Debemos comparar $\mathbb E f(\bar X_d)$ con $\mathbb E f(\bar X_0+J+rd)$. En cada paso de $a$ a $a+1$, las variables de (773) son $X_a,X_{a+1}+r$. Escribiendo el incremento de $f$ mediante las partes positivas, aplicamos (773) con $\phi(v)=\rho(\sqrt n\,v+ra-rd)$, para la que $\|\phi\|_\infty+\operatorname{Lip}(\phi)\le C/(\epsilon^2\sqrt n)$. Resulta
$$
       \mathbb E[f(\bar X_{a+1})-f(\bar X_a)]
          =\tfrac12\chi(r)\mathbb E f''(\bar X_a)
              +O\big(\epsilon^{-2} n^{-1/2-d_0}\big).
$$
Por (72) y unión en un número polinómico de filas, $\mathbb E|\bar X_a-\bar X_0|\le C\log n$. Como $\|f'''\|_\infty\le C/(\epsilon^2 n)$, al sumar en esos $d$ pasos se puede poner $\bar X_0$ en cada segunda derivada con el segundo error de (780). El término principal es idéntico al de Taylor de orden dos al añadir $J+rd$, variable independiente centrada de varianza $d\chi(r)$ y acotada. El resto cuesta $C/(\epsilon^2 n)$. Esto demuestra (780). El redondeo evitó pagar una unidad por paso.


## 3. Acortar los intervalos y restituir las varianzas

Fijamos
$$
        \tau=\min(d_0/20,1/100),\qquad
        b_n=\lceil n^{1-\tau}\rceil,\qquad \epsilon=n^{-3\tau}.
$$
Agrupamos los sitios en intervalos de la malla de paso $b_n$. En cada intervalo ocupado retenemos su extremo izquierdo y el mayor de los premios $u_i$ en él. Quedan $m\le C n^{2\tau}$ representantes $x_1<\cdots<x_m$ con premios $u_i'$ por orden de representante. Para los dos procesos el error en esperanza es $\le C\sqrt{b_n}\,m^{1/8}$. En efecto la octava norma del máximo de incrementos respecto del extremo izquierdo de cada intervalo cuesta $C\sqrt{b_n}$ por (559) o el máximo browniano, y se suman las octavas potencias. Dividido por $\sqrt n$ se paga $C n^{-\tau/4}$. Con un único representante las medias comunes son cero y ya se ha concluido.

Para el perfil de BD se redondean una sola vez $u_i'+r x_i$ a premios enteros $b_i$, a coste total $\le1$ en el máximo. En cada intervalo entre representantes consecutivos se introduce un suavizado $K_i$ independiente de ley $K_0$, restándolo de los premios de todos los representantes a su derecha. Se paga $\le C m(1+\epsilon\sqrt n)$ en primera media. Procedemos ahora intervalo por intervalo, acortándolo en pasos de $d$ hasta una longitud residual entera $\lambda_i$ con
$$
               \lceil n^{4/5}\rceil\le\lambda_i<\lceil n^{4/5}\rceil+d .
$$
En cada paso se mueven $d$ lugares a izquierda todos los representantes a la derecha de ese intervalo y se añade a sus premios una copia nueva independiente de $J$. El coste de esa sustitución en esperanza es (780), leído desde la distancia larga a la corta. Las posiciones permanecen en $[-n^2,n^2]$ para $n$ grande y la separación del corte respeta el umbral aun con los movimientos intermedios de una unidad.

Para aplicar (780) se condiciona en los otros suavizados y los reemplazos anteriores, dejando libre $K_i$ del intervalo en curso. Las demás modificaciones de los premios siguen siendo enteras y cada sitio permanece del mismo lado de cada intervalo. Cada comparación es de expectativas, sin condicionamiento en quién haya ganado antes. El mismo $K_i$ sirve en todos los pasos de su intervalo. En total hay $\le C n^{1+\tau}$ pasos. Por (780), dividida la pérdida por $\sqrt n$, se obtiene la cota
$$
          C(n^{7\tau-d_0}+n^{7\tau-1/2}\log n).
 \tag{781}
$$

Sean $x_i'$ las posiciones resultantes. La media de los reemplazos sumados al premio del representante $i$ es $-r(x_i-x_i')$. Por tanto $b_i$ más esa media difiere de $u_i'+r x_i'$ en $\le1$. La parte de perfil $h_{x_i'}-h_0+r x_i'$ se puede sustituir por su valor en $x_1'$ común a todos con error de primera media $\le C\sqrt{m(n^{4/5}+d)}$ por (559). Su media es cero y se retira del máximo. Quedan los premios $u_i'$, los suavizados y, a través de los intervalos, los incrementos centrados independientes $J+rd$ acumulados.

Cambiamos los redondeos $K_i$ por sus normales con el mismo signo de sustracción, a coste $\le m$. Reemplazamos uno a uno los incrementos $J+rd$ por normales independientes centradas de varianza $d\chi(r)$. A cada paso condicionamos en los demás incrementos y los demás suavizados. El máximo compara una oferta izquierda fija con otra fija a derecha más el incremento y menos la normal de suavizado del intervalo. Integrar esta última deja una función del incremento con tercera derivada acotada por $C/(\epsilon^2 n)$. La igualdad de dos momentos y el resto de Taylor con terceras normas uniformes dan por paso ese mismo coste, ya presupuestado en (781) aumentando la constante. Retiramos los suavizados a coste $C m\epsilon\sqrt n$.

Finalmente añadimos a cada intervalo una normal centrada independiente de varianza $\lambda_i\chi(r)$. Por la desigualdad maximal de segundo momento de las sumas independientes centradas, el coste es $\le C\sqrt{m(n^{4/5}+d)}$. La suma en cada intervalo tiene ahora varianza $\chi(r)(x_{i+1}-x_i)$, y son independientes a través de los intervalos. Estos incrementos tienen la ley de los de $\sqrt{\chi(r)}\,\mathcal W$ en las posiciones **originales**. Añadir el valor del browniano en $x_1$ como constante común al máximo no cambia su esperanza. Este argumento es válido en ventanas que cruzan cero aun cuando ese valor no sea independiente de los incrementos.

En unidades $\sqrt n$, además del agrupamiento y (781) pagamos a lo sumo
$$
                 C(n^{-\tau}+n^{2\tau-1/2}+n^{\tau-1/10}).
$$
Por la elección de $\tau$ todas las cotas están dentro de (778). Para los tamaños acotados se aumenta la constante comparando cada máximo con el mayor precio determinista.


## 4. Del máximo a los ortantes y al proceso entero

En las unidades de (779) escribimos $Y=\sqrt{\chi(r)}\,\mathcal W$ y $Z^{(n)}=Z_n^{\rm lin}$. Sea $m$ un entero por elegir y $t_j=i_j/n$ una malla de $m$ puntos no nulos que junto con cero cubra $[-D_0,D_0]$ con separaciones comparables a $1/m$ y con las dos puntas exteriores redondeadas hacia afuera. Tomaremos $1\ll m\ll n$. Para umbrales $s_j$ arbitrarios sean
$$
      M_Z=\max_j (Z^{(n)}(t_j)-s_j),\qquad M_Y=\max_j(Y(t_j)-s_j).
$$
Incluyendo la fila cero con premio $x$, (778) y escala browniana dan diferencia $\le E_n=C n^{-\tau/4}$ entre las esperanzas de $\max(x,M_Z)$ y $\max(x,M_Y)$ para cada $x$ determinista. Para una variable $M$ los cocientes de diferencias de $\mathbb E\max(x,M)$ en $[-\epsilon,0]$ y $[0,\epsilon]$ encierran $\mathbb P(M\le0)$ incluso con un átomo en cero. Como $|M_Y|\le\epsilon$ exige que alguna coordenada gaussiana se encuentre a distancia $\le\epsilon$ de su umbral, por (775)
$$
       |\mathbb P(M_Z\le0)-\mathbb P(M_Y\le0)|
             \le 2E_n/\epsilon+
                           C\epsilon \sum_{j=1}^m |t_j|^{-1/2}.
$$
Con $\epsilon=n^{-\tau/8}$ el error de todos los ortantes inferiores es $\le C(1+m^{3/2})n^{-\tau/8}$.

Dividimos $(-m,m]^m$ en cajas semiabiertas de lado $1/m$ y usamos una sola etiqueta para el resto. Por inclusión y exclusión en cada caja y por la masa total, la distancia en variación total de las dos leyes de etiquetas es
$$
          \le C(4m^2)^m(1+m^{3/2})n^{-\tau/8}.
$$
Elegimos $m$ del orden de $a_0\log n/\log(2+\log n)$ con $a_0$ suficientemente pequeño para que esto sea $\le Cn^{-\tau/16}$. Acoplamos las etiquetas con máxima coincidencia, asignando a cada etiqueta común el mínimo de sus masas y completando con los residuos. Luego completamos los dos procesos según sus leyes condicionales dadas las etiquetas. En una caja común ordinaria la distancia en los sitios de la malla es $\le1/m$. El coste en primera media de etiquetas exteriores o discrepantes es $\le C(e^{-cm}+n^{-\tau/32})$ por Cauchy y las colas exponenciales del máximo de cada perfil, por (559) y el máximo browniano.

En cada intervalo de la malla, las oscilaciones de los dos procesos tienen colas exponenciales uniformes a escala $1/\sqrt m$ por los mismos resultados y la invariancia de los incrementos. La interpolación respeta el máximo sobre sitios de cada intervalo. La media de la mayor de las oscilaciones es así $\le C\log(2+m)/\sqrt m$ por unión. La suma de estos costes prueba (779). En particular hay convergencia en ley en la topología uniforme en compactos, y para cualquier sucesión de pendientes $r_n\to r$ interiores se tiene el mismo límite con $\chi(r)$ por (776). La norma del máximo en cada compacto tiene momentos uniformes de todo orden, por lo que también convergen los momentos de todo funcional continuo de crecimiento polinómico en esa norma.

