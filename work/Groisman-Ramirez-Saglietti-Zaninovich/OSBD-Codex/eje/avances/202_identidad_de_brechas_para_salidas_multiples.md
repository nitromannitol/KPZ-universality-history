# Identidad de brechas para salidas múltiples

**14 de diciembre de 2026.** Para un número fijo arbitrario de cadenas disjuntas con origen común y distintos tiempos finales probamos una identidad de mínimo sobre una tabla triangular. Sus entradas indican los tiempos de observación de brechas entre longitudes de RSK. Se demuestra directamente para palabras finitas. La lista de brechas que resulta satisface la condición de [201, (1)].

## 1. Identidad

Sea $W$ una palabra finita en $\{1,\ldots,n\}$, con $n\ge k\ge1$. En el prefijo de longitud $t$ denotemos por $\lambda_j(t)$ la longitud de la fila $j$ de RSK sin escalera, con cero en las filas ausentes. Sea $g_j(t)=\lambda_j(t)-\lambda_{j+1}(t)$. Para enteros $0\le y_1\le\cdots\le y_k\le |W|$ tomamos el máximo total $P_k(y_1,\ldots,y_k)$ de las longitudes de $k$ subsucesiones débilmente crecientes, sin posiciones compartidas, con la cadena $r$ contenida en el prefijo $y_r$, como en [193, §2]. Se admite la cadena vacía.

Tomemos los enteros $t_{r,j}$ con $1\le r\le k$, $0\le j<r$, sujetos a
$$
 \begin{split}
     t_{r,0}&=y_r,\\
          t_{r,j+1}&\le t_{r,j}\quad(0\le j< r-1),\\
          t_{r,j}&\le t_{r+1,j+1}\quad(1\le r<k,\ 0\le j<r).
 \end{split}                                                      \tag{1}
$$
En particular todas las entradas están entre $y_1$ y $y_k$. Entonces
$$
         \sum_{r=1}^k\lambda_1(y_r)-P_k(y_1,\ldots,y_k)
              =\min_{(1)}\ \sum_{r=2}^k\sum_{j=1}^{r-1}
                                                    g_j(t_{r,j}). \tag{2}
$$

Para $k=2$ el mínimo es el de $g_1$ entre los dos plazos. Para $k=3$ se recupera [07, (R3)]. La tabla permite iguales plazos y observaciones repetidas de una misma brecha sin separar artificialmente los tiempos.

## 2. Una palabra con las mismas formas de prefijos

El número $P_k$ depende sólo de las formas de los prefijos. Para verlo truncamos después de $y_k$ y, inmediatamente después del prefijo $y_r$ en la palabra original, insertamos un bloque de $N>|W|$ copias de una letra nueva $d_r$, con
$$
                               d_1>\cdots>d_k>n .
$$
En los empates los bloques se colocan en orden creciente de $r$. Una cadena no puede tocar más de un bloque. Por Greene como en [193, §1], el máximo en $k$ cadenas sin plazos en la palabra ampliada es $kN+P_k$. En efecto se pueden agregar los bloques respectivos a cadenas óptimas con plazos, y en un óptimo ampliado hay que tocar cada bloque, por lo que cada cadena toca uno distinto y sus letras originales preceden a ese bloque.

Por la inserción por filas, el subtableau de letras originales no se altera al insertar una letra nueva $d_r$. Cuando se procesa una letra original, su inserción en las filas de letras originales se realiza como si no hubiera bloques. Al crecer ese subtableau en una fila, se desplaza la primera de las letras nuevas de esa fila si la tiene. Esa letra sigue insertándose en las filas siguientes únicamente entre letras nuevas. Por tanto la evolución de las listas de letras nuevas en las distintas filas se determina por el orden de inserción de los bloques y por las filas en que crece la forma original. Junto con la forma original, esas listas determinan la forma ampliada. Por Greene, con la justificación del segundo tomo [07, §1], esto prueba la afirmación.

Sea $i_u$ el índice de la fila que crece en el paso $u$ de la palabra original. Sustituimos la letra del paso $u$ por $n+1-i_u$ para obtener una palabra $\widetilde W$. Tiene las mismas formas en todos los prefijos. En efecto en el tableau de $\widetilde W$ cada columna de altura $b$ lleva de arriba abajo $n-b+1,\ldots,n$. Se prueba por inducción. Si se va a aumentar la altura de la columna $c$ de $i-1$ a $i$, las anteriores tienen altura $\ge i$ y la letra a insertar es $n-i+1$. Al llegar a la fila $j<i$ lleva el valor $n-i+j$, que no es menor que las entradas de las columnas anteriores y es estrictamente menor que la entrada de $c$, igual a $n-i+1+j$. La expulsa y continúa a la fila siguiente. En la fila $i$ agrega $n$ al final. Esto incluye $i=1$ y prueba la inducción. Por lo anterior podemos calcular $P_k$ en $\widetilde W$.

## 3. Recorridos sin letras compartidas

A cada cadena $r$ de $\widetilde W$ le podemos asociar, para $1\le u\le y_r$, una sucesión no decreciente de etiquetas en $\{1,\ldots,n\}$ que coincide con las letras elegidas en la cadena. Fuera de los pasos elegidos se mantiene el valor previo, con uno antes de la primera elección. En cada paso ordenamos las etiquetas de las $l$ cadenas aún activas, $f_1\le\cdots\le f_l$, y como en [07, §2] las reemplazamos por
$$
           b_i=\min\left(n-l+i,\ \max_{p\le i}(f_p+i-p)\right),
                                   \quad 1\le i\le l .             \tag{3}
$$
Las nuevas etiquetas son estrictamente crecientes y conservan la presencia de cada etiqueta distinta que estaba activa. En efecto el máximo interior avanza al menos de uno en uno y, si avanza en más de uno, llega exactamente a $f_i$. Como también es $\ge f_i$, alcanza todo valor de la lista original a más tardar en la posición de ese valor. El tope de (3), si actúa, rellena un sufijo de enteros hasta $n$ y por ello conserva la propiedad.

En pasos sucesivos se retiran algunas cadenas y las etiquetas de las restantes sólo aumentan débilmente. Cada estadístico de orden que subsiste por su índice aumenta débilmente, y el tope $n-l+i$ tampoco disminuye. Así cada $b_i$ de índice fijo es no decreciente mientras existe. Asignamos la etiqueta de rango $k-r+1$ a la nueva cadena $r$ en los pasos $u\le y_r$. Este rango existe porque todos los plazos con índice mayor o igual que $r$ están activos. Al ir retirando cadenas se retiran rangos altos.

Pasando a los índices de fila, hemos obtenido funciones $a_r(u)=n+1-b_{k-r+1}$ no crecientes en $u$ y estrictamente crecientes en $r$ entre cadenas activas, con valores en $\{1,\ldots,n\}$. Se toma en la cadena $r$ la letra del paso $u$ si $a_r(u)=i_u$. No hay coincidencias y toda letra tomada por las cadenas originales de $\widetilde W$ está recogida, quizá en otra cadena. Por tanto $P_k$ es exactamente el máximo del número total de coincidencias $a_r(u)=i_u$ en tales recorridos. La desigualdad opuesta se debe a que cualquier familia de recorridos con esas propiedades da cadenas admisibles.

## 4. El mínimo de brechas

Para un recorrido definimos $s_{r,0}=y_r$ y, para $1\le j<n$,
$$
        s_{r,j}=\#\{1\le u\le y_r:\ a_r(u)\ge j+1\}.
$$
El conjunto contado es un prefijo. Si $p_r$ es el número de coincidencias de la cadena $r$, entonces
$$
              \lambda_1(y_r)-p_r=\sum_{j=1}^{n-1} g_j(s_{r,j}).
                                                                    \tag{4}
$$
En efecto, durante los pasos desde $s_{r,j}+1$ hasta $s_{r,j-1}$ se recogen los incrementos de $\lambda_j$, tomando $s_{r,n}=0$. Al sumar se obtiene la identidad.

Para $0\le j<r$ ponemos $t_{r,j}=s_{r,j}$. La tabla cumple (1) por la monotonía de cada recorrido y por la desigualdad estricta de índices de fila en dos cadenas consecutivas mientras la primera está activa. Descartando los términos no negativos de (4) con $j\ge r$ y tomando recorridos óptimos se obtiene la desigualdad $\ge$ en (2).

A la inversa, dada una tabla con (1), tomamos
$$
               a_r(u)=1+\#\{1\le j<r:\ t_{r,j}\ge u\},
                                    \qquad 1\le u\le y_r .
$$
Son no crecientes en $u$. Si $a_r(u)=b$ y $r<k$, entonces $t_{r,b-1}\ge u$, incluyendo $b=1$, luego $t_{r+1,b}\ge u$. Por tanto $a_{r+1}(u)>a_r(u)$. Estos recorridos realizan la tabla y en (4) todos los términos con $j\ge r$ son cero. Esto prueba la otra desigualdad de (2).

## 5. Orden de las observaciones

En la suma de (2) ordenamos las $m=k(k-1)/2$ entradas con $j\ge1$ según su tiempo $t_{r,j}$, después por $r$ creciente y en último lugar por $j$ decreciente. Sea $\omega$ la lista de sus índices $j$ en ese orden. Para cada $j$ las apariciones están ordenadas por $r$, y entre dos consecutivas con filas $r,r+1$ aparece el índice $j+1$. En efecto,
$$
                   t_{r,j}\le t_{r+1,j+1}\le t_{r+1,j}
$$
y el desempate mantiene el orden indicado. El índice $k-1$ aparece solamente una vez.

En una sublista contigua no vacía consideremos una componente de índices $\{p,\ldots,q\}$ de su soporte. El índice $q$ aparece a lo sumo una vez porque no aparece $q+1$. Después $q-1$ aparece a lo sumo dos veces, y en general $i$ en la componente aparece a lo sumo $q-i+1$ veces, aplicando sucesivamente la propiedad anterior. La longitud aportada por la componente es por tanto a lo sumo $(q-p+1)(q-p+2)/2$. Sumando en las componentes se obtiene exactamente la condición [201, (1)].

Con brechas estrictas de partículas, $G_j=g_j+1$, si las cadenas tienen déficit total a lo sumo $b$ respecto de sus plazos individuales, se obtienen $m$ observaciones de $G_{i_l}\le b+1$ en tiempos ordenados dentro del intervalo entre el menor y el mayor plazo. El orden de índices pertenece al conjunto finito de listas de §5, aun si las cadenas y los plazos se eligen al observar la palabra. En un proceso de Poisson se pueden tomar como tiempos físicos los cortes de los prefijos, admitiendo ambos límites laterales y usando en orden los cortes de los plazos. Cada prefijo intermedio tiene un corte entre los dos extremos.

El programa $\,\mathrm{verificar\_tabla\_rsk.py}$ compara el máximo de las cadenas etiquetadas con el mínimo triangular en palabras cortas. La comprobación es adicional a la prueba determinista.
