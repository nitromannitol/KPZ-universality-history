# Dos paradas y una partición común

## 1. Ensayo conjunto

Usamos la convención de [cuatro puentes](cuatro.md), con $1+\log(1/r)\le A\le1/r$. Para $j=1,2$ tomamos dos familias independientes de $m$ líneas ordenadas de la aproximación de [traslaciones, §§1 y 3](../transiciones/trasladar.md). Admitimos por familia un cambio determinista de unidades por una duración $a_j$ y una traslación $x_j$,
$$
           A_{i,j}(v)=a_j^{1/3} A_i^{(j)}(a_j^{-2/3}(v-x_j)).
$$
Las duraciones y sus recíprocos, las traslaciones y los puntos de las ventanas de trabajo son de módulo $\le K_0$. La varianza local sigue siendo dos. Tomamos $m$ grande a $A,r$ fijos.

Sea $\tau_j$ para cada familia una parada respecto de su propio pasado, con valores en una lista finita de su ventana o infinito. El evento $D$ exige ambas paradas finitas y es medible en los dos pasados detenidos. Esto permite cualquier condición conjunta que en cada pareja de valores de las paradas se lea hasta ellos en sus familias respectivas. Admitimos datos auxiliares independientes revelados desde el principio. En cada ventana se dispone de al menos $1/2$ hacia adelante desde cada parada finita posible. Escribimos
$$
 \begin{aligned}
        \xi_{i,j}(u)&= A_{i,j}(\tau_j+u)-A_{i,j}(\tau_j),\\
        Z_j(u)&=\sup_{0\le v\le u}
                  \big(\xi_{2,j}(v)+\xi_{1,j}(u)-\xi_{1,j}(v)\big).
 \end{aligned}
$$
Entonces para $h=K_2r$ con $K_2\ge1$,
$$
 \mathbb P\big\{D,\ \sup_{0\le u\le1/2}[Z_1(u)+Z_2(u)]\le h\big\}
                                  \le K r^4\,\mathbb P(D)+C_p r^p .
 \tag{DosParadas}
$$
El umbral de $m$ y el costo son uniformes en las listas. Las dos variables $u$ se miden desde orígenes distintos. El tiempo en todas estas pruebas de puentes es una **coordenada espacial de salida**.

## 2. Regularidad y partición

En toda la ventana de cada familia pedimos para las dos primeras líneas una oscilación $\le K_1\sqrt d$ en todo intervalo de longitud $r^4\le d\le1$. El fallo es arbitrario por la prueba de [puentes §4](../campo/puentes.md). En detalle, en la coordenada original de las líneas se multiplican las longitudes por $a_j^{-2/3}$, lo que cancela el factor $a_j^{1/3}$ en el cálculo browniano. Se aplica (DosSentidos) a las oscilaciones en ventanas diádicas solapadas hasta el mínimo así reescalado dividido por dos. Su número es polinómico en $1/r$ por la restricción sobre $A$. Las derivadas de los términos deterministas tras el cambio de escala se acotan por $K$, y para cada $A,r$ fijos basta $m$ grande para que el fallo del truncamiento de los $Z_i$ de aquel cálculo tenga la probabilidad requerida. Se toma $K_1\ge1$ fijo antes de elegir la partición.

Sea $M$ entero suficientemente grande y $b=A^{-M}\le1/2$. Basta el caso $b\ge r$, ya que para $b<r$ podemos hacer $K r^4\ge1$. Análogamente basta $r$ suficientemente pequeño y $h<1$. A cada brecha $g_j=A_{1,j}(\tau_j)-A_{2,j}(\tau_j)$ le asignamos una división $l_j$. Si $g_j\le h$, ponemos $l_j=0$. Si $g_j>h$, sea $d_j$ la mayor potencia de dos que no supera $\min(1,g_j)$, y ponemos $l_j=b d_j^2$. Las divisiones no nulas son al menos $b r^2/4$. Partimos $[0,b]$ en los valores distintos de $0,l_1,l_2,b$. Hay a lo sumo tres intervalos. Para cada uno $[s,t]$ se tiene $t-s\ge3t/4\ge r^4$ y si $s>0$ también $s\ge r^4$.

Fijamos las dos paradas y las clases de las brechas, luego los exteriores de los intervalos en las dos primeras líneas de cada familia, incluidas todas las puntas de la partición, y todas las demás líneas. La desintegración es la de intervalos deterministas porque la elección de la parte y $D$ son del pasado. En el interior de estos tramos hay independencia condicional entre familias y entre tramos. Cada par es de puentes ordenados con su piso. Retenemos de la regularidad las restricciones sobre las puntas iniciales, finales e intermedias, y sólo las oscilaciones de una segunda línea que se indican a continuación.

## 3. Estimación tramo por tramo

Para $[s,t]$ como antes, $d=t-s$, se usan incrementos desde $s$ y dos tipos de prueba.

* Si $s\ge l_j$, conservamos la opción $v=0$ del supremo inicial. La contribución a partir de $s$ es la primera línea desde $s$, más $\xi_{1,j}(s)$. La brecha en $s$ es $\le K(h+\sqrt s)$. En efecto o bien $g_j\le h$, o bien $l_j\le s<b$ implica $g_j<2d_j\le 2A^{M/2}\sqrt s$. Se suman los desplazamientos hasta $s$.
* Si $s<l_j$, conservamos todas las opciones $v\ge s$ hasta $s+u$, $0\le u\le d$. Es la prueba de dos líneas en serie reiniciada en $s$, más $\xi_{2,j}(s)$. En $s$ la brecha es al menos
$$
       d_j-2K_1\sqrt{s}\ge (2+\log^2(2+\lceil1/r\rceil))K_1\sqrt d
$$
por $t\le l_j$ y $M$ suficientemente grande. Pedimos la oscilación de la segunda línea $\le K_1\sqrt d$.

En ambas situaciones las puntas de cada línea difieren a lo sumo en $K_1\sqrt d$ en el tramo. Los términos iniciales tienen módulos $\le K_1\sqrt s$. Por tanto la condición sobre los supremos requiere que las contribuciones reiniciadas sumen a lo sumo $h'=h+2K_1\sqrt s$ en todo el tramo. Para cada pareja en el segundo caso esa prueba es decreciente en la segunda línea con la primera fija. Se aplica (LibresArriba) de [puentes §3](../campo/puentes.md) con $n=\lceil1/r\rceil$, manteniendo fija la otra pareja, para reemplazar los dos puentes por libres a costa de un factor acotado. Si las dos parejas son del segundo tipo se hace sucesivamente. Aunque en ese capítulo se usaban factores polilogarítmicos, aquí (LibresArriba) vale para todo $K_1\ge1$. En efecto, con $\Lambda=\log(2+n)$ los dos costos de descondicionar en esa prueba se acotan por
$$
        (1-e^{-\Lambda^4 K_1^2})^{-1}
        (1-e^{-(2+\Lambda^2)\Lambda^2 K_1^2/2})^{-1}.
$$
El primero usa el margen vertical $\Lambda^2 K_1\sqrt d$ sobre la segunda curva y reflexión a varianza dos. El segundo usa las brechas de las puntas y reflexión de la diferencia a varianza cuatro.

Quedan exactamente las hipótesis de (ParYSerie) de [cuatro puentes](cuatro.md). Tomando el mínimo con uno y usando $d\ge3t/4$, la probabilidad condicional en este tramo se acota por
$$
                   K\left(\frac{h^2+s}{h^2+t}\right)^2+C_p r^p .
$$
En efecto si $t\ge h^2$ se usa $(h')^4\le K(h^2+s)^2$ y si $t<h^2$ el cociente es al menos $1/2$. El producto telescopa hasta $K h^4/(h^2+b)^2\le K r^4$, con un error arbitrario, ya que los factores de probabilidad se pueden truncar en uno antes de agregar los errores. Integramos sobre los datos exteriores y sumamos sobre las partes disjuntas de $D$. Se agrega una sola vez la probabilidad de fallo de regularidad en las ventanas completas. Esto demuestra (DosParadas).

