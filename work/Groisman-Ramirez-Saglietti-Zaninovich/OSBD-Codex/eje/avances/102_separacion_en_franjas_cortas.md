# Separación de dos cadenas sin marcas comunes en una franja corta

**13 de diciembre de 2026.** Para el uso de [101] basta la separación a una altura pequeña respecto de la duración por fila. Probamos una versión de la idea de [08, §3] acoplando los relojes directamente con movimientos brownianos. La operación de ordenar las filas ocupadas procede de [07, §2]. La prueba usa sólo repulsión de valores propios gaussianos, sin necesitar la ley de las brechas de los tableaux discretos.

## 1. Enunciado

Tomemos los parámetros de [100, §1], en particular
$$
  D=\sqrt\ell,\qquad H=\lfloor\ell^{1/100}\rfloor,\qquad
  W=\ell H^{2/3}\ell^{-1/400},\qquad B_0=D\ell^{1/4000},
             \qquad \Lambda=\log(2+\ell).
$$
Para cada grupo de $H$ filas consecutivas fijemos una partición determinista en $N=\lceil\Lambda\rceil$ partes equilibradas de alturas que difieren a lo sumo en uno. Salvo fallo de probabilidad $O_A(\ell^{-A})$ para todo $A>0$, valen simultáneamente las siguientes implicaciones, en una caja de $\ell^{3/2}\le m\le\ell^2$ filas y duración $T=m\ell$.

Si dos cadenas de déficit $\le B_0$ respecto del libre no comparten marcas dentro del grupo, entonces para cualesquiera elecciones compatibles de sus tiempos de corte deben diferir en al menos $W$ en alguna de las fronteras de la partición, contando las dos exteriores. Los cortes son entre filas y su tiempo puede ser una marca. No se impone ninguna regla de desempate.

## 2. Máximo doble en movimientos brownianos

En $d\ge2$ filas de movimientos brownianos estándar independientes consideramos trayectorias de entrada $x$ y salida $y$ con tiempos $x=u_0\le\cdots\le u_d=y$, recogiendo en la fila $k$ el incremento en $[u_{k-1},u_k]$. Sean $P_1(x,y)$ el máximo y $P_2(\mathbf x,\mathbf y)$ el máximo de la suma de dos trayectorias para $x_1\le x_2<y_1\le y_2$, con
$$
                       u_{1,k}\le u_{2,k-1}\quad(1\le k\le d).
$$
Así pasan por filas distintas mientras ambas están presentes, con la convención de contactos de duración cero. Invertimos el orden de las filas de [DOV, §2.1](https://arxiv.org/pdf/1812.00309#page=11). Permitimos saltar varias filas al mismo tiempo, incluso al entrar. Con esta convención se puede imponer entrada repetida. En lo que sigue emplearemos directamente las desigualdades entre los cortes.

Para $p=1,2$, tomando entradas y salidas ordenadas, si $\mathbf x\le\mathbf x'$ y $\mathbf y\le\mathbf y'$ coordenada a coordenada y todas las entradas preceden a todas las salidas, se tiene
$$
 P_p(\mathbf x,\mathbf y')+P_p(\mathbf x',\mathbf y)
       \le P_p(\mathbf x,\mathbf y)+P_p(\mathbf x',\mathbf y').   \tag{1}
$$
Se toman los mínimos y máximos coordenados de las tablas de cortes de las dos familias de la izquierda. Las desigualdades de recorrido y separación se mantienen y en cada fila la suma de las dos diferencias de valores del movimiento no cambia. Vale (1) tras restar cualquier pendiente común por la suma de las duraciones.
Escribamos $Z_1\ge Z_2$ para las dos primeras líneas de la transformación browniana desde un origen $a$, en función del tiempo de salida. Para entradas comunes y $a<y_1\le y_2$,
$$
  P_1(a,y)=Z_1(y),\qquad
  P_2((a,a),(y_1,y_2))
          =Z_1(y_1)+Z_1(y_2)-\min_{y_1\le z\le y_2}(Z_1-Z_2)(z).
                                                                    \tag{2}
$$
Justificamos la isometría de [DOV, Prop. 4.1] con estas convenciones, en particular para entradas repetidas. Traslademos el origen a cero y anclemos cada movimiento en cero. En dos líneas adyacentes $f$ superior y $g$ inferior, escribamos $h=g-f$ y $M(t)=\max_{[0,t]}h$. El operador de Pitman cambia las líneas a $f+M,g-M$. El máximo escalar local
$$
      F(x,y)=f(y)-g(x)+\max_{[x,y]}h
$$
queda invariante porque
$$
      \max_{[x,y]}(h-2M)=\max_{[x,y]}h-M(x)-M(y).
$$
Si $M(x)=M(y)$ basta sacar la constante. En otro caso el primer contacto con $M(x)$ desde $x$ da el máximo $-M(x)$ del lado izquierdo por continuidad y $h\le M$. El lado derecho toma el mismo valor.

Para dos trayectorias fijemos todos los cortes salvo los dos saltos entre esas líneas. Sean $x_1\le x_2$ sus tiempos de entrada en ellas e $y_1\le y_2$ los de salida. Si $y_1\le x_2$, se suman los máximos escalares. Si $x_2\le y_1$, por las dos condiciones de separación en esas líneas, los saltos deben ocurrir en $[x_1,x_2]$ y $[y_1,y_2]$ respectivamente. Durante $[x_2,y_1]$ se recogen ambas líneas. El máximo es
$$
          F(x_1,x_2)+(f+g)(y_1)-(f+g)(x_2)+F(y_1,y_2).
$$
Ambas fórmulas son invariantes, incluidas las igualdades. Las demás restricciones dependen sólo de los cortes fijados. Al optimizar en ellos se prueba la isometría para una operación y de ahí para el producto reducido que invierte el orden, el de [28, §1]. La ley de las líneas se obtiene por [Biane, Bougerol y O’Connell, Teo. 5.6](https://arxiv.org/pdf/math/0403171v2#page=25).

En las líneas ordenadas que nacen en cero el peso de una trayectoria desde el origen hasta $y$ es $Z_1(y)$ menos la suma de las brechas $Z_r-Z_{r+1}$ evaluadas en cada salto de $r+1$ a $r$, por telescopía incluso en saltos múltiples. La segunda trayectoria no puede pasar a la primera línea antes de $y_1$. La pérdida total es al menos la brecha mínima de (2). Se alcanza subiendo de inmediato a las líneas $1,2$ y dando el último salto en un minimizador. Para una sola trayectoria se alcanza $Z_1$ subiendo de inmediato. Es (2), también si $y_1=y_2$.

## 3. Oscilación en ventanas deterministas cortas

Sea $d\asymp H/N$, $v\asymp d\ell$, y tomemos ventanas de entrada $I=[a,a+4W]$ y salida $J=[a+v,a+v+4W]$. Escribamos
$$
         s_d=Dd^{1/3},\qquad w_d=s_d^2,\qquad \mu=\sqrt{d/v}.
$$
Para $p=1,2$ tenemos, simultáneamente en los extremos en esas ventanas, salvo fallo de potencia arbitraria,
$$
 \left|P_p(\mathbf x,\mathbf y)-P_p(\mathbf a,\mathbf a+\mathbf v)
           -\mu\sum_{i=1}^p(y_i-x_i-v)\right|\le K\sqrt W.     \tag{3}
$$
Las letras negritas constantes representan el vector de longitud $p$ con todas las coordenadas iguales. $K$ permite potencias de $\Lambda$ por constantes, fijando las comparabilidades. Se cumple $W/w_d\to0$ como potencia.

Basta controlar las líneas de (2) desde cada uno de tres orígenes fijos. En (1), la diferencia del valor centrado al mover todas las entradas desde $\mathbf a$ a $\mathbf x$ queda entre las dos diferencias con salidas constantes en el extremo izquierdo o en el derecho de $J$. Estas últimas se leen en sentido temporal inverso, invirtiendo las filas y usando movimientos de incrementos invertidos. La ley vuelve a ser la misma y se invierte el orden de las dos trayectorias. Después se mueve la salida con entrada común $\mathbf a$. Por (2) es suficiente, para cada uno de esos orígenes, que las oscilaciones de $Z_i(t)-\mu t$, $i=1,2$, sobre la correspondiente ventana de salidas sean $\le K\sqrt W$. En efecto la oscilación de la brecha controla los cambios del mínimo en (2).
Midamos los tiempos positivos desde el origen considerado. Todos los necesarios están a distancia $O(W)$ de $v$. En una malla unitaria ampliada por $2w_d$ a ambos lados, y agregando los tiempos a distancia $w_d$ de los de esa malla en la ventana, las dos líneas verifican
$$
             |Z_i(t)-2\sqrt{dt}|\le K s_d
$$
por la ley GUE de [28, §1] y [81, (1)] tomando $U=\Lambda^2$ y uniendo en un conjunto polinómico de instantes. Al restar $\mu t$, la parte determinista oscila en esa ampliación en $O(s_d)$ por Taylor. Éstas son estimaciones en puntos y no bastan por sí solas para (3).

Para $k=1,2$, pongamos $S_k=\sum_{i=1}^k Z_i$. En un intervalo fijo con extremos positivos, dada la frontera y las líneas inferiores, las primeras $k$ líneas son puentes brownianos independientes condicionados al orden y al piso como en [28, §1]. En la ley de puentes antes de condicionar, la suma es un puente de varianza por unidad $k$ independiente de las diferencias entre líneas. Dadas también estas diferencias en el intervalo, el orden entre ellas está decidido y el piso impone a la suma una condición creciente. Su valor en un tiempo interior domina estocásticamente al del puente sin condición en ese tiempo. En efecto al condicionar el puente de la suma por su valor en ese tiempo, se pueden usar los mismos dos puentes centrados para cualquier valor, y aumentar el valor eleva ambas medias interpoladas. Así el peso por la condición de piso es no decreciente. El argumento se aplica para datos con probabilidad condicional positiva y luego se integra.

Tomemos tiempos de malla $z<z'$ a distancia $u\le 4W+2$ en la ventana ampliada por una unidad. El puente en $[z,z'+w_d]$ da una cota inferior para $S_k(z')$ respecto de la interpolación de los extremos, con error $K\sqrt u$ salvo fallo de potencia arbitraria por cola normal. El de $[z-w_d,z']$ da de la misma manera una cota inferior en $z$. Al imponer además el evento de las cotas en los extremos, sin condicionar en él, se deduce
$$
       |S_k(z')-S_k(z)-k\mu u|
                       \le K(\sqrt u+u s_d/w_d)\le K'\sqrt W .
$$
La unión sobre los pares sigue siendo polinómica. Para los puntos entre tiempos de malla, $S_k$ es el máximo de $k$ trayectorias con origen y final comunes por (2). Acortar en a lo sumo una unidad puede hacerse restringiendo las trayectorias a ese tiempo, con los últimos saltos instantáneos. Prolongar se hace manteniendo las filas superiores distintas durante el tramo nuevo, retrasando hasta el nuevo final los saltos instantáneos finales que lo requieran. Para dos trayectorias la segunda no pasa tiempo en la última fila antes de la salida común. La variación se acota por $2d$ veces la mayor oscilación de un movimiento en una unidad, que cuesta $O(Kd)=o(\sqrt W)$ por reflexión y unión. Restando las dos sumas se demuestra la oscilación pedida para cada línea y con ello (3).
## 4. Dos cadenas en una pieza

En $d$ filas de Poisson y para $I,J$ deterministas como en §3, consideremos el evento de que existan dos cadenas disjuntas en marcas, con entradas en $I$ y salidas en $J$, cada una de déficit a lo sumo $B_0$ frente al libre en sus **propios** extremos. Su probabilidad es a lo sumo
$$
               K(W/w_d)^{3/2}.                                  \tag{4}
$$
Probamos el paso al máximo doble sin imponer que las cadenas fueran ya disjuntas en intervalos de ocupación.

Suprimamos las marcas recogidas en cualquiera de los cuatro tiempos extremos, perdiendo a lo sumo cuatro en total. En cada cadena completamos el recorrido por filas activas no decrecientes que pasan por la fila de cada marca recogida. Los cambios pueden hacerse entre marcas. Cuando ambas están activas sean $l\le r$ sus filas ordenadas. Las reemplazamos por las dos filas
$$
                       \min(l,d-1),\qquad \min(d,\max(r,l+1)).
$$
Son distintas, no decrecientes en el tiempo y contienen todas las filas originales presentes. La mayor pertenece al camino que entró primero y saldrá primero. Cuando aparece el segundo, el primero sólo puede subir. Cuando sale el primero, el que queda sólo puede subir al retomar la única fila activa original. En intervalos de coincidencia de filas, cada marca sólo necesita recogerse una vez por la disjunción inicial. Así se obtiene un par con las entradas y salidas ordenadas, con al menos el peso conjunto restante. Los cambios se pueden colocar en los huecos, respetando $u_{1,k}\le u_{2,k-1}$ porque mientras ambas recorren las filas la que sale primero está estrictamente arriba. Se admiten cortes de duración cero, incluidos los necesarios en las puntas.

Aplicamos [71, (1)] en la pieza, con movimientos independientes. En una trayectoria dada, la suma de cuentas en sus intervalos de fila menos la duración difiere del peso browniano en a lo sumo $K d$. Se permite el costo de los extremos por el acoplamiento simultáneo, y los extremos de la trayectoria se pueden elegir después de observar el ambiente. En el máximo escalar de cada par de tiempos vale la misma cota porque toda cadena admite cortes y toda partición permite recoger las marcas de sus intervalos. En la comparación doble sólo se precisa mayorar el peso de la pareja obtenida con el orden de filas. Si los puntos de entrada o salida de las ventanas exceden la caja, se pueden extender los relojes de forma independiente.
Por (3) aplicado en cada uno de los pares originales y al doble ordenado, y porque la suma de duraciones no cambia con el orden, el evento de dos cadenas exige
$$
     2 P_1(a,a+v)-P_2((a,a),(a+v,a+v))
         \le 2 B_0+4+K(d+\sqrt W)\le K'\sqrt W
$$
salvo fallo de potencia arbitraria. Se usó $\sqrt W/D\asymp\ell^{1/300-1/800}\gg\ell^{1/4000}$. El lado izquierdo es la brecha $Z_1-Z_2$ en la salida común por (2). En unidades $\sqrt v\,d^{-1/6}\asymp s_d$, la tolerancia es $O(K'\sqrt{W/w_d})=o(1)$. Con $U=\Lambda^2$ en [81, (1)], la pertenencia al intervalo de borde cuesta fallo despreciable y la brecha da (4). Los eventos de existencia en la caja discreta se pueden leer en las marcas de la pieza, comparando los órdenes de los extremos con una lista finita de tiempos.

## 5. Unión sobre las fronteras de la partición

En el acierto de las tangentes de [90, (2)], por la misma suma de [98, §2] hasta altura $d\asymp H/N$, en las piezas de la primera cadena se tiene
$$
                         |v_d-d\ell|\le K\ell d^{2/3}
$$
para cada duración $v_d$. En efecto $\ell^{-1/60}+\sqrt{B_0/(d D)}=o(d^{-1/3})$ en ese rango y la suma de errores es $o(1)$. La prueba no necesita que $d\ge H/2$ cuando se verifica directamente esa pequeñez.

Anotemos para cada tiempo de frontera de la primera cadena su celda de una malla de longitud $W$. Dada una celda, para la siguiente quedan a lo sumo $K\ell H^{2/3}/W=K\ell^{1/400}$ opciones. Si la separación del §1 no ocurre, los dos tiempos correspondientes quedan en la misma ampliación de la celda de longitud $4W$. En cada pieza se tienen dos cadenas disjuntas de déficit $\le B_0$ respecto de sus propios libres por reemplazo en las filas de la pieza, con los cortes efectivos. Las ventanas ampliadas de las dos fronteras de la pieza están en el dominio del §3 por la cota de duración.

Para una sucesión fija de celdas que verifica esas restricciones, los eventos del §4 son independientes por filas disjuntas. No se condiciona en la regularidad de las duraciones. La cota de (4) en cada pieza es $\le K\ell^{-3/800}$ ya que $W/w_d\asymp N^{2/3}\ell^{-1/400}$. Al sumar sobre posiciones de la franja y celda inicial se paga sólo un polinomio. La probabilidad de fallo en el acierto inicial queda acotada por ese polinomio por
$$
              (K\ell^{1/400}\ell^{-3/800})^N
                        =(K\ell^{-1/800})^N,
$$
menor que cualquier potencia de $\ell^{-1}$. Esto demuestra el enunciado.
