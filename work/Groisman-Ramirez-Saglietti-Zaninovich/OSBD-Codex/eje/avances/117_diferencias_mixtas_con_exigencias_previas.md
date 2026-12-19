# Diferencias mixtas manteniendo las visitas previas

**13 de diciembre de 2026.** Punto de partida para estimar el error con signo más allá de $5/6$ relativo. La interacción de dos filas se calcula con otras exigencias presentes. Esto permite tratar los dos signos y respeta el contraejemplo de seis filas del primer problema. La segunda parte usa [01, (1)] con las precisiones de la auditoría del ahorro, además de [08, §§2–3], [112] y [06, (3)] para las visitas completas.

## 1. Una identidad que admite las dos orientaciones

En una palabra de filas sea $L_J$ la longitud máxima de una cadena débilmente creciente que visita todas las filas de $J$. Trabajamos en viabilidad de todas las filas. Sea $L=L_\varnothing$, $D_J=L-L_J$ y $c_i=D_{\{i\}}$. Para tres conjuntos disjuntos de filas $I,J,S$ escribamos
$$
 \begin{split}
 \delta(I,J\mid S)
    &=L_S+L_{S\cup I\cup J}-L_{S\cup I}-L_{S\cup J}\\
    &=D_{S\cup I}+D_{S\cup J}-D_S-D_{S\cup I\cup J}.
 \end{split}                                                       \tag{1}
$$
Usamos también índices sueltos en lugar de conjuntos unitarios. Si $I$ y $J$ se enumeran como $i_1,\ldots,i_p$ y $j_1,\ldots,j_q$, sea $I_a$ el conjunto de las primeras $a$ filas en la primera lista y $J_b$ su análogo. Entonces
$$
           \delta(I,J\mid S)=\sum_{a=1}^p\sum_{b=1}^q
     \delta(i_a,j_b\mid S\cup I_{a-1}\cup J_{b-1}).               \tag{2}
$$
Basta la doble telescopía. Al exigir sucesivamente las filas de un conjunto $U$, también se obtiene
$$
 \left|D_U-\sum_{i\in U}c_i\right|
       \le\sum_{i<j,\ i,j\in U}\max_{S\subset U\setminus\{i,j\}}
                                |\delta(i,j\mid S)| .             \tag{3}
$$
En efecto se suma el defecto de añadir cada fila menos $c_i$ y se aplica (2) con esa fila y el conjunto de las anteriores. En (2)–(3) la presencia de $S$ puede ser esencial. No se sustituye el máximo por la interacción con $S$ vacío.

Supongamos que todas las filas de $I$ preceden a las de $J$. Si $\delta(I,J\mid S)>0$, cualquier óptimo para $S$ y cualquier óptimo para $S\cup I\cup J$ son disjuntos en marcas en las filas estrictamente intermedias. Si $\delta(I,J\mid S)<0$, esto vale para cualesquiera óptimos de $S\cup I$ y $S\cup J$. En efecto un encuentro permitiría intercambiar las dos colas desde él sin alterar la suma, realizando los dos requisitos del lado menor de la desigualdad. Las visitas de $S$ están garantizadas en ambas cadenas, incluso en la fila del encuentro. En el caso $I=\{i\}$, $J=\{j\}$, cada una de las dos filas es omitida por algún óptimo del lado mayor. Para el signo positivo, si el óptimo de $S$ visitara $i$ entonces $L_S=L_{S\cup I}$ y el signo sería imposible, y análogamente para $j$. Para el signo negativo, si el óptimo de $S\cup I$ visitara $j$, entonces $L_{S\cup I}=L_{S\cup I\cup J}$ y tampoco se tendría el signo estricto. Análogamente para el otro óptimo.

## 2. Acumulación en un intervalo corto o en una franja retirada

Fijemos $0<\tau<1/100$, $M\asymp\ell^{1+\tau}$, duración $M\lambda$ con $\lambda\asymp\ell$, y filas independientes de Poisson de tasa uno. Fijamos los extremos de la caja. Todas las filas consideradas para las interacciones pertenecen al intervalo central $J_0$ obtenido retirando una proporción fija $\zeta\in(0,1/2)$ de cada lado. Para definir las variables incluso en inviabilidad de la caja completa ponemos entonces **todos** los $D_J$ y $\delta$ iguales a cero y también los $c_i$ de (3). Fuera de este párrafo podemos usar el costo individual convencional con cero en fila vacía, porque la inviabilidad total es de probabilidad menor que cualquier potencia y los costos individuales admiten momentos polinómicos.

Sea $\tau<d<1/10$, $b=\ell^d$, $S$ arbitrario sin las dos filas ensayadas y $W_{ij}=\max_S|\delta(i,j\mid S)|$. Se puede tomar el máximo sobre toda la caja. Para $i\in J_0$ y $1\le l\le M$ se cumple para cada $\epsilon>0$
$$
  \sum_{\substack{j\in J_0\\0<|i-j|\le l}}\mathbb E W_{ij}
      \le C_\epsilon b^{12}\ell^{-1-5/6+\epsilon}
          \left[\ell^{-1/24}+
           \begin{cases}
             (l/\ell)^{2/3},&l\le\ell,\\
             l/\ell,&l>\ell .
           \end{cases}\right]                                    \tag{4}
$$

Por [06, (3)] con pérdida menor que $d-\tau$ se tiene $D_{\rm total}\le b$ salvo fallo de potencia arbitraria y por tanto $0\le D_S\le b$ para **todo** $S$. Las excepciones se pagan con el total de marcas, incluso al maximizar sobre $S$. Por §1 si $W_{ij}>0$ son evitables ambas filas con presupuesto $b$, y se dispone de dos cadenas de ese presupuesto disjuntas en las filas intermedias. Se tiene $W_{ij}\le b$ por monotonía de los $D_S$.

Para $|i-j|\le C\ell^{1/8}$ basta la primera cota de [01, (1)], con costo total $K b^{11}\ell^{-2+1/8}$. En los demás pares tomamos una subfranja determinista de altura $h\asymp\min(|i-j|,\ell)$ en la parte central entre $i,j$, con $\ell^{1/8}\le h\le\ell$, eligiendo $C$ grande. Toda restricción de las dos cadenas conserva déficit $\le b$ respecto de sus propios cortes. Por [08, (2)] la duración es comparable y por [08, §3] hay separación $\ge w_h/\Lambda^3$ en algún corte de su malla determinista. En efecto $b/s_h$ es menor que cualquier potencia negativa del logaritmo y $h$ crece como potencia. Los cortes tienen márgenes $\ge\ell$ y distancia mayor que $100\lceil\Lambda^{12}\rceil$ a las filas ensayadas, con $\Lambda$ de [01, §1]. Aplicamos [01, (1)] **a la caja entera** para cada uno de esos cortes, con las filas fijas y sin condicionamiento en el conjunto de exigencias. Con $s_h=\sqrt\ell h^{1/3}$ se paga por par
$$
                 C_\epsilon b^{12}\ell^{-2+\epsilon}/s_h .
$$
Se usó margen en $\epsilon$ para las constantes polilogarítmicas y se admiten las comparabilidades de $\lambda,\ell$. Al sumar, para $l\le\ell$ se obtiene el factor $C l^{2/3}/\sqrt\ell$ en lugar de $1/s_h$ y para $l>\ell$ basta $C l/\ell^{5/6}$. Como $-2+1/8=-1-5/6-1/24$, concluimos (4).

## 3. Reducción a grupos separados

Damos una elección concreta de potencias. Todas las partes enteras en tamaños de bloques se redondean con error acotado. Sean
$$
 \delta=10^{-6},\quad \alpha=20\delta,\quad
 \tau=24\delta,\quad d=50\delta,\quad
 a=1/500,\quad c=1/250,\quad
 R\asymp\ell^{1+\alpha},\quad l_0=\lfloor\ell^{1-a}\rfloor,\quad
 m=\lfloor\ell^{1-c}\rfloor.
$$
Sea $U\subset J_0$ un intervalo determinista de $R$ filas. Al dividirlo en mitades de tamaños lo más iguales posible hasta que la longitud sea $\le l_0$, consideremos los nodos internos $P$, con hijos $A_P,B_P$ de izquierda a derecha. Recortemos en $A_P$ sus últimas $4m$ filas y en $B_P$ sus primeras $4m$, formando $A'_P,B'_P$. Todos los recortes caben para $\ell$ grande. Con $q_R=R/\ell$,
$$
 \mathbb E\left| D_U-\sum_{i\in U}c_i+
           \sum_P\delta(A'_P,B'_P\mid\varnothing)\right|
                       \le C q_R\ell^{-5/6-2\delta}.              \tag{5}
$$
En efecto $D_P=D_{A_P}+D_{B_P}-\delta(A_P,B_P\mid\varnothing)$ en cada nodo, usando aquí $D_P$ para el conjunto de sus filas en la caja entera. En todas las hojas la suma de los errores de (3) se acota en media por (4) con $l=l_0$, pagando a lo sumo
$$
           C_\epsilon q_R\ell^{-5/6+\epsilon+12d}
                                   (\ell^{-1/24}+\ell^{-2a/3}).
$$
En cada nodo se usa (2) enumerando primero las filas retenidas en cada hijo. Así la diferencia con la interacción recortada está acotada por la suma de $W_{ij}$ para pares con al menos una fila retirada. Hay $O(R/l_0)$ nodos internos y por (4) con $l=R$ el costo de todas esas diferencias es a lo sumo
$$
             C_\epsilon q_R\ell^{-5/6+\epsilon+12d+a-c+\alpha}.
$$
Se obtiene (5) porque $12d+2\delta<\min(1/24,2a/3,c-a-\alpha)$.

La reducción con signo es la siguiente. Si uniformemente en estos grupos separados se demuestra
$$
             \left|\mathbb E\delta(A'_P,B'_P\mid\varnothing)\right|
                        \le C\ell^{-5/6-1/400},                  \tag{6}
$$
entonces
$$
        \left|\mathbb E D_U-\sum_{i\in U}\mathbb E c_i\right|
                     \le C' q_R\ell^{-5/6-2\delta}.              \tag{7}
$$
Se usa $1/400-a>2\delta$ y $R/l_0\lesssim q_R\ell^a$. Esta deducción sólo exige el módulo **fuera** de la esperanza en (6). La identidad (1) y la cota (4) no lo proporcionan por sí solas.
