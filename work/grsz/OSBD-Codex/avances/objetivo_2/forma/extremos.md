# Extensión de los cruces a dos tiempos elegidos por el camino

**Sin (CU).** Conservamos [cruces](cruces.md) con $c,K,q_0$ fijos y $s=2^k\to\infty$ por (RecordTubo). Escribimos $n=N(s)$, $s_j=2^{-j}s$. Adaptamos la extensión por mallas anidadas de [JRS, §6](https://arxiv.org/pdf/2611.33433). En OSBD se pueden unir todos los extremos a nivel de filas por accesibilidad con costo exponencialmente pequeño de fallo cuando se deja una duración suficiente. Para evitar un problema de acceso a duración corta, terminaremos la construcción en una malla aún de longitud al menos $s^{9/10}$ y agregaremos un intervalo adicional a cada lado.

## 1. Estimación para tiempos arbitrarios

Para cada $C,R,\epsilon>0$ fijos y $r=r_\pm$ se tiene
$$
 \lim_{s\to\infty}\ \sup_{a,z\in\mathbb R}
 \mathbb P\left\{\begin{array}{l}
   \exists\,[u,v]\subset [a,a+C n],\quad \exists\,\pi\text{ en }[u,v],\\
   |y(w)-z|\le R s\quad(u\le w\le v),\qquad Z_r(\pi)>\epsilon s
 \end{array}\right\}=0 .
 \tag{Subtramo}
$$
La afirmación vale simultáneamente para ambos extremos y por consiguiente para todas las pendientes del intervalo. Como en (Cruce), basta $a=z=0$ con un radio arbitrario. Reemplazamos $C$ por $\max(1,C)$.

Tomemos $h$ con $C n\le 2^h<2 C n$, y las mallas de tiempo de paso
$$
                l_j=2^{h-5j},\qquad J\le j\le j_* ,
$$
donde $J$ es un entero fijo a elegir y $j_*$ el mayor índice con $l_{j_*}\ge s^{9/10}$. Se tiene $j_*\to\infty$ por (LongitudTubo). Para $s$ grande,
$$
 2^{j_*}\le C_1 s^{21/50},\qquad
 s_j\ge C_1^{-1}s^{29/50},\qquad
 l_{j_*}<32s^{9/10}.
$$
Aquí la primera desigualdad usa $n\le\lceil s^3\rceil$. Por (RecordTubo), al tomar $J$ suficientemente grande según $C$,
$$
           l_j<2C\,2^{-5j}n\le 2^{-4j}n\le N(s_j).
 \tag{Antes}
$$

## 2. Conexiones simultáneas en la malla

Sea $\zeta=\min(c,1-c)/20$ y $d_j=\min(s_j,\zeta l_j)$. Para cada intervalo de malla $[t,t+l_j]$ dentro de $[-2^{h+1},3\cdot 2^h]$ y cada centro $b$ múltiplo entero de $d_j$ con $|b|\le(R+2)s$, pedimos lo siguiente para **todas** las filas iniciales y finales con $|y-b|\le 2d_j$. Hay una conexión con
$$
 \min\{Z_{r_-},Z_{r_+}\}\ge -C_2(j+1)s_j,
 \qquad
       |y(w)-b|\le C_2(j+1)s_j\quad(t\le w\le t+l_j).
 \tag{Conexion}
$$
Se pueden fijar $C_2,C_3<\infty$ independientemente de $J$ de modo que el fallo en alguna de estas pruebas tenga probabilidad a lo sumo $C_3 e^{-J}+o_s(1)$.

**Demostración.** El número de intervalos de la malla es $\le 5\cdot 2^{5j}$. El de centros es $\le C_4 2^{5j}$ porque $s/s_j=2^j$ y $s/l_j\le C_4 2^{5j}$ por $n\ge s$ para $s$ grande. Todas las listas de filas por consultar tendrán cardinalidad polinómica en $s$. Sea $M_j=\lceil A(j+1)\rceil$ con $A$ fijo tan grande en función de $q_0$ que
$$
 \sum_{j\ge J} 2^{10j}(1-q_0)^{M_j}\le C_5 e^{-J}.
$$
Fijemos $B$ grande, de modo que $\lambda_j=\lceil B(j+1)s_j\rceil$ cumpla
$$
                 (8M_j+7)s_j+2\le\zeta\lambda_j .
$$
Si $l_j\le 2\lambda_j$, el cociente del desplazamiento en filas por $l_j$ está entre $c-4\zeta$ y $c+4\zeta$. Por el cono de Poisson hay conexión salvo error $\le C'e^{-d l_j}$ por pareja. El premio es no negativo y por monotonía la variación transversal cuesta a lo sumo $O(l_j)$, lo que da (Conexion).

Si $l_j>2\lambda_j$ usamos la parte central $[t+\lambda_j,t+l_j-\lambda_j]$. Su duración es entera positiva y menor que $N(s_j)$. En ella colocamos $M_j$ tubos de radio $3s_j$, con centros transversales
$$
       \lfloor c(t+\lambda_j)+b+8m s_j\rfloor-c(t+\lambda_j),
                   \qquad 1\le m\le M_j.
$$
Las pruebas de cruce de la definición de $P_{s_j}$ son independientes, cada una con probabilidad $>q_0$ por (Antes) y traslación desde el tiempo inicial. Salvo fallo $\le (1-q_0)^{M_j}$ hay una trayectoria contenida en uno de esos tubos, de $Z_{r_0}\ge -Ks_j$. La diferencia transversal de sus extremos es a lo sumo $6s_j$, de modo que también $Z_{r_\pm}\ge -(K+6|r_+-r_-|)s_j$.

En ambos intervalos exteriores de longitud $\lambda_j$ se puede pedir la conexión con todas las filas posibles de los bordes de esos tubos, desde o hasta las filas consultadas. Los desplazamientos transversales en cada conexión son de módulo $\le\zeta\lambda_j$ por elección de $B$. El error por pareja es exponencial en $\lambda_j$, y la pérdida de premio centrado y la variación transversal son $O(\lambda_j)$. Se concatena para obtener (Conexion). Las excepciones de acceso son en total $o_s(1)$, pues $l_j\ge s^{9/10}$ y $\lambda_j\ge C_6 s^{29/50}$, y se trata de una unión polinómica sobre escalas, intervalos, centros y filas. Las otras excepciones se suman por la elección de $M_j$. No se requiere independencia entre pruebas de distintas mallas.

## 3. Llegar desde un tiempo real a un tiempo grueso

Trabajamos simultáneamente para todo punto $(i,u)$ con $0\le u\le C n$ y $y=i-cu$ en $[-Rs,Rs]$. Para ir hacia el futuro escogemos el primer tiempo múltiplo de $l_{j_*}$ que sea $\ge\lceil u\rceil+l_{j_*}$. Nos quedamos en la misma fila hasta $\lceil u\rceil$ y desde allí llegamos en ese tiempo de malla $t'$ a la fila $\lfloor ct'+y\rfloor$. Entre los dos tiempos enteros la duración queda en $[l_{j_*},2l_{j_*}]$ y el desplazamiento transversal es de módulo $\le2$. Para ir al pasado usamos $\lfloor u\rfloor$ y el último múltiplo que sea $\le\lfloor u\rfloor-l_{j_*}$ con la misma elección de fila en ese múltiplo. Es decir, la trayectoria previa se orienta hacia el punto dado y se queda en su fila desde $\lfloor u\rfloor$ hasta $u$. Pedimos todas las conexiones entre los correspondientes tiempos enteros. Hay sólo un número polinómico de cuádruplas enteras, con fallo total $o_s(1)$ por accesibilidad. Los tramos incluidos sin condición sobre las marcas tienen premio no negativo. La pérdida de $Z_{r_\pm}$ y la variación transversal son $O(l_{j_*})=o(s)$.

Alcanzada la malla $j_*$ avanzamos, o retrocedemos para la otra extensión, hasta el múltiplo más próximo en ese sentido de la malla $j_*-1$, admitiendo no hacer nada si ya es múltiplo. Repetimos hasta la malla $J$. Se usan a lo sumo $31$ intervalos de cada nivel $j>J$. En todos los puntos de malla se toma la fila $\lfloor ct'+y\rfloor$ con el **mismo** $y$ original de esa extensión. En cada nivel se escoge como $b$ un múltiplo de $d_j$ más cercano a $y$. Como $d_j$ tiende a infinito uniformemente, los dos extremos quedan en la zona del ensayo (Conexion). Los tiempos usados caben en $[-2^{h+1},3\cdot2^h]$ para $J$ grande. Por (Conexion), la pérdida de cada extensión en cualquiera de los dos apoyos cuesta a lo sumo
$$
          C_7 s\sum_{j>J}(j+1)2^{-j}+o(s).
$$
La desviación transversal respecto de $y$ tiene la misma cota aumentando $C_7$. Esta construcción no exige decidir primero los tiempos ni las filas de los extremos.

Para $J$ suficientemente grande el costo de cada lado es $\le\epsilon s/4$ y su desviación es $\le s$. Así la trayectoria del evento de (Subtramo) se extendería entre dos tiempos de la malla $J$, dentro del radio $(R+1)s$ y con $Z_r>\epsilon s/2$. Hay sólo $O(2^{10J})$ parejas de tiempos posibles. A $J$ fijo, la probabilidad de estos cruces tiende a cero por (Cruce) uniforme en las duraciones. Se agrega el costo de excepción $C_3 e^{-J}+o_s(1)$ y se hace crecer $J$. Esto prueba (Subtramo).

Para la medibilidad en (Subtramo), en el recinto acotado se ordenan las marcas en todas las filas que pueden intervenir. Fijados un subconjunto de marcas que basta cobrar, las que dentro de él sirven de salto y las filas inicial y final, los tiempos de inicio y fin deben satisfacer una lista finita de desigualdades afines estrictas o débiles. Las marcas adicionales sólo aumentan el premio. El tubo se verifica en los extremos y a ambos lados de cada salto, por linealidad entre ellos. La factibilidad se decide eliminando las dos variables por comparación de cotas inferiores y superiores. Esta observación también permite usar la prueba en la desigualdad de ocurrencia disjunta.

