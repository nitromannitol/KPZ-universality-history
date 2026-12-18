# Excesos exponenciales y subdivisión

Seguimos con la losa $[0,T]$ y las convenciones de (Todos-tramos). Las celdas $a$ son los intervalos $[a,a+1)$ de las posiciones transversales divididas por $R$. Se admite una misma traslación para toda la malla. Vamos a probar que para constantes positivas locales $C,d,k$ y $l\ge1$,
$$
 \mathbb P\{\exists\pi\text{ en algún subintervalo con inicio en }a,
                    \quad Z_r/B+kD\ge l\}\le C e^{-d l}.
 \tag{Exceso-total}
$$
También vale prescribiendo la celda de salida en vez de la inicial.

## Partir la ganancia

Tomemos $z$ igual a $r$ o $r\pm b/B$ para $0<b<1$ fijo pequeño según el margen de las pendientes. Para estos tres precios $B_T(z)\asymp B$, $|v'(z)-c|T\le C R$ por (Radios), (Reloj) y (Cambiar-precio), también a tiempos acotados aumentando las constantes. Por (Todos-tramos) aplicado a $z$ con la recta por el centro de la celda inicial en el tiempo cero,
$$
 \mathbb P\{\exists\pi:a\to a'\text{ en algún subintervalo},
                              \ Z_z\ge l B\}
           \le C_p(1+l+|a-a'|)^{-p},\qquad l\ge1 .
$$
En la nueva coordenada el inicio tiene módulo acotado aun si la trayectoria empieza a mitad de la losa. La oscilación requerida es al menos $d|a-a'|-C$, y $\delta\le2$. El resultado vale en ambas orientaciones. Para $l=l_0$ suficientemente grande la suma sobre $a'$ a $a$ fijo es $\le1/2$, y también la suma sobre $a$ a $a'$ fijo. Se toma $l_0$ común a los tres precios.


Si una trayectoria tiene $Z_z\ge m(l_0+C_0)B$ con $m\ge1$ entero, la partimos cada vez que desde el último corte se alcanza $l_0B$. Entre marcas el precio decrece a razón $v(z)$ y un salto hacia arriba es a lo sumo $1+|z|$. Por tanto para $C_0>1+\sup |z|$ se obtienen al menos $m$ fragmentos exitosos. Para un inicio dado se avanza y se corta justo después de la marca de cruce. Para una salida dada se explora hacia atrás y se corta justo antes de la marca de cruce, que pertenece al fragmento ya explorado. Las posiciones en las puntas internas se toman de ese mismo lado de la marca en ambos fragmentos.

A cada lista de las primeras $m+1$ celdas en esa exploración le corresponden $m$ sucesos de la cota anterior, con certificados disjuntos formados por los cobros de cada fragmento. Retener esos cobros basta para conservar la posibilidad de la trayectoria y su ganancia mínima en el fragmento. Los sucesos permiten los dos lados de los cortes y no piden que el tiempo sea el primero de cruce. Son crecientes por adición. Para una lista fija, por monotonía de la fila física y acotación del intervalo, sólo interviene un recinto finito. Por (BK) la probabilidad de la ocurrencia disjunta está acotada por el producto. Sumando en las celdas sucesivas desde la última desconocida hasta el extremo prescrito se obtiene $2^{-m}$. Esto da cola exponencial para el exceso sin el término con $D$ a los tres precios, incluso con ambos tiempos libres.

## Pagar la oscilación

Con inicio en $a$, cortamos en una posición a distancia transversal al menos $D/2$ del inicio, incluyendo límites laterales. En el prefijo usamos $z=r\pm b/B$ según el signo y en el sufijo $r$. En unidades de $B$ se cumple
$$
      Z_r/B\le Z_z(\text{prefijo})/B+Z_r(\text{sufijo})/B-bD/2+C,
$$
pues el resto de tangente a duración a lo sumo $T$ es $\le b T w_{1/B}(r)/B\le bB$ antes de dividir.


Para $D\in[q,q+1)$ y $0<k<b/4$ el evento de (Exceso-total) obliga a uno de los dos tramos a superar $d'(l+q)-C'$ en esas unidades. El inicio del sufijo está en una de $O(1+q)$ celdas. Pagamos la cola exponencial y sumamos sobre $q$ entero no negativo. Con llegada fija se inclina el sufijo y se enumeran las posibles celdas del final del prefijo. Queda probada (Exceso-total).

## Subdividir el tiempo

Para $T=mt$ con $m$ entero positivo, $t\ge1$, y $u\ge0$, existen $C_0,d,k>0$ uniformes tales que
$$
   \mathbb P\{\exists\pi,\quad Z_r/B_t+kD R_T/R_t\ge C_0m+u\}
                          \le C e^{-d(m+u)} .
 \tag{Subdividir}
$$
Aquí la trayectoria tiene duración completa $T$ y se exige que en algún instante toque la celda prescrita de ancho físico $R_T$. Se incluyen en particular el inicio o la salida en dicha celda.

En cada losa de duración $t$ usemos celdas de ancho $R_t$ con el mismo eje, con índices $a,b'$. Para la oscilación $D_t$ dentro de ella en unidades de $R_t$, de (Exceso-total) y $D_t\ge |b'-a|-1$ obtenemos, con $\lambda,k$ positivos pequeños,
$$
 \mathbb E\exp\left(\lambda\sup_{\pi:a\to b'}
                         (Z_r/B_t+kD_t)\right)\le C e^{-d'|b'-a|}.
$$
La exponencial de un supremo vacío se toma cero. En efecto usamos una fracción del descuento de (Exceso-total) para pagar el cambio de índice y el resto para integrar la cola de la exponencial con $\lambda$ suficientemente pequeño. En la losa del toque, para los caminos que tocan, podemos conservar todavía un factor $\exp[-d'\operatorname{dist}(a,I)]$, reduciendo $d'$. Aquí $I$ es el intervalo en unidades $R_t$ de la celda prescrita. Basta $D_t\ge\operatorname{dist}(a,I)-1$.


La oscilación total en unidades $R_t$ es a lo sumo la suma de las parciales. A secuencia de índices fija se multiplican las cotas por independencia temporal. La suma desde la losa del toque en ambas direcciones cuesta una constante a la potencia $m$ por las series geométricas. La elección de esa losa y la suma de su índice inicial cuestan a lo sumo $C m(1+R_T/R_t)\le C' m(1+m^{2\Theta})$ por (Reloj). La cota exponencial de Markov con umbral $C_0m+u$ absorbe todos los factores tomando $C_0$ grande y prueba (Subdividir).

Para $b\ge1/h_0$ y $t=t_r(b)\le T$ se mantiene la duración completa y se exige tocar una celda determinista de ancho $R_T$ como en (Subdividir). Cambiando las constantes se sigue que
$$
 \mathbb P\{\exists\pi,\quad Z_r/b+kD R_T/b^2\ge C_0 T/t_r(b)+u\}
                          \le C e^{-d(T/t_r(b)+u)} .
 \tag{Multiescala}
$$
Se usa $m=\lfloor T/t\rfloor$ y losas de duración $T/m\in[t,2t]$. Por (Reloj), $Q=B_{T/m}/b\in[1,C_1]$. Dividir toda la desigualdad del evento por $Q$ deja el término $Z_r/B_{T/m}$ y el coeficiente $kQ$ en el de oscilación en unidades de $R_{T/m}$. Tomamos $k$ tal que $kC_1$ no exceda el de (Subdividir) y aumentamos $C_0$ proporcionalmente. La comparación sirve para ambos signos de $Z_r$.

