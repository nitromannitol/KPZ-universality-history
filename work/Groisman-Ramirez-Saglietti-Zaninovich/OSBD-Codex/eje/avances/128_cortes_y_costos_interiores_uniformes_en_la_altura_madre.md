# Cortes y costos interiores uniformes en la altura madre

**13 de diciembre de 2026.** Obtenemos una versión de [123, (3)] cuyo precio sólo depende del bloque interior. La usamos para comparar los costos de intervalos con la suma de efectos individuales y para trasladar una diferencia de medias a la forma física.

## 1. El primer bloque ampliado

Sea una raíz determinista de $M$ filas con $\ell^{1+c}\le M\le\ell^P$, $c>0$, $P$ fijos, con la ley de [117, §2] y $\lambda/\ell$ en un compacto de $(0,\infty)$. Usamos los márgenes fijos $c_0 M$ en ambos lados de un intervalo $U$ de $H$ filas y suponemos $H\le M\ell^{-c_1}$ para $c_1>0$ fijo. Como en [123], $D_U$ es el costo de imponer las visitas en la raíz y $D^\pi(U)$ el de imponerlas en su restricción a los cortes de la canónica. En esperanzas ponemos cero en inviabilidad, con los mismos convenios para los costos parciales. Sea $B_H=1+\sqrt{q_H}$, $q_H=H/\ell$, $s_H=\sqrt\ell H^{1/3}$. Para $\ell^{1+c_2}\le H\le\ell^{3/2}$, $c_2>0$ fijo, se tiene para todo $\epsilon>0$
$$
          \mathbb E|D^\pi(U)-D_U|\le C_\epsilon\ell^\epsilon q_H/s_H .
                                                                    \tag{1}
$$

En efecto tomemos $U^+$ con $H$ filas adicionales de cada lado. Sea $D^+$ el costo de exigir sólo $U$ dentro de $U^+$ entre los cortes de $\pi$. En viabilidad de los tres problemas
$$
                 D_U\le D^+\le D^\pi(U).
$$
Se usa optimalidad del libre entre los cortes y concatenación con el exterior. En la restricción a $U^+$ se impone primero el corte inicial de $U$ y después el final. Se aplica [14, (7)] como en [123, §2] a estos dos padres de altura $3H$ y $2H$ en la raíz determinista de $M$ filas. Basta (H) de [14] hasta $3H$ por [06, (3)] y [10, (1)], con $B_h$ de [14] igual a $\ell^\theta(1+\sqrt{q_h})$ para $\theta>0$ arbitrariamente pequeño. En particular el término de altura pequeña y la suma geométrica se absorben como en [123]. Se obtiene la cota de (1) para $\mathbb E|D^\pi(U)-D^+|$.

Para la otra diferencia, sea $\Gamma$ un óptimo de $D_U$. En el evento regular se tiene
$$
            |D_U-Hv_2(\lambda)|+|D^\pi(U)-Hv_2(\lambda)|
                           \le C_\theta\ell^\theta B_H .          \tag{2}
$$
Es [10, (1)] para el primer sumando y [06, (3)] para el segundo con el cambio de pendiente de [08, (2)]. Se usa $q_H H^{-1/3}\le B_H$ y la cota del módulo de $v_2$ de [115, §2]. El argumento de [10, §1] sólo requiere (D) hasta la altura del intervalo, además de la regularidad del libre en las cajas mayores. Aquí y en lo que sigue las constantes pueden depender de los márgenes fijos y de la potencia de fallo.

Reoptimicemos libremente $\Gamma$ en $U$ entre sus propios cortes. El costo que se recupera es $\ge Hv_2(\lambda)-C_\theta'\ell^\theta B_H$. En efecto por (2) con $\theta$ pequeño el déficit antes de reoptimizar es $\le C q_H+C_\theta\ell^\theta B_H=o(s_H)$ y [08, (2)] da un cambio relativo de pendiente $\le K H^{-1/3}$, con $K$ polilogarítmico. Se exigieron todas las visitas en $U$ entre esos cortes y se usa [06, (3)] simultáneamente. La nueva cadena tiene por tanto déficit $\le C_\theta''\ell^\theta B_H$.

Si $\Gamma$ comparte una marca con $\pi$ en cada franja adicional se puede usar entre esas marcas, dejando la canónica desde las puntas de $U^+$, y se obtiene $D^+=D_U$. En caso de desigualdad falta un encuentro en al menos una de las dos franjas, situación que se conserva tras la reoptimización en $U$. Por [119, (2)] sin test, la probabilidad es $\le K C_\theta''\ell^\theta B_H/s_H$ salvo excepción arbitraria. Multiplicamos por la cota de módulos de (2) y usamos $B_H^2\le4q_H$, con $\theta$ suficientemente pequeño. Las excepciones comunes y la inviabilidad se pagan por momentos del total de marcas. Se concluye (1), sin sumar cortes a alturas comparables con $M$.

## 2. Dos consecuencias para los intervalos

Con $1\le H\le\ell^{3/2}$ y las demás hipótesis de §1, para todo $\epsilon>0$
$$
        \mathbb E\left|D_U-\sum_{i\in U}c_i\right|
                         \le C_\epsilon\ell^\epsilon q_H\ell^{-5/6}.
                                                                    \tag{3}
$$
Si $H\ge\ell^{1+c_2}$ se toma en [10, (7)] radio $H$ y los topes de [123, §3], siempre con visita obligatoria en cada costo individual localizado. Se usan [10, (11)] y [12, (1)] con $g_H=q_H\ell^{-5/6}$ en la raíz de $M$ filas. El mismo argumento que en [123, §3] permite los redondeos, retira los topes del puntaje e integra las discrepancias individuales por [20, (6)] a precio $K q_H/s_H$. Esto y (1) dan (3).

Si $H<\ell^{1+c_2}$, con $0<c_2<\min(1/10,\epsilon/10)$, se usa [117, (2)] añadiendo las filas en orden creciente. En la expansión de $D_U-\sum c_i$ el sumando de $i<j$ es, con signo negativo, $\delta(i,j\mid\{u\in U:u<i\})$ y por tanto se aplica [127, (1)]. Las distancias menores que $\ell^{1/10}$ cuestan en total $C_{\epsilon'} H\ell^{1/10-2+\epsilon'}$. Para las demás el total es a lo sumo
$$
 C_{\epsilon'}H\ell^{-2+\epsilon'} B_H H^{2/3}/\sqrt\ell
            \le C'_{\epsilon'}q_H\ell^{-5/6+7c_2/6+\epsilon'} .
$$
Se escoge $\epsilon'$ pequeño. Éste es el único uso de [127] para (3).

Si además $U$ empieza al menos $m$ filas después de una frontera $f$, $\ell^{c_3}\le m\le\ell^{3/2}$ con $c_3>0$ fijo, para todo test $Y$ de módulo $\le1$ en los relojes hasta $f$ se tiene
$$
              |\mathbb E[Y(D_U-\mathbb E D_U)]|
                    \le C_\epsilon\ell^\epsilon q_H m^{-1/3}.      \tag{4}
$$
Por (3) basta la suma de costos individuales, pues $\ell^{-5/6}\le m^{-1/3}$. Tomamos el radio $n=\lfloor\ell^\xi\rfloor$ con $0<\xi<\min(c_3/4,\epsilon/4,1/10)$. Las pruebas de [122, §§1–2] dan, para la misma regla $Z_i$ de esa nota,
$$
   \mathbb E|c_i-Z_i|\le K/(\ell s_n),\qquad
   \mathbb E\sup_{\rm celdas}|Z_i|\le K n^{2/3}/\ell .
$$
La segunda esperanza se entiende para cualquier par fijo de celdas de [12, (G)], en las solas $9n$ filas. En la primera se necesitan los márgenes proporcionales de la fila en la raíz y que $n$ crezca como potencia, para [08, §§2–4]. En la segunda se usan $n\gg(\log\ell)^{12}$ para la ventana temporal de $3\ell$ de [111, (2)] y la duración de [08], con $O(K n^{2/3})$ ventanas. Ambas se mantienen al reducir $\xi$ y al tomar cualquier $M$ de las hipótesis.

En [12, (2)] puede usarse un retardo $\lfloor c' m\rfloor$ para $c'>0$ fijo pequeño según los márgenes. Este retardo es a lo sumo la mitad de la longitud del prefijo antes de la banda, deja leer los relojes hasta $f$ y supera a $n$ por un factor de potencia. Por [12, (2)] para $Y$ y para el test uno, el costo por fila tras centrar es
$$
       \le K/(\ell s_n)+C_{\epsilon'}\ell^{\epsilon'}
                     (n^{2/3}/\ell)(n/m)^{1/3}.
$$
Como $s_n\ge m^{1/3}$, eligiendo $\epsilon'$ pequeño y sumando se obtiene (4). En particular la cantidad $\mathcal D$ de [126, §1] para dos intervalos $B_0,B_1$ anidados está acotada por el doble del lado derecho de (4) con $H=|B_1|$ si se cumplen estas condiciones para $B_1$. Un intervalo vacío cuesta cero.

## 3. Transferencia mejorada

En (1) y (3) los parámetros de las pruebas pueden fijarse uniformemente en los tamaños intermedios. En [10, §3] se usa $r=H$ con cota inferior $H\ge\ell^{1+c_2}$ eligiendo de una vez el margen de exponente de su argumento estrictamente menor que $c_2$. La transferencia de celdas y la amplificación se usan a altura $\asymp H$, con el mismo grado y las mismas pérdidas para todos esos enteros.

En [123] se pueden tomar ahora
$$
       0<\alpha\le1/2,\qquad \alpha<\tau<1,\qquad
       R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},
       \qquad M\asymp\ell^{1+\tau}.
$$
No hace falta que $M$ sea múltiplo de $R$ ni que el bloque se encuentre exactamente en el centro, mientras tenga márgenes de proporción fija. Supongamos [123, (1)] en una de esas elecciones deterministas para todo $\ell$ grande. Entonces [123, (2)] vale con
$$
                   \gamma=\min\{\rho,\alpha/3,(\tau-\alpha)/3\}.  \tag{5}
$$
En efecto se usa (1) de aquí para $H=R$ en lugar de [123, (3)], con lo que el precio de fijar los cortes pasa a $C_\epsilon\ell^\epsilon q_R/s_R$. Para márgenes $c_0 M$ pequeños se toma en [123, §3] el retardo $\lfloor c'M\rfloor$ con $0<c'<c_0/8$, como indica la [revisión de esta nota](revision_128.md). Las pruebas de [123, §§3–4] usan después $s_R^{-1}\lesssim\ell^{-5/6-\alpha/3}$, los márgenes y el cociente de los dos tamaños, sin otra dependencia de la elección de $M$. En el caso $\alpha=1/2$ los errores de calibración y de [03, (13)] de orden $\ell^{-2+\epsilon}$ quedan incluidos. Esto prueba (5). A diferencia de (3), la hipótesis de la transferencia se coloca sobre el módulo de la diferencia de esperanzas.
