# Diferencias mixtas, condicionamiento y regularidad en las alturas

Lectura adversarial de [N377](../alternativas/alturas_simultaneas.md) y [N378](../alternativas/regularidad_alturas.md) · 15 de diciembre de 2026 · Santiago

**Dictamen favorable para ambos enunciados.** Pude reconstruir la estimación en las direcciones temporales, la desintegración y la transferencia. El costo de cada hoja normalizada proviene de la pérdida en norma dos. En la repetición, el precio de acortar los tiempos es $N^3$ por factor y el de sumar coronas es a lo sumo $C N^{4/3}$ por factor. La ley de las alturas del paisaje tiene la regularidad de Gevrey de orden $13/3$ en el sentido condicional declarado. Para OSBD resulta un error absoluto de probabilidades divididas por volumen en las escalas del enunciado.

Partí de los dos enunciados y volví a la construcción finita de [N361 §§2–5](../alternativas/trasladar_hoja.md) y [N371 §§3–5](../alternativas/trasladar_paisaje.md). Tomo de ellas el cambio de ley a índice fijo, las propiedades de los óptimos y la cola de profundidad con dependencia explícita del ancho. Para la aplicación tomo como premisa [N348 §§1 y 9](../alternativas/potencia_campo.md) en la ley ordinaria. Revisé en la fuente los resultados de Dauvergne, Ortmann y Virág, versión 7, en los pasos indicados abajo. No usé dictámenes como premisas. El ejemplo de N377 §1 y el argumento de medibilidad de N378 §6 proceden de mi trabajo anterior sobre N371. Los volví a verificar aquí, por lo cual esta parte de la lectura no constituye una segunda autoría independiente.

## 1. Dónde se puede esperar una densidad

Para una trayectoria de consultas temporales $s<w<t$, los incrementos acumulados de una dirección interior satisfacen
$$
 b(s,t)=b(s,w)+b(w,t)
$$
cuando los tiempos se toman fuera de las losas. Ésta es la restricción que pone a prueba el ejemplo de N377 §1. Escribiendo $F_B$ para el premio directo menos el mejor premio compuesto por $|z|\le B$, la composición implica $F_B\ge0$ y la existencia de un punto de máximo implica $\mathbb P(F_B=0)\uparrow1$. Luego de sumar $\delta>0$ a las tres observaciones se obtiene $F_B-\delta$. Para $B$ fijo suficientemente grande, la prueba $\mathbf1_{\{F_B<0\}}$ separa las dos leyes con una cota inferior positiva que persiste cuando $\delta\downarrow0$. Una traslación aditiva entre tiempos conserva $F_B$. De aquí no se infiere singularidad para cada lista finita de observaciones con un ciclo.

La separación temporal da una partición finita de $\mathcal K$ en compactos relativamente abiertos según los índices atravesados. Una consulta que toca cualquier parte de un intervalo interior lo cruza entero. Para consultas sin cruce, la observación pertenece a un solo intervalo exterior. Por tanto los $a_i$ son continuos, incluso si hay una infinidad de consultas y varios patrones de cruce. Las restricciones del paisaje en duraciones positivas viven en espacios polacos con la topología uniforme sobre compactos, también en las semirrectas. Los dominios admiten agotamientos compactos y los campos continuos quedan determinados por evaluaciones numerables densas.

Verifiqué la [definición 10.1 y el lema 10.2 de DOV](https://arxiv.org/pdf/1812.00309v7#page=54) y el [lema 10.8](https://arxiv.org/pdf/1812.00309v7#page=60). Los intervalos abiertos de tiempos adyacentes son disjuntos para la independencia. Para una lista finita de consultas en los tramos exteriores se refinan los cortes temporales por todos sus extremos. Cada valor se obtiene de las hojas de los subintervalos que le corresponden por composición, reemplazando supremos por supremos en una parte densa numerable. Al tomar las evaluaciones generadoras se concluye independencia de las hojas centrales y del exterior completo en la dirección requerida. La composición rige a la vez para todas las consultas y cortes. Si se omiten algunos operadores, el nuevo exterior más grande permite recuperar por restricción el exterior original. Nunca se necesita independencia entre un campo compuesto y sus propios tramos.

## 2. Pérdida en una coordenada y en un producto

Sean $\nu=T_*\mu$ y $w$ la densidad para masas de imágenes, $\mu(TB)=\int_B w\,d\mu$. Para $E$ con $T^{-1}E=E$, la masa de $\nu-\mu$ en $E$ es cero. Para $B\subset E$,
$$
 \nu(B)-\mu(B)\le \int_{T^{-1}B}(1-w)\,d\mu
                  \le \int_E(1-w)_+\,d\mu .
$$
Hay incluso igualdad en el supremo tomando $B=T(E\cap\{w<1\})$ por inyectividad e imágenes medibles. Así la medida de variación en $E$ vale dos veces la última integral. La existencia de puntos sin preimagen no invalida la fórmula.

Una mera inclusión $T(E)\subset E$ sí podría arruinar este argumento. En $\mathbb N_0$, tómese $\mu(j)=(1-r)r^j$, $Tj=j+1$, $E=\{j\ge1\}$ y $0<r<1/2$. Se tiene $w=r$, pero $|\nu-\mu|(E)\ge1-r>2r(1-r)$. En N377 y N378 la diferencia comparada es invariante en cada punto, por lo cual este ejemplo queda descartado.

En el producto se integra primero contra las medidas positivas de variación de cada coordenada. Se aplica la fórmula a la sección de $E$ fijadas todas las demás variables, incluido el exterior. El peso incorporado en un paso es función de esa única coordenada y permanece fijo en los pasos siguientes. Se obtiene
$$
 \int \mathbf1_E\,d\left(\bigotimes_i|\nu_i-\mu_i|\otimes\lambda\right)
 \le 2^m\mathbb E\left[\mathbf1_E\prod_i(1-w_i)_+\right]
 \le 2^m\sqrt{\mathbb P(E)}\prod_i\|(1-w_i)_+\|_2.
$$
Se usa la independencia en la probabilidad de partida después de Cauchy–Schwarz. Las coordenadas no tendrían por qué ser independientes bajo la ley condicionada en $E$. La primera integral domina el módulo de la integral firmada de todo test de módulo a lo sumo uno apoyado en $E$, por descomposición de Hahn en cada factor.

### Elección de las líneas y constante absoluta

En el cuadrado normalizado de radio $D\ge1$, N371 elige el corte de abscisa normalizada cero y traslada las posiciones de llegada a $[1,2D+1]$. La rampa tiene pendiente $h$ en $[0,1]$ y $-h$ en $[2D+1,2D+2]$, para $0<h\le1$. La bajada ocurre después de las llegadas. Para $K_n=j$ cada pareja tiene un óptimo que recorre la subida en las primeras $j$ líneas. Todos los óptimos de la pareja extrema lo hacen por el orden con el óptimo más a la derecha, tomando los saltos en el corte ya realizados. Cualquier camino gana a lo sumo $h$. Por ello se preserva el conjunto de óptimos extremos y el valor de $K_n$. Para cada umbral racional admisible $a$, el mayor tiempo de un salto fijado entre los óptimos es al menos $a$ si y sólo si el máximo total coincide con el máximo restringido a tiempos de ese salto al menos $a$. Ambos máximos son continuos en las curvas por compacidad del simplex correspondiente. Esto da medibilidad del óptimo más a la derecha y de su índice en el corte. En particular la traslación definida en cada nivel $j$ tiene imágenes disjuntas para todos los $j\le n$. Se aplica el cambio de ley en el espacio original de curvas ordenadas, antes de condicionar en el índice seleccionado.

En las unidades de líneas libres de N361 el coeficiente de varianza es dos y la energía de la rampa es $2h^2$. Al conservarse los factores en los extremos del intervalo de curvas, la masa de la imagen tiene peso
$$
          w=\exp(-V_{K_n}-K_n h^2/2).
$$
El segundo término es negativo en el exponente. La cota simultánea de N371 §4 se obtiene con constante absoluta porque los dos tramos de pendiente tienen longitud uno y la diferencia de las pendientes medias de las líneas entre ellos es $O(D)$ por línea. El exceso $U_n$ sobre el control lineal en el índice, en unidades de $h$, tiene cola acotada por $C\sum_{j\ge1}e^{-2t-j}$ a nivel $Ct$. Esto da segundo momento uniforme sin condicionar en $K_n$. Para $b\ge1$,
$$
 \|(1-w)_+\|_2\le \mathbb P(K_n>b)^{1/2}
             +Ch\left(D\|K_n\wedge b\|_2+1\right).
$$
A $b,D,h$ fijos se pasa a límite superior en $n$. La cola de N371 §3 para $b\ge C D^3$ paga $Ce^{-cb}$ cambiando $c$. El segundo momento truncado tiene límite superior a lo sumo $C D^6$ uniformemente en $b$. Llevando ahora $b$ a infinito resulta $C D^4h$. Es la dependencia necesaria para N378. No hay que controlar el máximo de los índices en varias réplicas ni el segundo momento sin truncar antes del límite.

## 3. Recortes y pérdida conjunta en N377

En un patrón con $j\ge1$ losas, el máximo $Z_D(q)$ de la suma $H(q,z)$ usa $2j$ posiciones de corte. La suma es continua en las variables de cada patrón. Para un índice $\ell$ de módulo máximo, Cauchy–Schwarz en el prefijo hasta $\ell$ da
$$
 \sum_a\frac{(z_a-z_{a-1})^2}{\theta_a-\theta_{a-1}}
 \ge\frac{(z_\ell-x)^2}{\theta_\ell-s}
 \ge c\|z\|_\infty^2-C.
$$
Por el [corolario 10.7 de DOV](https://arxiv.org/pdf/1812.00309v7#page=59), los errores después de sumar las parábolas están controlados simultáneamente por una variable con todos los momentos multiplicada por un producto de logaritmos y la duración a potencia $1/3$. Para $m$ fijo y la separación de N377 esto implica un error total $U(1+\|z\|_\infty)^{1/4}$ con momentos uniformes bajo los parámetros declarados. Además $H(q,0)\ge-C(1+U)$. Un testigo de $H(q,z)\ge H(q,0)$ a radio al menos $D$ grande exige $U\ge cD^{7/4}$. Se obtiene la cola $C_M D^{-M}$ para todo $M$ y la coercividad simultánea. Por composición, $Z_D=R|_{\mathcal K}$ para $D$ suficientemente grande aleatorio.

El [teorema 1.3 de DOV](https://arxiv.org/pdf/1812.00309v7#page=3) da convergencia en compactos de la hoja finita con el centrado de N361. Para cada duración $d_i$, el radio de la hoja que alcanza los dos recortes es $D_i=\max(1,2D d_i^{-2/3})$ y la altura de la rampa es $h_i d_i^{-1/3}$. Las réplicas de distintas losas son independientes y cada réplica es la misma para los dos radios. La convergencia conjunta con el exterior sigue por producto finito. Tomar el máximo restringido es continuo para los datos pertinentes. La existencia de una consulta y una posición en la corona con $H^n(q,z)\ge H^n(q,0)$ es cerrada por compacidad en cada patrón. En particular se obtiene la cota de Portmanteau sin supuesto de unicidad.

Para cada elección de las coordenadas que se trasladan, tanto $H^n(q,z)$ como $H^n(q,0)$ ganan la misma suma de los $h_i a_i(q)$. El evento $E_n$ definido por la corona es invariante punto a punto. Fuera de $E_n$ los dos recortes coinciden. Al expandir la diferencia mixta con $\mathbf1_{E_n}$ se obtiene en cada radio exactamente el producto firmado de las diferencias de medidas, pues la función de prueba en la imagen conserva el indicador. Se usa la pérdida conjunta dos veces y se pasa a límite en la resta original sin indicador para un test continuo acotado. El costo es
$$
 C_M D^{4m-M/2}\prod_i h_i .
$$
El término de radio uno usa el evento seguro. Para $M>8m$ la serie diádica converge. Los pasos negativos se reducen a positivos trasladando el test, los nulos anulan la diferencia y los largos se telescopan, conservando el producto de longitudes. La extensión de la cota a borelianos vale por regularidad de la combinación finita firmada de leyes en el espacio polaco. Así se obtiene N377 con los parámetros uniformes anunciados.

## 4. Condicionamiento y bosques

Primero supóngase $X(f+Az,o)=X(f,o)+z$ y $Y(f+Az,o)=Y(f,o)$ para todos los datos. Para una caja con vértice superior $b(Y)$ boreliano y lados $h_i>0$, la diferencia mixta del indicador de ortante vale $(-1)^m$ multiplicado por
$$
              \prod_i\mathbf1_{\{b_i(Y)-h_i<X_i\le b_i(Y)\}} .
$$
Así hay control del promedio de las masas de cajas elegidas según $Y$. En cada nivel diádico, el máximo sobre las primeras $J$ cajas de una enumeración se realiza mediante un selector medible tomando la primera en caso de empate. Al hacer $J\to\infty$ y luego refinar la partición se usan dos límites crecientes, pues el promedio sobre cada caja es promedio de los de sus hijas. El supremo final $B(Y)$ tiene esperanza a lo sumo $C$. En un evento único de probabilidad uno se cumple simultáneamente $\mu_Y(Q)\le B(Y)|Q|$ para todos los cubos diádicos. Por uniones disjuntas y clase monótona en cada cubo unidad se obtiene la dominación para todo boreliano. La derivada de Radon–Nikodym conjunta puede construirse tomando límites de promedios en la partición. En particular el control de la norma esencial es en media. Para acción cuadrada invertible $P$ se usa $P^{-1}X$ y el factor de densidad $|\det P|^{-1}$.

Para un bosque, se asigna un potencial por componente y se integran las diferencias prescritas siguiendo los caminos únicos, también si hay vértices aislados. Tomar luego diferencias entre vecinos temporales da la sobreyección de la matriz completa de intervalos. Para la matriz cuadrada $P_0$ obtenida eligiendo $k$ columnas independientes de un bosque con $k$ aristas, se puede precisar la constante. Contraigamos los huecos no elegidos de la lista ordenada, imponiendo incremento cero allí. Quedan $k+1$ vértices y $k$ aristas. Un lazo daría una fila nula y un ciclo, incluidas dos aristas paralelas, una combinación nula con signos. La invertibilidad excluye ambos casos y el grafo contraído es un árbol. Cada incremento elegido es la suma con signos de las prescripciones sobre el camino único entre sus dos extremos. Luego
$$
   (P_0^{-1})_{ij}\in\{-1,0,1\},\qquad
     |\det P_0|=1,\qquad \inf_{|\xi|=1}|P_0^\top\xi|\ge 1/k .
$$
Esto cubre aristas anidadas, cruzadas en el dibujo temporal o con vértices comunes. Al tomar los tercios medios de los huecos correspondientes, el mínimo espaciado y el horizonte dan las cotas uniformes de N377. El vector de campos reanclados y el exterior elegido son invariantes. Los puntos espaciales pueden coincidir entre aristas. Un ciclo en la lista original sólo invalida la sobreyección utilizada.

## 5. Estimación de salida que no depende de la subdivisión

En N378 §2, escribo $\ell=w-s$ y $d=t-s$. La pérdida parabólica exacta de pasar por $z$ es
$$
 \frac{(z-x)^2}{\ell}+\frac{(y-z)^2}{d-\ell}
 -\frac{(x-y)^2}{d}
 =\frac{d}{\ell(d-\ell)}
       \left(z-\frac{(d-\ell)x+\ell y}{d}\right)^2 .
$$
Es al menos $cB^2$ en $B\le|z|\le2B$ para $B$ grande bajo las cotas de posiciones y tiempos. La igualdad de composición fuerza entonces a uno de los tres valores compensados $K=R+(x-y)^2/(t-s)$ a exceder en módulo $c'B^2$.

Revisé la [proposición 10.6 de DOV](https://arxiv.org/pdf/1812.00309v7#page=58). Para caja fija $[-b_0,b_0]^4$, $b_0\ge2$, el factor aleatorio de la cota $d^{1/3}\log^{4/3}(4b_0/d)$ tiene cola a lo sumo $C b_0^{12}\exp(-c u^{3/2})$ en $u$. Para la consulta directa alcanza una caja fija. Para un tramo lateral de duración $d'\ge\epsilon$, extremos espaciales $x',y'$ y tiempos $s',t'$, elijo los enteros más próximos $b$ a $(x'-y')/d'$ y $a$ a $-x'-bs'$. Se tiene
$$
 |x'+a+bs'|\le1/2,\qquad |y'+a+bt'|\le (1+d')/2,\qquad
 |a|+|b|\le C_\epsilon B .
$$
El [lema 10.2, partes 2 y 4, y la fórmula (101) de DOV](https://arxiv.org/pdf/1812.00309v7#page=54) dan la igualdad en ley del campo compensado bajo cada movimiento determinista. La corrección de la ley sin compensar tiene numerador $(x'-y'-bd')^2-(x'-y')^2$. Sumar la parábola original deja exactamente la de los puntos transformados. Se toma la unión sobre $O_\epsilon(B^2)$ pares deterministas, sin condicionar el campo en el par elegido a partir de un testigo. Con el umbral $c' B^2$ se obtiene $C B^2\exp(-c B^3)$, absorbible en $C'\exp(-c'B^3)$. Sumar las coronas $B=2^jD$ prueba la salida simultánea para todas las consultas, tiempos interiores y puntos de máximo. Para radios acotados se aumenta la constante. Se puede agotar el dominio del testigo por compactos, lo que asegura la medibilidad.

## 6. Repeticiones y orden de Gevrey

Fijo la dirección $i$, escribo $L=v_i-u_i$ y tomo los $N$ tercios centrales de las partes iguales de su losa. Cada nueva duración es $d=L/(3N)$. Aunque hay huecos de orden $1/N$, cada corte queda a distancia al menos $\epsilon>0$ de ambos extremos de cualquier consulta que lo cruce, por el margen de la losa inicial. En la nueva representación, el exterior contiene todas las restricciones que determinan el anterior. Los $N$ operadores en las nuevas coordenadas trasladan el mismo $a_i$.

La cota de N377 con una constante sin especificar para $m=N$ no alcanzaría. En N378 se rehace la comparación con el evento de que haya un **máximo del recorte de radio $2D$** con una coordenada de módulo al menos $D$. Para $D,N$ fijos, el evento en los datos finitos es cerrado por la misma compacidad que antes y es invariante por igualdad de los incrementos en todas las posiciones de corte. En el límite, si el máximo restringido tiene el valor global, sirve el testigo restringido. Si es menor, todo máximo global sale de la caja grande. Existe alguno por la composición simultánea, o por coercividad para ese $N$ fijo. Al elegir la coordenada lejana y componer a cada lado, la suma de las dos alturas directas es al menos el valor del máximo y a lo sumo la altura original. Se obtiene la igualdad requerida en §5. Así
$$
              \limsup_n \mathbb P(E_n)\le C e^{-cD^3}
$$
con $C,c$ independientes de $N$. No se paga por cada corte ni se compara con el camino por cero, cuyo valor podría empeorar a medida que crece $N$.

Para $0<h\le d^{1/3}$ el costo por factor es
$$
 C\max(1,2D d^{-2/3})^4 h d^{-1/3}
 \le C' D^4 h (d^{-1/3}+d^{-3})
 \le C'' D^4 h N^3.
$$
La última constante requiere una cota inferior para $L$. El factor $2^N$ de la variación y el factor dos de la resta de radios se absorben en $C^N$. La raíz de la probabilidad de salida cambia $c$. Por la expansión en el producto firmado se paga a lo sumo
$$
              (C D^4 h N^3)^N e^{-c D^3}.
$$
El costo inicial de radio uno se incorpora aumentando $C$. No intervienen normas de continuidad de los máximos ni tasas de convergencia de la hoja finita. Primero se fija $N,D,h$, se toma límite superior en el tamaño de las hojas y se retira el truncamiento de cada índice. Luego se suman los radios. En efecto
$$
 \sup_{D>0}D^{4N}e^{-cD^3/2}
      =\left(\frac{8N}{3ce}\right)^{4N/3},\qquad
 \sum_{j\ge0}e^{-c2^{3j}/2}<\infty .
$$
El resultado es $(C|h| N^{13/3})^N$. Para pasos grandes la cota trivial $2^N$ alcanza, pues $|h|>d^{1/3}$ implica $|h|N^{13/3}\ge (L/3)^{1/3} N^4$. Para pasos negativos se traslada el test. Si ninguna consulta cruza la losa, la diferencia es idénticamente cero.

## 7. Fourier después de condicionar

Sea $\sigma_*=\inf_{|\xi|=1}|P^\top\xi|>0$. Se tiene $\ker A\subset\ker P$ por equivarianza, de modo que la formulación rectangular no exige inyectividad de $A$. Para cada $\xi\ne0$ hay una componente $a=(P^\top\xi)_i$ con $|a|\ge\sigma_*|\xi|/\sqrt m$. Se fija un núcleo regular $\mu_y$ en todos los valores del espacio de $Y$ y se define $\phi_y(\xi)$ por integración, conjuntamente medible en $y,\xi$. El test real de N378 §4 usa la fase conjugada de $\phi_Y(\xi)$, tomada cero cuando ésta se anula. La esperanza del test es $\mathbb E|\phi_Y(\xi)|$. Aplicar el paso $h=\pi/a$ multiplica el test por $-1$ punto a punto, ya que se conserva $Y$. Es importante que la equivarianza del enunciado rija también en campos trasladados.

La diferencia de orden $N$ da el factor $(-2)^N$. En consecuencia
$$
 \mathbb E|\phi_Y(\xi)|
     \le\left(\frac{C\sqrt m\, N^{13/3}}{\sigma_*|\xi|}\right)^N .
$$
Recién ahora se elige $N=\lfloor c_1|\xi|^{3/13}\rfloor$ para frecuencias grandes, con $c_1$ tal que el paréntesis sea menor que $1/2$. Para las demás basta el módulo a lo sumo uno. El resultado controla la esperanza del módulo después del condicionamiento, lo cual permite las estimaciones que siguen.

Con $\gamma=3/13$ se tiene $\|\phi_Y(\xi)\|_p\le C^{1/p}\exp(-c|\xi|^\gamma/p)$. Por Minkowski
$$
 W_p(Y)=(2\pi)^{-k}\int e^{c|\xi|^\gamma/(2p)}|\phi_Y(\xi)|\,d\xi,
 \qquad
 \|W_p\|_p\le (2\pi)^{-k} C^{1/p}\int e^{-c|\xi|^\gamma/(2p)}\,d\xi<\infty .
$$
En el evento $W_1<\infty$ se puede invertir y diferenciar bajo la integral a todo orden. Para identificar la densidad basta multiplicar primero por un factor gaussiano $e^{-\delta|\xi|^2}$, invertir la convolución con una gaussiana y pasar al límite uniforme en la función y débil en la medida. La versión resultante es conjuntamente medible. Para $n=|\alpha|\ge1$, el costo de derivar es a lo sumo
$$
 W_p(Y)\sup_{t\ge0}t^n e^{-ct^\gamma/(2p)}
 =W_p(Y)\left(\frac{2pn}{ec\gamma}\right)^{n/\gamma}
 \le W_p(Y) C_p^n(n!)^{13/3}.
$$
Para $n=0$ basta $W_p$. Se obtiene simultaneidad sobre los multiíndices, con $W_p\le W_1$ en el mismo evento. El mayorante $W_1$ no queda probado en todos los órdenes de momento por este cálculo. Usar $e^{|\xi|^{\gamma'}}$ para $\gamma'<\gamma$ da un único mayorante con todos los momentos y orden de Gevrey $1/\gamma'$. Para $Y$ constante todas las cotas de densidad y derivadas son deterministas.

## 8. Aplicación a OSBD

Escribo $\ell$ para el lado del cubo para distinguirlo del precio. Se trabaja a tiempo ordinario, con precio determinista en un compacto interior y fase común determinista. Con cotas fijas de los extremos y separación temporal de las aristas se puede elegir un compacto mayor de consultas que contenga todas las ventanas admisibles, manteniendo duraciones positivas. Aplico en él el acoplamiento de N348, con el mismo centrado y unidades a ambos extremos que en ese enunciado. La uniformidad en el precio y la fase es exterior.

Para funciones de las ventanas con constante Lipschitz uniformemente acotada en norma uniforme,
$$
 \mathbb P(\|X_T-X\|_\infty>\eta)
              \le C_pT^{-p\rho_p}\eta^{-p}.
$$
En el complemento de esta excepción, el cubo abierto centrado de lado $\ell-2\eta$ para $X$ obliga a pertenencia de $X_T$ al cubo elegido, y esa pertenencia obliga a $X$ al cubo cerrado de lado $\ell+2\eta$. Las caras de $X$ tienen probabilidad cero. Para $0<\eta\le\ell/4$ la diferencia de volúmenes es a lo sumo $C_k\ell^{k-1}\eta$. En el paisaje, §7 con $Y$ constante y §4 dan controles uniformes de la densidad y del hessiano. El término lineal de Taylor se integra a cero por simetría central y el costo del resto dividido por volumen es $C\ell^2$. Queda
$$
 \left|\ell^{-k}\mathbb P(X_T\in Q_\ell(b))-p_X(b)\right|
       \le C_p\left(\ell^2+\frac{\eta}{\ell}
             +T^{-p\rho_p}\ell^{-k}\eta^{-p}\right).
$$
Tomando $\eta/\ell=(T^{-p\rho_p}\ell^{-p-k})^{1/(p+1)}$ los dos últimos errores son iguales y tienden a cero si $\ell T^{p\rho_p/(p+k)}\to\infty$. Entonces $\eta\le\ell/4$ eventualmente. El error total tiende a cero cuando además $\ell\to0$. Los centros, regiones y funciones pueden variar determinísticamente con $T$ bajo las cotas comunes. En particular no hace falta acotar las constantes aditivas de las funciones. El argumento no proporciona error relativo donde la densidad es pequeña ni alcanza automáticamente la escala de un átomo.

Para aplicar esta conclusión sin interpolación, interpreto la hipótesis Lipschitz en la **unión** de campos continuos y lecturas acotadas con piso. Es la desigualdad cruzada entre una lectura con piso y una continua lo que controla el acoplamiento. Una hipótesis de continuidad por separado en cada clase no bastaría. Para el núcleo crudo se paga la falta de acceso en el compacto mayor y se decide el evento de forma medible fuera del acceso. El error $Ce^{-cT}\ell^{-k}$ se absorbe en el último término de la cota. Condicionar al acceso simultáneo en las consultas de interés cambia la probabilidad a lo sumo en la probabilidad de falta de acceso, por descomposición de la ley en el suceso y su complemento.

En esta aplicación las funciones se evalúan en las ventanas acopladas por N348. La regularidad del paisaje con exterior arbitrario admisible no da por sí sola un acoplamiento de ese exterior completo con OSBD, ni una aproximación de leyes de OSBD condicionadas en los campos reanclados.

## 9. Medibilidad en leyes completadas

A escala, precio y fase deterministas, el conjunto de filas que puede contribuir es finito. Se elige una caja temporal con margen y se condiciona en la palabra finita de filas de las marcas ordenadas. La palabra toma valores en un espacio numerable. Si hay marcas, sus tiempos $w$ tienen densidad en un simplex abierto. Para una consulta fija, el premio, el piso y el acceso dependen de la subpalabra de $(Ts,Tt]$, pues el centrado y las filas extremas son deterministas. La violación es localmente constante en $w$ cuando los extremos de esa consulta están libres de marcas.

Sea $V$ la unión de las violaciones, posiblemente no numerable, y $U$ la unión de las violaciones con testigo de extremos libres. Esta última es abierta. Dado $w\in V$, se fija un testigo y se desplazan todas las marcas ligeramente hacia el pasado. El desplazamiento deja fuera cada marca inicialmente en $Ts$, mantiene dentro cada marca inicialmente en $Tt$ y, por finitud, conserva las demás decisiones para todo desplazamiento suficientemente pequeño. La dirección del movimiento importa. Por tanto
$$
 V\setminus U\subset
   \bigcup_{m\ge1}\bigcap_{j>m}
   \{w\notin U\colon w-[1/j,1/m]\mathbf1\subset U\}.
$$
El lado derecho es boreliano por compacidad de cada segmento. Cada sección paralela a $\mathbf1$ contiene sólo extremos derechos de componentes del abierto correspondiente. Son a lo sumo numerables y Fubini da un conjunto nulo. Esto prueba la medibilidad de $V$ en la ley completada y permite descondicionar. Si la palabra es vacía la decisión estaba fijada.

Los sucesos de supremos e ínfimos con niveles deterministas se recuperan mediante excedencias estrictas y niveles racionales. Los de acceso y de las restricciones de N371 se tratan igual. En la [interpolación de 61](../prueba/61_conversion.md), para $T$ fijo bastan finitos vértices de la malla en un entorno del compacto. Sus posibles valores tras el centrado pertenecen a conjuntos numerables. El perfil interpolado toma por ello a lo sumo numerables valores y cada uno tiene preimagen medible. Para familias determinadas por datos externos aleatorios sigue siendo necesaria la medibilidad conjunta. Para otras funciones de la lectura discontinua se conserva la hipótesis explícita de medibilidad de N378.

## 10. Alcance y versiones

Recomiendo conservar en la edición la distinción entre los dos sucesos de corona, la invariancia exacta en el producto y la exigencia de usar una única constante Lipschitz para comparar lecturas discretas con continuas. Son los lugares donde una abreviación podría debilitar la prueba. No encuentro una objeción sustantiva pendiente en estos dos textos bajo las premisas indicadas. La revisión comprende las siguientes versiones de trabajo. Las horas son locales de Santiago.

| Archivo | Modificación local | SHA-256 |
|---|---|---|
| [N377 · alturas_simultaneas.md](../alternativas/alturas_simultaneas.md) | 2026-12-15 06:06:08 | `cf06d8c592dead7764e31cda273dcd833d5877e937e13704d8cd5f7634cd747a` |
| [N378 · regularidad_alturas.md](../alternativas/regularidad_alturas.md) | 2026-12-15 06:11:09 | `c741119ac3aa392cff4ac0b3ff7c5effc6def772aa3c53bdf192ec1db5c21c14` |
| [N371 · trasladar_paisaje.md](../alternativas/trasladar_paisaje.md) | 2026-12-15 05:56:51 | `66a93c868fd4ee12251046fffcfb62b150b8b0aaa28e0afba78f6f69a973fc3c` |
| [N361 · trasladar_hoja.md](../alternativas/trasladar_hoja.md) | 2026-12-15 05:45:26 | `f0c2a41dc14c3beafeb78886d1c0d2c45a7d0445021ab4f27262d94bd30f39f4` |
| [N348 · potencia_campo.md](../alternativas/potencia_campo.md) | 2026-12-15 05:13:37 | `e86719265f23ff2d8981572cef39c4f359c8e6d21dfc31bc196cc63f3a847ebc` |
| [Interpolación · 61_conversion.md](../prueba/61_conversion.md) | 2026-12-14 23:02:18 | `82b19268d97219296e35220523af13fb37c6a93881bbe5490c27785c69b54761` |
