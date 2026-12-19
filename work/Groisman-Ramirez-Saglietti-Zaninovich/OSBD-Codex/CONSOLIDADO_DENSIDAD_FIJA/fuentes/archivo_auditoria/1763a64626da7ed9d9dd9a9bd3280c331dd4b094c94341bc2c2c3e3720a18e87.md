# Dos huecos en el ensamble invertido y sustitución de la estimación de separación

Lectura adversarial de [N381, copia N382](../revisadas/dos_huecos_inversos_v1.md) y [N383](../alternativas/dos_huecos_inversos.md) · 15 de diciembre de 2026 · Santiago

**Dictamen favorable.** Reconstruí la cota $C V^C q^{1.59}+e_V$ para una celda determinista. La identidad de inversión es simultánea en los tres índices. El control de los dos mínimos admite umbrales diferentes y tiempos distintos. La asociación se aplica al evento de los dos aumentos en la representación finita, antes de usar su mayorante en el ensamble invertido. Pude sustituir así la estimación de [N326 §§3–5](separacion_airy.md) en las comparaciones indicadas. La aclaración de la segunda orientación en N383 resuelve la única ambigüedad que encontré en ese paso. En §7 anoto una cota algo más fuerte que sale de los mismos cálculos.

Tomo como premisas la ley de Dyson y el control lineal de [N361 §2](../alternativas/trasladar_hoja.md), la cota de incrementos de [N371 §2](../alternativas/trasladar_paisaje.md) y los resultados externos de convergencia, simetría y Gibbs que preciso abajo. Revisé la parte de [N328 §§5–6](disjuntas.md) sobre aceptación que interesa al peso nuevo, sin usar su estimación de tres geodésicas. Para el encaje con OSBD tomo como premisas las estimaciones anteriores de transferencia de columna y los módulos de los campos en las ventanas especificadas. Su demostración completa y las de las tasas posteriores quedan fuera de esta lectura. No usé otras impugnaciones de esta candidata.

## 1. Primero el sentido de la inversión

Sean $f_1,\dots,f_n$ los movimientos originales de varianza uno desde cero, $W=Wf$ sus líneas ordenadas y $T=\hat r$. A $r$ determinista defino
$$
    f_i^*(t)=f_{n+1-i}(T)-f_{n+1-i}(T-t),\qquad 0\le t\le T .
$$
Los incrementos en tramos disjuntos son incrementos en tramos disjuntos de los movimientos originales. Las $n$ curvas reancladas son movimientos independientes estándar. La definición de [Dauvergne, Ortmann y Virág v7, DOV, (26) y lema 5.2](https://arxiv.org/pdf/1812.00309v7#page=26) omite la constante inicial añadida aquí. El ordenamiento depende sólo de incrementos, por lo que $W^*=Wf^*$ es el de esa fórmula. Se invierte $f$ **antes** de ordenarlo. Invertir directamente las líneas ya ordenadas y atribuirles la ley de las originales sería injustificado.

Para cada $l\le n$ la suma de las primeras $l$ alturas en $T$ es el valor de $l$ caminos con todos los orígenes en cero y todos los destinos en $T$. Esta caracterización figura en [DOV §2.2](https://arxiv.org/pdf/1812.00309v7#page=14) y se recupera por [proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23) y [lema 5.1](https://arxiv.org/pdf/1812.00309v7#page=26). Al invertir los tiempos, los índices y la lista de caminos, el valor es idéntico para $f^*$. Restando las igualdades de sumas consecutivas se obtiene
$$
                         W_l^*(T)=W_l(T)
$$
en la misma realización para todos los $l$. Es también la cuenta de [DOV después de (31)](https://arxiv.org/pdf/1812.00309v7#page=29). Esta igualdad no entra en conflicto con que $W^*$ tenga la misma ley que $W$. En particular los dos campos pueden ser muy dependientes.

Para $0<\bar X<T$, el [lema 5.3 de DOV y su definición (27)](https://arxiv.org/pdf/1812.00309v7#page=27) expresan el premio $L_l=W[(\bar X,n)\to(T,l)]$ como la altura $W_l(T)$ menos el mínimo de la suma de incrementos en índices no decrecientes de $1$ a $l$ entre $T-\bar X$ y $T$. El requisito $l<n$ se cumple para $l=1,2,3$ cuando $n>3$. Para una lista de saltos $t_1\le\cdots\le t_{l-1}$, el valor del camino creciente en índices se escribe
$$
 W_l^*(T)-W_1^*(T-\bar X)
          +\sum_{a<l}\big(W_a^*(t_a)-W_{a+1}^*(t_a)\big).
$$
Los signos positivos de los huecos se ven sumando los incrementos línea por línea. Una línea omitida corresponde a tiempos coincidentes, incluidos los saltos en las puntas. Además $T-\bar X=\widehat{r-X}$. En la notación de N381, con $B_0^*=0$ y $B_j^*$ el mínimo de la suma de los primeros $j$ huecos escalados en tiempos no decrecientes,
$$
 n^{1/6}L_l=n^{1/6}W_1^*(T-\bar X)-B_{l-1}^* .
$$
Al restar también se cancela el centrado común de $Y_l^n$. En particular
$$
 D_1=B_1^*=\min g_1^*,\qquad
 D_2=B_2^*-B_1^*\ge\min g_2^*.
$$
El último paso usa que la contribución del primer hueco a cualquier pareja admisible ya es al menos $B_1^*$. No hay razón para que las dos minimizaciones individuales se realicen en el orden prescrito. La desigualdad en la segunda relación es suficiente. Dos copias con la ley marginal correcta, sin la identidad simultánea, no justificarían este cálculo.

## 2. Condiciones necesarias para ambos aumentos

Después de trasladar $x_i$ a cero, se tiene $X=(x_j-x_i)s^{-2/3}$ y $u'=(u-x_i)s^{-2/3}$. Para $x_i<x_j$ y posiciones fijas se elige $n$ suficientemente grande de modo que $0<\bar X<\widehat{u'}$ en toda la ventana consultada. El premio desde cero a la primera línea es su altura. La proposición 4.1 y el [teorema 1.3 de DOV](https://arxiv.org/pdf/1812.00309v7#page=3) dan convergencia conjunta de las dos primeras observaciones, con la misma hoja para los dos orígenes. El [teorema 2.1](https://arxiv.org/pdf/1812.00309v7#page=15) da por separado la convergencia en compactos de las primeras líneas de $W$ y la del bloque de líneas de $W^*$ en el intervalo que interesa. Para esta última basta extender los movimientos reanclados más allá de $T$ con incrementos independientes. No hace falta convergencia conjunta de campos leídos en sentidos opuestos.

Escribiendo $L_l(r)$ para el premio hasta $\hat r$,
$$
 F_l(r)=n^{1/6}(L_l(r)-W_l(\hat r)+2Xn^{1/6}).
$$
Al prolongar por la última línea se obtiene monotonía. La continuidad se sigue de la optimización en un simplex compacto de tiempos de salto que se puede parametrizar por proporciones del intervalo. Para $l=1,2$, fijar el último salto da
$$
 F_l(r)=\max_{\bar X\le\hat v\le\hat r}
            \big(F_{l+1}(v)-g_l^n(v)\big),
       \qquad g_l^n=A_l^n-A_{l+1}^n .
$$
Si $F_l(r)>F_l(a)$, todo testigo del máximo cumple $a<v\le r$. Por monotonía de $F_{l+1}$,
$$
 0\le Y_l^n(r)-Y_{l+1}^n(r)
       =g_l^n(r)-g_l^n(v)+F_{l+1}(v)-F_{l+1}(r)
       \le \operatorname{osc}_{[a,r]} g_l^n .
$$
La primera desigualdad corresponde a añadir un salto instantáneo. Las consecuencias de los dos aumentos en las ventanas $I=[z,z+q]$ y $J=[z-\delta,z+q]$ pueden, por tanto, probarse en la **misma punta determinista** $r=(z+q)'$. No se elige el tiempo de inversión mirando los aumentos.


## 3. Dos mínimos de huecos en tiempos diferentes

Compruebo la estimación para el ensamble parabólico de Airy
$$
 \mathbb P\{\min_{J'}g_1\le b_1,\ \min_{J'}g_2\le b_2\}
                    \le C(1+|J'|)^2 b_1 b_2 .
$$

### Movimientos libres y paradas

Para dos movimientos independientes de varianza dos con derivas constantes de módulo $\le A$, $A\ge1$, y diferencia inicial $d>0$, la probabilidad de mantener el orden hasta $t$ es a lo sumo $Cd(t^{-1/2}+A)$. En efecto se exige sólo hasta $\min(t,A^{-2})$ y se reescala a la unidad. Con diferencia inicial reescalada $h\le1$ la densidad sin colisión en ausencia de deriva es la diferencia de dos gaussianas de centros $h,-h$ y varianza cuatro en la semirrecta positiva. Por el teorema del valor medio se integra con costo $Ch$ incluso tras multiplicar por $C e^{C|x|}$, que cubre la deriva acotada por cambio de densidad final. Si $h>1$ basta la cota uno.

Para tres movimientos, al fijar el intermedio, las dos pruebas de orden son independientes y sus probabilidades varían en sentidos opuestos al subir el intermedio. Los valores del intermedio en una malla son funciones crecientes de incrementos independientes. Por asociación, primero en mallas y luego por continuidad, se acota la probabilidad conjunta por el producto de las dos probabilidades sin condicionar. Para supervivencia de al menos media unidad se paga $C A^2 d_1d_2$ desde huecos $d_1,d_2$.

En un horizonte acotado superiormente por una constante, supongamos que la primera entrada del hueco uno a $[0,b_1]$ se produce antes o al mismo tiempo que la del dos. Tras la primera entrada en orden, se para al entrar el segundo en $[0,b_2]$, al colisionar o al vencer el plazo de las entradas, lo que ocurra primero. Sea $\tau$ la duración entre paradas y $D_1$ el primer hueco de los movimientos libres en esta cuenta. La esperanza condicional de $\tau$ es a lo sumo la integral del control de supervivencia del primer hueco, o sea $C A b_1$. Por parada acotada para la parte martingala,
$$
       \mathbb E[D_1(\tau)\mid\text{primera parada}]
           \le b_1+2A\,C A b_1 .
$$
Aquí el tiempo local se reinicia en la primera parada. Se incluyen todos los modos de terminar, pues el hueco permanece no negativo hasta esa parada final. En los éxitos con ambas entradas queda al menos media unidad de supervivencia. La propiedad fuerte de Markov da un costo condicional a la segunda parada de $C A^2 b_2 D_1(\tau)$. En total se paga $C A^4 b_1 b_2$, incluyendo entradas simultáneas o en el instante inicial. El orden inverso se trata intercambiando los huecos. Esta cuenta evita suponer que el primer hueco sigue siendo pequeño cuando entra el segundo. Para una sola entrada bastan $C A b_i$.

### Ventanas de Gibbs y normalización con peso

Asignar cada entrada a un intervalo unitario de extremos enteros cuesta a lo sumo $C(1+|J'|)^2$ elecciones. Se amplían a ventanas de tres unidades, fusionándolas cuando sus ampliaciones de N328 §6 se tocan. Para dos ventanas sólo puede hacer falta una fusión. Las longitudes finales $t$ están entre tres y $3(2K+1)$, con $K$ la constante absoluta de aquella construcción. Las entradas quedan a una unidad o más de la frontera. Los intervalos se eligen por una unión determinista, sin condicionar en dónde se realizan los mínimos.

Por [Corwin y Hammond v2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12) las líneas parabólicas divididas por $\sqrt2$ satisfacen Gibbs con varianza uno. Aquí los puentes tienen varianza dos. En una ventana $I'$ se quita la barrera de la cuarta curva en el numerador, manteniendo el orden de las tres primeras y el denominador completo $Z_{I'}$. Al restar la cuerda común de la primera línea, las pendientes están acotadas por
$$
 A_{I'}=1+\sum_{x\in\partial I'}(\mathcal A_1(x)-\mathcal A_3(x)).
$$
Los puentes hasta media unidad antes del final tienen densidad respecto de movimientos con esas derivas a lo sumo $(2t)^{3/2}$, pues se pide el extremo total en su media. Las búsquedas terminan al menos otra media unidad antes de ese corte. El costo de los numeradores queda acotado por $C b_1 b_2\prod_{I'}A_{I'}^4$, incluyendo el caso de dos ventanas separadas.

Revisé el promedio del peso $A_{I'}^4/Z_{I'}$. En coordenadas locales de N328, sea $I'=[0,t]$, $S=Kt$, $J''=[-S,S]$, $f$ la cuarta línea, $x,y$ los vectores de extremos en $J''$. Si la ventana original comienza en $a$, se suma $2ar+a^2$ a todas las curvas en la abscisa local $r$ para eliminar el efecto de la posición de la ventana. Escribo $\nu$ para los tres puentes libres, $N_0$ para el orden entre sí y sobre $f$ en $[-S,0]\cup[t,S]$, $N$ para el orden completo y $\mu=\nu(\cdot\mid N_0)$. La densidad relativa en los tramos exteriores al condicionar además en $N$ es $Z_{I'}/\mu(N)$. Por tanto
$$
 \mathbb E[A_{I'}^4/Z_{I'}\mid\mathcal F_{J''}]
                  =\mu(A_{I'}^4)/\mu(N).
$$
Los extremos de $I'$ pertenecen a los tramos exteriores, por lo que la cancelación es exacta.

Para el numerador, en cada extremo de $I'$ basta acotar la cuarta potencia del exceso de la curva superior sobre $f$. Éste es creciente en la primera curva. El [lema 2.7 de Corwin y Hammond](https://arxiv.org/pdf/1108.2291v2#page=7) admite la restricción de orden en un subconjunto medible, como requiere $N_0$. Subo ambos extremos de la línea $i$ en $M+(4-i)\sqrt S$, con
$$
 M=\sqrt S+\operatorname{osc}_{J''} f+\max_{i\le3}|x_i-y_i|.
$$
Los nuevos puentes dominan a los originales bajo la restricción $N_0$. Con sus extremos elevados, la aceptación de $N_0$ es al menos una constante absoluta, tomando desviaciones de las tres cuerdas menores que $\sqrt S/3$. Por los momentos libres, la cota buscada es $C(1+M+y_1-f(S))^4$. El término $y_1-f(S)$ tiene momentos uniformes por estacionariedad de las líneas compensadas y las colas de un punto de [Dauvergne y Virág v4, *Bulk properties*, teorema 3.1, (5)–(6)](https://arxiv.org/pdf/1812.00311v4#page=11), pasando al límite a nivel fijo. Basta aquí el rango de umbrales menores que $5n^{2/3}$ antes del límite.

Para el denominador, el argumento de empuje de N328 §6.1 usa los extremos interiores elevados por $(4-i)D$, con $D=\sqrt t+\operatorname{osc}_{I'} f$. Las seis cotas superiores en los cortes interiores tienen masa al menos constante bajo $\mu$ por el mismo aumento de extremos exteriores. El corrimiento preserva $N_0$ y el cociente de densidades en esos cortes se minora por $\exp(-C(D^2+DM)/S)$, pues $S-t\ge S/2$. Bajo $\mu$ el puente intermedio es libre dadas las puntas. Los márgenes ganados de al menos $\sqrt t$ dan aceptación con probabilidad al menos constante. De aquí se obtiene la cota inferior de $\mu(N)$.

Usando los incrementos de N371 y encadenamiento diádico en las cuatro líneas compensadas,
$$
 D\le C(t^2+\sqrt t\,U),\quad M\le C(S^2+\sqrt S\,U),
 \qquad \mathbb P(U>a)\le C e^{-c a^2}.
$$
Entonces $C(D^2+DM)/S\le C_K t^3+C'K^{-1/2}U^2$. Se fija $K$ antes de fusionar, de modo que $3C'K^{-1/2}<c$. Queda $\|1/\mu(N)\|_3\le C_K'$ en las longitudes finales acotadas. Puesto que $\mu(A_{I'}^4)$ tiene sexta norma acotada, Hölder da segunda norma acotada de la esperanza condicional del peso. Para dos ampliaciones disjuntas se condiciona en el exterior de la unión, se factoriza por Gibbs y se aplica Cauchy–Schwarz a las medias condicionadas. Esto prueba el control del producto y, por suma de las elecciones iniciales, el de los dos mínimos. Sólo se exige control del promedio condicional del inverso, sin imponer segundo momento al inverso mismo.


## 4. Portmanteau y uniformidad de las oscilaciones

Es útil separar los tres usos de convergencia. Primero, la variación estricta y el contacto estricto a nivel $2c_0\alpha$ definen un abierto en las dos curvas del pasado y la columna futura. Contiene $E\cap C_z$ porque $c_0\alpha>0$. Se toma $G$ independiente y con su ley límite desde el comienzo. Portmanteau da
$$
 \mathbb P(E\cap C_z)\le\liminf_n \mathbb P(E_n\cap C_z^n).
$$
Esta elección deja margen para la desigualdad débil en $C_z$ y evita suponer que el incremento de un perfil carece de átomo en cero.

Segundo, para los fallos de oscilación de las líneas finitas se usa el cerrado donde la oscilación es al menos el umbral. En el límite, el error compensado en un incremento de longitud física $h$ tiene parámetro de varianza $2h$, por $s^{2/3}(h s^{-2/3})=h$. En las aristas de la malla diádica de nivel $j$ se usan umbrales $C\sqrt{h2^{-j}}(V+\sqrt j)$. Sumando fallos sobre las $2^j$ aristas y luego umbrales a lo largo de los ancestros se obtiene oscilación a lo sumo $CV\sqrt h$ salvo probabilidad $Ce^{-cV^2}$. La parábola física $-(u-x_i)^2/s$ tiene pendiente $O(V^2)$ en la zona de prueba. Por eso, para $h\le1$, se puede usar $C V^2\sqrt h$ con holgura. Para $h=q$ es menor que $\alpha=q^{0.49}$ aumentando $B_0$, pues $q^{-0.01}\ge V^{0.01 B_0}$. Para $h=q+\delta\le2\delta$ basta $C V^2\sqrt\delta$. El mismo razonamiento sirve para las puntas de $G$.

En tercer lugar, en $E_n\cap B_n$, retiradas las malas oscilaciones, las relaciones de §§1–2 fuerzan a los dos mínimos de huecos en el ensamble invertido a ser a lo sumo
$$
 2\alpha s^{-1/3},\qquad C V^2\sqrt\delta\,s^{-1/3}
$$
respectivamente. Son dos condiciones cerradas sobre el mismo intervalo determinista $[r-X,r]$ de longitud $X\le2 V^{5/3}$. Se aplica Portmanteau a su intersección y §3, obteniendo
$$
       \limsup_n\mathbb P(E_n\cap B_n)
               \le C V^C \alpha\sqrt\delta+e_V .
$$
Aquí las oscilaciones ya se reemplazaron por umbrales deterministas. La independencia entre ambas lecturas de las curvas sería falsa y no interviene. Tampoco aparece $X^{-1}$, lo que cubre separaciones de orígenes arbitrariamente pequeñas. Para orígenes repetidos el evento de variación es vacío.

## 5. Si no aumenta el segundo máximo corrido

En $B_n^c$, $\widetilde F_2$ es constante en $[z-\delta,z+q]$. Para que aumente el primer máximo, el máximo de $A_2-A_1$ en $I$ debe superar todos sus valores de $[z-\delta,z]$. Con las buenas oscilaciones de $A_1,A_2$ en $I$, escribiendo $D_u f=f(u)-f(z)$, quedan las condiciones
$$
 D_u A_2\le D_u A_1+2\alpha\quad(z-\delta\le u\le z),
 \qquad
 D_u A_1\le-D_u G+2c_0\alpha\quad(z-\delta\le u\le z+R_*).
$$
Estas dos condiciones débiles son cerradas y sólo exigen las dos primeras curvas de la primera losa y la columna independiente. Al tomar límite superior se conserva el mayorante en las curvas de Airy, sin necesidad de identificar el límite del evento de constancia.

Por la [simetría de DOV, lema 10.2, parte 3](https://arxiv.org/pdf/1812.00309v7#page=54), la columna futura se obtiene de una primera curva independiente, cambiando la orientación de la coordenada y la escala. En cada ensamble se condiciona en el exterior de las tres primeras líneas sobre una ventana natural de longitud cuatro. En unidades físicas los largos son $4s^{2/3}$ y $4w^{2/3}$ y los tramos de prueba caben holgadamente en la mitad central. La pendiente física de cada cuerda es de tamaño $\le C V^4$ salvo $e_V$ por el control de incrementos, la parábola y $s,w\ge V^{-1}$. Este recorte sólo mira puntas originales. Se pagan los fallos antes de dividir por las aceptaciones. Los inversos de las dos aceptaciones tienen media acotada por la cuenta de §3 y son independientes entre ensambles.

En el numerador se quitan las restricciones de orden y barrera. Para un puente de longitud $T'$ la densidad de los incrementos en un subintervalo de longitud $h'\le T'/2$ frente a los de un movimiento con deriva de la cuerda se acota por $\sqrt{T'/(T'-h')}\le\sqrt2$. La densidad surge de pedir el incremento total en su media, dejando el complemento de longitud $T'-h'$ para completar la suma. Se compara el subintervalo entero que incluye ambas ramas a la vez. Las ramas pasan a ser independientes en el mayorante libre, aunque no lo eran bajo el puente.

En la izquierda se exige el orden de los incrementos de $A_2,A_1,-G$ con separaciones iniciales $2\alpha,2c_0\alpha$, y a la derecha el de $A_1,-G$ con separación $2c_0\alpha$. Al recorrer hacia atrás cambia el signo de la deriva correspondiente, con la misma cota de módulo. Tras reescalar cada rama a tiempo uno, $V^4\sqrt{R_*}\le1$ y $\delta<R_*$. Se agrandan los huecos a un mismo múltiplo de $\alpha$ antes del cambio de unidades. Así las condiciones débiles implican orden estricto con las separaciones agrandadas.

El argumento de [72, apartado de separación](../prueba/72_unicidad.md) da para $m=2,3$ un costo $C h^{m(m-1)/2}$ con separación común reescalada $h$. Para verlo, la reflexión después de la primera colisión deja la densidad dada por el determinante de gaussianas desde $(j-1)h$ al vector final ordenado. El factor variable que queda después de extraer las gaussianas es el Vandermonde de $\exp(h y_i/2)$. Para $h\le1$ cada diferencia da un factor $h$ con un mayorante polinómico por una exponencial lineal en los $|y_i|$. El cambio a deriva acotada aporta otra exponencial lineal, todavía integrable. Para $h>1$ basta la cota uno. Tras reintegrar se llega a
$$
 \limsup_n\mathbb P(E_n\cap B_n^c\cap C_z^n)
       \le C(\alpha/\sqrt\delta)^3(\alpha/\sqrt{R_*})+e_V
       \le C V^C q^{1.60}+e_V .
$$

## 6. Si también aumenta el segundo máximo corrido

La primera losa sigue siendo finita en esta etapa. En el intervalo original de movimientos desde $\bar X>0$ hasta $\widehat{(z+R_*)'}$, la densidad de Dyson frente a movimientos libres lleva el producto de Vandermondes en los extremos y el indicador de orden. La fórmula de N361 concuerda con [O'Connell y Yor, teorema 7 y (34)–(37)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9), al invertir la numeración de la cámara. Fijando las curvas inferiores y la superior fuera de $(z-R_*,z)\cup(z+q,z+R_*)$, los Vandermondes quedan fijos y resultan puentes sobre la segunda línea. La sustracción de la recta de centrado preserva los puentes. La varianza por unidad física es dos, pues el paso a $\hat r$ introduce $2n^{-1/3}$, las alturas al cuadrado aportan $n^{1/3}$ y los factores de $s$ se cancelan. En el otro ensamble se usa Gibbs. Las cuatro ramas son condicionalmente independientes, cada una con su restricción inferior.

En los datos fijados se conoce $B_n$, porque el premio hasta la segunda línea sólo usa índices al menos dos. El evento $E_n$ compara el máximo de $Y_2^n-A_1^n$ sobre $I$ con el máximo previo hasta $z$. El primero es fijo, el segundo sólo puede bajar si sube la primera curva libre. El contacto $C_z^n$ es decreciente en los valores libres de ambas primeras curvas, con los dos centros fijos. En particular, el evento que se usa como creciente es $E_n\cap B_n$, sin sustituirlo en este punto por un evento sobre huecos invertidos.

La [proposición 1 de Fortuin, Kasteleyn y Ginibre](https://math.bme.hu/~balint/oktatas/perkolacio/percolation_papers/fortuin_kasteleyn_ginibre.pdf#page=3) permite la asociación en una malla finita de tiempos y alturas. Los núcleos gaussianos consecutivos satisfacen la desigualdad de retículo por la derivada mixta positiva de su logaritmo. Las cotas inferiores por nodo recortan a un subretículo. Al pasar de la malla de alturas por sumas de Riemann y luego por mallas densas de tiempos, se impone un margen positivo fijo sobre la barrera continua y después se lo hace bajar a cero. Los extremos son admisibles y el soporte de los puentes asegura probabilidad positiva para márgenes pequeños. Las pruebas estrictas de máximo consideradas se aproximan por funciones monótonas continuas acotadas de la diferencia de máximos o de la distancia al techo. La misma asociación bajo los puentes libres implica que imponer una barrera inferior sólo disminuye la probabilidad de la prueba decreciente. Resulta
$$
 \mathbb P(E_n\cap B_n\cap C_z^n\mid\mathcal F)
 \le \mathbb P(E_n\cap B_n\mid\mathcal F)
                 \mathbb P_{\rm libre}(C_z^n\mid\mathcal F).
$$


El control de las puntas está en $\mathcal F$ y su fallo cuesta $e_V$ en límite superior bajo la ley de partida. La suma libre en cada tramo es un puente de varianza cuatro, con distancias al techo en los extremos a lo sumo $CV^C\alpha$ en la punta interior y $CV^C\sqrt{R_*}$ en la exterior, siempre que sean no negativas. Si alguna es negativa la probabilidad es cero. Para distancias $a,b\ge0$ la probabilidad de respetar el techo en longitud $l$ es $1-e^{-ab/(2l)}\le ab/(2l)$ por reflexión. Ambas longitudes son al menos $R_*/2$. El producto está acotado por $CV^C\alpha^2$ absorbiendo $R_*^{-1}=V^{30}$. No se necesita que el contacto ya se cumpla en la parte fijada, pues descartar esa prueba da un mayorante.

Se integra primero la estimación condicional y sólo después se usa §4. Así
$$
 \limsup_n\mathbb P(E_n\cap B_n\cap C_z^n)
       \le C V^C\alpha^2(\alpha\sqrt\delta)+e_V
       = C V^C q^{1.59}+e_V .
$$
La suma de las dos ramas controla el límite inferior del abierto de §4. No se ha condicionado la estimación de los huecos en las puntas originales, en el contacto ni en la forma de las curvas.

## 7. Márgenes y orientaciones

El exponente de la primera rama es $4(0.49)-3(0.24)/2=1.60$ y el de la segunda es $3(0.49)+0.24/2=1.59$. Hay un pequeño margen adicional. En §4, si para el primer hueco invertido se conserva el control $CV^2\sqrt q$ en vez de relajarlo a $\alpha$, se obtiene
$$
 \limsup_n\mathbb P(E_n\cap B_n)\le C V^C\sqrt{q\delta}+e_V .
$$
El resto de §6 es idéntico y deja $2(0.49)+1/2+0.24/2=1.60$. Para §5 sigue bastando la relajación original. Por lo tanto se puede alcanzar $C V^C q^{1.60}+e_V$ si se desea, sin cambiar el umbral de contacto. Esta mejora no hace falta para los usos de N383.

La uniformidad es exterior sobre los parámetros deterministas. Se fija primero el punto de prueba, los orígenes, las duraciones y $V,q$. El tamaño $n$ que permite usar el intervalo positivo puede depender de esa elección. Las constantes finales sólo usan $s^{-1},w^{-1}\le V$, los tamaños de las posiciones y los márgenes entre las escalas. Por ejemplo $B_0$ suficientemente grande con $0.24B_0>30$ holgadamente y $0.01B_0>2$ holgadamente basta para los dos usos de pequeñez anteriores. Ninguna constante polinómica debe crecer al disminuir $q$. En el enunciado general $e_V$ no se puede sumar libremente sobre $q^{-1}$ celdas cuando $q$ es exponencialmente pequeño. En las tasas se eligen potencias fijas, como detallo abajo.

La [proposición 14.1 de Dauvergne y Virág v4](https://arxiv.org/pdf/2104.08210v4#page=108) da la reflexión espacial como igualdad en ley del campo. Para el segundo sentido de variación, el origen del perfil cuyo contacto se estudia es el mayor. Al reflejar la celda $[z-q,z]$ se obtiene $[-z,-z+q]$ y el centro original $z$ se vuelve la punta izquierda requerida $-z$. Si se partía en cambio de $[z,z+q]$ con contacto en $z$, la punta izquierda reflejada sería $-z-q$ y el centro quedaría en la derecha. Ésta era la ambigüedad de la última frase de N381. Verifiqué la modificación en N383. Tras cambiar el centro a $z+q$, el aumento del umbral es a lo sumo $2\alpha$ salvo $e_V$ por las oscilaciones. Con $V'=2V$ se tiene $|z+q|\le V'$, $q+(V')^{-30}\le R_*$ y las duraciones continúan siendo admisibles. Elegir el exponente inicial al menos el doble del requerido para el lema garantiza $q\le (2V)^{-B_0}$ para $V\ge2$. El otro requisito logarítmico se preserva. En las aplicaciones ya se elige la punta correcta antes de reflejar.

## 8. Sustitución en las tasas

La estimación de N383 es para dos perfiles y una columna de referencia independiente. No exige controlar tres geodésicas disjuntas. Siguen siendo necesarios los argumentos de aceptación de puentes de N328 §6, que se verificaron por separado arriba. La asociación unidimensional de N326 §5 se puede insertar directamente como en §6 de esta lectura. El cálculo de separación tampoco utiliza la representación bilateral de la hoja. Esta última sí interviene después en la exploración de [N340](potencia_matriz.md) y [N348 §4](../alternativas/potencia_campo.md).

* En [N326 §6.3](separacion_airy.md) la comparación de dos entradas con una perturbación conserva el indicador de variación que depende del pasado. El incremento positivo en la referencia fuerza el contacto en un punto a distancia a lo sumo $4q$ de $z$, y las oscilaciones de §2 de esa nota permiten usar $c_0=4$. Con $\ell=\lceil v^B\rceil^{-2/3}$ y $q=\ell^{0.99}$ basta fijar $0.66B>610B_0$ y aumentar $B$ para los otros márgenes. La unión sobre $O(L/q)$ celdas y hasta $v^2$ pares da $Cv^C q^{0.59}+\mathfrak e$, suficiente para la potencia $0.55$ utilizada. Los errores rápidos se suman con $B$ ya fijo.

* En [N340 §4.2](potencia_matriz.md) y [N348 §2](../alternativas/potencia_campo.md) corresponde usar $Q=(C_0+2)r_0$ en lugar del $q$ de N383. Aquí $r_0=\ell^{0.974}$, $\beta=\ell^{0.485}$, $v=\ell^{-\epsilon}$, $V=v^{610}$ y $L=v^{600}$. Se fija $C_0$ y luego se elige $\epsilon>0$ suficientemente pequeño, con $610 B_0\epsilon<0.974$. Se obtiene $Q\le V^{-B_0}$, $\log(1/Q)\le V$, $4Q^{0.24}<V^{-30}$ y las posiciones usadas caben en $[-V,V]$ para $v$ grande. Las duraciones son al menos $v^{-200}$. El contacto a distancia $10\beta$ del máximo obliga al de la punta con tolerancia $11\beta$ por los módulos en longitud $Q$ y la pequeñez de $\epsilon$.

* Si varía $H_k-H_1$, al menos una de las dos diferencias $H_k-H_i,H_i-H_1$ varía. Ambas son no decrecientes por cruce. Se conserva el evento de variación al transferir la columna en la punta izquierda en el primer caso y en la derecha en el segundo. [N340 §4.1](potencia_matriz.md) usa la estimación de [N321](mejora_semilla.md) para una semilla, con error de umbral $C\ell^2$. En la alternativa de [N350 §1](revisar_potencia_campo.md), el caso de un solo origen tiene variación vacía y se obtiene primero. La lista de la columna reflejada conserva el precio, usando la [identidad de vecinos de 60](../prueba/60_compacidad.md). El test de rampa en la malla cuesta $2C\ell^{-3}/U$ y deja un error de umbral $7\ell^3$. Basta tomar $U=\ell^{-D}$ con $D>\max(N+4,9,735\epsilon+1)$ y $A_*>200\epsilon+a_1 D+1$ en la notación de esa nota. En las dos rutas la barrera se fija desde el pasado y se vuelve a la ley conjunta después de sustituir la columna futura. Los umbrales son $O(Q^{0.49})$ porque $0.974\cdot0.49=0.47726<0.485$. Se refleja la pareja de losas de referencia en el segundo caso.

* Hay $O(1+L/r_0)$ intervalos de la malla, dos orientaciones y a lo sumo $v$ etiquetas. Antes de explorar listas, el costo de N383 es entonces $C v^C r_0^{0.59}+e$, que implica el requerido $C v^C r_0^{0.55}+e$. Con $\epsilon$ fijo, la unión cuesta a lo sumo $C\ell^{-0.974-601\epsilon}$ términos y $V^{-m}=\ell^{610\epsilon m}$ permite absorberla al aumentar $m$. Esto conserva el orden de elección de los parámetros de las tasas. Para una sola etiqueta o todos los orígenes iguales el evento de variación ya es vacío.

La aplicación a OSBD usa relojes ordinarios, precio determinista en compactos interiores y fase común determinista, con uniformidad exterior. No se remuestrean los premios de Poisson como puentes de Airy. La cota de celda se emplea tras realizar una de las transferencias en la referencia independiente.

## 9. Versiones consultadas

La comparación de N381 con N383 sólo modifica el párrafo de orientaciones. La copia N382 conserva el contenido y la fecha de N381. Las fechas siguientes corresponden a Santiago. Para las dependencias se revisaron las partes indicadas en el texto.

| Versión | Archivo | Modificación local | SHA-256 |
|---|---|---|---|
| N381 / N382 | [dos_huecos_inversos_v1.md](../revisadas/dos_huecos_inversos_v1.md) | 2026-12-15 06:23:22 | `d26c28b7ca2f64cf2a01fdb7c154cc7a256dbd664a194827e1f95dc2480180a6` |
| N383 | [dos_huecos_inversos.md](../alternativas/dos_huecos_inversos.md) | 2026-12-15 06:25:42 | `3b3bd1ac73458a37f4db851d8bcf7518a90dacd01e9bdbcf08b4562a0afee13c` |
| N361 | [trasladar_hoja.md](../alternativas/trasladar_hoja.md) | 2026-12-15 05:45:26 | `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4` |
| N371 | [trasladar_paisaje.md](../alternativas/trasladar_paisaje.md) | 2026-12-15 05:56:51 | `66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c` |
| N328 | [disjuntas.md](disjuntas.md) | 2026-12-15 04:43:38 | `fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4` |
| N326 | [separacion_airy.md](separacion_airy.md) | 2026-12-15 04:35:44 | `1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a` |
| N340 | [potencia_matriz.md](potencia_matriz.md) | 2026-12-15 04:56:19 | `8a0facb39248921963f579d4d2cd68e24860e6ec1a0db993cc3f3fa1bca83f34` |
| N348 | [potencia_campo.md](../alternativas/potencia_campo.md) | 2026-12-15 05:13:37 | `e86719265f23ff2d8981572cef39c4f359c8e6d21dfc31bc196cc63f3a847ebc` |
| N350 | [revisar_potencia_campo.md](revisar_potencia_campo.md) | 2026-12-15 05:27:21 | `c8e53f5e4572e34e541a044ba0b60674f3c1a60ee6f2dd972722d864ab888b42` |
| N321 | [mejora_semilla.md](mejora_semilla.md) | 2026-12-15 04:16:32 | `6ae2dc10ccfe8cfbfe4b1d1f47ae978d0a31e129537aa3c977c3fa59de48f184` |
| N293 | [finito_barreras.md](../alternativas/finito_barreras.md) | 2026-12-15 03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| 60 | [60_compacidad.md](../prueba/60_compacidad.md) | 2026-12-14 18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| 72 | [72_unicidad.md](../prueba/72_unicidad.md) | 2026-12-15 04:49:48 | `2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4` |
