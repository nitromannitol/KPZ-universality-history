# OSBD a densidad fija

Equilibrio, curvatura y estructuras integrables

**Nota de trabajo · 12 de diciembre de 2026**

**Pregunta.** ¿Hay una estructura exacta que permita estudiar la deposición balística unilateral cuando el número de columnas es proporcional al tiempo? Tomamos la regla de [GRSZ] con origen en la columna cero. En un reloj de Poisson de tasa uno de la columna $i$ se hace

$$
h_i\longleftarrow 1+\max(h_{i-1},h_i).
$$

Los relojes son independientes. Para la semilla, $h_0(0)=0$ y las demás alturas iniciales valen $-\infty$. Escribimos $n=k-1$ para el número de avances desde el origen hasta la columna observada y $n/t\to c$. El régimen interior de la semilla es $0<c<1$.

**Resultado central.** En la recta entera sea $\eta_i=h_{i-1}-h_i$. Sea $\mathcal{I}$ la clase de leyes de gradientes enteros invariantes en el espacio y estacionarias en el tiempo, con primer momento absoluto finito. Se obtiene, para cada $0<c<1$,

$$
\boxed{\displaystyle
\frac{h_S(t,n)}t\xrightarrow{\mathbb{P}}g(c)
=\min_{\mu\in\mathcal{I}}
\left\{1+(1-c)\mathbb{E}_\mu\eta_0^+ +c\mathbb{E}_\mu\eta_0^-\right\}.}  \tag{V}
$$

La existencia de minimizadores es parte de la prueba. Se construye una ley estacionaria de densidad espacial determinista para cada dirección interior. La corriente en esa ley satisface una ecuación exacta de punto fijo para una cola. Tres densidades deterministas distintas admiten un acoplamiento que expresa la diferencia de velocidades características secantes como intensidad de adelantamientos. La fórmula se prueba con primeros momentos.

**Transformada exacta.** Se construye una jerarquía de operadores de transferencia por excursiones. El ancho completo da la ley en volumen finito. El error a ancho $m$ en el logaritmo del momento exponencial por unidad de tiempo es $O(\log(m+1)/m+1/t)$ para $n\le t$. El primer nivel se reduce a un determinante de tres caminantes. El segundo da una matriz de $169$ estados para una cota superior que separa la forma del valor libre $1+2\sqrt c$ para $0.749\le c<1$. Las secciones 9 a 11 contienen la construcción, la cota y el control del error. En (Fin) y (Dos) se recupera $g(c)$ a partir de matrices finitas de dimensión creciente.

**Alcance.** Los argumentos de esta nota de trabajo prescinden de las estimaciones cerca del eje. No se obtiene una fórmula cerrada para $g$, ni los exponentes KPZ, ni Tracy–Widom a densidad fija. Al final se formula una estimación de respuesta que sería suficiente para el orden KPZ de la varianza.

## 1. Inversión en altura y transferencias de fila

Con semilla en la columna cero, definamos

$$
T_{n,r}=\inf\{s:h_S(s,n)\ge n+r\},\qquad n,r\in\mathbb{Z}_{\ge0}.
$$

El primer acceso a la columna $n$ ya alcanza altura al menos $n$. Se puede construir conjuntamente todo el arreglo con exponenciales independientes $E_{n,r}$ de tasa de la columna $n$ mediante

$$
\begin{aligned}
T_{0,0}&=0,\qquad
T_{0,r}=T_{0,r-1}+E_{0,r},\qquad
T_{n,0}=T_{n-1,0}+E_{n,0},\\
T_{n,r}&=T_{n,r-1}
+E_{n,r}\,\mathbf{1}_{\{T_{n-1,r}>T_{n,r-1}\}},
&&n,r\ge1 .
\end{aligned}                                                       \tag{InvH}
$$

En efecto, si $F_n(u)$ es la primera marca de $n$ estrictamente posterior a $u$, la regla original da $T_{n,r}=F_n(\min\{T_{n-1,r},T_{n,r-1}\})$. Como $T_{n-1,r}\ge T_{n-1,r-1}$ y $T_{n,r-1}\le F_n(T_{n-1,r-1})$, cuando $T_{n-1,r}<T_{n,r-1}$ el nuevo umbral se alcanza en la misma marca que el anterior. La igualdad de los tiempos de columnas distintas tiene probabilidad cero. En el otro caso se espera una exponencial fresca. Condicionando en las columnas anteriores se aplica la propiedad fuerte de Markov del reloj de la columna actual. En los pasos sin espera se completan las variables no usadas con exponenciales independientes. Esto justifica la ley conjunta, incluidas las coincidencias entre niveles de una misma columna.

**Un contraste con las transferencias conmutativas.** Si las tasas de las columnas $0,1,2$ son $\nu,\lambda,\mu$, respectivamente, (InvH) da

$$
T_{2,1}-T_{2,0}
=E_{2,1}\mathbf{1}_{\{E_{0,1}>E_{1,0}\}}
\mathbf{1}_{\{E_{1,1}>E_{2,0}\}}.
$$

Los dos indicadores y el peso son independientes. Por tanto

$$
\mathbb{E} T_{2,1}
=\frac1\lambda+\frac1\mu+
\frac{\lambda}{(\nu+\lambda)(\lambda+\mu)} .
$$

El resultado cambia al permutar $\lambda$ y $\mu$ si son distintas. En particular, los operadores de transición naturales en el índice $n$ para los tiempos de los primeros dos niveles no conmutan al variar las tasas. Este cálculo deja abierta la posibilidad de operadores diferentes o con variables auxiliares.

**La frontera de accesibilidad.** A tasas uno, $T_{n,0}$ es gamma de forma $n$ y tasa uno. Para $n/t\to c<1$ la semilla alcanza la columna con probabilidad tendente a uno y para $c>1$ sucede lo contrario. Si $n=t+x\sqrt t+o(\sqrt t)$, por el teorema central del límite $\mathbb{P}\{h_S(t,n)=-\infty\}\to\Phi(x)$, donde $\Phi$ es la función de distribución normal estándar. La ventana del frente de la semilla exige, por tanto, un tratamiento distinto del interior.

## 2. La forma de la semilla por dualidad

En la recta entera se puede leer una trayectoria desde su extremo final hacia atrás. En cada marca de la fila activa se cobra uno y se elige permanecer o pasar a la fila de la izquierda. Se termina en tiempo cero y se añade la altura inicial. Con la semilla, la trayectoria debe terminar en el origen. Para la comparación con el plano en la semirrecta se permite terminar en cualquier fila no negativa. En ambos casos desde la fila cero sólo se puede permanecer. Esta descripción se deduce por inducción de la regla de actualización. Llamamos libre al modelo de Poisson LPP sobre líneas que permite cambiar de fila sin exigir una marca de llegada. En nuestra escala su forma es $1+2\sqrt c$ por [DNV, corolario 6.5]. El cambio entre $n$ y $n+1$ filas no afecta ese límite.

### 2.1. El potencial de un perfil lineal

Sea $H_t(m)$ el máximo número de marcas para una trayectoria desde $(0,t)$ hacia atrás con exactamente $m$ avances a la izquierda. Su ley es la de $h_S(t,m)$ por traslación. El valor de una opción inviable es $-\infty$. Sea $D_t$ el mayor número posible de avances. La trayectoria que avanza en cada oportunidad encuentra cada nueva fila a la mayor altura temporal posible, y por tanto maximiza el número de avances. Así $D_t$ es Poisson de media $t$. Se puede realizar todo $m\le D_t$ dejando de avanzar a partir del paso $m$. Este argumento da propagación finita para cada observación y justifica la construcción en la recta entera.

Con $M_t$ el número máximo de marcas sobre todas las trayectorias,

$$
\mathbb{P}(M_t\ge r)\le 2^r t^r/r! .                       \tag{Cam}
$$

Para una palabra de $r$ decisiones, la duración hasta su marca número $r$ es gamma de forma $r$, por exploración en tiempo decreciente. Basta la unión sobre palabras. En particular $M_t$ tiene momentos exponenciales a tiempo fijo y $\mathbb{E} M_t\le C t$, usando la suma de las cotas para $t\le1$ y separando en $r=6t$ para $t>1$.

Para $\rho\in\mathbb{R}$ definimos

$$
W_t(\rho)=\max_{0\le m\le D_t}\{H_t(m)+\rho m\},\qquad
v_t(\rho)=t^{-1}\mathbb{E} W_t(\rho).
$$

Es la altura en cero desde $h_i(0)=-\rho i$. Las funciones $v_t$ son convexas, no decrecientes y $1$-Lipschitz, por $\mathbb{E} D_t=t$. Permanecer siempre o avanzar siempre da $v_t(\rho)\ge\max(1,1+\rho)$. La esperanza de $W_t$ es superaditiva en $t$. Se elige el óptimo en la losa superior y se continúa desde su extremo en la inferior independiente, con el mismo premio por avance. Por tanto

$$
v(\rho)=\lim_{t\to\infty}v_t(\rho)
=\sup_{t>0} v_t(\rho)<\infty .
$$

La convergencia es uniforme en compactos por la cota de Lipschitz. Además $W_t(\rho)/t\to v(\rho)$ en primera media. En efecto, para cada $b>0$ se concatenan hacia atrás $\lfloor t/b\rfloor$ óptimos de bloques temporales de longitud $b$ y se permanece en la fila durante el resto. Los premios son independientes de igual ley por independencia en tiempo e invariancia espacial. La ley de grandes números da la cota inferior en probabilidad, al tomar el supremo en $b$. Como $W_t\ge0$, la convergencia de las medias concluye la afirmación.

**Otros perfiles de densidad determinista.** La convergencia en probabilidad permanece válida para la diferencia $h_0(t)-h_0(0)$ dividida por $t$ si los gradientes iniciales tienen promedio espacial $\rho$ casi seguramente en el semieje izquierdo y son independientes de los relojes futuros. En efecto, el error máximo del perfil anclado frente al lineal en $[-2t,0]$ es $o(t)$ casi seguramente y $\mathbb{P}(D_t>2t)$ decrece exponencialmente. Además $v(\rho)>1$ para todo $\rho$ finito. En el perfil lineal se puede elegir entre quedarse en cero y utilizar la fila $-1$ hasta la primera marca de cero posterior a $b/2$, pasando allí a cero y cobrando sus marcas restantes. En el suceso de que exista esa marca antes de $b$, la ganancia sobre quedarse es al menos $\rho+N_{-1}(0,b/2]-N_0(0,b/2]$. El suceso es independiente de esa diferencia. El valor esperado de la parte positiva es estrictamente positivo. Luego $v_b(\rho)>1$.

### 2.2. Imponer el número exacto de avances

Para $0<c<1$ ponemos

$$
g(c)=\min_{\rho\in\mathbb{R}}\{v(\rho)-c\rho\},\qquad
g_b(c)=\min_{\rho\in\mathbb{R}}\{v_b(\rho)-c\rho\}.           \tag{Leg}
$$

Ambos mínimos existen y $g_b(c)\to g(c)$, pues la cota inferior $\max(1,1+\rho)-c\rho$ es coerciva y $v_b(0)$ está acotada uniformemente. La función $g$ es cóncava y continua en $(0,1)$.

Fijemos un minimizador $\rho_b$. Entre las opciones que maximizan $W_b(\rho_b)$ sean $m_-$ y $m_+$ la menor y mayor cantidad de avances. Las derivadas laterales de $v_b$ son $\mathbb{E} m_-/b$ y $\mathbb{E} m_+/b$ por dominación por $D_b$. Por minimalidad se puede sortear entre ambas opciones con probabilidad fija, independiente del entorno, de forma que el número de avances $X$ y el número de marcas $Y$ de la opción elegida satisfagan

$$
\mathbb{E} X=cb,\qquad \mathbb{E} Y=b g_b(c).
$$

Las dos variables tienen momentos exponenciales por (Cam).

Sea $n/t\to c$. Desde el extremo observado aplicamos esta regla en $L=\lfloor(1-\delta)t/b\rfloor$ losas independientes. Los pares obtenidos son iid. Con probabilidad al menos $1-Ce^{-\alpha t}$, el número de avances faltantes $n-\sum X_i$ está entre $c\delta t/2$ y $(1+c)\delta t/2$, y la cantidad de marcas acumuladas supera $Lb(g_b(c)-\epsilon)$. Aquí $b,\delta,\epsilon$ se mantienen fijos. En el tiempo restante se puede completar ese número de avances salvo error exponencial por la ley de $D$. De aquí, eligiendo primero $b$ grande y luego $\delta$ pequeño,

$$
\mathbb{P}\{H_t(n)<t(g(c)-\epsilon)\}\le C_\epsilon e^{-\alpha_\epsilon t}
\tag{Inf}
$$

para $t$ grande, ajustando la tolerancia interna. La cota superior en probabilidad se sigue de $H_t(n)\le W_t(\rho)-\rho n$ en un minimizador de (Leg). Esto da el límite de la semilla. Si se pone cero cuando es inviable, la convergencia es también en $L^p$ para todo $p<\infty$ por (Cam).

### 2.3. Una cola superior exponencial y la condición inicial plana

Damos la cota que permite tomar máximos sobre los orígenes de la trayectoria. Para $\rho$ fijo y $\epsilon>0$,

$$
\mathbb{P}\{W_t(\rho)>t(v(\rho)+\epsilon)\}
\le C e^{-\alpha t}.             \tag{Sup}
$$

En una losa de duración $b$ agrupamos las filas en intervalos $I$ de $w=\lceil\delta b\rceil$ enteros. Sea $Z_I$ el mayor premio lineal de una trayectoria que parte hacia atrás desde alguna fila de $I$, descontando en cada caso el valor inicial lineal de esa fila. Se puede anteponer una losa de duración $2w$ desde la fila extrema derecha de $I$. Con probabilidad tendiente a uno esta losa permite alcanzar cualquier fila de $I$, con premio al menos $-|\rho|w$. Por la convergencia de $W_{b+2w}/(b+2w)$,

$$
Z_I/b\le v(\rho)+(2v(\rho)+|\rho|)\delta+o_{\mathbb{P}}(1)
$$

en el sentido de cota superior en probabilidad. Para todo $\theta$ fijo positivo, los $e^{\theta Z_I/b}$ son uniformemente integrables cuando $b\to\infty$. Basta la unión sobre $w$ filas en (Cam) y $Z_I\le(1+|\rho|)\max_{i\in I} M_b^{(i)}$, donde el superíndice indica la fila de partida.

Para $t=Lb$, en $D_t\le2t$ la sucesión de intervalos de partida en las losas es no creciente en espacio y su desplazamiento total en índices es a lo sumo $3L/\delta$. Por conteo de composiciones hay a lo sumo $C_\delta^L$ itinerarios, y en cada uno los $Z_I$ pertenecen a losas independientes. Tomamos $\delta$ pequeño de modo que el término adicional sea menor que $\epsilon/4$, luego $\theta$ grande y por último $b$ grande fijo, de manera que

$$
\mathbb{E} \exp\{\theta(Z_I/b-v(\rho)-\epsilon/2)\}
\le (2C_\delta)^{-1}.
$$

Chernoff y la unión dan $2^{-L}$ más la cola de $D_t$. Para $t$ general se extiende el tiempo a un múltiplo de $b$ permaneciendo en la fila. Esto prueba (Sup).

En la semirrecta el plano es el máximo sobre $0\le m\le n$ de $H_t(m)$ en el mismo entorno trasladado. En consecuencia, para $n/t\to c>0$,

$$
\frac{h_F(t,n)}{t}\xrightarrow{\mathbb{P}}
\sup_{0<u<\min(c,1)}g(u).                               \tag{Plano}
$$

La cota inferior es inmediata. Para la superior, cerca de los extremos del intervalo de velocidades usamos la extensión $\bar g(u)=\inf_\rho(v(\rho)-u\rho)$ a $[0,1]$. Es cóncava y semicontinua superior, finita por las cotas de $v$, por lo que coincide en los extremos con sus límites interiores. Para cada $u$ en $[0,\min(c,1)]$ tomamos una recta de la familia que esté por debajo del supremo de (Plano) más $\epsilon$ en una vecindad de $u$. Basta un subcubrimiento finito. Por (Sup) se pueden usar simultáneamente esas rectas con error $\epsilon$ en el premio normalizado. Sus vecindades cubren también los cocientes admisibles $m/t$ con probabilidad tendiente a uno, por $D_t/t\to1$. Así se obtiene (Plano). En particular, trasladar la comparación semilla–plano al régimen proporcional exige tener en cuenta la optimización sobre la dirección.

## 3. Equilibrios del proceso de gradientes

En la recta entera $\eta_i=h_{i-1}-h_i$ evoluciona por transferencias a la derecha. Cuando suena $i$ envía $f(\eta_i)=1+\eta_i^+$ a $i+1$ y retiene $R(\eta_i)=\min(0,\eta_i)-1$. Ambas funciones son no decrecientes. La corriente acumulada es $J_i(t)=h_i(t)-h_i(0)$. Se tiene exactamente

$$
\eta_i(t)=\eta_i(0)+J_{i-1}(t)-J_i(t).
$$

El semigrupo es Feller para la topología producto en $\mathbb{Z}^{\mathbb{Z}}$. En efecto, para cada realización típica de los relojes y cada conjunto finito de observaciones la dependencia inicial está restringida a un conjunto finito por el argumento de $D_t$. Se aplica convergencia dominada a funciones continuas acotadas.

### 3.1. Existencia y principio variacional

Para $\mu\in\mathcal{I}$ sean $m=\mathbb{E}_\mu\eta_0$ y $j=\mathbb{E}_\mu f(\eta_0)=\mathbb{E}_\mu J_0(t)/t$ por compensación. Anclando en cero y condicionando en los relojes, la esperanza del máximo sobre caminos domina el máximo para el perfil inicial medio. Luego $j\ge v_t(m)$ para todo $t$ y $j\ge v(m)$. De aquí

$$
\mathbb{E}_\mu[1+(1-c)\eta_0^+ + c\eta_0^-]
=j-cm\ge v(m)-cm\ge g(c).                          \tag{MinE}
$$

Para obtener igualdad elegimos cualquier minimizador $\rho$ en (Leg). Partimos de $h_i(0)=\lfloor-\rho i+U\rfloor$, con $U$ uniforme en $[0,1)$ e independiente. Los gradientes son invariantes por traslaciones y tienen media $\rho$ en todo tiempo. Esto último se deduce de conservación e integrabilidad de las corrientes, pues la altura anclada difiere en a lo sumo uno del caso lineal. Sea $\nu_T$ el promedio de las leyes de gradientes en $[0,T]$. Entonces

$$
\int [1+(1-c)\eta_0^+ +c\eta_0^-]\,d\nu_T
=\frac{\mathbb{E} J_0(T)}T-c\rho\longrightarrow g(c).
$$

Los dos coeficientes son positivos. Por traslación hay tightness en cada coordenada y por tanto en el producto numerable. Todo límite subsecuencial es estacionario por la propiedad de Feller y el promedio temporal. Por Fatou pertenece a $\mathcal{I}$ y su costo es a lo sumo $g(c)$. Por (MinE) hay igualdad, lo que demuestra (V). La convergencia de las esperanzas del costo a la de su límite da integrabilidad uniforme a lo largo de la subsucesión, por truncación. Así el límite conserva la media $\rho$ y tiene flujo $v(\rho)$.

**Densidad determinista.** Bajo una ley de $\mathcal{I}$, Birkhoff da una densidad espacial aleatoria $\bar\rho$ común a ambos semiejes. Esta variable se conserva casi seguramente a cada tiempo fijo. En efecto los términos de borde $J_{\pm n}(t)/n$ tienden a cero casi seguramente por integrabilidad, traslación y Borel–Cantelli. Por desintegración respecto de $\bar\rho$ se obtienen leyes de $\mathcal{I}$ con densidad determinista, para casi todo valor de la variable. Basta usar una familia numerable de cilindros y tiempos racionales y luego continuidad por derecha. Bajo una ley minimizante las leyes condicionales también minimizan por (MinE). En particular $\bar\rho$ pertenece al intervalo compacto de minimizadores de (Leg). Si $\rho$ es cualquiera de sus dos extremos, $\mathbb{E}\bar\rho=\rho$ fuerza $\bar\rho=\rho$ casi seguramente. Así se obtienen equilibrios de densidad determinista en ambos extremos.

En cualquier equilibrio con densidad determinista $\rho$, la ley de grandes números para otros perfiles da $J_0(t)/t\to v(\rho)$ en probabilidad. Birkhoff para los incrementos unitarios e integrabilidad uniforme de sus promedios dan la convergencia casi segura y en primera media, extendida a tiempos generales por monotonía. En particular $j=v(\rho)$ incluso sin suponer que la ley minimiza.

### 3.2. Orden, unicidad y dependencia del pasado

Dadas finitas leyes de $\mathcal{I}$, un acoplamiento estacionario e invariante por traslaciones para la dinámica de relojes comunes se obtiene promediando en el tiempo desde el producto de las leyes. Las marginales fijas dan tightness. Para dos componentes $\eta,\xi$ pongamos $\delta_i=\eta_i-\xi_i$ y $L_i=f(\eta_i)-f(\xi_i)$. La discrepancia se divide en $L_i$ y $\delta_i-L_i$, ambas del mismo signo débil que $\delta_i$. El único mecanismo de pérdida de variación absoluta es la cancelación al llegar al sitio siguiente. Precisamente, por compensación y traslación,

$$
\mathbb{E}|\delta_0(t)|-\mathbb{E}|\delta_0(0)|=
-\int_0^t\mathbb{E}\big[|L_0|+|\delta_1|-|L_0+\delta_1|\big](s)\,ds.
\tag{Can}
$$

En equilibrio no puede ocurrir ninguna cancelación casi seguramente.

Si hubiera signos opuestos en $i<j$ con probabilidad positiva, se fijaría un cilindro de probabilidad positiva con valores dados de ambos procesos entre $i-1$ y $j$. Se congelan $i-2$ y $j$ y, para $r=i,\ldots,j-1$, se hace sonar $r-1$ suficientes veces para que en $r$ ambos valores sean positivos, y luego se hace sonar $r$. Cada envío es de al menos una unidad en ambas copias. En ausencia de cancelación la discrepancia que se sigue viaja entera en cada paso y al llegar a $j$ tiene signo opuesto a la allí presente. La lista finita de eventos tiene probabilidad positiva, contradicción. Así las dos configuraciones están globalmente ordenadas casi seguramente.

Las densidades deterministas distintas fijan la orientación. A igual densidad determinista las configuraciones coinciden, pues la media espacial de $|\delta|$ es cero casi seguramente y por Birkhoff su esperanza es cero. Esto prueba unicidad a densidad determinista dada, cuando existe. Además para dos densidades $\rho<\sigma$ realizadas se tiene

$$
0<\frac{v(\sigma)-v(\rho)}{\sigma-\rho}<1.           \tag{Vel}
$$

En efecto, en el acoplamiento ordenado una discrepancia positiva puede hacerse transferible llenando desde el sitio anterior. También puede quedar retenida en un sitio donde ambas configuraciones son negativas. Para esto se hace sonar repetidamente el sitio siguiente antes de enviar allí la discrepancia, hasta que su déficit exceda ambos envíos. Se puede fijar un cilindro acotado y pedir estas listas de eventos con un intervalo final sin cambios. Por estacionariedad tanto la masa transferible como la retenida tienen esperanza positiva, lo que prueba (Vel).

**El equilibrio es función de los relojes pasados.** Tomemos dos copias inicialmente independientes de la misma ley estacionaria de densidad determinista con relojes comunes durante un tiempo $T$. Por (Can) la esperanza de $|\delta_0(T)|$ decrece en sentido amplio. Todo límite de los acoplamientos promediados en tiempo es diagonal por lo anterior, y las marginales fijas dan integrabilidad uniforme. Así la esperanza tiende a cero. En la realización bilateral estacionaria, condicionadas en los relojes de $(-T,0]$, estas dos copias finales son muestras independientes de la ley condicional del gradiente en tiempo cero. Por convergencia de martingalas, aplicando lo anterior a indicadores de valores de cada coordenada, la ley condicionada en todo el pasado es puntual. La representación resultante conmuta con las traslaciones casi seguramente, por unicidad de las esperanzas condicionales. En particular hay mezcla espacial por ser un factor de relojes iid, sin una tasa cuantitativa por este argumento.

**Obstrucción espacial.** En cualquier ley de $\mathcal{I}$ sean $p_m=\mathbb{P}(\eta_1=\cdots=\eta_m=0)$. Entonces

$$
0<p_m\le 1/(m+1)! .                       \tag{Ceros}
$$

En la realización bilateral, para que las alturas de $0,\ldots,m$ sean iguales la última marca de cada columna de la derecha debe ser anterior a la última de su vecina izquierda. De otro modo quedaría estrictamente por encima. Los tiempos de esas últimas marcas son iid continuos. Para la positividad, fijamos las alturas relativas iniciales en $-1,\ldots,m$ en un cilindro de probabilidad positiva. Congelamos $-1$ y, en orden $m,\ldots,0$, llevamos cada altura a un mismo entero mayor que todas las iniciales más uno. El primer salto no lo sobrepasa y luego se crece de uno en uno. Es una lista finita de probabilidad positiva.

Por tanto la serie generatriz de los $p_m$ es entera y no polinómica. Una representación matricial espacial homogénea de dimensión finita daría $p_m=\alpha M^m\beta$, con serie racional, lo que es imposible. Tampoco puede haber orden de Markov espacial finito, pues el cociente $p_{m+1}/p_m$ sería eventualmente constante.

## 4. Una identidad de curvatura por adelantamientos

Usamos $\eta_i=h_{i-1}-h_i$ y $f(x)=1+x^+$. Al sonar el reloj de $i$ se transfieren $f(\eta_i)$ unidades de $i$ a $i+1$. Sea $J_i(t)$ la suma transferida por ese reloj hasta $t$. Consideramos un acoplamiento ordenado $\eta^1\le\eta^2\le\eta^3$ con los mismos relojes, estacionario en el tiempo e invariante por traslaciones espaciales. Los relojes futuros son independientes de la configuración inicial. Suponemos primeros momentos finitos, densidades espaciales deterministas $\rho_1<\rho_2<\rho_3$ y corrientes asintóticas deterministas

$$
\lim_{t\to\infty}J^r_0(t)/t=v(\rho_r),\qquad r=1,2,3.
$$

Basta convergencia en probabilidad. Las densidades se entienden como límites de los promedios espaciales en cada semieje. Aquí $v(\rho)$ es el crecimiento para el perfil inicial $h_i=-\rho i$. La prueba sólo requiere los valores de los tres límites.

Definimos dos clases de discrepancias y sus transferencias locales

$$
\begin{aligned}
a_i&=\eta_i^2-\eta_i^1,& A_i&=f(\eta_i^2)-f(\eta_i^1),\\
b_i&=\eta_i^3-\eta_i^2,& B_i&=f(\eta_i^3)-f(\eta_i^2).
\end{aligned}
$$

Ponemos $\alpha=\rho_2-\rho_1$, $\beta=\rho_3-\rho_2$ y

$$
u_a=\frac{v(\rho_2)-v(\rho_1)}{\alpha},\qquad
u_b=\frac{v(\rho_3)-v(\rho_2)}{\beta}.
$$

Entonces

$$
\boxed{\displaystyle
0<\mathbb{E}[B_0a_1]=\alpha\beta\,(u_b-u_a)<\infty .}                 \tag{Ad}
$$

En particular, la pendiente secante de la corriente aumenta estrictamente a través de estas tres densidades. La integrabilidad del producto es parte de la conclusión. No se suponen segundos momentos.

**Orden microscópico.** Para gradientes enteros, interpretamos $a_i,b_i$ como cantidades de partículas. En cada sitio ordenamos las de clase $b$ delante de las de clase $a$. Dentro de cada clase las partículas que llegaron antes están delante. Al sonar el reloj se envían las primeras $B_i$ de clase $b$ y las primeras $A_i$ de clase $a$, manteniendo el orden dentro de cada clase. Se incorporan al final de su clase en $i+1$. Esta regla realiza la dinámica de las diferencias, ya que

$$
0\le A_i\le a_i,\quad 0\le B_i\le b_i,\quad
A_i>0\ \Longrightarrow\ B_i=b_i.
$$

La implicación se sigue de que $A_i>0$ exige $\eta_i^2>0$. Una partícula $a$ jamás pasa a una $b$ situada delante de ella. Si están en el mismo sitio y se mueve la primera, la segunda también se mueve. Si están en sitios distintos, un salto de la primera sólo puede hacerla llegar al sitio de la segunda y allí queda detrás de ella. Por tanto cada par cambia de orden a lo sumo una vez. Los únicos cambios se producen cuando una $b$ llega a un sitio ocupado por una $a$. En el salto de $i$ se producen exactamente $B_i a_{i+1}$ cambios, con cantidades evaluadas justo antes del salto.

Sea $C_n$ el número de adelantamientos con sitio de llegada en $\{1,\ldots,n\}$ durante $(0,n]$. En notación de relojes $Q_i$,

$$
C_n=\sum_{i=0}^{n-1}\int_{(0,n]} B_i(s-)\,a_{i+1}(s-)\,dQ_i(s).
\tag{Ct}
$$

**Localización uniforme de las etiquetas.** Para la clase $a$ definimos las fronteras de las etiquetas por $K^a_0(0)=0$, $K^a_i(0)-K^a_{i-1}(0)=a_i(0)$ para todo $i$, y

$$
K^a_i(s)=K^a_i(0)-\big(J^2_i(s)-J^1_i(s)\big).
$$

En $i$ están las etiquetas enteras en $(K^a_{i-1}(s),K^a_i(s)]$. La fórmula implementa el orden anterior porque cada transferencia mueve las etiquetas mayores del sitio. Se define $K^b$ análogamente. Las densidades positivas garantizan que en cada instante entero los intervalos cubren todas las etiquetas y, por monotonía temporal de las fronteras, también entre enteros.

Para cada $R<\infty$ tenemos

$$
\sup_{\substack{|i|\le Rn\\0\le s\le n}}
\frac{|K^a_i(s)-\alpha(i-u_a s)|}{n}
\xrightarrow{\mathbb{P}}0,                       \tag{Eti}
$$

y lo mismo para $b$ con $\beta,u_b$. En efecto, en $i=\lfloor nx\rfloor$, $s=n\tau$ fijos en coordenadas reescaladas, $K^a_0(s)/n$ converge por las corrientes y $(K^a_i(s)-K^a_0(s))/n$ por estacionariedad y la ley de grandes números espacial. La función es no decreciente en el espacio y no creciente en el tiempo. Una malla finita seguida de aproximación monótona prueba (Eti), también para los límites izquierdos. En particular $u_a,u_b\ge0$.

Sea $X^a_k(s)$ la posición de la etiqueta $k$ de la clase $a$. Para todo $L<\infty$, tomando $R>L/\alpha+u_a+2$ en (Eti) y usando las dos fronteras que encierran $k$ se sigue

$$
\sup_{\substack{|k|\le Ln\\0\le s\le n}}
\left|\frac{X^a_k(s)}n-\frac{k}{\alpha n}
-u_a\frac{s}{n}\right|\xrightarrow{\mathbb{P}}0.
\tag{Mov}
$$

Vale la misma afirmación para las etiquetas de $b$. Por (Eti) aplicada a los sitios del recuento y sus vecinos, con probabilidad que tiende a uno todas las etiquetas que participan en $C_n$ están en $[-Ln,Ln]$ para una constante $L$ suficientemente grande. Así se controlan los pares aleatorios por estimaciones simultáneas.

**Conteo geométrico.** Escribimos $x=k/(\alpha n)$, $z=l/(\beta n)$ para un par de etiquetas de $a,b$, respectivamente. Si ocurre un adelantamiento en posición $ny$ y tiempo $n\tau$, (Mov) da, con errores uniformes que convergen a cero en probabilidad,

$$
(x,z)=(y-u_a\tau,y-u_b\tau)+o_{\mathbb{P}}(1),
\qquad 0\le y,\tau\le1.                        \tag{Mapa}
$$

Además $z\le x+o_{\mathbb{P}}(1)$ por el orden en tiempo cero. Si $u_b\le u_a$, las dos condiciones restringen los pares a un entorno de ancho $o_{\mathbb{P}}(1)$ de la diagonal en un cuadrado acotado. Como cada par cuenta a lo sumo una vez, $C_n/n^2\to0$ en probabilidad.

Si $u_b>u_a$, la imagen del cuadrado unidad por la aplicación lineal de (Mapa) es un paralelogramo de área $u_b-u_a$. Todo punto de la malla de etiquetas en la imagen de $[\delta,1-\delta]^2$, con $0<\delta<1/2$ fijo, da un adelantamiento contado por $C_n$ con probabilidad tendiente a uno, simultáneamente. En efecto, para las dos rectas de (Mov) la diferencia de posiciones cambia de signo en $\tau$. A tiempos $\tau-\epsilon$ y $\tau+\epsilon$, con $\epsilon$ fijo menor que $\delta/(2+2u_a+2u_b)$, la diferencia tiene módulo $\epsilon(u_b-u_a)$ y ambas posiciones quedan dentro del intervalo espacial con margen. Por (Mov) el orden real cambia entre esos dos instantes y por monotonía de las posiciones el adelantamiento está dentro de la caja. En sentido inverso (Mapa) encierra todos los pares contados en un entorno del paralelogramo. El área de cada celda de la malla es $1/(\alpha\beta n^2)$. Dejando decrecer el ancho del entorno y luego $\delta$ obtenemos en ambos casos

$$
C_n/n^2\xrightarrow{\mathbb{P}}
c_*:=\alpha\beta(u_b-u_a)_+.                  \tag{Cru}
$$

**Integrabilidad y positividad.** Escribimos $C_n$ como suma en $n^2$ celdas unitarias de espacio y tiempo. Los sumandos tienen la misma ley que $C_1$. Si los truncamos en $M$, la esperanza del promedio es $\mathbb{E}(C_1\wedge M)$. Ese promedio es a lo sumo $\min(C_n/n^2,M)$ y por (Cru) se concluye $\mathbb{E}(C_1\wedge M)\le\min(c_*,M)$. Por convergencia monótona $\mathbb{E} C_1\le c_*<\infty$. El error de truncar el promedio en cada celda tiene entonces primera media $\mathbb{E}(C_1-M)_+$, uniformemente en $n$. Esto da integrabilidad uniforme y $\mathbb{E} C_1=c_*$. Por compensación en (Ct) y estacionariedad se obtiene $\mathbb{E} C_1=\mathbb{E}[B_0a_1]$.

Finalmente, hay $i<j$ fijos con probabilidad positiva de $b_i>0$ y $a_j>0$, por las densidades espaciales. Fijamos una configuración inicial en las filas de $i-1$ a $j$ de masa positiva con esta propiedad. Congelamos el reloj de $j$ y el de $i-2$ en $(0,1]$. Para cada $r=i,\ldots,j-1$ hacemos sonar primero el reloj de $r-1$ las veces necesarias para que $\eta^1_r>0$, lo que es posible pues cada transferencia es de al menos una unidad. Después hacemos sonar el reloj de $r$, que transfiere todas las partículas $b$ del sitio. La lista finita de anillos, sin otros en el intervalo de filas considerado, tiene probabilidad positiva. Una partícula $b$ llega a $j$ mientras la $a$ inicial sigue allí. Por traslación $\mathbb{P}(C_1>0)>0$. Así $c_*>0$, lo que prueba (Ad).

**Gradientes reales.** La misma prueba vale para discrepancias reales no negativas. Se usan etiquetas reales con medida de Lebesgue en los intervalos de las fronteras. El área de los pares que se adelantan en cada salto es $B_i a_{i+1}$ y el cambio de variables para contar pares tiene jacobiano $\alpha\beta n^2$. Para la positividad basta un evento inicial con las tres configuraciones acotadas en la banda, $b_i$ y $a_j$ mayores que una constante positiva. Las repeticiones en cada etapa pueden fijarse uniformemente usando esa cota inicial, pues antes de la primera transferencia de $r$ sólo se aumenta $\eta^1_r$.

### 4.1. Dos densidades y una fórmula de primer paso para la convexidad estricta

Supongamos dado sólo un par estacionario ordenado $\eta^1\le\eta^3$, de densidades espaciales deterministas $\rho_1<\rho_3$ y primeros momentos finitos. Usamos los mismos relojes en ambos procesos, con $f(x)=1+x^+$ y $J_i^r(t)$ la corriente acumulada por la configuración $r$ en el reloj $i$. Para $0<p<1$ iniciamos un tercer proceso con los mismos relojes y

$$
\eta_i^2(0)=(1-p)\eta_i^3(0)+p\eta_i^1(0),\qquad
\rho_p=(1-p)\rho_3+p\rho_1.
$$

Aquí permitimos alturas reales. Redondear un perfil inicial en norma uniforme a distancia uno cambia todas las alturas posteriores en a lo sumo uno. En particular se conserva la ley de grandes números. El proceso intermedio queda ordenado por monotonía y no se requiere que sea estacionario.

**Regla exacta.** Sean $d_i=\eta_i^3-\eta_i^1$, $b_i=\eta_i^3-\eta_i^2$ y $D_i=f(\eta_i^3)-f(\eta_i^1)$. En un salto del reloj $i$ la transferencia de $b$ es

$$
B_i=f(\eta_i^3)-f(\eta_i^2)=\min\{b_i,D_i\},
$$

como se ve distinguiendo los signos de $\eta_i^2$ y de $\eta_i^3$. Definimos el exceso de corriente

$$
U_i^{(p)}(t)=(1-p)J_i^3(t)+pJ_i^1(t)-J_i^2(t).
$$

Por conservación, $b_i=pd_i+U_{i-1}^{(p)}-U_i^{(p)}$. Entonces $U^{(p)}(0)=0$ y, al sonar el reloj $i$,

$$
\boxed{\displaystyle
U_i^{(p)}(s)=
\min\left\{U_i^{(p)}(s-)+(1-p)D_i,\,
U_{i-1}^{(p)}(s-)+p(d_i-D_i)\right\}.}                 \tag{Min}
$$

En efecto, el incremento es $B_i-pD_i$. Las cantidades $d_i,D_i$ en la derecha se toman justo antes del salto y $0\le D_i\le d_i$. El entorno de los dos costos depende exclusivamente del par original.

Por iteración, $U_0^{(p)}(t)$ es el costo mínimo entre los caminos que retroceden desde $(0,t)$ hasta el tiempo cero, con extremo inicial libre. Al encontrar un anillo en su sitio actual $i$ el camino puede quedarse en $i$ pagando $(1-p)D_i$ o pasar a $i-1$ pagando $p(d_i-D_i)$. Se usan las mismas elecciones de camino que en la representación de la altura. El cono de dependencia hasta tiempo cero es finito casi seguramente.

**Qué cuenta el costo.** Numeramos de izquierda a derecha las discrepancias totales $d$, enviando las $D_i$ primeras en el sentido de marcha, es decir, las de etiqueta más alta en $i$. Usamos fronteras

$$
K_0(0)=0,\qquad K_i(0)-K_{i-1}(0)=d_i(0),\qquad
K_i(s)=K_i(0)-J_i^3(s)+J_i^1(s).
$$

Las etiquetas en $i$ forman el intervalo $(K_{i-1}(s),K_i(s)]$. A lo largo de un camino hacia atrás leemos la frontera $K_i$ del sitio actual. En un anillo de ese sitio su cambio, en el sentido de recorrido, es

$$
\Delta K=
\begin{cases}
K_i(s-)-K_i(s)=D_i,&\text{si se queda},\\
K_{i-1}(s-)-K_i(s)=-(d_i-D_i),&\text{si pasa a }i-1 .
\end{cases}
$$

Fuera de esas elecciones la frontera no cambia. Cada paso cuesta por tanto $(1-p)(\Delta K)_++p(-\Delta K)_+$. Si $V_t$ denota el mínimo de $\sum|\Delta K|$ sobre los caminos anteriores, se obtiene

$$
U_0^{(1/2)}(t)=V_t/2,\qquad
\min(p,1-p)V_t\le U_0^{(p)}(t)\le\max(p,1-p)V_t.                  \tag{VarK}
$$

Para discrepancias enteras se tiene una caracterización adicional. Sea $k=K_0(t)$. El evento $V_t=0$ equivale a que las etiquetas $k$ y $k+1$ nunca hayan estado en el mismo sitio durante $[0,t]$. En efecto, una frontera constante en $k$ las separa en todo momento. Recíprocamente, desde una frontera posterior $K_i(s)=k$ se puede continuar hacia atrás sin costo salvo si $0<D_i<d_i$. En ese caso $K_{i-1}(s-)<k<K_i(s-)$, de modo que ambas etiquetas estaban juntas justo antes del salto. Esto prueba la equivalencia.

**Criterio independiente del parámetro.** Por la ley de grandes números desde perfiles de densidad espacial determinista, aplicada a los tres perfiles,

$$
\frac{U_0^{(p)}(t)}{t}\xrightarrow{\mathbb{P}}
(1-p)v(\rho_3)+p v(\rho_1)-v(\rho_p).
$$

En particular

$$
\boxed{\displaystyle
\frac{V_t}{t}\xrightarrow{\mathbb{P}}
v(\rho_1)+v(\rho_3)-2v\!\left(\frac{\rho_1+\rho_3}{2}\right).}    \tag{TV}
$$

La convergencia también vale en primera media. En efecto, $0\le U_0^{(p)}(t)\le J_0^3(t)$ por el orden de las transferencias. Para $t\ge1$, $J_0^3(t)/t$ está dominada por el doble de un promedio de incrementos unitarios de igual ley integrable por estacionariedad, lo que da integrabilidad uniforme por truncación.

Así, para estas dos densidades, una ganancia estricta de Jensen en cualquier interpolación interior equivale a una constante de tiempo positiva en (TV). Por (VarK) esto implica una ganancia estricta para *todas* las interpolaciones interiores. El criterio no exige construir una ley estacionaria de densidad $\rho_p$. Lo pendiente es probar que todo camino que retrocede desde el extremo dado tiene que cambiar de etiqueta en una variación total de orden lineal. Descartar únicamente los caminos de costo cero sería insuficiente.

### 4.2. Consecuencia para las densidades que faltan

Sea $I_c=\operatorname{argmin}_\rho(v(\rho)-c\rho)$, $0<c<1$. Ya se construyeron equilibrios con densidad determinista en los dos extremos de $I_c$. Si es un intervalo no trivial, no puede haber equilibrio de densidad determinista en su interior. En efecto (Ad) aplicado a los extremos y al punto interior daría una contradicción con la afinidad de $v$ en $I_c$. Así queda localizado el obstáculo a obtener todas las densidades por este método.

Cuando se realizan las tres densidades $\rho-h,\rho,\rho+h$, la normalización de (Ad) da

$$
\frac{\mathbb{E}[B_0a_1]}{h^3}
=\frac{v(\rho+h)-2v(\rho)+v(\rho-h)}{h^2}.                  \tag{Curv}
$$

La intensidad de contactos debe ser de orden cúbico para una curvatura positiva y finita a esta escala. La positividad estricta para cada terna por separado no implica esa estimación.

## 5. Una cola estacionaria y una obstrucción de rango infinito

### 5.1. El punto fijo temporal

Fijemos una ley estacionaria en espacio y tiempo de los gradientes $\eta_i=h_{i-1}-h_i$ con media $\rho$. Usamos aquí como hipótesis que la corriente temporal es determinista, de valor $v(\rho)>1$, con la notación del perfil lineal $h_i(0)=-\rho i$. El perfil bajo la ley estacionaria es aleatorio. Anclamos las alturas en un vértice y escribimos $J_i(t)=h_i(t)-h_i(0)$ en la extensión bilateral estacionaria. Los relojes $N_i$ tienen tasa uno.

Los incrementos de $J_{i-1}$ son independientes de todo el reloj $N_i$. En efecto, en cualquier ventana finita se parte del perfil en su extremo izquierdo, independiente de los relojes futuros. La evolución a la izquierda de $i$ sólo usa los relojes de esas filas. La afirmación bilateral se deduce agotando la recta por ventanas. Esto incluye ventanas en que el tramo del reloj que se ensaya comienza antes del tramo de incrementos.

Para $a<t$, la actualización de OSBD da exactamente

$$
h_i(t)=\max\left\{
h_i(a)+N_i(a,t],\
\sup_{s\in N_i\cap(a,t]}
\{h_{i-1}(s)+1+N_i(s,t]\}\right\}.
$$

La segunda opción corresponde al salto desde la fila anterior en $s$. Por la ley de grandes números hacia el pasado, el primer término tiende a $-\infty$ al enviar $a$ a $-\infty$. En efecto, $J_i(-T)/T\to-v(\rho)$ y $N_i(-T,t]/T\to1$ casi seguramente. La primera convergencia se obtiene también por el teorema ergódico bilateral aplicado a los incrementos de tiempo uno cuando se conoce la corriente determinista hacia el futuro.

Para una entrada $A$ de esa ley temporal, con $A(0)=0$, y un reloj independiente $N$, definamos

$$
\begin{aligned}
U_N A(t)&=\sup_{s\in N,\ s\le t}
\{A(s)+1+N(s,t]\},\\
\mathcal{Q}_N A(t)&=U_N A(t)-U_N A(0).
\end{aligned}                                                     \tag{Cola}
$$

El máximo es finito y se alcanza. Para el sistema estacionario, $h_i(t)=h_{i-1}(0)+U_{N_i}J_{i-1}(t)$, de modo que

$$
J_i=\mathcal{Q}_{N_i}J_{i-1},\qquad
\mathcal{Q}_N A\ \stackrel{\mathrm{ley}}{=}\ A,\qquad
\mathbb{E}[U_N A(0)]=-\rho .
$$

La igualdad en ley es de procesos completos. En particular, se obtiene una caracterización de la pendiente por el máximo de una sola cola con su entrada de equilibrio. Esta identidad no especifica la ley de las marcas de la entrada.

### 5.2. La memoria en las épocas de depósito

Trabajamos en Palm respecto de las épocas del reloj $N$ de salida, sin ponderar por el tamaño del salto. Equivale a añadir al reloj una marca en $T_0=0$, dejando la entrada inalterada por independencia. Enumeramos las épocas siguientes por $T_n$, y ponemos

$$
\begin{aligned}
Y_n&=T_n-T_{n-1}, & X_n&=A(T_n)-A(T_{n-1}),\\
W_n&=U_N A(T_n)-A(T_n), & B_n&=U_N A(T_n)-U_N A(T_n-).
\end{aligned}
$$

Cada época produce un salto positivo. La recursión exacta es

$$
\boxed{\displaystyle
W_n=1+(W_{n-1}-X_n)_+,\qquad
B_n=1+(X_n-W_{n-1})_+.}                                     \tag{Lind}
$$

En particular $W_n\ge1$. La variable $W_0$ es finita y causal. Las brechas futuras son exponenciales independientes de tasa uno y son conjuntamente independientes de $(A,W_0)$. No se supone independencia entre $W_0$ y la entrada.

**Proposición.** La ley de los pares observados $(Y_n,B_n)$ tiene rango de Hankel infinito. En particular no admite una representación exacta de dimensión fija de la forma

$$
\mathbb{P}\{(Y_j,B_j)\in E_j,\ 1\le j\le r\}
=\alpha M(E_1)\cdots M(E_r)\beta                           \tag{Mat}
$$

para todos los cilindros, ni siquiera con matrices reales de signo arbitrario. Esto excluye tanto una renovación de pares independientes como una cadena oculta con un número finito de estados y emisiones en las transiciones. La obstrucción vale para la representación temporal indicada. No excluye operadores de dimensión infinita, fórmulas determinantes ni otras elecciones de observables.

**Prueba.** Sea $m\ge0$ y $t$ entero positivo. Definimos

$$
H_\delta(m,t)=
\frac{\mathbb{P}\{Y_1,\ldots,Y_m\le\delta,\
Y_{m+1}\in[t,t+1],\ B_{m+1}>1\}}
{(1-e^{-\delta})^m(e^{-t}-e^{-t-1})}.
$$

Bajo (Mat), para cada $\delta>0$ esta matriz tiene rango a lo sumo la dimensión de las matrices, pues se factoriza en una fila que depende de $m$ y una columna que depende de $t$. Los denominadores sólo reescalan esas filas y columnas.

Al hacer $\delta\downarrow0$ con $m,t$ fijos, los primeros $m$ intervalos se contraen a cero. Con probabilidad tendiente a uno no ocurre ninguna llegada de la entrada en ellos. Por (Lind) se tiene entonces $W_m=W_0+m$. Si $V_t$ es una exponencial de tasa uno condicionada a $[t,t+1]$, independiente de $(A,W_0)$, se obtiene

$$
H_\delta(m,t)\longrightarrow
H(m,t)=\mathbb{P}\{A(V_t)-A(0)>W_0+m\}.                       \tag{Rango}
$$

En efecto se pueden acoplar todas las brechas condicionadas con la misma entrada y el mismo $W_0$. La entrada es localmente finita y $V_t$ no coincide con ninguna de sus épocas casi seguramente. Cada menor finito pasa al límite.

Para $t$ fijo, $H(m,t)\to0$ cuando $m\to\infty$. En cambio, para $m$ fijo, $H(m,t)\to1$ cuando $t\to\infty$, pues la entrada crece sin cota. Si las columnas generaran un espacio de dimensión finita, éste estaría contenido en $c_0$ y sería cerrado para convergencia coordenada. Para ver el cierre, basta elegir tantas coordenadas como la dimensión en las que una base dé una matriz invertible. La convergencia en esas coordenadas fuerza la convergencia de los coeficientes. El espacio debería contener la sucesión constante uno, una contradicción.

**Tampoco hay orden de Markov finito en los pares.** Condicionemos ahora las primeras $m$ brechas a ser menores que $m^{-2}$. Para cualquier entero fijo $d\ge1$, la ley de los $d+1$ pares siguientes se aproxima en variación total a la de $d+1$ brechas exponenciales independientes con todas las marcas iguales a uno. En efecto, con probabilidad tendiente a uno $W_m=W_0+m$ y la masa de entrada acumulada en esos $d+1$ intervalos es menor que $m$. Esto se comprueba con las mismas brechas futuras y la misma entrada, ya que el prefijo dura a lo sumo $1/m$.

Si hubiera un núcleo de Markov homogéneo de orden $d$, la probabilidad condicional de observar una marca mayor que uno después de $d$ marcas unitarias sería por tanto cero para casi todo vector de brechas, respecto de Lebesgue. En efecto, se integra ese núcleo acotado contra las leyes condicionadas de los $d$ pares y se pasa al límite en variación total. La ley sin condicionar de las brechas tiene densidad. Las primeras $d$ marcas son simultáneamente unitarias con probabilidad positiva, pues basta que sus brechas sean cortas y la entrada no salte en ellas. Tras ese evento la probabilidad de una marca mayor que uno es positiva. Basta que la próxima brecha independiente sea suficientemente larga para que la entrada supere el valor finito $W_d$. Esto contradice la propiedad de Markov.

**Incrementos en intervalos deterministas.** La misma obstrucción vale si se pide una fórmula matricial para la ley de los incrementos en intervalos consecutivos deterministas, con una matriz por intervalo que dependa de su duración y del incremento observado. En efecto, cualquier matriz de probabilidades de intersección de sucesos de pasado y de futuro, cada uno medible en un número finito de incrementos de su lado del tiempo cero, tendría rango uniformemente acotado. Basta sumar los productos de matrices en cada lado para sucesos que especifican conjuntos finitos de vectores de incrementos. Luego se pasa al límite para conjuntos numerables y para aproximaciones por mallas, usando continuidad de cada menor finito.

Sin pasar a Palm, pidamos exactamente $m\ge1$ saltos en $(-\delta,0]$ y que el primer salto después de cero esté en $[t,t+1]$ y sea de tamaño mayor que uno. Estos sucesos se aproximan en mallas deterministas, contando los intervalos con incremento positivo y leyendo el primer incremento positivo del futuro. En compactos hay un número finito de saltos, en tiempos distintos. Dividimos la probabilidad conjunta por $\mathbb{P}(\mathrm{Pois}(\delta)=m)(e^{-t}-e^{-t-1})$. Se puede acoplar el reloj condicionado con el original sustituyendo su restricción al prefijo por $m$ puntos uniformes independientes. Para $\delta$ suficientemente pequeño ni el reloj original ni la entrada tienen saltos en el prefijo casi seguramente. Sea $D=U_N A(0)-A(0)$ antes de modificar el reloj. Después de modificarlo, el desfase a tiempo cero es $m+D_+$ por la actualización, incluso si $D$ era negativo. Por consiguiente el límite de las probabilidades normalizadas es $\mathbb{P}\{A(V_t)-A(0)>m+D_+\}$. Las columnas satisfacen las mismas dos propiedades incompatibles con el rango finito de (Rango).

## 6. Una extensión con marcas enteras y una propiedad de Burke

En una marca de tipo $w\in\mathbb{Z}$ hacemos

$$
H_i\ \longleftarrow\ \max\{H_i+w_+,\,H_{i-1}+w\},
\qquad w_+=\max\{w,0\}.
$$

En cada columna los tipos llegan por relojes de Poisson independientes de tasas $r_w$. El modelo original tiene sólo $r_1=1$. Consideremos la familia

$$
r_w=a q^{w_+},\qquad a>0,\qquad 0<q<1.              \tag{ME}
$$

Aunque hay infinitos tipos negativos, en cada estado de alturas finitas sólo una cantidad finita de ellos actúa en cada columna. En una cadena finita y en tiempo acotado, el máximo de las alturas queda acotado por el máximo inicial más los incrementos de la entrada y la suma de todos los pesos positivos. Esta suma es finita casi seguramente y las alturas son no decrecientes. Por tanto basta un número finito aleatorio de niveles negativos.

Esta elección se obtiene también de las energías del polímero de Bernoulli y geométricas de Thiery [Th, (III.12)–(III.15)]. Al invertir el signo de las energías y escribir $q'=1-a\,\Delta t$, el tipo $w\ge0$ tiene probabilidad $(1-q')(1-q)q^w/(1-qq')$ y el tipo $-j$, $j\ge1$, tiene probabilidad $(1-q)q'^j(1-q')/(1-qq')$. Dividir por $\Delta t$ da (ME) en el límite para cada tipo fijo. Probamos directamente la afirmación de equilibrio en tiempo continuo.

### 6.1. La ley de entrada y salida

Fijemos $q<z<1$. Tomemos una entrada $H_0$ con saltos de tamaño $b=1,2,\ldots$ a tasas $\lambda_b=a z^b$, independientes por tamaño. Sea $d_i=H_i-H_{i-1}=-\eta_i$. Si la entrada, los relojes y los $d_i(0)$ son independientes y estos últimos tienen ley

$$
\pi(d)=\frac{(1-z)(1-q/z)}{1-q}
\begin{cases}
(q/z)^d,&d\ge0,\\
z^{-d},&d<0,
\end{cases}                                                       \tag{BE}
$$

entonces en todo tiempo determinista los $d_i$ siguen siendo independientes de ley $\pi$. Los incrementos de cada $H_i$ tienen la misma ley de Poisson compuesta que los de la entrada. Además, el pasado de los incrementos de $H_i$ es independiente del vector actual de las primeras $i$ diferencias.

Para demostrarlo basta una columna. Dado $d=H_i-H_{i-1}$ y $d^-=\max(-d,0)$, la entrada hace bajar $d$ en $b$ a tasa $\lambda_b$. El único tipo que lo hace subir en $b>0$ es $w=b-d^-$. En efecto, el incremento es $\max\{0,w+d^-\}$. Se comprueba el balance detallado

$$
\pi(d)\,r_{b-d^-}=\pi(d+b)\,\lambda_b.                       \tag{Bal}
$$

La cadena es no explosiva por la construcción anterior y la tasa media de saltos es finita bajo (BE). Al invertir el tiempo desde el equilibrio, las subidas observadas hacia atrás se convierten en bajadas de tasas constantes $\lambda_b$. Esas bajadas se generan con procesos de Poisson independientes del estado inicial invertido. Así se obtiene la ley y la independencia del pasado de la salida. La inducción en el número de columnas es válida porque la columna siguiente usa sólo ese pasado, su diferencia inicial y su propio reloj.

**Unicidad dentro de esta clase.** Supongamos tasas generales con dinámica bien definida, brecha estacionaria de soporte $\mathbb{Z}$ y entrada y salida de Poisson compuestas de las mismas tasas $\lambda_b>0$ para todo $b\ge1$, con pasado de salida independiente de la brecha actual. Entonces (Bal) es necesaria. En efecto, los saltos de salida de tamaño $b$ que terminan en $d+b$ tienen intensidad $\pi(d)r_{b-d^-}$ por la dinámica y $\pi(d+b)\lambda_b$ por la independencia hacia atrás. La segunda igualdad puede verse contando las bajadas en la cadena invertida con su intensidad condicionada al estado inicial, o tomando el límite en un intervalo infinitesimal para cada estado fijo.

Con $d\ge0$, (Bal) fuerza $\pi(d)=\pi(0)x^d$ y $r_b=x^b\lambda_b$ con $0<x<1$. Para $d=-m$ y $b=m$ da $\pi(-m)r_0=\pi(0)\lambda_m$. Para $d=-m$ y $b=m+n$, $m,n\ge1$, se sigue $\lambda_m\lambda_n=r_0\lambda_{m+n}$. Luego $\lambda_b=r_0z^b$, con $0<z<1$. Finalmente $d=-(m+n)$, $b=n$ da $r_{-m}=r_0$. Se recuperan (ME) y (BE) con $a=r_0$ y $q=xz$. El enunciado se restringe a esta regla de actualización y a la independencia de Burke especificada.

### 6.2. Qué gana la comparación para la semilla

Bajo (BE), $d$ es la diferencia de dos geométricas independientes en $\{0,1,\ldots\}$ con razones $q/z$ y $z$. El flujo de altura y la pendiente media son

$$
j=\frac{az}{(1-z)^2},\qquad
m=\mathbb{E} d=\frac q{z-q}-\frac z{1-z}.
$$

Con $H_0(0)=0$ resulta $\mathbb{E} H_n(t)=tj+nm$ y $\operatorname{Var} H_n(t)=O_{q,z,a}(t+n)$, sumando en $L^2$ el valor inicial de $H_n$ y sus incrementos centrados. No hace falta independencia entre esos dos términos.

Para $a=1/q$ los tipos $w=1$ tienen tasa uno. La entrada tiene saltos unitarios de tasa $z/q>1$. Por acoplamiento y monotonía $H_n(t)\ge h_S(t,n)$, pues todas las alturas iniciales finitas dominan las de la semilla fuera del origen. Para $n/t\to c\in(0,1)$ se obtiene la cota $g(c)\le j+cm$, que también se entiende como $\mathbb{P}\{h_S(t,n)/t>j+cm+\epsilon\}\to0$ sin suponer existencia del límite. Escribiendo $y=(z-q)/(q(1-z))$, la expresión por minimizar es

$$
\frac{(1+y)(1+qy)}{(1-q)^2}
+\frac{c}{1-q}\left(\frac1y-qy\right),\qquad y>0 .
$$

Es estrictamente convexa y el mínimo está en la única raíz positiva de $y^2(1+q+2qy-cq(1-q))=c(1-q)$.

Incluso se puede mejorar este mayorante. Tomemos $a=(1-q)/q$. Ahora la superposición de los tipos $w\ge1$ tiene tasa uno y su peso medio es $1/(1-q)$. En la entrada se retiene por adelgazamiento una tasa uno de saltos con peso medio $1/(1-z)\ge1/(1-q)$. Condicionemos en los tiempos retenidos y en los tiempos de todas las marcas positivas en las demás columnas, sin revelar los pesos. En el evento de accesibilidad, usamos en el sistema ampliado la trayectoria que optimiza el peso unitario en esos tiempos. Cada marca recogida aporta en media al menos $1/(1-q)$ y las marcas adicionales sólo pueden ayudar. Por tanto la esperanza condicional de $H_n(t)$ domina $h_S(t,n)/(1-q)$. La varianza de esa esperanza condicional sigue siendo $O(t+n)$. Así el nuevo mayorante es

$$
(1-q)(j+cm)
=1+y+\frac c y+qy(1-c+y).
$$

Para $0<c<1$ su ínfimo en $q,y$ es $1+2\sqrt c$, alcanzado en el límite $q\downarrow0$, $y=\sqrt c$. El mayorante anterior también tiene ese ínfimo, pues su diferencia con el último vale

$$
\frac{q}{(1-q)^2}
\left[(2-q)(1+y)(1+qy)+c(1-q)(1/y-qy)\right]>0.
$$

Por tanto la familia tiene una estructura de equilibrio exacta, pero esta comparación directa no mejora la forma del libre.

## 7. Una deformación lineal exacta y el obstáculo de tres réplicas

En los mismos relojes de OSBD, fijemos $q\ge1$ y pongamos $Z_i(0)=\mathbf{1}_{\{i=0\}}$, $Z_{-1}=0$. En cada marca de la fila $i$ hacemos la actualización

$$
Z_i\longleftarrow q(Z_i+Z_{i-1}).
$$

Así $Z_n(t)$ es la suma de $q^{w}$ sobre las tuplas de llegadas de la semilla a la fila $n$, donde $w$ es la altura del camino. En efecto, en una nueva marca se puede permanecer en $i$ o llegar desde $i-1$, y en ambos casos se recoge una unidad. Por inducción en las marcas, para cada $(t,n)$ fijo,

$$
\lim_{q\to\infty}\frac{\log Z_n(t)}{\log q}=h_S(t,n),
\qquad \log 0=-\infty .
$$

Esta igualdad no requiere ningún intercambio entre $q\to\infty$ y $t\to\infty$. En particular $Z_n$ con $q=1$ cuenta tuplas viables.

### 7.1. Solución de las dos primeras réplicas

El primer momento tiene la fórmula

$$
\mathbb{E} Z_n(t)=e^{(q-1)t}\frac{(qt)^n}{n!}.
$$

Se obtiene resolviendo el sistema triangular con diagonal $q-1$ y subdiagonal $q$. Para $z>0$ y $d\ge0$ consideremos

$$
F_d(t,z)=\sum_{r\ge0}z^{2r+d}\mathbb{E}[Z_r(t)Z_{r+d}(t)].
$$

El sistema de dos réplicas se reduce a una frontera en la distancia entre las dos coordenadas. Si $L_z$ denota su operador, tenemos $F(0,z)=\mathbf{1}_{\{d=0\}}$ y

$$
\begin{aligned}
\partial_t F_d&=2(q-1) F_d+qz(F_{d-1}+F_{d+1}),&& d\ge1,\\
\partial_t F_0&=[q^2(1+z^2)-1] F_0+2q^2 z F_1 .
\end{aligned}                                                   \tag{Rep2}
$$

En efecto, en sitios distintos se suman los dos generadores individuales y en un mismo sitio se actualizan ambos factores simultáneamente. Las sumas se justifican truncando primero la suma diagonal hasta $r=N$. La derivada de esa suma se acota por una constante dependiente de $q,z$ veces la suma, por la desigualdad $2Z_r Z_{r-1}\le z^{-1}Z_r^2+z Z_{r-1}^2$. Gronwall y Cauchy–Schwarz dan $F_d\le F_0<\infty$ uniformemente en tiempos acotados. El sistema integral tiene solución única entre familias localmente acotadas pues $L_z$ es acotado en $\ell^\infty$.

Sea $R$ la única raíz en $(0,1)$ de

$$
(2q-1)R^2+\frac{(q-1)^2+q^2z^2}{qz}R-1=0,
\qquad
\Lambda_2(z)=2(q-1)+qz(R+R^{-1}).
$$

La raíz existe por los signos en cero y uno y la monotonía en $R$. El vector $f_d=R^d$ satisface $L_z f=\Lambda_2 f$. El operador es acotado y autoadjunto en $\ell^2(\pi)$ con $\pi_0=(2q)^{-1}$ y $\pi_d=1$ para $d\ge1$. La cota superior en

$$
\frac{\pi_0}{\|f\|_\pi^2}e^{t\Lambda_2(z)}
\le F_0(t,z)\le e^{t\Lambda_2(z)}
$$

resulta de $\mathbf{1}_{\{d=0\}}\le f$ y la preservación del orden por el semigrupo. Para la inferior descomponemos $\mathbf{1}_{\{d=0\}}$ en su proyección sobre $f$ y la perpendicular. En el producto escalar con su imagen por $e^{tL_z}$ la contribución de la segunda es no negativa, pues es la norma cuadrada de su imagen por $e^{tL_z/2}$.

**Exponente exacto a densidad fija.** Para toda sucesión $n/t\to c>0$ se sigue

$$
\begin{aligned}
\lim_{t\to\infty}\frac1t\log \mathbb{E}[Z_n(t)^2]
&=\inf_{z>0}\{\Lambda_2(z)-2c\log z\}\\
&>2\{q-1+c(1+\log(q/c))\}\\
&=\lim_{t\to\infty}\frac1t\log\big(\mathbb{E} Z_n(t)\big)^2 .
\end{aligned}                                                    \tag{Int2}
$$

En particular $\Lambda_2(z)=z\sqrt{4+z^2}$ cuando $q=1$.

Escribamos $a_r(t)=\mathbb{E}[Z_r(t)^2]$ y $\lambda(u)=\Lambda_2(e^u)$. La función $\lambda$ es convexa como límite de logaritmos de sumas exponenciales divididos por $t$. Es diferenciable por la fórmula explícita, acotada al ir a $-\infty$ y superlineal al ir a $+\infty$. Existe, pues, un minimizador $u$ con $\lambda'(u)=2c$. La cota superior en (Int2) sigue tomando un solo término de $F_0$. Para la inferior, bajo los pesos de probabilidad $a_r(s)e^{2ur}/F_0(s,e^u)$ se tiene $r/s\to c$ en probabilidad. Basta aplicar Chernoff a $u\pm\delta$ con $\delta$ pequeño y usar la derivada de $\lambda$. Por tanto existe $r=cs+o(s)$ con

$$
a_r(s)\ge e^{s(\lambda(u)-2cu-o(1))}.
$$

En efecto se toma un intervalo de ancho $o(s)$ con masa al menos $1/2$ y se elige su término de mayor masa. Por concatenación de tuplas y la independencia en tiempos disjuntos, $a_{r+j}(s+w)\ge a_r(s)a_j(w)$. Para $s=(1-\varepsilon)t$ faltan $j=n-r\sim c\varepsilon t$ avances. Jensen y el primer momento dan $a_j(\varepsilon t)\ge e^{-C_{c,q}\varepsilon t}$ para todo $t$ suficientemente grande. Hacer $\varepsilon\downarrow0$ prueba la igualdad. La desigualdad estricta resulta de $\Lambda_2(z)>2(q-1+qz)$ en el minimizador finito y de minimizar la expresión de un punto.

Así, aun en el conteo de tuplas, el cociente del segundo momento al cuadrado del primero crece exponencialmente. Esto cuantifica la pérdida al intentar una cota de segundo momento directa para el peso total.

### 7.2. El ansatz escalar de Bethe deja de funcionar en la tercera réplica

Siguiendo el método de ecuaciones de contacto de [TL], consideremos más generalmente una actualización lineal $Z_i\longleftarrow A Z_i+B Z_{i-1}$, con pares no negativos iid en las marcas, independientes de los relojes, con terceros momentos finitos y $\mathbb{E}[AB]>0$. Se permite dependencia dentro del par. Examinamos una clase precisa de soluciones para el generador de momentos. Para posiciones ordenadas $x_1\le x_2\le x_3$, en el interior espacial, pedimos una combinación de las seis ondas $\prod_j u_{\sigma(j)}^{-x_j}$ con amplitudes escalares que dependan de los parámetros espectrales y de $\sigma$, usando la misma fórmula en las coincidencias. Los espectros se suponen genéricos en un abierto. La obstrucción siguiente no trata soluciones con otras variables internas o con otras reglas en los contactos.

Escribimos

$$
b=\mathbb{E} B,\qquad \alpha=\frac{\mathbb{E}[(A-1)^2]}b,\qquad
C=\frac{\mathbb{E}[B^2]}b,\qquad s=\frac{2\mathbb{E}[AB]}b-1 .
$$

Para dos coordenadas coincidentes, $\Phi_{ij}$ denota evaluar la onda combinada en $(x-i,x-j)$, con la otra coordenada fija y apartada. La ecuación libre tiene contribución $2(\mathbb{E} A-1)\Phi_{00}+b(\Phi_{10}+\Phi_{01})$, mientras que el generador real da $(\mathbb{E}[A^2]-1)\Phi_{00}+2\mathbb{E}[AB]\Phi_{10}+\mathbb{E}[B^2]\Phi_{11}$. En la extensión de las ondas a argumentos desordenados se requiere por consiguiente

$$
\Phi_{01}=\alpha\Phi_{00}+s\Phi_{10}+C\Phi_{11}.
$$

Los términos que asignan el mismo espectro a la coordenada apartada se agrupan de dos en dos, por independencia lineal de las potencias de espectros distintos. La relación determina el cociente de amplitudes en cada intercambio adyacente. Salvo factor común quedan

$$
\operatorname{sgn}(\sigma)\,
\prod_{i<j}\big(u_{\sigma(i)}-s u_{\sigma(j)}
-\alpha-Cu_{\sigma(i)}u_{\sigma(j)}\big).
$$

Sean $e_j$ las funciones simétricas elementales de $u_1,u_2,u_3$ y $D=1+s+s^2-\alpha C$. En una coincidencia triple evaluamos la combinación de ondas desplazando una unidad a la izquierda las primeras $j$ coordenadas. Al dividir por $(1+s)\prod_{i<j}(u_i-u_j)\prod_i u_i^{-x}$ obtenemos

$$
\begin{aligned}
f_0&=D,\\
f_1&=e_1-(s+2)\alpha-Ce_2+C^2e_3,\\
f_2&=e_2-\alpha e_1-(s+2)Ce_3+\alpha^2,\\
f_3&=De_3 .
\end{aligned}
$$

Estas identidades se comprueban alternando el producto de los tres factores por $u_1\cdots u_j$. En la expansión se anulan las potencias repetidas. Los exponentes distintos, ordenados de mayor a menor, sólo pueden ser $(2,1,0),(3,1,0),(3,2,0),(3,2,1)$, que después de dividir por el Vandermonde dan $1,e_1,e_2,e_3$.

La ecuación en la diagonal triple exige

$$
[b e_1+3(\mathbb{E} A-1)]D=(\mathbb{E}[A^3]-1)D+
3\mathbb{E}[A^2B]f_1+3\mathbb{E}[AB^2]f_2+\mathbb{E}[B^3]f_3 .
$$

Comparar el coeficiente de $e_2$ obliga a

$$
\mathbb{E}[AB^2]=C\,\mathbb{E}[A^2B].                       \tag{Rep3}
$$

Para $A=B=q>1$ esto sería $q^3=q^4$, lo que excluye el ansatz. Además, los coeficientes de $e_1$ y $e_3$ imponen

$$
bD=3(1-\alpha C)\mathbb{E}[A^2B],\qquad
D\mathbb{E}[B^3]=3C^2(1+s)\mathbb{E}[A^2B]>0.
$$

Por ello $\alpha C<1$ y, como $\mathbb{E}[B^2]\ge b^2$, $\mathbb{E}[(A-1)^2]<1$. En particular queda excluida dentro de esta clase cualquier familia de pares con $A\to\infty$ en probabilidad cuando se toma el límite de temperatura cero. Esto incluye la elección usual $\beta^{-1}\log A\to1$ en probabilidad para $\beta\to\infty$.

## 8. Un núcleo de tres caminantes para una cota a densidad fija

Aquí sí se usa la maximización de OSBD. Conservamos dos condiciones necesarias de optimalidad de los tiempos de llegada. La suma de los pesos de las tuplas que satisfacen esas condiciones se calcula mediante un núcleo de caminantes que no colisionan. Las condiciones pueden dejar pasar tuplas subóptimas.

### 8.1. Las dos pruebas en un intervalo de la trayectoria

Sea $n\ge1$. Escribimos $0=a_0<a_1<\cdots<a_n<t$ para las llegadas, con $a_i$ una marca de la fila $i$ para $i\ge1$. La trayectoria recoge la marca de llegada y todas las de la fila activa hasta el siguiente cambio o el tiempo final. Casi seguramente no hay marcas simultáneas ni marcas en $t$ para $t$ determinista. En el evento de viabilidad elegimos, entre las tuplas óptimas, la primera en orden lexicográfico.

En un intervalo $(u,v)=(a_i,a_{i+1})$ con $1\le i<n$ denotemos por $P,A,B$ los relojes de las filas $i-1,i,i+1$, restringidos al intervalo abierto. Para la tupla elegida deben cumplirse

$$
\begin{aligned}
P((u,s))&\le1+A((u,s)) &&\text{para cada marca }s\text{ de }A,\\
B([s,v))&< A((s,v)) &&\text{para cada marca }s\text{ de }B.
\end{aligned}                                                   \tag{DosW}
$$

En efecto, si cambiamos sólo $a_i$ por una marca posterior $s$ de $A$, ganamos las marcas de $P$ en $(u,s)$ y perdemos la llegada en $u$ y las marcas de $A$ en $(u,s)$. Si cambiamos sólo $a_{i+1}$ por una marca anterior $s$ de $B$, ganamos las marcas de $B$ en $[s,v)$ y perdemos las de $A$ en $(s,v)$. En esta segunda operación un empate produciría una tupla óptima lexicográficamente anterior. La inclusión de la marca en $s$ y la desigualdad estricta de la segunda línea son importantes.

**Transformada de Laplace.** Para $q>1$, sea $p_q(d)$ la probabilidad de (DosW) en un intervalo de longitud $d$ para relojes independientes de tasas $1,q,1$, respectivamente. Para $\theta>0$ definimos

$$
K(q,\theta)=q\int_0^\infty e^{-\theta d}p_q(d)\,{\mathrm{d}}d .
$$

Se tiene

$$
\boxed{\displaystyle
\mathbb{E}[q^{h_S(t,n)}]\le
\frac{q}{\theta}\exp\{(q-1+\theta)t\}\,K(q,\theta)^{n-1}.}      \tag{CotaW}
$$

Usamos $q^{-\infty}=0$. En efecto, mayoramos $q^{h_S}$ por la suma de $q^{w}$ sobre todas las tuplas que cumplen (DosW) en cada intervalo interior, con $w$ el peso de la trayectoria. Por Mecke en las $n$ marcas de llegada, se integra sobre tiempos ordenados deterministas. Las marcas insertadas aportan $q^n$ y no intervienen en los relojes interiores de (DosW). Los intervalos abiertos son disjuntos en tiempo, de modo que las pruebas son independientes incluso cuando comparten filas. Ponderar las marcas interiores de la fila activa por $q$ cambia su tasa de uno a $q$ y produce en total $e^{(q-1)t}$. En las duraciones $d_i=a_{i+1}-a_i$, $0\le i<n$, el integrando restante es $\prod_{i=1}^{n-1}p_q(d_i)$. Se integra en $\sum_{i=0}^{n-1}d_i\le t$, con jacobiano uno. Mayorando el indicador del dominio por $\exp\{\theta(t-\sum_i d_i)\}$ resulta (CotaW). No se impusieron pruebas en el primer ni en el último tramo.

### 8.2. Resolución por una caminata en una cámara de Weyl

Pongamos $s_0=q+2+\theta$. En la expansión por palabras de $P,A,B$, la integral que define $K$ da un factor global $q/s_0$ y pesos por letra $1/s_0,q/s_0,1/s_0$. En efecto, para una palabra de longitud $j$ se integra $e^{-s_0d}d^j/j!$ y se multiplica por el producto de las tasas.

Si no hay $A$, sólo se permiten letras $P$. Si hay $A$, después de la última $A$ sólo puede haber letras $P$, por la segunda prueba. En el prefijo estrictamente anterior a esa última $A$ usemos los estados

$$
Y=1+\#A-\#P,\qquad Z=m-1-\#A+\#B,
\qquad m=\#A_{\mathrm{total}}-\#B_{\mathrm{total}},
$$

donde los conteos sin subíndice son los acumulados. Las dos pruebas equivalen a que el prefijo permanezca en $Y,Z\ge0$. Para la primera, un valor negativo de $Y$ persiste hasta justo antes de la siguiente $A$, que existe por construcción. Para la segunda, inmediatamente antes de cada $B$ se exige $\#A-\#B<m$. Si este nivel llegara a $m$ o lo superara antes de la última $A$, tendría que ocurrir un $B$ desde un nivel $\ge m$, ya que el nivel justo antes de la última $A$ es $m-1$. Esto prueba también la necesidad de $Z\ge0$ al inicio.

La caminata empieza en $(1,z)$ con $z\ge0$ libre y termina en $(y,0)$ con $y\ge0$ libre. Cada prefijo admisible determina un único $z$ por la condición terminal. Sus tres pasos, en el orden $P,A,B$, son $(-1,0),(1,-1),(0,1)$. Sea $g_j(q)$ la suma de los pesos de esos prefijos de longitud $j$, con pesos por letra $1,q,1$. Sumando la cola libre de letras $P$ resulta

$$
\boxed{\displaystyle
K(q,\theta)=\frac q{s_0-1}
\left(1+\frac q{s_0}\sum_{j\ge0}\frac{g_j(q)}{s_0^j}\right).}
\tag{KW}
$$

En particular $g_j(q)\le(q+2)^j$.

**Determinante exacto.** Los estados son las dos brechas menos uno de tres caminantes de paso $+1$ que se mantienen estrictamente ordenados. Si $x=(0,2,z+3)$ y $w=(l,l+y+1,l+y+2)$, se tiene

$$
g_j(q)=\sum_{z,y,l} q^{w_2-x_2}\, j!\,
\det\left[\frac1{(w_b-x_a)!}\right]_{a,b=1}^3.              \tag{DetW}
$$

La suma recorre $z,y,l\ge0$ enteros con $w_i\ge x_i$ para todo $i$ y $\sum_i(w_i-x_i)=j$, y $1/r!=0$ para $r<0$. Es finita pues $z\le j$, $y\le j+1$ y $l\le j$. En efecto, sin pesos, al alternar las permutaciones de los puntos finales, las trayectorias con colisión se cancelan por intercambio de los dos futuros en la primera colisión. Los caminos restantes sólo pueden llegar a los extremos en el orden original. Todos ellos tienen el mismo número $w_2-x_2$ de pasos del caminante central. Ésta es la razón para introducir el peso $q$ después de la cancelación.

### 8.3. Dos cotas certificadas

Para reproducir los números de (KW) basta una recurrencia entera. Escribamos $q=Q/J$, $\theta=T/J$, $S_0=Q+T+2J$ con enteros positivos. Fijado $N$, empezamos con $D_0(y,z)=\mathbf{1}_{\{y=1\}}$ en $0\le y,z\le N+1$ y tomamos cero fuera de ese cuadrado. Iteramos

$$
D_{j+1}(y,z)=J D_j(y+1,z)+Q D_j(y-1,z+1)+J D_j(y,z-1).
$$

Para $j<N$ se tiene $\sum_y D_j(y,0)=J^j g_j(q)$, pues una trayectoria que termina en $Z=0$ sólo puede visitar $Z\le j$ y $Y\le j+1$. Por la cola geométrica,

$$
K(q,\theta)\le
U_N=\frac Q{S_0-J}\left[
1+\frac Q{S_0}\left(
\sum_{j=0}^{N-1}\frac{\sum_y D_j(y,0)}{S_0^j}
+\frac{S_0}T\left(\frac{S_0-T}{S_0}\right)^N
\right)\right].
$$

Las dos evaluaciones siguientes se obtienen con aritmética racional, redondeando hacia arriba en la última columna.

$$
\begin{array}{c|r|r|r|c|c}
N&Q&T&J&(q,\theta)&\text{cota de }U_N\\ \hline
60&40&15&24&(5/3,5/8)&1.2589426\\
110&1676&607&1000&(1.676,0.607)&1.2918381
\end{array}
$$

Para $n/t\to c\in(0,1]$ y toda $\varepsilon>0$, (CotaW) y Markov dan, salvo probabilidad exponencialmente pequeña,

$$
\frac{h_S(t,n)}t\le
U(c)+\varepsilon,\qquad
U(c)=\min\left\{
\frac{31/24+c\log(1.2589426)}{\log(5/3)},
\frac{1.283+c\log(1.2918381)}{\log(1.676)}
\right\}.
$$

Para $0<c<1$ se hereda la misma cota para $g(c)$. En particular

$$
U(1)<2.9794,\qquad
U(c)<1+2\sqrt c\qquad (0.96171\le c\le1).
$$

Para la segunda comparación basta la segunda recta. En $c=0.96171$ es menor que $2.961332$, mientras que $1+2\sqrt c>2.961336$. Su pendiente es menor que $1/2$ y la del libre es al menos uno en ese intervalo. Las comparaciones de logaritmos se pueden certificar sumando los primeros quince términos de $2\sum_{j\ge0}x^{2j+1}/(2j+1)$, con $x=(u-1)/(u+1)$ para $\log u$, y acotando el resto por $2x^{31}/(31(1-x^2))$.

Para el plano, $h_F(t,n)$ es el máximo de las alturas de semillas situadas en las filas $0,\ldots,n$. La suma de las cotas de momentos es geométrica usando en lugar de $K$ cualquiera de los dos techos, ambos mayores que uno. Se añade el caso de cero avances con momento $e^{(q-1)t}$. Así vale la misma cota para todos los perfiles entre semilla y plano. Si $c>1$, para el plano se puede usar $U(1)+\varepsilon$. En efecto, los recorridos de más de $(1+\delta)t$ avances son inviables salvo probabilidad exponencial por la ley gamma del primer tiempo de llegada y una unión sobre las filas iniciales. Se aplica la estimación anterior a los demás y se hace $\delta\downarrow0$.

La comparación con $1+2\sqrt c$ muestra una pérdida de orden lineal frente al libre en ese intervalo, en probabilidad para el plano y también para la semilla en las direcciones viables. Esta cota no identifica la forma ni determina la escala de las fluctuaciones. El determinante resuelve exactamente el núcleo de las dos pruebas locales.

## 9. Una jerarquía exacta de operadores de transferencia

La prueba de (DosW) admite una extensión a excursiones que se apartan varias filas de la trayectoria elegida. El primer nivel es (DosW). El último recupera exactamente la distribución de la altura de la semilla en un rectángulo finito. El tamaño del estado crece con el nivel de la jerarquía.

**Criterio de optimalidad.** Fijemos una trayectoria de referencia dada por tiempos de llegada. En una marca de la fila $i$ las opciones de un camino son las siguientes. Si está en $i$, permanece y cobra una unidad. Si está en $i-1$, puede pasar a $i$ cobrando una unidad, o permanecer sin cobrar. En las demás filas no cambia de posición ni cobra. Llamaremos excursión a un tramo de otro camino que se separa de la referencia y vuelve a ella por primera vez. La separación y la reunión se definen en las posiciones inmediatamente después de cada marca. La diferencia de filas no puede cambiar de signo sin pasar por cero.

Para un entero $m\ge1$ pedimos que en toda excursión de separación máxima $\le m$ se cumplan las reglas siguientes.

- Si el otro camino se adelanta, su peso debe ser estrictamente menor que el de referencia en el tramo.

- Si se atrasa, su peso debe ser menor o igual.

Para $m\ge n$ estas pruebas son necesarias y suficientes para que la referencia sea la primera tupla óptima en orden lexicográfico. En efecto, una infracción permite injertar la excursión, mejorando el peso o adelantando la primera llegada que cambia sin alterar el peso. Recíprocamente, la diferencia de pesos de cualquier rival es la suma de las diferencias en sus excursiones. Entre ellas los dos caminos toman las mismas marcas. Si la rival empata, ninguna de sus excursiones puede haberse adelantado.

### 9.1. Recursiones en sentidos opuestos

Las pruebas se pueden implementar con dos vectores de $m$ entradas en $\mathbb{Z}\cup\{-\infty\}$. Escribimos $a_{n+1}=t$. Mientras la referencia está en la fila $i$, la posición adelantada de distancia $j$ es $i+j$ y la atrasada es $i-j$. Las entradas de filas externas a $[0,n]$ o distancias mayores que $m$ se mantienen en $-\infty$. Las actualizaciones simultáneas siguientes siempre usan los valores anteriores en la derecha.

**Adelantos, hacia adelante en tiempo.** Inicializamos $D_j=-\infty$ para $j\ge1$ en tiempo cero, con $D_0=0$ permanente. Durante $(a_i,a_{i+1})$ se tiene

$$
\begin{array}{ll}
\text{marca en }i:& D_j\leftarrow D_j-1\quad(j\ge1),\\
\text{marca en }i+j,\ j\ge1:& D_j\leftarrow1+\max(D_j,D_{j-1}).
\end{array}
$$

Las demás entradas se conservan. En una llegada $a_{i+1}$, $i<n$, se exige

$$
D_1(a_{i+1}-)<0,\qquad
D'_j=D_{j+1}(a_{i+1}-)-1\quad(j\ge1).                \tag{Der}
$$

En efecto $D_j$ es el mayor exceso acumulado sobre la referencia de un camino que se adelantó, sigue separado y está a distancia $j$. Puede iniciar su excursión por una marca en $i+1$. Sólo puede reunirse con la referencia en una llegada de ésta. En esa marca ambos cobran una unidad, lo que explica el test antes de la llegada. Los que siguen separados no cobran y su distancia disminuye en uno.

**Atrasos, hacia atrás en tiempo.** En el tiempo final inicializamos $C_j=-\infty$ para $j\ge1$, con $C_0=0$ permanente. En orden temporal inverso en $(a_i,a_{i+1})$ se usa

$$
\begin{array}{ll}
\text{marca en }i:&
C_1\leftarrow\max(0,C_1-1),\quad C_j\leftarrow C_j-1\quad(j>1),\\
\text{marca en }i-j,\ j\ge1:&
C_j\leftarrow C_j+1,\quad
C_{j+1}\leftarrow\max(C_{j+1},1+C_j).
\end{array}
$$

En la llegada $a_i$, $i\ge1$, se exige

$$
C_1(a_i+)\le1,\qquad
C'_j=C_{j+1}(a_i+)-1\quad(j\ge1).                   \tag{Izq}
$$

Aquí $C_j$ es el mayor exceso futuro de un camino que empieza $j$ filas atrás y debe reunirse por primera vez con la referencia. La opción de reunirse en una marca de $i$ da el término cero. El comienzo de un atraso sólo puede producirse en $a_i$, cuando la rival permanece en $i-1$ sin cobrar. Debe descontarse por eso una unidad de su exceso futuro. Estas interpretaciones prueban las recursiones por inducción en las marcas y justifican el descarte de toda excursión en cuanto rebasa el ancho $m$.

Para $m=1$ las dos entradas se reinician en $-\infty$ en cada cambio de fila. En el lado derecho, al final del intervalo el exceso es el máximo de $B([s,v))-A((s,v))$ sobre las marcas $s$ de $B$. En el izquierdo, al comienzo, es el máximo de $P((u,s))-A((u,s))$ sobre las marcas $s$ de $A$. Así (Der) e (Izq) son exactamente (DosW). En las franjas inicial y final puede haber además una de las dos pruebas, omitida en (CotaW).

### 9.2. Contracción de los núcleos

Pongamos $W_m(t,n;q)$ igual a la suma de $q^w$ sobre las tuplas que pasan las dos pruebas de ancho $m$, y sea $W_0=Z_n(t)$. Para cada conjunto de relojes, $n\ge1$ y $q>1$,

$$
Z_n(t)\ge W_1(t,n;q)\ge\cdots\ge W_n(t,n;q)=q^{h_S(t,n)}.          \tag{Jer}
$$

Si falla la viabilidad las sumas son vacías. La última identidad usa la unicidad de la primera tupla óptima.

Para precisar el sentido de operador de transferencia, sean $d_i$ las duraciones de las $n+1$ franjas, incluida la última. En la franja $i$ y duración $d$ definimos el núcleo $T_i^{(m)}(d;D,C;D',C')$ como la probabilidad de que, empezando con $D$ a la izquierda y $C'$ a la derecha, las dos recursiones pasen sus pruebas y den $D'$ a la derecha y $C$ a la izquierda. Se incluye en la salida derecha la operación (Der) si $i<n$, y en la salida izquierda (Izq) si $i>0$. Los relojes interiores son independientes con tasa $q$ en la fila activa y uno en las demás. Las dos recursiones comparten el reloj activo, leído en sentidos opuestos. Las otras filas que consultan son disjuntas. No se supone independencia de las dos pruebas sin condicionar ese reloj.

Con $\partial$ el estado de todas las entradas iguales a $-\infty$, Mecke y el mismo cambio de tasa que en (CotaW) dan

$$
\begin{aligned}
&\mathbb{E} W_m(t,n;q)=q^n e^{(q-1)t}\\[-2pt]
&\quad{}\times
\int_{\substack{d_0,\ldots,d_{n-1}\ge0\\\sum_{i<n}d_i\le t}}
\sum_{\substack{D_0=\partial,\ C_{n+1}=\partial\\
D_1,\ldots,D_{n+1},\,C_0,\ldots,C_n}}
\prod_{i=0}^{n}
T_i^{(m)}(d_i;D_i,C_i;D_{i+1},C_{i+1})
\prod_{i<n}{\mathrm{d}}d_i .
\end{aligned}                                                      \tag{Trans}
$$

Aquí $d_n=t-\sum_{i<n}d_i$. Sólo en (Trans), los subíndices de $D,C$ designan estados vectoriales en las fronteras de las franjas. Para relojes fijos hay una única sucesión de estados en cada sentido, antes de aplicar los tests. Por ello la suma no introduce ninguna multiplicidad. La independencia en intervalos disjuntos justifica el producto para cada sucesión fijada. La transformada de Laplace en $t$, una vez retirado el factor $e^{(q-1)t}$, convierte esta convolución en un producto de operadores positivos. Las identidades se entienden para parámetros de convergencia, por ejemplo para $\theta>0$ después de retirar dicho factor, por la cota de primer momento de $Z_n$.

El caso $m=n$ permite recuperar en principio la distribución de la altura por sus coeficientes en $q$. En efecto, cuando es finita está acotada por el total de marcas del rectángulo. Para toda altura finita, el peso de esa altura es un coeficiente de la función entera $\mathbb{E}[q^{h_S};\,h_S>-\infty]$. El paso pendiente para estudiar la escala KPZ es controlar este producto de núcleos cuando $n$ y $m$ crecen. La solución determinantal de un nivel por sí sola no da ese control.

## 10. Ancho dos y una cota de forma mediante una matriz finita

El segundo nivel de (Jer) permite reforzar la cota de forma anterior. Para $n/t\to c$ con $0<c\le1$ y todo $\varepsilon>0$, salvo probabilidad exponencialmente pequeña, simultáneamente para $S\le G\le F$,

$$
\frac{h_G(t,n)}t\le U_2(c)+\varepsilon,\qquad
U_2(c)=\min\left\{
\frac{1.01+c\log(1.4407524)}{\log(1.6)},
\frac{1.09+c\log(1.1600737)}{\log(1.54)}
\right\}.                                         \tag{Cota2}
$$

En particular

$$
U_2(1)<2.86831,\qquad U_2(c)<1+2\sqrt c\quad(0.749\le c\le1).
$$

En $c=0.749$ la primera recta es menor que $2.730850$ y el libre supera $2.730895$. La pendiente de la recta es menor que uno. Estas desigualdades se certifican con la misma serie de logaritmos que antes. Para $c>1$ se puede usar $U_2(1)$ por el recorte de primeras llegadas.

### 10.1. Un recorte que relaja las pruebas

Trabajamos sólo con los $n-1$ intervalos interiores de (CotaW). Se omiten las pruebas de los dos intervalos exteriores. En cada intervalo interior se leen cinco relojes, el activo de tasa $q$ y los de las filas a distancia uno y dos en ambas direcciones, de tasa uno. En los bordes se pueden añadir relojes ficticios independientes. La fila $-1$ sólo afectaría la segunda entrada del vector de atrasos en el primer intervalo interior, sin más pruebas a la izquierda. Análogamente la fila $n+1$ sólo afectaría la segunda entrada de adelantos en el último intervalo interior.

Tomamos el alfabeto de trece estados

$$
\mathcal{S}=\{-\infty,-3,-2,-1,0,\ldots,8\},\qquad
\tau(x)=\begin{cases}
-\infty,&x<-3,\\
\min(x,8),&x\ge-3 .
\end{cases}
$$

Se aplica $\tau$ después de cada actualización y de cada cambio de fila. Al entrar por la primera frontera izquierda se inicia el vector de adelantos con las dos entradas $-\infty$, y por la última frontera derecha se hace lo mismo con el de atrasos. Todas las actualizaciones son monótonas y $\tau(x)\le x$. Por ello, cualquier trayectoria que pasa las pruebas exactas de ancho dos sigue pasando las recortadas. Los valores iniciales elegidos también relajan las pruebas, pues ignoran las excursiones procedentes de los intervalos exteriores.

**La matriz de una franja.** En una frontera basta guardar un par $(d,c')\in\mathcal{S}^2$, pues la segunda coordenada de cada vector después del cambio de fila es $-\infty$. Para una palabra de relojes interiores, se entra por la izquierda con $D=(d,-\infty)$ y por la derecha con $C=(b,-\infty)$. Si las salidas antes de las pruebas son $(D_1,D_2)$ a la derecha y $(C_1,C_2)$ a la izquierda, sólo se acepta si $D_1<0$ y $C_1\le1$. Entonces el índice izquierdo de la matriz es $(d,\tau(C_2-1))$ y el derecho $(\tau(D_2-1),b)$. Para cada palabra se pone un uno en estas entradas para los pares de datos entrantes que se aceptan, y ceros en las demás. Un índice izquierdo y uno derecho determinan los datos entrantes, de modo que no se suman multiplicidades en una entrada.

Sea $M$ la matriz de tamaño $169$ obtenida promediando esas matrices en los relojes del intervalo y en la duración $v$, con medida $q e^{-\theta v}{\mathrm{d}}v$. Al sumar en todas las fronteras externas se obtiene por (Trans) y la mayoración del simplex de (CotaW), para $n\ge1$,

$$
\mathbb{E}[q^{h_S(t,n)}]\le
\frac q\theta e^{(q-1+\theta)t}\,
\mathbf{1}^{\mathsf T}M^{n-1}\mathbf{1} .
$$

La suma sobre las fronteras externas sólo aumenta la expresión. En particular, si $Mh\le r h$ para algún vector estrictamente positivo, la última forma bilineal está acotada por una constante veces $r^{n-1}$. Basta probarlo para dos elecciones de parámetros.

### 10.2. Certificado por operaciones enteras

Precisamos la verificación para que no haga falta estimar numéricamente un radio espectral. Ponemos $q=Q/J$, $\theta=T/J$, $J=100$, $S_*=Q+4J+T$ y $N=260$. Una palabra de $j$ letras tiene en $M$ peso $(Q/S_*)\prod_{i=1}^j(w_i/S_*)$, con $w_i=Q$ para la letra activa y $w_i=J$ para las demás. La masa de las palabras de longitud al menos $N$ es

$$
\frac QT\left(\frac{Q+4J}{S_*}\right)^N<10^{-7}
$$

para los dos pares de la tabla siguiente.

Para cada una de las cinco letras $\ell$, sean $f_\ell(D)$ y $g_\ell(C)$ las actualizaciones recortadas en el sentido propio de cada vector, con $D,C\in\mathcal{S}^2$. En particular se usa la identidad si la letra no afecta al vector. Para una matriz $V$ indexada por estos dos vectores definimos

$$
(L_\ell V)(D,C)=
\sum_{B:\,g_\ell(B)=C}V(f_\ell(D),B).
$$

Este operador antepone una letra al intervalo. El vector de adelantos la atraviesa hacia la derecha y se suman las entradas de atrasos que al atravesarla hacia la izquierda dan $C$.

Para un vector entero positivo $h$ de tamaño $169$ definimos

$$
\begin{aligned}
H(D,C)&=\mathbf{1}_{\{D_1<0,\ C_2=-\infty\}}
h(\tau(D_2-1),C_1),\\
V_0&=0,\qquad
V_{j+1}=\left\lceil
\frac{QH+\sum_\ell w_\ell L_\ell V_j}{S_*}
\right\rceil,\quad 0\le j<N.
\end{aligned}
$$

Los techos se toman entrada a entrada. La primera línea corresponde a terminar la palabra por la derecha y efectuar el test de adelanto. Por inducción, $V_N$ mayora la suma de las palabras de longitud menor que $N$ con ese test y el peso terminal $h$. El test de atraso y la cola de las palabras se incorporan al definir

$$
(\mathcal{U} h)(d,c')=
\sum_{\substack{C_1\le1\\\tau(C_2-1)=c'}}
V_N((d,-\infty),C)
+\left\lceil 10^{-7}\sum_{a,b}h(a,b)\right\rceil .
$$

En efecto, para cada índice de entrada y salida, la contribución omitida de una palabra es a lo sumo una vez su peso. Así $Mh\le\mathcal{U} h$.

Con $A=10^{14}$ se inicia $h_0=A\mathbf{1}$ y se repite

$$
h_{j+1}=\mathbf{1}+
\left\lfloor\frac{A\,\mathcal{U} h_j}{\max_i(\mathcal{U} h_j)_i}
\right\rfloor .
$$

El cuadro da los enteros $R_j=\max_i\lceil10^7(\mathcal{U} h_j)_i/(h_j)_i\rceil$.

$$
\begin{array}{rr|rrrrr}
Q&T&R_0&R_1&R_5&R_{10}&R_{14}\\ \hline
160&41&55353670&17233602&14409605&14407525&14407524\\
154&55&47942586&13587000&11602256&11600737&11600737
\end{array}
$$

Sólo se utiliza la desigualdad en $j=14$. El redondeo en la elección de $h_j$ es irrelevante para la prueba, pues se verifica directamente cada entrada de $Mh_{14}\le10^{-7}R_{14}h_{14}$. Así se obtienen las dos rectas de (Cota2) por Markov y, para el plano, por suma geométrica como en (CotaW). El recorte se hizo siempre en la dirección que permite una cota superior. No se supone que el estado finito sea suficiente para la ley exacta.

## 11. Control del error de truncación y fórmula para la forma

El paso al régimen proporcional sí se puede justificar para una cantidad macroscópica. Es importante usar una transformada espacial además de la temporal. Fijemos $\beta>0$, $q=e^\beta$ y $\lambda=\beta\rho$. Escribimos

$$
\begin{aligned}
A(t)&=\mathbb{E} e^{\beta W_t(\rho)},\\
B_m(t)&=\sum_{n\ge0}e^{\lambda n}\mathbb{E} W_m(t,n;q),
\qquad W_m(t,0;q)=q^{N_0(0,t]} .
\end{aligned}
$$

Aquí $W_t(\rho)$ es el máximo con inclinación de la sección 2 y $W_m(t,n;q)$ la suma de la jerarquía de excursiones. En la suma podemos realizar todas las trayectorias con extremo final común en la fila cero y origen en $-n$ por invariancia en espacio. Para $m\ge2$ existen los límites

$$
P(\beta,\rho)=\lim_{t\to\infty}t^{-1}\log A(t),\qquad
P_m(\beta,\rho)=\lim_{t\to\infty}t^{-1}\log B_m(t).
$$

El resultado cuantitativo, uniforme en $0<\beta\le b$ y $|\rho|\le R$, es

$$
\boxed{\displaystyle 0\le P_m(\beta,\rho)-P(\beta,\rho)
\le C_{b,R}\frac{\log(m+1)}m .}              \tag{Err}
$$

Por consiguiente, para $\beta_m\downarrow0$ con $m\beta_m/\log(m+1)\to\infty$,

$$
\boxed{\displaystyle v(\rho)=\lim_{m\to\infty}
\frac{P_m(\beta_m,\rho)}{\beta_m},\qquad
g(c)=\min_\rho\{v(\rho)-c\rho\},\quad 0<c<1.}                     \tag{Pres}
$$

**Dos sentidos de concatenación.** El argumento de concatenación de óptimos en losas independientes da $A(s+t)\ge A(s)A(t)$. En cambio $B_m(s+t)\le B_m(s)B_m(t)$. En efecto, al cortar en el tiempo $s$ una trayectoria que pasa las pruebas, cada restricción las pasa entre sus propios extremos, pues una excursión prohibida en la restricción se podría injertar en la trayectoria completa. Se suma sobre la fila del corte y se usa independencia. Además por (Jer) y el primer momento

$$
1\le A(t)\le B_m(t)\le
\exp\{(q-1+q e^\lambda)t\}.
$$

La primera comparación con $B_m$ usa que la suma contiene al menos un óptimo de cada desplazamiento viable. Por superaditividad y subaditividad se obtienen ambos límites, como supremo e ínfimo respectivamente de los cocientes de tiempo finito. Así en todo tiempo positivo

$$
t^{-1}\log A(t)\le P\le P_m\le t^{-1}\log B_m(t).        \tag{Sand}
$$

**Cuántas tuplas sobreviven.** Para un desplazamiento $n$ guardemos sólo las llegadas a las filas $m,2m,\ldots,Lm$, con $L=\lfloor n/m\rfloor$, contadas desde el origen de la trayectoria. Dos tuplas que pasan las pruebas y tienen las mismas llegadas guardadas deben coincidir. En cada tramo entre llegadas guardadas, incluido el primero y el último, las dos trayectorias tienen los mismos extremos y no pueden separarse más de $m$ filas. La primera tupla óptima entre esos extremos es única y las pruebas obligan a ambas a ser esa tupla. La marca común de un corte, si existe, se cuenta sólo al final del tramo anterior.

Sea $S_{n,m}$ el número de elecciones crecientes de esas $L$ marcas, aun sin exigir que se puedan completar. Para $L=0$ vale uno. Partimos el tiempo en $K=\lceil t/m\rceil$ intervalos de longitud a lo sumo $m$. Hay a lo sumo $2^{K+L}$ listas no decrecientes de intervalos para las marcas guardadas. Para cada lista la cantidad de opciones se acota por un producto de $L$ conteos Poisson independientes de medias a lo sumo $m$, ya que las filas son distintas. Por Minkowski,

$$
\|S_{n,m}\|_m\le 2^{K+L}(C m)^L.                 \tag{List}
$$

En efecto $\|{\mathrm{Pois}}(m)\|_m\le Cm$ por el momento exponencial a parámetro uno.

**Del conteo a la presión.** Elijamos $D$ grande dependiendo sólo de $b,R$. La suma de $B_m$ para $n>Dt$ es a lo sumo $e^{-t}$, pues introducir el factor $e^{n-Dt}$ y usar el primer momento da $\exp\{(q-1+qe^{\lambda+1}-D)t\}$. Para los demás términos, en el entorno de extremo común cada tupla con inclinación pesa a lo sumo $e^{\beta W_t(\rho)}$. Por Hölder con $p=m/(m-1)$,

$$
B_m(t)\le e^{-t}+
\big(\mathbb{E} e^{p\beta W_t(\rho)}\big)^{1/p}
\sum_{n\le Dt}\|S_{n,m}\|_m .
$$

Por (List), el límite superior del logaritmo de la suma dividido por $t$ es a lo sumo $C_{b,R}\log(m+1)/m$. La función $u\mapsto t^{-1}\log\mathbb{E} e^{u W_t(\rho)}$ es convexa, no negativa, y está acotada uniformemente en $[0,2b+1]$ por el primer momento con $q=e^u,\lambda=u\rho$. Por tanto es uniformemente Lipschitz en $[0,2b]$. Reemplazar $p\beta$ por $\beta$ cuesta a lo sumo $C_{b,R}/m$ en el logaritmo normalizado. Esto prueba (Err). El mismo argumento antes de pasar al límite da para $t\ge2$

$$
0\le\frac1t\log\frac{B_m(t)}{A(t)}
\le C_{b,R}\left(\frac{\log(m+1)}m+
\frac{\log(t+1)}t\right).
$$

Por Jensen $P(\beta,\rho)\ge\beta v(\rho)$. Para $\epsilon>0$ separamos en $A(t)$ el evento de (Sup). Su contribución es exponencialmente pequeña para $\beta$ suficientemente chico por Cauchy–Schwarz, pues $t^{-1}\log\mathbb{E} e^{2\beta W_t(\rho)}=O_R(\beta)$ por convexidad y el valor cero en $\beta=0$. Fuera de ese evento la contribución es a lo sumo $\exp\{\beta t(v(\rho)+\epsilon)\}$. Así $P(\beta,\rho)/\beta\to v(\rho)$, y (Err) prueba (Pres).

### 11.1. Una serie de potencias de un único operador

Para $m$ fijo, $P_m$ se obtiene como abscisa de convergencia de la transformada de Laplace de $B_m$. En detalle, sea $\theta>0$ y transformemos cada núcleo de (Trans) en su duración con peso $e^{-\theta d}$. Para $n\ge 2m-1$ hay $m$ núcleos del borde inicial, $r=n+1-2m$ núcleos interiores idénticos y $m$ del borde final. En el interior todas las distancias hasta $m$ están disponibles en ambos sentidos. En cada borde la restricción sólo depende de la distancia a ese borde. Las entradas inválidas se fijan en $-\infty$ y las operaciones de llegada se incluyen como en (Trans). Denotemos el núcleo interior transformado por $T$, y los productos de borde con sus condiciones externas por una fila $\ell$ y una columna $r_0$. Todos dependen de $m,q,\theta$. Entonces

$$
P_m=q-1+\inf\left\{\theta>0:
\sum_{j\ge0}(qe^\lambda)^j\,\ell T^j r_0<\infty\right\}.          \tag{Op}
$$

En efecto la serie, multiplicada por $(qe^\lambda)^{2m-1}$, es la contribución de esos $n$ a la integral de $e^{-(q-1+\theta)t} B_m(t)$. Los términos de $n$ menores son finitos para $\theta>0$ por el primer momento. Todas las sumas son no negativas. La existencia del límite de crecimiento de $B_m$ y la contribución de $n=0$ justifican la abscisa, sin hipótesis espectrales de compacidad.

Así se puede tomar el límite de tiempo a ancho fijo y después recuperar la forma, con un error de truncación explícito en la presión. En (Op) los estados son numerables incluso a ancho fijo. En particular (Err) no permite descartar la multiplicidad de tuplas en la transformada centrada a parámetro $\beta\asymp t^{-1/3}$. Allí se necesitaría un error $o(1)$ en el logaritmo total para transferir sin corrección una ley límite.

### 11.2. Matrices finitas que recuperan la presión

Se puede eliminar también la infinitud del espacio de estados en (Op). Además de limitar las excursiones a ancho $m$, se aplica a cada entrada de ambos vectores, después de cada operación, la regla

$$
\tau_m(x)=
\begin{cases}
-\infty,&x<-m,\\
\min(x,m),&x\ge -m .
\end{cases}
$$

Conservamos todas las pruebas de borde. Denotemos por $\widehat W_m$, $\widehat B_m$ y $\widehat P_m$ las cantidades correspondientes. Por monotonía se relajan las pruebas. Se tiene, para $m\ge2$,

$$
\boxed{\displaystyle
P\le P_m\le\widehat P_m\le P+C_{b,R}\frac{\log(m+1)}m,
\qquad
v(\rho)=\inf_{\beta>0,\ m\ge2}\frac{\widehat P_m(\beta,\rho)}\beta .}
\tag{Fin}
$$

La cota de error es uniforme en $0<\beta\le b$, $|\rho|\le R$. Para la igualdad basta tomar la sucesión de (Pres) y usar Jensen en el otro sentido. Cada $\widehat P_m$ está dado por (Op) con matrices finitas. Un estado de frontera tiene a lo sumo $(2m+2)^{2m}$ posibilidades. La complejidad puede ser muy alta.

**Por qué sigue habiendo subaditividad.** Si se corta en tiempo determinista, en la pieza posterior se reinicia el vector de adelantos en $-\infty$, y en la anterior se reinicia el de atrasos del mismo modo. Las operaciones restantes son monótonas aun con recorte, y prohibir filas externas a una pieza sólo puede disminuir las entradas disponibles. Por ello ambas piezas siguen pasando sus pruebas. Así $\widehat P_m$ existe y es el ínfimo de $t^{-1}\log\widehat B_m(t)$, como en (Sand).

**Control del costo de recortar las entradas.** Usaremos este ínfimo a un solo tiempo $t=m/K$, donde $K$ es una constante grande que depende de $b,R$. Tomamos el mismo $D$ que en la prueba de (Err) y $K>D$. Los términos de $n>Dt$ suman a lo sumo $e^{-t}$ pues $\widehat W_m\le Z_n$. Para $n\le Dt<m$, consideremos el evento de que ninguna cadena de marcas en las filas $0,\ldots,n$, creciente en tiempo y no decreciente en fila, tenga longitud mayor que $m$. En dicho evento el recorte no cambia nada. En efecto, todo exceso finito de las recursiones exactas es una diferencia de dos pesos de tramos, ambos en $[0,m]$. Tampoco actúa el límite de ancho porque $n\le m$. Por tanto sobre el evento $\widehat W_m=q^{h_S(t,n)}$.

Para controlar el complemento $\mathcal{B}$ basta acotar $\mathbb{E}[Z_n\mathbf{1}_{\mathcal{B}}]$. Por Mecke en las llegadas y cambio de tasa, dividir esta esperanza por $\mathbb{E} Z_n$ equivale a promediar la probabilidad de $\mathcal{B}$ en el entorno con $n$ llegadas insertadas y tasa $q$ en la fila activa, para tiempos de llegada ordenados. Quitando las llegadas, una cadena excesiva todavía deja al menos $l=m+1-n$ marcas ordenadas. Los relojes restantes se dominan por relojes independientes de tasa $q$ en todas las filas. Por conteo de secuencias de filas y el momento factorial de Poisson,

$$
\frac{\mathbb{E}[Z_n\mathbf{1}_{\mathcal{B}}]}{\mathbb{E} Z_n}
\le \binom{n+l}n \frac{(qt)^l}{l!}
\le 2^{m+1}\left(\frac{e\,e^b}{K-D}\right)^l ,
\qquad l\ge (K-D)t .
$$

Como $\sum_n e^{\lambda n}\mathbb{E} Z_n=\exp((q-1+qe^\lambda)t)$, se puede elegir $K$ tan grande que la suma ponderada de estos errores sea a lo sumo $e^{-t}$ para $t\ge1$. Por lo tanto

$$
\widehat B_m(t)\le (\lfloor Dt\rfloor+1)A(t)+2e^{-t}.
$$

Aquí cada término exacto se acota por $A(t)$ usando el perfil lineal. Tomando logaritmos, dividiendo por $t=m/K$ y aplicando (Sand) se obtiene (Fin), aumentando la constante para los pocos $m<K$.

**Resolución de cada matriz.** En un intervalo interior se leen $2m+1$ relojes, con suma de tasas $q+2m$. A cada letra se asocian sus funciones deterministas en los dos vectores, como en la sección 10. El operador que antepone una letra a una palabra es el mismo $L_\ell$ de esa sección con vectores de $m$ entradas. Para cada elección de datos terminales, la suma sobre palabras es la serie geométrica matricial con operador

$$
\frac{\sum_\ell w_\ell L_\ell}{q+2m+\theta},
$$

con tasas $w_\ell$. Para $\theta>0$ usamos la norma $\max_D\sum_C|V(D,C)|$, en la que cada $L_\ell$ tiene norma a lo sumo uno, por la fórmula de la sección 10. El factor inicial es $1/(q+2m+\theta)$ si se deja el factor $q$ de cada llegada fuera de la matriz como en (Op). Se procede igual en el borde con las letras disponibles. Por tanto las entradas transformadas son racionales en $q,\theta$. La serie escalar de (Op) se decide por el radio espectral de $qe^\lambda T$ restringido a los estados accesibles desde $\ell$ y que pueden llegar al soporte de $r_0$. En efecto, las demás entradas no contribuyen y en cada clase irreducible relevante se aplica Perron–Frobenius.

En particular, para $0<c<1$ se tienen cotas en ambos sentidos que en el límite determinan la misma cantidad,

$$
\boxed{\displaystyle
\sup_{t>0}\min_\rho\{v_t(\rho)-c\rho\}
=g(c)=\inf_{\substack{\rho\in\mathbb{R},\ \beta>0\\m\ge2}}
\left\{\frac{\widehat P_m(\beta,\rho)}{\beta}-c\rho\right\}.}
\tag{Dos}
$$

En el último ínfimo $\rho$ recorre toda la recta. La primera igualdad se sigue de (Leg) y $v_t\le v$. La segunda usa (Fin). Esto da un procedimiento con cotas verificables, aunque la dimensión limita su uso computacional.

### 11.3. La transformada puntual de la semilla

También hay una versión sin sumar sobre desplazamientos. Escribamos

$$
F_\beta(t,n)=\mathbb{E} e^{\beta h_S(t,n)},\qquad
F_{\beta,m}(t,n)=\mathbb{E} W_m(t,n;e^\beta)
$$

con contribución nula de la semilla inaccesible, también en $\beta=0$. Para $n\le t$, $t\ge2$, $m\ge2$ y $0\le\beta\le b$,

$$
0\le \frac1t\log\frac{F_{\beta,m}(t,n)}{F_\beta(t,n)}
\le C_b\left(\frac{\log(m+1)}{m}+\frac1t\right).            \tag{Punt}
$$

En efecto, se aplica directamente (List) y Hölder a $W_m\le S_{n,m}\exp(\beta h_S)$. Los logaritmos normalizados de $F_\beta$ son convexos, no decrecientes y uniformemente acotados en $[0,2b+1]$. Para la cota superior basta el primer momento y para la inferior la probabilidad de acceso, uniformemente positiva por el límite normal de la Poisson y por compacidad a tiempo acotado. Se concluye por la misma estimación de Lipschitz.

Para $0<c<1$ existe además

$$
L_c(\beta)=\lim_{n/t\to c,\ t\to\infty}
t^{-1}\log F_\beta(t,n)
=\sup_{k\ge1}\frac{c}{k}\log F_\beta(k/c,k),\qquad
L_c'(0+)=g(c).                                                     \tag{LPt}
$$

En efecto, la concatenación entre extremos fijos da $F_\beta(t+s,n+k)\ge F_\beta(t,n)F_\beta(s,k)$, también con la convención de inaccesibilidad. En la recta exacta se aplica superaditividad. Para una sucesión general se puede empezar con $\lfloor(1-\delta)ct\rfloor$ avances en la recta exacta y completar hasta $(t,n)$, o bien completar desde $(t,n)$ hasta $\lceil(1+\delta)ct\rceil$ avances en la recta exacta. Ambos complementos son viables con probabilidad tendiente a uno pues su cociente de avances a duración tiende a $c$. Esto da las dos cotas al enviar $\delta$ a cero. La derivada a derecha se obtiene por (Inf), la cota superior exponencial que se sigue de (Sup) y (Leg), y Cauchy–Schwarz en el evento excepcional. Para esta última aplicación se usa que $t^{-1}\log F_{2\beta}(t,n)\le C\beta$ para $\beta$ chico por convexidad y $F_0\le1$.

**Cálculo de $L_c$ mediante las matrices finitas.** Para $\beta>0$ fijo se obtiene también

$$
\boxed{\displaystyle
L_c(\beta)=\inf_{\lambda\in\mathbb{R}}
\{P(\beta,\lambda/\beta)-\lambda c\},\quad
0\le\inf_{\lambda\in\mathbb{R}}
\{\widehat P_m(\beta,\lambda/\beta)-\lambda c\}-L_c(\beta)
\le C\frac{\log(m+1)}m .}                                        \tag{Dual}
$$

La constante es uniforme en $0<\beta\le b$ y $c$ en un compacto de $(0,1)$. La misma prueba de (Fin) es uniforme cuando se acota $|\lambda|$ en lugar de $|\rho|$, pues en esa prueba sólo se usa $q\le e^b$ y un mayorante de $e^\lambda$.

Para verlo, extendemos primero $L_x(\beta)$ a todo $x>0$ por el supremo sobre la recta exacta de (LPt), sin afirmar aquí la fórmula de la derivada fuera de $(0,1)$. Es finito y localmente acotado por el primer momento y por la probabilidad de acceso. Por ejemplo en $t=k/x$ esta última es al menos $e^{-t}t^k/k!$. La función de $x$ es cóncava. Dados $x,y>0$, $0<p<1$, tomamos $k$ avances en tiempo $t=k/(px+(1-p)y)$ y dividimos el tiempo en $pt$ y $(1-p)t$. En el primer tramo asignamos $\lfloor ptx\rfloor$ avances y en el segundo los restantes. Para justificar el redondeo basta observar que el límite de (LPt) para cocientes que tienden a $x$ sigue siendo válido para $x\ge1$. En el argumento de completar con un tramo adicional de duración $w\sim\delta t$ y $l/w\to x$ se usa ahora $\mathbb{P}({\mathrm{Pois}}(w)=l)\ge e^{-C_x w}$ en lugar de la convergencia a uno. El costo normalizado se anula al hacer $\delta\downarrow0$. Por concatenación se sigue la concavidad anunciada. En cero se puede añadir el valor $q-1$ correspondiente a $n=0$, usando ese tramo sin redondeo.

En el entorno de extremo común $A(t)$ es la esperanza de un máximo. Por lo tanto domina cada $e^{\lambda n}F_\beta(t,n)$ y está acotado por la suma de esos términos. Para $n\le Dt$ cada uno es a lo sumo $\exp\{t\sup_{x\ge0}(L_x(\beta)+\lambda x)\}$ por el supremo sobre la recta exacta. El resto se acota como en (Err). En consecuencia $P(\beta,\lambda/\beta)$ es precisamente $\sup_{x\ge0}(L_x(\beta)+\lambda x)$. Una recta de soporte en $c$ da la primera igualdad de (Dual). Para $c$ en el compacto indicado, las pendientes de soporte se acotan uniformemente comparando con dos puntos fijos de $(0,1)$ a ambos lados del compacto, pues $0\le L_x(\beta)\le q-1+q$ allí y en el compacto. Al evaluar (Fin) en el negativo de una de estas pendientes se obtiene la cota de error de (Dual).

**Una meta intermedia a escala cúbica.** Para estudiar si $L_c(\beta)-\beta g(c)$ es de orden $\beta^3$ al acercarse a cero por la derecha, se pueden usar (Punt) y (Dual) con $m=\lceil\beta^{-3-\epsilon}\rceil$ para cualquier $\epsilon>0$. Tras tomar límite superior o inferior en tiempo, el error será $o(\beta^3)$. Esta reducción no establece el comportamiento cúbico. Incluso si se lo probara, el orden de límites de (LPt) aún sería distinto del necesario para obtener Tracy–Widom.

## 12. Fluctuaciones y respuesta a una marca

### 12.1. Una identidad de dos futuros y una cota logarítmica

Para $0\le i\le n$, $0<s<t$, escribimos $D_{i,s}F$ para el cambio en $F$ al añadir una marca en $(i,s)$, y $\mathcal{F}_{s-}$ para los relojes anteriores a $s$. Consideramos la altura plana $F=h_F(t,n)$, o la de semilla $F=\max(0,h_S(t,n))$ con cero en caso de inaccesibilidad. Por monotonía $D_{i,s}F\ge0$. Definimos $p_i(s)=\mathbb{E}[D_{i,s}F\mid\mathcal{F}_{s-}]$. La representación de Clark–Ocone en Poisson [LP] y la isometría dan

$$
\boxed{\displaystyle
\operatorname{Var}F=\int_0^t\sum_{i=0}^n\mathbb{E}[p_i(s)^2]\,ds,\qquad
\sum_{i=0}^n\mathbb{E} p_i(s)=\partial_t\mathbb{E} F=:j_{t,n}.}                    \tag{R}
$$

La derivada se toma con $n$ fijo. La primera identidad equivale a multiplicar los efectos de una misma marca en dos futuros independientes con pasado común. Para la segunda, insertamos en $s$ una losa independiente de duración $\delta$. Por homogeneidad el valor esperado cambia a la media en $t+\delta$. La contribución de una sola marca da la suma indicada al dividir por $\delta$. Dos o más marcas contribuyen $O_{t,n}(\delta^2)$ antes de dividir porque la altura truncada se acota por el total de marcas. La expansión Poisson también justifica diferenciabilidad. Tomando la losa al final del intervalo se deduce $j_{t,n}\ge1$ para el plano y $j_{t,n}\ge\mathbb{P}(T_{n,0}\le t)$ para la semilla.

Para $n/t\to c\in(0,1)$ en la semilla, o $n=O(t)$ en el plano, obtenemos

$$
\liminf_{t\to\infty}
\frac{\operatorname{Var} F}{\log t}\ge1 .             \tag{Log}
$$

En efecto, la marca sólo puede influir si en el tiempo $u=t-s$ restante hay una cadena ordenada de marcas en $i+1,\ldots,n$. La probabilidad es $\mathbb{P}({\mathrm{Pois}}(u)\ge n-i)$. Además la norma $L^2$ del cambio es $O(1+t^2)$ por la cota de marcas totales. Por Cauchy–Schwarz y Chernoff, para $\epsilon>0$ y $u\ge C_\epsilon\log t$, con $C_\epsilon$ suficientemente grande,

$$
\sum_{n-i>(1+\epsilon)u}\mathbb{E} p_i(t-u)=o(1)
$$

uniformemente. Por (R) la masa restante es al menos $1-o(1)$. Su suma de cuadrados en esperanza es al menos $(1-o(1))^2/(1+(1+\epsilon)u)$. Integramos hasta $t$ y hacemos $\epsilon\downarrow0$. En la semilla (Log) vale también para la varianza condicionada a accesibilidad, pues la probabilidad de fracaso es exponencialmente pequeña y los momentos truncados crecen a lo sumo polinómicamente.

**Qué estimación alcanzaría para la varianza KPZ.** Si para $1\le u\le t$ se probara $\sum_i\mathbb{E} p_i(t-u)^2\le C u^{-1/3}$, con integral acotada en $0<u<1$, y una cota inversa del mismo orden en un intervalo $[\delta t,2\delta t]$ con $0<\delta<1/2$, se tendría $\operatorname{Var} F\asymp t^{2/3}$. Es una condición suficiente. El cuadrado se toma después de promediar el futuro y antes de promediar el pasado. Un control de la anchura de la respuesta media $\mathbb{E} p_i$ por sí solo no da la cota superior requerida.

### 12.2. Fórmula estacionaria para una dirección arbitraria

Sea $\mu$ una ley de $\mathcal{I}$ de densidad determinista $\rho$. Dada una configuración $\eta$, iniciamos dos procesos idénticos salvo por una marca adicional en la fila cero en el instante inicial de uno de ellos. Anclamos las alturas antes de la marca y no las volvemos a anclar. Sea $r_x(u,\eta)$ la esperanza sobre los relojes futuros del aumento en la altura de la fila $x$ en tiempo $u$. Vale cero para $x<0$. Por monotonía, contracción en norma uniforme y la condición de propagación,

$$
0\le r_x(u,\eta)\le f(\eta_0)\mathbb{P}({\mathrm{Pois}}(u)\ge x)
\quad (x\ge0),\qquad
\sum_{x\in\mathbb{Z}}\mathbb{E}_\mu r_x(u,\eta)=v(\rho).                   \tag{Masa}
$$

Para la igualdad, fijamos los relojes de una losa futura de longitud $u$. La altura en cero es una función del perfil de entrada, un máximo de sumas que sólo consulta los sitios $[-D_u,0]$. Anteponemos una losa de duración $\delta$ desde el equilibrio. La variación de esa función al aplicar sucesivamente sus marcas se escribe telescópicamente. Sólo contribuyen las de los sitios consultados y cada cambio se acota por $f(\eta_i)$ justo antes de la marca. Por compensación y estacionariedad, al promediar también la losa futura, la suma tiene esperanza $\delta\sum_x\mathbb{E}_\mu r_x(u,\eta)$. La traslación vertical no afecta ningún cambio y la suma es integrable por la cota anterior. Por otro lado el aumento esperado es $\delta v(\rho)$.

**Hipótesis adicional para la varianza.** Supongamos ahora $\mathbb{E}_\mu\eta_0^2<\infty$. Para $G=h_n(t)-h_0(0)$ en la recta entera se tiene

$$
\boxed{\begin{aligned}
\operatorname{Var}_\mu G
={}&\int_0^t \sum_{x\in\mathbb{Z}}\mathbb{E}_\mu r_x(u,\eta)^2\,du\\
&+\int_0^\infty\sum_{x\in\mathbb{Z}}\mathbb{E}_\mu
\big[r_{x+n}(u+t,\eta)-r_x(u,\eta)\big]^2\,du .
\end{aligned}}                                                     \tag{Est}
$$

En particular la primera integral no depende de $n$. La segunda contiene toda la dependencia espacial y es no negativa. En ella las dos respuestas se evalúan en la misma configuración.

En efecto, $G$ es de cuadrado integrable por la suma finita de gradientes iniciales y por la descomposición de $J_n(t)$ en integral compensada y deriva, usando la hipótesis de segundo momento. El equilibrio es función de los relojes anteriores, como probamos en la sección 3. Aplicamos [LP] al proceso de Poisson bilateral ordenado por el tiempo. Equivalentemente se cambia la variable temporal mediante $s\mapsto e^s$ para trabajar en el semieje. Una inserción en tiempo $s$ deja intactos los gradientes anteriores y luego se propaga por la regla usual. Este hecho también se puede justificar partiendo de un tiempo entero anterior a $s$ y usando Mecke en cada caja finita de inserciones, de modo que las versiones casi seguras de la construcción siguen siendo válidas para casi toda inserción. Las diferencias de alturas eliminan cualquier constante de anclaje.

Para $0<s<t$ la respuesta condicional a la marca en $i$ es $r_{n-i}(t-s,\eta)$ con el perfil anterior trasladado a $i$. Para $s<0$ es la diferencia de las respuestas a horizontes $t-s$ y $-s$ y desplazamientos $n-i$ y $-i$. Usando estacionariedad y la isometría se obtiene (Est). No se usó independencia espacial de los gradientes. Por (Masa) y el mismo argumento de truncación espacial que en (Log), la primera integral es al menos $(v(\rho)^2-o(1))\log t$. El segundo momento de los gradientes, a diferencia del primer momento, queda como hipótesis para (Est).

## 13. Qué queda por probar

La ruta de las excursiones ofrece un problema espectral concreto. En la semilla interesaría controlar, con $n=\lfloor ct\rfloor$,

$$
e^{-s t^{-1/3}t g(c)}
F_{s t^{-1/3}}(t,n),\qquad s>0 .
$$

El ancho completo en (Trans) da exactamente la transformada. La cota (Punt) permite separar el problema macroscópico de la multiplicidad residual de caminos a escala de fluctuaciones. Para llegar a una ley límite habría que controlar esta última multiplicidad con mucha más precisión o analizar el núcleo completo. También habría que justificar la normalización y la identificación de la transformada límite.

Por el lado estacionario, las prioridades serían descartar los intervalos afines mediante (TV), estimar la frecuencia de contactos en (Curv) y controlar la respuesta cuadrática de (R) o (Est). La primera cuestión concierne a la regularidad de la forma, la última a la varianza. Ninguna implica por sí sola una ley de un punto ni convergencia al directed landscape. Para la semilla, incluso la pregunta de un punto debe plantearse en el interior $0<c<1$, por la frontera de accesibilidad de la sección 1.

## Referencias y relación con la nota

- **[GRSZ]** P. Groisman, A. F. Ramírez, S. Saglietti y S. Zaninovich. *GUE Fluctuations Near the Axis in One-Sided Ballistic Deposition*. arXiv:2504.15837v2. Modelo, caminos y comparación cerca del eje.

- **[DNV]** D. Dauvergne, M. Nica y B. Virág. *Uniform convergence to the Airy line ensemble*. arXiv:1907.10160, corolario 6.5. Forma de Poisson LPP en líneas.

- **[Th]** T. Thiery. *Stationary measures for two dual families of finite and zero temperature models of directed polymers on the square lattice*. arXiv:1604.07995. Pesos discretos del modelo de Bernoulli y geométricas.

- **[TL]** T. Thiery y P. Le Doussal. *On integrable directed polymer models on the square lattice*. arXiv:1506.05006. Antecedente del método de comprobar las ecuaciones de contacto de Bethe para momentos. Aquí se calculan para el generador de Poisson de OSBD.

- **[LP]** G. Last y M. D. Penrose. *Martingale representation for Poisson processes with applications to minimal variance hedging*. arXiv:1001.3972, teorema 1.1. Representación utilizada en (R) y (Est).
