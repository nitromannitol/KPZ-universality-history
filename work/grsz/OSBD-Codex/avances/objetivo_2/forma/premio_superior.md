# Excesos en intervalos de tiempo arbitrarios

**Sin (CU).** Usaremos las potencias $\theta,\Theta$ y unidades $B=B_T$, $R=R_T$ de [escalas](escalas.md). Las coordenadas transversales divididas por $R$ se escriben $x,y$. El precio $Z$ de un tramo se centra a su propia duración. Escribimos $D$ para su oscilación transversal, en unidades de $R$. Las celdas de índice $a$ son $a\le x<a+1$, admitiendo un desplazamiento común determinista en toda la caja. Demostraremos que para $T\ge1$ existen constantes positivas locales uniformes $C,d,k$ tales que
$$
 \boxed{\quad
 \mathbb P\left\{\begin{array}{l}
        \exists\,\pi\text{ en algún subintervalo de }[0,T],\\
          \text{de inicio en la celda }a,\quad Z/B+kD\ge l
            \end{array}\right\}
                                  \le C e^{-d l},\qquad l\ge1 .
 \quad}
 \tag{ExcesoTotal}
$$
Vale con la celda de llegada fijada en vez de la de inicio. El conjunto de tiempos libres complica una estimación directa. Usaremos primero una malla diádica y luego el corte de un camino de gran premio en certificados disjuntos.

## 1. Una estimación simultánea de potencia

Fijemos $0<\xi<\theta/8$. Hay una variable $V\ge1$ con normas de todo orden uniformemente acotadas tal que para todos los tramos de todos los subintervalos de duración $s$, $\delta=(1+s)/T$,
$$
              Z/B\le V\delta^{3\theta/4}(1+|x|)^\xi
                                 -k\delta^{-\theta} D .
 \tag{Tramos}
$$
Vale con $y$ en lugar de $x$. Además desde cada punto inicial dado se puede recorrer ese subintervalo con
$$
                -Z/B+k'\delta^{-\theta} D
                          \le V\delta^{3\theta/4}(1+|x|)^\xi .
 \tag{TramosInf}
$$
También con salida prescrita y $y$ en el miembro derecho.

Adaptamos [coronas §1](../coronas.md). Partimos diádicamente hasta piezas de duración entre uno y dos. Para cada pieza de nivel $a$ con duración $u=2^{-a}T$ usamos celdas propias de ancho $R_u$ con los mismos ejes físicos. Para cada trayectoria de toda esa pieza de índice de partida $b$ e índice final $b'$,
$$
           Z/B_u\le W\,2^{a\theta/16}(1+|b|)^\xi-k_0|b-b'|.
 \tag{Paso}
$$
Hay asimismo para cada inicio un camino con $-Z/B_u+|b-b'|\le W\,2^{a\theta/16}(1+|b|)^\xi$. Se usan también ambas versiones referidas a la salida. En efecto (CeldaPrevia), disminuyendo su $k$ a la mitad, da momentos uniformes de todo orden para el máximo del exceso a $b$ prescrito, por suma en $b'$. En la cota inferior se usa el desplazamiento característico redondeado y [PuentesLibres](puentes.md) en cada celda. Para la falta de acceso se usa la vertical con costo polinómico en $1+u$, de fallo exponencial en $u$ para el acceso de alguno en esa celda. En el último nivel ambas afirmaciones valen para subintervalos arbitrarios de una pieza, por extensión vertical a la pieza completa para (Paso), con cambio de la posición en las coordenadas transversales acotado, y por el uso directo de la vertical en la cota inferior. La unión sobre $b$, $2^a$ piezas y $a$ usando orden suficientemente alto da para $W$ todas las normas fijas.

Descomponemos el intervalo consultado en a lo sumo dos piezas por nivel más dos fragmentos finales. Para (Tramos) se permite cortar también en dos puntos con oscilación máxima o sus límites, aumentando por una constante el número por nivel. Sea $D_*$ la suma de los desplazamientos transversales en módulo en esas piezas, en unidades de $R$. En la cota superior $D_*\ge D$. En cada corte usado, el módulo de la posición en esas unidades es $\le|x|+D_*$. Por (Reloj),
$$
  \frac{B_u}{B}(1+|b|)^\xi
          \le C (u/T)^{\theta(1-2\xi)}(1+|x|+D_*)^\xi,
       \qquad
    \frac{B_u}{B}\frac R{R_u}=\frac B{B_u}\ge d(T/u)^\theta .
$$
Al sumar (Paso), se paga el redondeo $\le1$ en $|b-b'|$ con el término positivo. La suma de los términos positivos normalizados se acota por
$$
               C W\delta^{5\theta/6}(1+|x|+D_*)^\xi
$$
porque $1-2\xi-1/16>41/48>5/6$ al usar $\theta<1/3$. Las duraciones de las piezas son $\le 2\delta T$. La suma de los descuentos domina $d'\delta^{-\theta}D_*$. Absorber $D_*^\xi$ con la mitad del descuento y una potencia de $1+W$ da (Tramos). Para (TramosInf) se van eligiendo las conexiones de la segunda cota, sin cortar en extremos interiores de la oscilación. El mismo cálculo da un camino con $-Z/B+k'\delta^{-\theta}D_*$ controlado. La oscilación interna se paga aplicando (Tramos) a ese camino y usando la mitad de la cota de $-Z/B$ para el descuento de $D$, reduciendo $k'$ y aumentando $V$. Todos los mayorantes valen también para los límites de las posiciones en los cortes. La existencia de un camino que supera un umbral en un subintervalo libre es medible por las listas de marcas, como en [extremos §3](extremos.md).


## 2. Certificados en un mismo intervalo

Fijemos $z=r$ o $r\pm b/B$ con $b>0$ fijo pequeño según el margen del compacto. Por comparación de centros, $B_T(z)\asymp B$ y $|v'(z)-c|T\le C R$. Así para trayectorias con inicio en la celda $a$ y fin en la celda $a'$ en las coordenadas originales, (Tramos) a precio $z$ con recta de referencia por el centro inicial da
$$
 \mathbb P\{\exists\,\pi:a\to a'\text{ en algún subintervalo},
                    \ Z_z\ge l B\}
                    \le C_p(1+l+|a-a'|)^{-p}\qquad(l\ge1).
$$
En efecto el inicio en las nuevas coordenadas tiene módulo acotado y el desvío necesario es $\ge d|a-a'|-C$. El mismo razonamiento vale fijando la salida. Podemos escoger $l_0$ grande para que la suma de estas probabilidades con $l=l_0$ sobre todos los $a'$ a $a$ fijo sea $\le1/2$, y también en el otro sentido.

Si una trayectoria logra $Z_z\ge m(l_0+C_0)B$ con $m\ge1$ entero y $C_0$ fijo suficientemente grande, la partimos cada vez que el precio desde el último corte alcanza $l_0 B$. La pendiente temporal entre marcas es $-v(z)<0$, los saltos de premio son $\le1+|z|$, y existen al menos $m$ trozos con ese éxito. Para una lista de las primeras $m+1$ celdas visitadas en esos cortes se tienen certificados disjuntos por las marcas cobradas en cada trozo. Conservar la lista de cobros original garantiza el premio y la viabilidad en presencia de marcas adicionales. Por (Disjuntos) de [diferenciabilidad](diferenciabilidad.md), y sumando de la última celda hacia la primera, la probabilidad de que exista esa trayectoria con inicio en una celda prefijada es $\le2^{-m}$. Para una lista fija sólo se requieren finitísimas filas, pues el movimiento físico es no decreciente y los tiempos acotados. Las celdas que faltan se suman por unión numerable. Para salidas prefijadas se corta hacia atrás, usando la posición anterior a la marca de cruce y cobrando ésta en el fragmento posterior. Se obtiene por tanto una cola exponencial a cada uno de los tres precios.

Para cobrar el desvío con inicio en $a$ se corta en una posición cuya distancia transversal al inicio sea $\ge D/2$ en unidades de $R$, o en el límite correspondiente. En el prefijo se usa $z=r\pm b/B$ con el signo del desvío, restando $b D/2$ en el precio dividido por $B$ salvo un costo acotado por (Precio). Se usa $r$ en el sufijo. Si $D\in[q,q+1)$ con $q$ entero, la celda de comienzo del sufijo está entre $O(1+q)$ opciones. Tomando $k<b/4$ se aplica la cola exponencial a alguno de los dos tramos a umbral $d_1(l+q)-C$ y se suma sobre $q$. El caso de salida prefijada usa el sufijo inclinado y el prefijo a precio $r$. Se obtiene (ExcesoTotal).


## 3. Aumentar la tasa por subdivisión

Usaremos $B_t=B_t(r)$, $R_t=B_t^2$ también cuando $t$ es una duración intermedia. Para $T=m t$, $t\ge1$ y $m$ entero, existen $C_0,d,k>0$ uniformes tales que para cada $u\ge0$
$$
 \mathbb P\left\{\exists\pi,\ \frac Z{B_t}
         +k\frac{D R_T}{R_t}\ge C_0 m+u\right\}
                      \le C e^{-d(m+u)} .
 \tag{Dividir}
$$
El camino recorre toda la duración y parte de una celda fija de ancho $R_T$, o bien llega a ella. Vale también si se prescribe que la trayectoria en algún instante toque esa celda móvil, permitiendo ambos extremos libres.

En efecto en cada losa de duración $t$ y para celdas $a,b$ de ancho $R_t$, (ExcesoTotal) y el costo de desvío $\ge |b-a|-1$ en esas unidades dan
$$
 \mathbb E\exp\left(\lambda\sup_{\pi:a\to b}
               (Z/B_t+kD_t)\right)\le C e^{-d'|b-a|},
$$
donde $D_t$ es la oscilación transversal en la losa dividida por $R_t$, $k,\lambda$ pequeños positivos. Un máximo vacío da cero al exponenciar. Para cada lista de celdas se multiplican las cotas por independencia temporal. La oscilación total es a lo sumo la suma de las parciales. Chernoff, la suma geométrica en cada cambio de índice, y el conteo de $O(1+R_T/R_t)=O(1+m^{2\Theta})$ celdas de inicio o de salida prueban (Dividir) eligiendo $C_0$ grande. Para el toque intermedio se suma también sobre la losa del toque. En ella, conservando otra fracción de la penalización por $D_t$, se paga la distancia del índice de entrada a la ventana tocada en unidades de $R_t$ y se suman desde allí los cambios de índices en ambas direcciones. El costo adicional es polinómico en $m$ y se absorbe.

En particular si $t=t_r(b)\le T$, $b\ge h_0^{-1}$, se puede tomar $m=\lfloor T/t\rfloor$ y duración $T/m$ para obtener, con constantes nuevas,
$$
   \mathbb P\left\{\exists\pi,\ \frac Zb+
                 k\,\frac{D R_T}{b^2}
                       \ge C_0 T/t_r(b)+u\right\}
                         \le C e^{-d(T/t_r(b)+u)} .
 \tag{Multiescala}
$$
En efecto las unidades a duración $T/m$ y $t$ son comparables por (Reloj). Si $Q=B_{T/m}/b\in[1,C]$, se divide el umbral por $Q$ y se toma $k$ a lo sumo el de (Dividir) dividido por $C$, lo que también sirve para $Z<0$.

