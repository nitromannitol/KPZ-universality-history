# Dos puentes y un techo después del contacto

## 1. Tres puentes

Trabajamos con varianza dos y la convención de costos y potencias de [horizonte](horizonte.md). Adaptamos los cálculos de [31, §§2 y 4 de la línea del eje](../../../eje/avances/31_pisos_en_el_maximo.md) para aplicarlos en un tiempo de contacto. No se usan aproximaciones de leyes de OSBD cerca del eje.

Consideremos dos puentes ordenados de duración $d>0$, y un tercero libre independiente que comienza sobre ellos. Fijamos sus puntas con diámetros $D_0,D_1$ para la terna inicial y la final. La probabilidad de que el puente superior del par no supere al tercero es a lo sumo
$$
                          C (D_0D_1/d)^2 .
 \tag{TresPuentes}
$$
En efecto, si las puntas finales no están en orden la probabilidad es cero. En orden estricto se divide el determinante triple de reflexión por el del par y la densidad libre del tercero. Se usa que las permutaciones con colisión se cancelan por reflexión desde la primera colisión y que los puentes libres no tocan sin cruzar a otro puente. Trasladando las puntas iniciales a $0<a<b$ y llamando $y_1<y_2<y_3$ a las finales, sea $F(y)=e^{ay/(2d)}$, $G(y)=e^{by/(2d)}$, $\Delta_{ij}F=F(y_j)-F(y_i)$. Al cancelar los factores gaussianos queda
$$
        \frac{\Delta_{23}F}{G(y_3)}
          \left(\frac{\Delta_{23}G}{\Delta_{23}F}
                     -\frac{\Delta_{12}G}{\Delta_{12}F}\right).
$$
La diferencia entre los dos promedios de $G'/F'$ se acota por $D_1(b/a)((b-a)/(2d))e^{(b-a)y_3/(2d)}$. Además $\Delta_{23}F\le D_1(a/(2d))F(y_3)$, lo que da (TresPuentes). Si el tercero coincide en una punta con el puente superior se puede levantar el tercero y tomar el límite de las cotas.

La misma estimación sirve si el par está condicionado además a superar un piso continuo por debajo de las puntas. Por la [monotonía de Corwin y Hammond, lema 2.6](https://arxiv.org/pdf/1108.2291#page=7), poner ese piso aumenta las curvas en un acoplamiento, con las puntas fijas y el orden del par mantenido. El suceso a estimar es decreciente en ellas. El cambio de varianza sólo requiere reescalar todas las alturas.

## 2. Dos líneas en serie

Sean $\xi_1,\xi_2,\xi_3$ puentes libres independientes desde cero de duración $d$, con puntas finales de módulos $\le K_1\sqrt d$. Para $h>0$,
$$
 \mathbb P\left\{\sup_{0\le v\le u\le d}
    \big(\xi_2(v)+\xi_1(u)-\xi_1(v)+\xi_3(u)\big)\le h\right\}
                      \le K h^2/d+C_p n^{-p}.
 \tag{DosFilas}
$$
Para $d'=d/\Lambda^m$ y $m$ suficientemente grande las tres leyes juntas hasta $d'$ se acotan por una constante veces las de movimientos independientes salvo un error arbitrario. En detalle, se usan valores en $d'$ de módulos $\le K_2\sqrt{d'}$. Bajo la ley de puentes, la parte omitida cuesta $C_p n^{-p}$ con $K_2=C_p\Lambda$ y $m$ grande frente al grado de $K_1$. Para una punta final $b$ y valor intermedio $x$ la densidad respecto del movimiento es
$$
           \sqrt{d/(d-d')}\,
                \exp\{b^2/(4d)-(b-x)^2/(4(d-d'))\}.
$$
En el rango indicado se acota uniformemente al tomar $m$ aún mayor, ya que el término mixto cuesta $O(K_1K_2\sqrt{d'/d})$.

Para movimientos independientes, el máximo en $v$ de los incrementos de las dos primeras filas hasta $u$ tiene, en proceso, la ley de la línea superior de dos movimientos de Dyson desde origen común por [DOV, §2.3](https://arxiv.org/pdf/1812.00309#page=14). El evento exige que esa línea quede bajo el movimiento independiente $h-\xi_3$ hasta $d'$. Si $h\ge\sqrt{d'}$ basta uno. Para $h<\sqrt{d'}$, las tres alturas en $d'$ tienen diámetro $\le K_3\sqrt{d'}$ salvo fallo arbitrario, por gaussianas y los dos autovalores de una matriz hermitiana gaussiana. Condicionando en las puntas se aplica (TresPuentes) con diámetro inicial $h$ y se obtiene (DosFilas). Para justificar la entrada común se pueden iniciar los dos autovalores desde $0,-\varepsilon$, usando para el tercero un techo aumentado en $\varepsilon$ con el mismo movimiento. Por el acoplamiento matricial la línea superior cambia a lo sumo en $\varepsilon$ uniformemente. Se aplica (TresPuentes) al par de puntas inicialmente distintas, con diámetro inicial $h+2\varepsilon$, y se hace decrecer $\varepsilon$ a cero.

## 3. Separación al inicio de un tramo corto

Sean $A_1>A_2$ dos puentes condicionados al orden y a un piso continuo inferior como en §1. Tienen duración $d$ y brecha inicial $g$. Supongamos
$$
           g\ge (2+\Lambda^2)K_1\sqrt d,\qquad
              |A_i(d)-A_i(0)|\le K_1\sqrt d,\quad i=1,2 ,
$$
con $K_1\ge1$. Para cualquier prueba $0\le V\le1$ de los puentes decreciente en $A_2$ a primera curva fija, se tiene
$$
 \mathbb E\big[V\,\mathbf1_{\{\operatorname{osc} A_2\le K_1\sqrt d\}}\big]
                         \le (1+C_p n^{-p})\,\mathbb E_{\rm libres} V .
 \tag{LibresArriba}
$$
La integral libre usa puentes independientes con las mismas puntas. Dada una segunda curva con esa oscilación, la cuerda de la primera está sobre ella con margen al menos $g-2K_1\sqrt d$. La probabilidad de que el primer puente libre la supere toda la duración es al menos $1-C_p n^{-p}$ por reflexión. Se retira el condicionamiento en esa primera curva para mayorar y se integra $V$ en la primera libre. El resultado es decreciente en la segunda. Se retira entonces el indicador de oscilación por positividad y se usa la monotonía del §1 para retirar el piso en la **marginal** de la segunda. Queda la marginal de dos puentes ordenados sin piso. Bajo los dos puentes libres el orden tiene probabilidad al menos $1-C_p n^{-p}$ por el margen en ambas puntas. Quitándolo para mayorar se obtiene (LibresArriba). El argumento admite una tercera curva independiente fijada mientras se hace la comparación.


## 4. El ensayo posterior con cualquier brecha

Se usa la ley de $A_i(v)$ de [traslaciones §3](../transiciones/trasladar.md) en una ventana en la que todas las coordenadas de salida centradas en la entrada de referencia tienen módulo $\le K$. El número $m$ de filas brownianas tiende a infinito para cada $n$ fijo. Sea $W$ un movimiento independiente de varianza dos y deriva de módulo $\le K$, definido desde antes o desde el primero de los posibles orígenes, y traslademos el origen local al comienzo de un intervalo de longitud fija $a>0$. Escribimos $\xi_i(u)$ para los incrementos de $A_i$ desde ese origen, $i=1,2$, y $\xi_3(u)$ para los de $W$. Sean $h=K_2 r$, $K_2\ge1$, y
$$
        E_+=\Big\{\sup_{0\le v\le u\le a}
            [\xi_2(v)+\xi_1(u)-\xi_1(v)+\xi_3(u)]\le h\Big\}.
$$
Para un origen que sea un tiempo de parada de valores en una lista finita, respecto del pasado de las líneas y del movimiento, sea $D$ un evento de ese pasado hasta la parada incluida. Se permiten variables independientes conocidas desde el comienzo y que el tiempo tome el valor infinito fuera de $D$. Suponemos que en $D$ se dispone de la ventana hacia el futuro y que los posibles orígenes están en un intervalo fijo de longitud $\le K$. Entonces
$$
                       \mathbb P(D\cap E_+)
                         \le K r^2\mathbb P(D)+C_p n^{-p}
 \tag{CostoPosterior}
$$
para $m$ suficientemente grande según $n$. Las constantes y el umbral de $m$ son independientes de la cantidad de tiempos posibles. Si $h$ es mayor que una constante fija basta uno en el segundo factor del primer término, aumentando $K$.

**Regularidad antes de condicionar.** Para $n^{-2B-2}\le d\le a$, con $B$ el exponente de $r\ge n^{-B}$, las oscilaciones de las tres líneas en cada intervalo de longitud $d$ son $\le K_1\sqrt d$ simultáneamente salvo costo arbitrario. Para $A_1,A_2$ usamos (DosSentidos) en [traslaciones](../transiciones/trasladar.md). En intervalos de longitud $d$ de la coordenada $v$ las longitudes logarítmicas de los tiempos originales son $\le C m^{-1/3}d$. Por reflexión y unión en ventanas solapadas diádicas hasta $n^{-2B-2}/2$ las oscilaciones de $Z_i(\theta(v))$ están acotadas por $C_p\Lambda\sqrt d$. Al escribir
$$
 A_i(v)=2m^{2/3}(\sqrt{\theta(v)}-1-vm^{-1/3})
                            +\sqrt{\theta(v)} Z_i(\theta(v)),
$$
la derivada del término determinista es $\le K$ en módulo. Para el factor variable $\sqrt{\theta(v)}$ basta que $\sup|Z_i(\theta(v))|\le m^{1/3}$ en la ventana. Para cada $n$ fijo el fallo tiende a cero con $m$ por (DosSentidos) y el ajuste de $Z_1(1),Z_2(1)$ de [DOV, teorema 2.1](https://arxiv.org/pdf/1812.00309#page=15). Escogemos $m$ grande para que su costo sea arbitrario. El movimiento con deriva se trata directamente por reflexión. Así se obtiene un único evento de regularidad, independiente de la lista de posibles orígenes.

**Brecha pequeña.** Se parte según el valor del tiempo y se fija el pasado hasta él. Sea $g=A_1(0)-A_2(0)$ en las coordenadas trasladadas. En $g\le h$, basta la opción $v=0$ del supremo. Se exige que el par ordenado quede bajo la tercera línea $A_1(0)+h-\xi_3$. Dadas las puntas iniciales y finales y el exterior de las dos primeras líneas, incluidas las inferiores, se tienen puentes de varianza dos condicionados al orden y al piso siguiente, con un tercer puente independiente. Es la misma desintegración de [traslaciones §3](../transiciones/trasladar.md) en cada intervalo determinista. La elección de su inicio y $D$ se leen en los datos fijados. En el evento de regularidad, el diámetro inicial es $\le2h$ y el final es $\le K$. Estas dos restricciones de puntas se pueden mantener al integrar en los puentes y se descarta el resto de la regularidad. Por (TresPuentes) se paga $\le K r^2$.

**Brecha mayor.** Para $g>h$, sea $d_0=1$ si $g\ge1$, y en otro caso el valor diádico con $d_0\le g<2d_0$. Se parte en dos intervalos de longitudes $l=d_0^2/\Lambda^M$ y $a-l$, con $M$ fijo suficientemente grande para que $l<a/2$ y $(2+\Lambda^2)K_1\sqrt l\le d_0$ para $n$ grande. Se tiene $l\ge n^{-2B-2}$ porque $d_0\ge r/2$ y $M$ es fijo. Se condiciona además en las alturas intermedias de las tres líneas. La clase de $g$ está fijada por el pasado y las dos ventanas de puentes son condicionalmente independientes.

En la primera se usa $E_+$ hasta $l$ con la condición de oscilación de $A_2$ y las restricciones de puntas de la regularidad. Esta prueba de supremo, antes de imponer la oscilación, es decreciente en la segunda curva con la primera fija, pues la altura inicial está fijada. Por (LibresArriba) y (DosFilas) su costo es $\le K h^2/l+C_p n^{-p}$. En la segunda ventana basta $v=0$ y se usa de nuevo el techo $A_1(0)+h-\xi_3$. Si $g<1$, los diámetros inicial y final de esa ventana son $\le K d_0$ y $\le K$ por regularidad de las puntas en $0,l,a$. Así cuesta $\le K d_0^2$ por (TresPuentes). Si $g\ge1$ basta uno. El producto está acotado por $K r^2+C_p n^{-p}$ uniformemente en la brecha. En las dos ventanas sólo se han impuesto restricciones de regularidad que se leen en las puntas, salvo la oscilación de la segunda línea en la primera ventana, tratada por (LibresArriba).

Se integra en los datos fijados y se suman los eventos disjuntos del pasado. Las cotas condicionales se multiplican por las probabilidades de esas partes de $D$. Finalmente se agrega una sola vez la probabilidad del fallo global de regularidad. Esto demuestra (CostoPosterior).

