# OSBD a densidad fija · X. Una unidad de discrepancia

Qué ve una partícula de segunda clase desde el sitio donde se encuentra. Cómo se obtiene su entorno al derivar el equilibrio y cuál es el límite de su trayectoria.

## Resultados del décimo tomo

Acoplamos en la recta los equilibrios de pendientes $\rho$ y $\rho+\delta$. Miramos los dos perfiles desde una unidad típica de la diferencia de gradientes. Incluso a la escala de un sitio esta observación admite límite a cada pendiente cuando $\delta$ tiende a cero. En un bloque de radio $n$ la distancia en variación total está acotada por
$$
                     C\,(\delta\sqrt n)^\gamma
$$
con algún $\gamma>0$. La derivada respecto de la pendiente de la ley de los gradientes en un intervalo de longitud $n$ existe en variación total y tiene norma comparable a $\sqrt n$.

Usamos la unidad para construir un entorno estacionario con una sola partícula de segunda clase. A separación nula la velocidad media es $c=v'(\rho)$ y su posición $X$ tiene el límite funcional
$$
                 \frac{X(Tt)-cTt}{\tau T^{2/3}}
                                \Longrightarrow \mathcal I_0(t).
$$
La interfaz límite tiene incrementos estacionarios y ley no gaussiana. Aparece al competir en el paisaje dirigido dos semirrectas independientes con datos dados por la suma de un browniano y un proceso de Bessel de dimensión tres. También describimos el cambio en esa ley si $\delta$ es del orden de $T^{-1/3}$, centrando ahora a velocidad $v'(\rho+\delta/2)$. Además calculamos el término constante de la divergencia logarítmica del momento de orden medio de una brecha.

## Modelo y dependencias

**Equilibrio.** En la recta entera suena un reloj de tasa uno independiente por fila $i$, que actualiza $h_i\gets 1+\max(h_i,h_{i-1})$. Escribimos $\eta_i=h_{i-1}-h_i$. Tomamos (CU) o el [tomo III](manuscrito_forma.md#capitulo-103), con pendientes en un compacto interior y constantes localmente uniformes. El acoplamiento por los mismos relojes en el pasado da dos configuraciones de gradientes $\eta^+\ge\eta^-$, con $+$ para la pendiente mayor.

**Unidad.** Si $I=(\rho_-,\rho_+]$ tiene longitud $\delta$, la observación por unidad $\Pi_I$ sesga la pareja ordinaria por $\omega_0/\delta$, donde $\omega_i=\eta_i^+-\eta_i^-$. Se elige después un número uniforme de uno a $\omega_0$. Su límite en bloques finitos al contraer el intervalo a $\rho$ se escribe $\Pi_\rho$. Se distingue de la ley de Palm por sitio y de la ley de Palm por marca temporal. Las medidas $\nu_I,\nu_\rho$ sin la ponderación por la masa de cero sólo se usan sobre parejas distintas.

**Escalas.** A pendiente central $r_0$ ponemos $\sigma^3=\chi^2 v''/2$, $\tau=2\sigma^2/\chi$, $N=\tau T^{2/3}$, $s=\sigma T^{1/3}$ y $l=\delta N/(2s)$. El [resultado a radio fijo](manuscrito_unidades.md#capitulo-197) precede a la comparación creciente del capítulo 220, que usa (ListaFuerte), (PalmBrowniano) y (UnidadTV). El control en tamaño de la derivada en el capítulo 214 utiliza la [cota para masa pequeña](manuscrito_saltos.md#capitulo-183). Se indican las demostraciones directas que se aplican sólo al continuo. Véanse los [dictámenes y correcciones](microscopico/revision.md).

## Ruta de la prueba

**1. Muestreo de la unidad.** Los capítulos 205–207 describen el peso del pasado al elegir una unidad en una celda. Se desciende con ella por celdas anidadas y se acota la frecuencia de niveles en los que la entrada no admite un empalme.

**2. Pérdida de memoria.** Los capítulos 208–213 identifican las dos mitades de cada observación mediante dos caminos de control. Se conserva cada ley condicional bajo el sesgo y se puede reiniciar tras un fallo. El acoplamiento concluye con la igualdad de los gradientes y del número de unidad en las dos versiones.

**3. Respuesta del equilibrio.** Los capítulos 214–217 derivan la ley en un bloque y construyen la medida de los saltos en la pendiente. Se calcula la intensidad infinitesimal del primer desacuerdo en cada corte y se separan en la transformada de Mellin de los retornos las contribuciones de las longitudes pequeñas y grandes.

**4. Trayectoria.** Los capítulos 218–222 conservan una sola unidad, estiman su desplazamiento y prueban el límite de la entrada y la trayectoria. Se controlan los empates de los dos problemas de optimización que dan la posición.

**5. Propiedades de la interfaz.** Los capítulos 223–228 transportan la ley por unidad en el paisaje, identifican la ley tangente y la dependencia analítica de la trayectoria en los parámetros. Se dan cotas de la densidad de posición y se estudia el precio común de los dos lados de la interfaz.

## Índice de la demostración

### I. Una observación marcada

- [205 · Una unidad elegida por su celda final](#capitulo-205)
- [206 · Actividad y acotación a lo largo de una lista sesgada](#capitulo-206)
- [207 · Cuántas hijas pueden estar activas](#capitulo-207)

### II. El acoplamiento de los perfiles

- [208 · Precios para entradas con crecimiento lineal](#capitulo-208)
- [209 · Dos semillas que producen un aumento pequeño y genuino](#capitulo-209)
- [210 · Hacer coincidir dos pares de perfiles en una ventana con masa](#capitulo-210)
- [211 · Conservar las igualdades durante la continuación](#capitulo-211)
- [212 · Un intento bajo las dos leyes ponderadas](#capitulo-212)
- [213 · Ley límite alrededor de una unidad a escala de un sitio](#capitulo-213)

### III. Medida de salto y retornos

- [214 · Derivar la ley de equilibrio en un bloque de gradientes](#capitulo-214)
- [215 · Una medida invariante para los pares que difieren en un salto](#capitulo-215)
- [216 · La intensidad de un salto en dos cortes](#capitulo-216)
- [217 · El término constante de la raíz y la transición de momentos](#capitulo-217)

### IV. Una partícula de segunda clase

- [218 · La dinámica de una sola unidad y la respuesta a la pendiente](#capitulo-218)
- [219 · Colas del entorno y de la posición de una unidad](#capitulo-219)
- [220 · La entrada a escala característica, incluso a pendiente única](#capitulo-220)
- [221 · Los dos máximos de la interfaz de competencia](#capitulo-221)
- [222 · Límite de la trayectoria de la segunda clase](#capitulo-222)

### V. La interfaz del paisaje

- [223 · Transporte de niveles en el paisaje dirigido](#capitulo-223)
- [224 · La ley de la interfaz y la tangente de una geodésica](#capitulo-224)
- [225 · Recortar la interfaz para todo el intervalo desde cero](#capitulo-225)
- [226 · Dependencia analítica de toda la ley de la interfaz](#capitulo-226)
- [227 · Simetría de la separación y densidad de la posición](#capitulo-227)
- [228 · El precio transportado por la interfaz](#capitulo-228)

---

<a id="capitulo-205"></a>

## 205 · Una unidad elegida por su celda final

[Nota original](microscopico/muestreo.md) · [Índice](#índice-de-la-demostración)

**14 de diciembre de 2026.** Se investiga la ley a escala de un sitio. Los resultados macroscópicos de [unidad](manuscrito_unidades.md#capitulo-197) no bastan por sí mismos para este problema. En esta parte trabajamos directamente con las configuraciones enteras, usando (CU) localmente en las pendientes, (Corto), las comparaciones de óptimos y la convergencia al paisaje a razones de escalas fijas.

### 1. Las leyes

Sea $I=(\rho_-,\rho_+]$ un intervalo determinista de pendientes de longitud $\delta>0$ en un compacto interior. A tiempo ordinario cero usamos sus dos equilibrios simultáneos en la recta con el mismo pasado de relojes. Los signos de altura y gradiente indican las pendientes. Ponemos
$$
     \omega_i=\eta_i^+-\eta_i^-\ge0,\qquad
     d\mathbb P_I^{\rm u}=\frac{\omega_0}{\delta}\,d\mathbb P.
$$
En la ley sesgada sorteamos además $k$ uniformemente en $\{1,\ldots,\omega_0\}$, la numeración de izquierda a derecha en el sitio. Sea $\Pi_I^n$ la ley de
$$
                  ((\eta_i^+,\eta_i^-)_{|i|\le n},k)
$$
bajo este muestreo. Buscamos comparar $\Pi_{I_1}^n,\Pi_{I_2}^n$ para dos intervalos cualesquiera dentro de un tramo de longitud $\varepsilon$ con $\varepsilon\sqrt n$ pequeño. La estimación deberá ser independiente de las razones $\delta_i/\varepsilon$, incluso cuando éstas bajen a cero.

Tomamos una pendiente común $r_0$ del tramo, $c=v'(r_0)$, $v=v(r_0)$. Cada perfil se centra con $r_0$, y para el premio de un camino se suma $r_0\Delta i-v\Delta t$. Los anclajes de las dos alturas pueden renovarse por separado en cada corte antes de consultar el futuro. Toda conexión ausente vale $-\infty$ en la maximización.

Una celda terminal $C=(a,a+R]$ contiene $R$ sitios enteros a tiempo cero. Sea
$$
  Z_C=\sum_{i\in C}\omega_i,\qquad T_C=R^{3/2},\qquad
  o_C=a+R/2,\qquad x_C(i,t)=\frac{i-o_C-ct}{R}.
$$
Usamos la ley de todos los relojes sesgada por $Z_C/(\delta R)$, y dado el resultado sorteamos una de las $Z_C$ unidades uniformemente. Denotamos por $j$ su sitio y por $k$ su número en ese sitio. Tras trasladar por $-j$ tenemos exactamente la ley anterior para la observación, por traslación y cancelación del denominador $Z_C$. Esto vale aunque el radio del test exceda el de la celda.

### 2. Datos revelados y transiciones

Dividimos una celda inicial en $b$ hijas iguales por paso hasta un nivel prefijado de malla, con longitudes enteras. Siempre guardamos la celda que contiene a la unidad sorteada. A cada nivel la información es la celda $C$ y el pasado completo hasta $-T_C$. Incluye toda la información de niveles anteriores. Sea
$$
      p_C=\mathbb E[Z_C\mid\mathcal F_{-T_C}]
$$
en la ley ordinaria. Dada esa información en la lista sesgada, los relojes restantes tienen densidad $Z_C/p_C$ respecto del Poisson fresco, y se sigue eligiendo la unidad de manera uniforme en la celda. Casi seguramente $0<p_C<\infty$ en la lista. En efecto, respecto de la ley ordinaria del pasado y la cuenta de celdas del nivel, la densidad es $p_C/(\delta R_{\rm inicial})$.

En particular la transición a una descendiente $C'$ en cualquier profundidad fija y al nuevo pasado tiene densidad
$$
                       p_{C'}/p_C
 \tag{TransicionUnidad}
$$
respecto de la cuenta de descendientes y el Poisson entre los dos cortes. La torre y la aditividad de $Z$ prueban la normalización. Al completar hasta tiempo cero, la versión sobre relojes y elección de sitio $j$ y número $k$ en la celda actual tiene densidad $\mathbf1_{\{1\le k\le\omega_j\}}/p_C$ respecto de Poisson y conteo. Se usan estos núcleos sólo donde están definidos, pudiendo completarlos en conjuntos nulos. Todos los espacios de historias son estándar de Borel.

### 3. Escalas y requisitos

Fijamos $b=2^{2J}$ con $J$ suficientemente grande, según el compacto. Usaremos $m$ grande, $n\ge1$ y
$$
       R_j=n b^{50m-j},\qquad T_j=R_j^{3/2}
       \quad(0\le j\le m),\qquad \varepsilon\sqrt{R_0}\le1.
$$
La celda inicial tiene largo $R_0$. A cada celda en la lista le asociamos a tiempo $-T_C$ las entradas $f^+,f^-$, sus alturas centradas por $r_0$, ancladas en la fila de coordenada $x_C$ más próxima a cero y divididas por $\sqrt R$. Se consideran sobre las coordenadas de la malla, con $R=|C|$. La diferencia $f^--f^+$ es no decreciente.

Tomamos los parámetros
$$
      \alpha=1/1000,\qquad D=b^\alpha,\qquad L=b^{\alpha/4}.
$$
Distinguimos tres requisitos que se leen al conocer el dato de la celda.

* **Acotación.** $|f^\pm(x)|\le L(1+|x|)$ en toda la malla.
* **Actividad.** $\operatorname{osc}_{[-D,D]}(f^--f^+)>0$.
* **Masa suficiente.** La oscilación anterior es $\ge d_0$ para $d_0>0$ fijo que se elige después de $b$.

Una celda será admisible si cumple acotación y masa suficiente. No exigimos conocer el sitio contado dentro de ella. El control de la frecuencia de los tres requisitos se hará en la ley de la celda elegida por masa. Las estimaciones de una losa entre cortes se probarán primero en la ley ordinaria.

<a id="capitulo-206"></a>

## 206 · Actividad y acotación a lo largo de una lista sesgada

[Nota original](microscopico/frecuencia.md) · [Índice](#índice-de-la-demostración)

### 1. Concentrar el costo en la última celda

Usamos [muestreo](#capitulo-205) y fijamos $\eta=1/100$. Salvo probabilidad $\le C b^{-\beta m}$ en la ley sesgada, con $\beta>0$ fijo, se cumplen acotación y actividad en todos los niveles $0,\ldots,m$ excepto a lo sumo $\eta m$ para **cada** requisito.
$$
       \mathbb P_{\rm sesgo}
        \{\#\text{fallos de acotación}>\eta m\
              \text{o }\#\text{fallos de actividad}>\eta m\}
                    \le C b^{-\beta m}.
 \tag{FrecuenciaInicial}
$$
La estimación vale para $b=2^{2J}$ suficientemente grande y $m$ suficientemente grande según $b$. Las constantes son uniformes en las celdas y pendientes como allí.

Fijamos una celda determinista de último nivel $C_m$ y sus ancestros, con el mismo símbolo $C_j$ para los de nivel $j$. El promedio de las leyes sesgadas por $Z_{C_m}/(\delta R_m)$ entre todas las celdas de ese nivel es la ley buscada con su lista. Es suficiente probar cotas uniformes para la lista prefijada bajo ese sesgo. Escribimos $\mathbb Q_m$ para esta ley. Pongamos $T_{-h}=b^{3h/2}T_0$, $h\ge0$. Para cualquier prueba $E$ de los relojes en $[-T_{-h},0]$, usando (MasaCorta), Cauchy–Schwarz y (Raro) de [bloque §1](manuscrito_paisaje.md#capitulo-35),
$$
 \begin{aligned}
 \mathbb Q_m(E)
   &\le C\left(\frac{\mathbb P(E,\ Z_{C_m}>0)}
                                {\delta\sqrt{R_m}}\right)^{1/2}\\
   &\le C b^{m/4+3h/8}\mathbb P(E)^{1/4}.
 \end{aligned}
 \tag{CobrarCelda}
$$
En efecto la masa dividida por $\sqrt{R_m}$ tiene segundo momento $\le C\delta\sqrt{R_m}$. Además
$R_m+T_{-h}^{2/3}+\delta T_{-h}\le C R_0 b^{3h/2}$.
La última cota usa $\delta\sqrt{R_0}\le1$.

### 2. Acotación de entradas

Como $|\rho_\pm-r_0|\sqrt{R_j}\le1$, las derivas de las dos pendientes cuestan a lo sumo $1+|x|$ en sus unidades. Para que falle la acotación en la celda determinista de nivel $j$, en alguno de los dos perfiles centrado por su propia pendiente es necesaria una oscilación de al menos $c_1 L 2^i\sqrt{R_j}$ en un intervalo determinista de longitud comparable a $2^i R_j$, algún $i\ge0$. Se usan coronas espaciales sucesivas alrededor de la fila de anclaje, con el centro en la primera ventana. Por [celdas §3, oscilación](manuscrito_equilibrio.md#capitulo-7) esto se cubre, salvo un nulo, por pruebas en las últimas
$$
                  C 2^k L 2^{2i} T_j
$$
unidades de tiempo anteriores al corte $-T_j$, de probabilidad $\le C_p (2^k L 2^{i/2})^{-p}$ para $k\ge0$ y cada $p>0$. En particular el fallo se cubre por eventos $E_{j,h}$, $h\ge1$, de relojes en $[-T_{j-h},-T_j]$ y con
$$
                  \mathbb P(E_{j,h})\le b^{-P h}
 \tag{TramosPrevios}
$$
para $P$ grande prefijado y $b$ suficientemente grande. En efecto se agrupan las pruebas por el mínimo entero $h\ge1$ con $1+C2^k L2^{2i}\le b^{3h/2}$. Para $h=1$ se usa $L=b^{\alpha/4}$ y para $h\ge2$ se usa además $2^k L 2^{i/2}\ge c b^{3(h-1)/8}$, dejando la mitad del exponente para la suma geométrica. El exponente $p$ se escoge después de $P$.

Los eventos con $h>m$ cuestan en total a lo sumo $C b^{-m}$ bajo $\mathbb Q_m$, por (CobrarCelda) y suma en $j,h$. Si hay más de $\eta m$ fallos con $h\le m$, elegimos para cada uno un intervalo de índices $[j-h,j]$ que lo certifica. Su unión tiene longitud al menos $\eta m$, pues contiene los intervalos unitarios que terminan en esos $j$. Se extraen intervalos de interiores disjuntos con suma de longitudes $\ge\eta m/3$, eligiendo uno de longitud máxima cada vez y descartando los que intersectan su interior en longitud positiva. Los descartados están en su triple concéntrico. Los eventos extraídos son independientes en Poisson. Hay $\le C_0^m$ familias disjuntas posibles en $[-m,m]$ con puntas enteras, codificando en cada entero los inicios y fines. La unión tiene probabilidad ordinaria $\le C_0^m b^{-P\eta m/3}$. Aplicamos (CobrarCelda) con $h=m$ y $P$ grande según $\eta$. Esto demuestra la parte de acotación con costo $\le C b^{-m}$.

### 3. Dos caminos hacia la última celda

Tomamos los elegidos inferiores a las dos puntas $u,u+R_m$ de $C_m=(u,u+R_m]$ a tiempo cero, usando la pendiente mayor en la izquierda y la menor en la derecha. En la ley sesgada $Z_{C_m}>0$ casi seguramente. Por (Rastro), en cada corte anterior la diferencia de alturas aumenta estrictamente entre las posiciones de esos dos caminos. Usamos
$$
                   \lambda=2^{-J},\qquad r=\lambda^m=b^{-m/2},
                    \qquad T_0\ge r^{-100}.
$$
Para todo $a>0$ fijo suficientemente pequeño, con fallo $\le C b^{-m}$ en $\mathbb Q_m$ se pueden exigir ambas posiciones en $-T_0$ a distancia $\le \tfrac14 r^{-a}R_0$ de la característica común por $o_{C_m}$. En efecto (Fuera) de [bloque §1](manuscrito_paisaje.md#capitulo-35) con $t=T_0$ y parámetro $\tfrac18 r^{-a}$ da un costo ordinario junto con la masa positiva de a lo sumo
$$
                 C_p r^{a p}\delta\sqrt{r^{-a} R_0}.
$$
Los desplazamientos por los cambios de pendiente y los extremos cuestan $O(R_0)$ por (CU). La primera línea de (CobrarCelda) vale para eventos cualesquiera y concluye al aumentar $p$. Esta localización implica también actividad en la ventana ampliada de radio $r^{-a}R_0$ en torno a la característica por $o_{C_0}$ a tiempo $-T_0$.

Con la restricción anterior sobre las puntas, usamos una estimación de **sólo los relojes en $[-T_0,0]$**. En al menos $(1-\eta)m$ de los $m$ anillos entre $-T_j$ y $-T_{j+1}$, en sus dos cortes, todo óptimo entre esas puntas admisibles tiene posición en
$$
     |i-o_{C_m}-ct|\le \tfrac12 D R_k,\qquad t=-T_k,\quad k=j,j+1,
$$
con $i$ la fila del camino en el corte. El fallo ordinario cuesta $\le C_p r^p$ para $p$ grande prefijado. Para precisarlo, se aplica la prueba unilateral de [tres antepasados §3](manuscrito_unidades.md#capitulo-190), con los dos bordes de índices $0,3Jm$, centro $o_{C_m}$ en tiempo cero y $\zeta=\alpha$ para la selección de radios. La diferencia de la punta terminal respecto del centro es $\le R_m$, de modo que (ModuloPreliminar) de [radios](manuscrito_saltos.md#capitulo-179) da $O(r^{-a})$ para las posiciones divididas por sus respectivos anchos en los dos bordes y en todo el rango, aun sin punta única. Para absorber los factores $\tau$ y constantes de radio en la hipótesis de (ModuloPreliminar) se puede usar allí un margen $2a$.

La comparación con la cuerda y la selección de índices dan radios $\le C\lambda^{-\zeta}$ en los cortes seleccionados, en unidades de $R_j$, pues $\tau$ es acotada y se usa [centro §2](manuscrito_saltos.md#capitulo-180) con $l_0=0$. Se elige $a$ suficientemente chico según $\eta$, los parámetros de la contracción y $p$, después $J$ grande. Se tiene $C\lambda^{-\zeta}\le D/2$ ya que $D=\lambda^{-2\alpha}$. Los éxitos de (ModuloPreliminar) y (SustraerForma) y la selección son simultáneos sobre las puntas permitidas, de modo que se puede aplicar (CobrarCelda) con $h=0$, tomando por ejemplo $p=20$. El costo es $\le C b^{-m}$.

En cada corte seleccionado la diferencia $|o_{C_j}-o_{C_m}|$ es $\le R_j$ y por tanto los caminos certifican actividad en $C_j$. Los extremos de los anillos buenos cubren al menos $(1-\eta)m+1$ cortes para $m$ grande. Esto concluye (FrecuenciaInicial) y deja probada también la actividad en la ventana ampliada del primer corte con el costo del primer párrafo de esta sección.

<a id="capitulo-207"></a>

## 207 · Cuántas hijas pueden estar activas

[Nota original](microscopico/hijas.md) · [Índice](#índice-de-la-demostración)

### 1. Dos estimaciones ordinarias

En la notación de [muestreo](#capitulo-205), partimos de una celda $C$ de largo $R$ con sus entradas $f^+,f^-$ fijadas al tiempo $-T_C$, $T_C=R^{3/2}$. Suponemos que satisfacen acotación. El tramo hasta $-T_C b^{-3/2}$ se consulta en Poisson **ordinario**. Sea $N_C$ el número de las $b$ hijas que a ese nuevo corte satisfacen actividad en sus respectivas ventanas de radio $D R/b$. Para $b$ suficientemente grande, luego $d_0>0$ suficientemente chico y $R$ suficientemente grande según ambos, se tienen
$$
 \begin{aligned}
       \mathbb E N_C&\le b^{0.51},\\
       \mathbb E N_C&\le b^{0.01}
         \quad\text{si }\operatorname{osc}_{[-D,D]}(f^--f^+)<d_0.
 \end{aligned}
 \tag{Hijas}
$$
Las constantes de los cálculos antes de fijar $b$ no dependen de $b$ salvo indicación contraria. Los datos se pueden tomar en todo el conjunto de pares de perfiles enteros antes del centrado, con diferencia ordenada. En cada destino hay sólo finitas filas con acceso en duración finita casi seguramente por el cono de Poisson. El orden de las diferencias se conserva al evolucionar.

Todas las ventanas de las hijas entran en radio dos en las unidades de la madre. Con fallo $\le C e^{-dD^{3/2}}$ los orígenes de todos los elegidos de las dos entradas hacia ese radio están en $[-D,D]$ en sus propias coordenadas transversales de la madre. En efecto (TechoRecta) de [techos](manuscrito_aire.md#capitulo-118) con parámetro $\sqrt D$, en unidades de $R,\sqrt R$ y duración relativa $1-b^{-3/2}$, da para el premio centrado desde $x$ un techo $C D-k\sqrt D\,|x|$. El premio desde la fila de anclaje es $\ge-C D$ por (PisoCaja). La cota del dato $L(1+|x|)$ con $L=D^{1/4}$ deja todos los $|x|>D$ por debajo de ese competidor a $b$ grande. Las traslaciones de redondeo de una fila se absorben al aumentar $R$. Así al restringir las entradas al radio $D$ conservamos los elegidos con el costo indicado.

### 2. La cota general

En el primer corte tomamos una pareja de equilibrios ordinarios simultáneos de pendientes $r_0\pm H/\sqrt R$ con $H=C_1 D$, independiente de las entradas y de los relojes posteriores, y la evolucionamos con esos mismos relojes. Por (CU), el origen del elegido de pendiente mayor hacia el extremo derecho del radio dos está estrictamente a la izquierda de la ventana de entrada de radio $D$, y el de pendiente menor hacia el extremo izquierdo está estrictamente a la derecha, salvo costo $C e^{-d H^3}$. Es (TuboLosa) como en [ventana §2](manuscrito_unidades.md#capitulo-193), fijando $C_1$ grande. Por orden de cada árbol se tiene lo mismo hacia todos los destinos en radio dos. El cruce en las dos consultas opuestas da como en [relativa §3](manuscrito_unidades.md#capitulo-194) que todo incremento de la diferencia de las dos salidas verdaderas está dominado por el de la pareja auxiliar, en el éxito de ambos recortes.

La actividad en cada hija requiere entonces masa positiva de la pareja auxiliar en su ventana. Por (Corto) de [bloque](manuscrito_paisaje.md#capitulo-35) y estacionariedad esto cuesta $\le C D\sqrt{D/b}$ por hija. Sumando y pagando $b$ veces el fallo de los recortes se obtiene
$$
              \mathbb E N_C\le C D^{3/2}\sqrt b+C b e^{-dD^{3/2}}
                                      \le b^{0.51}.
$$

### 3. Entradas casi idénticas

Restringimos las dos entradas al radio $D$. En la segunda situación de (Hijas) cualquier ganador de $f^+$ es candidato para $f^-$ al mismo destino con pérdida $\le d_0\sqrt R$ en unidades físicas. En un extremo prefijado de una ventana hija, la probabilidad de que los dos inferiores con acceso tengan posiciones distintas a mitad de la losa ensayada es $\le b^{-2}$ para $d_0$ suficientemente pequeño y $R$ suficientemente grande según $b$. En efecto tal diferencia fuerza disjunción de los dos caminos en toda la primera mitad, por el sufijo inferior común después de un encuentro. Se aplica [bloque §2, primer apartado](manuscrito_paisaje.md#capitulo-35), con el radio $D$ ya fijo y entradas normalizadas por separado. El tiempo de la losa es comparable a $R^{3/2}$.

Para todos los extremos de las $b$ ventanas esto cuesta $\le2/b$. La pérdida en el conteo es a lo sumo dos en esperanza. Fuera de ese fallo y del de localización, la actividad en una ventana exige posiciones diferentes para el único árbol de $f^-$ a mitad de la losa hacia los extremos de esa ventana. Si las dos posiciones fueran iguales, las cuatro lo serían y los incrementos de ambas entradas evolucionadas serían idénticos por composición. Los cambios de grupo del único árbol entre destinos sucesivos de la lista tienen esperanza $\le C D$ por (RamasD) de [bloque §2](manuscrito_paisaje.md#capitulo-35), usando un número acotado de subintervalos para los destinos. Las ventanas de las hijas tienen multiplicidad de solapamiento $\le C D$, luego cada cambio puede cargarse a lo sumo $C D$ veces. Así
$$
              \mathbb E N_C\le C D^2+2+C b e^{-dD^{3/2}}
                                      \le b^{0.01}.
$$
En ambas cotas la unión en los extremos es sobre una lista finita según $b$. No se elige $b$ después del umbral de la casi optimalidad.

### 4. Contar las listas con muchos niveles de masa chica

Afirmamos que en el muestreo por unidad desde la celda inicial,
$$
 \mathbb P_{\rm sesgo}
     \{\#\{0\le j<m:\ C_j\text{ no admisible}\}>m/5\}
                               \le C b^{-\beta m}
 \tag{Admisibles}
$$
para algún $\beta>0$. Por [FrecuenciaInicial](#capitulo-206) podemos restringir la cuenta a las listas en que hay a lo sumo $m/100$ faltas de acotación y a lo sumo $m/100$ de actividad. Exigimos además actividad inicial en la ventana ampliada de radio $r^{-a}R_0$, $r=b^{-m/2}$ como en aquella prueba, con $a<1/100$ suficientemente pequeño. Esta última condición $\mathcal U$ sólo usa el pasado en el corte inicial y por (Corto) su probabilidad ordinaria es $\le C\delta\sqrt{R_0}\, b^{a m/4}$.

En una lista restante del evento, en al menos $0.18m$ pasos el dato actual es acotado con oscilación de diferencia $<d_0$ y la hija siguiente es activa. Estos pasos tienen costo de conteo $b^{0.01}$ por (Hijas). A lo sumo $0.02m$ pasos carecen de acotación actual o de actividad en la hija y cuestan $b$ cada uno. Los demás cuestan $b^{0.51}$. Para una clasificación prefijada de los $m$ pasos se multiplican las cotas en la ley ordinaria condicionada por el pasado de la celda inicial. En efecto, para cada prefijo aceptado, en su próximo tramo sólo requerimos la condición actual ya legible y, salvo paso sin control, la actividad en el corte de la hija. La torre para la suma de indicadores de los prefijos permite usar (Hijas). No hace falta independencia entre celdas contemporáneas. Uniendo las $\le3^m$ clasificaciones, el número esperado de listas del evento restringido dado el pasado inicial se acota por
$$
 \mathbf1_{\mathcal U}\,3^m b^{(0.51-0.50\cdot0.18+0.49\cdot0.02)m}
                   \le\mathbf1_{\mathcal U}\,b^{0.44m}.
$$
Se aumenta $b$ antes de fijar $d_0$ y los umbrales de tamaño.

En la ley sesgada la masa terminal $Z_{C_m}$ de la última celda excede $b^{m/100}\sqrt{R_m}$ con probabilidad $\le C_p b^{-p m}$ para cada $p>0$, por (MasaCorta) aplicada en cada celda fija y el promedio de sesgos del [capítulo anterior](#capitulo-206). En el resto cobramos ese tope por lista. Al volver al sesgo por masa terminal dividimos la esperanza de la suma por $\delta R_0$. Resulta el costo
$$
 \frac{C b^{(0.44+0.01)m}\sqrt{R_m}\,
                       \delta\sqrt{R_0}\, b^{a m/4}}{\delta R_0}
                   \le C b^{-0.04m}.
$$
Con los fallos ya separados se obtiene (Admisibles). El factor de la probabilidad de $\mathcal U$ es necesario para que esta cuenta no dependa del inverso de la separación de pendientes.

<a id="capitulo-208"></a>

## 208 · Precios para entradas con crecimiento lineal

[Nota original](microscopico/entradas.md) · [Índice](#índice-de-la-demostración)

### 1. Una cota que permite cualquier coeficiente fijo

Usamos las unidades de la celda de [muestreo](#capitulo-205). La duración de referencia es $S=R^{3/2}$, la unidad espacial $R$, la de alturas $B=\sqrt R$. En las coordenadas $x=x_C(i,t)$ de la celda tomamos una losa de relojes frescos de duración $\lambda S$, $0<\lambda\le1$. El premio máximo centrado dividido por $B$ se escribe $P(x,y)$, con la coordenada final $y$ relativa a su tiempo. Para todo $A>0$ fijo, en $R$ suficientemente grande según $A$, hay una variable $V\ge1$ de esos relojes con momentos de todo orden fijo uniformemente acotados tal que
$$
          P(x,y)\le V(1+|y|)^{1/20}-A|x-y|
                                        \quad\text{para todo }x,y.
 \tag{LinealFresca}
$$
En efecto, en una losa de duración $S$ que la incluye usamos (Trayecto) de [coronas §1](manuscrito_equilibrio.md#capitulo-11) a pendientes $r_0\pm A/\sqrt R$, tirando el descuento de oscilación. Los dos marcos móviles están a distancia $O_A(1)$ en estas unidades, por (CU). Al volver al precio $r_0$ el término de tangente, según el signo, vale
$$
    \frac{\lambda S\,[v(r_0+\gamma)-v(r_0)-c\gamma]}{\sqrt R}
                         -\gamma\sqrt R(y-x),\qquad
                      \gamma=\pm A/\sqrt R .
$$
Se toma el mínimo y se absorbe el primer costo en $V$. Para que la variable sólo use la losa solicitada, se puede tomar la mínima constante suficiente, con piso uno. Las cotas de (Trayecto) y (Enlace) a pendiente $r_0$ se pueden tratar del mismo modo para una duración fijada.


Sea $f$ una entrada determinista con $|f(x)|\le C_0(1+|x|)$ y $F(y)=\max_x(f(x)+P(x,y))$. Entonces
$$
          |F(y)|\le C_{C_0} V(1+|y|),\qquad
          |x-y|\le C_{C_0} V(1+|y|)\quad\text{en cada ganador}.
 \tag{Crecer}
$$
Aumentamos $V$ para incluir (Enlace). Tomando $A=C_0+1$ obtenemos el techo con descuento $-|x-y|$. Para el piso usamos el enlace con oscilación y pérdida $\le C V(1+|y|)^{1/20}$, que permite evaluar el dato inferior. Esto prueba las cotas. En particular, en una celda con la acotación de [muestreo](#capitulo-205),
$$
    \mathbb E[Z_C^2\mid\mathcal F_{-T_C}]\le C_L R,\qquad
                          p_C\le C_L\sqrt R,
 \tag{CostoMadre}
$$
por evaluación de ambas entradas en las puntas terminales, ya que las constantes de anclaje se cancelan. La primera desigualdad es para la continuación ordinaria.

Si $\lambda$ está en un compacto de $(0,1]$, la oscilación de $F$ en cada compacto a distancia $\le h$ es pequeña en probabilidad al bajar $h$ después de crecer $R$, uniformemente en $f$. En efecto por (Crecer) primero se localizan todos los ganadores en un compacto y allí basta el módulo de $P$ en la salida y acceso simultáneo por [módulo §1](manuscrito_aire.md#capitulo-122). El argumento sólo usa un máximo con el mismo conjunto de candidatos.


### 2. Conservar dos precios separados y alisar las entradas

Partimos de dos entradas admisibles $f^+,f^-$ de una misma celda. En una fracción inicial $a$ de su duración, $0<a<1/10$ suficientemente pequeña y fija, usamos la continuación ordinaria. Escribimos $g^\pm$ para las dos salidas. Tomamos dos posiciones
$$
                 z_1=-D-2,\qquad z_2=D+2
$$
y en cada corte el sitio de coordenada más próxima. Con probabilidad al menos $3/4$, en ambos perfiles se tiene
$$
 |g^\pm(x)|\le C(1+|x|),\qquad
 (g^--g^+)(z_2)-(g^--g^+)(z_1)\ge d_0 .
 \tag{DosPrecios}
$$
En efecto fijamos un tope para la variable de (Trayecto) y (Enlace) en unidades de $S$ con fallo $<1/10$. Para $y$ de módulo $\le D+3$ y en las dos entradas, el premio con entrada desde $x$ es a lo sumo
$$
         C_{D,L}+L |x-y|- k(2a)^{-1/3}|x-y| .
$$
El enlace da un piso $-C_{D,L}$ en el máximo, con constantes que incluyen aquel tope y son independientes de $a$ al tomar $S\ge1/a$. Se elige $a$ para que todos los ganadores hacia $z_i$ partan a distancia $<1$ de la posición $z_i$. La diferencia de salidas en cada $z_i$ está entre las diferencias de las dos entradas en los respectivos ganadores por evaluación cruzada. El orden de esa diferencia inicial y la masa suficiente dan la segunda conclusión. La primera se pide por (Crecer) con fallo adicional $<1/10$.

Para cualquier precisión fija $\epsilon>0$ podemos además exigir oscilación de ambos $g^\pm$ a lo sumo $\epsilon$ dentro del radio $u$ de cada $z_i$, con probabilidad conjunta con (DosPrecios) al menos $2/3$, para $u$ suficientemente chico y $R$ suficientemente grande. Es la última afirmación de §1 ahora con $a$ ya fijada.

<a id="capitulo-209"></a>

## 209 · Dos semillas que producen un aumento pequeño y genuino

[Nota original](microscopico/dos_puntas.md) · [Índice](#índice-de-la-demostración)

### 1. Una ventana con variación estricta

Mantenemos las unidades de [entradas](#capitulo-208), $z_1=-D-2,z_2=D+2$, y $d_0>0$ fijo. Para una losa fresca de duración relativa $\lambda\in[1/2,1]$ sea
$$
                  V(y)=P(z_2,y)-P(z_1,y).
$$
Se redondea siempre a un sitio más próximo, con la misma regla en todas las evaluaciones del corte. Hay constantes $0<w<1/16$, $d_1>0$, $p>0$ tales que con probabilidad al menos $p$, para $R$ suficientemente grande,
$$
      \operatorname{osc}_{|y|\le 2w} V<d_0/8,\qquad
                         V(w/4)-V(-w/4)>4d_1 .
 \tag{Aumento}
$$
Se incluye acceso simultáneo en el intervalo así como en las dos filas de los extremos redondeados de las pruebas.

Por (Paisaje) de [OSBD](manuscrito_paisaje.md#capitulo-31), a lo largo de cualquier sucesión en que $r_0,\lambda$ convergen, el límite de $P$ sobre compactos tiene ley
$$
        P_*(x,y)=\sigma\,\mathcal L(x/\tau,0;y/\tau,\lambda)
$$
con parámetros límite. Las dos secciones en $y$ son marginalmente Airy$_2$ reescaladas menos la parábola $\sigma (y-z_i)^2/(\lambda\tau^2)$. Por ello
$$
          \mathbb E[V_*(w/4)-V_*(-w/4)]
               =\frac{\sigma(z_2-z_1)}{\lambda\tau^2}\,w\ge c_* w
$$
uniformemente, con $V_*$ la diferencia correspondiente. Por (ModuloCaja) de [módulo](manuscrito_aire.md#capitulo-122) en el paisaje, la probabilidad de oscilación en $[-3w,3w]$ mayor o igual que $d_0/10$ es $\le C_j w^j$ para todo $j$ cuando $w$ baja. Basta tomar los dos parámetros de cola del orden de $w^{-1/4}$ en un compacto fijo.

Las evaluaciones en las dos puntas tienen segundos momentos acotados uniformemente por [caja de Airy](manuscrito_aire.md#capitulo-118). Elegimos $w$ suficientemente chico para que el descarte en esperanza sea menor que $c_* w/4$ por Cauchy–Schwarz. Tomando $4d_1<c_*w/4$, el aumento mayor que $4d_1$ en el éxito de la oscilación tiene probabilidad uniformemente positiva, pues en ese éxito el aumento es acotado. Por las desigualdades estrictas para las interpolaciones, dejando un margen en ambos umbrales y en la ventana, la misma conclusión con los umbrales de (Aumento) vale en OSBD por Portmanteau y acceso. El argumento de subsucesiones da la uniformidad.

### 2. Requisitos complementarios

Fijemos $A>0$. Se puede exigir al mismo tiempo, con probabilidad $\ge p/2$ reduciendo $p$ una vez si hace falta,

* (LinealFresca) de [entradas §1](#capitulo-208) con coeficiente $A$ y constante acotada por $C_A$, y $|P(z_i,y)|\le C_A$ para $|y|\le2w$.
* Para una precisión $\epsilon>0$ dada, un radio $u>0$ suficientemente chico y todo $R$ suficientemente grande, se tiene acceso y
$$
          |P(x,y)-P(z_i,y)|\le\epsilon
                     \quad (|x-z_i|\le u,\ |y|\le2w,\ i=1,2).
$$
* Para una precisión $\epsilon'>0$ dada y $0<\beta<w/10$ suficientemente chico, en $|y|,|y'|\le2w$ con $|y-y'|\le\beta$ se tiene $|P(z_i,y)-P(z_i,y')|\le\epsilon'$.

En efecto se pagan estos fallos en la ley ordinaria con el techo de §1 de [entradas](#capitulo-208), el ajuste sobre compactos y el módulo ya usados. $A$ puede elegirse después de $p$, la cota $C_A$ antes de las precisiones $\epsilon,\epsilon'$. Se pueden reducir $u,\beta$ después de las demás elecciones.

<a id="capitulo-210"></a>

## 210 · Hacer coincidir dos pares de perfiles en una ventana con masa

[Nota original](microscopico/empalmar.md) · [Índice](#índice-de-la-demostración)

### 1. Una transición ordinaria común

Sean dos celdas admisibles según [muestreo](#capitulo-205), con la misma longitud $R$ y pendiente de referencia $r_0$, y entradas dadas, que pueden ser distintas en los dos sistemas. Trasladamos para que coincidan los centros. La traslación es entera. Las coordenadas y los premios se expresan en las unidades $R,\sqrt R$ a duración $S=R^{3/2}$. Fijemos $0<q<1/10$. Hacemos evolucionar ambos sistemas con acoplamiento de dos losas **ordinarias** desde $-S$ hasta $-q S$, completando en otro paso la parte final. Sean $F^\pm_i$ las salidas centradas en el nuevo corte, $i=1,2$, con los anclajes iniciales propios. Escribimos $D_i=F_i^- -F_i^+$.

Para todo $R$ suficientemente grande hay un acoplamiento de esas dos losas con probabilidad al menos $p_0>0$ del siguiente éxito. Las constantes son uniformes en $q$, en las entradas admisibles y en el compacto de pendientes.
$$
 \begin{aligned}
 |F_i^\pm(y)|&\le C_*(1+|y|) \qquad\text{en la recta},\\
 F_1^\pm-F_2^\pm&\ \text{es constante en }[-w,w],\\
 D_i(w/4)-D_i(-w/4)&>3d_1,\\
 |F_i^\pm(y)-F_i^\pm(y')|&\le d_1/8
     \quad(|y|,|y'|\le w,\ |y-y'|\le\beta).
 \end{aligned}
 \tag{TramoComun}
$$
En las evaluaciones en un punto se usa la fila más próxima y en las condiciones de ventana se ensayan todas las filas incluidas. Se usan $w,d_1$ de [dos puntas](#capitulo-209) y un $\beta>0$ fijo pequeño. La segunda condición se pide por separado para cada signo. Es una igualdad de los gradientes **enteros**.

### 2. Distribución de las losas

Utilizamos en orden temporal las siguientes duraciones relativas, que suman $1-q$.
 
1. Una losa inicial de duración $a$ de [entradas §2](#capitulo-208), independiente en los dos sistemas. Llamamos $g_i^s$, $s=+,-$, a sus salidas.
2. Una losa breve de duración $\gamma$, independiente en cada sistema, donde pediremos dos premios ajustados a sus propios precios.
3. Un conector ordinario de duración $h$, común a los dos sistemas.
4. Una losa breve de duración $\gamma$, común a los dos sistemas, donde pediremos dos premios iguales.
5. Una losa ordinaria final común de duración $\lambda=1-q-a-h-2\gamma\in[1/2,1]$ con núcleo $P$.

Todos los grupos de la lista son independientes. Primero se describen las restricciones del evento de éxito. Los centros de las dos losas breves son $z_1=-D-2$ y $z_2=D+2$. Para un centro dado la evaluación en cada corte de un precio escrito con ese argumento usa la fila más próxima de ese corte.

Pedimos (DosPrecios) en ambas salidas iniciales y su oscilación a lo sumo $\epsilon$ en radio $u$ de cada $z_j$. Sea $C$ la constante de crecimiento de esas salidas. Fijamos $A=100(C+1)$. Para $P$ tomamos (Aumento) y las condiciones de [dos puntas §2](#capitulo-209) con este $A$, cotas $C_A$, precisión $\epsilon$ en el origen y $\epsilon'=d_1/32$ en el destino. Fijamos $\beta$ para esta última, reduciendo si hace falta. La precisión $\epsilon$ se elige
$$
            0<\epsilon<10^{-5}\min(1,d_0,d_1).
$$
El radio $u$ podrá reducirse. Con $V(y)=P(z_2,y)-P(z_1,y)$ ponemos
$$
  \Delta_i=\tfrac12\sum_{s\in\{+,-\}}
             (g_i^s(z_2)-g_i^s(z_1))+ V(0).
$$
Por los controles anteriores $|\Delta_i|\le C_3$ para una constante fija.

En la primera losa breve pedimos para el sistema $i$ los premios
$$
             H_{i1}=H,\qquad H_{i2}=H-\Delta_i
$$
y en la segunda, en ambos centros, el premio $H$. Aquí $H$ será grande según las constantes anteriores. Usamos en cada caso [premios locales §1](manuscrito_equilibrio.md#capitulo-15), (Premios), (Inactivo) con radio $u$, precisión $\epsilon$ y penalización $A$ para las trayectorias inactivas. Podemos redondear los objetivos de la primera losa a una malla finita de error $\le\epsilon$ para definir eventos medibles. En lo que sigue usamos $2\epsilon$ como tolerancia al evaluar los premios pedidos en esa primera losa.

En el conector, cuyo núcleo es $Q$, pedimos
$$
        Q(x,y)\le\epsilon(1+|x|)^{1/20}-A'|x-y|,
       \qquad
        |Q(x,y)|\le\epsilon
                   \quad(|x-z_j|,|y-z_j|\le u,\ j=1,2)
 \tag{Enlazar}
$$
con $A'\ge A$ grande. La segunda cota, incluido acceso, es una exigencia adicional. Ambas se pueden pedir con probabilidad al menos $1/2$. En efecto la primera se obtiene por (Trayecto) de [coronas §1](manuscrito_equilibrio.md#capitulo-11) en las unidades de referencia para $h$ suficientemente chico, con fallo $\le1/8$. En la segunda basta $u\le h^{2/3}$ y $h$ suficientemente chico. En las unidades del conector y trasladándose a cada centro el supremo en esas cajas es ajustado en valor absoluto por (TechoRecta), (PisoCaja) y el factor de altura al volver es $h^{1/3}$. Se obtiene fallo $\le1/4$ al elegir $h$ chico y luego $R$ suficientemente grande.

### 3. Verificación determinista

En un sistema $i$ con entrada alisada de signo $s$ y destino $|y|\le w$, para cada $j$ hay una trayectoria de valor al menos
$$
       g_i^s(z_j)+H_{ij}+H+P(z_j,y)-6\epsilon .
 \tag{DosCobros}
$$
En efecto se concatenan los caminos activos garantizados para cada centro en las dos losas breves con el conector de (Enlazar) y un óptimo de la losa final. El error de entrada es $\epsilon$, los de los premios son $2\epsilon,\epsilon$ y los otros dos a lo sumo $\epsilon$ cada uno. Con dos pasos activos en el mismo centro se tiene también el mayorante con $+6\epsilon$.

Mostramos que para $H$ grande, luego $A'$ grande y $u<1/10$ suficientemente chico, todos los ganadores dan esos dos pasos en un mismo centro. Denotemos por $x_0,\ldots,x_4=y$ las coordenadas extremas de las cuatro últimas losas y $a_j=|x_j-x_{j-1}|$ en este párrafo. Cada losa breve activa tiene $a_j\le 2u$ y contribución $\le H+C_3+1$. Una inactiva cuesta a lo sumo $\epsilon(1+|x_{j-1}|)^{1/20}-A a_j$. En el conector tenemos el primer techo de (Enlazar) y en el último tramo (LinealFresca) con coeficiente $A$. Como $|x_k|\le1+\sum_j a_j$, el crecimiento de la entrada y los términos positivos fuera de las losas activas se absorben dejando
$$
          N_{\rm act}(H+C_3+1)+C_4-(A'-A)a_2
$$
como techo, con $C_4$ independiente de $H,A',h,\gamma,u$. En efecto los términos lineales nuevos tienen coeficiente $\le C+3$ y el costo por las dos distancias activas en esa absorción está acotado. Por (DosCobros) el piso es $2H-C_5$ con $C_5$ fijo. Primero elegimos $H$ suficientemente grande para exigir los dos pasos, incluyendo que todos los objetivos redondeados superen el umbral de (Premios). Luego elegimos $A'$ para impedir un cambio de centro en el conector, pues tal cambio implica $a_2\ge1$.

Restando los precios nominales de (DosCobros), centro dos menos centro uno, se obtiene
$$
 V(y)-V(0)
      +\begin{cases}
            -s_i/2,&s=+,\\
             s_i/2,&s=-,
       \end{cases}
 \qquad
 s_i=(g_i^--g_i^+)(z_2)-(g_i^--g_i^+)(z_1)\ge d_0 .
$$
Por (Aumento) y el error $6\epsilon$ el ganador de la pendiente mayor usa el primer centro y el de la menor usa el segundo, para todo $|y|\le w$. Por tanto, en cada signo, la salida difiere de la correspondiente sección de $P$ más una constante en a lo sumo $6\epsilon$. Esto da la variación de $D_i$ y el módulo de (TramoComun). Además en la **segunda** losa breve cada ganador obtiene al menos $H-1$ pues el margen total en (DosCobros) y su mayorante es menor que uno.

Para un mismo signo y dos destinos cualesquiera, un ganador en el primer sistema y otro en el segundo cobran una marca común en la segunda losa breve, por el requisito de (Premios). Las dos muestras tienen los mismos relojes desde el comienzo de esa losa. Al intercambiar en la marca las continuaciones se obtiene
$$
                F_1^s(y)+F_2^s(y')\le F_1^s(y')+F_2^s(y).
$$
El mismo argumento con los destinos cambiados da la igualdad exacta. No se necesita que una única marca sirva simultáneamente para todos los destinos.

### 4. Orden de las constantes y probabilidad

Tras fijar $a,C,A,w,d_1,p,C_A,\epsilon,\beta$ como arriba, fijamos $H,A'$ por §3, luego $h$ en (Enlazar), después $u$ suficientemente chico para todas las oscilaciones, la separación de centros y el conector. Podemos reducir $u$ también para las evaluaciones redondeadas. Se usa (Premios) eligiendo $\gamma$ pequeño según esos parámetros y $\pi=1/4$ para su fallo condicional. Se mantiene $\lambda\in[1/2,1]$ para todo el rango de $q$. Los umbrales de $R$ son posteriores a todas estas elecciones.

La parte inicial, el conector y la losa final tienen un éxito conjunto de probabilidad acotada inferiormente por una constante, usando independencia y las cotas uniformes en las duraciones permitidas. Dados ellos los premios se piden en las dos losas privadas y una compartida. Son tres exigencias independientes, cada una con probabilidad $\ge3p'/4$ para un $p'>0$ fijo por (Premios) y el rango compacto de alturas. El uso de $V(0)$ en $\Delta_i$ sólo elige una condición en los relojes todavía independientes. En particular cada sistema conserva la ley ordinaria completa antes de imponer el éxito común. Finalmente (Crecer) en la duración total $1-q$ permite agregar la primera condición de (TramoComun) con pérdida de a lo sumo la mitad de la probabilidad ya obtenida, eligiendo $C_*$ grande. Esto prueba la afirmación.

<a id="capitulo-211"></a>

## 211 · Conservar las igualdades durante la continuación

[Nota original](microscopico/mantener.md) · [Índice](#índice-de-la-demostración)

### 1. Pruebas que usan sólo la pieza correspondiente

Trabajamos en las unidades de una celda madre como en [empalmar](#capitulo-210), con duración $S$, escalas $R,\sqrt R$ y centro transversal propio. Escribimos $q_j=b^{-3j/2}$ para la duración relativa restante a profundidad $j$ bajo esa madre. Las duraciones físicas todavía pendientes son $\ge1$. Usaremos dos pruebas por profundidad, en
$$
             [-q_j S,0],\qquad [-q_j S,-q_{j+1}S]
$$
respectivamente. La segunda sólo se usa si hay un nivel siguiente. En ambos casos, si $U$ es el premio centrado normalizado de un camino durante esa pieza, $D'$ la oscilación de su coordenada transversal normalizada, $y$ su punta final y $\xi=1/20$, pedimos

* para todo camino en la pieza,
$$
                  U\le q_j^{1/8}(1+|y|)^\xi-k q_j^{-1/3}D',
$$
* hacia cada salida $y$ al menos un camino con
$$
                  -U+q_j^{-1/3}D'\le q_j^{1/8}(1+|y|)^\xi.
$$

Se elige $k>0$ suficientemente pequeño según el compacto. Denotamos las pruebas por $H_j$ para toda la parte restante y $H'_j$ para el paso. En Poisson ordinario el fallo de cada una cuesta
$$
                   \mathbb P(H_j^c),\ \mathbb P((H'_j)^c)
                                     \le C_p b^{-p j}\qquad(p>0).
 \tag{PiezaFinal}
$$
En efecto las pruebas se leen sólo en la pieza y quedan garantizadas por (Trayecto) y (Enlace) de [coronas §1](manuscrito_equilibrio.md#capitulo-11) aplicadas en la losa de referencia que la incluye si su variable de control $V$ es $\le \tfrac12 q_j^{-1/8}$. En efecto con $s=(1+\text{duración física})/S\le 2q_j$ y $A=V s^{1/4}(1+|y|)^\xi$ tomamos $k$ a lo sumo $2^{-1/3}$ veces el coeficiente de (Trayecto). Sobre el camino de (Enlace), sumando (Trayecto), se tiene $s^{-1/3}D'\le 2A$. Luego
$$
     -U+q_j^{-1/3}D'
          \le A+(2^{1/3}-1)s^{-1/3}D'
          \le (2^{4/3}-1) A
          \le q_j^{1/8}(1+|y|)^\xi.
$$
Se usó $(2^{4/3}-1)2^{1/4}<2$. Con los momentos de todo orden se obtiene la probabilidad indicada. No se requiere ninguna independencia entre las dos pruebas.


### 2. Composición

Supongamos que a profundidad $h$ vale (TramoComun) con $q=q_h$. A partir de ahí las dos continuaciones tienen los mismos relojes, por traslación de las madres. Para $j\ge h$ suponemos que se cumplen
$$
              H'_h,\ldots,H'_{j-1},\ H_j .
$$
En todo el tramo desde $-q_hS$ hasta el final se obtienen los dos controles de §1 con coeficiente positivo $C q_h^{1/8}$ en vez de $q_h^{1/8}$ y descuentos $k' q_h^{-1/3}$ para alguna constante $k'>0$. En efecto, cortamos el tramo en las piezas indicadas y escribimos $d$ para la suma de sus oscilaciones. La parte positiva de la suma es a lo sumo
$$
               C q_h^{1/8}(1+|y|+d)^\xi
$$
por progresión geométrica. Se absorbe el término en $d^\xi$ en la mitad del descuento y un sumando $C' q_h^{1/8}$. Para el segundo control se construye el camino hacia atrás usando sucesivamente los enlaces. En los dos casos la oscilación total está acotada por $d$.

Para $|y|\le3w/4$ el enlace así obtenido tiene pérdida a lo sumo $C q_h^{1/8}$ y oscilación que tiende uniformemente a cero al crecer $h$. Para la última afirmación sumamos las dos desigualdades para ese mismo camino. Por el crecimiento lineal de las cuatro entradas en el corte $-q_h S$, el enlace da un piso fijo en los cuatro máximos y el primer control con descuento creciente obliga a que **todos** sus ganadores nazcan a distancia $<\min(\beta/2,w/8)$ de $y$, para $h$ suficientemente grande. Por tanto sólo usan el intervalo de coincidencia inicial. Con el módulo en (TramoComun), el valor de salida difiere del valor en la fila inicial más próxima a la coordenada $y$ en a lo sumo $d_1/8+C q_h^{1/8}$, al tomar $R$ suficientemente grande.


En particular, en las dos salidas redondeadas de coordenadas $\pm w/4$ podemos comparar directamente con las dos evaluaciones redondeadas en el corte inicial en esas mismas coordenadas reales, dejando la otra mitad de $\beta$ para los redondeos. En consecuencia, con $h$ suficientemente grande,

1. cada par de alturas correspondientes de las dos muestras tiene incrementos idénticos en $[-3w/4,3w/4]$ a tiempo cero. Basta componer con los mismos relojes desde la región donde diferían en una constante,
2. en la unión $J_h$ de las descendientes de profundidad $h$ incluidas en $[-w/2,w/2]$ a tiempo cero, la masa física de discrepancia es común y $\ge d_1\sqrt R$. En efecto la unión contiene el intervalo de sitios entre las dos evaluaciones anteriores ya que $b^{-h}<w/10$. El aumento de la diferencia sólo pudo disminuir en $4(d_1/8+C q_h^{1/8})$ en unidades de madre.

Tomamos para pertenencia de la celda a $J_h$ ambas puntas de su intervalo. La primera conclusión incluye los gradientes en un entorno entero de radio $n$ de cada sitio de $J_h$ cuando $n+1\le w R/8$.

Denotamos estas dos conclusiones por (Persistencia).

### 3. Costo de la celda admisible

Tomando la otra muestra igual en sus entradas a la primera, las losas hasta $-q_h S$ de [empalmar](#capitulo-210) conservan sus marginales ordinarias. Se puede añadir a continuación la misma parte final fresca, usando $H_h$. Por (TramoComun) y (PiezaFinal) esto da probabilidad $\ge p_0/2$ de masa $\ge d_1\sqrt R$ dentro de la madre, en cada marginal. Por tanto para toda madre admisible, con $R$ suficientemente grande, vale
$$
                c_*\sqrt R\le p_C\le C_L\sqrt R .
 \tag{NormalizarCelda}
$$
Aquí $c_*=d_1 p_0/2$ y el techo es (CostoMadre) de [entradas](#capitulo-208). El umbral inicial de $h$ se puede aumentar conservando las constantes si todas las escalas físicas efectivamente usadas son suficientemente grandes.

<a id="capitulo-212"></a>

## 212 · Un intento bajo las dos leyes ponderadas

[Nota original](microscopico/intento.md) · [Índice](#índice-de-la-demostración)

### 1. El salto de varios niveles

Dos listas tienen las reglas de [muestreo](#capitulo-205). Estamos en una pareja de celdas admisibles de igual tamaño $R$, con $u$ niveles por descender hasta el último de longitud $R_m$. En esta nota los índices de profundidad empiezan en cero en esas dos madres. Suponemos que $u$ es mayor que una constante $h$ grande que se fija a continuación. Además de descender hasta $u$, se puede completar con el tiempo restante y la marca individual. Los anclajes en cada madre se hacen a tiempo $-S$, $S=R^{3/2}$. Los datos previos están fijados y los centros se identifican por traslación.

Adaptamos la regla de reinicio de [tasas §3](manuscrito_tasas.md#capitulo-105). Aquí el peso terminal es una masa entera sin cota determinista, de modo que hay que volver a normalizar en cada transición. Escribimos $p_i$ para las dos masas esperadas de la madre, $i=1,2$. Usamos (TramoComun) de [empalmar](#capitulo-210) a $q=q_h$ con $h$ grande según [mantener](#capitulo-211), y completamos provisionalmente con los mismos relojes frescos hasta cero. En el éxito de (TramoComun) y $H_h$ las dos listas de unidades terminales dentro de $J_h$ coinciden en posición y número dentro del sitio. Por cada unidad común allí damos al relleno conjunto con esa unidad el peso
$$
                            1/\max(p_1,p_2).
$$
En todo otro caso damos peso cero. Esta submedida se proyecta en la celda descendiente de profundidad $h$ de la unidad y la historia hasta el corte de esa descendiente en cada una de las muestras.


En cada marginal la proyección está dominada por la transición verdadera a profundidad $h$. En efecto antes de imponer el éxito, los relojes de esa muestra tienen exactamente su ley ordinaria desde la madre y el peso usado por unidad es a lo sumo $1/p_i$, que es el de su ley verdadera antes de proyectar. Por (Persistencia), (NormalizarCelda) y el tope de (PiezaFinal), la masa común es al menos
$$
                      p_*=\frac{p_0 d_1}{2C_L}>0 .
$$
Esta cota es uniforme al aumentar $h$ desde el umbral. Completamos por producto normalizado de los residuos de las dos transiciones, declarando fracaso de longitud $h$ en esa parte. En el éxito guardamos los dos pasados y la celda descendiente, que está en $J_h$ en ambas muestras, y olvidamos la parte temporal provisional posterior y la unidad individual.

### 2. Continuar en las celdas identificadas

Si estamos activos a profundidad $j\ge h$, se mantiene (TramoComun) en el corte de profundidad $h$ y se han usado relojes comunes desde ese corte hasta la profundidad $j$, con los éxitos de $H'_i$ para $h\le i<j$. Sean $D_1,D_2$ las celdas actuales identificadas. Dada toda la historia del sorteo, la transición que queremos para cada una es la verdadera desde su propio dato actual, **sin** el condicionamiento por los tests usados para escoger el paso previo. Consideramos de nuevo los rellenos completos restantes en sus coordenadas identificadas, con la misma ley de referencia $\Pi$ de Poisson. Por (Persistencia), sobre $H_j$ los dos conjuntos de unidades de las celdas se corresponden y tienen la misma masa $Z$. Si $p'_i$ es el peso esperado de $D_i$, retenemos el relleno y número común sobre ese test con densidad por unidad $1/\max(p'_1,p'_2)$ respecto de $\Pi$ y conteo. Todas las transiciones se hacen en estados con $0<p'_i<\infty$, como vale casi seguramente por sus marginales.

Escribamos $\varepsilon_i$ para la probabilidad de $H_j^c$ con la ley del futuro ya sesgada por la masa de $D_i$. La submedida común tiene masa
$$
            \frac{\int_{H_j} Z\,d\Pi}{\max(p'_1,p'_2)}
                         =1-\max(\varepsilon_1,\varepsilon_2).
$$
Se completan los residuos con sus leyes respectivas por producto normalizado. La elección del residuo es un fracaso. Si $j<u$, proyectamos en cada muestra a la hija siguiente y su pasado y declaramos también fracaso si en la porción común falló $H'_j$. En otro caso seguimos activos, olvidando los relojes posteriores al corte nuevo y la marca individual. Si $j=u$ completamos realmente la elección hasta el sitio y unidad final. En la porción común el intento tiene éxito. Se identifican el sitio relativo, el número de la unidad y los dos perfiles de gradientes en radio $n$ del sitio, por (Persistencia) y $R\ge n b^{49m}$.

### 3. Costo del fracaso tardío

Desde las dos madres iniciales, aun fijados los datos conjuntos al inicio del intento, el costo de fracasar a profundidad $j$ en el paso del §2 es
$$
                            \le C_p b^{-p j}\qquad(p>0).
 \tag{TardeUnidad}
$$
En efecto la subley de cada dato actual en la parte aún activa es dominada por su transición verdadera desde la madre de inicio. Esto vale al primer salto por §1 y se conserva al componer las transiciones verdaderas descartando los fracasos. Así, al integrar $\varepsilon_i$ se obtiene a lo sumo la probabilidad de fallo de $H_j$ bajo el sesgo por masa terminal de la **madre**. Las pruebas del §2 de [mantener](#capitulo-211) se calculan siempre en las unidades de esa madre y $H_j$ sólo consulta los relojes restantes. Por lo tanto se puede usar la torre sin sumar por la cantidad de celdas descendientes. Para el fallo de $H'_j$ se usa la misma dominación al completar el sorteo del paso y antes de descartar ese fallo.

Con $E$ cualquiera de las dos excepciones, la cota de su probabilidad bajo ese sesgo es, condicionalmente a los datos iniciales,
$$
       \frac{\mathbb E_{\rm ord}[Z_C\mathbf1_E]}{p_C}
        \le \frac{(C_L R)^{1/2}}{c_*\sqrt R}\,
                         \mathbb P_{\rm ord}(E)^{1/2}
$$
por (CostoMadre) y (NormalizarCelda). Como los datos fijados son anteriores a las pruebas en la continuación ordinaria se aplica (PiezaFinal). Esto demuestra (TardeUnidad) por suma en los dos márgenes. Es importante no aplicar la probabilidad de Poisson ordinario a una pieza futura **dado** el éxito de empalmes anteriores.

Contamos la longitud $L_*$ de un intento hasta el fracaso o el éxito en niveles, contando el último relleno como un paso extra. Elegimos $h$ suficientemente grande para que la suma de (TardeUnidad) para $j\ge h$ con $p=2$ sea menor que $p_*/2$. Es legítimo pues las cotas de (NormalizarCelda), de (PiezaFinal) y del primer salto son uniformes al aumentar $h$. El primer fracaso cuesta $\le1-p_*$ y consume $h$ niveles, los demás consumen $j+1$. Por tanto para alguna $\lambda_*>0$,
$$
   \mathbb E\left[e^{\lambda_* L_*}\mathbf1_{\{\text{fracaso}\}}
             \mid\text{historia al inicio del intento}\right]
                              \le 1-p_*/4 .
 \tag{DuracionUnidad}
$$
Se usa convergencia dominada en la serie geométrica de los mayorantes al bajar $\lambda_*$ a cero. Se mantiene la uniformidad cuando la profundidad final es finita. En estas construcciones todos los acoplamientos y residuos se pueden tomar medibles. Las traslaciones se determinan por las celdas, los premios por listas finitas o supremos numerables, y las submedidas por integración de núcleos y normalización donde la masa es positiva.

<a id="capitulo-213"></a>

## 213 · Ley límite alrededor de una unidad a escala de un sitio

[Nota original](microscopico/limite.md) · [Índice](#índice-de-la-demostración)

### 1. Estimación en variación total

Con (CU), tomamos dos intervalos de pendientes $I_1,I_2$, ambos de longitud positiva y contenidos en un tramo de longitud $\varepsilon$ dentro de un compacto interior. Usamos [muestreo §1](#capitulo-205). Hay $C<\infty$ y $\gamma>0$ locales uniformes tales que para todo entero $n\ge1$,
$$
  \boxed{\displaystyle
      d_{\rm TV}(\Pi_{I_1}^n,\Pi_{I_2}^n)
                  \le C\min(1,(\varepsilon\sqrt n)^\gamma).
        }
 \tag{UnidadTV}
$$
Se usa el supremo de las diferencias absolutas sobre sucesos. La observación incluye todos los gradientes de las dos configuraciones en $[-n,n]$ y el número dentro del sitio de la unidad marcada. En particular (UnidadTV) incluye bloques crecientes y separaciones de pendientes sin cota inferior.

Tomemos $b$ como en (Admisibles) de [hijas](#capitulo-207) y $h$ fijado en [intento](#capitulo-212). Elegimos
$$
       m=\left\lfloor\frac{\log_b(1/(\varepsilon\sqrt n))}{25}
                                                     \right\rfloor .
$$
Basta el caso de $m$ suficientemente grande. Entonces $\varepsilon\sqrt{R_0}\le1$ con $R_0=n b^{50m}$, y $R_m=n b^{49m}$ supera todos los umbrales. Se fija el mismo $r_0$ para las dos muestras.

### 2. Reinicios y preservación de las leyes

En cada muestra tomamos como madre inicial $(0,R_0]$, y sorteamos independientemente sus dos datos iniciales con las leyes sesgadas respectivas. Mientras el nivel global sea menor que $m/2$ usamos la siguiente regla siempre que no haya habido éxito.

* Si alguno de los dos datos actuales no es admisible, descendemos un nivel con las dos transiciones verdaderas independientes.
* Si ambos son admisibles iniciamos el intento de [intento §§1–2](#capitulo-212), incluyendo el relleno final si se llega a él. Las profundidades usadas en ese intento se cuentan desde las celdas actuales. Si fracasa antes de completar se reinicia con los dos datos alcanzados.

Al alcanzar o sobrepasar el nivel $m/2$ sin éxito fuera de un intento, se completan las dos muestras con sus verdaderas leyes desde sus datos actuales si aún no se han completado. Un intento ya iniciado puede continuar hasta el final.

Para justificar cada ley marginal, tomemos una función medible acotada de la lista y su elección final. La esperanza de la función dada cada dato bajo la ley verdadera se conserva en esperanza a cada paso conjunto **antes** de revelar el resultado del sorteo y sus indicadores. Esto se sigue de (TransicionUnidad) y las dos completaciones por residuos en [intento](#capitulo-212). El salto inicial de un intento baja exactamente $h$ niveles, éxito o fracaso de ese primer sorteo. Las transiciones posteriores bajan de uno en uno hasta fracasar o completar, según lo ya observado. El dato más fino determina los anteriores porque incluye los relojes pasados y la descendiente. La martingala así obtenida llega al valor de la función en un número acotado de pasos. En particular también se conservan las probabilidades de (Admisibles) sobre los niveles saltados.

Con fallo $\le C b^{-\beta m}$, cada muestra tiene a lo sumo $m/5$ niveles no admisibles por (Admisibles). De no haber éxito, salvo ese fallo, el total de las longitudes de los intentos fracasados debe ser al menos $m/2-2m/5=m/10$, pues a lo sumo $2m/5$ pasos independientes por falta de admisibilidad se pueden usar antes de llegar al límite de inicio. El producto de $e^{\lambda_* L_*}\mathbf1_{\{\text{fracaso}\}}$ sobre los intentos tiene esperanza a lo sumo uno, por (DuracionUnidad) y la torre, usando factores uno para los pasos sin intento y completando con unos hasta $m+1$ sorteos de intentos o pasos individuales. Se trata aquí cada intento entero como un sorteo. Por ello la probabilidad total sin éxito es $\le C b^{-\beta m}+e^{-\lambda_* m/10}$. En éxito coinciden las observaciones trasladadas al sitio de la unidad. La desigualdad de acoplamiento y la elección de $m$ dan (UnidadTV).

### 3. La ley a pendiente única

Por completitud en variación total de las probabilidades sobre las observaciones finitas de alfabeto numerable se tiene para toda pendiente interior $\rho$
$$
        \Pi_\rho^n=\lim_{I\to\rho}\Pi_I^n ,
$$
donde ambos extremos de $I$ tienden a $\rho$, desde cualquier lado. Los límites son compatibles por proyección y determinan una probabilidad $\Pi_\rho$ en dos configuraciones enteras sobre toda la recta con una unidad numerada en el sitio cero. Por cierre en cada cilindro son configuraciones ordenadas y $1\le k\le\omega_0$. Para esta ley y las anteriores se sigue cumpliendo (UnidadTV), admitiendo que cualquiera de los dos intervalos se reduzca a la pendiente correspondiente. Para todo bloque fijo esto da continuidad Hölder en variación total.

La unidad elegida sigue siendo uniforme en su sitio dada la configuración, por la identidad de promediar en $k$ contra tests cilíndricos y el paso al límite. En una lista fija de sitios todos los momentos de cada masa son uniformes para intervalos suficientemente cortos. En efecto para $j$ cualquiera y $p\ge1$,
$$
    \delta^{-1}\mathbb E[\omega_0\omega_j^p]
       \le\delta^{-1}(\mathbb E\omega_0^2)^{1/2}
                        (\mathbb E\omega_j^{2p})^{1/2}\le C_p
$$
por (MasaCorta) a longitud uno. Se conserva el mayorante en $\Pi_\rho$ por truncamiento. El paso a $\rho$ selecciona una ley de pares en presencia de la unidad. No basta tomar dos equilibrios ordinarios simultáneos con la misma pendiente, que serían idénticos.

<a id="capitulo-214"></a>

## 214 · Derivar la ley de equilibrio en un bloque de gradientes

[Nota original](microscopico/respuesta.md) · [Índice](#índice-de-la-demostración)

### 1. Fórmula en variación total

Usamos las configuraciones de [límite](#capitulo-213) con la notación $\omega_j=\eta_j^+-\eta_j^-$, y, para un conjunto finito no vacío $A\subset\mathbb Z$, $Z_A=\sum_{i\in A}\omega_i$. Escribimos $\mu_\rho^A$ para la proyección del equilibrio ordinario al bloque $A$. Al trasladar una pareja de configuraciones marcadas a la posición $i$ se entiende que la masa marcada que estaba en cero se coloca en $i$. Denotamos esa traslación por $T_i$. Entonces para cada test de módulo a lo sumo uno, o equivalentemente como derivada de medidas en variación total,
$$
 \frac{d}{d\rho}\int f\,d\mu_\rho^A
     =\sum_{i\in A}\mathbb E_{\Pi_\rho}
          \left[\frac{f(\eta^+|_A)-f(\eta^-|_A)}{Z_A}
                                    \circ T_i\right].
 \tag{DerivadaBloque}
$$
El cociente se define cero para masa cero, caso ausente en cada sumando bajo el muestreo indicado. La derivada es localmente Hölder, con exponente independiente de $A$. La conclusión incluye los tests con signos y se refiere a la ley marginal de una configuración. No implica diferenciabilidad en variación total de la ley de toda la recta.


Para demostrarlo damos una estimación más general que conserva el tamaño óptimo al aumentar la ventana. Para un intervalo de pendientes $I$ como en [muestreo](#capitulo-205), sea
$$
        \nu_I^A
         =\delta^{-1}
           \operatorname{Ley}\big((\eta^+,\eta^-)|_A\,;\ Z_A>0\big)
$$
la medida ordinaria restringida y dividida por $\delta=|I|$. Para un test $g$ de la pareja restringida,
$$
         \nu_I^A(g)=\sum_{i\in A}\mathbb E_{\Pi_I}
                         [(g/Z_A)\circ T_i],
 \tag{Repartir}
$$
donde $\Pi_I$ es la ley por unidad antes de tomar el límite. Basta escribir el indicador como la suma de las $\omega_i/Z_A$ y trasladar al sitio marcado. Por (UnidadTV) esta identidad da el límite $\nu_\rho^A$ al reducir $I$ a $\rho$, en variación total. Basta usar el tamaño $n=\max(1,\operatorname{diam} A)$ en aquella cota. La fórmula con $\Pi_\rho$ se conserva exactamente. Tomando $g=f(\eta^+|_A)-f(\eta^-|_A)$, nulo con $Z_A=0$, a la izquierda se obtiene el cociente de diferencias ordinario. Se concluye (DerivadaBloque) en ambos sentidos y el módulo Hölder por la última parte de (UnidadTV).


### 2. Estimación conjunta en la pendiente y el tamaño

Sea $n$ el número de sitios del menor intervalo entero que contiene a $A$. Para intervalos de pendientes $I,J$ dentro de un tramo de longitud $\varepsilon$, admitiendo también puntos como índices, y $\gamma_1>0$ localmente uniforme,
$$
 \begin{aligned}
   \|\nu_I^A\|&\le C\sqrt n,\\
   \|\nu_I^A-\nu_J^A\|&\le C\sqrt n
                 \min(1,(\varepsilon\sqrt n)^{\gamma_1}).
 \end{aligned}
 \tag{RespuestaTV}
$$
La norma aquí es el supremo sobre tests de módulo a lo sumo uno. Basta tratar $A$ intervalo, pues al ampliar la lista podemos multiplicar por el indicador de masa positiva en la lista original antes de proyectar. La primera cota es (Corto), también por límite. Por (PequenaPotencia) de [pequeña masa](manuscrito_saltos.md#capitulo-183) y el límite en el bloque fijo,
$$
        \nu_I^A(0<Z_A\le\theta\sqrt n)\le C\sqrt n\,\theta^d
         \qquad(0<\theta\le1)
$$
para algún $d>0$. Para masas mayores aplicamos (Repartir) y (UnidadTV), pagando a lo sumo
$$
       C\,\frac{n}{\theta\sqrt n}\,(\varepsilon\sqrt n)^\gamma .
$$
Si $\varepsilon\sqrt n\le1$ tomamos $\theta=(\varepsilon\sqrt n)^{\gamma/(1+d)}$ para concluir. En particular la derivada de $\mu_\rho^A$ tiene norma a lo sumo $C\sqrt n$ y su oscilación en el tramo está acotada por el segundo mayorante de (RespuestaTV).


Estos órdenes de tamaño admiten un minorante para el intervalo completo. Si $S_A$ es la suma de los gradientes, en $\nu_\rho^A$ el incremento de $S_A$ tiene integral $n$ por (Repartir). Además los dos desvíos $|S_A^\pm-n\rho|/\sqrt n$ tienen normas de todo orden fijo acotadas bajo $\nu_\rho^A/\sqrt n$ en el sentido de integrales de potencias. Para verlo primero tomamos $\delta\sqrt n\le1$ con un extremo en $\rho$. La prueba de (ColaMasa) de [bloque §4](manuscrito_paisaje.md#capitulo-35) usa precisamente la oscilación de cada una de las dos alturas en presencia de masa positiva. Aplicar (Raro) allí a los eventos que cubren una oscilación mayor que $u\sqrt n$ en cualquiera de las dos, cada una centrada por su propia pendiente, da costo $\le C_p\delta\sqrt n(1+u)^{-p}$ para cada $p$. La diferencia en los dos centrados es $\le\sqrt n$ y el paso en el bloque fijo se hace por truncamiento.

Por tanto, truncando la función $(S_A-n\rho)/\sqrt n$ a $[-H,H]$ con $H$ constante suficientemente grande, su diferencia aún tiene integral $\ge\sqrt n/2$ en $\nu_\rho^A$. Usar este test dividido por $H$ en (DerivadaBloque) prueba
$$
                       \|(\mu_\rho^A)'\|\ge c\sqrt n
                  \qquad (A\text{ intervalo de }n\text{ sitios}).
$$
La función se mantiene fija al aplicar la derivada en $\rho$. El argumento usa sólo los gradientes ordinarios de **una** pendiente en el test resultante.


### 3. Intensidad marcada de los saltos

Para la familia simultánea de [Busemann](manuscrito_paisaje.md#capitulo-43), escribimos $\eta^{s-},\eta^{s+}$ para los gradientes en los dos límites **en la pendiente** en $s$, menor primero al recorrer el parámetro. Para cada bloque $A$ la trayectoria de gradientes sólo cambia por saltos, en número finito en un compacto, por orden e integralidad. No hay saltos en un valor determinista por la media lineal. Para un compacto intervalo $J$ interior y todo test medible acotado $\Psi$,
$$
 \begin{aligned}
 \mathbb E\sum_{\substack{s\in J:\\ \eta^{s+}|_A\ne\eta^{s-}|_A}}
     \Psi(s,\eta^{s+}|_A,\eta^{s-}|_A)
       =\int_J \nu_s^A(\Psi(s,\cdot))\,ds .
 \end{aligned}
 \tag{CampbellPendiente}
$$
Cada salto se cuenta una vez sin distinguir su multiplicidad. En efecto para un test continuo en fecha y acotado, particionamos $J$ en trozos deterministas de malla tendiente a cero. En cada uno con masa positiva usamos los perfiles en sus extremos y como fecha el extremo derecho. La suma converge casi seguramente y está dominada por la norma uniforme del test por el incremento total de la suma de gradientes en el intervalo, integrable. La esperanza en cada trozo es exactamente su longitud por $\nu_I^A$ aplicada al test en su fecha asignada. Por (RespuestaTV) se puede sustituir por la integral del mismo test contra $\nu_s^A$ sobre el trozo con error total tendiente a cero para $A$ fijo. La continuidad en la fecha y convergencia dominada en la medida finita dan la fórmula. Se pasa a tests medibles por identificación de medidas finitas.

La versión ponderada por unidades en el sitio cero, para observaciones sobre toda la recta, es
$$
 \mathbb E\sum_{s\in J}\sum_{k=1}^{\eta_0^{s+}-\eta_0^{s-}}
       \Psi(s,\eta^{s+},\eta^{s-},k)
       =\int_J\mathbb E_{\Pi_s}\Psi(s,\eta^+,\eta^-,k)\,ds .
 \tag{CampbellUnidad}
$$
Para verlo en un cilindro que incluye cero se aplica (CampbellPendiente), usando truncamiento monótono para las sumas no negativas. En $\nu_I^A$ este mismo peso por las unidades de cero da exactamente $\Pi_I$ en la observación. La identidad pasa al límite en cada configuración fija, incluido el número marcado, pues los pesos son entonces finitos. Sumando por todas resulta la igualdad en $\nu_s^A$. Se extiende de cilindros a la sigma álgebra producto por la finitud de las medidas. Así $\Pi_s$ da una versión de la ley de los dos límites en la pendiente vista desde una unidad, continua sobre cada bloque incluso en las fechas donde una desintegración aislada no fijaría versión.

<a id="capitulo-215"></a>

## 215 · Una medida invariante para los pares que difieren en un salto

[Nota original](microscopico/infinita.md) · [Índice](#índice-de-la-demostración)

### 1. Construcción espacial

Suponemos (CU) y escribimos $\mathcal X$ para las parejas ordenadas de configuraciones enteras en la recta, en el orden $(\eta^+,\eta^-)$, que difieren en algún sitio. Usamos $\omega_j=\eta^+_j-\eta^-_j$, $Z_A=\sum_{j\in A}\omega_j$. Para cada $\rho$ interior existe una medida $\sigma$-finita $\nu_\rho$ en $\mathcal X$ invariante por traslación tal que
$$
     (\eta|_A)_*\big(\mathbf1_{\{Z_A>0\}}\nu_\rho\big)=\nu_\rho^A
$$
para toda lista finita no vacía $A$, donde la proyección se hace en las dos configuraciones. Es única con estas propiedades. Su intensidad por unidad es uno,
$$
        \int \omega_i\,d\nu_\rho=1,\qquad
        \int\sum_{k=1}^{\omega_0} F(\eta^+,\eta^-,k)\,d\nu_\rho
                    =\mathbb E_{\Pi_\rho} F .
 \tag{MedidaSalto}
$$
Aquí y en las construcciones de medidas se pueden usar tests medibles no negativos.

En efecto las medidas de [respuesta](#capitulo-214) son compatibles si para pasar de $A'$ a $A\subset A'$ se restringe a $Z_A>0$ antes de proyectar. Se verifica para $I$ por la pareja ordinaria dividida por $|I|$, y pasa a $\rho$ por (RespuestaTV). Fijando $A$, las medidas en los $A'$ mayores así restringidas forman un sistema proyectivo ordinario de masa finita. Se extienden a la recta y coinciden al volver a restringir en un bloque menor. Agotar por intervalos crecientes construye y determina $\nu_\rho$. La traslación se conserva por unicidad y (MedidaSalto) se comprobó en cilindros al final de (CampbellUnidad). Es también la versión por unidad de pendiente en (CampbellPendiente) para el salto completo, en el sentido de medidas sobre $J\times\mathcal X$, por agotamiento.

Se tiene el mismo enunciado espacial para $I$ usando la ley original dividida por $|I|$ y restringida a $\mathcal X$ como $\nu_I$. Las medidas $\nu_\rho$ tienen masa infinita pues $\nu_\rho(Z_{(0,n]}>0)\asymp\sqrt n$ por (Corto) al llevar un extremo de $I$ al otro a tamaño fijo.


Casi toda pareja bajo $\nu_\rho$ tiene infinitas unidades en cada semieje. Si hubiera un primer sitio de masa positiva, la medida de que ese sitio pertenezca a $(0,n]$ sería $n$ veces la medida correspondiente al sitio uno por traslación y unicidad del primero. La cota superior $C\sqrt n$ la obliga a ser cero. Lo mismo vale para el último, y se agota por traslación. Vale también en $\Pi_\rho$ por (MedidaSalto). Además las masas de intervalos largos desde cero divididas por su longitud tienden a cero casi seguramente en $\Pi_\rho$. En efecto,
$$
 \mathbb E_{\Pi_\rho} Z_{[-n,n]}
     \le \frac1{n+1}\int Z_{[-2n,2n]}^2\,d\nu_\rho\le C\sqrt n .
$$
Para la primera desigualdad se promedia la ubicación de la unidad marcada en $[0,n]$ y se usa traslación. Para la segunda se usa (MasaCorta) y truncamiento en el límite de $\nu_I$ a tamaño fijo. Markov y suma diádica bastan. Por traslación y (MedidaSalto) vale también en $\nu_\rho$.

### 2. Invariancia temporal

Usamos la dinámica básica de [A, §3](../../notas/A/OSBD_integrabilidad_bulk.md) en cada configuración, con los mismos relojes futuros. En cada marca en $i$ se envían a $i+1$ cantidades $f(\eta_i^\pm)$ con $f(x)=1+\max(x,0)$. Las funciones de envío y retención son crecientes en sentido amplio. El orden se conserva y se trasladan exactamente
$$
            A_i=f(\eta_i^+)-f(\eta_i^-)\in[0,\omega_i]
$$
unidades. Se envían las últimas $A_i$ de la fila y llegan antes de las que ya estaban en $i+1$, en el orden de izquierda a derecha. Así se conserva el orden de las etiquetas. Cada unidad viaja finitas filas en tiempo acotado casi seguramente, pues avanzar $k$ filas requiere una marca sucesiva en cada una en orden, con probabilidad $\le t^k/k!$ en duración $t$. Se puede exigir esto para todo origen entero. Los conjuntos de dependencia hacia atrás son finitos por la misma cota. En particular el sistema no pierde todas las discrepancias.

Entonces $\nu_\rho$ es invariante bajo la evolución conjunta. Para un test acotado de un bloque $A$ que se anula si $Z_A=0$, la identidad de invariancia vale para $\nu_I$ por estacionariedad del acoplamiento ordinario y porque la diagonal permanece en la diagonal. Para pasar a $\rho$ fijamos primero los relojes en el horizonte $[0,t]$. La salida de la lista se lee en una lista inicial aleatoria finita $A'$ que contiene a $A$, con diámetro de todos los momentos respecto de los relojes. En efecto para traer información de la izquierda de un sitio son necesarios anillos sucesivos de filas vecinas, y se puede unir sobre los destinos de $A$. Si la pareja inicial coincide en $A'$ la salida coincide en $A$. Por tanto se puede integrar el test de la salida en $\nu_I^{A'}$ o $\nu_\rho^{A'}$. Se aplica (RespuestaTV) para el límite con relojes fijos y para dominar la integral por $C\sqrt{1+\operatorname{diam}A'}$ por la norma del test. La invariancia en $\nu_\rho$ sigue por convergencia dominada y determinación por estos tests. La prueba vale para cada $\rho$.


### 3. Ver la configuración desde la unidad

Bajo $\Pi_\rho$ seguimos la unidad de número $k$ en cero con la convención de §2 y escribimos $X(t)$ para su fila a tiempo $t$. La pareja a tiempo $t$ trasladada al nuevo sitio de la unidad, con el número que ésta ocupa allí, tiene ley $\Pi_\rho$. En efecto para cada test no negativo acotado enviamos su valor desde el sitio de partida de cada unidad al sitio donde termina, calculándolo desde ese último sitio. Bajo $\nu_\rho$ con los relojes ordinarios las integrales de la suma enviada por el sitio cero y de la suma recibida allí son iguales, por Tonelli y traslación término a término. La primera da el test con la unidad seguida y la segunda su integral inicial por invariancia temporal y (MedidaSalto). El mismo transporte, asociando cada unidad con la siguiente a su derecha en el orden de unidades en vez de seguirla en tiempo, da la invariancia bajo ese desplazamiento de numeración, ya que no hay primera ni última unidad.

En particular
$$
    \mathbb E_{\Pi_\rho} X(t)
      = t\int A_0\,d\nu_\rho = c t,\qquad c=v'(\rho).
 \tag{VelocidadUnidad}
$$
Para la primera igualdad se compensa el reloj en el sitio actual. Salta la etiqueta si $k>\omega_0-A_0$ en el estado relativo justo antes del anillo. La tasa está acotada por uno y la ley relativa es estacionaria. Para la segunda, en $\nu_I$ la integral de $A_0$ vale $(v(\rho_+)-v(\rho_-))/\delta$ por la corriente media de [A]. La función se anula sin discrepancia y está acotada por $\omega_0$, cuyos segundos momentos son uniformes en las medidas restringidas al sitio por (MasaCorta). Se pasa por (RespuestaTV) y truncamiento. En un intervalo $I$ no degenerado los mismos argumentos de invariancia de la unidad dan velocidad media igual a esa secante.

<a id="capitulo-216"></a>

## 216 · La intensidad de un salto en dos cortes

[Nota original](microscopico/intensidad.md) · [Índice](#índice-de-la-demostración)

### 1. Leyes de Palm a un solo sitio

Bajo (CU), $\rho$ interior, conservamos la [medida de salto](#capitulo-215) $\nu_\rho$ de intensidad por unidad uno y sus aproximantes $\nu_I$, con $I=(\rho,\rho+\delta]$. Las dos medidas se consideran sobre la pareja de gradientes ordenados $(\eta^+,\eta^-)$ que difiere en algún sitio. Escribiremos $J$ por $I$ o por $\rho$. Las observaciones en cero antes de una marca son
$$
      \omega_0=\eta_0^+-\eta_0^-,\qquad
      A_0=(\eta_0^+)^+-(\eta_0^-)^+ .
$$
Usamos $s$ para el corte espacial y $t$ para el temporal en los subíndices siguientes. Sus intensidades son
$$
 \begin{aligned}
      \lambda_s(J)&=\nu_J(\omega_0>0)=\mathbb E_{\Pi_J}\frac1{\omega_0},\\
      \lambda_t(J)&=\nu_J(A_0>0)=
                         \mathbb E_{\Pi_J}\frac{\mathbf1_{\{A_0>0\}}}{\omega_0}.
 \end{aligned}
 \tag{Intensidades}
$$
Las fórmulas se deducen de (MedidaSalto) porque $0\le A_0\le\omega_0$. En las dos leyes de Palm **por punto**, ponemos respectivamente
$$
        P_{s,J}^\circ=\lambda_s(J)^{-1}\mathbf1_{\{\omega_0>0\}}\nu_J,
        \qquad
        P_{t,J}^\circ=\lambda_t(J)^{-1}\mathbf1_{\{A_0>0\}}\nu_J .
$$
En tiempo ésta es la pareja antes del evento. Al evento se le aplica la actualización de la fila cero y se toman los relojes futuros independientes.

En el equilibrio ordinario de la pareja de intervalo $I$ las intensidades físicas $p_s,p_t$ son $\delta\lambda_s(I),\delta\lambda_t(I)$. El condicionamiento espacial es el usual en un sitio ocupado. En tiempo, al integrar un test del estado justo antes de un evento, se compensa el reloj de tasa uno por su intensidad multiplicada por $\mathbf1_{\{A_0>0\}}$. Por estacionariedad ordinaria esto da la fórmula y por el futuro independiente del reloj la regla de evolución. Asimismo en una medida de salto se puede compensar por Tonelli, usando la invariancia de [infinita §2](#capitulo-215). El uso de $\nu_\rho$ no supone que tenga masa total finita.

Para ambos cortes $\iota=s,t$, con constantes locales uniformes y algún $\gamma>0$,
$$
 \begin{aligned}
  0<d&\le \lambda_\iota(J)\le1,\\
    |\lambda_\iota(J_1)-\lambda_\iota(J_2)|&\le C \varepsilon^\gamma,\\
  d_{\rm TV}\!\left(P_{\iota,J_1}^\circ|_{[-n,n]},
                       P_{\iota,J_2}^\circ|_{[-n,n]}\right)
                 &\le C\min(1,(\varepsilon\sqrt n)^\gamma).
 \end{aligned}
 \tag{PalmLocal}
$$
Aquí $n\ge1$, $J_1,J_2$ son intervalos o puntos en un mismo tramo de longitud $\varepsilon$ contenido en un compacto interior. La cota superior de las intensidades usa $\int\omega_0\,d\nu_J=1$. La inferior para ambos se sigue de Cauchy–Schwarz, pues la integral de $A_0$ es la secante de $v$ o su derivada, uniformemente positiva por [infinita §3](#capitulo-215), y $\int A_0^2\,d\nu_J$ es acotada por (MasaCorta) y truncamiento a tamaño uno, ampliando la constante para separaciones mayores mediante los momentos ordinarios. Las comparaciones siguen de (UnidadTV) de [límite](#capitulo-213) al ponderar por los factores acotados de (Intensidades) y dividir por la intensidad. En particular, para $I=(\rho,\rho+\delta]$,
$$
                  p_\iota=\delta\lambda_\iota(\rho)
                                           +O(\delta^{1+\gamma}).
$$
Los mismos valores se obtienen al aproximar desde la izquierda por intervalos que acaban en $\rho$.

### 2. Hasta el siguiente punto

Para cada $J$ y bajo $P^\circ_{\iota,J}$ escribimos $G$ para la distancia al sitio ocupado siguiente a la derecha o el tiempo físico hasta el evento siguiente tras efectuar el envío de cero. Para $b\ge0$ sea
$$
            F_{\iota,J}(b)=\lambda_\iota(J)\mathbb E^\circ_{\iota,J}
                                                   \min(G,b).
$$
En el caso $I$ es exactamente $F_\delta$ de [raíz §3](manuscrito_unidades.md#capitulo-204). En el caso puntual $\rho$ también se obtiene como medida de presencia en un bloque ordinario bajo $\nu_\rho$, interpolando linealmente en el espacio.

Para justificarlo damos dos controles. Primero, para todo $b\ge1$, las leyes locales de Palm de §1 se comparan en toda la observación de la fila cero hasta duración $b$, o en todo el bloque espacial hasta $b$, a costo en variación total
$$
                       C\min(1,(\varepsilon\sqrt b)^\gamma).
$$
En espacio basta redondear hacia arriba. En tiempo se puede fijar la familia común de relojes futuros, incluyendo la marca impuesta en cero. La totalidad de las lecturas hasta $b$ se determina por el intervalo inicial $[-P_b,0]$, con $P_b$ de Poisson de media $b$ como en [espera §3](manuscrito_saltos.md#capitulo-187), incluyendo el valor previo en cero. En efecto para la evolución del gradiente de la fila $i$ intervienen el propio reloj y los envíos de $i-1$. Para recuperar el pasado de la fila cero hasta $b$ buscamos la última marca en $-1$ anterior a $b$, luego la última en $-2$ anterior a la encontrada y así sucesivamente. Cada paso permite obtener también todas las marcas anteriores de esa fila que se necesitan. La longitud tiene la ley anunciada, aun cuando las filas consultadas aquí comienzan en $-1$ en lugar de cero. Se promedia (PalmLocal) para ese rango aleatorio, con mínimo de una fila en la aplicación y usando los momentos del Poisson. Esto prueba la comparación y permite tomar $I\to\rho$ en el lado de Palm a $b$ fijo.

Segundo, para algún $0<\gamma_1\le1$, si $J_1,J_2$ son como en §1,
$$
    |F_{\iota,J_1}(b)-F_{\iota,J_2}(b)|
      \le C
      \begin{cases}
            b\min(1,\varepsilon^{\gamma_1}),&0\le b\le1,\\
            \sqrt b\min(1,(\varepsilon\sqrt b)^{\gamma_1}),&b\ge1 .
      \end{cases}
 \tag{PresenciaTV}
$$
En efecto para $b\le1$ basta la primera comparación hasta tiempo o longitud uno, junto con (PalmLocal). Para $b\ge1$ y $J$ intervalo, en espacio se usa que $F_{\iota,J}(b)$ interpola la medida de presencia en el bloque bajo $\nu_J$. Por (RespuestaTV) de [respuesta](#capitulo-214) se obtiene el costo indicado incluso al llevar algún intervalo a un punto.

En tiempo y $J$ intervalo, por la fórmula de espera ordinaria esa cantidad es la integral contra $\nu_J$ de la probabilidad de un evento en $(0,b]$, tomando ahora los futuros ordinarios sin marca en cero. Para los relojes fijos, la lectura depende de la misma ventana de Poisson y se anula si no había discrepancia en la ventana. Así se aplica directamente (RespuestaTV) con una longitud aleatoria $1+P_b$. Al integrar en los relojes se obtiene (PresenciaTV), por los momentos del Poisson. El mismo argumento permite llevar los intervalos a puntos en el lado de la medida de presencia. Queda justificada la doble interpretación de $F_{\iota,\rho}$, pues ambos lados son límites de las correspondientes identidades en intervalos.

En particular $0\le F_{\iota,J}(b)\le C\min(b,\sqrt b)$, y por tanto $P_{\iota,J}^\circ(G>b)\le C b^{-1/2}$ para $b\ge1$. Esto excluye la brecha infinita y mejora la comparación local a
$$
        d_{\rm TV}(\operatorname{Ley}_{\iota,J_1}^\circ G,
                        \operatorname{Ley}_{\iota,J_2}^\circ G)
                              \le C\varepsilon^{\gamma/(1+\gamma)}.
 \tag{BrechaTV}
$$
Se usa la primera comparación hasta $b=\varepsilon^{-2\gamma/(1+\gamma)}$ para $\varepsilon\le1$, con las dos colas para la parte restante. Incluso se puede observar el bloque, o la historia de la fila, hasta incluir el siguiente punto, usando un símbolo de truncamiento en caso de que no haya llegado al horizonte de prueba.

Al pasar con $I=(\rho,\rho+\delta]$ a $\rho$ a cada $b\ge1$ fijo en (ColaPalmRelativa) y (PrimitivaRelativa) de [raíz §3](manuscrito_unidades.md#capitulo-204), resulta para $B=\sqrt{d_0/(\pi\chi)}$ con $d_0=1,c$ respectivamente y $\Lambda_b=\exp((\log(2+b))^{1/40})$
$$
 \begin{aligned}
     \lambda_\iota(\rho) P_{\iota,\rho}^\circ(G>b)
                           &=B b^{-1/2}(1+O(\Lambda_b^{-e})),\\
          F_{\iota,\rho}(b)&=2B\sqrt b\,(1+O(\Lambda_b^{-e})).
 \end{aligned}
 \tag{BrechaInfinita}
$$
La primera igualdad usa variación total a $b$ fijo, por lo que no requiere evitar los átomos de brecha entera. Las dos leyes de Palm a pendiente puntual tienen media de retorno infinita y el umbral de momentos exacto es $1/2$.

<a id="capitulo-217"></a>

## 217 · El término constante de la raíz y la transición de momentos

[Nota original](microscopico/mellin.md) · [Índice](#índice-de-la-demostración)

### 1. Una función con los dos extremos sustraídos

Usamos [intensidad](#capitulo-216), para espacio o tiempo en sus unidades físicas. Suprimimos el índice $\iota$ en $\lambda(J),F_J,P^\circ_J$. Tenemos $I=(\rho,\rho+\delta]$,
$$
       K=\sqrt{2\chi/d_0},\qquad B=\sqrt{d_0/(\pi\chi)}
                         =\sqrt{2/\pi}/K,\qquad H=K^2/\delta^2 ,
$$
con $d_0=1,c$ respectivamente. Escribimos $F_\delta=F_I$ y $F_0=F_\rho$ en esta nota. Ponemos
$$
 \begin{aligned}
    f_\delta(s)&=\delta^{-1}(1-S_0(s/H)),\qquad f_0(s)=2B\sqrt s,\\
    R_\delta(s)&=F_\delta(s)-f_\delta(s)+2B\sqrt s\,\mathbf1_{\{s<1\}},
                                                   \qquad \delta\ge0 .
 \end{aligned}
$$
La función $S_0$ es la cola de $UZ^2$ de [espera](manuscrito_saltos.md#capitulo-187), con $U$ uniforme y $Z$ normal estándar independientes. En particular $R_0(s)=F_0(s)$ para $s<1$. Tenemos con $\gamma>0$ suficientemente pequeño
$$
 \begin{aligned}
       |R_\delta(s)|&\le C
         \begin{cases}s,&0<s\le1,\\
           \sqrt s\,\Lambda_s^{-e},&s\ge1,\end{cases}\\
       |R_\delta(s)-R_0(s)|&\le C
         \begin{cases}s\delta^\gamma,&0<s\le1,\\
              \sqrt s\min(1,(\delta\sqrt s)^\gamma),&s\ge1.\end{cases}
 \end{aligned}
 \tag{DosRestos}
$$
En efecto se usan (PrimitivaRelativa), (PresenciaTV), (BrechaInfinita) y $|f_\delta(s)-2B\sqrt s|\le C\min(\sqrt s,\delta s)$ por (Cola) y Taylor en $\sqrt{s/H}$. A $s=1$ se admiten ambos mayorantes. Para cada $\delta>0$ fijo, $|R_\delta|$ está acotado por una exponencial decreciente en el infinito por las colas de las esperas ordinarias de [horizonte](manuscrito_paisaje.md#capitulo-33) y [transporte](manuscrito_paisaje.md#capitulo-34).

### 2. Fórmula exacta

Para $0<\Re z<1$, $h=z-1/2$ y $\delta>0$,
$$
 \begin{aligned}
      \lambda(I)\mathbb E_I^\circ G^z
       &= z(1-z)\int_0^\infty R_\delta(s)s^{z-2}\,ds
                     +\frac{B}{2}\big[(2H)^h\Gamma(h)-4z(1-z)/h\big].
 \end{aligned}
 \tag{Mellin}
$$
La singularidad en $h=0$ es removible. Se toma la potencia compleja sobre el logaritmo real de un número positivo, con $\Gamma$ la función gamma de Euler.

Primero, para $0<\Re z<1$ y $g>0$,
$$
                   g^z=z(1-z)\int_0^\infty\min(s,g)s^{z-2}ds
$$
por integración en los dos intervalos. Al integrar contra la ley multiplicada por la intensidad, se obtiene el mismo término con $F_\delta$ bajo la integral. La convergencia absoluta se comprueba con el exponente real, pues $F_\delta\le C s$ en cero y $F_\delta\le1/\delta$ en infinito. Cuando $\Re z>1/2$, se puede integrar por separado $f_\delta$ y el término de sustracción en cero. Para el primero usamos
$$
          f_\delta(s)=\frac1\delta\mathbb E\min(1,s/(H Z^2)).
$$
Se obtiene $\delta^{-1}H^{z-1}\mathbb E|Z|^{2z-2}=(B/2)(2H)^h\Gamma(h)$. El segundo da $-2B z(1-z)/h$. Por (DosRestos) y la cota exponencial a $\delta$ fijo la integral restante es holomorfa en toda la franja. La continuación analítica da (Mellin).

### 3. Expansión a orden medio

Hay $e'>0$ localmente uniforme tal que
$$
 \begin{aligned}
       \lambda(I)\mathbb E_I^\circ\sqrt G
            &=B\log(1/\delta)+C_\rho+O(\Lambda_H^{-e'}),\\
       C_\rho&=\frac B2\big(\log(2K^2)-\gamma_{\rm E}\big)
                       +\frac14\int_0^\infty R_0(s)s^{-3/2}\,ds .
 \end{aligned}
 \tag{ConstanteCritica}
$$
Aquí $\gamma_{\rm E}$ es la constante de Euler. La integral converge absolutamente por (DosRestos). Para la media sin la intensidad se divide la expansión por $\lambda(\rho)$ con el mismo tipo de resto, por (PalmLocal). La función $C_\rho$ es continua, localmente uniforme en el sentido del módulo de continuidad en cada compacto interior, por (PresenciaTV), la continuidad de $\chi,c$ y convergencia dominada en la integral.

En efecto $\Gamma(h)=1/h-\gamma_{\rm E}+O(h)$ y $4z(1-z)=1-4h^2$, lo cual da los términos explícitos en (Mellin). La integral con $R_\delta-R_0$ hasta $s=1$ cuesta $O(\delta^\gamma)$. Entre $1$ y $\sqrt H$ cuesta $O(H^{-\gamma/4})$ por el segundo mayorante de (DosRestos). Desde $\sqrt H$ en adelante se integra $C\Lambda_s^{-e}ds/s$ con resultado $O(\Lambda_H^{-e'})$ para $e'>0$ suficientemente pequeño. Se usó el cambio de variable $\log s$ y la cola de una exponencial de potencia $1/40$.

En particular se distinguieron el término del régimen de longitudes grandes, el logaritmo y la contribución de todas las escalas de la medida de salto a pendiente puntual. El valor de esta última se expresa por una integral de la probabilidad de presencia infinitesimal. No usamos renovación ni una fórmula explícita para la ley de los gradientes ordinarios.

### 4. Momentos a ambos lados de la transición

Para $z$ real fijo con $0<z<1/2$ se tiene
$$
       \lambda(I)\mathbb E_I^\circ G^z
                 =\lambda(\rho)\mathbb E_\rho^\circ G^z+O_z(\delta^{b_z})
$$
para cualquier $0<b_z<\min(\gamma,1-2z)$. Basta aplicar el comienzo de §2 a la diferencia de las dos primitivas en (PresenciaTV) e integrar la cota con exponente $b_z$ en lugar de $\gamma$. Para $1/2-\gamma/2<z<1/2$ el primer término de corrección se identifica,
$$
       \lambda(I)\mathbb E_I^\circ G^z
              =\lambda(\rho)\mathbb E_\rho^\circ G^z
               +\frac B2(2H)^h\Gamma(h)+O_z(H^h\Lambda_H^{-e_z}),
                 \qquad e_z>0 .
 \tag{Subcritico}
$$
La función gamma es negativa en ese rango. En efecto para $h<0$ el momento puntual es
$$
           z(1-z)\left[\int_0^\infty R_0(s)s^{z-2}ds-2B/h\right].
$$
Sustrayendo en (Mellin), estimamos la integral de la diferencia. Sea $0<\theta<1$ tal que $\gamma\theta/2+h>0$. Sobre $s\ge1$ interpolamos las cotas de (DosRestos), con potencia $\theta$ en la cota de diferencia y $1-\theta$ en la cota de suma. El tramo desde $1$ hasta $\sqrt H$ queda de orden $O_z(H^h H^{-(\gamma\theta/2+h)/2})$. Desde $\sqrt H$ hasta $H$ se obtiene $O_z(H^h\Lambda_H^{-e_z})$ por el factor $\Lambda_s^{-e(1-\theta)}$. Desde $H$ basta el mayorante de la suma, usando $h<0$. El intervalo inicial $s\le1$ cuesta $O(\delta^\gamma)$. Esto prueba (Subcritico). Para $z>1/2$ se aplica directamente (MomentoConTasa) de [espera](manuscrito_saltos.md#capitulo-187).

### 5. Acercarse al exponente crítico al variar la separación

Pongamos $L=\log H$ y $z=1/2+w/L$, con $w$ complejo en un compacto fijo. Localmente uniforme en ese compacto y en la pendiente se tiene
$$
 \begin{aligned}
    \lambda(I)\mathbb E_I^\circ G^z
       &= \frac B2 L \frac{e^w-1}{w}
           +\frac B2 e^w(\log 2-\gamma_{\rm E})\\
       &\hspace{1cm}+\frac14\int_0^\infty R_0(s)s^{-3/2}\,ds
                                          +O(L^{-1}),
 \end{aligned}
 \tag{VentanaMellin}
$$
con el valor uno para el cociente en cero. En el término explícito de (Mellin) basta Taylor con resto uniforme. En la integral hasta $s=H^2$ el factor $s^{w/L}$ está acotado en $1\le s\le H^2$ y sustituirlo por uno cuesta $O(L^{-1})$ por el primer momento logarítmico del mayorante de (DosRestos). Hasta uno se usa $|s^{w/L}-1|\le C L^{-1}|\log s|s^{-1/4}$ para $L$ grande. Desde $H^2$ la cota $|R_\delta(s)|\le C\delta^{-1}e^{-c_1s/H}$ se sigue de las colas exponenciales uniformes de la espera y de $S_0$ en el argumento $s/H$. Su integral ponderada es despreciable. Para $R_0$ en la fórmula final basta la cota integrable desde $H^2$ de §3. El cambio de $R_\delta$ por $R_0$ en el intervalo restante se hace como allí. Esto demuestra (VentanaMellin). Valen las mismas cotas para cada orden fijo de derivación en $w$, aplicando Cauchy en un compacto ampliado.

En particular bajo Palm por sitio o evento con sesgo adicional proporcional a $\sqrt G$, la variable $\log G/\log H$ converge en ley y en todos los momentos a la uniforme en $[0,1]$. En efecto el cociente de transformadas a $w$ y a cero converge a $(e^w-1)/w$ y usamos la convergencia de las funciones características y la de las derivadas. Este resultado es para un solo retorno sesgado. La afirmación de [raíz §1](manuscrito_unidades.md#capitulo-204) es para todas las brechas de una ventana grande con su propia normalización aleatoria.

<a id="capitulo-218"></a>

## 218 · La dinámica de una sola unidad y la respuesta a la pendiente

[Nota original](microscopico/una.md) · [Índice](#índice-de-la-demostración)

### 1. Eliminar todas las demás unidades

Trabajamos en la ley de [medida invariante](#capitulo-215), bien $\Pi_\rho$ o bien $\Pi_I$ con $I=(\rho_-,\rho_+]$. La unidad observada tiene número $k$ dentro del sitio cero y posición $X(t)$ tras la evolución conjunta. Formamos ahora **una sola configuración** $\xi$,
$$
          \xi_i=
          \begin{cases}
            \eta_i^+,&i<0,\\
            \eta_0^-+k-1,&i=0,\\
            \eta_i^-,&i>0.
          \end{cases}
$$
Denotamos por $\mathcal D_\rho$ o $\mathcal D_I$ la ley correspondiente. Acoplamos por los mismos relojes las configuraciones $\xi$ y $\xi+\mathbf e_0$, con $\mathbf e_j$ la unidad en el sitio $j$. La segunda tiene en cada tiempo exactamente una unidad más, situada en $X(t)$, y la ley de la primera vista desde ese sitio sigue siendo $\mathcal D_\rho$ o $\mathcal D_I$ respectivamente.
$$
                    \xi^{\rm arriba}(t)=\xi(t)+\mathbf e_{X(t)} .
 \tag{UnaUnidad}
$$
En particular se trata de una partícula de segunda clase en un entorno estacionario visto desde ella. Cuando suena el sitio de la unidad, ésta avanza una fila si y sólo si el gradiente de la primera configuración allí es no negativo, por la diferencia de los dos envíos. La velocidad media en $\mathcal D_\rho$ es $c=v'(\rho)$ y
$$
                      \mathbb P_{\mathcal D_\rho}\{\xi_0\ge0\}=c .
$$
El resultado se obtiene para una ley concreta del entorno. No se presupone que ésta sea la ley ordinaria.

En efecto tomamos niveles enteros de $h^-,h^+$ a tiempo cero y los propagamos. Si $D_i(t)=h_i^-(t)-h_i^+(t)$, las unidades de $i$ corresponden a los enteros en $(D_{i-1}(t),D_i(t)]$. Cada anillo en $i$ baja $D_i$ en la diferencia de envíos, así que estas etiquetas se mantienen por [infinita §2](#capitulo-215), incluyendo su orden dentro del sitio. Para la unidad inicial de número $k$ en cero la etiqueta es $K=D_{-1}(0)+k$ y se cumple
$$
                     D_i(t)<K\quad\Longleftrightarrow\quad i<X(t).
$$
Las alturas
$$
                 H^a(t)=\max(h^-(t),h^+(t)+a)
$$
evolucionan cada una con sus propios datos iniciales y los mismos relojes, porque la actualización de cada fila conserva máximos y traslaciones en altura. Se puede aplicar la identidad en el cono finito de cada observación. Por integralidad $H^K_i-H^{K-1}_i=\mathbf1_{\{i<X(t)\}}$. El gradiente de $H^{K-1}$ es exactamente la configuración indicada arriba con el sitio y número actuales. Esto prueba (UnaUnidad) y la afirmación de invariancia por [infinita §3](#capitulo-215). La identidad de probabilidad usa (VelocidadUnidad) y compensación.

### 2. Fórmula por incrementos de una unidad

Para un test acotado $F$ de los gradientes en un conjunto finito $A$ y cada $i$ escribimos
$\nabla_i F(\xi)=F(\xi+\mathbf e_i)-F(\xi)$.
Con $T_i$ la traslación que lleva cero a $i$,
$$
       \frac{d}{d\rho}\mathbb E_{\mu_\rho} F
               =\sum_{i\in A}\mathbb E_{\mathcal D_\rho}
                                          \nabla_i F(T_i\xi).
 \tag{RespuestaUnitaria}
$$
Con $\mathcal D_I$ en su lugar se obtiene la secante exacta entre los dos extremos de $I$. En efecto para cada par de configuraciones ordenadas se cambia la primera lista de valores menores en la segunda de valores mayores, aumentando los sitios de $A$ de izquierda a derecha, y dentro de cada uno de unidad en unidad. Cuando se suma el paso $k$ en el sitio $i$, el test ve los gradientes mayores a la izquierda y los menores a la derecha, y el valor $\eta_i^-+k-1$ en ese sitio antes de sumar la unidad. Telescopar e integrar en $\nu_\rho$ da (RespuestaUnitaria) por (MedidaSalto), traslación y (DerivadaBloque) de [respuesta](#capitulo-214). La misma prueba en $\nu_I$ da la secante.

En particular, para $k\in\mathbb Z$,
$$
      \mathbb P_{\mathcal D_\rho}(\xi_0=k)=
            \frac{d}{d\rho}\mathbb P_{\mu_\rho}(\eta_0>k)
$$
tomando el test de la semirrecta. Esto determina la marginal en el sitio de la unidad. Para un bloque mayor la suma sobre posiciones en (RespuestaUnitaria) no separa directamente la contribución de cada posición. No usamos esa fórmula como criterio de unicidad para todo el entorno.

<a id="capitulo-219"></a>

## 219 · Colas del entorno y de la posición de una unidad

[Nota original](microscopico/colas.md) · [Índice](#índice-de-la-demostración)

### 1. Las alturas bajo el sesgo

Para el par de [límite](#capitulo-213) con ley $\Pi_I$ o $\Pi_\rho$, anclamos ambas alturas en cero y las centramos cada una por su propia pendiente $r=\rho_\pm$ o $\rho$ respectivamente. Para cada una y todo entero $m\ge1$,
$$
    \mathbb P_{\rm u}\left\{\max_{|i|\le m}|h_i+r i|>u\sqrt m\right\}
          \le C\exp\{-d u\min(u,\sqrt m)\},\qquad u\ge1.
 \tag{ColaUnidad}
$$
Las constantes son locales uniformes como antes. En particular las dos configuraciones tienen las pendientes indicadas como densidades espaciales casi seguras en ambos semiejes. Esto usa la cota y Borel–Cantelli. Para la altura de $\xi$ de [una unidad](#capitulo-218), en la ley $\mathcal D_\rho$ se tiene el mismo control, por la representación como máximo o sumando el error en cero. En la ley $\mathcal D_I$ se usa pendiente $\rho_+$ en el semieje izquierdo y $\rho_-$ en el derecho, y se tiene el mismo control. En efecto, para $H^{K-1}$ el semieje derecho desde cero usa $h^-$ y en el izquierdo al reanclar hay además el desplazamiento $K-1-D_0\in[-\omega_0,0]$. Este error se acota por las dos diferencias iniciales de una fila y un término de deriva, todos controlados por la primera afirmación.

En la ley ordinaria el precio de la oscilación $>u\sqrt m$ de un perfil centrado en una ventana de tamaño $3m$ es $\le C e^{-d_0 u\min(u,\sqrt m)}$ por (Ventanas) de [coeficiente §2](manuscrito_equilibrio.md#capitulo-23). Escribamos $U=u\min(u,\sqrt m)$ y $z=\delta\sqrt m$. Para $\Pi_I$ promediamos la ubicación de la unidad en las filas $1,\ldots,m$ mediante la regla de [muestreo §1](#capitulo-205). Si la oscilación relativa al sitio marcado supera el umbral se requiere la oscilación ordinaria anterior sobre el intervalo de $-m$ a $2m$. Por (MasaCorta) y (EspP) la segunda norma de la masa en $(0,m]$ es $\le C\sqrt m(z+\sqrt z)$. Cauchy–Schwarz y división por $\delta m$ dan el mayorante
$$
                      C(1+z^{-1/2})e^{-d_0 U/2}.
$$
Esto sirve si $z\ge e^{-a U}$ para $a>0$ suficientemente chico.

En el resto, incluyendo la pendiente única, comparamos en el bloque de radio $m$ con un intervalo de igual extremo inferior e incremento $\delta'=e^{-aU}/\sqrt m$ en una ampliación interior. Basta $u$ grande para que quepa. Por (UnidadTV) el error es $\le C e^{-a\gamma U}$. La diferencia de centrados en las unidades del umbral sin el factor $u$ es $\le e^{-aU}$. Usamos el mayorante anterior en el nuevo intervalo al umbral $u/2$ y elegimos $a<d_0/8$. Esto prueba (ColaUnidad).

### 2. Desvío en el tiempo característico

Sea $T\ge1$, $R=T^{2/3}$, y supongamos $\delta T^{1/3}\le A$ con $A$ fijo, incluyendo la ley puntual con $\delta=0$. Centramos a $r_0$ en el intervalo o en la pendiente puntual y ponemos $c=v'(r_0)$. Para la unidad de (UnaUnidad),
$$
   \mathbb P_{\rm u}\{|X(T)-cT|\ge u R\}
             \le C_A e^{-d_A u^3}\quad(1\le u\le T^{1/3}),
 \tag{ColaPosicion}
$$
y para $u\ge T^{1/3}$ se tiene un mayorante $C_A e^{-d_A u R}$.

Probamos primero la cota a $u$ grande con $u\le d_2 T^{1/3}$ para un $d_2>0$ chico fijo. Usamos los dos perfiles verdaderos, reanclados individualmente, y las desigualdades de evaluación cruzada (Entre) de [transporte](manuscrito_paisaje.md#capitulo-34) con los niveles correspondientes a la numeración de §1 de [una unidad](#capitulo-218). Si hacia $j=\lfloor cT+u R/2\rfloor$ el origen de un ganador de $h^+$ es $\ge0$, entonces $D_j(T)\ge D_0(0)\ge K$ y $X(T)\le j$. Si hacia $j'=\lceil cT-u R/2\rceil$ el origen de un ganador de $h^-$ es $<0$, se tiene $D_{j'}(T)\le D_{-1}(0)<K$ y $X(T)>j'$. Basta localizar los dos orígenes.

Usamos $x=i/R$ y $y=(j-cT)/R$ o $(j'-cT)/R$ en las unidades de [entradas](#capitulo-208), con $y=\pm u/2+O(1/R)$. El premio centrado dividido por $\sqrt R$ hacia ese destino, para cualquier $x$, y el de la fila $x_0$ más próxima a $y$ satisfacen simultáneamente
$$
             P(x,y)\le C D^2-k D|x-y|,\qquad
                          P(x_0,y)\ge-C D^2
$$
salvo costo $C e^{-dD^3}$ por (TechoRecta) y (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) con coordenadas trasladadas a $x_0$ y factores fijos absorbidos. Tomamos $D=\epsilon u$ con $\epsilon>0$ pequeño fijo. Para cada $\theta>0$ fijo, con excepción $\le C_\theta e^{-d_\theta u^3}$, ambas entradas $F=(h_i+r_0 i)/\sqrt R$ satisfacen
$$
                       |F(x)|\le\theta u(u+|x|).
$$
En efecto en radio $m=\lceil 2^l u R\rceil$, $l\ge0$, aplicamos (ColaUnidad) con umbral proporcional a $\theta 2^l u^2\sqrt R$ en unidades físicas. El exponente es al menos $d_\theta 2^l u^3$ usando $u\le T^{1/3}$. Se suman las coronas y se absorbe la deriva de módulo $\le A|x|$ a $u$ grande.

Para orígenes con el signo prohibido, $|x-y|\ge u/3$ y $|x|\le|x-y|+u$. El término $k\epsilon u|x-y|$ supera la suma de los dos errores de techo y piso y las dos pérdidas de entrada, eligiendo primero $\epsilon$ chico según $C,k$ y después $\theta$ suficientemente chico según $\epsilon$. Así esos orígenes pierden contra $x_0$.

Para $d_2 T^{1/3}\le u\le 3 T^{1/3}$ se reduce el exponente en la cota al umbral $d_2 T^{1/3}$ y se absorbe el rango de $T$ acotado. Para $u\ge3T^{1/3}$ la etiqueta no retrocede y avanzar $uR$ requiere una cadena de marcas en filas sucesivas desde cero. Su probabilidad se acota por la cola de una Poisson de media $T$ al nivel $uR$. Esto da las dos conclusiones.

En particular para $p>0$ fijo y $T\ge1$ en ese régimen $\|X(T)-cT\|_p\le C_{p,A} T^{2/3}$. Desde cualquier tiempo anterior determinista la misma cota se cumple para el incremento por invariancia del entorno marcado, con la restricción de deriva aplicada a la longitud del incremento. En duraciones menores que uno basta el mayorante por una Poisson en la cuenta de avances.

<a id="capitulo-220"></a>

## 220 · La entrada a escala característica, incluso a pendiente única

[Nota original](microscopico/perfil.md) · [Índice](#índice-de-la-demostración)

### 1. El perfil acoplado en un intervalo creciente

Suponemos (CU) en un intervalo abierto de pendientes y fijamos un compacto interior para $r_0$. Sea $A<\infty$ fijo. En las unidades de [campo](manuscrito_campo.md#capitulo-156) ponemos
$$
 N=\tau T^{2/3},\qquad s=\sigma T^{1/3},\qquad
 \delta=2ls/N,\qquad \rho_\pm=r_0\pm\delta/2,\qquad 0\le l\le A.
$$
Empleamos $\Pi_I$ de [límite](#capitulo-213) para $I=(\rho_-,\rho_+]$ o $\Pi_{r_0}$ si $l=0$. Con $S=S_T$ de [escalas](manuscrito_campo.md#capitulo-161) y $b=S^{1/5000}$, hay un acoplamiento de la muestra completa, incluida la unidad, con $\mathcal P_l$ de [DosMitades](manuscrito_unidades.md#capitulo-196) en que
$$
 \begin{aligned}
       Y^\pm(j/N)&=(h_j^\pm-h^\pm_0+r_0 j)/s,\\
       Y^\circ(j/N)&=(H^{K-1}_j-H^{K-1}_0+r_0 j)/s,\\
       \mathbb P\left\{\|(Y^+,Y^-)-\mathcal P_l\|_{[-b,b]}
                   +\|Y^\circ-U_l\|_{[-b,b]}>S^{-e}\right\}
           &\le C_A S^{-e}.
 \end{aligned}
 \tag{EntradaUnidad}
$$
Para cada $T\ge T_0(K_0,A)$ con $K_0$ el compacto interior, y cada elección determinista de $r_0,l$ en ese rango, el acoplamiento puede depender de esos parámetros. El exponente $e>0$ y las cotas son uniformes. Se usa interpolación lineal de cada perfil y el máximo de las normas uniformes para parejas. La altura $H^{K-1}$ es la de [una unidad](#capitulo-218) en tiempo cero y
$$
       U_l(\pm u)=C_\pm(u)+2M_\pm(u),\qquad u\ge0,
$$
es el máximo de las componentes de $\mathcal P_l$ a cada lado. En particular, la entrada para la partícula de segunda clase tiene **dos** semiejes independientes en el límite. Los relojes futuros y el paisaje de comparación pueden sortearse en otro acoplamiento independiente.

### 2. Cuando el sesgo se controla por una comparación ordinaria

Primero sea $S^{-1/400}\le l\le A$. Tomemos la pareja $P$ con la misma fórmula de centrado que $(Y^+,Y^-)$ pero en ley ordinaria, y $P^*=(L,U)$ del horizonte de [reflejado §1](manuscrito_unidades.md#capitulo-191) con índices $-l/2,l/2$. Esa representación vale para todo $l>0$ por escala. En $[-b-2,b+2]$ ambas parejas se pueden acoplar con error uniforme $\le 3S^{-4}$ salvo fallo $\le C_A S^{-1/20}$. Es [ListaFuerte](manuscrito_campo.md#capitulo-162) a tiempo cero con los dos índices, más interpolación. Los incrementos de cada componente del horizonte marginal son brownianos de varianza dos con deriva acotada. El error de interpolar con paso $1/N$ es $\le S^{-4}$ salvo costo menor que cualquier potencia de $1/S$, por reflexión y unión. También podemos exigir que las oscilaciones de $P^*$ a distancia $2/S$ sean $\le S^{-1/3}$, cubriendo el intervalo por trozos de largo $4/S$.

Sea $w=\lfloor N\rfloor/N$. Para un test $\psi$ acotado Lipschitz de norma a lo sumo uno sobre parejas en $[-b,b]$, $D=P_2-P_1$ y $D^*=P^*_2-P^*_1$, se comparan
$$
 \begin{aligned}
      2lw\,\mathbb E_{\Pi_I}\psi(Y^+,Y^-)
        &=\mathbb E\sum_{j=1}^{\lfloor N\rfloor}
              \psi(\theta_{j/N} P)[D(j/N)-D((j-1)/N)],\\
      2lw\,\mathbb E\psi(\mathcal P_l)
        &=\mathbb E\int_{(0,w]}\psi(\theta_x P^*)\,dD^*(x).
 \end{aligned}
$$
Se usaron traslación de gradientes y (PalmBrowniano), con $\theta_x P(u)=P(x+u)-P(x)$. Los pesos totales $D(w),D^*(w)$ son no negativos y sus segundas normas son acotadas por $C_A$ por (EspP) y las marginales del horizonte. La pérdida sobre la excepción es $\le C_A S^{-1/40}$ por Cauchy–Schwarz. Fuera de ella partimos $(0,w]$ en $O(S)$ intervalos con puntas en la red de longitud $\le 2/S$. Usar en ambos tests el extremo derecho de cada intervalo en el perfil $P^*$ cuesta a lo sumo $C S^{-1/3}$ por el peso total. Cada diferencia de pesos del mismo intervalo es $\le 12 S^{-4}$. En consecuencia la distancia acotada Lipschitz entre las leyes de las parejas sesgadas es $\le C_A S^{-1/40}/l$.

### 3. Aproximación de la pendiente única

Para $l<S^{-1/400}$ aproximamos por $l'=S^{-1/400}$ en la misma pendiente central. En el bloque de radio $\lceil (b+1)N\rceil$ la distancia en variación total entre las muestras es $\le C S^{-\gamma/500}$ por (UnidadTV) pues la longitud de pendiente multiplicada por la raíz del radio es $\le C l'\sqrt b$. La lectura de alturas reancladas en los dos casos usa idéntico centrado. El cambio de $\mathcal P$ usando los mismos brownianos cuesta $\le 3b l'$. Esto prueba una cota $C_A S^{-e_0}$ de distancia acotada Lipschitz para algún $e_0>0$ en todo el rango.

Aplicando un corte Lipschitz a la distancia a cada cerrado, con transición de ancho $S^{-e_0/2}$, se obtiene distancia de Prokhorov $\le C_A S^{-e_0/2}$. El teorema de acoplamiento de Strassen en el espacio polaco de parejas y desintegración realizan la primera comparación, reduciendo el exponente si hace falta. Con ambas alturas ancladas en cero se tiene $-\omega_0\le K-1\le0$, y en los nodos del semieje positivo $Y^\circ=Y^-$ mientras en los estrictamente negativos $Y^\circ=Y^++(K-1)/s$. El máximo de $Y^+,Y^-$ usa $Y^+$ a la izquierda y $Y^-$ a la derecha, por orden de los gradientes. La norma de la diferencia con $Y^\circ$ también después de interpolar es $\le\omega_0/s$. Su cola al umbral $S^{-1}$ es menor que cualquier potencia de $1/S$ por [ColaUnidad](#capitulo-219) a radio uno. Esto da (EntradaUnidad).

<a id="capitulo-221"></a>

## 221 · Los dos máximos de la interfaz de competencia

[Nota original](microscopico/empate.md) · [Índice](#índice-de-la-demostración)

### 1. La interfaz

Usamos el perfil $U_l$ de [entrada](#capitulo-220) independiente de un paisaje dirigido $\mathcal L$, para $l\ge0$. Sea
$$
  F(x;y,t)=U_l(x)+\mathcal L(x,0;y,t),\qquad
  G_l(y,t)=\sup_{x\ge0}F(x;y,t)-\sup_{x\le0}F(x;y,t),\qquad t>0.
$$
Los dos supremos se alcanzan y son finitos. Casi seguramente para todo $t>0$ hay un único cero $\mathcal I_l(t)$ de $G_l(\cdot,t)$, con signos estrictamente negativo a su izquierda y estrictamente positivo a su derecha. La trayectoria de la interfaz $\mathcal I_l$ es continua, arranca de $\mathcal I_l(0)=0$ y, en todo intervalo compacto contenido en $(0,\infty)$, su ley es absolutamente continua respecto de la de una geodésica infinita vertical desde el origen.

En efecto $U_l$ es continuo y tiene crecimiento a lo sumo lineal por la ley fuerte de los brownianos. En particular es una condición inicial de [Rahman y Virág, §4 y proposición 4.9](https://arxiv.org/pdf/2112.06849#page=45), con punto interior cero. Este punto es casi seguramente no polar. Sumando a $U_l$ un browniano independiente de varianza dos, en el semieje positivo se domina la suma de ese browniano con $B_+-W_+-l\,\mathrm{id}$, que arranca de cero y toma valores positivos arbitrariamente cerca de cero casi seguramente. Lo mismo vale en el semieje negativo con las otras copias. Fubini da el criterio de la definición 4.8 para casi toda entrada, a la vez en las ventanas racionales y por restricción local en cualquier intervalo no trivial que contenga cero. Se aplican entonces los resultados de continuidad y unicidad de esa sección por condicionamiento en $U_l$, y el [teorema 4.19](https://arxiv.org/pdf/2112.06849#page=55) para la continuidad absoluta. El signo corresponde al máximo derecho menos el izquierdo y la monotonía en $y$ es la desigualdad de Monge.

Por escala del paisaje y de los cuatro brownianos, para todo $a>0$,
$$
         (\mathcal I_l(at))_{t\ge0}\ \stackrel{\rm ley}=
                 (a^{2/3}\mathcal I_{l a^{1/3}}(t))_{t\ge0}.
 \tag{EscalaInterfaz}
$$
En particular $l=0$ da autosimilitud de índice $2/3$. La reflexión de la recta intercambia las dos copias independientes y preserva la ley del paisaje por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). Así la trayectoria es simétrica en ley.

### 2. Densidad acotada de la diferencia de valores

Para todo $A<\infty$, $t>0$, $l\ge0$ con $l t^{1/3}\le A$, y cualesquiera $y,a\in\mathbb R$, $h>0$, se tiene
$$
                  \mathbb P\{G_l(y,t)\in[a,a+h]\}
                             \le C_A h t^{-1/3}.
 \tag{Empate}
$$
La uniformidad incluye las posiciones $y$ arbitrarias. Reducimos por escala a $t=1$.

Retiramos de $F$ el término $2M_\pm(|x|)$ en cada semieje. Se obtiene
$$
        F_0(x)=B(x)-W(x)-l|x|+\mathcal L(x,0;y,1),
$$
con $B,W$ bilaterales estándar independientes, independientes también de la última sección, de ley Airy parabólica trasladada. Si $F$ tiene en ambos semiejes sendos máximos a distancia $\le 2r$ de cero, $F_0$ tiene un máximo global en $[-2r,2r]$. En efecto en cada semieje, al alejarse más allá de uno de esos máximos se resta al menos lo restado en él. Por (LugarAiry) de [máximo de sumas](manuscrito_aire.md#capitulo-123) la probabilidad de este evento $E_r$ de dos máximos es por tanto $\le C_A r$ para $0<r\le1$. Allí los desplazamientos de las curvas se suponían acotados, pero aquí hay una sola curva. Trasladamos $x$ por $y$, reanclamos los incrementos brownianos y usamos el control uniforme en la posición del intervalo, con término determinista de constante Lipschitz $l$. Esto prueba la cota sin restricción sobre $y$.

Salvo un evento nulo por este argumento, al menos uno de los dos semiejes tiene un máximo a distancia positiva. Cubrimos los casos con los dos lados como lado elegido y los radios $r=2^{-k}$, $k\ge1$, donde en el lado elegido hay un máximo a distancia en $[r,2r]$ y en el otro a distancia $\le2r$. Agregamos el caso $r=1$ en que en el lado elegido hay un máximo a distancia $\ge1$, sin condición sobre el otro. Para este último caso reemplazamos $E_1$ por el espacio entero en lo que sigue.

En un caso dado levantamos el browniano $B_\pm(u)$ del lado elegido por $q\min(u/r,1)$ para $0\le q\le\sqrt r$. El máximo de ese lado sube exactamente $q$ y el máximo señalado sigue siendo máximo. El otro lado no cambia. La densidad de la ley levantada respecto de la original es
$$
                      \exp(q B_\pm(r)/r-q^2/(2r))
                      \le \exp(|B_\pm(r)|/\sqrt r).
$$
Esto se lee desplazando el valor gaussiano en $r$ y conservando el puente centrado anterior y los incrementos posteriores. Así la probabilidad del caso dado con la condición en (Empate) es a lo sumo
$$
  \mathbb E\left[e^{|B_\pm(r)|/\sqrt r}\mathbf1_{E_r}
          \mathbf1_{\{G_l(y,1)\in [a,a+h]\pm q\}}\right].
$$
El signo es el del lado elegido. Promediando en $q$ el último indicador contribuye a lo sumo $h/\sqrt r$. Hölder con exponente cuatro para la exponencial da una cota $C_A h r^{1/4}$. La suma sobre lados y radios prueba (Empate). Se conserva así el orden lineal en $h$ incluso cuando ambos máximos se aproximan a la frontera.

<a id="capitulo-222"></a>

## 222 · Límite de la trayectoria de la segunda clase

[Nota original](microscopico/trayectoria.md) · [Índice](#índice-de-la-demostración)

### 1. Enunciado

En las condiciones de [entrada](#capitulo-220), $X$ es la etiqueta de (UnaUnidad) y
$$
                  Z_T(t)=\frac{X(Tt)-cTt}{N},\qquad c=v'(r_0).
$$
Para cada $0\le l\le A$, $B\ge1$ fijo y $T$ suficientemente grande, con $S=S_T$ de (EntradaUnidad), se pueden realizar conjuntamente $Z_T$ y la interfaz $\mathcal I_l$ de [empate](#capitulo-221) de modo que para algún $\beta>0$
$$
    \boxed{\displaystyle
      \mathbb P\left\{\sup_{0\le t\le B}|Z_T(t)-\mathcal I_l(t)|
                            >S^{-\beta}\right\}\le C_{A,B} S^{-\beta}.}
 \tag{SegundaClase}
$$
La tasa es local uniforme en la pendiente. Se usa la trayectoria cruda, continua por la derecha. En el mismo acoplamiento la norma $L^p$ del error uniforme es $\le C_{p,A,B} S^{-\beta_p}$ para cada $p>0$ y algún $\beta_p>0$.

La interfaz límite tiene incrementos estacionarios como proceso, es centrada y
$$
     \mathbb P\{|\mathcal I_l(t)|>u t^{2/3}\}\le C_A e^{-d_A u^3}
          \qquad(t>0,\ l t^{1/3}\le A,\ u\ge1).
 \tag{ColaInterfaz}
$$
Cuando $l=0$ la ley es no gaussiana y
$$
  \mathbb E\, \mathcal I_0(s)\mathcal I_0(t)
         =\tfrac12\mathbb E\,\mathcal I_0(1)^2\,
                 (s^{4/3}+t^{4/3}-|s-t|^{4/3}).
 \tag{CovarianzaInterfaz}
$$
Se trata de una partícula en la ley $\mathcal D_{r_0}$ o $\mathcal D_I$, que incorpora el sesgo inicial por unidad. Para $l=0$ se parte ya de la ley límite microscópica de [límite](#capitulo-213).

### 2. Lectura de los signos

Para $j=\lfloor cTt+Ny\rfloor$, ponemos
$$
       V_T(i,j)=H_i^{K-1}(0)+H_{0,Tt}(i,j),
$$
con $-\infty$ en fallo de acceso. Por [una unidad](#capitulo-218), al aumentar las alturas iniciales en uno exactamente para $i<0$, la altura final en $j$ aumenta en $\mathbf1_{\{X(Tt)>j\}}$. Como todos los valores finitos son enteros, resulta
$$
     Z_T(t)>y\quad\Longleftrightarrow\quad
       \sup_{i<0}V_T(i,j)\ \ge\ \sup_{i\ge0}V_T(i,j).
 \tag{SignoDiscreto}
$$
Se incluye por tanto en el evento el empate de los óptimos desde ambas zonas. En el paisaje $\mathcal I_l(t)>y$ equivale a $G_l(y,t)<0$.

Tomamos el acoplamiento de (EntradaUnidad) y, de forma independiente, (PaisajeConTasa) de [campo](manuscrito_campo.md#capitulo-156) para la evolución futura. Podemos usar $S$ en la cota de campo reduciendo su constante en el exponente. Sea $Q=S^\zeta$ con $\zeta>0$ suficientemente pequeño. En cada tiempo determinista $1/Q\le t\le B$ y $|y|\le Q$ recortaremos los dos máximos de cada ley a $|x|\le Q^5$, con $x=i/N$ en la ley discreta.

En efecto (TechoRecta) y (PisoCaja) de [techos](manuscrito_aire.md#capitulo-118) a escala $Tt$, o $t$ en el paisaje, con $D=C_B Q^2$, dan en unidades de altura $s$ de (EntradaUnidad) o unitarias del paisaje
$$
           P(x;y)\le C'_B Q^4-d_B Q^2 |x|,\qquad
           P(x_0;y)\ge-C'_B Q^4\quad(|x_0|\le 1/N).
$$
Se escribe $P$ para el precio centrado. Los argumentos en las unidades de la duración son $x/t^{2/3}, y/t^{2/3}$ con redondeo de salida de a lo sumo una fila en OSBD, y el precio se multiplica por $t^{1/3}$. Así el término positivo de salida es a lo sumo $C_B Q^{3+1/3}$ y el factor de penalización es proporcional a $Q^2 t^{-1/3}$. El piso incluye acceso, en particular desde $-1$ y $0$. El fallo es $\le C_B e^{-d_B Q^6}$, con las restricciones de duración satisfechas por $Q=T^{o(1)}$.

Además $|Y^\circ(x)|,|U_l(x)|\le C_A Q(1+|x|)$ en toda la recta salvo costo $\le C_A e^{-d_A Q^2}$. Para OSBD usamos (ColaUnidad) en radios $\lceil 2^m N\rceil$, $m\ge0$, a umbrales $Q2^m s$ en unidades físicas, sumando sobre ellos y absorbiendo el cambio de centrado. Para el límite usamos reflexión en los cuatro brownianos en los mismos radios reescalados. Esto justifica el recorte para el mejor valor restringido a cada lado.

En el recorte aplicamos (EntradaUnidad) y el acoplamiento del campo, eligiendo $Q^5+1\le b$ con el $b$ de esa nota. En las lecturas crudas $i=\lfloor Nx\rfloor$ se puede usar todo $x<0$ para el primer lado y $x\ge0$ para el segundo, extendiendo si hace falta el recorte en una celda. En la referencia el supremo sobre $x<0$ incluye por continuidad el valor límite en cero. El costo de comparar la entrada en $x$ y $\lfloor Nx\rfloor/N$ en la referencia es $\le S^{-1}$ salvo costo menor que toda potencia de $1/S$ por reflexión sobre la red, también para los incrementos del máximo corrido. Por tanto, salvo las excepciones descritas, en cada lado el máximo discreto tras restar $H^{K-1}_0(0)+Tt v(r_0)-r_0 j$ y dividir por $s$ difiere del correspondiente supremo continuo en $\le C S^{-e}$, tomando $0<e<1$ suficientemente pequeño. Se aplicó el acoplamiento donde hay acceso. En particular el uso de $H^+$ en el campo no modifica (SignoDiscreto).

### 3. Comparación en la malla

Por (Empate) en cada consulta la probabilidad de $|G_l(y,t)|\le C' S^{-e}$ es $\le C_{A,B}Q^{1/3}S^{-e}$. Así podemos comparar los signos simultáneamente en una malla de $O_B(Q)$ tiempos en $[1/Q,B]$ y de paso $\le 1/Q$ en posiciones desde $-Q$ hasta $Q$ con $O(Q^2)$ puntos. Basta tomar $\zeta<e/10$ y $\zeta<1/30000$. La unión de todas las excepciones cuesta $\le C Q^{-2}$. Por (ColaPosicion) de [colas](#capitulo-219) aplicada a las duraciones $Tt$, salvo costo $\le C Q e^{-d Q^3}$ todos los valores discretos quedan en $[-Q/2,Q/2]$. En efecto el umbral en unidades de la duración es comparable a $Q t^{-2/3}$ y está dentro del rango cúbico para $T$ grande. Por monotonía la diferencia de posiciones en los tiempos de la malla es $\le 1/Q$.

Se puede incluir en esa malla cualquier lista fija de tiempos positivos. Para $l$ fijo, esto da convergencia de distribuciones finito dimensionales. El proceso $Z_T$ tiene incrementos estacionarios por [infinita §3](#capitulo-215), la independencia de los relojes posteriores y traslación, también para intervalos de pendientes dependientes de $T$. Esa propiedad pasa a la referencia. En $t=1$ pasa (ColaPosicion) por la desigualdad de abiertos, y por (EscalaInterfaz) se obtiene (ColaInterfaz). La simetría entonces da media cero. A $l=0$ la varianza a tiempo uno es positiva pues por (Empate) y simetría hay probabilidad $1/2$ de cada signo. La cola cúbica excluye una normal no degenerada. La escala y la estacionariedad de incrementos dan (CovarianzaInterfaz).

### 4. De la malla a la trayectoria

Sea $\widehat Z_T$ la interpolación en los tiempos $k/T$. Por (ColaPosicion), para $p\ge1$ fijo
$$
     \|\widehat Z_T(t)-\widehat Z_T(v)\|_p+
     \|\mathcal I_l(t)-\mathcal I_l(v)\|_p
                   \le C_{p,A,B}|t-v|^{2/3},\qquad v,t\in[0,B].
$$
Para la primera se usan los incrementos entre nodos, que satisfacen el control de deriva en duración $\le T(B+1)$, y la interpolación. Dentro de una sola celda el factor lineal $T|t-v|\le1$ se puede elevar a $2/3$, y basta descomponer cualquier incremento en dos partes de celda y un tramo entre nodos. Para la segunda se usan los resultados de §3.

Ambos seminormas Hölder de orden $1/2$ tienen por tanto todas las normas finitas uniformes. Para $p>6$ basta sumar sobre $m\ge0$ la norma $p$ del mayor incremento diádico de paso $B2^{-m}$ multiplicada por $2^{m/2}$, que es $\le C_{p,A,B} 2^{m(1/p-1/6)}$. La suma domina el seminorma salvo factor fijo por encadenamiento. Además
$$
       \left\|\sup_{0\le t\le B}|Z_T(t)-\widehat Z_T(t)|\right\|_p
                           \le C_{p,A,B}\log(2+T)/N
$$
por el máximo de las cuentas de avances en intervalos físicos unitarios, dominadas marginalmente por una Poisson de media uno, usando unión y cola exponencial.

Tomamos los tiempos del §3 con paso a lo sumo $1/Q$ incluyendo los extremos y agregamos cero. Salvo costo $\le C Q^{-2}$ ambos módulos a esa distancia y la diferencia con la interpolación cuestan a lo sumo $Q^{-1/4}$ cada uno, por los controles anteriores y Markov con $p$ suficientemente grande. Esto da (SegundaClase). Los mismos controles dan momentos de todo orden del supremo de cada proceso. Aplicando Cauchy–Schwarz en el fallo se obtiene la conclusión de norma $L^p$.

<a id="capitulo-223"></a>

## 223 · Transporte de niveles en el paisaje dirigido

[Nota original](microscopico/transportar.md) · [Índice](#índice-de-la-demostración)

### 1. Un entorno invariante de la interfaz

Esta demostración es puramente continua. Para $l\ge0$ tomemos $P=(P_1,P_2)=\mathcal P_l$ de [DosMitades](manuscrito_unidades.md#capitulo-196) y un paisaje independiente. Sean
$$
     P_{i,t}(y)=\sup_x(P_i(x)+\mathcal L(x,0;y,t))
                                     \qquad(i=1,2,\ t>0).
$$
En $t=0$ usamos las dos entradas. Sea $\mathcal I_l(t)$ la interfaz con entrada $\max(P_1,P_2)$ desde cero y
$$
                     K_l(t)=\max_{i=1,2}P_{i,t}(\mathcal I_l(t)).
$$
A cada tiempo determinista $t\ge0$, casi seguramente
$$
 \begin{gathered}
      P_{1,t}(\mathcal I_l(t))=P_{2,t}(\mathcal I_l(t))=K_l(t),\\
   \big(P_{i,t}(\mathcal I_l(t)+\cdot)-K_l(t)\big)_{i=1,2}
                              \ \stackrel{\rm ley}=\ \mathcal P_l .
 \end{gathered}
 \tag{EntornoInterfaz}
$$
Además la pareja de trayectorias $(\mathcal I_l,K_l)$ tiene incrementos estacionarios. Los paisajes posteriores a cada tiempo determinista, trasladados por la posición de la interfaz, mantienen su ley y son independientes del entorno actual. Este último enunciado usa independencia de incrementos del paisaje y su invariancia por traslación. No afirma independencia del entorno actual y la historia de la interfaz.

### 2. Etiquetar los niveles ordinarios

Para $l>0$ partimos del par ordinario $(L_0,U_0)$ del horizonte, en índices $-l/2,l/2$ como en [reflejado](manuscrito_unidades.md#capitulo-191). Usamos en su evolución $L_t,U_t$ la misma fórmula que en §1, sin reanclar. Por [Busani, Seppäläinen y Sorensen, teorema 2.1](https://arxiv.org/pdf/2203.13242#page=7), la pareja reanclada en cero en cada tiempo determinista tiene la ley inicial. En particular
$$
                  D_t(x)=U_t(x)-L_t(x)
$$
es continua no decreciente y sobreyectiva, pues $D_t(x)/x\to2l$ en ambos infinitos por las marginales brownianas con deriva. Usamos sólo una lista finita de tiempos, que puede incluir el cero. Para Lebesgue casi todo $q\in\mathbb R$ hay una única posición $x_t(q)$ donde $D_t=q$ a cada uno de esos tiempos. Las excepciones son numerables por los intervalos abiertos de constancia. Una versión medible es el inverso por izquierda.

La imagen de $dq$ por $x_t$ es $dD_t$. Por tanto para cualquier test acotado medible $\psi$ de una pareja reanclada y cualquier intervalo determinista $E$ acotado,
$$
  \mathbb E\int_{\{x_t(q)\in E\}}
          \psi(\theta_{x_t(q)} L_t,\theta_{x_t(q)} U_t)\,dq
                  =2l|E|\,\mathbb E\psi(\mathcal P_l).
 \tag{CampbellContinuo}
$$
Se aplicó (PalmBrowniano) de [Palm browniano](manuscrito_unidades.md#capitulo-196), que se extiende de tests continuos en compactos por determinación de medidas finitas en $C_{\rm loc}(\mathbb R)^2$.

Fijemos $a<b$ en la lista. Para el nivel $q$ la altura combinada $H_s^q=\max(L_s+q,U_s)$ se propaga por el mismo paisaje por composición. En $a$ la entrada a la izquierda estricta de $x_a(q)$ usa $L_a+q$ estrictamente y a la derecha $U_a$ estrictamente. Las dos coinciden en $x_a(q)$. En tiempo $b$, a la izquierda de $x_b(q)$ se tiene $L_b+q>U_b$. Ningún ganador del máximo conjunto allí puede partir en $[x_a(q),\infty)$, pues entonces $U_b$ lograría el máximo. A la derecha sucede lo simétrico. En $x_b(q)$ los ganadores de $L_b+q$ y $U_b$ están respectivamente en los semiejes izquierdo y derecho cerrados desde $x_a(q)$, por el mismo argumento de estricta derrota del componente inapropiado. Todos estos máximos se alcanzan por la penalización parabólica y crecimiento lineal de las entradas en $a$. Por consiguiente la interfaz desde $x_a(q)$ a tiempo $a$ se encuentra en $x_b(q)$ a tiempo $b$, y el precio allí es
$$
                h_b(q)=L_b(x_b(q))+q=U_b(x_b(q)).
$$
El incremento de ese precio se calcula con las dos entradas reancladas por su valor común y el paisaje futuro. Esta identificación de los signos no exige unicidad simultánea de interfaces para todo nivel aleatorio.

### 3. Transportar la medida de los niveles

Consideramos en el espacio aumentado por $q$ la medida de la muestra ordinaria por $dq$. Para cada nivel hay una lista de posiciones, precios y parejas reancladas. La medida de la lista de posiciones con marcas dadas por parejas reancladas y diferencias de precios es invariante por traslación espacial común de las posiciones. En efecto al tomar como nuevo origen $r$ se traslada el paisaje, se restan los valores iniciales $L_0(r),U_0(r)$ de cada perfil correspondiente y se cambia el nivel a $q-D_0(r)$. Esto preserva las diferencias de precios, todos ellos cambiados por la misma constante $-U_0(r)$. La ley inicial se conserva por estacionariedad de incrementos de la pareja y el cambio de nivel preserva Lebesgue para cada muestra.

Para cualquier marca no negativa acotada e invariante por esa traslación, la integral con restricción $x_0(q)\in[0,1)$ coincide con la integral con restricción $x_t(q)\in[0,1)$. Basta en la primera dividir $x_t(q)$ en $[k,k+1)$, trasladar cada término por $-k$ y sumar en $k\in\mathbb Z$. Por (CampbellContinuo) ambas masas sin marca son $2l$. Con la primera restricción, tras dividir por $2l$, el entorno inicial visto desde $x_0(q)$ tiene ley $\mathcal P_l$ y el paisaje futuro trasladado tiene ley ordinaria independiente. Por §2 la evolución reanclada se lee desde estas entradas como en §1, con las posiciones relativas $x_t(q)-x_0(q)$ y los precios relativos $h_t(q)-h_0(q)$.

Para el entorno en $t$ la segunda restricción y (CampbellContinuo) dan entonces (EntornoInterfaz). Tomando como marca un test de posiciones y precios relativos desde ese $t$ en los tiempos posteriores, la segunda restricción vuelve a dar el entorno con ley $\mathcal P_l$ y el paisaje posterior independiente. Esto prueba la estacionariedad de incrementos en distribuciones finito dimensionales.

### 4. Paso al parámetro nulo

Usamos los mismos cuatro brownianos y el mismo paisaje para una sucesión $l_n\downarrow0$ y para $l=0$. Las dos entradas convergen uniformemente en compactos y están acotadas en módulo por una misma función aleatoria de crecimiento lineal. En cada lista finita de tiempos positivos y cada compacto de destinos convergen por tanto uniformemente los valores propagados de las dos componentes y los dos supremos restringidos a semiejes de la entrada combinada. Esto se sigue restringiendo los orígenes a un mismo compacto aleatorio por el [corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59). La continuidad de la sección y la penalización cuadrática garantizan también la continuidad en el destino.

Los ceros convergen en cada tiempo de la lista por los signos estrictos a ambos lados del único cero límite, como en [empate §1](#capitulo-221), argumento que no utiliza (CU). Así convergen los precios en ellos y los perfiles reanclados en compactos. Se deducen (EntornoInterfaz) y la estacionariedad de incrementos también para $l=0$. La continuidad de $K_l$ a tiempos positivos sigue por la misma localización en compactos de tiempos separados de cero. En cero vale también, pues para $y\to0$, $t\downarrow0$ la evolución desde cualquier entrada continua aquí usada converge a su valor inicial en cero. En efecto el piso diagonal desde $y$ y los techos con la parábola del corolario 10.7 dan error $o(1)$ en compactos de orígenes para el paisaje corregido y, fuera de ellos, permiten absorber la entrada lineal con el término $-(x-y)^2/t$. Por continuidad se extiende a toda la trayectoria lo probado en listas finitas.

<a id="capitulo-224"></a>

## 224 · La ley de la interfaz y la tangente de una geodésica

[Nota original](microscopico/tangente.md) · [Índice](#índice-de-la-demostración)

### 1. Identidad en ley de trayectorias

Se puede utilizar la estacionariedad ya probada bajo (CU) y también su [demostración en el continuo](#capitulo-223) sin esa hipótesis.

Sea $\Gamma$ la geodésica en un paisaje dirigido independiente entre las dos entradas, de tiempo cero y uno respectivamente,
$$
                     B-R,\qquad -B-R .
$$
Aquí $B$ es un browniano estándar bilateral y $R$ un Bessel de dimensión tres bilateral, de mitades independientes desde cero, independiente de $B$. La curva maximiza la suma del precio de la primera entrada en su partida, su peso y el de la segunda entrada en su llegada. Entonces, como leyes sobre $C[0,1]$,
$$
       \boxed{\displaystyle
         (\mathcal I_0(s))_{0\le s\le1}
            \ \stackrel{\rm ley}=\ 
                (\Gamma(s)-\Gamma(0))_{0\le s\le1}.}
 \tag{Tangente}
$$
En particular ésta es la ley en (SegundaClase) a pendiente única. En la definición de $\Gamma$ las dos entradas comparten $B,R$. La identidad se refiere a la trayectoria recentrada, sin identificar los dos paisajes subyacentes.

Usamos la existencia y unicidad de $\Gamma$ y los [teoremas 1.1 y 7.4 de Dauvergne, Sarkar y Virág](https://arxiv.org/pdf/2010.12994#page=3). Para una curva $g$ pongamos
$$
          D_{u,h}g(s)=\frac{g(u+hs)-g(u)}{h^{2/3}},
                   \qquad 0\le s\le1.
$$
En la geodésica de $(0,0)$ a $(0,1)$, para cada lista finita de tiempos interiores distintos $u_i$, las trayectorias $D_{u_i,h}g$ convergen en ley cuando $h\downarrow0$ a copias independientes de $\Gamma-\Gamma(0)$. En efecto se toma $\epsilon=h^{1/3}$ en el [teorema 7.4](https://arxiv.org/pdf/2010.12994#page=29) y se resta el primer valor de cada curva. Se cancela así la posición auxiliar de centrado del teorema. Lo mismo vale para cualquier geodésica entre dos puntos deterministas, por escala y simetría de cizalla del paisaje. El desplazamiento de una recta de velocidad fija en el cociente es $O(h^{1/3})$.

### 2. Pasaje mediante un promedio en el tiempo

Fijemos $d_1<\cdots<d_k$ constantes no negativas y $0<a<b$ fijos. Para una función continua acotada $\Phi$ de $k$ trayectorias en $C[0,1]$, se tiene
$$
      \frac1{b-a}\int_a^b
          \Phi\big((D_{u+d_i,h}g)_{1\le i\le k}\big)\,du
          \ \longrightarrow\ m_\Phi
 \tag{PromedioTangente}
$$
en probabilidad, donde $m_\Phi$ es la esperanza en $k$ copias independientes de $\Gamma-\Gamma(0)$. Vale primero para $g$ geodésica de puntas deterministas que abarque en el interior $[a,b+d_k]$. La esperanza converge por §1 y convergencia dominada. Al elevar al cuadrado hay dos tiempos de integración $u,v$. Salvo en una unión finita de rectas, los $2k$ tiempos de evaluación son distintos. Aplicamos de nuevo §1 para obtener convergencia en segunda media.

Vale después para $g$ geodésica vertical infinita desde el origen. En un intervalo compacto contenido en $(0,\infty)$ que abarque en su interior a $[a,b+d_k]$, esta geodésica coincide con una de una familia numerable de geodésicas entre puntos racionales cuyas duraciones contienen ese compacto en su interior. Basta aplicar [Dauvergne, lema 3.3.1](https://arxiv.org/pdf/2302.07802#page=25) a una restricción algo más larga. Con probabilidad arbitrariamente grande basta alguna de una lista finita fija por continuidad creciente de probabilidades. Una unión finita transfiere la convergencia en probabilidad.

Finalmente vale para $g=\mathcal I_l$ con cada $l\ge0$ fijo. Esto se sigue de la continuidad absoluta en un compacto de tiempos como el anterior, comprobada en [empate §1](#capitulo-221). La convergencia en probabilidad de una sucesión de funcionales a una constante pasa por continuidad absoluta sin necesidad de acotar la derivada de Radon–Nikodym.

Tomamos $k=1,d_1=0$ y $g=\mathcal I_0$. Por estacionariedad de los incrementos de [transporte de niveles](#capitulo-223) y (EscalaInterfaz) de [empate](#capitulo-221) la esperanza de la expresión de la izquierda es exactamente $\mathbb E\Phi(\mathcal I_0|_{[0,1]})$ para cada $h>0$. El promedio está acotado, por lo que esa esperanza es $m_\Phi$. Esto prueba (Tangente).

### 3. Mezcla y reversibilidad de incrementos

En particular para cualesquiera $0\le d_1<\cdots<d_k$ fijos, cuando $n\to\infty$ por valores reales,
$$
      \big((\mathcal I_0(nd_i+s)-\mathcal I_0(nd_i))_{0\le s\le1}
                                                   \big)_{i=1}^k
             \ \Longrightarrow\
              (\mathcal I_0^{(i)}|_{[0,1]})_{i=1}^k
 \tag{SepararTangentes}
$$
para copias independientes de la interfaz. Basta el mismo cálculo de esperanza en (PromedioTangente) con $h=1/n$. Vale también para trayectorias en intervalos de longitud fija arbitraria por escala. A dos tiempos se obtiene mezcla de los desplazamientos de los incrementos. En efecto se prueba primero para dos funciones continuas acotadas de ventanas de longitud fija. Para funciones medibles acotadas de los incrementos de toda la semirrecta se aproxima en primera media por tales funciones con la misma cota de módulo, usando generación por tiempos racionales y regularidad de las leyes. Por estacionariedad el error no depende del desplazamiento. La afirmación es mezcla en el sentido ergódico para cada pareja de tests fijos.

Además $\Gamma(1-s)$ tiene la ley de $\Gamma(s)$ como proceso. Al invertir el tiempo se intercambian las entradas, operación que equivale a cambiar $B$ por $-B$, y la ley del paisaje invertido con intercambio de las dos puntas se conserva por [Dauvergne y Virág, proposición 14.1](https://arxiv.org/pdf/2104.08210#page=108). La simetría espacial y (Tangente) dan por tanto
$$
        (\mathcal I_0(b)-\mathcal I_0(b-s))_{0\le s\le b}
                   \ \stackrel{\rm ley}=\ 
                         (\mathcal I_0(s))_{0\le s\le b}
                       \qquad(b>0)
$$
usando nuevamente escala.

<a id="capitulo-225"></a>

## 225 · Recortar la interfaz para todo el intervalo desde cero

[Nota original](microscopico/localizar.md) · [Índice](#índice-de-la-demostración)

### 1. Una recta adicional

En la notación de [empate](#capitulo-221) usamos en $[0,1]$ la entrada $U_l(x)+2z x$, con $z\in\mathbb R$. Se admite también $l\in\mathbb R$ en la fórmula de [entrada](#capitulo-220). La definición de interfaz sigue siendo válida por la misma verificación en §1 de [empate](#capitulo-221). Escribimos $J_{l,z}$ para la trayectoria resultante y $\mathbb Q_{l,z}$ para su ley en $C[0,1]$. Para $l\ge0$ se tiene
$$
           (J_{l,z}(t))_{0\le t\le1}
                 \ \stackrel{\rm ley}=\ 
             (\mathcal I_l(t)-zt)_{0\le t\le1}.
 \tag{InclinacionInterfaz}
$$
En efecto al evaluar en $y-zt$ el término parabólico del paisaje es
$$
      -(y-zt-x)^2/t=-(y-x)^2/t+2z(y-x)-z^2 t.
$$
Se cancela $2zx$ y se suma una misma constante a ambos valores. La parte corregida por la parábola tiene invariancia conjunta ante la cizalla de velocidad $-z$ por [Dauvergne, Ortmann y Virág, lema 10.2](https://arxiv.org/pdf/1812.00309#page=54), preservando la independencia de la entrada.

### 2. Control simultáneo de las diagonales

Para cada $y$ determinista y $u\ge1$, salvo probabilidad $\le C e^{-d u^{3/2}}$, a todo $t\in(0,1)$ se tiene
$$
       \mathcal L(y,0;y,t)\ge-u,\qquad
                    \mathcal L(y,t;y,1)\ge-u.
 \tag{Diagonal}
$$
Esto incluye la duración uno y, tomando precio diagonal nulo a duración cero, los extremos. A cada intervalo diádico de generación $k\ge0$ le imponemos un piso $-a u 2^{-k/6}$ a su precio diagonal, donde $a>0$ se elige para que $\sum_{k\ge0}a2^{-k/6}<1$. En unidades de la duración el umbral de pérdida es $a u 2^{k/6}$. Por la cola a duración uno del [corolario 10.7 de Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59), traslación y escala, la suma de fallos es a lo sumo $C\sum_{k\ge0}2^k e^{-d u^{3/2}2^{k/4}}\le C'e^{-d' u^{3/2}}$. Componer con a lo sumo una pieza por generación da el piso para tiempos diádicos. La continuidad a duración positiva concluye.

### 3. Sólo se necesita localizar el máximo conjunto

Para $R\ge C_0(1+|l|+|z|)$, quitamos la entrada fuera de $[-R,R]$ poniéndola en $-\infty$. Sea $J^{[R]}_{l,z}$ la correspondiente interfaz, bien definida por el mismo argumento de punto no polar. Con el mismo paisaje y los mismos brownianos,
$$
    \mathbb P\{J^{[R]}_{l,z}\ne J_{l,z}\text{ en }[0,1]\}
       +\mathbb P\{\|J_{l,z}\|_\infty\ge R/4\}
                             \le C e^{-d R^3}.
 \tag{RecorteInterfaz}
$$
Trabajamos con $y=\pm R/4$. Para ambos imponemos (Diagonal) a nivel $\theta R^2$ y el techo en todo $x$
$$
            \mathcal L(x,0;y,1)\le C\epsilon^2 R^2
                                          -k\epsilon R |x-y|,
$$
con $D=\epsilon R$. Para verlo directamente en el paisaje, la parte de $\mathcal L(x,0;y,1)$ corregida por la parábola $(x-y)^2$ tiene supremo en cada celda $j\le x-y\le j+1$ con cola $\le C e^{-du^{3/2}}$ por traslación, cizalla y el corolario 10.7 recién citado. Imponiendo un techo de $D^2+(|j|-1)_+^2/2$ para la parte corregida y sumando en $j$ queda, salvo costo $\le C e^{-d'D^3}$,
$$
         \mathcal L(x,0;y,1)\le D^2-(x-y)^2/2
                                      \le 3D^2/2-D|x-y|.
$$ El costo total es $\le C_{\theta,\epsilon}e^{-d_{\theta,\epsilon}R^3}$. Por composición en $t$ con la diagonal restante, para $0<t\le1$,
$$
            \mathcal L(x,0;y,t)\le (C\epsilon^2+\theta) R^2
                                          -k\epsilon R |x-y|.
$$
La entrada $V(x)=U_l(x)+2zx$ cumple $|V(x)|\le\theta R(R+|x|)$ para todo $x$ salvo costo $\le C_\theta e^{-d_\theta R^3}$. En efecto basta reflexión en las cuatro copias en radios $2^jR$ con umbral proporcional a $\theta 2^j R^2$ y $C_0$ bastante grande para las derivas. Frente al piso $V(y)-\theta R^2$ de la contribución de $y$, los $x$ con $|x-y|\ge R/8$ pierden estrictamente, eligiendo primero $\epsilon$ chico y después $\theta$ chico en función de $\epsilon$. En particular en $y=\pm R/4$ todos los ganadores quedan en el interior de la ventana del mismo signo y a distancia positiva de cero, también para la entrada recortada.

Fijado $t>0$, en todo $y$ intermedio ningún $x$ con $|x|>R$ puede ganar. La derrota estricta de $x>R$ contra un ganador interior en $R/4$ se conserva a la izquierda por Monge. Simétricamente se tratan los $x<-R$. Por tanto se mantienen todos los ganadores y el signo de la competencia, que se determina por la pertenencia de los ganadores a los dos semiejes cerrados. Ambos ceros coinciden en el intervalo abierto entre los extremos. Esta prueba vale simultáneamente en $t$ y concluye por continuidad, incluida la cota de la norma al ser el dominio compacto. No fue necesario acotar por separado los candidatos que sólo maximizan en el lado perdedor.

Se puede leer la trayectoria mediblemente por los signos en consultas racionales y continuidad.

<a id="capitulo-226"></a>

## 226 · Dependencia analítica de toda la ley de la interfaz

[Nota original](microscopico/analitica.md) · [Índice](#índice-de-la-demostración)

### 1. Una extensión en dos variables

En [localizar](#capitulo-225) ponemos $v=(l,z)$ y $|v|=|l|+|z|$. Las probabilidades $\mathbb Q_v$ sobre $C[0,1]$ son mutuamente equivalentes para $v\in\mathbb R^2$. La aplicación se extiende a una función entera de $v\in\mathbb C^2$ con valores en las medidas complejas finitas en variación total. Además para cada $w\in\mathbb R^2$, $1\le p<\infty$,
$$
      \boxed{\displaystyle
       \left\|\frac{d\mathbb Q_v}{d\mathbb Q_w}\right\|_{L^p(\mathbb Q_w)}
                        \le C_p\exp(C_p(|v|+|w|)^3).}
 \tag{LeyEntera}
$$
La extensión es entera con valores en cada uno de esos espacios. En particular esta continuidad absoluta se refiere a la curva **desde** cero. La coordenada $z$ da una traslación por velocidad constante en virtud de (InclinacionInterfaz).

En los cuatro brownianos estándar de [entrada](#capitulo-220) usamos para $R\ge1$ entero el peso
$$
 L_R(v)=\exp\{l(W_+(R)+W_-(R))
              +2z(B_+(R)-B_-(R))-R(l^2+4z^2)\}.
$$
Condicionando en todo el paisaje y en los brownianos hasta $R$, la esperanza del peso a $R+1$ es el peso a $R$. Además $|L_R(v)|=L_R(\operatorname{Re}v)\exp(R[(\operatorname{Im}l)^2+4(\operatorname{Im}z)^2])$. Definimos en los borelianos de $C[0,1]$
$$
          Q_R(v)(E)=\mathbb E[L_R(v)\mathbf1_{\{J^{[R]}_{0,0}\in E\}}].
$$
Por integrabilidad gaussiana de los pesos localmente uniforme es una función entera en variación total, directamente por la serie de la exponencial. A parámetros reales es la ley recortada buscada por cambio de deriva en cada browniano. En particular difiere de $\mathbb Q_v$ en variación total por $\le C e^{-dR^3}$ para $R\ge C_0(1+|v|)$, por (RecorteInterfaz).

Restando $Q_R$ de $Q_{R+1}$ se puede usar el peso a $R+1$ en ambos. Bajo su parte real de parámetro los recortes se pueden prolongar con las derivas reales hasta el infinito y ambos coinciden con la interfaz completa salvo costo $\le C e^{-dR^3}$. Para el parámetro complejo deducimos
$$
    \|Q_{R+1}(v)-Q_R(v)\|_{\rm TV}
                       \le C \exp(4(R+1)|v|^2-dR^3),
       \qquad R\ge C_0(1+|v|).
$$
La serie da la extensión única de $\mathbb Q_v$ y, aumentando $C_0$,
$$
                 \|\mathbb Q_v-Q_R(v)\|_{\rm TV}\le C e^{-d'R^3}
                              \quad(R\ge C_0(1+|v|)).
 \tag{CapasInterfaz}
$$
Aquí la norma de medidas es la masa de la variación.

### 2. Cambio de referencia

Sean $M=1+|v|+|w|$ y $0<\alpha<1$. Para $R\ge C_0 M$, por Hölder entre los pesos gaussianos a radio $R$ con ley base de deriva $w$,
$$
     |\mathbb Q_v|(E)
       \le e^{C_\alpha R M^2}\,
              (\mathbb Q_w(E)+Ce^{-d'R^3})^\alpha
                       +C e^{-d'R^3}.
$$
En efecto la variación del recorte se domina integrando el módulo del peso en el evento y para el cociente de pesos se toma el momento $1/(1-\alpha)$, acotado por la fórmula gaussiana. Se usó (CapasInterfaz) para ambos recortes. Si $\mathbb Q_w(E)=0$ se lleva $R$ a infinito. Si $q=\mathbb Q_w(E)>0$, para todo $0<\alpha'<\alpha$ elegimos
$$
           R=\left\lceil C_1\big(M+\log(1/q)^{1/3}\big)\right\rceil
$$
con $C_1$ suficientemente grande. Se absorbe $C_\alpha R M^2\le C_{\alpha,\alpha'} M^3+(\alpha-\alpha')\log(1/q)$ por Young. Así
$$
               |\mathbb Q_v|(E)\le C_{\alpha'} e^{C_{\alpha'}M^3}
                                              \mathbb Q_w(E)^{\alpha'}
$$
para cada $\alpha'<1$ positiva. En los conjuntos de nivel de la densidad en módulo esto da una cola de potencia de exponente $1/(1-\alpha')$. Tomando éste mayor que $p$ y luego integrando se obtiene (LeyEntera). En particular para parámetros reales hay equivalencia intercambiando ambos puntos.

Para la holomorfía en $L^p$, las series de Taylor de medidas en cualquier polidisco se acotan coeficiente a coeficiente usando Cauchy en su frontera distinguida y (LeyEntera). En detalle cada medida coeficiente es absolutamente continua respecto de $\mathbb Q_w$ por el argumento de integrar la fórmula de Cauchy sobre conjuntos nulos. Testeando contra funciones simples de norma dual $\le1$ su densidad tiene norma $p$ acotada por el máximo de la cota de (LeyEntera) en la frontera, dividido por el producto de los radios a las potencias del multiíndice. Esto da convergencia absoluta en $L^p$ en cada polidisco menor y la suma coincide por convergencia en variación total.

<a id="capitulo-227"></a>

## 227 · Simetría de la separación y densidad de la posición

[Nota original](microscopico/simetria.md) · [Índice](#índice-de-la-demostración)

### 1. La transformación de Pitman

Se tiene $\mathbb Q_{l,z}=\mathbb Q_{-l,z}$ en la notación de [ley entera](#capitulo-226). Damos la verificación para precisar la ley usada a cada lado. Es la transformación $2M-W$ de Pitman y la ley condicional de su máximo, véase también [Pitman, *Combinatorial Stochastic Processes*, §0.2](https://www.stat.berkeley.edu/~aldous/206-Exch/Papers/pitman_CSP.pdf).

Sea $W$ estándar de un lado, $M_t=\max_{0\le s\le t}W_s$ y $R_t=2M_t-W_t$. A deriva nula, dado todo $R$ hasta tiempo $t>0$, $M_t$ es uniforme en $[0,R_t]$ y $R$ es un Bessel de dimensión tres. Para verlo, escribimos $p_s$ para la densidad normal centrada de varianza $s$. Desde cero, la densidad de $(R_t,M_t)$ en $(r,m)$ para $0<m<r$ es $2r p_t(r)/t$ por reflexión. Partamos de $R_t=r$, con el máximo anterior uniforme en $[0,r]$ y los incrementos futuros libres. Tras duración $s$, la densidad en $(r',m')$ con $0<m'<r'$ es
$$
                         \frac{p_s(r'-r)-p_s(r'+r)}{r}.
$$
En efecto multiplicando por $r$, la parte sin máximo nuevo vale
$$
           \mathbf1_{\{m'<r\}}
                     [p_s(r'-r)-p_s(r'+r-2m')]
$$
por reflexión sin alcanzar el techo anterior $m=m'$. La parte con máximo nuevo vale
$$
      \int_0^{r\wedge m'}\frac{2(r+r'-2m)}s p_s(r+r'-2m)\,dm
               =p_s(r+r'-2(r\wedge m'))-p_s(r+r').
$$
Se aplicó la densidad del máximo y el extremo de los incrementos brownianos desde $2m-r$, con máximo final $m'$ y extremo $2m'-r'$. No hay masa en las fronteras al promediar el máximo anterior uniforme. La suma da la fórmula. Por inducción en listas finitas y después por continuidad en una lista densa se obtiene la ley uniforme condicional. La transición marginal para $r'$ es la anterior multiplicada por $r'$, la del radio de un browniano tridimensional, como se ve integrando la densidad gaussiana en coordenadas esféricas. La densidad desde cero es igualmente la radial.

Al poner deriva $l$ en $W$, la densidad de la trayectoria de $R$ hasta $t$ respecto de su ley inicial es por tanto
$$
    \mathbb E[e^{l(2M_t-R_t)-l^2t/2}\mid R|_{[0,t]}]
                 = e^{-l^2t/2}\frac{\sinh(lR_t)}{lR_t}
$$
con valor continuo en cero. Es par en $l$. Cada semieje de la entrada $U_l$ es la suma de un browniano independiente y este proceso de ley inclinada. Agotando en $t$ se prueba la simetría de la entrada y de la interfaz para parámetros reales, y por (LeyEntera) se extiende a parámetros complejos.

En particular para $0\le l\le A$, en toda la trayectoria de $[0,1]$,
$$
                \|\mathbb Q_{l,0}-\mathbb Q_{0,0}\|_{\rm TV}
                        \le C_A l^2 .
 \tag{ParInterfaz}
$$
Por estacionariedad de [transporte de niveles](#capitulo-223) y escala de [empate](#capitulo-221), la ley de los incrementos $(D_{u,h}\mathcal I_l)(s)$ de [tangente](#capitulo-224) difiere de la ley tangente en variación total a lo sumo en $C_A l^2 h^{2/3}$ si $l h^{1/3}\le A$. El parámetro real $u\ge0$ es determinista.

### 2. Una densidad estrictamente positiva

Sea $F(l,x)=\mathbb P\{\mathcal I_l(1)\le x\}$, $l\ge0$. Se extiende a una función entera conjunta en dos parámetros porque por (InclinacionInterfaz) vale
$$
              F(l,x)=\mathbb Q_{l,x}\{g:g(1)\le0\}.
$$
Para $l$ real en $[0,A]$, $x$ real y $i,j\ge0$, $i+j\ge1$, se cumple
$$
  |\partial_l^i\partial_x^j F(l,x)|\le C_{A,i,j} e^{-d_A |x|^3},
      \qquad
  p_l(x):=\partial_x F(l,x)\ge c_A e^{-C_A|x|^3}.
 \tag{DensidadInterfaz}
$$
Para la primera cota aplicamos Cauchy en discos de radio uno, con centros $l,x$. Si $x$ es grande positivo consideramos $1-F$, y si es grande negativo $F$. Para el recorte a $R=\lceil C_2(1+A+|x|)\rceil$, la variación de la medida compleja en el evento respectivo es a lo sumo $e^{5R}$ veces la probabilidad del evento con ambas partes reales por el valor absoluto de $L_R$. La probabilidad es $\le C_A e^{-d_A |x|^3}$ por (CapasInterfaz), (InclinacionInterfaz), (RecorteInterfaz) y simetría en $l$. La masa total del recorte complejo es uno. (CapasInterfaz) de nuevo y Cauchy concluyen. Para $x$ acotado se usa (LeyEntera).

Por simetría espacial y continuidad de la distribución, toda la masa de $[0,\infty)$ es $1/2$. Así hay $x_0$ en un compacto fijo con $p_l(x_0)\ge c_A$ por la cola y, usando la cota de $p_l'$, se tiene $\mathbb Q_{l,x_0}\{g(1)\in[0,h]\}\ge c'_A h$ para $0<h\le h_A$. Aplicamos (LeyEntera) con exponente tres a la densidad de $\mathbb Q_{l,x_0}$ respecto de $\mathbb Q_{l,x}$. Por Hölder
$$
      F(l,x+h)-F(l,x)
        = \mathbb Q_{l,x}\{g(1)\in[0,h]\}
                   \ge c_A h^{3/2} e^{-C_A |x|^3}.
$$
Al dividir por $h$ la diferencia entre esa media y $p_l(x)$ es $\le C'_A h$. Tomamos $h=c e^{-C(1+|x|^3)}$ con $C$ suficientemente grande y $c$ chico según las constantes anteriores para que el error sea a lo sumo la mitad del minorante de la media. Así se obtiene la segunda cota de (DensidadInterfaz).

En particular en (SegundaClase) a $t=1$ la distancia de Kolmogórov es $\le C_A S^{-\beta}$ por la cota superior de densidad. Con $0<b\le1$,
$$
    \frac1b\mathbb P\{ Z_T(1)\in[x-b/2,x+b/2]\}
       =p_l(x)+O_A(b^2+S^{-\beta}/b)
$$
uniformemente en $x$ incluso admitiendo los dos extremos. Se empleó la cota de la segunda derivada de $p_l$. Se obtiene un equivalente relativo en $|x|\le\epsilon(\log S)^{1/3}$ para $b=S^{-\beta/3}$ y $\epsilon$ suficientemente chico fijo. No se pasa en este argumento al ancho de una fila.

<a id="capitulo-228"></a>

## 228 · El precio transportado por la interfaz

[Nota original](microscopico/precio.md) · [Índice](#índice-de-la-demostración)

### 1. Escala y momentos

En la notación de [transporte de niveles](#capitulo-223) tenemos
$$
  (\mathcal I_l(at),K_l(at))_{t\ge0}\ \stackrel{\rm ley}=
      (a^{2/3}\mathcal I_{l a^{1/3}}(t),a^{1/3}K_{l a^{1/3}}(t))_{t\ge0}
                                                        \quad(a>0).
 \tag{EscalaPrecio}
$$
Usamos las escalas browniana y del paisaje, conjuntamente en posiciones y valores. Para $l\ge0$, $H=1+l$ y $p\ge1$,
$$
      \left\|\mathcal I_l(1)\right\|_p\le C_p H,\qquad
                  \left\|K_l(1)\right\|_p\le C_p H^2 .
$$
En efecto para $R\ge C_0H$, con costo $C e^{-dR^3}$, la interfaz a tiempo uno está en $[-R/4,R/4]$ y el precio se calcula con orígenes en $[-R,R]$ por [localizar §3](#capitulo-225). Allí $\sup|U_l|\le C R^2$ por reflexión. Para el precio del paisaje corregido por la parábola sobre la caja de radio $R$ aplicamos el corolario 10.7 de [Dauvergne, Ortmann y Virág](https://arxiv.org/pdf/1812.00309#page=59) en celdas unitarias, trasladando por traslación y cizalla la ley corregida de cada celda a la de una fija. Con costo $\le C(1+R)^2 e^{-dR^3}$ su supremo en módulo es $\le R^2$. La parábola también se acota por $4R^2$. Así el precio es $\le C'R^2$ en módulo, lo que da los momentos al integrar.

### 2. Localización cuando crece la separación

Si $l\to\infty$,
$$
              \mathcal I_l(1)/l\longrightarrow0,\qquad
                    K_l(1)/l^2\longrightarrow1/4
                                    \quad\text{en toda norma finita}.
$$
En efecto a escala de posiciones $l$ y precios $l^2$, uniformemente en compactos, $U_l(lx)/l^2\to |x|$ por escala browniana y máximo corrido, y $\mathcal L(lx,0;ly,1)/l^2\to-(x-y)^2$ por el argumento de celdas de §1, ambos en probabilidad. Por la prueba de (RecorteInterfaz) con $R=C_1 l$ y $C_1$ suficientemente grande fijo, basta el máximo conjunto en $[-C_1,C_1]$ en las unidades reescaladas para todo $|y|\le1/4$ salvo costo que tiende a cero. Para $0<|y|\le1/4$ el máximo de $|x|-(x-y)^2$ se logra en $y+\operatorname{sgn}(y)/2$ y el lado opuesto pierde estrictamente. Así se localiza la interfaz entre $-\epsilon l$ y $\epsilon l$ con probabilidad tendiente a uno para cualquier $\epsilon\in(0,1/4)$. En $y=0$ el valor del máximo es $1/4$. La convergencia uniforme y los momentos de §1 concluyen.

### 3. Media exacta y covarianzas

Por estacionariedad de incrementos, continuidad y los momentos de §1 con (EscalaPrecio), la media de $K_l(t)$ es aditiva y continua en $t$, luego lineal. Para $l=0$ la escala obliga a que sea cero. Para $l>0$, tomando $t\to\infty$ en (EscalaPrecio) y usando §2 se obtiene
$$
                 \mathbb E K_l(t)=l^2t/4 .
 \tag{MediaPrecio}
$$
La ley conjunta se conserva al cambiar $\mathcal I_l$ por su opuesta dejando $K_l$ fijo, por reflexión espacial. Todas las covarianzas cruzadas de los dos procesos se anulan. En particular para la única pendiente
$$
   \mathbb E K_0(s)K_0(t)=
         \tfrac12\mathbb E K_0(1)^2
                         (s^{2/3}+t^{2/3}-|t-s|^{2/3}).
$$
La varianza es positiva, como consecuencia del siguiente resultado.

### 4. Continuidad absoluta del par

Para cada $l\ge0$ y cada $t>0$ la ley de la pareja de posición y precio tiene densidad respecto de Lebesgue en el plano. Por escala basta el tiempo uno. En el destino aleatorio $y=\mathcal I_l(1)$ hay ganadores estrictamente a ambos lados del origen, casi seguramente. Basta excluir que el origen mismo gane. Para cada entero $m$ y todos los $|v|\le m$, el origen cero no puede maximizar
$$
                    U_l(x)+\mathcal L(x,0;v,1).
$$
Para $v=-m$ hay casi seguramente un $x>0$ estrictamente mejor que cero. Basta minorar $U_l(x)$ por $B_+(x)-W_+(x)-lx$ y usar que los incrementos de la sección del paisaje cerca de cero son localmente absolutamente continuos respecto del browniano de varianza dos. Esto se usa por ejemplo en [Rahman y Virág, prueba de la proposición 4.9](https://arxiv.org/pdf/2112.06849#page=46). Se obtiene también liberando una línea en una ventana ampliada como en [aire §2](manuscrito_aire.md#capitulo-119) y restringiendo los incrementos del puente libre a un intervalo interior. En cada deriva de la cuerda se usa equivalencia por la inclinación gaussiana. El browniano suma toma valores positivos arbitrariamente cerca de cero. Monge conserva la mejora estricta de ese $x$ para todo $v\ge-m$. Se agota en $m$.

Sea $E_n$ el suceso de que los dos supremos semilaterales en ese destino tienen ganadores fuera de $[-1/n,1/n]$. Los $E_n$ cubren salvo nulidad. Para $0\le q\le1$ levantamos los dos brownianos $B_\pm(u)$ por $q\min(nu,1)$. En $E_n$ ambos supremos suben exactamente $q$ en ese destino. La interfaz no cambia de posición en tiempo uno por unicidad y el precio sube $q$. La ley levantada es equivalente a la original, con densidad acotada por
$$
            L_n^*=\exp(n|B_+(1/n)+B_-(1/n)|)
$$
por desplazamiento de las dos gaussianas, conservando puentes e incrementos posteriores. Para cada boreliano $D$ del plano tenemos, llamando $Y=\mathcal I_l(1)$ y $V=K_l(1)$,
$$
     \mathbb P\{E_n,(Y,V)\in D\}
          \le\mathbb E[L_n^*\mathbf1_{\{(Y,V-q)\in D\}}].
$$
Si $D$ es nulo respecto del producto de la ley de $Y$ por Lebesgue, para casi todo $Y$ el corte vertical es nulo. Promediando en $q$ por Tonelli resulta cero. Agotamos en $n$ y usamos que $Y$ tiene densidad por [DensidadInterfaz](#capitulo-227).
