# Pérdida al cambiar de destino

Trabajamos en el equilibrio ordinario, con el desempate inferior y los dos destinos $0,n$ a tiempo cero. Sean $X,Y$ las respectivas trayectorias y $(i,u)$ su separación según la convención del capítulo de la palabra. Escribimos sus posiciones en filas físicas, tomando la posterior en las marcas. La altura $h(t,z)=h_z(t)+rz-v(r)t$ y los premios $Z_r$ se usan centrados, sin dividir por la unidad de altura. Ponemos $F=h(0,0)$ y $P_t(z),Q_t(z)$ para los máximos de premio centrado desde la fila $z$ a tiempo $t$ hacia $0,n$ respectivamente. Usamos $-\infty$ sin acceso.

## El problema de frecuencia

El costo de pasar por la rama derecha para llegar al primer destino es
$$
                   D(t)=F-h(t,Y_t)-P_t(Y_t),
                        \qquad u\le t\le0 .
$$
Es no negativo, no decreciente y $D(0)=+\infty$. En efecto entre dos cortes se puede seguir $Y$ con incremento exacto de la altura. Para $D(t)$ finito sea $W(t)$ la continuación inferior desde $Y_t$ hasta el destino cero. En su dominio
$$
                        X\le W(t)\le Y .
$$
Para la primera desigualdad se ordenan por los orígenes en el corte $t$ los óptimos hacia un mismo destino y para la segunda por los destinos con el mismo origen. El segmento de un elegido inferior hasta su destino es a su vez el inferior con ese comienzo, pues se lo podría sustituir. Análogamente $W(t_1)\le W(t_2)$ en el dominio común si $t_1\le t_2$ y ambos existen.

Si $D(t')>D(t)$, $t'>t$, ningún óptimo desde $Y_t$ a cero puede estar en $Y$ desde $t'$ en adelante. De ocurrir un encuentro, se podría seguir $Y$ hasta el encuentro con el mismo valor, pues el segmento de $Y$ entre dos puntos suyos es óptimo. Se pagaría a lo sumo $D(t)$ pasando por $Y_{t'}$. Esto incluye ambos lados de marcas posteriores a $t'$ y la cara posterior en $t'$.

Usamos $N=\log_2 n$, $S_j=2^j$, $B_j=B_{S_j}(r)$, $R_j=B_j^2$ cuando $j$ es índice, y $T_n=t_r(\sqrt n)$. Para $0<a<b<1/(2\Theta)$ y $\eta>0$ fijos existen $\delta,\kappa>0$ tales que con probabilidad $1-O(n^{-\kappa})$ se tiene
$$
 \begin{gathered}
      u+2^{bN}<0,\qquad
      \#\{j\in[aN,bN]\cap\mathbb Z:\ D(u+S_j)<\delta B_j\}
                   \le\eta N .
 \end{gathered}
 \tag{Cambio-destino}
$$
Es una cota de frecuencia, localmente uniforme en el precio. El punto de referencia es aleatorio y la potencia en el error se obtiene después de considerar muchas escalas juntas.

## Volumen y escalas de preparación

Sea $\epsilon>0$ pequeño según $\eta,\theta,\Theta,a,b$, con $\epsilon<(1/(2\Theta)-b)/2$. Se precisará su elección antes de usar las constantes de los ensayos. Podemos exigir
$$
     n^{-\epsilon/2} T_n\le |u|\le n^\epsilon T_n,\qquad
                         |i-cu|\le n^{1+\epsilon}
 \tag{Volumen}
$$
excepto con probabilidad $O(n^{-\kappa_0})$ para algún $\kappa_0>0$. Son las estimaciones **ordinarias** de la prueba de (Zona). Con (Orígenes) se controla la separación antigua por $C n^{-2\theta\epsilon}$. La demasiado reciente exige orígenes coincidentes en una escala de radio $\le Cn^{1-\theta\epsilon}$ y se paga por confinamiento, al igual que el desplazamiento excesivo observado hasta antigüedad $2n^\epsilon T_n$, de radio $\le C n^{1+2\Theta\epsilon}$.

Por (Reloj), $d n^{1/(2\Theta)}\le T_n\le C n^{1/(2\theta)}$. Consideramos el rango
$$
          aN\le j\le J_*=\lfloor\log_2 T_n-\epsilon N\rfloor .
$$
Su tamaño es $O(N)$ y $J_*>bN$ para $n$ grande. En (Volumen), $u+4S_j<0$ en todo ese rango. El centro $(i,u_0)$ con $u_0=\lfloor u\rfloor$ queda entre una cantidad a lo sumo polinómica de centros enteros deterministas. Se hacen las pruebas que siguen para **todos** esos centros, con costo conjunto de fallo $O(n^{-2})$, admitiendo en cada uno a lo sumo $\epsilon N$ índices excepcionales. Para ello se usan (Fondo-caja), (Entorno) y los ensayos de un solo lado con presupuestos repartidos en un número fijo de grupos. Llamamos regulares a los índices restantes. Las afirmaciones sobre los caminos de la separación se aplican sólo como implicaciones en los éxitos.


## Premios al lado de la rama derecha

Fijemos un índice regular con $D_j=D(u+S_j)\le B_j$ y pongamos $S=S_j$, $B=B_j$, $R=R_j$. Una fracción $s$ se refiere aquí a la época $u_0+sS$. El error $0\le u-u_0<1$ deja los márgenes indicados para $n$ grande. Abreviamos la notación de los tiempos fraccionarios cuando no haya ambigüedad.

Desde la separación hasta la fracción $0.9$, $X,Y$ tienen déficit cero. Lo mismo ocurre con la cota de déficit $\le B$ si se sigue $Y$ hasta un tiempo $t$ entre la separación y la fracción $0.7$ y después $W(t)$ hasta $0.9$. En efecto el déficit total hasta el destino cero es $D(t)\le D_j$. Así por (Camino-caja) los caminos indicados quedan en un compacto transversal fijo en unidades $R$, tienen el módulo allí enunciado y premio efectivo en cada subtramo $\ge-C' B$ por (Entorno).

Para todo tiempo $t$ de fracción en $[0.4,0.65]$ y $|z-Y_t|\le R$,
$$
 \begin{aligned}
             h(t,z)+P_t(z)&\ge F-C B,\\
             h(t,z)+Q_t(z)&\ge h(0,n)-C B .
 \end{aligned}
 \tag{Precios-rama}
$$
En efecto conservamos desde $0.9$ la continuación de $W(t)$ o de $Y$. En las ventanas que contienen a $z,Y_t$ y ambas posiciones a $0.9$ imponemos acceso y cota $C'' B$ del módulo de todos los premios óptimos centrados entre $t$ y $0.9$. Este ensayo es posible en el lado futuro mediante (Cuatro) en la losa $[0.2,0.9]$ y ajuste del supremo, fijando $C''$ suficientemente grande. Cambiar el comienzo del tramo cuesta $O(B)$ incluyendo la diferencia de alturas en $t$ por (Entorno). Para el segundo renglón basta igualmente cualquier otro destino posterior cuyo elegido de equilibrio coincida con $Y$ hasta $0.9$, cambiando el valor y el premio posteriores por los correspondientes a ese destino.

En particular, para $P,Q$ todo óptimo desde esos $z$ queda hasta $0.9$ en un compacto mayor por (Camino-caja) con déficit $C B$. Se pueden truncar allí las listas $P_{0.9},Q_{0.9}$ a ese compacto conservando los ganadores. Para las trayectorias de equilibrio hacia los mismos $z$ también se puede truncar la entrada en $0.2$ en una ventana compacta por el control hacia atrás. Se conservan asimismo los segmentos de $Y$ entre $0.2$ y $0.9$ en ambas lecturas. Con centros transversales a distancia a lo sumo $R/2$ de $Y$ en las puntas de una losa contenida en $[0.4,0.65]$, (Entorno) da (Dos-cortes) en unidades de $B$. Aumentamos $C$ para incluir esta traslación, (Precios-rama) y el costo $C'$ de los premios efectivos. Se fijan todas estas constantes y ventanas antes de elegir la anchura de las franjas.


## Seleccionar una franja

Admitimos como rival $W$ a $X$ o a una continuación $W(t)$ de las anteriores, partiendo antes de $0.2$ y con un aumento estricto de $D$ respecto de $D(t)$ ya antes de $0.2$. Entonces $W<Y$ en $[0.2,0.9]$. La elección inferior de equilibrio hacia la fila de $Y$ en $0.9$ coincide con $Y$ hasta ese corte. Aplicando (Rival) con la entrada truncada de equilibrio de $0.2$ y la ventana de salidas en $0.9$, se puede exigir que en $[0.47,0.54]$ **cada** rival esté en algún instante a distancia al menos $dR$ de $Y$. En efecto el rival cumple el piso de premio en ese tramo. Se fija $d>0$ chico y se usa la historia hasta $0.2$, reanclando en ese corte.

Usamos la malla temporal **absoluta** de paso $\omega S$ y ventanas de prueba
$$
       [t_-,t_+]=[m\omega S,m\omega S+\zeta S]\subset u_0+S[0.4,0.65],
                        \qquad m\in\mathbb Z .
$$
Aquí $\omega$ es un paso de malla nuevo. Por (Camino-caja) se elige $\omega$ suficientemente pequeño según $d$ para que, con $0<\zeta<\omega$, la ventana de comienzo inmediatamente anterior a aquel instante quede en el intervalo indicado y se mantenga en ella una separación $>dR/2$. Esto es para el rival considerado. Usaremos como centros espaciales de las franjas múltiplos de $r_0R/20$ en la coordenada transversal absoluta $z-ct$ y como radio $r_0 R$. La lista por centro entero y escala es determinista, tomando en la región compacta anterior todos esos tiempos y centros espaciales que pueden ser necesarios, con una unidad de margen en unidades $R$.

Una vez fijado $\omega$, tomamos $20r_0<\min(1,d/4)$ suficientemente chico para exigir, para todos los tiempos de prueba, las siguientes propiedades.

- Los elegidos de equilibrio hasta filas a distancia $\le20r_0 R$ de $Y_{t_-}$ en $t_-$ coinciden con $Y$ hasta $0.3$.
- Los elegidos inferiores hacia el destino cero desde filas a distancia $\le20r_0R$ de $Y_{t_+}$ en $t_+$ coinciden desde $0.8$ con $W(t_+)$. Los elegidos hacia $n$ desde esas filas coinciden desde $0.8$ con $Y$.

Para la primera usamos (Estabilidad) hacia adelante entre $0.2$ y $0.9$, con la misma entrada truncada para las dos listas, en los cortes $t_-$ y $0.3$. La igualdad a $0.3$ da todo el prefijo por consistencia en la ley sin truncar. Para la segunda usamos (Estabilidad) en sentido inverso con referencia $Q_{0.9}$ y segunda lista $P_{0.9}$, y también con $Q_{0.9}$ en ambas, en los cortes $t_+$ y $0.8$. La posición de referencia la da $Y$ porque su segmento es el inferior desde su fila en $0.2$ hacia $n$. Las listas de futuro truncadas se condicionan conjuntamente en los relojes desde $0.9$. La coincidencia desde $0.8$ incluye los tramos futuros sin truncar por elección inferior. Si faltara alguna lista viable en un ensayo predeterminado se declara vacuo, pues en el uso efectivo hay acceso. El costo se controla por grupos separados según la orientación de lectura, con fracciones en compactos interiores. La cantidad de consultas por centro e índice es acotada independientemente de $\zeta$. La elección de $r_0$ se hace por uniformidad de las cotas, y el ensayo sólo se efectúa para la duración determinista que se fije.


Tomemos $\zeta$ suficientemente pequeño. Para cada rival se puede usar la ventana ya indicada y el centro de malla más cercano a la posición transversal de $Y$ en $t_-$. Por (Camino-caja) se consigue que $Y$ permanezca en el tercio central de esa franja y que $W$ y todos los caminos a su izquierda la eviten, incluyendo ambas caras. Las ventanas de radio $10r_0R$ a las dos puntas están dentro de los vecindarios de estabilidad.

## Pruebas en la lista completa

A toda la lista de franjas por centro e índice se aplican aún dos grupos de pruebas laterales, dentro de $[0.2,0.9]$.

Primero se imponen (Desvío) y el techo $M$ del cuarto requisito del relleno en el ambiente original. Se piden también las condiciones exteriores para que renovar sólo la franja con relojes ordinarios logre los cinco éxitos con probabilidad condicional $\ge p>0$. Por el capítulo del relleno, el costo ordinario del fallo de todas estas pruebas se puede hacer arbitrariamente pequeño al reducir $\zeta$ después de fijar la malla y el radio. Quedan fijos $\zeta$ y $p$.

Segundo, para todo entero $w\ge w_0$ con $2^{-w}B\ge1$ ponemos, según (Pasos),
$$
        m_w=\lfloor c_* 2^{w/\Theta}\rfloor,\qquad s_w=\zeta S/m_w .
$$
Se pide que todo camino en el tercio central con premio $\ge-CB$ en esa losa cuente con al menos $m_w/2$ pasos moderados. En efecto $B_{s_w}>2^{-w}B$ y $m_w B_{s_w}\ge C B$ tomando $w_0$ suficientemente grande. La cota de fallo por (Moderado) es $C'(1+m_w^{2\Theta})e^{-d' m_w}$ por (Reloj) para la cuenta de celdas. Sumamos sobre las franjas y en $w\ge w_0$ aumentando $w_0$ al final. Con esto concluye la preparación. Todos los ensayos son de un solo lado del centro, con extremos de la ventana de control fijos mientras se reduce el costo por grupo.

