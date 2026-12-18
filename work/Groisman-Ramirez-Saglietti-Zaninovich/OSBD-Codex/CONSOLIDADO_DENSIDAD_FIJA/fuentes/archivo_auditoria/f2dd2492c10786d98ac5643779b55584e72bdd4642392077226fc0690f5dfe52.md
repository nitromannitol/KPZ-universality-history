# Lectura integral de III.98–99 · Exteriores y empalme

**14 de diciembre de 2026, Santiago.** Revisión matemática de los capítulos 44–48 tomando los resultados anteriores en el alcance indicado abajo. Reconstruí las implicaciones antes de contrastarlas con los dictámenes. Las referencias de línea se dan sobre los archivos de la tabla final.

**Veredicto.** Verifico J24–J38 como implicación de las premisas indicadas. La probabilidad uniforme corresponde al sorteo **ordinario dado el par de exteriores**. En su éxito queda una identificación determinista, exacta y simultánea de los dos pesos de contacto para las sustituciones admitidas. La frecuencia se transfiere a la ley de área. Esta conclusión por sí sola deja pendiente la comparación de masas en esa ley. No usé (CU), (IB), un límite del campo, estimaciones de los capítulos posteriores ni una independencia del punto marcado.

Los §§1–7 reconstruyen la prueba. El §8 contiene consecuencias adicionales propuestas para revisión y una extensión falsa. El §9 registra el contraste.

## 1. Alcance de las premisas y geometría

Fijo un compacto interior $K_r$ de precios y un precio determinista $r$ de él. Las constantes son uniformes en el compacto, también para sucesiones deterministas de precios. La simultaneidad casi segura de las consultas es para cada precio fijo. Escribo $c=v'(r)$ con $0<c_-\le c\le c_+<1$. El premio de un camino en unidades de la madre es
$$
 U=\frac{\#\text{cobros}+r\,\Delta i-v(r)\Delta t}{B}.
$$
Por 01 L5–22 se cobra en la posición posterior física, incluso al permanecer, y se corta sin duplicar cobros. Uso $H=-\infty$ si no hay acceso. Las cotas de momentos con $H^+$ se combinan con una cota aparte de acceso. En el equilibrio ordinario bilateral las alturas centradas son $h_i(t)+ri-v(r)t$ con una misma ancla. Para la ley marcada uso
$$
 d\nu_n=\frac{I_{0n}}{M_n}\,d\mathbb P\,d\#(i)\,du,\qquad u<0.
$$

| Premisa concedida | Alcance empleado |
|---|---|
| 09 L19–33, 51–57 y 17 L3–18, 100–106 | Dos inserciones ordenadas, fórmulas de $X,d,I,B_{ab}$ e integralidad |
| 22 L5–25, 31–45 | Radios, comparación entre centros, reloj con $0<\theta<1/3<\Theta<1/2$ |
| 23 L3–11, 51–60 y 26 L3–27, 56 | Puentes, acceso y módulo simultáneos en compactos de duraciones positivas |
| 24 L3–19 | Todos los subintervalos, ambos extremos como referencia y enlaces con una punta libre |
| 33 L46–50 y 34 L3–51 | Elección inferior, causalidad, separación, palabra y transferencia a $\nu_n$ |
| 39 L12–47, 118 | Reunión de todos los óptimos exactos y premios en una o dos bandas, incluido cobro entre ambientes |
| 41 L3–49, 79–110 | Coronas de un centro fijo, entorno, ensayos laterales y localización por déficit |
| 42 L3–45 y 43 L82–111 | Volumen y frecuencia de pérdida al cambiar de destino en la ley ordinaria |

En 44 L3–32, $N=\log_2 n$, $j\in[N/4,N/2]\cap\mathbb Z$, $S=2^j/c$, $B=B_S$, $R=B^2$, $d_j=2^{\lfloor\log_2 R\rfloor}$ y $w=d_j/R\in(1/2,1]$. En las coordenadas $s=(t-t_C)/S$, $x=(i-ct-x_C)/R$ la celda tiene anchos $1,w$ y el recinto $U_C$ ocupa $|s|\le2$, $|x|\le W$. Dos centros del mismo nivel difieren en tiempo por $kS$ y en transversal por $l d_j$, luego en filas por $k2^j+l d_j\in\mathbb Z$. Esta traslación preserva la malla de sitios, los empates de redondeo, las subdivisiones y la medida de conteo por Lebesgue. El sitio cero en los cortes $s=0,\pm2$ existe por paridad para $n$ grande. Como $c>0$, cada frontera inclinada corta una fila en un solo tiempo. Se pueden descartar a la vez las marcas de todas las fronteras y cortes deterministas usados. Para trabajar con exteriores concretos se reservan versiones de probabilidad plena de simplicidad, causalidad y conos finitos. Los cambios en un recinto acotado afectan sólo finitas marcas. Los conos necesarios se obtienen agregando los de las filas antecesoras de las nuevas marcas, usando la prolongación de 01 L22.

La constante inferior de (Reloj) sola no fuerza $R_{2t}/R_t$ a separarse de uno. Si $1+e=B_{2t}/B_t<2$ y $h=1/B_{2t}$, cada una de las dos bandas laterales de longitud $eh$ aporta masa de $dv'$ a lo sumo $C e^\alpha w_h(r)$ por (Radios) en su centro y comparación al radio $h$. Luego
$$
 2=(1+e)^2\,w_{(1+e)h}(r)/w_h(r)
   \le(1+e)^2(1+C'e^\alpha).
$$
Para $t$ grande resulta $R_{2t}\ge(1+d_0)R_t$ uniformemente. En un paso los corrimientos de centro valen a lo sumo $S/2,R/2$. Basta $W\ge(1+d_0)/(2d_0)$ para anidar espacialmente los recintos y en tiempo basta $1/2+1<2$. Para $q=2^{-k}$ las $2^k d_j/d_{j-k}\le C q^{-1-2\Theta}$ hijas se cuentan exactamente aunque se repita un ancho. La inclusión es a lo largo de cada descendencia. Los recintos de dos hijas diferentes pueden solaparse.

## 2. Datos exteriores y elección de puertos

En 44 L36–83 el objetivo ordinario es un solo conjunto de a lo sumo $\eta N$ índices malos que sirva para toda la unidad posterior a la separación en su fila inferior, con costo de fallo $O(n^{-\kappa})$. Divido $\eta$ entre un número fijo de pruebas. Por (Volumen), para la separación $(i,u)$, $|u|\ge d n^{1/(2\Theta)-\epsilon/2}\gg S$ y $(i,u_0)$, $u_0=\lfloor u\rfloor$, pertenece a una lista de tamaño polinómico. Trabajo con todos esos centros deterministas antes de identificar la separación. Por centro y nivel bastan a lo sumo cuatro celdas para la fila $i$ en $[u_0,u_0+2]$ porque las dos proyecciones tienen recorridos menores que los respectivos anchos. Para cada una, poniendo $t_s=t_C+sS$,
$$
 t_2-u\ge3S/2-1\ge 2^j,\qquad t_2+2S<0.
$$
Los ensayos en $[t_2,t_3]$ quedan a distancias entre $S$ y $4S$ del lado futuro de $u_0$. Por monotonicidad de la pérdida $\mathcal D$ de 42 hacia el destino cero, (Cambio-destino) y (Reloj), fuera de las excepciones
$$
 \mathcal D(t_2)\ge\delta B_{2^j}\ge d_* B,\qquad
 d_*=\delta C^{-1}c_-^\Theta>0 .
$$
Inicialmente la pérdida podría ser infinita.

En la caja de 41 con índice $J=j+k_0$, $k_0$ fijo suficiente, el cambio de unidades es acotado y el corrimiento transversal del eje es $\le R/2+2$. (Entorno) controla $h_s$ en $s=-2,2,3$, ahora dividida por $B$ con una sola ancla. (Camino-caja) se aplica a las ramas desde las filas $i,i+1$ con déficit cero. Elijo un compacto $K$ que contenga al cero y todas esas posiciones en $2,3$ con margen dos. El acceso y el módulo absoluto de los puentes en $[2,3]$ sobre $K$ se ensayan con 26 y 41 L79–90. Se fija el umbral de manera que el fallo sea suficientemente pequeño a distancias temporales de razones fijas.

Para $e=0,n$ sean $F_e$ la altura terminal en las mismas unidades, $P_e^0$ el precio centrado desde $2$ sin restar su valor en cero y $z_e$ la posición de su rama en $3$. Para $x\in K$,
$$
 0\le F_e-h_2(x)-P_e^0(x)
 \le h_3(z_e)-h_2(x)-U^*_{2,3}(x,z_e)\le C.
$$
Esto resuelve el acceso y da $|F_e-P_e^0(0)|\le C'$. El precio anclado $P_e$ está acotado en módulo en $K$ y globalmente por arriba por $C'-h_2(x)$. Para $f=h_{-2}-h_{-2}(0)$ se usa directamente (Entorno). Todo camino desde $-2$ hasta $2$ con sus datos de borde alcanza a lo sumo $F_e-P_e^0(0)-h_{-2}(0)$. De esa cota se conserva sólo la de los caminos que evitan el recinto por ambas caras de los saltos. No se podría transportar la cota del máximo irrestricto. Entre ambas anclas se pueden prescribir $4\cdot 2^j$ avances, cada uno al cruzar aproximadamente la recta central la semifila siguiente, y tantos cobros por permanencia interior como se quiera. Cada lista finita admite ventanas disjuntas de probabilidad positiva y $f(0)=P_e(0)=0$. La lista $f$ reanclada es exterior por 34 L17. Las listas futuras, que dejo en $-\infty$ donde corresponda, lo son por sus cortes.

Sean $X,Y$ las posiciones en $2$ hacia $0,n$ respectivamente y $P=P_0,Q=P_n$. Las igualdades de sus ramas dan
$$
 (P-Q)(X)-(P-Q)(Y)
   =\mathcal D(t_2)/B + F_n-h_2(X)-P_n^0(X)\ge d_* .
$$
El déficit de cualquier ganador desde $K$ a cualquiera de los destinos es acotado. El de su tramo hasta $3$ también, por aditividad y no negatividad. (Camino-caja) permite por tanto truncar las posiciones en $3$ a un compacto $K'$ común. Maximizar sobre la misma lista en $K'$ conserva en la punta inicial el módulo de los puentes de $K$ a $K'$, sea cual sea el futuro. El ensayo lateral de ese módulo no lee el futuro posterior a $3$.

Exijo primero oscilación $\le d_*/8$ en un radio $\rho>0$. El orden $X\le Y$ y la brecha fuerzan $Y-X>\rho$. Fijo $0<d<\min(1,\rho/2,d_*/2)$ y $D$ para los techos, el compacto y los precios antes de tomar $\lambda<d/1000$. Reduzco el radio para oscilación $\le\min(\lambda,d_*/8)$, tomo paso y $\zeta$ menores que un octavo del nuevo radio y dejo margen para $1/(2R)$. Los puertos de malla cercanos a $X,Y$ pierden a lo sumo $4d_*/8$ en la brecha. Se guarda la existencia de la pareja y se la elige después por orden fijo usando sólo el exterior. Ninguna constante de este paso depende de $W$.

## 3. Probabilidades de relleno y cambio de ley

Para una celda determinista defino en cada exterior $o$
$$
 K_C(o,A)=\int {\bf1}_A(o,\omega)\,d\mathbb P^{\rm Pois}_{U_C}(\omega).
$$
La condición para el fondo en 44 L88–111 es $K_C(o,\text{fondo y enlaces})\ge1-p_0$. Tomo las variables $W_k$ de 41 L24 en el centro entero fijo, con $l=J+2-k\ge1$. Si
$$
 K_C(o,\{W_k>L_0 2^{l\theta/16}\})\le p_0 2^{-l}
$$
para cada $k$ indicado, basta sumar y aplicar la implicación determinista (Interior) a (Fondo-caja). En efecto con $T=2^J$ se tiene $\delta=(S/T)(\Delta+1/S)$ y el coeficiente del descuento en las unidades de la madre queda $k_* (B/B_T)(T/S)^\theta$, separado de cero. Los errores de escala y de eje se absorben en $L$ independiente de $W$.

Un fallo en este ensayo cuesta $\le C_h p_0^{-1}L_0^{-h}2^{-l(h\theta/16-1)}$ por dos aplicaciones de Markov. La probabilidad a la izquierda sólo lee la parte de la corona $k$ que quedó fuera de ese recinto. Se integra la parte de esa corona dentro del recinto, y de las otras coronas no se lee nada. Esto vale también para el intervalo central. Sea $Z_k$ el mayor $l$ de fallo para alguna candidata del centro o cero. Son independientes en $k$ por disjunción de coronas. A $k,l$ fijos hay un único $j$, de modo que la cuenta de niveles fallidos es $\le\sum_k Z_k$. Para $t>0$,
$$
 \mathbb E e^{tZ_k}
 \le 1+4C_h p_0^{-1}L_0^{-h}
           \sum_{l\ge1}e^{tl}2^{-l(h\theta/16-1)} .
$$
Tomo $t$ grande según el presupuesto y el polinomio de centros, $h$ para convergencia de la serie y finalmente $L_0$ grande. Chernoff en $O(N)$ coronas y unión en los centros dejan cualquier potencia de fallo prefijada para este ensayo. Se obtiene el mismo $L$ para cada $W$ fijo. No se exige intersección en todos los $W$.

En 44 L113–119 cada ensayo de 39 se fija antes de mirar los relojes. Su evento $E$ queda dentro de $U_C$ y $G$ sólo consulta la losa respectiva. En consecuencia
$$
 g(o)=\frac{K_C(o,E\cap G^c)}{\mathbb P(E)},\qquad
 \mathbb E_{\mathbb P}g\le\pi,\qquad \mathbb P(g>\sqrt\pi)\le\sqrt\pi .
$$
El costo exterior no contiene el inverso del mínimo de $\mathbb P(E)$. Por candidata, a lo sumo una opción tiene alguna losa a distancia $<\sigma_0S/3$ de $u_0$, pues dos de esas losas estarían a distancia $<2\sigma_0S/3$. Para cada candidata retengo las opciones que tienen todas sus losas alejadas. Agrupo las losas retenidas para el conjunto de candidatas por lado de $u_0$. Cada grupo usa relojes en distancias $[d'2^j,D'2^j]$ fijas con $d'>0$ y cuesta $\le C_{\rm lista}\sqrt\pi$. Las ventanas de una clase módulo $l_0$ con $2^{l_0}>D'/d'$ son disjuntas. La unión de 41 L79–90 se paga disminuyendo $\pi$ después de fijar el número de consultas y $\sigma_0$. No se condiciona en las otras pruebas. Quedan al menos dos opciones buenas por exterior, con intersección no vacía para dos exteriores.

Para 44 L121 uso un solo evento ordinario de llegada. Es el de superar el presupuesto de índices al tomar en cada uno el máximo del indicador exterior de fallo sobre las candidatas de la fila inferior entre la separación y una unidad después. Incluyo como fallo cortes tardíos o anclas inaccesibles. Si el punto marcado es $(i,v)$, todas las letras de 34 L23–33 quedan en las filas $i,i+1$, en $|s|\le1/2+1/S$, $|x|\le w/2+(1+c)/R$ de cada celda de ese punto. Nada cambia en el exterior ni en las versiones $K_C$. La nueva separación tiene fila $i$ y época $u$ con $u<v<u+1$. Cada nivel malo en la marca da por tanto un nivel malo en el máximo ordinario. Las versiones casi seguras se conservan por la transferencia de 34 L38–51. Para costo ordinario $O(n^{-\kappa})$ tomo $l=\lceil a_*\sqrt{\log n}\rceil$, $a_*^2<\kappa$, $\tau=e^{-l}$. El término de densidad con el costo ordinario es $\le C\exp((a_*^2-\kappa+o(1))\log n)$ y el del vacío $\le C e^{-l/4}$ porque $(\log(2+l))^{100}=o(l)$. El fallo bajo $\nu_n$ es $\le C e^{-d'\sqrt{\log n}}$. La cota también rige para $n'$ en su propia ley. En $n\le n'\le2n$ basta reducir el presupuesto fijo porque $N'\le N+1$. No se une sobre todos los valores posibles de $n'$.

## 4. Sustituir una hija sin fijar las dos puntas del enlace

En 45 L15–42 la separación está en $|x|<1/8$, con margen temporal $\beta$ en la losa media. Toda hija que la contenga queda, incluido su recinto, a distancia de ella $\le5q/2$ en tiempo y $\le(W+1/2)R_{qS}/R$ en transversal. El segundo término es $O_W(q^{2\theta})$ por (Reloj). Tomando $5q/2<\beta/2$ y agregando $2/R$ al radio, queda margen para todas las caras de ensayo en $|x|<1/2$.

Las pruebas locales de la hija se leen **tras el reemplazo y antes de las inserciones**, en la losa temporal completa de largo $4q$ y el radio dos de la madre. Para una hija determinista aplico 24 en una duración comparable a $S$. A $qS\ge1$ el plazo relativo con redondeo es $\le Cq$. Con $V\le q^{-\theta/4}$, en la punta prescrita del compacto obtengo
$$
 U+k_2 q^{-\theta} D'\le C q^{\theta/2}.
$$
Para una conexión hacia una salida fija en $|x|\le1/2$ tengo también la cota con $-U$. Se suman sobre ese mismo camino y queda $D'\le C q^{3\theta/2}$. En particular se mantiene en radio dos. Reducir $q$ da las tolerancias $q^{\theta/4},q^{\theta/2}$ de 45. El fallo ordinario cuesta $C_pq^p$ para todo $p$ por la norma de orden $\ge4p/\theta$ de $V$. Aunque $V$ lea otros relojes, las dos pruebas conservadas son interiores a la madre. Sus eventos se comprueban en una región acotada, con finitos cobros y condiciones afines en los cortes entre ellos, incluidas ambas caras. El costo vale dado el exterior de una madre determinista al llenar ordinariamente.

**Entradas repetidas y palabras, 45 L47–68.** Para cualquier subtramo de la losa de la hija, empiezo en régimen interior si $|x|\le1$ y exterior si no. Alterno al alcanzar respectivamente $|x|\ge3/2$ y $|x|\le1$, también por deriva continua. Asigno cada salto de cambio al trozo que termina. Para $1/R<1/12$ cada interior queda en radio dos, cada exterior evita radio $1/2$ y se puede leer en el original. Si hay $m'$ trozos con cambios, cada uno tiene una punta de cambio acotada. Sus oscilaciones $D_i$ satisfacen
$$
 \sum_i D_i\ge D',\qquad \sum_i D_i\ge (m'-2)^+/3.
$$
Su premio total es $\le C_L m'q^{\theta/4}-k_*q^{-\theta}\sum_i D_i$, con $k_*=\min(k_2,5^{-\theta}k_1)$. La mitad de la penalización absorbe todos los errores salvo dos. Sin cambios basta la punta prescrita con peso $(1+|x|)^\xi$. La variación finita de cada trayectoria garantiza finitos trozos.

Corto además en ambas caras de cada letra cobrada. Una letra ignorada no cambia la trayectoria. Una cobrada cuesta en premio y descuento a lo sumo
$$
 (1+|r|)/B+k_*q^{-\theta}/R=O_{K_r}(q^\theta)
$$
porque $B\ge dS^\theta$, $R=B^2$ y $qS\ge1$. Esto incluye permanencias y dos avances a igual tiempo en el orden del ensayo. En los tres trozos ordinarios posibles se usa una punta de corte acotada cuando existe. Así queda (Hija-total) sin restricción global sobre el camino. En la losa media sumo con los dos complementos, que no cambiaron. A $q\le a^2$ la parte positiva es $\le C_L a^{\theta/2}[(1+|x|)^\xi+(D')^\xi]$ y la penalización $\ge k a^{-\theta}D'$. Absorbiendo la potencia $\xi<1$ queda (Techo-medio) con coeficiente $k_4>0$.

**Dos sentidos de (Valor-medio), 45 L71–98.** Tomo $e_a=d_2a^{2\Theta}$ con $2e_a R\le R_{2aS}$ por (Reloj) para dejar margen de redondeo. Elijo $a$ pequeño una vez conocido $L$, de modo que
$$
 2e_a+k_4^{-1}a^\theta(1+C_La^{\theta/2}(1+2e_a)^\xi)<1/8.
$$
Todo camino entre esas ventanas con $U\ge-1$ queda confinado al radio $1/8$. Supongo por el momento las dos premisas auxiliares de 45 L84–87.

Sea $[u',v']$ la losa que se cambia. En un óptimo original, de premio total $\ge0$, los techos de los complementos dan premio $\ge-C_L$ en el tramo corto. Su oscilación es $\le C_L q^\theta$ por el fondo y su premio $\le C_L q^{\theta/2}$. Fijo la fila en $v'$ y uso el enlace nuevo hacia ella. Las entradas en $u'$ distan $\le C_L q^\theta+q^{\theta/2}<\rho_0$ y quedan en $[-1,1]$. El prefijo original, confinado, es admisible en el auxiliar. El óptimo auxiliar hacia la nueva entrada pierde a lo sumo $\varepsilon_0$ respecto de ese prefijo y se realiza en los relojes comunes antes del cambio. Se conserva el sufijo y las inserciones tampoco reducen el premio. La pérdida es
$$
 \le\varepsilon_0+q^{\theta/4}+C_L q^{\theta/2}.
$$
El nuevo máximo ya es $\ge-1$. Repito la comparación desde un ganador nuevo, ahora confinado. Por (Hija-total) y los dos complementos, en $[u',v']$ oscila $\le C_L q^\theta$ y gana a lo sumo $C'_L q^{\theta/4}$. El enlace original hacia su salida pierde $\le C_L q^{\theta/2}$ y oscila $\le C_L q^{3\theta/2}$ por ambos signos del fondo. El mismo auxiliar sirve en el prefijo de duración $\ge\beta/2$. La pérdida inversa es
$$
 \le\varepsilon_0+C'_L q^{\theta/4}+C_L q^{\theta/2}.
$$
Ambas cotas son $\le3\varepsilon_0$ reduciendo $q$ al final. Ninguna comparación exige acceso entre puntas distintas prefijadas en tiempo corto. En particular la condición de cercanía lateral, por sí sola, admitiría incluso un avance físico negativo.

## 5. Referencia, opciones y orden de los sorteos

Es útil distinguir tres etapas. Dados los dos exteriores buenos $\mathcal E$ se eligen los puertos y una opción común de fechas de la lista. Dada $\mathcal E$ se generan los rellenos de referencia y los auxiliares $\mathcal R$. Dados $\mathcal E,\mathcal R$ se conocen los pedidos y se sortean otra vez las losas breves. Las fechas, los radios y la lista disponible se fijan en el orden de constantes siguiente, antes de ejecutar esas operaciones.

**46 L4–21.** La primera losa breve termina en $s_-=s_0-a$ y la segunda empieza en $s_+=s_0+a$, con $|s_0|<1/8$. En cada referencia hay Poisson ordinario dado el par. Desde el principio de la primera losa breve hasta el final de la segunda los relojes interiores son comunes por traslación, y los restantes se sortean independientemente. Para cada conector se completa el interior por fuera de $|x|\le W$ con Poisson auxiliar independiente y se extiende en el tiempo si hace falta. Se usa un mismo auxiliar medio. Cada completación de conector tiene ley ordinaria dado el par. La condición exigida sobre los exteriores efectivos se verifica mediante $K_C$ en la marginal correspondiente.

Con radio propio dos y premio propio uno, 39 L14–18 da una reunión de probabilidad $\ge p_c>0$ fijada **antes** de $a$ para $2aS$ grande. La elección de $d_2$ del §4 cubre los radios incluso tras trasladar una fila. Sólo usaré el signo no negativo del premio al volver a la escala materna. Elijo $L$ para $p_0<p_c/100$ por 44, y lo aumento para pagar $p_c/100$ por el fallo del fondo auxiliar medio. Basta aplicar 24 en una duración $4S$ y cambiar $3\theta/4$ a $\theta/2$ con una constante, sin conocer $a$ aún. Fijo ahora $a<1/20$ como en §4. El confinamiento en $|x|<1/8$ de los ganadores auxiliares los hace realizables en ambas referencias. Los efectivos alcanzan entonces ese piso y están confinados a su vez. Coinciden los conjuntos de óptimos y todos pasan por un mismo punto del tercio medio.

La primera losa breve tiene centro cero y la segunda tiene centros $\pm e_a$. Para entradas y salidas en los radios $r_0<e_a/10$ respectivos, dos salidas de signos opuestos distan más de $e_a$. El piso cero y el techo del tramo anterior dan un piso fijo en las últimas $2\beta$ unidades. El fondo da en ellas oscilación $\le C_L(2\beta+1/S)^\theta$ para cada óptimo. Tomo $\beta<a/10$ y luego $S$ grande para que el doble de esta cota sea menor que $e_a$. Hay separación en todo ese tramo, incluidas las caras de las marcas.

En el conector inicial hacia $|y|\le1$ la entrada $z$ da a lo sumo $D(1+|z|)^{3/4}+C_L-k(|z|-1)^+$. El enlace hacia $y$ y ambos signos del fondo dan un competidor con entrada compacta y piso uniforme. Así basta una misma lista compacta de entradas para todos esos $y$. Fijo $A_0$ con $|V|\le A_0$, $0\le M^\pm\le A_0$ para el máximo inicial hacia cero y los medios de centro a centro.

**46 L24–54.** En el último conector de duración $b-\sigma$ con $\sigma<b/2$, para $z$ en el radio $r_0<\zeta/4$ de un puerto y $h=|z-y|\ge\zeta/2$, el valor con el precio futuro es a lo sumo
$$
 C_{D,L} b^{\theta/2}+D(2+D+h)^{3/4}-k b^{-\theta}h.
$$
El cociente de los dos primeros términos más $D+1$ por $h$ está acotado. Tomo un intervalo compacto de $b>0$ suficiente para obtener un valor $<-D-1$. En $h\le\zeta/2$ el techo y la variación del precio cuestan $\le\lambda$ cada uno. Un enlace desde $z$ pierde $\le\lambda$ y oscila $\le C_{D,L}b^{3\theta/2}<\zeta/2$. Se obtiene (Salida-puerto) con margen dentro de $3\lambda$.

Añado $m$ losas breves con fechas de comienzo y centros dados por interpolación lineal de $(s_+,\pm e_a)$ a $(2-b,T^\pm)$ en las fracciones $l/m$, $1\le l\le m$, con $T^-<T^+$ los puertos. En las hileras interpoladas la distancia de los centros de signos contrarios es $\ge d_1=\min(2e_a,d)$. El cruce en un nivel cuesta un desplazamiento $\ge d_1-2r_0-C_D/m-O(1/R)>d_1/2$ si $r_0<d_1/20$. El fondo da $\le C_{D,L}m^{-\theta/2}-k m^\theta d_1/2$, que hago $\le-10-2A_0$. Para un enlace de igual signo entre centros la duración física $t$ es comparable a $S/m$. La distancia en sus propias unidades es $O_D((m^{-1}+R^{-1})m^{2\Theta})$, uniformemente acotada al fijar $m$ grande y después $S$ grande por $2\Theta<1$. Los centros ya se conocen dado el par. En el auxiliar, 23 da para fallo de acceso o de $|U_l^\nu|\le1$ el costo
$$
 C_D e^{-d_Dt}+C_{D,h}(B_t/B)^h\le C'_{D,h}m^{-h\theta}.
$$
Elijo $h\theta>2$ y después $m$ tal que incluso los $4m$ ensayos cuesten menos de $p_c/100$. Cuando $\sigma=0$ las fechas son funciones afines no constantes del par $(s_0,b)$. Evitando en cada elección una cantidad finita de rectas obtengo tres opciones con separación entre opciones $\ge\sigma_0>0$ aun para $\sigma$ positiva suficientemente chica.

**46 L57–70.** Fijo $\varepsilon_0<\lambda/[100(m+3)]$. Las duraciones de los conectores considerados y de todos los prefijos medios de largo $\ge\beta/2$ permanecen en un compacto positivo al disminuir $\sigma$. En los auxiliares, 26 da simultáneamente acceso, piso y módulo $\varepsilon_0$ en un radio fijo. Reduzco $r_0$ y fijo $\rho_0$ con márgenes para las filas redondeadas. La misma lista compacta inicial permite pasar el módulo al máximo desde $f$ sin exigir regularidad de $f$. Por los pisos y 24, todos los óptimos auxiliares necesarios quedan en un compacto. La suma de los fallos adicionales se toma menor que $p_c/10$. Fijo $W$ mayor que tal compacto, $D+4$, cuatro y el mínimo de (Hijas). Lo agrando para que el descuento lineal del fondo efectivo de cualquier camino entre esas puntas que salga de $|x|<W$ supere el costo del piso auxiliar. Es posible porque $L$ no depende de $W$. Esto conserva los módulos y valores de los conectores y justifica las dos premisas de 45 L84–87.

La referencia buena, dada $\mathcal E$, cuesta al menos
$$
 p_c-2p_0-p_c/100-p_c/100-p_c/10\ge p_c/2 .
$$
Los fallos se descuentan de la probabilidad de reunión sin condicionarlos en ella. Al cambiar las losas breves sólo se conservan los controles de los conectores y sus subintervalos.

## 6. Forzar las hileras y pagar los eventos

**47 L4–20, 31–77.** En cada ambiente escribo $T^-=p,T^+=q'$. Para $Z^+=0$ y
$$
 Z^-=\tfrac12[P(q')+Q(q')-P(p)-Q(p)]
$$
se tiene $|Z^-|\le2D$. La ventaja del signo menos en $P$ y del más en $Q$ al sumar $Z^\nu$ vale en ambos casos $[(P-Q)(p)-(P-Q)(q')]/2\ge d/2$. Los centros de las dos primeras losas piden $H$. En cada nivel siguiente se pide
$$
 H-U_l^\nu-\mathbf1_{\{l=1\}}M^\nu+\mathbf1_{\{l=m\}}Z^\nu
$$
con error de malla $\le\varepsilon_0$, por tanto a distancia $\le C_0=A_0+2D+3$ de $H$.

Compruebo primero que se puede fijar $H$ antes de enumerar los ensayos y reducir $\pi,\sigma$. Supongo logrados todos los eventos de premio con penalización uno en (Inactivo). Las cuentas valen en el original y en todas las modificaciones admitidas. Concatenando un activo testigo por centro con óptimos en los conectores, cada hilera da al menos $A_\nu-E_0$ con
$$
 \begin{split}
 A_\nu&=V+(m+2)H+Z^\nu+P_e(T^\nu),\\
 E_0&=3\lambda+10(m+3)\varepsilon_0<d/100.
 \end{split}
$$
En unidades de $\varepsilon_0$ el costo de entrada es uno, el del medio $1+3$, el de los conectores restantes de hilera $m$, el de los activos $m+2$ y el de los redondeos $m$. Suman $3m+7$ y queda además $3\lambda$ por la salida. Se cancelan exactamente $M^\nu$ y cada $U_l^\nu$.

Un camino que evita $U_C$ vale $\le D$. Para los demás, si $Z$ es su máximo módulo transversal, la suma de las oscilaciones fuera de los tramos activos domina $[Z-W-2(m+2)]^+$. En efecto hay una visita a $|x|\le W$ y cada activo oscila $\le2r_0$. Por el fondo en los conectores, (Techo-medio) e (Inactivo) se mantiene allí una penalización de coeficiente $k'>0$ por unidad de oscilación. Con $b_*$ activos se obtiene $b_*(H+C_0+1)+C''$ como cota, donde
$$
 C''=\sup_{Z\ge0}\{2D(1+Z)^{3/4}+C'(1+Z)^\xi
                         -k'[Z-W-2(m+2)]^+\}<\infty .
$$
Las constantes son independientes de $H,\pi,\sigma$ y de $q$ suficientemente pequeño. Basta tomar $H\ge H_0+C_0$ con
$$
 (m+2)H-A_0-3D-E_0>\max(D,(m+1)(H+C_0+1)+C'').
$$
Todo ganador es activo en todas las losas breves.

Sean $\nu_0,\ldots,\nu_m$ los signos, $J$ la cantidad de cambios y $\Lambda$ el déficit total no negativo desde los pedidos redondeados más $\varepsilon_0$, contando también la losa de centro único. En cada cruce se resta el conector **del signo de llegada**, con $U_l^{\nu_l}\ge-1$ frente al premio efectivo $\le-10-2A_0$. Sin cruce, el exceso sobre el conector de referencia es $\le\varepsilon_0$. El total está acotado por
$$
 A_{\nu_m}+E_0-\Lambda-(9+2A_0)J+M^{\nu_0}-M^{\nu_1}.
$$
La diferencia final cuesta a lo sumo $A_0\mathbf1_{\{\nu_0\ne\nu_1\}}$. Se debe conservar el descuento adicional en el primer paso hasta absorberla. Comparar con el candidato del signo terminal da $\Lambda+9J\le2E_0$. Así $J=0$, la ventaja $d/2>2E_0$ impone el signo y cada ganador supera en cada losa el pedido menos uno. Las conclusiones son para todos los óptimos, incluidos empates.

**47 L16–27.** El intervalo $[H-C_0,H+C_0]$, la malla, los centros posibles y las opciones de fechas dan una lista de cardinal acotado antes de $\pi,\sigma$. Tomo $H_{\max}=H+C_0$ y centros en $[-D-1,D+1]$ separados, cuando hay dos, por más de $10r_0$ por la elección de $d_1$ y $r_0$. Fijo $\pi$ para §3 y para $2(m+2)\sqrt\pi<1/2$, luego $\sigma$ para 39 y las restricciones geométricas previas. En cada una de las dos primeras losas se usan los mismos requisitos y decisiones locales en ambos ambientes por traslación. Se elige la primera opción común admisible antes de generar $\mathcal R$.

Dadas $\mathcal E,\mathcal R$ se sortean las partes interiores de las losas breves de nuevo aun si la referencia falló. Cada nueva muestra es Poisson ordinaria, compartida en las dos primeras losas e independiente entre ambientes en las demás. Hay independencia entre losas. Los pedidos sólo especifican qué eventos verificar. Escribo $p>0$ para el mínimo uniforme de 39 L33–39 a $\sigma$ fijo, independiente de los tamaños. En referencia buena hay dos eventos $E$ compartidos y $2m$ independientes, con probabilidad conjunta $\ge p^{2m+2}$. Al condicionar en todos esos $E$, para cada $G$ los restantes requisitos locales se cancelan por independencia. En una losa común se usa el mismo $E$ y se suman ambos fallos de $G$, aun si están correlacionados. De aquí
$$
 p_*=(p_c/2)p^{2m+2}(1-2(m+2)\sqrt\pi)>0.
$$
La distribución final de cada interior dada $\mathcal E$ es ordinaria porque la región renovada se fijó con $\mathcal E$ y el segundo sorteo siempre se efectúa, con independencia de $\mathcal R$. Condicionar esa distribución además en el éxito carece de esta justificación.

## 7. Identidad exacta

**48 L4–6.** En el éxito, dentro de cada ambiente y antes de tocar una hija, ambos ganadores inferiores pasan por el punto común del tercio medio. Sus segmentos medios son óptimos entre sus propias puntas por sustitución. Las puntas están en radio $2e_a$ por actividad de las losas contiguas. Comparten el pasado por 33 L50 y 34 L19. Al quedar separados en las últimas $2\beta$ unidades, la separación está en el medio, con margen al menos $\min(2a/3,2\beta)>\beta$. El confinamiento da $|x|<1/8<w/2$ para la fila inferior. También $|s_0|+a<1/2$.

Entre ambientes comparo ahora el mismo destino relativo. En cada una de las dos primeras losas hay un cobro común por 39 L42, pues ambos ganadores usan el mismo centro a nivel superior al pedido menos uno. Los cortes son en las posiciones posteriores a esos cobros. Los tramos entre cortes pertenecen a la zona compartida por actividad y confinamiento. Cada uno se puede realizar en el ambiente opuesto. Si sus premios fuesen distintos, la sustitución mejoraría a uno. Con igualdad de premios, cualquier diferencia de filas en alguna cara contradice la elección inferior puntual de uno al sustituir su segmento por el otro. Así coinciden ambos caminos izquierdos en el medio, y ambos derechos. Quedan identificadas la fecha de separación y la fila inferior, luego también la hija correspondiente en cada nivel.

**48 L8–19.** Fijo cualquier hija admisible y cualquier reemplazo común que pase las pruebas, con evolución definida, localmente finito, sin marcas en los cortes de reemplazo y sin simultaneidades salvo las del ensayo. Reduzco $q$ sólo después de fijar todos los parámetros anteriores. Los mismos módulos, techos y cotas de premios sirven al insertar una palabra en un punto de la hija fuera de tiempos de marcas del fondo. Para un destino relativo sean $F_j(\omega)$ los valores de las dos cajas en unidades de $B$ con sus datos de borde. Tomo ganadores de $F_1(\varnothing)$ y $F_2(\omega)$. Los dos cobros comunes vuelven a encerrar el medio. Intercambio los segmentos abiertos por la izquierda y cerrados por la derecha entre las caras posteriores, trasladando también la palabra con su orden. Los datos de borde y lo anterior y posterior a los cortes de cada ambiente quedan intactos. Se conserva la suma, y por optimalidad
$$
 F_1(\varnothing)+F_2(\omega)\le F_1(\omega)+F_2(\varnothing).
$$
Los ganadores de la derecha dan la inversa con encuentros posiblemente distintos. Las constantes de anclaje y centrado se cancelan **dentro de cada problema**. Como la escala es común, con $l=i+1$ recupero en unidades originales para cada destino
$$
 X=B[F(li)-F(l)],\qquad d=B[F(il)-F(li)].
$$
Por 09 y 17, $I_{ab}=\int_0^{(d_b-d_a)^+}\min(X_a,X_b+s)\,ds$ y $B_{ab}=\min((d_b-d_a)^+,(X_a-X_b)^+)$. Las dos igualdades de (Empalme) son exactas, aun si algún peso se anula. La aproximación $3\varepsilon_0$ no se redondea a igualdad. Es el doble intercambio el que elimina todo error. La demostración es simultánea porque las hipótesis sobre los caminos y los módulos lo son. No exige conservar la separación en la misma hija después del cambio.

## 8. Consecuencias adicionales y prueba de esfuerzo

Estas deducciones se proponen para revisión separada. Ninguna es premisa del dictamen.

### 8.1. Todas las versiones admitidas y sus ganadores

En el éxito fijo del §7 sea $\mathcal V$ la familia formada por el original y, por separado, cada sustitución común admisible, con o sin su palabra. Se pueden usar hijas distintas para dos elementos de la familia. Para un destino relativo, existen constantes $C_1,C_2$ y una función $A$ sobre $\mathcal V$ con
$$
 F_j(v)=C_j+A(v)\qquad(j=1,2,\ v\in\mathcal V).
$$
En efecto el intercambio del §7 para $F_1(v)$ y $F_2(w)$ traslada **toda la versión del medio**. Allí cada segmento está en los relojes comunes de su versión, las dos losas de cobro permanecen idénticas y nada cambia fuera del medio al pasar de $v$ a $w$. Se tiene igualdad de sumas en las esquinas opuestas del rectángulo. Fijar una versión de referencia da la representación. Además, para cada $v$ los conjuntos de restricciones al medio de todos los ganadores del mismo destino relativo coinciden entre las dos copias. Dado un ganador de una copia y cualquiera de la otra, intercambiarlos en la misma versión conserva la suma óptima. Ambos resultados son óptimos y el segundo contiene el tramo medio completo del primero. Se invierten las copias para la inclusión opuesta.

### 8.2. Palabras de longitud creciente

En la misma sustitución se admite una lista de $M$ nuevas letras con $h$ tiempos distintos en el interior temporal de la losa de la hija, en $|x|\le1/2$ de la madre y fuera de las marcas del fondo. A igual tiempo se especifica el orden total de las operaciones. Para una constante $c_*>0$ suficientemente pequeña, basta
$$
 (h+1)q^{\theta/4}+M/B\le c_* .
$$
En particular, en un único tiempo se puede tomar una cantidad de letras de orden $B$. Esto se refiere a los valores terminales y sus incrementos. Las fórmulas de $I,B_{ab}$ siguen usando sus palabras específicas.

Para verlo corto sólo antes y después de cada grupo temporal con algún cobro. Hay a lo sumo $h+1$ tramos ordinarios y cada uno tiene una punta acotada si hay algún grupo cobrado. Los pasos de un grupo se pagan juntos, incluyendo las permanencias. El mayorante de $U+k_3q^{-\theta}D'$ del tramo corto es entonces
$$
 C_{K_r,L}\left[(h+1)q^{\theta/4}
                 + M(B^{-1}+q^{-\theta}/R)\right](1+|x|)^\xi.
$$
Se usó el §4 en los trozos sin letras. Como $q^{-\theta}/B\le C(qS)^{-\theta}\le C$, el coeficiente positivo queda $\le C'_{K_r,L}c_*$. Lo tomo $\le a^{\theta/2}$ para (Techo-medio) y suficientemente pequeño frente a $\varepsilon_0$ para el regreso en (Valor-medio). El primer sentido sigue por monotonicidad al agregar marcas. En el segundo, la cota fija de los complementos y el descuento dan aún oscilación $O_L(q^\theta)$. El costo positivo en vez de $C'_Lq^{\theta/4}$ se toma $\le\varepsilon_0$ en el compacto y se reduce $q$ para los restantes errores. Se conservan así el margen de $3\varepsilon_0$ y toda la prueba de §§6–8.1. La afirmación es sobre una lista trasladada en las dos copias, sin cambiar fechas de cobros exteriores.

### 8.3. Probabilidad de fallo del próximo sorteo ordinario después del éxito

Dado el par bueno $\mathcal E$ de exteriores maternos, sea $\mathcal S$ el éxito conjunto de referencia y premios que garantiza el §7, con probabilidad $\ge p_*$. Para la realización final de la copia $i$ y una hija determinista $D$ de razón $q$ defino
$$
 g_{i,D}=K_D(o_{i,D},\{\text{fallan Techo-hija o Enlace-hija}\})
$$
con $o_{i,D}$ el exterior de $U_D$ en esa realización. Esta integral supone un nuevo sorteo ordinario dentro de $U_D$. Para todo $A,P>0$ y $q_0$ pequeño,
$$
 \mathbb P\left(
 \exists\, i,\ q\le q_0,\ D\text{ de razón }q:\ g_{i,D}>q^A
           \ \middle|\ \mathcal E,\mathcal S
                        \right)\le C_{A,P} q_0^P .
$$
Se recorren sólo las razones diádicas admitidas, con $qS$ suficientemente grande. En particular sirve para la hija elegida adaptativamente en el éxito, antes de revelar su exterior como un valor fijo.

En efecto para cada hija determinista el ensayo conservado depende sólo de la franja $|x|\le2$ y de las fechas de su losa, dentro de $U_C$. El relleno final dado $\mathcal E$ es ordinario marginalmente, y sustituir un $U_D$ prefijado por otro Poisson ordinario lo mantiene. Por §4,
$\mathbb E(g_{i,D}\mid\mathcal E)\le C_b q^b$ para todo $b$. Uso Markov, la cuenta de (Hijas) y recién entonces el costo de condicionar en $\mathcal S$. Resulta
$$
 \frac{2 C C_b}{p_*}\sum_{q\le q_0} q^{b-A-1-2\Theta},
$$
suficiente con $b>A+P+1+2\Theta$. En una hija que contiene la separación el ensayo es común por el margen temporal y el relleno compartido. Así, fijado $A$, se puede restringir el éxito materno a la condición simultánea $g_{i,D}\le q^A$ para todas esas hijas y ambas copias. Queda probabilidad $\ge p_*/2$ dado cada par bueno de exteriores maternos al reducir $q_0$. Sólo se cambia el evento al que se llama éxito, dejando intacto el sorteo. No se está acotando con esto una probabilidad bajo la ley de área, que pondera el interior de nuevo.

**Extensión falsa sin restricciones en los exteriores de la hija.** Ni siquiera para una hija determinista ordinaria en una madre determinista se tiene $g_{i,D}\le C_b q^b$ para casi todo exterior de la hija, uniformemente en $q$. Fijo $q$ tan pequeño que el recinto hijo quede en $|x|<1$ por $W R_{qS}/R=O_W(q^{2\theta})$ y el corrimiento del centro $\le1/2$. En el centro temporal de la losa tomo una fila de coordenada más próxima a $3/2$. Durante media unidad de tiempo físico alrededor de ese instante su vertical queda en $5/4<|x|<7/4$ para $S$ grande. Es exterior a la hija e interior a la madre. Con probabilidad estrictamente positiva tiene más de $v(r)/2+B q^{\theta/4}$ marcas, por la Poisson de media $1/2$. Entonces viola el techo incluso sin contar el descuento. En esos exteriores $g_{i,D}=1$ para cualquier nuevo relleno. El ejemplo se refiere a exteriores ordinarios sin imponer el éxito materno. No prueba que ese mismo evento de exceso sea compatible con el fondo de la referencia exitosa.

## 9. Contraste posterior y versiones

Después de la reconstrucción contrasté N132 L7–91, N136 L7–47, N138 L7–98, el tramo de N035 L105–147 y los dictámenes V002 L139–145 y V003 L177–179. Coinciden el importe de los descuentos y la necesidad de ambos intercambios. En la lectura de V002 sobre el segundo sorteo hay que exigir la ley ordinaria dado **el par**, como en 39 L118 y 47 L22–27. La revisión actual toma 26 en N181 para las consultas finitas. El contraste con N183 L219–230 confirma que la lista finita de 47 basta al pagar la unión sobre todos los pedidos posibles antes de seleccionar uno tras observar los relojes. Las objeciones O59, O62 y O75 conciernen a extensiones que la prueba anterior evita.

Verifiqué los hashes de los archivos de prueba y de contraste contra las versiones correspondientes de VERSIONES.tsv. Fechas de modificación en America/Santiago, UTC−03. La tabla no incluye los índices de trabajo en edición continua.

| Versión | Archivo | Fecha local | SHA-256 |
|---|---|---|---|
| N129 | [44_datos.md](../prueba/44_datos.md) | 2026-12-14 22:08:29 | `c91e178c0ed9616e529f684cc056022407d3905c5e1a9c9f12fa89366daa4607` |
| N131 | [45_sustitucion.md](../prueba/45_sustitucion.md) | 2026-12-14 22:12:13 | `e0e49d39dfbf6225bfeb841b8e96361457dcbf1054512730a22b3dce9be2fe6d` |
| N133 | [46_conectores.md](../prueba/46_conectores.md) | 2026-12-14 22:15:16 | `56a738f6d3dae2844efdcfa7eef9c36cdabf96e7ffd69320cfa3256d75d3c5f2` |
| N134 | [47_hileras.md](../prueba/47_hileras.md) | 2026-12-14 22:16:16 | `fb2469c572d3d46228a27c75de17a7ad7f8e6ccf04efb7ca584673eebc56973b` |
| N135 | [48_empalme.md](../prueba/48_empalme.md) | 2026-12-14 22:16:43 | `e671d5d1fe6297008f62c0a82cf97a4945c1433e7e96a033718e65d6b46cdcb7` |
| N017 | [01_modelo.md](../prueba/01_modelo.md) | 2026-12-14 18:43:33 | `93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9` |
| N036 | [09_intercambio.md](../prueba/09_intercambio.md) | 2026-12-14 19:04:10 | `e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb` |
| N059 | [17_contactos.md](../prueba/17_contactos.md) | 2026-12-14 20:30:07 | `054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6` |
| N068 | [22_escalas.md](../prueba/22_escalas.md) | 2026-12-14 20:46:50 | `c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae` |
| N076 | [23_puentes.md](../prueba/23_puentes.md) | 2026-12-14 20:56:07 | `adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099` |
| N071 | [24_tramos.md](../prueba/24_tramos.md) | 2026-12-14 20:50:43 | `8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a` |
| N181 | [26_cuatro.md](../prueba/26_cuatro.md) | 2026-12-14 23:35:59 | `e0820c710d43634e6716f08f8dbe462d9742ec22f23a66d3beee89ce21dda3e8` |
| N107 | [33_ramas.md](../prueba/33_ramas.md) | 2026-12-14 21:39:00 | `bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3` |
| N111 | [34_palabra.md](../prueba/34_palabra.md) | 2026-12-14 21:41:55 | `ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6` |
| N125 | [39_premios.md](../prueba/39_premios.md) | 2026-12-14 21:58:39 | `9fd6dc7502382f2aef056436c35d594eb9e71b94fb06e3d3294b36aac0695862` |
| N122 | [41_coronas.md](../prueba/41_coronas.md) | 2026-12-14 21:57:42 | `37a6de390ae7ee37c49e9c7d2c7df5a1673fec30e78b76f1d8339e291fa72d2f` |
| N126 | [42_cambio.md](../prueba/42_cambio.md) | 2026-12-14 22:00:49 | `bef77e2c584dccfe4cd70768bba648f88320604b7739cf534d52c0b7cf3aaf2f` |
| N128 | [43_recuperar.md](../prueba/43_recuperar.md) | 2026-12-14 22:04:55 | `7c0974aa6037936780e10124a2ed88c67db18ee6dfd209f14cc50216302b6384` |
| N132 | [exterior.md](exterior.md) | 2026-12-14 22:11:57 | `25a62504664f21dce08c6da21e68d17fef778b2d3f65ba7aca4f8e0b840d70ca` |
| N136 | [hija.md](hija.md) | 2026-12-14 22:17:40 | `2f21842414f66c4ab1c5303cae125c50746adead0106ecae4c88bf96b552f771` |
| N138 | [hileras.md](hileras.md) | 2026-12-14 22:21:16 | `2ef81756731b31745dccb57d7405ec6bbfaad83da7f7b0fc7107f4b366c61d30` |
| N035 | [empalme.md](empalme.md) | 2026-12-14 19:00:44 | `27f33f757b9846874c6566e4815e523000d67d641063667a494971ef40a201bc` |
| N183 | [integral_estabilidad.md](integral_estabilidad.md) | 2026-12-14 23:38:48 | `29b312096fdd41079d681962ab1f87717ef961414c2b89761bd1f079b4ee782a` |
| V002 | [equilibrio.md](../../../CONSOLIDADO_DENSIDAD_FIJA/control/equilibrio.md) | 2026-12-14 17:20:07 | `edcb723099e1a33349a00d6872d73fecdcfe1bbdd8d4abf27e2c97d99d1f59e7` |
| V003 | [forma.md](../../../CONSOLIDADO_DENSIDAD_FIJA/control/forma.md) | 2026-12-14 17:19:15 | `ccadfc8c44ba228af0475fd7231001cfd19b8e5b9beabaaef385eecb286b078d` |
