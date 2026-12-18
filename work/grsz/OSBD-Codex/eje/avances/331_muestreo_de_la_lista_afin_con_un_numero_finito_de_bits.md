# Muestreo de la lista afín con un número finito de bits

**15 de diciembre de 2026. Objetivo A.** Damos la realización de [330] con una cinta de bits uniformes independientes. Los cálculos racionales y las cotas por exceso permiten usar la misma garantía incluso en muestras cortas. Con los tamaños de [330, §4] se obtiene tiempo polinómico para cada orden fijo, en la magnitud numérica de la razón de aspecto y en el parámetro logarítmico de confianza. La garantía determinista de [280] sigue siendo separada.

## 1. La ley de la palabra

El programa `forma_afin.py` toma $\ell=2A$ racional, $A\ge4$, tiempo $t\ge1$ entero, número de filas $d$ potencia de dos, presupuesto $2^{-b_0}$ con $b_0\ge1$ entero y $y$ racional en $(0,A]$. Usar $h=A/\lceil\sqrt t\rceil$ o un paso racional positivo fijado. Fijar todo antes de la muestra. La rutina de inversión acepta también otros argumentos de las secantes como en [330, (4)].

Por superposición, el número ideal $Y$ de marcas tiene ley de Poisson de media $\mu=td$. Dado $Y$, la palabra en orden temporal inverso es uniforme en $\{0,\ldots,d-1\}^Y$, con letra $i$ para la fila $-i$. Sólo interesa el orden. Para sustituir la ley de $Y$, definir
$$
 \begin{aligned}
 k&=b_0+5,\qquad R=\lceil\sqrt{2\mu k}\rceil+k,\\
 J&=[\max(0,\mu-R),\mu+R]\cap\mathbb Z,\qquad n=|J|,\\
 p&=k+2\lceil\log_2 n\rceil .
 \end{aligned}
$$
Los pesos enteros se calculan desde el centro hacia afuera por
$$
 w_\mu=2^p,\quad
 w_{j-1}=\lfloor w_j j/\mu\rfloor\quad(j\le\mu),\qquad
 w_{j+1}=\lfloor w_j\mu/(j+1)\rfloor\quad(j\ge\mu).
$$
Si $S_j$ es la suma acumulada hasta $j$, $S$ la suma total y $Z$ un entero uniforme de $p$ bits, usar el menor $j$ con $S_j>\lfloor ZS/2^p\rfloor$.

**Control del error.** Usamos variación total igual a la mitad de la norma de suma absoluta. El descarte de las colas y la renormalización cuestan a lo sumo $2e^{-k}$ por la cuenta de [330, (5)] para Poisson y, a la izquierda, $e^{-z}-1+z\le z^2/2$ para $z\ge0$, con $z=\sqrt{2k/\mu}$. Sin los pisos, los pesos serían $2^p\Pr(Y=j)/\Pr(Y=\mu)$. Cada factor de recursión es a lo sumo uno, por lo cual el error de cada peso es a lo sumo $n$. El error total de pesos es $\le n^2$ y ambas sumas son $\ge2^p$. Al normalizar, la variación total es a lo sumo $n^2/2^p$ por la desigualdad triangular. Finalmente la probabilidad acumulada tras discretizar es
$$
                 2^{-p}\lceil 2^p S_j/S\rceil .
$$
La variación total adicional es $\le n2^{-p}$ por diferencias. Toda la pérdida es a lo sumo $4\cdot2^{-k}\le2^{-b_0-1}$.

Se leen después bloques de $\lceil(\log_2 d)/8\rceil$ bytes independientes, quedándose con los $\log_2 d$ bits bajos por letra. Si $d=1$ basta el número total. El error en variación total de la palabra sigue con la misma cota. Por [330, §4], con
$$
                     u=b_0+2+\lceil\log_2(|\mathcal S|+1)\rceil ,
$$
el riesgo conjunto para todos los valores y apoyos de [330, (3)–(4)] queda acotado por $2^{-b_0}$. Esta afirmación incluye la aproximación de Poisson.

## 2. Recurrencia y envolvente

Al leer hacia el pasado, $D_i$ contiene el mejor premio desde la fila $-i$ en el corte corriente hasta el destino. Al final se parte de $D_0=0$ y de inaccesibilidad en los otros índices. En una marca $i$ sólo pueden terminar en ella, desde el corte anterior inmediato, las semillas $i$ e $i+1$. Por la regla física, si $D_i$ es accesible se lo incrementa en uno y luego, si $i+1<d$, se maximiza $D_{i+1}$ con ese valor nuevo. Si es inaccesible no hay cambio. En particular el valor previo de $D_{i+1}$ se conserva como opción. Se usa $-1$ como indicador de inaccesibilidad, sin incrementarlo jamás. Esto prueba por inducción la identidad con la lista $H_n$ de [330], bajo la conversión del indicador a $-\infty$. Los premios accesibles son enteros entre cero y la longitud de la palabra.

Para evaluar el máximo de las rectas $D_i+is$ de índices accesibles, se insertan en orden creciente de pendiente. Si la nueva recta alcanza a la última a un precio anterior o igual al comienzo de su tramo de máximo, se elimina esa última y se vuelve a comparar. En efecto la última está dominada antes del comienzo por las rectas previas y después por la nueva. En otro caso hasta ese cruce la nueva no supera a la última y desde allí domina a todas. Así los cruces retenidos aumentan estrictamente y la búsqueda binaria usa el valor exacto aun en empates. Cada recta se extrae a lo sumo una vez.

El bucle opcional de C usa la representación nativa de enteros de 64 bits, $d\le 2^{32}$ y menos de $2^{63}$ letras. El programa comprueba la anchura, transmite la longitud de los bytes de cada bloque y acota a $2^{19}$ las letras por bloque. La construcción del índice usa desplazamientos sin signo de a lo sumo 24 bits. El incremento es seguro por la cota del párrafo anterior. La versión general con enteros de Python prescinde de estos límites del bucle rápido.

## 3. Redondeos y costo

La progresión desde $-4\lceil\sqrt A\rceil$ hasta antes de 2, los puntos de [330, §1], el máximo y las demás operaciones lineales se calculan con racionales. Para $Q,E_s$ de [330] se usa la precisión
$$
 B=48+2\,\operatorname{bits}(t+u),\qquad
 \operatorname{bits}(r)=1+\lfloor\log_2 r\rfloor\quad(r\ge1).
$$
La raíz redondeada hacia arriba por raíz entera tiene error $\le2^{-B}$. Para el logaritmo natural de $t+2$ se usa [280] con $k_0=\lfloor\log_2(t+2)\rfloor$ y precisión $P=B+\operatorname{bits}(k_0)+4$. El número $(t+2)/2^{k_0}$ ya es diádico a precisión $P$. En él y en 2, la serie de $2\operatorname{arctanh}((z-1)/(z+1))$ con cola geométrica $\le2^{-P}$, redondeada a esa misma malla, da anchura $\le3\cdot2^{-P}$. El factor total $1+k_0$ deja error $\le2^{-B}$. Como $L_s\le7$ y $U_s\le5$ en la malla, el error por exceso en $E_s$ es a lo sumo
$$
             3\cdot 2^{-B}+2\sqrt{35t\,2^{-B}}+7\cdot 2^{-B}<1.
$$
El de $Q$ es a lo sumo $2^{-B}$. Las bandas elementales usadas para intersecar se redondean sólo por exceso en la raíz superior, lo que no aumenta el ancho respecto a la cota previa a intersecar en el acierto. Si la intersección detecta una contradicción se indica en la salida y se devuelven bandas elementales. Que no detecte contradicción no certifica el acierto. Los órdenes asintóticos se refieren a los intervalos **racionales** que devuelve la rutina `forma_apoyo`. Los doce decimales hacia afuera de la salida de ejemplo son sólo para lectura.

En el resto de esta sección, para los anchos y las cotas de trabajo, tomamos $h=A/\lceil\sqrt t\rceil$. Para paso racional libre se conserva la cobertura, pero el trabajo depende también de $|\mathcal S|$, que puede ser exponencial en el tamaño binario del denominador del paso. Para $q>0$ racional fijo, `parametros` calcula la primera potencia de cuatro $t$ al menos $A^{2q+2}(b_0+\lceil\log_2 A\rceil)$ y la primera potencia de dos $d\ge16t/A$ por comparaciones exactas. Para [330, (9)] elegir $y$ dentro de un factor dos de $A^{3/4-q/2}$ para $A$ grande, por ejemplo una potencia de dos obtenida elevando ambas partes al denominador del exponente. El modo `--orden` sólo planifica tamaños y la secante por defecto de la interfaz es $\ell/4$, que debe ajustarse para (9).

Con estos parámetros $\mu=O_q(A^{4q+3}(b_0+\log A)^2)$ y $\mu\ge b_0+5$ para $A\ge4$. La cinta utiliza a lo sumo
$$
               p+7+(\mu+R)\,8\lceil(\log_2 d)/8\rceil
$$
bits. Son $O_q(\mu(1+\log d))$ aun en el peor caso. La tabla de recuento requiere $O(n)$ enteros de $O(p+\log n)$ bits. La lista, la envolvente y la malla ocupan $O(d+|\mathcal S|)$ números. El recuento y las letras se procesan una sola vez, sin guardar la cinta. La cantidad de precios es $O(1+\sqrt{t/A})$. Los cálculos por precio tienen costo polinómico en las longitudes binarias de los parámetros, de $\mu+R$ y en $B$. En particular se necesitan $O(P)$ términos de la serie anterior por ser $|(z-1)/(z+1)|\le1/3$, con tamaños de racionales polinómicos incluso multiplicando todos los denominadores de esos términos. Los tamaños por precio no se acumulan al minimizar. Esto da costo total polinómico en $A,b_0$ y el tamaño binario de la entrada, con $q$ fijo, en el modelo de bits con memoria suficiente. No se afirma un polinomio en $\log A$.

## 4. Pruebas y una muestra

En `avances/` las versiones quedan identificadas por los primeros 16 dígitos hexadecimales del SHA-256.

* `forma_afin.py` (`c1ff09090a19a81d`) y `cajas_forma.py` (`e3703ec270a445c1`) para la versión de Python.
* `lista_afin.c` (`30c7eeb3dab23475`) para el bucle opcional, que se compila como biblioteca compartida `compilacion/lista_afin.so` en la plataforma de prueba.
* `verificar_forma_afin.py` (`0ed706af0d6ed2ed`). Se ejecutó con y sin `--rapida`. Compara el barrido inverso con la evolución directa desde cada semilla, y la envolvente con la búsqueda completa en los cruces y once precios. Pasaron las 27549 palabras hasta longitudes 9, 7 y 4 sobre 2, 4 y 8 letras respectivamente. También se comprobaron 24 tablas por el solapamiento con la distribución de Poisson encerrada por intervalos, palabras de 554321 letras procesadas en dos bloques para $d>1$, variantes de anchura de lectura y la reconstrucción de los intervalos.
* `muestra_afin_64.json` (`aef3ca8dc75766c2`). Para $\ell=64$, $t=131072$, $d=8192$, $b_0=12$, $y=24$, $h=32/363$, se procesaron 1073735467 marcas, con 298 precios y $u=23$. La lista almacenada permite repetir la inversión con `invertir` usando $A=32$, el tiempo, los bits de error, la lista y el paso del archivo. Se usó una única cinta del sistema, de la que se conserva el resumen criptográfico. El resultado redondeado fue
$$
 \begin{aligned}
         g(64)&\in [78.489671683445,\ 80],\\
         b_{64}&\in [1.036270057933,\ 1.180713095076].
 \end{aligned}
$$
Con $y=32$ en esa misma lista, el segundo intervalo se reduce a $[1.051282624582,1.172470072511]$. [330, (4)] admite esa consulta sin costo de confianza adicional. Aquí $d<16t/A$, situación permitida para la cobertura. El extremo 80 es la cota libre y el intervalo de valor no resuelve los términos pequeños de la expansión.

La afirmación de confianza de este ejemplo tiene riesgo a lo sumo $2^{-12}$ **bajo la hipótesis** de que los bytes provistos por el sistema tienen la ley ideal. No verificamos esa hipótesis mediante pruebas estadísticas ni mediante el resumen criptográfico. El modo de semilla determinista sólo sirve para ensayos sin asignación de confianza. Las comprobaciones finitas no intervienen en la prueba asintótica. $\square$
