# Dictamen independiente sobre el hueco browniano y la sustitución de losas

Segunda lectura independiente por el agente oponer_hueco, 15 de diciembre de 2026. La tabla final fija las versiones y la numeración de líneas. Las etiquetas 70–72 corresponden al texto de la prueba.

**Fallo favorable sobre N286.** Verifiqué el lema para barreras semicontinuas superiores con espigas aisladas y su aplicación a (Lugar), (Costo) y (Losa) en las dos orientaciones. No encontré una objeción sustantiva pendiente a esas implicaciones. La aplicación presupone las hipótesis de 70, líneas 5–32. La obtención de esas hipótesis para cada campo es otro tramo de la prueba. El ahorro de orden en la comparación de dos campos límite no da una tasa de aproximación al paisaje por los campos microscópicos.

Las secciones 1–3 documentan la revisión. Desde la sección 4 propongo **refinamientos candidatos**, derivados aquí y a separar del dictamen sobre N286 hasta recibir otra lectura.

## 1. El incremento libre y el recuento de puntos

En N286, líneas 7–28, condiciono de entrada en la forma $f$ independiente de $B$. Supongo primero que el soporte efectivo está contenido en un compacto determinista. Escribo $M=\max(f+B)$, $E_u=\{f+B\ge M-u\}$ y $P=P_R$ para el número máximo de puntos de $E_u$ a distancias mutuas al menos $R$. Son finitos y $E_u$ es compacto no vacío. Para medir un evento de existencia de una lista, en un compacto de posiciones impongo las separaciones por desigualdades cerradas y las cotas inferiores de nivel por un nivel racional fijo. La condición de existencia queda cerrada en el hipógrafo de $f$ y el camino continuo con la topología local uniforme. En efecto se extrae una subsucesión convergente de cada lista y se pasa al límite en los puntos de hipógrafo de altura igual al nivel requerido menos el camino. Se recuperan niveles variables por aproximación desde abajo y compacidad, o comparando el máximo del mínimo en la lista con $M-u$. El mismo argumento vale para una ventana móvil mediante sus extremos. Se pueden tomar uniones numerables en los radios enteros. Esto evita perder puntos expuestos que no se ven sobre los racionales.

**Qué se protege al cambiar el parámetro.** En las líneas 32–54 habría un problema al fijar posiciones absolutas de los dos lados, especialmente si el ancla original cae en $[b,c]$. Al fijar sólo incrementos de cada lado y el puente centrado del hueco, todas esas observaciones son gaussianas ortogonales a $B(c)-B(b)$. Tras restar $B(b)$ la parte libre es $t\psi$ con $0\le\psi\le1$, $\psi=0$ en $(-\infty,b]$ y $\psi=1$ en $[c,\infty)$. Denoto por $M(t)$ el máximo reanclado. Para $t'\ge t$,
$$
 0\le M(t')-M(t)\le t'-t,\qquad
 E_u(t)\cap[c,\infty)\subset E_u(t').
$$
Para $t'\le t$ sobrevive toda la parte en $(-\infty,b]$. Así sobreviven simultáneamente la cantidad de puntos separados del lado adecuado y un testigo de contacto en $K=[a,d]$, aunque pertenezcan a listas diferentes. No hace falta conservar el rango de ninguno ni comparar $P(t')$ por arriba.

El contacto doble implica que ambos máximos locales de $H_0$ sean finitos y que $t$ esté en un intervalo de longitud $2u$, porque ambos máximos trasladados se hallan en $[M(t)-u,M(t)]$. Es condición necesaria aunque aparezca un máximo mayor dentro del puente. Con $\lambda$ la normal de desviación $\sigma\sqrt{c-b}$ y $A$ como en la línea 45, para cada $t\in A$ vale
$$
 P(t)^h\le 4^h \int P(t')^h
     \mathbf1_{\{E_u(t')\cap K\ne\varnothing\}}\,d\lambda(t').
$$
Se integra sobre $A$ pagando a lo sumo $2u/(\sigma\sqrt{2\pi(c-b)})$ y se quita el condicionamiento. Para $h=0$ basta el contacto doble. Los extremos cerrados $b,c$ sí están protegidos. Un contraejemplo a reemplazar la independencia de la forma por adaptación arbitraria sería $f=-B$ en un intervalo y $-\infty$ fuera, pues entonces todo el intervalo maximiza con $u=0$.

**Escalas y extremos de las celdas.** En las líneas 59–79, a escala $s=2^jR$ las celdas de longitud $s/8$ cuyos índices difieren entre 7 y 17 tienen hueco al menos $6s/8$ y envolvente $K$ de longitud a lo sumo $18s/8$. La elección por partes enteras para dos puntos a distancia en $[s,2s)$ basta aun en extremos de celdas. Por cada salto de índice fijo las envolventes forman una familia de trasladadas con paso $s/8$. Una bola de radio $R\le s$ corta a lo sumo $1+8(2R+18s/8)/s\le35$ de ellas. Se suman las once posibilidades. Toda lista de cardinalidad máxima cubre $E_u$ mediante tales bolas pues se podría agregar cualquier punto no cubierto.

En la lista creciente de $P\ge12$ puntos los índices desde $\lceil P/3\rceil$ hasta $\lfloor2P/3\rfloor$ dan al menos $P/3-1\ge P/4$ saltos. Cada uno deja por lo menos $P/4$ puntos de la lista en cada exterior. A una escala dada un salto de $I$ a $J$ deja todos los puntos posteriores estrictamente a la derecha de $I$, así que esa pareja no puede repetirse en ningún salto posterior. La selección sólo demuestra una desigualdad puntual de indicadores. Por Tonelli y la transferencia,
$$
 \mathbb E P^p\le 12^p+
 C 4^p \frac{u}{\sigma\sqrt R}\sum_{j\ge0}2^{-j/2}\mathbb E P^p .
$$
Se absorbe para $R\ge C'_p u^2/\sigma^2$, ya que el compacto inicial da finitud previa. A escala menor se pagan a lo sumo $1+2C'_p u^2/(\sigma^2R)$ puntos por bola de la escala mayor. Para el diámetro se usa una sola pareja de testigos y la transferencia sin fracciones, lo que cuesta $Cu\mathbb E P/(\sigma\sqrt R)$. Si $u^2>\sigma^2 R$ basta la cota trivial. Dos espigas distantes $R$ e iguales en altura dan exactamente $\mathbb P(|N(0,1)|\le u/(\sigma\sqrt R))$. Por último las bolas de radio $2b$ sobre un empaquetamiento a escala $b$ cubren el entorno de radio $b$. Todo pasa a formas independientes aleatorias por condicionamiento, y a $f+B\to-\infty$ por restricción y Fatou para cada $u$ fijo.

En N286, líneas 134–138, la distancia uniforme se debe leer sobre **todo el dominio activo original**, con valor prohibitivo al exterior. En esas condiciones $|\widetilde M-M|\le\delta$ y $\widetilde E_b\subset E_{b+2\delta}$ simultáneamente para todos los criterios perturbados. Se aplica una sola cota al conjunto original sin seleccionar las perturbaciones mediblemente. Si se pudiera suprimir el ganador original y controlar sólo los puntos sobrevivientes, bastarían dos espigas para invalidar la inclusión.

## 2. Contactos de ambas orientaciones y errores de la lectura

En 71, líneas 9–38, el corte se hace sobre el primer perfil observado. El cambio de nivel tiene jacobiano absoluto uno tanto para $z\mapsto z+\beta(x_0)$ como para $z\mapsto-z-Y(x_0)$. Por ello $w$ es uniforme e independiente del resto bajo la ley recortada y normalizada. Ambas leyes de incrementos del primer perfil son brownianas, de varianza 2 por unidad. La diferencia del segundo menos el primero en ambos casos es $Y-\beta$. Esta simetría no requiere reversibilidad previa.

En N286, líneas 83–96, al trasladar a $z=x-a$ la condición de 71, líneas 42–47, implica
$$
 \max(f-\beta)\le\sup_{J_z}f-\beta(z)+4\alpha,\qquad
 J_z=[z,z+2q].
$$
Se usa estacionariedad de incrementos. En un máximo de $f$ sobre $J_z$ la pérdida es a lo sumo $5\alpha$ si el módulo de los incrementos desde $z$ allí no supera $\alpha$. El costo de excepción es $C\exp(-c\alpha^2/q)$ para cada $z$ determinista por reflexión en los dos signos. La longitud de los $z$ con $J_z$ tocando $E_{5\alpha}$ está acotada por la del entorno de radio $2q$, de esperanza $O(\alpha^2)$ si $q\le\alpha^2$. Se divide por la longitud del intervalo de $a$, fija y positiva. La versión opuesta usa $-g$ y $-\beta$.

La multiplicación de las dos cotas sólo procede vía la asociación de 71, línea 61, a traslaciones horizontales fijas. En cada rama se ordenan los puntos por distancia a $x$ y se toman los incrementos sucesivos orientados en ese orden, con signo hacia la izquierda en la rama izquierda. Son variables independientes. Las condiciones son creciente y decreciente en esas mismas coordenadas. La desigualdad se prueba en una coordenada por el producto de diferencias contra una copia independiente y luego por inducción. Para pasar a todo el soporte se prueban las desigualdades en máximos deterministas de $f_a$ y de $-g_b$ en intervalos cerrados de una sucesión de mallas, omitiendo los inactivos. Para cualquier punto activo los máximos en las celdas que lo contienen tienen valores al menos tan grandes como el suyo y sus posiciones tienden al punto. Basta la continuidad del camino. Se promedian al final $a,b$ independientes. Todo esto se hace a formas fijas y admite formas correlacionadas entre sí, independientes de las traslaciones y del experimento central.

**Insumo de ley conjunta.** Verifiqué la conexión con 70, líneas 44–136, bajo sus hipótesis. La suma de los momentos de (Par) con pesos $(1+|i|+|j|)^{-p/4}$ converge para $p>8$. Junto con el crecimiento browniano esto da todos los órdenes de control del radio de salida aun con deriva truncada de Lipschitz 2. Para la serie de inclinaciones se pueden identificar coeficientes en cero con un recorte común de longitudes comparables, pues los errores rápidos absorben cada polinomio de esas longitudes. En la diagonal de inclinación real la derivada se calcula bajo la ley ya inclinada. Allí la suma de los dos incrementos menos $4Lu$ es centrada normal de varianza $4L$, por lo que cualquier derivada fija del peso dividida por éste tiene normas polinómicas uniformes. El recorte a radio $L$ funciona con las dos derivas truncadas y con la completa. Se obtiene $\partial_z H(u,u;0)=u^2$ a cada grado, sin afirmar que exista una transformada analítica de la corriente.

El producto de los factores del cambio de deriva en los extremos de uno y dos intervalos da $F(0,p)F(p,0)=1$ y $F(0,p)F(p,q)F(q,0)=1$. La factorización usa (Tubos) en la lista completa, con trozos disjuntos de incrementos y el resto de las inclinaciones normalizado. Por tanto $F(p,q)=J(p)/J(q)$ y $J'/J=u^2$ en la diagonal. En los dos huecos exteriores de un segmento, los extremos aportan $F(0,u)F(w,0)=\exp((-u^3+w^3)/3)$. El centro aporta la serie de $(U,V)$ normalizada por $\exp(-L(u^2+w^2))$ contra el test de los incrementos de salida. El signo se invierte al despejar la serie central. Aquí $L$ es la longitud corta de 70, distinta del radio espacial de 71. Ninguna potencia de la longitud del segmento observado interviene, porque su test está acotado y los datos coinciden exactamente fuera de la excepción de la lista. En (TV) se fija $L=\sqrt Q$, se localizan los centros y se agregan las dos extensiones independientes de longitud $Q-L$. La convolución en ambas coordenadas tiene derivadas de orden $k$ de norma integral $O_k(Q^{-k/2})$. El resto de Taylor de orden $m-1$ paga $O_m(Q^{-m/2}L^{m/2})=O_m(Q^{-m/4})$. Los términos inferiores se controlan por (Huecos) y los momentos de la ley unitaria elegida en una de las dos leyes. Esta comparación admite proyecciones y tests borelianos de módulo uno.

**Lectura adaptativa.** En 71, líneas 69–92, al comienzo de una visita a la columna con $Y$ y con su final fijado, se aplica (TV) a la entrada, los incrementos interiores y la salida de esa visita. En el sentido inverso se cambian los tres signos y los roles de entrada y salida entre columnas. De ahí que el paso de $h$ a $h'$ siempre lleve $\rho$ y el regreso $\check\rho$. Al empezar en $Y$ se omite el primer escalar, al terminar en él se omite el último, y se admite inicio igual al final de la visita. Para un itinerario fijado los incrementos del prefijo, de la visita y de la continuación están en intervalos de interiores disjuntos. Los centros usados en grupos distintos se separan por al menos $2q>2\ell D$. Se descartan los centros no consultados. Se puede restringir cada ley a las decisiones de ese final sin dividir por su probabilidad. Una sola lista localizada hace que la suma de estas restricciones sea de masa uno para cada prefijo numérico. Esto justifica comparar núcleos sucesivos y pagar a lo sumo $2(N+1)$ finales por inicio y $N+2$ pasos, sin multiplicar por el número de itinerarios. En la columna inversa se sustituye también $Y(x_0)$ conservando $w$.

**Costo.** En 71, líneas 96–126, las buenas oscilaciones mantienen por inducción la prueba de la otra columna certificada al llegar a cada celda. Si la prueba de malla y la continua son verdaderas, sólo se puede rechazar por falta de las dos seguridades en un par de celdas consecutivas. Las líneas 108–119 dan dos condiciones opuestas en $x=x_j$ y dos intervalos de longitud $4\alpha$ para $u,v$ a $h,a,b$ fijos. En particular los dos extremos de las barreras que allí se usan son finitos. Se eliminan todas las decisiones anteriores. El costo por celda para traslaciones en cuatro intervalos fijos es $O(\alpha^6)$, incluidas las dos verticales. En el paso entre malla y continuo sólo se pagan los dos umbrales globales a distancia $\ell^3$ cada uno. Con $N=O(\ell^{-1})$, $M=\ell^{-0.02}$ y $\alpha=\ell^{0.4851}$ se obtiene
$$
 M(\ell^3+N\alpha^6)=O(\ell^{2.98}+\ell^{1.8906}).
$$
Los errores de (Lectura) y de las excepciones de oscilación pueden elegirse de orden arbitrario antes de multiplicarlos por $2M$.

## 3. La suma completa y la identificación

Para N286, líneas 99–130, tomemos $0<\epsilon<1/3$, $0<\eta<\min(1/100,3\epsilon/22)$ y usemos las escalas allí definidas. Al retocar potencias, $N=O(\ell^{-1})$, $H=O(\ell^{-10-\eta})$, $D=\ell^{-\eta/2}/8$ y
$$
 \frac{\alpha}{\sqrt q}=\ell^{-\eta(1-\eta)},\qquad
 \frac{\alpha}{\sqrt\ell}=\ell^{-3\eta/2+\eta^2}.
$$
Los errores de (Lectura) son $O_j(\ell^{-10-\eta+j\eta/2}+\ell^{-12-\eta+j\eta})$. Se elige $j$ después de $\eta$. Se decide también después de $\eta$ el orden de momentos en la unión sobre las oscilaciones. Para la masa completa se multiplica el error de ley normalizada por $2M=2\ell^{-2\eta}$. Las dos potencias de la malla y de los rechazos son $3-2\eta$ y $6(1-\eta)(1/2-\eta)-1-2\eta=2-11\eta+6\eta^2$ en $\ell$, ambas mayores que $2-3\epsilon/2$. Por $\ell=d^{2/3}$ esto da el primer renglón de (Losa-hueco).

En 72, líneas 3–32, invertir el test con $k=-z-\beta$ da exactamente $k\ge P_d^\top F$ y $k\le G$, con la medida vertical completa. La orientación directa da $h\ge F$ y $h\le-P_d^\top(-G)$. Al componer, en cada acción traspuesta actúa primero el tramo final. Así en el paso de $s$ a $s+d$ las formas $R_s^\top f$ y $-A_{T-s-d}^\top(-g)$ quedan exteriores e independientes de la entrada y de la losa de duración $d$. Para listas fijas la ley a traslaciones fijas se obtiene trasladando las formas sin desplazar por estacionariedad e independencia de los tramos exteriores. Esto autoriza en la esperanza el recorte espacial antes de trasladar.

Revisé los extremos $s=0,T-d$ en 72, líneas 34–57. Cada forma tiene un competidor diagonal en una posición de la lista con cota inferior $-Z$ para la altura activa de $F$ o de $-G$. Para duración cero se usa la propia lista. Incluso tras recortar en espacio esos dos comparadores fuerzan $|z|\le Z$ aumentando el control independiente de $z$. Con $Z\le L^{1/2}$ las barreras omitidas son irrelevantes por el dominio de la parábola sobre $CL^{1/2}(1+|x|)^{3/4}$ para $|x|\ge L/2-C$, y $|h(x_0)|\le C L^{5/4}<M$. El costo en masa de la excepción es $\le2\mathbb E Z^m\,\ell^{\eta(m-1)/2}$ para $m>1$, con momentos uniformes en cada elección del tiempo. Se elige $m$ suficientemente grande para que esta potencia supere $2$. No interviene un supremo aleatorio sobre los tiempos.

Jensen para la diferencia de masas exteriores deja por paso $C_{\epsilon,T,f,g,*}d^{4/3-\epsilon}$ en media de las traslaciones fijas en ley. El telescopio con $d=T/n$ cuesta $C_{\epsilon,T,f,g,*}T d^{1/3-\epsilon}\to0$. No se selecciona una traslación distinta para cada paso. La continuidad en los cuatro parámetros en el **extremo** proviene de (Intervalo-nivel) y de los máximos de perfiles continuos sobre compactos con dominación integrable. Da igualdad en cero si se eligen intervalos con cero interior.

En 72, líneas 61–85, las secciones con $D_n$ de los rectángulos racionales son una clase generadora estable por intersecciones de masa finita para cada ley. Al comparar asimismo dos copias de una misma ley se obtiene (Adj) y por tanto igualdad de pares. Para las bolas de la norma con peso $1+|x|$, la masa es finita por el nivel en cero y positiva por aproximación poligonal más control independiente de las dos colas. El campo con (Global) actúa continuamente en tales bolas hacia la topología local uniforme. Las entradas $h_m$ de la línea 79 decrecen a la lista finita, con ganadores en compacto común para destinos en un compacto. Por eso se identifican las leyes de salida desde cualquier lista finita.

Contrasté las líneas 88–97 directamente con [Dauvergne y Zhang, versión 3, ecuaciones (2), (6) y teorema 1.3, pp. 2, 4 y 5](https://arxiv.org/pdf/2412.13032v3#page=5). Se usan todas las listas racionales finitas no vacías, los operadores a tiempos racionales y la identidad para tiempos iguales. (Global) confina la imagen al espacio requerido. La transición identifica cada marginal para una lista completa, la independencia temporal conjunta cubre los intervalos disjuntos, la composición da la comparación incluso con tiempo intermedio igual al inicial y la variación por constantes es exacta. El teorema identifica en un mismo paisaje los operadores. Las espigas unitarias de altura cero recuperan entonces el campo en un conjunto numerable denso y basta continuidad. Esta verificación supone el paisaje como ley de referencia con las propiedades de 70.

## 4. Propuesta de mejora del control de contactos

Con la notación de 71, para cualquier $q>0$, $\alpha\ge0$ y forma $f$ de N286, escribamos $p_f(z)=\mathbb P(E_z(f,0))$. Propongo las cotas simultáneas
$$
 \int_{\mathbb R}p_f(z)\,dz\le C(\alpha^2+q),
 \qquad
 \sup_{x_*\in\mathbb R}\sum_{j\in\mathbb Z}p_f(x_*+jq)
      \le C(1+\alpha^2/q).
 \tag{Integral y suma}
$$
Las constantes son universales en varianza dos. Se admite $f-\beta\to-\infty$ casi seguramente en los infinitos. El supremo es exterior. La condición opuesta cumple las mismas cotas con $-g$ en lugar de $f$.

**Prueba propuesta.** Fijado $z$ se reancla en $z$ y se fijan por separado los incrementos exteriores a $J_z=[z,z+2q]$. El camino completo en $J_z$ desde el extremo izquierdo sigue siendo browniano independiente de ellos. Sea $V$ su máximo absoluto en unidades $\sqrt q$. En la franja $m\le V<m+1$, $m\ge0$ entero, la probabilidad condicional está acotada por $C e^{-cm^2}$. Si además se cumple $E_z(f,0)$, todo reemplazo del camino interior por otro con $\widetilde V\le1$, conservando los incrementos de cada exterior, cambia el perfil reanclado en norma uniforme a lo sumo $(m+2)\sqrt q$. En el exterior derecho se desplaza una constante igual al cambio de valor final. Escribiendo $S=\sup_{J_z} f$, se obtiene
$$
 \sup_{\mathbb R}(f-\widetilde\beta)
      \le S+4\alpha+(m+2)\sqrt q,\qquad
 \max_{J_z}(f-\widetilde\beta)\ge S-\sqrt q .
$$
Con $u_m=4\alpha+(m+3)\sqrt q$ esto implica un contacto de $J_z$ con $\widetilde E_{u_m}$. Aquí $\widetilde\beta$ también está anclado en $z$.

Para explicitar la comparación, dados los exteriores tomemos dos copias independientes del camino interior. Intersectamos el suceso original en la franja $m$ de la primera copia con $\{\widetilde V\le1\}$ de la segunda. El costo multiplicativo de esta última exigencia es una constante positiva universal por escala y soporte del browniano. La intersección está contenida en la franja de la primera y el contacto ampliado de la segunda. Por independencia condicional y luego integración,
$$
 p_f(z)\le C\sum_{m\ge0}e^{-cm^2}
     \mathbb P\{J_z\cap E_{u_m}\ne\varnothing\}.
$$
Al integrar en $z$ se aplica (Entorno) a radio $2q$ para cada $m$. En la suma sobre la progresión, cada bola de radio $q$ de un cubrimiento por $P_q$ centros puede cortar a lo sumo cinco ventanas de la progresión. Se usa (Empaquetamiento) a orden uno con tolerancia $u_m$. Sumar en $m$ prueba las dos fórmulas. Este reemplazo evita integrar una probabilidad de excepción constante sobre un dominio infinito.

## 5. Dos traslaciones relativas bastan para comparar losas

En la notación de 71, dejemos **fija la primera barrera** $F=f$ y pongamos $G=g(\cdot-b)+v$. Sean $b,v$ independientes uniformes en intervalos de longitudes $s_x,s_z>0$ contenidos en un compacto fijo. Las longitudes pueden decrecer con $d$. Las formas pueden ser aleatorias como en 71, línea 38. Con las escalas ajustables de N286 propongo
$$
 \mathbb E_{b,v}|K_M^+(A_d;F,G)-K_M^-(R_d;F,G)|
 \ \le\ C\left(\ell^3+
    \frac{\alpha^2(\alpha^2+q)^2}{q\,s_x s_z}\right)
          +C_m\ell^m
 \tag{Relativas}
$$
para cualquier $m$ fijo. El lado izquierdo se evalúa a formas fijas. El umbral y las constantes pueden depender de $\eta$, los controles de 70 y del compacto de las traslaciones, sin dependencia adicional de $s_x,s_z$.

**Prueba propuesta.** En cada orientación se trabaja con $h=w+B_1$, $h'=w+B_2$ donde $(B_1,B_2)$ es independiente de $w$ y los incrementos de $B_1$ tienen ley browniana. El paso de la malla a la prueba continua, para $b,v$ fijos, desplaza a lo sumo $\ell^3$ cada extremo del intervalo global de $w$ en el evento de buenas oscilaciones. Al integrar en $dw$ recortado se pagan a lo sumo $2\ell^3$. La excepción y la comparación (Lectura) sí se multiplican por $2M$ y conservan costo de cualquier potencia.

Para cada rechazo por falta de seguridades bajo las condiciones verdaderas y buenas oscilaciones, fijemos su celda candidata $x=x_j$ y quitemos la historia. Las líneas 115–116 de 71 con $u=0$ dan, a $B_1,b$ fijos, para $S=\sup_{J_x} f$, $I=\inf_{J_x}g(\cdot-b)$,
$$
 S-B_1(x)-\alpha\le w\le S-B_1(x)+3\alpha,\qquad
 w+B_1(x)-I-\alpha\le v\le w+B_1(x)-I+3\alpha .
$$
La medida en $dw\,dv/s_z$ es a lo sumo $16\alpha^2/s_z$, también tras intersecar con el recorte y el intervalo permitido para $v$. Las condiciones opuestas restantes dependen de los incrementos de $B_1$ y de $b$. A $b$ fijo la asociación las acota en probabilidad por $p_f(x_j)p_{-g}(x_j-b)$. Promediando $b$ y sumando en $j$ resulta
$$
 \sum_j p_f(x_j)\frac1{s_x}\int p_{-g}(x_j-b)\,db
 \ \le\ \frac{C}{s_x}
       (1+\alpha^2/q)(\alpha^2+q)
$$
por (Integral y suma), donde basta integrar en el intervalo de $b$. El producto con el costo vertical y la suma de las dos orientaciones dan (Relativas). No se multiplica de nuevo por $2M$, ya incorporado al utilizar $dw$. La argumentación tolera una primera traslación horizontal y vertical cualquiera fija en un compacto, conservando el margen de celdas vacías.

Con $q=\ell^{1-\eta}$ y $\alpha=q^{1/2-\eta}$ el segundo costo es $O(\ell^{2-8\eta+6\eta^2}/(s_xs_z))$, en particular de exponente $1.9206$ para $\eta=0.01$. También se puede usar $\alpha=C_0\sqrt{q\log(1/\ell)}$. Para cada $m$ se elige $C_0$ fijo suficientemente grande según $m$ para la unión sobre los pares de celdas por reflexión. El cociente $\alpha/\sqrt\ell$ sigue creciendo al menos como $C_0\ell^{-\eta/2}$ y se eligen los momentos de las corrientes después de $\eta,m$. Así el segundo costo es
$$
 O\!\left(\frac{q^2\log^3(1/\ell)}{s_xs_z}\right).
$$

**Uso abreviado.** En 72 se traslada únicamente la segunda lista. La ley exterior de $G$ admite ese traslado por estacionariedad y equivariancia vertical, sin cambiar la primera. Los errores de los recortes de la sección 3 dependen del compacto que contiene los intervalos. Por tanto la comparación final en media de los dos parámetros cuesta, con $d=T/n$ y $m\ge4$,
$$
 C_{T,f,g}\!\left(d+
    \frac{d^{1/3-4\eta/3}\log^3(1/d)}{s_xs_z}\right).
$$
Con intervalos centrados en cero de longitudes $s_x=s_z=d^{1/8}$ y $0<\eta\le0.01$, el exponente del segundo sumando antes del logaritmo es $1/12-4\eta/3>0$. Las dos listas iniciales son finitas. En (Intervalo-nivel) la modificación de los dos extremos del telescopio por esos traslados cuesta en esperanza $C_{f,g}(\sqrt{s_x}+s_z)$ por la ley browniana de los incrementos de entrada y salida. Para $T>1$ se obtiene la misma ley de incrementos por composición en tramos de duración a lo sumo uno, reanclando la salida antes de cada tramo independiente. El telescopio da directamente la igualdad de masas sin traslaciones, de la que se sigue la identificación de la sección 3. También sirven dos intervalos fijos con cero interior.

Para una prueba mínima basta el caso $p=1$ del recuento de N286. Incluso se pueden omitir los reemplazos de la sección 4 si se mantienen $s_x,s_z$ fijos y $q,\alpha$ como en 71. Se aplica el argumento de la línea 89 de N286 en la suma finita y en la integral sobre el intervalo de $b$. En la suma el error adicional es $C N\exp(-c\alpha^2/q)$, menor que cualquier potencia. El recuento de cinco ventanas por bola y la estimación de la medida $dw\,dv/s_z$ siguen siendo suficientes. Sin traslación horizontal relativa y con dos espigas en el extremo izquierdo de una misma ventana la probabilidad de las condiciones de incrementos para esa ventana puede valer uno para ambas. Así no se puede suprimir ese promedio invocando una cota puntual uniforme en la forma.

## 6. Mejora propuesta para la dependencia en el orden de momento

La absorción directa de N286 usa un factor exponencial en $p$. Se puede reemplazar por un factor polinómico con un logaritmo. Para $p\ge2$ propongo
$$
 \|P_R\|_p\le Cp\left(1+p^3\log(2p)\frac{u^2}{\sigma^2 R}\right).
 \tag{Orden}
$$
En particular, para $a\ge1$,
$$
 \mathbb P\!\left\{P_R>a\left(1+\frac{u^2}{\sigma^2 R}\right)\right\}
 \le C\exp\!\left[-c\left(\frac{a}{\log(2+a)}\right)^{1/4}\right].
$$

**Prueba propuesta.** Supongamos $P\ge 8p$ y en la lista creciente usemos los saltos de rango $\lceil P/(2p)\rceil\le i\le\lfloor P/p\rfloor$. Hay al menos $P/(4p)$ de ellos. Modifiquemos el suceso $A(I,J)$ pidiendo contacto doble y al menos $P/(2p)$ puntos separados en el exterior izquierdo y $(1-1/p)P$ en el derecho. Cada salto elegido lo certifica y no se repiten parejas a escala fija.

En la transferencia escribamos $t$ en unidades de la desviación del incremento, con densidad $\varphi$ y distribución $\Phi$ normales estándar. Para cada $t$ en el nuevo suceso, integrar en una copia $t'$ da
$$
 \mathbb E_{t'}[P(t')^{p-1}\mathbf1_{\{E_u(t')\cap K\ne\varnothing\}}]
 \ge P(t)^{p-1}w_p(t),
 \qquad
 w_p(t)=(1-1/p)^{p-1}(1-\Phi(t))+(2p)^{1-p}\Phi(t).
$$
En efecto la primera fracción sobrevive si $t'\ge t$ y la segunda si $t'\le t$. Afirmo que $\sup_t\varphi(t)/w_p(t)\le C\sqrt{p\log(2p)}$. El coeficiente de $1-\Phi(t)$ es al menos $e^{-1}$, lo cual basta para $t\le0$. Hasta $2\sqrt{p\log(2p)}$ en la semirrecta positiva se usa $1-\Phi(t)\ge c\varphi(t)/(1+t)$ integrando desde $t$ hasta $t+(1+t)^{-1}$. Por encima de ese umbral basta $\varphi(t)\le C(2p)^{-2p}$ y $\Phi(t)\ge1/2$.

Integramos en $t$ con la razón anterior sobre un intervalo de longitud $2u/(\sigma\sqrt{c-b})$. La transferencia a exponente $p-1$ cuesta a lo sumo $C\sqrt{p\log(2p)}u/(\sigma\sqrt{c-b})$. Usando $4p$ veces la suma de los indicadores de parejas para acotar $P$ sobre $P\ge8p$ y repitiendo la suma geométrica se llega a
$$
 \mathbb E P^p\le(8p)^p+
 C p^{3/2}\sqrt{\log(2p)}\frac{u}{\sigma\sqrt R}\mathbb E P^p.
$$
Para $R\ge C' p^3\log(2p)u^2/\sigma^2$ se absorbe la mitad y queda $\|P_R\|_p\le 16p$. El cubrimiento de la sección 1 da (Orden) para todo $R$. Como allí se empieza con soporte acotado determinista y luego se extiende. La cola anunciada se obtiene por Markov con $p=c_0(a/\log(2+a))^{1/4}$ y $c_0$ pequeño, ampliando la constante para el rango en que $p<2$. Este refinamiento no interviene en la identificación.

## 7. Aplicación candidata a los orígenes discretos

Este apartado da una implicación adicional. Toma como insumos (Perfil) en 16, líneas 63–68, la tasa acotada Lipschitz sobre $[-1,1]$ de N245, líneas 5–19 y 98–114, y los controles (Momentos-E) y (Tramo) de 60, líneas 5–30 y 83–95, y 61, líneas 5–39. La variante sin potencia usa 53, líneas 4–19. Esos insumos no se vuelven a auditar aquí.

Sea el equilibrio ordinario de precio determinista $r$ en un compacto interior, independiente de los relojes de la losa $[0,T]$. Para una fila terminal determinista $j$, $T\ge1$, sean $n=\lfloor T^{2/3}\rfloor$, $i_0=j-\lfloor v'(r)T\rfloor$ y
$$
 \mathcal I_u=\left\{i\in\mathbb Z:
 h_i(0)+H_{0,T}(i,j)\ge
      \max_k(h_k(0)+H_{0,T}(k,j))-u\sqrt n\right\},\qquad u\ge0.
$$
Se usa el premio crudo, con $-\infty$ en filas sin acceso. Si la distancia acotada Lipschitz de los perfiles ordinarios en $[-1,1]$ es $\le Cm^{-\epsilon_1}$ a escala $m$ y $\chi$ tiene piso local positivo como en N245, propongo, para todo $0<a<\epsilon_1/2$,
$$
 \mathbb P\{\operatorname{diam}\mathcal I_u\ge Rn\}
 \le C_a\min\left\{1,\frac{u+n^{-a}}{\sqrt R}\right\},
 \qquad R>0.
 \tag{Orígenes próximos}
$$
La constante es uniforme en $j,T,r$ en el sentido exterior indicado. No se toma una fila elegida después de observar el campo. La ley es ordinaria, sin sesgar por un ganador o un contacto.

**Confinamiento.** Con $D_u=\sup_{i\in\mathcal I_u}|i-i_0|/n$, el argumento de 60, líneas 83–95, da explícitamente $\|D_u\|_p\le C_p(1+u)$ para todo $p\ge1$. En efecto con $x=|i-i_0|/n$ la puntuación centrada en unidades $\sqrt n$ está acotada por $Z(1+x)^{3/4}-c_0 x$ por la suma del control del perfil y (Tramo) en el eje del destino, absorbiendo el redondeo. Aquí $c_0>0$ y $Z$ tiene momentos uniformes de todo orden. El máximo centrado tiene esas mismas cotas de momentos en módulo por (Momentos-E), así que $c_0 x\le Z(1+x)^{3/4}+Z'+u$ para cada $i\in\mathcal I_u$. Se absorbe la potencia sublineal pagando $C(1+Z)^4$. Para $u\ge1$ ya basta $\mathbb P(2D_u\ge R)\le C(1+u)/R$ si $R>u^2$ y la cota uno en otro caso.

**Ventana determinista.** Sea $0\le u\le1$, $m\ge n$ entero y $L=m/n$. Al costo de $C_p L^{-p}$ se restringe la búsqueda a $|i-i_0|\le m$ por el confinamiento. A relojes fijos se comparan en esa ventana las puntuaciones
$$
 S_i(B)=\sqrt L\, B((i-i_0)/m)
       +\frac{H_{0,T}(i,j)+r(j-i)-Tv(r)}{\sqrt n}.
$$
Para el perfil ordinario a escala $m$ con ancla trasladada, esto coincide con las puntuaciones originales divididas por $\sqrt n$ salvo una constante independiente de $i$. Se conservan sólo los índices accesibles. Si faltan parejas a distancia al menos $Rn$ el evento de la ventana es vacío. En otro caso el funcional
$$
 \Delta(B)=\max_i S_i(B)-
    \max_{i,k:\,|i-k|\ge Rn}\min\{S_i(B),S_k(B)\}
$$
es $2\sqrt L$-Lipschitz. Que la ventana tenga dos puntos con la separación y pérdida requeridas equivale a $\Delta\le u$. Se mayora el indicador por la función igual a uno hasta $u$, lineal hasta cero en $u+\delta$ y cero después, $0<\delta\le1$. Por independencia de los relojes, el costo de pasar al perfil browniano es $\le C\sqrt L\,b_m/\delta$, donde $b_m$ acota la distancia acotada Lipschitz ordinaria a escala $m$.

Con $B=\sqrt{\chi(r)}\mathcal B$ y por escala browniana, el término inicial de $S_i$ tiene la ley del browniano de varianza $\chi(r)$ en los puntos $(i-i_0)/n$. El resto es una forma determinista de espigas dados los relojes. Por N286, líneas 7–18, se concluye
$$
 \mathbb P\{\operatorname{diam}\mathcal I_u\ge Rn\}
 \le C\min\{1,(u+\delta)/\sqrt R\}
    + C\sqrt L\,b_m/\delta + C_p L^{-p}.
 \tag{Ventana}
$$
Este paso sólo requiere una estimación de perfil en el intervalo fijo $[-1,1]$, aunque $L$ crezca.

**Alcance de la tasa.** Tomemos $a<a'<\epsilon_1/2$, $\delta=n^{-a'}$, $m=\lceil n^{1+\epsilon_1-2a'}\rceil$. Con $b_m\le C m^{-\epsilon_1}$, la comparación cuesta $O(n^{-\epsilon_1/2})$ usando incluso $m^{-\epsilon_1}\le n^{-\epsilon_1}$. Eligiendo $p$ grande el último error es $O(n^{-a'})$. Para $R\le1$ se absorbe en $Cn^{-a}/\sqrt R$. Para $R>1$ la probabilidad también está acotada por $C_k R^{-k}$ por confinamiento. Podemos reemplazar el error aditivo por
$$
 C_k\min(n^{-a'},R^{-k})
 \le C_k n^{-a'(1-1/(2k))}R^{-1/2}.
$$
Basta tomar $k$ grande según $a,a'$. Esto prueba (Orígenes próximos) bajo la tasa indicada. Con sólo $b_m\to0$ uniforme localmente, (Ventana) a $L$ fijo, luego $L\to\infty$ y $\delta\downarrow0$, da para cada $R>0$ y $u_n\to0$ la convergencia uniforme de la probabilidad a cero. El paso cuantitativo sobre perturbaciones de N286 también se aplica al conjunto discreto, aumentando $u$ en dos veces el tamaño uniforme de la perturbación en unidades $\sqrt n$ y conservando el dominio accesible.


## Fuentes y control de versiones

Fechas de modificación de Chile según VERSIONES.tsv. Se recalculó cada SHA-256 sobre los archivos leídos. La referencia externa se identifica por número de versión y localizadores en la sección 3.

| Fuente | Líneas | Fecha | SHA-256 |
|---|---|---|---|
| [N286 · alternativas/hueco_browniano.md](../alternativas/hueco_browniano.md) | 7–96, 99–138 | 2026-12-15T03:18:47-03:00 | `56e2e46c6a93ba2f362d5c64e97ad32195e474dde6411ba6fee009445d217619` |
| [N229 · prueba/70_interfaces.md](../prueba/70_interfaces.md) | 5–40, 44–136 | 2026-12-15T00:52:20-03:00 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| [N230 · prueba/71_barreras.md](../prueba/71_barreras.md) | 3–65, 69–126 | 2026-12-15T00:52:20-03:00 | `4d98ca8502d9d735f0bb3f6dc3adf16c831bd35ccc57480a13449b972cf60ec7` |
| [N231 · prueba/72_transicion.md](../prueba/72_transicion.md) | 3–97 | 2026-12-15T00:52:20-03:00 | `d8bd38640c61e425c8567ec1b248142598342a37d9d1c20ab5f436d577f8e690` |
| [N055 · prueba/16_difusivo.md](../prueba/16_difusivo.md) | 63–68 | 2026-12-14T19:30:53-03:00 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| [N241 · prueba/53_browniano.md](../prueba/53_browniano.md) | 4–19 | 2026-12-15T01:09:01-03:00 | `e844e540da3eb6b29d5d7192086c9dc87d614e892a2d669f0001f89542b13726` |
| [N245 · alternativas/potencia.md](../alternativas/potencia.md) | 5–19, 98–114 | 2026-12-15T01:15:26-03:00 | `93d0ac1ebf1a3cfbc75640b48c241f883dadc4a4d6237771b06ce214ffe4adb4` |
| [N001 · prueba/60_compacidad.md](../prueba/60_compacidad.md) | 5–30, 66–95 | 2026-12-14T18:25:20-03:00 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| [N168 · prueba/61_conversion.md](../prueba/61_conversion.md) | 5–39 | 2026-12-14T23:02:18-03:00 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
