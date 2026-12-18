# Segunda lectura de N317 y de N310 §7.2

**Dictamen de 15 de diciembre de 2026.** Verifiqué la implicación de (CI) a (Horizonte finito) y (Hoja finita) de [N317](intercambio_cuantitativo.md), líneas 7–315, y el [puente de N310](horizonte.md), líneas 246–290. El dictamen es favorable para una hoja, **condicional a (CI)**. En norma máxima y para $k\le v$, $|x_i|,|y_i|\le v$, la distancia acotada Lipschitz es $\le C/v$ si $T\ge\exp(\exp(v^{13}))$ y $v$ es suficientemente grande. La constante es uniforme para precios en un compacto interior fijo, fases y listas deterministas, aun con repeticiones. Se usa $H$ con $-\infty$ en la acción y $H^+$ en las evaluaciones reales finales. El resultado admite $v=(\log\log T)^{1/13}$. No encontré una obstrucción al exponente declarado.

Las secciones 1–6 verifican la prueba solicitada. La sección 7 da una **mejora candidata independiente** del costo de las rampas, con energía $O_\eta(v^{5+2\eta})$ para $0<\eta\le1/4$. Requiere otra revisión antes de sustituir el cálculo de N310. El dictamen de la primera parte no depende de ella. Esta lectura no prueba (CI), una tasa en varias hojas ni una tasa en la topología local uniforme de los cuatro parámetros.

## 1. Cuantificadores, acceso y cambio de unidades

Interpreto la uniformidad exterior de N317, líneas 7–13, con los cuantificadores allí fijados. Para cada $b,m$ fijos se eligen $a_{b,m},C_{b,m},l_{b,m}$ de modo que para $l\ge l_{b,m}$, $T\ge\exp(l^{a_{b,m}})$ valga la comparación de **una** lista de espigas contra **una** lista de destinos, uniformemente en las dos listas de tamaño y datos $\le l^b$, fase y precio. Se toma la distancia acotada Lipschitz en norma máxima. Esto incluye listas que cambian determinísticamente con $l,T$. La cota no exige realizar simultáneamente las comparaciones para distintos datos. Tomo esta premisa exactamente para una duración, sin ninguna hipótesis para dos entradas acopladas ni para una columna completa de OSBD.

### Corte real

Uso las convenciones de [01_modelo](../prueba/01_modelo.md), líneas 5–22, [N288](../alternativas/finito_entrada.md), líneas 7–20, y [N293](../alternativas/finito_barreras.md), líneas 5–15. Para $h_T=(\tau T^{2/3})^{-1}$ la fibra de la fila $j$ a tiempo $s$ es

$$
 I_{j,s}=h_T[j-\theta-cTs,\ j+1-\theta-cTs).
$$

La fila es única también en un extremo de esas celdas. Hacia una fila final, los posibles orígenes son finitos casi seguramente, por el alcance de Poisson. La misma fila física siempre es viable. En el campo con prohibición de acceso las entradas continuas del horizonte dan por ello salidas reales, incluso cuando fallan los recortes. Cada supremo de entrada se toma primero en $I_{j,s}$ y luego sobre las filas. A un tiempo de corte se usa una única fila para el final de la primera losa y el inicio de la segunda. La aditividad se sigue de cobrar en intervalos abiertos a izquierda y cerrados a derecha y de la identidad

$$
 r(j-i)+r(k-j)-(t-s)Tv(r)-(w-t)Tv(r)
          =r(k-i)-(w-s)Tv(r).
$$

En consecuencia la composición como supremo sobre una posición real es exacta. Ante una discontinuidad sería incorrecto cerrar por separado las dos celdas de las hojas y luego sumar los valores en una frontera compartida. La prueba de las líneas 74–90 usa directamente las fibras compatibles. Con dos hojas del paisaje se usa su composición simultánea y con una hoja de cada tipo sólo la definición de acción sobre el perfil intermedio. Las marcas corresponden a intervalos disjuntos, luego la losa es independiente del exterior aun compartiendo un tiempo de borde.

### Duración variable

Para $w=t-s\in[l^{-1},1]$, $S=wT$, $K_s=\lfloor\theta+cTs\rfloor$, $\theta'=\theta+cTs-K_s$, las filas de $w^{2/3}x,w^{2/3}y$ después de trasladar por $-K_s$ son

$$
 \lfloor\theta'+\tau S^{2/3}x\rfloor,\qquad
 \lfloor\theta'+cS+\tau S^{2/3}y\rfloor .
$$

Así la altura se divide por $w^{1/3}$ y la entrada de la nueva carta es $w^{-1/3}F(w^{2/3}\cdot)$. Ésta es la identidad exacta de N317, línea 47. Las posiciones y seminormas crecen como máximo por potencias fijas de $l$. Basta subir en una unidad el exponente de la condición sobre $T$ para absorber el mínimo $w=l^{-1}$. La ley de referencia tiene el cambio de escala correspondiente por [DOV v7, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54).

Para $|x|,|y|\le l^b$ en las unidades de la duración, el desfase de la velocidad es $O(l^b S^{-1/3}+S^{-1})$. Se mantiene en un cono interior. El costo de falta de acceso de cada pareja es $\le Ce^{-c_0 S}$ por la cola inferior de Poisson. El número de parejas de filas es $O((1+l^b S^{2/3})^2)$. Este producto sigue siendo rápido. En las ventanas de radio $4L$ de las coordenadas originales se puede usar directamente $O(LT^{-1/3}/w+(wT)^{-1})$. Aquí es lícito contar filas físicas porque el costo es exponencial en $wT$. No se admite el mismo conteo al pagar un error de (CI).

## 2. Controles efectivos a escala finita

Los insumos internos son (CU), las unidades y los momentos de equilibrio y puentes. En [55_cocientes](../prueba/55_cocientes.md), líneas 55–72, las secantes de $v'$ son acotadas superiormente y separadas de cero en compactos ampliados. Por [74_osbd](../prueba/74_osbd.md), líneas 5–20, $\sigma,\tau$ y sus inversas están allí acotadas. En [61_conversion](../prueba/61_conversion.md), líneas 5–48, (Unidades) da $B_S\asymp S^{1/3}$ y $R_S\asymp S^{2/3}$ para $S\ge1$. (Difusivo) de 16, (Tránsito-propio) de 22 y (Puentes) de 23 dan respectivamente la variación espacial, el costo de tránsito y la cota simultánea en las ventanas de radio fijo usadas en 61. La cola de todos los orígenes óptimos en 22, línea 52, se integra con un orden mayor que el del momento deseado para (Origen-E). Son insumos del núcleo en la ley ordinaria, disponibles antes de la identificación del paisaje.

La fuente [60_compacidad](../prueba/60_compacidad.md) da una segunda ruta bajo (CU) y (Momentos-E). No confundo su tasa $T^{-1/40}$ en la línea 193 con la de (Interpolación-propia) de [26](../prueba/26_cuatro.md), líneas 59–67, conservada en 61, línea 52. En el intercambio considero sólo tiempos deterministas. Verifico directamente dos versiones suficientes de las cotas de 60, sin necesitarlas uniformes en una ventana creciente ni en un continuo de tiempos.

### 2.1. Descuento lineal arbitrario

Pongo $B_0=S^{1/3}$, $R_0=S^{2/3}$. Considero primero los ejes $(i/R_0,(j-cS)/R_0)$ y una traslación común fija. En cajas de índices $a,b$ de lado uno, para $z_\pm=r\pm M/B_0$ con $M$ fijo, el desplazamiento de la característica es $O_M(R_0)$. En la ley de equilibrio a $z=z_\pm$, defino $Y_z(i,s)=h_i^z(s)+zi-sv(z)$. La diferencia $Y_z(j,S)-Y_z(i,0)$ maximizada en módulo sobre las dos cajas tiene norma $p$ a lo sumo $C_{p,M}B_0\sqrt{1+|a-b|}$. Para un par de filas base vale por (Dos-puntos) de 61. Los demás pares se cubren por dos máximos de incrementos espaciales a radio $O(R_0)$ que cuestan $O_{L^p}(B_0)$ por (Difusivo).

La evolución variacional da

$$
 \mathcal H_r(i,0;j,S)\le Y_z(j,S)-Y_z(i,0)
  +S[v(z)-v(r)-(z-r)c]-(z-r)(j-i-cS).
$$

Elegir el signo de $b-a$ en $z-r$ acota los dos términos finales tras dividir por $B_0$ por $C_M-M|b-a|$. Se usan pendientes interiores, válidas para $S$ grande uniformemente en $r$. Uniendo sobre $a$ a $b$ fijo, para un descuento residual $M/2$ la cola a nivel $h$ grande se estima por

$$
 C_{p,M}\sum_{a\in\mathbb Z}
       \frac{(1+|b-a|)^{p/2}}{(h+|b-a|)^p}
 \le C'_{p,M}h^{1-p/2}.
$$

El supremo de los propios premios con descuento restituido tiene por tanto todos los momentos uniformes, sin incorporar los equilibrios auxiliares al campo. Se obtiene así (Tramo) de 60, líneas 24–30 y 43–64, en la duración fija requerida. Al volver a $\sigma,\tau$, las diferencias entre coordenadas y filas cuestan $O(R_0^{-1})$. Eligiendo $M$ antes de comenzar se consigue $Z-D|x-y|$ para todos los orígenes y destinos en cualquier ventana unitaria fijada de la **segunda** coordenada, con $D$ arbitrario y momentos uniformes en el centro de esa ventana.

Para dejar libre también el destino se divide el control de cada ventana $[b,b+1]$ por $(1+|b|)^{1/4}$ y se toma el máximo. Corresponde sumar potencias de orden $p>4$. En las unidades del tiempo total, si $w$ es la duración relativa se obtiene

$$
 P(x;y)\le C Z w^{1/3}(1+w^{-2/3}|y|)^{1/4}
              -D w^{-1/3}|x-y|.
$$

Aquí $w^{1/3-1/6}\le1$. Se deduce el tercer renglón de (Control) sin unir fallos sobre infinitas ventanas sin peso. Es también válido el argumento de N317, línea 109, que conserva el eje completo en (Tramo). El error del redondeo allí es $O(T^{-2/3}(d+T^{-1})^{-1/3})$.

Para una pareja diagonal en cada ventana unitaria se traslada el eje al centro y se usa el máximo de (Puente-E) en una caja de radio fijo, quitando el fallo de acceso simultáneo. Así se obtiene un piso uniforme para todas las diagonales de la ventana. En el paisaje el techo y el piso se siguen de (Global), [70_interfaces](../prueba/70_interfaces.md), líneas 44–51, tras trasladar el eje y absorber el término sublineal en el descuento parabólico.

### 2.2. Módulo espacial, incluidos los dos pisos

Verifiqué la vía citada de 60, líneas 158–196. A nivel $j$ el máximo de aristas en una caja fija de cuatro coordenadas tiene norma $p$ de orden $2^{-j(1/3-4/p)}$. Multiplicar por $2^{j/4}$ y sumar requiere $p>48$. Por debajo de la última malla, la pendiente de la interpolación se acota por el máximo de aristas dividido por el paso. El error de conectores a ese paso es $O_{L^p}(S^{-1/40})$ por el umbral $\delta_*^{1/4}$, con $\delta_*\asymp S^{-1/10}$. Se puede pagar el complemento con cualquier potencia inversa porque hay $O(S^4)$ conectores enteros y el orden de Markov es arbitrario.

Doy además una comprobación sólo espacial. Para tiempos $0,S$ y una caja fija de posiciones en las unidades $B_0,R_0$ se tiene, para todo $0<\beta<1/2$, con una variable $Z$ de momentos uniformes de todo orden,

$$
 |F^+(a,b)-F^+(a',b')|
    \le Z\big(\|(a,b)-(a',b')\|_\infty+S^{-2/3}\big)^\beta .
 \tag{Espacial}
$$

Aquí $F^+$ es el premio con piso antes de centrar, normalizado por $B_0$, con las filas redondeadas de la carta. El término $S^{-2/3}$ es necesario para admitir saltos.

En efecto, sea $R_0^{-1}\le h\le h_0$ y dos destinos separados por $\le C(1+hR_0)$ filas. En (Semiejes) de 60, líneas 121–143, se puede tomar $a=h^{-1/3}$ en este rango **para dos tiempos fijos**. Se tiene $a/B_0\le S^{-1/9}$, de modo que las pendientes auxiliares siguen en el compacto ampliado. Los centros de los orígenes a esas dos pendientes se separan de la fila inicial por al menos $c_1 aR_0$ a lados opuestos si $h_0$ es suficientemente pequeño. (Origen-E) y la unión en ambos destinos garantizan los dos cruces salvo $O_q(h^q)$ para todo $q$, incluyendo falta de acceso. Al restar en ambos sentidos, en el éxito, la diferencia corregida dividida por $B_0$ cuesta en norma $p$ a lo sumo

$$
 C_p\left(\frac{\sqrt{1+hR_0}}{B_0}
          +\frac{a(1+hR_0)}{B_0^2}\right)
        \le C'_p(h^{1/2}+h^{2/3}).
$$

Se toma la norma multiplicando por el indicador, sin condicionar los gradientes en el éxito. El fallo se paga con (Puente-E) en orden $2p$ y Hölder. Para $h\ge h_0$ alcanza (Puente-E).

Para cambiar la fila inicial uso la reflexión exacta de 60, líneas 158–166. El máximo de $H^+(i,j),H^+(i,j-1)$ coincide con el máximo en los relojes reflejados desde $-j$ a $-i$ o $-i-1$. La lista de cobros invierte su orden y cambia el signo de sus filas, con primera y última marca en las opciones indicadas. Se puede completar por permanencias. En estas cajas $j>i+1$ para $S$ grande. Ambas primeras opciones tienen el mismo centrado. Comparar con los máximos cuesta el módulo de salida a una fila más $|r|/B_0\le C\sqrt h$. Al trasladar el eje reflejado por un entero próximo a $cS$ las ventanas son fijas. Esto prueba la misma cota para cambios de origen y luego para cambios de ambas posiciones.

En una malla espacial de paso $2^{-n}$ hasta $2^{-N}\asymp R_0^{-1}$ con $2^{-N}\ge R_0^{-1}$, el máximo de las aristas cuesta $C_p 2^{-n(1/2-2/p)}$ en norma $p$. En cada celda final sólo hay un número acotado de pares de filas posibles, de modo que la máxima diferencia con el vértice base cuesta lo mismo a nivel $N$. Multiplico cada máximo por $2^{n\beta}$ y sumo con $p$ tal que $1/2-2/p>\beta$. Para dos puntos enlazo cada uno con un vértice del primer nivel de paso comparable a su distancia o, si ésta es menor, del último nivel. Se sube desde la malla fina a través de los padres y se conectan los dos vértices del nivel elegido con un número acotado de aristas. Se obtiene (Espacial), incluso a ambos lados de un salto. La versión con $H$ vale en el evento de acceso simultáneo. Esta derivación no usa la conclusión de ajuste o convergencia del campo.

### 2.3. Ventanas que crecen

En el cuadrado de centro $(x_0,y_0)$ con coordenadas de tamaño $l^b$, tomo $c'=c+\tau S^{-1/3}(y_0-x_0)$ y $r'=(v')^{-1}(c')$. Por (CU), $|r-r'|\le C l^b S^{-1/3}$. Con $K=\lfloor\theta'+\tau R_0x_0\rfloor$ las coordenadas exactas de 60 son

$$
 \frac{\theta'+\tau R_0x-K}{R_0},\qquad
 \frac{\theta'+cS+\tau R_0y-K-c'S}{R_0}.
$$

En el centro ambas son la misma cantidad en $[0,1/R_0)$. Las filas tras el piso cambian por el mismo entero. Para la corrección $(r-r')(j-i)-S(v(r)-v(r'))$, la oscilación dividida por $\sigma B_0$ a paso $h$ es $\le C l^b(h+S^{-2/3})$ por las dos filas. En el centro el costo en valor es $O(1+l^{2b})$ por expansión a primer orden con resto cuadrático en $r'$. No se necesitan módulos de las unidades a pendientes distintas. Se mantiene $\sigma$ del precio original.

Un cubrimiento por $O(l^{2b})$ cuadrados solapados y (Espacial) con $\beta=1/4$ permiten tolerancia $Z\le l$ en todos los cuadrados salvo fallo rápido por Markov. Para cada $j>0$, tomar $p>4(j+b+2)$ en el paso $l^{-p}$ basta para conseguir módulo $\le l^{-j}$. Para el paisaje, [DOV v7, proposición 10.5, p. 57](https://arxiv.org/pdf/1812.00309v7#page=57) se usa con separación temporal de las consultas cero y duración uno. Para el residuo el costo es $C\sqrt{h\log(4b_0/h)}$ con cola de $C$ acotada por $C_0 b_0^{10}e^{-c_0 m^{3/2}}$ a umbral $m$, tomando $b_0$ del tamaño de la caja. La parábola cuesta $O(l^b h)$. Esto verifica las líneas 49–62 de N317.

## 3. Extensión de (CI), recortes y pegado

### Reducción a listas deterministas

En N317, líneas 45–70, a una precisión deseada $l^{-m}$ se fija primero un exponente que absorba la cota y la constante Lipschitz del test, las normas del dato y cualquier suma o división posterior. Luego se elige un paso $l^{-p}$ suficientemente pequeño para esa precisión, incluyendo los extremos de los dos intervalos. En un punto de entrada la pérdida frente al nodo más cercano está acotada por el módulo del núcleo más $[F]_{1/4}l^{-p/4}$. El máximo de las salidas sobre los nodos de entrada tiene el módulo del núcleo en la segunda coordenada. La interpolación lineal en los nodos de salida cuesta ese módulo y contrae la norma máxima de las diferencias. Esto vale aun para el campo escalonado por la cota de oscilación entre **todos** los puntos cercanos, sin reclamar continuidad. Si un intervalo es un punto se usa un nodo. El número de nodos es polinómico y (CI) se invoca recién ahora para ese exponente y la precisión aumentada. En el fallo o la falta de acceso se paga dos veces la cota del test. Puede usarse valor cero sin acceso en la aplicación de (CI).

A exterior fijo, los funcionales de las líneas 159–174 son contracciones de la salida en norma máxima. Las adiciones de constantes, incluso $H_i(0)$, no influyen en la constante Lipschitz. Los supremos se calculan sobre conjuntos que dependen del exterior y no de la losa del paso. Es útil precisar la medibilidad en la línea 68. Para las aplicaciones, la función que se suma es continua por trozos con un número finito de cortes conocidos a exterior fijo. Basta una red densa en los intervalos abiertos de continuidad, con los extremos y los puntos de salto evaluados por su valor efectivo. Los puntos de salto de la salida de OSBD son deterministas a precio y fase dados. Los extremos de los intervalos de pegado pertenecen a una lista finita conocida. La afirmación sobre lectura por una red no debería extenderse a una función acotada arbitraria con picos aislados fuera de la red. Por ejemplo, un indicador de un único irracional no se detecta con racionales. Esta salvedad no afecta los funcionales efectivamente usados.

### Exterior y exclusión de los competidores lejanos

Con $d=l^{-1}$, $\ell=d^{2/3}$, $u=\ell^{-1/1000}$, $L=u^{10}$, $q=\ell u^3$ y $\alpha=\sqrt\ell\,u^4$, la losa del paso se compara condicionando en $\mathcal O=\sigma(B,R_{0,s},A_{t,1})$. Se omite la primera hoja si $s=0$. La ley de $(H_i-H_i(0))_i$ es la del horizonte sin condicionar, por [BSS v8, teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7). Es independiente de $A_{t,1}$. No se condiciona esta ley en $B$ al estimar los malos sucesos.

Verifiqué los cinco renglones de (Control), líneas 94–110. El primero usa reflexión o el máximo de un browniano de deriva negativa en cada semieje. Para el segundo aplico el descuento y el piso de §2.1 en la duración $w=1-t$ con eje trasladado al destino $y_i/w^{2/3}$. Se gana un factor $w^{-1/3}$ en el descuento. Para el tercero dejo libre el destino con el peso de §2.1. En el cuarto y el quinto se repite el cálculo con duración $d$, en $O(1+L/\ell)$ ventanas y descuento $8/\sqrt\ell$ en las unidades originales. La diagonal tiene piso $-C\sqrt\ell\,u$. Los órdenes de momento pueden aumentarse para pagar las ventanas y los $k$ destinos. En todos los casos se toman los ejes antes de mirar la losa. Las condiciones de control que involucran al exterior se pueden medir con ese exterior, por ejemplo exigiendo directamente las desigualdades en las ventanas en lugar de condiciones sobre variables auxiliares.

El competidor $x=z=y_i$ da un piso $H_i(0)-C'u$ simultáneamente para el máximo con losa y para el de $H_i+G_i$. Sea $D_0=|x-z|+|z-y_i|$. El mayorante de N317, líneas 112–117, tras sustraer constantes es a lo sumo

$$
 2|y_i|-30D_0+C u(1+2D_0+2|y_i|)^{1/4}.
$$

Si se sale de $|x|,|z|\le L/2$, entonces $D_0\ge L/2-v$. Como $v\le u^{1/10}$, domina el descuento con margen uniforme. La misma cota sin losa vale tomando $x=z$.

### Cómo funciona el pegado con descuento lineal

En las celdas de paso $q$ de la caja $D$ de N317, líneas 121–125, el control exterior de las oscilaciones por $\sqrt q\,u$ tiene fallo rápido por reflexión. Para las seminormas $1/4$ basta encadenar las aristas de un intervalo unidad, donde el máximo en norma $p$ a nivel $n$ cuesta $C_p2^{-n(1/2-1/p)}$. Se exige seminorma $\le u$ y se aumenta $p$ según la unión. La función pegada $F$ y los $\bar H_i$ restringidos a $D$ tienen alturas y seminormas acotadas por potencias de $l$. En un tramo de longitud $b\ell$ se recorren como máximo $2+b/u^3$ interiores de celdas. Para $f=F$ o $H_i|_D$, después de sustraer $f(z)$ y dividir por $\sqrt\ell$, el mayorante para la puntuación es

$$
 C u+2u^{5/2}-(8-u^{-1/2})b .
$$

Para $b\ge u^3$ es peor que el piso $-C u$, con margen creciente. Este cálculo es esencial porque el descuento disponible es lineal. Para $H_i$ sin restringir se excluyen además los $x$ exteriores a $D$ usando $|x-z|\ge L$ y la primera línea de (Control). Queda (Celda), tanto la restricción a $|x-z|<q$ como el error $C\sqrt\ell\,u^{5/2}<\alpha/3$.

Para $D_i$ se comparan los supremos de $H_i+G_i$ en las intersecciones de cada celda cerrada con $[-L,L]$. Hay un máximo de esa lista finita aunque el valor no se alcance en el campo escalonado. Fuera de $D_i$ se pierde al menos $\alpha$ dentro de la caja y los puntos que se aproximan a $m_i$ están en $D_i$. Se deduce (Destino). En compatibilidad, todas las celdas que tocan $[z-q,z+q]$ con $z\in D_i$ tienen activo a $i$, incluso si sólo tocan un extremo. Como se copian incrementos y se enlazan las constantes, $F-H_i$ es constante en toda esa ventana. Los dos supremos internos difieren en esa constante. Esto da (Una entrada) con igualdad exacta en el evento bueno.

El reemplazo del vector por la fórmula de (Una entrada) cuesta sólo la excepción en esperanza total de tests acotados. Se define la fórmula en toda realización de la losa, asignando valores reales a las salidas inviables. La comparación de la fórmula en el exterior regular es incondicional en la losa. Para (Lineal truncado) se usa el dato $\bar H_i|_D$ y se suma $H_i(0)$ en el test. El valor coincide con $V_i(P)-m_i$ en el evento bueno pues $\alpha\le1$ y se restringieron ambos supremos sin pérdida. Su módulo siempre está acotado por uno. No hace falta un momento condicional del máximo en el fallo.

## 4. Separación y cancelación, líneas 176–276

### Elevar una entrada sin comparar dos entradas acopladas

Fijo $I=[z-q,z]$ e índices $i<j$. Conservo sólo la actividad de $i$ y la variación estricta de $H_j-H_i$ en $I$. Por [BSS, definición D.1 y (D.1)](https://arxiv.org/pdf/2203.13242v8#page=63) para la proyección de parámetros $a_i/2,a_j/2$ puedo usar una pareja nueva de brownianos bilaterales independientes $C_1,C_2$ de varianza dos y derivas $a_i,a_j$. La diferencia de perfiles, salvo una constante, es el máximo corrido de $C_2-C_1$ desde $-\infty$. El emparejamiento vale para índices no consecutivos. Sólo se piden incrementos y sucesos invariantes al restar a cada perfil su constante. La pareja se toma independiente de la hoja final de OSBD. Es una representación de la ley de dos perfiles, sin identificar las curvas concretas del horizonte original con esta proyección. La cota de probabilidad se calcula sin pesos de las curvas originales.

Si $i$ está activo, $|z|\le L+2q$. Una de las piezas de $D_i$ que toca $I+[-q,q]$ se encuentra entera en $I+[-2q,2q]$ pues mide a lo sumo $q$. Su supremo llega al umbral $m_i-\alpha$. Esto explica por qué N317 aumenta el ancho de la elevación frente a la versión preliminar de N310, líneas 352–375.

Escribo $\mathcal B$ para el aumento del máximo corrido entre $z-q$ y $z$. Con $J=[-2L,2L]$, $f=C_1-C_1(z)$ allí y la elevación $\psi$ de N317, líneas 195–199, a curvas fijas comparo por separado las dos medias truncadas correspondientes a $f$ y $f+\psi$. Hay un único truncamiento creciente $1$-Lipschitz en $[-K,K]$, $K=l^2$, que envía $-\infty$ a $-K$. Como las entradas tienen el mismo soporte, si no hay acceso fallan las dos. La diferencia truncada $\Delta$ satisface siempre $0\le\Delta\le 2\alpha$. En OSBD, en los controles de §3 aplicados a $C_1,G_i$, el supremo en $J$ coincide con el de $[-L,L]$ antes de la elevación. Los dos valores tienen módulo $O(L+u)$ por el descuento y el competidor en $y_i$, de modo que no hay truncamiento. La actividad implica $\Delta\ge\alpha$ por los supremos en la pieza, sin seleccionar un origen óptimo. La probabilidad de las excepciones se suma sin condicionarla en la actividad.

Las dos entradas satisfacen las cotas polinómicas de §3 salvo fallo rápido exterior. En particular $\operatorname{Lip}(\psi)=2\alpha/q$ es polinómica. Se compara cada test truncado con coste rápido, se multiplica por $\mathbf1_{\mathcal B}$, que sólo lee las curvas, y se integra. Al restar las medias y dividir por $\alpha$ se obtiene

$$
 \mathbb P_A(i\text{ activo},\mathcal B)
 \le 2\mathbb P_R(\mathcal B,\ W'(R)>W(R))
          + \text{error rápido}.
$$

La última desigualdad utiliza $\Delta(R)\le2\alpha\mathbf1_{\{W'(R)>W(R)\}}$ en un mismo paisaje. La comparación de las dos medias por separado es suficiente por el signo. No se supuso que (CI) entregue la ley de una pareja de salidas.

### Costo del contacto en el paisaje

En el último suceso hay una puntuación $C_1+G$ a lo sumo $2\alpha$ por debajo del máximo sobre $J$ en $[z-4q,z+3q]$, por continuidad de la referencia y soporte de $\psi$. Para $G=R_{t,1}(\cdot;y_i)$ y $w=1-t$, [DOV, definiciones 8.1, 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) dan la curva superior parabólica con argumento $(y_i-x)/w^{2/3}$ y altura multiplicada por $w^{1/3}$. Con $b=(y_i-z)/w^{2/3}$, por estacionariedad tras sumar la parábola,

$$
 \mathfrak A(b-r)-\mathfrak A(b)
 \ \stackrel d=\ \mathfrak A(1-r)-\mathfrak A(1)+2(b-1)r
 \qquad(|r|\le1).
$$

Aplico [Dauvergne v4, corolario 1.3](https://arxiv.org/pdf/2302.00097v4#page=4) a la curva parabólica reanclada en cero sobre $[0,2]$, antes de invertir y anclar en uno. La dominación por Wiener en las dos ramas es conjunta y de factor absoluto. En unidades originales queda varianza dos y deriva acotada en módulo por $2w^{-1/3}+2|y_i-z|/w\le C u^{11}$ pues $w\ge\gamma\ge u^{-1}$. El mayorante se usa para incrementos, sin condicionar por el valor en $z$ ni por la elevación.

Los tres procesos oscilan a lo sumo $\alpha$ en $[z-4q,z+3q]$ salvo fallo rápido, porque $u^{11}q/\alpha=\sqrt\ell\,u^{10}\to0$ y $\alpha/\sqrt q=u^{5/2}$. Queda un déficit $\le4\alpha$ en $z$ para $C_1+G$. El máximo pasado de $C_2-C_1$ hasta $z$ se alcanza en la celda por $\mathcal B$, de modo que el déficit en $z$ es $\le2\alpha$. Restringiendo las dos condiciones de máximo a $|x-z|\le u^{-28}$ se permanece en $J$ y en la ventana de dominación. Al reescalar las ramas a una unidad, las derivas son $O(u^{-3})$ y $h=5\alpha u^{14}$ supera ambos umbrales reescalados.

Bajo la ley dominante, la rama derecha requiere el orden de dos brownianos y la izquierda el de tres en el orden $C_2^--h<C_1^-<-G^-+h$. Sólo se multiplican las dos ramas en esa ley. Para $n=2,3$ y comienzos $a_j'=(j-1)h$ la densidad de llegada sin colisión a $b_1<\cdots<b_n$ es, sin derivas,

$$
 (4\pi)^{-n/2}e^{-\sum_j((a'_j)^2+b_j^2)/4}
               \prod_{i<j}(e^{hb_j/2}-e^{hb_i/2}).
$$

En la suma alternada de densidades libres se intercambian las continuaciones en el primer choque y se extrae el determinante de Vandermonde. Las derivas acotadas se incorporan después, por cociente de densidades de los extremos, conservando los puentes. El factor es $\le C e^{C\sum|b_i|}$ y cada diferencia del producto cuesta $O(h)(1+|b_i|+|b_j|)e^{|b_i|+|b_j|}$ para $h\le1$. Integrando se obtienen $O(h)$ y $O(h^3)$ con constantes uniformes. No aparece el inverso de una brecha de derivas. El costo total es

$$
 C h^4 k^2 (1+L/q)+\text{error rápido}
 \le C'\ell u^{79+1/5}+\text{error rápido}
 \le C''\ell^{0.9}.
$$

El exponente antes de redondear es $0.9208$. Los destinos pueden coincidir.

## 5. Cancelación, tasas y orden del cambio de ley

En compatibilidad el costo es rápido por el perfil único. En incompatibilidad, la aproximación de Taylor de N317, líneas 249–260, usa el incremento truncado $J_i(P)$, acotado por uno. El multiplicador de cada media comparada es

$$
 \kappa(B)\mathbf1_{\{\text{incompatible}\}}\partial_i\varphi_B(m)
$$

y puede contener además el indicador de exterior regular. Es medible en $\mathcal O$ y de módulo a lo sumo uno por la propiedad Lipschitz. Por (CI) extendida la diferencia de las dos aproximaciones en esperanza es rápida tras sumar las $k$ coordenadas. Si se incluyera además el indicador de buen funcionamiento de la losa, (CI) dejaría de justificar ese paso. La prueba sólo exige los controles de la losa al evaluar el resto, pagando $2+k$ en el fallo. En el éxito el resto tiene cota $Cv^2 k^2\alpha^2$. Su costo ponderado por incompatibilidad se estima bajo la ley ordinaria. Así el costo por paso es

$$
 C v^2 k^2\ell^{0.9}\alpha^2+\text{error rápido}
 \le C\ell^{1.9}u^{8+2/5}+\text{error rápido}
 \le C'\ell^{1.89}.
$$

Aquí $1.9-8.4/1000=1.8916$. Hay a lo sumo $l=\ell^{-3/2}$ pasos hasta $1-\gamma$ por la elección $\gamma=\lceil l/u\rceil/l$. La suma es $O(\ell^{0.39})$. En la última losa la ley de cada horizonte reanclado en $y_i$ y reescalado tiene varianza dos y deriva $a_i\gamma^{1/3}$. El descuento y el piso de §2.1 y el máximo browniano contra $2|x|$ permiten $u^{1/20}$ de tolerancia simultáneamente en las $k$ coordenadas salvo fallo rápido. Se acota directamente la norma máxima de la diferencia con la entrada por $C\gamma^{1/3}u^{1/20}$ y se pagan dos unidades de test en el fallo. Resulta $O(u^{-17/60})$. Esta última estimación no introduce un factor $k$.

Para constatar que basta una precisión fija de (CI), los costes por celda y par usan $K=l^2$, $\alpha^{-1}\le l$, $k^2\le l$ y $1+L/q\le C l$. Se suman $\le l$ pasos y las sumas en (Lineal truncado) tienen $\le l$ términos. Por ejemplo, basta exigir $O(l^{-20})$ en cada comparación de §3 **después** de incluir su test polinómico y en cada fallo previo a estos conteos. La probabilidad para los controles geométricos se puede hacer de ese orden aun tras las uniones en ventanas prefijadas, eligiendo los órdenes de momento correspondientes. Primero se fijan las tolerancias polinómicas de datos, luego la precisión de malla y por último el exponente de lista y precisión de (CI). Como hay sólo un número finito de tipos de comparación con esas cotas, alcanza un exponente $a$ común en $T\ge\exp(l^a)$.

Las estimaciones se mantienen para todo peso inicial medible $\kappa(B)$ de módulo a lo sumo uno. Al elegir el signo de la diferencia de las medias a $B$ fijo se obtiene (Horizonte finito) con error $C u^{-1/5}$. La independencia del campo respecto de $B$ define esas medias y la medibilidad de los perfiles y tests permite elegir el signo. No se ha cambiado todavía la ley de $B$.

## 6. El puente de N310 §7.2 y N317, líneas 278–315

Ordeno los pares por $x_1\le\cdots\le x_k$. Uso la notación $L_B(p)=B_i(p_i)+\sum_{j<i}(B_j(p_j)-B_j(p_{j+1}))$ para $p_i\le\cdots\le p_1=x$. Escribo $U_i$ para el horizonte anclado como en N317, de modo que en [N310, líneas 9–29](horizonte.md) corresponde a $R_i(B,\cdot)$. Para $W=v^4$ se añade la rampa $\phi_j$ con derivadas $jW$ en $[x_j-1,x_j]$ y $-2W$ en $[x_j,x_k+1]$, cero en el resto, anclada en cero. Una constante de fila sólo agrega la constante de la fila $i$ a $L_\phi$ y se cancela al restar la diagonal.

### Pérdida determinista y error de evaluación

A lo largo de la lista se recorre la recta horizontal desde $-\infty$ por filas de índices decrecientes. El centro de la rampa activa no aumenta. Por tanto el conjunto de contribución positiva tiene diámetro a lo sumo uno. Si $l_i$ es el tiempo de contribución positiva en la primera fila, la contribución positiva total dividida por $W$ es a lo sumo $(i-1)+l_i$, con $l_i\le1-\min((x_i-p_i)_+,1)$. A la derecha de $x_i$ se pierde $2W$ por unidad hasta $x_i+1$ en toda fila permitida. Con $r_*=\max\{(x_i-p_i)_+,(x-x_i)_+\}$, resulta

$$
 L_\phi(p)-\phi_i(x_i)\le -W\min(r_*,1).
$$

Esto incluye $i=1$, tramos de longitud cero y picos repetidos. Para las partes ordinarias de las listas,

$$
 L_B(p)\le U_i(x)+B[i,0],\qquad
 0\le B[i,0]\le\sum_{j=2}^i\sup_{s\le0}(B_j(s)-B_{j-1}(s)).
$$

Cada supremo es de un browniano de varianza cuatro con deriva $-1/(k+1)$ en tiempo invertido. Su cola a altura $h>0$ es $\exp(-h/(2(k+1)))$ por parada de la exponencial martingala. No se multiplican leyes adyacentes. La unión con $h=v^2$ da $B[i,0]\le v^3$ salvo probabilidad menor que toda potencia inversa de $v$. También se tienen simultáneamente $U_i(x)\le 2|x|+v^2$ y $|B_i(x_i)|\le C v^2$ con ese tipo de excepción.

Por §2.1, $P(x;y_i)\le Cv^3-4|x|$ uniformemente en $x$. Por §2.3, tras inclinar la carta a cada pareja, $P(x_i;y_i)\ge-Cv^3$ con la misma clase de errores, incluyendo el acceso. En ambos casos uso $T\ge v^{1200}$ y momentos de orden arbitrario. Para el paisaje se puede usar directamente [DOV, corolario 10.7](https://arxiv.org/pdf/1812.00309v7#page=59) o (Global). Por ello para $r_*\ge1$ el exceso ordinario frente a la diagonal, incluido el campo, es $\le C v^3-2|x|$ y la penalización $W$ lo supera. Sin campo, con extremo fijo $x=x_i$, basta $Cv^3$.

Para $r_*\le1$ todas las posiciones de la lista están en $[x_i-r_*,x_i+r_*]$. Las seminormas $9/20$ de los brownianos ordinarios se acotan por $v^{1/20}$ en las ventanas de radio uno sobre todos los $k^2$ pares, salvo probabilidad $C_m v^{-m}$ para cada $m$. En el encadenamiento diádico basta $p>20$ y luego se aumenta para pagar la unión. Para el campo en esa ventana se usa (Espacial) con $\beta=1/4$, umbral $v^{1/20}$ y la corrección de precio de §2.3. Resulta la cota de N317, líneas 301–307,

$$
 C v^{21/20}r_*^{9/20}
 +C v^{1/20}(r_*^{1/4}+T^{-1/40})
 +C v(r_*+T^{-2/3}).
$$

De hecho (Espacial) permite $T^{-1/6}$ en lugar de $T^{-1/40}$. En el paisaje el módulo de DOV en caja de tamaño $O(v)$ a umbral $v^{1/40}$ da la misma cota al absorber el logaritmo del paso y de la caja. En la optimización de $b r^\beta-Wr/4$ la potencia de $v$ es $(\deg_v b-4\beta)/(1-\beta)$. Se obtienen $-15/11$ y $-19/15$ para las dos potencias. El término lineal se absorbe en $Wr_*/4$ y los restos de red cuestan $o(v^{-1})$.

Los dos supremos deformados, con campo a extremo libre y sin campo a extremo $x_i$, admiten la lista constante. Sus excesos sobre esa lista están ambos en $[0,C/v]$. Restarlos cancela el anclaje y la rampa, dejando la evaluación de la hoja con error $O(v^{-1})$ en norma máxima. En las excepciones se paga el test acotado. El argumento cubre supremos no alcanzados y evalúa en la fila exacta de $x_i$.

### Densidad y regularización

La convolución con un producto de densidades suaves de soporte $[-1/v,1/v]$ en cada coordenada tiene error $\le1/v$ pues se usa la norma máxima. La derivada segunda cuesta $\le C v^2$, incluyendo los índices repetidos, por integración de las derivadas de las densidades y masa uno en las otras variables. Se conserva la cota y la constante Lipschitz. El test inicial trasladado por $(U_i(B,x_i))_i$ cumple las condiciones de (Horizonte finito). Si $\Delta_B$ es su diferencia de medias condicionales, entonces $|\Delta_B|\le2$ y $\mathbb E|\Delta_B|\le C u^{-1/5}$.

La energía y la densidad en **las curvas originales** son

$$
 \begin{aligned}
 E&=W^2\sum_{j\le k}(j^2+4(x_k+1-x_j))\le C v^{11},\\
 Z_\phi&=\exp\left\{\frac12\sum_j
      \int\phi'_j\,d(B_j-a_j\,\mathrm{id})-\frac E4\right\},
       &\|Z_\phi\|_2&=e^{E/4}.
 \end{aligned}
$$

El signo es positivo para desplazar la media de las trayectorias de $B$ en $+\phi$. La partición por cero y los quiebres de cada fila reduce esto al cociente de densidades de incrementos normales de varianza dos por unidad. El término lineal en el exponente tiene varianza $E/2$ y los puentes no cambian. Cauchy–Schwarz da $|\mathbb E Z_\phi\Delta_B|\le C e^{Cv^{11}}u^{-1/10}$. El desplazamiento en el argumento del test también se transforma porque depende del mismo $B$. Las evaluaciones de la subsección anterior se hacen bajo la representación **brownianos ordinarios más rampas deterministas** con el campo independiente. Las excepciones en $v$ se pagan bajo esa representación y el error de suavizado se quita al final. No se los multiplica por $e^{Cv^{11}}$.

En definitiva, $l=\lceil e^{v^{12}}\rceil$ da $u=l^{1/1500}$, $v\le u^{1/10}$ para $v$ grande y $e^{Cv^{11}}u^{-1/10}=O(v^{-1})$. Para cada $a$ fijo, $\exp(v^{13})\ge l^a$ para $v$ grande. Quedan comprobados los dos umbrales de $T$. En la comparación final sólo hacen falta las parejas prefijadas con acceso, de modo que rellenar un fallo por el resultado centrado con $H^+$ tiene el mismo costo de excepción. La ley sigue siendo la de relojes ordinarios.

### Variante de ventana de N310, líneas 286–290

La variante contra pesos Lipschitz no es necesaria para N317. También comprobé su cálculo suponiendo el correspondiente insumo conjunto de N310, líneas 219–229. Si se retiene $-Wr_*/2$ en el problema sin campo, el mismo cálculo da la barrera local $C v^{-15/11}-(W/2)|x-x_i|$. En $r_*\ge1$, $|x-x_i|\le1$, basta $-W+O(v^3)+W/2<0$. En el exterior se tiene el déficit $W/2$ contra $2|x|$. Las rampas tienen contribución total en módulo $O(v^6)$ sobre cada lista y $|Q_i(x_i)|\le v^7$ salvo fallo rápido en $v$.

Con la malla que incluye $x_i,x_i\pm1$ y los extremos de $[-v^{14},v^{14}]$, paso $v^{-24}$, hay $O(v^{38})$ nodos. El peso de las líneas 188–209 con los reemplazos de 290 tiene media $\ge1/2$ bajo la ley inclinada para $v$ grande y masa ordinaria $\ge e^{-C v^{11}}/4$ por Cauchy–Schwarz. Con $\gamma'=v^{-1}$, las oscilaciones entre nodos y el fallo del control exterior $q_i(x)\le3|x|/2$ para $|x|\ge v^{14}$ cuestan en total $C e^{-c v^{14}}$ bajo la ley ordinaria. El término adicional de extender la barrera inclinada cuesta $W v^{-24}/2\le\gamma'$. Tras dividir por la masa, las excepciones de entrada siguen siendo rápidas en $v$. En el soporte bueno del peso las barreras dan el error local $4/v-(W/2)|x-x_i|$ y el déficit exterior $W/4$ contra $2|x|$. El campo, independiente del peso, conserva sus costes originales. Esto verifica el puente alternativo bajo su insumo específico.

## 7. Mejora candidata separada del dictamen

La pérdida global de N310 cobra sólo $W$ por apartarse una unidad aunque se hayan omitido muchas filas. En las desviaciones pequeñas se cobran $k$ oscilaciones del mismo diámetro, aunque las longitudes recorridas compartan un único intervalo. Propongo usar las dos informaciones. La variante siguiente da, para cada $\delta>0$, bajo el mismo (CI),

$$
 d_{\rm BL}(\text{hojas sobre la lista})\le C_\delta/v
 \quad\text{si}\quad T\ge\exp\big(\exp(v^{5+\delta})\big),
 \quad k\le v,\quad |x_i|,|y_i|\le v .
 \tag{Mejora candidata}
$$

Las leyes y los pisos son los de (Hoja finita). Mantengo los brownianos de derivas $a_j=j/(k+1)$ y el resultado de (Horizonte finito) sin modificar su prueba. Sólo cambia la deformación de la entrada después de esa comparación.

### 7.1. Rampas y coste

Elijo $0<\eta\le1/4$ con $4\eta\le\delta$ y pongo

$$
 \epsilon=\eta/16,\qquad \beta=\tfrac12-\eta/32,\qquad
 W=v^{1+\eta},\qquad A_j=W(j+x_j+2v).
$$

Las posiciones están ordenadas de menor a mayor. Se tiene $vW\le A_j\le4vW$ y $A_i-A_j=W(i-j+x_i-x_j)$ para $j\le i$. Para cada $j$ defino

$$
 S_j=\bigcup_{a=j}^k (x_a,x_a+1/v).
$$

En la fila $j$ uso una modificación continua anclada en cero con derivada

$$
 \phi'_j(t)=
 \begin{cases}
 A_j,&x_j-1<t<x_j,\\
 -vW,&t\in S_j,\\
 -W,&x_j<t<x_k+v,\quad t\notin S_j,\\
 0,&\text{en el resto}.
 \end{cases}
$$

Las definiciones son casi en todas partes. La unión se toma una sola vez, aun si hay repeticiones. $S_j$ está a la derecha de $x_j$ y tiene longitud $\le k/v\le1$. En consecuencia

$$
 E\le k\big((4vW)^2+(vW)^2+3vW^2\big)\le C v^{5+2\eta}.
$$

Cada fila tiene un número finito de quiebres y el argumento de densidad de §6 se mantiene. Para calcular pérdidas se pueden desanclar las rampas y hacerlas cero lejos a la izquierda. El valor de la lista constante en $x_i$ es entonces $A_i$.

### 7.2. Controles ordinarios uniformes

Presento todas las comparaciones bajo los brownianos sin deformar y los núcleos independientes. Para cada orden $m$ fijo el conjunto de fallos tiene probabilidad $\le C_{\eta,m}v^{-m}$. Se presupone $T\ge v^{1200}$, $v$ grande. Además de los controles de §6 exijo los siguientes, simultáneos en los índices.

* Para $2\le j\le k$,

$$
 \sup_{s\le v}(B_j-B_{j-1})(s)\le C v^{1+\epsilon}.
$$

En efecto, a partir de $v$ y mirando hacia atrás, la diferencia de incrementos es un browniano de varianza cuatro con deriva $-1/(k+1)$. El máximo desde ese punto tiene cola exponencial de parámetro $1/(2(k+1))$. El valor en $v$ tiene media $\le v$ y varianza $4v$. Basta la unión sin pedir independencia entre el valor y esos incrementos. Se sigue $B[i,0]\le C v^{2+\epsilon}$ para toda fila.

* En $[-v-1,2v]$ todos los $B_j$ tienen módulo absoluto $\le C v$ y sus incrementos satisfacen $|B_j(t)-B_j(s)|\le C v^\epsilon(1+|t-s|)$. Se aplica reflexión en el intervalo completo y en las $O(v)$ ventanas unitarias. Para cada ventana de radio uno alrededor de $x_i$, las seminormas $\beta$ son $\le C_\eta v^\epsilon$ para todas las curvas, por el encadenamiento de §6 con $p$ suficientemente grande.

* En todo el eje $P(x;y_i)\le C v^2-4|x|$ y en la diagonal $P(x_i;y_i)\ge-Cv^2$. Para $x\in[-v-1,2v]$ hay acceso y

$$
 \begin{aligned}
 P(x;y_i)-P(x_i;y_i)&\le C v(1+|x-x_i|),\\
 P(x;y_i)-P(x_i;y_i)&\le
 C_\eta v^\epsilon(|x-x_i|+T^{-2/3})^\beta
       + C v(|x-x_i|+T^{-2/3}) &&(|x-x_i|\le1).
 \end{aligned}
$$

Para la cota global se usa §2.1 a tolerancia $v^2$. En el centro de cada pareja, la corrección determinista de §2.3 cuesta $O(v^2)$ y el resto del puente se acota por $v^\epsilon$ con alta probabilidad. En la ventana de radio uno la segunda cota de incrementos usa (Espacial) con el exponente $\beta$ anterior. En general se encadenan ventanas unitarias de la caja, trasladando el eje e inclinando el precio para cada una como en §2.3. Tanto la oscilación del centrado $O(v)$ como la oscilación del puente $O(v^\epsilon)$ se pagan a lo sumo $C(1+|x-x_i|)$ veces. La unión se hace sobre $O(kv)$ ventanas deterministas. Para el paisaje, la parábola y el módulo de DOV dan las mismas dos cotas sin los términos de red, usando umbral $v^{\epsilon/2}$ para absorber el logaritmo en el módulo $\beta<1/2$.

En particular, para toda lista, con extremo $x$ y cualquier $i$,

$$
 L_B(p)-B_i(x_i)+P(x;y_i)-P(x_i;y_i)
        \le C v^{2+\epsilon}-2|x|.
 \tag{Global de listas}
$$

Se usó $L_B(p)\le U_i(x)+B[i,0]$ y $U_i(x)\le 2|x|+v^2$. Con extremo fijo $x=x_i$ se puede retirar el campo en esa misma desigualdad.

### 7.3. Primera fila que cobra pendiente positiva

Si no hay un segmento positivo de longitud no nula, la pérdida frente a la diagonal es al menos $A_i\ge vW$, que domina (Global de listas) para $v$ grande. De lo contrario sea $m_0$ el índice del primer segmento positivo en el recorrido desde $-\infty$. Su comienzo es $t_0=\max(p_{m_0+1},x_{m_0}-1)$, con $p_{i+1}=-\infty$. Se cumple $x_{m_0}-1\le t_0<x_{m_0}$ y $x\ge t_0$. El tiempo positivo total es $\le1$ por el orden de las filas y la mayor pendiente positiva cobrada es $A_{m_0}$. A partir de $x_{m_0}$ toda fila visitada tiene derivada $\le-W$ hasta $x_k+v$. Si $x\ge x_k+v$ se pierde así al menos $vW$ y de nuevo basta (Global de listas).

Queda $x\in[-v-1,2v]$. Si $m_0<i$, la pérdida determinista es al menos

$$
 W\big((i-m_0)+(x_i-x_{m_0})+(x-x_{m_0})_+\big).
 \tag{Filas omitidas}
$$

La parte ordinaria hasta $t_0$, incluida la primera fila positiva hasta ese corte, es exactamente

$$
 B_{m_0}(t_0)+
       \sum_{j=m_0+1}^i (B_j-B_{j-1})(p_j).
$$

Todos esos $p_j$ son $\le t_0\le v$. De §7.2 cuesta a lo sumo $C v+C v^{1+\epsilon}(i-m_0)$. Desde $t_0$ quedan a lo sumo $m_0$ incrementos con longitud total $\le 3v+1$, de costo $\le C v^{1+\epsilon}$, y restar $B_i(x_i)$ cuesta $Cv$. El exceso del campo es $\le C v(2+x_i-x_{m_0}+(x-x_{m_0})_+)$ porque $x\ge x_{m_0}-1$. Todo se absorbe en (Filas omitidas), ya que $i-m_0\ge1$ y $\eta>\epsilon$. La misma prueba cubre el supremo sin campo en el extremo fijo.

Si $m_0=i$ y $x\ge x_i+1/v$, todas las filas visitadas durante $(x_i,x_i+1/v)$ tienen derivada $-vW$ por el término de índice $a=i$ de cada unión $S_j$, $j\le i$. La pérdida es al menos $W(1+x-x_i-1/v)\ge (W/2)(1+x-x_i)$ para $v\ge2$. La cuenta precedente con $i-m_0=0$ acota el costo ordinario incluido el campo por $C v^{1+\epsilon}+C v(1+x-x_i)$, que también queda absorbido.

### 7.4. Desviaciones pequeñas con todas las filas disponibles

Quedan $m_0=i$, $p_i>x_i-1$ y $x<x_i+1/v$. Defino

$$
 D_-=\sum_{j=1}^i(x_i-p_j)_+,\qquad
 r_+=(x-x_i)_+,\qquad D=D_-+v r_+ .
$$

Toda la lista está en la ventana de radio uno. La pérdida determinista es $\ge WD$. Para verlo, en $[x_i-1,x_i]$ la pendiente de la fila activa $j$ es $\le A_i-W(i-j)$. Si la lista ya terminó, se extiende con pendiente cero y se pierde al menos $Wi$ por unidad. Así se paga $W$ por cada tiempo de paso $p_j$ ya transcurrido, contado con multiplicidad. Integrar da $W D_-$, incluso ante empates. El tramo derecho pierde $vWr_+$ como en §7.3.

Para cada $1\le j<i$ escribo $a_j^-,a_j^+$ para las longitudes a izquierda y derecha de $x_i$ en $[p_{j+1},p_j]$. Escribo además $a_i^\pm$ para las longitudes del intervalo entre $p_i$ y $x_i$ a cada lado. Se tiene

$$
 a_i^-\le D_-,\qquad
 \sum_{j<i}(i-j)a_j^-\le D_-,\qquad
 \sum_{j=1}^i a_j^+=r_+.
$$

La segunda cota integra la misma cuenta de tiempos transcurridos. El primer incremento de la lista puede tener signo contrario y por eso se lo acota en módulo por separado. Por Hölder,

$$
 \begin{aligned}
 \sum_{j<i}(a_j^-)^\beta
 &\le D_-^\beta
       \left(\sum_{n=1}^{i-1} n^{-\beta/(1-\beta)}\right)^{1-\beta}
       \le C_\eta D_-^\beta v^{1-2\beta},\\
 \sum_{j=1}^i(a_j^+)^\beta
 &\le v^{1-\beta} r_+^\beta
       = v^{1-2\beta}(v r_+)^\beta.
 \end{aligned}
$$

Con las seminormas de §7.2 resulta

$$
 L_B(p)-B_i(x_i)\le C_\eta v^{1-2\beta+\epsilon}D^\beta .
$$

Como $D\ge|x-x_i|$, el incremento del campo añade a lo sumo $C_\eta v^\epsilon D^\beta+C v D+C_\eta(v^\epsilon T^{-2\beta/3}+vT^{-2/3})$. El término lineal se absorbe en $WD/2$ y el de red es $o(v^{-1})$. El supremo en $D\ge0$ de las potencias restantes menos $WD/2$ es de orden

$$
 O_\eta\left(
 v^{[1-2\beta+\epsilon-(1+\eta)\beta]/(1-\beta)}
 \right)=O_\eta(v^{-1}),
$$

pues $2-4\beta+\epsilon=3\eta/16<\beta\eta$. Otra vez la misma estimación vale retirando el campo en el extremo fijo.

### 7.5. Cierre de la variante

La lista constante sigue siendo admisible para los dos supremos. Las secciones 7.3–7.4 dan un error simultáneo $\le C_\eta/v$ tras sustraer las dos puntuaciones de la diagonal. La densidad de §6 cuesta ahora $e^{C v^{5+2\eta}}$ en norma dos. Con $l=\lceil\exp(v^{5+3\eta})\rceil$, el costo al cambiar la ley es $O(v^{-1})$ por el factor $u^{-1/10}=l^{-1/15000}$. La hipótesis $T\ge\exp(\exp(v^{5+\delta}))$ absorbe $l^a$ en el exponente de la condición requerida para (Horizonte finito) porque $5+3\eta<5+\delta$. Se recupera (Mejora candidata) con exactamente el mismo orden de intervención del suavizado, la densidad y la evaluación en relojes ordinarios.

**Control finito de las pérdidas.** Contrasté las cuatro cotas deterministas de §§7.3–7.4 en 330600 listas, sin discrepancias. Usé $v=2,3,4$, $1\le k\le v$, centros ordenados con repeticiones en $\{-1,-1/v,0,1/v,1\}$. Para cada $1\le i\le k$ se enumeraron los tiempos ordenados con repeticiones en la unión de los conjuntos $x_j+\{-1-1/v,-1,-1+1/v,-1/v,0,1/v,2/v\}$ y $x_k+v+\{-1/v,0,1/v\}$. Los cálculos fueron enteros en unidades $1/v$ de tiempo y $W/v^2$ de puntaje. Los casos de ausencia de pendiente positiva o fin tras la zona de descenso, filas omitidas, salida a derecha de al menos $1/v$ con primera fila $i$ y régimen local dieron respectivamente 144504, 149443, 30364 y 6289 listas. La comprobación sólo sirve para detectar errores a tamaño pequeño. La prueba de los cuantificadores está en las desigualdades anteriores.

## 8. Fuentes y alcance

Rutas relativas a `avances/auditoria_kpz/`. Registro de los archivos leídos y pasajes usados, con hora de Chile y SHA-256 calculado sobre sus bytes. Para las fuentes 70, 72 y 74 y los resultados externos aproveché también la comprobación de enunciados efectuada durante la revisión precedente de N297. Los pasajes de 24 y 26 se consultaron para distinguir las tasas de la ruta de escalas propias. No se usan como sustituto del descuento arbitrario de §2.1.

| Archivo | Líneas | Hora local | SHA-256 |
|---|---|---|---|
| `lecturas/intercambio_cuantitativo.md` | 1–331 | 2026-12-15T04:00:32 | `b7e92149360b63762d53a124d1919577bcb8c2782954a8a70a7cc0e1217e8ce2` |
| `lecturas/horizonte.md` | 1–398, especialmente 246–290 | 2026-12-15T03:54:10 | `a19bd033d8727e0191f594f6360c95862afd25157eb0197e9eebf08cdaec640f` |
| `alternativas/finito_barreras.md` | 1–23 | 2026-12-15T03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| `alternativas/finito_entrada.md` | 1–44 | 2026-12-15T03:25:44 | `1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b` |
| `prueba/00_introduccion.md` | 1–71 | 2026-12-15T03:49:18 | `d95aeb9adc4b0b744adf86ac4c2664f2a1cf5134927cf89d7e7b756d92c828fe` |
| `prueba/01_modelo.md` | 5–22 | 2026-12-14T18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| `prueba/16_difusivo.md` | 1–10 | 2026-12-14T19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| `prueba/22_escalas.md` | 39–64 | 2026-12-14T20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| `prueba/23_puentes.md` | 51–84 | 2026-12-14T20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| `prueba/24_tramos.md` | 1–54 | 2026-12-14T20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| `prueba/26_cuatro.md` | 1–88 | 2026-12-14T23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| `prueba/53_browniano.md` | 34–47 | 2026-12-15T01:09:01 | `e844e540da3eb6b29d5d7192086c9dc87d614e892a2d669f0001f89542b13726` |
| `prueba/55_cocientes.md` | 45–82 | 2026-12-14T22:39:09 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| `prueba/60_compacidad.md` | 1–217 | 2026-12-14T18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| `prueba/61_conversion.md` | 1–79 | 2026-12-14T23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| `prueba/70_interfaces.md` | 5–58 | 2026-12-15T00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `prueba/72_unicidad.md` | 1–250 | 2026-12-15T03:47:20 | `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0` |
| `prueba/74_osbd.md` | 1–75 | 2026-12-14T22:45:07 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |

Las fuentes externas consultadas en su versión arXiv son [DOV v7](https://arxiv.org/abs/1812.00309v7), en particular §§2, 8 y 10, [BSS v8](https://arxiv.org/abs/2203.13242v8), §2 y apéndice D, y [Dauvergne v4](https://arxiv.org/abs/2302.00097v4), (1), corolario 1.3 y observación 1.5. Tomo sus resultados externos en los enunciados indicados, sin emitir dictamen sobre las pruebas internas completas de esos artículos.

La segunda lectura de N317 se refiere al paso desde (CI), no a los mecanismos que pudieran producir (CI). El núcleo anterior se utiliza en las afirmaciones de equilibrio, momentos y regularidad citadas en §2. No se reauditaron aquí las construcciones anteriores de esas leyes ni la identificación del conjunto de precios interiores. La variante de §7 queda separada para comprobación independiente.
