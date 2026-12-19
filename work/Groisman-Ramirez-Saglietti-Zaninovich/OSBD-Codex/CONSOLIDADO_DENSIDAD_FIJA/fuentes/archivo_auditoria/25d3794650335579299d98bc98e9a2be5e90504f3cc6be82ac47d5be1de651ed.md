# Segunda lectura adversarial de N297 · Unicidad del campo

**Dictamen del 15 de diciembre de 2026.** Encuentro demostrada la implicación de (Transición) a (Unicidad-campo) en [72_unicidad.md](../prueba/72_unicidad.md), líneas 1–250, SHA-256 `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0`. El tramo reemplaza las líneas 88–97 del [corte anterior de 72_transicion](../revisadas/72_transicion_v2.md) y enlaza con la [versión actual](../prueba/72_transicion.md). La vía de N297 permite cerrar O91 para estos campos aun dejando en suspenso la caracterización de operadores de DZ. No encontré una estimación falsa en N297 ni una hipótesis adicional pendiente para su aplicación.

El mecanismo decisivo es la cancelación contra un test con dos derivadas **después de condicionar sólo en el exterior**. Basta una incompatibilidad de probabilidad $O_\gamma(\ell^{0.9})$. La cuenta da $O_\gamma(\ell^{0.921})$. El resto de Taylor cuesta $\ell^{0.992}$ en el evento bueno. El costo por paso es sumable entre $O(\ell^{-3/2})$ pasos. El segundo punto decisivo es que la penalización de (Rampas) alcanza a la lista entera de tiempos de paso. Comprobé en particular el caso de abscisas repetidas.

Esta es una revisión interna de una implicación matemática. Tomo como resultados externos explícitos la existencia y las propiedades indicadas del paisaje de DOV, la proyección e invariancia del horizonte de BSS y la comparación de densidades de Dauvergne. Verifiqué en las fuentes los enunciados y su aplicación. No hice una auditoría integral de las pruebas internas de esos tres trabajos. El inventario al final fija el alcance de la lectura de OSBD.

## 1. Entrada lógica y salida exacta

Uso de [70_interfaces.md](../prueba/70_interfaces.md) las líneas 5–20 y 42–53. Los campos continuos tienen composición simultánea, estacionariedad temporal y espacial e independencia **conjunta** en intervalos con interiores disjuntos. También está disponible (Par) en las unidades de cada duración. La conclusión disponible en 72_transicion, líneas 68–86, identifica para cada tiempo positivo y cada entrada determinista finita la **ley del perfil de salida completo** en $C_{\rm loc}$. No se da por conocida la ley de las salidas acopladas de dos entradas distintas. Una vez provista esa transición individual, N297 no necesita volver a usar (Tubos), (Adj), ni la respuesta media de (Est).

Para una hoja de duración $T$ que empieza en $s_0$, el campo en unidades nuevas es

$$
 \bar A(x,s;y,t)=T^{-1/3} A(T^{2/3}x,s_0+Ts;T^{2/3}y,s_0+Tt).
$$

Una entrada de alturas $f_i$ en $x_i$ se traduce a alturas $T^{1/3}f_i$ en $T^{2/3}x_i$. En una losa de duración $d$ las unidades naturales son las de $Td$. Por ello (Par) y (Transición) son válidas en las nuevas coordenadas. Sólo se usa la autosimilitud de la referencia. Basta resolver el caso de duración uno.

Una vez identificada la ley de cada hoja, una consulta a tiempos superpuestos se descompone usando **todos** los tiempos distintos de la lista. Por independencia, las hojas de intervalos consecutivos tienen la ley producto correcta. Para cada consulta la composición finita es un supremo numerable de sumas sobre coordenadas intermedias racionales, por continuidad. Esto da medibilidad y recupera simultáneamente cuantas consultas se deseen. Sobre el abierto $s<t$ las evaluaciones en una red densa numerable generan los borelianos de la topología local uniforme. Se verifica así la reducción de la línea 12, incluidos los extremos temporales compartidos.

### Extensión de datos y recuperación de una columna

En las líneas 17–27, para un dato continuo de crecimiento a lo sumo lineal se toman listas crecientes de puntos que agotan una red densa. En el caso de un intervalo activo compacto se incorporan los extremos, aun si coincide uno con el otro. La continuidad espacial asegura la convergencia creciente de cada máximo de salida. En el primer caso (Global) y un competidor fijo dan un compacto de orígenes común para todo compacto de destinos. La salida es continua en ambos casos. Esto prueba la igualdad en ley de las salidas para cada dato, sin elegir un conjunto de probabilidad uno común a todas las entradas aleatorias. La evaluación de la acción es boreliana por los mismos supremos numerables. Al fijar un exterior independiente, se aplica la igualdad punto por punto al dato que ese exterior determina.

En sentido inverso, para $G(x)=A(x,1-w;y,1)$, $w>0$, se tiene

$$
 \{\forall j,\ G(x_j)\le b_j\}=\{\max_j\{G(x_j)-b_j\}\le0\}.
$$

El segundo miembro sólo pide una transición de espigas. Si una posición se repite, se conserva el menor umbral. La igualdad de todas estas probabilidades, seguida de continuidad, da la ley de la columna entera. No da la ley conjunta de columnas en distintos $y$. N297 sólo compara una columna en cada mayoración por par.

## 2. Comprobaciones externas de normalización

### DOV y la densidad de Dauvergne

En [DOV v7, teorema 2.1, p. 15](https://arxiv.org/pdf/1812.00309v7#page=15), la primera curva $\mathfrak A$ es parabólica y $\mathfrak A(t)+t^2$ es estacionaria. [La definición 8.1, p. 40](https://arxiv.org/pdf/1812.00309v7#page=40) fija la sección de origen cero. [Las definiciones y simetrías de §10, pp. 53–55](https://arxiv.org/pdf/1812.00309v7#page=53) dan, como procesos de $x$,

$$
 \mathcal L(x,1-w;y,1)
 \ \stackrel d=\ \mathcal L(-y,-1;-x,w-1)
 \ \stackrel d=\ w^{1/3}\mathfrak A((y-x)/w^{2/3}).
$$

Es importante el signo $y-x$ al invertir los dos tiempos. En [DOV, lema 10.8 y teorema 10.9, p. 60](https://arxiv.org/pdf/1812.00309v7#page=60) se dan composición simultánea y existencia con unicidad. La independencia de restricciones completas del campo se recupera subdividiendo como en la sección 1 de esta lectura. Por la cizalla del lema 10.2, el residuo parabólico de la hoja unidad es estacionario por separado en cada coordenada. La [proposición 10.6, p. 58](https://arxiv.org/pdf/1812.00309v7#page=58) en una caja fija con duración uno da momentos de todos los órdenes. Esto basta para (Par) de la referencia.

En [Dauvergne v4, (1) y corolario 1.3, pp. 3–4](https://arxiv.org/pdf/2302.00097v4#page=3), al tomar $k=1$ y longitud $2$, la ley de $\mathfrak A(r)-\mathfrak A(0)$ en $0\le r\le2$ está mayorada por $C$ veces Wiener de varianza dos. La [observación 1.5, p. 5](https://arxiv.org/pdf/2302.00097v4#page=5) advierte del fallo para el proceso estacionario. La [prueba del corolario, p. 47](https://arxiv.org/pdf/2302.00097v4#page=47) obtiene una cota uniforme al absorber la potencia $5/4$ en la de orden $3/2$ para longitud fija.

Poniendo $b=(y-z)/w^{2/3}$, la estacionariedad de $\mathfrak A(v)+v^2$ da

$$
 \mathfrak A(b-t)-\mathfrak A(b)
 \ \stackrel d=\ \mathfrak A(1-t)-\mathfrak A(1)+2(b-1)t
 \qquad(-1\le t\le1).
$$

Aplico la mayoración anterior y luego el mapa $f\mapsto f(1-t)-f(1)+2(b-1)t$. Bajo Wiener, las dos ramas usan incrementos de interiores disjuntos y son independientes. El signo de la inversión en la rama positiva deja intacta la varianza. En las coordenadas físicas el coeficiente de deriva es $2(b-1)w^{-1/3}$. Para $w\ge\gamma$ y $|z|\le 2L+q$ su módulo es $\le C_{\gamma,y}(1+L)$. El factor de dominación sigue siendo absoluto. Esto prueba (Columna), líneas 30–39, en la forma empleada en las líneas 169 y 184. Sería inválido pasar esta cota a una ley condicionada por la altura $G(z)$ o por el evento de ser casi máximo. Ninguno de esos condicionamientos aparece.

**Control redundante de (Par).** Incluso si se interpretara «hipótesis geométricas» en la línea 5 excluyendo (Par), ésta se deduce aquí de (Transición). En la hoja normalizada, cada fila proviene de una espiga y cada columna del test de umbrales anterior. Para el residuo corregido $B(x;y)+(x-y)^2$, en cada dirección por separado se tiene la ley de Airy estacionaria, eventualmente invertida y trasladada. Para un incremento de longitud $\delta\le1$ se usa estacionariedad para llevar sus extremos a $0,\delta$, invirtiendo el signo del incremento si hace falta. La cota de Wiener sobre la curva parabólica y la corrección $\delta^2$ dan norma $p$ a lo sumo $C_p\sqrt\delta$. En un cuadrado unidad la red diádica de nivel $n$ tiene $O(4^n)$ vértices, y cada enlace a su padre usa dos incrementos coordenados de longitud $\le 2^{-n}$. Su máximo tiene norma $p$ a lo sumo $C_p 2^{2n/p-n/2}$. La suma converge para $p>4$ y la continuidad completa la cota. Los valores en los vértices de nivel cero tienen todos los momentos por DOV, teorema 2.3. No se necesitó independencia espacial.

### BSS y la proyección correcta

En [BSS v8, §2.1 (viii)–(ix), p. 5 y §§2.3–2.4, p. 6](https://arxiv.org/pdf/2203.13242v8#page=5), el coeficiente $\sqrt2$ corresponde a varianza dos por unidad. La deriva de la componente de parámetro $\xi$ es $2\xi$. La acción de (2.3) usa el mismo orden de los extremos que 70. En [el apéndice D, (D.1) y definición D.1, p. 63](https://arxiv.org/pdf/2203.13242v8#page=63), para entradas ancladas la operación toma los incrementos desde cero de $f(x)+\sup_{z\le x}(g(z)-f(z))$. Para una lista de parámetros crecientes da la ley conjunta aplicando recursivamente la operación a la primera fila y al resultado de las siguientes.

En las líneas 44–66 de N297, el valor sin anclar es

$$
 B_1(x)+\sup_{p_i\le\cdots\le p_2\le x}
                 \sum_{j=2}^i(B_j-B_{j-1})(p_j).
$$

Se obtiene por inducción eligiendo en la primera operación $p_2$ y luego en la siguiente $p_3\le p_2$. Restar una constante intermedia no cambia el resultado anclado. Cada diferencia tiene deriva estrictamente positiva y por tanto tiende a $-\infty$ a la izquierda. Para $x$ en un compacto, las otras diferencias están acotadas superiormente en el semieje permitido y la lista constante da un competidor acotado inferiormente. Así se puede cortar conjuntamente a la izquierda. La continuidad se ve también tomando máximos corridos sucesivos sobre intervalos compactos. Los supremos se miden por listas densas y continuidad, admitiendo empates.

Con $\xi_i=a_i/2$, [BSS, teorema 2.1, p. 7](https://arxiv.org/pdf/2203.13242v8#page=7) da la invariancia conjunta al aplicar un mismo paisaje independiente y reanclar cada salida. [La prueba, (3.2)–(3.3), p. 11](https://arxiv.org/pdf/2203.13242v8#page=11) formula precisamente la versión finita. Para un par $i<j$ se proyecta la ley del horizonte a $\xi_i,\xi_j$ y se usa la definición con dos filas. Puede usarse una nueva pareja independiente $C_1\sim B_i$, $C_2\sim B_j$ incluso si $j>i+1$. Sería incorrecto borrar las otras filas de la realización original manteniendo la misma pareja de trayectorias. La igualdad necesaria es marginal, para cada par. Tampoco se requiere independencia entre las alturas sustraídas y los procesos anclados. La columna de $A$ es independiente de la pareja por la elección de $B,R,A$. La actividad y el cambio de la diferencia son insensibles a las constantes de cada perfil. Esto justifica las líneas 66–71 y 166.

## 3. Una losa de N297, líneas 73–156

Trabajo con $B,R,A$ mutuamente independientes. Mantengo $k$ y las listas fijas, y $0<\gamma<1/2$ fijo durante el refinamiento. El exterior en un paso $s<t=s+d\le 1-\gamma$ es

$$
 \mathcal E=\sigma(B,R_{0,s},A_{t,1}),
$$

omitiendo la primera hoja si $s=0$. Las dos losas $A_{s,t}$ y $R_{s,t}$ son independientes de $\mathcal E$, también en los extremos compartidos. Por composición, cambiar la losa interpola exactamente los dos valores consecutivos del vector. Con $H_i=R_{0,s}U_i$, $G_i=A(\cdot,t;y_i,1)$, tanto $m_i=\sup(H_i+G_i)$ como los conjuntos $E_i$ se determinan en $\mathcal E$. Dado $\mathcal E$, cada escalar $V_i(P)$ tiene la misma ley para ambas elecciones de $P$, pues es una función del perfil completo $P H_i$. La igualdad de los vectores aún está por demostrar.

### Momentos y recorte

La deducción de (Global) de 70 es uniforme por losa, con un supremo espacial. Para $p>8$ la suma de $(1+|j|+|l|)^{-p/4}$ sobre $\mathbb Z^2$ es finita. El paso a coordenadas originales usa $d^{1/3}(1+r/d^{2/3})^{1/4}\le C_T(1+r)^{1/4}$ para $0<d\le T$. Para un browniano de deriva en $[0,1]$, la parte centrada se domina por $Z(1+|x|)^{3/4}$ por reflexión y suma diádica. Se permiten controles $Z$ distintos para las hojas, sin independencia mutua ni supremo temporal.

Para $S=1+|x|+|z|$ se tiene

$$
 (x-z)^2+(z-y_i)^2\ge c S^2-C_{y_i}.
$$

En el problema con dos optimizaciones se domina la suma, tras sustraer $H_i(0)$, por $-c S^2+C_{y_i}+C(S+Z S^{3/4})$. El supremo es $\le C(1+Z^2)$ por absorción. Una cota inferior es el valor en $x=z=0$, $\ge -C_\gamma(1+Z)$. Para $m_i$ basta usar $x=z$. El mismo cálculo aplicado a $R_{0,s}U_i$ en cero da los momentos de $H_i(0)$ incluso al bajar $s$ a cero, con $H_i(0)=0$ si $s=0$. Esto controla en particular los cuartos momentos posteriores.

Si $Z\le u$ y $S>L=u^{10}$, el término negativo gana por un factor creciente. Quedan fuera del cálculo de $V_i,m_i,E_i$ los puntos indicados en 113–117. Para el máximo interno con $|z|\le L$ y $|x|>2L$, se tiene $|x-z|\ge |x|/2$. La pérdida cuadrática supera también el costo de comparar con $x=z$, acotado por $C(1+|x|+u(1+|x|)^{3/4})$. No se está exigiendo esta exclusión para todos los tiempos a la vez.

En la caja $[-3L,3L]^2$, (Par) y la escala de la losa dan para el primer fallo de (Celda-corta) la cota

$$
 C_p(1+L/\ell)^2 u^{-p}.
$$

Para el segundo, intervalos de largo $2\ell$ y paso $\ell$ dan $C_k(1+L/\ell)e^{-c u^2}$ por reflexión, con deriva despreciable. También $\mathbb P(Z>u)\le C_pu^{-p}$. Para cada potencia deseada se elige $p$ suficientemente grande. La lentitud del crecimiento $u=\ell^{-1/1000}$ exige órdenes grandes pero fijos.

En las buenas muestras, $|x-z|=b\ell$ da

$$
 H_i(x)-H_i(z)+P(x;z)\le
 \sqrt\ell\,[(b+2)u-b^2].
$$

El competidor $x=z$ vale al menos $-\sqrt\ell\,u$. Para $b\ge u^3$ la cota superior es estrictamente peor y su supremo en todo $b$ es $\le C\sqrt\ell\,u^2<\alpha/3$. Se sigue que un $z\notin E_i$ dentro de la caja queda por debajo de $m_i-2\alpha/3$ mientras un maximizador de $H_i+G_i$ da al menos $m_i-\alpha/3$. Esto prueba (Recorte-paso), incluidas las dos optimizaciones. Los eventos buenos pueden depender de la losa. Se estima su complemento bajo la ley original.

### Una sola entrada pegada

Para una celda cerrada $I$ de la partición, la actividad de $i$ se mide por $\max_{I+[-q,q]}(H_i+G_i)\ge m_i-\alpha$. La variación de una diferencia se detecta por el máximo menos el mínimo en la celda. La compatibilidad es por ello $\mathcal E$-medible.

Sea $z\in E_i\cap[-L,L]$. Toda celda que toca $[z-q,z+q]$ tiene a $i$ entre los índices activos, aun si el contacto es en un único extremo. En el exterior compatible, el perfil elegido en ella tiene exactamente los incrementos de $H_i$. Las constantes se fijan sumando desde el extremo izquierdo de la partición. Así $F-H_i$ es constante en **todo** $[z-q,z+q]$. El perfil $F$ está definido y es continuo en un único intervalo cerrado que contiene todas esas ventanas. Los saltos del dato a $-\infty$ fuera de los extremos no importan.

Como $\ell<q$, en un tramo del soporte de longitud $\ell$ intervienen a lo sumo dos piezas de longitud positiva. A distancia $b\ell$ el incremento de $F$ se acota por $2(b+1)\sqrt\ell\,u$. La cuenta anterior con $[(2b+3)u-b^2]$ vuelve a excluir $b\ge u^3$. El soporte completo está dentro de $[-3L,3L]$. Los dos máximos internos para $F$ y $H_i$ se restringen entonces a la misma ventana y difieren exactamente en $F(z)-H_i(z)$. El máximo externo da (Dato-pegado).

La fórmula derecha puede definirse en **todos** los exteriores. En el compacto se aproxima la restricción cerrada por $H_i+G_i>m_i-\alpha-1/n$ con una red densa y extremos. Al pasar al límite, la compacidad descarta convergencias a puntos fuera de la restricción. En caso vacío se detecta el vacío para $n$ grande y se usa $m_i$. A exterior fijo, el vector así calculado es función de un único perfil $PF$, con ley común. Al comparar las esperanzas en exteriores compatibles hay dos errores de reemplazo de tests acotados, cada uno a lo sumo dos veces la probabilidad de su excepción rápida. La igualdad en ley se aplica a la fórmula extendida sin condicionar el núcleo por el buen recorte.

## 4. Incompatibilidad, líneas 158–199

Fijo una celda $[z-q,z]$ y un par $i<j$. Quito la actividad de $j$ del evento a mayorar. Por la proyección de BSS, puedo representar los incrementos de $H_i$ con $C_1$ y el cambio de $H_j-H_i$ con el máximo corrido de $D=C_2-C_1$. Sólo queda una columna $G_i$ independiente de $C_1,C_2$. El centro $z$ es determinista. No se selecciona un centro a partir de un máximo aleatorio.

En $[z-2q,z+q]$, la deriva de cualquiera de los tres procesos en la comparación browniana cuesta $O_\gamma(Lq)$. Se cumple

$$
 Lq/\alpha=\sqrt\ell\,u^9\to0,\qquad
 \alpha/\sqrt q=u^{5/2}\to\infty.
$$

La cota de densidad y reflexión dan para la oscilación mayor que $\alpha$ una probabilidad $\le C_\gamma e^{-c u^5}$ por proceso. Con oscilaciones buenas, la actividad de $i$ da $C_1(z)+G_i(z)$ a distancia vertical a lo sumo $3\alpha$ del máximo. Si el máximo corrido varió en $[z-q,z]$, su valor en $z$ se alcanza en esa celda. La desigualdad $D(x)-D(z)\le 2\alpha$ para $x\le z$ es entonces necesaria. Esto prueba las dos condiciones de (Dos-máximos).

Restrinjo ambas a una ventana de radio $r=u^{-28}$, menor que $w^{2/3}$ para $\ell$ suficientemente pequeño a $\gamma$ fijo. Las condiciones ya sólo miran incrementos. Aplico una vez (Columna), con la ley producto de $C_1,C_2$ independientes. Bajo el mayorante browniano las ramas a los lados de $z$ son independientes incluso para $z\ne0$, porque los incrementos orientados usan intervalos de interiores disjuntos. Al reescalar por $r^{-1/2}=u^{14}$, las tres varianzas por unidad son dos y las derivas cuestan a lo sumo $C_\gamma(1+L)u^{-14}$. Hacia la izquierda se invierte el signo de la deriva al recorrer la rama desde $z$.

Con $h=4\alpha u^{14}$, la condición necesaria de la derecha implica $C_1^+<-G_i^++h$ durante una unidad en variables reescaladas. A la izquierda implica

$$
 C_2^--h<C_1^-<-G_i^-+h.
$$

Las desigualdades son estrictas por el margen $4>\max\{3,2\}$. Se debe calcular la preservación del orden de dos y tres brownianos respectivamente. Dentro de la rama izquierda los dos eventos comparten $C_1^-$.

### Verificación de la potencia de no colisión

Para $n=2,3$ traslado el vector inicial a $a_j'=(j-1)h$. Sin deriva, en el sector $b_1<\cdots<b_n$ la suma alternada de densidades libres anula todas las trayectorias que chocan. En el primer choque, intercambiar las continuaciones de las dos etiquetas elegidas conserva la ley y cambia el signo. La elección en caso de empate se conserva bajo la involución porque sólo depende del pasado hasta el primer choque. Sin choque los extremos conservan su orden. Se obtiene la densidad

$$
 (4\pi)^{-n/2}
 e^{-\sum_j((a_j')^2+b_j^2)/4}
 \prod_{i<j}(e^{h b_j/2}-e^{h b_i/2}).
$$

En efecto, tras extraer las gaussianas el determinante restante es de potencias sucesivas de $e^{h b_i/2}$. Para derivas $\mu_j$ se multiplica la densidad ya restringida a no colisión por

$$
 \exp\left\{\sum_j
       \left(\frac{\mu_j(b_j-a_j')}2-\frac{\mu_j^2}{4}\right)\right\},
$$

porque condicionados los extremos se conservan los puentes. Intercambiar directamente trayectorias con derivas diferentes no daría la cancelación. Para $h\le1$ cada diferencia del producto cuesta a lo sumo $C h(1+|b_i|+|b_j|)e^{|b_i|+|b_j|}$. El resto, incluidas las derivas acotadas, es integrable por la gaussiana. La potencia es $h^{n(n-1)/2}$.

Se obtiene $C_\gamma h^4$ al multiplicar las dos ramas **bajo el mayorante**. La cuenta completa es

$$
 h^4=4^4\ell^2 u^{72},\qquad
 \#\{\text{celdas}\}\le C\ell^{-1}u^7,\qquad
 \mathbb P(\text{incompatible})\le C_{\gamma,k,y,a}\ell u^{79}
     = C_{\gamma,k,y,a}\ell^{0.921},
$$

absorbiendo excepciones rápidas. Para $k=1$ el evento es vacío. La cuenta es válida para $y_i=y_j$ y para cualquier orden de los destinos. Se evita por completo una estimación de una segunda columna condicionada por la primera.

## 5. Cancelación y suma, líneas 202–216

Sean $I$ el indicador de incompatibilidad y $\theta(B)$ un test boreliano acotado por uno. Para cada $i$ se tiene exactamente

$$
 \mathbb E\!\left[
 I\theta(B)\partial_i\varphi(m)
 \{V_i(A_{s,t})-V_i(R_{s,t})\}\right]=0.
$$

En efecto, todo el multiplicador es $\mathcal E$-medible y las medias condicionales de cada coordenada son iguales. Sería ilícito incluir además el indicador del buen recorte. En N297 se recorta recién en el resto del desarrollo, cuya cota por la fórmula integral de Taylor es $k^2\|V(P)-m\|_\infty^2/2$. Sus esperanzas multiplicadas por $I$ cuestan a lo sumo

$$
 C_k\alpha^2\mathbb P(I=1)
   + C_k \|\|V(P)-m\|_\infty\|_4^2
            \mathbb P(\text{fallo del recorte})^{1/2}.
$$

Los cuartos momentos están acotados uniformemente a $\gamma$ fijo. Basta pagar una probabilidad $O_\gamma(\ell^4)$ en la segunda parte. Sumando las dos elecciones de losa y el error en exteriores compatibles queda $C_\gamma(\ell^{0.9+0.992}+\ell^2)\le C'_\gamma\ell^{1.89}$. Para $d=(1-\gamma)/n$ son $(1-\gamma)\ell^{-3/2}$ pasos. La suma es $O_\gamma(\ell^{0.39})$.

Para $s=1-\gamma$ la losa restante es independiente del horizonte evolucionado por $R$ hasta $s$. A cada destino $y_i$ la entrada reanclada en ese punto y en las unidades de la losa tiene varianza dos y deriva $a_i\gamma^{1/3}$. La corriente reescalada se acota en $L^1$ por (Global) y reflexión para toda deriva de módulo $\le1$. Por tanto el error absoluto medio al comparar con $H_i(y_i)$ es $O(\gamma^{1/3})$ para cada elección. La cota Lipschitz del test permite sumar las coordenadas aun si las corrientes son dependientes. Primero se hace $n\to\infty$ y luego $\gamma\downarrow0$.

Los tests usados bastan para la ley conjunta con $B$. Se toman indicadores de conjuntos borelianos en los caminos de $B$, y cosenos y senos de cualquier frecuencia en las alturas, divididos por una constante que domina sus derivadas hasta orden dos. La unicidad de las transformadas de Fourier de medidas finitas y luego los rectángulos dan (Acciones). Se conserva el dato completo para los cambios de ley siguientes.

## 6. Deformación y espigas, líneas 219–250

Ordeno la lista por origen $x_i$, con el mismo cambio de índices en los destinos. Puedo fijar, por ejemplo, $a_i=i/(k+1)$ aunque se repita un origen. En la componente $j$ y en un intervalo $[b,c]$ de pendiente $\lambda$ de $\phi_j$, la densidad de los incrementos desplazados respecto de los originales es

$$
 \exp\left\{\frac{\lambda}{2}
   \big(B_j(c)-B_j(b)-a_j(c-b)\big)-\frac{\lambda^2}{4}(c-b)\right\}.
$$

Esto se obtiene por el cociente de densidades normales para incrementos orientados de izquierda a derecha, también a la izquierda de cero. Se incluyen cero y los puntos de quiebre distintos en la partición. Los puentes conservan su ley y también los incrementos de los dos semiejes exteriores. Para cada $W$ finito el producto de las densidades es integrable con masa uno. La ley resultante es la de $B+\phi-\phi(0)$. Se puede ponderar (Acciones) por ese producto mediante truncación. En términos de las variables originales se obtiene igualdad para las salidas desde las entradas transformadas junto con los datos transformados. En particular se pueden restar los valores transformados de cada entrada en $x_i$. No se pide un control uniforme de las densidades al crecer $W$.

En $|p|_b$ una constante añadida a una fila desaparece si la fila tiene índice menor que $i$ y sólo produce una constante si la fila es $i$. Esta última se cancela al reanclar. Es válido, pues, trabajar con $B+\phi$ en todos los supremos.

### Verificación determinista de (Rampas)

Para $p_i\le\cdots\le p_1$ sea $j(t)$ el índice de la fila recorrida a tiempo horizontal $t\le p_1$, empezando en $i$ y bajando en los tiempos $p_i,\ldots,p_2$. Los intervalos de longitud cero son inocuos. El integrando en $|p|_\phi$ es $\phi_{j(t)}'(t)$ casi en todas partes, ya que $\phi_i$ se anula lejos a la izquierda. La función $x_{j(t)}-t$ decrece al menos a velocidad uno, con saltos hacia abajo. Sólo hay contribuciones positivas cuando $0<x_{j(t)}-t<1$. Su tiempo total $l$ es $\le1$, aun con rampas solapadas o picos repetidos.

Escribiendo $l_i$ para la longitud positiva en la fila inicial, se tiene

$$
 \begin{aligned}
 l_i&\le 1-\min\{(x_i-p_i)_+,1\},\\
 |p|_\phi/W
    &\le (i-1)l+l_i-2\min\{(p_1-x_i)_+,1\}\\
    &\le i-\min\{(x_i-p_i)_+,1\}
            -2\min\{(p_1-x_i)_+,1\}.
 \end{aligned}
$$

El término negativo usa que en $[x_i,x_i+1]$ todas las filas permitidas ya pasaron su pico y siguen con pendiente $-2W$ casi en todas partes. Esto implica la cota del manuscrito incluso si el camino empieza a desviarse antes de $x_i$ y termina después. La lista constante en $x_i$ vale exactamente $iW$.

Por (Global) y el crecimiento lineal de $U_i$, los dos supremos originales de las líneas 235–243 son finitos en un mismo evento de probabilidad uno. En cualquiera de ellos, si el supremo original es $M$ y el valor original de la lista constante es $c$, tras sumar $|p|_\phi-iW$ toda lista con $r_p\ge\epsilon$ tiene valor $\le M-W\min\{\epsilon,1\}<c$ para $W$ grande. Para $r_p<\epsilon$ **todos** los $p_j$ están en el intervalo de radio $\epsilon$ alrededor de $x_i$. El valor original difiere de $c$ en a lo sumo la oscilación de $B_i$ más las de las $i-1$ curvas anteriores y, en el primer supremo, la de $P(\cdot;y_i)$ en el mismo intervalo. La penalización es no positiva. Por continuidad, ambos supremos deformados y centrados convergen a sus valores en la lista constante. La diferencia cancela $B_i(x_i)$ y conserva $P(x_i;y_i)$.

Esta convergencia vale camino a camino para una lista fija bajo cada ley original independiente de $B$. Se puede tomar $W$ entero. A cada $W$ se tiene igualdad de leyes de las diferencias por (Acciones) ponderada. Al pasar al límite quedan identificadas las distribuciones conjuntas de todas las consultas espaciales a la hoja. No se intercambia un límite con una familia de densidades de energía divergente.

### Objeción de contraste a la vía anterior

En [DZ v3, §3.4, p. 24](https://arxiv.org/pdf/2412.13032v3#page=24), la desigualdad hacia la derecha usada para justificar (30) falla ya con una fila $f_1(v)=v$, $x_i=0$, $y=1$. El incremento del máximo es $1$ y el supremo de $f_1(z)-f_1(z')$ con $0\le z<z'\le1$ es cero. Además, con dos picos distintos y $\epsilon$ menor que su separación, la primera deformación propuesta allí tiene pendiente **negativa** en el intervalo inmediatamente anterior al segundo pico. Tampoco basta invertir un signo en la cota hacia la derecha manteniendo aquel argumento hacia la izquierda. Esto localiza una falla de la justificación, sin establecer la falsedad del teorema de DZ.

En [§3.3, lema 3.12 y paso a (27), pp. 21–22](https://arxiv.org/pdf/2412.13032v3#page=21), una función que vale $-\infty$ fuera de la unión de intervalos abiertos puede carecer de un competidor local para puntos $z$ alejados de la unión. Tampoco se obtiene que el buen evento de separación tenga probabilidad uno a $r$ fijo de una cota de excepción que depende de $r$. En N297 hay soporte cerrado continuo sobre toda la caja, la identidad de pegado se usa sólo en las ventanas pertinentes, y la incompatibilidad se paga explícitamente. El argumento de la lista entera evita la dificultad de (30). No se usa ninguna conclusión de DZ para deducir (Unicidad-campo).

## 7. Control del enlace con 70–75

Revisé la cadena que da la entrada (Transición), hasta donde usa las hipótesis abstractas de 70. Estos son los puntos en que una pérdida de información de la ley o del orden de los condicionamientos habría invalidado la aplicación a N297.

1. **70, líneas 60–82.** La densidad $T_L$ inserta derivas $2p,2q$ y conserva los incrementos exteriores. En la derivación real de $m_L$ se compara con el recorte común bajo cada ley inclinada. Los polinomios de derivación involucran el incremento total centrado por $4Lu$. Así el error es rápido aun para $u$ real fijo. A nivel formal basta usar momentos finitos a cada grado. Los factores de borde de la inclinación de salida tienen signos $p_i-p_{i+1}$. Las listas de uno y dos intervalos dan $F(0,p)F(p,0)=1$ y $F(0,p)F(p,q)F(q,0)=1$. La derivada diagonal en la primera variable da $J'/J=u^2$. El signo cúbico de (Salto) es el requerido.

2. **70, líneas 84–136.** La inclinación de salida de los huecos no altera el test de los incrementos interiores. Tras localizar, los factores extremos dan $F(0,u)F(w,0)$ y el central usa $U,V$ con los signos escritos. Los coeficientes polinómicos sólo usan incrementos de longitud $L$ y corrientes de borde. La longitud interior puede ser arbitraria porque el test es acotado y el reemplazo de toda la lista es exacto fuera de la excepción. El caso $a=b$ da la ley auxiliar escalar. La convolución exterior tiene varianza $2(Q-L)$ por coordenada y usa incrementos independientes de la lista localizada. Para el resto de Taylor, $Q^{-m/2}L^{m/2}=Q^{-m/4}$. Se preserva la comparación en variación total para cualquier proyección, sin asumir una densidad condicional de la parte central.

3. **71, líneas 9–65.** Al cortar el nivel de la primera columna en las dos orientaciones, ese nivel es uniforme e independiente por cambio de variable bajo Lebesgue. No se condiciona un browniano a un suceso de nivel. La modificación de la celda de longitud $\alpha^2$ tiene energía $72$ y densidad de norma $p$ igual a $e^{18(p-1)}$. Su costo es uniforme en la forma, incluso con picos aislados. Para la desigualdad de signos opuestos se usan las ramas orientadas desde $x$, con incrementos independientes y sumas de coeficientes positivos. Los maximizadores en mallas de intervalos cerrados extienden la condición a puntos activos que no son de la malla.

4. **71, líneas 67–126.** Para extremos prefijados de una visita a la columna que usa $Y$, el prefijo y la continuación están separados en auxiliares al menos $2q$ de los centros de la visita y usan incrementos de interiores disjuntos. La decisión de volver se toma antes del valor entregado al retorno. El acoplamiento sobre la lista completa hace consistentes los distintos finales. Las restricciones por los indicadores de decisión cuestan la distancia de la terna sin dividir por la probabilidad de la decisión. En orientación inversa la visita inicial omite el primer escalar. La salida de esa visita tiene ley de referencia $\rho$ al cambiar el signo del último escalar. Se pagan a lo sumo $2(N+1)$ finales por inicio y $N+2$ etapas. Con $j=4000$ ambos exponentes de (Lectura) superan cuatro. Al rechazar con ambas pruebas verdaderas, los dos desplazamientos de nivel quedan en intervalos de longitud $4\alpha$ determinados por el primer perfil y las traslaciones horizontales. El exponente tras restituir la masa es $6(0.4851)-1-0.02-0.019604=1.870996>9/5$.

5. **72_transicion, líneas 3–66.** La inversión es exacta pues $-P(-k)\ge F$ equivale a $k\ge P^\top F$. Se separa el intervalo inicial de duración $d$ en ambas composiciones traspuestas. Las dos barreras exteriores son independientes entre sí y de la losa. Esto permite trasladarlas independientemente en ley antes de estimar el paso. Las espigas diagonales conservadas obligan a $|z|\le Z$ en la integración vertical incluso después del recorte espacial. En $Z\le L^{1/2}$ la cota de nivel en $x_0$ es $O(L^{5/4})<M$. La pérdida en el complemento se integra con $2Z$. Los $T/d$ pasos de orden $d^{6/5}$ dan $O_T(d^{1/5})$ y la continuidad en las cuatro traslaciones permite volver a las listas iniciales. Los rectángulos racionales restringidos a $D_n$ generan la traza boreliana y las medidas son finitas allí. El argumento de autocotejo da la igualdad de las dos medidas de pares sin perder el nivel absoluto.

6. **72_transicion, líneas 68–88.** El soporte pleno en la norma ponderada usa la libertad vertical y los incrementos exteriores independientes. Las bolas tienen masa finita por evaluación en cero. La continuidad de la acción sigue de (Global) uniformemente en una bola de entradas y en un compacto de destinos, para una muestra fija. Por tanto la igualdad de las medidas de pares da la igualdad de leyes de salida en cada dato determinista. Para $h_m$ los ganadores permanecen en un compacto común por comparación con $h_1$ y un punto activo. La monotonía y la continuidad del límite permiten la convergencia uniforme local. El resultado alcanza la ley completa del perfil a cada entrada, exactamente lo requerido en la sección 1.

7. **73–75.** En [73, líneas 5–21](../prueba/73_referencia.md), la invariancia marginal reanclada de BSS y la independencia del tramo siguiente dan aditividad de la media, aunque el ancla dependa de los incrementos. La escala $t^{1/3}$ obliga a media cero. La traslación $x=u+z$ completa el cuadrado con constante $+u^2$. En [74, líneas 22–43](../prueba/74_osbd.md) la normalización de (Par) usa la escala física $Td$ y el cambio de centrado $-m^2-2m(y_0-x_0)$, por $\tau^2=2\sigma v''$. En las líneas 47–75, la pendiente $r'$ da deriva $+2u$ y media $+u^2$ al pasar al límite. Este enlace usa los resultados previos de compacidad y equilibrio de OSBD como insumos. En [75, líneas 20–72](../prueba/75_tubos.md), la suma de momentos de la diagonal tiene exponente $(p-5)/3$ y la pérdida determinista en el criterio de salida es $23D^2/32$. [DOV, teorema 1.5, p. 7](https://arxiv.org/pdf/1812.00309v7#page=7) y [ecuación (112), p. 60](https://arxiv.org/pdf/1812.00309v7#page=60) dan exactamente la fila $-\lfloor ns\rfloor$ y la posición $s+2xn^{-1/3}$. La transformación de vuelta en cada fila de 75 es exacta. En ambas aproximaciones se retienen fuentes de conjuntos deterministas, con incrementos contiguos en las filas de borde brownianas. La coincidencia en una red densa de cada sección es cerrada y el acoplamiento se toma antes de introducir el browniano de entrada. N297 no necesita suponer independencia espacial de los núcleos sin recorte.

## 8. Versiones, verificación editorial y límites

Rutas bajo `avances/auditoria_kpz/`. Las líneas son las de los archivos con numeración desde uno. El corte de [edicion/corte.json](../edicion/corte.json), líneas 1–5 y 62–72, del 15 de diciembre a las 03:54:14 de Santiago tiene SHA-256 `a8a574475e6a885824d228f0deaaf26937eaabbdf54c82fce5277fec63862191`. Comprobé los nueve hashes de sus fuentes 70–77 contra los bytes de los archivos.

| Fuente de prueba | Líneas relevantes | SHA-256 |
|---|---:|---|
| `70_interfaces.md` | 1–136 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| `71_barreras.md` | 1–126 | `4d98ca8502d9d735f0bb3f6dc3adf16c831bd35ccc57480a13449b972cf60ec7` |
| `72_transicion.md` N299 | 1–88 | `cc2807d43605314cba211597b0d4f882fe3241260ab28e5055409851ac89297e` |
| `72_unicidad.md` N297 | 1–250 | `6343eccc7c41dc280954790e4f6afa5ebb2972aa96a2fd17b30f70e369d669d0` |
| `73_referencia.md` | 1–21 | `7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68` |
| `74_osbd.md` | 1–75 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| `75_tubos.md` | 1–72 | `b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863` |
| `76_conclusion.md` | 1–9 | `0b8d03a06fbd66eff0e750574bfe4e542b6dacead3dd0dec9e3a0e97ce7bd389` |
| `77_bibliografia.md` | 1–11 | `911047f5d4f63d0b35de2ff6fd6a711c3c0a2e54ef22572db4212f23c13bb0a3` |

Leí también las versiones anteriores de `76_conclusion.md` (1–32, `bb6651588ec38893bf2428ca4918501cb97940c3a4e8987c2dc46ace304dfd3a`) y `77_bibliografia.md` (1–19, `9612f6f1d598069542df820e8f6a476e7f9f5ed5d783d03e09916caea2c62451`) para ubicar el cambio de dependencia. El [corte anterior de 72_transicion](../revisadas/72_transicion_v2.md), N298, tiene SHA-256 `d8bd38640c61e425c8567ec1b248142598342a37d9d1c20ab5f436d577f8e690`. Verifiqué mediante diferencia textual que N299 conserva las líneas 1–87 y sustituye sólo el final.

En [Prueba_KPZ.md](../Prueba_KPZ.md), SHA-256 `1b5de522b35e8f08266c771cfd0ce86184ac304bece953f7b9b55da3b35e6d38`, la sección 48.13, líneas 8867–9243, corresponde a N297. Al quitar las anclas editoriales, numeración añadida, etiquetas de ecuación, enlaces internos alrededor de los nombres de ecuación, espacios de extremos y líneas vacías, las 186 líneas restantes coinciden una a una. Las líneas 9540 y 9603 remiten a la nueva prueba. No comprobé aquí la composición tipográfica de los PDF.

Las versiones externas se identifican por su registro arXiv inmutable y fecha de depósito. Consulté [DOV v7 de 12-10-2022](https://arxiv.org/abs/1812.00309v7), [BSS v8 de 13-10-2023](https://arxiv.org/abs/2203.13242v8), [Dauvergne v4 de 19-08-2024](https://arxiv.org/abs/2302.00097v4) y [DZ v3 de 09-08-2025](https://arxiv.org/abs/2412.13032v3). Los enlaces de las secciones 2, 6 y 7 especifican los pasajes usados. El visor web no suministró los bytes de los PDF para calcular huellas locales.

**Alcance residual.** La prueba es cualitativa. La igualdad exacta de transiciones permite pegar un dato exterior arbitrario, cancelar medias condicionales y ponderar por deformaciones gaussianas de energía que crece con $W$. El exponente en (Paso-hoja) cuantifica el error del intercambio en las leyes límite. Por sí solo no da una tasa de convergencia de OSBD. No he vuelto a demostrar en esta lectura las premisas anteriores a 70 de forma, equilibrio o compacidad, ni extiendo el dictamen a clases de operadores sin la representación por núcleos continuos que se emplea en N297.
