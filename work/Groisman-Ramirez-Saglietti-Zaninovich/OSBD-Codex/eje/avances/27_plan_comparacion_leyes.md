# Después de $6/7$ · Un plan para comparar leyes de núcleos

**13 de diciembre de 2026. Estado exploratorio.** La prueba anterior está consolidada en [el manuscrito para $6/7$](manuscrito_6_7.md). Los pasos de esta nota son un programa. En particular no se presenta como resultado una contracción hacia el punto fijo de KPZ. Para $M=\ell^{\nu+o(1)}$ el objetivo es permitir cualquier $\nu<\infty$ con $\ell$ creciente como potencia. Seguimos trabajando cerca del eje.

## 1. Qué conviene medir

En una banda de $m$ filas usamos el máximo $K_m(x,y)$ entre los tiempos de corte $x,y$ al visitar **todas** sus filas. Estos núcleos son independientes en bandas disjuntas y se componen exactamente por máximo y suma al concatenar entre cortes, con $-\infty$ en inviabilidad. Lo mismo vale para el libre $P_m$ sin exigir visitas. Las escalas locales son
$$
 s_m=\sqrt\ell\,m^{1/3},\qquad w_m=s_m^2,\qquad
                 \beta=1+\ell^{-1/2}.
$$
Se piensa en centrar por una constante por fila y un término lineal en los desplazamientos transversales. Se desea estudiar, para fronteras deterministas $f,g$, el funcional
$$
     H(f,D,g;b)=
       \max\left(b,\ \sup_{x,y}\{f(x)+D(x,y)+g(y)\}\right) .
$$
El umbral $b$ es libre. Las diferencias de esperanzas para todo $b$ determinan la diferencia de las leyes de los máximos por derivación en ese umbral, siempre que se tengan los momentos positivos y se incluyan las eventuales inviabilidades. Para cada $f$ finita en una lista de puntos y $-\infty$ fuera, variar $g$ en una lista de tiempos de salida permite leer todas las funciones de distribución conjuntas del perfil de salida. Aquí $f,g$ son pesos de prueba en **tiempos**, distintos de los perfiles $G$ en las columnas de OSBD.

Un resultado potencialmente útil es [D. Dauvergne y L. Zhang, *Characterization of the directed landscape from the KPZ fixed point*, Teo. 1.3, versión 3](https://arxiv.org/pdf/2412.13032). Pide las leyes del perfil para cada combinación finita racional de cuñas, independencia en intervalos disjuntos, monotonía a través de un tiempo intermedio y conmutación con la adición de constantes. De obtener tensión e identificar los máximos indicados, se estudiará su aplicación al límite. Es una entrada externa posible para esta vía, ajena a [26]. La comparación por energía de [J. Quastel y S. Sarkar, 2008.06584v7](https://arxiv.org/abs/2008.06584) fue retirada. El comentario de la versión 7 identifica el problema de un desplazamiento en (5.14). No la usamos como teorema.

## 2. Intentos preliminares

La suma de módulos sobre $n$ bandas con error de tamaño $d\,s_m$ cuesta $n^{2/3}d$ en unidades de $s_{nm}$. Aun la raíz de $n$ errores centrados de este tamaño costaría $n^{1/6}d$. En el caso $d=m^{1/6}/\ell$ de [25], este último costo vuelve a ser $(nm)^{1/6}/\ell$. Así la mera independencia de los ambientes de franja no ofrece el margen necesario. En particular el reemplazo uno a uno usando sólo la estabilidad en norma uniforme de los máximos no da una iteración para todos los exponentes.

También sería insuficiente, para la estrategia de una suma de primeras variaciones en una caja de $n$ bloques, una estimación del tipo [12, (2)] con $g=d\,s_m$ y retardo $nm$. En unidades de $s_{nm}$ costaría $n^{1/3}d$. Una vez centrada y corregida la pendiente haría falta, por ejemplo, un factor por inserción $\lesssim n^{-2/3+o(1)}$ en las unidades del bloque local. El desplazamiento común de las pendientes de las dos caras es un candidato a explicar una contribución de primer orden en $n^{-1/3}$. El condicionamiento de una diferencia de puentes a quedar en un semieje puede en cambio dar un error de orden cuadrático, por la diferencia de dos núcleos de calor reflejados. El retorno a distancia grande de una rival de pérdida pequeña, que en [12] se paga en valor absoluto, no tiene por qué ofrecer ese orden.

## 3. Ensayo de iteración en ley

Tomar un cociente de alturas $n$ **grande pero fijo**, elegido según el exponente polinómico final. Se busca una distancia $d_m$ basada en las diferencias de esperanzas de $H/s_m$ entre núcleos, permitiendo constantes y términos lineales a determinar por escala. La escala inicial podría ser una altura potencia pequeña de $\ell$, con una referencia libre de Poisson o browniana. En este escenario bastaría para cada $\xi>0$ una iteración por $n$ que multiplique el error por a lo sumo $n^\xi$, con una pérdida inicial que decrezca como potencia de $\ell$. El número de iteraciones crece logarítmicamente. Se necesitan cotas uniformes de localización, control de las colas, y coherencia de los términos de centrado en escalas distintas.

* **Términos de orden mayor.** En la diferencia de productos de $n$ operadores independientes, los términos con dos o más sustituciones no vienen automáticamente con un producto de distancias débiles. Probar la siguiente idea. Reemplazar por franjas libres los dos bordes de cada bloque, de espesor $\delta m$ con $\delta$ pequeña fija, pagando la distancia ya disponible a la altura menor y el factor $\delta^{1/3}$. Con ello se separan las regiones no libres. Si una franja libre intercalada transforma convergencia débil de perfiles en convergencia en variación total, para $n,\delta$ fijos se ganaría un factor $o(1)$ en un término de dos sustituciones, reteniendo $d_m$ para una de ellas. Se debe incluir la coordenada de altura, o tratar por separado las traslaciones verticales.
* **Primera variación.** En una inserción con largas franjas libres a ambos lados, integrar la diferencia en el ambiente de los dos perfiles del libre. Una idea es estudiar la probabilidad de que las dos caras y el núcleo intermedio no crucen un nivel dado. En la variable transversal, después de separar altura común y brecha, se tiene un problema de supervivencia de una diferencia de movimientos brownianos o contadores con restricciones locales debidas a la banda. Estudiar el núcleo absorbido entre las ventanas de contacto, y si los dos primeros términos de la diferencia entre leyes dependen sólo de una constante y una corrección de pendiente. Hay que conservar un factor $d_m$ en el residuo. La cercanía sin tasa en los datos de una sola banda no bastaría.
* **Fronteras y colas.** El método de comparación debe tratar o recuperar franjas con extremos fuera de una ventana característica fija, ajustar las referencias temporales de franjas consecutivas y justificar la unicidad de la ley del campo. La ley puntual a un par de extremos y la convergencia de un único máximo sin pruebas de fronteras no bastan para esto.

## 4. Alternativas

Otra posibilidad es una comparación de flujos de perfiles a partir de una entrada estacionaria. Si $A$ es la altura de entrada y $S$ un reloj de la nueva fila, la salida con exigencia de marca coincide con la libre en cada marca de $S$. Entre marcas la salida obligatoria es constante mientras que la libre puede subir al actualizarse $A$. Por tanto para **una sola fila con la misma entrada** se obtiene la salida obligatoria agrupando los incrementos de la libre en la marca siguiente de $S$. Repetir este argumento requeriría controlar la nueva ley de entrada tras la agrupación. Suponer que sigue siendo un proceso de Poisson simple es falso cuando pueden agruparse dos incrementos. Este ensayo queda como alternativa a la de franjas independientes.

Se registrarán por separado los lemas que se verifiquen y las obstrucciones de las distintas estrategias. El primer objetivo de la vía de franjas es una formulación precisa de los cambios múltiples con bordes libres y de la distancia necesaria para la primera variación.
