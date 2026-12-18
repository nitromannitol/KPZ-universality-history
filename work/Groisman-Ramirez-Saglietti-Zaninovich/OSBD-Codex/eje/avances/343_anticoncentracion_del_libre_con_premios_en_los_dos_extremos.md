# Anticoncentración del libre con premios en los dos extremos

**15 de diciembre de 2026. Objetivo A.** Aplicamos [342] a una salida fija y usamos la posibilidad de que el nivel lea el cruce de una sección anterior. La selección del extremo opuesto queda incorporada en el problema variacional del flanco.

## 1. Teorema

Sean $n\ge\ell^c$ filas de Poisson independientes de tasa uno en la ventana de grado fijo de [341, §1]. Se tienen los mismos márgenes de pendiente, anchos y diferencia de centros de las dos celdas deterministas $I,J$ de esa nota. Sean $A,B$ premios escalonados en $I,J$, respectivamente, con la convención de [342, §1], ambos con valor permitido $-\infty$. Junto con el nivel real $a$ se suponen independientes de las filas, admitiendo dependencia mutua. Para $b\ge0$ determinista y $s_n=\sqrt\ell\,n^{1/3}$ sea
$$
       P=\max_{x\in I,\,y\in J}
                \{A(x)+L_{0,n}(x,y)+B(y)\}.
$$
Con la ley en las solas filas y los demás datos prefijados, para cada $\epsilon>0$ vale
$$
 \boxed{\displaystyle
                   \Pr\{|P-a|\le b\}
                    \le C_\epsilon\ell^\epsilon (1+b)/s_n .}     \tag{1}
$$
La constante no depende de las alturas de los premios ni de su número de saltos. Se usa el orden de los cortes físicos, con ambos lados de una marca. Si algún premio es idénticamente $-\infty$, la probabilidad de (1) es cero.

## 2. La salida de un flanco

Fijemos $A,B,a$ como arriba y supongamos $P$ finito. Para cada $z\in J$ sea $P_z=\max_{x\in I}\{A(x)+L_{0,n}(x,z)\}$. En este problema el último camino óptimo $\pi_z$ incluye el último tiempo de entrada, con la regla de [342, §1]. Escojamos un último óptimo $y$ de $P_z+B(z)$ y tomemos $\pi_y$ para $P$.

Las canónicas $\pi_z$ son ordenadas en $z$. En efecto, para dos salidas ordenadas, las particiones por mínimos y máximos preservan la suma de las cuentas y de los dos premios de entrada, con esas mismas salidas. Son óptimas y la de máximos no puede exceder a la última del extremo superior. Si dos de estas canónicas se encuentran en un vértice de la rejilla de cortes, hasta ahí coinciden por optimalidad de los dos prefijos con la misma regla de último camino, pues ambos usan $A$. Esto vale también si el encuentro está dentro de una fila. La rejilla se completa con las divisiones de los premios, y con los tiempos de entrada y salida que se estén comparando. Se conserva el orden de los dos lados en los saltos.

Tomemos $f=\lfloor n/4\rfloor$ y $k=\lfloor n/2\rfloor$. Supongamos que $\pi_y$ encuentra a $\pi_z$ en una fila estrictamente posterior a $k$, con $z$ fijado. Escribamos $v$ para el último cruce en $k$ de $\pi_z$. Pasa por él también $\pi_y$. Entonces
$$
 P=P_z+
      \max_{u\in J}\{L_{k,n}(v,u)+B(u)\}
                        -L_{k,n}(v,z).                            \tag{2}
$$
En efecto el óptimo con premio final y el óptimo de salida $z$ tienen el mismo valor hasta $v$. En cada uno el tramo restante se puede reoptimizar manteniendo su cruce y sus requisitos. Esto da la identidad incluso con empates. Denotemos por $R_z(v)$ el nivel $a$ menos la diferencia de los dos términos de cola, definiéndolo infinito si alguno no es finito. En el caso de contacto, $|P-a|\le b$ implica $|P_z-R_z(v)|\le b$. Esta última condición tiene precio $C_{\epsilon'}\ell^{\epsilon'}(1+b)/s_n$ por [342, (1)], pues $R_z$ sólo usa el corte de la canónica a $z$ y los relojes posteriores a $k$ además de los datos fijos. Se aplica el lema sin exigir el contacto en la fibra.

## 3. Recortar el extremo de salida

Usamos $d_0=\lceil\Lambda\rceil$ y $h=\lfloor n/(16d_0)\rfloor$ con $\Lambda$ de [07]. Se permiten $d_0$ recortes del extremo final, cada uno de $h$ filas. En un paso de altura $n'$ se toman $f,k$ de §2 a esa altura. Se deja entera la celda inicial. Partimos la celda final en $\le K/\delta$ piezas de ancho $\le\delta w_h$, con $\delta=\Lambda^{-B_0}$ y $w_h=\ell h^{2/3}$. Como en [341, §3] se permiten celdas finales de ancho $\le C w_n$ y diferencia de centros $n'\lambda+O_{\log}(w_n)$ respecto de la inicial. La constante de comparabilidad y las potencias de logaritmo de las cotas de localización se eligen de una vez para toda la recursión, sin depender de $B_0$.

Para la pieza que contiene a $y$ consideramos $\pi_z$ en sus dos extremos $z$. En el caso de contacto en las últimas $h$ filas con cualquiera de ellos, la unión de las estimaciones de §2 para todos los extremos da la cota $K_{B_0} C_{\epsilon'}\ell^{\epsilon'}(1+b)/s_n$. La salida $z$ del flanco se permite incluso con $B(z)=-\infty$ porque $P_z$ sólo usa $A$.

Ante falta de ambos contactos se tienen tres restricciones óptimas libres ordenadas y disjuntas en el borde, pues $\pi_y$ queda entre las de las dos salidas del flanco. Desde cada par de extremos elegidos los caminos son libres, por lo que [08, (2)] coloca los cortes previos a ese borde en una ventana determinista de radio $K w_h$ por pieza, aún con las tres entradas distintas en $I$. La variación de las entradas agrega sólo $O((h/n')w_n)=O(w_h)$. Se aplica [07, (B3)] en orden inverso a la existencia de tres caminos entre la pieza y esa ventana. Esta condición ampliada ya no consulta los premios ni las filas anteriores y cuesta $\le K\delta^{9/8}+O_A(\ell^{-A})$.

Sea $U$ una celda determinista de ancho $\le w_h$ de la cubierta de esa ventana, elegida entre $K$ posibilidades de forma que contenga el cruce de $\pi_y$ en $n'-h$. En la franja restante consideremos el máximo con la misma entrada y premio de salida en $U$ igual a
$$
       B'(t)=\max_{u\in J}\{L_{n'-h,n'}(t,u)+B(u)\},
                   \qquad t\in U ,
$$
donde $J$ es la celda final del paso actual. Es un premio escalonado en la convención de §1, legible en las filas retiradas y los premios de ese paso. Se usan las celdas del recorte con extremos cerrados en el orden de cortes. $I$ precede a $U$ y $U$ precede a $J$, pues $h\lambda$ domina cualquier $K w_n$ fijo. Al variar $t$ en $U$ basta subdividir por todos los tiempos de marca de las $h$ filas retiradas en $U$, con ambos lados. En cada trozo $L_{n'-h,n'}(t,u)$ es constante en $t$ para todo $u\in J$. Al existir el cruce elegido, el máximo en el problema menor es **igual** al del actual. La desigualdad superior se sigue por concatenación y la inferior usando ese cruce. El nivel $a$ no se mueve.

Al estimar la probabilidad se une en todas las celdas de la cubierta, se descuenta la excepción de localización y se retira esa condición. Fijado el borde, los premios actualizados están fijos y la ley de las filas conservadas es la original. Así, con $F_j$ el supremo de probabilidades tras $j$ recortes sobre celdas en los rangos previstos y premios y niveles arbitrarios, obtenemos
$$
 F_j\le K_{B_0} C_{\epsilon'}\ell^{\epsilon'}(1+b)/s_n
           +K\delta^{1/8}F_{j+1}+O_A(\ell^{-A}).
$$
El control de los centros es el de [341, §3], con el factor $1-h/n'$ en cada actualización y error adicional $O(w_n+K w_h)$. En el segundo $K$ el exponente no depende de $B_0$. Tomamos $B_0$ suficientemente grande para contraer por $\Lambda^{-2}$, $F_{d_0}\le1$ y $\epsilon'<\epsilon$. Esto prueba (1). $\square$
