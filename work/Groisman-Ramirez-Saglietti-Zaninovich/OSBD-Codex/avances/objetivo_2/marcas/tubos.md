# Lecturas en tubos disjuntos

## 1. Una aproximación de la suma centrada

Tomemos (CU) en un compacto interior con margen y $I=(\rho,\rho+\delta]$ en él. Trabajamos con el equilibrio ordinario. Usamos la suma centrada $F_C$ de [pasado](pasado.md) o $F_C^{\rm t}$ de [transición](transicion.md), con las observaciones y las medias que se definen allí. Omitimos el índice del corte cuando las fórmulas valen para ambos y escribimos $Z_C$ para la masa. Sea $C=(a,a+R]$ de longitud entera $R\ge n\ge1$, con $\delta\sqrt R\le1$, y $S=R^{3/2}$. En espacio tomamos $a$ entero. En tiempo, como siempre, se multiplica la duración física por $c=v'(\rho)$. Fijamos
$$
        (x,t)=\begin{cases}(a,0)&\text{en espacio},\\
                            (0,a/c)&\text{en tiempo},\end{cases}
                      \qquad s_C=t-S .
$$
Para $H\ge H_0$ y $D$ suficientemente grande fijo definimos el tubo determinista
$$
   \mathcal B_C=\{(i,u):s_C<u\le t+R/c+n,\quad
                              |i-x-c(u-t)|\le DHR\}.
$$
Sea $\mathcal G_C$ la sigma álgebra generada por el pasado $\mathcal F_{s_C}$ y los relojes del tubo. Se tiene para cada $p>0$ y $R$ suficientemente grande
$$
  \widehat F_C=\mathbb E(F_C\mid\mathcal G_C),\qquad
         \mathbb E|F_C-\widehat F_C|\le C_p\delta R H^{-p}
                           \qquad(H_0\le H\le R^{1/4}).
 \tag{LeerTubo}
$$
No se trunca la altura inicial en el pasado del tubo.

## 2. Leer los gradientes en el instante inicial de observación

Dejamos fijo el pasado y los relojes del tubo y sorteamos independientemente el resto de los relojes posteriores a $s_C$. Con prima designamos el nuevo ambiente. Los dos ambientes tienen la ley ordinaria, comparten el pasado y son independientes condicionalmente a $\mathcal G_C$. Por Jensen basta acotar $\mathbb E|F_C-F'_C|$.

Para un entero grande fijo $L$, pedimos que queden iguales los dos perfiles de gradientes a tiempo $t$ en $[x-LR,x+LR]$. Basta que para las dos pendientes en ambos ambientes los óptimos hacia las dos filas extremas $x-LR-1,x+LR$ estén en sus respectivos tubos característicos de radio $HR$ en la última duración $S$, incluyendo sus extremos. En efecto se puede elegir entre ellos por ordenamiento para cada destino intermedio y leer el óptimo restringido a $\mathcal B_C$ desde la entrada común a tiempo $s_C$. El corrimiento de centros por la otra velocidad es $\le C\delta S\le C R$ y el margen para los saltos de una fila queda incluido al tomar $D$ grande según $L$. Se pueden usar alturas ancladas al inicio de la losa en cada perfil.

Por la última parte de [celdas §3](../celdas.md) el fallo de estos tubos se cubre, salvo nulos, por pruebas de las últimas $T_j=2^{j+1}H^{5/4}S$ unidades de tiempo hasta $t$ con probabilidades $\le C_q H^{-q}2^{-jq}$ para todo $q>0$, $j\ge0$. Se unen las de las dos muestras. Las probabilidades condicionales al pasado hasta $t-T_j$ satisfacen esas mismas cotas, pues los relojes de recambio son independientes en el complemento determinista del tubo. Se puede incluir su aleatoriedad en las pruebas de (Raro) por la torre, o integrar sus secciones condicionales en la demostración de [bloque §1](../bloque.md).

Sea $Z_*$ la masa espacial en $[x-LR,x+LR]$ a tiempo $t$ del ambiente original. Por (Raro) con la constante $A$ de aquel lema ya acotada por (Corto), y
$$
      R+T_j^{2/3}+\delta T_j\le C R\,2^j H^{5/4},
$$
el costo del fallo junto con $Z_*>0$ es $\le C_p\delta\sqrt R H^{-2p}$ para cada $p$, aumentando $q$ antes de sumar. Por (MasaDosCortes) de [cuenta](../unidades/cuenta.md), $\mathbb E Z_*^2\le C_L\delta R^{3/2}$. Por Cauchy–Schwarz,
$$
                   \mathbb E[Z_*\,;\ \text{fallo}]\le C_p\delta R H^{-p}.
$$
Se tiene lo mismo para $Z'_*$ por simetría. En espacio $|F_C|\le2 Z_*$ y sólo en caso de fallo pueden cambiar las lecturas. Esto basta para (LeerTubo).

## 3. Completar la lectura temporal

En tiempo, para leer todos los gradientes en $[-n,n]$ desde $t$ hasta $t+R/c$, alcanza iniciar la búsqueda hacia atrás en la fila $-n-1$ con el último reloj antes de $t+R/c$ y continuar hacia la izquierda hasta que no haya una marca posterior a $t$ en la fila requerida antes del instante de consulta. Se usan también los relojes en las filas $[-n,n]$. La longitud adicional de la entrada necesaria es Poisson de media $R/c$ como en [intensidad §2](../microscopico/intensidad.md). Si esta longitud es $\le(L-2)R$, la búsqueda y todas las lecturas posteriores de radio y duración $n$ sólo usan relojes del tubo después de $t$, al tomar $D$ grande. El éxito se comprueba dentro del tubo, igual para ambas muestras.

Podemos exigir también en cada muestra que el cono hacia atrás de la altura de la fila cero desde $t+R/c$ llegue a tiempo $t$ en las $LR$ últimas filas, incluyendo el cero con un margen de una fila. En efecto por (Entre) como en [cuenta §3](../unidades/cuenta.md) la masa enviada es a lo sumo la masa en $(-P,0]$ a tiempo $t$, con $P$ de Poisson de media $R/c$ sólo de esos relojes futuros. Para cada muestra imponemos $P\le(L-1)R$. La unión de los fallos de todas estas pruebas adicionales tiene probabilidad $\le C e^{-kR}$ si $L$ es grande fijo. Depende sólo de los dos futuros desde $t$, independientes conjuntamente de los dos perfiles a tiempo $t$. Así en la unión de esos fallos el costo en esperanza de $Z_C$ es a lo sumo $\delta\mathbb E[P\,;\ \text{unión de fallos}]\le C\delta R e^{-k'R}$ por independencia y Cauchy–Schwarz, y análogamente para $Z'_C$. Fuera de esos fallos, $|F_C|\le 2Z_*$, $|F'_C|\le 2Z'_*$, y el acierto de §2 permite identificar todas las observaciones, incluso la numeración. Esto da (LeerTubo).
