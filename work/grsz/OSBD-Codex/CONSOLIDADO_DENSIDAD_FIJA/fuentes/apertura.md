# El proceso y el problema de universalidad

## 1. De la regla local a la ley del campo

Un depósito llega a una fila de una superficie. Sólo ve la altura de esa fila y la de su vecina izquierda. Se apoya una unidad por encima de la más alta. Esta regla asimétrica transforma llegadas independientes en corrientes fuertemente correlacionadas. Queremos conocer la fluctuación que observa quien avanza a velocidad constante hacia la derecha y la ley conjunta que se obtiene al cambiar las puntas de la observación.

En el modelo $\mathrm{BD}^{\sharp}$ de [Groisman, Ramírez, Saglietti y Zaninovich, (2)](https://arxiv.org/pdf/2504.15837v2#page=3), la semilla comienza en la primera columna. Añadir columnas a la izquierda con altura $-\infty$ conserva la evolución de las columnas positivas. El teorema 1.1 de ese trabajo establece la ley de Tracy y Widom en el régimen $k\to\infty$ con $k=o(T^{3/7}(\log T)^{-6/7})$. Aquí las filas crecen en proporción al tiempo.

La primera dificultad ya aparece en el equilibrio. Un único reloj puede mover muchas unidades de gradiente a la vez. El argumento usual de salida de Poisson para una cola con clientes individuales deja sin determinar las correlaciones espaciales. Tampoco basta conocer el orden de las fluctuaciones. Podría haber muchas leyes con la misma potencia de crecimiento. La estrategia pasa por determinar una covarianza, la ley del perfil y la transición que caracteriza al campo. El cálculo del coeficiente de presión sigue una rama separada.

En toda dirección interior, el campo de premios converge al paisaje dirigido. La [demostración unificada](#cQ1) parte de los relojes y obtiene el control bilateral de curvatura antes del cambio a las unidades clásicas. El [dictamen interno](#cQ0) distingue este resultado de sus dos demostraciones alternativas bajo la sola hipótesis de secantes. La [comparación a tiempo finito](#sR-12) obtiene una tasa de potencia para la ley del campo en compactos interiores. Las [traslaciones de la hoja](#sR-13) permiten controlar las barreras sin un costo por dimensión. Las [alturas simultáneas](#sR-14) admiten densidades condicionales regulares bajo una condición de rango. Dos nuevas vías de identificación usan [colas brownianas](#sR-15) y [operadores sobre espigas](#sR-16). La revisión externa sigue pendiente.

El término **densidad fija** se refiere a $k-1\sim cT$, con $0<c<1$. Fijar $c$ especifica una dirección interior. Reservamos $\rho$ para la media del gradiente en la ley que sostiene esa dirección. Las densidades de discrepancias entre dos equilibrios son diferencias de estas últimas medias. La distinción importa al acercarse a una frontera del abanico de velocidades.

## 2. Relojes, cobros y composición

Sobre cada fila $i\in\mathbb Z$ ponemos un proceso de Poisson de intensidad uno en el tiempo real. Los procesos de distintas filas son independientes. En una marca de la fila $i$ reemplazamos
$$
       h_i(u)=1+\max\{h_i(u-),h_{i-1}(u-)\}.
 \tag{Deposicion}
$$
Las demás alturas conservan su valor. Admitimos $-\infty$ y escribimos $1+(-\infty)=-\infty$. Este es el modelo de deposición balística unilateral, abreviado OSBD por su nombre inglés. La semilla en la fila cero parte de altura cero allí y de $-\infty$ en las demás filas. Su altura en la columna $k$ de la convención que comienza en uno corresponde a la fila $n=k-1$.

Para $s<t$ un camino comienza en $(i,s)$ y, en cada marca de su fila, puede continuar en ella cobrando uno. Puede avanzar de $a$ a $a+1$ en una marca de $a+1$, cobrando uno en la nueva fila. La lectura hacia atrás de (Deposicion) determina exactamente estas dos posibilidades para el último cobro. En una fila recorrida sin cambiar de posición se cuentan todas las marcas del tramo. En cortes deterministas trabajamos con $(s,t]$. En una marca individual distinguimos la posición anterior y la posterior para no duplicar el cobro. No hay marcas simultáneas entre filas distintas, casi seguramente.

Sea $H_{s,t}(i,j)$ el máximo número de cobros de un camino hacia $(j,t)$. El máximo vacío es $-\infty$, con exponencial de parámetro positivo igual a cero. La extensión $H^+$ pone cero sin acceso y conserva el premio finito. En particular se usa $H$ al optimizar y $H^+$ al tomar momentos de la semilla sin condicionamiento. Reemplazar una conexión imposible por una conexión de premio cero en una composición podría crear caminos espurios. Para $s<u<t$ y una entrada $a$,
$$
 \begin{aligned}
 H_{s,t}(i,j)&=\max_\ell\{H_{s,u}(i,\ell)+H_{u,t}(\ell,j)\},\\
 h_j(t)&=\max_i\{a_i+H_{s,t}(i,j)\}\qquad (h(s)=a).
 \end{aligned}
 \tag{ComponerOSBD}
$$
En efecto se corta un camino en $u$ y en sentido inverso se pegan los dos tramos en una fila común. La segunda igualdad se sigue de la regla hacia atrás. Para un destino fijo sólo hay finitas filas ancestrales en tiempo finito. El recorrido que salta a la izquierda tan pronto como puede al ir hacia atrás alcanza la fila más lejana y sus esperas sucesivas en filas nuevas son exponenciales independientes. En particular
$$
     \mathbb P\{H_{0,T}(0,n)>-\infty\}
                         =\mathbb P\{\operatorname{Pois}(T)\ge n\},
                        \qquad n\ge0 .
$$
También se obtiene recorriendo hacia delante las primeras llegadas a filas nuevas. El fallo de acceso cuesta exponencialmente poco para $n/T$ en compactos de $(0,1)$. Un ancestro de menor índice fija el desempate cuando se necesita una selección ordenada.

## 3. Gradientes, corrientes y leyes de muestreo

El gradiente es $\eta_i=h_{i-1}-h_i$. En una superficie de alturas finitas una marca en $i$ transfiere $f_i=1+\eta_i^+$ unidades de $\eta_i$ a $\eta_{i+1}$. En esta expresión $x^+=\max(x,0)$. El incremento temporal de la altura es la corriente de ese enlace. Al acoplar perfiles ordenados por sus gradientes mediante los mismos relojes se preserva el orden, porque las dos funciones $x\mapsto1+x^+$ y $x\mapsto x-1-x^+$ son crecientes en sentido amplio. Las diferencias enteras entre los gradientes acoplados se llaman discrepancias.

La ley ordinaria $\mu_\rho$ es estacionaria en espacio y tiempo, con primer momento absoluto finito y densidad espacial determinista $\rho$. La existencia y unicidad en las pendientes que se usan se justifican en [A] y en el [libro III](#gforma). Cuando el perfil está anclado en una altura se fijan sus incrementos por la ley ordinaria y se elige la constante sólo después. A tiempo fijo
$$
        S_n=h_0-h_n=\sum_{i=1}^n\eta_i,\qquad
        v(\rho)=\mathbb E_{\mu_\rho} f_0.
$$
La definición del flujo dual por optimización y la igualdad anterior se verifican en [A]. Si se consultan relojes futuros con entrada estacionaria, éstos son independientes del dato inicial. Un perfil de varias pendientes puede proceder de los mismos relojes del pasado. Su ley conjunta es parte de la especificación.

- En tiempo y sitio ordinarios se fija el punto antes de muestrear. Para dos pendientes a distancia $\delta>0$ la discrepancia media por sitio es $\delta$.
- Bajo Palm por unidades, para un observable sin etiqueta explícita se pondera por el número de unidades en el sitio y se divide por su esperanza. Si se distingue una unidad, se promedian todas las elecciones posibles con esa ponderación. Bajo Palm por eventos se cuenta una sola vez cada evento de la clase indicada.
- Condicionar una ventana a la presencia de una discrepancia usa un indicador. Las ventanas con mucha masa reciben un peso distinto al del muestreo por unidades. La inversión de Palm requiere además el factor de longitud de la brecha apropiada.
- Las leyes marcadas usadas para estimar contactos se definen mediante inserción o integración de testigos. La [comparación de masas](#sR-9) deshace el sesgo de contacto frente a pruebas de diferencias de alturas. El coeficiente de varianza se refiere siempre a la ley ordinaria.

## 4. Convenciones de escala

La forma $g(c)$ es el límite de $T^{-1}H^+_{0,T}(0,n)$ en probabilidad para $n/T\to c$. La forma dual satisface $v(\rho)=\sup_{0\le c\le1}\{g(c)+\rho c\}$ con los valores de borde por continuidad desde el interior. El rango de pendientes interiores y la relación característica son
$$
      I_*=(-\infty,r_*),\qquad
      r_*=\lim_{c\uparrow1}(-g'(c)),\qquad
      c=v'(\rho),\quad \rho=-g'(c),\quad
      g(c)=v(\rho)-\rho c .
$$
El examen del [libro III](#gforma) ya verificó esta correspondencia y la regularidad de primer orden. En [R §10](#sR-10) se resume la deducción del segundo orden en J59–J64. En la ruta condicional se supone (CU) de [I] en un intervalo abierto $I$ de pendientes. Allí $v$ es diferenciable, $0<v'<1$ y para cada compacto $K\Subset I$ existen $0<\kappa_K\le C_K<\infty$ tales que
$$
 \kappa_K \le \frac{v'(s)-v'(r)}{s-r}\le C_K
                    \qquad (r,s\in K,\ r\ne s).
 \tag{CurvaturaSupuesto}
$$
La hipótesis controla secantes de $v'$ y por sí sola no exige la existencia de una segunda derivada continua. Uniformidad local significa que se fijó un compacto en el interior del intervalo y se permiten constantes dependientes de él. Para mover ligeramente los parámetros se escoge primero una ampliación compacta interior. Una estimación puntual puede depender del punto y se distingue expresamente de estos controles.

Las fórmulas de la presión usan la convención del signo positivo del gradiente. Para $b>0$ ponemos
$$
 \begin{aligned}
  W_T^j(\rho)&=\max_i\{H_{0,T}(i,j)+\rho(j-i)\},\\
   P(b,\rho)&=\lim_{T\to\infty}T^{-1}\log\mathbb E e^{bW_T^0(\rho)},\\
   L_c(b)&=\lim_{T\to\infty,\ n/T\to c}
                   T^{-1}\log\mathbb E e^{bH_{0,T}(0,n)},\\
   \Delta_b(\rho)&=P(b,\rho)-bv(\rho).
 \end{aligned}
$$
El cambio de variables de las versiones en dos argumentos es $\Phi(b,z)=P(b,z/b)$. En una estimación local $O_K$ permite dependencia del compacto, y los subíndices adicionales identifican parámetros fijos, por ejemplo el orden de un momento. Una aproximación en norma BL compara medidas contra todas las funciones de módulo y constante Lipschitz a lo sumo uno en la métrica especificada. Para pasar de medidas a probabilidades condicionadas se debe controlar además la masa normalizadora.

## 5. Cómo consultar las pruebas

Usamos $T$ para la gran escala temporal y $t,s$ para tiempos que pueden estar reescalados. Una losa es la porción del ambiente entre dos tiempos. En resultados sobre una sola losa puede aparecer $t$ en lugar de $T$. Las letras $r,\rho$ para pendientes y $b,\beta$ para parámetros de Laplace están identificadas por sus definiciones. La forma por unidad de tiempo se escribe $g$, también $G$ en el enunciado que se audita. Una $g$ empleada como barrera o deriva se define localmente. Los símbolos $B,R$ que miden altura y radio transversal cambian de escala en el [libro III](#gforma). Allí su relación inicial con el tiempo se deduce dentro de la prueba. Sustituirlos desde el comienzo por los exponentes KPZ invalidaría ese argumento.

En la escala del paisaje, $\beta$ también denota un browniano bilateral de varianza dos por unidad de espacio, con ancla en cero. El browniano estándar $\mathcal B$ tiene varianza uno. Las dos mitades son independientes respecto del ancla. Las alturas estacionarias, salvo que se indique otra cosa, se expresan a partir de la fila cero. Al integrar la constante vertical contra Lebesgue se emplea una medida infinita. Las restricciones que la hacen finita son parte de la demostración.

A–I cubren la teoría de partida. Z0–Z11 tratan la primera discrepancia. Los capítulos numéricos forman trece libros temáticos. Los [capítulos Q](#gauditoria) reúnen la reconstrucción en orden lógico y sus ampliaciones. Los anexos S y U contienen resultados auxiliares y obstrucciones. Cada fórmula lleva el número de capítulo y su orden local. El [índice alfabético](#rotulos) distingue los nombres repetidos. Las secciones se numeran dentro de los capítulos. El [mapa de resultados](#cR) da las rutas de lectura.

**Para leer la demostración principal.** Comenzar por el [enunciado](#cQ1), con su notación $r=\rho$ y $G=g$, y seguir hasta la [conclusión](#cQ63). Las [cinco comprobaciones](#cQ65) indican dónde conviene detenerse. En los informes, códigos como A09, Q22 o AC3 designan filas de la tabla de dependencias. Las menciones de un capítulo Q se acompañan de su título o de un enlace. Los códigos N y V identifican versiones de los textos. Las menciones AK seguidas de dos cifras localizan una fuente del núcleo.

