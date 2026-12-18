# Revisión adversarial de la edición integrada

**13 de diciembre de 2026.** Revisé la [portada](portada_eje.md), las transformaciones de [edición](edicion_eje.py), el [generador](consolidar_general.py) y los pasajes correspondientes del [manuscrito](manuscrito_eje.md). Incluí los dos cambios adicionales de [36, §2] y [41, §1] disponibles en la edición en memoria. Identifico las versiones en §9.

**Dictamen.** Son válidas las sustituciones matemáticas auditadas, en particular la identificación por BBO, la asociación de los puentes, la calibración de las dos constantes, el cambio de centro provisional y la pendiente de [60, (1)]. No encontré una implicación inválida en las demostraciones modificadas de la convergencia puntual o del campo. **En la edición regenerada se corrigieron los cuatro puntos de portada de §1.** Comprobé la nueva redacción sobre la ley al condicionar, la medibilidad de las interpolaciones, la selección de ventanas y la dependencia de [47, §3]. En §7 doy una justificación para usar la misma receta de dos diferencias de medias incluso por debajo de la altura base.

Esta auditoría controla los cambios y sus interfaces. Para los resultados que no se modificaron verifico las hipótesis en los usos indicados. El detalle adicional de los ensayos de [28]–[31], [35], [38], [41]–[42] y [52]–[53] está en la [auditoría de puentes](auditoria_integral_puentes.md). El dictamen no deriva de que haya habido revisiones anteriores.

## 1. Cuatro objeciones a la primera portada, resueltas en la edición regenerada

Explico por qué eran necesarias las precisiones y qué verifiqué en la versión corregida. Las referencias a la redacción inicial de la portada corresponden a la versión cuyo resumen SHA-256 empieza por 857c187f.

### 1.1. Ley al condicionar

En la última fila de la tabla de convenciones inicial se leía que, en los acoplamientos, se conserva la ley de cada factor al condicionar en los otros. Esa propiedad implica independencia respecto de la familia de los otros factores. Ya falla en el acoplamiento diagonal de una Bernoulli no degenerada consigo misma. En [36, §2] una copia auxiliar comparte los incrementos del tubo con el ambiente original. Un incremento en un intervalo determinista de longitud positiva dentro del tubo tiene varianza positiva y queda determinado al revelar el original. También en [58, §3] el vector de observaciones es función de los relojes que se reconstruyen.

La formulación corregida tiene el siguiente contenido.

> En los productos de factores independientes se conserva la ley del factor ensayado al fijar los demás. Cada acoplamiento auxiliar preserva las marginales especificadas. Las elecciones adaptativas se justifican por uniformidad simultánea previa o por una desintegración explícita.

La nueva redacción de [36, §2] precisa que las copias se construyen **independientes entre sí**. Para la coincidencia con el campo original se aprovecha precisamente la dependencia de cada copia con él. En [28] y [35] se identifica la ley condicional de los interiores, que cambia al imponer los pisos.

### 1.2. El campo crudo y las interpolaciones

En la primera versión del teorema B se permitía un perfil distinto en cada evaluación y luego se afirmaba convergencia en ley de las interpolaciones. El supremo de (DL) incluye todos los perfiles punto por punto porque se reduce a dos errores medibles. Para la afirmación en ley de funciones continuas se restituyó la hipótesis de [59, §1]. La afirmación válida, ahora explícita, es la siguiente.

> En mallas deterministas de paso tendiente a cero, para toda elección de perfiles medible en los vértices, las interpolaciones multilineales del campo centrado y escalado, usando cero en los vértices no admisibles o no finitos, convergen en ley en $C(U)$ con la topología uniforme en compactos.

La distinción tiene contenido. En una malla que incluya $(0,0;0,1)$ con $K$ entero, la caja tiene más de una columna. En el evento de que no haya marcas en esa caja, de probabilidad positiva para cada índice, la semilla da cero como valor de interpolación por inviabilidad y el plano da $-K g(\ell)/\sigma\ne0$. Usar uno u otro según la pertenencia de una uniforme independiente a un subconjunto no medible de $[0,1]$ puede producir una evaluación sin ley. Sobre el evento anterior la falta de medibilidad subsiste incluso en la compleción, por secciones del producto. La conclusión gráfica con el supremo de (DL) sigue intacta. En [59, §6] se explica además cómo conservar la conclusión para selecciones medibles que usan aleatoriedad externa.

### 1.3. Factor de las puntas y costo de selección

En el punto 3 de la estructura inicial se omitían dos precisiones. [34, (7)] da una **cota superior** por sitio, con un factor que depende de las puntas. En [35, §5] se vuelve polilogarítmico mediante (12) y la elección de $q_0$. Por ejemplo, si una punta exterior de la brecha vale cero, el indicador de las celdas libres tiene probabilidad cero bajo el puente. No puede haber una equivalencia de órdenes por sitio en tal generalidad.

Además [35, (9)] acota la probabilidad de **selección en $q$ junto con (8)**. La mera selección no da la condición de proximidad al máximo necesaria para [31, (6)]. Se descarta el fallo de (8) sólo cuando hay contribución, mediante (4)–(5) y las oscilaciones. La formulación corregida recoge las dos distinciones.

> Por posición fija, [34, (7)] acota el valor signado por $C d q^{-5/2}$ con el factor de las puntas, polilogarítmico en la aplicación de [35, (12)]. Al integrar en el nivel se paga a lo sumo un polilogaritmo por $\sqrt q$. La probabilidad de seleccionar $q$ y satisfacer las condiciones exteriores de [35, (8)] es a lo sumo un polilogaritmo por $q^2/N^4$.

### 1.4. Qué se sabe a la altura nueva

El primer punto de la iteración agrupaba la aproximación de perfiles de [47] con las consecuencias de las hipótesis en alturas menores. [47, §3] **requiere también (B) en la propia altura** para identificar la ley límite de una salida. Con las alturas menores se prueba [47, (1)], la oscilación. Aplicar [47, (2)] a la altura que todavía se está construyendo sería circular.

El paso real en [52, §3] usa un flanco de altura $\gamma t<m$ donde (B) ya está disponible. En [54, §3] el flanco real a la derecha del separador es una franja propia del producto. En [54, §4] los demás flancos ya son de referencia. No aparece la circularidad. Ahora se precisa en la portada que [45]–[47, §2] dan momentos, localización y oscilaciones desde alturas menores, y que [47, §3] identifica salidas al disponer de (B) en la franja considerada.

La frase regenerada de [29, §4] explicita también el alcance de la aplicación posterior de [52, §3]. Se necesita un flanco largo **único hasta una punta**, la condición sobre la fracción mínima y el orden de límites de esa sección. Una franja contigua interrumpida por un corte restringido no da por sí sola ese resultado.

## 2. Fuentes de [28] y ley de [30]

### 2.1. Orden y transformación

En la [Def. 2.1 de Biane, Bougerol y O'Connell, p. 3](https://arxiv.org/pdf/math/0403171v2#page=3) tomo la raíz $\alpha=e_i-e_{i+1}$ y la forma $\alpha^\vee(x)=x_i-x_{i+1}$, con $\alpha^\vee(\alpha)=2$. El operador resta a la coordenada $i$ el mínimo acumulado de la diferencia y lo suma a la coordenada $i+1$. Para caminos con origen cero coincide con [DOV, (17)–(18), p. 22](https://arxiv.org/pdf/1812.00309v7#page=22), pues cada paso conserva el origen cero. La palabra reducida es la de la inversión total. El [Teo. 5.6 de BBO, p. 25](https://arxiv.org/pdf/math/0403171v2#page=25) da la ley en la cámara decreciente, con semigrupo explícito en [BBO, (5.1)–(5.2), p. 21](https://arxiv.org/pdf/math/0403171v2#page=21). La prolongación a la entrada común está incluida allí. La proyección ortogonal de un browniano estándar al hiperplano de suma cero es estándar en ese hiperplano. Se repone la componente diagonal independiente, que no cambia los mínimos de diferencias.

Para puntas estrictas $p,q$ a tiempos positivos el cambio de ley de las trayectorias lleva el cociente $h(q)/h(p)$ del Vandermonde y la condición de no chocar. Tras fijar las puntas, el cociente se cancela. Al fijar las líneas inferiores queda para las otras el orden entre ellas y el piso de la primera línea fijada. La propiedad de Markov da independencia de los interiores disjuntos al fijar las puntas y los restantes datos exteriores. La reparametrización por $2m^{-1/3}$ en tiempo y $m^{1/6}$ en altura da varianza dos, con el mismo orden al sustraer la recta común. La errata de [DOV, p. 14](https://arxiv.org/pdf/1812.00309v7#page=14) sobre los valores iniciales $i\epsilon$ y la cámara decreciente no entra en esta deducción.

[DOV, Prop. 4.1, p. 23](https://arxiv.org/pdf/1812.00309v7#page=23) preserva el valor desde la fila $m$ a la $1$ para entradas no negativas. Se trasladan los dos argumentos juntos para cumplirlo. Los máximos con llegada a $i>1$ usados para la recursión se definen en el ambiente transformado. Es crucial que no se invoque la preservación de dichos máximos con llegada intermedia.

### 2.2. Tiempos de salto y mezcla

En [DOV, Lema 7.1, (47), p. 36](https://arxiv.org/pdf/1812.00309v7#page=36) la trayectoria es la óptima **extrema derecha**. Conviene usar esta expresión en lugar de «última trayectoria óptima» en [28, §1]. Para $K$ compacto en $(0,\infty)\times\mathbb R$ y $a$ fijo, la consecuencia necesaria es
$$
 \lim_{k\to\infty}\limsup_{m\to\infty}
 \Pr\!\left\{\sup_{(x,y)\in K}T^m_{k+1\to k}(x,y)
                           \ge 1+2a m^{-1/3}\right\}=0 .
$$
En efecto el módulo del coeficiente de $\sqrt k$ en el término negativo de (47) está separado de cero en $K$. Por la [convención (32), p. 30](https://arxiv.org/pdf/1812.00309v7#page=30) los límites superiores de las probabilidades de error relativo mayor que la mitad de esa cota inferior son sumables en $k$. La consecuencia vale con cualquiera de las dos constantes **positivas** uno o dos en la normalización impresa de $\widehat Z$ y de $\widehat y$. Ni una tasa en $m$ ni la fórmula (65) para un $y$ distinto de cero son necesarias. [DOV, Lema 3.6, p. 20](https://arxiv.org/pdf/1812.00309v7#page=20) permite usar sólo la pareja extrema que domina todas las del compacto.

La reducción al perfil de $k$ líneas usa la probabilidad de fallo como error de acoplamiento. No se condiciona la ley de puentes en el suceso de entrada temprana. En particular las $c_i$ en [28, §3] se leen en el pasado y el conjunto de parámetros de la mezcla es tenso en la región de puntas estrictas por [DOV, Teo. 2.1, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15). La compacidad en variación total para una salida usa además la rampa de [28, §2]. Un cambio de tiempo aislado podría cambiar la variación cuadrática. El cambio $a_m P_m(x/a_m^2,y/a_m^2)$ sí conserva la varianza local, aun con $a_m$ variable en un compacto positivo. En [52, §2] la aplicación se hace a tope fijo antes de retirar ese tope por [48].

### 2.3. Independencia necesaria en [30]

Ambas entradas pueden depender entre sí. Se fijan juntas antes de muestrear los ambientes y sus auxiliares. Si sólo se exigiese independencia de cada entrada y su propia franja se podría tomar como entrada de cada una una observación no degenerada de la opuesta. El par de entradas revelaría entonces información de ambos ambientes.

La reflexión estacionaria para dos movimientos de varianza $v$ con diferencia de derivas $d>0$ tiene brecha exponencial de parámetro $d/v$. El regulador es la mitad del tiempo local derecho, con factor de ocupación $v/\epsilon$. Al invertir el tiempo, el ruido reconstruido y la suma independiente de los conductores dan la independencia del pasado de incrementos de $U$, la brecha en el sitio y los incrementos futuros originales. Se aplica a $v=2$ y $d=2D$. El par $L,U$ comparte ruido y no requiere independencia mutua.

En [30, (6)] el ensayo pasado con $U$ y $B^-$ cuesta a lo sumo $K r$. La prueba futura de que crezca $U-L$ cuesta a lo sumo $D(C\sqrt T+2DT)$ por la brecha exponencial y los incrementos futuros. El producto se justifica porque el $B^-$ externo es independiente **del ambiente y de los auxiliares** de la primera cara, con ambas entradas prefijadas. En [31] se toma en la cara opuesta y queda también $B^+$ independiente de los datos usados en el pasado. Es una independencia de incrementos en un sitio determinista, antes de imponer el acierto de la comparación. La nueva frase de [30] resuelve la ambigüedad.

## 3. Asociación en [31, §2.2]

Ensayé la prueba nueva empezando en la densidad de malla. Las puntas son estrictas para los dos puentes que se condicionan. Si $s\le s'$ y $t\le t'$, para toda convexa finita $\psi$,
$$
 \psi(s-t)+\psi(s'-t')\le \psi(s-t')+\psi(s'-t).
$$
Se compara el incremento de $\psi$ de longitud $s'-s$ en dos puntos. Por tanto $\exp(-\psi(s-t))$ cumple la desigualdad multiplicativa en el retículo. Esto se aplica tanto a las transiciones con $\psi(z)=z^2/(4\Delta t)$ como a la penalidad de inversión del orden con $\psi(z)=M z_+$. La asignación de coordenadas en esta última es $s=x_2$, $t=x_1$. Los factores univariados de las puntas son inocuos. El producto de todos ellos tiene densidad positiva y es integrable, también después de fijar cualquier última coordenada, por la cota gaussiana.

Sean $\mu_t$ las leyes de las primeras coordenadas dada la última igual a $t$. Para $t'>t$ el cociente normalizado $\rho=d\mu_{t'}/d\mu_t$ es creciente. Se aplica la desigualdad multiplicativa a $(x,t')$ y $(y,t)$ para $x\le y$. Para una función creciente acotada $F(x,t)$,
$$
 \mathbb E_{\mu_{t'}}F(x,t')
 \ge\mathbb E_{\mu_t}[\rho F(x,t)]
 \ge\mathbb E_{\mu_t}F(x,t).
$$
La última desigualdad es la asociación inductiva con $\rho\wedge R$, seguida de convergencia dominada por una constante por $\rho$. La ley en una coordenada es asociada por la identidad de covarianza con copia independiente. Descomponer la covarianza respecto de la última coordenada completa la inducción. La penalización evita dividir por una densidad que se anula en parte del espacio.

Hay tres pasos de límite distintos.

1. Con la malla finita se toma $M\to\infty$. Por dominación queda el orden en la malla, con denominador positivo.
2. Se usan mallas anidadas densas. El evento límite es orden débil en todo el intervalo. Para puntas estrictas tiene probabilidad positiva por soporte y coincide casi seguramente con orden estricto por [28, §2]. El interpolante lineal conserva el orden de las coordenadas y aproxima uniformemente cada trayectoria continua. Aplicar la desigualdad a funciones crecientes continuas acotadas de los interpolantes y pasar al límite da la asociación de trayectorias.
3. Si $E$ es creciente boreliano y $K\subset E$ compacto, $K^\uparrow=\{y:\exists x\in K,\ x\le y\}$ es cerrado por extracción de una subsucesión de testigos y está contenido en $E$. Si $x\le y$ y $z\in K^\uparrow$, entonces $z\vee y\in K^\uparrow$ y $\|z\vee y-y\|_\infty\le\|z-x\|_\infty$. Así la distancia a $K^\uparrow$ decrece y $(1-j\,{\rm dist}(\cdot,K^\uparrow))_+$ da una aproximación por funciones continuas crecientes. La regularidad interior de la probabilidad y la integración en niveles completan el paso boreliano. Este argumento también se puede efectuar dentro del espacio de trayectorias con las puntas prescritas.

Si $F$ es decreciente y $E$ exige superar un piso, se aplica la asociación a $-F$ y $\mathbf 1_E$. Queda $\mathbb E(F\mid E)\le\mathbb E F$ para probabilidad positiva. Cuando el techo es un tercer puente independiente se fija primero ese puente y luego se promedia. El sentido de la desigualdad es el requerido.

Por separado, al dividir el determinante triple por el del par y la transición libre del tercero, la diferencia de los promedios de $G'/F'$ de [31, §2.2] multiplicada por $\Delta_{23}F/G(y_3)$ cuesta a lo sumo $D_1^2 b(b-a)/(4l^2)$. Esto da (3), incluso al llevar la separación inicial del par a cero por límite con un aumento arbitrariamente pequeño del techo. La asociación con puntas estrictas no se invoca directamente en el evento de orden de dos puentes independientes desde un origen común, que es nulo.

En [31, §2.3] primero se usa el margen de cuerda de la primera curva **sobre la regularidad de la segunda**. Al integrar la primera sin piso queda una función decreciente de la segunda. Se suelta la regularidad antes de retirar el piso por asociación. En [31, §§3–4] el pasado se cobra con (5), sin fijar auxiliares dependientes del futuro transformado. Para el futuro se fijan las puntas de las dos ventanas de cada clase diádica determinista y se aplican las cotas de los dos interiores independientes. La sustitución de la cita en [38, §2] también es válida. Para horizontes en un compacto positivo basta acortar al mínimo en las condiciones necesarias y cambiar las constantes de los puentes. El orden de límites y las hipótesis sobre filas siguen siendo las de [38].

## 4. Desarrollo analítico de [33]–[34]

### 4.1. Proyección y orientación

Para la gaussiana de varianza $4j$ de [33], $\partial_x\partial_y k_j(0,0)=-2\phi''_j(0)=j^{-3/2}/(2\sqrt{8\pi})$. Se anulan los términos lineales en la derivada mixta por paridad. La diferencia respecto de su valor en el origen se domina por $Cj^{-5/2}(x^2+y^2)$, por la cuarta derivada. Integrar una o dos veces usa que $k_j$ se anula en ambos ejes. Las derivadas requeridas son de orden a lo sumo uno en cada argumento. Dividir por los pesos de las dos variables da la norma requerida, tanto para los pesos polinómicos de [33] como para los exponenciales de [34]. Para $k_n(a,\cdot)$ sólo se integra en la segunda variable. La tercera derivada está acotada por $Cn^{-2}$ uniformemente en $a$, lo que da la segunda línea de [33, (4)].

La recurrencia para $F_n$ es una convolución causal. En la diferencia hacia adelante de [33, §3], el término de empalme es exactamente $U_{\lfloor n/2\rfloor+1}Y_{n-\lfloor n/2\rfloor}$. Cuesta $C\eta n^{-5/2}$. La parte donde se diferencia $U$ cuesta $C\eta n^{-5/2}\log(2+n)$ y la otra $C\eta n^{-2}$. Se obtiene la contracción para $\eta$ pequeño. En [33, (7)] hay que pasar al cociente por la recta generada por $v$ **antes** de sumar el primer momento en $j$. Allí
$$
 \sum_{l,j\ge1}(l+j)\|A_l\|\,j^{-5/2}<\infty.
$$
Para $l+j>n/2$ la cola $l>n/4$ cuesta $O(\eta n^{-4})$ con la cota uniforme de $F$, y en $j>n/4$ se usa (6), obteniendo $O(\eta n^{-5/2}\log(2+n))$. Se alcanza la distancia $O(n^{-2})$ de $(I-S)F_n$ a la recta. La evaluación en uno es continua y vale uno en $v$, de modo que el escalar propuesto y la inversión de $I-S$ son válidos. El argumento no requiere identificar el bidual de $E$ con $E$.

En [33, (8)] las dos caras están a distancias comparables con $q$. Para $l\le m/2$ la variación del escalar de salida entre $m-l$ y $m$ es $O(lq^{-2})$, y el otro escalar cuesta $O(q^{-1})$. Para $l>m/2$ basta la cola $O(d m^{-4})$. El error total es $O(dq^{-3})$.

Escribiendo $D=A^Q-A^P$ y leyendo los factores en orden físico, la identidad para cualquier número fijo de series es
$$
 Q_1\cdots Q_j-P_1\cdots P_j
   =\sum_{i=1}^j P_1\cdots P_{i-1}(Q_i-P_i)Q_{i+1}\cdots Q_j .
$$
Aquí se omiten los $G$ fijos para aligerar la fórmula. Al desarrollar $h^P$ a izquierda y $h^{Q,-}$ a derecha se obtiene exactamente esta suma con pesos $x,y$ en los extremos. La simetría del núcleo de $G$ permite transponer la derecha. La inclinación de $W$ sigue siendo la del desplazamiento en la orientación original. Para las medidas de [34] la variación ponderada de (3) permite Fubini y suma absoluta de los productos sin signo. Así el escalar es $\mathcal C_Q-\mathcal C_P$ de [36, (1)], sin exigir simetría de las leyes. La definición de [36, (1)] usa sólo $A,G$, sin depender del ajuste que se demuestra después.

### 4.2. Conservar la distancia en la ley de una serie

Si $B,W$ están fijos, las condiciones de mínimos y puntas dejan un intervalo $I$ de longitud $\le 2\delta$. Para que sea no vacío hay que tener $|m_i-m_1|\le2\delta$ en cada celda posterior. Cada condición cuesta a lo sumo $C\delta$ dada la historia anterior, por la densidad acotada del mínimo relativo en una unidad. En $I$,
$$
 x\le-m_1,\qquad y=x+B(l)\le B(l)-m_l .
$$
Ambas cotas tienen momentos exponenciales uniformes por reflexión, aun sin independencia entre ellas. Cauchy–Schwarz permite el factor $(C\delta)^{(l-1)/2}$. El módulo de la inclinación tiene media $\exp(2(\Im\zeta)^2l)$ en la normalización holomorfa y uno con la normalización real. Es independiente de las condiciones previas sobre $B$.

El resto del ensayo para $D$ es la función de distribución del máximo con los dos perfiles $(-B+W)/2,(-B-W)/2$, evaluada en $x+\delta$. La integral de la diferencia de estas funciones en cualquier subintervalo tiene módulo $\le 2d e^{\alpha l}$ por la diferencia de dos pruebas positivas. El supremo más la variación de $f(x)g(x+B(l))$ en $I$ cuesta a lo sumo $(1+4\delta)\sup_I e^{x+y}$ en la bola unidad exponencial. Integrar por partes conserva $d$ sin pedir cercanía en variación total. El factor $2\delta$ de la longitud sólo se necesita para hacer pequeña la norma de cada ley individual. Se elige $\delta$ después de fijar $\alpha$ y se suman las series con el peso $e^{2l}$. Esta cuenta valida [34, (3)] también para la normalización real de frecuencia arbitraria.

### 4.3. Inversión y cancelación

Completar el cuadrado desplaza la gaussiana de varianza $4t$ en $4\lambda t$. La ponderación $e^{\lambda a-2\lambda^2 n}$ en $H_n$ cuesta a lo sumo un polinomio en $1+|\lambda|\sqrt q$ y un factor $e^{y/2}$ admisible en el peso exponencial. El peso decrece con la duración, incluso cuando $\lambda<0$, lo que sirve en la convolución y las diferencias de [33]. Usar signos opuestos en las dos puntas da, con $n+m=q$,
$$
 e^{\lambda(a-b)-2\lambda^2q}=e^{(a-b)^2/(8q)},\qquad
 \lambda=(a-b)/(4q).
$$
El término $m-l$ no exige una corrección creciente. La hipótesis $|a-b|\le2q$ asegura $|\lambda|\le1/2$.

Con $\theta=w/(4q)$ se tiene $|\theta|\le1/8$. Para $|\xi|\le1/4$ la inclinación $\zeta=\theta+i\xi$ pertenece al disco de radio $1/2$. El escalar holomorfo está acotado por $C d$ en el disco unidad y se anula a orden al menos dos. Por Cauchy, su módulo cuesta $C d|\zeta|^2$. Junto a [33, (8)] esto da [34, (8)]. En frecuencias $|\xi|\ge1/4$, extraer $e^{-\xi^2}$ de un tramo libre exterior de longitud $j\ge1$ deja al menos el descuento $e^{-j/16}$. Los otros tramos libres tienen el mismo descuento. Se puede cargar $e^{c_0 q}$ con $0<c_0<1/32$ y sumar las duraciones descartando la condición de suma total. Las series a ambos lados de la diferencia convergen geométricamente por (3), que deja el factor $d$ de la marcada. Los pesos de las puntas sobre los dos tramos exteriores dominan el peso conjunto porque sus duraciones suman a lo sumo $q$. Resulta (9).

Al invertir queda $e^{-w^2/(8q)}$. La integral de baja frecuencia, sin las ponderaciones de puntas, cuesta
$$
 C d\int_{\mathbb R}e^{-2q\xi^2}
      \big(q^{-3}+q^{-2}(\theta^2+\xi^2)\big)\,d\xi
 \le C d q^{-7/2}(1+w^2/q).
$$
Las dos densidades del denominador aportan $8\pi q$ y cancelan las exponenciales. De aquí sale exactamente $q^{-5/2}$ con el factor de puntas de (7). Los tramos libres positivos de ambos extremos producen convolución gaussiana en $W$, válida para todo $w$. Para las puntas de la brecha la reflexión da directamente la versión de puente, nula si $a=0$ o $b=0$. El precio incluye el indicador de las dos celdas libres. Dividir por la probabilidad de ese indicador cambiaría la estimación.

## 5. Del puente a la calibración y al producto

### 5.1. La marca en [35]

Con $Y=H+C$, $W=H-C$, $X=t-Y-\delta$, se comprueba el signo por la identidad
$$
 2(t-H(u)-C(v))=2\delta+X(u)+X(v)+W(v)-W(u).
$$
Para la ley recortada, la diagonal impone $X\ge-9\delta/8$. Si una punta del par está en celda libre y la otra pasa esa condición, el lado derecho es al menos $3\delta/8$ bajo [35, (3)], que supera la cota $\delta/4$ de $2D$. Entre dos series distintas hay una unidad de separación. Así se obtiene el producto sobre el buen módulo. Fuera de ese evento el producto auxiliar sigue definido y la cota por clases de niveles usa sólo la distancia. Para un comienzo de serie y longitud fijos, en el buen módulo los factores laterales son funciones de distribución de máximos en lados fijos. Cortar el número de longitudes a un polilogaritmo da [35, (6)]. La racha improbable de máximos cercanos se acota por unión sobre subconjuntos de pares disjuntos, lo que evita condicionar por la selección de los pares buenos.

Para cada sitio y radio **deterministas** se revelan las líneas desde la segunda y los tramos exteriores de las primeras. En cada orientación se conocen $X_2$ y el valor $u$ del regulador al entrar. La constancia equivale a que la primera curva quede sobre $X_2-u$. Bajo las dos constancias, la recursión al salir reconstruye los dos perfiles exteriores completos, de modo que pasar el ensayo de cuerda en el radio actual y fallar en todos los mayores se decide desde fuera. Ésta es la razón para usar el radio mayor. El evento de selección factoriza en un evento exterior y las dos restricciones individuales de piso. Quedan dos puentes independientes condicionados a los pisos. La comparación con los puentes sin pisos se paga usando [35, (4)] también para caminos rechazados.

Antes del cambio se cobra la selección junto con (8) por (9), y se retiran los fallos con contribución por (4)–(5). Después del cambio, para $u,v$ fijos de la lista de primeras y últimas celdas libres de [35, §5], las verificaciones de ausencia de celdas libres más exteriores quedan fuera de $(u,v)$. Las dos libertades en $[u,u+1]$ y $[v-1,v]$ quedan como indicadores en la esperanza interior. Las condiciones (11)–(12) sólo involucran nivel y puntas conocidas. Los procesos $X$ y $W-W(u)$ allí son puentes independientes de varianza cuatro con duración $v-u\asymp q$, por ortogonalidad de suma y diferencia de dos puentes independientes de igual varianza. La distancia de la marca a ambas puntas es comparable con $q$. Como $q_0\gg D_3^2$, se pueden usar [34, (7)] y el factor polilogarítmico de §1.3. Integración y suma sobre $u,v$ cuestan $\le K d q^{-2}$. Multiplicando por (9) y sumando sobre $O(\log N)$ radios y $\le K N^2$ sitios se obtiene $\le K d N^{-2}$.

### 5.2. De dónde sale el factor $1/2$ de [36, (3)]

En ausencia de marca la contribución que excede el tramo enteramente libre tiene las dos duraciones exteriores $a,b\ge1$. Integrar las puntas da $L_a(u)=2\Phi(u/(2\sqrt a))-1$. Su parte lineal $u/\sqrt{2\pi a}$, multiplicada por la análoga del otro lado y sumada en $a+b=r$, produce $uv/2+O(uv/\sqrt r)$, porque la suma de $[a(r-a)]^{-1/2}$ aproxima $\pi$ con ese error relativo. El resto cúbico en un factor y la cota lineal del otro cuestan $O(e^{u+v}/\sqrt r)$. La variación ponderada de $T_j$ cuesta $Cj^{-3/2}$ por convolución y pequeñez de las medidas de contacto. Sumando en $j\le n/2$ y pagando la cola para $j>n/2$ se obtiene [36, (3)] con error $O(n^{-1/2})$ uniforme. Alterar el factor $1/2$ cambiaría la curvatura calculada después.

### 5.3. Tubos de la hoja y módulo en [36, §2]

La precisión nueva de la edición en memoria es válida. En [DOV, Teo. 1.5, p. 7](https://arxiv.org/pdf/1812.00309v7#page=7) se recorren las etiquetas $0,\ldots,-m$ para una unidad de tiempo del paisaje. Son $m+1$ filas incluidas. Aquí se usa literalmente esa aproximación. En la normalización de [28] y la comparación de leyes de [53] se usa en cambio el [Teo. 1.3, pp. 3–4](https://arxiv.org/pdf/1812.00309v7#page=3) con $m$ filas. Ambas tienen el mismo límite de hoja a duración uno.

Para una diagonal $x=y=a$, trasladar el tiempo físico en $2a m^{-1/3}$ conserva los incrementos de cada fila y el orden de los óptimos derechos. En la coordenada transversal $(j+ms)/(2m^{2/3})$ el cambio correspondiente es exactamente $a$. La ley del máximo desvío de la diagonal es por ello la de la diagonal de cero a cero, ya en la aproximación. Sólo hace falta el módulo del [Teo. 1.7 en ese caso y la convergencia uniforme del Teo. 1.8, p. 8](https://arxiv.org/pdf/1812.00309v7#page=8). Se evita depender de la fórmula de escala general del Teo. 1.7. La cota desde las puntas para incrementos de longitud a lo sumo $1/2$ y el momento exponencial cúbico dan el fallo $C e^{-c\epsilon^{-6}}$ para radio $\epsilon^{-2}/4$. La convergencia uniforme a una función continua controla ambos límites laterales en cada salto, y el segmento vertical queda entre ellos.

El orden derecho en ambas puntas encierra simultáneamente todos los pares de cada cuadrado por las dos diagonales extremas. A cada fila, los incrementos de los tubos de intervalos separados son independientes porque pertenecen a intervalos de tiempo disjuntos. Al completar independientemente cada copia fuera de su tubo se conservan sus marginales y se obtiene independencia entre copias. Si el óptimo está confinado en ambas versiones del mismo cuadrado, sus valores coinciden en todo el cuadrado por restricción. La unión se hace antes de pasar al límite, con la familia finita de intervalos fija. La igualdad de restricciones es cerrada en la topología uniforme, de modo que el límite conserva la cota inferior de acierto por Portmanteau. Al aplicar este hecho en §3 se fija la partición determinada por los movimientos para cada nivel. Los intervalos son de extremos enteros y la cota es uniforme en su ubicación y longitud. No se ha postulado independencia exacta de restricciones de una sola hoja.

### 5.4. Curvatura, traslaciones y signo del ajuste

La cota parabólica uniforme procede de [DOV, Prop. 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) aplicada con duración uno en las coordenadas de la hoja original. Una ventana de tamaño polinómico en $\epsilon^{-1}$ sólo aporta logaritmos. En [36, §3] la unión por reflexión sobre todas las parejas de malla es suficiente. Un intervalo real de longitud $r$ se encierra en uno de malla de longitud $\le r+2\epsilon^2$. Con $r=\epsilon^2 z$ se controla
$$
 K\epsilon-r^2/\epsilon^3+K\sqrt{r+2\epsilon^2}+r
   \le\epsilon\sup_{z\ge0}\{K-z^2+K\sqrt{z+2}+\epsilon z\}
   \le K'\epsilon.
$$
Esto da (6) usando la diagonal para minorar. La variante $r+\epsilon^2$ escrita allí resulta cambiando la constante. Para $r\ge1$ la penalización cuadrática domina incluso una constante fija. El argumento es uniforme para $|\theta|\le1/2$.

Con $B=-Y$, $W=H-C+4\theta\,{\rm id}$, la condición $t=x+\delta$ deja la primera y última celda libres si $t\ge Y_\partial+\delta$. El término enteramente libre entra en $t\ge Y_*+\delta$. La contribución de la diferencia está en $[Y_*-\delta,Y_*+\delta]$. En ese intervalo se puede pasar a una sola hoja por §5.3, con costo $O(n e^{-c\epsilon^{-6}})$ en probabilidad para cada nivel y configuración de movimientos. En el buen módulo todo par que toque celda libre y todo cruce entre series pasan automáticamente. Las excepciones dentro del intervalo se integran en longitud $2\delta$, fuera se pagan por las cotas polinómicas de momentos. El extremo $x=0$ no resta nada porque $Y_\partial\ge0$. La integral es por tanto la esperanza de $Y_*+\delta-\max(M_\theta,Y_\partial+\delta)$ salvo un error de potencia arbitraria. Retirar la condición de puntas cuesta $O(n^{-1/2})$ por reflexión en el tramo restante, condicionando primero hasta tiempo uno y revirtiendo para la punta opuesta.

Por [DOV, Lema 9.1, p. 46](https://arxiv.org/pdf/1812.00309v7#page=46) con parámetro $\epsilon\theta$, el desplazamiento de salida es $s=\epsilon^3\theta$ y el término constante de $\mathcal S_\epsilon(u,v)-2\theta(v-u)$ es **positivo**, $+\epsilon^3\theta^2$. La adición de $C(-s)$ al recentrar el movimiento de salida tiene esperanza cero, sin necesidad de independencia con los incrementos trasladados. Los dos dominios admiten la diagonal en $[1,n-1]$. Un cambio efectivo requiere $Y_\partial$ a distancia polilogarítmica de $Y_*$ y cuesta en media $\le K n^{-1/2}$ más el error de potencia arbitraria. Como $n=\lceil\epsilon^{-L}\rceil$ con $L$ elegible para cada precisión, (3) y (5) dan
$$
 \mathcal C_{J^\epsilon}(\theta)-\mathcal C_{J^\epsilon}(0)
       =-2\epsilon^3\theta^2+O_R(\epsilon^R).
$$
Los cocientes de diferencias centradas de [36, §4] usan la cota uniforme de derivadas por holomorfía. El error funcional de orden $\epsilon^{4R+6}$ dividido por el cuadrado del paso $\epsilon^{R+1}$ sigue siendo $O(\epsilon^{2R+4})$. La curvatura en cero es $-4\epsilon^3+O_R(\epsilon^R)$.

En [36, §5] basta el término de una sola serie de longitud uno, con peso $x(x+B(1))$. Para $1\le m=-\min B\le2$, $|B(1)|\le1/4$ y $|U-m|\le\delta/4$, los dos umbrales $U+a_i-\delta$ están en el interior de $[m-2\delta,m)$ y las puntas de la brecha están separadas de cero por una constante. La diferencia de integrales aporta al menos una constante por $a_2-a_1$. El suceso tiene probabilidad acotada inferiormente por soporte, (6) para la hoja y las dos comparaciones de colas de [29, (4)] con margen $\delta/8$. Los otros sumandos tienen el mismo sentido de monotonía para inclinación real.

En §6 la proximidad de una lista finita de duraciones y la cola exponencial en la duración de la diferencia bastan para controlar las dos primeras derivadas por Cauchy. Se fija $D$ grande según las constantes de (2) y (9), luego $\epsilon$ pequeño y finalmente $d$ pequeño según ambos. En $|s|\le Dd/\epsilon^3$ los errores $2\epsilon^{10}|s|+Cs^2$ suman $\le d$ con esas elecciones. Así $|a(s)|\le C_\alpha d$ con constante independiente de $D$, y la monotonía cuantitativa da continuidad. La derivada que se usa es **parcial en inclinación con altura fija**. Su variación al cambiar $a$ cuesta $O(|a|)$ por (2) y Cauchy. Por tanto la función a anular difiere de $\mathcal C'_Q(s)-\mathcal C'_Q(0)$ en $O_\alpha(d)$ independiente de $D$. La curvatura $\le-2\epsilon^3$ en el intervalo fuerza un cambio de signo entre los extremos, para el $D$ ya fijado. Sumar $b(v-u)$ sustituye $\zeta$ por $\zeta-b/2$, así que corresponde **$b=-2s$**. No se está derivando $a(s)$.

### 5.5. [41] y la aplicación en [53]

La nueva condición $I\subset[-K N^2,K N^2]$ en [41, §1] asegura que las ventanas se mantienen en el régimen de [30]. Una simple cota de longitud no controlaría la posición relativa a las entradas. Después de dividir por $b_i^2$, con $cN\le b_i\le CN$, aun ampliando en $4N^2$ a ambos lados el intervalo queda en un compacto polilogarítmico. En [53, §3] se tiene
$$
 U=L\lceil T_0\tau^{-2/3}/L\rceil
 \le 2^{2/3}T_0N^2+L,\qquad L\le N,\qquad I=[-U,U].
$$
La inclusión queda comprobada sin restringir perfiles. El margen se paga en [53] con ventanas a escala $T_0$ fijadas antes del límite en filas. La pérdida parabólica domina $2/\epsilon$ porque $1/\epsilon\le\sqrt N$. En [52, §1] se toma $H_*\ge2h+4$, de modo que [53, §1] implica la condición sobre el mínimo de ambos exponentes en [41].

En [41] la prueba con una sola inserción espacialmente dependiente se compara primero con un producto auxiliar por [39], manteniendo un testigo global en cada separación. Para la variación de los dos lados de la serie marcada se usa el acoplamiento en cada clase fija de niveles y se compara con la función de distribución del máximo del lado completo. El fallo es común a todos los niveles de esa clase. Así se controla la variación, además del supremo, de la discrepancia. Es en esta comparación donde se conserva el factor de distancia antes de pasar a los puentes. La prueba de [35, §§4–5] que queda por aplicar usa la definición del producto auxiliar y el ajuste, sin volver a imponer independencia espacial al núcleo original.

En unidades de celda $M=N\epsilon$, $d=e\epsilon^{1-2p}$. Se recupera $K d M^{-2}/\epsilon=K e\epsilon^{-2p-2}N^{-2}$ en unidades de la pieza. El ajuste $a_c+b_c(y-x)$ en la celda se vuelve $a=a_c/\epsilon$, $b=\epsilon b_c$. Las pruebas locales se pagan con $C e\epsilon^{-2p-1}$ y el precio final es $K e\epsilon^{-4p-3}N^{-2}$. En [53] se traslada también el sistema auxiliar de longitudes especiales, de modo que siguen valiendo las dos igualdades de contacto. Al multiplicar por $\tau^{1/3}\le N^{-1}$ y usar $N^3=r$ aparece $r^{-1}$. En el punto 4 de la estructura de la portada conviene entender «proporcional a $r^{-1}$» como una cota superior con las pérdidas explícitas de [53, (3)]. Se ajusta una ley de la pieza, sin depender de la posición cambiada, de la franja adyacente ni del lugar del máximo.

## 6. Álgebra de [43] y centro provisional en [54]

Con $\mu=V/m$ y $z=(V-m\lambda)/(2\lambda m^{2/3})$,
$$
 \begin{aligned}
 V+2\sqrt{mV}-\mathcal T_{m,\lambda}(V)
   &=2\sqrt{mV}-m\sqrt\lambda-V/\sqrt\lambda\\
   &=-\frac{(\sqrt V-\sqrt{m\lambda})^2}{\sqrt\lambda},\\
 \frac{V+2\sqrt{mV}-\mathcal T_{m,\lambda}(V)}{s_m(\lambda)}
   &=-\frac{4z^2}{(1+\sqrt{\mu/\lambda})^2}.
 \end{aligned}
$$
El error de la parte de correctores de [43, (4)] se obtiene por (3) pues $m^{1/3}|\mu-\lambda|/\ell=2(\lambda/\ell)|z|$. La aproximación de la parte explícita por $-z^2$ cuesta $O(R^3m^{-1/3})$ para $|z|\le R$ dentro de los dominios comparables. Las medias de [43] requieren una versión de peso de media finita. En la aplicación [50, §2] se usa el piso finito de [44] con retirada en el acierto. Usar directamente el símbolo de crudo de [44] en la esperanza de [43, (2)] daría $-\infty$.

Sea $d=\lfloor m/2\rfloor$ en [54, §2]. Para $n$ fijo grande, $u\le d<m$, $d/u=O(n)$, $s_m/s_d$ y $w_m/w_d$ son acotados en ambos sentidos. Como $e_u\le e_m$, [54, (3)] da
$$
 \frac{m|A_*-A_d|+w_m|B_*-B_d|}{s_m}=O_n(e_m).
$$
La entrada para (3) viene de [43, (12)] entre alturas estrictamente menores y del ajuste en $u$. El producto por $R_e$ es $o(1)$ puesto que $e_m\le\ell^{-1/1000}$ y $R_e=\ell^{1/10000}$. En [44, (7)] el costo adicional es
$$
 \frac{|A_*-A_d|}{\sqrt\ell}+\sqrt\ell\,|B_*-B_d|
 \le C_n e_m(m^{-2/3}+m^{-1/3})
 =o(\ell^{-1/200})
$$
porque $m>m_b$ implica $m>\ell^{1/20}$. Para el centro provisional se aplica [43, (12)] desde $m_0$ a $d$, con los correctores cero en $m_0$. El costo es $\le C e_{m_0} m_0^{-1/3}\le C\ell^{-1/1000-1/150}$. La pendiente pertenece a $J_d$ por anidamiento. Las cartas de la ampliación local de [45, §1] siguen usando el provisional, con margen disponible al pasar a $d$. Se justifican así [45]–[46] y la reunión de la altura total por [48, §2], sin requerir el ensayo (B) ni [43, (12)] a altura $m$.

En [54, §5] el supremo $X$ sólo considera subproductos propios. La cota $X\le4+3Y$ proviene de dos valores medios en cada uno y de la inicialización de los pequeños. El parámetro $Y$ sí incluye el producto entero, y el término que multiplica $1+X$ admite constante independiente de $\theta,n,\omega$ por [52, §3] aplicado a dos factores, con el flanco largo de referencia. La suma de posiciones interiores lleva la potencia $-\xi+(4p+3)\eta<0$. Con el orden $\theta,n,\omega,\ell$, la absorción escrita da $0.97Y\le0.175$, que deja la holgura requerida. Los errores que llevan constantes dependientes de $n$ en el cambio provisional sólo inciden en el umbral final de $\ell$.

## 7. Forma, pendiente y medias finitas

### 7.1. La forma que usa la portada

En [56, (1)] el tiempo aleatorio puede depender de las filas de la propia franja y de un auxiliar independiente. Al concatenar se traslada la franja siguiente, que es independiente del tiempo anterior incluso si éste mira el futuro de la primera. No se aplicó Markov fuerte en ese tiempo. La ley de grandes números se usa para una regla fija repetida en ambientes nuevos. La dirección inversa se obtiene con $\max(d\lambda,T_d)$ y la continuidad de la forma. La parte negativa acotada y la cota de la media implican convergencia en $L^1$. Así se recupera el límite de expectativas a duración determinista con cero en inviabilidad de la portada. Concavidad y finitud en $(1,\infty)$ garantizan rectas de apoyo, sin pedir diferenciabilidad.

Para [60, (2)] el máximo del plano en $M$ columnas es el máximo de cero y los pesos de visita de los sufijos. Un sufijo viable se puede realizar iniciando en su propia primera columna con altura cero. Para $M=m$ y para $M=m+1$, la rama completa de $M$ columnas con duración $m\lambda$ da la minoración por [56, (2)] con pendiente que tiende a $\lambda$. En la otra dirección $D_j=\lceil jM/J\rceil$ añade $r\le M/J+1$ filas. La probabilidad de que no se puedan anteponer en $[-2M/J,0)$ es $\le 2^r e^{-M/J}\le 2e^{-(1-\log2)M/J}$ por la suma de exponenciales. Se une sobre los $M$ sufijos deterministas con $J$ fijo. El fallo cuesta $o(1)$ en la media normalizada por [56, (3)] y Cauchy–Schwarz. Cada una de las $J$ ramas extendidas converge en media en sus unidades a $x_jg((\lambda+2/J)/x_j)$ al dividir por $M$, $x_j=j/J$. El soporte en $\lambda$ acota esta expresión por
$$
 g(\lambda)-(1-x_j)(g(\lambda)-\lambda b_\lambda)+2b_\lambda/J .
$$
El signo necesario vale para $\lambda$ suficientemente grande por [57, (2)]. El orden es $m\to\infty$ y sólo después $J\to\infty$. La igualdad de formas en la portada tiene exactamente este alcance.

### 7.2. ¿Da [60, (1)] realmente $e_d$ en la pendiente?

Sí. Para obtener la mejora es esencial aplicar [55] con el grado **$\nu+3$** de [57, §1]. Sea $q=\lfloor\ell^{\nu+2}\rfloor$. No se puede invocar [57, (8)] con $d=q$ en el enunciado original. Se usan [57, (7)] y la cota inferior del primer párrafo de [57, §4], ambas en la propia altura $q$. El término $2B/q$ de los redondeos de [57, §3] está absorbido por $C\ell^{1/10}s_q/q$ ya que $B\le2$ y $s_q\to\infty$. El paso al número ilimitado de bloques usa (6) uniforme en ese número a pendiente fija. Resulta
$$
 q|g(\mu)-A_q(\mu)|\le C\ell^{1/10}s_q(\mu)
 \qquad (0.9\ell\le\mu\le1.1\ell).
$$

Con $0.95\ell\le\lambda\le1.05\ell$ y $\mu_\pm=\lambda\pm w_q(\lambda)/q$, el desplazamiento relativo es $2q^{-1/3}$ y ambas cartas entran en el intervalo anterior. A desplazamiento $z=\pm1$, [43, (4)] da
$$
 \left|q[A_q(\mu_\pm)-A_q(\lambda)]
                     \mp B_q(\lambda)w_q(\lambda)\right|\le C s_q(\lambda).
$$
Al sustituir $A_q$ por $g$ se gana una cota $C\ell^{1/10}s_q$ para el módulo. La recta de apoyo da una cota inferior para $b_*$ con el desplazamiento positivo y una superior con el negativo. Se obtiene
$$
 \frac{w_q}{s_q}|b_*-B_q|\le C\ell^{1/10}.
$$
[55, (2)] y $(w_d/s_d)/(w_q/s_q)=(d/q)^{1/3}$ transfieren esta cota a $d\ge m_0$. El segundo término es $\le C\ell^{1/10-2/3}=C\ell^{-17/30}=o(e_d)$ porque $d/q\le2\ell^{-2}$ y $e_d\ge\ell^{-1/500}$. El primero cuesta $C e_d$. Para $d<m_0$, los coeficientes se mantienen iguales a los de la base y $w_d/s_d$ disminuye al disminuir $d$. Con [57, (1)] para la altura se obtiene [60, (1)] para toda elección de apoyo del enunciado.

### 7.3. Cómo se sustituyen los centros

En [55, §4] se usan **dos diferencias de medias** en $V_0=d\lambda$ y $V_1=d\lambda+w_d$. El peso real es $K_d^0$. El browniano es el peso crudo de media $V+\sqrt V\,\mathbb E L_d^B(0,1)$, incluida la deriva. Si $M_d(V)$ es la diferencia, las dos pruebas puntuales de media en la ventana de longitud uno dan
$$
 \left|M_d(V_j)-d(A_d-a)-j w_d(B_d-b)\right|
        \le C e_d s_d,\qquad j=0,1 .
$$
Se ha sustituido el piso negativo por cero. El costo es la probabilidad de inviabilidad multiplicada por el tamaño polinómico del piso. Restar las dos identidades y tomar la primera por separado da precisamente [55, (3)–(4)]. Retirar la media browniana completa conserva el centrado de Tracy–Widom. Usar sólo el término de forma en la referencia podría desplazar el límite.

Para el campo se toman $d=\lfloor K\rfloor$ y $\lambda=\ell$. Se reemplazan **sólo los coeficientes**, conservando la expresión
$$
 K\bar A_d(\ell)(t-s)+\bar B_d(\ell)\tau(y-x).
$$
En particular el primer multiplicador sigue siendo $K$. Reemplazarlo también por $d$ podría costar orden $\ell/\sigma$ para $K$ lento y parte fraccionaria separada de cero. Con los factores correctos, $K/d\to1$, $\tau/w_d\to1$ y $s_d/\sigma\to1$ dan un error normalizado $O_{\mathcal C}(\widetilde e_d)$ en todo compacto. Para el resultado puntual se usa $d=k$ y basta el término de altura.

El texto de [60, §1] da la pareja determinista $a,b$ para $d<m_0$ y la receta con medias para $d\ge m_0$. La última oración sobre las medias se aplica literalmente a la segunda rama. Sería más claro decir «En la rama de medias se toma cero en inviabilidad y se resta la media browniana completa». La portada puede remitir a «dos diferencias de medias a altura finita, con la convención de [60, §1] para alturas menores que $m_0$».

### 7.4. Variante demostrada para evitar dos ramas

Se puede usar [55, (3)] **incluso para $1\le d<m_0$**. Esta ampliación no es necesaria para los teoremas. En las dos duraciones anteriores, $V_j\asymp d\ell$ uniformemente, pues $w_d/(d\lambda)=2d^{-1/3}\le2$. La construcción de [44, §3, (4)] en el intervalo $[0,V_1]$ requiere $\le C\ell d$ pasos y vale para esas alturas, incluyendo $d$ acotado. La cota (4a) de esa sección empieza explícitamente en uno. Así, salvo fallo de cualquier potencia prefijada de $\ell^{-1}$,
$$
 |K_d^0(0,V_j)-P_d^{\rm raw}(0,V_j)|
        \le C d\ell^{31/100}+C_A d^2\log\ell .
$$
En el fallo bastan las cuentas de todas las filas y las oscilaciones brownianas, con segundas normas de crecimiento polinómico. Cauchy–Schwarz permite hacer su contribución a la media inferior a $\ell^{-1}$, por ejemplo. Dividiendo por $s_d$ y usando $d\le2\ell^{1/50}$ se obtiene
$$
 \max_{j=0,1}\frac{|M_d(V_j)|}{s_d}
 \le C\left(\ell^{-19/100}d^{2/3}
           +\ell^{-1/2}d^{5/3}\log\ell+\ell^{-1}\right)
   =O(\ell^{-1/8})=o(e_{m_0}).
$$
La pareja de [55, (3)] dista así de $a,b$ en $o(e_{m_0})$ en unidades de $d$. Por [60, (1)] se puede dar una receta única a toda altura, si se incorpora esta verificación. Las dos variantes dejan idénticos (TW) y (DL).

## 8. De las visitas a OSBD y a la observación puntual

### 8.1. Hipótesis exactas de DZ

[Dauvergne y Zhang, (2), p. 2](https://arxiv.org/pdf/2412.13032v3#page=2) exige semicontinuidad superior, crecimiento cuadrático superior con coeficiente límite $\le0$ y función distinta de $-\infty$ idéntica. El dominio NW del [Teo. 1.3, p. 5](https://arxiv.org/pdf/2412.13032v3#page=5) usa soportes finitos racionales y alturas finitas racionales sobre ellos. Es correcta la última precisión de [58, §3] en la edición en memoria que excluye el soporte vacío. A tiempo positivo se tiene salida continua en $\mathrm{UC}_0$ por la ley de la hoja y su penalización parabólica. A tiempo cero se toma la identidad.

Para entradas fijas una por vez y salidas racionales $y_j$ distintas, probar contra los valores $-u_j$ del segundo perfil tras (B) da la ley de $\max_j(H(y_j)-u_j)$. La identidad en ley del máximo escalar se demuestra primero en sus puntos de continuidad mediante [29, (4)]. Una vez identificada la ley entera se puede evaluar en cero, para recuperar la distribución conjunta de las salidas. Los racionales determinan la ley de una función continua. Esta información da la marginal exacta exigida por [DZ, (6), p. 4](https://arxiv.org/pdf/2412.13032v3#page=4), sin asumir de antemano una ley conjunta para entradas distintas.

Los vectores en intervalos de tiempo disjuntos proceden de conjuntos disjuntos de filas de Poisson. La independencia se conserva en el límite para listas finitas y por extensión numerable. La adición de constantes racionales pasa por el máximo. Para $s<r<t$ la desigualdad de concatenación se obtiene con la misma fila y tiempo físico al empalmar, y con el centro aditivo. Si $g_0\le\mathcal K_{s,r}f$, basta usarla en el soporte racional finito de $g_0$ y luego usar continuidad en las salidas. En $s=r$ se tiene monotonía de la fórmula directa. Las verificaciones valen simultáneamente porque todos estos datos son numerables. Éstas son las cuatro hipótesis del teorema de caracterización. La lectura de la ley conjunta a partir de entradas puntuales está justificada.

En [58, §4] el nivel final cumple $K<64\delta_L^{-2}$ y $d\ge\sqrt K/2$. Las $\le C\delta_L^{-1}a_L^{-1}$ celdas por $\le CK$ filas dan $O(\delta_L^{-11/3})$, cubierto por $O(\delta_L^{-4})$. Por fila fija la coordenada móvil queda en una sola prueba de diámetro acotado. A niveles anteriores basta el recuento de parejas de mallas. Markov con $k\ge72$ da potencia $k/12-4\ge2$. La concatenación con el signo correcto proporciona [58, (8)]. Primero se toma el límite principal en una lista finita fija y luego se refina la malla. La ampliación a compactos de $U$ no alcanza la diagonal de tiempos.

### 8.2. Modelo físico de [59]

En [Groisman, Ramírez, Saglietti y Zaninovich, (2), p. 3](https://arxiv.org/pdf/2504.15837v2#page=3) la marca que autoriza el avance se encuentra en la columna de llegada. También allí se fijan los perfiles extremos. La regla de actualización es la que importa, aun si una marca deja $-\infty$ sin cambio porque ambos antecedentes son $-\infty$. La ampliación a relojes en $\mathbb Z$ y tiempos en $\mathbb R$, el vecino exterior y el reinicio sobre $[u,v)$ están explícitos en la portada y en [59].

Una cadena no vacía del plano recoge exactamente las columnas de un sufijo. Puede omitir la columna en la que se inicia antes de tomar la primera marca, pero después de la primera ya no puede saltarse una columna. Desde la semilla se puede realizar toda cadena de visitas completas. La rama de cero cubre la cadena vacía del plano. Las puntas interiores de [59, (4)] dejan el extremo final estrictamente antes de $v$, también en el caso en que $v$ sea una marca. En las visitas, los dos extremos cerrados son compatibles con la concatenación por ausencia de coincidencias entre filas. La ley gráfica del encierro vale simultáneamente para todos los reinicios.

Para $h\le\sqrt K$, el índice izquierdo de [58] debe ser $l=i-1+h$. Los tiempos y filas de las puntas de [59, §3] reproducen exactamente las últimas $M-h$ columnas. Se tiene $h K^{-2/3}=O(K^{-1/6})$ y $h/K=O(K^{-1/2})$, y la diferencia de centros es $-c_\ell h+O_{\mathcal C}(\sqrt\ell+1)$. La penalización es favorable. Para $h>\sqrt K$ se anteponen $r=\lfloor h/2\rfloor$ visitas y se paga a lo sumo $b_\ell r \ell^{1/4}$. La pérdida $c_\ell(h-r)$ domina ese costo y el error $s_K K^{1/12}$. En [59, (7)–(8)] basta una **cota superior** por la tangente en $\ell$. La tangente en la razón local $\mu$ está a $O(s_K)$ de la forma en $V'/d$ por [43, (4)] y [57, (1)] en la carta cercana. El segundo paso usa apoyo global. La unión para el resto se toma sobre $O_{\mathcal C}(K^3)$ ternas deterministas, lo que preserva incluso el caso de crecimiento lento de $K$.

### 8.3. Un punto y los modos de convergencia

En [59, §6] el tiempo $t$ es determinista. La unión numerable sobre las columnas de los eventos de una marca a tiempo $t$ es nula. En ese mismo evento de probabilidad uno se tiene $h_G(t-,k)=h_G(t,k)$ para todos los perfiles. No se utiliza esta igualdad simultáneamente para todos los tiempos reales.

La traslación de columnas de $1,\ldots,k$ a $0,\ldots,k-1$ preserva la ley gráfica de los extremos. Con $K=k$, $T=t$, $\tau=w_K$, el punto final $(\ell/w_K,(k-1)/k)$ tiene tiempo físico $t(k-1)/k+\ell=t$ y fila $k-1$. El punto inicial $(0,0)$ tiene tiempo y fila cero. El centro y el divisor son
$$
 (k-1)g(\ell)+b_\ell\ell=k g(\ell)-c_\ell,\qquad
 s_K=\sqrt\ell\,k^{1/3}=\sqrt t\,k^{-1/6}.
$$
Como $c_\ell/s_K\sim k^{-1/3}$ y $\ell/w_K=1/(2k^{2/3})$, por continuidad queda $\mathcal L(0,0;0,1)$. Por [DOV, Def. 1.4, p. 5](https://arxiv.org/pdf/1812.00309v7#page=5), [Def. 1.2, p. 3](https://arxiv.org/pdf/1812.00309v7#page=3) y [Teo. 2.3, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15) la ley es Tracy–Widom GUE. La diferencia de las alturas extremas tiene el mismo límite cero en probabilidad en la ley gráfica original, y la monotonía trata cualquier selección medible. La masa en $-\infty$ tiende a cero. Si se quiere evitar cualquier resta de dos infinitos en sucesos excepcionales, para esos dos perfiles la altura del plano siempre es finita.

La comparación de los supremos con el paisaje se hace con los dos extremos. Los supremos en los parámetros continuos son medibles en la compleción por proyección. En cada compacto, sólo en la finitud simultánea de los vértices se usa el orden de las interpolaciones. Fuera de ese evento el reemplazo de los valores no finitos por cero podría romper el orden. El módulo del paisaje en un compacto ampliado y el error crudo de los extremos bastan para la convergencia en ley en $C(U)$ bajo la precisión de §1.2. No se necesita una ley boreliana del campo discontinuo en norma uniforme.

En [60, §2] los supremos truncados son numerables por el agotamiento elegido. Skorohod en el producto polaco y la desintegración de los relojes conservan la ley de cada índice, permitiendo cambiar las dependencias entre índices. En [60, §3] la suma de normas de enlaces es finita si $k>12$, por el exponente $1/3-4/k$. Para las omisiones grandes la integral con cola $K^3(x+cK^{1/6})^{-q}$ es $O(K^{3+(k-q)/6})$ para $q>k+18$. El piso cero se aplica al valor crudo antes de restar el centro. Para la semilla cruda a tamaño finito con más de una columna hay probabilidad positiva de inviabilidad, de modo que la restricción de la conclusión en momentos es necesaria. La tabla de alcances es coherente con esta salvedad.

## 9. Bibliografía y control de la edición

Los enlaces reproducen las versiones citadas. El cotejo de páginas usa la numeración del PDF de arXiv indicada en la portada.

* **GRSZ.** [Versión 2, 2025, §1, (2)](https://arxiv.org/pdf/2504.15837v2#page=3). Coinciden autores, regla y perfiles. La convención semiabierta de reinicios se especifica por separado.
* **BBO.** [Versión 2, 2005](https://arxiv.org/pdf/math/0403171v2). Las referencias exactas para la ley de [28] son Def. 2.1, (5.1)–(5.2) y Teo. 5.6, como se verifica en §2.1.
* **DOV.** [Versión 7 de 2022](https://arxiv.org/pdf/1812.00309v7), [Acta Mathematica 229, 201–285](https://doi.org/10.4310/ACTA.2022.v229.n2.a1). Los números de teoremas, lemas y proposiciones enumerados en la portada existen en esa versión. Además de los señalados en los apartados anteriores, [Teo. 2.5 y Prop. 2.7, p. 16](https://arxiv.org/pdf/1812.00309v7#page=16) dan la cola a tiempo uno y la cota superior simultánea en el tiempo. El [Lema 9.3, p. 47](https://arxiv.org/pdf/1812.00309v7#page=47) controla todos los maximizadores de la suma de las dos primeras líneas independientes en sentidos opuestos. Agregaría el Teo. 2.3 a la lista y lo citaría en [59, §6] en lugar de la referencia amplia a §2. También da la identificación puntual directamente la [Observación 1.1, punto 6, p. 4](https://arxiv.org/pdf/1812.00309v7#page=4).
* **DZ.** [Versión 3, 2025, Teo. 1.3](https://arxiv.org/pdf/2412.13032v3#page=5). Es la caracterización por operadores. La formulación de [58] cumple sus hipótesis según §8.1.
* **SV.** [Versión 3, 2020, Teo. 4.3 y §5](https://arxiv.org/pdf/2002.08496v3#page=15). El antecedente es la reducción a líneas finitas y la continuidad absoluta. La compacidad en variación total bajo las hipótesis de [28] requiere el argumento adicional de ese capítulo.
* **MZ.** [Versión 1, 2025](https://arxiv.org/pdf/2509.25059v1). Es un antecedente sobre el límite cerca del eje en percolación de último paso. No se atribuye a ese resultado la exigencia de visitas del modelo de esta prueba.

Ejecuté en memoria la lectura, la edición y la construcción de Markdown y TeX, sin escribir los productos del generador. En la versión regenerada hay 30 capítulos, 66 reemplazos explícitos, 380 fórmulas separadas, 4285 expresiones en línea y 208 etiquetas. Las cadenas de las fórmulas separadas, sin blancos exteriores, y las expresiones de línea coinciden en orden y contenido entre Markdown y TeX. No encontré números de fórmula o sección inexistentes en las remisiones explícitas de la forma capítulo y apartado numérico. Cada capítulo tiene una entrada y un destino en el índice, y cada clave bibliográfica su ficha. Estas comprobaciones son de integridad textual y se suman a la revisión matemática. No hice una verificación visual de la maquetación.

En el primer cotejo con los archivos guardados había diferencias de edición aún sin regenerar, en [36, §2], [41, §1] y [58, §3]. Las tres precisiones son correctas. Comprobé después las correcciones de §1 y los pasajes relacionados de [29, §4] y [36, §2]. Las dos salidas regeneradas que identifico en la tabla coincidieron byte por byte con las que devolvía el generador en memoria. En un cotejo posterior, al cambiar la hoja de estilo, sólo varió una instrucción de saltos de página en el preámbulo TeX. Las expresiones matemáticas permanecieron iguales.

| Archivo o resultado | SHA-256 |
|---|---|
| edicion_eje.py | b6fb8640a387ff3d4e3f95253c9069173faff5f863b6b1f3cc8668c3a1af9cb1 |
| portada_eje.md | 3cc4df96c62ebeced0cc238967779bdbc501ead16e9c76ca475b2275a7b385b1 |
| consolidar_general.py | 03ac0872e0fd5116eaa34f4abdd9806143f2da67a0f606f08987545fb95a9548 |
| Markdown regenerado | 2ee91803a2e3fb52316e74f637c93e1e5666e1b50c2248c012dad0555b5ba2f8 |
| TeX regenerado | 018bd62abb2e3123e5b45ffca9b420992f294756afefd02b1fd3111a2bb5aba8 |
| Markdown del primer cotejo | b157a483198b2aba0186692bac489dde4b41343846a8e341aa7c2da92c19fa95 |
| TeX del primer cotejo | eab9bfe2b93da982219c8f4b99026a08c9cd03997c9881dfcc76c814269ff03b |

**Resultado final.** Las correcciones de portada de §1 mantienen los teoremas probados en [59]. El ajuste editorial de [28] repara la procedencia de la ley de líneas. La demostración de asociación de [31] sirve en las desintegraciones requeridas. El paso de [33]–[36] a [41] y [53] mantiene las dos anulaciones y la distancia. Los cambios de [43], [54], [58] y [59] son compatibles con las hipótesis inductivas y las convenciones físicas. La mejora de pendiente de [60] es válida y la receta se puede simplificar por §7.4.
