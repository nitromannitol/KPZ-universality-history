# Sustitución localizada con un paso común

**Marco.** Se trabaja bajo (CU), localmente en la pendiente, con $R=S^{2/3},B=S^{1/3}$ y $S$ grande. El centro espacial de la prueba es determinista, en la coordenada transversal de [coronas](coronas.md). Los relojes de una losa de duración $t=\alpha S$ son inicialmente ordinarios. Dentro de ella sea $K_0$ la franja de radio $rR$, $0<r<1$ fijo, y $K_1$ la de radio $10rR$ con igual centro. Usamos $x,y$ para las posiciones en la entrada y salida respecto del centro. Visitar una franja incluye estar en ella en una de las dos posiciones de un salto.

Esta prueba y la recuperación posterior usan la idea de reconocer en el óptimo modificado el lugar de la sustitución, también presente en [eje, 94, §§4–5](../../eje/avances/94_minoracion_de_la_perdida_por_intervalos.md), versión consultada el 13 de diciembre de 2026. Allí se recupera una terna de filas con multiplicidad a lo sumo tres usando un óptimo que visita dos de ellas. La cota de reparación de las filas omitidas, que usa $\ell\to\infty$, no está disponible a densidad fija. Aquí usamos la intersección de dos óptimos impuesta por ocurrencia disjunta y el costo de una excursión transversal.

## 1. Lema de relleno

Fijemos $C\ge1$, $a>0$. Hay $J_1,M$ fijos tales que para todo $\alpha$ suficientemente chico existe $p>0$ con la siguiente propiedad para $S$ suficientemente grande. Se puede elegir determinísticamente $J\in[100(C+1),J_1]$ según los parámetros, el centro y $S,\rho$. Salvo un evento de probabilidad a lo sumo $\alpha^a$ en los relojes de la losa **exteriores a $K_0$**, resorteando sólo $K_0$ con su ley ordinaria se consigue con probabilidad condicional al menos $p$ que

1. Algún camino enteramente en $K_0$ tiene premio centrado al menos $1.2 J B$.
2. Entre las parejas de puntas en $K_1$ no hay dos caminos de premio centrado al menos $J B$ cada uno con listas disjuntas de cobros.
3. Todo camino que visite $K_0$ y tenga alguna punta fuera de $K_1$ satisface
$$
 \mathcal H<-10C B\left[(1+|x|/R)^{3/4}+(1+|y|/R)^{3/4}\right].
 \tag{Desvío}
$$
4. Entre las parejas de puntas en $K_1$ todos los premios centrados están acotados por arriba por $M B$.

Los radios se usan dentro de la losa y no incluyen información de las alturas. Se puede aumentar la constante $100$ del rango de $J$ por cualquier constante prefijada.

**Prueba.** Sea $p_l$ la probabilidad de un camino contenido en $K_0$ con premio $\ge l B$ y $q_l$ la de un camino con las puntas en $K_1$ al mismo umbral, sin la restricción interior. Para $l\ge1$ en cualquier lista fija finita, con $S$ suficientemente grande según $\alpha$ y la lista, y $\alpha$ suficientemente chico según dicha lista,
$$
 e^{-C_0 l^{3/2}/\sqrt\alpha}\le p_l\le q_l
             \le e^{-d_0 l^{3/2}/\sqrt\alpha},\qquad
                 q_l\le C_1 p_l .
 \tag{Costos}
$$
Aquí $C_0,d_0,C_1$ no dependen de la lista. En efecto, entre los sitios más próximos al centro en ambas puntas se aplica (Derecha) de [presión §5](presion.md) al umbral $l/\alpha^{1/3}$ en unidades de $B_t$. El desajuste de filas es a lo sumo uno. Para el límite superior se cubre la salida por $O(1+r\alpha^{-2/3})$ celdas de ancho $R_t$. En cada una se toma entrada libre. Se prolonga el ganador desde su celda hasta una fila fija por una losa independiente de duración $t$ con pérdida a lo sumo $C_K B_t$ con probabilidad condicional al menos $1/2$, como en (CeldaUna). El uso de (Sand) y (PresionFinal) en tiempo $2t$ con parámetro $\epsilon\sqrt{l/\alpha^{1/3}}/B_t$ da el exponente indicado, tomando $\epsilon$ pequeña y absorbiendo el costo de la unión al reducir $\alpha$.

Por (ModuloCamino), la probabilidad de algún camino de premio no negativo que comience en $K_1$ y tenga oscilación transversal mayor que $rR/4$ es a lo sumo $C_r e^{-d_r\alpha^{-2/3}}$. Se cubren las entradas por celdas de ancho $R_t$ y se usa parámetro $k r\alpha^{-2/3}$ pequeño en su factor $k$, absorbiendo el polinomio de la unión. Esto conserva el minorante anterior al exigir confinamiento en $K_0$. Además, en el complemento del fallo, se cubren las entradas de $K_1$ por un número acotado de intervalos de longitud $\le rR/2$. Desde cada uno, todos los caminos observados de premio no negativo están en una traslación entera de $K_0$ que se fija por el intervalo. Esto da $q_l\le C p_l+C_r e^{-d_r\alpha^{-2/3}}$, y por tanto la última desigualdad de (Costos).

El fallo de (Desvío) tiene el mismo mayorante $C_r' e^{-d'_r\alpha^{-2/3}}$. Para verlo, sea $b$ el índice de la celda inicial de ancho $R_t$ centrando la malla en el eje de las franjas, y $d$ el de la final. Para visitar $K_0$ con una de las dos puntas fuera de $K_1$ es necesaria una oscilación al menos
$$
               k'(r\alpha^{-2/3}+|b|+|d|)\,R_t .
$$
En unidades de $B_t$ la pérdida permitida para fallar (Desvío) es a lo sumo
$$
 C' \alpha^{-1/3}\left[1+\alpha^{2/3}(|b|+|d|)\right]^{3/4}
                   =o_\alpha(1)\,(r\alpha^{-2/3}+|b|+|d|)
$$
uniformemente. Con parámetro $k''(r\alpha^{-2/3}+|b|+|d|)$ y $k''$ suficientemente chico, (ModuloCamino) permite la unión sobre los dos índices.


Tomamos $\beta=1.2$, $l_0=100(C+1)$ y la lista $l_0,\beta l_0,\ldots,\beta^{N}l_0$. Como $\beta^{3/2}<2$, se fija $N$ de manera que para algún $J,\beta J$ consecutivos se satisfaga
$$
                     q_J^2\le e^{-d_1/\sqrt\alpha} p_{\beta J}
$$
con $d_1>0$ fijo. De hecho si fallara para todos, con $x_l=-\sqrt\alpha\log p_l$ tendríamos $x_{\beta l}>2 x_l-d_1-2\sqrt\alpha\log C_1$ en cada par. Se elige $d_1<d_0 l_0^{3/2}/4$ y luego $\alpha$ pequeño y se usa $d_0 l^{3/2}\le x_l\le C_0 l^{3/2}$, contradicción para $N$ fijo suficientemente grande. Se puede fijar $N$ por esas constantes antes de exigir (Costos). Tomamos $J_1=\beta^N l_0$ y $M$ suficientemente grande para que $q_M\le e^{-d_1/\sqrt\alpha}p_{\beta J}$, incluyendo $M$ en la lista de (Costos).

El fallo del segundo punto cuesta a lo sumo $q_J^2$ por [coalescencia §2](coalescencia.md). El primer suceso sólo usa $K_0$ y tiene probabilidad $p_{\beta J}$. La suma de probabilidades ordinarias de fallo de los otros tres puntos es a lo sumo $3 e^{-d_2/\sqrt\alpha}p_{\beta J}$. Por Markov sobre su probabilidad condicional de fallo dado el exterior, salvo probabilidad $\le6 e^{-d_2/\sqrt\alpha}\le\alpha^a$, el costo condicional sumado es $\le p_{\beta J}/2$. Basta tomar $p=\tfrac12 e^{-C_0(\beta J_1)^{3/2}/\sqrt\alpha}$.

## 2. Comparación determinista con el ambiente inicial

Sean $h_-,h_+$ las alturas centradas de entrada y de salida en el ambiente original, con la misma ancla. Supongamos que para una constante $b$
$$
 |h_-(x)-b|,\ |h_+(x)-b|\ \le C B(1+|x|/R)^{3/4} .
 \tag{Datos}
$$
Por claridad, si se usa $r<1$ se tiene $(1+10r)^{3/4}<7$. Consideramos una lista de premios posteriores $P$ en la salida y
$$
             F=\max_y(h_+(y)+P(y))\quad\text{finito}.
$$
Las prohibiciones en el futuro se permiten en la definición de $P$. Suponemos
$$
     h_+(y)+P(y)\ge F-CB\qquad(|y|\le r R).
 \tag{Salida}
$$
Se pueden aumentar las constantes de (Datos) y (Salida) antes de aplicar §1. Al rellenar la franja con los cuatro éxitos y variar la entrada en norma sup en a lo sumo $B$, cualquier ganador para la misma lista $P$ tiene ambas puntas en $K_1$, visita $K_0$ y su premio centrado en la losa es al menos $J B$. Para dos perfiles futuros con (Salida) y la misma entrada cambiada los ganadores cobran alguna marca común.

En efecto el camino de §1.1, entendiendo por ello el primer éxito del §1, da valor $\ge F+(1.2J-5C-1)B$ en el nuevo ambiente. Un camino que evita la franja sólo puede dar $F+B$. Cualquiera que la visite con una punta fuera de $K_1$ da menos por (Desvío), usando $P(y)\le F-h_+(y)$. Entre las puntas en $K_1$ el aporte fuera del premio de la losa es a lo sumo $F+(14C+1)B$. Por $0.2J\ge 20(C+1)$ se obtiene el umbral $J B$ y se aplica el segundo éxito.

Si se exige también (Desvío) y la cota superior $M B$ del §1 en la losa original y el éxito adicional de conexión inferior descrito abajo en la nueva, para la entrada **sin** variar el efecto de la sustitución sobre el perfil completo de salida es a lo sumo $(M+14 C)B$ en norma sup. En la dirección de aumento esto se sigue igual que antes, sin precio posterior. Para la disminución hay que conservar un candidato en el nuevo ambiente. Basta exigir en el éxito del §1 que para cada sitio de salida de $K_1$ haya un camino desde un sitio de entrada de $K_1$ con premio centrado $\ge-M B$. Para las salidas exteriores un ganador original evita la franja por (Desvío) y (Datos).

Verificamos que esta exigencia adicional es legítima, aumentando $M$ si hace falta. El suceso de disponer de esos caminos es creciente y tiene probabilidad tendiendo a uno al reducir $\alpha$ y tomar $S$ grande. Basta usar desde cada sitio de salida el desplazamiento característico redondeado hacia dentro de la ventana inicial. Por [G] (Todos) y acceso en $O(1+r\alpha^{-2/3})$ bloques de ancho $R_t$, el fallo es $O_{K,r,q}(\alpha^q)$ para cada $q$, para $S$ suficientemente grande según $\alpha,q$. Por Markov el costo **condicional** de ese fallo es a lo sumo $1/4$ salvo otra excepción exterior menor que toda potencia de $\alpha$. Por Harris en los nuevos relojes de $K_0$ la intersección de esta exigencia con el primer éxito tiene probabilidad condicional $\ge3p_{\beta J}/4$. Se pueden descontar los otros tres fallos como antes y reducir $p$ a la mitad. Las excepciones exteriores combinadas se mantienen por debajo de $\alpha^a$ eligiendo un exponente algo mayor antes. Así se obtiene el control de la disminución también. La contracción en norma sup permite acumular estas cotas para varias sustituciones en losas temporalmente disjuntas usando siempre las entradas **originales** en las estimaciones locales.

