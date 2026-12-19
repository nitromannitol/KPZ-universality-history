# Bandas a la distancia de las dos omisiones

**15 de diciembre de 2026. Objetivo A.** En la rama de distancias cortas de [344] la altura $r$ se elige para dominar el error de liberar las exigencias exteriores. En esa nota se subdividían directamente las ventanas temporales de ancho $w_r$ hasta la escala de una fila. Usando los extremos móviles de [341] dentro de dos bandas privadas, el costo total de esa rama en una esquina baja de $r^{10/3}$ a $r^2$.

## 1. Resultado

Tomamos las condiciones de [344, §1]. Las $M=\lceil\ell^{120}\rceil$ filas son ordinarias de Poisson de tasa uno, la duración es $M\lambda$ con $\lambda\asymp\ell$. En el intervalo determinista de $H$ filas con márgenes $\ge M/5$, para $i<j$, $h=j-i$, la condición previa $S$ consta de dos intervalos deterministas, posiblemente vacíos, estrictamente a izquierda de $i$ y a derecha de $j$. Se usa la anulación conjunta de [117]. Sean
$$
  0<\rho<1,\quad r=\lceil\ell^\rho\rceil,\quad
     H\le\ell^{2+2\rho/3-\eta},\quad \eta>0,\qquad
               s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2 .
$$
Para todo $\gamma>0,\epsilon>0$ fijos se tiene
$$
   \mathbb E|\delta(i,j\mid S)|
          \le C_\epsilon\ell^{-2+\epsilon}
       \begin{cases}
         (r/\min(h,r))^{4/3}, &h< r\ell^\gamma,\\
         1/s_h, &h\ge r\ell^\gamma .
       \end{cases}                                                   \tag{1}
$$
Las constantes admiten dependencia de los márgenes y exponentes fijos. La esquina $C_l$ de [129, (3)] satisface por tanto
$$
    \boxed{\displaystyle
     \mathbb E|C_l|\le C_\epsilon\ell^\epsilon
               \{\ell^{-2+2\gamma}r^2+\ell^{-5/2}l^{5/3}\}.}         \tag{2}
$$

El segundo caso de (1) es [344, (1)]. Para el primero, a distancias $h<\ell^\kappa$ con $\kappa>0$ arbitrariamente pequeño y $\kappa<\rho$, se usa la primera cota de [344, (1)] con pérdida $\epsilon/2$ y se paga $h^{4/3}\le\ell^{4\kappa/3}$. Elijamos $4\kappa/3<\epsilon/2$. En el resto tomamos
$$
          n=\lfloor \min(h,r)/4\rfloor,\qquad
                 n\ge\ell^{\kappa/2}
$$
para $\ell$ grande. Fijamos sendas bandas disjuntas de $n$ filas, una centrada en $i$ y la otra en $j$, con el redondeo inferior de las semilongitudes. Las dos filas centrales tienen una proporción fija de filas a ambos lados en sus bandas.

## 2. Presupuestos para las bandas menores

Tomamos $\xi>0$ suficientemente pequeño según $\epsilon,\eta$, como en [344, §2]. Usamos $K$ para factores polilogarítmicos y la regularidad conjunta con fallos arbitrariamente pequeños en potencias. Si la diferencia mixta no se anula, en los dos óptimos de [344, §2] se tienen las dos omisiones, admitiendo que puedan darse en un solo óptimo. Se conservan en las cadenas liberadas a ambos lados del tramo de $i-3r$ a $j+3r$. En éstas el déficit en el libre de toda la raíz es $\le b_*$, con $b_*/s_r\le\ell^{-\xi'}$ para cierto $\xi'>0$ por [344, (4)]. La diferencia mixta está acotada por $K$ en valor absoluto.

Cada banda de $n$ filas está contenida en una banda determinista de $r$ filas de ese tramo. Por [344, §2] la duración en esta última es $r\lambda_r$ con $|\lambda_r-\lambda|\le K w_r/r$ y el déficit local respecto del libre entre los extremos verdaderos es $\le\ell^{2\xi}$. Las mismas conclusiones valen para las dos cadenas y en ambas bandas mayores, aunque se solapen. Por sustitución libre en la subbanda el déficit entre sus propios extremos es $\le\ell^{2\xi}$. Además, por [08, (2)] en la banda mayor la duración de las $n$ filas es
$$
                     n\lambda_r+O(Kw_n)=n\lambda+O(K' w_n).         \tag{3}
$$
En efecto $\ell^{2\xi}\ll s_n$ con margen de potencia y $n w_r/r\le w_n$. Aquí interviene el presupuesto local de los óptimos con exigencias. El presupuesto $b_*$ por sí solo podría superar $s_n$.

## 3. Separación de la lista y las pruebas

Sustituimos las dos bandas menores completas por copias independientes, conservando todo el exterior. En la caja nueva se pueden conservar a la vez los cuatro cortes de cada cadena liberada, con déficit libre $\le b_*+K_1 s_n$ respecto del libre nuevo, para un polilogaritmo determinista prefijado $K_1$, salvo fallo arbitrario en la ley conjunta. En efecto se trasladan los cortes de las dos cadenas reoptimizando libremente el interior de las bandas nuevas. También se traslada de regreso la canónica de la caja nueva, usando sus propios cortes y los libres en las bandas antiguas. Para las primeras cadenas vale (3) y para la nueva canónica la misma estimación de duración sale directamente de [08, (2)]. Los libres correspondientes a un mismo par de cortes difieren en $\le K s_n$ por las cotas simultáneas de [08, §§1–2] centradas a la duración efectiva, con ambos lados de los cortes. Los tramos exteriores mantienen sus premios. Es el argumento de [344, §4] aplicado a dos bandas de altura $n$. Sólo los cortes se necesitan en la copia.

En la caja nueva se listan las celdas que contienen cortes de entrada a cada banda a déficit libre $\le b_*+K_1 s_n$. Usamos longitud $w_r\ell^\delta$ con $\delta>0$ arbitrariamente pequeño, fija antes de elegir las potencias de fallo. La razón del presupuesto a la raíz de esa longitud es $\le C K_1\ell^{-\delta/2}$ con $K_1\ge1$, y el ancho es menor que $w_M$. Por [119, (3)] bastan $\ell^\delta$ celdas por entrada salvo fallo arbitrario. Las subdividimos en intervalos de longitud a lo sumo $w_n$ y por (3) añadimos por cada uno a lo sumo $K$ intervalos de salida del mismo ancho. Se pueden usar las celdas de una rejilla de paso $w_n$ tocadas por las subdivisiones o por su traslado en $n\lambda$ ampliado en $K w_n$. En los extremos del horizonte se intersectan con él y se admiten los dos lados de los cortes. Las diferencias de centros en los pares resultantes son $n\lambda+O(K w_n)$. Truncamos cada lista de pares a
$$
                       C K\ell^{2\delta} (r/n)^{2/3}.             \tag{4}
$$
En los controles se conserva en cada banda el par correspondiente al testigo que omitió su fila central. No se necesita que los dos testigos coincidan.

Condicionamos sólo en la caja nueva. En las dos bandas antiguas exigimos, para algún par de cada lista, la existencia de una cadena que omite la fila central y tiene déficit $\le\ell^{2\xi}$ respecto del libre entre sus dos extremos en ese par. La necesidad de estos eventos en la regularidad se dedujo en §2. Las bandas antiguas mantienen sus leyes independientes sin condicionar en esa regularidad. Para cada elección de un par en cada lista el producto de los dos precios de [341, (2)] es
$$
                \le C_\alpha\ell^{-2+2\alpha+16\xi}
$$
para todo $\alpha>0$, pues $\ell^{2\xi}\le\ell^{1/4}$. Por (4) el costo total lleva como factores adicionales a lo sumo $C K^2\ell^{4\delta}(r/n)^{4/3}$. Integrando, usando el tope de la diferencia mixta y pagando las excepciones por momentos del total de marcas queda (1) al tomar $2\alpha+16\xi+4\delta<\epsilon$ y absorber los polilogaritmos.

Para (2) aplicamos [117, (2)] en el orden de [129, §2] que deja las exigencias a los dos lados exteriores. Hay a lo sumo $h$ parejas por distancia. Hasta $r$ la suma del factor de (1) con esa multiplicidad es
$$
                   r^{4/3}\sum_{h\le r} h^{-1/3}\le C r^2 .
$$
Desde ahí a $r\ell^\gamma$ basta $\le C r^2\ell^{2\gamma}$ y para las distancias restantes se suma $h/s_h$ hasta $2l$. Esto da (2). $\square$
