# Corte libre y dos colas con etiquetas de visita

**14 de diciembre de 2026. Objetivo A.** Para la interacción de dos filas vecinas cambiamos el último máximo del problema privado por el del problema libre completo en un corte entre ellas. Las dos salidas libres son Poisson antes de escoger el máximo. Para leer las obligaciones de visita hay que conservar qué saltos de la salida corresponden a una marca de la propia fila. La inversión de [91, §1] da una construcción exacta con esos datos. Comprobamos por separado el cambio de ley en el máximo y el error de la aproximación física.

## 1. Las dos leyes

Sea $1<\mu\le2$. Todos los relojes se consideran como configuraciones bilaterales, con conteos de incrementos y ambos lados disponibles en cada salto. Las alturas definidas por sus incrementos admiten una constante vertical arbitraria. Denotamos por $\mathcal P_\mu$ la ley de [145, (4)] en **toda la recta** para las caras $A$ creciente y $C$ decreciente. La última época de máximo privado de $A+C$ se lee en $0-$ y en cero hay una caída de $C$. En cada semieje, orientado desde cero, el par
$$
  (P^-,Q^-)=(\# A,\# C)\ \text{en el pasado},\qquad
  (P^+,Q^+)=(\# C,\# A)\ \text{en el futuro}
$$
cuenta saltos en valor absoluto, excluyendo la marca añadida. Los pares son independientes y tienen respecto de dos relojes de tasa $\mu$ hasta cualquier tiempo $t$ la densidad
$$
             (1+P(t)-Q(t))\,{\bf1}_{\{\min_{[0,t]}(P-Q)\ge0\}} .    \tag{1}
$$
Completamos con dos filas interiores $N_1,N_2$ de tasa uno independientes de todo lo anterior y entre sí. Calculamos las ganancias por palabras de [145, (1)] sin acotar el dominio de las marcas interiores. Para cada subconjunto $I\subseteq\{1,2\}$ sea $G_I$ el supremo sobre las listas en orden creciente de tiempo y débilmente creciente de fila que usan las filas indicadas en $I$. La lista vacía con ganancia cero sólo está permitida para $I=\varnothing$. Escribimos
$$
       d_I=G_\varnothing-G_I,\qquad Z=d_1+d_2-d_{12}.
$$
Los subíndices de una o dos cifras designan los respectivos conjuntos.

En la segunda ley, $\mathcal Q_\mu$, tomamos dos nuevas caras $L$ creciente y $R$ decreciente con la misma regla (1), con caída de $R$ en cero. A partir de relojes auxiliares independientes $N'_1,N'_2$ de tasa uno formamos colas de dos clases.

- Desde el futuro hacia el pasado, $X$ sube en uno con $N'_1$ y baja en uno al cruzar un salto de $L$ si es positiva. Un salto de $L$ lleva etiqueta 1 si ocurre esta bajada estricta.
- Desde el pasado hacia el futuro, $Y$ sube en uno con $N'_2$ y baja en uno al cruzar una caída de $R$ si es positiva. La caída lleva etiqueta 2 si ocurre esta bajada estricta. Se incluye la de cero.

En ambos casos usamos la solución desde el infinito de ese lado, es decir el supremo de los excesos de llegadas auxiliares sobre las oportunidades de descenso en intervalos que terminan en el punto según la orientación, incluido el intervalo vacío. Para un corte $s$ pongamos
$$
 \begin{aligned}
   J(s)&=L(0-)+R(0-)-L(s)-R(s),\\
   l(s)&=\#\{\text{saltos de }L\text{ desde la última etiqueta 1 hasta }s\},\\
   r(s)&=\#\{\text{caídas de }R\text{ entre }s\text{ y la próxima etiqueta 2}\}.
 \end{aligned}
$$
Los conteos **excluyen** la marca etiquetada y usan en el corte el lado especificado. En particular $l$ se anula inmediatamente después de la etiqueta 1 y $r$ inmediatamente antes de la etiqueta 2. Definimos
$$
        d_I'=\inf_s\{J(s)+{\bf1}_{1\in I}l(s)+{\bf1}_{2\in I}r(s)\},
             \qquad Z'=d'_1+d'_2-d'_{12}.                          \tag{2}
$$

**Teorema.** Los extremos anteriores son finitos y se alcanzan casi seguramente. Se tiene
$$
    (d_1,d_2,d_{12})\ \text{en }\mathcal P_\mu
       \ \stackrel{\rm ley}=\ (d'_1,d'_2,d'_{12})\
                                      \text{en }\mathcal Q_\mu .   \tag{3}
$$
Existen $c,C>0$ absolutos con $\mathbb E_{\mathcal Q_\mu}\exp(c d'_{12})\le C$. Para $j(\ell)$ de [160, §1] y $\mu=1+\ell^{-1/2}$ se tiene
$$
          \boxed{\displaystyle
       j(\ell)=\ell^2\mathbb E_{\mathcal Q_\mu}Z'+O(\ell^{-4}).}     \tag{4}
$$
Se admite reemplazar $Z$ por cualquiera de sus dos partes tomando la misma parte en la definición de $j$.

## 2. Cuatro relojes en una recta sin ancla elegida

Tomemos primero $A,C$ por dos procesos de Poisson independientes de tasa $\mu$, sin (1) ni marca en cero, con los signos de §1. Añadimos $N_1,N_2$ como en la primera ley. Para un corte $s$, $L(s)$ es el mejor prefijo con cara inicial $A$ y uso libre de la fila 1 hasta $s$. Se puede no cobrar en la fila y quedar con $A(s)$. Así
$$
       L(s)=A(s)+X(s),\qquad
       X(s)=\sup_{u\le s}\{N_1((u,s])-(A(s)-A(u))\}.
$$
La fórmula está escrita en los lados derechos y se adapta por límites. Simétricamente $R(s)=C(s)+Y(s)$ para la fila 2 leída al revés. Los supremos se alcanzan por la deriva estricta, simultáneamente en todo compacto por finitud local. Para $X$ en tiempo creciente, las marcas de $N_1$ son nacimientos de tasa uno, las de $A$ son oportunidades de descenso de tasa $\mu$. Las subidas de $L$ son nacimientos y oportunidades sin uso. En el momento de cada $N_1$ el prefijo que obliga a usar la fila alcanza el libre, pues se agrega esa marca al máximo anterior. Entre esas marcas el obligado es constante. De ahí que la diferencia con el libre sea exactamente el número de saltos de $L$ posteriores a la última marca de $N_1$. Análogamente de derecha a izquierda para $R$ y $N_2$.

La cola desde el pasado es estacionaria por traslación, con distribución $\pi_a=(1-q)q^a$ para $a\ge0$, $q=1/\mu$, por balance de las tasas de nacimiento y descenso. Reconociendo también los pasos sin cambio en cero, la prueba de [91, §1] por inversión de trayectorias muestra que el reloj de $L$ y el de descensos estrictos de $X$ en tiempo original son dos Poisson independientes de tasas $\mu$ y uno. En tiempo invertido son precisamente las oportunidades de descenso y los nacimientos. La cola invertida es la solución desde el infinito con esos relojes. En efecto al prolongar el intervalo hacia el infinito se olvida el estado terminal, por la ley fuerte del exceso neto de oportunidades y porque en tiempos enteros la cola estacionaria es sublineal casi seguramente por su cola geométrica. Las marcas $N_1$ quedan exactamente en los saltos etiquetados de $L$. Todo esto vale en la otra orientación para $R$. Las dos construcciones son independientes entre sí.

Para un $H>0$ sea $V_I(H)$ el máximo en los cortes $s\in[-H,H]$ de
$$
               L(s)+R(s)-{\bf1}_{1\in I}l(s)-{\bf1}_{2\in I}r(s).  \tag{5}
$$
Los prefijos y sufijos de este cálculo siguen viendo toda su semirrecta. Consideraremos el vector de pérdidas $V_\varnothing(H)-V_I(H)$. La expresión es válida tanto si se generan las entradas como si se generan las salidas y los dos relojes auxiliares. Al quitar la restricción del corte, en cualquier ambiente con máximos localizados de la primera ley, la concatenación en un corte entre las dos filas da exactamente las ganancias de §1, sumándoles $\max(A+C)$, porque toda lista admite tal corte y las dos partes pueden optimizarse separadamente.

## 3. Ley vista desde la última caída

Para dos relojes independientes de tasa $\mu$ con signos opuestos restringimos la suma a $[-H,H]$. Si el máximo no se alcanza al extremo derecho, su última época es justo antes de una caída. Si se alcanza al extremo derecho, la probabilidad es $s_0(2H)$, donde $s_j(t)$ es la probabilidad de que la diferencia simétrica de dos relojes, iniciada en $j\ge0$, permanezca no negativa hasta $t$.

Escribiendo $p_t$ para la masa de la diferencia iniciada en cero, por reflexión
$$
      s_j(t)=\sum_{k=-j}^{j+1}p_t(k),\qquad
      s_0(t)\asymp(1+t)^{-1/2},\qquad
        s_j(t)/s_0(t)\to j+1
$$
a $j$ fijo. En efecto $p_t(k)$ es el coeficiente de Fourier de $\exp(-2\mu t(1-\cos u))$, de módulo $\le C/\sqrt{1+t}$, y el cambio $v=u\sqrt t$ da $\sqrt t\,p_t(k)\to(4\pi\mu)^{-1/2}$ por dominación gaussiana. Al marcar la última caída por Mecke, la densidad de su posición $x$ es $\mu s_0(H+x)s_0(H-x)$ en el interior. Las dos mitades desde allí hasta los extremos son independientes, condicionadas a orden débil durante sus longitudes respectivas, con la caída añadida en cero en las coordenadas trasladadas. La unidad de la caída es precisamente la que permite usar el orden débil en el futuro. Los relojes independientes de la pareja elegida conservan su ley a ambos lados. Las dos longitudes divergen en probabilidad por la cota para $s_0$.

El par ordenado por duración $t$ converge en variación total en cada prefijo fijo a (1). En efecto su densidad en el prefijo de largo $a$ es $\mathbf1_{\rm orden}s_{P(a)-Q(a)}(t-a)/s_0(t)$, que converge puntualmente a la densidad (1), de masa uno. Tenemos además, en el intervalo entero de duración $t$, la cota uniforme
$$
         \Pr(E\mid\text{orden hasta }t)
                               \le C\sqrt{\Pr_{(1)}(E)} .          \tag{6}
$$
La densidad respecto de (1) es $1/((1+P(t)-Q(t))s_0(t))$. Su segundo momento es acotado. En efecto, bajo (1) la masa de la brecha estricta $k=1+P(t)-Q(t)$ es $\le C k^2(1+t)^{-3/2}$ por [12, §3], de modo que $\mathbb E_{(1)} k^{-2}\le C/(1+t)$ separando en $k=\sqrt{1+t}$. Lo mismo sirve en producto para las dos mitades y con relojes auxiliares independientes. Más allá de los extremos se conservan procesos de incrementos ordinarios independientes.

Aplicamos este cálculo una vez a $A,C$ y otra a $L,R$, **cada vez en la ley sin ancla** de §2. Para el segundo uso, los auxiliares que quedan independientes son $N'_1,N'_2$ porque la inversión se hizo antes de condicionar. Falta comprobar que (5), que incluye colas desde el infinito y un corte elegido por optimización, pasa a los límites descritos.

## 4. Localización en ambas leyes

Escribimos $D=(\mu-1)^{-1}\ge1$. Enumeramos las estimaciones usadas para el paso de límite, incluyendo la dependencia en $D$ donde hará falta.

**Incrementos y colas.** En un intervalo de longitud $s$ de un semieje bajo (1), la densidad de los incrementos dado el estado en su inicio es a lo sumo $1+\#P+\#Q$ en el intervalo, por cociente de los pesos. En un intervalo que cruza el ancla se multiplica una cota de cada mitad. Se añade a lo sumo una marca determinista en cero. Esto permite usar las colas exponenciales ordinarias de Poisson con una pérdida polinómica en $1+s$, por Cauchy–Schwarz. Si se trabaja con (6), se puede primero hacer esta estimación en la ley (1) hasta los extremos, continuada de manera ordinaria más allá, y aplicar luego (6) a toda la configuración. Las mismas cotas, con posibles cambios de constantes y exponentes, valen uniformemente en los extremos.

En particular, en cada intervalo unitario de extremos enteros, para cualquiera de las colas de §2 vistas desde la ley privada o de §1 desde la segunda ley, se cumple
$$
 \Pr\{\sup\text{ de la cola}>b\}\le C D^C e^{-d b/D},\qquad b\ge0.  \tag{7}
$$
Para verlo, mayoramos cada exceso de nacimientos sobre oportunidades en una longitud entre $m$ y $m+1$ por los nacimientos en un intervalo determinista de longitud $\le m+3$ menos las oportunidades en un intervalo contenido de longitud $\ge(m-2)^+$. Se puede hacer a la vez para todos los cortes de la unidad, en cualquiera de las dos orientaciones. En la ley ordinaria el momento exponencial a parámetro $\alpha/D$, con $\alpha>0$ pequeño fijo, queda $\le C\exp(-d m/D^2)$ por la fórmula de Poisson. Las pérdidas anteriores y la suma en $m\ge0$ dan (7). Si se exige $m\ge m_0$, queda además un factor $e^{-d' m_0/D^2}$ reduciendo el exponente. En particular para $D$ fijo las colas en compactos se construyen a partir de intervalos deterministas finitos con error de probabilidad tendiente a cero. Se alcanza su supremo.

**Etiquetas.** En la primera ley se encuentran marcas $N_1$ a izquierda y $N_2$ a derecha a distancia de cola exponencial. En la segunda ley, si faltan etiquetas 1 en el intervalo de longitud $b$ inmediatamente anterior al corte cero, o no hay salto de $L$ en la primera mitad cronológica o no hay nacimiento $N'_1$ en la segunda. En efecto un nacimiento debe provocar una bajada al encontrar una oportunidad en el recorrido inverso, si aún no hubo una. La misma observación vale para las etiquetas 2 posteriores a cero, prescindiendo de la posible etiqueta de cero. Por (1) y las cotas de incrementos, ambas excepciones cuestan $C e^{-d b}$ con constantes absolutas. El argumento sirve en cualquier intervalo fijo y con (6). Por el conteo de saltos en esos intervalos, $l(0-)+r(0-)$ en la segunda ley tiene cola exponencial uniforme. En la primera ley, la cantidad de saltos de $L$ desde la última marca de $N_1$ es a lo sumo el número de saltos de $A$ en el mismo intervalo, y análogamente del otro lado para $C$. Así también allí el costo de imponer las dos visitas en el corte $0-$ tiene cola exponencial. En ambas leyes para leer las pérdidas de (5) en un compacto de cortes basta conocer los relojes en una ampliación finita, con error arbitrariamente pequeño a $D$ fijo por (7), la cota de longitudes y la búsqueda de las etiquetas extremas.

**Retornos.** Bajo (1) la brecha estricta $k=1+P-Q$ satisface
$$
                 \Pr\{\inf_{s\ge U} k(s)\le b\}
                              \le C b/\sqrt{1+U},\qquad b\ge1 .     \tag{8}
$$
En efecto $1/k$ es supermartingala no negativa por el cambio de ley con muerte, de media $s_0(U)$ en $U$. Se aplica la desigualdad maximal desde $U$. En intervalos truncados con (6) se toma la raíz de esta cota y se limita el retorno al extremo correspondiente.

Para la ley de las salidas el déficit libre en cada corte es exactamente $J$, que difiere en a lo sumo uno de la brecha estricta de su lado. En (5) cualquier optimizador tiene $J\le l(0-)+r(0-)$. Con (8) y la cota de etiquetas obtenemos ajuste de todos los cortes candidatos, también en los intervalos truncados con (6). En la ley privada el déficit de $A+C$ difiere en a lo sumo uno de la brecha estricta y al pasar a $L+R$ se gana $X+Y$. En una corona $u\le |s|\le2u$, $u\ge2$, salvo probabilidad $C_A u^{-A}$, simultáneamente
$$
       X(s)+Y(s)+l(0-)+r(0-)\le C_A D \log(2+Du),
$$
por (7), unión y la cota de etiquetas. Así en esta ley un corte que compite con el de cero en esa corona exige el retorno de la brecha al nivel $1+C_A D\log(2+Du)$. Sumando (8) en coronas diádicas, la probabilidad de que haya algún tal corte con $|s|\ge U$ es
$$
                 \le C D\log(2+DU)/\sqrt U \qquad(U\ge2)            \tag{9}
$$
en la ley privada, y tiende a cero también en los intervalos truncados con (6) a $D$ fijo. Para esta última afirmación basta sumar las raíces de las cotas por corona. Todas las cotas incluyen los dos lados de las marcas.

En consecuencia, (5) centrada por su primer máximo libre se puede calcular con probabilidad arbitrariamente alta en una ventana fija de relojes alrededor de la caída elegida al hacer $H\to\infty$, para cada $D$ fijo. En la primera ley se puede restar $A(0-)+C(0-)$ antes de calcular las diferencias y en la segunda, $L(0-)+R(0-)$. Así no se necesita conocer los niveles absolutos desde el exterior. El paso al límite en la ventana fija por §3 y luego su ampliación identifican las dos leyes de las pérdidas como el límite del mismo vector de §2. Los extremos en las leyes infinitas se alcanzan por las mismas cotas y la finitud local, incluidas las listas que realizan los prefijos y sufijos. Esto prueba (3). Por (2), $d'_{12}\le l(0-)+r(0-)$ y se obtiene el momento exponencial.

## 5. Paso a la caja física

Usamos $D=\sqrt\ell$, $U=\ell^{20}$ y $V=\ell^{40}$. En $[-U,U]$ alrededor del último máximo privado calculamos $Z$ de §1 con listas interiores restringidas a dicha ventana. En su imposibilidad le damos cero y en todos los casos truncamos el resultado al intervalo $[-\ell^{1/4},\ell^{1/4}]$. Es un test de los incrementos de ambas caras y de los relojes interiores.

En la caja de $\lceil\ell^{120}\rceil$ filas de [160], el argumento de localización de [145, §2] se aplica a los cuatro problemas que componen $Z$. En efecto cada óptimo con visitas exigidas tiene déficit polilogarítmico por [127, §2]. Uno que use las filas interiores ocupa allí a lo sumo tiempo $K\ell$, con $K$ polilogarítmico. Su proyección al privado crea un cruce a déficit $\le K\sqrt\ell$. La probabilidad de necesitar un cruce a distancia $\ge U/2$ es $\le K\sqrt{\ell/U}+O_A(\ell^{-A})$ por [119, (1)] con test uno, incluyendo la regularidad y los márgenes de [145]. Si ninguna de esas excepciones ocurre, las listas interiores de los cuatro problemas quedan en la ventana. El libre privado mismo se conserva. El truncamiento del módulo del resultado se activa con probabilidad menor que cualquier potencia inversa por [127], con momentos crudos polinómicos para los fallos. Se trunca primero la interacción de la raíz completa usando [127] y después se comparan los dos valores truncados. El costo en media de sustituir el resultado en la raíz por el test es pues $O(\ell^{-8})$. La desintegración por las dos caras en [145, §2] da para la ley del test, antes de multiplicar por su tope, un error de variación total a lo sumo
$$
               K\sqrt V/s_{\lceil\ell^{120}\rceil-2}
                        +K\sqrt{U/V}+O_A(\ell^{-A})
                              =O_\epsilon(\ell^{-10+\epsilon}).
$$
Aquí $s_m$ tiene la convención de [145]. Pasamos así al test en la primera ley.

Queda retirar su ventana en la recta. Por (9) basta considerar cortes $|s|\le U/2$ salvo probabilidad $O_\epsilon(\ell^{-19/2+\epsilon})$. En todos estos cortes, para calcular los prefijos y sufijos, libres u obligados, bastan marcas de $[-U,U]$ salvo fallo menor que cualquier potencia inversa. En efecto en cada unidad hay una marca anterior de la fila 1 y una posterior de la fila 2 a distancia $\le\log^2 U$ salvo esos fallos, y los conteos exteriores en tales distancias son $\le C\log^2 U$. Por tanto un prefijo obligado vale al menos $A(s)-C\log^2 U$ y el sufijo análogo al menos $C(s)-C_1\log^2 U$, escribiendo $C(s)$ para la cara. Un prefijo iniciado en una marca de la fila 1 a distancia $\ge U/2$ sólo puede competir si el exceso de nacimientos sobre oportunidades en algún intervalo de esa longitud o mayor es $\ge -C_2\log^2 U$. La prueba de (7) con $m_0=\lfloor U/2\rfloor-1$ da, aun tras multiplicar por $O(U)$, fallo menor que toda potencia, por el factor $e^{-d' m_0/D^2}$ frente a $e^{C_3\log^2 U/D}$. Igual para el sufijo.

Acotar $|Z|$ por $d_{12}$ usa $0\le d_i\le d_{12}$ para ambos índices. El momento exponencial probado por (3) paga el truncamiento en la recta. El error del test ya truncado se paga contra dos veces su tope. En total el error antes del factor $\ell^2$ es $O(\ell^{-8})$, más que suficiente para (4). Todos los recortes permiten también tomar las partes de cada signo. $\square$
