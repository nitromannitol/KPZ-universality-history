# Test exterior de soporte pequeño

**14 de diciembre de 2026. Objetivo A.** Separamos la masa de la fibra de la precisión de su promedio. A radios intermedios se aprovecha simultáneamente que falla el radio doble y que el test no se anula.

## 1. Afirmación

Usamos [151, §1], con raíz determinista de $M$ filas de Poisson independientes de tasa uno, $\ell^{1+c}\le M\le\ell^{P_0}$, duración $M\lambda$, $\lambda\asymp\ell$. El intervalo $J$ tiene $H$ filas, márgenes de proporción fija, $\ell^{c_1}\le H\le\min(\ell,M\ell^{-c_2})$, con parámetros positivos fijos. Usamos $D=\sqrt\lambda$, $p=(1+D)^{-2}$, $p'=dp/d\lambda$, $\kappa_D$ de [03, (7)], $q_h=h/\ell$ y $s_h=\sqrt\ell h^{1/3}$. La canónica es la inferior de últimos cruces, $V_J$ su duración en $J$, $D_J$ la pérdida por imponer visitas en $J$ con el convenio conjunto de cero en inviabilidad completa.

Sea $Y$ de módulo $\le1$ legible en los relojes de las filas $\le l$ y $\ge g$, con $l<\min J\le\max J<g$. Escribimos $P=\Pr(Y\ne0)$ en la **ley original**. Para todo $\epsilon>0$,
$$
 \left|\mathbb E Y\{D_J-\mathbb E D_J-\kappa_D p'(V_J-\mathbb E V_J)\}\right|
 \le C_\epsilon\ell^\epsilon q_H
      \left(H^{-2/3}\sqrt P + H^{-1}+s_H^{-1}\right).              \tag{1}
$$
El módulo está fuera de la esperanza. El test puede ser distinto en cada tamaño y no se condiciona en su soporte.

## 2. La medida del pivote

Sea $I\subset J$ un intervalo de $h_I$ filas con retardo $r\le h_I$ creciendo al menos como potencia fija, tal que $l+r\le\min I$ y $\max I+r\le g$. Se requiere $r\le c_0 M/4$ con $c_0 M$ un margen común de las filas de $J$. Para una fila $h\in I$, llamemos $\nu$ a la medida $d\nu_{h,z}\,dz$ de [132, §1] y [133, §2], integrada sobre $0<z<M\lambda$. Usamos $K$ para factores polilogarítmicos. Se tiene para todo $A>0$
$$
               \int {\bf1}_{Y\ne0}\,d\nu\le K\ell P+O_A(\ell^{-A}).
                                                                    \tag{2}
$$
En efecto, bajo el pivote $W_0=1$ en [133, §2]. Insertamos la marca de la fila $h$ en $z$. Mecke da como integral la esperanza del número de saltos de la canónica con origen y destino $h$, multiplicado por la indicatriz del test no nulo en el ambiente de salida. La inserción no modifica los relojes exteriores. Ese número es $\le K\ell$ salvo excepción arbitraria por [133, §2], que usa duración simultánea en una banda polilogarítmica y concentración por fila. Los momentos del total de marcas pagan la excepción incluso sin el test.

Repetimos el promedio de [133, §3] con los dos exteriores de [151, §2]. Precisamos los insumos. Para un radio inicial $n_0$ polilogarítmico como allí, tomamos radios dobles hasta $n_*\asymp r^{2/3}\ell^{-\rho}$, usando $\lfloor r/2\rfloor$ como retardo en las cotas de fallos. El parámetro $\rho>0$ es arbitrariamente pequeño respecto de la potencia inferior de $r$. Sea $W=\sum_{j=0}^{n_0}g_p(j)W_j$ de [133, §2], y $I_n$ la indicatriz de que $n$ es el mayor radio bueno. Entonces
$$
 \begin{split}
      |\mathbb E_n W| I_n&\le K p^2 I_n/n,\\
      \int I_n\,d\nu&\le K\ell n^2r^{-4/3}\qquad(n<n_*),\\
      \int |W|{\bf1}_{\text{ningún radio bueno}}\,d\nu
             &\le C_\alpha\ell^{-1+\alpha}r^{-4/3}
               \qquad(\alpha>0).
 \end{split}                                                       \tag{3}
$$
La primera es [133, (3)] en la fibra $\mathcal F_n$, con $n\le H^{2/3}\le\ell$, la segunda por el fallo de $2n$ y la última por el de $n_0$, ambas de [133, (2)]. Los mismos precios se cumplen con la prueba de identidad de los relojes de ambos lados por [151, §2]. Se trata de medidas sin normalizar.

En $I_n=1$ usamos el representante $Y_n$ de [133, §3] y [151, §2], constante en la fibra y coincidente con $Y$ en la parte de [132, (3)]. En particular la indicatriz de $Y_n\ne0$ también coincide en esa parte. El resto de la medida cuesta $O_A(\ell^{-A})$ por [132, (6)] y la ventana polinómica, eligiendo los umbrales para el $A$ necesario. No se impone aquella regularidad en $\mathbb E_n$. Como $I_n$ y $Y_n I_n$ son $\mathcal F_n$-medibles, la integral de $Y W I_n$ difiere de la de $Y_n I_n \mathbb E_n W$ en un error arbitrario. Por (2) y (3), para $n<n_*$,
$$
 \int I_n{\bf1}_{Y_n\ne0}\,d\nu
       \le K\ell\min(P,n^2r^{-4/3})+O_A(\ell^{-A})
       \le K\ell\sqrt P\,n r^{-2/3}+O_A(\ell^{-A}).
$$
El costo al multiplicar por $Kp^2/n$ es $\le K\ell^{-1}\sqrt P\,r^{-2/3}$ más la excepción. Para $n_*$ basta (2) y $1/n_*\le C\ell^\rho r^{-2/3}$ con $P\le\sqrt P$. Sumando los radios, incluyendo el caso sin radio admisible y eligiendo $\rho,\alpha$ suficientemente pequeños, resulta para todo $\epsilon'>0$
$$
     \left|\int YW\,d\nu\right|\le C_{\epsilon'}\ell^{-1+\epsilon'}
                \big(r^{-2/3}\sqrt P+r^{-4/3}\big).                \tag{4}
$$

## 3. Sumar las distancias

Para $h\in I$ y $j\le n_0$ la marca insertada en $h+j$ al volver por Mecke queda estrictamente entre $l$ y $g$. Sigue siendo válido el mismo test. Por (4) y [133, §4] se obtiene para el conteo de omisiones $N_I$
$$
 \begin{split}
 &\left|\mathbb E\!\left[Y\{N_I-p h_I-p'(V_I-\lambda h_I)\}\right]\right|\\
 &\qquad\le C_{\epsilon'}\ell^{\epsilon'}q_{h_I}
               (r^{-2/3}\sqrt P+r^{-4/3})
                   +K(\ell^{-1}+p^2s_{h_I}).
 \end{split}                                                       \tag{5}
$$
Los errores de las puntas y del peso libre entre cortes se usaron en primera media. Como $h_I\le\ell$ se tiene $p^2s_{h_I}\le C\ell^{-7/6}$. Por [151, (3)] el cambio de $\kappa_D N_I$ a $\sum_{i\in I}c_i$ cuesta $\le C_{\epsilon'}\ell^{\epsilon'}q_{h_I}/s_r$, con $c_i$ la pérdida individual. Usamos la acotación de $\kappa_D$ de [03].

Hacemos la partición geométrica de [151, §4] con tamaño inicial $\lceil\ell^\omega\rceil$, $0<\omega<\min(c_1/4,\epsilon/4)$. El precio de las dos piezas de borde se acota por $K\ell^{-1+\omega}$ como allí. En cada otra pieza tomamos $r=\lfloor h_I/4\rfloor$, con el exponente inferior ajustado a $\omega/2$. Las sumas de $h_I^{1/3}$ y $h_I^{2/3}$ están dominadas por $C H^{1/3}$ y $C H^{2/3}$, y la de $h_I^{-1/3}$ por una constante. El error de puntas de (5) cuesta $\le K/\ell$ en total. Las duraciones se suman sobre una sola canónica. Por tanto para $Y$,
$$
 \left|\mathbb E\!\left[Y\{D_J-\kappa_D pH-\kappa_D p'(V_J-\lambda H)\}\right]\right|
 \le C_\epsilon\ell^\epsilon q_H
      \left(H^{-2/3}\sqrt P+H^{-1}+s_H^{-1}\right).
$$
Aquí pagamos $C_{\epsilon'}\ell^{\epsilon'}q_H\ell^{-5/6}$ por el cambio de la suma de individuales a $D_J$ según [128, (3)], absorbido por el último término porque $H\le\ell$. Todas las pérdidas se toman suficientemente pequeñas. Aplicando la misma cota con el test uno y multiplicando por $|\mathbb E Y|\le P\le\sqrt P$ se obtiene (1).
