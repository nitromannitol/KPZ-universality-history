# Una suma finita para eliminar las restricciones intermedias

## 1. Inversión en una familia de enteros

Para $n\ge1$ usamos el conjunto parcialmente ordenado por coordenadas
$$
       \mathcal P_n=\{k\in\mathbb N^n:\ k_i\ge1,\
                        k_i\le2k_j\text{ si }|i-j|=1\}.
$$
La condición se toma en ambos sentidos. Denotemos por $E(k)$ el conjunto de índices $i$ para los cuales $k-e_i\in\mathcal P_n$, siendo $e_i$ el vector coordenado. La familia es cerrada por mínimos coordenada a coordenada. Por tanto $k-\mathbf1_J$ pertenece a ella para todo $J\subset E(k)$. Para cualquier función $F$ sobre esta familia ponemos
$$
         c_F(k)=\sum_{J\subset E(k)}(-1)^{|J|}
                                      F(k-\mathbf1_J).
$$
Para cada $b\in\mathcal P_n$ vale
$$
                           F(b)=\sum_{k\le b} c_F(k).
 \tag{InvertirEnteros}
$$
En efecto si $k\in\mathcal P_n$ y $u<k$ en el orden parcial, tomamos entre los índices con $u_i<k_i$ uno de mayor $k_i$. Entonces $k_i\ge2$. Si no fuera posible bajarlo en uno, algún vecino $j$ tendría $k_j>2(k_i-1)\ge k_i$ y por la restricción $u_j\le2u_i\le2(k_i-1)<k_j$, contradicción. Así $\{u:u<k\}$ es la unión de los ideales inferiores de $k-e_i$ para $i\in E(k)$. Todas las intersecciones de esos ideales son los ideales de $k-\mathbf1_J$. Al definir por recurrencia los coeficientes que dan la suma (InvertirEnteros), se obtiene la fórmula indicada por inclusión y exclusión. Cada ideal es finito.

Además
$$
                     \sum_i k_i\le n+3\sum_{i\in E(k)} (k_i-1) .
 \tag{Carga}
$$
Si $k_i\ge2$ y $i\notin E(k)$ hay un vecino $j$ con $k_j-1\ge2(k_i-1)$. Se repite hasta alcanzar un índice de $E(k)$ y la cadena se mueve en un solo sentido por aumento estricto. A distancia $a$ de ese índice se cobra a lo sumo $2^{-a}$ veces su exceso sobre uno. La suma de los pesos de los dos lados incluyendo el índice es tres.

## 2. El test local

Sea $F(k)$ el indicador de que se cumplen todas las restricciones sobre un intervalo partido por $n$ nodos variables y dos extremos fijos. En cada tramo la restricción sólo depende de los parámetros en sus extremos y de datos auxiliares ya fijados, que serán comunes a toda la familia de $k$. Para cada tramo $e$ supongamos dado un número $L_e\ge1$ tal que la restricción se cumple en cuanto **todos** los parámetros de sus extremos variables son $\ge L_e$. Esto incluye los tramos con un único extremo variable. Se infiere
$$
     c_F(k)\ne0\quad\Longrightarrow\quad
                \sum_i k_i\le 4n+12\sum_e L_e .
 \tag{Soporte}
$$
En efecto si $i\in E(k)$ y $k_i\ge2(1+\max_{e\ni i} L_e)$, en cualquiera de las evaluaciones de la diferencia todos los extremos variables de sus dos tramos tienen parámetros $\ge k_i/2-1$. Las dos restricciones se cumplen y agrupar por presencia o ausencia de $i$ en $J$ da cero. Como los $L_e$ son al menos uno, para una diferencia no nula cada uno de esos $k_i$ es a lo sumo $2+2\max_{e\ni i} L_e$. Por (Carga) y el hecho de que cada tramo incide a lo sumo en dos índices, esto prueba (Soporte).

Si $F$ vale uno cuando todos los parámetros son suficientemente grandes, por (InvertirEnteros) con $b$ constante grande,
$$
                  \sum_{k:\,\sum k_i\le M} c_F(k)=1
                 \qquad (M\ge4n+12\sum_e L_e).
 \tag{Eliminar}
$$
Sin ninguna condición local, con sólo $|F|\le1$, el miembro izquierdo en módulo es $\le4^M$ para $M$ entero positivo. En efecto si $n>M$ es cero y si $n\le M$ hay $\binom{M}{n}\le2^M$ listas de enteros positivos con suma a lo sumo $M$ antes de imponer la restricción entre vecinos. Cada coeficiente usa a lo sumo $2^n$ evaluaciones. La misma cota sirve para la suma de los módulos de los coeficientes numéricos que multiplican a las evaluaciones de $F$.

## 3. Varios intervalos

Sobre $p$ intervalos con listas propias, si el evento global tiene indicador $F_0\prod_{j=1}^p F_j(k^j)$ con $F_0$ independiente del valor de los índices en sentido funcional, usamos
$$
             \mathcal S=F_0 \prod_{j=1}^p
                       \sum_{k^j:\,\sum k^j_i\le M} c_{F_j}(k^j).
 \tag{Producto}
$$
Es una combinación lineal de indicadores globales, de suma de módulos de los pesos $\le4^{pM}$. Los parámetros de los indicadores evaluados siguen teniendo suma a lo sumo $M$ **por intervalo**. Si $F_0=1$ y sólo en $b$ de los intervalos no se ha verificado (Eliminar), entonces $|\mathcal S|\le4^{bM}$ y se tiene $\mathcal S=1$ si $b=0$. Si $F_0=0$ la suma es cero. No hace falta independencia probabilística entre los datos de las funciones a las que se aplica esta regla. La dependencia se tratará al estimar los fallos simultáneos.

