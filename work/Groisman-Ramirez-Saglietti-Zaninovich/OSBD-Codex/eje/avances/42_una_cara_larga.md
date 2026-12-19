# Comparación con una sola cara larga

**13 de diciembre de 2026.** Lemas para los bloques de borde y los separadores de [40]. Se condiciona en una entrada arbitraria independiente del flanco largo. El objetivo es pagar sólo una potencia pequeña del cociente de escalas en unidades de la pieza. No se usa la anulación de los escalares de [34] en este paso.

## 1. Regla determinista de cobertura

Con las convenciones de [39], sea
$$
        \mathcal A_D=\{(x,y): f(x)+g(y)+p_0(x,y)\ge m-D\}.
$$
Si se puede cubrir este conjunto por $j$ rectángulos cerrados $I_i\times J_i$, ordenados y separados en **ambos** argumentos por huecos de longitud $\ge\sqrt D$, entonces
$$
          |\Delta(M_K(f,g)-b)_+|
                     \le j T(R,D)+\sum_{i=1}^j F(R_i),           \tag{1}
$$
donde $R_i\ge1$ abarca los dos intervalos del rectángulo y $R$ la ventana original, $D\le R^2$. Ésta es la regla sugerida en [revisión de 39, (R5)](revision_39.md). Damos el argumento para fijar también la convención en discontinuidades.

Omitimos los rectángulos que no tocan el conjunto. Retenemos $f,g$ sólo en las respectivas uniones de intervalos cerrados. Las alternativas retiradas se pueden escribir como
$$
          f_0(x)=\min\big(f(x),\,m-D-\max_y(p_0(x,y)+g(y))\big)
$$
y análogamente para $g_0$ con el $f$ original. Son semicontinuas superiores y junto con las retenidas dan el máximo original en cada perfil. No es preciso tomar la clausura de un conjunto abierto de puntos descartados que podría tener saltos de altura en su frontera. Se aplica (U) una vez. Todos los cruces entre rectángulos diferentes tienen desventaja $\ge D$ respecto del máximo global. Conservando un rectángulo que alcanza $m$, desprendemos un extremo distinto de él por (S). Para acotar la diferencia de la prueba del máximo de los dos grupos independientes basta la suma de las distancias básicas de ambos por [39, (5)]. Se cobra $F(R_i)$ para el desprendido y se repite el argumento en el otro, que contiene todavía el máximo $m$ y conserva los déficits de cruces. Se paga $T(R,D)$ cada vez y al final queda un rectángulo. Esto prueba (1) sin requerir acoplamientos con copias independientes de una sola ley.

## 2. Hipótesis sobre la cara

Sea $M$ un factor grande y $K$ un polilogaritmo en $M$, variable de línea en línea y con constantes según potencias de fallo y parámetros fijos. Se trabaja en un intervalo $I$ de longitud $\le K M^2$ con $R=\max(1,|I|, M^2)\le M^3$. La cara $A$ será una función semicontinua superior real acotada en $I$, aleatoria, independiente de la otra entrada $g$ con soporte en $I$. En el enunciado se puede condicionar en $g$. Suponemos un acoplamiento con $A^0$ y dos movimientos con los efectos siguientes, independientemente de $g$ o condicionalmente con las mismas cotas. Para toda potencia de fallo necesaria $a>0$, salvo probabilidad $\le C_a M^{-a}$, se tiene
$$
    \|A-A^0\|_\infty\le1,\qquad L\preceq A^0\preceq U,\qquad
    \text{donde }X\preceq Y\ \text{significa }Y-X\text{ no decreciente}.
                                                                    \tag{2}
$$
En ley de incrementos $L,U$ son movimientos de varianza dos con derivas de módulo $\le K/M$. Para cada sitio determinista $z$, $U(z-s)-U(z)$ y $L(z+s)-L(z)$ para $s\ge0$ en el dominio son movimientos independientes. La orientación se puede invertir reflejando el intervalo y las desigualdades. Las leyes e independencias se piden antes de imponer el acierto de (2). El acoplamiento puede depender de $a$. Las caras de [30, §1] reescaladas por $M$ en altura y $M^2$ en ancho verifican estas condiciones por (1)–(3) de esa nota si las ventanas de entrada y salida en sus propias unidades caben juntas en un intervalo de tamaño polilogarítmico, con número de filas suficientemente grande según $M$. También se pueden usar errores de probabilidad adicionales $o(1)$ con $M$ fijo haciendo crecer las alturas. El paso correspondiente se detalla en §6.

Fijemos $0<\alpha<1/10$, pongamos $D=M^\alpha$ y $S=D^2$. Sea
$$
        G(x)=\max_{y\in I}\{g(y)-(x-y)^2\},\qquad
                          m=\max_I (A+G).
$$
Este $G$ es continuo y finito. Cubrimos $I$ por celdas cerradas de longitud $S$ consecutivas, truncando la última. Una celda es activa si $\max_{\rm celda}(A+G)\ge m-D$. Consideramos grupos de celdas activas uniendo dos índices sucesivos de la lista si difieren en a lo sumo cuatro. Mostraremos

1. La esperanza del número de celdas activas es $\le M^{o(1)}$.
2. Salvo fallo arbitrario en potencias de $M^{-1}$, todos los grupos tienen diámetro a lo sumo $C D^6$. Además cada par de $\mathcal A_D$ para $f=A$ cumple $|x-y|\le C\sqrt D$.

El $o(1)$ es en el exponente al hacer grande $M$, uniforme en $g$. Basta tomar $M$ suficientemente grande para las comparaciones de potencias con $K$.
## 3. Cuenta de celdas activas

Elegimos en cada celda un representante $z_i$ donde $G$ es máximo, por ejemplo el menor de ellos. La elección es determinista dado $g$. Por (2) y reflexión, salvo fallo arbitrario,
$$
     |A(x)-A(y)|
                 \le K\big(\sqrt{1+|x-y|}+|x-y|/M\big)            \tag{3}
$$
en todo $I$, usando intervalos de extremos enteros ampliados una unidad. Así, si la celda $i$ es activa,
$$
               A(z_i)+G(z_i)\ge A(z_j)+G(z_j)-K_1 D
                               \quad\text{para todo }j.
$$
Para una condición necesaria se usa a la izquierda de $z_i$ la minoración por el movimiento $U$ hacia atrás, a la derecha la de $L$ hacia adelante, agregando el error dos de (2) al margen. Estos son dos movimientos independientes en varianza dos con deriva absoluta $\le K_2/M$. La excepción de comparación se paga después de calcular la probabilidad de esta condición necesaria para cada $i$ por separado.

Dividamos los representantes en listas deterministas de diámetro $\le M^2/(1+K_2)^2$ y separación mutua $\ge (K_1+3)^2 D^2$ dentro de cada lista. Bastan polilogarítmicamente muchas listas. En efecto se corta primero en intervalos de aquel diámetro y luego se usan clases de residuos del índice de celda con módulo $\lceil(K_1+3)^2\rceil+3$. En una lista, comparemos con los valores de un solo movimiento $B$ de varianza dos sin deriva, usando el primer sitio de la lista como origen. Si se usan las minoraciones desde $i$, para que $i$ sea máximo en la lista basta aumentar el valor en $z_i$ por $(K_1+2)D$ después de incorporar el margen dos. Este aumento aplicado a los movimientos de la condición necesaria convierte el evento necesario en un subconjunto del evento de máximo. La comparación de probabilidades es con el evento
$$
             E_i=\{B(z_i)+G(z_i)=\max_j(B(z_j)+G(z_j))\}
$$
para la lista. Para aclarar el cambio de ley, en los incrementos sucesivos entre representantes ordenados las dos minoraciones desde $i$ corresponden a gaussianas independientes con derivas de signo según el lado. La energía de las medias, suma de sus cuadrados divididos por las varianzas, es $\le C$ por la cota de diámetro. Al aumentar la altura de $i$ se modifican a lo sumo dos incrementos por una cantidad de módulo $(K_1+2)D$, con energía también acotada por la separación. Incluso si $i$ es la primera punta se usan sólo incrementos, pues el máximo relativo no cambia al trasladar en común. La densidad de esas gaussianas trasladadas respecto de las centradas tiene norma en $L^q$ a lo sumo $e^{Cq}$ por integración directa. Así
$$
          \Pr\{\text{celda }i\text{ activa}\}
               \le e^{Cq}\Pr(E_i)^{1-1/q}+C_a M^{-a}
$$
para $q>1$. Los $E_i$ suman probabilidad uno por la ausencia de empates entre sitios distintos. En una lista de $k$ representantes el costo total, salvo excepciones, es $\le e^{Cq}k^{1/q}$. Tomando $q=\sqrt{\log M}$ y $a$ grande se obtiene la primera conclusión.

## 4. Diámetro de los grupos

Si $(x,y)\in\mathcal A_D$, al compararlo con $(y,y)$ resulta
$$
                        |x-y|^2\le D+A(x)-A(y).
$$
Se usa (3) para obtener $|x-y|\le C\sqrt D$.

Si un grupo tiene diámetro $>C D^6$, contiene entre sus extremos un intervalo de longitud comparable con $D^6$ tal que en todo tramo de longitud $8S$ de su interior hay una celda activa completa. Basta una elección entre una familia polinómica de intervalos deterministas, por ejemplo a partir de la primera celda del grupo y con longitud $\lfloor D^4\rfloor S$, dejando al principio una celda de margen. En ese intervalo tomemos $k\asymp D^3$ pares de tramos deterministas de longitud $8S$, separados en cada par por distancia $D^3$ y con las envolventes de los pares disjuntas. Todos los máximos de $A+G$ en esos tramos deben estar en $[m-D,m]$.

En (2) se tiene $A^0=L+J$ con $J$ no decreciente y variación en el intervalo $\le K D^3$ salvo excepción arbitraria. En efecto se acota por el incremento de $U-L$ y se usa la cola de los dos movimientos sobre el intervalo, con $D^3\le M$. Por tanto en más de la mitad de los pares la variación de $J$ sobre la envolvente del par es $\le D$ para $M$ grande. En esos pares los dos máximos de $L+G$ deben distar a lo sumo $2D+2$. Los eventos relativos a $L+G$ son independientes entre pares, pues sólo usan los incrementos en sus envolventes. En cada par, al fijar los incrementos en los dos tramos, la diferencia de máximos es un traslado de la normal del hueco de varianza $2D^3$. La probabilidad es $\le C D^{-1/2}$. Por la unión sobre subconjuntos de pares, la necesidad anterior cuesta $\le 2^k(C D^{-1/2})^{\lfloor k/2\rfloor}$. Esto y la unión polinómica dan la segunda conclusión. No se usó independencia entre $J$ y $L$.
## 5. Consecuencias para la distancia y el centro

Supongamos las pruebas (B), (U), (S) de [39] a los diámetros usados en $I$, con
$$
                    \rho<\alpha/6,\qquad h\ge20(p+2)/\alpha .
$$
Se exige que las leyes de los núcleos se conserven al condicionar en $A,g$. Entonces para umbrales $b$ cualesquiera, incluso elegidos con los dos perfiles,
$$
        \mathbb E_{A,g}\big|\Delta(M_K(A,g)-b)_+\big|
                           \le e\, M^{6p\alpha+o(1)} .            \tag{4}
$$
En efecto, salvo las excepciones anteriores, construyamos un rectángulo por grupo. Para la entrada usemos la envolvente de sus celdas, para la salida la ampliación de esa envolvente por $C\sqrt D$ de cada lado intersecada con $I$. Los huecos son $\ge\sqrt D$ en ambos lados para $M$ grande, y $R_i\le C'D^6$. Todos los pares competitivos están cubiertos. En (1) $T(R,D)\le C e M^{3p-\alpha h/2}\le C e M^{-5}$ y $F(R_i)\le C_p e M^{6p\alpha}$. Se usa §3 en esperanza. Para las excepciones de §4 o (2) basta (B) con $R\le M^3$. Esto prueba (4). Si la cara larga procede del lado derecho, se puede invertir el orden de lectura, transponiendo las dos coordenadas y reflejándolas si corresponde. Las tres pruebas y el argumento de cobertura son invariantes con esta transformación.

También se puede trasladar sólo el núcleo de una de las leyes, sumándole $a_0+a_1(y-x)$ con $E=|a_0|+|a_1|\le1$. Supongamos la cota de una sola ley [39, (4)] con $\rho_0\le\rho$ y $H_*\ge20(p+2)/\alpha$. Entonces el costo adicional en el lado izquierdo de (4) es
$$
                                  \le C E\, M^{\alpha/2}.         \tag{5}
$$
En efecto, en el suceso (3) y $\|K-p_0\|\le D$, para un maximizador antes o después del cambio se obtiene por comparación con $(y,y)$
$$
            (x-y)^2\le A(x)-A(y)+2D+|a_1||x-y| .
$$
Basta por tanto $|x-y|\le C\sqrt D$. La desigualdad Lipschitz de la prueba positiva y la evaluación de la diferencia en los dos máximos dan (5) en el suceso. En el complemento se usa $E(1+R)$ y la probabilidad de fallo. No se requiere una estimación de la pendiente distinta de $E\le1$.

## 6. Lectura con un cociente fijo y alturas crecientes

Si en §2 y (3) las excepciones tienen un término adicional $o(1)$ con $M$ fijo, los resultados (4) y (5) tienen errores adicionales $o_M(e)$ y $o_M(E)$ al crecer las alturas de las franjas. Con $M$ fijo se usó un número finito de sitios y la cota básica incondicional, de tamaño $\le M^{3p}e$, o la de cambio de centro de tamaño $\le E(1+M^3)$.

En particular, si se aproxima el perfil de la cara en la norma uniforme con error que tiende a cero en probabilidad para cada $M$ fijo, basta que la comparación (2) se tenga para el perfil aproximante con un error menor o igual que $1/2$, o exacta en el caso browniano. Se pasa al acoplamiento con (2) por desintegración de las leyes y unión de excepciones, preservando la independencia de la entrada opuesta. Esto sólo pide una aproximación sin tasa para los perfiles en un compacto fijo. Cuando un perfil no es continuo debe justificarse la medibilidad de los acoplamientos que se usen, por ejemplo conservando sus hipógrafos y sus aproximantes continuos.

Así para $\alpha$ suficientemente pequeño con $6p\alpha<1/4$ la pérdida en la comparación es a lo sumo $M^{1/4}$ para $M$ suficientemente grande antes del paso a alturas grandes. En unidades de una franja con escala vertical $M$ veces mayor que la pieza, el costo en (4) es entonces $\le e M^{-3/4}$ más un término $o_M(e)$. La ley de la cara y las ventanas siguen siendo hipótesis del resultado.
