# Costos individuales con dos retardos

**13 de diciembre de 2026.** Extensión de [04, (CI)] y [02, (I)] a $M\le\ell^3$. El aumento del radio de lectura hasta $\ell^{3/2}$ en [04, §6] por sí solo perdería una potencia en Taylor. Se separan dos retardos y se suman primero las discrepancias respecto del radio corto.

## 1. Enunciado

Sea una caja **determinista** de $M$ filas de Poisson independientes de tasa uno, duración $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le C\ell^3$ con $c>0$ fijo. Usamos $D=\sqrt\lambda$, $q=M/\lambda$, $q_h=h/\lambda$, $s_h=D h^{1/3}$ y $v(\lambda)=\kappa/\lambda-b_P/\lambda^{3/2}$. Con los costos individuales y las omisiones de la canónica inferior de [04], para cualquier conjunto determinista $\mathcal J$ con márgenes $\ge\alpha M$ de ambos bordes, $\alpha>0$ fijo, vale
$$
 \mathbb E\left|\sum_{j\in\mathcal J}
 (c_j-\kappa_D{\bf1}_{O_j})\right|\le C_\epsilon\ell^\epsilon\sqrt q .
                                                                   \tag{1}
$$
Si $J$ es un intervalo con esos márgenes y $|J|\ge M/2$, entonces
$$
 \mathbb E|S_J-|J|v(\lambda)|\le C_\epsilon\ell^\epsilon\sqrt q.  \tag{2}
$$
Las cotas son uniformes en los parámetros indicados. Para $M\le\ell^{5/2}$ bastan [04] y [05]. Suponemos de aquí en más $M\ge\ell^{5/2}$.

## 2. Tests en dos radios

Sean $m_0=\lceil\ell\rceil$, $m_1=\lceil\ell^{3/2}\rceil$, $X_j=c_j-\kappa_D{\bf1}_{O_j}$. Para cualquiera de los radios $m=m_i$ y cada familia $Y_j$ de módulo $\le1$ legible en la canónica y los relojes hasta $j-1-m$ se tiene
$$
 \sum_{j\in\mathcal J}|\mathbb E X_j Y_j|
 \le C_\eta\ell^\eta q\left(1/s_m+\ell^{-1/4} M^{-5/18}\right).     \tag{3}
$$
Es [04, (E3)] con el radio indicado. Verificamos los rangos. La inversión de [04, §3] usa la marca duplicada a $m$ filas de la omisión y conserva ese prefijo. El bloque de separación tiene altura y distancia al corte comparables con $m\ll M$. La prueba de (R2)–(R3) sólo usa [08, (2), (4) y §3] en esos tamaños, con presupuestos $K\sqrt H$ y $u+1$ que son menores que $s_m$ con margen de potencia. Para las ventanas de [04, §5] se elige de nuevo
$$
 \sqrt H_{\rm max}=\ell^{-\rho}\min(s_m,\ell^{1/4}M^{5/18}),\quad
 \sqrt H_{\rm min}=\ell^\rho ,
$$
con $\rho>0$ suficientemente pequeño según $\eta$. Se tiene $\sqrt H_{\rm max}\ll s_M$ con margen, por lo cual (P) y [03, (8)] valen sin cambio. Al sumar el precio de pisos se usa
$M(\sqrt H_{\rm max}/s_M)^5\le C q\ell^{-1/4}M^{-5/18}$. En (R3), si la rival de retorno se mantiene en el radio $m/100$ su test continúa en la cara del corte que no se remuestrea. Si sale de él, se localiza una banda de separación comparable con $m$. Los radios de retorno temporal de (R1) siguen siendo $\ll s_m^2$ con margen. Se ha usado $\sum_j\Pr(O_j)\le K q$ y no se ha usado una cota de dispersión sobre $m_1$ filas al deducir (3).

Sean $\widehat c_j^{i}$ los costos localizados entre marcas canónicas en radio $\lfloor m_i/100\rfloor$ como en [04, §6], con el mismo tope polilogarítmico $K_*$ fijado a la escala raíz. Escribimos $\xi_j^i=\widehat c_j^i-\kappa_D{\bf1}_{O_j}$ y ponemos todas las variables de suma en cero fuera de $\mathcal J$. Por el argumento de (R2) de [04] para la discrepancia de un óptimo individual y (SP),
$$
 \begin{split}
 &|\xi_j^i|\le K{\bf1}_{O_j},\qquad
 \sum_j\mathbb E|X_j-\xi_j^i|\le K q/s_{m_i},\\
 &\sum_{j\in I}|\xi_j^i|\le C_\eta\ell^\eta(1+|I|/\ell)
      \quad\text{simultáneamente en }I                               \tag{4}
 \end{split}
$$
con excepción de potencia arbitraria en la última cota. Los momentos del total de marcas pagan las excepciones si aparece $X$. La primera cota de discrepancias usa que la falta de un injerto de costo óptimo local da un arco óptimo que sale del radio.
## 3. Prueba de (1) y (2)

Escribamos $a=\sqrt q$, $\Phi(x)=\sqrt{a^2+x^2}$, $Z_j=\sum_{i\le j}\xi_i^1$. Como en [04, §6],
$$
 \mathbb E|Z_M|\le a+\sum_{j\in\mathcal J}\mathbb E[\xi_j^1\Phi'(Z_{j-1})]
                +K q/a.
$$
Aquí y en lo que sigue se usa $\sum\mathbb E|\xi_j^1|+\sum\mathbb E(\xi_j^1)^2\le K q$. Se sustituye el argumento de la derivada por $A_j+B_j$ con
$$
 A_j=\sum_{i\le j-2m_1}\xi_i^1,\qquad
 B_j=\sum_{j-2m_1<i\le j-2m_0}\xi_i^0.
$$
La supresión de las últimas $2m_0$ filas cuesta en total $C_\eta\ell^\eta K q/a$ por (4) y $\|\Phi''\|_\infty\le1/a$. El cambio de radio en las precedentes cuesta a lo sumo
$$
 \frac1a\mathbb E\sum_i|\xi_i^1-\xi_i^0|
                        \sum_{i<j\le i+2m_1}|\xi_j^1|
 \le C_\eta\ell^\eta K(q/s_{m_0}) q_{m_1}/a+O_A(\ell^{-A}).
$$
Se sumó primero sobre las filas posteriores a cada discrepancia, usando (4). Los truncamientos pagan toda excepción. Como $q_{m_1}\asymp\ell^{1/2}$ y $s_{m_0}\asymp\ell^{5/6}$, el error es admisible.

Se cambia ahora el factor exterior $\xi_j^1$ por $X_j$ con costo $Kq/s_{m_1}$. El test $\Phi'(A_j)$ se lee hasta la fila $j-1-m_1$ y su contribución absoluta sumada se acota mediante (3) por $C_\eta\ell^\eta q(s_{m_1}^{-1}+\ell^{-1/4}M^{-5/18})$. En efecto se cuenta el radio de lectura de la última variable incluida. La diferencia
$$
 \Phi'(A_j+B_j)-\Phi'(A_j)
$$
se lee hasta la fila $j-1-m_0$. Por (4) puede recortarse a módulo $C_\eta\ell^\eta q_{m_1}/a$ con costo despreciable. Usando (3) para el radio corto, su contribución absoluta sumada es a lo sumo
$$
 C_\eta'\ell^{2\eta}(q/a)q_{m_1}
                  (s_{m_0}^{-1}+\ell^{-1/4} M^{-5/18}).
$$
No se condicionó ningún test al evento de (4).

Finalmente $s_{m_1}\asymp\ell\gtrsim a$ y
$a\ell^{-1/4}M^{-5/18}\lesssim M^{2/9}\ell^{-3/4}\lesssim\ell^{-1/12}$, con $q_{m_1}\lesssim a$. Aplicando (4) también al cambio en $Z_M$ y tomando $\eta<\epsilon/4$ se obtiene (1).

Para (2) usamos la prueba de [05, (N)] extendida hasta $C\ell^3$, con los detalles de [revisión de 11, §4](revision_11.md). En concreto $n_*\asymp M^{1/3}\le C'\ell$ deja $np=O(1)$ en [05, (12)] y la suma de raíces de los costos duales $K q n/\ell$ es $O_{\log}(\sqrt q)$. El término final $q M^{-1/3}$ es $O(\sqrt q)$, sin exigir una ganancia estricta. El factor $\kappa_D$ es acotado y por [03, (13)]
$$
 \kappa_D(1+\sqrt\lambda)^{-2}
       =v(\lambda)+O(\ell^{-2}).
$$
El error acumulado es $O(q/\ell)=O(\sqrt q)$, lo cual da (2). El término $O(\ell^{-2})$ debe conservarse o recalcularse si se aumenta más la altura.
