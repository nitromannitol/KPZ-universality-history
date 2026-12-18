# Caminos disjuntos y coalescencia en la escala transversal

Se supone (CU) en un intervalo abierto, con pendiente $\rho$ en un compacto interior $K$, $v=v(\rho)$ y dirección $c=v'(\rho)$. Usamos $B_t=t^{1/3}$, $R_t=t^{2/3}$, y el premio centrado $\mathcal H_t$ de [anticoncentración](anticoncentracion.md), igual a $-\infty$ sin acceso. Los resultados sobre orígenes de equilibrio usan la ley ordinaria y un desempate consistente.

## 1. Costo de un paso con extremos en celdas estrechas

Existen $\delta,\lambda,\kappa>0$ y $s_0$ uniformes en $K$ tales que para $s\ge s_0$ y cualesquiera dos intervalos $I,J$ de longitud $\le\delta R_s$ de posiciones de entrada y salida
$$
     \mathbb E\exp\left\{\frac\lambda{B_s}
              \max_{i\in I,\,j\in J}\mathcal H_s(i,j)\right\}\le e^{-\kappa}.
 \tag{PasoNegativo}
$$
La posición relativa de los intervalos es arbitraria. El exponencial del máximo vacío vale cero.

En efecto (CeldaUna) permite reducir a desplazamientos $cs+O(R_s)$, usando primero su parámetro fijo y después Jensen para todos los menores. En este régimen, al hacer $s\to\infty$, $\delta\downarrow0$ y extraer, los máximos normalizados con $H^+$ convergen en ley a alguna evaluación $L(0,w)$ de [presión](presion.md) §1. Tienen segundos momentos acotados por [G] (Todos), (CeldaUna) y el error de acceso, y momentos exponenciales positivos uniformes a un parámetro fijo. Basta para el déficit comparar con una pareja fija de los intervalos y usar (Pu). La diferencia entre usar $H^+$ y exigir acceso se anula en probabilidad. Se excluyen los casos vacíos. La uniformidad en compactos para la interpolación es la de [G] §§14.1–14.3.

Cada una de esas evaluaciones tiene media **estrictamente negativa**. En efecto $Y(w)\ge L(0,w)$ y $\mathbb E Y(w)=0$ por (Evol) en la misma nota. La igualdad de medias implicaría $X(1)\le L(0,w)-L(1,w)$ casi seguramente. Esto contradice (OrdenConvexo) y la independencia entre $X$ y la losa. Por compacidad se obtiene una media uniformemente separada de cero por abajo para el máximo normalizado con piso en el premio crudo, en el sentido $\mathbb E[\max \mathcal H_s^+/B_s]\le-d<0$ para $\delta$ pequeño y $s$ grande. Aquí $\mathcal H_s^+$ significa $H^++\rho(j-i)-sv$. Taylor en un parámetro suficientemente pequeño, con resto acotado por los momentos indicados, demuestra (PasoNegativo) también en este régimen.

## 2. Ocurrencia disjunta y orden

Un itinerario de celdas en $m$ losas de igual duración $s$ prescribe una celda a cada corte. Se acepta si la suma sobre las losas de los máximos centrados entre sus dos celdas consecutivas supera o iguala un umbral. No exigimos coincidencia de los dos sitios dentro de la celda en un corte. Para itinerarios prescritos, la probabilidad de que se cumplan con listas de marcas cobradas dos a dos disjuntas es a lo sumo el producto de sus probabilidades de aceptación.

Damos el argumento de ocurrencia disjunta para esta aplicación. Sólo se necesita un número finito de filas, por la orientación espacial entre las celdas. En cada losa discretizamos en intervalos temporales, usando los indicadores Bernoulli independientes de presencia de marcas por fila con parámetros $\le1/2$. Se coloca una marca representativa por indicador positivo, con posiciones prefijadas distintas. Con probabilidad tendiendo a uno no hay dos marcas en el mismo intervalo temporal de todas las filas consideradas juntas. En ese caso el orden total es el original. Se admiten como certificados las palabras de marcas con los sitios extremos especificados, pues añadir marcas nunca reduce el premio. La exigencia usa sucesos crecientes en los bits.

Para dos sucesos crecientes $A,B$ de una familia finita de bits, $A\mathbin\Box B$ significa que existen conjuntos disjuntos de unos que garantizan cada suceso. En la última coordenada, de parámetro $p$, las secciones son $A_0\subset A_1$, $B_0\subset B_1$. La sección cero de la ocurrencia disjunta es $A_0\Box B_0$. La sección uno está contenida en la unión de $A_1\Box B_0$ y $A_0\Box B_1$, cuya intersección contiene $A_0\Box B_0$. Por ello la probabilidad se mayora por
$$
 (1-2p)\mathbb P(A_0\Box B_0)+p\mathbb P(A_1\Box B_0)+p\mathbb P(A_0\Box B_1).
$$
Por inducción y $p\le1/2$, se reemplazan las probabilidades por los productos. La diferencia de $\mathbb P(A)\mathbb P(B)$ menos este mayorante es entonces
$p^2(\mathbb P(A_1)-\mathbb P(A_0))(\mathbb P(B_1)-\mathbb P(B_0))\ge0$. El caso sin bits es inmediato. Se itera agrupando los certificados anteriores, y se quita la discretización. La eventual existencia de una pareja vertical sin marcas y certificado vacío no afecta la demostración.

## 3. Número de trayectorias

Para $A,D\ge1$ sea $\mathcal N_T(A,D)$ el máximo número de caminos ordenados de duración $T$ que permanecen en $|x-cu|\le D R_T$ a tiempo $u$, con premios centrados individuales al menos $-A B_T$ y sin compartir **marcas cobradas**. En particular se permiten caminos disjuntos en posiciones. Para todo $m$ con $s=T/m\ge s_0$,
$$
 \mathbb P\{\mathcal N_T(A,D)\ge k\}
 \le \binom{k+N_m}{N_m}^{m+1}
        \exp\{k(\lambda A m^{1/3}-\kappa m)\},
 \qquad N_m=\lceil C_K(1+D m^{2/3})\rceil .
 \tag{Paquete}
$$
Se usa una malla de celdas de longitud $\delta R_s$ en cada corte, que tiene a lo sumo $N_m$ celdas relevantes. Para un itinerario la probabilidad de aceptación a umbral $-A B_T$ es a lo sumo $\exp(\lambda A m^{1/3}-\kappa m)$ por independencia, (PasoNegativo) y Chernoff. Los caminos dan certificados disjuntos. En cada corte las celdas constituyen una sucesión no decreciente de $k$ índices, con a lo sumo $\binom{k+N_m}{N_m}$ posibilidades. Multiplicar y unir prueba (Paquete).


La cuenta se entiende como supremo, admitiendo valor infinito si se pudieran repetir certificados vacíos sin restricción. En las aplicaciones los caminos no coinciden en ningún corte interior. Para $A,D\le C_* k^{1/4}$ y $k$ suficientemente grande tomamos $m=\lceil k^{1/2}\rceil$. Entonces $N_m=O_{K,C_*}(k^{7/12})$ y el logaritmo de la binomial es $o(k)$, mientras que $A m^{1/3}=o(m)$. Se obtiene una probabilidad $\le e^{-\kappa k m/2}$ siempre que $T\ge m s_0$. Para esta conclusión la ordenación en **todos** los cortes es esencial.

## 4. Familias en equilibrio

Desde la entrada ordinaria en tiempo cero se elige siempre el predecesor izquierdo en empates. Para destinos en $1,\dots,l$ a tiempo $T$, con $1\le l\le R_T+1$, sea $K_l(T)$ el número de orígenes distintos de los óptimos elegidos. Para $T\ge1$,
$$
  \boxed{\qquad \|K_l(T)\|_p\le C_{K,p},\qquad 1\le p<\infty .\qquad}
 \tag{Familias}
$$
Elegimos un destino por origen. Por consistencia hacia atrás, si dos de sus trayectorias se encuentran coinciden hasta el origen al retroceder. Los distintos orígenes dan por tanto caminos ordenados que no comparten marcas cobradas.

Para $k\le l$ grande, salvo probabilidad $C_q k^{-q}$ para todo $q$, se tiene simultáneamente lo siguiente, con $a=k^{1/4}$ y coordenada de fila trasladada para poner el tubo alrededor de $cu$.

* Por [G] (TubM) aplicado a los dos extremos de los destinos, todas las trayectorias elegidas permanecen en un tubo de radio $C a R_T$. Se usa el orden y la traslación por un entero a distancia a lo sumo uno de $cT$.
* Todos sus premios centrados, **sin** las alturas de entrada, valen al menos $-C a B_T$. Para verlo se usa el origen fijo del centro del tubo y los puentes desde él hacia la ventana de destinos. Simultáneamente tienen acceso y pérdida centrada $\le a B_T$ salvo el fallo indicado, por [G] §14.1 (Todos) y (ParPu), con constantes aumentadas. El fallo de acceso se acota por $C(1+R_T)e^{-d T}$. En el origen de un óptimo elegido la altura inicial centrada difiere de la de aquel centro en a lo sumo $a B_T$ salvo el mismo orden de fallo, pues el máximo de las oscilaciones iniciales en radio $C aR_T$ tiene norma de cada orden $p>2$ a lo sumo $C_p\sqrt a B_T$ por (EspP). Para una probabilidad de fallo $O(k^{-q})$ en esta oscilación basta tomar $p>\max(2,8q)$. Se compara con el competidor fijo.

Si $K_l(T)\ge k$ en este éxito ocurre (Paquete) con $A,D\le C_* k^{1/4}$. Como $k\le R_T+1$, para $k$ suficientemente grande se tiene $T\ge s_0\lceil k^{1/2}\rceil$. Sumando las colas se prueba (Familias). El otro desempate consistente por la derecha admite el mismo argumento.

Escribimos $\lambda_\rho(T)$ para la probabilidad de que la fila cero en el origen del tiempo tenga algún descendiente elegido en toda la recta. Por el transporte de [Objetivo 1] §22, también es la probabilidad de que los destinos $0,1$ tengan distintos orígenes. En efecto se envía una unidad de masa de cada origen utilizado a su primer destino, bien definido por el cono. La monotonía identifica a los receptores con los cambios de origen. Entonces
$$
 \mathbb E K_l(T)=1+(l-1)\lambda_\rho(T),\qquad
 \boxed{\quad \lambda_\rho(T)\asymp_K T^{-2/3} .\quad}
 \tag{Sobrevive}
$$
El mayorante usa (Familias) con $l=1+\lfloor R_T\rfloor$. Para el minorante consideramos dos destinos a distancia $\lceil C R_T\rceil$. Por (OriM), si $C$ es suficientemente grande, con probabilidad al menos $1/2$ tienen orígenes distintos, y entre ambos hay al menos un cambio.

Hay también comparabilidad para dos destinos a distancia $d\ge1$,
$$
 \mathbb P\{\text{orígenes elegidos distintos a duración }T\}
                  \asymp_K \min(1,d/T^{2/3}).
 \tag{DosOrigenes}
$$
El menor de uno y $d\lambda_\rho(T)$ da el mayorante. Para el minorante se subdivide el intervalo de largo $\lceil C R_T\rceil$ en $\lceil\lceil C R_T\rceil/d\rceil$ intervalos de largo a lo sumo $d$. Si hay un cambio en el intervalo grande lo hay en alguna pieza. Por monotonía en la longitud y estacionariedad, la probabilidad del evento para $d$ es al menos $1/2$ dividido por la cantidad de piezas. Esta afirmación es para las trayectorias simultáneas en el **mismo** equilibrio. No estima el desacuerdo entre dos entradas independientes propagadas por los mismos relojes.


## 5. Una losa que fuerza el paso por un sitio común

Para $D<\infty$ fijo, consideramos los sitios iniciales $|x|\le D R_T$ y finales $|y-cT|\le D R_T$. Dado $J>0$ fijo, existen $p>0$, $T_0<\infty$ uniformes en $\rho\in K$ tales que con probabilidad al menos $p$, para $T\ge T_0$ se cumplen simultáneamente los siguientes hechos.

1. Todas las parejas tienen caminos de premio centrado $\ge J B_T$.
2. No hay dos caminos en esas ventanas de premio centrado al menos su máximo respectivo menos $B_T$ que cobren listas disjuntas de marcas en el tercio temporal central.
3. Para algún punto $(z,u)$ en ese tercio, simultáneamente para todas las parejas
$$
       H_{0,T}(x,y)=H_{0,u}(x,z)+H_{u,T}(z,y).
 \tag{PuntoComun}
$$
Se usa la altura después de la marca en tiempo $u$ si es una época de actualización. El punto puede ser aleatorio. Se puede tomar un mismo sitio común a **todos los óptimos exactos**, incluidos los distintos desempates. Para los casi óptimos el segundo apartado sólo afirma una intersección por pares.

**Preparación.** Usamos $s=T/3$, $B=B_s,\ R=R_s$. Las cuatro posiciones $(x,i,j,y)$ son las de tiempos $0,s,2s,3s$ y se usan coordenadas $x/R$, $w_i=(i-cs)/R$, $w_j=(j-2cs)/R$, $(y-3cs)/R$. Para $l$ grande y una constante $A$ grande fija, en la losa central definimos la variable
$$
 U_l=\max_{|w_i|,|w_j|\le A\sqrt l}
       \left\{\mathcal H_{s,2s}(i,j)/B-f_i-g_j\right\},
$$
donde, escribiendo $y_0=\lfloor3cs\rfloor$ y $\mathfrak d(z)=v-\rho z-g(z)$ para el costo de tangencia de la forma de [A],
$$
        f_i=s\mathfrak d(i/s)/B,\qquad
        g_j=s\mathfrak d((y_0-j)/s)/B .
$$
Sólo se usarán $l$ en una lista finita elegida antes de aumentar $T_0$. Las direcciones de las tres losas tienen margen fijo para $T$ suficientemente grande según esa lista. Los costos son deterministas no negativos. Sea $p_l=\mathbb P(U_l\ge l)$. Con constantes independientes de $A\ge1$, a $l$ fijo grande y $s$ suficientemente grande,
$$
             e^{-C l^{3/2}}\le p_l\le C e^{-d l^{3/2}} .
 \tag{VentanaAlta}
$$
En el minorante basta una pareja próxima a $cs,2cs$ y (Derecha), con las correcciones acotadas. Para el mayorante fijamos el ganador de la losa central. En las dos losas externas independientes se puede llegar a él desde cero y prolongarlo hasta $y_0$ con costos respectivos $\le(f_i+C)B,(g_j+C)B$ con probabilidad condicional al menos $1/2$ por (Pu) y acceso. De este modo se obtiene un puente completo de premio centrado al menos $(l-2C)B$. Se usa (Sand) con (PresionFinal) a parámetro $\epsilon\sqrt l/B$, $\epsilon$ pequeña fija.

Fijemos $\eta=1/50$ y $b=6/5$. Con probabilidad al menos $1/2$, en las dos losas externas se tiene
$$
 \begin{aligned}
  |\mathcal H_{0,s}(x,i)/B+f_i|&\le\eta l,\\
  |\mathcal H_{2s,3s}(j,y)/B+g_j|&\le\eta l
 \end{aligned}
 \qquad (|w_i|,|w_j|\le A\sqrt{bl})
 \tag{ExtremosBuenos}
$$
simultáneamente en todas las entradas y salidas, si $l\ge l_0(K,D,A)$ y $s$ es suficientemente grande. Se cubren las dos ventanas intermedias por $O(1+A\sqrt l)$ celdas de ancho $R$. En cada bloque de parejas se usa la tangente a la dirección de los centros y [G] (Todos) para la parte inferior, y (CeldaUna) para la superior. La ventana exterior de ancho $2D R_T$ se cubre por un número fijo de celdas. Los errores tienen momentos normalizados de todo orden, con la falta de acceso aparte. Pasar de la tangente local a la forma exacta cuesta $O_K(1)$ en unidades de $B$. Cambiar los desplazamientos por los que parten en cero o terminan en $y_0$ dentro del costo $\mathfrak d$ cuesta $O_{K,D}(1+A\sqrt l)$, pues la derivada de ese costo se anula en $c$ y es localmente Lipschitz por (CU). Así se obtiene (ExtremosBuenos) por Markov y unión. Es un suceso independiente de toda la losa central.


**Excursiones.** Para cada una de las dos parejas extremas (menor con menor y mayor con mayor), la probabilidad de que exista un camino centrado no negativo con $|w_i|$ o $|w_j|>A\sqrt l$ es a lo sumo $C e^{-d A^3 l^{3/2}}$. De hecho la misma cota vale simultáneamente para todos los pares de las ventanas. Para ver esto a un corte de duración $t=s$ o $2s$ e índice $k$ con $\sigma(k-ct)>A\sqrt l R$, se mayoriza el tramo inicial por el máximo libre con origen en la ventana a pendiente $\rho+\sigma\theta A\sqrt l/B$ y el final por el máximo libre hacia la ventana de destinos a pendiente $\rho-\sigma\theta A\sqrt l/B$. Descontando sus velocidades, el costo combinado en unidades de $B$ es a lo menos
$$
        2\theta A^2 l-O_D(\theta A\sqrt l)-C_K\theta^2 A^2 l
        \ \ge\ \theta A^2 l
$$
para $\theta>0$ suficientemente pequeña y $l$ grande. Cada máximo centrado sobre la ventana exterior tiene logaritmo del momento a parámetro $\epsilon A\sqrt l/B$ a lo sumo
$$
          C_{K,D}+C_{K,D}\epsilon A\sqrt l+C_K\epsilon^3 A^3 l^{3/2}.
$$
Para destino en ventana y origen libre se prolonga el ganador a un destino fijo en duración adicional $s$ como en (CeldaUna), con pérdida $\le C_{K,D}B$ con probabilidad condicional al menos $1/2$, y se usa (Sand). Para origen en ventana y destino libre se invierte usando el máximo de vecinos de (Reflejar), ampliando la ventana en una fila y admitiendo un error de centrado acotado. Si el tramo no avanza basta el premio vertical en la ventana reflejada. Las inclinaciones y el parámetro están en el margen al aumentar $s$ a $A,l$ fijos. Chernoff con $\epsilon$ suficientemente pequeño da la cota por unión sobre cortes y signos, sin unir sobre los índices $k$.

**Comparación de niveles.** Elegimos $A$ suficientemente grande para que el costo de las excursiones sea $\le e^{-C(bl)^{3/2}}/8$ a $l$ grande, con $C$ del minorante de (VentanaAlta). Elevamos $l_0$ si es necesario según $J,A,D$. En una lista fija $l_0,b l_0,\ldots,b^n l_0$ existe un par $l,bl$ consecutivo con
$$
                             p_l^2\le p_{bl}/8.
$$
En efecto si no se tiene $-\log p_{bl}>2(-\log p_l)-\log8$ en cada paso. Como $-\log p_{l_0}-\log8$ se puede minorar por una constante positiva por (VentanaAlta), la iteración contradice $-\log p_{b^n l_0}\le C b^{3n/2}l_0^{3/2}$ al tomar $n$ grande fijo, pues $b^{3/2}<2$. Las constantes se eligieron uniformes aunque el par de niveles pueda depender de $T,\rho$.

En (ExtremosBuenos) y $U_{bl}\ge bl$, de probabilidad al menos $p_{bl}/2$, **todas** las parejas alcanzan premio centrado al menos $(b-2\eta)lB$. Se elige $l_0$ para que sea mayor que $J B_T$. Un camino a distancia de altura a lo sumo $B_T$ de su óptimo tiene premio centrado no negativo. Fuera de las excursiones, el premio de su trozo central con los costos restados en $U_l$ es al menos
$$
                     (b-4\eta)l-3^{1/3}>l
$$
en unidades de $B$. Si hubiera dos de tales caminos con cobros disjuntos en el tercio medio, darían ocurrencia disjunta de dos copias de $U_l\ge l$. La demostración del §2 vale para ese suceso creciente con pagos deterministas por pareja. Su probabilidad es a lo sumo $p_l^2$. Descontando ambos costos queda al menos $p_{bl}/4$, uniformemente positivo por el carácter finito de la lista. Esto prueba los dos primeros puntos.

Los óptimos de las parejas extremas comparten entonces una marca en el tercio medio. Sea $(z,u)$ su posición justo después de cobrarla. El intercambio allí da igualdad de Monge para el rectángulo completo de las esquinas. Alternativamente, en el corte $u$, los pesos hacia una pareja intermedia son las sumas del premio desde su entrada y el premio a su salida. El sitio $z$ gana para ambas parejas extremas. Contra un rival $z'<z$ su ventaja es al menos la que tenía para la pareja inferior, y contra $z'>z$ al menos la que tenía para la superior, por Monge en cada tramo. Si falta un acceso a través del rival no hay nada que probar. Si existen los accesos a través de $z'$ para la pareja intermedia, Monge con los extremos correspondientes garantiza los accesos que entran en la comparación. Los accesos a través de $z$ para todas las parejas se siguen por el orden de los accesos en cada tramo. Esto prueba (PuntoComun).

Para el refuerzo tómense el óptimo punto a punto mínimo de la pareja mínima y el máximo de la máxima. Existen por finitud y por el cierre bajo mínimo y máximo en [anticoncentración](anticoncentracion.md) §1. Para cualquier óptimo de una pareja intermedia, su mínimo con el primero es un óptimo de la pareja mínima y su máximo con el segundo es un óptimo de la máxima. Luego está entre ellos en todo instante. En la marca compartida por los extremos ocupa por tanto el mismo sitio después de la actualización. Todos los óptimos la cobran, pues los que permanecen en esa fila también deben cobrarla para maximizar.

