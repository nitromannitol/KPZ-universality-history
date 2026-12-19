# Dos omisiones de óptimos con visitas previas

**13 de diciembre de 2026.** Para los pares próximos de [117] separamos el presupuesto local en cada omisión del presupuesto global y del que se necesita en la separación. El orden de imposición importa para el último presupuesto.

## 1. Proposición

En el régimen de [117, §2] ampliemos el tamaño a $\ell^{1+c}\le M\le\ell^P$ con $c>0$ y $P$ fijos. Se usan la misma ley de Poisson, la misma comparabilidad de $\lambda/\ell$ y el mismo intervalo central $J_0$ con márgenes de proporción fija. Escribimos $s_u=\sqrt\ell\,u^{1/3}$, $q_u=u/\ell$, $B_u=1+\sqrt{q_u}$. Sea $U\subseteq J_0$ un intervalo determinista de $H\le\ell^{3/2-\zeta}$ filas con $\zeta>0$ fijo. Para $i<j$ en $U$ tomamos
$$
 W^U_{ij}=\max_{S_-,S_+}|\delta(i,j\mid S_-\cup S_+)|,
$$
donde $S_-\subset U\cap(-\infty,i)$ y $S_+\subset U\cap(j,\infty)$ son intervalos, admitiendo igualdad en las inclusiones y conjuntos vacíos. Rige la convención de cero en inviabilidad de la raíz. Para todo $\epsilon,\gamma>0$, uniformemente,
$$
 \mathbb E W^U_{ij}\le C_\epsilon\ell^{-2+\epsilon},
 \qquad
 \mathbb E W^U_{ij}\le C_{\epsilon,\gamma}\ell^{-2+\epsilon}
                        B_H/s_{j-i}\qquad (j-i\ge\ell^\gamma).
                                                                    \tag{1}
$$
El primer resultado permite todo conjunto de exigencias previas en $U\setminus\{i,j\}$, incluso con filas intermedias. Estas cotas no dan dos omisiones en la misma canónica.

## 2. Tres presupuestos

Trabajamos en el acierto simultáneo de los insumos de [01] y [10] en la ventana polinómica de la raíz. Escribimos $K$ para polilogaritmos que pueden cambiar. Todas las excepciones se pagan con el número total de marcas de momentos polinómicos y la potencia de fallo se fija antes de unir eventos. Se usan $D=\sqrt\lambda$ y $n_0=\lceil\Lambda^{12}\rceil$ de [01]. Podemos tomar $0<\theta<\min(\zeta/4,1/20)$ arbitrariamente pequeño.

**Presupuesto global.** Por [10, (1)] con [06, (3)], como en [126, §4],
$$
            0\le D_S\le D_U\le C q_H+C_\theta\ell^\theta B_H
                              =o(D)\qquad(S\subseteq U).
$$
Todos los óptimos invocados simultáneamente tienen duraciones comparables en cualquier banda de altura $\ge c_0 n_0$ por [08, (2)], para constantes positivas fijas $c_0$.

**Presupuesto de omisión.** Dentro de una banda de altura comparable con $n_0$, entre los propios cortes de uno de esos óptimos, se pueden exigir todas las visitas con pérdida respecto del libre local $\le K$. Basta la reparación de [06, §2] con huecos y cuentas uniformes y cobrando por todas las filas. Se usa la pendiente comparable en los extremos elegidos y, si se precisa una altura mínima en la reparación, se amplía el logaritmo de las bandas por una constante fija. Equivalentemente, en una canónica local con $O(n_0)$ filas se puede reservar un intervalo del orden de $K$ unidades de tiempo para cada fila vacía del recorrido, desplazando en total los cortes sólo un polilogaritmo. En detalle, para una banda de $n$ filas y duración $V$, sean $t_i$, $0\le i\le n$, los cortes relativos de un libre local. Se toman cortes
$$
           t'_i=(1-2nw/V)t_i+2iw,\qquad
                w=C_A\log(2+\ell^{2P+4})
$$
aumentando $C_A$ según la ventana y la potencia de fallo. Por $V\asymp n\lambda$, los intervalos nuevos tienen longitud al menos $2w$ y una marca interior de su fila. Cada extremo se mueve a lo sumo $2nw$, por lo que se pierde $\le K$ al sumar las cuentas de los intervalos retirados. Se respetan los dos extremos iniciales y sus lados. Esto da una prueba directa sin condición de altura mínima adicional.

Por optimalidad al sustituir en la banda, la restricción del óptimo con visitas tiene déficit local $\le K$. Lo mismo prueba que cada incremento al exigir una sola fila adicional en $U$ cuesta $\le K$, tomando una banda de este tamaño que la contenga. En particular $W^U_{ij}\le K$. El precio se aplica aun cuando el conjunto $S$ se elija después de ver los relojes.

**Presupuesto en el intervalo intermedio.** Supongamos ahora la geometría del máximo de (1) y $h=j-i\ge\ell^\gamma$. Sea $b_*=\lceil\ell^{2\theta} B_H\rceil$ con $\theta$ como arriba. Si $W^U_{ij}>0$, [117, §1] da dos óptimos de los cuatro problemas que son disjuntos en las filas intermedias. Cada uno de ellos omite o visita filas según sus propias exigencias. Entre los dos proporcionan una omisión de $i$ y otra de $j$, posiblemente en una sola cadena.

Cortemos uno de esos óptimos tras $i$ y antes de $j$. Reoptimicemos libremente el primer y el último tramo, sin cambiar los tiempos ni el tramo interior. Se recupera un peso de al menos
$$
              (|S_-|+|S_+|)v_2(\lambda)-C_\theta\ell^\theta B_H.
$$
En efecto por el presupuesto global ambos cortes tienen error relativo de pendiente en las caras $\le K M^{-1/3}$ por [08, (2)]. En cada cara se aplican [10, (1)] y la cota de la derivada de $v_2$ al intervalo $S_\pm$ correspondiente, olvidando si hay una exigencia adicional en $i$ o en $j$. El cambio de centro es $\le K q_H M^{-1/3}\le K B_H$. Por el mismo razonamiento en los dos cortes de la canónica libre, la pérdida del óptimo original era a lo sumo
$$
               (|S_-|+|S_+|)v_2(\lambda)+C_\theta'\ell^\theta B_H .
$$
Para esta cota se imponen primero $S_-$ y $S_+$ entre los cortes canónicos, conservando el medio, y después, si se requieren, $i,j$ mediante los incrementos de costo $\le K$. En consecuencia las dos nuevas cadenas tienen déficit $\le b_*$ respecto del libre de la raíz y siguen disjuntas entre $i$ y $j$. Como $b_*=o(D)$ y $h$ crece como potencia, [08, §§2–3] en el tercio central da en una malla determinista de $O(K)$ fronteras interiores $f$ al menos una en la que sus cortes distan $\ge c' w_h/\Lambda^3$ con $w_h=s_h^2$ y $c'>0$ fijo. Aquí se usa que la restricción del déficit a una banda no lo aumenta y que la pendiente de ésta es comparable. Todas esas fronteras distan más de $100 n_0$ de $i,j$.

## 3. Ensayos en las bandas y amplificación

Detallamos cómo se aplica la prueba de [01, §§2–4], con las precisiones de [la auditoría del ahorro, §§2–3](auditoria_coeficiente_ahorro.md). Para cualquier éxito de la diferencia mixta basta la siguiente información.

* Dos testigos de déficit $\le D$ omiten $i$ y $j$, respectivamente. Su déficit **local** en las bandas de [01, §2] es $\le K$. Se permiten el mismo testigo o dos distintos.
* Para la segunda cota hay además, en algún $f$ de la malla, una separación a la distancia anterior con déficit $\le b_*$ en cada una de dos cadenas. Estos testigos pueden ser distintos de los de omisión.

Para construir las listas de [01, §2] se usan bandas disjuntas de $2n_0+1$ filas o una sola de $12n_0$ si las filas están a distancia $\le4n_0$. Las listas cubren los cortes de todas las cadenas de déficit $\le 2D$, con momentos polilogarítmicos de todo orden. Esta parte no cambia. En cambio, al formar los ensayos necesarios dentro de las bandas, en los gradientes de llegada de [01, §2] se usa el presupuesto **local**, ampliado en una unidad, porque sólo se hacen sustituciones dentro de la banda. Las marcas a ambos lados y los tiempos necesarios de reinicio existen por la misma cota de duración con déficit global $\le D$. Los reinicios comunes de dos llegadas cercanas se realizan ya a los extremos comunes de ese cálculo. Por tanto el costo de [01, (2)] condicional al exterior de las bandas queda en
$$
                        K\, Z_1 Z_2\ell^{-2},                      \tag{2}
$$
donde $Z_1,Z_2$ son los tamaños de las listas. En (2) se puede también absorber en $\ell^\epsilon$ el uso de un umbral auxiliar $\ell^{\epsilon/30}$ en los gradientes. El cálculo de [01, §2] usa el umbral a potencia a lo sumo diez y no vuelve a usar el déficit global en el ensayo. Esto incluye un salto único que atraviesa las dos filas. Los fallos de regularidad se pagan en la ley original. Integrando y usando $W^U_{ij}\le K$ se obtiene la primera cota de (1). En este caso no se necesitó el presupuesto del intervalo intermedio ni la geometría de $S$.

Para la segunda cota, fijamos una de las fronteras $f$ de la malla y escribimos $T_f(x)$ para la separación en ella con déficit $\le x$. La banda de amplificación $V$ de $n_0$ filas inmediatamente posterior a $f$ es disjunta de ambas bandas de omisión. En [01, §3] el primer testigo de separación atraviesa la caja temporal $J_I$ de esa nota con entrada en la celda $I$. El otro atraviesa $V$ **enteramente fuera** de $J_I$, por $w_h/\Lambda^3\gg n_0\lambda$ y duración. Las celdas y las reservas están dentro de la duración física por los márgenes de la raíz. El ensayo de aumento del número de puntos en $V\times J_I$ tiene multiplicidad inversa a lo sumo $\lceil n_0^3 b_*\rceil$, pues el umbral de casi empate aquí es $b_*$. Como en [01, (3)], las $\lfloor D\rfloor$ imágenes por adición dejan válidos los ensayos internos de omisión. Los testigos conservan las marcas y los cortes con déficit a lo sumo $2D$ para las nuevas listas. En la imagen se exige también $T_f(2D)$. Se obtiene así, antes de sumar en $f$, la cota
$$
             K(b_*/D)\,\mathbb E[Z\mathbf1_{\mathcal B}
                              \mathbf1_{T_f(2D)}]+O_A(\ell^{-A}),
$$
donde $Z$ es la cuenta de celdas posibles de $V$ en la imagen y $\mathcal B$ el ensayo con (2). Tanto la monotonía como la estimación del cociente de masas de Poisson de [01, §3] valen para este $b_*$, que es menor que $D$.

Se truncan $Z,Z_1,Z_2$ a $\ell^\theta$ con error arbitrario por momentos. Tras retirar la condición sobre $Z$ se usa [01, §4] para reemplazar las bandas de omisión por copias independientes en el ensayo de separación. El nuevo ensayo con déficit $KD$ es necesario salvo fallo arbitrario en la ley conjunta. Dado el exterior, es independiente del ensayo interno antiguo. Con (2) y [119, (1)] sin test, a distancia $c'w_h/\Lambda^3$, la última esperanza queda acotada por
$$
                    K\ell^{3\theta-2}\,\frac D{s_h}
                         +O_A(\ell^{-A}).
$$
Se reduce la distancia por una constante si hace falta. Se tiene $KD/s_h\le\ell^{-\gamma/4}$ para $\ell$ grande. Esta aplicación permite $h>\ell$, pues los márgenes del corte son de proporción fija de la raíz. El resto de la prueba de [01, §§2–4] usa únicamente las bandas logarítmicas, que las listas cubran los cortes de déficit $2D$, y que la distancia sea mucho mayor que $n_0\lambda$. De ahí también la admisión de todo $h\ge\ell^\gamma$, sin el umbral $\ell^{1/8}$ de [01, (1)].

Sumando las fronteras y pagando $W^U_{ij}\le K$, se concluye la segunda cota de (1) con $\theta$ suficientemente pequeño. El máximo sobre $S$ no cuesta un factor de cardinalidad. Los ensayos y las listas no dependen de la elección de $S$.
