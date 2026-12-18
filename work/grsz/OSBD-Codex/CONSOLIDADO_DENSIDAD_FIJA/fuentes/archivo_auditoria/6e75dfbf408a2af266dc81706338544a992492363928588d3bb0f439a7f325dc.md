# Un premio grande en una losa breve

Volvemos a una escala grande $S$ de referencia, $B=B_S$, $R=R_S$. En este capítulo $x,y$ son posiciones en la entrada y salida de la losa en coordenada transversal dividida por $R$, respecto de un centro determinista. Sea $D$ la oscilación en las mismas unidades y $U=Z_r/B$ el premio centrado efectivo. Se cuentan ambas posiciones de los saltos al requerir que se visite o se evite una banda. Los relojes son ordinarios y el precio varía en compactos interiores. La fracción de tiempo $\sigma$ se podrá fijar tan pequeña como se quiera. Las estimaciones valdrán para todo $S$ suficientemente grande según $\sigma$.

## Excursiones y ganancias

Sea $t=\sigma S$ y para $l>0$ fijo escribamos
$$
                  l B=t w_{1/b_l}(r)/b_l,\qquad
                  N_l=N_t(l B)=l B/b_l .
$$
Estamos en el dominio de (Tasa-propia), pues $lB/B_t\ge d l \sigma^{-\theta}$ y a $\sigma$ fijo $l B/t\to0$. Por (Cociente-tasa), comparando con el nivel $B_t$, tanto $N_l$ como $B/b_l$ crecen entre dos potencias positivas de $1/\sigma$ al reducir $\sigma$. Se admite cualquier lista finita fija de umbrales y para $l'\ge l$ se tiene, con constantes independientes de ella,
$$
             d(l'/l)^{1+\omega}\le N_{l'}/N_l
                                \le C(l'/l)^{2-\omega}.
 \tag{Tasa-breve}
$$

Para $\delta,C_0>0$ fijos la probabilidad de que exista una trayectoria de duración completa $t$, tocando una banda de radio $C_0$ con
$$
                         D\ge\delta,\qquad U\ge-C_0(1+D),
$$
satisface, para todo $M>0$ fijo,
$$
         \mathbb P\{\text{tal trayectoria}\}
             \le C_{\delta,C_0}\exp\{-d_{\delta,C_0}(B/b_l)^2\}
                     =o_\sigma(1)e^{-M N_l}.
 \tag{Excursión-breve}
$$
El error se hace pequeño uniformemente para $S$ suficientemente grande según $\sigma$. En efecto para (Multiescala) con duración $t$ y $b=b_l$ la cantidad del suceso de esa cota es al menos
$$
             kD(B/b_l)^2-C_0(1+D)B/b_l .
$$
Para $D\ge\delta$ ésta supera $C N_l+d_{\delta,C_0}(B/b_l)^2$ al reducir $\sigma$. El toque requiere cubrir la banda con $O_{C_0}(1+R/R_t)$ celdas de ancho $R_t$ en unidades físicas. Este factor crece a lo sumo como una potencia de $1/\sigma$ por (Reloj) y se absorbe. La comparación con $e^{-M N_l}$ usa que $N_l=l B/b_l$.


## Un nivel que obliga al encuentro

Sean $K_0,K_1$ bandas en la losa de radios $r_0,10r_0$ en las unidades indicadas, $0<r_0<1$ fijo, con centro común. Denotemos por $p_l$ la probabilidad de algún camino con $U\ge l$ contenido en $K_0$ y por $q_l$ la de alguno con $U\ge l$ y ambas puntas en $K_1$. Se tiene
$$
        e^{-C N_l}\le p_l\le q_l\le e^{-d N_l},\qquad
                           q_l\le C_1 p_l .
 \tag{Costos-breves}
$$
Las constantes no dependen de la lista finita ni de $r_0$, aunque sí el umbral para $\sigma$. Para minorar usamos (Derecha) entre las filas más cercanas al centro y quitamos los escapes por (Excursión-breve). Para mayorar usamos (Derecha-libre) en las celdas de llegada, absorbiendo el mismo tipo de factor polinómico. Para la comparación descartamos la oscilación $\ge r_0/4$ por (Excursión-breve). Se cubre el intervalo inicial de $K_1$ con una cantidad absoluta de intervalos de longitud $\le r_0/2$. Desde cada uno de ellos el camino que queda está confinado en una traslación entera fija de $K_0$, pues el redondeo de la traslación cuesta $\le 1/R$. Se suma y se absorbe el fallo en $p_l$.

Pongamos $\gamma=1.2$. Dados $\lambda_0>0$ y la banda, podemos elegir un $J$ determinista en una lista geométrica fija entre $\lambda_0$ y $C_2\lambda_0$ tal que
$$
            q_J^2+q_{C_3\lambda_0}
                  \le C e^{-d' N_{\lambda_0}}p_{\gamma J} .
 \tag{Niveles-breves}
$$
Los factores $C_2,C_3,d'>0$ son uniformes en $\lambda_0,r_0$, pudiendo aumentarse $C_3$. La selección de $J$ puede depender de las leyes, incluido $S$. Si en cada par de niveles consecutivos se tuviera $q_J^2> e^{-d' N_{\lambda_0}}p_{\gamma J}$, escribiendo $x_l=-\log p_l$ resultaría
$$
                   x_{\gamma J}>2x_J-d'N_{\lambda_0}-2\log C_1 .
$$
Tomamos $d'<d/4$. Con $\sigma$ suficientemente pequeña, la iteración daría $x_{\gamma^m\lambda_0}\ge2^{m-1}d N_{\lambda_0}$. Esto contradice el techo $C'\gamma^{m(2-\omega)}N_{\lambda_0}$ a cierto $m$ fijo grande, pues $\gamma^2<2$. Fijada la longitud de la lista, se elige $C_3>\gamma C_2$ suficientemente grande para pagar el otro término por (Costos-breves) y la cota inferior de (Tasa-breve). Toda la lista se fija antes de reducir $\sigma$.


## Condicionar en el exterior

Fijemos $C\ge1$, $a>0$. Usamos $\lambda_0=100(C+1)$ y (Niveles-breves), con $M=C_3\lambda_0$. Pondremos $w(x)=(1+|x|)^{3/4}$. Con excepción de un conjunto de probabilidad $\le\sigma^a$ de los relojes **exteriores** a $K_0$, al muestrear sólo $K_0$ con la ley ordinaria se pueden conseguir simultáneamente los éxitos siguientes con probabilidad condicional al menos $p>0$, uniforme en $S$ a $\sigma$ fija.

1. Hay una trayectoria dentro de $K_0$ con $U\ge\gamma J$.
2. No existen dos con ambas puntas en $K_1$, cobros disjuntos y $U\ge J$ cada una.
3. Toda la que visite $K_0$ y tenga una punta fuera de $K_1$ cumple
$$
                          U<-10C[w(x)+w(y)] .
 \tag{Desvío}
$$
4. Todo camino con ambas puntas en $K_1$ tiene $U\le M$.
5. Para cada salida de $K_1$ hay una entrada de $K_1$ enlazada con ella a $U\ge-M$.

El primer éxito sólo mira dentro del núcleo $K_0$ y tiene probabilidad $p_{\gamma J}$. Por (BK) la probabilidad ordinaria de fallo del segundo es a lo sumo $q_J^2$, pues las listas de cobros certifican el evento de premio alto. El cuarto falla a lo sumo con probabilidad $q_M$. Para el tercero basta (Excursión-breve), ya que $D\ge9r_0$ y $|x|,|y|\le D+r_0$. Juntando (Niveles-breves) y la cota inferior de (Costos-breves), la probabilidad de fallo en 2, 3 o 4 es a lo sumo $C' e^{-d' N_{\lambda_0}}p_{\gamma J}$, reduciendo $d'$ si es necesario. Por Markov su probabilidad condicional dado el exterior es $\le p_{\gamma J}/4$ salvo una excepción exterior $\le\sigma^a/2$.

En 5 basta elegir la fila de entrada por redondeo hacia el interior del desplazamiento característico. Se cubre $K_1$ con $O(1+R/R_t)$ celdas y se usa (Puentes) en ambas ventanas de cada celda ampliando el radio propio por una constante. Como $B_t/B\le C'\sigma^\theta$, con un orden de momento suficientemente grande el fallo cuesta menos que cualquier potencia prefijada de $\sigma$, incluyendo el fallo de acceso para $S$ grande. Por Markov la probabilidad condicional de este fallo es $\le1/4$ salvo otro costo exterior $\le\sigma^a/2$. En todo otro exterior la asociación en los relojes del núcleo da probabilidad condicional $\ge3p_{\gamma J}/4$ para la intersección de 1 y 5, pues los dos requisitos son crecientes. Descontando 2, 3 y 4 queda $\ge p_{\gamma J}/2$, acotada inferiormente por una constante positiva según (Costos-breves) y las cotas de $N_l$ a $\sigma$ fija. Los requisitos 3 y 4 también se pueden exigir en una losa original ordinaria, antes del reemplazo, con costo de fallo menor que cualquier potencia prefijada de $\sigma$.


## Efecto en los ganadores y en el perfil

Escribamos $h_-(x)$ y $h_+(y)$ para las alturas centradas y **divididas por $B$** en los dos cortes de la losa original, con la misma ancla. Es decir, antes de dividir se agrega $ri-ju$ en fila $i$ a tiempo $u$ y se resta una misma constante, de modo que la propagación usa $U$. Supongamos
$$
  |h_-(x)-b|\le Cw(x),\qquad |h_+(y)-b|\le Cw(y)
 \tag{Dos-cortes}
$$
con una misma constante $b$. Para una lista de premios posteriores $P$, permitiendo prohibiciones por valor $-\infty$, sea $F=\max_y(h_+(y)+P(y))$ finito. Exigimos
$$
                h_+(y)+P(y)\ge F-C\qquad(|y|\le r_0).
 \tag{Salida-cercana}
$$

Reemplacemos los relojes de $K_0$ obteniendo los cinco éxitos. Permitamos además una variación de la entrada de norma supremo $\le1$ en estas unidades. La trayectoria de 1 asegura un valor hacia el destino de $P$ de al menos $F+\gamma J-5C-1$, ya que en el núcleo $w\le 2^{3/4}$. Una trayectoria que evita el núcleo ya era posible sin cambios de cobros y da a lo sumo $F+1$. Para una visita con punta exterior a $K_1$ se usa (Desvío) y $P(y)\le F-h_+(y)$ y se obtiene menos que $F+1$. En las puntas de $K_1$ el aporte sin el premio de la losa es a lo sumo $F+14C+1$ porque $11^{3/4}<7$. Por tanto todo ganador visita $K_0$, tiene ambas puntas en $K_1$ y satisface
$$
          U\ge\gamma J-19C-2\ge J .
 \tag{Ganador-relleno}
$$
Para cualesquiera dos listas que cumplan (Salida-cercana), dos ganadores en el mismo relleno cobran alguna marca en común por 2. Las conclusiones sobre ganadores se entienden para máximos alcanzados, como ocurre en las aplicaciones de cono finito.

Exijamos ahora 3 y 4 también antes del reemplazo. Para la entrada **sin variar**, el cambio de todo el perfil de salida tiene norma supremo a lo sumo
$$
                              M+14C .
 \tag{Cambio-perfil}
$$
Hacia cualquier fila, si el nuevo ganador evita $K_0$ no hay aumento. Si visita y alguna punta es exterior a $K_1$, el valor tras el cambio es menor que $h_+(y)$ por (Desvío) y (Dos-cortes). En las demás visitas sirve 4. Para la disminución, si $y$ es exterior a $K_1$ un ganador original evitaba el núcleo por el mismo cálculo en la losa original. Para $y$ en $K_1$ basta 5 y (Dos-cortes). La evolución por máximos contrae la distancia supremo. Así para varias sustituciones en losas disjuntas en tiempo se suman estos costos en unidades físicas usando en cada estimación la entrada original.

