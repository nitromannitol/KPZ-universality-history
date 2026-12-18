# Revisión independiente de las consultas, la frecuencia y los premios locales

15 de diciembre de 2026, Santiago de Chile, UTC−3.

## Dictamen y alcance

Revisé la versión congelada en `prueba_kpz/historial/articulo_20261215_1216/`. La verificación de SHA-256 del manifiesto dio conformidad para el PDF, el archivo maestro, la bibliografía, las secciones y los apéndices. El PDF tiene suma `a9cb783d6507b3b254b93ae18c4de0ae164f2b4258e8c57e611c4860f261c7f1`. Trabajé exclusivamente con ese texto matemático y las instrucciones de BD. Las líneas del informe remiten a los archivos de `sections/` de ese corte.

**Conclusión.** No encontré un enunciado falso ni una laguna sustantiva en §§23–26. La prueba conserva la selección del camino al usar Mecke, obtiene la frecuencia antes de elegir el centro y paga la condición de premio mediante un evento creciente más grande. Las tres precauciones son esenciales. Los argumentos también dan las propiedades de intercambio que se usan en §§27–31 y la clasificación que requiere §40.

Reconstruí los insumos probabilísticos y geométricos próximos de §§1–22, rastreé la procedencia de las escalas y seguí el uso de las conclusiones en la comparación de medidas de §§32–36. El dictamen concierne a §§23–26 y sus interfaces. La identificación final del paisaje y cada demostración anterior a los insumos quedan fuera de una certificación integral por este informe. Para las implicaciones revisadas las desigualdades probabilísticas necesarias se prueban en el propio artículo.

## Ley, convenciones y dependencias

La ley básica es la de relojes de Poisson independientes de intensidad uno por sitio. Una marca se usa en su **sitio de llegada físico**, incluso si el camino se lee hacia atrás. El camino puede omitir marcas, gana uno al quedarse y cero al saltar. Se maximiza con el núcleo crudo, que vale $-\infty$ sin acceso. Las cotas de momentos con $H^+$ se transfieren después de asegurar acceso. Una marca compartida implica igualdad de sitios en la cara física posterior. Las aproximaciones geométricas incluyen ambas caras.

Fijo un compacto interior de precios, ampliable dentro del intervalo de §4. La pendiente se codifica por $\eta_i=h_{i-1}-h_i$, el perfil afín es $-ri$ y $c=c(r)=v'(r)$. Para una lista de marcas de recompensa física $P$,

$$
 Z=P+r(j-i)-tv(r),\qquad U=Z/B_S,\qquad
 R_S=B_S^2,\qquad B_t^{-2}t\,U(r,1/B_t)=1 .
$$

En la última ecuación $U(r,h)$ designa la variación de velocidad de §14. La uniformidad usada es una cota del supremo de las probabilidades sobre los parámetros deterministas permitidos, incluidas sucesiones de precios en el compacto. La simultaneidad espacial o temporal se impone donde se enuncia, por ejemplo sobre todas las consultas de §23 o todos los centros de una lista polinómica de §24. La construcción no requiere un suceso común para un continuo de precios.

Comprobé las siguientes dependencias, importantes para descartar circularidad.

1. Los conos de §1 cuentan palabras con repeticiones por momentos factoriales. El mínimo y el máximo puntuales preservan la suma, las restricciones comunes y el multiconjunto de extremos de entrada. La asociación de Poisson de §1 sobrevive a una partición determinista de la región. La desigualdad de ocurrencia disjunta de §2, líneas 228–267, usa testigos de marcas completas. Para dos adelgazamientos de un proceso de intensidad $l$, la intersección tiene intensidad $1/l$ y el error de sustituirla por copias independientes es a lo sumo $3V/l$ en volumen $V$. Esa prueba admite certificados que vuelven varias veces a una misma columna.
2. El proceso a dos lados de §3 se construye por consistencia con perfiles estacionarios y futuro ordinario. Hasta un corte determinista se pueden usar las diferencias de alturas reancladas en ese pasado. Las cotas de §8 para cortes deterministas, con los momentos espaciales de §13, cuestan $C_p(h^{-2}+T U(z,h))$ en distancia a la característica de precio $z$. Se obtiene dividiendo por $h$ el costo $C_p(h^{-1}+Th U(z,h))$ y usando $v(z\pm h)-v(z)\mp hc(z)\le h U(z,h)$. La estimación de §13 proviene de los contactos de §§11–12 y de la ganancia del adjunto de §7, sin invocar la aproximación browniana de §37.
3. La comparación de masas de §14 da $\alpha>0$ y $\kappa<\infty$ en las cotas de las secantes. En particular $T/t=(h_t/h_T)^2U(r,h_t)/U(r,h_T)$ da exponentes admisibles $\theta\le1/4$ y $\Theta<1/2$ en §18. La cota $B_t^4\ge d t$ se obtiene de la covarianza con el número de marcas de un tubo y del segundo momento en §14. No se requiere $B_t\asymp t^{1/3}$, $\chi$, ni curvatura estricta ya identificada.
4. La ganancia de §17 para conectar ventanas nace de un desplazamiento favorable de §16. Repetirlo $\lfloor R_T/R_{T/(2k)}\rfloor$ veces cabe en la mitad central para $k$ grande porque $2\Theta<1$. Las pérdidas en los dos extremos son $O(B_T)$ por §15 y la ganancia crece como mínimo en unidades de $\sqrt{\lfloor R_T/R_{T/(2k)}\rfloor} B_T$. Para el sesgo de la línea en §17 se leen los orígenes hacia atrás sobre intervalos independientes. El destino de cada tramo está fijado por los posteriores. La parte positiva de la suma centrada cuesta al menos $d\sqrt m B_T$ por segundo y cuarto momentos, frente a $C m^\Theta B_T$ para la lectura completa. Un $m$ grande fijo da el déficit medio estricto.
5. En §18 la cota de segmentos proviene de intervalos diádicos, del descuento entre celdas de §15 y de reservar parte del descuento para absorber potencias sublineales de la distancia. La cola exponencial se obtiene cortando en fragmentos con certificados disjuntos, sin reclamar independencia en los cortes de primera llegada. En §19 el paso a cuatro coordenadas deja desplazamientos $O(\rho^{7\theta/8})$ para los extremos de un óptimo y $O(\rho^{13\theta/8})$ para las conexiones. Ambos caben en la malla espacial de radio $\rho^{\theta/2}$, aun con redondeo pues $1/R_S=O(\rho^{1/2})$ cuando $\rho\ge1/S$.
6. En §21 el sesgo estricto anterior deja media negativa uniforme para una ventana física final de diámetro $\delta_0R_s$, con costo de oscilación $O(\sqrt{\delta_0})$. La cola positiva de §18 y segundo momento negativo permiten una exponencial de media menor que uno. Así, $m$ ventanas prescritas cuestan a lo sumo $\exp(CA m^\Theta-\kappa m)$ al exigir $Z\ge-AB_T$. El conteo de ramas usa los tiempos de llegada físicos aun en la lectura inversa. Con $m=\lceil\sqrt k\rceil$ y $A,D=O(k^{1/4})$, el logaritmo del factor combinatorio es $O(k^{3/4+\Theta}\log k)=o(k^{3/2})$, y $kA m^\Theta=O(k^{5/4+\Theta/2})=o(k^{3/2})$. El número de representantes tiene momentos acotados. Con prohibiciones comunes basta contar los grupos que poseen un representante con las cotas geométricas y de premio.
7. La estimación condicional de §22 admite pagos arbitrarios del exterior por el par de sitios en las caras. Un testigo central moderado en una caja puede ganar $B_s>b B_T$ sustituyendo **todo** su paso, incluso si había salido de la caja. En el condicionamiento adicional al resto del interior, la existencia con probabilidad positiva de ese testigo fuerza el exceso en cualquier llenado que apruebe la caja. Si la probabilidad es cero, vale asociación. La varianza de la suma de los indicadores normalizados es $O(m(1+wR_T/R_s))$ por solapamiento acotado. Al dividir por $m$ queda $O(\sqrt{(1+wR_T/R_s)/m})$. Para anchura y duración relativas fijas esto es $O(b^{1/(2\Theta)-1})$. En §23 se usa solo esta cota discreta. La unicidad de geodésicas de un límite o la identificación del límite no intervienen.

## §23. Consulta seleccionada por otra trayectoria

### Selección de un representante y condicionamiento

Líneas 10–106. Fijadas simultáneamente las dos listas, los relojes de la losa siguen teniendo su ley ordinaria. La condición conjunta es necesaria. La señal del precio en $Z$ es física en las dos lecturas. El orden se prueba con mínimo y máximo puntuales y la consistencia por sustitución hacia la lista común.

Para una consulta accesible hay una sola representación de su elección extrema por sitio inicial físico y tupla cronológica **completa** de usos. Saltos distintos cambian la trayectoria y una estancia disponible omitida mejoraría el valor. Mecke iterada sobre puntos distintos, incluyendo la tupla vacía, da la identidad de las líneas 62–66. Se integra sobre el simplex, de modo que cada orden temporal contribuye una vez. El cono finito y Tonelli permiten agotar las cajas.

Para una tupla fijada $\pi$ y un rival derecho, denoto por $L$ la información del fondo sobre y a la izquierda de $\pi$, por $R'$ el resto, por $G$ la elección de $\pi$ tras insertar su tupla, y por $A$ el test de ser primera consulta de su grupo recalculado en $L$ con la tupla. Dadas las marcas fijadas, $L,R'$ proceden de regiones deterministas disjuntas. En $G$, todas las consultas menores accesibles conservan su extremo dentro de $L$ por orden. Restringir no crea nuevos caminos. Esto identifica $A$ sobre $G$, que es exactamente donde se usa.

El rival estricto no puede tocar una marca insertada porque coincidiría a la llegada. Su existencia $V$ es creciente en $R'$ y no necesita los datos de $L$. La elección $G$ es decreciente al variar $R'$ porque quitar otras marcas conserva la tupla y solo suprime competidores, incluidos los empatados. Por tanto

$$
 \mathbb E[1_A1_G1_V\mid L]
 \le 1_A \mathbb P(G\mid L)\,\mathbb P(V).
$$

La última probabilidad se domina completando la región derecha a una losa ordinaria **sin** insertar la tupla. No se ha declarado ordinaria la región derecha después de condicionar por $G$. La representación última y el sector izquierdo sirven para el otro lado. La primera o última consulta se identifica usando el lado opuesto al rival. Hacerlo al revés perdería la desigualdad.

Para $s=(b-a)T/m$ basta $d\le c_0\delta_0((b-a)/m)^{2\Theta}$ con $c_0$ pequeño y $T$ grande. Así cada extremo físico prescrito por la cercanía tiene ventana de diámetro admisible para §21. La suma de Mecke, ya con el factor $\exp(CA m^\Theta-\kappa m)$ extraído, cuenta solo el número esperado de representantes. Esto permite elegir $m$ grande y luego $d$ pequeño. Pagar todas las consultas por separado dejaría un factor creciente con $T$.

### Aislamiento y lista observable desde el exterior

Líneas 108–168. Para la primera lista y luego para la segunda hasta $\beta$, en ventanas fijas ampliadas, se puede exigir acceso, cotas de confinamiento y un límite inferior $-CB_T$ en cada subtramo. La uniformidad en premios arbitrarios viene de restar el máximo de la lista y probar desde uno de sus maximizadores. Sumando la cota superior y la inferior de un tramo se obtiene diámetro $O(((1+t)/T)^\theta)$.

Dos trayectorias de la segunda lista con posiciones distintas en $\beta'$ no se encuentran entre $\beta'$ y $\beta$. La cota anterior para rivales asegura un corte del tercio medio donde distan más de $dR_T$. Una de ellas queda a más de $dR_T/2$ de la primera trayectoria. Mallas de espacio $dR_T/100$ y tiempo $\zeta T$ con oscilación inferior a $dR_T/100$ ponen esa trayectoria dentro del tercio central de una franja de radio $dR_T/10$ y dejan afuera a las otras dos. La malla puede fijarse antes de ver los relojes.

Para cada franja se recalculan las elecciones de la primera lista con prohibición. El representante que la evitó sigue elegido. El número de sitios retenidos en $\beta$ tiene media acotada por §21, con prohibición, y la lista se lee desde el exterior. Se usa el módulo de §19 sobre el producto completo de ventanas antes de tomar máximos desde la segunda lista. Así todos los valores libres en $I_y$ difieren a lo sumo $bB_T/4$. Una elección evitó la franja y otra fue central, aunque sus destinos sean distintos. De ahí

$$
 F_1\le F_0+bB_T/4,\qquad
 V_{\rm central}\ge F_0-bB_T/4>F_0+bB_T/4-bB_T .
$$

La parte exterior de una conexión interior solo aporta un pago por los dos sitios de sus caras. El umbral es exterior. Se descartan las exigencias preliminares antes de condicionar. §22 da el costo $C b^\gamma$ después de sumar en los sitios retenidos y las franjas, con $\gamma=1/(2\Theta)-1>0$. Se eligen sucesivamente los límites preliminares, $d$, la malla, $b$, $\rho$ y el umbral de $T$. Esto justifica el orden de los límites y la posibilidad de elegir la consulta mediante los propios relojes.

## §24. Pruebas simultáneas en muchas escalas

### Localizar una oscilación de equilibrio

Líneas 13–89. Sea $\mu=U(r,L^{-1/2})$, $t(L)=L/\mu$, $s_k=b2^k t(L)$ y $h=1/B_{s_k}$. Se tiene $B_{t(L)}=\sqrt L$ y $h\sqrt L\le C(b2^k)^{-\theta}$. Las dos semimasas comparables de §14 permiten fijar $d_0$ tan pequeño que todos los precios con velocidades $c\pm d_0 2^{-\lambda k}\mu$ están en el intervalo de radio $1/\sqrt L$. Para cualquier precio $z$ usado en la comparación,

$$
 U(z,h)\le C(h\sqrt L)^\alpha U(z,L^{-1/2})
 \le C(b2^k)^{-\alpha\theta}\mu .
$$

La última desigualdad usa la inclusión en el intervalo de radio $2/\sqrt L$ centrado en $r$. También $h^{-2}=s_k U(r,h)$. El control de §8 en horizonte $2s_k$ da por trayectoria un costo en norma $m$ de $C_m s_k\mu (b2^k)^{-\alpha\theta}$. La distancia de referencia en el corte de edad $s_k$ entre precios sucesivos es al menos

$$
 d_0(1-2^{-\lambda})s_k\mu\,2^{-\lambda k}-L
 \ge d' s_k\mu\,2^{-\lambda k}
$$

para $b$ suficientemente grande porque $s_k\mu=b2^k L$. Basta probar los dos destinos extremos para cada una de las listas. La falla cuesta $C_m b^{-m\alpha\theta}2^{-mk(\alpha\theta-\lambda)}$, menor que $C_p(b2^k)^{-p}$ tomando $m$ grande dado $p$.

En el corte el precio mayor sitúa el camino más a la izquierda. Cruzar el de precio mayor dirigido al extremo derecho con el de precio menor dirigido al izquierdo da un incremento final menor o igual para el precio mayor. Esto vale aun si empezaron en tiempos diferentes. Al crecer $k$, las cotas inferiores de incrementos de las líneas de precio superior suben y las superiores de las líneas de precio inferior bajan. Las comparaciones con el verdadero equilibrio fallan solo finitas veces por sumabilidad. En ausencia de fallas entre líneas, el equilibrio queda entonces entre las cotas de nivel cero. El término por cambiar el centrado inicial es a lo sumo $\sqrt L$. Por tanto se pueden tomar como $G_k$ solo las fallas **entre líneas** y en $G_0$ también el exceso de oscilación de esas dos líneas. Incluir explícitamente las comparaciones con el equilibrio entre los $G_k$ arruinaría la localización temporal. El texto las usa solo para la inclusión casi segura.

### Suma de errores y frecuencia

Líneas 93–226. Para un centro determinista, los $V_k$ se construyen con las losas entre distancias $2^k$ y $2^{k+1}$ de ambos lados, incorporando en $k=0$ la central. Las fronteras temporales son deterministas. El número de índices dañados por una falla de $V_k$ se domina por

$$
 Y_k=1_{\{V_k>L_0\}}\big(3+(16/\theta)\log_2^+(V_k/L_0)\big).
$$

Para cada $t>0$ el exceso $\mathbb E(e^{tY_k}-1)$ tiende a cero uniformemente en $k$ por un momento de orden mayor que $16t/(\theta\log 2)$. La independencia entre $k$ da la potencia arbitraria pedida al elegir $t$ grande y después $L_0$. La independencia entre centros sería injustificada y aquí basta la unión.

En la concatenación, sea $\sigma=2^k/S$ y $D_*$ la suma de diámetros en las unidades comunes. El término positivo local cuesta, salvo constantes y el peso $(1+|x|+D_*)^\xi$,

$$
 L_0\sigma^{\theta(1-2\xi-1/16)}
 \min(1,\Delta/\sigma)^{3\theta/4}.
$$

El exponente de $\sigma$ supera $3\theta/4$, pues $0<\xi<\theta/8$ y $\theta\le1/4$. Sumando las progresiones a ambos lados de $\Delta$ se obtiene $O(L_0\Delta^{3\theta/4})$. El descuento cuesta como mínimo $d\sigma^{-\theta}\min(1,\Delta/\sigma)^{-\theta}\ge d\Delta^{-\theta}$ por unidad de diámetro. Para $\Delta\le9$, la parte con $D_*^\xi$ se absorbe en la mitad del descuento y un error $C_{L_0}\Delta^{3\theta/4}$. La misma suma sirve para las conexiones construidas desde cualquiera de los dos extremos.

Al tiempo $u_0-4S$, el intervalo de longitud $L_l\asymp 2^lR$ y $b=L_0 2^{l/4}$ produce un costo espacial $O(L_0 B 2^{3l/4})$. Invertir la cota inferior de escala para $B$ da $t(L_l)/S\le C2^{l/(2\theta)}$. La distancia temporal máxima del testigo es, por tanto, a lo sumo $4S+C2^k L_0 2^{l(1/4+1/(2\theta))}S$. Con el entero $h$ de las líneas 191–195 cabe a distancia estrictamente menor que $4\cdot2^{j+h+1}$. La unión para $j,h$ fijos se hace en esa misma losa, conserva independencia para intervalos enteros disjuntos y cuesta $\le C_p2^{-p(h+1)}$. Para esto se eleva antes el orden, usando $h+1\le C_\theta(1+k+\log_2 L_0+l/4)$ y a lo sumo $O((h+1)^2)$ parejas.

Si fallan más de $\epsilon N/3$ escalas, la selección codiciosa por longitud deja intervalos disjuntos de cardinalidad total mayor que $\epsilon N/9$. Todo intervalo descartado cabe en el triple del que lo descarta. El peso $2^{w(h+1)}$ y la independencia **solo para la familia disjunta fija** dan el producto de las líneas 209–216 tras quitar la restricción en la suma numérica. Con $w$ grande, $p>w+1$ y $L_0$ grande la base del producto tiende a uno. El factor $2^{-w\epsilon N/9}$ absorbe cualquier potencia prefijada y la unión polinómica. El ancla se propaga maximizando y usando las conexiones en sentido inverso. El descuento lineal absorbe el crecimiento $D^{3/4}$ en ambas desigualdades.

### Pruebas de un solo lado y déficit

Líneas 228–302. Para una familia en $[dS,D_0S]$ de un lado, los residuos módulo $l_0$ con $2^{l_0}>D_0/d$ separan los intervalos. Para $m$ índices fijados, condicionando al inicio del último y luego de los anteriores se obtiene a lo sumo $p^m$ en lectura directa. En lectura inversa se condiciona por las colas futuras empezando en el primer intervalo físico. Se necesita la cota condicional para la familia respectiva. Las dos orientaciones se pagan por separado. Si una familia excede $\epsilon'N$ fallas, alguna clase supera $\epsilon'N/l_0$. La suma sobre subconjuntos da el factor $l_0\,2^{1+a_2N}p^{\epsilon'N/l_0}$. Las constantes de esta prueba son previas a la elección del centro.

El déficit $E(t,j)-E(s,i)-Z$ es no negativo y aditivo por la evolución de los perfiles. En un camino de déficit $\le AB$ con un extremo en el compacto, $D\le C_A+C'(1+D)^{3/4}$ por los dos controles conjuntos. Toda pieza hereda déficit $\le AB$ y, por confinamiento, $Z\ge-C_A B$. Aplicar de nuevo el descuento da $D_{\rm pieza}=O_A(((1+l)/S)^\theta)$. El módulo espacial local de $E$ se deduce por la restricción a un compacto de la entrada y el módulo del núcleo desde un corte previo a distancia comparable a $S$. La prueba de núcleo solo usa los relojes en ese lado, incluso si el perfil sobre el cual se aplica depende del resto del pasado.

## §25. Premio local y marca compartida

### Visitas, escalas y colas

Líneas 13–62 y 101–125. Para una celda inicial fija el supremo de $Z/B_s+k'D_f/R_s$ tiene parte positiva con cola exponencial por §18. Al reducir $k'$ a $a$ queda el factor $\exp(-\lambda(k'-a)(|u-v|-1))$ entre celdas. Se suman los itinerarios sobre los pasos deterministas de duración $s$ desde el extremo prescrito. Hay a lo sumo $n^2$ opciones de primer y último paso y $O(J)$ celdas para el extremo en el intervalo. Una visita interior se corta allí. Como el diámetro es subaditivo, uno de los fragmentos supera $z/2$, con un extremo prescrito en el intervalo. Esta unión cubre incluso un corte en una cara de una marca y evita tomar el instante de visita como parada.

Para $s=\delta S/k$, el primer $k$ con $kB_s\ge B$ satisface

$$
 d\delta^{-\theta/(1-\theta)}\le k\le C\delta^{-\Theta/(1-\Theta)},
 \qquad B\le k B_s\le2B,\qquad R/k^2\le R_s\le4R/k^2 .
$$

El límite inferior sale de $k B_s/B\le C k^{1-\theta}\delta^\theta$. Para el superior se prueba el entero redondeado con la desigualdad contraria a exponente $\Theta$. La minimalidad y monotonía de $B_s$ dan el factor dos. Todas esas duraciones divergen al tomar $S$ grande después de $\delta$. En particular $a_* k\ge d\delta^{\nu_1-\theta/(1-\theta)}\to\infty$.

Es útil alinear los ejes al comienzo físico de la losa, sobre todo si ese comienzo se aleja de cero en §29. El desplazamiento entre ejes durante ella es entonces $\delta o(1)$ en unidades de $R$. Escribiendo $b'=B/B_s\in[k/2,k]$, en el eje exacto el puntaje del paso es $b'U+a_0(b')^2D$. Basta $a<a_0/2$ para que $U+akD\ge z$ fuerce un puntaje de al menos $kz/2$. El error de eje se absorbe en $Ck$ al fijar $\delta$ y tomar $S$ grande. Con $J=O(k^2)$ se obtiene $C k^4 e^{Ck-dkz}$. Para una altura fija $h>0$ se repite con $k'=\lfloor\lambda k\rfloor$, ya que $k'B_{\delta S/k'}/B\le C\lambda^{1-\Theta}$. El exponente negativo domina el costo lineal para $\lambda$ pequeño. Para $D\ge d_0a_*$ y $U\ge-C_*(1+D)$, el puntaje alcanza $d''a_*k$, de modo que la probabilidad es $\le e^{-d'a_*k^2}$. Esta cota absorbe $e^{Ck}$ para cualquier $C$ fijo.

### Calibración de un nivel y un instante deterministas

Líneas 127–222. Para el evento interior de probabilidad $p(h)$, dividir la duración en $k'=\lceil C_2(1+h)^{1/(1-\Theta)}k\rceil$ pasos y usar §17 en sitios centrales redondeados da un premio de al menos $d(k'/k)^{1-\Theta}B$. Los sitios en los cortes se fijan antes de observar los relojes. Para $S$ grande el desplazamiento adicional por paso cabe en dos radios propios. Se paga $\exp(-C_3 k')$ y se restan las excursiones de diámetro al menos $a_*/2$. Así la constante en la cota inferior de $p(h)$ es independiente del extremo superior del compacto de alturas, permitiendo que el umbral de $\delta$ dependa de él.

Para comparar $q_4(h)$ con $p(h)$ se descartan diámetros $\ge a_*/4$. Una cobertura de la cara inicial de $K_4$ por un número absoluto de intervalos de longitud $\le a_*/2$, trasladados por enteros, inserta cualquier camino restante en $K_1$ con holgura para el redondeo. La traslación funciona para **todos** los tiempos de la malla. Esto da $q_4(h)\le C_0 p(h)$ sin multiplicar por el número de cortes.

Si falla $q_4(h-l)^2\le e^{-dk}p(h)$ en los $J$ niveles separados por $l=\Lambda+2$, entonces para $X_j=-\log p(h_{\min}+jl)$ se obtiene

$$
 X_J>2^J X_0-(2^J-1)(dk+2\log C_0).
$$

Con $X_0\ge d_{h_{\min}} k$ basta $d<d_{h_{\min}}/4$ y $k$ grande para llegar a $X_J\ge 2^{J-1}d_{h_{\min}} k$. Esto contradice la cota superior polinómica en $J$ para un único $J$ grande previo a $\delta$. El nivel se fija por las probabilidades de los sucesos. El precio y las escalas pueden variar dentro de los rangos previstos.

Con $M=\lceil\delta^{-P}\rceil$ el costo de un exceso de tamaño $\eta$ en algún paso de la malla de $K_4$ es

$$
 CM(1+(M/\delta)^{2\Theta})\exp(-d\eta(M/\delta)^\theta)=o(p(h)).
$$

En efecto $(1+P)\theta>2\Theta/(1-\Theta)$ domina incluso la mayor potencia permitida de $k$. Restringir un óptimo al prefijo da el control unilateral $V_j\le V_{j-1}+\eta$, suficiente aun si los valores decrecen. En el primer índice que alcanza $h$ en $K_4$, un testigo con diámetro $<a_*/4$ que sale de $K_2$ evita $K_1$. La existencia de uno así a **algún** índice usa solo los relojes exteriores a $K_1$ y cuesta a lo sumo $e^{-d_hk}$. Su intersección con el suceso de $p(h)$ cuesta $o(p(h))$ por independencia espacial. Los diámetros mayores se eliminan con la cota de excursiones.

Si se requiere encuentro, dos testigos en $K_4$ de premio $\ge h-l$ con marcas disjuntas certifican la ocurrencia disjunta del mismo evento creciente, incluso para cortes distintos. El costo $q_4(h-l)^2$ es $o(p(h))$. Se concluye que la unión de los sucesos de prefijo de las líneas 213–219 tiene probabilidad $\ge p(h)/2$. Uno de los $M$ índices presenta probabilidad $\ge p(h)/(2M)$. Tomar el primero **con esa probabilidad** y retener solo sus tres pruebas de prefijo permite usar los incrementos posteriores ordinarios. Retener además el suceso que define $p(h)$ podría revelar relojes posteriores.

### Costo de condicionar y clasificación

Líneas 224–287. Pasar la cota de §18 de unidades $\delta S$ a unidades $S$ multiplica el costo por $(B_{\delta S}/B)^{1-2\xi}$ y el descuento por $B/B_{\delta S}$. A un extremo en el compacto, sumando los dos signos de la cota se obtiene para las conexiones un diámetro $O_A(V\delta^{\theta(2-2\xi)})=o(a_*)$ con error menor que cualquier potencia de $\delta$, por momentos altos. Una extensión ordinaria del intervalo posterior al corte permite usar esta cota sin revelar el prefijo. La conexión interna para todos los sitios cuesta probabilidad de falla $\le1/2$, también cuando el remanente es vacío.

La comparación de medidas precisa es
$$
 E_i\subset A_i,\qquad \mathbb P(E_i)\ge p(h_i)/(4M),\qquad
 \mathbb P(A_i)\le C_0p(h_i).
$$

Cada $A_i$ es creciente y local a $K_2(i)$. Las regiones $K_4(i)$ son disjuntas, de modo que las $E_i$ son independientes. Para $B_0$ decreciente,
$$
 \mathbb P(B_0\mid E)
 \le \mathbb P(B_0)\prod_i\frac{\mathbb P(A_i)}{\mathbb P(E_i)}
 \le (4C_0 M)^2\,\mathbb P(B_0)
$$
aumentando $C_0$ a uno si hace falta. Basta asociación aplicada a $\cap_i A_i$. Para una prueba arbitraria de la configuración con los $K_2(i)$ reemplazados por relojes nuevos, la independencia de los $A_i$ da la misma cota. Sería incorrecto aplicar asociación directamente a $E$, pues sus restricciones de techo y encuentro no son crecientes. También sería insuficiente pagar siempre $1/\mathbb P(E)$.

El techo del tramo posterior se exige en $K_4(i)$. Es independiente de los prefijos y de las otras regiones. Condicionar por sus propias conexiones cuesta a lo sumo dos. Un camino activo completo queda en $K_3$, alcanza a lo sumo $h_i+2\eta$ y hay uno de valor al menos $h_i-\eta$ por concatenación. Si alcanza $h_i-\Lambda$, su prefijo vale al menos $h_i-\Lambda-\eta>h_i-l$. Dos prefijos en el mismo $K_4$, incluso extraídos de muestras distintas con el mismo test, deben compartir una marca. Para un inactivo que toca $K_2$, una violación exige la excursión larga, que sí absorbe el costo exponencial de condicionar. Para los que evitan todos los $K_2$ se conservan sus listas después del reemplazo interior. Se paga solo el factor polinómico anterior, absorbido elevando el orden de los momentos. Este último argumento vale con cualquier número de retornos a una columna.

## §26. Sustitución de una franja y dos niveles

### Sustitución de una franja

Líneas 10–110. Con $a_*=\rho/10$, $\eta=1/10$, $h_{\min}=10$ y $\Lambda=30(C+1)$, el evento local depende de una región estrictamente interior a $K$. El nivel está en una lista finita y $h\ge\Lambda+12$. Un visitante con extremo fuera de $K^+$ tiene $D\ge9\rho$ y $|x|,|y|\le D+\rho$. El descuento de §25 con $L'$ suficientemente grande domina $10C(w(x)+w(y))$ más el error positivo. Con ambos extremos en $K^+$ un camino inactivo vale menos que $h-\Lambda$, pues $\eta 11^\xi<12$. Se obtiene el encuentro de todos los competidores altos y un techo $H=H_*+2$. Las dos exclusiones originales (iii) y (iv) siguen de la cota ordinaria corta tomando $\sigma$ pequeña.

Para la condición (v) basta emparejar cada salida con una entrada de igual posición transversal redondeada hacia adentro. Las $O(1+\sigma^{-2\Theta})$ celdas necesarias en unidades de $\sigma S$ cuestan a lo sumo $C_p\sigma^p$ al elevar el orden en §19. El costo de altura es $C\sigma^{\theta-\theta/8}$ en unidades de $B$. La falla es decreciente por inserción y el factor polinómico de §25 mantiene todas las potencias. Sea $Q$ la probabilidad de falla adicional dado el exterior de $K$ y el evento $E$. Su promedio sobre el exterior ordinario es $\le C_p\sigma^p$ por independencia de $E$. Fuera de un evento exterior de probabilidad a lo sumo $2C_p\sigma^p$, $Q\le1/2$. Un llenado ordinario fresco logra las cinco condiciones con probabilidad al menos $\mathbb P(E)/2\ge p_*(\sigma)>0$ uniformemente para $S$ grande.

Comprobé también las pérdidas numéricas para una lista $P$ con máximo $F$ y déficit a lo sumo $C$ en $K$. El camino alto ofrece al menos $F+h-1/10-5C-1$ usando $1+2\cdot 2^{3/4}<5$ y el error de entrada uno. Un camino que evita $K$ vale a lo sumo $F+1$. Si visita y sale por un extremo lejano, (iii) domina las dos variaciones de perfil. En los extremos cercanos se tiene $2\cdot11^{3/4}<14$ y la parte del valor ajena a la franja vale a lo sumo $F+14C+1$. Cada ganador debe dar en la franja
$$
 U\ge h-1/10-19C-2\ge h-\Lambda .
$$
El razonamiento vale para todas las listas con esa propiedad en el mismo llenado. Para entrada inalterada, una subida de la salida cuesta a lo sumo $H+14C$ por (iii)–(iv). Una bajada se cubre fuera de $K^+$ por el óptimo original que evitó $K$, y dentro por (v). Esto da la norma uniforme de la diferencia sobre toda la línea. Varias sustituciones se suman en unidades físicas aplicando contracción en cada paso.

### Dos niveles y encuentro central

Líneas 112–256. La elección $a_*=\sigma^2$, $\delta=\sigma^J$ con $J\nu_1>2$ deja $\delta^{\nu_1}\le a_*$ y $4a_*< r_0/10$. El primer intervalo asegura encuentro con $h_i^0\ge16$ y techo $H_*$ independiente de las solicitudes. El último aporta $H_i-h_i^0\ge12$. La elección de la primera prueba es común para la misma geometría y parámetros fijos, aun si los niveles finales difieren.

En el conector los extremos de $K_3$ distan en sus unidades $O(\sigma^{2-2\Theta})+o(1)$. Los módulos y la cota corta producen conexiones en el radio $r_0$ entre todos los pares con costo a lo sumo $\eta$. La prueba interna cuesta probabilidad de falla $\le1/2$. La intersección de las dos pruebas locales cortas y la prueba interna es local a las bandas, con probabilidad acotada por debajo a $\sigma$ fijo por independencia temporal. Condicionado por esa intersección, el costo de falla adicional del conector se multiplica a lo sumo por dos.

Los tres trozos de un camino alto dan $U\ge H_i-3\eta$. Para cualquier activo el techo es $H_i+4\eta+3\eta(2+A)^\xi<H_i+\epsilon$. Alcanzar $H_i-1$ fuerza actividad en ambos intervalos cortos, y en el primero un premio mayor que $h_i^0-2$, suficiente para el encuentro con margen cuatro. Si un camino globalmente inactivo usa un intervalo corto activo, $D\ge r_0-3a_*$ y el diámetro descontado es al menos $D-2a_*\ge3D/4$. Su premio sin descuento es a lo sumo $M_0=2(H_{\max}+2)$. Los tres errores cuestan juntos $\le3\eta((1+|x|)^\xi+1+D)$. Con $L'\ge10L_1+100(M_0+1)/r_0$ queda el descuento $L_1D$ requerido. Sin intervalos cortos activos se descuenta todo $D$ y se omite $M_0$.

En el corolario de encuentro, los dos intervalos exteriores proporcionan costos absolutos uniformes y oscilación $\le1/20$ al cambiar cada extremo interior. Se fija el radio antes de $\sigma$. La suma de los descuentos externos absorbe el crecimiento sublineal para todo camino inactivo. Elegir $H$ suficientemente grande hace la conexión activa positiva y mejor que cualquiera de esos caminos. Un premio interno inferior a $H-1$ tampoco permite optimalidad, ya que existe uno de al menos $H-1/20$ y cambiar ambos extremos cuesta a lo sumo $1/10$. Probabilidad al menos $p_\sigma/4$ por independencia temporal. La geodésica mínima entre los extremos mínimos y la máxima entre los máximos encierran puntualmente a todas por orden. Su marca común da un mismo sitio posterior para **todas**. No se necesita que todas hayan usado una misma marca.

## Uso posterior y búsqueda de circularidad

**Protección de prefijos y sufijos, §§27–28.** La arista y el tiempo de separación son adaptativos. Se inscriben primero, salvo costo polinómico pequeño, en la lista determinista $(i,\lfloor u\rfloor)$ del rango de §27, líneas 87–128. A escala regular con pérdida pequeña, las trayectorias y sus continuaciones tienen déficit acotado y se confinan por §24. Para proteger prefijos en §27, líneas 175–230, la lista reanclada de equilibrio y su restricción se fijan al corte $0.2$. Para proteger sufijos, los dos pagos en $0.9$ se determinan simultáneamente por los relojes posteriores. En el primer caso se usa §23 directamente y en el segundo en lectura inversa. El test vale para todas las consultas de la ventana. Se vuelve a las listas completas solo donde la elección original se conserva por confinamiento y sustitución.

El presupuesto de §24 se fija para un número fijo de familias en $[0.2,0.9]$. Dentro de esas familias se eligen los compactos, $d$, $\omega$, $\rho$, la malla espacial y finalmente $\zeta$. Hay $\le2+0.25/\omega$ ventanas temporales antes de escoger $\zeta$. Las fallas de cada familia se pagan por unión dentro de esa ventana de prueba. El número de familias usado para decidir la tolerancia no crece al reducirla. Las propiedades exteriores de §26 se calculan sobre el resto de la misma losa temporal. Se pueden exigir para todas las franjas previstas antes de elegir la que depende del rival.

En §28, líneas 60–88, la prohibición de franjas posteriores permite integrar de mayor a menor conservando el evento exterior de probabilidad condicional positiva. Para el segundo cálculo se fija cada lista de franjas. Las sustituciones usan intervalos disjuntos, y la separación de escalas se elige para que
$$
 (H+14C)\sum_{m\ge1} C' 2^{-\theta H_0 m}\le1 .
$$
Este es el error de entrada uno permitido en §26. La enumeración en el nuevo ambiente usa un encuentro durante el ensayo y separación a partir del aumento estricto del costo. Solo necesita la marca compartida dentro de la losa, incluso si cae fuera de la franja sustituida. La cota de tiempo localiza $\le2+2^{l_j}/\omega$ comienzos. El sitio en la cara inicial localiza $\le402$ centros. Al fijar la lista, dos llenados independientes dado su exterior dan $e q'\ge e p_*^k$. Se integra **cada** $q'$ sobre su exterior antes de sumar. Reemplazar las franjas elegidas adaptativamente y tratar su ley conjunta resultante como ordinaria sin este cálculo sería injustificado.

**Exteriores admisibles, §29.** La velocidad redondeada cumple $|\bar c-c|S/R\le C2^{-j_-} S^{1/2}=o(1)$ para $S\le n^{1/3}$, por $R\ge d S^{1/2}$. La traslación entre celdas del mismo nivel es entera en espacio. En las líneas 164–186 se integra el trozo oculto de cada $V_k$ sobre la región correspondiente al candidato determinista. La probabilidad condicional depende solo de los relojes de la propia losa $k$ que quedan fuera de la región. Esto conserva independencia entre $k$ para el centro fijado, aun cuando cambien los candidatos de nivel a nivel. No se infiere independencia entre los niveles $j$ ni se condiciona por la separación. El éxito del encuentro central de §26 fija $p_c$ antes de elegir $V_0$ y $W$.

**Dos muestras y solicitudes elegidas por las referencias, §§30–31.** El encuentro central se prueba primero en la losa auxiliar ordinaria compartida. El confinamiento por descuento transfiere los óptimos a las referencias reales. Para los dos primeros ensayos los centros, niveles y bandas coinciden por traslación. Los demás niveles se redondean en una lista finita determinada antes de fijar $\pi,\sigma$. Se acota para cada solicitud la probabilidad de falla de $G_0$ al renovar la banda condicionada por $E$, dado el resto de su auxiliar. Su media es $\le\pi$ porque $E$ usa solo la banda. Markov y unión cuestan $C_{\rm lista}\sqrt{\pi}$ **antes** de elegir las solicitudes. Se renuevan las bandas con relojes ordinarios en todos los resultados de las referencias. El éxito es un suceso de esta construcción, de probabilidad al menos
$$
 (p_c/4)\,p_\sigma^{2m+2}\big(1-2(m+2)\sqrt\pi\big).
$$
Los dos primeros eventos se comparten una sola vez y los otros $2m$ son independientes entre sí y de los primeros. La elección adaptativa de niveles deja las leyes marginales ordinarias dadas las dos informaciones exteriores.

En §31, líneas 228–272, si el camino sale y vuelve, cada porción interior retenida con visita a una banda tiene diámetro $\ge W/4$. Completarla con dos conexiones disponibles cerca de $W/2$ cuesta a lo sumo dos y usa relojes sin modificar. El ensayo en la auxiliar con $L_1=8$ da $\le-4D_i$ para esa porción. Los a lo sumo $M+1$ complementos usan la referencia original con costo $\le1-4D'_i$. Si hay $M\ge1$ porciones retenidas, $M+1\le2M$ se absorbe en los diámetros y queda $\le-D$. Este es un argumento determinista sobre relojes ya fijados. En §30, líneas 127–175, las entradas y salidas repetidas de una modificación más pequeña se tratan por el mismo principio con dos radios distintos.

En §31, líneas 274–304, el encuentro en cada uno de los dos primeros ensayos es en una marca física de las bandas compartidas. Los segmentos entre las caras posteriores se pueden intercambiar. Antes del cambio se usa también la prioridad del óptimo inferior en ambas muestras para identificar esos segmentos. Tras el cambio basta la desigualdad de intercambio en ambos sentidos para la igualdad de los valores relativos truncados. La ganancia de umbral uno en §26 cubre este uso, porque la pérdida admitida es menor que uno en cada ensayo. Se mantienen las dos caras de cualquier salto, incluido el salto artificial en el intervalo descendiente.

**Medidas sesgadas y soporte.** En §34 la densidad de separación proyectada $p_C$ se convierte mediante inserción en una probabilidad ordinaria condicional. La probabilidad uniforme positiva del acoplamiento se puede usar con los dos exteriores iguales. En §35 la transición bajo el muestreo por separación lleva peso $p_{D'}/p_C$. El éxito ordinario de las dos muestras define una subprobabilidad con marginal dominada por esa transición porque $p_C\le1$. Para los pasos siguientes solo se conserva la información ya revelada y el certificado válido para cualquier nuevo llenado que apruebe los tests. El argumento de §35 integra los cocientes de falla contra la transición inicial del intento, donde se cancela $p_{D_h}$, en lugar de suponer que la ley condicional de lo oculto sigue siendo ordinaria en esa medida. La comparación de §36 llega después de esta operación. En §40 los ensayos se sitúan en intervalos deterministas disjuntos de los conectores y se impone en estos últimos una cota para todos los pares posibles de extremos. La probabilidad positiva se multiplica para un número fijo de intervalos. No se invierte esta aplicación para demostrar ningún insumo de §§23–26.

## Intentos de refutación y detalles que conviene ampliar

* La elección exacta del camino pudo haber invalidado la comparación con un rival en una muestra fresca. El signo de asociación es el correcto solo después de retener $G_\pi$ y trasladar la prueba de primera o última consulta al lado opuesto. Sugiero imprimir la desigualdad condicional con $1_A1_G1_V$ de este informe en §23.
* En §24 convendría explicitar el orden de las cotas de incrementos para las líneas de edades sucesivas y la potencia $b^{-m\alpha\theta}2^{-km(\alpha\theta-\lambda)}$. El argumento de localización de la información no necesita una tasa de atracción de los perfiles al equilibrio.
* En §25, líneas 73–81, entiendo “all other paths” como los **demás caminos de duración completa**. Una lectura que incluyera subintervalos arbitrarios excedería lo probado y no es lo usado en §26. Es conveniente escribir “all other full-duration paths”. También conviene explicitar que los ejes de velocidades $c$ y $\bar c$ se alinean al comienzo de la losa al aplicar la estimación de visita.
* En §26, líneas 135–139, el encuentro entre muestras admite diferentes niveles solicitados manteniendo fijos los parámetros comunes y la construcción de la primera prueba, como especifican las líneas 159–168. Se puede incorporar esa precisión al enunciado.
* No propongo reparaciones matemáticas sustantivas. Las aclaraciones anteriores hacen visibles condiciones que las demostraciones y sus aplicaciones sí respetan.

## Control finito independiente

Como búsqueda auxiliar de contraejemplos a la selección de §23, enumeré sin archivos adicionales los $6^4=1296$ fondos de cuatro tiempos ordenados, con ninguna marca o una marca en $-2,-1,0,1,2$ en cada tiempo. Usé cinco listas de entrada sobre esos sitios. Fueron la lista nula completa, la lista nula solo en cero, los pagos $3,-1,4$ en $-2,0,2$, los pagos $2,3$ en $-1,1$, y los pagos $i+2$ en cada sitio. Probé $r=-1/2,0,1/2$, ambas lecturas y ambos extremos. Se maximizó el pago de lista más $2P+2r(j-i)$, con pagos escritos en esas unidades. El término temporal común cancela.

El algoritmo conserva, para cada sitio inicial, las opciones de omitir el siguiente punto o usarlo si está a distancia a lo sumo uno. Registra los sitios en cada corte y la máscara de usos. En cada consulta compara la elección lexicográfica extrema con el extremo puntual de todos los ganadores, verifica orden y coincidencia de la porción hacia la lista al encontrarse, elimina de a una las marcas ajenas a la elección y repite la selección. Para cada lado deja visibles la tupla y el fondo de ese lado, restringe a trayectorias contenidas en él y compara el resultado para las consultas de ese lado con el original. El corte de agrupación fue el posterior al tercer tiempo en lectura directa y al primero en lectura inversa.

Obtuve 315 942 elecciones, 543 060 comparaciones de pares ordenados, 711 791 eliminaciones individuales y 631 884 lecturas laterales. En 381 527 repeticiones de los mismos datos visibles se compararon también los registros laterales con el primer registro de esa clase. No apareció una discrepancia. El control solo examina identidades combinatorias finitas. Las estimaciones asintóticas y el tratamiento del sesgo descansan en las pruebas precedentes.
