# Revisión independiente de [193] · Prolongación de cadenas con tiempos distintos

**13 de diciembre de 2026. Dictamen favorable.** Revisé [193, §§1–4](193_prolongacion_de_cadenas_con_tiempos_distintos.md) y [el programa de comprobación](verificar_prolongacion.py), con SHA-256 respectivos `7ea8d9608ecea8c2b7c77778acc167b330a307d58615d803120b20ec575e4888` y `c294bfb41d058a54da72dd349b8f6f20e75679f327d6261d7e94632c3d7f601a`. Las dos desigualdades combinatorias y la cota condicional de las bandas son válidas. Dejo una precisión de redacción sobre el alcance de la independencia en §3.

## 1. Identidades que se toman de los tomos

En el [tomo I](manuscrito_eje.md), [69, §2], la sustitución es de la primera entrada **estrictamente** mayor. Las filas crecen débilmente, las columnas estrictamente y cada inserción agrega una sola celda. En consecuencia, al anexar un sufijo crecen débilmente todas las longitudes individuales con ceros de relleno. Esta última propiedad no se justificaría sólo por crecimiento de las sumas de Greene.

En el [tomo II](manuscrito_forma.md), [07, §1, Sumas de Greene y ley de puentes], la prueba de la identidad vale para todo número $j$ de cadenas. Revisé en particular el caso $x\le y<z$ del intercambio $xzy\to zxy$. Si una cadena usa $x,z$ y otra usa $y$, se pueden conservar ambos prefijos y prolongar el primero por $x,y$ y el sufijo de la segunda, y el segundo por $z$ y el sufijo de la primera. El orden y la disjunción en posiciones se preservan, incluso con $x=y$. Si $y$ queda libre, basta cambiar $z$ por $y$. El sentido inverso conserva el reparto porque $z,x$ no se usan juntos. La doble inversión da el otro intercambio. En la lectura de filas desde abajo, $A y B x$ con $A\le x<y\le B$ pasa a $y A x B$ moviendo $x$ a la izquierda a través de $B$ y luego $y$ a través de $A$. Así se realiza cada expulsión de la inserción. Una cadena en la lectura final toma a lo sumo una posición por columna, por la desigualdad vertical estricta. Las primeras $j$ filas alcanzan la suma de los mínimos entre $j$ y las alturas de las columnas. Esto prueba la identidad usada en [193], también con letras repetidas y $j$ mayor que la altura del tableau.

## 2. Topes, etiquetas y prefijos

Se puede restringir el alfabeto original a las letras presentes en $W$. Los topes son segmentos iniciales anidados. Basta introducir para cada etiqueta una letra auxiliar distinta en el corte correspondiente, ordenando los empates. Esto incluye el segmento vacío y el total. Para una letra original, poder preceder a esa letra auxiliar equivale exactamente a respetar el tope.

En orden decreciente de los bloques auxiliares, una cadena débilmente creciente toca a lo sumo uno. Si $k\ge2$ y falta un bloque, toda la familia contiene a lo sumo $(k-2)N+|W|<(k-1)N$ posiciones. Tomando sólo los bloques se alcanza la última cantidad con $k-1$ cadenas, y también con $k$. Un óptimo para cualquiera de esos dos números toca todos los bloques. Eligiendo una cadena que toque cada bloque se obtienen necesariamente $k-1$ cadenas distintas. A cada una se le pueden asignar todas las copias de su bloque, quitando esas copias de las demás sin afectar ninguna letra original. Los bloques son posteriores a todo $W$. Tras borrarlos, las elegidas se etiquetan según los topes correspondientes y en el caso de $k$ cadenas sobra una sin tope. Esto da las cotas superiores exactas para $G_{k-1}(W')$ y $G_k(W')$. Para las inferiores basta anexar los bloques a las cadenas etiquetadas, admitidas las vacías. Por resta y crecimiento fila por fila se obtiene (1). Con $k=1$ no hay bloques y vale igualdad.

Para (2), sea $S_i$ la parte posterior a $u_1$ en la cadena $i$ de un óptimo para los plazos $u_2,\ldots,u_k$. Las partes anteriores pueden sustituirse simultáneamente por **cualquier familia disjunta** en el primer prefijo con los topes adecuados. Para la etiqueta $i$ el tope es el primer símbolo de $S_i$, con tope total si $S_i$ es vacía. Los $S_i$ ya cumplen los plazos individuales y no compiten por ninguna posición del prefijo. Por tanto, con los topes así fijados,
$$
       P_{k-1}(u_2,\ldots,u_k)=\sum_{i=2}^k |S_i|+P,\qquad
       P_k(u_1,\ldots,u_k)\ge\sum_{i=2}^k |S_i|+P^+ .
$$
La igualdad usa optimalidad ante sustituciones de todos los prefijos a la vez. La nueva cadena libre de tope recibe el plazo $u_1$. Esto justifica la primera desigualdad de (2) sin perder ninguna etiqueta. Iterando desde $P_0=0$ queda el índice $k-i+1$ en el prefijo $u_i$, también con plazos nulos o repetidos. La inversión simultánea de palabra y alfabeto preserva por biyección todos los máximos sin restricciones y por diferencia cada $\lambda_j$. Así se cubren entradas variables y final común.

## 3. Tiempos aleatorios y bandas

Interpreto la independencia como independencia **conjunta del vector** de inicio y duraciones respecto de los relojes de toda la banda. Dado ese vector, se ordenan las duraciones por una permutación $\pi$ con desempate fijo. El número $u_i$ de posiciones hasta $T_{\pi(i)}$ en la palabra de la banda sigue siendo aleatorio. Se aplica (2) por realización en esos índices. Para estimar la probabilidad se conserva la ley de Poisson en cada intervalo, sin condicionar por las cuentas ni por los prefijos de mayor duración. Por independencia y ausencia de átomos temporales, casi seguramente no hay marcas en los extremos que se condicionaron. La existencia de las cadenas es un suceso medible por enumeración en la palabra finita.

En [113, (1)] del tomo I, la segunda cola es la de $X_J=\lambda_J+b-J$, con centro $(\sqrt{T}+\sqrt b)^2$ y escala $\sqrt T\,b^{-1/6}$. Aquí $J=k-i+1\le k\le b$ y $T=T_{\pi(i)}\ge b\ell/2\ge b$. La cota es uniforme para todo $u\ge1$ con $J$ fijo. Fuera del fallo da
$$
    \lambda_J>T+2\sqrt{bT}+J-u\sqrt T\,b^{-1/6}.
$$
Es correcto descartar el término $+J$. En particular se usa la cola inferior, que en [113, §5] conserva el exponente $3/2$ también para $u\ge8b^{2/3}$ por restricción a las primeras $J$ letras y la ley de [113, (3)]. La unión en las $k$ longitudes cuesta a lo sumo $C_k\exp(-c_k u^{3/2})$, sin independencia de los prefijos.

La diferencia entre la tangente en $b\ell$ y la función $T+2\sqrt{bT}$, ambas evaluadas en $T=b\ell+d$, es exactamente
$$
      \frac{(\sqrt T-\sqrt{b\ell})^2}{\sqrt\ell}
      \le \frac{d^2}{b\ell^{3/2}}
      \le \frac{4 A^2 e^2\sqrt\ell\,n^{4/3}}{b}
      \le C_A\sqrt e\,s_n .
$$
Además $\sqrt T\,b^{-1/6}\le\sqrt{2\ell}\, b^{1/3}\le C\sqrt e\,s_n$. Se usan las dos constantes de comparabilidad de $b$ con $ne^{3/2}$, y $u\ge1$ permite absorber el costo determinista. Así sale (3) con el signo y la pendiente indicados.

Al volver a las etiquetas originales se puede permutar de modo distinto en cada banda exterior. La extensión supone bandas ordenadas en filas y la coincidencia del extremo temporal prescrito con el corte de la cadena central de esa etiqueta. La disjunción exigida es en marcas y las cadenas son libres. Con los datos de elección centrales independientes de los relojes exteriores, cada banda tiene su ley inicial condicionalmente a esos datos. Se unen los dos fallos. Para este paso alcanza con que cada banda por separado conserve esa ley condicional, sin producto de probabilidades entre ellas.

**Precisión de alcance.** Leer el «se necesita independencia» final de [193, §3] como hipótesis suficiente para aplicar este argumento condicional. Para condicionar por toda la información de la selección debe justificarse que se preserva la ley requerida. Si sólo se condiciona por el vector de tiempos, basta la independencia de ese vector. La independencia marginal de cada tiempo por separado no garantiza tal propiedad conjunta. La prueba no da una estimación simultánea para tiempos escogidos inspeccionando la propia banda.

## 4. Verificación finita independiente

Ejecuté el programa con Python 3 sin escribir archivos auxiliares. Dio 1093 palabras, 38 255 configuraciones de topes y 302 968 configuraciones de plazos. La inserción usa la primera posición estrictamente mayor. En la recursión hacia atrás, tomar $x$ en la posición $p$ deja a esa cadena con plazo $p-1$ y tope $x$. Es lícito ordenar los pares completos de restricciones porque el máximo restante es invariante por permutación simultánea de etiquetas y restricciones. En la prueba de topes basta ordenar los topes porque el prefijo restante es común.

Rehice las cuentas en memoria enumerando todas las máscaras de posiciones que dan una subsucesión creciente débil. Para cada etiqueta conservé las que cumplían su tope y su plazo e iteré uniones de máscaras disjuntas en el orden original de las etiquetas. El máximo de las cardinalidades verifica independientemente los dos valores de cada diferencia de topes y los valores de base y total en cada prueba de plazos. Para estos últimos observé los resultados internos del programa en una copia instrumentada sólo en memoria. Las diferencias de máximos sin restricciones verificaron también las longitudes RSK y su conservación bajo doble inversión.

Por último formé literalmente $W'$ con $N=|W|+1$, letras originales $(x,0)$ y nuevas $(a_i,i)$ en orden lexicográfico con $i$ desde uno. Las 76 510 identidades de sumas en $W'$ coincidieron con las predicciones de los máximos calculados por máscaras. Hubo 22 688 casos estrictos de (1) y 74 360 casos con desigualdad estricta entre los extremos de (2). No detecté discrepancias. Estos ensayos son controles finitos separados de la prueba para tamaños arbitrarios.
