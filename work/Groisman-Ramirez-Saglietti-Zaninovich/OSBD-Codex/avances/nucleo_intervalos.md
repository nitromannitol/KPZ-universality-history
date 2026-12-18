# Dos marcas y dos fronteras en el anillo

**13 de diciembre de 2026. Resultado parcial.** Se estudian los dos promedios posibles de la respuesta mixta a sendas marcas en los extremos de una losa. Se prueba una reducción por intervalos de influencia, con una estimación de la energía futura para los extremos ocultos. Para los relojes ocultos se identifica el signo por cada unidad de altura y se da una condición necesaria de no intersección. Ninguna de las cotas aquí demostradas da por sí sola la potencia cúbica.

## 1. Dos signos y trayectorias que no se encuentran

Las leyes ordinarias son las de [objetivo.md](objetivo.md) §§14 y 19. Se toma período $P\ge2$, masa entera $k$, pendiente $r=k/P$, directo $h$ y máscara $b$ de torsiones $-k,k$, con alturas enteras, estacionarios en gradientes e independientes entre sí. Son también independientes de la losa $\omega$ de duración $s$. Sea $M$ el máximo de la suma de la altura de origen, el premio de camino y la máscara en el destino. Los subíndices $i$, $j$, $ij$ en $M$ indican ensayos con la sola marca inicial de $i$, la sola marca final de $j$, o ambas, manteniendo todos los demás datos. Abreviamos
$$
p_i=M_i-M,\qquad q_j=M_j-M,\qquad
Z_{ij}=M_{ij}-M_i-M_j+M .
$$
Se distinguen
$$
K_{ij}(s;\omega)=\mathbb E_{h,b} Z_{ij},\qquad
L_{ij}(s;h,b)=\mathbb E_\omega Z_{ij}.
$$
El segundo es el de [objetivo.md](objetivo.md) §19. Todas las sumas en $i,j$ recorren un período.

Siempre se cumple $Z_{ij}^-\le \min(p_i,q_j)$. Si $Z_{ij}<0$, se tiene $p_i,q_j>0$. Cada óptimo para $M_i$ y cada óptimo para $M_j$ cobran sus marcas respectivas y **no se encuentran en ningún corte de la losa**, aun módulo el período. En efecto en un encuentro se empalman el comienzo del primero y el final del segundo, y las otras dos partes entre sí. Al sumar ambos premios se conservan las correcciones por torsión, pues si hace falta trasladar dos colas se trasladan por múltiplos opuestos del período. Así se obtendría $M_{ij}+M\ge M_i+M_j$. De modo análogo, si $Z_{ij}>0$, todos los óptimos para $M_{ij}$ cobran ambas marcas y cualquiera de ellos evita todo encuentro con cualquier óptimo para $M$. Se incluyen los cortes inmediatamente después de la marca inicial e inmediatamente antes de la final, y ambos lados de las marcas interiores.

En ambos casos los caminos comparados conservan el orden entre sus levantamientos en todo instante, pues al cruzarse por saltos unitarios tendrían que encontrarse. No hay que elegir desempates compatibles entre los cuatro problemas.

Para $K$ hay cancelación por filas y columnas. En efecto para todo perfil de entrada la suma de las respuestas, promediadas en la máscara ordinaria, es $V=v_P(r)$ por [multilineas.md](multilineas.md) (MasaTres). Análogamente para toda máscara de salida y promediando en el directo se obtiene $V$, por estacionariedad del directo y compensación del aumento del máximo. Se aplica la primera propiedad tras la losa con y sin marca inicial, y la segunda tras trasponerla con y sin marca final. De ahí
$$
\sum_i K_{ij}=\sum_j K_{ij}=0,\qquad
\mathbb E_\omega\sum_{i,j}|K_{ij}|
\le 2\mathbb E\sum_{i,j} Z_{ij}^-
\le 2\mathbb E\left[(\sum_i p_i)(\sum_j q_j)\right]\le C .
\tag{SignoNucleo}
$$
La penúltima desigualdad usa integralidad. Para la última se usa (CU), Cauchy–Schwarz y (TotalTres) en ambos cortes. La cancelación y las afirmaciones de signo no requieren (CU).

## 2. Revelar los relojes y mantener ocultos los dos perfiles

Para $s\ge0$ escribimos $F_i(s)=\mathbb E_{h,b}p_i$ dado el reloj de la losa desde cero hasta $s$. La $b$ al tiempo de evaluación siempre se integra en la ley ordinaria independiente. La filtración revela sólo los relojes. Entonces
$$
F_i(0)=V/P,\qquad \sum_i F_i(s)=V,\qquad
\Delta_j F_i(s)=K_{ij}(s;\omega).
$$
La última igualdad es la variación al añadir una marca al final. Por la cancelación en $j$, $F_i$ es martingala acotada. También resulta de promediar en $h$ la diferencia de dos martingalas con corrector de [multilineas.md](multilineas.md) §24, una desde $\Phi_i h$ y la otra desde $h$. Si $D=D_k$ como en [objetivo.md](objetivo.md) §14, se tiene
$$
\boxed{\displaystyle
\mathbb E_\omega\sum_i F_i(s)^2+
\int_s^\infty\mathbb E_\omega\sum_{i,j} K_{ij}(u;\omega)^2\,du=D .}
\tag{InteriorNucleo}
$$

Para verificar el término terminal definimos $\widetilde u_i(b)=\mathbb E_h[M(\Phi_i h,b)-M(h,b)]$ con una losa de duración cero. Por trasposición, $\mathbb E_h M(h,b)$ es el corrector del perfil traspuesto, con deriva $V$ y saltos $\widetilde u_i$. Por tanto $\mathbb E_b\sum_i\widetilde u_i^2=D$. En detalle la varianza por unidad de tiempo del incremento de ese corrector es su corchete medio y coincide en el límite largo a período fijo con la del incremento de la altura reflejada en cero. Los términos retirados al pasar de $b_i=\max(a_i,a_{i+1})$ a $a$ y al retirar el corrector son de segunda norma acotada por estacionariedad de las diferencias. La reflexión devuelve una altura directa de la misma pendiente, para la cual vale (VarTres). Por independencia de la elección estacionaria a período fijo, esto identifica el coeficiente.

Trasponiendo la losa, $F_i(s)$ es la media de $\widetilde u_i$ en la máscara evolucionada desde una máscara ordinaria, dadas las marcas traspuestas. Las diferencias de dos máscaras con esos mismos relojes coinciden con probabilidad tendiente a uno cuando $s\to\infty$ a $P$ fijo. Se usa la palabra sincronizante de [objetivo.md](objetivo.md) §19.1, que se describe también en la sección siguiente para el directo. Como $0\le\widetilde u_i\le V$, la varianza condicional media tiende a cero por comparación de dos copias y queda $\lim_{s\to\infty}\mathbb E\sum_i F_i(s)^2=D$. La isometría de la martingala da (InteriorNucleo).

## 3. Descomposición en intervalos y signo por nivel

Dados $h,i$, ponemos $f_i=1+(h_{i-1}-h_i)^+$ y estudiamos las entradas $h+q e_i$ para $q=0,\ldots,f_i$, donde $e_i$ indica todas las copias del sitio. Para $1\le q\le f_i$ escribimos $Y(s)$ para el directo desde $h+(q-1)e_i$. El directo desde $h+q e_i$ con los mismos relojes es
$$
Y(s)+\mathbf1_{I_{i,q}(s)}.
$$
Aquí $I=I_{i,q}(s)$ es un intervalo del ciclo que empieza en $\{i\}$ y se vuelve absorbente al quedar vacío o llenar el período. Mientras es propio no vacío lo escribimos como $[a,d)$ en el levantamiento, con $1\le d-a<P$. La frontera izquierda $a$ avanza en su reloj cuando $Y_{a-1}>Y_a$, la derecha $d$ avanza en su reloj cuando $Y_{d-1}\ge Y_d$. En efecto la diferencia en una fila actualizada es uno si alguna de las opciones que alcanzan el máximo anterior pertenece al intervalo. Esto usa alturas enteras. Las demás marcas no alteran las fronteras.

El instante de absorción es finito casi seguramente a período fijo. Dos barridos sucesivos de los residuos en orden creciente acotan el rango corregido desde toda entrada por una constante de $P,r$, como en [multilineas.md](multilineas.md) §1. Al repetir luego la marca de cero una cantidad suficientemente grande fija y marcar las filas $1,\ldots,P-1$ en ese orden, todas esas filas heredan el valor de cero más su desplazamiento. Así las diferencias de los dos perfiles coinciden. La palabra tiene probabilidad positiva en bloques independientes del proceso de marcas y sirve para todas las entradas. No se usa una tasa de absorción uniforme en $P$.

Dada una máscara ordinaria $b$ a tiempo $s$ sea $C$ la indicadora de que **algún** ganador de $Y+b$ pertenece a $I$. Entonces
$$
p_i=\sum_{q=1}^{f_i} C_{i,q},\qquad
m_{i,q}(s)=\mathbb E_b C_{i,q},\qquad
F_i(s)=\mathbb E_h\sum_{q=1}^{f_i}m_{i,q}(s).
$$
Para la primera igualdad el aumento al pasar de $Y$ a $Y+\mathbf1_I$ es $C$ por integralidad, y se suma telescópicamente. Con $h$ conocido, cada $m_{i,q}$ es una martingala en los relojes, por diferencia de los dos correctores. Su valor terminal es cero o uno según el intervalo se vacíe o se llene.

Para explicitar el signo sin promediar $b$, en la marca final de prueba $j$ pongamos
$$
Q=\max_z(Y_z+b_z),\qquad
R_j=1+\max(Y_j,Y_{j-1})+b_j.
$$
Sea $e_j^*$ la indicadora de que entre los predecesores que alcanzan $\max(Y_j,Y_{j-1})$ hay alguno de $I$. La contribución a $Z_{ij}$ del nivel $q$ es exactamente
$$
\boxed{\displaystyle
e_j^*(1-C)\mathbf1_{R_j\ge Q}-(1-e_j^*)C\mathbf1_{R_j>Q}.}
\tag{NivelNucleo}
$$
En efecto la diferencia de ganancias de la marca final es $(R_j+e_j^*-Q-C)^+-(R_j-Q)^+$. Esto da la fórmula con el empate en la parte positiva. La suma en $q$ es telescópica. Para todo $q$ el término es no negativo en el interior del intervalo si también $j-1$ está dentro, y no positivo en el exterior si $j-1$ está fuera. En las dos fronteras se debe usar el desempate de la fórmula.

## 4. Cota de la energía restante por los intervalos no absorbidos

Definimos los observables de la losa
$$
R_i(s)=\mathbb E_h\sum_{q=1}^{f_i}
\mathbf1_{\{0<|I_{i,q}(s)|<P\}},\qquad
W_i(s)=\mathbb E_h\sum_{q=1}^{f_i} m_{i,q}(s)(1-m_{i,q}(s)).
$$
El primero es no creciente trayectoria a trayectoria. Se cumple $0\le W_i\le\min(F_i,R_i/4)$. Para cada $i$ y condicionando en todos los relojes hasta $s$,
$$
\boxed{\displaystyle
\int_s^\infty\mathbb E\left[\sum_j K_{ij}(u)^2\mid\omega_{[0,s]}\right]du
\le\left(\mathbb E_h\sum_{q=1}^{f_i}
\sqrt{m_{i,q}(s)(1-m_{i,q}(s))}\right)^2
\le R_i(s) W_i(s).}
\tag{FronterasNucleo}
$$
La primera desigualdad es Minkowski para la desviación futura de $F_i$ respecto de $F_i(s)$. Por isometría su segunda norma al cuadrado es el primer miembro. Cada sumando $m_{i,q}$ termina en una indicadora de media condicional $m_{i,q}(s)$ a entrada fija. La segunda desigualdad usa Cauchy–Schwarz restringida a los intervalos propios no vacíos. Las esperanzas se justifican por $\mathbb E_h f_i=V$ y las cotas unitarias.

Una variante más precisa de la primera cota es
$$
\int_s^\infty\mathbb E\left[\sum_j K_{ij}(u)^2\mid\omega_{[0,s]}\right]du
\le \int_0^1\left(
\mathbb E_h\sum_{q=1}^{f_i}\mathbf1_{\{m_{i,q}(s)>x\}}-F_i(s)
\right)^2dx .
$$
En efecto, dados dos perfiles iniciales y dos niveles, la covarianza de sus indicadoras terminales, con los mismos relojes futuros, es a lo sumo $\min(m,m')-mm'$ para sus medias condicionales $m,m'$. Ésta es la covarianza de $\mathbf1_{\{x<m\}},\mathbf1_{\{x<m'\}}$ para el mismo uniforme $x$. Al integrar en dos perfiles iniciales independientes y sumar los niveles queda la cota. No se postula que la evolución real de esos dos ensayos tenga una representación mediante un solo uniforme.

En particular si para ciertos $s<S$ se dispusiera de
$$
\int_s^S\mathbb E\sum_{i,j} K_{ij}(u)^2\,du\ge c D,
$$
entonces necesariamente $\mathbb E\sum_i R_i(s)^2\ge4cD$ y $\mathbb E\sum_i R_i(s)W_i(s)\ge cD$. Esta implicación no usa un minorante para el núcleo $L$ en lugar de $K$. Los dos promedios tienen energías diferentes.

## 5. Proyectar una frontera y los relojes antes de tomar el cuadrado

**Resultado bajo (CU).** Conservamos $P=2N$, $r=k/P$, directos $h$ y máscaras $b$ de gradientes ordinarios independientes, anclados en cero. Sea $Y_s=M(h(s),b)$ desde el directo $h$ sin reanclarlo en la evolución. Escribamos $Y_s^i$ al ensayar la marca en $i$ al comienzo de la losa. Para $z\in\mathbb R$ definimos
$$
g_i(s;h,z)=\mathbb P_{\omega,b}\{Y_s<z\le Y_s^i\},\qquad
C(s)=\mathbb E_h\sum_i\int_{\mathbb R}g_i(s;h,z)^2\,dz .
$$
La máscara se promedia **antes** del cuadrado. A diferencia de $L$ de §1, hay una sola marca y un umbral de altura. Las elecciones de $<$ y $\le$ son irrelevantes al integrar. $C$ depende del período y la pendiente, implícitos en la notación.

Para $2<p\le3$ son equivalentes, con uniformidad local en la pendiente,
$$
\boxed{\displaystyle
\Delta_a(r)=O(a^p)
\quad\Longleftrightarrow\quad
\int_T^{3T} C(s)\,ds\le C_K T^{1/p}
\qquad (N/200\le T\le N^{2p/(p+1)},\ k/(2N)\in K) .}
\tag{UmbralOculto}
$$
Para la suficiencia alcanza la condición más débil
$$
\boxed{\displaystyle
\frac{T}{P^2}\int_T^{3T}C(s)\,ds\longrightarrow0
\quad\text{si}\quad P^{4/3}=o(T),\quad T=o(P^{2p/(p+1)}).}
\tag{VentanaOculta}
$$
Por ejemplo, para $p=3$ bastaría $\int_T^{3T} C\le C_K T/P$ en esta última ventana. Las comparaciones son sobre períodos pares y masas enteras. El retorno de presión a distancia usa [I] (Vacio) como al final de [objetivo.md](objetivo.md) §18.6. Queda abierta la verificación independiente del mayorante de (UmbralOculto) en el extremo cúbico.

### 5.1. Identidades en primera distancia y por traslación del umbral

Dado un solo $h$ inicial, corramos **dos** copias con relojes futuros independientes y máscaras finales independientes. Denotamos sus máximos por $Y_s^{(1)},Y_s^{(2)}$, y escribimos $D_s^*=Y_s^{(1)}-Y_s^{(2)}$. A duración cero todavía se usan dos máscaras independientes con el mismo directo. Se tiene
$$
\boxed{\displaystyle
\int_0^S C(s)\,ds=\tfrac12\mathbb E\big[|D_S^*|-|D_0^*|\big].}
\tag{DistanciaOculta}
$$
En particular la integral entre $T$ y $3T$ es la mitad del incremento de esa distancia media entre ambos horizontes.

Para probarlo fijamos un horizonte $S$ y revelamos $h$ al comienzo y luego los relojes directos. Mantenemos la máscara oculta hasta el final, también al evaluar el predictor final de $\mathbf1_{\{Y_S\ge z\}}$. Por inversión de una inserción en $i$ al tiempo $x$ en la losa aún no revelada, el salto del predictor es exactamente $g_i(S-x;h(x-),z)$ con la entrada sin reanclar. En efecto la marca eleva el máximo y se promedia sobre los nuevos relojes y la máscara ordinaria. La representación de la martingala en conteos compensados se justifica como en [objetivo.md](objetivo.md) §19.4. Su isometría, integrada en $z$, da la izquierda de (DistanciaOculta). Se puede reanclar $h(x-)$ después de trasladar la variable de integración $z$ por la misma constante, y se usa estacionariedad en gradientes.

La derecha de la isometría es la diferencia entre la varianza condicional media del indicador al revelar sólo $h$ y la que resta después de revelar además los relojes. La primera varianza integrada da $\mathbb E|D_S^*|/2$ por dos copias independientes condicionalmente en $h$. La segunda usa el mismo estado $h(S)$ de las dos copias y sólo las máscaras finales independientes. La diferencia no depende del ancla del directo, por lo que se obtiene $\mathbb E|D_0^*|/2$. Todas las integraciones de varianzas son finitas por los momentos a período fijo. Esto prueba (DistanciaOculta).

Hay además una identidad exacta de continuidad en el umbral. Definimos para $w\in\mathbb R$
$$
C_w(s)=\mathbb E_h\sum_i\int_{\mathbb R}
 g_i(s;h,z)g_i(s;h,z+w)\,dz .
$$
Entonces $C_0=C$, $0\le C_w\le C$ y
$$
\boxed{\begin{aligned}
\int_{\mathbb R} C_w(s)\,dw&=D_k,\\
2\int_0^S(C(s)-C_w(s))\,ds
&=\mathbb E\left[(|w|-|D_0^*|)^+-(|w|-|D_S^*|)^+\right].
\end{aligned}}
\tag{TraslacionOculta}
$$
En la primera se usa que $\int g_i(s;h,z)\,dz=u_i^k(h)$ por la diferencia de correctores de §2 a entrada directa dada, y Tonelli. Para la segunda se toma en la misma isometría la diferencia de los indicadores en $z$ y $z+w$. El costo integrado de la diferencia de saltos al cuadrado es $2(C-C_w)$. Para cada copia la función de $z$ a predecir es, salvo signo, la indicadora de un intervalo de longitud $|w|$. Las longitudes de las intersecciones de los intervalos de dos copias son precisamente las partes positivas indicadas. El término de longitud de un solo intervalo se cancela al restar las dos varianzas condicionales. Esta cuenta también se puede hacer con alturas enteras y $w$ real, sin regularización.

Por tanto $|D_S^*|$ es más dispersa en el sentido preciso de que la media de $(a-|D_S^*|)^+$ no aumenta con $S$ para cada $a\ge0$. La identidad no afirma orden de las colas sin integrar. Al promediar la segunda línea en $|w|\le L$ y usar la primera se obtiene
$$
\int_T^{3T} C(s)\,ds\le \frac{TD_k}{L}+\frac L4\qquad(L>0).
$$
Este mayorante da sólo $O(\sqrt{TD_k})$ optimizando $L$. En las escalas de (Separar) tiene el orden que se busca excluir, de modo que no es suficiente reemplazar el lado derecho de la segunda identidad por $|w|$.

### 5.2. Del control de presión al de umbrales

Bajo la potencia $p$ en un compacto ampliado, (Difusion) da $D_k\le C P^{-2(p-2)/(p+1)}$. Así el último mayorante, para $L=2\sqrt{TD_k}$, es $\sqrt{TD_k}\le C T^{1/p}$ cuando $T\le N^{2p/(p+1)}$. En realidad no se usa el extremo inferior $N/200$ en esta dirección. La implicación del mayorante de (UmbralOculto) hacia (VentanaOculta) se deduce de $T^{1+1/p}/P^2\to0$ en la ventana indicada.

### 5.3. Una sola banda alta basta para un minorante

En el fallo tomamos $P,k,T=J\tau t$ como en [objetivo.md](objetivo.md) §19.3, con las escalas $H,t$ del récord, $P\asymp_J\sqrt{tH}$ y $J$ entero fijo grande. Se usa únicamente $E_1$, la sucesión de puentes altos del primer tercio. Con $q=\mathbb P(E_1)\ge\pi^J$ y $X=Y_{3T}-3Tv(k/P)$ se tiene
$$
\mathbb E[X(\mathbf1_{E_1}-q)]\ge c_J H,\qquad
\mathbb E X^2\le C_J H^2.
$$
La primera desigualdad es (UnaAlta) de esa sección, restando la media ordinaria. En concreto la sucesión de puentes aporta un exceso $z_*JH$, $z_*>0$ fijo, mientras la pérdida esperada de las fronteras y del tramo restante es $o_J(JH)$ por (EscalaAnillo) e independencia de los relojes posteriores. Se escoge $J$ antes de avanzar en el récord. Para la segunda desigualdad la oscilación de las dos fronteras corregidas tiene segunda norma $O_J(H)$ por el mismo árbol de puentes de (EscalaAnillo) con momento de orden superior a $p$, como en [multilineas.md](multilineas.md) §29.1. Los premios desde la recta hacia todos los sitios menos $3Tv$ tienen máximo de los módulos de segunda norma $O_J(H)$. Para la parte superior se usa (TodoAnillo). Para la inferior se pueden dividir los $3T$ en una cantidad fija de tramos de duración comparable a $t$, suficientemente corta para el ancho requerido de los puentes simultáneos. En cada tramo los costos máximos de conexión desde un sitio fijado hasta todos los residuos cuestan $O_J(H)$ en segunda norma por [cruces.md](cruces.md) §3, y en el fallo de acceso basta para el mínimo desde la recta el camino vertical y su costo determinista de orden $t$. Se concatenan los minorantes, sumando los costos de los tramos. Por comparación del directo con dos rectas paralelas y las oscilaciones de las fronteras ancladas se obtiene la cota de $X$.

Para $R$ fijo grande según $J$, la contribución en primera media de recortar $X$ al intervalo $[-RH,RH]$ es a lo sumo $C_J H/R$ por el segundo momento. Sea $I=[3Tv(k/P)-RH,3Tv(k/P)+RH]$. La primera desigualdad da entonces
$$
\int_I \mathbb E[\mathbf1_{\{Y_{3T}\ge z\}}(\mathbf1_{E_1}-q)]\,dz
\ge c_J H/2.
$$
Proyectamos ahora ambos factores sobre $h$ y los relojes del primer tercio. En el factor de umbral se usa el predictor menos su valor al inicio dado $h$. En efecto $E_1$ es independiente de $h$ y ya es medible al término del primer tercio. Por Cauchy–Schwarz, la isometría de §5.1 y la ampliación de $I$ a todo el eje en la integral de los cuadrados,
$$
(c_J H/2)^2
\le 2RH\,q(1-q)\int_{2T}^{3T} C(s)\,ds .
$$
En particular se obtiene el minorante $c'_J H$ ya sobre $[2T,3T]$, sin una segunda banda ni una segunda marca. Como $P^{4/3}=o(T)$, $T=o(P^{2p/(p+1)})$ y $TH/P^2\asymp_J1$ por el récord de [objetivo.md](objetivo.md) §19.4, esto contradice (VentanaOculta). Quedan demostradas las equivalencias de §5.

## 6. Elección libre de la máscara terminal

Las condiciones de §5 permiten **optimizar la ley de la máscara**. Llamamos $\nu$ a cualquier ley independiente de la entrada y los relojes, sobre máscaras de torsión $k$ con valores reales o $-\infty$ y
$$
\max_{i\bmod P}(b_i-ri)=0.
$$
En particular la máscara puede dar valor finito sólo a un residuo. No se supone simetría cíclica de $\nu$. Escribimos $C_\nu(s)$ para la definición de §5 con esta elección, que se mantiene fija sobre todas las duraciones evaluadas en una misma integral.

**Teorema bajo (CU).** En (UmbralOculto), se puede reemplazar $\int_T^{3T} C$ tanto por el supremo como por el ínfimo sobre $\nu$ de $\int_T^{3T} C_\nu$. Para la suficiencia basta
$$
\boxed{\displaystyle
\frac{T}{P^2}\inf_\nu\int_{2T}^{3T} C_\nu(s)\,ds\longrightarrow0
\quad\text{si}\quad
P^{4/3}=o(T),\quad T=o(P^{2p/(p+1)}).}
\tag{MascaraLibre}
$$
La convergencia se entiende localmente uniforme en la pendiente como en §5.

**Necesidad.** Para la isometría de §5.1 sólo se necesita estacionariedad de los gradientes del directo. Por lo tanto (DistanciaOculta) sigue siendo exacta, con $D_s^*$ formado con la ley de máscaras elegida. También vale la segunda identidad de (TraslacionOculta), aunque el área en la primera ya no es necesariamente $D_k$.

Tomemos $S=3T$, $d=\lfloor S v'(r)\rfloor$ y consideremos en cada réplica el predictor
$$
\widehat Y_S(h,b)=\max_j(h_{j-d}-rd+b_j)+S v_P(r).
$$
Su diferencia entre las dos réplicas tiene la ley de $D_0^*$ por invariancia cíclica de los gradientes del directo, ya que se cancelan las constantes al reanclar. Se sigue que
$$
\int_0^{3T} C_\nu(s)\,ds\le\mathbb E|Y_S-\widehat Y_S|\le C T^{1/p}.
$$
Para la última cota basta aplicar tres veces [multilineas.md](multilineas.md) §18.1 (TiempoMascara), en cada tramo de longitud $T$ con desplazamiento $d_0=\lfloor Tv'(r)\rfloor$, desplazando la máscara en correspondencia. Por ejemplo, la comparación del último tramo usa $\max_j(h_{j-d_0}(2T)-rd_0+b_j)$ al tiempo $2T$. La diferencia entre $3d_0$ y $d$ cuesta una constante en primera media por la comparación de desplazamientos de esa misma prueba. Esto vale condicionalmente en cada máscara determinista.

**Suficiencia.** En el fallo elegimos aquí otras constantes. Tomamos $P=2\lceil A\sqrt{tH}/2\rceil$, $k$ entero más próximo a $P\rho$, y $T=J\tau t$. Los parámetros del puente alto $\tau,z_*,\pi$ se toman fijos como en [objetivo.md](objetivo.md) §18.4. Primero fijamos $A$ grande y después $J$ entero mucho mayor según $A$. En el primer tercio de $[0,3T]$, desde la fila cero y con los $J$ puentes sucesivos hacia la fila $Jn$, se obtiene un evento $E$ de probabilidad $q\ge\pi^J$ y premio inclinado al menos $Tv(r)+z_*JH$. El radio de la banda de cada puente es un múltiplo fijo de $\sqrt{tH}$ que cabe en el período por la elección de $A$. Aquí $r=k/P$. El error de redondeo de la pendiente es $O(t/P)=o(H)$ por puente.

En los dos tercios restantes pedimos llegar al mejor residuo de la máscara corregida desde $Jn$ con pérdida a lo sumo $z_*JH/4$ en el premio inclinado, con probabilidad condicional al menos $3/4$. Se condiciona en la máscara y en todo el primer tercio. Aclaramos el precio de esta conexión para que sea uniforme en $\nu$. Con $K_1$ fijo suficientemente grande para (Ban) y $p_-$ del récord, ponemos
$$
w_0=t(A/K_1)^{2p_-/(p_-+1)},\qquad
m=\lceil 2T/w_0\rceil,\qquad w=2T/m .
$$
Tenemos $w_0/2\le w\le w_0$ y $w>t$ con nuestras elecciones. Por [cruces.md](cruces.md) §2 se tiene eventualmente $B_w=H(w/t)^{1/p_-}$ y $K_1 R_w\le P\le C K_1 R_w$ con $C$ absoluto. En los $m-1$ primeros tramos de duración $w$ pedimos el desplazamiento $\lfloor wv'(r)\rfloor$. En el último se ajusta por a lo sumo $P$ para alcanzar el residuo elegido. Todos los desplazamientos se fijan antes de revelar estos relojes. La versión de (Ban) para tolerancia fija $O_{K_1}(R_w)$ se obtiene ajustando la pendiente por (CU), como en [cruces.md](cruces.md) §2. El ancho necesario sólo exige elegir $K_1$ grande para los puentes en su pendiente ajustada. Fuera de fallos de acceso de probabilidad $o(1)$ la pérdida se acota por una suma de costos no negativos con media a lo sumo
$$
C_{K_1}m B_w\le C'_{K_1} JH(A/K_1)^{-2(p_--1)/(p_-+1)} .
$$
Las constantes de los puentes se mantienen al avanzar suficientemente en el récord para cada $A,J$ fijos. Se obtiene lo pedido por Markov al elegir $A$ grande y luego $J$ grande.

Como el directo está anclado en cero y la máscara corregida tiene máximo cero, condicionalmente en $E$ con probabilidad al menos $3/4$ resulta
$$
Y_{3T}\ge 3Tv(r)+3z_*JH/4.
$$
Sin condicionar, la probabilidad de superar $3Tv(r)+z_*JH/4$ es a lo sumo $1/4$ para $J$ grande. En efecto basta sumar el máximo del directo corregido al inicio, de media $O_A(H)$ por (Rango), y el exceso del premio inclinado máximo de la losa, cuya parte positiva tiene media $O_A(J^{1/p_-}H)$ por (TodoAnillo) de [objetivo.md](objetivo.md) §18.3. La cota superior por comparación con la recta no tiene restricción inferior de período.

Por lo tanto en todos los umbrales entre $3Tv(r)+z_*JH/4$ y $3Tv(r)+z_*JH/2$,
$$
\mathbb E[\mathbf1_{\{Y_{3T}\ge z\}}(\mathbf1_E-q)]\ge q/2 .
$$
Aplicando la isometría en el primer tercio como en §5.3 se obtiene $\int_{2T}^{3T} C_\nu(s)\,ds\ge c_J H$ con la **misma constante para todas las leyes**. Las proporciones de $P,T$ son las de (VentanaOculta), y $TH/P^2$ queda separado de cero. Esto prueba el teorema.

**Una elección sin máximos espaciales.** Con $J_0$ uniforme en un período, elegimos $b_{J_0}=rJ_0$ y $b_x=-\infty$ en los otros residuos, extendiendo por torsión. Entonces
$$
g_i(s;h,z)=\frac1P\mathbb E_\omega
\#\{x\bmod P:h_x(s)+rx<z\le h_x^{\mathrm{ins},i}(s)+rx\}.
$$
La altura $h^{\mathrm{ins},i}$ incorpora la marca de prueba en $i$ al comienzo. De este modo se puede intentar (MascaraLibre) contando los sitios del ciclo que cambian de lado respecto de una altura común. La esperanza de ese conteo, dado el perfil al inicio, es la que se eleva al cuadrado.

## 7. Longitudes de las familias en el anillo

**Resultado bajo (CU).** Adaptamos [objetivo.md](objetivo.md) §§20–21 a un período completo de destinos. En los tiempos que se usarán, los caminos dan muchas vueltas y en general no se pueden sustituir los relojes de la recta por los periódicos. Se conserva la posibilidad de quitar tanto la amplitud de la respuesta como la marca de ensayo.

En la actualización de la altura elegimos el antepasado de la izquierda si $\chi_i(h)=\mathbf1_{\{h_{i-1}\ge h_i\}}$ vale uno y el del mismo sitio en caso contrario. Sirve también la desigualdad estricta, con la misma elección en toda la construcción. En el levantamiento, $F_i(s)$ es la primera fila cuyo origen inicial es al menos $i$. Parte de $i$ y avanza una unidad en una marca de su posición si allí $\chi=1$. Es la regla de [etiqueta_marcador.md](etiqueta_marcador.md) §4, por monotonía del mapa de antepasados en el levantamiento. Entonces
$$
D_i(s)=F_{i+1}(s)-F_i(s),\qquad
m_i(h,s)=\mathbb E_\omega[D_i(s)\mid h],\qquad
B_P(s)=\mathbb E_h m_0(h,s)^2 .
$$
Se cuentan todos los destinos de un período, por origen módulo $P$. Como $F_{i+P}=F_i+P$, se tiene $\sum_i D_i=P$ exactamente. El cuadrado usa dos futuros independientes con el mismo directo ordinario y equivale a promediar primero el destino sobre un período. En concreto, la probabilidad de coincidencia de orígenes para dos destinos uniformes independientes con esos dos futuros es $B_P(s)/P$.

Sea $2<p\le3$. Con los períodos pares, las masas enteras y la uniformidad local en pendientes de §6 se cumple
$$
\boxed{\displaystyle
 \Delta_a(r)=O(a^p)
\quad\Longleftrightarrow\quad
 \frac{T^2}{P^5}\int_{2T}^{3T} B_P(s)\,ds\longrightarrow 0
 \quad\text{si}\quad P^{4/3}=o(T),\quad T=o(P^{2p/(p+1)}) .}
\tag{FamiliaAnillo}
$$
En el sentido directo se obtiene $\int_0^{3T} B_P(s)\,ds\le C P T^{2/p}$ para $P/400\le T\le(P/2)^{2p/(p+1)}$. Para la potencia tres, en la ventana de (FamiliaAnillo) bastaría demostrar $\int_{2T}^{3T} B_P(s)\,ds\le C P^2$, o por ejemplo $B_P(s)\le C P^2/s$. Estas últimas estimaciones independientes siguen pendientes.

### 7.1. Isometría y ecuación de los hijos

Para la necesidad se revela el directo y luego los relojes en la predicción de la media sobre $x$ de $h_x(3T)+rx$. La respuesta a una marca en $(i,u)$ es al menos $m_i(h(u-),3T-u)/P$ tras predecirla, pues cada camino seleccionado con ese origen en el corte gana al menos uno. Por la isometría y la estacionariedad en gradientes, como en (SaltoFamilia) de [objetivo.md](objetivo.md) §21,
$$
\frac1P\int_0^{3T} B_P(s)\,ds
\le\mathbb E_h\operatorname{Var}_\omega\left(\frac1P\sum_x h_x(3T)\ \middle|\ h\right)
\le C T^{2/p}.
$$
En la última cota usamos (TiempoMascara) de [multilineas.md](multilineas.md) §18.1 con máscara de un sitio en tres tramos de longitud $T$. En cada tramo se retrocede el destino en $d=\lfloor Tv'(r)\rfloor$ y se predice con la altura en ese origen menos $rd$ más $Tv_P(r)$. El error de la suma de los tres tramos tiene segunda norma $\le C T^{1/p}$ en cada destino y se usa la desigualdad triangular al promediar. Esto implica el límite porque $T^{2+2/p}/P^4\to0$.

Para retirar una marca inicial escribimos $\widehat m_i(h,s)=m_i(\Phi_i h,s)$ y $\widehat B_P(s)=\mathbb E_h\widehat m_0(h,s)^2$. La ecuación por la primera marca es
$$
\partial_s m_i=\mathcal L m_i-\chi_i\widehat m_i+\chi_{i+1}\widehat m_{i+1}
$$
por la partición de los destinos entre los hijos. La tasa total es finita y $0\le m_i,\widehat m_i\le P$. Multiplicando por $2m_i$, sumando y usando la identidad del cuadrado en la ley ordinaria,
$$
 B_P'=-\frac1P\mathbb E_h\sum_{i,j}(\nabla_j m_i)^2
 +\frac2P\mathbb E_h\sum_i(m_{i-1}-m_i)\chi_i\widehat m_i,\qquad
 \nabla_j m_i=m_i(\Phi_j h,s)-m_i(h,s).
\tag{EnergiaFamilia}
$$
Por el término $j=i$,
$\widehat B_P\le 2B_P-2B_P'+4\sqrt{B_P\widehat B_P}\le 10 B_P-2 B_P'+\widehat B_P/2$.
Como $B_P\le P$ por la suma de las masas y rotación,
$$
\int_{2T}^{3T}\widehat B_P(s)\,ds\le20\int_{2T}^{3T}B_P(s)\,ds+4P .
\tag{RetirarAnillo}
$$

### 7.2. El corchete de destino uniforme en el fallo

Tomamos $A,J,P,T$ y el evento $E$ de §6, con $A,J$ fijos. Recordemos $P\asymp\sqrt{tH}$, $T\asymp t$, $H\to\infty$, $H^2=o(t)$, $t\le H^p$. Tomamos $X$ uniforme en el período, independiente y **oculto**. Escribimos
$$
 Y=h_X(3T)+rX-3Tv(r),\quad
 I=[z_* JH/4,z_* JH/2],\quad
 \varphi(y)=\int_{-\infty}^y\mathbf1_I(a)\,da .
$$
Anclamos $h_0(0)=0$ una sola vez. La estimación de §6 integrada en el intervalo $I$ da $\mathbb E[\varphi(Y)(\mathbf1_E-q)]\ge q|I|/2$, donde $q=\mathbb P(E)\ge\pi^J$. Revelamos sólo $h$ y los relojes hasta $u$, con filtración $\mathcal F_u$. Usamos
$$
 \|g\|_*^2=\int_0^{3T}\mathbb E\sum_{i\bmod P}|g_i(u)|^2\,du,\qquad
 G_i(u)=\mathbb E[\Delta_{i,u}\varphi(Y)\mid\mathcal F_{u-}] .
$$
Aquí $\Delta_{i,u}$ inserta una marca. Como $E$ es medible al tiempo $T$ e independiente de la entrada, por Cauchy–Schwarz e isometría
$$
 \|\mathbf1_{\{u\le T\}}G\|_*\ge c H .
\tag{PrimerTercio}
$$
La constante puede depender de $A,J$. Probaremos que, para $p_{i,u}=\Delta_{i,u}Y$,
$$
\left\|\mathbf1_{\{u\le T\}}
 \left(\mathbb E[(\Delta_{i,u}\varphi(Y))\mathbf1_{\{p_{i,u}>L\}}\mid\mathcal F_{u-}]\right)_{i,u}\right\|_*
 \le C e^{-dL}H+o(H)\qquad (L\ge3).
\tag{AmplitudAnillo}
$$
Una vez probada, fijamos $L$ grande y avanzamos en el récord. Si $0<p_{i,u}\le L$, todo óptimo posterior a la marca ensayada usa el sitio $i$ justo después de ella, pues sin la marca cualquier otro camino conservaría su premio. Así el vector restante en (PrimerTercio) está acotado en cada coordenada por $L\widehat m_i(h(u-),3T-u)/P$. Por estacionariedad y (RetirarAnillo),
$$
 \boxed{\displaystyle
  c H^2\le\frac1P\int_{2T}^{3T}\widehat B_P(s)\,ds,\qquad
  \int_{2T}^{3T}B_P(s)\,ds\ge c' P H^2.}
\tag{LongitudGrande}
$$
Esto contradice el límite de (FamiliaAnillo) porque $TH\asymp P^2$. Para $p=3$ se tiene además $H^2/P\to\infty$ en el fallo.

### 7.3. Afinidad con el destino oculto

Damos los detalles de (AmplitudAnillo). Para cada posible $X$ sea $b_i(u)$ la máscara traspuesta a $u$ desde el sitio $X$ a $3T$, con $b_X(3T)=rX$ y valor $-\infty$ en los otros residuos, extendida por torsión. Sea $M=Y+3Tv(r)$, de modo que $M=\max_i(h_i(u)+b_i(u))$. Para $\theta>0$ fijo ponemos
$$
 Z_i(u)=\exp\{\theta(h_i(u)+b_i(u)-M)\},\qquad
 w_i(u)=\mathbb E[Z_i(u)\mid\mathcal F_u],\qquad
 v_i(u)=\mathbb E[p_{i,u}\mid\mathcal F_{u-}].
$$
La exponencial es cero sin acceso. Se tiene $\|v\|_*\le C H$ por la isometría para la media sobre $X$ y los momentos de los premios en el récord. En detalle, la oscilación inicial corregida tiene segunda norma $\le C H$ por (Rango) de [cruces.md](cruces.md) §3. El exceso superior se paga con (TodoAnillo) de [objetivo.md](objetivo.md) §18.3. Para el déficit desde la recta se dividen los $3T$ en un número fijo de tramos comparables a $t$ suficientemente cortos para (Ban). Hacia cada destino dado se retrocede el desplazamiento característico en cada tramo y se suman sus déficits de segunda norma $O(H)$, salvo error de falta de acceso menor que toda potencia inversa de $t$, en el que basta el camino vertical. Todos estos costos son uniformes en el destino.

Como en (AfinFinita) y (RaroFinito) de [objetivo.md](objetivo.md) §20.2,
$$
\begin{aligned}
 \|w\|_*&\le C_\theta H,\\
 \left\|\mathbf1_{\{u+a\le3T\}}
 \left(\mathbb E[Z_{i-1}(u)\mathbf1_{E_{i,u}}\mid\mathcal F_u]\right)_{i,u}\right\|_*
 &\le C_\theta H[(1+a)\sqrt\epsilon+e^{-c_0a}].
\end{aligned}
\tag{AfinAnillo}
$$
En la segunda línea $a\ge1$ es determinista y $E_{i,u}$ usa sólo los relojes de $(u,u+a]$ y auxiliares independientes del destino, con probabilidad a lo sumo $\epsilon$.

Para comprobar los cambios en esa prueba, se toma $W=1$ y se usa la función identidad en lugar de $\psi$. En una losa de largo $a$ y para $n\ge0$ avances en el levantamiento, sean $X_{i,n}$ la exponencial del premio de la losa con parámetro $\theta$ y
$$
 B_{i,n}=\mathbb E\big[\min(1,e^{\theta(h_i(u)+b_{i+n}(u+a)-M)})\mid\mathcal F_{u+a}\big] .
$$
Se tiene $X_{i,n}B_{i,n}\le w_{i+n}(u+a)$ y $w_i(u)\le\sum_n\mathbb E[X_{i,n}B_{i,n}\mid\mathcal F_u]$ por corte del camino. Estas comparaciones usan el mismo $X$ oculto en ambas máscaras, integrado antes de elevar al cuadrado. Valen incluso para $n\ge P$, usando los levantamientos. El acceso a $n$ exige $n$ marcas sucesivas de la cadena más rápida, con esperas exponenciales independientes aun al recorrer varias vueltas por la propiedad fuerte de Markov de los relojes. Por eso se paga en norma el factor $\mathbb P(\operatorname{Pois}(a)\ge n)^{1/2}\|w\|_*$ por Cauchy–Schwarz, reemplazable por $\sqrt\epsilon\|w\|_*$ con el evento indicado. Se trasladan los sitios y el tiempo en la norma integrada.

Para la contracción se fija $a$ grande por (AfinDos), luego se trunca en $n$ fijo por la cola de acceso. En los $n$ retenidos el premio tiene la ley de la recta para $P>n+1$. El cambio en la función recortada de $M$ se acota por $\theta|\Delta M|$ al insertar una marca intermedia, porque el numerador de la exponencial no se altera. Se aplica (DenDos) en la norma integrada como en §20.2 de la nota citada, con costo $\theta l(n+1)a\|v\|_*$ para una prueba acotada por $l$ que usa sólo esas filas en la losa. La prueba es independiente de $X$ y al predecir el cambio se promedia éste también. Así
$\|\mathbf1_{\{u+a\le3T\}} w\|_*\le(5/8)\|w\|_*+C_\theta\|v\|_*$.
En los últimos $a$ instantes basta $\sqrt{aP}=o(H)$ pues $P/H^2\asymp\sqrt{t/H^3}\to0$ en el fallo. Esto prueba la primera línea. La segunda usa la comparación por acceso ya indicada hasta $4a$ y la cola para los demás $n$, sin contracción a tiempos crecientes.

### 7.4. Gradiente de una máscara después de muchas vueltas

Se trabaja en $0\le u\le T$. Sea $a=P/10$. Para cada par determinista $(i,u)$, fuera de un suceso de los relojes futuros y auxiliares de probabilidad $O_D(P^{-D})$ para todo $D$, simultáneamente para todos los destinos $X$ se tiene
$$
 b_i(u),b_{i-1}(u)\text{ finitos},\qquad
 b_i(u)-b_{i-1}(u)\le b_i^+(u)-b_{i-1}^+(u),
\tag{CompararAnillo}
$$
donde $b^+$ es la máscara traspuesta de **la recta** a duración $a$ con entrada $b_y^+(u+a)=r'y+\max(0,r')$, $r'=r+d_0$ con $d_0>0$ pequeño fijo dentro de la ampliación compacta.

Primero, con el margen de error indicado, para todo $X$ la máscara en $u+a$ es finita y su oscilación corregida es $\le\epsilon a$ para cualquier $\epsilon>0$ fijo. Para verlo, en $3T-u-a\asymp t$ dividimos en un número acotado de tramos de duración comparable a $t$, suficientemente cortos para (Ban). Desde cada origen hasta cada destino fijamos desplazamientos característicos redondeados en los primeros tramos y en el último ajustamos en a lo sumo $P$ para alcanzar el residuo del destino. Todos tienen tolerancia de un múltiplo fijo del radio correspondiente. La pérdida frente a $(3T-u-a)v(r)$ del premio inclinado de la conexión tiene norma de cualquier orden fijo acotada por $C_q H$ fuera de la falta de acceso, por [cruces.md](cruces.md) §2. La cota superior es (TodoAnillo). El costo de unir los $P^2$ pares se paga por Markov a orden suficientemente grande porque $H/P=O(P^{-1/3})$ por $H^2=o(t)$ y $P\asymp\sqrt{tH}$.

En la losa $(u,u+a]$ se extienden a la recta los relojes de las filas entre $i-1$ e $i+\lfloor P/2\rfloor$, completándolos por auxiliares independientes. Salvo error exponencial en $P$, los caminos desde $i-1,i$ quedan en esas filas por la cadena más rápida. Para la recta traspuesta de pendiente $y$ usamos el máximo desde una fila dada del premio más $y$ por el desplazamiento. Difiere de $av(y)$ en a lo sumo $\epsilon a$ salvo error exponencial por [C] (Gauss), pues salvo una constante corresponde al máximo de dos vecinos del reflejado desde una recta. Usamos esta cota en $r,r',r+\delta$ con $\delta>0$ fija pequeña.

Si $\kappa,K>0$ son cotas inferior y superior del error de la tangente de $v$ dividido por el cuadrado del desplazamiento, un óptimo para $b^+$ desde $i-1$ recorre al menos $a(v'(r)+\kappa d_0-2\epsilon/d_0)$ filas por comparación con $r$. Un óptimo para $b$ desde $i$ tiene premio inclinado a $r$ a distancia a lo sumo $\epsilon a$ del óptimo a $r$ por la oscilación en $u+a$. Por comparación con $r+\delta$ recorre a lo sumo $a(v'(r)+K\delta+3\epsilon/\delta)$ filas. Tomando $\delta$ pequeña según $d_0$ y después $\epsilon$ pequeña, el primero termina estrictamente a la derecha del segundo. Tras intercambiar las colas al encuentro se obtiene (CompararAnillo). La falta de acceso queda excluida por la finitud de la máscara ya en $u+a$.

El lado derecho de (CompararAnillo) está acotado por el mayor de dos gradientes reflejados vecinos de la recta. Para $l$ entero grande y $l\le P^{1/4}$, el evento de que alguno llegue a $l$ se cubre como en [objetivo.md](objetivo.md) §20.3 por testigos de (Orden) entre rectas en [palm_unidades.md](palm_unidades.md) §2. En concreto, se comienza con duración $l$ y pendiente $r'+d_1$ y se pasa por $s_j=L_*^j l$, pendientes $r'+d_1\vartheta^j$, hasta $s_m\le a<s_{m+1}$, cerrando con $r'$ a duración $a$. Aquí $d_1>0$ deja margen en el compacto, $\vartheta$ es suficientemente pequeña y $L_*\vartheta^4\ge2$. El primer testigo cuesta $Ce^{-cl}$ por (Gauss). El del enlace $j$ utiliza relojes hasta $s_{j+1}$, o hasta $a$ en el cierre, con probabilidad $\le C(1+s_j)^2e^{-c 2^j l}$. Cada testigo es independiente del destino oculto. Aplicando (AfinAnillo) por separado y sumando las series obtenemos, para $l\le P^{1/4}$ y con constantes $d>0$ independientes de $\theta$,
$$
\begin{aligned}
 \mathbb P(b_i^+(u)-b_{i-1}^+(u)\ge l)&\le Ce^{-dl},\\
 \left\|\mathbf1_{\{u\le T\}}
 \left(\mathbb E[Z_{i-1}(u)\mathbf1_{\{b_i^+(u)-b_{i-1}^+(u)\ge l\}}\mid\mathcal F_u]\right)_{i,u}\right\|_*
 &\le C_\theta H e^{-dl}.
\end{aligned}
$$
Para $l$ acotado basta (AfinAnillo). Las excepciones de (CompararAnillo) se tratan aparte. No se les pide una cota exponencial uniforme hasta $P^{1/4}$.

Finalmente el recorte cuesta a lo sumo $|I|=O(H)$ en cada respuesta. Por la probabilidad absoluta se pueden quitar las excepciones y los casos en que el gradiente de $b^+$ alcanza $\lfloor P^{1/4}\rfloor$, con costo $o(H)$ en la norma integrada ya que $TP$ es polinómico en $P$. En el resto, si $p_{i,u}>L\ge3$, la marca utiliza la rama de $i-1$ y
$$
 p_{i,u}=1+h_{i-1}(u)+b_i(u)-M\le 1+b_i^+(u)-b_{i-1}^+(u).
$$
En el rango $l\le b_i^+(u)-b_{i-1}^+(u)<l+1$ se tiene también $M-h_{i-1}(u)-b_{i-1}(u)\le l+2$, por lo que la respuesta es a lo sumo $(l+2)e^{\theta(l+2)}Z_{i-1}(u)$. Se suma en $l>L-2$ tomando $\theta<d/2$. Esto prueba (AmplitudAnillo) y completa (FamiliaAnillo).

## 8. Duración de la competencia entre dos cambios de ganador

**Resultado en el anillo.** Damos una identidad de tiempo de fusión y una condición equivalente para la presión. La ley de muestreo carga dos cambios simultáneos de origen causados por una sola marca, con máscaras independientes dado el directo. El tiempo se mide en el pasado real del directo, común a ambos ensayos.

### 8.1. Transferencia de la ley de un marcador

Sea $P\ge3$ y $r=k/P$, con $k$ entero. Tomamos una historia estacionaria de gradientes enteros del directo, cíclicamente invariante, con relojes futuros independientes del pasado. Basta construir cada horizonte pasado con entrada ordinaria y usar consistencia por estacionariedad. Usamos el marcador positivo de [marcadores.md](marcadores.md) §1 con máscara independiente $b^{k+1}$ de torsión $k+1$. Para $Q_j=h_j+b_j^{k+1}$, de torsión uno, sea $X$ el residuo de récord estricto desde la izquierda. Es el primer máximo de $Q$ en cualquier período, porque el máximo del período anterior es una unidad menor. Escribimos
$$
 U_x(h)=\mathbb P_b(X=x),\qquad \chi_j=\mathbf1_{\{h_{j-1}\ge h_j\}},\qquad y_j=j-\chi_j,\qquad
 \kappa_j(x)=x-\chi_j\mathbf1_{\{x=j\}}
$$
en residuos. Antes de promediar la máscara, $X'_j=X(\Phi_j h,b^{k+1})$ coincide con $X$ o es $j$. En efecto sólo se eleva ese residuo, y en caso de alcanzar el máximo antiguo se aplica la misma prioridad de orden en un período fijo. Por tanto, para
$$
 \tau_{j,z}(h)=\mathbf1_{\{z\ne y_j\}}\mathbb P_b(X=z,\ X'_j=j),
 \qquad \lambda_j(h)=\sum_z\tau_{j,z}(h)
$$
se tiene
$$
 \nu_j(h)=(\kappa_j)_\#U(\Phi_j h)-U(h)
 =\sum_z\tau_{j,z}(h)(e_{y_j}-e_z),\qquad
 \sum_j \nu_j(h)=0 .
\tag{Transferir}
$$
Aquí $e_x$ es el vector unitario. La última igualdad es (Origen) de la nota citada. En detalle, al trasponer la marca de $j$ el máximo del par $j-1,j$ se mantiene y el primer ganador de ese par pasa por $\kappa_j$ si en el problema directo estaba en $j$. Se verifica en un período que contenga el par en ese orden. En caso de empate de las dos ramas para el nuevo valor, se toma primero la izquierda. Así $X(h,\Psi_j b)=\kappa_j(X'_j)$ y se usa estacionariedad de los gradientes de $b$ tras sumar en $j$.

Definimos
$$
 B_*=\mathbb E_h\sum_x U_x^2,\qquad
 \Lambda=\mathbb E_h\sum_j\lambda_j^2 .
$$
Siempre que $\Lambda>0$, elegimos la historia del directo hasta cero y los tres residuos $j,z,w$ con ley
$$
 \mathbb Q(F)=\frac1\Lambda\mathbb E\sum_{j,z,w}
     \tau_{j,z}(h(0))\tau_{j,w}(h(0))\mathbf1_{F(j,z,w)} .
\tag{LeyRivales}
$$
Se permite $z=w$. Incluso en el caso $X=j$ puede haber transferencia al padre $y_j=j-1$. Nunca se exige que los dos rivales sean distintos. La elección altera la ley marginal del directo.

### 8.2. Identidad exacta

En la historia anterior a cero sean $A_s(x)$ el antepasado elegido en $-s$ del sitio $x$ al tiempo cero, con la misma regla $\chi$, y
$$
 L_{a,b}=\inf\{s\ge0:A_s(a)=A_s(b)\},\qquad
 L=\min(L_{y_j,z},L_{y_j,w}).
$$
Se incluyen en el pasado las marcas atravesadas al retroceder y se puede tomar el valor tras el cruce en el parámetro $s$. La igualdad de dos antepasados en residuos persiste al retroceder más. Se tiene $L_{z,z}=0$. Definimos
$$
 R(s)=\mathbb E\sum_x\left(\sum_{a:A_s(a)=x}U_a(h(0))\right)^2 .
$$
Esta esperanza es ordinaria. Es la probabilidad de origen común de dos marcadores tomados en cero, al retroceder por los mismos relojes durante $s$. Entonces $R(0)=B_*$, y
$$
\boxed{\displaystyle
 1-R(s)=\Lambda\,\mathbb E_{\mathbb Q}
 \left[(L-s)^++(L-\max(s,L_{z,w}))^+\right].}
\tag{DuracionRivales}
$$
En particular
$$
 \frac{1-B_*}{2}\le\Lambda\,\mathbb E_{\mathbb Q}L\le1-B_* .
\tag{MediaRivales}
$$

**Prueba.** Partimos en tiempo cero y corremos hacia adelante, llamando $A_{0,u}$ al mapa que lleva un sitio en $u$ a su antepasado inicial. Las componentes de
$$
 M(u)=(A_{0,u})_\# U(h(u))
$$
son martingalas acotadas por (Transferir). Una marca de $j$ produce salto $(A_{0,u-})_\#\nu_j(h(u-))$. La esperanza de $\sum_xM_x(u)^2$ es $R(u)$ por estacionariedad conjunta. Por isometría,
$$
 R(b)-R(a)
 =\int_a^b\mathbb E\sum_j\|(A_{0,u})_\#\nu_j(h(u))\|_{\ell^2}^2\,du
 \qquad(0\le a\le b).
$$
Al expandir el cuadrado, la pareja $z,w$ aporta su peso multiplicado por
$$
 \mathbf1_{\{A_{0,u}(z)\ne A_{0,u}(y_j),\ A_{0,u}(w)\ne A_{0,u}(y_j)\}}
 \left(1+\mathbf1_{\{A_{0,u}(z)=A_{0,u}(w)\}}\right).
$$
Se traslada cada tiempo determinista $u$ al instante cero. Así el integrando es $\Lambda\,\mathbb E_{\mathbb Q}[\mathbf1_{\{u<L\}}(1+\mathbf1_{\{L_{z,w}\le u\}})]$ salvo extremos irrelevantes en la integral. El cambio de historia conserva el sesgo sobre el **extremo posterior**. No se sustituyó la ley del pasado dado $h(0)$ por unos relojes frescos.

Finalmente $R(b)\to1$ a período y masa fijos. Se puede aplicar la palabra de [etiqueta_marcador.md](etiqueta_marcador.md) §1. Dos barridos acotan el rango corregido uniformemente en la entrada a período fijo. Después se repite la marca de cero hasta dominar a las otras filas en $[0,P)$ y se actualiza $1,\ldots,P-1$ en orden. Todas las filas tienen el mismo origen en residuos. Esa palabra aparece casi seguramente en tiempo finito por ensayos independientes y persiste la coincidencia. Con $b\to\infty$ en la integral y Tonelli se obtiene (DuracionRivales).

### 8.3. La intensidad de la transferencia

En las hipótesis de [objetivo.md](objetivo.md) §§14–17, bajo (CU), localmente en la pendiente se cumple
$$
 \boxed{\displaystyle c D_k\le B_*\le D_k,\qquad
              c' B_*\le \Lambda\le20 B_* .}
\tag{TasaRivales}
$$
En efecto podemos acoplar $b^{k+1}$ con una máscara $b^k$ de torsión $k$ de modo que la diferencia sea una escalera no decreciente de un salto unitario por período. Si $i$ es el único ganador para $h+b^k$, entonces $X=i$ al comparar con cada sitio de $[i-P+1,i)$. Si $X=i$ entonces $i$ es ganador, posiblemente empatado, para $h+b^k$, por el margen entero de al menos uno frente a esos sitios en el paisaje de torsión uno. Así $g_i\le U_i\le m_i^{\rm gan}\le u_i^k$, donde $g_i,m_i^{\rm gan}$ son las probabilidades de ganador único y de ganador de [objetivo.md](objetivo.md) §16.3. Se aplica (Coincidencia).

Para la cota superior de $\Lambda$ usamos $\lambda_j\le U_j(\Phi_j h)$ y la ecuación de §7.1 con $m_i$ reemplazada por $U_i$ y derivada temporal cero, que es (Transferir). El mismo cálculo del cuadrado muestra $\mathbb E\sum_j U_j(\Phi_j h)^2\le20 B_*$.

Para la inferior, por $U_i\le u_i^k$, (DirectoDos) de [objetivo.md](objetivo.md) §17.2 y la primera comparación, fijamos un entero $N$ grande tal que
$$
 \mathbb E\sum_i U_i(h)^2\mathbf1_{\{h_i-h_{i-1}\le N\}}\ge B_*/2.
$$
Con esa condición, el origen $i$ pierde todos sus descendientes antes del tiempo uno con probabilidad al menos $\epsilon_N>0$ uniforme. En las filas $i-1,i,i+1$ pedimos la palabra exacta de $N+1$ marcas en $i-1$ y luego una en $i$, sin otras marcas de esas tres filas hasta uno. La altura en $i-1$ crece al menos $N+1$, la rama elegida en $i$ viene de allí y no hubo transmisión del origen $i$ hacia $i+1$. Los relojes restantes no perjudican estas conclusiones. En ese evento $M_i(1)=0$. Por la isometría en §8.2,
$$
 2\Lambda\ \ge\ R(1)-R(0)
 =\mathbb E\sum_i (M_i(1)-U_i(h(0)))^2
 \ \ge\ \epsilon_N B_*/2 .
$$
Esto prueba (TasaRivales), incluyendo $\Lambda>0$.

En particular, bajo (CU), (Difusion) de [multilineas.md](multilineas.md) §24 y la potencia previa $p_0>2$ dan $B_*\to0$ localmente y, para $2<p\le3$,
$$
 \boxed{\displaystyle
 \Delta_b(r)=O(b^p)\qquad\Longleftrightarrow\qquad
 \mathbb E_{\mathbb Q} L\ge c_K P^{2(p-2)/(p+1)}
 \quad (k/P\in K,\ P\text{ grande}).}
\tag{CriterioRivales}
$$
Se usa la equivalencia para masas enteras, con el redondeo y la interpolación de [objetivo.md](objetivo.md) §14.1. Para $p=3$ queda por demostrar de manera independiente la cota inferior $c_K\sqrt P$. El tiempo de una única fusión con un rival tomado en la ley ordinaria no es el tiempo de (LeyRivales).

## 9. La cola de esa duración en el fallo

**Resultado condicional al fallo de la potencia $p$ bajo (CU).** Con las escalas de [sincronizacion.md](sincronizacion.md) §1 podemos elegir $P$ par, $P/R\to A$ con $A$ grande fijo y $k$ entero más cercano a $P\rho$, de modo que
$$
 \boxed{\displaystyle
 \Lambda\asymp H^2/t,\qquad
 \mathbb E_{\mathbb Q}L\asymp t/H^2,\qquad
 \mathbb Q(L>t)\asymp H^{-2}.}
\tag{ColaRivales}
$$
Las constantes pueden depender del $A$ elegido. El punto adicional respecto de (MediaRivales) es que una parte fija del primer momento viene de tiempos de al menos $t$.

### 9.1. Escalas y parte superior

Se tiene $D_k\asymp_A H^2/t$ por [multilineas.md](multilineas.md) §§24.3–24.4 y 29.1. Para la inferior se usa la sucesión de puentes altos desde un máximo inicial y la prolongación a todos los destinos. El redondeo a $r=k/P$ cuesta a lo sumo $O(t/P)=o(H)$ en cada losa, por $t/H^3\to0$. Se pueden fijar los desplazamientos de la prolongación correspondientes a $\rho$. Para la superior se paga el rango inicial corregido y los errores de los premios hacia todos los destinos en segunda norma $O_A(H)$ durante $t$, por (Rango) y (SimN) como en [sincronizacion.md](sincronizacion.md) §2. Se aplica la isometría a la martingala de $\mathcal H_k$. Por §8 se obtienen las dos primeras estimaciones y el mayorante de la tercera por Markov.

Como el evento exitoso de sincronización une todos los orígenes, incluso con la elección de empates de §8, se tiene además
$$
 \Lambda\,\mathbb E_{\mathbb Q}(L-s)^+\le 1-R(s)\le C_A e^{-c_A s/t}
\tag{RestoRivales}
$$
por (DuracionRivales) y (ColaSinc) de aquella nota. El último mayorante se usa en la ley ordinaria para la probabilidad de que falte el bloque exitoso. No se aplicó la independencia de los bloques bajo $\mathbb Q$.

### 9.2. Forzar dos marcadores distantes

Elegimos $A=J^{6/5}$ para un entero $J$ grande fijo. Éste se usa para ubicar los marcadores, y puede ser distinto del número de losas de la prueba de sincronización una vez fijado $A$. Sean $u=\tau t$, $T=Ju$, $n=c u+O(R)$ y $\pi,z>0$ los parámetros de puente alto de [objetivo.md](objetivo.md) §18.4, reduciendo $z$ si hace falta. Escribimos $r'=(k+1)/P$. Por el mismo redondeo, los puentes de premio alto inclinado a $r'$ ganan al menos $uv(r')+zH$.

Afirmamos que desde cada sitio determinista $x$, para una máscara estacionaria $b^{k+1}$ independiente y un $h$ fijo con
$$
 \operatorname{osc}(h_i+ri)\le zJH/8 ,
$$
se tiene
$$
 \mathbb P_b(d_P(X,x)<P/10)\ge\pi^J/2 .
\tag{PonerRival}
$$
Aquí $d_P$ es la distancia cíclica. Para ello construimos la máscara trasponiendo un tramo de duración $T$ desde una máscara estacionaria terminal $\widetilde b$ independiente. Por (EscalaAnillo) de [objetivo.md](objetivo.md) §18.3, la oscilación de $\widetilde b_j-r'j$ tiene media $O(A^{2/(p_-+1)}H)=o_J(JH)$. Pedimos que sea a lo sumo $zJH/8$. Independientemente, exigimos los $J$ puentes altos sucesivos en bandas de radio $D_*R$ desde $x$ a $x+Jn$, como en §18.4 de la nota citada. Denotamos ese último evento por $E$, de probabilidad al menos $\pi^J$.

Salvo error condicional en $E$ que se hace pequeño al elegir $J$ grande, todo camino de duración $T$ desde $y$ con $d_P(y,x)\ge P/10$ tiene premio inclinado a $r'$ a lo sumo $Tv(r')+zJH/2$. Para los que evitan las bandas de los puentes en toda la losa basta (TodoAnillo) a duración $T$, pues la existencia de uno de esos caminos con premio elevado se decide con los relojes exteriores a las bandas. Su probabilidad ordinaria es $O((1+A)e^{-c_1 J^{1-1/p_-}})$. Se incluyen en la definición de visita los dos lados de cada marca y los márgenes de las bandas que contienen los relojes consultados.

Si hay visita en un instante $v\in[0,T]$, el desplazamiento $l$ antes o hasta esa visita cumple
$$
 |l-v'(r')v|\ge P/10-O(R)-T|n/u-v'(r')|\ge P/20
$$
para $J$ grande, pues $T|n/u-v'(r')|=O(JR)=o_J(P)$. Esto vale también al pasar a residuos, restando cualquier múltiplo de $P$ en la distancia cíclica. Tomamos $e=\theta P/T$ con $\theta>0$ fijo pequeño. Aplicamos (SubBanda) de [objetivo.md](objetivo.md) §18.5 en $r',r'\pm e$. Son perturbaciones $O_J(R/t)$ y la prueba diádica de ese control vale con estas tres pendientes. En cada losa se piden sus controles a probabilidad ordinaria y se paga sólo $1/\pi$ por el condicionamiento de esa losa. Se tiene simultáneamente, salvo error condicional que tiende a cero al elegir $J$ grande, el mayorante de velocidad más $C J^{1/5}H$ en todo subintervalo de cada losa. Usando el signo de $l-v'(r')v$ en la perturbación de la primera parte y $r'$ en la restante se obtiene por (CU)
$$
 Tv(r')+C J^{6/5}H+C T e^2-eP/20
 \le Tv(r')+C J^{6/5}H-c_2 P^2/T .
$$
La última pérdida es de orden $J^{7/5}H$, suficiente. No se aplicó un control de tiempo fijo directamente al instante aleatorio de visita.

En la ventana de representantes $[0,P)$, el paisaje $h_i+b_i^{k+1}$ se calcula maximizando desde $i$ la suma de $h_i+ri$, del premio inclinado a $r'$, de la máscara terminal corregida en el destino y del término $(r'-r)i\in[0,1)$. Por las dos oscilaciones y la diferencia de premios, ningún $i$ a distancia $\ge P/10$ puede ser el máximo. Esto prueba (PonerRival) tomando los errores condicionales y el de la máscara terminal con suma inferior a $1/2$.

### 9.3. Los orígenes de esos marcadores

Consideremos ahora el tramo **anterior** a la observación, de duración $t$, con su directo ordinario. Con probabilidad al menos $1/2$ en la ley ordinaria, se satisfacen la cota sobre la oscilación de $h$ de §9.2 en el instante de observación y la condición de que todos los antepasados seleccionados en este tramo tienen desplazamiento a distancia menor que $P/20$ de $tv'(r)$.

Detallamos el segundo control para que sus constantes no oculten una pérdida en $A$. La oscilación en la entrada y en la salida es $O(A^{2/(p_-+1)}H)$ en primera media por (EscalaAnillo). Para la cota superior de los caminos usamos (TodoAnillo) en $r\pm e_0$, con $e_0=\theta_0 P/t$ y $\theta_0$ fija pequeña. Salvo error pequeño al aumentar $A$, todo camino con desplazamiento a distancia al menos $P/20$ de $tv'(r)$ tiene premio inclinado a $r$ a lo sumo
$$
 tv(r)+ C(1+\log A)H-c_3 P^2/t
$$
por (CU). Para un minorante simultáneo desde la recta cubrimos un período por $O(A)$ ventanas de radio $R$ y en cada una tomamos los puentes simultáneos desde el origen opuesto a su centro a distancia característica, como en [cruces.md](cruces.md) §3. En cada ventana la tolerancia es ahora un múltiplo **absoluto** de $R$. Así el costo de déficit máximo fuera de excepciones de acceso tiene primera media $\le C A H$ por suma, y las excepciones unidas son $o(1)$ a $A$ fijo. Como $P^2/t\asymp A^2 H$, esta comparación y Markov permiten excluir todos los óptimos desviados incluso tras pagar el rango de la entrada. Las constantes se eligen primero con $J$ grande y luego se avanza en el récord.

Pedimos las dos ubicaciones de (PonerRival) en $0,P/2$ con máscaras independientes dadas las alturas. En el éxito del tramo anterior sus antepasados en $-t$ son distintos. Resulta
$$
 1-R(t)\ge \tfrac12(\pi^J/2)^2=:c_4>0 .
$$
Por (RestoRivales) tomamos $K>1$ fijo grande para que $1-R(Kt)<c_4/2$. La integral de la prueba de (DuracionRivales) da
$$
 c_4/2\le R(Kt)-R(t)\le2(K-1)t\,\Lambda\,\mathbb Q(L>t).
$$
Esto prueba el minorante de (ColaRivales). La duración de orden $t$ con probabilidad de orden $1/H^2$ es compatible con un primer momento $t/H^2=o(\sqrt P)$ en el fallo cúbico. Falta una estimación inferior que impida ese orden.
