# Equilibrio local exacto de la semilla en un recinto de espacio y tiempo

Suponemos (CU) en un intervalo abierto, con uniformidad para $\rho$ en un compacto interior $K$. Escribimos $c=v'(\rho)$, $R=T^{2/3}$ y $B=T^{1/3}$. Se usa el equilibrio ordinario bilateral $h^\rho$ con una única ancla en todas las épocas y los premios de semilla $H$ obtenidos de los **mismos** relojes. Una conexión ausente vale $-\infty$, y la afirmación incluye el acceso. No se usa la identificación del paisaje.

El problema de comparar las diferencias de altura en una ventana con las del equilibrio también aparece para otros modelos, por ejemplo en [Balázs, Busani y Seppäläinen, «Local stationarity in exponential last-passage percolation»](https://arxiv.org/abs/2001.03961). Aquí los gradientes de equilibrio pueden ser dependientes. La prueba utiliza [cobertura](cobertura.md), el orden de los orígenes y la independencia de los relojes a ambos lados de un corte.

## 1. Enunciado

Fijados $0<d<D<\infty$, $A\ge1$, un entero $1\le n\le R$ y una fila de referencia $x$, consideramos los orígenes y los puntos de observación
$$
 \begin{aligned}
 \mathcal P_x&=\{(i,-s):dT\le s\le DT,\ |i+cs-x|\le A R\},\\
 \mathcal V_x&=\{(j,t):-n^{3/2}\le t\le0,\ |j-ct-x|\le n\}.
 \end{aligned}
$$
Existe $b>0$ según $K,A,d,D$ tal que para $1\le n\le bR$ se cumple, salvo probabilidad $\le C_{K,A,d,D}\sqrt{n/R}$, lo siguiente. Para cada $p\in\mathcal P_x$ hay un valor $C_p$ tal que simultáneamente
$$
       \boxed{\quad H(p;q)=C_p+h^\rho(q)\qquad(q\in\mathcal V_x).\quad}
 \tag{Local}
$$
En particular todas las familias de incrementos de la semilla coinciden exactamente con la de equilibrio en ese recinto. La cota es de acoplamiento del campo completo de diferencias, sin reescalarlo. Incluimos cualquier perfil no vacío de precios finitos en un subconjunto de la sección de $\mathcal P_x$ a un tiempo inicial fijo, poniendo $-\infty$ en el resto. Se suma la entrada y se toma el máximo. La diferencia aditiva puede depender del dato. La simultaneidad permite selección de esa entrada mirando incluso los relojes. Los precios se mantienen comunes a todos los destinos, y el centro $x$ se fija de antemano.

En la prueba se puede usar un recinto ligeramente ampliado en espacio. Así también se pueden hacer coincidir las decisiones de predecesor de los ganadores con las del árbol de equilibrio dentro del recinto original. La afirmación se refiere a las decisiones locales en la parte visitada y no requiere que cada geodésica permanezca en él hacia el pasado.

## 2. Un corte anterior al recinto

Ponemos $s_*=2n^{3/2}$, con $s_*<dT/2$ al reducir $b$. Para $u_0\le u\le h_0 B$ tomamos $h=u/B$, con $u_0$ constante grande y $h_0$ fijo suficientemente chico para las pendientes de comparación $\rho\pm h$ en una ampliación interior. Denotamos los dos equilibrios adicionales por $h^\pm$ y sus características por $c_\pm$. Primero fijamos $x$. Con fallo de probabilidad $\le C_q u^{-q}$ para todo $q$, los dos árboles elegidos hacia **todos** los destinos del recinto ampliado a radio $n+4$ tienen sus orígenes en $-s_*$ en
$$
          |i+cs_*-x|\le C_0 u n .
 \tag{Corte}
$$
Se puede tomar $C_0$ independiente de $b\le1$.

En efecto, trabajamos para cada pendiente $\rho'$ en sus propias coordenadas alrededor de $x+c' t$ con $c'=v'(\rho')$. En unidades de $n$ los destinos quedan a distancia $\le C(1+u\sqrt{n/R})$ de esa recta por (CU). Basta considerar para todo $i$ la entrada centrada en $-s_*$ respecto de la fila más cercana al centro de ese corte. Su módulo dividido por $\sqrt n$ es a lo sumo $V(1+|z|)^{3/4}$, donde $z=(i+c's_*-x)/n$ y $V$ tiene momentos uniformes de todo orden por (EspP) y la cota diádica de [celdas §1](celdas.md). Para las duraciones entre los cortes, de $n^{3/2}$ a $2n^{3/2}$, (Trayecto) y (Enlace) de [coronas §1](coronas.md) usan otro $V$ con los mismos momentos, que se puede sumar al anterior. Hacia cada $y$ en coordenadas de $n$ hay un competidor con origen a distancia $\le C V(1+|y|)^{1/20}$ y pérdida acotada por lo mismo en unidades de $\sqrt n$. El máximo con la entrada es por tanto al menos $-C(1+V)^2(1+|y|)^{3/4}$, aumentando la potencia de $1+V$ si hace falta. El premio desde $z$ con la entrada es a lo sumo
$$
          V(1+|z|)^{3/4}+C V(1+|y|)^{1/20}-k|z-y|.
$$
Por absorción de $V |z-y|^{3/4}$, todo origen óptimo satisface $|z-y|\le C(1+V)^4(1+|y|)^{3/4}$. Al imponer $(1+V)^4\le C u^{1/4}$ y cambiar de característica se obtiene (Corte). El costo de ese requisito sobre $V$ es del orden de fallo indicado por los momentos de cada orden. El cálculo cubre todos los tiempos y ambas posiciones en épocas de marca.

En adelante usamos un corte más amplio cuando haga falta redondear extremos. En particular un intervalo $W_x$ de filas de longitud entera $\le C_1 u n$ en $-s_*$ alrededor de $x-cs_*$ cubre (Corte) con margen, y se puede tomar $W_x=x+W_0$.

## 3. Orden común en la parte larga

Usaremos los valores diádicos $u=u_0,2u_0,\ldots\le U=h_0\sqrt{R/n}$. Al disminuir $b$ podemos suponer $U\ge 2u_0$, $R$ grande y $C_1 u n\le R/2$ para todos ellos. Para un mismo $u$ consideramos simultáneamente todos los $x=0,\ldots,\lfloor R\rfloor-1$. Queremos que a partir de cada sitio de la ventana en $-s_*$ dada por $|i+cs_*|\le 3 R$ las trayectorias de $h^+$ hacia atrás estén en $-s$ estrictamente a la izquierda de todos los orígenes de $\mathcal P_x$ a esa época, para todos los $x$ considerados y todo $s\in[dT,DT]$. Se exige lo simétrico a $h^-$. Llamamos $L_u$ a este suceso para los árboles con desempate inferior.

Su fallo tiene probabilidad $\le C_q u^{-q}$ para todo $q$. Por orden basta consultar las dos filas extremas de la ventana, con los redondeos hacia afuera. Para cada una, en duración $DT-s_*$ se aplica (TubM) de [G] a pendiente $\rho\pm h$ con radio $\gamma u R$, para $0<\gamma<\kappa_K d/4$ en la ampliación. En la posición en $-s$ la corrección respecto del centro $-cs$ consta de la posición relativa en el corte $-s_*$ y del término $(c-c_\pm)(s-s_*)$, salvo el radio de error. El último desplazamiento determinista tiene el signo necesario y módulo $\ge(\kappa_K d/2)uR$ por (CU). Basta tomar $u_0$ suficientemente grande. (TubM) trata todo el tiempo de una vez y la regla del prefijo conserva el árbol. Se pueden ampliar los radios de los orígenes de semilla en dos filas para cubrir ambos lados de una época de marca.

Fijado $x$, en $L_u$ y (Corte) las trayectorias de comparación hacia todos los destinos de $\mathcal V_x$ ampliada a radio $n+4$ quedan así en $-s$ a los lados prescritos de cada semilla. Hay acceso desde la semilla hacia cada destino. Se puede esperar verticalmente en la fila inicial hasta que la trayectoria proveniente de más a la izquierda la alcance, y continuar desde allí. La fila de cada destino está a la derecha de la inicial pues la trayectoria proveniente de más a la derecha también llega. Los márgenes estrictos permiten usar la convención del modelo en la época de inicio. El encaje por cruces de [mezcla §1](mezcla.md) da en cada tiempo los gradientes del perfil de cada semilla entre los dos de comparación, en todo par de filas vecinas interiores de la ventana ampliada. Vale lo mismo para $h^\rho$ por orden.

Si además los gradientes de comparación entre los extremos de $W_x$ coinciden en $-s_*$, las alturas allí difieren en una constante. Por (Corte) las dos evoluciones en la ventana ampliada se pueden calcular usando sólo esas entradas. La diferencia de sus alturas es entonces esa misma constante, y sus gradientes coinciden. Obtenemos a cada tiempo los mismos gradientes de semilla y de equilibrio en el intervalo ampliado. Al sonar el reloj de una fila interior el incremento de altura es función de su gradiente inmediatamente anterior. Por tanto la diferencia de altura entre semilla y equilibrio en esa fila no cambia. Como las filas de dos secciones próximas se solapan, esta diferencia es una constante en toda $\mathcal V_x$. Formalmente se divide el intervalo de tiempos en trozos de longitud $\le1$, se sigue una fila central entera común en cada trozo con margen para su vecina, y se igualan las constantes en las secciones compartidas. El número de marcas en cada región finita es casi seguramente finito. Se obtiene igualmente el desempate del predecesor en el recinto sin ampliar.

## 4. Pagar la excepción del tramo corto

Sea $A_{x,u}$ el suceso de que en $-s_*$ los dos gradientes de comparación difieran entre los extremos de $W_x$ en al menos un sitio. Es (Corto) a longitud $m_u$ entre $n$ y $C_1 u n$, ajustando $C_1$ si hace falta. Para $u\ge2u_0$ se tiene, para todo $q>0$,
$$
  \mathbb P\{ A_{x,u},\ \text{falla (Corte) para }x,u/2\}
               \le C_q\,\delta_u\sqrt{m_u}\ u^{-q},
                \qquad \delta_u=2u/B .
 \tag{FalloLocal}
$$
El primer suceso consulta las pendientes del ensayo actual y el segundo las del anterior.

En efecto según §2 para ese fallo alguna de las variables $V$ allí usadas para $u/2$ debe exceder $c_0 u^{1/16}$, con $c_0>0$ suficientemente pequeño. Para la variable de los relojes posteriores a $-s_*$ se usa independencia de $A_{x,u}$ y (Corto). Para las variables de entrada un exceso implica, para alguna de las dos pendientes anteriores, una oscilación de altura centrada a tiempo $-s_*$ en un intervalo determinista de longitud $l_j\asymp 2^j n$ a nivel
$$
                   z_j\sqrt{l_j},\qquad z_j=c_2 u^{1/16}2^{j/4},
                  \qquad j\ge0 .
$$
Se usan las dos direcciones espaciales alrededor del centro correspondiente, ampliando al tamaño mínimo fijo si hace falta. Esto se sigue de la definición de $V$ por el supremo con la potencia $3/4$. Se aumenta $u_0$ para poder aplicar [celdas §3](celdas.md). La prueba de oscilación se cubre por sucesos de los relojes anteriores al corte hasta antigüedad $t'=C 2^l z_j l_j^{3/2}$ con probabilidad $\le C_p(2^l z_j)^{-p}$ para cada $p$, $l\ge0$. Se aplica (Raro) de [bloque §1](bloque.md) al incremento en $W_x$ con $\delta_u$, usando la constante ya acotada en (Corto). El costo por suceso es a lo sumo
$$
              C_p(2^l z_j)^{-p/2}
                    \delta_u\sqrt{m_u+(t')^{2/3}+\delta_u t'} .
$$
Se tiene $\delta_u\sqrt n\le2h_0$, luego el radicando es a lo sumo $C m_u(1+2^l z_j 2^{3j/2})$. Elegir $p$ grande según $q$ y sumar en $l,j$ da (FalloLocal). No se necesita independencia entre los dos pares de pendientes.

## 5. Sumación y paso al sitio fijo

Para cada $x$ tomamos el primer $u$ diádico en que se cumplen a la vez $L_u$ y (Corte) para $x$. Si no existe, el costo del último fallo es $\le C_q U^{-q}\le C\sqrt{n/R}$ para $q\ge1$. Si existe y (Local) falla, se da $A_{x,u}$. Para $u=u_0$ ese costo es $\le C\delta_{u_0}\sqrt{m_{u_0}}\le C'\sqrt{n/R}$ por (Corto). Para $u>u_0$ hubo un fallo antes, de (Corte) para $x,u/2$ o de $L_{u/2}$. El primer caso ya se suma por (FalloLocal) usando $\delta_u\sqrt{m_u}\le C u^{3/2}\sqrt{n/R}$.

En el segundo caso promediamos en los $\lfloor R\rfloor$ valores de $x$. El fallo de $L_{u/2}$ es el mismo en todos. Por (Deslizante) de [cobertura](cobertura.md), con $m_u\le\lfloor R\rfloor$ y $\delta_u\sqrt R=2u$,
$$
       \left\|\lfloor R\rfloor^{-1}\sum_{0\le x<\lfloor R\rfloor}
                       \mathbf1_{A_{x,u}}\right\|_2
                    \le C u\sqrt{m_u/R}\le C' u^{3/2}\sqrt{n/R}.
$$
Cauchy–Schwarz con el costo del fallo anterior da una serie sumable con la constante pedida. Se probaron las inclusiones de sucesos sin condicionar en la elección del primer éxito. La probabilidad del fallo original de (Local), con $\mathcal P_x,\mathcal V_x$ trasladadas conjuntamente, no depende del entero $x$ por estacionariedad. Por ello el mayorante promedio prueba el resultado en cada sitio fijo, con la misma constante.

En particular en una duración $T$, en una ventana de $n$ gradientes cerca de la característica, el error en variación total de la ley de la lista de semilla respecto de la lista de equilibrio es $\le C_K\sqrt n\,T^{-1/3}$, asignando cualquier lista en ausencia de acceso. Se puede reemplazar la semilla por un máximo de las semillas admitidas con precios. La comparación procede del mismo ambiente y es anterior al recorte de distribuciones o la aproximación por perfiles continuos.
