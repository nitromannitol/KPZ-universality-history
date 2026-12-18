# Retirada en variación total y escala de la ventana

**Dictamen sobre [N179](../alternativas/retirada.md).** Verifiqué las implicaciones de L3–176 concediendo los enunciados de 01–37 indicados abajo. El criterio necesario y suficiente es $D=o(R_T)$ para el primer potencial en una ventana que contiene su ancla y $b-a=o(R_T)$ para el segundo y para cada cola de masa. Los supremos se toman sobre funciones borelianas de módulo a lo sumo uno, invariantes por sumar una constante real. El resultado es localmente uniforme en la pendiente. No encontré circularidad ni un fallo que requiera modificar la prueba. Esta es una segunda lectura interna del 14 de diciembre de 2026 en Santiago de Chile. La tabla final identifica las versiones por fecha y SHA-256. Las líneas se cuentan incluyendo los blancos.

En §§2, 3 y 6 doy también verificaciones alternativas. El §7 reúne deducciones adicionales para revisión separada. Ninguna de ellas hace falta para aprobar N179.

## 1. Ley de la capa y alcance de los límites, L7–35

Fijo un compacto $K\Subset I$ y admito sucesiones deterministas de $r\in K$, plazos reales, posiciones y listas finitas. Por 03.5–28, 03.59–69 y 06.198–204, el equilibrio ordinario de gradientes enteros $\eta_i=h_{i-1}-h_i$ tiene densidad $r$, corriente $1\le j=v(r)\le C_K$ y velocidad $c=v'(r)$ en un compacto interior de $(0,1)$. Usamos alturas reancladas y la dinámica bilateral causal. La trayectoria cobra según la fila física posterior a la marca, también al permanecer. Componemos con $H=-\infty$ sin acceso. Sólo usamos $H^+$ al aplicar una cota de momentos pagando aparte el fallo de acceso, según 01.5–22 y 23.53–60.

Condiciono en los relojes desde $-T$ hasta cero. Los premios futuros hacia $a$ forman una lista viable no vacía de soporte finito casi seguramente, por 01.9. La entrada anterior al corte es independiente de la lista. La media condicionada de $A_i^a$ es el $p_i$ de 04_listas.9–18 para esa lista. Por tanto $\mathbb E[\sum_i A_i^a\mid\text{relojes futuros}]=j$. La medida producto del fondo ordinario, conteo en $i$ y Lebesgue en $w\ge0$, restringida a $w<A_i^a$ y dividida por $j$, es una probabilidad. La aplicación a $h+(A_i-w)^+$ reanclada en $a$ es medible coordenada a coordenada, por los conos finitos. Así se obtiene una sola ley sobre el producto numerable real, válida para todas las proyecciones. La fórmula de 09.7–17 define su acción también para borelianos acotados por integración directa. Reservo la variación de 09.36–48 para tests continuos en el horizonte finito.

Comparo ambas leyes mediante la norma dual de N179, cuyo máximo entre dos probabilidades es dos. Un acoplamiento que falla con probabilidad $p$ da la cota $2p$. Admito tests dependientes de los parámetros deterministas. El supremo queda fuera de la esperanza y no permite escoger la ventana inspeccionando los relojes.

## 2. Dos colas y un test de integralidad, L39–61

A horizonte finito aplico 09.36–48 al segundo potencial con test uno. Escribiendo $x=X_a$, $y=X_b$ y $q=d_b-d_a$, la resta de longitudes al avanzar la inserción vale $(y-x)^++q^+-(y-x+q)^+$. Para $q<0$ se tiene $y=0$ por el cruce de 17.60–64. Para $q\ge0$ la resta es $\min(q,(x-y)^+)$. Por tanto en ambos casos es $B_{ab}$, incluso si los indicadores de 17.83–96 se cruzan en los dos sentidos. En el borde final se paga sólo la marca en $b$, de media $j$. La masa total es $j$ por 17.100–105. Se sigue para $n=b-a>0$
$$
 \mathcal B_n(T)=\mathbb E\sum_i(A_i^b-A_i^a)^+
      =\mathbb E\sum_i(A_i^a-A_i^b)^+
      =\tfrac12\mathbb E\sum_i |A_i^a-A_i^b| .
$$
La segunda igualdad usa las medias iguales. El segundo potencial es una medida positiva sobre cualquier lista que contenga $a,b$. Su norma es exactamente esta masa, alcanzada por uno con independencia de las demás filas. En el primer potencial, en el tramo donde sólo $a$ está activa, la diferencia de alturas recorre $ (A_i^a-A_i^b)^+$ períodos enteros. De ahí $j(1-\Pi_T^a\phi)=\mathcal B_n(T)/2$ para el coseno trasladado y dividido por dos de L51.

**Comprobación con un test discontinuo.** Sea $J$ incluso una lista parcial que contiene $a$ y tiene extremos $l<q$. Sea $N_J$ el evento de que alguna diferencia de alturas en $J$ no sea entera. La ley ordinaria le da masa cero. Bajo la capa, $a$ está activa. Excepto en $w\in\mathbb Z$, de medida nula, $N_J$ ocurre si y sólo si alguna fila observada está inactiva. Por 08.49 el conjunto $\{z:A_i^z>w\}$ es un intervalo, pues el nivel entero relevante es $\lfloor w\rfloor+1$. Así todos los sitios de $J$ están activos exactamente cuando lo están los dos extremos. En particular $\min(A_i^l,A_i^q)\le A_i^a$. Integrando en $w$ resulta
$$
 j\Pi_T^a(N_J)
 =j-\mathbb E\sum_i\min(A_i^l,A_i^q)
 =\mathcal B_{q-l}(T),\qquad
 \|\Pi_T^a-\mu_r\|_{\mathrm{TV},J}\ge 2\mathcal B_{q-l}(T)/j .
 \tag{1}
$$
El test es $2\mathbf1_{N_J}-1$. La identidad determina la masa fuera del soporte entero. En el soporte entero todavía puede cambiar la distribución. Por eso hace falta el empalme para el otro sentido de la equivalencia.

**Antigüedad de la separación.** Por 33.48–50 y 34.15–19, con desempate inferior los dos elegidos comparten el pasado hasta una única separación en una marca de la fila superior. Tienen orígenes distintos en $-T$ exactamente si la separación es anterior a $-T$, salvo el corte nulo. Con ensayo uno en 37.26–37 se agota la zona $u<-T$ por recintos deterministas. La ley en la integral es la del fondo ordinario tras aplicar Mecke, y $B\le 2I$ por 17.13–18. Para $T\ge1$, 33.68–79 da
$$
 d_K\min(1,n/R_T)\le\mathbb P(I_a(T)\ne I_b(T))
       \le\mathcal B_n(T)\le2\mathcal I_n(T).
 \tag{2}
$$
El signo temporal es importante. A edades mayores que la de separación los orígenes ya coinciden.

Según 34.55–60, $R_{T_n}\asymp n$ incluidos los $n$ pequeños. Si $n/R_T\to0$, entonces eventualmente $T_n<T$ y por 22.31–45, $T_n/T\le C(n/R_T)^{1/(2\Theta)}$. Con $L=T/T_n\to\infty$, (Zona) acota $\mathcal I_n(T)$ por $C M_n e^{-d\sqrt{\log L}}$, y $M_n\le C$ por 17.13. Esto prueba los dos criterios de masas y el del segundo potencial. (1)–(2) o el test de L51 en el extremo más distante prueban la necesidad para el primero.

## 3. Ley sesgada, pesos y perfiles, L65–106

En el cálculo de 09.36–64 tomo primero un horizonte $H_0>u$, una lista fija con $k$ y un test acotado Lipschitz. Comparo los valores del potencial que paga $k$ en $-H_0$ y $-u$. En el recorrido partido y el único la altura de pago coincide. Por 17.60–66 la integral del módulo de la diferencia en cada otra coordenada $z$ es $I_{kz}^{\circ}$. Por 15.173–186, $I_{kz}^{\circ}\le m_i^2$ en el evento de contacto y su integral es uniformemente acotada. El límite $H_0\to\infty$ se toma a $u,r$ y lista fijos por 17.22–42. Queda
$$
 j|\Pi_u^k\phi-\mu_r\phi|\le C\sum_{z\ne k}L_z .
$$
La extensión a Lipschitz sin cota usa primero $|\phi|\wedge H$ y convergencia monótona para la integrabilidad, luego los cortes bilaterales. Sólo la constante final se usa sobre listas móviles. No se necesita uniformidad de la retirada inicial en $H_0$.

Para $Y=h_x-h_y-r(y-x)$, $x\ne y$, y $p\ge2$ par aplico el mismo cálculo a $|Y|^p\wedge H$. Por 09.19–24 ambas lecturas intermedias están en el cubo $h+[0,m_i]^{\#\mathrm{lista}}$. El costo por par $k,z$ con $z\in\{x,y\}\setminus\{k\}$ queda acotado por $p I_{kz}^{\circ}(|Y|+2m_i)^{p-1}$. Si $k$ es uno de los dos sitios queda sólo el otro par.

Pongo $d\nu=I_{kz}^\circ d\lambda$ sobre el intervalo de integración y $D_i=m_i+K_i$. Por 15.173–186, $\nu(D_i>l-1)\le C e^{-d(l-1)}$. Aunque 16.22–31 se formula allí con peso temporal, 09.113–122 se aplica directamente al peso espacial, con orden $p+2$. Las dos lecturas a tiempo cero son posteriores a la operación. Al imponer $D_i\le l$ se imponen ambos cortes requeridos. Queda
$$
 \int_{D_i\le l}(|Y|+2m_i)^p d\nu
          \le C l^3 \mathbb E_{\mu_r}(|Y|+4l)^p .
$$
Hölder con $p/(p-1)$ y $p$ en cada clase y 16.3–10 dan exactamente la serie de L88–90, acotada por $C_p|x-y|^{(p-1)/2}$. Se integra contra la medida del fondo, sin pretender que $Y$ esté desacoplado del contacto. El momento ordinario aporta $C_p|x-y|^{p/2}$. Envío $H_0$ y luego $H$ a infinito y divido por $j$. El resto de órdenes se obtiene subiendo al par siguiente.

En un segmento entero de longitud $l\ge1$, desde cualquiera de sus puntas y bajo cualquiera de las leyes, el máximo absoluto de los incrementos centrados tiene norma $p$ a lo sumo $C_p\sqrt l$ si $p>2$. En efecto, ampliando $l$ hasta la potencia de dos siguiente, en la subdivisión $b$ el máximo de las $2^b$ diferencias tiene norma $\le C_p\sqrt l\,2^{b(1/p-1/2)}$, sumable. En una celda de la interpolación a escala $R=B^2$, un incremento a distancia $d\le 1/R$ tiene norma $\le C_p dR/B\le C_p\sqrt d$. Separando los dos fragmentos de borde y el tramo entre nodos, se obtiene el ajuste de L98 como en 16.63–68. La suma de costos fuera de $k$ de cada test Lipschitz de una lista fija de evaluaciones interpoladas es $O(1/B)$. Por tanto las leyes límite de ambas familias en una extracción común coinciden en los racionales y, por continuidad, en todo el espacio.

En la envolvente de L100–106 incluyo también el radio central $\lceil R\rceil$, que cuesta $C_p H^{-p}$ por el máximo anterior. En la corona $b\ge0$ la cota es $C_p 2^{bp/2}(H+\kappa 2^b)^{-p}$. Separando en $2^b\le H$ y $2^b>H$, la suma es $\le C_{p,\kappa}H^{-p/2}$. Los costos son uniformes en $u>0$ y $k$ sin imponer invariancia espacial a $\Pi_u^k$.

**Comprobación alternativa del acoplamiento en un compacto fijo.** Para el empalme basta una ventana entera de radio $D_0 R$ y los perfiles centrados divididos por $B$. Tomo una malla que incluye ambos extremos con separación de a lo sumo $\lceil B^{3/2}\rceil$ filas y $m\le C(1+D_0)B^{1/2}$ nodos. Redondeo cada lectura $x$ independientemente entre los dos múltiplos consecutivos de $e=B^{-1/8}$ conservando su media. El promedio de cualquier test de módulo uno de los redondeos es la interpolación multilineal de ese test. En cada lectura el costo es $\le2/e$. El costo total fuera de $k$ en las alturas originales es $\le 2m/(eB)$. Por (Prueba-capa), las leyes discretas admiten un acoplamiento con error $\le C m/(eB)$, emparejando la masa común de cada átomo. Después se sortean los dos perfiles completos, cada uno con su ley condicionada en el redondeo correspondiente. El perfil de la capa conserva sus coordenadas reales.

Si los redondeos coinciden, las diferencias nodales son $\le2e$. Por el máximo a orden ocho, el fallo de que cada perfil oscile desde el nodo izquierdo a lo sumo $e$ en cada segmento cuesta en total
$$
 C m \left(\frac{\sqrt{\lceil B^{3/2}\rceil}}{eB}\right)^8
 \le C(1+D_0) B^{-1/2}.
$$
Así las diferencias en toda la ventana son $\le4e$ salvo probabilidad $\le C(1+D_0)B^{-3/8}$. Este argumento finito permite tomar después relojes independientes del par. La estimación controla la proximidad de las entradas reescaladas. El paso hasta la igualdad de las salidas requiere los dos apartados siguientes.

## 4. Salida fija y dos decisiones próximas, L111–129

Fijo una ventana transversal determinista de radio $D_0R_s$, una salida determinista sobre la característica del centro de la ventana y precios reales $f,g$ sobre la misma ventana, conjuntamente independientes de la losa. Tras elegir constantes aditivas antes de ver los relojes, supongo $\|f-g\|_\infty=o_{\mathbb P}(B_s)$. Conservo $B=B_s$ y $R=R_s$. Para una tolerancia $\epsilon>0$, por 23.53–60 y 33.48–57, salvo error $\epsilon$ a $s$ grande, hay acceso y ambos inferiores tienen un radio fijo en unidades de $R$, piso $-LB$ para **cada subtramo sin el dato** y oscilación en duración $t$ a lo sumo $C_*R((1+t)/s)^\theta$. Estas cotas admiten datos reales arbitrarios. Es posible imponerlas primero para cada lista condicionalmente en el par y después reunir los dos fallos.

Si los inferiores se encuentran una vez antes y otra después del corte medio, entre los encuentros ambos realizan el inferior entre puntos fijados. Un reemplazo mejoraría el valor o produciría un ganador más bajo conservando la fila de entrada. Esto es válido incluso al empalmar en una cara de un salto, fijando esa misma cara en ambos caminos. Por ello basta excluir la ausencia de encuentro en uno de los dos tramos cerrados de L117.

Sin encuentro en ese tramo, el orden es estricto en ambas caras de cada marca porque los saltos son unitarios, hacia la derecha y sin simultaneidades entre filas distintas. Si la distancia nunca supera $\rho R$, el camino de $g$ es un rival en 36.19–24 para el inferior de $f$. El costo es $\le C\exp(-d\rho^{-1/(2\Theta)})$. El rival en ese enunciado puede ser cualquier camino con el piso, lo que permite usar uno elegido con los mismos relojes. Elijo $\rho$ después de $L$.

Si se separan más de $\rho R$, elijo una malla temporal de paso $\zeta s$ con $C_*(2\zeta)^\theta<\rho/100$ y margen hasta los extremos de la losa. A $s\ge1/\zeta$, en la celda que contiene la separación la variación transversal de cada camino es $<\rho R/100$. La malla transversal determinista de centros con paso $\rho R/100$ permite un error adicional $\le\rho R/200$. La suma es menor que $\rho R/30$. En alguna franja de radio $\rho R/10$ el camino de $g$ queda en el tercio central y el de $f$ evita la franja. Se prueba la evitación también en las permanencias. La familia de franjas es finita con tamaño independiente de $s$ y de la tolerancia siguiente.

En $\|f-g\|_\infty\le\eta B$, el valor del camino elegido por $g$ evaluado con $f$ está a distancia a lo sumo $2\eta B$ del máximo libre para $f$, una pérdida al comparar máximos y otra al volver a evaluar. Para una franja testigo el máximo $M_0$ que la evita coincide con el libre y el máximo $M_1$ que permanece dentro durante su losa es $\le M_0$. Ambos usan $f$. El máximo evitante es medible dados los datos y el exterior porque ninguna de sus trayectorias puede cobrar marcas interiores. En $M_0=-\infty$ no puede darse el evento buscado. En el resto uso el umbral exterior $z=M_0$.

Por 35.77–84 con $b=3\eta$, $m=\lfloor c_* b^{-1/\Theta}\rfloor$ y $t=\zeta s/m$, se tiene $B_t>3\eta B$ y $mB_t/B\ge d_\zeta m^{1-\Theta}$. A $\eta$ pequeña y $s$ suficientemente grande, el testigo central tiene valor total $>z-B_t$ y premio efectivo en la franja $\ge-LB\ge-mB_t$. Los índices iniciales posibles son $O_{\rho,\zeta}(1+m^{2\Theta})$ por 22.36–45. Según 35.7–26 se paga el fallo de los pasos moderados en la ley ordinaria para todos esos índices. Al condicionar en el exterior y los datos retengo sólo $M_1\le z$ y la existencia de un testigo central con valor $>z-B_t$ y al menos $m/2$ pasos moderados. Esta relajación evita condicionar en la geometría o en $M_0=M$. La cota de 35.60–75 vale directamente.

Así, para $s$ grande y constantes elegidas en ese orden, la probabilidad de fallo en el corte medio es a lo sumo
$$
 \epsilon+2 C e^{-d\rho^{-1/(2\Theta)}}
 +\mathbb P(\|f-g\|_\infty>\eta B)
 + C_{\epsilon,\rho,\zeta,D_0}\big[(1+m^{2\Theta})e^{-dm}+m^{\Theta-1/2}\big].
$$
Con $\Theta<1/2$, se toma $s\to\infty$ a $\eta$ fija, luego $\eta\downarrow0$ para la geometría ya fijada y se hacen arbitrarios los dos primeros costos. La igualdad es de filas físicas. La proximidad de curvas escaladas por sí sola no daría este resultado.

## 5. Todos los gradientes de la ventana, L133–144

Sea $k$ el entero más próximo a $a-cs$. Para cada extremo $x$ de $J$ y para $a$ se tiene $|x-k-cs|/R_s\le(D+1)/R_s$. Basta para localizar que $D\le R_s$. En 24.3–19 uso como peso la posición transversal final respecto de la recta desde $k$ y la duración completa, con $(1+s)/s\in[1,2]$. La oscilación es al menos $|i-k|/R_s-2$ para un camino desde $i$ hacia $x$. Queda simultáneamente
$$
 Z_r/B_s\le C(1+V)-d|i-k|/R_s .
$$
El precio de la entrada es $h_i-h_k+r(i-k)$, lo que sumado a $Z_r$ da la altura terminal corregida por una constante independiente de $i$. La envolvente del §3 con $\kappa<d$ y el piso desde $k$ de 23.53–60 implican que todos los orígenes ganadores quedan en radio $D_0 R_s$, con fallo $\le C_p D_0^{-p}+C e^{-d's}$ para cualquier $p$ fijo y $D_0$ grande. Para ello se toma la envolvente a orden $2p$ o mayor. La cota vale en ambas leyes y para todo $u>0$. Sólo se usaron a lo sumo tres destinos deterministas.

Se aplica el §4 a las listas restringidas de antemano al radio fijado. Para cada salida extrema se puede ampliar el radio en dos unidades de $R_s$ y centrarlo en su característica. Las filas añadidas se prohíben en ambos datos, como admite 33.48. La comparación del §4 sólo evalúa precios en el conjunto permitido común. El §3 garantiza $o_{\mathbb P}(B_s)$ de distancia en los precios. Al reponer todas las filas, fuera del fallo de localización se conservan los inferiores. Por tanto los sitios del corte medio coinciden entre las dos entradas para cada extremo salvo el costo de localización y un $o(1)$ para $D_0$ fijo.

En la evolución ordinaria completa, el perfil del corte medio tiene ley $\mu_r$ y es independiente de los relojes posteriores. El sufijo del inferior es el inferior calculado con ese dato intermedio por 33.48–50 y composición. En consecuencia 33.68–79 da $\mathbb P(\text{extremos ordinarios distintos a mitad})\le C D/R_{s/2}$, que tiende a cero si $D=o(R_s)$. Este cálculo se hace sin condicionar en el éxito de la restricción ni del acoplamiento.

En el éxito hay un mismo sitio $z$ del corte medio para ambos extremos y ambas entradas. Por orden de los inferiores cada destino intermedio lo usa. Su altura en cada sistema es la altura propia en $z$ más el mismo $H_{-s/2,0}(z,x)$. Restar el valor en $a$ elimina toda diferencia entre los sistemas. El cono finito de cada ventana permite aplicar el orden también a las entradas completas. La desigualdad de acoplamiento del §1 da (Empalme-capa) al dejar crecer $D_0$. No hay unión sobre $D+1$ eventos de fallo.

## 6. Transporte en una sola capa, L148–176

Uso $s=\delta T$, $u=T-s$ y la medida $\Lambda$ de L148. Bajo $\mathbf1_E d\Lambda/j$ la ponderación depende sólo de la información hasta $-s$ y de $i,w$. Por factorización del producto, la última losa queda ordinaria independiente de la entrada, que tiene ley $\Pi_u^k$ módulo constantes. En cambio no hago esa factorización bajo $F$. Propagar $h(-s)\vee(h(-s)+C_i-w)$ da el máximo de las dos propagaciones, la segunda con el mismo $-w$. Por 01.17–22 el resultado es exactamente $h(0)+(A_i-w)^+$. En ambas medidas se aplica así la misma función medible a la realización completa. Puesto que $\Lambda(E)=\Lambda(F)=j$, la distancia entre imágenes se acota por $\Lambda(E\triangle F)/j=2\Lambda(E\setminus F)/j$.

Con $m=\lceil D_0R_s\rceil$, salvo masa $j\epsilon$ en $E$, todo ganador hacia $a$ está en $[k-m,k+m]$ por el §5. Si ambos extremos satisfacen $C_i^v>w$, también lo cumple cada fila del intervalo. El origen elegido aporta entonces un valor estrictamente mayor que el del mismo origen sin la capa y realiza la segunda alternativa del máximo propagado. Esta segunda alternativa puede empatar con la primera realizada desde otro origen. Sólo se deduce $A_i^a\ge w$, lo cual basta pues $A_i^a=w$ es nulo por Lebesgue y Tonelli. Para la pérdida por extremos basta sumar las dos masas $\mathcal B_m(u)$ de L166. De hecho la masa exacta en $E$ donde falla algún extremo es
$$
 j-\mathbb E\sum_i\min(C_i^{k-m},C_i^{k+m})=\mathcal B_{2m}(u)
$$
por el mismo cálculo de (1). Se mide en el fondo ordinario antes de normalizar.

Para $\delta$ fija, $D/R_s\le C\delta^{-2\Theta}D/R_T\to0$. Por el §5 y la desigualdad triangular queda un límite superior acotado por $2\epsilon+2\limsup_T\mathcal B_{2m}(u)/\inf_K j$. Aquí $D_0$ se elige para la localización hacia $a$ con constantes independientes de $\delta$. Se tiene
$$
 2m/R_u\le C D_0(\delta/(1-\delta))^{2\theta}+2/R_u .
$$
Al mandar $\delta\downarrow0$ después del límite superior, la masa desaparece por el §2. En efecto, un fallo daría una diagonal $\delta_l\downarrow0$ con $T_l\to\infty$, $\delta_l T_l\to\infty$, $2m_l/R_{u_l}\to0$ y masa separada de cero. Se elimina por último $\epsilon$. Esto prueba la suficiencia con control uniforme sobre las sucesiones deterministas admitidas.

**Orden lógico.** Los usos directos de C02 en 17 y en el primer paso del §3 se hacen a lista fija. Se usan las cotas de 15–17 obtenidas antes de la duplicación. En 22 basta el reloj de potencias. En 33–37 se necesitan únicamente (Módulo-trayecto), orden, (Orígenes), separación, (Zona), (Moderado), (Casi-empate), (Pasos), (Rival) y (Separación-interior), en los dominios citados. La retirada para diámetro móvil es posterior a todos ellos. No empleé el §8 de N176, (IB), presión, identificación del campo ni (CU). Si posteriormente se concede (CU), $w_h\asymp h$ y 22.31–36 da $R_T\asymp T^{2/3}$, que es la única conversión adicional de N179 L35.

## 7. Deducciones complementarias para revisión independiente

**Concavidad en la distancia.** Para una inserción fija en la fila cero sea $L_q(T)$ la cardinalidad del intervalo $\{x:A_0^x(T)\ge q\}$ para $q\ge1$ entero. Por 08.49 estos intervalos son finitos, posiblemente vacíos. Por traslación y Tonelli, el desarrollo por niveles de cada diferencia positiva da
$$
 \mathcal B_n(T)=\mathbb E\sum_{q\ge1}\min(n,L_q(T)),\qquad
 j=\mathbb E\sum_{q\ge1} L_q(T).
$$
En efecto, en cada intervalo se cuentan los sitios cuyo traslado por $n$ a la derecha ya no pertenece a él. Resulta una sucesión no decreciente y cóncava en $n$ desde $\mathcal B_0=0$. Esto comprueba también $\mathcal B_{2m}\le2\mathcal B_m$.

**Ventanas grandes.** Si $D/R_T\to\infty$, entonces $T_D/T\to\infty$ por 22.36–45 y $R_{T_D}\asymp D$. En (Zona) tomo $L=T_D/T$. Por 17.13–18 y 17.100–105,
$$
 0\le j-\mathcal B_D(T)\le 2(M_D-\mathcal I_D(T))
 \le C\exp(-d\sqrt{\log L}).
$$
El borde en $-T$ tiene medida nula. Por (1) la norma dual en toda lista de diámetro $D$ que contenga su ancla tiende al máximo dos.

**Módulo con el límite temporal primero.** Para $0<\lambda<1/2$ suficientemente pequeño la prueba da
$$
 \limsup_{T\to\infty}\ \sup_{r\in K,\ a\in J,\ \operatorname{diam}J\le\lambda R_T(r)}
 \|\Pi_T^a-\mu_r\|_{\mathrm{TV},J}
 \le C_K\exp(-d_K\sqrt{\log(1/\lambda)}).
$$
En efecto, fijo $\delta=\lambda$, $D_0=\lambda^{-\theta}$. Se tiene $D/R_{s/2}\le C\lambda^{1-2\Theta}$, y en particular $D\le R_s$ para $\lambda$ pequeña. En el §5 dejo explícito ese costo de orígenes distintos. Los fallos de localización de §§5–6 cuestan $C_p\lambda^{p\theta}+o_T(1)$. Los empalmes en las dos salidas fijas cuestan $o_T(1)$ para cada $\lambda$ fija, uniformemente por el argumento secuencial. Además $2m/R_u\le C\lambda^\theta+o_T(1)$, luego $T_{2m}/u\le C'\lambda^{\theta/(2\Theta)}$ para $T$ suficientemente grande según $\lambda$. En el §2 tomo $L=u/T_{2m}$ y uso $\mathcal B_{2m}\le2\mathcal I_{2m}$. Sumando, las potencias positivas de $\lambda$ se absorben en la cota anunciada. Este módulo no controla el resto a plazo finito de los empalmes para $\lambda$ variable con $T$.

## 8. Versiones y contrastes

Verifiqué con las copias conservadas los cambios de 35.40 y 36.45 entre N108 y N185, y N115 y N187. En el §4 se usan familias finitas y $A=L>0$. Las dos precisiones dejan inalterado el cálculo. Contrasté N176 L18–54 y N183 L58–138 sobre las longitudes, el rival y la fila de borrado. Los dictámenes previos no se usan como premisas.

Todas las fechas de modificación de la tabla corresponden al 14-XII-2026, America/Santiago (UTC−03). Las filas de versiones reemplazadas apuntan a las copias preservadas.

| Archivo | Líneas consultadas para la revisión | Hora local | SHA-256 |
|---|---|---|---|
| [N179 · retirada](../alternativas/retirada.md) | 3–176 | 23:34:40 | 826d02e52bb4e113676356456f43ff8a1add3f8d75969c9a1f67f7dd1939a602 |
| [N017 · 01_modelo](../prueba/01_modelo.md) | 5–22 | 18:43:33 | 93ea5f5cd5d0db5af69b0817d8cbade66f0d2eb5894a6e0fabc2da763c69eaa9 |
| [N019 · 03_equilibrio](../prueba/03_equilibrio.md) | 5–28, 59–69 | 18:43:54 | cf6eb30e13fe82ada355ad8aab736cdbeb2200438db498b3a4fe5211b926db03 |
| [N029 · 04_listas](../prueba/04_listas.md) | 5–18 | 18:50:29 | 8498e4198f10e151bcafb624a87c404afacc072d8f365c456a45f5baee257812 |
| [N173 · 06_velocidad](../prueba/06_velocidad.md) | 198–204 | 23:10:56 | 965f6e6cf985d7514776d2af7f53c957455f964d7be8af33efec848c178861a9 |
| [N033 · 08_umbral](../prueba/08_umbral.md) | 5–9, 47–76 | 19:01:49 | 9b95059957277a425ac265e4c5ca046486538a09b0df3f8a8e0d1900ec8fa359 |
| [N036 · 09_intercambio](../prueba/09_intercambio.md) | 7–72, 77–122 | 19:04:10 | e22f03afb8a2c04720e9b05b14263d66b934dfde61a589748eb083ff403178eb |
| [N058 · 15_aristas](../prueba/15_aristas.md) | 171–186 | 19:32:24 | 83f93389ec01586be202be1e94de3cba6dbed970474711f2c130f1582b714676 |
| [N055 · 16_difusivo](../prueba/16_difusivo.md) | 3–10, 22–42, 49, 63–68 | 19:30:53 | 035086319a91b6778133b31d01912cd7c2cf1d7a4f46b47ee3ef9e0c80ee0149 |
| [N059 · 17_contactos](../prueba/17_contactos.md) | 3–112 | 20:30:07 | 054ba929901b8b99ba560fffbe71605fc5541855076bca62d39083f1ab1e61c6 |
| [N068 · 22_escalas](../prueba/22_escalas.md) | 29–45 | 20:46:50 | c4a38a55157ccb450b184781318494185d05a9ef1aa028759e9ff4cbb0bf3dae |
| [N076 · 23_puentes](../prueba/23_puentes.md) | 3–11, 51–60 | 20:56:07 | adf0a143f3460292679926aa96087ac66b82ee9a2b2c373d09bd5c74d8373099 |
| [N071 · 24_tramos](../prueba/24_tramos.md) | 3–19 | 20:50:43 | 8ea7d4b777fcd539ae490ee0957f8dab3a5ac540716111024bec6668ef06ba3a |
| [N107 · 33_ramas](../prueba/33_ramas.md) | 46–79 | 21:39:00 | bfcd774af48f57022c083c67be240efe2fa77ec712ac2f236663142af36511d3 |
| [N111 · 34_palabra](../prueba/34_palabra.md) | 3–19, 53–71 | 21:41:55 | ae3358b0a97c75edf0c7a815fdba0e7e4ac4c8f4e7148f9770f6d8bb6cf92db6 |
| [N185 · 35_franja](../prueba/35_franja.md) | 3–26, 40–84 | 23:41:47 | 3440e048b03e43c3b53b6c2ad1daa90753aa36f189655133bb22ca829961047d |
| [N187 · 36_estabilidad](../prueba/36_estabilidad.md) | 3–47 | 23:41:47 | ffd3e066dd1d3169f2bc90c279617d28d1ec97c1d732ccc62f90dd41b26decd6 |
| [N116 · 37_borrar](../prueba/37_borrar.md) | 3–37 | 21:46:18 | f55a19d6ebc8a32fa7ce63dd97b7ac150c0a7d42195993a2a5c8e98f26e5c94b |
| [N108 · 35_franja_v1](../revisadas/35_franja_v1.md) | 40 | 21:41:44 | ee89d1bd3f7bf51390dc00fb683408615c600777072f5ba78edac04cfefb083b |
| [N115 · 36_estabilidad_v1](../revisadas/36_estabilidad_v1.md) | 45 | 21:45:19 | 966a54cbd5451d8fbc0c1e48dcfc9bd526369afb0262758180b806489deabd2a |
| [N176 · integral_aristas](../lecturas/integral_aristas.md) | 18–54 | 23:29:01 | 872c0e214d8329e4798b96fddbb6f0c2053fe846c291cf762497841686eb9335 |
| [N183 · integral_estabilidad](../lecturas/integral_estabilidad.md) | 58–138 | 23:38:48 | 29b312096fdd41079d681962ab1f87717ef961414c2b89761bd1f079b4ee782a |
