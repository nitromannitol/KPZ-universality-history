# Confluencia hasta un tiempo fijo

**13 de diciembre de 2026.** Deducimos de [191] y [194] controles de momentos para el número de posiciones de las geodésicas en una sección. Para dos puntos de partida y un destino común deterministas se acota por ambos lados la probabilidad de no haberse unido todavía. No se presupone una ley de confluencia.

## 1. Número de pasos disjuntos

Consideremos dos tiempos deterministas a distancia uno y dos intervalos deterministas de longitud uno, uno en cada tiempo. Sea $N$ el supremo del número de geodésicas entre esos intervalos, de puntas arbitrarias, disjuntas dos a dos incluso en las puntas. Para todo $p\ge1$ hay $C_p$ uniforme en los intervalos y tiempos tal que
$$
                              \mathbb E N^p\le C_p .              \tag{1}
$$
En efecto sea $m$ grande y dividamos cada intervalo en $l=\lfloor m^{1/3}\rfloor$ partes iguales. Si $N\ge m$, en alguno de los $l^2$ pares de partes hay al menos $k$ geodésicas disjuntas, con $k$ fijado de antemano y $m$ suficientemente grande según $k$. Los extremos comunes de las partes pueden asignarse a una sola de ellas. Por [194, (1)] con $a=0$, radio $1/l$ y unión,
$$
                   \Pr\{N\ge m\}
                     \le C_k l^2\big(\log(2l)/l\big)^{(k^2-1)/2}.
$$
Eligiendo $k$ grande según $p$ obtenemos (1). La medibilidad se entiende como en [194, §1]. Por el mismo argumento, si se permite déficit $\le m^{-1/6}$ a cada curva, la probabilidad de encontrar $m$ disjuntas en la caja es $O_A(m^{-A})$ para todo $A>0$, pues el déficit de las $k$ elegidas es $\le k m^{-1/6}$.

## 2. Un destino común

Sean tiempos deterministas $s<t$, $H=t-s$ y destino $(y,t)$ fijo. Para entradas deterministas $x_0<\cdots<x_m$ a tiempo $s$ denotemos por $\Gamma_i$ sus geodésicas a ese destino. Usamos el evento de unicidad para esas parejas de [183, §3].

Si dos de estas geodésicas se encuentran, coinciden hasta el final. En efecto las partes hasta y desde ese punto son óptimas entre sus propias puntas por la definición de acción. Intercambiando los dos sufijos se obtendrían dos geodésicas con las mismas puntas que las originales. La unicidad de las originales da la coincidencia. En particular las posiciones están ordenadas en todo tiempo por continuidad. Se usa aquí la aditividad de la acción de [188, §2].

Para $0<h\le H$ sea $D_h$ el número de posiciones distintas de esas curvas en $s+h$. Si $x_m-x_0\le h^{2/3}$,
$$
           \mathbb E D_h^p\le C_p,\qquad
           \mathbb E\left(\Gamma_m(s+h)-\Gamma_0(s+h)\right)^p
                                          \le C_p h^{2p/3}
                                          \qquad(p\ge1).          \tag{2}
$$
Por [166, (1) y §4] se puede tomar $s=0$, $h=1$, $x_0=y=0$, restando la recta entre esos dos puntos y usando las unidades correspondientes a $h$. El horizonte en estas coordenadas es $H/h\ge1$. La cota [191, (1)] da simultáneamente
$$
                        \max_i|\Gamma_i(1)|\le C U .
$$
Esto prueba la cota de la diferencia. Escogemos una geodésica por posición distinta en tiempo uno. Sus porciones en $[0,1]$ son disjuntas por la propiedad de coincidencia anterior. Denotando por $N_j$ el número máximo de (1) desde $[0,1]$ a $[j,j+1]$, se tiene
$$
                D_1\le\sum_{j\in\mathbb Z}
                                  {\bf1}_{\{|j|\le1+C U\}}N_j .
$$

La desigualdad triangular en $L^p$, Cauchy y (1) con $2p$ dan una suma finita por la cola de $U$. Esto prueba (2) sin exigir independencia entre $N_j$ y esa cola. Por monotonía el mismo control vale para cualquier lista determinista numerable en dicho intervalo.

## 3. Probabilidad de no coincidencia

Para dos puntos de partida $x,x+d$ con $d>0$ y el mismo destino, con datos deterministas, sea
$$
              V_h=\Gamma_{x+d}(s+h)-\Gamma_x(s+h)\ge0 .
$$
Para $0<h\le H$,
$$
            \Pr\{V_h>0\}\le C\min\{1,d/h^{2/3}\}.
                                                                    \tag{3}
$$
Para $0<h\le H/2$ hay además una constante absoluta $c>0$ tal que
$$
            \Pr\{V_h>0\}\ge c\min\{1,d/h^{2/3}\}.                  \tag{4}
$$

Suponemos primero $d\le h^{2/3}$. Se toma la lista $x_i=x+i d$, $0\le i\le m=\lfloor h^{2/3}/d\rfloor$. Todos los incrementos entre posiciones sucesivas de las geodésicas tienen la ley de $V_h$, incluso como procesos en el tiempo de observación. En efecto se puede desplazar el origen espacial en el tiempo inicial en un múltiplo de $d$ dejando fijo el destino por una transformación de [166, (1)] con escala uno. La corrección a las posiciones de las geodésicas es la misma función afín en los dos miembros del incremento porque el déficit es invariante bajo ese cambio de escala uno.

La suma de los indicadores de incremento no nulo es $D_h-1$. Por (2),
$$
           m\,\Pr\{V_h>0\}\le C,\qquad
           m\,\mathbb E V_h^p\le C_p h^{2p/3},\quad p\ge1,        \tag{5}
$$
usando para la segunda cota que una suma de potencias de incrementos no negativos es a lo sumo la potencia de la suma. Así se obtiene (3) y
$$
                         \mathbb E V_h^2\le C d h^{2/3}\qquad(d\le h^{2/3}).           \tag{6}
$$

Por la invariancia ante un desplazamiento afín de tamaño $d$ en el inicio y cero al final, y la integrabilidad de [183, (4)],
$$
                          \mathbb E V_h=d(1-h/H).                 \tag{7}
$$
En particular para $h\le H/2$ el lado derecho es $\ge d/2$. Por Cauchy y (6) resulta (4). Para $d>h^{2/3}$ se reduce a separación $h^{2/3}$ por orden con un punto intermedio determinista. La cota superior es entonces inmediata.

Estas estimaciones se aplican también con origen común y posiciones de destino distintas a tiempo $t$, midiendo hacia atrás desde ese tiempo. En efecto se intercambian prefijos en lugar de sufijos. Se usa la versión hacia atrás de [191] en (2), contando con (1) entre los tiempos $t-h,t$, y para (3)–(7) se usa el cambio afín que deja fijo el origen y desplaza el destino. Las constantes son uniformes en las parejas deterministas. No se afirma lo mismo al elegir los puntos de partida tras observar las geodésicas.
