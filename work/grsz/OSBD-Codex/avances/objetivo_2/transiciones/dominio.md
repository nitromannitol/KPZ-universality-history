# Control de incrementos en la primera coordenada de la hoja

## 1. Parámetros y comparación

Sea $T$ grande, con las convenciones de [tubos](tubos.md) y $P=D_T$ o $P=R_1$. La variable $x$ corre por los nodos en OSBD y por toda la recta en la referencia. Aquí $y$ puede tomarse en el continuo para la referencia. Fijamos $A_0\ge1$ constante, y para enteros $p,H$ con $p\ge1$, $H$ grande y $pH\le\log T$ ponemos
$$
           L=A_0(pH)^{1/3},\qquad \rho=e^{-H}.
$$
Se usará una constante $\epsilon_0>0$ suficientemente pequeña y la condición reforzada $pH\le\epsilon_0\log T$. Usamos la letra $\rho$ sólo en esta parte como distancia de resolución, manteniendo $r_0$ para la pendiente.

Para cada $K>0$ fijo, escogiendo $\epsilon_0$ suficientemente pequeña hay una realización de $P$ junto con cuatro movimientos brownianos bilaterales estándar $\mathcal B_j$, de los que no se exige independencia mutua, tal que con probabilidad de fallo $\le C_K e^{-KpH}$ todos los precios son finitos en la caja $|x|,|y|\le L$ y
$$
 \begin{split}
  |P(x;y)-P(x';y)|
       &\le C_K L |x-x'|+
             C_* \sum_{j=1}^4|\mathcal B_j(x)-\mathcal B_j(x')|+\rho^2
 \end{split}
 \tag{ControlHoja}
$$
simultáneamente allí. Se puede tomar $C_*$ independiente de $K$. Para la referencia se puede omitir $\rho^2$.

**Prueba.** Usamos la inversión de listas y los dos comparadores de [módulo §1](../cuantitativo/modulo.md). Tomamos en los relojes reflejados perfiles ordinarios de pendientes $r_\pm=r_0\pm M L T^{-1/3}$ para $M$ fijo suficientemente grande según $K,A_0$. Como en (ModuloCaja), el control de los orígenes para los dos destinos extremos y el acceso simultáneo dan, salvo costo $Ce^{-d M^3 L^3}+Ce^{-dT}$, la comparación de **todos** los incrementos de cada una de las dos listas invertidas mediante los dos perfiles estacionarios de salida. Aquí el ajuste de las ventanas por una fila se absorbe en el margen de $M$. En efecto (TuboLosa) en cada pendiente se usa a nivel $c_0 M^2 L^2$ con $c_0$ fijo pequeño por (CU). Las correcciones de centrado por pendiente son a lo sumo $C M L |x-x'|$ en las unidades de la fórmula. Tomar el máximo de las dos listas requiere sólo el mayor módulo de los incrementos. La comparación no usa unión sobre la caja en el primer término de probabilidad.

Se obtienen a lo sumo cuatro perfiles en la variable $x$ por los signos y los dos anclajes, con orientación de las filas invertida. En cada caso el perfil centrado por la pendiente propia y anclado en $x=0$ es el de equilibrio ordinario a $r_\pm$ a tiempo fijo, medido en las unidades originales de $r_0$. Por (PerfilPotencia) de [perfil](../tasas/perfil.md) y el argumento de acoplamiento de [entrada §2](../cuantitativo/entrada.md), se puede acoplar a
$$
                      \frac{\sqrt{\chi(r_\pm)\tau}}{\sigma}\,
                                  \mathcal B_j(x)
$$
con distancia uniforme truncada en uno de media $\le C T^{-a}$ en $[-L,L]$ para algún $a>0$ independiente de $M$ a $T$ suficientemente grande. Se puede usar la dualidad en los $2n+1$ sitios, $n=\lceil \tau L T^{2/3}\rceil$, pagando $C\sqrt L$ al volver a las unidades de la fórmula. La inversión de las posiciones y un cambio de signo preservan la ley browniana. Se conservan las dependencias entre perfiles y los relojes por desintegración. Los coeficientes están acotados por una constante en el compacto ampliado. Fijado $M$, se elige $\epsilon_0$ con $(K+2)\epsilon_0<a$. Por Markov el costo de un error mayor que $\rho^2/2$ en alguno de los perfiles es entonces $\le C e^{-KpH}$. Se obtiene (ControlHoja).

Para la referencia se fijan $p,H$ y se pasa al límite $T'\to\infty$ en la prueba discreta en una dirección interior fija. Se extrae una ley conjunta de la hoja, por (Paisaje), y los cuatro brownianos, por ajuste marginal. El error de acoplamiento de perfiles puede hacerse tender a cero a $p,H$ fijos, y el fallo de los cruces tiene la cota uniforme anterior. Las desigualdades cerradas para listas finitas se pasan con redondeos hacia el interior y con acceso de probabilidad tendiente a uno como en [tubos](tubos.md). Por agotamiento y continuidad se obtiene el enunciado para todo el compacto.


## 2. Anticoncentración con una caja creciente

Para listas finitas deterministas de parejas $(x_i,y_i)$ de nodos en $[-L,L]^2$ y bonos reales $a_i$ deterministas arbitrarios, bajo las mismas restricciones,
$$
 \sup_z\mathbb P\{\max_i(P(x_i;y_i)+a_i)\in[z,z+h]\}
     \le C(1+L)^2 (h+T^{-1/3})^{1/2},\qquad h\ge0 .
 \tag{IntervaloGrande}
$$
En la referencia se quita el término $T^{-1/3}$ y se admiten posiciones reales en cualquier radio finito $B\ge1$ con factor $C(1+B)^2$ y $C$ independiente de $B$. La misma cota con factor $C(1+B)^2$ vale si las puntas están en $[-B,B]$ con $1\le B\le L$.

En OSBD partimos cada eje en intervalos de lado uno. Para cada par de intervalos no vacío de la lista usamos (Intervalo) de [anticoncentración §§1 y 8](../anticoncentracion.md). Primero trasladamos al origen la fila de referencia de la celda inicial, y para la dirección usamos el desplazamiento entre los centros de las celdas, ya en filas físicas y sumando el avance central de la losa, dividido por $T$. Se ha cambiado la velocidad en $O((1+L)T^{-1/3})$, admisible en la ampliación compacta, con pendiente dada por la inversa de $v'$. En las unidades del nuevo par de centros las dos celdas tienen radios acotados. Las diferencias de centrado se incorporan en los bonos deterministas y la longitud del intervalo en unidades originales es $\sigma T^{1/3}h$. Basta la unión sobre las parejas de celdas, pues alguna da el máximo si éste es finito. En la referencia se pasa por (Paisaje) para cada lista fija redondeada sobre una sucesión de redes más finas con sus bonos, con acceso de probabilidad tendiente a uno. Se usa un intervalo abierto ampliado en ambos extremos y se hace decrecer la ampliación a cero. Esto no requiere que la lista tenga tamaño uniformemente acotado en las aplicaciones.

## 3. Oscilaciones en cada pieza de una partición

En una partición finita en intervalos $e$ de $[-L,L]$ fijada de antemano, escribimos $d_e$ para la longitud de un tramo y
$$
          W_e=1+\sum_{j=1}^4\frac{\operatorname{osc}_e\mathcal B_j}
                                            {\sqrt{d_e}}+
                               \frac{\operatorname{osc}_e B_e^0}{\sqrt{d_e}},
$$
con $B_e^0$ puentes brownianos de varianza dos de cero a cero en los tramos, independientes entre sí y de todo el acoplamiento anterior. Para alguna $\lambda>0$ y $C<\infty$, para cualquier sublista determinista $\mathcal E$,
$$
         \mathbb E\exp\left(\lambda\sum_{e\in\mathcal E} W_e^2\right)
                                      \le C^{|\mathcal E|}.
 \tag{Oscilaciones}
$$
Para cada movimiento por separado las oscilaciones normalizadas en intervalos disjuntos de interiores son independientes y tienen la ley de la oscilación browniana en un intervalo unitario. Esto incluye las dos ramas del browniano bilateral por la independencia de los incrementos orientados. Las oscilaciones de los puentes tienen también colas gaussianas uniformes por la representación mediante la resta de la cuerda. Se usa el cuadrado de una suma acotado por el número de términos por la suma de cuadrados y Hölder entre las familias. No se ha condicionado la ley en el éxito de (ControlHoja).

