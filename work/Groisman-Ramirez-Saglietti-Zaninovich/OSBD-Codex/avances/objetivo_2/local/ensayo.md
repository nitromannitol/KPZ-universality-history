# Localizar al mismo tiempo una posición y un valor

## 1. Premios en dos caras

El objetivo de estas notas es pasar de la aproximación browniana a las probabilidades de cada entero. Para poder multiplicar las cancelaciones de Fourier de varias losas, primero necesitaremos excluir dos caminos disjuntos que den valores casi iguales. La precisión requerida en el exponente de [anticoncentración](../anticoncentracion.md) supera $1/2$.

Suponemos (CU) en un compacto interior con margen. Conservamos $c=v'(\rho)$, $B_S=\sigma S^{1/3}$, $W_S=\tau S^{2/3}$, $\sigma^3=\chi^2v''/2$, $\tau=2\sigma^2/\chi$. El precio de un camino, centrado en sentido físico, es su número de cobros más $\rho\Delta i-v(\rho)\Delta t$. Los precios impuestos en los dos extremos se suman por separado. Usamos el ensayo a razón fija de [anillo](../saltos/anillo.md), ahora con una restricción de valor en lugar de los dos pares disjuntos. Los resultados a densidad fija que se usan incluyen (Paisaje) del tomo II. La traslación en el continuo es la del [tomo VI](../transiciones/trasladar.md), adaptación de [eje, 76](../../../eje/avances/76_traslacion_de_la_hoja.md). Ningún error que exija $T/k\to\infty$ interviene aquí.

Para $0<\lambda<1/2$ trabajamos en las dos franjas temporales
$$
             [-1,-\lambda^3],\qquad [\lambda^3,1]
$$
en unidades de duración $S$, centrando la fila por una recta determinista de velocidad $c$ y dividiendo su desvío por $W_S$. Las alturas se dividen por $B_S$. En las dos fronteras exteriores damos precios deterministas sobre sendas listas no vacías de filas en $[-D,D]$, $D=\lambda^{-\xi_0}$. Escribimos $F_1,F_2$ para los precios óptimos, incluyendo esos datos, hasta cada fila en la frontera interior respectiva. En la segunda franja se maximiza desde la fila de consulta hasta la lista terminal. Se usa $-\infty$ sin acceso. Las dos mallas interiores se identifican con la coordenada transversal real por redondeo al entero más próximo en filas físicas con empate hacia abajo, como en [anillo §1](../saltos/anillo.md).

Para cada $\epsilon>0$ fijo, se puede tomar $\xi_0>0$ suficientemente pequeño y después $\lambda$ suficientemente pequeño para que, si $S\ge S_0(\lambda)$ y $I=[-2D\lambda^2,2D\lambda^2]$, se tenga para todo $z\in\mathbb R$
$$
 \boxed{\displaystyle
 \mathbb P\left\{
 \begin{array}{l}
    \sup_I F_1+\sup_I F_2\ge z-2D\lambda,\\
    \sup_{|v|\le1}(F_1(v)+F_2(v))\le z+2D\lambda
 \end{array}
                       \right\}\le \lambda^{3-\epsilon}.}
 \tag{ValorAnillo}
$$
La estimación es uniforme en los precios, listas, pendiente y traslación. Se acepta también un umbral y dos listas dadas por datos independientes de ambas franjas.

## 2. Dos costos en el paisaje

Primero consideramos dos hojas parabólicas independientes de duración $a=1-\lambda^3$, la segunda traspuesta. La ley de la traspuesta en el continuo es la misma por [Dauvergne y Virág, (14.2)](https://arxiv.org/pdf/2104.08210#page=108). Tomamos datos semicontinuos superiores de máximo real en $[-D,D]$. En este apartado $K$ denota cantidades acotadas por $CD^C$ con grados fijos que pueden crecer de una cota a otra, eligiendo $\lambda$ pequeño según $\xi_0$ para que $D\ge 1+\log(1/\lambda)$. Usamos costos de fallo $\le C\lambda^{10}$ con exponentes mayores cuando hace falta.

Por [contacto §2](../saltos/contacto.md), aplicando los comparadores estacionarios en cada hoja sobre $[-1,1]$, la oscilación de cada $F_j$ en $I$ es $\le K_1\lambda$ salvo ese costo. Tomamos $\xi_0$ suficientemente pequeño para tener $I\subset[-1/2,1/2]$. En las dos hojas, aplicamos además (DosLados) de [horizonte §4](../campo/horizonte.md) con centro cero y el mismo margen de fallo como en aquel cálculo de contacto. Hacia la izquierda y hacia la derecha cada incremento desde cero de $F_j$ mayoriza un movimiento browniano de varianza dos con deriva negativa de módulo $\le K_2$. Los cuatro movimientos se toman independientes antes de pedir el éxito. Se usan los incrementos hacia atrás del comparador superior y hacia adelante del inferior, con la independencia de (HuecoHorizonte), invirtiendo las coordenadas de la segunda hoja si es necesario.

Pongamos $L=F_1+F_2$. Las desigualdades de (ValorAnillo) y el éxito implican para $w=K_3\lambda$ con $K_3$ suficiente
$$
       |L(0)-z|\le w,\qquad
                    \sup_{|v|\le 1}\big(L(v)-L(0)\big)\le w .
 \tag{PosicionValor}
$$
El costo de la **segunda** condición sola, aun con margen $2w$, es $\le K\lambda^2+C\lambda^{10}$. En efecto en cada dirección un browniano de varianza cuatro y deriva $-d$, $0\le d\le2K_2$, debe tener máximo $\le 2w$ hasta tiempo uno. La fórmula por reflexión para el browniano con deriva da cota $C(1+d)w$ y se multiplican las dos probabilidades.

## 3. La traslación que conserva los incrementos

Para cobrar la primera condición conjuntamente basta usar el intervalo de comparación $[-1/4,1/4]$ en (PosicionValor). El costo de la segunda condición sola sigue siendo el mismo por reflexión hasta tiempo $1/4$. Desde aquí nos referimos a las dos condiciones en ese intervalo.

Por escala y traslación de la primera hoja a duración uno, el intervalo de comparación pasa a tener longitud menor que uno y los soportes de consulta caben en una caja de radio $C(D+1)$. Situamos dentro de la caja con margen de tres unidades el intervalo de salida. Usamos [traslaciones §§1–3](../transiciones/trasladar.md) con parámetro $H=C_0(D+1)^3$, constante suficientemente grande, número de líneas $k=\lceil C_2 H\rceil$, y la aproximación browniana con $m$ líneas para $m$ suficientemente grande según $H$. En el núcleo cortado $Y_k$ podemos levantar todas las salidas consultadas por una constante $u$ en unidades originales de esta nota, con meseta de ancho uno y rampas de ancho uno a cada lado. En efecto en (MoverLineas) se suma a las primeras $k$ líneas el mismo incremento de altura $u/a^{1/3}$ con esa forma. El incremento telescopa desde antes de la rampa para todo camino admitido.

Con fallo $\le C e^{-cH}$ hay coincidencia de $Y_k$ con el núcleo original de $m$ líneas en la caja. En el conjunto de (PendientesLineas), para cada evento del núcleo cortado y de la otra hoja independiente la probabilidad de su imagen al trasladar es por lo menos su probabilidad inicial en ese conjunto por
$$
                      \exp[-C(Hu+k u^2)]\ge c_0>0
                                      \quad (0\le u\le 1/H)
$$
por (CostoTrasladar), con constantes uniformes en $m$. Aquí se levanta sólo la primera hoja. La condición de incremento de (PosicionValor) es invariante para el núcleo cortado y $L(0)$ sube exactamente $u$.

Ensayamos ambas condiciones con márgenes estrictos $3w/2$ en el núcleo cortado. Trasladamos ese evento bueno por múltiplos de $4w$ en $[0,1/H]$. Las imágenes son disjuntas y están todas en la condición de incremento con margen $3w/2$ para el mismo núcleo cortado. Al sumar y volver al núcleo de $m$ líneas sin corte se tiene
$$
 \mathbb P_m\{\text{ambas con márgenes estrictos }3w/2\}
    \le C H w\,\mathbb P_m\{\text{incremento con margen }2w\}
                                           +C(1+Hw)e^{-cH}.
$$
El miembro izquierdo ahora también se refiere al núcleo sin corte. Se pasa por abiertos a la izquierda y por cerrados a la derecha, usando [DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309#page=3) para el núcleo de $m$ líneas y que los supremos con precios fijos son continuos en la norma uniforme. Por §2 se obtiene para (PosicionValor) la cota $K\lambda^3+C\lambda^{10}$, tomando $\xi_0$ pequeño.

## 4. Volver a dos franjas de relojes

Fijados $\lambda,\xi_0$, se procede como en [anillo §2](../saltos/anillo.md). Se restan los máximos de los datos y se desplaza $z$ por la misma suma. Por compacidad de hipógrafos se extraen límites de los dos datos, de la pendiente y del umbral en la recta ampliada. Por (Paisaje), la independencia y el control de acceso en compactos, las dos evaluaciones redondeadas convergen en ley a las de §2 uniformemente en $[-1,1]$ a lo largo de esa subsucesión. Los máximos individuales de $I$ y el de la suma están ajustados. Un umbral infinito da probabilidad tendiente a cero. Para uno finito se pasa por cerrados al evento de la referencia. Con los grados fijos de §2–3 elegimos $\xi_0$ suficientemente pequeño para que la probabilidad límite sea $\le\lambda^{3-\epsilon}/2$ para todo $\lambda$ suficientemente pequeño. Esto prueba (ValorAnillo) con la uniformidad enunciada. Se ha usado convergencia a razón fija, sin pagar una tasa del límite al paisaje.
