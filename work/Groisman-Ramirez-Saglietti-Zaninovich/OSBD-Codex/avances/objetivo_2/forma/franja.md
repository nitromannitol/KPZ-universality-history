# Máximos dentro de una franja y oscilación de equilibrio

**Sin (CU).** Sean $z$ una pendiente interior, $c_z=v'(z)$, $j_z=v(z)$. En el equilibrio ordinario ponemos
$$
 X_z(t)=h_{\lfloor c_z t\rfloor}(t)-h_0(0)
               +z\lfloor c_z t\rfloor-j_z t,\qquad
 U_z(T)=1+\sup_{0\le t\le T}\mathbb E|X_z(t)|.
$$
Las versiones con cualquiera de los dos redondeos y las traslaciones a cualquier punta tienen la misma cota con constante uniforme por (GradExp). Las constantes en toda la nota son uniformes en compactos de pendientes interiores. Se usa [DifusivoLibre](difusivo.md) para la parte espacial.

Para una franja determinista de $0\le t\le T$ que en cada tiempo tiene por sección las filas $|i-c't-b|\le R$, $0\le c'\le1$, $R\ge1$, sea $P_z$ la parte positiva del supremo de
$$
              Z_z(\pi)=H(\pi)+z\Delta i-j_z\tau
$$
entre trayectorias contenidas, de duración $\tau\le T$ y **tiempo final fijo** $T$, sin fijar ninguna de las dos filas. El máximo vacío tiene parte positiva cero. Vale
$$
    \boxed{\qquad
       \mathbb P\{P_z>x(U_z(T)+\sqrt R)\}\le C e^{-d x},
                  \qquad x\ge0 .
    \qquad}
 \tag{FranjaLibre}
$$
Vale también fijando el tiempo inicial en vez del final. El radio controla el tamaño del soporte de las listas que se utilizarán. No se exige que el centro se mueva a la velocidad $c_z$.


## 1. Un tránsito desde una lista localizada

Tomemos una lista determinista $A$ de soporte viable no vacío en un intervalo de longitud $\le 2R+6$. Escribimos $A_s$ para la propagación hacia atrás durante $s$ **sin restricción**, $V_z(A)=\mathbb E\max_i(A_i+h_i)$ para la entrada ordinaria anclada en $h_0=0$, y
$$
                    M_s=V_z(A_s)-V_z(A)-j_zs .
$$
Es la martingala de [oscilación](oscilacion.md). Para toda $s\le T$ vale
$$
               \mathbb E M_s^+=\mathbb E M_s^-
                    \le C(U_z(T)+\sqrt R) .
 \tag{ListaFranja}
$$
En efecto, a relojes fijos, $V_z(A_s)$ es la media de $\max_i(A_i+h_i(s))$ desde una entrada ordinaria independiente. Con $m=\lfloor c_zs\rfloor$, $V_z(A)+zm$ es la media de $\max_i(A_i+h_{i-m}(0))$ en esa entrada. Al restar se puede acotar el módulo por la esperanza condicional del máximo de
$$
             |h_i(s)-h_{i-m}(0)+zm-j_z s|
$$
sobre las filas del soporte. Al promediar los relojes, se usa una fila de referencia para el tránsito y las dos oscilaciones espaciales de los extremos, de primera norma $\le C\sqrt R$ por (DifusivoLibre). No se necesita una comparación de alturas en la fila aleatoria que realiza el máximo.

## 2. Recortar la lista y volver a empezar

Se comienza a tiempo final con precio $z i$ en todas las filas de la sección ampliada a radio $R+2$, y $-\infty$ en las demás. Leemos hacia atrás sólo caminos que permanezcan en la franja ampliada. Así obtenemos listas $\widehat A_s$ que en cada marca realizan la actualización inversa restringida a la sección, y al salir una fila del intervalo la eliminan. Una fila recién incorporada entra con $-\infty$ hasta que exista un camino. Se eligen las secciones continuas por la derecha en el tiempo de lectura, lo que no quita ningún camino de la franja original por la ampliación. Los instantes deterministas de cambio de las secciones son casi seguramente distintos de los de las marcas. Si se pierde todo el soporte, la lectura termina y el valor posterior es $-\infty$.

Mientras hay soporte, la variable
$$
                   Y_s=V_z(\widehat A_s)-j_z s
$$
sólo puede subir en una marca. Su salto positivo es a lo sumo $j_z$ por comparación con la misma marca sin restricción desde la lista actual y (UnDestino) de [conectores](conectores.md). Además $Y_0\le C\sqrt R$ por (DifusivoLibre), restando en la media la altura corregida de cualquier fila fija de la sección.

En una parada $\sigma\le T$ antes de la pérdida de soporte, la ganancia posterior de $Y$ desde su valor en la parada está dominada por la martingala sin restricción desde la lista actual, que bajo los relojes aún no revelados tiene la ley de §1. Es la propiedad fuerte de Markov y la monotonía de la propagación inversa. Por Doob para la parte positiva y (ListaFranja), la probabilidad condicional de subir alguna vez en lo que resta por $2C(U_z(T)+\sqrt R)$ es a lo sumo $1/2$. Después de cada subida de esa magnitud se repite el argumento y el exceso por salto es acotado. De aquí la cola exponencial para el máximo de $Y$, incluyendo el valor inicial. Por Jensen, $V_z(\widehat A_s)$ domina el máximo de $\widehat A_s(i)-zi$ sobre las filas, es decir el premio con el precio de los avances. Se obtiene (FranjaLibre). Se permiten los límites de valores en un corte, justo antes o después de una marca.

Si se fija el inicio, se invierten el tiempo y el signo de la fila como en [oscilación §3](oscilacion.md). En la lista invertida la llegada puede diferir de la negación del origen en una fila. Durante la trayectoria, entre dos marcas consecutivas la fila de la lista invertida corresponde a la de la siguiente marca en el sentido original, mientras que en la original corresponde a la anterior. Difieren en a lo sumo una fila al corregir el signo, también en las dos puntas. La lista vertical vacía se incluye. Por tanto se amplía una fila la franja reflejada y se paga a lo sumo $|z|$ en el precio. Esto da la otra orientación de (FranjaLibre).

