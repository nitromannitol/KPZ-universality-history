<a id="inicio"></a>

# Universalidad KPZ de OSBD a densidad fija

**Manuscrito de investigación · Revisión interna por IA**

Se demuestra la convergencia en el interior y se separa la vía bajo (CU). Queda pendiente la revisión por pares externa.

Corte del 15 de diciembre de 2026 · [Contenido](#indice) · [Fórmulas por nombre](#rotulos)

<a id="indice"></a>

## Contenido

### [I. Forma y equilibrio](#parte-I)

- [0. El problema y la demostración](#cap-00)
- [1. De los relojes al problema dual](#cap-01)
- [2. Un apoyo único para cada dirección](#cap-02)
- [3. Equilibrio y ruido temporal](#cap-03)
- [4. Una martingala para precios de llegada](#cap-04)
- [5. Del máximo libre a una semilla prescrita](#cap-05)
- [6. Concavidad estricta y módulo de la velocidad](#cap-06)
- [7. Equilibrio visto desde rectas de duración finita](#cap-07)
- [8. El primer antepasado común y la respuesta a una marca](#cap-08)
- [9. Dos inserciones y una cuenta por niveles](#cap-09)
- [10. De la actividad en dos épocas al olvido de una entrada](#cap-10)
- [11. Momentos con control del orden](#cap-11)
- [12. Discrepancias y separación de secantes](#cap-12)
- [13. Dos bandas y un piso de varianza](#cap-13)
- [14. Cambiar de medida en el corte](#cap-14)
- [15. Masa de aristas estrictas a tiempos arbitrarios](#cap-15)
- [16. Cotas difusivas](#cap-16)
- [17. De la inserción al perfil ordinario](#cap-17)
- [18. Tránsitos dentro de una franja](#cap-18)
- [19. Franjas disjuntas y escala local](#cap-19)
- [20. Pérdida de movilidad en una losa corta](#cap-20)
- [21. Duplicación de la variación de velocidad](#cap-21)
- [22. Unidades de altura y distancia sin curvatura supuesta](#cap-22)
- [23. Puentes y oscilaciones en el espacio](#cap-23)
- [24. Premios en todos los subintervalos](#cap-24)
- [25. Excesos exponenciales y subdivisión](#cap-25)
- [26. Dos posiciones y dos tiempos reales](#cap-26)
- [27. Dependencia espacial y actividad](#cap-28)
- [28. Una ecuación de transporte para ventanas finitas](#cap-29)
- [29. Pocas celdas cerca del máximo](#cap-30)
- [30. Una ganancia con probabilidad uniforme](#cap-31)
- [31. Desviaciones por la derecha en las unidades del reloj](#cap-32)
- [32. Ramas y supervivencia de orígenes](#cap-33)
- [33. Dónde está el contacto](#cap-34)
- [34. Ganar en un paso dentro de una franja](#cap-35)
- [35. Estabilidad de un corte entre dos entradas](#cap-36)
- [36. Borrar una separación elegida](#cap-37)
- [37. Un premio grande en una losa breve](#cap-38)
- [38. Premios prescritos y reunión de trayectorias](#cap-39)
- [39. Control del perfil con una porción acotada del pasado](#cap-40)
- [40. Controles simultáneos en muchas escalas](#cap-41)
- [41. Pérdida al cambiar de destino](#cap-42)
- [42. Los datos que quedan fuera de un recinto](#cap-44)
- [43. Comparar dos exteriores mediante un intervalo común](#cap-45)
- [44. Comparación de masas de contacto](#cap-49)
- [45. Incrementos gaussianos a partir de los contactos](#cap-52)
- [46. Curvatura positiva en todas las direcciones interiores](#cap-54)

### [II. Compacidad e identificación](#parte-II)

- [47. Conversión a las escalas de KPZ](#cap-61)
- [48. Identificación por la transición de equilibrio](#cap-70)
- [49. Verificación para el paisaje dirigido](#cap-73)
- [50. Identificación del límite de OSBD](#cap-74)
- [51. Bibliografía y alcance de las referencias](#cap-77)

[Índice de fórmulas](#rotulos)

<!-- prueba/00_introduccion.md -->

<a id="parte-I"></a>

## I. Forma y equilibrio

<a id="cap-00"></a>

### 0. El problema y la demostración

<a id="sec-00-3"></a>

#### 0.1. De un reloj a un campo

En una fila de altura $h_i$ cada llegada de un reloj de Poisson de tasa uno reemplaza la altura por $1+\max(h_i,h_{i-1})$. Los relojes de las filas enteras son independientes. La regla describe la deposición balística unilateral, que abreviaremos OSBD. Una marca hace posible un avance a la derecha y también remunera al camino que permanece en la fila. Esta coincidencia entre oportunidad de movimiento y premio determina la estructura de las dependencias.

El modelo de Groisman, Ramírez, Saglietti y Zaninovich se escribe $\mathrm{BD}^{\sharp}$ en (2) de su trabajo citado en la bibliografía. Con una semilla de altura cero en la columna 1 y todas las demás alturas iniciales iguales a $-\infty$, extender las filas a la izquierda conserva la dinámica de todas las columnas positivas. Su teorema 1.1 da en particular el límite de Tracy y Widom para la semilla cuando $k\to\infty$ y $k=o(T^{3/7}(\log T)^{-6/7})$. La pregunta que abordamos es qué sucede cuando $k$ crece proporcionalmente a $T$.

Hay dos preguntas diferentes sobre una semilla. La primera pide la altura a una distancia prescrita. La segunda pide todas las alturas que producirían semillas en distintos lugares y tiempos, usando los mismos relojes. En la segunda importan las correlaciones entre los premios, la composición en tiempos intermedios y la conducta de los caminos lejos de los puntos de observación. La ley de una sola altura se obtiene al final por evaluación del campo.

Trabajamos en la zona de alcance macroscópico estricto. Una semilla en la primera columna se lee en la columna $k$ a tiempo $T$ con desplazamiento $k-1$. La dirección $c=(k-1)/T$ se mantiene en un compacto de $(0,1)$. No se toman aquí límites hacia los bordes. La uniformidad en un parámetro significa que las cotas son comunes en cada compacto interior y que se admiten sucesiones deterministas de parámetros. El acoplamiento simultáneo de todo un continuo de direcciones no forma parte de la conclusión.

<a id="sec-00-13"></a>

#### 0.2. Teorema principal

Denotemos por $H_{s,t}(i,j)$ el premio máximo desde la fila $i$ en $s$ a la fila $j$ en $t$, con valor $-\infty$ si el destino es inaccesible. Usamos $H^+=\max(H,0)$ para leer valores reales. Sea $v$ la velocidad de crecimiento desde la recta de alturas $-ri$ y $G$ la forma de la semilla por unidad de tiempo.

**Forma y equilibrio.** En el intervalo de precios interiores $I=(-\infty,r_*)$, la función $v$ es dos veces continuamente diferenciable y $v''>0$. La aplicación $v'$ lleva $I$ biyectivamente sobre $(0,1)$. Para $c=v'(r)$ se cumplen

<a id="eq-00-01"></a>

$$
             G(c)=v(r)-cr,\qquad -G'(c)=r,\qquad
             G''(c)=-1/v''(r).
\tag{0.1 · Forma-interior}
$$

Las secantes de $v'$ en compactos interiores están acotadas por arriba y separadas de cero. En la ley de equilibrio $\mu_r$ de los gradientes enteros $h_{i-1}-h_i$ de media espacial $r$, a un tiempo ordinario, existe

<a id="eq-00-02"></a>

$$
        \chi(r)=\lim_{n\to\infty}
          n^{-1}\operatorname{Var}_{\mu_r}(h_0-h_n)\in(0,\infty).
\tag{0.2 · Coeficiente-espacial}
$$

Es continua y localmente acotada con su inversa. El perfil de $h_i-h_0+ri$, con espacio dividido por $n$, altura por $\sqrt n$ e interpolación lineal, converge a un browniano bilateral de varianza $\chi(r)$ por unidad de espacio, anclado en cero. A precios móviles convergentes se toma el coeficiente del precio límite.

**Campo.** Definimos las unidades positivas por

<a id="eq-00-03"></a>

$$
              \sigma^3=\tfrac12 v''(r)\chi(r)^2,\qquad
              \tau=2\sigma^2/\chi(r).
\tag{0.3 · Unidades-KPZ}
$$

En $s<t$, para

<a id="eq-00-04"></a>

$$
  i=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
  j=\lfloor cTt+\tau T^{2/3}y\rfloor,
\tag{0.4}
$$

el campo

<a id="eq-00-05"></a>

$$
   \frac{H_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}{\sigma T^{1/3}}
\tag{0.5}
$$

tiende al paisaje dirigido, el *directed landscape*, en el sentido siguiente. Se interpola multilinealmente con $H^+$ en una malla de las cuatro variables de paso diádico entre $T^{-1/10}$ incluido y $2T^{-1/10}$ excluido, asignando cero al campo en los vértices con $s\ge t$. La ley de la interpolación converge en la topología uniforme sobre compactos de $s<t$. En cada uno de esos compactos, la probabilidad de algún fallo de acceso en los valores crudos es exponencialmente pequeña en $T$. La distancia uniforme entre los crudos y la interpolación tiende a cero en probabilidad, asignando distancia infinita a un fallo para el premio sin piso. La fórmula precisa en leyes es [(Paisaje)](#eq-76-01). En particular se trabaja con campos continuos bien definidos en la aproximación.

**Semilla.** Con la dirección exacta $c=(k-1)/T$, la distribución de

<a id="eq-00-06"></a>

$$
             \frac{H^+_{0,T}(0,k-1)-TG(c)}{\sigma(r)T^{1/3}}
\tag{0.6}
$$

converge a Tracy–Widom GUE, uniformemente en el umbral de la distribución y en compactos interiores de direcciones. También hay convergencia de momentos de cada orden fijo y se puede usar el premio crudo condicionado al acceso. La curva en la variable terminal es Airy dos menos la parábola en las coordenadas de [(Campo-OSBD)](#eq-74-02).

<a id="sec-00-55"></a>

#### 0.3. Orden de las dependencias

**Geometría y equilibrio.** La representación [(Caminos)](#eq-01-02) conduce al par dual de velocidades. Para deducir [(Inversas)](#eq-06-25) hay que excluir tanto una pluralidad de precios de apoyo como una pluralidad de direcciones a un mismo precio. Entre ambas exclusiones se construyen los equilibrios y se analiza la respuesta a agregar una marca. El aporte de todas las respuestas tiene media conocida aun con los relojes posteriores fijados.

**Cotas difusivas.** Las dos maneras de actualizar filas vecinas llevan a un área $I_{ab}$. Su masa integrada mide cuánto puede afectar el orden de esos cobros a dos valores terminales. Un primer conteo de niveles no basta para pagar amplitudes grandes. Se lo complementa con dos aumentos de la intensidad de Poisson, una comparación de caminos y [(Contacto)](#eq-15-17). Las cotas de momentos de [(Difusivo)](#eq-16-01) y la cota inferior de [(Piso)](#eq-13-07) preceden a la existencia de un límite de la varianza por sitio.

**Escala sin curvatura supuesta.** Para medir la separación de velocidades usamos $w_h(r)=v'(r+h)-v'(r-h)$. La prueba de [(Duplicación)](#eq-21-01) permite definir una unidad $B_T$ por $T w_{1/B_T}(r)=B_T^2$ para $T$ grande y un radio $R_T=B_T^2$. Antes de identificar la segunda derivada sólo se usan las comparaciones de [(Reloj)](#eq-22-05). En estas unidades se construyen los puentes, la compacidad y las estimaciones de caminos disjuntos.

**Regreso desde el contacto.** En [(Sesgo)](#eq-34-01) se integra un punto con peso $I_{0n}$. La ley del entorno de ese punto cambia con $n$. Un empalme dentro de dos celdas permite comparar la etiqueta que mide la parte discreta del área. Cada intento preserva las dos transiciones marginales al promediar su indicador. La identidad [(Unidad)](#eq-17-09) devuelve el perfil a la ley ordinaria. En [(Transporte)](#eq-29-02) se desplazan a la vez el intervalo de actividad y las filas de observación. Al combinar [(Flujo)](#eq-17-06) y [(Lista-perfil)](#eq-52-03) con ese transporte se obtiene [(Identidad-normal)](#eq-52-06) para alturas puntuales. Un test lineal identifica la varianza, y la comparación gaussiana sobre mallas crecientes da [(IB)](#eq-53-05) con control del error.

**Recuperación de la curvatura.** Al variar la pendiente a tiempo y sitio fijos aparece una convolución gaussiana. El signo de la medida que se convoluciona en [(Mezcla-positiva)](#eq-54-14) permite comparar errores relativos aunque se desconozca el tamaño de la segunda diferencia de $v$. La suma de los errores en [(Comparación-relativa)](#eq-55-05) conduce a [(Curvatura)](#eq-55-09) y luego a [(CU)](#eq-55-10). Si se conceden desde el comienzo las dos cotas de secantes de [(CU)](#eq-55-10), la sección dedicada a esa hipótesis da otra recuperación de la segunda derivada por errores absolutos.

**Identificación.** La composición y el ajuste dejan por determinar la ley de cada límite. Comparamos su acción en perfiles brownianos con la del paisaje de referencia, conservando el nivel común de altura. Se lee el par de entrada y salida en dos orientaciones. Los recortes y el control de contactos simultáneos entre barreras dan un error por losa de duración $d$ que se puede sumar en orden $d^{-1}$ losas. La comparación incluye la inversión [(Adj)](#eq-70-06) del par con el nivel global. Se pasa a listas deterministas de espigas. Para identificar las correlaciones entre distintas entradas se hacen evolucionar juntas varias componentes del horizonte estacionario. Un segundo intercambio de intervalos cancela el término lineal en los casos de incompatibilidad. Inclinando los datos se recupera la ley conjunta de cada hoja. Así se obtiene [(Paisaje)](#eq-76-01). Para la ley [(GUE)](#eq-76-02) ya es suficiente la transición de una sola espiga.

Este recorrido evita invocar el desarrollo cúbico de las presiones. Su identificación numérica no es una premisa para la curvatura, el perfil browniano o el paisaje. Los refinamientos de tasas y las aplicaciones a otras condiciones iniciales se separan de la demostración de la semilla.

<a id="sec-00-71"></a>

#### 0.4. Convenciones de lectura

En toda composición se conserva la prohibición de acceso del premio crudo. Una cota en norma con piso requiere controlar por separado ese fallo si se la usa en una construcción de caminos. Las observaciones del equilibrio son ordinarias, salvo los muestreos explícitos por inserción, por respuesta o por área. Las traslaciones físicas son enteras en la fila y reales en tiempo. Las constantes $C,d$ en cotas pueden cambiar entre fórmulas y dependen del compacto y de los parámetros declarados fijos. Los símbolos locales, en particular $j$ para una fila o para la velocidad $v(r)$, se especifican al introducirlos. Los rótulos entre paréntesis remiten a las fórmulas y a los argumentos que las contienen.

<!-- prueba/01_modelo.md -->

<a id="cap-01"></a>

### 1. De los relojes al problema dual

<a id="sec-01-3"></a>

#### 1.1. Geometría y acceso

En $\mathbb Z\times\mathbb R$ tomamos procesos de Poisson independientes $N_i$ de tasa uno en cada fila $i$. «Ordinario» designa un corte a tiempo determinista. Los estados en ese corte son independientes de los relojes posteriores, salvo indicación expresa. Los resultados uniformes en un compacto de pendientes se refieren a supremos de cotas o a sucesiones deterministas. Una estimación simultánea en el mismo ambiente se declara aparte.

Al sonar $i$ hacemos $h_i\gets1+\max(h_i,h_{i-1})$. Un camino en $[a,b]$ es constante por tramos, continuo por derecha y avanza sólo de $i-1$ a $i$ en una marca de $i$. Su premio $W$ suma una unidad por marca de su fila inmediatamente posterior a la marca, contando $(a,b]$. Incluye las permanencias. El máximo con filas extremas $i,j$ es $H_{a,b}(i,j)$, con valor $-\infty$ sin acceso. Reservamos $H^+$ para su parte positiva, que vale cero sin acceso. En una composición se usa siempre $H$. Con semilla en cero y observación en la columna $k$ numerada desde uno, el desplazamiento es $m=k-1$.

Al retroceder desde un extremo se cobra cada marca encontrada, eligiendo permanecer o retroceder una fila. Para retroceder lo más lejos se elige siempre lo segundo. Cada nueva fila se alcanza entonces a la mayor época posible. Así el alcance $D_t$ en duración $t$ tiene ley $\mathrm{Pois}(t)$ y se realiza cualquier cantidad menor de avances por permanencia tras el último. Análogamente, hacia adelante se puede ir lo más lejos usando siempre la primera llegada. Para el máximo $M_t$ de marcas cobrables hacia atrás desde un destino,

<a id="eq-01-01"></a>

$$
 \mathbb P(M_t\ge l)\le 2^l\mathbb P(\mathrm{Pois}(t)\ge l)
             \le (2t)^l/l! .
\tag{1.1 · Palabras}
$$

En cada palabra de decisiones las esperas sucesivas son exponenciales independientes por exploración de lo aún no revelado. En particular $\mathbb E M_t\le C t$, $\|M_t\|_q\le C_q t$ para $t\ge1$ y hay momentos exponenciales a tiempo fijo. La primera cota usa directamente la serie si $t\le1$ y el corte $l=4\mathrm e t$ en otro caso.

La dependencia finita justifica por inducción

<a id="eq-01-02"></a>

$$
 h_j(b)=\max_i\{h_i(a)+H_{a,b}(i,j)\}.
\tag{1.2 · Caminos}
$$

Para índices finales finitos y todo un intervalo temporal acotado basta mirar desde su extremo derecho, prolongando por permanencia. Esto da una realización simultánea. Partir en cualquier tiempo, asignando la marca de corte al primer tramo, da la composición por máximo más suma. Dos caminos de órdenes extremos invertidos se encuentran porque los saltos son unitarios y en distintas filas no hay anillos simultáneos. Se intercambian sus colas sin alterar la suma de premios, aun si uno saltó al punto de encuentro. Usaremos esta propiedad de cruce también en intervalos que sólo se solapan parcialmente, verificando el orden en el intervalo común.

<a id="sec-01-24"></a>

#### 1.2. Potencial y semilla

Sean

<a id="eq-01-03"></a>

$$
 W_t(r)=\max_m\{H_{0,t}(-m,0)+rm\},\quad
 v_t(r)=t^{-1}\mathbb E W_t(r),\quad v(r)=\sup_{t>0}v_t(r).
\tag{1.3}
$$

Estas funciones de precio medio son convexas, no decrecientes, $1$-Lipschitz por $\mathbb E D_t=t$, y dominan $1+r^+$. El supremo es finito por [(Palabras)](#eq-01-01). La esperanza de $W$ es superaditiva al continuar desde un óptimo de la losa superior en la inferior independiente. Concatenando $\lfloor t/b\rfloor$ óptimos de duración $b$ y quedándose el resto se obtiene una suma de premios iid como minorante. Su ley de grandes números da $\mathbb P(W_t(r)/t<v(r)-\epsilon)\to0$ al elegir bien $b$. Por no negatividad y la cota de la media se obtiene convergencia en $L^1$, uniforme en compactos por la cota de Lipschitz en esa norma. Si al anclar en cero la altura inicial independiente satisface $h_{-m}(0)/m\to r$ casi seguramente, $J_0(t)/t=(h_0(t)-h_0(0))/t$ tiene el mismo límite en probabilidad, pues en $[0,2t]$ el error inicial máximo es $o(t)$ y $\mathbb P(D_t>2t)$ decrece exponencialmente.

Para $0<c<1$ definimos

<a id="eq-01-04"></a>

$$
 G(c)=\min_{r\in\mathbb R}(v(r)-cr),\qquad
 I_c=[r_-,r_+]=\arg\min_r(v(r)-cr).
\tag{1.4 · Dual}
$$

Escribimos también $G_b$ al usar $v_b$. Los mínimos existen por la cota $1+r^+-cr$ y los minimizadores están en un compacto común para $c$ en un compacto interior. Por ello $G_b\to G$ localmente uniforme. La función $G$ es cóncava y continua. Sus derivadas por izquierda y derecha son $-r_-$ y $-r_+$. En efecto al aumentar $c$ todo nuevo minimizador es $\ge r_+$ por suma de las desigualdades de soporte y al volver a $c$ debe tender a $r_+$ por compacidad. Las mismas desigualdades encierran el cociente incremental. Por izquierda se usa el extremo menor.

Para $\epsilon>0$ y constantes positivas que pueden depender de los compactos y de $\epsilon$, valen

<a id="eq-01-05"></a>

$$
 \begin{aligned}
 \mathbb P\{H_{0,t}(0,m)<t(G(m/t)-\epsilon)\}&\le C e^{-d t},\\
 \mathbb P\{W_t(r)>t(v(r)+\epsilon)\}&\le C e^{-d t}.
 \end{aligned}
\tag{1.5 · Forma}
$$

La primera es localmente uniforme en $m/t\in(0,1)$, la segunda en $r\in\mathbb R$. Dan el límite de la semilla con centro $tG(m/t)$ y, por [(Palabras)](#eq-01-01), el de $H^+/t$ en cada $L^p$ finito.

**Prescribir avances.** A dirección $w$ fija, en un minimizador para $G_b(w)$ las medias de los números mínimo y máximo de avances óptimos, divididas por $b$, son las derivadas laterales de $v_b$, por dominación por $D_b$. Sorteemos entre ambos con una probabilidad fija para que las medias de avances y de marcas sean $wb,bG_b(w)$. En $\lfloor(1-\delta)t/b\rfloor$ bloques sucesivos hacia atrás los pares son iid con momentos exponenciales. Para $m/t$ suficientemente próximo a $w$ el defecto de avances queda entre $w\delta t/2$ y $(1+w)\delta t/2$, salvo error exponencial por Chernoff. En el tiempo sobrante se completa, con el mismo tipo de error por la ley de $D$. El premio acumulado es al menos $(1-\delta)t G_b(w)-o_b(t)-\epsilon t/4$ salvo error exponencial, donde basta el redondeo de un bloque para $o_b(t)$. Se eligen $b$ grande y $\delta$ pequeño y se aplica continuidad y recubrimiento finito.

<a id="sec-01-53"></a>

#### 1.3. Concentración desde la recta a todo precio

Probaremos el segundo renglón de [(Forma)](#eq-01-05) en una versión bilateral que necesitaremos incluso para pendientes no acotadas. Ponemos $a=(1+|r|)^{-1}$, $\lambda=ar$ y escalamos todas las alturas por $a$, de modo que se pagan $a$ por marca, la entrada es $-\lambda i$ y $m(t)=\mathbb E[aW_t(r)]\le C t$ por [(Palabras)](#eq-01-01).

**Cota puntual del flujo.** Los gradientes $X_i=h_{i-1}-h_i$ en esta escala envían $f_a(x)=a+x^+$ y retienen $\min(0,x)-a$. Por compensación y traslación $\mathbb E X_i(t)=\lambda$ y $m'(t)=\mathbb E f_a(X_0(t))$. La continuidad de las medias se sigue de la ausencia de marcas a tiempo fijo y dominación en intervalos acotados por [(Palabras)](#eq-01-01), prolongando por permanencia. Escribamos $D(t)=\mathbb E|X_0(t)-\lambda|$. En dos evoluciones acopladas por los mismos relojes, de ley conjunta invariante por traslación, la discrepancia absoluta media por fila no aumenta. En efecto los dos fragmentos de la discrepancia tienen el mismo signo débil y, tras sumar el cambio propio y el de la llegada por compensación, queda sólo la pérdida por cancelación. El argumento vale para gradientes reales integrables con flujos localmente integrables.

Comparando durante $s$ la evolución desde el estado de tiempo $t-s$ con la iniciada en la recta, por la desigualdad triangular obtenemos $D(t)\le D(t-s)+D(s)$. Además

<a id="eq-01-06"></a>

$$
 D(s)=2\mathbb E(X_0(s)-\lambda)^+\le2m'(s)+2|\lambda|.
\tag{1.6}
$$

Integrar la subaditividad en $0\le s\le t$ da $tD(t)\le4m(t)+4t|\lambda|$. Así $0\le m'(t)\le C_0$ con $C_0$ absoluto, sin suponer un equilibrio para el precio.

**Cuerda de la exponencial.** Para una lista $A$ de soporte viable finito no vacío, completada por $-\infty$, sea $V_s(A)=\mathbb E\max_i(A_i+h_i(s))$. Al revelar los relojes al revés una marca de $i$ aplica $R_i$ dado por

<a id="eq-01-07"></a>

$$
 A_i\gets A_i+a,\qquad A_{i-1}\gets \max(A_{i-1},A_i+a)
\tag{1.7}
$$

con valores anteriores a derecha. Es la operación adjunta a actualizar $h_i$ en el máximo. Por compensación en las filas del soporte y traslación de los gradientes,

<a id="eq-01-08"></a>

$$
 0\le p_i=V_s(R_i A)-V_s(A)\le m'(s),\qquad
                     \sum_i p_i=\partial_s V_s(A).
\tag{1.8}
$$

Son medias de los incrementos directos del máximo. La derivabilidad se justifica como para $m$. Para $\theta\ne0$ tomemos la constante $b_\theta=(e^{\theta C_0}-1)/(\theta C_0)>0$. Por la cuerda en $[0,C_0]$, para ambos signos de $\theta$,

<a id="eq-01-09"></a>

$$
          \sum_i(e^{\theta p_i}-1)\le b_\theta\theta\,\partial_s V_s(A).
\tag{1.9}
$$

Desde la lista de único valor cero en la fila cero, revelamos durante $0\le u\le t$ los relojes hacia atrás. El proceso $\exp\{\theta V_{b_\theta(t-u)}(A_u)\}$ tiene deriva no positiva por la última desigualdad. Se detiene al llegar a un número fijo de marcas activas y se aplica Fatou al retirar el corte, válido por el alcance y la finitud de las marcas en el cono. El valor de $V$ en el extremo final es $aW_t(r)$ y en el inicial es $m(b_\theta t)$. Como $|b_\theta-1|\le C|\theta|$ para $|\theta|\le1$ y $m$ es Lipschitz,

<a id="eq-01-10"></a>

$$
         \log\mathbb E e^{\theta(aW_t(r)-m(t))}\le C\theta^2 t .
\tag{1.10 · Recta}
$$

Para el signo positivo podemos sustituir $m(t)$ por $ta v(r)$, obteniendo [(Forma)](#eq-01-05) por Chernoff.

**Sesgo.** Para $0<\theta\le\theta_0$ pequeño sea

<a id="eq-01-11"></a>

$$
 S(t)=\sum_{n\ge0}\mathbb E e^{\theta a(H_{0,t}(-n,0)+rn)} .
\tag{1.11}
$$

Es finito por [(Palabras)](#eq-01-01) y submultiplicativo por [(Caminos)](#eq-01-02), mayorando el máximo de exponentes por su suma antes de separar las losas. Como $S(kt)\ge e^{\theta m(kt)}$, resulta $S(t)\ge e^{\theta atv(r)}$. Para $t\ge1$ los términos con $n>Dt$ contribuyen a lo sumo $e^{-t}$ si $D$ es grande. La suma en el ambiente con destino común se acota allí por $(1+M_t)e^{\theta M_t}\mathbf1_{\{M_t>Dt\}}$ usando $a+|\lambda|=1$. Los demás términos suman a lo sumo $(1+Dt)e^{\theta m(t)+C\theta^2t}$ por [(Recta)](#eq-01-10). Tomando $\theta$ un múltiplo pequeño de $\sqrt{\log(\mathrm e+t)/t}$ se obtiene

<a id="eq-01-12"></a>

$$
      0\le atv(r)-m(t)\le C\sqrt{t\log(\mathrm e+t)}.
\tag{1.12}
$$

Por Chernoff en [(Recta)](#eq-01-10), absorbiendo el sesgo con un prefactor para umbrales menores que el doble de esa cota,

<a id="eq-01-13"></a>

$$
 \mathbb P\{|W_t(r)-tv(r)|>(1+|r|)z\}
     \le C(1+t)\exp\{-d\min(z^2/t,z)\},\quad t\ge1,\ z\ge0 .
\tag{1.13 · Afín}
$$

Todas las constantes de este apartado son absolutas.

<a id="sec-01-101"></a>

#### 1.4. Propiedades de los precios extremos

Para todo $r$ finito, $v(r)>1$. En duración uno se puede elegir entre quedarse en cero y usar la fila $-1$ hasta la primera marca de cero posterior a $1/2$. En el evento de que exista esa marca la ganancia es al menos $r+N_{-1}(0,1/2]-N_0(0,1/2]$. Ese evento es independiente de la diferencia, cuya parte positiva tras sumar $r$ tiene media positiva.

Además $v(r)\to1$ cuando $r\to-\infty$. En $M_t\le Dt$ con $D$ grande, una opción ganadora para $r<0$ hace a lo sumo $Dt/|r|$ avances. Para $l=\lceil(1+\epsilon)t\rceil$ la probabilidad de cobrar $l$ en esas condiciones se acota por

<a id="eq-01-14"></a>

$$
 \mathbb P\{\mathrm{Pois}(t)\ge l\}\sum_{a\le Dt/|r|}\binom la .
\tag{1.14}
$$

La tasa logarítmica en $t$ del segundo factor se hace arbitrariamente pequeña por $\binom la\le(\mathrm e l/a)^a$ para $a>0$. El primer factor y la excepción de $M_t$ son exponencialmente pequeños. El límite de $W_t/t$ da la afirmación. En particular toda subderivada de $v$ a precio finito es estrictamente positiva.

<a id="sec-01-111"></a>

#### 1.5. Cálculo con listas de Poisson

Usaremos sin cambio de ley implícito tres operaciones. Para marcas en una región determinista de medida finita $\Lambda$, la densidad de una lista sin orden de $k$ puntos es $e^{-\Lambda}\prod_{\ell=1}^k \lambda(dx_\ell)/k!$, con $\lambda$ la medida de intensidad. Distinguir un punto y cancelar el factor $k$ prueba la identidad de Mecke

<a id="eq-01-15"></a>

$$
 \mathbb E\sum_{x\in N}F(x,N)
   =\int\mathbb E F(x,N+\delta_x)\,\lambda(dx).
\tag{1.15 · Inserción}
$$

Vale por agotamiento y condicionamiento exterior para funciones no negativas y por integrabilidad absoluta para las demás. Se itera para puntos distintos. Si el integrando sólo lee el pasado estricto en el punto, se omite la inserción en el segundo miembro. Para un cambio a intensidad $(1+\gamma)\lambda$ en esa región el cociente de densidades es $e^{-\gamma\Lambda}(1+\gamma)^{N}$ y su segundo momento es $e^{\gamma^2\Lambda}$.

Para ensayos crecientes por adición de marcas tenemos asociación positiva y la cota

<a id="eq-01-16"></a>

$$
 \mathbb P(\text{hay sublistas disjuntas que dan }A_1,\ldots,A_d)
                      \le\prod_\ell \mathbb P(A_\ell).
\tag{1.16 · BK}
$$

Damos los detalles para regiones finitas y ensayos medibles. En bits independientes la asociación se obtiene condicionando sucesivamente por el último bit y usando la covarianza de dos funciones monótonas de un bit. Para dos ensayos y parámetro $p\le1/2$ del último bit, escribamos $A_i,B_i$ para sus secciones, $C_{ij}=A_i\mathbin{\square} B_j$ para ocurrencia disjunta en los demás bits y $a_i,b_j$ para sus probabilidades marginales. Los certificados usan sólo unos por monotonía. La sección cero es $C_{00}$ y la sección uno se incluye en $C_{10}\cup C_{01}$ cuya intersección contiene $C_{00}$. Por inducción la probabilidad total es a lo sumo

<a id="eq-01-17"></a>

$$
 (1-2p)a_0 b_0+p(a_1 b_0+a_0 b_1)
 \le [(1-p)a_0+p a_1][(1-p)b_0+p b_1],
\tag{1.17}
$$

pues la diferencia es $p^2(a_1-a_0)(b_1-b_0)$. La inducción arranca sin bits. Se itera tomando la unión de los certificados ya elegidos.

Condicionemos ahora en una lista de intensidad $m\lambda$ y retengamos cada marca con probabilidad $1/m$, $m\ge2$. La probabilidad condicional de cada ensayo converge en $L^2$ a su probabilidad ordinaria. En efecto dos retenciones independientes dada la lista tienen partes propias independientes y parte común de intensidad $\lambda/m$. Reponer las partes faltantes con dos copias privadas cuesta en probabilidad a lo sumo $3\Lambda/m$. Esto prueba la convergencia del segundo momento y permite pasar en el producto de probabilidades condicionales. Así resultan asociación y [(BK)](#eq-01-16), incluso para ensayos repetidos. Si intervienen caminos con tiempos libres, se enumeran en el recinto finito las marcas que se exige cobrar y las elegidas para saltar. Los tiempos extremos satisfacen desigualdades afines estrictas o débiles, verificando los tubos también a ambos lados de los saltos. La factibilidad se decide por eliminación de los extremos. El uso de certificados positivos se justifica porque las marcas añadidas se pueden cobrar permaneciendo en la fila.

<!-- prueba/02_apoyo.md -->

<a id="cap-02"></a>

### 2. Un apoyo único para cada dirección

Fijemos $c\in(0,1)$. Para un camino definimos la posición transversal $y(u)=i(u)-cu$ y el exceso aditivo

<a id="eq-02-01"></a>

$$
 Z_r=W-G(c)\Delta t+r\Delta y=W+r\Delta i-v(r)\Delta t,\qquad r\in I_c .
\tag{2.1}
$$

Probaremos que $I_c$ es un punto. El esquema de cruces y etapas procede de Janjigian, Rassoul-Agha y Seppäläinen, [*Differentiability of the shape function in the planar corner growth model*, v1](https://arxiv.org/pdf/2611.33433v1), §§3–7, en particular proposición 4.4 y lema 5.2. Damos el argumento para la regla de acceso de OSBD. En este capítulo la dirección es fija.

<a id="sec-02-9"></a>

#### 2.1. Cruces de duración prescrita

Para $R,\epsilon>0$ y $r=r_\pm$,

<a id="eq-02-02"></a>

$$
 \lim_{s\to\infty}\sup_{n>0,\,a,z\in\mathbb R}
 \mathbb P\{\exists\,\pi\text{ en }[a,a+n],\ |y-z|\le Rs
               \text{ en todo el tramo},\ Z_r>\epsilon s\}=0 .
\tag{2.2 · Cruce}
$$

Basta $a=z=0$ aumentando el radio en una unidad de escala por las traslaciones enteras en espacio. La cota se transmite a todas las pendientes del intervalo por linealidad.

Usamos este hecho elemental. En la malla cuadrada con pasos positivos de coordenada, si para todo conjunto finito $E$ la probabilidad de que todos sus vértices estén cerrados es $\le q^{|E|}$, para $q$ bastante pequeño hay probabilidad positiva de camino infinito abierto desde el origen. En efecto, si el origen está abierto y no hay tal camino, la región alcanzable es finita por ramificación finita. La frontera exterior de la unión de cuadrados unidad centrados en sus vértices admite un recorrido cerrado de aristas distintas con el conjunto a izquierda. Se sigue la cara no acotada del grafo conexo de todos los lados, en el que ninguna arista es puente porque pertenece a un cuadrado. Puede repetirse un vértice. De $m$ lados del recorrido, exactamente $m/2$ tienen normal exterior positiva en una coordenada por cierre. Los vecinos por esos lados están cerrados y cada uno se usa a lo sumo dos veces. Hay $\le C m^2 4^m$ recorridos por la distancia al origen y las elecciones de paso. Basta tomar $q$ con $q+\sum_{m\ge4}C m^2 4^m q^{m/4}<1$.

Si [(Cruce)](#eq-02-02) falla, en alguna sucesión $s\to\infty,n=n_s$ la probabilidad es $\ge p>0$. Usemos $e=1$ para el extremo mayor y $e=-1$ para el menor. Elegimos $m$ con $(1-p)^m\le q/2$, $D>2R+4$, $A=4mD$. En el vértice $(k_1,k_2)$ de capa $k=k_1+k_2$ empezamos en $t_k=k(n+Ls)$, con $L$ por fijar. Colocamos $m$ copias del tubo en las posiciones transversales

<a id="eq-02-03"></a>

$$
 \lfloor ct_k+e[A(k_1+2k_2)+lD]s\rfloor-ct_k,\qquad 1\le l\le m .
\tag{2.3}
$$

Pedimos éxito en alguna copia. Las pruebas usan regiones disjuntas dentro de una capa y tiempos disjuntos entre capas. Cada marca necesaria está en el tubo en el instante de su cobro.

En los $Ls$ siguientes pedimos conexión de toda fila terminal posible de esas copias a toda fila inicial de ambos sucesores, con $Z_r\ge-\epsilon s/2$. Para cada desplazamiento transversal $b$ se tiene $0<eb\le4As$ para $s$ grande. Las derivadas laterales de $G$ permiten tomar $L$ grande para que las direcciones pertenezcan a un compacto interior y

<a id="eq-02-04"></a>

$$
 Ls\,G(c+b/(Ls))\ge Ls\,G(c)-rb-\epsilon s/4 .
\tag{2.4}
$$

Por [(Forma)](#eq-01-05) con tolerancia $\epsilon/(4L)$ y unión sobre $O_m(s^2)$ parejas, la probabilidad de fallo tiende a cero. El ensayo sólo usa filas entre los extremos por monotonía. La anchura transversal necesaria es $O_{A,L,R}(s)$. Podemos colorear los vértices de la capa por $k_2$ módulo $B$ para un $B$ fijo, de modo que estas pruebas sean independientes dentro de un color, también entre capas. Son independientes de todos los ensayos de cruces.

Declaramos abierto un vértice si cumple los dos requisitos. Para $s$ grande el segundo falla con probabilidad $\le(q/2)^B$. En cada partición de $E$ según el tipo de fallo, retenemos del segundo tipo el color más numeroso, al menos la fracción $1/B$. La suma sobre particiones da la cota $q^{|E|}$. Con probabilidad positiva podríamos por tanto concatenar indefinidamente y obtener a tiempo $k(n+Ls)$ un exceso $\ge k\epsilon s/2$ en uno de $O_{s,n}(k+1)$ destinos. Contradice [(Forma)](#eq-01-05) para origen libre, con tolerancia fija $\epsilon s/(4(n+Ls))$ al crecer $k$.

<a id="sec-02-36"></a>

#### 2.2. La longitud que permite prolongar

Sean $r_0=(r_-+r_+)/2$, $K>0$ y $0<q_0<1$. Denotemos por $P_s(n)$ la probabilidad de algún camino en $[0,n]$ con $|y|\le3s$ y $Z_{r_0}\ge-Ks$. Tomamos el **primer** entero $N(s)\ge1$ con $P_s(N(s))\le q_0$. Para $s$ grande existe y

<a id="eq-02-05"></a>

$$
 N(s)/s\to\infty,\qquad N(s)\le\lceil s^3\rceil .
\tag{2.5 · Longitud}
$$

En efecto, hasta $n=\delta s$ con $\delta$ pequeño basta quedarse. Para $\delta s<n\le Cs$ dividimos en más de $4C+2$ trozos iguales, en número fijo, imponiendo las filas $\lfloor cu\rfloor$ en los cortes. Por monotonía se respeta el tubo. Por [(Forma)](#eq-01-05), con tolerancia $K/(4(C+1))$, y continuidad de $G$, la pérdida total cumple el requisito salvo error que tiende uniformemente a cero.

Para $n=\lceil s^3\rceil$ agregamos en el tubo una intensidad independiente $\gamma=(2K+4)/s^2$. El segundo momento de la densidad es $\le\exp(\gamma^2(6s+2)n)=O_K(1)$. Sobre el suceso original fijamos un camino testigo por enumeración y cobramos a lo largo de él todas las marcas nuevas, permaneciendo en ellas. Dado el ambiente original ganamos una $\mathrm{Pois}(\gamma n)$, mayor que $(K+1)s$ salvo $o(1)$. Por Cauchy–Schwarz $P_s(n)(1-o(1))$ está acotada por una constante por la raíz de la probabilidad original de un cruce con $Z_{r_0}>s$. Se aplica [(Cruce)](#eq-02-02).

Tomemos $s=2^k$ por mínimos sucesivos de $N(2^k)/2^{4k}$ desde un $k_0$ suficientemente grande. Hay infinitos y, para $s_j=2^{-j}s\ge2^{k_0}$,

<a id="eq-02-06"></a>

$$
 N(s_j)\ge2^{-4j}N(s).
\tag{2.6 · Récord}
$$

<a id="sec-02-53"></a>

#### 2.3. Dos tiempos elegidos por el camino

Sobre esta sucesión, con $n=N(s)$, para $C,R,\epsilon>0$ fijos,

<a id="eq-02-07"></a>

$$
 \sup_{a,z}\mathbb P\{\exists\,[u,v]\subset[a,a+Cn],\
   \exists\,\pi\text{ allí},\ |y-z|\le Rs,\
   \max(Z_{r_+},Z_{r_-})>\epsilon s\}\longrightarrow 0.
\tag{2.7 · Subtramo}
$$

Reducimos a $a=z=0$, $C\ge1$. Sea $Cn\le2^h<2Cn$, $l_j=2^{h-5j}$ y $j_*$ el último índice con $l_j\ge s^{9/10}$. Así $j_*\to\infty$, $2^{j_*}=O(s^{21/50})$, $s_j\ge c_1s^{29/50}$ para $j\le j_*$. Desde un entero fijo $J$ grande, $l_j<N(s_j)$ por [(Récord)](#eq-02-06).

Sea $\zeta=\min(c,1-c)/20$ y $d_j=\min(s_j,\zeta l_j)$. En cada intervalo de malla de paso $l_j$ contenido en $[-2^{h+1},3\cdot2^h]$ y para cada múltiplo $b$ de $d_j$ con $|b|\le(R+2)s$, pedimos conexión entre **todas** las filas extremas con $|y-b|\le2d_j$, de costo y desvío acotados por

<a id="eq-02-08"></a>

$$
 \max\{-Z_{r_-},-Z_{r_+},\sup|y-b|\}\le C_2(j+1)s_j .
\tag{2.8 · Red}
$$

La probabilidad total de excepción es $\le C_3 e^{-J}+o_s(1)$, con constantes independientes de $J$. Para probarlo, los números de intervalos y centros son cada uno $O(2^{5j})$ pues $n\ge s$. Tomemos $M_j=\lceil A(j+1)\rceil$ con $A$ tal que $\sum_{j\ge J}2^{10j}(1-q_0)^{M_j}\le C e^{-J}$. Sea $\lambda_j=\lceil B(j+1)s_j\rceil$ con $B$ tan grande que $(8M_j+7)s_j+2\le\zeta\lambda_j$.

Si $l_j\le 2\lambda_j$, las velocidades pedidas distan a lo sumo $4\zeta$ de $c$ y basta acceso, por no negatividad del premio y monotonía de la fila. En otro caso, en el intervalo central dejando $\lambda_j$ a cada lado, colocamos $M_j$ tubos de radio $3s_j$ con centros $b+8m s_j$ para $1\le m\le M_j$, redondeados de forma que en el comienzo central la fila del centro sea entera. Las pruebas son independientes, con probabilidad de éxito mayor que $q_0$ por ser la duración un entero positivo menor que $N(s_j)$. En un éxito se pierde a lo sumo $(K+6|r_+-r_-|)s_j$ en ambos apoyos. En cada borde conectamos todas las filas consultadas a todas las posibles del tubo con la orientación correspondiente. Las velocidades distan a lo sumo $\zeta$ de $c$ y el costo y desvío son $O(\lambda_j)$. El fallo de acceso en cualquiera de las construcciones es despreciable por unión polinómica y duraciones $\ge c_2 s^{29/50}$. Los fallos centrales se suman con la elección de $M_j$.

Para prolongar hacia el futuro desde un punto $(i,u)$ de transversal $y$, nos quedamos hasta $\lceil u\rceil$ y llegamos al primer múltiplo $t'$ de $l_{j_*}$ posterior o igual a $\lceil u\rceil+l_{j_*}$ en la fila $\lfloor ct'+y\rfloor$. Hacia el pasado usamos $\lfloor u\rfloor$ y el último múltiplo anterior o igual a $\lfloor u\rfloor-l_{j_*}$. Las parejas entre tiempos enteros se piden simultáneamente por acceso, con un número polinómico de pruebas y duraciones entre $l_{j_*}$ y $2l_{j_*}$. La pérdida y el desvío son $O(l_{j_*})=o(s)$. Enlazamos después cada malla con la anterior en el sentido de la prolongación, hasta $J$, con a lo sumo 31 pasos por nivel. Usamos siempre la misma transversal de partida, redondeando la fila en cada tiempo. El múltiplo $b$ más próximo a esa transversal sirve en [(Red)](#eq-02-08) porque $d_j$ diverge uniformemente. Los tiempos caben en la extensión prevista. En cada lado el costo y el desvío relativos al punto de partida son a lo sumo

<a id="eq-02-09"></a>

$$
 C_4 s\sum_{j>J}(j+1)2^{-j}+o(s).
\tag{2.9}
$$

Fijamos $J$ grande para que sean $\le\min(1,\epsilon/4)s$. Un éxito en [(Subtramo)](#eq-02-07) daría entonces un cruce de exceso $>\epsilon s/2$ dentro de radio $(R+1)s$ entre una de $O(2^{10J})$ parejas de tiempos deterministas. Aplicamos [(Cruce)](#eq-02-02) a $J$ fijo y luego enviamos $J$ a infinito.

<a id="sec-02-79"></a>

#### 2.4. Etapas y repeticiones

Supongamos $\kappa=(r_+-r_-)/2>0$. Fijemos $K=\kappa$, $h_0=\kappa s/4$ y $q_0$ tan pequeño que $30(4q_0)^{1/10}<1$. Usamos $n=N(s)$ como en [(Subtramo)](#eq-02-07). Para la celda inicial $mn\le u<(m+1)n$, $bs\le y<(b+1)s$, la caja asociada tiene intervalo $[mn,(m+3)n]$ y radio $3s$ alrededor de $\lfloor c(m+1)n+bs\rfloor-c(m+1)n$. El ensayo es la unión de dos condiciones sobre caminos contenidos en ella.

1. En el intervalo completo del medio hay uno con $Z_{r_0}\ge-4h_0$.
2. En algún subintervalo hay uno con $\max(Z_{r_-},Z_{r_+})>h_0$.

La probabilidad es $\le2q_0$ para $s$ grande por traslación exacta en la primera condición y [(Subtramo)](#eq-02-07) en la segunda.

En un camino desde cero hasta tiempo $T$ terminamos cada etapa a las $2n$ unidades de duración o al primer desplazamiento transversal de módulo al menos $s$, lo que ocurra antes. Quedan $M\ge T/(2n)-1$ etapas completas y un resto posiblemente vacío. Hay sólo finitos saltos y la deriva entre ellos es $-c$. El desplazamiento transversal hasta cada terminación es a lo sumo $s+1$ en módulo, por lo que la etapa cabe en su caja. Una etapa completa con $Z_{r_0}>-2h_0$ certifica su ensayo. Para salida transversal usamos $\max Z_{r_\pm}=Z_{r_0}+\kappa|\Delta y|$. Para salida temporal, si pierde más de $4h_0$ en el intervalo del medio, una de las otras dos piezas supera $h_0$ en el precio medio.

En cada etapa y en el resto reiniciamos el conteo del exceso medio cada vez que supera $h_0$. Cada fragmento así cerrado da un certificado propio de la segunda condición y gana a lo sumo $2h_0$ porque los saltos son $\le1+|r_0|$ y el exceso decrece entre marcas. Sea $D$ su número, aumentado a uno si era cero en una etapa completa de exceso $>-2h_0$ usando el certificado anterior. Así

<a id="eq-02-10"></a>

$$
 Z_{r_0}(\text{etapa})\le-2h_0+5h_0D,\qquad
 Z_{r_0}(\text{resto})\le h_0+5h_0D.
\tag{2.10}
$$

Los certificados usan marcas disjuntas por la convención de corte, incluso en celdas repetidas. El índice temporal avanza en $0,1,2$ y el transversal cambia en a lo sumo dos. Hay a lo sumo $15^M$ listas. Si el exceso total supera $-Mh_0$, hay más de $(M-1)/5$ certificados. Conservamos $d=\lfloor M/10\rfloor$ distribuidos en a lo sumo $2^{M+d}$ formas entre etapas y resto. Por [(BK)](#eq-01-16) en la unión de las cajas de cada lista, la probabilidad de existencia de tal camino se acota por

<a id="eq-02-11"></a>

$$
 \sum_{M\ge T/(2n)-1}15^M 2^{M+d}(2q_0)^d=o_T(1)
\tag{2.11}
$$

a $s,n$ fijos. En cambio [(Forma)](#eq-01-05) hacia $\lfloor cT\rfloor$ da con alta probabilidad exceso mayor que $-h_0 T/(4n)$ usando tolerancia $h_0/(8n)$ y continuidad. Esto es imposible para $T\ge4n$.

Queda demostrado que $I_c=\{r(c)\}$. Por compacidad local y unicidad, $r(c)$ es continua y no decreciente. Así $G\in C^1(0,1)$ y $G'(c)=-r(c)$. El desarrollo de primer orden es localmente uniforme por continuidad de la derivada. Todavía es necesario excluir que varias direcciones tengan el mismo precio.

<!-- prueba/03_equilibrio.md -->

<a id="cap-03"></a>

### 3. Equilibrio y ruido temporal

<a id="sec-03-3"></a>

#### 3.1. Gradientes, densidad y orden

Escribimos $\eta_i=h_{i-1}-h_i$, $f(x)=1+x^+$, $R(x)=x-f(x)=\min(x,0)-1$. En una marca de $i$ se envía $f(\eta_i)$ a $i+1$ y queda $R(\eta_i)$ en $i$. Ambas funciones son no decrecientes. Para la corriente $J_i(t)=h_i(t)-h_i(0)$,

<a id="eq-03-01"></a>

$$
 \eta_i(t)=\eta_i(0)+J_{i-1}(t)-J_i(t).
\tag{3.1 · Conservación}
$$

En gradientes enteros con la topología producto la dinámica es Feller. Para un número finito de coordenadas finales sólo importa un intervalo inicial aleatoriamente finito, por el alcance. La convergencia de estados iniciales implica la de los finales casi seguramente en acoplamiento común y se aplica convergencia dominada a funciones continuas acotadas.

Consideremos leyes invariantes por traslaciones y por esta evolución, de primer momento absoluto finito. Con media $m$ y flujo $j'=\mathbb E f(\eta_0)$ se tiene $\mathbb E J_0(t)=tj'$ por compensación. Dado el ambiente posterior al corte, la esperanza del máximo sobre la entrada anclada domina el máximo con la entrada media. Así $j'\ge v_t(m)$ para todo $t$ y

<a id="eq-03-02"></a>

$$
 \mathbb E\mathcal C_c(\eta_0)=j'-cm\ge v(m)-cm\ge G(c),
 \quad \mathcal C_c(x)=1+(1-c)x^++cx^- .
\tag{3.2 · Costo}
$$

La densidad espacial de Birkhoff es común a ambos semiejes y se conserva casi seguramente en cada tiempo fijo. En efecto, $J_{\pm n}(t)/n\to0$ casi seguramente por integrabilidad, traslación y suma de colas en [(Conservación)](#eq-03-01). Al condicionar en la densidad se conserva por tanto la invariancia, primero en cilindros de una familia numerable y tiempos racionales y después por continuidad por la derecha. La media condicionada es esa densidad. En igualdad en [(Costo)](#eq-03-02) cada componente minimiza casi seguramente, luego tiene densidad $r=r(c)$ por unicidad del apoyo. Recíprocamente en una ley de densidad determinista $r$, $J_0(t)/t\to v(r)$ en probabilidad por [(Caminos)](#eq-01-02). Los incrementos unitarios estacionarios integrables dan por Birkhoff el mismo límite casi seguro y en media, hacia el futuro y, en una realización bilateral, hacia el pasado cambiando de signo. La monotonía interpola los tiempos. Así $j'=v(r)$.

Dos o más de esas leyes se pueden acoplar en equilibrio de relojes comunes. Se promedian los estados en el tiempo partiendo del producto. Hay ajuste por las marginales y todo límite es invariante por Feller y por el desplazamiento del promedio. Para dos copias, $\delta_i=\eta_i-\xi_i$, $L_i=f(\eta_i)-f(\xi_i)$, las partes enviada y retenida tienen el mismo signo débil. En cualquier acoplamiento invariante por traslación la compensación da

<a id="eq-03-03"></a>

$$
 \mathbb E|\delta_0(t)|-\mathbb E|\delta_0(0)|
   =-\int_0^t\mathbb E\{|L_0|+|\delta_1|-|L_0+\delta_1|\}(s)\,ds .
\tag{3.3 · Cancelación}
$$

En equilibrio casi seguramente no hay cancelaciones en ningún salto. Si hubiera signos contrarios en $i<j$ fijamos los valores en un cilindro de masa positiva de $i-1$ a $j$. Congelamos $i-2$ y $j$. Para $l=i,\ldots,j-1$ hacemos sonar $l-1$ hasta que en $l$ ambas componentes sean positivas y entonces hacemos sonar $l$. Cada envío agrega al menos uno. Sin cancelación previa la discrepancia de $i$ conserva su signo y viaja íntegra hasta $j$, donde forzaría cancelación. La lista finita prescrita, sin otros anillos en la banda, tiene probabilidad positiva. Se sigue el orden global. Densidades deterministas distintas fijan la orientación. A igual densidad la media espacial de $|\delta|$ es cero y por Birkhoff hay igualdad. Esto prueba unicidad al realizar la densidad.

Para una ley ya realizada, dos copias independientes con futuro común satisfacen $\mathbb E|\delta_0(t)|\downarrow0$. En efecto los límites del promedio son diagonales y hay integrabilidad uniforme por las marginales fijas. En la dinámica bilateral estacionaria construida por consistencia en ventanas, condicionalmente a los relojes de $(-t,0]$ las dos copias desde $-t$ dan en cero muestras independientes de la misma ley condicional. Para cada indicador de valor en una coordenada, el promedio de su varianza condicional tiende a cero. La convergencia de martingalas muestra que el estado es función del pasado de los relojes. La representación conmuta con traslaciones por unicidad condicional. Podemos usar versiones así para cualquier lista finita de pendientes, ordenadas por el argumento anterior.

<a id="sec-03-30"></a>

#### 3.2. Tándem con entrada simple

Fijemos $r=r(c)$, $j=v(r)>1$. En la fila cero usemos como altura una entrada de Poisson bilateral de tasa $j$ y saltos unitarios anclada en cero. En las siguientes filas usemos relojes independientes de tasa uno, independientes de la entrada. Definimos

<a id="eq-03-04"></a>

$$
 h_k(t)=\sup_{s\in N_k,\ s\le t}\{h_{k-1}(s)+1+N_k(s,t]\},\qquad k\ge1 .
\tag{3.4 · Tándem}
$$

Para cada $k$ fijo las diferencias con la entrada son estacionarias en tiempo y tienen colas exponenciales. Por abajo, seguir las últimas marcas da $h_k(t)\ge h_0(t-\Gamma_k)+k$, donde $\Gamma_k$ es una suma de $k$ exponenciales independientes de tasa uno, independiente de la entrada. Por arriba, para $t-s\in[l,l+1)$ un candidato menos $h_0(t)$ es a lo sumo

<a id="eq-03-05"></a>

$$
 h_{k-1}(t-l)-h_0(t-l)+1+N_k(t-l-1,t]
                     -[h_0(t)-h_0(t-l)] .
\tag{3.5}
$$

Las alturas son no decrecientes por la fórmula. Por inducción el primer término de diferencia tiene cola exponencial y los conteos tienen medias $l+1,jl$. La probabilidad de exceder $z\ge0$ es $\le C_k e^{-d_k(l+z)}$ repartiendo entre los errores la tolerancia $z+(j-1)l-2$ y aplicando Chernoff. El mismo cálculo con umbral $-(j-1)l/2$ para $l$ grande muestra que el máximo se alcanza. Se construye en tiempos enteros y entre ellos por la recursión en las marcas. La estacionariedad de las diferencias se sigue por traslación. Son causales, aunque el ancla de la altura sea posterior. Para $k\ge1$ la regla de salto es la original. De la media constante de $h_k-h_0$ y compensación,

<a id="eq-03-06"></a>

$$
 \mathbb E[h_k(t)-h_k(0)]=jt,\qquad \mathbb E f(\eta_k)=j .
\tag{3.6 · Tasa}
$$

<a id="sec-03-48"></a>

#### 3.3. Límite espacial del tándem

Fijemos $z<r$, de modo que $v(z)<j$ por la positividad de las subderivadas. Toda opción nace en la fila cero a tiempo $-u$ al pasar a la primera. Para $m-1\le u<m$ se prolonga hacia atrás por permanencia en cero usando allí un reloj auxiliar independiente de tasa uno. Completamos la recta hacia la izquierda con relojes independientes. Para el máximo afín $W_m^{(n)}$ al destino $n$ en ese ambiente, independiente de la entrada,

<a id="eq-03-07"></a>

$$
 h_n(0)+zn\le\sup_{m\ge1}\{h_0(1-m)+W_m^{(n)}(z)\}.
\tag{3.7}
$$

Por [(Recta)](#eq-01-10) para $\theta>0$ pequeño,

<a id="eq-03-08"></a>

$$
 \mathbb E e^{\theta(h_n(0)+zn)}
 \le\sum_{m\ge1}\exp\{j(m-1)(e^{-\theta}-1)
                     +m(\theta v(z)+C_z\theta^2)\}\le C_{j,z}.
\tag{3.8}
$$

La derivada en cero del coeficiente de $m$ es $v(z)-j<0$. Dividiendo la cota de la media por $n$ y luego enviando $z\uparrow r$ resulta $\limsup_n\mathbb E h_n(0)/n\le-r$.

Veamos el sistema desde una fila uniforme entre uno y $n$, completando las filas no positivas originales con gradientes cero. Por telescopado y [(Tasa)](#eq-03-06) el costo medio en el origen es

<a id="eq-03-09"></a>

$$
 j+c\,\mathbb E h_n(0)/n,\qquad
 \limsup_n\{j+c\,\mathbb E h_n(0)/n\}\le G(c).
\tag{3.9}
$$

El mismo límite superior acota el costo medio en cualquier coordenada fija, ampliando la suma no negativa por un número fijo de filas. Como $0<c<1$ hay ajuste en cada coordenada y en el producto numerable. Todo límite es invariante por traslación y por la evolución. Para esta última, a tiempo positivo fijo truncamos el cono de dependencia por la cola de Poisson. Con probabilidad tendiente a uno las filas de la ventana truncada están en el interior del tándem y se aplica estacionariedad temporal. Fatou y [(Costo)](#eq-03-02) fuerzan igualdad en el límite y convergencia de las medias de los costos. Por el primer apartado existe un único límite $\mu_r$ de densidad determinista $r$ y $\mathbb E h_n(0)/n\to-r$. Convergen los primeros momentos absolutos en cada fila por truncación. Por el mismo corte en el cono convergen conjuntamente las alturas relativas en listas finitas de espacio y tiempo. Sus corrientes no negativas en filas positivas tienen medias $jt$ que convergen a la media límite, por tanto también hay integrabilidad uniforme.

En la recta, los incrementos bilaterales de la altura de $i-1$ son independientes de todo $N_i$. Basta construir en una ventana que comience antes de los dos tramos consultados y usar la dependencia unilateral. En [(Caminos)](#eq-01-02), en la fila $i$, la opción de permanecer desde $-T$ hasta tiempo $t$ tiende a $-\infty$ por la ley bilateral de corriente y $j>1$. Se recupera [(Tándem)](#eq-03-04) en cada fila. En particular la transformación de una entrada temporal de equilibrio por un reloj independiente preserva la ley de los incrementos. No se supone independencia entre los saltos de esa entrada.

<a id="sec-03-72"></a>

#### 3.4. Mover una inserción

En el tándem tomemos $F=h_p(t)$, $G_0=h_q(0)$, $1\le p\le q$, $t>0$, y $Q(t)=F-G_0$. Para $\Phi$ convexa Lipschitz en los enteros y $\phi(x)=\Phi(x+1)-\Phi(x)$ probaremos

<a id="eq-03-10"></a>

$$
 \mathbb E[\Phi(Q(t)+f(\eta_p(t)))-\Phi(Q(t))]
             \ge j\mathbb E\phi(Q(t)).
\tag{3.10 · Generador}
$$

La comparación es a tiempos deterministas. El siguiente cálculo por capas será útil también para otros pares de destinos.

Anclamos la entrada antes de la ventana de inserciones. Cambiar el ancla traslada las dos alturas por igual. Sea $h=(F,G_0)$ y $h^i$ el par con una marca añadida en la fila $i$ a tiempo $u\le t$, con respuesta $A=h^i-h\ge0$. Por monotonía y contracción en norma supremo, ambas coordenadas están acotadas por $f(\eta_i(u-))$ en el interior, por uno en la entrada. Definamos

<a id="eq-03-11"></a>

$$
 \begin{aligned}
 P(h,A)&=\sum_{w=1}^{A_F}
  \phi\big(F+(A_F-w)^+-G_0-(A_G-w)^+\big),\\
 K(u)&=\mathbb E\sum_{i=0}^q\lambda_i P(h,h^i-h),
              \qquad \lambda_0=j,\quad\lambda_i=1\ (i\ge1).
 \end{aligned}
\tag{3.11 · Capas}
$$

Recorremos $w$ en orden decreciente. En cada paso que agrega uno en $F$ se lee $\phi$ antes del incremento. Para $u>0$ se tiene $A_G=0$ y la suma telescopa. En $u=t$ sólo la fila $p$ influye y se obtiene el primer miembro de [(Generador)](#eq-03-10). En el paso por cero se quita la respuesta en $G_0$ con variación no negativa por monotonía de $\phi$. El intercambio con esperanza en el corte se justifica por la cota $1+(h_{i-1}(1)-h_i(-1))^+$ para el tamaño interior a distancia de tiempo $\le1$ de cero, integrable por [(Tándem)](#eq-03-04).

**Cruzar una arista.** Dentro de cada intervalo sin lecturas movemos la inserción hacia tiempos crecientes. Los operadores en filas no contiguas conmutan y en una misma fila son idénticos. Sólo cambian las respuestas al cruzar marcas de filas adyacentes. Para la arista $i,l=i+1$ integramos la marca real por [(Inserción)](#eq-01-15), en el fondo sin ella. Los superíndices se leen por orden de aplicación. Escribimos, coordenada a coordenada,

<a id="eq-03-12"></a>

$$
 H=h^{li}=h^i\vee h^l,\qquad U=H-h^i,\quad X=H-h^l,\quad d=h^{il}-H .
\tag{3.12}
$$

En el primer orden no se pueden usar ambas marcas en un solo camino, en el segundo se puede además transmitir la nueva altura de $i$ a $l$ ganando uno. Vale también para la entrada que sube una unidad. En particular $d\ge0$. La variación de $K$ es la integral de la suma sobre aristas de $\lambda_i\lambda_l$ por la esperanza de

<a id="eq-03-13"></a>

$$
 P(H-U,U+d)-P(H-U,U)-P(H-X,X+d)+P(H-X,X).
\tag{3.13 · Intercambio}
$$

La inserción en $l$ al cruzar $i$ pasa del orden $li$ a $il$, la de $i$ al cruzar $l$ hace lo contrario. La fórmula se obtiene sumando los saltos entre los tiempos de lectura. Los costos de dos inserciones son a lo sumo la suma de los dos incrementos simples en sus filas por contracción. En un tándem finito [(Tasa)](#eq-03-06) justifica la integración absoluta. Para $u>0$ el telescopado en el único destino activo da cero.

Para $u<0$ escribamos $b_i',b_l'$ para las alturas que producen las respectivas marcas simples en sus filas, $P_i^a$ para el premio desde $i$ hasta el destino $a=F,G_0$ en el futuro, permitiendo $-\infty$ y usando en cero el conteo de la entrada. Entonces

<a id="eq-03-14"></a>

$$
 L_a=b_i'+P_i^a,\quad R_a=1+b_i'+P_l^a,\quad
 X_a=(L_a-h_a^l)^+,\qquad d_a=(R_a-H_a)^+ .
\tag{3.14}
$$

Se tiene $d_a\le D=(1+b_i'-b_l')^+$, con igualdad si $U_a>0$ porque entonces $H_a=b_l'+P_l^a$. Las capas $w>D$ de $U+d$ recorren exactamente $U$ en ambas coordenadas y las restantes recorren $d$ desde $H$. Esto sigue de $(U_a+d_a-w)^+=(U_a-(w-D))^+$ para $w>D$ y $=U_a+(d_a-w)^+$ para $w\le D$. Por tanto [(Intercambio)](#eq-03-13) vale

<a id="eq-03-15"></a>

$$
                  P(H-X,X)+P(H,d)-P(H-X,X+d).
\tag{3.15 · Resto-X}
$$

Si $d_F>0$ y $X_G>0$ hay caminos de $l$ a $F$ y de $i$ a $G_0$. En cero el primero está a la izquierda de $q$ o en $q$, ya que $p\le q$. Por cruce existen también las otras dos conexiones y $R_F-L_F\le R_G-L_G$. Luego $d_F\le(R_F-L_F)^+\le(R_G-L_G)^+=d_G$ por $X_G>0$. Así

<a id="eq-03-16"></a>

$$
                       d_F>d_G\quad\Longrightarrow\quad X_G=0.
\tag{3.16 · Orden-X}
$$

Antes del paso en $F$ desde el nivel $H_F+z$ para $-X_F\le z<d_F$, las alturas de la otra coordenada menos $H_G$ en el recorrido separado y en el conjunto son

<a id="eq-03-17"></a>

$$
 C(z)=\begin{cases}\max(-X_G,z),& z<0,\\
                (d_G-d_F+z)^+,& z\ge0,\end{cases}
 \qquad A(z)=\max(-X_G,d_G-d_F+z).
\tag{3.17}
$$

Si $d_G\ge d_F$ se tiene $C\le A$. En el otro caso son iguales por [(Orden-X)](#eq-03-16). Al restar la otra coordenada y usar $\phi$ creciente resulta [(Resto-X)](#eq-03-15) no negativo.

**Pasado remoto.** Para $\phi=1$ la variación total es nula, también al pasar por cero. Por [(Tasa)](#eq-03-06) la masa media total de las respuestas en $F$ es $j$ en todo tiempo. Cuando $u\to-\infty$, una marca de la entrada produce finalmente uno en ambos destinos casi seguramente. Basta tomar caminos que realizan [(Tándem)](#eq-03-04) y abandonan la entrada después de $u$, y usar la cota por uno. Podemos cambiar el ancla al retroceder porque $Q$ y las respuestas calculadas desde antes de la inserción son invariantes por ese cambio. La entrada agota por sí sola la masa media en el límite. La contribución de las demás filas tiende a cero por acotación de $\phi$. Así $K(-\infty)=j\mathbb E\phi(Q(t))$, lo que demuestra [(Generador)](#eq-03-10).

<a id="sec-03-131"></a>

#### 3.5. Orden convexo y cota inferior

Sea $\Pi_j$ un proceso de Poisson de tasa $j$ independiente. Aplicamos [(Generador)](#eq-03-10) en el tiempo $u$ al test $\Phi_u(x)=\mathbb E\Phi(x+\Pi_j(t-u))$, convexo con la misma cota de Lipschitz. Como $\partial_u\Phi_u=-j\Delta\Phi_u$ para la diferencia hacia adelante, por compensación $\mathbb E\Phi_u(Q(u))$ es no decreciente en $0\le u\le t$. La integrabilidad se sigue de [(Tasa)](#eq-03-06) y los tiempos de lectura fijos no son marcas casi seguramente. Las medias coinciden por [(Tasa)](#eq-03-06). Promediamos sobre $1\le p\le n$, $q=p+m$ a $m\ge0$ fijo. Pasamos al límite con los primeros momentos ya justificados. En la recta bajo $\mu_r$, para $Q(t)=h_0(t)-h_m(0)$ resulta

<a id="eq-03-18"></a>

$$
          Q(t)\ \ge_{\rm cx}\ Q(s)+\Pi_j(t-s),\qquad 0\le s\le t .
\tag{3.18 · Poisson-cx}
$$

El orden es para tests convexos Lipschitz, con igualdad de medias. Usando $m=s=0$ y el módulo centrado,

<a id="eq-03-19"></a>

$$
 \mathbb E|J_0(t)-jt|\ge\mathbb E|\Pi_j(t)-jt|
                    \sim\sqrt{2jt/\pi}.
\tag{3.19 · Ruido}
$$

El equivalente usa el límite normal y la cota de segundo momento normalizado. La construcción no requirió segundos momentos de los gradientes de la recta.

<!-- prueba/04_listas.md -->

<a id="cap-04"></a>

### 4. Una martingala para precios de llegada

<a id="sec-04-3"></a>

#### 4.1. Masa total de las respuestas

Sea $z=r(c)$ un precio realizado en alguna dirección interior y $j_z=v(z)$. Sólo necesitamos que $z$ sea acotado y que existan los equilibrios ordinarios integrables usados a continuación. En particular

<a id="eq-04-01"></a>

$$
 \mathbb E_{\mu_z}|\eta_0|=2(j_z-1)-z
\tag{4.1}
$$

está acotada uniformemente en tales precios. Para una lista $A$ de soporte viable finito no vacío, completada por $-\infty$, escribimos

<a id="eq-04-02"></a>

$$
 V_z(A)=\mathbb E_{\mu_z}\max_i\{A_i+h_i\},\qquad h_0=0 .
\tag{4.2}
$$

Sea $A_s$ el resultado de propagar $A$ hacia el pasado por $s$. Por cada marca inversa de $i$ se aplica $R_i$, que sustituye $A_i$ por $1+A_i$ y $A_{i-1}$ por $\max(A_{i-1},1+A_i)$ usando los valores previos. Es la operación adjunta de actualizar $h_i$ en el máximo. Para $p_i(A)=V_z(R_i A)-V_z(A)$,

<a id="eq-04-03"></a>

$$
                   p_i\ge0,\qquad \sum_i p_i=j_z .
\tag{4.3 · Masa}
$$

En efecto en la evolución directa sin reanclar, la media del máximo a lista fija aumenta en $j_z t$ por estacionariedad de las diferencias y la media de la altura de cero. Sólo los relojes en el soporte modifican directamente el máximo. Su incremento está acotado por $f(\eta_i)$ y su media a cada tiempo fijo es $p_i$ por estacionariedad. La compensación prueba [(Masa)](#eq-04-03).

En la filtración de los relojes revelados hacia atrás,

<a id="eq-04-04"></a>

$$
                  M_s=V_z(A_s)-V_z(A)-j_zs
\tag{4.4 · Martingala}
$$

es una martingala de saltos entre cero y $j_z$, con tasa de variación cuadrática predecible $\sum p_i^2\le j_z^2$. Se localiza en el número de marcas efectivas y la cota de segundo momento permite retirar el corte, pues el alcance implica no explosión. La deriva relativa de su exponencial de parámetro $\theta$ es

<a id="eq-04-05"></a>

$$
         \sum_i(e^{\theta p_i}-1-\theta p_i)
                  \le e^{\theta j_z}-1-\theta j_z .
\tag{4.5}
$$

La desigualdad se sigue por convexidad y [(Masa)](#eq-04-03) para ambos signos. Descontamos esta tasa y usamos Fatou al quitar el corte. Para la lista de único valor cero en la fila cero, $V_z(A_s)\ge W_s(z)$ por Jensen en la entrada. Se deduce

<a id="eq-04-06"></a>

$$
 \mathbb E e^{\theta(W_s(z)-j_zs)}
           \le \exp\{s(e^{\theta j_z}-1-\theta j_z)\},\qquad\theta\ge0 .
\tag{4.6 · Techo}
$$

<a id="sec-04-37"></a>

#### 4.2. Traslación de una entrada de prueba

Sean $b>0$ y $m$ entero con $0\le m\le b$. Ponemos $a=bj_z-zm$ y

<a id="eq-04-07"></a>

$$
            D=\mathbb E(a-H^+_{0,b}(0,m))^+ .
\tag{4.7}
$$

Para toda lista de soporte viable finito tenemos $\mathbb E|M_b|\le 2j_z D$. Tomemos una entrada $\xi$ de ley $\mu_z$ anclada en cero, independiente de los relojes. Sea

<a id="eq-04-08"></a>

$$
           F_q=\max_i\{A_i+\xi_{i-q}\},\qquad q=0,\ldots,m .
\tag{4.8}
$$

Para el paso de una fila, definimos también $F_1$ si $m=0$. Sea $F_0^{[i]}$ el nuevo máximo al actualizar una vez la fila $i$ en la entrada sin reanclar. Entonces

<a id="eq-04-09"></a>

$$
        1+(F_1-F_0)^+\le \sum_i (F_0^{[i]}-F_0).
\tag{4.9}
$$

Los sumandos son no negativos. Actualizar un ganador de $F_0$ aporta al menos uno, y actualizar uno de $F_1$ aporta al menos $1+F_1-F_0$. Basta el mayor de esos dos aportes. El miembro derecho tiene media $j_z$ por [(Masa)](#eq-04-03). Las diferencias no cambian por reanclaje. Por traslación espacial de los gradientes y suma de los pasos,

<a id="eq-04-10"></a>

$$
        \mathbb E(F_m-F_0)^+\le m(j_z-1),\qquad
        \mathbb E F_m=V_z(A)+zm .
\tag{4.10}
$$

Sea $Q_b=\max_i(A_i+h_i(b))$ a partir de esa entrada. Su media en la entrada sola es $V_z(A_b)$ por la adjunción. Elegimos un ganador $x$ de $F_m$ antes de ver los relojes. Con acceso, $Q_b\ge F_m+H_{0,b}(x-m,x)$. Si falta acceso, usamos $Q_b\ge F_0$ por todas las verticales. La ley de la conexión, dada la entrada, es la misma que a fila fija. Denotemos por $p$ la probabilidad del fallo. Como $j_z\ge 1+z^+$, se tiene $a\ge b$ y $D\ge pa\ge pm$. Por Jensen para la parte negativa al promediar $Q_b-F_m-a$ en la entrada,

<a id="eq-04-11"></a>

$$
       \mathbb E M_b^-\le D+p\mathbb E(F_m-F_0)^+
                              \le j_z D.
\tag{4.11}
$$

En efecto, $D$ ya incluye el costo $a$ en el fallo. El centrado da la cota.

<a id="sec-04-65"></a>

#### 4.3. Oscilación en tramos

Sean $B_1\ge 1+D$, $L>0$, $n=\lceil L/b\rceil$. Para toda lista de soporte viable finito no vacío se cumple

<a id="eq-04-12"></a>

$$
 \mathbb P\{\sup_{s\le L}|M_s|> xB_1\sqrt n\}
        \le C e^{-d\min(x^2,x\sqrt n)},\qquad x\ge0 .
\tag{4.12 · Oscilación}
$$

En particular la cola es a lo sumo $C'e^{-d x}$.

Desde cualquier parada acotada, la lista observada tiene soporte viable finito y por la propiedad fuerte de Markov vale el control condicional de primera norma $C_0B_1$ para el incremento en las siguientes $b$ unidades. Por Doob para el módulo, la probabilidad condicional de alcanzar distancia $2C_0B_1$ en ese plazo es a lo sumo $1/2$. Dividimos $[0,L]$ en $n$ tramos deterministas de duración a lo sumo $b$. Reiniciando a cada llegada en el mismo tramo y usando que el exceso es a lo sumo $j_z$, el supremo desde el comienzo del tramo tiene cola exponencial condicional en unidades de $B_1$. Es lícito prolongar los relojes independientemente si quedan menos de $b$ unidades.

El incremento $U$ del tramo tiene media condicional nula, luego por Taylor y la cola su momento exponencial condicional está acotado por $\exp(C_1\theta^2 B_1^2)$ para $|\theta|B_1\le d_1$. Iteramos en los $n$ tramos y aplicamos la desigualdad maximal para ambas exponenciales de la martingala en todo $[0,L]$. Se obtiene la cota $2\exp(C_1 n\theta^2 B_1^2-|\theta|xB_1\sqrt n)$. Basta tomar $|\theta| B_1=\min(d_1,x/(2 C_1\sqrt n))$ para $x>0$.

Con $Z_z=W+z\Delta i-j_z\Delta t$ para un camino, [(Oscilación)](#eq-04-12) controla también la parte positiva de su supremo a **destino fijo** y tiempo inicial variable, pues por Jensen está dominada por el supremo de la martingala desde una sola fila. Para **origen fijo** $i$ y tiempo de llegada variable, reflejamos filas e invertimos el tiempo. La lista original de cobros de una trayectoria hasta $y$ empieza en $i$ o $i+1$, termina en $y$ si no es vacía, y tiene pasos de cero o uno. La lista invertida se puede cobrar desde $-y$ hasta $-i$ o $-i-1$, permitiendo permanencias adicionales. La diferencia de términos de precio es a lo sumo $|z|$. La lista vacía usa la vertical. Por ello bastan dos destinos fijos en la imagen, absorbiendo $|z|$ en las constantes. En un extremo variable que cobre una marca, al invertir puede quedar en el borde abierto. Se prolonga por permanencia una duración que decrece a cero, salvo marca en el borde determinista del horizonte, suceso nulo. El supremo incluye por aproximación los cortes laterales de las marcas y se obtiene con tiempos densos numerables y sus límites. El proceso adaptado a la lectura inversa se toma por derecha, lo cual no altera las lecturas deterministas.

<!-- prueba/05_semilla.md -->

<a id="cap-05"></a>

### 5. Del máximo libre a una semilla prescrita

Antes de usar curvatura obtenemos simultáneamente para todos los pares de filas en $[0,\lceil T\rceil]$ de separación $n$ con $n/T\in K\Subset(0,1)$, a $T\ge1$,

<a id="eq-05-01"></a>

$$
 \mathbb P\left\{\max_{i,j:\,j-i=n,\ n/T\in K}
  |H_{0,T}(i,j)-T G(n/T)|>z\right\}
 \le C_K(1+T)e^{-d_K z^2/T},\qquad 0\le z\le T .
\tag{5.1 · Puntual}
$$

En el máximo se entienden incluidas todas las separaciones indicadas. Si se usa $H^+$ se puede admitir todo $z\ge0$ con $\min(z^2/T,z)$ en el exponente. En particular el error máximo con ese piso tiene norma $p$ acotada por $C_{K,p}\sqrt{T\log(\mathrm e+T)}$ para cada $p$ finito.

<a id="sec-05-12"></a>

#### 5.1. Erosión de ambos extremos

Escribamos $\mathcal G(t,x)=\inf_r\{tv(r)-rx\}$, homogénea y cóncava. Es finita para $0\le x\le t$ y $-\infty$ fuera por las cotas lineales para $v$. Sea $J(r)=v(r)-r/2$, entre $1+|r|/2$ y $C(1+|r|)$. Fijamos $L^2=\log(\mathrm e+T)+u$ con $0\le u\le b_0 T$ y $\delta_t=L\sqrt t$. Usamos $t=T,(2/3)T,\ldots$ hasta el primer tiempo $\le100 C_0^2 L^2$ inclusive. Tomamos primero las constantes de las estimaciones, luego $b_0$ pequeño y $T$ grande para que el primer nivel supere ese umbral.

Para cada tiempo no terminal pedimos en su losa final de duración $\tau=t/3$, simultáneamente para todo destino de la ventana y todo $r\in\mathbb R$, que el máximo afín $W$ satisfaga

<a id="eq-05-02"></a>

$$
             |W(r)-\tau v(r)|\le e J(r),\qquad e=K_0\delta_\tau .
\tag{5.2 · Losa-afín}
$$

Incluimos la duración total $T$ con el mismo tipo de tolerancia. Por [(Afín)](#eq-01-13) el fallo cuesta $O(e^{-u})$ en total. En efecto, en la variable $\lambda=r/(1+|r|)$ el máximo dividido por $1+|r|$ es el máximo de $(1-|\lambda|)A(q)+\lambda q$ sobre desplazamientos viables, con $A(q)$ su premio óptimo. Su constante de Lipschitz es $\le2M_\tau$, que es $O(\tau)$ salvo error exponencial. Para $v/(1+|r|)$ la cota es absoluta por esperanza y límite. Usamos una malla de paso $\le T^{-2}$ y $O(T^2)$ puntos hasta esa distancia de los bordes. En las pruebas con media tolerancia el exponente es $\ge d K_0^2L^2$ si $C_0$ es suficientemente grande frente a $K_0$. Fijar primero $K_0$ grande absorbe la unión polinómica, incluidos los niveles y destinos.

Probaremos desde el nivel terminal hacia arriba, en cada $[0,t]$ y para todos los pares ordenados de la ventana, que

<a id="eq-05-03"></a>

$$
             H_{0,t}(i,i+n)\ge
             \mathcal G(t-C_0\delta_t,n-C_0\delta_t/2).
\tag{5.3 · Erosión}
$$

En el último tiempo los casos no vacíos tienen $1/20\le n/t\le19/20$ y el lado derecho es $\le \mathcal G(t,n)-t/10$ por $J\ge1$. Como $t>(200/3) C_0^2L^2$, [(Forma)](#eq-01-05) a tolerancia fija y la unión sobre pares cuestan en total $O(e^{-u})$ para $C_0$ suficientemente grande.

<a id="sec-05-32"></a>

#### 5.2. Dos desplazamientos óptimos

En el paso de $h=2t/3$ a $t$ sea

<a id="eq-05-04"></a>

$$
 A=\tau+e,\quad B=h-C_0\delta_h,\quad
 x=\frac{n-C_0\delta_h/2+e/2}{A+B},\quad q_*=Ax-e/2 .
\tag{5.4}
$$

Se tiene $A\le B\le2A$ y $C_0(\delta_t-\delta_h)\ge(1+2B/A)e$. Basta $C_0\ge20K_0$ y $t>100 C_0^2 L^2$, pues el lado izquierdo es $C_0(1-\sqrt{2/3})\delta_t$ y el derecho a lo sumo $5K_0\delta_t/\sqrt3$. Para un lado derecho finito en [(Erosión)](#eq-05-03),

<a id="eq-05-05"></a>

$$
 \min(x,1-x)\ge\frac{C_0(\delta_t-\delta_h)+e}{2(A+B)}
           \ge e/A,\qquad e/2\le q_*\le\tau-e/2 .
\tag{5.5}
$$

El desplazamiento viable máximo desde el destino hacia atrás es al menos $\tau-e/2$, por la cota inferior de [(Losa-afín)](#eq-05-02) dividiendo por $r$ y enviando $r\to+\infty$. El mínimo de $W(r)-rq_*$ se alcanza a precio finito aun en el borde de viabilidad por ser máximo de finitas rectas con pendientes que encierran el cero. En un minimizador $r$ existen dos desplazamientos óptimos $q_-\le q_*\le q_+$, que pueden coincidir.

Escogemos $q$ el más cercano de ambos a $q_*$. Entonces

<a id="eq-05-06"></a>

$$
 y=q_*+(A/B)(q_*-q)\in[q_-,q_+],\qquad
 y+e/2=(A/B)(n-q-C_0\delta_h/2).
\tag{5.6}
$$

La cota superior de [(Losa-afín)](#eq-05-02) **para todos los precios** implica que el premio óptimo para un desplazamiento viable $k$ es $\le\mathcal G(A,k+e/2)$. Para $q_\pm$ ese premio es $W(r)-rq_\pm$. Por concavidad $\mathcal G(A,y+e/2)\ge W(r)-ry$. En particular $0\le n-q-C_0\delta_h/2\le B$ y el punto de corte está en la ventana. Concatenando con el tramo inicial de la inducción obtenemos

<a id="eq-05-07"></a>

$$
 \begin{aligned}
 H_{0,t}(i,i+n)&\ge W(r)-rq+(B/A)\mathcal G(A,y+e/2)\\
       &\ge (1+B/A)W(r)-r(q+(B/A)y)\\
       &\ge tv(r)-rn-[C_0\delta_h+(1+2B/A)e]J(r)\\
       &\ge\mathcal G(t-C_0\delta_t,n-C_0\delta_t/2).
 \end{aligned}
\tag{5.7}
$$

Se aplica una sola vez la inducción, simultánea en las filas, sin condicionar el ambiente en el precio seleccionado.

Para $n/T\in K$, reduciendo $b_0$ según $K$, la pérdida por erosión es $O_K(\delta_T)$ por concavidad local. La cota superior se obtiene de [(Losa-afín)](#eq-05-02) a tiempo total con un minimizador en [(Dual)](#eq-01-04). La sustitución $u=d z^2/T-\log(\mathrm e+T)$ con $d$ pequeño da [(Puntual)](#eq-05-01), usando la cota trivial si $u<0$. El error con $H^+$ no aumenta. Para $T<z\le CT$ se aplica la cota a nivel $T$ reduciendo el exponente y más allá se usa [(Palabras)](#eq-01-01) con la unión sobre destinos. Integrando a partir de un múltiplo grande de $\sqrt{T\log(\mathrm e+T)}$ resulta la cota de momentos.

<!-- prueba/06_velocidad.md -->

<a id="cap-06"></a>

### 6. Concavidad estricta y módulo de la velocidad

Probamos a la vez que $v$ es diferenciable y que en cada compacto de $I=(-\infty,r_*)$, $r_*=\lim_{c\uparrow1} r(c)$, existen $C,d>0$ tales que

<a id="eq-06-01"></a>

$$
    |v'(r_2)-v'(r_1)|\le C\exp\{-d\sqrt{\log(2+1/|r_2-r_1|)}\},
                           \qquad r_1\ne r_2 .
\tag{6.1 · Velocidad}
$$

Por la continuidad y monotonía de $r(c)$ y la positividad de las subderivadas de $v$, su límite cuando $c\downarrow0$ es $-\infty$. Todo precio de $I$ está realizado y todas sus subderivadas pertenecen a $(0,1)$. En efecto, subderivada uno impondría pendiente uno a la derecha por convexidad, dejando sin realizar precios mayores de $I$. Si $r_*<\infty$, $v$ es afín de pendiente uno a la derecha. Un precio que admita varias subderivadas, incluso $r_*$, está realizado por una dirección interior entre dos de ellas.

<a id="sec-06-11"></a>

#### 6.1. Dos posibles fallos

Trabajaremos con una sucesión, $H\to\infty$, $B=\sqrt H$, y datos $r,\sigma,a,b,w=b-a>0$. El precio $r$ estará realizado, $j=v(r)$, $0<a<b\le1$, $c_0=(a+b)/2$, $K=[c_0-w/4,c_0+w/4]$. Las $K$ quedan en un compacto interior común. Tendremos

<a id="eq-06-02"></a>

$$
 \begin{gathered}
 e^{-H}\le\sigma\le e^{-H/2},\qquad \log(1/w)=o(B),\\
 0\le j-rx-G(x)\le\sigma \qquad(x\in[a,b]\cap(0,1)),\\
 v(r+\xi\theta)-j-\xi\theta e\le o(1)\,\theta w,
           \qquad 0<\theta\le e^B\sigma ,
 \end{gathered}
\tag{6.2 · Ventana}
$$

para $(e,\xi)=(a,-1),(b,1)$. Siempre se usan precios en un intervalo acotado.

**Esquina de $v$.** Si para algún $r$ la subdiferencial es $[a,b]$ de ancho positivo, mantenemos fijos esos datos y tomamos $\sigma=e^{-H}$. Las cotas resultan de la afinidad de $G$ entre esas velocidades y de las derivadas laterales en $r$. Para $b<1$ los precios auxiliares son realizados a $H$ grande. Si $b=1$, faltará posiblemente el precio superior, caso tratado expresamente abajo.

**Fallo del módulo después de excluir las esquinas.** Una función convexa diferenciable tiene derivada continua. Si fallase [(Velocidad)](#eq-06-01), tomando $d\downarrow0$ y $C\to\infty$ tendríamos pares $r\pm e^{-H}$ en un compacto de $I$ con diferencia de velocidades $\ge e^{-o(B)}$. Multiplicamos los radios sucesivamente por $e^B$ hasta antes de $e^{-H/2}$. Hay al menos $B/3$ pares consecutivos y los incrementos del logaritmo de la anchura de velocidades son no negativos y suman $o(B)$. Para algún par $\sigma,e^B\sigma$, las velocidades $a=v'(r-\sigma)$, $b=v'(r+\sigma)$ tienen entonces ancho $w$ y las exteriores ancho $(1+o(1))w$. Las exteriores se apartan de las correspondientes interiores en $o(w)$. Integrar la derivada al cambiar el precio prueba la última desigualdad de [(Ventana)](#eq-06-02). Para la anterior se compara con un minimizador entre $r-\sigma$ y $r+\sigma$, usando que $v(z)-zx$ es $1$-Lipschitz en $z$. Todos los precios pertinentes están en una ampliación compacta interior. Aquí $w\to0$.

<a id="sec-06-29"></a>

#### 6.2. Descuento entre escalas

Fijamos $\nu=1/16$, $w_0=w^2/(1+B)$ y

<a id="eq-06-03"></a>

$$
 \begin{aligned}
 F(t)&=\sup_{m/t\in K} t^{-1/2}
           \|(jt-rm-H^+_{0,t}(0,m))^+\|_4,\\
 D(T)&=w_0\vee\sup_{1\le t\le T}(t/T)^\nu F(t),\qquad U=D(T)\sqrt T .
 \end{aligned}
\tag{6.3 · Descuento}
$$

Un supremo vacío en $F$ vale cero. Usaremos tiempos

<a id="eq-06-04"></a>

$$
                   e^{-3B/4}\le \sigma\sqrt T\le e^{-B/4}.
\tag{6.4 · Tiempos}
$$

Por [(Puntual)](#eq-05-01) y [(Ventana)](#eq-06-02), $F(t)\le C\sqrt{\log(\mathrm e+t)}+\sigma\sqrt t$. Por tanto $\log T\asymp H$, $e^{-o(B)}\le D(T)\le C B$, $\sigma T=o(U)$. El factor $1/(1+B)$ del piso permite tratar también el ancho constante. Todos los límites siguientes son válidos a lo largo de cualquier sucesión en [(Tiempos)](#eq-06-04).

**Abanico.** En una losa de longitud $T^{1/2}\le l\le T$ se puede conectar una punta fija con todas las filas del otro extremo con desplazamientos $|m-c_0 l|\le w l/32$, fijando la punta inicial o la final. Salvo fallo de probabilidad $\le C e^{-d l^{1/4}}$, hay caminos con

<a id="eq-06-05"></a>

$$
      Z_r\ge- U(l/T)^{1/2-\nu} V,\qquad \|V\|_4\le C .
\tag{6.5 · Abanico}
$$

Todo se mide en esa losa. Para salida fija y llegada $y$, a tiempos $l-l_k$ con $l_k=2^{-k}l\ge l^{1/4}$, $k\ge1$, aproximamos $y-c_0 l_k$ por la fila más próxima en una malla de paso $\lfloor w l_k/64\rfloor$. El error de desplazamiento es $\le wl/32+w l_1/64$ en el primer tramo y $\le w(l_{k-1}+l_k)/64$ en los demás. Sus duraciones son $l_k$, con velocidades en $K$. Como $w$ domina toda potencia inversa de $T$, el paso de la malla es comparable a $w l_k$. Hay $O(2^k)$ hijos y un número acotado de padres posibles por hijo. Por [(Descuento)](#eq-06-03) la norma cuarta del máximo de las pérdidas con $H^+$ por nivel es

<a id="eq-06-06"></a>

$$
           \le C2^{k/4} U(l_k/T)^{1/2-\nu},
\tag{6.6}
$$

sumable geométricamente. La pérdida del último tramo es $O(l^{1/4})$ con acceso, absorbida por la escala anunciada. El fallo de acceso simultáneo cuesta lo indicado por unión sobre $O(l)$ parejas con velocidades en un compacto interior. Para llegada fija usamos nodos próximos a $x+c_0 l_k$ en tiempos $l_k$ desde cada salida $x$, leyendo los premios hacia adelante.

<a id="sec-06-59"></a>

#### 6.3. Variación de precio y máximos en una ventana

Sea $A\ge1$ entero fijo y

<a id="eq-06-07"></a>

$$
        \theta=\frac{A U}{wT},\qquad z=r+\xi\theta,\qquad \tau=T/A .
\tag{6.7}
$$

Como $e^B\sigma\sqrt T\ge e^{B/4}$ y $A D(T)/w=e^{o(B)}$, rige [(Ventana)](#eq-06-02). En particular $v(z)-j-(z-r)c_0\le 2A U/T$. Estas cotas se usan con $A$ fijo antes del límite, aunque lo podamos elegir tan grande como necesitemos.

Consideremos la parte positiva $Y_z$ del mayor $Z_z$ de duración variable entre cero y $T$ con tiempo de inicio fijo y fila inicial en una ventana de radio $2wT$, o bien con la restricción correspondiente en el destino. Se cumple para $z$ y para $r$,

<a id="eq-06-08"></a>

$$
 \mathbb P(Y_z>x\sqrt A\,U)\le CA e^{-d x},\qquad
 \mathbb E\exp\{d'Y_z/(\sqrt A\,U)\}\le C'A ,
\tag{6.8 · Caja-relativa}
$$

con constantes independientes de $A$ para índices suficientemente avanzados según $A$. Para $r$ solo se puede tomar $A=1$.

En efecto, para un precio realizado aplicamos [(Oscilación)](#eq-04-12) a duración de tramo $\tau$ y $m$ entero más próximo a $c_0\tau$. Vale $m/\tau\in K$ y la pérdida positiva en primera norma es a lo sumo

<a id="eq-06-09"></a>

$$
       U A^{-1/2+\nu}+2U+|z-r|
\tag{6.9}
$$

por [(Descuento)](#eq-06-03) y el cambio de precio. Podemos tomar $B_1=C U$ con $C$ independiente de $A$. A punta fija se obtiene la cola en [(Caja-relativa)](#eq-06-08) hasta duración $2T$ con $n=2A$. Dividimos la ventana en $O(A)$ de radio $w\tau/100$. Para cada una se antepone o agrega una losa independiente de longitud $\tau$ que conecte simultáneamente sus filas a una punta fija, a desplazamiento central $c_0\tau$ salvo redondeo. Por [(Abanico)](#eq-06-05) la pérdida en $Z_r$ es $\le C U A^{-1/2+\nu}$ con probabilidad al menos $1/2$, y en $Z_z$ el costo adicional es $\le C U$ por la cota de precio y el error de desplazamiento. Se usa la cola a punta fija, se suman las ventanas y se integra con $0<d'<d$.

**Precio por encima del intervalo realizado.** En el caso restante $b=1$, $z=r+\theta$, la convexidad y el techo uno de las subderivadas dan $v(z)=j+\theta$. Para cada camino,

<a id="eq-06-10"></a>

$$
           Z_z=Z_r+\theta(\Delta i-\Delta t).
\tag{6.10}
$$

Desde una fila fija a tiempo fijo, el máximo número de avances posibles como función de la duración es un proceso de Poisson de tasa uno, en la dirección de exploración requerida. Esto vale hacia atrás y hacia adelante, usando límites laterales en los extremos. Para $x\ge1$ la probabilidad de que el término adicional supere $x\sqrt A\,U$ en alguna duración hasta $T$ desde alguna fila de la ventana es a lo sumo

<a id="eq-06-11"></a>

$$
 C(1+T)\exp\{-d\min(x^2 w^2 T/A,\ x w T/\sqrt A)\}.
\tag{6.11}
$$

En efecto se aplica la desigualdad maximal a la exponencial de Poisson centrada al umbral $x wT/\sqrt A$, optimizando el parámetro hasta uno, y se unen las filas. Aquí $w$ es incluso fijo y positivo. Para $T$ grande según $A$ se absorbe el prefactor en una cola exponencial en $x$. La cota para $r$ da [(Caja-relativa)](#eq-06-08) sin postular un equilibrio a $z$.

<a id="sec-06-92"></a>

#### 6.4. Excesos en tiras angostas

Fijemos $0<\beta<1$ y $\beta T\le L\le T$. Fijado un intervalo temporal determinista de longitud $L$, sea $P(\eta)$ la parte positiva del supremo de $Z_r$ sobre trayectorias que lo recorren en la tira $|i(u)-eu-y|\le 2\eta wL$, con extremos libres, $e=a$ o $b$. Por estacionariedad se traslada el intervalo a $[0,L]$ ajustando $y$. La uniformidad en el intervalo queda fuera de la esperanza. Para algún $\lambda>0$ uniforme,

<a id="eq-06-12"></a>

$$
 \lim_{\eta\downarrow0}\limsup_{H\to\infty}\sup_{e,y,L}
           \log\mathbb E\exp(\lambda P(\eta)/U)=0 .
\tag{6.12 · Tira-relativa}
$$

Por [(Caja-relativa)](#eq-06-08) con $A=1$ y $2\lambda\le d'$ basta que la probabilidad de superar $\epsilon U$ tienda a cero con esos límites para todo $\epsilon>0$.

Tomamos una duración de prolongación $\alpha L$, $0<\alpha<1/4$ pequeña fija. El máximo de origen libre a precio $r$ hacia un destino fijo en duración $(1+\alpha)L$, centrado por $j(1+\alpha)L$, tiene media no positiva y parte negativa de norma segunda $\le C U$ independientemente de $\alpha$. Para lo segundo imponemos en cada mitad un desplazamiento entero próximo a $c_0$ por la duración de la mitad. Las dos duraciones son menores que $T$ y ambas razones están en $K$. Aplicamos [(Descuento)](#eq-06-03), usando la cota por $j(1+\alpha)L$ para la parte negativa en los fallos de acceso exponencialmente raros. Si la probabilidad de exceder $\epsilon U/2$ es $p$, entonces $p\epsilon/2\le C\sqrt{1-p}$. De aquí $p\le1-d_\epsilon$ con $d_\epsilon>0$ independiente de $\alpha$.

En la prolongación conectamos por [(Abanico)](#eq-06-05) todas las filas de una ventana de radio $w\alpha L/100$ al destino fijo elegido a desplazamiento aproximadamente $c_0\alpha L$. Tomamos $\alpha$ tan pequeña que salvo probabilidad $\le d_\epsilon/2$ la pérdida sea $\le\epsilon U/2$. En esa ventana caben los destinos de al menos $\lfloor c\alpha/\eta\rfloor$ traslaciones enteras de la tira con centros separados por más de $4\eta wL$, para $\eta$ suficientemente pequeña y después $H$ grande. Los ensayos de exceso $\epsilon U$ son independientes por separación de las regiones de marcas y tienen la misma probabilidad $p_*$. Un éxito y la conexión implicarían el exceso anterior. Por tanto $(1-p_*)^{\lfloor c\alpha/\eta\rfloor}\ge d_\epsilon/2$. Esto prueba [(Tira-relativa)](#eq-06-12).

<a id="sec-06-107"></a>

#### 6.5. Variación de una trayectoria larga

Para cada $\mu>0$ fijo y $H$ suficientemente grande, con probabilidad tendiente a uno al crecer el entero $N$ existe un camino desde la fila cero en $[0,NL]$ tal que

<a id="eq-06-13"></a>

$$
 Z_r\ge -2\sigma NL,\qquad
 \sum_{k=0}^{N-1}B_k\le\mu wNL,\qquad
 B_k=\sup_{0\le u\le L}|i(kL+u)-i(kL)-eu| .
\tag{6.13 · Variación-relativa}
$$

En el límite en $N$ todos los demás parámetros quedan fijos. Tomamos como destino $\lfloor e'NL\rfloor$ con $e'=e$ si $e<1$ y $e'=1-\sigma$ si $e=1$. Este último caso tiene $w$ fijo, así que $e'\in(a,b)$ para $\sigma$ pequeño. Por [(Forma)](#eq-01-05) y [(Ventana)](#eq-06-02) existe con alta probabilidad un camino de esos extremos que cumple el requisito de premio.

Para acotar la variación de todos ellos, elegimos $n_k$ entero más próximo a $(i(kL)-ekL)/(wL)$, con $n_0=0$. En la clase $q\ge1$ entera definida por

<a id="eq-06-14"></a>

$$
      q-1\le \sum_k B_k/(wNL)<q
\tag{6.14}
$$

se tiene $\sum_{k=1}^N|n_k-n_{k-1}|\le(q+1)N$, luego a lo sumo $[C(q+2)]^N$ listas por signos y composiciones.

En cada losa cortamos al alcanzar el desvío máximo, admitiendo un límite lateral de marca. Para los dos tramos sean $d_i=\Delta i-e\Delta t$ sus desvíos. El módulo del primero es $B_k$ y la suma con signos de todos los $d_i$ tiene módulo $\le1+\sigma NL$. En los tramos con $\xi d_i>0$ cambiamos el precio de $r$ a $z=r+\xi\theta$ de [(Caja-relativa)](#eq-06-08), conservando $r$ en los demás. La suma de los desvíos positivos en esa orientación es al menos $(\sum B_k-1-\sigma NL)/2$. Para cada lista determinista, sea $Y_k$ la suma de cuatro máximos positivos, uno por cada precio y elección de punta de tiempo fijo, en la ventana de radio $wL$ del centro indicado por la lista en ese corte. Restringimos las duraciones a la losa misma. Por [(Ventana)](#eq-06-02),

<a id="eq-06-15"></a>

$$
    Z_r\le\sum_k Y_k-\frac{\theta}{2}\left(\sum_k B_k-1-\sigma NL\right)
                           +o(1)\theta wNL .
\tag{6.15 · Corte-extremo}
$$

En los cortes laterales, el tramo que excluye la marca se aproxima por tiempos sin ella, y el otro la incluye, con el precio y duración correspondientes. No se enumeran las filas del corte variable.

Las $Y_k$ son independientes a lista fija por separación de losas y satisfacen por Hölder $\mathbb E\exp(d_1Y_k/(\sqrt A\,U))\le C_1 A$. Para $\sum B_k\ge\mu wNL$ y $Z_r\ge-2\sigma NL$, como $\sigma T=o(U)$ y $\sigma=o(w)$, [(Corte-extremo)](#eq-06-15) exige

<a id="eq-06-16"></a>

$$
             \sum_k Y_k\ge(\beta/4) A U N\max(\mu,q-1)
\tag{6.16}
$$

si primero fijamos $A$, después tomamos $H$ grande y al final $N$ grande. Chernoff y la unión sobre listas dan

<a id="eq-06-17"></a>

$$
 \sum_{q\ge1}\left[C_2 A(q+2)
      \exp\{-d_2\beta\sqrt A\,\max(\mu,q-1)\}\right]^N .
\tag{6.17}
$$

Elegimos $A$ grande según $\mu,\beta$ de modo que los corchetes sean $\le1/2$ y sumables. El costo tiende a cero con $N$, lo que da [(Variación-relativa)](#eq-06-13).

<a id="sec-06-144"></a>

#### 6.6. Una trayectoria cerca de cada velocidad extrema

Para $\delta,\epsilon>0$ fijos en cualquier tira de radio $\delta wL$ y velocidad $e$ hay una trayectoria en toda la duración $L$ de $Z_r\ge-\epsilon U$ con probabilidad tendiente a uno en la sucesión. Se afirma uniformidad de la probabilidad en el centro, $e$ y $L\in[\beta T,T]$.

Si el fallo tuviese probabilidad $\ge p>0$ en una subsucesión, fijemos $0<\eta<\min(1,\delta/4)$ por disminuir. En un camino de [(Variación-relativa)](#eq-06-13), para $y_k=i(kL)-ekL$ elegimos centros múltiplos de $l=\eta wL$ empezando en cero. Mantenemos el anterior si dista de $y_k$ a lo sumo $l$, en otro caso tomamos el múltiplo más próximo a $y_k$. Cada cambio consume variación de al menos $l/2$ desde el anterior y mueve el centro a lo sumo esa variación más $l$. En unidades de $l$ la variación de la lista es $\le3\mu N/\eta$. Excepto en un conjunto $E$ de a lo sumo $\mu N/\eta$ losas, el camino está en la tira de radio $2l$ del centro correspondiente al comienzo de la losa. En efecto basta $B_k\le l$. Para $d=\lfloor3\mu N/\eta\rfloor$ el número de listas con conjunto de excepciones es a lo sumo

<a id="eq-06-18"></a>

$$
            2^d\binom{N+d}N\sum_{s\le\mu N/\eta}\binom Ns .
\tag{6.18}
$$

La tasa logarítmica por losa puede hacerse arbitrariamente pequeña tomando $\mu/\eta$ pequeño y $N$ grande.

Cada tira reducida de la lista tiene probabilidad de fallo al menos $p$, pues por traslación en tiempo y entera en espacio puede incluirse en la del supuesto fallo, usando $(\delta-2\eta)wL>1$. En una lista determinista hay al menos $pN/2$ fallos salvo probabilidad $\le e^{-d_p N}$ por independencia. En las losas fuera de $E$ mayoramos los excesos positivos por los de las tiras reducidas. En las de $E$ usamos los de destino en la ventana de radio $l$ centrada en el centro elegido para el corte siguiente, sumándole $e$ por el tiempo de ese corte. Así se cubren todos los destinos incluso con variaciones grandes. No se condiciona en las prolongaciones usadas para estimar las leyes marginales.

A lista y $E$ fijos estos mayorantes son independientes. Fijamos un $\lambda>0$ pequeño para [(Tira-relativa)](#eq-06-12) y [(Caja-relativa)](#eq-06-08) con $A=1$. Fijamos $\eta$ pequeña para que fuera de $E$ el logaritmo del momento exponencial a parámetro $\lambda$ en unidades de $U$ sea $\le\lambda\epsilon p/32$ para $H$ grande. En $E$ está acotado por $C$. Tomamos $\mu/\eta\le p/4$ y $C\mu/\eta\le\lambda\epsilon p/32$. Por Chernoff la suma de los mayorantes supera $\epsilon pNU/8$ con probabilidad $\le e^{-\lambda\epsilon pN/16}$. Disminuimos $\mu$ para que el conteo tenga tasa inferior a $\min(d_p,\lambda\epsilon p/16)$. Con esos parámetros fijamos $A$ en la prueba de [(Variación-relativa)](#eq-06-13), elegimos $H$ grande y luego enviamos $N$ a infinito. Con alta probabilidad todo camino del control de variación tiene al menos $pN/4$ fallos fuera de $E$, y por ello $Z_r\le-\epsilon pNU/8$. Contradice [(Variación-relativa)](#eq-06-13) por $\sigma T=o(U)$.

<a id="sec-06-159"></a>

#### 6.7. Cierre del descuento

Para $\beta_0>0$ fijo, $t\in[\beta_0T,T]$, $m/t\in K$ y $0<\alpha<1/16$ fijamos

<a id="eq-06-19"></a>

$$
 L_a+L_b=(1-4\alpha)t,\qquad a L_a+b L_b=m-4\alpha c_0t .
\tag{6.19}
$$

Ambas longitudes son al menos $\beta_0T/8$. Consideramos la línea quebrada desde cero hasta $m$ con pares de duración y velocidad

<a id="eq-06-20"></a>

$$
 (\alpha t,c_0),\ (L_a,a),\ (\alpha t,c_0),\
                  (\alpha t,c_0),\ (L_b,b),\ (\alpha t,c_0).
\tag{6.20}
$$

Fijamos por redondeo la fila entre los dos tramos centrales. En las piezas segunda y quinta usamos las trayectorias anteriores con $\beta=\beta_0/8$, $\delta=\alpha/200$, a pérdida conjunta $\le2\epsilon U$ con alta probabilidad. Las restantes piezas tienen una punta fija y requieren error de desplazamiento $\le\delta wt+1\le w\alpha t/100$. Por [(Abanico)](#eq-06-05) conectan simultáneamente las filas necesarias, con pérdidas totales de norma cuarta $\le C\alpha^{1/2-\nu}U$ salvo fallo de acceso de probabilidad tendiente a cero. Tomando $\epsilon,\alpha$ arbitrariamente pequeños se obtiene convergencia a cero en probabilidad de la pérdida dividida por $U$, uniforme en $t,m$ indicados.

A $t=T$ dividimos $m$ en $k$ enteros $m_i$ lo más iguales posible y $T$ en las duraciones $t_i=T m_i/m$. A $k$ fijo las pérdidas en unidades de $U$ de cada pieza son independientes, de norma cuarta $\le(t_i/T)^{1/2-\nu}$ y tienden a cero en probabilidad, aplicando lo anterior con $\beta_0=1/(2k)$. Salvo fallo de acceso de probabilidad $\le C_k e^{-d_k T}$ la pérdida positiva total se acota por la suma. En la excepción es a lo sumo $C T/U$ tras normalizar. En la cuarta potencia de la suma los términos mixtos tienden a cero por independencia y convergencia de momentos de orden menor. Los puros dejan un límite superior $\le k^{-1+4\nu}$. Al crecer $k$ obtenemos para cada sucesión de [(Tiempos)](#eq-06-04)

<a id="eq-06-21"></a>

$$
                           F(T)=o(D(T)).
\tag{6.21 · Reducción}
$$

En la subventana $e^{-5B/8}\le\sigma\sqrt t\le e^{-3B/8}$ se cumple $F(t)\le2w_0$ eventualmente. En efecto, si no, elegimos $T\le t$ tal que $(T/t)^\nu F(T)\ge D(t)/2>w_0$. Por $F(T)\le CB$ resulta $\log(t/T)=O(\log B+\log(1/w))=o(B)$. Así $T$ sigue en [(Tiempos)](#eq-06-04). Pero $(T/t)^\nu D(T)\le D(t)$ por la definición, en contradicción con [(Reducción)](#eq-06-21).

<a id="sec-06-180"></a>

#### 6.8. Contradicción por el ruido

En $\mu_r$ ordinaria la variable $Y_m(t)=h_0(t)-h_{-m}(0)+rm-jt$ tiene media cero. Con acceso su parte negativa se acota por la pérdida de la semilla desde $-m$. Sin acceso se acota por $jt+|r|m+|h_0(0)-h_{-m}(0)|$ de media $O(t)$, independiente del fallo exponencial. Por tanto en la subventana,

<a id="eq-06-22"></a>

$$
 \sup_{m/t\in K}\mathbb E|Y_m(t)|
             =2\sup_{m/t\in K}\mathbb E Y_m(t)^-\le C w_0\sqrt t .
\tag{6.22}
$$

Sea $\sigma\sqrt{t_0}=e^{-B/2}$, $n=\lfloor c_0t_0\rfloor$, $t_1=4n/w$. Ambas duraciones están en la subventana por $\log(1/w)=o(B)$. Tomamos $m=\lfloor(c_0-w/8)t_1\rfloor$. Los avances $m,m+n$ tienen razones en $K$. Restando ambas variables a destino común y trasladando resulta

<a id="eq-06-23"></a>

$$
          \mathbb E|h_0(0)-h_n(0)-rn|\le C w_0\sqrt{t_1}.
\tag{6.23}
$$

Por la cota para $Y_n(t_0)$ se deduce

<a id="eq-06-24"></a>

$$
        \mathbb E|J_0(t_0)-jt_0|\le Cw_0\sqrt{t_0/w}
                     =C\frac{w^{3/2}}{1+B}\sqrt{t_0}.
\tag{6.24}
$$

Esto contradice [(Ruido)](#eq-03-19), uniforme en las tasas consideradas. La comparación [(Poisson-cx)](#eq-03-18) se aplicó sólo a la corriente, con las dos observaciones en la misma fila. Su orientación no permite aplicarla directamente a $Y_m(t)$ para $m>0$.

Primero se excluyen todas las esquinas de $v$. Resulta $v\in C^1(\mathbb R)$ y

<a id="eq-06-25"></a>

$$
           v'\colon I\longrightarrow(0,1),\qquad
            -G'\colon (0,1)\longrightarrow I
\tag{6.25 · Inversas}
$$

son homeomorfismos inversos estrictamente crecientes, pues cada dirección tiene un único precio y ahora cada uno de estos precios tiene una sola dirección. En particular $G$ es estrictamente cóncava y $v$ estrictamente convexa en $I$. Después la misma contradicción excluye el fallo de [(Velocidad)](#eq-06-01). La compacidad local en una variable equivale a la de la otra. La cota obtenida no da todavía curvatura de segundo orden.

<!-- prueba/07_encaje.md -->

<a id="cap-07"></a>

### 7. Equilibrio visto desde rectas de duración finita

Trabajamos de aquí en adelante en un compacto de $I$, con ampliaciones fijas sucesivas dentro del mismo abierto. Los precios relacionados por $c=v'(r)$ y $r=R(c)=-G'(c)$ permanecerán en tales ampliaciones. Para una entrada de pendiente $z$ a tiempo $-s$ sea $Y_s^z(n)$ la altura en cero menos la altura en $n$ a tiempo cero. Usamos la recta real de alturas $-zi$ y los mismos relojes que en el equilibrio en todos los intervalos comunes. Sea $S_n=h_0-h_n=\sum_{i=1}^n\eta_i$ en $\mu_r$ ordinaria, anclada en el pasado de esos relojes.

<a id="sec-07-5"></a>

#### 7.1. Convergencia desde una recta real en el mismo ambiente

Para $n$ fijo,

<a id="eq-07-01"></a>

$$
                Y_s^r(n)\longrightarrow S_n\quad\text{en }L^1 .
\tag{7.1 · Desde-recta}
$$

Damos una prueba que quita el redondeo inicial. El proceso de gradientes se extiende a la topología producto sobre $\mathbb R^{\mathbb Z}$ y sigue siendo Feller por el cono finito y la continuidad de la actualización. Empezamos en el gradiente constante $r$ y en una copia estacionaria $\mu_r$ con los mismos relojes futuros. La primera evolución es invariante en espacio y conserva media $r$ por [(Conservación)](#eq-03-01). Su ley promediada en $[0,T]$ tiene costo medio [(Costo)](#eq-03-02) igual a $\mathbb E W_T(r)/T-cr\to G(c)$. Por coercividad hay ajuste, también del par, y todo límite conjunto es invariante por la dinámica común. Fatou y [(Costo)](#eq-03-02), válido para gradientes reales por el mismo argumento variacional, dan igualdad y convergencia de los primeros momentos absolutos en las leyes promediadas a lo largo de toda subsucesión convergente. El argumento de densidad preservada y desintegración vale con una familia numerable que determina las probabilidades en el producto real. La densidad de la primera marginal es entonces $r$ casi seguramente.

La prueba de [(Cancelación)](#eq-03-03) sigue siendo válida. Para forzar una cancelación si hay dos discrepancias opuestas se restringe el evento a una banda con ambas configuraciones acotadas por una constante, conservando probabilidad positiva. En cada paso basta un número fijo de anillos del sitio anterior para volver positivos ambos valores, pues antes del primer envío de una fila sólo recibió masa y cada recepción es de al menos uno. No se necesitan átomos en la ley inicial. Así el límite del par es diagonal. La integrabilidad uniforme en los promedios implica que la media de la discrepancia absoluta por sitio tiende a cero en promedio temporal. Como es no creciente en tiempo, tiende a cero sin promediar. La realización por el pasado de $\mu_r$ y la traslación temporal identifican la ley de las diferencias a horizonte $s$, lo que prueba [(Desde-recta)](#eq-07-01).

En particular si $s_k\to\infty$ y $z_k\to r$, $Y_{s_k}^{z_k}(n)\to S_n$ en $L^1$. Por monotonía de los gradientes y conservación de su media se tiene exactamente

<a id="eq-07-02"></a>

$$
  \mathbb E|Y_s^z(n)-Y_s^{z'}(n)|=n|z-z'| .
\tag{7.2}
$$

Lo mismo vale en el acoplamiento ordenado de equilibrios. Una red finita da incluso uniformidad en $r$ para $n$ fijo. No se infiere aquí una tasa en $s$.

<a id="sec-07-23"></a>

#### 7.2. Rectas a dos horizontes

De [(Velocidad)](#eq-06-01), para dos velocidades en un compacto interior de separación $l>0$,

<a id="eq-07-03"></a>

$$
       R(u+l)-R(u)\ge \exp[-C\log^2(C/l)] .
\tag{7.3 · Separar}
$$

Tomemos precios $z_1<z_2$ con $l=v'(z_2)-v'(z_1)$. Para $1\le s\le S$, $n\le sl/4$, fuera de una excepción de probabilidad

<a id="eq-07-04"></a>

$$
        C(1+S)^2\exp\{-d(s^2/S)\exp[-C\log^2(C/l)]\}
\tag{7.4 · Dos-horizontes}
$$

se cumplen $Y_s^{z_1}(n)\le Y_S^{z_2}(n)$ y $Y_S^{z_1}(n)\le Y_s^{z_2}(n)$.

En efecto, en la losa común de duración $s$ los óptimos hacia cero del primer precio tienen desplazamiento $\le s(v'(z_1)+l/3)$ y los óptimos hacia $n$ del segundo desplazamiento $\ge s(v'(z_2)-l/3)$, para cualquiera de los horizontes. Para la primera cota sea $z'=R(v'(z_1)+l/4)$. Por [(Afín)](#eq-01-13), el premio con precio del tramo común de cualquier óptimo largo es al menos $sv(z_1)-2\epsilon s$ fuera de los errores de tamaño $\epsilon s$ del máximo completo y de los máximos en la losa anterior en toda posible fila intermedia. Para un óptimo corto basta el error del máximo corto. En esa misma losa común el máximo a $z'$ es a lo sumo $sv(z')+\epsilon s$. Si el desplazamiento era $m$ resulta

<a id="eq-07-05"></a>

$$
        (z'-z_1)m\le s[v(z')-v(z_1)]+3\epsilon s
               \le s(z'-z_1)(v'(z_1)+l/4)+3\epsilon s .
\tag{7.5}
$$

Elegimos $\epsilon=\exp[-C_1\log^2(C_1/l)]$ tan pequeño que $3\epsilon\le (z'-z_1)l/12$ por [(Separar)](#eq-07-03). Para la otra cota se elige $R(v'(z_2)-l/4)$ por debajo del segundo precio y se usa la secante en ese sentido. El cono de los destinos limita las posibles filas intermedias a $O(1+s)$ salvo error exponencial en $s$. [(Afín)](#eq-01-13) da el costo anunciado al unir las pruebas porque $\min(\epsilon^2s^2/S,\epsilon s)=\epsilon^2s^2/S$. Si $S-s<1$ basta [(Palabras)](#eq-01-01) a duración uno. Invirtiéndose el orden de filas en el corte, el cruce y el intercambio de colas después del encuentro dan las dos comparaciones de alturas.

<a id="sec-07-44"></a>

#### 7.3. Un encaje con excepciones localizadas

Sea $c=v'(r)$, $0<\delta\le\delta_0$ con $\delta_0$ suficientemente pequeño. Ponemos

<a id="eq-07-06"></a>

$$
 \begin{gathered}
 P=\exp\{C_0\log^2(C_0/\delta)\},\qquad
 T\ge P,\quad T_k=T P^{(3/2)^k-1},\\
 z_k^\pm=R(c\pm2^{-k}\delta).
 \end{gathered}
\tag{7.6}
$$

Para $1\le n\le\delta T/10$ el fallo de

<a id="eq-07-07"></a>

$$
             Y_T^{z_0^-}(n)\le S_n\le Y_T^{z_0^+}(n)
\tag{7.7 · Encaje}
$$

está contenido, salvo un nulo, en una unión de eventos $E_k$ de los relojes de las últimas $T_{k+1}$ unidades en filas a distancia $\le5T_{k+1}+4$ de cero, con

<a id="eq-07-08"></a>

$$
 \mathbb P(E_k)\le C\exp\{-d T P^{-7/12}(T_k/T)^{5/12}\}
                         \le C e^{-d T_k^{5/12}} .
\tag{7.8 · Local}
$$

Valen estas inclusiones al trasladar conjuntamente tiempo y filas, en cada consulta determinista.

En efecto, la separación consecutiva en velocidad es $l_k=2^{-k-1}\delta$. Se tiene $n\le T_k l_k/4$ y podemos tomar $C_0$ tan grande que

<a id="eq-07-09"></a>

$$
      C\log^2(C/l_k)\le (3/2)^k\log(P)/12
                        \qquad(k\ge0)
\tag{7.9}
$$

porque $(1+k)^2/(3/2)^k$ es acotado. Por [(Dos-horizontes)](#eq-07-04) los costos tienen exponente de módulo al menos

<a id="eq-07-10"></a>

$$
 d(T_k^2/T_{k+1})P^{-(3/2)^k/12}
              =d T P^{-7/12}(T_k/T)^{5/12}\ge d T_k^{5/12}.
\tag{7.10}
$$

Aquí $T_{k+1}\le T_k^{3/2}$, por lo que se absorben los prefactores bajando $d$. El ensayo local compara las dos rectas consecutivas de cada lado y declara fallo también si para medirlas se sale del recinto, de costo exponencial por el cono. Sin fallo hay cadenas de desigualdades desde $Y_T^{z_0^\pm}$ hasta $Y_{T_k}^{z_k^\pm}$. Por [(Desde-recta)](#eq-07-01) ambas últimas variables convergen al mismo $S_n$ en probabilidad para este $n$. Tomando una subsucesión común con convergencia casi segura se obtiene la inclusión en los **propios relojes** del equilibrio.

<a id="sec-07-80"></a>

#### 7.4. Colas de gradientes y de sumas

Para $\delta$ fijo tomamos $T=C_\delta(n+x+1)$, con $C_\delta$ suficientemente grande. Por [(Local)](#eq-07-08) el costo en el nivel $k$ es a lo sumo $C_\delta\exp[-d_\delta T(T_k/T)^{5/12}]$. Usando [(Afín)](#eq-01-13) en los dos destinos de cada recta, para $x\ge0$ resulta

<a id="eq-07-11"></a>

$$
 \mathbb P\{S_n\notin[nz_0^--x,nz_0^++x]\}
  \le C_\delta(1+n)^2\exp\{-d_\delta\min(x^2/n,x)\}.
\tag{7.11 · Laterales}
$$

Se absorbe el prefactor dependiente de $x$ en $x>n$. En particular para algún $d>0$ localmente uniforme,

<a id="eq-07-12"></a>

$$
                        \mathbb E_{\mu_r}e^{d|\eta_0|}\le C .
\tag{7.12 · Gradiente}
$$

Más precisamente, para $x\ge1$ el evento $|\eta_i|>C+x$ queda cubierto salvo nulo por pruebas anteriores al corte en recintos de duración $R$ y radio espacial $\le C R$. Una usa los máximos afines en la duración $T=C_\delta(2+x)$ y cuesta $C e^{-d x}$ incluyendo salida del cono. Las demás tienen duraciones $R=T_{k+1}$ y costos

<a id="eq-07-13"></a>

$$
          \le C\exp[-d x(R/x)^{2/9}].
\tag{7.13 · Testigo}
$$

En efecto $T_{k+1}/T=P^{1/2}(T_k/T)^{3/2}$ con $P$ fijo, y basta debilitar $5/12$ a $1/3$ en el exponente del nivel $k$. En cada intervalo diádico de duraciones hay un número acotado de pruebas. Para cualquier potencia fija $p$, la suma de los costos multiplicados por $(1+R+s)^p$ es $\le C_p(1+s)^p e^{-d_p x}$ para $s\ge0$. Si la consulta es el instante previo a una marca real, se usa [(Inserción)](#eq-01-15) para integrar esas pruebas del pasado estricto.

<a id="sec-07-101"></a>

#### 7.5. Orígenes y caminos cerca de la velocidad característica

A duración $u\ge\exp[C_2\log^2(C_2/\delta)]$, $C_2$ suficientemente grande, hacia un destino fijo, todo camino cuyo premio incluida la altura inicial esté a distancia $\le u^{3/4}$ del óptimo de equilibrio tiene desplazamiento $m$ con

<a id="eq-07-14"></a>

$$
                     |m-cu|\le 2\delta u
\tag{7.14 · Origen}
$$

salvo probabilidad $\le C e^{-d u^{1/3}}$. En particular no hace falta [(CU)](#eq-55-10) para obtener, con algún $d_0>0$ localmente uniforme, la cota simultánea para caminos de pérdida total $\le T^{3/8}$ en $[-T,0]$ hacia cero

<a id="eq-07-15"></a>

$$
       \sup_{0\le u\le T}|i(-u)+cu|
               \le CT e^{-d_0\sqrt{\log T}}
\tag{7.15 · Banda}
$$

salvo probabilidad $\le C e^{-d T^{1/4}}$.

Para [(Origen)](#eq-07-14), traslademos el destino a cero. Por el cono basta $m\le3u$ salvo fallo exponencial. Para descartar desplazamientos $m>(c+2\delta)u$ sea $m_0=\lfloor(c+\delta)u\rfloor$ y $z=R(c+\delta)$. Aplicamos [(Encaje)](#eq-07-07) al incremento entre $-m$ y $-m_0$ a la altura del corte $-u$ con horizonte $40u/\delta$. Por [(Afín)](#eq-01-13) en las dos puntas de esa recta, [(Local)](#eq-07-08) y una unión sobre $m$,

<a id="eq-07-16"></a>

$$
 h_{-m}(-u)-h_{-m_0}(-u)\le z(m-m_0)+u^{3/4}
\tag{7.16}
$$

salvo error $\le C e^{-d u^{1/3}}$, pues los costos en el exponente antes de la unión son de orden al menos $\delta\sqrt u$ y $u^{5/12}$. Con $z'=R(c+3\delta/2)$ el premio de las marcas desde $-m$ está acotado por $uv(z')-z'm+u^{3/4}$ con el mismo tipo de excepción. Sumando y usando $v(z')-v(z)\le(c+3\delta/2)(z'-z)$, se obtiene, por encima de la entrada en $-m_0$,

<a id="eq-07-17"></a>

$$
          uG(c+\delta)-(\delta u/2)(z'-z)+O(u^{3/4}).
\tag{7.17}
$$

Por [(Separar)](#eq-07-03) la penalización es al menos $u^{7/8}$ al aumentar $C_2$. El candidato desde $-m_0$ gana en marcas al menos $uG(c+\delta)-O(u^{3/4})$ por [(Puntual)](#eq-05-01) y Lipschitz local. Para $m<(c-2\delta)u$ se toma $m_0=\lceil(c-\delta)u\rceil$, se usa la cota inferior de [(Encaje)](#eq-07-07) para el incremento opuesto, y los precios $z=R(c-\delta)$, $z'=R(c-3\delta/2)$. Ahora $v(z')-v(z)\le(c-3\delta/2)(z'-z)$ y se pierde al menos $(\delta u/2)(z-z')$ aparte del mismo error. El competidor se elige a la velocidad del primer precio auxiliar en cada caso.

Para [(Banda)](#eq-07-15) sea $\delta=\exp[-d_0\sqrt{\log T}]$ con $d_0$ suficientemente pequeño para que el umbral de [(Origen)](#eq-07-14) sea menor que $\sqrt T$ a $T$ grande. Se aplica en $u=T$ y en las antigüedades enteras de $[\delta T,T]$. La pérdida en el tramo final con la entrada de su corte es a lo sumo la pérdida total por [(Caminos)](#eq-01-02). Por monotonía de la fila se interpolan los tiempos y se cubre el tramo junto al destino, a costo $O(\delta T)$. La unión cuesta $O(T e^{-d(\delta T)^{1/3}})$, lo cual da la probabilidad anunciada.

<!-- prueba/08_umbral.md -->

<a id="cap-08"></a>

### 8. El primer antepasado común y la respuesta a una marca

<a id="sec-08-3"></a>

#### 8.1. Desempate coherente

En la realización estacionaria bilateral, sea $I_y(t)$ el menor origen óptimo a tiempo $-t$ hacia la fila $y$ en cero. Admitimos también el mayor, usando siempre la misma regla en todos los cortes y destinos. En cada marca hacia atrás, si empatan las alturas, elegimos la izquierda para el mínimo y la derecha para el máximo. En efecto al iniciar etiquetas en un corte la lista de orígenes extremos es no decreciente y actualizar una fila conserva ese orden al copiar la etiqueta propia o la precedente. En empate se obtiene entonces el origen extremo requerido. Las trayectorias elegidas coinciden hacia atrás desde un encuentro. Por consiguiente

<a id="eq-08-01"></a>

$$
        \lambda_m(t)=\mathbb P\{I_0(t)\ne I_m(t)\},\qquad m\ge1
\tag{8.1}
$$

es no creciente. Por traslación y el cono, $\mathbb E(I_m-I_0)=m$ y $\mathbb P\{\exists y:I_y(t)=0\}=\lambda_1(t)$. Para esta igualdad se asigna cada origen con descendientes al último destino de su intervalo, finito por el alcance hacia adelante. La suma de las probabilidades del emparejamiento desde cero coincide por traslación con la de las que terminan en cero.

<a id="sec-08-11"></a>

#### 8.2. Proyección de indicadores

Dados los relojes de $(-s,0]$ escribimos $P_i,Q_i$ para los premios desde $i$ en ese corte hacia $0,m$. Con la entrada estacionaria independiente del corte anclada allí,

<a id="eq-08-02"></a>

$$
   F=\max_i(h_i+P_i),\qquad G_0=\max_i(h_i+Q_i),\qquad
   Z=F-G_0=S_m .
\tag{8.2}
$$

En las filas con algún acceso $d_i=P_i-Q_i$ es no creciente en la fila, permitiendo infinitos. La comparación se obtiene intercambiando los tramos cruzados cuando el término que requiere esos dos accesos es finito.

Sea $\mathcal F_s$ la información de esos relojes. Para $l$ entero proyectamos $\mathbf1_{\{Z>l\}}$ en $\mathcal F_s$ al crecer $s$. Su salto potencial al revelar una marca de $i$ justo antes de lo leído es $g_{il}$, la media en la entrada del cambio del indicador por actualizar $h_i$. Se usa la versión continua por derecha en la exploración, con las listas de $(-s,0]$ como valores previsibles. La compensación e isometría dan

<a id="eq-08-03"></a>

$$
 \int_u^\infty\mathbb E\sum_i g_{il}^2\,ds\le
 R_l(u):=\mathbb E\operatorname{Var}(\mathbf1_{\{Z>l\}}\mid \mathcal F_u).
\tag{8.3 · Energía-umbral}
$$

En efecto, la proyección se calcula promediando la entrada ordinaria sobre las listas actuales. En una ventana finita es constante entre sus cambios, que son finitos por los dos conos, con número medio de filas activas integrable en tiempo. La suma de los saltos compensados es una martingala y su diferencia con la proyección menos su valor inicial es una martingala continua de variación finita, luego cero. Se aplica la isometría en $[u,T]$ y se hace crecer $T$ usando la cota de varianza residual.

A lista fija el cambio del indicador por actualizar $i$ tiene signo fijo. Si $d_i>l$ sólo puede subir, pues una nueva opción de $G_0$ lleva en $F$ una opción que la supera en más de $l$. Si $d_i\le l$ sólo puede bajar por la comparación inversa. Sea $I_0=k<I_m=b$ y $b-k\le R$ con $R$ entero positivo.

- En el desempate mínimo tomamos $l=Z$. Tenemos $d_k>l$ porque $k$ no realiza $G_0$, y $d_b\le l$. Actualizar $k$ aumenta $F$ al menos en uno y enciende el indicador, incluso si la nueva opción ganara en $G_0$.
- En el máximo tomamos $l=Z-1$. Entonces $d_k>l$ y $d_b\le l$ porque $b$ no realiza $F$ y los valores son enteros. Actualizar $b$ aumenta $G_0$ al menos en uno y apaga el indicador.

La fila actualizada está en una lista determinada sólo por los relojes y $l$, de tamaño $\le R$. En el primer caso se toman los $R$ enteros que terminan en la última fila con $d_i>l$, en el segundo los que empiezan en la primera con $d_i\le l$. Si falta uno de los dos lados usamos lista vacía. Así, para cada nivel, la probabilidad ordinaria del cambio considerado es $\le(\mathbb E R\sum_i g_{il}^2)^{1/2}$ por el signo fijo y Cauchy–Schwarz. Sumando sobre los niveles, cobrando la alternativa $b-k>R$ por Markov y promediando las edades $s\in[t/2,t]$,

<a id="eq-08-04"></a>

$$
       \lambda_m(t)\le\frac mR+\sqrt{\frac{2R}{t}}\sum_l\sqrt{R_l(t/2)} .
\tag{8.4 · Balance-umbral}
$$

Para $m=1$, $R_l\le\operatorname{Var}(\mathbf1_{\{\eta_1>l\}})\le C e^{-d|l|}$ por [(Gradiente)](#eq-07-12). Con $R=\lceil t^{1/3}\rceil$ para $t\ge1$ resulta

<a id="eq-08-05"></a>

$$
                        \lambda_1(t)\le C(1+t)^{-1/3} .
\tag{8.5 · Vecinos}
$$

Sólo intervino el control de una fila.

<a id="sec-08-47"></a>

#### 8.3. Extinción de una inserción

La respuesta a agregar una marca en una fila y época deterministas es la diferencia de alturas con y sin esa marca, anclando antes de la inserción. Se propaga en un intervalo finito a cada tiempo por el cono hacia adelante, es entera no negativa y su máximo $M(t)$ a edad $t$ es no creciente. Al actualizar una fila la nueva respuesta está entre la propia y la anterior, por la regla del máximo. En cada nivel entero positivo el indicador de superarlo o igualarlo conserva su valor o copia el del vecino izquierdo. Empezó en una sola fila o vacío y sigue siendo un intervalo acaso vacío. Así la variación total espacial de la respuesta es exactamente $2M(t)$.

Para $q\ge1$ la suma de amplitudes en una fila durante una unidad tiene norma $q$ a lo sumo $Cq^2$. En efecto si $N$ es el conteo, la potencia $q$ de la suma está acotada por $N^{q-1/2}(\sum f^{2q})^{1/2}$. Cauchy–Schwarz, [(Inserción)](#eq-01-15) para los valores previos y [(Gradiente)](#eq-07-12) dan el resultado usando $\|N\|_{2q}\le C q$. En particular

<a id="eq-08-06"></a>

$$
       \|J_0(t)-jt\|_q\le C q^2(1+t),\qquad j=v(r).
\tag{8.6 · Cruda}
$$

Para $t\ge3$ promediamos la época insertada en la fila cero en $[-1,0]$ con lectura en $t-1$. La edad efectiva es $\le t$. Por monotonía del máximo y [(Inserción)](#eq-01-15), $\mathbb E M(t)$ es a lo sumo la media de la suma sobre marcas reales de esa unidad de las pérdidas máximas al retirar cada una. Si una pérdida es positiva en cierto destino, todos los óptimos ordinarios a él cobran esa marca, pues cualquier camino que no la cobrara sobreviviría a la retirada. Por tanto el camino de desempate mínimo desde ese destino tiene a tiempo cero una fila entre cero y $\lceil\log t\rceil$, salvo que el cono desde $(0,-1)$ exceda ese alcance en una unidad. Esta última probabilidad es menor que toda potencia inversa a $t$ grande. Por la asignación de orígenes y [(Vecinos)](#eq-08-05), la probabilidad de que alguna retirada produzca pérdida está acotada por $C(1+\log t)t^{-1/3}$, sin condicionar en los caminos. Las pérdidas sumadas están acotadas por la suma de amplitudes de la unidad. Usar su décima norma da

<a id="eq-08-07"></a>

$$
                 \mathbb E M(t)\le C(1+t)^{-1/4}.
\tag{8.7 · Extinción}
$$

Para dos destinos $a=(x,u)$ y $b=(y,v)$ a tiempos no negativos, sea $A^a_i$ la respuesta en $a$ a la inserción en $(i,-T)$ y análogamente $A^b_i$. Resulta

<a id="eq-08-08"></a>

$$
 \mathbb E\sum_i |A^a_i-A^b_i|
       \le C(|x-y|+|u-v|)(1+T)^{-1/4}.
\tag{8.8 · Respuesta}
$$

Para destinos simultáneos vecinos por traslación la suma en media coincide con la variación total espacial media de la respuesta a una inserción fija. Para una misma fila y tiempos distintos, en cada marca la respuesta cambia a lo sumo en el módulo de la diferencia previa con la fila anterior. Se compensa la suma de esos cambios y se integra la misma cota de vecinos entre $u,v$ por Tonelli. La desigualdad triangular concluye. Esta estimación es para la suma de respuestas de inserciones virtuales, con los mismos relojes de fondo.

A cada destino $a$ escribiremos $L_a=\sum_i A^a_i$. Dado el fondo posterior al corte, $\mathbb E(L_a\mid\mathcal F)=j$ por [(Masa)](#eq-04-03) para la lista de premios a ese destino. Las respuestas se acotan por la amplitud en la entrada y sólo importan las filas con acceso. El número de éstas tiene ley de uno más una Poisson de media $T+u$ y es independiente de la entrada. Por la desigualdad triangular condicional y [(Gradiente)](#eq-07-12),

<a id="eq-08-09"></a>

$$
                \|L_a\|_q\le Cq(1+T+u+q),\qquad q\ge1 .
\tag{8.9 · Masa-cruda}
$$

Aquí se usó que una Poisson de media $b$ tiene norma $q$ a lo sumo $C(b+q)$, por Chernoff a parámetro uno para niveles mayores que $4b$.

<!-- prueba/09_intercambio.md -->

<a id="cap-09"></a>

### 9. Dos inserciones y una cuenta por niveles

Vamos a controlar la covarianza de una actividad con una función de alturas relativas. El antecedente de integración por partes en otro modelo es Gu, Quastel y Xian, [*Height function covariance and point-to-line coalescence in the directed landscape*, v1, §2.3](https://arxiv.org/pdf/2611.33444). Aquí derivamos la fórmula directamente de los relojes de Poisson. El cálculo se hace primero a horizonte finito, en la ley estacionaria ordinaria de gradientes enteros.

<a id="sec-09-5"></a>

#### 9.1. Capas continuas

Sea $h=(h_a)$ una lista finita de alturas terminales en filas y tiempos deterministas. Anclamos antes del intervalo que modificaremos, dejando una unidad adicional al comienzo para cambios de tiempos. Para una marca de prueba en $(i,u)$ usamos $h^i$ y $A=h^i-h$ como en [(Capas)](#eq-03-11). Si el tiempo de una coordenada precede a $u$, su respuesta es cero. Sea $\Phi$ función de alturas relativas, continua de crecimiento a lo sumo polinómico. Escribimos

<a id="eq-09-01"></a>

$$
 \begin{aligned}
 \mathcal P_a(h,A)&=\int_0^{A_a}\Phi(h+(A-w)^+)\,dw,\\
 \mathcal P_{b\setminus a}(h,A)&=\int_0^{A_b}
        \mathbf1_{\{w\ge A_a\}}\Phi(h+(A-w)^+)\,dw,\qquad
 K_{\mathcal P}(u)=\mathbb E\sum_i\mathcal P(h,h^i-h).
 \end{aligned}
\tag{9.1 · Potenciales}
$$

El signo positivo se aplica por coordenadas. En la segunda integral se cobra la coordenada $b$ mientras la $a$ permanece quieta al recorrer los niveles de mayor a menor $w$.

Para dos inserciones en filas $i,l=i+1$ en el orden de los superíndices usamos

<a id="eq-09-02"></a>

$$
 H=h^{li}=h^i\vee h^l,\quad U=H-h^i,\quad X=H-h^l,\quad
 d=h^{il}-H,\qquad m_i=f_i(u-)+f_l(u-)
\tag{9.2}
$$

con $f_i=f(\eta_i)$. Toda coordenada en esos recorridos está entre $h_a$ y $h_a+m_i$. Con $b_i,b_l$ las alturas en el corte anterior, sean $b_i',b_l'$ las producidas en sus respectivas filas por las marcas simples y $P_i^a$ el premio futuro sin altura de entrada. Para destinos posteriores a $u$,

<a id="eq-09-03"></a>

$$
 \begin{aligned}
 L_a&=b_i'+P_i^a,\qquad R_a=1+b_i'+P_l^a,\\
 X_a&=(L_a-h_a^l)^+,\qquad d_a=(R_a-H_a)^+,\qquad
 D=(1+b_i'-b_l')^+ .
 \end{aligned}
\tag{9.3 · Datos-arista}
$$

En este cálculo $L_a$ designa la opción desde la fila izquierda. Como $b_l'\ge1+b_i$, $0\le d_a\le D\le f_i$ y $0\le X_a\le f_i$. Se tiene $U_a>0\Rightarrow d_a=D$.

Entre épocas terminales, la variación de $K_{\mathcal P}$ se obtiene integrando en $u$ la suma de esperanzas sobre las aristas de

<a id="eq-09-04"></a>

$$
   \mathcal P(H-X,X)+\mathcal P(H,d)-\mathcal P(H-X,X+d).
\tag{9.4 · Rutas}
$$

La prueba de [(Intercambio)](#eq-03-13) vale con integrales continuas. Al cruzar la marca real de $i$ o la de $l$ los cambios integrados por [(Inserción)](#eq-01-15) dan

<a id="eq-09-05"></a>

$$
 \mathcal P(H-U,U+d)-\mathcal P(H-U,U)
      -\mathcal P(H-X,X+d)+\mathcal P(H-X,X).
\tag{9.5}
$$

En el primer recorrido se cumple que $(U+d-w)^+=(U-(w-D))^+$ para $w>D$, y que es $U+(d-w)^+$ para $0<w<D$. Primero se recorre $U$, luego $d$. En la segunda clase de potencial la condición de que $a$ esté quieta también se conserva en cada recorrido, salvo extremos de medida cero. Esto prueba [(Rutas)](#eq-09-04).

En el paso por un tiempo terminal se agrega por separado el cambio al suprimir las respuestas en los destinos de esa época. Para el valor terminal de un potencial que cobra una coordenada leemos su límite desde la izquierda. Estas integraciones son absolutamente convergentes en todo horizonte fijo. Las amplitudes a tiempo determinista tienen momentos de todos los órdenes por [(Gradiente)](#eq-07-12), las alturas relativas por [(Cruda)](#eq-08-06) y suma de gradientes. En una unidad a partir de $s$ el supremo de $f_i$ está acotado por $1+(h_{i-1}(s+1)-h_i(s))^+$. El efecto de una inserción en un destino distante requiere una cadena de avances desde esa fila hasta el destino, omitiendo a lo sumo dos avances provistos por las marcas de la cuenta. Para distancia $m$ en duración acotada por $t_*$, su probabilidad es a lo sumo $C(1+m)^2(1+t_*)^m/(m-2)!$ para $m\ge2$ por enumeración de los avances omitidos. Con Hölder las series en las filas son sumables, lo que justifica también pasar en los bordes de los intervalos.

<a id="sec-09-51"></a>

#### 9.2. Áreas de contacto

Para cualquier par ordenado de coordenadas distintas ponemos

<a id="eq-09-06"></a>

$$
        I_{ak}=\int_0^{(d_k-d_a)^+}\min(X_a,X_k+s)\,ds .
\tag{9.6 · Área}
$$

Si el corte es posterior a cualquiera de los dos destinos, $I_{ak}=0$ porque la correspondiente respuesta es nula. Para $\mathcal P_a$ se leen los dos recorridos de [(Rutas)](#eq-09-04) a la altura $H_a+z$ de la coordenada que paga, $-X_a<z<d_a$. Las otras coordenadas descontadas por $H_k$ son

<a id="eq-09-07"></a>

$$
 C_k(z)=\begin{cases}\max(-X_k,z),&z<0,\\
                   (d_k-d_a+z)^+,&z>0,\end{cases}
       \qquad A_k(z)=\max(-X_k,d_k-d_a+z) .
\tag{9.7}
$$

Si $d_k\ge d_a$, $A_k-C_k$ es no negativa y su integral es $I_{ak}$. En efecto sólo aporta $z<0$, donde integramos el indicador $z+s>-X_k$ para $0<s<d_k-d_a$ sobre $-X_a<z<0$. Si $d_k<d_a$, integraremos $C_k-A_k\ge0$. Para $0<s<d_a-d_k$, aportan la longitud con $z-s>-X_k$ en $(-X_a,0)$ y la longitud con $-X_k<z-s<0$ en $(0,d_a)$. Como $s\le d_a$, suman $\min(X_k,X_a+s)$. La integral es $I_{ka}$. La propia coordenada coincide.

En particular, si $\Phi=Y^{p-1}$, $Y=h_F-h_G-b_*$ para dos coordenadas y una constante $b_*$, el módulo de [(Rutas)](#eq-09-04) para $\mathcal P_a$ está acotado por

<a id="eq-09-08"></a>

$$
 (p-1)(|Y|+2m_i)^{p-2}
    \sum_{k\in\{F,G\},\ k\ne a}(I_{ak}+I_{ka}) ,\qquad p=2,4,\ldots .
\tag{9.8 · Peso-áreas}
$$

Para coordenadas simultáneas con $a$ a la izquierda de $k$, [(Orden-X)](#eq-03-16) da $I_{ka}=0$. La estimación absoluta no requiere esa orientación, ni igualdad de épocas.

<a id="sec-09-75"></a>

#### 9.3. Un máximo no decreciente

Hasta la primera de las dos épocas terminales de $a,k$, sea $P_x^a(v)$ el premio futuro desde $(x,v)$ y $h_a$ el valor terminal en una misma realización. Movamos el corte $v$ y escribamos

<a id="eq-09-09"></a>

$$
 \mathcal M(v)=\max\{h_x(v)+P_x^a(v):\
     P_x^a(v)>-\infty,\quad P_x^k(v)<P_x^a(v)+h_k-h_a\}.
\tag{9.9 · Máximo-estricto}
$$

Vale $-\infty$ si el conjunto es vacío y siempre es $\le h_a$. Es no decreciente en $v$. Siguiendo una continuación óptima hacia $a$, el puntaje en el siguiente corte no baja. Si se perdiera la desigualdad estricta se podría usar el mismo prefijo y una continuación a $k$, contradiciendo la desigualdad en el primer corte. Este argumento no usa monotonía espacial de las diferencias de premios a tiempos distintos.

Cuando $I_{ak}>0$, $X_a>0$ y $d_k>d_a$. Al agregar las marcas $i,l$ en ese orden, por [(Datos-arista)](#eq-09-03) los nuevos valores son

<a id="eq-09-10"></a>

$$
             h'_a=b_i'+P_i^a+d_a,\qquad h'_k=1+b_i'+P_l^k ,
\tag{9.10}
$$

con los premios del corte posterior. El máximo estricto en el nuevo ambiente salta en la **segunda** marca desde un valor $\le h_a$ hasta $h'_a-d_a$. En efecto, después de esa marca la fila $i$ califica porque

<a id="eq-09-11"></a>

$$
                  b_i'+P_i^k\le h'_k-d_k<h'_k-d_a .
\tag{9.11}
$$

Antes de ella los dos premios futuros desde $i$ son $P_i^a+d_a$ y $1+P_l^k$, dando igualdad en la comparación de premios. La fila $l$ no califica en ninguno de los dos cortes, pues $1+b_i'+P_l^a\le h'_a$ y al retroceder la marca ambos premios desde $l$ aumentan en uno si son finitos. Las demás filas conservan los puntajes originales hacia $a$, a lo sumo $h_a$. Finalmente $h'_a-d_a-h_a\ge X_a$. Para $f_i\le b$ entero se atraviesan al menos $X_a$ niveles enteros en $[h'_a-2b,h'_a]$, cada uno estrictamente superior al máximo previo y a lo sumo el posterior. En efecto $X_a,d_a\le b$. Se tiene además $I_{ak}\le b X_a$.

<a id="sec-09-96"></a>

#### 9.4. Realizar el par en los relojes ordinarios

Sea $K_i(u)$ el número de marcas en $(u-1,u)$ que son antecesoras de $(i,u)$ por cadenas de tiempo creciente con saltos de fila de módulo a lo sumo uno, incluidas permanencias. Tenemos $\mathbb P(K_i(u)>b)\le Ce^{-d b}$. La probabilidad de una cadena de $m=\lfloor b/10\rfloor$ marcas es $\le3^m/m!$ por las palabras leídas desde el extremo. Sin tal cadena basta el conteo en una banda de $2m+1$ filas y Chernoff.

En el suceso $K_i(u)\le b$ contraemos los tiempos de las antecesoras por el factor $1-\varepsilon$ con $\varepsilon=1/(b+1)$ desde el comienzo de la unidad. Quedan en su orden relativo todas las marcas de filas iguales o contiguas. En efecto una marca vecina anterior a una movida también se habría movido si estuviera en la unidad. Las otras marcas sólo pueden cruzarse con operaciones que conmutan. El conjunto de antecesoras es recuperable en la imagen por la misma definición, con lo que el cambio es inyectivo y preserva el estado en el corte.

La densidad de la ley imagen restringida es $\le(1-\varepsilon)^{-b}\le\mathrm e$ respecto de la ley de Poisson. Basta condicionar en el exterior de las $2b+3$ filas centradas en $i$ durante la unidad y en los conteos interiores por fila. Para determinar el éxito y la lista de marcas movidas basta explorar hasta $b+1$ antecesoras. En los símplices de tiempos ordenados, de densidad constante, se parte según los órdenes y la sublista a mover. En cada pieza el jacobiano es $(1-\varepsilon)^{K_i(u)}$. Por inyectividad no se paga el número de piezas.

Queda un hueco de duración $\varepsilon$ antes de $u$ en las filas $i-1,i,l$. Colocamos la marca de $i$ uniformemente en ese hueco y la de $l$ en $u$. La primera conmuta con las restantes marcas entre las dos. Se conserva por tanto el salto probado en [(Máximo-estricto)](#eq-09-09). El cambio de medida y la densidad uniforme cuestan a lo sumo $\mathrm e(b+1)$ en la integral en los dos tiempos. Aplicando [(Inserción)](#eq-01-15) a pares, cada segunda marca real tiene a lo sumo una primera posible, la última de $i$ anterior a ella. Los saltos se miden con los mismos valores terminales en la realización de llegada. Por monotonía, el número total de niveles atravesados en la ventana de $2b+1$ niveles es a lo sumo $2b+1$, aunque se cuenten todas las filas y todas las épocas anteriores a ambos destinos. Así para cualquier intervalo finito $J$ de esas épocas,

<a id="eq-09-12"></a>

$$
 \int_J\mathbb E\sum_i I_{ak}\,
       \mathbf1_{\{f_i(u-)\le b,\,K_i(u)\le b\}}\,du
                    \le \mathrm e\, b(b+1)(2b+1).
\tag{9.12 · Niveles}
$$

Esta desigualdad permanece cierta al aumentar el horizonte por monotonía de las integrales.

Cuando todos los destinos de un peso $Y=h_F-h_G-b_*$ se leen después de la operación, la contracción preserva sus alturas y la doble inserción cambia $Y$ a $Y'$ a distancia a lo sumo $2b$ si $m_i\le b$. En la integral anterior con ese corte más estricto podemos mantener el peso $(|Y|+2m_i)^{p-2}$ mayorándolo antes de quitar restricciones por $(|Y'|+4b)^{p-2}$. Para cada realización de llegada el peso es entonces el mismo, con ley ordinaria en la integral de pares. Obtenemos

<a id="eq-09-13"></a>

$$
 \begin{aligned}
 &\int_J\mathbb E\sum_i I_{ak}(|Y|+2m_i)^{p-2}
        \mathbf1_{\{m_i\le b,\,K_i(u)\le b\}}\,du\\
 &\hspace{15mm}\le \mathrm e\, b(b+1)(2b+1)\mathbb E(|Y|+4b)^{p-2}.
 \end{aligned}
\tag{9.13 · Niveles-peso}
$$

Usamos $x^0=1$ también para $x=0$. En particular para $p=2$ no hay restricción de posición de los tiempos de $F,G$ respecto de la operación, sólo la de los dos destinos del área concreta.

<!-- prueba/10_ruido.md -->

<a id="cap-10"></a>

### 10. De la actividad en dos épocas al olvido de una entrada

<a id="sec-10-3"></a>

#### 10.1. Comparación diádica

En el equilibrio ordinario escribimos $Y_t=J_0(t)-jt$, $j=v(r)$, $V(t)=\mathbb E Y_t^2$, $M=\mathbb E f_0^2$. Probaremos

<a id="eq-10-01"></a>

$$
           |2 V'(t)-V'(2t)|\le C\log^3(2+t)\qquad(t>0).
\tag{10.1 · Doble-tiempo}
$$

Por compensación en la corriente centrada, $V'(t)=2\mathbb E[(f_0(t)-j)Y_t]+M$. A $s>t$,

<a id="eq-10-02"></a>

$$
 \mathbb E[Y_tY_s]=\tfrac12[V(t)+V(s)-V(s-t)],\qquad
 \mathbb E[(f_0(s)-j)Y_t]=\tfrac12[V'(s)-V'(s-t)] .
\tag{10.2}
$$

La primera identidad usa incrementos estacionarios, la segunda se obtiene derivando en $s$ por compensación. Las derivadas son continuas para tiempos positivos por ausencia de marcas en tiempos deterministas y las dominaciones de [(Cruda)](#eq-08-06) y [(Gradiente)](#eq-07-12) en intervalos acotados. Basta por tanto probar

<a id="eq-10-03"></a>

$$
                |\mathbb E[(f_0(t)-f_0(2t))Y_t]|
                          \le C\log^3(2+t).
\tag{10.3 · Dos-actividades}
$$

Tomemos $F=h_0(t)$, $G=h_0(0)$, $R=h_0(2t)$ y el test $\Phi=F-G-jt=Y_t$ en [(Potenciales)](#eq-09-01). Usaremos los índices $F,G,R$ también para sus destinos. Sea $T=(2+t)^{64}$. Los dos potenciales con coordenadas que pagan $F,R$ se evalúan primero en $-T$ y después en sus respectivas épocas terminales.

**Pasado.** La diferencia al comienzo se integra sólo entre las amplitudes $A_F,A_R$ de respuesta. Su módulo en esperanza está acotado por

<a id="eq-10-04"></a>

$$
 \mathbb E\sum_i |A^F_i-A^R_i|
                 (|Y_t|+2 f_i(-T)).
\tag{10.4}
$$

Elijamos $b=\lceil C_0\log T\rceil$ con $C_0$ grande. Salvo probabilidad $\le C T^{-20}$ todas las amplitudes posibles en los conos son $\le b$ y $|Y_t|\le C(1+t)b^2$. Para lo primero usamos la unión en $[-4T,0]$ con [(Gradiente)](#eq-07-12) y el alcance de Poisson al resto. Para lo segundo truncamos el conteo en la fila cero a $C(1+t)b$ y cada amplitud en las marcas a $b$ por Chernoff e [(Inserción)](#eq-01-15). En ese evento el costo es $\le C(1+t)b^2 t(1+T)^{-1/4}\le C'$ por [(Respuesta)](#eq-08-08). En la excepción, para no arrastrar amplitudes iniciales ajenas a las respuestas, se usa directamente el mayorante $L_*(|Y_t|+2L_*)$ de la diferencia de las integrales, con $L_*=\sum_{a=F,G,R}L_a$ en [(Masa-cruda)](#eq-08-09). Su norma segunda es $O(T^2)$ por [(Cruda)](#eq-08-06) y [(Masa-cruda)](#eq-08-09). El error es acotado por Cauchy–Schwarz.

**Bordes.** Al llegar a $t$ el potencial de $F$ vale $\mathbb E[f_0(t)Y_t+f_0(t)^2/2]$. El de $R$ a $2t$ vale $\mathbb E[f_0(2t)Y_t]$. Cuando se cruza cero en cualquiera de los dos, o $t$ en el de $R$, se suprime una respuesta en una coordenada del test. Sólo la inserción en la fila cero la modifica, por una cantidad $\le f_0$ en el corte, y el intervalo de integración tiene longitud a lo sumo la misma amplitud. El costo es a lo sumo $M$ por cruce.

**Tramos abiertos.** Por [(Peso-áreas)](#eq-09-08) con $p=2$ basta sumar un número fijo de integrales de áreas ordenadas. Cada una sólo aporta en el intervalo anterior a sus dos destinos. En particular en $(0,t)$ pueden intervenir $F,R$, con ambos posteriores a la operación, y en $(t,2t)$ no quedan dos activos. Incluso si la contracción para $F,R$ mueve marcas a través del tiempo cero, el peso de área es uno. En la parte $f_i,K_i\le b$, [(Niveles)](#eq-09-12) cuesta $C b^3$. El resto en las filas $[-4T,0]$ tiene costo $\le CT^2 e^{-d b}$ por la cota $I_{ak}\le f_i^2$, [(Gradiente)](#eq-07-12) y la cola del número de antecesoras, con Cauchy–Schwarz. Más a la izquierda $X_a>0$ exige acceso desde $i$ a uno de los destinos en duración $\le T+2t$ y la suma de las raíces de las probabilidades de Poisson decrece exponencialmente en $T$. A la derecha no hay acceso. Esto prueba [(Dos-actividades)](#eq-10-03) y, con el término $M$ ya acotado, [(Doble-tiempo)](#eq-10-01).

<a id="sec-10-36"></a>

#### 10.2. Recuperar la varianza temporal

A cada pendiente, $Y_s/s\to0$ en probabilidad por la ley de corriente, y en segunda media por [(Cruda)](#eq-08-06) a orden cuatro. Por tanto $V'(s)/s\to0$ al crecer $s$, usando la fórmula de la derivada y Cauchy–Schwarz. La telescopía **hacia tiempos mayores** de [(Doble-tiempo)](#eq-10-01) da

<a id="eq-10-05"></a>

$$
 |V'(t)|\le C\sum_{k\ge0}2^{-k-1}\log^3(2+2^kt)
              \le C'\log^3(2+t).
\tag{10.5}
$$

El límite sólo se necesita puntualmente. Las constantes de la serie son uniformes. Integrando resulta

<a id="eq-10-06"></a>

$$
             V(t)\le C t\log^3(2+t).
\tag{10.6 · Var-tiempo}
$$

Para $S_n=h_0(0)-h_n(0)$ tomamos $t=n/c$. Con acceso la semilla desde la fila cero en $-t$ da

<a id="eq-10-07"></a>

$$
 S_n-rn\le h_0(0)-h_0(-t)-jt+tG(c)-H_{-t,0}(0,n).
\tag{10.7}
$$

Sin acceso la excepción cuesta $O(n e^{-dn})$ en primera norma por [(Gradiente)](#eq-07-12), la cola del cono y Cauchy–Schwarz. Con acceso usamos [(Var-tiempo)](#eq-10-06) por estacionariedad temporal y [(Puntual)](#eq-05-01) con piso en la semilla. Por el centrado basta el control de la parte positiva y así

<a id="eq-10-08"></a>

$$
             \mathbb E|S_n-rn|\le C\sqrt n\log^{3/2}(2+n).
\tag{10.8 · Primera-espacial}
$$

No se necesitó para esta conclusión una comparación previa de las actividades de dos bloques espaciales.

<a id="sec-10-61"></a>

#### 10.3. Dos entradas y una fila distante

Tomemos dos entradas independientes $\mu_r$ con futuro común durante $s\ge1$. Sea $m=\lceil s^{1/6}\rceil$. Salvo probabilidad $\le C m(1+s)^{-1/3}$ por [(Vecinos)](#eq-08-05), en cada copia los destinos $0,\ldots,m$ tienen un solo antepasado de desempate mínimo. Sean $u_1,u_2$ los respectivos orígenes. En cada copia, el perfil en esa ventana de destinos es una constante más los premios desde su origen. La diferencia de los dos perfiles es monótona en la ventana. En efecto si $u_1\le u_2$ la resta del primer premio menos el segundo es no creciente en el destino por cruce, y el otro orden invierte la desigualdad. En particular en el éxito la suma de módulos de las discrepancias de gradientes es el módulo de la diferencia de las dos sumas.

Por traslación, [(Primera-espacial)](#eq-10-08) y Hölder con las normas cuartas de [(Gradiente)](#eq-07-12) en el fallo,

<a id="eq-10-09"></a>

$$
 \begin{aligned}
 \mathbb P(\eta_0^1(s)\ne\eta_0^2(s))
       &\le\mathbb E|\eta_0^1(s)-\eta_0^2(s)|\\
       &\le C m^{-1/2}\log^{3/2}(2+m)
                 +C[m(1+s)^{-1/3}]^{3/4}
        \le C'(1+s)^{-1/16}.
 \end{aligned}
\tag{10.9 · Olvido}
$$

La primera desigualdad usa integralidad. También vale con entradas arbitrariamente acopladas entre sí, de iguales marginales e independientes del futuro común. Se interpone una tercera entrada independiente de ambas y se usa la triangular.

Para $D\ge1$ y $0\le t\le D/10$, en el corte $-D/10$ tomamos una copia independiente de la entrada y usamos en ella desde el corte los mismos relojes en filas estrictamente positivas y relojes frescos en las demás. Su actividad $\widehat f_D(t)$ es independiente del campo de alturas relativas en las filas no positivas del primer sistema en $[0,t]$ por dependencia unilateral. Tiene media $j$ y

<a id="eq-10-10"></a>

$$
                \mathbb P(f_D(t)\ne\widehat f_D(t))\le C D^{-1/16}.
\tag{10.10 · Lejana}
$$

En efecto interponemos la segunda entrada con todos los relojes comunes. La primera comparación usa [(Olvido)](#eq-10-09) y la segunda falla sólo si el cono desde $D,D-1$ alcanza una fila no positiva en tiempo $\le D/5$, de costo exponencial. Para $t=0$ el mismo argumento y unión sobre un bloque de $m$ gradientes desde la fila $D$ acotan por $C m D^{-1/16}$ la distancia en variación total entre la ley conjunta con el semieje izquierdo y el producto.

<!-- prueba/11_momentos.md -->

<a id="cap-11"></a>

### 11. Momentos con control del orden

Con la ley ordinaria de equilibrio, $S_l=h_0-h_l$ a tiempo fijo, $Y_t=J_0(t)-jt$, $j=v(r)$, probaremos, para todo $q\ge2$ y con $C$ localmente uniforme en $r$ e independiente de $q$,

<a id="eq-11-01"></a>

$$
 \begin{aligned}
   \|Y_t\|_q&\le C q^4\sqrt{2+t}\log^{3/2}(2+t+q),\\
   \left\|\max_{0\le l\le n}|S_l-rl|\right\|_q
      &\le C q^4\sqrt n\log^{3/2}(2+n+q),\qquad n\ge1.
 \end{aligned}
\tag{11.1 · Orden}
$$

En esta parte aún no se usa una cota de curvatura. Damos una comparación que sólo requiere las actividades de la fila cero.

<a id="sec-11-14"></a>

#### 11.1. Un promedio en el pasado

Para $p\ge2$ par, $t>0$, sean

<a id="eq-11-02"></a>

$$
  n_*=2+t+p,\quad D=\lceil n_*^{1000(p+1)}\rceil,\quad T=D^{100},
  \quad b=\lceil C_*p\log T\rceil\le C p^2\log n_* .
\tag{11.2}
$$

Para $-D\le z<0$, $f(s)=f_0(s)$, probaremos

<a id="eq-11-03"></a>

$$
 |\mathbb E[(f(t)-f(z))Y_t^{p-1}]|
       \le C+C p b^3\,\mathbb E(|Y_t|+4b)^{p-2}.
\tag{11.3 · Pasado}
$$

Como en [(Dos-actividades)](#eq-10-03) tomamos $F=h_0(t)$, $G=h_0(0)$, ahora $R=h_0(z)$ y $\Phi=Y_t^{p-1}$. Se mueven los potenciales de $F,R$ desde $-T$ hasta sus respectivos tiempos terminales.

En $-T$ la media de $\sum_i |A_i^F-A_i^R|$ es $\le C(D+t)(1+T-D)^{-1/4}$ por [(Respuesta)](#eq-08-08) trasladada. El costo al integrar la diferencia de potenciales entre los dos extremos, restringiendo a amplitudes iniciales de los conos $\le b$ e $|Y_t|\le C(1+t)b^2$, es por tanto

<a id="eq-11-04"></a>

$$
              [C(1+t)b^2]^{p-1} C D(1+T-D)^{-1/4}\le C' .
\tag{11.4}
$$

En efecto $b\le Cn_*^3$, $T=D^{100}$. En el fallo usamos como en [(Dos-actividades)](#eq-10-03) la suma $L_*$ de las masas de los tres destinos. La probabilidad de fallo es $\le CT^{-50p}$ si $C_*$ es suficientemente grande. Se truncan las filas a $[-4T,0]$ por el cono, sus amplitudes en el corte y las de la fila cero en sus marcas en $[0,t]$ por [(Gradiente)](#eq-07-12) e [(Inserción)](#eq-01-15), y el conteo de éstas a $C(1+t)b$ por Chernoff. Por [(Masa-cruda)](#eq-08-09), [(Cruda)](#eq-08-06) y Hölder la norma segunda de $L_*(|Y_t|+2L_*)^{p-1}$ es $\le(Cp^2 T)^p$, suficiente para el fallo.

En los extremos terminales cobramos $f(t)$, $f(z)$, respectivamente, contra $Y_t^{p-1}$. Al hacerlo, y al cruzar cero con el potencial de $F$, el costo por borde en valor absoluto es

<a id="eq-11-05"></a>

$$
                  \le C p\,\mathbb E[f^2(|Y_t|+2f)^{p-2}]
\tag{11.5}
$$

con $f$ a la época del borde. En efecto sólo contribuye la inserción en la fila cero, el intervalo de cobro tiene longitud $\le f$ y las variaciones de las dos coordenadas del test son $\le f$ cada una. En particular en $z$ se contempla la variación de **ambas** por la inserción en $R$. Al cruzar $z$ el potencial de $F$ no tiene variación de borde porque su test no usa $R$.

Para el potencial de $F$ en $(0,t)$ no queda otra coordenada activa del test. Todas las áreas a pagar con [(Peso-áreas)](#eq-09-08) se cobran por tanto antes de cero y antes de ambos destinos del par respectivo. [(Niveles-peso)](#eq-09-13) con $m_i,K_i\le b$ da el segundo término de [(Pasado)](#eq-11-03). El costo truncado de los bordes, imponiendo $f\le b$, también cabe en él.

Finalmente la norma segunda de $m_i^2(|Y_t|+2m_i)^{p-2}$, y la análoga con $f$, son $\le[C p^2(1+t)]^p$ por [(Cruda)](#eq-08-06) y [(Gradiente)](#eq-07-12). La integral descartada con $i\in[-4T,0]$ y los errores de borde se acotan juntos por

<a id="eq-11-06"></a>

$$
          C p T^2[Cp^2(1+t)]^p e^{-d b}
\tag{11.6}
$$

por las colas exponenciales y Cauchy–Schwarz. Fuera de esas filas $X_a>0$ exige acceso en duración $\le T+t$ y se puede sustituir $e^{-d b}$ por $e^{-d T}$ al sumar. Todas las cotas de error son $\le C$ simultáneamente, incluso con un factor $p^2$ extra, pues $p\le n_*$ y en los casos con $e^{-d b}$ se puede elegir $C_*$ grande fijo. Así queda probado [(Pasado)](#eq-11-03).

<a id="sec-11-50"></a>

#### 11.2. Inducción en el orden

Por [(Var-tiempo)](#eq-10-06) y la isometría de la suma compensada de las amplitudes en $[-D,0]$, de varianza $D\mathbb E f(0)^2$,

<a id="eq-11-07"></a>

$$
 \left\|\frac1D\int_{-D}^0(f(z)-j)\,dz\right\|_2
                  \le C D^{-1/2}\log^{3/2}(2+D).
\tag{11.7}
$$

Al promediar [(Pasado)](#eq-11-03) podemos reemplazar esa actividad media por $j$ con costo adicional a lo sumo $C D^{-1/2}\log^{3/2}(2+D)[Cp^2(1+t)]^{p-1}\le C$ por [(Cruda)](#eq-08-06).

Sea $m_p(t)=\mathbb E Y_t^p$. Por compensación la derivada es $p\mathbb E[(f(t)-j)Y_t^{p-1}]$ más el resto de Taylor al saltar, acotado en módulo por $C p^2\mathbb E[f(t)^2(|Y_t|+f(t))^{p-2}]$. Vale en forma integrada por los mismos momentos crudos. Truncamos ese resto como en los bordes y aplicamos

<a id="eq-11-08"></a>

$$
            (x+4b)^{p-2}\le \mathrm e\, x^{p-2}+(8pb)^{p-2}
                  \qquad(x\ge0),
\tag{11.8}
$$

que resulta de separar en $x\ge4pb$ y su complemento, con $x^0=1$. Obtenemos

<a id="eq-11-09"></a>

$$
             m_p'(t)\le C p^2 b^3[m_{p-2}(t)+(8pb)^{p-2}].
\tag{11.9}
$$

Para $C_0$ grande, $R=C_0p^4\log^{3/2} n_*$ domina a $8pb$ y a $(2 C p^2 b^3)^{1/2}$. Estas cotas sirven asimismo para $s\le t$ y órdenes pares menores. Por inducción desde $m_0=1$ usamos $m_{p-2}(s)\le R^{p-2}(2+t)^{(p-2)/2}$ e integramos para obtener $m_p(t)\le R^p(2+t)^{p/2}$. Redondeando el orden hacia el siguiente par obtenemos la primera desigualdad de [(Orden)](#eq-11-01).

<a id="sec-11-71"></a>

#### 11.3. Los dos signos en espacio

Usaremos dos observaciones. Si

$\mathbb P\{X>x\}\le C(2+n)^A\exp[-d\min(x^2/n,x)]$

para $x\ge0$, entonces

<a id="eq-11-10"></a>

$$
 \|X^+\|_q\le C_A\left(\sqrt{n(q+\log(2+n))}+q+\log(2+n)\right).
\tag{11.10}
$$

Se compara con $C_A(\sqrt{n(E+\log(2+n))}+E+\log(2+n))$ para $E$ exponencial de media uno y se integra. Además, si los incrementos a tiempos enteros de un proceso satisfacen la primera cota de [(Orden)](#eq-11-01) en función de la longitud, el máximo del módulo de su variación desde cero hasta $n$ satisface la segunda. En efecto para $q\ge4$, redondeamos $n$ a $2^s$ hacia arriba. Al nivel $k=0,\ldots,s$ el máximo sobre $2^k$ incrementos de longitud $2^{s-k}$ tiene norma $q$ acotada por

<a id="eq-11-11"></a>

$$
           C q^4\sqrt n\log^{3/2}(2+n+q)\, 2^{-k(1/2-1/q)} .
\tag{11.11}
$$

Se usa la expansión binaria de cada longitud y se suman esas normas. Para $2\le q<4$ basta el caso $4$.

Para $S_n-rn$ usamos la comparación con la semilla que dio [(Primera-espacial)](#eq-10-08), ahora con los momentos temporales ya obtenidos y [(Puntual)](#eq-05-01) con $H^+$. Para el signo opuesto, por [(Origen)](#eq-07-14) con $\delta$ pequeña fija y $D_0$ entero fijo tal que $D_0(c-2\delta)>1$ uniformemente, todo óptimo del equilibrio a $(n,0)$ parte en $-D_0 n$ de una fila negativa, salvo probabilidad $\le C e^{-d n^{1/4}}$. En ambos fallos, de acceso y de origen, pagamos por [(Gradiente)](#eq-07-12) y Hölder a lo sumo

<a id="eq-11-12"></a>

$$
            C q n\exp(-d n^{1/4}/q)\le C' q^3\sqrt n
\tag{11.12}
$$

en norma $q$, usando la acotación de $x^2 e^{-dx}$.

En el éxito, un óptimo de esa clase pasa de la fila cero a la uno en una marca a tiempo $-u$ con $0\le u<D_0n$. El puntaje previo es a lo sumo $h_0(-\lfloor u\rfloor)$ por monotonía temporal. Con $m=\lfloor u\rfloor+1$, el premio desde esa marca inclusive se acota por $W_m^{(n)}(r)-rn$ donde el máximo afín es hacia $(n,0)$ desde el corte $-m$. En efecto se puede esperar en cero desde $-m$ hasta la transición. Por tanto

<a id="eq-11-13"></a>

$$
 rn-S_n\le j+
   \max_{0\le l\le D_0n}|h_0(-l)-h_0(0)+jl|
       +\max_{1\le m\le D_0n}(W_m^{(n)}(r)-jm)^+ ,
\tag{11.13 · Entrada}
$$

con ambos máximos sobre enteros. Usamos el encadenamiento para el primero, y [(Afín)](#eq-01-13), unión y la observación sobre colas para el segundo. Esto prueba la cota espacial en el extremo, sin independencia entre los dos términos. Encadenando ahora los incrementos espaciales, por traslación, se obtiene [(Orden)](#eq-11-01). Sirve en cualquiera de las dos orientaciones de un bloque.

En particular, para cualesquiera $A,B>0$ fijos, en una lista de a lo sumo $N^A$ incrementos espaciales o temporales ordinarios de longitudes $l\le N^A$, salvo probabilidad $\le\exp[-(\log N)^B]$ a $N$ grande se tiene

<a id="eq-11-14"></a>

$$
              |\text{incremento centrado}|
                     \le\sqrt{1+l}\,(\log N)^{C(A,B)} .
\tag{11.14 · Lista}
$$

Basta tomar $q=\lceil(\log N)^{B+2}\rceil$, usar Markov y la unión. La lista es determinista o se fija por condicionamiento independiente de los perfiles y relojes que se examinan.

<!-- prueba/12_secantes.md -->

<a id="cap-12"></a>

### 12. Discrepancias y separación de secantes

Usamos una terna de pendientes $r_1<r_2<r_3$ en un compacto interior, $\alpha=r_2-r_1$, $\beta=r_3-r_2$. Los tres equilibrios están acoplados en orden con los mismos relojes. En tiempo ordinario sean

<a id="eq-12-01"></a>

$$
 \begin{aligned}
 a_i&=\eta_i^2-\eta_i^1,\qquad & A_i&=f(\eta_i^2)-f(\eta_i^1),
 &u_a&=\frac{v(r_2)-v(r_1)}{\alpha},\\
 b_i&=\eta_i^3-\eta_i^2, & B_i&=f(\eta_i^3)-f(\eta_i^2),
 &u_b&=\frac{v(r_3)-v(r_2)}{\beta}.
 \end{aligned}
\tag{12.1}
$$

Éstas son las masas de discrepancias por clase y sus transferencias cuando suena la fila $i$, y las dos secantes a comparar. Se tiene $0\le A_i\le a_i$, $0\le B_i\le b_i$ y $A_i>0$ implica $\eta_i^2>0$ y por tanto $B_i=b_i$.

<a id="sec-12-14"></a>

#### 12.1. Flujo por el generador

Se cumple

<a id="eq-12-02"></a>

$$
                     \mathbb E B_0 a_1=\alpha\beta(u_b-u_a).
\tag{12.2 · Flujo-pares}
$$

En efecto para $k\ge1$ la estacionariedad de $b_0a_k$ da

<a id="eq-12-03"></a>

$$
       0=\mathbb E\big[(B_{-1}-B_0)a_k+b_0(A_{k-1}-A_k)
                           -\mathbf1_{\{k=1\}}B_0A_0\big] .
\tag{12.3}
$$

El último término se debe al salto simultáneo de los dos factores en la marca de cero cuando $k=1$. La compensación es integrable por [(Gradiente)](#eq-07-12). Sumando hasta $N$, trasladando y usando $(b_0-B_0)A_0=0$ obtenemos

<a id="eq-12-04"></a>

$$
                 \mathbb E B_0 a_1=\mathbb E[B_0 a_{N+1}-b_0 A_N].
\tag{12.4}
$$

La terna a tiempo fijo es función equivariante de los relojes independientes por filas. Las esperanzas de productos se factorizan en el límite cuando la distancia tiende a infinito, aproximando cada variable en segunda norma por su proyección sobre bandas finitas de filas. Las medias de $a,b$ son $\alpha,\beta$ y las de $A,B$ son $\alpha u_a,\beta u_b$ por la corriente. Resulta [(Flujo-pares)](#eq-12-02). Esta demostración usa la integrabilidad cuadrática ya obtenida.

<a id="sec-12-32"></a>

#### 12.2. Qué parejas hay que cobrar

En cada sitio las unidades $b$ preceden a las $a$. Cada clase está ordenada por llegada con las primeras delante. En una marca se pasan a la derecha las primeras $B_i$ y las primeras $A_i$ a la cola de su respectiva clase. Una $a$ jamás pasa a una $b$, pues si alcanza su sitio la otra queda delante, y si la $a$ sale de un sitio todas las $b$ de ese sitio también salen. En el salto de $i$ se adelantan exactamente $B_i a_{i+1}$ parejas, evaluadas antes de la marca.

Para seguir las unidades en $[-T,0]$ con anclas enteras al inicio usemos fronteras $K_i^a=h_i^1-h_i^2$, $K_i^b=h_i^2-h_i^3$. Las etiquetas de clase $a$ presentes en $i$ son los enteros en $(K_{i-1}^a,K_i^a]$, con las mayores delante. En un salto baja $K_i^a$ en $A_i$, trasladando precisamente esos números a la fila siguiente, y análogamente para $b$. Las densidades positivas en los dos extremos temporales y la monotonía de las fronteras en tiempo aseguran que todas las etiquetas estén representadas siempre.

En el suceso $\mathcal H$ de que $0,2n$ admitan el mismo origen óptimo $z$ a tiempo $-T$ bajo el equilibrio intermedio, comparando los dos puntajes óptimos con los mismos caminos en los otros equilibrios,

<a id="eq-12-05"></a>

$$
         K_0^a(0)\ge K_z^a(-T),\qquad K_{2n}^b(0)\le K_z^b(-T).
\tag{12.5}
$$

Por tanto todas las $a$ en $(0,n]$ al final estaban estrictamente a la derecha de $z$ al principio. Todas las $b$ en $(n,2n]$ al final estaban en $z$ o a su izquierda. Cada pareja de esas dos listas ha tenido un adelantamiento.

Escribimos $a(I)=\sum_{i\in I}a_i(0)$ y análogamente $b(I)$. Asignemos todo adelantamiento en la losa a la fila **final** de su unidad $a$. La intensidad media por fila es la misma que al asignar a la fila del salto. En efecto si $D_{i,k}$ cuenta lo enviado desde $i$ a $k$, el seguimiento es equivariante por traslación porque el ancla sólo renumera las etiquetas. Así $\sum_i\mathbb E D_{i,0}=\sum_i\mathbb E D_{0,-i}$ por Tonelli y traslación. Por compensación y [(Flujo-pares)](#eq-12-02) obtenemos

<a id="eq-12-06"></a>

$$
         \mathbb E[\mathbf1_{\mathcal H} a((0,n])b((n,2n])]
                       \le nT\alpha\beta(u_b-u_a).
\tag{12.6 · Adelantamientos}
$$

La asignación a la fila final evita pagar el diámetro que pueden recorrer las unidades.

<a id="sec-12-53"></a>

#### 12.3. Dos escalas para el bloque

Tratemos conjuntamente $L(m)=\log^{3/2}(2+m)$ y $L(m)=1$. Suponemos

<a id="eq-12-07"></a>

$$
                 \|S_m-rm\|_4\le C\sqrt m\,L(m)
\tag{12.7}
$$

con uniformidad local. Está probado con el primer $L$ por [(Orden)](#eq-11-01). Para $Z=S_m$ el residuo de [(Balance-umbral)](#eq-08-04) satisface por Markov

<a id="eq-12-08"></a>

$$
     R_l(u)\le\operatorname{Var}(\mathbf1_{\{Z>l\}})
                \le C\left(1+\frac{|l-rm|}{\sqrt m L(m)}\right)^{-4}.
\tag{12.8}
$$

La suma de las raíces cuesta $C\sqrt m L(m)$. Con $R=\lceil (mt/L(m)^2)^{1/3}\rceil$ a $t\ge m^2 L(m)^2$, y la cota uno para el resto, obtenemos para cualquiera de los dos desempates

<a id="eq-12-09"></a>

$$
             \lambda_m(t)\le C\left(\frac{m^2 L(m)^2}{1+t}\right)^{1/3}.
\tag{12.9 · Bloque-umbral}
$$

Sean $h=\min(\alpha,\beta)\le1$,

<a id="eq-12-10"></a>

$$
 n=\lceil C_0 h^{-2} L(1/h)^2\rceil,\qquad T=C_1 n^2 L(n)^2 .
\tag{12.10}
$$

Con probabilidad al menos $3/4$ hay al menos $\alpha n/2$ unidades $a$ en la primera mitad y $\beta n/2$ unidades $b$ en la segunda. Basta que los cuatro bloques de gradientes correspondientes estén dentro de $hn/4$ de sus medias. La probabilidad de fallo es $\le C L(n)^4/(h^4 n^2)$, pequeña uniformemente tomando $C_0$ grande, pues $L(n)/L(1/h)\le C(1+\log C_0)^{3/2}$. Luego con $C_1$ grande se tiene $\mathbb P(\mathcal H)\ge3/4$ por [(Bloque-umbral)](#eq-12-09). Aplicando [(Adelantamientos)](#eq-12-06) a la intersección, cuya probabilidad es al menos $1/2$, resulta

<a id="eq-12-11"></a>

$$
           u_b-u_a\ge n/(8T)\ge d h^2 L(1/h)^{-4}.
\tag{12.11 · Secantes}
$$

Por convexidad, aplicando este argumento con el precio intermedio igual al punto medio, para $0<\Delta\le1$ deducimos

<a id="eq-12-12"></a>

$$
     v'(r+\Delta)-v'(r)\ge d\Delta^2 L(1/\Delta)^{-4}
                      \ge d'\Delta^3 .
\tag{12.12 · Separación}
$$

Usamos por ahora la versión con logaritmos. El paso ulterior a $L=1$ requiere probar la cuarta norma de orden raíz sin pérdida.

<!-- prueba/13_bandas.md -->

<a id="cap-13"></a>

### 13. Dos bandas y un piso de varianza

Fijado el compacto de pendientes, diremos que una probabilidad es pequeña a escala $s$ si para todo $B>0$ fijo es a lo sumo $C_B\exp[-(\log s)^B]$ para $s$ grande. Se admite una unión de hasta $\exp[(\log s)^{B_0}]$ de esas excepciones uniformes para cualquier $B_0$ fijo, elevando el exponente que se pide en cada una. También se puede cambiar de escala entre duraciones cuyos logaritmos se dominan recíprocamente por potencias fijas. Usaremos

<a id="eq-13-01"></a>

$$
             L_s=\exp(\kappa\sqrt{\log s}),\qquad R_s=s L_s^{-8},
             \qquad a_s=\sqrt s\,L_s^{-3}
\tag{13.1}
$$

con una constante local $\kappa>0$ suficientemente pequeña.

<a id="sec-13-10"></a>

#### 13.1. Máximo libre y óptimos de equilibrio

En duración $s$ hacia la fila $y$ al tiempo cero tomamos $m=\lfloor cs\rfloor$, $j=v(r)$,

<a id="eq-13-02"></a>

$$
 \begin{aligned}
 X_y&=h_y(0)-h_{y-m}(-s)+rm-js ,\\
 W_y&=\max_{\pi:\,\pi(0)=y}\{H(\pi)+r\Delta i\},\\
 V_y&=\max\left(0,\max_{\pi:\,\pi(0)=y,\,
               |i(-u)-y+cu|\le R_s\ \forall u\in[0,s]}
                              \{H(\pi)+r\Delta i\}\right).
 \end{aligned}
\tag{13.2}
$$

El origen es libre en ambos máximos. Con el perfil de equilibrio ordinario, fuera de una excepción pequeña a escala $s$, para todo óptimo $\pi$ desde ese perfil,

<a id="eq-13-03"></a>

$$
 \begin{aligned}
       \sup_{0\le u\le s}|i(-u)-y+cu|&\le R_s ,\\
  |X_y|+|W_y-js|+|V_y-js|+|H(\pi)+r\Delta i-js|&\le C a_s .
 \end{aligned}
\tag{13.3 · Ahorro}
$$

El primer renglón se sigue de [(Banda)](#eq-07-15) eligiendo $8\kappa<d_0$. Damos otra prueba que servirá también al cambiar la medida. En las duraciones $u=s$ y $u$ enteras de $[\sqrt s,s]$ todos los desplazamientos $l$ de candidatos tienen $l\le3u$ salvo fallo exponencial en $u$. El candidato $m_u=\lfloor cu\rfloor$ da al menos $uj-rm_u-2u^{2/3}$ en marcas salvo fallo pequeño por [(Puntual)](#eq-05-01) y Lipschitz local de $G$. Los errores de los incrementos de la entrada respecto de $y-m_u$ en el corte $-u$ valen a lo sumo $u^{2/3}$ por [(Lista)](#eq-11-14). El desplazamiento $l$ en ese tramo de un óptimo satisface por tanto $H+r l\ge uj-3u^{2/3}$, pues el tramo es óptimo con la entrada de su propio corte.

Aplicando [(Afín)](#eq-01-13) al máximo en ese tramo hacia $y$ con los precios $z=r\pm u^{-1/8}$ y error $u^{2/3}$, para el signo de $l-cu$ tenemos

<a id="eq-13-04"></a>

$$
 (z-r)(l-cu)\le 4u^{2/3}+u[v(z)-v(r)-c(z-r)]
                   \le 4u^{2/3}+ C u |z-r| e^{-d\sqrt{\log s}} .
\tag{13.4}
$$

La última cota usa [(Velocidad)](#eq-06-01). El desvío es $\le C s^{19/24}+C s e^{-d\sqrt{\log s}}$. Reduciendo $\kappa$ queda margen para interpolar por monotonía de la fila entre cortes y hasta el destino. Para los óptimos de $W_y$ el mismo argumento a $u=s$, sin el error de la entrada, da la localización del origen en la banda inicial. Para estos óptimos libres sólo se afirma aquí la localización del origen.

En los cortes $-s$ y cero, cualquier lista determinista de $O(s)$ incrementos espaciales de longitud $\le10R_s$ tiene errores respecto de sus medias a lo sumo $a_s$ salvo probabilidad pequeña, por [(Lista)](#eq-11-14) y $\sqrt{R_s}=\sqrt s/L_s^4$. Para todos los orígenes $y-l$ de la banda inicial se aplica a la diferencia respecto de $y-m$ en $-s$, con media $r(l-m)$. Se tiene además $|X_y|\le s^{2/3}$ salvo probabilidad pequeña por [(Lista)](#eq-11-14) para la corriente y una suma. El óptimo de equilibrio está en la banda y su puntaje cambia, al retirar la entrada y usar $r\Delta i$, en a lo sumo $a_s$ respecto de $X_y+js$. Ello vuelve inactivo el piso en $V_y$. La comparación inversa vale para todo origen de la banda, en particular para cualquier ganador de $W_y$. Así $|X_y+js-V_y|,|X_y+js-W_y|\le a_s$ fuera de la misma clase de excepción.

Usemos $y'=y+\lceil4R_s\rceil$ en el mismo equilibrio. Las dos diferencias espaciales de los cortes extremos dan $|X_y-X_{y'}|\le2a_s$. Resulta $|V_y-V_{y'}|\le4a_s$ salvo probabilidad pequeña. Los dos máximos restringidos son independientes de igual ley porque basta consultar en recintos deterministas disjuntos, aun añadiendo una fila en sus bordes. Por tanto para una mediana $d_s$ de $V_y$ la probabilidad de $|V_y-d_s|>4a_s$ es pequeña, cruzando cada exceso con el semieje opuesto del otro máximo. Se tiene $\mathbb E X_y=0$ por estacionariedad, y $X_y,V_y$ tienen segunda norma $O(s)$ por [(Cruda)](#eq-08-06), [(Gradiente)](#eq-07-12) y [(Palabras)](#eq-01-01), luego $|d_s|=O(s)$. Cauchy–Schwarz en los fallos da $|d_s-js|\le5a_s+o(1)$. Queda probado [(Ahorro)](#eq-13-03). En particular las cotas de $W_y,V_y$ son ya para eventos de los relojes de la losa, sin consultar la entrada.

<a id="sec-13-45"></a>

#### 13.2. Una región delgada prescrita

Para una región determinista medible con a lo sumo $C_0 L_s$ filas por instante en la losa, una lista determinista de a lo sumo $C_0 s^2$ filas terminales y $\epsilon>0$ fija, es pequeña a escala $s$ la probabilidad de existencia de un camino de origen libre hacia esa lista que cumpla

<a id="eq-13-05"></a>

$$
          H(\pi)+r\Delta i-js\ge-\sqrt s\, L_s^{-2},\qquad
          \text{tiempo pasado en la región}\ \ge\epsilon s .
\tag{13.5 · Delgada}
$$

En efecto se fija un certificado de tal camino en los conos finitos antes de añadir en la región un proceso de Poisson independiente de tasa $\lambda=(\sqrt s L_s)^{-1}$. La ley aumentada tiene densidad $e^{-\lambda V}(1+\lambda)^N$ donde $V$ es el volumen de la región en tiempo y conteo de filas y $N$ el número de marcas allí en el ambiente evaluado. Su segundo momento bajo la ley original es $e^{\lambda^2 V}\le e^{C_0/L_s}$. Se pueden cobrar todas las marcas nuevas que caigan en la fila ocupada sin variar los avances. Condicionado en el camino elegido, con probabilidad al menos $1/2$ a $s$ grande se ganan al menos $\epsilon\sqrt s/(2L_s)$ por Chernoff. Esto violaría la cota superior de [(Ahorro)](#eq-13-03) para uno de los $W_y$ en la ley aumentada. Cauchy–Schwarz y la unión en la ley ordinaria concluyen.

<a id="sec-13-55"></a>

#### 13.3. De tiempo a espacio

Para $n\ge1$ tomamos $t=n/c$, $Y=J_0(t)-jt$ y $Q=h_{-n}(0)-h_0(0)-rn$ en la misma realización. Su diferencia es exactamente el $X_0$ de esa losa por traslación temporal. Por [(Ahorro)](#eq-13-03), pagando los fallos por las normas crudas de orden $2p$,

<a id="eq-13-06"></a>

$$
          \|Y-Q\|_p\le C_p\sqrt n\,e^{-d\sqrt{\log(2+n)}}
           \qquad (1\le p<\infty).
\tag{13.6 · Viaje}
$$

Las constantes son locales en $r$. La variable $Q$ tiene la ley de $S_n-rn$ por traslación espacial. En [(Poisson-cx)](#eq-03-18) a $m=0$ y $s=0$ podemos tomar el cuadrado centrado prolongado por tangentes fuera de un intervalo simétrico y luego hacer crecer el intervalo por convergencia monótona. Resulta $\|Y\|_2\ge\sqrt{jt}$. Por desigualdad triangular inversa en órdenes dos y uno, usando también [(Ruido)](#eq-03-19),

<a id="eq-13-07"></a>

$$
 \begin{aligned}
     n^{-1}\operatorname{Var}_{\mu_r} S_n
        &\ge j/c-C e^{-d\sqrt{\log(2+n)}},\\
     n^{-1/2}\mathbb E|S_n-rn|
        &\ge\sqrt{2j/(\pi c)}-o(1).
 \end{aligned}
\tag{13.7 · Piso}
$$

La segunda línea admite el mismo resto que la primera, con otras constantes. Para una Poisson $N$ de media $\lambda$, la resta de las dos colas al evaluar la parte positiva da $\mathbb E|N-\lambda|=2\lambda\mathbb P\{N=\lfloor\lambda\rfloor\}$. Stirling con resto relativo $O(1/\lambda)$ a distancia acotada de la media da la afirmación porque $jt=n j/c$ está entre dos múltiplos positivos de $n$. En particular ambas cotas se obtienen antes de saber si hay límite de la varianza normalizada.

<!-- prueba/14_testigos.md -->

<a id="cap-14"></a>

### 14. Cambiar de medida en el corte

La escasez de caminos deberá seguir siendo útil cuando se busca una arista en casi empate. El sesgo de esta búsqueda puede afectar la propia entrada de equilibrio. Aislamos la pérdida en probabilidad que se permite al consultar el pasado.

<a id="sec-14-5"></a>

#### 14.1. Un marco para el déficit

Para $u$ en un intervalo acotado y $i\in\mathbb Z$ sean $J_i$ un evento y, en él, $b_{i,k}$ una lista con soporte viable finito y $b_{i,i}\ge0$, ambos determinados por los relojes posteriores a $u$. Las coordenadas fuera del soporte valen $-\infty$. Ponemos

<a id="eq-14-01"></a>

$$
 \mu(X)=\int \mathbb E\sum_i\mathbf1_{J_i} X_i(u)\,du,\qquad
 D_i=\max_k(h_k(u)+b_{i,k})-h_i(u)\ge0 .
\tag{14.1}
$$

La notación $\mu$ sin subíndice en este cálculo es para una medida de masa finita por hipótesis, distinta de la marginal ordinaria $\mu_r$ del perfil. Se dejan implícitos los índices de los eventos consultados. Para $B\ge2$ entero fijo sean

<a id="eq-14-02"></a>

$$
              w(z)=\exp[(\log(2+z))^B],\qquad
              A=\sup_{z\ge0}\mu(D_i\le z)/w(z).
\tag{14.2}
$$

Las constantes no dependerán de la longitud del intervalo, los eventos ni las listas.

**Consulta de relojes.** Para una duración $L\ge1$, si $E$ tiene probabilidad $\le\delta$ en $J_i$ condicionalmente a los relojes posteriores a $u$ y la historia hasta $u-L$, entonces

<a id="eq-14-03"></a>

$$
          \mu(D_i\le z,E)\le C\sqrt\delta\, w(z)\exp[C(\log(2+L))^B]\, A.
\tag{14.3 · Consulta}
$$

Se permiten auxiliares independientes. Para cualquier fila $k$ elegida por los relojes posteriores a $u$, y cualquier antigüedad prefijada $\ell\ge0$,

<a id="eq-14-04"></a>

$$
   \mu(D_i\le z,\ |\eta_k(u-\ell)|>x)
       \le C e^{-d x}w(z)\exp[C(\log(2+\ell))^B]\,A.
\tag{14.4 · Sitio}
$$

Estas cotas requieren uniformidad en $i,u$ de las estimaciones condicionales. Todas las elecciones han de ser conjuntamente medibles.

<a id="sec-14-33"></a>

#### 14.2. Llevar el perfil al comienzo de la consulta

Escribamos

<a id="eq-14-05"></a>

$$
  \Phi(x)=\exp[(\log(2+x))^{2B}],\qquad
  A_*=\sup_{z\ge0,k}\frac{\mu(\mathbf1_{\{D_i\le z\}}\Phi(|\eta_k(u)|))}{w(z)}
\tag{14.5}
$$

con las selecciones de fila admitidas. Se cumple $A\le A_*<\infty$ por [(Gradiente)](#eq-07-12), la independencia de la entrada respecto del futuro y la finitud de $\mu$. Para $a,y\ge0$,

<a id="eq-14-06"></a>

$$
           w(z+a(1+y))\le C w(z)
              \exp[C(\log(2+a))^B+C(\log(2+y))^B] .
\tag{14.6}
$$

Si $z\ge [a(1+y)]^2$, basta el teorema del valor medio en $\log w$, cuyo incremento en longitud $\sqrt z$ está acotado. En el resto se acota el logaritmo directamente.

Sea $P$ el máximo de cobros hacia la fila $i$ en la losa de duración $L$. Tomamos clases $P\le a_0=\lceil16L\rceil$ y $a/2<P\le a$ con $a=2^m a_0$, $m\ge1$. Para una clase con extremo $a$, sea $Y=\max_{0\le l<a}|\eta_{i-l}(u-L)|$. La altura de $i$ creció a lo sumo $a(1+Y)$ por la cota de los avances, y el máximo con los precios fijos no decreció. Por tanto $D_i\le z$ requiere

<a id="eq-14-07"></a>

$$
         \max_k(h_k(u-L)+b_{i,k})-h_i(u-L)\le z+a(1+Y).
\tag{14.7}
$$

Esta última condición está en la información condicionada de [(Consulta)](#eq-14-03). Con esa información la probabilidad de $E$ en la clase, es decir de su intersección con la clase, es $\le\delta$ para la primera y $\le C\sqrt\delta e^{-da}$ para las restantes por [(Palabras)](#eq-01-01) y la media geométrica de las cotas.

Con el mismo futuro después de $u$ la integral de la condición necesaria se evalúa con la ley del perfil de $u$, por estacionariedad e independencia. Si $Y\le1$ se paga $A w(z+2a)$. Para $2^{l-1}<Y\le2^l$ con $l\ge1$ se paga a lo sumo

<a id="eq-14-08"></a>

$$
                      a A_*\, w(z+a(1+2^l))/\Phi(2^{l-1})
\tag{14.8}
$$

por la unión en las $a$ filas. La desigualdad sobre $w$ permite sumar, obteniendo para la clase entera $C A_*w(z)\exp[C(\log(2+a))^B]$. Multiplicando por la probabilidad condicional ya acotada y sumando en $a$ se obtiene [(Consulta)](#eq-14-03) con $A_*$.

Aplicamos esta versión a [(Testigo)](#eq-07-13) a la época $u-\ell$, aumentando la duración $R$ en $\ell$. Para $x$ grande las probabilidades a priori son $\le C\exp[-d x(R/x)^{2/9}]$ a partir de $R$ comparable con $x$, con un número acotado de pruebas por escala diádica. El condicionamiento es legítimo pues las pruebas son de relojes, con fila fijada por el futuro. La suma de las raíces con costo de duración está acotada por

<a id="eq-14-09"></a>

$$
             C\exp[C(\log(2+\ell))^B-d'x].
\tag{14.9}
$$

En efecto la pérdida restante a $R\asymp 2^l x$ es $\exp[O((1+\log x+l)^B)]$ frente al exponente negativo de orden $x\,2^{2l/9}$. Obtenemos [(Sitio)](#eq-14-04) con $A_*$. En $\ell=0$ integramos esta última desigualdad contra $\Phi'(x)$ desde $x_0$ tan grande que el factor de $A_*$ tras dividir por $w(z)$ sea $\le1/2$. Hasta $x_0$ basta el costo $\Phi(x_0)A$. Tomar el supremo da $A_*\le2\Phi(x_0) A$, como se requería.

<a id="sec-14-66"></a>

#### 14.3. Consulta de un intervalo mediante dos encajes

Sea $s$ grande, $1\le n\le C_1s$ y $Y=h_k(u-\ell)-h_{k+n}(u-\ell)$ con la misma regla de elección de la fila. Para cualquier $b_0>0$ existe un exponente $C_2$ tal que

<a id="eq-14-10"></a>

$$
 \begin{aligned}
  &\mu\big(D_i\le z,\ |Y-rn|>\sqrt n\,(\log s)^{C_2}\big)\\
  &\hspace{10mm}\le C A w(z)\exp[C(\log(2+\ell))^B-(\log s)^{b_0}].
 \end{aligned}
\tag{14.10 · Intervalo}
$$

El exponente puede depender de $B,b_0,C_1$ y del compacto. Evitamos aplicar directamente [(Orden)](#eq-11-01) bajo la medida con déficit.

Tomemos $\delta=s^{-4}$ y $T=P=\exp[C_0\log^2(C_0/\delta)]$ con la constante de [(Encaje)](#eq-07-07) en una ampliación fija. En particular $n\le\delta T/10$. Con $z_\pm=R(c\pm\delta)$ y $r_\pm=R(c\pm2\delta)$, usando $R$ para la aplicación inversa de $v'$, por [(Separación)](#eq-12-12)

<a id="eq-14-11"></a>

$$
                    |r_\pm-r|\le C\delta^{1/3}.
\tag{14.11}
$$

En efecto las separaciones de precios son menores que uno a $s$ grande por continuidad local uniforme y entonces se aplica la cota cúbica. Así $n|r_\pm-r|=O(1)$.

Primero, en los mismos relojes del equilibrio, [(Encaje)](#eq-07-07) para el intervalo examinado da

<a id="eq-14-12"></a>

$$
             Y_T^{z_-}(n)\le Y\le Y_T^{z_+}(n)
\tag{14.12}
$$

tras trasladar los extremos. El fallo está cubierto por los ensayos de [(Local)](#eq-07-08), que admiten [(Consulta)](#eq-14-03) con duración $T_{m+1}+\ell$ y probabilidad $\le C e^{-d T_m^{5/12}}$. La inclusión salvo nulo sigue siendo tal por condicionamiento en el futuro y Tonelli.

Segundo, para controlar sólo la probabilidad ordinaria de las diferencias de rectas de la desigualdad anterior, aplicamos [(Encaje)](#eq-07-07) centrado en $c+2\delta$ y en $c-2\delta$, con los mismos $\delta,T$. El lado inferior del primero y el superior del segundo dan

<a id="eq-14-13"></a>

$$
          Y_T^{z_+}(n)\le S_n^{r_+},\qquad S_n^{r_-}\le Y_T^{z_-}(n)
\tag{14.13}
$$

en la realización común de los tres equilibrios, con el mismo tipo de probabilidad de fallo. Por [(Lista)](#eq-11-14) a esas dos pendientes y la cota de centros, la probabilidad ordinaria de que las diferencias de rectas excedan el umbral de [(Intervalo)](#eq-14-10) en las direcciones peligrosas es $\le C\exp[-(\log s)^{b_1}]$ con $b_1$ arbitrario fijo, eligiendo $C_2$ suficientemente grande. El evento así estimado usa únicamente los relojes de duración $T$.

Aplicamos por tanto [(Consulta)](#eq-14-03) con duración $T+\ell$ a este último evento. Basta tomar $b_1>b_0+2B+2$ para absorber el costo de $T$. En la primera familia de ensayos se tiene $T_{m+1}\le T_m^{3/2}$, de modo que los exponentes de $T_m$ absorben las pérdidas logarítmicas a toda potencia y se puede sumar. En ambas aplicaciones queda el factor de $\ell$ escrito en [(Intervalo)](#eq-14-10). El argumento admite listas por unión si sus elementos se fijan dados los relojes posteriores, con los rangos de parámetros uniformes.

<a id="sec-14-100"></a>

#### 14.4. Transferencia a varias escalas

Sea $h$ el parámetro grande de referencia. Supongamos que el umbral $z$, las antigüedades $\ell$, las duraciones $s$ y el número de pruebas son $\le\exp[(\log h)^C]$, y $\log s\ge(\log h)^{1/C}$ para $C>1$ fijo. En las $s$ unidades anteriores a $u-\ell$, para destinos fijados por los relojes posteriores a $u$, podemos imponer [(Ahorro)](#eq-13-03) bajo $D_i\le z$ a costo en $\mu$ pequeño a escala $h$ multiplicado por $A$. Usaremos para la segunda línea de [(Ahorro)](#eq-13-03) la tolerancia $\sqrt s/L_s^2$.

En efecto los eventos de relojes solos se transfieren por [(Consulta)](#eq-14-03) con duración $\ell+s$, eligiendo las potencias de logaritmo del costo de fallo ordinario tan grandes que absorban $w(z)$, la duración y el número de pruebas. Para el primer renglón de [(Ahorro)](#eq-13-03) repetimos la prueba con $v=s$ y todos los enteros entre $\sqrt s$ y $s$, incluyendo la primera consulta aun para $s$ no entero. A duración $v$ en esa lista se aplica [(Intervalo)](#eq-14-10) a cada incremento en el corte anterior, con antigüedad $\ell+v$ y longitud $O(v)$. La tolerancia $\sqrt v(\log s)^{C_2}$ es $o(v^{2/3})$ para todo exponente fijo. Luego, para la comparación final, los errores del perfil en el corte inicial en longitudes $\le 2R_s+2$ son $\le a_s$ por [(Intervalo)](#eq-14-10) ya que $L_s$ domina toda potencia de $\log s$. El máximo restringido satisface la cota ordinaria con margen $O(a_s)$ y su truncamiento está inactivo, porque el máximo con piso está cerca de $js>0$. La comparación con este máximo en los dos sentidos basta para los óptimos de equilibrio y $X_y$. No se ha aplicado una cota en ley ordinaria al ganador de una selección dependiente de sus relojes.

Incluso si el futuro elige los parámetros dentro de esos rangos se conserva la estimación integrada. En efecto sea $q=\log h$, $M=\exp(q^C)$ y $s_{\min}=\exp(q^{1/C})$. Usamos $D_i\le M$ y completamos las listas con pruebas vacías hasta el máximo posible. Para [(Consulta)](#eq-14-03) fijamos horizontes deterministas que cubran todas las elecciones, conservando así el mismo $A$ integrado. Basta $2M$ para las pruebas de la losa y $2M+T(M)$ o $2M+T_{m+1}(M)$ para las rectas y los fallos de encaje. Las probabilidades se evalúan uniformemente dado el futuro, conservando para cada prueba su umbral propio. En las primeras el costo logarítmico es $O(q^{2BC})$ frente a un ahorro de orden al menos $q^{b_1/C}$ en el logaritmo de la probabilidad. Para el fallo de índice $m$ la pérdida es a lo sumo $C'(3/2)^{(m+1)B}q^{2BC}$ frente a un ahorro de al menos $d\exp[d'(3/2)^m q^{2/C}]$ usando $s_{\min}$. Se absorben también $w(M)$ y cualquier número polinómico en $M$ de pruebas. No se ha condicionado la cota integrada de [(Consulta)](#eq-14-03) en un futuro particular.

<!-- prueba/15_aristas.md -->

<a id="cap-15"></a>

### 15. Masa de aristas estrictas a tiempos arbitrarios

Tomemos dos destinos fijos $F,G$ en cualquier orden de filas y épocas, usando las mismas letras para las alturas alcanzadas por el equilibrio. Traslademos a cero la menor de las épocas. Hacia ellos, en un corte $u\in[-N,0)$, escribamos $P_k,Q_k$ para los premios futuros desde $k$. Usamos las listas de [(Consulta)](#eq-14-03) dadas por

<a id="eq-15-01"></a>

$$
 \begin{aligned}
 j_1&=i+1,\\
 J_i&=\{P_i,Q_{j_1}\text{ finitos},\quad P_i+Q_{j_1}>P_{j_1}+Q_i\},\\
 b_{i,k}&=\max(P_k-P_i,Q_k-Q_{j_1}),\\
 D_i&=\max_k(h_k(u)+b_{i,k})-h_i(u)
     =\max(F-P_i,G-Q_{j_1})-h_i(u).
 \end{aligned}
\tag{15.1}
$$

Tenemos $b_{i,i},b_{i,j_1}\ge0$ y $\mu(1)<\infty$ a $N$ fijo por el cono de acceso a $F$. Usamos $B=100$ en la definición del peso. Probaremos

<a id="eq-15-02"></a>

$$
         A=\sup_{z\ge0}\frac{\mu(D_i\le z)}{w(z)}\le C,
             \qquad w(z)=\exp[(\log(2+z))^{100}],
\tag{15.2 · Aristas}
$$

con una constante independiente de $N$, de los dos destinos y de su separación temporal. Este peso crecerá más rápido que lo necesario para contar los posibles niveles y tiempos de un par de máximos y más despacio que cualquier exponencial de tasa positiva en $z$.

<a id="sec-15-21"></a>

#### 15.1. Dos máximos y un solo cruce

Para cada entero $l$ y cada corte clasificamos los orígenes con al menos un acceso según

<a id="eq-15-03"></a>

$$
           Q_k\le P_k+l \quad\text{o bien}\quad Q_k>P_k+l .
\tag{15.3}
$$

Sean $M_l^F,M_l^G$ los máximos en los dos grupos de $h_k+P_k$ y $h_k+Q_k$ respectivamente, con valor $-\infty$ en vacío. Están acotados por $F,G$ y son no decrecientes al mover el corte hacia el futuro. Una continuación óptima de su propio lado conserva la clasificación. De perderla, empalmar el prefijo con la mejor continuación al destino opuesto habría invalidado la clasificación inicial. El puntaje al continuar no baja. Vale también entre instantes previos y posteriores a una marca con la convención de [(Caminos)](#eq-01-02).

A nivel y corte fijos hay a lo sumo un $i$ en $J_i$ con

<a id="eq-15-04"></a>

$$
                   Q_i-P_i\le l<Q_{j_1}-P_{j_1}.
\tag{15.4 · Cruce-único}
$$

Para tiempos iguales vale por cruce, en cualquiera de las orientaciones de los destinos. Si $F$ es anterior, de fila $x$, en la lista de filas con acceso a $F$ la segunda clase equivale a la existencia de un $y$ en la época de $F$ con

<a id="eq-15-05"></a>

$$
                 H(k,y)+C_y>H(k,x)+l ,
\tag{15.5}
$$

donde $H$ es el premio hasta esa época y $C_y$ es el posterior hacia $G$. Para $y\le x$ esta condición define un segmento inicial de la lista. Si vale para $k$ y $k'<k$ tiene acceso a $x$, al cruzar los caminos de $k'$ a $x$ y de $k$ a $y$ se obtiene acceso de $k'$ a $y$ con diferencia respecto de $x$ al menos la anterior. Para $y\ge x$ se obtiene un segmento final. Los orígenes con acceso a $x$ forman un intervalo por el cono y los demás viables son de la segunda clase. Luego la primera clase es un intervalo en la lista viable. Si $G$ es anterior, se intercambian los destinos y se toma el nivel $-l-1$ por integralidad. La segunda clase original es entonces el intervalo. En ambos casos sólo cabe un cambio desde la primera a la segunda clase. Esta prueba permite que la diferencia de premios carezca de monotonía espacial.

<a id="sec-15-41"></a>

#### 15.2. Tolerancias y aumento cerca de una fila

Fijemos $z\ge0$ y usemos $h$ sin índice para una tolerancia, con $r_0$ entero grande a elegir. Para $g_0(x)=\lceil\exp[(\log(2+x))^4]\rceil$ pongamos

<a id="eq-15-06"></a>

$$
 \begin{gathered}
 h=r_0\lceil1+z\rceil,\qquad P=g_0(h),\quad W=10P,\quad Z=W^4,\\
 L=g_0(Z),\qquad a=L g_0(L),\quad S=2a .
 \end{gathered}
\tag{15.6 · Duraciones}
$$

Recordemos $L_s=\exp(\kappa\sqrt{\log s})$, $R_s=s/L_s^8$. En particular $L_P,L_L,L_a$ dominan, respectivamente, toda potencia fija de $h,Z,L$ a $h$ grande. Los logaritmos de las duraciones son a lo sumo $C(\log h)^{64}$.

En este capítulo llamamos error a una cantidad de módulo $\le C_b A \exp[-(\log h)^b]$ para cada $b>0$ fijo, a $h$ suficientemente grande según $b$. Se pueden multiplicar los errores por cualquier potencia fija de $S$ o de $w(Z)$, pidiendo al comienzo un exponente mayor. Todas las constantes son independientes de $r_0$ para $h$ grande, pues usaremos sólo $z\le h$. Al intersectar con $D_i\le Z$ se pagan como errores las excepciones pequeñas a escala $h$ para pruebas de relojes de las últimas $S$ unidades, por [(Consulta)](#eq-14-03), también con auxiliares independientes. Asimismo los excesos de gradiente por encima de $h$ en filas y cortes prefijados de la losa por [(Sitio)](#eq-14-04), y los fallos de [(Ahorro)](#eq-13-03) con tolerancia $\sqrt s/L_s^2$ en duraciones $s=P,L,a,S$ por la transferencia a varias escalas. Cuando una fila dependa de los relojes de la losa se pedirán las pruebas para toda una lista previa.

Con $Y=h_i(u)$ y las demás alturas al mismo tiempo, definimos $E$ por las condiciones

<a id="eq-15-07"></a>

$$
 \begin{aligned}
 h_k+b_{i,k}&\le Y-3h &&(|k-i|>W),\\
 h_k&\le Y+Z,\qquad b_{i,k}\le Z,\qquad h_k+b_{i,k}\le Y+Z &&(|k-i|\le W).
 \end{aligned}
\tag{15.7 · Separar-filas}
$$

Entonces $E$ implica $D_i\le Z$. Probaremos

<a id="eq-15-08"></a>

$$
               \mu(D_i\le z)\le C\mu(E)+\text{error}.
\tag{15.8 · Aumentar}
$$

Para cada $i,u$ de la integral añadimos en las últimas $P$ unidades un Poisson independiente de tasa $\lambda=12h/P$ en la banda de radio $R_P$ hacia $(i,u)$. Sobre $D_i\le z$ salvo error hay un óptimo hacia $i$ contenido en la banda. Fijado ese camino antes de añadir, tiene cobros adicionales disponibles de media $12h$, por lo que con probabilidad condicional $\ge3/4$ gana al menos $6h$. Los precios y $J_i$ no cambian.

La densidad respecto de los relojes ordinarios en la banda de volumen $V$ vale $e^{-\lambda V}(1+\lambda)^m$ evaluada en el conteo aumentado $m$. Se cumple $\lambda^2 V\le C h^2/L_P^8$. El logaritmo bajo la ley aumentada tiene media $O(\lambda^2 V)$. Superar $\log 2$ exige una desviación de conteo al menos $d/\lambda$ con costo $\le C\exp[-d'\min(1/(\lambda^2 V),1/\lambda)]$ por Chernoff. Es pequeño a escala $h$ y se descuenta como error sobre el déficit original, bajo la ley conjunta de relojes y auxiliares.

La banda añadida cabe en $[i-2P,i+2P]$. No se mejoran alturas a distancia mayor que $W$ salvo error. Hacia la izquierda es imposible, y para llegar a la derecha el alcance desde la fila $i+2P$ en tiempo $P$ debería superar $8P$, con costo exponencial por dominación con tasa dos. En esa misma dominación el máximo número de cobros hacia cada fila del radio $W$ es $\le40P$ salvo fallo exponencial por [(Palabras)](#eq-01-01). Exigimos también los gradientes ordinarios de módulo $\le P$ en radio $60P$ tanto al inicio como al final de esta losa, con fallo admisible por [(Sitio)](#eq-14-04). El nuevo puntaje hacia una fila del radio $W$ supera entonces al anterior a lo sumo en $CP^2$, comparándolo con la permanencia desde el inicio. Los valores anteriores en ese radio diferían de $Y$ en a lo sumo $CP^2$. De $D_i\le z$ se sigue allí $b_{i,k}\le z+CP^2$. Se satisfacen las tres condiciones interiores en el ambiente aumentado porque $Z=W^4$. Para el exterior basta el aumento de $Y$ de al menos $6h$ frente a la tolerancia $z\le h$. Por tanto el nuevo evento $E$ junto con la cota de densidad dos tiene masa al menos $(3/4)\mu(D_i\le z)$ menos errores. Quitando las demás condiciones, la masa es a lo sumo $2\mu(E)$ por el cambio de ley. Esto prueba [(Aumentar)](#eq-15-08).

<a id="sec-15-76"></a>

#### 15.3. Elegir una trayectoria sin alterar la asociación

Fijamos la entrada a tiempo $u-S$ y los relojes posteriores a $u$. Hacia $(i,u)$ elegimos un óptimo $\chi$ desde esa entrada por prioridad determinista de certificados. Un certificado especifica sus cobros y las decisiones de avance o permanencia, admitiendo omitir marcas verticales, opción que no mejora un óptimo. Se admite el certificado vacío. Su valor suma la altura de entrada y el número de cobros especificados. Al agregar marcas, los certificados ya presentes y sus valores se conservan en esta descripción. Usamos primero el mejor valor y en empates un orden total medible de estas listas que no dependa de las demás marcas, por ejemplo número de cobros, palabra de decisiones y tiempos en orden lexicográfico. La elección existe por el cono finito.

Por [(Inserción)](#eq-01-15) múltiple, podemos integrar fijando primero una lista $\pi$ insertada. Se suma por longitud, decisión y filas, con los tiempos ordenados de integración. En los relojes restantes, llamados fondo, sea $E_\pi$ el evento de que valga $E$ y se elija esa lista. Es decreciente. En efecto se excluye todo certificado preferible y en [(Separar-filas)](#eq-15-07) se sustituye $Y$ por el valor fijo $Y_\pi$ del certificado, quedando sólo cotas superiores para las otras alturas. Al integrar las probabilidades de $E_\pi$ con la entrada, el futuro, los índices y las listas, con el peso de $\mu$, se obtiene exactamente $\mu(E)$ por la elección única y Tonelli. Usaremos esta descripción antes de toda condición adicional de regularidad en los relojes.

Dividimos la losa en $S/L$ tramos de duración $L$. En cada uno tomamos cajas de anchura $\lceil R_L\rceil$ en la coordenada lateral $x-i+c(u-t)$ para la fila $x$ a tiempo $t$, con paredes en múltiplos de esa anchura. Guardamos las cajas que tocan $[-4R_S,4R_S]$ en tal coordenada. Su unión $\mathcal B$ tiene volumen $\le C S R_S$ usando bordes semiabiertos para las medidas. En cada tramo retiramos las cajas guardadas cuyo cierre toca $\pi$, incluyendo ambas filas de cada avance y ambos lados de los cortes temporales. Sean $\mathcal U_\pi$ las retiradas y $\mathcal R_\pi$ las restantes. No hay marcas de la lista en $\mathcal R_\pi$.

La lista es regular si en cada tramo se retiran a lo sumo $C_0$ cajas con $C_0$ una constante grande fija. El costo de $E$ con $\chi$ no regular es un error. En efecto aplicamos [(Ahorro)](#eq-13-03) con duración $S$ hacia $i$ y con duración $L$ en cada tramo hacia todas las filas de su corte final a distancia $\le3S$ de $i$. Basta el perfil ordinario de cada corte, pues cada prefijo del óptimo realiza la altura allí. El rango de la coordenada lateral en cada tramo es por tanto $\le2R_L+2$ fuera de esos fallos. Para una lista regular toda sección de $\mathcal U_\pi$ tiene a lo sumo $C R_L$ filas.

<a id="sec-15-87"></a>

#### 15.4. Un competidor lejos de la lista

Sea $Q_\pi$ la existencia de una trayectoria que llegue a distancia $\le W$ de $i$ en $u$, con valor desde la misma entrada al menos $Y_\pi-2Z$ y con tiempo en $\mathcal R_\pi$ al menos $S/4$. Puede usar las marcas de la lista. Afirmamos que

<a id="eq-15-09"></a>

$$
                   \mu(E)\le 4\mu(E,Q_\chi^c)+\text{error}.
\tag{15.9 · Lejos}
$$

Para cada lista fija aumentamos la tasa del fondo en $\mathcal R_\pi$ en $\lambda=40Z/S$. Si antes se tenían $E_\pi$ y $Q_\pi$, al certificado elegido de $Q_\pi$ antes del cambio se agregan cobros de media al menos $10Z$. La probabilidad de ganar a lo sumo $3Z$ es $\le C e^{-dZ}$. Ganar más violaría $h_k\le Y_\pi+Z$ en la fila de llegada. Como $E_\pi$ es decreciente se sigue para la ley aumentada

<a id="eq-15-10"></a>

$$
          \mathbb P_+(E_\pi)\le
                \mathbb P(E_\pi,Q_\pi^c)+C e^{-dZ}\mathbb P(E_\pi).
\tag{15.10}
$$

El último término integrado es un error por $\mu(E)\le A w(Z)$.

El miembro izquierdo equivale a integrar la densidad de la nueva ley sobre $E_\pi$ bajo la original. En $\mathcal R_\pi$ el conteo del fondo es el conteo total, pues no hay puntos de la lista. Antes de seleccionar $\chi$, para $\mathcal B$ y cada una de sus cajas imponemos que el conteo total difiera del volumen $V$ en a lo sumo $(1+\sqrt V)(\log S)^{B_2}$. Por Chernoff el fallo de cada prueba tiene probabilidad $\le C\exp[-d(\log S)^{B_2}]$. Hay un número polinómico en $S$ de pruebas. Para cada exponente de error solicitado se puede fijar $B_2$ suficientemente grande y aplicar [(Consulta)](#eq-14-03) sobre $D_i\le Z$.

En una lista regular se restan del total a lo sumo $C S/L$ cajas, de volumen a lo sumo $C L R_L$ cada una. En consecuencia el logaritmo de la densidad en módulo se acota en la realización original por

<a id="eq-15-11"></a>

$$
 \begin{aligned}
 &C\lambda^2 S R_S+
    C\lambda(\log S)^{B_2}\!\left(\sqrt{S R_S}+(S/L)\sqrt{L R_L}\right)\\
 &\quad\le C Z^2 L_S^{-8}+
    C Z(\log S)^{B_2}\big(L_S^{-4}+L_L^{-4}\big)=o(1).
 \end{aligned}
\tag{15.11}
$$

Se usa [(Duraciones)](#eq-15-06), en particular $\log S=O((\log L)^4)$ y $L_L$ domina todo producto de potencias fijas de $Z,\log S$. El control simultáneo de conteos permite usarlo con las cajas tocadas por la lista sin imponerlo en la ley aumentada. Al reintegrar, el miembro izquierdo es al menos $\mu(E)/2$ menos errores. Esto prueba [(Lejos)](#eq-15-09) con holgura.

<a id="sec-15-115"></a>

#### 15.5. Un competidor cercano que evita la lista

Sea $Q'_\pi$ la existencia en una de las dos mitades de longitud $a$ de un camino con las siguientes cuatro propiedades.

- No cobra marcas de $\pi$ en esa mitad.
- Termina la mitad a distancia $\le3S$ de $i$.
- Ocupa $\mathcal U_\pi$ por tiempo al menos $a/2$.
- Su premio en la mitad cumple $H+r\Delta i-ja\ge-\sqrt a/L_a^2$.

Sea $\widetilde Q_\pi$ la existencia de un camino en el fondo solo, con las últimas tres propiedades. Entonces $Q'_\pi\subseteq\widetilde Q_\pi$, puesto que un camino que no cobra marcas de la lista sobrevive al retirarlas. Esta inclusión basta aunque una permanencia en la fila de una marca reinsertada obligue a cobrarla. A lista fija $\widetilde Q_\pi$ es creciente en el fondo. Para una lista regular tiene probabilidad pequeña a escala $a$ por [(Delgada)](#eq-13-05), ya que $C R_L\le L_a$ a $h$ grande y hay $O(S)$ destinos por mitad.

Por asociación de los relojes, la probabilidad de intersección de $\widetilde Q_\pi$ con $E_\pi$ decreciente está acotada por el producto. En esta aplicación se fijaron la lista, la entrada y el futuro. La asociación para el fondo se obtiene también proyectando sobre conteos en particiones finitas crecientes que generen la información, pues los puntos uniformes condicionados se pueden acoplar por inclusión en cada conteo. La desigualdad para los conteos independientes pasa al límite por convergencia de martingalas. Reintegrando, el factor de $E_\pi$ cuesta a lo sumo $\mu(E)\le A w(Z)$ y la parte de listas no regulares es un error. Así

<a id="eq-15-12"></a>

$$
                           \mu(E,Q'_\chi)\le\text{error}.
\tag{15.12 · Cerca}
$$

<a id="sec-15-133"></a>

#### 15.6. Aumento forzado de un máximo

En $E$, salvo errores, imponemos $|h_{j_1}-Y|\le h$ y los controles de [(Ahorro)](#eq-13-03) para todos los óptimos en las últimas $S$ unidades hacia las filas en radio $W$ de $i$. Están en $\mathcal B$, pues $W=o(R_S)$, y en radio $3S$ al tiempo medio. Imponemos también la cota inferior $H+r\Delta i-ja\ge-\sqrt a/L_a^2$ en cada mitad de esos caminos. Se obtiene pidiendo [(Ahorro)](#eq-13-03) hacia todas las filas posibles al final de cada mitad. Los prefijos de un óptimo realizan la altura ordinaria.

Sea $l$ el entero más próximo a $b_*=Q_{j_1}-P_i$ entre los permitidos en [(Cruce-único)](#eq-15-04). Éstos existen por $J_i$. La distancia a $b_*$ es $\le Z+1$, porque

<a id="eq-15-13"></a>

$$
   Q_i-P_i-b_*\le b_{i,i}\le Z,\qquad
   b_*-(Q_{j_1}-P_{j_1})\le b_{i,j_1}\le Z .
\tag{15.13}
$$

Además $F-Y-P_i\in[0,Z]$ y $G-Y-Q_{j_1}\in[-h,Z]$ usando los competidores $i,j_1$. Por tanto

<a id="eq-15-14"></a>

$$
  |l-(G-F)|\le5Z,\qquad M_l^F(u)\ge F-Z,\qquad M_l^G(u)\ge G-2Z .
\tag{15.14 · Últimos-niveles}
$$

Los ganadores de ambos lados están a distancia $\le W$ de $i$ porque fuera el puntaje con el precio corregido es a lo sumo $Y-3h$, inferior al de los dos competidores en sus propios lados. Sus alturas ordinarias son al menos $Y-h-Z\ge Y-2Z$ por la cota sobre los precios en el interior.

Supongamos ahora que faltan $Q_\chi,Q'_\chi$ y que ninguno de los dos máximos aumentó en $[u-S,u]$. Elegimos para cada lado un origen que realice su máximo en $u-S$ y una continuación óptima a su propio destino. El máximo correspondiente es finito porque lo es en $u$ y permanece constante. La continuación conserva su clase y realiza en todo corte de la losa tanto la altura ordinaria como el máximo de su lado, pues de lo contrario se mejoraría ese máximo. Denotemos los dos caminos por $\pi_F,\pi_G$.

Si en el sentido del tiempo se puede pasar de $\pi_F$ a $\pi_G$ por un tramo de $\chi$ entre dos encuentros, el origen $k$ de $\pi_F$ puede obtener hacia $G$ el puntaje $M_l^G$. En efecto los tres caminos tienen las alturas ordinarias en los encuentros, de modo que se pueden concatenar. Se sigue

<a id="eq-15-15"></a>

$$
      M_l^G\le h_k(u-S)+Q_k(u-S)\le M_l^F+l.
\tag{15.15}
$$

En el orden inverso, desde el origen de $\pi_G$ se podría obtener hacia $F$ el puntaje $M_l^F$, dando $M_l^G>M_l^F+l$ por su clasificación estricta. No pueden valer ambos órdenes. Se cuentan como encuentros las coincidencias de fila justo antes o justo después de una marca, en ese orden temporal. En consecuencia en alguna de las dos mitades uno de los caminos evita por completo a $\chi$. Si ambos lo encontrasen en cada mitad se podrían usar la primera mitad y la segunda para empalmar en ambos órdenes.

Ese camino está en $\mathcal B$, con valor hacia su fila en $u$ al menos $Y-2Z$. Como no ocurre $Q_\chi$, pasa menos de $S/4$ en $\mathcal R_\chi$. En la mitad disjunta ocupa por tanto $\mathcal U_\chi$ al menos $S/4=a/2$, sin cobrar ninguna marca de la lista. El destino y el premio de esa mitad cumplen también las condiciones de $Q'_\chi$, contradicción. El argumento usa duraciones anteriores a ambos destinos aunque éstos difieran en tiempo.

<a id="sec-15-160"></a>

#### 15.7. Contar en una sola realización

Usamos un ancla común anterior a $-N-S$. Los niveles posibles de [(Últimos-niveles)](#eq-15-14) se reducen a lo sumo a $10Z+1$ porque la diferencia $G-F$ es la misma en toda la realización. A nivel fijo y corte fijo sólo cabe una arista por [(Cruce-único)](#eq-15-04). Para uno de los dos máximos hubo un aumento en la última losa. Su último aumento antes del corte tiene valor posterior a distancia $\le2Z$ de la cota terminal. Hay a lo sumo $2Z+1$ aumentos de esta clase por máximo porque son enteros y crecientes, incluso si el primero viene de $-\infty$. El horizonte extendido tiene cono finito y sólo hay finitos saltos. Cada aumento puede pagarse por una longitud de tiempo a lo sumo $S$.

Juntando [(Aumentar)](#eq-15-08), [(Lejos)](#eq-15-09), [(Cerca)](#eq-15-12), los fallos ya acotados y el conteo anterior, queda

<a id="eq-15-16"></a>

$$
              \mu(D_i\le z)\le C S Z^2+C' A/h .
\tag{15.16}
$$

Tomamos $r_0$ fijo suficientemente grande para la cota con exponente de error uno y $C'/r_0\le1/2$. Como $\log(SZ^2)\le C_{r_0}(1+\log(2+z))^{64}$, dividir por $w(z)$ y tomar supremos da $A\le C''+A/2$. La cantidad $A$ era finita de antemano a $N$ fijo. Esto demuestra [(Aristas)](#eq-15-02).

<a id="sec-15-171"></a>

#### 15.8. Exponencial en el contacto

En la notación de [(Datos-arista)](#eq-09-03), con $m_i=f_i+f_{j_1}$ y $K_i$ el conteo de antecesoras en la unidad precedente, para algún $d>0$ se tiene

<a id="eq-15-17"></a>

$$
      \int_{-\infty}^0\mathbb E\sum_i
        \mathbf1_{\{X_F>0,\ d_G>d_F\}}e^{d(m_i+K_i)}\,du\le C .
\tag{15.17 · Contacto}
$$

En efecto esas dos condiciones implican en el ambiente sin las inserciones, con $b_i'=h_i(u)+f_i$,

<a id="eq-15-18"></a>

$$
 \begin{aligned}
 b_i'+P_i>F,\qquad &d_F=(1+P_{j_1}-P_i)^+,\\
 1+b_i'+Q_{j_1}>G,\qquad &d_G\le(1+Q_{j_1}-Q_i)^+ .
 \end{aligned}
\tag{15.18}
$$

Así hay acceso para $P_i,Q_{j_1}$ y se tiene $J_i$, incluso si falta algún acceso cruzado. Por integralidad $F-P_i,G-Q_{j_1}\le b_i'$ y entonces $D_i\le f_i$. Si $m_i+K_i=l$ basta el umbral de déficit $l$. Para $l$ grande alguno de los dos gradientes tiene módulo $\ge l/4$ o $K_i\ge l/4$. Por [(Sitio)](#eq-14-04) en $\ell=0$ y [(Consulta)](#eq-14-03) de duración uno con la cola de $K_i$, el costo de esa clase en la integral sin exponencial a horizonte $N$ es $\le C w(l)e^{-d' l}$. Para $l$ acotado basta [(Aristas)](#eq-15-02). Como $\log w(l)=o(l)$ se puede sumar con $0<d<d'$ y retirar $N$ por monotonía. La cota incluye cualquier orden de las dos épocas terminales.

<!-- prueba/16_difusivo.md -->

<a id="cap-16"></a>

### 16. Cotas difusivas

Para la ley ordinaria a pendiente $r$, localmente uniforme, probaremos sin [(CU)](#eq-55-10)

<a id="eq-16-01"></a>

$$
       \|J_0(t)-jt\|_p\le C_p\sqrt{1+t},\qquad
       \left\|\max_{0\le k\le n}|S_k-rk|\right\|_p\le C_p\sqrt n ,
       \quad 1\le p<\infty.
\tag{16.1 · Difusivo}
$$

Esta vez se fija el orden $p$ y se eliminan los logaritmos de la longitud.

<a id="sec-16-12"></a>

#### 16.1. Los dos pesos

Para $Y_t=J_0(t)-jt$, $t>0$, y $p\ge2$ par se tiene

<a id="eq-16-02"></a>

$$
           |\mathbb E[(f_0(t)-j)Y_t^{p-1}]|
                           \le C_p(1+\|Y_t\|_p^{p-2}).
\tag{16.2 · Actividad}
$$

Repetimos la comparación de [(Pasado)](#eq-11-03) con las mismas elecciones de $D,T$ y un segundo destino a época $z\in[-D,0)$. Al comienzo el costo es acotado y al promediar en $z$ también lo es sustituir la actividad media por $j$. En los bordes aplicamos directamente Hölder y [(Gradiente)](#eq-07-12) a $f^2(|Y_t|+2f)^{p-2}$, con el costo del segundo miembro de [(Actividad)](#eq-16-02).

Para cada par ordenado que aparece en [(Peso-áreas)](#eq-09-08) sea $\nu$ la medida de densidad $I_{ak}$ respecto del producto de tiempo, conteo de filas y ley ordinaria en el intervalo donde se integra el área. Como vimos, tanto los destinos del área como los de $Y_t$ son posteriores a la contracción en cada intervalo relevante. Con $B_i=m_i+K_i$ y $l\ge1$ entero,

<a id="eq-16-03"></a>

$$
 \begin{aligned}
    \nu(B_i\ge l)&\le C e^{-d l},\\
    \int_{\{B_i\le l\}} (|Y_t|+2m_i)^p\,d\nu
                          &\le C l^3\,\mathbb E(|Y_t|+4l)^p .
 \end{aligned}
\tag{16.3 · Dos-pesos}
$$

La primera cota se toma en el fondo por [(Contacto)](#eq-15-17), trasladando la época anterior de los dos destinos a cero y usando $I_{ak}\le m_i^2$. La segunda es [(Niveles-peso)](#eq-09-13) a orden $p+2$ con corte $l$. Su lado derecho se evalúa en la ley ordinaria de llegada.

Para $p=2$ basta la masa total de $\nu$. Para $p>2$ aplicamos Hölder en cada clase $l-1<B_i\le l$, obteniendo

<a id="eq-16-04"></a>

$$
 \begin{aligned}
   \int (|Y_t|+2m_i)^{p-2}\,d\nu
   &\le C\sum_{l\ge1}e^{-2d(l-1)/p}l^{3(1-2/p)}
                                  (\|Y_t\|_p+4l)^{p-2}\\
   &\le C_p(1+\|Y_t\|_p^{p-2}).
 \end{aligned}
\tag{16.4}
$$

Hay un número fijo de pares. De [(Peso-áreas)](#eq-09-08) y las estimaciones de los extremos resulta [(Actividad)](#eq-16-02).

Sea $m_p(t)=\mathbb E|Y_t|^p$. En el generador de $Y_t^p$, el término con la actividad centrada queda controlado por [(Actividad)](#eq-16-02). Para un término de orden $k\ge2$ en la amplitud, Hölder y [(Gradiente)](#eq-07-12) dan $C_p\|Y_t\|_p^{p-k}$. Luego

<a id="eq-16-05"></a>

$$
                m_p'(t)\le C_p(1+m_p(t))^{1-2/p}.
\tag{16.5}
$$

La continuidad absoluta local ya se justificó al demostrar [(Orden)](#eq-11-01). Integramos la derivada de $(1+m_p)^{2/p}$, lo que demuestra la cota temporal de [(Difusivo)](#eq-16-01). [(Viaje)](#eq-13-06) da la cota espacial en el extremo. Para el máximo se aplica el encadenamiento diádico de [(Orden)](#eq-11-01), ahora sin logaritmos, en un entero par al menos $\max(4,p)$. El paso a todo orden fijo menor se hace por monotonía de las normas.

<a id="sec-16-51"></a>

#### 16.2. Consecuencias antes de conocer la curvatura

Podemos aplicar [(Bloque-umbral)](#eq-12-09) y [(Secantes)](#eq-12-11) con $L=1$. En los compactos interiores se tiene ahora

<a id="eq-16-06"></a>

$$
          \lambda_m(t)\le C\left(\frac{m^2}{1+t}\right)^{1/3},\qquad
          u_b-u_a\ge d\min(\alpha,\beta)^2,\qquad
          |R(x)-R(y)|\le C\sqrt{|x-y|}.
\tag{16.6 · Apoyo-medio}
$$

Para separaciones mayores que uno en el segundo caso basta minimizar la diferencia positiva y continua de secantes en el compacto de ternas con ambas separaciones al menos uno. Para la última cota se toman los precios $R(x),R(y)$ y su punto medio y se usa convexidad.

En particular $\operatorname{Var}S_n$ tiene cota superior de orden $n$ y el piso de [(Piso)](#eq-13-07). El perfil linealmente interpolado

<a id="eq-16-07"></a>

$$
                 B_n^r(k/n)=\frac{h_k-h_0+rk}{\sqrt n}
\tag{16.7 · Perfil}
$$

es ajustado en $C_{\rm loc}(\mathbb R)$ incluso para pendientes variables en el compacto. Por [(Difusivo)](#eq-16-01), sus incrementos entre nodos a distancia $x$ tienen norma $p$ a lo sumo $C_p\sqrt x$. En una celda la interpolación da $C_p x\sqrt n\le C_p\sqrt x$. Separando a lo sumo tres tramos vale la cota general y se aplica el criterio de continuidad de Kolmogórov a $p>2$. En particular sobre compactos la seminorma de Hölder de exponente $1/4$ tiene primera norma uniformemente acotada. Basta sumar, en la malla diádica de paso $2^{-k}$, las normas de los máximos de incrementos vecinos multiplicadas por $2^{k/4}$. A orden ocho el costo es $O(2^{k/8-k/2+k/4})$ a escala $k$. El encadenamiento hasta la primera escala comparable a la distancia de dos puntos da la cota. La identificación de la ley requiere un argumento adicional.

<!-- prueba/17_contactos.md -->

<a id="cap-17"></a>

### 17. De la inserción al perfil ordinario

Las alturas terminales $h=(h_a)$ se leen en una lista finita de filas distintas a tiempo cero. Para el contacto de dos destinos $a<b$ usamos [(Datos-arista)](#eq-09-03), [(Área)](#eq-09-06) y

<a id="eq-17-01"></a>

$$
 \begin{aligned}
 \int D\,d\lambda &=\int_{-\infty}^0\mathbb E\sum_i D(u,i)\,du,\qquad
 d_{ab}=(d_b-d_a)^+,\\
 D_{ab}&=\sum_{z=0}^{d_{ab}-1}\min(X_a,X_b+z),\\
 B_{ab}&=\min(d_{ab},(X_a-X_b)^+),\\
 M_{b-a}&=\int I_{ab}\,d\lambda .
 \end{aligned}
\tag{17.1}
$$

La suma vacía vale cero. Aquí $M_n$ nombra la masa media de contacto a distancia $n$, independiente de $a$ por traslación. De [(Contacto)](#eq-15-17), $M_n\le C$ y se permiten también factores polinómicos en $m_i+K_i$. El fondo en $\lambda$ es el ambiente **sin** las dos inserciones. Usamos $I_{ak}^{\circ}=I_{\min(a,k),\max(a,k)}$ para $a\ne k$. La integralidad da

<a id="eq-17-02"></a>

$$
                        I_{ab}=D_{ab}+B_{ab}/2 .
\tag{17.2 · Mitad}
$$

En efecto la función integrada es afín en cada intervalo unitario y el error de la suma izquierda es la mitad del incremento total.

<a id="sec-17-20"></a>

#### 17.1. Retirada sin una tasa de mezcla

Para $\phi$ acotada e invariante por sumar una constante a todas las alturas, los valores medios de [(Potenciales)](#eq-09-01) en $-T$ satisfacen, con los destinos fijos,

<a id="eq-17-03"></a>

$$
      K_{\mathcal P_a}(-T)\longrightarrow j\,\mathbb E\phi(h),\qquad
      K_{\mathcal P_{b\setminus a}}(-T)\longrightarrow0 .
\tag{17.3 · Retirada}
$$

Basta que las evaluaciones de la función sean medibles. En efecto, si la respuesta de una marca es igual en todos los destinos, el test no cambia al recorrer la capa. Si es distinta, alguna diferencia respecto de la coordenada $a$ tiene módulo al menos uno. Truncando las amplitudes de los conos en $C_0\log(2+T)$, el error al sustituir la primera expresión por $\mathbb E[L_a\phi(h)]$ es en esa parte a lo sumo

<a id="eq-17-04"></a>

$$
 C\|\phi\|_\infty\log(2+T)
                 \sum_k \mathbb E\sum_i|A_i^a-A_i^k| = o(1)
\tag{17.4}
$$

por [(Respuesta)](#eq-08-08). Aquí $L_a=\sum_i A_i^a$. En el resto se usa la segunda norma de [(Masa-cruda)](#eq-08-09) y probabilidad menor que cualquier potencia inversa prefijada por los conos y [(Gradiente)](#eq-07-12). Para el segundo potencial la longitud total se paga directamente por la suma de diferencias de respuestas entre $a,b$.

Para $\epsilon>0$ pequeño fijo en $-T$ tomemos entradas de $\mu_{r\pm\epsilon}$ en acoplamiento ordenado, independientes en conjunto de la entrada original y de los relojes posteriores. Se propagan por esos mismos relojes. En el intervalo finito de gradientes que determina las alturas relativas, en el tiempo cero el perfil original queda entre los de comparación en orden de gradientes, salvo probabilidad $\le C_\epsilon e^{-d_\epsilon T^{1/3}}$ a $T$ grande. En efecto las tres velocidades están estrictamente separadas a $\epsilon$ fijo. Aplicamos [(Origen)](#eq-07-14) con tolerancia menor que un quinto del hueco mínimo entre velocidades. Para la cota superior el óptimo del precio mayor hacia la fila $x$ parte a la izquierda del óptimo original hacia $x-1$. Al intercambiar después del cruce se obtiene

<a id="eq-17-05"></a>

$$
             h_x^+ +h_{x-1}\le h_{x-1}^+ +h_x .
\tag{17.5}
$$

Para la inferior se intercambian los papeles con el precio menor. La probabilidad de fallo aún es despreciable con peso $L_a$ por [(Masa-cruda)](#eq-08-09).

Los comparadores discrepan en ese intervalo con probabilidad $O(\epsilon)$ por orden, integralidad y medias, con constante según la lista. Con peso $L_a$ este costo se multiplica exactamente por $j$. En efecto dados los relojes de la losa y las dos entradas de comparación, la media de $L_a$ es $j$ por [(Masa)](#eq-04-03). También la esperanza del test del comparador inferior con peso $L_a$ es exactamente $j$ veces su esperanza ordinaria. Sustituir en las dos medias el perfil original por ese comparador cuesta así $O(\epsilon)+o_T(1)$ para $\phi$ fija, lo que prueba [(Retirada)](#eq-17-03) enviando primero $T$ a infinito y luego $\epsilon$ a cero. En particular basta separar a precios fijos. No hace falta una estimación de la pendiente a la escala del corte.

<a id="sec-17-44"></a>

#### 17.2. Flujo de todas las coordenadas

Sea $e_a$ el vector unitario en la coordenada $a$. Para una función $\phi$ invariante por constantes, de clase $C^2$ con primeras y segundas derivadas acotadas, se cumple

<a id="eq-17-06"></a>

$$
 \begin{aligned}
 &\mathbb E\int_0^{f_a}\phi(h+w e_a)\,dw-j\mathbb E\phi(h)\\
 &\qquad=\sum_{k\ne a}\operatorname{sgn}(a-k)
                      \int I_{ak}^\circ\,\partial_k\phi(h)\,d\lambda+\mathcal E,
       \qquad
 |\mathcal E|\le C\sum_{k\ne a}\sum_l\|\partial_{kl}\phi\|_\infty .
 \end{aligned}
\tag{17.6 · Flujo}
$$

El valor absoluto de la izquierda para toda función invariante con costos Lipschitz por coordenada $L_k$ es $\le C\sum_{k\ne a} L_k$. Las constantes no dependen del número de filas.

Para comprobarlo, con $\phi$ inicialmente acotada, movemos $\mathcal P_a$ por [(Rutas)](#eq-09-04). En cero sólo se puede cobrar insertando en la propia fila y el límite anterior da la integral de la izquierda. En el pasado vale [(Retirada)](#eq-17-03). Dados $a<k$, la condición $d_a>d_k$ fuerza $X_k=0$. En efecto, con $X_k>0$ y $d_a>0$ hay accesos cruzados, de $i+1$ a $a$ y de $i$ a $k$. Por cruce y [(Datos-arista)](#eq-09-03), usando $L_a,R_a,L_k,R_k$ de esa fórmula,

<a id="eq-17-07"></a>

$$
          d_a\le(R_a-L_a)^+\le(R_k-L_k)^+=d_k,
\tag{17.7}
$$

una contradicción. Así en las alturas intermedias de [(Rutas)](#eq-09-04) la coordenada $k$ del recorrido partido menos la del recorrido único tiene signo débil $\operatorname{sgn}(a-k)$ y módulo de integral $I_{ak}^\circ$ por la cuenta de [(Área)](#eq-09-06). Para $k<a$ se usa la misma propiedad con los papeles invertidos. La propia coordenada coincide.

Esto prueba la cota Lipschitz por suma e integración, y permite aplicar [(Rutas)](#eq-09-04) a $\phi$ Lipschitz acotada hasta el pasado infinito. Para el desarrollo de primer orden integramos el gradiente de $\phi$ sobre el segmento entre los dos valores comparados. Cada punto de dicho segmento está a distancia en supremo $\le m_i$ de $h$. Sustituir cada $\partial_k\phi$ por su valor en $h$ cuesta en la arista a lo sumo

<a id="eq-17-08"></a>

$$
                 m_i\sum_{k\ne a}I_{ak}^\circ
                                     \sum_l\|\partial_{kl}\phi\|_\infty.
\tag{17.8}
$$

Se integra por [(Contacto)](#eq-15-17) con constante común por par. Para funciones no acotadas de la clase enunciada truncamos mediante $\phi_M=M\kappa(\phi/M)$ con $\kappa$ suave acotada, idéntica cerca de cero, $|\kappa'|\le1$. El nuevo término en la segunda derivada cuesta $O(\|\partial_k\phi\|_\infty\|\partial_l\phi\|_\infty/M)$. Se pasa al límite en la lista fija por [(Contacto)](#eq-15-17) e integrabilidad de los términos terminales por [(Gradiente)](#eq-07-12). Para la cota Lipschitz basta cortar los valores a $[-M,M]$.

<a id="sec-17-73"></a>

#### 17.3. Una unidad en el contacto

Para toda función invariante con costos Lipschitz $L_k$,

<a id="eq-17-09"></a>

$$
       \left|\int B_{ab}\phi(h)\,d\lambda-j\mathbb E\phi(h)\right|
                      \le C\sum_k L_k.
\tag{17.9 · Unidad}
$$

Tomamos primero $\phi$ acotada. Movemos $\mathcal P_{b\setminus a}$ desde el pasado, donde se anula por [(Retirada)](#eq-17-03). En cero se obtiene la misma integral que para $\mathcal P_b$ porque $a\ne b$. En el recorrido a altura $H_b+z$ de la coordenada $b$, $-X_b<z<d_b$, la condición de que $a$ esté quieta es

<a id="eq-17-10"></a>

$$
 \begin{cases}
 X_a\le -z,&z<0,\\
 d_a\le d_b-z,&z>0
 \end{cases}
 \qquad\text{en el partido},\qquad
 X_a+d_a\le d_b-z\quad\text{en el único}.
\tag{17.10}
$$

La resta de las longitudes vale

<a id="eq-17-11"></a>

$$
     (X_b-X_a)^++(d_b-d_a)^+-(X_b-X_a+d_b-d_a)^+=B_{ab}.
\tag{17.11}
$$

En efecto si $d_b<d_a$ se tiene $X_b=0$ y en el resto la cuenta es la de un mínimo. Además los indicadores coinciden salvo en el evento $X_a>0,d_b>d_a$, y la longitud total de discrepancia es a lo sumo $2m_i$ en ese evento. Estas diferencias pueden tener ambos signos.

Donde los dos indicadores valen uno se paga a lo sumo $\sum_{k\ne b} L_k I_{bk}^{\circ}$ por la variación de la función integrada en $z$. Donde difieren sustituimos por $\phi(h)$ a costo $\le2 m_i^2\mathbf1_{\{X_a>0,\ d_b>d_a\}}\sum_k L_k$. Las cotas son integrables por [(Contacto)](#eq-15-17). Así el valor terminal dista de $\int B_{ab}\phi(h)\,d\lambda$ en a lo sumo $C\sum_k L_k$. La cota Lipschitz de [(Flujo)](#eq-17-06) con $b$ en lugar de $a$ concluye la prueba. Aplicando a $|\phi|\wedge M$ y luego retirando el corte se obtiene integrabilidad ponderada para el caso no acotado y se extiende la fórmula por dominación.

Tomando la constante uno en [(Unidad)](#eq-17-09) y usando [(Mitad)](#eq-17-02),

<a id="eq-17-12"></a>

$$
    \int B_{ab}\,d\lambda=j,\qquad
    j/2\le M_{b-a}\le C,\qquad
    \int D_{ab}\,d\lambda=M_{b-a}-j/2 .
\tag{17.12 · Masas}
$$

En particular, con $M=\mathbb E f_0^2$, la aplicación de [(Flujo)](#eq-17-06) a $\phi(h)=h_a-h_b-r(b-a)$, para la que se anula el resto, da

<a id="eq-17-13"></a>

$$
            \operatorname{Cov}(f_0,S_n)+M/2=M_n,\qquad n=b-a.
\tag{17.13 · Mixta}
$$

El signo de la contribución de $\partial_b\phi=-1$ es positivo por $a<b$.

<a id="sec-17-115"></a>

#### 17.4. Regreso a la ley ordinaria para otros pesos

En $C_{\rm loc}(\mathbb R)$ usaremos la distancia $\sum_{m\ge1}2^{-m}\min(1,\|g-g'\|_{[-m,m]})$ con normas del supremo. Para $0\le F\le1$ Lipschitz, $n\ge1$, $l\ge2$ entero, y para toda pareja $a<b$,

<a id="eq-17-14"></a>

$$
 \int I_{ab} F(B_n^r)\,d\lambda
 \le C l^3\big(\mathbb E F(B_n^r)+4l n^{-1/2}\operatorname{Lip}(F)\big)
                    +C e^{-dl}.
\tag{17.14 · Perfil-directo}
$$

También se puede partir el dominio de $(i,u)$ en celdas medibles deterministas $Q$ en cantidad numerable. Si para cada una hay un suceso $E_Q$ medible respecto de la restricción de los relojes al exterior de una región medible determinista que contiene, para cada $(i,u)\in Q$, las filas a distancia $\le l+2$ de $i$ en $[u-1,u]$, entonces

<a id="eq-17-15"></a>

$$
 \int I_{ab}\mathbf1_{E_{Q(i,u)}}\,d\lambda
       \le C l^3 \mathbb P\big(\bigcup_Q E_Q\big)+C e^{-dl}.
\tag{17.15 · Exterior-directo}
$$

En efecto, a horizonte finito integramos en $m_i+K_i\le l$, pagando la cola por [(Contacto)](#eq-15-17). Repetimos el cambio de variables de [(Niveles-peso)](#eq-09-13), ahora con un peso funcional o un suceso. Se ancla el proceso antes del comienzo de la primera unidad afectada. La contracción de la lista de antecesoras conserva todas las alturas terminales y las dos inserciones las modifican en a lo sumo $2l$ cada una. Tras reanclar en la fila cero e interpolar, el cambio del perfil en la distancia elegida es a lo sumo $4l/\sqrt n$. El suceso de la celda queda intacto porque todas las operaciones ocurren en la región indicada.

Así en la realización de llegada se puede usar para todos los niveles cobrados el mismo mayorante, dado por $F$ del nuevo perfil más $4l\operatorname{Lip}(F)/\sqrt n$, o por la indicadora de la unión. Esto se hace conservando aún el corte de la realización de partida. La misma cuenta por pares y niveles da el factor $\mathrm e\,l(l+1)(2l+1)$ contra la media ordinaria del mayorante. Quitamos el horizonte por monotonía. Ninguno de estos pasos supone la independencia del perfil y del contacto.

<!-- prueba/18_franja.md -->

<a id="cap-18"></a>

### 18. Tránsitos dentro de una franja

Introducimos las escalas sin suponer una cota de segundo orden de la forma. Con $z$ en un compacto interior, $j_z=v(z)$, $c_z=v'(z)$, trabajamos en el equilibrio ordinario a precio $z$. Para $t\ge0$ sean

<a id="eq-18-01"></a>

$$
 \begin{aligned}
 X_z(t)&=h_{\lfloor c_zt\rfloor}(t)-h_0(0)
             +z\lfloor c_zt\rfloor-j_z t,\\
 U_z(T)&=1+\sup_{0\le t\le T}\mathbb E|X_z(t)|.
 \end{aligned}
\tag{18.1 · Tránsito}
$$

$X_z(t)$ está centrado. Trasladar el origen no altera su ley. Cambiar el redondeo cuesta a lo sumo una constante en cada norma fija por [(Gradiente)](#eq-07-12). Por [(Difusivo)](#eq-16-01) aplicado por separado en el tiempo y en el espacio se tiene $U_z(T)\le C\sqrt{1+T}$.

Para una trayectoria $\pi$ de duración $t$ y desplazamiento $\Delta i$ escribimos

<a id="eq-18-02"></a>

$$
                    Z_z(\pi)=H(\pi)+z\Delta i-j_z t .
\tag{18.2}
$$

Aquí $H(\pi)$ es el premio de esa trayectoria. En $[0,T]$ sea $\mathcal B$ la franja de secciones $|i-b-c's|\le R$ a tiempo $s$, con $R\ge1$ y $0\le c'\le1$. Las constantes siguientes no dependen del centro, radio, velocidad de la franja ni de $T$.

<a id="sec-18-20"></a>

#### 18.1. Un extremo temporal fijo

Sea $P_z$ la parte positiva del supremo de $Z_z$ sobre todos los caminos contenidos en $\mathcal B$ con época final $T$ y época inicial arbitraria en $[0,T]$, con ambas filas libres. El vacío da cero para $P_z$. Se tiene

<a id="eq-18-03"></a>

$$
             \mathbb P\{P_z>x(U_z(T)+\sqrt R)\}\le C e^{-d x},
                        \qquad x\ge0 .
\tag{18.3 · Franja}
$$

Vale también con época inicial cero y final variable.

Primero tomemos una lista determinista $A$ con soporte viable no vacío de diámetro a lo sumo $2R+6$. Propaguémosla hacia atrás sin restricción. Para [(Martingala)](#eq-04-04) se cumple

<a id="eq-18-04"></a>

$$
                 \sup_{0\le s\le T}\mathbb E|M_s|
                            \le C(U_z(T)+\sqrt R).
\tag{18.4 · Lista-local}
$$

A relojes fijos, $V_z(A_s)$ es la media de $\max_i(A_i+h_i(s))$ desde una entrada de equilibrio independiente anclada en cero. Para $m=\lfloor c_zs\rfloor$, la media de $\max_i(A_i+h_{i-m}(0))$ es $V_z(A)+zm$ por traslación de los gradientes. Al restar y promediar también los relojes,

<a id="eq-18-05"></a>

$$
 \mathbb E|M_s|
 \le\mathbb E\max_{i:A_i>-\infty}
                  |h_i(s)-h_{i-m}(0)+zm-j_zs|.
\tag{18.5}
$$

Usamos un $i$ determinista en el soporte como referencia. Al variar la fila hay dos oscilaciones espaciales de alturas corregidas por la recta, una en cada época. Su primera norma es $O(\sqrt R)$ por [(Difusivo)](#eq-16-01). Así se obtiene [(Lista-local)](#eq-18-04), sin consultar la ley del tránsito en el índice ganador.

<a id="sec-18-45"></a>

#### 18.2. Reinicios después de una subida

Ampliemos la franja a radio $R+2$ y tomemos en la sección final la lista de valores $zi$ y $-\infty$ fuera. Leyendo hacia atrás, en cada actualización inversa conservamos sólo los índices en la sección actual. Al salir un índice lo eliminamos y al entrar lo inicializamos en $-\infty$. Las secciones se toman por derecha en la lectura inversa. Sus discontinuidades son deterministas y no coinciden con marcas casi seguramente. La ampliación garantiza que en las listas resultantes $\widehat A_s$ siguen representados los caminos de la franja original. Por [(Caminos)](#eq-01-02) y Jensen

<a id="eq-18-06"></a>

$$
   Y_s=V_z(\widehat A_s)-j_zs\ \ge\
                   \max_i(\widehat A_s(i)-zi)-j_zs .
\tag{18.6}
$$

El segundo miembro domina sus premios corregidos cuando la duración es $s$. Si se pierde todo el soporte, se termina la lectura con valor $-\infty$.

Tenemos $Y_0\le C\sqrt R$ por [(Difusivo)](#eq-16-01) tomando como referencia la altura corregida en cualquier fila fija de la sección, de media cero. Sólo una marca puede causar un incremento hacia arriba, de tamaño a lo sumo $j_z$ por [(Masa)](#eq-04-03) y comparación con el paso sin recorte. En una parada $\sigma$ con soporte viable, las subidas posteriores respecto de $Y_\sigma$ están dominadas por la martingala sin recortar iniciada en $\widehat A_\sigma$ y propagada hacia el pasado. En efecto el recorte sólo reduce las entradas y la propagación es monótona. Por la propiedad fuerte de Markov de los relojes y [(Lista-local)](#eq-18-04), Doob sobre la parte positiva da probabilidad condicional $\le1/2$ de alcanzar una subida de $2C(U_z(T)+\sqrt R)$ en el tiempo restante. Reiniciamos en cada primera subida de ese tamaño. La posibilidad de completar $k$ subidas tiene probabilidad a lo sumo $2^{-k}$ y cada exceso sobre el umbral cuesta a lo sumo $j_z$. Esto prueba [(Franja)](#eq-18-03) a época final fija.

A época inicial fija invertimos tiempos y reflejamos filas. La lista de cobros invertida se realiza con un cambio de a lo sumo una fila en el extremo, como en [(Oscilación)](#eq-04-12). Entre dos marcas cobradas la fila en la representación invertida corresponde a la siguiente marca en el orden original, y la fila original a la anterior. La diferencia, tras el cambio de signo, es a lo sumo una. Esto vale también en las puntas y en la vertical sin cobros. La amplitud adicional de la franja se toma de dos filas, incluyendo límites laterales. Las permanencias adicionales no perjudican y la pérdida en precio es a lo sumo $|z|$. Si una marca queda sobre el borde inicial abierto se aproxima desde antes. Las franjas reflejadas tienen velocidad $c'$ y los relojes conservan su ley. Resulta [(Franja)](#eq-18-03) en la otra orientación. Los supremos admiten ambos lados de las marcas por aproximación, usando el margen de la franja ampliada.

<!-- prueba/19_replicas.md -->

<a id="cap-19"></a>

### 19. Franjas disjuntas y escala local

Fijemos una pendiente $r$, con $c=v'(r)$, $j=v(r)$, y un paso $0<h\le1$, con $r,r\pm h$ en un compacto interior. Para el horizonte $T$ ponemos

<a id="eq-19-01"></a>

$$
 \begin{aligned}
 w_h(r)&=v'(r+h)-v'(r-h),\\
 b&=h^{-1}+hT w_h(r),\\
 U&=\max\{b,U_{r-h}(T),U_r(T),U_{r+h}(T)\},\qquad R=U/h.
 \end{aligned}
\tag{19.1 · Radio}
$$

En esta primera estimación $R$ es provisional. Cumple $R\ge T w_h(r)$ y $\sqrt R\le U$. No se usa una comparación entre $w_h$ y $h$.

<a id="sec-19-14"></a>

#### 19.1. Salir y volver de la franja

En $[-t,0]$, $0<t\le T$, con destino fijo $y$ escribimos

<a id="eq-19-02"></a>

$$
 \begin{aligned}
 m&=\lfloor ct\rfloor,\qquad
 S(x)=h_x(-t)-h_{y-m}(-t)+r(x-y+m),\\
 X&=h_y(0)-h_{y-m}(-t)+rm-jt
                 =\max_\pi\{Z_r(\pi)+S(i(-t))\},\\
 D(\pi)&=\sup_{0\le u\le t}|i(-u)-y+cu|.
 \end{aligned}
\tag{19.2}
$$

Las trayectorias en el máximo van de la época $-t$ a $(y,0)$. Los gradientes son ordinarios de media $r$, de modo que $X$ tiene la ley de $X_r(t)$. Para algún $C_0$ fijo, $a\ge1$ y todo $q>0$,

<a id="eq-19-03"></a>

$$
 \begin{aligned}
 \mathbb P\{\exists\pi:\ D(\pi)\ge C_0aR,\
     Z_r(\pi)+S(i(-t))\ge-aU\}&\le C_q a^{-q},\\
 \mathbb P\{X>aU\}&\le C_q a^{-q}.
 \end{aligned}
\tag{19.3 · Salida-franja}
$$

Si se omite $S$ también en el máximo, ambos costes son $\le C e^{-d\sqrt a}$.

En efecto, consideremos trayectorias con $sR\le D(\pi)\le 2sR$, $s\ge C_0a$. Cortamos en un instante de máximo desvío, permitiendo los límites de ambos lados de las marcas. El desplazamiento del sufijo difiere de su duración multiplicada por $c$ en al menos $sR$. Usando en éste el precio $z=r+h$ o $r-h$ según el signo, por convexidad

<a id="eq-19-04"></a>

$$
  0\le v(z)-j-(z-r)c\le h w_h(r),\qquad
           Z_r(\pi)\le P_1+P_2-sU+hT w_h(r).
\tag{19.4}
$$

Aquí $P_1$ es el máximo positivo a precio $r$ para tramos de época inicial fija y $P_2$ el mayor de los dos análogos a precios desplazados con época final fija, siempre en la franja de radio $2sR$ hacia $y$ de velocidad $c$. Por [(Franja)](#eq-18-03) tienen cola exponencial en unidades $U+\sqrt{2sR}\le C\sqrt s\,U$. La oscilación $|S|$ en el radio de la sección inicial tiene norma $p$ acotada por $C_p\sqrt{sR}$ por [(Difusivo)](#eq-16-01). Para $C_0\ge8$, si se alcanza $-aU$ alguno de estos tres aportes llega a $sU/8$. Tomamos $s=C_0a\,2^k$ y sumamos las probabilidades exponenciales y las de Markov a orden alto. Para la segunda línea basta añadir la franja central de radio $C_0aR$ aplicando de nuevo [(Franja)](#eq-18-03) y [(Difusivo)](#eq-16-01).

<a id="sec-19-45"></a>

#### 19.2. Del primer momento a las dos colas

Sea $W_y(a)$ el máximo de $Z_r$ sin entrada, en toda la duración, hacia $(y,0)$ y con $D(\pi)\le C_0aR$. Puede valer $-\infty$. Depende sólo de la franja indicada. Tenemos

<a id="eq-19-05"></a>

$$
       \mathbb P\{W_y(a)<-aU/2\}\le C/a,\qquad
       \mathbb P\{X<-aU\}\le C_q a^{-q}.
\tag{19.5 · Déficit-franja}
$$

En efecto $\mathbb P(X<-aU/4)\le4/a$ por la definición de $U$. En el complemento, por [(Salida-franja)](#eq-19-03) salvo coste $C_q a^{-q}$, todo óptimo del equilibrio está en la franja. Por [(Difusivo)](#eq-16-01), salvo el mismo tipo de error se tiene $|S|\le aU/4$ en su sección inicial. Se deduce la primera cota.

Fijemos ahora un entero $k>q$. Tomemos $k$ destinos, incluido $y$, separados por pasos $\lceil 4 C_0 aR\rceil$. Los $k$ máximos restringidos son independientes e idénticamente distribuidos. Usemos, sin embargo, un mismo equilibrio y los mismos relojes comunes para todos los tránsitos $X$. La diferencia de cada uno con el primero es una diferencia de dos incrementos espaciales centrados en los cortes extremos. Tiene norma $p$ a lo sumo $C_{p,k}\sqrt{aR}$, al igual que las oscilaciones de las entradas en las franjas. Por Markov a orden alto todas esas cantidades son a lo sumo $aU/8$ salvo coste $C_q a^{-q}$. Si $X<-aU$, en las $k$ franjas se tendría entonces $W<-aU/2$, porque siempre se puede ensayar en el equilibrio el camino restringido. El coste adicional es a lo sumo $(C/a)^k$. Esto demuestra [(Déficit-franja)](#eq-19-05).

De las dos colas y de la misma comparación con el máximo restringido obtenemos para todo orden fijo $p\ge1$

<a id="eq-19-06"></a>

$$
 \sup_{t\le T}\|X_r(t)\|_p+
 \sup_{t\le T}\|W_t(r)-jt\|_p\le C_p U.
\tag{19.6 · Momento-franja}
$$

En efecto, para el déficit del máximo libre $W_t(r)-jt$ se repite el argumento de la primera cota de [(Déficit-franja)](#eq-19-05) con la segunda cota ya probada en vez de $4/a$. Queda también $\mathbb P\{W_y(a)<-aU/2\}\le C_q a^{-q}$, y el máximo libre domina al restringido. El caso $t=0$ es inmediato.

<a id="sec-19-66"></a>

#### 19.3. Dos copias

Para cada $\epsilon>0$ se cumple

<a id="eq-19-07"></a>

$$
 U_r(T)\le C_\epsilon b+\epsilon\max(U_{r-h}(T),U_{r+h}(T)).
\tag{19.7 · Retroacción}
$$

Damos el cálculo en primera norma. En dos de las franjas disjuntas, sean $X_1,X_2$ los tránsitos de equilibrio y $V_1,V_2$ los máximos restringidos truncados al intervalo $[-aU,aU]$, asignando el extremo inferior al vacío. Por [(Déficit-franja)](#eq-19-05) y [(Salida-franja)](#eq-19-03) hay óptimos de equilibrio dentro de cada franja salvo coste $C_q a^{-q}$. Dentro de ese evento bueno cada máximo restringido difiere de su tránsito en a lo sumo la oscilación de entrada. Al truncar ambos se conserva esa cota. Al retirar el corte sólo en el tránsito, usando [(Momento-franja)](#eq-19-06), resulta para cualquier $q>0$

<a id="eq-19-08"></a>

$$
   \mathbb E|X_l-V_l|\le C\sqrt{aR}+C_q a^{-q}U,\qquad
   \mathbb E|X_1-X_2|\le C\sqrt{aR}.
\tag{19.8}
$$

En el fallo basta $2aU$ para las dos truncaciones y se eleva en uno el exponente de caída.

Por centrado, Jensen y la independencia de $V_1,V_2$,

<a id="eq-19-09"></a>

$$
 \begin{aligned}
 \mathbb E|X_1|&\le 2\mathbb E|X_1-V_1|+\mathbb E|V_1-\mathbb E V_1|\\
 &\le 2\mathbb E|X_1-V_1|+\mathbb E|V_1-V_2|\\
 &\le C\sqrt{aU/h}+C_q a^{-q}U.
 \end{aligned}
\tag{19.9}
$$

La constante es uniforme en $t\le T$. Para $\epsilon_0>0$ pequeño fijamos $a$ grande y luego acotamos la raíz por $\epsilon_0 U/2+C_{\epsilon_0}/h$. Se sigue $U_r(T)\le C_{\epsilon_0}/h+\epsilon_0 U$. Al separar el máximo de [(Radio)](#eq-19-01) y absorber el propio término se obtiene [(Retroacción)](#eq-19-07).

<a id="sec-19-91"></a>

#### 19.4. Iterar dentro de un intervalo

Para $B=1/h$ obtenemos en realidad

<a id="eq-19-10"></a>

$$
            \sup_{|z-r|\le h/2} U_z(T)\le C(B+hT w_h(r)).
\tag{19.10 · Local-exacto}
$$

En un punto interior $z$ de $[r-h,r+h]$ apliquemos [(Retroacción)](#eq-19-07) con paso $(h-|z-r|)/2$ y $\epsilon=1/4$. Seguimos en cada iteración una de las dos ramas de costo máximo. Si se parte de $|z-r|\le h/2$, en el paso de índice $k\ge0$ la distancia al borde es al menos $2^{-k-1}h$ y la variación de velocidad utilizada es a lo sumo $w_h(r)$. La suma de los términos es a lo sumo $C\sum_{k\ge0}4^{-k}(2^k B+hT w_h(r))$. El resto va a cero a $h,T$ fijos por la cota inicial de [(Tránsito)](#eq-18-01).

De ahora en adelante usamos $R=B^2$. En toda la ventana $0\le t\le T\le B^2/w_h(r)$ y con $|z-r|\le h/4$,

<a id="eq-19-11"></a>

$$
 \begin{aligned}
  \|X_z(t)\|_p+\|W_t(z)-t v(z)\|_p&\le C_p B,\\
  \mathbb P\{\text{algún óptimo de equilibrio tiene }
                            D_z(\pi)>aR\}&\le C_p a^{-p},\qquad a\ge1 .
 \end{aligned}
\tag{19.11 · Escala-propia}
$$

En la segunda línea el destino es fijo y $D_z$ usa la característica de $z$ en toda la duración $t$. Basta aplicar [(Radio)](#eq-19-01) con centro $z$ y paso $h/4$. Por [(Local-exacto)](#eq-19-10) las unidades resultantes son a lo sumo $C B$ para la altura y $C R$ para el radio. Usamos [(Momento-franja)](#eq-19-06) y [(Salida-franja)](#eq-19-03) con la cota de déficit del tránsito. Los factores constantes se absorben aumentando $C_p$ para $a$ acotado.

En particular, **si** $v'$ es localmente Lipschitz, tomando $B=C_1(1+t)^{1/3}$ con $C_1$ grande tenemos $t\, w_{1/B}(r)\le B^2$. Por tanto se cumplen las dos cotas de [(Momentos-E)](#eq-61-02) mediante [(Difusivo)](#eq-16-01) y [(Escala-propia)](#eq-19-11). La segunda usa traslación para centrar el tránsito en la fila inicial deseada. Esta deducción condicional no usa la presión ni conoce la ley límite del perfil.

<!-- prueba/20_inmovilidad.md -->

<a id="cap-20"></a>

### 20. Pérdida de movilidad en una losa corta

Consideremos cualquier sucesión de pendientes $r$ en el compacto, pasos $h\downarrow0$ y duraciones $T>0$ tales que, con $B=1/h$, $R=B^2$, $c=v'(r)$, $j=v(r)$,

<a id="eq-20-01"></a>

$$
                     T w_h(r)/R\longrightarrow0 .
\tag{20.1 · Corto}
$$

Se permite que $T$ cambie arbitrariamente. En particular para cada entero $N$ fijo, desde cierto índice dependiente de $N$ se puede usar [(Escala-propia)](#eq-19-11) hasta $NT$, con las mismas constantes para todos los $N$. Pondremos $m=\lfloor cT\rfloor$. Todos los enunciados asintóticos de este capítulo se refieren a estas sucesiones.

<a id="sec-20-10"></a>

#### 20.1. Una conexión de costo pequeño hacia una celda

Para cualesquiera $\delta,\epsilon>0$ fijos se tiene

<a id="eq-20-02"></a>

$$
 \mathbb P\{\exists\pi\text{ desde tiempo cero a }(y,T),\
                |y-m|\le\delta R,\ Z_r(\pi)\ge-\epsilon B\}
                      \longrightarrow1 .
\tag{20.2 · Celda-corta}
$$

Las filas iniciales son libres y se permite trasladar la celda por cualquier entero.

Si la ausencia costara probabilidad al menos $p>0$ por una subsucesión, tomemos $N$ losas consecutivas. Por [(Escala-propia)](#eq-19-11) hay con probabilidad $\ge9/10$ un camino de toda la duración, de precio corregido $\ge-D B$, confinado en $|i(u)-cu|\le D R$, para $D$ suficientemente grande independiente de $N$. En efecto, hacia $\lfloor cNT\rfloor$ usamos un óptimo del equilibrio. La desviación lateral y la parte negativa del tránsito se controlan con esas unidades. Para retirar la entrada usamos [(Difusivo)](#eq-16-01) en el radio ya fijado y aumentamos $D$ al final. Por [(Franja)](#eq-18-03) a ambas orientaciones y [(Local-exacto)](#eq-19-10), con probabilidad $\ge9/10$ todos los prefijos y sufijos dentro de esa franja, anclados respectivamente en las épocas cero o $NT$, tienen premio corregido $\le D' B$ para $D'$ fijo independiente de $N$.

Cubramos la sección final de cada losa con $k=k(D,\delta)$ traslaciones enteras de la celda. La ausencia en todas esas celdas de caminos de la duración de esa losa con precio corregido $\ge-\epsilon B$ tiene probabilidad al menos $p^k$ por asociación. En efecto las ausencias son decrecientes en los relojes, como en [(Cerca)](#eq-15-12), primero limitando las filas y después abriéndolas. Los eventos correspondientes a losas distintas son independientes. Fijemos $M$ con $M\epsilon>D+2D'$. Escogemos $N$ fijo tan grande que haya un bloque de $M$ ausencias consecutivas con probabilidad $>1/2$, usando grupos disjuntos. En ese bloque el camino largo ya elegido paga menos de $-M\epsilon B$ y los dos tramos restantes suman a lo sumo $2D'B$, lo que contradice la cota inferior en un evento de probabilidad positiva.

<a id="sec-20-26"></a>

#### 20.2. Traslaciones repetidas

Por diagonalización podemos tomar en [(Celda-corta)](#eq-20-02) $\delta=\epsilon=\delta_i\downarrow0$, con $i$ el índice de la sucesión. En el éxito elegimos una trayectoria admisible en los relojes de la losa con una regla medible que se traslade con la celda. Sirve por ejemplo ordenar los orígenes por distancia a cero para la celda de centro $m$, luego por índice, y desempatar por las palabras de las trayectorias hacia los posibles destinos, mediante [(Palabras)](#eq-01-01). Para una traslación se traslada también el punto de referencia. En el fallo asignamos los extremos $0,m$ antes de la traslación, sin exigir camino. Sea $D_i$ el origen así elegido antes de trasladar. Probaremos

<a id="eq-20-03"></a>

$$
                            D_i/R\longrightarrow0
                    \quad\text{en probabilidad}.
\tag{20.3 · No-traslación}
$$

Usamos $k$ losas consecutivas con $k$ arbitrario fijo. El centro requerido al final es $x_k=km$. Buscamos en la última losa el camino hacia la celda trasladada a ese centro, usamos su origen como centro del corte anterior y repetimos. Denotando por $x_l$ estos centros en orden temporal,

<a id="eq-20-04"></a>

$$
                  x_{l-1}=x_l-m+D_{i,l},\qquad
                  x_0=\sum_{l=1}^k D_{i,l}.
\tag{20.4}
$$

Las variables $D_{i,l}$ son independientes con la ley de $D_i$. En efecto $x_l$ depende sólo de los relojes posteriores a $lT$ y la ley de la búsqueda condicional en ellos es la de la celda original tras corregir la traslación. También son independientes del perfil inicial ordinario.

Escribamos $S(x)=h_x(0)-h_0(0)+rx$ y $X^{(k)}=h_{km}(kT)-h_0(0)+rkm-jkT$. En el éxito de todas las búsquedas,

<a id="eq-20-05"></a>

$$
            X^{(k)}\ge S(x_0)-k\delta_i B-\sum_{l=1}^k O_l ,
\tag{20.5}
$$

donde $O_l$ es la máxima oscilación de la altura corregida por $r$ en radio $\delta_i R+1$ alrededor de $x_l$ al tiempo $lT$. En efecto, al final de cada losa se pasa de la llegada efectiva al centro usando el perfil de ese corte. No se ha supuesto una concatenación de caminos con un salto gratuito. Por la independencia de $x_l$ respecto de ese perfil y [(Difusivo)](#eq-16-01) se tiene $\mathbb E O_l\le C(\sqrt{\delta_i}B+1)$. A su vez $\|X^{(k)}\|_2\le C(B+\sqrt k)$ desde cierto índice, por [(Escala-propia)](#eq-19-11) y [(Difusivo)](#eq-16-01) para la corrección de redondeo de a lo sumo $k$ filas.

Por traslación y [(Piso)](#eq-13-07), en ambas orientaciones $\mathbb E S(x)^+\ge d\sqrt{|x|}-C$, usando el centrado. Condicionalmente en los relojes de las losas se puede aplicar esta cota en $x_0$ incluso con la indicadora del éxito. Tomando partes positivas en la desigualdad anterior se deduce

<a id="eq-20-06"></a>

$$
 \limsup_i\mathbb E\left[\sqrt{|x_0|/R}\,
             \mathbf1_{\{\text{éxito de las }k\}}\right]\le C
                         \qquad(k\ge1),
\tag{20.6}
$$

con $C$ independiente de $k$. La probabilidad de fallo tiende a cero para $k$ fijo. No se requiere integrabilidad uniforme de $S(x_0)$ en el fallo.

Para $k=1$ se obtiene ajuste de $D_i/R$. En cualquier límite $D$ se deduce por truncación acotada y convergencia de las leyes producto que $\mathbb E\sqrt{|D_1+\cdots+D_k|}\le C$ para copias independientes de $D$. Las leyes de estas sumas son ajustadas. Por ello sus funciones características $\phi(u)^k$ son equicontinuas en cero, acotando allí primero las sumas por una constante con error uniforme pequeño. Luego $|\phi(u)|=1$ en un entorno de cero, pues en un punto con módulo menor las potencias tienden a cero. De aquí $D$ es constante. Basta usar dos frecuencias de cociente irracional en ese entorno, para las que las exponenciales de módulo uno deben ser constantes. El ajuste de las sumas exige que sea cero. Esto demuestra [(No-traslación)](#eq-20-03).

<a id="sec-20-60"></a>

#### 20.3. Exceso pequeño a todas las duraciones

Para cualquier sucesión $|z-r|\le h/4$,

<a id="eq-20-07"></a>

$$
                       \|X_z(T)\|_1=o(B).
\tag{20.7 · Inmovilidad}
$$

En el éxito, de probabilidad tendiente a uno, el camino de [(No-traslación)](#eq-20-03) cumple $\Delta i=cT+o_{\mathbb P}(R)$ y

<a id="eq-20-08"></a>

$$
    Z_z=Z_r+(z-r)(\Delta i-cT)
             -T(v(z)-j-(z-r)c)\ge-o_{\mathbb P}(B)
\tag{20.8}
$$

porque $T h w_h=o(B)$. Sus puntas distan $o_{\mathbb P}(R)$ de cero y de $\lfloor v'(z)T\rfloor$, respectivamente. Ensayarlo con el equilibrio ordinario a precio $z$ cuesta en cada extremo $o_{\mathbb P}(B)$ por [(Difusivo)](#eq-16-01), primero sobre el máximo en un radio determinista $\eta R+2$ y después enviando $\eta$ a cero. La parte negativa de $X_z(T)/B$ tiende a cero en probabilidad, luego en primera norma por [(Escala-propia)](#eq-19-11) en segunda. Su media determina la del módulo por centrado.

Para toda celda determinista de radio $o(R)$ y cualquier centro entero, a precio $z$ la parte positiva del supremo de $Z_z$ para sufijos hacia dicha celda al tiempo $T$ es $o_{\mathbb P}(B)$. Se permiten todas las épocas iniciales entre cero y $T$ y todos los orígenes sin restricción espacial. En efecto iniciemos la lectura inversa con lista $A$ de precios $zi$ en esa celda sin efectuar recortes posteriores. Por [(Difusivo)](#eq-16-01) se tiene $V_z(A)=o(B)$, usando la altura corregida en el centro, de media cero. La prueba de [(Lista-local)](#eq-18-04) al plazo final $T$ da $\mathbb E|M_T|\le\mathbb E|X_z(T)|+o(B)$. Aplicamos Jensen y la desigualdad maximal de Doob a la parte positiva. Para prefijos desde la celda a tiempo cero se usa la inversión de listas con una fila adicional y error a lo sumo $|z|$. En ambos casos valen también los límites laterales en los cortes. Se usó la norma en $T$ para controlar el supremo, sin requerir por adelantado una tasa uniforme para [(Inmovilidad)](#eq-20-07).

El camino de costo pequeño ya obtenido tiene, con probabilidad tendiente a uno, sus dos puntas en celdas deterministas de radios $o(R)$ en torno a cero y $m$. En cualquier corte los dos precios corregidos a $r$ de prefijo y sufijo son por lo tanto $\le o_{\mathbb P}(B)$ simultáneamente. Como su suma es $\ge-\delta_i B$, los respectivos módulos son $o_{\mathbb P}(B)$. Para los prefijos se aplican además los dos mayorantes a precios $r\pm h/4$. Al restar se obtiene, para cada duración $u$,

<a id="eq-20-09"></a>

$$
          (h/4)|i(u)-i(0)-cu|\le o_{\mathbb P}(B)+hT w_h(r)
\tag{20.9}
$$

con un error común para todos los cortes.

En consecuencia existe una sucesión determinista $\eta_i\downarrow0$, con $\eta_iR\ge2$, tal que con probabilidad tendiente a uno existe un camino de duración $T$ que cumple en todos los cortes

<a id="eq-20-10"></a>

$$
 \begin{aligned}
         |i(u)-cu|&\le\eta_iR,\\
         |Z_r(\text{prefijo})|&\le B,\qquad
         |Z_r(\text{sufijo})|\le B .
 \end{aligned}
\tag{20.10 · Barrera-corta}
$$

Se obtiene eligiendo una envolvente determinista que baja a cero para las desviaciones normalizadas. La existencia de esa trayectoria es medible en los relojes de su franja, aun cuando la construcción que justificó su probabilidad se sirvió de relojes exteriores.

<a id="sec-20-95"></a>

#### 20.4. Precio prohibitivo de una conexión lateral

Consideremos celdas inicial y final deterministas de radio $o(R)$ con centros $a,b$ tales que $|b-a-cT|/R\to d>0$ finito. Para cada $L>0$ fijo,

<a id="eq-20-11"></a>

$$
 \mathbb P\{\exists\,\pi\text{ entre esas celdas con } Z_r(\pi)\ge-LB\}
                       \longrightarrow0 .
\tag{20.11 · Cruce-costoso}
$$

Por traslación y redondeo podemos tomar $b=m$, $a$ entero, $|a|/R\to d$. En ese evento se tiene

<a id="eq-20-12"></a>

$$
                    X_r(T)\ge S(a)-LB-o_{\mathbb P}(B)
\tag{20.12}
$$

usando [(Difusivo)](#eq-16-01) para las oscilaciones en ambas celdas. El evento depende sólo de los relojes de la losa, independientemente de $S(a)$.

En ambas orientaciones $\mathbb P(S(a)>(L+1)B)$ tiene límite inferior positivo. En efecto $S(a)$ tiene la ley, salvo signo, de la suma centrada de $|a|$ gradientes. Para el test convexo Lipschitz $x\mapsto(x-L-1)^+$ sobre $S(a)/B$ aplicamos [(Viaje)](#eq-13-06) y [(Poisson-cx)](#eq-03-18) con el signo adecuado y tiempo $|a|/c$. A lo largo de cada subsucesión en la que $r$ converge, el error es $o(1)$ y el minorante tiende a la esperanza de ese test para una normal centrada de varianza $\lim d j/c>0$, por el límite normal de Poisson e integrabilidad uniforme. La segunda norma del test está acotada por [(Difusivo)](#eq-16-01). Por Cauchy–Schwarz y compacidad se obtiene la afirmación. Una probabilidad de conexión separada de cero daría por independencia una probabilidad separada de cero de que $X_r(T)>B/2$, contra [(Inmovilidad)](#eq-20-07).

<!-- prueba/21_duplicacion.md -->

<a id="cap-21"></a>

### 21. Duplicación de la variación de velocidad

Sobre cada compacto interior existen $C,h_0>0$ tales que

<a id="eq-21-01"></a>

$$
                    w_{2h}(r)\le C w_h(r),\qquad 0<h<h_0 .
\tag{21.1 · Duplicación}
$$

Probaremos que, en el régimen de [(Corto)](#eq-20-01), una trayectoria procedente de lejos debe pagar repetidamente el precio de [(Cruce-costoso)](#eq-20-11). Los errores se estimarán en todas las distancias a la vez.

<a id="sec-21-10"></a>

#### 21.1. Llegada a una celda

En esa sucesión seguimos con $B=1/h$, $R=B^2$, $m=\lfloor cT\rfloor$. Usamos la anchura $\eta_iR$ de [(Barrera-corta)](#eq-20-10) y $a_n=n\lceil R\rceil$, $n\in\mathbb Z$. En tiempos cero y $T$ las celdas de índice $n$ tienen radio $2\eta_i R$ y centros $a_n$ y $a_n+m$ respectivamente. Contienen las puntas de cualquier barrera del capítulo anterior trasladada en $a_n$, incluido el error de redondeo.

Denotemos por $Y_n$ la parte positiva del supremo de $Z_r/B$ sobre caminos de duración $T$ hacia la celda de salida $n$, con origen libre. Uniformemente en $n$ y para todo $A\ge1$, desde cierto índice de la sucesión,

<a id="eq-21-02"></a>

$$
 \begin{aligned}
   \mathbb P\{Y_n>A\}&\le C e^{-d\sqrt A},\\
   \mathbb P\{\exists\pi\text{ hacia la salida }n:\ Z_r(\pi)\ge-LB,\
         \sup_{u\le T}|i(u)-a_n-cu|>A R\}
                  &\le C_L e^{-d_L\sqrt A}.
 \end{aligned}
\tag{21.2 · Llegada}
$$

La segunda línea exige duración completa y $L>0$ fijo. Para desvío entre $sR$ y $2sR$, cortamos en el máximo. El sufijo difiere del desplazamiento característico en al menos $(s-2)R$. En la cota por los máximos de [(Franja)](#eq-18-03) usamos precio $r$ en el prefijo y $r\pm h/4$ en el sufijo según el sentido. El descuento es al menos $(s-2)B/4-h T w_h(r)$. Los tres máximos posibles tienen cola exponencial en unidades $C\sqrt s\,B$ por [(Local-exacto)](#eq-19-10). Para $s$ grande según $L$ obtenemos el coste $Ce^{-d\sqrt s}$, sumable en $s=2^k A$. Para la primera línea tomamos también la franja central de radio $A R$, donde basta [(Franja)](#eq-18-03) con precio $r$. No hay suma sobre las filas de llegada.

<a id="sec-21-27"></a>

#### 21.2. Pares de celdas

Fijemos $L>1$. Para $\sigma=\pm1$ y $l\ge0$ usemos $n=\sigma(2l+1)$ y $n'=\sigma(2l+2)$. Sea $G_l^\sigma$ el indicador de que existen barreras en ambas franjas trasladadas por $a_n,a_{n'}$ y **no** hay camino de la entrada $n'$ a la salida $n$ con $Z_r\ge-L B$. Por [(Barrera-corta)](#eq-20-10), [(Cruce-costoso)](#eq-20-11) y traslación, $\mathbb E G_l^\sigma\to1$ uniformemente en los pares. Sea

<a id="eq-21-03"></a>

$$
                    V_l^\sigma=Y_n+Y_{n'}+4-LG_l^\sigma.
\tag{21.3}
$$

Para todo $p\ge2$ y $k\ge1$,

<a id="eq-21-04"></a>

$$
     \left\|\sum_{l=0}^{k-1}(V_l^\sigma-\mathbb E V_l^\sigma)\right\|_p
                                \le C_{L,p}\sqrt k .
\tag{21.4 · Sumar-celdas}
$$

En efecto, al calcular $V_l^\sigma(A)$ se exige que todos los caminos permanezcan en la unión de las dos franjas de radio $AR$ centradas en $a_n+cu,a_{n'}+cu$, con $A\ge4$. Las barreras no cambian. Por [(Llegada)](#eq-21-02) la probabilidad de alterar los máximos positivos o la existencia de la conexión es $\le C_L e^{-d_L\sqrt A}$, pues para perder un testigo de conexión se necesita una salida de la franja de su destino. Las normas de orden $2p$ de ambas versiones están acotadas uniformemente en $l,A$. Luego

<a id="eq-21-05"></a>

$$
               \|V_l^\sigma-V_l^\sigma(A)\|_p
                         \le C_{L,p} e^{-d_{L,p}\sqrt A}.
\tag{21.5}
$$

Para $A$ fijo hay independencia dentro de cada clase módulo $\lceil4A+8\rceil$ por disjunción de regiones de relojes. Para acotar una suma de $k$ variables centradas independientes de normas $2q$ a lo sumo $b$, expandimos el momento de orden $2q$ entero par. Sólo aportan productos en los que cada índice aparece al menos dos veces. Hay $O_q(k^q)$ de esos productos y cada uno cuesta a lo sumo $b^{2q}$ por Hölder. Obtenemos la cota $C_q\sqrt k\, b$ en norma $2q$.

Tomamos $2q\ge p$ y descomponemos cada variable centrada en la versión de $A=4$ más las diferencias centradas de $2A$ y $A$ para $A=4,8,\ldots$. En cada diferencia usamos las clases de $2A$ y sumamos por la triangular. El coste de todas las clases de esa escala es $\le C_{L,q}A\sqrt k\,e^{-d_{L,q}\sqrt A}$. Se suma y se pasa al límite en norma $p$, lo que da [(Sumar-celdas)](#eq-21-04).

<a id="sec-21-49"></a>

#### 21.3. Cruzar por orden

Para cualquier trayectoria desde $x$ hasta $m$ en tiempo $T$, $\sigma=\operatorname{sgn}(x)$ y

<a id="eq-21-06"></a>

$$
             k=\max\left(0,\left\lfloor
                       \frac{|x|/\lceil R\rceil-1}{2}\right\rfloor\right),
\tag{21.6}
$$

se tiene simultáneamente

<a id="eq-21-07"></a>

$$
                 Z_r/B\le Y_0+\sum_{l<k} V_l^\sigma .
\tag{21.7 · Atravesar}
$$

Para $x=0$ se usa la suma vacía. Conservemos de $0\le l<k$ solamente los pares con $G_l^\sigma=1$ y tomemos sendas barreras para sus dos índices. Sus franjas son estrictamente ordenadas desde cierto índice de la sucesión. La trayectoria empieza más lejos que todas ellas del lado $\sigma$, porque $|x|\ge(2k+1)\lceil R\rceil$ si $k\ge1$, y termina al otro lado. Encontramos sucesivamente las barreras desde la más lejana a la más cercana. Al encontrarnos con una aún estamos al lado exterior de todas las siguientes. Se usa el orden de filas, los saltos unitarios y que no hay marcas simultáneas en filas distintas. Cuando el encuentro es por un salto se toma la coincidencia después de la marca, que se cobra sólo en el primer tramo. La trayectoria que llega o permanece cobra en los dos casos la marca de la fila posterior.

Cada tramo entre dos encuentros se completa con el prefijo de la primera barrera y el sufijo de la segunda. Cada complemento tiene precio corregido $\ge-B$. Dentro de un par se obtiene una conexión de la entrada lejana a la salida cercana, por lo que el tramo tiene precio corregido en unidades de $B$ a lo sumo $2-L$. Entre pares se paga $2+Y_j$ donde $j$ es el índice de la barrera de llegada. Al principio sólo se agrega un sufijo, pagando $1+Y_j$, y al final sólo un prefijo, pagando $1+Y_0$. Si hay $b$ pares conservados, el coste constante es $2b+2(b-1)+2=4b$ para $b\ge1$, con cada $Y$ pagado a lo sumo una vez, además del descuento $-Lb$. Sin pares conservados basta $Y_0$. Añadir los términos no negativos de los demás pares prueba [(Atravesar)](#eq-21-07). No se ha condicionado una estimación a los tiempos de los encuentros.

<a id="sec-21-66"></a>

#### 21.4. Probar en otra pendiente

Por [(Llegada)](#eq-21-02) y la convergencia de las probabilidades de éxito fijamos $L$ tal que desde cierto índice $\mathbb E V_l^\sigma\le -40$ para ambos signos y todo $l$. Escribimos $D_k^\sigma$ para las sumas centradas de [(Sumar-celdas)](#eq-21-04). Entonces

<a id="eq-21-08"></a>

$$
      F=Y_0+\sum_{\sigma=\pm1}\sum_{k\ge1}(D_k^\sigma-10k)^+
                 \quad\text{satisface}\quad\mathbb E F\le C,
\tag{21.8}
$$

pues cada parte positiva cuesta $O_p(k^{1-p/2})$ a orden $p>4$. Por [(Atravesar)](#eq-21-07) se tiene $Z_r/B\le F-30k$. Como $|x|/R\le 4k+6$, para todos los orígenes y trayectorias hacia $m$,

<a id="eq-21-09"></a>

$$
                         Z_r/B\le F+36-6|x|/R.
\tag{21.9 · Precio-lejano}
$$

Sea $z=r\pm 3h$. En la entrada ordinaria de precio $z$, independiente de los relojes posteriores, escribimos $S_z(x)=h_x(0)-h_0(0)+zx$. Por [(Difusivo)](#eq-16-01),

<a id="eq-21-10"></a>

$$
               \mathbb E\sup_{x\in\mathbb Z}
                       (S_z(x)/B-|x|/R)\le C .
\tag{21.10}
$$

Basta el máximo en radio $R$ y las coronas de radios $2^lR$ a $2^{l+1}R$. En éstas, Markov integrado con una norma $p>2$ del máximo da coste positivo $O_p(2^{l(1-p/2)})$. Por [(Caminos)](#eq-01-02), la media exacta de la altura en el equilibrio y [(Precio-lejano)](#eq-21-09),

<a id="eq-21-11"></a>

$$
 \begin{aligned}
 T(v(z)-j)-(z-r)m
   &=\mathbb E\max_{x,\pi:x\to m}
                  \{S_z(x)+Z_r(\pi)-(z-r)x\}\\
   &\le C B .
 \end{aligned}
\tag{21.11}
$$

En efecto la perturbación se paga con $3|x|/R$ en unidades de $B$. Sumando las dos desigualdades se cancela $m$, sin necesidad de sustituirlo por $cT$. De este modo

<a id="eq-21-12"></a>

$$
                 hT w_{2h}(r)\le T\int_0^{3h}w_u(r)\,du\le 2CB .
\tag{21.12}
$$

Si [(Duplicación)](#eq-21-01) fallara, podríamos tomar una sucesión con $h\downarrow0$ y $w_{2h}(r)/w_h(r)\to\infty$. Ambas variaciones son positivas por [(Inversas)](#eq-06-25). Para $T=R/\sqrt{w_h(r)w_{2h}(r)}$ se cumple [(Corto)](#eq-20-01), mientras que $hT w_{2h}(r)/B\to\infty$. La contradicción prueba [(Duplicación)](#eq-21-01).

<!-- prueba/22_escalas.md -->

<a id="cap-22"></a>

### 22. Unidades de altura y distancia sin curvatura supuesta

<a id="sec-22-3"></a>

#### 22.1. Comparar radios y centros

Por [(Duplicación)](#eq-21-01), en cada compacto interior existen $0<\alpha<1<\beta$, $h_0>0$, tales que

<a id="eq-22-01"></a>

$$
   d(H/h)^\alpha\le\frac{w_H(r)}{w_h(r)}
                   \le C(H/h)^\beta,\qquad 0<h\le H\le h_0 .
\tag{22.1 · Radios}
$$

En efecto dos intervalos adyacentes de igual longitud tienen masas comparables para la medida de Stieltjes $dv'$. Para cubrir el primero con un intervalo centrado en el segundo basta multiplicar el radio por cuatro. Usamos dos veces [(Duplicación)](#eq-21-01) en una ampliación compacta y repetimos en sentido contrario. En particular $w_{2h}(r)\ge(1+d_0)w_h(r)$ con $d_0>0$ fijo, por las dos mitades centrales y sus vecinas exteriores. Se iteran las dos desigualdades y se redondea entre potencias de dos, reduciendo $\alpha$ y aumentando $\beta$ si hace falta. Tomando $H$ fijo se deduce en particular la continuidad de Hölder de $v'$.

De la misma comparación y de integrar sobre la mitad exterior en la segunda línea se obtiene

<a id="eq-22-02"></a>

$$
 \begin{aligned}
    |v'(r\pm h)-c|&\asymp w_h(r),\\
       v(r\pm h)-j\mp h c&\asymp h w_h(r).
 \end{aligned}
\tag{22.2 · Cambiar-precio}
$$

Usaremos $u\asymp v$ para cotas por múltiplos positivos en ambos sentidos. Si $|r'-r|\le D H$, entonces $w_H(r')\asymp_D w_H(r)$ por inclusión en los intervalos de radio $(D+1)H$ y [(Radios)](#eq-22-01), suponiendo $(D+2)H$ suficientemente pequeño. Así para $H=a h$ pequeño, $a\ge1$,

<a id="eq-22-03"></a>

$$
                  w_h(r\pm ah)\le C a^{-\alpha} w_{ah}(r).
\tag{22.3 · Vecino}
$$

El decrecimiento en $a$ usa el cambio de radio en el centro desplazado y después la comparación a radio grande.

<a id="sec-22-29"></a>

#### 22.2. Un reloj determinista

Para $B\ge1/h_0$ definimos

<a id="eq-22-04"></a>

$$
       t_r(B)=\frac{B^2}{w_{1/B}(r)},\qquad
       B_t=B_t(r)=t_r^{-1}(t),\qquad R_t=R_t(r)=B_t^2 .
\tag{22.4}
$$

La función $t_r$ es continua y estrictamente creciente hasta infinito. Por debajo del extremo de la imagen tomamos $B_t=1/h_0$. Así $t\,w_{1/B_t}(r)\le B_t^2$ en todos los casos, con igualdad para $t$ suficientemente grande uniformemente por compacidad y [(Inversas)](#eq-06-25). Para $1\le s\le t$,

<a id="eq-22-05"></a>

$$
 \begin{gathered}
             d(t/s)^\theta\le B_t/B_s\le C(t/s)^\Theta,\\
       \theta=\frac{1}{2+\beta},\qquad
       \Theta=\frac{1}{2+\alpha},\qquad 0<\theta<1/3<\Theta<1/2 .
 \end{gathered}
\tag{22.5 · Reloj}
$$

En efecto donde valen las igualdades, $t/s$ es el producto de $(B_t/B_s)^2$ por $w_{1/B_s}/w_{1/B_t}$ y se aplica [(Radios)](#eq-22-01). Los tiempos restantes hasta el comienzo de las igualdades se absorben en constantes. En particular $R_t=o(t)$ uniformemente. A $|z-r|\le D/B_t$ con $D$ fijo y $t$ suficientemente grande, $t_z(B_t)\asymp_D t$ por comparación de centros, luego $B_t(z)\asymp_D B_t(r)$ por [(Reloj)](#eq-22-05).

Fijemos un tiempo $T$ y abreviemos $B=B_T$, $R=R_T$. Para todo $t\le T$ y en la ley ordinaria del precio de referencia,

<a id="eq-22-06"></a>

$$
     \|X_r(t)\|_p+\|W_t(r)-tj\|_p\le C_p B_t\le C_p B,\qquad p\ge1 .
\tag{22.6 · Tránsito-propio}
$$

Es [(Escala-propia)](#eq-19-11) al propio plazo. Hacia una fila fija, para $l\ge1$, todos los óptimos del equilibrio en la duración $t$ tienen desvío a lo sumo $C l R_t$ de la característica hacia esa fila y $Z_r\ge-C l B_t$, salvo coste $C_p l^{-p}$ para cualquier $p$ fijo. Para la cota de precio, a partir del tránsito se retira la oscilación inicial en radio $C l R_t+2$, de normas $\le C_q\sqrt l B_t$ por [(Difusivo)](#eq-16-01), tomando $q$ suficientemente grande según $p$.

<a id="sec-22-55"></a>

#### 22.3. Una celda fija

Llamamos posición transversal de una trayectoria a tiempo $u$ a $i(u)-cu$. Para caminos de duración completa $T$ con la posición transversal final en un intervalo de radio $D R$ centrado en $x$ y origen libre, salvo coste $C_D e^{-d_D\sqrt l}$, $l\ge1$, se cumplen simultáneamente

<a id="eq-22-07"></a>

$$
      Z_r\le l B,\qquad
      Z_r\ge-l B\ \Longrightarrow\
                 \sup_u |i(u)-cu-x|\le C_D l R .
\tag{22.7 · Celda}
$$

Vale lo mismo con el intervalo en la posición transversal inicial y destino libre. Para probarlo repetimos [(Llegada)](#eq-21-02) sin [(Corto)](#eq-20-01). Para un desvío entre $sR$ y $2sR$, en el tramo entre un corte de máximo desvío y el extremo restringido se descuenta al menos $(s-D)B/4-B$ usando [(Cambiar-precio)](#eq-22-02) o la desigualdad de convexidad con paso $1/(4B)$. El término $B$ basta porque $T w_{1/B}\le B^2$. Para $s\ge C_D l$ los dos máximos de tramos en la franja de radio $2sR$ tienen que compensar una pérdida de orden $sB$. Por [(Franja)](#eq-18-03) y [(Local-exacto)](#eq-19-10) el coste es $\le C e^{-d\sqrt s}$ y se suma en anillos diádicos. El exceso dentro de la franja central se acota por [(Franja)](#eq-18-03) en unidades $C_D\sqrt l\,B$. Esto cubre también duraciones pequeñas.

Si las dos puntas están en celdas de índices $a,b$ de una partición en intervalos de longitud $R$ para la posición transversal, con una misma malla, para alguna constante $\kappa>0$,

<a id="eq-22-08"></a>

$$
 \mathbb P\{\exists\pi:a\to b,\quad Z_r/B\ge l-\kappa|b-a|\}
                          \le C e^{-d\sqrt{l+|b-a|}},\qquad l\ge0 .
\tag{22.8 · Celda-preliminar}
$$

Si $l\ge2\kappa|b-a|$, basta el exceso, usando en [(Celda)](#eq-22-07) por ejemplo nivel $l/3$ para $l$ grande. En caso contrario se exige al menos $-\kappa |b-a|B$ con desvío $\ge(|b-a|-1)R$. Basta tomar $\kappa$ pequeño en [(Celda)](#eq-22-07). Los parámetros acotados se pagan aumentando la constante.

<!-- prueba/23_puentes.md -->

<a id="cap-23"></a>

### 23. Puentes y oscilaciones en el espacio

A precios y unidades del capítulo anterior consideramos los extremos de dos ventanas,

<a id="eq-23-01"></a>

$$
        |x|\le D R,\qquad |y-cT|\le D R,\qquad D\ge1
\tag{23.1}
$$

con $x,y$ enteros, $D$ fijo y traslaciones comunes permitidas. Escribimos

<a id="eq-23-02"></a>

$$
               \mathcal H_T(x,y)=H_{0,T}(x,y)+r(y-x)-jT
\tag{23.2}
$$

con $-\infty$ sin acceso. Para los momentos finitos se reemplaza sólo $H$ por $H^+$.

<a id="sec-23-13"></a>

#### 23.1. Comparadores en otra escala

Para $a$ suficientemente grande según $D$, $a\le B^\delta$, con $0<\delta<1/2$ fijo, tomemos

<a id="eq-23-03"></a>

$$
       A=\frac{w_{a/B}(r)}{w_{1/B}(r)},\qquad
       z_\pm=r\pm a/B,\quad c_\pm=v'(z_\pm),\quad B_\pm=B_T(z_\pm).
\tag{23.3}
$$

Para $T$ grande valen

<a id="eq-23-04"></a>

$$
 \begin{gathered}
   d a^\alpha\le A\le C a^\beta,\qquad
   |c_\pm-c|T\asymp A R,\qquad B_\pm^2\le C a^{-\alpha}A R .
 \end{gathered}
\tag{23.4 · Radio-inclinado}
$$

Las dos primeras afirmaciones se siguen de [(Radios)](#eq-22-01) y [(Cambiar-precio)](#eq-22-02). Para la última, en $b=C_0(Aa^{-\alpha})^{1/2} B\ge B$ con $C_0$ grande, por [(Vecino)](#eq-22-03),

<a id="eq-23-05"></a>

$$
 w_{1/b}(z_\pm)\le w_{1/B}(z_\pm)
      \le C a^{-\alpha}A w_{1/B}(r).
\tag{23.5}
$$

Así $t_{z_\pm}(b)\ge T$. Es importante el ahorro $a^{-\alpha}$ respecto del desplazamiento de los centros.

Usamos un equilibrio ordinario de precio $z_-$ en el tiempo inicial, independiente de los relojes posteriores, simultáneamente para todas las salidas. En cada una elegimos el menor origen óptimo $x'(y)$. Estos orígenes son no decrecientes en $y$. En efecto, si estuvieran invertidos, intercambiar las colas daría otros dos óptimos por conservación de la suma con la entrada, contrariando la minimalidad en la salida menor. Por [(Tránsito-propio)](#eq-22-06) y el control de óptimos que lo acompaña a precio $z_-$, consultado en las dos salidas extremas, salvo probabilidad $\le C_{D,q}a^{-q}$ para cualquier $q$ fijo,

<a id="eq-23-06"></a>

$$
              d' A R\le x'(y)\le C' A R
\tag{23.6}
$$

para todas las salidas. En efecto las desviaciones admisibles respecto del centro $y-c_-T$ son una fracción fija pequeña de $AR$, cantidad al menos de orden $a^\alpha B_-^2$ por [(Radio-inclinado)](#eq-23-04). El mismo argumento para $z_+$ coloca los orígenes entre $-C' A R$ y $-d' A R$. Las cotas de los extremos valen aun para el origen mínimo de la primera salida y el máximo de la última, de modo que encierran también todos los demás orígenes óptimos.

En estas conexiones $Z_r\ge-C_Da^P B$ para $P=3+\beta$ salvo el mismo tipo de fallo. A su propio precio, el premio corregido es la diferencia de alturas corregidas en los extremos de la conexión. A una pareja de referencia con desplazamiento $\lfloor c_\pm T\rfloor$ se usa [(Tránsito-propio)](#eq-22-06) con normas $O_p(B_\pm)$. Se agregan las dos oscilaciones de los perfiles corregidos en radios $C_D A R+2$, con normas $O_{D,p}(\sqrt A B)$ por [(Difusivo)](#eq-16-01).

Para volver de $z=z_\pm$ a $r$ usamos

<a id="eq-23-07"></a>

$$
 Z_r= Z_z-(z-r)(\Delta i-cT)+T(v(z)-j-(z-r)c).
\tag{23.7}
$$

El último término es no negativo y el de desplazamiento cuesta a lo sumo $C_D a A B$. Como $A\le C a^\beta$, basta Markov a orden alto en los tres costos aleatorios para obtener el piso anunciado.

<a id="sec-23-51"></a>

#### 23.2. Parejas simultáneas

Se cumple para $p\ge1$

<a id="eq-23-08"></a>

$$
        \left\|\max_{x,y}
                   |H^+_{0,T}(x,y)+r(y-x)-jT|\right\|_p
                             \le C_{D,p} B .
\tag{23.8 · Puentes}
$$

La probabilidad de falta de acceso para alguna pareja es $\le C_D e^{-d_D T}$ para $T$ grande, pues $R=o(T)$ y $c$ recorre un compacto de $(0,1)$. Basta el cono y unión. Para todas las parejas con acceso se controla simultáneamente el exceso con [(Celda)](#eq-22-07), incluso si falla otra pareja. Para cada pareja sin acceso el valor absoluto con el piso es a lo sumo $C_D(1+T)$.

Para el minorante usamos los caminos de $x'(y)$ a $y$ obtenidos con $z_-$. A la vez hacemos el cálculo con $z_+$ en los relojes reflejados bajo $(l,s)\mapsto(-l,T-s)$, hacia todas las salidas $-x$. Las ventanas se trasladan por un entero próximo a $-cT$ y se amplían en dos filas. Se obtienen orígenes $i$ a la izquierda de $-cT$ a distancias entre $d''A R$ y $C''A R$. Reflejando las listas de cobros de nuevo, se obtienen caminos desde cada $x$ hacia algún $y'(x)$ igual a $-i$ o $-i-1$. En efecto la lista reflejada empieza en $i$ o $i+1$ y acaba en $-x$. Basta completar las permanencias en el regreso, con posible pérdida en precio a lo sumo $|r|$. Las listas en ese evento son no vacías. Se conserva el piso aumentando la constante. Los dos equilibrios auxiliares pueden elegirse independientes de los relojes de la losa y entre sí. La existencia de las dos familias de caminos con esos costos es un suceso de relojes.

En el éxito se tiene $x<x'(y)$ e $y<y'(x)$ tomando $a$ grande según $D$. Por cruce simultáneamente en todas las parejas,

<a id="eq-23-09"></a>

$$
            \mathcal H_T(x,y)\ge
              -2 C_D a^P B-\mathcal H_T(x'(y),y'(x)).
\tag{23.9}
$$

Para el término que se resta basta el control superior en $O_D(1+A)$ celdas de salida, con origen libre. Por [(Celda)](#eq-22-07) es $\le a^P B$ salvo probabilidad $\le C_{D,q} a^{-q}$ para todo $q$ fijo. Se ha usado el control de los relojes en todas las celdas antes de seleccionar los extremos.

Así obtenemos la cola de la pérdida en los umbrales $C'_D a^P B$ hasta $a=B^\delta$. Al integrar se escoge $q$ mayor que $pP$. Por encima del último umbral se usa el tope determinista $C_D(1+T)$ para la parte negativa del valor con piso y el costo de fallo en ese umbral con $q$ suficientemente grande, usando $B\ge dT^\theta$. Los tiempos acotados se absorben por [(Palabras)](#eq-01-01) y la convención de piso. Esto prueba [(Puentes)](#eq-23-08). Además todos los óptimos de las parejas con acceso están confinados en radio $C_D lR$ de la característica salvo coste $C_{p,D}l^{-p}$ para $l\ge1$. Basta usar el piso ya probado para esas parejas junto con [(Celda)](#eq-22-07).

<a id="sec-23-74"></a>

#### 23.3. Módulo espacial

En las dos ventanas, para $Z=\mathcal H_T/B$, escribimos $\omega_\lambda$ para la oscilación máxima al variar una de las dos filas en a lo sumo $\lambda R$ dejando fija la otra. Para $0<\lambda<1$ pequeña y cada $p>0$,

<a id="eq-23-10"></a>

$$
    \limsup_{T\to\infty}
        \mathbb P\{\text{falta un acceso o }
                      \omega_\lambda>\lambda^{1/4}\}
                            \le C_{D,p}\lambda^p.
\tag{23.10 · Módulo-espacial}
$$

Se admiten múltiplos fijos positivos del umbral y del radio. También se pueden tomar duraciones entre dos múltiplos positivos fijos de $T$, en las unidades de $T$, por [(Reloj)](#eq-22-05) y centrando las ventanas al desplazamiento correspondiente.

Para variar la salida usemos los equilibrios con $a=\lambda^{-1/4}$, a $T$ grande según $\lambda$. Son válidos los dos encierros de orígenes salvo coste $C_{D,q}\lambda^{q/4}$. Para $y_1<y_2$ el incremento de $\mathcal H_T(x,\cdot)$ queda entre los de $h_y^{z_+}(T)+ry$ por abajo y $h_y^{z_-}(T)+ry$ por arriba. En efecto se suma el óptimo a precio $z_+$ hacia $y_2$ al camino desde $x$ hacia $y_1$. Tras intercambiar las colas se puede dar $y_1$ al equilibrio y $y_2$ a $x$, por lo que la diferencia del equilibrio no supera la del camino desde $x$. Para el otro signo se intercambian las filas de salida. El precio residual tras dividir por $B$ cuesta a lo sumo $a\lambda=\lambda^{3/4}$. Cada oscilación de equilibrio, centrada a su propia pendiente, se acota cubriendo por $O_D(1/\lambda)$ intervalos de longitud $2\lambda R+2$ y usando [(Difusivo)](#eq-16-01). La probabilidad de superar una fracción fija de $\lambda^{1/4}B$ tiene límite superior $\le C_{D,q}\lambda^{q/4-1}$. El orden $q$ es arbitrario.

Para variar la entrada, con primas para el campo reflejado, si $y>x+1$ vale

<a id="eq-23-11"></a>

$$
 \begin{aligned}
   &\max(H_{0,T}(x,y),H_{0,T}(x,y-1))\\
   &\hspace{10mm}=\max(H'_{0,T}(-y,-x),H'_{0,T}(-y,-x-1)).
 \end{aligned}
\tag{23.11 · Lista-reflejada}
$$

Se maximiza el largo de listas con primera marca en $x$ o $x+1$, última en $y-1$ o $y$, pasos de fila cero o uno. Invertir la lista y negar los índices identifica exactamente las opciones. Si hay cobros verticales adicionales se pueden completar, de modo que los máximos de las listas y de los premios coinciden, incluido el caso vacío.

Aquí se exigen listas no vacías, con máximo $-\infty$ si no existen. Las ventanas cumplen $y>x+1$ a $T$ suficientemente grande. Al sustituir el valor por el máximo de dos vecinos se paga el módulo de la salida a una fila en la ventana ampliada y $|r|/B$ por el precio. Para $T$ grande según $\lambda$ se absorbe ese error con la misma estimación en ambos ambientes. El cambio de entrada se transforma en cambio de salida en el campo reflejado, en las ventanas trasladadas. Esto prueba [(Módulo-espacial)](#eq-23-10). En particular los campos interpolados espacialmente a fechas deterministas son ajustados en compactos, por [(Puentes)](#eq-23-08), módulo y desaparición del fallo de acceso.

<!-- prueba/24_tramos.md -->

<a id="cap-24"></a>

### 24. Premios en todos los subintervalos

En $[0,T]$ con $T\ge1$, en unidades $B=B_T,R=R_T$, denotemos por $x,y$ las posiciones transversales inicial y final de un camino divididas por $R$, respecto de una recta cualquiera de velocidad $c$ fijada antes de observar los relojes. Sea $D$ la oscilación de la posición transversal a lo largo del camino en las mismas unidades, es decir la diferencia entre su supremo y su ínfimo incluyendo los límites en los saltos. Para una duración $s\le T$ usamos $\delta=(1+s)/T$. Escribimos $Z=Z_r$.

<a id="sec-24-5"></a>

#### 24.1. Estimación simultánea

Fijemos $0<\xi<\theta/8$ con $\theta$ de [(Reloj)](#eq-22-05). Existen $k>0$ fijo y una variable $V\ge1$ de normas de todo orden acotadas uniformemente tales que en todos los subintervalos y para todas las trayectorias,

<a id="eq-24-01"></a>

$$
                 Z/B +k\delta^{-\theta}D
                       \le V\delta^{3\theta/4}(1+|x|)^\xi .
\tag{24.1 · Todos-tramos}
$$

Además, en cada subintervalo y desde cada fila inicial hay una trayectoria que cumple

<a id="eq-24-02"></a>

$$
                 -Z/B +k\delta^{-\theta}D
                       \le V\delta^{3\theta/4}(1+|x|)^\xi .
\tag{24.2 · Conexión}
$$

Ambas afirmaciones valen igualmente con la fila final y $y$ en lugar de la inicial y $x$. Los tiempos y las filas pueden elegirse después de ver los relojes. Se admiten cortes a ambos lados de las marcas, manteniendo la convención de aditividad. La afirmación de existencia permite seleccionar el otro extremo, sin fijarlo de antemano.

<a id="sec-24-21"></a>

#### 24.2. Piezas deterministas

Partimos el intervalo completo por mitades hasta piezas de duración en $[1,2)$. Para una pieza de nivel $a$ y duración $u=2^{-a}T$ dividimos la coordenada transversal física por $R_u$, conservando la misma recta de referencia. Sean $b,b'$ los índices enteros de las celdas de longitud uno de las dos puntas. Hay una variable $W\ge1$ con todas las normas fijas acotadas uniformemente tal que en todas las piezas y para todo índice de partida,

<a id="eq-24-03"></a>

$$
    Z/B_u+k_0|b-b'|\le W\,2^{a\theta/16}(1+|b|)^\xi.
\tag{24.3 · Pieza}
$$

Para cada fila inicial se puede también obtener con algún camino la misma desigualdad con $-Z$ en vez de $Z$. Se tienen las dos afirmaciones con $b'$ en el peso y la segunda hacia una salida dada.

En efecto, disminuyendo $\kappa$ de [(Celda-preliminar)](#eq-22-08), el máximo de la izquierda a $b$ fijo tiene parte positiva con todos los momentos uniformes por suma sobre $b'$. Para la segunda opción se intenta desde cada fila el desplazamiento $\lfloor cu\rfloor$. Los centros de llegada están entonces en una ventana de radio $C R_u$. Las normas de los máximos de los déficits con acceso son uniformes por [(Puentes)](#eq-23-08). Cuando falta acceso se usa la vertical, de pérdida y costo de desplazamiento a lo sumo $C(1+u)$, en un evento de falta de acceso de alguna pareja de probabilidad $\le Ce^{-du}$. Con salida prescrita se intenta el mismo desplazamiento mirando hacia atrás.

En las piezas del nivel final exigimos esas afirmaciones en las unidades de la pieza para todos sus subintervalos. Para el exceso basta prolongar por permanencia a toda la pieza. El premio no disminuye antes del centrado, la diferencia de centrados es acotada y los índices pueden cambiar en sólo una cantidad acotada. Para la cota existencial se usa directamente la vertical. Una marca en el extremo de un fragmento se incluye si corresponde al corte en uso, sin perderla en la prolongación.

Tomamos la envolvente de estos máximos positivos divididos por $2^{a\theta/16}(1+|b|)^\xi$ o el peso de la salida. Para un orden $p$ grande, la suma de las potencias $p$ de las normas después de dividir está acotada por un múltiplo de

<a id="eq-24-04"></a>

$$
             \sum_{a\ge0}2^{a(1-p\theta/16)}
                            \sum_{b\in\mathbb Z}(1+|b|)^{-p\xi}<\infty .
\tag{24.4}
$$

Esto da $W$ con las propiedades enunciadas, pues el mismo supremo admite todo orden suficientemente grande.

<a id="sec-24-43"></a>

#### 24.3. Sumar sin perder el descuento

Cada subintervalo se descompone en a lo sumo dos piezas diádicas por nivel y dos fragmentos del nivel final. Basta tomar los subintervalos diádicos maximales contenidos y completar los extremos. Para la cota superior partimos además en dos puntos donde se alcanzan los extremos de la posición transversal, admitiendo las dos caras de un corte. Se mantiene una cantidad acotada de piezas por nivel, descomponiendo cada uno de los a lo sumo tres intervalos por separado.

Sea $D_*$ la suma de los valores absolutos de los desplazamientos transversales de todas las piezas, en unidades de $R$. En esa descomposición $D_*\ge D$. La posición en cada corte tiene módulo a lo sumo $|x|+D_*$ en unidades de $R$. Por $R_u=B_u^2$ y [(Reloj)](#eq-22-05),

<a id="eq-24-05"></a>

$$
 \begin{aligned}
  \frac{B_u}{B}(1+|b|)^\xi
      &\le C (u/T)^{\theta(1-2\xi)}(1+|x|+D_*)^\xi,\\
           \frac{B_u}{B}\frac{R}{R_u}
      &=\frac{B}{B_u}\ge d(T/u)^\theta .
 \end{aligned}
\tag{24.5}
$$

Sumamos [(Pieza)](#eq-24-03) tras multiplicar por $B_u/B$. Reemplazar la distancia de índices por la distancia de las propias puntas en unidades de $R_u$ cuesta a lo sumo uno en cada pieza antes de multiplicar, absorbible en el término positivo. La segunda línea da el descuento $d'\delta^{-\theta}D_*$, pues todas las piezas tienen $u\le 2\delta T$. Los términos positivos suman a lo sumo

<a id="eq-24-06"></a>

$$
                C W\delta^{5\theta/6}(1+|x|+D_*)^\xi ,
\tag{24.6}
$$

por la serie geométrica, ya que $1-2\xi-1/16>5/6$. El término con $D_*^\xi$ se absorbe a cambio de la mitad del descuento y el costo

<a id="eq-24-07"></a>

$$
       C W^{1/(1-\xi)}\delta^{(5/6+\xi)\theta/(1-\xi)},
\tag{24.7}
$$

maximizando sobre $D_*\ge0$. Esto da [(Todos-tramos)](#eq-24-01) con una potencia fija de $W$ porque $\delta\le2$.

Para [(Conexión)](#eq-24-02) se unen sucesivamente las opciones de la segunda cota en las piezas de la partición inicial, sin cortes para buscar el máximo de oscilación. El mismo cálculo da $-Z/B+d'\delta^{-\theta}D_*/2$ acotado por el lado derecho requerido. Aquí $D_*$ podría no pagar las oscilaciones internas. Sumando esta cota sin el descuento y [(Todos-tramos)](#eq-24-01) sobre el camino elegido obtenemos también el control de $\delta^{-\theta}D$. Aumentando $V$ se obtiene [(Conexión)](#eq-24-02). Para una salida prescrita se eligen las piezas en orden inverso, sumando con los pesos finales. La envolvente se puede tomar medible por enumeración de los cobros en los recintos acotados y agotamiento, como en [(BK)](#eq-01-16). Las estimaciones describen eventos simultáneos, sin elegir un testigo medible para cada elemento de una familia no numerable.

<!-- prueba/25_excesos.md -->

<a id="cap-25"></a>

### 25. Excesos exponenciales y subdivisión

Seguimos con la losa $[0,T]$ y las convenciones de [(Todos-tramos)](#eq-24-01). Las celdas $a$ son los intervalos $[a,a+1)$ de las posiciones transversales divididas por $R$. Se admite una misma traslación para toda la malla. Vamos a probar que para constantes positivas locales $C,d,k$ y $l\ge1$,

<a id="eq-25-01"></a>

$$
 \mathbb P\{\exists\pi\text{ en algún subintervalo con inicio en }a,
                    \quad Z_r/B+kD\ge l\}\le C e^{-d l}.
\tag{25.1 · Exceso-total}
$$

También vale prescribiendo la celda de salida en vez de la inicial.

<a id="sec-25-11"></a>

#### 25.1. Partir la ganancia

Tomemos $z$ igual a $r$ o $r\pm b/B$ para $0<b<1$ fijo pequeño según el margen de las pendientes. Para estos tres precios $B_T(z)\asymp B$, $|v'(z)-c|T\le C R$ por [(Radios)](#eq-22-01), [(Reloj)](#eq-22-05) y [(Cambiar-precio)](#eq-22-02), también a tiempos acotados aumentando las constantes. Por [(Todos-tramos)](#eq-24-01) aplicado a $z$ con la recta por el centro de la celda inicial en el tiempo cero,

<a id="eq-25-02"></a>

$$
 \mathbb P\{\exists\pi:a\to a'\text{ en algún subintervalo},
                              \ Z_z\ge l B\}
           \le C_p(1+l+|a-a'|)^{-p},\qquad l\ge1 .
\tag{25.2}
$$

En la nueva coordenada el inicio tiene módulo acotado aun si la trayectoria empieza a mitad de la losa. La oscilación requerida es al menos $d|a-a'|-C$, y $\delta\le2$. El resultado vale en ambas orientaciones. Para $l=l_0$ suficientemente grande la suma sobre $a'$ a $a$ fijo es $\le1/2$, y también la suma sobre $a$ a $a'$ fijo. Se toma $l_0$ común a los tres precios.

Si una trayectoria tiene $Z_z\ge m(l_0+C_0)B$ con $m\ge1$ entero, la partimos cada vez que desde el último corte se alcanza $l_0B$. Entre marcas el precio decrece a razón $v(z)$ y un salto hacia arriba es a lo sumo $1+|z|$. Por tanto para $C_0>1+\sup |z|$ se obtienen al menos $m$ fragmentos exitosos. Para un inicio dado se avanza y se corta justo después de la marca de cruce. Para una salida dada se explora hacia atrás y se corta justo antes de la marca de cruce, que pertenece al fragmento ya explorado. Las posiciones en las puntas internas se toman de ese mismo lado de la marca en ambos fragmentos.

A cada lista de las primeras $m+1$ celdas en esa exploración le corresponden $m$ sucesos de la cota anterior, con certificados disjuntos formados por los cobros de cada fragmento. Retener esos cobros basta para conservar la posibilidad de la trayectoria y su ganancia mínima en el fragmento. Los sucesos permiten los dos lados de los cortes y no piden que el tiempo sea el primero de cruce. Son crecientes por adición. Para una lista fija, por monotonía de la fila física y acotación del intervalo, sólo interviene un recinto finito. Por [(BK)](#eq-01-16) la probabilidad de la ocurrencia disjunta está acotada por el producto. Sumando en las celdas sucesivas desde la última desconocida hasta el extremo prescrito se obtiene $2^{-m}$. Esto da cola exponencial para el exceso sin el término con $D$ a los tres precios, incluso con ambos tiempos libres.

<a id="sec-25-26"></a>

#### 25.2. Pagar la oscilación

Con inicio en $a$, cortamos en una posición a distancia transversal al menos $D/2$ del inicio, incluyendo límites laterales. En el prefijo usamos $z=r\pm b/B$ según el signo y en el sufijo $r$. En unidades de $B$ se cumple

<a id="eq-25-03"></a>

$$
      Z_r/B\le Z_z(\text{prefijo})/B+Z_r(\text{sufijo})/B-bD/2+C,
\tag{25.3}
$$

pues el resto de tangente a duración a lo sumo $T$ es $\le b T w_{1/B}(r)/B\le bB$ antes de dividir.

Para $D\in[q,q+1)$ y $0<k<b/4$ el evento de [(Exceso-total)](#eq-25-01) obliga a uno de los dos tramos a superar $d'(l+q)-C'$ en esas unidades. El inicio del sufijo está en una de $O(1+q)$ celdas. Pagamos la cola exponencial y sumamos sobre $q$ entero no negativo. Con llegada fija se inclina el sufijo y se enumeran las posibles celdas del final del prefijo. Queda probada [(Exceso-total)](#eq-25-01).

<a id="sec-25-37"></a>

#### 25.3. Subdividir el tiempo

Para $T=mt$ con $m$ entero positivo, $t\ge1$, y $u\ge0$, existen $C_0,d,k>0$ uniformes tales que

<a id="eq-25-04"></a>

$$
   \mathbb P\{\exists\pi,\quad Z_r/B_t+kD R_T/R_t\ge C_0m+u\}
                          \le C e^{-d(m+u)} .
\tag{25.4 · Subdividir}
$$

Aquí la trayectoria tiene duración completa $T$ y se exige que en algún instante toque la celda prescrita de ancho físico $R_T$. Se incluyen en particular el inicio o la salida en dicha celda.

En cada losa de duración $t$ usemos celdas de ancho $R_t$ con el mismo eje, con índices $a,b'$. Para la oscilación $D_t$ dentro de ella en unidades de $R_t$, de [(Exceso-total)](#eq-25-01) y $D_t\ge |b'-a|-1$ obtenemos, con $\lambda,k$ positivos pequeños,

<a id="eq-25-05"></a>

$$
 \mathbb E\exp\left(\lambda\sup_{\pi:a\to b'}
                         (Z_r/B_t+kD_t)\right)\le C e^{-d'|b'-a|}.
\tag{25.5}
$$

La exponencial de un supremo vacío se toma cero. En efecto usamos una fracción del descuento de [(Exceso-total)](#eq-25-01) para pagar el cambio de índice y el resto para integrar la cola de la exponencial con $\lambda$ suficientemente pequeño. En la losa del toque, para los caminos que tocan, podemos conservar todavía un factor $\exp[-d'\operatorname{dist}(a,I)]$, reduciendo $d'$. Aquí $I$ es el intervalo en unidades $R_t$ de la celda prescrita. Basta $D_t\ge\operatorname{dist}(a,I)-1$.

La oscilación total en unidades $R_t$ es a lo sumo la suma de las parciales. A secuencia de índices fija se multiplican las cotas por independencia temporal. La suma desde la losa del toque en ambas direcciones cuesta una constante a la potencia $m$ por las series geométricas. La elección de esa losa y la suma de su índice inicial cuestan a lo sumo $C m(1+R_T/R_t)\le C' m(1+m^{2\Theta})$ por [(Reloj)](#eq-22-05). La cota exponencial de Markov con umbral $C_0m+u$ absorbe todos los factores tomando $C_0$ grande y prueba [(Subdividir)](#eq-25-04).

Para $b\ge1/h_0$ y $t=t_r(b)\le T$ se mantiene la duración completa y se exige tocar una celda determinista de ancho $R_T$ como en [(Subdividir)](#eq-25-04). Cambiando las constantes se sigue que

<a id="eq-25-06"></a>

$$
 \mathbb P\{\exists\pi,\quad Z_r/b+kD R_T/b^2\ge C_0 T/t_r(b)+u\}
                          \le C e^{-d(T/t_r(b)+u)} .
\tag{25.6 · Multiescala}
$$

Se usa $m=\lfloor T/t\rfloor$ y losas de duración $T/m\in[t,2t]$. Por [(Reloj)](#eq-22-05), $Q=B_{T/m}/b\in[1,C_1]$. Dividir toda la desigualdad del evento por $Q$ deja el término $Z_r/B_{T/m}$ y el coeficiente $kQ$ en el de oscilación en unidades de $R_{T/m}$. Tomamos $k$ tal que $kC_1$ no exceda el de [(Subdividir)](#eq-25-04) y aumentamos $C_0$ proporcionalmente. La comparación sirve para ambos signos de $Z_r$.

<!-- prueba/26_cuatro.md -->

<a id="cap-26"></a>

### 26. Dos posiciones y dos tiempos reales

Con $B=B_T(r)$, $R=R_T(r)$ consideramos el campo de premios centrados

<a id="eq-26-01"></a>

$$
 \begin{aligned}
 i&=\lfloor cTs+Rx\rfloor,\qquad j'=\lfloor cTt+Ry\rfloor,\\
 U_T(x,s;y,t)&=
  \frac{H_{Ts,Tt}(i,j')+r(j'-i)-v(r)(t-s)T}{B}.
 \end{aligned}
\tag{26.1 · Campo-propio}
$$

La versión finita $U_T^+$ cambia $H$ por $H^+$ **antes** del centrado. Se puede trabajar también sobre el conjunto de las posiciones reales de las filas divididas por $R$ en las coordenadas transversales, sin redondear. Tomamos parámetros en un compacto de $s<t$, ampliado un poco si hace falta. Acotamos las posiciones y los tiempos por una constante y separamos las duraciones de cero por $b>0$. Admitimos ambos lados de las marcas con la convención consistente de cobro. Todas las constantes pueden depender de ese compacto y del compacto interior de precios.

<a id="sec-26-14"></a>

#### 26.1. Accesos y oscilación

La falta de algún acceso tiene probabilidad a lo sumo $C e^{-dT}$. En efecto $j'-i=c(t-s)T+O(R+1)$ con $R=o(T)$ y $c$ separado de cero y de uno. Consideremos una malla determinista de paso fijo suficientemente pequeño para que cualquier intervalo $[s,t]$ contenga estrictamente uno de la malla de longitud $u$ con $(j'-i)/(Tu)$ en un compacto interior de direcciones, para $T$ grande. Basta dejar a cada lado uno o dos pasos de margen. Por el cono de avances y unión en las $O(T^2)$ parejas de filas y las finitísimas parejas de fechas, se pueden unir todos esos extremos en los intervalos de malla correspondientes, con la probabilidad anunciada. Se prolonga por permanencias en los márgenes. Esta cota sólo concierne a la viabilidad.

Sea $\omega_\lambda$ el máximo en valor absoluto de las diferencias de $U_T$ entre puntos a distancia de supremo $\le\lambda$ en el compacto cuando están todas las conexiones. Para todo $q>0$, con $1/T\le\lambda\le\lambda_0$ y $\lambda_0$ pequeña fija,

<a id="eq-26-02"></a>

$$
 \mathbb P\left\{\begin{array}{l}
   \text{falta un acceso, o }\omega_\lambda>C\lambda^{\theta/8},\\
            \text{o }\sup|U_T|> C\lambda^{-\theta/8}
                 \end{array}\right\}\le C_q\lambda^q .
\tag{26.2 · Cuatro}
$$

El supremo de diferencias se entiende incluyendo los límites. Los eventos son medibles. Se puede agotar el cono en las ventanas de tiempos acotados y partir según filas, cortes de marcas y ramas de los caminos. Las elecciones de filas por redondeo y las diferencias de precios se comprueban con desigualdades afines. Para la estimación basta tomar cajas cerradas con duraciones separadas de cero que cubran el compacto con margen.

Precisemos la uniformidad en $\lambda$. En fechas deterministas de malla de paso $\lambda$ separadas en al menos $b/2$, usamos [(Módulo-espacial)](#eq-23-10) con radio $l=\lambda^{\theta/2}$ en las unidades espaciales del campo. Volvemos a las estimaciones a tiempo finito que prueban ese módulo, pues el límite superior a radio fijo por sí solo no permite mover el radio. Obtenemos la cota $C_q l^q$ para todo $q$ fijo a esta escala. En efecto $a=l^{-1/4}\le T^{\theta/8}$ se admite en [(Radio-inclinado)](#eq-23-04) tomando $\delta=1/3$, pues $B\ge d T^\theta$ y el factor para la duración es acotado en ambos sentidos por [(Reloj)](#eq-22-05). Además $l R\ge d T^{3\theta/2}$ y el costo de precio de una fila, $O(1/B)$, es $o(l^{1/4})$ uniformemente en ese rango al crecer $T$. El fallo de acceso se absorbe en cualquier potencia de $\lambda$.

<a id="sec-26-32"></a>

#### 26.2. Una malla interior común

Podemos exigir con la excepción de [(Cuatro)](#eq-26-02) que se cumplan simultáneamente los siguientes controles.

- En la caja temporal completa, la variable de [(Todos-tramos)](#eq-24-01) y [(Conexión)](#eq-24-02) es a lo sumo $\lambda^{-\theta/8}$. Aquí se aplica el resultado en una losa de duración múltiplo fijo de $T$, trasladando el centro y usando [(Reloj)](#eq-22-05) para convertir las unidades.
- En todas las parejas de fechas de malla indicadas, en el compacto espacial ampliado dos unidades hay acceso, el módulo del premio dividido por $B$ es $\le \lambda^{-\theta/8}$ y la oscilación en cada punta a radio $\lambda^{\theta/2}$ es $\le\lambda^{\theta/8}$.

Para el segundo punto se combina la estimación recién verificada con [(Puentes)](#eq-23-08) y unión sobre $O(\lambda^{-2})$ pares de fechas. Todo orden fijo requerido se puede aumentar antes de la unión.

Tomemos dos consultas a distancia $\le\lambda$. Llevamos el tiempo inicial mayor a la fecha de malla siguiente y el tiempo final menor a la anterior, dando en ambos casos un paso de malla adicional hacia adentro. Queda un intervalo común de duración normalizada al menos $b/2$, con huecos de a lo sumo $3\lambda$ en cada extremo para ambas consultas.

Para cada consulta, [(Conexión)](#eq-24-02) en los dos huecos desde la fila inicial y hacia la final da dos conexiones de precio normalizado $\ge-C\lambda^{5\theta/8}$ y oscilación lateral en unidades $R$ a lo sumo $C\lambda^{13\theta/8}$. En efecto $\delta\le C\lambda$ por $T\lambda\ge1$, y las filas prescritas tienen posiciones transversales normalizadas acotadas. Para la oscilación sumamos [(Conexión)](#eq-24-02) y [(Todos-tramos)](#eq-24-01) sobre la misma conexión, cancelando el precio y conservando el descuento en ambas cotas. Se unen en las fechas interiores por el segundo control, con lo que el premio óptimo completo es $\ge-C\lambda^{-\theta/8}$.

Para el óptimo de cada consulta, [(Todos-tramos)](#eq-24-01) da el mayorante $C\lambda^{-\theta/8}$ tanto para el tramo completo como para el complemento de cada hueco, usando la punta exterior correspondiente. Así cada uno de sus dos tramos de borde tiene precio normalizado $\ge-C'\lambda^{-\theta/8}$ y de nuevo por [(Todos-tramos)](#eq-24-01) oscilación lateral a lo sumo $C''\lambda^{7\theta/8}$ y precio normalizado $\le C\lambda^{5\theta/8}$. Todas las comparaciones admiten ambas caras en las puntas y cortes. Al pegar se cuida de cobrar en un único lado cada marca de corte.

Por consiguiente las puntas interiores del óptimo de la primera consulta y de las conexiones de la segunda distan a cada lado a lo sumo

<a id="eq-26-03"></a>

$$
           \lambda+2/R+C\lambda^{7\theta/8}<\lambda^{\theta/2}.
\tag{26.3}
$$

Se ha acotado aquí el cambio por redondeo, pues $1/R\le C\lambda^{2\theta}$. Para mayorar el primer valor se usa la parte interior de su óptimo, que no supera el premio en esas puntas de malla. Para minorar el segundo se usa el premio óptimo en las puntas de las conexiones construidas. Aplicando el módulo espacial y luego intercambiando las consultas queda [(Cuatro)](#eq-26-02). Para el control del supremo basta tomar cada consulta dos veces.

<a id="sec-26-54"></a>

#### 26.3. Interpolación y momentos

Para cada $p\ge1$ se tiene $\|\sup|U_T^+|\|_p\le C_p$ uniformemente en $T$ grande. En efecto el supremo tiene inicialmente norma $p$ de orden a lo sumo $O_p(1+T)$ por [(Palabras)](#eq-01-01). Basta prolongar hacia adelante hasta una misma fecha por permanencia desde la fila final y tomar la unión en $O(T)$ filas de las colas factoriales por encima de un múltiplo grande de $T$. El costo por centrado es determinista del mismo orden. Para umbrales $l$ entre una constante grande y $C T^{\theta/8}$ usamos [(Cuatro)](#eq-26-02) con $\lambda=(C/l)^{8/\theta}$. Para los superiores basta el error en $\lambda=1/T$ y Hölder con la norma cruda doble. Esto prueba la cota de momentos.

Tomemos la malla diádica común de paso $\lambda_T\in[T^{-1/10},2T^{-1/10})$ en las cuatro coordenadas, con valores cero fuera de $s<t$, e interpolación multilineal de los valores finitos en los vértices. En todo compacto interior los vértices que intervienen están en una ampliación aún interior para $T$ grande. Para dicha interpolación $\widetilde U_T$ se tiene

<a id="eq-26-04"></a>

$$
            \left\|\sup|\widetilde U_T-U_T^+|\right\|_p
                         \le C_p T^{-\theta/80}.
\tag{26.4 · Interpolación-propia}
$$

Basta [(Cuatro)](#eq-26-02) a paso $\lambda_T$ con orden suficientemente alto, convexidad de la interpolación y Hölder con el control del supremo en la ampliación. La aproximación es también uniforme en probabilidad para el crudo con $-\infty$ sin acceso por el control de accesos. Incluso se permite cualquier paso que tienda a cero dando en el error $C_p\max(\lambda_T,1/T)^{\theta/8}$.

De [(Cuatro)](#eq-26-02) a cada radio fijo y de esta aproximación se deduce el ajuste de las interpolaciones en la topología de convergencia uniforme sobre compactos de $s<t$. Se usa el criterio de módulo de continuidad sobre una exhaustión numerable, junto al ajuste en cada punto. Todo lo anterior admite dividir el eje de alturas por un factor determinista adicional y multiplicar la unidad espacial por otro, incluso dependientes de $r,T$, si ambos son positivos y tanto ellos como sus inversas están uniformemente acotados. En efecto los compactos y los radios usados cambian sólo por constantes, y se puede interpolar en las nuevas coordenadas.

<a id="sec-26-70"></a>

#### 26.4. Geometría de los límites

Sea $A$ cualquier límite en ley de estas interpolaciones. La ley límite es invariante por traslaciones comunes de las dos posiciones y de los dos tiempos. Para listas finitas se trasladan los tiempos físicos en la cantidad requerida y las filas en el entero inferior del desplazamiento espacial físico más $c$ veces el desplazamiento temporal físico. El posible defecto de una fila se absorbe por [(Cuatro)](#eq-26-02) y la aproximación anterior. Las restricciones a intervalos temporales de interiores disjuntos son conjuntamente independientes. Basta verificarlo en listas finitas de tiempos deterministas, donde los crudos emplean intervalos abiertos a izquierda y cerrados a derecha con relojes independientes. La continuidad determina las restricciones mediante familias densas numerables.

En una misma realización del límite, simultáneamente,

<a id="eq-26-05"></a>

$$
       A(x,s;y,t)=\max_z\{A(x,s;z,u)+A(z,u;y,t)\},\qquad s<u<t .
\tag{26.5 · Composición-propia}
$$

Para la desigualdad $\ge$ basta componer a través de la fila de $z$ en el crudo y pasar al límite con acceso y aproximación, primero en una lista densa y luego por continuidad. Para la igualdad fijemos un compacto de las cinco variables exteriores $x,s,y,t,u$ con los tiempos estrictamente ordenados. Las sumas de los dos crudos con $-\infty$ en caso de falta de acceso satisfacen para todos los $z$ reales el mayorante simultáneo

<a id="eq-26-06"></a>

$$
                           V_T-d |z|
\tag{26.6}
$$

con $V_T$ de todas las normas fijas acotadas uniformemente. En efecto aplicamos [(Todos-tramos)](#eq-24-01) en una losa que cubra la caja temporal, usando las posiciones exteriores para los pesos y el desplazamiento a $z$ para el descuento, con un error de redondeo de a lo sumo dos filas. Los factores de escala adicionales sólo alteran las constantes.

Al restringir $|z|\le M$ el máximo sobre el compacto de la suma más $d|z|$ es continuo en el campo. Por Portmanteau en el abierto donde supera $l$ y la aproximación en el compacto ampliado con ese $M$ fijo, su cola en el límite es $\le C_p l^{-p}$ para $l\ge1$ con constantes independientes de $M$. Dejando crecer $M$ se obtiene esa cota en todo el eje. En particular hay decaimiento al infinito localmente uniforme.

En los crudos, $z=0$ es simultáneamente accesible con probabilidad tendiente a uno y su premio está acotado inferiormente en probabilidad por el control en compactos. Así, para $\epsilon>0$, con $M$ determinista suficientemente grande, la probabilidad de que haga falta salir de $[-M,M]$ para realizar algún máximo tiene límite superior $\le\epsilon$. Se usa aquí que variando $z$ se representan todas las filas enteras del corte. En ese intervalo fijo el supremo sobre el compacto del defecto absoluto de la igualdad con máximo restringido es un funcional continuo. Usando de nuevo Portmanteau y [(Interpolación-propia)](#eq-26-04), la probabilidad límite de defecto mayor que cualquier umbral positivo es $\le\epsilon$, y por tanto también la de defecto no nulo. Ya probada la desigualdad $\ge$, la probabilidad de fallo de la igualdad irrestricta es a lo sumo $\epsilon$. Hacemos bajar $\epsilon$ a cero y agotamos el dominio por compactos numerables.

<!-- prueba/28_mezcla.md -->

<a id="cap-28"></a>

### 27. Dependencia espacial y actividad

En el equilibrio ordinario a precio $r$, $\mathcal F_u$ es la información de los relojes hasta la época $u$. Las alturas se usan sólo a través de diferencias, con los gradientes realizados por los relojes pasados. Las entradas auxiliares se toman independientes de esa información cuando se indica.

<a id="sec-28-5"></a>

#### 27.1. Dos entradas

En una losa de duración $T\ge1$ propaguemos por los mismos relojes dos entradas de ley $\mu_r$, con cualquier acoplamiento independiente de los relojes de la losa. Denotemos por $\eta^1,\eta^2$ los gradientes finales. Para un intervalo $J$ de a lo sumo $R_T+1$ sitios se tiene, con $p\ge1$ fijo,

<a id="eq-28-01"></a>

$$
        \left\|\sum_{i\in J}|\eta_i^1-\eta_i^2|\right\|_p
                           \le C_p B_T .
\tag{27.1 · Dos-entradas}
$$

También vale con un múltiplo fijo del tamaño indicado, cambiando la constante por subdivisión. En efecto en las dos entradas originales ensayamos comparadores auxiliares **comunes** a precios $z_\pm=r\pm a/B_T$, con $a$ grande y $a\le B_T^\delta$ como en [(Radio-inclinado)](#eq-23-04). Elegimos las dos entradas auxiliares en su ley ordenada conjunta, independiente del par original y del futuro. Aplicamos a cada comparación el orden de orígenes en los extremos de la ventana, incluyendo las dos filas necesarias para cada gradiente.

Salvo coste $C_q a^{-q}$ para todo $q$ fijo, todos los orígenes del precio mayor quedan a la izquierda de todos los originales y los del menor a la derecha. Para los originales usamos [(Tránsito-propio)](#eq-22-06) y la cota de sus óptimos a radio una fracción suficientemente pequeña de $A R_T$ con $A\ge d a^\alpha$ como en [(Radio-inclinado)](#eq-23-04). Para los auxiliares se usa precisamente el encierro demostrado allí. Como en [(Retirada)](#eq-17-03), al cruzar las opciones entre cada pareja de filas consecutivas se obtiene

<a id="eq-28-02"></a>

$$
            \eta_i^{z_-}\le\eta_i^1,\eta_i^2\le\eta_i^{z_+}
                                             \qquad(i\in J).
\tag{27.2 · Encierro}
$$

En el éxito basta entonces la diferencia de las sumas auxiliares, de norma $2p$ a lo sumo $C_p(1+a)B_T$ por [(Difusivo)](#eq-16-01) y el cambio de media. Tomamos valores diádicos de $a$ hasta $B_T^\delta$, reteniendo el primer éxito. En cada término posterior al inicial se paga el fallo anterior elevado a $1/(2p)$ por Hölder. Escogiendo $q$ grande se suman estos términos y también el del fallo final, donde basta la norma $2p$ cruda de orden $R_T+1$. Para tiempos acotados usamos [(Gradiente)](#eq-07-12). Esto prueba [(Dos-entradas)](#eq-28-01). En un acoplamiento invariante por traslaciones, promediando en un intervalo de longitud comparable con $R_T$ se deduce $\mathbb E|\eta_i^1-\eta_i^2|\le C/B_T$.

<a id="sec-28-25"></a>

#### 27.2. Mezcla con las dos semirrectas exteriores

Sean $I\subset[-l/4,l/4]$ de $m$ sitios, $E=\{i:|i|\ge l\}$, y $F$ una función de constante Lipschitz $L$ en distancia $\ell^1$. Se tiene

<a id="eq-28-03"></a>

$$
 \left\|\mathbb E[F(\eta_I)\mid\eta_E]-\mathbb E F(\eta_I)\right\|_1
                         \le C Lm/\sqrt l,\qquad l\ge1.
\tag{27.3 · Mezcla}
$$

Basta $l$ grande y estimar la covarianza con cualquier función $g$ del exterior acotada por uno en módulo. Para $l$ acotado usamos las primeras normas de gradientes tras restar $F(0)$.

Sea $T$ el mayor diádico con $R_T\le l/32$, de modo que $R_T\asymp l$ por [(Reloj)](#eq-22-05). Para $s=T,T/2,\ldots,1$ iniciemos a tiempo $-s$ un perfil auxiliar independiente de ley $\mu_r$ y usemos los verdaderos relojes hasta cero. Llamemos $Y_s$ al vector resultante y $Y_0$ a una copia independiente a tiempo cero. Se toman las entradas auxiliares independientes entre sí y de todo el ambiente. Para

<a id="eq-28-04"></a>

$$
              D_s=\mathbb E\!\left[F((Y_s)_I)
                  \big(g(\eta_E)-\mathbb E g(\eta_E)\big)\right]
\tag{27.4}
$$

entendemos la esperanza del producto. $D_0=0$ y sustituir $\eta_I$ por $(Y_T)_I$ en la covarianza cuesta $C Lm/B_T$ por la última afirmación para dos entradas.

Vamos a estimar $D_s-D_{s/2}$ para $s\ge2$, y $D_1-D_0$ en el último paso. Por estacionariedad lo podemos escribir promediando las traslaciones simultáneas de los dos conjuntos de índices por $x=0,\ldots,\lfloor R_s\rfloor$, con las funciones sobre las coordenadas trasladadas. En $[-s,0]$ mantenemos, para el par interior, los relojes del tubo $|i-cu|\le l/2$ a tiempo $u$ y sustituimos el exterior por una copia independiente común al par. Para el cálculo exterior mantenemos los de fuera del tubo y sustituimos los de adentro por otra copia independiente. Cada lado tiene su ley original y los dos lados son independientes, por lo que las covarianzas resultantes son cero.

Todos los argumentos de las funciones permanecen iguales en las dos versiones salvo probabilidad $\le C_q(R_s/l)^{2q}$. Para el interior se controlan los óptimos a los dos extremos de la ventana que cubre todos los destinos trasladados, con la fila previa para los gradientes. Basta radio $l/10$ en la cota de [(Tránsito-propio)](#eq-22-06), tanto en el original como en el sustituido, para que estén dentro del tubo. Para el horizonte menor se usa $R_{s/2}\asymp R_s$. Para las dos semirrectas exteriores basta controlar los destinos más cercanos al tubo en la unión de las traslaciones, incluyendo las filas previas. En cada caso se eligen óptimos con desempate consistente hacia atrás, por ejemplo optando por la menor fila anterior en cada empate. Si dos de ellos se encuentran, comparten todo el pasado desde el encuentro. Por orden de esas trayectorias, para todos los demás destinos se conserva una opción óptima en la zona no alterada de cada ambiente. Comparando primero en un sentido y luego en el otro hay igualdad de alturas, pues se usan las mismas entradas de cada cálculo y las marcas de los caminos. No se hace una unión de fallos en las semirrectas.

En el fallo debemos pagar, en cada versión, a lo sumo

<a id="eq-28-05"></a>

$$
               2L\sum_{i\in I}\sum_{0\le x\le R_s}
                            |Y_s(i+x)-Y_{s/2}(i+x)|
\tag{27.5}
$$

antes de promediar. Tiene norma dos $\le C Lm B_s$ por [(Dos-entradas)](#eq-28-01) para la duración común $s/2$, subdividiendo en una cantidad acotada de bloques por [(Reloj)](#eq-22-05). Si $s=1$ se reemplaza $s/2$ por cero y bastan los momentos locales. Cauchy–Schwarz y el promedio dan

<a id="eq-28-06"></a>

$$
       |D_s-D_{s/2}|\le C_q Lm B_s^{-1}(R_s/l)^q
\tag{27.6}
$$

con el mismo convenio. Como $B_s=\sqrt{R_s}$, la suma en $s$ diádico con $q=2$ está acotada por $C Lm/\sqrt l$ usando [(Reloj)](#eq-22-05). La dualidad con las funciones $g$ demuestra [(Mezcla)](#eq-28-03).

<a id="sec-28-60"></a>

#### 27.3. Actividad a distancia grande

En todo intervalo de $n$ sitios, para $\epsilon>0$,

<a id="eq-28-07"></a>

$$
      \left\|\sum_{i=1}^n(f_i-j)\right\|_2\le C_\epsilon n^{1/2+\epsilon}.
\tag{27.7 · Actividad-intervalo}
$$

Para ver la ganancia sobre la suma directa de [(Mezcla)](#eq-28-03), a distancia $d$ grande tomamos $0<\gamma<1/8$ pequeño, $B=d^{1/2-\gamma}$, $T=t_r(B)$ y $a=B^\gamma$. Con los comparadores de [(Encierro)](#eq-28-02) elegidos en el tiempo $-T$ independientemente del pasado, en cada sitio se tiene

<a id="eq-28-08"></a>

$$
                \|\mathbb E[f_i-j\mid\mathcal F_{-T}]\|_2
                                      \le C_\gamma a/B .
\tag{27.8}
$$

En efecto las actividades auxiliares tienen medias condicionales $v(z_\pm)$, a distancia $\le a/B$ de $j$. La actividad es creciente en el gradiente. Al tomar las esperanzas condicionales de las cotas entre comparadores se paga por Jensen y Hölder a lo sumo la cuarta norma de la suma de las tres actividades por la raíz cuarta de la probabilidad de fallo, tan pequeña como cualquier potencia de $d^{-1}$.

Para el producto en $0,d$ mantenemos en cada cálculo sólo los relojes originales de un tubo de radio $d/4$ en torno a la característica de su destino y reponemos el exterior con una copia privada, independiente de todo el resto. Los dos cálculos resultantes son independientes dada $\mathcal F_{-T}$ y tienen las mismas medias condicionales respectivas. Como $d/R_T=d^{2\gamma}$, los dos destinos de cada gradiente conservan sus alturas salvo coste de todo orden en $1/d$, por la localización en cada ambiente antes y después de la sustitución. Por Hölder, también el error en la esperanza del producto es de todo orden. Por tanto

<a id="eq-28-09"></a>

$$
          |\operatorname{Cov}(f_0,f_d)|
                    \le C_\gamma d^{-1+3\gamma}
\tag{27.9}
$$

pues $(a/B)^2=d^{-1+3\gamma-2\gamma^2}$. Al sumar con las multiplicidades de las distancias y elegir $\gamma$ suficientemente pequeño se obtiene [(Actividad-intervalo)](#eq-28-07). Esta prueba usa la pequeñez de **las dos** medias condicionales, cada una en segunda norma.

<!-- prueba/29_ventanas.md -->

<a id="cap-29"></a>

### 28. Una ecuación de transporte para ventanas finitas

Trabajamos a un tiempo determinista con gradientes de ley $\mu_r$ y constantes locales en $r$. En un intervalo $A$ de $\ell\ge1$ enteros escribimos

<a id="eq-29-01"></a>

$$
       Y(A)=\sum_{k\in A}(\eta_k-r),\qquad
       X(A)=\sum_{k\in A}(f_k-j),\qquad c=v'(r),\quad j=v(r).
\tag{28.1}
$$

El exponente $\Theta<1/2$ proviene de [(Reloj)](#eq-22-05).

<a id="sec-29-10"></a>

#### 28.1. Intervalo y observaciones en movimiento

Sea $g_i=h_i(0)+ri$ en el proceso de equilibrio desde cero y sea $\Phi$ una función de una lista finita de los $g_i$, invariante por adición de constantes. Supongamos costos Lipschitz $L_i$ para las coordenadas. Para $\epsilon>0$,

<a id="eq-29-02"></a>

$$
 \left|\mathbb E[(X(A)-cY(A))\Phi(g)]\right|
 \le C_\epsilon\left(\ell^\Theta\|\Phi(g)\|_2+
            \ell^{\Theta+1/2+\epsilon}\sum_i L_i\right).
\tag{28.2 · Transporte}
$$

La lista, sus posiciones y los costos pueden variar con $\ell$.

Para $q(t)=\lfloor ct\rfloor$, $T=\ell/c$ y $t_k=k/c$ definamos

<a id="eq-29-03"></a>

$$
 g_i(t)=h_{i+q(t)}(t)+r(i+q(t))-jt,\qquad
 Z_i(t)=g_i(t)-g_i .
\tag{28.3}
$$

Por [(Tránsito-propio)](#eq-22-06) y [(Reloj)](#eq-22-05), $\|Z_i(t)\|_2\le C\ell^\Theta$ para cada $0\le t\le T$. Usamos [(Cruda)](#eq-08-06) a tiempos menores que uno. Al sumar los cambios de $g_i(t)$ en $A=(a,b]\cap\mathbb Z$ obtenemos

<a id="eq-29-04"></a>

$$
 \sum_{i\in A} Z_i(T)=\int_0^T X(A+q(t),t)\,dt
              +\mathcal M(T)-\sum_{k=1}^\ell Y(A+k,t_k).
\tag{28.4}
$$

Aquí el segundo argumento indica la época de lectura. En efecto, cada traslado de $q$ aporta $-\eta_{i+k}(t_k)+r$ al sitio móvil. Se incluye el traslado en $T$ y no hay anillos en esos instantes deterministas. En los tramos se compensan los anillos de cada fila con su amplitud $f_{i+q(t)}(t-)$, dando la martingala $\mathcal M$ iniciada en cero. Es de cuadrado integrable por [(Gradiente)](#eq-07-12) y la finitud de las filas y el plazo.

Multiplicamos por $\Phi(g)$ y tomamos esperanza. La martingala no contribuye. Se cumple $Y(A+k,t_k)-Y(A,0)=Z_a(t_k)-Z_b(t_k)$. Así, tras dividir por $T$, la suma de la izquierda y el error al sustituir $Y(A+k,t_k)$ por $Y(A,0)$ cuestan en conjunto $\le C\ell^\Theta\|\Phi(g)\|_2$. El factor de $Y(A,0)$ es $\ell/T=c$.

En la integral sustituimos $\Phi(g)$ por $\Phi(g(t))$. La segunda norma de la diferencia es $\le C\ell^\Theta\sum_i L_i$. Por [(Actividad-intervalo)](#eq-28-07), el factor $X(A+q(t),t)$ tiene segunda norma $\le C_\epsilon\ell^{1/2+\epsilon}$. Después del cambio la esperanza del producto no depende de $t$, por invariancia ante constantes y estacionariedad espacial y temporal de los gradientes. Cauchy–Schwarz da [(Transporte)](#eq-29-02). Sólo se usaron normas en instantes deterministas.

<a id="sec-29-37"></a>

#### 28.2. Sustitución contra funciones del perfil

Con centros izquierdos enteros $a_i$ que pueden repetirse, $1\le i\le m$, y escala $n\ge1$, ponemos

<a id="eq-29-05"></a>

$$
 A_i=(a_i,a_i+\ell]\cap\mathbb Z,\qquad
 Q_i=\frac{1}{\ell\sqrt n}\sum_{k\in A_i}(h_k+rk),\qquad
 T_i=-\frac{\sqrt n}{\ell}Y(A_i).
\tag{28.5 · Ventanas}
$$

El ancla para las alturas puede fijarse al comenzar la evolución. Sea $\phi\in C_b^2(\mathbb R^m)$ invariante por traslación común. Escribimos $C_0=\|\phi\|_\infty$, $C_1=\sum_i\|\partial_i\phi\|_\infty$ y $C_2=\sum_{i,j}\|\partial_{ij}\phi\|_\infty$. Para cada $\epsilon>0$ y cualquier $A$ de longitud $\ell$ se cumple

<a id="eq-29-06"></a>

$$
   \left|\mathbb E[(X(A)-cY(A))\phi(Q)]\right|
     \le C_\epsilon\left(\ell^\Theta C_0+
        \frac{\ell^{\Theta+1/2+\epsilon}}{\sqrt n}C_1\right).
\tag{28.6 · Sustitución}
$$

Es [(Transporte)](#eq-29-02) porque al sumar los costos en todas las filas cada media $Q_i$ aporta a lo sumo $\|\partial_i\phi\|_\infty/\sqrt n$.

<a id="sec-29-56"></a>

#### 28.3. Flujo antisimétrico entre ventanas

Para $a,b\in\mathbb Z$ distintos introducimos las variables del ambiente ordinario

<a id="eq-29-07"></a>

$$
 \mathcal I_{ab}=\int_{-\infty}^0\sum_k I_{ab}^\circ(u,k)\,du,\qquad
 \mathcal A_{ij}=\frac1{\ell^2}\sum_{a\in A_i,\ b\in A_j}
                         \operatorname{sgn}(b-a)\mathcal I_{ab},
\tag{28.7}
$$

con $\mathcal I_{aa}=0$. Existen en primera norma por [(Masas)](#eq-17-12). Las letras caligráficas $\mathcal D_{ab}$ y $\mathcal U_{ab}$ designarán la misma integración de $D$ y $B$, respectivamente, con la pareja ordenada y valor diagonal cero. Por [(Mitad)](#eq-17-02), $\mathcal I=\mathcal D+\mathcal U/2$.

Se tiene

<a id="eq-29-08"></a>

$$
 \begin{aligned}
 c\,\mathbb E[T_i\phi(Q)]
     &=\sum_{j'=1}^m\mathbb E[\mathcal A_{ij'}\,\partial_{j'}\phi(Q)]
                   +\mathcal R_i,\\
 |\mathcal R_i|&\le C_\epsilon\left(
  \sqrt n\,\ell^{\Theta-1} C_0+
  (\ell^{\Theta-1/2+\epsilon}+\ell^{-1})C_1+
  n^{-1/2}C_2\right).
 \end{aligned}
\tag{28.8 · Campo-finito}
$$

En efecto aplicamos [(Sustitución)](#eq-29-06) y luego [(Flujo)](#eq-17-06) a $\phi(Q)$ en cada $a\in A_i$ con multiplicador $-\sqrt n/\ell$. Para el término terminal a sitio $a$ reemplazar la integral de $\phi(Q)$ al subir la altura por $f_a\phi(Q)$ cuesta en media a lo sumo $\mathbb E[f_a^2] C_1/(2\ell\sqrt n)$. Los costos de segundo orden en [(Flujo)](#eq-17-06), sumando en ambas coordenadas de alturas, son a lo sumo $C C_2/n$, pues cada derivación de $Q_{j'}$ suma $1/\sqrt n$ en las filas. El término de primer orden lleva para cada $b\in A_{j'}$ el factor $1/(\ell\sqrt n)$. El signo cambia de $\operatorname{sgn}(a-b)$ a $\operatorname{sgn}(b-a)$, dando la fórmula. Todas las constantes son independientes del número de filas y de las repeticiones.

En particular a $\delta>0$ fijo y $\ell=\lfloor\delta n\rfloor$, para $0<\epsilon<1/2-\Theta$ y costos fijos el error tiende a cero. Si $a_i=\lfloor nx_i\rfloor$ y [(Perfil)](#eq-16-07) converge en ley a $X$, entonces, restando a todas las medias el ancla $h_0/\sqrt n$, las parejas $(Q_i,T_i)$ convergen conjuntamente a

<a id="eq-29-09"></a>

$$
 Q_\delta(x_i)=\frac1\delta\int_{x_i}^{x_i+\delta}X(u)\,du,\qquad
 Q_\delta'(x_i)=\frac{X(x_i+\delta)-X(x_i)}{\delta}.
\tag{28.9 · Perfil-promediado}
$$

Se usan sumas de Riemann en compactos de perfiles continuos y la identidad de los dos extremos para $T_i$. Para cada $\delta$ fijo hay integrabilidad uniforme por [(Difusivo)](#eq-16-01). En el miembro derecho de [(Campo-finito)](#eq-29-08), en cambio, el peso $\mathcal A$ y el perfil se calculan en el mismo ambiente. Se deberá controlar su dependencia.

<!-- prueba/30_maximos.md -->

<a id="cap-30"></a>

### 29. Pocas celdas cerca del máximo

Sea $X$ cualquier límite en ley de [(Perfil)](#eq-16-07), con $n\to\infty$ y pendientes en un compacto interior, siempre en la ley ordinaria. Para $N>0$ pongamos

<a id="eq-30-01"></a>

$$
 U(x)=\max_{x\le s\le x+1}X(s),\qquad
 M=\max_{[0,N+1]}X,\qquad Z_N=\int_0^N e^{U(x)-M}\,dx .
\tag{29.1}
$$

Probaremos sin suponer incrementos independientes que

<a id="eq-30-02"></a>

$$
                   \mathbb P\{Z_N\le48\}\ \ge\ 1/12 .
\tag{29.2 · Pocos}
$$

En el mismo suceso a lo sumo $C e^h$ celdas unitarias enteras tocan el conjunto $\{s\in[0,N+1]:X(s)\ge M-h\}$, para cada $h\ge0$. Nos interesará que el costo de obtener este suceso sea uniforme en $N$. El cálculo se hará en coordenadas finitas antes de pasar al límite de los pesos.

<a id="sec-30-15"></a>

#### 29.1. El orden de tres contactos

Para destinos $a<b<e$ en un fondo de [(Datos-arista)](#eq-09-03), se tiene

<a id="eq-30-03"></a>

$$
                D_{ab}+D_{be}\ge D_{ae},\qquad
                I_{ab}+I_{be}\ge I_{ae}.
\tag{29.3 · Triángulo}
$$

Escribamos $l=i+1$ para la fila vecina de la inserción, $Z_k=h_k^l$, $W_k=X_k+d_k$. Podemos suponer $X_a>0$ y $d_e>d_a$, pues de otro modo los dos miembros derechos se anulan. Entonces

<a id="eq-30-04"></a>

$$
       X_a=L_a-Z_a,\qquad W_e=R_e-Z_e,\qquad
       X_b\ge X_a\quad\text{o bien}\quad W_b\ge W_e .
\tag{29.4}
$$

En efecto, elijamos un origen del máximo $Z_b$ en el corte tras insertar sólo en $l$. Si es $\le i$, su camino a $b$ se cruza con el que realiza $L_a$ desde $i$. El intercambio y la comparación con el mismo origen en $Z_a$ dan $L_b-Z_b\ge L_a-Z_a$. Si es $\ge l$, se cruza con el camino de $R_e$ desde $l$ y se obtiene $R_b-Z_b\ge R_e-Z_e$. Se permite que coincidan los orígenes y en cada cruce sólo se usan premios con acceso.

Escribamos $r_0=d_e-d_a>0$, $s_0=d_b-d_a$. Para $0\le z<r_0$ el integrando de $ae$ es $\min(X_a,X_e+z)$. Cuando $z<r_0-s_0$ lo domina el de $be$ en $z$, ya que $X_b\ge X_a$ o $X_b\ge X_e+r_0-s_0$. Cuando $z\ge r_0-s_0$ lo domina el de $ab$ en $z'=z-r_0+s_0\in[0,s_0)$ por la misma alternativa. La traslación conserva enteros. Así se comprueban tanto las sumas como las integrales. La desigualdad para $D$ se conserva al integrar en el ambiente fijo y obtener $\mathcal D$.

<a id="sec-30-32"></a>

#### 29.2. Dos niveles de promedios

Pasando si es preciso a una subsucesión, las pendientes convergen, y denotamos por $c_*,j_*$ los límites de $c,j$. Tomemos $\alpha,\beta>0$, $0<\delta<1$, $\ell=\lfloor\delta n\rfloor$, y

<a id="eq-30-05"></a>

$$
                  g(t)=\max(-1,\min(1,t/2)).
\tag{29.5}
$$

Fijemos un entero $m\ge1$. Los centros $x$ son los múltiplos no negativos de $1/m$ en $[0,N]$. Los desplazamientos $u$ son $0,1/m,\ldots,(m-1)/m$. Para cada posición $s=x+u$ usamos $Q_s,T_s,A_s$ de [(Ventanas)](#eq-29-05) con $a_s=\lfloor ns\rfloor$, una sola coordenada por posición distinta. Ponemos

<a id="eq-30-06"></a>

$$
 \begin{aligned}
 F_x&=\alpha^{-1}\log\left(\frac1m\sum_{u}e^{\alpha Q_{x+u}}\right),&
 w_x(s)&=\frac1m\mathbf1_{\{s-x\text{ es un desplazamiento}\}}\,
                                  e^{\alpha(Q_s-F_x)},\\
 p_x&=\frac{e^{\beta F_x}}{\sum_y e^{\beta F_y}},&
 V_x&=\sum_y p_y g(x-y).
 \end{aligned}
\tag{29.6}
$$

Los pesos $p_x,w_x(s)$ son probabilidades, suaves e invariantes por constantes en las alturas $Q$, con derivadas acotadas de todo orden fijo a malla fija. En particular $\partial_s F_x=w_x(s)$, donde $\partial_s$ denota la derivada respecto de $Q_s$.

Con $\overline{\mathcal A}_{xy}=\sum_{s,t}w_x(s)w_y(t)\mathcal A_{st}$ se obtiene

<a id="eq-30-07"></a>

$$
 \begin{aligned}
 c\,\mathbb E\sum_{x,s} p_xV_x w_x(s) T_s
 &=\beta\,\mathbb E\sum_{x,y}p_xp_y\overline{\mathcal A}_{xy}
                                  [g(x-y)-2V_x]+o(1)\\
 &=\frac{\beta}{3}\,\mathbb E\sum_{x,y,z}p_xp_yp_z
       J_{\overline{\mathcal A}}(x,y,z)\,G(x,y,z)+o(1).
 \end{aligned}
\tag{29.7 · Ciclo-finito}
$$

Aquí $J_H(x,y,z)=H_{xy}+H_{yz}+H_{zx}$ para una matriz antisimétrica y $G=g(x-y)+g(y-z)+g(z-x)$. El límite es $n\to\infty$ con $m,N,\alpha,\beta,\delta$ fijos.

Para verificarlo aplicamos [(Campo-finito)](#eq-29-08) con $0<\epsilon<1/2-\Theta$ al test $p_xV_xw_x(s)$ y sumamos. Al derivar $w_x(s)$ aparecen una diagonal y un producto simétrico en $s,t$, ambos nulos al sumar contra $\mathcal A$. Además

<a id="eq-30-08"></a>

$$
 \partial_t(p_xV_x)=
 \beta p_x\left(V_xw_x(t)+
              \sum_y p_y[g(x-y)-2V_x]w_y(t)\right).
\tag{29.8}
$$

De nuevo se anula el producto de dos pesos de $x$. Para la segunda igualdad introducimos la tercera muestra $z$. Antisimetrizar $g(x-y)-2g(x-z)$ en $x,y$ produce $G$ y se promedian después las permutaciones cíclicas.

<a id="sec-30-71"></a>

#### 29.3. El signo antes de pasar al límite

En este último miembro podemos sustituir $\mathcal U_{ab}$ por $j$ fuera de la diagonal a costo $o(1)$ en la esperanza completa. Tras desarrollar los pesos, el factor de cada pareja está formado por productos de $p,w$ con costos de primera derivada en $Q$ acotados a malla fija. La suma de los costos en alturas es por tanto a lo sumo $C_{m,N,\alpha,\beta}/\sqrt n$. Aplicamos [(Unidad)](#eq-17-09) en cada pareja. Las sumas de filas vienen divididas por $\ell^2$ y hay una cantidad fija de ventanas. La parte $\mathcal D$ se conserva sin cambio.

La matriz resultante tiene entradas

<a id="eq-30-09"></a>

$$
 \widehat{\mathcal A}_{xy}=\sum_{a,b} P_x(a)P_y(b)H_{ab},\qquad
 P_x(a)=\sum_s w_x(s)\frac{\mathbf1_{\{a\in A_s\}}}{\ell},
 \quad H_{ab}=\operatorname{sgn}(b-a)(\mathcal D_{ab}+j/2).
\tag{29.9}
$$

Así $J_H$ es alternante, nulo en coincidencias y $\ge j/2$ en ternas estrictamente crecientes por [(Triángulo)](#eq-30-03).

El producto $J_{\widehat{\mathcal A}}G$ es simétrico y vale cero en coincidencias. Para $x<y<z$ tenemos $G\le0$ por subaditividad en los positivos. Vale cero si $z-x\le2$ y $-1$ si ambos huecos consecutivos son al menos dos. Si $z-x>2$, los soportes de $P_x$ y $P_z$ son disjuntos y están ordenados. En efecto $s\le x+1$ y $\ell\le\delta n$ dan $\lfloor ns\rfloor+\ell\le\lfloor nz\rfloor$.

La matriz $P$ tiene menores ordenados de tamaño dos no negativos. Es el producto de dos matrices con esa propiedad. Para $w_x(s)$ se eliminan factores positivos por fila y columna y quedan indicadores de intervalos de malla con extremos no decrecientes. La segunda matriz, indexada por $s,a$, tiene este mismo tipo de indicadores. Dos accesos cruzados en cualquiera de ellas implican los dos directos. En el producto, cada menor de tamaño dos es la suma sobre dos índices intermedios ordenados de los productos de los dos menores correspondientes.

Para $a<b<e$, el menor de $P$ en filas $x,y,z$ y columnas $a,b,e$ es también no negativo cuando $z-x>2$. Si ambas filas extremas son no nulas en esas columnas, al menos una de ellas tiene sólo una entrada positiva por disjunción. Si la primera fila sólo es positiva en la segunda columna, los menores de tamaño dos con esa fila y las dos primeras columnas obligan a que la primera columna sea nula. El mismo argumento se aplica a cualquier columna precedente y simétricamente para la última fila. Queda expandir por una esquina diagonal y aplicar el signo de los menores de tamaño dos.

Al promediar $J_H$ con tres muestras independientes de las filas de $P$ dado el ambiente y ordenar los índices,

<a id="eq-30-10"></a>

$$
 J_{\widehat{\mathcal A}}(x,y,z)
      =\sum_{a<b<e}J_H(a,b,e)\,
                   \det(P_{(x,y,z),(a,b,e)})\ge0
                        \qquad(x<y<z,\ z-x>2).
\tag{29.10}
$$

Si ambos huecos son al menos dos, las tres muestras están ya en orden estricto y la cota inferior sube a $j/2$. Así el segundo miembro de [(Ciclo-finito)](#eq-30-07) es a lo sumo $-\beta j P_3/6+o(1)$, donde $P_3$ es la probabilidad, promediada sobre el ambiente, de que tres muestras independientes de $p$ dado el ambiente estén a distancias mutuas de al menos dos. En ningún paso se ha supuesto un signo general para menores de tamaño tres.

<a id="sec-30-98"></a>

#### 29.4. Integración en las posiciones de los centros

Pasamos primero $n\to\infty$ por [(Perfil-promediado)](#eq-29-09) en el primer miembro y en $P_3$. A continuación $m\to\infty$ con $\delta,\alpha,\beta,N$ fijos. Ahora escribimos

<a id="eq-30-11"></a>

$$
 \begin{aligned}
 F(x)&=\alpha^{-1}\log\int_0^1 e^{\alpha Q_\delta(x+u)}\,du,\\
 p(x)&=\frac{e^{\beta F(x)}}{\int_0^N e^{\beta F(y)}\,dy},\qquad
 V(x)=\int_0^N p(y)g(x-y)\,dy .
 \end{aligned}
\tag{29.11}
$$

En el primer miembro las sumas en $s$ promedian la derivada de $Q_\delta$ y convergen a $F'(x)$ uniformemente en los centros por continuidad. El integrando aleatorio tras sumar se acota en módulo por el supremo de $|Q_\delta'|$, integrable por [(Difusivo)](#eq-16-01). Para las probabilidades las fronteras de distancia dos tienen medida de Lebesgue cero. Por tanto, llamando $P_3$ a la nueva probabilidad y $P_2$ a la probabilidad promediada de distancia menor que dos entre las dos primeras muestras,

<a id="eq-30-12"></a>

$$
       c_*\mathbb E\int_0^N p(x)V(x)F'(x)\,dx
                    \le -\frac{\beta j_*}6 P_3 .
\tag{29.12}
$$

Como $p'=\beta F'p$, por partes en $x$ aparece el borde $(p(N)V(N)-p(0)V(0))/\beta\ge0$ y se sustrae $\int_0^N p V'/\beta$, de media $P_2/(2\beta)$. Usando $P_3\ge1-3P_2$ se deduce

<a id="eq-30-13"></a>

$$
        -\frac{c_*}{2\beta}P_2\le-\frac{\beta j_*}{6}P_3,
        \qquad P_2\ge(3+3c_*/(\beta^2 j_*))^{-1}.
\tag{29.13 · Concentración}
$$

Tomamos $\beta=1$, mandamos $\delta\downarrow0$ y luego $\alpha\to\infty$. A $N$ fijo, por continuidad uniforme, $F$ converge en estos pasos al máximo de ventana $U$. En el último paso se puede integrar a distancia pequeña de un maximizador usando el mismo módulo de continuidad para todos los centros. Las probabilidades condicionales están acotadas por uno. Así para la densidad $e^{U-M}/Z_N$ subsiste $P_2\ge1/6$ pues $0<c_*<1\le j_*$. Dado el perfil la probabilidad de cercanía no supera $\min(1,4/Z_N)$. Sobre $Z_N>48$ es a lo sumo $1/12$, lo que prueba [(Pocos)](#eq-30-02).

Por último, aparte de una cantidad acotada de celdas de borde, en cada celda relevante se puede elegir $s\in[1,N]$ con $X(s)\ge M-h$. Cada $[s-1,s]$ contribuye al menos $e^{-h}$ a $Z_N$, y se cubre cada centro a lo sumo tres veces al considerar esas elecciones. Esto da la cuenta de celdas, también si $N<1$ por el borde.

<!-- prueba/31_positivos.md -->

<a id="cap-31"></a>

### 30. Una ganancia con probabilidad uniforme

Para una pareja con inicio cero y llegada $m$ a tiempo $T>0$ abreviamos $\mathcal H_T(0,m)=H_{0,T}(0,m)+rm-jT$. Se mantiene el valor $-\infty$ sin acceso. En cualquier compacto de precios interiores existen $\zeta,p>0$, $A<\infty$ y $T_0$ tales que, para $T\ge T_0$, hay un entero **determinista** $m$ con

<a id="eq-31-01"></a>

$$
      |m-cT|\le A R_T,\qquad
      \mathbb P\{\mathcal H_T(0,m)\ge\zeta B_T\}\ge p .
\tag{30.1 · Subir}
$$

A esta altura del argumento siguen sin identificarse la distribución límite del perfil y la del campo.

<a id="sec-31-11"></a>

#### 30.1. Una losa con techo supuesto

Si falla la afirmación existe una sucesión $T\to\infty$ y de pendientes en el compacto para la cual falla con $A\to\infty$, $\zeta=p\downarrow0$. Extraemos una subsucesión de pendientes convergentes y escribimos $c_*,j_*$ para los límites de las velocidades y las tasas. Usamos en cada miembro de la sucesión $B=B_T$ y $R=R_T=B^2$ a la pendiente correspondiente. El perfil inicial de equilibrio ordinario, centrado y anclado en cero, se divide por $B$ en escala espacial $R$, con interpolación lineal. Por [(Perfil)](#eq-16-07) podemos extraer un límite $X$ en la topología uniforme local. En efecto pasar de la parte entera de $R$ a $R$ cambia los dos factores por cocientes tendientes a uno. Por [(Interpolación-propia)](#eq-26-04) extraemos conjuntamente un campo límite continuo $L(x,y)$ de [(Campo-propio)](#eq-26-01) entre las épocas cero y uno, independiente de $X$. Por traslación de filas y el fallo supuesto, en cada $(x,y)$ racional el crudo sólo puede tener límite no positivo. El acceso en compactos, la aproximación por interpolación y la continuidad dan

<a id="eq-31-02"></a>

$$
                       L(x,y)\le0\qquad\text{para todos }x,y
\tag{30.2 · Techo-supuesto}
$$

casi seguramente. En efecto, cualquier premio positivo en un punto fijo con probabilidad positiva en el límite daría esa probabilidad, disminuida por un factor fijo, para superar un umbral fijo positivo en las unidades $B$.

La ley de $L$ es invariante por traslación común y por el cambio

<a id="eq-31-03"></a>

$$
                        (x,y)\longmapsto(-y,-x) .
\tag{30.3 · Reflexión}
$$

Para la primera invariancia usamos la geometría posterior a [(Interpolación-propia)](#eq-26-04). Para la segunda aplicamos [(Lista-reflejada)](#eq-23-11) seguida de traslación por $\lfloor cT\rfloor$ en los mismos relojes reflejados para cualquier lista finita de parejas. El avance es asintótico a $cT$ en el sentido de cociente. Las dos posiciones transformadas son las pedidas salvo errores de fila acotados, y al tomar el máximo de vecinos la diferencia adicional de precio es $O(1/B)$. El error desaparece por [(Cuatro)](#eq-26-02). En particular la reflexión no exige simetría exacta de una sola pareja discreta.

La ley es también asociada. Para listas finitas de premios y funciones continuas acotadas crecientes se pasa al límite desde los crudos con piso, crecientes al añadir marcas. Se aplica la asociación de Poisson, primero en recintos finitos como en [(Inserción)](#eq-01-15) y luego por agotamiento de los conos. Esto da también asociación para eventos decrecientes que exigen $L\le u$ en conjuntos dados. Se aproxima primero la condición en listas finitas con funciones continuas decrecientes y se pasa a sucesiones densas por continuidad. Se admite en particular la intersección de una cantidad finita de tales eventos, cada uno en un conjunto no acotado.

Para $i,k$ enteros se tiene

<a id="eq-31-04"></a>

$$
     \mathbb P\left\{\sup_{[i,i+1]\times[k,k+1]} L>-d_0|k-i|\right\}
                                    \le C e^{-d_1|k-i|}.
\tag{30.4 · Losa-lineal}
$$

En efecto a $i,k$ fijos en las unidades $R$ se tiene oscilación transversal al menos $|k-i|-3$ para todas esas parejas. Se aplica [(Exceso-total)](#eq-25-01) a las celdas que cubren los inicios tras redondear, tomando $d_0$ menor que la mitad del coeficiente de oscilación. Se pasa al límite en el abierto del supremo y se aumenta $C$ para distancias acotadas. Las constantes finales no dependen de los índices.

<a id="sec-31-37"></a>

#### 30.2. Una entrada estacionaria en el límite

El perfil $X$ tiene incrementos estacionarios centrados con

<a id="eq-31-05"></a>

$$
 \left\|\sup_{|x|\le D}|X(x)|\right\|_q\le C_q\sqrt D\quad(D>0),\qquad
 X(x)\ \ge_{\rm cx}\ \sqrt{j_*|x|/c_*}\,\mathcal N,\quad
 \mathcal N\sim N(0,1).
\tag{30.5 · Piso-límite}
$$

Para la estacionariedad se traslada y reancla en la malla, usando ajuste para la fracción de una fila. La cota se sigue de [(Difusivo)](#eq-16-01), aplicado también a sufijos. Para el orden convexo en tests convexos Lipschitz tomemos $l=\lfloor |x|R\rfloor$, $x\ne0$. La variable en la malla tiene la ley de $\pm(S_l-rl)/B$, con signo negativo para $x>0$. Se usa [(Viaje)](#eq-13-06) y [(Poisson-cx)](#eq-03-18) a tiempo $l/c$ con el signo correspondiente, y el límite central normal para la Poisson centrada, con integrabilidad uniforme. Así en particular $X(1)$ tiene soporte superior no acotado y $\mathbb E X(\pm l)^+\ge d\sqrt l$ para $l>0$.

Se tiene, como igualdad de leyes de procesos en la segunda afirmación,

<a id="eq-31-06"></a>

$$
           Y(y)=\max_x\{X(x)+L(x,y)\},\qquad
           Y-Y(0)\ \stackrel{\rm ley}= X,\qquad
           \mathbb E Y(0)=0.
\tag{30.6 · Invariante-losa}
$$

Por [(Losa-lineal)](#eq-31-04), sumando en celdas, y [(Piso-límite)](#eq-31-05) con Markov a orden alto en anillos diádicos, la expresión dentro del máximo tiende a $-\infty$ cuando $|x|\to\infty$ uniformemente para $y$ en compactos, casi seguramente. Esto da existencia y continuidad. En el proceso de tamaño $T$ y hacia $k=\lfloor cT+Ry\rfloor$ el valor

<a id="eq-31-07"></a>

$$
                \frac{h_k(T)-h_0(0)+rk-jT}{B}
\tag{30.7}
$$

es exactamente el máximo correspondiente en las filas enteras con los premios crudos. Para una lista finita de llegadas se puede imponer $|x|\le D$ con probabilidad de error que se anula al crecer $D$, por la localización de [(Tránsito-propio)](#eq-22-06). A $D$ fijo el paso al límite de los máximos vale por acceso, continuidad, densidad de la malla y [(Interpolación-propia)](#eq-26-04).

En $y=0$ el valor tiene media cero y segunda norma acotada por [(Tránsito-propio)](#eq-22-06). Restándolo, las diferencias tienen la ley del perfil inicial a redondeos de una fila, por equilibrio y traslación. Esto da las afirmaciones por continuidad de los límites.

<a id="sec-31-62"></a>

#### 30.3. Una pérdida simultánea

Con probabilidad positiva $\sup_y L(0,y)<0$. De lo contrario por [(Techo-supuesto)](#eq-31-02) y [(Reflexión)](#eq-31-03) se tendría $\max_x L(x,0)=0$ casi seguramente. Tomemos el menor maximizador $x_*$, medible por continuidad y localización, con momentos de todo orden por [(Losa-lineal)](#eq-31-04). Dado $L$, la media de $X(x_*)$ es cero, y la integrabilidad se sigue de [(Piso-límite)](#eq-31-05). Por [(Invariante-losa)](#eq-31-06), $Y(0)\ge X(x_*)$ con igualdad de medias obliga a igualdad casi segura. La opción $x_*+1$ da

<a id="eq-31-08"></a>

$$
             X(x_*+1)-X(x_*)\le -L(x_*+1,0),
\tag{30.8}
$$

imposible pues condicionalmente en $L$ el lado izquierdo tiene la ley de $X(1)$ y el derecho es una constante finita.

Por [(Losa-lineal)](#eq-31-04), $\sup_y L(x,y)$ es una función continua de $x$ casi seguramente, por el mismo argumento de restricción a compactos usado para $Y$. Por tanto existen $h,r_0>0$ tales que con probabilidad positiva el supremo es $\le-h$ para todo $x\in[-r_0,r_0]$. Cubrimos una celda unitaria por trasladados de este intervalo y usamos la asociación de eventos decrecientes y la invariancia por traslación. Existe $\varepsilon>0$ tal que

<a id="eq-31-09"></a>

$$
           \mathbb P\{\sup_{x\in[i,i+1],\ y\in\mathbb R}
                               L(x,y)\le-h\}\ \ge\ \varepsilon
                  \qquad(i\in\mathbb Z).
\tag{30.9 · Perder}
$$

Aquí se permiten constantes dependientes de la ley límite.

Sea $M_D=\max_{[0,D]}X$ para $D\ge2$ entero. Por [(Pocos)](#eq-30-02) con $N=D-1$, con probabilidad al menos $1/12$ hay a lo sumo $k_h$ celdas enteras que tocan $\{X\ge M_D-h\}$ dentro de ese intervalo, con $k_h$ fijo. Dado $X$ en este suceso, por independencia de la losa y asociación, con probabilidad al menos $\varepsilon^{k_h}$ se pierde $h$ desde todas esas celdas. Denotemos por $E_D$ el suceso conjunto, de probabilidad al menos $\varepsilon^{k_h}/12$. Por [(Techo-supuesto)](#eq-31-02),

<a id="eq-31-10"></a>

$$
      \max_{x,y\in[0,D]}\{X(x)+L(x,y)\}\le M_D-h\mathbf1_{E_D}.
\tag{30.10 · Pérdida-interior}
$$

<a id="sec-31-85"></a>

#### 30.4. Los inicios exteriores

Bajo traslación entera con reanclaje la ley de $X$ es mezclante. Tomemos dos funciones cilíndricas Lipschitz acotadas del perfil anclado en un intervalo simétrico fijo, aplicadas en cero y en $m$ con reanclaje local. A escala $R$ entera la primera es función de $O(R)$ gradientes de Lipschitz $O(1/\sqrt R)$ en norma de suma. Para $m$ suficientemente grande la segunda depende de gradientes a distancia al menos $mR/2$ del origen, pues todos los incrementos son locales a su ventana. Pasando [(Mezcla)](#eq-28-03) al límite, la covarianza es $O(m^{-1/2})$. Se puede usar aquí la malla con la parte entera de $R$ y los dos anclajes exactos. Se pasa a todas las funciones de segunda norma por densidad, dado que las evaluaciones racionales generan la sigma álgebra. En particular todo suceso invariante tiene probabilidad cero o uno.

La finitud del supremo de $X$ en el semieje derecho es invariante y no puede tener probabilidad uno. En efecto por [(Piso-límite)](#eq-31-05) y Cauchy–Schwarz, $\mathbb P\{X(D)>d\sqrt D/2\}$ está acotada inferiormente por una constante positiva. Lo mismo vale en el semieje izquierdo. Por tanto $G_-=M_D-X(0)$ y $G_+=M_D-X(D)$ tienden a infinito en probabilidad, el segundo por estacionariedad de los incrementos.

Consideremos los supremos

<a id="eq-31-11"></a>

$$
 \begin{aligned}
 U_-&=\sup_{x\le0,\ y\ge0}\{X(x)-X(0)+L(x,y)\},\\
 U_{+,D}&=\sup_{x\ge D,\ y\le D}\{X(x)-X(D)+L(x,y)\}.
 \end{aligned}
\tag{30.11}
$$

Sus leyes no dependen de $D$ y sus partes positivas son integrables. Para cada uno hay $O(1+k)$ pares de celdas de distancia de índices $k$. En cada par la oscilación espacial desde el borde es de norma $q$ a lo sumo $C_q\sqrt{1+k}$. En el éxito de [(Losa-lineal)](#eq-31-04) se descuenta $d_0k$, de modo que el exceso positivo tiene media $O_q(k^{1-q/2})$ para $k\ge1$. En el fallo se usa [(Techo-supuesto)](#eq-31-02), Cauchy–Schwarz y la cota exponencial de la probabilidad. Se suma a $q>6$.

Ahora $(U_-+h-G_-)^+$ y $(U_{+,D}+h-G_+)^+$ tienden a cero en probabilidad y son uniformemente integrables por las leyes fijas que los mayoran. Su suma acota la corrección positiva a [(Pérdida-interior)](#eq-31-10) al liberar los inicios. Resulta

<a id="eq-31-12"></a>

$$
       \mathbb E\max_{[0,D]}Y
          \le\mathbb E M_D-h\varepsilon^{k_h}/12+o(1).
\tag{30.12}
$$

Esto contradice la igualdad de ambas medias de máximos dada por [(Invariante-losa)](#eq-31-06), y prueba [(Subir)](#eq-31-01).

<!-- prueba/32_derecha.md -->

<a id="cap-32"></a>

### 31. Desviaciones por la derecha en las unidades del reloj

Sea $D\ge1$ fijo. Para los precios de un compacto interior, $T$ suficientemente grande y $n$ entero con $|n-cT|\le D R_T$, existen constantes $a_0,d,C>0$ tales que para $B_T\le x\le a_0 T$,

<a id="eq-32-01"></a>

$$
      e^{-C N_T(x)}\le
       \mathbb P\{\mathcal H_T(0,n)\ge x\}\le e^{-d N_T(x)} .
\tag{31.1 · Derecha}
$$

Para definir la tasa se toma $b\in[1/h_0,B_T]$ dado por

<a id="eq-32-02"></a>

$$
            x=T\,w_{1/b}(r)/b,\qquad
            N_T(x)=T/t_r(b)=x/b .
\tag{31.2 · Tasa-propia}
$$

Existe y es único por [(Inversas)](#eq-06-25), continuidad y monotonía estricta. Se toma $a_0$ pequeño usando el mínimo positivo de $w_{h_0}$ en el compacto. Se tiene $N_T(B_T)=1$. Para $\lambda\ge1$ con ambos argumentos en el dominio y cierto $\omega>0$,

<a id="eq-32-03"></a>

$$
          d_1\lambda^{1+\omega}\le
             N_T(\lambda x)/N_T(x)\le C_1\lambda^{2-\omega}.
\tag{31.3 · Cociente-tasa}
$$

En efecto, si $b'$ corresponde al umbral mayor, [(Radios)](#eq-22-01) da $d_2(b/b')^{1+\alpha}\le\lambda\le C_2(b/b')^{1+\beta}$. La tasa se multiplica por $\lambda b/b'$. Se puede tomar $\omega=\min(1/(1+\beta),\alpha/(1+\alpha))$.

<a id="sec-32-23"></a>

#### 31.1. Compensar el desplazamiento de los éxitos

Existen $L\ge1,q_0,s_0$ fijos tales que, para $q\ge q_0$ entero con $s=T/((1+L)q)\ge s_0$,

<a id="eq-32-04"></a>

$$
      \mathbb P\{\mathcal H_T(0,n)\ge(\zeta/2)q B_s\}\ge p^q/2
\tag{31.4 · Concatenar}
$$

con los parámetros de [(Subir)](#eq-31-01). En efecto pedimos $q$ éxitos en las primeras $q$ losas de largo $s$, avanzando el mismo número determinista $m$ de filas cada vez. El desplazamiento $k=n-qm$ en la última losa, de largo $t=Lqs$, satisface

<a id="eq-32-05"></a>

$$
      |k-ct|\le A q R_s+D R_T\le (A+1)q R_s
\tag{31.5}
$$

para $q$ grande según $L,D$, pues $R_T/R_s\le C((1+L)q)^{2\Theta}$ con $2\Theta<1$.

Fijemos $\epsilon\in(0,1)$ tan pequeño que $\epsilon(A+1)\le\zeta/4$. Elegimos $L$ grande. Entonces $v'(z)=k/t$ para algún $|z-r|\le\epsilon/B_s$. En efecto la desviación de velocidad es $\le(A+1)w_{1/B_s}(r)/L$ y por [(Cambiar-precio)](#eq-22-02) y [(Radios)](#eq-22-01) cada extremo de la ventana de pendientes cubre al menos $d_3\epsilon^\beta w_{1/B_s}(r)$ en velocidad. En particular para $s$ suficientemente grande el desplazamiento es positivo y la dirección está en un compacto interior ampliado.

Al volver de $z$ a $r$ para una trayectoria de ese avance se tiene exactamente

<a id="eq-32-06"></a>

$$
   Z_r=Z_z-(z-r)(k-ct)+t\{v(z)-j-c(z-r)\}
         \ \ge\ Z_z-(\zeta/4)q B_s.
\tag{31.6}
$$

La llave tiene signo favorable por convexidad. El costo de la corrección usa toda la desviación de avance, incluido $n-cT$.

Por [(Puentes)](#eq-23-08), la primera norma del premio centrado con piso a precio $z$ es a lo sumo

<a id="eq-32-07"></a>

$$
          C B_t(z)\le C'(Lq)^\Theta B_s(z)
                   \le C''(Lq)^\Theta B_s
\tag{31.7}
$$

por [(Reloj)](#eq-22-05) y la comparación de centros a escala $s$. Por Markov y descontando el fallo de acceso, con probabilidad al menos $1/2$ hay una conexión de precio $Z_z\ge-(\zeta/4)q B_s$. Se eligen primero $\epsilon,L$, luego $q_0$ y finalmente $s_0$. La última losa es independiente de los ensayos anteriores. La suma de los precios da [(Concatenar)](#eq-32-04).

Ahora tomamos $q=\lceil C_*N_T(x)\rceil$ con $C_*$ grande fijo. Como $s=t_r(b)N_T(x)/((1+L)q)$, por [(Reloj)](#eq-22-05),

<a id="eq-32-08"></a>

$$
               qB_s\ge d_4 C_*^{1-\Theta}(1+L)^{-\Theta}x
\tag{31.8}
$$

si $s\ge s_0$. Se fija $C_*\ge q_0$ para superar el nivel y después se disminuye $a_0$ para asegurar $s\ge s_0$. En efecto $b$ se hace uniformemente tan grande como se quiera reduciendo $a_0$, por el mínimo de $w_{1/b_0}$ a cada $b_0$ fijo. Como $q\le 2 C_* N_T(x)$ se obtiene la cota inferior de [(Derecha)](#eq-32-01).

<a id="sec-32-57"></a>

#### 31.2. Estimación uniforme con extremos libres y varianza

La probabilidad de que exista **alguna** trayectoria de duración completa $T$ con $Z_r\ge x$, con la sola restricción de tocar una celda transversal determinista de ancho $R_T$ en algún momento de la losa, es a lo sumo

<a id="eq-32-09"></a>

$$
                          C e^{-d N_T(x)} .
\tag{31.9 · Derecha-libre}
$$

En efecto en [(Multiescala)](#eq-25-06) se toma $b'=C' b$ con $C'$ fijo suficientemente grande. Si $b'>B_T$ se tiene $N_T(x)\le C''$ por [(Radios)](#eq-22-01), y basta el prefactor. En el otro caso $T/t_r(b')\le (C')^{-2}N_T(x)$, luego el primer término $C_0 T/t_r(b')$ en el umbral de [(Multiescala)](#eq-25-06) es a lo sumo $x/(2b')$. Se toma allí $u=x/(2b')=N_T(x)/(2C')$.

Para una pareja prescrita en la ventana consideremos $Y=H^+_{0,T}(0,n)+rn-jT$. Por [(Puentes)](#eq-23-08), $\|Y\|_2\le C_D B_T$. Además

<a id="eq-32-10"></a>

$$
                 \mathbb E Y\le C_D T e^{-d_D T}.
\tag{31.10}
$$

Con acceso se domina por el máximo libre hacia $n$ a precio $r$ menos $jT$, de media no positiva por la definición de $v$. En el fallo se añade a ese mayorante a lo sumo $(rn)^+$ por la opción vertical. La cota inferior ya probada con $x=B_T$ implica $\mathbb E Y^+\ge d_5 B_T$, luego $\mathbb E Y^-\ge d_5 B_T/2$ a $T$ grande. Por Cauchy–Schwarz, $Y\le-d_5 B_T/4$ tiene probabilidad al menos una constante positiva, incluso exigiendo acceso si se la disminuye.

Así para una pareja prescrita se puede quitar el prefactor de [(Derecha-libre)](#eq-32-09) disminuyendo el exponente. Se combina la cota alejada de uno en tasas acotadas con la exponencial en tasas suficientemente grandes. Esto termina [(Derecha)](#eq-32-01). Aplicando la fórmula de la varianza por dos copias independientes a los sucesos de ambos signos se tiene también

<a id="eq-32-11"></a>

$$
                \operatorname{Var} H^+_{0,T}(0,n)\asymp_D B_T^2 .
\tag{31.11 · Varianza-semilla}
$$

En particular, bajo [(CU)](#eq-55-10), cuando $B_T\asymp T^{1/3}$ y $R_T\asymp T^{2/3}$, la varianza tiene orden $T^{2/3}$ y $N_T(x)\asymp (x/T^{1/3})^{3/2}$ en el dominio de [(Tasa-propia)](#eq-32-02). Estas últimas comparaciones se obtienen sustituyendo $w_{1/b}\asymp 1/b$. La demostración de [(Derecha)](#eq-32-01) no utilizó presiones.

<!-- prueba/33_ramas.md -->

<a id="cap-33"></a>

### 32. Ramas y supervivencia de orígenes

Trabajamos con $B=B_T$, $R=R_T$, en coordenada transversal $i-cu$ a tiempo físico $u$, con una traslación determinista común permitida. Seguimos sin hipótesis de curvatura. Para una trayectoria $\pi$ en una losa de largo $s$, $Z_r(\pi)$ es la suma de cobros más $r$ por el avance total, menos $js$. Las cotas son locales en $r$. Podremos leer la losa en cualquiera de los dos sentidos conservando siempre la definición física de $Z_r$ y ambos lados de las marcas.

<a id="sec-33-5"></a>

#### 32.1. Un paso tiene media negativa

Para intervalos deterministas $I,J$ de filas a las dos puntas de una losa de largo $s$, cada uno de longitud a lo sumo $\delta R_s$, se tiene

<a id="eq-33-01"></a>

$$
 \mathbb E\exp\left\{\frac{\lambda}{B_s}
              \max_{i\in I,\ k\in J}\mathcal H_s(i,k)\right\}
                       \le e^{-\kappa}\qquad(s\ge s_0)
\tag{32.1 · Paso-negativo}
$$

para algunas constantes fijas $\lambda,\delta,\kappa>0$ y $s_0<\infty$, cualquiera sea la posición de los intervalos. Una exponencial sin camino vale cero.

En efecto, para $\delta\le 1$ y centros a distancia transversal $D R_s$, [(Exceso-total)](#eq-25-01) desde las celdas de entrada da el mayorante $C e^{-bD}$ para la esperanza a un parámetro fijo pequeño. Basta integrar el exceso, pues la oscilación en unidades $R_s$ es al menos $D-1$. Para $D$ suficientemente grande ya sirve, y al reducir el parámetro se mantiene la cota, con $\kappa$ reducido en igual proporción por Jensen.

Para $D$ acotado y extremos no vacíos trasladamos una fila de $I$ a cero y fijamos $y\in J$. Sea $M$ el máximo de estas parejas con $H^+$ antes de centrar, dividido por $B_s$. Por [(Puentes)](#eq-23-08) tiene segunda norma acotada, y su parte positiva tiene momento exponencial uniforme a un parámetro pequeño por [(Exceso-total)](#eq-25-01). En las parejas sin acceso el valor centrado con piso es $-s G(c)+O_D(R_s)$, negativo para $s$ grande.

En equilibrio ordinario escribamos $X_i=h_i(0)-h_0(0)+ri$ e $Y_k=h_k(s)-h_0(0)+rk-js$. Entonces $\mathbb E Y_y=0$ y $\|Y_y\|_2\le C_D B_s$ por [(Tránsito-propio)](#eq-22-06) y [(Difusivo)](#eq-16-01) desde $\lfloor cs\rfloor$. En acceso total, por [(Caminos)](#eq-01-02),

<a id="eq-33-02"></a>

$$
    M B_s\le Y_y+O,\qquad
    O=\sup_{i\in I}|X_i|+\sup_{k\in J}|Y_k-Y_y|,\qquad
    \mathbb E O\le C\sqrt\delta\,B_s
\tag{32.2}
$$

por [(Difusivo)](#eq-16-01). Tomamos $a=\lfloor R_s\rfloor$. Por [(Puentes)](#eq-23-08) con probabilidad al menos $1/2$ hay acceso para todas las parejas de $(I\cup\{a\})\times J$ y todos los premios centrados están entre $\pm K B_s$ con $K$ fijo. Independientemente $\mathbb P(X_a>(2K+1)B_s)\ge p_K>0$. En efecto, como en la prueba de [(Piso-límite)](#eq-31-05), por [(Viaje)](#eq-13-06) y [(Poisson-cx)](#eq-03-18) en el test $(x-2K-1)^+$ la esperanza para $X_a/B_s$ está minorada en toda extracción de precios convergentes, salvo $o(1)$, por la de una normal de varianza límite $j_*/c_*>0$. Por [(Difusivo)](#eq-16-01), Cauchy–Schwarz y compacidad resulta $p_K$.

En la intersección, desde $a$ se obtiene $Y_y-MB_s\ge B_s$. En fallo de acceso total usamos las segundas normas y la cota exponencial de ese fallo. Concluimos $\mathbb E M\le -p_K/2+C\sqrt\delta+C_D e^{-ds}$. Tomamos primero $K$, luego $\delta$ pequeño y $s_0$ grande. Para transformar en [(Paso-negativo)](#eq-33-01) se usa $e^x\le1+x+x^2e^{x^+}/2$ y se elige $\lambda$ pequeño. Retirar el piso sólo reduce el lado izquierdo.

<a id="sec-33-30"></a>

#### 32.2. Caminos con cobros disjuntos

Fijemos $A,D\ge1$. Contamos caminos ordenados que recorren toda la losa $[0,T]$ en el tubo transversal de radio $D R$, con $Z_r\ge-A B$ **cada uno** y sin marcas cobradas en común. Para la existencia de $k$ tales caminos y $s=T/m\ge s_0$,

<a id="eq-33-03"></a>

$$
 \begin{gathered}
  \mathbb P\{\exists\ k\text{ caminos}\}
       \le \binom{k+N_m}{N_m}^{m+1}
              \exp\{k(\lambda A B/B_s-\kappa m)\},\\
        N_m=\lceil C(1+D m^{2\Theta})\rceil .
 \end{gathered}
\tag{32.3 · Grupo}
$$

En cada corte múltiplo de $s$ se cubre el tubo con $N_m$ celdas de ancho a lo sumo $\delta R_s$ por [(Reloj)](#eq-22-05). Los índices de los $k$ caminos son no decrecientes, dando a lo sumo la binomial indicada. Para un itinerario de celdas permitimos sitios distintos a los dos lados de un corte dentro de la celda prescrita. Pedimos que la suma de los máximos por paso supere o iguale $-A B$. Por [(Paso-negativo)](#eq-33-01) e independencia entre pasos el costo es a lo sumo $\exp(\lambda A B/B_s-\kappa m)$. El evento es creciente al añadir marcas, y lo certifican los cobros del camino, incluyendo los saltos. La ocurrencia buscada tiene certificados disjuntos para los $k$ itinerarios, aun si se permiten certificados vacíos. Sólo intervienen recintos finitos por monotonía de las filas entre los extremos del paso. Aplicamos [(BK)](#eq-01-16) y unimos en los índices.

Para $A,D\le C_0 k^{1/4}$ y $m=\lceil\sqrt k\rceil$ se obtiene $e^{-d k^{3/2}}$ como mayorante a $k$ grande, si $s\ge s_0$. En efecto, $N_m\log(k+2)=o(k)$ por $1/4+\Theta<1$, y $A B/B_s=o(m)$ por $1/4+\Theta/2<1/2$. La condición $s\ge s_0$ es automática a $k$ grande cuando $k\le C_1(1+R)$ por $R\le C T^{2\Theta}$ para $T\ge1$.

<a id="sec-33-46"></a>

#### 32.3. Elecciones consistentes

En un extremo de la losa se da un precio de entrada $f$ en un conjunto no vacío de filas de la ventana transversal de radio $D R$, $D$ fijo. Para cada fila accesible de la ventana en el otro extremo se maximiza $f+Z_r$. Los datos pueden ser reales arbitrarios, con otras filas prohibidas. Las cotas valen condicionalmente en entradas independientes de la losa y $T\ge1$.

Elegimos el camino inferior, o siempre el superior. En efecto al reordenar dos caminos por mínimo y máximo en cada corte, incluidas ambas caras de cada marca, se mantienen los pasos admisibles y la suma de sus cobros. En una marca sólo se avanza de la fila anterior a la de la marca, y el cobro depende de la posición en la cara posterior física. Se preserva la suma de los precios de entrada y de los avances. Con salidas ordenadas ambos caminos resultantes son óptimos por optimalidad de la pareja. Hay finitas posibilidades. Así existen los extremos puntuales y son monótonos en la salida. Por la misma regla el prefijo de un elegido hasta cualquier punto suyo, en el sentido de lectura, es el elegido hacia ese punto. Si hubiera uno mejor o uno extremo distinto se podría sustituir. Dos elegidos que se encuentran comparten el prefijo hasta el encuentro.

Restemos a $f$ su máximo y comparemos desde una fila con valor cero hacia todas las salidas. Por [(Puentes)](#eq-23-08) y acceso, salvo probabilidad $C_{D,p}L^{-p}+C_D e^{-d_DT}$, $L\ge1$, cada elegido tiene $Z_r\ge-LB$, sin el dato. En el mismo tipo de éxito el trayecto está en radio $C_D L R$ y en **cada subintervalo** su premio centrado es al menos $-C_D L B$. Se usa [(Exceso-total)](#eq-25-01) por las celdas de los extremos para el confinamiento y para los techos de todos los prefijos y sufijos. Por [(Todos-tramos)](#eq-24-01), con $V\le L$, la oscilación transversal de cada subtramo de largo $s$ es a lo sumo

<a id="eq-33-04"></a>

$$
                    C_D L^2 R ((1+s)/T)^\theta .
\tag{32.4 · Módulo-trayecto}
$$

En efecto el factor de posición es a lo sumo $C_D(1+L)^\xi$ con $\xi<1$. Se admite cualquier $p$ fijo en el error.

Para la cantidad $N$ de posiciones distintas que usan los elegidos en el corte a fracción $\beta$ desde la entrada, resulta

<a id="eq-33-05"></a>

$$
              \|N\|_p\le C_{D,p,\beta}\qquad (1\le p<\infty).
\tag{32.5 · Ramas}
$$

La uniformidad vale en compactos de $0<\beta<1$. Elegimos una salida por posición. Entre el corte y la salida los caminos son disjuntos en posiciones por prefijos comunes y por tanto en marcas cobradas. Tomamos $L=k^{1/4}$. Si $N\ge k$, en el éxito anterior se aplica [(Grupo)](#eq-33-03) a esa última duración, de unidades comparables a $B,R$, con $A,D$ en esa cota a lo sumo $C_{D,\beta} k^{1/4}$. Como $k\le C_D(1+R)$ bastan los errores a orden arbitrario para sumar la cola. Más generalmente, si hay una restricción previa al corte, basta conservar la propiedad de prefijos y contar sólo posiciones representadas por salidas cuyo tramo final tiene el piso de premio y el confinamiento requeridos. Para piso y radio fijos en unidades propias se obtiene así [(Ramas)](#eq-33-05) para esa cuenta sin hipótesis sobre el costo de obtener los buenos tramos.

<a id="sec-33-66"></a>

#### 32.4. Familias estacionarias

En equilibrio ordinario con los precios de entrada centrados $h_i(0)+ri$ usamos el mismo desempate extremo. Sea $I_z(T)$ el origen elegido hacia el destino $z$ y $K_l(T)$ la cantidad de orígenes para $l$ destinos consecutivos. Entonces, para $T\ge1$,

<a id="eq-33-06"></a>

$$
 \begin{gathered}
      \|K_l(T)\|_p\le C_p\quad(1\le l\le 1+R_T),\\
      \mathbb P\{I_0(T)\ne I_n(T)\}
                   \asymp\min(1,n/R_T)\qquad(n\ge1).
 \end{gathered}
\tag{32.6 · Orígenes}
$$

Por [(Tránsito-propio)](#eq-22-06) en los dos destinos extremos y por orden, salvo probabilidad $C_q L^{-q}$ todos los caminos están en un tubo de radio $C L R$ tomando como eje la característica hacia el primer destino. Para el piso de cada premio comparamos con la fila inicial entera más cercana a ese eje. Con [(Puentes)](#eq-23-08) hacia toda la ventana se pierde a lo sumo $LB$ salvo error $C_q L^{-q}+Ce^{-dT}$. Las oscilaciones del dato en el tubo tienen normas de orden $2q$ a lo sumo $C_q\sqrt L B$ por [(Difusivo)](#eq-16-01), por lo que la pérdida total está acotada por $C LB$ con el mismo tipo de error. Distintos orígenes dan caminos disjuntos en posiciones por los prefijos. Se aplica [(Grupo)](#eq-33-03) en la duración completa con $L=k^{1/4}$ y $k\le l$ como antes.

Por monotonía y traslación, $\mathbb E K_l=1+(l-1)\mathbb P(I_0\ne I_1)$. Esto da el mayorante para vecinos y por unión el general. Para el minorante tomamos $l'=\lceil C R\rceil$ con $C$ suficientemente grande. Por el confinamiento a cada extremo, $I_0\ne I_{l'}$ con probabilidad al menos $1/2$. Subdividimos en $\lceil l'/n\rceil$ intervalos de longitud a lo sumo $n$ y usamos orden y traslación. Por último la probabilidad de cambio entre vecinos coincide con la de supervivencia de una fila inicial prescrita. Cada origen usado envía una unidad a su primer destino, existente por el cono. Los receptores son exactamente los destinos que cambian de origen respecto del anterior. Las dos intensidades coinciden sumando las probabilidades de envío por desplazamiento y aplicando traslación.

<!-- prueba/34_palabra.md -->

<a id="cap-34"></a>

### 33. Dónde está el contacto

Fijemos los destinos $0,n$ con $n\ge1$ a tiempo cero y el desempate inferior. En el ambiente estacionario ordinario sin inserciones usamos [(Datos-arista)](#eq-09-03), [(Área)](#eq-09-06), [(Mitad)](#eq-17-02) y [(Masas)](#eq-17-12). Recordemos que $\lambda$ en este cálculo es la ley ordinaria por conteo en la fila $i$ y Lebesgue en el instante $u<0$. Escribimos

<a id="eq-34-01"></a>

$$
 \begin{gathered}
     I=I_{0n},\qquad d\nu_n=I\,d\lambda/M_n,\qquad
     Z_*=\frac{B_{0n}}{2I}\quad\text{bajo }\nu_n,\\
     0\le Z_*\le 1,\qquad
     \mathbb E_{\nu_n}Z_*=\frac{j}{2M_n},\qquad j/2\le M_n\le C .
 \end{gathered}
\tag{33.1 · Sesgo}
$$

Así $\nu_n$ es una ley de ambiente con punto marcado. En todos los cambios de ley las constantes son locales en $r$.

<a id="sec-34-15"></a>

#### 33.1. La separación ordinaria

El gradiente de equilibrio a un tiempo fijo es medible respecto de los relojes pasados. En efecto, dados los relojes de las últimas $t$ unidades, dos copias con entradas independientes $\mu_r$ al comienzo son independientes con la misma ley condicional que el proceso ordinario. Para el indicador de que un gradiente toma un valor dado, la esperanza de su varianza condicional es a lo sumo la probabilidad de discrepancia, que tiende a cero por [(Olvido)](#eq-10-09). El indicador es límite en segunda norma de funciones de los relojes anteriores. Usamos simultáneamente todas las filas, valores y tiempos racionales. La evolución en intervalos finitos desde esos cortes da una versión causal en todos los tiempos, con la altura común anclada cuando se calculan diferencias.

Consideremos las dos trayectorias elegidas hacia los destinos, leídas desde el pasado de equilibrio. Al extender el horizonte hacia atrás no cambian las porciones ya leídas desde los destinos, pues en cualquier corte interior se usan las alturas de equilibrio de ese corte y el mismo desempate inferior. Por [(Orígenes)](#eq-33-06), casi seguramente se encuentran a alguna antigüedad finita. Comparten todo el pasado hasta su separación y no se vuelven a tocar. Hacia adelante la separación es una única marca de la fila $b+1$ a tiempo $s<0$, donde la primera trayectoria queda en $b$ y la segunda avanza desde $b$ a $b+1$. Llamaremos $(b,s)$ a la separación, con $b$ la fila inferior.

<a id="sec-34-21"></a>

#### 33.2. Forzar la separación con una lista ordenada

Sean $l\ge2$ entero y $0<\tau<1$. En el fondo con $I>0$, $m_i\le l$ y sin marcas en las cuatro filas $i-1,i,i+1,i+2$ durante $(u-\tau,u)$ agregamos la lista

<a id="eq-34-02"></a>

$$
                   i,\quad i+1,\quad
                  \underbrace{i,\ldots,i}_{d_0}.
\tag{33.2 · Lista-separación}
$$

Los tiempos son los de puntos uniformes independientes en el intervalo, ordenados, sorteados de nuevo condicionalmente en el punto marcado, la lista de filas, el fondo y todos los datos auxiliares que se conserven. El corte en $u$ queda después de toda la lista. Las demás actualizaciones del intervalo conmutan con ella.

Veamos por qué la segunda letra es exactamente la separación. Ponemos $a=i+1$. El área positiva exige $X_0>0,\ d_n>d_0$. Por [(Datos-arista)](#eq-09-03), $1+b_i'>b_a'\ge1+b_a$ de modo que al sonar $a$ elige estrictamente como predecesora a $i$. La primera actualización de $i$ la deja estrictamente más alta que su vecina izquierda, de modo que las siguientes en $i$ eligen a $i$. Por tanto en el corte $u$ las dos alturas nuevas son $b_i'+d_0,\ 1+b_i'$.

Hacia cero, la opción por $i$ da $H_0+d_0$ en la notación de [(Datos-arista)](#eq-09-03), pues $b_i'+P_i^0=H_0>h_0^a$. Esto domina estrictamente a todas las otras filas salvo $a$, cuya opción $1+b_i'+P_a^0$ es a lo sumo $H_0+d_0$. El menor ganador es $i$ incluso con empate. Hacia $n$, la opción por $a$ da $H_n+d_n>H_n+d_0$, estrictamente mayor que cualquier otra. El desempate inferior elige la menor fila ganadora en el corte por el argumento de mínimo y máximo de caminos. Retrocediendo por las letras comprobamos así que $b=i$ y $s$ es el tiempo de la segunda.

<a id="sec-34-36"></a>

#### 33.3. Transferencia

Sea $E$ un suceso marcado que en las condiciones anteriores implica, al agregar la lista, un suceso ordinario $A$ casi seguramente. El suceso $A$ ha de ser el mismo para todos los puntos marcados. Se permiten datos auxiliares independientes de los relojes y del sorteo de los tiempos de inserción, que se conservan en la operación. Entonces

<a id="eq-34-03"></a>

$$
 \begin{aligned}
 \nu_n(E)\le C\big[&e^{-d l}+
         \exp\{C(\log(2+l))^{100}\}\sqrt\tau\\
       &+(1+l)^3((l+2)/\tau)^{l+2}\,\mathbb P(A)\big] .
 \end{aligned}
\tag{33.3 · Palabra}
$$

Si $E$ exige además $-u<t$, se puede multiplicar el último término por $\min(t,\tau)$. Aquí y en adelante $\mathbb P$ incluye los auxiliares cuando corresponda.

Por [(Contacto)](#eq-15-17) e $I\le m_i^2$ se paga la cola de $m_i$ con el primer sumando. En el resto, el contacto exige $J_i$ y déficit $D_i\le f_i\le l$ como al final de la prueba de [(Contacto)](#eq-15-17). El fallo del vacío tiene probabilidad condicional a lo sumo $\min(1,4\tau)$ dados la historia hasta $u-1$ y los relojes posteriores a $u$. Con $I\le l^2$, [(Consulta)](#eq-14-03) con $L=1$ y [(Aristas)](#eq-15-02) dan el segundo sumando.

Para cada largo $h=d_0+2\le l+2$ la densidad del ordenamiento temporal es $h!/\tau^h$. Aplicamos [(Inserción)](#eq-01-15) a listas de marcas distintas en la ley de Poisson. En la realización de llegada la suma es sobre las listas que se podrían borrar. Para cada $u$ y largo hay a lo sumo una, pues $i=b$ y deben borrarse todas las marcas de esas cuatro filas en el intervalo. Además $s<u<s+\tau$. La integral en $u$ aporta a lo sumo $\tau$, o $\min(t,\tau)$ en la versión restringida. Usamos $I/M_n\le C l^2$ y sumamos en los largos. Esto prueba [(Palabra)](#eq-34-03). Rigurosamente se trabaja en un horizonte $-N\le u<0$ anclando antes de $-N-1$. Se toma la misma entrada anterior, determinada por el pasado. Las relaciones casi seguras de la evolución en el ambiente de llegada se aplican por la identidad de inserción, primero en recintos finitos. Luego se agotan filas y horizontes por monotonía de integrales no negativas.

<a id="sec-34-53"></a>

#### 33.4. Escala temporal y espacial

Para $n$ suficientemente grande definimos $T_n=t_r(\sqrt n)$ de modo que $R_{T_n}=n$. Para los $n$ menores se puede tomar $T_n=1$, de modo que $R_{T_n}\asymp n$ para todos. Una forma uniforme del control que usaremos es, para $L\ge2$,

<a id="eq-34-04"></a>

$$
 \nu_n\{-u\notin[T_n/L,L T_n]\ \text{o}\ |i-cu|>Ln\}
                         \le C e^{-d\sqrt{\log L}}.
\tag{33.4 · Zona}
$$

En la realización ordinaria, la posibilidad de separación demasiado antigua, $-s>LT_n$, tiene probabilidad $\le C L^{-2\theta}$ por [(Orígenes)](#eq-33-06) y [(Reloj)](#eq-22-05). Si $-u\le L T_n$, la antigüedad de la segunda letra es a lo sumo $L T_n+1$. En el horizonte $2L T_n$ el confinamiento del elegido hacia cero por [(Tránsito-propio)](#eq-22-06) y $R_{2L T_n}\le C n L^{2\Theta}$ dan una probabilidad $\le C_p L^{-p}$ para $|b-cs|>Ln/2$ en ese rango de antigüedades, por $2\Theta<1$. Se usa $|s-u|\le1$ y se aumentan las constantes para $L$ acotado.

Si $t=T_n/L\ge1$ y $-u<t$, entonces $-s<2t$ y a antigüedad $2t$ los dos destinos tienen el mismo origen. Como $R_{2t}\le C n L^{-2\theta}$, el confinamiento de ambos da de nuevo cualquier potencia inversa de $L$. Para $t<1$ se tiene $-s<t+\tau$. Un origen común a antigüedad $t+\tau$ obliga a un alcance de al menos $n$ hacia atrás desde el segundo destino, pues el origen no puede estar a la derecha de cero. Por el cono de Poisson la probabilidad es $\le(t+\tau)/n$. Al aplicar [(Palabra)](#eq-34-03) usamos la longitud adicional de integración, lo que da antes del costo de densidad

<a id="eq-34-05"></a>

$$
       \frac{(t+\tau)\min(t,\tau)}n
            \le \frac{2t}n\le C L^{-2\theta},
\tag{33.5}
$$

por $n\ge d T_n^{2\theta}$ y $T_n<L$.

Por último elegimos $l=\lceil a\sqrt{\log L}\rceil$ y $\tau=e^{-l}$ con $a$ suficientemente pequeño, para $L$ grande. El segundo error de [(Palabra)](#eq-34-03) es $\le C e^{-l/4}$ porque $(\log(2+l))^{100}=o(l)$, y el logaritmo del factor de densidad es $l^2+O(l\log(2+l))$. Esto da [(Zona)](#eq-34-04). En particular $L=n^\epsilon$ para cualquier $\epsilon>0$ fijo da un fallo menor que toda potencia inversa de $\log n$.

<!-- prueba/35_franja.md -->

<a id="cap-35"></a>

### 34. Ganar en un paso dentro de una franja

Damos una prueba por covarianzas. Permite acotar la probabilidad de un casi empate **condicionalmente en el exterior** sin cambiar la ley de los relojes de toda la franja. Tomamos una losa de duración $S=\zeta T$, con $0<\zeta\le1$ fijo, dividida en $m$ pasos de largo $s=S/m\ge s_0$. Los pasos se numeran en tiempo físico. Usamos a cada corte la malla de celdas de ancho $R_s$ en coordenada transversal con una misma traslación. La posición en una celda se registra por su índice entero.

<a id="sec-35-5"></a>

#### 34.1. Pasos moderados

Sea $U_{ab}$ el máximo del premio centrado dividido por $B_s$ en un paso desde la celda $a$ hasta la celda $b$. Por [(Exceso-total)](#eq-25-01) y la oscilación exigida $\ge |b-a|-1$ en esas unidades, para $k,\lambda>0$ pequeños se tiene

<a id="eq-35-01"></a>

$$
  V_{ab}=(U_{ab}+2k|b-a|)^+,\qquad
                \mathbb E e^{\lambda V_{ab}}\le C .
\tag{34.1}
$$

Tómese $V_{ab}=0$ cuando no hay acceso. Para todo itinerario $a_0,\ldots,a_m$, escribiendo $V_j$ para las consultas en los pasos sucesivos, se cumple simultáneamente

<a id="eq-35-02"></a>

$$
         \sum_{j=1}^m(V_j-k|a_j-a_{j-1}|)\le C_0 m
\tag{34.2}
$$

salvo probabilidad $C N e^{-d m}$ si hay $N$ posibles índices iniciales deterministas. En efecto, por independencia entre pasos aplicamos Chernoff a cada itinerario y sumamos en cada incremento con el factor $e^{-\lambda k|a_j-a_{j-1}|}$, tomando $C_0$ grande. Si una trayectoria tiene premio centrado en la losa $\ge-m B_s$, se deduce

<a id="eq-35-03"></a>

$$
         \sum k|a_j-a_{j-1}|\le(C_0+1)m,\qquad
         \sum V_j\le(2C_0+1)m .
\tag{34.3}
$$

Por tanto, con $J$ fijo suficientemente grande, al menos la mitad de sus pasos son moderados en el sentido

<a id="eq-35-04"></a>

$$
               |a_j-a_{j-1}|\le J,\qquad Z_r(\pi_j)\le J B_s,
\tag{34.4 · Moderado}
$$

donde se pide la cota para el premio **efectivo** del paso $\pi_j$ de la trayectoria.

<a id="sec-35-28"></a>

#### 34.2. Una caja de buena ganancia

Para cada paso y celda inicial $a$ hay una caja de radio fijo $D_0 R_s$ en coordenada transversal centrada en esa celda durante el paso. Sea $E_a$ el suceso de poder enlazar cada pareja desde $a$ hasta las celdas de índice $b$ con $|b-a|\le J$ sin salir de la caja y con premio centrado $\ge(J+1)B_s$. No se exige disjunción. Para todas las cajas

<a id="eq-35-05"></a>

$$
                         \mathbb P(E_a)\ge p>0.
\tag{34.5 · Caja-alta}
$$

En efecto dividimos el paso en tres partes iguales. En los dos cortes interiores fijamos las filas más cercanas al centro transversal de $a$. Pedimos puentes desde todas las entradas hasta el primer punto y desde el segundo punto hasta todas las salidas. Por [(Reloj)](#eq-22-05), [(Puentes)](#eq-23-08) y acceso, con probabilidad al menos $1/2$ cada uno de esos puentes tiene premio óptimo centrado $\ge-K B_s$, con $K$ fijo. En el tercio central, independientemente, pedimos $(J+1+2K)B_s$ entre los dos puntos. La probabilidad está separada de cero por [(Derecha)](#eq-32-01), [(Cociente-tasa)](#eq-32-03) y [(Reloj)](#eq-22-05) al aumentar $s_0$. La razón del umbral a $B_{s/3}$ está acotada y el umbral es $o(s)$. Concatenamos. Por [(Exceso-total)](#eq-25-01) desde $a$, la probabilidad de algún camino con el piso de $(J+1)B_s$ que escape de radio $D_0 R_s$ se hace tan pequeña como se quiera al elegir $D_0$ grande. Queda [(Caja-alta)](#eq-35-05). El evento es creciente por adición y sólo usa marcas de la caja, pues los cobros se hacen en la fila física posterior.

<a id="sec-35-38"></a>

#### 34.3. Covarianza de las cajas y un umbral

Para una colección determinista finita $\mathcal B$ de cajas de [(Caja-alta)](#eq-35-05) en los pasos, una por cada par de paso y celda que se incluya, sea $F$ un evento creciente en los relojes. Se admiten leyes condicionales dado el exterior de una región determinista que contiene todas esas cajas. En tal caso todas las probabilidades y esperanzas de esta cuenta son condicionales en ese exterior. Ponemos

<a id="eq-35-06"></a>

$$
      p_Q=\mathbb P(E_Q),\qquad W_Q=\mathbf1_{E_Q}/p_Q-1
                   \qquad (Q\in\mathcal B).
\tag{34.6}
$$

Para cada $Q$ sea $A_Q\subset F^c$ un evento tal que, en toda realización suya, si se reemplaza el contenido de $Q$ por cualquier realización de $E_Q$, dejando fijo el resto, resulta $F$. Basta con que esto valga salvo nulos bajo el muestreo de la configuración y del reemplazo independiente. Entonces

<a id="eq-35-07"></a>

$$
 \begin{aligned}
    \sum_{Q\in\mathcal B}\mathbb P(A_Q)
       &\le \mathbb E\left[\mathbf1_F\sum_{Q\in\mathcal B} W_Q\right]\\
       &\le C\sqrt{\#\mathcal B\,\mathbb P(F)\mathbb P(F^c)} .
 \end{aligned}
\tag{34.7 · Covarianza-cajas}
$$

En efecto, fijando todos los relojes fuera de $Q$, si $A_Q$ tiene probabilidad condicional positiva, $E_Q$ implica $F$ casi seguramente por la hipótesis sobre el reemplazo y Fubini. La esperanza condicional de $W_Q\mathbf1_F$ es entonces la probabilidad condicional de $F^c$. Para los otros exteriores la esperanza es no negativa por asociación dentro de $Q$. Esto prueba la primera línea tras reintegrar. En la segunda se usa Cauchy–Schwarz con el indicador centrado. La varianza de la suma es $\le C\#\mathcal B$ por [(Caja-alta)](#eq-35-05). En efecto sólo pueden solaparse cajas del mismo paso cuyos índices de celda difieran a lo sumo $2D_0+2$.

<a id="sec-35-58"></a>

#### 34.4. Casi empate con testigo interior

Fijemos en la losa una franja transversal de radio $D R_T$, $D>0$ fijo. Sea $M_1$ un máximo sobre trayectorias que permanecen dentro de esa franja durante la losa. Se admiten premios en los extremos y restricciones en las trayectorias antes y después de la losa, fijados al revelar todos los relojes exteriores a la franja. Dentro de la losa toda conexión en la franja entre los mismos extremos está permitida. Se puede maximizar sobre extremos, incluso con una restricción conjunta, y en cualquiera de los sentidos de lectura. Se usa siempre $-\infty$ sin acceso.

Dado el exterior, sea $z$ un umbral real determinado por él. Consideremos la exigencia simultánea siguiente.

- El máximo $M_1$ es a lo sumo $z$.
- Existe una trayectoria admisible de valor $>z-B_s$ que cruza la losa en el tercio central de la franja con al menos $m/2$ pasos efectivos moderados.

La probabilidad condicional de la exigencia para $m$ suficientemente grande está acotada por

<a id="eq-35-08"></a>

$$
            C\sqrt{\frac{1+D R_T/R_s}{m}}
                       \ \le\ C_{D,\zeta}m^{-(1/2-\Theta)} .
\tag{34.8 · Casi-empate}
$$

Se toman las cajas de los $m$ pasos cuyas celdas iniciales tocan el tercio central. Están en la franja para $m$ grande por [(Reloj)](#eq-22-05), y hay a lo sumo $C m(1+D R_T/R_s)$. En [(Covarianza-cajas)](#eq-35-07) usamos $F=\{M_1>z\}$. Para $A_Q$ exigimos las dos condiciones recién indicadas con un testigo que tenga en el paso de $Q$ un paso moderado desde su celda inicial. Al reemplazar se conecta entre los mismos dos sitios por la caja con aumento de al menos $B_s$ y se preserva el resto de la trayectoria, porque la caja pertenece sólo a ese paso. No es necesario que el paso original permaneciera en la caja. La trayectoria mejorada puede salir del tercio central, sin salir de la franja. Esto asegura $F$. Si la exigencia ocurre se cuentan al menos $m/2$ cajas distintas, lo que da [(Casi-empate)](#eq-35-08).

Es importante que no se condicione en ningún control geométrico usado para conseguir el testigo. Los errores de [(Moderado)](#eq-35-04) se pagan aparte, antes de revelar el exterior.

En particular para aumentar en más de $b B_T$, $b$ pequeño, podemos usar

<a id="eq-35-09"></a>

$$
          m=\lfloor c_* b^{-1/\Theta}\rfloor,\qquad
          B_s>b B_T,\qquad
          mB_s/B_T\ge d_\zeta m^{1-\Theta}.
\tag{34.9 · Pasos}
$$

Por [(Reloj)](#eq-22-05) basta que $c_*>0$ sea suficientemente chico según $\zeta$ y los compactos, y que $s\ge s_0$. Esta última condición se cumple a $b$ fijo para $T$ grande y se puede imponer simultáneamente para $b B_T\ge1$ reduciendo $c_*$ porque $B_T\le C T^\Theta$. En las aplicaciones puede elegirse el mismo $c_*$ para fracciones $\zeta$ recorridas en un compacto de $(0,1]$.

<!-- prueba/36_estabilidad.md -->

<a id="cap-36"></a>

### 35. Estabilidad de un corte entre dos entradas

Retomamos las elecciones consistentes del capítulo de ramas. Usamos una losa de largo $T$ en cualquiera de los dos sentidos de lectura. Los tiempos que se dan como fracciones se miden **desde la entrada en el sentido de lectura**. Cobros, avances y coordenadas transversales se calculan siempre en el tiempo físico. En un extremo de la losa se dan listas de precios $f,g$ como para [(Ramas)](#eq-33-05), ambas con algún sitio permitido, en una ventana transversal de radio $D R_T$. Usamos la elección inferior. Se puede condicionar en los datos si conjuntamente son independientes de los relojes de la losa. No hace falta independencia mutua. Ponemos $R=R_T$, $B=B_T$.

Para $0<\beta'<\beta<1$ y una salida accesible $z$ en la ventana de radio $D R$ denotemos por $p_z(f)$ la fila del elegido desde $f$ a fracción $\beta$. Para una fila $w$ a esa fracción, $q_w(g)$ es la fila a fracción $\beta'$ del elegido hacia $w$ desde $g$. Vamos a probar

<a id="eq-36-01"></a>

$$
 \lim_{\rho\downarrow0}\limsup_{T\to\infty}
   \mathbb P\left\{
    \begin{array}{l}
     \exists z,w,w':\quad |w-p_z(f)|,\ |w'-p_z(f)|\le\rho R,\\
     q_w(g)\ne q_{w'}(g)\ \text{o alguna de las dos consultas falla}
    \end{array}\right\}=0 .
\tag{35.1 · Estabilidad}
$$

Falta una consulta si no hay acceso. La uniformidad es local en la pendiente y las fracciones admisibles, para todo $D$ fijo, todas las listas y traslaciones deterministas. Se permite $f=g$.

<a id="sec-36-17"></a>

#### 35.1. Un rival que no toca al elegido

Fijemos un tramo $[\alpha,\gamma]$ de fracciones interiores, $\alpha<\gamma$, y $A$ fijo. Consideremos el evento de que, para alguna de las salidas de $f$, durante ese tramo exista una trayectoria de premio centrado $\ge-A B$ estrictamente a un lado del elegido y a distancia siempre $\le\rho R$, incluidas ambas posiciones en cada marca. Puede ser cualquier trayectoria. Para $\rho$ pequeño la probabilidad de este evento es a lo sumo

<a id="eq-36-02"></a>

$$
                      C e^{-d\rho^{-1/(2\Theta)}} .
\tag{35.2 · Rival}
$$

Las constantes pueden depender de $A$ y los compactos de fracciones.

Agrupamos las salidas según la posición del elegido a fracción $\gamma$. Si hay un rival a la derecha, basta la primera salida en orden de filas de la clase correspondiente, por los prefijos comunes. A la izquierda basta la última. La cantidad de clases tiene esperanza acotada por [(Ramas)](#eq-33-05).

**Cálculo para un rival a la derecha.** Fijamos la salida $z$. Por [(Inserción)](#eq-01-15) escribimos la probabilidad con elección de un camino y de su **lista completa** de marcas cobradas como integral sobre listas determinadas, reinsertadas en un Poisson de fondo. Se especifican también la fila de inicio y las decisiones de avance o permanencia. Concretamente se suma en los largos, filas, decisiones y sitio inicial, integrando los tiempos en orden físico creciente, sin factor factorial adicional. Cabe la lista vacía. Se puede restringir a un recinto finito por las ventanas extremas y el orden de las filas en tiempo físico, ampliándolo para el rival. Para cada ambiente y salida accesible hay una sola lista completa elegida, de modo que al reintegrar no se cuenta multiplicidad.

Fijada una lista factible con su trayectoria $\pi$, el evento de ser exactamente la elegida para $z$ es decreciente en el fondo. Si al retirar marcas del fondo se parte de ese evento, el valor de $\pi$ no cambia porque se especificaron todos sus cobros. Las demás trayectorias que subsisten ya eran factibles con valor mayor o igual, así que no aparece una mejora ni un nuevo empate con una trayectoria más baja. Esto incluye el requisito de que no haya sobre la trayectoria cobros del fondo no listados.

En el evento de elección, para comprobar si $z$ es la primera de su clase sólo se necesita el lado izquierdo, incluyendo la propia lista y el fondo sobre ella. En efecto todos los destinos menores que sean accesibles tienen sus elegidos $\le\pi$ en cada corte por orden. Se los obtiene restringiendo a esos caminos, pues se conserva el elegido inferior y ningún nuevo acceso puede aparecer. Estos caminos no cobran marcas del lado estrictamente derecho. Aquí el lado se determina con la posición de $\pi$ posterior en tiempo físico, que fuera de las marcas de la lista coincide con la anterior casi seguramente.

Fijemos el fondo a la izquierda y sobre $\pi$. Queda un Poisson en el sector derecho, definido por la lista antes de mirar el fondo. El indicador de elección junto con ser el primer destino es decreciente en este sector por la comprobación anterior. El rival a la derecha en el tramo, de existir, no usa cobros de la lista, ya que su fila es estrictamente mayor en ambas caras. La prueba de existencia del rival depende sólo del sector derecho del fondo y es creciente en él. Por asociación, la probabilidad condicional conjunta es a lo sumo la de elección y primer destino por la de un rival en el sector fresco. Para mayorar esta última completamos independientemente el sector hasta un Poisson en toda la losa, sin la lista. Conservamos únicamente el piso de premio y las condiciones de proximidad en una malla de cortes prefijada respecto de $\pi$. Para el otro lado se revela el sector derecho y sobre $\pi$, comprobando el último destino por los elegidos mayores restringidos a caminos $\ge\pi$, que incluyen a los inferiores de cada uno de esos destinos. El argumento sigue válido en la lectura inversa.

**Costo fresco.** Si $\rho R<1$ no existe el rival. En otro caso tomamos

<a id="eq-36-03"></a>

$$
                 m=\lfloor c_0\rho^{-1/(2\Theta)}\rfloor,\qquad
                 s=(\gamma-\alpha)T/m .
\tag{35.3}
$$

Con $c_0$ pequeño tenemos $s\ge s_0$ por $R\le C T^{2\Theta}$ y $2\rho R+2\le\delta R_s$ por [(Reloj)](#eq-22-05), con $\delta,s_0$ de [(Paso-negativo)](#eq-33-01). En cada corte de estos $m$ pasos, el rival debe estar en un intervalo determinista de esa longitud. Incluso liberando la compatibilidad en los cortes interiores basta exigir que la suma de máximos entre intervalos llegue a $-AB$. Por independencia y [(Paso-negativo)](#eq-33-01) el costo es

<a id="eq-36-04"></a>

$$
         \le\exp\{\lambda A B/B_s-\kappa m\}
              \le\exp\{C A^+ m^\Theta-\kappa m\}.
\tag{35.4}
$$

Es uniforme en la lista. Al reintegrar por [(Inserción)](#eq-01-15) y sumar en las salidas, el factor de elección con primer o último destino da precisamente la esperanza de la cantidad de clases en cada sentido. Esto prueba [(Rival)](#eq-36-02).

<a id="sec-36-50"></a>

#### 35.2. Aislar una trayectoria

Demos una tolerancia de probabilidad $\epsilon>0$. Aplicamos [(Ramas)](#eq-33-05) y las cotas que preceden a [(Módulo-trayecto)](#eq-33-04), primero a $f$ y luego a $g$ con duración $\beta T$. En el primer paso obtenemos una ventana fija que incluye a todos los $p_z(f)$ y sus vecindarios de radio $R$ a fracción $\beta$. En el segundo consultamos a $g$ desde todos los sitios de esa ventana, usando las unidades comparables de [(Reloj)](#eq-22-05). Se obtiene, salvo costo $\le\epsilon$ para $T$ suficientemente grande, el acceso en todas esas consultas, un compacto transversal común en unidades de $R$, el módulo [(Módulo-trayecto)](#eq-33-04) con constante fija y el piso $-L B$ del premio sin el dato para todos los subtramos de los elegidos de ambas familias. Las constantes se fijan según $\epsilon$ y los compactos.

En el suceso de [(Estabilidad)](#eq-36-01) que se quiere excluir, los dos elegidos de $g$ tienen posiciones distintas a fracción $\beta'$. Por prefijos son disjuntos en posiciones de ahí en adelante. Fijemos un subintervalo cerrado de largo positivo estrictamente dentro de $(\beta',\beta)$, dejando márgenes uniformes, por ejemplo el tercio medio. Aplicando [(Rival)](#eq-36-02) a la familia de $g$ en ese tramo, con $A$ dado por el piso anterior en las unidades de $\beta T$, salvo otro costo $\epsilon$ se separan en algún instante a distancia $>dR$ fijando $d$ suficientemente chico. En ese instante al menos uno de los dos está a distancia $>dR/2$ del elegido de $f$.

Por el módulo, durante un intervalo de largo $\zeta T$ que contenga ese instante, la variación transversal de cada uno de los tres es menor que $dR/100$ para $\zeta$ suficientemente chica y $T$ grande. Se elige dicho intervalo entre los de una malla de paso $\zeta T$ con margen positivo fijo hasta los cortes $\beta',\beta$. Se emplean franjas de radio $dR/10$ en ese intervalo con una malla transversal de centros de paso $dR/100$ en el compacto agrandado. Así el camino aislado de $g$ está dentro del tercio central de alguna franja y los otros dos la evitan. Sólo hay un número fijo de franjas posibles, todas deterministas. Se cuentan ambas caras de los saltos.

<a id="sec-36-58"></a>

#### 35.3. Enumerar con el exterior

Para una de esas franjas prohibimos tocarla durante su losa, con la misma regla en ambos lados de las marcas, y consideramos los elegidos inferiores desde $f$ hacia las salidas alcanzables bajo esa restricción. Se conocen dado el exterior de la franja, pues ningún paso puede utilizar un cobro interior. El orden y los prefijos comunes se conservan por mínimo y máximo y sustitución hasta un encuentro. En particular un elegido irrestricto que la evita sigue elegido. Retenemos los que entre el corte $\beta$ y la salida permanecen en el compacto y tienen premio centrado $\ge-LB$ en ese tramo. Enumeramos las filas distintas $y$ que usan a fracción $\beta$. Por la versión restringida de [(Ramas)](#eq-33-05) el tamaño de esta lista tiene esperanza acotada. El sitio $y=p_z(f)$ que interesa pertenece a la lista en el caso de aislamiento de esa franja y éxito de las estimaciones anteriores. En ningún momento se sumarán errores por las $O(R)$ posiciones de un compacto.

Para el dato $g$ y cada $y$ enumerado sean $M_0(y)$ el máximo de valor hacia $y$ evitando la franja y $M_1(y)$ el que exige permanecer dentro durante su losa. Sólo el primero tiene que ser conocido al fijar el exterior.

<a id="sec-36-65"></a>

#### 35.4. Descartar el casi empate

Fijemos $\eta>0$ pequeño. Para cada franja tomamos un corte auxiliar entre el fin de su losa y $\beta$, a distancia positiva fija de ambos. Desde las filas del compacto en ese corte, cambiar un destino $w$ a distancia $\le\rho R$ de $y$ por $y$ cuesta a lo sumo $\eta B$ en premio óptimo centrado, en cualquiera de los sentidos del cambio. Lo mismo vale para la duración completa de $g$ hasta la fracción $\beta$, simultáneamente para todas las filas iniciales permitidas. Por [(Módulo-espacial)](#eq-23-10) y acceso para ambas consultas se puede pedir todo esto salvo costo $\epsilon$ para $\rho$ pequeño según $\eta$ y $T$ suficientemente grande, aun sumando en las franjas. En la lectura inversa se usa el módulo al variar la fila inicial física.

El máximo irrestricto $M(y)$ desde $g$ difiere de cada uno de los valores irrestrictos a $w,w'$ en a lo sumo $\eta B$, tomando máximos sobre la misma entrada. Prolonguemos nuevamente los dos caminos desde el corte auxiliar hacia $y$, donde el tramo que se cambia ya era óptimo entre sus extremos. Se obtiene un camino que evita la franja y otro cuyo paso por la franja está en su tercio central, ambos de valor $\ge M(y)-2\eta B$. Por tanto $M_0(y)$ es finito,

<a id="eq-36-05"></a>

$$
    M_1(y)\le M_0(y)+2\eta B,\qquad
    \text{el testigo central tiene valor}\ \ge M_0(y)-2\eta B .
\tag{35.5}
$$

Usamos [(Pasos)](#eq-35-09) con $b=4\eta$ en cada franja. El testigo conserva en la losa de la franja el premio efectivo $\ge-LB\ge-mB_s$ a $\eta$ pequeña. Por [(Moderado)](#eq-35-04) podemos exigir sus pasos moderados salvo error $\le C(1+m^{2\Theta})e^{-dm}$ por franja, pues la cantidad posible de índices iniciales allí tiene esa cota polinómica por [(Reloj)](#eq-22-05). Éste y todos los errores anteriores se pagan sin condicionar en los éxitos.

Quedan para cada franja una lista de $y$ dada por el exterior y, donde $M_0(y)$ es finito, la prueba de [(Casi-empate)](#eq-35-08) con $z=M_0(y)+2\eta B$, pues $B_s>4\eta B$. Al condicionar y sumar en la lista se gasta a lo sumo $C m^{-(1/2-\Theta)}$ multiplicado por la esperanza de su tamaño. Toda la geometría se fijó antes de $\eta$. Elegimos $\eta$ tan pequeña que estos costos y los de [(Moderado)](#eq-35-04) sumados en las franjas sean menores que $\epsilon$. Después se elige $\rho$ pequeña y al final $T$ grande. El costo total arbitrariamente pequeño prueba [(Estabilidad)](#eq-36-01).

<!-- prueba/37_borrar.md -->

<a id="cap-37"></a>

### 36. Borrar una separación elegida

La operación que necesitamos para comparar dos rellenos ordinarios va de una separación a una cota inferior de masa de contacto. Se considera una entrada entera antes de una losa, dos destinos $a<b$ al tiempo final y la elección inferior. Sea $(i,u)$ una separación en una marca real de la fila $l=i+1$. Antes de la marca los dos elegidos pasan por $i$, después el primero permanece en $i$ y el segundo está en $l$. Evaluemos [(Datos-arista)](#eq-09-03) e [(Área)](#eq-09-06) en el fondo **tras borrar esa marca**, con arista $(i,l)$ al mismo tiempo. Afirmamos

<a id="eq-37-01"></a>

$$
   B_{ab}\ge1,\qquad I_{ab}\ge1/2,\qquad
      \frac{B_{ab}}{2I_{ab}}=\frac1{f_i+X_b}.
\tag{36.1 · Borrar}
$$

Denotemos las alturas antes de la marca por $h$, los premios futuros hacia $a,b$ por $P,Q$ y las alturas terminales con la marca por $F',G'$. Tenemos

<a id="eq-37-02"></a>

$$
 \begin{gathered}
     h_i\ge h_l,\qquad F'=h_i+P_i,\qquad G'=1+h_i+Q_l,\\
     P_i\ge1+P_l,\qquad Q_i<1+Q_l .
 \end{gathered}
\tag{36.2}
$$

La elección de $i$ como predecesora de $l$ permite igualdad de alturas. En la comparación de $Q_i$ con $1+Q_l$, una igualdad habría dado un camino ganador por la fila inferior $i$ en el corte posterior. Se permiten $P_l,Q_i=-\infty$.

En [(Datos-arista)](#eq-09-03) el vector de inserción simple en $l$ es exactamente $(F',G')$. Insertar en $i$ lleva su altura a $h_i+f_i$, donde $f_i=1+(h_{i-1}-h_i)^+$. Por tanto

<a id="eq-37-03"></a>

$$
      X_a=f_i,\qquad X_b=(f_i+Q_i-1-Q_l)^+\le f_i-1,\qquad
      d_a=0,\quad d_b=f_i-X_b .
\tag{36.3}
$$

La desigualdad usa integralidad y la última identidad usa que la opción desde $l$ tras ambas inserciones da $G'+f_i$. Resultan $B_{ab}=f_i-X_b$ e $I_{ab}=(f_i^2-X_b^2)/2$, lo que prueba [(Borrar)](#eq-37-01).

Sea $\mathcal C$ una región determinista de aristas y épocas dentro de la losa. Para cada punto de ella consideremos un ensayo no negativo $U(i,u,\omega)$ del ambiente sin la marca indicada. Entonces

<a id="eq-37-04"></a>

$$
 \mathbb E\!\sum_{\substack{(i,u)\in\mathcal C\\
                     \text{separación elegida}}}
               U(i,u,\omega\setminus\{(i+1,u)\})
 \le\int_{\mathcal C} B_{ab}\,U\,d\lambda
 \le 2\int_{\mathcal C} I_{ab}\,U\,d\lambda .
\tag{36.4 · Separación-interior}
$$

Aquí en losa finita $\lambda$ usa la ley de sus relojes, conteo y Lebesgue. Es [(Inserción)](#eq-01-15) en la fila $i+1$, aplicando [(Borrar)](#eq-37-01) a la realización con la marca agregada y usando después [(Mitad)](#eq-17-02). Se puede condicionar en el exterior de cualquier recinto determinista que contenga las posibles marcas a borrar, con los datos previos y posteriores exteriores fijados. Si el ensayo en cada punto usa sólo las marcas exteriores a un recinto que contiene esa marca, puede leerse sin borrar nada.

Para la ley ordinaria estacionaria se ancla antes de un horizonte finito y se lo aumenta, por causalidad y monotonía de las integrales. Hay una única separación casi seguramente. En particular la distribución de la separación en filas y tiempos está dominada por la proyección de $2M_{b-a}\nu_{b-a}$, tras trasladar el primer destino a cero. La cota conserva también los ensayos exteriores indicados.

<!-- prueba/38_relleno.md -->

<a id="cap-38"></a>

### 37. Un premio grande en una losa breve

Volvemos a una escala grande $S$ de referencia, $B=B_S$, $R=R_S$. En este capítulo $x,y$ son posiciones en la entrada y salida de la losa en coordenada transversal dividida por $R$, respecto de un centro determinista. Sea $D$ la oscilación en las mismas unidades y $U=Z_r/B$ el premio centrado efectivo. Se cuentan ambas posiciones de los saltos al requerir que se visite o se evite una banda. Los relojes son ordinarios y el precio varía en compactos interiores. La fracción de tiempo $\sigma$ se podrá fijar tan pequeña como se quiera. Las estimaciones valdrán para todo $S$ suficientemente grande según $\sigma$.

<a id="sec-38-5"></a>

#### 37.1. Excursiones y ganancias

Sea $t=\sigma S$ y para $l>0$ fijo escribamos

<a id="eq-38-01"></a>

$$
                  l B=t w_{1/b_l}(r)/b_l,\qquad
                  N_l=N_t(l B)=l B/b_l .
\tag{37.1}
$$

Estamos en el dominio de [(Tasa-propia)](#eq-32-02), pues $lB/B_t\ge d l \sigma^{-\theta}$ y a $\sigma$ fijo $l B/t\to0$. Por [(Cociente-tasa)](#eq-32-03), comparando con el nivel $B_t$, tanto $N_l$ como $B/b_l$ crecen entre dos potencias positivas de $1/\sigma$ al reducir $\sigma$. Se admite cualquier lista finita fija de umbrales y para $l'\ge l$ se tiene, con constantes independientes de ella,

<a id="eq-38-02"></a>

$$
             d(l'/l)^{1+\omega}\le N_{l'}/N_l
                                \le C(l'/l)^{2-\omega}.
\tag{37.2 · Tasa-breve}
$$

Para $\delta,C_0>0$ fijos la probabilidad de que exista una trayectoria de duración completa $t$, tocando una banda de radio $C_0$ con

<a id="eq-38-03"></a>

$$
                         D\ge\delta,\qquad U\ge-C_0(1+D),
\tag{37.3}
$$

satisface, para todo $M>0$ fijo,

<a id="eq-38-04"></a>

$$
         \mathbb P\{\text{tal trayectoria}\}
             \le C_{\delta,C_0}\exp\{-d_{\delta,C_0}(B/b_l)^2\}
                     =o_\sigma(1)e^{-M N_l}.
\tag{37.4 · Excursión-breve}
$$

El error se hace pequeño uniformemente para $S$ suficientemente grande según $\sigma$. En efecto para [(Multiescala)](#eq-25-06) con duración $t$ y $b=b_l$ la cantidad del suceso de esa cota es al menos

<a id="eq-38-05"></a>

$$
             kD(B/b_l)^2-C_0(1+D)B/b_l .
\tag{37.5}
$$

Para $D\ge\delta$ ésta supera $C N_l+d_{\delta,C_0}(B/b_l)^2$ al reducir $\sigma$. El toque requiere cubrir la banda con $O_{C_0}(1+R/R_t)$ celdas de ancho $R_t$ en unidades físicas. Este factor crece a lo sumo como una potencia de $1/\sigma$ por [(Reloj)](#eq-22-05) y se absorbe. La comparación con $e^{-M N_l}$ usa que $N_l=l B/b_l$.

<a id="sec-38-37"></a>

#### 37.2. Un nivel que obliga al encuentro

Sean $K_0,K_1$ bandas en la losa de radios $r_0,10r_0$ en las unidades indicadas, $0<r_0<1$ fijo, con centro común. Denotemos por $p_l$ la probabilidad de algún camino con $U\ge l$ contenido en $K_0$ y por $q_l$ la de alguno con $U\ge l$ y ambas puntas en $K_1$. Se tiene

<a id="eq-38-06"></a>

$$
        e^{-C N_l}\le p_l\le q_l\le e^{-d N_l},\qquad
                           q_l\le C_1 p_l .
\tag{37.6 · Costos-breves}
$$

Las constantes no dependen de la lista finita ni de $r_0$, aunque sí el umbral para $\sigma$. Para minorar usamos [(Derecha)](#eq-32-01) entre las filas más cercanas al centro y quitamos los escapes por [(Excursión-breve)](#eq-38-04). Para mayorar usamos [(Derecha-libre)](#eq-32-09) en las celdas de llegada, absorbiendo el mismo tipo de factor polinómico. Para la comparación descartamos la oscilación $\ge r_0/4$ por [(Excursión-breve)](#eq-38-04). Se cubre el intervalo inicial de $K_1$ con una cantidad absoluta de intervalos de longitud $\le r_0/2$. Desde cada uno de ellos el camino que queda está confinado en una traslación entera fija de $K_0$, pues el redondeo de la traslación cuesta $\le 1/R$. Se suma y se absorbe el fallo en $p_l$.

Pongamos $\gamma=1.2$. Dados $\lambda_0>0$ y la banda, podemos elegir un $J$ determinista en una lista geométrica fija entre $\lambda_0$ y $C_2\lambda_0$ tal que

<a id="eq-38-07"></a>

$$
            q_J^2+q_{C_3\lambda_0}
                  \le C e^{-d' N_{\lambda_0}}p_{\gamma J} .
\tag{37.7 · Niveles-breves}
$$

Los factores $C_2,C_3,d'>0$ son uniformes en $\lambda_0,r_0$, pudiendo aumentarse $C_3$. La selección de $J$ puede depender de las leyes, incluido $S$. Si en cada par de niveles consecutivos se tuviera $q_J^2> e^{-d' N_{\lambda_0}}p_{\gamma J}$, escribiendo $x_l=-\log p_l$ resultaría

<a id="eq-38-08"></a>

$$
                   x_{\gamma J}>2x_J-d'N_{\lambda_0}-2\log C_1 .
\tag{37.8}
$$

Tomamos $d'<d/4$. Con $\sigma$ suficientemente pequeña, la iteración daría $x_{\gamma^m\lambda_0}\ge2^{m-1}d N_{\lambda_0}$. Esto contradice el techo $C'\gamma^{m(2-\omega)}N_{\lambda_0}$ a cierto $m$ fijo grande, pues $\gamma^2<2$. Fijada la longitud de la lista, se elige $C_3>\gamma C_2$ suficientemente grande para pagar el otro término por [(Costos-breves)](#eq-38-06) y la cota inferior de [(Tasa-breve)](#eq-38-02). Toda la lista se fija antes de reducir $\sigma$.

<a id="sec-38-60"></a>

#### 37.3. Condicionar en el exterior

Fijemos $C\ge1$, $a>0$. Usamos $\lambda_0=100(C+1)$ y [(Niveles-breves)](#eq-38-07), con $M=C_3\lambda_0$. Pondremos $w(x)=(1+|x|)^{3/4}$. Con excepción de un conjunto de probabilidad $\le\sigma^a$ de los relojes **exteriores** a $K_0$, al muestrear sólo $K_0$ con la ley ordinaria se pueden conseguir simultáneamente los éxitos siguientes con probabilidad condicional al menos $p>0$, uniforme en $S$ a $\sigma$ fija.

1. Hay una trayectoria dentro de $K_0$ con $U\ge\gamma J$.
2. No existen dos con ambas puntas en $K_1$, cobros disjuntos y $U\ge J$ cada una.
3. Toda la que visite $K_0$ y tenga una punta fuera de $K_1$ cumple

<a id="eq-38-09"></a>

$$
                          U<-10C[w(x)+w(y)] .
\tag{37.9 · Desvío}
$$

4. Todo camino con ambas puntas en $K_1$ tiene $U\le M$.
5. Para cada salida de $K_1$ hay una entrada de $K_1$ enlazada con ella a $U\ge-M$.

El primer éxito sólo mira dentro del núcleo $K_0$ y tiene probabilidad $p_{\gamma J}$. Por [(BK)](#eq-01-16) la probabilidad ordinaria de fallo del segundo es a lo sumo $q_J^2$, pues las listas de cobros certifican el evento de premio alto. El cuarto falla a lo sumo con probabilidad $q_M$. Para el tercero basta [(Excursión-breve)](#eq-38-04), ya que $D\ge9r_0$ y $|x|,|y|\le D+r_0$. Juntando [(Niveles-breves)](#eq-38-07) y la cota inferior de [(Costos-breves)](#eq-38-06), la probabilidad de fallo en 2, 3 o 4 es a lo sumo $C' e^{-d' N_{\lambda_0}}p_{\gamma J}$, reduciendo $d'$ si es necesario. Por Markov su probabilidad condicional dado el exterior es $\le p_{\gamma J}/4$ salvo una excepción exterior $\le\sigma^a/2$.

En 5 basta elegir la fila de entrada por redondeo hacia el interior del desplazamiento característico. Se cubre $K_1$ con $O(1+R/R_t)$ celdas y se usa [(Puentes)](#eq-23-08) en ambas ventanas de cada celda ampliando el radio propio por una constante. Como $B_t/B\le C'\sigma^\theta$, con un orden de momento suficientemente grande el fallo cuesta menos que cualquier potencia prefijada de $\sigma$, incluyendo el fallo de acceso para $S$ grande. Por Markov la probabilidad condicional de este fallo es $\le1/4$ salvo otro costo exterior $\le\sigma^a/2$. En todo otro exterior la asociación en los relojes del núcleo da probabilidad condicional $\ge3p_{\gamma J}/4$ para la intersección de 1 y 5, pues los dos requisitos son crecientes. Descontando 2, 3 y 4 queda $\ge p_{\gamma J}/2$, acotada inferiormente por una constante positiva según [(Costos-breves)](#eq-38-06) y las cotas de $N_l$ a $\sigma$ fija. Los requisitos 3 y 4 también se pueden exigir en una losa original ordinaria, antes del reemplazo, con costo de fallo menor que cualquier potencia prefijada de $\sigma$.

<a id="sec-38-79"></a>

#### 37.4. Efecto en los ganadores y en el perfil

Escribamos $h_-(x)$ y $h_+(y)$ para las alturas centradas y **divididas por $B$** en los dos cortes de la losa original, con la misma ancla. Es decir, antes de dividir se agrega $ri-ju$ en fila $i$ a tiempo $u$ y se resta una misma constante, de modo que la propagación usa $U$. Supongamos

<a id="eq-38-10"></a>

$$
  |h_-(x)-b|\le Cw(x),\qquad |h_+(y)-b|\le Cw(y)
\tag{37.10 · Dos-cortes}
$$

con una misma constante $b$. Para una lista de premios posteriores $P$, permitiendo prohibiciones por valor $-\infty$, sea $F=\max_y(h_+(y)+P(y))$ finito. Exigimos

<a id="eq-38-11"></a>

$$
                h_+(y)+P(y)\ge F-C\qquad(|y|\le r_0).
\tag{37.11 · Salida-cercana}
$$

Reemplacemos los relojes de $K_0$ obteniendo los cinco éxitos. Permitamos además una variación de la entrada de norma supremo $\le1$ en estas unidades. La trayectoria de 1 asegura un valor hacia el destino de $P$ de al menos $F+\gamma J-5C-1$, ya que en el núcleo $w\le 2^{3/4}$. Una trayectoria que evita el núcleo ya era posible sin cambios de cobros y da a lo sumo $F+1$. Para una visita con punta exterior a $K_1$ se usa [(Desvío)](#eq-38-09) y $P(y)\le F-h_+(y)$ y se obtiene menos que $F+1$. En las puntas de $K_1$ el aporte sin el premio de la losa es a lo sumo $F+14C+1$ porque $11^{3/4}<7$. Por tanto todo ganador visita $K_0$, tiene ambas puntas en $K_1$ y satisface

<a id="eq-38-12"></a>

$$
          U\ge\gamma J-19C-2\ge J .
\tag{37.12 · Ganador-relleno}
$$

Para cualesquiera dos listas que cumplan [(Salida-cercana)](#eq-38-11), dos ganadores en el mismo relleno cobran alguna marca en común por 2. Las conclusiones sobre ganadores se entienden para máximos alcanzados, como ocurre en las aplicaciones de cono finito.

Exijamos ahora 3 y 4 también antes del reemplazo. Para la entrada **sin variar**, el cambio de todo el perfil de salida tiene norma supremo a lo sumo

<a id="eq-38-13"></a>

$$
                              M+14C .
\tag{37.13 · Cambio-perfil}
$$

Hacia cualquier fila, si el nuevo ganador evita $K_0$ no hay aumento. Si visita y alguna punta es exterior a $K_1$, el valor tras el cambio es menor que $h_+(y)$ por [(Desvío)](#eq-38-09) y [(Dos-cortes)](#eq-38-10). En las demás visitas sirve 4. Para la disminución, si $y$ es exterior a $K_1$ un ganador original evitaba el núcleo por el mismo cálculo en la losa original. Para $y$ en $K_1$ basta 5 y [(Dos-cortes)](#eq-38-10). La evolución por máximos contrae la distancia supremo. Así para varias sustituciones en losas disjuntas en tiempo se suman estos costos en unidades físicas usando en cada estimación la entrada original.

<!-- prueba/39_premios.md -->

<a id="cap-39"></a>

### 38. Premios prescritos y reunión de trayectorias

Seguimos sin [(CU)](#eq-55-10), con $S,B,R,U,D$ y coordenadas transversales $x,y$ como en el capítulo anterior. En una porción de largo $aS$, $0<a\le1$ fijo, [(Todos-tramos)](#eq-24-01) a su duración completa da, para toda trayectoria y con cualquiera de las dos puntas como $x$,

<a id="eq-39-01"></a>

$$
       U\le C V a^{\theta(1-2\xi)}(1+|x|)^\xi
                               -k a^{-\theta}D,
               \qquad 0<\xi<\theta/8 .
\tag{38.1 · Trozo-breve}
$$

La variable $V$ tiene normas de todo orden acotadas con constantes independientes de $a$ a $aS\ge1$. En efecto el término positivo cambia de unidades por un factor a lo sumo $(B_{aS}/B)^{1-2\xi}$ y el descuento por el factor $B/B_{aS}$. Se aplica [(Reloj)](#eq-22-05).

<a id="sec-39-12"></a>

#### 38.1. Una reunión en el tercio medio

Para un radio de extremos $D_0$ y $J_0>0$ fijos, con probabilidad al menos $p_*>0$ uniforme para $S$ grande, se tienen a la vez estas propiedades de la losa de duración $S$.

- Cada pareja de puntas de radio $D_0$ tiene acceso y premio centrado óptimo $\ge J_0$ en unidades de $B$.
- Dos caminos cualesquiera dentro de una unidad de sus respectivos máximos cobran una marca común en el tercio medio.
- Todos los óptimos exactos de todas esas parejas pasan por un mismo sitio en un mismo instante del tercio medio.

Para probarlo, usemos en el centro temporal una losa de largo $\sigma S$, $\sigma<1/3$, con $K_0$ de centro cero y radio $r_0<1/10$. En los intervalos complementarios, de largos comparables a $S$, exijamos que entre los extremos exteriores de radio $D_0$ y los interiores de radio $10r_0$ haya acceso y premios óptimos en $[-C,C]$. Para los extremos exteriores de esa ventana exijamos también el techo $C-k|x|$ con el extremo interior $x$ libre. La probabilidad conjunta es $\ge3/4$ para $C$ grande y $k>0$ pequeño fijos independientemente de $\sigma$, por [(Reloj)](#eq-22-05), [(Puentes)](#eq-23-08) y [(Exceso-total)](#eq-25-01) con una punta prescrita en alguna de un número fijo de celdas.

Dentro de la losa breve, para todo camino que evita $K_0$ pedimos $U\le1+k|x|$ con $x$ la punta inicial. Es exterior a $K_0$ y su probabilidad tiende a uno al reducir $\sigma$ por [(Trozo-breve)](#eq-39-01). Impongamos el éxito exterior del capítulo anterior usando como constante $C+J_0$ en lugar de $C$, luego los éxitos de relleno del núcleo. Por independencia temporal y la probabilidad condicional del relleno el conjunto cuesta una probabilidad positiva uniforme para $\sigma$ pequeña fijada.

Todas las parejas alcanzan $\gamma J-2C\ge J_0$. Un camino que evita el núcleo da a lo sumo $2C+1$ y uno que lo visita con alguna punta exterior a $K_1$ a lo sumo $2C$ por [(Desvío)](#eq-38-09). Todo camino de los considerados dentro de una unidad del óptimo debe tener en la losa breve ambas puntas en $K_1$ y premio $\ge\gamma J-4C-1\ge J$. Por el segundo éxito de relleno, dos de ellos cobran una marca común. Consideremos el óptimo inferior entre las puntas mínimas de las dos ventanas, y el superior entre las máximas. Todo óptimo intermedio, incluso con una o ambas puntas extremas, está entre ellos en cada corte por el argumento de mínimo y máximo y la extremalidad. En la cara física posterior de una marca que los dos extremos cobran en común, todos pasan por la misma fila. Esto prueba la reunión.

<a id="sec-39-26"></a>

#### 38.2. El enunciado local

Vamos a controlar además el tamaño del premio y el costo de las trayectorias que no lo cobran. Hay $H_0>0$ fijo, uniforme en cada compacto interior de pendientes. Dados

<a id="eq-39-02"></a>

$$
     H_{\max}\ge H_0,\quad L\ge1,\quad 0<\varepsilon<1/10,\quad
     A\ge1,\quad 0<r_0<1,\quad 0<\pi<1,
\tag{38.2}
$$

tomemos uno o dos centros en $[-A,A]$ a distancia entre sí de al menos $10r_0$, con premios pedidos $H_i\in[H_0,H_{\max}]$. Para toda $\sigma$ suficientemente pequeña, en la losa de duración $\sigma S$, con $S$ suficientemente grande según $\sigma$, existen un evento $E$ local a los radios $r_0$ de los centros y otro $G$ de la losa entera tales que

<a id="eq-39-03"></a>

$$
                  \mathbb P(E)\ge p>0,\qquad
                  \mathbb P(G^c\mid E)\le\pi .
\tag{38.3 · Premios}
$$

El número $p$ puede depender de los parámetros fijos y $\sigma$, uniformemente en $S$, los centros, las alturas pedidas, la traslación y la pendiente. En $E\cap G$ se clasifica **cada** camino que recorre la losa como activo en un centro o inactivo.

- Un activo en $i$ está en su radio $r_0$ y tiene $U\le H_i+\varepsilon$. Para cada centro hay alguno con $U\ge H_i-\varepsilon$.
- Dos activos del mismo centro a nivel $\ge H_i-1$ cobran una marca en común. Esto vale también para un camino de cada uno de dos ambientes que compartan los relojes locales y las elecciones de la construcción para ese centro.
- Todo inactivo satisface, con cualquiera de las puntas como $x$,

<a id="eq-39-04"></a>

$$
                        U\le\varepsilon(1+|x|)^\xi-LD .
\tag{38.4 · Inactivo}
$$

<a id="sec-39-50"></a>

#### 38.3. Componentes de dos tamaños

Reservamos $m\ge2$ componentes de duración $\delta S$ cada uno, alternando con $m-1$ conectores de la misma duración entre sí. Se trabajará con $\delta<\sigma/(2m)$. Para cada centro y componente fijamos un núcleo de radio $b/10$ y una banda de control de radio $b$, mucho menor que $r_0$.

En un componente que se va a utilizar, aplicamos [(Niveles-breves)](#eq-38-07) con fracción $\delta$ y esos dos radios, a nivel inicial $\lambda_0$. Pedimos el éxito del núcleo a nivel $\gamma J$. Tomamos $V_*$ igual al máximo de $U$ entre los caminos contenidos en la banda de control que visitan el núcleo. En el éxito se tiene $V_*\ge\gamma J$. Excluimos $V_*>C_3\lambda_0$ y dos caminos **contenidos** en la banda de control con premios $\ge J$ y cobros disjuntos. Por [(BK)](#eq-01-16) y [(Niveles-breves)](#eq-38-07) esto cuesta una fracción $o_\delta(1)$ de $p_{\gamma J}$. Para una precisión $\lambda>0$ que fijaremos, podemos exigir además

<a id="eq-39-05"></a>

$$
              v\le V_*\le v+\lambda,\qquad
                  \gamma J\le v\le C_3\lambda_0 ,
\tag{38.5}
$$

para un $v$ determinista, manteniendo probabilidad al menos $c_{\lambda,\lambda_0}p_{\gamma J}$. Se parte el rango en intervalos de longitud a lo sumo $\lambda$, eligiendo el primero con masa suficiente. Esta fracción es fija, independiente de las escalas y radios. Todas las condiciones impuestas son locales a la banda de control.

Para el primer componente se usa $\lambda_0=20$, de modo que $v\ge J+4$ y $v\le20 C_3$. Elegimos $H_0>20 C_3+2$. Para los posteriores se usa $\lambda_0=l_*=\varepsilon/(100C_3)$, dando representantes en $[\gamma l_*,\varepsilon/100]$. Un componente pequeño puede omitirse en un centro. En ese caso no se designa núcleo allí y se pide sólo una conexión de valor $\ge-\lambda$ entre las dos filas más cercanas al centro en los cortes de ese componente, sin salir de la banda de control. Su probabilidad es al menos $1/2$ tomando $\delta$ suficientemente pequeña y $S$ grande. En efecto, por [(Puentes)](#eq-23-08) y acceso basta pagar el escape con premio $\ge-\lambda$ por [(Excursión-breve)](#eq-38-04).

<a id="sec-39-63"></a>

#### 38.4. Componer

Fijamos $m$ con $(m-1)\gamma l_*>H_{\max}$ y ponemos $d=2m-1$, el número de trozos. Sea $\lambda$ tan pequeña que $d\lambda\le\varepsilon/100$. Escogeremos $\sigma$ pequeña, después $b$ pequeño con

<a id="eq-39-06"></a>

$$
            mb\le r_0/10,\qquad b\le(\sigma/(2m))^{2\Theta},
\tag{38.6}
$$

luego $\delta$ suficientemente pequeña y por último $S$ grande. La duración de cada conector es $aS$ con $a=(\sigma-m\delta)/(m-1)$ entre $\sigma/(2m)$ y $\sigma$. En cada centro pedimos poder conectar todas las parejas de la banda de control con pérdida a lo sumo $\lambda$, sin salir de su radio $r_0$. Esto tiene probabilidad al menos $1/2$. En efecto $b R/R_{aS}$ está acotado y $B_{aS}/B\le C\sigma^\theta$ por [(Reloj)](#eq-22-05). Aplicamos [(Puentes)](#eq-23-08) y acceso, descontando la probabilidad de una excursión con premio $\ge-\lambda$ y oscilación $\ge r_0/2$ por [(Excursión-breve)](#eq-38-04). Esta última cota sólo usa $b\le r_0/2$. Los requisitos para los conectores se logran uniformemente al reducir $\sigma$ antes de elegir $b,\delta$.

En cada centro elegimos los representantes de los componentes antes de exigir la altura $H_i$. Conservamos el primero y el prefijo de pequeños hasta que la suma de los representantes llegue o supere $H_i$, omitiendo los demás. Así la suma pertenece a $[H_i,H_i+\varepsilon/100]$. Las elecciones dependen de las leyes y los parámetros, sin mirar los relojes. El evento $E$ es la conjunción de los requisitos de componentes elegidos, omitidos y conectores. Por disjunción de las regiones, independencia, [(Costos-breves)](#eq-38-06) y las cotas de $N_l$ a $\delta$ fija, su probabilidad está acotada inferiormente como se afirmó. En $E$ concatenamos en cada centro caminos que realizan $V_*$ con los puentes de los omitidos a través de los conectores. Se gana al menos $H_i-d\lambda$ en el radio $r_0$.

<a id="sec-39-74"></a>

#### 38.5. Los relojes de fondo

Sean $e>0$ pequeño y $L'$ grande, ambos fijados antes de $\sigma$. Para cada trozo pedimos que se cumpla, con ambas puntas como referencia,

<a id="eq-39-07"></a>

$$
                        U\le e(1+|x|)^\xi-L'D
\tag{38.7 · Fondo}
$$

para todos los caminos del trozo salvo los que visitan un núcleo designado y tienen oscilación $D<b/2$. No hay núcleos designados en los conectores. La reunión de todos estos requisitos define $G$.

Para los caminos que no visitan núcleos designados usamos [(Trozo-breve)](#eq-39-01). Justifiquemos su uso bajo el condicionamiento. En un componente reemplacemos provisionalmente todos sus núcleos designados por relojes ordinarios independientes. Dado $E$, la ley del fondo así completado tiene densidad acotada respecto de su ley ordinaria por una constante independiente de $\delta,b,\sigma,S$. En efecto para controlar una integral no negativa del exterior de esos núcleos y de las muestras frescas mantengamos en los centros no omitidos sólo el éxito del núcleo original y olvidemos toda condición restante. La probabilidad de la condición retenida es el producto de los $p_{\gamma J}$, independiente de todo el fondo completado. El denominador en ese componente es al menos el mismo producto por las fracciones $c_{\lambda,\lambda_0}$ de los centros designados y factores $1/2$ por los omitidos. En los conectores basta un factor de densidad cuatro. Los demás trozos se cancelan por independencia.

Por tanto, para cada conector hacemos el error condicional tan pequeño como sea necesario al disminuir $\sigma$, y en cada componente al disminuir $\delta$ después de $b$. Los caminos que evitan todos los núcleos del trozo no cambian factibilidad ni premio al completar. Esto basta sin guardar las muestras frescas.

Para los caminos que visitan núcleos y tienen oscilación $\ge b/2$ hay otro cálculo. Fallar [(Fondo)](#eq-39-07) implica $U\ge-L'D$. El costo ordinario de un fallo en un componente es por [(Excursión-breve)](#eq-38-04) $o_\delta(1)e^{-M N_l}$ para cualquier $M$ fijo, con $l>0$ fijo en la duración del componente. Al condicionar en los eventos de ese componente, incluso con dos centros, el costo en densidad es a lo sumo $C\exp(C' N_l)$ por [(Costos-breves)](#eq-38-06) y [(Tasa-breve)](#eq-38-02) para la lista fija. Escogemos $M>C'$ y reducimos $\delta$. Por unión en los $d$ trozos conseguimos $\mathbb P(G^c\mid E)\le\pi$.

<a id="sec-39-89"></a>

#### 38.6. Verificación de los premios

Un cobro localizado es un trozo con visita a un núcleo designado y oscilación $<b/2$. Permanece en la banda de control de ese centro y su valor está acotado por $v+\lambda$. Llamamos activo en $i$ a un camino contenido en el radio $r_0$ de ese centro con al menos un cobro localizado en él. Los demás caminos son inactivos. En $E\cap G$ los trozos no localizados cumplen [(Fondo)](#eq-39-07).

Pongamos $M_0=2(H_{\max}+\varepsilon)+2$, mayorante del total de los premios localizados aun si se cobran en centros distintos. Tomamos

<a id="eq-39-08"></a>

$$
 \begin{gathered}
       L'\ge 10L+100(M_0+1)/r_0,\qquad
       d e (3+A)^\xi\le\min(\varepsilon/100,\gamma l_*/10).
 \end{gathered}
\tag{38.8}
$$

Los ganadores de $V_*$ son localizados, pues con oscilación $\ge b/2$ la cota [(Fondo)](#eq-39-07) daría un valor inferior a $\gamma l_*$. Por eso el camino concatenado en cada centro es activo. Un activo sólo puede tener cobros localizados en su propio centro y su premio es a lo sumo

<a id="eq-39-09"></a>

$$
                   H_i+\varepsilon/100+d\lambda+d e(3+A)^\xi.
\tag{38.9}
$$

Si alcanza $H_i-1$ tiene que cobrar en el primer componente a nivel al menos $J$, pues en otro caso se perderían al menos cuatro frente al primer representante, salvo los errores ya sumados. La exclusión de dos certificados disjuntos en ese componente da la marca común. La clasificación y la verificación de dicha exclusión para los activos se hacen con los relojes del radio $r_0$, lo que prueba la afirmación para dos ambientes.

Para un camino sin cobros localizados sumamos [(Fondo)](#eq-39-07) con $|x'|\le |x|+D$ en cada punta intermedia y

<a id="eq-39-10"></a>

$$
              (1+|x|+D)^\xi\le (1+|x|)^\xi+1+D .
\tag{38.10}
$$

La suma $D_b$ de las oscilaciones de los trozos no localizados es entonces al menos $D$, lo que da [(Inactivo)](#eq-39-04). Si hay un cobro localizado y el camino es inactivo, ha salido del radio $r_0$ de ese centro. Así $D\ge r_0-b$ y $D_b\ge D-mb\ge3D/4$. Ahora

<a id="eq-39-11"></a>

$$
     U\le M_0+de[(1+|x|)^\xi+1+D]-3L'D/4
                         \le\varepsilon(1+|x|)^\xi-LD .
\tag{38.11}
$$

Esto termina la prueba en ambos sentidos de referencia de la punta.

Finalmente, dado el exterior de una región determinista de la losa que contenga los radios de los centros, la probabilidad de $E$ no cambia. Salvo un conjunto de exteriores de probabilidad $\le\sqrt\pi$, la probabilidad condicional de fallo de $G$ dado el exterior y $E$ es $\le\sqrt\pi$ por Markov. Para varias opciones prefijadas se suman los errores. También se aplica a dos experimentos con exteriores distintos si la región común se sortea con la ley ordinaria dados los dos exteriores juntos. Para un mismo requisito local compartido se usa entonces la suma de ambos errores.

<!-- prueba/40_pasado.md -->

<a id="cap-40"></a>

### 39. Control del perfil con una porción acotada del pasado

Sea $h(t,i)=h_i(t)+ri-jt$ la altura centrada a la pendiente de referencia en equilibrio estacionario ordinario, con una única ancla aditiva. Las constantes siguen siendo uniformes en compactos interiores. Para un corte determinista $t_*$ y un intervalo determinista $I$ de filas de longitud $L$ suficientemente grande, el fallo de

<a id="eq-40-01"></a>

$$
                      \operatorname{osc}_I h(t_*,\cdot)\le b\sqrt L
\tag{39.1}
$$

con $b\ge b_0$ se puede cubrir casi seguramente por sucesos $E_k$, $k\ge0$, tales que

<a id="eq-40-02"></a>

$$
 \begin{gathered}
         s_k=2^k b^2 t_r(\sqrt L),\qquad
         E_k\in\sigma\{N_i\text{ en }[t_*-2s_k,t_*]:i\in\mathbb Z\},\\
                        \mathbb P(E_k)\le C_q(b2^k)^{-q}\qquad(q>0).
 \end{gathered}
\tag{39.2 · Pasado-acotado}
$$

La historia del equilibrio anterior a esa porción del pasado no hace falta para decidir $E_k$. Damos una construcción usando sólo rectas deterministas como comparadores.

<a id="sec-40-18"></a>

#### 39.1. Velocidades y radios de las rectas

A edad $s_k$ iniciamos en las mismas marcas las dos rectas de alturas $-z_k^\pm i$ con

<a id="eq-40-03"></a>

$$
            u_k=L^{-1/2}(b2^k)^{-\theta/2},\qquad z_k^\pm=r\pm u_k .
\tag{39.3}
$$

Al comparar dos horizontes $s_k,2s_k$ usamos sus respectivos datos iniciales y la evolución ordinaria. Sea $B'=B_{s_k}(r)$, $R'=(B')^2$, $a=u_k B'$ y $A=w_{u_k}(r)/w_{1/B'}(r)$. Por [(Reloj)](#eq-22-05) y [(Radios)](#eq-22-01)

<a id="eq-40-04"></a>

$$
      a\ge d(b2^k)^{\theta/2},\qquad A\ge d a^\alpha,\qquad
      s_k w_{u_k}(r)=A R'.
\tag{39.4}
$$

Se aumentan $b_0$ y el umbral de $L$ para trabajar siempre en la ampliación compacta y con el reloj sin truncar. La distancia entre las velocidades de las rectas del mismo signo a niveles $k,k+1$ es al menos $d w_{u_k}(r)$. En efecto, el intervalo de precios entre ellas tiene longitud $(1-2^{-\theta/2})u_k$ y su parte central tiene masa comparable a $w_{u_k}(r)$ por [(Radios)](#eq-22-01) y comparación de centros. Vale el mismo minorante entre cada precio de nivel $k$ y el precio central.

Para todos esos precios $z$ incluido $r$,

<a id="eq-40-05"></a>

$$
                     R_{2s_k}(z)\le C a^{-\alpha}A R' .
\tag{39.5 · Comparador-remoto}
$$

La restricción superior en $a$ usada para otros fines en los puentes es innecesaria aquí. En efecto, $w_{1/B'}(z)\le C a^{-\alpha} w_{u_k}(z)\le C' a^{-\alpha} w_{u_k}(r)$ por [(Radios)](#eq-22-01) e inclusión, pues $|z-r|\le u_k$ es pequeño. Para $b'=C_0 (a^{-\alpha}A)^{1/2}B'\ge B'$ con $C_0$ suficientemente grande,

<a id="eq-40-06"></a>

$$
         2s_k w_{1/b'}(z)\le (b')^2
\tag{39.6}
$$

y basta invertir el reloj.

<a id="sec-40-43"></a>

#### 39.2. Encerrar los incrementos

Consideremos el elegido inferior hacia cada sitio de $I$ desde la recta de precio $z$ inicializada a edad $s_k$ o $2s_k$ según corresponda. El soporte inicial es infinito, pero los conos son finitos y valen la elección consistente y el orden en el destino. Hacia cada uno de los dos destinos extremos, para toda la duración $s$ de esa recta, el premio centrado a precio $z$ tiene la ley de $W_s(z)-s v(z)$ por traslación. Por [(Tránsito-propio)](#eq-22-06) y [(Celda)](#eq-22-07) en ese precio, con fallo $\le C_p H^{-p}$, $H\ge1$, toda la trayectoria está a distancia a lo sumo $C H R_s(z)$ de la característica hacia ese destino. Esta estimación es válida en el corte intermedio del horizonte largo. No se supone que una recta ya evolucionada sea un equilibrio.

Por [(Comparador-remoto)](#eq-40-05), tomando $H$ igual a un múltiplo pequeño de $a^\alpha$, cada una de las dos posiciones extremas a edad $s_k$ está a menos de una fracción prefijada pequeña de $A R'$ de su centro predicho. La misma cota vale para el verdadero equilibrio a precio $r$ por [(Tránsito-propio)](#eq-22-06). El costo de cada fallo es $\le C_q(b2^k)^{-q}$ a orden arbitrario. La separación predicha entre dos precios a comparar es $\ge d A R'$ antes de permitir que los destinos varíen, y $L\le R'$ con $A$ grande. Por orden en cada familia, salvo ese mismo costo, **todas** las posiciones a edad $s_k$ de la pendiente mayor quedan a la izquierda de todas las de la menor.

Para dos sitios $i<j_1$ de $I$, el incremento final desde $i$ hasta $j_1$ es entonces menor o igual para la pendiente mayor que para la menor. En efecto, tomamos el elegido hacia $j_1$ para la pendiente mayor y hacia $i$ para la menor. En el tramo desde edad $s_k$ al presente se encuentran. Intercambiamos las colas después del encuentro, conservando la suma de premios y las dos contribuciones anteriores al tramo, aunque los horizontes de inicio no coincidan. La suma de los valores óptimos con los destinos permutados sólo puede ser mayor. El orden de los incrementos persiste al usar el mismo centrado de precio $r$.

En $E_k$ incluimos los fallos de orden a edad $s_k$ entre las rectas de niveles $k,k+1$ para cualquiera de los dos signos. Usan sólo el intervalo indicado en [(Pasado-acotado)](#eq-40-02). Los fallos al comparar el nivel $k$ con el equilibrio verdadero **no** se incluyen en $E_k$. Como sus probabilidades son sumables, casi seguramente la comparación con el equilibrio vale para todo $k$ suficientemente grande. Si no hay fallos de orden entre rectas, los intervalos de incrementos que dan los dos signos se encajan, pues $u_k$ decrece. Así los incrementos del equilibrio verdadero en $I$ están entre los de las dos rectas del nivel cero.

<a id="sec-40-54"></a>

#### 39.3. El primer horizonte

En $E_0$ agregamos la excepción a la oscilación $\le b\sqrt L$ de cada una de estas dos salidas de recta, centradas a $r$. Para $z=z_0^\pm$ se tiene $t_z(\sqrt L)\asymp t_r(\sqrt L)$ por inclusión y [(Radios)](#eq-22-01), pues $|z-r|\le L^{-1/2}$. En particular

<a id="eq-40-07"></a>

$$
       \sqrt L\le B_{s_0}(z)\le C b^{2\Theta}\sqrt L
\tag{39.7}
$$

por [(Reloj)](#eq-22-05) y $b$ suficientemente grande. La salida anclada al plano $-zi+s_0 v(z)$ es exactamente el premio máximo centrado con origen libre a ese precio. Para **todos** los destinos de $I$ simultáneamente su parte positiva está controlada en cada norma $p$ por $C_p B_{s_0}(z)$ por [(Exceso-total)](#eq-25-01), pues $I$ entra en un radio propio. Para la parte negativa se compara desde una sola fila de entrada, la más cercana a la característica hacia el centro del intervalo. Por [(Puentes)](#eq-23-08) esto da la misma cota en acceso total, con fallo de acceso $\le C e^{-d s_0}$, que descontamos como evento aparte. El cambio de centrado cuesta a lo sumo $u_0 L\le\sqrt L$ en oscilación. Como $2\Theta<1$, Markov a orden suficientemente grande da probabilidad $\le C_q b^{-q}$ a esta excepción, incluido el fallo de acceso. Las dos oscilaciones a nivel cero acotan todos los incrementos reales por el encaje. Esto prueba [(Pasado-acotado)](#eq-40-02).

<!-- prueba/41_coronas.md -->

<a id="cap-41"></a>

### 40. Controles simultáneos en muchas escalas

En el equilibrio ordinario fijemos $0<a_1<a_2$ y $A_0,M,\epsilon>0$. Sea $N=\log_2 n$ y consideremos hasta $n^{A_0}$ centros deterministas $(z,u_0)$ de fila y tiempo, y los índices enteros $a_1 N\le j_1\le a_2 N$. Para cada índice escribimos $S=2^{j_1}$, $B=B_S$, $R=R_S$. La caja es el intervalo $|t-u_0|\le4S$ con todas las filas. La posición transversal física de la fila $i$ es $x=i-z-c(t-u_0)$. En este capítulo indicamos explícitamente cuándo la dividimos por $R$. Las alturas $h(t,i)$ están centradas, sin dividir por $B$.

Con probabilidad $1-O(n^{-M})$, para **cada** centro, salvo a lo sumo $\epsilon N$ índices, valen en toda la caja los controles siguientes con constantes fijas. Se admite $r$ en cualquier compacto interior.

- Para toda trayectoria en cualquier subintervalo de duración $s$, con una de sus puntas en posición $x$ y oscilación transversal $D$ **dividida por $R$**, ponemos $\delta=(1+s)/S$. Entonces

<a id="eq-41-01"></a>

$$
            Z_r/B+k_*\delta^{-\theta}D
                       \le C\delta^{\theta/2}(1+|x|/R)^\xi,
              \qquad 0<\xi<\theta/8 .
\tag{40.1 · Fondo-caja}
$$

Desde cada fila de entrada existe una trayectoria con $-Z_r$ en lugar de $Z_r$ y $x$ la posición de esa fila. Hay también tal trayectoria hacia cada fila de salida con $x$ su posición.

- Con una sola constante aditiva $b_*$ para toda la caja,

<a id="eq-41-02"></a>

$$
                   |h(t,i)-b_*|\le C B(1+|x|/R)^{3/4}.
\tag{40.2 · Entorno}
$$

Todos estos controles admiten las dos caras de las marcas con la convención de aditividad.

<a id="sec-41-22"></a>

#### 40.1. Sumar por coronas temporales

Por cada $k\ge0$ tomemos los dos intervalos situados a distancias temporales del centro entre $2^k$ y $2^{k+1}$. Incluimos a $k=0$ el intervalo interior de longitud dos. Denotemos por $W_k$ el máximo de las constantes aleatorias de [(Todos-tramos)](#eq-24-01) y [(Conexión)](#eq-24-02) en estos dos o tres intervalos, con el mismo eje y usando las unidades de cada duración. Las constantes se pueden tomar funciones sólo de los relojes del respectivo intervalo, pues todas las pruebas allí se hacen en él. Por ejemplo, se puede tomar el menor entero suficiente para las desigualdades simultáneas, por agotamiento de filas y tiempos racionales con sus límites laterales en los recintos finitos. Así las $W_k$ son independientes entre índices y tienen momentos uniformes de todo orden. Para la caja de índice $j_1$ exigimos

<a id="eq-41-03"></a>

$$
            W_k\le L_0\,2^{(j_1+2-k)\theta/16}
                          \qquad (0\le k\le j_1+1).
\tag{40.3 · Interior}
$$

Para cada $k$ hasta $a_2N+1$ el número de índices en que puede fallar esta condición por su causa es a lo sumo

<a id="eq-41-04"></a>

$$
              \left(3+(16/\theta)\log_2^+(W_k/L_0)\right)
                        \mathbf1_{\{W_k>L_0\}} .
\tag{40.4}
$$

Los momentos exponenciales de estas variables a cualquier parámetro fijo tienden uniformemente a uno al aumentar $L_0$ por las normas de $W_k$. Por Chernoff aplicado a su suma, tomando primero el parámetro suficientemente grande según $M,A_0,a_2,\epsilon$ y luego $L_0$ grande, la probabilidad de más de $\epsilon N/3$ fallos por centro es $O(n^{-M-A_0-2})$.

Cortemos una trayectoria por los intervalos de las coronas. Para la afirmación de existencia unimos conexiones sucesivas desde el extremo prescrito, que puede ser el final. Todo extremo intermedio está a distancia transversal como máximo $D_* R$ del prescrito, donde $D_*$ es la suma de las oscilaciones de los trozos en unidades $R$, de modo que $D_*\ge D$. Para un trozo de longitud $s_k'$ en un intervalo de duración $T_k=2^k$ ponemos $\sigma_k=T_k/S$. La excepción de duración dos en el centro sólo cambia factores fijos. En las unidades $B,R$ de la caja y en [(Interior)](#eq-41-03), el término positivo lleva, aparte de $C L_0 (1+|x|/R+D_*)^\xi$, un factor a lo sumo

<a id="eq-41-05"></a>

$$
   C\sigma_k^{-\theta/16}
       (B_{T_k}/B)^{1-2\xi}
       \min(1,\delta/\sigma_k)^{3\theta/4}.
\tag{40.5}
$$

En efecto la duración relativa con redondeo en el trozo es $\le\min(2,\delta/\sigma_k)$ y la posición se cambia de escala usando $R/R_{T_k}$. Si $T_k>S$ las unidades son comparables. La suma de los factores es $O(\delta^{\theta/2})$ por [(Reloj)](#eq-22-05) y la suma geométrica a ambos lados de $\sigma_k=\delta$, ya que $\theta(1-2\xi-1/16)>3\theta/4$. El factor del descuento sobre la oscilación de cada trozo en unidades $R$ es al menos

<a id="eq-41-06"></a>

$$
              d(B/B_{T_k})((1+s_k')/T_k)^{-\theta}
                        \ge d'\delta^{-\theta}.
\tag{40.6}
$$

En el término positivo se absorbe $C L_0\delta^{\theta/2}D_*^\xi$ en la mitad del descuento total más $C_{L_0}\delta^{\theta/2}$ por $\xi<1$, $\delta\le9$. La suma de premios es exacta. Esto prueba [(Fondo-caja)](#eq-41-01) y los dos enlaces.

<a id="sec-41-51"></a>

#### 40.2. Un fallo espacial y el pasado que necesita

En el corte $t_0=u_0-4S$ sea $b_*$ la altura centrada de una fila de posición más cercana a cero. Para controlar [(Entorno)](#eq-41-02) allí usamos intervalos centrados en esa fila de longitudes $L_m=4\cdot 2^m R$, $m\ge0$. En [(Pasado-acotado)](#eq-40-02) usamos $b=L_0 2^{m/4}$. La oscilación permitida es $2 L_0 B\,2^{3m/4}$, suficiente para [(Entorno)](#eq-41-02) en ese corte tomando para cada posición el menor intervalo que la contenga.

Para cada par $k,m\ge0$ el costo de suceso de cobertura de un fallo es

<a id="eq-41-07"></a>

$$
       \le C_q(2^k L_0 2^{m/4})^{-q}
\tag{40.7}
$$

y sólo se usan relojes en las últimas

<a id="eq-41-08"></a>

$$
              C 2^k L_0^2 2^{m(1/2+1/(2\theta))} S
\tag{40.8}
$$

unidades antes del corte $t_0$. La segunda cota usa $B_S=\sqrt R$ e [(Reloj)](#eq-22-05) para acotar $t_r(\sqrt{L_m})/S$. Asociamos al ensayo el intervalo de enteros $[j_1,j_1+l]$ con

<a id="eq-41-09"></a>

$$
           l=\lceil C'+k+2\log_2 L_0+(1/2+1/(2\theta))m\rceil .
\tag{40.9}
$$

Con $C'$ fijo grande, ensayos de intervalos disjuntos usan relojes disjuntos, pues el tiempo más remoto del primero respecto de $u_0$ queda a distancia menor que $4\cdot 2^{j_1+l+1}$. Agrupando por $j_1,l$ los costos quedan acotados por $C_q'2^{-q(l+1)}$ para todo $q$ fijo y $l\ge\log_2 L_0$, elevando el orden inicial. En efecto $l+1\le C''(1+k+\log_2 L_0+m/4)$ y el número de parejas por $l$ es a lo sumo polinómico en $l+1$.

Si fallan más de $\epsilon N/3$ índices, tomamos un intervalo testigo por índice y seleccionamos una subfamilia disjunta eligiendo cada vez uno de longitud máxima y descartando los que lo tocan. Los descartados junto con el elegido se cubren por su dilatación triple. La suma de cardinales $l+1$ de los elegidos es por tanto mayor que $\epsilon N/9$. Para cualquier familia disjunta prefijada se pueden multiplicar sus cotas de probabilidad. Sumando en las familias, con $a>0$ pagamos $2^{-a\epsilon N/9}$ y multiplicamos cada costo por $2^{a(l+1)}$. La suma de estos productos se mayora por

<a id="eq-41-10"></a>

$$
          \left(1+\sum_{l\ge\log_2 L_0}
               C_q'2^{-(q-a)(l+1)}\right)^{1+a_2 N}
\tag{40.10}
$$

al liberar la disjunción después de la estimación. Se toman $a$ grande, $q>a+1$ y finalmente $L_0$ grande. Resulta otra probabilidad $O(n^{-M-A_0-2})$.

Para propagar [(Entorno)](#eq-41-02) desde $t_0$ por [(Caminos)](#eq-01-02), consideremos una posición final $x$. En la cota superior aplicamos [(Fondo-caja)](#eq-41-01) desde la punta final, escribiendo el módulo de la posición inicial dividido por $R$ como máximo $|x|/R+D$. La penalización lineal en $D$ absorbe el crecimiento $D^{3/4}$ del dato. Para la cota inferior usamos el enlace hacia esa posición. Si $D$ es su oscilación, en la estimación de pérdida $-Z_r/B$ se conserva el mismo descuento lineal en $D$. Se absorbe de igual manera la pérdida del dato inicial y queda [(Entorno)](#eq-41-02). La unión en los centros conserva el costo buscado.

<a id="sec-41-79"></a>

#### 40.3. Pruebas de un solo lado del centro

Se puede reservar la fracción restante del presupuesto de fallos para un número fijo de grupos de ensayos, cada uno con relojes nuevos a distancias temporales de $u_0$ en $[d S,D S]$ de un solo lado, $0<d<D$ fijos. En cada grupo se exige una sola de las siguientes dos condiciones.

- Los eventos son medibles hasta el fin físico del intervalo y su probabilidad de fallo dada la historia hasta su comienzo es $\le p$.
- Son medibles en los relojes desde su comienzo físico y la probabilidad de fallo dados los relojes desde su fin es $\le p$.

Se requiere que $p$ se pueda fijar suficientemente pequeño sin mover $d,D$. Dividimos los índices en clases módulo $l_0$ con $2^{l_0}>D/d$. En una clase las ventanas son disjuntas. Para $m$ índices prefijados de la clase la probabilidad de que fallen todos es $\le p^m$ por la torre en la dirección correspondiente. Uniendo en clases y subconjuntos, para más de $\epsilon' N$ fallos en un grupo y centro basta el mayorante

<a id="eq-41-11"></a>

$$
                     l_0\,2^{1+a_2 N}p^{\epsilon' N/l_0}.
\tag{40.11}
$$

Se eligen las tolerancias $\epsilon'$ por grupo en el presupuesto y se obtiene el costo buscado al disminuir $p$. Dentro de cada grupo se pueden unir varias pruebas sobre los mismos relojes pagando su cantidad en el costo condicional. El número puede depender de parámetros ya fijados. No se condiciona en los éxitos de grupos anteriores.

<a id="sec-41-93"></a>

#### 40.4. Déficit y localización de los datos

El déficit de una trayectoria de $(s,i)$ a $(t,k)$ es

<a id="eq-41-12"></a>

$$
              h(t,k)-h(s,i)-Z_r(\text{trayectoria}) .
\tag{40.12}
$$

Es no negativo por [(Caminos)](#eq-01-02) y aditivo en cada corte. En una caja buena, todo camino con una de las puntas en un compacto en unidades $R$ y déficit a lo sumo $A B$ permanece en otro compacto y en todo subintervalo cumple

<a id="eq-41-13"></a>

$$
               |x(t')-x(s')|\le C_A R ((1+|t'-s'|)/S)^\theta .
\tag{40.13 · Camino-caja}
$$

En efecto [(Entorno)](#eq-41-02) y [(Fondo-caja)](#eq-41-01) aplicados al camino completo dan $D\le C_A+C'(1+D)^{3/4}$ y por tanto $D$ acotado. El déficit de cada tramo es a lo sumo $A B$. Sus dos alturas controladas dan $Z_r\ge-C_A B$ en el tramo. Al reaplicar [(Fondo-caja)](#eq-41-01) se obtiene [(Camino-caja)](#eq-41-13).

Para controlar el módulo espacial de la altura en una ventana compacta a tiempos a un solo lado del centro se puede partir de un corte anterior separado a distancia comparable y situado de ese mismo lado. Por ejemplo se puede usar $d S/2$ del lado positivo o $-2D S$ del lado negativo para las ventanas anteriores. Todos los óptimos hacia la ventana quedan en un compacto mayor por [(Camino-caja)](#eq-41-13). En el máximo para cada altura se puede entonces restringir la entrada al mismo compacto. Bastan el acceso y el módulo [(Cuatro)](#eq-26-02) de los puentes simultáneos para concluir, pagando su fallo con un grupo de pruebas del mismo lado.

El mismo truncamiento permite ensayar [(Estabilidad)](#eq-36-01) y [(Rival)](#eq-36-02) con una verdadera entrada de equilibrio reanclada en su propio corte para no usar el futuro, o en sentido inverso con listas de premios posteriores dadas por los relojes desde el corte tardío, sin usar el pasado. Una lista vacía se puede sustituir por una fija para el ensayo, usando la conclusión sólo cuando hay un candidato real. El truncamiento no altera la elección inferior si retiene el sitio de entrada elegido.

Finalmente, en los controles de las cajas se admiten escalas $\lambda 2^{j_1}$ con $\lambda$ en un compacto fijo de $(0,\infty)$, y ampliaciones por un factor fijo. Se trabaja en las cajas de índice $j_1+k_0$ que las contengan, con $k_0$ fijo suficiente, cambiando las constantes por [(Reloj)](#eq-22-05) y ensanchando el rango de índices en una cantidad fija. Para los ensayos laterales basta mantener las ventanas dentro de un intervalo fijo de razones de distancias como antes.

<!-- prueba/42_cambio.md -->

<a id="cap-42"></a>

### 41. Pérdida al cambiar de destino

Trabajamos en el equilibrio ordinario, con el desempate inferior y los dos destinos $0,n$ a tiempo cero. Sean $X,Y$ las respectivas trayectorias y $(i,u)$ su separación según la convención del capítulo de la palabra. Escribimos sus posiciones en filas físicas, tomando la posterior en las marcas. La altura $h(t,z)=h_z(t)+rz-v(r)t$ y los premios $Z_r$ se usan centrados, sin dividir por la unidad de altura. Ponemos $F=h(0,0)$ y $P_t(z),Q_t(z)$ para los máximos de premio centrado desde la fila $z$ a tiempo $t$ hacia $0,n$ respectivamente. Usamos $-\infty$ sin acceso.

<a id="sec-42-5"></a>

#### 41.1. El problema de frecuencia

El costo de pasar por la rama derecha para llegar al primer destino es

<a id="eq-42-01"></a>

$$
                   D(t)=F-h(t,Y_t)-P_t(Y_t),
                        \qquad u\le t\le0 .
\tag{41.1}
$$

Es no negativo, no decreciente y $D(0)=+\infty$. En efecto entre dos cortes se puede seguir $Y$ con incremento exacto de la altura. Para $D(t)$ finito sea $W(t)$ la continuación inferior desde $Y_t$ hasta el destino cero. En su dominio

<a id="eq-42-02"></a>

$$
                        X\le W(t)\le Y .
\tag{41.2}
$$

Para la primera desigualdad se ordenan por los orígenes en el corte $t$ los óptimos hacia un mismo destino y para la segunda por los destinos con el mismo origen. El segmento de un elegido inferior hasta su destino es a su vez el inferior con ese comienzo, pues se lo podría sustituir. Análogamente $W(t_1)\le W(t_2)$ en el dominio común si $t_1\le t_2$ y ambos existen.

Si $D(t')>D(t)$, $t'>t$, ningún óptimo desde $Y_t$ a cero puede estar en $Y$ desde $t'$ en adelante. De ocurrir un encuentro, se podría seguir $Y$ hasta el encuentro con el mismo valor, pues el segmento de $Y$ entre dos puntos suyos es óptimo. Se pagaría a lo sumo $D(t)$ pasando por $Y_{t'}$. Esto incluye ambos lados de marcas posteriores a $t'$ y la cara posterior en $t'$.

Usamos $N=\log_2 n$, $S_j=2^j$, $B_j=B_{S_j}(r)$, $R_j=B_j^2$ cuando $j$ es índice, y $T_n=t_r(\sqrt n)$. Para $0<a<b<1/(2\Theta)$ y $\eta>0$ fijos existen $\delta,\kappa>0$ tales que con probabilidad $1-O(n^{-\kappa})$ se tiene

<a id="eq-42-03"></a>

$$
 \begin{gathered}
      u+2^{bN}<0,\qquad
      \#\{j\in[aN,bN]\cap\mathbb Z:\ D(u+S_j)<\delta B_j\}
                   \le\eta N .
 \end{gathered}
\tag{41.3 · Cambio-destino}
$$

Es una cota de frecuencia, localmente uniforme en el precio. El punto de referencia es aleatorio y la potencia en el error se obtiene después de considerar muchas escalas juntas.

<a id="sec-42-31"></a>

#### 41.2. Volumen y escalas de preparación

Sea $\epsilon>0$ pequeño según $\eta,\theta,\Theta,a,b$, con $\epsilon<(1/(2\Theta)-b)/2$. Se precisará su elección antes de usar las constantes de los ensayos. Podemos exigir

<a id="eq-42-04"></a>

$$
     n^{-\epsilon/2} T_n\le |u|\le n^\epsilon T_n,\qquad
                         |i-cu|\le n^{1+\epsilon}
\tag{41.4 · Volumen}
$$

excepto con probabilidad $O(n^{-\kappa_0})$ para algún $\kappa_0>0$. Son las estimaciones **ordinarias** de la prueba de [(Zona)](#eq-34-04). Con [(Orígenes)](#eq-33-06) se controla la separación antigua por $C n^{-2\theta\epsilon}$. La demasiado reciente exige orígenes coincidentes en una escala de radio $\le Cn^{1-\theta\epsilon}$ y se paga por confinamiento, al igual que el desplazamiento excesivo observado hasta antigüedad $2n^\epsilon T_n$, de radio $\le C n^{1+2\Theta\epsilon}$.

Por [(Reloj)](#eq-22-05), $d n^{1/(2\Theta)}\le T_n\le C n^{1/(2\theta)}$. Consideramos el rango

<a id="eq-42-05"></a>

$$
          aN\le j\le J_*=\lfloor\log_2 T_n-\epsilon N\rfloor .
\tag{41.5}
$$

Su tamaño es $O(N)$ y $J_*>bN$ para $n$ grande. En [(Volumen)](#eq-42-04), $u+4S_j<0$ en todo ese rango. El centro $(i,u_0)$ con $u_0=\lfloor u\rfloor$ queda entre una cantidad a lo sumo polinómica de centros enteros deterministas. Se hacen las pruebas que siguen para **todos** esos centros, con costo conjunto de fallo $O(n^{-2})$, admitiendo en cada uno a lo sumo $\epsilon N$ índices excepcionales. Para ello se usan [(Fondo-caja)](#eq-41-01), [(Entorno)](#eq-41-02) y los ensayos de un solo lado con presupuestos repartidos en un número fijo de grupos. Llamamos regulares a los índices restantes. Las afirmaciones sobre los caminos de la separación se aplican sólo como implicaciones en los éxitos.

<a id="sec-42-48"></a>

#### 41.3. Premios al lado de la rama derecha

Fijemos un índice regular con $D_j=D(u+S_j)\le B_j$ y pongamos $S=S_j$, $B=B_j$, $R=R_j$. Una fracción $s$ se refiere aquí a la época $u_0+sS$. El error $0\le u-u_0<1$ deja los márgenes indicados para $n$ grande. Abreviamos la notación de los tiempos fraccionarios cuando no haya ambigüedad.

Desde la separación hasta la fracción $0.9$, $X,Y$ tienen déficit cero. Lo mismo ocurre con la cota de déficit $\le B$ si se sigue $Y$ hasta un tiempo $t$ entre la separación y la fracción $0.7$ y después $W(t)$ hasta $0.9$. En efecto el déficit total hasta el destino cero es $D(t)\le D_j$. Así por [(Camino-caja)](#eq-41-13) los caminos indicados quedan en un compacto transversal fijo en unidades $R$, tienen el módulo allí enunciado y premio efectivo en cada subtramo $\ge-C' B$ por [(Entorno)](#eq-41-02).

Para todo tiempo $t$ de fracción en $[0.4,0.65]$ y $|z-Y_t|\le R$,

<a id="eq-42-06"></a>

$$
 \begin{aligned}
             h(t,z)+P_t(z)&\ge F-C B,\\
             h(t,z)+Q_t(z)&\ge h(0,n)-C B .
 \end{aligned}
\tag{41.6 · Precios-rama}
$$

En efecto conservamos desde $0.9$ la continuación de $W(t)$ o de $Y$. En las ventanas que contienen a $z,Y_t$ y ambas posiciones a $0.9$ imponemos acceso y cota $C'' B$ del módulo de todos los premios óptimos centrados entre $t$ y $0.9$. Este ensayo es posible en el lado futuro mediante [(Cuatro)](#eq-26-02) en la losa $[0.2,0.9]$ y ajuste del supremo, fijando $C''$ suficientemente grande. Cambiar el comienzo del tramo cuesta $O(B)$ incluyendo la diferencia de alturas en $t$ por [(Entorno)](#eq-41-02). Para el segundo renglón basta igualmente cualquier otro destino posterior cuyo elegido de equilibrio coincida con $Y$ hasta $0.9$, cambiando el valor y el premio posteriores por los correspondientes a ese destino.

En particular, para $P,Q$ todo óptimo desde esos $z$ queda hasta $0.9$ en un compacto mayor por [(Camino-caja)](#eq-41-13) con déficit $C B$. Se pueden truncar allí las listas $P_{0.9},Q_{0.9}$ a ese compacto conservando los ganadores. Para las trayectorias de equilibrio hacia los mismos $z$ también se puede truncar la entrada en $0.2$ en una ventana compacta por el control hacia atrás. Se conservan asimismo los segmentos de $Y$ entre $0.2$ y $0.9$ en ambas lecturas. Con centros transversales a distancia a lo sumo $R/2$ de $Y$ en las puntas de una losa contenida en $[0.4,0.65]$, [(Entorno)](#eq-41-02) da [(Dos-cortes)](#eq-38-10) en unidades de $B$. Aumentamos $C$ para incluir esta traslación, [(Precios-rama)](#eq-42-06) y el costo $C'$ de los premios efectivos. Se fijan todas estas constantes y ventanas antes de elegir la anchura de las franjas.

<a id="sec-42-67"></a>

#### 41.4. Seleccionar una franja

Admitimos como rival $W$ a $X$ o a una continuación $W(t)$ de las anteriores, partiendo antes de $0.2$ y con un aumento estricto de $D$ respecto de $D(t)$ ya antes de $0.2$. Entonces $W<Y$ en $[0.2,0.9]$. La elección inferior de equilibrio hacia la fila de $Y$ en $0.9$ coincide con $Y$ hasta ese corte. Aplicando [(Rival)](#eq-36-02) con la entrada truncada de equilibrio de $0.2$ y la ventana de salidas en $0.9$, se puede exigir que en $[0.47,0.54]$ **cada** rival esté en algún instante a distancia al menos $dR$ de $Y$. En efecto el rival cumple el piso de premio en ese tramo. Se fija $d>0$ chico y se usa la historia hasta $0.2$, reanclando en ese corte.

Usamos la malla temporal **absoluta** de paso $\omega S$ y ventanas de prueba

<a id="eq-42-07"></a>

$$
       [t_-,t_+]=[m\omega S,m\omega S+\zeta S]\subset u_0+S[0.4,0.65],
                        \qquad m\in\mathbb Z .
\tag{41.7}
$$

Aquí $\omega$ es un paso de malla nuevo. Por [(Camino-caja)](#eq-41-13) se elige $\omega$ suficientemente pequeño según $d$ para que, con $0<\zeta<\omega$, la ventana de comienzo inmediatamente anterior a aquel instante quede en el intervalo indicado y se mantenga en ella una separación $>dR/2$. Esto es para el rival considerado. Usaremos como centros espaciales de las franjas múltiplos de $r_0R/20$ en la coordenada transversal absoluta $z-ct$ y como radio $r_0 R$. La lista por centro entero y escala es determinista, tomando en la región compacta anterior todos esos tiempos y centros espaciales que pueden ser necesarios, con una unidad de margen en unidades $R$.

Una vez fijado $\omega$, tomamos $20r_0<\min(1,d/4)$ suficientemente chico para exigir, para todos los tiempos de prueba, las siguientes propiedades.

- Los elegidos de equilibrio hasta filas a distancia $\le20r_0 R$ de $Y_{t_-}$ en $t_-$ coinciden con $Y$ hasta $0.3$.
- Los elegidos inferiores hacia el destino cero desde filas a distancia $\le20r_0R$ de $Y_{t_+}$ en $t_+$ coinciden desde $0.8$ con $W(t_+)$. Los elegidos hacia $n$ desde esas filas coinciden desde $0.8$ con $Y$.

Para la primera usamos [(Estabilidad)](#eq-36-01) hacia adelante entre $0.2$ y $0.9$, con la misma entrada truncada para las dos listas, en los cortes $t_-$ y $0.3$. La igualdad a $0.3$ da todo el prefijo por consistencia en la ley sin truncar. Para la segunda usamos [(Estabilidad)](#eq-36-01) en sentido inverso con referencia $Q_{0.9}$ y segunda lista $P_{0.9}$, y también con $Q_{0.9}$ en ambas, en los cortes $t_+$ y $0.8$. La posición de referencia la da $Y$ porque su segmento es el inferior desde su fila en $0.2$ hacia $n$. Las listas de futuro truncadas se condicionan conjuntamente en los relojes desde $0.9$. La coincidencia desde $0.8$ incluye los tramos futuros sin truncar por elección inferior. Si faltara alguna lista viable en un ensayo predeterminado se declara vacuo, pues en el uso efectivo hay acceso. El costo se controla por grupos separados según la orientación de lectura, con fracciones en compactos interiores. La cantidad de consultas por centro e índice es acotada independientemente de $\zeta$. La elección de $r_0$ se hace por uniformidad de las cotas, y el ensayo sólo se efectúa para la duración determinista que se fije.

Tomemos $\zeta$ suficientemente pequeño. Para cada rival se puede usar la ventana ya indicada y el centro de malla más cercano a la posición transversal de $Y$ en $t_-$. Por [(Camino-caja)](#eq-41-13) se consigue que $Y$ permanezca en el tercio central de esa franja y que $W$ y todos los caminos a su izquierda la eviten, incluyendo ambas caras. Las ventanas de radio $10r_0R$ a las dos puntas están dentro de los vecindarios de estabilidad.

<a id="sec-42-88"></a>

#### 41.5. Pruebas en la lista completa

A toda la lista de franjas por centro e índice se aplican aún dos grupos de pruebas laterales, dentro de $[0.2,0.9]$.

Primero se imponen [(Desvío)](#eq-38-09) y el techo $M$ del cuarto requisito del relleno en el ambiente original. Se piden también las condiciones exteriores para que renovar sólo la franja con relojes ordinarios logre los cinco éxitos con probabilidad condicional $\ge p>0$. Por el capítulo del relleno, el costo ordinario del fallo de todas estas pruebas se puede hacer arbitrariamente pequeño al reducir $\zeta$ después de fijar la malla y el radio. Quedan fijos $\zeta$ y $p$.

Segundo, para todo entero $w\ge w_0$ con $2^{-w}B\ge1$ ponemos, según [(Pasos)](#eq-35-09),

<a id="eq-42-08"></a>

$$
        m_w=\lfloor c_* 2^{w/\Theta}\rfloor,\qquad s_w=\zeta S/m_w .
\tag{41.8}
$$

Se pide que todo camino en el tercio central con premio $\ge-CB$ en esa losa cuente con al menos $m_w/2$ pasos moderados. En efecto $B_{s_w}>2^{-w}B$ y $m_w B_{s_w}\ge C B$ tomando $w_0$ suficientemente grande. La cota de fallo por [(Moderado)](#eq-35-04) es $C'(1+m_w^{2\Theta})e^{-d' m_w}$ por [(Reloj)](#eq-22-05) para la cuenta de celdas. Sumamos sobre las franjas y en $w\ge w_0$ aumentando $w_0$ al final. Con esto concluye la preparación. Todos los ensayos son de un solo lado del centro, con extremos de la ventana de control fijos mientras se reduce el costo por grupo.

<!-- prueba/43_recuperar.md -->

<a id="sec-43-1"></a>

#### 41.6. Primera desigualdad para una lista fija

Fijemos índices crecientes en el rango de preparación. Para cada uno fijamos enteros $w_j\ge w_0$, $l_j\ge1$, con $2^{-w_j}B_j\ge1$. Para seleccionados consecutivos $j<j'$ imponemos

<a id="eq-43-01"></a>

$$
                  j'-j\ge H,\qquad j+l_j\le j'-4
\tag{41.9 · Espaciado}
$$

con $H\ge6$ que se fijará según las constantes anteriores. Sean $k$ el número de índices seleccionados y $K_j$ franjas deterministas de las respectivas mallas globales, en losas disjuntas en ese orden y en el rango temporal permitido por [(Volumen)](#eq-42-04). No fijamos el punto de separación.

Sea $E$ el suceso de [(Volumen)](#eq-42-04), éxito global de la preparación, regularidad de los índices seleccionados para el centro de la separación, y para cada uno

<a id="eq-43-02"></a>

$$
 \begin{gathered}
       1+D_j\le2^{-w_j}B_j,\qquad
       \tau_j=\min(0,u+2^{j+l_j}),\qquad D(\tau_j)>D_j ,
 \end{gathered}
\tag{41.10 · Ensayo}
$$

con la selección de las franjas $K_j$ según la preparación. Se toma como rival en la primera $X$ y en cada otra la continuación $W(t_+)$ desde la posición de $Y$ en la salida del ensayo inmediatamente anterior. La selección incluye que la franja correspondiente tenga a $Y$ en el tercio central y sea evitada por el rival y los caminos a su izquierda. Puede usarse una primera opción en un orden determinista. Por [(Espaciado)](#eq-43-01) el aumento anterior ocurrió antes de $0.2$ del ensayo siguiente, y las continuaciones anteriores están a la izquierda de la usada como rival, en sentido amplio. En particular $X$ evita todas las franjas seleccionadas y la continuación de cada ensayo evita todas las posteriores.

Para $\mathcal O$ los relojes fuera de la unión de estas franjas sea $\widehat E=\{\mathbb P(E\mid\mathcal O)>0\}$. Usaremos una misma ancla de alturas anterior a todo el rango posible de [(Volumen)](#eq-42-04) y los ensayos. La entrada allí es exterior por la construcción causal. Probaremos

<a id="eq-43-03"></a>

$$
       \mathbb P(E)\le\mathbb P(\widehat E)
                       \prod_j C_* 2^{-\gamma w_j},
                 \qquad \gamma=(1/2-\Theta)/\Theta>0 .
\tag{41.11 · Precio-lista}
$$

En el ensayo $j$ prohibimos, para ir a cero, tocar cualquiera de las franjas posteriores. Denotamos por $F_0$ el máximo con esas prohibiciones que evita además la franja actual y por $F_1$ el que la atraviesa por dentro durante su losa. Para ambos se maximiza desde la misma entrada común anterior. En $E$ se tiene $F_0=F$ por $X$, y $F_1\le F_0$. Un testigo del segundo máximo sigue $Y$ hasta $t_+(j)$ y continúa por $W(t_+(j))$. Su costo es $D(t_+(j))\le D_j<B_{s_{w_j}}$, y cruza en el tercio central con suficientes pasos efectivos moderados.

Conservemos sólo la prueba de que $F_0$ es finito, $F_1\le F_0$ y existe un testigo admisible de valor $>F_0-B_{s_{w_j}}$ que atraviesa la franja en el tercio central con esos pasos moderados. Se olvidan la identidad del testigo, los eventos de regularidad y las condiciones sobre la separación. La prueba no lee ningún reloj de las franjas posteriores. En efecto la prohibición evita ambas caras de todo salto y ningún camino permitido puede usar tales cobros. Revelados todos los relojes salvo los de la franja presente, $F_0$ está fijado y el costo es $\le C m_{w_j}^{-(1/2-\Theta)}\le C_*2^{-\gamma w_j}$ por [(Casi-empate)](#eq-35-08). Integramos de la última a la primera, conservando siempre $\mathbf1_{\widehat E}$ y las pruebas de los índices menores. Son medibles fuera de la franja integrada. Como $E\subseteq\widehat E$ salvo nulos, resulta [(Precio-lista)](#eq-43-03).

<a id="sec-43-33"></a>

#### 41.7. Modificar y volver a localizar las franjas

Para las mismas escalas y enteros, variando las franjas, afirmamos

<a id="eq-43-04"></a>

$$
                \sum_{(K_j)}\mathbb P(\widehat E)
                         \le p^{-k}\prod_j C_2\,2^{l_j}.
\tag{41.12 · Recuperar}
$$

La dificultad es que el suceso exterior cambia con la lista. Usaremos un solo procedimiento para enumerar las listas en una realización de llegada **sin conocer la realización de partida**.

Para una lista fija partamos de una realización de $E$ y muestreemos de nuevo en cada $K_j$ con relojes ordinarios independientes, conservando el exterior. Por las pruebas de la preparación y la disjunción temporal, con probabilidad condicional $\ge p^k$ se verifican los cinco requisitos de relleno en todas las franjas. En efecto cada una de esas pruebas usa sólo su losa, de la que se conserva el exterior de su núcleo. En esta situación la alteración de todo el perfil de entrada a cada ensayo $j$ es de norma supremo en unidades físicas a lo sumo

<a id="eq-43-05"></a>

$$
       (M+14 C)\sum_{\substack{i'<j\\\text{seleccionado}}} B_{i'}
              \le (M+14C)B_j\sum_{l\ge1}C'2^{-\theta H l}\le B_j ,
\tag{41.13 · Presupuesto}
$$

eligiendo $H$ suficientemente grande. Esto usa [(Reloj)](#eq-22-05), [(Cambio-perfil)](#eq-38-13) aplicado siempre a las entradas originales y contracción hasta cada nueva entrada.

Recorremos los índices de mayor a menor. Una vez propuestos todos los $K_{j'}$ posteriores al actual, definimos dos problemas sobre los relojes modificados, sin usar el $K_j$ que se quiere recuperar.

1. El primer destino es cero a tiempo cero prohibiendo tocar las franjas posteriores propuestas. No se prohíbe la presente.
2. El segundo destino es $n$ a tiempo cero si $j$ es el mayor. Si sigue el ensayo $j'$, es una fila auxiliar a tiempo $t_-(j')$ cuya coordenada transversal absoluta se toma a $2r_0 R_{j'}$ a la derecha del centro de la franja de $j'$, redondeando hacia arriba en filas. No hay prohibiciones.

Se toman los elegidos inferiores con la misma entrada y ancla anteriores al rango. En caso de inaccesibilidad se descarta la propuesta. Verifiquemos lo que ocurre si todas las propuestas posteriores son las verdaderas.

**Datos en la salida actual.** En el ambiente original el primer ganador sigue siendo $X$ por evitación y desempate. El ganador original para la fila auxiliar coincide con $Y$ hasta $0.3$ del ensayo siguiente, en particular más allá de $0.9$ del presente. En efecto, en $t_-(j')$ la fila auxiliar está estrictamente a la derecha de $Y$ y a distancia $\le(2+1/3)r_0 R_{j'}+1\le20r_0 R_{j'}$ de ella para $n$ suficientemente grande. Se aplica la estabilidad de prefijos obtenida en el ensayo siguiente. En el mayor ensayo sirve directamente $Y$.

Desde cualquier fila de salida de la losa actual a distancia $\le10r_0 R_j$ de su centro, la continuación inferior original hacia cero coincide desde $0.8$ con $W(t_+(j))$ por la estabilidad de sufijos en el ensayo actual. Evita entonces las prohibiciones posteriores, todas después de $0.8$, sin bajar su premio ni cambiar la elección. En el núcleo de salida los dos problemas cumplen [(Salida-cercana)](#eq-38-11) por [(Precios-rama)](#eq-42-06), incluyendo la versión para el segundo destino que coincide a través de $0.9$.

Desde la salida actual, los datos futuros con las respectivas restricciones son **idénticos en ambos ambientes**. El primer problema evita toda modificación posterior. El segundo, cuando hay ensayo siguiente, termina al comienzo de éste, en una época de malla determinista sin marcas casi seguramente. Se usa la intersección de estos éxitos sobre la malla numerable. Por [(Presupuesto)](#eq-43-05) y [(Ganador-relleno)](#eq-38-12), ambos nuevos ganadores visitan la franja, tienen puntas a distancia $\le10r_0 R_j$ del centro y cobran alguna marca común durante esa losa. No se exige que esa marca esté en el núcleo.

**Último encuentro.** Desde $0.8$ del ensayo actual el primer elegido nuevo sigue exactamente $W(t_+(j))$, pues su punto de salida está en el radio de estabilidad y su continuación elegida es la misma con las prohibiciones. Por [(Ensayo)](#eq-43-02) y $D(t_+(j))\le D_j$ está estrictamente a la izquierda de $Y$ desde $\tau_j$.

Para el segundo elegido nuevo, si el destino es $n$ basta la estabilidad hacia $n$ desde la salida. En otro caso, desde su nuevo punto de salida consideremos la continuación inferior original hacia $n$. Coincide desde $0.8$ con $Y$. Al truncarla en el tiempo del destino auxiliar termina a la izquierda de éste, y es el óptimo inferior entre sus propias puntas. Por el orden para un origen común, el óptimo inferior desde ese mismo punto de salida al destino auxiliar queda a su derecha en sentido amplio. Este último camino es exactamente la continuación del segundo elegido nuevo, porque en ese segmento no se han alterado los relojes.

Por [(Espaciado)](#eq-43-01), $\tau_j$ es posterior a $0.8$ y, si sigue otro ensayo, anterior al destino auxiliar. Así desde $\tau_j$ hasta el segundo destino, inclusive, los dos elegidos nuevos están separados. Sea $s'$ el supremo de los tiempos de coincidencia de ambos hasta el segundo destino. Es observable en el ambiente nuevo y, por el cobro común,

<a id="eq-43-06"></a>

$$
                   t_-(j)\le s'\le \tau_j,\qquad
                      0\le s'-t_-(j)\le 2^{l_j} S_j .
\tag{41.14}
$$

Se usó $t_-(j)>u$, y se permite que el supremo se lea como límite desde la izquierda. Se descarta una propuesta sin coincidencia observable.

**Enumerar.** De la malla global el comienzo $t_-(j)$ tiene a lo sumo $2+\omega^{-1}2^{l_j}$ posibilidades leyendo $s'$. Para cada una, la posición del primer elegido nuevo en ese instante determina el centro transversal salvo $10r_0R_j$. Con el paso $r_0R_j/20$ sólo hay una cantidad absoluta de propuestas. Se retienen todas y se pasa al índice menor, incluyendo allí como prohibiciones las franjas que se acaban de proponer en esa rama. En cada nueva realización el procedimiento da a lo sumo $\prod_j C_2 2^{l_j}$ listas completas, y en el éxito de los rellenos incluye a la verdadera. El procedimiento sólo requiere relojes de la realización de llegada, los índices y niveles fijados y los parámetros globales. Todas las pruebas usan mallas numerables y elecciones medibles en conos finitos.

Formalmente, para la lista fija sean $e=\mathbb P(E\mid\mathcal O)$ y $q$ la probabilidad de que el procedimiento la incluya bajo un nuevo sorteo ordinario dado el mismo exterior. Por dos sorteos independientes dado el exterior, el éxito de todos los rellenos en el segundo cuando se obtuvo $E$ en el primero da $e q\ge e p^k$. Así $q\ge p^k\mathbf1_{\widehat E}$. Integramos en el exterior correspondiente a cada lista y sumamos. La probabilidad de inclusión tras integrar es la de un mismo procedimiento en el ambiente ordinario para toda lista consultada. La cota sobre el número de listas que produce prueba [(Recuperar)](#eq-43-04).

<a id="sec-43-82"></a>

#### 41.8. Elegir las escalas y cerrar la estimación

Desde el comienzo de la preparación tomamos

<a id="eq-43-07"></a>

$$
 \epsilon<\min\{(1/(2\Theta)-b)/2,\ \eta/4,\ \theta\eta\gamma/200\}.
\tag{41.15}
$$

Las constantes de las pruebas se fijan con este presupuesto y después se fija $H$. Queda libre aumentar $w_*\ge\max(w_0,8/\gamma)$ y tomar $\delta=2^{-w_*-2}$.

Si se viola [(Cambio-destino)](#eq-42-03) en [(Volumen)](#eq-42-04) y el éxito global, en el rango completo de preparación hay más de $(\eta-\epsilon)N$ índices regulares con $1+D_j\le2^{-w_*} B_j$. En efecto $B_j\to\infty$ uniformemente desde el extremo inferior del rango, para $w_*$ fijo. Reunimos los índices consecutivos de $D_j$ constante, incluidos los irregulares. En cada grupo con $m\ge1$ regulares que cumplen la condición, tomamos el último de esos $m$ y le asignamos el peso

<a id="eq-43-08"></a>

$$
   w_j=\lfloor\log_2(B_j/(1+D_j))\rfloor
          \ \ge\ \max\{w_*,w_*+\theta(m-1)-C\}\ \ge\ \theta m
\tag{41.16}
$$

por [(Reloj)](#eq-22-05) desde el primero, con $w_*$ suficientemente grande. El retraso $l_j$ es la distancia al primer índice posterior con aumento estricto. Para el grupo final usamos como extremo $\lceil\log_2 T_n+\epsilon N\rceil+1$, que por [(Volumen)](#eq-42-04) da $\tau_j=0$ y por tanto aumento estricto. Entre el elegido y el fin de su grupo dentro del rango sólo puede haber irregulares por monotonía de $B_j$. Así

<a id="eq-43-09"></a>

$$
        \sum_j(l_j-1)\le\epsilon N+2\epsilon N+3.
\tag{41.17}
$$

Eliminamos los grupos con $l_j>\gamma w_j/4$. Allí $l_j\ge2$ y el peso eliminado es a lo sumo $(8/\gamma)(3\epsilon N+3)\le\theta\eta N/4$ para $N$ grande. Del peso inicial $\ge\theta(\eta-\epsilon)N$ queda al menos $\theta\eta N/2$. Numeramos los grupos restantes en orden y elegimos la clase módulo $H$ de mayor peso. El total seleccionado es $\ge\theta\eta N/(2H)$ y entre dos seleccionados hay al menos $H-1$ grupos intermedios. Esto da [(Espaciado)](#eq-43-01), incluida la distancia desde el primer aumento estricto hasta el índice siguiente. Ahora existen las franjas de [(Ensayo)](#eq-43-02), seleccionándolas en orden creciente.

Para una elección fija de índices, pesos y retrasos, [(Precio-lista)](#eq-43-03) y [(Recuperar)](#eq-43-04) acotan la probabilidad unida sobre todas las franjas por

<a id="eq-43-10"></a>

$$
         \prod_j C_3\,2^{l_j-\gamma w_j}
                  \ \le\ \prod_j C_3\,2^{-3\gamma w_j/4}.
\tag{41.18}
$$

Retiramos el factor $2^{-\gamma\theta\eta N/(8H)}$ proporcionado por un tercio del exponente. Restan por índice la opción de omitirlo y para cada peso $w\ge w_*$ a lo sumo $C w$ retrasos. La suma de los productos restantes está acotada por

<a id="eq-43-11"></a>

$$
                 \left(1+\sum_{w\ge w_*} C_4 w\,2^{-\gamma w/2}\right)^{C_5 N}.
\tag{41.19}
$$

Se elige $w_*$ tan grande que el logaritmo en base dos de esta última cota sea $\le\gamma\theta\eta N/(16H)$. La potencia inversa de $n$ así obtenida, junto a los fallos de [(Volumen)](#eq-42-04) y de la preparación, prueba [(Cambio-destino)](#eq-42-03). La elección de todas las constantes se puede hacer sobre el compacto inicial de precios.

<!-- prueba/44_datos.md -->

<a id="cap-44"></a>

### 42. Los datos que quedan fuera de un recinto

Para comparar los contactos correspondientes a dos distancias $n\le n'\le 2n$ trabajaremos a un mismo precio $r$. El propósito de las próximas estimaciones es preparar la comparación mirando sólo los relojes exteriores a cada recinto. Haremos las pruebas para $n$ y las mismas valdrán para $n'$ en los índices comunes. Tomamos

<a id="eq-44-01"></a>

$$
  N=\log_2 n,\qquad \mathcal J_n=[N/4,N/2]\cap\mathbb Z,\qquad
  S=2^j/c,\quad B=B_S,\quad R=B^2,\quad
  d_j=2^{\lfloor\log_2 R\rfloor},\quad w=d_j/R,\quad j\in\mathcal J_n .
\tag{42.1}
$$

Así $1/2<w\le1$. El tiempo $t$ y la posición transversal $i-ct$ se dividen en intervalos de largos $S,d_j$ con extremos múltiplos de esos largos, cerrados a izquierda y abiertos a derecha. Para una celda $C$ de centro $(t_C,x_C)$ en esas dos coordenadas se usan

<a id="eq-44-02"></a>

$$
          s=(t-t_C)/S,\qquad x=(i-ct-x_C)/R,\qquad
          U_C=\{|s|\le2,\ |x|\le W\}.
\tag{42.2}
$$

En particular $C$ tiene anchos $1,w$. En este capítulo $W$ es un radio fijo grande. Escribimos $\mathcal O_C$ para todos los relojes **fuera** de $U_C$. Con probabilidad uno las fronteras de toda esta familia numerable de recintos deterministas no llevan marcas, por $c>0$. Los ensayos de evitación miran ambas caras de un salto.

<a id="sec-44-16"></a>

#### 42.1. Subdivisión y traslado exactos

La malla de sitios de la celda se identifica con la de cualquier otra del mismo índice y precio. La traslación en tiempo es múltiplo de $S$ y la traslación en filas es entera por $cS=2^j$. Los sitios $x=0$ en $s=0,\pm2$ existen, pues $2^j,d_j$ son pares para $n$ grande. Las subdivisiones a índices inferiores se conservan por divisibilidad, aun cuando el ancho espacial se repita.

Hay $d_0>0$ tal que $R_{2t}/R_t\ge1+d_0$ para $t$ grande. En efecto si $B_{2t}/B_t=1+\epsilon$ con $0<\epsilon<1$, ponemos $h=1/B_{2t}$. De [(Radios)](#eq-22-01) en los centros de los dos intervalos de largo $\epsilon h$ que se agregan, y de la comparación de centros al radio $h$, resulta

<a id="eq-44-03"></a>

$$
      w_{(1+\epsilon)h}(r)\le(1+C\epsilon^\alpha)w_h(r),
       \qquad 2\le(1+\epsilon)^2(1+C\epsilon^\alpha)
\tag{42.3}
$$

por la definición del reloj. Esto separa $\epsilon$ de cero. De madre a hija inmediata el corrimiento transversal del centro es a lo sumo $R/2$, así que $1/2+W/(1+d_0)\le W$ basta para la inclusión de los recintos espaciales. En tiempo basta $1/2+2/2<2$. Para $k$ generaciones y $q=2^{-k}$ obtenemos

<a id="eq-44-04"></a>

$$
       U_{C'}\subset U_C,\qquad
       \#\{C'\subset C\text{ de índice }j-k\}
              =2^k\,d_j/d_{j-k}\le C_* q^{-(1+2\Theta)} .
\tag{42.4 · Hijas}
$$

Aquí $C'$ es una de las descendientes, que también llamaremos hijas, y se usó [(Reloj)](#eq-22-05) con los redondeos espaciales. La inclusión de recintos se requiere sólo a lo largo de la descendencia.

<a id="sec-44-34"></a>

#### 42.2. Enunciado de frecuencia

Para una celda cuyo corte $s=2$ es anterior al presente usamos tres listas en unidades de $B$, restando a cada una su valor en el sitio $x=0$ de su corte.

- $f$ es la altura centrada a $s=-2$.
- $P,Q$ son los premios futuros centrados desde $s=2$ hacia $0,n$ a tiempo físico cero, respectivamente.

Se pide acceso desde el sitio de anclaje para ambos destinos. En los demás sitios se deja $-\infty$ sin acceso. Estos datos son exteriores por causalidad y por la sustracción del valor de anclaje para $f$. Para $f$, los premios de la caja y los precios de salida se utiliza siempre el mismo centrado afín antes de las sustracciones. Los valores no cambian al volver a sortear el interior con el mismo exterior.

Fijemos $\eta>0$. Decimos que una condición exterior tiene la frecuencia pedida si con a lo sumo $\eta N$ índices excepcionales se cumple en las celdas correspondientes a los siguientes puntos, salvo los fallos indicados.

1. En la ley ordinaria, en la fila de la separación, simultáneamente para todos los tiempos desde el de la separación hasta una unidad después. El fallo tiene probabilidad $O(n^{-\kappa})$ para algún $\kappa>0$.
2. Bajo $\nu_n$, en el punto marcado, con probabilidad de fallo $\le C_p(\log n)^{-p}$ para todo $p>0$.

Se puede dividir el presupuesto de índices excepcionales entre un número fijo de condiciones. Todos los parámetros son locales uniformes en $r$. Las condiciones que construiremos son las de los datos y los caminos exteriores, las de un sorteo ordinario del recinto y las de premios locales dentro de éste.

<a id="sec-44-51"></a>

#### 42.3. Puertos para los dos destinos

Se pueden fijar $D\ge2$ y $d>0$ tales que para cada $\lambda>0$ pequeño se puede dar una malla finita en $[-D,D]$ y un radio $\zeta>0$ con los requisitos siguientes a la frecuencia pedida.

- Las listas están definidas como arriba y en todos los sitios

<a id="eq-44-05"></a>

$$
              |f(x)|,\ P(x),\ Q(x)\le D(1+|x|)^{3/4}.
\tag{42.5 · Datos-exteriores}
$$

Para cada camino entre los cortes que evita $U_C$, la suma de $f$, su premio centrado en la caja y cualquiera de los dos precios correspondientes de salida vale a lo sumo $D$.

- Hay puntos $p<q'$ de la malla con $q'-p\ge d$ tales que en los radios $\zeta$ de ambos las dos listas de salida son finitas, de módulo a lo sumo $D$ y de oscilación a lo sumo $\lambda$. En sus sitios más próximos, resolviendo empates a izquierda,

<a id="eq-44-06"></a>

$$
                   (P-Q)(p)-(P-Q)(q')\ge d .
\tag{42.6 · Puertos}
$$

La elección de estos parámetros es independiente de $W$. La cota para los caminos usa sólo los que evitan el recinto y por ello es exterior.

**Prueba ordinaria.** Usamos [(Volumen)](#eq-42-04) y [(Cambio-destino)](#eq-42-03) con $a=1/4,b=1/2$. Escribamos $(i,u)$ para la separación. Para cada centro entero candidato $(i,\lfloor u\rfloor)$ se ensayan todas las celdas que pueden contener la fila $i$ a algún tiempo de $[\lfloor u\rfloor,\lfloor u\rfloor+2]$. Son $O(1)$ por índice, con centros a distancia a lo sumo $S/2+2$ en tiempo y $R/2+2$ en transversal del centro entero. El corte $2$ cae al menos $3S/2-1\ge2^j$ después de la separación y más de $2S$ antes del presente, para $n$ grande. Por monotonía del déficit hacia cero y [(Reloj)](#eq-22-05), salvo las excepciones permitidas,

<a id="eq-44-07"></a>

$$
            D(t_C+2S)\ge\delta B_{2^j}\ge d_*B,\qquad d_*>0 .
\tag{42.7}
$$

Aquí $D(t)$ denota la pérdida de [(Cambio-destino)](#eq-42-03).

Por [(Entorno)](#eq-41-02) las alturas centradas de los cortes $-2,2,3$, en unidades de $B$ y desde una única ancla de caja, tienen módulo $\le C(1+|x|)^{3/4}$. Por [(Camino-caja)](#eq-41-13) las posiciones de ambas ramas en $2,3$ están en un compacto $[-D_1,D_1]$ con margen al menos dos. Se usa la caja de índice $J=j+k_0$ en el centro entero, con $k_0$ fijo suficiente por la cota inferior de $c$, cambiando las unidades por factores acotados. En $[2,3]$ pedimos el acceso y la cota de los premios en ese compacto por [(Cuatro)](#eq-26-02) y el ajuste del supremo. Es un ensayo de un solo lado del centro entero, con razones fijas de distancias.

Denotemos la altura así anclada por $h_s$, el premio hasta un destino por $P^0$ **antes** de restar su valor en cero y el valor total de ese destino con la misma ancla por $F^0$. Se tiene $h_2(x)+P^0(x)\le F^0$ siempre. En el compacto la pérdida es a lo sumo $C'$, pues se puede alcanzar la posición de la rama correspondiente en $3$ y seguir su continuación, y $h_2,h_3$ están acotadas allí. En particular hay acceso y

<a id="eq-44-08"></a>

$$
                |F^0-P^0(0)|\le C'',\qquad
      P^0(x)-P^0(0)\le C''-h_2(x).
\tag{42.8}
$$

Esto da el módulo acotado de los precios en el compacto y el techo global. Para todo camino de la caja, el valor con entrada $f$ y premio futuro normalizado es a lo sumo $F^0-P^0(0)-h_{-2}(0)$, también acotado por arriba. Sólo conservamos esta consecuencia para caminos exteriores. La cota para $f$ es inmediata de la de $h_{-2}$.

En el corte $2$ llamemos $X,Y$ a las posiciones de las dos ramas en coordenadas de la caja. La diferencia $(P-Q)(X)-(P-Q)(Y)$ es la suma de los déficits de ir desde $Y$ a cero y desde $X$ a $n$, dividida por $B$. Los términos de altura se cancelan. Por tanto la diferencia es al menos $d_*$. Para pasar a malla fija observamos que desde todo sitio del compacto, para ambos destinos, los óptimos llegan al corte $3$ en un compacto mayor por el déficit acotado y [(Camino-caja)](#eq-41-13). El premio desde $2$ se puede calcular maximizando sobre esta misma lista de filas en $3$, lo que conserva el módulo espacial de los puentes entre los dos cortes. Usamos otra prueba del lado futuro por [(Cuatro)](#eq-26-02). A oscilación $\le d_*/8$ de cada precio en un radio fijo, se obtiene una distancia positiva fija entre $X$ e $Y$. Fijamos ahora $d$ menor que la mitad de esa distancia mínima y que $d_*/2$, y $D$ suficientemente grande para los requisitos anteriores. Después de elegir $\lambda$ usamos una oscilación $\le\min(\lambda,d_*/8)$ a un radio menor. Una malla de paso y un $\zeta$ menores que la cuarta parte de este último radio, reduciéndolos además según la distancia mínima y el margen del compacto, dan [(Puertos)](#eq-44-06) con holgura para el redondeo de fila. Este último error espacial es a lo sumo $1/(2R)$.

<a id="sec-44-86"></a>

#### 42.4. Probabilidades condicionales para el interior

**Fondo.** Dado $p_0>0$ se puede escoger $L$ independiente de $W$ para que con la frecuencia pedida

<a id="eq-44-09"></a>

$$
   \mathbb P\{\text{fondo y enlaces en la caja con constante }L
                               \mid\mathcal O_C\}\ge1-p_0 .
\tag{42.9 · Fondo-exterior}
$$

La probabilidad es por integración con la ley ordinaria de los relojes de $U_C$, para cada recinto determinista. El fondo significa que para todo subintervalo de $[-2,2]$ de duración $\Delta$, con $\Delta'=\Delta+1/S$, premio centrado $U$ en unidades de $B$, oscilación transversal $D'$ en coordenadas de caja y cualquiera de las puntas $x$,

<a id="eq-44-10"></a>

$$
                U\le L(\Delta')^{\theta/2}(1+|x|)^\xi
                                    -k_1(\Delta')^{-\theta}D' .
\tag{42.10 · Fondo-madre}
$$

Se incluyen todos los caminos, aunque salgan del recinto, y para cada extremo prescrito hay un enlace con $-U$ en lugar de $U$ y $x$ el extremo prescrito.

En ley ordinaria usemos el mismo centro entero y $J$ que antes. Para cada $0\le k\le J+1$, con $l=J+2-k$, impongamos

<a id="eq-44-11"></a>

$$
       \mathbb P\{W_k>L_0 2^{l\theta/16}\mid\mathcal O_C\}
                \le p_0 2^{-l}
\tag{42.11}
$$

con la variable de [(Interior)](#eq-41-03) de dicho centro, común al variar $j$ y las celdas. Basta para [(Fondo-exterior)](#eq-44-09) por suma de las cotas y [(Fondo-caja)](#eq-41-01), incorporando al cambio de constantes las unidades comparables y el corrimiento del centro. La probabilidad ordinaria de que la condición falle es a lo sumo

<a id="eq-44-12"></a>

$$
               C_m p_0^{-1}L_0^{-m}2^{-l(m\theta/16-1)}
\tag{42.12}
$$

por Markov. Como variable del exterior, la probabilidad condicional sólo usa relojes de la corona $k$ fuera de $U_C$. Esto vale también para $k=0$ con su intervalo central. Para cada $k$ tomemos el mayor $l$ de fallo entre todos los índices y candidatos, o cero en ausencia de fallo. Esas variables son independientes en $k$, y su suma domina la cantidad de índices fallidos porque para cada $k,l$ hay sólo un $j$. A cualquier parámetro fijo sus momentos exponenciales tienden a uno uniformemente al tomar $L_0$ grande, sumando la última cota sobre $l\ge1$ con $m$ previamente elegido grande. Chernoff sobre $O(N)$ variables da como para [(Interior)](#eq-41-03) la frecuencia ordinaria en todo el volumen polinómico, incluso con un costo de fallo de potencia prefijada para esta prueba. La constante $L$ sirve para cada $W$ fijo.

**Premios.** Reservemos tres opciones de fechas, cada una de una cantidad fija de losas breves dentro de $[-2,2]$. Los intervalos en opciones diferentes distan al menos $\sigma_0>0$ en tiempo normalizado. Demos en cada losa una cantidad acotada de ensayos deterministas de [(Premios)](#eq-39-03), con la región de $E$ dentro de $U_C$. A índice y precio fijos se trasladan de una misma celda canónica. El número de ensayos y $\sigma_0$ se fijan antes de reducir $\pi$ y las duraciones. Con la frecuencia pedida, al menos dos de las tres opciones cumplen en todos sus ensayos

<a id="eq-44-13"></a>

$$
                    \mathbb P(G^c\mid E,\mathcal O_C)\le\sqrt\pi .
\tag{42.13 · Premio-exterior}
$$

En efecto la media bajo la ley ordinaria del miembro izquierdo es $\mathbb P(G^c\mid E)\le\pi$ por independencia de $E$ y $\mathcal O_C$. La probabilidad de fallo es a lo sumo $\sqrt\pi$ y el fallo se lee en los relojes exteriores de la misma losa. Para cada candidato, a lo sumo una opción tiene alguna losa a distancia menor que $\sigma_0 S/3$ del tiempo del centro entero. Para las demás opciones se prueban las losas alejadas por grupos en cada lado como en el argumento de [(Interior)](#eq-41-03) para ensayos laterales. La cantidad por índice y centro está acotada. Tomando $\pi$ suficientemente pequeño se obtiene la frecuencia ordinaria. Dos exteriores que pasen esta prueba admiten siempre una opción común.

**Paso a la marca.** En cada caso se transfiere sólo la condición exterior, por [(Palabra)](#eq-34-03). En efecto, en la inserción a fila $i$ y tiempo $u$ la lista queda en todos los $U_C$ correspondientes al punto marcado, por su extensión de tiempo menor que uno y por usar sólo las filas $i,i+1$. Los radios y las duraciones tienden a infinito uniformemente desde el primer índice. Los exteriores, las listas ancladas, los máximos que evitan el recinto y las probabilidades por integración ordinaria no cambian. La separación resultante tiene fila $i$ y tiempo entre $u-1$ y $u$. Por eso cualquier fallo de frecuencia en la marca produce el mismo fallo entre las candidatas del suceso ordinario ya estimado, sin identificar el punto a priori. Para un costo ordinario $O(n^{-\kappa})$, tomar $l=\lceil a\sqrt{\log n}\rceil$, $\tau=e^{-l}$ y $a$ suficientemente pequeño en [(Palabra)](#eq-34-03) da incluso $C\exp(-d\sqrt{\log n})$. Con esto quedan probadas las dos formulaciones de frecuencia. Las pruebas de independencia por coronas y de los ensayos laterales se hicieron exclusivamente en la ley ordinaria.

<!-- prueba/45_sustitucion.md -->

<a id="cap-45"></a>

### 43. Comparar dos exteriores mediante un intervalo común

En dos problemas de equilibrio al mismo precio, con destinos respectivos $a<b$ y $a'<b'$ en el presente, fijemos celdas del **mismo índice** en las escalas del capítulo anterior. Trabajamos en coordenadas de cada celda, identificadas por la traslación de sus centros. Se conservan los dos exteriores, que podrán ser distintos. La ley a acoplar en cada recinto es Poisson ordinaria. Se usarán las condiciones del capítulo anterior con parámetros fijos que especificaremos. Es suficiente tomar $a=a'=0$ y distancias $n,n'$ en los índices comunes. Para evitar la colisión de letras, en la geometría de la prueba $a$ designará la semiduración de una losa.

<a id="sec-45-5"></a>

#### 43.1. Afirmación de empalme

Se puede imponer una condición de los exteriores con la frecuencia pedida y dar $p_*>0$ uniforme tal que, dados dos exteriores que la satisfagan, haya un acoplamiento con las propiedades siguientes.

1. En un intervalo de tiempo que contiene en su interior la losa media

<a id="eq-45-01"></a>

$$
           [s_-,s_+]=[s_0-a,s_0+a],\qquad
                       |s_0|<1/8,\qquad 0<a<1/20 ,
\tag{43.1}
$$

las dos realizaciones usan los mismos relojes en $|x|\le W$ por traslación. La opción de fechas puede depender de los dos exteriores.

2. Con probabilidad al menos $p_*$, las dos separaciones ordinarias son la misma en estas coordenadas, con $|x|<1/8$ en la fila inferior y a distancia temporal al menos $\beta>0$ de los dos bordes de la losa media. En particular caen en el interior de la celda madre.
3. En este éxito, tomemos **cualquier** hija $C'$ que contenga esa separación, con razón temporal $q$ suficientemente pequeña y $qS$ suficientemente grande. Se admiten reemplazos comunes de los relojes de $U_{C'}$ que pasen las dos pruebas indicadas a continuación. Para todo punto de ensayo en la celda hija valen entonces, en unidades originales y con los respectivos destinos,

<a id="eq-45-02"></a>

$$
             I_{ab}^{(1)}=I_{a'b'}^{(2)},\qquad
             B_{ab}^{(1)}=B_{a'b'}^{(2)} .
\tag{43.2 · Empalme}
$$

Se excluyen los tiempos de marcas del fondo, de medida de Lebesgue nula. Se consideran configuraciones localmente finitas con evolución definida, sin simultaneidades ajenas a las del ensayo ni marcas en los cortes de la losa de reemplazo. Estas condiciones se cumplen casi seguramente para todos los sorteos ordinarios de la prueba. No se exige que la separación siga en la misma hija después del reemplazo.

Las pruebas de la hija se imponen sólo para el último punto, después de reemplazar. La probabilidad $p_*$ del éxito inicial no usa la buena conducta del reemplazo. Las constantes serán locales uniformes en la pendiente, y se pueden elegir antes de fijar la separación y la hija.

<a id="sec-45-26"></a>

#### 43.2. Dos pruebas locales y su costo

El recinto de la hija ocupa una losa temporal de largo $4q$ en las unidades de la madre. Para $q$ suficientemente pequeño dista al menos $\beta/2$ de ambos bordes de la losa media y está en $|x|\le1/2$. En efecto el corrimiento del centro respecto de la separación es a lo sumo $q/2$ en tiempo y $R_{qS}/(2R)$ en posición, y el radio es $W R_{qS}/R\le C W q^{2\theta}$ por [(Reloj)](#eq-22-05). Dejamos margen suficiente para incluir también las filas de los ensayos y las vecinas inmediatas.

En el fondo tras reemplazar, **antes** de insertar, se piden las dos condiciones siguientes en la losa de largo $4q$.

- Para todo camino de cualquier subintervalo que permanezca en $|x|\le2$, con premio y oscilación en unidades de la madre,

<a id="eq-45-03"></a>

$$
                    U\le q^{\theta/4}-k_2 q^{-\theta}D' .
\tag{43.3 · Techo-hija}
$$

- Hacia cada sitio de salida de la losa con $|x|\le1/2$ hay una conexión en toda ella, contenida en $|x|\le2$, con

<a id="eq-45-04"></a>

$$
                    U\ge-q^{\theta/4},\qquad D'\le q^{\theta/2}.
\tag{43.4 · Enlace-hija}
$$

Son condiciones comunes a las dos realizaciones. Para una hija determinista en un ambiente ordinario el fallo cuesta a lo sumo $C_p q^p$ para todo $p>0$, uniformemente en su ubicación en la madre. En efecto se usa [(Todos-tramos)](#eq-24-01) con [(Conexión)](#eq-24-02) en un intervalo determinista de longitud comparable a $S$ que contenga la losa. Se puede exigir $V\le q^{-\theta/4}$ salvo el costo dicho, aumentando el orden del momento. Para una duración relativa con redondeo $\le Cq$, en posiciones acotadas el error es $\le C q^{\theta/2}$ y el coeficiente del descuento es $\ge k_2 q^{-\theta}$. Para la conexión hacia una salida prescrita sumamos las dos desigualdades de signos opuestos, ambas en la punta prescrita, y resulta $D'\le C q^{3\theta/2}$. Se reduce $q$ para satisfacer ambos umbrales y la contención. No se está estimando un fallo condicionado en el éxito inicial o en la elección de la hija.

<a id="sec-45-45"></a>

#### 43.3. La losa media con las inserciones

Supongamos [(Fondo-madre)](#eq-44-10) y sus enlaces en la losa media original, con $L$ fijo. Tras el reemplazo y con ninguna, una o las dos inserciones vecinas de un ensayo en cualquier orden, para todo camino en la losa de la hija y con cualquiera de las dos puntas $x$ se tiene

<a id="eq-45-05"></a>

$$
        U\le C_L q^{\theta/4}(1+|x|)^\xi - k_3 q^{-\theta}D' .
\tag{43.5 · Hija-total}
$$

No hay restricción de posición. La versión con inserciones sólo usa que ambas estén en la zona interior indicada.

En efecto, primero sin marcas de ensayo, empezamos un tramo interior si $|x|\le1$ y uno exterior en otro caso, mirando la punta inicial. Cambiamos de interior a exterior al alcanzar $|x|\ge3/2$ y de exterior a interior al alcanzar $|x|\le1$. El salto de cruce, si lo hay, se asigna al tramo que termina. Los saltos normalizados tienen tamaño $1/R$, luego para $S$ grande en cada tramo interior vale [(Techo-hija)](#eq-45-03) y en cada exterior se evita $|x|\le1/2$, donde se hizo el cambio. Los tramos exteriores usan [(Fondo-madre)](#eq-44-10), con error $\le C_L q^{\theta/2}$ en una punta de cambio, o el correspondiente término de crecimiento en la punta prescrita si sólo hay un tramo exterior y ningún cambio. Salvo los dos tramos de borde, cada tramo consume al menos $1/3$ de oscilación. La mitad de la penalización absorbe todos esos errores salvo los de borde. La suma de las oscilaciones domina la total y los premios se suman con exactitud.

Al usar una o dos marcas de ensayo se corta además antes y después de ellas. Las nuevas puntas de corte están en el compacto cuando el camino cobra. Si no cobra se conserva el tramo ordinario. Cada marca cobrada aporta en premio y penalización por salto a lo sumo

<a id="eq-45-06"></a>

$$
              C_K(B^{-1}+q^{-\theta}/R)\le C'_K q^\theta ,
\tag{43.6}
$$

pues $B\ge d S^\theta$ y $qS\ge1$. Se incluyen los cobros por permanencia y los dos pasos consecutivos a igual tiempo. Esto prueba [(Hija-total)](#eq-45-05).

En el intervalo medio completo, aplicando [(Fondo-madre)](#eq-44-10) en los dos complementos y [(Hija-total)](#eq-45-05) en la losa cambiada, se obtiene para $q$ suficientemente pequeño según $a,L$ y $S$ grande

<a id="eq-45-07"></a>

$$
                U\le C_L a^{\theta/2}(1+|x|)^\xi
                                 - k_4 a^{-\theta}D' .
\tag{43.7 · Techo-medio}
$$

En efecto se toma $q^{\theta/4}\le a^{\theta/2}$ y las posiciones intermedias están acotadas por $|x|+D'$. El término con $(D')^\xi$ se absorbe por la mitad de la penalización y un múltiplo del error, ya que $\xi<1$. La misma estimación vale en el original.

<a id="sec-45-71"></a>

#### 43.4. Conservar los premios entre las dos caras de la losa media

Tomamos

<a id="eq-45-08"></a>

$$
              e_a=d_2 a^{2\Theta}\le R_{2aS}/R
\tag{43.8}
$$

con $d_2>0$ fijo pequeño por [(Reloj)](#eq-22-05). Los pares de sitios de entrada y salida en $|x|,|y|\le2e_a$ quedan así en un radio propio a lo sumo dos. Tomamos $a$ suficientemente chico según $L$. En virtud de [(Techo-medio)](#eq-45-07), cualquier camino entre esos pares con $U\ge-1$ queda en $|x|<1/8$. En efecto

<a id="eq-45-09"></a>

$$
               2e_a+k_4^{-1}a^\theta(1+C_L a^{\theta/2}(1+2e_a)^\xi)
                     <1/8
\tag{43.9}
$$

es suficiente.

Para la comparación supongamos lo siguiente, que exigiremos en la construcción de la muestra de referencia.

- Entre todos esos pares, los máximos originales son no negativos. Hay un ambiente auxiliar con los mismos relojes en $|x|\le W$ y los mismos máximos.
- Para todo prefijo de la losa de duración $\ge\beta/2$ en unidades de la madre, con sitios extremos en $[-1,1]$, los máximos auxiliares son alcanzables en $|x|<W$. Cambiar una punta en un radio fijo $\rho_0>0$ dentro de ese compacto cambia el valor en a lo sumo $\varepsilon_0$, con $0<\varepsilon_0<1/10$.

Entonces para $q$ suficientemente chico, entre todas las parejas del radio $2e_a$ y en todas las versiones permitidas, para los máximos de premio centrado en las unidades de la madre se tiene

<a id="eq-45-10"></a>

$$
                      |U_{\rm nuevo}^*-U_{\rm original}^*|
                                 \le 3\varepsilon_0 .
\tag{43.10 · Valor-medio}
$$

Fijemos un óptimo original. Los complementos del intervalo de la hija tienen premio acotado por arriba por una constante por [(Fondo-madre)](#eq-44-10) y el confinamiento. Por tanto en el intervalo de la hija ese óptimo tiene premio acotado por abajo por una constante. Otra aplicación de [(Fondo-madre)](#eq-44-10) da oscilación $O_L(q^\theta)$ y premio $\le C_L q^{\theta/2}$ allí. Se conserva su punto superior en ese intervalo y se llega a él con [(Enlace-hija)](#eq-45-04). El nuevo punto inferior dista a lo sumo $C_Lq^\theta+q^{\theta/2}<\rho_0$ del original y permanece en $[-1,1]$. El prefijo original está en la zona común, luego su valor está acotado por el máximo auxiliar. Para llegar al nuevo punto inferior basta perder $\varepsilon_0$ respecto de ese máximo porque el óptimo auxiliar cambiado es realizable en los relojes compartidos y todavía no ha comenzado el reemplazo. Se conserva el sufijo. Las marcas insertadas permiten siempre seguir el camino y no disminuyen el premio. La pérdida es a lo sumo $\varepsilon_0+q^{\theta/4}+C_L q^{\theta/2}$.

El máximo nuevo es así $\ge-1$ y todo ganador nuevo permanece en la zona común en la losa media. Se parte ahora de uno de ellos. Al descontar los dos complementos originales y usar [(Hija-total)](#eq-45-05), la oscilación del ganador en la losa de la hija es $O_L(q^\theta)$ y su premio allí es $\le C_L' q^{\theta/4}$. Se mantiene otra vez su punto superior. En el ambiente original el enlace de [(Fondo-madre)](#eq-44-10) hacia ese punto tiene premio $\ge-C_L q^{\theta/2}$ y oscilación $\le C_L q^{3\theta/2}$, sumando los controles de ambos signos. Se compara el prefijo con el auxiliar como antes y se conserva el sufijo. La pérdida inversa es a lo sumo $\varepsilon_0+C_L' q^{\theta/4}+C_L q^{\theta/2}$. Reduciendo $q$ se prueba [(Valor-medio)](#eq-45-10). Las dos comparaciones eligen un extremo libre en la losa corta, sin exigir acceso entre puntas arbitrarias a esa duración.

<!-- prueba/46_conectores.md -->

<a id="sec-46-2"></a>

#### 43.5. La muestra de referencia

Construimos ahora los dos rellenos que dan [(Empalme)](#eq-45-02). Partimos de [(Datos-exteriores)](#eq-44-05) y [(Puertos)](#eq-44-06) con $0<d<1$, $\lambda<d/1000$ y después $\zeta$ y la malla. En cada exterior elegimos por orden fijo una pareja de puertos admisibles $T^-=p$, $T^+=q'$. Reservamos $q$ para la razón temporal de una hija.

Trabajaremos con varias losas breves de duración común $\sigma$, llamadas así para distinguirlas de la losa media. Usaremos dos sorteos ordinarios.

- En la referencia se llenan los dos recintos con Poisson ordinario **dado el par de exteriores**. Desde el principio de la primera losa breve hasta el fin de la segunda se usa el mismo Poisson en $|x|\le W$, por la traslación entera. En el resto se toman muestras independientes.
- Se conservan los intervalos entre las losas breves y los de ambos bordes, que llamaremos conectores. Uno de ellos es la losa media. Después de ver la referencia se precisarán los premios a pedir en las losas breves y se hará allí un sorteo nuevo.

Elegiremos las fechas mediante los exteriores antes de esos sorteos. Los cálculos sobre la referencia que siguen valen para cualquiera de las opciones que se van a fijar, tomando una sola cada vez. Para las pruebas de los conectores completamos el Poisson interior en sus intervalos con relojes auxiliares ordinarios independientes fuera de $|x|\le W$. En la losa media se usa una misma completación auxiliar para ambos ambientes. Cada completación tiene la ley ordinaria en todo el espacio, todavía dado el par de exteriores. Se la puede extender con relojes auxiliares a tiempos adicionales.

<a id="sec-46-13"></a>

#### 43.6. Reunión en el medio y tramos de borde

Aplicamos el resultado de reunión en el tercio medio a la completación auxiliar de la losa media a su propia escala con radio dos y premio exigido uno. Con probabilidad al menos $p_c>0$ hay premio positivo y un punto común en el tercio medio para todos los óptimos entre todas las parejas del radio $2e_a$ de la madre. La constante $p_c$ se fija **antes** de $a$, pues $e_a\le R_{2aS}/R$ y sólo se exige que $2aS$ sea suficientemente grande.

Tomamos $L$ de [(Fondo-exterior)](#eq-44-09) para $p_0<p_c/100$ y aumentamos $L$ para que en la losa media auxiliar [(Fondo-madre)](#eq-44-10) y los enlaces fallen con probabilidad $<p_c/100$. Para esto basta [(Todos-tramos)](#eq-24-01) y [(Conexión)](#eq-24-02) en un intervalo ampliado de duración comparable a $S$, antes de elegir $a$. Si hace falta se disminuye el coeficiente de penalización para los tres ambientes. Fijamos ahora $a$ como en la prueba de [(Valor-medio)](#eq-45-10), con $a<1/20$. En el evento de reunión y de esos fondos, todo ganador auxiliar entre las puntas de radio $2e_a$ queda dentro de $|x|<1/8$ y es realizable en ambas referencias. Los ganadores efectivos, al alcanzar ya ese valor, también permanecen en esa zona. Todas las opciones óptimas coinciden por traslación y se verifica en ambos problemas la conclusión sobre el punto común.

La primera losa breve termina en $s_-$ y tiene como único centro $0$. La segunda empieza en $s_+$ y tiene centros $z_0^-=-e_a$ y $z_0^+=e_a$. En lo que sigue cada centro se usa en cada corte correspondiente con su sitio más próximo, redondeando a izquierda en empate. Elegiremos un radio $r_0<e_a/10$ para los activos. Todo par de óptimos originales de la losa media entre los radios de esos centros, con salidas de signos distintos, está separado en las últimas $2\beta$ unidades de la losa, para un $\beta\in(0,a/10)$ suficientemente chico. En efecto, las salidas distan más de $e_a$ y cada óptimo tiene oscilación a lo sumo $C_L(2\beta+1/S)^\theta$ en el tramo final. Basta descontar del premio total no negativo el techo en el resto y aplicar [(Fondo-madre)](#eq-44-10) en ese tramo final.

El conector inicial va desde $-2$ al comienzo de la primera losa breve. Sea $V$ el máximo desde el dato $f$ al sitio de salida más próximo a cero en ese conector. Para cualquier salida en $|x|\le1$ el correspondiente máximo está acotado en módulo por una constante $A_0$ y basta un mismo compacto de entradas. En efecto, en la cota superior el término negativo lineal en la oscilación domina el crecimiento de $f$ de potencia $3/4$. Para la inferior se usa el enlace a esa salida. El enlace parte de un compacto por las dos desigualdades de fondo aplicadas en la salida, y tanto su premio como $f$ ahí están acotados por abajo. Denotemos por $M^\pm$ los máximos de la losa media desde cero hasta los centros $z_0^\pm$, comunes a las dos referencias. Se puede tomar también $0\le M^\pm\le A_0$ por el fondo y la reunión. Estas constantes son uniformes en $|s_0|<1/8$ y $\sigma$ suficientemente pequeña.

La última losa breve comienza en $2-b$ y tiene por centros los puertos. Se puede fijar un intervalo compacto de $b>0$ pequeños tal que, con $r_0<\zeta/4$, $\sigma<b/2$, en el conector final valga lo siguiente para cada precio $P_e\in\{P,Q\}$ y signo $\nu\in\{-,+\}$. Desde cualquier sitio $z$ de entrada a distancia $\le r_0$ del centro $T^\nu$,

<a id="eq-46-01"></a>

$$
     \left|\max_y\big\{U^*_{\rm final}(z,y)+P_e(y)\big\}
                             -P_e(T^\nu)\right|\le 3\lambda .
\tag{43.11 · Salida-puerto}
$$

Para desplazamientos $|z-y|>\zeta/2$ el descuento de orden $b^{-\theta}|z-y|$ en [(Fondo-madre)](#eq-44-10) domina $D(1+|y|)^{3/4}$ y da suma menor que $-D-1$ tomando $b$ pequeño, pues $z$ está acotado. Para desplazamientos menores o iguales el error superior en premio se toma $\le\lambda$ por el factor $b^{\theta/2}$ y el precio varía a lo sumo $\lambda$ por la condición de puerto. Hacia adelante desde el sitio prescrito, el enlace da una pérdida $\le\lambda$ y, por el fondo aplicado con ambos signos, oscilación $\le C_{D,L} b^{3\theta/2}<\zeta/2$. Esto da la cota inferior con margen para redondear.

<a id="sec-46-32"></a>

#### 43.7. Las dos hileras

Después de la segunda losa breve disponemos $m$ losas breves de dos centros, numeradas $1,\ldots,m$. La segunda tiene para esta numeración el índice cero. Las fechas de comienzo $t_l^{\rm br}$ y los centros son

<a id="eq-46-02"></a>

$$
 \begin{aligned}
   t_l^{\rm br} &=(1-l/m)s_+ +(l/m)(2-b),\\
   z_l^\nu &=(1-l/m)z_0^\nu +(l/m)T^\nu,\qquad 1\le l\le m .
 \end{aligned}
\tag{43.12}
$$

La distancia entre centros en cada nivel es al menos $d_1=\min(2e_a,d)$. Los conectores entre niveles consecutivos tienen longitud comparable a $1/m$ si $\sigma$ es suficientemente chica. Tomamos $r_0<d_1/20$.

Si el conector se usa desde el radio de un centro hasta el del signo opuesto en el nivel siguiente, el desplazamiento es al menos $d_1/2$ para $m$ grande, ya que el corrimiento de cada centro es $O_D(1/m)$. Por [(Fondo-madre)](#eq-44-10) todo camino con esas puntas tiene entonces

<a id="eq-46-03"></a>

$$
                          U\le-10-2A_0 .
\tag{43.13 · Cruzar-hileras}
$$

El descuento crece como $m^\theta d_1$ y $A_0$ ya está fijo. En cambio, para un conector usado desde el centro de nivel $l-1$ al de nivel $l$ de un mismo signo $\nu$, su desplazamiento en **sus propias unidades** es

<a id="eq-46-04"></a>

$$
                 O_D((1/m+1/R)m^{2\Theta}) .
\tag{43.14}
$$

Resulta acotado incluso al tomar $m$ grande y luego $S$ suficientemente grande, por $2\Theta<1$. En la completación auxiliar ordinaria, [(Puentes)](#eq-23-08) en ese compacto, el acceso y [(Reloj)](#eq-22-05) dan para todo $h$ fijo que el máximo centrado tiene módulo $\le1$ en unidades de la madre salvo costo $\le C_{D,h}m^{-h\theta}$, incluyendo el posible fallo de acceso. Tomamos $h\theta>2$ y fijamos $m$ tan grande que la suma para los dos ambientes, ambos signos y todos los niveles sea $<p_c/100$. El ensayo es para los centros que dieron los exteriores, fijados antes de la referencia.

Con $m$ fijo elegimos tres opciones de fechas mediante tres pares $(s_0,b)$ en los intervalos permitidos. A duración $\sigma=0$, las fechas de las losas breves son funciones afines no constantes de esos parámetros. Se pueden evitar todas las coincidencias entre opciones excluyendo en cada elección una cantidad finita de rectas. Para $\sigma$ suficientemente pequeña queda al menos la mitad de la separación mínima. En particular queda fijada la constante $\sigma_0$ de [(Premio-exterior)](#eq-44-13).

<a id="sec-46-57"></a>

#### 43.8. Módulo, confinamiento y probabilidad de referencia

Tomemos $0<\varepsilon_0<\lambda/[100(m+3)]$. Queremos que en cada conector, salvo el final, variar las puntas dentro de los radios $r_0$ de los centros cambie cada premio óptimo en a lo sumo $\varepsilon_0$. Para el conector inicial se requiere la misma conclusión para el máximo desde $f$ hacia el radio de cero. Entre los niveles de dos centros se necesita sólo a igual signo. En la losa media pedimos además el módulo de prefijos y la realizabilidad utilizados en [(Valor-medio)](#eq-45-10).

En cada conector los compactos de puntas ya se pueden fijar, usando para el inicial el compacto de entradas que obtuvimos y para los prefijos de la losa media el radio uno. En los ambientes auxiliares por [(Cuatro)](#eq-26-02) se tienen con probabilidad tan alta como se quiera acceso, valor absoluto acotado y módulo $\varepsilon_0$ en un radio positivo suficientemente pequeño. Las duraciones consideradas, incluso las de los prefijos, están en un compacto de fracciones positivas uniforme al disminuir $\sigma$. Un mismo radio sirve para todos esos prefijos y todas las puntas. Se toma $r_0$ suficientemente pequeño dentro de las restricciones previas, dejando margen para el redondeo. En la losa media queda así fijado también $\rho_0$ de [(Valor-medio)](#eq-45-10). Por [(Todos-tramos)](#eq-24-01), el piso de los premios y los compactos de las puntas, todos los óptimos auxiliares necesarios quedan en un compacto fijo, salvo un costo tan pequeño como se quiera. Se pueden imponer todos estos requisitos auxiliares adicionales con fallo total $<p_c/10$.

Fijamos ahora $W$ mayor que ese compacto, que $D+4$, que cuatro y que el mínimo de [(Hijas)](#eq-44-04). Aumentándolo aún por una constante fija, ningún óptimo efectivo de esas conexiones puede mejorar o empatar saliendo de $|x|<W$. En efecto el valor auxiliar es realizable y [(Fondo-madre)](#eq-44-10) da a los caminos que salen una penalización que supera el costo del piso auxiliar uniforme. Esto es posible porque $L$ se fijó independientemente de $W$. En la referencia se conservan así los valores y los módulos necesarios. En el tramo inicial se maximiza sobre una misma lista de entradas para cada extremo, sin requerir un módulo de $f$. Escribiremos $U_l^\nu$ para el máximo entre centros del mismo signo en el conector que termina en el nivel $l$, con $|U_l^\nu|\le1$. Puede diferir entre las dos referencias.

El evento conjunto descrito tiene probabilidad condicional al menos

<a id="eq-46-05"></a>

$$
                      p_c-4p_c/100-p_c/10\ge p_c/2 .
\tag{43.15 · Referencia-común}
$$

Se descontaron del evento de reunión los dos fallos de fondo efectivos, el del fondo auxiliar medio, el de los premios entre centros y los fallos auxiliares adicionales. Ninguno se estimó condicionado en la reunión. La cota vale dado el par de exteriores que pasa las pruebas con los parámetros fijados, para la opción de fechas elegida con esa información. Tras el segundo sorteo en las losas breves sólo conservaremos de la referencia las conclusiones para los conectores, incluidos sus subintervalos en la losa media.

<!-- prueba/47_hileras.md -->

<a id="sec-47-2"></a>

#### 43.9. Precios en el segundo sorteo

Para cada par de puertos ponemos

<a id="eq-47-01"></a>

$$
       Z^+=0,\qquad Z^-=\tfrac12\big[P(q')+Q(q')-P(p)-Q(p)\big].
\tag{43.16}
$$

Así $|Z^-|\le2D$. Entre $Z^\nu+P(T^\nu)$ gana el signo menos y entre $Z^\nu+Q(T^\nu)$ gana el más. La ventaja en ambos casos es la mitad de la diferencia en [(Puertos)](#eq-44-06), al menos $d/2$.

Fijaremos una altura $H$ grande antes de $\pi,\sigma$. Pedimos en [(Premios)](#eq-39-03) tolerancia $\varepsilon_0$, penalización de [(Inactivo)](#eq-39-04) al menos uno y radios $r_0$. En la primera losa breve pedimos $H$ en el centro único. En la segunda pedimos $H$ en los dos centros. Para cada nivel $1\le l\le m$ pedimos en los dos centros los valores

<a id="eq-47-02"></a>

$$
            H-U_l^\nu-\mathbf1_{\{l=1\}} M^\nu
                              +\mathbf1_{\{l=m\}} Z^\nu
\tag{43.17 · Ajuste-hileras}
$$

redondeados a una malla fija con error $\le\varepsilon_0$. Los $U_l^\nu,M^\nu$ son los de la referencia. Las alturas pedidas difieren de $H$ a lo sumo en $C_0=A_0+2D+3$, incluyendo los redondeos. Se toma $H\ge H_0+C_0$ y $H_{\max}=H+C_0$ en [(Premios)](#eq-39-03).

Hay una cantidad acotada de posibles consultas por opción de fechas, enumerando todos los niveles, parejas de puertos y parejas de alturas redondeadas. En las dos primeras losas se eligen exactamente los mismos requisitos y eventos locales para las dos cajas, transportados de una celda canónica. Las mallas y las fechas pueden elegirse comunes para los tamaños $n,n'$ en sus índices comunes. Para $n\le n'\le2n$ se tiene $\log_2 n'\le N+1$, por lo que basta reducir al comienzo el presupuesto de índices excepcionales si ambos se miden con $N$.

Se usa una vez [(Premio-exterior)](#eq-44-13) con la lista así determinada. Tomamos $\pi$ suficientemente chico para su conclusión y para que $2(m+2)\sqrt\pi<1/2$. Después fijamos $\sigma$ suficientemente pequeño para [(Premios)](#eq-39-03) y las restricciones precedentes. Se imponen como condición exterior todas las de [(Datos-exteriores)](#eq-44-05), [(Puertos)](#eq-44-06), [(Fondo-exterior)](#eq-44-09) y [(Premio-exterior)](#eq-44-13). Son condiciones con la frecuencia pedida. Se toma la primera opción de fechas que ambos exteriores admitan, **antes** de generar la referencia.

En la segunda muestra, dado el par de exteriores y toda la referencia, volvemos a sortear con ley ordinaria las partes de las losas breves dentro de los recintos. En las dos primeras se hace el sorteo común y en las demás se hace independiente entre ambientes. Hay independencia entre losas distintas. Para cada requisito local $E$ su costo en probabilidad es $\ge p>0$ uniforme, con la lista de premios ya decidida en la referencia. Son dos eventos locales compartidos y $2m$ independientes. Condicionado en el éxito de todos, la suma de las cotas de fallo de $G$ es $\le2(m+2)\sqrt\pi$, pues para cada losa los otros requisitos locales son independientes y en las compartidas se usa un solo $E$ y se pagan ambos fallos. Por [(Referencia-común)](#eq-46-05) el evento de éxito conjunto tiene probabilidad al menos

<a id="eq-47-03"></a>

$$
                  p_*=(p_c/2)\,p^{2m+2}\big(1-2(m+2)\sqrt\pi\big)>0 .
\tag{43.18 · Costo-empalme}
$$

Se vuelve a sortear también si falló la referencia, en cuyo caso no se reclama éxito. Los premios prescriben un evento a verificar en el nuevo sorteo. El relleno final en cada recinto conserva la ley ordinaria dada la pareja de exteriores.

<a id="sec-47-29"></a>

#### 43.10. Caminos candidatos

En las dos realizaciones finales tomamos un destino, de precio de salida $P_e=P$ o $Q$. Calculamos el valor como suma de $f$, premio en toda la caja y precio de salida, con las normalizaciones ya fijadas. El cálculo vale para la realización de éxito y también si se reemplaza una hija y se prueba una palabra en la zona admitida en [(Valor-medio)](#eq-45-10). En este último caso basta por ahora que la modificación quede en $|x|\le1/2$, con margen temporal $\beta/2$ en la losa media y las dos pruebas locales. Localizaremos primero la separación sin tal reemplazo.

En cada hilera $\nu$ se alcanza por lo menos

<a id="eq-47-04"></a>

$$
 \begin{gathered}
             A_\nu-E_0,\qquad
       A_\nu=V+(m+2)H+Z^\nu+P_e(T^\nu),\\
       E_0=3\lambda+10(m+3)\varepsilon_0<d/100 .
 \end{gathered}
\tag{43.19 · Candidato}
$$

Se elige en cada losa breve el activo del centro correspondiente con premio a distancia a lo sumo $\varepsilon_0$ por debajo del pedido. Se unen sus puntas por óptimos de los conectores. La entrada contribuye $V$ con error $\le\varepsilon_0$ y la losa media $M^\nu$ con error $\le4\varepsilon_0$ por el módulo y [(Valor-medio)](#eq-45-10). Los conectores de la hilera dan los $U_l^\nu$ con error $\le\varepsilon_0$ cada uno y la salida da el precio del puerto con error $\le3\lambda$ por [(Salida-puerto)](#eq-46-01). Al sumar se cancelan los $U_l^\nu$ y $M^\nu$. El error acumulado aparte de la salida es a lo sumo $(1+4+m+(m+2)+m)\varepsilon_0$, incluyendo los redondeos.

<a id="sec-47-45"></a>

#### 43.11. Forzar todos los premios

Un camino que evita $U_C$ vale a lo sumo $D$ por [(Datos-exteriores)](#eq-44-05), también con las modificaciones interiores. Para otro camino sea $Z$ el máximo de $|x|$ a lo largo de la caja y $b_*$ la cantidad de losas breves en que es activo. Su valor es a lo sumo

<a id="eq-47-05"></a>

$$
 \begin{aligned}
   & b_*(H+C_0+1)+2D(1+Z)^{3/4}+C'(1+Z)^\xi\\
   &\hspace{30mm}{}-k'\big[Z-W-2(m+2)\big]^+ .
 \end{aligned}
\tag{43.20 · Omitir}
$$

Los dos datos de borde dan los términos de exponente $3/4$. En cada losa breve inactiva rige [(Inactivo)](#eq-39-04). En los conectores rige [(Fondo-madre)](#eq-44-10) o [(Techo-medio)](#eq-45-07). Por tanto fuera de los tramos activos se conserva una penalización por unidad de oscilación acotada por abajo por $k'>0$. Como el camino visita $|x|\le W$, la suma de las oscilaciones domina $Z-W$. En cada tramo activo se consumen a lo sumo $2r_0\le2$ de oscilación. Esto da [(Omitir)](#eq-47-05) con $C',k'$ independientes de $H,\pi,\sigma$ y del $q$ suficientemente chico.

El supremo en $Z\ge0$ de los tres últimos términos de [(Omitir)](#eq-47-05) es un número finito $C''$. Por [(Candidato)](#eq-47-04) basta exigir

<a id="eq-47-06"></a>

$$
        (m+2)H-A_0-3D-E_0
            >\max\{D,\ (m+1)(H+C_0+1)+C''\}
\tag{43.21}
$$

para que todo ganador sea activo en **todas** las losas breves. Así se fija $H$ antes de la lista de consultas y la elección de $\pi,\sigma$.

<a id="sec-47-64"></a>

#### 43.12. Excluir todo cruce

Para un camino activo en todas las losas breves escribimos $\nu_0,\ldots,\nu_m$ para los signos de los centros usados en las losas de dos centros. Sea $J$ el número de cambios de signo. En cada losa activa restamos de la altura pedida, aumentada en $\varepsilon_0$, el premio efectivo del camino. Llamemos $\Lambda$ a la suma de esas diferencias no negativas, incluyendo la losa de centro único. El mismo cálculo que el de [(Candidato)](#eq-47-04), ahora por arriba, da el mayorante

<a id="eq-47-07"></a>

$$
 \begin{aligned}
     A_{\nu_m}+E_0-\Lambda-9J
        +M^{\nu_0}-M^{\nu_1}
                -2A_0\mathbf1_{\{\nu_0\ne\nu_1\}} .
 \end{aligned}
\tag{43.22 · Costo-cruces}
$$

En efecto en cada paso $l$ se resta el premio $U_l^{\nu_l}$ del conector hacia el centro de **llegada** desde su propia hilera. Si hubo cruce, el conector usado da a lo sumo $-10-2A_0$ por [(Cruzar-hileras)](#eq-46-03), frente a $U_l^{\nu_l}\ge-1$. Se pierde al menos $9+2A_0$, guardando el segundo sumando sólo en el primer paso. La losa media aporta $M^{\nu_0}$ y el ajuste en $l=1$ resta $M^{\nu_1}$. La diferencia queda absorbida aun si se cruzó allí.

Comparando con [(Candidato)](#eq-47-04) para el mismo signo terminal, todo ganador tiene $J=0$ y $\Lambda\le2E_0$. Por la ventaja $d/2>2E_0$ entre signos, gana siempre la hilera menos hacia el primer destino y la más hacia el segundo. En particular en cada losa breve el premio de todo ganador supera la altura pedida menos uno. Estos cálculos valen sin elegir desempate y en todas las versiones de prueba.

<!-- prueba/48_empalme.md -->

<a id="sec-48-2"></a>

#### 43.13. Exactitud del empalme

En las realizaciones de éxito antes de cualquier reemplazo de hija, consideremos dentro de cada ambiente los dos ganadores inferiores de equilibrio. Sus segmentos en la losa media son óptimos entre sus propias puntas, todas de radio $\le2e_a$, por actividad en las dos losas breves adyacentes. Pasan por un mismo punto del tercio medio y están separados en las últimas $2\beta$ unidades, pues sus salidas tienen signos distintos. Al coincidir comparten todo el pasado por el desempate inferior. Su separación queda por lo tanto en la losa media con margen temporal al menos $\beta$ de ambos extremos. La posición de la fila inferior allí satisface $|x|<1/8$ por [(Techo-medio)](#eq-45-07).

Comparemos ahora, para un mismo destino relativo, los elegidos de los **dos ambientes**. Por [(Costo-cruces)](#eq-47-07) y el cobro común de [(Premios)](#eq-39-03) hay un encuentro en la primera losa breve y uno en la segunda. En efecto, cobran en el mismo centro, tienen premio mayor que el pedido menos uno y comparten las marcas locales y las decisiones de construcción de esos centros. Cortamos en las posiciones inmediatamente posteriores a las respectivas marcas comunes. Los dos segmentos entre cortes quedan en los relojes compartidos, por actividad en las losas breves y confinamiento en la media. Cada uno es realizable en el otro ambiente, lo que prueba que ambos tienen el mismo premio por optimalidad. Además son iguales como caminos. Cada uno era el óptimo inferior entre esos puntos en su propio ambiente, pues sustituirlo por uno más bajo daría un óptimo global que contradice la elección inferior. El camino del otro es una opción óptima, luego la desigualdad vale en ambos sentidos. Así los dos caminos izquierdos coinciden por traslación en toda la losa media y lo mismo los dos derechos. Se han identificado las separaciones, incluyendo la fila inferior. Como $w>1/2$ y $|s_0|+a<1/2$, quedan estrictamente dentro de ambas celdas.

Nuevamente comparemos para el mismo destino relativo, ahora tras un reemplazo como en el enunciado de [(Empalme)](#eq-45-02). Sea $\omega$ una palabra de prueba en un punto de la celda hija, con una marca en $i$, una en $i+1$ o ambas en cualquiera de los dos órdenes. Trasladamos también esas filas y el tiempo de la palabra. Denotemos por $F_j(\omega)$ el valor en el ambiente $j=1,2$ con esa palabra, donde $\varnothing$ designa el fondo de reemplazo. Podemos comparar un ganador para $F_1(\varnothing)$ y uno para $F_2(\omega)$. Por el mismo cálculo de [(Costo-cruces)](#eq-47-07) hay dos cobros comunes que rodean la losa media y esos ganadores permanecen entre ellos en la zona compartida, usando ahora [(Valor-medio)](#eq-45-10) y [(Techo-medio)](#eq-45-07).

Intercambiamos los tramos entre las caras posteriores de los cobros comunes, **trasladando con ellos la palabra de ensayo**. En los ambientes de llegada las dos trayectorias son admisibles y se conserva la suma de los valores. Las posiciones de empalme son las mismas, las marcas entre los encuentros son las mismas con la palabra atribuida al ambiente correspondiente, y se conservan los datos de entrada y de salida de cada ambiente. Así

<a id="eq-48-01"></a>

$$
                   F_1(\varnothing)+F_2(\omega)
                         \le F_1(\omega)+F_2(\varnothing).
\tag{43.23}
$$

El intercambio desde las palabras opuestas da la desigualdad inversa. No se necesita coincidencia de las trayectorias con palabras distintas. Los incrementos son idénticos, incluso al volver a unidades originales porque la escala $B$ es común y las constantes de centrado en cada problema se cancelan.

Para cada destino conocemos así en ambos problemas los mismos incrementos respecto de la palabra vacía al insertar $l$, $li$ e $il$, con $l=i+1$. El incremento para $li$ menos el de $l$ es $X$ y el de $il$ menos el de $li$ es $d$ por [(Datos-arista)](#eq-09-03). Esto identifica los dos argumentos en ambos destinos y por [(Área)](#eq-09-06) y [(Mitad)](#eq-17-02) se concluye [(Empalme)](#eq-45-02). La demostración se aplica a todos los ensayos admisibles con las mismas pruebas de la hija.

En resumen, se escogen primero puertos, $p_c$ y $L$. Luego se fijan $a,A_0,\beta$, el rango de $b$, el número $m$ y las tres opciones. Siguen $\varepsilon_0$, los radios de los módulos, $r_0$ y $W$. Se fija $H$ por [(Omitir)](#eq-47-05), se enumeran los pedidos y se eligen $\pi$ y $\sigma$. El margen para $q$ se toma después de todo lo anterior. Los umbrales de $S$ y $qS$ son uniformes una vez fijados esos parámetros. Las pruebas de referencia y [(Costo-empalme)](#eq-47-03) dan la probabilidad prometida, sin imponer una aceptación de la hija en el éxito de la madre.

<!-- prueba/49_masas.md -->

<a id="cap-49"></a>

### 44. Comparación de masas de contacto

En [(Sesgo)](#eq-34-01) escribimos $Z_*=B_{0n}/(2I_{0n})$ con valor cero donde $I_{0n}=0$. Probaremos sin [(CU)](#eq-55-10) que, para $n\le n'\le2n$ y $N=\log_2 n$,

<a id="eq-49-01"></a>

$$
 \begin{aligned}
         |M_n-M_{n'}|&\le C e^{-d N^{1/5}},\\
     \left|\int I_{0n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                  &\le C' e^{-d' N^{1/5}} .
 \end{aligned}
\tag{44.1 · Comparar}
$$

La ley de la derecha es la ordinaria y $\lambda$ usa esa misma ley con suma en la fila e integración en la época. El test $\Phi$ es una función Lipschitz acotada de un número fijo de diferencias de alturas a tiempo cero en filas deterministas de radio $A n$, centradas y divididas por $\sqrt n$. Se admiten cotas fijas de $A$, del número de filas, de la norma y de la constante de Lipschitz. La uniformidad es local en el precio $r$, el mismo en las dos experiencias. La sumabilidad diádica de esta tasa permitirá pasar al límite en la masa. Para obtener la estimación escrita usaremos también el cambio de tiempos de [(Niveles)](#eq-09-12) en el control de los fallos de una hija.

<a id="sec-49-14"></a>

#### 44.1. Los datos que se revelan

En un índice $j$ del rango considerado para [(Hijas)](#eq-44-04), sea

<a id="eq-49-02"></a>

$$
 m_C=\int_{-\infty}^0\sum_{i:(t,i-ct)\in C}
          \mathbb E[I_{0n}(i,t)\mid\mathcal O_C]\,dt,\qquad
                  \sum_C\mathbb E m_C=M_n .
\tag{44.2}
$$

Se integra con Poisson ordinario en el recinto determinista $U_C$. Sea $C_j$ la celda del punto marcado bajo $\nu_n$ y $G_j=(C_j,\mathcal O_{C_j})$, donde por información se entiende el registro de los relojes indicados. Al bajar el índice se revela más, porque la hija determina a la madre y su recinto está contenido en el de ésta. Ponemos

<a id="eq-49-03"></a>

$$
                         g_j(G_j)=\mathbb E_{\nu_n}[Z_*\mid G_j] .
\tag{44.3}
$$

Por Tonelli, en cada celda $C$ la ley del dato es la ley ordinaria del exterior con densidad $m_C/M_n$. Dado el dato, el interior con punto tiene densidad $I_{0n}/m_C$ respecto de Poisson ordinario en $U_C$, conteo de filas y Lebesgue en la parte de $C$ a tiempos negativos. En particular la transición desde una madre $C$ hacia sus hijas $D$ de un nivel inferior, conservando el exterior previo, es

<a id="eq-49-04"></a>

$$
                  \Pi_C(D,d\omega)=
                       \frac{m_D}{m_C}\,d\mathbb P_{U_C\setminus U_D}(\omega).
\tag{44.4 · Transición-celdas}
$$

Se suma en $D$, con $m_D$ calculada en el exterior ampliado. Aquí y en adelante sólo importan los datos de masa positiva y finita. Estas fórmulas dan versiones por integración en espacios borelianos estándar de configuraciones, que se pueden representar en cada fila y cada intervalo de tiempo unitario por listas ordenadas finitas. Las identidades se pueden tomar simultáneas en la familia numerable de celdas, salvo conjuntos nulos de exteriores.

<a id="sec-49-35"></a>

#### 44.2. Masa excesiva

Para $t$ suficientemente grande y hasta cualquier potencia fija de $N$ se tiene

<a id="eq-49-05"></a>

$$
                      \nu_n\{m_{C_j}>t\}\le C e^{-d t^{1/3}}.
\tag{44.5 · Masa-excesiva}
$$

En efecto para $A_C=\{m_C>t\}$ se cumple

<a id="eq-49-06"></a>

$$
 \mathbb P(\cup_C A_C)\le\frac1t\sum_C\mathbb E[m_C\mathbf1_{A_C}]
                =\frac{M_n}t\,\nu_n(A_{C_j}).
\tag{44.6}
$$

Tomamos $l=\lfloor\alpha t^{1/3}\rfloor$ con $\alpha>0$ pequeña. Incluso para un punto en el borde de la celda, el recinto contiene todas las filas a distancia $\le l+2$ durante la unidad anterior, ya que $S\ge n^{1/4}$ y $R\ge d n^{\theta/2}$. Por [(Exterior-directo)](#eq-17-15)

<a id="eq-49-07"></a>

$$
     M_n\nu_n(A_{C_j})\le C l^3 t^{-1}M_n\nu_n(A_{C_j})+C e^{-d l}.
\tag{44.7}
$$

Se absorbe el primer término con $\alpha$ suficientemente pequeña y se usa $M_n\ge1/2$.

<a id="sec-49-53"></a>

#### 44.3. Una hija irregular en la ley marcada

Sean $k$ un número de niveles suficientemente grande, $j,j-k$ en el rango y $q=2^{-k}$. Sea $F_j$ el fallo de [(Techo-hija)](#eq-45-03) o [(Enlace-hija)](#eq-45-04) para la hija del punto marcado a nivel $j-k$, en unidades de la madre de índice $j$. Se ensaya la **configuración de fondo** sin las inserciones de prueba. Esta condición se define para toda hija, independientemente de que contenga o no una separación. Para $b_0>0$ fijo probaremos

<a id="eq-49-08"></a>

$$
          \nu_n\{m_{C_j}\ge b_0,\ F_j\}
                         \le C_{b_0} e^{-d k}.
\tag{44.8 · Hija-marcada}
$$

Para cada madre e hija deterministas reforzamos la prueba superior pidiéndola para caminos en $|x|\le3$, con el mismo coeficiente de descuento y el término positivo dividido por diez. En la inferior pedimos un enlace con ambas tolerancias divididas por diez en **cada subintervalo** hacia todo sitio de salida en $|x|\le1$, contenido en $|x|\le2$. Incluimos los cortes a ambos lados de las marcas. El cálculo de [(Techo-hija)](#eq-45-03) y [(Enlace-hija)](#eq-45-04) vale con este refuerzo, con $k_2$ inicialmente suficientemente chico. El error en posición acotada era $\le Cq^{\theta/2}$ y la oscilación del enlace $\le C q^{3\theta/2}$. El fallo cuesta $\le C_h q^h$ para todo $h>0$ y el ensayo sólo lee relojes del recinto materno, aun si para probar su probabilidad se empleó una extensión auxiliar.

Denotemos por $A$ la unión ordinaria de los fallos reforzados en alguna hija de alguna madre con $m_C\ge b_0$. La prueba reforzada de cada hija fija es independiente de $\mathcal O_C$. Por [(Hijas)](#eq-44-04),

<a id="eq-49-09"></a>

$$
     \mathbb P(A)\le C_h q^{h-1-2\Theta}\sum_C\mathbb P(m_C\ge b_0)
                    \le C_h q^{h-1-2\Theta} M_n/b_0 .
\tag{44.9 · Unión-hijas}
$$

<a id="sec-49-72"></a>

#### 44.4. Cambiar los tiempos sin perder la estimación superior

Para pasar a la ley marcada usemos la siguiente variante de [(Exterior-directo)](#eq-17-15). Sea $E$ un suceso marcado que con $I_{0n}>0$, $m_i+K_i\le l$, implica un único suceso ordinario $A$ **después** de la contracción y las dos inserciones de [(Niveles)](#eq-09-12). Aquí $m_i$ es la suma de amplitudes en las dos filas y $K_i$ el número de antecesoras de $(i,u)$ durante la unidad previa. Basta que la implicación valga casi seguramente para las elecciones de tiempos. Entonces

<a id="eq-49-10"></a>

$$
                 M_n\nu_n(E)\le C l^3\mathbb P(A)+C e^{-d l}.
\tag{44.10 · Niveles-evento}
$$

En efecto se descarta la cola de $m_i+K_i$ por [(Contacto)](#eq-15-17) usando $I_{0n}\le m_i^2$. En el resto el salto de [(Máximo-estricto)](#eq-09-09) se mantiene con las restricciones de partida y, en la suma por niveles de la configuración de llegada, todos los pares se mayoran con el mismo factor $\mathbf1_A$. Antes de soltar las restricciones se impone en la llegada que la primera marca sea la última de la fila $i$ anterior a la segunda. Se conserva esta condición al aplicar [(Inserción)](#eq-01-15) a pares, de modo que cada segunda marca real sigue teniendo a lo sumo una primera posible. La cota de densidad $\mathrm e$, el costo $l+1$ de la primera época, la desigualdad $I_{0n}\le l X_0$ y el tope de $2l+1$ niveles son los mismos de [(Niveles)](#eq-09-12). No se requiere recuperar el suceso $E$ en la configuración de llegada. Se trabaja primero en horizonte finito y luego por monotonía.

Apliquemos esto con $l=k$ al suceso de [(Hija-marcada)](#eq-49-08) y con $A$ de [(Unión-hijas)](#eq-49-09). Todas las operaciones de la transformación quedan en el recinto materno, pues $k=O(N)$, y en el intervalo físico $[u-1,u]$ dentro de la losa temporal de la hija, porque $u$ está en la celda hija y $qS$ es grande. La condición $m_C\ge b_0$ no cambia. Mostremos que si la hija pasa el refuerzo después de las operaciones, pasaba las dos pruebas requeridas antes de ellas.

**Techo.** Dada en el fondo de partida una trayectoria de un subintervalo en $|x|\le2$, trasladamos cada uno de sus cobros al tiempo que le corresponde tras contraer. Los cobros consecutivos son en filas iguales o contiguas. Por eso conservan su orden, aunque otras parejas de relojes puedan haberlo invertido. Realizamos los mismos saltos en los nuevos tiempos y mantenemos las permanencias. Se puede extender el comienzo del subintervalo hacia atrás en una unidad física, deteniéndose en el borde de la losa. Se mantiene la época final, pues las marcas sólo se adelantan. Así caben todos los cobros originales, incluidos los de borde, y se admiten los adicionales por permanencia. Los cortes se leen en la cara necesaria para incluir el cobro, con la misma convención en ambas realizaciones.

Las posiciones transversales en los dos extremos y a cada lado de cada salto cambian a lo sumo $c/R$ respecto de sus valores correspondientes. Entre ellos varían linealmente, de modo que el camino nuevo queda en $|x|\le3$ y su oscilación es al menos $D'-2c/R$ si la original era $D'$. El premio centrado nuevo es al menos el original menos $v(r)/B$ por la extensión temporal. Las inserciones adicionales no disminuyen ese premio. Por el techo reforzado, en el fondo de partida

<a id="eq-49-11"></a>

$$
              U\le q^{\theta/4}/10-k_2 q^{-\theta}D'
                       +v(r)/B+2k_2 c q^{-\theta}/R .
\tag{44.11}
$$

Los dos últimos términos son $O_K(q^\theta)$ por $qS\ge1$, y se obtiene [(Techo-hija)](#eq-45-03). Este transporte usa la lista de cobros de cada camino. Conservar sólo las alturas al final de la unidad no bastaría para controlar subintervalos.

**Enlace.** Retrocediendo desde una salida en $|x|\le1/2$, se usa el enlace reforzado en la porción posterior a la unidad afectada, se permanece en la fila durante la unidad y se usa el enlace reforzado en la porción anterior hacia la posición así obtenida. Se corta justo después de las marcas de la unidad en su borde superior y antes de ellas en el inferior. En las porciones exteriores los relojes no han cambiado. La posición para pedir el segundo enlace tiene módulo a lo sumo $1/2+q^{\theta/2}/10+c/R<1$. La pérdida es a lo sumo $q^{\theta/4}/5+v(r)/B$ y la oscilación a lo sumo $q^{\theta/2}/5+c/R$. Se cumplen [(Enlace-hija)](#eq-45-04) y la contención.

Queda probada la implicación hacia $A$. Por [(Niveles-evento)](#eq-49-10) y [(Unión-hijas)](#eq-49-09) con $h>1+2\Theta$, el costo es $\le C_{b_0} k^3 2^{-k(h-1-2\Theta)}+C e^{-d k}$, lo que prueba [(Hija-marcada)](#eq-49-08). Incluso se obtiene $C_{p,b_0} q^p$ para cada $p>0$ fijo. Basta tomar $h>p+1+2\Theta$ y $l=\lceil C_p' k\rceil$ con $d C_p'>p\log 2$. Los márgenes siguen bastando pues $l=O_p(N)$ con constante determinista dependiente de $p$.

<!-- prueba/50_acoplar.md -->

<a id="sec-50-2"></a>

#### 44.5. Una parte de las transiciones verdaderas

Consideremos dos datos de madres al mismo índice $j$ que satisfagan la condición exterior de [(Empalme)](#eq-45-02), en los dos experimentos de tamaños $n,n'$. Usamos $k$ y $j-k$ admisibles para ambos como en [(Hija-marcada)](#eq-49-08). Denotamos las masas de las dos madres por $m_1,m_2$ y sus verdaderas transiciones a las hijas por $\Pi_1,\Pi_2$. Construiremos una submedida sobre los dos datos hijos con marginales dominadas por esas transiciones, de masa al menos

<a id="eq-50-01"></a>

$$
                 \frac{p_*}{2\max(m_1,m_2)} .
\tag{44.12 · Porción}
$$

En esa submedida se tendrá, para $i=1,2$ y las probabilidades marcadas respectivas,

<a id="eq-50-02"></a>

$$
 \begin{aligned}
           r_i&=\nu^{(i)}(F_j\mid G_{j-k}^{(i)}),\\
           |g_{j-k}^{(1)}-g_{j-k}^{(2)}|&\le r_1+r_2 .
 \end{aligned}
\tag{44.13 · Proximidad}
$$

Usamos las versiones por integración en los exteriores de medida plena.

**Dominación.** Hacemos el sorteo acoplado de los rellenos ordinarios de las madres. En el éxito de [(Empalme)](#eq-45-02) retenemos en cada versión la hija que contiene la separación y los relojes exteriores a esa hija. Se usa la fila inferior $i$ para la separación en $i+1$. Los dos datos se corresponden por la posición relativa de sus celdas. La medida conjunta restringida al éxito, sin normalizar, tiene masa $\ge p_*$.

Para cada test no negativo $\psi$ del dato hijo en una de las marginales, la integral en esta medida está acotada por la esperanza en el relleno ordinario de la madre de la suma de $\psi$ en las separaciones dentro de su celda. En efecto, omitiendo el éxito se conserva la ley ordinaria **dado el par de exteriores**. Si $D$ es la celda que contiene $(u,i-cu)$, la marca en $i+1$ está en $U_D$ aun para un punto del borde. Retirarla no cambia $\psi(D,\mathcal O_D)$. Aplicamos [(Separación-interior)](#eq-37-04) con el exterior materno fijado y obtenemos como mayorante

<a id="eq-50-03"></a>

$$
      2\sum_{D\subset C}
       \int\psi(D,\mathcal O_D)\,m_D\,d\mathbb P_{U_C\setminus U_D}
                       = 2m_C \int\psi\,d\Pi_C .
\tag{44.14}
$$

Se suma en las hijas del nivel consultado. La desigualdad antes de escribir la transición vale también para $\psi=1$ si la masa de una madre fuese cero, caso que queda por eso excluido. Resulta $m_1,m_2\ge p_*/2$. Dividimos la medida conjunta por $2\max(m_1,m_2)$ y obtenemos [(Porción)](#eq-50-01) con la dominación pedida. En particular las masas de las hijas son positivas y finitas casi seguramente en esta parte de las transiciones.

**Comparar las etiquetas.** Dados los datos hijos obtenidos en el éxito, hacemos un solo relleno nuevo de las dos hijas por traslación, con ley ordinaria antes de ponderar por contacto. En la losa temporal de la hija y en $|x|\le2$ de la madre, la parte exterior de ese nuevo relleno ya era común. El fallo $F_j$ es por lo tanto el mismo en ambas realizaciones, para cada relleno común. En su complemento coinciden por [(Empalme)](#eq-45-02) las dos masas sin normalizar de $I$ y también las de $I Z_*=B_{ab}/2$, por traslación del conteo y del tiempo. La garantía se integra para cada realización que había producido el éxito. Los resultados de la integración son funciones de los datos hijos. No se condiciona el relleno nuevo en producir la separación observada.

Si la masa buena de $I$ es positiva, sea $z$ el cociente común de las integrales buenas de $I Z_*$ e $I$. Cada $g_{j-k}^{(i)}$ es entonces $(1-r_i)z$ más un término en $[0,r_i]$. Difiere de $z$ en a lo sumo $r_i$, lo que prueba [(Proximidad)](#eq-50-02). Si esa masa es cero, ambos $r_i$ valen uno y la comparación es inmediata.

Completamos la submedida, digamos de masa $s$, por el producto de los dos restos marginales dividido por $1-s$ si $s<1$. Un indicador distingue la parte de éxito del resto. Se trata de un núcleo medible. Las elecciones de malla, opciones y niveles usan órdenes fijos en conjuntos finitos o numerables, y las probabilidades y restricciones se calculan por integración de los sorteos ordinarios. Los dos hijos tienen las transiciones prescritas al incluir ambas partes. Tras revelar el indicador no se presupone esta propiedad en cada parte.

<a id="sec-50-36"></a>

#### 44.6. Intentos hasta la primera aceptación

Fijamos $\eta<1/1000$ en las pruebas exteriores y usamos

<a id="eq-50-04"></a>

$$
   j_0=\lfloor 2N/5\rfloor,\qquad j_1=\lceil (N+1)/4\rceil,
        \qquad k=\lceil N^{1/5}\rceil,\qquad t_*=N^{3/5}.
\tag{44.15}
$$

Los dos índices extremos están en el rango común para $n$ grande. El dato al nivel $j$ será admisible si cumple las condiciones exteriores y $m_{C_j}\le t_*$. Para cada lista marcada entre esos extremos, salvo probabilidad $C\exp(-d N^{1/5})$ hay a lo sumo $2\eta N$ índices no admisibles. En efecto [(Masa-excesiva)](#eq-49-05) da esa cota aun para el fallo en algún índice al sumar sobre $O(N)$ índices y reducir $d$. La conclusión del paso a la marca en las pruebas exteriores da costo $C\exp(-d'\sqrt N)$, con presupuesto de excepciones ajustado para los dos tamaños.

Empezamos con datos **independientes** al nivel $j_0$ según sus leyes marcadas respectivas. Si $j-j_1\ge k$ hacemos lo siguiente.

- Cuando alguno no es admisible bajamos un índice, usando las transiciones verdaderas independientes.
- En otro caso intentamos la transición conjunta a $j-k$ con [(Porción)](#eq-50-01). Si se usa la parte de éxito detenemos la comparación al llegar a ese nivel, y si se usa el resto continuamos desde los datos obtenidos.

Si quedan menos de $k$ niveles, detenemos la comparación sin más intentos. Sea $J$ el nivel de parada. Después de parar se pueden completar ambas exploraciones hasta $j_1$ con las transiciones verdaderas.

**Conservación de las leyes.** Dada la historia conjunta antes de cada paso, incluyendo los indicadores anteriores, la distancia del paso está determinada y la ley marginal del nuevo dato es exactamente la verdadera transición a esa distancia, integrando el nuevo indicador. Para cualquier función acotada $\psi$ del dato de una marginal en $j_1$, sea $\psi_j$ su esperanza condicional en $G_j$ en la ley marcada original. Por [(Transición-celdas)](#eq-49-04) y la torre, $\psi_j(G_j)$ observado en los pasos de esa marginal es una martingala en la historia conjunta. La torre vale en los datos visitados aun con elección adaptativa del índice. Si un conjunto es nulo en una ley marcada de llegada, la transición le da masa cero desde casi todo dato de cada nivel de partida. Por inducción, integrando el indicador de cada paso y sumando en los índices posibles, la ley de cada dato en el suceso de visitar su nivel es absolutamente continua respecto de su marginal marcada. Se puede congelar al llegar a $j_1$ y usar un número determinista de pasos acotado por $j_0-j_1+1$. Por tanto el dato final de cada exploración completada tiene su ley marcada. Como determina todos los datos anteriores por restricción, la lista completa, incluidos los niveles saltados, tiene también su ley y coincide con lo observado en los pasos efectivos. Esta justificación permite usar la frecuencia y [(Hija-marcada)](#eq-49-08) **sin** atribuir la ley original a una transición condicionada en su fracaso.

**Probabilidad de llegar sin éxito.** Si no hay éxito y se cumplen las dos frecuencias, se hacen al menos

<a id="eq-50-05"></a>

$$
         \frac{j_0-j_1-k-4\eta N}{k}\ge d_0 N^{4/5}
\tag{44.16}
$$

intentos, porque el número de descensos unitarios sin intento es a lo sumo $4\eta N$. Dada la historia al comenzar cada intento, su probabilidad de éxito es $\ge p_* /(2t_*)$. La probabilidad de realizar y fallar $m$ intentos consecutivos es a lo sumo $(1-p_* /(2t_*))^m$, aplicando la torre al comienzo de cada intento existente y acotando por uno la probabilidad de llegar al siguiente. Para $m=\lfloor d_0 N^{4/5}\rfloor$ la cota es $\le C\exp(-d N^{1/5})$. Sumamos aparte el costo de los fallos de frecuencia. En esta multiplicación no se ha condicionado en la frecuencia futura.

**Error en éxito.** Por [(Proximidad)](#eq-50-02) y la cota inferior $p_*/2$ de las masas maternas en cada intento, la contribución a la esperanza de la diferencia absoluta de los dos $g_J$ en el evento de éxito es a lo sumo

<a id="eq-50-06"></a>

$$
         \sum_{j=j_1+k}^{j_0}\sum_{i=1,2}
            \mathbb E_{\nu^{(i)}}\left[
            \mathbf1_{\{m_{C_j}\ge p_*/2\}}
                   \nu^{(i)}(F_j\mid G_{j-k})\right] .
\tag{44.17}
$$

Para cada nivel inicial de intento se descartó el resto de las condiciones de éxito, usando las dos listas completadas. La indicadora se lee en el dato hijo. Por la torre cada término es $\le C e^{-d k}$ por [(Hija-marcada)](#eq-49-08), por lo que la suma es $\le C'\exp(-d' N^{1/5})$.

Los dos $g_j$ observados son también martingalas hasta parar por el mismo argumento con $\psi=g_{j_1}$. Por Jensen condicional en los datos de partida y la cota uno en la falta de éxito obtenemos

<a id="eq-50-07"></a>

$$
       \mathbb E|g_{j_0}^{(1)}-g_{j_0}^{(2)}|
       \le\mathbb E|g_J^{(1)}-g_J^{(2)}|\le C e^{-d N^{1/5}} .
\tag{44.18 · Etiqueta}
$$

Al tomar las medias en [(Sesgo)](#eq-34-01) y usar $v(r)\ge1$, $M_n,M_{n'}\le C$, obtenemos la primera desigualdad de [(Comparar)](#eq-49-01). Repitiendo para $n'=n$ y usando independencia inicial, otra aplicación de Jensen da

<a id="eq-50-08"></a>

$$
       \mathbb E_{\nu_n}\left|g_{j_0}-\frac{v(r)}{2M_n}\right|
                          \le C e^{-d N^{1/5}} .
\tag{44.19 · Etiqueta-inicial}
$$

<!-- prueba/51_factorizar.md -->

<a id="sec-51-2"></a>

#### 44.7. Un test que sólo usa el exterior

Para las pruebas $\Phi$ del enunciado, con norma supremo a lo sumo uno por normalización, existe $\widehat\Phi$ medible en $G_{j_0}$, de módulo a lo sumo uno, con

<a id="eq-51-01"></a>

$$
               \mathbb E_{\nu_n}|\Phi-\widehat\Phi|
                                 \le C e^{-d\sqrt N}.
\tag{44.20 · Test-exterior}
$$

La información en $G_{j_0}$ incluye los relojes anteriores y posteriores a la caja. Aprovechamos que su duración es de orden menor que $\sqrt n$.

Por [(Reloj)](#eq-22-05) hay $\epsilon>0$ fijo tal que $T_n\ge n^{1+\epsilon}$ y $T_n\le C n^{1/(2\theta)}$ para $n$ grande. Tomemos $A'>1+1/(2\theta)$. Por [(Zona)](#eq-34-04) con $L=n^{\epsilon'}$, $0<\epsilon'<\min(\epsilon,1/2)$, basta considerar puntos con

<a id="eq-51-02"></a>

$$
                n\le -u\le n^{A'},\qquad |i-cu|\le n^{3/2},
\tag{44.21}
$$

salvo un fallo de la magnitud permitida. Las celdas que pueden contenerlos al índice $j_0$ son una lista determinista de cantidad polinómica. En todas ellas el corte superior $t_+$ es anterior al presente y los dos cortes están separados por $4S=O(n^{2/5})$.

Para una celda de esa lista usamos como $\widehat\Phi$ el mismo test calculando las alturas desde los datos de entrada al corte inferior $t_-$, sin marcas **en toda la recta** entre los dos cortes, y usando a partir de $t_+$ todos los relojes hasta el presente. Para las diferencias basta la entrada reanclada, medible en el pasado por la construcción causal. Fuera de la lista ponemos cero.

En ley ordinaria se pueden imponer para todas las celdas de la lista los dos requisitos siguientes, con fallo $O(n^{-p})$ para cada $p$ fijo.

1. Los conos de las posiciones consultadas al retroceder hasta el corte superior sólo usan en él filas de módulo $\le n^{A'+2}$. Basta la cola de Poisson del alcance en un tiempo $O(n^{A'})$.
2. En todas las filas de ese radio los aumentos de altura **sin centrar** entre cortes están a lo sumo en $n^{9/20}$. En efecto por [(Cruda)](#eq-08-06) y estacionariedad su norma de orden $h$ fijo es a lo sumo $C_h n^{2/5}$. Markov a orden suficientemente alto da la cota aun tras unir sobre celdas y filas.

Para la celda del punto marcado el costo de fallo es a lo sumo $C e^{-d N}$. En [(Niveles-evento)](#eq-49-10) se puede usar $l=\lceil N\rceil$ y como suceso de llegada el fallo en alguna de las celdas de la lista. El cono desde el presente al corte superior no cambia al hacer las operaciones en la última unidad antes de la marca y en la marca. Las alturas en el corte inferior no cambian y las del superior sólo pueden crecer. En efecto la contracción preserva el estado al tiempo del ensayo antes de agregar las marcas y las inserciones son crecientes para los valores posteriores. Esto verifica la implicación de sucesos. No hace falta conservar la localización del punto en la realización de llegada.

En el éxito, por [(Caminos)](#eq-01-02) el cambio de cada altura terminal al omitir la losa es de módulo a lo sumo $n^{9/20}$, pues basta el control del cambio de entrada en el cono. Al restar y dividir por $\sqrt n$ se tiene error a lo sumo $2n^{-1/20}$ en cada argumento. La cota Lipschitz y los costos de los fallos dan [(Test-exterior)](#eq-51-01).

<a id="sec-51-29"></a>

#### 44.8. Factorizar y quitar el sesgo

Por [(Etiqueta-inicial)](#eq-50-08) y [(Test-exterior)](#eq-51-01),

<a id="eq-51-03"></a>

$$
 \begin{aligned}
 |\operatorname{Cov}_{\nu_n}(Z_*,\Phi)|
   &\le \mathbb E_{\nu_n}|g_{j_0}-\mathbb E_{\nu_n}Z_*|
                           +\mathbb E_{\nu_n}|\Phi-\widehat\Phi|\\
   &\le C e^{-d N^{1/5}} .
 \end{aligned}
\tag{44.22}
$$

En efecto en el término con $\widehat\Phi$ se puede condicionar en $G_{j_0}$ y en el otro basta $|Z_*-\mathbb E_{\nu_n}Z_*|\le1$. Por [(Unidad)](#eq-17-09) para el test invariante $\Phi$, cuya suma de costos Lipschitz por coordenada es $O(n^{-1/2})$, se tiene

<a id="eq-51-04"></a>

$$
        2M_n\mathbb E_{\nu_n}(Z_*\Phi)
                 =\int B_{0n}\Phi\,d\lambda
                 =v(r)\mathbb E\Phi+O(n^{-1/2}).
\tag{44.23}
$$

Restando la covarianza y usando $2M_n\mathbb E_{\nu_n}Z_*=v(r)\ge1$ obtenemos

<a id="eq-51-05"></a>

$$
                     |\mathbb E_{\nu_n}\Phi-\mathbb E\Phi|
                             \le C e^{-d N^{1/5}}.
\tag{44.24 · Quitar-sesgo}
$$

Multiplicamos por $M_n$ y queda la segunda conclusión de [(Comparar)](#eq-49-01). Se admiten traslaciones comunes de las filas y factores acotados y acotados por abajo en la escala de las longitudes y la de normalización, por cambio de la función de prueba.

<!-- prueba/52_abrir.md -->

<a id="cap-52"></a>

### 45. Incrementos gaussianos a partir de los contactos

En el equilibrio ordinario a tiempo determinista usaremos el perfil [(Perfil)](#eq-16-07) y el parámetro de error

<a id="eq-52-01"></a>

$$
                L_n=(\log(2+n))^{1/5}.
\tag{45.1}
$$

Las constantes siguen siendo locales en el precio. El objetivo de este capítulo es identificar todos los incrementos del límite espacial sin suponer [(CU)](#eq-55-10) ni una fórmula para la varianza asintótica.

<a id="sec-52-9"></a>

#### 45.1. Una constante límite y tests de muchas filas

Por [(Comparar)](#eq-49-01) existe

<a id="eq-52-02"></a>

$$
 \begin{aligned}
      M_\infty(r)&=\lim_{n\to\infty}M_n(r),\qquad
                |M_n-M_\infty|\le C e^{-d L_n},\\
      \chi(r)&=\frac{2 M_\infty(r)}{c},\qquad
                       \frac{v(r)}c\le\chi(r)\le C_K .
 \end{aligned}
\tag{45.2 · Constante-contactos}
$$

En efecto sumamos las diferencias sobre potencias de dos consecutivas y comparamos cada tamaño con la potencia de dos anterior. La cola desde el índice $m$ cumple $\sum_{l\ge m}e^{-\alpha l^{1/5}}\le C_\alpha e^{-(\alpha/2)m^{1/5}}$ separando la mitad del exponente. Las cotas se siguen de [(Masas)](#eq-17-12) y de que $c$ está separado de cero. Por ahora $\chi$ queda definida por los contactos.

Para una función $F$ acotada e invariante por suma de constantes, de una lista finita cualquiera de alturas a distancia $\le C_A n$ de la fila $a$, con costos de Lipschitz individuales $L_z$, y $n^{4/5}\le b-a\le C_A n$, se tiene

<a id="eq-52-03"></a>

$$
 \begin{aligned}
  \left|\int I_{ab}F\,d\lambda-M_\infty(r)\mathbb E F\right|
   &\le C_A e^{-d_A L_n}
                  \left(\|F\|_\infty+\sqrt n\sum_z L_z\right).
 \end{aligned}
\tag{45.3 · Lista-perfil}
$$

La constante es independiente de la longitud de la lista. En efecto, con $D=b-a$ todas las filas trasladadas caben en $[-D^2,D^2]$ para $n$ grande. Hacemos [(Test-exterior)](#eq-51-01) a escala $D$ para todas esas filas a la vez. La unión para los conos y los aumentos entre cortes sigue siendo de tamaño polinómico y se puede usar el mismo horizonte aumentando la potencia de la cota de radio. Con una misma ancla previa, el cambio de cada altura en el éxito es $\le D^{9/20}$. Así, al usar [(Etiqueta-inicial)](#eq-50-08) y después [(Unidad)](#eq-17-09), el error en la factorización con $M_D$ es

<a id="eq-52-04"></a>

$$
       \le C\left(\|F\|_\infty e^{-d L_D}
                           +(D^{9/20}+1)\sum_z L_z\right).
\tag{45.4}
$$

En [(Unidad)](#eq-17-09) se integra hasta el pasado infinito para cada lista fija y la constante que queda no usa su tamaño. La aproximación de $M_D$ por $M_\infty$ cuesta $\le C e^{-d L_D}\|F\|_\infty$. Basta $L_D\ge d' L_n$ y $D^{9/20}/\sqrt n\le C_A' n^{-1/20}$, con ampliación de constantes para los tamaños menores.

<a id="sec-52-39"></a>

#### 45.2. Integración por partes en las alturas puntuales

Tomemos $m$ posiciones $x_i\in\mathbb Z$, $|x_i|\le A n$, admitiendo repeticiones, y pongamos

<a id="eq-52-05"></a>

$$
 W_i=\frac{h_{x_i}-h_0+rx_i}{\sqrt n},\qquad
 \Sigma_{ik}=\frac{\chi(r)}{2n}(|x_i|+|x_k|-|x_i-x_k|).
\tag{45.5}
$$

Para un test $\phi$ denotamos por $C_j(\phi)$ la suma de las normas uniformes de sus derivadas de orden $j$ sobre todas las listas ordenadas de coordenadas. Para $\phi$ de clase $C^2$ con derivadas primeras y segundas acotadas se cumple

<a id="eq-52-06"></a>

$$
 \left|\mathbb E[W_i\phi(W)]-\sum_k\Sigma_{ik}\mathbb E\partial_k\phi(W)\right|
 \le C_A e^{-d_A L_n}
       \left(\|\phi(W)\|_2+C_1(\phi)+C_2(\phi)\right).
\tag{45.6 · Identidad-normal}
$$

Las constantes no dependen de $m$.

Si $x_i=0$ la fila de la identidad es nula. En otro caso sea $I=(\min(0,x_i),\max(0,x_i)]\cap\mathbb Z$ y $s_i=\operatorname{sgn}(x_i)$. Tenemos $W_i=-s_i Y(I)/\sqrt n$ en la notación de [(Transporte)](#eq-29-02). Aplicamos esa desigualdad a $\phi(W)$, con suma de costos $\le 2 C_1(\phi)/\sqrt n$ y $0<\epsilon<1/2-\Theta$. En la primera esperanza podemos reemplazar $W_i$ por $-s_i X(I)/(c\sqrt n)$ a costo

<a id="eq-52-07"></a>

$$
         C_A n^{\Theta+\epsilon-1/2}(\|\phi(W)\|_2+C_1(\phi)).
\tag{45.7}
$$

Para cada $a\in I$ aplicamos [(Flujo)](#eq-17-06) a $\Phi(h)=\phi(W)$, incluyendo la fila $a$ entre los argumentos si faltaba. La derivada en la altura $h_b$ es

<a id="eq-52-08"></a>

$$
       n^{-1/2}\sum_k(\mathbf1_{\{x_k=b\}}-\mathbf1_{\{0=b\}})\partial_k\phi(W).
\tag{45.8}
$$

Sea $L_b$ el costo resultante al tomar módulos y normas uniformes en cada sumando. En la integral de la izquierda de [(Flujo)](#eq-17-06), sustituir el test por el de las alturas originales cuesta $\le L_a\mathbb E f_a^2/2$. Tras sumar y dividir por $c\sqrt n$ se paga $\le C C_1(\phi)/n$. La suma de costos de segundo orden de $\Phi$ es $\le4 C_2(\phi)/n$. Los restos de [(Flujo)](#eq-17-06) cuestan por tanto en total $\le C_A C_2(\phi)/\sqrt n$ después de la misma división.

Escribamos $J_{ab}(F)=\operatorname{sgn}(a-b)\int I_{ab}^\circ F\,d\lambda$ con $J_{aa}=0$. El término principal resulta

<a id="eq-52-09"></a>

$$
 -\frac{s_i}{cn}
      \sum_k\sum_{a\in I}
        \left[J_{a,x_k}(\partial_k\phi(W))-J_{a,0}(\partial_k\phi(W))\right].
\tag{45.9}
$$

En cada término $J_{ab}$ sustituimos la integral por $M_\infty\mathbb E\partial_k\phi(W)$, conservando el signo. Para $|a-b|<n^{4/5}$ cuesta a lo sumo $C\|\partial_k\phi\|_\infty$ por [(Masas)](#eq-17-12), en a lo sumo $2n^{4/5}+1$ filas por $b$. En las restantes usamos [(Lista-perfil)](#eq-52-03) con la pareja ordenada y el costo $\le2 n^{-1/2}\sum_h\|\partial_{kh}\phi\|_\infty$ de la derivada. El error total queda acotado por el lado derecho de [(Identidad-normal)](#eq-52-06), pues toda potencia inversa fija se absorbe en $C_A e^{-d_A L_n}$.

Finalmente $\operatorname{sgn}(z)=|z|-|z-1|+\mathbf1_{\{z=0\}}$ para $z$ entero, luego

<a id="eq-52-10"></a>

$$
 \begin{aligned}
 -s_i\sum_{a\in I}[\operatorname{sgn}(a-x_k)-\operatorname{sgn}(a)]
     &=|x_i|+|x_k|-|x_i-x_k|\\
     &\quad-s_i(\mathbf1_{\{x_k\in I\}}-\mathbf1_{\{0\in I\}}).
 \end{aligned}
\tag{45.10}
$$

La corrección aporta a lo sumo $C C_1(\phi)/n$. Por $2M_\infty/c=\chi$ queda [(Identidad-normal)](#eq-52-06).

<a id="sec-52-84"></a>

#### 45.3. Comparación con el vector gaussiano

Sea $Z$ independiente de $W$, gaussiano centrado de covarianza $\Sigma$. Es la lista en $x_i/n$ de un browniano bilateral estándar $\mathcal B$ multiplicado por $\sqrt{\chi(r)}$. Para $G\in C_b^3(\mathbb R^m)$ se cumple

<a id="eq-52-11"></a>

$$
 \left|\mathbb E G(W)-\mathbb E G(Z)\right|
        \le C_A e^{-d_A L_n}\sum_{j=1}^3 C_j(G).
\tag{45.11 · Lista-normal}
$$

En efecto, sea $V_t=\sqrt t W+\sqrt{1-t}Z$. En $0<t<1$ derivamos la media de $G(V_t)$, con derivada integrable hasta los extremos por las primeras normas de los vectores y las derivadas acotadas a lista fija. La contribución de $Z$ es

<a id="eq-52-12"></a>

$$
 -\frac1{2\sqrt{1-t}}\sum_i\mathbb E[Z_i\partial_iG(V_t)]
          =-\frac12\sum_{i,k}\Sigma_{ik}\mathbb E\partial_{ik}G(V_t).
\tag{45.12}
$$

La integración por partes gaussiana vale aun para matrices singulares, escribiendo el vector como imagen lineal de normales independientes. A $Z$ fijo aplicamos [(Identidad-normal)](#eq-52-06) a $\phi_i(w)=\partial_iG(\sqrt t w+\sqrt{1-t}Z)$ en la contribución de $W$, con factor $1/(2\sqrt t)$. El término principal cancela exactamente el de $Z$. Sumando en $i$, los tres costos quedan multiplicados respectivamente por $1/(2\sqrt t)$, $1/2$ y $\sqrt t/2$. Integrar las cotas y tomar los extremos da la afirmación.

<!-- prueba/53_browniano.md -->

<a id="sec-53-2"></a>

#### 45.4. El perfil como función continua

En $[-A,A]$ usemos la distancia $d_{\rm BL}$ entre leyes dada por el supremo de diferencias de medias contra funciones de módulo y constante Lipschitz a lo sumo uno para la norma uniforme. Afirmamos

<a id="eq-53-01"></a>

$$
           d_{\rm BL}\left(\mathcal L(B_n^r),
                       \mathcal L(\sqrt{\chi(r)}\,\mathcal B)\right)
                           \le C_A e^{-d_A' L_n}.
\tag{45.13 · Perfil-normal}
$$

Tomemos $P=\lceil e^{\omega L_n}\rceil$ con $\omega>0$ pequeño. Usamos una malla de sitios $a_i/n$ que contenga el cero y cubra ambos extremos por fuera, en $[-A-1,A+1]$, de paso máximo $2/P$ con $m\le C_A P$ nodos. Es posible para $n$ grande porque $P=o(n)$. Para ambas leyes, la seminorma de Hölder de exponente $1/4$ está acotada en media en el compacto ampliado, por el cálculo diádico de [(Perfil)](#eq-16-07) y la misma cota de incrementos a orden ocho en el caso gaussiano. Así el costo esperado de interpolar en los dos casos es $O_A(P^{-1/4})$.

Componemos el test del perfil con la interpolación de los $m$ valores de la malla. La función obtenida está acotada por uno y tiene constante Lipschitz uno para la norma uniforme. La evaluaremos sobre $W$ y $Z$ de [(Lista-normal)](#eq-52-11), ambos anclados en cero.

Suavizamos por convolución con un producto de $m$ copias de una densidad suave, de soporte en $[-1,1]$, reescaladas a radio $\delta=P^{-1/2}$. El costo uniforme es $\le\delta$. En la función $G$ obtenida cada derivada de orden $1\le j\le3$ está acotada por $C_j'\delta^{1-j}$. En efecto se deja una derivada como cociente incremental de la función original y se aplican las otras $j-1$ a la densidad, cuya derivada correspondiente tiene norma integral $\le C_j'\delta^{1-j}$ por cambio de variables, incluso si se repiten coordenadas. Resulta $\sum_{j=1}^3 C_j(G)\le C_A P^4$. Con [(Lista-normal)](#eq-52-11) y ambas aproximaciones el costo total está acotado por

<a id="eq-53-02"></a>

$$
     C_A(P^{-1/4}+P^{-1/2}+P^4 e^{-d_A L_n}).
\tag{45.14}
$$

Tomando $4\omega<d_A/2$ queda [(Perfil-normal)](#eq-53-01).

<a id="sec-53-21"></a>

#### 45.5. Varianza y pendientes móviles

Para $S_n=h_0-h_n$ se cumple $B_n^r(1)=-(S_n-nr)/\sqrt n$. En el equilibrio ordinario ese valor está centrado. Para una sola posición $x_1=n$ aplicamos [(Identidad-normal)](#eq-52-06) al test $\phi(w)=w$. Por [(Difusivo)](#eq-16-01) la segunda norma del test está acotada uniformemente. Como $\Sigma_{11}=\chi(r)$ obtenemos

<a id="eq-53-03"></a>

$$
             \left|\frac{\operatorname{Var}_{\mu_r} S_n}n-\chi(r)\right|
                   \le C e^{-d L_n}.
\tag{45.15 · Varianza-asintótica}
$$

Con [(Constante-contactos)](#eq-52-02) se identifica la varianza, positiva y finita, sin presuponer su límite.

Para $r,s$ en el compacto interior acoplamos en orden los gradientes de equilibrio. Como tienen medias respectivas $r,s$, la primera norma de la diferencia de los dos $S_n$ es $n|r-s|$. Para los valores centrados y normalizados se obtiene $2\sqrt n|r-s|$ como cota de primera norma. La cuarta norma es acotada, luego la segunda norma se acota por $C(\sqrt n|r-s|)^{1/3}$ por interpolación. Cauchy–Schwarz da la misma cota para la diferencia de varianzas de esas variables. Tomando $n=\lceil |r-s|^{-1}\rceil$ en [(Varianza-asintótica)](#eq-53-03) para $|r-s|$ pequeño, obtenemos

<a id="eq-53-04"></a>

$$
               |\chi(r)-\chi(s)|
                  \le C\exp\left[-d\big(\log(2+1/|r-s|)\big)^{1/5}\right]
                         \qquad (r\ne s).
\tag{45.16 · Módulo-varianza}
$$

Para $|r-s|$ separado de cero basta aumentar la constante.

En particular para cada sucesión $r_n\to r$ interior, en la ley ordinaria a tiempo determinista,

<a id="eq-53-05"></a>

$$
      B_n^{r_n}\ \Longrightarrow\
                 \sqrt{\chi(r)}\,\mathcal B
                     \quad\text{en }C_{\rm loc}(\mathbb R).
\tag{45.17 · IB}
$$

En efecto hay ajuste por [(Perfil)](#eq-16-07) y en cada compacto el único límite posible está dado por [(Perfil-normal)](#eq-53-01) y la continuidad de $\chi$. Pasan también los momentos de los funcionales continuos de crecimiento polinómico en el supremo de un compacto, por [(Difusivo)](#eq-16-01) y uniformidad de sus momentos de orden fijo arbitrario. El punto de anclaje es determinista. El regreso desde el sesgo en la prueba fue el de [(Quitar-sesgo)](#eq-51-05) y [(Lista-perfil)](#eq-52-03).

<!-- prueba/54_curvatura.md -->

<a id="cap-54"></a>

### 46. Curvatura positiva en todas las direcciones interiores

Veremos que el control del perfil a una sola escala espacial identifica las segundas derivadas de la forma en toda dirección interior. Trabajamos en un compacto $K$ del intervalo de precios $I=(-\infty,r_*)$, con las ampliaciones necesarias dentro de $I$. Hasta terminar el argumento sólo usamos [(Radios)](#eq-22-01) para cambiar de escala en los incrementos de velocidad.

<a id="sec-54-5"></a>

#### 46.1. La media a tiempo y sitio fijos

Para $n$ entero grande y $r\in K$ pongamos

<a id="eq-54-01"></a>

$$
       B=\sqrt n,\qquad H=1/B,\qquad
       t=t_r(B)=n/w_H(r),\qquad c=v'(r),\qquad m=\lfloor ct\rfloor .
\tag{46.1}
$$

Aquí $H$ sin subíndices es un paso en el precio. Para $|z|\le1$ sean

<a id="eq-54-02"></a>

$$
 \begin{aligned}
      r_z&=r+H z,\qquad
      Q(z)=\frac{v(r_z)-v(r)-cHz}{H w_H(r)},\\
      A_i&=\frac{H_{0,t}(i,m)+r(m-i)-tv(r)}B .
 \end{aligned}
\tag{46.2}
$$

El premio sin acceso es $-\infty$. Usamos un perfil de equilibrio a precio $r_z$ en cero, anclado en la fila cero e independiente de los relojes de $(0,t]$. El máximo

<a id="eq-54-03"></a>

$$
    X(z)=\max_i\left\{A_i+B_n^{r_z}(i/n)-z i/n\right\}
\tag{46.3}
$$

es $(h^{r_z}_m(t)+r m-tv(r))/B$ por [(Caminos)](#eq-01-02). Como $\mathbb E h_m^{r_z}(t)=t v(r_z)-r_z m$, resulta la igualdad exacta

<a id="eq-54-04"></a>

$$
                   Q(z)=\mathbb E X(z)+z(m-ct)/n .
\tag{46.4 · Media-propia}
$$

Por monotonía de $v'$, $0\le Q(z)\le1$ y $|m-tv'(r_z)|\le n+1$. Además $B_t(r_z)\asymp B$ por comparación de centros en [(Reloj)](#eq-22-05). Restando el valor medio de la altura en $X(z)$, basta el control de tránsito hacia $m$ con precio $r_z$ y el de la diferencia de alturas centrada a tiempo inicial entre cero y $m-\lfloor v'(r_z)t\rfloor$. Por [(Tránsito-propio)](#eq-22-06) y [(Difusivo)](#eq-16-01) tenemos $\sup_{|z|\le1}\|X(z)\|_p\le C_p$ para todo $p$ fijo. El confinamiento después de [(Tránsito-propio)](#eq-22-06) da para $L$ grande

<a id="eq-54-05"></a>

$$
        \sup_{|z|\le1}\mathbb P\{\text{algún óptimo empieza en }|i|>nL\}
                        \le C_p L^{-p}.
\tag{46.5}
$$

Son cotas uniformes para cada $z$, sin exigir una realización conjunta de las entradas.

<a id="sec-54-38"></a>

#### 46.2. Aproximar mediante una entrada gaussiana

Sea $L_n=(\log(2+n))^{1/5}$ como antes. Usaremos

<a id="eq-54-06"></a>

$$
             L=\lceil e^{\alpha_0 L_n}\rceil
\tag{46.6}
$$

para una constante $\alpha_0>0$ pequeña. Para $Z$ en $[-L,L]$ ponemos

<a id="eq-54-07"></a>

$$
 \begin{aligned}
   F(Z)&=\max\big\{-L,\ \max_{|i|\le nL}\{A_i+Z(i/n)\}\big\},\\
   f(z)&=\mathbb E F(\sqrt{\chi(r)}\,\mathcal B(\cdot)-z\,\cdot),
 \end{aligned}
\tag{46.7}
$$

con el browniano independiente de la semilla. El máximo inferior a $-L$ se reemplaza por $-L$ aun si no hay ningún acceso desde la ventana. Para toda $\alpha_0$ suficientemente pequeña se tiene

<a id="eq-54-08"></a>

$$
          \sup_{|z|\le1}|Q(z)-f(z)|
                  \le C_{\alpha_0} e^{-d_* L_n},
\tag{46.8 · Suavizar}
$$

con $d_*>0$ independiente de la elección entre esas $\alpha_0$.

En efecto, el costo de pasar a $F$ con la entrada original inclinada es $\le |X(z)|+L$ en el fallo de confinamiento o de $X(z)\ge-L$, y cero fuera. Por los momentos y Cauchy–Schwarz cuesta en media $\le C_p L^{-p}$ para todo $p$ fijo. Las expectativas son finitas. La parte positiva del máximo libre de los $A_i$ tiene cola exponencial uniforme por [(Exceso-total)](#eq-25-01) hacia el extremo dado.

Dada la semilla, en los perfiles $U$ sobre $[-1,1]$ consideremos el test

<a id="eq-54-09"></a>

$$
        F(\sqrt L\,U(\cdot/L)-z\,\cdot)-F(-z\,\cdot).
\tag{46.9}
$$

Su constante de Lipschitz es a lo sumo $\sqrt L$ y su módulo es $\le\sqrt L\|U\|_\infty$. Por interpolación lineal se tiene exactamente $B_n^{r_z}(y)=\sqrt L\,B_{nL}^{r_z}(y/L)$ usando la misma entrada. Para el browniano se tiene la misma identidad en ley. Truncamos el test entre $\pm L^2$. El costo de quitar el truncamiento en ambas leyes es $\le C_p L^{-p}$ a cada orden por los momentos de los supremos. El cambio de ley para el test truncado cuesta $\le C L^2 e^{-d_1 L_{nL}}$ por [(Perfil-normal)](#eq-53-01) en el **compacto fijo** $[-1,1]$ al precio $r_z$, usando independencia de la entrada y el futuro. Finalmente sustituir $\sqrt{\chi(r_z)}$ por $\sqrt{\chi(r)}$ con el mismo browniano cuesta

<a id="eq-54-10"></a>

$$
               C\sqrt L\,|\chi(r_z)-\chi(r)|\le C'\sqrt L e^{-d_2 L_n}
\tag{46.10}
$$

por [(Constante-contactos)](#eq-52-02), [(Módulo-varianza)](#eq-53-04) y $|r_z-r|\le1/\sqrt n$. Sumando el redondeo de [(Media-propia)](#eq-54-04), el error completo queda acotado por

<a id="eq-54-11"></a>

$$
       C_p L^{-p}+C L^2 e^{-d_1 L_n}+C'\sqrt L e^{-d_2 L_n}+1/n .
\tag{46.11}
$$

Se fija $d_*<\min(d_1,d_2)/2$, se restringe $\alpha_0<d_*/4$ y se elige $p>d_*/\alpha_0$. Esto prueba [(Suavizar)](#eq-54-08).

<a id="sec-54-76"></a>

#### 46.3. Una mezcla positiva de gaussianas

Sea $Z=\sqrt{\chi(r)}\,\mathcal B$ y pongamos

<a id="eq-54-12"></a>

$$
           N_0=\frac{Z(L)-Z(-L)}{2L},\qquad
           V=\frac{2L}{\chi(r)},\qquad Z_0(y)=Z(y)-yN_0 .
\tag{46.12}
$$

Se tiene $\operatorname{Var} N_0=1/V$ y $\operatorname{Cov}(Z(y),N_0)=y/V$ para $-L\le y\le L$ por las ramas independientes. Así $Z_0$ y $N_0$ son independientes por gaussianidad y la semilla es independiente de ambos. La función

<a id="eq-54-13"></a>

$$
                 \phi(z)=\mathbb E F(Z_0(\cdot)-z\,\cdot)
\tag{46.13}
$$

es convexa y $L$-Lipschitz en toda la recta, pues es un promedio de máximos de funciones afines con pendientes en $[-L,L]$, incluyendo la constante de recorte. Por tanto $f$ es la convolución de $\phi$ con la densidad $G_V$ de $N_0$ y

<a id="eq-54-14"></a>

$$
 \begin{aligned}
          f''(z)&=\int G_V(z-u)\,\mu(du),&
          G_V(y)&=\sqrt{V/(2\pi)}\,e^{-V y^2/2},\\
          \mu&\ge0,& \mu(\mathbb R)&\le 2L .
 \end{aligned}
\tag{46.14 · Mezcla-positiva}
$$

En efecto la derivada derecha de $\phi$ es no decreciente y acotada en módulo por $L$. Su medida de Stieltjes es $\mu$. Para derivar una vez bajo la integral se usa el control Lipschitz y que las dos derivadas laterales coinciden salvo en un conjunto numerable. Escribiendo la derivada derecha como su límite en $-\infty$ más la masa acumulada de $\mu$, Fubini y derivación de la distribución normal dan la fórmula para $f''$.

Para $0<z_0\le L^{-2}$, $|z|\le z_0$ y $|u|\le L$,

<a id="eq-54-15"></a>

$$
     \left|\log\frac{G_V(z-u)}{G_V(-u)}\right|
                =|V(zu-z^2/2)|\le C L^2 z_0 ,
\tag{46.15}
$$

por $V\asymp L$. Para $|u|>L$ las dos contribuciones a las integrales con $\mu$ son a lo sumo $C L^{3/2}e^{-d L^3}$. Usando positividad para integrar la cota relativa se obtiene

<a id="eq-54-16"></a>

$$
       \sup_{|z|\le z_0}|f''(z)-f''(0)|
                     \le C L^2 z_0 f''(0)+C'e^{-d' L^3}.
\tag{46.16 · Error-relativo}
$$

No se ha supuesto un piso cuantitativo para $f''(0)$. Un control absoluto de tercera derivada por sí solo podría ser insuficiente si el segundo cociente que queremos estimar fuese pequeño.

<!-- prueba/55_cocientes.md -->

<a id="sec-55-2"></a>

#### 46.4. Comparar una familia de pasos con la misma convolución

Para $D_h^2 v(r)=[v(r+h)+v(r-h)-2v(r)]/h^2$ se tiene a $0<z\le1$

<a id="eq-55-01"></a>

$$
       D_z^2 Q(0)=\frac{H}{w_H(r)}D_{Hz}^2v(r)
           \asymp\frac{w_{Hz}(r)}{z w_H(r)}
                       \ge d z^{\beta-1}
\tag{46.17 · Piso-relativo}
$$

con $\beta$ de [(Radios)](#eq-22-01). En efecto el numerador de la diferencia de $v$ es $\int_0^{Hz}w_s(r)\,ds$. En la mitad superior $w_s(r)$ es comparable a $w_{Hz}(r)$ por [(Radios)](#eq-22-01) y en todo el intervalo está acotado por arriba por ese valor. La última desigualdad aplica de nuevo [(Radios)](#eq-22-01). Este paso no compara $w_H(r)$ con $H$.

Sea $h$ pequeño y escribamos $R_h^*=(\log(1/h))^{1/5}$. Elegimos

<a id="eq-55-02"></a>

$$
    0<b_*<\frac{d_*}{2(\beta+1)},\qquad
    n=\left\lfloor h^{-2} e^{-2 b_* R_h^*}\right\rfloor,\qquad
    z_0=h\sqrt n .
\tag{46.18}
$$

Así $z_0\asymp e^{-b_* R_h^*}$ y $R_h^*\le L_n\le 2 R_h^*$ para $h$ suficientemente pequeño. Fijamos $\alpha_0<\min(d_*/4,b_*/8)$ en [(Suavizar)](#eq-54-08). Entonces $L^2 z_0\le C e^{-b_* R_h^*/2}$, en particular $z_0\le L^{-2}$.

Para $z_0/2\le z\le z_0$ sea $A_z=D_z^2 Q(0)$ y $D_*=f''(0)$. Las segundas diferencias de $f$ son promedios con la densidad triangular $(z-|u|)^+/z^2$ de $f''(u)$, por dos integraciones. Por [(Suavizar)](#eq-54-08) y [(Error-relativo)](#eq-54-16),

<a id="eq-55-03"></a>

$$
    |A_z-D_*|
       \le 4 C_{\alpha_0} z^{-2} e^{-d_* L_n}
                 +C'e^{-d' L^3}+C L^2 z_0 D_* .
\tag{46.19}
$$

Al dividir los dos primeros términos por $A_z$ aplicamos [(Piso-relativo)](#eq-55-01). El primero da a lo sumo $C_{\alpha_0}'\exp\{[-d_*+(\beta+1)b_*]R_h^*\}$. El segundo es aún menor para $h$ suficientemente pequeño pues $L\ge e^{\alpha_0 R_h^*}$. Queda

<a id="eq-55-04"></a>

$$
       |A_z-D_*|\le\eta_h(A_z+D_*),
                \qquad \eta_h=C e^{-d R_h^*}\longrightarrow0 .
\tag{46.20}
$$

Como $A_z>0$, para $\eta_h<1/2$ esto fuerza $D_*>0$ y acota el cociente $A_z/D_*$ entre $(1-\eta_h)/(1+\eta_h)$ y su inverso. La misma función $f$ y el mismo $H/w_H(r)$ sirven en todo $[z_0/2,z_0]$. Al tomar logaritmos y comparar con $z_0$ obtenemos

<a id="eq-55-05"></a>

$$
       \sup_{\substack{r\in K\\ h/2\le s\le h}}
                 |\log D_s^2v(r)-\log D_h^2v(r)|
                          \le C e^{-d R_h^*}.
\tag{46.21 · Comparación-relativa}
$$

<a id="sec-55-41"></a>

#### 46.5. De los cocientes a la derivada

Fijemos $h_0>0$ dentro del rango de [(Comparación-relativa)](#eq-55-05). Como $D_{h_0}^2v$ es continua y estrictamente positiva en $K$ por [(Inversas)](#eq-06-25), su logaritmo es acotado. Sumando sobre los pasos $2^{-j}h_0$ tenemos convergencia uniforme de los logaritmos a una función continua y finita $\ell(r)$. En efecto, la cola a partir de cualquier $h\le h_0$ satisface

<a id="eq-55-06"></a>

$$
 \sum_{j\ge0}\exp\{-d(\log(1/h)+j\log2)^{1/5}\}
                        \le C e^{-(d/2)R_h^*}
\tag{46.22}
$$

al reservar la mitad del exponente para sumar la serie en $j$. Para un paso intermedio la comparación con el extremo superior de su intervalo diádico cuesta un término más. Así converge toda la familia al mismo límite. Las funciones obtenidas sobre compactos que se superponen coinciden por unicidad del límite. Exponenciando,

<a id="eq-55-07"></a>

$$
   \lambda=e^\ell,\qquad 0<\inf_K\lambda\le\sup_K\lambda<\infty,\qquad
   \sup_{r\in K}|D_h^2v(r)-\lambda(r)|\le C e^{-d' R_h^*}.
\tag{46.23 · Cocientes}
$$

Para $x<y$ en $I$ usemos $K=[x,y]$, $h=(y-x)/m$. El telescopio exacto

<a id="eq-55-08"></a>

$$
     h\sum_{i=1}^{m-1}D_h^2v(x+ih)
                =\frac{v(y)-v(y-h)}h-\frac{v(x+h)-v(x)}h
\tag{46.24}
$$

da al pasar al límite $\int_x^y\lambda(u)\,du=v'(y)-v'(x)$, por [(Cocientes)](#eq-55-07), continuidad de $\lambda$ y diferenciabilidad de $v$ en los extremos. Por el teorema fundamental del cálculo y derivación de la inversa en [(Inversas)](#eq-06-25),

<a id="eq-55-09"></a>

$$
       v\in C^2(I),\qquad v''(r)=\lambda(r)>0,\qquad
       G\in C^2(0,1),\qquad G''(v'(r))=-1/v''(r) .
\tag{46.25 · Curvatura}
$$

En particular, para todo compacto interior $K$, tomando los extremos de $\lambda$ sobre su envolvente convexa,

<a id="eq-55-10"></a>

$$
      0<d_K\le\frac{v'(s)-v'(r)}{s-r}\le C_K<\infty,
              \qquad r,s\in K,\quad r\ne s .
\tag{46.26 · CU}
$$

La diferenciabilidad de $v$ y $0<v'<1$ en $I$ ya estaban establecidas. Esto completa la condición de curvatura bilateral uniforme.

Además, integrando la derivada en el centro de $D_h^2v$ y aplicando [(CU)](#eq-55-10) en un compacto ampliado,

<a id="eq-55-11"></a>

$$
                |D_h^2v(r)-D_h^2v(s)|\le 2 C_K |r-s|/h .
\tag{46.27}
$$

Con $h=\sqrt{|r-s|}$ en [(Cocientes)](#eq-55-07), para $r,s$ próximos, y aumentando la constante para los demás pares, obtenemos

<a id="eq-55-12"></a>

$$
        |v''(r)-v''(s)|\le C\exp\{-d(\log(2+|r-s|^{-1}))^{1/5}\}.
\tag{46.28 · Módulo-curvatura}
$$

Es un módulo de Dini por el cambio de variable $u=\log(1/|r-s|)$. Vale también para $G''$ en la variable de dirección por [(CU)](#eq-55-10) y el piso de $v''$, y para $\chi$ por [(Módulo-varianza)](#eq-53-04). Sólo necesitaremos la continuidad y las cotas bilaterales en compactos.

<!-- prueba/61_conversion.md -->

<a id="parte-II"></a>

## II. Compacidad e identificación

<a id="cap-61"></a>

### 47. Conversión a las escalas de KPZ

<a id="sec-61-3"></a>

#### 47.1. El reloj y los controles para la identificación

Fijemos un compacto de precios en $I$ y ampliémoslo en dos etapas dentro de $I$, de modo que cada compacto quede en el interior del siguiente. Usaremos constantes uniformes en ellos y trabajaremos con precios deterministas, que pueden variar con el tamaño. Por [(CU)](#eq-55-10), $w_h(r)\asymp h$. La definición del reloj da

<a id="eq-61-01"></a>

$$
            B_T(r)\asymp (1+T)^{1/3},\qquad
            R_T(r)\asymp (1+T)^{2/3}.
\tag{47.1 · Unidades}
$$

En efecto para $T$ grande $B_T^2=T w_{1/B_T}(r)\asymp T/B_T$. El umbral es uniforme, y bajo él el reloj es acotado y separado de cero. De [(Curvatura)](#eq-55-09) y la continuidad local uniforme se sigue incluso $B_T(r)^3/T\to 2v''(r)$. Esta última equivalencia no es necesaria para el cambio de unidades.

Para un equilibrio ordinario $h^z$ de precio $z$, $c_z=v'(z)$, y $p\ge1$ se obtiene

<a id="eq-61-02"></a>

$$
 \begin{aligned}
 \|h^z_j(s)-h^z_i(s)+z(j-i)\|_p &\le C_p\sqrt{|j-i|},\\
 \|h^z_{i+m}(s+w)-h^z_i(s)+zm-wv(z)\|_p
                  &\le C_p(1+w)^{1/3},\quad m=\lfloor c_z w\rfloor .
 \end{aligned}
\tag{47.2 · Momentos-E}
$$

Las filas $i,j$, el tiempo $s$ y el lapso $w\ge0$ son deterministas. Se aplican [(Difusivo)](#eq-16-01) y [(Tránsito-propio)](#eq-22-06) por traslación en la misma evolución, tomando la entrada de la losa independiente de sus relojes. Con $Y_z(i,s)=h_i^z(s)+zi-sv(z)$ la triangular en la fila $i+m$ da

<a id="eq-61-03"></a>

$$
 \|Y_z(j,s+w)-Y_z(i,s)\|_p
       \le C_p\big\{(1+w)^{1/3}+\sqrt{1+|j-i-c_z w|}\big\}.
\tag{47.3 · Dos-puntos}
$$

Sea $\mathcal I$ el conjunto de todos los orígenes óptimos de equilibrio hacia una fila fija $j$ en duración $T\ge1$ a precio $r$ y $c=v'(r)$. Para $i_0=j-\lfloor cT\rfloor$,

<a id="eq-61-04"></a>

$$
         \left\|\sup_{i\in\mathcal I}|i-i_0|\right\|_p
                              \le C_p T^{2/3}.
\tag{47.4 · Origen-E}
$$

En efecto el confinamiento tras [(Tránsito-propio)](#eq-22-06) tiene costo $C_q l^{-q}$ para todo $q$ a radio $C l R_T$. Se integra con $q>p$ y se absorbe una unidad de redondeo. En esta desigualdad el control es uniforme en la fila de destino fijada.

Para $a<b$ físicos usemos la notación

<a id="eq-61-05"></a>

$$
 \mathcal H_r(i,a;j,b)=H_{a,b}(i,j)+r(j-i)-(b-a)v(r).
\tag{47.5}
$$

Se conserva $-\infty$ sin acceso. Escribimos $\mathcal H_r^{\rm fin}$ al usar $H^+$ en vez de $H$. Por [(Puentes)](#eq-23-08) y [(Unidades)](#eq-61-01), para todo $D\ge1$ fijo,

<a id="eq-61-06"></a>

$$
 \left\|\max_{\substack{|i|\le D T^{2/3}\\ |j-cT|\le D T^{2/3}}}
                    |\mathcal H_r^{\rm fin}(i,0;j,T)|\right\|_p
                             \le C_{D,p}T^{1/3}\qquad (T\ge1).
\tag{47.6 · Puente-E}
$$

Aquí el control es simultáneo sobre la ventana de parejas. Se permiten traslaciones comunes deterministas en espacio y tiempo.

<a id="sec-61-50"></a>

#### 47.2. Campo completo y cambio determinista de unidades

Para unidades positivas $a_T,b_T$ deterministas acotadas con sus inversas permitimos reemplazar el divisor de altura $B_T$ en [(Campo-propio)](#eq-26-01) por $a_T T^{1/3}$ y el multiplicador de posición $R_T$ por $b_T T^{2/3}$. Los cocientes de unidades satisfacen las condiciones de [(Interpolación-propia)](#eq-26-04) por [(Unidades)](#eq-61-01). Así se mantienen el ajuste del campo interpolado, la aproximación de los crudos, el acceso simultáneo salvo costo exponencial y los momentos del supremo con piso en cada compacto interior. En las nuevas coordenadas se toma la misma regla de interpolación multilineal con paso diádico en $[T^{-1/10},2T^{-1/10})$ y valor cero en vértices exteriores a $s<t$. No se necesita que las dos mallas se correspondan. Para el error con $H^+$ en cualquier orden fijo de la norma del supremo sobre el compacto se conserva la tasa $T^{-\theta/80}$ con el exponente original de [(Reloj)](#eq-22-05). Con $H=-\infty$ sin acceso la aproximación es en probabilidad, pues a tiempo finito un fallo de acceso de probabilidad positiva ya da una distancia infinita.

Más explícitamente, si $A_T^0$ es el campo con piso en $s<t$ y cero fuera, para $q=(x,s,y,t)$ se toma

<a id="eq-61-07"></a>

$$
 \begin{gathered}
 \lambda_T=2^{-\lfloor (\log_2 T)/10\rfloor},\qquad
       m=\lfloor q/\lambda_T\rfloor,\qquad \xi=q/\lambda_T-m,\\
 \widetilde A_T(q)=\sum_{e\in\{0,1\}^4}
   A_T^0(\lambda_T(m+e))\prod_{i:e_i=1}\xi_i
                            \prod_{i:e_i=0}(1-\xi_i).
 \end{gathered}
\tag{47.7 · Interpolación}
$$

Los pisos de un vector se aplican coordenada a coordenada. Las definiciones vecinas coinciden en las caras.

Todo límite en ley así obtenido tiene continuidad, estacionariedad por traslaciones de espacio y tiempo, independencia de los campos en intervalos de interiores disjuntos y [(Composición-propia)](#eq-26-05) simultánea. Para ver que la composición es la misma basta observar que la posición de corte, en el nuevo sistema, sigue parametrizando todas las filas al recorrer la recta real. El descuento lineal de la prueba de [(Composición-propia)](#eq-26-05) permanece separado de cero. Ninguna de estas afirmaciones requiere una invariancia del campo límite por cambio de escala.

<a id="sec-61-69"></a>

#### 47.3. Versión bajo (CU)

Si se parte de [(CU)](#eq-55-10), hay una forma breve de obtener el segundo orden requerido en la identificación. Los argumentos previos se mantienen con $w_h(r)\asymp h$ dado desde el comienzo. En particular [(Radios)](#eq-22-01) y la comparación de intervalos adyacentes se siguen de las secantes, sin necesidad del argumento que prueba [(Duplicación)](#eq-21-01). Se mantienen los controles del perfil. Las cotas de secantes, por sí solas, no justifican un desarrollo de Taylor de segundo orden en todo precio.

En esta versión se puede usar $t=n^{3/2}$ y $Q(z)=[v(r+H z)-v(r)-c H z]/H^2$ en [(Media-propia)](#eq-54-04). La identidad se mantiene con el mismo redondeo. En efecto $B=\sqrt n$, $H=1/B$, $B_t(r_z)\asymp B$, y la separación entre los dos centros característicos es $\le C n+1$. Por [(Momentos-E)](#eq-61-02), [(Origen-E)](#eq-61-04) y [(Puente-E)](#eq-61-06), la prueba de [(Suavizar)](#eq-54-08) funciona con la misma elección de $L$. Ahora basta usar $\sup|f'''|\le C L^2$ por [(Mezcla-positiva)](#eq-54-14), su masa $\le2L$ y $\sup|G'_V|\le C V$. Para el mismo $n,z_0$ de [(Comparación-relativa)](#eq-55-05), $z\in[z_0/2,z_0]$, obtenemos

<a id="eq-61-08"></a>

$$
 |D_{Hz}^2v(r)-f''(0)|
         \le 4 C_{\alpha_0} z^{-2}e^{-d_* L_n}+C L^2 z_0
         \le C e^{-d R_h^*}.
\tag{47.8}
$$

Se usa $\beta>1$ arbitrario para elegir $b_*$ y sólo se necesita $2b_*<d_*$. Así se comparan directamente las diferencias segundas en pasos de razón a lo sumo dos sin usar el error relativo. Se suman las cotas aditivas y se telescopan las secantes como en [(Cocientes)](#eq-55-07). El límite es positivo por el piso dado de [(CU)](#eq-55-10). Concluimos [(Curvatura)](#eq-55-09) también en esta ruta. Para la versión sin hipótesis de curvatura se usó la comparación relativa y se dedujo [(CU)](#eq-55-10) después. Ninguna de estas rutas usa el coeficiente de la presión.

<!-- prueba/70_interfaces.md -->

<a id="cap-70"></a>

### 48. Identificación por la transición de equilibrio

<a id="sec-70-3"></a>

#### 48.1. Hipótesis de la comparación

Consideremos dos campos aleatorios reales y continuos $P(x,s;y,t)$ para $s<t$, de leyes $A$ y $R$. Cada ley es estacionaria bajo traslaciones de tiempo y de espacio, tiene independencia conjunta de las restricciones a intervalos temporales de interiores disjuntos y satisface simultáneamente la composición

<a id="eq-70-01"></a>

$$
 P(x,s;y,t)=\max_z\{P(x,s;z,u)+P(z,u;y,t)\},\qquad s<u<t.
\tag{48.1}
$$

Escribimos $P_t(x;y)=P(x,0;y,t)$. La acción de un núcleo $B$ y su traspuesta son

<a id="eq-70-02"></a>

$$
 Bh(y)=\sup_x\{h(x)+B(x;y)\},\qquad B^\top h(y)=\sup_x\{h(x)+B(y;x)\}.
\tag{48.2}
$$

En tiempo cero las dos acciones son la identidad. Sea $\beta$ un browniano bilateral anclado en cero, de varianza 2 por unidad, independiente del campo. Sobre los perfiles continuos usaremos la medida $\mu$, imagen de $dz\,d\mathbb P$ por $z+\beta$ con $dz$ Lebesgue. El nivel absoluto forma parte de esta medida.

Pedimos a ambos campos las siguientes propiedades, en las unidades de una losa de duración $t$. Ponemos $B(x;y)=t^{-1/3}P_t(t^{2/3}x;t^{2/3}y)$, $X_h(y)=Bh(y)-h(y)$, $X=X_\beta$.

* **Parábola.** Para $t>0$, todo $a,b\in\mathbb R$ y cada $p\ge1$,

<a id="eq-70-03"></a>

$$
 \left\|\sup_{[a,a+1]\times[b,b+1]}|B(x;y)+(x-y)^2|\right\|_p\le C_p .
\tag{48.3 · Par}
$$

* **Equilibrio.** Para $0<t\le1$, los incrementos de $B\beta$ tienen la ley conjunta de los de $\beta$. Para $|u|\le1$,

<a id="eq-70-04"></a>

$$
 \mathbb E X_{\beta+2u\,\mathrm{id}}(0)=u^2 .
\tag{48.4 · Est}
$$

* **Tubos.** Para $0<t\le1$, cualquier lista finita determinista $\mathcal Y$ y $D\ge1$, se acopla con $B$, independientemente de $\beta$, una familia $(\xi_y)_{y\in\mathcal Y}$. Sus restricciones a grupos de centros a distancias mutuas mayores que $2D$ son conjuntamente independientes. Hay variables $\widehat X(y)\in[-D,D]$ calculables con $\xi_y$ y los incrementos de $\beta$ en $[y-D,y+D]$ tales que, para cada $j>0$,

<a id="eq-70-05"></a>

$$
 \mathbb P\{\widehat X(y)\ne X(y)\}\le C_jD^{-j}\qquad(y\in\mathcal Y).
\tag{48.5 · Tubos}
$$

Las constantes son uniformes, incluso en el tamaño de la lista. Se pide un solo acoplamiento por lista, sin compatibilidad entre listas distintas.

**Teorema de comparación.** Bajo estas condiciones, para $T>0$ y $f$ real en una lista finita no vacía de puntos y $-\infty$ fuera de ella, $A_T f$ y $R_T f$ tienen la misma ley en $C_{\rm loc}(\mathbb R)$. Probaremos también, para cada una de las dos leyes $P$ y todo test boreliano no negativo en dos perfiles,

<a id="eq-70-06"></a>

$$
 \int\mu(dh)\,\mathbb E\Psi(h,P_T h)
 =\int\mu(dk)\,\mathbb E\Psi(-P_T(-k),k).
\tag{48.6 · Adj}
$$

En cada miembro el perfil y el núcleo son independientes. Esta inversión con el nivel absoluto será una consecuencia de comparar intervalos cortos en sentidos opuestos. Para pasar de la transición de un tiempo al campo se usará al final una caracterización del paisaje.

<a id="sec-70-42"></a>

#### 48.2. Recortes y momentos

En esta prueba $Z$ denota un control no negativo con normas de todo orden uniformes, que puede aumentar de una línea a otra. Tomemos en la escala de $B$ el supremo de los errores de [(Par)](#eq-70-03) en cajas de vértice entero $(i,j)$, dividido en cada caja por $(1+|i|+|j|)^{1/4}$. Su momento de orden $p>8$ se acota sumando los momentos. Para cada duración individual $0<t\le T$ obtenemos, simultáneamente en $x,y$,

<a id="eq-70-07"></a>

$$
 \left|P_t(x;y)+\frac{(x-y)^2}t\right|
 \le Zt^{1/3}\left(1+\frac{|x|+|y|}{t^{2/3}}\right)^{1/4}
 \le C_T Z(1+|x|+|y|)^{1/4}.
\tag{48.7 · Global}
$$

La uniformidad de momentos queda fuera del supremo temporal. Por reflexión y suma en intervalos diádicos, $|\beta(x)|\le Z(1+|x|)^{3/4}$. En particular, las acciones sobre entradas continuas de crecimiento a lo sumo lineal son finitas y continuas, pues para destinos en un compacto se puede maximizar sobre un compacto común.

Si $h=\beta+d_0$ con $d_0$ determinista de constante de Lipschitz a lo sumo 2, por estacionariedad podemos centrar la corriente en 0. El argumento del supremo, una vez restado $h(0)$, es a lo sumo $-x^2+2|x|+Z(1+|x|)^{3/4}$ y vale al menos $-Z$ en 0. Los radios de todos los ganadores y el valor absoluto de la corriente están dominados por un polinomio en $1+Z$. Restringir la entrada a $[y-D,y+D]$ y truncar la corriente a $[-D,D]$ conserva pues $X_h(y)$ salvo probabilidad $C_jD^{-j}$ para cada $j$, uniformemente en la deriva. Llamamos a esta operación **recorte**. Conserve o no la corriente, todavía usa el núcleo entero. Para la salida a escala original, por [(Est)](#eq-70-04) y el momento en cero,

<a id="eq-70-08"></a>

$$
 |P_t\beta(y)|\le Z(1+|y|)^{3/4},\qquad 0<t\le1 ,
\tag{48.8 · Salida}
$$

con el mismo sentido de uniformidad temporal.

<a id="sec-70-60"></a>

#### 48.3. La corriente al cambiar la pendiente

Sea $\Delta_{a,b}h=h(b)-h(a)$. Para $L\ge1$ escribimos

<a id="eq-70-09"></a>

$$
 \begin{aligned}
 T_L(p,q)&=\exp\{p\Delta_{-L,0}\beta+q\Delta_{0,L}\beta-L(p^2+q^2)\},\\
 H_L(p,q;z)&=\mathbb E[T_L(p,q)e^{zX(0)}].
 \end{aligned}
\tag{48.9}
$$

Las exponenciales que involucran corrientes se interpretan coeficiente a coeficiente. Usaremos a cada grado fijo errores $O_j(L^{-j})$ para todo $j$, llamados rápidos en $L$. Si $L\le L'\le2L$, sustituir $X(0)$ por su recorte a radio $L$ en ambas series cuesta un error rápido. En efecto los coeficientes tienen segunda norma polinómica en $L$ por los momentos gaussianos, las cotas anteriores y Hölder, y la excepción tiene probabilidad rápidamente decreciente. Tras el cambio, el factor exterior de la inclinación normalizada tiene media uno y es independiente. Las series recortadas coinciden. Sumando en escalas dobles, con un último paso comparable, se obtiene un límite $H$, con error rápido, y $H(p,q;0)=1$.

Para identificar la respuesta diagonal estudiemos ahora la función **real** $m_L(u)=\mathbb E[T_L(u,u)X(0)]$ en $[-1,1]$. A $L$ fijo podemos derivar por momentos gaussianos y Hölder. La densidad $T_L(u,u)$ agrega deriva $2u$ en $[-L,L]$ y cero fuera. Su derivada de cualquier orden, dividida por la densidad, es un polinomio en $L$ y en $\Delta_{-L,L}\beta-4Lu$, centrado este último bajo la ley inclinada. Para longitudes $L,L'$ comparables como arriba, las funciones con recorte común coinciden para todo $u$. En la diferencia entre una función y su versión recortada las derivadas de orden fijo tienen error rápido, por Cauchy–Schwarz bajo la ley correspondiente y el recorte uniforme para **las dos derivas truncadas**. Así hay convergencia con todas las derivadas. El límite en valores coincide con la media para deriva en toda la recta, pues ésta permite el mismo recorte con la misma ley local. Usando [(Est)](#eq-70-04) e identificando los coeficientes por derivación en cero obtenemos $\partial_z H(u,u;0)=u^2$ formalmente. Este argumento evita estimar la segunda norma de la densidad a $u$ fijo bajo la ley original.

Pongamos $F(p,q)=H(p,q;p-q)$. En $k$ intervalos consecutivos $[x_{i-1},x_i]$ de largo $L$ tomemos pendientes formales $p_1,\dots,p_k$, con $p_0=p_{k+1}=0$. Si $T$ es la inclinación de entrada normalizada en esos intervalos, la misma inclinación en la salida tiene media uno por [(Est)](#eq-70-04). Entonces

<a id="eq-70-10"></a>

$$
 1=\mathbb E\left[T\prod_{i=0}^k e^{(p_i-p_{i+1})X(x_i)}\right].
\tag{48.10}
$$

Con $D=L/8\ge1$ usamos [(Tubos)](#eq-70-05) en la lista entera. Reemplazar las corrientes cuesta un error rápido a cada grado fijo, con $k$ fijo. Particionamos $T$ en los entornos de radio $D$ y el complemento. Los factores de este último se integran a uno y los datos de distintos entornos son independientes. Restituyendo en cada factor la corriente verdadera aparece $H_D(p_i,p_{i+1};p_i-p_{i+1})$ por estacionariedad, con error rápido. En el límite, $\prod_{i=0}^k F(p_i,p_{i+1})=1$. Los casos $k=1,2$ dan $F(p,q)=J(p)/J(q)$, $J(p)=F(p,0)$. Derivando en $p$ y evaluando en $p=q=u$, la contribución de $\partial_pH(u,u;0)$ es cero. Resulta $J'/J=u^2$, $J(0)=1$, de donde

<a id="eq-70-11"></a>

$$
 H(p,q;p-q)=\exp\{(p^3-q^3)/3\}.
\tag{48.11 · Salto}
$$

La identidad usa únicamente el equilibrio y la localización de las corrientes en el límite.

<a id="sec-70-84"></a>

#### 48.4. Dos huecos y una observación boreliana

Fijemos $a\le b$ y una lista finita determinista $\mathcal Y\subset[a,b]$ que contiene $a,b$. Se permite $a=b$. Para $h'=B\beta$, $L\ge8$, definamos

<a id="eq-70-12"></a>

$$
 \begin{aligned}
 W&=(h'(y)-h'(a):y\in\mathcal Y),\\
 U&=h'(a)-\beta(a-L),\qquad V=\beta(b+L)-h'(b).
 \end{aligned}
\tag{48.12}
$$

Sea $W_0$ el vector análogo a $W$ para $\beta$. Para todo test boreliano $|\phi|\le1$, hasta cualquier grado total $m$,

<a id="eq-70-13"></a>

$$
 \begin{aligned}
 \mathbb E[e^{uU+wV}\phi(W)]
 &= e^{L(u^2+w^2)+(u^3-w^3)/3}\,\mathbb E\phi(W_0)\\
 &\quad+O_{m,j}((1+|\mathcal Y|)L^{-j}),\qquad j>0 .
 \end{aligned}
\tag{48.13 · Huecos}
$$

El error se entiende en cada coeficiente, uniformemente en el largo $b-a$. Por [(Est)](#eq-70-04), $\mathbb E\phi(W_0)$ se obtiene promediando $\phi(W)$ con una inclinación normalizada de los incrementos de **salida** en los dos huecos $[a-L,a]$, $[b,b+L]$, de parámetros $u,w$. Si $T$ es su versión de entrada, el integrando se reescribe como

<a id="eq-70-14"></a>

$$
 T e^{-uX(a-L)+wX(b+L)} e^{uX(a)-wX(b)}\phi(W).
\tag{48.14}
$$

Aplicamos [(Tubos)](#eq-70-05) a radio $L/8$ a la lista aumentada por los dos extremos exteriores, incluido el reemplazo dentro de $W$. El error por Cauchy–Schwarz es a lo sumo un polinomio en $L$ por la raíz de $C_h(2+|\mathcal Y|)L^{-h}$, para $h$ arbitrario. El largo del segmento sólo entra en el test acotado, que coincide exactamente en el evento bueno.

Ahora los dos factores exteriores se separan del central. Este último usa incrementos internos a $[a-L/8,b+L/8]$ y auxiliares centrales. Cada extremo exterior usa el entorno de radio $L/8$ correspondiente. Los factores normalizados de inclinación lejos de estos grupos se integran a uno. En la esperanza del grupo central podemos volver a completar la inclinación de entrada de los dos huecos, por independencia y normalización. Restituyendo las corrientes en cada esperanza, los extremos dan en conjunto $F(0,u)F(w,0)=e^{(-u^3+w^3)/3}$, el centro da $e^{-L(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)]$, con los errores rápidos indicados. Despejar a cada grado cuesta sólo potencias de $L$. Esto prueba [(Huecos)](#eq-70-13).

<a id="sec-70-110"></a>

#### 48.5. De momentos a variación total

Sea $Q\ge64$, $L=\sqrt Q$, $D=L/8$. En un acoplamiento de [(Tubos)](#eq-70-05) para cualquier lista que incluya $\mathcal Y$ pongamos $\widehat h=\beta+\widehat X$. Para cada una de las dos leyes llamemos $D_{a,b}$ a la terna

<a id="eq-70-15"></a>

$$
 \left(\widehat h(a)-\beta(a-Q),\
 (\widehat h(y)-\widehat h(a))_{y\in\mathcal Y},\
 \beta(b+Q)-\widehat h(b)\right).
\tag{48.15 · Trozo}
$$

Hay una probabilidad $\rho$ sobre la recta, común a las dos leyes para cada $t,Q$, tal que para $\check\rho$ su imagen por cambio de signo,

<a id="eq-70-16"></a>

$$
 \big\|\operatorname{Ley}(D_{a,b})-
            \rho\otimes\operatorname{Ley}(W_0)\otimes\check\rho\big\|_{\rm TV}
             \le C_j(1+|\mathcal Y|)Q^{-j}\qquad(j>0).
\tag{48.16 · TV}
$$

Aquí usamos el supremo sobre tests de módulo a lo sumo uno. La estimación incluye cualquier proyección de la terna.

En efecto, fijemos una de las leyes y, en un experimento independiente a esa duración, tomemos $Z_1$ con la ley de $B\beta(0)-\beta(-L)$ y $Z_2$ una copia independiente. Por [(Huecos)](#eq-70-13) en la lista unitaria con $w=0$, los coeficientes de $\mathbb E e^{uZ_1}$ son los de $e^{Lu^2+u^3/3}$ con error rápido. Por tanto $(Z_1,-Z_2)$ junto a $W_0$ independiente dan los momentos del lado derecho de [(Huecos)](#eq-70-13) con ese mismo tipo de error, también al multiplicar coeficientes que crecen a lo sumo polinómicamente.

Para cada una de las dos leyes, sustituyamos en $U,W,V$ sólo la lista central por sus versiones con sombrero del acoplamiento dado. El cálculo de excepciones de [(Huecos)](#eq-70-13) conserva la estimación contra cualquier test del centro. No se necesitan extremos exteriores nuevos compatibles con el acoplamiento. Los incrementos en las extensiones de $L$ a $Q$ son independientes de las tres variables localizadas y entre sí. Sumarlos a los escalares convoluciona con la densidad gaussiana $g$ de covarianza $2(Q-L)I_2$. En el producto auxiliar hacemos la misma convolución. Se obtiene la ley producto en [(TV)](#eq-70-16) con $\rho=\operatorname{Ley}(Z_1)*N(0,2(Q-L))$.

Para $v=(\widehat U,\widehat V)$ o $(Z_1,-Z_2)$ expandimos $g(z-v)$ en $v$ a grado $m-1$. La norma $L^1(dz)$ del resto es a lo sumo $C_m Q^{-m/2}|v|^m$ por el resto integral y la escala de las derivadas. Los momentos de cada corriente localizada están acotados por los verdaderos más $D^m C_hD^{-h}$, tomando $h>m$. Así $\mathbb E|v|^m\le C_m L^{m/2}$ en ambos casos. En un término de grado $d<m$, integrar el test boreliano de la terna contra la derivada correspondiente de $g$ produce una función del vector central acotada por $C_m Q^{-d/2}$. Aplicando [(Huecos)](#eq-70-13) a los momentos que la multiplican, la diferencia total queda acotada por

<a id="eq-70-17"></a>

$$
 C_mQ^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}.
\tag{48.17}
$$

Bastan $m\ge4j$ y $k\ge2j$. La convolución de escala mayor que la del vector desarrollado permite usar sólo un número finito de momentos en cada estimación.

<!-- prueba/71_barreras.md -->

<a id="sec-71-1"></a>

#### 48.6. Una losa con dos barreras

Para $0<d\le1$ trabajamos en las coordenadas de $P_d$ y ponemos

<a id="eq-71-01"></a>

$$
 \ell=d^{2/3},\quad q=\ell^{0.99},\quad \alpha=q^{0.49},
 \quad L=Q=q/\ell=\ell^{-0.01},\quad M=L^2,\quad
 x_0=-q\lceil L/q\rceil .
\tag{48.18}
$$

Tomamos $d$ suficientemente pequeño, en particular $Q\ge64$. Aquí $L$ es el radio espacial de trabajo. Para $Y=P_d\beta$, en la medida producto $dz\,d\mathbb P$ consideramos dos maneras de presentar los perfiles de entrada y salida al observador,

<a id="eq-71-02"></a>

$$
             (h,h')=(z+\beta,z+Y)
                 \quad\text{o}\quad(h,h')=(-z-Y,-z-\beta).
\tag{48.19}
$$

Las llamamos orientaciones directa e inversa, indicadas por $+$ y $-$. En ambos casos cortamos por $|h(x_0)|\le M$ y dividimos por $2M$. El cambio de variable a $w=h(x_0)$ a incrementos y núcleo fijos da $w$ uniforme en $[-M,M]$ independiente de ellos. Los perfiles bajo la ley normalizada son

<a id="eq-71-03"></a>

$$
 \begin{aligned}
 +\quad &(w+\beta-\beta(x_0),\ w+Y-\beta(x_0)),\\
 -\quad &(w-Y+Y(x_0),\ w-\beta+Y(x_0)).
 \end{aligned}
\tag{48.20 · Orientación}
$$

En particular ambos tienen incrementos brownianos por [(Est)](#eq-70-04), y $h'-h=Y-\beta$ en los dos casos. El corte siempre se hace en el primer perfil presentado.

Sean $f,-g$ semicontinuas superiores con valores en $[-\infty,\infty)$, cada una finita al menos en un punto y $-\infty$ fuera de $[-L/2,L/2]$. Pueden variar con $d$. Para $a,b,u,v$ independientes uniformes en cuatro intervalos acotados fijos de longitud positiva, independientes de los demás datos, sea

<a id="eq-71-04"></a>

$$
 \begin{aligned}
 F(x)&=f(x-a)+u,\qquad G(x)=g(x-b)+v,\\
 K_M^\pm(P_d;F,G)&=2M\,\mathbb P_\pm\{h\ge F,\ h'\le G\},
 \end{aligned}
\tag{48.21}
$$

usando las probabilidades normalizadas de [(Orientación)](#eq-71-03) a barreras fijas. Denotamos el promedio de las cuatro traslaciones por $\mathbb E_*$. Probaremos

<a id="eq-71-05"></a>

$$
 \mathbb E_*|K_M^+(A_d;F,G)-K_M^-(R_d;F,G)|
 \le C\ell^{9/5}=Cd^{6/5}.
\tag{48.22 · Barreras}
$$

La constante y el umbral sólo dependen de los intervalos y las cotas uniformes de la comparación. La altura, regularidad adicional y tamaño efectivo de los soportes no intervienen. Por condicionamiento se admiten formas aleatorias, dadas por hipógrafos cerrados medibles, conjuntamente independientes de la entrada, la losa y las cuatro traslaciones. Pueden depender una de otra.

<a id="sec-71-40"></a>

#### 48.7. Localización de contactos opuestos

En cada orientación podemos usar para esta cuenta un browniano $\beta$ con la ley de los incrementos de $h$ anclados en cero. Para $x$ determinista pongamos $J_x=[x,x+2q]$, $f_a=f(\cdot-a)$. Consideremos la condición $E_x(f,a)$

<a id="eq-71-06"></a>

$$
 \sup_{J_x}f_a>-\infty,\qquad
 \beta(y)-\beta(x)\ge f_a(y)-\sup_{J_x} f_a-4\alpha
 \quad\text{para todo }y.
\tag{48.23}
$$

Para todo $p>1$ fijo vale

<a id="eq-71-07"></a>

$$
 \mathbb E_a\mathbb P(E_x(f,a))\le C_p\alpha^2(1+L/\alpha^2)^{1/p}.
\tag{48.24 · Lugar}
$$

Al integrar en $a$, la estacionariedad de incrementos permite trabajar sobre un mismo browniano en las coordenadas de $f$, con origen de la desigualdad en $z=x-a$. Para cada $z$, salvo una probabilidad menor que cualquier potencia de $\ell$, la oscilación desde $z$ en $J_z$ es a lo sumo $\alpha$, por $\alpha/\sqrt q=q^{-0.01}$. En un maximizador de $f$ en $J_z$ el valor de $f-\beta$ dista a lo sumo $5\alpha$ de su máximo global si ocurre la condición trasladada. Esto se obtiene restando la desigualdad a $f(y)$ para todos los $y$ y evaluando por separado en aquel maximizador.

Cubramos $[-L/2,L/2]$ por celdas cerradas consecutivas de longitud $\alpha^2$, completas también en los extremos. Para cada celda $I$ levantamos $f-\beta$ en ella en $6\alpha$, con transición lineal a cero en las dos celdas vecinas y cero fuera de las tres, cuya unión denotamos $I^+$. A la modificación del browniano se le resta su valor en el ancla. Esto sólo añade una constante al perfil. Si $I$ contenía un punto a distancia vertical a lo sumo $5\alpha$ del máximo, todo maximizador modificado queda en $I^+$. La energía de la modificación $\psi$ es $\int(\psi')^2=72$. Para un cambio de deriva a trozos en varianza 2, la densidad es

<a id="eq-71-08"></a>

$$
 \exp\left\{\tfrac12\int\psi'\,d\beta-\tfrac14\int(\psi')^2\right\}.
\tag{48.25}
$$

Se comprueba por cociente de densidades de incrementos en los intervalos de deriva constante, cuyos puentes no cambian. Su norma $p$ es $\exp(18(p-1))$. Por Hölder la probabilidad de la condición sobre $I$ es a lo sumo $C_p\mathbb P(Z_0\in I^+)^{1-1/p}$, siendo $Z_0$ el primer máximo global de $f-\beta$ antes de modificarlo. Existe por semicontinuidad y se elige mediblemente comparando máximos en compactos. El solapamiento de los $I^+$ es acotado. Sumando por Hölder se esperan a lo sumo $C_p(1+L/\alpha^2)^{1/p}$ celdas de este tipo. Para cada una, el conjunto de $z$ con $J_z$ tocándola tiene longitud a lo sumo $\alpha^2+2q\le3\alpha^2$. Integrar en $z$, incluido el error gaussiano para cada $z$, prueba [(Lugar)](#eq-71-07).

La condición opuesta para $g_b=g(\cdot-b)$ exige ínfimo finito en $J_x$ y que los incrementos desde $x$ sean a lo sumo $g_b(y)-\inf_{J_x}g_b+4\alpha$ en todos los puntos. Para $a,b$ fijos la primera condición es creciente y la opuesta decreciente en los incrementos **orientados desde $x$ hacia afuera** en las dos ramas. En una lista finita éstos se forman con sumas de incrementos independientes. Para funciones de monotonicidad opuesta la esperanza del producto es a lo sumo el producto de esperanzas, por comparación con copia independiente en una variable e inducción condicionando de a una. Para cubrir todos los puntos se eligen maximizadores deterministas de $f_a$ y $-g_b$ en los intervalos cerrados de mallas que refinan, cuando el máximo es finito. La continuidad de $\beta$ extiende las condiciones en esa unión numerable a todo punto activo. Esta precaución cubre picos aislados aun fuera de las mallas. Por independencia de $a,b$ y [(Lugar)](#eq-71-07), la probabilidad media de las dos condiciones simultáneas se acota por

<a id="eq-71-09"></a>

$$
 C_p\alpha^4(1+L/\alpha^2)^{2/p}.
\tag{48.26 · Opuestos}
$$

<a id="sec-71-67"></a>

#### 48.8. Recorrido con cambios de perfil

Dividimos $[x_0,-x_0]$ en $N=2\lceil L/q\rceil$ celdas $[x_j,x_{j+1}]$ de longitud $q$ y cada una en $\lceil q/\ell^{10}\rceil$ subintervalos iguales. Se incluyen los extremos. Hay $N=O(\ell^{-1})$ celdas y $H=O(\ell^{-10.01})$ puntos de malla en total. Los soportes trasladados dejan más de dos celdas vacías a cada extremo para $\ell$ pequeño.

Se comienza en el perfil $h$, conociendo $h(x_0)=w$. Al llegar a $x_j$ se conoce el valor del perfil actual, $h$ o $h'$. Un procedimiento común a las dos leyes, basado sólo en lo observado y las barreras, puede detenerse, leer la malla de la celda actual en el mismo perfil, o saltar esa celda y conocer únicamente el valor del otro perfil en $x_{j+1}$, pasando a éste. Las leyes de los historiales con $A$ directo y $R$ inverso distan en variación total menos que cualquier potencia de $\ell$, uniformemente en el procedimiento.

Usamos como intermediario un sistema con el mismo nivel inicial $w$. Cada lectura sin cambio entrega los incrementos de un browniano de varianza 2 dentro de la celda. Cada paso de $h$ a $h'$ entrega, en unidades $\sqrt\ell$, un incremento de ley $\rho$ de [(TV)](#eq-70-16) y cada paso de $h'$ a $h$ uno de ley $\check\rho$. En cada operación los datos nuevos son independientes del pasado dada la instrucción. Se reconstruyen los valores absolutos por suma desde el último valor conocido.

En la lista completa de la malla dividida por $\ell$ aplicamos [(Tubos)](#eq-70-05) con $D=\sqrt Q/8$. Sustituimos $Y$ por $\beta$ más $\sqrt\ell$ veces la corriente localizada, también en $x_0$ en ambas columnas de la segunda fila de [(Orientación)](#eq-71-03). Se mantiene fijo $w$. El costo en probabilidad es $\le C_j H D^{-j}$ por la escala browniana.

Agrupamos las operaciones por visitas al perfil que usa $Y$, incluso si éste ocupa la primera columna. Cuando se decide en $a_0-q$ pasar al perfil con $Y$, agrupamos el cambio, todas las lecturas en ese perfil hasta el último extremo $b_0$ y el retorno en $b_0+q$. En caso de detenerse en $b_0$ se omite el retorno. Es posible $a_0=b_0$. Para extremos prefijados los datos de una visita completa, relativos al valor anterior, se reconstruyen en la orientación directa de [(Trozo)](#eq-70-15) con $a=a_0/\ell$, $b=b_0/\ell$, lista de la malla entre los extremos y alturas en unidades $\sqrt\ell$. En la inversa son los tres negativos. Como entonces se pasa primero de $h'$ a $h$ y luego de $h$ a $h'$, las leyes del intermediario son precisamente las de [(TV)](#eq-70-16) con los signos correspondientes, por simetría del vector browniano central. Al empezar en $x_0$ en la orientación inversa se omite el primer cambio, usando la marginal de la terna sin su primer escalar. Al detenerse en el perfil con $Y$ se descarta el último escalar. Los pasos sin cambio en el perfil con incrementos de $\beta$ suministran incrementos brownianos en ambas orientaciones.

Para una visita con extremos prefijados, los siguientes tres grupos son independientes.

* El prefijo usa $w$, incrementos hasta $a_0-q$ y auxiliares de centros a lo sumo $a_0-2q$. Si se empieza en $x_0$ en la orientación inversa sólo usa $w$.
* La visita usa incrementos internos a $[a_0-q,b_0+q]$ y auxiliares de centros en $[a_0,b_0]$.
* Tras el retorno, los incrementos nuevos comienzan en $b_0+q$ y los auxiliares usados tienen centros a partir de $b_0+2q$.

En efecto, los intervalos de incrementos tienen interiores disjuntos y los grupos de centros distan más de $2\ell D$. [(Tubos)](#eq-70-05) vale para grupos separados de la lista aunque queden puntos sin consultar. Para cada itinerario prefijado resulta la ley producto de los tramos restringida por los indicadores de sus decisiones. Para un prefijo numérico fijado y cada final posible de la visita, se restringe la ley de la terna a las decisiones que conducen a ese final, incluida la de detenerse o retornar, determinada sin observar el valor al retorno. Esta restricción y la reconstrucción de niveles cuestan a lo sumo la distancia de [(TV)](#eq-70-16) al comparar con el intermediario. No se divide por la probabilidad de elegir ese final. La suma sobre finales es un núcleo de masa uno para cada prefijo, pues todas las visitas localizadas se calculan con una misma lista y en el intermediario se pueden sortear los incrementos por adelantado. La construcción sucesiva por estos núcleos da así la ley de los historiales al sumar sobre itinerarios.

Hay a lo sumo $2(N+1)$ finales por inicio y $N+2$ pasos agrupando las visitas y completando con pasos inertes. Como los núcleos de probabilidad contraen la variación total, el costo, incluidos los reemplazos iniciales, es a lo sumo

<a id="eq-71-10"></a>

$$
 C_j\big\{H D^{-j}+(N+2)^2(1+H)Q^{-j}\big\}.
\tag{48.27 · Lectura}
$$

El orden $j$ se elige después de la potencia deseada. En particular $j=4000$ basta para un costo $O(\ell^4)$. Queda controlada la adaptabilidad sin multiplicar el error por el número de itinerarios.

<a id="sec-71-94"></a>

#### 48.9. Construcción de la prueba y costo por celda

Volvamos a los perfiles verdaderos. Salvo probabilidad menor que cualquier potencia de $\ell$, en cada par de celdas consecutivas la oscilación conjunta, incluyendo diferencias entre ambos perfiles, es a lo sumo $\alpha$. En cada subintervalo de malla cada perfil por separado oscila a lo sumo $\ell^3$. En efecto, podemos exigir oscilaciones individuales de $\alpha/4$ por la ley browniana de cada perfil en incrementos. En los extremos de celda la diferencia tiene normas de orden $m$ acotadas por $C_m\sqrt\ell$ para todo $m$, y $\alpha/\sqrt\ell=\ell^{-0.0149}$. Para los subintervalos basta $\ell^3/\ell^5=\ell^{-2}$. Se suma sobre las listas deterministas. Estas estimaciones usan la ley normalizada, sin condicionar en decisiones.

En cada subintervalo cerrado comparemos en su extremo izquierdo $h$ con el supremo de $F$ y $h'$ con el ínfimo de $G$. El cambio de la prueba continua a la intersección de estas pruebas modifica en a lo sumo $\ell^3$ cada uno de los **dos umbrales globales** para $u,v$ en el evento bueno. Promediando las dos traslaciones verticales se paga $C\ell^3$ más la excepción.

Desde el valor conocido $z_j$ llamamos segura a la prueba de entrada en una celda si $z_j>\sup F+2\alpha$ allí, y a la de salida si $z_j<\inf G-2\alpha$. Las celdas inactivas para la prueba son seguras. Consideramos vacía la siguiente a la última.

1. Si la prueba del otro perfil en la celda siguiente es segura, se lee el perfil actual en la presente y se verifica en ella su prueba de malla. Si falla, se rechaza. Si pasa, se conserva el perfil.
2. En caso contrario se exige seguridad del perfil actual en la celda presente y en la siguiente. Si falta, se rechaza. Si se cumple, se salta la celda presente y se cambia de perfil en el extremo derecho.
3. Se acepta si se llega al final sin rechazo.

A la llegada a cada celda la prueba del otro perfil ya está certificada por seguridad, al comienzo por vacío. La primera opción certifica la del otro perfil para la celda siguiente, la segunda certifica la del perfil abandonado para ambas. Las buenas oscilaciones hacen válidas todas las certificaciones. Por inducción no hay aceptación falsa frente a la malla.

Supongamos ahora verdaderas las restricciones continuas y las de malla, con buenas oscilaciones. El único rechazo posible ocurre en la segunda opción. Para $x=x_j$, $J=J_x$ implica

<a id="eq-71-11"></a>

$$
 \inf_J G-2\alpha\le z_j\le\sup_J F+2\alpha,\qquad |z_j-h(x)|\le\alpha ,
\tag{48.28}
$$

pues faltó una seguridad de cada tipo. Los dos extremos de barrera son finitos. Puesto que $h\ge F$ y $h\le G+\alpha$ en los respectivos soportes, se cumplen las dos condiciones de [(Opuestos)](#eq-71-09) en $x$. Además, escribiendo $S=\sup_J f_a$, $I=\inf_J g_b$,

<a id="eq-71-12"></a>

$$
 \begin{aligned}
 h(x)-S-3\alpha&\le u\le h(x)-S+\alpha,\\
 h(x)-I-\alpha&\le v\le h(x)-I+3\alpha.
 \end{aligned}
\tag{48.29}
$$

Para la cota superior de $u$ y la inferior de $v$ se usa la oscilación conjunta en un punto extremo de cada barrera. Los intervalos sólo dependen de $h,a,b$ y de las formas. Para cada $x_j$ determinista podemos quitar todas las decisiones anteriores y la salida de las condiciones necesarias. El costo medio resulta a lo sumo $C_p\alpha^6(1+L/\alpha^2)^{2/p}$ por celda, por [(Opuestos)](#eq-71-09) y las longitudes verticales.

Comparamos ahora las aceptaciones por [(Lectura)](#eq-71-10), sumamos los errores frente al evento pedido para las dos orientaciones y restituimos la masa $2M$. Para $p=100$ el costo total es a lo sumo

<a id="eq-71-13"></a>

$$
 C M\big[\ell^3+N\alpha^6(1+L/\alpha^2)^{2/p}\big]+O(\ell^3).
\tag{48.30 · Costo}
$$

Como $\alpha=\ell^{0.4851}$, el segundo exponente es $2.9106-1-0.02-0.019604=1.870996>9/5$. Queda probado [(Barreras)](#eq-71-05).

<!-- prueba/72_transicion.md -->

<a id="sec-72-1"></a>

#### 48.10. Sustitución de las losas

Fijemos $T>0$. Sean $f,-g$ finitas cada una en una lista finita no vacía y $-\infty$ fuera de ella. Para la medida vertical completa escribimos

<a id="eq-72-01"></a>

$$
 \begin{aligned}
 K_t(P;f,g)&=\int\mu(dh)\,\mathbf1_{\{h\ge f\}}\mathbb P(P_t h\le g)\\
 &=\mathbb E\left[\inf_y\{g(y)-P_t\beta(y)\}
             -\sup_x\{f(x)-\beta(x)\}\right]_+ .
 \end{aligned}
\tag{48.31 · Intervalo-nivel}
$$

Integrar en el nivel vertical da la longitud indicada. La parte positiva se toma antes de promediar. Los umbrales tienen momentos finitos por [(Global)](#eq-70-07) y el crecimiento browniano. Escribimos $K_t^+(P;F,G)=K_t(P;F,G)$ y $K_t^-(P;F,G)$ para las dos orientaciones sin recorte vertical. También se admiten las formas más generales que usaremos a continuación. La inversión de los tests y el orden de la acción dan

<a id="eq-72-02"></a>

$$
 \begin{aligned}
 K_t^-(P;F,G)&=K_t(P;-G,-F)\\
   &=\mathbb E\mu\{k\ge P_t^\top F,\ k\le G\}.
 \end{aligned}
\tag{48.32 · Inversión}
$$

En efecto, con $k=-z-\beta$ en la orientación inversa, se imponen $-P_t(-k)\ge F$ y $k\le G$. La primera equivale a $k(x)\ge F(y)+P_t(x;y)$ para todo $x,y$. En la orientación directa $P_t h\le G$ equivale a $h\le -P_t^\top(-G)$. Estas equivalencias no usan [(Adj)](#eq-70-06).

Tomando independientes las dos leyes, definimos

<a id="eq-72-03"></a>

$$
 J(s)=\mathbb E\mu\{h\ge R_s^\top f,\ h\le-A_{T-s}^\top(-g)\},
 \qquad 0\le s\le T.
\tag{48.33}
$$

Entonces $J(0)=K_T(A;f,g)$ y $J(T)=K_T(R;-g,-f)$. Para $0\le s\le T-d$ ponemos $F=R_s^\top f$, $G=-A_{T-s-d}^\top(-g)$. En la composición traspuesta actúa primero el tramo final. Separando la losa de duración $d$ adyacente al inicio en $A_{T-s}$ y en $R_{s+d}$, las dos equivalencias dan

<a id="eq-72-04"></a>

$$
 J(s)-J(s+d)=\mathbb E\{K_d^+(A;F,G)-K_d^-(R;F,G)\}.
\tag{48.34 · Paso}
$$

Las dos formas son independientes de la entrada y de los núcleos del paso. La finitud se comprueba en el recorte siguiente.

Apliquemos los desplazamientos independientes de [(Barreras)](#eq-71-05) a las dos listas iniciales y denotemos por $J_*$ el resultado. Para cada elección de parámetros, la pareja de formas tiene la misma ley que las traslaciones correspondientes de $F,G$, por estacionariedad espacial, equivariancia por constantes e independencia de los dos campos exteriores. Al calcular las esperanzas de [(Paso)](#eq-72-04) podemos por tanto partir de las mismas formas sin trasladar y sortear después los desplazamientos. Basta la igualdad en ley para cada parámetro.

Recortamos cada forma **antes** de trasladarla a su parte sobre $[-L/2,L/2]$, con valor inactivo fuera. Restringimos también a $|h(x_0)|\le M$. Veamos que ambos cambios cuestan menos que cualquier potencia de $\ell$, uniformemente en el tiempo de inicio del paso. Por [(Global)](#eq-70-07) las barreras trasladadas satisfacen

<a id="eq-72-05"></a>

$$
 F_*(x),\ -G_*(x)\le Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2 .
\tag{48.35}
$$

Además $F_*$ y $-G_*$ tienen cada una valor al menos $-Z$ en un punto de su lista inicial trasladada, conservado por el recorte, usando el competidor diagonal. A duración cero se usan las propias espigas. Las constantes pueden depender de $T$, de cotas para posiciones y alturas y de los intervalos fijos. En las parejas $(z+\beta,z+A_d\beta)$ y $(-z-R_d\beta,-z-\beta)$, estos dos puntos y [(Salida)](#eq-70-08) obligan a $|z|\le Z$ si se cumplen las restricciones, incluso las recortadas espacialmente. El control no depende de $z$. El mismo argumento sin losa central prueba finitud de $J(s)$.

Si la suma de los controles $Z$ es a lo sumo $L^{1/2}$, en $|x|\ge L/2-C$ la parábola domina $C L^{1/2}(1+|x|)^{3/4}$ para $L$ grande. En todo el intervalo vertical posible se cumplen las restricciones omitidas y $|h(x_0)|\le C L^{5/4}<M$. Fuera de este evento la pérdida media de cada término es a lo sumo

<a id="eq-72-06"></a>

$$
 2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]
 \le 2\mathbb E[Z^m]\,\ell^{(m-1)/200}\qquad(m>1).
\tag{48.36}
$$

Esto se aplica incluso al primer y último paso. Por Jensen en las formas exteriores, el recorte y [(Barreras)](#eq-71-05) condicionalmente en las formas recortadas, llegamos a

<a id="eq-72-07"></a>

$$
 \sup_{0\le s\le T-d}\mathbb E_*|J_*(s)-J_*(s+d)|\le C_{T,f,g,*}d^{6/5}.
\tag{48.37 · Losa}
$$

El supremo es exterior. Para $d=T/n$ sumamos sobre los $n$ pasos,

<a id="eq-72-08"></a>

$$
 \mathbb E_* |K_T(A;f_*,g_*)-K_T(R;-g_*,-f_*)|
 \le C_{T,f,g,*}T d^{1/5}\longrightarrow0.
\tag{48.38}
$$

El miembro izquierdo es independiente de $n$. Por [(Intervalo-nivel)](#eq-72-01), los extremos son continuos en los cuatro parámetros, pues se evalúan perfiles continuos en listas finitas y hay dominación integrable de los supremos en compactos. Escogiendo intervalos que contengan cero en su interior se obtiene $K_T(A;f,g)=K_T(R;-g,-f)$. Sólo en esta etapa se eliminan los promedios.

<a id="sec-72-59"></a>

#### 48.11. Identidad de pares e inversión

Denotemos por $\nu_{P,T}$ la medida de $(h,P_T h)$ para $h$ de medida $\mu$ independiente del campo, y pongamos $\iota(h,k)=(-k,-h)$. La igualdad obtenida dice que $\nu_{A,T}$ y la imagen de $\nu_{R,T}$ por $\iota$ coinciden en los rectángulos $\{h\ge f,\ k\le g\}$. Son finitas en $D_n=\{h(0)\ge-n,\ k(0)\le n\}$ por [(Intervalo-nivel)](#eq-72-01), pues $D_n$ es invariante por $\iota$. Las intersecciones con $D_n$ de esos rectángulos con puntos y niveles racionales incluyen $D_n$, son estables por intersecciones y generan la traza boreliana sobre ese conjunto de pares continuos. Por unicidad de medidas finitas y unión creciente en $n$,

<a id="eq-72-09"></a>

$$
                       \nu_{A,T}=\iota_\#\nu_{R,T}.
\tag{48.39 · Pares}
$$

Comparando dos copias independientes de una misma ley se deduce la invariancia de su medida de pares por $\iota$. El cambio $k=-h$ en la medida imagen da exactamente [(Adj)](#eq-70-06). Por tanto también $\nu_{A,T}=\nu_{R,T}$.

<a id="sec-72-68"></a>

#### 48.12. Entradas singulares

Consideremos el espacio

<a id="eq-72-10"></a>

$$
 \mathcal C_*=\{h\in C(\mathbb R):h(x)/(1+|x|)\to0\text{ en ambos infinitos}\},
 \quad \|h\|_*=\sup_x\frac{|h(x)|}{1+|x|}.
\tag{48.40}
$$

Dividir por el peso identifica este espacio con $C_0(\mathbb R)$, separable, y sus borelianos están generados por evaluaciones racionales. La medida $\mu$ está concentrada allí y tiene soporte pleno. En efecto, dados $h_*$ y $\eta>0$, elijamos $D$ grande con $|h_*(x)|\le(\eta/8)(1+|x|)$ para $|x|\ge D$. Hay masa positiva de aproximación uniforme en $[-D,D]$ con error menor que $\eta/8$. Basta aproximar por una poligonal, situar el nivel inicial y los incrementos de una malla suficientemente fina en intervalos abiertos y exigir puentes pequeños. Estos últimos tienen probabilidad positiva por escala y continuidad del puente unitario. Los incrementos exteriores desde los extremos son independientes del interior y se mantienen acotados en módulo por $(\eta/4)(1+|x|)$ con probabilidad tendiente a uno con $D$, por el máximo browniano diádico. Estas cotas bastan para la bola de radio $\eta$.

En cada realización con [(Global)](#eq-70-07), para entradas en una bola de $\mathcal C_*$ y destinos en un compacto la cola cuadrática y el competidor en el origen restringen la maximización a un compacto común. Por ello la acción es continua hacia $C_{\rm loc}$, y la ley de salida es débilmente continua en la entrada. Para un test de salida continuo acotado, integramos en una bola alrededor de la entrada y dividimos por su masa, positiva y finita por la evaluación en cero y el soporte pleno. Las medias coinciden por la igualdad de pares. Al bajar el radio a cero obtenemos por continuidad la igualdad de las leyes de salida desde cada entrada de $\mathcal C_*$. Para la lista $x_i$ de alturas $f_i$ tomemos

<a id="eq-72-11"></a>

$$
 h_m(x)=\max\{-m,\ \max_i(f_i-m|x-x_i|)\}.
\tag{48.41}
$$

Son entradas acotadas continuas decrecientes a $f$. Por comparación con $h_1$ y con un punto activo, los ganadores para cada destino quedan en un compacto fijo. Una subsucesión convergente de éstos, comparada primero con cada $h_j$ fijo y luego con su límite, muestra que la salida decrece a $P_T f$. El límite es continuo, así que la convergencia es uniforme sobre compactos. Se concluye

<a id="eq-72-12"></a>

$$
                 A_T f\ \stackrel{\rm ley}= R_T f
                 \quad\text{en } C_{\rm loc}(\mathbb R).
\tag{48.42 · Transición}
$$

El enunciado se refiere a la ley del perfil de salida entero para cada entrada. Para tratar a la vez varias entradas con los mismos relojes usaremos un nuevo intercambio de intervalos.

<!-- prueba/72_unicidad.md -->

<a id="sec-72x2-1"></a>

#### 48.13. De las transiciones a la ley del campo

Damos una prueba de este paso para los campos de la comparación. Nos basamos en el intercambio de intervalos y la entrada estacionaria de [Dauvergne y Zhang, versión 3, §§2–4](https://arxiv.org/pdf/2412.13032v3#page=15). Usaremos un test con dos derivadas. En un intervalo donde dos datos podrían requerir elecciones incompatibles, sus contribuciones de primer orden se cancelan por la igualdad de transiciones individuales. Bastará estimar la cercanía de **un** máximo al lugar donde se separan dos perfiles estacionarios. Al concentrar simultáneamente las entradas en espigas, compararemos las listas completas de tiempos de paso.

Sea $R$ el paisaje dirigido. Además de las hipótesis geométricas del teorema de comparación en ambos campos, usamos ahora sólo [(Transición)](#eq-72-12) para todo tiempo positivo. Probaremos

<a id="eq-72x2-01"></a>

$$
                                A\ \stackrel{\rm ley}=R .
\tag{48.43 · Unicidad-campo}
$$

La referencia se verifica por separado. La prueba de este paso no necesita la caracterización general de los operadores del punto fijo.

Basta identificar la ley de cada hoja $A_{s,t}$, es decir, del núcleo completo a esos tiempos, en la topología uniforme en compactos espaciales. En efecto, en cualquier lista finita de consultas se ordenan los tiempos distintos y se toman las hojas entre tiempos consecutivos. Son conjuntamente independientes y las demás consultas se obtienen por composición. Los supremos en un número finito de posiciones intermedias se pueden tomar sobre racionales por continuidad. Se concluye usando un conjunto numerable denso de consultas y la continuidad de ambos campos. Por traslación y cambio a las unidades de la duración a estudiar, basta considerar la hoja de cero a uno. Ese cambio conserva composición, independencia en intervalos disjuntos, [(Par)](#eq-70-03) y la igualdad de las leyes de transición a cada duración, ya que en [(Transición)](#eq-72-12) se pueden cambiar simultáneamente las posiciones y alturas de las espigas en ambas leyes. La referencia reescalada tiene la ley del paisaje dirigido.

<a id="sec-72x2-15"></a>

##### 48.13.1. Dos consecuencias de las transiciones individuales

Primero, a cada duración positiva la igualdad se extiende a un dato continuo de crecimiento a lo sumo lineal y a un dato continuo en un intervalo compacto, inactivo fuera de él. Basta aproximar el supremo por listas finitas crecientes de abscisas densas en el dominio activo, incluyendo los extremos finitos. Se obtiene igualdad para toda lista de evaluaciones de salida y por continuidad para el perfil completo. En efecto, en el primer caso [(Global)](#eq-70-07) restringe la optimización a un compacto común para destinos acotados. La extensión vale a dato fijado y por tanto al condicionar en cualquier dato exterior independiente.

Segundo, para un destino $y$ y $w>0$ el proceso hacia atrás

<a id="eq-72x2-02"></a>

$$
                  x\longmapsto A(x,1-w;y,1)
\tag{48.44}
$$

tiene la ley del mismo proceso de $R$. Una prueba de que sus valores en $x_j$ son a lo sumo $b_j$ es la prueba de que el valor de salida en $y$ desde espigas de alturas $-b_j$ es a lo sumo cero. Se usa de nuevo la continuidad. Por [DOV, definiciones 8.1, 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7#page=54), el proceso de referencia tiene la ley de

<a id="eq-72x2-03"></a>

$$
              w^{1/3}\mathfrak A((y-x)/w^{2/3}),
\tag{48.45}
$$

con $\mathfrak A$ la curva superior **parabólica** de Airy. Usamos la simetría que cambia los signos espaciales al invertir los tiempos. El proceso $\mathfrak A(u)+u^2$ es estacionario.

Para tratar los contactos con $G(x)=A(x,1-w;y,1)$ basta una comparación para **barreras superiores** de sus incrementos. La misma estimación vale para la columna de $R$. Dado $z$, fijemos $D=w^{2/3}$ y levantemos la ley de $G$ a la del ensamble de líneas parabólicas de Airy por la representación anterior. Sólo se usa la ley de esta columna y se puede hacer la construcción independientemente de todas las variables auxiliares independientes de ella. Sean

<a id="eq-72x2-04"></a>

$$
     m_\pm=\frac{G(z\pm D)-G(z)}D.
\tag{48.46}
$$

Fijamos el exterior a la primera línea en $(z-D,z+D)$, incluidas las líneas inferiores, y el valor $G(z)$. Si $B_-,B_+$ son dos brownianos independientes anclados en cero de varianza dos por unidad, para cualesquiera barreras continuas $b_\pm$ fijas se cumple

<a id="eq-72x2-05"></a>

$$
 \begin{aligned}
 &\mathbb P\{G(z\pm t)-G(z)\le b_\pm(t),\quad 0\le t\le D/2
                              \mid \text{datos fijados}\}\\
 &\qquad\le 2\,\mathbb P_B\{B_\pm(t)+m_\pm t\le b_\pm(t),
                                    \quad 0\le t\le D/2\}.
 \end{aligned}
\tag{48.47 · Columna}
$$

Se piden ambos signos a la vez. También se admiten intervalos de prueba más cortos.

Por [Corwin y Hammond, versión 2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12), antes de fijar el centro la primera curva en ese intervalo tiene ley de puente browniano entre los dos extremos condicionado a permanecer estrictamente sobre la segunda. En esa referencia se multiplica la curva parabólica por $2^{-1/2}$ para usar varianza uno. En nuestras unidades la varianza es dos y se conserva al cambiar las escalas por $w^{1/3},w^{2/3}$ e invertir el eje. Al fijar el centro quedan dos puentes independientes sometidos cada uno a la correspondiente condición inferior.

Para ver que se puede quitar esa condición en un mayorante, en cada malla finita los valores del puente se generan de izquierda a derecha por interpolación entre el último valor y el extremo final, más normales independientes con coeficientes positivos. Son funciones crecientes de esas normales. Dos pruebas crecientes de variables independientes tienen covarianza no negativa por inducción, empezando con la fórmula de covarianza con dos copias de una variable. Una creciente y otra decreciente tienen covarianza no positiva. Pasando a un conjunto numerable denso y escribiendo la separación estricta de la segunda línea como unión de márgenes uniformes positivos se obtiene la desigualdad también para las pruebas continuas en tiempo. La prueba superior de [(Columna)](#eq-72x2-05) es decreciente y la condición inferior es creciente. Queda por comparar los puentes libres. En su primera mitad leída desde $z$, el puente con deriva de la cuerda tiene densidad a lo sumo $\sqrt 2$ respecto del browniano con esa deriva. Es el cociente de la densidad de alcanzar el extremo en la mitad restante por la inicial en el tiempo total, evaluada esta última en la media. El producto da [(Columna)](#eq-72x2-05).

Separadamente, para $K(x)=G(x)+(x-y)^2/w$,

<a id="eq-72x2-06"></a>

$$
 \mathbb P\left\{\sup_{|x-z|\le h}|K(x)-K(z)|>b\sqrt h\right\}
       \le C e^{-c b^2},\qquad h>0,\quad b\ge1.
\tag{48.48 · Módulo-columna}
$$

En efecto, [DOV v7, (104)](https://arxiv.org/pdf/1812.00309v7#page=57) en la escala de la duración da la misma cota entre dos puntos con $h$ su distancia, con constantes absolutas. El cambio de escala en altura cancela la raíz del espacial. En ambas mitades del intervalo se suman los fallos en las aristas de paso $2^{-n}h$ a tolerancia $C_0(b+\sqrt n)2^{-n/2}\sqrt h$. Hay $O(2^n)$ aristas por nivel. Basta tomar $C_0$ grande y sumar los incrementos a lo largo de las mallas, ajustando después las constantes.

<a id="sec-72x2-59"></a>

##### 48.13.2. Datos simultáneos estacionarios

Sean $k\ge1$, $y_1,\ldots,y_k$ deterministas y $0<a_1<\cdots<a_k<1$. Sean $B_i$ brownianos bilaterales independientes de varianza dos, con derivas $a_i$ y anclados en cero. Para una lista de funciones $b$ ponemos

<a id="eq-72x2-07"></a>

$$
 \begin{aligned}
 |p|_b&=b_i(p_i)+\sum_{j=1}^{i-1}\{b_j(p_j)-b_j(p_{j+1})\},\\
 b[i,x]&=\sup_{p_i\le\cdots\le p_1=x}|p|_b,\qquad
 U_i(x)=B[i,x]-B[i,0].
 \end{aligned}
\tag{48.49 · Horizonte}
$$

Los valores antes de restar la constante son finitos. En efecto

<a id="eq-72x2-08"></a>

$$
 |p|_B=B_1(x)+\sum_{j=2}^i(B_j-B_{j-1})(p_j),
\tag{48.50}
$$

y cada sumando de la suma tiende a menos infinito al ir su argumento a menos infinito. Los supremos son medibles y los perfiles continuos por maximización sucesiva.

Por [Busani, Seppäläinen y Sorensen, versión 8, definición D.1 y teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=63), $(U_i)$ tiene la ley del horizonte estacionario de parámetros $\xi_i=a_i/2$ y, si se lo toma independiente de $R$,

<a id="eq-72x2-09"></a>

$$
       (R_{0,s}U_i-(R_{0,s}U_i)(0))_{i\le k}
                       \ \stackrel{\rm ley}=\ (U_i)_{i\le k}.
\tag{48.51 · Horizonte-estacionario}
$$

Para comprobar la convención, el mapa $\Phi(f,g)$ de ese trabajo es el anclaje en cero de $f(x)+\sup_{z\le x}(g(z)-f(z))$. Al aplicar la recursión, las constantes restadas antes de la última operación desaparecen al reanclar. Desplegar los supremos da exactamente las listas de [(Horizonte)](#eq-72x2-07). Cada componente tiene la ley de $B_i$. En particular para cada $i<j$ la pareja de perfiles reanclados tiene la ley del anclaje de

<a id="eq-72x2-10"></a>

$$
                 C_1(x),\qquad C_1(x)+\sup_{z\le x}(C_2-C_1)(z)
\tag{48.52 · Pareja}
$$

con $C_1,C_2$ independientes de las leyes de $B_i,B_j$. Aquí se usa la proyección del horizonte a esos dos parámetros. No se pide una representación de todas las parejas mediante las mismas dos curvas.

Probaremos la igualdad en ley

<a id="eq-72x2-11"></a>

$$
 \left(B,\big((A_{0,1}U_i)(y_i)\big)_{i\le k}\right)
 \ \stackrel{\rm ley}=\ 
 \left(B,\big((R_{0,1}U_i)(y_i)\big)_{i\le k}\right).
\tag{48.53 · Acciones}
$$

En ambos miembros $B$ es independiente del campo correspondiente. En la comparación permitimos un factor boreliano de $B$ de módulo a lo sumo uno, además de un test $\varphi$ de las $k$ alturas con valor, derivadas primeras y derivadas segundas continuos y acotados por uno. Estos tests bastan por reescalado, usando por ejemplo las partes reales e imaginarias de las funciones características.

<a id="sec-72x2-100"></a>

##### 48.13.3. Un paso y sus máximos relevantes

Tomemos $B,R,A$ independientes. Interpolamos entre las dos leyes de [(Acciones)](#eq-72x2-11) usando $R$ en $[0,s]$ y $A$ en $[s,1]$, por composición, con identidad en duración cero. Para un paso de $s$ a $t=s+d\le1-\gamma$ fijamos primero $0<\gamma<1/2$. Sean

<a id="eq-72x2-12"></a>

$$
 H_i=R_{0,s}U_i,\qquad G_i(z)=A(z,t;y_i,1),\qquad
 m_i=\max_z\{H_i(z)+G_i(z)\}.
\tag{48.54}
$$

Condicionamos en el exterior formado por $B$, la primera hoja y la última. Los dos vectores que se quieren comparar, manteniendo ese exterior, tienen componentes

<a id="eq-72x2-13"></a>

$$
          V_i(P)=\max_z\{(P H_i)(z)+G_i(z)\},
              \qquad P=A_{s,t},\ R_{s,t}.
\tag{48.55}
$$

Las dos leyes de la losa son independientes del exterior. Los máximos existen por [(Global)](#eq-70-07) y el crecimiento a lo sumo lineal de los $H_i$. Dados los datos exteriores, $V_i(P)$ tiene la misma ley en ambos casos para cada $i$, por la primera consecuencia de [(Transición)](#eq-72-12). La igualdad de sus medias es válida por las cotas de momentos que siguen.

Escribamos

<a id="eq-72x2-14"></a>

$$
 \ell=d^{2/3},\quad u=\ell^{-1/1000},\quad L=u^{10},\quad
        q=\ell u^3,\qquad \alpha=\sqrt\ell\,u^4 .
\tag{48.56}
$$

En este paso una excepción rápida tiene probabilidad a lo sumo $C_{b,\gamma}\ell^b$ para todo $b>0$, con constantes que pueden depender de las listas. Denotemos por $Z$ un control con todos los momentos uniformemente acotados, que puede aumentar a lo largo de las estimaciones.

Por [(Horizonte-estacionario)](#eq-72x2-09), reflexión browniana y [(Global)](#eq-70-07), para $w=1-t\in[\gamma,1]$ se tiene

<a id="eq-72x2-15"></a>

$$
 \begin{aligned}
 |H_i(x)-H_i(0)|&\le |x|+Z(1+|x|)^{3/4},\\
 |G_i(z)+(z-y_i)^2/w|&\le Z(1+|z|)^{1/4},\\
 |P(x;z)+(x-z)^2/d|&\le Z(1+|x|+|z|)^{1/4}.
 \end{aligned}
\tag{48.57}
$$

Así $m_i-H_i(0)$ y $V_i(P)-H_i(0)$ tienen todos los momentos uniformes. Para la cota superior se absorben las potencias subcuadráticas en los descuentos de $|x-z|^2$ y $|z-y_i|^2$. Para la inferior basta $x=z=0$. La misma cuenta muestra que para $Z\le u$ y $u$ grande no intervienen puntos con $|x|>2L$ o $|z|>L$ en dichos máximos ni en el conjunto

<a id="eq-72x2-16"></a>

$$
          E_i=\{z:H_i(z)+G_i(z)\ge m_i-\alpha\},
\tag{48.58}
$$

donde sólo se usa la restricción en $z$. En efecto, fuera de las cajas $|x-z|^2+|z-y_i|^2$ domina por un factor que crece los costos de orden $C_\gamma(1+|x|+|z|+u(1+|x|+|z|)^{3/4})$. Para $H_i(0)$ se obtienen también momentos uniformes aplicando [(Global)](#eq-70-07) y el crecimiento browniano a la primera hoja, o usando $U_i(0)=0$ si $s=0$.

Sobre $[-3L,3L]$ exigimos también

<a id="eq-72x2-17"></a>

$$
 \begin{aligned}
 |P(x;z)+(x-z)^2/d|&\le\sqrt\ell\,u,\\
 |H_i(x)-H_i(z)|&\le\sqrt\ell\,u\qquad(|x-z|\le\ell).
 \end{aligned}
\tag{48.59 · Celda-corta}
$$

La primera cota usa [(Par)](#eq-70-03) en las cajas de lado $\ell$. La segunda usa la ley browniana con deriva en los intervalos de longitud $2\ell$ de una red de paso $\ell$. La unión sobre un número polinómico en $\ell^{-1}$ de cajas o intervalos cuesta una excepción rápida, al igual que $Z>u$ por momentos de orden arbitrario.

Para $|z|\le L$ la maximización de $H_i(x)+P(x;z)$ se puede restringir a $|x|\le 2L$ por el mismo argumento de descuento, comparando con $x=z$. Dentro de esta caja, a distancia $b\ell$ de $z$ el incremento de $H_i$ cuesta a lo sumo $(1+b)\sqrt\ell\,u$ por subdivisión y el descuento es $b^2\sqrt\ell$. Como $q/\ell=u^3$, los optimizadores distan menos de $q$ de $z$ y

<a id="eq-72x2-18"></a>

$$
              |(P H_i)(z)-H_i(z)|\le C\sqrt\ell\,u^2<\alpha/3
\tag{48.60}
$$

para $\ell$ pequeño. Así

<a id="eq-72x2-19"></a>

$$
 |V_i(P)-m_i|\le\alpha,\qquad
 V_i(P)=\max_{z\in E_i}\{(P H_i)(z)+G_i(z)\}
\tag{48.61 · Recorte-paso}
$$

salvo excepción rápida. No se requiere la validez de estas cotas después de condicionar en datos excepcionales.

<a id="sec-72x2-160"></a>

##### 48.13.4. Pegado sobre una partición común

Usamos las celdas cerradas de la malla $q\mathbb Z$ que tocan $[-2L,2L]$, incluyendo las completas en los extremos. A cada una se le asignan como índices activos aquellos $i$ con $\operatorname{dist}(E_i,\text{celda})\le q$. Llamamos incompatible al exterior si alguna celda tiene dos índices activos $i<j$ con $H_j-H_i$ no constante allí. Esta definición sólo utiliza el exterior. Se mide por supremos de funciones continuas en compactos, pues la actividad equivale a alcanzar el umbral $m_i-\alpha$ en la celda engrosada.

En cada celda con índices activos copiamos los incrementos de $H_i$ para el menor índice activo. En las demás ponemos incrementos cero. Se obtiene una función $F$ continua en la unión de las celdas fijando el valor en el extremo izquierdo igual a cero y sumando esos incrementos, e inactiva fuera de dicha unión. En un exterior compatible los incrementos de $F$ coinciden con los de $H_i$ en $[z-q,z+q]$ para todo $z\in E_i\cap[-L,L]$. En efecto, todas las celdas tocadas tienen $i$ activo y se conserva la continuidad en los extremos. En cualquier intervalo de longitud $\ell$ se usan a lo sumo dos piezas con interior no vacío. Por [(Celda-corta)](#eq-72x2-17) el módulo a ese paso es a lo sumo $2\sqrt\ell\,u$ en el soporte activo. La cuenta con el descuento $b^2$ se aplica por tanto también a $F$.

En un exterior compatible y con las cotas anteriores tenemos entonces

<a id="eq-72x2-20"></a>

$$
 V_i(P)=\max_{z\in E_i\cap[-L,L]}
        \{(P F)(z)-F(z)+H_i(z)+G_i(z)\}.
\tag{48.62 · Dato-pegado}
$$

Para definir el lado derecho siempre, usamos $m_i$ si el conjunto de maximización es vacío. Su vector tiene exactamente la misma ley para ambas losas a exterior fijo. En efecto, es una función del mismo dato de salida $P F$ y del exterior. Se aplica [(Transición)](#eq-72-12) extendida a $F$. Para la medibilidad se puede aproximar la maximización en el compacto por umbrales abiertos $H_i+G_i>m_i-\alpha-1/n$ y usar una lista densa con extremos. En exteriores compatibles, la comparación de los tests acotados a través de [(Dato-pegado)](#eq-72x2-20) cuesta por tanto en la esperanza total sólo las excepciones rápidas.

<a id="sec-72x2-175"></a>

##### 48.13.5. Proximidad de una separación a un máximo

Veremos que, para $\ell$ pequeño,

<a id="eq-72x2-21"></a>

$$
                   \mathbb P\{\text{incompatibilidad}\}
                           \le C_\gamma\ell^{0.9}.
\tag{48.63 · Separación}
$$

Fijemos una celda de extremo derecho $z$ y un par $i<j$. Para el mayorante pedimos sólo que $i$ esté activo y $H_j-H_i$ varíe en la celda. Usamos [(Pareja)](#eq-72x2-10) para las diferencias de valores de ambos perfiles. Podemos tomar $C_1,C_2$ independientes de $G_i$, ya que la pareja reanclada lo es. La actividad de $i$ no depende de su constante de anclaje.

En $[z-2q,z+q]$ las oscilaciones de $C_1,C_2,G_i$ son a lo sumo $\alpha$ salvo excepción rápida. Para $C_1,C_2$ basta reflexión. Considérese $D=w^{2/3}$. Para $G_i$ aplicamos [(Módulo-columna)](#eq-72x2-06) con $h=2q$ y $b=u$, usando $w\ge\gamma$. El costo de la parábola es $O_\gamma((1+L)q)=o(\alpha)$ y $\alpha/\sqrt q=u^{5/2}$. En $h=D$ con el mismo $b$ resulta además $|m_\pm|\le C_\gamma(1+L+u)$ salvo excepción rápida.

La actividad da un punto a distancia a lo sumo $2q$ de $z$ en $E_i$. La variación de la diferencia implica un récord de $C_2-C_1$ dentro de la celda, por la fórmula de máximo corrido. Por consiguiente se deben cumplir, con las oscilaciones indicadas,

<a id="eq-72x2-22"></a>

$$
 \begin{aligned}
 C_1(x)-C_1(z)+G_i(x)-G_i(z)&\le 3\alpha
                                      &&(x\in\mathbb R),\\
 C_2(x)-C_2(z)-C_1(x)+C_1(z)&\le 2\alpha
                                      &&(x\le z).
 \end{aligned}
\tag{48.64 · Dos-máximos}
$$

Para la segunda desigualdad, el máximo sobre todo el pasado hasta $z$ se alcanza en la celda porque el máximo corrido ha aumentado.

Restrinjamos estas condiciones a $|x-z|\le u^{-28}<D/2$. Se pagan los fallos del módulo y de las pendientes en la ley original. Para el resto basta la prueba superior de [(Dos-máximos)](#eq-72x2-22), conservando la segunda desigualdad y la cota de las pendientes. A $C_1,C_2$ fijados se puede aplicar [(Columna)](#eq-72x2-05) a la primera desigualdad. En ese mayorante, dados el exterior de la columna y su centro, $C_1,C_2$ siguen siendo los brownianos independientes originales y los incrementos sustitutos de $G_i$ usan dos nuevos brownianos independientes con las derivas $m_\pm$. En cada rama reescalamos el tiempo a duración uno y multiplicamos las alturas por $u^{14}$. Las derivas resultantes son acotadas, ya que $L=u^{10}$. Pongamos $h=4\alpha u^{14}$, que tiende a cero. En la rama derecha basta una prueba de máximo de un browniano con deriva acotada, de varianza cuatro, contra $h$. En la rama izquierda, con las ramas recorridas desde $z$ e incluyendo el reescalado, se requiere

<a id="eq-72x2-23"></a>

$$
                   C_2^--h<C_1^-<-G_i^-+h
                         \quad\text{durante una unidad de tiempo}.
\tag{48.65}
$$

Denotamos aquí por el superíndice menos los incrementos hacia la izquierda. Hay independencia de las dos ramas en el mayorante browniano a pendientes fijadas. Las cotas siguientes son uniformes sobre los datos permitidos y se promedian después de multiplicarlas. Las probabilidades son a lo sumo $C_\gamma h$ y $C_\gamma h^3$, respectivamente.

Para comprobar las dos cotas basta considerar dos o tres brownianos independientes de varianza dos iniciados a distancias sucesivas $h$ y exigir que mantengan su orden. En el primer caso se toma la diferencia de los dos. Para $n=2,3$ los puntos iniciales se pueden trasladar a $(j-1)h$, $1\le j\le n$. Sin deriva, la densidad de llegada a $b_1<\cdots<b_n$ sin colisión es

<a id="eq-72x2-24"></a>

$$
             \det\big[p(b_i-(j-1)h)\big]_{i,j\le n},
                  \qquad p(v)=(4\pi)^{-1/2}e^{-v^2/4}.
\tag{48.66}
$$

En la suma alternada de las permutaciones de destinos se cancelan los caminos con colisión intercambiando las continuaciones de dos etiquetas en la primera colisión, por la propiedad fuerte de Markov. Se elige el primer par en un orden fijo en caso de empate. Sólo queda el orden original en ausencia de colisiones. Extrayendo las gaussianas en los extremos queda el determinante de Vandermonde en $e^{h b_i/2}$. Para $h\le1$ cada diferencia cuesta a lo sumo $C h(1+|b_i|+|b_j|)e^{|b_i|+|b_j|}$. Las derivas acotadas sólo multiplican la densidad por un factor a lo sumo $C_\gamma e^{C_\gamma\sum_i |b_i|}$, por cociente de densidades y conservación de puentes. Integrando se obtiene $C_\gamma h^{n(n-1)/2}$.

El costo por celda y por par es así $\le C_\gamma\ell^2 u^{72}$ más una excepción rápida. Hay $O(L/q)=O(\ell^{-1}u^7)$ celdas y un número fijo de pares. La suma cuesta $O_\gamma(\ell u^{79})$, que implica [(Separación)](#eq-72x2-21). No se usó una estimación condicional para un segundo destino dado un contacto del primero.

<a id="sec-72x2-219"></a>

##### 48.13.6. Cancelación y suma

En los exteriores incompatibles, expandimos $\varphi(V(P))$ en torno al mismo vector $m$. Para los dos términos de orden cero y uno,

<a id="eq-72x2-25"></a>

$$
             \varphi(m)+\sum_{i\le k}\partial_i\varphi(m)(V_i(P)-m_i),
\tag{48.67}
$$

la esperanza condicional es independiente de la elección de $P$. En particular la diferencia de estos términos desaparece aun multiplicando por el indicador de incompatibilidad y el factor de $B$. El resto tiene módulo a lo sumo $C_k\max_i |V_i(P)-m_i|^2$. En [(Recorte-paso)](#eq-72x2-19) se acota por $C_k\alpha^2$. Fuera de ese evento se aplica Cauchy–Schwarz con los momentos uniformes de orden cuatro. Por [(Separación)](#eq-72x2-21) y la comparación en los exteriores compatibles, el costo en esperanza de todo el paso es a lo sumo

<a id="eq-72x2-26"></a>

$$
           C_\gamma\{\ell^{0.9}\alpha^2+\ell^2\}
                         \le C'_\gamma\ell^{1.89}.
\tag{48.68 · Paso-hoja}
$$

No se multiplica una probabilidad condicional de excepción por el inverso de la masa de los exteriores incompatibles.

Tomamos $d=(1-\gamma)/n$. Al sumar $n$ pasos el costo total es $O_\gamma(\ell^{0.39})\to0$. Para el intervalo final de longitud $\gamma$, comparemos ambas elecciones con el vector $\big(H_i(y_i)\big)_{i\le k}$ en $s=1-\gamma$. Cada diferencia $(P H_i)(y_i)-H_i(y_i)$ tiene norma uno a lo sumo $C\gamma^{1/3}$. En unidades de ese intervalo los incrementos de entrada son brownianos con deriva $a_i\gamma^{1/3}$, independientes de $P$. Basta el control de la corriente tras [(Global)](#eq-70-07), trasladando el ancla a $y_i$. El costo para el test tiende a cero con $\gamma$. Esto prueba [(Acciones)](#eq-72x2-11).

<a id="sec-72x2-236"></a>

##### 48.13.7. Concentración simultánea en espigas

Fijemos posiciones $x_1\le\cdots\le x_k$, con repeticiones permitidas, aplicando la misma permutación a los $y_i$. Para $W>0$ sea $\phi_j$ la función continua nula a la izquierda de $x_j-1$, de pendiente $jW$ en $[x_j-1,x_j]$, de pendiente $-2W$ en $[x_j,x_k+1]$ y constante después. En la ley de $B$ agregamos la función $\phi-\phi(0)$, componente a componente. Para cada $W$ esta ley es absolutamente continua respecto de la original. Basta cambiar las medias de los finitos incrementos gaussianos entre los puntos de quiebre y el cero, conservando los puentes e incrementos exteriores. Como la igualdad [(Acciones)](#eq-72x2-11) incluye $B$, se mantiene después de ponderar por esa densidad. Por independencia es la igualdad para las entradas transformadas $U_i^W$ calculadas con $B+\phi$. El anclaje de las funciones añadidas no importa en [(Horizonte)](#eq-72x2-07), pues sólo queda la constante de la fila $i$ y se cancela al reanclar.

El punto es que para **toda** lista $p_i\le\cdots\le p_1=x$,

<a id="eq-72x2-27"></a>

$$
 \begin{aligned}
 r_p&=\max\{(x_i-p_i)_+,(p_1-x_i)_+\},\\
 |p|_\phi&\le iW-W\min\{r_p,1\}.
 \end{aligned}
\tag{48.69 · Rampas}
$$

La lista constante en $x_i$ tiene valor $iW$. Para ver la desigualdad, leamos $|p|_\phi$ como la integral de las pendientes, primero en la fila $i$ hasta $p_i$ desde menos infinito y luego en las filas decrecientes hasta llegar a $x$.

Las porciones recorridas con pendiente positiva tienen longitud total a lo sumo uno. En efecto, si la primera de esas porciones pertenece a la fila $j$, todas se encuentran entre $x_j-1$ y $x_j$, ya que las filas posteriores tienen sus picos a la izquierda o en el mismo punto. En la fila $i$ se recorre a pendiente positiva longitud a lo sumo $1-\min\{(x_i-p_i)_+,1\}$. En las demás filas las pendientes positivas son a lo sumo $(i-1)W$. Se pierde por tanto al menos $W\min\{(x_i-p_i)_+,1\}$. Además todo lo recorrido entre $x_i$ y $x_i+1$ tiene pendiente $-2W$ cualquiera que sea la fila. Se obtiene [(Rampas)](#eq-72x2-27). No se exige que las rampas anteriores sean crecientes a la izquierda inmediata de $x_i$.

Sea $P=A_{0,1}$ o $R_{0,1}$. En cada muestra se cumple

<a id="eq-72x2-28"></a>

$$
 \begin{aligned}
 \sup_{p_i\le\cdots\le p_1}
        \{|p|_B+P(p_1;y_i)\}&<\infty,\\
 \sup_{p_i\le\cdots\le p_1=x_i}|p|_B&<\infty.
 \end{aligned}
\tag{48.70}
$$

En efecto $B[i,x]=U_i(x)+B[i,0]$ tiene crecimiento a lo sumo lineal y rige [(Global)](#eq-70-07). Nos restringimos aquí y en lo que sigue al evento de probabilidad uno de estas propiedades y la continuidad.

Al añadir $|p|_\phi-iW$ en ambos supremos, la lista constante conserva las puntuaciones $B_i(x_i)+P(x_i;y_i)$ y $B_i(x_i)$, respectivamente. Por [(Rampas)](#eq-72x2-27), a cada $\epsilon>0$ fijo las listas con $r_p\ge\epsilon$ dejan de contribuir para $W$ grande. En las restantes, todos los tiempos están a menos de $\epsilon$ de $x_i$. La contribución original difiere de la de la lista constante en una cantidad que tiende a cero con $\epsilon$ por continuidad y por ser $k$ fijo. Así los dos supremos modificados convergen a las puntuaciones de aquella lista. Restándolos se tiene simultáneamente

<a id="eq-72x2-29"></a>

$$
        (P U_i^W)(y_i)-U_i^W(x_i)\ \longrightarrow\ P(x_i;y_i)
                         \qquad(1\le i\le k).
\tag{48.71}
$$

Los términos restados son funciones de los datos iniciales. La igualdad de leyes con esos datos para cada $W$ y el límite dan la igualdad de las distribuciones conjuntas pedidas. Esto prueba [(Unicidad-campo)](#eq-72x2-01).

<!-- prueba/73_referencia.md -->

<a id="cap-73"></a>

### 49. Verificación para el paisaje dirigido

<a id="sec-73-3"></a>

#### 49.1. Geometría de referencia

Tomamos $R=\mathcal L$ en la normalización de [Dauvergne, Ortmann y Virág, versión 7, §10](https://arxiv.org/pdf/1812.00309v7#page=53), abreviado DOV. La definición 10.1 y el teorema 10.9 dan continuidad, composición simultánea e independencia de los núcleos en intervalos temporales con interiores disjuntos. Para la independencia de las restricciones enteras basta subdividir en los extremos de cualquier colección finita de subintervalos internos. Cada núcleo se recupera de los elementales por composición, con supremos sobre racionales por continuidad. Se pasa a las restricciones por separabilidad. El lema 10.2 da estacionariedades y escala. En particular $t^{-1/3}R_t(t^{2/3}x;t^{2/3}y)$ tiene la ley de $R_1(x;y)$. Por traslación común y cizalla el campo $R_1(x;y)+(x-y)^2$ es estacionario en las dos coordenadas por separado. En el cuadrado unidad su supremo en módulo tiene todos los momentos por la [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58) a duración uno. Esto prueba [(Par)](#eq-70-03) y permite aplicar [(Global)](#eq-70-07) y el recorte.

<a id="sec-73-7"></a>

#### 49.2. Incrementos estacionarios y media con deriva

Por [Busani, Seppäläinen y Sorensen, versión 8, teorema 2.1](https://arxiv.org/pdf/2203.13242v8#page=7), para todo $t>0$ se tiene

<a id="eq-73-01"></a>

$$
          R_t\beta-(R_t\beta)(0)\ \stackrel{\rm ley}=\ \beta .
\tag{49.1 · Marginal-referencia}
$$

En efecto tomamos el horizonte estacionario independiente del paisaje y sólo la componente de índice cero. Por [§§2.3–2.4 del mismo trabajo](https://arxiv.org/pdf/2203.13242v8#page=6), esa componente es un browniano bilateral de varianza 2 por unidad y sin deriva, y la evolución es el supremo de la suma con el paisaje en la convención de este capítulo. Se utiliza únicamente la invariancia de la marginal reanclada. La altura en cero puede depender de los incrementos.

Para $m_t=\mathbb E(R_t\beta)(0)$ hay integrabilidad por [(Global)](#eq-70-07). La independencia de la losa posterior y [(Marginal-referencia)](#eq-73-01) dan $m_{s+t}=m_s+m_t$ por composición, separando el valor en cero de la primera salida antes de promediar. La escala da $m_t=t^{1/3}m_1$, de modo que $m_1=0$. En duración uno y destino cero, escribamos $K(x)=R_1(x;0)+x^2$. Sustituyendo $x=u+z$,

<a id="eq-73-02"></a>

$$
 (R_1(\beta+2u\,\mathrm{id}))(0)
 =u^2+\beta(u)+\sup_z\{\beta(u+z)-\beta(u)+K(u+z)-z^2\}.
\tag{49.2}
$$

El último supremo tiene la ley de $(R_1\beta)(0)$ por estacionariedad de $K$ y de los incrementos, e independencia de ambos procesos. Junto con [(Marginal-referencia)](#eq-73-01) y la escala del paisaje esto prueba [(Est)](#eq-70-04).

<!-- prueba/74_osbd.md -->

<a id="cap-74"></a>

### 50. Identificación del límite de OSBD

<a id="sec-74-3"></a>

#### 50.1. Normalización y orden de los límites

Reunimos las propiedades de la forma y del equilibrio usadas en la aplicación. En una ampliación compacta interior del conjunto de pendientes de trabajo se tienen $v\in C^2$, $0<v'<1$, $v''>0$, [(Momentos-E)](#eq-61-02) e [(IB)](#eq-53-05) con coeficiente continuo positivo $\chi$. En particular [(CU)](#eq-55-10) vale allí. Fijamos

<a id="eq-74-01"></a>

$$
 c=v'(r),\qquad \sigma^3=\frac{v''(r)\chi(r)^2}{2},\qquad
 \tau=\frac{2\sigma^2}{\chi(r)} .
\tag{50.1}
$$

Son válidas las identidades $\chi\tau/\sigma^2=2$ y $\tau^2=2\sigma v''$. Los dos factores y sus inversas están acotados.

Para una sucesión determinista $r=r_T$ en el compacto consideremos el campo con

<a id="eq-74-02"></a>

$$
 \begin{aligned}
 i&=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
 j=\lfloor cTt+\tau T^{2/3}y\rfloor,\\
 A_T(x,s;y,t)&=\frac{H^+_{Ts,Tt}(i,j)+r(j-i)-T(t-s)v(r)}
                        {\sigma T^{1/3}}.
 \end{aligned}
\tag{50.2 · Campo-OSBD}
$$

Tomamos las interpolaciones multilineales especificadas tras [(Unidades)](#eq-61-01). Extraigamos una subsucesión convergente en pendientes y en ley de las interpolaciones, con campo límite $A$, gracias a [(Interpolación-propia)](#eq-26-04) y al cambio de unidades. Por [(Composición-propia)](#eq-26-05) y el análisis de las traslaciones y los intervalos disjuntos, $A$ tiene las propiedades geométricas iniciales de la comparación. Para cada $d>0$ fijo el campo completo

<a id="eq-74-03"></a>

$$
 P(x,s;y,t)=d^{-1/3} A(d^{2/3}x,ds;d^{2/3}y,dt)
\tag{50.3}
$$

es el límite del mismo campo en escala física $S=Td$, con los parámetros de la sucesión. La igualdad de cambio de escala es exacta en los crudos. Las interpolaciones se aproximan en probabilidad sobre cada compacto. Esto da las mismas hipótesis geométricas para $P$ y permite trabajar en su sección de 0 a 1, manteniendo el resto del campo disponible. En todos los controles siguientes se pasa primero al límite a $d$ fijo y se obtienen constantes independientes de $d$. No se presupone autosimilitud de $A$.

<a id="sec-74-28"></a>

#### 50.2. Parábola sobre cuadrados arbitrarios

Fijemos $a,b$ reales y pongamos $x=a+x_0$, $y=b+y_0$ con $0\le x_0,y_0\le1$, $m=b-a$. Para $S$ grande hay una pendiente $\widehat r$ en la ampliación con $v'(\widehat r)=c+\tau m S^{-1/3}$. Por continuidad uniforme de $v''$ y su cota inferior,

<a id="eq-74-04"></a>

$$
 \lambda=\widehat r-r=\frac{\tau m S^{-1/3}}{v''(r)}+o(S^{-1/3}).
\tag{50.4}
$$

Los extremos físicos son $i=\lfloor \tau S^{2/3}x\rfloor$, $j=\lfloor cS+\tau S^{2/3}y\rfloor$. El cambio de centrado desde $\widehat r$ hacia $r$ es

<a id="eq-74-05"></a>

$$
 \begin{aligned}
 \frac{S[v(\widehat r)-v(r)]-\lambda(j-i)}{\sigma S^{1/3}}
 &=\frac{S v''(r)\lambda^2/2-\lambda\tau S^{2/3}(m+y_0-x_0)}
         {\sigma S^{1/3}}+o(1)\\
 &=-m^2-2m(y_0-x_0)+o(1).
 \end{aligned}
\tag{50.5}
$$

Al sumar $(x-y)^2$ queda $(y_0-x_0)^2+o(1)$. Tras trasladar las dos filas por $-\lfloor \tau S^{2/3}a\rfloor$, respecto de la nueva característica quedan en ventanas de radio $C S^{2/3}$ con $C$ independiente de $a,b$. Por [(Puente-E)](#eq-61-06) el supremo del módulo con el nuevo centro en esas ventanas, dividido por $\sigma S^{1/3}$, tiene momentos de todo orden uniformes. La aproximación en probabilidad por la interpolación original y el paso al límite de momentos truncados dan [(Par)](#eq-70-03) para la sección. El resto de Taylor sólo se usa uniformemente dentro de cada cuadrado fijado. Repitiendo para cada duración se obtiene [(Par)](#eq-70-03) para todo el campo, también para sus reescalamientos.

<a id="sec-74-45"></a>

#### 50.3. La entrada estacionaria y su respuesta

Sea $|u|\le1$ fijo. Independientemente de los relojes futuros iniciemos el equilibrio ordinario de pendiente

<a id="eq-74-06"></a>

$$
        r'=r-\frac{2u\sigma}{\tau S^{1/3}},\qquad h_0(0)=0 .
\tag{50.6}
$$

En $x_i=i/(\tau S^{2/3})$ y con interpolación lineal, la entrada es

<a id="eq-74-07"></a>

$$
 F_S(x_i)=\frac{h_i(0)+r i}{\sigma S^{1/3}}
         =\frac{h_i(0)+r'i}{\sigma S^{1/3}}+2u x_i .
\tag{50.7}
$$

Por [(IB)](#eq-53-05) para pendientes móviles y continuidad de $\chi$ converge en ley sobre compactos a $\beta+2u\,\mathrm{id}$. La difusividad es $\chi(r)\tau/\sigma^2=2$ en el cálculo límite. Se puede usar el entero $\lfloor\tau S^{2/3}\rfloor$ en [(IB)](#eq-53-05) y reparametrizar por el cociente tendiente a uno. La convergencia es conjunta con la sección del campo, con independencia en el límite. En efecto, en una lista densa numerable del tiempo inicial cero al tiempo final uno basta usar las evaluaciones crudas de la sección con piso, que emplean únicamente los relojes en $(0,S]$. La continuidad de la sección límite determina su ley conjunta con la entrada. Esto evita pedir independencia de la interpolación temporal que podría consultar tiempos negativos.

Sea $j=\lfloor cS+\tau S^{2/3} y\rfloor$. La salida completa es

<a id="eq-74-08"></a>

$$
 V_S(y)=\frac{h_j(S)+r j-Sv(r)}{\sigma S^{1/3}}
       =\max_i\left\{F_S(x_i)+
         \frac{\mathcal H_r(i,0;j,S)}{\sigma S^{1/3}}\right\}.
\tag{50.8}
$$

Aquí la conexión imposible conserva $-\infty$. Para una lista fija de destinos en un compacto, todos los orígenes ganadores pertenecen a $|x_i|\le L$ salvo probabilidad $C_p L^{-p}$ para todo $p$, por [(Origen-E)](#eq-61-04) a $r'$ y $|j-Sc_{r'}|=O(S^{2/3})$. Asimismo $V_S(y)$ tiene momentos de todo orden uniformes allí, por [(Dos-puntos)](#eq-61-03), pues el cambio de centrado cuesta $O(S^{1/3})$ antes de dividir. En el compacto de orígenes la aproximación de crudos con acceso, la convergencia conjunta y la densidad de la malla permiten pasar al máximo continuo. Haciendo crecer $L$, por [(Global)](#eq-70-07) en el límite, las listas convergen a las de $P_1(\beta+2u\,\mathrm{id})$.

Por estacionariedad de los gradientes a tiempo $S$ y [(IB)](#eq-53-05), los incrementos finales convergen conjuntamente a los de $\beta+2u\,\mathrm{id}$. La convergencia de incrementos se refiere a su ley entre sí, sin requerir independencia con la entrada. Se usa traslación desde la fila $\lfloor cS\rfloor$ y el error de una fila se absorbe por [(Momentos-E)](#eq-61-02). Por integrabilidad uniforme se pasa también la media. En $y=0$ es

<a id="eq-74-09"></a>

$$
 \begin{aligned}
 \mathbb E V_S(0)
   &=\frac{S[v(r')-v(r)]-(r'-r)\lfloor cS\rfloor}
             {\sigma S^{1/3}}\\
   &=\frac{2\sigma v''(r)}{\tau^2}u^2+o(1)=u^2+o(1).
 \end{aligned}
\tag{50.9}
$$

La entrada se anula en cero. Esto da [(Est)](#eq-70-04), con el nivel absoluto y el signo del corrimiento de pendiente especificados.

<!-- prueba/75_tubos.md -->

<a id="sec-75-1"></a>

#### 50.4. Una prueba de localización para los dos modelos

Probamos [(Tubos)](#eq-70-05) por un mismo argumento para el paisaje de referencia y cada campo límite de OSBD, en sus unidades naturales. Emplearemos un criterio de salida que evita recurrir a convergencia de caminos. Sea $P$ cualquiera de estos **campos completos**, en una escala en la que la losa estudiada tiene tiempo inicial 0 y duración 1. Ya se dispone de continuidad, composición, estacionariedad temporal y [(Par)](#eq-70-03) en todas las duraciones. No hace falta la ley identificada del campo candidato.

Para $y\in\mathbb R$, $D\ge4$, pongamos $I_y=[y-D/4,y+D/4]$ y $E_y=\{z:D\le|z-y|\le D+1\}$. Definamos

<a id="eq-75-01"></a>

$$
 \begin{aligned}
 \Phi(P)=\max_{\substack{x\in I_y,\ z\in E_y\\0\le u\le1}}
 \big\{&P(x,-1;z,u)+P(z,u;y,2)\\
      &-P(x,-1;x,0)-P(x,0;y,1)-P(y,1;y,2)\big\}.
 \end{aligned}
\tag{50.10}
$$

Las cinco duraciones están entre uno y dos. El funcional es continuo para la convergencia local uniforme. Afirmamos que

<a id="eq-75-02"></a>

$$
             \mathbb P\{\Phi(P)\ge0\}\le C_jD^{-j}\qquad(j>0),
\tag{50.11 · Cinco}
$$

uniformemente en $y$ y el campo.

Para dominar el tiempo de salida variable, pongamos $\eta_m=2^{-m}$ y

<a id="eq-75-03"></a>

$$
 U_m=\max_{0\le k<2^m}\sup_{z\in E_y}
      |P(z,k\eta_m;z,(k+1)\eta_m)|,\qquad S=\sum_{m\ge0}U_m .
\tag{50.12}
$$

Por [(Par)](#eq-70-03) en cajas de lado $\eta_m^{2/3}$, la diagonal de los dos intervalos de longitud uno de $E_y$ se cubre con $O(2^{2m/3})$ cajas. No hay término parabólico en esa diagonal. Sumando también en tiempo se obtiene

<a id="eq-75-04"></a>

$$
 \mathbb E U_m^p\le C_p2^{-m(p-5)/3}.
\tag{50.13}
$$

Minkowski con $p>5$ da a $S$ todos los momentos. Para $u$ diádico se descompone cada uno de $[0,u]$ y $[u,1]$ en intervalos diádicos con a lo sumo uno por escala. Al componer manteniendo la posición $z$ se obtiene, para duraciones positivas, $P(z,0;z,u),P(z,u;z,1)\ge-S$, simultáneamente para $z\in E_y$. La continuidad extiende las cotas y se deduce

<a id="eq-75-05"></a>

$$
 P(x,-1;z,u)\le P(x,-1;z,1)+S,\quad
 P(z,u;y,2)\le P(z,0;y,2)+S .
\tag{50.14}
$$

En los extremos donde el tramo auxiliar tendría duración cero la correspondiente desigualdad es inmediata.

Sea $V$ el máximo en módulo de los residuos parabólicos de los dos campos de duración dos en el lado derecho y los tres de duración uno restados en $\Phi$, en los dominios indicados. Por [(Par)](#eq-70-03) se tiene $\mathbb E V^p\le C_p(1+D)$, pues en los pares $(x,x)$ basta cubrir la diagonal y en $(x,z)$ la segunda variable recorre sólo dos intervalos unitarios. La pérdida parabólica es al menos

<a id="eq-75-06"></a>

$$
 \tfrac12[(z-x)^2+(z-y)^2]-(x-y)^2
 \ge \big\{\tfrac12[(3/4)^2+1]-1/16\big\}D^2
 =23D^2/32 .
\tag{50.15}
$$

Luego $\Phi(P)\le 5V+2S-23D^2/32$. Markov a orden $p>5$ arbitrario prueba [(Cinco)](#eq-75-02).

**Criterio en las aproximaciones.** Si un óptimo de $(x,0)$ a $(y,1)$ con $x\in I_y$ visita $(z,u)$ con $z\in E_y$, se lo prolonga por dos óptimos, desde $(x,-1)$ al inicio y desde el final a $(y,2)$. Cortar la trayectoria prolongada en $(z,u)$ y mayorar las dos partes por sus óptimos fuerza que la expresión de los cinco premios crudos sea no negativa. Basta la desigualdad de concatenación para los premios con acceso y la aditividad de los centrados. Si falta alguna de las conexiones externas se paga su fallo en el compacto. Si el error de aproximación por una función continua en los cinco dominios es a lo sumo $\varepsilon$, entonces el funcional de esa función es al menos $-5\varepsilon$. Por Portmanteau para este cerrado y luego $\varepsilon\downarrow0$, el límite superior de la probabilidad de alguna de esas visitas queda acotado por [(Cinco)](#eq-75-02). Se fija $D,y$ antes de tomar el límite. El argumento abarca simultáneamente todos los orígenes intermedios. También se puede usar directamente el evento medible de que el funcional aproximante sea menor que $-5\varepsilon$ y haya buena aproximación en los compactos.

**Aproximación de la referencia.** Por [DOV, teorema 1.5](https://arxiv.org/pdf/1812.00309v7#page=7), en el modelo de último paso browniano el punto $(x,s)$ corresponde a la posición horizontal $s+2xn^{-1/3}$ y fila $-\lfloor ns\rfloor$. Al premio de $(x,s)$ a $(y,t)$ se resta $2\sqrt n(t-s)+2(y-x)n^{1/6}$ y se multiplica por $n^{1/6}$. El teorema da en un acoplamiento una aproximación uniforme en probabilidad sobre los compactos requeridos por un paisaje dirigido. Los pares de esos compactos son accesibles para todo $n$ grande.

En una fila $i$ y posición horizontal $a$ del trayecto central usemos

<a id="eq-75-07"></a>

$$
                    u=-i/n,\qquad z=(i+na)/(2n^{2/3}).
\tag{50.16}
$$

La transformación de puntos del teorema devuelve exactamente $(a,i)$. Se recorren los tramos horizontales y se incluyen las filas intermedias de cada salto en la misma posición horizontal, con cobro cero en esas filas. El cambio transversal entre filas sucesivas es $1/(2n^{2/3})$. Por tanto una salida de $|z-y|\le D$ atraviesa $E_y$ para $n$ grande. El premio son incrementos brownianos por fila, que se suman incluso si se subdivide un tramo horizontal. Los centrados son aditivos en estas coordenadas. Así se aplica el criterio, sin evaluar el campo límite en duraciones que se acercan a cero.

**Aproximación de OSBD.** En duración física $S$, al tiempo $w$ en fila $i$ pongamos

<a id="eq-75-08"></a>

$$
            u=w/S,\qquad z=(i-cw)/(\tau S^{2/3}).
\tag{50.17}
$$

La prescripción con piso devuelve exactamente $i$. El error de posición inicial y el salto transversal por marca son a lo sumo $1/(\tau S^{2/3})$. Entre marcas la coordenada es continua. Para $S$ grande, toda salida desde un origen de $I_y$ atraviesa $E_y$. Si el corte es en una marca se usa la posición posterior al cobro y se asigna esa marca sólo a la primera parte. Se cortan trayectorias verdaderas. Las correcciones afines se suman exactamente. El ajuste y la aproximación de crudos con acceso simultáneo sobre los compactos se aplican al campo completo en la escala $S$, extendiendo los relojes a ambos lados de la losa.

**Remuestreo y límite.** Para una lista finita determinista de destinos conservamos, en la copia para $y$, las fuentes originales en $|z-y|\le D$ de la losa central. Se completa el resto de cada ambiente con fuentes privadas independientes. En el modelo browniano se retienen **incrementos** en el intervalo horizontal determinista de cada fila correspondiente a esa desigualdad. Se integran con los incrementos privados del complemento, anclando en cero. En OSBD se retienen las marcas de Poisson del conjunto determinista. Cada copia tiene la ley original y las copias de grupos separados por más de $2D$ son conjuntamente independientes, por disjunción de las fuentes retenidas. Los ambientes se prolongan con fuentes privadas fuera de la losa. En el caso browniano cada realización mantiene íntegras sus filas de borde $0,-n$ al prolongar y añade únicamente las filas de índice positivo o menor que $-n$. El corte en una fila de borde suma incrementos contiguos de ese mismo browniano. El criterio de salida se aplica marginalmente en el original y la copia.

Con error de probabilidad de límite superior $C_jD^{-j}$ por destino, el máximo en cada ambiente para todos los $x\in I_y$ es el máximo restringido al tubo. En efecto, excluimos las visitas del criterio y los fallos de acceso. Dentro del tubo el premio restringido usa sólo los incrementos o marcas retenidos, incluyendo los cobros de llegada en OSBD. Por tanto coinciden exactamente las secciones de ambos ambientes en todo $I_y$.

Extraemos una ley límite conjunta de los núcleos de duración uno originales y sus copias en una red numerable densa de pares, que incluya para cada destino $y$ una red densa de su sección. El ajuste se sigue del marginal y se pueden asignar valores finitos auxiliares en fallos de acceso de probabilidad tendiente a cero. Las marginales continuas determinan las extensiones. La independencia entre grupos se conserva por convergencia de leyes producto. La coincidencia de las secciones de la red es un evento cerrado, de modo que por Portmanteau y continuidad hay un acoplamiento con

<a id="eq-75-09"></a>

$$
 \mathbb P\{P^{[y]}_1(x;y)=P_1(x;y)\ \text{para todo }x\in I_y\}
                    \ge1-C_jD^{-j}.
\tag{50.18 · Copias}
$$

La cota es por destino, y la extracción puede depender de la lista y $D$.

Tomemos todo el acoplamiento independientemente de $\beta$. Para $\xi_y=P^{[y]}_1$ se calcula la corriente con esa copia restringiendo los orígenes a $I_y$ y truncando la corriente a $[-D,D]$. Por [(Copias)](#eq-75-09) y los momentos del radio y del valor de la corriente verdadera en el recorte, la corriente obtenida coincide con la verdadera salvo probabilidad $C_jD^{-j}$. Para $D$ acotado bastan auxiliares constantes y aumentar las constantes del error. Esto demuestra [(Tubos)](#eq-70-05).

<!-- prueba/76_conclusion.md -->

<a id="sec-76-1"></a>

#### 50.5. Unicidad de la ley límite y precisión del enunciado

En el campo subsecuencial de OSBD y en el de referencia se han probado las hipótesis del teorema de comparación. [(Transición)](#eq-72-12) y [(Unicidad-campo)](#eq-72x2-01) dan $A\stackrel{\rm ley}=\mathcal L$. La conclusión se aplica a cualquier sucesión determinista de pendientes en el compacto. Con la métrica de convergencia uniforme sobre compactos en $\{(x,s;y,t):s<t\}$ y la distancia acotada Lipschitz que induce convergencia débil de leyes sobre ese espacio de funciones continuas, resulta

<a id="eq-76-01"></a>

$$
 \lim_{T\to\infty}\sup_{r\in K}
 d_{\rm BL}(\operatorname{Ley}(\widetilde A_T),\operatorname{Ley}(\mathcal L))=0 .
\tag{50.19 · Paisaje}
$$

En efecto, en caso contrario se extraería una subsucesión testigo y luego otra en que las pendientes y las leyes convergen, con la ley límite recién identificada. La interpolación $\widetilde A_T$ se definió en la prueba de compacidad. En todo compacto interior, la diferencia uniforme con [(Campo-OSBD)](#eq-74-02) tiende a cero en probabilidad, uniformemente en la pendiente. La probabilidad de algún fallo de acceso en ese compacto es $\le C e^{-kT}$. En los crudos con $H=-\infty$ se considera que la distancia es infinita en tal fallo. Ésta es una aproximación por campos continuos. La uniformidad de leyes se formula para cada parámetro determinista y permite cambiarlo con $T$.

<a id="sec-76-11"></a>

#### 50.6. Semilla y centrado exacto

La conclusión para la semilla también se sigue de [(Transición)](#eq-72-12) por sí sola, una vez probada la compacidad y verificadas las hipótesis de la comparación en todo límite. En efecto, una espiga de altura cero en el origen identifica la sección entera hacia delante en cada uno de esos límites. Por [DOV, definiciones 10.1 y 8.1](https://arxiv.org/pdf/1812.00309v7#page=40), $\mathcal L(0,0;y,1)$ tiene la ley de la curva superior del ensamble parabólico de Airy. En la notación de [MQR, (4.14)](https://arxiv.org/pdf/1701.00018v3#page=26) es $\mathcal A_2(y)-y^2$. En particular en el origen su ley es Tracy–Widom GUE por [DOV, teorema 2.3](https://arxiv.org/pdf/1812.00309v7#page=15).

Para $c=(k-1)/T$ y $r=(v')^{-1}(c)=-G'(c)$ el extremo de [(Campo-OSBD)](#eq-74-02) en $y=0$, $t=1$ es exactamente $k-1$. La identidad $Tv(r)-r(k-1)=TG(c)$ da

<a id="eq-76-02"></a>

$$
 \frac{H^+(T,k-1)-T G((k-1)/T)}{\sigma(r)T^{1/3}}
                   \ \Longrightarrow\ {\rm TW}_{\rm GUE}.
\tag{50.20 · GUE}
$$

La afirmación es uniforme en compactos interiores de direcciones cubiertas por las hipótesis y también en el umbral de la función de distribución, por [continuidad de la ley límite, Tracy y Widom, (24)](https://arxiv.org/pdf/solv-int/9901004v2#page=7) y una partición finita en cuantiles. La versión condicionada al acceso con $H$ se obtiene quitando un evento de probabilidad exponencialmente pequeña. Por [(Puente-E)](#eq-61-06) a orden arbitrario hay convergencia de momentos conjuntos de toda lista finita de evaluaciones con piso, y también en acceso al condicionar en el éxito de toda la lista. En particular si $W$ tiene la ley de [(GUE)](#eq-76-02),

<a id="eq-76-03"></a>

$$
 \begin{aligned}
 \mathbb E H^+(T,k-1)&=TG(c)+\sigma(r)T^{1/3}\mathbb E W+o_K(T^{1/3}),\\
 \operatorname{Var}H^+(T,k-1)&=\sigma(r)^2 T^{2/3}\operatorname{Var} W+o_K(T^{2/3}).
 \end{aligned}
\tag{50.21}
$$

Para $n=\lfloor cT+\tau T^{2/3}y\rfloor$, el desarrollo uniforme de la forma, usando $G''(c)=-1/v''(r)$, da

<a id="eq-76-04"></a>

$$
 \frac{T G(n/T)-Tv(r)+r n}{\sigma T^{1/3}}\longrightarrow -y^2
\tag{50.22}
$$

en compactos de $y$. Por consiguiente el centrado por la tangente da la sección parabólica y el centrado exacto $TG(n/T)$ da $\mathcal A_2(y)$. Para el redondeo $n=\lfloor cT\rfloor$ la diferencia entre $TG(c)$ y $TG(n/T)$ es acotada. Para una sucesión general $n/T\to c$ el teorema usa la dirección efectiva.

<!-- prueba/77_bibliografia.md -->

<a id="cap-77"></a>

### 51. Bibliografía y alcance de las referencias

<a id="sec-77-3"></a>

#### 51.1. Identificación del campo y de la semilla

**DOV.** Duncan Dauvergne, Janosch Ortmann y Bálint Virág. [*The directed landscape*, versión 7](https://arxiv.org/pdf/1812.00309v7). La definición del campo y de la hoja de Airy se usa con la convención del máximo. Las propiedades de las secciones, el control global y la aproximación por última pasada browniana se especifican en la verificación de la referencia y en la construcción de los tubos. El teorema 2.3 fija la ley en un punto.

**DZ.** Duncan Dauvergne y Lingfu Zhang. [*Characterization of the directed landscape from the KPZ fixed point*, versión 3](https://arxiv.org/pdf/2412.13032v3). Las secciones 2 a 4 motivan el método de intercambio de intervalos, los datos del horizonte y la estimación de separación. Aquí se demuestra la implicación necesaria en [(Unicidad-campo)](#eq-72x2-01) usando [(Paso-hoja)](#eq-72x2-26) y [(Rampas)](#eq-72x2-27).

**BSS.** Ofer Busani, Timo Seppäläinen y Evan Sorensen. [*The stationary horizon and semi-infinite geodesics in the directed landscape*, versión 8](https://arxiv.org/pdf/2203.13242v8). Del teorema 2.1 se emplea la invariancia de la componente de índice cero para [(Marginal-referencia)](#eq-73-01) y la de varias componentes para [(Horizonte-estacionario)](#eq-72x2-09). La definición D.1 da la ley de las listas y de las parejas.

**CH.** Ivan Corwin y Alan Hammond. [*Brownian Gibbs property for Airy line ensembles*, versión 2, teorema 3.1](https://arxiv.org/pdf/1108.2291v2#page=12). Al fijar la segunda línea y la altura central se obtiene la comparación por dos puentes en [(Columna)](#eq-72x2-05). La curva parabólica de difusión dos se divide por $\sqrt2$ en la normalización del teorema.

**MQR.** Konstantin Matetski, Jeremy Quastel y Daniel Remenik. [*The KPZ fixed point*, versión 3](https://arxiv.org/pdf/1701.00018v3). Se usa la convención de la sección de Airy dos en la identificación de la ley de semilla.

**Tracy y Widom.** Craig A. Tracy y Harold Widom. [*Airy Kernel and Painlevé II*, versión 2](https://arxiv.org/pdf/solv-int/9901004v2). La fórmula de la página 7 da la continuidad de la función de distribución que se emplea al uniformizar en el umbral.

<a id="sec-77-17"></a>

#### 51.2. El modelo y los antecedentes de los métodos

**Groisman, Ramírez, Saglietti y Zaninovich.** Pablo Groisman, Alejandro F. Ramírez, Santiago Saglietti y Sebastián Zaninovich. [*GUE Fluctuations Near the Axis in One-Sided Ballistic Deposition*, versión 2](https://arxiv.org/pdf/2504.15837v2#page=3). La ecuación (2) fija la dinámica en la semirrecta. El teorema 1.1, parte i, da el antecedente para una dirección que tiende a cero. Aquí se construye el núcleo a partir de los relojes en la recta entera.

**Janjigian, Rassoul-Agha y Seppäläinen.** Christopher Janjigian, Firas Rassoul-Agha y Timo Seppäläinen. [*Differentiability of the shape function in the planar corner growth model*, versión 1](https://arxiv.org/pdf/2611.33433v1). Las secciones 3 a 7 motivan el argumento geométrico de unicidad del apoyo. Las construcciones con restricciones de acceso se prueban para los relojes de OSBD.

**Gu, Quastel y Xian.** Yu Gu, Jeremy Quastel y Tianhao Xian. [*Height function covariance and point-to-line coalescence in the directed landscape*, versión 1](https://arxiv.org/pdf/2611.33444v1). La sección 2.3 motiva la integración por partes. La fórmula de las dos inserciones, los pesos de contacto y el tratamiento de las capas se derivan en el presente modelo.

<a id="rotulos"></a>

## Fórmulas por nombre

- [Abanico · 6.5](#eq-06-05)
- [Acciones · 48.53](#eq-72x2-11)
- [Actividad · 16.2](#eq-16-02)
- [Actividad-intervalo · 27.7](#eq-28-07)
- [Adelantamientos · 12.6](#eq-12-06)
- [Adj · 48.6](#eq-70-06)
- [Afín · 1.13](#eq-01-13)
- [Ahorro · 13.3](#eq-13-03)
- [Ajuste-hileras · 43.17](#eq-47-02)
- [Apoyo-medio · 16.6](#eq-16-06)
- [Área · 9.6](#eq-09-06)
- [Aristas · 15.2](#eq-15-02)
- [Atravesar · 21.7](#eq-21-07)
- [Aumentar · 15.8](#eq-15-08)
- [Balance-umbral · 8.4](#eq-08-04)
- [Banda · 7.15](#eq-07-15)
- [Barrera-corta · 20.10](#eq-20-10)
- [Barreras · 48.22](#eq-71-05)
- [BK · 1.16](#eq-01-16)
- [Bloque-umbral · 12.9](#eq-12-09)
- [Borrar · 36.1](#eq-37-01)
- [Caja-alta · 34.5](#eq-35-05)
- [Caja-relativa · 6.8](#eq-06-08)
- [Cambiar-precio · 22.2](#eq-22-02)
- [Cambio-destino · 41.3](#eq-42-03)
- [Cambio-perfil · 37.13](#eq-38-13)
- [Camino-caja · 40.13](#eq-41-13)
- [Caminos · 1.2](#eq-01-02)
- [Campo-finito · 28.8](#eq-29-08)
- [Campo-OSBD · 50.2](#eq-74-02)
- [Campo-propio · 26.1](#eq-26-01)
- [Cancelación · 3.3](#eq-03-03)
- [Candidato · 43.19](#eq-47-04)
- [Capas · 3.11](#eq-03-11)
- [Casi-empate · 34.8](#eq-35-08)
- [Celda · 22.7](#eq-22-07)
- [Celda-corta · 20.2](#eq-20-02)
- [Celda-corta · 48.59](#eq-72x2-17)
- [Celda-preliminar · 22.8](#eq-22-08)
- [Cerca · 15.12](#eq-15-12)
- [Ciclo-finito · 29.7](#eq-30-07)
- [Cinco · 50.11](#eq-75-02)
- [Cociente-tasa · 31.3](#eq-32-03)
- [Cocientes · 46.23](#eq-55-07)
- [Coeficiente-espacial · 0.2](#eq-00-02)
- [Columna · 48.47](#eq-72x2-05)
- [Comparación-relativa · 46.21](#eq-55-05)
- [Comparador-remoto · 39.5](#eq-40-05)
- [Comparar · 44.1](#eq-49-01)
- [Composición-propia · 26.5](#eq-26-05)
- [Concatenar · 31.4](#eq-32-04)
- [Concentración · 29.13](#eq-30-13)
- [Conexión · 24.2](#eq-24-02)
- [Conservación · 3.1](#eq-03-01)
- [Constante-contactos · 45.2](#eq-52-02)
- [Consulta · 14.3](#eq-14-03)
- [Contacto · 15.17](#eq-15-17)
- [Copias · 50.18](#eq-75-09)
- [Corte-extremo · 6.15](#eq-06-15)
- [Corto · 20.1](#eq-20-01)
- [Costo · 3.2](#eq-03-02)
- [Costo · 48.30](#eq-71-13)
- [Costo-cruces · 43.22](#eq-47-07)
- [Costo-empalme · 43.18](#eq-47-03)
- [Costos-breves · 37.6](#eq-38-06)
- [Covarianza-cajas · 34.7](#eq-35-07)
- [Cruce · 2.2](#eq-02-02)
- [Cruce-costoso · 20.11](#eq-20-11)
- [Cruce-único · 15.4](#eq-15-04)
- [Cruda · 8.6](#eq-08-06)
- [Cruzar-hileras · 43.13](#eq-46-03)
- [CU · 46.26](#eq-55-10)
- [Cuatro · 26.2](#eq-26-02)
- [Curvatura · 46.25](#eq-55-09)
- [Dato-pegado · 48.62](#eq-72x2-20)
- [Datos-arista · 9.3](#eq-09-03)
- [Datos-exteriores · 42.5](#eq-44-05)
- [Déficit-franja · 19.5](#eq-19-05)
- [Delgada · 13.5](#eq-13-05)
- [Derecha · 31.1](#eq-32-01)
- [Derecha-libre · 31.9](#eq-32-09)
- [Descuento · 6.3](#eq-06-03)
- [Desde-recta · 7.1](#eq-07-01)
- [Desvío · 37.9](#eq-38-09)
- [Difusivo · 16.1](#eq-16-01)
- [Doble-tiempo · 10.1](#eq-10-01)
- [Dos-actividades · 10.3](#eq-10-03)
- [Dos-cortes · 37.10](#eq-38-10)
- [Dos-entradas · 27.1](#eq-28-01)
- [Dos-horizontes · 7.4](#eq-07-04)
- [Dos-máximos · 48.64](#eq-72x2-22)
- [Dos-pesos · 16.3](#eq-16-03)
- [Dos-puntos · 47.3](#eq-61-03)
- [Dual · 1.4](#eq-01-04)
- [Duplicación · 21.1](#eq-21-01)
- [Duraciones · 15.6](#eq-15-06)
- [Empalme · 43.2](#eq-45-02)
- [Encaje · 7.7](#eq-07-07)
- [Encierro · 27.2](#eq-28-02)
- [Energía-umbral · 8.3](#eq-08-03)
- [Enlace-hija · 43.4](#eq-45-04)
- [Ensayo · 41.10](#eq-43-02)
- [Entorno · 40.2](#eq-41-02)
- [Entrada · 11.13](#eq-11-13)
- [Erosión · 5.3](#eq-05-03)
- [Error-relativo · 46.16](#eq-54-16)
- [Escala-propia · 19.11](#eq-19-11)
- [Espaciado · 41.9](#eq-43-01)
- [Est · 48.4](#eq-70-04)
- [Estabilidad · 35.1](#eq-36-01)
- [Etiqueta · 44.18](#eq-50-07)
- [Etiqueta-inicial · 44.19](#eq-50-08)
- [Exceso-total · 25.1](#eq-25-01)
- [Excursión-breve · 37.4](#eq-38-04)
- [Exterior-directo · 17.15](#eq-17-15)
- [Extinción · 8.7](#eq-08-07)
- [Flujo · 17.6](#eq-17-06)
- [Flujo-pares · 12.2](#eq-12-02)
- [Fondo · 38.7](#eq-39-07)
- [Fondo-caja · 40.1](#eq-41-01)
- [Fondo-exterior · 42.9](#eq-44-09)
- [Fondo-madre · 42.10](#eq-44-10)
- [Forma · 1.5](#eq-01-05)
- [Forma-interior · 0.1](#eq-00-01)
- [Franja · 18.3](#eq-18-03)
- [Ganador-relleno · 37.12](#eq-38-12)
- [Generador · 3.10](#eq-03-10)
- [Global · 48.7](#eq-70-07)
- [Gradiente · 7.12](#eq-07-12)
- [Grupo · 32.3](#eq-33-03)
- [GUE · 50.20](#eq-76-02)
- [Hija-marcada · 44.8](#eq-49-08)
- [Hija-total · 43.5](#eq-45-05)
- [Hijas · 42.4](#eq-44-04)
- [Horizonte · 48.49](#eq-72x2-07)
- [Horizonte-estacionario · 48.51](#eq-72x2-09)
- [Huecos · 48.13](#eq-70-13)
- [IB · 45.17](#eq-53-05)
- [Identidad-normal · 45.6](#eq-52-06)
- [Inactivo · 38.4](#eq-39-04)
- [Inmovilidad · 20.7](#eq-20-07)
- [Inserción · 1.15](#eq-01-15)
- [Intercambio · 3.13](#eq-03-13)
- [Interior · 40.3](#eq-41-03)
- [Interpolación · 47.7](#eq-61-07)
- [Interpolación-propia · 26.4](#eq-26-04)
- [Intervalo · 14.10](#eq-14-10)
- [Intervalo-nivel · 48.31](#eq-72-01)
- [Invariante-losa · 30.6](#eq-31-06)
- [Inversas · 6.25](#eq-06-25)
- [Inversión · 48.32](#eq-72-02)
- [Laterales · 7.11](#eq-07-11)
- [Lectura · 48.27](#eq-71-10)
- [Lejana · 10.10](#eq-10-10)
- [Lejos · 15.9](#eq-15-09)
- [Lista · 11.14](#eq-11-14)
- [Lista-local · 18.4](#eq-18-04)
- [Lista-normal · 45.11](#eq-52-11)
- [Lista-perfil · 45.3](#eq-52-03)
- [Lista-reflejada · 23.11](#eq-23-11)
- [Lista-separación · 33.2](#eq-34-02)
- [Llegada · 21.2](#eq-21-02)
- [Local · 7.8](#eq-07-08)
- [Local-exacto · 19.10](#eq-19-10)
- [Longitud · 2.5](#eq-02-05)
- [Losa · 48.37](#eq-72-07)
- [Losa-afín · 5.2](#eq-05-02)
- [Losa-lineal · 30.4](#eq-31-04)
- [Lugar · 48.24](#eq-71-07)
- [Marginal-referencia · 49.1](#eq-73-01)
- [Martingala · 4.4](#eq-04-04)
- [Masa · 4.3](#eq-04-03)
- [Masa-cruda · 8.9](#eq-08-09)
- [Masa-excesiva · 44.5](#eq-49-05)
- [Masas · 17.12](#eq-17-12)
- [Máximo-estricto · 9.9](#eq-09-09)
- [Media-propia · 46.4](#eq-54-04)
- [Mezcla · 27.3](#eq-28-03)
- [Mezcla-positiva · 46.14](#eq-54-14)
- [Mitad · 17.2](#eq-17-02)
- [Mixta · 17.13](#eq-17-13)
- [Moderado · 34.4](#eq-35-04)
- [Módulo-columna · 48.48](#eq-72x2-06)
- [Módulo-curvatura · 46.28](#eq-55-12)
- [Módulo-espacial · 23.10](#eq-23-10)
- [Módulo-trayecto · 32.4](#eq-33-04)
- [Módulo-varianza · 45.16](#eq-53-04)
- [Momento-franja · 19.6](#eq-19-06)
- [Momentos-E · 47.2](#eq-61-02)
- [Multiescala · 25.6](#eq-25-06)
- [Niveles · 9.12](#eq-09-12)
- [Niveles-breves · 37.7](#eq-38-07)
- [Niveles-evento · 44.10](#eq-49-10)
- [Niveles-peso · 9.13](#eq-09-13)
- [No-traslación · 20.3](#eq-20-03)
- [Olvido · 10.9](#eq-10-09)
- [Omitir · 43.20](#eq-47-05)
- [Opuestos · 48.26](#eq-71-09)
- [Orden · 11.1](#eq-11-01)
- [Orden-X · 3.16](#eq-03-16)
- [Orientación · 48.20](#eq-71-03)
- [Origen · 7.14](#eq-07-14)
- [Origen-E · 47.4](#eq-61-04)
- [Orígenes · 32.6](#eq-33-06)
- [Oscilación · 4.12](#eq-04-12)
- [Paisaje · 50.19](#eq-76-01)
- [Palabra · 33.3](#eq-34-03)
- [Palabras · 1.1](#eq-01-01)
- [Par · 48.3](#eq-70-03)
- [Pareja · 48.52](#eq-72x2-10)
- [Pares · 48.39](#eq-72-09)
- [Pasado · 11.3](#eq-11-03)
- [Pasado-acotado · 39.2](#eq-40-02)
- [Paso · 48.34](#eq-72-04)
- [Paso-hoja · 48.68](#eq-72x2-26)
- [Paso-negativo · 32.1](#eq-33-01)
- [Pasos · 34.9](#eq-35-09)
- [Perder · 30.9](#eq-31-09)
- [Pérdida-interior · 30.10](#eq-31-10)
- [Perfil · 16.7](#eq-16-07)
- [Perfil-directo · 17.14](#eq-17-14)
- [Perfil-normal · 45.13](#eq-53-01)
- [Perfil-promediado · 28.9](#eq-29-09)
- [Peso-áreas · 9.8](#eq-09-08)
- [Pieza · 24.3](#eq-24-03)
- [Piso · 13.7](#eq-13-07)
- [Piso-límite · 30.5](#eq-31-05)
- [Piso-relativo · 46.17](#eq-55-01)
- [Pocos · 29.2](#eq-30-02)
- [Poisson-cx · 3.18](#eq-03-18)
- [Porción · 44.12](#eq-50-01)
- [Potenciales · 9.1](#eq-09-01)
- [Precio-lejano · 21.9](#eq-21-09)
- [Precio-lista · 41.11](#eq-43-03)
- [Precios-rama · 41.6](#eq-42-06)
- [Premio-exterior · 42.13](#eq-44-13)
- [Premios · 38.3](#eq-39-03)
- [Presupuesto · 41.13](#eq-43-05)
- [Primera-espacial · 10.8](#eq-10-08)
- [Proximidad · 44.13](#eq-50-02)
- [Puente-E · 47.6](#eq-61-06)
- [Puentes · 23.8](#eq-23-08)
- [Puertos · 42.6](#eq-44-06)
- [Puntual · 5.1](#eq-05-01)
- [Quitar-sesgo · 44.24](#eq-51-05)
- [Radio · 19.1](#eq-19-01)
- [Radio-inclinado · 23.4](#eq-23-04)
- [Radios · 22.1](#eq-22-01)
- [Ramas · 32.5](#eq-33-05)
- [Rampas · 48.69](#eq-72x2-27)
- [Récord · 2.6](#eq-02-06)
- [Recorte-paso · 48.61](#eq-72x2-19)
- [Recta · 1.10](#eq-01-10)
- [Recuperar · 41.12](#eq-43-04)
- [Red · 2.8](#eq-02-08)
- [Reducción · 6.21](#eq-06-21)
- [Referencia-común · 43.15](#eq-46-05)
- [Reflexión · 30.3](#eq-31-03)
- [Reloj · 22.5](#eq-22-05)
- [Respuesta · 8.8](#eq-08-08)
- [Resto-X · 3.15](#eq-03-15)
- [Retirada · 17.3](#eq-17-03)
- [Retroacción · 19.7](#eq-19-07)
- [Rival · 35.2](#eq-36-02)
- [Ruido · 3.19](#eq-03-19)
- [Rutas · 9.4](#eq-09-04)
- [Salida · 48.8](#eq-70-08)
- [Salida-cercana · 37.11](#eq-38-11)
- [Salida-franja · 19.3](#eq-19-03)
- [Salida-puerto · 43.11](#eq-46-01)
- [Salto · 48.11](#eq-70-11)
- [Secantes · 12.11](#eq-12-11)
- [Separación · 12.12](#eq-12-12)
- [Separación · 48.63](#eq-72x2-21)
- [Separación-interior · 36.4](#eq-37-04)
- [Separar · 7.3](#eq-07-03)
- [Separar-filas · 15.7](#eq-15-07)
- [Sesgo · 33.1](#eq-34-01)
- [Sitio · 14.4](#eq-14-04)
- [Suavizar · 46.8](#eq-54-08)
- [Subdividir · 25.4](#eq-25-04)
- [Subir · 30.1](#eq-31-01)
- [Subtramo · 2.7](#eq-02-07)
- [Sumar-celdas · 21.4](#eq-21-04)
- [Sustitución · 28.6](#eq-29-06)
- [Tándem · 3.4](#eq-03-04)
- [Tasa · 3.6](#eq-03-06)
- [Tasa-breve · 37.2](#eq-38-02)
- [Tasa-propia · 31.2](#eq-32-02)
- [Techo · 4.6](#eq-04-06)
- [Techo-hija · 43.3](#eq-45-03)
- [Techo-medio · 43.7](#eq-45-07)
- [Techo-supuesto · 30.2](#eq-31-02)
- [Test-exterior · 44.20](#eq-51-01)
- [Testigo · 7.13](#eq-07-13)
- [Tiempos · 6.4](#eq-06-04)
- [Tira-relativa · 6.12](#eq-06-12)
- [Todos-tramos · 24.1](#eq-24-01)
- [Transición · 48.42](#eq-72-12)
- [Transición-celdas · 44.4](#eq-49-04)
- [Tránsito · 18.1](#eq-18-01)
- [Tránsito-propio · 22.6](#eq-22-06)
- [Transporte · 28.2](#eq-29-02)
- [Triángulo · 29.3](#eq-30-03)
- [Trozo · 48.15](#eq-70-15)
- [Trozo-breve · 38.1](#eq-39-01)
- [Tubos · 48.5](#eq-70-05)
- [TV · 48.16](#eq-70-16)
- [Últimos-niveles · 15.14](#eq-15-14)
- [Unicidad-campo · 48.43](#eq-72x2-01)
- [Unidad · 17.9](#eq-17-09)
- [Unidades · 47.1](#eq-61-01)
- [Unidades-KPZ · 0.3](#eq-00-03)
- [Unión-hijas · 44.9](#eq-49-09)
- [Valor-medio · 43.10](#eq-45-10)
- [Var-tiempo · 10.6](#eq-10-06)
- [Variación-relativa · 6.13](#eq-06-13)
- [Varianza-asintótica · 45.15](#eq-53-03)
- [Varianza-semilla · 31.11](#eq-32-11)
- [Vecino · 22.3](#eq-22-03)
- [Vecinos · 8.5](#eq-08-05)
- [Velocidad · 6.1](#eq-06-01)
- [Ventana · 6.2](#eq-06-02)
- [Ventanas · 28.5](#eq-29-05)
- [Viaje · 13.6](#eq-13-06)
- [Volumen · 41.4](#eq-42-04)
- [Zona · 33.4](#eq-34-04)
