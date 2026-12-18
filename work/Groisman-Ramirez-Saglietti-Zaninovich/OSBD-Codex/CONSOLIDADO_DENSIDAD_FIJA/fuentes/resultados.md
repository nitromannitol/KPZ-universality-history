# Teoremas y orden de la prueba

El [dictamen interno](#cQ0) es favorable para el paisaje dirigido y la semilla en el interior. Las conclusiones de los otros libros conservan las hipótesis indicadas al enunciarlas. Su presencia en esta edición no extiende el dictamen a todas las aplicaciones. La [nota de alcance](#revision) localiza las pruebas revisadas y los problemas que siguen abiertos.

**Dos rutas de lectura.** Los capítulos Q1 a Q64, incluido [Q59B](#cQ59B), permiten seguir la demostración desde los relojes de Poisson. En los libros originales se puede empezar por los argumentos bajo (CU) y regresar luego a la deducción de la curvatura. Las [cinco comprobaciones](#cQ65) señalan dónde se concentran los riesgos matemáticos.

Sin (CU) se verificaron la compacidad en las escalas propias, la fórmula para la varianza espacial y las cotas bilaterales de la varianza de semilla en la [sección 8](#sR-8). La [sección 9](#sR-9) explica cómo se compara la masa de contacto y se recupera la ley ordinaria frente a pruebas del perfil. La [sección 10](#sR-10) reúne la mejora de la tasa, el principio de invariancia, la comparación relativa y la aplicación al paisaje. La [sección 11](#sR-11) distingue las tasas para una sola semilla y para el campo de cuatro variables. La [sección 12](#sR-12) obtiene una potencia para la ley conjunta mediante una comparación de listas crecientes.

## 1. La universalidad del campo

**Teorema bajo (CU).** En OSBD con los relojes de (Deposicion), supongamos (CurvaturaSupuesto) en $I$. Tomemos $\rho\in K\Subset I$ y $c=v'(\rho)$. Se obtienen $v''(\rho)>0$ y $0<\chi(\rho)<\infty$, donde $\chi$ es la varianza espacial asintótica definida en (EquilibrioBrowniano). Pongamos
$$
           \sigma^3=\frac{\chi^2 v''}2,\qquad
           \tau=\frac{2\sigma^2}{\chi},\qquad
           i_T(x,s)=\lfloor cTs+\tau T^{2/3}x\rfloor .
 \tag{UnidadesKPZ}
$$
Para $i=i_T(x,s)$, $j=i_T(y,t)$, el núcleo
$$
      A_T(x,s;y,t)=
       \frac{H^+_{Ts,Tt}(i,j)+\rho(j-i)-T(t-s)v(\rho)}
                          {\sigma T^{1/3}}
$$
converge en distribución al paisaje dirigido $\mathcal L$ en la topología uniforme en compactos de $s<t$ después de interpolar. La convergencia de las leyes es uniforme en $\rho\in K$. Equivale a admitir cualquier sucesión determinista $\rho_T\in K$. No se toma un supremo de los errores de una realización sobre todas las pendientes.

**Interpolación y acceso.** En las cuatro coordenadas reescaladas se usa una malla diádica de paso en $[T^{-1/10},2T^{-1/10})$ y se interpola multilinealmente, con valor cero en los vértices de tiempo desordenado. En cada compacto $D\subset\{s<t\}$, esos vértices quedan fuera de las celdas relevantes para $T$ grande. Por [la construcción conjunta](#cQ27), la distancia uniforme entre la interpolación y los valores crudos de $A_T$ tiende a cero en probabilidad. La probabilidad de algún fallo de acceso en $D$ es exponencialmente pequeña en $T$. Se pueden tomar los crudos sin piso asignando distancia infinita al fallo. El campo con valor $-\infty$ sin acceso no se considera una variable continua real.

**Teorema sin hipótesis de curvatura.** Para $0<c<1$ hay una única pendiente $\rho=-g'(c)$ con $v'(\rho)=c$. El paso J64 deduce (CU) en $I_*$. Las conclusiones anteriores valen para cualquier compacto de direcciones interiores. La [prueba de los cocientes](#cQ55) permite aislar la deducción del piso de la curvatura. El argumento evita presuponer $v''$ al elegir la escala de observación.

El paisaje tiene incrementos independientes en losas temporales de interiores disjuntos y composición por máximo. La sección $\mathcal L(0,0;y,1)$ tiene la ley de $\mathcal A_2(y)-y^2$ con la normalización estándar de Airy$_2$. En consecuencia, para la semilla en muestreo ordinario, si $c_T=n/T$ pertenece a $v'(K)$ y $n=k-1$,
$$
       \frac{H^+_{0,T}(0,n)-Tg(c_T)}
                      {\sigma(-g'(c_T)) T^{1/3}}
             \ \Longrightarrow\ \xi_{\rm GUE}.
$$
La versión para $H$ condicionado al acceso tiene el mismo límite. En ambas versiones convergen los momentos de todo orden fijo, por la [estimación uniforme](#cQ63). La condición $n/T\to c$ por sí sola no da permiso para sustituir $g(c_T)$ por $g(c)$. Si se observa la ventana $n=cT+\tau yT^{2/3}+O(1)$ alrededor de una dirección fija, el desarrollo de $g$ después de quitar la tangente deja el término $-y^2$. En efecto $g''(c)=-1/v''(\rho)$ y $\tau^2=2\sigma v''(\rho)$. La otra identidad, $\chi\tau/\sigma^2=2$, fija la varianza espacial de la entrada browniana.

La función de distribución $F_2$ de $\xi_{\rm GUE}$ es continua por la representación de [Tracy y Widom, fórmula (24), p. 7](https://arxiv.org/pdf/solv-int/9901004v2#page=7). Por ello la convergencia en ley da convergencia uniforme de las funciones de distribución en el umbral. En efecto, se elige una partición finita con colas e incrementos de $F_2$ menores que $\varepsilon$. Basta controlar el error en los puntos de la partición y usar monotonía entre ellos. La misma partición sirve para cada sucesión admisible de direcciones.

**Corolario para otros datos.** D01–D06 se examinan en [las aplicaciones](#cQ118). D08 identifica el perfil de transición de Airy de tipo 2 a tipo 1. D07 y D09 para el plano adelantado en la semirrecta exigen que el precio cero sea interior. Supuestas las condiciones del [capítulo 32](@32), la entrada es independiente de los relojes futuros. Para las dos entradas básicas que se extienden a toda la recta, la distribución en el origen móvil a tiempo uno es la de $4^{-1/3}\xi_{\rm GOE}$ en el plano y Baik–Rains en equilibrio. Aquí el plano significa altura inicial $-\rho i$ o una perturbación uniformemente acotada de ella. En equilibrio se resta la altura inicial en la fila cero. El límite para perfiles se expresa como el máximo de la suma de la entrada límite y el paisaje del futuro, con los requisitos de (Perfiles). Las geodésicas discretas con pérdida despreciable en escala de altura convergen para puntas deterministas por (Geodesica). La unicidad para puntas elegidas mirando el campo requiere un argumento separado.

## 2. La ruta condicional desde la curvatura

**Teorema.** Supongamos en un intervalo abierto interior la hipótesis (CU) de [I]. Para cada compacto $K$ de ese intervalo hay constantes positivas tales que, bajo el acoplamiento ordinario de pendientes $\rho,\rho+\delta$ por los mismos relojes del pasado,
$$
 \begin{aligned}
       J_\delta&=\inf\{j\ge1:\eta_j^{\rho+\delta}>\eta_j^\rho\},\\
       \sup_{\rho\in K}\mathbb P(J_\delta>n)
          &\le C_K e^{-d_K n\delta^2},
                      \qquad 0<\delta<\delta_K,\quad n\ge1 .
 \end{aligned}
 \tag{EscalaDiscrepancia}
$$
La afirmación está en los capítulos [Z1–Z10](#gdistancia). El primer momento de la masa sólo da $\mathbb P(J_\delta\le n)\le n\delta$. El orden exacto $\delta^{-2}$ se justifica por la ley límite del [capítulo 33](@33) y las cotas de dos lados del [capítulo 35](@35). El paso que produce ajuste es (ObjetivoCU). El paso del ajuste a la cota superior cúbica de presión usa (Vacio) con la prueba del [apéndice Z10](@Z10). En esa ruta el retorno a la cola exponencial utiliza el orden cúbico. En B07 se obtiene la misma cota y su versión temporal por Bernstein, incluso sin (CU) ni presión. Las hipótesis de cumulantes y de covarianzas uniformes descartadas en [D] quedan fuera de esta ruta.

**Teorema.** Bajo las mismas hipótesis, en el equilibrio ordinario a tiempo fijo, con interpolación lineal y un browniano bilateral estándar $\mathcal B$,
$$
 \begin{aligned}
   \chi(\rho)&=\lim_{n\to\infty}\frac{\operatorname{Var}_{\mu_\rho} S_n}{n},
           &\inf_{\rho\in K}\{v'(\rho)\chi(\rho)-v(\rho)\}&>0,\\
   \left(\frac{h_j-h_0+\rho j}{\sqrt n}\right)_{j/n}
          &\Longrightarrow\sqrt{\chi(\rho)}\,\mathcal B
               &&\text{en }C_{\rm loc}(\mathbb R).
 \end{aligned}
 \tag{EquilibrioBrowniano}
$$
El piso lineal de la varianza se obtiene en el [capítulo 1](@1). Los contactos de dos caminos y el cambio de sus destinos determinan una masa límite $M_\infty$. En el [capítulo 19](@19) se obtiene $\chi=2M_\infty/v'$ y se identifican las leyes finito-dimensionales por la apertura sucesiva de los intervalos. El [capítulo 21](@21) da la desigualdad estricta. El [libro IV](#gtasas) prueba una tasa de potencia en distancia BL en cada ventana compacta y la continuidad Hölder local de $\chi$.

**Teorema.** Con (CU), la función dual es de clase $C^2$ y para algún $\epsilon>0$ localmente uniforme en la pendiente,
$$
 \begin{aligned}
   P(b,\rho)&=bv(\rho)+\tfrac1{24}\chi(\rho)^2v''(\rho)b^3
                         +O_K(b^{3+\epsilon}),\\
   L_c(b)&=b g(c)+\tfrac1{24}\chi(\rho)^2v''(\rho)b^3
                         +O_K(b^{3+\epsilon}),\qquad b\downarrow0 .
 \end{aligned}
 \tag{PresionesPrincipales}
$$
El [capítulo 22](@22) obtiene regularidad mediante suavizado gaussiano. En el [capítulo 23](@23) se verifica el balance de [E] §10. Se promedia $v$ en una ventana de largo $\chi b$ con centro $\rho+b\theta$, para $\theta$ acotado. La segunda integral de la coordenada en $[-1/2,1/2]$ vale $1/12$ y el factor de Taylor es $1/2$. La minimización en $\theta$ da el mismo coeficiente para la semilla. (PresionPotencia) añade el resto cuantitativo. La prueba de la expansión precede a la identificación de la ley de las fluctuaciones.

## 3. Deducción de la curvatura a partir de la dinámica

**Teorema.** La forma $g$ es estrictamente cóncava y diferenciable con derivada continua en $(0,1)$. Las funciones $v'$ y $-g'$ son homeomorfismos inversos entre $I_*$ y $(0,1)$. La función $v$ es dos veces continuamente diferenciable en $I_*$ y en cada compacto interior
$$
                      0<\inf v''\le\sup v''<\infty .
$$
Integrar la segunda derivada da (CU) en todas las direcciones interiores. Los [capítulos 53–103](#gforma) y la [reconstrucción](#cQ1) distinguen las unidades propias de las unidades cuadráticas, disponibles tras probar esta desigualdad.

El primer paso separa la diferenciabilidad de la ausencia de caras planas. Se utilizan cruces y excesos sobre apoyos. La construcción de colas sucesivas se compara con el argumento de [Janjigian, Rassoul-Agha y Seppäläinen](https://arxiv.org/abs/2611.33433) para otro modelo. La comparación de corrientes de OSBD se demuestra con su propia regla de servicio. Una entrada de Poisson y el orden convexo descartan una degeneración en una cara.

El [capítulo 79](@79) obtiene el control difusivo y un piso de varianza. Para ello se reutilizan identidades finitas de la primera discrepancia y se vuelven a probar las estimaciones del borde remoto. A continuación se construye la escala temporal propia de cada pendiente y unidad de altura. Se admiten cocientes de escalas controlados por potencias distintas. Las estimaciones de precios, contactos y comparación de destinos operan aún en esas unidades. El [capítulo 101](@101) propone (VarianzaLibre) y (PerfilLibre). Aun identificado el perfil browniano, se debe justificar que el exceso de la forma sea cuadrático. La comparación relativa con una convolución gaussiana de una medida positiva da (CurvaturaLibre) en el [capítulo 102](@102). Por último, el [capítulo 103](@103) especializa las conclusiones de la ruta anterior.

Esta segunda ruta exige identificar la varianza antes de probar la curvatura. La aplicación de (CU) a la presión y al paisaje ocurre después y conserva las hipótesis específicas sobre muestreo, datos iniciales, compactos y separación de puntos de cada enunciado.

## 4. Cómo se determina la ley conjunta

El ajuste y la composición de los límites del núcleo proceden de cotas de momentos y localización. La ley de una sola altura dejaría indeterminada la dependencia entre los premios de muchas parejas. El paso central compara las transiciones de un límite y del paisaje de referencia.

En los [capítulos 27–29](@27) se intercambian en sucesión dos familias de losas con una observación de barrera. Las cotas para localizar una transición y para controlar dos contactos cercanos cumplen funciones distintas. En la ruta original se usa el adjunto respecto de la medida del perfil estacionario con altura de Lebesgue. La [prueba por pares](#cQ59) deduce el adjunto al mismo tiempo que la igualdad de las medidas completas. La cuestión de mayor riesgo es la estimación de un paso. En (Barreras) se verificó bajo las hipótesis de comparación un error medio $O(r^{9/5})$ con $r=\delta^{2/3}$. El promedio incluye dos traslaciones horizontales y dos verticales, independientes y de amplitud fija. El recorte de la entrada en (Recorte) y la independencia entre copias en (Tubos) cumplen papeles diferentes.

Al aplicar (Adj) se mantiene la variable vertical aleatoria. Las barreras externas, independientes de la losa central y del perfil integrado, se restringen espacialmente antes de trasladar. La integral vertical se recorta en un ancla fija para la losa. El error al efectuar ambos recortes es uniforme en el corte temporal y menor que toda potencia de $r$. El costo por paso es $O(\delta^{6/5})$. Para $m=T_0/\delta$ pasos de una partición de $[0,T_0]$ se obtiene
$$
             m C_{T_0,f,g,*}\delta^{6/5}
                       =C_{T_0,f,g,*}T_0\delta^{1/5}\longrightarrow0 .
 \tag{CostoAcumulado}
$$
Aquí $T_0$ es un horizonte límite fijo. L12 justifica la cota uniforme que permite efectuar la suma. Las traslaciones se retiran por continuidad después de sumar. El paso de la igualdad integrada a los datos deterministas, incluidas las listas finitas de picos, requiere la continuidad de la acción del núcleo y un argumento de soporte pleno. La [revisión por implicaciones](#sRV-4) distingue esos pasos abstractos de la comprobación de sus hipótesis para OSBD.


**Una sola entrada.** La transición para una lista de espigas ya determina la ley de cada columna hacia atrás. Para leer simultáneamente los umbrales $b_j$ en los orígenes $x_j$ basta pedir que la salida en el destino común, desde las espigas de alturas $-b_j$, no supere cero. En la otra orientación, la salida desde una espiga da la sección de semilla. En [A10](#cQ63) se obtiene así GUE sin pasar por la unicidad del campo.

**Varias entradas con el mismo ambiente.** La [prueba de unicidad](#cQ59B), LU1–LU7, recupera primero la hoja entre dos tiempos fijos. Se introducen varias componentes de un mismo horizonte estacionario de derivas distintas, independiente del futuro. En una losa de duración $d=\ell^{3/2}$ se conservan los datos anteriores y posteriores. Si las componentes relevantes tienen los mismos incrementos en las celdas donde coinciden, éstos se pegan para formar una única entrada. Se puede aplicar entonces la transición ya probada. Al dejar un último intervalo de duración $\gamma>0$, el exterior es incompatible con probabilidad a lo sumo $C_\gamma\ell^{0.9}$. Esta estimación usa la ley de la pareja del horizonte y la proximidad de una separación a **un** máximo. Primero se controla el módulo de la columna de Airy bajo su propia ley. Al fijar el centro y las alturas extremas, la condición de contacto es decreciente. Por asociación se puede acotar su probabilidad usando dos puentes libres. La [objeción O92](#o92) explica el motivo para efectuar el cambio de ley sólo en esta última condición.

Sobre esos exteriores basta expandir un test suave a segundo orden. Los términos constantes y lineales tienen igual esperanza condicional para las dos losas por la igualdad de las transiciones individuales. El costo por paso es $O_\gamma(\ell^{1.89})$. Después de sumar $O(\ell^{-3/2})$ pasos se retira el último intervalo, de costo $O(\gamma^{1/3})$. La igualdad conjunta obtenida incluye los brownianos que daban el horizonte. Se cambian sus derivas por rampas para concentrar cada entrada en su origen. La pérdida de una lista completa de tiempos frente a la lista constante obliga a acercarse al origen prescrito incluso si hay posiciones repetidas. La composición de hojas independientes y la continuidad dan la ley del campo.

La [objeción O91](#o91) señala un fallo local en la prueba citada en versiones anteriores. La demostración para estos campos emplea el método de [Dauvergne y Zhang, §§2–4](https://arxiv.org/pdf/2412.13032v3#page=15) y prescinde de sus teoremas de caracterización. Los [capítulos 30–31](@30) verifican las hipótesis en la ruta con inversión. La [representación variacional del punto fijo](https://arxiv.org/pdf/2002.02922v3#page=9) permite identificar las leyes de perfiles ya obtenidas.

## 5. Resultados que requieren información adicional a la convergencia

**Teorema a tiempo finito.** En unidades de KPZ a precio determinista en un compacto interior, se fija una entrada con $m$ espigas, sin separación mínima y con posiciones y alturas en un compacto fijo. Se compara la transición entre los tiempos cero y uno con la del paisaje dirigido. La [prueba de masas](#cQ139) obtiene primero un error $O(T^{-\zeta})$ para la medida de nivel con entrada browniana, uniforme en el número finito de posiciones de las barreras y con abscisas y alturas en módulo a lo sumo $T^\zeta$. En esta prueba se conserva $H=-\infty$ sin acceso.

La [recuperación del perfil](#cQ143) da distancia de Wasserstein de orden $p$ a lo sumo $C_p/\sqrt{\log T}$ en la norma uniforme de un compacto fijo de salida, para la curva interpolada y cada $1\le p<\infty$. La cota vale hasta $m\le c_p\log T/(\log\log T)^2$. Para $m$ arbitrario finito se añade el factor $(\log\log T)^{3/2}$. Cuando $m$ y el número de consultas están acotados, una [segunda estimación](#cQ145) da $C\exp(-d\sqrt{\log T})$ en distancia de Kolmogórov sobre rectángulos inferiores. Se obtiene así GUE con centro exacto en la dirección efectiva. Esta vía evita presuponer la convergencia cualitativa del modelo. Se compara una entrada por vez. Los libros V a VII tratan tasas con otras pruebas y distintas clases de observaciones.

**Teorema bajo (CU).** Se puede acoplar el ambiente y el paisaje de manera que, para $J=\exp(\kappa(\log T)^{1/40})$, con excepción de probabilidad $\le C J^{-70}$ se tenga acceso simultáneo y error uniforme $\le J^{-5}$ en $|x|,|y|,|s|,|t|\le J$, $t-s\ge1/J$. La constante $\kappa>0$ se elige en cada compacto interior. Este es (PaisajeConTasa). Un acoplamiento para cada $T$ y una realización para muchas escalas a la vez tienen requisitos diferentes. El [libro VII](#gcampo) desarrolla ambos argumentos y sus consecuencias para los extremos.

**Teorema bajo (CU).** A tiempo y sitio ordinarios, sea $N$ el entero observado en la semilla, plano redondeado o equilibrio anclado a tiempo inicial en la fila cero, con los datos del [capítulo 263](@263). Para $n=cT+O(1)$, $b_0=\sigma T^{1/3}$ y $z_k=(k+\rho n-Tv(\rho))/b_0$ se tiene, para algún $\gamma>0$,
$$
                   \sup_{k\in\mathbb Z}|b_0\mathbb P(N=k)-p(z_k)|
                          \le C T^{-\gamma}.
$$
Aquí $p$ es la densidad continua de la referencia correspondiente. El paso a una sola unidad usa cancelación en bandas de Fourier. Cuando falla la aproximación aditiva por cambios de losas se exige a la vez que el precio esté cerca del nivel de la inversión. El último intervalo de frecuencias requiere residuo común de las alturas.

El resultado (PuenteKPZ) mantiene además el camino y el paisaje en una ley condicionada por un entero. La división por la densidad da una comparación uniforme de probabilidades cuando la densidad está separada de cero. El [capítulo 270](@270) trata varias llegadas separadas en el espacio o el tiempo en un único ambiente. (MasaCercana) permite acercar las llegadas a tiempo común hasta filas consecutivas. Para la semilla, (Ocupacion) identifica el tiempo local espacial mediante un conteo de una sola altura entera por fila.

**Teorema de ocupación, bajo (CU).** Para la semilla en una sección espacial a tiempo $T$, una fila completa en la celda correspondiente a un nivel fijo pesa $\sigma/(\tau T^{1/3})$. El [capítulo 274](@274) compara el conteo y la densidad de ocupación de la sección del paisaje respecto de la medida espacial. La extensión a una entrada extensa, incluida la corriente de equilibrio con ancla inicial, se formula en (OcupacionExtensa). La traslación por el valor de una corriente en el ancla permite volver a los incrementos estáticos en (LocalBrowniano).

En el equilibrio ordinario a tiempo determinista, para cada pendiente fija se propone además un acoplamiento de un único perfil y un único browniano bilateral estándar $\mathcal B$ en las coordenadas originales. A tamaño $n$ se comparan
$$
 Y_n(y)=\frac{h_{\lfloor ny\rfloor}-h_0+\rho\lfloor ny\rfloor}
                   {\sqrt{\chi n/2}},
 \qquad \beta_n(y)=\sqrt{2/n}\,\mathcal B(ny).
$$
El [capítulo 277](@277) enuncia (TiempoLocalFuerte) para estos perfiles y sus densidades de ocupación, con parámetros de una familia afín de derivas de dimensión fija. Los niveles recorren toda la recta. La lista de funciones puede depender de $n$ y se fija de antemano. El control es localmente uniforme en la pendiente, sin exigir una realización común para todas ellas. En las coordenadas originales, (ConteoFuerte) expresa la comparación en términos de una suma de indicadores de altura entera.

## 6. Rutas de lectura

- La ruta original desde (CU) a la fluctuación de la semilla pasa por [Z0](@Z0), el [libro I](#gequilibrio) y los capítulos [27–32](@27). Las estimaciones de [F], [G], [H] e [I] se aplican con los parámetros disponibles en el paso correspondiente.
- La deducción de (CU) se lee en el [libro III](#gforma). Al invocar una técnica anterior hay que distinguir la identidad finita del control asintótico que la acompañaba. El [inventario de remisiones](#cQ66) verifica esa separación.
- El estudio de los equilibrios de varias pendientes parte del [capítulo 33](@33). Sus versiones cuantitativas y los cambios de observador se tratan en los [libros VIII](#gsaltos), [IX](#gunidades), [X](#gmicroscopico) y [XII](#gmarcas). El [libro XI](#gchoques) distingue dos escalas en el movimiento de un choque.
- Para tasas de la altura, barreras y leyes locales se puede ir desde el [libro IV](#gtasas) a los [libros V](#gaire), [VI](#gtransiciones), [VII](#gcampo) y [XIII](#glocal). Los anexos se consultan por estimación o por método.

## 7. Qué conclusiones dependen de cada paso

- De [B] y los lemas de inserción se pasa a [Z5](@Z5) §83.1, luego a [Z4](@Z4) §§79–80.1 y de vuelta a [Z5](@Z5) §83.2. Se usa [Z10](@Z10) primero en el rango subcrítico. La aplicación a potencia tres requiere (ObjetivoCU). Invocar antes la cota cúbica cerraría un círculo.
- En la ruta original, con la cota superior cúbica se estudian el ajuste y la localización del campo, y se llega desde las masas de contacto a (IB) y (Curvatura). El coeficiente exacto de las presiones se estudia en una rama posterior. Su valor $\sigma^3/12$ sirve para comprobar la normalización.
- Para (Paisaje) hacen falta, además de la composición y el ajuste, las hipótesis del criterio del [capítulo 29](@29), incluida la identidad adjunta de la referencia. Los resultados sobre datos iniciales, caminos, tasas y observaciones locales usan partes adicionales de la prueba.
- En la ruta de forma, (PisoLibre) precede a (Reloj), que permite comparar escalas antes de tener (CU). La secuencia es (CompararLibre), (PerfilLibre), (CurvaturaLibre) y, finalmente, las aplicaciones de [103](@103). La conclusión del libro II sólo se utiliza al deducir las consecuencias sobre el paisaje.

## 8. Qué se ha verificado sin suponer (CU)

Las filas del [examen por implicación](#sRV-4) permiten separar dos varianzas. La espacial del equilibrio tiene un piso lineal y una fórmula con resto pequeño. Para la altura de semilla se conoce el orden de la varianza en la escala propia de la pendiente. En [R §10](#sR-10) se identifica la varianza límite del equilibrio. La ley GUE de la semilla se estudia por separado en [R §1](#sR-1).

**Las unidades.** Escribimos $r=\rho$, $c=v'(r)$ y $j=v(r)$. Las constantes admiten cualquier sucesión determinista de pendientes en un compacto interior. Para $h$ pequeño y $T$ grande definimos
$$
 w_h(r)=v'(r+h)-v'(r-h),\qquad
 T=\frac{B_T^2}{w_{1/B_T}(r)},\qquad R_T=B_T^2.
 \tag{EscalasAuditoria}
$$
La duplicación de [84](@84) y la comparación de radios de [85](@85) dan $d(T/s)^\theta\le B_T/B_s\le C(T/s)^\Theta$ para $1\le s\le T$, con la prolongación constante en tiempos pequeños. Aquí $0<\theta\le\Theta<1/2$. S18–S30 dan compacidad del campo interpolado en las unidades de altura $B_T$ y espacio $R_T$, acceso simultáneo salvo probabilidad exponencialmente pequeña en compactos de $s<t$ y composición simultánea de cada límite. Para tomar momentos se aplica el piso antes de centrar. Con (CU) se puede tomar $\theta=\Theta=1/3$.

**Actividad y varianza espacial.** Bajo $\mu_r$ a tiempo fijo, sea $V_n=\operatorname{Var}(h_0-h_n)$ y sea $M_m=j/2+D_m$ la masa de contacto a distancia $m$ con la corrección entera de [1](@1). Para $p\ge2$ fijo y funciones deterministas $f_i$ de constante Lipschitz a lo sumo uno, B14–B15 dan, con $L=\log(2+n)$,
$$
 \begin{aligned}
 \left\|\sum_{i=1}^n\{f_i(\eta_i)-\mathbb E f_i(\eta_i)\}\right\|_p
    &\le C_p\sqrt{nL},\\
 \frac{cV_n}{n}
    &=\frac{2}{n}\sum_{m=1}^n M_m+O(n^{-\delta}L^e),\\
 \delta&=\frac{1-2\Theta}{3-\Theta},\qquad e=\frac{1-\Theta}{3-\Theta}.
 \end{aligned}
 \tag{RestoB15}
$$
Para la primera cota se proyecta sobre los relojes pasados a edades diádicas. Al reponer los relojes exteriores de la primera mitad de una losa se conserva la segunda mitad común. Así se paga el fallo de confinamiento mediante la comparación de dos entradas de [89](@89). Las diferencias de martingala cuestan $O(\sqrt n)$ en norma por escala y se suman sus cuadrados. El transporte de P07 se aplica con S19 y B10. La mejora de B15 da $\delta=1/8$ y $e=1/4$ bajo (CU). La comparación entre tamaños vecinos necesaria para estudiar esas medias se obtuvo en (RegresoJ49).

**Cuántas celdas se acercan al máximo.** Sea $X$ cualquier límite del perfil ordinario interpolado $(h_i-h_0+ri)/\sqrt n$ en $i/n$. Para $N>0$ fijo sea $M=\max_{[0,N+1]}X$ y $U(x)=\max_{[x,x+1]}X$. C07–C13 y la segunda lectura del ciclo dan
$$
 Z_N=\int_0^N e^{U(x)-M}\,dx,\qquad
 \mathbb P\{Z_N\le48\}\ge 1/11 .
 \tag{MaximosC13}
$$
En ese suceso, para todo $h\ge0$, a lo sumo $148e^h$ celdas unitarias enteras tocan el conjunto de puntos de $[0,N+1]$ donde $X\ge M-h$. La probabilidad es uniforme en $N$. El suceso puede depender de $N$.

La ecuación de transporte de [90](@90) se aplica a dos promedios en una malla común. En el ciclo de tres centros, el segundo factor se anula si la distancia entre los extremos es a lo sumo dos. En el resto los soportes extremos son disjuntos y el signo se reduce al de menores de tamaño dos. C12r refuta el signo general para menores de tamaño tres. Se pasa al límite del perfil, luego al de la malla y por último se retiran los promedios. Dado el perfil se sortean dos centros independientes con densidad $e^{U-M}/Z_N$. La probabilidad de que disten menos de dos es al menos $1/6$ en media y a lo sumo $\min(1,4/Z_N)$ dado el perfil. De ahí la cota indicada.

**El contraste continuo.** En C14–C18 se extrae, a lo largo de una subsucesión, la densidad $\mathcal K$ de la medida límite de contacto respecto de Lebesgue en las dos posiciones y la ley de $X$. Tiene momento exponencial de su raíz cúbica con cota esencial uniforme. Con $j$ evaluado en la pendiente límite, para casi toda terna ordenada y casi todo perfil,
$$
 \mathcal K(x,y)+\mathcal K(y,z)-\mathcal K(x,z)\ge j/2,\qquad x<y<z .
 \tag{TrianguloC18}
$$
Esta vía recupera la escasez de casi máximos de [4](@4) tras regularizar. En posiciones fijas se usan promedios de la densidad. El argumento finito anterior evita extraer esa medida.

**Semilla.** Fijemos $D\ge1$. Para $|n-cT|\le D R_T$, $B_T\le x\le a_0T$ y $a_0>0$ suficientemente pequeño, sea $b$ la solución de $x=T w_{1/b}(r)/b$ y pongamos $N_T(x)=x/b$. En la ley ordinaria de los relojes, para cada pareja prescrita, H01–H08 dan
$$
 \begin{aligned}
 e^{-C N_T(x)}
   &\le\mathbb P\{H_{0,T}(0,n)+rn-jT\ge x\}\le e^{-d N_T(x)},\\
 \operatorname{Var} H^+_{0,T}(0,n)&\asymp_D B_T^2 .
 \end{aligned}
 \tag{SemillaH08}
$$
La escasez de casi máximos y la mezcla permiten obtener una ganancia en un desplazamiento determinista. Se concatenan éxitos y se corrige el desvío completo en una losa independiente. Para quitar el prefactor de la cota superior se usa la media del máximo libre y el puente en segunda norma. Los sucesos de ambos signos dan el piso de varianza por dos copias independientes. En la cola se conserva $H=-\infty$ sin acceso. En la varianza se pone $H^+=0$ en ese caso. Con (CU) se obtiene orden $T^{2/3}$ para esta varianza.

**Presiones.** La dualidad de [A] y la estimación de [91](@91) dan en Q01–Q05, para $\lambda>0$ pequeño,
$$
 d\lambda^2w_\lambda(r)
 \le L_c(\lambda)-\lambda g(c)
 \le P(\lambda,r)-\lambda j
 \le C\lambda^2w_\lambda(r).
 \tag{OrdenPresiones}
$$
La dualidad incluye avances de velocidad mayor que uno. Se exige acceso para el peso puntual, incluso a parámetro cero. Con (CU) se obtiene el orden cúbico. Q06–Q12 verifican un contraste posterior, bajo (CU), GUE para direcciones móviles con escala continua positiva y las estimaciones de presión y puentes indicadas allí. Se obtiene el coeficiente $\sigma^3/12$ para ambas presiones y se deducen desviaciones moderadas. Escribirlo como $v''\chi^2/24$ requiere además la normalización de (UnidadesKPZ). Q20–Q23 verifican también dos vías sin GUE, incluida la de [E]. Para identificar el paisaje se usan las cotas de tiempo finito.

## 9. Del contacto al perfil ordinario sin (CU)

**Muestreo.** Fijemos una pendiente $r$ en un compacto interior y dos destinos $0,n$ a tiempo cero. Bajo la ley ordinaria de equilibrio y con el desempate inferior, escribamos $I_z(T)$ para el origen a tiempo $-T$ del camino elegido hacia $z$. En [92](@92), Y01–Y06 controlan las ramas mediante los cobros disjuntos de los caminos separados. Para $T\ge1$ y $n\ge1$ se obtiene
$$
       \mathbb P\{I_0(T)\ne I_n(T)\}\asymp\min(1,n/R_T).
 \tag{OrigenesY06}
$$
En particular, al retroceder en el pasado estacionario, los dos caminos se encuentran a edad finita casi seguramente. Comparten todos los prefijos hasta la separación. En Y07–Y10 se inserta una lista de marcas que fuerza la separación en su segunda letra. Los tiempos del sorteo se eligen de nuevo. Conservarlos como auxiliares permitiría detectar la intervención, como muestra Y09r.

**La medida que hay que comparar.** En la notación de [100](@100), $I_{0,n}$ es el área de contacto y $B_{0,n}$ el peso que interviene en la identidad de unidad. La medida $\lambda$ usa el ambiente ordinario, conteo en la fila de ensayo y Lebesgue en la época negativa. La ley con punto marcado es $\nu_n$. Para $j=v(r)$,
$$
 \begin{aligned}
 M_n&=\int I_{0,n}\,d\lambda,\qquad d\nu_n=M_n^{-1}I_{0,n}\,d\lambda,\\
 Z_*&=\frac{B_{0,n}}{2I_{0,n}}\in[0,1]\quad \nu_n\text{ casi seguramente},
 &2M_n\mathbb E_{\nu_n} Z_*&=j .
 \end{aligned}
 \tag{ContactoY07}
$$
En la comparación se usa $j/2\le M_n\le C$. Para pasar de la media de $Z_*$ a una prueba del perfil hay que acotar su covarianza con la prueba.

**Del exterior al empalme.** En [94](@94), Y12–Y22 controlan el casi empate con umbral exterior, la estabilidad de un corte y el borrado con desempate inferior. Los ensayos de [95–97](@95) permiten cambiar el destino con un presupuesto de fallos bajo la ley ordinaria. En [98](@98), J28 transfiere a la celda marcada la frecuencia de los datos exteriores adecuados. Sus probabilidades de relleno se calculan integrando relojes ordinarios nuevos dado el exterior.

En Y15 el umbral del casi empate se elige dado el exterior. Usar el propio máximo como umbral haría seguro el empate. En Y18 se fija la lista y el sector opuesto al rival. En Y22 el borrado exige el desempate inferior, pues otro desempate puede anular el área.

Para multiplicar las cotas condicionales en J14 hay que respetar el orden de revelación. Se requiere medibilidad desde un lado y el control condicional desde el otro. Repetir en todas las ventanas un mismo suceso raro de los relojes futuros conservaría la cota por ventana y arruinaría el producto. En J17 la exclusión de un nuevo encuentro requiere que aumente estrictamente la pérdida. La recuperación de J22 localiza el último encuentro sin pagar por cada posición de la separación.

**El doble intercambio.** En [99](@99), J29–J37 construyen en dos ambientes un empalme con probabilidad localmente uniforme de éxito para el sorteo ordinario de las celdas madres. En el éxito coinciden las separaciones por traslación. Para comparar los incrementos después de un reemplazo admisible de la hija, sea $F_i(\omega)$ el valor en el ambiente $i$ para un mismo destino relativo y una palabra de prueba $\omega$. Se intercambian entre los dos cobros comunes los tramos con su palabra. Por optimalidad y luego por el intercambio inverso, J38 da
$$
 F_1(\omega)-F_1(\varnothing)=F_2(\omega)-F_2(\varnothing).
 \tag{EmpalmeJ38}
$$
Los incrementos correspondientes a una marca, a dos marcas contiguas y a su permutación identifican los pesos de contacto. Las elecciones óptimas tras insertar palabras distintas pueden diferir. La igualdad de los incrementos es determinista en el éxito previo. Para usarla en la ley marcada aún hay que controlar cuánto pesan las hijas donde falla el reemplazo.

**Regreso a la ley ordinaria.** Tomemos $n\le n'\le 2n$ con la misma pendiente en los dos tamaños. Sea $\Phi$ una función Lipschitz acotada de una lista fija de diferencias de alturas centradas a tiempo cero, divididas por $\sqrt n$. Las filas son deterministas de módulo a lo sumo $A n$. Las constantes son uniformes al acotar $A$, el largo de la lista, la norma supremo y la constante Lipschitz. J47 y J49 dan
$$
 \begin{aligned}
       |M_n-M_{n'}|&\le C e^{-d(\log n)^{1/5}},\\
  \left|\int I_{0,n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
                  &\le C e^{-d(\log n)^{1/5}} .
 \end{aligned}
 \tag{RegresoJ49}
$$
La esperanza sin subíndice usa el equilibrio ordinario. Se trata de la tasa de esta ruta. J50 verifica también (CompararLibre) con toda potencia inversa del logaritmo. Las tasas de potencia en $n$ de [104–107](@104) siguen una vía separada. En particular (CompararPotencia) tiene su propia clase de pruebas y sus propias hipótesis.

**Los dos fallos de masa.** En J40, la probabilidad marcada de exceder masa materna $t$ es a lo sumo $C\exp(-d t^{1/3})$ para $t$ grande hasta cualquier potencia fija de $\log n$. Aquí $k$ cuenta niveles de descenso. J42 acota por $C_{p,b_0}2^{-pk}$ la probabilidad marcada de que la masa materna sea al menos $b_0$ y falle la prueba de la hija, dados $p,b_0>0$ fijos. Al comprimir tiempos se trasladan los cobros en orden a lo largo de cada camino. Conservar sólo la altura terminal perdería el control de los subintervalos.

**El costo de la parada.** Sea $N=\log_2 n$. En J39–J45 se integra de nuevo en la hija con la ley ordinaria antes de ponderar, sin exigir que conserve la separación. Se descienden $\lceil N^{1/5}\rceil$ niveles por intento y se limita la masa materna a $N^{3/5}$. En las listas con la frecuencia exigida, agotar los niveles sin éxito requiere al menos $d_0 N^{4/5}$ intentos. Al iniciar cada intento, la probabilidad condicional de éxito es al menos $d_1N^{-3/5}$. El producto de las probabilidades de fallo se acota antes de imponer la frecuencia futura. El costo del fallo de frecuencia se suma por separado.

J46 conserva las marginales de las listas completas al integrar el indicador de aceptación de cada paso. Condicionar en el fracaso puede alterar la transición, como muestra J46r. Al aceptar se conserva la restricción inferior sobre la masa de la madre, legible en la hija, y se aplican J42 y la torre a las listas completas. Esta estimación y la parada de las esperanzas condicionales de $Z_*$ dan la primera cota de (RegresoJ49).

En J48 se aproxima $\Phi$ por una prueba del exterior de la celda inicial. Al comparar dos listas del mismo tamaño, independientes al comienzo, J47 acota la fluctuación de la media condicional de $Z_*$ dado ese exterior y la celda. Así se controla la covarianza de $Z_*$ y $\Phi$ bajo $\nu_n$. Por la identidad de unidad,
$$
  2M_n\mathbb E_{\nu_n}(Z_*\Phi)
    = j\,\mathbb E\Phi+O(n^{-1/2}).
$$
Restando la covarianza y usando (ContactoY07) se obtiene la segunda cota. El error, sumable en escalas diádicas, basta para la ruta de [101](@101) y [102](@102).

## 10. Del perfil de equilibrio al paisaje

**Una mejora fuera de la prueba mínima.** En la ley de área de (ContactoY07), Y29–Y32 renuevan tres filas. Con $x=\min(1,n/R_T)$, la probabilidad de que la marca tenga edad mayor que $T\ge1$ está entre $d x$ y $C x^\gamma$ para algún $\gamma>0$ local. La media de la edad es infinita. J74–J79 controlan el exceso de masa condicional de una celda conservando su evento exterior en la cuenta de las inserciones. J79r impide reemplazar ese control por una cota uniforme casi segura.

En J80–J84, dos muestras independientes de las leyes marcadas inician un empalme a profundidad fija. De la submedida común se proyecta sólo un nivel. Así se conservan las dos franjas visibles y se pueden renovar los interiores. Para cada madre admisible el costo de una ruptura a profundidad $l$ es a lo sumo $Ce^{-dl}$, calculado desde la historia anterior al intento sobre las listas completadas. Si $L$ cuenta los niveles gastados, elegir primero la profundidad y luego $\alpha>0$ pequeño da una media condicional de $\mathbf 1_{\{\text{fallo}\}}e^{\alpha L}$ a lo sumo $1-p$, con $p>0$. Se reintenta desde la ruptura. Atravesar una fracción fija de $\log_2 n$ niveles sin éxito cuesta una potencia inversa de $n$.

Para $n\le n'\le2n$ a igual pendiente se controla así la variación total entre las leyes del par área y peso dadas las respectivas celdas y sus exteriores al nivel $\lfloor(2/5)\log_2 n\rfloor$, en promedio sobre esos datos. Con la etiqueta $Z_*$ y la prueba exterior, J85 da para la clase de (RegresoJ49), en cada compacto interior y con algún $\epsilon>0$,
$$
  |M_n-M_{n'}|+
  \left|\int I_{0,n}\Phi\,d\lambda-M_n\mathbb E\Phi\right|
              \le C n^{-\epsilon}.
  \tag{PotenciaJ85}
$$
La esperanza final es ordinaria. La mejora no interviene en el argumento siguiente.

**La ley de un perfil.** Por J51, al sumar (RegresoJ49) sobre duplicaciones y comparar el último par a razón a lo sumo dos, se obtiene $M_n\to M_\infty$ localmente uniforme. Fijemos tiempo y ancla deterministas. Bajo $\mu_r$ interpolamos linealmente $X_n^r(i/n)=(h_i-h_0+ri)/\sqrt n$. En cada intervalo compacto y para $r$ en un compacto interior, J52–J57 dan, con $\mathcal B$ browniano bilateral estándar y $S_n=h_0-h_n$,
$$
 \begin{aligned}
 \chi(r)&=2M_\infty(r)/v'(r),\\
 d_{\rm BL}\big(\mathcal L(X_n^r),\mathcal L(\sqrt{\chi(r)}\,\mathcal B)\big)
 +\left|\frac{\operatorname{Var}_{\mu_r}S_n}{n}-\chi(r)\right|
 &\le C e^{-d(\log n)^{1/5}}.
 \end{aligned}
 \tag{PerfilJ57}
$$
La distancia usa pruebas de norma supremo y constante Lipschitz a lo sumo uno para la norma uniforme. Se suman los costos de las posiciones en la comparación exterior. En la [ruta puntual](#cQ52), el flujo da una identidad gaussiana directamente para la lista de alturas. La [ruta por promedios](#cQ102) abre los intervalos uno a uno. Para $P=\lceil\exp(\omega(\log(2+n))^{1/5})\rceil$ nodos por unidad, el costo de interpolación es $O(P^{-1/4})$ por el momento ocho. El suavizado del test cuesta una potencia fija de $P$ en sus derivadas, absorbida eligiendo $\omega$ pequeño. Truncar el cuadrado y usar las cuartas normas da la comparación de varianzas. El acoplamiento ordenado a dos precios da continuidad de $\chi$. Se admiten pendientes deterministas móviles, una por tamaño. J65 refuerza el piso a $v'(r)\chi(r)\ge v(r)+\gamma_K$ con $\gamma_K>0$.

**Por qué se comparan errores relativos.** Sean $D_h^2v(r)=[v(r+h)+v(r-h)-2v(r)]/h^2$ y $H=n^{-1/2}$ un paso en el precio. En J59–J61 el tiempo es $n/w_H(r)$. La media estacionaria a un solo destino da una representación de $Q(z)=[v(r+Hz)-v(r)-cHz]/[H w_H(r)]$ por un máximo, con el redondeo del destino explícito. Se recorta la ventana y se aplica (PerfilJ57) a la entrada, independiente de la semilla. Al separar una pendiente gaussiana se obtiene una función suavizada cuya segunda derivada es una convolución de una medida positiva.

Para $0<z\le1$, la comparación de radios da $D_z^2 Q(0)\ge d z^{\beta-1}$, sin suponer $w_H(r)\asymp H$. Se elige $n=\lfloor h^{-2}\exp[-2b(\log(1/h))^{1/5}]\rfloor$ con $b>0$ pequeño. La pérdida por dividir por el piso y tomar diferencias segundas es de orden a lo sumo $(h\sqrt n)^{-(\beta+1)}$ en el error de suavizado. Así J62 compara todo el intervalo con una misma convolución y obtiene
$$
 \sup_{r\in K,\ h/2\le s\le h}
 \left|\log D_s^2v(r)-\log D_h^2v(r)\right|
       \le C e^{-d(\log(1/h))^{1/5}} .
 \tag{CocientesJ62}
$$
La suma diádica da un límite continuo finito de los logaritmos. Al exponenciar se conserva un piso positivo local. La suma de secantes en cada intervalo identifica ese límite exponenciado con $v''$. En J63–J64 se deducen (CU) y $g''(v'(r))=-1/v''(r)$. Si se concede (CU), UC1 da ya duplicación y UC2 usa el piso de las secantes y una comparación aditiva a tiempo $n^{3/2}$. AC3 mantiene la prueba de compacidad del propio núcleo y recupera el segundo orden por UC3.

**Dos ensamblados.** U01–U04 convierten las unidades propias, con $B_T^3/T\to 2v''(r)$. A08 aplica [la identificación](#sR-4) con (PerfilJ57) y los momentos de equilibrio. A09 recupera la sección de un punto y los momentos de semilla con centro $Tg((k-1)/T)$, con piso o condicionando al acceso. La vía A10 parte sólo de la transición desde una espiga para esa conclusión de semilla. Bajo (CU), AC3 usa UC1 y UC3 en el propio núcleo. AC1–AC2 ofrecen otra compacidad con UC2. T01–T08 dan un contraste en unidades propias. El argumento de tasas JP1–JP9 y JQ1–JQ4 da errores de potencia para el perfil, la varianza y el segundo orden, sin afirmar una tasa de convergencia del paisaje.

**Las presiones por separado.** Para los dos excesos de (OrdenPresiones), Q20–Q21 dan el coeficiente $\chi^2/48$ al dividir por $\lambda^2w_\lambda(r)$ usando la tangente cuadrática. Con $w_\lambda(r)/\lambda\to2v''(r)$ se obtiene $\chi^2 v''/24=\sigma^3/12$ en escala cúbica. Q22 y Q23 llegan al mismo coeficiente directamente desde un promedio de la velocidad, sin utilizar GUE. Q24 contrasta la constante después de A09.

## 11. Error a tiempo finito para la semilla y el campo

La comparación de (Masas) se efectúa bajo la ley de los relojes ordinarios, con precio determinista en un compacto interior y fase determinista en $[0,1)$. Se promedian el nivel y la entrada browniana al probar esa comparación. En los resultados siguientes las consultas y los parámetros son deterministas. Las cotas son uniformes en ellos antes de elegir los relojes. Las pruebas parten de estimaciones a tiempo finito y de la ley del paisaje de referencia. Ninguna usa como hipótesis la identificación del límite de OSBD.

**Una semilla.** Fijemos $K>0$. Usamos las coordenadas de (UnidadesKPZ), añadiendo la fase antes de tomar la parte entera. En la notación del suplemento $A$ es el campo crudo y $A^{\rm fin}$ su versión con piso. Tomamos cualquier número finito $m$ de destinos $|y_i|\le K$ con umbrales reales $b_i$. Para $X_i=A_{0,1}(0;y_i)$ o $A^{\rm fin}_{0,1}(0;y_i)$, [LG1–LG8](#cQ154) dan constantes $C,\zeta>0$ independientes de $m$ tales que
$$
 \left|\mathbb P\{X_i\le b_i\ \forall i\}
   -\mathbb P\{\mathcal L(0,0;y_i,1)\le b_i\ \forall i\}\right|
       \le C T^{-\zeta}.
 \tag{SemillaLG8}
$$
Esto incluye la distancia de Kolmogórov a GUE de la semilla con centro $Tg((k-1)/T)$ en la dirección efectiva. Para un vector de dimensión fija con piso se deducen tasas de potencia para $W_p$ de cada orden fijo $p\ge1$ y para los momentos. En la prueba se intercambian intervalos diádicos. La entrada de referencia al intervalo que se cambia tiene ya la ley de Airy. Su remuestreo como puente por encima de la segunda línea permite pagar las barreras en (Masas). La [revisión](#cQ155) distingue el costo de descondicionar y la pérdida al aumentar la dimensión del transporte.

**Varias entradas.** Sea $\mathcal K$ un compacto en las cuatro variables con $s<t$, y $\widetilde A$ el campo interpolado. Fijemos $1\le p<\infty$. Se usa la norma uniforme en $\mathcal K$. Las [pruebas de LM12](#cQ151) y [LC4](#cQ152) dan para $W_p$ un error $C(\log\log T)^{-\theta}$ con $0<\theta<1/70$ y $0<\theta<1/24$, respectivamente. La primera vía reduce el número de pares necesarios limitando los saltos en cada intervalo elemental. La segunda paga la energía de un cambio de ley según el número de orígenes distintos. Ambas usan la [estimación de la columna en tiempos variables](#cQ146) y la [comparación para una sola entrada](#cQ147).

La [prueba por separación de entradas](#cQ161) permite iniciar el intercambio con espigas sin inclinar el horizonte. Existe un $a>0$ tal que para $v$ suficientemente grande, $T\ge\exp(v^a)$ y a lo sumo $v$ pares de abscisas de módulo $\le v$, (Hoja-log) compara sus valores simultáneos de $A^{\rm fin}_{0,1}$ con los de la hoja del paisaje. El error para tests acotados por uno y 1-Lipschitz en la norma máxima es $\le C/v$, sin separación mínima. La [composición de intervalos](#cQ150) y el [cálculo de los exponentes](#cQ162) dan para cada $0<\theta<1/(a\max(16,3+p))$
$$
 W_p\left(\operatorname{Ley}(\widetilde A|_{\mathcal K}),
           \operatorname{Ley}(\mathcal L|_{\mathcal K})\right)
       \le C_{p,\mathcal K,\theta}(\log T)^{-\theta}.
 \tag{CampoLY8}
$$
En el acoplamiento vale el mismo orden para la norma $p$ del supremo del error del campo con piso. El campo crudo coincide con él en el acceso simultáneo, con excepción de probabilidad exponencialmente pequeña en $T$. Los valores $-\infty$ impiden en general estimar una norma del crudo sin restringir el suceso. El exponente $a$ se elige por existencia.

**El papel de tres geodésicas.** La incompatibilidad se acota por dos sucesos. En uno hay coincidencia con un horizonte y se comparan tres tramos brownianos. En el otro dos incrementos estrictos implican la presencia de tres geodésicas disjuntas. La representación bilateral de la hoja permite separar por asociación condicional la doble variación y el contacto. Para cubrir este paso basta [LT4](#sQ157-4). En duración uno la pérdida de exponente de $3/2$ a $1.49$ deja margen para la suma.

Independientemente de esa aplicación, [LT8](#cQ159) y su [revisión](#cQ160) acotan por $Cv^3h^{3/2}$ la probabilidad de tres geodésicas del paisaje disjuntas dos a dos en tiempos interiores, entre ventanas de radios $h\ge0$ y $v\ge1$ en tiempos cero y uno. Sus centros deterministas son arbitrarios y se admiten extremos compartidos. Intervienen una [parada de tres puentes](#cQ156) y un [control integrado de los extremos](#cQ158). El argumento para (CampoLY8) prescinde de este refuerzo.

## 12. Una tasa de potencia para el campo completo

Se mantienen la ley ordinaria, el precio en un compacto interior y la fase determinista común de la [sección anterior](#sR-11). El número de pares de posiciones puede crecer con el horizonte de observación. La ley conjunta de OSBD se estima comparándola con la del paisaje de referencia sin presuponer la convergencia cualitativa.

**Teorema de la hoja y del campo.** Para $u$ grande, sea $D$ cualquier lista determinista de a lo sumo $u$ pares $(x_i,y_i)$ con $|x_i|,|y_i|\le u$, sin separación mínima. Existen $a,C>0$ tales que para $T\ge u^a$
$$
 d_{\rm BL}\big(\operatorname{Ley}(A^{\rm fin}_{0,1}|_D),
           \operatorname{Ley}(\mathcal L_{0,1}|_D)\big)\le C/u .
 \tag{HojaLW7}
$$
Se usa la norma máxima en la lista. Para cada compacto $\mathcal K$ de las cuatro variables en $s<t$ y cada $1\le p<\infty$ hay $C,\zeta>0$ tales que
$$
 W_p\big(\operatorname{Ley}(\widetilde A|_{\mathcal K}),
           \operatorname{Ley}(\mathcal L|_{\mathcal K})\big)
              \le C T^{-\zeta}.
 \tag{CampoLW9}
$$
La norma en el compacto es la uniforme. En el acoplamiento se tiene el mismo orden para la norma $p$ del supremo del error con piso. Para el crudo se restringe la comparación al acceso simultáneo, que falla con probabilidad exponencialmente pequeña en $T$. Se elige un acoplamiento para cada precio, escala, orden y compacto. Los exponentes son de existencia.

**Por qué importa la dimensión.** La [prueba a dimensión fija](#cQ166), LZ11, compara la probabilidad de un rectángulo inferior para los valores de la hoja, crudos o con piso, con error de potencia sin separación de posiciones en un compacto. Su exponente puede depender de la dimensión. La exploración espacial de los umbrales conserva intervalos donde se puede decidir la salida. En un solo ensamble de Airy se leerán las diferencias entre perfiles como máximos corridos. El [cálculo de la aceptación](#sQ167-6) permite usar una medida browniana común. Así se conserva la información necesaria para aplicar (Masas), aun con intervalos cercanos.

**El paso a listas crecientes.** La [expansión de tercer orden](#sQ168-3) se hace alrededor de máximos en una malla gruesa. Cada monomio fija a lo sumo tres índices para explorar los niveles. La derivada se evalúa en el vector entero, omitiendo en los máximos corridos las actualizaciones interiores a los intervalos elegidos. Los pesos de integración conservan los niveles verdaderos en los índices activos. En grado uno la única consulta es su propia base, por lo que se retiene la prueba de salida exacta y se gana otro factor pequeño por la diferencia de derivadas.

Con $d=\ell^{3/2}$ la duración de la losa, $\beta=\ell^{0.485}$ y $r_0=\ell^{0.974}$, el costo por variación contiene
$$
 \beta^2 r_0^{0.55}=\ell^{1.5057}.
 \tag{MargenLW5}
$$
Se paga este costo en las listas verdaderas **antes** de enumerar sus valores posibles. Después se comparan por barreras las pruebas reducidas de cada lista. Los prefactores son polinomios fijos en $v=\ell^{-\epsilon}$ y el margen sobre $3/2$ permite elegir $\epsilon$ suficientemente pequeño para sumar las losas. La [segunda revisión](#cQ170) contrasta el orden de estos gastos con el número de variables que se codifican.

**Dos formas de cambiar la columna.** En LW9 se comienza por [un origen común](#sQ169-1). Entonces coinciden los perfiles de entrada y desaparece la variación que se quiere pagar. Esta estimación permite invertir la columna futura al mismo precio y transferir su condición de contacto mediante una rampa sobre una malla de paso $\ell^8$. El módulo para completar la ventana se aplica en la referencia. En LW11 se emplea en cambio (SemillaLG8) para la columna. La comparación de masas de LW9 admite otra simplificación. Se comparan OSBD y una copia de la referencia con el [mismo extremo inverso](#sQ171-5), conservando la misma traslación. Por la desigualdad triangular se prescinde de la identidad del adjunto. La [extensión a gráficos de barreras](#sQ171-6) conserva la fila de salida en la aproximación densa y permite integrar los tests con signo. En esta ruta LF8 reemplaza a LF6. LW11 conserva LF6. Ambas pruebas usan la separación de LY4.

**Cómo se pasa al campo.** La [composición sobre una malla](#sQ168-9) parte de $n$ losas de duración $1/n$ y paso espacial $n^{-3}$, con radio de orden $n^\delta$ para $\delta=1/24$. La matriz de una losa tiene $O(n^{6+2\delta})$ entradas. Se toma $u=n^\lambda$ con $\lambda>\max(7,1+p/3)$ en (HojaLW7). Basta elegir $n=\lfloor T^{1/(1+A_0)}\rfloor$ con $A_0$ suficientemente grande para asegurar $T/n\ge n^{A_0}$ y cubrir la precisión exigida en cada carta de precios cercanos.

En el acoplamiento se suman las distancias máximas entre matrices de cada losa, truncadas a uno. La esperanza de la suma es $O(n^{1-\lambda})$. Cuando la suma es menor que uno, el cambio del máximo sobre cadenas de la malla cuesta a lo sumo $n^{-1/3}$ en unidades del campo. En los fallos se usan momentos de orden $p'>p$ en un compacto fijo, eligiendo $(\lambda-1)(1/p-1/p')>1/3$. Tras la [verificación de los redondeos](#sQ170-9), el error total es de orden $O(n^{-1/3+\delta})$ en norma $p$ del supremo. Esto alcanza para (CampoLW9).

**Geometría de referencia.** Para $m\ge2$ fijo, sea $E_m$ el suceso de que existan $m$ geodésicas disjuntas dos a dos en tiempos interiores, con extremos en ventanas de radios $h,v$ a duración uno, $h\ge0$ y $v\ge1$. Se tiene
$$
        \mathbb P(E_m)\le C_m (v\sqrt h)^{m(m-1)/2}.
 \tag{VariasLK5}
$$
Se permiten extremos coincidentes. Los centros y radios se fijan determinísticamente o por datos independientes de la losa. La [prueba de LK5](#cQ164) ordena los acercamientos de líneas vecinas mediante palabras reducidas. La [revisión de los puentes](#sQ165-3) da un refuerzo uniforme en las puntas. La otra prueba, LK6, combina [la primera ventana en la hoja ordinaria](#sQ160-5) con la [recurrencia](#sQ165-6). Estas generalizaciones son independientes de los pasos necesarios para (CampoLW9).

## 13. Traslaciones y rectángulos sin restricción de dimensión

Sea $\mathcal S(x,y)=\mathcal L(x,0;y,1)$ la hoja de Airy con parábola. En un rectángulo compacto $D$ se puede sumar una función $f(y)$ absolutamente continua con derivada de cuadrado integrable en la proyección terminal. El costo en variación total para la ley de la hoja entera restringida a $D$ es a lo sumo $C_D(\|f\|_\infty+\|f'\|_2)$. Vale igualmente para la coordenada inicial. La [prueba de LV6](#cQ172) conserva un índice aleatorio que indica hasta qué línea del ensamble hay que desplazar.

**Teorema de traslación.** Sea $\mathcal K$ un compacto de consultas $q=(x,s;y,t)$ con $s<t$. Si $s<u<v<t$ en todo el compacto, sean $F=\mathcal L|_{\mathcal K}$ y $O$ los dos exteriores temporales completos, hasta $u$ y desde $v$. Para $\delta\in\mathbb R$ se tiene
$$
 d_{\rm TV}\big(\operatorname{Ley}(F+\delta,O),
                  \operatorname{Ley}(F,O)\big)
             \le C_{\mathcal K,u,v}|\delta|.
 \tag{TrasladaLV11}
$$
La cota es para la ley conjunta. En una ventana de radio $D\ge1$, el [control de la profundidad](#sQ174-3) da $\limsup_n\mathbb P(K_n>k)\le C e^{-ck}$ para $k\ge CD^3$, con $n$ el tamaño de la aproximación browniana. Se paga la traslación en cada ampliación de la ventana con un factor que contiene la raíz de la probabilidad del suceso de cambio. La suma permite quitar los recortes. En [O95](#o95), el defecto de composición tiene un átomo en cero y una traslación constante lo vuelve negativo. Así falla la extensión de LV11 a cualquier compacto.

**Rectángulos mixtos.** Para una familia determinista de consultas $q_i\in\mathcal K$ y restricciones con signos $\epsilon_i=\pm1$ y niveles reales $b_i$, se escribe $B(f)$ para la condición simultánea $\epsilon_i f(q_i)\le b_i$. Sea $\rho_p>0$ una potencia válida en (CampoLW9) para $1\le p<\infty$. Con la misma ley ordinaria, precio y fase se obtiene
$$
 \big|\mathbb P(B(\widetilde A))-\mathbb P(B(\mathcal L))\big|
        \le C_p T^{-p\rho_p/(p+1)}.
 \tag{MezclaLV15}
$$
Aquí $\mathcal K$ es arbitrario. Se cubre por un número fijo de grupos con signo y losa común. En cada grupo el supremo del exceso cae en una franja de ancho $\eta$ con probabilidad a lo sumo $C\eta$. Se equilibra este costo con $C_pT^{-p\rho_p}\eta^{-p}$. Para barreras superiores, [LV18](#cQ173) usa un solo competidor de la misma entrada. Las [lecturas con piso, cruda y condicionada](#sQ174-6) admiten pruebas estrictas y familias infinitas. El [control de medibilidad](#sQ175-9) se hace en las leyes completadas.

**Por qué no se paga el número de consultas.** Basta considerar una sola de las clases de signo y losa. Para los índices $i$ de esa clase definimos $Z=\sup_i(\epsilon_i F(q_i)-b_i)$. La traslación de $F$ en $\epsilon_i\eta$ cambia $Z$ en $\eta$. Aplicando (TrasladaLV11) al suceso $Z\le x$ se obtiene la franja $(x-\eta,x]$, incluso si el supremo no es finito. En las familias infinitas, el suceso de cota superior cerrada es intersección de cerrados en la ley continua de referencia. Si el supremo global pertenece a la franja, al menos una de las clases también tiene su supremo allí. Su número sólo depende del compacto. El mismo argumento hace despreciable la frontera en el paisaje. Para OSBD, en cambio, una cara cerrada y una abierta pueden tener masas distintas.

## 14. De la composición a una densidad condicional

Fijemos intervalos cerrados $[u_i,v_i]$ de longitud positiva, estrictamente separados. Ningún extremo temporal de consulta de $\mathcal K$ cae en esos intervalos. Observamos el campo $F$ de la sección anterior y las restricciones $O$ a cada franja exterior. Para $m$ intervalos y $z\in\mathbb R^m$ ponemos
$$
 a_i(q)=\mathbf1_{\{s<u_i<v_i<t\}},\qquad Az=\sum_i z_i a_i .
$$
Los desplazamientos se suman al componer. Supongamos que $X,Y$ son funciones borelianas del campo y del exterior, con $X$ en $\mathbb R^k$ e $Y$ en un espacio boreliano estándar. Pedimos $X(f+Az,o)=X(f,o)+Pz$ e $Y(f+Az,o)=Y(f,o)$ para todos $f,o,z$, donde la matriz $P$ tiene rango $k\ge1$.

**Teorema de regularidad.** Para $\xi\in\mathbb R^k$ vale
$$
 \mathbb E\left|\mathbb E(e^{i\langle\xi,X\rangle}\mid Y)\right|
       \le C\exp(-c|\xi|^{3/13}).
 \tag{AlturasLV25}
$$
Casi seguramente la ley condicional regular de $X$ dada $Y$ admite una densidad de Gevrey de orden $13/3$. La [prueba de las diferencias repetidas](#sQ177-3) divide una losa en $N$ partes. En una ampliación de radio $D$ el costo de $N$ diferencias de paso $h$ es a lo sumo $(C|h|N^3)^N D^{4N}e^{-cD^3}$. La suma en radios diádicos da $(C'|h|N^{13/3})^N$. Elegir $N$ según la frecuencia da el exponente de Fourier.

**Un bosque de tiempos.** Tomemos un grafo simple con tiempos distintos como vértices y sin ciclos no orientados. En cada arista se observa una altura que aumenta en $b$ al sumar $b$ al perfil. Se puede condicionar en las formas de todos esos perfiles. Hay rango pleno porque cualquier asignación de incrementos en las aristas se integra a un potencial en los vértices. La [objeción O96](#o96) exhibe un ciclo para el que falla la conclusión condicional.

**Cajas locales.** Supongamos además que las alturas son 1-Lipschitz en la norma uniforme y que hay $k$ aristas. Sean $X_T$ las mismas observaciones de OSBD interpolado, $p_X$ la densidad continua sin condicionar y $Q_r(b)$ el cubo de centro $b$ y lado $r\le1$ paralelo a los ejes. Para $0<\eta\le r/4$,
$$
 \left|r^{-k}\mathbb P(X_T\in Q_r(b))-p_X(b)\right|
 \le C_p\left(r^2+\frac{\eta}{r}+
                \frac{T^{-p\rho_p}}{r^k\eta^p}\right).
 \tag{CajasLV27}
$$
El [error absoluto](#sQ177-5) tiende a cero si $r\to0$ y $rT^{p\rho_p/(p+k)}\to\infty$. La cota es uniforme en el centro, para tiempos en un compacto con separación mínima positiva y posiciones en una caja fija.

**Cómo se elige la escala.** La corrección cuadrática proviene de la simetría central del cubo y de la cota sobre la segunda derivada de $p_X$. El borde de espesor $\eta$ cuesta $O(\eta r^{k-1})$ antes de dividir por volumen. El último término de (CajasLV27) es la probabilidad de un error mayor que $\eta$ en el acoplamiento, dividida por ese volumen. Tomar $\eta/r=(T^{-p\rho_p}r^{-p-k})^{1/(p+1)}$ equilibra ambos costos. Esta aproximación se refiere a observaciones no condicionadas y no da un error relativo en centros donde $p_X$ es pequeño. El [estudio en la escala entera](#c263) requiere información adicional.

## 15. Colas brownianas, dos huecos y niveles de la hoja

**Horizonte para una lista.** Sean $b_1,\ldots,b_k$ brownianos bilaterales anclados, independientes y de varianza dos, con derivas estrictamente crecientes. Escribamos $[h]=h-h(0)$ y
$$
 L_f g(t)=f(t)+\max_{z\le t}(g(z)-f(z)),\qquad
 U_i=[L_{b_1}\cdots L_{b_{i-1}}b_i].
$$
Para un paisaje independiente y $\mathcal L_s h(y)=\sup_x(h(x)+\mathcal L(x,0;y,s))$ se tiene
$$
           \big([\mathcal L_s U_i]\big)_{i=1}^k
                 \stackrel{\rm ley}=(U_i)_{i=1}^k,\qquad s>0 .
 \tag{HorizonteLX5}
$$
La proyección a cualquier sublista da la misma construcción para sus derivas. La [inversión de una cola](#sQ179-2) y el [intercambio en una fila común](#sQ179-3) se aplican antes de pasar al límite de la hoja. En LX6 se emplea esta prueba en lugar de R08 y LU2. Para la [marginal reanclada](#cQ181) basta una sola cola, que da LX30.

**Dos huecos.** En el paisaje sean $H_i,H_j$ los perfiles de dos orígenes $x_i<x_j$ a un tiempo intermedio y $G$ la columna desde ahí al destino. Consideremos $I=[z,z+q]$ y el suceso de que $H_j-H_i$ aumente en $I$ y $H_i+G$ en $z$ esté a menos de $c_0 q^{0.49}$ de su máximo en radio $V^{-30}$. Con duraciones en $[V^{-1},1]$, coordenadas acotadas por $V\ge2$, $q\le V^{-B_0}$ para $B_0$ grande y $\log(1/q)\le V$, la probabilidad cuesta a lo sumo $CV^Cq^{1.59}+C_mV^{-m}$ para cada $m$. Se controlan [dos mínimos de huecos](#cQ180) en un único ensamble invertido. Esta comparación reemplaza a LY4 en LX21.

**Marcas locales.** Para una lista finita de orígenes que incluye el cero escribamos $H=\mathcal S(0,\cdot)$ en una ventana $[l,r]$. El origen $a\ne0$ se lee desde $y_a=l$ si $a>0$ y desde $y_a=r$ si $a<0$. Hay niveles $c_a$ y marcas $K_a$ tales que
$$
 \mathcal S(a,y)-H(y)=
 \max\left(c_a,\sup_{(u,b)\in K_a,\ u\text{ entre } y_a\text{ e }y}
                    (b-H(u))\right).
 \tag{MarcasLX19}
$$
Se incluyen ambas puntas. Los [menores y los máximos corridos](#cQ182) preservan la ley de puente de $H$ sobre la segunda línea al fijar los niveles, las marcas, las líneas inferiores y el exterior. Se puede omitir una actualización interior y [recuperar los valores requeridos](#sQ183-4). Con LX20 en lugar de LZ6, LX21 conserva la potencia del campo.

**El papel de los niveles absolutos.** En (MarcasLX19) se usa $c_a=\mathcal S(a,y_a)-H(y_a)$ y las marcas pueden cerrarse hacia abajo. Para una barrera superior $e$ de la diferencia en $y$, la condición incluye $c_a\le e$. Además se exige $H(u)\ge b-e$ en cada marca recorrida. Una barrera inferior introduce una existencia de marca o la posibilidad $c_a\ge e$. De ahí la importancia de [preservar las puntas](#sQ183-5) al unir ventanas. La ley de puente es de varianza dos y se condiciona a permanecer estrictamente por encima de la segunda línea. La [convención de saltos](#o97) admite movimientos simultáneos en el inicio.

## 16. Qué determinan las acciones sobre espigas

**Teorema de operadores.** Tomemos entradas $f$ de soporte finito no vacío en los racionales, con alturas racionales y valor $-\infty$ en el resto. Los tiempos y las observaciones son racionales. Sean $K_{s,t}$ operadores aleatorios sobre estas entradas, con $K_{s,s}$ identidad. Supongamos que se cumplen cuatro condiciones.

1. Para $s<t$ y cada $f$ la salida tiene la ley del perfil obtenido del paisaje.
2. Los operadores de cada familia finita de intervalos cerrados disjuntos son conjuntamente independientes.
3. Si $s\le r<t$ y $g\le K_{s,r}f$, entonces $K_{r,t}g\le K_{s,t}f$, casi seguramente en cada caso, con orden en todas las posiciones racionales.
4. Para $s<t$ y $a$ racional se tiene $K_{s,t}(f+a)=K_{s,t}f+a$.

En el mismo espacio existe un paisaje dirigido continuo $\mathcal L$ tal que casi seguramente para todos los índices con $s<t$,
$$
 K_{s,t}f(y)=\max_{x\in\operatorname{supp}f}
           \{f(x)+\mathcal L(x,s;y,t)\}.
 \tag{OperadoresLX27}
$$
La igualdad se extiende a $y$ real si las salidas son continuas. En LX29 se aplica esta identificación con LX28 en lugar de L25 y LX30 en lugar de R08. Se llega así a la ley del campo de OSBD sin identificar un horizonte conjunto.

**El argumento de contraste.** La [extensión algebraica](#sQ184-2) admite ambos infinitos por [O99](#o99). Para dos entradas fijas de acciones integrables en un destino, $K$ el operador en ese intervalo y $P$ la acción del paisaje de referencia, se obtiene para $a\ge0$
$$
 \mathbb E (|Kh-Kg|-a)^+\le \mathbb E (|Ph-Pg|-a)^+.
 \tag{ContrasteLX24}
$$
Para el exceso positivo basta comparar con $K(h\vee(g+a))-K(g+a)$. Su esperanza se calcula por leyes individuales y la referencia respeta los máximos. Se intercambian $g,h$ para el otro signo. El [intercambio de losas](#sQ184-4) cancela el término lineal. La separación de LX13 deja, al sumar, una potencia $0.0543-(C+1)\epsilon$ que se hace positiva.

**Alcance de la comparación externa.** LX27 recupera el enunciado 1.3 de [Dauvergne y Zhang v3](https://arxiv.org/html/2412.13032v3#S1) con la ley de su fórmula (6). En [O98](#o98) se cuestiona un paso del lema 3.2 que interviene en la prueba del teorema 1.1. El orden de rectángulos inferiores y la igualdad de marginales pueden coexistir con dependencia distinta. El ejemplo refuta esa inferencia aislada. La caracterización a partir de la ley multitemporal de una sola fila sigue fuera de este argumento.

En efecto, sean $U,V$ uniformes independientes en $[0,1]$. Los vectores $(U,U)$ y $(U,V)$ tienen idénticas marginales y probabilidades de rectángulos inferiores $\min(s,t)$ y $st$ en el cuadrado. La primera probabilidad domina a la segunda. Pese a ello, las probabilidades de que ambas coordenadas superen $1/2$ son $1/2$ y $1/4$, respectivamente. En (ContrasteLX24) se compara una función positiva concreta y la propiedad algebraica de los máximos permite calcular la esperanza del mayorante por separado para cada entrada. La [prueba de la suma](#sQ184-7) sólo necesita este contraste.
