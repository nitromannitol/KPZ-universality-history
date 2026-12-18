# Amplificar con las visitas exteriores fijas

**14 de diciembre de 2026. Objetivo A.** La esquina de [129, (3)] usa diferencias mixtas para conjuntos deterministas. En la amplificación de [127, §3] podemos medir el casi empate con todas las exigencias anteriores, aunque la lista de la imagen siga usando el libre. Así evitamos pagar la fluctuación del costo de esas exigencias.

## 1. Resultado

Tomamos [138, §2] en la raíz determinista de $M$ filas independientes de Poisson de tasa uno y tiempo $M\lambda$, $\lambda\asymp\ell$, $\ell^{1+c}\le M\le\ell^P$. En un intervalo determinista $U$ de $H\le\ell^{2-\zeta}$ filas con márgenes de proporción fija, fijamos $i<j$ y dos intervalos $S_-\subset U\cap(-\infty,i)$, $S_+\subset U\cap(j,\infty)$, permitiendo vacíos. Sea $S=S_-\cup S_+$. Para $h=j-i\ge\ell^\gamma$ con $\gamma>0$ fijo, $s_h=\sqrt\ell h^{1/3}$, se tiene para todo $\epsilon>0$
$$
             \mathbb E|\delta(i,j\mid S)|
                     \le C_{\epsilon,\gamma}\ell^{-2+\epsilon}/s_h .
                                                                    \tag{1}
$$
Se mantienen los signos y la convención de inviabilidad de [117]. La constante admite dependencia de los márgenes y parámetros fijos del enunciado. No se coloca un máximo en $S$ dentro de la esperanza. En particular la suma de la esquina de ancho $l$ de [129, (3)] cuesta como máximo, para todo $\iota>0$ fijo,
$$
           C_{\epsilon,\iota}\ell^\epsilon
                       (\ell^{-2+2\iota}+\ell^{-5/2} l^{5/3}) .    \tag{2}
$$

## 2. Dos usos distintos de las cadenas

Escribimos $D=\sqrt\lambda$, $\Lambda=\log(2+M^2\lambda)$, $m_0=\lceil\Lambda^{12}\rceil$ y $K$ para polilogaritmos, que admiten cambiar de línea a línea. En los argumentos con $T_f$ usamos el umbral $a w_h/\Lambda^3$ de [127, §2], donde $a>0$ fijo se puede reducir y $w_h=s_h^2$. En la regularidad simultánea de [138, §2] y [127, §§2–3], si $\delta(i,j\mid S)\ne0$, elegimos los dos óptimos del lado estrictamente mayor de [117, §1]. Ambos satisfacen $S$ y ambos tienen peso entre $L_S-K$ y $L_S$. En efecto añadir cada una de las dos filas cuesta a lo sumo $K$ por reparación en su banda privada. Los óptimos son disjuntos en las filas intermedias y entre ellos proporcionan las dos omisiones.

Conservamos **dos versiones**.

1. Los óptimos originales mantienen las exigencias, el casi empate a precio $K$ y sus cortes. No pedimos que tengan déficit libre menor que $D$.
2. Reoptimizamos libremente el exterior de la envolvente de las bandas privadas como en [138, §2]. Se conservan las omisiones, los tramos interiores y sus cortes, con déficit global libre a lo sumo $b_*=\lceil\ell^{2\xi}(1+\sqrt{H/\ell})\rceil=o(D)$ para $0<\xi<\zeta/8$ pequeño. Los déficits locales en las bandas privadas son $\le K$, por la reparación allí y la optimalidad anterior a esta reoptimización.

La separación de [127, §2] se aplica a la segunda versión a déficit $b_*$. Para algún $f$ de una malla determinista de $O(K)$ fronteras en el tercio central las dos entradas están a distancia al menos $a w_h/\Lambda^3$. La banda $V$ de $m_0$ filas inmediatamente posterior a $f$ y las dos bandas de omisión son disjuntas. Los cortes en $f$ y las duraciones en $V$ coinciden con los de la primera versión. En particular valen para ella las duraciones en $[m_0\lambda/2,2m_0\lambda]$ usadas a continuación, sin aplicar [08, (2)] localmente con el déficit total de los óptimos originales.

## 3. Amplificación de un máximo con requisitos

Fijemos $f$. Partimos el tiempo como en [01, §3] en celdas $I=[z,z+m_0\lambda)$ y usamos $J_I=[z-m_0\lambda,z+4m_0\lambda]$. Las celdas relevantes y sus ampliaciones están dentro de la duración por los márgenes de la frontera y el corredor de la segunda versión. Para una de ellas hay una primera cadena que entra en $V$ en $I$ y la otra cruza $V$ enteramente fuera de $J_I$, puesto que $w_h/\Lambda^3\gg m_0\lambda$.

Dado el exterior de $V\times J_I$, representamos sus puntos por un prefijo de longitud $n$ de una lista infinita independiente de puntos uniformes, con $n$ independiente de ley Poisson de media $\mu=5m_0^2\lambda$. Sea $P_n$ el máximo de las cadenas que **satisfacen $S$**, entran en $I$ y tienen en $V$ duración en el intervalo indicado. Sea $P_*$ el máximo de las cadenas que **satisfacen $S$** y cruzan $V$ enteramente fuera de $J_I$. Éste no depende de $n$. Los dos máximos en el evento considerado son finitos. Por la primera versión de las cadenas es necesario
$$
                         |P_n-P_*|\le K.                           \tag{3}
$$
Se elige el polilogaritmo determinista suficientemente grande para cubrir las dos reparaciones. El conjunto $S$ se fijó antes de generar la lista y no cambia de un índice al siguiente.

Restringimos $n$ a $|n-\mu|\le K_1\Lambda\sqrt\mu$, con error de potencia arbitraria. Para cada índice de ese rango con $P_n$ finito fijamos un óptimo y sus cortes por una regla medible en el exterior y el prefijo. En $V$ podemos mantener una fila activa en cada tiempo entre los cortes de entrada y salida. Cada punto adicional cae en su fila activa con probabilidad condicional al menos $1/(10m_0)$ y se pueden cobrar simultáneamente todos los aciertos. Esto no mueve los cortes exteriores ni pierde exigencias de $S$. Para $l_0=\lceil m_0^3 K\rceil$, por Chernoff y unión sobre el rango de índices,
$$
                   P_{n+l_0}>P_n+2K
$$
en todos esos casos, salvo excepción de potencia arbitraria. Los $P_n$ son no decrecientes, incluyendo el valor de inviabilidad $-\infty$. Entonces hay a lo sumo $l_0$ índices regulares que satisfacen (3) con máximos finitos.

Para cada uno que cumple las condiciones originales usamos todas las imágenes $n+d$, $1\le d\le\lfloor D\rfloor$. El cociente de probabilidades de Poisson de $n+d$ y $n$ está acotado inferiormente por una constante por $D\Lambda/\sqrt\mu=o(1)$. La multiplicidad inversa por índice imagen es $\le l_0$. Para las condiciones necesarias en la imagen se usa ahora sólo la **segunda** versión. El libre aumenta a lo sumo en $d$ porque al quitar los puntos nuevos de una cadena libre sigue siendo libre. Las dos cadenas anteriores con sus mismos cortes conservan déficit $\le b_*+d\le2D$. Por tanto en la imagen se cumple $T_f(2D)$. No se pide que los máximos con visitas aumenten a lo sumo en $d$.

Las listas de [01, §2] en la imagen deben cubrir los cortes de ambas omisiones y la celda $I$ en la entrada de $V$. En las bandas de omisión no ha cambiado ninguna marca y se conservan los déficits **locales** y sus ensayos, como en [127, §3]. Sean $\mathcal B$ esos ensayos en la imagen y $Z$ la cantidad de celdas que intersectan la lista de entrada a $V$ en la imagen. Los fallos de regularidad en las imágenes se pagan en su propia ley, sumando sobre los índices y las celdas con tamaños polinómicos. Sumando en $I$ y restableciendo la ley de Poisson obtenemos para la probabilidad del evento inicial asignado a $f$
$$
          \frac{C l_0}{D}\,
             \mathbb E[Z{\bf1}_{\mathcal B}{\bf1}_{T_f(2D)}]
                  +O_A(\ell^{-A})                                 \tag{4}
$$
como cota superior. En particular el factor $l_0$ de la multiplicidad es polilogarítmico, aunque $b_*$ sea de potencia positiva. No necesitamos medir la separación en la imagen con las exigencias del máximo que se amplificó.

## 4. Último remuestreo

El cálculo de [127, §3] desde la esperanza de (4) no usa $b_*$ de nuevo. Damos sus entradas para explicitar la separación de leyes. Los tamaños $Z,Z_1,Z_2$ de las listas de [01, §2] tienen momentos polilogarítmicos de todo orden y se truncan a $\ell^\rho$ para $\rho>0$ arbitrariamente pequeño. El test interno de omisiones dado el exterior de sus bandas cuesta $\le K Z_1 Z_2\ell^{-2}$ por [127, (2)] con presupuesto local polilogarítmico, o con pérdida arbitrariamente pequeña adicional. Se remuestrean sólo esas dos bandas como en [01, §4]. De $T_f(2D)$ se pasa a la separación con déficit $KD$ en la copia, con fallo arbitrario en la ley conjunta. Se usaron los mismos cortes y la cota simultánea del libre en cada banda a duración $O(m_0\lambda)$. Tras acotar $Z$ y retirar las regularidades, el suceso en la copia es independiente del ensayo interno viejo dado el exterior. Su probabilidad no condicionada es $\le K D/s_h$ por [119, (1)] sin test, ya que $h\ge\ell^\gamma$.

Así la esperanza de (4) cuesta $\le C_\rho \ell^{-2+4\rho}K D/s_h$ más una excepción arbitraria. Sumando en $f$, multiplicando por el tope $K$ de la diferencia mixta y pagando las excepciones por momentos del total de marcas se obtiene (1). Para (2) sumamos a lo sumo $h$ términos por distancia $h\le2l$, con la primera cota de [127, (1)] extendida en [138, §2] hasta $\ell^\iota$ y (1) de aquí por encima. La identidad [117, (2)] en el orden de [129, §2] especifica un solo $S$ por pareja. El precio de amplificación de (3) no se ha extendido al caso en que $S$ se elija con la lista.
