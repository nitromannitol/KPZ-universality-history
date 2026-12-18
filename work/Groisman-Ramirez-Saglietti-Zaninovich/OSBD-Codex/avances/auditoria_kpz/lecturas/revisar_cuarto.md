# Prueba adversarial de la cota de cuarto orden

Lectura independiente del 15 de diciembre de 2026 en Santiago de [N402](../alternativas/contacto_cuarto.md). El dictamen se refiere a la revisión de esa versión, con las fuentes y huellas al final.

## 1. Dictamen y límites

**No encontré una objeción sustantiva a (Cuarto orden).** Reconstruí la desigualdad para parámetros deterministas y obtuve, con las mismas letras de N402,
$$
 \mathbb P(E\cap C_\theta)\le C K^{30}\sqrt q\,(\theta+\sqrt q)^3.
 \tag{1}
$$
El exponente 30 es una elección holgada para poder verificar la uniformidad. No estudié su optimalidad. La prueba de N402 sólo requiere que sea finito y absoluto. Doy la cuenta en §6 y una aplicación adicional a [N395](../alternativas/identificar_espigas.md) en §7.

Tres distinciones afectan directamente el resultado.

* La probabilidad en (1) es la del paisaje de referencia con dos losas de interiores disjuntos. La cota es uniforme en el sentido de la fórmula. No se toma un supremo aleatorio sobre las posiciones ni se eligen las celdas en función del futuro sin pagar una unión.
* En el caso de huecos pequeños importa retirar la barrera de la cuarta curva **en una ventana grande** y usar la densidad del valor central **antes** de pasar del puente a incrementos de movimientos. Si se fijaran de antemano los valores de las dos curvas en el centro se perdería el factor $\sqrt\delta$ de densidad.
* En el caso de huecos grandes, «el resto de la losa» se entiende como las líneas de Dyson restantes y los exteriores de las líneas que se van a remuestrear. Para el movimiento auxiliar se fijan sólo los incrementos exteriores en cada rama. Dar los movimientos originales anteriores a la transformación en líneas, el ensamble inverso, las funciones $U_l$ interiores o los valores del movimiento auxiliar en las puntas interiores podría invalidar el remuestreo. Sugiero precisar esa lista de datos en §6.2 de N402 para que la desintegración quede inequívoca. La demostración escrita ya permite trabajar con la lista reducida.

## 2. Entradas de Airy y posible degeneración del segundo origen

### 2.1. Dos usos de la misma representación finita

Fijé $X=(x_j-x_i)s^{-2/3}$, $a=2Xn^{-1/3}$ y $t(u)=1+2(u-x_i)s^{-2/3}n^{-1/3}$. Si $X>0$, para cada juego de parámetros se tiene eventualmente $0<a<t(z-2L)$, donde $L=s^{2/3}$. En [N383 §3](../alternativas/dos_huecos_inversos.md), para $n>3$, las dos salidas desde $0,a$ hasta la primera fila del ensamble ordenado $W$ dan la pareja límite correcta. Verifiqué cuatro hechos.

1. [Dauvergne, Ortmann y Virág v7, en adelante DOV, teorema 1.3](https://arxiv.org/pdf/1812.00309v7#page=3), [proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23) y [lema 5.1](https://arxiv.org/pdf/1812.00309v7#page=26) permiten hacer ambos pasos en el mismo $W$. Desde cero se obtiene $W_1$. El centrado lleva $2(y-x)n^{1/6}$ en las coordenadas unitarias. Tras reescalar en tiempo $s$ se obtiene la convergencia de $(A_1,A_1+U_1)$ en la ventana. Separadamente, [DOV 2.1](https://arxiv.org/pdf/1812.00309v7#page=15) da la de las primeras tres curvas parabólicas. Al pasar a esta última ley en N402 §5 ya se han retirado $U_1,U_2$ de las pruebas. No hace falta identificar una ley límite conjunta de todos los objetos.
2. En la ventana positiva $[a,t(z+2L)]$ la densidad del ensamble ordenado respecto de los movimientos libres es la de [N361 §2](../alternativas/trasladar_hoja.md). Con el orden de líneas invertido, la entrada lleva $\Delta^2$ y la evolución aporta supervivencia y el cociente de Vandermonde final a inicial, por [O'Connell y Yor, teorema 7 y (34)–(37)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9). En sus [(4)–(8)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=3) el mínimo queda primero, mientras que en [DOV (17)](https://arxiv.org/pdf/1812.00309v7#page=22) queda segundo. Aplicando las operaciones consecutivas de DOV de arriba abajo se lleva al fondo el mínimo iterado de la primera coordenada de O'Connell y Yor y quedan arriba las entradas de la recursión restante. La inversión del orden de las salidas es por tanto la correcta. Al fijar los extremos exteriores desaparecen los dos factores de Vandermonde. Cualquier subintervalo en que se liberan las líneas superiores tiene ley de puentes ordenados sobre la siguiente. En unidades físicas la varianza es $s^{2/3} n^{1/3}\,2s^{-2/3}n^{-1/3}=2$ y el centrado afín sólo modifica las puntas.
3. El último salto a la línea $l$ da el máximo corrido de $U_{l+1}-g_l$, con $g_l=A_l-A_{l+1}$. Para $l=1,2$, el exceso $D_l=g_l+U_l-U_{l+1}$ es no negativo por el salto instantáneo. Si $U_l(e)>U_l(d)$ hay un punto $v\in(d,e]$ del último salto y
$$
 D_l(e)=g_l(e)-g_l(v)+U_{l+1}(v)-U_{l+1}(e)
            \le\operatorname{osc}_{[d,e]}g_l.
$$
La prolongación en la fila terminal prueba la monotonía de $U_{l+1}$ aun para $l=2$. Toda $U_l$ hasta una punta sólo necesita las filas desde $l$ hacia abajo hasta esa punta.
4. Para un único destino determinista $u$, leyendo hacia atrás desde $t(u)$, [DOV (26), lemas 5.2–5.3 y (27)](https://arxiv.org/pdf/1812.00309v7#page=26) dan un único ensamble inverso para ambos excesos. La igualdad de las sumas de las primeras $l$ alturas en $t(u)$ se sigue por inversión de familias de $l$ caminos con extremos repetidos, como en [DOV tras (31)](https://arxiv.org/pdf/1812.00309v7#page=29). Se resta la identidad de $l-1$ para cancelar la altura de la línea $l$. En el paso inverso con índices crecientes cada cambio $a\to a+1$ añade al valor que se minimiza el hueco **positivo** entre esas líneas. Así, con $J=[(u-x_i)s^{-2/3}-X,(u-x_i)s^{-2/3}]$ y $g^*_l$ en unidades de duración uno, se resta el mínimo de la suma de los primeros $l-1$ huecos al mínimo de la suma de los primeros $l$, con argumentos ordenados en $J$. Este último mínimo es al menos el primero más $\min_J g_l^*$. De aquí $D_l(u)\ge s^{1/3}\min_J g_l^*$ simultáneamente para $l=1,2$. El ensamble inverso reanclado tiene la ley usual hasta $t(u)$ por inversión de incrementos e índices. Puede prolongarse para aplicar DOV 2.1.

Al pasar a los cerrados de mínimos pequeños, la estimación unitaria de [N383 §2](../alternativas/dos_huecos_inversos.md) da
$$
 \begin{aligned}
 \limsup_n\mathbb P(D_1(u)\le a_1)&\le C(1+X)s^{-1/3}a_1\le C B^2 a_1,\\
 \limsup_n\mathbb P(D_1(u)\le a_1,D_2(u)\le a_2)
    &\le C(1+X)^2 s^{-2/3}a_1a_2\le C B^4 a_1a_2 .
 \end{aligned}
 \tag{2}
$$
Aquí $X\le B^{5/3}$. Verifiqué el producto de la segunda línea en §2.2. No se usa independencia entre el ensamble directo y el inverso. Tampoco se condiciona en que las oscilaciones directas cumplan sus cortes al aplicar (2).

Probé el régimen $x_j-x_i=e^{-1/q^2}$ con $q\downarrow0$. En él las constantes de una comparación de densidades que costara una potencia de $1/a$ arruinarían el argumento. El remuestreo sólo usa la cancelación exacta de las densidades de extremos. En (2) aparece $1+X$, sin un divisor $X$. Para cada $q,s,w,r$ y las posiciones fijas se toma $n\to\infty$ antes de usar la cota uniforme resultante. No se deduce uniformidad de un error de aproximación por líneas finitas con todos los parámetros variando a la vez. En la coincidencia exacta de orígenes el incremento exigido es cero.

### 2.2. Por qué hay un producto de dos umbrales

Volví a comprobar los pesos de la prueba de [N328 §§5–6](../lecturas/disjuntas.md) y su uso por N383. Para tres movimientos libres de varianza dos y derivas de módulo $\le A$, $A\ge1$, dados los valores iniciales ordenados, sobrevivir en orden al menos media unidad cuesta a lo sumo $C A^2 d_1 d_2$ con huecos iniciales $d_1,d_2$. En efecto, al fijar el movimiento intermedio, la compatibilidad con el de arriba es decreciente y la compatibilidad con el de abajo creciente en aquél. Las dos restricciones son condicionalmente independientes y la asociación del movimiento intermedio permite multiplicar las cotas de las parejas.

Si el primer hueco alcanza $a_1$ antes o a la vez que el segundo alcanza $a_2$, se para en la primera entrada y se exige que aún haya orden. Desde allí se para en la primera entrada del segundo, la primera colisión o el final del plazo de búsqueda. Es una parada acotada. Hasta ella el primer hueco es no negativo. Con horizonte acotado y antes de pedir el éxito de la segunda entrada, el tiempo medio que falta hasta esa parada es $\le C A a_1$, integrando la cota $C a_1(t^{-1/2}+A)$ de supervivencia de la primera pareja. Por muestreo opcional de la diferencia centrada, el valor medio del primer hueco al parar es $\le a_1+2A\cdot C A a_1$. Al pedir ambas entradas y conservar media unidad posterior, se usa la cota del producto con el segundo hueco $\le a_2$. El precio es $\le C A^4 a_1a_2$. Esto contempla los umbrales muy desiguales y las entradas simultáneas. Se invierte el orden de las pruebas y para una sola se omite la segunda parada.

Para transferir esta cuenta se puede elegir, antes de mirar las líneas, un intervalo unitario por cada entrada. Se agrega una unidad de margen en cada extremo y se fusionan, si se tocan sus ampliaciones de N328, en una sola ventana de longitud acotada por una constante absoluta. Hay $O((1+X)^2)$ pares, o $O(1+X)$ elecciones en la versión simple. Con los extremos dados se usan las derivas de las cuerdas y se descuenta la deriva de la primera, común a las tres. El máximo de los módulos restantes queda bajo
$$
 A_I=1+\sum_{x\in\partial I}(\mathcal A_1(x)-\mathcal A_3(x)).
$$
Hasta media unidad antes del final, el cociente de leyes de puentes frente a movimientos con esas derivas es acotado por una constante absoluta, porque la ventana tiene longitud acotada. En ventanas separadas se requiere una entrada y la supervivencia posterior en cada una.

El peso a integrar por ventana es $A_I^4/Z_I$, donde $Z_I$ normaliza los tres puentes en orden sobre la cuarta línea. Para ver por qué la media del producto es finita, en la ampliación $J'$ de N328 sean $\mu$ la ley de puentes con el orden sobre la cuarta sólo en $J'\setminus\operatorname{int} I$ y $N$ la restricción completa. La ley verdadera es $\mu(\cdot\mid N)$. Si $W$ usa sólo las puntas de $I$, se tiene
$$
 \mathbb E[W/Z_I\mid\mathcal F_{J'}]=\frac{\mu(W)}{\mu(N)} .
 \tag{3}
$$
Sobre los tramos exteriores la densidad de la ley verdadera frente a $\mu$ es $Z_I/\mu(N)$, lo que fija el sentido del cociente. La fórmula vale también para $W=1$.

Para controlar el denominador de (3), uso las coordenadas locales de N328, $I=[0,t]$, $J'=[-S,S]$, $S=\kappa t$, con $\kappa$ una constante grande independiente de $K$. Los extremos exteriores son $x,y$ y la cuarta línea es $f$. Pongo
$$
 D=\sqrt t+\operatorname{osc}_{I} f,\qquad
 M=\sqrt S+\operatorname{osc}_{J'} f+\max_i|x_i-y_i|.
$$
Al elevar las puntas exteriores de la fila $i$ en $M+(4-i)\sqrt S$, las trayectorias dominan a las de $\mu$ por [Corwin y Hammond v2, lema 2.7](https://arxiv.org/pdf/1108.2291v2#page=7). El lema admite el orden sobre los dos segmentos exteriores. Tras esa elevación, desviaciones $\le\sqrt S/3$ en las tres cuerdas bastan para el orden y el piso. Tienen probabilidad absoluta positiva por escala. Esto da bajo $\mu$ con probabilidad acotada por abajo las seis cotas superiores en los cortes de N328. Elevando ahora ambos cortes interiores en $(4-i)D$ y conservando las fluctuaciones de los tres tramos, el costo en el logaritmo de la densidad es a lo sumo $C(D^2+DM)/S$ sobre esas cotas. La parte central bajo $\mu$ es libre dadas las puntas y basta una desviación $\le\sqrt t/3$ para el orden sobre el piso. Se obtiene $\mu(N)^{-1}\le C\exp(C(D^2+DM)/S)$.

Por la oscilación subgaussiana de las curvas compensadas, justificada debajo, $D\le C(t^2+\sqrt t\,U)$ y $M\le C(S^2+\sqrt S\,U)$ para $U$ con cola gaussiana uniforme, con $t\ge1$. El término aleatorio cuadrático en el exponente queda bajo $C'\kappa^{-1/2} U^2$ tras absorber los términos lineales con un costo determinista $C_\kappa t^3$. Primero se fija $\kappa$ y luego se usa la cota absoluta sobre la longitud de las ventanas eventualmente fusionadas. La tercera norma de $1/\mu(N)$ queda acotada. Por la misma dominación con puntas elevadas y los momentos de puentes libres,
$$
 \mu(A_I^4)\le C(1+M+y_1-f(S))^4 .
$$
Para esta desigualdad basta que en cada corte la tercera línea de $\mu$ esté por encima de $f$ y acotar el exceso positivo de la primera sobre $f$. Los momentos de $y_1-f(S)$ se obtienen de las colas de un punto de [Dauvergne y Virág, *Bulk properties* v4, (5)–(6)](https://arxiv.org/pdf/1812.00311v4#page=11) y DOV 2.1, enviando $n$ a infinito a umbral fijo. Así $\mu(A_I^4)$ tiene sexta norma acotada. Hölder da segunda norma para (3) con $W=A_I^4$. Con dos ampliaciones disjuntas se condiciona en el exterior de ambas, se usa independencia de los interiores por Gibbs y se retira el condicionamiento por Cauchy–Schwarz. Esto justifica los pesos de (2). Para la ventana de longitud cuatro de N402 §5 sólo se precisa la media de $1/Z_I$ en (3) con $W=1$. En particular, la prueba no exige un segundo momento del inverso de aceptación de una ventana original.

## 3. Oscilaciones, paso al límite y barreras

**Cortes.** Puede elegirse $\Lambda=C_0 K^2$ con $C_0$ absoluto grande. Para verificar [N371 §2, Incrementos libres](../alternativas/trasladar_paisaje.md) en el uso de N402 basta un incremento por vez. En una malla finita de Dyson la densidad gaussiana se multiplica por el peso logcóncavo de dos Vandermonde y las restricciones convexas de orden. Completar cuadrados e integrar el peso trasladado da una función logcóncava en el parámetro de la transformada de Laplace una vez extraído el término cuadrático gaussiano, como en N361. Su tangente en cero da el control centrado. El paso a mallas densas conserva la cota por convergencia dominada en la dimensión fija de las líneas, pues el peso se acota por el producto de Vandermonde en las puntas y el contacto sin cruce es nulo. La tensión del incremento compensado por DOV 2.1 y el control subgaussiano centrado acotan sus medias. Se pasa al límite por integrabilidad uniforme para las medias y truncación para la transformada. La estacionariedad compensada centra el incremento.

En una ventana de longitud $4h$, los $2^j$ incrementos de nivel $j$ se prueban a umbral $C(K+\sqrt j)\sqrt{h2^{-j}}$. Los costos suman $C e^{-c K^2}$ para una constante de umbral suficientemente grande, con posibilidad de aumentar el exponente del costo. La escala física conserva la varianza dos. La derivada de la parábola en la caja es $O(B^2)$ y el costo determinista sobre longitud $4h$ es $O(B^2\sqrt h)$ porque $h\le1$. En la columna, la pendiente aleatoria compensada cuesta $O(K/\sqrt{L'})\le O(K^{4/3})$ con el mismo tipo de excepción y la parte determinista es $O(B^2)$. De aquí la elección de $\Lambda$. La unión sobre las escalas diádicas admite costo $Cq^4$ aun cuando $q$ sea diminuto. Para $A_l$ se hace primero el paso de límite superior en cerrados de mala oscilación, con los parámetros fijos. En toda la prueba se paga la masa de los fallos en la ley original de cada comparación, antes de usar densidades o probabilidades condicionales.

**Columna.** El paso de la pareja al problema finito usa el abierto de incremento positivo y máximo estrictamente menor que $b$, que contiene al suceso original tras restringir el radio a $R$. Por Portmanteau la probabilidad de ese abierto está por debajo del límite inferior de las probabilidades finitas. La columna $G$ ya se toma en el límite e independiente. Por [DOV, lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54) basta levantarla a la curva superior parabólica en argumento $(y-u)/w^{2/3}$ con altura multiplicada por $w^{1/3}$. Por [Corwin y Hammond, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12) el puente es de varianza dos en estas unidades. Fijando su exterior, las líneas inferiores y la altura en $z$, las dos mitades son puentes independientes condicionados sobre sus pisos. La prueba es decreciente en cada una. Eliminar los pisos la mayora. Hasta $R\le L'/2$, el costo frente a movimientos con deriva de cuerda es a lo sumo $\sqrt2$ por rama. Bajar ambas derivas hasta $-\Lambda$ sólo facilita la prueba. Esto demuestra (Columna libre) con el factor 2. Después de este paso $\mathcal B$ tiene ramas independientes, sin un condicionamiento residual en sus pendientes. Para invertir la orientación del contacto se necesita también reflexión espacial de ambas losas, disponible en [Dauvergne y Virág v4, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108).

**Asociación y signos.** En un puente con piso, fijados los extremos, en malla finita el cociente de las densidades de transición desde dos valores previos ordenados es creciente en el punto de llegada. Se cancelan los factores comunes del piso y de continuación. Los cuantiles sucesivos son crecientes en las variables uniformes generadoras y dan asociación. El paso a mallas densas con piso estricto es legítimo. Fijando las desviaciones de los dos semipuentes, sólo queda el coeficiente gaussiano de una función triangular positiva en el interior. Con puntas estrictamente admisibles, a lo sumo un coeficiente permite tocar sin cruzar, por [N386 §6](../alternativas/bilateral_finita.md). Para máximos bajo una barrera continua, las restricciones débiles se prueban en una malla densa y las estrictas mediante unión de márgenes positivos. Con ello para $D$ creciente y $C$ decreciente se obtiene
$$
 P_{\rm piso}(D\cap C)\le P_{\rm piso}(D)P_{\rm piso}(C)
                      \le P_{\rm piso}(D)P_{\rm libre}(C).
 \tag{4}
$$
La segunda desigualdad usa asociación del puente libre y el signo creciente de la condición de piso. Vale para los productos de puentes usados aquí.

**Dos tramos.** En los abiertos $(z-R,a)$ y $(c,z+R)$ se libera únicamente la primera curva, fijando los extremos y lo restante del ensamble ordenado. Las dos restricciones de cuerda $P$ están fijas. A $\mathcal B$ dado, $T_\lambda$ es decreciente en la curva superior porque cada valor sustraído corresponde a una punta fija. En (4) se deja el primer factor con su piso y se integra el segundo con los dos incrementos exteriores independientes de $\mathcal B$. En cada tramo basta observar hasta la mitad desde la punta próxima a $z$. La duración es $\ge3R/8$ y el módulo de la deriva por la raíz de la duración es $\le C\Lambda$. La supervivencia bajo $\lambda$ para un movimiento de varianza cuatro cuesta $C\Lambda\lambda/\sqrt R$. De aquí
$$
 \mathbb P(D\cap P\cap T_\lambda)
      \le C\Lambda^2\lambda^2 R^{-1}\,\mathbb P(D).
 \tag{5}
$$
En especial, con $\lambda=6\Lambda\sqrt h$ el factor es $\le C K^9 h$. No se aplicó asociación después de imponer cortes de oscilación interiores, que podrían destruirla.

## 4. Clasificación de los aumentos y costo del centro

Si $q\ge R/8$, basta $R^{-1}\le8B$ y $\sqrt q\,b^3\ge q^2$. Con (2) para $u=z+q$ y el corte de oscilación a escala $q$, se tiene $\mathbb P(E)\le C B^2\Lambda\sqrt q+Cq^4$, suficiente cuando $b^2\ge R/8$. En lo restante
$$
 q\le h_0=b^2<R/8,\qquad h_j=2^j h_0,\qquad R/8<H=h_J\le R/4 .
$$
Los valores $U_2(z+q)-U_2(z-h_j)$ son no negativos y no decrecientes en $j$. Si el primero es positivo se tiene el caso 1. Si el último es cero se tiene el caso 2. En los demás casos, tomando el mayor $j$ de valor cero se tiene exactamente el caso 3 con $\delta=h_j$, $u=z-\delta$. Entradas justo en una frontera y mesetas no crean una cuarta posibilidad.

**Caso 1.** Los dos excesos se evalúan en $z+q$ con umbrales $2\Lambda\sqrt q,2\Lambda b$. Por (2), la intersección $D$ del primer aumento y el aumento de $U_2$ cuesta en límite superior $C K^8\sqrt q\,b+Cq^4$ sin los cortes. Para (5) se toman $a=z,c=z+q$. La celda permanece fija. La prueba del primer aumento compara el máximo en ella con el máximo anterior de $U_2-g_1$. Elevar la primera curva a izquierda de $z$ sólo puede **bajar** ese máximo anterior y la prueba del segundo aumento está fija. Es por tanto una prueba creciente. Las puntas $z,z+q$ cuestan al trasladar el techo a lo sumo $b+4\Lambda\sqrt q\le6\Lambda b$, y $P$ sigue del corte a escala $R$. Se aplica (5) para $h=b^2$. El costo es $\le C K^{17}\sqrt q\,b^3$.

**Casos sin aumento reciente.** Para $\delta=H$ en el caso 2 y $\delta=h_j$ en el 3 hay constancia de $U_2$ en $[u,z+q]$. La estricta mejora en $[z,z+q]$ implica para $x\in[u,z]$
$$
 g_1(x)\ge\min_{[z,z+q]}g_1\ge g_1(z)-2\Lambda\sqrt q.
$$
En incrementos desde $z$ hacia la izquierda esto equivale a colocar $A_1^-$ por encima de $A_2^- -2\Lambda\sqrt q$. El techo lo coloca bajo $-\mathcal B+b$. Hacia la derecha sólo queda el techo. La dirección de la primera desigualdad es decisiva.

Para comprobar (Orden desigual), si el módulo de las derivas por la raíz de la duración $d$ es $\le A$ con $A\ge1$, basta mirar $d/A^2$ y normalizar a duración uno. Si los huecos normalizados $e_1,e_2$ son ambos $\le1$, en el determinante de reflexión con iniciales $0,e_1,e_1+e_2$ se extrae $e_1 e_2$ con dos diferencias consecutivas de columnas. La diferencia de los promedios de la primera derivada tiene un factor $e_1+e_2$ y queda bajo una gaussiana integrable por fila, incluso después de inclinar los destinos por las derivas acotadas. Si alguno de los huecos supera uno, basta la cota de la pareja del otro. Esto da el producto $A^3 d_1d_2(d_1+d_2)/d^{3/2}$ en las variables iniciales. La cota de una pareja es $C A d_1/\sqrt d$. Para el orden débil se amplían los huecos y se toma el límite.

Aplicando esas cotas a movimientos independientes con $A\le C\Lambda$, a izquierda por duración $\delta$ o $\delta/2$, y a derecha por duración $d$, respectivamente, se obtiene
$$
 C\Lambda^5\frac{\sqrt q\, b^2}{\delta^{3/2}},
 \qquad C\Lambda\frac{b}{\sqrt d}.
 \tag{6}
$$
Se usó $\sqrt q\le b$. El factor $b^2$ a izquierda persiste incluso con $b/\sqrt q\to\infty$. Probar sólo dos supervivencias de parejas en ese tramo perdería un factor de hueco. Para ambas ramas hasta $\delta/2$ el producto es $C\Lambda^6\sqrt q\,b^3/\delta^2$.

## 5. Las tres desintegraciones que podían fallar

### 5.1. Ventana grande y caso 2

Las condiciones de (Órdenes centrales) y de desplazamiento de cuerdas, así como las de §5.2 que se detallan abajo, son cerradas en trayectorias continuas en las ventanas fijas. El paso al límite superior se hace **después** de retener sólo esas condiciones necesarias. Por Gibbs para las tres primeras líneas en $[z-2L,z+2L]$ se paga una vez $1/Z$ respecto de los puentes libres. En escala natural la longitud es cuatro y trasladar el centro añade una función afín común. Por (3) con $W=1$, la esperanza del peso bajo la ley exterior verdadera es universal.

En una cuerda de duración $T$ con deriva ajustada a sus dos alturas, dar los incrementos en una subventana de longitud $a$ cuesta un cociente de densidades a lo sumo $\sqrt{T/(T-a)}$ frente al movimiento libre. Esto resulta de la suma de los incrementos omitidos, incluso cuando se omiten dos partes. Por ello en $[z-R,z+R]$ cada costo es $\le\sqrt2$, y una vez hecho el reemplazo los dos lados del centro son independientes con derivas opuestas. Los desplazamientos de cuerdas acotados implican $|m_j|\le\Lambda/(4\sqrt L)$. El producto de (6) con $\delta=H$ da $C\Lambda^6\sqrt q\,b^3/H^2$, acotado por $C K^{14}\sqrt q\,b^3$.

### 5.2. Caso 3 con algún hueco pequeño

Se fija $l=1$ o $2$ antes de estimar. Si $0\le g_l(z)\le20\Lambda\sqrt\delta$, entonces $g_l(u)\le22\Lambda\sqrt\delta$ por la oscilación en $\delta$. El orden original exige
$$
 g_l(x)-g_l(u)\ge-24\Lambda\sqrt\delta\quad(z-R\le x\le u),
 \qquad
 g_l(x)-g_l(z)\ge-24\Lambda\sqrt\delta\quad(z\le x\le z+R).
$$
Se mantienen estas dos pruebas junto al orden central y la restricción del hueco en $z$. El resto del orden del numerador se puede descartar.

En los puentes ya libres, dados todos los incrementos en $[z-R,z+R]$, quedan para cada curva dos tramos de longitud $2L-R$ con la suma de sus incrementos fijada. La varianza residual de la altura central es $2L-R$ y las curvas siguen siendo independientes bajo ese condicionamiento por componentes. Así la densidad residual de $g_l(z)$ es $\le C/\sqrt L$, cualquiera sea su media. Se paga $C\Lambda\sqrt{\delta/L}$ y se descarta esa condición. **Las demás pruebas son sólo de incrementos.** Ahora sí se usa el cociente de densidades de §5.1. Los tramos se descomponen como sigue.

| Tramo | Costo superior en los movimientos |
|---|---|
| Desde $u$ hacia $z-R$, duración $\ge3R/4$ | $C\Lambda^2\sqrt{\delta/R}$ por un hueco |
| Desde $z$ hacia $u$ | $C\Lambda^5\sqrt q\,b^2/\delta^{3/2}$ por el orden de tres |
| Desde $z$ hacia $z+R$ | $C\Lambda^3 b\sqrt\delta/R$ por techo y hueco |

En la última línea, si $l=2$ los pares de movimientos son disjuntos. Si $l=1$ las dos pruebas comparten el superior. Dado éste son independientes y las dos probabilidades condicionadas son respectivamente decreciente y creciente en su trayectoria. La asociación del movimiento superior libre da la desigualdad del producto, con independencia de la deriva. No sería lícito declarar independientes ambas pruebas sin ese paso. Los otros tramos sí utilizan incrementos disjuntos. Multiplicando por la densidad central ya extraída y promediando $1/Z$ queda
$$
 C\Lambda^{11}R^{-3/2}L^{-1/2}\sqrt q\,b^3
       \le C K^{24}\sqrt q\,b^3 .
$$
Se cancelan exactamente las potencias de $\delta$. La cuenta cubre el extremo $\delta=b^2$, donde la estimación de orden central por separado incluso puede superar uno.

### 5.3. Caso 3 con dos huecos grandes

En esta rama no pasé a la ley de Airy hasta calcular los excesos en una sección. El primer aumento y la constancia de $U_2$ después de $u$ dan
$$
 U_1(u)\le U_2(u)-\min_{[z,z+q]}g_1,
 \qquad D_1(u)\le g_1(u)-\min_{[z,z+q]}g_1.
$$
Para $D_2(u)$ se usa el aumento en $[z-2\delta,u]$. El corte de oscilación en $\delta$ basta para $D_{\rm pas}$ con umbrales $4\Lambda\sqrt\delta$, de donde $\limsup_n\mathbb P(D_{\rm pas})\le C K^8\delta$ por (2). Para $(a,c)=(u,v)$, $v=z+\delta$, el traslado del techo a cada punta cuesta a lo sumo $b+4\Lambda\sqrt\delta\le6\Lambda\sqrt\delta$. Los huecos centrales mayores que $20\Lambda\sqrt\delta$ y los cortes de oscilación implican las separaciones exigidas por $Q$ con margen. Las cuerdas difieren de la altura central en $\le\Lambda\sqrt\delta$ y lo mismo ocurre para la tercera línea.

Sea $\mathcal F$ la información siguiente a nivel finito.

* Las líneas desde la tercera y las partes de las dos primeras fuera de $(u,v)$, con las puntas incluidas.
* Los incrementos de $\mathcal B$ **respecto de $u$ y $v$** en $[z-R,u]$ y $[v,z+R]$, respectivamente.

Los eventos $Q,D_{\rm pas},P,T_{6\Lambda\sqrt\delta}$ son $\mathcal F$-medibles. Los excesos en $u$ se calculan hacia adelante, sin publicar la realización que se usa para su cota en la inversión. Los incrementos de $\mathcal B$ en las dos mitades centrales permanecen libres e independientes. Dada $\mathcal F$ y sobre $Q$, los dos puentes centrales tienen probabilidad de aceptación acotada por abajo por una constante absoluta. Basta que ambos se alejen de sus cuerdas en menos de $\sqrt\delta$ durante $2\delta$, con separación de cuerdas y piso de al menos $5\Lambda\sqrt\delta$. Se conserva del centro sólo la prueba de (6) hasta $\delta/2$ por lado, sin fijar los valores en $z$ ni condicionar en el tamaño original de los huecos. El cociente del puente se aplica en un intervalo de longitud $\delta$ dentro de $2\delta$. Usando (6), la probabilidad queda bajo
$$
 C\Lambda^6\frac{\sqrt q\, b^3}{\delta^2}
   \mathbb P(D_{\rm pas}\cap P\cap T_{6\Lambda\sqrt\delta}).
$$

Se descartó $Q$ **después** de la estimación uniforme condicional. La probabilidad restante está en la ley original. Se desintegra de nuevo para (5), ahora dejando libre sólo la primera línea en los dos tramos abiertos exteriores. $D_2(u)$ se mantiene fijo. $D_1(u)$ no aumenta al subir la primera línea porque $g_1(u),U_2(u)$ están fijos y sólo puede bajar el máximo corrido anterior de $U_2-g_1$. Así $D_{\rm pas}$ es creciente. La cota (5) da $C K^9\delta\,\mathbb P(D_{\rm pas})$. En total se pagan los factores $K^{12},K^9,K^8$ y se cancela $\delta^{-2}\delta\delta$. En particular, ninguna cota de (2) se aplica bajo el condicionamiento de los dos remuestreos.

## 6. Cierre de las potencias y regímenes extremos

Con $\Lambda=C_0 K^2$, $L^{-1},R^{-1}\le 8B$ y (2), los exponentes obtenidos para el factor $K$ delante de $\sqrt q\,b^3$ son los siguientes.

| Régimen | Exponente suficiente antes de sumar escalas |
|---|---:|
| $q\ge R/8$ o $b^2\ge R/8$ | 6 |
| Aumento hasta $h_0$ | 17 |
| Constancia hasta $H$ | 14 |
| Escala intermedia con un hueco pequeño | 24 |
| Escala intermedia con ambos huecos grandes | 29 |

La lista tiene $O(1+\log(1/q))\le CK$ escalas. Los términos $Cq^4$ son absorbibles porque $\sqrt q\,b^3\ge q^2$. En el caso 1 el fallo de los cortes para estimar $D$ queda dentro del factor de (5), lo cual también alcanza pues $q^4\le\sqrt q\,b$. Se obtiene (1). El control vale cuando $s,w$ o $r$ decrecen, con el precio indicado por $B$, aun si ese precio supera la cota trivial. Para $\theta=0$ no se divide por el nivel de contacto y el resultado sigue válido. Para $\sqrt q\ll\theta\ll\sqrt R$, el primer corte temporal es $b^2$ y el primer hueco de (6) conserva la escala $\sqrt q$. Si se pusieran ambos huecos a altura $b$, la pérdida $b/\sqrt q$ no sería absorbible en general por ningún logaritmo. No encontré esa pérdida en N402.

## 7. Aplicación a N395 y una variante de escala

### 7.1. Sustitución con los parámetros escritos

En [N395 §§5–7](../alternativas/identificar_espigas.md) se aplica primero (Contraste) en el futuro a cada par de datos. La columna fresca $G$ puede usarse independientemente del pasado y del centro. Sobre una celda mala $I=[z,z+q]$ con un maximizador de $A_i+G$ o $A'_i+G$ y con los controles vigentes, el máximo global de $H_i+G$ supera el valor en $z-q$ a lo sumo en $2\alpha+o(\alpha)$. Se pagó el cambio de dato dos veces y el traslado espacial hasta $2q$. La separación estricta de $H_k-H_i$ en $[z-q,z+2q]$ se debe a su monotonía y a la definición de celda mala. Si $x_i=x_k$ la celda es buena. El evento necesario usa sólo $H_i,H_k,G$, sin condicionar en la elección del maximizador.

Se aplica (1) para cada celda **determinista**, con ancho $3q$, $z_{\rm prueba}=z-q$, $\theta=3\alpha$ y contacto del origen menor. La segunda losa de duración $T-t$ se puede adosar al pasado por estacionariedad e independencia. Con $r=V^{-30}$, $K\le C V^{31}$ para los parámetros de esa prueba. Resulta $C V^{930} q^{1.97}$ por celda y $C V^{931}q^{0.97}$ en la unión. En el control del futuro se usa la cota $2\alpha$ de la diferencia en las celdas malas y la cancelación de primer orden aporta otro $\alpha$. Las excepciones rápidas de los otros controles siguen siendo necesarias. Con $V=\ell^{-\epsilon}$ queda el exponente
$$
 0.99(0.98+0.97)-1.5-931\epsilon=0.4305-931\epsilon.
$$
Por ejemplo $\epsilon=10^{-4}$ sirve en la sustitución completa. La restricción que procedía de $B_0$ de N383 ya no interviene, y sigue cumpliéndose $\epsilon<0.0099$. Los extremos temporales y la reconstrucción del operador no cambian. Esto verifica el alcance de N402 §7. Se compara el costo de la interpolación interna entre dos evoluciones a tiempo continuo.

### 7.2. Consecuencia adicional de la libertad en $\theta,q$

Como comprobación independiente de ese alcance, se puede llegar a un costo de interpolación
$$
 C_{\gamma,\varphi,\mathrm{lista},T}\ell^{1/2}
              (1+\log(1/\ell))^{71}
$$
a $\gamma>0$ fijo, antes de enviar a cero la longitud de los intervalos extremos. Esta variante no es necesaria para el dictamen.

En N395 tomemos ahora $V=1+\log(1/\ell)$, caja de radio $V/8$, $q=\ell V$, $\alpha=\sqrt\ell\,V^2$ y $\rho=\ell^{12}$. El máximo global permite usar $r=1$ como radio de contacto. El cambio de $V$ requiere revisar la palabra «rápido». En la referencia, [DOV, proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) en una caja fija de duración uno y la estacionariedad de la hoja compensada dan una cola $C e^{-c m^{3/2}}$ para el control local de (Par). La unión sobre cajas enteras con umbral $m(1+|i|+|j|)^{1/4}$ de [N229](../prueba/70_interfaces.md) da la misma forma de cola para (Global), ajustando las constantes. Por escala se puede usar en cada duración. En N395 §5 se requieren esas cotas sólo para perfiles y núcleos con ley de referencia. Los fallos con umbral $V$, aun sumados una cantidad polinómica de veces en $\ell^{-1}$, cuestan $O_j(\ell^j)$ para todo $j$. Los módulos de [DOV (104)](https://arxiv.org/pdf/1812.00309v7#page=57) con parámetro $V$ también. El uso de momentos sin cola exponencial sigue bastando para los factores que acompañan a esos fallos.

El descuento $q^2/d=\sqrt\ell\,V^2$ domina $O_\gamma(V\sqrt q)=O_\gamma(\sqrt\ell\,V^{3/2})$ y el error $V\sqrt\ell$ de la losa. Fuera de radio $q$ se gana por comparación cuadrática frente al crecimiento lineal en el número de tramos de longitud $q$. Dentro, los dos errores son $o(\alpha)$. Por lo tanto siguen valiendo (Local), el traslado del contacto y (Concordancia), esta última porque $V\sqrt\rho=o(\ell^4)$. La malla de Concordancia sigue teniendo tamaño a lo sumo polinómico en $\ell^{-1}$.

Con $r=1$ y los tiempos exteriores $\ge\gamma$, el $K$ de (1) es $\le C_\gamma V^2$. Por celda el costo es
$$
 C_\gamma V^{60} \sqrt{3q}\,(3\alpha+\sqrt{3q})^3
     \le C_\gamma \ell^2 V^{66.5}.
$$
Hay $O(V/q)=O(\ell^{-1})$ celdas. Con el factor $\alpha^2=\ell V^4$ de N395 y $O(\ell^{-3/2})$ pasos resulta $O_\gamma(\ell^{1/2} V^{70.5})$. La parte $\ell^{-3/2}\alpha\ell^4$ y las excepciones rápidas son menores. En función de la duración $d$ de la losa, la potencia es $d^{1/3}$ salvo logaritmos. No da una velocidad de aproximación del sistema microscópico ni controla el límite en $\gamma$ con esa tasa.

## 8. Versiones

Archivos leídos el 15 de diciembre de 2026. Horas de la versión local en Santiago ($-03$), con SHA-256 del contenido. En las dependencias se revisaron las partes utilizadas, sin dictaminar sus demás conclusiones.

| Rótulo | Documento | Hora | SHA-256 |
|---|---|---|---|
| N402 | [contacto_cuarto.md](../alternativas/contacto_cuarto.md) | 07:25:23 | `f04da0418d632bb72c378926fc8ae14e632db9b5ce8f12f57371f64563bd13b8` |
| N395 | [identificar_espigas.md](../alternativas/identificar_espigas.md) | 07:02:22 | `730fea45144cf712d52e151cb8b510154c5bc704259ae701764d7ac5fe68bf6c` |
| N386 | [bilateral_finita.md](../alternativas/bilateral_finita.md) | 06:40:03 | `d2ea1e3c4c1d61ca351a6e988bdd86fdcd58a5bc085bf35042410050a8c10f1e` |
| N383 | [dos_huecos_inversos.md](../alternativas/dos_huecos_inversos.md) | 06:25:42 | `3b3bd1ac73458a37f4db851d8bcf7518a90dacd01e9bdbcf08b4562a0afee13c` |
| N371 | [trasladar_paisaje.md](../alternativas/trasladar_paisaje.md) | 05:56:51 | `66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c` |
| N361 | [trasladar_hoja.md](../alternativas/trasladar_hoja.md) | 05:45:26 | `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4` |
| N333 | [72_unicidad.md](../prueba/72_unicidad.md) | 04:49:48 | `2667900d18ddfd803944a82aa00c3cf90548e1996476fe294756cbad398cddf4` |
| N328 | [disjuntas.md](../lecturas/disjuntas.md) | 04:43:38 | `fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4` |
| N232 | [73_referencia.md](../prueba/73_referencia.md) | 00:52:20 | `7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68` |
| N229 | [70_interfaces.md](../prueba/70_interfaces.md) | 00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |

Para las fuentes externas, los SHA-256 corresponden a extractos de los PDF en el visor textual. Se tomaron los intervalos inclusivos indicados, se quitaron las marcas de línea y página del visor, se concatenaron las líneas con un espacio, se redujeron las secuencias de blancos a un espacio y se quitaron los blancos extremos antes de codificar en UTF-8. Las fechas de arXiv son las de la versión, y para O'Connell y Yor se indica el año de publicación. Los enlaces a los pasajes se encuentran junto a cada aplicación.

| Fuente | Fecha | Líneas | SHA-256 del extracto |
|---|---|---|---|
| DOV, 1812.00309v7 | 12 oct 2022 | 117–127, 674–700, 1053–1057, 1108–1113, 1303–1310, 1347–1361, 1387–1396, 1530–1543, 3493–3523, 3691–3694, 3728–3740 | `49638fa50fb12d36b99aafe373002129ce080d67b71e65d9466def96d2e1b32c` |
| O'Connell y Yor, ECP 7 | 2002 | 90–111, 391–428 | `7e602efc65dffbaf92cbe4a08e4c619db8738128801e1b4ca8d06a70971afa0e` |
| Corwin y Hammond, 1108.2291v2 | 5 mar 2013 | 462–503, 849–857 | `a4f858ef2cf252d5e83d0038f8eb8209a2b5cda40f9b2cbc5006490c42efd4c0` |
| Dauvergne y Virág, 1812.00311v4 | 20 may 2021 | 584–604 | `17154be4cd46affe5ebc3040d57c5525a9c036ffb721b08a1ff27173956be8f9` |
| Dauvergne y Virág, 2104.08210v4 | 18 nov 2026 | 7018–7032 | `614794348810f45e7ca669da9569de6a621ab939f51f9b7e47e7e93c15c70317` |
