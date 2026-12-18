# Pocas celdas cerca del máximo

Sea $X$ cualquier límite en ley de (Perfil), con $n\to\infty$ y pendientes en un compacto interior, siempre en la ley ordinaria. Para $N>0$ pongamos
$$
 U(x)=\max_{x\le s\le x+1}X(s),\qquad
 M=\max_{[0,N+1]}X,\qquad Z_N=\int_0^N e^{U(x)-M}\,dx .
$$
Probaremos sin suponer incrementos independientes que
$$
                   \mathbb P\{Z_N\le48\}\ \ge\ 1/12 .
 \tag{Pocos}
$$
En el mismo suceso a lo sumo $C e^h$ celdas unitarias enteras tocan el conjunto $\{s\in[0,N+1]:X(s)\ge M-h\}$, para cada $h\ge0$. Nos interesará que el costo de obtener este suceso sea uniforme en $N$. El cálculo se hará en coordenadas finitas antes de pasar al límite de los pesos.

## El orden de tres contactos

Para destinos $a<b<e$ en un fondo de (Datos-arista), se tiene
$$
                D_{ab}+D_{be}\ge D_{ae},\qquad
                I_{ab}+I_{be}\ge I_{ae}.
 \tag{Triángulo}
$$
Escribamos $l=i+1$ para la fila vecina de la inserción, $Z_k=h_k^l$, $W_k=X_k+d_k$. Podemos suponer $X_a>0$ y $d_e>d_a$, pues de otro modo los dos miembros derechos se anulan. Entonces
$$
       X_a=L_a-Z_a,\qquad W_e=R_e-Z_e,\qquad
       X_b\ge X_a\quad\text{o bien}\quad W_b\ge W_e .
$$
En efecto, elijamos un origen del máximo $Z_b$ en el corte tras insertar sólo en $l$. Si es $\le i$, su camino a $b$ se cruza con el que realiza $L_a$ desde $i$. El intercambio y la comparación con el mismo origen en $Z_a$ dan $L_b-Z_b\ge L_a-Z_a$. Si es $\ge l$, se cruza con el camino de $R_e$ desde $l$ y se obtiene $R_b-Z_b\ge R_e-Z_e$. Se permite que coincidan los orígenes y en cada cruce sólo se usan premios con acceso.

Escribamos $r_0=d_e-d_a>0$, $s_0=d_b-d_a$. Para $0\le z<r_0$ el integrando de $ae$ es $\min(X_a,X_e+z)$. Cuando $z<r_0-s_0$ lo domina el de $be$ en $z$, ya que $X_b\ge X_a$ o $X_b\ge X_e+r_0-s_0$. Cuando $z\ge r_0-s_0$ lo domina el de $ab$ en $z'=z-r_0+s_0\in[0,s_0)$ por la misma alternativa. La traslación conserva enteros. Así se comprueban tanto las sumas como las integrales. La desigualdad para $D$ se conserva al integrar en el ambiente fijo y obtener $\mathcal D$.

## Dos niveles de promedios

Pasando si es preciso a una subsucesión, las pendientes convergen, y denotamos por $c_*,j_*$ los límites de $c,j$. Tomemos $\alpha,\beta>0$, $0<\delta<1$, $\ell=\lfloor\delta n\rfloor$, y
$$
                  g(t)=\max(-1,\min(1,t/2)).
$$
Fijemos un entero $m\ge1$. Los centros $x$ son los múltiplos no negativos de $1/m$ en $[0,N]$. Los desplazamientos $u$ son $0,1/m,\ldots,(m-1)/m$. Para cada posición $s=x+u$ usamos $Q_s,T_s,A_s$ de (Ventanas) con $a_s=\lfloor ns\rfloor$, una sola coordenada por posición distinta. Ponemos
$$
 \begin{aligned}
 F_x&=\alpha^{-1}\log\left(\frac1m\sum_{u}e^{\alpha Q_{x+u}}\right),&
 w_x(s)&=\frac1m\mathbf1_{\{s-x\text{ es un desplazamiento}\}}\,
                                  e^{\alpha(Q_s-F_x)},\\
 p_x&=\frac{e^{\beta F_x}}{\sum_y e^{\beta F_y}},&
 V_x&=\sum_y p_y g(x-y).
 \end{aligned}
$$
Los pesos $p_x,w_x(s)$ son probabilidades, suaves e invariantes por constantes en las alturas $Q$, con derivadas acotadas de todo orden fijo a malla fija. En particular $\partial_s F_x=w_x(s)$, donde $\partial_s$ denota la derivada respecto de $Q_s$.

Con $\overline{\mathcal A}_{xy}=\sum_{s,t}w_x(s)w_y(t)\mathcal A_{st}$ se obtiene
$$
 \begin{aligned}
 c\,\mathbb E\sum_{x,s} p_xV_x w_x(s) T_s
 &=\beta\,\mathbb E\sum_{x,y}p_xp_y\overline{\mathcal A}_{xy}
                                  [g(x-y)-2V_x]+o(1)\\
 &=\frac{\beta}{3}\,\mathbb E\sum_{x,y,z}p_xp_yp_z
       J_{\overline{\mathcal A}}(x,y,z)\,G(x,y,z)+o(1).
 \end{aligned}
 \tag{Ciclo-finito}
$$
Aquí $J_H(x,y,z)=H_{xy}+H_{yz}+H_{zx}$ para una matriz antisimétrica y $G=g(x-y)+g(y-z)+g(z-x)$. El límite es $n\to\infty$ con $m,N,\alpha,\beta,\delta$ fijos.

Para verificarlo aplicamos (Campo-finito) con $0<\epsilon<1/2-\Theta$ al test $p_xV_xw_x(s)$ y sumamos. Al derivar $w_x(s)$ aparecen una diagonal y un producto simétrico en $s,t$, ambos nulos al sumar contra $\mathcal A$. Además
$$
 \partial_t(p_xV_x)=
 \beta p_x\left(V_xw_x(t)+
              \sum_y p_y[g(x-y)-2V_x]w_y(t)\right).
$$
De nuevo se anula el producto de dos pesos de $x$. Para la segunda igualdad introducimos la tercera muestra $z$. Antisimetrizar $g(x-y)-2g(x-z)$ en $x,y$ produce $G$ y se promedian después las permutaciones cíclicas.

## El signo antes de pasar al límite

En este último miembro podemos sustituir $\mathcal U_{ab}$ por $j$ fuera de la diagonal a costo $o(1)$ en la esperanza completa. Tras desarrollar los pesos, el factor de cada pareja está formado por productos de $p,w$ con costos de primera derivada en $Q$ acotados a malla fija. La suma de los costos en alturas es por tanto a lo sumo $C_{m,N,\alpha,\beta}/\sqrt n$. Aplicamos (Unidad) en cada pareja. Las sumas de filas vienen divididas por $\ell^2$ y hay una cantidad fija de ventanas. La parte $\mathcal D$ se conserva sin cambio.

La matriz resultante tiene entradas
$$
 \widehat{\mathcal A}_{xy}=\sum_{a,b} P_x(a)P_y(b)H_{ab},\qquad
 P_x(a)=\sum_s w_x(s)\frac{\mathbf1_{\{a\in A_s\}}}{\ell},
 \quad H_{ab}=\operatorname{sgn}(b-a)(\mathcal D_{ab}+j/2).
$$
Así $J_H$ es alternante, nulo en coincidencias y $\ge j/2$ en ternas estrictamente crecientes por (Triángulo).

El producto $J_{\widehat{\mathcal A}}G$ es simétrico y vale cero en coincidencias. Para $x<y<z$ tenemos $G\le0$ por subaditividad en los positivos. Vale cero si $z-x\le2$ y $-1$ si ambos huecos consecutivos son al menos dos. Si $z-x>2$, los soportes de $P_x$ y $P_z$ son disjuntos y están ordenados. En efecto $s\le x+1$ y $\ell\le\delta n$ dan $\lfloor ns\rfloor+\ell\le\lfloor nz\rfloor$.

La matriz $P$ tiene menores ordenados de tamaño dos no negativos. Es el producto de dos matrices con esa propiedad. Para $w_x(s)$ se eliminan factores positivos por fila y columna y quedan indicadores de intervalos de malla con extremos no decrecientes. La segunda matriz, indexada por $s,a$, tiene este mismo tipo de indicadores. Dos accesos cruzados en cualquiera de ellas implican los dos directos. En el producto, cada menor de tamaño dos es la suma sobre dos índices intermedios ordenados de los productos de los dos menores correspondientes.

Para $a<b<e$, el menor de $P$ en filas $x,y,z$ y columnas $a,b,e$ es también no negativo cuando $z-x>2$. Si ambas filas extremas son no nulas en esas columnas, al menos una de ellas tiene sólo una entrada positiva por disjunción. Si la primera fila sólo es positiva en la segunda columna, los menores de tamaño dos con esa fila y las dos primeras columnas obligan a que la primera columna sea nula. El mismo argumento se aplica a cualquier columna precedente y simétricamente para la última fila. Queda expandir por una esquina diagonal y aplicar el signo de los menores de tamaño dos.

Al promediar $J_H$ con tres muestras independientes de las filas de $P$ dado el ambiente y ordenar los índices,
$$
 J_{\widehat{\mathcal A}}(x,y,z)
      =\sum_{a<b<e}J_H(a,b,e)\,
                   \det(P_{(x,y,z),(a,b,e)})\ge0
                        \qquad(x<y<z,\ z-x>2).
$$
Si ambos huecos son al menos dos, las tres muestras están ya en orden estricto y la cota inferior sube a $j/2$. Así el segundo miembro de (Ciclo-finito) es a lo sumo $-\beta j P_3/6+o(1)$, donde $P_3$ es la probabilidad, promediada sobre el ambiente, de que tres muestras independientes de $p$ dado el ambiente estén a distancias mutuas de al menos dos. En ningún paso se ha supuesto un signo general para menores de tamaño tres.

## Integración en las posiciones de los centros

Pasamos primero $n\to\infty$ por (Perfil-promediado) en el primer miembro y en $P_3$. A continuación $m\to\infty$ con $\delta,\alpha,\beta,N$ fijos. Ahora escribimos
$$
 \begin{aligned}
 F(x)&=\alpha^{-1}\log\int_0^1 e^{\alpha Q_\delta(x+u)}\,du,\\
 p(x)&=\frac{e^{\beta F(x)}}{\int_0^N e^{\beta F(y)}\,dy},\qquad
 V(x)=\int_0^N p(y)g(x-y)\,dy .
 \end{aligned}
$$
En el primer miembro las sumas en $s$ promedian la derivada de $Q_\delta$ y convergen a $F'(x)$ uniformemente en los centros por continuidad. El integrando aleatorio tras sumar se acota en módulo por el supremo de $|Q_\delta'|$, integrable por (Difusivo). Para las probabilidades las fronteras de distancia dos tienen medida de Lebesgue cero. Por tanto, llamando $P_3$ a la nueva probabilidad y $P_2$ a la probabilidad promediada de distancia menor que dos entre las dos primeras muestras,
$$
       c_*\mathbb E\int_0^N p(x)V(x)F'(x)\,dx
                    \le -\frac{\beta j_*}6 P_3 .
$$

Como $p'=\beta F'p$, por partes en $x$ aparece el borde $(p(N)V(N)-p(0)V(0))/\beta\ge0$ y se sustrae $\int_0^N p V'/\beta$, de media $P_2/(2\beta)$. Usando $P_3\ge1-3P_2$ se deduce
$$
        -\frac{c_*}{2\beta}P_2\le-\frac{\beta j_*}{6}P_3,
        \qquad P_2\ge(3+3c_*/(\beta^2 j_*))^{-1}.
 \tag{Concentración}
$$
Tomamos $\beta=1$, mandamos $\delta\downarrow0$ y luego $\alpha\to\infty$. A $N$ fijo, por continuidad uniforme, $F$ converge en estos pasos al máximo de ventana $U$. En el último paso se puede integrar a distancia pequeña de un maximizador usando el mismo módulo de continuidad para todos los centros. Las probabilidades condicionales están acotadas por uno. Así para la densidad $e^{U-M}/Z_N$ subsiste $P_2\ge1/6$ pues $0<c_*<1\le j_*$. Dado el perfil la probabilidad de cercanía no supera $\min(1,4/Z_N)$. Sobre $Z_N>48$ es a lo sumo $1/12$, lo que prueba (Pocos).

Por último, aparte de una cantidad acotada de celdas de borde, en cada celda relevante se puede elegir $s\in[1,N]$ con $X(s)\ge M-h$. Cada $[s-1,s]$ contribuye al menos $e^{-h}$ a $Z_N$, y se cubre cada centro a lo sumo tres veces al considerar esas elecciones. Esto da la cuenta de celdas, también si $N<1$ por el borde.
