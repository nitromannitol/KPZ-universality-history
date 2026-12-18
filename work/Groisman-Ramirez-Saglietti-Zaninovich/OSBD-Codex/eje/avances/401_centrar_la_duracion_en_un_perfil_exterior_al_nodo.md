# Centrar la duración en un perfil exterior al nodo

**15 de diciembre de 2026. Objetivo A.** En [373, (1)] hay un único término que no lleva la razón de amplitudes de las dos puntas. Es el que contiene la duración, porque la lectura de la duración canónica tiene saltos. Al centrar esa lectura fuera de la fibra de un nodo se puede usar el precio puntual de la diferencia de pesos. La disjunción se exige con un presupuesto mayor que en [156, §5]. El aumento de ese precio se compensa con el denominador del peso puntual.

## 1. Afirmación

Tomamos exactamente [373, §1], sus determinaciones de cargos, pagos de entrada y malla de §§2–3. En particular se consideran una raíz determinista de $M$ filas independientes de Poisson de tasa uno y tiempo $M\lambda$ con $\lambda\asymp\ell$, la frontera $f$, intervalos $A^+,A^-,J$ de tamaños comparables a $H$ y $R\ge\ell$ filas retiradas de $A^+$ para obtener $A^-$. Hay al menos $m$ filas libres a cada lado de la frontera. Todos esos datos son deterministas. Usamos
$$
  s_h=\sqrt\ell\,h^{1/3},\quad w_h=s_h^2,\quad
  q_h=h/\ell,\quad b=\lceil\ell^\xi(1+\sqrt{q_H})\rceil,\quad
  b_0=\lceil\ell^\xi(1+\sqrt{q_R})\rceil,\quad
  \theta=b_0/b,\quad T_d=b s_H/d^2\le1 .
$$
En particular $2b\le d\ell^{-\eta}$ y $d\le s_m\ell^{-\eta}$ para $\eta>0$ fijo. Para las sumas sin vecinos $S_j^\pm$ de [373, §4] y la lectura de duración $\Theta(C)$ de [156, §5] tenemos, para $1\le j\le n$ con $n$ fijo y para todo $\epsilon>0$,
$$
    \boxed{\displaystyle
     |\mathbb E[(S_j^+-S_j^-)\Theta(C)]|
        \le C_{\epsilon,n}\ell^\epsilon T_d^{j-1}
                                    w_H b_0/s_H .}                  \tag{1}
$$
Como consecuencia, con las convenciones de [373], se cumple
$$
 \begin{aligned}
   |\mathbb E(\delta(A^+,J)-\delta(A^-,J))|
     \le C_{\epsilon,n}\ell^\epsilon\theta\bigg[
       &T_d q_H(H^{-2/3}+1/s_H)\\
       &+\frac{b^2}{s_m}\{(d/s_m)^4+b/d+T_d^n\}
                              +q_H H^{-1/3} b/s_H\bigg] .           \tag{2}
 \end{aligned}
$$
Los topes y los polilogaritmos se toman como en las notas citadas, con el orden de excepción prefijado suficientemente grande según $n$ y las cotas de grado de la raíz. Escribimos $K$ para factores polilogarítmicos variables.

## 2. Una resta antes de acotar el cambio de lectura

Con $C=C_f$ y $F=F_f$ libre a la derecha, $\Theta(Y)$ se obtiene eligiendo el último corte de máximo de $Y+F$ y la canónica de últimos cruces del sufijo desde él. La duración en $J$ se centra por $\lambda|J|$ y se recorta a módulo $K_0 w_H$. Sea $I_i=[x_{i-1},x_{i+1}]$ el intervalo de un nodo de [125]. Definimos $C^{[i]}$ como $C$ fuera de $I_i$ y conservamos las alturas en ambos extremos. Dentro de $I_i$, si hay $n_i>0$ aumentos se ponen en las posiciones
$$
        x_{i-1}+\frac{r}{n_i+1}(x_{i+1}-x_{i-1}),
                                     \qquad r=1,\ldots,n_i .
$$
Se toma el perfil constante si $n_i=0$. La desviación de la cuerda es a lo sumo uno. Así se tienen ambos lados de los cortes sin empates con tiempos de la cara independiente casi seguramente. Este perfil es función de los datos exteriores de [125, §3] para el nodo. En la regularidad de [125, (1)] satisface
$$
              \|C-C^{[i]}\|_\infty\le Qd+1
                              \qquad\text{para todos los nodos}.
$$
Se usará sólo para definir la lectura. No se afirma que el perfil construido sea la salida de una fibra admisible.

Aplicamos [156, (4)] a cada signo para introducir los filtros y selectores de una misma partición, con la misma combinación finita de inclusión y exclusión de [156, §2]. En uno de los sumandos sea $e_i$ el producto del filtro determinista y del indicador de selección del nodo. Para el menor índice $i$ de un producto sea
$$
       L_i^\pm=\widetilde S_{j-1}^\pm([i+2,N])
$$
la suma seleccionada con esos filtros, e igual a uno si $j=1$. La contribución de esa partición y filtros es, salvo error de potencia arbitraria,
$$
     \mathbb E\sum_i e_i(W_i^+L_i^+-W_i^-L_i^-)
                           \{\Theta(C)-\Theta(C^{[i]})\}.            \tag{3}
$$
Para justificar la resta basta que cada sumando que contiene $\Theta(C^{[i]})$ tenga esperanza arbitrariamente pequeña en potencias. Desintegramos en el exterior de $I_i$ de [125, §3], con los relojes de la derecha fijados. Los factores $e_i$ y los selectores de los otros índices son invariantes en el tubo bueno, por admisibilidad en la misma partición. Los pesos de los otros índices están a distancia al menos dos. Las dos reglas de desplazamiento son invariantes en la fibra común por [373, §3]. Por tanto la cancelación de la media condicional de $W_i^\pm$ de [125, §3] se aplica a los multiplicadores indicados. Fuera del tubo bueno el peso es cero y las cantidades involucradas tienen topes polinómicos. Si se descompone primero $L_i^\pm$ en productos, se recorre una cantidad polinómica de índices a $j$ fijo. Queda probada (3). No se modifica el perfil en los pesos ni en la selección.

Por [373, (5)–(6)], simultáneamente en los índices y listas de filtros usadas, salvo fallo de potencia arbitraria y para todo $\alpha>0$,
$$
 \begin{aligned}
 |W_i^+L_i^+-W_i^-L_i^-|
 &\le |W_i^+-W_i^-|\,|L_i^+|+|W_i^-|\,|L_i^+-L_i^-|\\
 &\le C_{\alpha,n}K\ell^\alpha\,(b_0/d)\,T_d^{j-1}.                \tag{4}
 \end{aligned}
$$
Aquí se usa el precio puntual $b_0/d$ en vez de aplicar la identidad de cambio de [156, (3)] separadamente para cada duración.

## 3. Presupuesto de orden del paso

Sea $B_d=4(Qd+1)$, con el polilogaritmo de [125, (1)]. En la regularidad de [125, (1)], si la lectura cambia, el corte original y el corte del perfil auxiliar son ambos de déficit $\le B_d$ en la raíz original, completando los sufijos elegidos por prefijos libres a los cortes correspondientes. Para el corte auxiliar basta sumar dos veces la distancia uniforme de los perfiles al comparar los máximos. Al menos uno de los dos cortes está en $I_i$, pues fuera del intervalo los perfiles son iguales y el último máximo sobre la parte inalterada no puede cambiar si ambos están allí. La regla de lectura se aplica con los mismos relojes del sufijo.

Para cada $\alpha>0$ hay a lo sumo $C_\alpha\ell^\alpha$ índices con un corte de ese déficit en $I_i$, salvo fallo arbitrario. Para verlo tomamos una partición en celdas de ancho $l_d=d^2\ell^\tau$, con $0<\tau<\min(\alpha/2,\eta)$. Se cumple $l_d\le w_M$ y $B_d/\sqrt{l_d}\le\ell^{-\tau/4}$ para $\ell$ grande. Así [119, (3)] y Markov a orden alto dan $\le\ell^{\alpha/2}$ celdas relevantes salvo el fallo permitido. Cada una toca a lo sumo $C\ell^\tau$ intervalos $I_i$. Este agrandamiento es necesario para aplicar la cota de momentos con margen de potencia, ya que $B_d/d$ no es pequeño.

Como en [156, §5], si hay una marca común de los dos sufijos libres en las filas anteriores a $J$, la lectura coincide. En otro caso, sea $p=\max J-f\asymp H$. Si la primera marca común en las $p$ filas posteriores a $f$ corresponde a la fila $f+t$ de $J$, tomamos $h<t\le2h$ con $h=m,2m,4m,\ldots$ y $h<p$. Los dos sufijos son disjuntos en las primeras $h$ filas y tienen la misma cola después de la marca. Las fronteras al final de su fila y al final de $J$ son comunes. En las dos cadenas reales completadas consideramos las duraciones desde $f$ hasta la salida de la fila de la marca y hasta la entrada de $J$. Se desvían de $t\lambda$ y $(\min J-f-1)\lambda$ respectivamente en $\le K w_h$ por [08, (2)], pues las dos longitudes en filas están entre $m$ y $2h$ y $B_d/s_m\le\ell^{-\eta/2}$. Por sustracción la variación de la lectura es $\le K w_h$. Sin marca común hasta el final de $J$ se cobra $2K_0 w_H$ y hay disjunción en $p$ filas.

Las detecciones son en la misma raíz original para todo $i$. Para cada longitud $h$ de la lista, incluida $p$, por [119, (2)] la probabilidad de disjunción a ese presupuesto cuesta $\le K B_d/s_h$ más error de potencia arbitraria. Con la cuenta de intervalos anterior resulta
$$
     \mathbb E\sum_i |\Theta(C)-\Theta(C^{[i]})|
          \le C_\alpha K\ell^\alpha d
             \left(\sum_{h=m,2m,\ldots<p} w_h/s_h + w_H/s_p\right)
          \le C'_\alpha K'\ell^\alpha d\,w_H/s_H .                 \tag{5}
$$
En la suma diádica se usó $w_h/s_h=s_h$. Se absorben los fallos con los topes polinómicos. Multiplicando (5) por el precio de (4) en el acierto y acotando del mismo modo las excepciones, desaparece $d$. Sumamos la combinación finita de (3) y tomamos $2\alpha<\epsilon$ para obtener (1).

## 4. Sustitución en la interacción

En la combinación alternada del final de [373, §5] se usa (1) con $|\kappa_{\sqrt\lambda} p'(\lambda)|w_H\le C q_H H^{-1/3}$. Como $T_d\le1$, el precio de todos los términos de duración es $\le C_{\epsilon,n}\ell^\epsilon q_H H^{-1/3}b_0/s_H$. Los restantes términos de [373, (1)] ya tienen el factor $\theta$. Esto da (2). La mejora concierne a la diferencia de las dos interacciones y mantiene la comparación directa de [340] para la interacción que queda una vez hecha la retirada. $\square$
