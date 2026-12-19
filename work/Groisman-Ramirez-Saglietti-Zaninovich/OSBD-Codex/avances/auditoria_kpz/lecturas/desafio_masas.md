# Comparación de masas con posición, nivel, precio y fase variables

**Revisión independiente del 15 de diciembre de 2026.** Verifico la implicación LF1–LF6 de [N288](../alternativas/finito_entrada.md), [N292](../alternativas/finito_visitas.md) y [N293](../alternativas/finito_barreras.md) a partir de los insumos indicados abajo. También verifico que LF6 sirve en [N348, §7](../alternativas/potencia_campo.md) con los recortes y la representación allí especificados. No encontré una objeción sustantiva. Hay dos simplificaciones útiles. El §5 permite cancelar dos términos finales comunes **sin invocar (Adj)**. El §6 da una extensión a familias arbitrarias de desigualdades por aproximación de sus gráficos, con una sola cota para toda la familia.

## 1. Alcance e insumos

Trabajo a tiempo ordinario determinista con los relojes de Poisson independientes. En el núcleo se usa el premio crudo $H$, incluido $-\infty$ sin acceso. El piso $H^+$ sirve para estimar momentos de puentes. La dirección es $c=v'(r)$, la pendiente de las alturas es $-r$ y $\sigma^3=v''(r)\chi(r)^2/2$, $\tau=2\sigma^2/\chi(r)$. Los precios pueden variar determinísticamente en un compacto interior fijo, con ampliaciones compactas, y la fase común $\theta$ es determinista. Los supremos de los errores sobre esos parámetros y las barreras son exteriores. El perfil auxiliar tiene medida $\mu$, imagen de $dz\,d\mathbb P$ por $z+\beta$ con $\beta$ bilateral de difusión dos anclado en cero, independiente del núcleo.

Para $P=A_{0,1}$ o $R_{0,1}$ escribo $(P h)(y)=\sup_x(h(x)+P(x;y))$. Para pruebas inferiores $f$ y superiores $g$ finitas en las respectivas listas e inactivas fuera,
$$
 \begin{aligned}
 K(P;f,g)&=\int\mu(dh)\,\mathbf1_{\{h\ge f\}}\,\mathbb P\{P h\le g\}\\
 &=\mathbb E\left[\inf_y\{g(y)-(P\beta)(y)\}-\sup_x\{f(x)-\beta(x)\}\right]_+ .
 \end{aligned}
$$
La parte positiva se toma para cada muestra. Es la longitud de los niveles verticales admisibles. En ambas orientaciones la traspuesta es $P^\top F(x)=\sup_y(P(x;y)+F(y))$.

Tomo como premisas la existencia del equilibrio ordinario a los precios auxiliares, su pendiente y corriente media exactas, su independencia de los relojes futuros, (Momentos-E) de N168.13–22 y (Tasas-interiores) de N245.5–19. De estas tasas bastan la del perfil continuo de N055.63–68 en $[-1,1]$ y las cotas locales positivas y Hölder de $\chi,v''$. Esos enunciados anteriores de equilibrio y forma quedan fuera de la revisión. Rehice la deducción de las cotas de trayectorias y puentes de N001.24–117 desde dichos controles.

Para el paisaje tomo como premisas los enunciados externos de DOV y BSS invocados en N232.5–14 y N007.46. Rehice la derivación de (Par), (Est), (Global), (Salida) y (Tubos) en las pruebas locales. En la aplicación a N348 supongo la representación bilateral de DV, la propiedad de Gibbs, la monotonía y las estimaciones de líneas usadas en N328.105–157, además de los controles previos de N348 §§2–6. No cotejé los originales externos en esta lectura. El dictamen sobre N348 se refiere a la comparación por lista, sin volver a auditar el costo probabilístico de seleccionar las listas ni la tasa final para el campo.

### Geometría que se necesita

En N017.5–22 la exploración hacia atrás con avance en cada marca usa esperas exponenciales independientes y alcanza una distancia de ley Poisson. Las demás distancias hasta ella también son viables. Una lista de $n$ cobros en un bloque de longitud $2s$ tiene probabilidad de existencia a lo sumo $(4s)^n/n!$ desde un destino fijo, por las dos elecciones de cada cobro. Hay finitud local y se puede componer en cualquier corte usando la marca de corte una sola vez. Para duraciones $S$ y ventanas de filas de radio $C S^{2/3}$ en torno a la característica, los desplazamientos están en $[0,(1-\kappa)S]$ para $S$ grande. La unión sobre $O(S^{4/3})$ pares conserva una cota $C e^{-c_0S}$ de fallo de acceso.

En N001.32–71 la oscilación de la altura corregida de equilibrio en una caja a escala $s$ se divide por $s^{1/3}$. Hasta paso $s^{-1}$, los máximos de aristas cuestan en norma $p$ a lo sumo $C_p\eta^{1/3-2/p}$ por malla de paso $\eta$. La monotonía temporal en cada fila acota el residuo en $O(s^2)$ rectángulos a costo $C_ps^{2/p-1/3}$. Basta $p>6$. Entre cajas de índices $d,e$ se agrega una cantidad de norma a lo sumo $C_p\sqrt{1+|d-e|}$ en esas unidades. Con precio auxiliar $r+\operatorname{sgn}(e-d)K_0s^{-1/3}$ la corrección es $\le C(K_0)-K_0|e-d|$. Reservar medio descuento deja una cola $C_m u^{1-m/2}$ al nivel $u$ al sumar las cajas de origen. Para escalas pequeñas se usa la cuenta factorial anterior. Al sumar las escalas y los bloques se pierde $1/100+2/(3\cdot20)$ en el exponente positivo $1/3$, que aún supera $1/4$. El descuento tiene potencia $-1/3$ en la duración relativa. Esto da (Tramo). Cortar a distancia al menos media oscilación del destino y absorber la potencia $1/20$ de la posición de corte da (Trayectoria), también por límites desde antes de las marcas.

En N001.83–117 el descuento lineal y el máximo espacial de entrada con peso de exponente $3/4$ dan (Origen-E) sobre todos los ganadores de un destino fijo. El precio $r-a S^{-1/3}$ desplaza los orígenes a la derecha en orden $a S^{2/3}$. El orden de los orígenes mínimos por cruce basta para usar sólo los dos destinos extremos. Con el signo opuesto en el ambiente reflejado se obtienen caminos desde cada origen a la derecha de la ventana final. Una lista invertida empieza por una marca en la fila de origen y puede terminar una fila antes de la prescrita. Completar los cobros verticales sólo mejora el premio y el ajuste del precio cuesta a lo sumo $|r|$. Por cruce se resta un puente sobrante que (Tramo) acota simultáneamente. El piso resultante tiene costo $C a^2 S^{1/3}$ salvo probabilidad $C_m a^{-m}$ para $a_0\le a\le\epsilon S^{1/3}$. A mayor pérdida se usa el tope $C S$ de la parte negativa con piso y el fallo del último nivel. Integrar la cola da (Puente-E).

### Referencia

N232.5–21 usa la cizalla y la traslación para pasar del cuadrado unidad a (Par). En N229.44–58 basta sumar momentos de orden $p>8$ con peso $(1+|i|+|j|)^{-p/4}$ y usar $t^{1/3-2/(3\cdot4)}=t^{1/6}$ en la parte espacial. Así se obtiene (Global) uniformemente en cada duración determinista. El equilibrio reanclado de BSS permite sumar las medias en cero de dos losas por composición e independencia de la segunda losa. La escala $t^{1/3}$ fuerza media cero. Completar el cuadrado con $x=u+z$ da $u^2$ en la media para deriva $2u$. No se requiere independencia entre el valor $\beta(u)$ y los incrementos utilizados después del traslado. Por incrementos brownianos y los momentos en cero se sigue (Salida).

En N007.5–52, 60–72 la suma de máximos diagonales diádicos tiene todos los momentos pues a nivel $m$ la potencia $p$ de cada máximo cuesta $C_p2^{-m(p-5)/3}$. La composición a posición fija permite así alargar hasta duraciones uno o dos los tramos que se cortarían en un tiempo de salida variable. La penalización mínima es $[(1+9/16)/2-1/16]D^2=23D^2/32$ y la potencia $p$ del residuo cuesta $C_p(1+D)$. Para la aproximación de último paso browniano, el cambio inverso $u=-i/n$, $z=(i+na)/(2n^{2/3})$ devuelve la fila $i$ y la abscisa $a$. Se incluyen las filas intermedias a igual abscisa en un salto. La salida atraviesa la corona de ancho uno. Los cobros y centrados son aditivos al prolongar y cortar. El evento fuerza que el funcional continuo de los cinco premios sea al menos $-5\varepsilon$ en aproximación uniforme a error $\varepsilon$. La probabilidad límite superior queda acotada por la del cerrado y luego se baja $\varepsilon$ a cero.

Se retienen incrementos en los intervalos de cada fila dentro del tubo y se completa con fuentes privadas. Los grupos separados más de $2D$ usan fuentes disjuntas. En las prolongaciones se conservan enteras las filas de borde en cada copia. Sin escape en el original ni en la copia hay igualdad de los premios restringidos para todos los orígenes del intervalo de radio $D/4$. La igualdad sobre una sección densa es cerrada para la ley conjunta y pasa al límite, al igual que la independencia de cada colección separada. Esto produce una familia de auxiliares por lista y error marginal $C_jD^{-j}$ tras recortar la corriente. La entrada browniana se sortea independientemente de toda la familia.

## 2. Entrada y pérdida de invariancia espacial a tiempo finito

En N288.22–28 un error rápido significa que para cada $j$ se llega a $C_j l^{-j}$ si $S\ge l^{a_j}$ y $l$ es grande. Los exponentes de las ventanas y de los costos se fijan de antemano. En N288.32–44 se traslada una ventana unitaria a cero. Para oscilación transversal $D$ de la trayectoria la distancia entre origen y destino reales es a lo sumo $D+2\Delta$, con $\Delta=(\tau S^{2/3})^{-1}$. Los incrementos de la entrada cuestan $2D+C+Z(1+D)^{3/4}$ por máximos diádicos, tanto con el browniano y deriva como con el equilibrio corregido. Aquí y abajo $Z$ puede aumentar y tiene momentos uniformes de todo orden. Se elige el descuento de (Trayectoria) para dejar el techo $Z-D$. El piso simultáneo se obtiene con la diagonal en acceso. En fallo, la fila vertical cuesta $O(S^{2/3})$ de centrado y el incremento de entrada a distancia $O(1+S^{1/3})$ se paga contra la probabilidad exponencial. Así quedan controladas todas las trayectorias de pérdida a lo sumo uno. Si el supremo corresponde a un extremo excluido de celda basta aproximarlo. Retener sólo las trayectorias enteras en un tubo usa sólo las marcas interiores, pues se verifica la permanencia entre cobros y en las dos caras de los saltos. Se obtienen las independencias por grupos de N229.27–32.

La variación de precio se verifica en N288.62–79 con $k=i(x)-i(0)$, $n=\lceil(L+1)/\Delta\rceil$ y $r'=r-2u\sigma/(\tau S^{1/3})$. Exactamente,
$$
 B_{r'}(x)=\frac{\sqrt n}{\sigma S^{1/3}}B^{r'}_n(k/n)+2uk\Delta .
$$
La composición con la lista completa de evaluaciones tiene constante $O(\sqrt L)$ en norma uniforme. No cuesta un factor $L/\Delta$. El browniano obtenido tiene varianza por unidad $\tau\chi(r')/\sigma^2$. Ajustando la amplitud y las abscisas, el error para tests de cota y constante $M_1$ es
$$
 C M_1\left(\sqrt L\, n^{-\nu}+\sqrt L\,S^{-\nu'}+(1+L)\Delta^{1/4}\right)
$$
con $\nu,\nu'>0$. A relojes fijos la acción restringida a un margen $l^2$ en la entrada es 1-Lipschitz, incluso asignando cero donde no hay orígenes viables, y reanclar cuesta un factor dos. Retirar ese margen cuesta $C_p(1+|I|) l^{-2p}$ en probabilidad. Los incrementos en $I$ tienen normas $\le C_p(1+|I|)^2$ por suma de supremos unitarios y el ancla. Para los productos por polinomios de grado fijo y costos polinómicos se truncan sus argumentos por encima de esa potencia y se absorben las colas con momentos altos.

Con $\lambda=r'-r$ la media exacta en la entrada estacionaria a destino cero es
$$
 \frac{S(v(r+\lambda)-v(r)-c\lambda)-\lambda(j(0)-i(0)-cS)}{\sigma S^{1/3}}
  =\frac{2\sigma v''(r)}{\tau^2}u^2+O(S^{-\nu''})=u^2+O(S^{-\nu''}).
$$
A $u=0$ se recupera el perfil ordinario con fase de llegada. En N288.83–90 el módulo $\omega_a$ tiene constante dos. Una rampa de $b/2$ a $b$ deja costo browniano $C(1+|I|/a)e^{-c_0 b^2/a}$ más el error rápido, también para $a$ creciente polinómico cuando $b/\sqrt a$ crece como potencia positiva. Para el residuo de una traslación menor que $\Delta$ se toma $b=l^{-m}$ y $a=l^{-2m-2}\ge\Delta$ aumentando el umbral de $S$. Los momentos pagan el fallo. Trasladar por una cantidad entera de filas es exacto en ley para la corriente y los incrementos de entrada. Queda la uniformidad de momentos mixtos a orden fijo. Dos puntos en la misma celda terminal dan incremento de salida idénticamente cero, así que esta aproximación de salida por sí sola sería insuficiente para leer decisiones borelianas.

## 3. Ley de las revelaciones en ambas orientaciones

En N292.7–36 todas las identidades exponenciales de corrientes se interpretan en grados fijos. Para una inclinación real diagonal la densidad sólo agrega la deriva $2u$ en $[-L,L]$. Recortar la corriente a ese intervalo bajo ambas derivas permite usar la media anterior. La derivada de orden $j$ de la densidad dividida por ella tiene norma dos $\sqrt{j!}(4L)^{j/2}$ bajo la ley inclinada, por la normal de varianza $4L$. Para el error en la derivada en cero de $m_L-u^2$, las diferencias progresivas de paso $t$ dejan
$$
 C_j t (1+L)^{(j+1)/2}+2^j t^{-j}\sup_{|u|\le1}|m_L(u)-u^2|.
$$
Se fija primero una potencia inversa suficientemente pequeña para $t$ y luego la precisión en valores. En los productos de inclinaciones de salida en uno y dos intervalos de longitud $8L$, localizar los extremos a radio $L$ y separar los incrementos intermedios produce
$$
 J_L(0,p)J_L(p,0)\simeq1,\qquad J_L(0,p)J_L(p,q)J_L(q,0)\simeq1.
$$
Los factores tienen término constante uno. Para $D_L(p)=J_L(p,0)$ se deduce $J_L(p,q)\simeq D_L(p)/D_L(q)$. Derivar en $p$ y después tomar la diagonal da $D'_L/D_L\simeq u^2$ por la normalización de la inclinación sin corriente. De ahí el exponente $(p^3-q^3)/3$.

En N292.41–60 la inclinación de salida en los dos huecos se multiplica por el test de incrementos interiores. La localización simultánea a radio $L/8$ separa los factores exteriores, con producto $J_L(0,u)J_L(w,0)\simeq \exp((-u^3+w^3)/3)$. Completar las inclinaciones de entrada con tramos independientes de esperanza uno y despejar deja en el centro el exponente $L(u^2+w^2)+(u^3-w^3)/3$, incluso si $a=b$. Es lícito volver a localizar el centro en la familia de la malla entera porque en cada cálculo la comparación es con las variables verdaderas.

En N292.64–90 los incrementos que alargan los huecos de $L=\sqrt Q$ a $Q$ son independientes de la terna localizada y entre sí. La densidad conjunta $g$ de ambos tiene $\|\partial^\gamma g\|_1\le C_\gamma Q^{-|\gamma|/2}$. Los extremos previos tienen momentos de orden $m$ a lo sumo $C_m L^{m/2}$, usando la coincidencia salvo fallo rápido con una corriente acotada por $L/8$. El resto en variación total del desarrollo a grado $m-1$ cuesta $C_m Q^{-m/4}$. El ruido uniforme de radio $\epsilon$ en incrementos **consecutivos** da al test central costo Lipschitz $\le 2C_\gamma Q^{-|\gamma|/2}(|\mathcal Y|-1)/\epsilon$ por telescopio de las densidades trasladadas. Así bastan los momentos frente a tests Lipschitz. La referencia en una lista unitaria da los dos factores auxiliares, con copias independientes y signo opuesto para el segundo.

Ahora $d$ es la duración macroscópica, $\ell=d^{2/3}$, $l=1/\ell$, $q=\ell^{0.99}$, $Q=L_0=q/\ell$ y $D=\sqrt Q/8$. Las alturas y abscisas de la losa normalizada se multiplican por $\sqrt\ell$ y $\ell$ respectivamente para obtener la entrada y la salida $\beta_d,Y_d$. Se comienza en $x_0=-q\lceil L_0/q\rceil$, con corte $M=L_0^2$. El radio de ruido de cada incremento leído sin cambio de perfil es $\sqrt\ell\,\ell^{30}$ en unidades macroscópicas.

**Nivel y decisiones.** En N230.9–22 y N292.94–125 el cambio de variable a $w$ tiene jacobiano absoluto uno para cada realización. En el sentido directo $w=z+\beta_d(x_0)$ y en el inverso $w=-z-Y_d(x_0)$. Cortar en $|w|\le M$ deja $w$ uniforme independiente tras normalizar. Esto no supone independencia del nivel y de los incrementos de la salida. En el sentido inverso se comienza sobre $-Y_d$ y desaparece el desplazamiento $Y_d(x_0)$ al tomar diferencias. El cambio de $h'$ a $h$ usa el negativo del primer escalar, por tanto $\check\rho_Q$, y el regreso usa $\rho_Q$. El vector central ruidoso del producto es simétrico. Al empezar ya en el perfil $Y_d$ o terminar sin retorno se proyectan los escalares ausentes. También se admite una visita sin lectura central.

A itinerario fijo, nuevos incrementos de una visita de extremos $a_0,b_0$ se leen entre $a_0-q$ y $b_0+q$. Los demás grupos tienen interiores disjuntos y centros auxiliares anteriores hasta $a_0-2q$ o posteriores desde $b_0+2q$. El radio cumple $2\ell D<q$. Los ruidos se pueden sortear de antemano. Para cada prefijo numérico y cada final posible, el evento de ese final restringe la ley sin normalizar de la visita. Decidir el retorno precede a ver su dato. La suma de las submedidas tiene masa uno porque la misma lista localizada realiza todas las opciones. Se recupera el producto restringido de cada itinerario por composición de esos núcleos. Por contracción, si el error de una terna es $\delta_l$, el costo por orientación es a lo sumo
$$
 C_j H D^{-j}+2(N+1)(N+2)\delta_l .
$$
Aquí $H=O(l^{10.01})$ cuenta puntos y $N=O(l)$ celdas. Los parámetros de las decisiones han de ser independientes conjuntamente de perfiles y ruidos como en N292.114. El error determinista de los valores presentados es $O(\ell^{20.49})$, pues los cambios suman diferencias verdaderas al último valor presentado.

## 4. Barreras y pérdidas por losa

Uso ahora las escalas de N293.38–43, en particular $q=\ell^{0.99}$, $\alpha=\ell^{0.4851}$, $\delta=\ell^{0.04}$ y $L_0=l^{0.01}$ con $l=1/\ell$. Sea $h_T=(\tau T^{2/3})^{-1}$. Las formas $F_0,-G_0$ se recortan a $[-L_0/2,L_0/2]$ y se comparan $h\ge F_0$, $h'\le G_0(\cdot-b)+v$. Se promedian $b$ uniforme en $h_T\mathbb Z\cap[-\delta,\delta]$ y $v$ uniforme en $[-\delta,\delta]$, independientes entre sí y de todos los demás datos. Aquí $v$ es un traslado vertical. Escribo $J_x=[x,x+2q]$.

Para N293.59–76 basta la primera norma en N286.7–77. La verifico en esta forma. Condicionando en los incrementos de los dos exteriores de un hueco y el puente en él, al reanclar en su borde izquierdo queda un salto gaussiano de varianza dos veces la longitud del hueco, incluso si el ancla original cae dentro. Si dos ventanas separadas por el hueco tocan el conjunto de puntos a distancia vertical $\le u$ del máximo, el salto cae en un intervalo de longitud $2u$. Al modificar el salto arbitrariamente se conserva al menos uno de los dos contactos, a derecha al subir y a izquierda al bajar. Así la probabilidad de ambos contactos es a lo sumo $Cu/\sqrt{\text{longitud}}$ por la probabilidad de tocar la envolvente de las dos ventanas.

Sea $P_R$ el tamaño máximo de una lista $R$-separada de tales puntos. En la escala $s=2^jR$ se cubren separaciones en $[s,2s)$ por parejas de celdas de longitud $s/8$ a distancia de índices entre 7 y 17. El hueco mide al menos $3s/4$. Los pares consecutivos de una lista máxima que caen en esta escala corresponden a parejas distintas. Las bolas de radio $R$ de esa lista cubren el conjunto y cada bola toca un número acotado de envolventes a esa escala. Sumando en $j$,
$$
 \mathbb E P_R\le 1+C(u/\sqrt R)\mathbb E P_R .
$$
La esperanza es finita por compacidad del soporte. Se absorbe para $R=C_0u^2$ y se vuelve a la escala $\alpha^2$ por cubrimiento, con costo acotado para $u=7\alpha$.

La envolvente semicontinua superior de $U$ se usa frente al browniano continuo, conservando el supremo global de $U-B$. En $J_x$ se aproxima el supremo de los valores de la forma **efectiva**. Si ocurre el test de N293.61–63 y la oscilación desde $x$ es $\le\alpha$, una aproximación a $\alpha$ del supremo en $J_x$ da un punto a distancia vertical $\le7\alpha$ del máximo global. Cada bola de radio $\alpha^2$ permite $O(1+\alpha^2/q)$ posiciones de la grilla de recorrido, u $O(1+\alpha^2/h_T)$ traslaciones de la otra grilla. En ésta se divide por al menos $\delta/h_T$ posibilidades. Puesto que $h_T\le q\le\alpha^2$, la cota es $C\alpha^2/\delta$ en media. La excepción $C\exp(-c_0\alpha^2/q)$ se promedia en esa grilla, sin pagar su tamaño. A $x,b$ fijos los dos tests sobre los incrementos de $h$ tienen monotonicidades opuestas en los incrementos independientes orientados desde $x$ hacia afuera. La asociación da el producto superior por comparación con una copia en una coordenada e inducción. La continuidad de $h$ permite pasar a todas las exigencias usando casi máximos deterministas en las celdas de mallas decrecientes. Los incrementos de $h$ son exactamente brownianos en ambos sentidos.

En N293.78–112 los cocientes de oscilación respecto de la raíz de la longitud son de orden $\ell^{-0.0099}$ en dos celdas y al menos de orden $\ell^{-2}$ a paso fino. La primera longitud normalizada crece como $2l^{0.01}$, cubierta por la rampa de §2. En los extremos se controla la diferencia entre perfiles por $C_p\sqrt\ell$ en norma. Así la seguridad con holgura $2\alpha$ es válida en ambas celdas. A cada llegada ya está certificada la restricción del otro perfil y la regla conserva esa propiedad. La comparación fina, incluidos ambos extremos de cada subintervalo, desplaza cada umbral global a lo sumo $2\ell^3$. A los demás datos fijos, pasar del margen a la relajación modifica la longitud admisible de $w$ en a lo sumo $8\ell^3$, aunque el recorrido dependa de $w$.

En un rechazo por doble falta de seguridad con restricciones verdaderas, sea $S_x=\sup_{J_x}F_0$, $I_x=\inf_{J_x}G_0(\cdot-b)$. Entonces
$$
 S_x-\alpha\le h(x)\le S_x+3\alpha,\qquad
 h(x)-I_x-\alpha\le v\le h(x)-I_x+3\alpha .
$$
Además los incrementos satisfacen los dos tests de contacto, pues $h(y)\ge F_0(y)$ y $h(y)\le G_0(y-b)+v+\alpha$. Las últimas pruebas de incrementos ya no dependen de $w,v$ y se descartan todas las decisiones. La masa en $dw\,dv/(2\delta)$ cuesta $\le 8\alpha^2/\delta$. La suma da
$$
 \frac{C\alpha^2}{\delta}\sum_j p_{F_0}(x_j)\,\mathbb E_b p_{-G_0}(x_j-b)
 \le C\alpha^4\delta^{-2}(1+\alpha^2/q)
 \le C\ell^{1.8406}.
$$
Este término ya incluye el nivel. Sólo las excepciones de oscilación y de lectura se multiplican por $2M=2l^{0.02}$. Las formas vacías no pueden producir una doble falta. Se obtiene el exponente anunciado $1.8$ por losa, uniforme en las formas fijadas independientemente.

## 5. Composición, fallos de acceso y cancelación del extremo común

En la notación de N293.116–132, escribo $B=A$ o $B=R'$ con $R'$ una copia independiente de la referencia $R$ de los tiempos negativos. Defino en ambos experimentos, con la misma grilla de traslación $b$ y el mismo $g_*=g(\cdot-b)+v$,
$$
 J_B(s)=\mathbb E\mu\{R_{-s,0}^\top f\le h\le -B_{s,1}^\top(-g_*)\}.
$$
A duración cero se usa la identidad. La composición cruda de $A$ recorre todas las filas intermedias y suma exactamente los centrados. En el paso directo, $B_{s,s+d}h\le G$ equivale a $h\le -B_{s,s+d}^{\top}(-G)$. En el inverso, al poner $k=-z-\beta$, el par es $(-R_{-s-d,-s}(-k),k)$ y $-R_{-s-d,-s}(-k)\ge F$ equivale a $k\ge R_{-s-d,-s}^\top F$. El cambio de signo preserva $\mu$. Es la identidad algebraica N299.12–20. Así $J_B(s)-J_B(s+d)$ es la diferencia de las dos masas centrales con formas exteriores independientes de los perfiles, núcleos centrales y ruidos. A $b,v$ fijos la segunda forma tiene ley de $G_1(\cdot-b)+v$ por $i_u(x+b)=i_u(x)+b/h_T$ incluso en bordes, o por estacionariedad espacial de $R'$. Esto permite recortar antes de trasladar.

En N293.134–170 hay que comparar la masa completa directamente con la recortada en **espacio y nivel a la vez**. Una masa sólo recortada en espacio puede ser infinita si se pierde la última restricción superior por fallo de acceso. Con $D_0=l^{0.001}$ se tiene para los dos exteriores el techo
$$
 C D_0+Z(1+D_0+|x|)^{1/4}-(|x|-C D_0)_+.
$$
Para $A$ se aplica (Tramo) con peso en el destino simultáneamente en todas las posiciones. El redondeo cuesta $O(T^{-2/3}d^{-1/3})=O(T^{-1/3}S^{-1/3})$ para $S=dT$. Para $R,R'$ se usa (Global) y $-z^2/s\le -|z|+1$ en $s\le1$. Al tiempo nulo bastan las espigas. En el paso central, los perfiles sin nivel crecen a lo sumo como $Z(1+|x|)^{3/4}$ porque los máximos unitarios de las corrientes tienen norma $p>2$ acotada por $C_p\ell^{1/2-1/p}$ tras unir las $O(\ell^{-1})$ ventanas locales.

Una espiga prefijada de cada lista da el piso diagonal, en $A$ con fallo $\le C e^{-c_0S}$ si $S'=(1-s-d)T>0$, usando (Puente-E) en la escala de $S'$. El desplazamiento en filas difiere de $cS'$ en menos de uno. Si $B=R'$ se admite en ese piso un costo $Z(1+D_0)^{1/4}$. Para ambas orientaciones en acceso queda $|z|\le CD_0+CZ(1+D_0)^{3/4}$. En $Z\le l^{0.001}$ el descuento lineal domina todo término positivo en $|x|\ge L_0/2-1$ porque $0.001-0.01/4<0$. También $|h(x_0)|\le C(l^{0.002}+l^{0.0085})<M$. El resto en acceso se paga por momentos sobre la cota de longitud.

En fallo, la masa conjunta recortada cuesta a lo sumo $2M$. Para la completa en $A$ se usa el punto $y_g+b+cS'h_T$, cuya fila sin traslado es exactamente la fila terminal de $y_g$. El premio vertical antes de centrar es no negativo. La corrección cuesta $O(T^{2/3})$ y la distancia adicional es $O(T^{1/3})$. Con la primera espiga todavía disponible, la norma dos de la longitud queda acotada por $C(1+D_0+T^{2/3})^2$. Así el costo del fallo es
$$
 C\big(M+(1+D_0+T^{2/3})^2\big)e^{-c_0S/2}.
$$
Es rápido uniformemente sobre $S\ge l^a$ para $a>0$ pues $T=l^{3/2}S$. Las mismas dos elecciones exteriores sin losa central aseguran finitud de $J_B(s)$.

**Dos telescopios.** Los argumentos de §§2–4 sirven con $B=R'$ directo, ahora con equilibrio exacto e invariancia bajo cualquier traslación. Por la triangular, condicionamiento en las formas y suma de $\ell^{-3/2}$ pasos con los mismos desplazamientos,
$$
 \mathbb E_*\big|K(B_{0,1};f,g_*)-K(R_{0,1};-g_*,-f)\big|
 \le C\ell^{0.3},\qquad B\in\{A,R'\}.
$$
El segundo término es idéntico en las dos desigualdades. La desigualdad triangular con ese término intermedio compara directamente las dos masas de orientación positiva, aun para listas variables con $T$. Se evita así una aplicación previa de (Adj) y hasta el paso auxiliar de tomar límites con listas fijas. En ambas masas volver a $g$ cuesta a lo sumo $\delta+\mathbb E\omega_\delta(B_{0,1}\beta)$ en $[-D_0-1,D_0+1]$. Por §2 a umbral $\delta^{1/4}=\ell^{0.01}$ y momentos del supremo el costo es $O(\ell^{0.01})$.

Para fijar una sola potencia basta pedir, por ejemplo, error $O(l^{-7})$ por terna. El orden de desarrollo $4000$ da $Q^{-1000}=l^{-10}$ y el costo Lipschitz del ruido es $O(l^{40.01})$. Con $j=4000$ en la localización, $HD^{-j}=O(l^{-9.99})$. La composición de núcleos y el factor $2M$ dejan margen. Los demás momentos, diferencias y truncamientos requieren sólo finitos órdenes, fijados antes de elegir $a$ en $S\ge l^a$. Con $m=\lfloor T^\lambda\rfloor$, $0<\lambda<(1+2a/3)^{-1}$ y $l=m^{2/3}$ se cumple ese requisito. Cualquier $0<\zeta<2\lambda/3000$ da $T^\zeta\le D_0$ y $C\ell^{0.01}\le C'T^{-\zeta}$ para $T$ grande. Esto prueba (Masas) con el mismo exponente para el dominio y la precisión, sin condición de separación ni cardinalidad entre espigas.

## 6. De listas finitas a la integral firmada de N348

**Extensión por los gráficos.** En las coordenadas originales de una losa de duración $d$ escribamos $\ell=d^{2/3}$, $S=Td$. Sea $P=A_{s,s+d}$ o $R_{s,s+d}$. Considérense dos familias deterministas no vacías de restricciones
$$
 f(x)\ge a,\quad (x,a)\in E,\qquad (P f)(y)\le b,\quad (y,b)\in F ,
$$
sobre el perfil $f$ de medida $\mu$. Se admiten subconjuntos arbitrarios $E,F$ del cuadrado de radio $U$ y niveles repetidos. Basta elegir una sucesión densa en $E$ y otra en
$$
 \{(y,b,i_{s+d}(y)):(y,b)\in F\}\ \subset\ \mathbb R^2\times\mathbb Z .
$$
Cada conjunto es separable por la segunda numerabilidad del espacio ambiente. Se usa la topología discreta en la fila. Así, para recuperar cualquier desigualdad superior, la aproximación acaba en su misma fila. La respuesta de $A$ es constante en la fila terminal y la de $R$ continua para casi toda entrada por (Global). Las restricciones inferiores pasan por continuidad de $f$. Esto cubre incluso espigas aisladas y límites laterales de celdas, sin sustituir el test de salida por su envolvente.

Se conserva desde el primer paso un nodo de cada signo. Las dos restricciones solas dan masa a lo sumo
$$
 2U+\mathbb E|\beta(x)-\beta(y)|+\mathbb E|(P\beta)(y)-\beta(y)|
 \le C(U+\sqrt U+\sqrt\ell).
$$
Se puede por tanto pasar a la intersección decreciente de eventos finitos en ambas leyes. Para listas con abscisas repetidas se toma el máximo inferior o el mínimo superior en cada abscisa. El cambio $f(\ell x)/\sqrt\ell$ lleva $\mu$ a $\sqrt\ell\,\mu$ y el núcleo normalizado tiene fase $\{\theta+cTs\}$. Para $S\ge T_0$ de N293.26, si $U/\ell\le S^\zeta$ y $\ell\le1$, la diferencia absoluta de masas es a lo sumo
$$
 C\sqrt\ell\, S^{-\zeta}.
$$
Para familias aleatorias independientes de la losa y de la entrada se aplica la desigualdad a parámetros fijos, siempre que los tests originales sean conjuntamente medibles. No hace falta seleccionar las sucesiones densas mediblemente. En N348 las pruebas en intervalos de funciones continuas, en conectores afines y en la partición de filas con sus bordes son medibles directamente.

**Presupuesto.** Si $U\le C\ell^{-D}$ y la suma integrada de valores absolutos de los coeficientes de los tests es $\le C\ell^{-B_0}$, el error total queda acotado por $C\ell^{1/2-B_0}(Td)^{-\zeta}$. Para $T\ge\ell^{-A_*}$ basta
$$
 \zeta(A_*-3/2)>\max\{D+1,\ N+B_0-1/2\}
$$
para obtener error $O(\ell^N)$ con el dominio requerido. El número de restricciones dentro de cada intersección no figura en esta elección. La cota de la masa inicial asegura integrabilidad antes de restar términos con signos.

### Comprobación de las condiciones de uso

En N348.190–247 cada lista de marcas y cada vector de niveles de integración se fijan antes de condicionar. El indicador de lista se conserva en la integral. El campo futuro y el ensamble de Airy usado para representar el pasado son independientes del núcleo central. En N340.283–325 el valor inicial de la diferencia se recupera desde el lado previo a las ventanas por el promedio de la curva compensada y los incrementos de DV, bajo la premisa de mezcla allí usada. Tras reflejar para los orígenes menores se utiliza el mismo ensamble. En un tramo exterior, tomar el límite superior del segundo argumento de un máximo cuyo primero converge preserva la igualdad de (Propagar). Las lecturas que copian el nivel entrante en cada ventana son por ello exteriores. Las pruebas superiores de (Corridos) son exigencias inferiores en la primera curva porque ésta entra restada en el máximo. La profundidad de aproximación puede escogerse para la lista fija antes de ver las muestras. No importa para el presupuesto.

Rehice las identidades de N340.329–404. Para una línea, en la ventana $[0,1]$ dentro de $[-S_0,S_0]$ la esperanza condicional del inverso de aceptación es la razón de las probabilidades de orden sólo exterior y de orden completo. Es la desintegración en los dos puntos interiores, cuya densidad con orden completo incluye el factor de aceptación. Bajo el orden exterior, subir las dos puntas grandes en $B+2\sqrt{S_0}$, con $B$ como en N340.339, da por monotonía probabilidad absoluta positiva a las cotas superiores $x+CB,y+CB$ en las dos puntas interiores. Subir éstas en $D=1+\operatorname{osc}_{[0,1]}f_2$ para la barrera $f_2$ conserva el orden exterior y cuesta como máximo el factor inverso $\exp(C(D^2+DB)/S_0)$ por las dos densidades de transición exteriores. El puente interior tiene entonces probabilidad uniforme de aceptación. Con (O2) la parte aleatoria del exponente se domina por $C_{S_0}+C'S_0^{-1/2}U_0^2$ con cola gaussiana de $U_0$. Se integra eligiendo $S_0$ grande. Para ventanas menores se condiciona en la de longitud uno y el numerador de la razón queda acotado por uno. Así se pueden cortar las aceptaciones pequeñas por unión, sin integrar productos de inversos.

En la medida $\mu$ el primer valor de punta tiene medida Lebesgue. Las densidades de transición en los $K_j$ se cancelan con las de los puentes libres. Quedan los dos factores de conectores por ventana divididos por la aceptación y la transición entre extremos exteriores, y los inversos de las transiciones de los huecos. Esto reproduce exactamente (Puentes unidos) conjuntamente con las desviaciones libres y el orden. Por $a'_{j+1}-c_{j+1}=b'_j-c_j$, los incrementos de las cuerdas de huecos son $O_N(\sqrt{h'\log(1/\ell)})$ en los cortes, y sus longitudes son $\ge2h'$. De ahí las cotas polinómicas de densidad y derivadas logarítmicas. En una celda de longitud $q$ de N348 la variación de esas cuerdas cuesta $O_N(q\sqrt{\log(1/\ell)/h'})$. Los puentes de relleno tienen el módulo por reflexión y las prolongaciones externas se controlan por una recta de pendiente uno con intercepto $v$ por el máximo con deriva. Así $q/\sqrt\ell=\ell^{0.498}$ domina a $C v^C\sqrt q=Cv^C\ell^{0.499}$ para $\epsilon$ pequeño. Por (Centro corto) y el margen $2h'$ de las salidas, la identidad $(P H)(z)=c_j+(P f)(z)$ vale fuera del fallo pagado en la representación verdadera. El perfil $f$ sigue actuando en toda la recta.

Sólo hay $O_M(1)$ nodos de la exploración en las ventanas, pues se saltan los interiores de los intervalos marcados y cada borde agrega un número acotado de nodos. También hay $O_M(1)$ del ancla gruesa por su paso $\ge r_0/2$. Para la derivada basta un único código de $H$ en cada nodo interior y los datos exteriores de todas las diferencias con actualizaciones omitidas. Para la lista y el peso se añaden aproximantes de las diferencias reales sólo para los índices de $S$ de N348, a lo sumo tres. La propagación por máximo es 1-Lipschitz. El error $3\xi$ en los nodos verdaderos deja franjas de volumen $\le C\ell^{-D_4-3}\xi$ en los niveles, pues sus centros verdaderos son independientes de los niveles para la lista prefijada. Las partes polinómicas del peso cambian en $O(\xi)$ fuera de las franjas. La derivada cambia en $O(kv^{p+1}\xi)$. Con $D_5>4N+D_6$ la densidad varía relativamente en $O(\ell^{2N})$ sobre cada caja. Estos errores y los fallos a precisión $\ell^{2N}$ se cobran bajo la ley verdadera por lista antes de expandir, contra volumen $O(\ell^{-3})$ y coeficientes acotados por potencias fijas de $v$.

En N348.235–247 se desarrollan primero las cajas distintas de las puntas, por diferencias de semirrectas inferiores para alturas y superiores para máximos corridos. Los intervalos $[a,b)$ y $(a,b]$ conservan las fronteras respectivas aun con átomos. El orden débil tiene la misma masa que el estricto en el puente previo al desarrollo, porque fijando el residuo de la función triangular positiva en el interior, el contacto sin cruce fija un solo valor de la normal continua. Cada restricción de un conector es exterior si su coeficiente interior es cero y en otro caso es inferior en esa punta. Un coeficiente muy pequeño puede producir un umbral enorme. Si alguna exigencia supera $\ell^{-D_3}$ se descarta **el término entero** con la caja de puntas y el orden aún presentes. Su módulo queda dominado por dos veces la integral verdadera en esa caja sobre $\sup_{\cup K_j} f>\ell^{-D_3}$, aparte de los pesos numéricos. Se suman las cajas disjuntas de puntas y se absorbe cualquier potencia fija de las demás cajas con los momentos de las alturas reales. Un piso común $-\ell^{-D_3}$ en los $K_j$ absorbe las exigencias demasiado bajas.

Sólo entonces se expanden las cajas de puntas, con sus umbrales ya acotados. En cada término queda una prueba inferior por el piso y una superior en $C$ por haber al menos una marca y una consulta en el producto. El futuro tiene acceso y valores acotados en los exteriores conservados. La derecha de (Salida de la lista) usa los desplazamientos exteriores y queda fijada sin consultar el núcleo central ni el perfil $f$. No se impone piso en los huecos. La extensión por los gráficos y el presupuesto de este apartado dan exactamente el error por lista de N348.247. Perder el piso común al expandir, aplicar la comparación a una ley condicionada a la caja o cobrar la aproximación en probabilidad una vez por cada sumando firmado invalidaría esta cuenta. Ninguna de esas operaciones es necesaria.

## 7. Cotejo y versiones

Después de reconstruir la comparación cotejé [N294, §§2–10](finito_entrada.md). Coincido en los signos, los alcances de las dos escalas, el límite de las decisiones borelianas y la necesidad de conservar el corte vertical ante falta de acceso. El ejemplo de N294.144–149 contra la independencia sólo marginal queda excluido en N292.114. N294.254 también usa dos copias del paisaje para obtener la inversión de rectángulos a listas fijas. En §5 anterior se comparan directamente los dos telescopios a la misma escala. El cambio de N231, conservado en N298, a N299 sólo afecta al texto posterior a la línea 86, fuera de la inversión algebraica usada aquí.

Fechas de modificación de las versiones consultadas, hora de Santiago UTC−03. Comparé los SHA-256 completos y las fechas con el [inventario](../VERSIONES.tsv). Los rangos indican las líneas pertinentes a esta revisión. Para los insumos tomados como premisas indican el enunciado o la especialización utilizada.

| Fuente | Líneas | Fecha local | SHA-256 |
|---|---|---|---|
| [N017](../prueba/01_modelo.md) | 5–22 | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| [N055](../prueba/16_difusivo.md) | 3–9, 63–68 | 2026-12-14 19:30:53 | `035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149` |
| [N168](../prueba/61_conversion.md) | 5–27, 37–48 | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
| [N245](../alternativas/potencia.md) | 5–19 | 2026-12-15 01:15:26 | `93d0ac1ebf1a3cfbc75640b48c241f883dadc4a4d6237771b06ce214ffe4adb4` |
| [N001](../prueba/60_compacidad.md) | 24–117 | 2026-12-14 18:25:20 | `8d40c343c8410f87998bf1d767a26bf0d77da4c72598c377b90a919dd47831b4` |
| [N232](../prueba/73_referencia.md) | 5–21 | 2026-12-15 00:52:20 | `7310862c0d6d271d44b049e97c1c35a2ff049d36751b67c69d1349f831d27a68` |
| [N007](../prueba/75_tubos.md) | 5–52, 60–72 | 2026-12-14 18:24:02 | `b8f4c029dc71e30d3bac2aef6d7f2bfbfd425b2a65a6a3afd69c98527bb36863` |
| [N229](../prueba/70_interfaces.md) | 5–58, 62–136 | 2026-12-15 00:52:20 | `8ad3c73df092a9083c8d2be1cce48bbe658807dd9cd88d67559a8ff6b6d09801` |
| [N230](../prueba/71_barreras.md) | 3–22, 67–126 | 2026-12-15 00:52:20 | `4d98ca8502d9d735f0bb3f6dc3adf16c831bd35ccc57480a13449b972cf60ec7` |
| [N298](../revisadas/72_transicion_v2.md) | 12–20, 86–97 | 2026-12-15 00:52:20 | `d8bd38640c61e425c8567ec1b248142598342a37d9d1c20ab5f436d577f8e690` |
| [N299](../prueba/72_transicion.md) | 3–66 | 2026-12-15 03:49:18 | `cc2807d43605314cba211597b0d4f882fe3241260ab28e5055409851ac89297e` |
| [N286](../alternativas/hueco_browniano.md) | 7–79 | 2026-12-15 03:18:47 | `56e2e46c6a93ba2f362d5c64e97ad32195e474dde6411ba6fee009445d217619` |
| [N288](../alternativas/finito_entrada.md) | 5–90 | 2026-12-15 03:25:44 | `1c10fb64b78cdb49f81304dc97609b7608f7c2746dac0fd71ec6774e5160347b` |
| [N292](../alternativas/finito_visitas.md) | 3–125 | 2026-12-15 03:31:15 | `51eec92702830f94212d61cab85378ac3f8336cde9a4281b34b6a8106234edd5` |
| [N293](../alternativas/finito_barreras.md) | 5–196 | 2026-12-15 03:33:52 | `2b3b6fbb61577c13a1c3a564fd97241d2906e63a718600f0487c0a271f89ed0f` |
| [N328](../lecturas/disjuntas.md) | 105–157, 165–206 | 2026-12-15 04:43:38 | `fd20862db06b1671f4e5f1a0724f94e30f4564fb1d7dc6d91de06b09a0b9b1c4` |
| [N340](../lecturas/potencia_matriz.md) | 20–100, 169–185, 273–448 | 2026-12-15 04:56:19 | `8a0facb39248921963f579d4d2cd68e24860e6ec1a0db993cc3f3fa1bca83f34` |
| [N348](../alternativas/potencia_campo.md) | 29–247 | 2026-12-15 05:13:37 | `e86719265f23ff2d8981572cef39c4f359c8e6d21dfc31bc196cc63f3a847ebc` |
| [N294](../lecturas/finito_entrada.md) | 3–254 | 2026-12-15 03:39:07 | `f4a2b40d40cc9950fd7cf20627c31b1f22cf1220773646bece127c0b89c49192` |
