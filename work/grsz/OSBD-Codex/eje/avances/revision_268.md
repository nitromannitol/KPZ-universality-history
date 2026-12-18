# Revisión adversarial de [268] · Módulo de la velocidad hasta el eje

**14 de diciembre de 2026. Dictamen favorable.** Revisé [268](268_modulo_estirado_uniforme_de_la_velocidad.md), SHA-256 abreviado 48bf6e08d5079ffa. Se obtiene (1) para cada $R\in I=(-\infty,r_*)$ fijo, con $r_*=\lim_{c\uparrow1}(-G'(c))$ en la notación de 06. No encontré una brecha al dejar escapar las pendientes a $-\infty$. Las estimaciones probabilísticas usadas en la contradicción son uniformes a lo largo de las sucesiones indicadas. El módulo resultante es determinista y absoluto. No da por sí solo el equivalente puntual de $v''$ ni la convergencia de semilla a escalas arbitrarias.

## 1. Fuentes, leyes y orden lógico

Cotejé las siguientes versiones de la auditoría de densidad fija en sólo lectura. La referencia 04 designa aquí el archivo sobre listas.

| Fuente y prefijo SHA-256 | Uso verificado |
|---|---|
| [01](../../avances/auditoria_kpz/prueba/01_modelo.md) 93ea5f5cd5d0db5a | Caminos, dualidad, cono, concentración afín a cualquier precio |
| [02](../../avances/auditoria_kpz/prueba/02_apoyo.md) 17a5597754487839 | Unicidad del precio por dirección interior fija |
| [03](../../avances/auditoria_kpz/prueba/03_equilibrio.md) cf6eb30e13fe82ad | Equilibrio ordinario, corriente media, Poisson-cx y Ruido |
| [04](../../avances/auditoria_kpz/prueba/04_listas.md) 8498e4198f10e151 | Masa, martingala, traslación de la entrada y oscilación |
| [05](../../avances/auditoria_kpz/prueba/05_semilla.md) 97d1f8a88caf421a | Erosión previa a la cota Lipschitz local en la dirección consultada |
| [06](../../avances/auditoria_kpz/prueba/06_velocidad.md) 854da77aad4e8c0d | Inversas, módulo en compactos y prueba de reducción |

El [informe de la prueba común](../../avances/auditoria_kpz/lecturas/comun.md), e25ef6f25cfe027f, verifica 04 y 06 con 01–03 y 05 como entradas. Para el estado de éstas cotejé también [la segunda lectura de la recta](../../avances/auditoria_kpz/lecturas/recta.md), 86f363b18a89c2c3, [la revisión del intercambio, §5](../../avances/auditoria_kpz/lecturas/forma_inicio.md), 6c8f5d75b54850f6, y [el dictamen, forma y leyes de equilibrio](../../avances/auditoria_kpz/DICTAMEN.md), 3b857bcce58f187b. No se necesita que esté terminada la auditoría integral de esa línea.

El $v$ de 01 es el límite de la media por unidad de tiempo del mismo máximo afín que en [208, (1)–(2)](208_forma_dual_y_curvatura_media.md), e6d08132f68154dd. Por [208, (3)] coinciden también los $G$. Se cuenta una marca al avanzar en la fila de llegada y $m$ es el número de avances. Los intervalos $(a,b]$ de 01 y $[a,b)$ del eje dan el mismo resultado entre cortes deterministas casi seguramente. Para los cortes aleatorios hay que conservar una convención, con límites laterales como en 04 y 06. Sólo se compone el premio crudo con acceso.

La construcción de 03 usa primero cada dirección fija. En el tándem el precio auxiliar $z<r$ da un exponente de derivada $v(z)-j<0$ en cero. La cota superior para el costo medio, Fatou y el mínimo de $v(z)-cz$ identifican la densidad y los primeros momentos. La unicidad por cancelación identifica la ley de los gradientes. Esto se hace antes de variar el precio. El posible deterioro del hueco $j-v(z)$ no pasa a [268]. Para el ruido sólo se usa el orden convexo de 03 en la **misma fila**, con ancla anterior a las inserciones. En el intercambio el caso $d_F>d_G$ fuerza $X_G=0$ por cruce porque $p=q$ es admisible. En el pasado remoto el aporte de la entrada de tasa $j$ agota la respuesta media. El semigrupo de Poisson y el paso al límite en primeros momentos dan la desigualdad exacta para el módulo centrado. No hay que uniformar las colas a profundidad fija del tándem ni un umbral asintótico de (Ruido).

La prueba de 06 obtiene las inversas y el módulo en cada compacto de $I$ sin el módulo en la semirrecta. En la extensión se necesitan esos hechos cualitativos y la exclusión de una sucesión de contraejemplos dentro de un compacto fijo. No se usa la constante de 06 en compactos crecientes, ni una hipótesis de curvatura o de mezcla.

## 2. Negación del módulo y escalas

En la negación de (1) tomo $C_n\to\infty$, $d_n\downarrow0$ y pares separados por $2e^{-H}$. La diferencia de velocidades $w_{\rm in}\le1$ obliga a $H\to\infty$. Además
$$
 0\le\log(1/w_{\rm in})\le d_n\sqrt{H+O(1)}-\log C_n=o(B),
 \qquad B=\sqrt H .
$$
Ninguna subsucesión de centros puede permanecer acotada por (Velocidad) en compactos fijos, luego $r\to-\infty$. La inversión de [208, (4)], escrita directamente en [208, (5)], vale para toda dirección óptima y da $v'(z)\sim |r|^{-2}$ uniformemente en $|z-r|\le1$. En particular $w_{\rm in}\le C|r|^{-2}$ y $\log|r|=o(B)$.

Como control independiente basta incluso la desigualdad $G(c)\le1+2\sqrt c$ por comparación de las visitas con el libre de [67, (2)](67_defecto_medio.md). Para $z<0$ realizado y $c=v'(z)$,
$$
 1\le v(z)=G(c)+zc\le1+2\sqrt c-|z|c\le1+1/|z| .
$$
Por tanto $c\le4/|z|^2$. Esto ya verifica la cota usada sobre $w_{\rm in}$, el alejamiento de la velocidad uno y $j\to1$.

En la sucesión de radios caben $\lfloor B/2\rfloor$ pasos salvo uno por la desigualdad estricta. El logaritmo de la razón total de anchos está entre cero y $\log(1/w_{\rm in})$. Un paso tiene entonces razón $1+o(1)$ y las dos ampliaciones laterales son cada una $o(w)$ por monotonía. Para $x\in[a,b]$ se minimiza $v(z)-zx$ dentro de $[r-\sigma,r+\sigma]$, donde esa función es 1-Lipschitz. Para la segunda línea de (3), al ir a la izquierda se integra $a-v'(r-u)$ y a la derecha $v'(r+u)-b$. Ambos integrandos están acotados **por arriba** por $o(w)$ hasta $e^B\sigma$. El sentido unilateral es el que requiere el cambio de precio.

La entrada [223, (3)](223_desviaciones_en_distancias_arbitrarias.md), f4464f9da82fc0ba, coincide con (Erosión) de 05. En 05 la malla de precios usa $r/(1+|r|)$ y el caso terminal de forma sólo pide $[1/20,19/20]$. Así el umbral para $10\log(\mathrm e+t)\le b_0t$ es absoluto. En $K$ vale $w/4\le x=m/t\le1/3$. Para $p\le wt/16$,
$$
 x'=\frac{m-p/2}{t-p}\in[w/8,1/2],\qquad
 |x'-x|\le Cp/t .
$$
Las secantes de $G$ en ese intervalo se acotan en módulo por $C/w$ usando los dos extremos de $[0,1]$. La erosión cuesta a lo sumo $Cp/w$ en la altura, incluido el cambio de duración. En el fallo se paga $Ct$ por (3), que da $O(\sqrt t\,(\mathrm e+t)^{-10/4})$ después de tomar la cuarta norma y dividir por $\sqrt t$. Si $p>wt/16$ basta $t<16p/w$. Esto prueba (5) sin prolongar la cota (Puntual) de 05 fuera de un compacto fijo.

En (6) se tiene $H-3B/2\le\log T\le2H-B/2$ y
$$
 \frac{w^2}{1+B}\le D(T)\le CB/w+e^{-B/4},
 \qquad \frac{\sigma T}{U}\le e^{-B/4}/w_0=o(1).
$$
Así $|\log D|=o(B)$ y $wT^\delta\to\infty$ para cada $\delta>0$ fijo. En particular $U\to\infty$ y $|r|=o(U)$. Las estimaciones subsiguientes se aplican a toda sucesión de (6).

## 3. Conexiones y martingala de 04

En el abanico, el error de velocidad en el primer tramo es $\le 5w/64$, en los interiores $\le3w/64$ y en el último $\le w/64$. El paso de malla es comparable a $wl_k$ aun en el nivel más fino porque $wl^{1/4}\ge wT^{1/8}\to\infty$. En cada nivel hay $O(2^k)$ parejas, sin factor de $1/w$. Para una pieza de longitud $s$ y razón en $K$, (4) da cuarta norma de la pérdida con piso $\le U(s/T)^{1/2-\nu}$. El máximo por nivel cuesta un factor $O(2^{k/4})$ y la suma converge. El cociente del costo terminal $O(l^{1/4})$ por la escala del abanico es $O(D^{-1}T^{-\nu} l^{-1/4+\nu})=o(1)$. Sólo se enlazan las piezas si hay acceso en todas. Su fallo cuesta $C\exp(-d l^{1/4})$ porque las velocidades son $\le1/2$ y se prueban $O(l)$ pares. Vale fijando cualquiera de las puntas.

Para $A$ fijo, $\tau=T/A\ge T^{2/3}$ eventualmente y $\theta/(e^B\sigma)\le A D(T)e^{-B/4}/w\to0$. Tanto $r$ como los dos $z=r\pm\theta$ son realizados y $1\le j_z=v(z)\le2$ eventualmente. Con $m$ próximo a $c_0\tau$ se tiene $m/\tau\in K$, y
$$
 \tau v(z)-zm-(\tau j-rm)
  =\tau[v(z)-j-(z-r)c_0]+(z-r)(c_0\tau-m)\le2U+|z-r|.
$$
Por ello $B_1=C U$ cubre la unidad y la pérdida en primera media requerida en 04, con $C$ independiente de $A$.

La masa de los saltos de la martingala se obtiene por compensar el máximo a lista fija. En una marca el incremento medio es $p_i\ge0$ y $\sum_i p_i=j_z$ por estacionariedad de las diferencias. Aunque la tasa total de marcas crezca con el soporte, la tasa cuadrática es $\le j_z^2$ y la deriva exponencial relativa de la martingala compensada se acota por $e^{u j_z}-1-u j_z$ para ambos signos de $u$. No se usa una cota absoluta para $\mathbb E|\eta_i|$.

Para una lista $A'$ detenida se toma una entrada auxiliar fresca $\xi$ independiente de la losa aún no revelada. El índice que maximiza $A'_i+\xi_{i-m}$ se elige con la entrada sola. La esperanza de este máximo es $V_z(A')+zm$, por traslación y media del ancla. En el fallo de acceso el índice elegido puede sesgar la diferencia en la entrada. Condicionalmente a la lista y la entrada, la probabilidad de fallo está acotada por $Ce^{-d\tau}$ y el costo medio adicional después de integrar es a lo sumo
$$
 C e^{-d\tau}\left((1+|z|)\tau+
      \sum_{i\in\operatorname{supp} A'}\mathbb E|\xi_{i-m}-\xi_i|\right)
 \le C e^{-d\tau}(1+|z|)(\tau+\tau^5)=o(U) .
$$
Aquí se usan $|\operatorname{supp} A'|\le\tau^4$ y $\mathbb E|\eta_i|=2(j_z-1)-z$. No se condiciona en un ganador que lea los relojes de la conexión.

Hasta la salida del recinto de 04 hay $O(T^2)<\tau^4$ filas. Desde una parada anterior a la salida, la primera norma condicional a $\tau$ unidades sin detener controla por muestreo opcional y Jensen la de cualquier incremento detenido más corto. Las excursiones de longitud en altura $2CB_1$ tienen cola geométrica en número por tramo y exceso en el cruce $\le j_z$. La expansión cuadrática condicional y la desigualdad maximal funcionan con las mismas constantes para $n=2A$ tramos. La salida se absorbe por $Ce^{-d T^2}$ si $x<T^2$, y para $x\ge T^2$ basta la deriva exponencial sin detener. Esto confirma (Oscilación) con constantes comunes para cada $A$ fijo y luego $H$ suficientemente grande según $A$.

Para una salida fija $i$, la lista de cobros invertida y reflejada llega a $-i$ o $-i-1$ según el primer cobro. La diferencia de precio cuesta $\le|z|=o(U)$ y la lista vacía es vertical. En un corte elegido, la marca que queda en un extremo abierto se recupera prolongando la duración en una cantidad que tiende a cero, con los bordes deterministas libres de marcas. Así se controlan las dos orientaciones. Cada subventana de radio $w\tau/100$ se conecta a una punta fija en la losa exterior con margen de redondeo $1$ y costo adicional $\le2U+\theta(w\tau/100+1)=O(U)$. Se paga un factor dos por el éxito exterior independiente y se suman $O(A)$ ventanas. Da (7) con $d'$ absoluto. Los máximos que se usarán en listas leen sólo la losa interior.

## 4. Tiras, cortes adaptativos y conteo de centros

En 06, líneas 94–104, el máximo afín centrado $X$ de longitud $(1+\alpha)L$ tiene media no positiva. Sus dos mitades tienen longitud $\le T$, y los avances enteros redondeados alrededor de la velocidad $c_0$ caen en $K$ por $wL\to\infty$. Por (4) y la vertical en fallo de acceso, $\|X^-\|_2\le C U$ con $C$ independiente de $\alpha\in(0,1/4)$. Si $p=\Pr(X>\epsilon U/2)$, entonces $p\epsilon/2\le C\sqrt{1-p}$. Se fija el margen $d_\epsilon>0$ de $p$ respecto de uno y luego $\alpha>0$ pequeña para que la conexión común en $\alpha L$ pierda más de $\epsilon U/2$ con probabilidad $\le d_\epsilon/2$. Para $\eta$ pequeño y después $H$ grande caben $\lfloor c\alpha/\eta\rfloor$ traslaciones de paso entero $\lceil4\eta wL\rceil+1$. Los sucesos de exceso en las tiras leen regiones disjuntas de marcas. Si su probabilidad es $p_*$, se obtiene
$$
 (1-p_*)^{\lfloor c\alpha/\eta\rfloor}\ge d_\epsilon/2 .
$$
La prolongación es común. No se multiplican sus probabilidades. Esto prueba el doble límite y (7) a parámetro doble permite pasar al momento exponencial pequeño.

En 06, líneas 109–141, se fija todo salvo $N$ al invocar la forma para el extremo $\lfloor e NL\rfloor$, $e=a,b$. El límite [208, (2)] a esa dirección fija es positivo y permite quitar el piso. El error de precio por redondeo dividido por $NL$ es $\le |r|/(NL)\to0$, incluso cuando el redondeo sale de $[a,b]$. Así se llega a $Z_r\ge-2\sigma NL$. No se impone tasa de convergencia a velocidades decrecientes.

Sea $B_k$ el mayor módulo del desvío respecto de $e$ en la losa $k$, medido desde su propia salida. Cortando en ese máximo, incluidos los dos límites de una marca, cada pieza tiene desvío $d_i=\Delta i-e\Delta t$. En esta aplicación $\left|\sum_i d_i\right|\le1$ y
$$
 \sum_i(\xi d_i)^+\ge\frac12\left(\sum_k B_k-1\right),\qquad
 Z_r=Z_z-\xi\theta d_i+
              [v(z)-j-\xi\theta e]\,\Delta t .
$$
Se cambia el precio sólo si $\xi d_i>0$. Por eso la penalización tiene signo negativo y la pérdida residual es $o(1)\theta wNL$. Cada pieza tiene una punta en un tiempo determinista de la losa. Se la domina por el máximo de la ventana de esa punta, que ya admite duración y otra fila elegidas. No hay unión sobre el corte interior.

Para una lista fija de centros se suman cuatro máximos positivos por losa. Por Hölder se mantiene $C A$ en (7) a parámetro dividido por cuatro. Las losas son independientes a lista fija. En la clase $q-1\le\sum B_k/(wNL)<q$ los centros redondeados en unidades de $wL$ tienen variación $\le(q+1)N$ y comienzan en cero. Hay a lo sumo $2^N\binom{(q+2)N}N\le[C(q+2)]^N$ listas. Si además $\sum B_k\ge\mu wNL$, el umbral para la suma de los máximos es al menos
$$
 (\beta/4) A U N\max(\mu,q-1).
$$
En efecto $\sigma T/U=o(1)$, el término de redondeo cuesta $\theta/2$ y la razón del error de precio a $\theta wNL$ tiende a cero. Se fija $\mu>0$, se elige $A$ grande y después $H,N$ en ese orden. La suma de las cotas de Chernoff de [268, §4] tiende a cero en $N$, pues los corchetes son sumables en $q$ y menores que $1/2$ al aumentar $A$. No aparece un conteo proporcional a $1/e$ ni a $1/w$.

En el segundo conteo de 06, líneas 146–156, cada cambio del centro a paso $l=\eta w L$ consume más de $l/2$ de variación desde el anterior y su tamaño es a lo sumo dicha variación más $l$. La lista completa, incluido el último destino, tiene variación en unidades de $l$ a lo sumo $3\mu N/\eta$. Hay a lo sumo $\mu N/\eta$ excepciones con $B_k>l$. Con $d=\lfloor3\mu N/\eta\rfloor$ se puede unir sobre
$$
  2^d\binom{N+d}N\sum_{s\le\mu N/\eta}\binom Ns
$$
opciones. La tasa logarítmica por losa tiende a cero con $\mu/\eta$ tras el límite superior en $N$. La tira reducida de cada losa normal cabe, por traslación entera, en la tira de supuesto fallo, gracias a $(\delta-2\eta)wL>1$. La probabilidad de fallo en ella es al menos $p$. En una excepción se usa el máximo de la ventana del centro **siguiente**, que cubre el destino aunque el camino haya salido lejos de su centro inicial.

Para cada lista determinista se estiman por separado el número de fallos y la suma de excesos. No se pide independencia entre ellos dentro de una losa. A parámetro exponencial pequeño $\lambda>0$ se toma $\eta$ por el doble límite de las tiras, para costo logarítmico $\le\lambda\epsilon p/32$ por losa ordinaria. Las excepciones cuestan $\le C\mu N/\eta$ en total. Se elige $\mu/\eta$ tan pequeño que este costo sea $\le\lambda\epsilon pN/32$, se pierdan a lo sumo $pN/4$ losas y la entropía quede debajo de las dos tasas de Chernoff. Luego se eligen $A,H$ y al final se hace crecer $N$. Con probabilidad tendiente a uno quedan al menos $pN/4$ fallos ordinarios y excesos totales $\le\epsilon pNU/8$ simultáneamente para todas las listas admitidas, lo que contradice $Z_r\ge-2\sigma NL$. La conclusión uniforme es sobre las probabilidades a parámetros deterministas. No exige éxito en una misma muestra para todas las tiras.

## 5. Cuarta norma, subventana y ruido

Con $\beta_0T\le t\le T$, $\beta_0>0$ fijo, $x=m/t\in K$ y $0<\alpha<1/16$ las dos longitudes de 06, líneas 161–170, satisfacen
$$
 L_a/t=(b-x)/w-2\alpha,\qquad L_b/t=(x-a)/w-2\alpha .
$$
Son $\ge1/8$. Al fijar por redondeo la fila entre las dos conexiones centrales, cada una de las cuatro conexiones tiene una punta fija. El error de la otra es $\le(\alpha/200)wt+1\le w\alpha t/100$. El abanico cubre las puntas escogidas por las dos tiras. Se toman primero $\epsilon,\alpha$ fijos y se pasa al límite superior en $H$. Para una pérdida mayor que $uU$ y $2\epsilon<u/2$ queda a lo sumo $C u^{-4}\alpha^{2-4\nu}$, que se envía a cero.

Con $t=T$ y $k$ fijo los avances casi iguales $m_i$ satisfacen $m_i/m\to1/k$ uniformemente por $m\ge wT/4$. Las duraciones $t_i=T m_i/m$ conservan exactamente la razón en $K$, incluso en sus bordes. Las pérdidas con piso de las piezas, divididas por $U$, son independientes, de cuarta norma $\le(t_i/T)^{1/2-\nu}$ y convergen a cero en probabilidad. Sus momentos de órdenes uno a tres tienden a cero y sólo quedan los términos puros de la cuarta potencia, con límite superior $k^{-1+4\nu}$. El fallo de acceso cuesta $O_k((T/U)^4 e^{-d_k T})=o(1)$ por (3) y (6). Al enviar $k$ a infinito resulta $F(T)=o(D(T))$ para toda sucesión de (6).

Si $F(t)>2w_0$ en la subventana, un casi maximizador $T\le t$ de (4) cumple $(T/t)^\nu F(T)\ge D(t)/2>w_0$. La diferencia respecto de la prueba en compactos es que ahora se usa
$$
 \log(t/T)\le\nu^{-1}\log(CB/(w w_0))=o(B).
$$
En efecto $\log t=O(H)$ y $\sigma\sqrt T\le\sigma\sqrt t$ en (5). Por ello $T$ sigue en (6), y $(T/t)^\nu D(T)\le D(t)$ da $F(T)/D(T)\ge1/2$, imposible.

Finalmente, $Y_m(t)=h_0(t)-h_{-m}(0)+rm-jt$ tiene media nula bajo la ley ordinaria. En acceso se controla la parte negativa por la semilla. Sin acceso la vertical da el mayorante $jt+|r|m+|h_0(0)-h_{-m}(0)|$, independiente del fallo. Su costo medio ponderado es $O((1+|r|)t e^{-dt})=o(w_0\sqrt t)$ uniformemente. Así $\mathbb E|Y_m(t)|=2\mathbb E Y_m(t)^-\le Cw_0\sqrt t$.

Para $\sigma\sqrt{t_0}=e^{-B/2}$, $n=\lfloor c_0t_0\rfloor$ y $t_1=4n/w$, se tiene $c_0\ge w/2$, $wt_0\to\infty$, $2-4/(wt_0)\le t_1/t_0\le4/w$, luego los dos tiempos están en la subventana. Valen $n/t_0\in K$ y $n/t_1=w/4$ exacto. Los desplazamientos $m=\lfloor(c_0-w/8)t_1\rfloor$ y $m+n$ a $t_1$ caen en $K$ tras dividir por $t_1$ con margen de redondeo. El signo resulta de
$$
 Y_m(t_1)-Y_{m+n}(t_1)=h_{-m-n}(0)-h_{-m}(0)-rn .
$$
Por traslación controla el término que se suma a $Y_n(t_0)$ para recuperar la corriente centrada. La primera norma de ésta dividida por $\sqrt{t_0}$ es $O(w_0/\sqrt w)=O(w^{3/2}/(1+B))=o(1)$. Para cada precio y tiempo, (Poisson-cx) de 03 da el piso exacto $\mathbb E|\mathrm{Pois}(jt_0)-jt_0|/\sqrt{t_0}$. Su límite es $\sqrt{2/\pi}$ por $jt_0\to\infty$, $j\to1$ y la segunda norma uno de la Poisson estandarizada. La contradicción es uniforme y cierra (1).

**Precisiones editoriales para la integración.** Conviene escribir $R\in I$ en el enunciado, citar [208, (4)–(5)] para la inversión y aclarar que en (7) las constantes son comunes a $A$ fijo arbitrario con inicio del rango dependiente de $A$. No se requiere cambiar el módulo ni el dominio afirmado.
