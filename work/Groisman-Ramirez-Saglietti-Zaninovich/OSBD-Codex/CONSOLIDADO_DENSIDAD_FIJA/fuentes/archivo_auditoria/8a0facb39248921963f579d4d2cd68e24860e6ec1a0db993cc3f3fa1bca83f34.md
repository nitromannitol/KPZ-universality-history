# Una potencia para matrices de tamaño fijo por exploración de los niveles

Candidata del 15 de diciembre de 2026. Requiere una segunda revisión adversarial. Los insumos principales son (Masas) de [N293](../alternativas/finito_barreras.md), (Semilla-potencia) de [N321](mejora_semilla.md), (Celda-Airy) de [N326](separacion_airy.md) con la sustitución de [N328](disjuntas.md) para (Tres), y la representación bilateral de la hoja de [Dauvergne y Virág v4, §14.1](https://arxiv.org/pdf/2104.08210v4#page=108), en adelante DV. Para la aceptación de los puentes usamos sólo la variante de una línea de [N328, §6.1](disjuntas.md) y Markov, como se explica en §8. No se emplea la comparación de una transición entera en distancia Lipschitz de N318, ni (Hoja-log) ni la ley de un límite subsecuencial de OSBD.

## 1. Objetivo y esquema

Con los precios deterministas en un compacto interior y la fase determinista de [N293, líneas 5–15](../alternativas/finito_barreras.md), denotamos por $A$ el campo crudo de OSBD a escala física $T$, con relojes ordinarios, y por $R$ el paisaje dirigido independiente. Se conserva $-\infty$ sin acceso en todas las composiciones. Sea $k\ge1$ fijo y sea $K$ un compacto fijo de posiciones espaciales. Para $x_1\le\cdots\le x_k$, $y_i\in K$, $x_i\in K$ y niveles reales $b_i$, la conclusión propuesta es que existen $C,\rho>0$ tales que
$$
 \left|\mathbb P\{A_{0,1}(x_i;y_i)\le b_i\ \forall i\}
        -\mathbb P\{R_{0,1}(x_i;y_i)\le b_i\ \forall i\}\right|
                 \le C T^{-\rho}.
 \tag{Matriz-potencia}
$$
La uniformidad en la lista, precio y fase es exterior, sin separación mínima. También se permiten el piso final $H^+$, el condicionamiento en el acceso a la lista y la interpolación final de 61. Para estas versiones reales a dimensión fija se obtiene una potencia en $W_p$ para todo $1\le p<\infty$. Los exponentes pueden depender de $k$ y de los compactos.

La dificultad cuantitativa en N326 es que la entrada de la losa corta se fija allí al condicionar en todo el exterior. Comparar la acción sobre una función fija arbitraria cuesta tiempo exponencial en la precisión inversa. Aquí se conserva una parte aleatoria de la entrada. La exploración espacial elige, para los niveles de la prueba, un número acotado de intervalos donde puede decidirse la respuesta. Se guardan sólo unos pocos datos dentro de esos intervalos. Las diferencias de perfiles generadas por la hoja se describen por máximos corridos de la fórmula bilateral de DV. Condicionalmente a las líneas inferiores de **un solo** ensamble de Airy, las cotas superiores de esos máximos se leen como barreras inferiores de su primera curva. Esto permite usar directamente (Masas).

En una configuración compatible se hace una sola comparación conjunta. En caso de incompatibilidad se comparan por separado los términos lineales de la diferencia de dos indicadores de rectángulo. Al promediar los niveles, el resto tiene dos factores pequeños además de la probabilidad de incompatibilidad. Para cada término individual se cambia la elección de la primera curva de Airy. La compatibilidad y todas las decisiones de exploración se conservan como restricciones dentro de la comparación.

## 2. Parámetros y convenciones de costo

Sea $l$ un entero grande. Trabajamos con
$$
 \begin{gathered}
 d=1/l,\quad \ell=d^{2/3},\quad v=\ell^{-\epsilon},
 \quad \gamma=d\lceil v^{-200}/d\rceil,\quad L=v^{600},\quad V=v^{610},\\
 q=\ell^{0.998},\quad h=\ell^{0.992},\quad r_0=\ell^{0.974},\\
 \alpha=\ell^{0.497},\quad \eta=\ell^{0.494},
 \quad \beta=\ell^{0.485},\qquad \lambda=v^{-1}.
 \end{gathered}
$$
El precio del modelo sigue denotándose por $r$. El parámetro $r_0$ es una longitud espacial. En particular $\ell\ll q\ll h\ll r_0$, $\alpha\ll\eta\ll\beta\ll\lambda$ y $v^{-200}\le\gamma\le2v^{-200}$ para $\epsilon>0$ suficientemente pequeño. Se supone $T\ge\ell^{-A_*}$, con $A_*$ fijo grande a escoger al final.

La notación $e$ en una estimación de error significa que para cualquier $N$ fijo se puede obtener la cota $C_N\ell^N$ tomando $l$ y $A_*$ suficientemente grandes. Sólo será necesario un número finito de precisiones. Se puede fijar un único $A_*$ al final. Los controles probabilísticos procedentes de momentos de todo orden a umbral $v$ tienen este costo eligiendo el orden después de $\epsilon$. Una cota por una potencia inversa fija de $T$ multiplicada por cualquier potencia fija de $\ell^{-1}$ también tiene ese costo.

Los exponentes en $C v^C$ utilizados antes de fijar $\epsilon$ son independientes de $\epsilon$ pequeño. Se elige $\epsilon$ suficientemente pequeño para absorberlos en los márgenes estrictos de potencias de $\ell$ indicados. Luego se fija el número de puntos expuestos y la precisión de las restricciones dentro de la comparación de masas. «Polinómico» en esa comparación significa acotado por una potencia fija de $\ell^{-1}$, que puede ser muy grande. Los costos polinómicos del tratamiento de las restricciones multiplican el error de (Masas), nunca la estimación de incompatibilidad ni el error de retirar las configuraciones con demasiados intervalos.

Para aligerar los signos, se promedian los niveles reemplazando cada $b_i$ por una uniforme en $[b_i,b_i+\lambda]$, independientes entre sí y de los campos. Denotamos el vector de niveles resultante por $a$. Se usa también el mismo argumento con la caja trasladada por $-\lambda$ en todas las coordenadas. Se puede partir de $|b_i|\le \ell^{-1}$, pues los valores finales en el compacto tienen momentos de todo orden con piso y acceso salvo costo exponencial, y se puede truncar la lista a esas cotas con error $e$ en las dos leyes. Para un vector $X$ sea
$$
             I_a(X)=\prod_{i=1}^k\mathbf1_{\{X_i\le a_i\}} .
$$

## 3. Losa interior y controles de potencia

Para $\gamma\le s<t=s+d\le1-\gamma$ se usa el intercambio de N326, §§6.1–6.2, con
$$
 \begin{aligned}
 &H_i(x)=R_{0,s}(x_i;x),\qquad G_i(z)=A_{t,1}(z;y_i),\qquad w=1-t,\\
 &m_i=\sup_z(H_i(z)+G_i(z)),\\
 &X_i(P)=\sup_z\{(P H_i)(z)+G_i(z)\},\qquad
   (P f)(z)=\sup_x\{f(x)+P(x;z)\}
 \end{aligned}
$$
para $P=A_{s,t}$ o $P=R_{s,t}$. Al pasar del primero al segundo se comparan los dos vectores en que el pasado de referencia llega hasta $s$ o hasta $t$, con futuro ordinario de OSBD, por composición exacta y la fase común de las filas. Ambos $P$ son independientes del pasado y el futuro.

### 3.1. Módulos con pérdida polinómica

Explicamos la sustitución del uso de (Ventana) de N314 en N326, pues su rango exponencial no bastaría ahora. En una carta de duración física $S$ normalizada a uno, en una caja espacial fija de dos variables a tiempos cero y uno y en las unidades del precio de la carta, se tiene para la versión con piso una cota en todas las normas del supremo y
$$
 \operatorname{osc}_{u}\le Z\big(u^{0.499}+S^{-c_*}\big),
 \qquad 0\le u\le1,
 \tag{Módulo}
$$
con $c_*>0$ fijo y $Z$ con todas las normas acotadas uniformemente. Esto sigue de [60, líneas 168–196](../prueba/60_compacidad.md) y [61, líneas 37–65](../prueba/61_conversion.md). En efecto en los niveles espaciales diádicos se usan las aristas a tiempos fijos de (Malla-E) con costo $C_p2^{-n/2}$ al nivel $n$. El número de aristas por nivel es $O(2^{2n})$. Para $p$ suficientemente grande, la suma de sus máximos ponderados por $2^{0.499n}$ tiene norma $p$ acotada. Se encadena hasta el último nivel y se usa la interpolación por debajo, con tiempos cero y uno en la malla. Se agrega el error en norma del supremo entre esa interpolación y los valores con piso. Se puede tomar un $c_*$ menor que el exponente de interpolación. El fallo del acceso en toda la caja tiene costo exponencial en $S$. En la referencia el mismo control se obtiene sin el término de malla por [DOV v7, proposición 10.5](https://arxiv.org/pdf/1812.00309v7#page=57). El redondeo con fase menor que uno afecta en a lo sumo una fila las lecturas, admisible en las cotas de aristas y conectores.

En ventanas espaciales de radio $4L$ y duraciones macroscópicas $w'\in[\gamma,1]$ se pueden cubrir las posiciones por un número $C v^C$ de cartas pequeñas en las que vale (Módulo), también lejos de la diagonal. Para OSBD se toman cajas de lado comparable a $(w')^{2/3}$ y se centra cada una en una pareja de filas $p_0,j_0$. El precio $r_*$ de esa carta se define mediante
$$
                v_{\rm forma}'(r_*)=(j_0-p_0)/(w'T),
$$
donde $v_{\rm forma}$ denota la función usual $v(r)$ de la forma dual, para distinguirla del parámetro $v=\ell^{-\epsilon}$. Por las cotas locales de curvatura,
$$
       |r_*-r|\le C v^C T^{-1/3}.
$$
Los precios están en una ampliación fija del compacto para $A_*$ grande. Tras restar $p_0$, ambas posiciones de fila son las de una caja fija en las unidades de $r_*$ a horizonte $S=w'T$. El cambio horizontal se hace por una transformación afín de las coordenadas continuas antes de tomar los pisos. Se permite trasladar los dos argumentos por fracciones de fila. Al volver al precio original se añade una función afín del desplazamiento en filas, cuyo incremento a distancia $u$ es $O(v^C(u+T^{-2/3}))$ en las unidades del campo, y un costo en valor absoluto $O(v^C)$ por Taylor a segundo orden y por el redondeo. Las unidades y sus inversas son acotadas por [74, líneas 5–20](../prueba/74_osbd.md). Se pueden solapar las cajas para cubrir pares de puntos cercanos. En la referencia basta trasladar la hoja compensada y restituir la parábola.

En consecuencia, salvo $e$, todas las alturas $H_i,G_i$ en $[-4L,4L]$ tienen módulo $\le C v^C$ y, para $q\le u\le 1$, sus oscilaciones a distancias $\le u$ son $\le C v^C u^{0.499}$. Para $H_i$ se puede usar la cota más precisa $C v^C\sqrt u$ por N326 §2, pues $\log(1/q)\le V$. Para los $G_i$ basta el exponente $0.499$. Cuando $u$ supera el ancho de una carta, se absorbe su inversa en el factor $C v^C$. Se han usado momentos de órdenes fijos arbitrarios después de elegir la precisión. Para las consultas en los propios extremos $|x_i|,|y_i|\le K$ a duración $\ge\gamma$, los costos en valor absoluto son $\le C v^{300}$ salvo $e$. En efecto el término determinista al volver de la carta local cuesta $O_K(1+\gamma^{-1})$, y el fluctuante en las unidades de la carta se puede tomar $\le v$.

### 3.2. Localización

Valen con error $e$ (Un extremo) y (Centro) de N326, líneas 241–264. Allí se usan (Tramo) y (Puente-E) en cada ventana unitaria con momentos de orden arbitrario, y los accesos fallan exponencialmente en la duración física. Todas las uniones son de tamaño polinómico en $\ell^{-1}$, o sumables en las ventanas lejanas por el peso de potencia $1/4$. El costo polinómico en $T$ de contar filas físicas para el acceso se absorbe en la cola exponencial. En particular
$$
 \begin{aligned}
 P(x;z)&\le C v\sqrt\ell-8|x-z|/\sqrt\ell
                             &&(|z|\le L,\ x\in\mathbb R),\\
 P(z;z)&\ge-C v\sqrt\ell&&(|z|\le L).
 \end{aligned}
 \tag{Centro corto}
$$
En $m_i$ y $X_i(P)$ se excluye el exterior de $[-L/2,L/2]$ para ambas posiciones por el mismo argumento de N326, usando el competidor en $y_i$ y el piso $-C v^{300}$ de §3.1. Para $|z|\le L$ y $x$ en $[-2L,2L]$, sumando las oscilaciones de $H_i$ en celdas de longitud $q$,
$$
       |H_i(x)-H_i(z)|\le C v^C\sqrt q\,(2+|x-z|/q).
$$
Como $q/\sqrt\ell=\ell^{0.498}$ domina a $v^C\sqrt q=v^C\ell^{0.499}$ y a $v\sqrt\ell$, se excluyen $|x-z|\ge q$ frente a la diagonal. Para $x$ fuera de la ventana se usa (Un extremo) y $8L/\sqrt\ell\gg v^C$ con $\epsilon$ suficientemente pequeño. Así
$$
 (P H_i)(z)=\sup_{|x-z|<q}\{H_i(x)+P(x;z)\},\qquad
 |(P H_i)(z)-H_i(z)|\le\alpha,\qquad
 \|X(P)-m\|_\infty\le\alpha .
 \tag{Aproximar}
$$
Las oscilaciones de $H_i+G_i$ a distancia $2h$ son $o(\eta)$ y a distancia $C_0r_0$ son $o(\beta)$ para toda constante fija $C_0$, por $0.992\cdot0.499>0.494$ y $0.974\cdot0.499>0.485$. Son enunciados simultáneos que cuestan $e$.

## 4. Contacto raro con una columna de OSBD

### 4.1. Transferir una prueba de incrementos

Para $|z|\le 3L$, $w=1-t\ge\gamma$ y un destino $y_i$, escribamos $G=G_i$. Denotamos por $G^R$ la columna de referencia de igual duración y destino. Sea $J_z$ la ventana cerrada de radio $R_*=V^{-30}$ alrededor de $z$. Para una barrera continua $b$ en esa ventana se tiene
$$
 \begin{aligned}
 &\mathbb P\{G(u)-G(z)\le b(u)\ \forall u\in J_z\}\\
 &\quad\le
 \mathbb P\{G^R(u)-G^R(z)\le b(u)+C\ell^2\ \forall u\in J_z\}
      +e .
 \end{aligned}
 \tag{Columna}
$$
Se descarta la falta de acceso. La cota es uniforme en la barrera. En particular se puede condicionar en el pasado y multiplicar por cualquier indicador de ese pasado.

Sea $p(u)$ la fila de entrada de la losa en $u$ y $j$ la de salida en $y_i$. Ponemos $S=wT$, $p_0=p(z)$ y elegimos el precio $r_*$ de la pareja $p_0,j$, con factores $\tau_*,\sigma_*$. En los relojes reflejados de [60, (Reflejar)](../prueba/60_compacidad.md), desde $-j$ hasta $-p(u)$, la posición en la carta de semilla de fase cero es
$$
                   u'=\frac{p_0-p(u)}{\tau_* S^{2/3}} .
$$
Como $R_*w^{-2/3}\ll1$, todas las posiciones $u'$ están en un compacto fijo, incluida $0$ para $z$. En esta carta llamamos $X^*_S$ a la semilla centrada de N321. Uniformemente en $u\in J_z$, salvo error $e$,
$$
 \begin{aligned}
 G(u)-G(z)
   ={}& w^{1/3}\frac{\sigma_*}{\sigma}
       \left(X^*_S(u')-X^*_S(0)\right)\\
     &+\frac{(r_*-r)(p(u)-p_0)}{\sigma T^{1/3}}+O(\ell^3).
 \end{aligned}
 \tag{Inversión}
$$
En efecto la identidad de la reflexión es para máximos con un vecino, pero cada corrección es a lo sumo el módulo a una fila más el precio dividido por la unidad de altura. En ambas orientaciones (Módulo) en una caja fija lo paga con una potencia inversa de $S$ en toda norma y se elige $A_*$ suficientemente grande. Las posiciones de acceso de todas las parejas se cubren en esa caja. La perturbación afín de (Inversión) tiene signo positivo ante $r_*-r$ porque el desplazamiento disminuye al aumentar $p$.

Primero impongamos las desigualdades en una lista finita. Reemplazamos las diferencias de $X_S^*$ por las de la curva parabólica $\mathfrak A$ de Airy. Para verlo, se restringe $X_S^*(0)$ a $[-\ell^{-1},\ell^{-1}]$ a costo $e$ por los momentos con piso y el acceso. Se lo divide en intervalos semiabiertos de largo $\le\ell^3$, con una convención de bordes que cubra su masa, usando por ejemplo $(-2\ell^{-1},2\ell^{-1}]$. En cada intervalo se toma el extremo superior como ancla al pedir las cotas a los demás valores. La condición de ancla en el intervalo y los techos fijos en el resto cuestan dos rectángulos inferiores de N321, líneas 7–33 y 336–343. La suma de los errores es $O(\ell^{-4}S^{-\rho})$, de tipo $e$. En la referencia se recupera el ancla verdadera con pérdida $O(\ell^3)$. No se ha pagado por el número de posiciones de la lista.

Finalmente, el vector resultante con $\mathfrak A$ se puede acoplar, con error uniforme $O(\ell^3)$ salvo costo $e$, a las diferencias de $G^R$. En efecto por [N245, (Tasas-interiores)](../alternativas/potencia.md), $v_{\rm forma}''$, $\chi$, $\sigma$, $\tau$ tienen un módulo Hölder local, con exponentes fijos positivos y pisos locales. Si $\xi>0$ es suficientemente pequeño, uniformemente,
$$
 \begin{aligned}
   u'&= -(u-z)/w^{2/3}+O(v^C T^{-\xi}),\\
   \sigma_*/\sigma&=1+O(v^C T^{-\xi}),\\
   \frac{(r_*-r)(p(u)-p_0)}{\sigma T^{1/3}}
       &=\frac{2(y_i-z)}w (u-z)+O(v^C T^{-\xi}).
 \end{aligned}
$$
Para la última fórmula se desarrolla la inversa de la velocidad característica en $(j-p_0)/S=c+\tau(y_i-z)/(wT^{1/3})+O(1/S)$ y se usa $\tau^2=2\sigma v_{\rm forma}''(r)$. Por estacionariedad de la curva compensada y simetría de la hoja, la ley de los incrementos de la columna es exactamente la de
$$
 w^{1/3}\left(\mathfrak A(-(u-z)/w^{2/3})-\mathfrak A(0)\right)
                  +2(y_i-z)(u-z)/w.
$$
El módulo de la curva y sus momentos permiten usar la misma muestra en todo el compacto. Se llega a (Columna) pasando por listas crecientes densas con extremos, por continuidad en la referencia y continuidad por derecha en las celdas de OSBD.

### 4.2. Evento usado en el resto

Fijemos una constante $C_0\ge1$. Sea $\mathcal B$ el evento de que haya un intervalo en $[-2L,2L]$ de longitud $\le C_0 r_0$ en el que varíe $H_k-H_1$ y que contenga algún punto $u$ con
$$
               H_i(u)+G_i(u)\ge m_i-3\beta
                  \quad\text{para algún }i.
$$
Entonces
$$
                   \mathbb P(\mathcal B)
                  \le C v^C r_0^{0.55}+e .
 \tag{Incompatible}
$$
Si hace falta se usa directamente el evento mayor de la malla descrita a continuación. Cubrimos por $O(1+L/r_0)$ intervalos deterministas de longitud $Q=(C_0+2)r_0$ con paso $r_0$. Si varía $H_k-H_1$, debe variar $H_k-H_i$ o $H_i-H_1$, pues ambas diferencias son no decrecientes. Se necesita sólo una comparación para cada $i$ y cada extremo. En el primer caso usamos como $z$ la punta izquierda del intervalo de malla y en el segundo la derecha. En ambos la actividad de $i$ implica que la puntuación en $z$ está a lo sumo $4\beta$ por debajo del supremo, por §3.2. Se aplica (Columna) a la barrera $4\beta-H_i(u)+H_i(z)$, conservando el peso de la variación, y se usa $4\beta+C\ell^2\le C Q^{0.49}$. Con columna de referencia vale (Celda-Airy) de N326, §§2–5, con la estimación (Tres) de N328, líneas 71–103. En el segundo caso se refleja el eje espacial en ambas losas de referencia para que $i$ quede como el origen menor. Las duraciones, posiciones y radios satisfacen las condiciones del lema porque $V=v^{610}$ y $\epsilon$ puede hacerse suficientemente pequeño. El costo $C V^C Q^{1.55}+e$ sumado en la malla y en los índices prueba (Incompatible). El resultado es para la ley anterior a toda exploración, sin condicionar en ninguna decisión de la exploración.

## 5. Explorar por la izquierda y limitar el número de intervalos

### 5.1. Regla determinista

Sea $h'=2L/\lceil2L/h\rceil\in[h/2,h]$ y sea $r'=\lceil r_0/h'\rceil h'$. Se avanza en la malla de paso $h'$ de $[-L,L]$ empezando por $-L$. Cuando se visita una posición $p$ se leen todos los valores $H_i(p)+G_i(p)$. Si ninguno supera o iguala $a_i-\eta$, se visita la posición siguiente. En otro caso se marca $p$ y se salta a $p+r'$. Se concluye al salir de la malla. Denominamos expuestas a las posiciones visitadas, incluidas las marcadas. Una lista ordenada de marcas determina exactamente las posiciones expuestas y los signos que deben verificarse para que se produzca esa lista. Son pruebas **sólo** en las posiciones expuestas.

A cada marca $p$ se asocia un intervalo de salidas $C(p)=[p-h',p+r'+h']\cap[-L,L]$ y un intervalo ampliado $[p-4h',p+r'+4h']$, sin cortar. Sea $C$ la unión de los primeros, y $J_1,\ldots,J_n$ las componentes cerradas en orden de la unión de los ampliados. Para una lista no vacía de a lo sumo $M=4000k$ marcas se tiene
$$
 J_j=[a_j^-,a_j^+],\quad r_0\le |J_j|\le C_M r_0,\quad
 K_j=[a_j^-+h',a_j^+-h'].
$$
Cada $z\in C$ está en un único $J_j$ y dista al menos $2h'$ del complemento de $K_j$. Hay $O_M(1)$ puntos expuestos dentro de todos los $J_j$ juntos. En efecto entre $p$ y $p+r'$ no se examina ningún punto interior. Los bordes de ancho $4h'$ sólo aportan un número acotado por marca. La propiedad se mantiene tras unir los intervalos solapados. En particular no se han fijado los valores de toda la malla dentro de los intervalos.

En los controles de §3, fuera de $C$ y dentro de $[-L,L]$ cada punto está a distancia $\le h'$ de una posición expuesta sin marca. Allí la oscilación $o(\eta)$ y (Aproximar) aseguran que todas las desigualdades de $I_a(X(P))$ se satisfacen para los aportes desde esa posición. Fuera de $[-L,L]$ ya se excluyeron los competidores en §3.2. Por tanto se puede leer el indicador completo usando sólo $C$ como conjunto de salidas de la losa central. Si no hay marcas, ambos indicadores son uno. Además la cantidad
$$
              \widetilde m_i=\max_{p\ {\rm expuesto}}
                                      (H_i(p)+G_i(p))
$$
satisface $0\le m_i-\widetilde m_i\le\beta$, por la oscilación a distancia $2r_0$ y la localización del máximo.

### 5.2. Las listas largas que importan son raras

A niveles $a$ fijos, uniformemente en ellos,
$$
 \mathbb P\{\text{más de }M\text{ marcas},\
                    m_i\le a_i+\alpha\ \forall i\}
                         \le C\ell^5+e .
 \tag{Listas}
$$
En efecto para algún $i$ habría más de $4000$ posiciones separadas por al menos $r_0$ con valor de $H_i+G_i$ en $[a_i-\eta,a_i+\alpha]$. Comparamos con la malla de celdas de longitud $p_0=r_0/4$ que tocan $[-L,L]$. Asignamos a cada posición una sola celda si cae sobre una frontera. Las celdas elegidas son distintas y, en alguna de las cuatro clases de índices módulo cuatro, al menos $1000$ de sus máximos están en esa franja. Todos los demás máximos de esa clase son $\le a_i+\alpha$. Se puede tomar en cada celda la intersección con $[-L,L]$.

Fijemos $i$ y la clase. Alarguemos cada celda por $p_0$ en cada lado. Los intervalos alargados son disjuntos. Realizamos $H_i$ como la primera curva parabólica de Airy a escala $s$. Condicionamos en la columna $G_i$, todas las líneas inferiores y el exterior de esos intervalos alargados para la primera curva. Por la propiedad de Gibbs browniana de [N328, §5](disjuntas.md) se tienen puentes independientes de varianza dos condicionados a superar a la segunda curva. En cada intervalo alargado de nodos equiespaciados $u_0,u_1,u_2,u_3$ tomamos $\psi$ lineal de 0 a 1 en el primer tercio, uno en el central y lineal de 1 a 0 en el último. Para el puente $H$ definimos
$$
               Z=\tfrac12(H(u_1)-H(u_0)+H(u_2)-H(u_3)).
$$
Bajo la ley libre $Z$ es normal centrada de varianza $p_0$, independiente de $H-Z\psi$. Esto se comprueba por covarianzas, ya que la combinación de los dos incrementos es independiente del incremento total y su covarianza con $H(x)$ es $p_0\psi(x)$. Condicionando además en las curvas residuales $H-Z\psi$, en la ley con barrera los $Z$ siguen siendo independientes y sus leyes gaussianas están truncadas **sólo por abajo**. En el tercio central el supremo de la puntuación es $d_j+Z_j$ para un valor $d_j$ ahora fijo. Si la columna es inactiva en toda la celda se la omite.

En la ley original todos los $|Z_j|\le D\sqrt{p_0}$ salvo error $e$, con $D=C v^C$, por los incrementos de $H_i$ de §3.1. Se elige $\epsilon$ suficientemente pequeño para que $D\le\ell^{-0.001}$ a $\ell$ pequeño. Pongamos $b=a_i+\alpha$. A datos condicionados fijos, llamemos $P_j$ a la probabilidad de $d_j+Z_j>b$ y $Q_j$ a la de
$$
       b-(\alpha+\eta)\le d_j+Z_j\le b,\qquad
                      |Z_j|\le D\sqrt{p_0}.
$$
Uniformemente en la truncación inferior y en $d_j$,
$$
             Q_j\le C(1+D)\frac{\alpha+\eta}{\sqrt{p_0}}\,P_j .
$$
Para comprobarlo, si el intervalo útil no es vacío el máximo permitido de la normal estándar en la prueba es a lo sumo $D+(\alpha+\eta)/\sqrt{p_0}$. En la razón se cancela la masa de la truncación. Para la normal sin truncar la razón entre densidad y cola derecha hasta ese nivel se acota por $C(1+D)$ integrando la densidad desde el nivel hasta una distancia $1/(1+|x|)$ a derecha si $x>0$, y usando la cota por una constante en $x\le0$. Integrar la razón de riesgo sobre el intervalo da la desigualdad porque $(1+D)(\alpha+\eta)/\sqrt{p_0}=O(\ell^{0.006})$. Si el truncamiento por abajo deja porciones menores, la razón sólo disminuye.

Por independencia condicional y suma en subconjuntos de $m=1000$ celdas, la probabilidad de al menos $m$ éxitos y ningún exceso se acota por
$$
        \frac{(C\ell^{0.006})^m}{m!}
           \left(\sum_j P_j\right)^m
                    \exp\left(m-\sum_j P_j\right)
                \le C_m\ell^6 .
$$
Para cada subconjunto se usó $\prod_{j\ {\rm fuera}}(1-P_j)\le \exp(m-\sum_jP_j)$. Así no se cobra el cardinal de la malla a la potencia $m$. Integrando y sumando sobre las cuatro clases y los índices resulta (Listas). La prueba vale para cualquier columna independiente, sin hipótesis browniana sobre ella.

## 6. Cancelación en los intervalos incompatibles

Trabajamos con listas de una a $M$ marcas. Sea $D_0$ una potencia grande fija que se especifica en §10 y sea $\upsilon$ uniforme en $[\ell^{D_0},2\ell^{D_0}]$ independiente de todo lo demás. Llamamos compatible a la lista si
$$
                   \Delta_{J_j}(H_k-H_1)\le\upsilon
                         \qquad(1\le j\le n).
$$
En tal caso cada $H_i-H_1$ oscila a lo sumo $\upsilon$ en cada uno de los intervalos, por cruce. Si la lista es incompatible, hay al menos una componente donde varía $H_k-H_1$. No se necesita una cota de la densidad de su incremento cerca de cero.

Sea $P$ una de las dos losas. En incompatibilidad aproximamos
$$
       I_a(X(P))-I_a(m)
$$
por
$$
 \sum_{i=1}^k
     \left(\mathbf1_{\{X_i(P)\le a_i\}}-\mathbf1_{\{m_i\le a_i\}}\right)
               \prod_{j\ne i}\mathbf1_{\{\widetilde m_j\le a_j\}} .
 \tag{Términos lineales}
$$
Fuera de los fallos de §3 la diferencia de las dos expresiones se anula salvo si
$$
 \begin{gathered}
    a_j\ge m_j-\beta-\alpha \quad\text{para todo }j,\\
    |a_i-m_i|\le\alpha,\qquad
    |a_j-m_j|\le\beta+\alpha
                        \quad\text{para algunos }i\ne j.
 \end{gathered}
$$
En efecto si falta la primera condición un factor en ambas expresiones anula la contribución, incluido el correspondiente término de diferencia en esa coordenada. Si no hay ningún cambio de indicador individual la identidad es exacta. Si hay un cambio y las demás coordenadas distan más de $\alpha+\beta$ de sus niveles, todos sus indicadores coinciden también al usar $\widetilde m$.

Cuando se cumple la primera condición, cada marca testifica un valor $\ge m_i-\beta-\alpha-\eta\ge m_i-3\beta$ para algún $i$. Por tanto el evento necesario para el error en incompatibilidad está contenido en $\mathcal B$ de §4.2 con $C_0=C_M$. Éste ya es un evento de los campos, sin dependencia de los niveles aleatorios. Se integra primero la condición sobre los dos niveles distintos, a campos fijados, y se usa después (Incompatible). El error en media con el indicador de incompatibilidad está acotado por
$$
             C_k\lambda^{-2}\alpha(\beta+\alpha)
                         \big(C v^C r_0^{0.55}+e\big)+e
                \le C v^C\ell^{1.5177}+e .
 \tag{Resto}
$$
No se multiplicó por el número de listas ni se condicionó en una lista. Esta retirada del resto precede a toda descomposición de la ley en pruebas de barreras.

Al restar las dos losas, se cancelan $I_a(m)$ y todas las pruebas de $m_i$ de (Términos lineales). Los casos de cero marcas ya no aportan nada, y los de más de $M$ aportan $O(\ell^5)+e$ por (Listas), ya que si uno de los indicadores completos es uno, entonces $m_i\le a_i+\alpha$ para todo $i$ salvo fallo de (Aproximar). Sólo después de este paso se enumeran las listas de una a $M$ marcas. Hay a lo sumo $\ell^{-D_1}$ posibilidades para un exponente fijo $D_1$ que depende de $M$ y de la malla.

Para cada lista nos quedan dos tipos de comparación.

1. En compatibilidad, el indicador de la lista y la compatibilidad se multiplica por $I_a(X(P))$. En cada componente $J_j$ se pueden comparar los perfiles con $H_1$ más las constantes $H_i(a_j^-)-H_1(a_j^-)$. La diferencia es $\le\upsilon$. Se estimará el costo de esos desplazamientos junto con el de la cuantización.
2. En incompatibilidad, para cada $i$ se compara el indicador individual $\mathbf1_{\{X_i(P)\le a_i\}}$ con el peso de la lista, la incompatibilidad y las pruebas expuestas $\widetilde m_j\le a_j$ para $j\ne i$. Aquí se usa exactamente $H_i$ como primera curva.

En ambos tipos, para el índice elegido $i_*$, la resolución de los indicadores de salida sólo requiere una curva base $H=H_{i_*}$ en las componentes, más desplazamientos constantes por componente e índice. El conjunto de destinos de la losa central es $C$. Queda por representar las restricciones que determinan la lista y sus pesos, incluyendo las relativas a otros orígenes.

## 7. Datos de la hoja que sobreviven al remuestreo

Fijamos ahora una de las listas **deterministas** consideradas en §6, sin condicionar en que la exploración la seleccione. Fijamos también $i_*$. La primera curva es $H$, y el conjunto que se remuestrea es $J=\bigcup_j J_j$. Usamos como datos exteriores las líneas inferiores del ensamble de Airy que tiene a $H$ como primera curva en las unidades de la losa, las restricciones de $H$ fuera del interior de $J$, el campo futuro de OSBD y los niveles independientes. El campo futuro entero no revela ningún dato de la losa central. Se estudian las diferencias
$$
                       M_i(u)=H_i(u)-H(u).
$$
Son idénticamente cero para $x_i=x_{i_*}$. En el caso $x_i>x_{i_*}$ son no decrecientes. Para $x_i<x_{i_*}$ reflejamos la coordenada de las dos curvas de la diferencia, de modo que de nuevo sean no decrecientes en la coordenada de lectura.

### 7.1. Un origen en el lado positivo

Pasemos provisionalmente a las coordenadas del ensamble de Airy, con $x_{i_*}$ en cero, escala espacial $s^{2/3}$ y de altura $s^{1/3}$. Escribimos $S$ para la hoja en estas coordenadas y $A_1$ para la primera curva. En esta subsección $M(u)=S(a,u)-A_1(u)$, $a>0$. Para $a$ racional tomamos una posición racional $u_0$ estrictamente a izquierda de todos los intervalos que se remuestrean y de las posiciones de interés. Para $n\ge2$ consideramos la LPP de DV desde $(-\sqrt{n/(2a)},n)$ y el valor $Y_n(x)$ hasta la línea dos. Se trata de una función de las líneas inferiores. Restando $A_1(u)$, la puntuación hasta la línea uno es
$$
           D_n(u)=\sup_{-\sqrt{n/(2a)}\le x\le u}
                                   (Y_n(x)-A_1(x)).
$$
Para cada $u\ge u_0$ racional, $D_n(u)-D_n(u_0)$ se estabiliza casi seguramente en $M(u)-M(u_0)$ por [DV, teorema 14.2, (14.3)](https://arxiv.org/pdf/2104.08210v4#page=108). Por monotonía de $D_n$ y continuidad de $M$, las diferencias convergen también en todo $u$ real, por encierro entre racionales. Se trabaja en un evento de probabilidad uno para todos los racionales necesarios.

El nivel absoluto $M(u_0)$ es medible en los datos exteriores. En efecto, en la fórmula de normalización (14.4) de DV se puede tomar el promedio sólo hacia la izquierda. Con $m_0=\mathbb E A_1(0)$,
$$
 S(a,u_0)=m_0+\lim_{N\to\infty}\frac1N
 \sum_{n=1}^N \big(S(a,u_0)-S(a,-n)-(-n-a)^2\big).
$$
La curva $u\mapsto S(a,u)+(u-a)^2$ es estacionaria y mezclante por el argumento de [DV, fin de la prueba del teorema 14.2](https://arxiv.org/pdf/2104.08210v4#page=110). Por el teorema ergódico el promedio en los enteros negativos de esa curva converge a $m_0$. Se pueden omitir los finitos términos con $-n>u_0$. Cada diferencia en la suma se obtiene de (14.3) con posiciones no mayores que $u_0$ y por tanto sin leer la primera curva en los intervalos remuestreados. No se ha supuesto que el nivel sea una constante común a todos los orígenes.

Para $u\ge u_0$ se tiene la aproximación
$$
 M^{(n)}(u)=M(u_0)+\max\left(0,\
        \sup_{u_0\le x\le u}(Y_n(x)-D_n(u_0)-A_1(x))\right)
              \ \longrightarrow\ M(u).
 \tag{Corridos}
$$
Todo test $M^{(n)}(u)\le b$ es, a exterior fijado, o bien imposible o bien una colección de cotas inferiores de $A_1$ en el tramo hasta $u$. Esto vale para el verdadero $Y_n$, con todos los cambios de línea. No se reemplaza $Y_n$ por una segunda curva más una constante.

Si $u_0\le c\le u$ y $[c,u]$ está fuera del interior de $J$ en estas unidades, existe una cantidad exterior $K(c,u)$ tal que
$$
                     M(u)=\max(M(c),K(c,u)).
 \tag{Propagar}
$$
Basta tomar el límite superior de
$$
          M(u_0)+\sup_{c\le x\le u}(Y_n(x)-D_n(u_0)-A_1(x))
$$
y usar que el otro término del máximo converge a $M(c)$. Para los valores que interesan, el máximo resultante es finito casi seguramente. En el exterior inicial se puede tomar directamente $c=u_0$.

Para $a$ real positivo tomamos una sucesión determinista de racionales positivos que tienda a $a$. Por continuidad de la hoja se obtienen los niveles iniciales exteriores y la representación (Propagar) tomando de nuevo el límite superior en $K$. Las aproximaciones de (Corridos) se hacen primero a origen racional próximo y luego a $n$ suficientemente grande. Para los orígenes negativos se usa la otra igualdad de (14.3) en la **misma** realización de $A$, con curvas $A_j(-u)$ y con las dos posiciones de destino reflejadas. El nivel inicial se deduce entonces desde la derecha en la coordenada original. La lectura en sentido inverso no cambia el sentido de las restricciones sobre $A_1$. Al volver a las unidades macroscópicas se conservan (Propagar) y las pruebas inferiores, con la correspondiente escala vertical.

### 7.2. Número de variables necesarias

En cada $J_j$ sólo se necesitan los valores de $M_i$ en los dos extremos y en los nodos expuestos dentro del intervalo, para $1\le i\le k$. Su número está acotado por una constante que sólo depende de $M,k$. Si estos valores se conocen con error $\xi$, (Propagar) determina con el mismo error todos los $M_i$ en las posiciones expuestas restantes. Se usa la frontera anterior en el sentido de lectura de cada perfil. Al tomar el máximo con un escalar conocido no se aumenta el error. Para leer los valores de $H_i$ dentro de $J_j$ se requiere también $H$ en los nodos expuestos interiores. Las constantes de desplazamiento de §6 son valores de $M_i$ en los extremos.

Los datos de (Corridos) podrán aproximarse en esta lista finita con error $\xi$ salvo una probabilidad prescrita, por ejemplo $\ell^N$ para cualquier $N$. Para cada lista determinista y para cada valor de los parámetros se eligen primero los orígenes racionales y luego las profundidades finitas, por convergencia en probabilidad en los datos originales. Estos índices pueden ser muy grandes. La cota de (Masas) es independiente del número de restricciones y en §9 se verá cómo limitar las posiciones y alturas de las que efectivamente se usan. Por tanto no se necesita una tasa de convergencia de (14.3) ni una uniformidad de esos índices en las abscisas.

Todos los objetos exteriores descritos admiten versiones medibles. Las operaciones sobre tramos continuos se leen en conjuntos numerables densos con extremos, y las fórmulas límite usan sucesiones deterministas. En los conjuntos nulos se pueden fijar valores arbitrarios. Las decisiones de la lista de exploración se aplicarán dentro de la integral, después de esta construcción.

## 8. Una sola medida browniana en intervalos separados

### 8.1. Aceptación con cortes deterministas

En las coordenadas del ensamble, sea $Z_I$ la probabilidad de que un puente libre entre los valores de la primera curva en los extremos del intervalo determinista $I$ permanezca sobre la segunda curva. Se tiene
$$
                \mathbb E[Z_I^{-1}]\le C\qquad (0<|I|\le1).
 \tag{Una aceptación}
$$
Para $I$ de longitud uno se usa [N328, §6.1](disjuntas.md) con una sola línea libre, barrera $A_2$ y tiempo interior uno. Explicamos la especialización. Se centra el extremo izquierdo en cero con la corrección afín parabólica. En el intervalo mayor $[-S,S]$, $S$ grande fijo, se condiciona en los valores extremos $x,y$ y la segunda línea $f$. Para el puente libre $\nu$ sea $N$ el orden sobre $f$ en todo el intervalo y $N_0$ el orden en $[-S,0]\cup[1,S]$. La esperanza condicional de $Z_I^{-1}$ es $\nu(N_0)/\nu(N)$ por Gibbs y desintegración. Con
$$
        D=1+\operatorname{osc}_{[0,1]}f,\qquad
        B=\sqrt S+\operatorname{osc}_{[-S,S]}f+|x-y|
$$
se obtiene $\nu(N\mid N_0)\ge c\exp(-C(D^2+DB)/S)$. En efecto el puente condicionado en $N_0$ tiene probabilidad al menos $c$ de que sus valores en $0,1$ estén por debajo de $x+C B,y+C B$, respectivamente. Basta subir los dos extremos en $B+2\sqrt S$, usar la monotonía de puentes de [N328, §5](disjuntas.md) y la probabilidad absoluta positiva de desviaciones $\le\sqrt S/3$ frente a la cuerda del puente elevado. Sobre las dos cotas anteriores se suben ambos valores interiores en $D$, manteniendo las desviaciones de los tres tramos. Se preserva $N_0$, el cociente de densidades es al menos $\exp(-C(D^2+DB)/S)$ por las densidades gaussianas de los dos tramos exteriores, y el tramo libre interior queda sobre $f$ con probabilidad absoluta positiva. Por (O2) de N328, $D\le C(1+U)$ y $B\le C(S^2+\sqrt S\,U)$ con $\mathbb P(U>u)\le C e^{-cu^2}$. Así $C(D^2+DB)/S\le C_S+C'S^{-1/2}U^2$, con $C'$ independiente de $S$. Integrar con $S$ suficientemente grande da la cota. Este razonamiento utiliza sólo la propiedad de Gibbs usual y las oscilaciones de la primera y la segunda curva.

Para $I$ menor, se lo contiene en un intervalo determinista de longitud uno. Dado el exterior de éste se repite la identidad del cociente con $N_0$ impuesto en su complemento de $I$. La esperanza condicional es a lo sumo el inverso de la aceptación en el intervalo de longitud uno. Esto prueba (Una aceptación).

En nuestras coordenadas $|J_j|/s^{2/3}\le1$ para $\epsilon$ pequeño. Se condiciona en los datos exteriores de §7. Las porciones de $H$ en los $J_j$ son puentes independientes con difusión dos, cada uno condicionado a superar a la segunda curva en su propia escala. Denotamos sus aceptaciones por $Z_j$. Se pueden descartar exteriores con algún $Z_j<\ell^{D_2}$ a costo $\le C_M\ell^{D_2}$ por (Una aceptación) y Markov, para cualquier exponente fijo $D_2$ que se necesite. No se requiere ningún momento del producto de los inversos ni independencia de esas aceptaciones. El corte es previo al desarrollo de las restricciones por sumas firmadas.

### 8.2. Conectores y desplazamientos

Escribimos $J_j=[l_j,r_j]$, $K_j=[u_j,w_j]=[l_j+h',r_j-h']$ y $a'_j=H(l_j)$, $b'_j=H(r_j)$. En los dos conectores de longitud $h'$ de cada componente sorteamos primero las desviaciones de puentes libres respecto de sus cuerdas, independientemente en todos los tramos. La aceptación aún se impone como un indicador dentro de la integral. Las alturas sobre los $K_j$ se representan por
$$
                   H(x)=c_j+f(x)\quad (x\in K_j),
 \qquad c_1=a'_1,\quad c_{j+1}=c_j+a'_{j+1}-b'_j .
 \tag{Niveles de unión}
$$
Así los valores desplazados de los dos extremos exteriores consecutivos satisfacen $a'_{j+1}-c_{j+1}=b'_j-c_j$. Sobre los conectores, $H$ es la cuerda entre el valor exterior conocido y el nuevo valor interior más la desviación ya sorteada. En particular cada una de esas alturas es una función afín **no decreciente** del valor de $f$ en la punta interior correspondiente. Este signo será necesario para todos los tests de §9.

Sea $\mu$ la medida de un browniano bilateral de difusión dos más un nivel Lebesgue independiente. Dadas las desviaciones y los datos exteriores, la integración en $f$ se hace con respecto a $\mu$, con el indicador del orden sobre la segunda curva en todos los $J_j$ y la densidad siguiente. Si $g_t(b)=(4\pi t)^{-1/2}\exp(-b^2/(4t))$, es
$$
 \begin{aligned}
 \mathcal D(f)={}&
  \prod_{j=1}^n
  \frac{
    g_{h'}(c_j+f(u_j)-a'_j)\,
    g_{h'}(b'_j-c_j-f(w_j))}
  {Z_j\, g_{r_j-l_j}(b'_j-a'_j)}
 \\
 &{}\times\prod_{j=1}^{n-1}
       \frac{1}{g_{u_{j+1}-w_j}(f(u_{j+1})-f(w_j))}.
 \end{aligned}
 \tag{Puentes unidos}
$$
En efecto bajo $\mu$ el valor en $u_1$ tiene medida Lebesgue, con incrementos brownianos en las dos direcciones. Al desintegrar en las dos puntas de cada $K_j$, las densidades libres de los tramos interiores aparecen también en los puentes de Gibbs antes de exigir el orden. Se cancelan y las de los huecos entre $K_j$ quedan en el denominador. Las únicas densidades restantes en el numerador son las de los dos conectores de cada componente. Esta es una representación de una integral conjunta en las desviaciones libres y en $f$. No se afirma que a desviaciones fijadas sea una densidad condicional normalizada.

Por construcción, bajo la medida resultante una vez integrado el orden, los $H_i$ recuperan su ley original al calcularlos desde el ensamble completo. Los tramos de $f$ en los huecos son puentes libres dados sus extremos y las dos prolongaciones exteriores son brownianos independientes a partir de las puntas. En particular el orden de las líneas y los datos de la hoja se exigen en los verdaderos $H$ reconstruidos, no en los puentes añadidos sobre los huecos.

### 8.3. Control del peso y de los huecos

A cualquier precisión $\ell^N$ fijada de antemano se imponen, con $C_N$ suficientemente grande, los cortes
$$
 \begin{aligned}
 |b'_j-a'_j|&\le C_N\sqrt{r_0\log(1/\ell)},\\
 |c_j+f(u_j)-a'_j|+|b'_j-c_j-f(w_j)|
       &\le C_N\sqrt{h'\log(1/\ell)} .
 \end{aligned}
$$
Para que el segundo corte sea un producto de intervalos se imponen por separado esas dos cotas en cada punta, con cambio de constante. Se pagan bajo la ley original de $H$. Basta (O2) de [N328, líneas 105–157](disjuntas.md) para el proceso compensado, a tiempos fijos tras trasladar y escalar la abscisa. La variación de la parábola en un tramo de largo $b$ es $\le C v^C b=o(\sqrt b)$ aquí. Los exponentes del costo se fijan después del número de listas. El corte de las puntas no exige ningún control sobre sucesos excepcionales bajo la medida infinita $\mu$.

Sobre esos cortes y los de aceptación, $\mathcal D$ y sus derivadas primeras en las $2n$ puntas, dentro de la caja de los cortes, tienen cota polinómica. Para el primer denominador se usan $|J_j|\ge r_0$ y el primer corte. Para el segundo se usa
$$
 |f(u_{j+1})-f(w_j)|\le 2C_N\sqrt{h'\log(1/\ell)},\qquad
                2h'\le u_{j+1}-w_j\le 5L.
$$
Esto se debe a (Niveles de unión), incluso cuando la brecha no cubierta por dos componentes de $J$ es minúscula. Las derivadas logarítmicas son polinómicas por la fórmula gaussiana. Los valores absolutos en las puntas también son polinómicos, ya que los niveles exteriores desplazados se obtienen sumando a lo sumo $M$ incrementos $b'_j-a'_j$.

En la medida auxiliar que representa las curvas verdaderas, con costo de fallo $e$, en toda celda de tamaño $q$ que toca $[-2L,2L]$ la oscilación de $f$ es a lo sumo $C v^C\sqrt q$. En los $K_j$ son los incrementos de $H$. En un hueco de largo $b\ge2h'$ la desviación del puente libre tiene esos módulos por la reflexión browniana y la descripción como browniano menos su cuerda, con unión sobre un número polinómico de celdas. La cuerda del hueco varía por celda a lo sumo $C_N q\sqrt{h'\log(1/\ell)}/b\le C v^C\sqrt q$. Cada celda cruza sólo un número acotado de piezas. En las prolongaciones hasta infinito se puede imponer además que los incrementos en módulo desde las dos puntas exteriores estén dominados por $v+|x-x_0|$, con $x_0$ la punta correspondiente, por la desigualdad de máximo exponencial para el browniano. Esto último también cuesta $e$. En particular $|f|$ en las piezas $K_j$ y en su envolvente está acotado por $C v^C$ salvo $e$, usando las alturas de $H$ y los supremos de los puentes libres. Todas estas probabilidades son bajo la ley conjunta que restituye el ensamble verdadero y los puentes de relleno. Los cortes anteriores pueden sólo disminuirlas. En caso de usar los cortes de precisión $\ell^N$, la última estimación se entiende sobre esos cortes.

Aplicando (Centro corto) y el argumento de §3.2, para $z\in C\cap J_j$ se obtiene
$$
    \sup_x\{f(x)+P(x;z)\}
       =\sup_{|x-z|<q}\{f(x)+P(x;z)\}
       =(P H)(z)-c_j .
 \tag{Trasladar salida}
$$
En efecto $|x-z|<q$ implica $x\in K_j$ por el margen $2h'$. En $[-2L,2L]$ los incrementos en celdas de $q$ excluyen a los demás. Fuera de esa caja se usa el control desde las puntas de las prolongaciones y el descuento de (Centro corto). Las marcas están en $[-L,L]$ y sus ampliaciones en $[-L-o(1),L+o(1)]$. Los términos polinómicos en $v$ se absorben en el descuento $L/\sqrt\ell$ con la misma elección de $\epsilon$ pequeño. Esto excluye todos los otros orígenes de la medida $\mu$ prolongada, antes de aplicar (Masas). En ningún momento se divide la probabilidad de este fallo por las masas de las decisiones de la exploración.

## 9. Restricciones de barrera en la medida común

### 9.1. Las condiciones que se leen por debajo

Fijados los datos exteriores, los niveles $a$, la tolerancia $\upsilon$ y las desviaciones libres de los conectores, consideramos unas pocas cantidades reales.

* Los valores de $f$ en las dos puntas de cada $K_j$ y los de $H$ en los nodos expuestos de los $J_j$.
* Los valores aproximados de (Corridos) de los $M_i$ en los extremos de los $J_j$ y en esos nodos interiores, para todos los índices y con la orientación correspondiente a cada uno.

La cantidad de variables está acotada en función de $M,k$. Al imponer una cota **inferior** sobre las del primer grupo y una cota **superior** sobre las del segundo, la intersección con el orden de Gibbs es una condición de barrera inferior sobre $f$. Veámoslo en detalle.

En los $K_j$, las condiciones sobre $H$ se trasladan sumando o restando $c_j$. En los dos conectores se usa la interpolación de §8.2. Una condición sobre un conector es exterior si el coeficiente del valor interior es cero. En caso contrario es otra cota inferior de ese valor interior. Muchas de esas cotas se combinan por un supremo. En las posiciones fuera del interior de $J$ las condiciones son exteriores. En particular, en (Corridos) se verifica primero la comparación con la constante inicial y la barrera en todas las porciones exteriores. El hecho de que una de las lecturas se haga en sentido opuesto no modifica la monotonía de la condición en $f$. Los niveles de las aproximaciones a partir de $Y_n$ pueden depender de las líneas inferiores completas, que ya están condicionadas.

El orden estricto sobre la segunda curva puede sustituirse por orden débil en la integral. En los extremos exteriores las separaciones son estrictas casi seguramente y, dados los extremos verdaderos y la barrera, cada puente libre tiene probabilidad cero de rozarla sin atravesarla. Para ver esto último se puede descomponer el puente en una normal continua por una función triangular positiva en el interior más un residuo independiente, como en §5.2. Si hay contacto sin atravesar con extremos estrictos, la normal debe valer exactamente un umbral determinado por el residuo. Se hace esta sustitución en el puente verdadero de cada $J_j$ antes de desintegrar en las desviaciones de conectores. También se puede imponer el orden débil por listas densas con extremos, por continuidad. Las demás barreras de (Corridos) se leen en subintervalos cerrados en que el valor de la LPP finita es continuo.

### 9.2. Cajas, alturas y soporte de los tests

Las variables de §9.1 se codifican en intervalos de longitud $\le\xi$, donde $\xi$ será una potencia positiva pequeña de $\ell$ en valor absoluto, precisada en §10. Se usan cajas dentro de un rango polinómico, incluyendo en la partición los cortes de puntas de §8.3. Para los primeros valores se toman intervalos $[u,w)$, y para los segundos $(u,w]$. Los indicadores son diferencias de pruebas inferiores para los primeros y de pruebas superiores para los segundos. Se evitan así hipótesis sobre átomos de los máximos corridos. Se pueden asignar las fronteras de los cortes de puntas de cualquiera de las dos maneras, pues bajo la ley de los puentes libres tienen medida cero. Expandir una caja cuesta a lo sumo $2^{C_{M,k}}$ intersecciones de pruebas del tipo de §9.1. La densidad $\mathcal D$ se reemplaza por un valor constante en cada caja de puntas. Su error se controla en §10.

Imponemos además un piso común $f\ge-\ell^{-D_3}$ en los $K_j$, con $D_3$ suficientemente grande fijo. Su pérdida en la medida verdadera es de tipo $e$ por §8.3. Esto fija una prueba inferior incluso si todas las otras fueran vacías. Se conserva siempre esta prueba y el orden de Gibbs, incluso al expandir las cajas. La barrera inferior puede limitarse por debajo a este piso **en los $K_j$**, incluyendo las dos puntas donde quedan las restricciones de los conectores. Si alguna prueba exige una altura mayor que $\ell^{-D_3}$, se puede omitir esa intersección de la suma firmada. En efecto entonces exige $\sup_{\cup K_j} f>\ell^{-D_3}$ en la representación verdadera. Para el control de este último error se conservan en cada término los cortes de puntas, o se aplican primero los argumentos de los dos párrafos siguientes.

Detallamos la precaución que requieren los cortes tras desarrollar por diferencias los indicadores de caja. En una caja de puntas, las pruebas de **cualquier otra variable** y las de orden que exijan algún valor $>\ell^{-D_3}$ pueden decidirse como falsas sin desarrollar aún el indicador de las puntas. La comparación con el piso se hace en ese mismo momento. El cambio de cada término en valor absoluto queda limitado por la integral original con su caja de puntas, el orden y el evento de exceso, multiplicada por la cota de la razón del peso aproximado al verdadero sobre las puntas. Si la prueba que exige el exceso forma parte del orden, se descarta la caja entera. Se usa que en un producto de indicadores con el orden y la caja, todos los demás factores tienen módulo $\le1$. La razón de pesos será $\le2$ por §10. Sumando en las cajas de puntas se pueden usar sus indicadores disjuntos. La cantidad de otras cajas es polinómica. En el caso de una barrera sobre conector con coeficiente diminuto, el exceso se mide en la **punta interior** después de dividir por ese coeficiente. No se necesita acotar uniformemente la curva $Y_n$ ni la probabilidad de contacto con una barrera artificial. Un supremo infinito corresponde a una prueba imposible.

Sólo después se desarrolla por diferencias el indicador de las puntas. Los niveles de esas cajas ya son polinómicos. En el término desarrollado pueden desaparecer las cotas superiores de puntas, pero quedan el piso común y los tests inferiores necesarios con niveles acotados. El soporte activo de la barrera de entrada está contenido en $\bigcup K_j$. No se impone un piso en los huecos ni en las dos semirrectas exteriores. Allí el dato inferior de (Masas) es $-\infty$. Este orden de operaciones evita usar la ley de unas puntas condicionadas a una caja como si fuese la medida de (Masas).

### 9.3. Los tests de salida

En compatibilidad se elige $i_*=1$ y se usan para los desplazamientos los valores codificados $\widehat M_i(l_j)$ en el borde izquierdo de cada intervalo. Para $z\in C\cap J_j$ las restricciones de salida son
$$
            (P f)(z)\le
     \min_i\{a_i-G_i(z)-c_j-\widehat M_i(l_j)\}.
 \tag{Salida conjunta}
$$
En el término individual de índice $i$ se elige $i_*=i$, y la derecha es sólo $a_i-G_i(z)-c_j$. El factor de la lista y las condiciones de compatibilidad aproximada, junto con $\widetilde m_{j'}\le a_{j'}$ para $j'\ne i$ cuando corresponden, se deciden en los datos exteriores y los códigos de §9.1, según §10. No añaden una restricción a la salida ni otro núcleo central. Los niveles de salida son polinómicos al recortar los datos exteriores de §3 y las alturas exteriores de $H$ y los códigos a rangos polinómicos. Estos recortes se imponen a las cantidades explícitamente exteriores o a las variables codificadas. Las probabilidades de fallos se miden en la representación original.

La condición de salida se exige sólo en el conjunto no vacío $C$. Para $P=A_{s,t}$ la respuesta es constante en cada celda de posiciones finales. Para $P=R_{s,t}$ es continua por coercividad y continuidad, para $\mu$-casi todo $f$ y casi todo núcleo. Las cotas del futuro son escalonadas con partición determinista. Por tanto se pueden imponer las condiciones en listas numerables de posiciones interiores densas, con los bordes de celdas y los extremos de las piezas, guardando la convención efectiva de las filas. En particular si se ha llegado a un punto aislado, se lo incluye. No se pone un techo finito en otros lugares.

En la carta de duración $d$, las posiciones se dividen por $\ell$ y las alturas por $\sqrt\ell$. La medida $\mu$ se transforma en $\sqrt\ell$ por la medida de N293 por escala browniana y nivel Lebesgue. La fase al inicio de la losa es la parte fraccionaria de la fase original más $cTs$, con el mismo traslado entero en ambas filas. Para cada término desarrollado, los tests tienen posiciones y alturas acotadas por potencias fijas de $\ell^{-1}$. Con $A_*$ suficientemente grande quedan dentro del dominio $(Td)^\zeta$ de (Masas). A datos exteriores y conectores ya fijados se puede comparar el término en ambas leyes con error
$$
                     C\sqrt\ell\,(Td)^{-\zeta}
 \tag{Pagar}
$$
antes de multiplicar por el coeficiente de la densidad. En las listas numerables se pasa primero al límite de pruebas finitas crecientes en número. Se conserva un test inferior fijo y uno superior fijo, que juntos dan masa finita en ambas leyes por N293, líneas 17–23. La cota no depende del número de nodos. Esta aplicación es válida incluso para las aproximaciones de profundidades muy grandes de §7.

## 10. Verificar las decisiones, los fallos y la suma

### 10.1. Orden para las precisiones

Damos un orden de elecciones que evita depender de un error previamente multiplicado por el número de códigos.

1. Fijados $k,K$ y $M=4000k$, elegimos $\epsilon>0$ suficientemente pequeño para §§2–6, para $r_0/s^{2/3}\ll1$, para las variaciones de parábola de §8 y para que $C v^C\ell^{1.5177}\le C'\ell^{1.51}$ en (Resto). Todas las potencias de $v$ aquí dependen sólo de las ventanas, de los insumos y de $k,K$, antes de fijar las precisiones de las cajas. El número de listas de marcas se acota por $\ell^{-D_1}$ y los nodos de cada exploración por $\ell^{-D_4}$ con exponentes fijos.
2. Fijemos $N>D_1+D_4+20$. Elegimos $D_0>2N$ para la tolerancia de §6 y $D_2>2N$ para la aceptación en §8. Se escogen las constantes de los cortes gaussianos de §8.3 a precisión $\ell^{2N}$. Las alturas y los niveles que se codifican se limitan a $[-\ell^{-D_3},\ell^{-D_3}]$ con $D_3$ suficientemente grande. Se puede aumentar $D_3$ y dejar margen en los bordes de codificación. En la ley original la pérdida por esos últimos límites en los valores de las curvas es de tipo $e$, por las cotas de momentos y las escalas de §3 y §8. Los valores aproximados de (Corridos) se limitan al mismo rango con el margen necesario, tras exigir su precisión en probabilidad, como se explica a continuación.
3. Sea $\xi=\ell^{D_5}$ con $D_5$ fijo grande. Por §8.3, sobre cada caja de puntas la razón entre el máximo y el mínimo de $\mathcal D$ es $\le\exp(C\ell^{-D_6}\xi)$ con $D_6$ independiente de $D_5$. Elegimos $D_5$ de modo que esta razón sea $\le 1+\ell^{2N}$ y que $D_5>D_0+3N$. Así el costo en valor absoluto de aproximar la densidad, antes de toda expansión y para cualquier indicador sobre la caja, es a lo sumo $\ell^{2N}$ multiplicado por su masa original. Las cajas de puntas son disjuntas. Para cada lista fijamos las aproximaciones de §7 a error $\xi$ con probabilidad de fallo $\le\ell^{2N}$ en la ley original. Se hace antes de codificar y se usa la definición obtenida en toda realización. No se impone el evento de acierto en la integral que se compara.
4. La cantidad de códigos en cada lista, la suma de los coeficientes de las pruebas firmadas en valor absoluto y todas las cotas necesarias para el dominio de (Masas) son ahora polinómicas. Para los errores de tipo $e$ se toman órdenes que absorban esas potencias si hace falta, como en §9.2, y se fija $A_*$ suficientemente grande para que el costo de (Pagar), aun después de multiplicar y sumar, sea $\le\ell^{2N}$ por lista. Los errores de aproximar (Corridos), de cortar las aceptaciones o las puntas y de decidir por códigos se pagan en la ley original **antes** de la expansión y sólo por lista. No necesitan absorber el número de códigos.

### 10.2. Estabilidad de las decisiones

A lista e índice base fijados, reconstruimos los datos usando un representante de cada intervalo de longitud $\le\xi$. En las puntas de $J_j$ y los nodos expuestos interiores los $M_i$ se reconstruyen con error $\le 2\xi$ salvo la excepción de §7. Los valores $H$ en esos nodos se leen por sus códigos o desde los datos exteriores. Para el resto de los nodos expuestos, los $M_i$ se calculan por (Propagar) con los valores exteriores $K(c,u)$, con el mismo error $\le2\xi$. Las aproximaciones a $H_i=H+M_i$ tienen error $\le3\xi$. Si hay condiciones exteriores que dependen de cantidades auxiliares no acotadas, como $K(c,u)$, se conserva la operación de máximo exacta con esas cantidades exteriores. No se introducen como alturas de una barrera de (Masas).

La regla de exploración da el indicador de una lista probando sólo los signos en sus posiciones expuestas, con todas las coordenadas. El representante puede cambiar esta decisión únicamente si un nivel $a_i$ cae a distancia $\le3\xi$ de $H_i(p)+G_i(p)+\eta$ en alguno de esos nodos, o por los fallos anteriores. Para las pruebas $\widetilde m_j\le a_j$ el mismo argumento se usa sin $\eta$. La compatibilidad depende de los incrementos extremos de $H_k-H_1=M_k-M_1$, que sufren un error $\le8\xi$. El cambio de rama cuesta por tanto $\le16 n\xi\,\ell^{-D_0}$ al integrar en $\upsilon$. Para los niveles se paga en total $C_k\ell^{-D_4}\xi/\lambda$. Son cuentas a lista **determinista**, antes de restringir a la selección real. Las alturas verdaderas en estas cotas no dependen de los niveles ni de $\upsilon$.

Por (Trasladar salida), en los términos individuales se evalúa la prueba correcta sobre $C$ en el evento bueno. En el término conjunto las diferencias entre los niveles reales aportados y los de (Salida conjunta) son $\le2\ell^{D_0}+2\xi$ por el recorte de la variación en cada componente y el código de los desplazamientos. Se usa aquí la compatibilidad **verdadera**, pues su cambio ya se pagó. Sólo importa si el supremo restringido a $C$ para algún índice está a distancia $\le2\ell^{D_0}+2\xi$ de su nivel $a_i$. A lista determinista ese supremo verdadero no depende de los niveles. La probabilidad promediada es $\le C k(\ell^{D_0}+\xi)/\lambda$. En la lista realmente seleccionada, retirar las posiciones fuera de $C$ está justificado en §5.1. No se han fijado los niveles a valores dependientes del núcleo central.

Por las elecciones anteriores, todos estos costos son $O(\ell^N)$ por lista y experimento. Los recortes de datos exteriores se hacen por separado en cada representación de Airy. Las excepciones donde estos recortes o las comparaciones geométricas fallan se pagan con la cota de los indicadores, y no se exigen como parte de la definición de los términos codificados. En cambio las restricciones que sí definen esos términos son sólo las de la lista, la rama, los factores expuestos, los cortes y las pruebas de salida descritas en §§8–9.

### 10.3. Comparar los términos codificados

Para un índice base y un código determinados, los indicadores de lista, rama y factores expuestos ya son números fijados por el código y el exterior. La densidad reemplazada tiene coeficiente exterior acotado por una potencia de $\ell^{-1}$. Sólo quedan los tests de la entrada y la salida de §9. Al desarrollar las cajas, el corte por encima de las barreras anómalas de §9.2 tiene costo de tipo $e$ con la precisión solicitada. En efecto en esa cuenta permanecen las puntas en su caja y la densidad reemplazada es a lo sumo dos veces la original. Después se utiliza (Pagar) a cada término a datos exteriores fijos. Se integra en la probabilidad de las desviaciones libres de los conectores y en la ley original de los datos exteriores y los niveles, idénticas en los dos experimentos. No se necesita elegir un acoplamiento de la losa según los datos.

El resultado para cada lista, contando las aproximaciones, es un error $O_k(\ell^N)$. Al sumar en las listas y agregar las excepciones de (Listas) y (Resto), el costo total por paso es
$$
               C_k(\ell^{N-D_1}+\ell^5+\ell^{1.51})+e.
$$
La suma en $l=\ell^{-3/2}$ pasos interiores es $O(\ell^{0.01})$. Se trata de una diferencia de medias de indicadores con niveles promediados en una caja de lado $\lambda$, con las mismas cotas para cualquiera de las dos orientaciones de la caja.

## 11. Extremos, niveles y consecuencias

Para los dos tramos extremos de longitud $\gamma$ se aplica el acoplamiento de [N326, §7](separacion_airy.md) con las siguientes precisiones de potencia. Para el primero se usa la misma losa larga de OSBD y, para el último, la misma losa larga de referencia. Desde el extremo fijo de la corta, (Un extremo) y el piso diagonal dan techo $C v^2\gamma^{1/3}-8\gamma^{-1/3}|x-x_0|$ y piso diagonal $-C v^2\gamma^{1/3}$. Aquí $x_0$ es la posición inicial en la primera comparación y la final en la segunda. El largo tiene techo $C v^2$ y piso $-C v^4$ en la opción diagonal de la corta por los controles a duración $\ge1/2$ en el compacto de §1. El descuento de la corta excluye $|x-x_0|\ge v^{-40}$ frente a la opción diagonal. En la región restante el módulo del largo es $\le C v(v^{-40\cdot0.499}+T^{-c_*})$ salvo error $e$ por (Módulo) en una caja fija. Así los dos vectores se pueden comparar a distancia $O(v^{-18})$ salvo error $e$ en cada extremo. Al promediar en los niveles esa distancia cuesta $O_k(v^{-18}/\lambda)$.

Con $\lambda=v^{-1}$, la diferencia entre las probabilidades de los rectángulos promediados de las dos leyes es $O_k(\ell^{0.01}+v^{-17})$. Para retirar el promedio usamos las cajas inferior y superior de niveles y la monotonía de las pruebas en sus niveles. En la referencia la probabilidad de caer en la franja se acota por una potencia de $\lambda$ uniforme en los niveles mediante (Nivel de Airy) de [N321, líneas 233–243](mejora_semilla.md) para cada coordenada, sumando en $k$. Basta elegir allí el radio auxiliar con cubo igual a una constante pequeña por $\log(1/\lambda)$. Cada marginal es la curva parabólica de Airy en una posición de compacto fijo por la traslación común de la hoja. La misma estimación vale para las cajas que se necesiten después de truncar los niveles iniciales.

Por último, tomando $l=\lfloor T^{1/A_*}\rfloor$ con $A_*$ aumentado si hace falta, se tiene $T\ge \ell^{-A_*}$ y $\ell$ es del orden de una potencia inversa de $T$. El error es una potencia inversa fija de $T$, lo que prueba (Matriz-potencia).

El acceso simultáneo a tiempo uno en el compacto falla con probabilidad exponencial en $T$, por el cono interior. Pasar al piso final o condicionar la lista al acceso conserva una potencia. En la interpolación se usa la aproximación en norma del supremo de [60, líneas 181–196](../prueba/60_compacidad.md), se desplazan todos los niveles por una potencia inversa con exponente menor que el del error y se emplea otra vez la anticoncentración de la referencia. Para $W_p$ a dimensión fija se aplica el acoplamiento por cajas de N321, §7. En un cubo de radio $T^{\rho/(4k)}$ con malla $T^{-\rho/(4k)}$ hay $O_k(T^{\rho/2})$ cajas y cada diferencia de masas cuesta a lo sumo $2^k C T^{-\rho}$ por inclusión y exclusión. Las masas no emparejadas y las colas se pagan por los momentos de todos los órdenes del supremo con piso de 61 y los del paisaje. Se obtiene también una potencia para la convergencia de cada momento conjunto fijo.

El argumento no da una cota independiente de $k$ en este procedimiento. Ya la elección del número de marcas en §5 y la cantidad de variables de §7 hacen depender los exponentes de $k$. El resultado de transporte se refiere a matrices de una hoja a tiempos comunes. La extensión a campos con supremo uniforme y potencia en $T$ sigue siendo otra cuestión.

## 12. Puntos para la segunda lectura

* La operación de (Columna) usa un solo núcleo reflejado de semilla para toda la lista de un intervalo y la cota de N321 uniforme en su largo. El exponente de N321 no tiene que compensar el número de filas físicas.
* El control de la cantidad de intervalos se necesita sólo si un rectángulo es posible. La estimación se efectúa en la ley original de las curvas, con un argumento de razón de colas para normales truncadas, sin una ley condicional seleccionada por la exploración.
* En §6 la pérdida por sustituir un máximo exterior es de orden $\beta$ y va multiplicada por $\alpha$ y por la probabilidad de una variación en un intervalo de largo $O(r_0)$. La suma de exponentes es estrictamente mayor que $3/2$.
* (Corridos) obtiene el nivel absoluto desde el lado anterior a todas las ventanas. El uso bilateral de DV y la independencia condicional de los puentes de una única curva son esenciales. No se afirma una independencia de segmentos del núcleo central.
* En §§8–9 las condiciones sobre los conectores tienen el mismo signo que las restricciones inferiores de entrada. El piso añadido se impone en los intervalos interiores, exclusivamente. Los huecos de $f$ conservan la ley browniana. La restricción por exceso de altura de una barrera se comprueba antes de desarrollar los indicadores de las puntas.
* Las dos pérdidas de peor orden se pagan por paso antes de seleccionar una lista. Las aproximaciones que se pagan por lista se realizan antes de sumar en códigos. Sólo la comparación (Masas) requiere absorber los coeficientes firmados de todos esos códigos.


## Fuentes locales y control de versiones

Fechas de modificación de Chile según VERSIONES.tsv. Se recalculó cada SHA-256 sobre los archivos leídos. Las citas de DV (14.3) y (14.4) corresponden a arXiv:2104.08210v4, pp. 108–110. Los controles de Gibbs y de aceptación se especifican en §8 y N328. Se utiliza (Celda-Airy) de N326 como insumo, con su propia revisión independiente pendiente de comprobar sobre la versión de esta tabla.

| Fuente | Líneas | Fecha | SHA-256 |
|---|---|---|---|
| [N293 · alternativas/finito_barreras.md](../alternativas/finito_barreras.md) | 5–34 | 2026-12-15T03:33:52-03:00 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| [N321 · lecturas/mejora_semilla.md](../lecturas/mejora_semilla.md) | 5–35, 167–243, 314–360 | 2026-12-15T04:16:32-03:00 | `6ae2dc10ccfe8cfbfe4b1d1f47ae978d0a31e129537aa3c977c3fa59de48f184` |
| [N325 · lecturas/revisar_potencia_semilla.md](../lecturas/revisar_potencia_semilla.md) | 1–14, 83–137, 285–336 | 2026-12-15T04:34:24-03:00 | `49ef1030289a6a88a2cd62bcb5221dc83fbe1c706d8e4e525706906f47e0823f` |
| [N326 · lecturas/separacion_airy.md](../lecturas/separacion_airy.md) | 27–209, 241–319, 337–365 | 2026-12-15T04:35:44-03:00 | `1fe42614bd6b9606ec0314d9d248ab675a2fab9d13acfa2707defd3e0264ae5a` |
| [N328 · lecturas/disjuntas.md](../lecturas/disjuntas.md) | 71–225, 287–300 | 2026-12-15T04:43:38-03:00 | `fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4` |
| [N001 · prueba/60_compacidad.md](../prueba/60_compacidad.md) | 20–36, 97–198 | 2026-12-14T18:25:20-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| [N168 · prueba/61_conversion.md](../prueba/61_conversion.md) | 5–67 | 2026-12-14T23:02:18-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| [N156 · prueba/74_osbd.md](../prueba/74_osbd.md) | 5–20 | 2026-12-14T22:45:07-03:00 | `a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22` |
| [N245 · alternativas/potencia.md](../alternativas/potencia.md) | 5–19 | 2026-12-15T01:15:26-03:00 | `93d0ac1ebf1a3cfbc75640b48c241f883dadc4a4d6237771b06ce214ffe4adb4` |
