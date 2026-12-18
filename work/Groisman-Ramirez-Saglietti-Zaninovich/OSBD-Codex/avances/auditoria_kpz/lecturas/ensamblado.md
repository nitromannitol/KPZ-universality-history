# Segunda lectura interna del ensamblado de OSBD

14 de diciembre de 2026, Santiago de Chile. Revisé las versiones N153, N156, N007 y N008 por encargo de la auditoría. Las líneas corresponden a los archivos fuente, contando las vacías. Al final figuran los sellos verificados en disco.

**Dictamen.** Verifiqué la implicación que lleva desde los enunciados de N068, N076, N073, N145 y N151, con las convenciones de equilibrio y dualidad de forma, hasta las hipótesis de N002 para el candidato. Verifiqué también (Tubos) para la referencia y la aplicación del resultado de comparación y de la caracterización hasta la sección Airy y GUE. No encuentro brecha sustantiva en ese tramo. Las dos precisiones de lectura de N153 L41 y L52 figuran abajo. Doy por concedidas las pruebas de los insumos anteriores, la comparación abstracta de N002–N004 y la inversión de N005. Esta lectura revisa su enlace y coteja las citas externas empleadas. No dictamina de nuevo sobre todos sus antecesores.

## 1. Ley de muestreo y cambio de escala

En N017 L5–22 los premios cuentan $(a,b]$, con la posición posterior a cada marca y una sola asignación en los cortes. Se compone con $H$, de valor $-\infty$ sin acceso. El valor $H^+$ pone cero antes de corregir el precio. Para la entrada ordinaria a pendiente $z$ uso los gradientes estacionarios de N019 L5–18, 28 y 67, observados a tiempo determinista e independientes del futuro. La media del gradiente es $z$ y el avance medio de altura en cada fila durante $w$ es $wv(z)$. El ancla inicial puede fijarse en cero. Los gradientes son estacionarios, el nivel absoluto evoluciona. El mínimo de N017 L33–36 y las inversas de N030 L198–204 identifican $r=-G'(c)$ y permiten pasar de compactos interiores de direcciones a compactos interiores de pendientes y viceversa.

Fijo $K\Subset\operatorname{int}K_1\Subset\operatorname{int}K_2\Subset I$, con intervalos ampliados. Todo precio y toda lista de puntos son deterministas salvo elección aleatoria expresamente restringida por una cota simultánea. N151 L55–72 da el segundo orden continuo positivo y (CU). Para $r\in K_1$ y $h$ pequeño, $2\kappa h\le w_h(r)\le 2K_*h$ con los extremos de $v''$ en $K_2$. Por N068 L31–45, para $T$ grande
$$
 B_T^3/T=B_T w_{1/B_T}(r)
        =\int_{-1}^1 v''(r+s/B_T)\,ds\ \longrightarrow\ 2v''(r)
$$
uniformemente. Sólo hacen falta las cotas bilaterales. La prolongación constante bajo el umbral justifica N153 L5–11 para todo $T\ge0$.

* **N153 L13–27.** En N062 L3–12 el tránsito termina en $\lfloor c_z w\rfloor$. Por traslación y N068 L47–52 su norma $p$ es $O_p((1+w)^{1/3})$, donde el subíndice indica dependencia de la constante. El incremento espacial centrado tiene norma $\le C_p\sqrt{|j-i|}$ por N055 L3–9. También se puede obtener esa cota a grandes distancias de los momentos de N145 L42–49 sobre el perfil de N055 L63–68, por extracción de precios. La triangular en la llegada del tránsito cuesta $\sqrt{|j-i-\lfloor c_z w\rfloor|}\le\sqrt{1+|j-i-c_z w|}$ en la misma evolución.
* **N153 L29–35.** La cola de N068 L52, para todos los óptimos a una fila determinista dada, se integra a orden $q>p$. En unidades de $T^{2/3}$ sólo cuesta una constante cambiar $j-cT$ por $j-\lfloor cT\rfloor$. Sirve para cada destino de una lista fija por unión. No se toma un supremo sobre los destinos de una ventana.
* **N153 L37–48.** En N076 L3–11 y 51–60 sí está dentro de la norma el máximo de parejas. Se agranda $D$ por un factor fijo al convertir $T^{2/3}$ a $R_T$ y se divide $B_T$ por $T^{1/3}$ para $T\ge1$. La traslación común de filas es entera. Conviene conservar expresamente $D\ge1$ de N076 L5 o dar valor cero al máximo de módulos sobre la ventana vacía. Con $T=1,c=1/2,D=1/4$ falta todo entero en la ventana de salida. En las aplicaciones se toma $D\ge1$.

## 2. Campo, tiempos reales e interpolación

N073 L3–27, 54–88, N153 L50–54 y N156 L5–26. Defino $a_T=\sigma(r)$ y $b_T=\tau(r)$. Ambos y sus inversas están acotados por N145 L24–49 y N151 L55–72. La positividad de $\chi$ está explícita también en N144 L11–20. Se cumple $\chi\tau/\sigma^2=2$ y $\tau^2/(2\sigma v'')=1$. Con $\alpha_T=B_T/(a_T T^{1/3})$ y $\delta_T=b_TT^{2/3}/R_T$ se tiene la igualdad exacta
$$
 A_T(x,s;y,t)=\alpha_T U_T^+(\delta_T x,s;\delta_T y,t).
$$
También vale para el crudo al quitar ambos pisos de acceso. Los factores y sus inversas están acotados para $T\ge1$. Los compactos de $s<t$ entran en cajas fijas con ancho temporal positivo mínimo. Se mantienen la cota exponencial de fallo, el módulo de (Cuatro) y los momentos del supremo finito.

Para fijar toda convención pongo $\lambda_T=2^{-\lfloor(\log_2 T)/10\rfloor}$, $q=(x,s,y,t)$, $m=\lfloor q/\lambda_T\rfloor$ por coordenadas y $\xi=q/\lambda_T-m$. Con $A_T^0$ igual al campo finito en $s<t$ y a cero en $s\ge t$, la interpolación es
$$
 \widetilde A_T(q)=
 \sum_{e\in\{0,1\}^4} A_T^0(\lambda_T(m+e))
   \prod_{i:e_i=1}\xi_i\prod_{i:e_i=0}(1-\xi_i).
$$
Es continua en las caras. En un compacto interior y $T$ grande todos los vértices quedan en una ampliación interior. No se necesita interpolar primero en la malla de las unidades propias. El módulo a radio $(1\vee\delta_T)\lambda_T$ y Hölder en el fallo dan
$$
 \left\|\sup_C|\widetilde A_T-A_T|\right\|_p \le C_{C,p}T^{-\theta/80}.
$$
Éste es el alcance de la tasa de N153 L52. La distancia al crudo con $-\infty$ sólo se aproxima en probabilidad. En el punto $(0,0;0,1)$, si $\lfloor cT\rfloor\ge1$, la ausencia total de marcas en la fila final ya da distancia infinita con probabilidad positiva. Tampoco se necesita la tasa $T^{-1/40}$ de otra ruta.

La geometría de N073 L70–88 se conserva. El desplazamiento común $(a,b)$ en espacio y tiempo exige trasladar los relojes por $Tb$ y las filas por $\lfloor b_TT^{2/3}a+cTb\rfloor$. El error máximo de una fila se absorbe en el módulo a radio $O(T^{-2/3})$. Para intervalos deterministas de interiores disjuntos las evaluaciones finitas crudas con piso son independientes entre grupos por la convención $(a,b]$. La aproximación permite pasar la factorización contra tests continuos acotados a cada lista. La continuidad da los campos restringidos mediante familias densas numerables. Una malla temporal que atraviesa un corte no autoriza a declarar independientes las interpolaciones finitas.

Al cortar en $u$, $z\mapsto\lfloor cTu+b_T T^{2/3}z\rfloor$ recorre todas las filas. Los centrados se suman exactamente en la misma fila. El mayorante penalizado de N073 L79–86 pasa a $\alpha_T V_T-d\alpha_T\delta_T|z|$ con pendiente separada de cero. Frente al competidor accesible $z=0$ se puede por tanto encerrar el máximo simultáneo en un radio determinista con error arbitrariamente pequeño en un compacto exterior. Sólo después se pasa al máximo continuo restringido y se agota el dominio como en N073 L88. No se ha compuesto con $H^+$.

Dada cualquier sucesión $T\to\infty$, $r_T\in K$, extraigo $r_T\to r_*$ y $\widetilde A_T\Rightarrow A$. Para cada $d>0$ fijo, con **el mismo** $r_T$ en $S=Td$, la escala de N156 L24 resulta de
$$
 A_{S,r_T}(x,s;y,t)=d^{-1/3} A_{T,r_T}(d^{2/3}x,ds;d^{2/3}y,dt).
$$
Es una identidad de campos antes de interpolar, incluso para tiempos negativos. Las dos interpolaciones se aproximan sobre compactos por los dos errores, el segundo multiplicado por $d^{-1/3}$. Las nuevas leyes tienen como límite el campo completo $P$ de N156 L24. La uniformidad en $d$ que se usará es de constantes **después** del límite a $d$ fijo. Ni $d=1/T$ ni autosimilitud de $A$ son insumos.

## 3. Parábola y equilibrio

**N156 L28–43 hacia N002 L15–21.** Fijados $a,b$, $m=b-a$ y $x=a+x_0,y=b+y_0$ en el cuadrado, la nueva velocidad $c+\tau m S^{-1/3}$ pertenece a $v'(K_1)$ eventualmente, por el margen de $K$. El teorema del valor medio y la continuidad uniforme dan $\lambda=\widehat r-r=\tau m S^{-1/3}/v''(r)+o(S^{-1/3})$. Escribo $j-i=cS+\tau S^{2/3}(m+y_0-x_0)+e$ con $|e|\le1$. Cambiar del premio a $\widehat r$ al premio a $r$ suma, en unidades de altura,
$$
 \frac{S v''(r)\lambda^2/2-\lambda\tau S^{2/3}(m+y_0-x_0)
             -\lambda e+o(S\lambda^2)}{\sigma S^{1/3}}
 =m^2-2m(m+y_0-x_0)+o(1).
$$
Para $m=0$ el cambio es cero. Al agregar $(x-y)^2$ sólo queda $(y_0-x_0)^2+o(1)$. La traslación común por $-\lfloor\tau S^{2/3}a\rfloor$ deja a ambas filas a distancia $\le\tau S^{2/3}+1$ de sus respectivos centros $0,Sv'(\widehat r)$. El orden $p$ del supremo corregido se controla con (Puente-E) con un solo ancho independiente de $a,b,d$. Al pasar al límite se trunca el momento, se usa la proximidad en probabilidad a la interpolación y se elimina el corte por monotonía. La constante final es común aunque el umbral de $S$ dependa del cuadrado. Sería falso desplazar el centro para todos los $m$ a $S$ fijo, pues saldríamos de las velocidades admisibles. Repitiendo con $de$ en vez de $d$, $e>0$, y trasladando en tiempo, resulta (Par) en toda duración del campo $P$.

**N156 L45–75 hacia N002 L22–26.** Sea $\Delta=r'-r=-2u\sigma/(\tau S^{1/3})$, $|u|\le1$, y $L_S=\tau S^{2/3}$. Elijo la entrada ordinaria independiente de los relojes futuros. Para $n=\lfloor L_S\rfloor$ su componente aleatoria en $F_S$ es exactamente
$$
 \frac{\sqrt n}{\sigma S^{1/3}}B_n^{r'}(L_S x/n)
$$
con interpolación lineal. La componente afín es $+2ux$. N145 L4–10 y 42–49 cubre enteros arbitrarios divergentes y pendientes móviles, incluso si algún entero se repite. También puede extraerse una subsucesión con enteros estrictamente crecientes de cada testigo de fallo. Así la varianza por unidad del límite es $2$. Independencia conjunta de la entrada y de la sección del campo se comprueba en pares de puntos densos con los premios finitos crudos de $(0,S]$, y se pasa por ajuste y continuidad. No hace falta independencia de la entrada con todo el campo pasado.

Para cada destino fijo $j=\lfloor cS+L_S y\rfloor$ en una lista acotada, $|j-Sc_{r'}|\le C S^{2/3}$ por (CU). N153 L29–35 a **precio $r'$** y unión acotan por $C_{p,\mathrm{lista}}M^{-p}$ el fallo del recorte $|i|\le L_SM$ para todos los ganadores. La igualdad variacional de N156 L60–63 usa $H$ con acceso. En $[-M,M]$ los valores sobre la malla de orígenes pueden sustituirse por los de las interpolaciones en el éxito y el paso máximo es $1/L_S$. La continuidad uniforme en probabilidad en ese compacto permite tomar el máximo sobre todo el intervalo. Para eliminar $M$ en el límite basta N002 L46–55 hasta la frase del recorte. Se suman cajas con peso de potencia $1/4$ y orden mayor que ocho, se agrega el crecimiento browniano de potencia $3/4$ y domina la parábola negativa. Este paso es anterior a (Est). No debe usarse (Salida) de N002 L55–60 para demostrar (Est).

Al tiempo $S$, las diferencias $V_S(y)-V_S(0)$ tienen el mismo cálculo de perfil inicial con el ancla $\lfloor cS\rfloor$. El desfase de a lo sumo una fila cuesta $O(S^{-1/3})$ en cada norma fija por (Momentos-E). La salida tiene pues los incrementos de $\beta+2u\,\mathrm{id}$ como ley conjunta. Para el nivel uso
$$
 V_S(y)=\frac{Y_{r'}(j,S)-Y_{r'}(0,0)}{\sigma S^{1/3}}
     +\frac{S[v(r')-v(r)-c\Delta]-\Delta(j-cS)}{\sigma S^{1/3}}.
$$
El primer término está centrado y tiene normas acotadas por N153 L22–27. El segundo es acotado para $y$ acotado. Aun sin importar la fórmula de corriente de N019, el tránsito medio corregido coincide con el avance medio corregido en una fila por la media del gradiente. Es aditivo en el tiempo por estacionariedad y sublineal por (Momentos-E), luego es cero al considerar múltiplos enteros de cada duración. En $y=0$ el segundo término tiende a $2\sigma v''(r)u^2/\tau^2=u^2$ hasta un $o(1)$ uniforme. La integrabilidad uniforme pasa esa media al límite. Anclar también el resultado en cero perdería precisamente esta información.

## 4. Localización simultánea y construcción de copias

**N007 L3–44.** Uso el campo completo en unidades de duración uno. Para la referencia se conceden las propiedades de N005 L5. Para ambos modelos (Par) vale con constantes comunes a todas las duraciones y ubicaciones. En la diagonal espacial de $E_y$ no hay término parabólico. Para $\eta=2^{-m}$ hay $O(\eta^{-2/3})$ cuadrados de lado $\eta^{2/3}$ y $\eta^{-1}$ intervalos temporales. Por suma de momentos
$$
 \mathbb E U_m^p\le C_p\eta^{(p-5)/3},\qquad
 \left\|\sum_m U_m\right\|_p<\infty\quad(p>5).
$$
Cada prefijo diádico y cada sufijo se descomponen en intervalos de malla con a lo sumo uno por tamaño. Composición en la misma posición y continuidad dan el costo inferior $-\sum_m U_m$ para toda duración auxiliar positiva, a la vez para todos los $z$ de la corona. Si se anula una duración auxiliar, se usa la igualdad del término largo. Por la desigualdad de composición los dos términos positivos de $\Phi$ se mayoran por los términos con duraciones dos más dos veces esta suma. Los residuos con tiempos fijos se cubren con $O(1+D)$ cajas, incluido el par $(x,x)$ sólo sobre la diagonal. La pérdida mínima es
$$
 [(3/4)^2+1]D^2/2-D^2/16=23D^2/32.
$$
Así la probabilidad de $\Phi\ge0$ es a lo sumo $C_p(1+D)D^{-2p}$ para cada $p>5$. Este costo admite cualquier potencia deseada.

Al prolongar una óptima central por una unidad en cada extremo y cortarla en una visita, el premio de los dos fragmentos es la suma de los tres premios centrales y externos. Cada fragmento está mayorado por su máximo. Las cinco evaluaciones son en compactos de duraciones entre uno y dos, aun al salir en tiempos que tienden a cero o a uno. El funcional de los campos continuos es Lipschitz con constante cinco sobre la unión de esos compactos. En el éxito de acceso y aproximación con error $\varepsilon$, la existencia de **cualquier** visita implica $\Phi\ge-5\varepsilon$ para el aproximante continuo. El cerrado da por Portmanteau una cota de límite superior y luego $\varepsilon\downarrow0$ da (Cinco). Para evitar seleccionar visitas basta excluir el evento medible mayorante. Primero se fijan $D,y$ y se pasa al límite. El costo es común a todos los orígenes en $I_y$.

**N007 L46–58.** En OSBD, $u=w/S$ y $z=(i-cw)/L_S$ devuelven exactamente la fila entera. El camino transversal es continuo entre saltos positivos de tamaño $1/L_S$, y ambos extremos están dentro del tubo con margen salvo el error de redondeo de a lo sumo $1/L_S$. Para $S$ grande la salida exige una visita a $E_y$ en una posición real del camino. Un cruce negativo sólo puede ocurrir por movimiento continuo. Un cruce positivo en una marca admite la posición posterior, asignando ésta al tramo izquierdo. Se suman sin error los centrados que usan filas enteras.

Para la referencia verifiqué [DOV v7, teorema 1.5, p. 7](https://arxiv.org/pdf/1812.00309v7#page=7) y la [ecuación (112), pp. 60–61](https://arxiv.org/pdf/1812.00309v7#page=60). La traducción es $(x,s)\mapsto(s+2xn^{-1/3},-\lfloor ns\rfloor)$ y la corrección restada antes de multiplicar por $n^{1/6}$ es $2\sqrt n(t-s)+2n^{1/6}(y-x)$. El teorema da más que aproximación en probabilidad en cada compacto en un acoplamiento. Basta su aplicación marginal en cada ambiente. Por la [ecuación (1)](https://arxiv.org/pdf/1812.00309v7#page=2) y la [ecuación (11)](https://arxiv.org/pdf/1812.00309v7#page=12) se maximiza una suma continua de incrementos en el simplex cerrado de tiempos de salto. Las filas intermedias de saltos múltiples pueden llevar incrementos nulos. En cada fila $i$, $u=-i/n$ y $z=(i+na)/(2n^{2/3})$ devuelven exactamente la posición horizontal $a$ y la fila. Se recorren los tramos horizontales y los saltos de fila a fila de tamaño transversal $1/(2n^{2/3})$. Cortar o pegar en una misma fila suma incrementos contiguos del mismo browniano, también en $0,-n$. La corrección afín se suma. No se necesita convergencia de geodésicas.

**N007 L60–72 hacia N002 L27–32.** Para cada lista determinista finita y $D$ fijo se conserva en la copia de $y$ el ruido original de la losa en la banda determinista $|z-y|\le D$. Se agregan fuentes privadas independientes entre copias y del original. Para Poisson esto corta conjuntos de tiempo y fila, con marcas de llegada incluidas. Para LPP se usa en cada fila $-n\le i\le0$ el ruido de incrementos del intervalo
$$
 [-i/n+2n^{-1/3}(y-D),\ -i/n+2n^{-1/3}(y+D)] .
$$
Se completa con incrementos privados e integra desde cero. Conservar los niveles absolutos del browniano en intervalos positivos distintos daría covarianza positiva por su pasado común. Cada copia ya completada conserva las filas $0,-n$ completas al agregar las filas exteriores. La disjunción de fuentes retenidas de grupos separados por más de $2D$ implica independencia conjunta de los grupos **antes** de imponer el éxito. 

Excluidos los dos fallos marginales de visita y de acceso, todo máximo central del original y la copia coincide con el restringido común. Esto da igualdad exacta en $I_y$ con error de límite superior $\le C_jD^{-j}$ por destino. Basta extraer las evaluaciones **crudas** de los núcleos de duración uno en una red numerable densa que incluya las secciones densas en cada $I_y\times\{y\}$. Se completan fallos de acceso por valores finitos deterministas. Hay ajuste en el producto numerable por ajuste marginal, asignando las probabilidades de fallo según una serie sumable. La independencia pasa contra productos de tests de cilindros. La igualdad coordenada a coordenada en cada sección numerable es cerrada, por lo que su probabilidad en el límite es al menos la superior límite de las probabilidades aproximantes. Las leyes marginales son restricciones de leyes continuas, luego admiten extensión única medible por límites en la red. Así se preservan independencia e igualdad sobre toda la sección. La misma extracción da todas las potencias de la cota. No se exige una extracción común para todas las listas o radios.

Agrego $\beta$ independiente del acoplamiento y defino
$$
 \widehat X(y)=\left[\max_{x\in I_y}
 \{\beta(x)-\beta(y)+P_1^{[y]}(x;y)\}\right]_{[-D,D]} .
$$
El recorte denota proyección al intervalo. Por N002 L46–55 los momentos del radio de ganadores y del módulo de la corriente son uniformes en $y$ por traslación. La excepción se incluye en fallo de coincidencia, radio mayor que $D/4$ o módulo de corriente mayor que $D$. No se cambia una truncación por otra en un evento sin controlar el valor. Para $1\le D<4$ sirven auxiliares constantes aumentando $C_j$. Esto prueba (Tubos) con la independencia por grupos y costo por destino requeridos, aunque la cardinalidad de la lista carezca de cota previa. El argumento no afirma una probabilidad de éxito simultáneo independiente de esa cardinalidad.

## 5. Comparación, unicidad y semilla

Aplican exactamente N002 L5–42 y N004 L56–87. La inversión con altura global se pide sólo a la referencia. La cota (Global) previa a (Est) alcanza para el recorte en §3. Para N003 L63–76, una única lista finita por losa permite formar los grupos de prefijo, tramo y continuación. En particular el procedimiento no requiere poder prolongar acoplamientos de listas parciales.

Cotejé la geometría usada en N005 L5 con [DOV v7, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=53), [proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) y [teorema 10.9](https://arxiv.org/pdf/1812.00309v7#page=60). La cizalla y la traslación común permiten trasladar separadamente ambas variables del residuo parabólico a duración uno. En las citas de N005 L19–26 coinciden la orientación y escala de [MQR v3, (2.1)](https://arxiv.org/pdf/1701.00018v3#page=4) y [(3.1)](https://arxiv.org/pdf/1701.00018v3#page=13). Su [teorema 3.8 y definición 3.12](https://arxiv.org/pdf/1701.00018v3#page=19) admiten entradas reescaladas convergentes en UC y dan la transición finito-dimensional. Si se usa la versión constante por tramos de su §3.2, pasar a la lineal de N005 cuesta a lo sumo $\sqrt\varepsilon$ por paso de pendiente unitaria. Se concede la deducción de (Adj) y (Est) en N005 L28–52.

La [ecuación (2) de Dauvergne–Zhang v3](https://arxiv.org/pdf/2412.13032v3#page=2), la [ecuación (6)](https://arxiv.org/pdf/2412.13032v3#page=4) y el [teorema 1.3 y observación 1.4](https://arxiv.org/pdf/2412.13032v3#page=5) distinguen las leyes requeridas. Las espigas de soporte racional finito no vacío y niveles racionales están en el dominio. El máximo de las funciones de llegada sumadas a las alturas de entrada da una salida real continua y con límite superior del cociente por $x^2$ a lo sumo cero por (Global). Se intersectan sólo eventos numerables de tiempos y entradas. Se tiene la ley marginal de **cada perfil a un tiempo** por (Transición) y estacionariedad, independencia de operadores por restricciones de campos, monotonía entre tiempos por composición y conmutación con constantes. Para comparar con $g\le K_{s,u}f$ basta aplicar la desigualdad de composición a los finitísimos puntos de $g$, sin exigir que la salida intermedia pertenezca al dominio finito. Para $s=u$ basta el orden. La representación simultánea recupera los valores sobre cuádruplas racionales usando una sola espiga de altura cero en cada origen. La continuidad determina la ley en $C_{\rm loc}$.

Para N008 L3–9 se puede usar la suma de $2^{-m}(1\wedge\|\cdot\|_{C_m})$ en una exhaustión por $C_m=\{\|q\|_\infty\le m,t-s\ge1/m\}$. Si la distancia acotada Lipschitz a la ley del paisaje no tendiera uniformemente a cero, habría una sucesión testigo $r_T\in K$ con una extracción de ley convergente. La única ley posible acaba de identificarse. Esto permite precios móviles deterministas. No es una convergencia simultánea de campos en todas las pendientes ni una estimación en la diagonal temporal.

Para N008 L13–32, [DOV v7, definición 8.1](https://arxiv.org/pdf/1812.00309v7#page=40) y la definición 10.1 dan la primera línea parabólica en la sección desde $(0,0)$. [MQR v3, (4.14)](https://arxiv.org/pdf/1701.00018v3#page=26) con cuña en cero da la misma convención. [DOV v7, teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15) da GUE en cero y la [representación (24) de Tracy y Widom](https://arxiv.org/pdf/solv-int/9901004v2#page=7) da continuidad de la función de distribución. Verifiqué estas citas y las anteriores en los PDF versionados el 14 de diciembre local. No atribuyo a los artículos una revisión de OSBD.

Con $n=k-1$ y $c=n/T$, $j=\lfloor cT\rfloor=n$ es exacto. En el origen el premio centrado finito es $H^+(T,n)-TG(c)$. La convergencia en ley de esta evaluación normalizada es uniforme por extracción. Una malla finita de umbrales con saltos de masa límite y colas menores que $\varepsilon$ transfiere la uniformidad a toda la función de distribución por monotonía. Para una lista finita de evaluaciones sobre un compacto de $s<t$, (Puente-E) se usa en cada duración $w=(t-s)T$, trasladando el origen por la fila inicial y la fecha por $Ts$. La diferencia $j-i-cw$ es $O(w^{2/3})$ con constante del compacto. Las normas de orden arbitrario dan integrabilidad uniforme de cada monomio por Hölder. Condicionar al éxito conjunto quita una probabilidad $O(e^{-dT})$ y cambia cada momento en $o(1)$ por Cauchy–Schwarz y división por la probabilidad del éxito. Proceden ambas expansiones de N008 L23–27. Los momentos ordinarios sin piso y sin condicionar no están cubiertos.

Finalmente para $n=\lfloor cT+\tau T^{2/3}y\rfloor$ y $y$ acotado, el desplazamiento de dirección es $\tau T^{-1/3}y+O(1/T)$. La derivada $G'=-r$ cancela exactamente el término lineal usando el **entero** $n$ y el cuadrático normalizado es $-y^2+o(1)$ por N151 L62–64 y $\tau^2=2\sigma v''$. Esto explica el signo al pasar de la sección parabólica a $\mathcal A_2$. Para $r\ne0$ y $n=\lfloor cT+\sqrt T\rfloor$, congelar el centro en $TG(c)$ produciría un sesgo de orden $T^{1/6}$ en unidades de fluctuación.

## 6. Alcance condicional y contraste posterior

Sin suponer (CU), concedidos N145 y N151, la cadena cierra. Bajo (CU), las cotas de reloj y la geometría ya están disponibles. N153 L56 usa además (IB) y la derivada continua identificada. Si se quiere una ruta autónoma bajo (CU) que prescinda de la deducción de segundo orden de N151, habrá que proporcionar ese segundo orden por otra prueba. Como sola propiedad analítica de secantes, (CU) permite por ejemplo $v(r)=r/2+r^2/2+(r^+)^2/2$ cerca de cero, con segundas derivadas laterales distintas. No es un contraejemplo de OSBD.

Después de reconstruir contrasté N073 con la lectura de cuatro variables L43–65, las lecturas anteriores de OSBD L74–120 y de la referencia L167–235, y el control de paisaje L41–79, 109–118, 152–159 y 323–349. El cálculo usa N073 y (Cinco) en lugar de necesitar colas de presión, geodésicas o módulos más fuertes. En la tabla anterior de aplicación, las dependencias K04, K05, K09 y K10 admiten sustitución para este alcance por N153 L29–35, L37–48, L52 y L54 respectivamente, desde N068 L47–52, N076 L51–60 y N073 L54–88. Para A03 basta la parte previa a (Salida) de L01. Mantenerla separada evita la apariencia de circularidad. No se utiliza 60 como premisa.

## 7. Sellos locales

Fechas de modificación en America/Santiago, con SHA-256 calculado sobre los bytes de cada fuente. En el primer cuadro las rutas son relativas a la carpeta de pruebas.

| Clave | Archivo | Fecha local | SHA-256 |
|---|---|---|---|
| N017 | 01_modelo.md | 2026-12-14T18:43:33-03:00 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N019 | 03_equilibrio.md | 2026-12-14T18:43:54-03:00 | `cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03` |
| N030 | 06_velocidad.md | 2026-12-14T18:54:04-03:00 | `854da77aad4e8c0db2a4fd0667c81f957ff320fa7e63e6fe49118dcb74d82012` |
| N055 | 16_difusivo.md | 2026-12-14T19:30:53-03:00 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| N062 | 18_franja.md | 2026-12-14T20:38:10-03:00 | `f982a5dbf48a4990db9b7932c41b16a29a7cd0d08f0c8de8d462949ffcc2fa1f` |
| N068 | 22_escalas.md | 2026-12-14T20:46:50-03:00 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | 23_puentes.md | 2026-12-14T20:56:07-03:00 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N073 | 26_cuatro.md | 2026-12-14T20:54:22-03:00 | `cd5d885f26906a7bf1aa6659ee579f0eb629d1415311efb979aa13da627069a9` |
| N144 | 52_abrir.md | 2026-12-14T22:30:17-03:00 | `da6a27a6cc74151042307a23432ba12936991b6364111b8417c4a0317c387cc3` |
| N145 | 53_browniano.md | 2026-12-14T22:30:50-03:00 | `b9b1539a47cf693ca2bb6f982d06dbbce9c5837c897bced17a2c7fa75c81dc47` |
| N151 | 55_cocientes.md | 2026-12-14T22:39:09-03:00 | `a8f92a16dba8caee42d7d4629ae1239ca6a86ca81926f204ae2b770227809359` |
| N153 | 61_conversion.md | 2026-12-14T22:43:00-03:00 | `4684655f3f909ca6b6975b82ab93f6e4f606a46027a06a36a53a83421027118b` |
| N002 | 70_interfaces.md | 2026-12-14T18:03:43-03:00 | `1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b` |
| N003 | 71_barreras.md | 2026-12-14T18:06:35-03:00 | `34052a0a5bb94c282a69f42c080734bd3288ea45bb23774e04c2dc1e7c9f200a` |
| N004 | 72_transicion.md | 2026-12-14T18:11:30-03:00 | `facb095b5bc658a279856730dfd699876f64a15104b50397d5b04df805c2aa2c` |
| N005 | 73_referencia.md | 2026-12-14T18:21:05-03:00 | `f04608ef9a2e3e78118dbc4f881decff82bde52577fcacca983db6c2160b723a` |
| N156 | 74_osbd.md | 2026-12-14T22:45:07-03:00 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| N007 | 75_tubos.md | 2026-12-14T18:24:02-03:00 | `b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863` |
| N008 | 76_conclusion.md | 2026-12-14T18:24:09-03:00 | `831245e42aff766849e8485fa7cd3badda2027913a94c359cdd4d9510b59ca0f` |

Contraste posterior, con rutas desde la raíz de trabajo.

| Clave | Archivo | Fecha local | SHA-256 |
|---|---|---|---|
| N080 | avances/auditoria_kpz/lecturas/cuatro.md | 2026-12-14T20:58:03-03:00 | `ce3acc4f38d93f38fe8d82ba795d77d037b3e21cc35bd2ac3d92460f226a1ccd` |
| N014 | avances/auditoria_kpz/lecturas/osbd.md | 2026-12-14T18:16:03-03:00 | `78ce06ab8ee387bffa8959f96c4a38d365d119bb5e5dbc069d60923a6ea614e9` |
| N015 | avances/auditoria_kpz/lecturas/referencia.md | 2026-12-14T18:13:19-03:00 | `39511ecb3f973a3b8c142bd1a67bcc6b82611708908b12f1bdef43876a946619` |
| V004 | CONSOLIDADO_DENSIDAD_FIJA/control/paisaje.md | 2026-12-14T17:30:49-03:00 | `239fc0b2e544997bdc54aabc528fc1510901c136d9038837cde8e909834f9175` |
| — | avances/auditoria_kpz/datos/74_campo.txt | 2026-12-14T18:26:50-03:00 | `8733c93d7d7f51885f6da16df5e24624237dfa47bc4b7cfcf43b2e6532634442` |
