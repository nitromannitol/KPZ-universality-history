# Energía de los cortes y aproximación por las filas exteriores

**13 de diciembre de 2026.** Para una altura desde un origen fijo sustituimos una fracción inicial de las filas por el costo parabólico hasta un único corte. En el resto sólo usamos los relojes de un tubo fijo en la escala de la caja. Demostramos una probabilidad exponencial de que el error afecte a una fracción positiva de direcciones separadas, además de un fallo de orden arbitrario. Los dos costos tienen papeles distintos.

## 1. El funcional exterior

Conservamos los parámetros de [177, §1], incluyendo $\mathcal J$ de cardinal $J$, origen común determinista y $r=1$ para la primera fila. Sea $X_k$ la variable de visitas de [170, (1)]. Abreviamos $\theta=\ell_k$, $b_\theta\in\partial^+g(\theta)$, $c_\theta=g(\theta)-\theta b_\theta$. En las coordenadas de $k$ una punta a nivel $r$ y posición $e$ tiene tiempo $r\theta+w_k e$ desde el origen. El valor de un tramo de $h$ filas y duración $V$ se centra restando
$$
                    h c_\theta+b_\theta V
$$
y se divide por $s_k$. Se denomina valor normalizado del tramo, con aditividad exacta en las concatenaciones.

Para $0<\delta<1/16$ fijo elegimos $p$ como la mayor potencia de dos $\le\delta K$ y ponemos $\tau=p/k$. Sea $R\ge1$ fijo. Para cada $z$ con $|z|\le R\sqrt\tau$ consideremos desde $(p,z)$ hasta $(k,0)$ las visitas completas en $(p,k]$ que usan únicamente marcas con
$$
                          |t-r\theta|\le R w_k,
                                                                    \tag{1}
$$
donde $t$ es el tiempo desde el origen y $r$ la fila. Sea $V_k^R(z)$ su máximo normalizado con valor $-\infty$ en inviabilidad. Pongamos
$$
          A_k=\sup_{|z|\le R\sqrt\tau}
                            \left(-z^2/\tau+V_k^R(z)\right).        \tag{2}
$$
Se le asigna cero a $A_k$ si falta toda cadena admisible. Es medible en las restricciones (1) con $p<r\le k$. En efecto hay una lista finita de cadenas y para cada una los $z$ que la admiten forman un intervalo cerrado posiblemente vacío, con extremos determinados por la primera marca y el intervalo de búsqueda. El valor normalizado menos $z^2/\tau$ es continuo en ese intervalo.

**Proposición.** Para todo $A>0$ y $0<\xi<1$ existen $\delta,R$ como arriba y $c>0$ según los parámetros fijos, con
$$
    \Pr\big\{ \#\{k\in\mathcal J:|X_k-A_k|>\xi\}>\xi J\big\}
                    \le 2e^{-cJ}+O_A(n^{-A}).                    \tag{3}
$$
Se puede incluir en el desacierto del índice la inviabilidad de cualquiera de las dos variables. Los datos geométricos de la proposición se fijan antes de ver los relojes. Los $A_k$ de cualquier sublista separada por al menos $C R\delta^{-1}K^{2/3}$ son independientes. En efecto la distancia de centros en (1) para una fila común es $\ge p\ell |k-k'|/(4K)$ y $p>\delta K/2$, suficiente para la disjunción con una constante absoluta $C$ grande.

## 2. Cortes y centros

Sea $q$ la mayor potencia de dos $\le K\Lambda^{-6}$, de modo que $q\ge K^{1/2}$, $q<p$ para $n$ grande. Usamos los cortes
$$
       0=r_0<r_1=q<r_2=2q<\cdots<r_{l-1}=M<r_l=k .
$$
Llamamos $h_i=r_i-r_{i-1}$, $t_i=h_i/k$. Las bandas con $i\ge2$ son las de [177], con etiquetas $d_i\asymp t_i$ uniformemente. Para cualquier sucesión de posiciones $e_0=0,e_1,\ldots,e_l=0$ sea
$$
              E=\sum_{i=1}^l (e_i-e_{i-1})^2/t_i .
$$
Con una constante absoluta $C_H$ se tiene
$$
      |e_j|^2\le (r_j/k) E,\qquad
          \sum_{i=1}^l(e_i^2+e_{i-1}^2)/t_i\le C_H E .            \tag{4}
$$
También se cumple en cualquier prefijo de la lista con su propia energía y sin condición en su punto final. La primera cota es Cauchy–Schwarz. Para la segunda escribimos $a_j=(e_j-e_{j-1})/\sqrt{t_j}$. En $e_i/\sqrt{t_i}$ el coeficiente de $a_j$ para $j\le i$ es $\sqrt{t_j/t_i}\le 2\cdot 2^{-(i-j)/2}$ por duplicación de las alturas salvo las dos primeras iguales y el paso final de razón al menos dos. Lo mismo vale en $e_{i-1}/\sqrt{t_i}$ omitiendo $j=i$. Sumando las normas euclídeas de las traslaciones de $(|a_j|)_j$ multiplicadas por esos coeficientes mayorantes resulta (4).

Aplicaremos [177] para dos valores fijos de la precisión $\varepsilon$ de [176]. Detallamos las consecuencias deterministas para cada valor y abreviamos $P_i=P_{k,d_i}$, $W_k=W_k(1)$ en esa aplicación. En el acierto de [177, (2)] y para $i\ge2$ se aplica [176, §4] con
$$
       x=e_{i-1}t_i^{-2/3},\qquad y=e_i t_i^{-2/3},\qquad
                    s_{h_i}(\theta)/s_k=t_i^{1/3}.
$$
En particular, si $|x|,|y|\le\sqrt U$, donde $U$ es el nivel superior de esa aplicación, toda cadena con marcas dentro del tubo de nivel $U$ satisface
$$
        Z_i\le -\frac{(e_i-e_{i-1})^2}{t_i}
              +2\varepsilon\left(t_i^{1/3}P_i+
                                      \frac{e_{i-1}^2+e_i^2}{t_i}\right),
                                                                    \tag{5}
$$
donde $Z_i$ es su valor normalizado en las unidades de §1. Hay además una cadena que da la cota inferior con signo menos delante del error.

Se obtiene un dato adicional sobre **todo óptimo** de la banda entre esas puntas cuyas marcas estén en el tubo superior. Con el $u\le2(P_i+x^2+y^2)$ de [176, §4], si tuviera una marca fuera del tubo de ese nivel, en el primer nivel mayor $v$ que cubre la cadena se aplicaría [176, (2)], dando a lo sumo $-(y-x)^2-v$ en las unidades locales. Esto contradice [176, (1)] **en el nivel $u$**, que permite un valor $\ge -(y-x)^2-\varepsilon u$. Por ende todas sus marcas tienen
$$
        \frac{|t-r\theta|^2}{w_k^2}
                    \le 2 H_0^2(t_i^{4/3}P_i+e_{i-1}^2+e_i^2).
                                                                    \tag{6}
$$

## 3. Controles auxiliares de probabilidad alta

Por [168, (4)], para cualquier óptimo que realiza $X_k$, en cada corte después de $r\ge q$ filas su posición en las unidades de §1 está acotada en módulo por
$$
                         C_A\Lambda^{1/3}(r/k)^{2/3}.
                                                                    \tag{7}
$$
En efecto se usa el prefijo con déficit cero y $q\gg\Lambda$. Lo mismo vale con constante ampliada para cualquier marca en una fila $r>q$ por los dos cortes adyacentes.
Como $r_i\le 2h_i$ para $i\ge2$, eligiendo el parámetro $B_1$ de [177] suficientemente grande después de la constante de (7), para cada una de las dos precisiones, se verifican los requisitos de (5) y (6) en todos esos tramos. La optimalidad en la banda se hereda por sustitución. Las cotas de [168] incluyen viabilidad en la raíz.

Para el primer tramo de altura $q$ se tiene directamente, para todo $|e_1|\le C_A\Lambda^{1/3}t_1^{2/3}$, con constante de (7) ampliada si hace falta,
$$
              \left|Z_1^{\max}+\frac{e_1^2}{t_1}\right|
                         \le C'_A t_1^{1/3}\Lambda^{2/3}=o(1).     \tag{8}
$$
Se usa [167, (1)] con la tangente de $\theta$, como en [177, §3]. En unidades locales la posición de llegada tiene módulo $\le C_A\Lambda^{1/3}$, la pendiente efectiva es $\theta(1+O_A(\Lambda^{1/3}q^{-1/3}))$ y el costo de sustituir la pérdida de tangente por el cuadrado es $o(1)$ en esas unidades. Se multiplica luego por $t_1^{1/3}$.

Los eventos auxiliares de esta sección y los de [177, (2)] para las dos precisiones tienen fallo agregado $O_A(n^{-A})$. Las hipótesis de acierto no requieren condicionamiento al elegir los cortes.

## 4. Primera precisión y elección del tubo

Fijemos $\varepsilon_0$ con $2 C_H\varepsilon_0\le1/2$, $0<\varepsilon_0<1$. Ponemos superíndice $(0)$ en sus variables de [177]. Por (5), (8) y (4) en un óptimo de $X_k$ con energía $E$ se obtiene
$$
           X_k\le -E/2+C\varepsilon_0 W_k^{(0)}(1)+o(1).
$$
Para una cota inferior se toman todas las posiciones iguales a cero, usando (8) y el signo inferior que acompaña a (5). Los tramos se concatenan aun en puntas elegidas con los relojes por la ausencia de marcas simultáneas entre filas distintas. Así
$$
           X_k\ge-C\varepsilon_0 W_k^{(0)}(1)-o(1),\qquad
                    E\le C'(1+W_k^{(0)}(1)).
$$
Por (6), (4) y $t_i^{4/3}P_i\le C W_k^{(0)}(1)$, para todas las marcas de cualquier óptimo en filas posteriores a $q$ resulta
$$
           |t-r\theta|^2/w_k^2\le C''(1+W_k^{(0)}(1)).             \tag{9}
$$

Usamos (1) de [177] para esta precisión y $D=1,t=J$. Salvo probabilidad $\le e^{-c_0 J}$ tenemos $\sum_k W_k^{(0)}(1)\le C_0 J$. Por ello para todos los índices menos a lo sumo $\xi J/2$ se tiene $W_k^{(0)}(1)\le 2 C_0/\xi$. Fijamos $R$ suficientemente grande para que en esos índices $E\le R^2$ y el lado derecho de (9) sea $\le R^2$. Esta elección se hace antes de fijar $\delta$ y la segunda precisión.

## 5. Segunda precisión y sustitución de las filas iniciales

En los índices de §4 que cumplen los topes fijados, la posición $z$ en el corte $p$ de un óptimo de $X_k$ satisface $|z|\le R\sqrt\tau$ por (4). El sufijo usa sólo el tubo (1). Para los prefijos hasta $p$ necesitamos dos pruebas, una sobre ese óptimo y otra sobre las posiciones
$$
           e_i=z r_i/p \quad(r_i\le p),\qquad |z|\le R\sqrt\tau .
$$
En el primer caso la energía del prefijo es $\le R^2$ y en el segundo es $z^2/\tau\le R^2$. Para las posiciones de la recta se cumplen las condiciones sobre las puntas de (5) y (8) para $n$ suficientemente grande. En efecto,
$$
       |e_i|t_i^{-2/3}\le 2 R t_i^{1/3}/\sqrt\tau
                                             \le C R\delta^{-1/2}
$$
y la punta inicial de cada tramo tampoco supera ese módulo en las mismas unidades, mientras que $\Lambda^{1/3}\to\infty$. Para el prefijo óptimo las condiciones están verificadas por §3.

Tomemos una segunda precisión $\varepsilon_1>0$ con $2C_H\varepsilon_1 R^2\le\xi/4$, $\varepsilon_1<1$. Elegimos el nivel superior según [177, (2)] y §3. Por (4), (5) y (8), el prefijo óptimo tiene valor normalizado a lo sumo
$$
      -z^2/\tau+\xi/4+C\varepsilon_1 W_k^{(1)}(\delta)+o(1).
                                                                    \tag{10}
$$
Se usó que toda energía entre las puntas es al menos $z^2/\tau$ y que las etiquetas del prefijo están bajo $\delta$. Para todo $|z|\le R\sqrt\tau$, se puede concatenar sobre la recta un prefijo con valor al menos el término principal de (10) menos los mismos errores, usando el signo inferior.

Fijemos $b_*>0$ pequeño tal que $C\varepsilon_1 b_*\le\xi/4$ en (10). Finalmente elegimos $\delta$ tan pequeño que
$$
             C_1\delta^{1/3}(1+|\log\delta|)^{2/3}
                                             \le b_*\xi/4 ,
$$
con la constante de [177, (1)] para esta segunda aplicación. Usando $D=\delta$, $t=b_*\xi J/4$, salvo probabilidad $\le e^{-c_1 J}$ se tiene $W_k^{(1)}(\delta)\le b_*$ con a lo sumo $\xi J/2$ excepciones. El parámetro $q$ y los niveles se eligieron sin depender de $\delta$ y los requisitos $q<p$ y las condiciones de la recta se cumplen a partir de un umbral de $n$ que sí puede depender de ella.

Para todos los índices que pasan ambos topes, el óptimo de $X_k$ tiene un sufijo admisible en (2). Por (10) se obtiene $X_k\le A_k+\xi$. Recíprocamente para cada opción admisible en (2) el prefijo que se construyó sobre la recta permite concatenar ese sufijo con pérdida a lo sumo $\xi$ respecto del funcional de (2). Por tanto $X_k\ge A_k-\xi$. La suma de los dos fallos exponenciales y los fallos auxiliares da (3).
