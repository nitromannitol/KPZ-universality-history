# Revisión independiente de las secciones 18 a 22 de BD bilateral

15 de diciembre de 2026, Santiago de Chile. Versión congelada en
`historial/articulo_20261215_1216/`. Verifiqué las 57 entradas de
`SHA256.txt`, incluido el PDF con SHA-256
`a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1`.
Las líneas indicadas en este informe corresponden a los archivos fuente de ese corte.

## Dictamen

La cadena que va de las cotas intrínsecas a la compacidad del campo y de los caminos, al recuento de ramas y a la anticoncentración resiste los intentos de refutación que detallo abajo. **No encontré una laguna sustantiva ni un resultado central falso en este bloque.** Hay dos precisiones de alcance en la sección 21. Explico las lecturas que fallarían y las formulaciones justificadas.

Leí íntegramente las secciones 18 a 22 y el apéndice B. Contrasté los insumos de las secciones 1 a 17 y comprobé las aplicaciones que detallo al final. El dictamen depende de las estimaciones anteriores, en particular la de incrementos de la sección 13, y no certifica por separado toda la maquinaria de contactos ni la identificación posterior del paisaje. Para este bloque no se necesita importar una propiedad especial de un paisaje, de otro modelo de crecimiento o de un manuscrito externo. La desigualdad de ocurrencia disjunta y la asociación utilizadas están demostradas en las secciones 2 y 1.

### Alcance de las probabilidades

Los relojes ordinarios son de Poisson de tasa uno por sitio. En los problemas con datos de entrada aleatorios se usa la independencia del tramo futuro en el que se optimiza. Para las cotas de la franja, la ley es condicional a la información exterior especificada en la sección 22. Las constantes son uniformes en un compacto interior de precios y para los factores de cambio de unidades en intervalos positivos acotados lejos de cero. Se admiten sucesiones deterministas de precios distintas en cada escala. Esto no da una realización conjunta para todos los precios elegidos después de ver los relojes.

El campo crudo conserva $-\infty$ si falla el acceso. Los momentos con suelo usan $H^+=\max(0,H)$ antes de añadir la corrección lineal. Las concatenaciones, la definición de optimizador y las desigualdades de orden usan $H$. El término $r(j-i)$ conserva el signo físico, también cuando se consulta desde la cara terminal.

## 1. Insumos y posible circularidad

Revisé las referencias cruzadas de las secciones 1 a 22 y los argumentos que usan los resultados anteriores. La única referencia hacia un archivo posterior desde este intervalo es la de la sección 19 al apéndice B. La prueba allí del test sobre compactos usa los conos de la sección 1. Las menciones del apéndice a las secciones 49 y 50 señalan aplicaciones y el tratamiento de otros recuentos. El test para la sección 19 queda demostrado sin recurrir a ellas.

* En el cono de la sección 1, una palabra de $m$ marcas tiene número esperado de realizaciones $t^m/m!$ por los momentos factoriales de Poisson, incluso con sitios repetidos. Fijar el destino deja a lo sumo $3^{m-1}$ palabras para los últimos $m$ usos. La espera permite extender al intervalo determinista todas las consultas más cortas. La intersección numerable sobre sitios y ventanas enteras basta para obtener finitud local simultánea.
* Para dos eventos crecientes sobre bits, la diferencia entre el producto de las probabilidades y la cota inductiva de la sección 2 es $p^2(a_1-a_0)(b_1-b_0)\ge0$. El coeficiente $1-2p$ es no negativo en la aplicación. En volumen $V$, dos raleos independientes dado el proceso de intensidad $l$ comparten intensidad $1/l$. Cambiar esa parte por dos copias independientes cuesta a lo sumo $3V/l$. Se obtiene la convergencia en segundo momento de cada probabilidad condicional. Esto autoriza aplicar la desigualdad a cualquier familia finita de certificados de marcas disjuntas. Las visitas repetidas a una columna no permiten tratarla como una columna nueva.
* La ley estacionaria bilateral en el tiempo se obtiene por consistencia desde tiempos enteros negativos en la sección 3. Su evolución se puede fijar en todos los cortes intermedios mediante las mismas marcas. Para la sección 21 bastan los incrementos, el flujo $v(r)$, la invariancia espacial y la independencia de las marcas futuras respecto del perfil anclado en el pasado.
* En las secciones 8 y 14 el control en un corte determinista precede al control simultáneo. Las cotas de varianza $dT/L\le C B^2$ con $L=B^2$ dan $B\ge d' T^{1/4}$. Si $h_t=1/B_t$, la identidad
  $T/t=(h_t/h_T)^2 U(r,h_t)/U(r,h_T)$
  da los exponentes $1/(2+\kappa)$ y $1/(2+\alpha)$ a partir de las secantes. Se puede disminuir el primero a $\theta\le1/4$. El segundo es $\Theta<1/2$. El cambio a unidades uno por debajo del umbral común altera constantes. No se usó curvatura cuadrática para obtener (18.1).
* En la sección 15 la comparación con el adjunto es sobre palabras en los mismos relojes. Leer $K(i,y)$ al revés da $H^{\rm rev}(y,i)$ y el precio se refleja. La comparación con una celda lejana en el problema original usa el precio $r\pm 1/B$ según el desplazamiento. Se gana $-|b-a|B+O(B)$ porque $R=B^2$, mientras el error determinista es $O(B)$. La desigualdad resultante se usa para el núcleo crudo. El control de incrementos con suelo y el encadenamiento de la sección 16 se aplican en ventanas fijas donde el acceso simultáneo falla con probabilidad exponencialmente pequeña.
* La probabilidad positiva de elevar simultáneamente todos los pares de una ventana en la sección 17 es necesaria en la sección 22. La ruta de las secciones 16 y 17 emplea primero compacidad **a una duración fija**. En la contradicción por pérdidas acumuladas se fija el número de intervalos antes del límite y se aplica la penalización de la sección 8 sólo en sus cortes deterministas. La repetición de un desplazamiento favorable en $n=\lfloor R_T/R_{T/(2k)}\rfloor$ tramos gana al menos $\zeta\sqrt{n/2}\,B_T$, con $n\to\infty$ al crecer $k$ y $n\le k$ para $k$ grande. Los dos conectores cuestan $O(B_T)$ con probabilidad acotada inferiormente. Esta deducción no requiere el ajuste en cuatro coordenadas. Para el sesgo de la línea, una concatenación elegida hacia atrás en tramos disjuntos produce fluctuaciones de orden $\sqrt m B_T$ frente a $O(m^\Theta B_T)$ para el tramo completo. Así se puede fijar un $m$ único suficientemente grande. La elección de la llegada de cada tramo usa sólo el futuro de ese tramo.

## 2. Segmentos simultáneos y cola exponencial

### Proposición 18.1

Para una pieza determinista de duración $u$, fijada una celda en uno de los extremos, la suma en el otro extremo se hace después de reservar parte de la penalización. Una cota de orden $p'$ para la parte positiva con penalización completa da, para la penalización reducida, una cola de la forma
$C_{p'}\sum_{j\in\mathbb Z}(1+l+c|j|)^{-p'}$.
Basta $p'>p+1$ para el momento $p$. Para la conexión al sitio desplazado en $\lfloor cu\rfloor$, el cambio de celda está acotado. El encadenamiento de los dos extremos evita pagar por cada sitio en la norma de la pérdida. Sólo para fallos de acceso se necesita la unión en los $O(1+R_u)$ sitios. En ese evento la espera vertical tiene coste $O(1+u)$, absorbido por la cola exponencial. En las piezas finales de longitud en $[1,2)$ se puede extender por espera para la cota superior y esperar directamente para la conexión. Esto cubre también un uso a duración cero al distinguir las dos caras de la marca.

El máximo ponderado $W$ de la prueba se puede tomar medible en el propio tramo. Para cualquier orden deseado se escoge otro orden $p$ superior con $p\theta/16>1$ y $p\xi>1$. La suma en niveles y celdas que figura en la prueba es entonces finita. Esta construcción importa para las aplicaciones en intervalos disjuntos de las secciones 24 y 29.

Verifiqué el paso de desplazamientos a diámetro. Al cortar además en los extremos espaciales del camino, la suma $D_*$ de los desplazamientos absolutos de las piezas en las unidades finales domina el diámetro. Es necesario admitir ambos lados de cada salto. Para un extremo de una pieza,

$$
 |b|\le1+\frac{R}{R_u}(|x|+D_*),\qquad
 \frac{B_u}{B}\frac{R}{R_u}=\frac{B}{B_u}.
$$

La segunda identidad da el factor correcto de la penalización. El error de una celda cuesta sólo $O(B_u/B)$. El exponente de las contribuciones positivas es
$\theta(1-2\xi-1/16)>5\theta/6$.
Hay un número acotado de piezas por nivel y $u\le2(1+t)$, también al usar la longitud de la pieza madre de un fragmento final. Con $\Delta=(1+t)/S$ el término problemático satisface

$$
 CW\Delta^{5\theta/6}D_*^\xi
 \le \tfrac{d'}2\Delta^{-\theta}D_*
  +C'W^{1/(1-\xi)}
       \Delta^{(5\theta/6+\theta\xi)/(1-\xi)} .
$$

El último exponente supera $3\theta/4$ y $\Delta\le2$. Para la conexión construida no se sabe que $D_*$ domine las excursiones dentro de las piezas. Basta sumar dos veces la cota de $-U$ sin penalización a la de $U+k\Delta^{-\theta}D$ ya demostrada para cualquier camino. Así se recupera el diámetro entero. Cambiar el extremo de referencia cuesta a lo sumo $D$ en su posición. El cambio de eje admitido añade $O(t/S)$ al diámetro, cuyo coste es $O(\Delta^{1-\theta})$.

### Corolario 18.2

El término $U+k'D$ es subaditivo por concatenación. Desde cualquiera de los extremos el sobrepaso de un nivel en una sola marca es a lo sumo $(1+|r|)/B+k'/R$. Un corte justo antes de un salto o justo después permite asignar la marca a una única pieza. Si se llega a $m(l_0+C_0)$, la parte restante después del primer corte tiene puntuación de al menos $(m-1)(l_0+C_0)$, incluso si la puntuación no es monótona. Se pueden extraer $m$ fragmentos.

El peligro sería condicionar en los tiempos elegidos o usar como evento creciente un primer cruce. Se fijan únicamente las celdas de los cortes. En cada fragmento basta la existencia de algún intervalo admisible con puntuación $\ge l_0$. Sus marcas usadas, incluidos los saltos de recompensa cero, lo certifican en ausencia del resto. Las condiciones sobre tiempos se reducen a un número finito de desigualdades lineales por lista y elección de extremos. Se puede agotar por cajas y aplicar la desigualdad de ocurrencia disjunta. La suma de probabilidades sobre cada extremo libre es $\le1/2$ para $l_0$ grande, por la penalización sobrante y $D\ge |b-b'|-1$. La suma iterada da $2^{-m}$. No interviene una propiedad de parada en los tiempos de corte.

## 3. Ajuste en cuatro coordenadas y apéndice B

El acceso simultáneo del teorema 19.1 se obtiene dejando un margen interior de velocidad en una malla temporal de paso fijo pequeño. La separación positiva de los tiempos del compacto y $R_S=o(S)$ son necesarias. Para cada consulta se espera en ambos extremos hasta tiempos interiores de esa malla. La unión cuesta a lo sumo un factor polinómico por los sitios y un número fijo de parejas de tiempos.

Para $\rho\ge1/S$ y $h=\rho^{\theta/2}$, la resolución de sitio es $O(S^{-1/2})=O(\rho^{1/2})$. En una caja espacial de lado $h$ en las dos coordenadas, el coste del encadenamiento a nivel $j$ en norma $m>4$ es
$C_m h^{1/2}2^{(2/m-1/2)j}$.
Tras cubrir con $O(h^{-2})$ cajas, el coste en norma es $C_m h^{1/2-2/m}$. La unión sobre $O(\rho^{-2})$ parejas de tiempos tras Markov a nivel $\rho^{\theta/8}$ deja
$C_m\rho^{m\theta/8-\theta-2}$.
El orden $m$ puede elegirse una vez fijado el orden requerido de la probabilidad excepcional.

Comparé dos consultas próximas mediante las mismas dos caras interiores, con huecos de longitud normalizada $\le3\rho$. Bajo $V\le\rho^{-\theta/8}$, las conexiones dan pérdida $O(\rho^{5\theta/8})$ y desplazamiento $O(\rho^{13\theta/8})$ al sumar ambas desigualdades. El valor completo es al menos $-C\rho^{-\theta/8}$. Para un optimizador se resta la cota superior del complemento de un hueco tomada desde el extremo externo opuesto. Queda una cota inferior $-C\rho^{-\theta/8}$ en el hueco y por tanto un desplazamiento $O(\rho^{7\theta/8})$. Así
$\rho+C/R_S+C\rho^{7\theta/8}<h$
para $\rho$ pequeño. El optimizador de la primera consulta y las conexiones de la segunda comparan los núcleos intermedios por el módulo espacial. Invertir la comparación da (19.2), con las lecturas laterales y los errores de redondeo declarados.

En la interpolación basta una última escala en $[1/S,2/S]$. Por debajo de ella la pendiente en cada coordenada es $O(S^{1-\theta/8})$. Por encima, se usan vértices a distancia a lo sumo $\delta+2/S$ y una escala diádica comparable. La suma de probabilidades de fallo es uniformemente pequeña desde un radio inicial pequeño. Para los momentos se integra la cola a nivel $C\rho^{-\theta/8}$ hasta el umbral de la última escala. En su fallo se usa Cauchy–Schwarz con un momento crudo polinómico obtenido por los conos y la espera. Eso justifica los momentos de $A_S^\circ,A_S^{\rm int}$. Un error infinito por falta de acceso sólo resulta pequeño en probabilidad.

La varianza de cada evaluación queda separada de cero por la estimación de predicción a duración $S(t-s)$ y la comparabilidad de escalas en el compacto. El desplazamiento de tiempo requiere traducir también las columnas por el entero próximo a $cS$ veces el desplazamiento normalizado. El módulo absorbe la discrepancia residual. Para intervalos deterministas con interiores disjuntos hay independencia de listas finitas de lecturas crudas por los incrementos de los relojes. El paso al límite se hace con esas listas y luego con familias densas numerables. Sería incorrecto exigir la independencia exacta de las interpolaciones que usan vértices de ambos lados de un tiempo común.

El apéndice B resuelve una objeción real a la aproximación racional en cerrados arbitrarios, por ejemplo un conjunto que sólo contiene un punto no racional. En volumen finito, una vez fijadas las pertenencias de las marcas y los sitios, las recompensas son máximos de una lista finita de funciones continuas. Los indicadores de disponibilidad se tratan por casos. Cada restricción estricta se sustituye por una cerrada con margen $1/n$. Hay finitas restricciones por caso, así que un mismo $n$ basta. La proyección del conjunto cerrado al espacio de los datos es cerrada porque la coordenada de consulta está en un compacto. La evaluación conjunta en $C(K)\times K$ es continua incluso para un comparador aleatorio dependiente. La unión numerable y la estabilización por conos dan la medibilidad indicada.

## 4. Realización conjunta y geodésicas

### Lema 20.1

Una sucesión de controles con momentos acotados podría ser casi seguramente no acotada. La prueba evita ese problema haciendo converger los registros $J_{S,m}$ **con** el campo. En la caja abierta, los tiempos racionales desde la derecha preservan eventualmente qué marcas pertenecen al intervalo $(Ss,St]$. Las posiciones racionales se perturban dentro de sus celdas de redondeo para conservar los sitios. Para cada aproximación sólo interviene un cono finito. Esta argumentación usa que se trata de cajas abiertas.

Al pasar de la posición efectiva al centro de la consulta, el error en la penalización cuesta
$C_m\Delta^{-\theta}/R_S\le C'_m\Delta^{3\theta/4}$,
pues $\Delta\ge1/S$, $R_S\ge dS^{1/2}$ y $7\theta/4\le7/16$. Se pueden reservar dos veces $k_m$ en (20.2) tomando el menor de los dos pesos espaciales de los extremos. El límite hereda la cota de momentos para la mínima constante admisible por máximos finitos en puntos racionales, truncación, agotamiento y continuidad.

Verifiqué las tres regiones descartadas en el supremo. Para $t-s<\eta$ queda $V_{S,m}(\eta+1/S)^{\theta/4}$. Para $w>N$ queda $C_m V_{S,m}(1+N)^{-\xi}$. Para $w\le N$ y el otro extremo más allá de $2N$ se exige $V_{S,m}\ge d_m N/(1+N)^\xi$ para tener numerador positivo. Las tres cotas son uniformes al tomar primero límite superior en $S$ y luego retirar los cortes. En la región restante la duración está separada de cero y la clausura es compacta. El funcional truncado es continuo en norma uniforme y la variación de $\Delta$ desaparece uniformemente. Se obtiene convergencia conjunta para cada familia finita y ajuste en el producto numerable por excepciones sumables.

### Construcción del acoplamiento

El espacio de registros es completamente metrizable y separable, incluyendo los errores en $[0,\infty]$ con el extremo compactificado. Los radios de las bolas pueden evitar las esferas con masa positiva de la ley límite. Las restas de bolas precedentes y el refinamiento por los ancestros conservan frontera nula para cada celda. El único uniforme compartido evita los extremos de los intervalos de masas para todas las leyes y todos los niveles. A nivel fijo, la celda elegida para el límite tiene sólo finitos hermanos anteriores dentro de su padre. Por convergencia de las masas e inducción en el nivel, las elecciones coinciden eventualmente a ese nivel.

Para el límite puede ocurrir que el límite de representantes esté en una frontera. La ley se identifica igual mediante funciones Lipschitz acotadas con error de diámetro. En el experimento $n$ se muestrea la **ley entera** restringida a la preimagen de la celda elegida a nivel $n$, con su normalización. La mezcla da la ley original por totalización sobre las celdas positivas. Cada experimento conserva todos sus relojes y toda dependencia interna. La coincidencia eventual a cada nivel fijo y los diámetros decrecientes dan convergencia casi segura de los registros a lo largo de toda la sucesión de leyes que converge. Los errores numerables dan en un único evento acceso eventual y convergencia uniforme cruda en cada compacto.

### Teorema 20.2

Con extremos en un compacto de duraciones positivas, el valor de todo camino de déficit normalizado $\le1$ tiene una cota inferior común. Al cortar en $u$, cada extremo externo está acotado y cada parte tiene cota superior $C-k|z_S(u)|$ por (20.1). Su suma confina simultáneamente los caminos. Restar las cotas superiores del prefijo y del sufijo da un piso común para la recompensa de todo segmento intermedio. Aplicar el registro al segmento confinado da

$$
 |z_S(v)-z_S(u)|\le C(v-u+1/S)^\theta .
$$

Se toma el sitio tras la actualización y la marca pertenece al segmento que termina en ella. Los límites laterales cubren las otras caras. La interpolación en intervalos físicos de longitud entre uno y dos cuesta $O(S^{-\theta})$ y deja pendientes de orden $S^{1-\theta}$. Esto da el módulo de Hölder para las interpolaciones y precompacidad de los caminos originales con límites continuos. La reparametrización afín tiene factores controlados por el compacto de extremos.

Para cualquier partición fija con duraciones positivas, la suma de los óptimos discretos de las piezas está entre el valor del camino y el óptimo completo. Las correcciones se suman exactamente. Al anularse el déficit se obtiene (20.3). Concatenar óptimos por un sitio redondeado arbitrario da la desigualdad opuesta necesaria para la composición. Un límite de óptimos completos produce un punto donde se alcanza el máximo. Todo este razonamiento es determinista en el evento común. Se permiten particiones, extremos y caminos elegidos en función del campo.

La aproximación de una geodésica dada con sus extremos redondeados usa niveles diádicos fijos antes del límite y después una diagonal creciente. Para cada nivel $j$ hay un índice desde el cual todos los tramos tienen acceso y el déficit total es $\le2^{-j}$. La anidación obliga a todo límite a coincidir con la curva en los tiempos diádicos. Aquí se obtiene déficit normalizado tendiente a cero. La aproximación por óptimos exactos con extremos variables necesita el paso adicional de la sección 50. La ordenación final en la sección 20 se deduce sumando Monge en cada intervalo de una partición. Ninguna suma ordenada puede exceder su propio valor de extremos. La compacidad permite minimizar o maximizar la integral de posición y el cierre bajo mínimo y máximo puntual da las curvas extremas.

## 5. Ramas, orígenes y edad de separación

### Sesgo, itinerarios y representantes

Para (21.1), en un destino fijo el máximo normalizado tiene media $\le-d$ por el sesgo de la línea recién iniciada. La oscilación al ampliar a un intervalo de diámetro $\delta_0R_s$ cuesta $C\sqrt{\delta_0}+O(1/B_s)$ después de normalizar. Se fija $\delta_0$ pequeño y luego $s_0$ grande. La parte negativa del máximo queda dominada por la de un destino fijo y la parte positiva tiene cola exponencial por el corolario 18.2. Si $X$ es ese máximo, para $\lambda$ suficientemente pequeño

$$
 \mathbb E e^{\lambda X}\le1-\lambda d/2+C\lambda^2
 \le e^{-\lambda d/4}.
$$

En pasos deterministas disjuntos se pueden multiplicar las cotas. Como $B_T/B_s\le C m^\Theta$, se obtiene (21.2). En ambas orientaciones se especifican **llegadas físicas**. No hace falta conectar entre sí los puntos elegidos para los máximos libres.

Al dividir la ventana en $N_m$ celdas, las etiquetas en cada corte de los $k$ caminos ordenados tienen a lo sumo $\binom{k+N_m-1}{N_m-1}$ posibilidades. La cota publicada es mayor. Para etiquetas fijas, los eventos sobre la suma de máximos libres son crecientes y los usos de cada camino, incluidos sus saltos, certifican su evento. Basta disjunción de los conjuntos de marcas. Para $m=\lceil\sqrt{k}\rceil$ y $A,D\le C_0 k^{1/4}$,

$$
 N_m\log(k+2)=O(k^{1/4+\Theta}\log(k+2))=o(k),\qquad
 A m^\Theta=O(k^{1/4+\Theta/2})=o(m).
$$

Así queda un exponente $\le-d k^{3/2}$ para $k$ grande. La segunda comparación usa estrictamente $\Theta<1/2$.

La consistencia con una misma lista sobrevive a prohibiciones comunes de visitar una región. Cambiar las continuaciones en un encuentro preserva la suma de las recompensas y la admisibilidad en las dos caras. La sustitución de una parte hacia la lista por otra mejor o igualmente buena más extrema contradice la elección. En lectura inversa se intercambian los papeles de prefijo y sufijo, manteniendo las recompensas físicas. Dos usos de una misma marca obligan a coincidir en la cara de llegada física. Por tanto representantes de grupos distintos no comparten marcas entre el corte y la consulta.

En (21.4), para $k\ge C A^4$ se puede aplicar la cota anterior. Basta considerar $k\le C(1+A R)$, luego $m=O(1+T^{\Theta+\eta/2})=o(T)$ con $\eta$ pequeño. La suma de colas da $\|N\|_p\le C_p(1+A)^4$. El argumento compara con un evento en los relojes ordinarios sin restricciones. No requiere que la prohibición tenga alta probabilidad. Para una lista independiente en una ventana fija se puede restar su máximo y probar con un sitio que lo logra. En ausencia de acceso se paga la probabilidad exponencial y en los demás casos el encadenamiento de la semilla da un piso común. Las cotas de los prefijos y sufijos desde las ventanas externas controlan las pérdidas en todos los subintervalos.

### Proposición 21.2

En el anillo de radio $2^jR$ la oscilación normalizada del dato inicial cuesta $C_p 2^{j/2}$. El peso $2^{3j/4}$ deja una serie sumable. El piso uniforme por la semilla central y, en caso de inaccesibilidad, por la vertical, combinado con

$$
 (S_i+Z)/B\le V_2-kD+C V_0(1+D)^{3/4}
 \le V_2+C'(1+V_0)^4-kD/2
$$

da (21.7) para todos los óptimos, también con tolerancia $B$. El acotamiento de $Z$ por abajo se obtiene restando el dato inicial. Los distintos orígenes extremos producen representantes sin reuniones. En $1+\lfloor R\rfloor$ destinos la suma de colas, usando $a=k^{1/4}$, da momentos acotados de su número.

La sucesión de orígenes es no decreciente y covariante por traslación. Por ello
$\mathbb E K_l=1+(l-1)\mathbb P(I_0\ne I_1)$.
Se deduce la cota superior vecinal y por unión la de distancia $n$. A distancia $\lceil C R\rceil$ las dos localizaciones separan los orígenes con probabilidad al menos $1/2$. Subdividir en intervalos de longitud a lo sumo $n$ y usar que la probabilidad de cambio crece con la longitud da la cota inferior. El argumento de transporte de masa requiere que cada origen utilizado tenga un primer destino. A $T$ fijo, (21.7) y Borel–Cantelli garantizan $I_y\to\pm\infty$ en los dos extremos. Enviar una unidad desde cada origen usado a su primer destino identifica la probabilidad de ser usado con la probabilidad de cambio. Para un conjunto determinista $J$ queda la cota $C|J|/R$ por unión. Aplicarla alrededor de la media en un intervalo de radio $\delta R$ da la cota inferior de varianza. Aplicarla a intervalos abiertos reescalados y pasar al límite da densidad acotada en cualquier límite con $T\to\infty$.

Para permitir todos los empates en (21.8), la diferencia entre el valor de equilibrio anclado en $z$ y el de la línea tiene media $\ge d_0 B$ y segunda norma $\le C_A B$ en la ventana central. Si hay algún óptimo desde la ventana de radio $\delta R$ de $z$, dicha diferencia se acota superiormente por la máxima fluctuación inicial en esa ventana. Para $p_{\rm fuera}$, probabilidad de que no haya tal óptimo, queda $d_0\le C\sqrt\delta+C_A\sqrt{p_{\rm fuera}}$ a tiempos grandes. Fuera de la ventana central basta (21.7). Esta conclusión es más débil que una cota de densidad para elecciones arbitrarias entre empates.

Para (21.9), la elección extrema con el mismo proceso de equilibrio es coherente al restringir desde horizontes enteros por programación dinámica. Tras reunirse hacia atrás las curvas permanecen juntas en esa dirección. La probabilidad de orígenes distintos en el corte de edad $T$ tiende a cero para $n$ fijo. La separación hacia delante ocurre en una marca con salidas vecinas, porque en una marca sólo se puede saltar a su único sitio. Un tiempo determinista casi seguramente no coincide con esa marca. Si en el corte de edad $T$ ambos orígenes son iguales, uno se desvía al menos $n/2$ de su centro. Esto da la segunda cota por (21.7).

### Comprobación finita auxiliar

Busqué fallos de orden y consistencia enumerando las $3^6=729$ palabras de seis marcas en tres sitios $-1,0,1$, con salidas de la caja prohibidas. Para cada palabra usé el caso sin prohibición y los tres casos de prohibir un sitio en el corte tras el tercer uso temporal. Probé ambas lecturas, $2r\in\{-1,0,1\}$ y las listas de recompensas duplicadas $(0,0,0),(2,-1,2),(-1,3,1),(0,-\infty,0)$. En cada marca se permite esperar o saltar al sitio marcado accesible y se cobra toda estancia en el propio sitio marcado. Omitir ese cobro nunca mejora una trayectoria de posiciones dada. Maximicé $2P+2r(j-i)+2f$ por consulta y verifiqué que ambos extremos punto a punto pertenecen al conjunto de óptimos. Para consultas consecutivas accesibles verifiqué orden en todos los cortes y coincidencia hacia la lista al encontrarse. Hubo 69 984 casos, 390 786 consultas extremas, 1 755 726 comparaciones de orden y 925 306 comprobaciones de reunión sin fallo. Este ensayo sólo prueba casos finitos. Las cotas uniformes provienen de los argumentos anteriores.

## 6. Anticoncentración condicional

### Proposición 22.1 y resolución física uno

La franja es determinista. Al fijar el exterior, $z$ y los pagos $f(i,j)$ se mantienen fijos y toda conexión interior entre los mismos extremos debe ser admisible. Es crucial mantener esta última hipótesis. Por ejemplo, a precio cero, en una franja centrada en el sitio cero durante todo el intervalo, si se permitiera únicamente la lista vacía desde ese sitio con pago cero, el valor sería determinista. Al elegir ese valor como umbral se tendría probabilidad uno para $A$, en contradicción con (22.2) al tomar $b=1/B$ y luego $T\to\infty$.

De $m=\lfloor a_0\zeta b^{-1/\Theta}\rfloor$, $1/B\le b$ y $B\le CT^\Theta$ se desprende $s=\zeta T/m\ge c/a_0$. Por (18.1),

$$
 \frac B{B_s}\le C(m/\zeta)^\Theta\le C a_0^\Theta b^{-1},
 \qquad
 \frac R{R_s}\le C b^{-2}.
$$

Se escoge $a_0$ de manera que $B_s>bB$ y $s$ supere los umbrales utilizados. La constante $J$ de los pasos moderados se obtiene de la cola en (18.3) y puede fijarse antes de reducir $a_0$ para aplicar la sección 17 al nivel $J+1$. No se exige que $s$ diverja al crecer $m$.

Para $n=\lfloor\sqrt m\rfloor$ y $u=\zeta T/n$ se tiene

$$
 \frac{wR}{R_u}\ge d m^{\theta-\nu},\qquad
 \frac{wR}{nR_u}\le C m^{\Theta-1/2+2\Theta\nu},\qquad
 \frac{nB_u}{mB_s}\le C(n/m)^{1-\Theta}.
$$

El exponente del medio es estrictamente negativo por la restricción sobre $\nu$. Además $u=(m/n)s\ge d\sqrt m$. En una completación independiente, la interpolación lineal entre extremos del tercio central y el redondeo dan desplazamientos por paso de a lo sumo $R_u$. La cantidad de pasos y de celdas de ancho $R_u$ es polinómica en $m$, incluso si el número de sitios es mucho mayor. El teorema 19.1 y el acceso simultáneo dan todas las conexiones necesarias a coste $m^\epsilon B_u$ por paso con fallo de cualquier orden inverso de $m$. Una conexión de ese valor que saliera de la franja exigiría una puntuación en (18.3) de al menos $c m^{\theta-\nu}-m^\epsilon$. El límite $\epsilon<\theta-\nu$ excluye esta posibilidad al mismo coste probabilístico. La suma de pérdidas es $o(m B_s)$ por $\epsilon<(1-\Theta)/2$. El suceso de que existan las conexiones confinadas depende únicamente de los relojes interiores. Así se transfiere la estimación a la ley condicional dada la información exterior verdadera.

En $A$, cualquier testigo del tercio central tiene $Z$ a menos de $bB$ del mejor $Z$ admisible para sus propios extremos, por cancelación de $f$. En la buena conexión resulta $Z\ge-m B_s$. Tratar estos extremos como predeterminados y aplicar una estimación puntual habría perdido la uniformidad.

### Pasos moderados

Para celdas de ancho $R_s$ y $\ell=|i-j|$, la cola de (18.3) y $D\ge\ell-1$ dan $\mathbb E e^{\lambda V_{ij}}\le C$ con $V_{ij}=(U_{ij}+2a\ell)^+$ para $a,\lambda$ pequeños. En una trayectoria fija de celdas se multiplican los momentos porque los pasos de tiempo son disjuntos. La unión se hace antes de seleccionar ningún camino y cuesta

$$
 C(1+wR/R_s)
 \left(C e^{-\lambda C_1}\sum_{\ell\in\mathbb Z} e^{-\lambda a|\ell|}\right)^m .
$$

El prefactor es polinómico por $R/R_s\le C(m/\zeta)^{2\Theta}$ y (22.1). Fuera de ese fallo, escribir $Q=\sum V_{ij}$ y $P=\sum a|i-j|$ da $Q-P\le C_1m$ y $Q-2P\ge-m$. De aquí $P\le(C_1+1)m$ y $Q\le(2C_1+1)m$. El número de pasos con distancia mayor que $J$ o recompensa normalizada superior a $J$ es a lo sumo
$[(C_1+1)/a+2C_1+1]m/J$.
Un $J$ fijo lo hace menor que $m/2$. Aunque el cálculo usa una completación, la conclusión sobre todos los caminos del tercio central depende sólo de la franja.

### Variación de una caja y suma de covarianzas

En el paso y la celda inicial correspondientes a $Q$, el suceso $E_Q$ exige las conexiones altas **dentro de la caja**. El teorema 17.1 cubre todos los pares de sitios en la ventana de celdas con $|i-j|\le J$, ajustando el centro por a lo sumo dos sitios. La probabilidad de que un camino de ese valor salga de un radio $D_0R_s$ se hace menor que la mitad de la cota positiva mediante (18.3). Se fija $D_0$ antes de tomar $m$ grande. Las cajas caben por $wR/R_s\to\infty$. El número de vecinas que se solapan está acotado por una constante dependiente de $D_0$. Las coincidencias de borde temporal ocurren en cortes deterministas sin marcas casi seguramente.

Puse a prueba la desigualdad $\mathbb P(A_Q)\le \mathbb E[\mathbf1_F W_Q]$ fijando también todos los relojes de la franja salvo $Q$. Si existe una realización con testigo moderado de $A_Q$, se conserva su prefijo y sufijo fuera del paso completo. En toda realización de $E_Q$ se reemplaza el paso, aun si el original se había alejado fuera de $Q$. Las marcas del resto del camino pertenecen a otros intervalos temporales y los sitios en ambas caras son los mismos. El incremento es al menos $B_s>bB$. Por tanto $E_Q$ fuerza $F=\{L>z\}$. Como $p_Q$ no cambia bajo este condicionamiento, el valor condicional de la covarianza es $1-\mathbb P(F)$ y domina $\mathbb P(A_Q)$. Si $A_Q$ tiene probabilidad condicional cero basta asociación de los dos sucesos crecientes. Es importante no condicionar además en el buen comportamiento de los caminos.

Cada testigo válido fuera de los fallos anteriores entrega al menos $m/2$ cajas distintas. Los $W_Q$ son centrados, uniformemente acotados y, dadas las variables exteriores, independientes en cajas disjuntas. Por Cauchy–Schwarz y el grado de solapamiento acotado,

$$
 \tfrac m2\big(\mathbb P(A)-C_p m^{-p}\big)
 \le C\sqrt{\mathbb P(F)\mathbb P(F^c)m(1+wR/R_s)} .
$$

El error se absorbe en la primera cota de (22.2). Para $m$ grande la parte entera sólo cambia una constante. La segunda cota es

$$
 C \zeta^{-1/2}b^{1/(2\Theta)}(1+\sqrt w/b)
 =C\zeta^{-1/2}(b+\sqrt w)b^{1/(2\Theta)-1}.
$$

Se conserva una potencia positiva de $b$, incluida la resolución $bB=1$.

## 7. Unicidad en el límite y usos posteriores

### Corolario 22.2

Para datos fijos, la semicontinuidad superior en el compacto y la finitud en algún punto garantizan un máximo real en el límite. En la aproximación se asigna a cada pareja de sitios el supremo de $D_S f$ sobre la fibra de redondeo. Aunque esa fibra no sea cerrada, el máximo discreto dividido por $D_S$ es el supremo sobre $K$ de $f+A_S$. Por tanto el error respecto del máximo límite queda acotado por el error uniforme del campo. Para toda geodésica maximizante, las aproximaciones del teorema 20.2 tienen pérdida $o(B_T)$ también para el problema con estos pagos. El pago de la fibra es al menos el de su pareja original y el máximo global da la cota del otro lado.

Un átomo propuesto $u$ se prueba dentro de franjas de radio entero creciente centradas en cero. En cada evento con una geodésica estrictamente en el tercio central, para cada $b>0$ pequeño y $S$ grande se tiene $F\le D_Su+bB_T$ y un testigo de valor superior a $D_Su-bB_T$. El umbral alto y el margen $3b$ sirven en (22.2). Se toma primero límite inferior de los eventos discretos, después $b\downarrow0$ y por último la unión numerable sobre radios. La cota por probabilidad exterior del límite inferior basta incluso antes de verificar medibilidad de la elección de una curva.

Dos geodésicas diferentes, aun cuando sólo se supiera que difieren en un extremo, difieren en un intervalo interior por continuidad. Se eligen tiempos racionales y centro y radio racionales con márgenes estrictos que separan una curva en el tercio central de la otra completamente exterior. Las aproximaciones discretas preservan los márgenes en ambos lados de las marcas. El valor $F_0$ de evitar la franja es exterior porque un camino que la evita no usa ninguna de sus marcas. Para el candidato que la cruza, la optimización del prefijo, el sufijo y el pago común, fijando los sitios de las caras, sólo consulta datos externos. Los cortes temporales son deterministas. Eventualmente $F_0$ es finito, $F\le F_0+bB_T$ y el testigo central supera $F_0-bB_T$. Se puede aplicar la misma estimación con umbral exterior $F_0+bB_T$ y margen $3b$.

Las conversiones $T=(t-s)S$, $B_T\asymp D_S$, $R_T\asymp L_S^*$ mantienen duración relativa y ancho entre constantes positivas para cada franja elegida. Por eso (22.1) vale para $b$ pequeño y después $S$ grande. La existencia de dos soluciones se detecta imponiendo el paso por dos intervalos compactos racionales disjuntos a un mismo tiempo interior racional y verificando igualdad de máximos. La composición y la existencia de geodésicas dan la equivalencia. Condicionar en datos independientes del campo del tramo reduce a la afirmación para datos fijos. La excepcionalidad puede depender de la consulta. Afirmar unicidad simultánea para todo pago elegido a partir del campo sería falso. Por ejemplo, en dos pares deterministas distintos se puede cancelar exactamente cada valor del campo con su pago.

### Aplicaciones que contrasté

* **Secciones 23 y 28.** En la 23 la lista de sitios retenidos se recalcula con prohibición de tocar la franja. Esta lista sí se fija con el exterior y (21.4) controla el coste de sumarla. La localización y el módulo sólo prueban una inclusión de eventos. En la 28 se fijan primero los índices, las demoras y las franjas deterministas posibles. En el test de un índice se prohíben las franjas posteriores. Los requisitos de índices menores ignoran así las marcas que se integran al recorrer la lista en orden decreciente. El indicador de probabilidad condicional positiva respecto del exterior de toda la lista se conserva durante esa integración. La condición $1+D_j\le2^{-w_j}B_j$ asegura el umbral $bB_j\ge1$ sin pedir un incremento mínimo entre valores reales diferentes.
* **Secciones 24 a 31 y 35.** La independencia entre niveles en la construcción de la sección 24 usa constantes medibles en tramos temporales disjuntos. La sección 25 divide en un punto de visita libre por una unión de los dos posibles extremos. La comparación de la sección 29 usa una desviación de eje $|\bar c-c|S/R=O(n^{-1/4}S^{1/2})=o(1)$ para $S\le n^{1/3}$. En la 30 se distinguen las muestras efectivas y las completaciones ordinarias. Para las primeras se exige explícitamente la hipótesis condicional de la sección 29. En la 35 el argumento tras borrar una marca une dos conexiones en el mismo sitio por sus dos caras. La cota ordinaria se aplica antes del borrado a pruebas reforzadas. Estos usos son compatibles con (18.2) y su medibilidad por tramos.
* **Secciones 32, 33 y 39 a 42.** Para la perturbación $H_i+\delta i$ de la sección 32, centrar a $r-\delta$ deja invariantes los incrementos iniciales centrados. Los argumentos de (21.6), (21.7) y del recuento se repiten con las nuevas unidades. Basta la estacionariedad espacial del dato perturbado. Las cotas de edad en las secciones 27 y 33 usan los destinos extremos de una ventana determinista antes de seleccionar ganadores. La conversión de la sección 39 da factores permitidos en las secciones 19 y 20. En la 42 las copias de BD comparten todas las marcas de la franja. En el suceso de confinamiento, cada camino completo queda disponible en la otra muestra con idéntica recompensa, incluidos todos sus retornos.
* **Secciones 49 y 50.** El registro inferior adicional de la sección 49 controla los tiempos que tienden a cero. Allí se vuelve a construir el acoplamiento de todo el experimento tras demostrar convergencia conjunta de los registros ampliados. La ley del perfil inicial es independiente del entorno de relojes. Para los orígenes libres se aplica el corolario 22.2 en ventanas compactas crecientes. En la sección 50 los recuentos discretos de restricciones usan dos ventanas interiores y (21.3). Para $k\le S^{3/2}$ se tiene $S/\lceil\sqrt k\rceil\gtrsim S^{1/4}$. Para $k>S^{3/2}$ no caben $k$ caminos disjuntos en $O(1+k^{1/4}S^{2/3})$ sitios. La unicidad para pares racionales y Fatou hacen finito el conjunto de cortes para la composición. Se condiciona en las dos franjas temporales exteriores y se enumeran los puntos de corte por consultas racionales. Sus pagos en el intervalo central son independientes del campo central. Esto habilita el paso de unicidad para datos prescritos a unicidad de cualquier subcamino estrictamente interior. La diagonal con extremos móviles ya puede usar óptimos discretos exactos.

## 8. Precisiones de redacción y alcance

1. En `sections/21_branches.tex`, líneas 11 a 27, sustituir «for fixed $\lambda,\kappa>0$» por «for some fixed $\lambda,\kappa>0$». La prueba da existencia. Si se leyera como un cuantificador universal, para una única llegada y $\mathbb E X\ge-C$ Jensen daría $\mathbb E e^{\lambda X}\ge e^{-\lambda C}>e^{-\kappa}$ al tomar $\kappa>\lambda C$. La elección justificada $\kappa=\lambda d/4$ para $\lambda$ pequeño basta para todos los usos.
2. En el mismo archivo, líneas 242 y 243, añadir «For sufficiently large $n$» a la inversión $T=n/U(r,1/\sqrt n)$. La definición implícita sólo vale por encima de un umbral. Con la extensión de la sección 18, $R_T=1$ en todo el tramo inferior y no tiene allí inversa única. Para $n$ grande, $1/\sqrt n$ pertenece al intervalo común de secantes y la ecuación implícita da exactamente el tiempo indicado. La estimación (21.9) sigue siendo válida para $T\ge1$ y $n\ge1$.

No hace falta modificar los argumentos posteriores por estas dos precisiones. El resultado de este bloque es una familia de posibles límites con composición y geodésicas, y anticoncentración y unicidad para las consultas precisadas. El paso que identifica la ley de esa familia es posterior y queda fuera de este dictamen.
