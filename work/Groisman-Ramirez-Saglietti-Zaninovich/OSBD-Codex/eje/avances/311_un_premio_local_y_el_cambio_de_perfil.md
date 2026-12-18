# Un premio local y el cambio de perfil

**14 de diciembre de 2026. Objetivo B.** Consideramos los relojes ordinarios en las unidades de [307]. Construimos el reemplazo de una franja que, con probabilidad uniforme, fuerza un cobro común, y estimamos su efecto sobre todas las filas.

Fijamos una duración de referencia $S$, $B=B_S$, $R=R_S$, y una losa determinista de duración $t=\sigma S$. Las posiciones transversales se expresan en unidades de $R$ respecto de un centro determinista. Escribimos $x,y$ para las puntas, $D$ para la oscilación en esas coordenadas y $U=Z/B$. Se cuentan las dos caras de cada marca. Las cotas al reducir $\sigma$ se entienden para todo $S$ suficientemente grande según $\sigma$, con $M$ suficientemente grande. Las constantes de probabilidad positiva a $\sigma$ fijo podrán depender de él.

Se adapta `../avances/auditoria_kpz/prueba/38_relleno.md`, 6e75dfbf408a2af2, líneas 3–104, con verificación en `lecturas/relleno.md`, f547c0d274156aeb, §§1–3, leídas el 14 de diciembre. Se usan las estimaciones uniformes [287] y [307] con el factor cuatro de [307, §1]. La selección de niveles se hace a cada ley sin suponer control de la derivada segunda.

## 1. Tasa y excursiones

Para una lista finita de $l>0$ fijos hacemos $\sigma$ suficientemente pequeña para usar [307, (5)] con
$$
       lB=t\,w_{1/b_l}(p)/(4b_l),\qquad N_l=N_t(lB)=lB/b_l .
$$
En efecto $lB/B_t\ge d l\sigma^{-\theta}$ y $lB/t\to0$ a $\sigma$ fija. Por [307, (6)] comparando con $B_t$ y por [307, (1)], $N_l$ y $B/b_l$ crecen entre dos potencias positivas de $1/\sigma$ al reducir $\sigma$, y
$$
      d(l'/l)^{1+\omega}\le N_{l'}/N_l
                 \le C(l'/l)^{2-\omega}\qquad(l'\ge l)             \tag{1}
$$
con constantes independientes de la lista.

Para $\delta,C_0>0$ fijos consideremos caminos de la duración completa que tocan la banda de radio $C_0$, con $D\ge\delta$ y $U\ge-C_0(1+D)$. Para cada $l$ de la lista y todo $H>0$ fijo,
$$
 \Pr(\text{existe tal camino})\le C_{\delta,C_0} e^{-d_{\delta,C_0}(B/b_l)^2}
                             =o_\sigma(1)e^{-H N_l}.               \tag{2}
$$
En [307, (4)] a $b=b_l$, el lado izquierdo del umbral en el evento vale al menos
$k_2 D(B/b_l)^2-C_0(1+D)B/b_l$, que supera $C_2 N_l+d_\delta(B/b_l)^2$ para $\sigma$ pequeña. Basta cubrir la banda por $O_{C_0}(1+R/R_t)$ celdas de toque. Este factor crece a lo sumo como una potencia de $1/\sigma$ y se absorbe.

## 2. Elegir un nivel

Sean $K_0,K_1$ bandas concéntricas de radios $r_0,10r_0$ en la losa, $0<r_0<1$ fijo. Sean $p_l$ la probabilidad de algún camino de duración completa con $U\ge l$ contenido en $K_0$ y $q_l$ la de alguno con $U\ge l$ y puntas en $K_1$. Se tiene
$$
          e^{-C N_l}\le p_l\le q_l\le e^{-d N_l},\qquad
                            q_l\le C_1 p_l .                       \tag{3}
$$
Sólo los umbrales de escala tienen que depender de los radios y de la lista. Para minorar usamos [307, (5)] entre las dos filas más próximas al centro, restando los escapes por (2). Para mayorar se aplica la misma cota con toque de celda en la salida, uniendo sobre una cantidad polinómica como en (2). Para comparar se elimina $D\ge r_0/4$ por (2) y se cubre el intervalo de entrada de $K_1$ con una cantidad absoluta de intervalos de longitud $\le r_0/2$. Un camino restante que parte en uno de ellos se queda en una traslación prescrita de $K_0$ para ese intervalo, usando un traslado entero de filas con error $\le 1/R$. La ley es invariante por tal traslación y el error por escapes es $o(p_l)$.

Sea $\gamma=6/5$. Para $\lambda_0>0$ fijo hay un nivel $J$ en una lista geométrica fija entre $\lambda_0$ y $C_2'\lambda_0$ tal que
$$
          q_J^2+q_{C_3\lambda_0}\le C e^{-d' N_{\lambda_0}}p_{\gamma J}. \tag{4}
$$
Los factores $C_2',C_3,d'$ son independientes de $\lambda_0,r_0$, y $C_3$ se puede aumentar. La elección de $J$ puede depender de la ley y de $S$. Si $q_J^2> e^{-d' N_{\lambda_0}} p_{\gamma J}$ para cada par consecutivo, con $x_l=-\log p_l$ se deduce
$$
             x_{\gamma J}>2x_J-d' N_{\lambda_0}-2\log C_1.
$$
Tomando $d'<d/4$ y $\sigma$ pequeña, tras $m$ pasos saldría $x_{\gamma^m\lambda_0}\ge 2^{m-1}d N_{\lambda_0}$, en contradicción con $C'\gamma^{m(2-\omega)} N_{\lambda_0}$ por (1) y (3) para cierto $m$ fijo, pues $\gamma^2<2$. A esa longitud fijamos $C_3>\gamma C_2'$ tan grande que por (1) y (3) se pague la segunda probabilidad para cualquier $J$ admisible. Así toda la lista puede fijarse antes de reducir $\sigma$.

## 3. Condicionar en el exterior

Dados $C\ge1$ y $a>0$, usamos (4) a $\lambda_0=100(C+1)$ y escribimos $H=C_3\lambda_0$, $w(x)=(1+|x|)^{3/4}$. Salvo un conjunto de probabilidad $\le\sigma^a$ de los relojes exteriores a $K_0$, al muestrear el interior con la ley ordinaria se consiguen simultáneamente los cinco éxitos siguientes con probabilidad condicional al menos $p_*>0$, uniforme en $S,M$ a $\sigma$ fija.

Los cinco éxitos se refieren a caminos de duración completa $t$.

1. Hay un camino dentro de $K_0$ con $U\ge\gamma J$.
2. No existen dos con ambas puntas en $K_1$, cobros disjuntos y $U\ge J$ cada uno.
3. Todo camino que visite $K_0$ y tenga una punta fuera de $K_1$ cumple
$$
                          U<-10C(w(x)+w(y)).                        \tag{5}
$$
4. Todo camino con puntas en $K_1$ tiene $U\le H$.
5. Hacia cada salida de $K_1$ hay un camino desde una entrada de $K_1$ con $U\ge-H$.

El primero sólo usa el interior y tiene probabilidad $p_{\gamma J}$. El segundo falla con probabilidad $\le q_J^2$ por BK de [307, §2] aplicado a los certificados por cobros. El cuarto falla a costo $\le q_H$, y el tercero a costo dado por (2), pues $D\ge9r_0$ y $|x|,|y|\le D+r_0$. Por (1)–(4) la suma de los tres costos es $\le C' e^{-d' N_{\lambda_0}}p_{\gamma J}$ reduciendo $d'$ si hace falta. Por Markov el costo condicional de esos tres fallos es $\le p_{\gamma J}/4$ salvo excepción exterior de probabilidad $\le\sigma^a/2$.

Para el quinto enlazamos cada salida desde la fila de entrada en posición transversal más próxima, redondeando hacia dentro. Se cubre con $O(1+R/R_t)$ celdas y se usa [287, (1)] a duración $t$ en ventanas de radio un múltiplo fijo de $R_t$. Como $B_t/B\le C'\sigma^\theta$, a orden de momento suficientemente alto el fallo cuesta $\le\sigma^a/8$ incluyendo el acceso para $S$ grande. Así, salvo otro costo exterior $\le\sigma^a/2$, la probabilidad condicional del fallo es $\le1/4$. En cada exterior restante el primer y el quinto éxito son crecientes en el interior, de modo que su intersección cuesta probabilidad al menos $3p_{\gamma J}/4$ por asociación de [309, §3]. Restando las otras excepciones queda $p_{\gamma J}/2$ acotada inferiormente por (3) y la cota superior de $N_l$ a $\sigma$ fija. Los éxitos 3 y 4 se pueden pedir también en una losa original ordinaria con fallo menor que cualquier potencia prefijada de $\sigma$.

## 4. Efecto determinista

En la losa original sean $h_-(x),h_+(y)$ las alturas de entrada y salida centradas en las unidades de $U$, con una misma ancla. En fila $i$ a época reducida $u$ se agrega $pi-Mju$ a la altura física dividida por $M$ y se divide por $B$ después de quitar el ancla. La propagación usa entonces $U$. Supongamos
$$
      |h_-(x)-b|\le Cw(x),\qquad |h_+(y)-b|\le Cw(y)                \tag{6}
$$
con $b$ común. Para una lista posterior $P$, admitiendo prohibición por $-\infty$, sea $F=\max_y(h_+(y)+P(y))$ finito. Suponemos
$$
                 h_+(y)+P(y)\ge F-C\qquad (|y|\le r_0).            \tag{7}
$$
Se consideran máximos alcanzados.

Sustituimos los relojes de $K_0$ obteniendo los cinco éxitos y permitimos variar la entrada hasta uno en norma uniforme en estas unidades. El camino de 1 asegura al menos $F+\gamma J-5C-1$ pues $w\le2^{3/4}$ en el núcleo. Un camino que evite el núcleo estaba disponible antes con el mismo premio de camino, dando a lo sumo $F+1$. Una visita con punta exterior a $K_1$ da menos por (5), (6) y $P(y)\le F-h_+(y)$. Con puntas en $K_1$ el valor sin el premio de la losa es a lo sumo $F+14C+1$ por $11^{3/4}<7$. Así todo ganador visita el núcleo con ambas puntas en $K_1$ y
$$
                         U\ge\gamma J-19C-2\ge J.                  \tag{8}
$$
Para cualesquiera dos listas que cumplan (7), en el mismo reemplazo dos ganadores cobran alguna marca en común por 2.

Si los éxitos 3 y 4 se exigen además en la losa original, con la entrada original la variación uniforme del perfil de salida cumple
$$
                        \|h'_+-h_+\|_\infty\le H+14C .             \tag{9}
$$
Para el aumento basta considerar un ganador nuevo que visite $K_0$. Con alguna punta exterior a $K_1$ su valor es menor que $h_+(y)$ por (5)–(6). En el resto sirven 4 y (6). Para la disminución una salida exterior a $K_1$ tenía un ganador que evitaba el núcleo por el mismo cálculo en la losa original. En las salidas de $K_1$ bastan 5 y (6). Como la evolución por máximos contrae la distancia uniforme, para varias sustituciones sucesivas en losas disjuntas en tiempo se suman estas cotas multiplicadas por $M B$ a la escala correspondiente para volver a altura física, usando en cada comprobación de (9) la entrada original. $\square$
