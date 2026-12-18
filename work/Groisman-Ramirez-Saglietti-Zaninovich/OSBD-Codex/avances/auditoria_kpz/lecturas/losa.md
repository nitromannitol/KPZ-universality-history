# Segunda lectura independiente de la comparación por losas

14 de diciembre de 2026, hora de Santiago. Revisor interno independiente, agente referee_losa. Reconstrucción a partir de las tres fuentes de la tabla, sin consultar dictámenes anteriores ni el desarrollo del primer lector. Las líneas son las de esas versiones, contadas desde 1 e incluyendo las vacías.

| Clave y fuente en avances/objetivo_2/paisaje/ | Modificación local | SHA-256 |
|---|---|---|
| [I, interfaces.md](../../objetivo_2/paisaje/interfaces.md) | 13 dic 2026, 21:08:04 | a061de3661ad33578c871cb2520bf16d143ff3d8ce042e70414cd0dba9313df0 |
| [B, barreras.md](../../objetivo_2/paisaje/barreras.md) | 13 dic 2026, 19:29:31 | 5ca7a56168510f55195c195d8515c257595fc85573f2f2440bd81426830f6709 |
| [D, identificacion.md](../../objetivo_2/paisaje/identificacion.md) | 13 dic 2026, 21:14:46 | f3d9238ae5c7adb11bbbb6c574fbed48878ef47993f5ae6e11e91717e2b3e129 |

## Dictamen y alcance

**Verificada la implicación condicional D 7–29 ⇒ D 31–36.** Para cada $T>0$ y cada entrada fija de soporte finito no vacío con alturas reales, las leyes de las dos salidas coinciden en $C_{\rm loc}$. También se obtiene esa igualdad para toda entrada continua sublineal fija. La prueba compara una entrada por vez. No afirma aquí la igualdad en ley del operador aleatorio entero. Quedan fuera de esta lectura la comprobación de las hipótesis en cada modelo, en particular (Adj) con la altura global, y el uso del teorema externo de D 139.

La ley de prueba es un browniano bilateral de varianza 2 por unidad, más Lebesgue vertical, independiente de los núcleos. El costo de un paso de duración $d$ se controla en promedio sobre cuatro traslaciones independientes, para perfiles iniciales $f,g$ fijos de soportes finitos y alturas finitas en ellos, con los valores inactivos respectivos fuera. Para cada $T$ fijo y cuatro intervalos acotados de longitudes positivas fijas, existen $C,d_0>0$ tales que
$$
 \sup_{0\le s\le T-d}\mathbb E_* |J_*(s)-J_*(s+d)|
 \le C d^{6/5},\qquad 0<d<\min(d_0,T).
$$
Aquí $J_*$ es D 84–85 con los datos trasladados. El supremo va **fuera** del promedio. La constante puede depender de $T$, de los soportes y alturas originales, de los intervalos y de las cotas de las hipótesis. Basta acotar los módulos de las posiciones y alturas originales, sin exigir separación mínima. La uniformidad en una familia de núcleos exige constantes uniformes en los insumos. La letra $r=d^{2/3}$ designa la escala espacial de B, no una pendiente.

## 1. Verificación de las hipótesis internas y de (TV)

**Recorte y continuidad (D 39–59, I 7–20).** Dividir el supremo del residuo parabólico en cada cuadrado unitario de índices $i,j$ entre $(1+|i|+|j|)^{1/4}$ da un máximo con momento de orden $p>8$ por suma en $\mathbb Z^2$. Los órdenes menores siguen por monotonía de las normas. Al reescalar, el término creciente lleva $t^{1/3-1/6}$, acotado para $0<t\le T$. El máximo browniano en intervalos diádicos da un control de crecimiento con potencia $3/4$ y todos los momentos. Escribo $Z$ para sumas o polinomios positivos en tales controles, con cotas uniformes de momentos a tiempos individuales. En unidades naturales y después de centrar en el destino, la corriente con deriva determinista 2-Lipschitz se obtiene maximizando una función acotada por
$$
 -x^2+2|x|+Z(1+|x|)^{3/4},
$$
con valor en cero al menos $-Z$. Fuera de un radio $C(1+Z)^2$ la cota es estrictamente menor que $-Z$. El radio y el valor absoluto del máximo tienen momentos arbitrarios. Restringir a radio $D_0$ y truncar a $[-D_0,D_0]$ altera la corriente con probabilidad $\le C_jD_0^{-j}$. Este argumento es uniforme en la deriva. La coercividad también hace continuas las salidas canónicas para las entradas usadas. Por (Est) y la corriente en cero, $|P_d\beta(y)|\le Z(1+|y|)^{3/4}$ para todo $y$, uniformemente en ley para $0<d\le1$. Ninguno de estos pasos toma un supremo aleatorio en el tiempo.

**Identidad de coeficientes (I 24–57).** Uso $\ell$ para la longitud de I §2 y $X$ para la corriente. Todos los errores a grado total fijo se pueden hacer $O_{m,k}(\ell^{-k})$ para cada $k$. Para $\ell\le\ell'\le2\ell$, sustituir $X(0)$ por el recorte de radio $\ell$ cuesta ese error por Hölder, ya que los coeficientes gaussianos tienen normas polinómicas en $\ell$. Los incrementos añadidos aportan factor 1 tras promediar la inclinación normalizada. Sumar por duplicaciones da la serie $H$ y $H(p,q;0)=1$.

Para extraer la media en la diagonal, la inclinación real $T_\ell(u,u)$ produce la deriva $2u$ en $[-\ell,\ell]$ y cero afuera, anclada en 0. En la diferencia entre la media original inclinada y la recortada, cada derivada de orden fijo introduce, bajo la ley inclinada, un polinomio en la longitud y el incremento centrado, de norma polinómica. El recorte bajo esa deriva truncada tiene error de cualquier potencia por el párrafo anterior. Lo mismo vale bajo la inclinación de longitud $\ell'$, usando el mismo radio $\ell$. Las medias recortadas coinciden como funciones de $u$, pues sus entradas locales tienen la misma ley. Esto justifica el límite con derivadas en $|u|\le1$ por suma diádica. Comparar en valores con la deriva entera da $\partial_z H(u,u;0)=u^2$ como serie en cero. No se necesita convergencia de la serie exponencial de la corriente.

Si $F(p,q)=H(p,q;p-q)$, en un ciclo de pendientes $0,p_1,\ldots,p_k,0$ el incremento de salida aporta en cada vértice el coeficiente $p_i-p_{i+1}$ de $X(x_i)$. La exponencial normalizada de los incrementos de salida tiene esperanza 1 por (Est). Localizar todos los vértices a radio $\ell/8$ cuesta el error indicado por (Tubos) y Hölder. Los auxiliares de estos entornos son conjuntamente independientes y los incrementos de entrada restantes se integran a 1. Al deslocalizar cada factor por separado y tomar el límite se obtiene $\prod_{i=0}^k F(p_i,p_{i+1})=1$. Los ciclos con uno y dos tramos dan $F(p,q)=J_0(p)/J_0(q)$ con $J_0(p)=F(p,0)$. La derivada en $p$ sobre la diagonal da $J_0'/J_0=u^2$, pues $\partial_p H(p,q;0)=0$. Luego $F(p,q)=\exp((p^3-q^3)/3)$.

**Test del tramo intermedio (I 59–93).** Sean $a\le b$ y $\mathcal Y$ una lista finita determinista en $[a,b]$ con extremos incluidos. Denoto por $U,V,W$ los de I 63–65 con huecos de longitud $\ell$. El promedio de $\phi(W)$, $|\phi|\le1$, multiplicada por la exponencial normalizada de los incrementos de salida en los dos huecos, es el promedio browniano $\mathbb E\phi(W_\beta)$. Esto usa la ley conjunta de **incrementos** en (Est). Reescribir los dos incrementos mediante la entrada introduce los factores
$$
 e^{-uX(a-\ell)+wX(b+\ell)} e^{uX(a)-wX(b)} .
$$
En la lista aumentada por los extremos externos, la discrepancia al localizar a radio $\ell/8$ tiene probabilidad $\le C_h(2+|\mathcal Y|)\ell^{-h}$. En el test se sustituyen también las corrientes. En cada coeficiente la segunda norma es polinómica en $\ell$ independientemente de $b-a$ porque el tramo intermedio sólo entra en el test acotado. Por Cauchy–Schwarz se paga $O_{m,k}((1+|\mathcal Y|)\ell^{-k})$ para cualesquiera $m,k$ fijos. La igualdad salvo excepción permite tests borelianos discontinuos.

Los dos extremos externos y el centro emplean tres familias separadas de auxiliares y de incrementos. En el centro $W$ usa diferencias de $\beta$, incluso si el intervalo contiene el ancla. Tras factorizar las inclinaciones, se pueden completar las partes ausentes en cada factor por incrementos independientes de esperanza exponencial normalizada 1. Al deslocalizar, los extremos dan $F(0,u)F(w,0)=\exp((-u^3+w^3)/3)$ y el centro da $e^{-\ell(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)]$. Esta argumentación sigue siendo válida si $a=b$, con $W=0$ y una sola corriente central. Despejando, a cualquier grado fijo,
$$
 \mathbb E[e^{uU+wV}\phi(W)]
 = e^{\ell(u^2+w^2)+(u^3-w^3)/3}\mathbb E\phi(W_\beta)
    +O_{m,k}((1+|\mathcal Y|)\ell^{-k}).
$$
Multiplicar por una exponencial gaussiana formal sólo introduce factores polinómicos a ese grado. Así se verifica (DosHuecos).

**De los momentos a variación total (I 95–124).** Fijar $Q\ge64$, $\ell=\sqrt Q$ y $D_0=\ell/8$. Es lícito localizar de nuevo el centro usando cualquier acoplamiento de (Tubos) elegido para una lista determinista mayor. Se compara cada lista con las variables verdaderas por la misma cota de discrepancia. No se necesita compatibilidad entre acoplamientos de listas distintas. Es esencial que para el algoritmo de abajo se fije uno para la malla entera.

Para $S=(\widehat U,\widehat V)$ los incrementos añadidos al pasar de huecos $\ell$ a $Q$ son gaussianos de covarianza $2(Q-\ell)\operatorname{Id}$, independientes de $(S,\widehat W)$. En efecto los datos centrales sólo usan incrementos internos a $[a-\ell,b+\ell]$ y auxiliares independientes del browniano. Se tiene $\mathbb E|S|^m\le C_m\ell^{m/2}$, ya que $|\widehat X|\le D_0$ en la excepción y el resto está controlado por los momentos verdaderos. Si $\gamma$ es la densidad de los incrementos añadidos, entonces $\|\partial^\nu\gamma\|_1\le C_\nu Q^{-|\nu|/2}$. En un test $B(z,\widehat W)$ de módulo a lo sumo uno, expandir $\gamma(z-S)$ hasta grado $m-1$ produce un resto integrado $\le C_m Q^{-m/2}\mathbb E|S|^m\le C_m Q^{-m/4}$. Cada término anterior es un momento de $S$ contra una función de $\widehat W$ acotada por $C_m Q^{-|\nu|/2}$, al integrar en $z$. La comparación anterior entre dos núcleos da
$$
 C_m Q^{-m/4}+C_{m,k}(1+|\mathcal Y|)Q^{-k/2}.
$$
Tomar $m\ge4j$ y $k\ge2j$ verifica (TV). La longitud $b-a$ y la dimensión del vector de incrementos no introducen factores ocultos. El argumento usa suavizado gaussiano de los dos escalares y la igualdad de momentos a orden fijo contra tests del vector restante.

## 2. Reconstrucción de la lectura adaptativa

En B 7–40, 74–90 tomo
$$
 r=d^{2/3},\quad q=r^{0.99},\quad Q=q/r=r^{-0.01},\quad
 \alpha=r^{0.4851},\quad L=r^{-0.01},\quad M=L^2,\quad
 x_0=-q\lceil L/q\rceil .
$$
Elijo $r$ tan pequeño que $Q\ge64$ y que los soportes recortados y trasladados dejen más de dos celdas vacías a cada extremo. Hay $N=2\lceil L/q\rceil=O(r^{-1})$ celdas y $H=1+N\lceil q/r^{10}\rceil=O(r^{-10.01})$ puntos. La ley $\mu$ restringida por $|h(x_0)|\le M$ y dividida entre $2M$ es la de $h(x)=z_0+\beta(x)-\beta(x_0)$ con $z_0$ uniforme en $[-M,M]$ independiente de todos los incrementos, por cambio de variable en Lebesgue a $\beta$ fija. Este anclaje evita que la altura inicial revele incrementos futuros.

Con la malla completa fijada de antemano, sustituir todas las salidas por $h(y)+\sqrt r\,\widehat X(y/r)$ cuesta a lo sumo $C_j H D_0^{-j}$ por núcleo, con $D_0=\sqrt Q/8$. Se trabajará en esta ley localizada **sin condicionar** a que la sustitución haya acertado. Esa condición podría romper la independencia posterior.

Supóngase un cambio a salida decidido desde $a_0-q$. Para cada posible fin $b_0\ge a_0$ del tramo de salida, los datos de (Trozo) en coordenadas naturales reconstruyen, a partir de $h(a_0-q)$,
$$
 \widehat h(y)=h(a_0-q)+\sqrt r\,(U_Q+W_y),\qquad
 h(b_0+q)=h(a_0-q)+\sqrt r\,(U_Q+W_{b_0}+V_Q).
$$
Aquí $\widehat h$ está en unidades originales y $U_Q,W,V_Q$ son los tres datos localizados de I 99–104 en unidades naturales. Al terminar se puede agregar una vuelta ficticia y descartarla, incluso una celda más allá del dominio. Si se rechaza al leer una celda se la puede terminar de leer y olvidar los datos sobrantes. Esto deja intacto el indicador de aceptación. Una vuelta inmediata usa $a_0=b_0$.

Para un historial anterior fijo $\eta$, defino $E_b(\eta)$ como la restricción que impone todas las decisiones de continuar hasta el extremo $b$ y la decisión de salir o terminar allí. Sólo depende del prefijo reconstruido, incluyendo el valor inicial de salida. Si hay varias maneras de terminar en $b$, una misma función del prefijo identifica la acción y qué datos descartar. Escribiendo $\lambda_b$ para la ley sin condicionar de (Trozo) y $T_{b,\eta}$ para la reconstrucción y actualización del historial, el núcleo del paso es
$$
 \sum_b (T_{b,\eta})_\#\big(\mathbf1_{E_b(\eta)}\lambda_b\big).
$$
Su masa es uno porque los prefijos proceden de la misma lista completa localizada y hay final forzado. Restringir las dos leyes por el mismo indicador y tomar su imagen cuesta, a lo sumo, su distancia en variación total en la convención de tests de módulo $\le1$. No aparece una división por la probabilidad de un prefijo.

Para justificar ese núcleo, fijar primero un itinerario determinista. Cada tramo de salida usa incrementos internos a $[a_0-q,b_0+q]$ y auxiliares con centros en $[a_0,b_0]$. El tramo anterior usa incrementos hasta $a_0-q$ y auxiliares con centros a lo sumo $a_0-2q$. El siguiente comienza con incrementos desde $b_0+q$ y, cuando vuelva a salida, con centros al menos $b_0+2q$. Hay independencia conjunta por interiores disjuntos, $2q>2rD_0$ y (Tubos). Las alturas transmitidas son funciones de las observaciones pasadas. Para ese itinerario, su ley restringida es el producto de leyes de los tramos con los indicadores de las decisiones en sus prefijos. Sumando se recupera el núcleo descrito, también en presencia de decisiones adaptativas. Esto evita atribuir una ley incondicional al último incremento **después** de observar la trayectoria intermedia.

Por (TV) el costo por excursión es a lo sumo $C_j(N+1)(1+H)Q^{-j}$, uniforme en el historial. Hay a lo sumo $N+1$ pasos agrupados, rellenando con pasos inertes si se termina antes. Los pasos de entrada pura son idénticos. El telescopio de núcleos de probabilidad y los dos reemplazos iniciales dan el error total
$$
 C_j\big[H D_0^{-j}+(N+1)^2(1+H)Q^{-j}\big].
$$
Para $j=4000$ los dos órdenes en $r$ son al menos $9.99$ y $27.99$, respectivamente, antes del factor $2M$. Se puede elegir $j$ aún mayor para cualquier potencia requerida. La suma sobre itinerarios exponencialmente numerosos sólo justificó la ley, sin pagar esa cantidad en el error.

## 3. Barreras singulares y costo del rechazo

**Casi máximos (B 42–72).** Fijadas las formas, para $x$ fijo se traslada el browniano a las coordenadas de la primera barrera, de modo que el origen local es $z=x-a$. La estacionariedad de incrementos permite usar la misma ley browniana en la integral sobre $z$. Si el evento de B 46–50 ocurre y la oscilación desde $z$ en $[z,z+2q]$ es a lo sumo $\alpha$, en un máximo local de $f$ sobre ese intervalo el valor de $f-\beta$ está a distancia vertical $\le(C_0+1)\alpha$ de su máximo global. La excepción por $z$ cuesta $C\exp(-c\alpha^2/q)$.

En una celda de longitud $\rho=\alpha^2$ con tal casi máximo, sumar al perfil una meseta de altura $(C_0+2)\alpha$ en la celda, lineal hasta cero en las dos vecinas, fuerza a todo máximo a caer en la terna. Esto equivale a restar esa función al browniano tras quitarle el valor en el ancla, que sólo produce una constante. La energía $\int |\varphi'|^2$ es $2(C_0+2)^2$. Por el cambio gaussiano de los incrementos en los segmentos lineales, la densidad del browniano modificado tiene norma $L^p$ acotada por $\exp((p-1)\int|\varphi'|^2/4)$ para la varianza 2. Las partes puente de cada segmento conservan su ley. Si $Z_0$ es el primer máximo original, la probabilidad de que la celda albergue un casi máximo es a lo sumo $C_{p,C_0}\mathbb P(Z_0\in I^+)^{1-1/p}$. La suma sobre celdas da $C_{p,C_0}(1+L/\rho)^{1/p}$ por solapamiento acotado. Cada celda se ve desde un conjunto de $z$ de longitud $\le\rho+2q\le3\rho$. Dividiendo por la longitud del intervalo de $a$ se obtiene (Lugar), con la constante correspondiente. Esto permite puntos aislados, empates y oscilaciones arbitrarias de la barrera.

El evento de la primera barrera es creciente en las ramas de $\beta(y)-\beta(x)$, el de la segunda es decreciente. Para cada lista finita las ramas son sumas de incrementos independientes orientados hacia afuera. La desigualdad de correlación de signos opuestos se deduce en una coordenada comparando dos copias independientes y luego por inducción en el número de coordenadas. Para el continuo, elegir maximizadores de $f_a$ y $-g_b$ en celdas cerradas de mallas cada vez más finas, omitiendo celdas con máximo inactivo. En cualquier punto activo, los maximizadores de las celdas que lo contienen aproximan su posición y dominan el valor de su barrera. La continuidad browniana basta para pasar a la unión numerable de listas. Una malla de evaluaciones racionales de la barrera por sí sola podría perder una espiga. Promediando el producto de probabilidades en $a,b$ independientes queda $C_p\alpha^4(1+L/\alpha^2)^{2/p}$.

Para formas aleatorias con hipógrafos cerrados medibles, los tests son medibles. Por ejemplo, $\sup_{I-a} f\ge w$ equivale a distancia cero entre el hipógrafo y el segmento compacto $(I-a)\times\{w\}$. El ínfimo de las distancias se toma en una parametrización racional densa del segmento. La misma justificación vale con la gráfica continua de $h$ sobre un compacto para comparar $f$ con $h$. Los máximos y el primer punto de máximo se recuperan mediante restricciones a intervalos cerrados. Así se puede primero fijar ambas formas, aun dependientes entre sí, siempre que sean conjuntamente independientes de la entrada, de la losa y de los cuatro sorteos.

**Prueba adversarial.** Si ambas barreras son sendas espigas de altura cero en el origen y se impone $a=b$ uniforme en $[0,1]$, para $x$ interior ambos eventos de B §2 se producen cuando $a\in[x,x+2q]$ y $|\beta(a)-\beta(x)|\le C_0\alpha$. Su probabilidad para $C_0=4$ es $(2+o(1))q$. La cota (Opuestos) con $p=100$ sería $O(r^{1.920796})$, imposible frente a $q=r^{0.99}$. Con los dos desplazamientos independientes exigidos, las dos espigas deben caer en el intervalo, de probabilidad $O(q^2)$, compatible con la cota. Esto refuta una extensión de (Opuestos) a traslaciones comunes, sin afectar el enunciado de B ni probar que falle la conclusión final en ese régimen.

**Oscilación y malla (B 92–101).** Las dos alturas por separado tienen incrementos brownianos bajo la ley normalizada. En cada par de celdas se les exige oscilación individual $\le\alpha/4$. En los extremos se exige diferencia de alturas $\le\alpha/2$ por los momentos uniformes de la corriente a escala $\sqrt r$. De ahí la oscilación conjunta $\le\alpha$. Las excepciones cuestan menos que cualquier potencia de $r$, pues $\alpha/\sqrt q=r^{-0.0099}$ y $\alpha/\sqrt r=r^{-0.0149}$, con una unión polinómica. En subintervalos de largo $\le r^{10}$ se exige oscilación individual $\le r^3$ con la misma clase de error. Se usan las alturas verdaderas en estas estimaciones.

Usar el extremo izquierdo contra el supremo o ínfimo exacto de la barrera en cada subintervalo cerrado cambia los umbrales **globales** $\inf(h-f_a)$ para $u$ y $\sup(h'-g_b)$ para $v$ a lo sumo en $r^3$. En particular las espigas sobre bordes compartidos siguen comprobándose. Integrar en $u,v$ independientes cuesta $C_*r^3$ en total. Una unión de errores de tamaño $r^3$ por subintervalo no serviría.

**Seguridad (B 103–127).** Al entrar a cada celda la prueba no leída en ella ya está certificada, inicialmente por vacío. Si la prueba del otro tipo en la celda siguiente es segura desde la altura actual, se lee la celda presente y se certifica aquélla para la siguiente. Si falla esa seguridad, se cambia de tipo omitiendo la celda sólo cuando el actual es seguro en ambas. El margen $2\alpha$ cubre la oscilación conjunta. La última celda tiene sucesora vacía. Esto excluye aceptación falsa en la malla sobre el evento bueno.

Un rechazo adicional, siendo verdaderas las dos pruebas continuas y las de malla, exige una falta de seguridad de cada tipo en $J=[x,x+2q]$. Para $z_j$ la altura observada, $z_j\le\sup_J F+2\alpha$ y $z_j\ge\inf_J G-2\alpha$, con extremos de barrera finitos. Como $|h(x)-z_j|\le\alpha$, la verdad continua y la oscilación conjunta en los extremos de barrera dan
$$
 \begin{aligned}
 h(x)-\sup_J f_a-3\alpha&\le u\le h(x)-\sup_J f_a+\alpha,\\
 h(x)-\inf_J g_b-\alpha&\le v\le h(x)-\inf_J g_b+3\alpha .
 \end{aligned}
$$
Además $h(y)\ge f_a(y)+u$ y $h(y)\le g_b(y)+v+\alpha$ en los soportes. Restar $h(x)$ da los dos eventos opuestos con $C_0=4$. Estas condiciones necesarias ya sólo involucran la entrada y los desplazamientos. No se condiciona al historial que llevó a la celda ni al evento bueno. Integrar las dos longitudes verticales $4\alpha$ y aplicar (Opuestos) cuesta $C_p\alpha^6(1+L/\alpha^2)^{2/p}$ por celda bajo la ley normalizada.

**Balance (B 129–134).** Por la comparación de los algoritmos, la suma de sus dos errores, la unión sobre $N$ celdas y la restitución de la masa $2M$, el costo medio entre las dos integrales recortadas es, para cualquier $k$ fijo,
$$
 C_{p,*} M\big[r^3+N\alpha^6(1+L/\alpha^2)^{2/p}\big]+C_{k,*}r^k.
$$
Se sube el orden de las excepciones antes de multiplicar por $M$. Con $p=100$, los exponentes de los dos términos explícitos son $2.98$ y
$$
 6(0.4851)-1-0.02-2(0.01+0.9702)/100
 =1.870996>9/5.
$$
Así se obtiene (Barreras) con $r^{9/5}=d^{6/5}$, uniformemente en las formas recortadas. Los intervalos de traslación deben tener longitudes fijas positivas para mantener estas constantes.

## 4. Del paso con formas aleatorias a los extremos deterministas

**Orientación y composición (D 61–97).** Se distingue $K_t$ con la medida $\mu$ completa de la versión restringida de B. Integrar en $z$ para $h=z+\beta$ da la esperanza de la parte positiva de la diferencia entre el umbral superior $\inf_y(g(y)-P_t\beta(y))$ y el inferior $\sup_x(f(x)-\beta(x))$. Para soportes finitos ambos umbrales tienen momentos por D 39–59. Por (Adj),
$$
 -R_t(-k)(x)\ge F(x)\ \forall x
 \quad\Longleftrightarrow\quad
 k(y)\ge\sup_x(F(x)+R_t(y;x))\ \forall y .
$$
Así $K_t(R;F,G)=\mathbb E\mu\{R_t^\top F\le k\le G\}$. Además $P_t h\le G$ equivale a $h\le-P_t^\top(-G)$. La primera identidad requiere (Adj) para perfiles con altura absoluta. La segunda es puramente algebraica.

Definir $J(s)=\mathbb E\mu\{R_s^\top f\le h\le-A_{T-s}^\top(-g)\}$. Entonces $J(0)=K_T(A;f,g)$ y $J(T)=K_T(R;f,g)$. Para $0\le s\le T-d$, tomar formas exteriores independientes
$$
 F=R_s^\top f,\qquad G=-A_{T-s-d}^\top(-g).
$$
La composición traspuesta aplica primero la porción final. En $J(s)$ la porción inicial de longitud $d$ de $A$ actúa en la barrera superior mediante $-A_d^\top(-G)$. En $J(s+d)$ la de $R$ actúa en la inferior mediante $R_d^\top F$. Por independencia de los incrementos temporales y de las dos leyes, se pueden usar copias de las losas independientes de las formas y de $h$. Las identidades anteriores dan
$$
 J(s)-J(s+d)=
 \mathbb E_{F,G}\big[K_d(A;F,G)-K_d(R;F,G)\big].
$$
La convención de identidad a duración cero permite $s=0$ y $s=T-d$.

**Aleatoriedad exterior y recorte (D 99–109).** Para cada cuádrupla fija de desplazamientos, estacionariedad espacial y conmutación con constantes dan a las formas exteriores la ley conjunta de $F_*(x)=F(x-a)+u,\ G_*(x)=G(x-b)+v$. Se usa la independencia de los campos exteriores para poder trasladarlos por separado. Es una igualdad de leyes para cada cuádrupla, suficiente para integrar después del valor absoluto por Jensen y Tonelli. Se pueden elegir primero las formas aleatorias y sortear las traslaciones después. El recorte se efectúa en las coordenadas **anteriores** a esas traslaciones.

En cada forma se conserva un punto de su soporte inicial, fijo antes de trasladar, por ejemplo $x_1$ para $f$ e $y_1$ para $g$. Por la diagonal de (Global), $F_*(x_1+a)\ge-Z$ y $G_*(y_1+b)\le Z$ incluso a duración cero. En todo el eje
$$
 F_*(x),\ -G_*(x)\le
 Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2 .
$$
Aquí $C$ depende sólo de las posiciones y traslaciones acotadas y $Z$ incluye también las alturas. La misma estimación vale a duración cero aumentando $Z$. Los dos puntos conservados obligan a $|z|\le Z$ para que las dos restricciones se cumplan, aun con recorte espacial, por las cotas de $\beta$ y $P_d\beta$ en esos puntos. Esto asegura también la finitud de $J(s)$ usando $h$ en ambos puntos.

Agrupar todos los controles en $Z$ independiente de $z$. Si $Z\le L^{1/2}$, en las posiciones omitidas $|x|\ge L/2-C$ la pérdida cuadrática domina uniformemente $C L^{1/2}(1+|x|)^{3/4}$ para $L$ grande. Además $|h(x_0)|\le C L^{5/4}\le M$. En ese evento los indicadores completos y recortados coinciden en todo $z$. En la excepción su discrepancia integrada es a lo sumo $2Z$. Por tanto el costo esperado por término es
$$
 2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]
 \le 2\mathbb E Z^m L^{-(m-1)/2}
 =O_m(r^{(m-1)/200}).
$$
Hay momentos arbitrarios, uniformes a cada $s$ por separado, sin suponer acotada una realización común para todos los tiempos. Tras el recorte, ambas formas son semicontinuas en el sentido requerido, con al menos un punto finito. Para $s=0$ o $T-s-d=0$ se conservan las espigas. No aparece coste adicional por su regularización.

**Suma y eliminación del promedio (D 109–118).** Aplicar Jensen en las formas exteriores, los dos errores de recorte y (Barreras) condicionalmente a las formas da la desigualdad del dictamen. Para $d=T/m$ con $m$ entero suficientemente grande,
$$
 \mathbb E_*|K_T(A;f_*,g_*)-K_T(R;f_*,g_*)|
 \le m C d^{6/5}=C T d^{1/5}\longrightarrow0 .
$$
El miembro izquierdo no cambia con la partición. Para una realización, en la fórmula de longitud los dos umbrales extremos son un máximo y un mínimo finitos de evaluaciones continuas en $x_i+a$ e $y_j+b$ más constantes. En compactos de desplazamientos se dominan por supremos integrables de $\beta$ y $P_T\beta$ en compactos. Por convergencia dominada ambos $K_T$ son continuos en los cuatro parámetros. Con intervalos que contengan 0 en su interior se obtiene la igualdad en cero. No se usa ninguna cota por losa con traslaciones deterministas.

## 5. De pruebas integradas a entradas de soporte finito

En D 120–135, fijar primero $T$ y una prueba superior $g$ en puntos racionales con niveles racionales. La medida con densidad $\mathbb P(P_T h\le g)$ frente a $\mu$ es finita en $A_n=\{h(0)\ge-n\}$ por la fórmula de longitud con una espiga inferior. Las intersecciones de $A_n$ con cilindros finitos de cotas inferiores racionales en puntos racionales se comparan por la identidad ya probada, combinando puntos repetidos por máximos. Incluyen $A_n$, son estables por intersección y generan la traza boreliana. Por unicidad de medidas finitas y luego $A_n\uparrow C(\mathbb R)$, las dos densidades coinciden $\mu$-casi por doquier. La familia de $g$ es numerable y determina las leyes de salidas continuas. Se obtiene un mismo conjunto de medida plena para esas pruebas a $T$ fijo.

En el espacio $\mathcal C_*$ de D 124–129 la norma es la uniforme ponderada por $(1+|x|)^{-1}$. Dividir por $1+|x|$ identifica el espacio con $C_0(\mathbb R)$, separable, y los abiertos son medibles por evaluaciones racionales. $\mu$ está concentrada allí por crecimiento sublineal. Para una bola de centro $h_*$ y radio $\eta$, elegir $D$ grande con $|h_*(x)|\le\eta(1+|x|)/8$ fuera de $[-D,D]$. La aproximación uniforme dentro con error $<\eta/8$ tiene masa positiva, usando una traslación vertical en un intervalo y el soporte browniano en compacto. Este último se ve aproximando el perfil por una poligonal, exigiendo incrementos en intervalos abiertos y puentes pequeños en cada segmento. Los incrementos exteriores son independientes de esos datos y tienen probabilidad tendiente a uno de quedar bajo $\eta(1+|x|)/4$ en módulo a partir de los extremos, por el máximo browniano diádico. Las cotas dan distancia ponderada $<\eta$. Por tanto el conjunto de igualdad de leyes es denso.

Para cada núcleo con (Global), sobre una bola de entradas y un compacto de destinos se puede maximizar en un compacto común de orígenes. Se compara la cola cuadrática con la cota lineal de las entradas y el valor inferior uniforme obtenido en el origen cero. El supremo es entonces continuo en la norma ponderada hacia $C_{\rm loc}$. La continuidad débil de la ley de salida prolonga la igualdad a toda entrada de $\mathcal C_*$. Para una lista finita $x_i$ de alturas $f_i$ se toman
$$
 h_m(x)=\max\{-m,\ \max_i(f_i-m|x-x_i|)\}.
$$
Son continuas acotadas y decrecen a la entrada singular. Para destinos en un compacto, $h_1$ da la cota superior común y $f_1+P_T(x_1;y)$ una inferior. Los maximizadores quedan en un compacto fijo. A destino fijo, extraer una subsucesión convergente de maximizadores, comparar con cada $h_j$ fijo y después hacer $j\to\infty$ identifica el límite decreciente con $\max_i(f_i+P_T(x_i;y))$. La convergencia es incluso uniforme en cada compacto de destinos por monotonía y continuidad del límite. Pasar a las leyes da (Transicion).

**Conclusión de la búsqueda de fallos.** No encontré una implicación inválida dentro de las tres fuentes hasta D 135 bajo las hipótesis expresas. Las restricciones de prefijo se pagan como medidas sin normalizar. El control de los contactos exige el promedio horizontal independiente y el promedio vertical precede a toda eliminación de la malla. El ahorro sobre orden $d$ sobrevive al recorte y al telescopio. El resultado sigue condicionado, en particular, a la localización con igualdad salvo excepción de (Tubos), a la media con deriva de (Est) y a la identidad de pares de perfiles (Adj).
