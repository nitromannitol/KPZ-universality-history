# Dictamen independiente sobre las secciones 27 y 28

15 de diciembre de 2026 · BD bilateral · Santiago de Chile

## Alcance y decisión

Examiné el Teorema 27.1, su preparación geométrica y la prueba completa por recuperación. Usé el corte congelado `prueba_kpz/historial/articulo_20261215_1216/`. Verifiqué las 57 entradas de `SHA256.txt`. Los números de línea remiten a los archivos de ese corte. Los dos originales revisados tienen las siguientes huellas SHA-256.

- `sections/27_switching.tex` · `28c995dfbbfccc3db1bdbe20289f1a9b0b7fe506d40b76064ab3682398ca8961`
- `sections/28_recovery.tex` · `2d239daa2cae62846dea1b66194970ecbaf44517cdc0cd9a7095060102c04756`

**Dictamen favorable en el alcance enunciado.** No encontré un contraejemplo al teorema ni una implicación sustantiva pendiente en estas dos secciones. Reconstruí el argumento usando las premisas anteriores del propio artículo, en especial las de §§18–19 y 21–26. La condición de aumento estricto, las prohibiciones futuras y la cuadrícula absoluta cumplen funciones diferentes y las tres son indispensables en la prueba actual. Al final propongo precisiones de exposición y doy contraejemplos a dos simplificaciones del argumento.

El resultado es una cota para cada elección determinista de los dos grupos no vacíos y sus pagos reales, con constantes uniformes en esos datos y localmente uniformes en el precio interior. La ley es la del equilibrio bilateral con relojes ordinarios, observando en ella la separación de los caminos extremos. La posición y el tiempo de separación se eligen en esa misma realización. La cota por potencia de $n$ se refiere a que haya demasiadas escalas malas en un intervalo logarítmico. La cota permite excepciones y no controla por sí sola el fracaso en un índice prefijado. El resultado tampoco da un suceso común a todos los pagos escogidos después de ver la muestra, ni una cota condicional dado el lugar y tiempo de separación.

La revisión alcanza la aplicación a las preferencias de §29 y el uso ulterior de esa estimación de frecuencia. No constituye un dictamen global sobre la identificación del paisaje ni una revisión independiente completa de todos los teoremas anteriores. Las premisas probabilísticas necesarias aquí tienen argumentos internos. Las menciones históricas a otros modelos no intervienen como hipótesis.

## 1. Dependencias y convenciones

1. De §§1 y 3 se necesitan los conos finitos, el corte por la cara posterior de la marca, la operación de mínimo y máximo y la independencia del perfil estacionario respecto de los relojes posteriores a un tiempo **determinista**. Una marca se asigna a la columna de llegada. Un salto que gana cero la usa igualmente. Un camino puede ignorar marcas. Estas convenciones justifican tanto la sustitución de segmentos como la lectura exterior de un problema con prohibiciones. En los máximos se usa $H$ con valor $-\infty$ en caso de inaccesibilidad.
2. Las estimaciones espaciales y las de pendientes de §§5–15 entran por el control de los perfiles, de las semillas y de los orígenes. El orden relevante de dependencias pasa por el control preliminar con logaritmo, la eliminación de facetas, las cotas de contactos, el control espacial de §13 y la duplicación de §14. Las unidades de §18 son $B_T=1/h_T$, $R_T=B_T^2$ con $T h_T^2 U(r,h_T)=1$. Para $T$ grandes, $B_T$ es creciente por la estricta monotonía en $h$ de $h^2U(r,h)$. Se usan $B_T\ge dT^{1/4}$ y
   \[
   d(T/t)^\theta\le B_T/B_t\le C(T/t)^\Theta,\qquad
   0<\theta\le1/4,\quad \theta\le\Theta<1/2.
   \]
   Ningún cálculo de §§27–28 requiere la identificación posterior de los exponentes con los de KPZ ni una hipótesis de curvatura estrictamente positiva.
3. Las ganancias de §§16–17 alimentan la anticoncentración de §22 y la modificación de §§25–26. El sesgo negativo de una recta en §17 alimenta la estimación de itinerarios de §21. Su prueba repite en tiempo determinista la optimización hacia un destino conocido al revelar el futuro de la losa. La comparación $\sqrt m\gg m^\Theta$ es estricta. La cota de itinerarios y el conteo de ramas se basan en llegadas **en tiempo físico**, también cuando el problema se lee al revés. El argumento de testigos disjuntos está demostrado en §2 y no presupone independencia de dos visitas a una columna.
4. De §§18–19 importa la parte discreta, con ambos lados de los saltos y accesibilidad en compactos separados en tiempo. El control de segmentos de §18 resulta en variables que pueden elegirse medibles en sus propias losas. En §19 se pide una cota simultánea para el núcleo sin piso. La interpolación por sí sola no bastaría. Los resultados sobre geodésicas del límite en §20 y el corolario de unicidad de §22 no se usan en esta prueba.
5. El conteo de §21 da la cota superior de coalescencia y el control de **todos** los orígenes óptimos hacia ventanas deterministas. §23 permite interrogar una lista en una posición seleccionada por otra en la misma losa. §24 convierte estimaciones a centro fijo en control de frecuencia para centros de una lista polinómica. Del §26 se usa la primera construcción, líneas 10–110, derivada de §25. No hace falta el dispositivo de dos niveles de la Proposición 26.1. No encontré una dependencia circular con la respuesta, la compresibilidad ni la aproximación browniana posteriores.

## 2. Geometría antes de modificar los relojes

**Valores y elecciones extremas (§27, líneas 15–64).** Escribo $A(\pi)$ para la recompensa física. De $E(t,i)=h_i(t)+ri-tv(r)$ se deduce, para un camino hasta $(y,0)$,
\[
 E(t,i)+Z(\pi)+a_y^e=h_i(t)+A(\pi)+ry+a_y^e.
\]
Por tanto $a_y^e=b_y^e-ry$ da exactamente el máximo físico deseado. El centrado de $Z$ se suma al cortar. El mínimo y el máximo de dos trayectorias conservan la suma de premios terminales cuando el grupo es común. Si los dos grupos son distintos y están ordenados, cada terminal queda en su grupo al ordenar. En ambos casos las desigualdades de optimalidad fuerzan igualdad para cada trayectoria ordenada. Con la misma convención extrema esto implica el orden punto a punto. La sustitución de una parte más extrema de igual valor justificaría una elección más extrema en el problema completo, lo cual prueba la consistencia, incluso con empates.

Los extremos del intervalo terminal coalescen hacia el pasado casi seguramente. Sus trayectorias acotan las de los dos ganadores por el orden anterior. En el sentido físico, una vez distintos no vuelven a encontrarse porque una reunión impondría igualdad de los prefijos. En la primera separación una sola columna recibe la marca, por lo que salen a distancia uno. Esta construcción es válida para grupos con huecos y para pagos reales sin restricción de magnitud.

Para $t\le s$, seguir $Y$ hasta $s$ da $D(t)\le D(s)$, también si el segundo costo es infinito. Si un óptimo $W$ desde $Y_t$ al grupo 1 pasa por $Y_s$, entonces
\[
 F_1-D(t)=E(t,Y_t)+Z(W|_{[t,s]})+P_s^1(Y_s)
 \le E(s,Y_s)+P_s^1(Y_s)=F_1-D(s).
\]
Corresponde usar la misma cara de $s$ en todos los términos. De aquí, $D(t')>D(t)$ excluye toda reunión desde la cara posterior de $t'$ y en ambas caras de marcas posteriores. No se necesita que $t'$ sea un tiempo de parada. Del orden con posiciones iniciales ordenadas hacia el mismo grupo y con terminales ordenados desde una misma posición se obtiene $X\le W(t)\le Y$. Volviendo a comparar en $t'$ se obtiene $W(t)\le W(t')$ en el dominio común cuando $D(t')<\infty$.

**Localización (§27, líneas 87–128).** Al tiempo retrospectivo $T=n^{b'}$ la unión sobre $O(n^M)$ terminales cuesta a lo sumo
\[
 C_p n^M (R_T/n^\beta)^p\le C'_p n^{M-p(\beta-2\Theta b')}.
\]
El exponente puede hacerse arbitrariamente negativo. Los centros característicos tienen la separación de sus terminales y los dos errores de $n^\beta/4$ no pueden cerrarla. A la edad $n^K$, la probabilidad de dos orígenes extremos distintos es a lo sumo $C n^{M-K/2}$. Basta $K>2M+4$ y el cono a esa edad da la cota espacial tras sumar sobre los terminales. Así se puede trabajar con una lista determinista de $O(n^{2K+1})$ centros enteros y $O(N)$ valores de $h$, donde $N=\log_2 n$. La unión polinómica se paga en la preparación con error de orden arbitrario. En la anticoncentración posterior el argumento evita pagarla de nuevo.

Como $b'>b$, se tiene $bN\le h-4$ para $n$ grande. Para cada $j$ de la ventana extendida, $4S_j\le2^{h-2}\le |u|/4$. El desplazamiento de $u$ a $u_0=\lfloor u\rfloor$ cuesta menos de una unidad de tiempo. Las posiciones de ambas salidas están a distancia $O(1/R_j)$ del eje en las coordenadas del centro. Todas las holguras temporales se conservan uniformemente porque $S_j\ge n^a$.

## 3. Preparación simultánea y sesgo de selección

**Control de frecuencia (§24).** La preparación no aplica una estimación puntual en un centro aleatorio. Para cada centro fijo hay tres cuentas.

- Las variables $V_k$ de los anillos temporales diádicos son independientes en $k$. Una de ellas ocasiona a lo sumo $\mathbf1_{\{V_k>L_0\}}(3+16\log_2^+(V_k/L_0)/\theta)$ fallos. Para un parámetro exponencial fijo, los momentos de todos los órdenes de $V_k$ hacen tender el momento exponencial de esa cuenta a uno, uniformemente en $k$. En la concatenación, el exponente $\theta(1-2\xi-1/16)>3\theta/4$ permite sumar las piezas pequeñas, conservando un descuento proporcional a $\Delta^{-\theta}$ por unidad de diámetro.
- Para el perfil al tiempo $u_0-4S$, el argumento de los precios a ambos lados encierra los incrementos de equilibrio entre los de las dos rectas de nivel cero. En las comparaciones entre edades, la diferencia de centros es al menos de orden $s_k\mu 2^{-\lambda k}$ restando $L$, y la norma $L^p$ del error es a lo sumo $C_p s_k\mu(b2^k)^{-\alpha\theta}$ en la notación de §24. Como $\lambda<\alpha\theta$, los fallos se suman en $k$ a cualquier orden aumentando el momento. Las comparaciones con el equilibrio sólo se necesitan eventualmente, casi seguramente. Los testigos de fracaso que se cuentan son de relojes en tiempos finitos. El intervalo asignado $[j,j+h]$ contiene en escala logarítmica su alcance temporal. Al extraer intervalos disjuntos por longitud decreciente se pierde como máximo un factor tres en la suma de cardinalidades. Las probabilidades $C_p2^{-p(h+1)}$ compensan la suma sobre las longitudes al tomar primero el parámetro exponencial, luego el orden $p$ y finalmente $L_0$ grande.
- En los ensayos unilaterales de §27 los intervalos tienen extremos relativos $0.2,0.9$. Se pueden separar por residuos módulo tres, pues $8>0.9/0.2$. Para un conjunto fijo de $m$ ensayos de un residuo, la probabilidad de que fallen todos es a lo sumo $p^m$ condicionando sucesivamente en la dirección correspondiente. Los ensayos desde el pasado y desde el futuro se pagan por separado. No se multiplican sus probabilidades en el mismo intervalo. Se pueden agrupar las pruebas de todas las ventanas de un mismo tipo en una familia y reducir sus errores individuales después de fijar el número de ventanas.

**Oferta y truncación (§27, líneas 130–173).** En un índice regular con $D_j\le B_j$, el camino que sigue a $Y$ hasta $t$ y después a $W(t)$ tiene déficit hasta su terminal $y$ igual a
\[
 D(t)-[F_1-E(0,y)-a_y^1]\le D_j.
\]
La descomposición en déficits no negativos permite usar esta cota en la parte hasta $0.9$, aunque el terminal esté muy fuera de la caja temporal. Con un extremo acotado, §24 da confinamiento, la cota inferior $-CB$ de la recompensa corregida en cada segmento y el módulo de diámetro $C((1+l)/S)^\theta$. Esto se aplica a todos los candidatos a rival, incluidos los elegidos según otras escalas.

Para $t\in u_0+S[0.4,0.65]$, sea $z$ un punto a distancia a lo sumo $R$ de $Y_t$. Al conectar $z$ con la posición de $W(t)$ en $0.9$, el costo adicional es a lo sumo $2C_1B+|E(t,z)-E(t,Y_t)|$ por los dos valores del núcleo. Se agrega $D(t)$ para el grupo 1. Para el grupo 2 se conecta a $Y$ y la pérdida inicial es cero. El mismo argumento sirve para cualquier destino posterior a $0.9$ cuyo óptimo de equilibrio pase por el segmento de $Y$ hasta ese corte. Por ello se puede escoger después el destino auxiliar de §28 sin hacer un nuevo ensayo de probabilidad.

Todo optimizador desde tal $z$ a cada grupo tiene déficit hasta su propio terminal a lo sumo $CB$, pues el premio de ese terminal más su altura no supera $F_e$. Esto acota sus posiciones en $0.9$ en un compacto determinista más grande. De modo análogo se confinan hacia atrás los prefijos de equilibrio hasta $0.2$. Restringir las listas a esos compactos conserva los valores y la elección extrema en las consultas efectivamente usadas. No se condiciona en que la restricción haya funcionado.

**Protección de los prefijos y sufijos (§27, líneas 175–230).** La aplicación de §23 requiere cuidar la información usada por cada lista.

| Ensayo | Datos fijados antes de leer la losa $[0.2,0.9]$ | Consecuencia en la muestra preparada |
|---|---|---|
| Rival a la izquierda | Perfil de equilibrio reanclado en $0.2$, truncado, dado el pasado | Algún corte de $[0.47,0.54]$ tiene separación mayor que $dR$ para cada rival retenido |
| Prefijo | Dos copias de la misma lista en $0.2$, dadas por el pasado | Todos los sitios de la banda en $t_-$ tienen el prefijo de $Y$ hasta $0.3$ |
| Sufijo hacia 1 | Pareja $(P^2,P^1)$ en $0.9$, dados los relojes desde ese corte en adelante | Todos los sitios de la banda en $t_+$ tienen el sufijo de $W(t_+)$ a partir de $0.8$ |
| Sufijo hacia 2 | Pareja $(P^2,P^2)$ con la misma información futura | Se obtiene el sufijo de $Y$ a partir de $0.8$ |

Los puntos consultados son respectivamente la posición de $Y$ en $0.9$ en lectura directa y en $0.2$ en lectura inversa. Son admisibles porque la proposición de estabilidad cuantifica simultáneamente sobre todas las consultas de salida y todas las parejas cercanas a su posición intermedia. La truncación en $0.9$ conserva también la elección de $Y$ hacia el grupo 2 desde su sitio en $0.2$. El acuerdo en un corte extiende el acuerdo al prefijo o sufijo entero por sustitución en el problema original. Las listas se fijan juntas cuando proceden del mismo futuro y el ensayo con listas vacías se reemplaza por el ensayo por defecto de §24.

Revisé dos posibles sesgos en §23. En la exclusión del rival, fijar la tupla completa de usos por la fórmula de inserción mantiene el indicador de que fue elegida. El indicador decrece al agregar otros puntos, pues quitar competidores deja disponible la tupla y conserva su prioridad. Para un rival izquierdo, la condición de representar la última consulta del grupo se calcula en el lado derecho sobre dicho indicador, por orden de las consultas mayores. Un rival estrictamente izquierdo en ambas caras usa sólo el fondo izquierdo, ya que una marca en común daría reunión. La asociación con el indicador decreciente permite acotar por el costo del rival en ese sector fresco. El costo $\exp(CAm^\Theta-\kappa m)$ domina al tomar $m$ fijo grande y después $d$ pequeño. Sólo se paga el número esperado de representantes. En la prueba de estabilidad, las consultas de referencia se recuperan prohibiendo la franja aislada y conservando representantes con el control de tubo y recompensa. Esa lista queda medible en el exterior y tiene esperanza acotada por §21. El módulo de §19 se usa para una inclusión de sucesos antes de aplicar la cota condicional de §22. Tampoco ahí se condiciona en la consulta elegida.

**Orden de constantes y cuadrículas (§27, líneas 193–262).** Un orden que funciona es el siguiente.

1. Fijar el compacto de precios y su reflejo, $M,\beta,a,b,b',K$, los exponentes, el presupuesto de excepciones y el error requerido por familia de pruebas. Fijar las cotas de §24 y los primeros compactos.
2. Elegir $C_1$ para el núcleo del puente y ampliar los compactos de truncación. Fijar $C$ cubriendo los módulos, las recompensas y las envolventes de ambas caras tras la traslación acotada del eje.
3. Elegir $d$ por exclusión de rivales y luego $\omega$ por el módulo de diámetro. La ventana que comienza en la cuadrícula inmediatamente anterior al corte de separación está a distancia temporal a lo sumo $\omega S$ del corte en todas sus posiciones cuando $0<\zeta<\omega$. Su ancho total conserva una distancia al rival mayor que $dR/2$, con ambas caras de las marcas.
4. Con a lo sumo $2+0.25/\omega$ ventanas, elegir $\rho$ por estabilidad, con $20\rho<\min(1,d/4)$. Las fracciones de consulta tienen holguras fijas y las escalas de una losa de duración $0.7S$ son comparables a las de $S$. Así se elige $\rho$ antes de $\zeta$, comprobando sólo las ventanas de la duración definitiva.
5. El centro espacial más próximo dista a lo sumo $\rho R/40$ en la coordenada transversal. Reducir $\zeta$ hasta que el movimiento de $Y$ en la ventana sea menor que $\rho R/3-\rho R/40$. Los extremos de la banda de radio $10\rho R$ están a menos de $20\rho R$ de $Y$ en cada cara. El rival y cualquier camino más a la izquierda evitan la franja cerrada. La envolvente de §24 pasa a los dos perfiles con una sola constante aditiva, ya que el centro de la franja sigue en un compacto determinista en las unidades de la caja.
6. El número de franjas por centro e índice queda acotado por una constante que depende de $\omega,\rho$ y de los compactos, independiente de $\zeta$. Reducir $\zeta$ más si es preciso para el costo total de los ensayos de §26. Ello fija $p_*>0$ y $H<\infty$. Elegir después la separación mínima $H_0$, los umbrales de pesos y por último $n$ grande. Una constante $p_*$ muy pequeña encarece cada franja, pero precede al umbral de pesos.

En §26, el suceso local $E$ de §25 está dentro de la franja. Las conexiones del requisito (v) fallan en un suceso decreciente y su costo condicionado en $E$ conserva potencias arbitrarias de $\zeta$ por la cota polinómica de §25. Dado $E$, el costo de visitantes lejanos se absorbe gracias a $a_*k\to\infty$ en las unidades de esa sección. La probabilidad de $E$ permanece acotada inferiormente a $\zeta$ fijo y $S$ grande. Sea $Q$ la probabilidad de fracaso de las restantes condiciones dada la parte exterior de la misma losa y $E$. Entonces $\mathbb E Q\le C_p\zeta^p$ por independencia de $E$ y del exterior. Fuera de $\{Q>1/2\}$, un relleno ordinario tiene probabilidad al menos $\Pr(E)/2$ de éxito. Esta es la propiedad exterior que se usa en §28. El perfil original y los pagos futuros sólo intervienen en la comparación determinista posterior.

## 4. Primera integración con las franjas fijas

En §28, líneas 14–88, fijo $h$, los índices, los pesos, los retardos y la lista geométrica $\mathcal K=(K_j)$. Para abreviar escribo $a_j=t_-(j)$ y $b_j=t_+(j)$. Se puede tomar como tiempo común $T_*=-n^{K+3}$ para $n$ grande, anclar allí el perfil e incluir el pasado anterior por completo. Los testigos de §24 que llegan arbitrariamente lejos en el pasado están así cubiertos. Ningún dato posterior al anclaje que dependa de las franjas se incorpora al exterior.

Si $i<j$ son selecciones sucesivas, entonces
\[
 b_i\le u+S_i,\qquad
 \tau_i\le u+S_{j-4}<u_0+0.2S_j,\qquad
 D(b_i)\le D_i<D(\tau_i).
\]
Así $W(b_i)$ ya es estrictamente izquierdo en toda la zona de prueba de $j$. Cada continuación aún más temprana está a su izquierda o coincide, por el orden demostrado antes. El primer camino $X$ evita todas las franjas y $W(b_i)$ evita todas las posteriores a $i$. Esto último es la propiedad que evita exponer información de las futuras modificaciones.

Sea $\mathcal O$ la historia y todos los relojes exteriores a la unión. Para cada $j$ sea $\mathcal F_j^{\rm ext}$ la información exterior sólo a $K_j$ con la misma historia. Defino $V_0$ prohibiendo contacto con $K_j$ y todas las franjas posteriores, y $V_1$ exigiendo cruzar $K_j$ por dentro y manteniendo las prohibiciones posteriores. Ambos problemas son hacia el grupo 1. El valor $V_0$ es $\mathcal F_j^{\rm ext}$-medible. Para $V_1$ el pago exterior a dos posiciones de cara $x,y$ es explícitamente
\[
 f_j(x,y)=E(a_j,x)+P^{1,\text{evitar posteriores}}_{b_j}(y).
\]
Se permite toda conexión interior entre esas caras. En las cuadrículas temporales deterministas casi seguramente no hay marcas. Un camino que evita una franja en ambas caras de cada salto nunca usa una marca de ella, y sigue siendo admisible tras cualquier relleno ordinario.

Sobre $\mathcal E$, $V_0=F_1$ por $X$ y $V_1\le V_0$. La concatenación del prefijo de $Y$ hasta $b_j$ con $W(b_j)$ cruza por el tercio central y vale
\[
 F_1-D(b_j)\ge F_1-D_j>V_0-2^{-w_j}B_j.
\]
La última desigualdad es estricta por la unidad en la condición de pérdida. Llamo $A_j$ al suceso de que $V_0$ sea finito, $V_1\le V_0$ y exista una conexión central que supere este umbral. Sólo estas condiciones se conservan al integrar.

La Proposición 22.1 se aplica con ancho relativo $\rho$, duración relativa $\zeta$ y margen $b=2^{-w_j}\ge1/B_j$. En su notación, $m=\lfloor a_0\zeta b^{-1/\Theta}\rfloor$ crece al aumentar el peso. Al fijar $w_0$ grande se garantizan simultáneamente $m^{-\nu}\le\min(\rho,\zeta)$ y la cota mínima para $m$. Además $B_j^{1/\Theta}\le C S_j$ y $s=\zeta S_j/m\ge d/a_0$, por lo que la menor resolución física admitida satisface los requisitos incluso si $s$ queda acotado. El factor $\zeta^{-1/2}(b+\sqrt\rho)$ se absorbe en $C_0$.

En la demostración de esa proposición el costo de conectar las dos caras centrales con $\lfloor\sqrt m\rfloor$ pasos es $o(mB_s)$ por la razón $O(m^{-(1-\Theta)/2})$ antes del pequeño factor de tolerancia. La anchura en las unidades largas excede $d m^{\theta-\nu}$, mientras que la anchura por paso es $O(m^{\Theta-1/2+2\Theta\nu})=o(1)$. El testigo tiene entonces al menos $m/2$ pasos moderados salvo error de orden arbitrario. Variar una caja de un paso moderado conserva los dos extremos y por tanto $f_j$, y gana al menos $B_s>bB_j$. La varianza de la suma de indicadores centrados y normalizados se acota por el número $O(m(1+\rho R_j/R_s))$ de cajas, por solapamiento acotado. Con $R_j/R_s\le Cb^{-2}$ resulta
\[
 \Pr(A_j\mid\mathcal F_j^{\rm ext})\le C_0\,2^{-\gamma w_j},
 \qquad \gamma=1/(2\Theta)-1>0 .
\]
Las completaciones usadas allí son frescas para sucesos que leen sólo el interior. El umbral exterior puede fijarse arbitrariamente cuando $V_0$ no es finito, pues en tal caso $A_j$ es vacío.

Por construcción $A_i\in\mathcal F_j^{\rm ext}$ para $i<j$. Además $\widehat{\mathcal E}=\{\Pr(\mathcal E\mid\mathcal O)>0\}\in\mathcal O$ y $\Pr(\mathcal E\setminus\widehat{\mathcal E})=0$. Se sigue por integración desde el mayor índice al menor que
\[
 \Pr(\mathcal E)\le
 \mathbb E\left[\mathbf1_{\widehat{\mathcal E}}\prod_j\mathbf1_{A_j}\right]
 \le\Pr(\widehat{\mathcal E})\prod_j C_0\,2^{-\gamma w_j}.
\]
El indicador de la preparación completa se retiró antes de la primera integración. Retenerlo dentro de la probabilidad condicional del ensayo local invalidaría esta deducción.

## 5. Segunda integración y reconstrucción descendente

**Costo de modificar varios intervalos (§28, líneas 90–114).** Para cada lista fija tomo dos rellenos independientes dado $\mathcal O$. Si el primero pertenece a $\mathcal E$, sus pruebas exteriores se satisfacen. Las losas temporales de la lista son disjuntas. La parte exterior de cada losa que interviene en la prueba de §26 ya está en $\mathcal O$. En el segundo relleno, las cinco propiedades para todas las franjas tienen probabilidad al menos $p_*^k$.

La siguiente comparación es determinista. Para la entrada original, el cambio de salida por una franja es como máximo $(H+14C)B_j$ en norma uniforme sobre **toda** la recta. Para un aumento, basta considerar un nuevo optimizador visitante. Si tiene un extremo fuera de la banda ampliada, (iii) y la envolvente del perfil lo dejan por debajo del valor viejo. Si ambos están dentro, (iv) y $11^{3/4}<7$ dan el costo indicado. En un descenso, los optimizadores viejos de las salidas lejanas evitaban la franja por el (iii) viejo. Para las salidas cercanas se usa la conexión (v) nueva y la misma envolvente. La evolución contrae diferencias uniformes de alturas al maximizar con el mismo núcleo. Componiendo en orden temporal, la diferencia en la entrada de la franja $j$ queda acotada por
\[
 (H+14C)\sum_{i<j}B_i
 \le B_j (H+14C)C'\frac{2^{-\theta H_0}}{1-2^{-\theta H_0}}.
\]
Se fija $H_0\ge6$ para que el último coeficiente sea a lo sumo uno. Aquí se evalúa el efecto de cada sustitución con la entrada original y se propaga aparte el error anterior. No se necesita que el perfil modificado vuelva a pasar las pruebas estacionarias.

**Reconstrucción de una lista a partir de la segunda muestra (§28, líneas 116–199).** Supongamos propuestas correctas las franjas posteriores a $j$. Aún sin proponer $K_j$, resuelvo desde $T_*$ hacia el grupo 1 con prohibición de las posteriores. En el segundo problema uso el grupo 2 para el índice máximo. En cualquier índice menor uso como terminal el sitio prescrito a la derecha del centro de la siguiente franja $j'$, en $a_{j'}$. Estos problemas emplean sólo datos de la muestra nueva y propuestas ya realizadas.

- En el original, el ganador del primer problema sigue siendo $X$ y su valor es $F_1$. La continuación desde cualquier punto de la banda de salida de $j$ coincide desde $0.8$ con $W(b_j)$, que evita todas las franjas posteriores. Esta continuación conserva su prioridad entre los caminos con prohibiciones. Para el destino auxiliar, el redondeo hacia arriba lo deja estrictamente a la derecha de $Y_{a_{j'}}$ y a distancia a lo sumo $(2+1/3)\rho R_{j'}+1<20\rho R_{j'}$. El óptimo original hacia él tiene el prefijo de $Y$ hasta $0.3$ de $j'$, posterior a $0.9$ de $j$. En consecuencia se verifica la oferta inferior sobre toda la franja interior en ambos problemas por el puente de §27.
- El primer pago de continuación con prohibiciones es el mismo tras las modificaciones. Incluso para sitios lejanos, todos los caminos permitidos evitan los lugares modificados y se pueden leer en el exterior. En el segundo problema el intervalo de continuación termina antes de cualquier modificación posterior, salvo la cara inicial determinista de la siguiente franja, que casi seguramente carece de marca. Para el mayor índice sólo hay futuro sin cambios.
- En unidades del índice $j$, para cualquiera de los dos pagos de continuación, una trayectoria alta de (i) alcanza al menos $F+h-1/10-5C-1$. Una que evita la franja alcanza a lo sumo $F+1$. La condición (iii) descarta visitantes con un extremo lejano. Con los dos extremos en la banda, el valor sin recompensa del segmento no supera $F+14C+1$. Por ello cada nuevo óptimo visita la franja, tiene sus dos extremos en la banda y alcanza en el segmento al menos $h-1/10-19C-2\ge h-\Lambda$. La condición (ii) da una marca común durante la losa. Basta su tiempo y la coincidencia de ambas posiciones en la cara física de llegada. La marca común puede estar fuera de la franja modificada.
- Desde $0.8$ el primer ganador nuevo coincide con $W(b_j)$. Para el grupo 2 el segundo ganador nuevo coincide con $Y$ desde ese corte. Para el destino auxiliar, sea $z$ la verdadera posición de salida del segundo ganador nuevo. La continuación original desde $z$ al grupo 2 coincide con $Y$ desde $0.8$. Cortándola en $a_{j'}$ se obtiene el extremo para esos extremos fijos, con terminal estrictamente izquierdo respecto del auxiliar. Desde el mismo $z$ el extremo hacia el auxiliar está a su derecha en sentido débil. Es precisamente la continuación nueva porque ese intervalo de relojes quedó intacto. Aquí basta una desigualdad de trayectorias.
- El instante $\tau_j$ es posterior a $0.8$ y, si existe $j'$, anterior a $a_{j'}$. Por $D(\tau_j)>D_j\ge D(b_j)$, desde $\tau_j$ el primer ganador está estrictamente a la izquierda de $Y$. Queda entonces estrictamente a la izquierda del segundo hasta su terminal. Si $\tau_j=0$, ese terminal es el del grupo 2 y los grupos son disjuntos. El supremo $s'$ de reuniones, permitiendo límites izquierdos, satisface
  \[
    a_j\le s'\le \tau_j,\qquad s'-a_j\le 2^{l_j}S_j ,
  \]
  porque ya hubo una reunión en la losa y $a_j>u$. Una reunión sólo en la cara previa de $\tau_j$ tampoco perjudicaría esta desigualdad. El algoritmo no vuelve a tratar los relojes como frescos después de observar $s'$.

Para cada rama ya fijada, $s'$ limita las propuestas de inicio a lo sumo a $2+2^{l_j}/\omega$ puntos de la cuadrícula absoluta. En un inicio propuesto, la posición transversal del primer ganador nuevo fija el centro espacial con error a lo sumo $10\rho R_j$. La longitud de búsqueda dividida por el paso de la cuadrícula vale $20\rho R_j/(\rho R_j/20)=400$. Por tanto 402 propuestas son suficientes. Se descartan las ramas con tiempos incompatibles, sin acceso o sin reuniones. Una regla determinista con a lo sumo $\prod_j C_2 2^{l_j}$ listas completas incluye la original en el suceso de sustituciones exitosas. La enumeración cuenta listas de franjas geométricas distintas, sin etiquetarlas por el centro entero del que procedían. Este punto evita la pérdida polinómica de una unión sobre separaciones.

Los cálculos de cada rama son medibles. Los extremos, las listas de usos y las posiciones se reducen a conos finitos sobre el horizonte en cuestión. La intersección de un tramo de espera con una franja cerrada se determina por desigualdades afines en el tiempo. Las reuniones se calculan con los tiempos de salto y los tramos constantes, incluyendo sus límites izquierdos. Las listas propuestas son finitas para $n$ fijo. Los testigos de la historia más antigua de §24 son numerables. Estas observaciones también permiten escoger las versiones de probabilidad condicional por integración sobre el producto de relojes.

**Cambio de exterior entre listas (§28, líneas 201–209).** Denoto la regla anterior por $\mathscr R$ y explicito el índice de la lista en $e_{\mathcal K}=\Pr(\mathcal E_{\mathcal K}\mid\mathcal O_{\mathcal K})$ y $q_{\mathcal K}=\Pr(\mathcal K\in\mathscr R(\omega')\mid\mathcal O_{\mathcal K})$. La segunda muestra $\omega'$ tiene un relleno ordinario incondicionado dado ese exterior. Con dos sorteos independientes de los interiores,
\[
 e_{\mathcal K}q_{\mathcal K}
 =\Pr(\mathcal E_{\mathcal K}(\omega),\
           \mathcal K\in\mathscr R(\omega')\mid\mathcal O_{\mathcal K})
 \ge e_{\mathcal K}p_*^k.
\]
En $e_{\mathcal K}>0$ se puede dividir sin ninguna cota inferior cuantitativa para $e_{\mathcal K}$. Al integrar **cada** exterior y sólo después sumar, resulta
\[
 p_*^k\sum_{\mathcal K}\Pr(\widehat{\mathcal E}_{\mathcal K})
 \le\sum_{\mathcal K}\mathbb E q_{\mathcal K}
 =\mathbb E\,|\mathscr R(\omega)\cap\{\text{listas candidatas}\}|
 \le\prod_j C_2 2^{l_j}.
\]
La regla $\mathscr R$ dispone de los mismos datos fijos para todos los sumandos y las muestras nuevas tienen la misma ley marginal ordinaria. Este paso no necesita una independencia entre diferentes listas. El reemplazo de una franja elegida por la muestra sin la proyección anterior podría cambiar la ley.

## 6. Mesetas, retardos y entropía

En §28, líneas 211–273, fijo para una dirección un presupuesto $0<\eta<1$ y $\epsilon<\min(\eta/4,\gamma\theta\eta/100)$. Con $w_*$ suficientemente grande y $\delta=2^{-w_*-2}$, $B_j\ge d n^{a/4}$ garantiza que cada violación estricta en $[aN,bN]$ satisface $1+D_j\le 2^{-w_*} B_j$ para $n$ grande. Se trabaja ahora en todo $[aN,h-4]\cap\mathbb Z$. Conviene llamar elegible a **todo** índice regular de esa ventana que satisface esta última desigualdad, incluidos los posteriores a $bN$.

En cada meseta de $D_j$, definida antes de eliminar los irregulares, sean $j_0,j$ el primero y el último de sus $m\ge1$ elegibles. Entonces
\[
 w_j=\left\lfloor\log_2\frac{B_j}{1+D_j}\right\rfloor
 \ge \max\{w_*,\, w_*+\log_2 d+\theta(m-1)-1\}\ge\theta m .
\]
Es suficiente que $w_*\ge 1+\theta-\log_2 d$ además de los otros requisitos. Las mesetas de costo infinito no aportan elegibles. La monotonía de $B_j$ implica que todo índice de la misma meseta posterior a $j$ en la ventana es irregular. El retardo es la distancia hasta el primer índice de la meseta siguiente. Si no la hay en la ventana se usa $h+1$ y $\tau_j=0$, donde $D(0)=+\infty$. En ese caso se añaden a lo sumo cuatro índices intermedios sin prueba. En particular $\sum(l_j-1)\le\epsilon N+5$.

En los descartes $l_j>\gamma w_j/4$ y $w_*\ge8/\gamma$ implican $l_j\ge 2$ y $w_j<(8/\gamma)(l_j-1)$. El peso total suprimido es a lo sumo $(8/\gamma)(\epsilon N+5)\le\theta\eta N/4$ para $n$ grande. Una violación de la frecuencia deja inicialmente peso al menos $\theta(\eta-\epsilon)N$ y tras el descarte al menos $\theta\eta N/2$. Se numera la sucesión restante por orden de aparición, antes de tomar la clase más pesada módulo $H_0$. Con esto se retiene peso al menos $\theta\eta N/(2H_0)$. Entre dos elecciones quedan por lo menos $H_0-1$ mesetas intermedias, cada una con al menos un índice. En particular
\[
 j'-j\ge H_0,\qquad j'-(j+l_j)\ge H_0-1\ge 5.
\]
El retardo artificial de la meseta final nunca antecede a otra elección.

Las dos integraciones dan para parámetros fijos un factor por índice de a lo sumo
\[
 C'_3 2^{l_j-\gamma w_j}\le C'_3 2^{-3\gamma w_j/4}.
\]
Reservar un cuarto de $\gamma\sum_j w_j$ deja un factor global $2^{-\gamma\theta\eta N/(8H_0)}$. En lo restante se puede olvidar toda restricción entre índices y contar a lo sumo $Cw$ retardos por peso. Bajo la edad acotada hay a lo sumo $C_5N$ índices. La suma numérica cuesta a lo sumo
\[
 \left(1+\sum_{w\ge w_*}C'_4w\,2^{-\gamma w/2}\right)^{C_5N}.
\]
Todos sus coeficientes preceden a $w_*$. El logaritmo en base dos se hace menor que $\gamma\theta\eta N/(16H_0)$ aumentando ese entero. Queda $O(N n^{-\gamma\theta\eta/(16H_0)})$ tras sumar los posibles $h$, además de $O(n^{-2})$ de la preparación. Por ejemplo, para esta dirección sirve reducir el exponente a $\min(1,\gamma\theta\eta/(32H_0))$ para $n$ grande. Para las dos direcciones se repite con presupuesto $\min(\eta/2,1/2)$, se refleja el precio y se invierte la convención extrema al reflejar el espacio. La unicidad de §3 identifica el equilibrio reflejado y la paridad de $v$ conserva las escalas. La unión final usa el menor umbral y el menor exponente.

## 7. Alcance de las aplicaciones posteriores

En §29, líneas 14–38, 142–163 y 188–265, se toman $M=2$, $\beta=4/5$, $a=1/4$, $b=1/3$ y $b'=2/3$. Satisfacen $b'<\beta/(2\Theta)$ porque $2\Theta<1$. El intervalo $I$ tiene $N/12+O(1)$ índices, por lo que se puede elegir el presupuesto en unidades de $N$ dentro de la fracción requerida de $|I|$. Una perturbación de tamaño $A(\log n)^A$ de la posición y el tiempo deja como máximo cuatro celdas candidatas por centro e índice para $n$ suficientemente grande. Sus cortes superiores cumplen $t_2\ge u+5S/4$. Por monotonía, la cota de $D(u+S)$ se aplica a $D(t_2)$ aun cuando la celda se eligió después de ver la separación.

En el corte 2, escribiendo $\alpha_*,\beta_*$ para las posiciones de $X,Y$ y $D^{\rm rev}$ para el otro costo, la expansión de las dos diferencias da exactamente
\[
 (P_1-P_2)(\alpha_*)-(P_1-P_2)(\beta_*)
 =\frac{D(t_2)+D^{\rm rev}(t_2)}{B}.
\]
Las constantes restadas a las listas se cancelan. La accesibilidad y el puente entre los cortes 2 y 3 justifican que ambos costos sean finitos allí. Para una cota inferior basta la buena dirección del teorema y la no negatividad de la otra. El módulo aplicado a las dos listas implica una separación espacial positiva y el redondeo de cuatro términos cuesta a lo sumo $4\delta/8$. El par de posiciones que queda para la construcción de §§30–31 se extrae de las listas exteriores. Los verdaderos caminos interiores sólo certifican que algún par pasa la prueba.

En §§33–34 se usan pagos físicos enteros para la respuesta. Esta especialización queda cubierta por la conversión de §27. La densidad $\Pi_k$ representa la inserción del punto de separación por la fórmula de §1. La inserción queda dentro de todas las regiones que contienen la pareja consultada y conserva sus exteriores. Para la respuesta adicional, §34, líneas 157–175, vuelve a sortear, para una pareja fija, las cuatro columnas dentro de todas esas regiones. Tras el cambio, la nueva separación queda en la misma arista a distancia temporal a lo sumo $L\le\log n$. La estimación simultánea de §29 con $A=2$ se aplica en la imagen ordinaria. La unicidad de la separación deja una arista y longitud de tiempos a lo sumo $L$ al integrar. El precio $C L^3e^{C_9 L}$ se absorbe aumentando $C_{10}$ y eligiendo después $L=\epsilon\log n$ como en §35. No se invoca el Teorema 27.1 como si valiera bajo el condicionamiento por una marca elegida o por un contacto. La extensión a pagos reales en §37 se hace en los dos extremos de la comparación gaussiana por redondeo y para datos independientes por condicionamiento.

## 8. Intentos de refutación y precisiones recomendadas

**Dos variantes falsas.** Son ejemplos locales deterministas que distinguen las hipótesis. En ambos, los sitios indicados y sus vecinos empiezan a altura cero y los demás relojes relevantes permanecen silenciosos. Se usa la recompensa física.

- Si se reemplaza $D(t')>D(t)$ por $D(t')\ge D(t)$ falla la exclusión de reuniones. Tomar como terminales $0,1$, convención inferior, y la palabra de columnas $0,1,1,0$. Las alturas de los dos sitios después de cada marca son $(1,0),(1,1),(1,2),(2,2)$. Los caminos se separan en la segunda marca y $X$ permanece en cero por el empate inferior final. Desde $Y$ tras la segunda marca se puede cobrar la tercera en $1$ y saltar a $0$ en la cuarta. Tanto tras la segunda como tras la tercera el costo es cero y la continuación todavía toca a $Y$ tras la tercera. Esto explica la condición de retardo incluso si las pérdidas son exactamente nulas.
- Si cada grupo usa una convención extrema distinta, un encuentro deja de forzar igualdad de prefijos. Con terminales $0,2$ y palabra $0,2,1,1,1,0,2$, en la primera marca de $1$ hay tres predecesores óptimos. Tras dos permanencias adicionales se transmite la altura tres a ambos terminales. El extremo inferior hacia cero y el superior hacia dos se reúnen en $1$ después de haber tenido prefijos diferentes. El texto usa correctamente la misma convención.

**Comprobaciones finitas complementarias.** Las ejecuté en memoria. Su alcance se limita a detectar errores deterministas de signos, empates y conteo.

- Enumeré las $4^5$ palabras de cinco marcas en los sitios $0,1,2,3$ con paredes, grupos $\{0,1\},\{2,3\}$, las dos convenciones comunes, perfiles $(0,0,0,0),(0,1,-1,0),(-1,0,1,0)$ y pagos $(0,0,0,0),(0,1,0,1),(1/2,-1/2,0,1)$. En cada marca se genera la espera, premiada si coincide con el sitio, y el salto a la columna marcada cuando es adyacente. Se maximizan las palabras completas y todos los sufijos, conservando todos los empates. En los 18.432 casos se verificaron orden y consistencia de ambos ganadores, monotonía del costo y orden de las continuaciones extremas. En 6.652 casos había un prefijo común antes de separarse. Entre pares de cortes desde la primera distinción, con costo inicial finito, hubo 39.064 aumentos estrictos y ninguna reunión posterior de un óptimo desde el corte inicial con $Y$. En 10.629 pares sin aumento sí hubo una reunión.
- En nueve posiciones $i=0,\ldots,8$ enumeré todos los $2^8$ patrones de comienzo de meseta y todos los $2^9$ patrones de regularidad. Tomé $\theta=1/4$, $\Theta=3/8$, $\gamma=1/3$, $H_0=6$, $w_*\in\{24,72\}$ y $f\in\{1,2\}$. La meseta de número $v$, empezando por cero, tiene $\log_2(1+D)=fv/4$ y la escala cumple $\log_2 B_i=(4w_*+3+i)/4$. La posición artificial es 13. Para cada meseta que contenía índices regulares de peso entero al menos $w_*$ tomé el último de esos índices, calculé su retardo, descarté si $12l>w$ y comprobé las seis clases residuales de la lista restante. En las 524.288 configuraciones se verificaron la cota de peso por meseta, la suma de retardos menos uno con margen cuatro, la cota de peso descartado y las dos condiciones de espaciado. Hubo 584 pares consecutivos dentro de las clases y 153.344 clases que usaron el retardo artificial.

**Ampliaciones de exposición, sin cambio de teorema.**

1. En §27, líneas 141–149, explicitar que el rango del puente es $t\in u_0+S[0.4,0.65]$. En las líneas 215–228 conviene indicar las dos consultas de referencia $Y_{0.9}$ y $Y_{0.2}$ en la notación de las fracciones.
2. En §28, líneas 25–35 y 93–99, decir que una lista tiene como etiquetas sólo los índices absolutos de sus cuadrículas y se cuenta una vez aunque provenga de varios centros. El anclaje se elige antes de las cajas deterministas de preparación, incluyendo en la historia los testigos de pasado más antiguos.
3. En §28, líneas 66–84, reemplazar la expresión ambigua sobre el segundo problema por la indicación explícita de que se trata de $V_1$ hacia el **primer** grupo. Es útil mostrar $f_j$ y la inclusión $A_i\in\mathcal F_j^{\rm ext}$ para $i<j$.
4. En §28, líneas 216–237, definir la elegibilidad en toda la ventana extendida antes de formar las mesetas. Si se restringiera la elegibilidad a $j\le bN$, una cola regular larga después de $bN$ escaparía al recuento de retardos. El texto apunta al rango completo y permite la lectura válida usada arriba.

En síntesis, mantendría el Teorema 27.1 y su aplicación en §29. Las cuatro precisiones delimitan la demostración y evitan interpretaciones que harían perder el control de la selección.
