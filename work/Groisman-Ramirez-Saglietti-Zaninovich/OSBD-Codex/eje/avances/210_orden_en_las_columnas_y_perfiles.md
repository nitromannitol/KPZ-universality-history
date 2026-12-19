# Orden al mover las columnas y condición sobre los perfiles

**14 de diciembre de 2026.** En la orientación de [209] los reinicios de semilla y plano admiten ambos una alineación de los saltos al variar la columna de origen. Damos una condición más general y un ejemplo de su límite a tamaño finito.

## 1. Perfiles compatibles

Consideremos a tiempos físicos comunes $u<v$ los reinicios de [59] para pares de índices $i\le j$. Para la caja $(i,j)$ escribimos $P_{i,j}(n)$ para la altura inicial en $n$, extendida por $-\infty$ fuera de $[i,j]$. Se tiene $P_{i,j}(i)=0$ y $P_{i,j}\le0$. Para $i\le p\le j$ sea el premio de la primera marca
$$
            A_{i,j}(p)=\max(P_{i,j}(p),P_{i,j}(p-1)).
$$
Tomamos una familia ordenada de pares, con $i_1\le i_2,j_1\le j_2$ al comparar dos de ellos en orden. Escribimos $A_1,A_2$ para los correspondientes premios. Pedimos para todos los índices de primera marca posibles $p_1>p_2$ con $A_1(p_1),A_2(p_2)$ finitos,
$$
                A_1(p_2)+A_2(p_1)\ \ge\ A_1(p_1)+A_2(p_2).       \tag{1}
$$
En el lado izquierdo los índices están dentro de los dos dominios por el orden de los pares. Se requiere por tanto también su viabilidad.

En particular (1) vale para un origen $i$ fijo y un solo perfil que se restringe a las ventanas $[i,j]$. Si se traslada un perfil $P_{i,j}(n)=P(n-i)$ y se lo restringe al intervalo, basta que
$$
           a(k)=\max(P(k),P(k-1)),\qquad k\ge0,\quad P(-1)=-\infty
$$
sea cóncava en los enteros, finita en un segmento inicial y $-\infty$ fuera. Los dos argumentos del lado izquierdo están entre los de la derecha y se conserva su suma. Por incrementos no crecientes resulta (1). Esto cubre la semilla, el plano, los perfiles $P(k)=-\alpha k$ para $\alpha\ge0$ y sus restricciones por un corte seguido de $-\infty$.

## 2. Orden en cajas finitas

Primero tomamos tiempos comunes sin marcas en los bordes y relojes sin coincidencias. Suponemos que en cada caja hay un óptimo no vacío. Elegimos los óptimos no vacíos con los cortes normales lexicográficamente mínimos de [207, §2]. Extendemos el vector de cada caja con valores $u$ a la izquierda de $i$ y $v$ a la derecha de $j$, en todo el rango común en que comparamos. En particular el valor en $j$ es $v$. Escribimos $V_1,V_2$ para los vectores. Entonces
$$
                   V_2(n)\le V_1(n)\qquad\text{en cada }n.        \tag{2}
$$

En efecto asignamos el mínimo de $V_1,V_2$ a la **segunda** caja y el máximo a la primera. Se conserva por fila la suma de las cantidades de marcas en los intervalos abiertos a izquierda y cerrados a derecha por el argumento de [207]. Antes de $p_-=\min(p_1,p_2)$ ambos permanecen en $u$. Entre $p_-$ inclusive y $p_+=\max(p_1,p_2)$ exclusive, hasta $j_1$ inclusive, el máximo conserva los cortes de la única que empezó a visitar y el mínimo sigue en $u$. Entre $p_+$ y $j_1$ ambas visitas se conservan, mirando para el mínimo el intervalo que termina antes y para el máximo el que comienza después. Pasado $j_1$ el máximo sigue en $v$ y el mínimo reproduce la segunda cadena, incluso si ésta recién comienza a visitar después de $j_1$. Así el máximo visita desde $p_-$ hasta $j_1$ y el mínimo desde $p_+$ hasta $j_2$. La suma de premios iniciales no disminuye por (1) si hay intercambio y se conserva en el otro caso. Por optimalidad no puede crecer y las dos cadenas nuevas son óptimas. Al normalizar el mínimo sólo pueden disminuir los cortes, de modo que por minimalidad para la segunda caja su vector es $V_2$. Se obtiene (2).

Para $u<q\le v$ definimos
$$
               N(q)=\min\{n: V(n)\ge q\}.
$$
Con $V$ limitado en la comparación a una lista finita que incluye ambas cajas, la columna ocupada $\pi(q)$ vale $N(q)$ o $N(q)-1$. De hecho las visitas hasta la columna anterior a $N(q)$ ya terminaron, salvo si estamos en la primera visitada, en cuyo caso el dato estaba allí o en la anterior. No se ha cobrado después de $N(q)$, pues si no es la última su postrera marca tiene tiempo al menos $q$. Se admiten las dos versiones en las marcas. En $u$ usamos el límite por la derecha. Por (2) tenemos
$$
                        \pi_1(q)\le\pi_2(q)+1 .                   \tag{3}
$$
En particular la tolerancia no crece con el número de columnas omitidas al inicio.

## 3. Saltos en las coordenadas físicas

Tomamos un marco determinista como en [207, §1] y las escalas de [209, §1]. Se varía una coordenada espacial $\xi$ en un intervalo determinista $I$. La columna móvil es $\lfloor Kb+W\xi\rfloor$ en el tiempo $Tb$ correspondiente, $b=s$ o $b=t$. Las demás coordenadas se fijan de antemano y se usa el mismo redondeo para la columna fija. Los tiempos físicos se dejan exactos. En los relojes ordinarios no hay marcas en los dos bordes casi seguramente. Elegimos un perfil por par de columnas cumpliendo (1). Se admite selección medible a la vista de los relojes, pero a un mismo par debe corresponder el mismo perfil en toda la familia.

Sea $F_K(\xi)$ la trayectoria de §2 según (3) de [209], interpolada sobre una partición determinista común de $[0,1]$ de paso $\le1/K$, con representación por las rectas de toda la familia si falta un óptimo no vacío en alguna caja. Se toma el mismo desempate en un mismo par. Denotamos por $\Gamma^+$ la versión continua por la derecha de las geodésicas de $L$ de [209], sobre $[0,1]$ por la parametrización afín. Con la distancia de [207] se tiene
$$
       \Pr\{d_J(\Gamma^+,F_K)>C R^{-3/8}\}
                          \le C R^{-3/8}\log^C(2+R).              \tag{4}
$$
Hay un acierto común para las familias de perfiles, con un cambio de parámetro por familia. El enunciado vale conjuntamente con [209, (2)] y con listas fijas de estas observaciones.

En efecto en presencia de óptimos no vacíos para todos los parámetros, $F_K$ es escalonada y continua por la derecha por el piso (en la compleción por las rectas nominales sería continua), y (3) da el orden de [207, (2)] con error $1/W$ al centrar, normalizar e interpolar. Se ha usado que la recta física central $K\theta_b$ es la misma para todas las consultas. La existencia se asegura por [184] en las coordenadas de [209], pues una cadena vacía óptima violaría la cota de omisiones. Usamos [206, §§1–2] para $L$, con la variante al mover el destino descrita en [207, §4]. Aplicamos [209, §3] a cada óptimo y conservamos un evento común en los datos. Así se verifican las hipótesis de [207, §3] con los mismos $d,r$ y $b_0=r+C E_R(0)$ de su §4, pues $1/W\le b_0$. El costo de la última celda se estima de igual forma por [196]. Resulta (4).

## 4. Una inversión a perfil fijo trasladado

Sin una hipótesis sobre los perfiles no se puede utilizar (3) en general. En $[0,10]$ tómense $i_1=0,i_2=1$, $j_1=j_2=4$ y $P(0)=P(3)=0$, con todo otro dato $-\infty$. No hay marcas en las columnas cero y uno. Hay dos en la columna dos en tiempos $5,6$, seis en la tres en tiempos $1,2,3,4,7,8$ y una en la cuatro en tiempo $9$. Basta el orden indicado con cada marca en un entorno disjunto pequeño y ninguna otra, suceso de probabilidad positiva.

Para $i_1$ es óptimo empezar en la tres y tomar sus seis marcas y la de la cuatro. La semilla en cero no puede alcanzar la cuatro. Para $i_2$ es óptimo empezar en la uno, saltar a la dos en $5$ y tomar todas las marcas desde ese momento. La alternativa que empieza en la cuatro sólo cobra una. En el tiempo $3.5$ las columnas son por tanto tres y uno respectivamente, contradiciendo (3) sin importar el desempate. Aquí $p_1=3,p_2=2$ y no es viable la asignación inversa. Este ejemplo descarta un orden determinista general. No prueba el fracaso de un límite $J_1$ para esos datos.
