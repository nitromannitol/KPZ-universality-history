# Segunda lectura adversarial de N200 · Contacto con exterior y prolongación de la comparación

15 de diciembre de 2026, America/Santiago. Revisión matemática interna por un segundo agente. Alcance y huellas en §10.

**Dictamen sobre [N200](../alternativas/masa_local.md).** Verifico (Consulta-local), (Aristas-local), (Contacto-local), (Masa-acotada) y la mejora a $C\exp(-d\sqrt{\log n})$ que se declara allí. La única reserva de formulación afecta a los auxiliares del ensayo en L41–47, si se permitiera compartirlos con el exterior de L19. Doy abajo una formulación suficiente y el contraejemplo a la más amplia. Las aplicaciones escritas usan la suficiente.

Trabajo antes de (CU), localmente uniforme en el precio determinista $r$ de un compacto interior, con ampliaciones fijas dentro del abierto. $c=v'(r)$, $r=-G'(c)$, $j_v=v(r)$. Los supremos de cotas en precios y destinos no expresan simultaneidad de los éxitos en esos parámetros. El fondo es la ley ordinaria de los relojes, con equilibrio causal entero. $\eta_i=h_{i-1}-h_i$, $f_i=1+\eta_i^+$. En los caminos se usa $H=-\infty$ sin acceso, incluido en las composiciones. La convención de $H^+$ sólo serviría para los momentos ordinarios con piso.

Los §§1–5 reconstruyen la candidata, sin invocar resultados de su continuación. Los §§6–7 contienen un refuerzo y una refutación. En §8 doy una derivación de la tasa de potencia y el contraste con [N201](../alternativas/continuar.md), aparecida durante esta lectura. Propongo además en §9 un límite local en variación total, sujeto a nueva revisión. Ninguno de §§6–9 se utiliza para validar N200.

## 1. Qué se renueva y qué puede seguir dependiendo del punto

**N200 L5–47, 01 L5–22, 34 L13–19.** En la medida base se fija primero $(i,u)$, con $u<0$ anterior a los dos destinos, y luego se integra con conteo y Lebesgue. Anclo en un corte anterior a la operación en cada comparación de dos ambientes. En la cuenta determinista de varios cortes usaré una sola ancla común. La versión causal sale de los gradientes en los tiempos racionales y la evolución entre ellos. En particular la entrada a $u-R$ se conserva al volver a sortear el rectángulo posterior. Se puede agotar por horizontes finitos y descartar los nulos por Tonelli, sin un mismo nulo para todos los puntos de prueba.

Pongo $a=i+1$, $P,Q$ para los premios hacia $F,G$. En $J_i$ se tiene
$$
 D_i=\max(F-P_i,G-Q_a)-h_i(u)\ge0.
$$
Los soportes viables son finitos por el cono. Al conservar el futuro estricto en $u$ se conservan $J_i$ y todos los precios. Para el ensayo $E$ de (Consulta-local) supongo que, dada la información exterior auxiliar si la hay y dado el futuro que lo selecciona, sólo lee los relojes en la caja indicada y aleatoriedad privada. Su probabilidad en estos últimos datos es $\le b$ uniformemente. Basta desintegrar primero cualquier aleatoriedad exterior independiente de todos los relojes. Las constantes no dependen de esta fijación.

Esta precisión es necesaria. Si una moneda independiente de todos los relojes, de probabilidad $b$, se usara a la vez como $A$ y como $E$, el lado izquierdo de (Consulta-local) sería $b\mu_1(D_i\le z)$ y $\Lambda=b\Lambda_1$. En el punto $i=0$, $-1<u<0$, destinos $0,1$ simultáneos, hay masa positiva a algún $z$ fijo por ausencia de anillos en las dos filas hasta cero y finitud de los gradientes. Tomando $L=1$, $m\to\infty$ y luego $b\downarrow0$, la cota de orden $b^{3/2}$ es imposible. No hay tal moneda compartida en los dos aumentos de tasa de N200.

### Comparación por caminos

**N200 L50–59.** Uso una copia íntegra independiente y tomo de ella sólo $\mathcal B_R(i,u)$. Exijo el techo de $16R$ cobros hacia cada sitio en radio $100R$ en cada uno de los dos ambientes puros. No lo exijo a priori en el ambiente mezclado. Un camino de este último que cobre en la caja tiene hasta tres segmentos consecutivos de cobros por monotonía de la fila. En la lista de la izquierda, si no es vacía, el último es en $i-R-1$ porque para entrar hay que saltar una unidad. La lista central acaba dentro. Si la última tiene al menos $16R+1$ cobros, la corto después de esos primeros cobros y su fila final es a lo sumo $i+R+16R+1$. Cada lista así examinada se realiza en su ambiente puro y se prolonga en los dos extremos por permanencia, conservando al menos los cobros indicados. Esto también vale cuando el primer cobro de la lista es un avance desde fuera de su recinto. Por tanto el total es $\le48R$.

Inicio y fin del camino distan a lo sumo $49R$ de $i$, y entre ambos hay a lo sumo $48R$ gradientes iniciales. Si su módulo es $\le R$ la ventaja del camino sobre el nivel inicial en su fila terminal es $\le48R^2+48R$. Ese nivel sigue disponible en el otro ambiente. Cualquier camino sin cobros en la caja conserva sus avances en el otro ambiente y admite posibles cobros adicionales por permanencia. Repito la comparación en sentido contrario. Esto acota la norma supremo de la diferencia y paga a lo sumo el doble en $D_i$. No se presupone un cono determinista global. Basta el cono finito para cada término de (Caminos).

### Las causas del fallo

**N200 L63–88, 01 L9–15, 07 L82–98.** Para $R_j=2^j R_0$ el fallo por cobros se lee hacia atrás hasta $16R_j+1$ marcas. Lo detecta una caja de radio $120R_j$, con costo $\le C R_j(2\mathrm e/16)^{16R_j}$. Para el gradiente inicial en cada fila se rebaja el umbral del parámetro en (Testigo) por una constante, quedando comparable con $R_j$. A duración $v\gtrsim R_j$ la caja centrada en el punto necesita $H=C(v+R_j)$ y el costo es
$$
 C\exp[-dR_j^{7/9}v^{2/9}].
$$
En particular $H\asymp v$. En la corona $R_k\le H<R_{k+1}$ sólo se pagan $j\le k$, $O(R_j)$ filas y una cantidad acotada de escalas de $v$ por $j$ y fila. El fallo total $V_k$ usa sólo $\mathcal B_{R_{k+1}}$ y cuesta $\le C e^{-d'R_k^{2/9}}$. Se puede incluir la frontera temporal determinista, nula a punto fijo. El mismo cálculo de palabras en la copia pura da probabilidad de éxito $\ge1/2$ a partir de $R_{\min}$.

Sea $k$ el último testigo, si existe. Un fallo a radio $R_{k+2}$ tendría un testigo posterior, salvo nulo. Si no hay ninguno se usa $R_0$. El radio propuesto es determinista **en cada sumando**. No puede declararse ordinario el ambiente de llegada después de seleccionar aleatoriamente ese radio. En el sumando $k$ con $R=R_{k+2}\le m^\delta$ queda la inclusión en
$$
 \{E,V_k\}_{\rm original}\ \cap\
 \{A,J_i,D_i\le z+C R^2\}_{\rm llegada}
$$
al restringir al éxito de la copia. Primero se integra en la copia a costo dos y se quitan las demás condiciones originales, en particular la ausencia de testigos posteriores. El primer grupo sólo lee relojes descartados y auxiliares privados, una vez fijado el futuro. La llegada usa el complemento y los relojes frescos, y tiene la ley ordinaria antes de imponer su segundo grupo. Por tanto el costo del primer grupo es $\le\min(b,C e^{-dR_k^{2/9}})\le C\sqrt b e^{-d'R_k^{2/9}}$. En el caso sin testigos se usa $b$ solo. Si el radio no cabe basta la suma ordinaria para $R_k>m^\delta/4$ por $m^{a_0}$, de costo $\mathfrak e$. A $m$ grande $R_0\le m^\delta$.

Para $B=1024$ y $w=w_B$ de N200 se cumple
$$
 w(z+C R^2)\le C w(z)e^{C'(\log(2+R))^B}.
$$
Cuando $z\ge C^2R^4$ uso que $(\log(2+z))^{B-1}/\sqrt{2+z}$ es acotado. En el complemento se acota directamente $\log w(z+C R^2)$. La serie en $k$ converge uniformemente porque $R_k^{2/9}$ domina cualquier potencia fija de $\log R_k$. El factor del primer sumando es el de $L$ porque $R_0\le C(1+L)$. Ésta es precisamente (Consulta-local). La cota por $\Lambda$ se aplica recién al integrar en todos los puntos.

## 2. Soportes y exponentes

**N200 L91–100.** Para una consulta de fila $k$ con $\ell+|k-i|\le m^\delta/10$ en cada punto de integración, el testigo de duración $v\gtrsim x$ de 07 se incluye en la caja de radio $\ell+|k-i|+Cv$. El factor debido a $v$ se absorbe en la raíz del costo ordinario, pues a $v\asymp 2^t x$ el exponente negativo es de orden $x\,2^{2t/9}$. Las duraciones que no caben tienen $v\gtrsim m^\delta$ y dan costo $\mathfrak e$ por la suma ordinaria con volumen. Hay a lo sumo $C\log m$ ensayos que caben. Para $x$ acotado basta $\mu_A(D_i\le z)\le\Lambda w(z)$. Esto verifica (Sitio-local), también con desplazamientos deterministas que dependan del punto.

**N200 L102–124, 15 L43–54.** Escribo $g_0(t)=\lceil\exp[(\log(2+t))^4]\rceil$. A $h$ grande las potencias respectivas de $\log h$ que acotan los logaritmos de $P=g_0(h)$, $W=10P$, $Z=W^4$, $L=g_0(Z)$, $a=Lg_0(L)$ y $S=2a$ son $4,4,4,16,64,64$. Con $z\le z_*$ y $r_0$ fijo, $\log S=O((\log m)^{1/8})$. Las primeras rectas de $T=\exp[C_3\log^2(C_3s^4)]$ para $s\le S$ tienen $\log T=O((\log m)^{1/4})$. Así $S,T=m^{o(1)}$ y caben en la zona protegida incluso tras multiplicar por constantes. El factor $w(Z)$ puede ser mucho mayor que $m^p$, pero su **logaritmo** es $O((\log h)^{4096})$. Al multiplicar $\mathfrak e$ por potencias de $S,w(Z)$ y por los factores de (Consulta-local) para las cajas que caben, el resultado sigue siendo de la clase $\mathfrak e$ al reducir el exponente de potencia. En la parte con $\Lambda$ se pide un exponente de $\log h$ estrictamente mayor que las pérdidas antes de fijar cada umbral. Las constantes de esta parte se eligen según el compacto y los exponentes de los errores, sin depender de $a_0,\delta,r_0$ para $h$ grande.

**Dos encajes.** Repito 14 L68–97 para longitudes $1\le b\le C_2 s$ y $\delta'=s^{-4}$. En 07 L46–78 elijo su $P=T$ con la constante del encaje suficientemente grande en una ampliación, por lo que $b\le\delta'T/10$ y $T_{j+1}=T_j^{3/2}$. La primera comparación en los mismos relojes de equilibrio sólo usa la inclusión del fallo en una unión numerable. Si el radio $C(S+T_{j+1})$ no cabe, $T_j\gtrsim m^{2\delta/3}$ y sumar $C e^{-dT_j^{5/12}}$ con el volumen cuesta $\mathfrak e$. En los otros ensayos $(\log(2+S+T_{j+1}))^B$ se absorbe en $dT_j^{5/12}/4$, por $\log S\le C(\log s)^{16}$ y $T_j\ge T$. Lo mismo vale al bajar de una escala de la lista a su raíz. Una salida de los conos al medir las primeras rectas es un ensayo local hasta el umbral, de costo exponencial en $T$.

Para acotar las colas peligrosas de esas rectas ya truncadas basta la **ley ordinaria**. En ella el segundo encaje se centra en $c\pm2\delta'$, y 12 L71–86 da error de centros $\le C b(\delta')^{1/3}=O(s^{-1/3})$. Por 11 L100–106 se obtiene el error $\sqrt b(\log s)^{C_4}$ con costo $C e^{-(\log s)^{b_1}}$ a cualquier $b_1$ fijado antes de $C_4$. Al transferir a $\mu_A$ se pierde la raíz, $w(Z)$ y el factor de radio $O(S+T)$, suficientes aún con las listas polinómicas en $S$. No hay una comparación de equilibrios ya sesgados.

**Óptimos.** En 13 L22–42 trunco los alcances tras $3v$ avances a duración $v=s$ o entera entre $\sqrt s$ y $s$. Tanto la salida del cono como las pruebas de máximos afines y del competidor de desplazamiento $\lfloor cv\rfloor$ se localizan así. Para este último 05 L3–10 descuenta también el fallo de acceso. En el corte anterior a cada tramo la tolerancia del encaje es $O(\sqrt v(\log s)^{C_4})=o(v^{2/3})$. El desvío estimado con $r\pm v^{-1/8}$ sigue acotado por $C s^{19/24}+C s e^{-d\sqrt{\log s}}$, permitiendo la interpolación por monotonía. El máximo con piso de la banda es medible allí y su cota a costo $O(a_s)$ se transfiere por (Consulta-local). El piso se desactiva porque $j_vs\gg a_s$. Para retirar la entrada a todos los orígenes de la banda se usa $\sqrt{R_s}(\log s)^{C_4}=o(a_s)$ con las **escalas de 13**, no las de 22. Da el control de los puntajes de los óptimos de equilibrio con tolerancia $\sqrt s/L_s^2$. Los extremos dependientes de la losa están cubiertos por las listas deterministas previas.

## 3. Los dos cambios de tasa y la elección de lista

**N200 L127–135, 15 L56–74.** La banda a duración $P$ cabe en $\mathcal B_{3P}$. Elegido un óptimo antes de agregar marcas, la ganancia adicional en su fila ocupada tiene media $12h$. Supera $6h$ con probabilidad al menos $3/4$ para $h$ grande. En la banda de volumen $V$, para $\lambda'=12h/P$ se tiene $(\lambda')^2 V\le Ch^2/L_P^8$. El fallo de densidad dos se mide en la muestra aumentada, como evento del original y los auxiliares, de probabilidad ordinaria
$$
 C\exp[-d\min(1/((\lambda')^2 V),1/\lambda')].
$$
Como $\log L_P\asymp(\log h)^2$ es admisible al aplicar (Consulta-local) en el déficit **original**. Los excesos de alcance hacia la derecha y cobros hacia los sitios de radio $W$ se detectan al superar $8P$ o $40P$, respectivamente, en radio $O(P)$ por dominación por tasa dos. A la izquierda no hay efecto fuera de esa banda ampliada. Se piden los gradientes originales de inicio y de fin en radio $60P$, de módulo $\le P$. La comparación con la permanencia da incrementos y diferencias interiores $\le CP^2$, y en el interior $b_{i,k}\le z+CP^2$. Queda el margen $Z=W^4$ para las tres condiciones interiores y ganancia de al menos $6h-z\ge5h$ en la exterior. La llegada conserva $A,J_i$. Tras quitar las condiciones iniciales, la cota dos de densidad da (Aumentar) con $\mu_A$.

**N200 L137, 15 L76–85.** Antes de fijar una lista, con $D_i\le Z$ se excluyen los fallos de (Ahorro) a duración $S$ y en los tramos de duración $L$ hacia todas las filas pertinentes. Cada prefijo de un óptimo realiza la altura ordinaria. La excursión lateral de cada tramo no supera $2R_L+2$ y se quita una cantidad acotada de cajas, incluyendo las dos caras de los avances. Ya no se imponen estos éxitos al fondo tras elegir la lista. Se restringe la **lista misma** a las regulares contenidas en el rectángulo de radio $10S$.

A punto fijo, el exterior de ese rectángulo fija $A,J_i$, precios y entrada. (Inserción) de 01 L113–119 se itera en el interior para los cobros de una lista de decisiones fija en orden temporal, admitida también la vacía. Todos los certificados anteriores sobreviven al agregar marcas si se permite omitir cobros verticales en los certificados. La lista elegida maximiza y desempata con un orden independiente del resto de las marcas. Requiere excluir todo certificado preferible, incluso los que toquen el exterior. Fijado el valor de la lista, las restantes condiciones de (Separar-filas) son cotas superiores. Así $E_\pi$ decrece en el fondo interior. Reintegrar cuenta una única vez cada realización con lista admisible. No hay que asociar los indicadores adicionales de los buenos controles de relojes.

**N200 L139–143, 15 L87–113.** La región restante $\mathcal R_\pi$ es determinista con la lista dada. Aunque el competidor de $Q_\pi$ use relojes exteriores, el tiempo contado dentro admite cobros añadidos de media al menos $10Z$. Ganar más de $3Z$ destruye $E_\pi$. Condicionado en el exterior, por decrecimiento,
$$
 \mathbb P_+(E_\pi)\le\mathbb P(E_\pi,Q_\pi^c)+Ce^{-dZ}\mathbb P(E_\pi).
$$
En la lectura inversa de la densidad no hay marcas de la lista en $\mathcal R_\pi$. Controlo previamente en la realización total los conteos de la unión y de cada caja, con el umbral de 15 L102. Al restar a lo sumo $CS/L$ cajas se paga en el logaritmo
$$
 C Z^2L_S^{-8}+C Z(\log S)^{B_2}(L_S^{-4}+L_L^{-4})=o(1)
$$
para cualquier exponente $B_2$ fijo. En efecto $\log L_L\asymp(\log Z)^2$, mientras $\log\log S=O(\log\log Z)$. Se obtiene la minoración por $1/2$ en las realizaciones originales buenas. Los conteos se descuentan tras reintegrar, con $D_i\le Z$. Ésta es la razón de que el recorte previo no destruya la desigualdad de cambio de tasa para una lista.

**N200 L145–149, 15 L115–131.** En la prueba creciente es indispensable restringir el camino a radio $10S$. La prueba sin marcas de $\pi$ admite retirar toda la lista. La existencia en el fondo solo con las otras tres propiedades crece por adición. Dada $\pi$ y el exterior, se mide en el interior y se mayora extendiendo con relojes ordinarios independientes. En 13 L45–53 se usa un conjunto ahora fijo con $\le CR_L\le L_a$ filas en cada sección y $O(S)=O(a)$ salidas en cada mitad. La cota de (Delgada) es uniforme. Por asociación interior de 01 L121–134 la intersección con $E_\pi$ decreciente cuesta a lo sumo el producto. Tras reintegrar se paga la probabilidad pequeña por $\Lambda w(Z)$. Usar directamente la prueba creciente sin restricción espacial podría releer una parte del exterior ya fijado.

## 4. Cruce, longitud de pago y exponencial

**N200 L151–165, 15 L21–39 y L133–169.** A nivel entero $l$ se separan $Q_k\le P_k+l$ y $Q_k>P_k+l$, descartando la inaccesibilidad doble. Para el primer destino anterior, de fila $x$, en el intervalo de acceso a $x$ la existencia de una mejor opción estricta al segundo por una fila $y\le x$ en esa época es una condición inicial en $k$. En efecto al bajar $k$ se cruza su camino a $x$ con el camino anterior a $y$, aumentando débilmente la ventaja relativa de $y$. Para $y\ge x$ la condición es final. Al unir y complementar queda un intervalo de la primera clase, también en la lista viable. Con segundo destino anterior se invierten los destinos y el nivel es $-l-1$ por integralidad. En ambos casos hay a lo sumo un paso de primera a segunda clase, incluso con accesos cruzados ausentes. A tiempos iguales basta el mismo argumento tomando una fila futura única. No hace falta monotonía global de $Q-P$.

Cada máximo de clase es no decreciente al avanzar el corte. Se sigue la continuación óptima al destino propio. Perder la clasificación permitiría concatenar una opción opuesta ya en el corte anterior, y la altura alcanzada no es inferior a la transportada. En (Separar-filas) y $|h_a-h_i|\le h$, el nivel permitido más cercano a $Q_a-P_i$ dista $\le Z+1$ por las cotas de $b_{i,i},b_{i,a}$. Además
$$
 F-h_i-P_i\in[0,Z],\qquad G-h_i-Q_a\in[-h,Z].
$$
Luego $|l-(G-F)|\le5Z$ y los dos máximos están dentro de los últimos $2Z$ niveles. Sus ganadores terminan en radio $W$ con altura ordinaria $\ge h_i-2Z$, por el margen $3h$ afuera y el tope de los precios adentro.

Si ambos máximos fueran constantes en la losa, las dos continuaciones desde sus ganadores de inicio realizarían las alturas ordinarias a cada corte. Si se puede pasar de la de $F$ a la de $G$ por un segmento de la lista elegida $\chi$, se obtiene $M_l^G\le M_l^F+l$. El orden opuesto daría $M_l^G>M_l^F+l$. En los empalmes se usan las coincidencias de fila en la cara correspondiente de cada marca. Si ambos caminos encontraran a $\chi$ en ambas mitades se realizarían los dos órdenes. Así uno evita a $\chi$ en una mitad, sin cobrar marcas de la lista allí. Por los controles previos sigue en la banda de cajas y en radio $10S$, y su premio en esa mitad satisface el piso requerido. Sin $Q_\chi$, el tiempo en las cajas restantes en toda la losa es $< S/4$. Por tanto en la mitad disjunta pasa al menos $a/2$ en las retiradas. Esto produce exactamente el certificado **interior** excluido en §3.

Con ancla común anterior a todos los cortes, a lo sumo $10Z+1$ niveles sirven en cada realización. Para cada nivel y cada máximo se pagan a lo sumo $2Z+1$ aumentos enteros con valor posterior dentro de la ventana, incluido uno posible desde $-\infty$. Cada aumento se usa a lo largo de un conjunto de tiempos de longitud $\le S$, y en cada tiempo hay a lo sumo una arista por nivel. El cono de los dos destinos a horizonte acotado justifica finitud de saltos. Toda la cuenta se multiplica por el mismo $\mathbf1_A$. De aquí
$$
 \mu_A(D_i\le z)\le C S Z^2\mathbb P(A)+C'\Lambda/h+\mathfrak e .
$$
Se fija $r_0$ grande para que el error de exponente uno sirva desde $h=r_0$ y $C'/r_0\le1/2$. Después de dividir, $\sup_{z\ge0}SZ^2/w(z)<\infty$ porque $64<1024$. Para $z>z_*$ el cociente es a lo sumo $m^{a_0}e^{-(\log m)^2}$ porque $1024/512=2$. El supremo a absorber era finito por volumen. Para los $m$ acotados se agranda sólo la constante del resto. Queda (Aristas-local), con constante principal independiente de $p,a_0,\delta$.

**N200 L169–175, 09 L19–33, 53–57 y 98, 15 L171–186.** Con $b'_i=h_i+f_i$ el contacto exige $b'_i+P_i>F$, $1+b'_i+Q_a>G$ y
$$
 (1+P_a-P_i)^+=d_F<d_G\le(1+Q_a-Q_i)^+ .
$$
Cuando $Q_i=-\infty$ se toma la última cota infinita. Se sigue $J_i$ también si $P_a=-\infty$, y $D_i\le f_i$ por integralidad. En la clase $l=m_i+K_i$ grande, si los dos gradientes y $K_i$ son menores en módulo que $l/4$ se tendría $l<2+3l/4$, imposible. El test de $K_i$ se detiene al hallar suficientes antecesoras o al agotar la exploración. Hasta entonces sólo inspecciona radio $l+2$ y la unidad previa. Las colas de 09 y (Sitio-local) para los otros dos términos dan costo
$$
 C\Lambda w(l)e^{-d'l}+\mathfrak e
$$
para $l\le z_*$, absorbiendo potencias fijas de $\log(2+l)$ en el exponente lineal y rebajando el umbral un entero cuando se necesita. Multiplicar por $e^{dl}$ y sumar cuesta $\le C\Lambda+\mathfrak e$ con $d<d'$, porque $\log w(l)=o(l)$ y $z_*=m^{o(1)}$. Elijo además $d$ menor que el de (Contacto) ordinario. Éste paga $l>z_*$ por $Ce^{-d''z_*}$, menor incluso que $e^{-(\log m)^2}$ para $m$ grande. La cota ordinaria de 15 ya está demostrada sin el exterior. La multiplicación por el exponencial aquí sólo se hizo tras separar la cola grande. Queda (Contacto-local).

## 5. Celdas y parada en la primera aceptación

**N200 L177–189, 17 L3–18 y L75–79, 22 L31–45, 34 L3–13, 44 L3–32, 49 L14–33.** En la orientación $0,n$ a tiempo cero, $I=I_{0n}\le m_i^2\mathbf1_{\{X_0>0,d_n>d_0\}}$, $B_{0n}\le2I$, $M_n=\int I\,d\lambda\in[1/2,C]$ y $\nu_n=I\lambda/M_n$. En $j\in[N/4,N/2]$, $N=\log_2 n$, el área física de la celda es $\le S(d_j+1)\le n^2$ a $n$ grande. El margen temporal es $3S/2$ y el transversal $(W-1/2)R$, con $S\ge n^{1/4}$ y $R\gtrsim n^{\theta/2}$. El cambio transversal de una caja física de radio $n^\delta$ es $\le2n^\delta$, luego sirve $0<\delta<\theta/2$.

Para cada celda determinista $C$ de esa partición la esperanza ordinaria con exterior $A$ de su masa $m_C$ es la integral de $\mathbf1_A I$ en ella. Por tanto vale la desigualdad de L179. Con $A=\{m_C>2C_1\}$ se absorbe el primer término y se obtiene $\mathbb E[m_C\mathbf1_A]\le2C_p n^{-p}$. Bajo la ley marcada este último valor dividido por $M_n$ controla la probabilidad de que **el punto esté en esa celda y** su masa sea grande. No se multiplica por la probabilidad ordinaria de elegir una celda independiente.

Para la suma escrita en N200 revisé [N192](../alternativas/tres_filas.md) L26–59, 64–121 y 124–136. La primera cota de 07 L59–64 a separación fija con $T=C_2l$ deja en el exponente $dT(T_q/T)^{5/12}$, que absorbe las pérdidas de 14 L19–29 a duración $l+T_{q+1}$ incluso tras sumar $O(l)$ posiciones. Es el control de $b'_i-h_i(u-l)$ que permite pedir sólo $K=\lceil C_0 l\rceil$ llegadas en el primer tercio. La caja de tres filas da probabilidad $\ge e^{-Cl}$, eleva a $i$ por encima de $b_{i-1},b_a$, fija $i,a$ como los ganadores correspondientes tras desempatar a izquierda y no aumenta ninguna otra altura en el corte. No se requiere preservar todas esas alturas. En la ley de llegada, tras olvidar la condición de éxito, la separación única fija $i$ y deja longitud $\le l$ para $u$. Con $l=\lfloor c_*\log L\rfloor$ y $c_*$ pequeño, los fallos ordinarios de antigüedad excesiva y de posición lejana se pagan por 33 L68–79 y 22 L47–52. Para la antigüedad reciente $t=T_n/L<l$ se usa alcance $\ge n$ a edad $2l$, de costo $\le2l/n$, multiplicando por $t$ si $t<1$. En ese caso $t/n\le C T_n^{1-2\theta}/L\le C L^{-2\theta}$. En $1\le t<l$ basta $1/n\le C L^{-2\theta}$. Para $t\ge l$ se usa el confinamiento a edad $2t$. Así (Zona-potencia) admite cualquier $L=n^b$ a $b$ fijo. Se elige $b$ antes del orden de la cota individual. La ventana toca sólo una cantidad polinómica de celdas porque $T_n\le C n^{1/(2\theta)}$. Para $n'$ en el rango común toda cota vale con constantes uniformes. No hace falta un acoplamiento simultáneo de todos los tamaños.

**N200 L191–193, 44 L43–48 y L121, 49 L55–94, 50 L2–79.** La última línea de 44 da explícitamente costo $\le C e^{-d\sqrt N}$ para la frecuencia exterior. La masa deja un corte fijo $t_*$ común, y ante dos madres admisibles la probabilidad de usar la parte común de 50 es $\ge p_* /(2t_*)$. Esta cota integra el indicador de aceptación. El piso $p_*/2$ de cada masa al intentar proviene de 37 L28–37, aplicando el borrado con test uno. A $k=\lceil\sqrt N\rceil$ hay, si no se acepta y valen las dos frecuencias, al menos
$$
 (j_0-j_1-k-4\eta N)/k\ge c_0\sqrt N
$$
intentos. Al comienzo de cada uno se usa la torre sobre el suceso de que exista y se descuenta aparte el fallo de las frecuencias. En el éxito, la suma del costo de (Proximidad) es $\le C N e^{-dk}$ por (Hija-marcada). La indicadora del piso materno es medible en el dato hijo. Las longitudes son conocidas antes de elegir cada transición. Al completar las listas hasta $j_1$, las esperanzas condicionales de tests de ese último dato siguen siendo martingalas en la historia conjunta. La restricción del dato de $j_1$ determina todos los saltados. Ésta es la justificación del uso de la ley marcada en la suma a pesar de las aceptaciones y rechazos. El error es $\le C e^{-d'\sqrt N}$, tanto para las etiquetas como para la masa usando su media $j_v/(2M_n)$. También se conserva en la otra parte de (Comparar) pues 51 L4–27 ya tiene ese costo y el uso de (Unidad) en 51 L31–52 sólo agrega $O(n^{-1/2})$.

## 6. Propuesta de refuerzo · Exteriores distintos y sin hipótesis de volumen

El costo aditivo puede sumarse **una sola vez** sobre una partición infinita. Fijo un radio físico $\rho\ge2$ y una región medible arbitraria de puntos anteriores a los dos destinos. Para cada punto $v=(i,u)$ sea $A_v$ un suceso exterior a $\mathcal B_\rho(v)$, conjuntamente medible en el punto y la realización. Se admite una familia dependiente del punto de forma determinista, por ejemplo el exterior de su celda. Supongo que todos implican un mismo evento medible $A_*$, salvo nulos en la medida de integración. Escribo
$$
 Y(v)=\mathbf1_{\{X_F>0,\ d_G>d_F\}}\exp[d(m_i+K_i)] .
$$
Con $d>0$ suficientemente pequeño y constantes locales afirmo
$$
 \int \mathbf1_{A_v}Y(v)\,d\lambda(v,\omega)
       \le C_*\mathbb P(A_*)+C e^{-c_*(\log\rho)^2}.
 \tag{Familia}
$$
Primero agoto por regiones de volumen y horizonte finitos. Uso $\mu_{\mathcal A}$ y $\Lambda_{\mathcal A}$ de N200 con $\mathbf1_{A_v}$ en el punto y protección $\rho$ en vez de $m^\delta$. La llegada de cada operación a punto fijo conserva $\mathbf1_{A_v}$. Al contar en §4 se usa $\mathbf1_{A_*}$ **sólo después** de terminar los cambios de ley. Las partes principales no cambian. Hay que eliminar todos los gastos por volumen.

Para ello escribo $w_b(z)=\exp[(\log(2+z))^b]$. Sin exterior, 14 L19–29 y 15 L13–19 dan para una prueba de relojes de duración $D\ge1$ y probabilidad ordinaria $\le p$ uniforme, con $J_i,D_i$ de los destinos fijos,
$$
 \mu_{\mathcal A}(D_i\le z,\text{prueba})\le
 C w_{100}(z)\exp[C(\log(2+D))^{100}]\sqrt p .
 \tag{Descarte}
$$
Se soltaron todas las restricciones exteriores y de región. La cota ordinaria es uniforme en el horizonte. Sin prueba se tiene $Cw_{100}(z)$.

1. En la renovación rechazada por radio $>\rho$ se aplica (Descarte) a $V_k$ con $D=R_{k+1}$, $R_k>\rho/4$, y se suma. Queda $Cw_{100}(z)e^{-c\rho^{2/9}}$. En (Sitio-local) los testigos no contenidos se pagan del mismo modo con $D=\ell+v$, $v\gtrsim\rho$, usando que para $x$ grande $x(v/x)^{2/9}\gtrsim v^{2/9}$. Los testigos que caben suman sólo $O(\log\rho)$ copias del nuevo error de renovación. Los argumentos con umbral acotado ni siquiera lo requieren.
2. En los encajes que no caben, $T_j\gtrsim \rho^{2/3}$, $D\le C(S+T_{j+1})$, $T_{j+1}=T_j^{3/2}$. El costo de (Descarte) se suma con error $Cw_{100}(Z)e^{-c\rho^{5/18}}$ tras reducir $c$. Todos esos errores se necesitan sólo para $z\le z_*=\exp[(\log\rho)^{1/512}]$ o para los umbrales de la prueba a esas escalas. Los logaritmos de $w_{100}(z),w_{100}(Z),w_{1024}(Z),S$ y del número de ensayos que caben están acotados por potencias fijas de $1+\log\rho$. Por tanto aún se obtiene $\mathfrak e\le e^{-\rho^\omega}$ con algún $\omega>0$. No es necesaria una versión de (Consulta-local) con error absoluto a $z$ arbitrariamente grande.
3. Al tomar el supremo para $z>z_*$ uso $Cw_{100}(z)/w_{1024}(z)\le C e^{-(\log\rho)^2/2}$ para $\rho$ grande. La cola del exponencial del contacto por 15 L171–186 cuesta $C e^{-d''z_*}$, absorbible en la misma forma de error. La absorción de $\Lambda_{\mathcal A}$ y luego el agotamiento prueban (Familia).

Para una partición numerable determinista en $C$ con recintos protegidos $U_C$, sea $w_C$ la integral condicional de $Y$ en $C$ dado $\mathcal O_C$. Entonces
$$
 \sum_C\mathbb E (w_C-C_*)^+ \le C e^{-c_*(\log\rho)^2}.
 \tag{Exceso-sumado}
$$
En efecto tomo $A_v=\{w_C>C_*\}$ en cada celda y $A_*$ su unión. Uso $\mathbb P(A_*)\le\sum_C\mathbb P(A_C)$ y resto. Esta suma es finita por (Contacto) y Markov. En particular la probabilidad **ordinaria** de que alguna celda supere $2C_*$ y la probabilidad **marcada** de que la celda del punto supere $2C_*$ tienen ese orden para $F,G=0,n$. Para la segunda uso $m_C\le C w_C$ en 49 L16–27 y el piso de $M_n$. Con $\rho=n^\delta$, $0<\delta<\theta/2$, se puede unir sobre todos los niveles de N200 absorbiendo $O(N)$ en el exponente cuadrático. En este paso se prescinde de (Zona-potencia). El control se refiere a la probabilidad de una excepción, no a una cota para todo exterior.

## 7. Refutación del control sin costo aditivo, incluso en las celdas de 44

Fijo $n$ grande e índice admisible $j$. Tomo la celda con tiempo $[-S,0)$ y transversal $[0,d_j)$. Contiene $(0,u)$ para todo $-1<u<-2/3$ en coordenadas físicas. El corte inferior del recinto es $t_-=-5S/2$. Para cualquier $D$ grande hay un evento exterior de probabilidad positiva donde
$$
 h_{-1}(t_-)-h_0(t_-)\ge D,\qquad
 h_0(t_-)\ge\max_{1\le z\le n}h_z(t_-).
$$
Para verlo, dos unidades antes pido diferencias acotadas en esas filas, con cota determinista suficientemente grande. En la primera unidad hago sonar cero suficientes veces, fijando el conteo y congelando las demás filas de la lista. En la siguiente hago sonar $-1$ suficientes veces y congelo $0,\ldots,n$. Sólo se requieren listas finitas de conteos de probabilidad positiva y la causalidad de la entrada.

De $t_-$ a cero en filas $0,\ldots,n$ pido ningún anillo salvo una cadena de marcas en $2,3,\ldots,n$ en ese orden en $(-1/2,0)$. Se prescriben ventanas abiertas disjuntas pequeñas con una marca cada una, alejadas de las fronteras del recinto en cada fila. Se divide esta prescripción determinista entre el exterior y el interior. El exterior completo $A_D$ sigue teniendo probabilidad positiva. La parte interior tiene probabilidad $\beta>0$ dependiente de $n,j$, independiente de $D$ y del exterior.

En la intersección, durante todo el intervalo de prueba indicado, $f_0\ge D+1$, $P_0=0$, $P_1=Q_0=-\infty$, $Q_1=n-1$. Tras la marca simple en uno gana allí $1+h_0$ y la cadena lo lleva a $n$. En 09 L19–33 y L53–57 se obtiene
$$
 X_0=f_0,\qquad X_n=d_0=0,\qquad d_n=f_0,\qquad
 I_{0n}=f_0^2/2 .
$$
Luego casi seguramente en $A_D$ se tiene $m_C\ge\beta(D+1)^2/6$. El supremo esencial de $m_C$ es infinito a $n,j$ fijos. Esto descarta una constante uniforme sin excepción aun para una sola celda. No contradice (Exceso-sumado) ni N200.

## 8. Hacia una tasa de potencia · Comprobación adicional de N201

Partiendo de la cota exponencial de N200 reconstruí la continuación del acoplamiento mediante losas temporales anidadas y la cota del costo de un intento fallido. Al contrastar con [N201](../alternativas/continuar.md) encontré la misma construcción. Verifico aquí sus pasos nuevos, tomando como insumos la frecuencia ordinaria, el empalme y el borrado indicados. Esta lectura adicional no reemplaza una revisión integral separada de esos insumos.

### 8.1. Ley de la madre y frecuencia

En N201 L27–43 basta el cálculo de §5 aplicado **al exponencial** antes de retirar ese peso. Se exige $w_C\le2C_1$, lo que da simultáneamente una cota fija para $m_C$ y el control condicional de $m_i+K_i$ en esa madre. El segundo es más fuerte que pedir sólo $m_C\le t_*$. No se requiere §6.

Para la mejora de 44 L45, 68–83, 102–121 revisé la ampliación de [N194 §6.1](tres_filas.md). El tiempo de separación producido en N192 es $s\in(u-l,u)$, y en general no se puede usar una unidad. Para $l\le\log n$ y centro entero $(b,\lfloor s\rfloor)$, el tramo de tiempos hasta $\lfloor s\rfloor+l+1$ toca a lo sumo dos intervalos temporales y dos transversales por nivel porque $l+1<S$ y $c(l+1)<d_j$. Estas cuatro candidatas son deterministas a centro fijado. Se conserva $t_C+2S-s\ge 3S/2-1\ge2^j$ y $t_C+3S-s\le7S/2+l+1<4S$ para $n$ grande. El margen al presente viene de 42 L33–45. Se sigue pudiendo aplicar la monotonía del déficit de 42 L7–29 y su estimación de frecuencia de 43 L82–111.

Los corrimientos extra $O(\log n)$ son $o(S)$ y $o(R)$, absorbibles por el ensanche fijo de 41 L110. La unión por corona en 44 L102–111 todavía lee sólo esa corona y se siguen teniendo variables independientes en las coronas distintas. Las opciones de fechas en 44 L113–119 dejan a lo sumo una cerca del centro para cada candidata. En las alejadas se mantienen las razones de distancias fijas necesarias para 41 L79–90. Por eso la preparación ordinaria puede hacerse con $l=\lfloor\log n\rfloor$ y una potencia $n^{-\kappa}$ independiente de una posterior disminución de $l$. Los cambios de N192 preservan simultáneamente todos los exteriores examinados y la fila de la separación queda identificada. Se toma $l=\lfloor a_*\log n\rfloor$ con $C a_*<\kappa$ en (Tres-filas). Se obtienen fallos de frecuencia $O(n^{-\epsilon_0})$. La estimación sobre la lista completa se aplica después de reconstruir las listas marginales, sin condicionar la exploración en ella.

### 8.2. Fallo de una descendiente visto desde la madre

En N201 L46–87, a profundidad $l$ y $q=2^{-l}$, tomo el control de 24 L7–19 con $V\le q^{-\theta/4}$ en un intervalo de longitud comparable con $S$ que cubra $L_D$. La duración relativa redondeada es $\le5q$ para la longitud de referencia $S$, pues $qS\ge1$. En posiciones acotadas da error $\le C q^{\theta/2}$ y descuento de coeficiente $\ge d q^{-\theta}$. En el enlace la suma de las dos desigualdades con salida prescrita deja oscilación $\le C q^{3\theta/2}$. Valen por tanto los refuerzos pedidos, incluyendo la contención al iniciar el enlace hacia atrás en radio $3/2$. Sólo el fallo de los refuerzos restringidos al recinto se mide en la unión ordinaria $A_l$. Se usa (Hijas), con a lo sumo $C q^{-(1+2\Theta)}$ descendientes, sin independencia entre ellas. $A_l$ usa sólo el interior materno.

En la transferencia de 49 L74–94, con $m_i+K_i\le l$, los cambios caben en la losa temporal de la descendiente y en el recinto materno. Para el techo se trasladan los cobros consecutivos en filas contiguas o iguales, conservando su orden. Se extiende el inicio a lo sumo una unidad dentro de la losa. Los cambios en las posiciones transversales en puntas y caras de salto son $\le c/R$ y el ajuste de premio centrado $\le j_v/B$. En particular $j_v/B+2k_2cq^{-\theta}/R=O(q^\theta)$ por $B\gtrsim q^{-\theta}$. Para el enlace en un subintervalo cualquiera, se usan hacia atrás los dos complementos de la unidad y la permanencia en su intersección con el subintervalo. La salida intermedia queda a distancia $\le1+q^\theta/10+c/R<3/2$. El costo de permanencia en premio es $\le j_v/B$ y en oscilación $\le c/R$. Si algún complemento es vacío se omite. Se leen las caras que excluyen la marca insertada en el borde superior de la unidad. Las pruebas reforzadas sobre todos los subintervalos dan las originales, incluso en esos casos extremos.

Para una madre fija sea $Z_l=m_C\nu_n(\mathcal H_l(D_l)^c\mid G_j)$. Del lado truncado, el conteo de niveles de 09 L98–110 multiplicado por cualquier indicador exterior $\mathbf1_E$ paga $C l^3\mathbb P(E\cap A_l)$, conservando el mismo evento en todas las imágenes. El resto se acota **antes** de cambiar de ley por $C e^{-dl/2}\mathbb E[\mathbf1_E w_C]$. Puesto que $E$ es arbitrario y $A_l$ interior, para casi todo exterior ordinario
$$
 Z_l\le C_h l^3 q^{h-1-2\Theta}+C e^{-dl/2}w_C .
$$
Al dividir por $m_C\ge b_0$ y usar $w_C\le2C_1$ queda el costo $C_{b_0}e^{-d_1l}$. La ley marcada del exterior es absolutamente continua respecto de la ordinaria. En esta cota el condicionamiento es en $G_j$, nunca en el exterior ya ampliado de $D_l$. Todas las celdas y los niveles en cuestión forman una familia numerable.

### 8.3. Lo que debe conservar una transición

Para el comienzo uso 50 L19–33, con probabilidad de la porción común $\ge p>0$ por el corte de $m_C$ y piso de cada masa $p_*/2$. La constante $p$ no disminuye al aumentar la primera profundidad fija $K$, por 45 L15–24 y 48 L19. El dato de cada hija en el éxito conserva el exterior de la primera hija de una realización exitosa. Se puede retener el testigo en la submedida, sin usarlo para alterar la próxima marginal.

Para los pasos posteriores de N201 L90–137 el punto crucial es que los intervalos $L_{D_t}\setminus L_{D_{t+1}}$ están en el **exterior temporal** de toda descendiente restante. Son a lo sumo dos por profundidad. Se guardan sus pruebas para todos los subintervalos al proyectar un relleno bueno. En cualquier nuevo relleno común con $\mathcal H_l$ el techo en la primera hija suma a lo sumo $2\sum_{t\ge K} q_t^{\theta/3}$ y retiene el descuento de $k_2 q_K^{-\theta}$ porque la suma de oscilaciones domina la total. Los enlaces se concatenan hacia atrás con oscilación total $\le 2\sum_{t\ge K}q_t^\theta$, de modo que cada salida prescrita sigue en radio uno. Ambas series tienen margen arbitrario frente a $q_K^{\theta/4}$ y $q_K^{\theta/2}$ para $K$ grande. El test de la primera hija basta para 45 L15–42 y 48 L8–17. La descendiente final puede no contener ninguna separación de las nuevas realizaciones.

A datos actuales fijos, la medida común buena sobre interior y punto tiene masa $g=m'_i(1-r_i(l))$ en cada marginal, por traslación y la igualdad de $I$ de (Empalme). El tiempo del punto está antes de ambos presentes y las coordenadas se trasladan exactamente por 44 L16–32. Dividir por $\max_i m'_i$ da $1-\max_i r_i(l)$, también si $g=0$. Su proyección a los dos datos hijos conserva las condiciones de los intervalos recién revelados. El producto de los restos marginales normalizado completa cada transición al integrar el indicador. No se conserva como futuro obligatorio el relleno no observado que sirvió al construir esa proyección.

### 8.4. Exponencial del costo fallido

Revisé el uso de la torre de N201 L140–181 empezando en cualquier historia **anterior** a una tentativa. Para cada marginal la esperanza condicional de un test del dato final en $j_1$ sigue siendo martingala sobre los índices efectivamente visitados, pues cada longitud se fija antes del nuevo indicador. Se completan ambas listas incluso si el intento falla. El dato final determina por restricción todos los anteriores. Para cada $l$, al descartar la restricción de llegar emparejados a esa profundidad, se puede pues usar
$$
 \mathbb E[r_i(l)\mid\text{historia de inicio}]
    =\nu^{(i)}(\mathcal H_l(D_l)^c\mid G_j^{(i)})\le C e^{-d_1l}.
$$
En el miembro izquierdo $r_i(l)$ se evalúa en la lista completada en todos los casos. La desigualdad no se atribuye a los estados condicionados por el éxito anterior. La misma cuenta incluye el error final de las etiquetas.

Si $L$ es la longitud consumida, el momento de $e^{\alpha L}$ restringido al fallo tiene mayorante
$$
 (1-p)e^{\alpha K}+C\sum_{l\ge K}e^{-d_1l+\alpha(l+1)}
$$
uniforme en la historia de inicio admisible. Primero $K$ grande, luego $\alpha>0$ pequeño, lo dejan por debajo de uno. Se multiplica un factor por intento al volver a estar libre para iniciar, con factor uno en índices omitidos y tras la terminación. Por la torre la esperanza del producto es $\le1$. Fuera de los fallos de frecuencia, sin éxito definitivo se habrían gastado en intentos fallidos al menos $j_0-j_b-4\eta N\gtrsim N$ niveles antes de dejar de iniciar, ya que $2/5-1/3>4\eta$. La probabilidad es $O(n^{-\epsilon})$. El costo en el éxito se suma sobre $j\ge j_b$ con cota $\sum_{j\ge j_b} C e^{-d_1(j-j_1)}=O(n^{-\epsilon'})$. Estas dos cuentas verifican (Par-potencia) y (Etiqueta-potencia).

La proyección final de la medida buena sirve también para **acoplar el relleno con el punto en $j_1$**, y los restos se completan igual. Se puede obtener así en cada marginal la verdadera ley condicional desde $G_{j_0}$ y, excepto con probabilidad $C n^{-\epsilon}$ integrada en los datos iniciales independientes, la misma configuración en $U_{D_K}$ por traslación, el mismo punto relativo y la misma etiqueta completa. El costo de no usar la medida común en el último paso queda acotado por la suma anterior. Esta observación se usará en §9.

Finalmente N201 L184–206 aplica la media de 34, 51 L4–27 y 17 L75–79. En la ventana de 51, la integral de $I$ contra un fallo ordinario de probabilidad $p$ a punto fijo es $\le C n^{A'+3/2}\sqrt p$ usando 07 L88–92. El costo de (Zona-potencia) es de potencia inversa y el de omisión normalizado es $\le C n^{-1/20}$. Se obtiene la misma forma de tasa en las dos conclusiones de (Comparar-potencia) con exponente reducido. En ninguna etapa se requiere $w_h(r)\asymp h$.

## 9. Propuesta adicional · Campo local visto desde el contacto, con tasa en variación total

Ésta es una extensión a revisar, posterior a la prueba en §§1–5 y condicional al empalme y la continuación de §8. Las probabilidades se refieren a una marca de área, no al entorno de una separación ordinaria ni a la ley de Palm de un anillo. Muestro cómo recuperar incluso las alturas relativas, que no son funciones de los relojes locales solos.

### 9.1. Enunciado

Bajo $\nu_n$ traslado $(i,u)$ al origen en fila y tiempo. Para una caja física de radio entero $b$ alrededor del origen, sea $\Xi_b$ la restricción de los siguientes datos del fondo previo a las inserciones.

- Los relojes, las alturas $h_y(t)-h_i(u)$ y los dos déficits ordinarios
$$
 \Delta_F(y,t)=F-h_y(t)-P_y(t),\qquad
 \Delta_G(y,t)=G-h_y(t)-Q_y(t).
$$
- La etiqueta $(I,B_{0n})$ en la marca.

Los premios futuros desde el corte posterior se entienden crudos. Registro $+\infty$ en el déficit sin acceso y por convenio de extensión desde la época terminal inclusive. El déficit de interés se define sólo antes del destino. Las posiciones se expresan en desplazamientos respecto del punto. Para las alturas y los déficits uso las versiones por derecha. Los relojes y los valores en los tiempos racionales relativos, incluidos los extremos enteros, determinan estos datos por los límites laterales en conos finitos. En la prueba de comparación todo el intervalo examinado estará estrictamente antes de los destinos salvo un error de potencia inversa.

Para ciertos $\gamma,\epsilon>0$ locales propongo que existe una familia compatible de leyes $\mathcal Q_{r,b}$ en las cajas, con
$$
 \mathbb E_{\nu_n}\,
  d_{\rm TV}\!\left(\mathcal L_{\nu_n}(\Xi_b\mid G_{j_0}),\mathcal Q_{r,b}\right)
       \le C n^{-\epsilon},\qquad 1\le b\le\lfloor n^\gamma\rfloor .
 \tag{Entorno-marcado}
$$
Aquí $d_{\rm TV}$ es el supremo sobre sucesos. No se afirma una cota para cada valor del exterior. Para la parte de relojes y etiqueta solamente, ya basta la observación final de §8.4 y el margen geométrico de la celda. El paso adicional recupera los campos de altura y los dos premios a través de sus déficits.

### 9.2. Qué modificaciones deterministas se pueden comparar

En el éxito de §8.4 tomo la primera hija $D_K$ y el relleno común final. En la losa de $D_K$ la suma de las tolerancias de los controles por intervalos es $\le C q_K^{\theta/3}$, y la de las oscilaciones de enlaces $\le C q_K^\theta$. Tomo $K$ fijo suficientemente grande para que la primera sea $<q_K^{\theta/4}/10$ y la segunda $<q_K^{\theta/2}/10$. Se mantiene la tasa de §8.4 aumentando primero $K$ y reduciendo después $\alpha$.

Se pueden añadir en $U_{D_K}$ dos grupos breves de marcas trasladadas de forma idéntica en ambas realizaciones, con un total $M'=o(B)$, en filas dentro de $|x|<1/2$ de la madre y en tiempos interiores a la losa. Se hacen en ventanas de longitud física $\le1$ sin marcas anteriores en $|x|\le3$ durante cada ventana. Hay sólo un número finito de relojes en esa región y época por cada problema. Se escogen los tiempos distintos evitando las demás marcas de ambas realizaciones y los bordes. El resultado es otro **reemplazo** permitido de la misma hija inicial, sin necesidad de aplicar (Empalme) directamente a una palabra de longitud creciente. En efecto, para el techo en radio dos se corta cualquier camino antes y después de las ventanas. Hay a lo sumo tres tramos ordinarios con la tolerancia anterior. En las ventanas, la contribución total a premio centrado más descuento es
$$
 O\!\left((M'+1)/B+q_K^{-\theta}(M'+1)/R\right)=o(1)
$$
ya que $K$ está fijo, $R=B^2$. Los enlaces anteriores siguen disponibles y no pierden premio. Las listas agregadas se eligen con sólo dos intervalos afectados aunque tengan muchos cobros.

Para dos versiones buenas $V,V'$ de esa misma hija y un destino relativo fijo $e=F$ o $G$, escribo $e_a(V)$ para la altura terminal en la copia $a=1,2$ con una misma ancla del pasado dentro de cada copia. Se tiene
$$
       e_1(V')-e_1(V)=e_2(V')-e_2(V).
 \tag{Respuesta-común}
$$
En efecto 45 L84–98 y 47 L29–77 conservan la actividad y el mismo signo relativo de todos los ganadores de las dos versiones. Entre los cobros comunes en las dos losas breves, sus segmentos están en los relojes compartidos de su respectiva versión. Al intercambiar los segmentos de ganadores de $e_1(V)$ y $e_2(V')$ se traslada **la versión completa** que corresponde al segmento. Fuera de ese intervalo nada cambia al modificar la hija. Se obtiene una desigualdad entre las dos sumas de esquinas opuestas. El intercambio inverso da la otra. Esto es el cálculo de 48 L8–17 y coincide con [la observación de la lectura de empalme, §8.1](integral_empalme.md). Las modificaciones aquí se usan para comparar funciones deterministas de los relojes. No se les asigna costo alguno en probabilidad ni se afirma que tengan ley de equilibrio.

### 9.3. Márgenes de la ventana física

Pongo $T=\lfloor n^{\theta/12}\rfloor$, $M=\lceil T^3\rceil$ y tomo $\delta_0>0$ fija con $20\delta_0<\inf\min(c,1-c)$ en el compacto. Uso $b\le\delta_0 T$, $t_e=u-T$ y $t_*=u+T$. En la otra muestra todas las coordenadas se trasladan con la marca. A nivel $j_1$ los márgenes $S_{j_1}\gtrsim n^{1/4}$ y $R_{S_{j_1}}\gtrsim n^{\theta/2}$ aseguran que $|y-i|\le200T$, $|t-u|\le3T$ están en el recinto compartido de la descendiente final, aun junto a un borde de la celda. En la madre del intento exitoso $j\ge j_b$ y $B\gtrsim n^{\theta/3}$. Por tanto $M=o(B)$.

Pago un error de potencia inversa por restringir a $-u>3T$ en una ventana de volumen polinómico, por (Zona-potencia) con $L=n^{a_*}$ y $a_*>0$ fijo suficientemente pequeño, usando $T_n\gtrsim n^{1/(2\Theta)}$. En esa ventana cualquier lista polinómica de fallos a punto determinista de probabilidad $\le C e^{-d T^\omega}$ para $\omega>0$ tiene costo de todo orden inverso bajo $\nu_n$. Para verlo basta la segunda norma puntual de $I\le f_i^2$ y Cauchy–Schwarz, antes de la integración. Uso esta cuenta en cada marginal del acoplamiento **sin** condicionar en su éxito. Se imponen así los siguientes controles.

1. En $[u-2T,u+T]$ y radio $20T$ todas las alturas ordinarias están dentro de $C T^2$ de $h_i(u)$ en su propia muestra. Basta exigir gradientes de módulo $\le T$ en radio $100T$ al inicio y máximo de cobros $\le48T$ en la duración $3T$ hacia cada fila de radio $20T$. Por permanencia y monotonía temporal controlan todo el intervalo por 01 L9–22 y 07 L88–92. También acotan por $48T$ los conteos verticales de esas filas.
2. Cada fila $x$ en $[i-10T,i+3\delta_0T]$ tiene una última marca en $(u-2T,t_e)$ antes de $t_e$. Para cualquier $|y-i|\le b$ y $|t-u|\le b$, todo origen viable en $t_e$ pertenece a ese intervalo de filas. Basta usar el cono hacia $(y,u+b)$, de duración $\le2T$, y prolongar verticalmente. Para los gradientes en las filas de borde se puede incluir una fila más en el cono con el mismo margen.
3. En la primera muestra hay para cada destino $e$ una fila $k_e$ a tiempo $t_*$ con
$$
 |k_e-i-cT|\le3\delta_0 T,\qquad
 0\le\Delta_e(k_e,t_*)\le T^{3/4}.
$$
En efecto en la marca $\Delta_F(i,u)\le f_i$ y $\Delta_G(i+1,u)\le f_i+|\eta_{i+1}|$ por 15 L179–186. Pido la suma $\le T^{3/4}$ usando (Gradiente). Sigo una continuación óptima desde cada fila hasta el destino respectivo. Su prefijo hasta $t_*$ tiene déficit ordinario $\le T^{3/4}$ por aditividad de la pérdida. El alcance hacia adelante en $T$ es $\le3T$ salvo fallo exponencial. En las $O(T)$ posibles filas finales aplico 07 L103–124, (Origen) con $\delta=\delta_0$. Absorbo la unidad de diferencia de las filas de partida. Esta prueba no selecciona un camino según una ley ordinaria después del sesgo.
4. De toda fila $|y-i|\le b$ en todo tiempo $|t-u|\le b$ se puede llegar a cada $k_e$ en $t_*$. Basta el acceso desde $u+b$ para todos los pares potenciales de 3, porque se puede esperar verticalmente. Sus desplazamientos divididos por la duración $T-b$ permanecen en un compacto interior por la elección de $\delta_0$. El cono de Poisson da el fallo exponencial. Por 1 y 3,
$$
 0\le\Delta_e(y,t)\le C T^2
$$
en la primera muestra. En efecto basta pasar por $k_e$ con premio intermedio no negativo. La cota también se puede pedir separadamente en la segunda muestra repitiendo 3–4 con sus propias filas.

### 9.4. Recuperar las alturas de entrada

En cada copia sea $A_x=h_x(t_e)$ para $x$ del intervalo de 2. Hay que obtener todas las $A_x$ hasta una misma constante aditiva entre las dos muestras. Una marca agregada directamente en $x$ en el corte puede leer $h_{x-1}$ y perder $h_x$. Por eso tomo la última marca real de $x$ anterior a $t_e$, identificada por los relojes compartidos. Inmediatamente después se cumple $h_x=A_x>h_{x-1}$ en las dos muestras. Tomo el primer grupo de $M$ marcas extra en $x$ inmediatamente después, antes del siguiente anillo en la región acotada de §9.2 y antes de $t_e$. Se agrega exactamente $M$ a $x$. En adelante el cambio de todo el perfil tiene norma supremo $\le M$ por (Caminos). La fila $x-1$ no puede ser afectada. Por 1 y $M\gg T^2$ la fila $x$ se mantiene por encima de $x-1$ hasta el segundo grupo y en el comienzo de éste vale
$$
 A_x+M+N_x(t_e,t_*].
$$
El segundo grupo se coloca justo antes de $t_*$ en una ventana sin marcas de la misma región del medio. Denoto por $k=k_F$ la fila de 3 en la primera muestra y la correspondiente por traslación en la segunda. Vale $k>x$ para todas las filas examinadas. Este grupo consiste en $M$ marcas de $x$, luego una en cada fila $x+1,\ldots,k$ en ese orden y al final $M$ o $M+1$ marcas de $k$. Las primeras $M$ del grupo dejan $x$ por encima de todos los niveles intermedios, pues al comienzo del grupo son a lo sumo el original más $M$. La cadena toma siempre al vecino izquierdo. En $t_*$ el nivel de $k$ es, según la versión,
$$
 A_x+3M+N_x(t_e,t_*]+k-x+\iota,\qquad \iota\in\{0,1\}.
$$
En las demás filas el incremento respecto del fondo original es $\le2M+CT^2$. En efecto las recorridas por la cadena tienen esa cota por 1, y las demás conservan el tope $M$ porque no hay marcas previas en la ventana que propaguen el cambio fuera de la cadena. Las dos versiones sólo difieren en $k$ en el corte. El número total de marcas agregadas es $O(M)$ y se verifica §9.2. Todas las épocas elegidas pueden ser distintas de cualquier marca ajena, con el orden especificado.

Hacia $F$ gana $k$ en la primera muestra en ambas versiones, pues su incremento es al menos $3M-CT^2$ frente al déficit conocido en 3. La diferencia terminal entre las dos versiones es uno. Por (Respuesta-común) lo mismo sucede en la segunda muestra, donde por tanto la versión $\iota=1$ tiene necesariamente ganador en $k$. Esto evita postular que la fila elegida por el primer ganador siga siendo óptima en el otro ambiente. Aplicando (Respuesta-común) entre el fondo y esa versión se tiene
$$
 A_x^{(1)}+P^{(1)}_k(t_*)-F^{(1)}
       = A_x^{(2)}+P^{(2)}_k(t_*)-F^{(2)} .
$$
Se cancelaron todos los cobros extra, el conteo vertical común y la longitud de la cadena. Los términos que acompañan a $A_x$ no dependen de $x$. Resulta la igualdad de todos los incrementos en $t_e$ y, por 2 y los relojes compartidos, de todo el campo $h_y(t)-h_i(u)$ en la caja de radio $b$.

### 9.5. Recuperar los déficits y tomar el límite

Para una fila de la caja y una fecha fija relativa $t-u$ de una lista densa numerable no hay marca en el corte, salvo nulo por Tonelli. Insertamos $M$ marcas seguidas en esa fila en una ventana vacía inmediatamente anterior al corte. No se altera ninguna otra altura en él. El aumento es $f_y(t)+M-1$ en ambas muestras, por la igualdad de los gradientes recién probada también con la fila adicional en 2. Por 4 domina los déficits hacia ambos destinos. La respuesta terminal es
$$
 f_y(t)+M-1-\Delta_e(y,t).
$$
Por (Respuesta-común) aplicada por separado a los dos destinos, los déficits coinciden en ambas copias. Las fechas de la lista y los límites laterales dan todo el dato. En esta prueba ningún puente hasta una punta prescrita al otro lado de una losa microscópica se ha supuesto sin comprobar su acceso.

El acoplamiento de §8.4, completado en el último nivel por la medida común con punto, da así para $n\le n'\le2n$ y $b\le\delta_0 T$
$$
 \mathbb E\, d_{\rm TV}
 \big(\mathcal L_{\nu_n}(\Xi_b\mid G^{(1)}_{j_0}),
      \mathcal L_{\nu_{n'}}(\Xi_b\mid G^{(2)}_{j_0})\big)
       \le C n^{-\epsilon}.
$$
En efecto cada marginal condicionada en el par inicial es su ley prescrita desde su propio dato, por la conservación de la torre. El lado izquierdo se acota por el fallo de coincidencia integrada del acoplamiento. El espacio de listas de Poisson y registros numerables es boreliano estándar. No hay que sumar un error por cada observación espacial ni por cada fecha. Tomando $n'=n$ y promediando la segunda muestra independiente se obtiene la comparación con la marginal sin condicionar. Al promediar ambas muestras se comparan los tamaños consecutivos hasta factor dos. La suma diádica de $C(2^l n)^{-\epsilon}$ converge, y se llega a un tamaño arbitrario con un último factor en $[1,2]$. En cada caja fija las leyes son de Cauchy en variación total y sus límites son compatibles al restringir. Para $b$ que crece con $n$ se usa la misma caja en todos los tamaños de esa suma. Esto da (Entorno-marcado) para cualquier $0<\gamma<\theta/12$, reduciendo el exponente de error si hace falta. La afirmación es sobre ventanas físicas no reescaladas alrededor de la marca. No identifica por sí sola la ley del paisaje.

### 9.6. Dos consecuencias condicionales de (Entorno-marcado)

**Cambio de pendiente.** Para $\Delta=|r-s|$ pequeño entre dos precios del compacto existen $\gamma',\epsilon'>0$ con
$$
 d_{\rm TV}(\mathcal Q_{r,b},\mathcal Q_{s,b})
      \le C\Delta^{\epsilon'}, \qquad 1\le b\le\Delta^{-\gamma'}.
$$
En efecto comparo las dos leyes finitas de tamaño $n$ en los mismos relojes y el acoplamiento ordenado, como para las etiquetas en [N195 L272–280](integral_factorizar.md). Los datos de $\Xi_b$ están en unidades físicas, sin restar una pendiente. Fijo $A'>2+1/(2\theta)$, $D=n^{A'}$ y $b\le n^\gamma$. Los puntos con $2b<-u\le D$, $|i|\le 3D$ dejan fuera masa $O(n^{-d})$ en cada ley por (Zona-potencia) con una potencia positiva pequeña. A punto determinista interior comparo los gradientes en $u-b$ en todas las filas de $[-20D,20D]$. Por 07 L16–20, el orden e integralidad, la probabilidad de alguna discrepancia es $\le CD\Delta$. Salvo $Ce^{-dD}$ ese intervalo contiene los conos en ese corte tanto de los dos destinos como de todas las posiciones locales, para estas últimas prolongando por permanencia a $u+b$. Los conos desde los destinos cubren también todo sitio que pueda contribuir a sus máximos. Con gradientes iguales allí, las alturas relevantes difieren por una constante común, los premios futuros y los déficits coinciden y se conservan $I$ y la etiqueta por 09 L19–33. Las dos restricciones a la caja, incluidos sus relojes, son iguales. Por Cauchy–Schwarz con el segundo momento puntual del peso y el volumen, el costo de comparar las medidas sin normalizar contra cualquier test acotado por uno es
$$
 C n^{-d}+C D^2(\sqrt{D\Delta}+e^{-d'D}).
$$
El mismo control vale para las masas usando el test uno. Tomo $n=\lceil\Delta^{-1/(10A')}\rceil$, uso el piso de $M_n$ y (Entorno-marcado) para ambas leyes. Esto da el resultado con $\gamma'<\gamma/(10A')$ y algún $\epsilon'>0$.

**Test macroscópico.** Para $|\psi|\le1$ medible en $\Xi_b$, $b\le n^\gamma$, y $\Phi$ de 49 L12 con las cotas fijas allí, queda
$$
 \left|\mathbb E_{\nu_n}\left[\psi(\Xi_b)\Phi\right]
                 -\mathcal Q_{r,b}(\psi)\mathbb E\Phi\right|
       \le C n^{-\epsilon''}.
$$
Sustituyo $\Phi$ por la prueba de 51 L4–27 con costo bajo $\nu_n$ de potencia inversa por §8.4. Al ser la sustituta medible en $G_{j_0}$, condiciono y aplico (Entorno-marcado). Restauro $\Phi$ bajo la ley marcada y aplico (Comparar-potencia) a ese único factor. El paso a la ley ordinaria se refiere al test macroscópico. La ley local sigue siendo la de la marca de área.

## 10. Versiones y alcance de la lectura

Fecha de cotejo local 2026-12-15 00:29:17 -0300. Las referencias numéricas remiten a los capítulos de la tabla. Reconstruí los pasos consumidos por N200 y contrasté los añadidos de N201. En los demás capítulos se comprobaron los enunciados aplicados y los pasajes indicados, sin repetir íntegramente las pruebas de sus dependencias. Consulté también 25 L3–35 y 27 L13–22 al explorar una vía por colas exponenciales, innecesaria para §8, y la propuesta de etiquetas completas de la lectura de factorización L244–270. Los dictámenes previos se usaron para comparar argumentos. No verifiqué en este encargo otros capítulos del paisaje ni la edición de los PDF.

| Versión | Fuente | Modificación en Chile | SHA-256 |
|---|---|---|---|
| N200 | [alternativas/masa_local.md](../alternativas/masa_local.md) | 2026-12-15 00:13:20 -0300 | `bb0f696a3a9117c0d126232f8a1daf8744097e4ba07f679b3185f804ec1af219` |
| N192 | [alternativas/tres_filas.md](../alternativas/tres_filas.md) | 2026-12-14 23:53:32 -0300 | `ac5fcbeaf2b047af25ba6d3110380ff0242691e9b9e8e3bcbc4d32bf656de8c1` |
| N201 | [alternativas/continuar.md](../alternativas/continuar.md) | 2026-12-15 00:19:14 -0300 | `607b10837aba39d60bf7f2ee356d5eeec47b9c3082759296db4bcc10953a80d5` |
| N017 | [prueba/01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 -0300 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N025 | [prueba/05_semilla.md](../prueba/05_semilla.md) | 2026-12-14 18:47:41 -0300 | `97d1f8a88caf421aafc15850ac41c9ca46c32a2cab6ce8fa75eec44d342df11c` |
| N031 | [prueba/07_encaje.md](../prueba/07_encaje.md) | 2026-12-14 18:56:41 -0300 | `2bdf74abb1464766710f23e4d84746b4193f247d2a4529e364872ca897645854` |
| N036 | [prueba/09_intercambio.md](../prueba/09_intercambio.md) | 2026-12-14 19:04:10 -0300 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N039 | [prueba/11_momentos.md](../prueba/11_momentos.md) | 2026-12-14 19:09:52 -0300 | `0f729054bc455110c8613ef7893c4c0394b6c72ec5e51ad4f34eb17ac961e081` |
| N042 | [prueba/12_secantes.md](../prueba/12_secantes.md) | 2026-12-14 19:12:29 -0300 | `e412e98c7777514d430e1542f05a4691df061e0d2649c51cc628879414a65566` |
| N048 | [prueba/13_bandas.md](../prueba/13_bandas.md) | 2026-12-14 19:23:27 -0300 | `26876aafe01f85b2c213aad9f36cc0a3e846c865869b02d552165a794eed6c69` |
| N053 | [prueba/14_testigos.md](../prueba/14_testigos.md) | 2026-12-14 19:27:32 -0300 | `32ed25d81821bcc72b45c3ccd773eb447c710c3ac0fad82fdf50969d22c76d31` |
| N058 | [prueba/15_aristas.md](../prueba/15_aristas.md) | 2026-12-14 19:32:24 -0300 | `83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676` |
| N059 | [prueba/17_contactos.md](../prueba/17_contactos.md) | 2026-12-14 20:30:07 -0300 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N068 | [prueba/22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 -0300 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N071 | [prueba/24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 -0300 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N078 | [prueba/25_excesos.md](../prueba/25_excesos.md) | 2026-12-14 20:56:08 -0300 | `4ef92aba93c3821ebfec5ea82c83b0ddfc8debb411e4820a6a09f583c663d2bb` |
| N079 | [prueba/27_bernstein.md](../prueba/27_bernstein.md) | 2026-12-14 20:57:47 -0300 | `07c7c1335c95de365106d8ba51db3cef6a6fa14880ee295b2138dd02aa5ea60b` |
| N107 | [prueba/33_ramas.md](../prueba/33_ramas.md) | 2026-12-14 21:39:00 -0300 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [prueba/34_palabra.md](../prueba/34_palabra.md) | 2026-12-14 21:41:55 -0300 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N116 | [prueba/37_borrar.md](../prueba/37_borrar.md) | 2026-12-14 21:46:18 -0300 | `f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b` |
| N122 | [prueba/41_coronas.md](../prueba/41_coronas.md) | 2026-12-14 21:57:42 -0300 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| N126 | [prueba/42_cambio.md](../prueba/42_cambio.md) | 2026-12-14 22:00:49 -0300 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| N128 | [prueba/43_recuperar.md](../prueba/43_recuperar.md) | 2026-12-14 22:04:55 -0300 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| N129 | [prueba/44_datos.md](../prueba/44_datos.md) | 2026-12-14 22:08:29 -0300 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N131 | [prueba/45_sustitucion.md](../prueba/45_sustitucion.md) | 2026-12-14 22:12:13 -0300 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| N133 | [prueba/46_conectores.md](../prueba/46_conectores.md) | 2026-12-14 22:15:16 -0300 | `56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2` |
| N134 | [prueba/47_hileras.md](../prueba/47_hileras.md) | 2026-12-14 22:16:16 -0300 | `fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b` |
| N135 | [prueba/48_empalme.md](../prueba/48_empalme.md) | 2026-12-14 22:16:43 -0300 | `e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7` |
| N199 | [prueba/49_masas.md](../prueba/49_masas.md) | 2026-12-15 00:08:28 -0300 | `cdde76311dd53ed211c062c50a3ca3278118e1f70a868d8f5d4877a747e8aa16` |
| N148 | [prueba/50_acoplar.md](../prueba/50_acoplar.md) | 2026-12-14 22:32:02 -0300 | `c89f0de35a31b25245aa13ee64848c0eb4e25995be6c50963f5717b42ab88af7` |
| N143 | [prueba/51_factorizar.md](../prueba/51_factorizar.md) | 2026-12-14 22:26:10 -0300 | `f89b4836e4b2742a46b23006268fffa1c1f0915b05d5ab1b6e7d0deebc1fd90b` |
| N194 | [lecturas/tres_filas.md](../lecturas/tres_filas.md) | 2026-12-15 00:00:06 -0300 | `abd340e86da94255563d0f8720a77a4722c2c41cf98240a87c0523cb262d4292` |
| N193 | [lecturas/integral_empalme.md](../lecturas/integral_empalme.md) | 2026-12-14 23:56:51 -0300 | `f2dd2492c10786d98ac5643779b55584e72bdd4642392077226fc0690f5dfe52` |
| N195 | [lecturas/integral_factorizar.md](../lecturas/integral_factorizar.md) | 2026-12-15 00:02:59 -0300 | `0868097f2fb702d4b7ba3d719c50dd310e7715c40f90496c58a693d6d640ce6c` |
