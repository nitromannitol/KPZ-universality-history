# Probabilidad de casi empate en una franja

**14 de diciembre de 2026. Objetivo B.** Usamos las unidades de [307]. Probamos una cota de anticoncentración condicional, uniforme aun cuando el margen absoluto a resolver sea una sola unidad reducida, es decir $M$ de altura física. Los caminos pueden tener restricciones arbitrarias fuera de la región de prueba, determinadas por el exterior.

Adaptamos las líneas 3–84 de `../avances/auditoria_kpz/prueba/35_franja.md`, ee89d1bd3f7bf513, consultadas el 14 de diciembre, con revisión favorable en `lecturas/covarianza.md`, f49d843d9751a4e1, §§1,3. Las únicas entradas cuantitativas que usaremos son [287] y [307]. En particular se prescinde de las comparaciones de masas y de cualquier estimación del interior a un precio físico que dependa de $M$.

## 1. Pasos moderados

Fijemos una fracción $\zeta$ en un compacto de $(0,1]$. Dividimos una losa determinista de duración $\zeta T$ en $m$ pasos de duración $s=\zeta T/m\ge s_0$. En los $m+1$ cortes se usa la misma malla transversal de ancho $R_s$ con traslación determinista arbitraria. Hay $J$ fijo con la propiedad siguiente. Salvo probabilidad
$$
                  C N e^{-d m},                                    \tag{1}
$$
todo camino de la losa que parta de una de $N$ celdas iniciales prescritas y tenga $Z\ge-m B_s$ verifica en al menos $m/2$ pasos
$$
      |a'-a|\le J,\qquad Z(\pi_{\rm paso})\le J B_s ,               \tag{2}
$$
siendo $a,a'$ los índices inicial y final en ese paso, en tiempo físico. Se evalúa el cobro del tramo efectivo.

Escribimos $U(a,a')$ para el máximo del paso entre esas celdas, dividido por $B_s$. Por [307, (2)] y la oscilación al menos $(|a-a'|-1)R_s$, existen $k,\lambda>0$ tales que
$$
 V(a,a')=(U(a,a')+2k|a-a'|)^+,\qquad
                      \mathbb E e^{\lambda V(a,a')}\le C .
$$
El vacío da cero en $V$. Por independencia entre pasos y Markov exponencial en un itinerario de índices, la probabilidad de alguno con
$\sum (V-k|a-a'|)>C_0m$ está acotada por
$$
                  N\left(C e^{-\lambda C_0}
                        \sum_{h\in\mathbb Z} e^{-\lambda k|h|}\right)^m.
$$
Esto da (1) con $C_0$ grande. En éxito el piso en $Z$ implica $\sum k|a-a'|\le (1+C_0)m$ y $\sum V\le (1+2C_0)m$. Tomando $J$ suficientemente grande resulta (2).

## 2. Ganancia por una caja

Para cada paso y celda de partida $a$, tomamos durante ese paso la caja $Q$ de radio $D_0R_s$ alrededor del centro transversal de la celda. Sea $E_Q$ el evento de que cada sitio de partida en $a$ pueda conectarse con cada sitio final en cualquier celda $|a'-a|\le J$ con premio $Z\ge(J+1)B_s$ y permaneciendo en la caja. Existen $D_0,s_0<\infty$ fijos tales que para $M$ suficientemente grande y $s\ge s_0$,
$$
                             \Pr(E_Q)\ge p_0>0.                    \tag{3}
$$
Es un evento creciente por adición de marcas y sólo usa la caja, pues se cobra en la fila de la cara posterior en tiempo físico. Se pide contención de los dos lados de cada marca.

En los dos cortes interiores de tercios se toman las filas más próximas al centro transversal. En los tercios exteriores los premios de los enlaces óptimos con el punto interior correspondiente son todos $\ge-KB_s$ con probabilidad al menos $1/2$ a $K$ fijo grande por [287], acceso y [307, (1)]. En el tercio intermedio el premio entre los dos puntos alcanza $(2K+J+1)B_s$ con probabilidad acotada inferiormente por [307, (5)–(6)]. El umbral dividido por $B_{s/3}$ está acotado, y el umbral es $o(s)$ uniformemente. Concatenando se tiene la exigencia de (3) salvo la contención, por independencia. Por [307, (2)] la probabilidad de algún camino de tal premio desde $a$ que salga del radio dado es $\le C e^{-dD_0}$, lo que permite fijar el radio.

## 3. Umbral determinado por el exterior

Fijemos una franja transversal determinista de radio $D R_T$ en la losa, $D>0$ fijo. Dado su exterior, sea $L$ el máximo de premios con permanencia en ella durante la losa. Se permiten entradas, salidas, restricciones conjuntas en ambas puntas y tramos anteriores o posteriores, fijados o evaluables con el exterior. Se exige que dentro de la franja en esa losa cualquier enlace sea admisible entre los mismos sitios, y se paga $Z$ por el enlace. Se conserva $-\infty$ en el vacío. Basta que el problema sea medible y se admite cualquiera de los dos sentidos de lectura. El exterior puede incluir aleatoriedad adicional independiente de todos los relojes.

Sea $z$ real dado por el exterior. Para $m$ suficientemente grande según $D,\zeta$ y $s\ge s_0$, la probabilidad condicional dada esa información de las dos exigencias simultáneas

- $L\le z$,
- existe un competidor de valor $>z-B_s$ que atraviesa la losa dentro del tercio central de la franja y cumple (2) en al menos $m/2$ pasos,

es a lo sumo
$$
 \boxed{\displaystyle C\sqrt{(1+D R_T/R_s)/m}
                \le C_{D,\zeta} m^{-(1/2-\Theta)} .}              \tag{4}
$$

En efecto consideramos la familia $\mathcal Q$ de cajas de §2 para todas las celdas que tocan el tercio central, en cada paso. Sus elementos quedan en la franja por [307, (1)], y su cantidad es $\le C m(1+D R_T/R_s)$. En la ley condicional pongamos $F=\{L>z\}$ y
$$
                      W_Q=\mathbf1_{E_Q}/\Pr(E_Q)-1 .
$$
Sea $A_Q$ el suceso de las dos exigencias con un competidor que cumple (2) en el paso de $Q$ y parte en ese paso desde su celda. Si ocurre $A_Q$, un reemplazo del interior de $Q$ por una realización de $E_Q$ da $F$ casi seguramente. Basta sustituir todo el tramo del paso, que podía salirse de la caja, por una conexión que aumenta su premio al menos en $B_s$. Los demás pasos no cambian.

Revelando también el resto de la franja fuera de $Q$, si $A_Q$ tiene probabilidad positiva en la caja entonces $E_Q$ implica $F$ allí por Fubini, de modo que la esperanza de $\mathbf1_F W_Q$ en la caja es la probabilidad de $F^c$, que domina la de $A_Q$. Si $A_Q$ tiene probabilidad cero se usa la asociación de ensayos crecientes de la caja. Para recordarla, en bits independientes vale por inducción condicionando en un bit, pues las dos medias condicionales crecen con él. El paso a Poisson es el de [307, §2] mediante retención y convergencia en segunda norma. Así, volviendo a la ley dada sólo la información exterior,
$$
 \sum_Q\Pr(A_Q)\le
     \mathbb E\left[\mathbf1_F\sum_Q W_Q\right]
         \le C\sqrt{\Pr(F)\Pr(F^c)\,\#\mathcal Q}.
$$
Se usa Cauchy–Schwarz centrando el indicador, (3) y que cada caja sólo puede solaparse con un número acotado de cajas de su mismo paso. En el evento de interés se cuentan al menos $m/2$ cajas distintas. Esto prueba (4). El error de (1) se puede pagar por separado en la ley ordinaria. No se condiciona en el control de itinerarios.

## 4. Margen mínimo

Para $0<b\le b_0$ y $b B_T\ge1$ se puede tomar
$$
 m=\lfloor c_* b^{-1/\Theta}\rfloor,\qquad
   s\ge s_0,\quad B_s>bB_T,\qquad m B_s/B_T\ge d_\zeta m^{1-\Theta}. \tag{5}
$$
En efecto $B_T\le C T^\Theta$, luego $m\le c_* C^{1/\Theta}T$, y $B_T/B_s\le C(m/\zeta)^\Theta$ por [307, (1)]. Se toma $c_*>0$ suficientemente pequeño y después $b_0$ pequeño para las condiciones sobre $m$. Todo es uniforme para $\zeta$ en el compacto fijado. Así (4) cuesta $C_{D,\zeta} b^{(1/2-\Theta)/\Theta}$ incluso para $b=1/B_T$. En altura física el margen mínimo de esta versión es $M$. $\square$
