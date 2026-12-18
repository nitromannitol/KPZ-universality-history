# Revisión independiente de los incrementos en filas y en tiempo

**13 de diciembre de 2026. Dictamen favorable** para [(1)–(4) de 98](98_incrementos_en_dos_direcciones.md), versión de prefijo SHA-256 4b14b1485ff86c37. Los cuatro signos de comparación son correctos. Las pérdidas de potencia permiten las dos uniones y los cortes adaptativos dentro de la caja. Para el redondeo del último intervalo conviene añadir $T$ a la malla entera cuando $T$ no es entero. Esto mantiene todas las comparaciones dentro de la caja.

## 1. Duraciones con déficit

Trabajo en las $m$ filas independientes de Poisson de tasa uno de la caja determinista de [98, §1]. En [90, §2, (2)](90_costo_de_visitar_todas_las_filas.md) se puede fijar el grado de crecimiento $\nu=2$. La cota superior admite **toda duración**, incluso cero. La restricción $[\ell/4,4\ell]$ recae en la pendiente de la tangente y, para la cota inferior, en la pendiente efectiva. Esto se verifica también en la deducción por bloques. En [44, §4.1, (6a)–(6b)](44_base_de_la_induccion.md) se fijan los factores de comparabilidad antes de las uniones. En bloques de tamaño comparable con $m_b$ el error por fila dividido por $D$ cuesta $K m_b^{-2/3}\le K\ell^{-1/30}$. Para la superior se usa la misma tangente y convexidad de $(\sqrt x-1)^2$. Para la inferior se reparten las duraciones proporcionalmente. Se puede tomar el intervalo abierto en la inferior por redondeo interior con factores de comparabilidad algo ampliados.

En cualquier cadena de déficit $\le B$, el peso de una banda con sus tiempos heredados es al menos su libre menos $B$. De otro modo, reemplazar en esa banda mejoraría el peso total en más de $B$. Incluso en cortes repetidos o elegidos en marcas, las filas de las partes vecinas son disjuntas y las marcas de distintas filas no pueden coincidir en tiempo. Se pueden usar puntas cerradas de la banda para el reemplazo.

Sea $j$ la altura de la banda madre, $\theta$ su duración por fila en el rango anterior, e $i\ge j/4$ la altura de la banda hija. Usando la cota inferior en la madre y las superiores en hija y complementos, restando la tangente común y descartando las pérdidas cuadráticas de los complementos, queda
$$
 c i\sqrt\theta\,(\sqrt{\theta_i/\theta}-1)^2
             \le B+K D(j^{1/3}+j\ell^{-1/30}).
$$
En efecto las sumas de las alturas y de las duraciones son las de la madre, y la suma de las raíces cúbicas de las hasta tres alturas es $\le3j^{1/3}$. No se condiciona la cota en las puntas heredadas. De aquí sale exactamente el error de [98, §2] en la raíz del cociente.

Si $j>4d$, los bloques inicial y final de $\lceil3j/4\rceil$ filas se superponen en más de $d$ filas, por lo que alguno contiene la banda buscada. La suma de $j^{-1/3}$ y la de $j^{-1/2}$ sobre los tamaños sucesivos están dominadas por sus últimos términos salvo constante. El término $\ell^{-1/60}$ se repite a lo sumo $O(\Lambda)$ veces. En conjunto el error es
$$
             K(d^{-1/3}+\ell^{-1/60})+C\sqrt{B/(dD)} .
$$
Para $B=B_0$, $d\ge H/2$, los exponentes de decaimiento respectivos son al menos $1/300,1/60,39/8000$. Para $B=D\Lambda^{C'}$ y $d\ge M_0$, con $K\le C\Lambda^p$, basta tomar $C_0>\max(3p,2p+C')$ después de fijar las probabilidades de fallo. El factor $p$ se obtiene de [90, (2)] y de la suma, independientemente de $C_0$. Ambas sumas son $o(1)$. Partiendo de $\theta=\ell$, la misma cota en toda suma parcial permite multiplicar las razones sin salir del rango de pendientes, por ejemplo tomando logaritmos. Esto justifica (1) sin suponer antes la pendiente de la hija.

En un corte después de $a$ filas las dos duraciones son $t$ y $T-t$, con alturas $a$ y $m-a$. Si ambas alturas son al menos $2\ell^{1/4}$, los errores se acotan por $K(\ell^{-1/12}+\ell^{-1/60}+\ell^{-999/8000})=o(e)$. Por tanto el corte sirve para $X_a$ y $Y_{a+1}$ con la zona original. En particular la anchura $e$ no se deduce de aplicar (1) sólo al tamaño $H$.

## 2. Ley de las fronteras

Para cada signo adjunto una fuente independiente en la fila cero de tasa $\lambda$ y diferencias iniciales independientes de masa $(1-\lambda^{-1})\lambda^{-k}$, $k\ge0$, independientes también de todos los relojes. Los dos sistemas usan las mismas marcas físicas. Se puede tomar independientes sus datos auxiliares. Para $\ell$ suficientemente grande $C_2e\le1/2$ y $\lambda_\pm>1$.

Detallo la independencia usada en §3. En una fila nueva la cadena de la diferencia, dadas las épocas de la superposición de entrada y reloj propio, hace pasos $+1$ de probabilidad $1/(1+\lambda)$ y pasos $-1$ reflejados en cero de probabilidad $\lambda/(1+\lambda)$. Se conserva en la lista el lazo $0\to0$. La ley geométrica satisface balance detallado. Invirtiendo la lista hasta un tiempo determinista, los aumentos de la salida se convierten en pasos de descenso o lazos. En cada paso inverso la probabilidad conjunta de esos dos tipos es $\lambda/(1+\lambda)$ independientemente del estado y del pasado inverso. Así los indicadores son independientes entre sí y del estado de arranque inverso. Las épocas también son independientes de ese estado por estacionariedad condicional en la lista. La historia de aumentos de la salida es entonces de Poisson de tasa $\lambda$ e independiente de la diferencia terminal.

Inductivamente, la historia de entrada de la fila nueva es independiente del vector de diferencias terminales anteriores. Al añadir el reloj propio y la diferencia inicial, ese vector sigue siendo independiente de los tres datos juntos. La nueva diferencia terminal y la nueva historia de salida son funciones de esos datos, pues la altura absoluta se cancela. Junto con la independencia de una fila, esto prueba la ley producto de todas las diferencias terminales y su independencia de la historia de salida de la última fila. Es la construcción finita de [91, §1](91_dos_tableaux_y_el_indice_del_salto.md), con la misma inversión que [67, §2](67_defecto_medio.md). No se necesita independencia de la altura inicial $F_a(0)$ y su incremento hasta $t$.

Para media geométrica $\mu=1/(\lambda-1)\asymp D$, el logaritmo de la transformada centrada es
$$
          -\mu z-\log(1-\mu(e^z-1))\le C D^2 z^2
                          \qquad(|z|\le c/D).
$$
Es válida en ambos signos de $z$ por Taylor con $|\mu(e^z-1)|\le1/2$. Se obtiene error $C_A D(\sqrt{r\Lambda}+\Lambda)$ para $r$ diferencias a tiempo fijo y $C_A(\sqrt{u\Lambda}+\Lambda)$ para un incremento de duración $u$ de cada salida o fuente. Se pueden imponer todas esas estimaciones por unión sobre tiempos de la malla y etiquetas, con potencia de fallo arbitraria, pues $m\le\ell^2$ y $T\le\ell^3$.

## 3. Elección del borde y escala del margen

La recurrencia por máximos representa dos posibilidades de comienzo. Una usa la fuente hasta $v\le t$ y luego las filas físicas. La otra arranca en la fila $j$ con $F_j(0)$ y después sólo usa las filas $j,\ldots,a$. En la rejilla de [97, §4](97_llegadas_de_la_canonica_y_datos_exteriores.md) se puede asignar ese valor inicial a una entrada en el vértice $(0,j)$, dejando los pasos entre filas de peso cero. Esto impide sumar varias veces valores iniciales al recorrer filas en tiempo cero. El peso de cada arista temporal es el indicador de que la marca correspondiente pertenece a la fila, incluida la fuente.

Pongo $\delta=\pm C_2e$ y $b=t/(a\ell)-1$. El exceso determinista sobre $\beta t+aD$ dividido por $aD$ es
$$
                 \delta(1+b)+(1+\delta)^{-1}-1
                        =\delta b+\delta^2/(1+\delta).
$$
Para $|b|\le C_3 e$, $C_2\ge10(C_3+1)$ y $|\delta|\le1/2$ es al menos $(2/3-1/10)C_2^2e^2$. El error inferior al sumar las dos variables que dan $F_a(t)$ es $K D\sqrt a$ por §2.

Para $+$, comenzar en $j$ aporta sobre la tangente a lo sumo
$$
 D\left(1-\frac{j C_2e}{1+C_2e}\right)
            +K D(\sqrt a+a^{1/3}+a\ell^{-1/30}).
$$
El $1$ cuenta la fila $j$ en la duración posterior. Para $-$, comenzar en la fuente aporta a lo sumo
$$
          -C_2 e v/D+K D(\sqrt a+a^{1/3}+a\ell^{-1/30}).
$$
La cota de la fuente para $v$ arbitrario resulta de redondear hacia arriba y usar $v\le t\asymp\ell a$. [90, (2)] permite $t-v=0$ y también $t/(a-j+1)$ muy grande porque se usa en ambos casos la tangente de $\ell$.

Dividiendo los cuatro errores $D,D\sqrt a,Da^{1/3},Da\ell^{-1/30}$ por $e^2aD$, se obtienen cotas $\ell^{-9/40},\ell^{-1/10},\ell^{-17/120},\ell^{-1/120}$ para $a\ge\ell^{1/4}$. El margen es estricto aun multiplicando los errores por $K$. Queda forzada la fuente para $+$ y una fila inicial para $-$.

## 4. Cuatro cruces y cortes adaptativos

Escribo las puntas como $(t,a)$ y $s=t+u$. Una libre se inicia en $(0,1)$ aunque no recoja marcas de la primera fila. El comienzo de fuente está debajo y el de fila inicial está a la misma altura o encima. En los cuatro pares siguientes la relación de orden se invierte o iguala al final de la parte temporal común. En la rejilla cada salto vertical atraviesa todos los vértices intermedios. Se tiene un encuentro en una fila física, incluso si ocurre en tiempo cero. Se intercambian las colas, dejando a cada prefijo su propio peso inicial. La suma de los pesos del par original queda acotada por la de los máximos para las puntas intercambiadas.

| Punta estacionaria | Punta libre | Desigualdad resultante |
|---|---|---|
| $F^+_{a+n}(t)$ | $X_a(t)$ | $F^+_{a+n}(t)-F^+_a(t)\le X_{a+n}(t)-X_a(t)$ |
| $F^-_a(t)$ | $X_{a+n}(t)$ | $X_{a+n}(t)-X_a(t)\le F^-_{a+n}(t)-F^-_a(t)$ |
| $F^+_a(t)$ | $X_a(s)$ | $X_a(s)-X_a(t)\le F^+_a(s)-F^+_a(t)$ |
| $F^-_a(s)$ | $X_a(t)$ | $F^-_a(s)-F^-_a(t)\le X_a(s)-X_a(t)$ |

Para los últimos dos cruces basta observar que a tiempo $t$ la trayectoria más larga todavía está a altura $\le a$. No se usa un orden estocástico entre ambos sistemas.

En la malla $\{0,1,\ldots,\lfloor T\rfloor\}\cup\{T\}$ los errores de §2 son $\le K D\sqrt n$ y $\le K(1+\sqrt u)$. La variación de las medias es $O(nDe)$ en filas y $O(ue/D)$ en tiempo. Se absorben porque $e\sqrt H\le\ell^{-3/400}$, incluso ampliando el rango temporal en dos unidades. Para una zona inicial de anchura $C e$ con $C$ fijo, los cambios de fila, tiempo y redondeo alteran el cociente de pendiente como máximo en $O(H/a+1/(\ell a))=o(e)$. Se puede elegir primero $C_3>C+1$ y luego $C_2$.

Entre dos puntos sucesivos de la malla la oscilación de cada libre requerido es $O(K)$ por la comparación temporal. Esto cubre ambos límites en las marcas. Para (2) se redondea cada altura por separado, sin suponer monotonía temporal de la diferencia entre filas. Para (3) basta redondear ambas puntas, cuyo costo en la media es $O(1)$. La inversión conjunta $a\mapsto m+1-a$, $t\mapsto T-t$ da en $Y$ las diferencias $Y_{a-n}(t)-Y_a(t)$ e $Y_a(t-u)-Y_a(t)$ en el dominio reflejado.

El evento final sólo involucra las marcas físicas y contiene el acierto en la ley ampliada. Por tanto conserva la cota de fallo en la marginal. Se puede elegir después la cadena, la banda, sus cortes y los límites laterales. Las leyes geométricas y de Poisson se emplearon antes de esa elección en una malla determinista. El resultado no atribuye esas leyes condicionales a un corte elegido con el ambiente.
