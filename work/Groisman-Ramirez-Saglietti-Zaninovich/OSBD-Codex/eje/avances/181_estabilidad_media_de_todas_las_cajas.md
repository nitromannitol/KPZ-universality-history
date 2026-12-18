# Estabilidad media de todas las cajas al sustituir el centro

**13 de diciembre de 2026.** Controlamos el efecto de cambiar los relojes en un entorno de la fila cero para todas las cajas de un compacto. La comparación tiene en cuenta que el valor del corte en la zona común puede depender de la dirección y de la caja. En la primera parte sólo localizamos los cortes de una partición, sin interpolar toda la trayectoria.

## 1. Estimación

En [180, §1] fijemos $B\ge2$, $A>0$ y sigamos con $J$ direcciones de $\mathcal J$. Tomemos dos familias de sistemas de ese tipo, la primera con todos los relojes originales comunes y la segunda completando con relojes privados. Usamos $Y_k$ de [170, (1)] y su versión $\widetilde Y_k$ en el segundo sistema de la misma dirección. Dado $0<\xi<1$ existe una elección de constantes $0<\delta<1/(100B)$, $M>0$, $C>0$ según los parámetros fijos, tal que si para cada $k$ se conservan los relojes originales al menos en
$$
        \delta K<|r|\le (2B+2)K,\qquad
          |t-r\ell_k|\le M w_k \Lambda^{1/3},                      \tag{1}
$$
con regiones de copia deterministas, se tiene para $J\ge C\Lambda^2$,
$$
       \#\{k\in\mathcal J:\|Y_k-\widetilde Y_k\|_B>\xi\}
                                   \le \xi J                      \tag{2}
$$
salvo probabilidad $O_A(n^{-A})$. En el acierto hay finitud en $\mathcal D_B$ para todos los campos crudos involucrados.

En particular podemos conservar exactamente (1). En ese caso las copias de índices con separaciones mutuas al menos $C'K^{2/3}\Lambda^{1/3}$ son independientes, con $C'$ fijo suficientemente grande según $M,\delta$. En efecto la distancia de las rectas en una fila común es al menos $|r|\ell |k-k'|/(4K)$.

## 2. Partición de las consultas

Cada consulta $Y_k(x,s;y,t)$ del compacto tiene niveles inicial y final $i=\lfloor ks\rfloor$, $j=\lfloor kt\rfloor$. Para $n$ grande
$$
         j-i\ge K/(2B),\quad |i|,|j|\le (2B+1)K,\qquad
                            |x|,|y|\le B .
$$
Sean $q,H$ las mayores potencias de dos a lo sumo $K/\Lambda^6$ y $K/(100B)$ respectivamente. Para $n$ grande $q<H$. Partimos las filas de la recta entera con los cortes
$$
      \pm q,\ \pm 2q,\ \ldots,\ \pm H,\ 
                   \pm 2H,\ \pm 3H,\ \ldots ,
$$
donde entre $q$ y $H$ se usan las potencias de dos. Se trata de bandas de filas abiertas a izquierda y cerradas a derecha, también en el lado negativo. Intersectamos la partición con $(i,j]$. Si la primera o la última pieza es incompleta, se la une con la pieza siguiente o anterior respectivamente. Las dos uniones nunca interfieren porque las alturas son $\le \max(H,2q)$ antes de unir y $j-i\ge 50H$.

Hay a lo sumo una pieza que usa parte de $(-q,q]$. La llamamos central y su altura está entre $q$ y $4q$. Cada otra pieza verifica (1) de [180] con $m$ igual al menor tamaño de las bandas de la partición original que intervienen en ella, y $C_0$ según $B$. En efecto las alturas consecutivas están a razón entre $1/2$ y $2$, se conserva al menos una completa, y todas las filas de la pieza tienen módulo entre $m$ y $C_0m$ por construcción. Para cada etiqueta $d=m/K$ hay a lo sumo $C_B$ piezas por consulta. Si una pieza no central usa una fila de módulo $\le\delta K$, su etiqueta es $\le\delta$.

Con fallo de orden arbitrario se cumplen las siguientes condiciones simultáneamente en todas las consultas y sistemas, usando [167, (1)] y [168, (4)] en ventanas de grado adecuado.

* Cada consulta es viable y todos los cortes de sus óptimos y todas sus marcas están en $|t_*-r_*\ell_k|\le M w_k\Lambda^{1/3}$, para la correspondiente fila o nivel $r_*$ y tiempo físico $t_*$. Se usa la recta por las puntas de la consulta, a distancia $\le B w_k$ de la recta central. La pendiente efectiva por fila es comparable con $\ell$.
* En cualquier pieza central, para todas las posiciones de las puntas de módulo $\le 4M\Lambda^{1/3}$, se tiene para el residuo de [180, §1]
$$
             |Z_k|\le C_A\Lambda^{2/3}(q/K)^{1/3}
                                   = O_A(\Lambda^{-4/3}).         \tag{3}
$$
En efecto sólo la localización por anillo de [180, (1)] podría faltar. La prueba de [180, (3)] usa únicamente la altura de la banda y el rango de posiciones, de modo que se aplica directamente. Usamos $M\ge B+1$ fijado en la primera condición.

## 3. Localización de los cortes de la partición

Para una consulta con posiciones $x,y$ y una sucesión de posiciones en los cortes, definimos la energía como en [178] por
$$
                \sum_{l=1}^p
                     \frac{(e_l-e_{l-1})^2}{(i_l-i_{l-1})/k}
$$
con $i_0=i,i_p=j,e_0=x,e_p=y$. Cuando todas las posiciones tienen módulo $\le R$, $B\le R\le 4M\Lambda^{1/3}$, la suma de los valores óptimos normalizados entre esas puntas difiere de menos esa energía en módulo a lo sumo
$$
               C_B E_k(1,R)+C_A\Lambda^{-4/3},                   \tag{4}
$$
con $E_k$ de [180, §1] en cada sistema. Se usa (3) y el número de piezas por etiqueta. Los fallos de viabilidad se excluyen simultáneamente por [180, (3)] y (3) de esta nota. El valor de la consulta es al menos la suma a través de las posiciones de la recta entre sus puntas, cuya energía es $\le C_B'$, y para los cortes heredados de una trayectoria óptima hay igualdad con la suma a través de ellos.

Tomemos $R_0$ grande según $B$ y todos los $R=2^l R_0$, $l\ge0$, hasta el primer término $\ge M\Lambda^{1/3}$. Si en los cortes de una trayectoria óptima hay un módulo mayor que $R_0$, elegimos el primer $R$ que cubre todos sus módulos. Hay un corte que dista más de $R/2-B$ de $x$. Por Cauchy–Schwarz y la cota superior de $(j-i)/k$, la energía es $\ge c_B R^2$ para $R_0\ge4B$. Comparando con la recta en (4), se necesita para ese $R$
$$
                          E_k(1,R)\ge c'_B R^2                    \tag{5}
$$
si $R_0$ era suficientemente grande.

Si $J\ge\Lambda^2$, por [180, (2)] con $D=1$ y $C_1=4M$, en su evento de acierto la proporción de índices para los cuales (5) ocurre en alguno de los dos sistemas y algún nivel es a lo sumo
$$
                  C_A''\sum_{R=2^lR_0,\ l\ge0}
                \frac{(1+\log R)^{2/3}+R^{1/3}+1}{R^2}.
$$
Eligiendo $R_0$ suficientemente grande se hace $\le\xi/2$. La estimación de [180] se usó con parámetros independientes de $R_0$. Para $n$ grande el rango de radios incluye $R_0$.

## 4. Sustitución en ambos sentidos

Para los restantes índices, todos los cortes de las particiones elegidos en cualquier óptimo de cualquiera de los dos sistemas tienen módulo $\le R_0$. Si una pieza no usa ninguna fila de módulo $\le\delta K$, las marcas de la trayectoria óptima del primer sistema están en la parte común (1). Se mantienen. En las otras piezas usamos un óptimo del segundo sistema a través de los mismos cortes, concatenando en el sistema de destino sin marcas simultáneas en filas distintas. Los centros y los términos de energía son iguales. Con la misma construcción en el sentido opuesto obtenemos simultáneamente
$$
    \|Y_k-\widetilde Y_k\|_B
        \le C_B\left(E_k(\delta,R_0)+\widetilde E_k(\delta,R_0)\right)
                                               +C_A'\Lambda^{-4/3}.
                                                                    \tag{6}
$$
Para la pieza central se usó (3), y para las demás, la condición sobre sus etiquetas de §2. El último sumando se puede incluir también cuando la pieza central no aparece.

Con $J\ge C\Lambda^2$ la media del lado derecho, calculada sobre todos los índices, es por [180, (2)] a lo sumo
$$
     C_A'''\left(\delta^{1/3}(1+\log(R_0/\delta))^{2/3}
                        +(R_0/C)^{1/3}
                        +\delta^{1/9} C^{-2/3}\Lambda^{-4/9}
                        +\Lambda^{-4/3}\right).
$$
Las estimaciones de cada sistema se aplican con constantes independientes de las regiones conservadas. Por tanto, con $M,R_0$ ya fijados, podemos elegir $\delta$ suficientemente pequeño y $C$ suficientemente grande para hacer esa media $\le\xi^2/2$ para $n$ grande. Esto añade a lo sumo $\xi J/2$ excepciones con error $>\xi$. Se deduce (2), con suma de fallos de orden arbitrario tras ajustar los exponentes iniciales.
