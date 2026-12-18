# Márgenes de altura para controlar errores menores que el término cuadrático

**13 de diciembre de 2026.** Extendemos cuatro entradas de [137] por encima de la altura $\ell^{3/2}$. En particular un déficit bruto de orden $H/\ell$ puede superar $\sqrt\ell$. Para los tests en bandas privadas se reoptimiza primero a ambos lados de la zona de las dos filas sin tocar las marcas que certifican las omisiones. El centro de calibración se determina en una altura mayor.

## 1. Cotas simultáneas y precio de los cortes

Fijemos $0<\zeta<1$. Conservamos las leyes de [127]–[128], $q_h=h/\ell$, $B_h=1+\sqrt{q_h}$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, las ventanas de grado fijo, $\lambda/\ell$ en compactos de $(0,\infty)$ y $K$ para pérdidas polilogarítmicas. Usamos los relojes de Poisson de tasa uno, lados en los tiempos, márgenes y convenciones de inviabilidad de esas notas. Afirmamos lo siguiente.

* [128, (1)] y [128, (3)] siguen siendo válidas con el tope de $H$ sustituido por $\ell^{2-\zeta}$, manteniendo los demás márgenes de altura. En [128, (3)] no hay cota inferior de potencia para $H$.
* [126, §4] vale para intervalos de tamaños a lo sumo $H_0\le\ell^{2-\zeta}$ si se satisfacen [126, (1)] y los requisitos de [126, §1].
* [134, (4)] vale con las demás condiciones de [134, §§1–2] cuando $H\le\ell^{2-\zeta}$ y $m\le\ell^{6/5}$.

Para empezar, en cualquier caja comparable y para cualquier intervalo $I$ de $h\le 10\ell^{2-\zeta}$ filas se tiene simultáneamente con fallo de potencia arbitraria
$$
                 |D_I-hv_2(\lambda)|\le C_\xi\ell^\xi B_h           \tag{1}
$$
para todo $\xi>0$. Se usa [10, (1)] con [06, (3)] a la pendiente de la caja. El término $q_h\ell^{-5/6}$ se absorbe en $B_h$. La prueba de [10, §1] sólo requiere (D) hasta el tamaño de $I$ ampliado, en su caso, hasta altura polilogarítmica. Esto incluye los intervalos de las caras de una raíz mucho mayor.

En [126, §4] como $20B=o(s_M)$ por las separaciones con $d$, los cortes pedidos en ambas fronteras tienen variación relativa de pendiente $\le K M^{-1/3}$ en las caras usadas, por [08, (2)]. El cambio de centro en (1) cuesta $\le K q_h M^{-1/3}\le K B_h$, por $|v_2'|\le C\ell^{-2}$ y $h\le M$, $h\le \ell^{2-\zeta}$. Se mantienen los cargos enteros de [126] y se pide (1) con pérdida menor que la que define el tope. El argumento cubre la cota inferior en la frontera posterior.

Para la prueba de [128, (1)] tomamos (H), (B) y (V) de [14] con $H_*\le 3\ell^{2-\zeta}$ y error $\ell^\xi B_h$ en (H). En efecto $q_h h^{-1/3}\le\sqrt{q_h}$, $q_h\ell^{-3/2}\le B_h$ y $B_h/s_h$ pierde una potencia uniformemente en $\ell\le h\le H_*$. En alturas $\le4\ell$ basta (1), y el módulo sale de la derivada de $v_2$. Así, para cualquier padre de altura $h\in[\ell^{1+c'},3\ell^{2-\zeta}]$ con $c'>0$ fijo y dos hijos de proporciones acotadas inferiormente, entre los cortes de la canónica de una raíz determinista, [14, (7)] da para el incremento no negativo al fijar la división
$$
              \mathbb E X_h\le C_\epsilon\ell^\epsilon q_h/s_h.     \tag{2}
$$
Esto permite las visitas de un intervalo con las intersecciones de [14, §5]. Se suma $B_l^2/s_l\le4q_l/s_l$ para $\ell\le l\le h$ en progresión geométrica, se toma $\xi$ suficientemente pequeño y se absorbe el extremo de escalas inferiores a $\ell$ en $C\ell^{-5/6}$.

Resta en [128, §1] la comparación de $D_U$ y $D^+$ en el intervalo ampliado $U^+$. Para $H\in[\ell^{1+c_2},\ell^{2-\zeta}]$ se tiene $q_H/s_H=H^{2/3}\ell^{-3/2}\le\ell^{-1/6}$. Por ello el déficit original del óptimo que sólo visita $U$ es $o(s_H)$ por (1). Tanto en el tramo $U$ de este óptimo como en el de la canónica la pendiente varía en relativo a lo sumo $K H^{-1/3}$, que cuesta $\le K B_H$ en el centro. Reoptimizar libremente el tramo exigido deja déficit $\le C_\xi\ell^\xi B_H$ y conserva la falta de encuentro en al menos uno de los dos márgenes de $H$ filas cuando $D_U<D^+$. En efecto la existencia de marcas comunes en ambos permitiría copiar entre ellas todo el tramo exigido en la canónica. Como $D_U\le D^+\le D^\pi(U)$, la diferencia está acotada por $C_\xi\ell^\xi B_H$ por (1). Aplicando [119, (2)] con test seguro en cada margen se obtiene $C_\epsilon\ell^\epsilon q_H/s_H$ en primera media, usando $B_H^2\le4q_H$. Junto con (2) para los dos cortes de $U^+$ resulta [128, (1)].

Para $\ell^{3/2}<H\le\ell^{2-\zeta}$, subdividimos $U$ en mitades equilibradas hasta longitudes entre $\ell^{3/2}/3$ y $\ell^{3/2}$. Cambiamos $D_U$ por $D^\pi(U)$, usamos los incrementos (2) y en cada hoja $P$ volvemos de $D^\pi(P)$ a $D_P$ para aplicar [128, (3)] original. En cada generación la suma de los $q_h$ es $q_H$, y $1/s_h\lesssim\ell^{-1}$ en las escalas del árbol. Sumando también los errores de las hojas queda [128, (3)] con el nuevo tope. Las excepciones se pagan como en [128] por momentos del total de marcas. Sólo se usan intervalos de filas deterministas dentro de la raíz.

Para [134] con $H>\ell^{3/2}$ se aplica la misma partición al intervalo $J$ de la derecha si su tamaño excede $\ell^{3/2}$. Basta entonces [134, (1)] en cada hoja con $r=\lfloor m/2\rfloor$ y el mismo test. En efecto $r\le\ell^{6/5}$ es menor que toda hoja, se mantienen el margen posterior del test y la separación de grado entre el tamaño de la madre y el de la hoja. Las duraciones entre los cortes de la misma canónica son aditivas, incluida la elección de lados. Para volver de la suma de los $D_P$ a $D_J$ se usa el árbol anterior, pagando en primera media $\le C_\epsilon\ell^\epsilon q_H\ell^{-1}$, absorbible en el término con $\ell^{-5/6}$. Si $|J|\le\ell^{3/2}$ basta el resultado original en $J$. El argumento de [134, §2] no requiere ninguna cota superior de tamaño adicional para $J$. Usa [08, (2)] para su duración y un ensayo sobre un solo nodo, válidos con los mismos márgenes. Queda la sustitución [134, (4)] en la nueva escala.

## 2. Dos omisiones en bandas protegidas

En [127, §1] se pueden usar tamaños $H\le\ell^{2-\zeta}$ para la cota con $W^U_{ij}$ en las dos desigualdades (1) de esa nota, con $S_-,S_+$ intervalos exteriores a $[i,j]$. No se extiende en esta afirmación el máximo sobre conjuntos previos arbitrarios.

Para verlo fijamos las bandas privadas de [127, §3] que rodean a $i,j$, con $n_0=\lceil\Lambda^{12}\rceil$. Se eligen determinísticamente antes de tomar los óptimos, con la banda común de $12n_0$ filas si $j-i\le4n_0$. Sean $a,b$ la primera y la última fila de su envolvente. Sea $\Gamma$ un óptimo con visitas en $S_-\cup S_+$ y en cualquiera de los cuatro subconjuntos de $\{i,j\}$. En la regularidad simultánea y para cada $\xi>0$ pequeño su déficit está acotado por
$$
       (|S_-|+|S_+|)\,v_2(\lambda)+C_\xi K\ell^\xi B_H.            \tag{3}
$$

En efecto se puede imponer cada uno de los dos intervalos entre los propios cortes de la canónica, y exigir **todas** las visitas de las bandas privadas. Para no usar intervalos superpuestos, se quitan antes de los dos intervalos las intersecciones con dichas bandas. Si alguno queda dividido en varios intervalos usamos cada parte por separado. Para los tramos de al menos $n_0$ filas vale (1) a los cortes canónicos con duración comparable y cambio de centro $\le K B_H$ por [08, (2)]. Los extremos de menor tamaño se cubren ensanchando el tramo vecino, o imponiendo un tramo de $n_0$ filas sobre la canónica. De forma precisa, partimos de los componentes de la unión de los dos intervalos y de las bandas. Se amplían a longitud mínima $n_0$ los que no la tienen y se unen los intervalos que se toquen. Quedan a lo sumo cuatro componentes disjuntos de largo $\le H+O(n_0)$, de longitud total $\le|S_-|+|S_+|+O(n_0)$. La imposición en estos componentes prueba (3).

El lado derecho de (3) es $o(s_M)$ por $H\le M$ y el cálculo de §1. En cualquier corte de $\Gamma$ con márgenes de proporción fija las pendientes relativas de las dos caras cambian en $\le K M^{-1/3}$ por [08, (2)]. Reoptimizamos libremente antes de $a$ y después de $b$, conservando el tramo cerrado en filas $[a,b]$ y sus cortes exteriores. Entre ambos tramos exteriores recuperamos al menos
$$
        (|S_-|+|S_+|-C n_0)v_2(\lambda)-C_\xi' K\ell^\xi B_H .
$$
En efecto se perdieron a lo sumo $C n_0$ visitas del cómputo de $S_-,S_+$ y los restos son intervalos. Se aplica (1) en las caras respectivas y $q_H M^{-1/3}\le B_H$. Por tanto la nueva cadena tiene déficit a lo sumo $b_*=\lceil\ell^{2\xi}B_H\rceil=o(\sqrt\lambda)$ con $\xi<\zeta/8$. La misma operación conserva **todo** el tramo de las bandas privadas, incluso las marcas de llegada y la falta de marcas en las filas omitidas.

Por [08, (2)] en esa nueva cadena son comparables las duraciones de las bandas y las de cualquier subbanda de altura $\ge c_0 n_0$, para $c_0>0$ fijo. En la cadena original se tienen así las mismas duraciones. La reparación local de [127, §2] entre los mismos cortes impone todas las visitas en cada banda con pérdida $\le K$ respecto de su libre local. Por optimalidad las restricciones originales tienen déficit local $\le K$ y añadir la sola visita de $i$ o de $j$ cuesta a lo sumo $K$. No se necesita esta optimalidad en las partes que fueron reoptimizadas.

Ante una diferencia mixta no nula se procede así en los dos óptimos elegidos por [117, §1]. Las nuevas cadenas siguen disjuntas en las filas estrictamente intermedias y conservan las omisiones. Para $j-i\ge\ell^\gamma$ se tiene la separación de [127, §2] a déficit $b_*$, por [08, §§2–3] en el tercio central. Las dos condiciones de [127, §3] se verifican con los presupuestos requeridos, el local polilogarítmico y el global acotado por $\sqrt\lambda$. Así la selección por listas, el cobro de la separación y el remuestreo se aplican sin cambios. Los eventos no dependen de $S_-,S_+$ y el incremento se acotó por $K$. Esto demuestra las dos cotas afirmadas eligiendo $\xi$ arbitrariamente pequeño.

## 3. Calibrar por encima de la altura cúbica

En la ley y con la notación de [135, §1], la estimación
$$
 \left|v(\lambda)-\kappa_D p(\lambda)-\Delta_M(U)/R\right|
           \le C_\epsilon\ell^\epsilon/(\ell s_R),\qquad
           D=\sqrt\lambda,\qquad p(\lambda)=(1+D)^{-2}             \tag{4}
$$
vale para cualesquiera $0<\alpha<\tau<1$ fijos con
$$
        R=2^{\lfloor(1+\alpha)\log_2\ell\rfloor},
                              \qquad M\asymp\ell^{1+\tau}.
$$
La misma estimación, al sustituir $\kappa_D p$ por $v_2$, sólo se sigue de [03, (13)] hasta $\alpha=1/2$.

Se escoge $\zeta>0$ con $\alpha<1-\zeta$. En [135, §§2–3] las hojas de altura $r$ quedan con exponente $1+\delta<3/2$, y en los demás niveles se toman (1) para retirar topes y (2) para la primera media a extremos fijos de los incrementos. En ambos se conservan todos los márgenes en la raíz arbitrariamente alta. El argumento de [135] para los cambios de radio usa [20, §3], válido para los radios $\ge\ell$ de todo el árbol. Las reglas, sus topes y la verificación de [12, (G)] se mantienen con los mismos precios. En particular se mantiene [135, (4)]. Por §1 y [20, (6)] podemos usar las dos primeras comparaciones de [135, §4] hasta el nuevo $R$.

En la raíz auxiliar de $M_0=\lceil\ell^{120}\rceil$ cambiamos el padre de calibración de [123, §4] por uno de tamaño $R_4=2^{\lfloor4\log_2\ell\rfloor}$. Usamos [22, (8)] con [115, (1)] para $Y=9/2$, referencia $\lambda$ y tamaño mínimo de padre $2R$. Las visitas son completas en cada incremento y se usa el centro auxiliar de [115, (1)] para conservar (A). Como $R$ y $R_4$ son diádicos se tiene el mismo costo de telescopado por fila,
$$
   C_\epsilon\ell^\epsilon
       \sum_{h=2R,4R,\dots,R_4}1/(\ell s_h)
                \le C_\epsilon'\ell^\epsilon/(\ell s_R).
$$
Entre los cortes canónicos de $R_4$ la pendiente relativa cambia en $\le K R_4^{-1/3}$. Se integra [115, (2)] para la variación de $v$ como en [123, §4]. La distancia de la media por fila del padre a $v(\lambda)$ cuesta, por [115, (6)] y los momentos polinómicos,
$$
   C_\epsilon\ell^\epsilon\big(B_{R_4}/R_4+
                        \ell^{-1}R_4^{-1/3}\big)
                   \le C_\epsilon'\ell^\epsilon\ell^{-7/3}.
$$
Este error sí es absorbible en (4), pues $s_R\le\ell^{7/6}$. Las hojas de altura $R$ usan las mismas medias de la raíz auxiliar y la misma comparación contra $\Delta_M(U)$ que en [135, §4]. Así se concluye (4).
