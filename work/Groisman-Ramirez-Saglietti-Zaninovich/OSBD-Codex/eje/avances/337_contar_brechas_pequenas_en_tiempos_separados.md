# Contar brechas pequeñas en tiempos separados

**15 de diciembre de 2026. Objetivo A.** Estimamos la proporción de la malla de [125] en la que puede fallar el tubo por falta de brecha. En un único tiempo [130, (2)] da una cota superior de orden cuadrático. Reservamos una potencia lineal para estimar todos los momentos del número de nodos, sin suponer independencia entre las brechas.

## 1. Enunciado

En la ventana de grado fijo de [119, §1] tomamos una caja determinista de $M$ filas independientes de Poisson de tasa uno y duración $M\lambda$, $\lambda\asymp\ell$. Sean $f$ una frontera con márgenes de proporción fija y $m$ un entero tal que $f-m$ aún tiene margen de proporción fija a izquierda. Sea $G_f$ de [124, §1] a nivel de entrada $k=f-m$. Como en [130] usamos $s_l=\sqrt\ell\,l^{1/3}$, $w_l=s_l^2$, y $K$ permite potencias fijas de $\log(2+\ell)$ con constantes.

Sea $\eta>0$ fijo, $\sqrt\ell\,\ell^\eta\le D\le s_m\ell^{-\eta}$ y consideremos puntos deterministas $y_i$ consecutivos de una malla de paso $D^2$ dentro de $|y_i-f\lambda|\le K w_M$. Para umbrales polilogarítmicos prefijados $K_0,K_1$ sea
$$
   A_i=\{\exists y:\ |y-y_i|\le K_0 D^2,\ G_f(y)\le K_1 D\}.
$$
Se usan ambos lados de los saltos. Para (1) se fijan $f,m,D$ de manera determinista. Sea $I$ un segmento determinista de $N$ índices. Con $R=s_m/D$ se cumple para todo entero fijo $p\ge1$
$$
 \boxed{\displaystyle
   \mathbb E\left(\sum_{i\in I}\mathbf1_{A_i}\right)^p
          \le K_p\left(1+\sqrt N+N/R\right)^p.}                    \tag{1}
$$
En particular para $H\ge m$ de grado fijo y $N\le C(1+w_H/D^2)$, simultáneamente en todos esos segmentos, salvo fallo de potencia arbitraria,
$$
         \sum_{i\in I}\mathbf1_{A_i}
                 \le C_\epsilon\ell^\epsilon
                              (w_H/D^2)(D/s_m)                     \tag{2}
$$
para todo $\epsilon>0$ fijo. En efecto $s_H/D\ge R$ y se usa (1) a orden alto antes de unir. Se pueden tomar polinómicamente muchas mallas y traslaciones deterministas, también reflejando el tiempo y las filas.

## 2. Un ensayo local

Fijemos $1\le r\le m$ con $D\le s_r$. En particular $r\ge\ell^{3\eta}$. Definimos una región determinista en las últimas $r$ filas del prefijo hasta $f$,
$$
      \mathcal T_i(r)=
        \{(l,v): f-r<l\le f,\ 
                    |v-y_i+(f-l)\lambda|\le K_2 w_r\}.
$$
Las coordenadas temporales son físicas. Elegiremos $K_2$ polilogarítmico uniforme en $r$. Hay un suceso $B_i(r)$ medible sólo en los relojes restringidos a esa región, con
$$
 \begin{aligned}
   \Pr(B_i(r))&\le K D/s_r+O_P(\ell^{-P}),\\
   \Pr(A_i\setminus B_i(r))&=O_P(\ell^{-P}).                       \tag{3}
 \end{aligned}
$$
Como de costumbre, para cada potencia de fallo prefijada $P$ se fijan los polilogaritmos en la definición de los ensayos.

La condición $A_i$ implica dos cadenas a déficit $\le K_1D$ respecto de $C_f(y)$ con el mismo corte $y$, disjuntas en marcas en las últimas $m$ filas. Es la duplicación de [124, §3] con Greene, sustituyendo las dos copias por prefijos reales como en [130, §6]. Cada cadena tiene déficit a lo sumo el agregado porque individualmente no supera a $C_f(y)$. En las últimas $r$ filas conservan déficit $\le K_1D$ respecto de sus propios libres entre la entrada y $y$. Si las entradas son $a,a'$ se tiene, salvo fallo arbitrario,
$$
              |a-y_i+r\lambda|,\ |a'-y_i+r\lambda|
                                         \le K_3 w_r .             \tag{4}
$$
Es [08, (2)] aplicada al prefijo de $f$ filas con pendiente $y/f$ y a esas últimas $r$ filas. En efecto $r|y/f-\lambda|\le K r w_M/M\le K w_r$ y $D\le s_r$. Se permiten tiempos reales con los márgenes de [08].

Elegimos $K_3$ suficientemente grande para (4). En los relojes **sólo de la región** pedimos en $B_i(r)$ dos cadenas disjuntas en esas $r$ filas, a déficit $\le K_1D$ de los respectivos libres calculados sólo con marcas de la región, con entradas que satisfacen (4) y salida común $|y-y_i|\le K_0D^2$. Entre dos cortes se permiten las marcas de la región en el orden usual, sin pedir que las esperas estén dentro de ella.

Justifiquemos que el recorte preserva simultáneamente las cadenas testigo y los valores de los libres usados para compararlas. Para cada entrada y salida admitidas la duración de las $r$ filas tiene pendiente $\theta=\lambda+O(K w_r/r)\asymp\ell$. En toda cadena de déficit $\le K_1D$ entre ellas y para cualquier frontera interna, la duración a un lado del corte difiere de la pendiente $\theta$ por su altura en a lo sumo $K w_r$. En efecto se usa [08, (2)] en el lado con altura al menos $r/2$, y se resta de la duración total para el otro. Los cortes pueden ser los dos de cada fila que porta una marca elegida. Luego toda marca cobrada satisface la desigualdad de $\mathcal T_i(r)$ para $K_2$ grande, pues $\lambda\le C w_r$. Se aplicó la regularidad de [08] en una ventana polinómica **antes** de fijar las entradas. Esto contiene también al óptimo de cada libre irrestricto, de modo que las longitudes restringida e irrestricta coinciden. Así se obtiene la segunda línea de (3) y, en la misma regularidad, $B_i(r)$ da dos cadenas válidas para el ensayo con los libres completos.

Para acotar la probabilidad basta ahora la primera parte de [130, §2]. Greene y la fórmula de dos cadenas con salida común dan un corte $x$ entre $a,a'$ donde la brecha entre las dos primeras longitudes RSK de la caja de $r$ filas entre $x$ e $y$ es $\le2K_1 D$. Redondeamos $y$ a $y_i$ y $x$ a una malla determinista de paso $D^2$ en la ventana (4), ampliada en un paso. Por [07, (MC3)] en ambos sentidos el costo en brecha es a lo sumo $K D$. Aquí todos los desplazamientos de las puntas son $\le K D^2$ y las duraciones del corredor $r\lambda+[-K,K]w_r$. Se usan la inversión de ambas coordenadas y la discretización en tiempos enteros del extremo que se mantiene fijo como en [130, §2]. La brecha se obtiene restando las variaciones de dos líneas de la misma pendiente. Son a lo sumo $K w_r/D^2$ pares deterministas. En cada uno, [113, (2)] incluyendo el desplazamiento de la escalera cuesta $K(D/s_r)^3$. La unión da la primera línea de (3). No se aplicó la ley de longitudes RSK a una región de tiempo recortada.

## 3. Distancias a los vecinos

Fijemos $p$ índices distintos $i_1<\cdots<i_p$ y escribamos $l_j=i_{j+1}-i_j$ para $1\le j<p$, $l_0=l_p=\infty$. Sea $a_j=\min(l_{j-1},l_j)$. Elegimos una potencia de logaritmo $K_4\ge 8K_2$ con $K_4\ge1$, y buscamos para $i_j$ el mayor entero $r_j\le m$ tal que
$$
                       w_{r_j}\le D^2 a_j/K_4 .
$$
Si no existe o si $s_{r_j}<D$ no aplicamos ningún ensayo en ese índice. Entonces $a_j\le C K_4$, por el cociente de radios consecutivos y $s_1\le D$. En los otros índices
$$
              D/s_{r_j}\le C\big(R^{-1}+\sqrt{K_4/a_j}\big).
$$
Para cada par de los índices retenidos la diferencia de las rectas centrales en toda fila común de sus regiones es $|i_j-i_k|D^2$. Las dos semianchuras suman a lo sumo la cuarta parte de esta distancia. Por tanto sus ensayos $B_{i_j}(r_j)$ son independientes en la ley original de Poisson. Usando (3) y pagando los fallos por separado se deduce
$$
  \Pr\!\left(\bigcap_{j=1}^p A_{i_j}\right)
      \le K_p\prod_{j=1}^p
                (R^{-1}+l_{j-1}^{-1/2}+l_j^{-1/2})
                                      +O_P(\ell^{-P}).             \tag{5}
$$
La cota incluye los índices sin ensayo por el ajuste de $K_p$. No se han elegido los radios a partir de las cadenas.

Al expandir el producto, si en $b$ factores se tomó el término $R^{-1}$, las otras $p-b$ elecciones asignan a cada distancia finita un exponente $-v/2$ con $v=0,1,2$. Sumamos en el primer índice, a costo $N$, y en todas las distancias entre uno y $N$, olvidando la restricción sobre su suma. Como
$$
       \sum_{l=1}^N l^{-v/2}\le C\log(2+N)N^{1-v/2},
$$
el costo es a lo sumo $K_p N^{(p+b)/2}R^{-b}$, dentro de (1). En el desarrollo del momento ordinario los productos con índices repetidos se tratan por la cuenta con la cantidad efectiva de índices, usando que los factores son indicadores. El número de términos a sumar es polinómico para $p$ fijo, y $P$ se elige suficientemente grande. Así se obtienen (1)–(2). $\square$

Si la malla es la de [125] de paso $D^2$, los nodos malos están incluidos en los $A_i$ con $K_0=1$ y $K_1$ suficientemente grande, salvo una excepción común de potencia arbitraria. En efecto las cuentas y la cota respecto de la cuerda se cumplen en [125, (1)], y el fallo restante de [125, (2)] implica que la diferencia entre $C$ y el segundo perfil sea $\le K_1D$ en algún corte. En este uso no se exige un corte relevante para la suma de las dos caras.
