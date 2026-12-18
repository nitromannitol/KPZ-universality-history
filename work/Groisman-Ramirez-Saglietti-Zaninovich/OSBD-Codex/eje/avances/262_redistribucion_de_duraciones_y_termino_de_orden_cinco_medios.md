# Redistribución de las duraciones y un término de orden cinco medios

**14 de diciembre de 2026. Objetivo A.** Consideramos en una sola raíz una combinación de filas de visita obligatoria y filas libres. Su forma en escala grande se calcula ajustando las duraciones de los dos tipos a una misma pendiente de apoyo. La primera diferencia frente a pagar en proporción a la cantidad de visitas tiene coeficiente explícito.

## 1. Resultado

Sea una raíz de $m$ filas con relojes de Poisson independientes de tasa uno y tiempo $m\ell$, $1\le m\le\ell^P$ con $P$ fijo. De [259] tomamos $D_U$, la pérdida al exigir las visitas de un conjunto $U$ de filas, con piso en el máximo si resulta inviable. Escribimos
$$
      \alpha=|U|/m,\qquad \eta=1-\alpha,\qquad
      v(\ell)=a(\ell)-g(\ell),\quad a(\ell)=\ell+2\sqrt\ell.
$$
Sea $J$ el número de intervalos consecutivos máximos en que el indicador de $U$ es constante, contando ambos tipos. Por tanto $1\le J\le m$. Sea $\kappa$ de [114, §1]. Para cada $\epsilon>0$ y $A>0$, con probabilidad al menos $1-C_A\ell^{-A}$, simultáneamente para **todos** esos $m,U$ en una ventana de grado fijo,
$$
 \boxed{\displaystyle
 \left|\frac{D_U}{m}-\alpha v(\ell)
                  +\kappa^2\alpha(1-\alpha)\ell^{-5/2}\right|
 \le C_\epsilon\ell^\epsilon\left(
        \alpha(1-\alpha)\ell^{-3}
                      +\sqrt\ell\,(J/m)^{2/3}\right).}              \tag{1}
$$
Se permite aumentar $C_\epsilon$ según $A$ y la ventana. También vale en primera media para elecciones medibles, en el sentido de acotar la media del máximo del cociente entre el error y el paréntesis por $C_\epsilon\ell^\epsilon$. El resultado tiene precisión $o(\ell^{-5/2})$ en particular cuando $m/J\ge\ell^{9/2+\delta}$ para algún $\delta>0$ fijo. No se presupone un término de orden $5/2$ en la expansión de $g$.

## 2. Duración óptima a fracción fija o variable

Si $0<\alpha<1$, parametricemos las dos duraciones por fila por
$$
             s=\ell+\eta x,\qquad t=\ell-\alpha x,
        \qquad \Phi_\alpha(x)=\alpha g(s)+\eta a(t)
$$
en el intervalo $s>1,t>0$. Su promedio es $\ell$. Para cualquier $b_s\in\partial^+g(s)$ y $0\le x\le C\ell^{-1/2}$, $C$ fijo, [115, (2)] da
$$
 b_s-a'(t)
    =\kappa\ell^{-2}-\frac{x}{2\ell^{3/2}}
                         +O_\epsilon(\ell^{-5/2+\epsilon}).         \tag{2}
$$
Se usó $s-t=x$, la expansión ordinaria de las potencias explícitas y la cota independiente para el apoyo físico. Todas las constantes son uniformes para $0\le\alpha\le1$. Tomamos $C>2\kappa$ y una pérdida inicialmente menor que $1/2$. El signo de todos los apoyos de $\Phi_\alpha$ en cero es positivo y en $C\ell^{-1/2}$ negativo, pues son $\alpha\eta$ por las diferencias de (2). Hay un máximo interior, único por la concavidad estricta de $a$ en esta parametrización. En el máximo $x_*$ se cumple $a'(t_*)\in\partial^+ g(s_*)$. Por (2),
$$
                   x_*=2\kappa\ell^{-1/2}
                                     +O_\epsilon(\ell^{-1+\epsilon}).
                                                                    \tag{3}
$$
Esto vale incluso para fracciones que se acercan arbitrariamente a los extremos. En particular se alarga en $\eta x_*$ el tiempo por fila de visitas. Para evaluar el máximo integramos (2) sobre $[0,x_*]$, usando la absoluta continuidad de una función cóncava finita en un compacto interior y su derivada casi por doquier. El término principal es
$$
 \kappa\ell^{-2}x_*-\frac{x_*^2}{4\ell^{3/2}}
             =\kappa^2\ell^{-5/2}
                 -\frac{(x_*-2\kappa\ell^{-1/2})^2}{4\ell^{3/2}} .
$$
El error integrado es $O_\epsilon(\ell^{-3+\epsilon})$ y el cuadrado se absorbe por (3), usando una pérdida menor. En consecuencia
$$
       a(\ell)-\Phi_\alpha(x_*)
       =\alpha v(\ell)-\alpha\eta
                   \left(\kappa^2\ell^{-5/2}
                               +O_\epsilon(\ell^{-3+\epsilon})\right).
                                                                    \tag{4}
$$
A $\alpha=0,1$ tomamos como máximo el valor de la ley única a $\ell$, y la misma expresión es exacta. El uso de (2) es importante. Integrar un resto de la expansión de $g$ estimado solamente en valor no daría esta precisión para la ganancia.

## 3. Paso a los relojes

Para una palabra con tiempos de las marcas dados, el máximo crudo que exige $U$ es la composición por tiempos de corte de las $J$ franjas puras. En un intervalo de visita se usa el máximo de visitas a todas sus filas y en el otro tipo el libre. En efecto toda cadena da cortes compatibles, también si deja una franja vacía de cobros, y se concatenan las cadenas de las franjas con los mismos cortes. Las puntas se pueden tomar cerradas, pues las filas son disjuntas y casi seguramente no hay marcas simultáneas. Un corte que coincide con una marca no permite cobrarla dos veces. Se admite $-\infty$ en un bloque inviable antes de maximizar.

En el suceso simultáneo de [74, (1)–(3)] usamos como pendientes temporales de referencia $s_*$ en las franjas de visitas y $t_*$ en las libres. Ambas son comparables con $\ell$. Para el límite superior usamos el **mismo apoyo** $b_*=a'(t_*)$ en todas, y en el caso de un solo tipo el suyo en $\ell$. En cada franja de $h$ filas se tiene como cota su forma evaluada en el tiempo de referencia, más $b_*$ por la desviación de duración y un error $\le C_\epsilon\ell^\epsilon\sqrt\ell\,h^{1/3}$, aun para la duración efectiva no comparable por [74, (1)]. La suma de todas las desviaciones es cero. Para el límite inferior basta dar a cada franja de $h$ filas exactamente $hs_*$ o $ht_*$. Se suma [74, (3)] con el mismo precio de error, en particular hay viabilidad. Si los tamaños son $h_1,\ldots,h_J$ se tiene
$$
                    \sum_j h_j^{1/3}\le J^{2/3}m^{1/3}.
$$
Por tanto el máximo requerido difiere de $m\Phi_\alpha(x_*)$ en $O_\epsilon(\ell^{1/2+\epsilon}J^{2/3}m^{1/3})$. Aplicando [74, (3)] al libre de la raíz y luego (4) se obtiene (1).

Se usó el evento de [74] para todas las franjas puras, todas sus puntas y las referencias comparables de ambos tipos. No se hizo una unión exponencial sobre $U$ ni se dio a un corte escogido con los relojes la ley de un corte determinista. En primera media, el conteo total en toda la ventana tiene segundo momento polinómico y domina las pérdidas en el fallo. El término $\sqrt\ell(J/m)^{2/3}$ se acota inferiormente por una potencia fija de $\ell^{-1}$ y $v$ está acotado para $\ell$ grande. Cauchy–Schwarz con una potencia de excepción suficientemente grande da la afirmación de §1. $\square$
