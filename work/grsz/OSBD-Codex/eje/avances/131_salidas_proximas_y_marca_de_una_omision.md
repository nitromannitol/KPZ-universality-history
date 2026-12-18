# Salidas próximas y marca de una omisión

**13 de diciembre de 2026.** Usamos [130, (1)]. La primera aplicación tolera desplazar la fila de salida. La segunda incluye el costo de que una fila determinada sea omitida.

## 1. Dos salidas a distancia temporal pequeña

En la ley de [130, §1] cambiamos la definición de $\mathcal P$: permitimos dos cortes de salida en $f$ a distancia temporal $\le Kd^2$, incluso con lados diferentes de una marca. Las cadenas siguen teniendo déficit $\le Kd$ cada una en la raíz y son disjuntas en la banda de $m$ filas inmediatamente anterior a $f$. Sea $\mathcal P'$ esta existencia. Se tiene
$$
                    \Pr(\mathcal P')\le K(d/s_m)^4 .             \tag{1}
$$

En efecto usemos el sistema con dos copias del perfil $C_{f-m}$ de [124, §3] antes de las últimas $m$ filas de la cara, y denotemos por $G_f$ su brecha. Las dos cadenas hasta sus cortes de salida $y\le y'$ se llevan a dos cadenas disjuntas del sistema duplicado, usando una copia cada una y sin perder peso. Si $L$ es el libre de la raíz, $C=C_f$ y $F$ el sufijo, se tiene
$$
   C(y)+F(y),\ C(y')+F(y')\ \ge L-Kd .
$$
Además los déficits de los dos prefijos respecto de $C(y)$ y $C(y')$ son cada uno $\le Kd$. Por la identidad de dos salidas de [08, §3], válida para la palabra determinista del sistema duplicado,
$$
                       \min_{[y,y']}G_f\le Kd .
$$
Aquí se suprimen los cortes interiores a un par de copias simultáneas a precio de una unidad en la brecha. En efecto una letra aumenta a lo sumo una de las longitudes en una unidad y los extremos iniciales y finales son cortes de la palabra física. Se puede tomar un corte entre instantes completos en el intervalo. Para tal corte $u$ se tiene $C(u)+F(u)\ge L-K'd$ por [07, (MC3)] en ambas caras, con las pendientes opuestas. Los extremos están en el corredor requerido por [08, (2)] y la distancia es $\le Kd^2$. Las dos cadenas del argumento de Greene en [120, §3], terminadas en $u$ y prolongadas con un mismo sufijo libre, tienen déficit $\le K''d$ cada una y quedan disjuntas en las $m$ filas. Salvo la excepción de regularidad podemos aplicar [130, (1)]. Esto prueba (1) de aquí, también cuando los dos cortes tienen la misma coordenada temporal.

## 2. Variación de la frontera entre filas

Trabajamos ahora con $\ell^{1+c}\le M\le\ell^P$, $c>0$, y una frontera $h$ que tiene al menos $c_0 M$ filas a ambos lados. Las letras $D=\sqrt\lambda$, $K$ permiten los factores de comparabilidad y polilogaritmos anteriores. Tomemos $r\ge\ell^{c_1}$, $r\le c_0M/4$, $c_1>0$ fijo. Para
$$
      1\le n\le r^{2/3}\ell^{-\rho},\qquad d=D\sqrt n
$$
con $\rho>0$ fijo, sea $\mathcal A_{h,n,r}$ el suceso siguiente. Existe una frontera $i$ con $|i-h|\le 2n+2$ y dos cadenas de déficit $\le Kd$ cada una con el mismo corte en $i$, disjuntas en las $r$ filas inmediatamente anteriores a $i$ o en las $r$ posteriores. Se admiten redondeos de $n,r$ a enteros. Entonces
$$
                      \Pr(\mathcal A_{h,n,r})
                             \le K n^2 r^{-4/3} .                 \tag{2}
$$
Las constantes de $K$ pueden depender de todos los márgenes de potencia.

Para la disjunción anterior tomemos la frontera fija $h_-=h-\lceil 4n\rceil-4$. Las cadenas siguen disjuntas en $\lfloor r/2\rfloor$ filas anteriores a ella. Su duración desde $h_-$ hasta $i$ es $\le K n\lambda$: basta ampliar el tramo a $l=\lceil 10n\log^{C}(2+\ell)\rceil$ filas, donde $C$ se elige grande según el polilogaritmo del déficit. Para ese tamaño en [08, (2)] se tiene
$$
         l^{-1/3}\sqrt{\Lambda+Kd/s_l}
            \le l^{-1/3}\sqrt\Lambda
                       +K'\frac{n^{1/4}}{\sqrt l}=o(1).
$$
Se garantiza también $l\gtrsim\Lambda^{12}$ y $l=o(r)$. Los dos cortes en $h_-$ distan a lo sumo $K n\lambda=K d^2$ por la coincidencia en $i$. Se aplica (1) a esa frontera con $\lfloor r/2\rfloor$ filas, ya que $d/s_r\lesssim\ell^{-\rho/2}$. Para las disjunciones posteriores se invierten filas y tiempos usando $h_+=h+\lceil 4n\rceil+4$. Se obtiene (2) sin pagar por el número de posiciones de $i$.

## 3. Una fila omitida cerca de la frontera

Si $n$ es polilogarítmico y $j$ es una fila determinista a distancia polilogarítmica de $h$, para la omisión $O_j$ por la canónica inferior se cumple
$$
                 \Pr(O_j\cap\mathcal A_{h,n,r})
                   \le C_\epsilon\ell^\epsilon\ell^{-1} r^{-4/3}.
                                                                    \tag{3}
$$
En esta cota $K$ y las distancias polilogarítmicas se fijan antes de tomar la pérdida $\epsilon$. La orientación de la canónica se mantiene. Se prueba en la ley original antes de seleccionar ningún cruce.

Sea $B$ la banda de $2n_0+1$ filas con centro en $j$, donde $n_0=\lceil\Lambda^{12}\rceil$ como en [01]. Fijado su exterior, la prueba para una sola omisión de [01, §2 y §5], precisada en [la auditoría del ahorro, §2](auditoria_coeficiente_ahorro.md), da un ensayo $\mathcal T$ que, fuera de la excepción arbitraria, es necesario para $O_j$ y satisface
$$
              \Pr(\mathcal T\mid\text{exterior})\le K Z/\ell ,
                  \qquad \mathbb E Z^p\le K_p\quad(p\ge1).
$$
Recordemos que $Z$ cuenta las celdas de la lista de entrada obtenida borrando las filas de $B$ y usando su tangente con las restricciones de duración. La llegada del salto de la canónica que cruza $j$ cae en una de $Z$ ventanas de longitud $K\lambda$. Cabe reiniciar a ambos lados al menos dos gradientes en cada lectura con tolerancia constante. La cuenta de Mecke de [01, §2] para una llegada cuesta $\le K\ell^{-2}$ por unidad de tiempo, también si el salto abarca más filas. Basta la unión en estas ventanas y en las posibilidades logarítmicas de filas. Se usa sólo el acierto de la regularidad en la ley original para deducir la necesidad.

Reemplacemos los relojes de $B$ por una copia independiente. En la ley conjunta y salvo fallo arbitrario, $\mathcal A_{h,n,r}$ implica en la nueva caja el suceso de (1) en una de dos fronteras fijas $h\pm L_0$ con $\lfloor r/2\rfloor$ filas y con tolerancias $K'D$ y $K'D^2$, respectivamente para los pesos y la distancia de los cortes. Aquí $L_0$ se elige polilogarítmico, mayor que la distancia de cualquier fila de $B$ y de cualquier $i$ ensayado a $h$, más dos. Para verificar la implicación se conserva la frontera anterior si hay disjunción anterior y la posterior en el otro caso. En esa frontera ya antes del cambio los cortes están próximos por la duración de §2, ampliando el tramo por un factor polilogarítmico según $L_0$. Se conservan los cortes y las marcas exteriores de los dos testigos al reoptimizar en $B$, por lo que continúa la disjunción en las filas indicadas. La duración de sus tramos en $B$ y la de la nueva canónica allí son $\le K\lambda$ por el mismo argumento de ampliación. Todos los libres de $B$ entre tales tiempos $v$ están en $v\pm KD$ en las dos realizaciones, por concentración de cuentas de las $2n_0+1$ filas y suma a lo largo de cualquier partición, como en [01, §§2 y 4]. Al pasar también la nueva canónica al ambiente antiguo se obtiene el cambio de óptimo $\le K D$. El déficit de los dos testigos en la copia es por tanto $\le K'D$. Las fronteras utilizadas son exteriores a la banda cambiada incluso si $i$ pertenecía a ella.

Llamemos $\mathcal T'$ a la unión de los dos sucesos nuevos. Por (1), $\Pr(\mathcal T')\le K r^{-4/3}$. Truncando $Z$ a $\ell^{\epsilon/2}$ por momentos y retirando las condiciones de regularidad, se usa independencia condicional entre $\mathcal T$ y $\mathcal T'$ dado el exterior. Así se obtiene
$$
 \Pr(O_j\cap\mathcal A_{h,n,r})
      \le K\ell^{-1+\epsilon/2}\Pr(\mathcal T')+O_A(\ell^{-A}),
$$
que prueba (3). No se afirmó la conservación del salto original de la canónica después del cambio.
