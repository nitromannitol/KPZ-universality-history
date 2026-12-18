# Separación para entradas puntuales y una tasa logarítmica para la hoja

Candidata del 15 de diciembre de 2026, pendiente de revisión independiente. El resultado es condicional a (Una) de [N318](../alternativas/finito_perfil.md), los controles geométricos especificados en §6 y los resultados externos indicados. En particular se usa el teorema 6.1 de [Agarwal, Sarkar y Virág, v1](https://arxiv.org/pdf/2611.18360v1#page=27), en adelante ASV. No se asume la ley límite de OSBD. No se emplea la mejora para la semilla de N321.

## 1. Enunciado y estrategia

En las coordenadas de [N293](../alternativas/finito_barreras.md), líneas 5–15, sean $A$ el campo de OSBD crudo a tiempo físico $T$, con fase determinista y precio determinista en un compacto interior, y $R$ el paisaje dirigido. Sólo en las salidas finales se permite tomar el piso, denotado por $A^{\rm fin}$. Para $v\ge2$ consideramos $1\le k\le v$ parejas deterministas de coordenadas espaciales de módulo a lo sumo $v$, ordenadas por $x_1\le\cdots\le x_k$, sin separación mínima. Todas las uniformidades en las listas y parámetros son exteriores.

**Proposición.** Bajo los insumos anteriores existen $a,C,v_0$ tales que si $v\ge v_0$ y $T\ge\exp(v^a)$, entonces
$$
 d_{\rm BL}\left(
    \operatorname{Ley}\big((A_{0,1}^{\rm fin}(x_i;y_i))_{i\le k}\big),
    \operatorname{Ley}\big((R_{0,1}(x_i;y_i))_{i\le k}\big)\right)
       \le C/v .
 \tag{Hoja-log}
$$
La distancia usa tests acotados en valor absoluto por uno y Lipschitz de constante uno en norma máxima. Se conserva el orden con la restricción al acceso en toda la lista y normalización a probabilidad. Por la reducción de [N319](../alternativas/finito_campo.md) esto da una potencia de $(\log T)^{-1}$ para $W_p$ en compactos del campo interpolado a cuatro variables, para cada $1\le p<\infty$, como se detalla en §7.

Se hace el intercambio de [N317](intercambio_cuantitativo.md) con entradas puntuales desde el comienzo. En cada tiempo interior $s$, los perfiles que llegan desde el pasado son
$$
                        H_i(x)=R_{0,s}(x_i;x).
$$
Una sola transición de [N318](../alternativas/finito_perfil.md) basta en los exteriores compatibles de N317. En los incompatibles se requiere una estimación que permita sumar el resto de Taylor. El problema es acotar la probabilidad de que en la misma celda varíe $H_j-H_i$, con $i<j$, y haya cerca un máximo aproximado de $H_i$ sumado a una columna independiente.

La idea es intercalar, en el mismo campo pasado, dos perfiles del horizonte con orígenes a ambos lados de los intereses. En un intervalo a izquierda de la celda se pregunta si $H_i$ coincide en incrementos con el del horizonte inferior. Si coincide, se paga el determinante de tres brownianos en ese intervalo, junto con la persistencia del contacto más a la izquierda, sugerida por el investigador principal. Si no coincide, aparecen tres geodésicas disjuntas. En esa rama se usa la representación **bilateral** de la hoja en un único ensamble de Airy, de [Dauvergne y Virág, v4, teorema 14.2](https://arxiv.org/pdf/2104.08210v4#page=108), en adelante DV. Al fijar dos intervalos pequeños de la primera curva, los dos eventos de variación son crecientes en el resto de ella. El contacto es decreciente. Esto permite cobrar por separado el costo de las tres geodésicas y el de la persistencia, sin que aparezca el inverso de una probabilidad de aceptación de Gibbs.

## 2. Estimación de referencia en una celda

Sean $V\ge2$ y $0<q<1$. El parámetro $V$ acota el tamaño de las posiciones, los inversos de las duraciones y las demás escalas macroscópicas de esta sección. Escribimos
$$
                 \alpha=q^{0.49},\qquad \delta=q^{0.39}.
$$
Supondremos $q\le V^{-B_0}$, con $B_0$ suficientemente grande fijo, y $\log(1/q)\le V$. En la aplicación $q$ es del orden de una potencia negativa fija de $V$ con exponente suficientemente grande. Las constantes polinómicas $C V^C$ que aparecen en §§2–5 tienen exponentes acotados independientemente de cuán grande se elija ese exponente negativo. Un error $e_V$ es de orden $O_m(V^{-m})$ para todo $m>0$. Cambia de línea en línea. En la aplicación también se podrán sumar números polinómicos fijos de tales errores.

En una losa de referencia de duración $s\in[V^{-1},1]$ tomemos las curvas $H_i,H_j$ con $|x_i|,|x_j|\le V$ y $x_i<x_j$. Sea $G$ una columna de otra losa independiente de duración $w\in[V^{-1},1]$ hacia un destino $y$ con $|y|\le V$. Para $|z|\le V$, sea $I=[z,z+q]$. Denotemos por $\Delta_J f$ el valor en el extremo derecho menos el del izquierdo en un intervalo cerrado $J$. Definimos
$$
 \begin{aligned}
 E_+&=\{\Delta_I(H_j-H_i)>0\},\\
 C_z&=\left\{\sup_{|u-z|\le R_*}
    (H_i(u)-H_i(z)+G(u)-G(z))\le c_0\alpha\right\}.
 \end{aligned}
$$
Aquí $c_0$ es cualquier constante fija positiva y $R_*=V^{-30}$. Se supone $4\delta<R_*$, lo que se garantiza con $B_0$ grande. Los incrementos de $H_j-H_i$ son no negativos por cruce.

**Lema de separación.** Con esas convenciones,
$$
                    \mathbb P(E_+\cap C_z)
                  \le C V^C q^{1.55}+e_V.
 \tag{Celda-Airy}
$$
El control es uniforme aunque la distancia $x_j-x_i$ tienda a cero. Si son iguales, $E_+$ es vacío.

Registramos una estimación de incrementos que se usará varias veces. Para $H_i,G$, salvo error $e_V$, en $[z-1,z+1]$ todo incremento de longitud $b\in[q,1]$ es en módulo $\le C V^C \sqrt b$ y las oscilaciones a distancias $\le 10q$ son $\le\alpha$ al aumentar $B_0$. Basta usar la [proposición 10.5 de DOV v7](https://arxiv.org/pdf/1812.00309v7#page=57) en cajas unitarias para el campo compensado, con duración uno después de escalar, la estacionariedad del compensado y la variación de la parábola. Se usan $O(V^C)$ cajas, las normas del módulo tienen todos los momentos en cada una, el logaritmo de la malla está acotado por $O(V)$ y el factor $s^{1/3}$ de alturas cancela la raíz de $s^{-2/3}$ en las distancias. Para distancias mayores que la longitud espacial de una caja se puede sumar sobre las cajas y absorber una potencia fija de $V$. La cota a distancias menores que $q$ usa que $\sqrt b$ por el factor logarítmico del módulo tiene supremo $O(\sqrt q(1+\log(1/q))^C)$ en $0<b\le q$. La misma estimación vale para un browniano de varianza dos con deriva de tamaño polinómico fijo, por reflexión o por su módulo usual.

## 3. Los dos perfiles auxiliares y la rama de coincidencia

### 3.1. Comparaciones de incrementos

En la losa de $H_i$ hacemos evolucionar un horizonte de dos parámetros con derivas $-\lambda,\lambda$, $\lambda=V^4$, independiente inicialmente de la losa. Sean $h_-,h_+$ los dos resultados. En virtud de [BSS v8, teorema 2.1 y definición D.1](https://arxiv.org/pdf/2203.13242v8#page=7) con parámetros $\pm\lambda/2$, sus incrementos conjuntos tienen la ley de los de
$$
             C_1(x),\qquad
             C_1(x)+\sup_{u\le x}(C_2(u)-C_1(u)),
 \tag{Dos derivas}
$$
con $C_1,C_2$ brownianos bilaterales independientes de varianza dos y derivas $-\lambda,\lambda$. Cada marginal es browniano con su deriva. Estos perfiles son independientes de $G$. El uso de la ley en (Dos derivas) se hará después de obtener eventos necesarios que sólo dependan de sus incrementos y de $G$.

Sea
$$
       x_-=x_i-s^{2/3}\lceil V^6/s^{2/3}\rceil,\qquad
       H_-(u)=R_{0,s}(x_-;u).
$$
Distinguimos $H_-$, desde una espiga determinista, de $h_-$, desde el horizonte. Con error $e_V$, en $[z-1,z+1]$ vale el orden de incrementos
$$
                 H_-\preceq h_-\preceq H_i\preceq H_j\preceq h_+ ,
 \tag{Orden}
$$
donde $f\preceq g$ significa que $g-f$ es no decreciente.

En efecto, para un destino $u=z\pm1$ la posición óptima desde un browniano de deriva $a=\pm V^4$ está a distancia $\le V^2$ de $p_0=u+as/2$, salvo error $e_V$. Al completar cuadrados, la penalización de una posición $p$ es $(p-p_0)^2/s$ respecto de $p_0$. Los incrementos del browniano sin deriva a partir de $p_0$ se acotan en módulo por $V(1+|p-p_0|)$ salvo error $e_V$ por reflexión y suma sobre intervalos enteros. Para la columna compensada de la losa sirve la misma cota con una constante, por [DOV v7, lema 10.2 y proposición 10.6](https://arxiv.org/pdf/1812.00309v7#page=58) a escala $s$, cubriendo cada intervalo unitario por $O(1+V^{2/3})$ ventanas y sumando los fallos. Así se excluyen las posiciones a distancia $\ge V^2$. El argumento también da coercividad. Por monotonía de los orígenes mínimos, en toda la ventana los seleccionados para $h_-$ están entre $x_-$ y $x_i$, y los de $h_+$ a la derecha de $x_j$. Para esta monotonía basta el cruce. Ante dos mínimos en orden invertido, el intercambio en el encuentro produciría un origen óptimo menor para el destino izquierdo. La comparación de incrementos con una espiga de origen situado siempre a la derecha se obtiene usando el óptimo del perfil en el extremo derecho de cada subintervalo y el cruce con la espiga hacia el izquierdo. Para una espiga situada a la izquierda se usa el óptimo del perfil en el extremo izquierdo. Esto prueba (Orden) sin condicionar las leyes de (Dos derivas) a la localización.

### 3.2. Coincidencia en un intervalo a izquierda

Supongamos $E_+\cap C_z$, el orden de §3.1 y
$$
                \Delta_{[z-\delta,z]}(H_i-h_-)=0 .
$$
Entonces $H_i$ y $h_-$ coinciden en incrementos en ese intervalo. Además $\Delta_I(h_+-h_-)>0$. Por (Orden), para $0\le b\le R_*$ el incremento de $H_i$ desde $z$ hasta $z+b$ domina al de $h_-$, y el de $H_i$ desde $z$ hasta $z-b$ domina al de $h_+$. Retenemos como condiciones necesarias
$$
 \begin{aligned}
 &\Delta_I(h_+-h_-)>0,\\
 &h_-(u)-h_-(z)+G(u)-G(z)\le c_0\alpha
                         &&(z-\delta\le u\le z+R_*),\\
 &h_+(u)-h_+(z)+G(u)-G(z)\le c_0\alpha
                         &&(z-R_*\le u\le z-\delta).
 \end{aligned}
$$
Ya podemos sustituir los dos horizontes por (Dos derivas) en ley. Salvo fallo $e_V$ las oscilaciones de $C_1,C_2$ en $I$ son $\le\alpha$ por §2. El aumento del supremo corrido obliga a
$$
   C_2(u)-C_2(z)-C_1(u)+C_1(z)\le2\alpha\qquad (u\le z).
 \tag{Récord}
$$

Para $G$ usamos una simplificación sugerida por el investigador principal. Condicionamos en su segunda curva, el exterior de $[z-1,z+1]$ y $G(z)$. Como se justifica en §5, se tienen dos puentes de varianza dos condicionados a permanecer sobre la segunda curva. Con el ancla **aún en $z$** los dos eventos de contacto son decrecientes en $G$ sobre ambas ramas, a $C_1,C_2$ fijos. Por asociación se pueden sustituir los dos puentes por puentes libres para un mayorante. Las pendientes de las cuerdas tienen módulo $\le V^6$ salvo un fallo exterior $e_V$, por las colas de los tres valores de la columna compensada a escala $w$ y por $|z-y|\le 2V$, $w^{-1}\le V$. En la primera mitad de cada rama desde $z$, un puente libre de pendiente de cuerda $a$ está dominado en densidad por $\sqrt 2$ por un browniano de deriva $a$. En efecto, descontada la cuerda el cociente es la densidad libre del tramo restante hacia cero dividida por la densidad en cero a tiempo uno. Así, condicionalmente a los extremos buenos de $G$, podemos emplear en ambos intervalos de longitud $R_*$ dos brownianos independientes, también independientes de $C_1,C_2$, con las respectivas derivas de módulo $\le V^6$, pagando en total un factor dos. La sustitución de (Dos derivas) en esta comparación es legítima por independencia del ensamble de $G$.

En la tercera línea, **después** de esta sustitución, cambiamos el ancla a $z-\delta$ y el umbral a $C V^C\sqrt\delta$, usando la cota de incrementos de §2 para $h_+$ y el browniano del mayorante, con costo $e_V$. Denotamos aún por $G$ al proceso de las dos ramas brownianas ancladas en $z$.

Separamos tres tramos. En cada uno las curvas se reanclan en el extremo desde donde se recorre el tramo.

* A izquierda desde $z$ hasta $z-\delta$, (Récord) y la segunda línea anterior fuerzan el orden de tres brownianos independientes $C_2^-, C_1^-, -G^-$, con desplazamientos iniciales que dejan dos huecos de tamaño $C\alpha$. El signo superior $-$ designa incrementos hacia atrás.
* A derecha desde $z$ hasta $z+R_*$, se exige el orden de dos brownianos independientes $C_1^+,-G^+$ con hueco $C\alpha$.
* A izquierda desde $z-\delta$ hasta $z-R_*$, se exige el orden de $h_+^-,-G^-$ con hueco $C V^C\sqrt\delta$.

En el último tramo $h_+$ es el segundo perfil en (Dos derivas). Los incrementos de ese perfil hasta $z-\delta$ son medibles respecto de los incrementos de $C_1,C_2$ **anteriores** a $z-\delta$, porque al reanclar se cancelan las constantes en los dos supremos corridos. Por tanto son independientes de todos los incrementos posteriores de $C_1,C_2$, y en el último tramo tienen su ley marginal browniana. Los tres eventos usados son independientes en este mayorante. No se ha retenido el evento de récord sobre el pasado anterior a $z-\delta$, pues de (Récord) se toma sólo el primer tramo.

Después de escalar cada tramo a duración uno las derivas son acotadas, pues $V^6\sqrt{R_*}\le1$. Las probabilidades de supervivencia se acotan por una constante por el cubo del hueco reescalado para tres curvas y por una constante por el hueco para dos curvas, por [N297, líneas 191–197](../prueba/72_unicidad.md) y [N310, §8.4](horizonte.md). Se pueden agrandar los huecos para incluir las desigualdades no estrictas. Para los huecos grandes basta la cota uno. El costo total de esta rama es
$$
   C\left(\frac{\alpha}{\sqrt\delta}\right)^3
      \frac{\alpha}{\sqrt{R_*}}\,
      \frac{C V^C\sqrt\delta}{\sqrt{R_*-\delta}}+e_V
             \le C V^C q^{1.57}+e_V .
 \tag{Coincidencia}
$$
El tramo exterior a izquierda proporciona el factor $\sqrt\delta$ que se perdería si se descartara todo lo anterior a $z-\delta$.

## 4. Dos variaciones y una primera curva común

### 4.1. Costo geométrico

En la otra rama, salvo el fallo de (Orden),
$$
   \Delta_{[z-\delta,z]}(H_i-H_-)>0,\qquad E_+ .
 \tag{Dos variaciones}
$$
Sólo retendremos las espigas deterministas. El evento de (Dos variaciones) obliga a que tres geodésicas desde $x_-,x_i,x_j$ hasta $z-\delta,z,z+q$, respectivamente, sean disjuntas. En efecto un encuentro entre las dos primeras permitiría intercambiar sus continuaciones y contradiría la primera desigualdad estricta. Lo mismo ocurre con la segunda y la tercera por $E_+$. La ordenación y la continuidad separan también la primera de la tercera.

Usamos la simetría por intercambio de tiempos y extremos de [DV v4, proposición 14.1](https://arxiv.org/pdf/2104.08210v4#page=108). En la losa invertida y reescalada a duración uno, tras trasladar el origen espacial a $z$, las tres salidas originales quedan como entradas en una ventana de radio $\delta/s^{2/3}$ y los tres orígenes originales como destinos en una ventana de radio $C V^C$. Así, por [ASV, teorema 6.1](https://arxiv.org/pdf/2611.18360v1#page=27), con $\eta=0.01$,
$$
             \mathbb P\{\text{Dos variaciones}\}
                  \le C V^C \delta^{1.49}.
 \tag{Tres}
$$
Aquí se usa la potencia $3/2-\eta$ en la ventana pequeña y el costo polinómico en la grande, sin requerir que los tres puntos de partida originales estén a distancias comparables.

Partimos $[z-\delta,z]$ en anillos consecutivos $J=[z-2b,z-b]$, $b=\delta/2,\delta/4,\ldots$, mientras $b\ge q$, y un intervalo final $J=[z-b_0,z]$ con $q\le b_0<2q$. Definimos
$$
              E_J=E_+\cap\{\Delta_J(H_i-H_-)>0\}.
$$
Por monotonía, la unión de esos eventos equivale a (Dos variaciones), y cada uno tiene la cota (Tres). El número de intervalos es $O(1+\log(1/q))$. Probaremos que cobrar además $C_z$ cuesta el factor adicional $C V^C\alpha^2$ para cada intervalo.

### 4.2. Monotonía condicional a los dos intervalos

Por traslación y escala trabajemos en las variables de la hoja de duración uno con origen espacial en $x_i$. En ellas $H_i$ es la primera línea parabólica $A_1$ del ensamble de Airy, salvo el cambio de unidades. Los otros dos orígenes son $a_+=(x_j-x_i)/s^{2/3}>0$ y $a_-=(x_--x_i)/s^{2/3}<0$. Usamos [DV, teorema 14.2, (14.3)](https://arxiv.org/pdf/2104.08210v4#page=108). En una misma realización del ensamble $A$ los incrementos de la hoja con origen positivo racional se obtienen estabilizando incrementos de LPP desde $(-\sqrt{n/(2a_+)},n)$ hasta la primera línea. Para los orígenes negativos racionales se usa exactamente el mismo ensamble, reflejado en el argumento espacial, con $|a_-|$ y destinos reflejados. Sólo se necesitan incrementos. Denotemos por $I',J'$ las imágenes de los dos intervalos al cambiar a esas variables.

Fijemos todas las líneas inferiores y los valores de $A_1$ en $I'\cup J'$. A origen positivo racional, llamemos $Y_n(u)$ al valor LPP desde el punto de partida anterior hasta $(u,2)$, con $n\ge2$. Esta función depende únicamente de las líneas inferiores. Restado $A_1(t)$, el valor hacia $(t,1)$ es
$$
       M_n(t)=\sup_{-\sqrt{n/(2a_+)}\le u\le t}
                                  (Y_n(u)-A_1(u)).
$$
De hecho basta separar el último salto de 2 a 1, permitiendo saltos sucesivos sin intervalo intermedio. Para dos racionales $t_1<t_2$ interiores a $I'$ y $n$ grande, la condición $M_n(t_2)>M_n(t_1)$ dice que el supremo en $[t_1,t_2]$ supera al anterior. El primero está fijo y el anterior puede sólo disminuir al aumentar la primera curva fuera de $I'\cup J'$. Por tanto la condición es creciente en esa curva libre. La presencia en $Y_n$ de otros máximos corridos, posiblemente no constantes, no afecta este argumento.

Al pasar al límite, esta monotonía se mantiene para una versión del evento de incremento estricto. Para precisarlo, se toma el límite inferior de los eventos en $n$, que coincide casi seguramente con la desigualdad estricta en la hoja por estabilización de los incrementos en los puntos racionales. Se toma después la unión numerable en $t_1,t_2$ racionales interiores a $I'$. Por continuidad y monotonía esto equivale a incremento estricto sobre $I'$. Si $a_+$ no es racional, se toma una sucesión positiva racional **creciente** hacia $a_+$. Por cruce los incrementos de la hoja entre dos destinos fijos son no decrecientes con el origen. Por continuidad la unión de los eventos de incremento estricto sobre esa sucesión es el evento requerido. No hay una aproximación de una igualdad por una desigualdad estricta de tamaño fijo.

Para el origen negativo se repite el argumento en la variable espacial invertida. La diferencia $H_i-H_-$ en $J$ pasa, al cambiar de sentido, a la diferencia de la curva con origen positivo en las variables reflejadas menos la primera. El intervalo de la prueba es ahora $-J'$. Aumentar la curva fuera de $I'\cup J'$ también aumenta la curva reflejada fuera de $(-I')\cup(-J')$. En nuestra elección $a_-$ ya es racional. Obtenemos, para $E_J$, una versión boreliana creciente en los valores de $A_1$ fuera de $I'\cup J'$ fijados todos los demás datos indicados. Las versiones coinciden simultáneamente en los conjuntos de probabilidad plena que se precisan, pues las pruebas son numerables para cada elección determinista de parámetros.

## 5. Cobrar el contacto por remuestreo

Realizamos también $G$ como primera curva de un ensamble parabólico independiente, usando la simetría de DV. Volvemos a las variables físicas de la losa macroscópica. En las dos realizaciones, condicionamos en todas las líneas inferiores y en las dos primeras curvas fuera de
$$
              O=(z-R_*,z+R_*)\setminus(I\cup J).
$$
La información condicionada se llama $\mathcal F$. En particular ambas curvas están fijas en $z$, en los dos intervalos $I,J$ y en todos los extremos de las componentes de $O$. Por la [propiedad de Gibbs browniana, Dauvergne v4, §2](https://arxiv.org/pdf/2302.00097v4#page=12), las curvas libres son, condicionalmente, puentes independientes en las componentes, de varianza dos por unidad y con sus extremos fijados, cada uno condicionado a permanecer sobre su segunda curva. Las escalas de duración no cambian la difusión. Para la unión finita de intervalos la afirmación se deduce remuestreando primero el intervalo completo y condicionando luego en los dos intervalos interiores. La condición de no tocar factoriza al fijar esos tramos.

En este condicionamiento $E_J$ es creciente por §4.2 y $C_z$ es decreciente, pues los valores en $z$ están fijados. La asociación de los puentes condicionados y la dominación de los puentes libres dan
$$
 \mathbb P(E_J\cap C_z\mid\mathcal F)
   \le\mathbb P(E_J\mid\mathcal F)\,
       \mathbb P(C_z\mid\mathcal F)
   \le\mathbb P(E_J\mid\mathcal F)\,
       \mathbb P_{\rm libres}(C_z\mid\mathcal F).
 \tag{Separar}
$$
La segunda dominación se entiende para el evento decreciente.

Damos detalles de asociación para evitar una hipótesis sobre las probabilidades de aceptación. En una malla finita, la densidad de un puente libre es un producto de núcleos gaussianos entre tiempos consecutivos, salvo normalización. Cada núcleo satisface la desigualdad de retículo porque la derivada mixta del logaritmo es positiva. Cortar en cada nodo por una restricción inferior conserva la desigualdad. La [desigualdad de Fortuin, Kasteleyn y Ginibre, proposición 1](https://math.bme.hu/~balint/oktatas/perkolacio/percolation_papers/fortuin_kasteleyn_ginibre.pdf#page=3) da asociación, también para el producto de los puentes. Puede aplicarse su versión finita en una red de alturas y pasar por sumas de Riemann en cajas crecientes para funciones continuas acotadas crecientes. En mallas temporales anidadas densas con interpolación lineal, imponer valores al menos iguales a la barrera más un margen fijo positivo da en el límite el puente condicionado a la misma restricción continua. Se escoge el margen menor que las separaciones en los extremos. La probabilidad es positiva por soporte del puente. Haciendo decrecer el margen a cero se obtiene por continuidad el evento de permanecer estrictamente por encima en el compacto. Así se conserva la asociación para funciones crecientes continuas acotadas. Para un evento creciente boreliano, se toma dentro de él un compacto de masa arbitrariamente próxima y su clausura superior por orden, que es cerrada por compacidad y permanece dentro del evento. La distancia uniforme a este cerrado es no creciente al aumentar la trayectoria, como se ve tomando el máximo punto a punto con ella. La exponencial de menos $n$ veces la distancia aproxima su indicador. Esto extiende la asociación a eventos crecientes borelianos. Finalmente, el puente libre asociado condicionado al evento creciente de no tocar domina al libre para la misma clase de pruebas. De aquí (Separar) para cada exterior admisible, sin costo por el inverso de ninguna aceptación.

Para usar la última probabilidad de (Separar) exigimos sólo en los **extremos fijados** las cotas de incrementos de §2 respecto de $z$. Este requisito es $\mathcal F$-medible y excluye masa $\le e_V$. En una componente de longitud $h$ la suma de los dos puentes libres es un puente de varianza cuatro. Si las distancias de sus alturas extremas al techo $H_i(z)+G(z)+c_0\alpha$ son $a,b'\ge0$, su probabilidad de no superarlo es
$$
                     1-\exp(-ab'/(2h))\le ab'/(2h)
$$
por reflexión. Si algún extremo supera el techo la probabilidad es cero.

Para $J=[z-2b,z-b]$ el tramo exterior izquierdo, de longitud $R_*-2b$, tiene distancias a lo sumo $C V^C\sqrt{R_*}$ y $C V^C\sqrt b$. Se usó aquí $\alpha$ absorbible en $C V^C\sqrt b$ cuando $b\ge\alpha^2$. Si $q\le b<\alpha^2$, conservamos en la segunda distancia $C V^C(\sqrt b+\alpha)$. El tramo central, de longitud $b$, tiene distancias a lo sumo $C V^C(\sqrt b+\alpha)$ y $c_0\alpha$. El derecho, de longitud $R_*-q$, tiene distancias a lo sumo $C\alpha$ y $C V^C\sqrt{R_*}$. Por independencia, para $b\ge\alpha^2$ resulta el producto acotado por
$$
      C V^C
       \sqrt{\frac b{R_*}}\,
       \frac{\alpha}{\sqrt b}\,
       \frac{\alpha}{\sqrt{R_*}}
           \le C V^C\alpha^2 .
$$
Si $b<\alpha^2$, se acota el tramo central por uno y el exterior izquierdo por $C V^C\alpha/\sqrt{R_*}$, con el mismo resultado. Para el último $J=[z-b_0,z]$ no hay tramo central y las dos cotas exteriores son también $C V^C\alpha/\sqrt{R_*}$. Las restricciones interiores a $I,J$ sólo podrían disminuir la probabilidad.

Integrando (Separar), usando (Tres) y sumando en $J$, se obtiene para la segunda rama
$$
  C V^C \alpha^2\delta^{1.49}+e_V
             =C V^C q^{1.5611}+e_V .
 \tag{Tres con contacto}
$$
Se absorbió el factor logarítmico en una potencia de $V$. Con (Coincidencia) y el fallo de (Orden) resulta (Celda-Airy). El argumento no requiere que el salto desde la segunda línea de Airy sea el único salto en una ventana de tamaño prescrito.

## 6. Intercambio desde espigas deterministas

### 6.1. Parámetros y uso de la transición

Se elige un exponente fijo $B$ suficientemente grande y se pone
$$
 \begin{gathered}
 l=\lceil v^B\rceil,\quad d=1/l,\quad \ell=d^{2/3},\quad
 \gamma=d\lceil l v^{-200}\rceil,\quad
 L=v^{600},\qquad V=v^{610},\\
 q=\ell^{0.99},\qquad \alpha=q^{0.49}=\ell^{0.4851}.
 \end{gathered}
$$
Así $v^{-200}\le\gamma\le2v^{-200}$, y se cumplen los requisitos de §2 para $v$ grande y $B$ grande. Los exponentes en $C v^C$ que deben ser dominados por la elección de $B$ se toman independientes de $B$. Las constantes pueden depender de él. La notación $\mathfrak e$ denota un error menor que cualquier potencia inversa de $v$, en el sentido de que para cada $m$ fijado basta $T\ge\exp(v^{a_m})$ y $v\ge v_m$ con exponentes y constantes fijos. Se usa en un número finito de lugares y siempre basta fijar de antemano una precisión polinómica. Tras fijar $B$ se pueden sumar en $\mathfrak e$ cantidades polinómicas en $l$, $q^{-1}$ y $v$.

Por [N318, §4](../alternativas/finito_perfil.md), para una sola entrada de posiciones y niveles acotados por una potencia fija de $v$, y en una ventana de salida de ese mismo tipo, se pueden comparar medias de tests de la salida acotados Lipschitz, incluso con cotas y constantes Lipschitz polinómicas, a costo $\mathfrak e$. Se aplica en los intervalos de duración macroscópica entre $d$ y uno, después del cambio de escala y fase allí especificado. Aquí y en los recortes posteriores se pueden usar datos exteriores independientes de la losa que se compara. Las entradas son continuas en intervalos compactos y se desactivan fuera. Los tests admiten máximos con costos y conjuntos fijados por el exterior. Se usan las celdas semiabiertas efectivas de OSBD, conservando los extremos de los intervalos cerrados de las consultas. Las faltas de acceso en todas las cajas polinómicas consideradas cuestan $\mathfrak e$ por el cono interior y la unión sobre las filas físicas, como en [N317, líneas 103–110](intercambio_cuantitativo.md). Se rellenan con cualquier convención real al evaluar un test si fuese necesario. En la composición previa siempre se usa el núcleo crudo.

Hacemos independientes $R,A$. Para $0<s<1$ consideramos las leyes de
$$
              Y_i^s=\sup_x\big\{R_{0,s}(x_i;x)+A_{s,1}(x;y_i)\big\},
$$
y en los extremos las respectivas evaluaciones de $A$ y $R$. En el paso $s\to t=s+d$ con $\gamma\le s<t\le1-\gamma$ usamos
$$
 \begin{aligned}
 H_i(x)&=R_{0,s}(x_i;x),\qquad G_i(z)=A_{t,1}(z;y_i),\\
 V_i(P)&=\sup_{x,z}\{H_i(x)+P(x;z)+G_i(z)\}
                       \qquad(P=A_{s,t}, R_{s,t}).
 \end{aligned}
$$
Por composición, los dos vectores tienen las leyes de $Y^s,Y^t$. La fase común en los cortes de $A$ identifica exactamente las filas al variar la coordenada real, sin ninguna corrección a la altura. El exterior del paso es el par formado por el campo pasado $R_{0,s}$ y la losa futura $A_{t,1}$.

### 6.2. Controles de las ventanas

Recogemos las verificaciones geométricas para las nuevas entradas. Como en [N317, líneas 103–110](intercambio_cuantitativo.md), en una losa de duración macroscópica $w\in[d,1]$, al reescalar a uno, para todos los orígenes y los destinos en un intervalo unitario fijo se tiene un techo $Z-32|x'-z'|$, donde $Z$ tiene normas de todos los órdenes uniformes en la posición del intervalo. El piso en todas las parejas diagonales allí se obtiene del mismo modo salvo fallo de acceso exponencial en $wT$. Los insumos son (Tramo), (Puente-E) y los controles de la referencia allí citados. Primas denotan unidades de la losa.

En particular, si una de las coordenadas es fija, se puede exigir para la otra en toda la recta
$$
          P_w(x;z)\le C v^2 w^{1/3}
                              -8w^{-1/3}|x-z|
 \tag{Un extremo}
$$
salvo error $\mathfrak e$ para cualquiera de los dos núcleos. Si se fija el origen, se cubre el eje final por ventanas unitarias en las coordenadas de la losa, con índice $n$ relativo a la posición del origen, y se toma $Z\le v(1+|n|)^{1/4}$ en cada una. La suma de los fallos por momentos de orden arbitrario da $\mathfrak e$, y se absorbe el crecimiento sublineal en parte del descuento. Para un destino fijo basta una ventana. Si además se necesitan todas las parejas de las dos coordenadas en la losa central, se usa el índice $n$ relativo a cero para las ventanas finales. Se obtiene
$$
 \begin{aligned}
 P(x;z)&\le C v(1+|z|)^{1/4}-8|x-z|,\\
 P(x;z)&\le C v\sqrt\ell-8|x-z|/\sqrt\ell
                      &&(|z|\le L),\\
 P(z;z)&\ge-C v\sqrt\ell &&(|z|\le L).
 \end{aligned}
 \tag{Centro}
$$
En la primera línea basta $\sqrt\ell(1+|z|/\ell)^{1/4}\le C(1+|z|)^{1/4}$. En las dos últimas se exige directamente $Z\le C v$ por unión sobre $O(1+L/\ell)$ ventanas, con las análogas cotas inferiores. El orden de momentos se escoge después de $B$.

El competidor $x=z=y_i$ da un piso $-C v^{300}$ para $V_i(P)$ y para el supremo de $H_i+G_i$. Para $H_i(y_i)$ basta [N314, (Ventana)](../alternativas/semilla_tasa.md), a duración $s$ reescalada, con parámetro de dicha nota $u=v^{300}$, pues $|x_i|/s^{2/3},|y_i|/s^{2/3}\le v^{135}$. La diagonal de $G_i$ y la central tienen los controles anteriores. Por (Un extremo) para $H_i$ y $G_i$, y (Centro), en ambos supremos se excluyen $|x|$ o $|z|$ mayores que $L/2$ con margen, ya que se descuentan al menos $8|x-x_i|$ y $8|z-y_i|$ frente a términos constantes $O(v^2)$ y sublineales $C v(1+|z|)^{1/4}$. Para el supremo de $H_i+G_i$ se pone $x=z$.

En las ventanas de radio $4L$ las alturas $\lvert H_i\rvert,\lvert G_i\rvert$ son a lo sumo $C v^C$ salvo error $\mathfrak e$ por (Ventana) en sus propias unidades, aumentando la potencia de $v$ en $u$ según $L$ y $\gamma^{-1}$ y eligiendo el exponente de tiempo físico luego. En las celdas de longitud $q$ que tocan $[-2L,2L]$ la oscilación de $H_i$ es $\le C v^C\sqrt q$ salvo error $\mathfrak e$ por §2. En estos factores polinómicos no interviene $B$, porque las duraciones $s,1-t$ están separadas de cero por $v^{-200}$ y se usa $\log(1/q)\le V$. La unión sobre todas las celdas se hace después de fijar $B$.

Sea $D$ la unión cerrada de esas celdas de la partición $q\mathbb Z$. Como en N317 admitimos entradas $f$ continuas en $D$, ancladas a la izquierda, que en cada celda copian incrementos de un $H_i$ o son constantes. También se admiten $H_i|_D$ sin anclar. Se desactivan fuera. Sus alturas tienen cota polinómica para $B$ fijo por la suma de las oscilaciones. Para $z\in[-L,L]$, $x\in D$, se tiene
$$
       |f(x)-f(z)|\le C v^C\sqrt q\,(2+|x-z|/q).
$$
El coeficiente lineal $C v^C/\sqrt q$ es menor que $1/\sqrt\ell$ y los términos $C v^C\sqrt q+C v\sqrt\ell$ son $o(\alpha)$ para $B$ suficientemente grande. Además $q/\sqrt\ell$ domina esos dos términos. Por (Centro) se excluye $|x-z|\ge q$ frente al competidor diagonal. En el caso de $H_i$ sin restricción, fuera de $D$ se usa el techo (Un extremo), el piso polinómico de $H_i(z)$ y el descuento de al menos $8L/\sqrt\ell$ de (Centro), aumentando $B$ si es necesario. Resulta para todas esas entradas, incluidas las completas,
$$
      |(P f)(z)-f(z)|<\alpha/3,\qquad
      (P f)(z)=\sup_{|x-z|<q}\{f(x)+P(x;z)\}.
 \tag{Localizar}
$$
El fallo cuesta $\mathfrak e$. No se ha hecho ninguna unión en la clase de entradas, ya que la estimación es determinista en los sucesos de control.

### 6.3. Incompatibilidad antes de pasar al límite

Seguimos [N317, §§4 y 5.1](intercambio_cuantitativo.md). A exterior fijado definimos
$$
               m_i=\sup_{[-L,L]}(H_i+G_i).
$$
Sea $D_i$ la unión de las intersecciones no vacías de $[-L,L]$ con las celdas cerradas de paso $q$ donde el supremo de la suma en esa intersección llega a $m_i-\alpha$. En una celda $I=[z,z+q]$ de $D$ se activa $i$ si $\operatorname{dist}(I,D_i)\le q$. Un exterior es incompatible si en alguna de sus celdas hay dos índices activos $i<j$ con $\Delta_I(H_j-H_i)>0$. En caso de falta de acceso sobre la caja se puede adoptar cualquier convención medible, pues ya se paga en $\mathfrak e$. En (Localizar) y los controles previos, para ambas losas,
$$
 |V_i(P)-m_i|\le\alpha,\qquad
 V_i(P)=\sup_{z'\in D_i}\{(P H_i)(z')+G_i(z')\}.
 \tag{Activos}
$$
En efecto fuera de $D_i$ en la ventana se pierde al menos $\alpha$ antes de maximizar en la losa central y ésta altera los niveles en menos de $\alpha/3$. Las otras posiciones ya se excluyeron.

Para acotar la incompatibilidad en $I$, basta $E_+$ y la actividad de $i$, luego $|z|\le L+3q$. En $J_0=[-2L,2L]$ usamos $f=H_i|_{J_0}$ y $f+\psi$, con $\psi$ igual a $2\alpha$ en $I+[-2q,2q]$, cero fuera de $I+[-3q,3q]$ y lineal en los dos conectores. Las entradas se desactivan fuera de $J_0$. Sea $\Delta(P')$ la salida recortada de $f+\psi$ en $y_i$ menos la de $f$ en ese mismo punto para $P'=A_{t,1},R_{t,1}$. En ambos términos se recorta al mismo intervalo $[-K,K]$, donde $K$ es una potencia fija de $v$ tan grande que en los controles anteriores el recorte en OSBD no actúa. Por (Un extremo) y el competidor en $y_i$, basta por ejemplo $K=v^{400}$. Se envía $-\infty$ a $-K$. Así $0\le\Delta(P')\le2\alpha$.

Si $i$ está activo, se tiene $\Delta(A_{t,1})\ge\alpha$ salvo error $\mathfrak e$. En efecto $m_i$ coincide con el supremo en $J_0$ por el recorte geométrico global y algún intervalo de $D_i$ está contenido en $I+[-2q,2q]$. El argumento admite supremos no alcanzados. Por §6.1 se pueden comparar por separado las medias de las dos salidas recortadas, a pasado fijado y manteniendo el peso $\mathbf1_{E_+}$. Es crucial que $E_+$ sólo depende del pasado. Se obtiene
$$
 \begin{aligned}
 \mathbb P\{i\text{ activo en }I,E_+\}
   &\le\alpha^{-1}\mathbb E[\mathbf1_{E_+}\Delta(A_{t,1})]+\mathfrak e\\
   &\le\alpha^{-1}\mathbb E[\mathbf1_{E_+}\Delta(R_{t,1})]+\mathfrak e\\
   &\le 2\mathbb P\{E_+,\ \Delta(R_{t,1})>0\}+\mathfrak e .
 \end{aligned}
$$
En la última línea el incremento positivo obliga a encontrar en $I+[-3q,3q]$ un valor de $H_i+G$ a distancia a lo sumo $2\alpha$ del supremo en $J_0$, donde $G$ es la columna independiente de referencia de §2. Por las oscilaciones de §2, salvo $\mathfrak e$, se obtiene $C_z$ con $c_0=4$, pues la ventana de radio $R_*$ está en $J_0$. Aplicamos (Celda-Airy). Al sumar en $O(L/q)$ celdas y a lo sumo $v^2$ pares,
$$
          \mathbb P\{\text{exterior incompatible}\}
                     \le C v^C q^{0.55}+\mathfrak e
                     = C v^C\ell^{0.5445}+\mathfrak e .
 \tag{Separación directa}
$$
Los fallos de §2 se suman porque $B$ es fijo al hacer estas uniones. Los exponentes polinómicos del término principal siguen siendo independientes de $B$.

### 6.4. Comparación y suma en el interior

Suavizamos un test acotado Lipschitz de §1 por convolución con el producto de $k$ densidades lisas de soporte $[-1/v,1/v]$, como en N317, líneas 278–286. El test resultante $\varphi$ difiere del anterior a lo sumo en $1/v$, conserva las dos cotas y tiene las segundas derivadas de módulo $\le C v^2$ por las normas integrales de las derivadas de las densidades. El costo del suavizado se paga sólo en los dos extremos.

En compatibilidad copiamos en cada celda de $D$ los incrementos del $H_i$ de menor índice activo, o incrementos cero sin activos, produciendo $F$ continuo anclado a la izquierda. Para $z'\in D_i$, $F$ tiene los mismos incrementos que $H_i$ en $[z'-q,z'+q]$, por la actividad en todas las celdas involucradas y la igualdad de incrementos de cualesquiera dos activos. Por (Activos) y (Localizar),
$$
              V_i(P)=\sup_{z'\in D_i}
       \{(P F)(z')-F(z')+H_i(z')+G_i(z')\}.
$$
Así en los dos experimentos basta la salida desde una sola entrada, con un test Lipschitz de constante uno, comparada por §6.1.

En incompatibilidad aproximamos el test mediante
$$
  \varphi(m)+\sum_{i\le k}\partial_i\varphi(m)\,
  \operatorname{clip}_{[-1,1]}\left(
      \sup_{z'\in[-L,L]}\{(P(H_i|_D))(z')+G_i(z')\}-m_i\right).
$$
Cada término tiene comparación individual por §6.1. Los términos truncados coinciden con $V_i(P)-m_i$ en los controles, por las localizaciones. Todos los pesos y la decisión de compatibilidad son exteriores. Por tanto los fallos se pagan una vez con las cotas marginales de los tests, a lo sumo $2+k$ en cada error de aproximación. No se condiciona ninguna ley de la losa central en su buen comportamiento. En los controles, el resto de Taylor en esta rama cuesta a lo sumo $C v^2 k^2\alpha^2$. Por (Separación directa), al sumar sobre a lo sumo $l$ pasos el error de la comparación es a lo sumo
$$
 C v^C \ell^{-3/2}\ell^{0.5445}\ell^{0.9702}+\mathfrak e
           =C v^C\ell^{0.0147}+\mathfrak e .
$$
Ya se puede fijar $B$ para que se cumplan las exigencias anteriores y esta potencia sea $O(v^{-1})$. Luego se fija un único exponente de tiempo $a$ suficiente para las precisiones de todas las aplicaciones de §6.1 y para los controles geométricos.

## 7. Extremos y aplicación al campo

Para comparar $Y^0$ con $Y^\gamma$ se deja común la losa larga $A_{\gamma,1}$. La corta desde $x_i$ es $A_{0,\gamma}$ o $R_{0,\gamma}$. Para comparar $Y^{1-\gamma}$ con $Y^1$ se deja común $R_{0,1-\gamma}$ y la corta hacia $y_i$ es de OSBD o de referencia. Damos una sola cuenta, con $a_i=x_i$ en el primer caso y $a_i=y_i$ en el segundo.

En la composición cruda, el núcleo corto en la posición intermedia $z$ está acotado por
$$
             C v^2\gamma^{1/3}-8\gamma^{-1/3}|z-a_i|,
$$
y en $z=a_i$ vale al menos $-C v^2\gamma^{1/3}$, por (Un extremo) y el piso diagonal. El largo es $\le C v^2$ en todos los puntos por (Un extremo), y en $z=a_i$ tiene piso $-C v^4$ por (Ventana) de N314 con $u=v^4$, ya que su duración supera $1/2$. Todas las excepciones son $\mathfrak e$. Se excluye $|z-a_i|\ge v^{-40}$ porque $\gamma^{-1/3}v^{-40}\gg v^4$. En la ventana restante el largo cambia respecto de su valor en $a_i$ a lo sumo en $C v^2 v^{-20}$ por el módulo de (Ventana), en ambas orientaciones. La malla inferior de dicho módulo es exponencialmente menor que $v^{-40}$. Por tanto cada vector está a distancia a lo sumo $C(v^{-18}+v^2\gamma^{1/3})$ en norma máxima del vector largo común en el acoplamiento correspondiente, salvo $\mathfrak e$. Esto cubre los extremos que no se incluyeron en la comparación interior. Las listas de acceso de las evaluaciones directas fallan a costo exponencial en $T$ por el cono interior. Se puede pasar al piso o condicionar al acceso pagando esa excepción con la cota de los tests. Queda probada (Hoja-log).

Finalmente se siguen §§2–5 de N319 en un compacto interior $\mathcal K$ y a orden de Wasserstein $1\le p<\infty$. En su notación se eligen $\delta'>0$ pequeña, $\beta>\max(16/3+2\delta',1+p/3)$, $v=n^\beta$, y ahora
$$
               n=\left\lfloor
                (\tfrac12\log T)^{1/(a\beta)}
                    \right\rfloor .
$$
En cada losa de longitud física $T/n\ge\exp(v^a)$ el requisito (Matriz) de esa prueba se sustituye por (Hoja-log). Los redondeos, localizaciones, acoplamientos de las matrices y paso a la interpolación usan sólo el error $C/v$ una vez cumplida la condición temporal. Por tanto el costo en norma $p$ del supremo de la diferencia sobre $\mathcal K$ es $O(n^{-1/3+\delta'})$. En particular para
$$
                  0<\theta<\frac{1}{a\max(16,3+p)}
$$
se obtiene
$$
 W_p\left(\operatorname{Ley}(\widetilde A|_{\mathcal K}),
           \operatorname{Ley}(R|_{\mathcal K})\right)
        \le C_{p,\mathcal K,\theta}(\log T)^{-\theta}.
 \tag{Campo-log}
$$
El exponente $a$ es de existencia. No se afirma una tasa de potencia en $T$ para el campo. El alcance incluye el mismo control en el acoplamiento para el campo con piso, y el uso del crudo con acceso simultáneo salvo costo exponencial en $T$, en las condiciones de N319.

### Dependencias externas

Se usaron como teoremas publicados o en prepublicación los enunciados indicados de DV v4, ASV v1, DOV v7 y BSS v8. La representación bilateral de DV se utiliza con los dos signos en **una misma** realización. ASV sólo entra en (Tres). La asociación de §5 se deduce de la desigualdad finita de Fortuin, Kasteleyn y Ginibre y del remuestreo de Gibbs, según se prueba allí. En §3.2 también se hizo el remuestreo de Gibbs, prescindiendo de una cota general de la densidad de la curva de Airy respecto del browniano. El argumento no considera reauditorías de las demostraciones internas completas de esos trabajos ni de (Una).


## Fuentes locales y control de versiones

Fechas de modificación de Chile según VERSIONES.tsv. Se recalculó cada SHA-256 sobre los archivos leídos. N320 es la lectura adversarial previa de las partes de N317 reutilizadas. La separación nueva en §§2–5 requiere revisión independiente.

| Fuente | Líneas | Fecha | SHA-256 |
|---|---|---|---|
| [N293 · alternativas/finito_barreras.md](../alternativas/finito_barreras.md) | 5–34 | 2026-12-15T03:33:52-03:00 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| [N297 · prueba/72_unicidad.md](../prueba/72_unicidad.md) | 44–71, 184–197 | 2026-12-15T03:47:20-03:00 | `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0` |
| [N310 · lecturas/horizonte.md](../lecturas/horizonte.md) | 304–347 | 2026-12-15T03:54:10-03:00 | `a19bd033d8727e0191f594f6360c95862afd25157eb0197e9eebf08cdaec640f` |
| [N314 · alternativas/semilla_tasa.md](../alternativas/semilla_tasa.md) | 5–58 | 2026-12-15T04:03:04-03:00 | `f20b88b06ecd75ab5865be632fa0debaab81a88c14c33aff1f0f7e29cafe54fe` |
| [N317 · lecturas/intercambio_cuantitativo.md](../lecturas/intercambio_cuantitativo.md) | 5–19, 41–175, 193–215, 247–286 | 2026-12-15T04:00:32-03:00 | `b7e92149360b63762d53a124d1919577bcb8c2782954a8a70a7cc0e1217e8ce2` |
| [N318 · alternativas/finito_perfil.md](../alternativas/finito_perfil.md) | 5–29, 78–87 | 2026-12-15T04:07:37-03:00 | `886cded1f8c94c9ba653e1d510b6cd571dc254060ce080214f217092ace7bc51` |
| [N319 · alternativas/finito_campo.md](../alternativas/finito_campo.md) | 5–143 | 2026-12-15T04:12:29-03:00 | `05e64be471630296cb699c293afe782a15a88aa1746cb46c86eebbb2f14d9108` |
| [N320 · lecturas/revisar_intercambio.md](../lecturas/revisar_intercambio.md) | 128–228 | 2026-12-15T04:13:25-03:00 | `88a2c3afb283ae24d19b9dbb451e02b7a8393af5fe9be9f699bb6c3a05215aa2` |
