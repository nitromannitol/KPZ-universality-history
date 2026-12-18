# Cuántas veces cambia un antepasado en una lista de destinos

**14 de diciembre de 2026.** Contamos en los propios relojes y simultáneamente para todas las entradas de una ventana. No hace falta una estimación interior del número de ramas.

## 1. Resultado

Escribimos $T=\ell K$, $W=2K^{2/3}$ con $K\le\ell^\nu$ para $\nu\ge1$ fijo. Sean $C_0\ge1$, $0<\epsilon<1$, $p\ge1$ fijos. Hay $0<a<1/10$ y $A\ge10$ tales que para $0<q<1/2$, $K\ge q^{-A}$, vale la siguiente propiedad salvo fallo de probabilidad $\le C q^p$. El centro $i_0$ es real determinista. Se consideran dos intervalos de columnas
$$
       I=\{|i-i_0|\le C_0 q^{-a} W\},\qquad
       I'=\{|j-i_0-K|\le C_0 W\}.
$$
Para **toda** entrada de precios en $\mathbb R\cup\{-\infty\}$ sobre $I$ se lleva a cada destino accesible de $I'$ un óptimo inferior. El número de posiciones distintas a tiempo $T-s$, $s=q^3T$, en esa lista es a lo sumo
$$
                     C q^{-2-\epsilon}
                   \big(1+q^{4a}\log^2 K\big)^{5/3}.               \tag{1}
$$
Por lo tanto para $K\le q^{-B}$, $B$ fijo arbitrario, es $\le C_B q^{-2-\epsilon}$. La constante de probabilidad y las demás constantes pueden depender de $C_0,\epsilon,p,\nu$. Se puede reducir $a$ ajustando las constantes. También vale con el óptimo superior. Las entradas, los subconjuntos de destinos y las listas de entradas se pueden elegir después de ver todos los relojes.

Por óptimo inferior entendemos el mínimo en posiciones entre las cadenas de premio total máximo, donde el premio suma el precio inicial y los cobros. Se usan los cortes de [59, §2], con ambos lados en marcas. Con estos datos finitos el mínimo existe por intercambio de tramos. En efecto ante una inversión de orden que termine en encuentro se pueden permutar los prefijos hasta el encuentro, incluyendo el precio de partida. Ambos prefijos maximizan con la misma entrada al punto común y tienen el mismo valor. Entre encuentros se intercambian tramos de igual premio. Esto permite seguir el mínimo de dos óptimos hacia una misma punta y después iterar sobre la familia finita. Los precios $-\infty$ no participan. Si la lista es vacía su cuenta vale cero.

Para dos destinos ordenados los elegidos inferiores son ordenados en cada instante. Si hubiera inversión, habría encuentro posterior y al punto de encuentro ambos seguirían el mismo prefijo inferior. La afirmación sobre el prefijo se debe a que sustituirlo por uno mejor o de igual premio más bajo contradice la elección. Por la misma razón, si las posiciones en $T-s$ son distintas, los dos permanecen disjuntos en posiciones en $[T-s,T]$. Esto incluye la lectura posterior a una marca y excluye un cobro común. Cada tramo de un elegido es inferior entre óptimos de semilla con sus propias puntas, por sustitución. Estas propiedades valen también con el máximo en posiciones, usando los prefijos superiores.

## 2. Ventanas en el último tramo

Usamos $a>0$ tal que $23a/3<\epsilon$, que se puede disminuir. Los cálculos son para $q$ suficientemente pequeño, ya que para $q$ separado de cero se puede hacer trivial la cota de fallo. Partimos $I'$ en $O(q^{-2})$ intervalos de radio $\le q^2 W$, con centros $x$ deterministas. Ponemos
$$
        K_*=q^3 K,\qquad W_*=q^2 W,\qquad
        S_*=\sqrt\ell K_*^{1/3},\qquad
        J=\lceil q^{-4a}+\log^2 K\rceil .
$$
Para cada intervalo todos los óptimos de semilla desde $I$ a ese intervalo están a tiempo $T-s$ dentro del radio $C q^{-a} W_*$ de $x-K_*$ salvo costo de cualquier potencia de $q$. Para verlo usamos como centro al inicio $x-K$ en [234, §2], con el factor constante necesario en el primer radio. Usamos el tramo diádico final de duración entre $2s$ y $4s$. Después, en ese tramo, [226, (1)] con parámetro $q^{-a}$ en el corte de fracción $1-s/(T2^{-l})\in[1/2,3/4]$ da el radio afirmado. La diferencia de radios en esa aplicación es $O(q^{-a}W_*)\le K_*/2$ por $A\ge10$. Aquí sólo se necesita la banda preliminar (2) de [234], independiente de la estimación de tres ramas.

En la última franja de duración $s$ se hacen los $J+1$ cortes en fracciones
$$
                   u_i=1/3+i/(3J),\qquad 0\le i\le J .
$$
En ellos todos los caminos considerados caen dentro del radio $C' q^{-a} W_*$ de $x-K_*+K_*u_i$, con fallo total $\le C q^p$ incluso tras tomar la unión sobre los intervalos. Para que la unión no cueste $\log^2 K$ cuando $K$ es enorme justificamos a continuación el control simultáneo.

En efecto, para la última franja empezamos con radios comunes $C q^{-a} W_*$ en ambos extremos. Subdividimos en mitades los intervalos de longitud $2^{-j}s$ mientras $2^{-j}K_*\ge 8$. Los dos radios son iguales y deterministas en cada nivel. Ampliamos el radio para todos los nodos en
$$
                  C' q^{-a}2^{j/3}2^{-2j/3}W_* .
$$
Por [226, (1)] con $D=q^{-a}2^{j/3}$ y $u=1/2$, la transición en el nivel $j$ falla con probabilidad $\le C_h 2^j q^{a h}2^{-jh/3}$ para cada ventana y $h>3$ arbitrario. Los radios acumulados son $\le C''q^{-a}W_*$. Entre nodos finales se usa monotonía temporal de la posición, que da un error adicional de a lo sumo ocho columnas al restar la recta. Tomando $a h>p+2$ resulta la afirmación en **todos** los cortes, incluso si se eligen con los relojes.

## 3. Piso y separación

Trasladamos la columna entera $\lfloor x-K_*\rfloor$ y usamos en la franja final los parámetros $K_*,\ell$ de [209] y [213]. Sean $\rho>0$ el exponente de $R=K_*^\rho$ en [209] y $\delta>0$ el de [213]. Tomamos $A$ tan grande que
$$
 (A-3)\min(\rho,\delta)>p+10 .
$$
Entonces $R/2$ y $K_*^\delta$ superan los radios necesarios $C q^{-a}$ en unidades de $W_*$, con la traslación incluida. Para $q$ pequeño el conjunto de posibles posiciones en ambas caras de la franja final, en los radios del §2, cae en $[-K_*^2,K_*^2]$ tras la traslación. También
$$
       \log^2 K_*\le J\le K_*^\delta,\qquad K_*^{-\delta}\le1/3,
$$
pues $K_*\ge q^{-(A-3)}$ implica $\log K\le (1+3/(A-3))\log K_*$.

El premio centrado entre los cortes $u_0$ y $u_J$ de cada camino está por encima de $-C_2 q^{-2a} S_*$ salvo costo total $C q^p$. El centrado es la resta de $s v(r)/3$ más $r$ por la diferencia de las columnas efectivas, con $r=r(1/\ell)$ de [209]. El tramo maximiza entre sus propias puntas. Aplicamos [209, (2)] simultáneamente en los radios de §2 y [183, (2)] con constante aleatoria $\le q^{-a}$ y duración relativa $1/3$. La parábola cuesta a lo sumo $C q^{-2a}$ y $q^{-a}\log^{2/3}(2+q^{-a})=O(q^{-2a})$. El fallo de [209] cuesta a lo sumo $C K_*^{-100\rho}$ por intervalo y el del recorte del paisaje, cualquier potencia de $q$. La conclusión sobre los relojes no requiere un paisaje común para las distintas traslaciones.

Aplicamos [213, §1] con $l=1/3$ para la losa de duración $s$, para los óptimos inferiores de semilla entre sus dos caras. El orden fijo de certificados se obtiene minimizando la integral de la posición tras maximizar el número de cobros y desempatando por la lista de marcas como en [233]. Una desigualdad estricta de posiciones persiste en un intervalo por finitud y ausencia de simultaneidad. El criterio elige por ello el mínimo en posiciones, y quitar o añadir marcas ajenas a una lista no cambia su lugar en el orden. Se usa también el orden que maximiza la integral si se trabaja con el superior. El costo $C K_*^{-20\delta}$ se puede unir sobre los intervalos.

Sobre el acierto, consideremos dos destinos del mismo intervalo y los elegidos inferiores desde una misma entrada con distintas posiciones en $T-s$. En la franja final el primero es el óptimo prescrito en [213] para sus puntas. El segundo es disjunto, así que no puede quedar a distancia $\le\lambda_0 W_*(3J)^{-2/3}$ en **todos** los cortes del tercio medio. En ese caso [213, (1)] le daría un premio centrado en ese tercio estrictamente menor que
$$
              -d_0 3^{-1/3}J^{2/3}S_*<-C_2 q^{-2a}S_*
$$
para $q$ pequeño por $J\ge q^{-4a}$, contradicción.

## 4. Cuenta

Para una entrada se elige en un intervalo un destino por cada posición distinta en $T-s$ y se ordenan. Si hay $m\ge1$ representantes, cada pareja consecutiva tiene la separación del §3 en algún corte. En cada corte las diferencias entre vecinos son no negativas y suman a lo sumo $2 C'' q^{-a} W_*+16$ por el §2. Luego
$$
       (m-1)\lambda_0 W_*(3J)^{-2/3}
                     \le (J+1)(2 C'' q^{-a}W_*+16).
$$
Esto da $m\le C q^{-a}J^{5/3}$, con el mismo resultado para la elección superior. Sumando los intervalos se obtiene (1) por $a+20a/3<\epsilon$. No se paga ninguna unión sobre los precios. Por orden, el número de cambios al recorrer la lista con acceso es el número de posiciones distintas menos uno cuando la lista es no vacía.

## 5. Relación con las otras cuentas

El [tomo IX, cap. 190 §4](../../avances/objetivo_2/manuscrito_unidades.md), versión cbb0d2d5999dbbb7, con [revisión §§2 y 10](../../avances/objetivo_2/unidades/revision.md), e23b126057749b63, usa una cota interior en esperanza sobre datos independientes de la última franja. Aquí usamos la partición de ese argumento, [226] en vez de un módulo interior y la suma de separaciones de [227, §4] con la versión simultánea de [213]. No se usa (RamasD) del tomo II ni la conclusión para tres ramas del tomo IX. A cambio de las pérdidas en (1) la cota admite entradas elegidas con los relojes. Si se quiere una potencia pura de $q$ se puede trabajar con cualquier grado fijo $B$ como en §1.
