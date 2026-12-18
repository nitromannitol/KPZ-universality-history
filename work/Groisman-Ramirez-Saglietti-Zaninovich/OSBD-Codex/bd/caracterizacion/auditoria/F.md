# Revisión F. De una hoja a las cuatro coordenadas

15 de diciembre de 2026, Santiago. Revisión independiente de §47, líneas 13–131, y §48, líneas 5–302, con foco en la identificación conjunta. La conclusión sobre el campo depende de la proposición de §48, líneas 12–19. Verifiqué la forma de esa proposición que se necesita, cómo se usa y qué tiempos exige su demostración. Las estimaciones internas para obtenerla son materia de los controles respectivos. Excluyo la aplicación de §48, líneas 304–329. No uso una caracterización de Dauvergne y Zhang.

**Dictamen.** No encontré una inferencia inválida en el tramo asignado. La variante con un arreglo real aleatorio en \(D_{\mathbb Q}=\mathbb Q^4_\uparrow\) también cierra si la independencia se exige conjuntamente para toda familia finita de intervalos racionales estrictamente separados. Se obtiene una extensión continua casi segura, única en el mismo espacio de probabilidad, con la ley del paisaje en \(C_{\rm loc}(\mathbb R^4_\uparrow)\). La superaditividad y las marginales de un punto bastan para eliminar la separación estricta en la hipótesis de independencia.

## 1. Extremos comunes antes de cualquier regularización

Para \(x,y,s,t\) racionales, \(d=t-s>0\) y \(0<e<d/2\) racional, escribo
\[
X=A(x,s;y,t),\quad Y_e=A(x,s;y,t-e),\quad Z_e=A(y,t-e;y,t).
\]
Por (i), \(X-Y_e-Z_e\ge0\). Un pico de altura cero en (iii) da, con \(\chi\) de ley Tracy–Widom GUE,
\[
X\stackrel{\mathrm{ley}}{=}d^{1/3}\chi-(x-y)^2/d,\qquad Z_e\stackrel{\mathrm{ley}}{=}e^{1/3}\chi,
\]
y la fórmula análoga para \(Y_e\) con duración \(d-e\). La integrabilidad y la escala se siguen de [Dauvergne, Ortmann y Virág, teorema 2.3, definición 10.1 y lema 10.2](https://arxiv.org/pdf/1812.00309v7). Así,
\[
\mathbb E|X-Y_e|\le \mathbb E X-\mathbb E Y_e+2\mathbb E|Z_e|
\le C_{d,x-y}e+C e^{1/3}.
\]
La primera desigualdad usa \(|X-Y_e|\le X-Y_e-Z_e+|Z_e|\). No hay independencia implícita entre los tres sumandos. La cota es localmente uniforme para \(d\) separado de cero y \(|x-y|\) acotado.

Acórtese por la derecha en \(e\) cada intervalo de una familia finita con interiores disjuntos. Ahora hay separación estricta. Las listas finitas de entradas de todos los intervalos convergen conjuntamente en probabilidad en el espacio original. Pasar al límite en la factorización de pruebas continuas acotadas da independencia conjunta de esas listas, y los cilindros generan las leyes de las hojas racionales. A la inversa, las familias estrictamente separadas son subfamilias de una partición que incluye los huecos. Ambas hipótesis conjuntas son equivalentes bajo (i) y (iii).

## 2. Extensión espacial obtenida de los datos racionales

La primera inferencia injustificada al copiar literalmente §47 en la variante racional estaría en las líneas 42–49. Se usaría continuidad espacio-temporal del candidato antes de construirla. También sería prematuro evaluar \(A\) en \(d^{2/3}x\) para un \(x\) racional. Se pueden evitar ambos pasos.

Para cada par racional \(s<t\), (iii) con un pico da la ley de la fila. La columna en \(y\) se determina por todas las probabilidades de \(A(x_i,s;y,t)\le b_i\) simultáneamente, aplicando (iii) a los picos de altura \(-b_i\) y probando la salida en \(y\) contra cero. Si se repite un origen se conserva el menor umbral. Los umbrales racionales determinan la distribución por aproximación decreciente. Esto da exactamente las dos leyes de procesos sobre \(\mathbb Q\).

En las unidades originales se considera
\[
Z_d(x,y)=A(x,s;y,t)+(x-y)^2/d.
\]
Para \(p\ge1\), las dos leyes anteriores, el cambio de escala y la simetría de la referencia dan
\[
\|Z_d(x,y)\|_p\le C_p d^{1/3},\qquad
\|Z_d(x,y)-Z_d(x',y')\|_p
\le C_p\big(|x-x'|^{1/2}+|y-y'|^{1/2}\big).
\]
En el segundo paso se cambia una sola coordenada cada vez. El factor de escala en el incremento es \(d^{1/3}(d^{-2/3})^{1/2}=1\). Es suficiente el [lema 2.4 de DOV](https://arxiv.org/pdf/1812.00309v7) para el proceso de Airy corregido. También vale el lema 10.4 aplicado a la referencia entre 0 y 1, como en §47.

En \([-m,m]^2\), \(m\) entero positivo, el máximo \(M_n\) de incrementos entre vecinos de malla \(2^{-n}\) satisface \(\|M_n\|_p\le C_{m,p}2^{n(2/p-1/2)}\). Para \(p>4\) la serie de \(M_n\) es finita casi seguramente. Las interpolaciones bilineales sucesivas difieren a lo sumo en \(4M_{n+1}\), por comparación en los vértices de la malla fina. Por lo tanto convergen uniformemente a una función continua. En cada punto racional, incluso si no es diádico, el interpolante converge en \(L^p\) al valor del arreglo, por la cota de incrementos. Por unicidad del límite e intersección numerable coinciden todos los valores dados para todos los pares de tiempos racionales. La extensión es una función medible de su propia hoja, lo que preserva la independencia.

Ya es legítimo reescalar el espacio. El mismo argumento en cuadrados unitarios de cualquier ubicación para la hoja normalizada da la cota uniforme de §47, líneas 64–86. Sumar las potencias de orden \(p>8\) de los supremos ponderados por \((1+|i|+|j|)^{-1/4}\) en los cuadrados de la retícula da
\[
|Z_d(x,y)|\le V_{s,t} d^{1/3}
\left(1+\frac{|x|+|y|}{d^{2/3}}\right)^{1/4},
\qquad \sup_{s<t}\|V_{s,t}\|_p<\infty
\]
para cada orden finito, tomando momentos superiores cuando hace falta. El supremo es sobre tiempos racionales deterministas y está fuera de la norma. La continuidad espacial extiende (i) simultáneamente en las posiciones y (iii) en ley para cada lista finita real por separado. Aproximando por máximos crecientes sobre subconjuntos finitos de un denso numerable se obtiene la ley de salida para cada perfil continuo de crecimiento a lo sumo lineal. La parábola confina los optimizadores uniformemente en compactos de destinos. Los supremos numerables justifican también la medibilidad conjunta al integrar contra un perfil independiente.

## 3. Composición y tiempos del argumento de intercambio

Para \(s<r<t\) racionales y \(x,y\) racionales, el supremo sobre \(z\in\mathbb Q\) de la suma de las dos hojas consecutivas depende de una fila y una columna independientes. Por sus leyes y la composición de la referencia tiene la ley de \(A(x,s;y,t)\). La cota superior por esa misma variable en el espacio original implica igualdad casi segura. En compactos de \((x,y)\), la estimación anterior hace tender la oferta uniformemente a \(-\infty\) cuando \(|z|\to\infty\), mientras que la oferta en cero tiene mínimo finito. Se obtiene máximo sobre \(\mathbb R\) y continuidad conjunta del valor, de modo que la igualdad se extiende a todos los extremos espaciales. Todas las ternas racionales caben en una misma intersección de probabilidad uno. Se permite en particular sustituir entradas aleatorias y permutar dos supremos.

Fijados \(s_0,T\) racionales, \(T>0\), defínase
\[
\bar A(x,s;y,t)=T^{-1/3}A(T^{2/3}x,s_0+Ts;T^{2/3}y,s_0+Tt)
\quad (s<t\text{ racionales}).
\]
Los picos originales que corresponden a \((x_i,h_i)\) son \((T^{2/3}x_i,T^{1/3}h_i)\). Por el paso espacial y la simetría de la referencia, (iii) vale para \(\bar A\). La independencia y la composición se preservan. Para §48 basta tomar \(0<\gamma<1/2\) racional, \(s_j=j(1-\gamma)/n\), y después \(\gamma\downarrow0\) por racionales. Las escalas espaciales y los perfiles pueden tomar valores reales. El paso final de longitud \(\gamma\) controla el error por \(C_k\gamma^{1/3}\) comparando ambos resultados con el perfil a \(1-\gamma\), sin apelar a continuidad temporal del candidato. La [invariancia de Busani, Seppäläinen y Sorensen, teorema 2.1 y apéndice D](https://arxiv.org/pdf/2203.13242v8) se usa para la referencia independiente. La pendiente \(a_i\) corresponde a \(\xi_i=a_i/2\) y varianza dos por unidad de longitud. Para el candidato basta aquí el control de la columna final en unidades de esa duración.

## 4. Identificación conjunta de la hoja

El dato decisivo de §48, líneas 12–26, es la ley conjunta de \(B\) y del vector de alturas para una lista de \(k\) destinos arbitrarios. Probar contra \(\psi(B)\) por la parte real o imaginaria de un carácter, dividida por una constante que controle sus dos primeras derivadas, determina esa ley. La cancelación de las líneas 176–212 conserva el factor \(\psi(B)\), medible respecto del exterior. Por ello sobrevive la información necesaria para cambiar la ley del dato inicial y restarle sus valores.

Para fijar la ley de cualquier lista de pares \((x_i,y_i)\), ordénense los pares por \(x_i\), con desempate determinista, y elíjanse \(a_i=i/(k+1)\). El orden de los \(y_i\) es libre. Para \(W\) entero positivo la transformación de las líneas por \(B_j+\phi_j-\phi_j(0)\) tiene densidad con respecto a la ley de \(B\) por el cambio de medias de un vector finito de incrementos gaussianos. Las particiones deben incluir el cero, omitiendo tramos de longitud nula. Los puentes y los incrementos exteriores conservan su ley. Como \(B\) era independiente de la hoja, el cambio de medida sólo cambia la distribución del dato inicial. La igualdad conjunta ya es exacta para cada \(W\) y se puede ponderar por truncación. Las constantes de las líneas desaparecen al reanclar. Se obtiene la igualdad en ley, para \(P=\bar A_{0,1}\) o \(R_{0,1}\), de los vectores
\[
\big((P U_i^W)(y_i)-U_i^W(x_i)\big)_{i=1}^k .
\]

Para verificar el límite, en cada una de las dos optimizaciones de §48, líneas 275–296, sea \(S_i\) el supremo sin perturbación y \(c_i\) el valor de la lista constante \(p_j=x_i\). Ambos son finitos por la deriva a la izquierda de las diferencias de líneas, el crecimiento lineal del perfil y la parábola de la hoja. Tras añadir \(|p|_\phi-iW\), la lista constante sigue dando \(c_i\). La pérdida de las líneas 241–261 se verifica integrando las pendientes a lo largo de los tramos ordenados. Desde la primera entrada en una banda positiva, la longitud positiva total es a lo sumo uno, pues los picos posteriores sólo pueden desplazarse hacia la izquierda. La longitud perdida en la línea \(i\) sólo puede reponerse a pendiente \((i-1)W\) o menor. En \([x_i,x_i+1]\) todas las pendientes disponibles son \(-2W\) salvo en los vértices. Las dos pérdidas se suman y cubren también picos coincidentes.

Así, para \(r_p\ge\varepsilon\), el valor perturbado es a lo sumo \(S_i-W\min(\varepsilon,1)\), menor que \(c_i\) para \(W\) suficientemente grande. Para \(r_p<\varepsilon\), el orden sitúa **todas** las posiciones dentro de \(\varepsilon\) de \(x_i\). El término añadido es no positivo y el módulo de continuidad local del dato sin perturbar acota el exceso sobre \(c_i\) por una cantidad que tiende a cero. Ambos supremos perturbados convergen a sus respectivos \(c_i\), simultáneamente para los \(k\) índices. Su diferencia converge a \(P(x_i;y_i)\). No intervienen unicidad del máximo, independencia entre destinos ni intercambios de límite uniformes en \(k\). Al deshacer la permutación se identifican todas las leyes finito-dimensionales y por continuidad la ley en \(C_{\rm loc}(\mathbb R^2)\). Deshacer el cambio de escala da cada hoja a tiempos racionales.

## 5. Recuperación conjunta del campo

Para una lista finita de consultas racionales ordénense todos sus tiempos distintos \(t_0<\dots<t_n\). Las hojas \(K_j=A_{t_{j-1},t_j}\) tienen la misma ley **producto** que en la referencia. Cada consulta entre \(t_a\) y \(t_b\) vale casi seguramente
\[
\sup_{z_{a+1},\ldots,z_{b-1}\in\mathbb Q}
\sum_{j=a+1}^{b} K_j(z_{j-1},z_j),\qquad z_a=x,\ z_b=y.
\]
Si \(b=a+1\) se evalúa directamente. La fórmula es medible y usa las mismas hojas para todas las consultas, incluso cuando se cruzan o anidan intervalos. De aquí se obtiene la ley del arreglo completo en \(\mathbb R^{D_{\mathbb Q}}\).

Sea \(K_m^*=[-m,m]^4\cap\{t-s\ge1/m\}\). La continuidad uniforme en cada \(D_{\mathbb Q}\cap K_m^*\) es una condición boreliana del arreglo. Se escribe para cada \(m,\ell\) la existencia de \(n\) tal que todos los pares de puntos de ese conjunto a distancia menor que \(1/n\) tengan valores a distancia a lo sumo \(1/\ell\). Esa condición simultánea tiene probabilidad uno por igualdad con la restricción de la referencia. Los compactos son poliedros racionales, sus puntos racionales son densos y sus interiores agotan el dominio. Las extensiones por completitud coinciden en los solapamientos. El mapa de extensión, definido como cero fuera del evento, es medible en la topología localmente uniforme porque las evaluaciones racionales generan la sigma-álgebra boreliana. Esto da una extensión única casi segura con la ley de \(R\). Si ya se partía de un campo continuo, coincide con esa extensión. Un campo arbitrario dado además fuera de los racionales podría modificarse en un punto irracional sin tocar ningún dato exigido en \(D_{\mathbb Q}\).

## 6. Intentos de refutación y alcance

**Una entrada sin el argumento temporal.** Sean \(I=[-2,-1]\), \(J=[1,2]\) y \(u,v\) funciones suaves no nulas, con valores en \([0,1]\), apoyadas en \(I,J\) respectivamente. Considérese
\[
K(x,y)=-(x-y)^2+\varepsilon\big(Xu(x)v(y)+Yv(x)u(y)\big),
\qquad 0<\varepsilon<1.
\]
En las dos leyes se toma \(X\) Bernoulli simétrica y respectivamente \(Y=X\) e \(Y=1-X\). Dado un perfil finito, si su mayor altura en \(I\) domina a la de \(J\), toda oferta de \(J\) hacia \(I\) pierde contra un pico en \(I\), por la diferencia entre costes \(4-\varepsilon\) y \(1\). La salida completa depende a lo sumo de \(X\). En el otro orden depende a lo sumo de \(Y\). Si falta uno de los grupos sólo puede intervenir un coeficiente. Las salidas tienen la misma ley para cada entrada, y las hojas difieren al evaluar en los dos rectángulos cruzados. Para \(\varepsilon\) pequeño la derivada mixta sigue siendo positiva, así que también respetan Monge. El ejemplo descarta la inferencia estática general. No satisface las leyes de referencia ni proporciona un campo temporal que contradiga el teorema.

**Si se debilitara además la independencia a pares.** La aproximación de §1 preserva el orden de independencia pedido. Con independencia sólo de pares todavía se identifica cada hoja. La composición usa una pareja, y en §48 el exterior de la hoja intermedia del candidato involucra una única hoja más del candidato, siendo el resto de otra realización independiente. La primera inferencia que requeriría prueba adicional es la ley producto de §5.

Se puede precisar este límite mediante un criterio condicional. Para \(R\), sea \(H=R_{0,1}\) y sea \(D=(R_{0,1/2},R_{1/2,1})\). Si \(D\) es función medible de \(H\) casi seguramente, la independencia por pares basta. En efecto, por la composición y la ley del par, esa misma relación se transfiere al candidato y por escala a todos los intervalos racionales bisecados. Cualquier lista finita de tiempos racionales cabe en una grilla de \(2^n\) pasos de una longitud racional común. Bisecciones sucesivas reconstruyen todas las hojas elementales a partir de la total con la misma ley que en la referencia.

Si esa recuperabilidad falla, existe una función acotada \(U\) de \(D\) con \(|U|\le1\), \(\mathbb E[U\mid H]=0\) y \(\mathbb E U^2>0\). Basta centrar condicionalmente un indicador de un generador numerable que no sea medible respecto de \(H\) salvo conjuntos nulos, usando que \(H\) es función de \(D\). En cinco bloques unitarios separados con extremos enteros tómense las copias \(U_j\) por traslación temporal. Cambiar la ley de \(R\) con densidad
\[
1+\delta\prod_{j=1}^5 U_j,\qquad 0<\delta<1,
\]
preserva la ley de cualquier pareja de hojas. Sus cuatro extremos dejan al menos un bloque sin extremo en su interior. Por composición, en ese bloque las consultas utilizan como máximo su hoja total. Al condicionar en la hoja total y las hojas de la partición exterior que incluye los otros bloques y sus mitades, la media del factor centrado en el bloque elegido es cero por independencia. Sin embargo, la esperanza del producto pasa de cero a \(\delta\prod_j\mathbb E U_j^2>0\). La continuidad absoluta preserva tanto la continuidad del campo como la composición. Esto daría un contraejemplo bajo independencia sólo por pares. Aquí no decido la recuperabilidad de las dos medias hojas desde una hoja ordinaria. Ninguna de las dos ramas del criterio es premisa de la identificación bajo independencia conjunta.
