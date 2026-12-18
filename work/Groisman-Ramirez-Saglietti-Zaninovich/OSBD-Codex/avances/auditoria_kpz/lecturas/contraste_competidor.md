# Competidor local y cajas crecientes

Contraste de [N369](franja_lineal.md) con [N371](../alternativas/trasladar_paisaje.md), 15 de diciembre de 2026. Lectura del agente principal, que escribió N361 y N371. N369 es de otra lectura interna de IA. El inventario de versiones fija fechas y SHA-256. Se comprueba por separado el argumento local, con la estimación de N361 para una caja fija.

## 1. Segunda potencia de la profundidad a tamaño fijo

Para el intervalo invertido en [DOV v7, (34)](https://arxiv.org/pdf/1812.00309v7#page=30) basta la ley marginal. Todos los tiempos físicos en juego son positivos para $n$ grande con $x,z$ fijos y el empalme invertido tiene longitud $2xn^{-1/3}$. La coordenada inicial de los movimientos libres al comenzar ese intervalo desaparece en cada incremento. Cada camino de primera pasada es una forma lineal con coeficientes en incrementos de líneas distintas o intervalos disjuntos, de norma euclídea $\sqrt{2x}$ en la representación gaussiana normalizada. Al discretizar, el número de caminos no figura en la constante de Lipschitz del ínfimo.


La concavidad logarítmica reforzada se usa para la densidad de malla, sin suponerla para el ínfimo exponenciado. En el punto medio queda la ganancia de $d^2/8$ por la gaussiana y se necesita $|\lambda|\sqrt{2x}d/2$. La diferencia tiene máximo $\lambda^2 x$. El transporte por cuantiles en cada sección positiva es válido para las tres funciones con el soporte poliédrico convexo común de §1, incluso tras proyectar sobre las coordenadas restantes. Tras elevar al cuadrado y pasar a mallas densas el momento de la diferencia independiente queda dominado por $\exp(2x\lambda^2)$. Esto da la cola bilateral indicada por N369 con denominador $8x$.

La propiedad de suma en (32) de DOV basta para que la probabilidad de estar a menos de $\epsilon\sqrt k/2$ del centro supere $1/2$ en el orden de límites requerido. Se compara con una copia independiente en el evento de buena aproximación para esa copia. En la resta de dos centros la ganancia es $2\sqrt{2k}(\sqrt{X'}-\sqrt X)+O(1)$, donde $X'>X>0$ quedan fijos. Por Portmanteau para las hojas en el cerrado y sexto momento se paga $O(k^{-3})$. Es suficiente para el segundo momento truncado. También podrían usarse directamente las colas de un punto de [DOV, teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15).


## 2. La comparación con una sola coordenada distinta

La caja que se eleva se toma primero con extremos iniciales en $[1,2]$ y destinos en $[0,1]$. Si el destino rival es anterior a $-1$ en la escala de la hoja, a $n$ suficientemente grande según su compacto aún queda después de todas las entradas y no toca la rampa. Si está después de $2$, la ganancia vale menos el nivel al incorporarse a las primeras $k$ líneas, que es no positivo con ese signo. El óptimo de la caja que se eleva obtiene $h$ y el conjunto de óptimos del extremo permanece igual. Para conservar las imágenes disjuntas se necesita esto último, no una afirmación de igualdad del conjunto de óptimos rivales.

El precio del traslado en §2 es independiente de la ubicación del rival porque la perturbación tiene derivada nula fuera del intervalo fijo, es cero en ambos extremos del intervalo de observación y no rompe el orden. En la desigualdad de masas $G_n$ está contenido en $E_n$. Para hacer tender $n$ a infinito no se requiere un coste de franja uniforme en la posición rival en esta etapa. Por separado ambas leyes marginales límite no tienen átomos. Esto justifica la condición de continuidad de ambos sucesos. El paso por el límite del segundo momento se usa sólo después de restringir a $k\le m$, por lo que vale (C).


## 3. Precio de un competidor lejano y veredicto

En $|R|\ge|P|$, con las notaciones de N369, el factor $r((1+B_i)r-p-B_i y_i)$ es al menos $\kappa r^2-(1+\Lambda\sup_i|y_i|)|r|$, incluso si $r$ es negativo. El término cuadrático que se descuenta en la comparación con $(1-\delta)r$ no supera $\delta\kappa r^2$ incluida su escala. En el otro caso se usa $p$, que desempeña el mismo papel para la forma cuadrática, y la simetría de la hoja que intercambia extremos **y** cambia ambos signos. Los dos candidatos llevan el mismo nivel. La comparación con $h\le1$ obliga a $Z\ge c d^{7/4}$ después de fijar un radio inicial grande. La cota en todo el espacio se lee en [DOV, corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59), que se obtiene de la proposición 10.6 por suma sobre cajas diádicas. En este uso los tiempos duran entre dos constantes positivas. La probabilidad se estima en la ley completa. La desigualdad (C) se aplica al fijar los dos exteriores y se promedia antes de acotar el coste de competencia con una potencia del radio.

La suma converge para $m>4$ porque hay $O(d)$ cuadrados del mismo radio entero. El paso a una lista infinita es válido. Si el límite está en el intervalo semiabierto, todos los máximos parciales suficientemente grandes también lo están. En particular basta Fatou y no hace falta excluir átomos previamente para esa lista. La potencia para OSBD sigue por Markov en la norma $p$.

**Veredicto favorable** para N369 (FL) y su consecuencia condicional a N348. La construcción prueba la cota para el supremo con niveles. [N371](../alternativas/trasladar_paisaje.md) emplea una estimación diferente de profundidad y trata también mínimos y la ley conjunta con exteriores para una losa común.

