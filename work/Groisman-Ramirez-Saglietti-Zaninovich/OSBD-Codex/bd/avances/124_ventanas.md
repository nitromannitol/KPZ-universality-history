# 124 · Premios y excursiones en ventanas de cuatro coordenadas

15 de diciembre de 2026, versión 1. BD clásico bilateral de adhesión lateral con relojes de Poisson ordinarios unitarios independientes, en la recta. Se emplean 001 v2 §1, 002 v2 §4, 091 v1 §§1–4 y 109 v1 §2. Se desarrolla el método de bisección de 058 v1 §§3–4, con uniformidad en las cuatro coordenadas y en todas las pendientes interiores. Un extremo móvil puede ser un corte decidido después de ver las marcas. La prueba evita tratar como independientes las losas determinadas por ese corte.

## 1. Enunciado

Sea $q$ en un compacto interior con margen, $c=v'(q)$. Denotemos por $\xi=i-ct$ la posición transversal física y por $D$ su diámetro sobre una ruta, incluyendo las dos caras de cada salto. Escribimos $Z=Q+q(j-i)-(t-s)v(q)$ para el premio corregido de una ruta entre filas $i,j$ de $s$ a $t$, donde $Q$ cuenta las permanencias cobradas. Para sus máximos usamos $Z^*$, con $-\infty$ sin acceso. Se conserva la convención $(s,t]$.

En cualquier losa determinista de longitud $L$, damos un centro transversal determinista $b$ y fijamos $A\ge1$, $0<\delta<1$. Para cada real $1\le m\le c_0 L$ se tiene con probabilidad de fallo a lo sumo $C e^{-d m}$ todo lo siguiente.

* Todo camino en un subintervalo con al menos una de sus puntas en $|\xi-b|\le A L^{2/3}$ satisface
$$
       Z+k(m/L)^{1/3}D\le C L^{1/3}m^{2/3}.
 \tag{907}
$$
* Entre cualesquiera dos puntas de esa ventana, ambas dentro de ella y a distancia temporal $\ge\delta L$, hay acceso y rige
$$
          |Z^*|\le C L^{1/3}m^{2/3}.
 \tag{908}
$$
* Todas las geodésicas de esas parejas satisfacen
$$
          D\le C L^{2/3}m^{1/3}.
 \tag{909}
$$

Las constantes son positivas y uniformes en los datos deterministas para $A,\delta$ y compacto fijos. Se puede tomar $c_0$ pequeño. La última afirmación es inmediata de las dos anteriores. Las cotas incluyen el precio cero y las fechas extremas de la losa. Los supremos sobre consultas variables se miden por agotamiento de los conos y partición por las marcas en cada volumen, o usando cajas abiertas algo mayores con lecturas en un denso como en 119 §1.

## 2. El techo sobre todos los caminos

Podemos tomar $m$ entero, redondeando hacia abajo hasta factor dos. Dividimos la losa en $m$ bloques de duración $h=L/m$, con $h$ mayor que una constante fija, y el espacio transversal en celdas de ancho $h^{2/3}$. En cada bloque y para extremos en las celdas de índices $a,b'$ consideramos la variable
$$
     V(a,b')=\sup_\pi\{Z/h^{1/3}+kD/h^{2/3}\}
$$
con tiempos libres dentro del bloque y $\sup\varnothing=-\infty$. Por (656) y (795), al tomar $k>0$ pequeño y reservar otro tanto del descuento en diámetro para la separación de las celdas, existen $\lambda,d>0$ con
$$
            \mathbb E e^{\lambda V(a,b')}\le C e^{-d|b'-a|}.
 \tag{910}
$$
En efecto el diámetro es al menos $(|b'-a|-1)h^{2/3}$ y una celda se cubre con un número acotado de celdas de (656).

Cada camino usa un intervalo consecutivo de bloques. Su expresión de premio en estas unidades está acotada por la suma de los $V$ en esos bloques por aditividad de $Z$ y subaditividad del diámetro. Fijados los índices en cada corte y los dos bloques extremos, la esperanza de la exponencial de esa suma se acota por el producto de (910), por independencia de los bloques. Casi seguramente no hay marcas en las fechas de división deterministas. Se suman los índices desde la punta acotada, con $O_A(1+m^{2/3})$ opciones para ella y suma $\le C'$ por bloque para cada índice siguiente. El coste de los bloques inicial y final es a lo sumo $m^2$. Incluyendo las dos orientaciones se obtiene un techo $e^{C_1m}$ para el momento exponencial del supremo. Por Markov con nivel $C_2 m$ resulta (907).

## 3. Un momento exponencial uniforme del déficit

En esta sección las cajas tienen duración nominal $l\ge1$, fechas nominales $a,a+l$ y centro transversal $b$. Se permiten extremos de épocas $u,w$ en las bandas $|u-a|,|w-a-l|\le\epsilon l$ y posiciones $|\xi-b|\le A' l^{2/3}$ en ambas puntas. Fijamos $A'\ge1$ y $\epsilon>0$ pequeño, menor que $1/50$ y tal que
$$
                      \max |c|\,(1+2\epsilon)<1-2\epsilon
$$
en el compacto. En una caja definimos
$$
             D_l^-=\sup_{u,w,i,j}
                 \big((w-u)v(q)-q(j-i)-H^+_{u,w}(i,j)\big)^+ .
$$
El piso de la semilla sólo sirve para medir el déficit, incluso sin acceso. Tenemos para todo $p$ fijo
$$
   0\le D_l^-\le C l,\qquad
   \|D_l^-\|_p\le C_p l^{1/3},\qquad
   \mathbb P(\text{alguna inaccesibilidad en la caja})\le C e^{-d l}.
 \tag{911}
$$
Para el acceso se conecta cualquier par de filas posibles en el intervalo común $[a+\epsilon l,a+l-\epsilon l]$, con esperas antes y después. Hay $O_{A'}((1+l)^2)$ pares y su velocidad en ese intervalo es interior con margen en módulo para $l$ grande por la elección de $\epsilon$. Basta el alcance de 001 §1 y (10). La cota determinista resulta de $H^+\ge0$. Para el momento se integra (657) usando (795), hasta el nivel $C l^{\theta/8}$ en unidades de $l^{1/3}$. Más allá se usa (657) a escala $1/l$ con cualquier orden en el fallo y el techo determinista. Esto da (911) aumentando constantes en los tiempos acotados.

Probamos para algún $\lambda_0>0$ uniforme en las cajas
$$
                      \mathbb E e^{\lambda_0 D_l^-/l^{1/3}}\le 2.
 \tag{912}
$$
Partimos por la fecha fija $a+l/2$. Para cada par de puntas exigimos pasar en ella por la fila con coordenada transversal más próxima al promedio de las dos coordenadas extremas. En ambas mitades se tiene así diferencia transversal a lo sumo $A' l^{2/3}+1$. El premio corregido se suma exactamente. El conjunto de pares de puntas de cada enlace se cubre por una cantidad fija de cajas menores, que precisamos para controlar la independencia.

Para la mitad izquierda restringimos la llegada al corte fijo y cubrimos la banda inicial por intervalos centrados en $a+\rho l$, con $|\rho|\le\epsilon$ en una malla de paso a lo sumo $\epsilon/2$. Sus longitudes nominales son $(1/2-\rho)l$ y la tolerancia temporal $\epsilon(1/2-\rho)l$ basta. Para la derecha se cubre la banda final de igual manera, manteniendo el mismo corte. Cada duración nominal $l'$ satisface $0.48l\le l'\le0.52l$. Como $2(0.48)^{2/3}>1$, las dos coordenadas transversales de cada enlace caben en un intervalo de radio $A'(l')^{2/3}$ con margen proporcional a $l^{2/3}$ para $l$ grande. Una malla espacial de paso suficientemente pequeño por $l^{2/3}$ basta, ya que ambas están en radio $A'l^{2/3}+1$ del centro de la caja mayor. El número total de cajas hijas es acotado por una constante $N$.

Denotemos por $D_-,D_+$ los máximos de los déficits de las cajas de cada lado **restringidas al corte fijo**. Son independientes porque se usan sólo las marcas a cada lado del corte. Cada caja restringida tiene sus momentos acotados por los de la caja completa. Esto último es sólo una comparación marginal. Fuera del fallo de acceso en las hijas, de probabilidad $\le C e^{-d' l}$ por (911), se tiene $D_l^-\le D_-+D_+$. No se condiciona en ese éxito. Si (912) vale para las duraciones hijas, poniendo $\gamma=(0.52)^{1/3}<1$ y $Y=D_\pm/l^{1/3}$, tenemos $\mathbb E e^{\lambda_0Y/\gamma}\le 2N$ y $\|Y\|_{1/(1-\gamma)}\le C$ por (911). Luego
$$
                  \mathbb E e^{\lambda_0Y}
                \le 1+\lambda_0\mathbb E[Y e^{\lambda_0Y}]
                \le 1+C'\lambda_0 .
$$
La inducción da para la caja mayor la cota
$$
                 (1+C'\lambda_0)^2+C e^{-d'l+C\lambda_0 l^{2/3}} .
$$
Se toma un umbral fijo grande y luego $\lambda_0$ pequeño para que sea $\le2$ por encima del umbral y para (912) directa por debajo, usando $D_l^-\le Cl$. El descenso en longitudes hasta ese umbral es finito y prueba (912).

## 4. Afinar el tiempo antes de aumentar el parámetro

Sea $n$ la mayor potencia de dos que no supera $m$. Cubrimos las consultas de (908) con $O_{\epsilon,\delta}(n^2)$ cajas de fechas nominales $a,a+l$, con $\delta L/2\le l\le 2L$ y radio temporal **reducido** $\epsilon l/n$ en cada extremo. Basta una malla de paso $\epsilon\delta L/(4n)$ en la losa, incluyendo los bordes. Se elige $A'$ fijo para contener la ventana espacial de (908) en radio $A'l^{2/3}$.

En una de las cajas sea $h=l/n$. Tomamos $c_0$ tan pequeño que $h$ supere el umbral fijo de §3. Trabajamos a exponente $\lambda_0/h^{1/3}$ en todo un árbol de mitades nominales iguales. Para cada caja de duración nominal $r=2^j h$, manteniendo el radio temporal $\epsilon h$ y el radio espacial $A'r^{2/3}$, dividimos por el punto medio nominal y redondeamos la coordenada transversal promedio como antes. Ahora las hijas tienen **exactamente** duración nominal $r/2$ y se restringen a tocar la fecha central. La tolerancia temporal fija alcanza en todas las divisiones y la cobertura espacial cuesta a lo sumo $N'$ cajas de cada lado.

Sea $M_j$ el supremo de los momentos exponenciales del déficit a ese exponente, en las cajas de esa clase. Vale $M_0\le 2$ por (912). Los máximos sobre las hijas restringidas son independientes entre los dos lados. Para cada uno el momento se acota sumando las cotas marginales sobre las hijas completas. En el fallo de acceso de alguna de ellas se cobra directamente $Cr$ en el déficit del padre. Sale
$$
          M_j\le (N'M_{j-1})^2+C\exp(-d'r+C\lambda_0r/h^{1/3})
                                \le C_1 M_{j-1}^2 ,
 \tag{913}
$$
disminuyendo $\lambda_0$ si hace falta. Esto evita exigir éxito simultáneo en los accesos de las $n$ hojas, cuyo fallo por unión no bastaría. Al iterar resulta una cota $e^{C_2 n}$ en la raíz. A nivel $C_3 L^{1/3}m^{2/3}$ el término negativo en el exponente de Markov domina $c C_3 m$, por $n>m/2$ y $h\le2L/n$. Se elige $C_3$ grande y se paga la cobertura de $O(n^2)$ cajas. La falta de acceso en cualquiera de las cajas raíz tiene probabilidad $\le C n^2 e^{-cL}$ por (911), aceptable. Esto termina (908).

El argumento de (913) usa el refinamiento previo de las fechas. Iterar sin cambio la cobertura de §3 al mismo parámetro exponencial podría sumar longitudes nominales mayores que la del padre y perder un factor de potencia. Aquí el cambio de escala es exactamente diádico.

## 5. Forma de las colas

Por sustitución en (907)–(909), para $1\le z\le d_0L^{2/3}$ se tiene
$$
 \mathbb P\left\{\sup |Z^*|>C z L^{1/3}\right\}
                              \le C e^{-d z^{3/2}},
$$
con el supremo de (908) y módulo infinito en falta de acceso. Para $1\le u\le d_0 L^{1/3}$,
$$
 \mathbb P\left\{\sup_{\pi\ \mathrm{óptima}}D>C uL^{2/3}\right\}
                              \le C e^{-d u^3}.
 \tag{914}
$$
Fuera de estos rangos los excesos de premio en valor absoluto **con piso** mayores que un múltiplo suficientemente grande de $L$ y las excursiones mayores que ese orden se acotan por la cola factorial de las listas. Se usa espera hasta el borde de la losa y se suman las posibles filas finales para las consultas entre ventanas. El rango de múltiplos fijos intermedios tiene coste $C e^{-d'L}$ por las cotas anteriores al nivel extremo o por (907) conservando su penalización. Las estimaciones de (914) son para las parejas de dos ventanas, sin seleccionar geodésicas ni exigir que sus puntas sean independientes del ambiente.
