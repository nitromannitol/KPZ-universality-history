<a id="inicio"></a>
# OSBD a densidad fija

<!-- verde | Resumen ejecutivo | Universalidad KPZ en direcciones interiores | normaltexto -->

> Cada llegada deposita una partícula en una fila. Los caminos que acumulan más llegadas describen a la vez la altura de una semilla, sus fluctuaciones y el campo límite en la escala de KPZ.

![Cada punto representa una llegada en una muestra finita de deposición balística unilateral. Se eligió un camino óptimo desde la semilla a cada fila. El camino destacado termina en la fila 17.](figuras/trayectorias.png)

<a id="balance"></a>
# Qué se verificó y qué falta

<!-- verde | Resultados principales | SÍNTESIS  /  [[fecha_mayusculas]] | ampliado -->

> La auditoría de la deposición balística unilateral (OSBD) reconstruyó desde los relojes la convergencia al paisaje dirigido para toda dirección interior y la ley de la altura de una semilla.

## La altura de una semilla

Con relojes ordinarios y desplazamiento $n=k-1$, la [transición](#identifica) desde una sola espiga da, uniformemente para $c=n/T$ en compactos interiores de $(0,1)$,

$$
\boxed{\frac{H^+(T,n)-Tg(c)}{\sigma(c)T^{1/3}}
      \ \Longrightarrow\ {\rm TW}_{\rm GUE}.}
$$

La altura $H^+$ vale cero sin acceso. La función $g$ da el crecimiento macroscópico y $\sigma(c)$ abrevia la [escala](#escalas) en $\rho=-g'(c)$. La convergencia a la ley de Tracy y Widom del ensamble gaussiano unitario es uniforme en el umbral. Convergen los momentos de todo orden fijo. Para $\xi$ de esa ley,

$$
\frac{\operatorname{Var}H^+(T,n)}{T^{2/3}}=\sigma(c)^2\operatorname{Var}\xi+o(1).
$$

## El alcance de la universalidad KPZ

Para varias entradas en los mismos relojes, el [campo interpolado](#campo) converge al **paisaje dirigido**. En compactos interiores hay tasa de potencia tanto para la distancia de Wasserstein de cada orden finito como para las probabilidades de rectángulos mixtos sin límite de dimensión.

## Dos rutas a la misma conclusión

La primera concede la [cota bilateral de curvatura](#ruta), abreviada (CU). La segunda la deduce de la dinámica. Antes de usarla, la [varianza de semilla](#presion) ya tiene orden $B_T^2$ en la [escala propia](#forma). Después se obtiene el orden $T^{2/3}$.

Sin (CU), la [comparación de masas de contacto](#contactos) lleva al límite browniano del perfil ordinario en III.101. Los errores relativos sumables de III.102 dan una segunda derivada continua y positiva.

**Clave.** Dictamen interno favorable para el campo y la semilla. Agentes de IA reconstruyeron las pruebas y cuestionaron sus premisas. Falta el arbitraje externo. Las [aplicaciones](#entradas) y [leyes locales](#alturas) tienen hipótesis y revisiones propias.

**Lectura.** H08, J47–J49, J57, J64, AC1–AC2, AC3 y A08–A09 · A10 para la semilla · Q0, Q1, Q59B y Q63–Q65.

<a id="guia"></a>
# Guía de lectura

<!-- verde | Navegación | RECORRIDOS  /  CADA TÍTULO ABRE SU PÁGINA | normaltexto -->

> Para una primera lectura se sugieren las páginas 2, 6, 8 y 29. Cada título y su número de página enlazan con la sección.

## El modelo y sus predicciones

- [Resultados verificados y preguntas pendientes](#balance)
- [La regla de crecimiento y la ley de muestreo](#modelo)
- [La forma, las escalas y el centrado](#escalas)
- [El teorema del campo en cuatro variables](#campo)
- [Semilla, plano, equilibrio y semirrecta](#entradas)

## Cómo se organiza la demostración

- [Auditoría y mapa de dependencias](#ruta)
- [Las nueve notas de partida](#notas)
- [El primer desacuerdo como criterio de presión](#vacio)
- [Las aristas estrictas y el último logaritmo](#arista)
- [Varianza de equilibrio, casi máximos y límite browniano](#contactos)
- [La escala que se obtiene sin curvatura previa](#forma)
- [Comparación relativa y curvatura positiva](#curvatura)
- [Varianza de semilla y orden de las presiones](#presion)
- [Cómo se identifica el paisaje dirigido](#identifica)

## Qué permite estudiar el límite

- [La geometría de los óptimos](#geometria)
- [Errores cuantitativos para alturas y barreras](#tasas)
- [Acoplamientos en todas las escalas y extremos](#extremos)
- [El horizonte estacionario y las cuatro esperas](#horizonte)
- [La ventana condicionada en presencia](#ventana)
- [El retorno de Palm y la derivada del equilibrio](#palm)
- [Una partícula de segunda clase](#unidad)
- [Los dos órdenes de un choque](#choque)
- [Frecuencias y raíces de las brechas](#marcas)
- [Puentes de equilibrio y cancelación de fases](#local)
- [Alturas exactas, campo condicionado y varios destinos](#alturas)
- [Masas en filas vecinas y tiempo local de la semilla](#ocupacion)

## Estado del programa y publicación

- [Tiempo local en equilibrio y último destino accesible](#agenda)
- [Seis posibles artículos y sus fuentes](#fuentes)

<a id="modelo"></a>
# Una marca cambia una altura

<!-- verde | El modelo | CONVENCIONES  /  RELOJES Y CAMINOS | normaltexto -->

> Cada fila entera lleva un proceso de Poisson de tasa uno. Los relojes son independientes. Cuando suena el de la fila $i$, cambia sólo esa altura.

$$
\boxed{h_i\ \longleftarrow\ 1+\max\{h_{i-1},h_i\}.}
$$

![La altura de la fila activa pasa de 2 a 5. El gradiente disminuye en tres unidades y el siguiente aumenta en la misma cantidad.](figuras/actualizacion.png)

Con $\eta_i=h_{i-1}-h_i$ y $f(u)=1+u^+$, la actualización equivale a enviar $f(\eta_i)$ unidades de $\eta_i$ a $\eta_{i+1}$. Tanto $f(u)$ como $u-f(u)$ son crecientes en sentido amplio. Por eso el mismo reloj conserva el orden entre dos configuraciones de gradientes.

## Qué se maximiza

El camino espera entre marcas. Cuando suena el reloj de una fila, cobra una unidad si permanece en ella o si avanza hasta ella desde la fila anterior. Sea $H_{s,t}(i,j)$ el mayor número de cobros entre las filas $i,j$ en el intervalo temporal $(s,t]$. Para una entrada inicial $a_i$,

$$
h_j(t)=\sup_i\{a_i+H_{s,t}(i,j)\}.
$$

La semilla tiene $a_0=0$ y $a_i=-\infty$ fuera de cero. Escribimos $H(T,n)=H_{0,T}(0,n)$. Una conexión inviable vale $-\infty$ en los máximos y aporta cero a $e^{bH}$ para $b>0$. Para momentos e interpolación usamos la versión finita $H^+$.

## Qué significa observar en equilibrio

La ley $\mu_\rho$ es la de gradientes estacionarios en la recta, de densidad espacial determinista $\rho$ y primer momento finito. La observación ordinaria fija un sitio y un tiempo. Para comparar pendientes se usan los mismos relojes del pasado y del futuro. Elegir una unidad de diferencia produce [otra ley](#palm).

**Lectura.** Nota A, §§2–5, en particular (Can), (Cola) y (Lind) · Tomo III, cap. 60.

<a id="escalas"></a>
# Pendiente, dirección y centrado

<!-- verde | El modelo | NORMALIZACIÓN  /  UNIDADES DE ALTURA Y POSICIÓN | normaltexto -->

> La pendiente $\rho$ especifica la entrada afín $h_i(0)=-\rho i$. La dirección $c$ mide filas recorridas por unidad de tiempo. La relación entre ambas determina el centro y las dos escalas.

Sea $W_T(\rho)$ la altura en cero para esa entrada y $v(\rho)=\lim_{T\to\infty}\mathbb E W_T(\rho)/T$. En equilibrio $v(\rho)=\mathbb E_{\mu_\rho} f(\eta_0)$. En el intervalo interior de pendientes $I_*=(-\infty,r_*)$, la dualidad y la ausencia de caras afines dan, sin (CU),

$$
g(c)=\min_r\{v(r)-cr\},\qquad \rho=-g'(c),\qquad c=v'(\rho).
$$

Por la [identificación browniana](#contactos), $\chi(\rho)$ es el límite de $\operatorname{Var}_{\mu_\rho}(h_0-h_n)/n$. Con todos los coeficientes evaluados en $\rho$, las unidades de altura y posición son

$$
\boxed{\sigma^3=\frac{\chi^2v''}{2},\qquad \tau=\frac{2\sigma^2}{\chi},
       \qquad \frac{\chi\tau}{\sigma^2}=2,\quad \frac{\tau^2}{2\sigma v''}=1.}
$$

## La diferencia que deja un cambio de centro

Para $j=cT+\tau T^{2/3}y+O(1)$ con $y$ acotado, el desarrollo de la forma y la identidad $g''(c)=-1/v''(\rho)$ dan

$$
\frac{Tg(j/T)-\{Tv(\rho)-\rho j\}}{\sigma T^{1/3}}=-y^2+o(1).
$$

![El origen de la parábola corresponde a la dirección de referencia. La tangente es el cero de la altura centrada.](figuras/centrado.png)

**Clave.** Si sólo se sabe $n\sim cT$, se evalúa la forma en $n/T$. Congelar $c$ puede alterar el límite incluso después de restar el término lineal.

**Lectura.** Tomo III, caps. 60 y 102–103 · Tomo II, cap. 31 · Tomo IV, cap. 108.

<a id="campo"></a>
# El campo en cuatro variables

<!-- verde | El teorema central | LÍMITE KPZ  /  TOPOLOGÍA Y UNIFORMIDAD | normaltexto -->

> Se fija un compacto $K$ de pendientes interiores. Se comprueban los siguientes insumos en una ampliación compacta de $K$.

## Insumos de la identificación

Se usan $v\in C^2$, $0<v'<1$, $v''>0$ y la [identificación browniana](#contactos) (IB) para pendientes móviles, con $\chi$ continua y positiva. En equilibrio ordinario independiente de los relojes futuros, pongamos $Y_i(t)=h_i(t)+\rho i-tv(\rho)$ y $c=v'(\rho)$. Para $w\ge0$ y $1\le p<\infty$,

$$
\|Y_j(0)-Y_i(0)\|_p\le C_p\sqrt{|j-i|},\qquad
\|Y_{i+\lfloor cw\rfloor}(w)-Y_i(0)\|_p\le C_p(1+w)^{1/3}.
$$

## Un ambiente para todas las parejas

Para cada sucesión determinista $\rho=\rho_T\in K$ se evalúan $c,v,\sigma,\tau$ en esa pendiente. Se toman $x,y\in\mathbb R$, $s<t$ y las filas

$$
i=\lfloor cTs+\tau T^{2/3}x\rfloor,\qquad
j=\lfloor cTt+\tau T^{2/3}y\rfloor.
$$

En una malla diádica de paso $\delta\in[T^{-1/10},2T^{-1/10})$ se interpolan de forma multilineal los valores

$$
\boxed{ A_T(x,s;y,t)=
\frac{H^+_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v}{\sigma T^{1/3}}.}
$$

La interpolación $\widetilde A_T$ converge en ley a $\mathcal L$, con la topología uniforme en compactos de $s<t$, uniformemente en $K$. Por K09, la norma $L^p$ del supremo de $|A_T-\widetilde A_T|$ en cada compacto es $O(T^{-1/40})$. El acceso simultáneo falla con probabilidad $\le C e^{-aT}$.

El paisaje dirigido $\mathcal L$ es continuo, tiene restricciones independientes en franjas temporales de interiores disjuntos y para $s<u<t$ satisface

$$
\mathcal L(x,s;y,t)=
\sup_z\{\mathcal L(x,s;z,u)+\mathcal L(z,u;y,t)\}.
$$

La [identificación](#identifica) da $\mathcal L(0,0;y,1)\stackrel{\rm ley}=\mathcal A_2(y)-y^2$, con $\mathcal A_2$ estacionario de Airy de tipo 2. En $y=0$ y $c=n/T$ se recupera la [ley de la semilla](#balance).

**Barreras mixtas.** En una losa común, sumar $h$ a las alturas cuesta $O(|h|)$ en variación total (LV11). En cualquier compacto, agrupar por losa y signo acota linealmente la probabilidad de que el máximo de excesos caiga en una franja. Con la [tasa del campo](#tasas) $W_p\le CT^{-\rho_p}$, LV15 da error $O(T^{-p\rho_p/(p+1)})$ en rectángulos de cualquier dimensión, sin separación mínima.

**Lectura.** U01–U04, K01–K10, A08–A09 y AC3 · Q56–Q63 y Q172–Q175 · II, 31–32, y III, 103.

<a id="entradas"></a>
# Tres entradas, tres leyes

<!-- verde | El teorema central | CONSECUENCIAS  /  DATOS INICIALES | normaltexto -->

> La semilla fija un origen. Para un perfil hay que recortar los orígenes lejanos con una probabilidad de error que tienda a cero. D01–D06 verifican ese paso para las clases indicadas.

Tras quitar la pendiente y pasar a las unidades del paisaje, un perfil límite $a$ evoluciona mediante

$$
U_t(y)=\sup_x\{a(x)+\mathcal L(x,0;y,t)\}.
$$

A tiempo uno y en $y=0$ se obtienen las siguientes leyes. La entrada aleatoria se toma independiente de los relojes futuros y el paisaje se observa desde el tiempo cero en adelante. El browniano bilateral estándar $B$ está anclado en cero y tiene ramas independientes.

| Inicio en OSBD | Perfil en el límite | Ley de la altura normalizada |
|---|---|---|
| Semilla en cero | Sólo el origen es admisible | Tracy–Widom GUE |
| Afín de pendiente $\rho$ | $a=0$ en la recta | Distribución $F_{\rm GOE}(4^{1/3}z)$ en el umbral $z$ |
| Equilibrio $\mu_\rho$ | $a(x)=\sqrt2 B(x)$ | Baik–Rains |

La fila de observación es $\lfloor cT\rfloor$ con $c=v'(\rho)$. Se resta $Tv(\rho)-\rho\lfloor cT\rfloor$ y se divide por $\sigma T^{1/3}$. Para la entrada de equilibrio se ancla en cero la altura inicial del origen.

## La semirrecta introduce una transición

Si el plano horizontal empieza en la fila cero, sólo compiten $i\ge0$. Sea $\rho=-g'(n/T)$ en un compacto interior. Si $\rho T^{1/3}\to-\infty$, persiste el límite de semilla. En la ventana crítica, con $\rho\tau T^{1/3}/\sigma\to\lambda$ finito, centro $Tg(n/T)$ y divisor $\sigma T^{1/3}$, el límite es

$$
\sup_{z\ge0}\{\lambda z+\mathcal L(z,0;0,1)\}.
$$

D08 identifica la ley anterior con la de $\mathcal A_{2\to1}(a)-\min(0,a)^2+a^2$ para $a=\lambda/2$. El perfil de Airy de transición se obtiene por cizalla del paisaje.

**Clave.** Si $0$ es interior y $\rho T^{1/3}\to+\infty$, se recupera el plano completo con centro $Tv(0)$ y escala $\sigma(0)T^{1/3}$. Sobre ese rayo hay independencia límite en tiempos positivos distintos y falla el ajuste continuo. El signo de $r_*=\sup I_*$ sigue abierto.

**Lectura.** Auditoría, D01–D06 y D08. Los casos D07 y D09 requieren el precio cero interior · Cap. Q118.

<a id="ruta"></a>
# El orden lógico de las pruebas

<!-- azul | La demostración | MAPA  /  DÓNDE SE USA LA CURVATURA | normaltexto -->

> El tomo III construye las unidades propias sin presuponer la curvatura. El núcleo de la auditoría permite omitir la deducción de las secantes cuando se supone (CU).

![El orden de las presiones ya se conoce en las escalas propias. La identificación del paisaje prescinde del coeficiente exacto.](figuras/dependencias.png)

## La ruta condicionada

En un intervalo abierto con $0<v'<1$, (CU) exige para cada compacto interior $K$ constantes $\kappa,\Gamma>0$ tales que para $r,s\in K$ distintos,

$$
\kappa\le\frac{v'(s)-v'(r)}{s-r}\le\Gamma.
$$

S07 da las [dos cotas de momentos](#campo). Con (IB), UC3 recupera el segundo orden por comparación aditiva a tiempo $n^{3/2}$. AC3 conserva la compacidad del núcleo. AC1–AC2 usan UC2 y otra prueba de compacidad.

## La vía independiente

Sin (CU) se verificaron la compacidad en [unidades propias](#forma) y el [orden de las presiones](#presion). En equilibrio ordinario con desempate inferior, dos destinos a distancia $n$ tienen orígenes distintos a edad $T\ge1$ con probabilidad de orden $\min(1,n/R_T)$ (III.92). De la [factorización](#contactos) de III.100 se pasa a (IB) y a la [curvatura](#curvatura).

**Clave.** La monografía registra [[filas]] implicaciones y [[aristas]] dependencias. Hay [[verificadas]] verificadas bajo sus hipótesis, [[condicionales]] condicionales, [[refutadas]] extensiones refutadas y [[pendiente_en_texto]].

**Lectura.** Monografía, [[paginas]] páginas · [[fecha]], [[hora]] de Santiago · S07, Y01–Y06 y A08–A09.

<a id="notas"></a>
# Por qué cambió la estrategia

<!-- azul | La demostración | ANTECEDENTES  /  NOTAS A–I | normaltexto -->

> La presión mide cuánto pesan los premios altos. Su exceso sobre el crecimiento medio permite controlar fluctuaciones. La dificultad principal era ganar una potencia del parámetro exponencial cerca de cero.

Para $b>0$, la presión afín y su exceso son

$$
P(b,\rho)=\lim_{T\to\infty}\frac1T\log\mathbb E e^{bW_T(\rho)},
\qquad \Delta_b(\rho)=P(b,\rho)-bv(\rho).
$$

## Lo que se conserva de las primeras rutas

| Notas | Resultado y lección |
|---|---|
| **A · B** | Dualidad, equilibrios ordenados, dinámica por filas y cota $0\le\Delta_b\le Cb^2$. La salida de una fila recuerda las llegadas anteriores. |
| **C · D** | Se conserva la comparación de horizontes de C. D refuta las cotas uniformes bajo inclinaciones pequeñas que requería la vía de cumulantes de B y C. |
| **E · F** | Bajo condiciones geométricas se gana un logaritmo en la cota cuadrática. Con (CU), F convierte el problema en concentración de sumas de equilibrio. |
| **G · H** | G compara réplicas y obtiene bajo (CU) algún $2<p_0<3$. KG0 verifica los insumos de compacidad de KG1–KG2. H distingue los criterios puntual y uniforme para dos futuros de una entrada común. |
| **I** | Dos pendientes en un solo ambiente convierten la estimación en una pregunta sobre la longitud de un intervalo sin discrepancias. |

## La obstrucción es concreta

En la nota D se pondera el equilibrio por $\exp(-\sum_i z_i\eta_i)$ y se normaliza. Para ciertos campos $z$ de soporte finito y variación total pequeña, la covarianza entre el gradiente en cero y la suma en un intervalo distante permanece separada de cero. El campo puede cambiar con la distancia. Se pierde la uniformidad requerida en (CI), (CPo) y (C1). Las estimaciones a campo cero conservan su utilidad. Esa distinción motiva volver a dos equilibrios ordinarios sin alterar el peso de cada configuración.

**Clave.** El resultado (TWAcc) de la nota I identifica la ley del número de líneas accesibles. La altura máxima que se cobra tiene su propia prueba, en el [tomo II](#identifica).

**Lectura.** A, §§2–5 · B, §§1–2 · C, §§2–5 · D, §§4–6 · E (SC) · F (EspP) · G (Pol) · H (PF) · I (Vacio).

<a id="vacio"></a>
# Cuánto dura una coincidencia

<!-- azul | La demostración | OBJETIVO 1  /  UN CRITERIO BAJO CURVATURA | normaltexto -->

> Si aumenta la pendiente en $\delta>0$, ¿cuán lejos hay que mirar para advertir el cambio? El reto es controlar intervalos largos desde un origen ordinario, que tiene más probabilidad de caer en ellos.

Con los dos equilibrios acoplados por los mismos relojes, ponemos

$$
L_i=\eta_i^{\rho+\delta}-\eta_i^\rho\ge0,\qquad
\mathbb E L_i=\delta,\qquad J_\delta=\inf\{j\ge1:L_j>0\}.
$$

## La equivalencia que fijó la escala

Bajo (CU), para $2<p\le3$ y $\gamma=(p+1)/(p-1)$, las tres propiedades siguientes son equivalentes si se piden localmente uniformes en la pendiente.

$$
\begin{aligned}
\Delta_b(\rho)=O(b^p)
&\ \Longleftrightarrow\ \delta^\gamma J_\delta
      \text{ forma una familia ajustada}\\
&\ \Longleftrightarrow\ \mathbb P(J_\delta>n)\le C e^{-d n\delta^\gamma}.
\end{aligned}
$$

En el sentido directo se comparan sumas de gradientes de longitud $n$. Cuando coinciden, una de ellas se aparta de su media en al menos $n\delta/2$. Se aplica la concentración marginal de la nota F en un compacto ampliado.

## La implicación difícil

Si fallara la cota de presión, se seleccionan pendientes móviles y escalas en que $m=\Delta_b/b^p\to\infty$. Para una altura $B=1/b$ y una duración $t=1/\Delta_b$, se toman $R=\sqrt{tB}$ y $\delta=\lambda B/R$ con $\lambda>0$ pequeño y fijo.

La prueba del apéndice del Objetivo 1 combina una excursión de la semilla con una cota para la ocurrencia disjunta de dos premios altos. Así fuerza con probabilidad positiva uniforme el encuentro de óptimos de las dos pendientes hacia destinos separados por una fracción fija de $R$. Intercambiar las colas en el encuentro y usar el orden obliga a que coincidan todos los gradientes intermedios. Pero $\delta^\gamma R=\lambda^\gamma m^{1/(p-1)}\to\infty$, lo que contradice el ajuste.

## Por qué hacía falta alcanzar el extremo

La etapa preliminar del Objetivo 1 obtiene $p=11/4$, que corresponde a $\gamma=15/7$. Aun con todos los exponentes $p<3$, las constantes podrían divergir. El paso crítico exige un argumento uniforme para $\gamma=2$.

**Clave.** La auditoría recuperó sin (CU) ni presión la cola exponencial de exponente $\gamma=2$, también para la [espera ordinaria](#forma) en una fila. Se usaron cotas de Bernstein para sumas de gradientes y corrientes, tomando el pasado infinito a $n$ fijo.

**Lectura.** Nota I, §§10 y 13, (Vacio) y (TiempoV) · Objetivo 1, apéndice, §§1–5 · Auditoría, P01–P02 y B01–B07.

<a id="arista"></a>
# Cómo se eliminó el logaritmo

<!-- azul | La demostración | OBJETIVO 1  /  INSERTAR Y MOVER DOS MARCAS | normaltexto -->

> Para ver una discrepancia basta controlar una suma de gradientes con pesos triangulares. El problema se reduce a acotar una covarianza de la actividad local, sin perder ningún factor que crezca con el tamaño.

En equilibrio ordinario, sean $S_m=h_0-h_m$ y $C_m=\operatorname{Cov}(f(\eta_0),S_m)$. Al comparar dos órdenes de inserción aparece el peso de contacto $I_{0,m}$. Se integra en sitio, tiempo y fondo ordinario previo a las inserciones. La corrección de medio salto da sin (CU)

$$
 M_m=\int I_{0,m}\,d\lambda=C_m+\tfrac12\mathbb E f(\eta_0)^2
     =\tfrac{v(\rho)}2+D_m,\qquad 0\le D_m\le C_K.
$$

## Dónde puede ser positiva la contribución

Para $m=n$, sea $B_i^a$ el premio desde $i$ en un corte pasado hasta $a$ a tiempo cero. Sólo contribuyen aristas con ventaja estricta en orden,

$$
 B_i^0+B_{i+1}^n>B_i^n+B_{i+1}^0 .
$$

![Esquema del corte entre el pasado de dos filas vecinas y los premios que fijan los relojes futuros.](figuras/arista.png)

## Por qué la integral queda acotada

En cada nivel entero de la diferencia de premios, la persistencia de máximos a ambos lados fuerza un rival disjunto del camino de referencia durante media franja.

Para el rival lejano se eleva la intensidad fuera de las cajas visitadas. Para el cercano, la asociación de Poisson permite comparar con una banda fija. En la vía original se usa la potencia $11/4$ del §83. Contar los aumentos da $\sup_n C_n<\infty$.

Bajo (CU), la comparación con el gradiente da varianza $O(n)$ para la suma triangular. Chebyshev da $C/(n\delta^2)$ para el vacío y el [criterio anterior](#vacio) lleva a la cota cúbica.

**Límite de la comparación.** Con tiempos finales distintos la diferencia de premios puede tomar los valores $+\infty,2,+\infty$ en filas sucesivas. Se refutó su monotonía global (M48r). Basta el cruce único en el sentido utilizado (M48).

**Lectura.** Objetivo 1, §§8–9, 79–84 · Auditoría, C01–C06 y P08–P10, con las hipótesis de cada vía.

<a id="contactos"></a>
# Del contacto al perfil browniano

<!-- azul | La demostración | EQUILIBRIO  /  VARIANZA, CASI MÁXIMOS Y FACTORIZACIÓN | minitexto -->

> Ponderar por el área de contacto sesga el entorno de la bifurcación. Al retirar ese sesgo se obtiene el perfil browniano en la ley ordinaria.

## La varianza en equilibrio ordinario

La suma mixta retiene el borde $-C_n$. Con $c=v'(\rho)$, las [masas de contacto](#arista) y el [exponente](#forma) $\Theta<1/2$, B15 da en compactos interiores

$$
 c\,\frac{\operatorname{Var}S_n}{n}=\frac2n\sum_{m=1}^n M_m+O(n^{-d}\log^e(2+n)),
 \quad d=\frac{1-2\Theta}{3-\Theta},\quad e=\frac{1-\Theta}{3-\Theta}.
$$

Bajo (CU), $d=1/8$ y $e=1/4$. Para $p\ge2$ fijo y $f_i$ deterministas de constante Lipschitz uno, la suma centrada de $f_i(\eta_i)$ tiene norma $p$ a lo sumo $C_p\sqrt{n\log(2+n)}$.

## Dos pruebas de la escasez de casi máximos

Sea $X$ cualquier límite del perfil ordinario interpolado $(h_i-h_0+\rho_n i)/\sqrt n$ en $i/n$, con $\rho_n\to\rho$ interior. Para cada $N>0$, sea $M=\max_{[0,N+1]}X$. Con probabilidad al menos $1/11$, para todo $h\ge0$ a lo sumo $148e^h$ celdas unitarias enteras tocan $\{X\ge M-h\}$ en ese intervalo.

**Malla finita (C13).** En el ciclo de tres centros, si se solapan los soportes extremos se anula el otro factor. Si se separan bastan menores de orden dos. El signo general de orden tres es falso (C12r).

**Vía continua (C18).** Se extrae una densidad de contacto $\mathcal K$ respecto de Lebesgue en las posiciones y la ley del perfil. Para casi toda terna $x<y<z$ y casi todo perfil,

$$
\mathcal K(x,y)+\mathcal K(y,z)-\mathcal K(x,z)\ge v(\rho)/2.
$$

La raíz cúbica de $\mathcal K$ tiene momento exponencial. En posiciones fijas se usan promedios.

## La factorización antes de la identificación browniana (IB)

Sea $\Phi$ Lipschitz acotada de una lista fija de diferencias de alturas centradas a tiempo cero en filas deterministas de radio $Am$, divididas por $\sqrt m$. Para $m\le m'\le2m$ y la misma pendiente en un compacto interior, J47 y J49 dan, con esperanza ordinaria,

$$
 |M_m-M_{m'}|+
 \left|\int I_{0,m}\Phi\,d\lambda-M_m\,\mathbb E\Phi\right|
 \le C\exp\{-a(\log m)^{1/5}\}.
$$

J46 integra las listas completas. Condicionar en el fracaso puede alterar su ley (J46r). J85 mejora el error a $C m^{-\epsilon}$ con algún $\epsilon>0$. Basta la tasa anterior. La suma diádica de J51 y el transporte puntual de J89–J90 identifican el browniano bilateral de III.101 con varianza por unidad $\chi=2\lim_m M_m/c$ continua y positiva.

**Lectura.** B08–B15, C07–C18, Y07–Y22, J01–J50, J51–J57 y J80–J90 · Caps. Q52–Q53 y Q105–Q107.

<a id="forma"></a>
# La escala antes de la curvatura

<!-- azul | La demostración | TOMO III  /  RUTA INDEPENDIENTE | minitexto -->

> Elegir un tiempo de orden $B^3$ para una altura $B$ anticiparía el comportamiento de la velocidad. Se puede calibrar el tiempo sin esa hipótesis.

## La dirección y la pendiente se determinan mutuamente

El control de cruces con ambos tiempos variables da una sola pendiente de apoyo por dirección interior. Se adapta una idea de Janjigian, Rassoul-Agha y Seppäläinen. El orden convexo entre la corriente de equilibrio y una Poisson de igual media excluye caras afines. Así $v'$ y $-g'$ son continuas, estrictamente crecientes e inversas.

En el tándem de filas el signo de la comparación requiere que el destino posterior esté a la izquierda o en la misma fila (F23). Se refutó la extensión a destinos invertidos (F23r).

## El tamaño de las fluctuaciones ordinarias

El intercambio de inserciones a dos tiempos y el conteo de aristas estrictas dan, para cada $q\ge1$ finito, uniformemente en compactos interiores,

$$
\left\|\max_{0\le j\le n}|S_j-\rho j|\right\|_q\le C_q\sqrt n,
\qquad \|J_\delta\|_q+\|\mathcal T_\delta\|_q\le C_q\delta^{-2}.
$$

Aquí $\mathcal T_\delta$ es la espera ordinaria al próximo envío discrepante en una fila fija. Mientras los incrementos coinciden, alguna suma se aparta de su media al menos la mitad de la diferencia de medias. Se verificó $\liminf_n\operatorname{Var}S_n/n\ge v/c$. J56 y J65 dan $\lim_n\operatorname{Var}S_n/n=\chi>v/c$.

## La duplicación del incremento de velocidad

Sean $w_h=v'(\rho+h)-v'(\rho-h)$, $B=1/h$ y $R=B^2$. Si $w_{2h}/w_h$ divergiera, tomando $T=R/\sqrt{w_hw_{2h}}$ se tendría $Tw_h=o(R)$. En esas franjas cortas el tránsito centrado cuesta $o(B)$ en primera norma. Los cruces sucesivos de pares de barreras penalizan las trayectorias que parten lejos del origen.

Al probar la cota para todos los orígenes con entradas ordinarias de pendientes $\rho\pm3h$ y sumar las medias, se cancela el redondeo del destino. Resulta $hT w_{2h}\le CB$, imposible porque $hT w_{2h}/B=\sqrt{w_{2h}/w_h}$. Así, localmente,

$$
\boxed{w_{2h}\le C w_h,\qquad t_\rho(B)=B^2/w_{1/B}.}
$$

Definimos $T=t_\rho(B_T)$ y $R_T=B_T^2$. Para ciertos $0<\theta\le\Theta<1/2$ y $T\ge s$ grandes,

$$
d(T/s)^\theta\le B_T/B_s\le C(T/s)^\Theta.
$$

Con (CU) se toma $\theta=\Theta=1/3$. Incluso sin (CU) se verificaron ajuste en cuatro variables y composición de todo límite. S31 da un módulo temporal para toda potencia menor que $\min(\theta,1/3)$. S32–S35 verifican aparte la vía de III.82. T07 identifica el campo en unidades propias.

**Lectura.** Tomo III, caps. 53–87 y 93 · Auditoría, F01–F32, M01–M59, X01–X16 y S01–S35.

<a id="curvatura"></a>
# Cómo se deduce la curvatura

<!-- azul | La demostración | TOMO III  /  LA COMPARACIÓN RELATIVA | normaltexto -->

> Antes de (CU), un error aditivo permitiría que ambas diferencias segundas se anularan. J62 compara sus cocientes y obtiene un error sumable en escalas diádicas.

Para $r_*=\lim_{c\uparrow1}(-g'(c))$, admitiendo $+\infty$, las funciones $v'$ y $-g'$ son inversas crecientes entre $I_*=(-\infty,r_*)$ y $(0,1)$. Se fija un compacto $K\Subset I_*$. Escribamos

$$
D_h^2v(r)=\frac{v(r+h)+v(r-h)-2v(r)}{h^2}.
$$

## Un mismo máximo para varios pasos

Se usa una altura $B=\sqrt n$, un paso auxiliar $H=1/B$ y el tiempo $t_r(B)$ de la página anterior. La media exacta de una entrada estacionaria de pendiente $r+Hz$ expresa el exceso normalizado de $v$ mediante el máximo de un premio de semilla y un perfil con deriva.

Con la tasa de (IB) de J55 en distancia acotada Lipschitz se reemplazan las entradas por un mismo browniano con derivas distintas. Separando una pendiente gaussiana independiente del resto del perfil, se obtiene una función convexa suavizada $f$. Su segunda derivada es una convolución $f''=G*\mu$ de una densidad gaussiana con una medida positiva.

## Una comparación que se puede sumar

La positividad permite comparar los núcleos gaussianos por cocientes. El control de $w_h$ da un piso para absorber el error de aproximación. En efecto, la convexidad y la comparabilidad de incrementos vecinos permiten escribir

$$
D_h^2v(r)=\frac1{h^2}\int_0^h w_u(r)\,du\asymp\frac{w_h(r)}{h}.
$$

Para $H$ mayor que los pasos de interés, el mismo $f''(0)$ permite comparar los pasos entre $h/2$ y $h$. Para $h$ pequeño, J62 obtiene

$$
\sup_{r\in K,\ h/2\le s\le h}
 \big|\log D_s^2v(r)-\log D_h^2v(r)\big|
       \le C_K\exp\{-d_K(\log(1/h))^{1/5}\}.
$$

La serie de los errores diádicos converge. El límite de los logaritmos es finito y continuo. Al exponenciar y sumar secantes en cada intervalo, J63–J64 dan

$$
\boxed{v\in C^2(I_*),\qquad 0<\inf_K v''\le\sup_K v''<\infty,
\qquad g''(v'(r))=-1/v''(r).}
$$

Q13 da otro criterio local. Para $c=v'(r)=n/T$, (CU) equivale a que $Tg(c)-\mathbb E H^+(T,n)\asymp T^{1/3}$ en compactos. La ruta anterior evita suponer esa estimación.

**Lectura.** Tomo III, 101–103, (MezclaPositiva), (PisoRelativo) y (Cociente) · J59–J64, UC1–UC3 y Q13.

<a id="presion"></a>
# Semilla y orden de las presiones

<!-- azul | La demostración | TOMOS I, III Y IV  /  DESVIACIONES A LA DERECHA | normaltexto -->

> Sin (CU) se conoce el orden de la varianza de semilla y de ambas presiones centradas. El coeficiente cúbico se obtiene por dos vías sin GUE. El campo se identifica sin utilizar ese coeficiente.

## Una pareja de extremos prescrita

Con las [unidades propias](#forma) de $\rho$, sean $c=v'(\rho)$ y $v=v(\rho)$. Fijemos $D\ge1$ y $|n-cT|\le D R_T$. Para $B_T\le x\le a_0T$ con $a_0>0$ pequeño, definamos $b$ por $x=T w_{1/b}(\rho)/b$ y $N_T(x)=x/b$. Para relojes ordinarios, H08 da uniformemente en compactos interiores de pendientes

$$
\boxed{\begin{aligned}
 e^{-C N_T(x)}&\le \mathbb P\{H(T,n)+\rho n-Tv\ge x\}\le e^{-d N_T(x)},\\
 \operatorname{Var}H^+(T,n)&\asymp_D B_T^2 .
\end{aligned}}
$$

La [escasez de casi máximos](#contactos) y la mezcla dan una ganancia para un avance determinista. Se concatenan éxitos y se corrige todo el desvío en una franja independiente. La media del máximo libre y los puentes en segunda norma permiten quitar el prefactor superior. Dos copias independientes dan el piso de varianza. Sin acceso se usa $-\infty$ en la cola y cero en la varianza. Con (CU) la varianza tiene orden $T^{2/3}$.

## Qué da la dualidad

Para $\lambda>0$ y $n/T\to c$, la presión puntual $L_c(\lambda)=\lim T^{-1}\log\mathbb E e^{\lambda H(T,n)}$ es el mínimo en $r$ de $P(\lambda,r)-\lambda cr$. Sin acceso el peso puntual es cero incluso a parámetro cero. El supremo inverso incluye velocidades mayores que uno. Para $\lambda$ pequeño, todo minimizador está a distancia $O(\lambda)$ de $\rho$ y, uniformemente en compactos interiores,

$$
 d\lambda^2w_\lambda(\rho)\le L_c(\lambda)-\lambda g(c)
 \le P(\lambda,\rho)-\lambda v\le C\lambda^2w_\lambda(\rho).
$$

## El coeficiente y el contraste posterior a GUE

Q20–Q21 dan para ambos excesos el coeficiente $\chi^2/48$ en escala $\lambda^2 w_\lambda$. Q22–Q23, incluida la vía directa por E, dan en escala cúbica $\chi^2v''/24=\sigma^3/12$ con la [normalización del campo](#escalas).

Con (CU), GUE para direcciones móviles, escala continua positiva, techo de presión y puentes, Q06–Q12 recuperan el coeficiente y dan, para $c=n/T$ y $1\ll x\ll T^{2/3}$,

$$
\log\mathbb P\{H(T,n)-Tg(c)\ge \sigma xT^{1/3}\}
      =-\big(4/3+o(1)\big)x^{3/2}.
$$

**Lectura.** Auditoría, H01–H08 y Q01–Q12, Q20–Q24 · A, §11.3, y E, §10 · I.23, III.91 y 103, IV.109–113.

<a id="identifica"></a>
# Cómo se reconoce el paisaje

<!-- azul | La demostración | TOMO II  /  IDENTIFICACIÓN DEL CAMPO | normaltexto -->

> Conocida la ley de cada salida, falta reconstruir la dependencia entre las salidas del mismo ambiente.

## Datos de una franja de tiempo

Cada límite hereda composición, traslaciones e independencia en franjas de interiores disjuntos. Una entrada browniana de varianza dos conserva los incrementos en ley. Con deriva $2u$, $|u|\le1$, la corriente media a duración uno vale $u^2$.

Para la corriente sin deriva bastan tubos de radio $D$ salvo error $O(D^{-p})$ por destino para cada $p>0$. En tubos disjuntos se observan relojes independientes.

Al suavizar los incrementos en los huecos se comparan masas por itinerario sin dividir por la probabilidad de una elección excepcional.

## De una entrada a la ley de toda la hoja

En la losa se leen entrada y salida en sentidos opuestos. Se integra la altura global frente a Lebesgue para conservar la deriva.

![Se sustituye una franja por vez. La comparación controla las observaciones a ambos lados de la franja que cambia.](figuras/franjas.png)

Con cuatro traslaciones independientes de las barreras se paga $O(\delta^{6/5})$ por losa. Tras sumar se retiran las traslaciones. La igualdad de medidas de pares da la identidad adjunta y las transiciones desde espigas.

**Prueba directa.** Se pegan los incrementos activos del horizonte estacionario. La incompatibilidad cuesta $O_\gamma(\ell^{0.9})$. Con el centro fijado se compara la prueba decreciente de contacto con dos puentes libres (O92). Se cancela el término lineal y queda $O_\gamma(\ell^{1.89})$ por paso de duración $\ell^{3/2}$. Se retira la última franja y se concentran las entradas con rampas. Esta vía evita O91. LX6 obtiene el horizonte por colas brownianas.

**Operadores.** LX27 compara dos respuestas con la de la entrada máxima. Prueba el teorema 1.3 de Dauvergne y Zhang con la ley de (6) y el dominio corregido en O99. LX29 lo aplica a OSBD. O98 cuestiona un paso de la prueba del teorema 1.1, ajena a esta vía.

**Lectura.** L18–L25, R08–R09, LU1–LU7 y Q59B · L01–L16 y R01–R07 · Q179–Q185.

<a id="geometria"></a>
# Qué ocurre con los caminos

<!-- verde | Geometría y tasas | TOMO II Y AUDITORÍA  /  GEODÉSICAS Y DIRECCIONES | normaltexto -->

> Dos caminos pueden empatar en la red. Hay que precisar cuándo se comparan óptimos con extremos fijos, familias que llegan del pasado infinito o trayectorias en direcciones distintas.

## Extremos deterministas

Para una lista finita de pares de extremos deterministas en unidades del paisaje, cualquier selección medible de caminos óptimos converge, conjuntamente con el campo, a las geodésicas correspondientes. Se resta el desplazamiento característico y se divide la posición por $\tau T^{2/3}$.

La igualdad de composición en tiempos racionales y la unicidad casi segura para extremos fijos implican que dos selecciones se acercan en norma uniforme en un mismo ambiente. El tomo V trata también competidores de déficit pequeño.

**En el paisaje.** Para ventanas deterministas de radios $h\ge0$, $v\ge1$ y duración uno, la probabilidad de $m\ge2$ geodésicas disjuntas en tiempos interiores es $\le C_m(v\sqrt h)^{m(m-1)/2}$. Pueden coincidir en los extremos. A $m$ fijo, LK5 y LK6 ordenan las brechas de líneas vecinas en una palabra reducida. Para $m=3$ se recupera LT8.

## Qué pasa en una dirección de salto

Los potenciales de Busemann registran diferencias de premios desde orígenes que se alejan hacia el pasado. Una geodésica está calibrada por un potencial si cada tramo suyo cobra la diferencia de ese potencial entre las puntas.

En una pendiente de salto hay dos familias, una para cada versión lateral. Cada geodésica que llega desde el pasado en esa dirección pertenece a una sola. Dentro de una familia, dos caminos se encuentran a antigüedades arbitrariamente grandes, incluso con desempates distintos. Caminos de familias distintas permanecen separados en todo el pasado suficientemente lejano. Se excluyen las geodésicas biinfinitas con alguna dirección de acumulación interior.

## Cuándo aparece independencia

Para una lista finita de marcos con interceptos espaciales $a_T^i$ y velocidades $c_T^i$ deterministas, los límites del campo y su horizonte estacionario son copias independientes si para todo par $i\ne j$

$$
\boxed{\frac{|a_T^i-a_T^j|}{T^{2/3}}+T^{1/3}|c_T^i-c_T^j|\longrightarrow\infty.}
$$

Aquí las pendientes centrales están en un compacto interior. Fuera de los posibles tiempos de cruce, se pueden usar tubos disjuntos de relojes. La continuidad y la composición permiten recuperar los intervalos restantes.

**Lectura.** II, 32 y 41–48, (Geodesica), (SinBi) y (Separacion) · V, 126 · Q156–Q160 y Q164–Q165.

<a id="tasas"></a>
# La precisión depende de la pregunta

<!-- verde | Geometría y tasas | TOMOS IV–VI Y AUDITORÍA  /  TASAS Y BARRERAS | normaltexto -->

> Una semilla admite barreras de cualquier dimensión. Para todo el campo se usan pruebas Lipschitz en listas crecientes.

## Una sección a tiempo fijo

Sea $m$ un entero a distancia acotada de $cT$, $y_j=(j-m)/(\tau T^{2/3})$ y $Z_j=(H(T,j)+\rho j-Tv)/(\sigma T^{1/3})$. En la ventana $|y_j|\le\nu(\log T)^{1/3}$, para constantes $\nu,a>0$,

$$
\sup_g\left|\mathbb P(Z_j\le g_j\ \forall j)
-\mathbb P(\mathcal A_2(y_j)-y_j^2\le g_j\ \forall j)\right|\le CT^{-a}.
$$

Se remuestrea la primera curva de Airy y se duplica el tramo. LG8 da la potencia para la semilla y GUE con centro exacto.

## Tasas de los tomos IV a VI

| Observación | Cota del error | Técnica que permite el paso |
|---|---|---|
| Varianza por sitio y perfil de equilibrio | $O(n^{-a})$ en varianza y en distancia acotada Lipschitz a radio fijo | Reiniciar las bifurcaciones y comparar densidades de contacto. |
| Número fijo de semillas, un tiempo | $O(T^{-\kappa})$ en barreras en un compacto | Eliminar puntos auxiliares por diferencias finitas. |
| Dato general, tiempos separados | $Ce^{-d(\log T)^{1/10}}$ | Limitar las consultas a intervalos cercanos al máximo. |
| Barrera en espacio y tiempo | $Ce^{-d(\log T)^{1/40}}$ | Reemplazar franjas y retirar la malla con un módulo de continuidad. |

El dato tiene techo lineal y un ancla controlada. Las dos últimas filas se aplican en compactos de tiempos positivos y admiten el equilibrio ordinario.

**Comparación directa.** LF6 compara masas sin usar la ley límite de OSBD. O90 exige parámetros auxiliares independientes. Para una lista fija de espigas, LE6 da $W_p\le C_p/\sqrt{\log T}$ en la curva. LE9 mejora los rectángulos de dimensión fija y LZ11 da una potencia para matrices fijas con varios orígenes.

**Campo interpolado.** En la norma uniforme de cada compacto, LM12 y LC4 dan una potencia inversa de $\log\log T$, y LY8 una de $\log T$ usando LT4. LW9 y LW11 dan $W_p\le CT^{-\rho_p}$, $\rho_p>0$. Cada monomio fija a lo sumo tres consultas. La variación cuesta $\ell^{1.5057}$ antes de prefactores, frente a $\ell^{-3/2}$ pasos. LW9 parte de un origen y usa LF7 y LF8 para cancelar el extremo inverso y aproximar los gráficos. LW11 usa LF6 y LG8. LX21 conserva la tasa mediante dos huecos en líneas invertidas y marcas locales de los máximos.

**Lectura.** IV–VI · Q136–Q140, Q143–Q171 y Q179–Q183 · LT9 para V.119 e IX.188.

<a id="extremos"></a>
# Un mismo ambiente en toda escala

<!-- verde | Geometría y tasas | TOMO VII  /  APROXIMACIONES FUERTES | normaltexto -->

> Una ley límite a cada tiempo no permite seguir los récords de una realización. Para estudiar extremos se construye un acoplamiento válido simultáneamente en todos los tamaños grandes.

## Un paisaje para todos los tiempos

Fijada una pendiente interior, sean $S_T=\exp\{\xi(\log T)^{1/40}\}$ para $\xi>0$ pequeño y $\mathcal K_M$ la región con las cuatro coordenadas acotadas por $M$ en valor absoluto y $t-s\ge1/M$. Casi seguramente, para todo $T$ real suficientemente grande,

$$
\sup_{\mathcal K_{S_T}}
\left|A_T(x,s;y,t)-T^{-1/3}
\mathcal L(T^{2/3}x,Ts;T^{2/3}y,Tt)\right|\le S_T^{-4}.
$$

Se acoplan franjas exteriores disjuntas y se estima el precio de cruzar el intervalo central. La construcción depende de la pendiente. Las constantes se eligen uniformes en compactos interiores.

Otra construcción acopla el perfil inicial ordinario con un browniano bilateral, con error uniforme hasta distancia $n$ de orden $n^{1/2-a}$ para algún $a>0$. Se conservan las observaciones más lejanas al comparar intervalos sucesivos.

## Extremos sobre la característica

Sea $Y(t)$ la altura en $\lfloor ct\rfloor$ con centro $tv-\rho\lfloor ct\rfloor$ y divisor $\sigma t^{1/3}$. Para el plano se usa la entrada afín y para el equilibrio se resta la altura inicial en cero. Casi seguramente se obtienen las constantes siguientes.

| Entrada | $\limsup Y(t)/(\log\log t)^{2/3}$ | $\liminf Y(t)/(\log\log t)^{1/3}$ |
|---|---|---|
| Semilla | $(3/4)^{2/3}$ | $-12^{1/3}$ |
| Plano | $(3/4)^{2/3}$ | $-6^{1/3}$ |
| Equilibrio | $(3/2)^{2/3}$ | $-12^{1/3}$ |

Si se multiplica por $b\ge0$ el perfil inicial centrado del equilibrio antes de restituir la pendiente, el límite superior es $(3\sqrt{1+3b^4}/4)^{2/3}$. El inferior vale $-12^{1/3}$ para todo $b>0$. En $b=0$ aparece la constante del plano.

Las dos colas del paisaje y un recuento de visitas en tiempo logarítmico fijan los extremos. Con amplitud inicial $q(\log\log t)^{-1/4}$ la profundidad del mínimo interpola entre $6^{1/3}$ y $12^{1/3}$. Sigue abierta la existencia de un límite ordinario del costo de barrera en el interior de esa transición.

**Lectura.** Tomo VII, caps. 147–162, (PaisajeFuerte), y caps. 163–168, (RayoFuerte).

<a id="horizonte"></a>
# Una brecha, cuatro esperas

<!-- verde | Equilibrios acoplados | TOMOS II Y VIII  /  OBSERVACIÓN ORDINARIA | normaltexto -->

> Los cambios de pendiente de orden $T^{-1/3}$ producen un proceso conjunto de perfiles brownianos acoplados. El horizonte estacionario retiene los intervalos en que dos de esos perfiles tienen los mismos incrementos.

En las unidades del paisaje, la pendiente $\rho_\xi=\rho-2\sigma\xi/(\tau T^{1/3})$ da un browniano bilateral de varianza dos y deriva $2\xi$. El signo invierte el orden de las pendientes. Se obtiene convergencia del proceso en el índice con la topología $J_1$ de Skorokhod, que permite alinear los instantes de salto.

## Por qué aparece una misma variable

Para pendientes $\rho,\rho+\delta$, se miden a tiempo cero las distancias a los sitios discrepantes más próximos. $J^L$ cuenta el sitio cero como primer sitio y $J^R=J_\delta$ empieza en uno. En la fila cero, $\mathcal T^+$ y $\mathcal T^-$ miden el tiempo hasta el próximo envío discrepante y desde el anterior. Si $N=2\chi/\delta^2$,

$$
\boxed{\frac{(J^L,J^R,c\mathcal T^+,c\mathcal T^-)}{N}
  \ \Longrightarrow\ Z^2(U,1-U,U,1-U),}
$$

con $Z$ normal estándar y $U$ uniforme en $[0,1]$, independientes. La longitud espacial exacta es $J^L+J^R-1$. La discrepancia a la izquierda es la que llega después a la fila observada. El error de sustituir $c\mathcal T^+/N$ por $J^L/N$ es $O(N^{-1/3+\epsilon})$ en cada norma $L^p$ fija, con $0<\epsilon<1/3$.

![Interpretación de las fracciones límite. Los puntos representan sitios con discrepancia y el trazo vertical señala el sitio de observación.](figuras/esperas.png)

## Qué exige la coincidencia exacta

La convergencia uniforme de alturas puede ocultar una diferencia entera. Se acotan los saltos de masa muy pequeña y el exceso de saltos sobre uno. A tamaño fijo se emparejan las listas visibles en ventanas deterministas. En todas las escalas a la vez se comparan los soportes con tolerancia.

**Lectura.** Tomo II, caps. 33–34 y 41–42 · Tomo VIII, caps. 169–187, (ParejaDoble) y (EsperaConTasa).

<a id="ventana"></a>
# Cuando la ventana está ocupada

<!-- verde | Equilibrios acoplados | TOMO IX  /  CONDICIONAR UN SUCESO RARO | normaltexto -->

> Observamos los sitios $(0,n]$ a tiempo cero y la fila $n$ durante $(0,n/c]$. La ventana está ocupada si hay al menos una discrepancia. La estimación conserva precisión incluso si la presencia es muy improbable.

Sea $l=\delta\sqrt{n/(2\chi)}$, $0<l\le A$, y $S_0(x)=\mathbb P(UZ^2>x)$ con las variables de la [brecha ordinaria](#horizonte). Para algún $d>0$, en ambos cortes,

$$
\mathbb P(\text{presencia})=
1-S_0(l^2)+O_A\!\left(l\,e^{-d(\log(2+n))^{1/40}}\right).
$$

![Curva teórica como función de la separación normalizada. La tangente determina el equivalente cuando $l$ tiende a cero.](figuras/ocupacion.png)

El error conserva el factor $l$. Se logra aislando una discrepancia en el pasado y comparando con perfiles de pendientes más separadas. Si $n\to\infty$ y $\delta\sqrt n\to0$, la presencia tiene probabilidad equivalente a $2\delta\sqrt{n/(\pi\chi)}$.

## Qué se ve después de condicionar

En ese último régimen, las fracciones de espera inicial, lapso del primer al último evento y espera final convergen a una terna

$$
(X,Y,Z_0)\sim\operatorname{Dirichlet}(1/2,1/2,1/2).
$$

Las brechas interiores ordenadas y divididas por el lapso convergen a una partición de Poisson–Dirichlet $\operatorname{PD}(1/2,1/2)$ independiente de la terna. Es la lista de longitudes de excursiones de un puente browniano. En el límite, espacio y tiempo comparten esa partición e intercambian las esperas de los extremos. La convergencia de las listas vale en $\ell^p$ para $p>1/2$. La masa del bloque dividida por $\sqrt{2\chi n}$ y luego por $\sqrt Y$ tiene ley límite de Rayleigh independiente de la terna.

**Lectura.** Tomo IX, caps. 188–202, (TiempoRelativo), (ExtremosVisibles) e (IntervalosOSBD).

<a id="palm"></a>
# Desde dónde se mira la discrepancia

<!-- verde | Equilibrios acoplados | TOMOS IX Y X  /  LEYES DE PALM Y RESPUESTA | normaltexto -->

> Una espera desde un instante ordinario, el retorno desde un evento y el entorno de una unidad transportada responden a tres preguntas distintas.

## Un evento y su intervalo de retorno

Sea $G$ la distancia al siguiente punto bajo Palm por punto. En el espacio se condiciona en un sitio ocupado. En el tiempo se elige un envío discrepante típico, contando una vez cada marca aunque transporte varias unidades. Con intensidad temporal $p_t$ y media de Palm $\mathbb E_t^\circ$,

$$
\mathbb P(\mathcal T^+>u)=p_t\,\mathbb E_t^\circ(G-u)^+,\qquad
\mathbb E\mathcal T^+=\frac{\mathbb E_t^\circ G^2}{2\mathbb E_t^\circ G}.
$$

Es un recuento por longitudes. No requiere renovación. Para cada corte $\iota=s,t$, con intensidad física $p_\iota$, se obtiene $p_\iota/\delta\to\lambda_\iota(\rho)>0$. Si $d_s=1$ y $d_t=c$, en las unidades físicas de cada corte,

$$
\frac{p_\iota}{\delta}\mathbb E_\iota^\circ\sqrt G
 =\sqrt{\frac{d_\iota}{\pi\chi}}\log(1/\delta)+C_{\rho,\iota}+o(1).
$$

La transformada de Mellin separa el término constante microscópico de la contribución de los intervalos largos.

## La respuesta a una perturbación de pendiente

Para $I=(\rho,\rho+\delta]$ se pondera la ley conjunta por $L_0/\delta$ y se marca una de las $L_0$ unidades uniformemente. La ley resultante $\Pi_I$ converge a $\Pi_\rho$ en cada bloque de radio $n$, incluidos los dos perfiles y el número de unidad. La distancia en variación total es a lo sumo $C\min\{1,(\delta\sqrt n)^\gamma\}$ para algún $\gamma>0$.

En un intervalo $A$ de $n$ gradientes, la ley ordinaria es diferenciable en variación total y la norma de la derivada tiene orden $\sqrt n$. Si $T_i$ traslada la unidad marcada a $i$ y $Z_A$ es la masa de la diferencia en $A$, para todo test acotado $F$ sobre el bloque,

$$
\frac{d}{d\rho}\mathbb E_{\mu_\rho} F=
 \sum_{i\in A}\mathbb E_{\Pi_\rho}
 \left[\frac{F(\eta^+)-F(\eta^-)}{Z_A}\circ T_i\right].
$$

Dividir por $Z_A$ evita contar varias veces la misma respuesta. La derivada es de marginales finitas. La ley sobre la recta entera distingue las densidades por la media espacial casi segura.

**Lectura.** Objetivo 1, §§2 y 84 · Tomo IX, caps. 203–204 · Tomo X, caps. 205–217.

<a id="unidad"></a>
# Seguir una sola unidad

<!-- verde | Dinámica de la discrepancia | TOMO X  /  PARTÍCULA DE SEGUNDA CLASE | normaltexto -->

> La ley de una unidad típica permite aislarla y retirar todas las demás. Así se construye un entorno que permanece estacionario cuando se observa desde la partícula en movimiento.

Con la [ley por unidad](#palm), sea $k$ su número en el sitio cero. Tomamos como fondo $\xi$ el gradiente alto a la izquierda y el bajo a la derecha. En cero se usa $\eta^-_0+k-1$. Al añadir una unidad en cero y evolucionar en los mismos relojes,

$$
\boxed{\xi^{\rm arriba}(t)=\xi(t)+\mathbf e_{X(t)}.}
$$

![Ejemplo con gradientes positivos. Se destaca en cobre la segunda de cuatro unidades en el sitio cero. Las barras del segundo dibujo representan el fondo y la unidad adicional.](figuras/unidad.png)

Cuando suena el reloj de su sitio, la unidad avanza si el gradiente de fondo allí es no negativo. En el límite de separación nula la velocidad media es $c=v'(\rho)$. La ley del entorno se obtiene mediante el marcado, por lo que no cabe sustituirla por $\mu_\rho$.

## La interfaz que se obtiene al reescalar

Con la ley infinitesimal $\Pi_\rho$ hay convergencia funcional de

$$
\frac{X(Tt)-cTt}{\tau T^{2/3}}\ \Longrightarrow\ \mathcal I_0(t).
$$

El proceso límite es continuo, tiene incrementos estacionarios y ley no gaussiana. En cada semieje se suman un browniano estándar y un proceso de Bessel de dimensión tres independientes. Se usan dos copias independientes de esa entrada, ancladas en cero, y un paisaje futuro independiente.

La posición $\mathcal I_0(t)$ es el único punto donde empatan los máximos que llegan de ambas mitades. El control de los casi empates permite pasar de las alturas a la trayectoria, uniformemente en intervalos de tiempo compactos.

**Lectura.** Tomo X, caps. 218–228, (UnaUnidad), (SegundaClase) y (LeyEntera).

<a id="choque"></a>
# Un choque en dos escalas

<!-- verde | Dinámica de la discrepancia | TOMO XI  /  FLUCTUACIONES GAUSSIANAS Y KPZ | normaltexto -->

> Para $\rho_-<\rho_+$, la unidad típica viaja a la velocidad secante $b=(v_+-v_-)/\delta$, con $\delta=\rho_+-\rho_-$. El producto $R=\delta^3 T$ distingue la ventana de competencia del choque difusivo.

Usamos $v_\pm=v(\rho_\pm)$, $c_\pm=v'(\rho_\pm)$ y la misma convención para $\chi,\sigma$. Con $R$ acotado se centra la posición a velocidad $v'((\rho_++\rho_-)/2)$. La interfaz del paisaje describe la posición y el precio común de las dos ramas. El parámetro de deriva es $\delta\tau T^{1/3}/(2\sigma)$, evaluado en la pendiente media.

![En el marco que se mueve con el choque, las dos características llegan desde lados opuestos. Esquema de la geometría macroscópica.](figuras/choque.png)

## Primer orden para $R\to\infty$

Los orígenes característicos están en $(b-c_\pm)T$. Se acoplan los valores de entrada con dos brownianos independientes de varianza por tiempo $\chi_\pm |c_\pm-b|$. Su diferencia aproxima $\delta(X(T)-bT)$ y su semisuma aproxima la altura centrada. El error en cada norma $L^p$ fija es $o(\sqrt{\delta T})$. A separación fija,

$$
\lim_{T\to\infty}\frac{\operatorname{Var}X(T)}{T}
 =\frac{\chi_+(c_+-b)+\chi_-(b-c_-)}{\delta^2}.
$$

## Segundo orden después del descuento

Sean $V=\delta(X-bT)$ e $Y=h^-_{X}(T)+\bar\rho X-\bar vT$, con $X=X(T)$ y barras para las medias aritméticas. Se usa la altura de pendiente menor anclada inicialmente en cero. A cada combinación $Y\pm V/2$ se resta el valor inicial centrado **efectivo** de su propia rama en el origen correspondiente.

Dividiendo por $\sigma_\pm T^{1/3}$ se obtienen dos leyes de Baik–Rains independientes, también independientes del límite gaussiano. Dentro de una ventana temporal de ancho $T^{2/3}/\delta$ se conserva la misma sección de corriente para cada signo. Las ventanas separadas macroscópicamente dan copias independientes en el límite.

**Lectura.** Tomo XI, caps. 229–239, (ChoqueCritico), (Difusion) y (SegundoChoque).

<a id="marcas"></a>
# Del recuento a la masa transportada

<!-- cobre | Resultados posteriores | DESPUÉS DEL TOMO XI  /  OBSERVACIONES LOCALES | normaltexto -->

> En una ventana ocupada, contar sitios o eventos una sola vez da un resultado distinto de contar unidades. Se puede medir esa diferencia incluso si la ocupación es muy improbable.

Tomamos los sitios $(0,N]$ a tiempo cero y el intervalo $(0,N/c]$ de la fila $N$. Medimos el tiempo en unidades de longitud multiplicándolo por $c$. Sean $Z_N$ la masa del corte y $0<\delta\sqrt N\le A$. La ley se condiciona en $Z_N>0$.

## Una ley de grandes números dentro de la ventana

Se aplica en cada unidad el mismo test determinista acotado en módulo por uno, de radio $1\le n\le N$. Sea $F(y)$ la suma hasta $y$ después de centrar cada observación por la media de una unidad típica del corte. Para todo $1\le p<\infty$ y algún $\kappa_p>0$,

$$
\boxed{\left\|\frac{1}{\sqrt N}\sup_{0\le y\le N}|F(y)|
 \right\|_{L^p(\cdot\mid Z_N>0)}\le C_{A,p}(n/N)^{\kappa_p}.}
$$

El supremo cubre todos los prefijos de la ventana. El test se fija antes de observarla. Los reinicios conservan las leyes condicionadas, y la localización protege el factor de presencia al trasladar el experimento a las unidades.

En particular, la cuenta sin multiplicidades se aproxima por la masa multiplicada por $\lambda_s(\rho)$ en espacio y por $\lambda_t(\rho)/c$ en tiempo. Las funciones $\lambda_\iota$ son las [intensidades infinitesimales](#palm).

## La contribución local al sumar raíces

Sean $V_j^N$ las longitudes de las brechas interiores divididas por $N$ y $M_{\iota,N}=Z_N/\sqrt{2\chi N}$. En el acoplamiento con la partición límite se obtiene

$$
 \sum_j\sqrt{V_j^N}-\frac{M_{\iota,N}}{\sqrt{2\pi}}\log N
   =T_l(1/2)+\sqrt{2\chi}\,M k_\iota(\rho)+o_{L^1}(1).
$$

Aquí $l=\delta\sqrt{N/(2\chi)}$, $M$ es la masa normalizada en la referencia continua y $T_l(1/2)$ es el término aleatorio común de la partición. Al restar los cortes, este último se cancela. La diferencia de las constantes locales $k_\iota$ queda multiplicada por la misma masa. El resultado vale en primera media y permite condicionar por presencia en cualquiera de los dos cortes.

Al reemplazar la raíz por la potencia $z$ y descontar la contribución local de cada lista, se aproxima una misma función analítica en $\Re z>1/2-\zeta$, para cierto $\zeta>0$. El control incluye cada derivada fija en compactos.

**Lectura.** Caps. 240–251, (PromedioUnidad), (PorPunto), (CuentaCentrada) y (RaicesCentradas) · Marcas §§1–5.

<a id="local"></a>
# Puentes de equilibrio en la red

<!-- cobre | Resultados posteriores | SERIE LOCAL  /  LA MALLA DE ALTURAS | normaltexto -->

> Un límite continuo de la altura reescalada describe intervalos de ancho macroscópico. Una probabilidad puntual exige además controlar oscilaciones hasta el borde del intervalo de frecuencias de la red.

## Sumas espaciales y puentes de equilibrio

Bajo (CU), para el equilibrio ordinario y $S_n=h_0-h_n$, la inversión de Fourier da, con algún $\gamma>0$ localmente uniforme,

$$
\boxed{\sup_{k\in\mathbb Z}
 \left|\sqrt n\,\mathbb P(S_n=k)
 -\frac{e^{-(k-\rho n)^2/(2\chi n)}}{\sqrt{2\pi\chi}}\right|\le C n^{-\gamma}.}
$$

La versión conjunta admite un número fijo de bloques consecutivos, cada uno de longitud entre $dn$ y $Cn$ con $d>0$. Una prueba acotada Lipschitz del perfil puede conservarse dentro de la esperanza. Al condicionar en sumas prescritas con desviaciones de orden $\sqrt n$, aparecen puentes brownianos independientes entre las alturas fijadas y ramas exteriores libres.

El error anterior es absoluto en todos los enteros. La división para obtener la ley condicionada requiere una probabilidad de referencia suficiente. Se admite una ventana creciente con desviaciones hasta $c_1\sqrt{n\log n}$ para $c_1$ pequeño.

## La dificultad adicional para un premio

Para un máximo $M$ entre ventanas características, con precios aditivos separados en los extremos e independientes de los relojes, se controla la media de la fase. Con $Q=|\theta|T^{1/3}\ge1$, $|\theta|\le\pi$ y radio a lo sumo $Q^\alpha T^{2/3}$, para cada $0<a<1$ existe $\alpha>0$ tal que

$$
\big|\mathbb E[e^{\mathrm i\theta M}\mathbf1_{\{M>-\infty\}}]\big|
 \le C_a Q^{-a}.
$$

Se renuevan por separado franjas de relojes. Dado el fondo inicial, las renovaciones son independientes. Las medias condicionales de las fases pueden depender entre sí. Se obtiene un producto de cancelaciones comparando los máximos en cuadrados de dos renovaciones.

El exponente $a<1$ no permite integrar el módulo. Al localizar juntos el fallo del reemplazo y la cercanía al precio se gana $O(Q^{-d})$ con $1<d<2$. La inversión cuesta un factor $Q$. Los errores $Q^{1-d}$ se suman por bandas diádicas. En la última, junto a $\pm\pi$, la inversión en un átomo usa un residuo común módulo uno para todos los premios finitos.

Con precios reales en ventanas de radio $O(T^{2/3})$, redondear cada dato por separado modifica el máximo en menos de dos unidades. La inversión da $\sup_z\mathbb P(M\in[z,z+h])\le C(1+h)T^{-1/3}$ para $h\ge0$, sin pedir un residuo común al problema original.

**Lectura.** Caps. 252–262, (Fourier), (Enteros), (PuenteLocal), (ErrorLocal) e (IntervaloLineal) · Local §§1–4.

<a id="alturas"></a>
# La ley del campo a una altura exacta

<!-- cobre | Resultados posteriores | SERIE LOCAL  /  ALTURAS ENTERAS Y CONDICIONAMIENTO | normaltexto -->

> La ley en una altura entera y la ley de las trayectorias al imponerla requieren controles a escalas distintas.

## Las tres leyes puntuales

Bajo (CU), tomemos $m=cT+O(1)$ entero, $s_T=\sigma T^{1/3}$ y $x_k=(k+\rho m-Tv)/s_T$. Con entrada independiente de los relojes futuros, sea $N_T$ la altura en $m$ y $f$ la densidad de la [ley correspondiente](#entradas). Para la semilla se usa $H^+$, para el plano entero se admite $|h_i(0)+\rho i|\le C_0$ y en equilibrio se resta $h_0(0)$. Para algún $\kappa>0$,

$$
\boxed{\sup_{k\in\mathbb Z}
 \left|s_T\,\mathbb P(N_T=k)-f(x_k)\right|\le C T^{-\kappa}.}
$$

Si $X$ tiene esa densidad, la ley de $N_T$ dista en variación total $O(T^{-\kappa'})$ de la de $Tv-\rho m+s_TX$ redondeada al entero más cercano, para algún $\kappa'>0$.

## La geodésica condicionada

El vector $V_T$ reúne el [campo interpolado](#campo), la entrada centrada y el camino óptimo con desempate medible en unidades del paisaje. La topología es uniforme en compactos. Con entrada extensa se exige $s\ge0$. Para la semilla se omite la entrada y se admite el campo a ambos lados de cero.

Sea $V$ el límite y $X$ la altura límite en $(0,1)$. La desintegración $\mathbb P(V\in dv,X\in dx)=\Pi_x(dv)\,dx$ tiene una versión Hölder de masa $f(x)$. Contra funciones de módulo y constante Lipschitz a lo sumo uno, la inversión ponderada da

$$
\sup_{k\in\mathbb Z}\left\|s_T\,\mathbb P(V_T\in\cdot,N_T=k)-\Pi_{x_k}\right\|_{\rm BL}
\le C e^{-d(\log T)^{1/40}}.
$$

Si $f(x_k)\ge a>0$ se puede dividir. Para una referencia fija y $x_k\to x$ con $f(x)>0$ se obtiene $\Pi_x/f(x)$. El ganador es único en **cada** nivel de densidad positiva.

## Varios destinos separados

En un compacto, para $q$ consultas con destinos separados en espacio o tiempo por $\Delta>0$, la cota vale para el vector de premios $H^+$ con factor $s_T^q$, el [centrado por par](#campo) y sólo el campo como observación. Para dividir se exige densidad conjunta $\ge a>0$. En la sección Airy, la masa normalizada y la variación total frente al redondeo admiten error de potencia.

**Alturas en un bosque.** Si los pares de tiempos forman un bosque, LV25 da densidad de Gevrey $13/3$ incluso dadas las formas. O96 limita la extensión a ciclos. Para $k$ aristas y alturas equivariantes 1-Lipschitz, LV27 da convergencia de la masa por volumen del cubo de lado $r$ en OSBD interpolado a la densidad límite en el centro si $r\to0$ y $rT^{p\rho_p/(p+k)}\to\infty$.

**Lectura.** Caps. 263–270 y Q176–Q178 · (LocalKPZ), (PuenteKPZ), (PuenteVector).

<a id="ocupacion"></a>
# Cuántas filas visitan un nivel

<!-- cobre | Resultados posteriores | SERIE LOCAL  /  DESTINOS CERCANOS Y OCUPACIÓN | normaltexto -->

> Incluso a una fila de distancia, la cota para las alturas exactas conserva el factor de cada hueco. Esto permite sumar las visitas a un nivel móvil.

## Una cota sin separación macroscópica

Bajo (CU), con relojes ordinarios y pendiente en un compacto interior, sea $B=T^{1/3}$. Para $m,L$ fijos se toman $N_a=H^+_{0,T}(i_a,j_a)$ con $|j_a-i_a-cT|\le LB^2$, $j_1<\cdots<j_m$ y $j_m-j_1\le LB^2$. Uniformemente en los enteros,

$$
\boxed{\mathbb P\{N_a=k_a\ \forall a\}\le
\frac{C}{B}\prod_{a=2}^m(j_a-j_{a-1})^{-1/2}.}
$$

Se admiten copias independientes de relojes combinadas por regiones deterministas.

**Dos reservas.** Se agrega el destino más alejado de los elegidos y se reservan dos intervalos consecutivos por consulta activa. Las excepciones se cubren por fallos de un solo intervalo de una partición finita. Queda otro libre para acotar la masa. Los caminos anteriores evitan los tubos posteriores y se integra en orden inverso.

## El tiempo local de la semilla

Sean $b=\sigma B$, $w=\tau B^2$, $j(y)=\lfloor cT+wy\rfloor$ y $X_T(y)=(H^+(T,j(y))+\rho j(y)-Tv)/b$. Se resta la misma función medible determinista $a$, acotada en $[-R,R]$. Para $K=D=\mathbf1_{(-1/2,1/2]}$ o $K=\Lambda$ con $\Lambda(v)=(1-|v|)^+$, sea

$$
L_T^K(u,z)=\int_{-R}^u bK\big(b(X_T(y)-a(y)-z)\big)\,dy .
$$

Con $D$ se pide un entero exacto. Si es constante en la fila, la coincidencia en toda la celda pesa $b/w=\sigma/(\tau T^{1/3})$. Sea $L(u,z)$ la densidad continua respecto de $dz$ de la ocupación de $\mathcal A_2(y)-y^2-a(y)$ con medida $dy$ en $[-R,u]$. En el acoplamiento del campo, para todo $1\le p<\infty$ y $A,R$ fijos,

$$
\boxed{\left\|\max_K\sup_{|u|\le R,\,|z|\le A}
 |L_T^K(u,z)-L(u,z)|\right\|_{L^p}
 \le C_p e^{-d_p(\log T)^{1/40}}.}
$$

Al cambiar el nivel, la diferencia suma cero sobre las alturas enteras. Dos cortes en cada copia aislada preservan la cancelación. Se controla el módulo de $L_T^\Lambda$ y se vuelve a $D$ acotando los saltos del redondeo.

La cota vale para el plano y el equilibrio ordinario anclado, con perturbación Lipschitz determinista en unidades del paisaje y redondeo acotado. Se acoplan por separado la entrada y el [campo futuro](#entradas), independientes, con $s\ge0$.

**Lectura.** Caps. 271–275, (Anillos), (Reserva), (MasaCercana), (SumaAislada), (Ocupacion) y (OcupacionExtensa).

<a id="agenda"></a>
# Un browniano en todas las escalas

<!-- cobre | Estado científico | SERIE LOCAL  /  EQUILIBRIO Y ALCANCE DEL PROGRAMA | normaltexto -->

> El perfil y el browniano se reescalan juntos. Fijar un browniano ya normalizado para todo $n$ sería incompatible con $Y_{2n}(y)=Y_n(2y)/\sqrt2$.

## De la corriente al perfil estático

Bajo (CU) en compactos interiores, con $\mu_\rho$ ordinaria a tiempo fijo, tomamos

$$
u_n=\sqrt{\chi n/2},\qquad
 Y_n(y)=\frac{h_{\lfloor ny\rfloor}-h_0+\rho\lfloor ny\rfloor}{u_n}.
$$

Para el [conteo](#ocupacion) $L_T^K$ se sustituyen $(X_T,b)$ por $(Y_n,u_n)$. Para cada $n,\rho$ hay un acoplamiento con un browniano bilateral de varianza dos y error $O(n^{-\gamma_p})$ en $L^p$ para perfil y ocupaciones en las mismas normas uniformes. Se traslada el nivel por el ancla aleatoria de la corriente.

## Un acoplamiento para cada pendiente fija

Un único equilibrio y un browniano bilateral estándar $\mathcal B$ bastan si la referencia a tamaño $n$ es $\beta_n(y)=\sqrt{2/n}\,\mathcal B(ny)$. Sea $R_n$ la suma del error uniforme del perfil y el máximo de los dos errores de ocupación, con $|u|\le R$ y $z\in\mathbb R$. Se admite el supremo en $\theta\in[-1,1]^d$ para derivas $a=f_0+\sum_{i=1}^d\theta_i f_i$ de una lista boreliana fija y acotada, elegida de antemano para cada tamaño. Para algún $a_*>0$,

$$
\boxed{\mathbb P\{\exists n\ge N:\ R_n>n^{-a_*}\}\le C N^{-a_*}.}
$$

También $\|R_n\|_{L^p}\le C_p n^{-a_p}$. El supremo vale en la [cota dinámica](#ocupacion) para cada familia de dimensión fija, sin maximizar sobre las listas. Una malla controla los saltos del redondeo y se usa el [acoplamiento fuerte](#extremos) antes de reescalar.

Con $\ell_m^q$ la densidad de ocupación de $\sqrt\chi\,\mathcal B(t)-qt$ con medida $dt$ en $[0,m]$, casi seguramente para algún $\epsilon>0$ y $A$ fijo,

$$
\sup_{\substack{x\in\mathbb R,\ |q|\le A/\sqrt n\\m\in\{0,\ldots,n\}}}
\left|\sum_{i=1}^m\mathbf1_{\{h_i-h_0=\lfloor x+(q-\rho)i+1/2\rfloor\}}-\ell_m^q(x)\right|
=O(n^{1/2-\epsilon}).
$$

## Del interior a la última fila accesible

La línea local queda en pausa. En la punta, $\beta t-\mathbb E F_t\to\infty$ para el premio de semilla $F_t$ y $\beta=g(1-)$. Si $r_*<\infty$, el error $H_{s,t}(i,j)+r_*(j-i)-(\beta+r_*)(t-s)$ es $o(\sqrt T)$ en $L^p$ del supremo para $1\le p<\infty$. Se consideran los pares accesibles con $0\le s<t\le T$, $|i-s|,|j-t|\le A\sqrt T$ y $t-s\ge\ell_T$ donde $\ell_T/\sqrt T\to\infty$. A precio finito, DX10 reduce el signo de $r_*$ a comparar pérdidas por borrado y cobros evitables. Sigue abierto.

**Lectura.** Caps. 276–277, (LocalBrowniano), (TiempoLocalFuerte), (ConteoFuerte) · Q119–Q131 y Q133–Q135.

<a id="fuentes"></a>
# Seis posibles artículos y sus fuentes

<!-- cobre | Propuesta editorial | PUBLICACIÓN  /  DEPENDENCIAS Y CORRESPONDENCIAS | normaltexto -->

> Los tres primeros trabajos organizarían la prueba central. El arbitraje externo y una revisión de antecedentes por aporte son las prioridades antes de publicar.

| Artículo propuesto | Contenido y localización de las pruebas |
|---|---|
| [1. Forma y equilibrio](#forma) | **III, caps. 53–103 y núcleo hasta Q55.** Construir las escalas sin (CU), separar las leyes del contacto y ordinaria, probar el límite browniano y deducir la curvatura. |
| [2. Discrepancias y presión](#presion) | **Objetivo 1 y tomos I, caps. 1–26, y IV, 104–113.** Del vacío a la presión cúbica por aristas estrictas. Deducir el coeficiente $4/3$ de la cola derecha y separar la hipótesis (CU) de su verificación. |
| [3. El paisaje dirigido](#identifica) | **II, caps. 27–52, Q56–Q63 y Q179–Q185.** Separar la comparación de barreras de las identificaciones por horizonte (Q59B) y por operadores (LX27 y LX29). |
| [4. Tasas y extremos](#extremos) | **V–VII, 114–168, y Q136–Q178.** Del acoplamiento a las barreras mixtas y al logaritmo iterado. Distinguir LG8 para la semilla de LW9 para el campo. |
| [5. De las brechas al choque](#choque) | **VIII, caps. 169–187, IX, 188–204, X, 205–228, y XI, 229–239.** Del horizonte de II a la respuesta del equilibrio y los dos órdenes de un choque. Incorporar [Marcas](#marcas), caps. 240–251. |
| [6. Leyes locales](#alturas) | **Local, caps. 252–277.** De los [puentes de equilibrio](#local) a las alturas simultáneas y el campo condicionado. Tratar por separado la [ocupación de niveles](#ocupacion) y su versión browniana. |

Los números romanos indican los once tomos. Desde el capítulo 240 rige la numeración consolidada. La revisión humana propuesta en Q65 examina cinco riesgos, desde el reloj hasta la identificación de cada subsucesión. Q132 recoge las objeciones y sus reparaciones. O91 motivó la prueba de unicidad de Q59B. El [frente rápido](#agenda) admite un estudio separado.

## Referencias externas clave en los manuscritos

**Modelo y forma.** Groisman, Ramírez, Saglietti y Zaninovich [2504.15837v2](https://arxiv.org/abs/2504.15837v2), modelo (2) y límite GUE con $k\to\infty$ y $k=o(T^{3/7}(\log T)^{-6/7})$. Janjigian, Rassoul-Agha y Seppäläinen [2611.33433v1](https://arxiv.org/abs/2611.33433v1) para la estrategia de diferenciabilidad adaptada en III.

**Límite KPZ.** Dauvergne, Ortmann y Virág [1812.00309v7](https://arxiv.org/abs/1812.00309v7) para el paisaje y sus geodésicas. Matetski, Quastel y Remenik [1701.00018v3](https://arxiv.org/abs/1701.00018v3) para el punto fijo. LU1–LU7 usan el horizonte de Busani, Seppäläinen y Sorensen [2203.13242v8](https://arxiv.org/abs/2203.13242v8) y la propiedad de Gibbs de Corwin y Hammond [1108.2291v2](https://arxiv.org/abs/1108.2291v2), teorema 3.1.

**Lectura.** [Volver a portada](#inicio) · [Ir al balance](#balance) · [Abrir el índice](#guia) · [Ver la ruta de la demostración](#ruta).
