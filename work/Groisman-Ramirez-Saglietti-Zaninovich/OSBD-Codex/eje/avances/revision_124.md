# Revisión adversarial de [124] · Invariancia del déficit en la fibra de RSK

**13 de diciembre de 2026. Dictamen favorable a (1)–(7), a la extensión de entrada y a la consecuencia para [120, §3].** Revisé [124](124_invariancia_del_deficit_bajo_el_cambio_de_primera_linea.md), prefijo SHA-256 1ad62b6c014b26ef. No encontré una implicación inválida. Es una afirmación determinista sobre la lista común, válida incluso cuando se modifican instantes que antes estaban vacíos o se vacían instantes que antes tenían marca. El dato que se obtiene para [120] es el costo exacto truncado al nivel $f$. Conviene distinguirlo del costo aproximado al nivel $k$ en el tiempo $a_j$ de aquella nota.

## 1. Índices, inversión y propagación descendente

Sea $t$ el corte tras $t$ instantes y $\Delta V(t)=V(t)-V(t-1)$. Una contribución de la fila $i$ entre $s$ y $t$ toma los instantes $s+1,\ldots,t$. En la lista común se admite cero o una marca física de cada realización por instante. Se mantiene la misma lista al imponer restricciones. Por la última fila,
$$
 C_i(t)=\max_{s\le t}\big(C_{i-1}(s)+Y_i(t)-Y_i(s)\big).
$$
En particular $C_i\ge C_{i-1}$ y $0\le \Delta C_i\le1$. El máximo corrido $K_i$ sólo puede subir en un salto de $C_{i-1}$, en cuyo caso $Y_i$ no salta. Cada salto de $C_{i-1}$ o bien aumenta $K_i$ o bien aumenta $R_i$. De ahí $\Delta R_i\in\{0,1\}$. Las dos identidades útiles son
$$
 C_i-R_i=K_i+Q_i,\qquad Q_i=Y_i-R_i=C_i-C_{i-1}\ge0.
$$
Si el próximo aumento de $K_i$ después de $t$ es en $v$, se tenía $Q_i(v-1)=0$ por la unidad del salto y la integridad. Entonces $C_i(v-1)-R_i(v-1)=K_i(t)$. En ausencia de tal aumento se tiene $K_i(N)=K_i(t)$. Toda opción a la derecha de (1) es al menos $K_i(t)$, lo que prueba (1) incluso en $t=N$. Los terminales de $K_i$ se conocen por $K_i(N)=C_{i-1}(N)-R_i(N)$.

Por inducción, $B_{i-1}\le C_{i-1}$ implica
$$
 B_i(t)\le R_i(t)+\max_{s\le t}(C_{i-1}(s)-R_i(s))
          =R_i(t)+K_i(t)=C_{i-1}(t)\le C_i(t).
$$
Por tanto $G_i\ge0$ y se puede empezar en $G_k=0$. La monotonía de $K_i$ es suficiente para esta desigualdad.

Supóngase $C_{i-1}(t)<\widetilde C_{i-1}(t)$ para algún $i>k$. Como $R_i$ es común, $K_i(t)<\widetilde K_i(t)\le K_i(N)$. La opción terminal del primer mínimo está descartada. Para un minimizador $u\ge t$ se cumple
$$
 C_i(u)-R_i(u)=K_i(t)<\widetilde K_i(t)
                 \le\widetilde C_i(u)-R_i(u).
$$
El sistema menor en $i-1,t$ sigue siendo el menor en $i,u$. Además $K_i(u)=K_i(t)$ y $Q_i(u)=0$. En la fórmula de $B_i(u)$ se puede ensayar $t$, o prolongar el máximo de $B_i(t)$ por la misma fila. Con estas dos opciones,
$$
 \begin{aligned}
 G_i(u)&\le C_i(u)-R_i(u)+R_i(t)-B_{i-1}(t)=G_{i-1}(t),\\
 G_i(u)&\le K_i(t)+R_i(t)-B_i(t)\le G_i(t).
 \end{aligned}
$$
Esto da (4) sin comparar los $B$ de los dos sistemas.

Se desciende desde (2) con la afirmación de que en un desacuerdo la brecha **del perfil menor en ese punto** es $\ge b+2$. Si la desigualdad inicial está invertida se permutan los sistemas en ese paso. El razonamiento no requiere un orden global entre trayectorias. En $k$ un desacuerdo violaría $G_k=0$. Recuperado $C_k$, (1) determina sucesivamente $K_j$, $C_{j-1}=R_j+K_j$ y $Y_j=C_j-K_j$ para $j=k,\ldots,1$. Esta inversión da igualdad de todos los relojes iniciales, con sus tiempos.

A partir de aquí $B_i$ es común en todo nivel por su definición. En cualquier desacuerdo de $C_i(t)$ la brecha mayor es entonces al menos la menor. Para (5) falta el caso de desacuerdo en $C_{i-1}(t)$ con acuerdo en $C_i(t)$. La segunda desigualdad de (4) aplicada al testigo $u$ da $G_i(t)\ge b+2$ en el sistema menor en $i-1,t$. La otra brecha es igual por el acuerdo en $i,t$. Así las dos brechas de (5) están acotadas en el instante que hace falta para la propagación ascendente.

## 2. Prueba del costo de un cambio en (6)

Fijemos $i>k$ y llamemos $t_+,t_-$ a los dos cortes $t-1,t$ ordenados por déficit truncado estrictamente mayor y menor, respectivamente. No se presupone su orden temporal. En $t_-$ hay un óptimo con visitas y pérdida verdadera $h=d_i(t_-)\le b-1$. En $t_+$ tomamos un libre aunque el problema de visitas sea inviable. Compartir una marca en $k+1,\ldots,i$ permitiría llevar el prefijo con todas las visitas al corte $t_+$ y el otro a $t_-$. Se conserva la suma de pesos. Como el nuevo libre a $t_-$ pesa a lo sumo $C_i(t_-)$, el nuevo camino de visitas a $t_+$ pesaría al menos $C_i(t_+)-h$. Esto contradice tanto el déficit estrictamente mayor como la posible inviabilidad. Se concluye disjunción en marcas en las filas posteriores a $k$.

**Orden de duplicación.** Sustituimos la parte inicial por dos contadores $C_k$ con etiquetas $1,2$ y desplazamos las etiquetas físicas superiores a $k$ para quedar estrictamente por encima de $2$. En cada salto de $C_k$ insertamos el par $2,1$ en ese orden. Ninguna fila física restante tiene marca en ese instante. En la inserción débil de RSK se expulsa la primera letra estrictamente mayor que la que entra. Al comienzo de cada par no queda un $2$ en la primera fila. La entrada $2$ desplaza una letra superior si la hay, y la entrada $1$ desplaza al $2$. La primera fila tras el par queda como si hubiese entrado un solo $1$.

Por la recursión desde $C_k$ la primera longitud hasta una frontera de instantes es $C_i$. Los contadores de expulsiones de las etiquetas mayores son exactamente $R_{k+1},\ldots,R_i$. En efecto la cantidad de letras del último nivel presente en la primera fila es la diferencia entre las longitudes iniciales del nivel y su predecesor. Cada aumento del perfil anterior desplaza una de esas letras si hay alguna y se transmite si no queda ninguna. Es la misma alternativa entre $\Delta R$ y $\Delta K$ de §1. Se aplica sucesivamente al restringir a cada alfabeto inicial. En la palabra expulsada se agrega además una letra $2$ en cada salto de $C_k$. Cuando hay dos expulsiones en ese instante la mayor va antes que el $2$. Por ello una subsecuencia creciente débil puede usar a lo sumo una. Si usa la mayor, el corte desde las copias se puede hacer antes del instante, y si usa el $2$, después. El libre de la palabra expulsada cumple así la recursión de $B_i$ con un solo corte común. Por inserción es la segunda longitud del sistema duplicado. En el orden $1,2$ se perdería este argumento.

En cada uno de los dos caminos se reemplaza el prefijo hasta su cruce de $k$ por todos los saltos de una de las copias hasta ese cruce. Se asignan copias distintas a los dos caminos. Cada uno puede usar todos esos saltos y su parte posterior intacta. Los pesos no bajan y son disjuntos como posiciones de la palabra duplicada, aun si usan copias de un mismo instante. La suma es al menos
$$
 C_i(t)+C_i(t-1)-h\ \ge\ 2C_i(t)-b .
$$
Sólo se necesita la unidad de incremento del libre, en cualquier sentido del cambio del déficit. Ambos caminos están disponibles hasta $t$. Greene da $C_i(t)+B_i(t)\ge2C_i(t)-b$. Esto prueba (6), con la brecha del **instante final** $t$. En un intervalo donde $G_i>b$ se deduce constancia por cada par de cortes consecutivos.

## 3. Recursión y propagación ascendente

Para $i>k$ el problema con visitas satisface
$$
 C_{i,A}(t)=\max\{C_{i,A}(t-1)+\Delta Y_i(t),\ C_{i-1,A}(t)\}.
$$
Los términos son los cruces a la última fila anteriores a $t$ y el cruce exactamente en $t$. La resta desde $C_i(t)$ da los cargos $\Delta K_i(t)$ y $Q_i(t)$, ambos no negativos. Por ello truncar previamente cada déficit en $b$ preserva el mínimo final truncado, también cuando alguno de los dos términos originales vale $-\infty$. Se obtiene (7).

Para la variación de la brecha basta observar directamente
$$
 B_i(t)=\max\{B_i(t-1)+\Delta R_i(t),\ B_{i-1}(t)\}.
$$
Como $B_i(t-1)\ge B_{i-1}(t-1)$ y se empieza en $B_k=C_k$, por inducción $0\le\Delta B_i\le1$. Así $G_i(t)\ge G_i(t-1)-1$. La cota incluye los aumentos coincidentes de $C_k$ y alguno de los $R_j$.

En el nivel $k$ ya coinciden ambos problemas, por la igualdad de relojes. En $t=0$ las visitas tienen déficit truncado cero si $A$ es vacío y $b$ en otro caso. En la inducción por nivel y tiempo, si coinciden los coeficientes de (7) se usan los dos datos ya comunes. Si hay diferencia entre los coeficientes, hay un desacuerdo de $C_i(t)$ o de $C_{i-1}$ en $t$ o en $t-1$, pues $R_i$ está fijado. En los dos primeros casos §1 da brechas $\ge b+2$ en $t$. En el tercero, (5) da esa cota en $t-1$, luego ambas brechas en $t$ son $\ge b+1$. Por (6) ambos déficits se mantienen desde $t-1$. Esta es la razón precisa del margen de dos unidades en (2). Se prueba (3) en todas las combinaciones de cortes y niveles sin suponer un emparejamiento de los óptimos. Ningún paso restringe la elección de $A$ más allá de $A\subseteq\{1,\ldots,k\}$.

## 4. Entrada arbitraria, incluso un solo corte

Interpreto la extensión de §5 de la nota mediante
$$
 X_k(t)=C_k(t)-e(t),\qquad
 X_i(t)=\max_{0\le s\le t}
          \{C_k(s)-e(s)+L_{k+1:i}(s,t)\}\qquad(i>k),
$$
donde el libre del resto utiliza los instantes $s+1,\ldots,t$ y el corte de entrada se paga una sola vez. El dato $e$ es común en la lista común, entero no negativo o infinito. En particular $X_i\le C_i$. Si todos los pagos correspondientes son infinitos el máximo vale $-\infty$. No hace falta que $X_k$ sea creciente, no negativo ni de saltos unitarios.

Para (6), el menor déficit viene de un candidato con pago finito. Si se encuentra con el libre del otro corte en una marca del resto, su dato de entrada y el tramo hasta esa marca se trasladan juntos hasta el otro final. El instante de entrada es anterior a la marca común, por lo que sigue disponible aunque el nuevo final sea $t-1$. El prefijo libre original se conserva con la otra cola y el pago transferido se usa una vez, manteniendo la suma total. Se obtiene la misma contradicción que en §2. Al pasar a las dos copias, reemplazar $C_k(s)-e(s)$ por $C_k(s)$ sólo puede subir la suma. Por tanto vale (6). La integridad es la que asegura que el menor déficit truncado es $\le b-1$.

Al separar el último cruce sigue rigiendo $X_i(t)=\max\{X_i(t-1)+\Delta Y_i(t),X_{i-1}(t)\}$ para $i>k$, incluso en $i=k+1$ porque el segundo término paga la entrada exactamente en $t$. Las bases para los déficits son ahora $\min(b,e(t))$ en el nivel $k$ y $\min(b,e(0))$ en el instante cero para todo nivel. El resto de (7) y la inducción no cambian. Tomando $e=0$ en un corte y $+\infty$ en todos los demás se fuerza esa entrada. En particular la prueba no aplica (6) en $i=k$ para una función arbitraria, ni necesita hacerlo.

## 5. Consecuencia para la celda de [120]

En la fibra de [120, §3](120_traslacion_local_del_costo_en_una_cara.md) se mantienen los contadores expulsados con sus tiempos, los terminales, el exterior y las puntas de la primera línea. Para dos candidatas legales se ordena la unión finita de sus tiempos de salto y se pueden añadir los extremos de celda como instantes vacíos. La lista común conserva ambos lados de cada marca. Entre marcas la correspondencia de los perfiles para visitas es constante. El $G_k$ de [120, (4)] es aquí $G_f$ para el nivel de entrada $k$, por la composición de los máximos en $B_i$. Al comparar con la cuerda de [120], la primera función recuperada de (4) cambia a lo sumo en $H$ y la brecha en $2H$, por la no expansividad del ínfimo y del supremo al variar el perfil. Esta cuenta con la cuerda se hace en el dominio temporal completo de [120]. Sólo se discretizan las dos trayectorias legales.

Así [120, (5)] da $G_f>2H$ en toda la celda para las candidatas de distancia $\le H$ de la cuerda. Para $2H\ge b+2$ se cumple [124, (2)] porque fuera de ella las primeras líneas coinciden. Con $k=f-r$ se tiene $\max A\le f-4m<k$ en el rango de [120] y el margen requerido por $H=K_1\sqrt l$, $\sqrt l\asymp\ell^{0.807}$, $b=\lceil\ell^{0.00005}\rceil$. Por (3) el perfil entero
$$
                   z\longmapsto\min\{b,C(z)-C_A(z)\}
$$
es el mismo entre las candidatas, incluyendo el exterior, y por (6) es constante dentro de la celda. Comparar por parejas basta incluso en una fibra infinita. En la zona de [121, §3](121_suma_por_partes_en_el_reparto_de_saltos.md) se puede leer en el reparto central legal, simultáneamente para los grupos indicados, sin condicionar en la trayectoria verdadera. La constancia dentro de una celda se deduce para la celda que aprueba el test. En las demás se obtiene la igualdad entre realizaciones de esta fibra, sin concluir constancia temporal.

**Precisión sobre la sustitución de [120, §2].** El representante exacto en una celda buena se puede evaluar, por ejemplo, en su centro al nivel $f$. La proposición no identifica ese representante con el antiguo $g_j$ calculado al nivel $k$ en otro tiempo. Para distinguir las dos afirmaciones basta el ejemplo algebraico $k=1,f=2$, $A=\{1\}$, palabra $2,2,1$ seguida de nueve letras $2$ y luego instantes vacíos. En un intervalo vacío posterior se tiene $C_f=11$, $C_{f,A}=10$, $B_f=1$ y $G_f=10$. Con $H=2$, $b=1$ la cuerda es constante y se aprueba el test. El costo exacto es uno, mientras que el costo al nivel uno en cualquier corte desde la tercera letra vale cero. El ejemplo sólo concierne a la inferencia determinista y no contradice la estimación probabilística de [120, (3)]. La nueva regla permite prescindir de aquella aproximación en las celdas buenas. Los fallos del test y la comparación en las fajas conservan su tratamiento separado.

## 6. Búsqueda finita de objeciones

Ejecuté sin modificar [ensayo_inversion.py](ensayo_inversion.py), prefijo SHA-256 3e00bc8a6e1b99d7. Reproduje las cuatro cuentas de pares admitidos, $14046,203153,94749,109001$, sin diferencias detectadas a profundidad estrictamente menor que la brecha de la prueba. La ejecución por defecto usa cambios adyacentes. Al insertar un vacío en el origen y otro en la imagen, la expulsión queda en el mismo instante y la altura terminal de cada alfabeto inicial queda fijada por la primera fila de inserción terminal. El ensayo usa entradas tras saltos de la letra uno y el corte cero. El intervalo de la brecha incluye también los cortes contiguos al cambio. Ese ensayo no determina por sí solo el margen óptimo ni cubre entradas arbitrarias.

Hice además una comprobación independiente en memoria con todos los $5^8=390625$ sistemas de ocho instantes, cuatro etiquetas y el símbolo vacío. Los agrupé por la serie temporal de expulsiones de la primera fila y el contenido de esa fila terminal, equivalente a los terminales $C_i(N)$ por restricción al alfabeto inicial. Se obtuvieron 113465 fibras y 1863717 pares no ordenados distintos dentro de ellas. Para cada $k=1,2,3$ se calcularon las brechas por inserción en la palabra duplicada a cada nivel y tiempo. Sea $g$ el mínimo de las dos brechas de nivel $f$ en los instantes de desacuerdo de $C_f$. En los pares con $g\ge3$ verifiqué la igualdad de relojes hasta $k$, las cotas de brecha en los desacuerdos de ambos niveles contiguos y, para cada $i>k$, $0\le s\le t\le N$, la invariancia con corte único calculando directamente
$$
     \min\{g-2,\ C_i(t)-C_k(s)-L_{k+1:i}(s,t)\}
$$
por subsecuencias crecientes débiles del tramo físico. Comprobar el máximo tope $g-2$ cubre los menores por truncamiento. Hubo 28748 parejas con nivel $k$ admisible, equivalentes a 33954 elecciones si se cuenta cada $1\le b\le g-2$. No hubo un fallo. El argumento general de §§1–5 es independiente de estas verificaciones.
