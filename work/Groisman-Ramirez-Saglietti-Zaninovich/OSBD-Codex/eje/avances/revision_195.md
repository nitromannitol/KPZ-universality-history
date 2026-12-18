# Revisión adversarial de [195] · Confluencia en una sección fija

**13 de diciembre de 2026. Dictamen favorable bajo [194, (1)].** Revisé [195](195_confluencia_hasta_un_tiempo_fijo.md), versión 946e1a00c2b7, tomando [194, (1)](194_curvas_disjuntas_casi_optimas_en_dos_ventanas.md), versión 76c151e6ef29, como entrada en revisión separada. Verifiqué también los usos de [166, (1) y §4], [183, §§2–3], [188, §2] y [191, (1)]. No encontré una laguna en la deducción de (1)–(7) con sus rangos locales. Conviene repetir junto a (6) la restricción $d\le h^{2/3}$ del párrafo que la demuestra.

## 1. Momentos del número de curvas disjuntas

El suceso $N\ge m$, con $m$ entero, equivale a la existencia de una familia de $m$ curvas disjuntas, incluso si el supremo es infinito. La acción se puede comprobar en particiones racionales relativas y la separación de cada pareja de curvas continuas en el intervalo cerrado tiene mínimo positivo si son disjuntas. La proyección usada en [194, §1] da medibilidad en la completación.

Para $l=\lfloor m^{1/3}\rfloor$ se tiene $m/l^2\ge m^{1/3}$, de modo que $m\ge k^3$ basta tras asignar las puntas en las divisiones sin duplicarlas. Cada parte de longitud $1/l$ cabe en una ventana de radio $1/l$ con centro determinista. En [194, (1)] la duración es uno y el déficit total de las $k$ elegidas es cero. Se puede unir sobre los $l^2$ pares sin condicionar en la elección de la familia. Resulta
$$
 \Pr(N\ge m)\le C_k m^{-(k^2-5)/6}\log^{(k^2-1)/2}(2m).
$$
En la suma para $\mathbb E N^p$ los pesos $m^p-(m-1)^p$ son $\le p m^{p-1}$. Basta fijar $k^2>6p+5$ y usar uno para las probabilidades de los niveles iniciales. La constante es uniforme en las dos ventanas y tiempos. Para las curvas con déficit individual $\le m^{-1/6}$ se usa $a=k m^{-1/6}\le C_k\sqrt{\log(2l)/l}$. Sirve el mismo exponente, y fijando $k^2>6A+5$ se obtiene el fallo $O_A(m^{-A})$.

## 2. De geodésicas completas a porciones disjuntas

Para cualquier lista determinista finita o numerable se intersectan los sucesos de unicidad de [183, §3] para sus parejas originales. Por [188, §2], cada restricción de una geodésica tiene déficit cero. En un encuentro interior los dos sufijos tienen las mismas puntas y acción. Sustituir uno por el otro conserva la acción total por aditividad. La unicidad para las parejas originales fuerza igualdad de los sufijos, incluso si el primer encuentro es aleatorio. En el tiempo final es inmediato. La continuidad da el orden. Así una geodésica por cada posición distinta en $s+h$ produce porciones disjuntas en todo $[s,s+h]$, incluidas las puntas. Es esencial que [194, (1)] permita posiciones de llegada elegidas después de ver el paisaje.

Para $h$ fijo se usan las coordenadas
$$
 S=(u-s)/h,\qquad
 X=h^{-2/3}\left(w-x_0-\frac{y-x_0}{H}(u-s)\right)
$$
en un punto $(w,u)$. En [166, (1)] los parámetros correspondientes son $(h,s,x_0,h(y-x_0)/H)$. Los términos afines se cancelan en el déficit al sumar cualquier partición. En el nuevo paisaje, de la misma ley por [166, §4], las geodésicas parten de $[0,1]$ y llegan a cero a tiempo $H/h\ge1$. Sus pendientes tienen módulo $\le1$. Por [191, (1)] con $B=2$, sus posiciones a tiempo uno están en $[-CU,CU]$, absorbiendo el tamaño uno de las posiciones iniciales. La diferencia extrema al volver a las coordenadas originales es $\le2CUh^{2/3}$, suficiente para la segunda estimación de (2) a todo orden fijo $p$.

Para el conteo, $N_j$ se define en ventanas deterministas antes de usar el suceso $\{|j|\le1+CU\}$. Para $p\ge1$ se cumple
$$
 \big\|\mathbf1_{\{|j|\le1+CU\}}N_j\big\|_p
     \le \|N_j\|_{2p}\Pr(|j|\le1+CU)^{1/(2p)}
     \le C_p\exp(-c_p|j|^{3/2}).
$$
Esto usa (1) con $2p$ y la cola de [191], ajustando la constante en índices pequeños. Minkowski en sumas finitas y convergencia monótona prueban la primera estimación de (2). Para una lista numerable se agota por conjuntos finitos crecientes. El conteo y el diámetro de las posiciones aumentan a sus valores en la lista completa, aun si faltan extremos en la lista. Las cotas son uniformes en cada sección determinista y cada lista determinista.

## 3. Incrementos, primer encuentro y dos orientaciones

Para la pareja $x+i d,x+(i+1)d$ se usa el desplazamiento afín $g_i(u)=i d(t-u)/H$ en el mapa desde la pareja base a la desplazada. El cambio de escala uno en [166, (1)] preserva déficits. Las geodésicas desplazadas menos $g_i$ se leen en un mismo paisaje transformado con ley original. La unicidad y la elección medible de [183, §3] identifican la ley de la pareja completa como curvas. Por tanto las diferencias tienen la misma ley como procesos. La suma de sus indicadores de positividad en $s+h$ es $D_h-1$ por orden y la suma de sus potencias de orden $p$ está acotada por la potencia del diámetro. Basta linealidad de la esperanza en ambas cuentas.

Cuando $0<d\le h^{2/3}$, el entero $m$ de (5) cumple $m d\le h^{2/3}$ y $m\ge h^{2/3}/(2d)$. Así (2) da (3) y (6). El desplazamiento $d(t-u)/H$ en una sola geodésica da (7) para todo $d>0$ por integrabilidad de [183, (4)] para cada pareja fija. Si $h\le H/2$,
$$
 d^2/4\le(\mathbb E V_h)^2
       \le\Pr(V_h>0)\,\mathbb E V_h^2 .
$$
Esto prueba (4) en el rango pequeño. Para $d>h^{2/3}$ la monotonía con la entrada intermedia determinista $x+h^{2/3}$ da (4), y para (3) basta uno. **(6) sólo vale aquí como estimación del rango pequeño.** Extenderla sin restricción contradiría (7) y Jensen cuando $h\le H/2$ y $d/h^{2/3}\to\infty$.

La condición $V_h>0$ es exactamente que el primer encuentro sea posterior a $s+h$. Un encuentro justo en la sección queda fuera del evento. Cuando $h=H$ la probabilidad es cero. Hacia atrás se intercambian prefijos, se normaliza desde el tiempo $t$ y se usa [191] en el sentido inverso, con los intervalos de (1) en orden cronológico. El desplazamiento para variar el destino es $i d(u-s)/H$, que a tiempo $t-h$ vale $i d(1-h/H)$. Produce las mismas estimaciones con los mismos rangos sin requerir una simetría adicional de inversión temporal.
