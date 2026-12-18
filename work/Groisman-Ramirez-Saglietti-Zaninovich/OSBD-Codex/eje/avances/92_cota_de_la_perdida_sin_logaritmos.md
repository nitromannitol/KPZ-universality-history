# Cota de la pérdida sin logaritmos

**13 de diciembre de 2026.** En las cajas deterministas de [90, §1] mejoramos la cota para el costo de las visitas y el número de filas que pueden faltar en un óptimo libre. Sólo usaremos [90, §2], [91] y la reparación por bloques de [44, (4a)]. En particular no usamos la prueba con umbrales de [89].

## 1. Cota y convenciones

Con $1\le m\le\ell^\nu$, $T=m\ell$, $\nu\ge1$ fijo y $\ell$ grande, para los mismos relojes de Poisson de tasa uno,
$$
                 \mathbb E(L-V)+\mathbb E N
                         \le C_\nu(m/\ell+\ell^{-1/2}).          \tag{1}
$$
Se escribe $L$ para el libre en $m$ filas y duración $T$, $V$ para el peso de las visitas completas con cero en inviabilidad, $N$ para el máximo número de filas que faltan entre todas las cadenas que dan $L$. La pérdida de OSBD frente al libre queda acotada de igual manera para todo perfil entre semilla y plano con piso cero en esas puntas deterministas, incluso al elegir el perfil con los relojes. Por [67, (1)] con $m=\lfloor\ell^4\rfloor$ se obtiene como en [90, (5)]
$$
                      0\le v(\ell)=\ell+2\sqrt\ell-g(\ell)
                                               \le C/\ell.       \tag{2}
$$

Fijamos $A$ suficientemente grande según $\nu$. Sea $\Lambda=\log(2+\ell)$ y sea $M=M_0$ como en [90, §2]. Trabajamos en el acierto simultáneo de las cotas de duraciones de ese apartado y de [44, (4a)] en todas las bandas de hasta $2M$ filas y pendientes de duración en $[\ell/4,4\ell]$. Tomemos $D=\lceil C_A\Lambda\rceil$ con $C_A$ suficientemente grande. Pedimos además que en cada fila todo intervalo de longitud $D/10$ tenga una marca interior y todo intervalo de longitud $\le 4D$ tenga a lo sumo $C'D$ marcas, con $C'$ suficientemente grande. Esto se obtiene por malla entera, vacío de Poisson y Chernoff. El fallo total tiene probabilidad $O_A(\ell^{-A})$ y se pagará al final. No se condicionan los relojes a este acierto.

Toda cadena óptima libre es entonces no vacía. Representamos su fila como función del tiempo, comenzando en la primera etiqueta elegida y saltando a cada nueva etiqueta en el instante de su primera marca elegida. Se conserva al final la última etiqueta. Fijamos los cortes de las filas en cada salto en ese instante, incluidos cortes repetidos para las filas saltadas. Los cortes exteriores por filas omitidas son cero al inicio y $T$ al final. Tomamos realizaciones sin marcas simultáneas ni en los extremos deterministas considerados.

## 2. Cruces de dos y tres niveles

Para cada entero $0\le n<T$ estudiamos los saltos con llegada en $[n,n+1)\cap[0,T]$. Para una ventana determinista
$$
      U=[s,t]\subset[0,T]\cap[n-D,n+1+D]
$$
que contenga ese intervalo de llegadas salvo posibles puntas sin marcas, usemos en [91, §2]
$$
      r=\min(m,M+2+\lceil 2t/\ell\rceil),\quad
      l=\max(1,m-M-1-\lceil 2(T-s)/\ell\rceil).
$$
En el acierto, si la etiqueta de una cadena óptima pasa en $U$ de $a$ a $d$, se tiene
$$
             l\le a\le d\le r,\qquad d-a\le M+1.                 \tag{3}
$$
En efecto, las $d-1$ primeras filas ya se han atravesado a tiempo $t$ y las $m-a$ últimas tienen toda su duración a partir de $s$. Las $d-a-1$ intermedias, si las hay, se recorren dentro de $U$. Se aplica la cota inferior de duración a todo grupo de al menos $M$ filas entre los así obtenidos. En particular el peso de la cadena en $U$ es a lo sumo $B=\lceil C'D(M+2)\rceil$.

Para $h=2,3$ y $b\in[0,B]$ entero se deduce de [91, (3)] que
$$
 \begin{split}
         \sum_{i=l}^{r-h}\Pr(G_i(b))&\le C(1+b)^{2h} F_h(n),\\
          F_h(n)&=\ell^{-h}+
               \ell^{-h/2}\left(1+\frac{\min(n,T-n)}{M+D}
                                           \right)^{-h/2}.
 \end{split}                                                     \tag{4}
$$
En efecto si $n\le T/2$ entonces $w_+\ge c\sqrt\ell$, y
$1+w_-\ge c(1+\min\{\sqrt\ell,\sqrt{n/(M+D)}\})$
por el valor de $r$, distinguiendo $n\le2D$ del resto. Si $n>T/2$ se intercambian los dos lados con el ajuste de una unidad en los redondeos. La hipótesis de pequeñez de $b$ se verifica para $\ell$ grande. De aquí
$$
       \sum_{0\le n<T} F_h(n)\le C m\ell^{1-h}
                                  +C\Lambda^C\ell^{-h/2}.         \tag{5}
$$
En el segundo sumando de (4) se usa la serie armónica hasta una altura a lo sumo polinómica. Si existe algún óptimo con $d-a\ge h$ en $U$ y se cumple el acierto, tenemos $G_a(B)$ por [91, §2]. Así la probabilidad conjunta está acotada por $C\Lambda^C F_h(n)$. Este uso del máximo no elige una distribución de los relojes a lo largo de la trayectoria.
## 3. Inclusión de las omisiones aisladas

Consideremos los enteros con $n\ge4D$ y $n+1\le T-4D$. Si la cadena examinada salta sobre alguna fila con llegada en la unidad de $n$ y el cruce total de $[n-D,n+1+D]$ es menor que tres, sólo hay un salto en esa ventana. Pasa de $i$ a $i+2$ en un tiempo $\tau\in[n,n+1)$. Sea $q$ el menor entero positivo con alguna marca de $i+1$ en $[n-q,n]$. Se tiene $q\le D/2$ en el acierto. Insertamos la última de estas marcas y eliminamos las marcas elegidas de $i$ posteriores a ella. Se conserva la etiqueta $i$, pues en $[n-D,n-D/2]$ debe recoger todas las marcas de esa fila por maximalidad. Se conserva toda la cola desde $\tau$.

Cobramos por esta operación, incluida la fila omitida en la cadena original, a lo sumo $1+H_{i,q}$ donde $H_{i,q}$ cuenta todas las marcas en las tres filas de $i$ a $i+2$ en $U_q=[n-q,n+1]$. En este intervalo se tiene, con sus propios $l,r$, necesariamente
$$
       G_i(H_{i,q}),\qquad H_{i,q}\le B,\qquad
          \#\{\text{marcas de }i+1\text{ en }[n-q+1,n]\}=0.
$$
El evento de la derecha se llama $Z_{i,q}$. Para $q$ fijo, las variables $(H_{i,q},{\bf1}_{Z_{i,q}})$ son independientes del par de tableaux exterior a $U_q$ y de la misma ley para todo $i$. Se suman los costos sobre todos los $i,q$ que verifican estas condiciones, aun si algunos no se realizan en un óptimo. Por (4), sumando primero en $i$ para cada valor de $H_{i,q}$, la esperanza para la unidad de $n$ es a lo sumo
$$
       C F_2(n)\sum_{1\le q\le D/2}
             \mathbb E[(1+H_{1,q})^5{\bf1}_{Z_{1,q}}]
                                      \le C' F_2(n).             \tag{6}
$$
La referencia a la primera terna sólo se usa si $m\ge3$. El vacío tiene probabilidad $e^{1-q}$ y la cuenta condicionada por él es Poisson de media a lo sumo $3(q+1)$. El control no depende de cuál de los óptimos se use.

Las omisiones al comienzo se tratan de la siguiente forma. Si la primera etiqueta es $2$ y la cadena permanece allí hasta el tiempo $2D$, insertamos la primera marca de $1$ y eliminamos las marcas elegidas de $2$ anteriores a ella. Se conserva la fila $2$ por el mismo argumento de maximalidad. Para cobrar una unidad más las marcas eliminadas tomamos el menor entero $q\ge1$ con alguna marca de $1$ hasta $q$, que satisface $q\le D/2$. Si $H$ es la cuenta de las dos filas en $[0,q]$, el libre en todas las filas en $[q,T]$ supera al de las filas $2,\ldots,m$ allí en a lo sumo $H$. En efecto se puede ignorar todo el intervalo inicial como alternativa. La probabilidad sobre los relojes de $[q,T]$, fijado $H$ en la parte inicial, es a lo sumo $C(1+H)\ell^{-1/2}$ por [91, (6)]. Como en (6), al cobrar $1+H$ e imponer el vacío de $1$ hasta $q-1$ queda un total en esperanza de a lo sumo $C\ell^{-1/2}$.

En la salida, si la última etiqueta es $m-1$ y la cadena permanece allí desde $T-2D$, se inserta la última marca de $m$ y se eliminan las marcas elegidas de $m-1$ posteriores a ella. Se obtiene la misma cota ensayando en $[T-q,T]$ y usando [91, (6)] en el prefijo. Los argumentos usan sólo las etiquetas presentes durante esos tramos y la ausencia de coincidencias. En particular no es necesario que la convención de tiempos de salto sea invariante por inversión.

## 4. Resto y concatenación

En el acierto, llamemos residuales a las filas omitidas que no se trataron en §3. Se cuentan con las siguientes cotas uniformes sobre todas las cadenas óptimas.

* Si hay omisión inicial residual, la fila a tiempo $2D$ es al menos $3$. Análogamente una omisión final residual requiere a tiempo $T-2D$ una fila a lo sumo $m-2$. En la primera situación el libre en todas las filas sobre $[2D,T]$ supera al restringido a las últimas $m-2$ en a lo sumo $B$ por (3) aplicado al tramo inicial, o directamente por la misma cota de duraciones y cuentas. En la segunda situación se usa $[0,T-2D]$ y las primeras $m-2$. Por [91, (6)] con $h=2$, cada probabilidad conjunta con el acierto es $\le C\Lambda^C/\ell$, con a lo sumo $M+2$ omisiones en cada extremo.
* En las $O(D)$ unidades excluidas en §3 se cobra la existencia de un cruce de tamaño al menos dos en esa unidad con la cota de (4) y $b=B$, con a lo sumo $M+1$ omisiones por unidad. El costo esperado en filas es $\le C\Lambda^C/\ell$.
* En las otras unidades todo salto residual sobre una o más filas exige un cruce de al menos tres niveles en la ventana ampliada. Por (3)–(5) el número total de estas omisiones está acotado en esperanza, con el indicador del acierto, por $C\Lambda^C(m/\ell^2+\ell^{-3/2})$.

Las operaciones del §3 son simultáneamente realizables en la cadena examinada. Si dos unidades interiores reciben una intervención sus índices distan más de $D$, pues de lo contrario uno de los saltos estaría en la ventana ampliada del otro. Los intervalos que efectivamente se cambian son disjuntos y están separados de los dos extremos. Incluso si una fila se usa en dos intervenciones, el tramo que garantiza que conserva alguna marca no se elimina en la otra. En efecto, en dos saltos interiores consecutivos el segundo recorta sólo el final de su fila de partida, y el primero conserva todas las marcas desde su llegada. Las filas inicial y final reparadas disponen de sus propios tramos de duración al menos $D$ antes de la primera intervención interior y después de la última, respectivamente. Con los cortes adoptados basta mover a la marca insertada el corte de entrada en la fila recuperada, o el de salida de la primera fila si se la agrega al comienzo. Cada corte cambia en a lo sumo $D$ y los demás quedan donde estaban.

Ahora dividimos las filas en bloques de entre $M$ y $2M$ filas, con un solo bloque si $m<M$. Las duraciones para los cortes nuevos son comparables a las nominales en $[\ell/4,4\ell]$ por fila, por [90, §2] y la cota del desplazamiento, o por la duración total. En cada bloque que conserva una omisión reemplazamos el recorrido por las visitas completas locales. Por [44, (4a)] se pierden a lo sumo $C M^2\Lambda$ marcas respecto del libre local, que domina el peso modificado. Los intervalos se concatenan por filas disjuntas y sin coincidencias de tiempos. El número de bloques así reparados es a lo sumo el de omisiones residuales.

Sumando (5)–(6), las intervenciones de las puntas y el costo de las omisiones residuales, tanto para la pérdida como para las filas omitidas, queda la cota
$$
            C(m/\ell+\ell^{-1/2})+
                          C\Lambda^C(m/\ell^2+\ell^{-1}).
$$
Se absorbe el segundo término. En el fallo basta acotar $N$ por $m$ y $L-V$ por la cuenta total en la caja y aplicar Cauchy–Schwarz eligiendo $A$ grande según $\nu$. Esto prueba (1).
