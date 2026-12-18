# Ocupación y masas para una entrada extensa

## 1. La afirmación

Mantenemos (CU) en compactos interiores y los relojes ordinarios. Usamos $B=T^{1/3}$, $b_0=\sigma B$, $w_T=\tau B^2$, $x_i=i/w_T$. El dato inicial de alturas enteras $a_i$ de [leyes §2](leyes.md) cumple
$$
       |a_i+\rho i-b_0(F(x_i)+E_i)|\le C_0 .
$$
Aquí $F$ es determinista con constante Lipschitz y valor absoluto en cero acotados por $C_0$. Para $E_i$ se admite cero, $\beta(x_i)$ con $\beta$ browniano bilateral de varianza dos, o $(h_i-h_0+\rho i)/b_0$ en el equilibrio ordinario. La entrada completa, incluidos los errores, es independiente de todos los relojes desde el instante inicial. Se toma $\lambda=0$ si $E=0$ y $\lambda=1$ en los otros dos casos.

En [cercanos](cercanos.md) se puede sustituir cada consulta por el valor entero $N_j=\max_i(a_i+H_{0,T}(i,j))$ con $|j-cT|\le L_0 B^2$. Siguen valiendo (MasaCercana) y (MasaExcepcion). Los datos de las distintas consultas pueden estar acoplados entre sí y ser diferentes, siempre que en conjunto sean independientes de las fuentes y las copias auxiliares. Se permite incluir en la cubierta de (MasaExcepcion) un fallo medible en las entradas y de probabilidad $\le C e^{-d U^3}$, además de los fallos medibles en los intervalos individuales. Los últimos también pueden ver la entrada, con la misma condición de suma de probabilidades.

Para una única entrada de esta clase se cumplen además (SumaAislada), (MomentosOcupacion), (CambiarCelda), (TiempoLocal) y (Ocupacion) con la misma interpretación de los [niveles de ocupación](ocupacion.md) para
$$
 \begin{aligned}
      X_T(y)&=(N_{j(y)}+\rho j(y)-Tv(\rho))/b_0,\qquad
                  j(y)=\lfloor cT+w_Ty\rfloor,\\
      X(y)&=\max_x\{F(x)+\lambda\beta(x)+\mathcal L(x,0;y,1)\}.
 \end{aligned}
 \tag{OcupacionExtensa}
$$
La referencia emplea un paisaje independiente de la entrada límite y la comparación conjunta con el campo se hace sobre su futuro. El caso $F=0$ incluye tanto el plano entero como la corriente en equilibrio ordinario con ancla inicial en cero. Se puede restar la deriva de [ocupación](ocupacion.md) conservando las mismas convenciones y uniformidades.

## 2. Control del origen en intervalos separados

Con (AnillosElegidos) de [anillos](anillos.md) exigimos siempre que $0$ se incluya junto con $M(U)$ en el conjunto de índices. Sea $i_0$ el entero más cercano a $j-cT$. Para cualquier $\varepsilon>0$ fijo pequeño, si $B\ge U^2$, salvo probabilidad $C_\varepsilon e^{-d_\varepsilon U^3}$ en la entrada,
$$
       |a_i+\rho i-a_{i_0}-\rho i_0|
         \le C U^2 B+\varepsilon (U/B)|i-i_0|
                                  \qquad(i\in\mathbb Z).
 \tag{AnilloEntrada}
$$
Para el equilibrio aplicamos por traslación (Ventanas) de [coeficiente §2](../coeficiente.md), con penalización $\varepsilon U/(2B)$ y umbral $U^2 B$. En el caso del browniano basta el máximo de cada rama con deriva negativa, con la misma escala por $b_0^2/w_T=\sigma^2/\tau$. La variación de $F$ cuesta $C|i-i_0|/B$ y se absorbe con $U$ grande. Los redondeos de la entrada sólo agregan una constante.


En el éxito de las pruebas por intervalos de [anillos §2](anillos.md), usamos primero el centrado a velocidad $c$ para todo camino que termine en $j$. Al sumar los techos como en [anillos §3](anillos.md) se obtiene, sin restricción en la fila inicial $i$,
$$
       \sum_k Z_k(c)
          \le C_1 U^2 B-\tfrac a2 (U/B)|i-j+cT|.
$$
En efecto la suma de las oscilaciones domina la distancia inicial a la recta y $D_k/r_k^{1/3}\ge U/B$. El camino desde $i_0$ construido con los pisos de la misma dirección tiene valor centrado $\ge-C_1 U^2 B$. Sumando los precios de entrada y tomando $\varepsilon<a/4$ en (AnilloEntrada), todo origen ganador debe satisfacer
$$
                       |i-j+cT|\le H U B^2
$$
para un $H$ fijo. Aquí $a$ es la constante de (AnilloSuperior). Como en [anillos](anillos.md), el valor necesario de $H$ se elige después de las constantes de los techos y pisos y antes de reducir $d_0$ y aumentar el umbral de $U$. El ganador optimiza entre sus puntas. El paso inductivo de (Anillos) se inicia ahora con esta cota en vez de la de un origen fijo. Se obtiene la misma localización en todos los intervalos elegidos y sus colas. El único error adicional es medible en la entrada.

Así podemos efectuar el procedimiento completo de [cercanos §§2–5](cercanos.md). En (Reserva) se dejan fijos todos los datos de entrada y el evento de fallo evitable puede depender de ellos. Un fallo sólo de las entradas no ocupa ningún intervalo. Para calcular los precios hasta el primer corte se usa la optimización con la entrada extensa. Son precios enteros en listas finitas después del recorte y se miden sin los relojes libres del intervalo. Los máximos existen por la finitud del cono de antepasados de cada destino a tiempo finito. El argumento condicional de las celdas y la suma por primer éxito quedan inalterados. Esto demuestra las dos cotas de masa.

En [aisladas](aisladas.md) se agrega también el índice cero. Las completaciones conservan la entrada. Las dos opciones para integrar siguen disponibles, asignando los fallos de entrada al grupo de los fallos ajenos a $I_l$. Al quitar dichas excepciones se recupera la independencia de los relojes libres al condicionar en la entrada y el resto usado. La cancelación por inversión y las cotas de [ocupación §§2–3](ocupacion.md) se aplican a las alturas enteras resultantes.


## 3. Acoplamiento de una sección completa

Usamos (PaisajeConTasa) de [campo](../campo/campo.md) de parámetro $J=\exp(\kappa(\log T)^{1/40})$. Por separado acoplamos los datos iniciales con el dato continuo, de forma que para $|x_i|\le J$ salvo costo de potencia en $T$,
$$
                    |E_i-\lambda\beta(x_i)|\le J^{-5}.
$$
Para $E=0$ o el propio browniano se puede usar igualdad. En el caso estacionario se aplica (PerfilPotencia) de [perfil](../tasas/perfil.md) con $n=\lceil J w_T\rceil$ en $[-1,1]$. Una distancia BL de orden $n^{-\gamma}$ permite un acoplamiento con distancia y fallo de orden $n^{-\gamma/2}$, aproximando los indicadores de cerrados por sus vecindades Lipschitz y usando el teorema de Strassen. El factor al cambiar la altura es $\sqrt n/b_0=O(\sqrt J)$ y el cambio de argumento es $x\mapsto w_T x/n$. Se tiene $\chi w_T/b_0^2=2$. La pérdida es menor que cualquier potencia fija de $J$ en el denominador para $T$ suficientemente grande. Las variables adicionales del dato se completan por su ley condicional. Estos dos acoplamientos, el de entradas y el del campo futuro, se toman independientes.

Para $|y|\le R$ fijo, podemos exigir que los dos máximos en (OcupacionExtensa) se logren en radio $J/2$, salvo costo $\le C e^{-d J^3}$. En la red esto usa el techo global (TechoRecta) con ambas puntas, de [techos](../cuantitativo/techos.md), a parámetro $D=\zeta J$ para $\zeta$ fijo pequeño. Lo mismo vale en el continuo. El mínimo de las posiciones absolutas en el techo es acotado por $R+1$ por la salida. El competidor en cero tiene precio del núcleo al menos $-C D^2$ por (PisoCaja). En la entrada respecto de cero, la fluctuación está acotada por $C D^2+(k/4)D|x|$ en las respectivas unidades, con $k$ del techo, por (AnilloEntrada) o su versión browniana y el control de $F$. La variación de los centros por trasladar la fila de llegada en el centrado de [techos](../cuantitativo/techos.md) es de orden $1/w_T$ en espacio y se mantiene el precio con las filas reales. Para $|x|>J/2$ se pierde al menos $k D(J/2-R-1)$ en el techo, que domina los términos en $D^2$ al tomar $\zeta$ suficientemente pequeño. En detalle, el mayorante relativo al precio de entrada en cero es $C D^2+C_R D-(3k/4)D|x|$. Esto verifica el recorte uniforme. Agotando por una sucesión de $J$ crecientes con fallos sumables se obtiene también la existencia y continuidad en los destinos del máximo continuo.

En la ventana restante usamos el acoplamiento del campo. Para $x_i\le x<x_{i+1}$ el núcleo crudo $A_T(x,0;y,1)$ es exactamente $A_T(x_i,0;y,1)$, pues el inicio tiene tiempo cero. Así en el éxito $\mathcal L(x,0;y,1)$ y $\mathcal L(x_i,0;y,1)$ difieren a lo sumo en $2J^{-5}$. La variación de la entrada continua en esas celdas es a lo sumo $C J^{-5}$ salvo costo de potencia, por la cota Lipschitz y el máximo gaussiano en $O(J w_T)$ celdas de paso $1/w_T$. El redondeo en la entrada cuesta $C_0/b_0$. Comparar el máximo discreto en radio $J$ con el continuo, usando el recorte a $J/2$ para los testigos, da
$$
      \mathbb P\{\|X_T-X\|_{[-R,R]}>C J^{-5}\}\le C J^{-70}.
 \tag{SeccionExtensa}
$$
Se usa el centrado de la llegada real, que hace aditivos los precios en la composición.

Esto permite repetir [ocupación §4](ocupacion.md), usando directamente (SeccionExtensa) para las integrales continuas de la sección cruda. Para el paso a un límite conjunto con la densidad triangular se puede tomar en cada acoplamiento la sección continua $X$ en vez de interpolar $X_T$. Su ley es la misma al fijar el dato límite. La existencia y los momentos de la referencia se pueden verificar en una sucesión auxiliar de entradas redondeadas con tolerancia $C_0+1$ si la tolerancia original no permite redondear para todo $T$. Los momentos de las densidades son uniformes y las comparaciones por convolución se hacen después para cada pareja de datos. Se concluye (TiempoLocal) y (Ocupacion) con las uniformidades indicadas.

