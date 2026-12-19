# Revisión adversarial de escalas, fluctuaciones y ramas en BD bilateral

15 de diciembre de 2026, Santiago de Chile. Lectura independiente de los capítulos 08, 09, 14 a 17 y de los avances 091, 092, 093. Las huellas al final identifican las versiones. Trabajé dentro de BD, sin consultar dictámenes anteriores.

## Dictamen y alcance

**No encontré una implicación falsa que obligue a modificar las pruebas centrales de este bloque.** Esta conclusión depende de los resultados de los capítulos anteriores que detallo abajo. Verifiqué sus hipótesis en los usos aquí revisados. El informe no certifica por separado la demostración de cada una de esas premisas.

Hay una referencia de alcance insuficiente que conviene corregir. La introducción de 091 cita 089 §§1–2. Esas secciones enuncian (622) y prueban el techo, pero el piso para semilla usado en 091 §5 se demuestra en 089 §§3–5. En la exposición de los capítulos basta citar el teorema 28 para ese piso. En esta última organización conviene limitar la declaración de independencia respecto de la ganancia positiva a los techos, módulos, compacidad y composición. El teorema 28 usa la ganancia del teorema 27. No hay ciclo porque el capítulo 16 trabaja con dos coordenadas y controles en una cantidad fija de fechas.

En todo el informe los relojes son Poisson ordinarios, independientes por sitio, sin renovación al volver a una columna. La entrada es independiente del futuro de la losa. La uniformidad se entiende para precios en un compacto interior fijo con ampliaciones y reflexiones cuando corresponde. Se trata de cotas con constantes uniformes, sin tomar el supremo aleatorio sobre los precios. La trayectoria física usa la marca en el sitio de **llegada** en la regla clásica y de **salida** en el adjunto. El valor de inaccesibilidad es $-\infty$ en máximos y composiciones. Las lecturas con piso aplican el máximo con cero al premio físico antes de compensar.

Denoto $B=\sigma_T(q)$ y $R=L_T(q)=B^2$ en las escalas del capítulo 14. Antes de llegar a ellas, $B,R$ conservan el significado local de (8.2). El precio de la recta de altura $-qi$ es $q$ y el desplazamiento característico es $+c(q)T$. El origen de referencia hacia $y$ queda cerca de $y-c(q)T$.

## 1. De las oscilaciones espaciales al sesgo y los orígenes

**Capítulo 08.** La comparación de dos excesos requiere certificados de eventos crecientes. Dos óptimas hacia destinos distintos que usan una marca común coinciden en la cara posterior. Sus prefijos valen el mismo máximo desde la entrada común en ese sitio y corte, de modo que cualquiera de los dos orígenes sirve para ambas salidas. Fuera del evento de origen común, las listas de marcas usadas, incluidos los saltos sin pago, dan certificados disjuntos. La extensión de §2.5 a la recta se obtiene agotando cajas porque los testigos son finitos. No se exige independencia entre rutas.

Para la cola inferior puse $A=\{W_0\ge M-t\}$ y $E=\{W_n\ge M\}$. Se tiene
$$
 P(E)-P(|W_0-W_n|>t)\le P(A\cap E)
 \le P(A)P(E)+P(\text{origen común}).
$$
Aquí $P(E)\ge1/2$ aun con átomos. Para la cola superior se usa $P(W_n>M)\le1/2$. Un origen común exige desvío de al menos $n/2$ en una de las llegadas. Esto da (8.4) con los signos estrictos del texto. Tomar $n=\lceil4u^{3/2}b\rceil$ cuesta a lo sumo $C A_s\sqrt b\,u^{3/4}$ en (8.1). El umbral $8uA_s\sqrt b$ da cola $O(u^{-2p})$ y el término de orígenes da $O(u^{-3p/2})$. La integración contra $pu^{p-1}$ deja una constante absoluta al tomar la raíz de orden $p$.

El signo de (8.6) se comprueba probando cada origen $x$ hacia cero en $r+\sigma\lambda$. La ganancia tras restar $\sigma\lambda cs$ es $-\sigma\lambda(x+cs)$. La comparación vale simultáneamente para todos los empates. La convexidad controla también la parte negativa del defecto respecto de la recta de pendiente $c$ por comparación con el precio reflejado alrededor de $q$. Por ello se puede utilizar un $c$ que no sea apoyo del precio central, hecho necesario en el capítulo 14.

En (8.7) la corona de índice $k$ cuesta en norma $p$ a lo sumo
$$
 C(A_s\sqrt{2^kN}+A_s^2)^4/(\delta 2^kN)^3
 \le C 2^{-k} A_s^2/\delta.
$$
Para el sesgo, el corte central usa el sitio prefijado $l$ próximo a $-cs$, aun cuando el índice de concatenación sea aleatorio. La comparación con ambos precios en la segunda mitad paga $\theta(V+\lambda)$ y descuenta $\theta\lambda |i-l|$. Con $b_0$ de §8.3 se tiene $U_*\le\lambda b_0$ y $\lambda\sqrt{b_0}\ge A$. El valor elegido de $\theta$ es admisible y ambos costes en (8.8) quedan en $O(A d_s^{5/8}\sqrt{b_0})$. La suma para corregir la media converge por $5/8<1$ y (1.8). El supremo ponderado en $j$ es finito a parámetros fijos por los momentos crudos. Tras multiplicar por $2^{-j}$ se cancela el crecimiento de $\lambda_j^{-1}$ en el término lineal y el de $U_{j+1}/\lambda_j$ dentro de la raíz. Absorber la raíz da exactamente el primer techo de (8.3), que es más preciso que el segundo.

En (8.9) la pérdida espacial y la de la entrada cuestan en total $h(|X(a)-l_a|+|X(0)-l_0|)/16$ más un término con norma $O(B)$. Con la penalización requerida se necesita a lo sumo $3h(b_1+2b_2+2)/16$. El descuento disponible es $h(b_1+b_2)/2$. El piso de la altura resulta de probar un origen de la recta. El corte $a$ debe ser determinista. Los argumentos de inserción de (8.11) y (14.8) respetan esa limitación, pues integran en $a$ por (1.5). En un sitio ocupado por una óptima en una fecha sin marca se puede añadir una permanencia y conservar las demás decisiones. La covarianza es al menos del orden de $T$ y la varianza del conteo es $O(TR)$. En (8.11) se obtiene $T\le C B^3/h$, incompatible con $T=J h^{-4}\log^6(2/h)$ tras fijar $J$ grande. La constante puede elegirse independiente de $J$ tomando después $h$ pequeño.

## 2. Facetas interiores

**Capítulo 09.** Utilicé (1.10), (1.11), la existencia de equilibrio (3.1), la exclusión de facetas terminales (4.10), la proposición 6 y el piso con pérdida logarítmica (7.9). El argumento no consume el piso del capítulo 13. Un compacto de precios interiores tiene sus apoyos en un compacto de velocidades interiores por (4.10) y continuidad. El precio $q$ de la banda admite equilibrio aunque la velocidad de apoyo todavía pueda ser múltiple.

La negación uniforme de (9.1) permite elegir una sucesión con pérdida logarítmica de longitud $o(\sqrt L)$. Hay del orden de $\sqrt L$ bloques completos entre $L/2$ y $L$, así que uno tiene pérdida $o(1)$. Por inclusión de los intervalos de subnivel, el aumento de **cada** extremo queda en $o(a)$. Un apoyo para $q+\sigma\kappa$ satisface $\Gamma_q(x)\le2\kappa\le b M^4$. Esto da el techo de (9.4). No se precisa un piso para esa cantidad.

Para $F$ de (4.1), los redondeos en la banda cuestan $O(1)$ por Lipschitz local cuando la duración es grande. Las duraciones pequeñas tienen coste acotado. Integrar (1.11) hasta el nivel de la duración y usar $D(s,n)\le C(1+s)$ para el resto da $F(t)\le C\sqrt{tL}$ para $1\le t\le S$, ya que $b\sqrt S=1/M$.

En el piso (9.5), al telescopar de $N$ a $2N$ el coste medio por paso es $O(\sqrt{NS\log(2NS)}/N)=o(1)$ con $N=\lceil S^4\rceil$. Para el $k$ escogido, la última losa es independiente del dato hasta $kS$. Si falla el acceso desde cero se usa la oferta desde el destino. El coste medio de las alturas de entrada es polinómico en $S$ y el fallo es exponencialmente raro. La diferencia entre los dos $Y_n$ es el incremento compensado de una sola recta a edad $(k+1)S\asymp S^5$. Su longitud es $aS+O(1)$ y su raíz es menor que el corte de orden $S^{5/6}$ en (7.9). La cota de primeras normas de ambos $Y_n$ fuerza (9.5).

Al elegir $t,n$ con el cociente de defecto al menos la mitad del supremo, éste diverge y absorbe el sumando constante de $F$ incluso al tiempo uno. El cociente para $t\le t_-$, dividido por el piso al horizonte $S$, es $O(L^{3/2}M^{-1/2}/\sqrt a)=o(1)$. Resultan ambas condiciones de (4.2). En particular
$$
 bt/Q\le C L/(M\sqrt a),\qquad
 \sqrt{tL}/(\kappa at)\le \sqrt L/(Ma),
$$
que tienden a cero.

Para el seguimiento, el número $N=\lceil t^3\rceil$ y las duraciones $s\in[t/10,t]$ aseguran que la pérdida longitudinal $bNs+O(\sqrt{Ns\log(Ns)})$ es $o(NQ)$. Puede imponerse el techo de prefijos y sufijos en todas las losas involucradas para **cada** sucesión determinista de duraciones, por unión polinómica y espera hacia la malla. (4.7) usa $\alpha$ reemplazada por su parte positiva. Al dividir por $Nat$ aparecen los cocientes anteriores y $b/(\kappa a)\to0$. Para la reserva se fija primero $K$. La pendiente redondeada cae dentro de $I_q(b)$, el término $A/(\kappa as)$ desaparece con $s=t/K$ y se puede usar $C_0=2$ independiente de $K$. El error $O(t^{-4})$ paga el defecto restringido de orden $O(t)$ y es $o(t^{-1})$. Se cumplen las tres hipótesis incompatibles de la proposición 6. La inversa de la estimación de longitud da (9.2) tomando $L=C\log^2(2/|x|)$ con $C$ grande. El paso a (9.7) usa $D\le h|I_q(2h)|$ y (8.10), sin asumir una potencia de curvatura.

## 3. El cruce y las escalas

**Capítulo 14.** La unicidad del precio para una dirección interior garantiza $u>0$ en (14.2). El piso que interviene es (13.2) para el equilibrio, con $n=\lfloor Q^2/M\rfloor$ grande después de fijar $M$. Si la masa de la izquierda es pequeña, al precio $r=q-2Mh$ el paso $Mh$ da $TD\le Q/M$. El menor origen $I$ de la recta hacia $y_0$ depende sólo de la losa. De (8.3) y de la cota de orígenes se obtiene $E|I|\le C Q^2/M^2$. La entrada del equilibrio es independiente de $I$, luego su incremento centrado en $I$ cuesta $C E\sqrt{|I|}$.

La variable $E_1$ tiene media cero por (3.1) y domina la oferta trasladada de ley $E_0$. Su primera norma está acotada por $2E|E_0|$. Al condicionar en la losa, probar el ganador de la recta de precio $q$ da el último término de (14.3) por Jensen. La selección de $s$ mediante el máximo de $(3-z)J(z)$ controla también el precio desplazado $s+1/(2R_0)$. Aquí es esencial la forma precisa de (8.3). Con paso $h/(2R_0)$ y $D\le2huR_0$ da $O(MQR_0)$ frente a la ventaja determinista $M^2QR_0-7Q$. Si sólo se usara $O(B)$ de (8.2), el argumento perdería esa separación.

Fuera del fallo de probabilidad $O(1/M)$ el intercambio conserva la entrada de cada oferta y produce
$$
 0\le Y+(p-q)n-Z+E_1-E_0.
$$
La independencia de $Y$ y $Z$ se usa antes de excluir el fallo. Su contribución en éste se acota por Cauchy sin condicionar. Queda $d\sqrt n\le C\sqrt{n/M}$, imposible para $M$ fijo grande. La medida de $[q-3Mh,q)$ tiende a cero y la de $[q,q+h)$ recoge cualquier átomo. La subdivisión en $3M$ intervalos y la reflexión completan (14.1).

En (14.4) una fracción uniforme de masa en cada mitad da los exponentes por iteración. El cambio triangular de $v$ se obtiene integrando el incremento de $c$ y restringiendo el piso a la mitad exterior. Al invertir $c$ se comparan las variaciones de $R(c)$ a distancias $u/2,u$ con múltiplos de $s$ y se integra $-g'$. Para $T\ge t$ se tiene
$$
 T/t=(h_t/h_T)^2 U(q,h_t)/U(q,h_T),
$$
que da (14.7) con los exponentes en el sentido indicado. La covarianza de (14.8) sigue siendo la de la altura al restar su media condicional en la entrada, por independencia del conteo. Así $B^4\ge dT$ y $U(q,s)\ge d s^2$. Ninguno de estos pasos identifica por sí solo $B$ con una potencia exacta de $T$.

## 4. Semilla, adjunto y sesgo de la semilla

**Capítulo 15.** Escribo $K=H^\dagger$. Para una palabra no vacía de marcas $i_1,\dots,i_m$ de una ruta de $K$ desde $x$ a $y$, se tiene $i_1=x$ y $|i_m-y|\le1$. La ruta de $H$ de $x$ a $i_m$ con la misma palabra paga uno al principio más las coincidencias consecutivas. La de $K$ tiene esas coincidencias más a lo sumo uno al final. Recíprocamente una ruta clásica se puede leer en $K$ empezando en $i_1$ y cobrando al final. La lista vacía sirve en ambos sentidos. Esto prueba (15.2) para el mismo orden cronológico. La transposición exacta es otra operación,
$$
 K(x,y;\omega)=H(y,x;\omega^{\rm rev}).
$$
Con ella cambia el precio a $-q$, pues $q(y-x)=(-q)(x-y)$, la velocidad pasa a $-c$ y $B,R$ se conservan por reflexión. En un corte con marca hay que invertir también las caras.

Para $r_\pm=q\pm bh$, (14.4) sitúa el desplazamiento de los apoyos a distancia al menos $dTu_b$ y el error de orígenes de la proposición 14 es $O_p(b^{-\alpha}Tu_b)$ en cada norma fija. Se absorbe $A_0R$ eligiendo $b_0$ grande. Aumentando el orden de Markov se obtiene cualquier potencia inversa de $b$. El cruce para $j<y$ con la ganadora desde la izquierda da (15.3) con $+bh|j-y|$. Su versión para $j>y$ usa la otra pendiente. Al necesitar el signo contrario del incremento entre destinos prefijados se cambia el destino de referencia. Para un destino aleatorio se utiliza solamente el sentido simultáneo para destinos accesibles.

La integración llega hasta $b_{\max}=s_0'/h$. En la cola restante el coste crudo en norma $p$ es $O(T B^{-m/(2p)})=O(1)$ eligiendo $m>8p$. Los incrementos de llegada en $H$ dan los de partida en $K$ con los relojes invertidos. Por (15.2) una parte de la diferencia $H^+-K^+$ se paga con los incrementos de partida de $K$ y la otra con los de llegada de $H$. Esto evita depender del incremento de partida de $H$ antes de probarlo. En $O(R^2)=O(B^4)$ pares basta un orden auxiliar mayor que cuatro y que el pedido para obtener diferencia uniforme $o(B)$ en norma.

Para la cota inferior del premio, $I$ maximiza la recta y $J$ es un vecino con $K(J,y)\ge H(I,y)$. El precio reflejado en la lectura inversa da precisamente
$$
 K(J,y)-K(x,y)-q(J-x).
$$
El error $|q|$ cubre el cambio de $I$ a $J$. Aunque $J$ dependa de los relojes, es accesible por construcción y el máximo de las oscilaciones hasta $2bR$ de las dos rectas inversas se controla sin condicionamiento. Las pérdidas son $O(b^{3/2}B+b^2B)$ con colas de potencia arbitraria. En (15.5) el término $-h|b-a|R$ depende sólo del desplazamiento de las celdas. El máximo de la recta en la celda de destino lo controla (13.1), con independencia de la distancia de las celdas al origen.

El uso de Monge para $f(l)=E Z_H(0,l)$ es legítimo en acceso simultáneo. Fuera de él hay un error exponencial en media por Cauchy. La segunda diferencia de $f$ queda acotada por $\epsilon_T$ y restar $\epsilon_T(l-m)^2/2$ da concavidad discreta. Por secantes interiores se obtiene $C B/R=C/B$ para la variación por sitio. Condicionando luego en la entrada independiente de equilibrio, el máximo de las ofertas desde $0,n$ domina en media al máximo de sus medias condicionales. La ganancia es al menos $d\sqrt n-Cn/B-O(e^{-d'T})$, positiva de orden $B$ con $n=\lfloor\delta R\rfloor$ y $\delta$ pequeña fija. Se transfiere al adjunto por (15.4).

## 5. Prueba por las proyecciones de los ceros

**Capítulo 16.** Verifiqué especialmente el orden de los límites y la posible pérdida de masa al maximizar.

1. En compactos, el encadenamiento usa $O(4^j)$ aristas a nivel $j$ y la suma converge si $\gamma<1/2-2/p$. Da también integrabilidad uniforme de los valores. La diferencia con el adjunto tiende a cero en probabilidad localmente uniforme por (15.4). Transponer el adjunto, reflejar y trasladar lleva $(i,j)$ a $(m_T-j,m_T-i)$. La diferencia de índices queda $j-i$. Esto da la simetría $(x,y)\mapsto(-y,-x)$ del límite sin suponer reversibilidad cronológica de la regla.
2. El techo en celdas alejadas procede de (15.5) **sin piso**. Para cada celda fija se puede pasar al campo con piso por acceso con probabilidad tendiente a uno. La constante resultante es independiente de los índices, de modo que se puede sumar en el límite. En una banda compacta de $x$ la suma de las probabilidades de superar $-|b|/2$ para $|b|$ grande converge. Los supremos de la banda se alcanzan y la proyección de los ceros es cerrada bajo la hipótesis $\mathcal H\le0$. El sesgo (15.6) da media estrictamente negativa en cada punto. La asociación se transfiere por funciones monótonas continuas acotadas, aproximación de umbrales y agotamiento por densos.
3. En (16.4) los orígenes desplazados cumplen
$$
 \lfloor-qi\rfloor+ql=-q(i-l)+e_i,\qquad -1<e_i\le0.
$$
Las ofertas de la primera familia son enteras salvo una constante y la siguiente traslación suma exactamente $q$. Las familias siguen separadas y el precio terminal es común con $\lambda=0$. Por tanto se satisfacen todas las condiciones de (13.4), incluso con tamaños crecientes. En un recorte finito en $y$ la convergencia de los máximos se sigue de la densidad de la malla y de la convergencia uniforme local. Fuera del recorte las colas de (15.5) son sumables para las celdas iniciales acotadas, uniformemente en $l$. La parte negativa se paga con una sola pareja de la ventana y espera vertical si falla el acceso. Se obtiene la convergencia conjunta y $E|F_l|\le CB$.
4. El índice que minimiza la integral telescópica se elige determinísticamente a cada $T,\epsilon,\delta$. Si el evento en (16.5) tuviese probabilidad $\eta$, la integral del evento de (13.4) sobre $J_\delta$ tendría masa al menos $\eta/8$, ya que $|F_l-G|\le2\delta B$. Su ganancia media integrada tendría piso $d_{\eta/8}>0$, incompatible con $C\delta/\epsilon$ para $\epsilon$ fijo y $\delta$ pequeño. La comparación de las medias no precisa un acoplamiento común en todos los precios.
5. Dos óptimas del adjunto que usan una misma marca comparten el emisor antes de ella. Desde ese corte admiten una misma continuación óptima por tener el mismo precio terminal. Si no hay destino óptimo común, los dos excesos crecientes tienen certificados disjuntos en las marcas. El evento de destino común con ambos excesos se divide en (16.5) y las dos colas sobre $+\delta B$, que desaparecen bajo la hipótesis de techo cero. Para cada $\delta$ se puede extraer una subsucesión con $l/R\to s$. El abierto de los dos excesos da el piso en el límite inferior porque $I\subset[a-s,b+\epsilon-s]$. Para las marginales se usan los cerrados y la inclusión en $I^\epsilon$. Los términos resultantes ya no dependen de $s$. Se envía primero $\delta$ a cero y luego $\epsilon$ a cero. Así (16.3) no exige continuidad de ninguna distribución en el nivel cero.
6. La negatividad en media y la continuidad dan alrededor de cada punto un entorno determinista donde el supremo es estrictamente negativo con probabilidad positiva. Se hace un subcubrimiento finito y se aplica asociación a eventos decrecientes, también para el control exterior. Esto da $p(1)>0$. La desigualdad entre dos intervalos se aplica a sus complementos. Iterar $p(b+2r)\le p(b)p(r)$ mantiene separados los dos intervalos de cada aplicación y da $1-p(r)\le Cr$. La simetría da la misma cota para la proyección terminal. Dos copias independientes tienen probabilidad $O(r)$ de contacto en un compacto fijo, que por tanto es nula. Por compacidad el máximo de dos pasos $V_{ijk}$ es estrictamente negativo.
7. El intercambio de suma y límite para $a(\lambda)$ usa el producto de dos cotas $C(1+|j-i|)^{-3}$ y $C(1+|k-j|)^{-3}$, por independencia de los dos campos. La traslación común hace idéntica la suma para cada $i$. Para los $2m$ pasos se libera la coincidencia de puntos entre bloques de dos pasos y se mantiene la celda compartida. Los bloques son independientes para cada lista fija de celdas. La suma de las cotas exponenciales se hace desde el final y da (16.7).
8. El piso contradictorio fija primero $m$. En la duración total $2mT$, (15.1), acceso y (14.7) dan coste $C m^\Theta B$ con probabilidad al menos $3/4$. La penalización de (8.9) se aplica sólo en $2m-1$ fechas deterministas y a todas las rutas con tal premio, incluidas las que nacen en cero. El radio requerido es $C_mR$ y absorbe el redondeo $O(m)$. Los campos de losas distintas, desplazados por enteros deterministas, son independientes. La suma de correcciones es aditiva. En un compacto fijo para ese $m$, el máximo de la suma es continuo en la lista de campos, luego el evento de nivel no estricto es cerrado. El límite conserva probabilidad al menos $1/2$. Elegir $\lambda$ con $a(\lambda)<1$ y después $m$ grande contradice esa cota. No se necesita convergencia de los campos para un número de pasos que crezca con $T$.

## 6. Ganancia positiva, no degeneración y sesgo de la recta

**Capítulo 17 y 092 §1.** Si falla uniformemente (17.2), se toman horizontes crecientes con $A_1\to\infty$ y $\zeta,p_1\to0$. Para cada pareja racional una traslación entera de la malla da un ensayo de desplazamiento permitido. Los abiertos de exceso positivo, el acceso y el ajuste llevan a un límite no positivo simultáneamente en los racionales y por continuidad en todo el plano. Esto contradice el lema 26.

Con $t=T/(2k)$ y $n=\lfloor R/R_t\rfloor$, (14.7) da $n\le k$ para $k$ grande y $n$ crece uniformemente con $k$ en el rango de duraciones permitido. La ganancia de la repetición es al menos $\zeta\sqrt{n/2}B$ y el error de posición a la salida es a lo sumo $1+A_1R$. Los dos tramos de enlace duran entre $T/4$ y $3T/4$ y sus costes uniformes son independientes de $k$. Se elige $k$ antes que $T$. El suceso reforzado (17.3) usa (17.1) ya probado, con pasos centrales entre sitios deterministas redondeados y $T/(2k)$ por encima del umbral.

Para (17.5), fuera del conjunto de entradas excepcional, la media condicional $b$ está bajo $Tv(q)+C_\gamma B$. La oferta desde la referencia cancela el dato inicial. Por independencia, (17.1) fuerza $Y\ge b+B$ con probabilidad condicional uniforme. Para cualquier $z$, $E(|Y-b|\mid\mathcal G)\le2E(|Y-z|\mid\mathcal G)$. El ínfimo se puede tomar en los racionales. Integrar y aplicar Jensen da (17.4), con constantes que dependen de los techos de los incrementos admitidos. El piso es de la esperanza de la varianza condicional y la versión por entrada admite una excepción de probabilidad $\gamma$.

En (17.6) la elección de llegadas retrocede por losas deterministas. Dado todo el futuro de una losa, su destino ya está fijado y el premio inclinado de esa losa tiene la misma ley por traslación. Las copias son independientes por condicionamiento sucesivo. Al concatenar, las correcciones afines telescopan. La suma centrada $S_m$ tiene $E S_m^2\ge d mB^2$ y $E S_m^4\le Cm^2 B^4$. Por interpolación $E|S_m|\ge(E S_m^2)^{3/2}/(E S_m^4)^{1/2}$. La parte positiva tiene media $E|S_m|/2$. Comparar con $Cm^\Theta B$ y fijar $m$ grande da el déficit de orden $B$. En (662), si un origen de equilibrio cae en radio $\delta R$ alrededor de $z$, la ventaja respecto de la recta se paga con la oscilación inicial centrada en ese radio. Su primera norma es $O(\sqrt\delta B)$. En el complemento basta Cauchy con las segundas normas de las lecturas, después de restringir $z$ al radio característico grande. Esto controla incluso la probabilidad de que ningún origen óptimo esté en el intervalo.

## 7. Todos los tramos, límites y composición

**Avance 091.** Para obtener (655) alcanza el techo de (8.3) a extremo fijo, (13.1) al maximizar en la celda y (15.1) para los enlaces en ambas direcciones. A duración $u$ el cambio de precio $r\mapsto r\pm a/B_u$ deja una penalización de orden $|b-b'|$ en unidades de $B_u$. Fijada la celda terminal se pueden liberar las partidas con dos precios. Para liberar los destinos se reserva la mitad del descuento y se suman colas de orden alto. El enlace hacia o desde una fila se intenta con desplazamiento $\lfloor cu\rfloor$. En inaccesibilidad la vertical paga $O(1+u)$, incluidos los costes de desplazamiento, en un suceso exponencialmente raro.

En la partición diádica, el máximo de los costes de pieza tras dividir por $2^{j\theta/16}(1+|b|)^\xi$ tiene todas las normas fijas por suma de potencias suficientemente altas. Al cortar previamente en las dos caras que realizan los extremos transversales, la suma $D_*$ de desplazamientos domina el diámetro del camino. Una marca entre dos caras del mismo instante se adjudica una sola vez y puede formar una pieza de duración cero. Para los fragmentos finales se usa la duración madre, de orden uno. El cambio de unidades para el coste es
$$
 (B_u/B)(1+|b|)^\xi
 \le C(B_u/B)^{1-2\xi}(1+|x|+D_*)^\xi .
$$
Para el descuento el factor es $B/B_u$ porque $R=B^2$. Con $\xi<\theta/8$ y $\theta\le1/4$, el exponente $\theta(1-2\xi)-\theta/16$ excede $5\theta/6$. La suma geométrica y la absorción de $D_*^\xi$ dejan el exponente $3\theta/4$. En la construcción del enlace la suma de desplazamientos podría ser menor que el diámetro. La estimación construida da $-U\le V\Delta^{3\theta/4}(1+|x|)^\xi$. Tomar dos veces ésta y sumar el techo universal de $U+k\Delta^{-\theta}D$ da la versión requerida para $-U$.

En (656) el diámetro es subaditivo al cortar en caras compatibles. Cada fragmento cerrado al cruzar $l_0$ tiene puntuación a lo sumo $l_0+C_0$, con $C_0$ uniforme para el salto y el pago. Los trozos que producen $m$ cruces usan marcas disjuntas. Para una lista fija de celdas sus sucesos son crecientes a tiempos libres y se certifican sólo con las marcas usadas. La suma sobre la celda libre de cada paso vale a lo sumo $1/2$ para $l_0$ grande. El producto de §2.5 da $2^{-m}$. Este razonamiento funciona también empezando por el final físico.

Para (657) las parejas de fechas de malla son $O(\rho^{-2})$ y el módulo a radio $h=\rho^{\theta/2}$ en las dos coordenadas tiene coste $C_m h^{1/2-2/m}$. El margen entre el exponente resultante y $\theta/8$ permite cualquier potencia de fallo después de la unión. Como $R\ge d\sqrt S$ y $\rho\ge1/S$, el redondeo en filas es despreciable frente a $h$. En un hueco de longitud normalizada $O(\rho)$ el enlace pierde $O(\rho^{5\theta/8})$ y se mueve $O(\rho^{13\theta/8})$. Para la óptima basta descontar el techo del complemento desde la punta opuesta. Su desplazamiento en el hueco es $O(\rho^{7\theta/8})$. La comparación en ambos sentidos sobre la malla común da el módulo. La espera vertical entre fechas cercanas se necesita para demostrar acceso con margen interior, sin atribuirle un coste pequeño en unidades de $B$.

La interpolación aproxima las lecturas crudas en probabilidad en cada compacto del dominio abierto. La independencia entre intervalos de interiores disjuntos se comprueba antes de interpolar y pasa por listas finitas. La segunda y mayores normas para una lectura con piso vienen de (15.1). El piso de varianza de la lectura viene de (17.4), con razones de escalas acotadas por (654). El acceso falla con probabilidad exponencial en las ventanas compactas.

Para justificar el máximo sobre toda la recta en (658), (655) y el piso de (657) confinan todas las óptimas y dan (659) en cada subtramo descontando prefijo y sufijo. Las constantes aleatorias se registran por compacto y el error uniforme de interpolación tiende a cero. El producto numerable de los espacios de funciones continuas con convergencia local y de reales extendidos permite la representación de Skorokhod. La recuperación de configuraciones condicionales usa que las configuraciones localmente finitas de marcas constituyen un espacio boreliano estándar. En esa realización, interpolar las trayectorias en pasos físicos entre uno y dos altera la distancia uniforme en $O(S^{-\theta})$. Toda subsucesión de óptimas tiene una subsucesión convergente para extremos convergentes dentro del dominio. La concatenación de ofertas redondeadas da la desigualdad para todo punto intermedio y un límite de óptimas da la igualdad por particiones finitas. El argumento es determinista tras fijar el suceso de convergencia en un agotamiento numerable. No se intercambian un límite y un supremo sin confinamiento.

## 8. Ramas, ocupación y coalescencia

**Avance 092 §§2–5.** En (663), a distancia transversal grande la cola exponencial de (656) da una esperanza exponencial menor que $1/2$ para un parámetro fijo. Para parámetros menores sirve Jensen. En distancia acotada, el sesgo de la semilla y el coste $C\sqrt{\delta_0}$ de maximizar en dos ventanas pequeñas dan media estrictamente negativa. La segunda norma y el momento exponencial de la parte positiva son uniformes. En inaccesibilidad el piso da, tras centrar, $-s g(c)+O(R_s)<0$ para $s$ grande, pues $g(c)>0$ uniformemente en el compacto. Se elige $\delta_0$ y después $\lambda$ pequeño. La expansión con resto $x^2 e^{x^+}/2$ da (663) y retirar el piso sólo reduce el máximo.

En (664) conviene escribir que **ninguna marca es usada por dos de los caminos**. Es la disjunción por pares que permite el producto de certificados. Por corte la lista ordenada de etiquetas tiene a lo sumo $\binom{k+N_m}{N_m}$ posibilidades. Para cada itinerario individual se libera la coincidencia de sitios dentro de las ventanas y se multiplican los momentos de losas independientes. La ocurrencia disjunta de los $k$ itinerarios se acota por §2.5 en el ambiente original. Para $m=\lceil\sqrt k\rceil$,
$$
 N_m\log(k+2)=O(k^{1/4+\Theta}\log(k+2))=o(k),\qquad
 A B_T/B_s=O(k^{1/4+\Theta/2})=o(\sqrt k).
$$
Así se obtiene el exponente negativo de orden $k^{3/2}$.

En (665) el mínimo o máximo simultáneo de las posiciones conserva optimalidad por intercambio en encuentros. La consistencia de prefijos resulta de sustituir uno mejor o uno igualmente bueno y más extremo en un sitio común. En lectura inversa se conserva la orientación física de los pagos. Una marca usada por dos rutas fuerza coincidencia en una de sus caras. Por tanto, si las posiciones al corte $\beta$ son distintas, los tramos desde allí hacia las salidas tienen certificados disjuntos. La comparación con un sitio de máximo precio de entrada es válida condicionando en la lista. La pérdida total, el diámetro y el piso en cada subtramo se controlan antes de aplicar (664) a la duración restante. Las constantes son uniformes en $\beta$ en compactos interiores. Para zonas prohibidas comunes sólo se cuentan los tramos que ya cumplen confinamiento y piso.

En (668) el competidor de referencia se reemplaza por el destino en falta de acceso, pagando la cola exponencial con momentos crudos. En la corona $D\in[2^ja,2^{j+1}a]$, (13.1) a orden $2p$ para la entrada da coste probabilístico $C_p(2^ja)^{-p}$ al nivel proporcional a $2^jaB$. La suma controla todos los empates hacia un destino. En una ventana de $1+\lfloor R\rfloor$ destinos los dos elegidos extremos confinan a los intermedios por orden. Desde una misma fila próxima al eje se obtiene un piso común para las ofertas, usando (15.1) y acceso. Aplicar (664) a representantes de orígenes distintos y sumar colas da las normas de $K_l$.

La identidad $E K_l=1+(l-1)P(I_0\ne I_1)$ usa estacionariedad espacial y monotonía. La cota opuesta para distancia $n$ se obtiene subdividiendo una distancia $\lceil CR\rceil$ que ya exige cambio con probabilidad al menos $1/2$. Por (668) y Borel–Cantelli, $I_y$ tiende al infinito correspondiente en ambos extremos. Cada origen usado envía una unidad a su primer destino y éstos son exactamente los sitios de cambio. Por traslación la intensidad de orígenes usados es del orden $1/R$. En (669), $|J|$ cuenta sitios enteros. Las cotas en abiertos y (668) dan densidad acotada en los límites y varianza de orden $R^2$ para los orígenes extremos.

En equilibrio bilateral, al extender el horizonte hacia el pasado las elecciones extremas conservan los tramos ya determinados por la programación dinámica. Se puede construir primero en horizontes enteros y restringir luego a cada corte, con un número finito de marcas relevantes por horizonte. Las discrepancias de ancestro son sucesos anidados al aumentar la edad. Por (667) desaparecen casi seguramente en el pasado. En el instante de separación una rama espera y la otra salta a una vecina. No hay átomo en ninguna fecha determinista. Por tanto $P(A_n>T)$ es la probabilidad de dos ancestros distintos en ese corte. Si coinciden, al menos uno tiene desvío de orden $n/2$, que da la segunda cota de (671) por (668). Estas conclusiones se refieren a una misma elección extrema en los dos destinos.

## 9. Casi empates y unicidad en el límite

**Avance 093.** De (656) se obtiene el momento exponencial uniforme de $V(a,a')$ en (672) reservando una parte de la penalización para la distancia de las celdas. La independencia se aplica a un itinerario determinista de pasos. La suma ponderada sobre desplazamientos es finita y el piso total da $\sum k|a-a'|\le(C_0+1)m$ y $\sum V\le(2C_0+1)m$. Con $J$ grande esto fuerza al menos la mitad de pasos moderados. La ganancia uniforme del teorema 27, seguida de (656) con $D_0$ suficientemente grande, da (673) confinando las dos caras de cada salto.

El punto crucial de (674) es condicionar primero en el exterior de la franja y después en el resto de ella fuera de $Q$. Si $A_Q$ tiene probabilidad condicional positiva, existe un testigo con los demás pasos fijados y extremos del paso en las celdas admisibles. Cualquier realización de $E_Q$ permite reemplazar todo ese paso con mejora al menos $B_s$. Los extremos y los otros pagos permanecen iguales aunque el paso original hubiese salido de la caja. Por tanto $E_Q\subset F$ salvo nulos en esa ley condicional y $E[\mathbf1_F W_Q]$ allí es $P(F^c)$. Cuando $A_Q$ tiene probabilidad condicional nula basta la asociación. La suma centrada de los $W_Q$ tiene varianza $O(\#\mathcal Q)$ por el solapamiento acotado y (673). La excepción de pasos moderados se estima separadamente en la ley ordinaria. Condicionar en la existencia previa del testigo al aplicar la cota cambiaría la ley de las cajas.

La elección $m=\lfloor a\zeta b^{-1/\Theta}\rfloor$ es factible pues $bB\ge1$ implica $b^{-1/\Theta}\le C T$. Con $a$ pequeño se tienen $s\ge s_0$, $B_s>bB$ y $R_s/R\le C b^{2\theta/\Theta}$. El coste de (674) resulta a lo sumo $C\sqrt{(1+D)/\zeta}\, b^{1/(2\Theta)-1}$. Para (677) restar el máximo de $f$ traslada también el umbral. Un óptimo en el intervalo de interés queda a distancia de premio a lo sumo $2bB$ del umbral superior, por eso el margen $3b$ permite la desigualdad estricta. Con $l=b^{-\delta}$, $D=O(l)$, la pérdida en el exponente es a lo sumo $\delta/2$ antes de absorber los fallos. En (678) se usan los techos desde las dos puntas exteriores para acotar por debajo el premio de todo subtramo.

En (679), $d_0=b^{a_0}$, $l=d_0^{-1}$ y $\zeta\asymp d_0^K$ dan oscilación $O(d_0^{K\theta-2})=o(d_0)$ por (678), con $Ka_0<1/\Theta$. En la franja que separa a los dos candidatos, $F_0$ es medible con el exterior al exigir evitación en ambas caras. El competidor interior está a distancia a lo sumo $2bB$ del umbral $F_0+bB$. La condición $(K+1)a_0<1/\Theta-1$ da $mB_s\gg lB$. La condición $a_0<2\theta/\Theta$ permite insertar las cajas. Se suman las cotas sobre la malla determinista de franjas y el coste es $O(d_0^{-3K/2-2}b^\gamma)$, admisible por la última restricción sobre $a_0$. El testigo separado se usa para probar una inclusión de eventos, sin condicionar en su selección.

Finalmente para (680), una vez fijados los datos exteriores, el máximo discreto dividido por $B_S$ es exactamente el supremo de $f$ más el campo crudo leído en los sitios redondeados sobre el compacto. Esto vale incluso cuando el supremo de $f$ dentro de una celda no se alcanza. La convergencia uniforme y el acceso eventual en la realización de 091 dan convergencia al máximo continuo. Las razones de escalas para la duración $(b-a)S$ están entre constantes positivas. En abiertos, (677) da ausencia de átomos. Si dos geodésicas difieren en una fecha racional, se aproximan sus tres posiciones por redondeo y se concatenan dos óptimos discretos para cada una. La igualdad de geodésica y la convergencia uniforme dejan dos candidatos de pérdida relativa arbitrariamente pequeña, separados a escala macroscópica. Fatou y (679) excluyen la pareja tras hacer tender la tolerancia a cero. Se puede expresar el evento con dos intervalos compactos disjuntos de extremos racionales para la posición intermedia, usando (658). Esta prueba cubre geodésicas que no hubieran surgido como límites de óptimos discretos. La unicidad es para cada dato prefijado o independiente de la losa. Quedan fuera de la conclusión la unicidad simultánea en todos los datos y la identificación de la ley límite.

## 10. Ensayos de refutación y comprobación finita

Encontré tres contraejemplos para variantes que podrían introducirse al abreviar la prueba.

* Con dos marcas consecutivas en cero y ninguna otra, $K(0,1)=1$ mientras $H(0,1)=-\infty$ y $H^+(0,1)=0$. La transposición temporal y las desigualdades vecinas no se pueden sustituir por identidad en los mismos relojes.
* Con la única marca en cero, las filas $0,1$ y columnas $-1,0$ dan $H^+(0,-1)+H^+(1,0)=0<1=H^+(0,0)+H^+(1,-1)$. Monge falla al aplicar el piso. El uso en (15.7) requiere el evento de acceso o su corrección en esperanza.
* Con entrada de alturas $0,-2,0$ en $-1,0,1$ y $-\infty$ fuera, las marcas $0,0,1$ permiten elegir una óptima de $1$ hacia $0$ y otra de $-1$ hacia $1$ que se encuentran y cobran ambas uno. Una selección arbitraria entre empates no autoriza el argumento de disjunción de ramas. La elección extrema común de 092 sí lo autoriza.

Además ejecuté una comprobación exhaustiva en memoria con Python. Enumeré las 3.280 palabras de longitud de cero a siete sobre $\{-1,0,1\}$ en la caja de cinco filas $\{-2,\ldots,2\}$. Para cada palabra calculé por programación dinámica $H$, $K$ y $H$ con palabra invertida desde cada semilla. Usé como transiciones la espera y los movimientos de distancia a lo sumo uno con receptor o emisor en la marca, pagando uno sólo por permanencia en ella. Verifiqué 984.000 desigualdades de Monge sin piso, 82.000 transposiciones escalares y 59.040 desigualdades vecinas de (15.2) en las tres filas centrales.

Para comprobar el orden usé las entradas $0,i,-i$ en las cinco filas y los perfiles parciales con ofertas $(0,-2,0)$ y $(0,-1,0)$ en $-1,0,1$ o $0,0$ en $-2,2$, con $-\infty$ en los otros sitios. En cada actualización formé los prefijos ganadores desde cada posible predecesor y comprobé que su mínimo o máximo coordenado era un prefijo admisible de la lista de candidatos. Comparé cada par de salidas, verificando orden en cada corte e igualdad de prefijos hasta todo sitio compartido. Las 78.720 combinaciones de palabra, entrada, orientación y extremo pasaron. Estos cálculos detectan errores de convención en cajas finitas. Los argumentos uniformes en duración y anchura son los de las secciones anteriores.

## 11. Huellas de la lectura

SHA-256 con rutas relativas a BD. Los seis capítulos y tres avances encargados se comprobaron al abrir y al cerrar el informe. Los demás textos se usaron como definiciones o premisas y para localizar las fórmulas históricas. La lectura de 088 a 090 fue selectiva.

~~~text
b561c24a200e9c568b4e8397788ee0928d28c8287e1fa11920900a6c4c35b361  AGENTS.md
f23d729d1219a0b02fcc25c22432767e5075bd3888d918501a9a0088b6628808  prueba_kpz/capitulos/08_origenes.md
bade3ad9616826afbade28397c7e5a208d54628eb295008214a952b9706d6975  prueba_kpz/capitulos/09_facetas.md
1ee0a1d3db66f1e0a7d43ceb5a2afdfbda0e15fc1e30043b94327cee1892233b  prueba_kpz/capitulos/14_cruce.md
4ba5b0adda49a8fe4e19b3ba01965a36d88298567a3799255e1232a1c6953f6b  prueba_kpz/capitulos/15_semilla.md
cb78b45dfd6887317103be0d2d407d496ffcdd10b0c01cf093475b704c39fba2  prueba_kpz/capitulos/16_ceros.md
22e6695e5a7e9ef47fbae60c6937d87a85409ac3736fdf33ffe0cb53e3d21b73  prueba_kpz/capitulos/17_pisos.md
25cdf6a43ba765d90544e24a13fd9e2cf97d708f993cce9127c156e4ca4213ef  avances/091_tramos.md
96f11827c1757968bd1bbd72daca4102b99129257584ac70fe1c01fed38d7660  avances/092_ramas.md
c2828dc9241a6dceb3d204c5c162724f9927a2b0dd371c01e3643cc68b249199  avances/093_franja.md
b51f213a0d4aba567c82d205e4660f73874543ce6b99c8d0c28b46928496dadf  prueba_kpz/capitulos/01_relojes.md
d18150afa82ce5e5e267025cbde5961421d870192a588ee75b46947fa9454e03  prueba_kpz/capitulos/02_diferenciabilidad.md
3c3828d219f3dca67917fa85c40085f2b38fd2e8b1dab13f510209365d7dbcda  prueba_kpz/capitulos/03_equilibrio.md
43c14c41c12cbfe11afab7948d1fb4c3c74a2412d9821b381ed81113754bd244  prueba_kpz/capitulos/04_franjas.md
cbe9dd3ccd2acb0bbdd1c90dfa602a4c6718bfa678fdcbe58733b43231f9cfea  prueba_kpz/capitulos/06_separacion.md
7b4ef24f4535b60775269d9f1cfe26323caaf47c44df387943eb8436e54339bd  prueba_kpz/capitulos/07_parejas.md
5f89e2ed29502e9772365cda3b03e94a87d3624ffe031107a75038703f4f0b6f  prueba_kpz/capitulos/13_raiz.md
a4dd657f7914263f7434afad2161cd1001ec834228c534b76e9cf426b47481b4  avances/088_duplicacion.md
0f961d245fb16738ef5f949955df0c12a14ddb4eb0cf328c959fa1d035d0e5da  avances/089_fijacion.md
4416067dfbe2d97cda317a2ea18996783a68b4f2afd5427386025aab62e4be63  avances/090_ganancia.md
~~~

Cierre local del informe el 2026-12-15 a las 10:35:27 (-0300).
