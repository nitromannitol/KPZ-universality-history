# Precio de dos omisiones en el error de la malla

**13 de diciembre de 2026.** Desarrollo del plan B de la revisión de [129]. Al recobrar el costo de la omisión a la derecha primero conservamos el casi empate y el ensayo de la izquierda. Sólo en la ley restaurada amplificamos el último ensayo. Usamos dos radios de remuestreo distintos.

## 1. Enunciado

En [126, §§1 y 4] sean $A_0=B_0=\varnothing$, $A_1=A$, $B_1=J$, con $A,J$ intervalos de longitudes $\le H\le\ell$, márgenes de proporción fija en la raíz de $M$ filas y al menos $m$ filas libres a cada lado de la frontera $f$. Usamos la ley determinista de [119, §1], $\lambda\asymp\ell$, $s_h=\sqrt\ell\,h^{1/3}$, $w_h=s_h^2$, $q_h=h/\ell$, $D=\sqrt\lambda$, $\Lambda=\log(2+\ell)$ y $K$ para factores polilogarítmicos que pueden cambiar. Pedimos, para $\eta>0$ fijo,
$$
     m\ge\ell^\eta,\qquad D\ell^\eta\le d\le s_m\ell^{-\eta}.
$$
Podemos tomar $a_i=e_i=0$ y $b=B=\lceil\ell^\xi\rceil$, $0<\xi<1/4$. En efecto [126, §4] con pérdidas menores que $\xi$ da (2) de allí por ser $q_H\le1$, los centros acotados y la cota inferior posterior automática. Rigen las convenciones de las notas citadas, incluida la de inviabilidad.

En estas condiciones [130, (9)] admite la mejora
$$
 |\mathbb E\delta(A,J)|\le C_\epsilon\ell^\epsilon
   \left[\frac{b s_M}{d^2}\mathcal D+
       \frac{b^2}{s_m}\,q_H^2
          \left(\left(\frac{d}{s_m}\right)^4+\frac{b s_M}{d^2}\right)
   \right] .                                                       \tag{1}
$$
Se usa $\mathcal D$ de [126, §1] para $Z=D_J$. Si además se cumplen las condiciones de [134, §§1–2], incluyendo $M\ge\ell^{1+c}$ y $H\le M\ell^{-c_2}$ para $c,c_2>0$ fijos, se puede reemplazar $(b s_M/d^2)\mathcal D$ en (1) por
$$
           (b s_M/d^2)q_H(m^{-2/3}+\ell^{-5/6})
                    + q_H^2 H^{-1/3} b/s_m .                      \tag{2}
$$
En (2) se usa el mismo enunciado de [134, (1)] y una mejora del cobro de la duración. Las afirmaciones valen para todo $\epsilon>0$, eligiendo los fallos regulares suficientemente pequeños. La prueba permite según necesidad pérdidas arbitrariamente pequeñas frente a $\xi$.

## 2. Remuestreo de una banda privada

Sea $O_{i,r}(u)$ la existencia de una cadena con déficit $\le u$ en la raíz para la que la **canónica libre de la banda** de $9r$ filas centradas en $i$ (redondeo inferior a la izquierda) entre sus dos cortes omite $i$. Tomamos $r\ge\ell^{c}$ y $r/M\le\ell^{-c}$ para $c>0$ fijo, márgenes de proporción fija de la banda y $1\le u\le K s_r$. En el evento $Q(u)$ permitimos otras testigos, en número fijo, de déficit $\le u$, con una condición común que puede leer los relojes exteriores, las partes exteriores de esas cadenas y sus cortes incluidos los de entrada y salida de la banda. Sólo el presupuesto de las testigos consulta el peso de las cadenas y el libre de la raíz. En la aplicación se admite omitir $Q$. Para algún $K'$ polilogarítmico y todo $\epsilon,A_*>0$ se tiene
$$
      \Pr\{O_{i,r}(u),Q(u)\}\le
          C_\epsilon\ell^{-1+\epsilon}\Pr\{Q(K's_r)\}
                         +O_{A_*}(\ell^{-A_*}).                    \tag{3}
$$

Reemplazamos las filas privadas por una copia independiente. En la ley conjunta, las duraciones a través de la banda de todas las testigos originales y del nuevo óptimo están en $9r\lambda+[-K_1w_r,K_1w_r]$ por [08, (2)], con $K_1$ polilogarítmico, salvo excepción de potencia arbitraria. Simultáneamente a iguales cortes con esas duraciones los dos libres privados difieren a lo sumo en $K_2s_r$. En efecto son cajas de pendiente comparable, y [113, §1] permite redondeo interior y exterior en tiempo a paso uno y unión polinómica. Los lados se cubren por las mismas cotas. Al trasladar el nuevo óptimo al sistema antiguo reoptimizando sólo en la banda, el nuevo libre global no puede superar al viejo en más de $K_2s_r$. Trasladando las cadenas antiguas a la nueva caja por el mismo procedimiento, conservamos cortes y partes exteriores a déficit $\le K's_r$, con $K's_r\ge u+2K_2s_r$. Esto incluye la testigo de la omisión, sin exigir omisión en la copia.

En la caja nueva se listan las celdas de ancho $w_r\ell^\delta$ en la entrada de la banda por las que pasa alguna cadena a ese déficit. Para $\delta>0$ arbitrariamente pequeño respecto de $c$, por [119, (3)] son a lo sumo $\ell^\delta$ salvo excepción arbitraria, ya que $K'\ell^{-\delta/2}\le\ell^{-\delta/3}$. Se subdividen en celdas de ancho $\le w_r$, y para cada una se cubren las salidas a duración admitida por $K_3$ celdas de ancho $w_r$. Se puede usar el mismo $K_1$ en las duraciones, pues se preservaron los cortes. Se recorta la lista a $C K_3\ell^{2\delta}$ pares. La lista y $Q(K's_r)$ se leen en la caja nueva. Al retirar las regularidades conjuntas la banda antigua es independiente de esa caja, y debe cumplir en un par de la lista [08, (6)] con intervalo de una fila. Cuesta $\le K_4/\ell$ por par. Con $2\delta<\epsilon$ sale (3). No se ha impuesto que una testigo de déficit positivo sea canónica.

## 3. Condiciones de activación

Usamos la malla, la regularidad y la terminología de [126, §2]. Escribamos $g=[C-C_A]_b$, $h=[F-F_J]_b$, funciones no negativas, y sea $\mathcal E$ el evento de las dos cadenas de déficit $\le20b$ disjuntas en las $m$ filas a la derecha de $f$. Para $\iota=0,1$, sea $Z_\iota(u)$ la existencia de una cadena de déficit $\le u$ con corte en $f$ perteneciente a algún $I_n=[x_{n-1},x_{n+1}]$ donde se cumpla lo siguiente.

* En algún punto $t\in I_n$ se tiene $g(t)>0$.
* Para $\iota=1$ se exige además que el nodo $n$ sea malo, es decir que falle $\mathcal B_n$ de [125].

Excepto el presupuesto, el test sólo lee los relojes hasta $f$ y el corte de la testigo en $f$. Sea $Z_R$ la existencia de un corte relevante de [126], $C+F\ge L-20b$, en el que $h>0$. Probaremos, para $\iota=0,1$,
$$
 \begin{split}
  \Pr(Z_\iota(20b),\mathcal E,Z_R)
        &\le C_\epsilon\ell^\epsilon \frac{b}{s_m}
                     q_H^2 (d/s_m)^{4\iota},\\
  \Pr(Z_\iota(20b),\mathcal E)
        &\le C_\epsilon\ell^\epsilon \frac{b}{s_m}
                     q_H (d/s_m)^{4\iota}.
 \end{split}                                                       \tag{4}
$$

Primero explicamos la suficiencia. Toda diferencia entre lecturas $\Phi$ en los perfiles de [126, §3] exige $\mathcal E$ en la regularidad de allí. Exige también $Z_R$ pues de lo contrario ambas optimizaciones de $\Phi$ coinciden en todos los máximos relevantes. Si la variación en el paso $n$ puede ser no nula, el intervalo $I_n$ debe contener un corte relevante y $g(x_n)>0$. Se pueden acoplar idénticamente las modificaciones fuera de $I_n$ y en todas partes si $g(x_n)=0$. Esto exige $Z_0(20b)$ y, si se descarta ese paso en (6) de [126], también $Z_1(20b)$, pues $\psi=1$ en la regularidad. Queda la comparación entre el perfil final y $C-g$. En todo intervalo de malla con algún corte relevante las dos puntas son interiores. Si ambas son buenas se da el desplazamiento exacto por [126, §3]. Si hay una mala, su $I_n$ cubre todo el intervalo. Sin $Z_1(20b)$, $g$ es entonces idénticamente cero allí y también se da el desplazamiento exacto.

En consecuencia el costo de [126, (6)] se acota por $2b(1+N_*)$ sobre la primera intersección de (4) con $\iota=1$, donde $N_*$ cuenta los $I_n$ con corte relevante, y por cero fuera de ella, salvo excepciones. Se tiene $N_*\le\ell^{\epsilon'}$ salvo fallo arbitrario para cada $\epsilon'>0$ por [119, (3)]. Para el reemplazo de $\Psi_{n-1}$ por $\Psi_0$ se conserva la misma intersección con $\iota=0$ al usar [125, (6)] en el telescopado de [126, §3]. El tope para el máximo de las sumas de pesos es $\ell^{\epsilon'}\sqrt N\,b/d$, con $\sqrt N\le K s_M/d$. Así se obtiene (1). El término con $\mathcal D$ queda intacto.

Para (2) se aplica [134, §§2–3]. En el cambio de un único nodo $n$ de esa prueba tampoco puede variar $\Theta$ si $g(x_n)=0$. Se conserva $Z_0(20b)$ en la intersección de $\mathcal E$ con la existencia de corte relevante en $I_n$ **cuando se evalúa la diferencia de lecturas**. Nótese que para esta comparación no se exige $Z_R$. Sumando con $N_*$ acotado como arriba y la segunda cota de (4) con $\iota=0$, se obtiene el factor adicional $q_H$ en [134, (3)] y de ahí (2). En ningún caso se ha insertado un indicador de activación a modo de peso dentro de la identidad de cambio sobre la fibra.

## 4. La izquierda

Para cualquier $20b\le u\le d$ probamos
$$
           \Pr(Z_\iota(u))\le C_\epsilon\ell^\epsilon
                                     q_H (d/s_m)^{4\iota}.        \tag{5}
$$
En efecto el punto $t$ donde $g(t)>0$ está a distancia $\le2d^2$ del corte de la testigo. Por [07, (MC3)] como en [126, (5)] al cancelar las pendientes se tiene $C(t)+F(t)\ge L-Kd$. Los puntos de la malla están dentro del corredor ampliado de las dos caras y $d^2\le w_m$. Completando la canónica de $C(t)$ por un sufijo libre se obtiene por herencia $O_{i,r_1}(Kd)$ para alguna $i\in A$, con
$$
                     r_1=\lceil(d/\sqrt\ell)^3\rceil .
$$
En efecto $g(t)>0$ implica que esa canónica no recoge una marca en alguna de las filas requeridas. El radio $r_1$ crece como potencia, $r_1/m$ es pequeño como potencia y $s_{r_1}\asymp d$. La banda queda antes de las últimas $\lfloor m/2\rfloor$ filas de la cara.

Para $\iota=1$, como en [126, (5)] y [130, §6], el fallo del nodo en la regularidad de [125, (1)] da dos cadenas de déficit $\le Kd$ disjuntas en las $m$ últimas filas antes de $f$, con el mismo corte de salida. Aquí también se permite $u\le d$, pues en el punto donde falla la brecha se tiene $C+F\ge L-Kd$ por el mismo módulo. Ese punto puede diferir de $t$. En (3) conservamos como $Q$ la existencia de este par disjunto en las últimas $\lfloor m/2\rfloor$ filas y con salida común. Por [130, (1)] en la ley restaurada su probabilidad es $\le K(d/s_m)^4$. Si $\iota=0$ se omite el test. Sumando en $i$ sale (5). La segunda cota de (4) resulta de [119, (2)] para $Z_\iota(20b)$ y (5).

## 5. La derecha y el casi empate

En $Z_R$ completamos un prefijo libre por el sufijo canónico en un corte relevante con $h>0$. Esa canónica omite alguna $i\in J$. Por herencia se cumple $O_{i,r_0}(20b)$ con $r_0=\lceil\ell^\delta\rceil$, para $\delta>0$ arbitrariamente pequeño respecto de $\eta$. La banda de $i$ queda después de $f+\lceil3m/4\rceil$. En $\mathcal E$, [08, §§2–3] aplicado al tercio central da, salvo excepción arbitraria, una frontera $k$ de una lista determinista de tamaño $K$ en ese tercio con dos cadenas de déficit $\le20b$ cuyos cortes distan al menos $U=c w_m/\Lambda^3$. Designemos esta separación por $T_k(20b)$ y usemos $T_k(u)$ cuando se amplíe el presupuesto.

Fijados $i,k$, sea
$$
    R(u)=\{Z_\iota(u),T_k(u),O_{i,r_0}(u)\}.
$$
La primera amplificación se hace **antes** de remuestrear. Mostramos
$$
     \Pr(R(20b))\le C_{\epsilon'}\ell^{\epsilon'}(b/D)
                  \Pr(R(2D))+O_{A_*}(\ell^{-A_*}).                \tag{6}
$$
Tomamos $n_0=\lceil\Lambda^{12}\rceil$ filas tras $k$, disjuntas de la banda de $i$. En la regularidad de [08, (2)] la duración en ellas de ambas testigos de la separación está entre $n_0\lambda/2$ y $2n_0\lambda$. Para la primera entrada en $I=[z,z+n_0\lambda)$ en una partición fija, la segunda testigo atraviesa **esas filas enteras** fuera de $J_I=[z-n_0\lambda,z+4n_0\lambda]$, pues $U\gg n_0\lambda$. Ambas entradas están en el corredor y los intervalos necesarios son interiores.

Condicionamos en el exterior del rectángulo de $n_0$ filas y tiempos $J_I$. Con una lista de puntos uniformes como en [01, §3], usamos $n$ puntos con $n$ de Poisson de media $\mu=5n_0^2\lambda$. Sea $P_n$ el óptimo con entrada en $I$ y duración en el rango anterior, y $P_*$ el óptimo con tránsito íntegro fuera de $J_I$ en esas filas, fijo. Se requiere $|P_n-P_*|\le20b$. En el rango $|n-\mu|\le \Lambda\sqrt\mu$, salvo fallo arbitrario simultáneo de las listas,
$$
       P_{n+l}>P_n+40b,\qquad l=\lceil20 n_0^3 b\rceil.
$$
En efecto elegimos un óptimo restringido a partir de los $n$ puntos con cortes fijados. Cada punto entre los $l$ siguientes puede agregarse si está en la fila activa a su tiempo durante el cruce. La probabilidad es $\ge1/(10n_0)$ y todos los aciertos se agregan simultáneamente. Se usa Chernoff y unión polinómica. Las colas de $n$ cuestan fallo arbitrario. Por monotonía quedan a lo sumo $l$ índices de origen en el rango.

Usamos desde cada uno los $\lfloor D\rfloor$ índices imagen siguientes, con masa a razón acotada por debajo pues $D\Lambda/\sqrt\mu=o(1)$. El libre de la raíz aumenta a lo sumo $D$. Las antiguas cadenas y sus cortes siguen disponibles a déficit $\le2D$ para $\ell$ grande. Los tests en el prefijo, la separación y la canónica privada entre los mismos cortes subsisten. En particular se tiene $R(2D)$ y hay una cadena de déficit $\le2D$ con entrada en $I$. Para cada $I$ la multiplicidad al invertir a lista fija es $\le l$. Se vuelve a la ley original antes de sumar en $I$. El número de celdas posibles en la imagen es $\le C\ell^{2\delta'}$ salvo fallo arbitrario, para $\delta'>0$ suficientemente pequeño. En efecto basta [119, (3)] en $k$ a ancho $\lambda\ell^{\delta'}$ con presupuesto $2D$, truncar a $\ell^{\delta'}$ las celdas y subdividir a ancho $n_0\lambda$. El número total es siempre polinómico. Esto da (6) tomando $2\delta'<\epsilon'$.

Ahora (3) con $r_0$ conserva $Z_\iota$ y $T_k$, a presupuesto $u_0=K's_{r_0}$, en la ley nueva. En ella [119, (1)] en $k$ conserva $Z_\iota(u_0)$ pues su propiedad lee sólo el prefijo hasta $f$. Se tiene $u_0\le d$ y $u_0/\sqrt U\le\ell^{-c'}$ para algún $c'>0$ si $\delta$ es pequeño. Por (5) y (6),
$$
 \begin{split}
 \Pr(R(20b))
    &\le C_{\epsilon'}\ell^{3\epsilon'} K
        \frac bD\,\frac1\ell\,\frac{u_0}{\sqrt U}
                    q_H(d/s_m)^{4\iota}+O_{A_*}(\ell^{-A_*})\\
    &\le C_{\epsilon'}\ell^{3\epsilon'+\delta/3} K
        \frac{b}{\ell s_m}q_H(d/s_m)^{4\iota}
                                  +O_{A_*}(\ell^{-A_*}).
 \end{split}
$$
Al sumar por las $\le H$ filas y las $K$ fronteras, con $\delta,\epsilon'$ suficientemente pequeños, queda la primera cota de (4). Esto completa (1) y (2). El remuestreo de la izquierda sólo se aplicó a la ley original sin el test privado de la derecha.
