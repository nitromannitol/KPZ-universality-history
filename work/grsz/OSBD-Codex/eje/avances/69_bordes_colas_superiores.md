# Colas de las diferencias de borde y permanencia de la elección inicial

**13 de diciembre de 2026.** Estimamos la probabilidad de que el plano supere a la semilla, y de que supere a las visitas completas. Se estudian tanto una caja determinista como los reinicios de un compacto. La estimación logarítmica de [61] localiza la decisión inicial en pocas columnas. Se obtiene aquí la tasa exponencial en el tamaño del exceso, junto con una potencia de la pendiente temporal. Las cotas inferiores se dan por separado.

## 1. Enunciado

Trabajamos en la misma realización de relojes de Poisson de tasa uno de [59, §1], con columnas y tiempos en una ventana polinómica fija en $\ell$, y $\Lambda=\log(2+\ell)$. Usamos el intervalo temporal $[u,v)$ y todas las columnas de $i$ a $j$, con $M=j-i+1$. Escribamos $F_0,S_0$ para las alturas del plano y de la semilla y $V_0$ para el peso de visitas a todas las columnas en el mismo intervalo. A las tres variables se les aplica piso cero. Sean
$$
    D_1=F_0-V_0,\qquad D_2=F_0-S_0,\qquad
    \rho_1=2,\qquad \rho_2=(3+\sqrt5)/2 .
$$
Fijemos $\delta>0$, $\nu\ge\delta$ y $0<c<C$. Consideramos cajas con
$$
           \ell^\delta\le M\le\ell^\nu,\qquad
                   c\ell M\le v-u\le C\ell M .
$$
Para $b\in\mathbb Z$ e $i$ fijos se permite elegir $u\in[b,b+1)$ y cualquier $v,j$ en este dominio. Para cada $A>0$ hay constantes $C_A,p_A<\infty$ tales que para $h=1,2$ y $q\ge1$
$$
 \Pr\{\text{existe una caja así con }D_h\ge q\}
        \le C_A\Lambda^{p_A}\ell^{-h/2}\rho_h^{-q}
                                          +C_A\ell^{-A}.         \tag{1}
$$
Se admiten dependencias de los parámetros fijos. Salvo la excepción de potencia arbitraria, el piso es superfluo simultáneamente en todas las cajas. Se permiten traslaciones deterministas de las ventanas y los supremos se toman en la compleción de la ley, como en [58, §5].

Para los parámetros de [59, (1)] con $\ell^\delta\le K\le\ell^\nu$, sean $D_h(z)$ los costos anteriores en la caja de argumentos $z$. En todo compacto fijo $\mathcal C\subset U$ se tiene
$$
 \Pr\{\sup_{z\in\mathcal C}D_h(z)\ge q\}
     \le C_A\Lambda^{p_A} K^{5/3}\ell^{1-h/2}\rho_h^{-q}
                                           +C_A\ell^{-A}.        \tag{2}
$$
En efecto las condiciones sobre el número de columnas y las pendientes se mantienen al disminuir $\delta$ y aumentar $\nu$ y el compacto de pendientes. Para cada una de las $O(K)$ posibles columnas iniciales $i$, el tiempo inicial pertenece a $i\ell+[-C'\ell K^{2/3}, C'\ell K^{2/3}]$ porque $i=\lfloor Ks\rfloor$ y $\tau\sim2\ell K^{2/3}$. Bastan $O(\ell K^{5/3})$ pares deterministas $(i,b)$, y se elige la potencia de excepción de (1) antes de unir. El supremo de enteros, si alcanza el umbral, tiene un testigo. La ausencia del costo de una unión en la salida será importante para el exponente.

## 2. Dos libres con casi el mismo peso

Sean $L_n$ el libre de Poisson en $n$ columnas, $L_{n-h}'$ el libre en sus últimas $n-h$ columnas, con **los mismos** extremos temporales deterministas, de duración $t\asymp\ell$. Si $h$ es un entero fijo positivo, $h<n\le C_0\Lambda$ y $0\le B\le C_0\Lambda^{C_0}$, entonces
$$
              \Pr\{L_n-L_{n-h}'\le B\}
                               \le C\Lambda^p\ell^{-h/2}.        \tag{3}
$$
Los exponentes y constantes pueden depender aquí de $h,C_0$ y del intervalo de comparabilidad de $t/\ell$.

Para demostrarlo reflejamos el tiempo y el orden de las columnas en la palabra de las marcas. El segundo libre pasa a usar las primeras $n-h$ letras del alfabeto. Aplicamos la inserción por filas de Robinson–Schensted–Knuth, abreviada RSK, que preserva en la primera fila la longitud máxima de una subsecuencia débilmente creciente. Precisamos las identidades combinatorias necesarias.

* En el tableau de inserción las filas son débilmente crecientes y las columnas estrictas. Se inserta una letra en la primera fila sustituyendo la primera entrada estrictamente mayor, que pasa a la fila siguiente por la misma regla. Si no hay entrada mayor se añade al final y se termina. El índice de columna de cada sustitución o adición es a lo sumo el de la sustitución precedente por la estricta desigualdad vertical antes del paso. La entrada que se coloca supera a la de arriba, pues en caso de desplazarse a la izquierda esa celda superior precedía a la primera mayor de su fila. Esto mantiene las condiciones del tableau. Anotar en cada casilla nueva el paso de creación da un tableau estándar. Para invertir se elimina en orden inverso de creación la casilla correspondiente y se transporta su entrada hacia arriba sustituyendo en cada fila la última estrictamente menor. Tal entrada existe por la desigualdad vertical, y la columna de sustitución no disminuye hacia arriba. En caso de moverse a la derecha la entrada de abajo, si existe, es estrictamente mayor que la que se coloca por la regla de la última menor aplicada en el paso previo. Se conservan las condiciones y se invierte la inserción. Esto da la biyección con pares de tableaux de la misma forma.
* La entrada $j$ de la primera fila es el menor último símbolo de una subsecuencia débilmente creciente de longitud $j$ en el prefijo leído. La regla de sustitución en esa fila da esta propiedad por inducción. Restringir el tableau a los símbolos $\le r$ da el mismo tableau de inserción que suprimir en la palabra las letras mayores que $r$, porque cada letra expulsada que ya supera $r$ sólo altera letras mayores. Así las formas $\lambda^{(r)}$ de esas restricciones determinan el tableau y satisfacen
$$
              \lambda^{(r+1)}_i\ge\lambda^{(r)}_i
                                      \ge\lambda^{(r+1)}_{i+1}.
$$
Recíprocamente esos entrelazamientos de particiones, con a lo sumo $r$ partes en el nivel $r$, dan un tableau al poner la etiqueta $r$ en las casillas añadidas en ese paso. Tienen a lo sumo una adición por columna en cada paso. Obtenemos $L_n=\lambda^{(n)}_1$ y $L_{n-h}'=\lambda^{(n-h)}_1$ en la palabra reflejada.
* La probabilidad de cada palabra de longitud $m$ es $e^{-nt}t^m/m!$. Fijado el tableau de inserción, con $\lambda=\lambda^{(n)}$, $m=|\lambda|$ y $z_i=\lambda_i+n-i$, el número de posibles tableaux estándar es
$$
          m!\det\left[\frac{1}{(z_i-n+j)!}\right]_{i,j=1}^n
                   =m!\frac{\prod_{i<j}(z_i-z_j)}{\prod_i z_i!}.
$$
Se usa cero para el factorial inverso de un entero negativo. En efecto se cuentan trayectorias de las longitudes de las filas más la escalera $(n-1,\dots,0)$, con un incremento unitario por paso y orden estricto. Al sumar con signo las trayectorias desde todas las permutaciones del inicio hasta $z$, las que tienen encuentro se cancelan intercambiando hasta el primer encuentro las dos coordenadas que se igualan. Sin encuentros sólo puede usarse el orden inicial, pues cada paso incrementa una sola coordenada en uno. Esto da el determinante por conteo multinomial. Se extraen $1/z_i!$ y quedan los polinomios factoriales mónicos de grados $n-1,\ldots,0$, dando el Vandermonde.

Por lo tanto la probabilidad de cada configuración de formas entrelazadas es
$$
        e^{-nt}t^{|\lambda|}
                    \frac{\prod_{i<j}(z_i-z_j)}{\prod_i z_i!}.   \tag{4}
$$
Salvo excepción menor que cualquier potencia de $\ell^{-1}$ se tiene $z_1\le t+\sqrt t\,\Lambda^3$. En efecto en cada fila las oscilaciones del conteo menos la duración hasta $t$ son a lo sumo $C\sqrt t\,\Lambda$ salvo ese fallo, por Chernoff en tiempos enteros y redondeo monótono. Se suma sobre los $n$ intervalos de una trayectoria y se añade la escalera.

Sobre las configuraciones que además cumplen el evento de (3) aumentamos las primeras longitudes de los últimos $h$ niveles en
$$
      0\le e_1\le\cdots\le e_h\le J,\qquad
                        J=\lfloor\sqrt t\,\Lambda^{-4}\rfloor .
$$
Los entrelazamientos se conservan y cada nueva masa (4) es por lo menos una constante por la anterior. El Vandermonde no disminuye y la razón de los demás factores es $\prod_{l=1}^{e_h}t/(z_1+l)\ge c'>0$ por la cota sobre $z_1$. Hay al menos $J^h/h!$ elecciones. Cada imagen tiene a lo sumo $(\lfloor B\rfloor+1)^h$ preimágenes contando también las elecciones, pues las longitudes originales en esos $h$ lugares estaban entre $\lambda^{(n-h)}_1$ y $\lambda^{(n-h)}_1+B$, con el primer extremo sin modificar. Al sumar las masas se obtiene (3).
## 3. Dos cortes deterministas de un óptimo del plano

Numeramos las columnas desde $1$. Fijemos un grado de excepción $A$ y un entero $H>2A+6$, $H\ge4$. Se pueden aumentar estos parámetros antes de iniciar el argumento. Tomemos un entero $L=\lceil C_1\Lambda\rceil$ y dos tiempos deterministas
$$
                  t_0=b+L,\qquad t_1=t_0+\ell .
$$
Se tiene $u<t_0<t_1<v$ para $\ell$ grande. Trabajamos primero en un evento de fallo $O_A(\ell^{-A})$ sobre la ventana polinómica correspondiente. Se verifican las siguientes propiedades.

1. Todo óptimo del plano ha omitido antes de su primera marca a lo sumo $C_2\Lambda$ columnas. Todas sus marcas antes de $t_1$ están en las primeras $J_0=\lceil C_3\Lambda\rceil$ columnas. Para la primera afirmación se aplican [61, (1)–(2)] a la caja cerrada exterior y a su interior abierto. Para la segunda, una cadena óptima del plano es óptima para las visitas a su sufijo con las puntas originales, y su pendiente por columna está entre $c\ell$ y $2C\ell$ porque $M\ge\ell^\delta$. Por [61, §3] con el parámetro de bisección $R=\lceil C_4\Lambda\rceil$ de esa sección, la última marca de las primeras $p$ columnas de ese sufijo, $R\le p<2R$, ocurre al menos $c\ell p/2$ después de $u$. Para $\ell$ grande esto supera $t_1-u$. Basta elegir $C_3$ grande tras fijar $C_2,C_4$.
2. Se pueden visitar en orden las primeras $J_0$ columnas en $(b+1,t_0)$. En $[b,t_0]$ el libre de las primeras $J_0$ columnas tiene valor $\le C_5\Lambda$. Elegimos $C_1$ tras $C_3$ y luego $C_5$, por la cola de la suma de exponenciales y [56, (3)], igual que en [61, §5]. La primera propiedad no requiere que $C_3$ dependa de $C_1$, pues $L=o(\ell)$ para todo $C_1$ fijo.
3. Entre $t_0,t_1$ el libre de las primeras $n$ columnas excede a las visitas completas en a lo sumo $C_6\Lambda^3$ para todo $1\le n\le J_0$. En estas cajas la duración por columna puede ser de orden $\ell/\Lambda$. Para aplicar [44, (4a)] se toma como parámetro de crecimiento $\ell'=\ell/n$, con $n\le(\ell')^{1/20}$ y duración $n\ell'$. Los grados de la ventana se pueden ampliar y la potencia de excepción se elige antes de unir sobre $n$. También se puede aplicar directamente la construcción de [44, §3] con intervalos de longitud $C_A\Lambda$ porque $n C_A\Lambda<\ell$.

Podemos suponer que los tiempos deterministas empleados no son marcas. Si $D_h\ge q\ge1$, fijemos un óptimo del plano testigo. Debe usar al menos una marca antes de $t_0$, pues de lo contrario por las propiedades 1 y 2 se podría llegar a su primera columna con una cadena de visitas y continuar con el resto. Sean $r$ la primera columna en la que recoge marca, $a$ la de la última marca anterior a $t_0$, y $n$ la de la última marca anterior a $t_1$. Se tiene
$$
                      h+1\le r\le a\le n\le J_0.
$$
En efecto si $r=1$ la cadena ya visita todas, y si $r=2$ la puede imitar la semilla. La contribución hasta $t_1$ es a lo sumo $C_5\Lambda$ más el libre de las columnas $a,\ldots,n$ entre $t_0,t_1$. Un competidor para el perfil inferior puede visitar las columnas $1,\ldots,n$ en ese segundo intervalo y continuar por las mismas marcas posteriores del testigo, pues queda en su misma columna $n$ al corte. Por 3, para cada entero $l$ con $1\le l<a$ se obtiene, en la notación de §2 en ese segundo intervalo,
$$
                   L_n-L_{n-l}'\le C_5\Lambda+C_6\Lambda^3 .    \tag{5}
$$
Esta desigualdad sólo depende de las marcas entre $t_0$ y $t_1$ para $n,l$ deterministas. Por (3) y unión en $n$, el caso $a>H$ tiene probabilidad $O_A(\ell^{-A})$ tomando $l=H$. Para el resto usamos $l=h$ y el evento unión en $n$ de (5) tiene probabilidad $\le C\Lambda^p\ell^{-h/2}$. Falta una condición en los tiempos anteriores a $t_0$ que capture la magnitud $q$.
## 4. Encuentro con una cadena de primeras llegadas

En el caso $a\le H$ usemos hasta el primer encuentro con el óptimo del plano la siguiente cadena competidora.

* Para $h=1$ comienza en una posición ficticia $0$ sin reloj. Salta a $1$ en su primera marca a partir de $u$. En cualquier columna positiva recoge todas sus marcas hasta la primera marca de la siguiente columna, en la que salta recogiendo esa marca.
* Para $h=2$ comienza en $1$ con altura cero al reinicio. Usa el mismo procedimiento en las columnas positivas, incluyendo la posibilidad de saltar a $2$ antes de recoger una marca de $1$.

Representamos la cadena del plano como estacionada inicialmente en $r$, con valor inicial cero, y con saltos al recoger la primera marca de cada columna sucesiva. Esta representación realiza exactamente el mismo peso desde el plano. La competidora está estrictamente detrás hasta el encuentro. Este ocurre a más tardar en $t_0$ por la propiedad 2, el orden de las columnas y los saltos unitarios, porque sin detenerse la competidora alcanzaría $H$ antes de $t_0$. Al encontrarse ambas pueden continuar por la misma cola del plano. La marca del encuentro se usa a lo sumo una vez en cada cadena. Para $h=1$ la competidora ya visitó todas las columnas hasta la de encuentro y las restantes se visitarán en la cola. Para $h=2$ es una cadena de la semilla. Por tanto la diferencia entre el número de marcas recogidas por el plano y por la competidora hasta el encuentro, incluyéndolo, es al menos $q$.

Estimemos la probabilidad de esta condición usando sólo las primeras $H$ columnas entre $b$ y $t_0$. Dividimos ese intervalo en $L$ celdas de longitud uno. Registramos la columna $r$, la celda del encuentro y las celdas de todos los saltos de las dos cadenas hasta entonces. Se incluyen los saltos de la competidora desde $0$ si los hay. Hay a lo sumo $C_H L^{2H+2}$ registros, pues cada cadena efectúa a lo sumo $H$ saltos y se permiten repeticiones de celda.

Fijado un registro, tomamos como excepcionales la celda inicial, la del encuentro y todas las que contengan algún salto registrado. En estas $\le 2H+2$ celdas mayoramos la diferencia por la cuenta de todas las marcas de las primeras $H$ columnas. En una celda restante anterior al encuentro, las posiciones $s<f$ de la competidora y del plano son fijas por el registro. Con $N_j$ la cuenta de la celda en la columna $j$ y $N_0=0$, la diferencia es a lo sumo $N_f-N_s$ y es obligatorio $N_{s+1}=0$, pues de otro modo habría un salto de la competidora. Se ignoran las celdas posteriores al encuentro.

Si $s\ge1$ y $f>s+1$,
$$
 \mathbb E\!\left[\rho_h^{N_f-N_s}{\bf1}_{\{N_{s+1}=0\}}\right]
          =\exp\{\rho_h+\rho_h^{-1}-3\}\le1
$$
por la elección de las dos raíces. Si $s=0$, sólo posible para $h=1$, el exponente es $\rho_1-2=0$ para $f>1$. Si $f=s+1$ la exigencia de cero elimina el factor creciente y se mantiene la cota. En cada celda excepcional el momento exponencial de la cuenta superior es $\exp(H(\rho_h-1))$. Por independencia en celdas **del registro determinista**, la desigualdad exponencial de Markov y la unión sobre los registros, la condición del encuentro obliga a un evento de probabilidad
$$
                           \le C_H L^{2H+2}\rho_h^{-q}.          \tag{6}
$$
El evento así construido es anterior a $t_0$. Es independiente de la unión de las condiciones (5) con $l=h$ en el período siguiente. No se está condicionando en que una cadena dada sea óptima ni en el evento simultáneo de §3. Se multiplican las dos probabilidades y se añaden los fallos ya acotados. Esto demuestra (1) y por §1 también (2).
