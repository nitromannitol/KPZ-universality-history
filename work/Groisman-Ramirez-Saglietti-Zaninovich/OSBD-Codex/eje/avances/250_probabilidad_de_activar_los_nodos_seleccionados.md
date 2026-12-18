# Probabilidad de activar los nodos seleccionados

**14 de diciembre de 2026. Objetivo A.** Se usa la raíz reducida de [152]. El déficit en esa raíz puede ser mayor que la escala de la banda que se remuestrea. El número de pares de celdas necesario crece con un exponente sumable respecto de la distancia de la fila al extremo.

## 1. Enunciado

Usamos las condiciones de [156, §1] en el rango $\ell^{1/2}\le m\le H/4$, $H\le\ell$. En particular la raíz determinista tiene $M$ filas de Poisson independientes de tasa uno, $\ell^{1+c}\le M\le\ell^P$, tiempo $M\lambda$, $\lambda\asymp\ell$. Los intervalos $A,J$ de tamaños en $[H/4,H]$ tienen márgenes macroscópicos, $H\le M\ell^{-c_2}$ y distan al menos $m$ filas libres de su frontera intermedia $f$. Además $\max J-f\le C_0H$. Se toman los cargos nulos de [136] y $b=\lceil\ell^\xi\rceil$, $0<\xi<1/4$, con los márgenes de $d$ de [152, §1]. Escribimos $q_h=h/\ell$, $s_h=\sqrt\ell h^{1/3}$, $w_h=s_h^2$, $T_H=b s_H/d^2\le1$ y $L_H=b^2q_H^2/s_m$.

Para todo $n\ge1$ fijo, toda suma seleccionada $\widetilde S_a(I)$ de [156, §2] de orden $1\le a\le n$ satisface
$$
     \Pr\{\text{alguna de esas sumas no es cero}\}
               \le C_{\epsilon,n}\ell^\epsilon q_H .               \tag{1}
$$
Se admite todo intervalo $I$ de índices y todas las restricciones de admisibilidad e inclusión y exclusión del cálculo de esa nota. Como consecuencia para todo $\epsilon>0$,
$$
 \begin{split}
 |\mathbb E\delta(A,J)|\le C_{\epsilon,n}\ell^\epsilon\bigg[
   &T_H q_H\big(H^{-2/3}\sqrt{q_H}+H^{-1}+s_H^{-1}\big)\\
   &+L_H\big((d/s_m)^4+b/d+T_H^n\big)
            +q_H^2 H^{-1/3} b/s_H\bigg].                          \tag{2}
 \end{split}
$$
La ley de (1)–(2) es la ordinaria en la raíz, sin condicionar en la elección de nodos. En (2) se anulan los costos en inviabilidad de las visitas completas.

## 2. Una banda a déficit aumentado

Trabajamos en una raíz de altura $M'$ comparable a $M$ con la misma pendiente y márgenes. Para una fila interior $i$ con margen macroscópico, consideremos la banda de $9r$ filas centrada en ella como en [136, §2], con $\ell^{1/2}/50\le r\le H$, y sea $B_r=s_H/s_r=(H/r)^{1/3}$. Para un polilogaritmo $K_0$ fijado, consideremos la existencia de una cadena de déficit $\le K_0s_H$ en esa raíz, tal que la canónica libre **entre los dos cortes de esa cadena en la banda** omita $i$. Afirmamos que la probabilidad es
$$
                        \le C_\epsilon \ell^{-1+\epsilon}
                                      (H/r)^{5/6}.                 \tag{3}
$$
El tamaño $H$ no determina los extremos de la cadena. La pérdida de (3) respecto de [136, (3)] es por el déficit autorizado. En lo que sigue $K$ admite ajustes polilogarítmicos.

Remuestreamos la banda entera por una copia independiente. Por [08, (2)], simultáneamente para las testigos iniciales y el nuevo óptimo, la duración $v$ en la banda satisface salvo fallo de potencia arbitraria
$$
                |v-9r\lambda|\le K w_r\sqrt{B_r}.
$$
En efecto $r^{-1/3}\sqrt{B_r}=H^{1/6}/\sqrt r=O(\ell^{-1/12})$. Las duraciones son comparables con $r\ell$. A cortes idénticos de esas duraciones los pesos libres de la banda en ambas realizaciones difieren en $\le K s_r$ por [113, §1] en la ventana polinómica. Se usa el centro a la duración efectiva, con redondeos interiores y exteriores de tiempo de paso uno. El dato incluye los dos lados de los cortes. Trasladando el nuevo óptimo al sistema inicial y cada testigo inicial al nuevo por reoptimización en la banda, se conserva en el nuevo sistema una cadena con sus cortes originales de déficit $\le K' s_H$, por el mismo argumento que en [136, §2].

En la entrada de la banda, en el nuevo sistema, se listan las celdas de ancho $w_H\ell^\delta$ con algún corte a déficit $\le K's_H$, con $\delta>0$ arbitrariamente pequeño respecto de $c_2$. Ese ancho es $\le w_{M'}$ y $K's_H/(s_H\ell^{\delta/2})\le\ell^{-\delta/3}$. Por [119, (3)] son $\le\ell^\delta$ celdas salvo fallo arbitrario, tomando momentos suficientemente altos. Cada una se subdivide en $\le C\ell^\delta B_r^2$ celdas de ancho a lo sumo $w_r$. Por la cota de duración, para cada una se cubren los cortes de salida posibles con $\le K\sqrt{B_r}$ celdas de ancho a lo sumo $w_r$.

Se trunca la lista a $K\ell^{2\delta}B_r^{5/2}$ pares. Sólo se necesita para esta lista la caja nueva. Retiradas las condiciones de regularidad, la banda original es independiente de ella. Dado un par de la lista, [08, (6)] para la fila central tiene precio $K/\ell$, incluyendo todas las elecciones en esas celdas. Se usa como pendiente la diferencia de **centros del par** dividida por $9r$. Es comparable con $\lambda$ uniformemente porque $K w_r\sqrt{B_r}=o(r\ell)$, y admisible aunque el error respecto de $9r\lambda$ supere los múltiplos polilogarítmicos de $w_r$. Los parámetros de [08, (6)] son uniformes en un compacto de pendientes relativas. Por unión y $B_r^{5/2}=(H/r)^{5/6}$ se obtiene (3) tomando $2\delta<\epsilon$.

## 3. La raíz reducida

Sea $p_0=\max J-f$ y retiremos las $p_0$ filas posteriores a $f$ como en [152, §2]. El perfil $R(x)=C(x)+F^{\rm ext}(x+p_0\lambda)$ tiene máximo $\bar L$ en la raíz reducida de $M'=M-p_0$ filas de la misma pendiente. Es una raíz ordinaria de Poisson, pues sólo se recortan y trasladan dominios deterministas de filas independientes. En el corredor de los nodos usa en el prefijo exactamente los relojes originales.

En la regularidad, si una suma seleccionada de orden positivo es distinta de cero hay un índice $j$ seleccionado con $W_j\ne0$. Como $g=[C-C_A]_b\ge0$, por [125, (3)] se tiene $g(x_j)>0$. La selección y el módulo de $R$ en celdas de ancho $w_H$ dan
$$
                       R(x_j)\ge\bar L-K_0s_H .
$$
En efecto, se usa la propiedad 2 de [152, §2] en el extremo izquierdo seleccionado y el control de oscilación de la propiedad 1, válidos para las particiones de [156, §2]. El número de particiones es fijo para $n$ fijo. La canónica de $C(x_j)$ debe omitir alguna $i\in A$, pues de lo contrario el prefijo con las visitas tendría ese mismo peso. Se completa con una cola libre de la raíz reducida.

Para cada $i\in A$ tomamos determinísticamente
$$
                r_i=\left\lfloor\frac{\min(H,f-i)}{20}\right\rfloor.
$$
Como $f-i\ge m\ge\ell^{1/2}$ el radio es admisible en (3), y la banda entera queda en las primeras $f$ filas, con margen de proporción fija en la raíz. Por herencia de la canónica en la banda, igual que en [136, §4], se tiene el suceso de (3) para $i,r_i$. En particular no se une sobre nodos. Sumamos sólo sobre $i$ y usamos
$$
     \sum_{i\in A}(H/r_i)^{5/6}
              \le C H + C H^{5/6}\sum_{j=1}^H j^{-5/6}\le C'H .
$$
Esto prueba (1) tras sumar las excepciones de potencia arbitraria.

## 4. Inserción en la expansión finita

En [156, §6] se emplea [249, (1)] en lugar de [155, (1)]. En efecto cada test se obtiene recortando una suma seleccionada a módulo $C_{\alpha,n}\ell^\alpha T_H^a$ y dividiendo por ese tope, con $1\le a\le n$. El recorte es escalar y lleva cero a cero. Lee sólo hasta $f$ y desde $\max J+1$, como allí. Su probabilidad de no anularse está acotada por (1). En [249] se usa la longitud de $J$, comparable con $H$. Las pérdidas de (1), del recorte de [156, (2)] y de [249] se toman arbitrariamente pequeñas. Así para cada orden $a$ el precio del residuo centrado es
$$
     C_{\epsilon',n}\ell^{\epsilon'} T_H^a q_H
                      (H^{-2/3}\sqrt{q_H}+H^{-1}+s_H^{-1}).
$$
El precio de la duración de [156, (7)] y los de [156, (5)–(6)] quedan intactos. Por $T_H\le1$ y $n$ fijo se obtiene (2).
