# Control local sin logaritmo del horizonte

**13 de diciembre de 2026.** Para comparar las trayectorias al mover una punta conviene una cota transversal inicial independiente de la duración total. La obtenemos por contracción en una sucesión de cajas a distintas escalas. Usamos la forma de la parábola, la invariancia de [166] y [183, §2].

## 1. Abanico de trayectorias

Trabajamos con un mismo directed landscape en todas las escalas. Fijemos $B\ge2$. Para toda punta inicial $(x,s)$ con $|x|,|s|\le B$, toda duración $H\ge1$ y todo $y$ con $|y-x|\le B H$, consideramos las curvas entre $(x,s)$ y $(y,s+H)$. Hay una variable $U\ge1$ con
$$
                         \Pr\{U>u\}\le C e^{-c u^{3/2}}
$$
tal que, simultáneamente para todas esas puntas, todas las curvas de déficit finito $a$ satisfacen
$$
       \sup_{0\le v\le\min(B,H)}|\gamma(s+v)-x|
                                       \le C_B(U+\sqrt a).        \tag{1}
$$
Vale a la vez la afirmación mirando hacia atrás desde una punta final $(x,s)$ en la misma ventana, con la otra punta $(y,s-H)$ y la misma restricción de pendiente.

En particular para posiciones y tiempos centrales deterministas $x_0,s_0$, escala $d>0$ y pendiente de referencia $p$ determinista, si
$$
 \begin{split}
       |s-s_0|&\le B d,\qquad |x-x_0-p(s-s_0)|\le B d^{2/3},\\
       H&\ge d,\qquad |(y-x)/H-p|\le B d^{-1/3},
 \end{split}
$$
entonces, con una variable de la misma cola y uniformemente en esas puntas y curvas,
$$
      \sup_{0\le v\le\min(Bd,H)}
            |\gamma(s+v)-x-pv|
                          \le C_B(d^{2/3} U+\sqrt{a d}).           \tag{2}
$$

La variable de (2) puede cambiar con la escala y los parámetros de referencia. En la versión hacia atrás, $p$ sigue siendo el cambio de posición por unidad de tiempo en sentido creciente, así que se reemplaza $(y-x)/H$ por $(x-y)/H$ y se estima $|\gamma(s-v)-x+pv|$. Para ver (2) se aplica (1) al paisaje transformado con $r=d$ en [166, (1)], traslación temporal $s_0$, traslación espacial $x_0$ y parámetro de inclinación $pd$. Por [166, §4] tiene la misma ley. El déficit se divide por $d^{1/3}$, pues los términos afines se suman exactamente en toda partición y se cancelan al tomar el déficit. El mismo argumento da la versión hacia atrás a partir de la respectiva afirmación de (1).

## 2. Cajas diádicas

Sea $D_j=2^j$, $j\ge0$. Denotemos por $M_j$ la variable de [183, (2)] para el paisaje
$$
        \mathcal L_j(X,S;Y,T)=D_j^{-1/3}
                        \mathcal L(D_j^{2/3}X,D_j S;
                                   D_j^{2/3}Y,D_j T).
$$
Cada uno es un directed landscape por [166, §4]. Tomamos $U=\max(1,\sup_j M_j/(1+j))$. Una unión sobre $j$ da la cola enunciada.

Fijemos una curva de §1 y $D_j\le L\le 2D_j$ con $L\le H$. Trabajamos en el tramo de longitud $L$ desde la punta inicial. Su déficit es a lo sumo $a$ por [188, §2]. Sea $l(v)=x+v(y-x)/H$ y
$$
             A_L=\frac{|\gamma(s+L)-l(L)|}{L^{2/3}}.
$$
En el paisaje de escala $D_j$ el tramo tiene duración en $[1,2]$ y déficit $\le aD_j^{-1/3}$. Los módulos de las coordenadas de sus dos extremos son a lo sumo $C_B(1+D_j^{1/3}+A_L)$. Sea
$$
       Z=\frac{|\gamma(s+v)-x-(v/L)(\gamma(s+L)-x)|}{D_j^{2/3}},
                               \quad 0<v<L .
$$

Por la identidad [183, (3)] para ese tramo en las nuevas unidades, junto con [183, (2)], tenemos
$$
     Z^2\le C_B\left(aD_j^{-1/3}
              +M_j(1+j+\log(2+A_L+Z))^{2/3}\right).
$$
En efecto en el lado izquierdo de la identidad el coeficiente de $Z^2$ es al menos dos y en el derecho los aportes de duraciones pequeñas están acotados por la acotación de $u^{1/3}\log^{2/3}(4/u)$ en $(0,2]$. Para cualquier $\eta>0$ obtenemos
$$
            Z\le \eta A_L+
                       C_{B,\eta}\big(\sqrt a+(1+j)U\big).        \tag{3}
$$
Basta estimar el factor tras $M_j$ por $C(1+j+A_L+Z)$ y absorber los productos $M_j Z$ y $M_j A_L$ con una fracción de $Z^2$ y una fracción arbitrariamente pequeña de $A_L^2$, respectivamente, a costo de $C_{B,\eta} M_j^2$.

Sea ahora $n$ tal que $D_n\le H<2D_n$. Con $L=H$ y $v=D_n$ en (3) se tiene $A_H=0$ y
$$
               A_{D_n}\le C_B(\sqrt a+(1+n)U).
$$
Si $D_n=H$ esto es directo. Con $L=D_j$ y $v=D_{j-1}$ para $1\le j\le n$,
$$
      A_{D_{j-1}}\le (2^{-1/3}+2^{2/3}\eta)A_{D_j}
                        +C_{B,\eta}(\sqrt a+(1+j)U).
$$
El factor $2^{-1/3}$ viene de interpolar al punto medio y cambiar la unidad de posición. Tomando $\eta$ fijo con coeficiente total $\rho<1$ y sumando $\sum_{k\ge0}\rho^k(1+j+k)$ resulta
$$
                 A_{D_j}\le C_B(\sqrt a+(1+j)U).
$$

Para cubrir el tramo inicial de longitud $\min(B,H)$ se toma $L$ igual a la menor potencia de dos $\ge B$ si cabe en el horizonte, y en otro caso $L=H$. Se aplica (3) con $j$ acotado según $B$ y se suma la distancia a $x$ dada por la interpolación, controlada por la última desigualdad y la pendiente de $l$. Se obtiene (1). Para la versión hacia atrás, se trabaja con los tramos finales de longitud $L$ y posiciones $\gamma(s-v)$, aplicando la misma identidad de las parábolas a la terna de tiempos en orden creciente. Todos los controles de $M_j$ están disponibles en esa orientación. No se necesita independencia entre escalas ni una inversión aleatoria del paisaje.
