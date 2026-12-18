# Lectura integral de 70–72 · De los incrementos de equilibrio a la ley del campo

**15 de diciembre de 2026, Santiago. Dictamen.** Verifico la implicación de 70, L5–40 a 70, L42 y, para la referencia indicada en 72, L80, a la igualdad en ley de los campos continuos. No encontré una implicación rota. La cota por paso es promediada, de orden $d^{6/5}$, con el supremo sobre los tiempos de inicio por fuera de la esperanza. Queda un error de orden $T d^{1/5}$ al sumar. La comprobación de los insumos para cada modelo queda a cargo de los capítulos correspondientes. En particular esta lectura, por sí sola, no acredita la convergencia de OSBD ni (CU).

**Contenido.** En §§1–6 reconstruyo la prueba vigente, incluidos los casos singulares. En §§7–11 doy desarrollos candidatos, pendientes de segunda revisión. Se obtiene una estimación de casi máximos independiente del diámetro del soporte, basta mover una barrera, la respuesta media se deduce de la invariancia de los incrementos sin deriva y se puede deducir (Adj) mediante el mismo lector. También estudio la localización aproximada y el alcance de la igualdad del semigrupo. Ninguna de esas extensiones se usa para avalar §§1–6.

Los números son líneas contadas desde el título. Usé **P** para [prueba](../prueba/), **O** para [originales](../../objetivo_2/paisaje/) y **L** para [lecturas](./). Horas de modificación en Santiago, UTC−3.

| Archivo | Fecha y hora | SHA-256 |
|---|---|---|
| P/70_interfaces.md | 2026-12-14 18:03:43 | 1cf4752eab6f1febbb5319c3c21ec7ed2a28599b86b6a87c3f293bd83838843b |
| P/71_barreras.md | 2026-12-14 18:06:35 | 34052a0a5bb94c282a69f42c080734bd3288ea45bb23774e04c2dc1e7c9f200a |
| P/72_transicion.md | 2026-12-14 18:11:30 | facb095b5bc658a279856730dfd699876f64a15104b50397d5b04df805c2aa2c |
| O/interfaces.md | 2026-12-13 21:08:04 | a061de3661ad33578c871cb2520bf16d143ff3d8ce042e70414cd0dba9313df0 |
| O/barreras.md | 2026-12-13 19:29:31 | 5ca7a56168510f55195c195d8515c257595fc85573f2f2440bd81426830f6709 |
| O/identificacion.md | 2026-12-13 21:14:46 | f3d9238ae5c7adb11bbbb6c574fbed48878ef47993f5ae6e11e91717e2b3e129 |
| P/73_referencia.md | 2026-12-14 18:21:05 | f04608ef9a2e3e78118dbc4f881decff82bde52577fcacca983db6c2160b723a |
| P/74_osbd.md | 2026-12-14 22:45:07 | a6be33d5442d2f380d1f754d0d50f0b1a1c48eaa41fbf02003f7ce59263fba22 |
| P/75_tubos.md | 2026-12-14 18:24:02 | b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863 |
| L/losa.md | 2026-12-14 18:04:25 | d3e1b556ecdbc404f11dd10c16e5ceb97291be7ae90d2041d8dd1e828cd28167 |

Reconstruí las cuentas sin consultar dictámenes. El contraste posterior con O/interfaces, L7–124, O/barreras, L7–134 y O/identificacion, L7–139 confirma el alcance de las hipótesis y la orientación de las traspuestas. L/losa, L11–13 y 186 deja expresamente fuera la aplicación del teorema externo. La verifico en §6. Las remisiones a 73–75 indican dónde se consumirían las variantes.

## 1. La corriente y la respuesta formal

En 70, L5–32, la medida de entrada para la corriente es la ley ordinaria de un browniano bilateral $\beta$ anclado en cero, varianza 2, independiente del núcleo de la losa y de sus auxiliares. Para integrar alturas se añade Lebesgue vertical. No se pondera por la localización del óptimo. Las estimaciones son uniformes en las leyes con las constantes declaradas, incluyendo $0<t\le1$ en los pasos locales. Los símbolos $B$ y $P_t$ distinguen la losa en sus unidades naturales y en unidades originales. La estacionariedad de $B$ es por traslación **conjunta** de los dos argumentos.

**Dominación y recorte.** En 70, L46–60, sumar los momentos de orden $p>8$ del supremo ponderado cuesta a lo sumo $C_p\sum_{k\ge0}(1+k)^{1-p/4}$. El cambio de escala deja los factores $t^{1/3}$ y $t^{1/6}$, ambos acotados para $0<t\le T$. Se obtiene un control aleatorio por duración, con cotas de momentos uniformes en ella. El máximo browniano en la corona de radio $2^j$, dividido por $2^{3j/4}$, tiene norma de orden fijo $O(2^{-j/4})$. Al trasladar a cero un destino determinista se usa el browniano visto en incrementos desde ese destino. Con deriva determinista de Lipschitz a lo sumo 2, fuera de un radio $C(1+Z)^2$ se cumple
$$
 -x^2+2|x|+Z(1+|x|)^{3/4}<-Z,
$$
mientras que en cero se dispone de $-Z$ como cota inferior. El radio de **todos** los óptimos y el valor absoluto del máximo tienen momentos de todo orden. Restringir el origen y truncar la corriente a radio $D$ falla con probabilidad $O_j(D^{-j})$. Este recorte aún usa el núcleo entero. La salida en unidades originales se controla por su valor en cero, de orden $t^{1/3}$ en cada norma, y sus incrementos brownianos. Ningún argumento requiere que esas dos variables sean independientes.

**Diagonal.** En 70, L64–73, el coeficiente de grado $a+b$ de $T_L(p,q)$ tiene toda norma de orden fijo acotada por $C_{a,b}L^{(a+b)/2}$, con la dependencia adicional del orden de la norma. Para $L\le L'\le 2L$, al usar el recorte común de radio $L$ los incrementos exteriores se integran a uno en la exponencial normalizada. Las diferencias con las series originales cuestan $O_{m,j}(L^{-j})$ hasta cada grado fijo $m$, por Cauchy–Schwarz y una potencia mayor en la probabilidad de excepción. La suma diádica converge a cada grado con el mismo tipo de error.

La derivada de orden $k$ de $T_L(u,u)$ dividida por $T_L(u,u)$ es un polinomio en $\Delta_{-L,L}\beta-4Lu$ y $L$ de peso $k$ al asignar pesos 1 y 2. Bajo la densidad inclinada el primer argumento es normal centrado de varianza $4L$. La media del error de recorte con esa derivada se acota por $C_k L^{k/2}$ por la segunda norma del error **bajo la inclinación**. Sigue siendo de orden inverso arbitrario, pues la deriva añadida es $2u$ dentro y cero fuera en el sentido de derivada espacial, con perfil continuo. El mismo argumento vale con $L'$ y radio $L$. Las medias recortadas coinciden como funciones de $u$. Hay convergencia en cada $C^k([-1,1])$. La comparación en valores con la deriva global identifica el límite mediante (Est). Por derivación en cero,
$$
 \partial_z H(u,u;0)=u^2,\qquad H(p,q;0)=1
$$
como series formales. Intentar la misma estimación con la segunda norma de la densidad bajo la ley original introduciría $\exp(2Lu^2)$.

**Ciclo.** En 70, L75–84, el coeficiente de la corriente en la unión de las pendientes $p_i,p_{i+1}$ es $p_i-p_{i+1}$. Se usa (Tubos) con una única lista de vértices y radio $L/8$. Los incrementos fuera de los entornos se integran a uno y los auxiliares de vértices distintos son conjuntamente independientes. Reponer cada corriente verdadera en su factor cuesta un error rápido y permite trasladar el vértice a cero incluso si la ley del auxiliar depende de la lista. Con $F(p,q)=H(p,q;p-q)$ se obtienen
$$
 F(0,p)F(p,0)=1,\qquad F(0,p)F(p,q)F(q,0)=1 .
$$
La serie $J(p)=F(p,0)$ es invertible, $F(p,q)=J(p)/J(q)$ y $\partial_p F(u,u)=J'(u)/J(u)$, donde se deriva antes de restringir a la diagonal. El término $\partial_p H(u,u;0)$ se anula. Por tanto $J(p)=\exp(p^3/3)$. Sólo se han usado exponenciales reales de incrementos gaussianos y coeficientes de grado finito de las exponenciales de corriente.

## 2. Observaciones del centro y comparación en variación total

En 70, L88–110, sea $h'=B\beta$ y $\mathcal Y\subset[a,b]$ una lista finita con extremos incluidos. Se permiten $a=b$ y mallas con separación mínima arbitrariamente pequeña. Los incrementos de salida en los dos huecos exteriores son independientes del vector $W=(h'(y)-h'(a))_{y\in\mathcal Y}$ por la **ley conjunta** de incrementos. La inclinación normalizada de salida, multiplicada por $\phi(W)$, tiene esperanza $\mathbb E\phi(W_0)$ para todo $\phi$ boreliano de módulo $\le1$. Es la inclinación normalizada de entrada multiplicada por
$$
 e^{-uX(a-L)+wX(b+L)}e^{uX(a)-wX(b)}\phi(W).
$$
Tras localizar también las corrientes de $W$, el error de cada coeficiente es a lo sumo
$$
 C_m(1+L)^{c_m}\sqrt{C_k(2+|\mathcal Y|)L^{-k}} .
$$
Los incrementos largos del centro sólo aparecen dentro del test acotado. La igualdad con la observación localizada fuera de una excepción permite incluso tests de conjuntos de discontinuidad de masa positiva.

Los grupos centrados en $a-L$, en $\mathcal Y$ y en $b+L$ son independientes al usar datos internos a sus respectivos entornos de radio $L/8$ y, para el centro, los incrementos en $[a,b]$. En la esperanza central se pueden completar otra vez los factores de inclinación de ambos huecos, con incrementos de entrada independientes. Tras volver a las variables verdaderas, los extremos aportan $F(0,u)F(w,0)=e^{(-u^3+w^3)/3}$. El factor central es $e^{-L(u^2+w^2)}\mathbb E[e^{uU+wV}\phi(W)]$. Despejar da (Huecos), con error $C_{m,j}(1+|\mathcal Y|)L^{-j}$. Para $a=b$ los factores centrales llevan la misma corriente con signos opuestos. Al poner $u=w$ desaparece la corriente y queda la exponencial gaussiana de un incremento de longitud $2L$, lo que verifica los signos.

En 70, L114–132, la lista usada para localizar el centro puede ser mayor y distinta de la que sirvió para demostrar (Huecos). Se vuelve a comparar con el vector verdadero. Con $L=\sqrt Q$, $D=L/8$, los términos que se añaden a los extremos son incrementos independientes de toda la observación localizada, incluso si el segmento cruza el ancla del browniano. Para $v=(\widehat U,\widehat V)$ a longitud $L$,
$$
 \mathbb E|v|^m\le C_m L^{m/2},\qquad
 \|\partial^\nu g\|_1\le C_\nu Q^{-|\nu|/2},
$$
donde $g$ es la densidad con covarianza $2(Q-L)I_2$. En la primera desigualdad las corrientes localizadas cuestan a lo sumo sus momentos verdaderos más $C_k D^{m-k}$. Taylor en $g(z-v)$ hasta $m-1$ da un resto integrado $C_mQ^{-m/4}$. En cada término, integrar un test boreliano de la terna contra $\partial^\nu g$ produce un test del centro con norma a lo sumo $\|\partial^\nu g\|_1$. Se aplica (Huecos) a los momentos que lo multiplican. Basta tomar enteros $m\ge4j$, $k\ge2j$ en 70, L130. La norma de variación total usada es el supremo contra tests de módulo a lo sumo uno. No se deduce igualdad de leyes a partir de una serie de momentos.

## 3. Cómo condicionar en un recorrido adaptativo

En 71, L3–28 y 59–78, escribo $\ell=d^{2/3}$ y $Q=q/\ell$. En la escala de la losa se usa $D=\sqrt Q/8$. El $L$ de la convolución en §2 vale aquí $\sqrt Q$, mientras que el radio espacial de trabajo de 71 es $L=Q$. Cambiar $z$ a $h(x_0)$ para $\beta$ fijo da exactamente masa $2M$. Bajo la ley normalizada, el nivel observado es uniforme, independiente de todos los incrementos y del núcleo. La relación entre los perfiles en la malla es
$$
 h'(y)=h(y)+\sqrt{\ell}\,X(y/\ell),
 \qquad \beta_\ell(v)=\beta(\ell v)/\sqrt\ell
$$
con corriente calculada desde $\beta_\ell$. Se elige un solo acoplamiento de los auxiliares para la malla completa. Se permite fijar antes barreras y reglas medibles de lectura comunes a las leyes. Una aleatorización adicional independiente se puede fijar junto a la regla.

**Reconstrucción.** En lo que sigue se trabaja con la salida localizada. Desde un nivel de entrada conocido en $a_0-q$, un salto a salida en $a_0$, lecturas consecutivas hasta $b_0$ y retorno a entrada en $b_0+q$ se obtienen sumando el primer escalar de (Trozo), el vector de incrementos relativos y, desde el último valor de salida, el escalar final. Se multiplica por $\sqrt\ell$. Para una detención en salida se añade y luego descarta el retorno. Si se cambia inmediatamente de vuelta, $b_0=a_0$ y se conserva la ley conjunta de los dos escalares.

Para extremos prefijados, el prefijo usa el nivel inicial, incrementos hasta $a_0-q$ y auxiliares con centros a lo sumo $a_0-2q$. El tramo usa incrementos en $[a_0-q,b_0+q]$ y centros en $[a_0,b_0]$. Lo posterior usa nuevos incrementos desde $b_0+q$ y centros desde $b_0+2q$. Los radios físicos satisfacen $2\ell D<q$. La independencia conjunta resulta de (Tubos), de la independencia del browniano y de los interiores disjuntos. Se separan incrementos, conservando el nivel transmitido como función del historial.

**Selección del final.** Para cada prefijo numérico fijo y final posible $b$ sea $\nu_b$ la ley previa del tramo de esa longitud, y $E_b$ la decisión de llegar a ese final, con indicación de retorno o detención. Ésta se lee antes de devolver el último escalar. El núcleo de la excursión suma las imágenes de $\mathbf1_{E_b}\nu_b$ por las reconstrucciones respectivas. Si hay varias decisiones para un mismo $b$, forman una partición del evento y se pueden tratar en una sola imagen marcada. El núcleo tiene masa uno para cada prefijo, aun si éste tenía probabilidad nula. Se puede simular el tramo entero hasta el borde bajo el acoplamiento de la malla y cortar según las decisiones. Para un itinerario fijo, por la independencia anterior, su ley es el producto de leyes de los tramos con los indicadores de las decisiones. Al sumar los itinerarios se obtiene la ley generada por esos núcleos. Esto verifica el uso adaptativo sin aseverar independencia después de fijar un extremo seleccionado.

La variación de cada restricción está acotada por la variación de la ley previa, sin dividir por la probabilidad de $E_b$. Se suman a lo sumo $N+1$ opciones por inicio y $N+1$ pasos. Los núcleos contraen variación total. Las lecturas puras de entrada son comunes. Incluyendo las dos sustituciones globales por las corrientes localizadas, queda
$$
 C_j\{H D^{-j}+(N+1)^2(1+H)Q^{-j}\}.
$$
Para $N=O(\ell^{-1})$, $H=O(\ell^{-10.01})$, $j=4000$ los exponentes son $9.99$ y $27.99$. La potencia $4$ de 71, L78 es admisible. Una trayectoria que cambia en cada celda sólo usa tramos con centro de longitud cero y satisface la misma cuenta.

## 4. Dos contactos y el error por losa

**Medibilidad.** En 71, L15–55, los umbrales para barreras semicontinuas pueden usar máximos en compactos de un perfil semicontinuo superior, incluidos sus picos aislados. Por ejemplo $\{\sup_I f\ge c\}$ para $I$ compacto equivale a que el hipógrafo corte $I\times\{c\}$. Restar una función continua y trasladar preservan la medibilidad conjunta, por la acción continua de esas transformaciones sobre compactos locales y la prueba de intersección con un compacto. En detalle, si se varían los parámetros y las funciones continuas por convergencia local uniforme, un punto testigo en $I$ tiene subsucesión convergente y los puntos de los hipógrafos a los niveles requeridos también convergen. Esto da la condición cerrada en la topología de conjuntos cerrados. Los supremos globales usados son sobre un compacto o una unión numerable de ellos. El primer maximizador se selecciona comparando máximos en compactos truncados por la derecha. Para aplicar la cota determinista a barreras aleatorias basta condicionar en la pareja de formas antes de realizar las traslaciones. En el paso temporal las formas se generan por fuera de la losa, independientemente de ésta y de la entrada.

**Un lugar.** Al trasladar horizontalmente la primera forma, $z=x-a$ recorre un intervalo con densidad acotada. En coordenadas de $f$ se puede integrar usando un mismo browniano por estacionariedad de los incrementos. Si ocurre $E_x(f,a)$ y la oscilación desde $z$ hasta $z+2q$ es $\le\alpha$, un maximizador de $f$ en ese intervalo está a distancia vertical $\le5\alpha$ del máximo global de $f-\beta$. La probabilidad de la excepción para cada $z$ es $\le C e^{-c\alpha^2/q}$. La comparación se integra en $z$, sin precisar un evento browniano simultáneo en todos los traslados.

En una celda de lado $\alpha^2$, levantar $f-\beta$ en $6\alpha$ con transición en las vecinas introduce en el browniano una función afín a trozos, corregida por una constante en el ancla. Su energía es $2(6/\alpha)^2\alpha^2=72$. Para varianza 2 la densidad de traslación tiene norma $p$ igual a $\exp(72(p-1)/4)$. Se puede partir en el ancla si una celda la contiene. Los puentes entre puntos de cambio de pendiente se conservan. Si había un casi máximo a distancia $5\alpha$ en la celda, el nuevo primer máximo está en la terna. Por Hölder y solapamiento acotado, el número esperado de celdas de casi máximo es $\le C_p(1+L/\alpha^2)^{1/p}$. Cada una permite un conjunto de $z$ de longitud $\le\alpha^2+2q\le3\alpha^2$. Esto da (Lugar).

**Oposición.** Para $x,a,b$ prefijados, las dos condiciones son monótonas en sentidos contrarios en los incrementos de ambas ramas orientados desde $x$ hacia fuera. En una lista finita la desigualdad del producto se deduce para una variable comparando con copia independiente y luego por inducción. Para pasar a todos los puntos basta, para cada forma, tomar en cada celda cerrada de mallas refinadas un punto de máximo finito si existe. Hacia todo punto activo hay una sucesión seleccionada con valor de la forma al menos el de ese punto. La continuidad browniana da la condición allí, incluso si la forma sólo es finita en un punto irracional. Se pasa por intersecciones finitas crecientes en número de restricciones. Integrar en $a,b$ independientes produce el producto de las cotas de (Lugar).

**Prueba de la malla.** En 71, L82–92, la probabilidad de mala oscilación conjunta en los pares de celdas se acota por
$$
 CN e^{-c\alpha^2/q}+C_m N(\sqrt\ell/\alpha)^m
$$
ajustando constantes en los umbrales individuales. Para las oscilaciones de los subintervalos basta $CH e^{-c\ell^{-4}}$. Las tres cotas son de orden arbitrario escogiendo $m$ grande. Las dos restricciones continuas son en conjunto $u\le\inf(h-f_a)$ y $v\ge\sup(h'-g_b)$. En la malla cada umbral global cambia a lo sumo $\ell^3$. El costo vertical es $O(\ell^3)$ con las densidades fijadas. No hay un factor $H$. Las celdas cerradas cubren picos sobre fronteras. Al llegar a una celda la restricción del otro perfil está certificada, inicialmente por vacío. Conservar el perfil certifica la restricción opuesta de la siguiente y cambiarlo certifica la del abandonado en ambas celdas. La oscilación conjunta garantiza que cada certificación sea válida. En la última celda se usa el siguiente intervalo vacío.

**Falso rechazo.** En 71, L94–105, supongamos verdaderos tanto el evento continuo como el de malla y buenas las oscilaciones. Un rechazo requiere falta de seguridad de los dos tipos en $J=[x,x+2q]$, con $x=x_j$. Escribamos $S=\sup_J f_a$ e $I=\inf_J g_b$, ambos finitos, y $z_j$ para el nivel observado. De $I+v-2\alpha\le z_j\le S+u+2\alpha$ y $|z_j-h(x)|\le\alpha$ se deducen la cota inferior de $u$ y la superior de $v$. Evaluando en los puntos extremos de las formas y usando $h\ge F$, $h'\le G$, se obtienen los otros lados. En total,
$$
 u\in[h(x)-S-3\alpha,h(x)-S+\alpha],\qquad
 v\in[h(x)-I-\alpha,h(x)-I+3\alpha].
$$
Para todo punto activo de cada forma resulta
$$
 h(y)-h(x)\ge f_a(y)-S-3\alpha,\qquad
 h(y)-h(x)\le g_b(y)-I+4\alpha
$$
respectivamente. La última desigualdad usa $h(y)\le h'(y)+\alpha$. Estas condiciones necesarias se formulan en la entrada para el índice **determinista** $j$. Puede eliminarse toda selección previa del índice y del tipo leído. Dada la entrada y las traslaciones horizontales, las dos ventanas verticales cuestan $C\alpha^2$. El costo por celda es $C_p\alpha^6(1+L/\alpha^2)^{2/p}$ por (Opuestos). No se usó independencia condicional de entrada y salida.

**Balance.** Con $p=100$, $\alpha=\ell^{0.4851}$, $M=\ell^{-0.02}$, la masa $2M$ deja exponentes $2.98$ para el error de malla, al menos $3.98$ para la comparación de historiales y
$$
 6(0.4851)-1-0.02-0.02(0.01+0.9702)=1.870996
$$
para los rechazos. Se puede debilitar a $\ell^{9/5}=d^{6/5}$. El umbral de validez puede ser muy pequeño, en particular $Q=\ell^{-0.01}\ge64$. Los momentos y exponentes se fijan antes de tender $d$ a cero. La constante es independiente de las alturas, el número de picos y la distancia entre picos, aun para formas que cambian con $d$.

**Ensayo degenerado.** Reemplazar los dos traslados horizontales independientes por uno común puede romper (Opuestos). Tómense $f=-g$ de altura cero sólo en cero y $a=b$ uniforme en $[0,1]$. Para $x=1/2$ y $q$ pequeño ambas condiciones se cumplen exactamente si $a\in J_x$ y $|\beta(a)-\beta(x)|\le4\alpha$. Su probabilidad es $(2+o(1))q$. Con $p=100$ la cota pretendida sería $O(\ell^{1.920796})$. Esta prueba refuta ese uso de (Opuestos). En §7 se obtiene una versión que sólo desplaza una de las barreras y conserva una traslación relativa.

## 5. Interpolación, recorte exterior y suma

En 72, L3–29, integrar el nivel en $h=z+\beta$ da la esperanza de la **parte positiva** de la longitud orientada entre los dos umbrales. Para cualquier núcleo,
$$
 Ph\le G\quad\Longleftrightarrow\quad h\le-P^\top(-G),
 \qquad
 -P(-k)\ge F\quad\Longleftrightarrow\quad k\ge P^\top F.
$$
Son equivalencias punto a punto para todos los pares espaciales. Usar la segunda en la integral de $K_t(R;F,G)$ requiere (Adj) en la prueba vigente. Una simetría de la sección bajo trasposición o la mera ley marginal de los incrementos no autoriza ese reemplazo directo.

Sea $J(s)$ la integral de 72, L21 con campos exteriores independientes. Fijado $s$, extraer la losa **inicial** de longitud $d$ en $A_{T-s}$ expresa $J(s)$ como $\mathbb E K_d(A;F,G)$ con $F=R_s^\top f$, $G=-A_{T-s-d}^\top(-g)$. La traspuesta de una composición actúa primero por la losa final. Extraer la losa inicial en $R_{s+d}$ expresa $J(s+d)$ como $\mathbb E\mu\{k\ge R_d^\top F,\ k\le G\}$ y (Adj) da $\mathbb E K_d(R;F,G)$. Se toman realizaciones independientes para las dos losas de comparación, las dos formas y la entrada. La fórmula admite duración cero en cualquiera de los tramos externos, por identidad. Para parámetros de traslado fijos, las dos formas tienen la ley de las formas originales trasladadas independientemente, por estacionariedad espacial de cada campo y su independencia mutua. Esto permite integrar después los parámetros y usar Jensen sobre las formas.

**Costos externos.** En 72, L33–48, cada barrera activa y la negativa de la otra están acotadas superiormente por
$$
 Z(1+|x|)^{1/4}-T^{-1}(|x|-C)_+^2.
$$
En un punto conservado de su respectiva lista inicial cada una es al menos $-Z$ por comparación diagonal, incluso si el tiempo exterior tiende a cero. A tiempo cero se lee el valor de la lista. Los dos puntos fuerzan $|z|\le Z$ en las restricciones espaciales recortadas, tras aumentar el control por los valores de la entrada y de la salida en el compacto de las listas. Se recorta el soporte **antes** de trasladarlo. Si $Z\le L^{1/2}$ la parábola domina las cotas de crecimiento de los dos perfiles en $|x|\ge L/2-C$ y $|h(x_0)|\le C L^{5/4}<M$. En el complemento, todo el error vertical está contenido en una longitud $2Z$. Por tanto para cada término basta
$$
 2\mathbb E[Z\mathbf1_{\{Z>L^{1/2}\}}]
 \le 2\mathbb E Z^m\,\ell^{(m-1)/200}.
$$
Por ejemplo $m=601$ da exponente 3. La misma estimación de longitud sin losa central asegura la finitud de $J(s)$. Es uniforme en los tiempos individuales, incluyendo los dos pasos extremos. Se evita todo supremo temporal aleatorio.

Se obtiene, para intervalos de traslado acotados fijos de longitud positiva, $T>0$ fijo y listas finitas iniciales fijas,
$$
 \sup_{0\le s\le T-d}\mathbb E_*|J_*(s)-J_*(s+d)|
 \le C_{T,f,g,*}d^{6/5}.
$$
La dependencia de las listas puede acotarse mediante cotas comunes de las posiciones y alturas, conservando al menos un punto de cada lista. Con $d=T/n$ y los mismos parámetros en el telescopio, la suma es a lo sumo $C_{T,f,g,*}T d^{1/5}$. El miembro izquierdo para los dos extremos es independiente de $n$. La continuidad de la integral de longitud en los cuatro parámetros se deduce de la continuidad de los perfiles evaluados en listas finitas y la dominación en compactos. Así se llega a parámetros nulos con intervalos que los contengan en su interior. Reducir el ancho de los intervalos de traslado junto con $d$ sin controlar las constantes no estaría justificado.

## 6. De la igualdad integrada a la identificación

**Medidas en el dato.** En 72, L58, para cada $g$ racional de soporte activo racional finito no vacío y $T$ fijo, las densidades $\mathbb P(P_T h\le g)$ son medibles sobre el conjunto de entradas sublineales. Allí las salidas se calculan con supremos sobre racionales. Las medidas contra $\mu$ son finitas en $B_n=\{h(0)\ge-n\}$ por (Longitud) tomando una espiga en cero. Las intersecciones racionales de umbrales inferiores de entrada, restringidas a $B_n$, incluyen $B_n$, se cierran por intersección y generan la traza boreliana. La identificación en $B_n$ y su unión da igualdad de densidades $\mu$-casi segura, simultánea para la familia numerable de $g$. Los umbrales superiores racionales de salida determinan todas las leyes finito-dimensionales sobre los puntos racionales y por continuidad la ley en $C_{\rm loc}$. El conjunto excepcional puede depender de $T$.

**Soporte y espigas.** En 72, L60–76, elegir $D$ con $|h_*(x)|\le\eta(1+|x|)/8$ fuera de $[-D,D]$. Una aproximación poligonal en ese compacto tiene un entorno de masa positiva por el nivel vertical, los incrementos gaussianos con densidad positiva y los puentes independientes, tomados en subintervalos suficientemente cortos con cero como punto de malla. Las ramas exteriores desde $\pm D$ son independientes del interior. El máximo diádico acota la probabilidad de superar $\eta(1+|x|)/4$ en alguna rama por $C\eta^{-2}/D$. En el evento complementario la cota en el borde, la variación exterior y el crecimiento de $h_*$ bastan para entrar en la bola de radio $\eta$ de $\mathcal C_*$. Las evaluaciones racionales generan los borelianos de ese espacio por separabilidad y la representación de la norma como supremo numerable.

La cola cuadrática en (Global) y un competidor en cero dan un compacto común de ganadores para entradas en una bola de $\mathcal C_*$ y destinos en un compacto. La continuidad de la acción y luego de su ley permite pasar de la igualdad casi segura a toda entrada sublineal determinista. Para una lista de espigas finitas,
$$
 h_m(x)=\max\{-m,\max_i(f_i-m|x-x_i|)\}
$$
decrece a la entrada. Un punto activo da un competidor uniforme aun con alturas negativas. Por la cota superior $h_1$ todos los ganadores para cada destino quedan en un compacto fijo. Una subsucesión convergente de ganadores se compara primero con $h_j$ fijo para $m\ge j$ y luego con el límite en $j$. La salida decrece a la salida de las espigas, continua por ser máximo finito. La convergencia es uniforme en compactos por monotonía y continuidad. Se obtiene la igualdad de ley de salida para cada lista determinista.

**Campo.** Consulté la fuente primaria [Dauvergne y Zhang, versión 3, teorema 1.3 y observación 1.4, p. 5](https://arxiv.org/pdf/2412.13032v3#page=5), [ecuación (2), p. 2](https://arxiv.org/pdf/2412.13032v3#page=2), [ecuación (6), p. 4](https://arxiv.org/pdf/2412.13032v3#page=4) y [§2.1, pp. 11–12](https://arxiv.org/pdf/2412.13032v3#page=11). El dominio NW es numerable y no contiene la función inactiva. Para tiempos racionales $s<t$ las salidas de $A$ desde NW son continuas, con cota de crecimiento superior cuadrática negativa por (Global). Para $s=t$ se conserva la entrada semicontinua. Todas pertenecen a $\mathrm{UC}_0$. La inclusión de funciones continuas con convergencia local uniforme en la topología de hipógrafos allí usada es continua. En el compacto se controla la distancia vertical y fuera de él la compactificación de altura aporta a lo sumo $2e^{-|x|}$.

Para cada entrada de NW se ha obtenido la marginal en **un tiempo** por la transición y la estacionariedad temporal. La independencia conjunta de operadores en intervalos disjuntos se hereda por medibilidad de las restricciones. La implicación $g\le K_{s,u}f\Rightarrow K_{u,t}g\le K_{s,t}f$ vale por orden y composición, incluido $u=s$. La suma de constantes racionales conmuta con la acción. Éstas son las cuatro hipótesis de la versión consultada. El teorema da un solo paisaje realizando todos esos operadores. Una espiga racional de altura cero recupera los valores del campo en las cuádruplas racionales. La continuidad identifica la ley en la topología uniforme en compactos. Este último paso evita confundir las marginales individuales de las transiciones con una ley conjunta de operadores. Aplicar directamente el teorema 1.1 desde una sola espiga a un tiempo dejaría sin acreditar las marginales en varios tiempos que pide ese enunciado.

## 7. Candidata · Casi máximos con constante absoluta y una sola barrera trasladada

### 7.1. Un recuento uniforme

Sea $f$ semicontinua superior con al menos un punto finito y valor $-\infty$ fuera de un compacto arbitrario. Sea $Y=f-\beta$, $M_Y=\max Y$, y para las celdas $I_i=[i,i+1]$, $i\in\mathbb Z$, escribamos $E_i(c)=\{\max_{I_i}Y\ge M_Y-c\}$. Afirmo que
$$
 \sup_f \mathbb E\#\{i:E_i(5)\}<\infty .
 \tag{Celdas}
$$
El diámetro del compacto puede crecer sin restricción. Por escala se obtiene la misma cota con celdas de longitud $\alpha^2$ y tolerancia $5\alpha$.

Para probarlo, defino $B_n$ como el supremo, en $f$ y en conjuntos deterministas $J$ de a lo sumo $n$ índices, de $\sum_{i\in J}\mathbb P(E_i(5))$. Es finito porque es a lo sumo $n$. En la celda $i$ considero los incrementos vecinos
$$
 b_-=\beta(i)-\beta(i-1), \qquad b_+=\beta(i+2)-\beta(i+1),
 \qquad W_i=\max(|b_-|,|b_+|).
$$
Son dos normales independientes de varianza 2, independientes del resto de los incrementos enteros y de todos los puentes en los intervalos unitarios. Se reconstruye el browniano desde cero. Fijo un entero grande $K$.

Si ocurre $E_i(5)$ y $W_i\le K$, sustituir $(b_-,b_+)$ por $(b_--6,b_++6)$ levanta $Y$ en $I_i$ en 6, con cuestas en las vecinas y salvo una constante global. Todo máximo nuevo queda en $[i-1,i+2]$. El cociente de la densidad gaussiana en el punto antiguo por la del nuevo es a lo sumo $\exp(6K+18)$ en la región original. El primer máximo de la ley sin modificar pertenece a lo sumo a cuatro de esas ternas. Por tanto
$$
 \sum_{i\in J}\mathbb P(E_i(5),W_i\le K)\le4e^{6K+18}.
$$

En $m\le W_i<m+1$, $m\ge K$, sustituir el par por **cualquier** par de $[-1,1]^2$ modifica el browniano por una función de oscilación total a lo sumo $2(m+2)$. Se conserva $E_i(c_m)$ con $c_m=5+2(m+2)$ siempre que valiera antes $E_i(5)$. Condicionando en el resto de los incrementos y en los puentes, si la sección del evento original es no vacía, toda la caja pequeña pertenece al evento ensanchado. Por consiguiente
$$
 \mathbb P(E_i(5),m\le W_i<m+1)
 \le a_m\mathbb P(E_i(c_m)),\qquad
 a_m=\frac{\mathbb P(W_i\ge m)}{\mathbb P(W_i\le1)}
 \le C e^{-m^2/4}.
$$
La desigualdad se deduce también integrando sobre un par nuevo independiente en la caja, sin elegir un testigo medible.

Sea $r_m=\lceil(c_m/5)^2\rceil$. Agrupo las celdas de $r_m$ en $r_m$, con extremos múltiplos de $r_m$. El evento ensanchado en una celda implica el mismo evento en la celda grande que la contiene. Cada grande recibe a lo sumo $r_m$ índices y hay a lo sumo $n$ grandes consultadas. El cambio de escala $x\mapsto r_m x$ y la división por $\sqrt{r_m}$ dejan una tolerancia $\le5$, un nuevo perfil admisible y un browniano de la misma ley. Así $\sum_{i\in J}\mathbb P(E_i(c_m))\le r_m B_n$. Se sigue
$$
 B_n\le4e^{6K+18}+B_n\sum_{m\ge K} a_m r_m.
$$
La suma es menor que $1/2$ para un $K$ fijo, pues $r_m=O((1+m)^2)$. Se absorbe antes de hacer $n\to\infty$. Esto prueba (Celdas).

### 7.2. Un promedio relativo y la tasa

Para la primera forma se sortea $a$ como en 71 y se usa (Celdas) en el argumento de (Lugar). Se obtiene uniformemente
$$
 \sup_x\mathbb E_a\mathbb P(E_x(f,a))\le C\alpha^2+C e^{-c\alpha^2/q}.
$$
Para la segunda se fija $b=0$. La condición opuesta, denotada por $E^-_x(g,0)$, satisface
$$
 \sum_{j=0}^{N-1}\mathbb P(E^-_{x_j}(g,0))
 \le C(1+\alpha^2/q)+CN e^{-c\alpha^2/q}.
$$
En efecto cada celda de casi máximo de $-g+\beta$ permite a lo sumo $C(1+\alpha^2/q)$ índices $j$ con $J_{x_j}$ tocándola. Se conserva el producto de probabilidades de §4 para cada índice y $a$ fijos. La suma de probabilidades conjuntas promediadas en $a$ es por tanto $\le C\alpha^4/q$ más un error de orden arbitrario.

También se fija $v=0$ y se sortea sólo $u$, independiente de $a$. En la medida **sin normalizar**, fijados $\beta,a$ y las formas, la segunda ventana vertical de §4 restringe $z_0=h(x_0)$ a longitud $\le4\alpha$, porque $h(x)=z_0+\beta(x)-\beta(x_0)$. Para cada $z_0$ la primera restringe $u$ a longitud $\le4\alpha$. Las dos condiciones de incrementos son independientes del nivel. El costo ya integrado de ambas ventanas es $O(\alpha^2)$, sin el factor $M$. Para el cambio entre malla y evento continuo basta fijar los traslados y los incrementos y comparar los extremos del intervalo permitido de $z_0$. Cada extremo cambia a lo sumo $\ell^3$. Cortar por $[-M,M]$ sólo reduce la diferencia simétrica. Las excepciones y la comparación de historiales se siguen multiplicando por $2M$.

En conclusión, fijados los datos de base y tomando $F=f(\cdot-a)+u$ y $G=g$,
$$
 \mathbb E_{a,u}|K_M(A_d;F,G)-K_M(R_d;F,G)|
 \le C(\ell^3+\alpha^6/q)
 \le C\ell^{1.9206}=C d^{1.2804}.
 \tag{Una barrera}
$$
Vale con formas aleatorias en el alcance de 71, L28. También se pueden condicionar los otros dos parámetros acotados y mantener el promedio original. Para la interpolación de 72 basta mover la primera lista y usar continuidad en esos dos parámetros al final.

Si se eligen $q=\ell^{1-\varepsilon}$, $\alpha=q^{1/2-\varepsilon}$, $L=Q=\ell^{-\varepsilon}$ y $M=L^2$ para $\varepsilon>0$ fijo pequeño, el exponente de $\alpha^6/q$ es $2-8\varepsilon+6\varepsilon^2$. Siguen siendo polinómicos los números de observaciones y las masas, y crecen como potencias tanto $D$ como $\alpha/\sqrt q$ y $\alpha/\sqrt\ell$. Se eligen los órdenes de momentos y errores después de fijar $\varepsilon$. En el recorte exterior de 72, L39–43, se usa $\ell^{\varepsilon(m-1)/2}$. Se admite cualquier tasa $O(d^\gamma)$ con $1<\gamma<4/3$, con constantes dependientes de $\gamma$. No he obtenido el extremo $4/3$.

## 8. Candidata · La media con deriva se deduce de la invariancia sin deriva

Retengo la geometría de 70, L5–13, (Par) en **todas** las duraciones y la invariancia de los incrementos brownianos sin deriva en $0<t\le1$. Este argumento no usa (Tubos) ni (Adj). Escribo $\beta^\lambda(x)=\beta(x)+2\lambda x$. Para cada $t>0$ y $\lambda\in\mathbb R$ mostraré
$$
 P_t\beta^\lambda-(P_t\beta^\lambda)(0)\ \stackrel{\rm ley}=\ \beta^\lambda,
 \qquad
 \mathbb E(P_t\beta^\lambda)(0)=t\lambda^2.
 \tag{Todas las derivas}
$$

### 8.1. Dos inclinaciones en una ventana

Fijo $t\le1$ en unidades originales, $h'=P_t\beta$ y $X_t=h'-\beta$. La ley de incrementos de $h'$ es la de $\beta$ por cambio de escala. Para $L\to\infty$ defino dos probabilidades $\nu_L,\nu'_L$ sobre el espacio conjunto, de densidades respectivas
$$
 \exp\{\lambda\Delta_{-L,L}\beta-2L\lambda^2\},
 \qquad
 \exp\{\lambda\Delta_{-L,L}h'-2L\lambda^2\}.
$$
Bajo $\nu_L$ el núcleo mantiene su ley independiente y la entrada equivale a añadir $2\lambda\max(-L,\min(x,L))$ al browniano. Los dos $X_t(\pm L)$ son ajustados uniformemente en $L$ bajo esta ley. Basta el recorte de §1, con constante de Lipschitz fija $2|\lambda|$ y $t$ fijo. Para todo evento $E$ y $K>0$,
$$
 \nu_L(E)\le e^{|\lambda|K}\nu'_L(E)
 +\nu_L\{|X_t(L)|+|X_t(-L)|>K\},
$$
pues $d\nu'_L/d\nu_L=\exp\{\lambda(X_t(L)-X_t(-L))\}$. En particular, todo evento de probabilidad tendiente a cero bajo $\nu'_L$ la tiene tendiente a cero bajo $\nu_L$, haciendo primero $L\to\infty$ y después $K\to\infty$. No se requiere integrabilidad exponencial uniforme de la corriente.

Sean $b>0$, $s_1,\ldots,s_k\in[0,b]$, y $\phi$ un test boreliano acotado en $\mathbb R^k$. Promedio
$$
 \phi\big((h'(jb+s_i)-h'(jb))_{1\le i\le k}\big)
$$
sobre los enteros $j$ con $[jb,(j+1)b]\subset[-L/2,L/2]$. Bajo $\nu'_L$ los términos son independientes con media $\mathbb E\phi((\beta^\lambda(s_i))_i)$, por la inclinación gaussiana de los **incrementos de salida**. El promedio converge en probabilidad a esa constante. La desigualdad anterior transfiere la convergencia a $\nu_L$, y la acotación transfiere las esperanzas.

Bajo $\nu_L$ acoplo la entrada con la de deriva global usando el mismo browniano y núcleo. Coinciden en $[-L,L]$. Para cada bloque, la probabilidad de que cualquier destino de su lista tenga un óptimo fuera de la ventana, en cualquiera de las dos entradas, tiende a cero uniformemente en el bloque por el recorte y la distancia $L/2$ al borde. Los tests son entonces idénticos salvo esa excepción. La esperanza de cada test para la deriva global es la misma por estacionariedad espacial en incrementos. Por comparación de las medias se obtiene la igualdad de leyes de ambas listas. Trasladar los puntos tomando el menor como origen incluye las listas que usan las dos ramas.

Se extiende a $t>1$ por composición en intervalos de longitud $\le1$. En cada corte se separa el valor de la salida en cero. Los incrementos sobre los que actúa la siguiente losa tienen la ley de $\beta^\lambda$ y son independientes de esa losa. No se condiciona en el valor que se acaba de separar.

### 8.2. La velocidad media

Sea $m_t(\lambda)=\mathbb E(P_t\beta^\lambda)(0)$. Es finita por (Global), y el mismo corte da $m_{s+t}(\lambda)=m_s(\lambda)+m_t(\lambda)$. Para todo $t>0$ escribo $B_t$ para la sección en sus unidades naturales y $D_t(v)=B_t(v;0)+v^2$. Completar el cuadrado en $x=\lambda t+t^{2/3}w$ da exactamente
$$
 (P_t\beta^\lambda)(0)
 =t\lambda^2+\beta(\lambda t)
 +t^{1/3}\sup_w\{\widetilde\beta_t(w)+D_t(\lambda t^{1/3}+w)-w^2\},
 \qquad
 \widetilde\beta_t(w)=\frac{\beta(\lambda t+t^{2/3}w)-\beta(\lambda t)}{t^{1/3}} .
$$
El último browniano tiene varianza 2. Para todo corrimiento determinista $v$, (Par) aplicado a los cuadrados con primera coordenada en $[v+j,v+j+1]$ y segunda en $[0,1]$ da $|D_t(v+w)|\le Z(1+|w|)^{1/4}$ uniformemente en momentos, por suma ponderada en $j$. Se usa este control con $v=\lambda t^{1/3}$, sin exigir invariancia por traslación separada del primer argumento. El supremo tiene primera norma acotada uniformemente, por la parábola y el competidor cero. Resulta
$$
 |m_t(\lambda)-t\lambda^2|\le C t^{1/3}.
$$
Aplicar a $nt$, dividir por $n$ y usar aditividad prueba la igualdad. Poniendo $\lambda=u t^{-1/3}$ y volviendo a $B_t$ se obtiene la segunda parte de (Est).

La extensión a grandes duraciones importa para este argumento. Sumar $a(t-s)$ a un campo admisible conserva composición, incrementos de equilibrio e incluso la cota parabólica uniforme para $t-s\le1$. Cambia la respuesta media en unidades originales en $at$. Con $a\ne0$ deja de cumplir (Par) a duraciones grandes.

**Consumo posible.** En 74, L45–75, bastaría la ley de incrementos para $u=0$ del equilibrio ordinario en la escala elegida. La prueba directa de los niveles con deriva sigue sirviendo de control del signo. En la referencia se puede usar directamente [Matetski, Quastel y Remenik, versión 3, teorema 4.5(ii), p. 23](https://arxiv.org/pdf/1701.00018v3#page=23) junto con la representación de [Dauvergne y Zhang, ecuación (6) y §2.1](https://arxiv.org/pdf/2412.13032v3#page=12), para la entrada browniana independiente de difusividad 2. Ese inciso acredita la ley de incrementos. La identidad con el nivel absoluto requiere un argumento adicional, dado en 73, L7–43 o en §9 a continuación.

## 9. Candidata · Deducción de (Adj) con el nivel completo

En este apartado supongo 70, L5–32 para los dos campos. No uso 70, L34–40 ni una ley conocida del campo. Basta demostrar la comparación de la pareja ordinaria de $A$ con la pareja de $R$ **intercambiada y cambiada de signo**. El ancla vertical del segundo experimento se fija en el perfil de salida físico. Aplicando después la misma prueba a $R$ consigo mismo se recupera (Adj) para todo test boreliano no negativo.

### 9.1. Factorización de una excursión en variación total

En unidades de la losa, $Q\ge64$, $L_0=\sqrt Q$ y $D=L_0/8$. Para la duración considerada elijo como núcleo auxiliar el de la ley $R$ en esas unidades. Sean
$$
 U_0=(B_R\beta)(0)-\beta(-L_0),\qquad
 Z_0\sim\mathcal N(0,2(Q-L_0))
$$
independientes entre sí, con $B_R$ independiente de $\beta$. Pongo $\rho=\operatorname{Law}(U_0+Z_0)$ y $\check\rho=\operatorname{Law}(-U_0-Z_0)$. Para cualquiera de los dos campos, cualquier lista de 70, L114–126 y hasta con un acoplamiento sobre una lista mayor,
$$
 \left\|\operatorname{Law}(\mathrm{Trozo})-
       \rho\otimes\operatorname{Law}(W_0)\otimes\check\rho\right\|_{\rm TV}
 \le C_j(1+|\mathcal Y|)Q^{-j}.
 \tag{Excursión}
$$
Los tres factores son medidas de probabilidad genuinas.

En efecto, a longitud $L_0$ sea $v=(\widehat U,\widehat V)$ y $\widehat W$ la observación central localizada. Tomo $v^*=(U_0^{(1)},-U_0^{(2)})$ con copias independientes, independientes además de $W_0$. Por (Huecos) en el centro de un solo punto con $w=0$ se tiene, a todo grado fijo,
$$
 \mathbb E e^{uU_0}\,\mathbb E e^{-wU_0}
 =e^{L_0(u^2+w^2)+(u^3-w^3)/3}+O_{m,k}(L_0^{-k})
$$
para todo $k$. Los factores polinómicos en el producto se absorben aumentando el orden previo del error. Es crucial que el término cúbico cambie de signo bajo $w\mapsto-w$. Aplicar (Huecos) a la lista central y volver a localizarla como en §2 da, para cada multiíndice fijo $\nu$,
$$
 \left|\mathbb E[v^\nu\phi(\widehat W)]
       -\mathbb E[(v^*)^\nu]\,\mathbb E\phi(W_0)\right|
 \le C_{\nu,k}(1+|\mathcal Y|)L_0^{-k},
 \qquad |\phi|\le1 .
$$
Ambos pares de escalares tienen momentos de orden $m$ acotados por $C_m L_0^{m/2}$. Al añadir gaussianas independientes a los dos escalares en cada experimento, en el primero se obtiene (Trozo) por las extensiones reales de los huecos. En el segundo se obtiene el producto del enunciado. Taylor en la densidad como en §2 prueba (Excursión), también para centro de longitud cero. Esta comparación evita construir una distribución mediante inversión de la serie cúbica.

### 9.2. Una ley de lectura común para dos orientaciones

Escribo $H_0=h=z+\beta$, $H_1=P_dh=z+P_d\beta$. Para $e\in\{0,1\}$ tomo como pareja observada
$$
 (I,O)=((-1)^e H_e,(-1)^e H_{1-e}).
$$
Trabajo bajo la medida conjunta $dz\,d\mathbb P(\beta,P_d,\xi)$ restringida a $|I(x_0)|\le M$, dividida por $2M$. Para $e=1$ esta restricción depende del núcleo. A $(\beta,P_d,\xi)$ fijos, el cambio $z\mapsto w=I(x_0)$ tiene jacobiano absoluto 1. Por ello $w$ es uniforme e independiente de esa terna, cuya ley se conserva exactamente. Ambos perfiles tienen incrementos brownianos por separado. Sus diferencias en la malla se calculan reconstruyendo todos los niveles desde $w$. En particular para $e=1$ hay que restar la corriente física de $x_0$ al formar los incrementos de $H_1$. Se localiza también ese punto. El costo de reemplazo es $C_jHD^{-j}$. La variable $w$ se conserva sin modificar.

Considero el siguiente experimento de lectura ideal, con entrada lógica $I$ y salida lógica $O$. Parte de $w$. En cada celda leída sin cambio de perfil entrega los incrementos brownianos de la malla. En un salto $I\to O$ entrega un incremento de ley $\sqrt\ell\,\rho$ y en $O\to I$ uno de ley $\sqrt\ell\,\check\rho$. Aquí la notación significa multiplicar la variable por $\sqrt\ell$. Cada entrega es independiente del historial previo, dada la instrucción. Los valores absolutos se reconstruyen por adición. En particular este experimento se define para cualquier regla común que sólo use lo leído.

Para comparar el experimento físico con el ideal agrupo excursiones por el **perfil físico** $H_1$ en ambas orientaciones. Se usa el argumento de §3. Un tramo físico completo empieza con salto $H_0\to H_1$ y acaba con $H_1\to H_0$. Por (Excursión) sus datos se pueden comparar con el producto de un incremento de ley $\rho$, incrementos brownianos y uno de ley $\check\rho$, en unidades naturales. Durante una lectura física pura de $H_0$ los incrementos son exactamente brownianos. En $e=1$, al negar los niveles, el primer salto físico se vuelve un salto lógico $O\to I$ con ley reflejada $\check\rho$, y el último se vuelve $I\to O$ con ley $\rho$. Negar el vector browniano conserva su ley.

Hay dos bordes a controlar.

- Si se inicia en $H_1$, se empieza directamente una excursión con $a_0=x_0$. Se completa por la izquierda con $x_0-q$ sólo para tomar la **marginal** de (Excursión) en el vector central y el salto de retorno. Se descarta el primer escalar, sin condicionarlo. El valor inicial $w$ es independiente y reconstruye todos los niveles utilizados. Así se cubre incluso el cambio en la primera celda.
- Si se termina en $H_1$, se agrega y descarta el retorno, como en §3. Si toda la lectura ocurre en $H_1$, se descartan los dos escalares.

Para cada final posible se aplica la restricción por sus decisiones a la ley previa del tramo. En el experimento ideal esas mismas restricciones son compatibles porque los incrementos se pueden entregar independientemente a medida que se solicitan. En el físico se usa la lista localizada completa, con las separaciones de centros de §3. La cota de variación total para todo el historial frente al experimento ideal es por tanto
$$
 C_j\{H D^{-j}+(N+2)^2(1+H)Q^{-j}\}
$$
en cualquiera de las orientaciones. El paso adicional permite la excursión inicial sin salto. No se ha intentado construir la antigua entrada como función local de los incrementos de la salida.

### 9.3. Comparación inversa y telescopio

Con la misma notación defino
$$
 K_M^{(e)}(P_d;F,G)=
 \mathbb E\!\int_{\mathbb R}
 \mathbf1_{\{|I(x_0)|\le M,\ I\ge F,\ O\le G\}}\,dz.
$$
Sin la restricción en el ancla escribo $K^{(e)}_d(P;F,G)$. Para $e=0$ recupero las pruebas originales. Las buenas oscilaciones de §4 valen para $I,O$ en las dos leyes normalizadas. La diferencia puntual cambia de orden y signo sin cambiar de módulo. Los incrementos de $I$ tienen ley browniana y son independientes del nivel inicial y las formas externas. Por tanto las dos condiciones opuestas y los umbrales verticales del falso rechazo se aplican literalmente a $I,O$. La comparación de ambos historiales con el mismo experimento ideal da
$$
 \mathbb E_*|K_M^{(0)}(A_d;F,G)-K_M^{(1)}(R_d;F,G)|
 \le C d^{6/5}.
 \tag{Barreras inversas}
$$
Esta cota usa sólo las estimaciones originales de §4. El refuerzo de §7 también es aplicable.

Para la medida vertical completa hay dos identidades puramente algebraicas,
$$
 K_d^{(1)}(P;F,G)
 =K_d(P;-G,-F)
 =\mathbb E\mu\{k\ge P_d^\top F,\ k\le G\}.
$$
La primera proviene de $-P_dh\ge F$ y $-h\le G$. La segunda usa $k=-h$, que conserva $\mu$, y el orden. Se mantiene la definición de $J(s)$ de 72, L19–22. Ahora por composición,
$$
 J(s)=\mathbb E K_d^{(0)}(A;F,G),\qquad
 J(s+d)=\mathbb E K_d^{(1)}(R;F,G),
 \qquad J(T)=K_T(R;-g,-f).
$$
En el segundo término, antes de recortar los niveles se tiene $I=-z-P_d\beta$ y $O=-z-\beta$. Los dos puntos activos conservados vuelven a forzar $|z|\le Z$. En $Z\le L^{1/2}$ la parábola domina en el exterior y $|I(x_0)|\le C L^{5/4}<M$ por (Salida). En el complemento se usa la misma longitud $2Z$ de §5. Así el cambio de ancla no cuesta un error de tamaño $\sqrt\ell$ por paso. Sería insuficiente estimar la diferencia de los dos intervalos de truncación por sí sola.

Por (Barreras inversas), el telescopio y la continuidad en los parámetros,
$$
 K_T(A;f,g)=K_T(R;-g,-f).
$$
Aplicándolo con ambas leyes iguales a $R$ se llega a $K_T(R;-g,-f)=K_T(R;f,g)$. Por §6 se deduce la transición ordinaria entre $A$ y $R$. Aplicar la comparación a cualquier campo consigo mismo da además su propia simetría integrada.

### 9.4. Recuperación de (Adj) para todos los tests

Para un campo $P$ considero las dos medidas de pares $(h,P_T h)$ y $(-P_T h,-h)$ cuando se integra $\mu(dh)$ con núcleo independiente. Acaban de identificarse en todos los rectángulos $\{h_1\ge f,\ h_2\le g\}$ con listas finitas de puntos y alturas racionales. En
$$
 B_n=\{h_1(0)\ge-n,\ h_2(0)\le n\}
$$
ambas son finitas por (Longitud). Los rectángulos racionales restringidos a $B_n$ son estables por intersección, incluyen $B_n$ y generan la traza boreliana en el producto de los dos espacios de perfiles continuos. Al crecer $n$ se cubre todo ese espacio. La igualdad resultante de medidas, cambiando en la segunda $k=-h$, es exactamente
$$
 \int\mu(dh)\,\mathbb E\Psi(h,P_T h)
 =
 \int\mu(dk)\,\mathbb E\Psi(-P_T(-k),k)
$$
para cada $\Psi$ boreliana no negativa, con el nivel absoluto incluido. Esta deducción depende de la composición y de la independencia de las losas, además de la comparación local.

## 10. Candidata · Tubos con error pequeño de altura

Retengo los cuantificadores, la localidad y las independencias de (Tubos) de 70, L27–32. Reemplazo la probabilidad de desacuerdo por
$$
 \mathbb E\min(1,|\widehat X(y)-X(y)|)\le C_jD^{-j}
 \qquad(j>0).
 \tag{Tubos aproximados}
$$
Se puede seguir truncando $\widehat X$ a $[-D,D]$, con error adicional a lo sumo $\mathbb P(|X|>D)$. Bajo esta hipótesis la conclusión de comparación de 70–72 y el argumento de §9 aún se obtienen, modificando la clase de tests en la fase intermedia y regularizando las observaciones. No afirmo (TV) para las observaciones localizadas sin regularización. Una pequeña perturbación de cada observación puede alterar por completo un test boreliano, por ejemplo si se redondea a una red discreta.

### 10.1. Momentos con tests Lipschitz

Escribiendo $\delta=\widehat X-X$, en $|\delta|\le1$ se tiene $|\delta|^p\le|\delta|$ para $p\ge1$. En $|\delta|>1$ se usa Cauchy–Schwarz, la norma $2p$ de crecimiento a lo sumo lineal en $D$ y la probabilidad de orden inverso arbitrario. Resulta $\|\delta\|_p\le C_{p,j}D^{-j}$ para todo $p,j$ fijos. Las sustituciones polinómicas del ciclo de §1 sobreviven por Hölder. En §2 se restringe primero a tests Lipschitz del vector central, para la norma máxima. Como
$$
 \|\widehat W-W\|_\infty
 \le 2\max_{y\in\mathcal Y}|\widehat X(y)-X(y)|,
$$
el error de cada momento contra el test queda acotado por
$$
 C_{m,k}(1+|\mathcal Y|)L_0^{-k}
 \big(\|\phi\|_\infty+\operatorname{Lip}_\infty(\phi)\big)
$$
usando la suma de las normas de los errores por punto. Esto se aplica a la comparación con el vector independiente de §9.1 y a la relocalización en cualquier lista mayor.

### 10.2. Regularización de los incrementos entregados

Se colocan los puntos centrales en orden, $a=y_1<\cdots<y_n=b$, permitiendo $n=1$. De (Trozo) se usa el vector de **incrementos sucesivos**
$$
 (U_Q,\ W(y_2)-W(y_1),\ldots,W(y_n)-W(y_{n-1}),\ V_Q),
$$
con la versión localizada en el experimento físico y la correspondiente versión producto en el ideal. A cada coordenada, en unidades de la losa, se le suma un ruido independiente uniforme en $[-\eta,\eta]$, $0<\eta\le1$. El signo lógico se puede aplicar antes o después pues el ruido es simétrico. Se agrega el mismo tipo de ruido también a cada incremento leído en el perfil físico $H_0$. Se toman ruidos frescos e independientes de todos los otros datos, uno por entrega elemental. Puede fijarse de antemano un arreglo de ruidos por celda, tipo y subintervalo o salto posible.

Un test de módulo uno de este vector, promediado en los ruidos, es Lipschitz en $W$ con constante $\le2n/\eta$, uniformemente en los dos escalares. En efecto la variación total entre dos uniformes trasladadas un valor $r$ es $\le |r|/\eta$ en la convención de §2. Se suman las diferencias de los productos y cada incremento cambia en a lo sumo $2\|W-\widetilde W\|_\infty$. Al integrar contra la derivada de orden $\nu$ de la densidad gaussiana de las extensiones, la suma de la norma suprema y la constante de Lipschitz en $W$ queda acotada por $C_\nu Q^{-|\nu|/2}(1+2n/\eta)$. El resto de Taylor sólo usa el módulo del test. Así la versión regularizada de (Excursión) en incrementos tiene distancia en variación total a lo sumo
$$
 C_j(1+n)^2(1+\eta^{-1})Q^{-j}.
$$

En el lector se reconstruyen los niveles sumando los incrementos regularizados a partir del nivel inicial sin ruido. Para un itinerario determinado los ruidos de tramos diferentes son independientes. Para finales posibles de una excursión las observaciones comunes antes de decidir el final usan los mismos ruidos de la lista completa. Los argumentos de §3 y §9.2 dan una distancia frente al lector ideal regularizado de a lo sumo
$$
 C_j(N+2)^2(1+H)^2(1+\eta^{-1})Q^{-j}.
$$
Se compara aquí directamente el historial físico **localizado y regularizado** con el ideal regularizado. No se necesita una cota de variación total entre los historiales físicos exactos y regularizados.

### 10.3. Enlace con las barreras exactas

Tomo $\eta=\ell^{20}$. Con los parámetros originales y $j=5000$ el exponente de la última cota es al menos $50-2-20.02-20=7.98$. Con probabilidad de excepción menor que cualquier potencia de $\ell$, todos los errores de corriente en la malla en unidades naturales son a lo sumo $\ell^{20}$. Basta usar Markov en (Tubos aproximados) y $C_jH\ell^{-20}D^{-j}$ con $j$ elegido después de la potencia deseada. Para cualquier recorrido, cada incremento físico cambia en a lo sumo $3\sqrt\ell\,\ell^{20}$ al localizar y agregar el ruido. Se hacen a lo sumo $C(1+H)$ entregas. Por tanto en ese evento, simultáneamente para todas las decisiones, cada nivel mostrado dista del nivel verdadero correspondiente en menos de $\ell^3$.

Exijo oscilaciones conjuntas verdaderas $\le\alpha/2$, con el mismo costo rápido. Las certificaciones desde el nivel mostrado son válidas pues $\alpha/2+\ell^3\le\alpha$. Para los dos umbrales **globales** de la malla exacta excluyo que la traslación vertical correspondiente esté a distancia $\le3\ell^3$ de su umbral. Se paga $C\ell^3$ por integración vertical, una vez para cada perfil. Si las restricciones continuas valen, todas las comparaciones de malla leídas con el ruido pasan fuera de esas franjas. Si el lector acepta, las comparaciones certificadas son válidas y en las leídas el error es $\le\ell^3$. Fuera de las franjas, esto fuerza las restricciones continuas. El único falso rechazo restante es por seguridad. El nivel mostrado dista de la entrada verdadera en el extremo de la celda en a lo sumo $\alpha$, como en §4. Se conservan las ventanas y condiciones opuestas de ese apartado.

Se recupera el costo $O(d^{6/5})$ y el telescopio. También se pueden excluir las dos franjas integrando el nivel inicial como en §7, pues cada umbral es afín en ese nivel con coeficiente unitario. Para los parámetros variables de §7 se mantienen $\eta=\ell^{20}$ y $\varepsilon$ pequeño, eligiendo después $j$. En 75, L60–72 se formula una verificación más fuerte con igualdad fuera de una excepción. El argumento presente permite un insumo local más débil en otros casos.

## 11. Candidata · Alcance del semigrupo para datos deterministas

Se puede extender la conclusión de 72, L67–76 a cualquier dato determinista $f\in\mathrm{UC}_0$ de la ecuación (2) de Dauvergne y Zhang, aun sin identificar primero la ley conjunta del campo. Para cada $\epsilon>0$, $f(x)\le C_\epsilon+\epsilon x^2$. Por (Global), para cada $T>0$ y destinos en un compacto el máximo se toma en un compacto común por comparación con un punto activo. Esto da continuidad de $P_T f$ en el destino. Además, el residuo de (Global) se acota por $C_{\epsilon,Z}+\epsilon x^2+C_Z(1+|y|)^{1/4}$. Al maximizar $2\epsilon x^2-(x-y)^2/T$ con $2\epsilon T<1$ se obtiene $2\epsilon y^2/(1-2\epsilon T)$. Al bajar $\epsilon$ a cero se concluye que $P_T f$ vuelve a pertenecer a $\mathrm{UC}_0$.

En cada celda cerrada de las mallas diádicas de la recta elijo un maximizador de $f$ si su máximo es finito. Enumero los puntos elegidos y tomo $f_n$ igual a $f$ sobre los primeros $n$ e inactivo fuera, empezando por un punto activo. Para cualquier $x$ activo existen puntos elegidos que tienden a $x$ con valores $\ge f(x)$. Por continuidad del núcleo $P_T f_n(y)\uparrow P_T f(y)$ para cada $y$. Si la lista es finita se mantiene fija al agotarla. Hay convergencia uniforme en compactos por monotonía y continuidad. Las transiciones coinciden para cada $f$ por la conclusión para listas finitas.

Para precisar el uso como semigrupo, el mapa de $(f,B)$ al máximo en $|x|\le m$ de $f(x)+B(x;y)$ es medible para $y$ fijo. La condición de superar o igualar un nivel es cerrada por extracción en ese compacto y paso al límite en el hipógrafo con el nivel requerido. Tomar el supremo en $m$ y usar destinos racionales da la medibilidad de la salida continua sobre los núcleos con (Global). Las losas sucesivas son independientes, la acción se compone y el perfil en cada tiempo determinista está en el dominio. Por desintegración sucesiva se obtienen iguales leyes de la evolución de una misma entrada determinista a cualquier lista finita de tiempos. Para datos aleatorios comunes independientes de todos los núcleos se integra esa conclusión. Este paso no da por sí mismo el acoplamiento de evoluciones desde distintas entradas en un mismo ambiente. La identificación de ese acoplamiento para la referencia del paisaje proviene del teorema contrastado en §6.
