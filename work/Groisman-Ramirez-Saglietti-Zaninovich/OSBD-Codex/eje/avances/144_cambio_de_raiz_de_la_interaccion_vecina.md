# Cambiar la altura de la caja para dos vecinas

**13 de diciembre de 2026.** Localizamos el funcional con signo en los cortes de la canónica y después usamos la transferencia de [12]. Al comparar las dos diferencias mixtas se paga la rareza de las dos omisiones aun si la discrepancia procede sólo de uno de los cuatro máximos. Nos basta remuestrear una banda sin amplificar la casi igualdad de los pesos.

## 1. Enunciado

Tomamos la ley de [141, §1] en dos raíces deterministas, con el mismo $\lambda\asymp\ell$, de alturas $M,M'$ y márgenes de proporción fija a ambos lados de las respectivas parejas de filas consecutivas $i,i+1$ e $i',i'+1$. Escribimos $Z_i=\delta(i,i+1\mid\varnothing)$ en cada caja con la convención conjunta de [117, §2]. Sea $r$ entero con
$$
  r\ge\ell^{1+c},\qquad r\ell^{c'}\le M\wedge M',
  \qquad M\vee M'\le\ell^P
$$
para $c,c',P>0$ fijos. Para todo $\epsilon>0$, uniformemente,
$$
 \left|\mathbb E_M Z_i-\mathbb E_{M'} Z_{i'}\right|
     \le C_\epsilon\ell^{-2+\epsilon}
       \left(r^{-1/3}+\left(\frac r{M\wedge M'}\right)^{1/3}\right).
                                                                 \tag{1}
$$
En particular, eligiendo $r=\lceil\ell^{9/8}\rceil$, para cualquier $M'\ge M=\lceil\ell^{1.54}\rceil$ en ese rango y cualquier pareja interior determinista en ella, se tiene
$$
      J_M(U)=\mathbb E_{M'} Z_{i'}+
                         O_\epsilon(\ell^{-2-83/600+\epsilon}).    \tag{2}
$$
En (2) se usa $U$ como en [142, (3)]. La altura $M'$ se puede tomar de cualquier grado fijo suficientemente grande. No se requiere un acoplamiento de las dos raíces.

## 2. Restricción al entorno de una pareja

Tomemos una banda $B$ de $9r$ filas con la primera fila de la pareja en la posición $\lfloor9r/2\rfloor$ de $B$. A la izquierda y derecha de la pareja reservamos los bloques de filas
$$
         I_-=[i-2r,i-r],\qquad I_+=[i+1+r,i+1+2r].
$$
Sea $\pi$ la canónica inferior libre de la raíz. Como anclas tomamos su primera marca en $I_-$ y su última en $I_+$. Entre ellas, sin alterar las dos marcas, se maximiza libremente y con cada una de las tres exigencias de [117, (1)]. Se puede usar la fila de cada ancla otra vez, en tiempos estrictamente interiores. Las dos marcas se cuentan una sola vez o se excluyen de los cuatro pesos a la vez. Escribimos $\widehat Z_i$ para la combinación mixta de estos máximos. Se pone cero si falta un ancla, si no es posible visitar las dos filas entre ellas o si los datos no permiten la operación. Se trunca el resultado a $[-\ell,\ell]$. Esta regla se usa también entre los cortes de la canónica de $B$ para toda duración positiva.

Trabajaremos con pérdidas polilogarítmicas $K$ y excepción $O_A(\ell^{-A})$ para $A$ arbitrario. El precio de esta excepción se paga en la ley original por el segundo momento del total de marcas y el tope del puntaje. Incluimos en la excepción la inviabilidad de las visitas completas en la raíz por Chernoff para la suma de tiempos de espera de las primeras marcas sucesivas. Por [08, (2)] se encuentran las anclas, ya que de faltar alguna se podría atravesar el bloque en tiempo cero. El libre entre ellas es el segmento de $\pi$ por sustitución. En una banda central de altura comparable con $n_0=\lceil\log^{12}(2+M^2\lambda)\rceil$ alrededor de la pareja, la duración de $\pi$ es comparable con $n_0\lambda$. La reparación de [127, §2] allí permite imponer las dos visitas a costo $\le K$ manteniendo las anclas. Los segmentos de óptimos locales, completados con $\pi$, son así cadenas de la raíz de déficit $\le K$, con las visitas que se requirieron. También los óptimos globales tienen déficit $\le K$. El tope es inactivo. Estas afirmaciones de regularidad se usan antes de retirar las excepciones.

Si $\widehat Z_i\ne Z_i$, para al menos una exigencia no se realiza el valor global con las dos anclas y el exterior prescrito. Para esa exigencia cualquier óptimo global es disjunto en marcas de $\pi$ en uno de los bloques
$$
     I'_-=[i-\lfloor3r/4\rfloor,i-\lceil r/2\rceil],
   \qquad I'_+=[i+1+\lceil r/2\rceil,i+1+\lfloor3r/4\rfloor].
$$
En efecto, de tocar a $\pi$ en los dos bloques, se puede tomar el segmento de ese óptimo entre encuentros y usar $\pi$ antes y después. Las partes que se reemplazan no contienen requisitos y se conserva la optimalidad. Se realizaría el valor con las anclas y con el exterior prescrito.

Además una de $Z_i,\widehat Z_i$ es no nula. En el problema correspondiente, [117, §1] da dos omisiones, una de cada fila, por testigos quizá coincidentes. En el caso local se completan con $\pi$. Tenemos pues dos omisiones de déficit global $\le K$ y una disjunción del mismo presupuesto en una de dos franjas deterministas. Los testigos de ambas condiciones pueden ser distintos.

## 3. Pagar ambas condiciones

Usamos [127, §3, (2)] con la banda común de $12n_0$ filas de [01, §2], que denotamos $B_0$. Está separada de $I'_\pm$. El déficit local es también $\le K$ por sustitución libre. Dado el exterior $\mathcal E$ de $B_0$, el ensayo necesario $\mathcal B$ para las omisiones tiene precio condicional $\le K\ell^{-2}Z_1 Z_2$ con las listas de esa prueba. Admitimos reemplazar el producto por $(Z_1+Z_2)^2$. Las listas las determina $\mathcal E$, con momentos polilogarítmicos de cada orden. Se exige sólo el ensayo, después de haber descartado la irregularidad en la ley original. El argumento de [01, §2] permite testigos arbitrarios del presupuesto anterior, cualquiera sea la posición de las anclas.

Se vuelve a muestrear $B_0$ de modo independiente. Por [01, §4] las dos cadenas disjuntas se pueden reoptimizar allí con los mismos tiempos de los cortes de $B_0$ y quedan a déficit $\le KD$ del libre nuevo, $D=\sqrt\lambda$. En detalle, las duraciones en $B_0$ de las testigos y de la nueva canónica son $\le Cn_0\lambda$ por [08, (2)]. Los dos libres internos en cualquier intervalo de esas longitudes difieren de su duración en $\le KD$ por Chernoff por filas. Esto da las dos comparaciones necesarias y conserva la disjunción fuera de $B_0$. Las excepciones son arbitrarias en la ley conjunta. Denotando por $\widetilde{\mathcal E}_{I'}(KD)$ la disjunción en [119, (2)] para la caja nueva, basta acotar
$$
 \Pr(\mathcal B\cap\widetilde{\mathcal E}_{I'}(KD))
  \le K\ell^{-2+2\theta}\Pr(\widetilde{\mathcal E}_{I'}(KD))
                  +O_A(\ell^{-A})
  \le K'\ell^{-2+2\theta}r^{-1/3}+O_A(\ell^{-A}) .
$$
Para la primera desigualdad se truncan las listas en $\ell^\theta$, $\theta>0$ arbitrario, y se usa independencia condicional a $\mathcal E$. La segunda es [119, (2)] con test uno, pues $KD/s_r$ baja como una potencia. Con $|\widehat Z_i|+|Z_i|\le K$ en la regularidad obtenemos
$$
      \mathbb E_M|\widehat Z_i-Z_i|
                      \le C_\epsilon \ell^{-2+\epsilon}r^{-1/3}.    \tag{3}
$$

## 4. Comparar el puntaje en las dos raíces

La regla entre anclas es boreliana por inspección de palabras finitas, invariante por traslación temporal y no usa $\lambda$ para su definición. Por herencia la canónica entre los cortes de $B$ recoge las mismas marcas que la de la raíz. En particular, el puntaje de [12, §1] asociado a la regla es $\widehat Z_i$. Para su (G) tomamos $g=\ell^{-2}$. En las dos celdas de ancho $\le w_r$ se aplica (TRm) de [02, §2] en la versión integrada del tomo II. El soporte de lectura es el intervalo de filas de $I_-$ a $I_+$, incluidos ambos. Coincidir allí en las marcas de la canónica preserva las anclas y el puntaje, fijados los relojes, incluso si falta alguna. La regla sigue siendo la misma en los recortes. El supremo se detecta por listas finitas de marcas y lados de cortes. En los recortes se conserva la posición de la pareja en las etiquetas originales de $B$. En cada vértice requerido por (TRm) quedan márgenes proporcionales y altura comparable con $r$. El argumento de (3) vale sin cambio a esas alturas, pues sólo exige $r\ge\ell^{1+c}$ y que los bloques del soporte sean interiores. Por [127, (1)] para las dos filas en el vértice y por (3), la media del módulo es $\le C_\epsilon\ell^{-2+\epsilon}$. Esto prueba (G).

En [12, (2)] usamos el test constante y un retardo que es una proporción fija suficientemente pequeña de la respectiva altura. Las dos medias auxiliares coinciden tomando el mismo horizonte polinómico. La diferencia de medias de $\widehat Z$ queda acotada por $C_\epsilon\ell^{-2+\epsilon}s_r/s_{M\wedge M'}$. Aplicar (3) concluye (1). En [142] hay $R-1$ términos con divisor $R$. Se absorbe $R^{-1}\mathbb E_{M'}|Z_{i'}|$ por [127, (1)], y $(1.54-9/8)/3=83/600$ da (2).
