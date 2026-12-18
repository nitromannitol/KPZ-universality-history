# Separación de cuadrados de la hoja por bisección de las filas

**13 de diciembre de 2026.** Damos una prueba de la segunda afirmación de [36, §2] que sólo necesita las leyes de los valores. Como entradas usamos la convergencia de la hoja browniana con momentos de [DOV, Teo. 1.3], la cota de una hoja a duración uno de [87, §6] y la cola de un punto de [DOV, Teo. 2.5]. La prueba de [87, §6] parte de las hojas a tiempos diádicos y es independiente de los argumentos de la comparación de leyes.

## 1. Una caja con entrada y salida alineadas

Sea $m$ potencia de dos. En $m$ movimientos brownianos estándar independientes, consideremos el máximo de la suma de incrementos desde tiempo físico cero hasta tiempo físico $m$, con un intervalo por fila y tiempos de corte $0=u_0\le\cdots\le u_m=m$. Para todo $D\ge1$ fijo,
$$
 \limsup_{m\to\infty}
 \Pr\left\{\exists\text{ óptimo con }
              \max_{0\le i\le m}|u_i-i|>D m^{2/3}\right\}
                                   \le C e^{-cD^3}.               \tag{1}
$$
Las constantes son numéricas. Se permiten intervalos de duración cero. En cada fila el máximo desvío a lo largo del intervalo, respecto del índice inicial o final de esa fila, agrega a lo sumo uno al máximo de los desvíos en sus extremos.

En una banda de $d$ filas sean $L_d^B(u,v)$ el máximo y $R_d(u,v)=L_d^B(u,v)-2\sqrt{d(v-u)}$. Las notaciones no indican el índice inicial de fila. Para dos intervalos deterministas de longitud $\le d^{2/3}$ con todas sus duraciones en $[d/8,5d]$ y $d$ suficientemente grande, se tiene
$$
       \Pr\{\sup_{u,v}|R_d(u,v)|>z d^{1/3}\}\le C e^{-c z^{3/2}},
                                  \qquad z\ge1.                  \tag{2}
$$
En efecto, sea $\lambda$ la duración entre los centros dividida por $d$. Trasladando el origen y usando [28, (1)], en las unidades $2\lambda d^{2/3},\sqrt\lambda d^{1/3}$ se está en un compacto fijo. El error al reemplazar el centro tangente por $2\sqrt{d(v-u)}$ es acotado en estas unidades, uniformemente por Taylor. En ese compacto [DOV, Teo. 1.3] da una cola $\le C e^{-c z^{3/2}}$ para la diferencia uniforme con la hoja. Para ésta vale la misma cota por [87, §6] a duración uno. Esto prueba (2).

Usaremos además que, con probabilidad tendiente a uno, en todas las bandas diádicas de $d\ge\sqrt m$ filas,
$$
        \sup_{\substack{0\le u\le v\le m\\v-u\le5d}}
                           |R_d(u,v)|=o(d),                       \tag{3}
$$
con un resto simultáneo determinista. En puntas enteras a distancia $V\le 5d+2$ usamos el escalamiento $\sqrt V L_d^B(0,1)$ y [DOV, Teo. 2.5] a nivel $\log^2 m$, con unión polinómica. El error se acota por $C d^{1/3}\log^2 m$. A puntas reales se prolonga hacia afuera para mayorar y desde el interior para minorar, con las filas primera y última. El máximo de las oscilaciones de una fila en intervalos de longitud dos es $O(\log m)$ uniformemente en esta ventana con probabilidad tendiente a uno por reflexión. Si no cabe un intervalo interior de puntas enteras se puede emplear una sola fila. Cambiar la duración en dos cuesta $O(\sqrt d)$ en el centro. Se sigue (3), también si $V=0$.

## 2. Ensayo simultáneo para las duraciones comparables

En el nivel $k\ge0$ tomemos los $2^k$ bloques consecutivos de $d=m/2^k$ filas, mientras $d\ge\sqrt m$. Sea $i$ el número de filas antes de un bloque. Para las dos puntas $u,v$ de la banda escribamos
$$
       p=\lfloor (u-i)/d^{2/3}\rfloor,\qquad
       q=\lfloor (v-i-d)/d^{2/3}\rfloor .
$$
Para $b\ge1$, fuera de una excepción de probabilidad $\le C e^{-c b^3}$ tenemos a la vez para todas las bandas citadas y $d/4\le v-u\le4d$
$$
 |R_d(u,v)|\le C d^{1/3}
       \left(b^3+k+\log(2+|p|)+\log(2+|q|)\right)^{2/3}.         \tag{4}
$$
Para cada $p,q$ que intervienen, los dos intervalos completos de las celdas cumplen las restricciones de (2) si $m$ es grande. Usamos (2) con el factor entre paréntesis a la potencia indicada y con constante suficientemente grande para que cada fallo cueste a lo sumo
$$
 C e^{-c b^3}4^{-k}(2+|p|)^{-2}(2+|q|)^{-2}.
$$
Sumamos en $p,q$ enteros, los $2^k$ bloques y el nivel. Esto prueba (4) sin elegir antes una trayectoria.

## 3. Interpolación de los cortes

Trabajamos en (3)–(4). Para cada trayectoria óptima fijemos $Z=\max_i|u_i-i|/m^{2/3}$, acotado a priori por $m^{1/3}$. En un bloque de altura $d$ del nivel $k$ que admita dos hijos de altura $d/2\ge\sqrt m$, sean $v_1,v_2$ sus duraciones hijas y $v=v_1+v_2$. Supongamos $v/d\in[1/2,2]$. La pérdida en la forma por la partición es
$$
  2\sqrt{dv}-2\sqrt{(d/2)v_1}-2\sqrt{(d/2)v_2}
                        \ge c (v_1-v/2)^2/d.                    \tag{5}
$$
Basta la concavidad estricta cuantitativa de la raíz en $[0,4]$ para las dos razones $2v_i/d$, pasando por continuidad a los extremos. La pérdida está acotada por la suma de los tres módulos de los residuos, pues la restricción de una trayectoria óptima al bloque y a sus dos hijos es óptima con las puntas heredadas.

Por (3) esto asegura $2v_i/d\in[1/4,4]$ para ambos hijos. Se puede ahora usar (4). En cada uno de los tres bloques los módulos de los índices de celda son a lo sumo $1+Z\,2^{2(k+1)/3}$. De (4) y (5) se obtiene
$$
  |v_1-v/2|\le C d^{2/3}
                   \big(b^3+k+\log(2+Z)\big)^{1/3}.             \tag{6}
$$
La condición sobre $v/d$ se conserva en todos los niveles para $m$ suficientemente grande según $b$. En efecto se parte de la razón uno y, hasta la primera salida, el cambio absoluto en la razón es a lo sumo dos veces (6) dividido por $d$. Usando $Z\le m^{1/3}$ y sumando en la rama se tiene una cota $C m^{-1/6}(b^3+C\log m)^{1/3}=o(1)$ para la variación total. Esto impide tal salida.

Al interpolar linealmente los cortes de un nivel, el cambio uniforme al pasar al siguiente es el mayor módulo de la diferencia en (6). En el último nivel la altura de cada bloque es menor que $2\sqrt m$, su duración a lo sumo $4\sqrt m$ y los cortes se mantienen entre sus extremos. La interpolación del nivel inicial era la identidad. Al sumar en los niveles y dividir por $m^{2/3}$ resulta
$$
 Z\le C\big(b+1+\log^{1/3}(2+Z)\big)+4m^{-1/6}.
$$
Se deduce $Z\le C' b$ para toda trayectoria óptima simultáneamente. Por (3)–(4) esto da (1), tomando $b=D/C'$ para $D\ge C'$ y aumentando la constante para los demás $D$.

## 4. Independencia aproximada de las restricciones

Para intervalos compactos $I_r=[a_r,b_r]$, $1\le r\le l$, separados por una distancia $H\ge1$ entre cualesquiera dos, la ley de las restricciones de la hoja de Airy a sus cuadrados y el producto de las leyes marginales admiten un acoplamiento con probabilidad de diferencia
$$
                           \le C l e^{-cH^3}.                    \tag{7}
$$
Lo demostramos primero en los movimientos de las $m$ filas, en las coordenadas $u_0=2m^{2/3}x$, $u_m=m+2m^{2/3}y$. A cada intervalo le asignamos en cada fila $i$ el tubo determinista
$$
             (i-1)+2m^{2/3}\big(I_r+[-H/4,H/4]\big).
$$
Son disjuntos por fila. En las dos puntas alineadas $x=y=a_r$ y $x=y=b_r$, el óptimo queda dentro del tubo con fallo de probabilidad en límite superior $\le C e^{-cH^3}$, por (1) trasladado y el margen para el desplazamiento unitario. Se usa, por ejemplo, $D=H/4$ para $H\ge4$, y la cota trivial para los $H$ acotados.

En cada par de puntas se puede elegir el óptimo mayor para el orden coordenado de los cortes. En efecto, tomar mínimos y máximos entre dos listas de cortes preserva la suma de pesos y la admisibilidad para las correspondientes puntas mínimas y máximas. Para puntas iguales se obtiene el mayor óptimo por compacidad y máximo coordenado entre los que alcanzan el mayor valor de cada corte. Para puntas ordenadas el máximo coordenado de óptimos también es óptimo para el par superior y por ello los mayores óptimos quedan ordenados. En consecuencia se confina un óptimo para **todo** $x,y\in I_r$ cuando los dos mayores óptimos diagonales están confinados. Todas las puntas están en orden temporal para $m$ suficientemente grande según la lista fija.

Formemos para cada $r$ una copia de las filas con los mismos incrementos en su tubo y con incrementos nuevos independientes fuera. Las copias son independientes y de la ley original, por independencia de incrementos en intervalos disjuntos y entre filas. Cuando para un cuadrado hay contención de sus óptimos diagonales tanto en el original como en la copia, se obtiene igualdad de todos sus valores en los dos ambientes por comparación de los máximos restringidos. La unión de los fallos tiene la cota de (7) en límite superior.

En las unidades de [28, (1)] se obtiene la convergencia de los dos marginales en los espacios de funciones continuas de esos cuadrados por [DOV, Teo. 1.3]. Para el primero se usa un único compacto que los contiene a todos, para el segundo la independencia. Por tensión conjunta tomamos un límite sobre una subsucesión. La igualdad es cerrada y por ello su probabilidad en el límite es al menos el límite superior a lo largo de esa subsucesión. Se prueba (7). Aplicándola a $H=\epsilon^{-2}$ se obtiene precisamente la segunda afirmación de [36, §2], sin requerir convergencia de trayectorias.
