# La escala difusiva si hay precio extremo finito

Proposición condicional para el estudio de D07. En toda la nota se supone $r_*<+\infty$. No se presupone ni siquiera el signo. Se usan [frente accesible](critica_colas.md) §§1–5 y la aproximación por rectas del [capítulo 07](../prueba/07_encaje.md) §1, antes de (CU). Todas las probabilidades son ordinarias, con extremos deterministas o bajo los supremos simultáneos indicados.

## 1. Enunciado

Fijamos $r=r_*$, $v=v(r)=r+\beta$. En el plano de relojes del [capítulo 01](../prueba/01_modelo.md) usamos coordenadas de exploración inversa, de modo que se comienza en el destino físico y cada avance aumenta $x$ en uno. El intervalo tiene duración $t$ y un camino de premio $W$ tiene exceso
$$
            Z=W+r\Delta x-vt.
$$
Su máximo sin fijar el extremo de la exploración desde $x$ es $W_t^x(r)-vt$. En esta notación el precio libre del texto principal es $W_t^0$.

**Proposición.** Para $C<\infty$ fijo y todo orden finito $p\ge1$,
$$
 \left\|\max_{|x|\le C\sqrt t}
          |W_t^x(r)-vt|\right\|_p=o(\sqrt t).
 \tag{Recta-extrema}
$$
El mismo enunciado vale para la media sobre la entrada de equilibrio con los relojes fijos, compensada por su altura inicial media en cada destino. Hay un $A<\infty$ fijo y un $p_0>0$ tales que para cada $\epsilon>0$, a partir de un horizonte que puede depender de $\epsilon$,
$$
 \mathbb P\{\exists\ \text{camino con }
          x(0)\in[0,\sqrt t],\
          |x(t)-t|\le A\sqrt t,\
          Z\ge-\epsilon\sqrt t\}\ge p_0.
 \tag{Paso-extremo}
$$
Se puede exigir además que $|x(u)-u|\le A\sqrt t$ en todo $0\le u\le t$, agrandando $A$. Las dos estimaciones se refieren al verdadero máximo con las conexiones permitidas, no a un premio con piso en cero.

## 2. Aplanamiento espacial de la recta

En una losa común de duración $t$ desde el pasado, escribamos $X_t^z$ para el campo de gradientes desde la recta de precio $z$, y $U$ para el estado superior en el corte final. Para $s<r$ interior,
$$
 \mathbb E |X_t^r(0)-U_0|
    \le 2(r-s)+\mathbb E|X_t^s(0)-\xi_0^s|
$$
por el orden de las entradas, la conservación de la media de las rectas y la identificación de $U$ en el acoplamiento de los equilibrios crecientes $\xi^s$. A $s$ fijo la última media tiende a cero por (Desde-recta). Se envía después $s\uparrow r$.


Para todo $C$ fijo,
$$
          \mathbb E \max_{|x|\le C\sqrt t}
                  |W_t^x(r)-W_t^0(r)|=o(\sqrt t).
 \tag{Plano}
$$
En efecto las diferencias en el corte son sumas de gradientes centrados. Sustituir $X_t^r$ por $U$ cuesta a lo sumo la suma de los errores absolutos en la ventana, con media $o(\sqrt t)$. Para $U$ se usa la ley ergódica con media determinista $r$, pues es función equivariante de las filas de relojes. Las sumas parciales centradas máximas divididas por la longitud de la ventana tienden a cero casi seguramente. Las dominan los promedios de valores absolutos, uniformemente integrables por truncamiento.

## 3. Techos en una celda

Para $t\ge1$ sean $l=\lfloor\sqrt t\rfloor$ y
$$
    X_t = t^{-1/2}\max_{0\le x< l}\{W_t^x(r)-vt\}.
$$
Para todo $\lambda>0$,
$$
                  \limsup_{t\to\infty}\mathbb E e^{\lambda X_t^+}<\infty .
 \tag{Techo-extremo}
$$
Esta cota no paga un factor $l$. Prolongamos hacia el inicio de la exploración, con relojes independientes, por una duración $2l$ desde la fila cero. La probabilidad de poder alcanzar todas las filas del intervalo es la de tener alcance al menos $l-1$, acotada inferiormente por una constante positiva. En ese evento los premios extra son no negativos y la contribución de precio por la conexión es al menos $-|r|l$. Así para todo $z$,
$$
  c\,\mathbb P(X_t>z)
     \le \mathbb P\{ W_{t+2l}^0(r)-(t+2l)v >
                    z\sqrt t-(|r|+2|v|)l\}.
$$
La estimación (Recta) de 01 para el signo positivo, usando la media a lo sumo $(t+2l)v$, da una cota $C\exp[-c'\min(z^2,z\sqrt t)]$ para $z$ mayor que una constante. Da (Techo-extremo) para todo $\lambda$ fijo a $t$ suficientemente grande.


Para $A\ge2$ fijo sea $X_t(A)$ el mismo máximo restringiendo a finales con $|x(t)-t|\le A\sqrt t$, con valor $-\infty$ en vacío. Afirmamos que
$$
     \mathbb P\{X_t(A)>\epsilon\}\longrightarrow0
                    \quad(\epsilon>0).
 \tag{Sin-ganancia}
$$
Toda conexión con los extremos indicados se puede exigir confinada en $|x(u)-u|\le R\sqrt t$ con error en probabilidad a lo sumo $C/(R-A-2)^2$ para $R>A+2$. Para el lado positivo se usa la punta más rápida desde $l$. Para el negativo se usa desde el extremo final izquierdo $\lfloor t-A\sqrt t\rfloor$ la punta más rápida en el otro sentido. La monotonía de los alcances permite extremos intermedios cualesquiera. En cada caso la punta es un Poisson de tasa uno con origen trasladado y con el signo del avance correspondiente. Se aplica la desigualdad maximal de segunda norma a sus desviaciones durante $t$.

Si la probabilidad de ganar $\epsilon$ no tendiera a cero se tomaría una subsucesión donde estuviera separada de cero, y luego $R$ fijo para que la versión confinada tuviera probabilidad al menos $p>0$. Replicamos $m$ veces la franja mediante traslaciones en múltiplos enteros de $\lceil(2R+4)\sqrt t\rceil$. Las restricciones se leen con marcas disjuntas, incluyendo los dos sitios de cada avance. Con probabilidad al menos $1-(1-p)^m$ hay una ganancia en alguna de las franjas. Por (Plano) a $m,R$ fijos, $W_t^0(r)-vt$ supera $\epsilon\sqrt t/2$ con límite inferior en probabilidad al menos $1-(1-p)^m$. Eligiendo $m$ arbitrariamente grande se obtiene probabilidad tendiente a uno. Es imposible, pues la variable dividida por $\sqrt t$ tiene media no positiva y varianza acotada por (Recta). Por ejemplo, la desigualdad unilateral de Chebyshev deja la probabilidad separada de uno.

En particular, por (Techo-extremo), para cada $\lambda>0$ y $A$ fijo,
$$
                   \mathbb E e^{\lambda X_t(A)^+}\longrightarrow1.
 \tag{Exceso-extremo}
$$


## 4. Un viaje largo fuerza cruces locales casi sin pérdida

Tomamos $N$ losas de duración $t\ge4$ a $t$ fijo. Usamos en cada corte $jt$ el entero
$$
   k_j=\left\lfloor \frac{x(jt)-\lfloor jt\rfloor}{l}\right\rfloor,
   \qquad k_0=0,\qquad V=\sum_{j<N}|k_{j+1}-k_j|.
$$
El camino óptimo a la última fila de la exploración inversa en duración $Nt$ tiene $k_N\ge-N$ con probabilidad tendiente a uno cuando $N\to\infty$, por Poisson. En ese camino el exceso total dividido por $N\sqrt t$ tiende a cero en probabilidad por (Extremo), pues $t$ queda fijo en este límite.

Como en [frente accesible](critica_colas.md) §4, existe $Q$ fijo para el cual con probabilidad tendiente a uno todos los caminos con tal extremo cumplen $V\le QN$. En detalle, para cada celda de cada losa se toma el desplazamiento $P$ de la punta rápida desde la fila superior de inicio de la celda. La parte positiva del incremento de $k$ se acota por $3+(P-t)^+/l$, que tiene momento exponencial acotado uniformemente a parámetro uno. En una lista determinista las losas dan variables independientes. Si $k_N\ge-N$, entonces $V$ es a lo sumo dos veces la suma de las partes positivas más $N$. El número de listas con $qN\le V<(q+1)N$ es a lo sumo $[C(q+2)]^N$ por signos y composiciones. Aplicando Chernoff a la lista fija y sumando la serie desde $q=Q$ suficientemente grande se obtiene la afirmación. Así se pagan a lo sumo $C_Q^N$ listas.

Fijemos $\delta>0$. Para $t$ suficientemente grande, con probabilidad tendiente a uno al crecer $N$, en cada camino cuya lista tiene $V\le QN$ se cumple
$$
            \sum_{j<N}(Z_j)^+\le\delta N\sqrt t ,
 \tag{Poco-exceso}
$$
donde $Z_j$ es el exceso de la pieza de la losa $j$.

Para verlo sea $H$ un entero grande por elegir. Cuando $|\Delta k|\le H$ el final está en la ventana de $X_t(H+3)$ por traslación a la fila inferior de comienzo de la celda. Hay a lo sumo $QN/H$ de los otros pasos y para ellos se usa $X_t$. Estas dos clases son deterministas dentro de la lista fijada. Sea $M_\lambda$ una cota para (Techo-extremo) válida a $t$ grande. La probabilidad de fallo de (Poco-exceso) se acota por
$$
 \left[C_Q e^{-\lambda\delta}
       M_\lambda^{Q/H}\,\mathbb E e^{\lambda X_t(H+3)^+}\right]^N .
$$
Se toma $\lambda$ grande según $Q,\delta$, después $H$ grande según $\lambda,Q,\delta$ y sólo al final $t$ grande por (Exceso-extremo). Se obtiene una base menor que uno.


Tomamos $\delta=\epsilon/10$. En el óptimo más lejano, con probabilidad tendiente a uno, la suma de las partes negativas es a lo sumo $2\delta N\sqrt t$. En al menos la mitad de las losas se cumplen a la vez $|\Delta k|\le4Q$ y $Z_j\ge-\epsilon\sqrt t$. Usando $A_0=4Q+3$, sean $p_t=\mathbb P(X_t(A_0)\ge-\epsilon)$. Por unión sobre los itinerarios y las sublistas de losas, el evento de existencia de tal lista tiene probabilidad a lo sumo
$$
                     C_Q^N 2^N p_t^{N/2}.
$$
Se usó la independencia para las sublistas deterministas, antes de seleccionar un solo camino. Así para todo $t$ suficientemente grande, $p_t\ge(2C_Q)^{-2}$. La cota de confinamiento en §3 permite además restringir a $R$ fijo independiente de $\epsilon$ reduciendo ese piso a la mitad. Queda probado (Paso-extremo).

## 5. Centro y normas

Repetimos la replicación de §3 con el último ensayo confinado. Para cada $\epsilon>0$, primero con $m$ fijo y luego con $m$ creciente, (Plano) implica
$$
       \mathbb P\{ W_t^0(r)-vt<-2\epsilon\sqrt t\}
                                   \longrightarrow0.
$$
Sea $Y_t=(W_t^0(r)-vt)/\sqrt t$. Tiene varianza acotada y media no positiva. La última cota impide que la media tienda a $-\infty$ en una subsucesión. Por tanto $Y_t$ está acotada en segunda norma y su parte negativa tiende a cero en media. La media no positiva obliga a la misma conclusión para la parte positiva. La estimación (Recta) de 01 da cotas uniformes de todo momento para la variable centrada en la esperanza y ya se controló esa esperanza. Así hay convergencia a cero en toda norma fija.

Para el máximo en una ventana se tiene primero la convergencia en primera norma por (Plano). El techo en toda norma fija se obtiene recubriendo por un número acotado de celdas de §3. Para el piso prolongamos la exploración desde cualquier $x$ en el intervalo $[-C\sqrt t,C\sqrt t]$ hasta un mismo sitio $y=\lceil C\sqrt t\rceil$ en duración $u=(2C+3)\sqrt t$. Basta el alcance desde la punta izquierda, por monotonía. El fallo cuesta $C'e^{-d\sqrt t}$ y aun en fallo todo exceso máximo es al menos $-|v|t$ por permanencia. En éxito todos son al menos el exceso máximo desde $y$ en el intervalo restante menos $|r|(2C\sqrt t+1)+|v|u$, por concatenación. Esto acota la parte negativa del mínimo en norma $p$ por $C_p\sqrt t$ para todo $p$ fijo y $t$ suficientemente grande. Por interpolación queda (Recta-extrema).


**Entrada promediada.** Para cada destino sea $\widehat W_t^x$ la media de la altura sobre la entrada $U$ del pasado, fijando los relojes de la losa y restando la altura inicial media en el sitio del destino. Con el precio $r$,
$$
  \widehat W_t^x\ge W_t^x(r),\qquad
  \mathbb E\widehat W_t^x=vt.
$$
La primera desigualdad es Jensen y la segunda es invariancia con flujo $v$. Se obtiene la conclusión puntual en primera norma. La oscilación en primera norma se controla por la suma espacial centrada de $U$ en el corte final como en §2, ahora usando esperanza condicional. Los momentos del exceso puntual divididos por $\sqrt t$ están uniformemente acotados por el argumento de [04](../prueba/04_listas.md) §1. Su prueba usa únicamente el primer momento del equilibrio. Para el techo de toda la celda se repite la prolongación de §3. Dada la conexión a cada fila, se concatena antes de promediar la entrada y se resta la diferencia de anclas medias, a lo sumo $|r|l$ en módulo. El piso ya se tiene por Jensen. Se sigue el mismo máximo en toda norma fija para la entrada **promediada**, sin aseverar integrabilidad de orden mayor de $U$.

## 6. Consecuencias y límite de la prueba

En la función libre a precio $a=r+\delta$, con $\delta\ge0$, sean $M_t$ los avances del camino de mayor alcance (ley de Poisson de media $t$) y $m_t(a)$ cualquier número de avances óptimo con ese precio. Tenemos
$$
  W_t^0(a)\le W_t^0(r)+\delta M_t .
$$
En sentido inverso, para cada $p$ fijo,
$$
  \|W_t^0(a)-tv(a)\|_p
       \le (C_p\delta+o(1))\sqrt t
 \tag{Más-precio}
$$
con constante y error independientes de $\delta\ge0$. La primera cota da el techo. Por (Paso-extremo) hay una probabilidad fija de que desde alguna fila de la celda se alcance un exceso a precio $r$ al menos $-\epsilon\sqrt t$ con $|\Delta x-t|\le(A+1)\sqrt t$. En el precio $a$ el exceso es entonces al menos $-(\epsilon+(A+1)\delta)\sqrt t$ porque $v(a)=v+\delta$.


Tomamos una sucesión de copias del ensayo confinado trasladadas a las celdas que empiezan en $-k\lceil(2A+4)\sqrt t\rceil$, $k=1,2,\ldots$. Con $A$ suficientemente grande y común, se leen en regiones disjuntas. El índice $K$ del primer éxito satisface $\mathbb P(K\ge k)\le(1-p_0)^{k-1}$ para todo $t$ suficientemente grande según $\epsilon$. Para el $x<0$ del ensayo exitoso usamos el orden de los gradientes desde las dos rectas,
$$
 W_t^0(a)-W_t^x(a)\ \ge\
        W_t^0(r)-W_t^x(r)-\delta|x|.
$$
En efecto en coordenadas físicas el segundo destino es $-x>0$ y la diferencia de alturas desde la primera fila a la segunda, en ese orden de resta, es una suma de gradientes. La corrección por diferencia de anclas es $-a|x|$. Se escogió el lado de las réplicas para que el orden dé esta desigualdad.

Como $|x|\le C K\sqrt t$, la pérdida a cobrar por la parte de $\delta$ tiene norma a lo sumo $C_p\delta\sqrt t$. La norma de la oscilación de la recta de precio $r$ en la celda seleccionada respecto al centro $vt$ es $o(\sqrt t)$. Se aplica Hölder con orden $2p$ sobre $K=k$, (Recta-extrema) por traslación de la celda y la suma geométrica de $\mathbb P(K=k)^{1/(2p)}$. No hay independencia de la selección y los valores. Dejando después $\epsilon\downarrow0$ se obtiene (Más-precio). El evento y las variables de esta prueba son además comunes a todos los $\delta$.

Para $\delta>0$,
$$
       0\le\delta(M_t-m_t(a))
           \le W_t^0(r)+\delta M_t-W_t^0(a).
$$
Así para cualquier $\delta_0>0$ y todo $p$ finito
$$
 \sup_{a\ge r+\delta_0}\|M_t-m_t(a)\|_p
                         \le(C_p+o_{\delta_0}(1))\sqrt t .
 \tag{Retraso}
$$
Por las dos puntas rápidas de §3 los caminos óptimos de estos precios se pueden por tanto restringir a distancia $O_{\mathbb P}(\sqrt t)$ de la recta de velocidad uno, con cualquier orden de cola. La cota es simultánea porque los avances óptimos no decrecen con el precio, aplicando la comparación de dos máximos y sumando.


También hay una sucesión determinista $\delta_t\downarrow0$ para la cual los óptimos desde la propia fila cero al precio $a_t=r+\delta_t$ satisfacen simultáneamente para cada $p<\infty$
$$
      \|M_t-m_t(a_t)\|_p=O_p(\sqrt t),\qquad
      \|W_t^0(a_t)-\delta_t m_t(a_t)-vt\|_p=o(\sqrt t).
 \tag{Paso-fijo}
$$
Aquí $O_p$ en una norma significa que la constante puede depender del orden $p$. Se hace decrecer $\delta_t$ por mesetas tan largas que para cada entero $p$ el error de (Más-precio) y el de (Recta-extrema) sean $o(\delta_t)$ en las unidades normalizadas. Se usan (Retraso) en su desigualdad previa a tomar norma y la cola del Poisson.

La pérdida $vt-r M_t-F_t$ en el extremo exacto aún puede ser positiva. Que el extremo de (Paso-fijo) esté a distancia de orden $\sqrt t$ no lo hace idéntico a la punta. En particular no se ha probado aquí $\beta t-\mathbb E F_t=o(\sqrt t)$ ni se ha demostrado la finitud de $r_*$.

