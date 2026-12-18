# Ganar en un paso dentro de una franja

Damos una prueba por covarianzas. Permite acotar la probabilidad de un casi empate **condicionalmente en el exterior** sin cambiar la ley de los relojes de toda la franja. Tomamos una losa de duración $S=\zeta T$, con $0<\zeta\le1$ fijo, dividida en $m$ pasos de largo $s=S/m\ge s_0$. Los pasos se numeran en tiempo físico. Usamos a cada corte la malla de celdas de ancho $R_s$ en coordenada transversal con una misma traslación. La posición en una celda se registra por su índice entero.

## Pasos moderados

Sea $U_{ab}$ el máximo del premio centrado dividido por $B_s$ en un paso desde la celda $a$ hasta la celda $b$. Por (Exceso-total) y la oscilación exigida $\ge |b-a|-1$ en esas unidades, para $k,\lambda>0$ pequeños se tiene
$$
  V_{ab}=(U_{ab}+2k|b-a|)^+,\qquad
                \mathbb E e^{\lambda V_{ab}}\le C .
$$
Tómese $V_{ab}=0$ cuando no hay acceso. Para todo itinerario $a_0,\ldots,a_m$, escribiendo $V_j$ para las consultas en los pasos sucesivos, se cumple simultáneamente
$$
         \sum_{j=1}^m(V_j-k|a_j-a_{j-1}|)\le C_0 m
$$
salvo probabilidad $C N e^{-d m}$ si hay $N$ posibles índices iniciales deterministas. En efecto, por independencia entre pasos aplicamos Chernoff a cada itinerario y sumamos en cada incremento con el factor $e^{-\lambda k|a_j-a_{j-1}|}$, tomando $C_0$ grande. Si una trayectoria tiene premio centrado en la losa $\ge-m B_s$, se deduce
$$
         \sum k|a_j-a_{j-1}|\le(C_0+1)m,\qquad
         \sum V_j\le(2C_0+1)m .
$$
Por tanto, con $J$ fijo suficientemente grande, al menos la mitad de sus pasos son moderados en el sentido
$$
               |a_j-a_{j-1}|\le J,\qquad Z_r(\pi_j)\le J B_s,
 \tag{Moderado}
$$
donde se pide la cota para el premio **efectivo** del paso $\pi_j$ de la trayectoria.

## Una caja de buena ganancia

Para cada paso y celda inicial $a$ hay una caja de radio fijo $D_0 R_s$ en coordenada transversal centrada en esa celda durante el paso. Sea $E_a$ el suceso de poder enlazar cada pareja desde $a$ hasta las celdas de índice $b$ con $|b-a|\le J$ sin salir de la caja y con premio centrado $\ge(J+1)B_s$. No se exige disjunción. Para todas las cajas
$$
                         \mathbb P(E_a)\ge p>0.
 \tag{Caja-alta}
$$
En efecto dividimos el paso en tres partes iguales. En los dos cortes interiores fijamos las filas más cercanas al centro transversal de $a$. Pedimos puentes desde todas las entradas hasta el primer punto y desde el segundo punto hasta todas las salidas. Por (Reloj), (Puentes) y acceso, con probabilidad al menos $1/2$ cada uno de esos puentes tiene premio óptimo centrado $\ge-K B_s$, con $K$ fijo. En el tercio central, independientemente, pedimos $(J+1+2K)B_s$ entre los dos puntos. La probabilidad está separada de cero por (Derecha), (Cociente-tasa) y (Reloj) al aumentar $s_0$. La razón del umbral a $B_{s/3}$ está acotada y el umbral es $o(s)$. Concatenamos. Por (Exceso-total) desde $a$, la probabilidad de algún camino con el piso de $(J+1)B_s$ que escape de radio $D_0 R_s$ se hace tan pequeña como se quiera al elegir $D_0$ grande. Queda (Caja-alta). El evento es creciente por adición y sólo usa marcas de la caja, pues los cobros se hacen en la fila física posterior.


## Covarianza de las cajas y un umbral

Para una colección determinista finita $\mathcal B$ de cajas de (Caja-alta) en los pasos, una por cada par de paso y celda que se incluya, sea $F$ un evento creciente en los relojes. Se admiten leyes condicionales dado el exterior de una región determinista que contiene todas esas cajas. En tal caso todas las probabilidades y esperanzas de esta cuenta son condicionales en ese exterior. Ponemos
$$
      p_Q=\mathbb P(E_Q),\qquad W_Q=\mathbf1_{E_Q}/p_Q-1
                   \qquad (Q\in\mathcal B).
$$
Para cada $Q$ sea $A_Q\subset F^c$ un evento tal que, en toda realización suya, si se reemplaza el contenido de $Q$ por cualquier realización de $E_Q$, dejando fijo el resto, resulta $F$. Basta con que esto valga salvo nulos bajo el muestreo de la configuración y del reemplazo independiente. Entonces
$$
 \begin{aligned}
    \sum_{Q\in\mathcal B}\mathbb P(A_Q)
       &\le \mathbb E\left[\mathbf1_F\sum_{Q\in\mathcal B} W_Q\right]\\
       &\le C\sqrt{\#\mathcal B\,\mathbb P(F)\mathbb P(F^c)} .
 \end{aligned}
 \tag{Covarianza-cajas}
$$

En efecto, fijando todos los relojes fuera de $Q$, si $A_Q$ tiene probabilidad condicional positiva, $E_Q$ implica $F$ casi seguramente por la hipótesis sobre el reemplazo y Fubini. La esperanza condicional de $W_Q\mathbf1_F$ es entonces la probabilidad condicional de $F^c$. Para los otros exteriores la esperanza es no negativa por asociación dentro de $Q$. Esto prueba la primera línea tras reintegrar. En la segunda se usa Cauchy–Schwarz con el indicador centrado. La varianza de la suma es $\le C\#\mathcal B$ por (Caja-alta). En efecto sólo pueden solaparse cajas del mismo paso cuyos índices de celda difieran a lo sumo $2D_0+2$.


## Casi empate con testigo interior

Fijemos en la losa una franja transversal de radio $D R_T$, $D>0$ fijo. Sea $M_1$ un máximo sobre trayectorias que permanecen dentro de esa franja durante la losa. Se admiten premios en los extremos y restricciones en las trayectorias antes y después de la losa, fijados al revelar todos los relojes exteriores a la franja. Dentro de la losa toda conexión en la franja entre los mismos extremos está permitida. Se puede maximizar sobre extremos, incluso con una restricción conjunta, y en cualquiera de los sentidos de lectura. Se usa siempre $-\infty$ sin acceso.

Dado el exterior, sea $z$ un umbral real determinado por él. Consideremos la exigencia simultánea siguiente.

- El máximo $M_1$ es a lo sumo $z$.
- Existe una trayectoria admisible de valor $>z-B_s$ que cruza la losa en el tercio central de la franja con al menos $m/2$ pasos efectivos moderados.

La probabilidad condicional de la exigencia para $m$ suficientemente grande está acotada por
$$
            C\sqrt{\frac{1+D R_T/R_s}{m}}
                       \ \le\ C_{D,\zeta}m^{-(1/2-\Theta)} .
 \tag{Casi-empate}
$$
Se toman las cajas de los $m$ pasos cuyas celdas iniciales tocan el tercio central. Están en la franja para $m$ grande por (Reloj), y hay a lo sumo $C m(1+D R_T/R_s)$. En (Covarianza-cajas) usamos $F=\{M_1>z\}$. Para $A_Q$ exigimos las dos condiciones recién indicadas con un testigo que tenga en el paso de $Q$ un paso moderado desde su celda inicial. Al reemplazar se conecta entre los mismos dos sitios por la caja con aumento de al menos $B_s$ y se preserva el resto de la trayectoria, porque la caja pertenece sólo a ese paso. No es necesario que el paso original permaneciera en la caja. La trayectoria mejorada puede salir del tercio central, sin salir de la franja. Esto asegura $F$. Si la exigencia ocurre se cuentan al menos $m/2$ cajas distintas, lo que da (Casi-empate).

Es importante que no se condicione en ningún control geométrico usado para conseguir el testigo. Los errores de (Moderado) se pagan aparte, antes de revelar el exterior.

En particular para aumentar en más de $b B_T$, $b$ pequeño, podemos usar
$$
          m=\lfloor c_* b^{-1/\Theta}\rfloor,\qquad
          B_s>b B_T,\qquad
          mB_s/B_T\ge d_\zeta m^{1-\Theta}.
 \tag{Pasos}
$$
Por (Reloj) basta que $c_*>0$ sea suficientemente chico según $\zeta$ y los compactos, y que $s\ge s_0$. Esta última condición se cumple a $b$ fijo para $T$ grande y se puede imponer simultáneamente para $b B_T\ge1$ reduciendo $c_*$ porque $B_T\le C T^\Theta$. En las aplicaciones puede elegirse el mismo $c_*$ para fracciones $\zeta$ recorridas en un compacto de $(0,1]$.

