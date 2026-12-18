# Calibración común y sustituciones interiores

**13 de diciembre de 2026.** Aplicación de [36] y [41] con las leyes concretas de [44]. El mismo ajuste sirve en productos de distintos números de piezas. Los factores a ambos lados de la posición variada serán referencias completas.

## 1. Datos

Se conservan las hipótesis de [52, §1] y se exige
$$
     \eta=\xi/(10^4 p),\quad \sigma=\eta,\quad
      0<\rho<\sigma/10,\quad h\ge100(p+10)/\sigma.
$$
Para el modelo de [34] usamos el exponente de crecimiento $p$ y el umbral $\delta>0$ fijo suficientemente pequeño como en [41]. Sea $n$ un entero suficientemente grande, fijo antes de $\ell$. Se elige una altura $m_0\le u<m$, que usaremos como altura común de las piezas principales. Se mantiene $\lambda\in J_m$, donde $m$ es la altura actual de la inducción, y $m_b<m\le\ell^\nu$. Pongamos
$$
                  \epsilon=n^{-\eta},\qquad L=\epsilon^{-2}.
$$
El umbral de $\ell$ puede depender de $n$ y de los demás parámetros fijados. No se requieren estimaciones cuando $n$ crece con $\ell$.

**Ajuste.** Hay coeficientes reales deterministas $a,b$ tales que en las unidades de $u$ se pueda usar
$$
     Q'_u(x,y)=Q_{u,\lambda}(x,y)+a+b(y-x),\qquad
      |a|\le C e_u\epsilon^{-2p},\quad
      |b|\le C e_u\epsilon^{-2p-1},                              \tag{1}
$$
con el ajuste de [34, (6)] en las celdas de [41, (3)]. La constante $C$ no depende de $n$. En particular se obtienen coeficientes de centro crudo
$$
        A_*=A_u-a\,s_u/u,\qquad B_*=B_u-b\,s_u/w_u                \tag{2}
$$
que dependen sólo de las leyes y parámetros fijados en el ajuste, sin dependencia de los perfiles ni de la posición que vaya a cambiarse.

**Estimación interior.** Sea $c_0>0$ fijo y sea $r$ entero con
$$
           n^{10\eta}\le r\le n,\qquad r\le t/u\le2r,\quad t\le m.
$$
En un producto de altura $t$ con **tres** factores, tomemos el del medio de altura $u$, y a ambos lados factores de referencia de altura al menos $c_0t$. Usamos los perfiles en $[-R_0,R_0]$ de [52]. Para el cambio de la pieza central de $P_u$ a $Q'_u$ al tope $W$ se tiene
$$
        \limsup_{\ell\to\infty}\frac{|L_{\rm int}(W)|}{e_u}
              \le C_{c_0}\log^{C_{c_0}}(2+r)
                          \epsilon^{-4p-3}r^{-1}.                \tag{3}
$$
Las constantes pueden depender de $R_0$ y de los parámetros generales, pero no de $n,r$ ni de las proporciones de altura dentro de los rangos fijados. El umbral inicial de $n$ puede depender de $c_0$. La afirmación es para todas las posiciones y alturas pertinentes con la misma ley de la pieza. Los perfiles y el umbral de la prueba se fijan antes de revelar los factores.

## 2. Sistemas de leyes de las celdas

Para cada entero $l\ge1$ con $lL\le R_e$ tomemos en $[0,l]^2$ las leyes de
$$
                \epsilon K(Lx,Ly),\quad K=P_u,Q_{u,\lambda}.
$$
Por [44, §2] están bien definidas, son reales acotadas muestra a muestra y tienen las condiciones de medibilidad e integrabilidad de [34]. La invariancia por traslación simultánea permite usarlas también para intervalos con otro origen. Para $lL>R_e$ elijamos **en ambos sistemas** la ley de la hoja escalada $\mathcal S_\epsilon$ de [36, §2] restringida a ese cuadrado. En [34] no se pide consistencia entre longitudes. Las longitudes especiales no se usarán como restricciones del núcleo verdadero en la ventana de inserción.

La cota de [34, (1)] vale incluso con lado derecho $d l^p$, $d=e_u\epsilon^{1-2p}$, por (B) en $u$ al multiplicar las alturas por $\epsilon$. Para cada lista finita fijada según $\epsilon$ en [36, §6], la proximidad del sistema real a la hoja escalada en las mismas pruebas tiende a cero. Para la referencia es consecuencia de [DOV, Teo. 1.3] en el compacto fijo $[0,lL]^2$, en el acoplamiento con momentos, pues el error en esperanza es a lo sumo $\epsilon$ por la esperanza de la norma uniforme de la diferencia. Para la ley real se suma $d l^p\to0$. Esto vale uniformemente para $u\ge m_0$ y para $\lambda$ bajo consideración. Sólo hace falta una lista finita, aunque pueda depender de $n$.

[36, (10)] con $n$ suficientemente grande para la pequeñez de $\epsilon$ y luego $\ell$ suficientemente grande da en las unidades de la celda un traslado $a_c+b_c(y-x)$ del sistema real con
$$
                 |a_c|\le C d,\qquad |b_c|\le C \epsilon^{-3}d .
$$
Por [36, §1] la diferencia de los escalares de (1) de esa nota es [34, (5)] con su orden de productos, así que las dos igualdades de la calibración son [34, (6)]. Se traslada el sistema real en **todas** las longitudes, incluidas las auxiliares. Al volver a las unidades de $u$ se tiene $a=a_c/\epsilon$, $b=b_c/(\epsilon L)=\epsilon b_c$, de donde (1). En las leyes auxiliares el costo adicional de cada prueba en unidades de celda es $\le |a_c|+l|b_c|$, absorbible por $C e_u\epsilon^{-2p-1}\epsilon^{1-2p}l^p$ al ser $p\ge1$ y $\epsilon\le1$. Esto da la condición para las duraciones largas de [41, §1] después del ajuste. Las leyes en las ventanas verdaderas admiten [52, §1] con $J_u\le C e_u\epsilon^{-2p-1}$. Se ha elegido el tamaño de celda sin conocer el producto concreto de (3).
## 3. Restricción de los dos cortes e inserción

Escribamos $N=r^{1/3}$, $\tau=u/t$ y $b_1,b_2$ para las raíces cúbicas de las alturas de los flancos divididas por $u$ antes de extraer la raíz. Se tiene
$$
      c_0^{1/3}N\le b_i\le 2^{1/3}N,\qquad
          (2r)^{-1}\le\tau\le r^{-1},\quad
                 N^{-1/2}\le\epsilon\le N^{-\sigma}.
$$
Para la primera desigualdad de $\epsilon$ basta $r\ge n^{6\eta}$ y para la segunda se usa $N\le n$, $\sigma=\eta$. En las unidades de $u$ los perfiles de los flancos son $b_i H_i(\cdot/b_i^2)$ en la orientación correspondiente, con los datos de entrada en compactos fijos de tamaño según $c_0,R_0$ en sus unidades. Para el flanco derecho se entiende $H_2$ como función de su entrada desde la izquierda con los datos aplicados por la derecha, como en [31, §1]. Las dos franjas son independientes y la pieza central es independiente de ambas.

Fijemos $T_0=\log^B(2+N)$ con $B$ suficientemente grande fijo. En unidades de $u$ tomemos el intervalo $I=[-U,U]$ con
$$
             U=L\left\lceil T_0\tau^{-2/3}/L\right\rceil.
$$
La ventana correspondiente en unidades de $t$ tiene radio $T'=U\tau^{2/3}$ entre $T_0$ y $2T_0$ ya que $L\le N$. Para $n$ suficientemente grande se tiene $T_0\ge8R_0$ y para $\ell$ suficientemente grande, $2U\le R_e$, $2T_0<W$. Se puede sustituir $W$ por $T'$ con costo en límite superior dividido por $e_u$ a lo sumo
$$
 C_{c_0}\epsilon^{-2p-1}\left(
     r^{-\lambda_h} T_0^{p-(2-\rho)h}
           +r^{(2p-1)/3}(1+r)^2 e^{-c T_0^2}\right).
                                                                    \tag{4}
$$
En efecto se usa [48, (7), (10)] desde el tope **fijo** $T_0$ hasta $W$ y (7), (9) para el paso parcial desde $T_0$ hasta $T'$. En ese paso se puede usar el mismo fallo que en $[T_0,2T_0]$. En ambas aplicaciones se toma la distancia de §2 y hay tres factores con $\kappa\le C_{c_0}r$. El polinomio fijo extra en $T_0$ se absorbió en el exponencial. Se puede pasar a subsucesiones para los límites de las fracciones. (4) está acotado por $C_{c_0}\epsilon^{-2p-1}r^{-2}$.

En $I$ se verifican las condiciones de [41, §1]. Su longitud es a lo sumo $C T_0 N^2$, con puntas en $L\mathbb Z$. Verifiquemos el margen de [41, (2)]. La suma de los perfiles de los dos flancos en cero es al menos la suma de los máximos de sus entradas en unidades de $u$ menos $C N(1+E)$ si los errores sobre las parábolas en las dos ventanas, en sus unidades propias, tienen norma $\le E$. En las bandas a distancia $\le3N^2$ de las puntas, las coordenadas en las franjas propias tienen módulo $\ge c T_0$ y los soportes de entrada están en compactos fijos. Por tanto la misma suma de caras es a lo sumo la suma de los máximos de entrada menos $c N T_0^2$ más $C N E$. Las constantes admiten dependencia de $c_0,R_0$. Tomamos $E$ una fracción suficientemente pequeña de $T_0^2$. Por [DOV, Prop. 10.6] para las dos hojas y [DOV, Teo. 1.3] para la aproximación en cada compacto fijado antes de crecer $\ell$, el fallo es $\le N^{-100(p+10)}$ para $B$ y $N$ grandes y luego alturas suficientemente grandes. Para la uniformidad basta abarcar las ventanas en un compacto común de radio $C_{c_0,R_0} T_0$ y reservar una holgura de uno para la aproximación. El margen resultante domina $2/\epsilon$ ya que $1/\epsilon\le\sqrt N$. Las referencias son a [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309).

Por [41, (10)] la sustitución con los dos cortes restringidos a $I$ cuesta, en unidades de altura de $u$,
$$
               C_{c_0}\log^{C_{c_0}}(2+N)
                     e_u\epsilon^{-4p-3}N^{-2}.
$$
El umbral se ha transformado determinísticamente a esas unidades. Las entradas de esta aplicación eran fijas antes del muestreo, incluida la elección del intervalo de prueba. La estimación es del módulo **después** de promediar las dos caras. Multiplicamos por $\tau^{1/3}\le N^{-1}$ y agregamos (4), obteniendo (3). El traslado afín es el mismo de §2 en todos los usos, puesto que [41, §5] sólo requiere las dos anulaciones con las leyes de celda y sus cotas de tamaño, sin otra modificación según los flancos.
