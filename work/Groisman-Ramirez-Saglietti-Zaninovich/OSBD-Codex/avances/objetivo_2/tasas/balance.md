# Balance de tres fronteras con una observación central

Usamos [la losa](losa.md) y la idea de [E, §10](../../../notas/E/OSBD_limite_singular.md), en la versión de [coeficiente §3](../coeficiente.md) y de [interfaces §§2–3](../paisaje/interfaces.md). Haremos la comparación a tiempo $t=b^{-3}$ para parámetros reales con error de potencia. La observación del perfil en el centro será necesaria al componer losas.

## 1. Una identidad aproximada

Con las unidades $x_i=b^2 i$, $N=\lceil b^{-2}\rceil$ y $L=\lfloor\epsilon_0\log(1/b)\rfloor$ de [losa](losa.md), fijemos $|p|,|q|\le U$ y
$$
       Z^{p,q}_i=Z_i+\chi x_i
                    (p\mathbf1_{i<0}+q\mathbf1_{i\ge0}),
         \qquad
       F_b(p,q)=\mathbb E e^{(p-q) X_0(Z^{p,q})}.
$$
Estas esperanzas están acotadas y separadas de cero uniformemente por (ColaLosa) y Jensen. Sea $\phi$ un test del perfil anclado en $|i|\le L N$ que satisface las dos cotas de [losa §2](losa.md) con constante fija $C_2$. Para $\epsilon_0$ suficientemente pequeño y algún $\eta>0$ se cumple
$$
 \begin{split}
 \big| F_b(0,p) F_b(q,0)\,
  \mathbb E\big[e^{(p-q)X_0(Z^{p,q})}
                \phi(\overline{K Z^{p,q}})\big]
           -\mathbb E\phi(Z^{p,q})\big|\le C b^\eta .
 \end{split}
 \tag{Centro}
$$
En particular con $\phi=1$ se obtiene el ciclo de tres factores.

**Prueba.** Sea $M=8L N$ y
$$
 T(g)=\exp\big\{p(g_0-g_{-M})+q(g_M-g_0)
                   -\chi x_M(p^2+q^2)/2\big\}.
$$
Por (EstPotencia) aplicada al producto con $T$ a radio $8 L N$,
$$
   \mathbb E[T(KZ)\phi(\overline{KZ})]
       =\mathbb E[T(Z)\phi(Z)]+O(b^\eta)
       =\mathbb E\phi(Z^{p,q})+O(b^\eta).
$$
La constante en las dos cotas para el producto se elige en función de $U,C_2$ antes de elegir $\epsilon_0$, pues el término normalizador en el exponente es no positivo. La segunda igualdad es inclinación de incrementos gaussianos independientes. En el lado izquierdo, al poner $X_i=X_i(Z)$, usamos
$$
           T(KZ)=T(Z)e^{-pX_{-M}+(p-q)X_0+qX_M}.
$$
Bajo la ley inclinada por $T(Z)$, los incrementos de la entrada tienen deriva $\chi p$ en $[-x_M,0]$, $\chi q$ en $[0,x_M]$ y cero fuera, con las mismas varianzas y los mismos relojes independientes.

Se cambian las tres corrientes y las de todos los sitios del test por las restringidas a sus tubos de radio $L N$, recortadas a $\pm L$ como en [losa §2](losa.md). En la observación central se forma el perfil con la entrada y las nuevas corrientes antes de anclarlo. El costo es $O_h(b^h)$ para cada $h>0$, por (ColaLosa), (TuboLosa) y Cauchy–Schwarz. En efecto la unión de fallos en esa ley cuesta menos que toda potencia, y tanto el integrando sin la densidad inicial como la versión restringida tienen segunda norma a lo sumo $C e^{C L}$ en esa misma ley. Para la versión restringida esto se sigue de la truncación y de la cota de la entrada.

Ahora se factoriza exactamente. Las tres familias usan relojes en tubos disjuntos e incrementos de entrada en intervalos disjuntos. Las corrientes no requieren el nivel absoluto del perfil, y la central junto al test usa sólo incrementos en $[-2 L N,2 L N]$ en sitios. Por traslación las entradas de los extremos alrededor de sus anclas tienen localmente las derivas de $Z^{0,p}$ y $Z^{q,0}$, y en el centro se usa $Z^{p,q}$. Se extienden las tres entradas con esas derivas a todo el eje y se vuelve a las versiones sin restringir en cada factor, con el mismo tipo de error. Esto da (Centro).

## 2. Coeficiente por la media sobre la diagonal

Sea $J_b(u)=\log F_b(u,0)$. El ciclo con $q=0$ y el ciclo general, por las cotas de los factores, dan
$$
          \log F_b(p,q)=J_b(p)-J_b(q)+O(b^\eta)
 \tag{CicloPotencia}
$$
uniformemente en $|p|,|q|\le U$. Para demostrar
$$
        \log F_b(p,q)=\frac{\chi^2 v''(r)}6(p^3-q^3)+O(b^{\eta'})
                               \qquad(\eta'>0),
 \tag{SaltoPotencia}
$$
evitamos diferenciar un resto de función. Por Taylor de la exponencial y (ColaLosa), para $|p-q|\le1$,
$$
      \log F_b(p,q)=(p-q)\mathbb E X_0(Z^{p,q})+O((p-q)^2).
$$
Usando el mismo browniano y los mismos relojes, la diferencia en media absoluta de las corrientes en $Z^{p,q}$ y $Z^{q,q}$ es a lo sumo $C|p-q|$. En efecto basta comparar los valores en los dos orígenes óptimos. Los módulos de sus posiciones $x_i$ tienen primeras normas acotadas. Hasta nivel $C/b$ se sigue de (TuboLosa) y después basta Cauchy–Schwarz con el fallo en $y=b^{-2}$ y la segunda norma $O(b^{-1})$ en esas unidades del cono de orígenes, por el número de avances dominado por la cola de Poisson. Por (MediaPotencia),
$$
  J_b(p)-J_b(q)
      =(p-q)\chi^2 v''(r) q^2/2+
           O(b^\eta+|p-q|^2+|p-q|b^{\gamma_1}).
$$
Subdividimos el intervalo orientado de $q$ a $p$ en $\lceil b^{-\eta/2}\rceil$ partes iguales y sumamos. La suma de Riemann cuesta $O_U(b^{\eta/2})$ y los demás errores $O_U(b^{\eta/2}+b^{\gamma_1})$. Aplicar de nuevo (CicloPotencia) concluye (SaltoPotencia). El cálculo usa sólo la regularidad de la forma y la ley del equilibrio, sin presuponer (CLP).

## 3. Una entrada con caída lineal a ambos lados

Ponemos
$$
         W_i=Z_i-\chi |x_i|/2,\qquad
                 \Lambda=\exp(\chi^2 v''(r)/24).
$$
Es la entrada de $p=1/2$, $q=-1/2$. Si $\phi$ cumple las condiciones de §1 y además $\mathbb E|\phi(W)|\le C_3$ uniformemente, entonces
$$
       \left|\mathbb E\left[e^{(KW)_0}
                  \phi(\overline{KW})\right]
                      -\Lambda\mathbb E\phi(W)\right|
                             \le C b^{\eta'} .
 \tag{VentanaPropia}
$$
En efecto, en (Centro) el inverso del producto de factores extremos es $F_b(1/2,-1/2)+O(b^\eta)$, por el caso constante. Ahora se usa (SaltoPotencia) y $W_0=0$. La restricción sobre $\mathbb E|\phi(W)|$ evita multiplicar el error del coeficiente por un factor que crece con la ventana. Un caso que utilizaremos es una diferencia positiva de máximos de $a_i e^{g_i}$, $0\le a_i\le1$, en que el primer máximo usa sólo $0\le i<N$. El primer máximo acota la parte positiva y su esperanza es uniforme en $W$ por el máximo browniano en un intervalo de longitud acotada.
