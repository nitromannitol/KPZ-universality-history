# Impugnación de la representación bilateral en una ventana finita

[N386](../alternativas/bilateral_finita.md) · 15 de diciembre de 2026 · Santiago

**Dictamen favorable.** Reconstruí el argumento desde una trayectoria con una entrada arbitraria hasta la ley del puente con las marcas de ambos sentidos. El punto decisivo es que la ley del patrón terminal, condicionada en **toda la trayectoria ordenada hasta el corte**, sólo depende de la fila en el corte. La inserción por columnas proporciona esa identidad. La propagación inversa usa el patrón completo junto con las líneas inferiores. La prueba conserva los niveles absolutos de los dos lados y permite la sustitución indicada en N340 y N348 para listas deterministas finitas. En §1 registro una discordancia de signo en la fuente de la convención de caminos y la interpretación que emplea N386.

Tomé como premisas los resultados de convergencia y las identidades deterministas de Dauvergne, Ortmann y Virág, versión 7, en adelante DOV, las fórmulas discretas de O'Connell, versión 3, y la ley del proceso ordenado a tiempos positivos de [N361 §2](../alternativas/trasladar_hoja.md). Volví a las fuentes en los pasos indicados. Revisé el encaje en la comparación por losas bajo las estimaciones anteriores de localización, aceptación, cuantización y masas. Esta lectura no utiliza la representación bilateral global como premisa ni reexamina las tasas completas.

## 1. Las columnas del menor y los extremos repetidos

En [DOV §2.1, pp. 11–13](https://arxiv.org/pdf/1812.00309v7#page=11) la definición impresa del extremo izquierdo figura con $\pi(x)\ge\ell$ para una trayectoria de índices no crecientes cuyo límite por izquierda se fija en $\ell$. Esa desigualdad, tomada literalmente en el sistema de $b$ líneas para $\ell=b$, fuerza $\pi(x)=b$ y por continuidad a derecha el índice sigue siendo $b$ al principio del intervalo. Con dos caminos de origen común la separación estricta en el interior sería imposible. La convención compatible con (9)–(11), (16) y el [lema 5.1](https://arxiv.org/pdf/1812.00309v7#page=26) es $\pi(x)\le\ell$. El salto inicial puede efectuarse en el propio extremo y los índices se ordenan estrictamente sólo en el intervalo abierto de coexistencia. N386 trabaja con esta última convención. Propongo explicitar la discordancia para quien consulte la fuente.

Sea $B=(b_1,\ldots,b_j)$ estrictamente creciente. Para las filas $I$ de un menor de $U$, su derivada es la suma de los menores obtenidos aumentando un índice en uno, con factor $e^{\beta(f_{i+1}-f_i)}$ cuando se aumenta $i$. La repetición de una fila anula el término y en todos los demás se mantiene el orden. La condición inicial es $\mathbf1_{\{I=B\}}$. Al iterar desde $I_0=(1,\ldots,j)$, sólo contribuyen cadenas hasta $B$ de longitud
$$
                    d=\sum_{a=1}^j (b_a-a).
$$
Hay una al mover primero el índice mayor hasta su destino y luego los restantes en orden decreciente. La primera integración corresponde a la abscisa de salto más tardía. Leyendo al revés se obtiene el movimiento de $B$ hacia $I_0$, en índices decrecientes y abscisas crecientes.

Los exponentes, después de incorporar los factores de fila de $Q$, suman
$$
     \sum_{a=1}^j f_a(t)
       +\sum_{\text{saltos }i+1\to i\text{ en }u}
                     (f_{i+1}(u)-f_i(u)).
$$
Es la suma de incrementos de los recorridos porque todas las entradas en cero valen cero. Para $d=0$ la integral de $U$ es uno. Para $d>0$ toda cadena factible da una integral estrictamente positiva sobre un simplex de volumen $t^d/d!$. Cambiar los tiempos a fracciones de $t$ permite el principio de Laplace uniforme en $t\in[t_0,T]$, $t_0>0$. El módulo de continuidad en ese producto compacto proporciona una vecindad de cada máximo donde se pierde a lo sumo una tolerancia fijada. El volumen de la intersección con el simplex tiene un mínimo positivo uniforme para radio fijo, incluso en un vértice. El factor $t^d$ queda entre dos constantes positivas. Los límites son continuos y la suma finita da el máximo de los valores por cadena. En $t=0$ pueden anularse menores y no se requiere este paso.

Si $B=(b-j+1,\ldots,b)$, cualquier configuración interior de $j$ caminos entre las puntas repetidas tiene su índice $a$ entre $a$ y $b-j+a$. Por tanto se puede anteponer a su configuración inicial la lista $B$ y posponer a la final la lista $I_0$, todo en tiempo cero en las puntas correspondientes. Para desdoblar un salto simultáneo, se mueve primero la trayectoria superior hasta su nuevo índice y luego se sigue hacia abajo. Los índices ya movidos son estrictamente menores que el nuevo índice de la siguiente trayectoria y los restantes se mantienen por debajo en la representación gráfica. Se pueden separar los tiempos aproximando en la clausura de la cadena. Recíprocamente toda cadena interior admite los saltos de longitud temporal cero desde las puntas repetidas y hacia ellas. Se obtiene, por [DOV (16)–(19)](https://arxiv.org/pdf/1812.00309v7#page=22) en el sistema truncado a las **primeras** $b$ curvas,
$$
             d_{(b-j+1,\ldots,b)}(t)=\sum_{i=1}^j W_i^{[b]}(t).
$$
En particular $j=1$ recupera $L_{1b}$ y $j=b$ da la suma de las $b$ curvas originales.

## 2. Recuperación del patrón y signo de la derivada

Para las columnas comunes $I$ de tamaño $j-2$, se toma el espacio de las primeras $j$ filas módulo esas columnas. Tienen rango $j-2$ por positividad del menor en las primeras $j-2$ filas. En el plano cociente quedan una forma alternada obtenida por el determinante de tamaño $j$ y una forma lineal usando las primeras $j-1$ filas. La relación de tres vectores en el plano da
$$
 D_{Iac}D_{Ib}=D_{Iab}D_{Ic}+D_{Ibc}D_{Ia}\qquad(a<b<c).
$$
Para reordenar los subíndices, el signo común a los tres productos es $(-1)^s$, donde $s$ cuenta los pares $(v,w)$ con $v\in I$, $w\in\{a,b,c\}$ y $v>w$. Esto cubre columnas intercaladas. Con $a,c$ extremos y $b$ ausente entre ellos, los dos menores del mismo tamaño en el lado derecho tienen menor diámetro. En el límite logarítmico se obtiene
$$
 d_{Iac}=\max(d_{Iab}+d_{Ic},d_{Ibc}+d_{Ia})-d_{Ib}.
$$
La resta es del logaritmo del denominador estrictamente positivo. Por inducción en tamaño y diámetro se recuperan todos los $d_B(T)$ por operaciones continuas sobre el patrón triangular.

En $N_j$ la primera columna es $QP$. Como las demás son las últimas $j-1$ columnas, al expandir sólo sobreviven índices $b\le n-j+1$, todos con signo positivo. Las entradas de $p$ pueden ser cualesquiera reales. Los factores de fila de $Q$ desaparecen de $R_j^\beta=N_j/D_j$, lo que permite derivar aun para $f$ continua. En las primeras $j$ filas de $U$ sólo contribuye la derivación de la última, con coeficiente $a_j=e^{\beta(f_{j+1}-f_j)}$.

Para verificar el signo, sea $C$ el bloque de las $j-1$ columnas finales y $D=\widetilde D_{j-1}$ el determinante de sus primeras $j-1$ filas. Se anulan las primeras $j-1$ entradas de $v=UP$ y de la columna $b$ de índice $n-j+1$ por combinaciones de $C$. Usando los nombres de las columnas ya reducidas, para $u=v,b$ el menor de $[u,C]$ en filas $1,\ldots,j-1,k$ vale $(-1)^{j-1}D u_k$. El de $[v,b,C]$ en las primeras $j+1$ filas vale
$$
                   D(v_j b_{j+1}-v_{j+1}b_j).
$$
De aquí la derivada del cociente es $-a_j\widetilde N_{j+1}\widetilde D_{j-1}/\widetilde D_j^2$. Al pasar a $Q$ el factor de las exponenciales de fila en $N_{j+1}D_{j-1}/D_j^2$ es exactamente $a_j$. Esto incluye $j=1$ con $D=1$. Para $j=n$ el cociente es $P_1$.

La integración desde $t$ hasta $T$ da $R_j^\beta(t)$ como $R_j^\beta(T)$ **más** la integral de $N_{j+1}D_{j-1}/D_j^2$. El logaritmo normalizado del integrando tiene límite uniforme en $[t,T]$ igual a
$$
 m_{j+1}+\sum_{i\le j+1}W_i+\sum_{i\le j-1}W_i-2\sum_{i\le j}W_i
                 =m_{j+1}+W_{j+1}-W_j .
$$
Así se prueba la recurrencia de máximos desde la derecha. En $t=T$ se usa continuidad desde la izquierda, pues la integral puntual tiene masa cero y no sería correcto aplicarle directamente el principio de Laplace allí. Por la expansión de $N_1$ se tiene $m_1(t)=\max_b(p_b+L_{1b}(t))-W_1(t)$. Los valores terminales $m_j(T)$ sólo requieren $p$ y el patrón. Al descender desde $m_n=p_1$ hasta $m_2$, los datos dinámicos usados son las líneas $2,\ldots,n$ en la propia ventana.

## 3. Inserción por columnas y condicionamiento en la trayectoria

### Orden de las operaciones

En [O'Connell v3, (3)–(6)](https://arxiv.org/pdf/math/0203177v3#page=4) las operaciones de mínimo y máximo son
$$
 (x\triangle y)(t)=y(t)+\inf_{s\le t}(x(s)-y(s)),
 \qquad
 (y\nabla x)(t)=x(t)-\inf_{s\le t}(x(s)-y(s)).
$$
Se entiende $0\le s\le t$. La pareja de salida de O'Connell es $(x\triangle y,y\nabla x)$. En DOV (17) para entradas que valen cero al inicio, la superior es $y\nabla x$ y la inferior $x\triangle y$. Para $b$ entradas, el barrido cronológico de parejas en posiciones $1,2,\ldots,b-1$ deja abajo $x_1\triangle x_2\triangle\cdots\triangle x_b$, con paréntesis desde la izquierda. Arriba quedan en su orden las $b-1$ entradas de la recursión (6), que comienzan con $x_2\nabla x_1$ y $x_3\nabla(x_1\triangle x_2)$. Se barre ahora hasta $b-2$ y se continúa. Esta sucesión y su reversa son palabras reducidas para la inversión total, como requiere DOV (18), independientemente de cómo se escriba el orden de composición. Se obtiene
$$
              W^{[b]}=(G^{(b)}(x_1,\ldots,x_b))^*
$$
en curvas continuas. El asterisco invierte el vector de salida, como define [O'Connell p. 4](https://arxiv.org/pdf/math/0203177v3#page=4). No se invierte el alfabeto de entrada.

El [teorema 3.1 de O'Connell](https://arxiv.org/pdf/math/0203177v3#page=10) identifica $G^{(b)}$ de los conteos con el vector invertido de longitudes de las filas del cuadro de inserción por columnas. La letra que se inserta desplaza la primera entrada **mayor o igual**. Las filas son débiles y las columnas estrictas. Con alfabeto de dos letras las formas de $12,21,11$ son respectivamente $(1,1),(2,0),(2,0)$. Esto detecta tanto el cambio a inserción por filas como un cambio de regla en los empates.

### Qué queda libre dada la historia de formas

Al borrar las letras mayores que $b$ en el cuadro de inserción se obtiene el cuadro de la subpalabra en $\{1,\ldots,b\}$. Al insertar una letra admisible, todas las sustituciones de entradas $\le b$ se reproducen. El primer desplazamiento de una entrada $>b$ corresponde a terminar la inserción en la columna restringida. A partir de allí las entradas desplazadas exceden $b$. Insertar inicialmente una letra $>b$ tampoco afecta la restricción. Los tiempos de las letras borradas se convierten en pasos nulos, admisibles en las operaciones de mínimos y máximos. Si la subpalabra está vacía se toma la forma nula.

Para $n$ procesos de Poisson de igual tasa $\epsilon^{-2}$, condicionalmente en la lista completa de tiempos hasta $T$ hay una palabra uniforme de longitud $m$ dada por la lista. La fórmula [(31) de O'Connell](https://arxiv.org/pdf/math/0203177v3#page=20) asigna a cada par admisible de cuadros de esa longitud probabilidad $n^{-m}$, pues la suma de los exponentes de las probabilidades de las letras es $m$. El cuadro de registro queda determinado por la sucesión de formas, colocando cada índice en la única casilla nueva. En consecuencia, dada toda la historia y los tiempos, el cuadro de inserción es uniforme entre los de la forma terminal.

Cada uno de esos cuadros corresponde a un único patrón entero entrelazado. Las casillas con letra $b$ forman una tira horizontal por la estricta separación vertical. A la inversa, el entrelazado permite rellenar por $b$ la diferencia de formas consecutivas, con una sola casilla nueva por columna como máximo, obteniendo las dos condiciones de orden. Los totales de letras individuales **no** se fijan en este condicionamiento. Si se fijaran, la uniforme en el politopo completo sería en general falsa. Aquí incluso al retener toda la trayectoria de formas y los tiempos, la ley de las filas menores sigue siendo la uniforme descrita.

### De malla a Lebesgue

Se fija $n$ y se hace $\epsilon\downarrow0$ a $T$ fijo. Los incrementos de la coordenada centrada $X_i^\epsilon(t)=\epsilon N_i(t)-t/\epsilon$ tienen media cero, varianza $h$ y cuarto momento $3h^2+\epsilon^2h$ en duración $h$. Doob en intervalos de longitud $h$ y la unión sobre $O(1+T/h)$ piezas acotan la probabilidad de oscilación mayor que una tolerancia fija por una constante de esa tolerancia y $T$ multiplicada por $h+\epsilon^2$, para $h$ pequeño. Dos puntos cercanos pueden exigir dos piezas. Las funciones características de los incrementos convergen a las gaussianas de varianza $h$. Hay convergencia conjunta a movimientos independientes, con límites continuos.

La transformación de una pareja es Lipschitz en norma máxima, con constante a lo sumo tres. Es homogénea para factores positivos y sumar la misma función a las dos entradas la añade a cada salida. Sobre procesos escalonados, el extremo en tiempo continuo recorre precisamente los valores de los prefijos. Esto da conjuntamente la trayectoria completa de formas centrada por $t/\epsilon$ y los patrones en $T$ centrados por $T/\epsilon$ en cada fila. El paso a las curvas continuas usa convergencia uniforme en una representación casi segura de la convergencia de Skorokhod. No hay que acotar las constantes Lipschitz al crecer $n$.

Para una sucesión de filas superiores reescaladas $\lambda^\epsilon\to\lambda$ con $\lambda_1>\dots>\lambda_n$, las $d=n(n-1)/2$ entradas libres viven en una retícula trasladada de paso $\epsilon$. El entrelazado garantiza no negatividad de las entradas enteras originales porque la última entrada superior original es no negativa. No quedan restricciones de congruencia. Los politopos están en una caja fija y el límite tiene volumen positivo al poder elegir sucesivamente valores intermedios estrictos. Para un test continuo acotado del patrón, la suma multiplicada por $\epsilon^d$ se escribe como integral constante en cubos de malla. Fuera de los hiperplanos de igualdad de los entrelazados límite convergen los indicadores y el integrando. La misma prueba con el test uno da el denominador. El cociente converge a la uniforme normalizada por volumen en el politopo límite.

La identidad discreta para un test de la trayectoria multiplicado por uno del patrón tiene en el segundo miembro la integral del test contra esa uniforme discreta a fila terminal dada. El primer miembro converge por convergencia conjunta. En el segundo basta realizar la convergencia de las trayectorias y usar la propiedad secuencial de los cocientes anterior, pues $W(T)$ es estrictamente decreciente casi seguramente. Convergencia dominada y clase monótona prueban la identidad condicional de N386. En particular no se invoca una continuidad abstracta de la operación de condicionar.

## 4. Remuestreo a tamaño finito

Para $0<t_0<T$, sea $\mathcal F$ la información de las líneas hasta $t_0$, sus líneas de índices al menos dos entre $t_0$ y $T$ y $W_1(T)$. En $[\eta,T]$ con $0<\eta<t_0$ la densidad de Dyson de N361 §2 tiene los factores de Vandermonde en $\eta,T$ y el indicador de orden. Concuerda con [O'Connell y Yor, teorema 7 y (34)–(37)](https://maths.ucd.ie/~noconnell/pubs/oy02.pdf#page=9) tras invertir el orden de la cámara. Las dos evaluaciones de Vandermonde quedan fijas en los datos exteriores. Para la línea superior en la ventana queda el puente libre de varianza uno condicionado a superar estrictamente la segunda línea. Tomando $\eta$ decreciente a cero se incluyen todas las evaluaciones del pasado mediante clase monótona.

Escribo $\mathcal W$ para la trayectoria completa hasta $T$ y $P$ para el patrón. Para tests acotados $F$ de la porción libre y $D$ del patrón, la sección anterior da
$$
 \mathbb E[F D(P)\mid\mathcal F]
 =\mathbb E[F\,k_D(W(T))\mid\mathcal F]
 =k_D(W(T))\,\mathbb E[F\mid\mathcal F],
$$
donde $k_D(W(T))=\mathbb E[D(P)\mid\mathcal W]$ es $\mathcal F$-medible. Se puede añadir simultáneamente una familia independiente de los movimientos en $[0,T]$. Esto justifica el remuestreo tras revelar estos datos. Revelar la trayectoria de patrones truncados durante toda la ventana sería otra operación, que no se usa.

Para las dos ramas de §5 de N386, $t_0=\hat l$, $T=\hat r$ y $\bar a<t_0$. A la derecha, por [DOV proposición 4.1](https://arxiv.org/pdf/1812.00309v7#page=23), se calcula el paso desde $\bar a$ entre posiciones extremas en $W$. El dato inicial en $l$ usa sólo el pasado hasta $t_0$. El último salto $2\to1$ posterior a $t_0$ deja, al restar la curva superior, un máximo sobre el premio hasta la segunda menos la primera en el instante del salto. Los saltos anteriores se recogen en la constante inicial, prolongando por la primera. El instante $t_0$ puede incluirse en ambos grupos.

Para $a<0$ los $p_b$ obtenidos desde $\bar a$ hasta cero en los movimientos originales son independientes de los datos positivos, simultáneamente para toda la lista. La composición en cero da $\max_b(p_b+L_{1b}(\hat y))$. El centrado suma a la diferencia $2a n^{1/3}$, negativo en este lado. Así el dato de entrada a la lectura inversa es $n^{1/6}m_1(T)+2a n^{1/3}$ y su obstáculo es $\mathcal A_2^n(u)+n^{1/6}m_2(\hat u)+2a n^{1/3}$. El último no necesita la primera curva dentro de la ventana. Toda la colección de hipógrafos y constantes está contenida en los datos admisibles anteriores. Como el conjunto de datos reducido retiene las puntas y la segunda línea, la propiedad de puente se conserva por la torre. La difusión en coordenadas de la ventana es $n^{1/3}2n^{-1/3}=2$.

## 5. Límite de los compactos, incluso con picos

Para la lista y la ventana fijas, los [teoremas 1.3](https://arxiv.org/pdf/1812.00309v7#page=3) y [2.1 de DOV](https://arxiv.org/pdf/1812.00309v7#page=15) dan tensión de la hoja restringida y de las líneas, con convergencia de cada marginal. La primera se obtiene del conjunto de movimientos bilaterales, la segunda del ordenamiento de su parte positiva. Los datos no tienen por qué ser independientes. En el índice de las líneas se usa la topología producto. Los compactos de marcas viven en el hiperespacio de compactos no vacíos del rectángulo con altura compactificada por $\arctan$. La compacidad de éste se puede comprobar mediante las funciones distancia como en N386. La formación del hipógrafo de una función continua en la ventana es medible, de hecho continua de la norma uniforme a la distancia de Hausdorff compactificada.

En una realización de convergencia casi segura por subsucesión, la curva base común y las constantes iniciales se identifican por continuidad. El límite del hipógrafo sigue cerrado hacia abajo, contiene la base de altura $-\infty$ y satisface
$$
                (u,b)\in K_a\ \Longrightarrow\ b\le S(a,u).
$$
En efecto, toda pareja límite es aproximada por parejas de los hipógrafos finitos, donde la desigualdad vale por la propia representación de máximo en la abscisa marcada. La convergencia uniforme de las alturas excluye $+\infty$. En particular el límite está acotado superiormente en toda la ventana.

La operación de cortar un compacto en una abscisa dada no es continua para la distancia de Hausdorff. Por ejemplo, un pico estrecho a la derecha de la abscisa puede converger a un pico exactamente en ella. El argumento de N386 evita esa dificultad. Para cada marca con $u$ en el recorrido hasta $y$ se tiene $b-H(u)\le M_a(u)\le M_a(y)$ por la monotonía heredada. Esto da la cota superior aun para un pico límite. Para la otra dirección, si $M_a(y)>c_a$, en cada aproximación suficientemente avanzada hay un maximizador $u_n$ del recorrido cerrado. Se extrae un límite de las parejas
$$
                    (u_n,M_a^n(y)+H^n(u_n)).
$$
El límite pertenece a $K_a$ y realiza exactamente $M_a(y)$. Si hay igualdad con $c_a$, la constante basta. Todo esto es determinista en la muestra de convergencia. Se pueden extraer los maximizadores para cada $y$ sin tomar una intersección no numerable de eventos aleatorios.

## 6. Gibbs después de pasar al límite

Considero un puente centrado de difusión dos en $[l,r]$, su cuerda entre puntas dadas y una curva inferior continua $g$ estrictamente separada de esas puntas. El evento de separación estricta tiene probabilidad positiva por soporte del puente. En detalle, se elige un recorrido continuo separado de $g$ con las puntas correctas, se aproxima por una poligonal con margen y se pide proximidad en los nodos interiores y pequeñas desviaciones de los puentes entre nodos.

Al cambiar las puntas y $g$ en norma uniforme se puede usar el mismo puente centrado. Una discontinuidad del indicador de separación sólo puede producirse si se toca $g$ sin cruzar. Al fijar las desviaciones de los dos puentes de las mitades, el valor normal en el centro multiplica una función triangular estrictamente positiva en el intervalo abierto. La separación de las puntas asegura que cualquier contacto sea interior. Dos coeficientes distintos no pueden dar ambos contacto sin cruce, pues al bajar el coeficiente se cruza en cualquier contacto interior del mayor. La normal central es independiente de las desviaciones fijadas y tiene densidad. De aquí la continuidad débil del núcleo de puente condicionado. Esta cuenta no supone regularidad de $g$ más allá de continuidad.

Se pasa a límite en el producto de un test continuo acotado de la curva y otro de todos los datos revelados, reemplazando el primero en el segundo miembro por su integral contra el núcleo. Hay separación en las puntas casi seguramente en la ley límite de Airy. Convergencia dominada y clase monótona dan el condicionamiento en las marcas y las líneas inferiores de la ventana. Se trata de una identidad integrada. La convergencia débil de medidas conjuntas por sí sola no garantizaría convergencia de las respectivas leyes condicionales.

Para extender a la recta distingo tres bloques. Escribo $D$ para los extremos y curvas inferiores en la ventana, $X$ para la primera curva interior y $Z$ para el exterior del ensamble canónico. En la ley canónica, $X$ y $Z$ son condicionalmente independientes dado $D$. Se sigue de Gibbs, bien por [Corwin y Hammond v2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12), bien pasando a límite la identidad de Dyson en intervalos mayores **sin** patrón y agotando la recta. El núcleo de $Z$ dados $D,X$ se puede tomar función de $D$ solamente. Al añadir $Z$ según este núcleo, independientemente de los demás datos dado $D$, se conserva la ley canónica y la identidad de puente con marcas. En particular se evita condicionar el patrón finito en el futuro de las líneas.

Tras revelar ahora la trayectoria exterior a una unión finita de intervalos abiertos disjuntos, bajo el puente libre las porciones interiores son puentes independientes. La exigencia de separación se factoriza en las restricciones de estas porciones y una condición ya fijada en el exterior. Por tanto la independencia condicional se mantiene con el orden impuesto en cada ventana.

## 7. Uso de la representación y límites del acoplamiento

Revisé [N340 §§7–10](potencia_matriz.md) y [N348 §§4–7](../alternativas/potencia_campo.md) en lo que toca a esta sustitución. Se fija el índice base antes del remuestreo. En la lista determinista de posiciones se incluyen todos los nodos necesarios y en la ventana todos los tramos que puede requerir una lista de exploración, no sólo los que se mostrarán en una realización. A cada escala hay finitos orígenes y se trabaja con una sola realización para todas las listas de esa base. La pertenencia a la lista seleccionada permanece como indicador dentro de la integral. No se aplica la identidad condicionando en que la lista haya sido seleccionada.

El exterior canónico del ensamble, el complemento del pasado para estimar fallos en la ley original y las prolongaciones auxiliares del perfil browniano de comparación cumplen funciones distintas. Para pagar fallos se puede completar la hoja dado el campo restringido a la lista y la ventana por su núcleo condicional. Esa información adicional se retira antes de remuestrear. No hay necesidad de identificar el exterior así sorteado de la hoja con la primera línea de la extensión canónica fuera de la ventana. Sería una exigencia extra que la construcción local no demuestra. La localización previa y la sustitución de salida de N340 §8.3 permiten limitar los valores verdaderos empleados a la ventana y usar las prolongaciones auxiliares en la comparación.

En el sentido correspondiente a cada origen, para $u$ anterior a $w$ con tramo exterior entre ellos se tiene
$$
 M_a(w)=\max\left(M_a(u),
            \sup_{(v,b)\in K_a,\ v\in[u,w]_{\rm rec}}(b-H(v))\right).
$$
El segundo término es exterior y el primero se inicia en el nivel absoluto $c_a$. Tomar el máximo con el mismo número es monótono y de Lipschitz uno. Así el error en una posición codificada en una punta no aumenta en los nodos exteriores posteriores hasta la siguiente ventana. Al copiar el valor de entrada omitiendo las actualizaciones de una componente, el error adicional se acota por la variación de $M_a$ en ella. El cruce da el mayorante por la variación de la diferencia de los dos orígenes extremos. Incluir la punta final en la copia y volver a emplearla al reiniciar el tramo exterior cerrado no perjudica esta cota. La orientación contraria sólo invierte el recorrido.

Dada una curva candidata $h$, una prueba superior del máximo equivale a una condición sobre $c_a$ y a $h(v)\ge b-e$ en todas las parejas relevantes de la marca. En un conector, el coeficiente de la punta interior es no negativo. Si es cero se decide el requisito en los datos exteriores. En otro caso se convierte en un piso de la punta. Puede tomarse el supremo de los pisos primero en los cerrados donde el coeficiente es al menos $1/m$ y después en $m$. Una exigencia infinita es imposible. El recorte de exigencias excesivas sigue siendo previo al desarrollo de las cajas de las puntas y se cobra sobre la verdadera altura en la pieza interior, como en N340 §9.2.

La existencia de una violación por margen al menos $1/m$ es cerrada al tomar testigos en el compacto de parejas con el tramo de lectura ya cerrado. Por tanto la prueba total es boreliana. A datos exteriores fijos, para imponer las desigualdades basta un conjunto numerable denso de **parejas ya restringidas al tramo**. Una malla densa sólo en la abscisa podría perder un pico aislado. Se conservan un piso y un techo de salida para obtener una prueba inicial de masa finita y se pasa a las pruebas numerables por continuidad desde arriba bajo [N293 §1](../alternativas/finito_barreras.md). Los signos de semirrecta de las cajas son los originales y no hay que excluir átomos del máximo. La uniformidad de la estimación de masas en el número de restricciones evita necesitar tasas de convergencia para las marcas. Se elimina el error de los aproximantes de máximos corridos y se mantiene el de cuantizar las variables efectivas.

## 8. Intentos finitos de refutación

Además de los argumentos anteriores hice tres comprobaciones distintas en aritmética entera o racional. Sus tamaños sirven para reproducir las búsquedas de errores de convención. Ninguna sustituye el argumento general.

* Enumeré las 21.845 palabras de longitudes cero a siete en el alfabeto $\{1,2,3,4\}$. Para cada una inserté por columnas desplazando la primera letra mayor o igual y registré la fila de la nueva casilla. Para cada $b=1,\ldots,4$ comparé la forma restringida con el resultado de los barridos de parejas sobre los conteos de las primeras $b$ letras, conservando los pasos nulos. En las 309 historias de registro se obtuvo una aparición por patrón y el número de patrones para cada fila superior $\lambda$ coincidió con $\prod_{i<j}(\lambda_i-\lambda_j+j-i)/(j-i)$. El máximo observado fue de 224 patrones en una historia.

* Para $n=2,\ldots,7$ generé 40 matrices por tamaño empezando desde la identidad y aplicando $n$ barridos de filas de arriba abajo, sumando a cada fila un múltiplo entero de su sucesora. Los coeficientes y después los $n$ valores del vector $P$ se sortearon uniformes en $\{1,\ldots,7\}$ con el generador de Python Random de semilla 20261215, en ese orden. Comparé los determinantes exactos para todo menor de bandera y todos los huecos entre sus extremos. También sustituí la última fila por su sucesora en cada tamaño $j<n$ y comprobé la identidad de los productos cruzados. Las 12.120 relaciones de bandera y los 840 signos de derivada fueron correctos.

* Para $n=2,3,4,5$ tomé seis ejemplos por tamaño, reiniciando una sola vez el generador al comienzo de esta prueba con la misma semilla. En cada ejemplo se sortearon primero las $n$ entradas de $p$ entre $-8$ y $8$, después las pendientes de tres intervalos unitarios en orden de tiempo y fila entre $-3$ y $3$, siempre con enteros uniformes e inclusivos. Calculé directamente el mejor premio de cada configuración inicial $B$ a cada configuración final $I\le B$, de igual cardinal y con desigualdad coordenada a coordenada. Al añadir un tramo lineal de longitud $h$, se maximiza sobre configuraciones $v$ con $I\le v\le B$ el premio previo hasta $v$ más $h$ por la suma de las pendientes en $v$. En efecto, sobre cada simplex lineal se alcanza un extremo con los saltos en las puntas. Para comparar con la recurrencia inversa tomé dentro de cada tramo todas las fracciones de denominador hasta $6n$, incluidas las puntas. Los valores de los logaritmos límite de los menores y numeradores son máximos de rectas con interceptos enteros y pendientes de módulo a lo sumo $3n$, lo que incluye todos sus quiebres en la malla indicada. En 10.932 abscisas y 34.296 actualizaciones de índices coincidieron la fórmula directa por menores y la lectura desde la derecha.

## 9. Versiones locales

Las horas de modificación corresponden a Santiago. El alcance de cada dependencia se indica en las secciones anteriores.

| Versión | Archivo | Modificación local | SHA-256 |
|---|---|---|---|
| N386 | [bilateral_finita.md](../alternativas/bilateral_finita.md) | 2026-12-15 06:40:03 | `d2ea1e3c4c1d61ca351a6e988bdd86fdcd58a5bc085bf35042410050a8c10f1e` |
| N361 | [trasladar_hoja.md](../alternativas/trasladar_hoja.md) | 2026-12-15 05:45:26 | `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4` |
| N340 | [potencia_matriz.md](potencia_matriz.md) | 2026-12-15 04:56:19 | `8a0facb39248921963f579d4d2cd68e24860e6ec1a0db993cc3f3fa1bca83f34` |
| N348 | [potencia_campo.md](../alternativas/potencia_campo.md) | 2026-12-15 05:13:37 | `e86719265f23ff2d8981572cef39c4f359c8e6d21dfc31bc196cc63f3a847ebc` |
| N293 | [finito_barreras.md](../alternativas/finito_barreras.md) | 2026-12-15 03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
