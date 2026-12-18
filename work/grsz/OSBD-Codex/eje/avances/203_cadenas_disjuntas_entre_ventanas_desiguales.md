# Cadenas disjuntas entre ventanas desiguales

**14 de diciembre de 2026.** Combinamos [201] y [202] con una desigualdad de orden para $k$ cadenas en una misma palabra. No se requiere que las conexiones dadas conserven el orden de las entradas y salidas. Se obtiene una cota desde una sola ventana pequeña hasta dos ventanas del mismo tamaño.

## 1. Resultado de Poisson

Sean $k\ge2$, $A\ge2$ fijos, $0<\alpha<1/2$, $L=\log(2/\alpha)$, $\log n\ge L^{14}$, $2\le\lambda\le n^A$, $W=S^2$, $S=\sqrt\lambda\, n^{1/3}$ y $\mu=1+\lambda^{-1/2}$. En una banda de $n$ filas independientes de Poisson consideremos dos intervalos deterministas de tiempos de centros separados por $n\lambda$. El de entradas tiene longitud a lo sumo $L^A\alpha^2 W$ y el de salidas longitud a lo sumo $L^A fW$, con $\alpha^2\le f\le1$. Para $L$ grande el primero está estrictamente a la izquierda del segundo.

Buscamos $k$ cadenas libres disjuntas en marcas, cada una con sus propios extremos en esos intervalos, de déficit total a lo sumo $L^A\alpha S$ respecto de sus propios libres escalares. Son admisibles las dos convenciones laterales en cada extremo, aunque se elijan con los relojes. Sea $\mathcal B$ el evento de existencia. Con $m=k(k-1)/2$ se tiene
$$
          \Pr(\mathcal B)\le L^C\,\alpha^m f^{(k^2-1-m)/2},        \tag{1}
$$
donde $C$ depende sólo de $k,A$ para $L$ suficientemente grande. La misma cota vale si la ventana de salidas es la más corta, por inversión de la palabra y del orden de las filas. En particular para $k=3$ se obtiene $L^C\alpha^3 f^{5/2}$.

## 2. Orden en una palabra finita

Consideramos una palabra sobre $\{1,\ldots,n\}$ con $n\ge k$. Una entrada $a$ y una salida $b$ se representan por longitudes de prefijos. La cadena asociada puede usar las letras de índices $a<u\le b$. Sean $\mathbf a,\mathbf b$ vectores de $k$ entradas y $k$ salidas respectivamente, ambos ordenados en sentido no decreciente, con $a_k\le b_1$. Denotamos por $P(\mathbf a,\mathbf b)$ el máximo total para $k$ cadenas disjuntas con la conexión de $a_r$ a $b_r$ para cada $r$.

Afirmamos que se obtiene ese valor aun permitiendo permutar libremente las conexiones y que se lo alcanza mediante una tabla de prefijos $t_{r,j}$, $1\le r\le k$, $0\le j\le n$, con
$$
 \begin{split}
       t_{r,0}&=a_r,\qquad t_{r,n}=b_r,\\
       t_{r,j-1}&\le t_{r,j},\qquad
                    t_{r,j}\le t_{r+1,j-1}\quad(r<k)
 \end{split}                                                      \tag{2}
$$
para los índices aplicables. Su peso es el número total de letras de valor $j$ en los intervalos de índices $(t_{r,j-1},t_{r,j}]$, sumado en $r,j$. Las tablas definen cadenas disjuntas porque los intervalos de una misma fila son disjuntos.

Partimos de cualquier colección admisible, con cualquier conexión. Completamos cada cadena con etiquetas no decrecientes en el tiempo en que está activa, como en [202, §3]. En cada índice $u$ ordenamos las etiquetas activas y las hacemos distintas por [202, (3)]. Los índices de las nuevas cadenas activas son los $r$ con $a_r<u\le b_r$, en orden inverso de las etiquetas. Si hay $p$ entradas estrictamente menores que $u$ y $q$ salidas estrictamente menores que $u$, los índices activos son $q+1,\ldots,p$ y al índice $r$ se le asigna el rango $p-r+1$ en la lista creciente de etiquetas.

Al pasar de un paso al siguiente, escribimos $\Delta p,\Delta q$ para los aumentos de esas cuentas. Se suprimen algunas etiquetas antiguas, las conservadas no disminuyen y se agregan a lo sumo $\Delta p$ etiquetas nuevas. Por ello el estadístico de orden de rango $i+\Delta p$, si existe, es al menos el antiguo de rango $i$. En efecto a lo sumo $i-1+\Delta p$ etiquetas pueden quedar estrictamente por debajo de ese valor antiguo. En [202, (3)] el máximo interior para el nuevo rango conserva así al menos el antiguo máximo, usando para cada término de índice $j\le i$ el de índice $j+\Delta p$. El tope $n-(p-q)+i$ crece en $\Delta q$. Por tanto la etiqueta de cada cadena nueva de índice fijo es no decreciente, incluso si hay entradas y salidas en un mismo corte. Se conserva la presencia de toda letra activa original y se pueden tomar todas las que coinciden con las nuevas etiquetas.

Para cada cadena nueva $r$, sea $t_{r,j}$ igual a $a_r$ más la cantidad de pasos activos con etiqueta $\le j$. Son prefijos relativos de la actividad. Si $t_{r,j}>a_{r+1}$, en el paso $t_{r,j}$ la cadena $r+1$ está activa y tiene etiqueta $\le j-1$, por el orden estricto y $b_r\le b_{r+1}$. Si $t_{r,j}\le a_{r+1}$ la segunda desigualdad de (2) es automática. Esto prueba las afirmaciones, incluso para cadenas vacías.

Para $\mathbf a\le\mathbf a'$ y $\mathbf b\le\mathbf b'$ coordenada a coordenada y con todas las entradas anteriores o iguales a las salidas, resulta
$$
 P(\mathbf a,\mathbf b')+P(\mathbf a',\mathbf b)
               \le P(\mathbf a,\mathbf b)+P(\mathbf a',\mathbf b').
                                                                    \tag{3}
$$
En efecto mínimo y máximo por coordenadas de las dos tablas óptimas de la izquierda satisfacen (2) con las puntas de la derecha y conservan la suma total. En cada entrada de la tabla el peso usa sólo sumas y diferencias de conteos en el prefijo correspondiente.

## 3. Traslado de las entradas

Usamos (3) en tiempos reales de los relojes, identificando los cortes físicos con los prefijos correspondientes. En los tiempos de marcas se toman los dos cortes con su orden natural. Las puntas de los dos intervalos deterministas no contienen marcas casi seguramente. Sea $u$ el extremo izquierdo del intervalo de entradas y sean $v_-,v_+$ los extremos del intervalo de salidas. Una barra sobre un tiempo denota el vector constante de tamaño $k$. Escribimos $V(a,b)$ para el máximo escalar.

Con fallo $O(\exp(-P L))$ para cualquier $P$ fijo, simultáneamente en todas las entradas $a$ de la ventana y en sus listas ordenadas $\mathbf a$, para $v=v_-,v_+$ se tiene
$$
 \begin{split}
   |V(a,v)-V(u,v)+\mu(a-u)|&\le L^C\alpha S,\\
   |P(\mathbf a,\bar v)-P(\bar u,\bar v)
                                    +\mu\textstyle\sum_i(a_i-u)|
                                               &\le L^C\alpha S .
 \end{split}                                                      \tag{4}
$$
Para verlo invertimos palabra y orden de filas y usamos como origen común $v$. Los plazos son $v-a_i$ con el orden correspondiente. Caen en un corredor de radio $O(L^A W)$ alrededor de $n\lambda$. Aplicamos [199, (2)] en las dos orientaciones invertidas ancladas en $v_\pm$, aumentando su parámetro $A$ para el corredor. Como la longitud de la ventana de plazos es $\le L^A\alpha^2 W\le W$, toda longitud entre las primeras $k$ tiene oscilación tras restarle la pendiente $\mu$ a lo sumo $L^C\alpha S$ en la ventana, incluyendo límites laterales. Esto da la primera cota. Para la segunda se usa [202, (2)]. En la suma de las longitudes superiores se descuenta la misma pendiente y todos los términos de brechas en el mínimo varían a lo sumo $L^C\alpha S$ respecto de sus valores con los plazos comunes $v-u$, por cancelación de la pendiente. El número de términos es fijo. Esto prueba (4).

Para toda pareja $(a,b)$ de las ventanas, la versión escalar de (3) da
$$
       V(a,b)-V(u,b)\ge V(a,v_-)-V(u,v_-)
                               \ge -\mu(a-u)-L^C\alpha S .
$$
En el otro sentido para el máximo conjunto, (3) y (4) dan
$$
 \begin{split}
     P(\mathbf a,\mathbf b)-P(\bar u,\mathbf b)
       &\le P(\mathbf a,\bar v_+)-P(\bar u,\bar v_+)\\
       &\le -\mu\sum_i(a_i-u)+ L^C\alpha S .
 \end{split}
$$
Así, si $\mathcal B$ ocurre en el acierto de (4), entonces para alguna lista de salidas $\mathbf b$ se tiene
$$
                   \sum_i V(u,b_i)-P(\bar u,\mathbf b)
                                                \le L^{C'}\alpha S .
                                                                    \tag{5}
$$
En efecto en la primera desigualdad escalar se usan las parejas **originales** de las cadenas elegidas. En la segunda se usan los dos vectores ordenados por separado, pues por §2 el máximo total con conexión ordenada domina la suma de los pesos de esas cadenas. Los términos de pendiente se cancelan sin emparejar de nuevo los máximos individuales originales.

## 4. Aplicar la tabla

Ahora el origen $u$ es determinista. De (5) y [202, §§1 y 5] sale una lista $\omega$ de $m=k(k-1)/2$ pruebas de brechas estrictas en tiempos no decrecientes en la ventana de salidas desde $u$. Cada umbral es a lo sumo $L^{C'}\alpha S+1\le L^{C''}\alpha S$. Se puede evaluar en los cortes que representan los prefijos de la tabla. El proceso de formas para ese origen fijo tiene la ley necesaria en [201, §2]. La propiedad combinatoria [201, (1)] se verificó en [202, §5] y $B_\omega=k^2-1$. Usamos [201, (2)] en la unión finita sobre todos los órdenes admisibles. Con $P>k^2$ en el fallo de (4), que se absorbe pues $f\ge\alpha^2$, obtenemos (1).

## 5. Recuperar ventanas largas logarítmicas

En [201, §2] y en §§1–4 de esta nota se puede usar en toda la prueba un parámetro de regularidad $L$ mayor que $\log(2/\alpha)$, siempre con $\log n\ge L^{14}$. En efecto en [201] se necesita $\alpha\ge 2\exp(-L)$ para las mallas, los errores aditivos y los mínimos de las escalas. El uso de $L$ en las comparaciones y los conteos de escalas es como mayorante. Para (4) se usó además $L^A\alpha^2\le1$. Si no es así y en general para $\alpha\ge L^{-A/2}$, el enunciado (1) es trivial aumentando su exponente $C$, porque $f\ge\alpha^2$. Todas las potencias de $L$ son independientes de la razón entre $L$ y $\log(2/\alpha)$.

En particular, en las ventanas de [07, §1], las filas satisfacen $n\ge\ell^c$ con $c>0$ fijo y $\lambda\asymp\ell$. Se puede poner $L=\Lambda^{1/20}$, con $\Lambda$ de esa nota, y $\alpha=\sqrt\delta$ para cualquier $\delta\in[\Lambda^{-B},1]$ con $B$ fijo, tratando trivialmente $\alpha\ge1/2$. Para $\ell$ grande, $\log n\ge L^{14}$ y $L\ge\log(2/\alpha)$. Se ajusta $\lambda$ a la diferencia verdadera de centros dividida por $n$, con cambio relativo $O(\Lambda^{C_0} n^{-1/3})$. Los cambios en las escalas son de razón tendiente a uno. Tomando $A$ suficientemente grande independientemente de $B$ se absorben las longitudes de ventana y la tolerancia prefijada de esa nota. Con $f=1$ y $k=3$ obtenemos así
$$
                        \Pr(\mathcal B_3)
                               \le C\Lambda^{C'}\delta^{3/2},
$$
con $C'$ independiente de $B$. Esto mejora la potencia $9/8$ de [07] en ese mismo régimen. No requiere modificar el uso de [07] en la prueba de los primeros coeficientes de la forma.
